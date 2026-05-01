FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV JULIA_VERSION=1.10.4

RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    make \
    cmake \
    gcc-12 \
    g++-12 \
    ca-certificates \
    && update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-12 100 \
    && update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-12 100 \
    && rm -rf /var/lib/apt/lists/*

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:${PATH}"

# Install Python 3.12 via uv
RUN uv python install 3.12

# Install Julia
RUN wget -q "https://julialang-s3.julialang.org/bin/linux/x64/1.10/julia-${JULIA_VERSION}-linux-x86_64.tar.gz" \
    && tar -xzf "julia-${JULIA_VERSION}-linux-x86_64.tar.gz" -C /opt/ \
    && ln -s "/opt/julia-${JULIA_VERSION}/bin/julia" /usr/local/bin/julia \
    && rm "julia-${JULIA_VERSION}-linux-x86_64.tar.gz"

WORKDIR /workspace

COPY pyproject.toml ./
RUN uv sync

COPY julia/ ./julia/

CMD ["/bin/bash"]

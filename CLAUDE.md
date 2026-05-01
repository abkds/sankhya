# Sankhya — Computation Repository

This is the code repository for Project Sankhya, a 4-year dual-track self-study in computational physics and AI/ML. It contains simulations, experiments, notebooks, and flagship projects.

The curriculum source of truth is the tracker at https://sankhya-app.vercel.app/curriculum. When in doubt about what a node requires, check there and look up the node code. This repo is NOT the tracker — it is the lab notebook the tracker points to.

## Node code conventions

Each curriculum node has a code (e.g., N15, A1). Code lives here:

| Artifact | Location |
|---|---|
| Project code | `projects/<CODE>_<slug>/` |
| Notebooks | `notebooks/<CODE>/` |
| Standalone Python scripts | `src/python/` |
| C sources | `src/c/` |
| C++ sources | `src/cpp/` |

Example: N15 (Ising MC) code lives in `projects/N15_ising_mc/`, its notebooks in `notebooks/N15/`.

## Python

Package manager: `uv`. Never use bare `pip` or `conda`.

```bash
# Run a script
uv run python src/python/foo.py

# Add a core dependency
uv add numpy

# Add an ML dependency
uv add --optional ml torch

# Add a dev dependency
uv add --group dev pytest

# Sync all deps (after pulling)
uv sync
```

## C / C++

Build from the repo root with `make`. Sources live in `src/c/` (`.c` files) and `src/cpp/` (`.cpp` files).

```bash
make help              # list all targets and flags
make <name>            # build src/c/<name>.c or src/cpp/<name>.cpp -> bin/<name>
make debug/<name>      # build with -g -fsanitize=address,undefined
make all               # build everything in src/c/ and src/cpp/
make clean             # remove bin/
```

Release flags: `-O3 -march=native -Wall -Wextra`  
Debug flags: `-g -fsanitize=address,undefined`

## Julia

```bash
# Run a script
julia --project=julia/ script.jl

# Start a REPL with the project loaded
julia --project=julia/

# Add a package
julia --project=julia/ -e 'using Pkg; Pkg.add("PackageName")'

# Instantiate after pulling (equivalent of uv sync)
julia --project=julia/ -e 'using Pkg; Pkg.instantiate()'
```

## Jupyter

Option 1 — Docker (recommended, reproducible):
```bash
docker compose up jupyter
# then open http://localhost:8888
```

Option 2 — local:
```bash
uv run jupyter lab
```

## Docker

```bash
# CPU dev shell
docker compose up dev

# Jupyter server on :8888
docker compose up jupyter

# GPU dev shell (requires nvidia-container-toolkit; fails gracefully without GPU)
docker compose up dev-gpu

# Build images
docker build -f Dockerfile .
docker build -f Dockerfile.gpu .
```

## Project layout

```
sankhya/
├── CLAUDE.md           # this file
├── README.md
├── pyproject.toml      # Python project + deps
├── Makefile            # C/C++ build system
├── Dockerfile          # CPU image (Python 3.12, Julia 1.10, GCC 13)
├── Dockerfile.gpu      # CUDA 12.3 image, same installs on top
├── docker-compose.yml
├── .gitignore
├── julia/
│   └── Project.toml    # Julia package manifest
├── notebooks/          # Jupyter notebooks, organized by node code
│   └── R1/
├── src/
│   ├── python/         # standalone Python scripts
│   ├── c/              # C sources
│   └── cpp/            # C++ sources
├── experiments/        # scratchpad experiments not tied to a specific node
└── projects/           # one directory per deliverable node
    ├── N15_ising_mc/
    ├── N16_cuda_ising/
    ├── N20_schwarzschild/
    ├── N24_dmrg/
    └── A1_gpt2/
```

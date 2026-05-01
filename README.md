# Sankhya

Computation repository for Project Sankhya, a 4-year dual-track self-study in computational physics and AI/ML. This is where the code lives: simulations, numerical experiments, ML reproductions, and the flagship projects. The curriculum tracker at https://sankhya-app.vercel.app is the source of truth for what each node requires. 

## A note on AI usage

Claude is used in this repo strictly for boilerplate — argument parsing, plotting utilities, Dockerfile scaffolding, and similar repetitive setup. Everything substantive (model implementations, numerical methods, derivations, design decisions) is written by hand. Letting an LLM write the core code would defeat the entire point of a learning repo.

## Layout

```
notebooks/    Jupyter notebooks by curriculum node (notebooks/N15/, etc.)
src/python/   Standalone Python scripts
src/c/        C sources (built with make)
src/cpp/      C++ sources (built with make)
experiments/  Scratchpad work not tied to a specific node
projects/     Deliverable directories (N15_ising_mc/, A1_gpt2/, etc.)
julia/        Julia project (Project.toml, scripts)
```

## Quick start

**Python**
```bash
uv sync
uv run python src/python/foo.py
```

**C / C++**
```bash
make help
make <target>
```

**Julia**
```bash
julia --project=julia/ -e 'using Pkg; Pkg.instantiate()'
julia --project=julia/
```

**Jupyter (Docker)**
```bash
docker compose up jupyter
# open http://localhost:8888
```

**Dev shell (Docker)**
```bash
docker compose up dev        # CPU
docker compose up dev-gpu    # GPU (requires nvidia-container-toolkit)
```

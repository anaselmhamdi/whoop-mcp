FROM python:3.12-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

# Precompile .pyc at build time: the rootfs resets on every start, so cold starts would recompile.
ENV UV_COMPILE_BYTECODE=1

COPY pyproject.toml uv.lock README.md ./
RUN uv sync --frozen --no-dev --no-install-project

COPY src/ src/

RUN uv sync --frozen --no-dev

EXPOSE 8080

CMD ["/app/.venv/bin/whoop-mcp"]

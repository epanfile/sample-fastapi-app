# syntax=docker/dockerfile:1
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim AS base

WORKDIR /app

FROM base AS builder

COPY pyproject.toml uv.lock* ./
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --no-install-project --no-dev && \
    uv sync --group dev --no-install-project

COPY . .

FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim AS runtime

WORKDIR /app
COPY --from=builder /app/.venv /app/.venv
ENV PATH="/app/.venv/bin:$PATH"
COPY . .
EXPOSE 8000
CMD ["uvicorn", "src.fastapi_uv_app.app.main:app", "--host", "0.0.0.0", "--port", "8000"]

FROM builder AS dev
ENV PATH="/app/.venv/bin:$PATH"
EXPOSE 8000 5678

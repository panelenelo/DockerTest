# syntax=docker/dockerfile:1
FROM python:3.12-alpine
WORKDIR /code
ENV UV_LINK_MODE=copy \
    UV_COMPILE_BYTECODE=1 \
    UV_TOOL_BIN_DIR=/usr/local/bin \
    FLASK_APP=app.py \
    FLASK_RUN_HOST=0.0.0.0
RUN apk add --no-cache gcc musl-dev linux-headers
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
RUN --mount=type=cache,target=/root/.cache/uv \
    --mount=type=bind,source=uv.lock,target=uv.lock \
    --mount=type=bind,source=pyproject.toml,target=pyproject.toml \
    uv sync --locked --no-install-project
COPY . /code
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked
ENV PATH="/code/.venv/bin:$PATH"
ENTRYPOINT []
EXPOSE 5000
CMD ["flask", "run", "--debug"]

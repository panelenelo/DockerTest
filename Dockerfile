FROM ghcr.io/astral-sh/uv:alpine
WORKDIR /app
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0
RUN apk add --no-cache gcc musl-dev linux-headers
COPY pyproject.toml .
RUN uv sync
COPY . .
EXPOSE 5000
CMD ["flask", "run", "--debug"]
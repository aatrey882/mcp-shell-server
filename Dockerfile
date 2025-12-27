# Use Python 3.12 slim image as base
FROM python:3.12-slim

# Install uv from the official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /app

# Copy dependency files first for better caching
COPY pyproject.toml uv.lock ./

# Install dependencies (without the project itself)
RUN uv sync --locked --no-install-project --no-dev

# Copy the entire project into the image
COPY . /app

# Sync the project itself (installs the project in the virtual environment)
RUN uv sync --locked --no-dev

# Set environment variable to use the virtual environment
ENV PATH="/app/.venv/bin:$PATH"

# Expose the default port (adjust if your server uses a different port)
EXPOSE 8000

# Run the server using uv run
CMD ["uv", "run", "server.py"]

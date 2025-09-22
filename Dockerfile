FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Install system dependencies if needed (curl, build tools for some libs)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY cement_plant_control_system/requirements.txt /app/cement_plant_control_system/requirements.txt
RUN pip install --no-cache-dir -r /app/cement_plant_control_system/requirements.txt

# Copy project
COPY . /app

# Default runtime for Cloud Run and local use; honors PORT (defaults 8000)
ENV STORAGE_BACKEND=sqlite
EXPOSE 8000
CMD ["sh", "-c", "uvicorn cement_plant_control_system.mcp_server.main:app --host 0.0.0.0 --port ${PORT:-8000}"]




# ============================================================================
# Dockerfile for Customer Churn Prediction System
# ============================================================================
#
# This Dockerfile creates a containerized version of the application
# for easy deployment to any platform that supports Docker.
#
# LEARNING POINT - Docker:
# ------------------------
# Docker packages your application and all its dependencies into a
# container that can run anywhere (local, cloud, Kubernetes).
#
# Benefits:
# 1. Consistency: Same environment everywhere (dev, staging, prod)
# 2. Isolation: Doesn't interfere with other applications
# 3. Portability: Run on any platform with Docker
# 4. Scalability: Easy to scale with container orchestration
#
# Docker Concepts:
# - Image: Blueprint for containers (this Dockerfile builds an image)
# - Container: Running instance of an image
# - Layer: Each instruction creates a layer (cached for efficiency)
# - Base Image: Starting point (we use official Python image)
#
# ============================================================================

# Use official Python runtime as base image
# python:3.11-slim is a minimal Python image (smaller size, faster downloads)
FROM python:3.11-slim

# Set maintainer label (optional but good practice)
LABEL maintainer="your.email@example.com"
LABEL description="Customer Churn Prediction ML Web Application"
LABEL version="1.0.0"

# Set environment variables
# PYTHONUNBUFFERED=1: Force Python to output directly (no buffering)
# PYTHONDONTWRITEBYTECODE=1: Prevent Python from writing .pyc files
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

# Set working directory in container
WORKDIR /app

# Install system dependencies (if needed)
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     gcc \
#     && rm -rf /var/lib/apt/lists/*

# Copy requirements first (for layer caching)
# If requirements don't change, Docker reuses this layer
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Create necessary directories
RUN mkdir -p logs models data

# Download dataset (if not included in repo)
# Note: In production, dataset should be mounted or downloaded separately
# COPY data/telco_churn.csv data/

# Train model during image build (optional)
# Alternative: Train separately and copy model files
# RUN python src/train.py

# Expose port that Flask runs on
EXPOSE 5000

# Health check (Docker will periodically check if container is healthy)
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD python -c "import requests; requests.get('http://localhost:5000/health')"

# Run application with Gunicorn (production WSGI server)
# -w 4: 4 worker processes
# -b 0.0.0.0:5000: Bind to all interfaces on port 5000
# --timeout 120: Request timeout (important for model loading)
CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:5000", "--timeout", "120", "src.app:app"]

# ============================================================================
# BUILD AND RUN INSTRUCTIONS:
# ============================================================================
#
# 1. Build image:
#    docker build -t churn-predictor .
#
# 2. Run container:
#    docker run -p 5000:5000 churn-predictor
#
# 3. Run with volume (for persistent model storage):
#    docker run -p 5000:5000 -v $(pwd)/models:/app/models churn-predictor
#
# 4. Run in background:
#    docker run -d -p 5000:5000 --name churn-app churn-predictor
#
# 5. View logs:
#    docker logs churn-app
#
# 6. Stop container:
#    docker stop churn-app
#
# 7. Remove container:
#    docker rm churn-app
#
# ============================================================================
# DOCKER COMPOSE (Optional):
# ============================================================================
#
# Create docker-compose.yml:
#
# version: '3.8'
# services:
#   web:
#     build: .
#     ports:
#       - "5000:5000"
#     volumes:
#       - ./models:/app/models
#       - ./logs:/app/logs
#     environment:
#       - FLASK_ENV=production
#     restart: unless-stopped
#
# Then run: docker-compose up -d
#
# ============================================================================

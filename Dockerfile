# Dockerfile for moodle-mlbackend-python (Ubuntu, Python 3.12)
FROM python:3.12-slim

# Set work directory
WORKDIR /app

# Install system dependencies (if needed)
RUN apt-get update && apt-get install -y \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . /app

# Upgrade pip and install Python dependencies
RUN pip install --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Expose Flask default port
EXPOSE 5000

# Default command (can be overridden)
CMD ["python", "webapp.py"]

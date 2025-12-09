# Dockerfile

# Use an official Python runtime as a parent image.
# The 'slim' version is a good choice for keeping the image size down.
# This base image is multi-arch, so it will work on your Mac (amd64) and the Pi (arm64).
FROM python:3.11-slim

# Set the working directory inside the container to /app
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY . /app

# Expose the port your app runs on (example: 8000)
EXPOSE 8000

# Run app.py when the container launches
CMD ["python", "-u", "app.py"]
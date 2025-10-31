# Use the official Python image from Docker Hub
FROM python:3.9-slim-buster

# Set the working directory in the container
WORKDIR /app

# Copy your requirements file (if any)
COPY hello.py .

# Command to run your app (modify as appropriate)
CMD ["python3", "hello.py"]

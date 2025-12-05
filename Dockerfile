# 1. THE BASE: Start with a lightweight Linux + Python 3.10
# "slim" means it removes junk files to keep the download small.
FROM python:3.10-slim

# 2. THE WORKSPACE: Create a folder inside the container
WORKDIR /app

# 3. THE DEPENDENCIES: Copy the grocery list and install items
# We copy this FIRST so Docker can cache the installation (makes re-builds faster)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. THE CODE: Copy your 'src' folder into the container
COPY src/ src/

# 5. THE COMMAND: What happens when the container starts?
# This is the same command you typed manually in Week 3
CMD ["python", "-m", "src.analytics"]
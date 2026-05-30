FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt
COPY main.py .
# Cloud Run injects the PORT environment variable dynamically
CMD uvicorn main.py:app --host 0.0.0.0 --port $PORT

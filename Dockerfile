FROM python:3.10-slim

RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN pip install --no-cache-dir torch torchvision --index-url https://pytorch.org
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 7860
CMD gunicorn -b 0.0.0.0:${PORT:-7860} --workers 1 --timeout 120 app:app

FROM python:3.12-slim

WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION
COPY app/ .

# Run as non-root
RUN useradd -u 10001 appuser
USER 10001

EXPOSE 8080
CMD ["gunicorn", "-b", "0.0.0.0:8080", "-w", "2", "app:app"]

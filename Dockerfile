FROM python:3.12-slim

WORKDIR /app
ENV HOST=0.0.0.0 PORT=8080 CONFERENCE_DB=/app/data/conference.db
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1

COPY server.py .
COPY static/ static/
RUN mkdir -p /app/data && chown 10001:10001 /app/data

USER 10001:10001
EXPOSE 8080
CMD ["python", "server.py"]

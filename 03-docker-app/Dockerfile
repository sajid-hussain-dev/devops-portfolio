FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
USER nobody
EXPOSE 8000
CMD ["gunicorn", "-b", "0.0.0.0:8000", "app:app"]
LABEL org.opencontainers.image.source=https://github.com/sajid-hussain-dev/devops-beginner-projects
LABEL org.opencontainers.image.source=https://github.com/sajid-hussain-dev/devops-beginner-projects

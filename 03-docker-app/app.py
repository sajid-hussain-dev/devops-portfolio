import os
from flask import Flask
from redis import Redis

app = Flask(__name__)
db = Redis(host=os.getenv("REDIS_HOST", "localhost"))


@app.get("/")
def home():
    return f"Total visits: {db.incr('visits')}\n"


@app.get("/health")
def health():
    return {"status": "ok"}

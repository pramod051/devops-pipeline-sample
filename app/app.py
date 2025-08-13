
from flask import Flask, jsonify
import os, socket

app = Flask(__name__)

@app.route("/")
def hello():
    return f"Hello, DevOps! Running in {os.getenv('APP_ENV','dev')} on host {socket.gethostname()}."

@app.route("/healthz")
def health():
    return jsonify(status="ok")

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", 5000)))

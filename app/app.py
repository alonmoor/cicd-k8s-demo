from flask import Flask, jsonify
import os

app = Flask(__name__)
VERSION = os.getenv("APP_VERSION", "dev")


@app.route("/")
def index():
    return jsonify(message="Hello from Kubernetes CI/CD - v5", version=VERSION)


@app.route("/healthz")
def healthz():
    return "broken", 500


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)

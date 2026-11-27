"""KRONVEX Public REST API v1 — Python Example (zero API key required)."""
import urllib.request
import json

URL = "https://api.kronvex.org/v1/models/recommend?ramGb=16"
with urllib.request.urlopen(URL, timeout=10) as resp:
    payload = json.loads(resp.read().decode("utf-8"))
    print(json.dumps(payload, indent=2))

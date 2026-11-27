#!/usr/bin/env sh
# KRONVEX Public REST API v1 — Quick cURL Examples (Zero Auth)
set -e

curl -sS "https://api.kronvex.org/v1/health"
echo ""
curl -sS "https://api.kronvex.org/v1/search?q=webgpu&limit=3&fields=type,id,title,url"
echo ""
curl -sS "https://api.kronvex.org/v1/models/recommend?ramGb=16"
echo ""
curl -sS "https://api.kronvex.org/v1/research/1/bibtex"
echo ""
curl -sS -X POST "https://api.kronvex.org/v1/batch" \
  -H "Content-Type: application/json" \
  -d '{"calls":[{"id":"models","path":"/v1/models/recommend?ramGb=16"},{"id":"paper1","path":"/v1/research/1/bibtex"}]}'
echo ""

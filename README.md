<div align="center">

# KRONVEX Official Public REST API v1 (`kronvex-api`)

**Unified Edge Gateway: REST `/v1/*` · OpenAPI 3.1.0 · Postman v2.1 · `api-anything` Tier-1 · MCP `/mcp`**

[![CI](https://github.com/KRONVEX/kronvex-api/actions/workflows/ci.yml/badge.svg)](https://github.com/KRONVEX/kronvex-api/actions/workflows/ci.yml)
[![Live API](https://img.shields.io/badge/Live%20API-api.kronvex.org%2Fv1-10B981?style=flat-square)](https://api.kronvex.org/v1/health)
[![OpenAPI](https://img.shields.io/badge/OpenAPI-3.1.0-00D4FF?style=flat-square)](spec/openapi.json)
[![Dependencies](https://img.shields.io/badge/dependencies-0-22E53A?style=flat-square)](package.json)
[![License](https://img.shields.io/badge/license-Apache%202.0-FFE024?style=flat-square)](LICENSE)

[Live Interactive Explorer](https://kronvex.org/api-docs) · [OpenAPI 3.1 Contract](spec/openapi.json) · [Postman Collection](spec/kronvex.postman_collection.json) · [Code-Mode MCP](https://github.com/KRONVEX/kronvex-mcp) · [Official CLI](https://github.com/KRONVEX/kronvex-cli)

</div>

---

## Standardized Tier-1 JSON Envelope

Every `/v1/*` response returns a deterministic, zero-auth JSON envelope with latency telemetry:

```json
{
  "ok": true,
  "class": "ok",
  "tier": 1,
  "version": "1.0.0",
  "ms": 5,
  "data": {}
}
```

## Endpoints (`https://api.kronvex.org`)

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/v1/health` | Service health, surfaces & endpoint index |
| `GET` | `/v1/search?q=&category=&limit=&fields=` | Unified fuzzy search with token-saving `fields=` projection |
| `GET` | `/v1/apps` · `/v1/apps/:id` | Signed Windows & Android cross-platform apps |
| `GET` | `/v1/models` · `/v1/models/:id` | Local-first WebGPU/ONNX & GGUF AI models |
| `GET` | `/v1/models/recommend?ramGb=16` | Hardware-fitted local AI model recommendations |
| `GET` | `/v1/skills` · `/v1/skills/:id` | Curated `SKILL.md` workflows for AI coding agents |
| `GET` | `/v1/research` · `/v1/research/:id` | Top 21 frontier AI & computing arXiv papers |
| `GET` | `/v1/research/:id/bibtex` | Instant verified BibTeX citation export |
| `GET` | `/v1/top21?board=github|hf|weekly` | Live 6h synced GitHub & Hugging Face Top 21 radar |
| `GET` | `/v1/services` · `/v1/work` · `/v1/playbook?q=` | Engineering services, case studies & 16-term AI/GEO glossary |
| `POST` | `/v1/batch` | Execute up to 10 read operations in 1 HTTP round-trip |
| `GET` | `/openapi.json` | Formal OpenAPI 3.1.0 specification |
| `POST` | `/mcp` | Stateless NexusMCP Code-Mode Streamable HTTP gateway |

## Quick Examples

```bash
# Field-projected search (minimal tokens)
curl -sS "https://api.kronvex.org/v1/search?q=webgpu&limit=3&fields=type,id,title"

# Multi-endpoint batch call in 1 HTTP round-trip
curl -sS -X POST "https://api.kronvex.org/v1/batch" \
  -H "Content-Type: application/json" \
  -d '{"calls":[{"id":"models","path":"/v1/models/recommend?ramGb=16"},{"id":"paper1","path":"/v1/research/1/bibtex"}]}'
```

See [examples/](examples/) for `curl.sh`, `node-fetch.mjs`, and `python-requests.py`.

## Contracts & Ecosystem Import

- **OpenAPI 3.1.0:** [spec/openapi.json](spec/openapi.json) (import into Swagger, Custom GPT Actions, LangChain, Vercel AI SDK, n8n, Zapier)
- **Postman v2.1 Collection:** [spec/kronvex.postman_collection.json](spec/kronvex.postman_collection.json)
- **api-anything Tier-1 Spec:** [spec/kronvex.api-anything.json](spec/kronvex.api-anything.json)

## Contract Verification Tests

```bash
npm test
```

## License & Security

- Licensed under [Apache-2.0](LICENSE).
- Security disclosures: [KRONVEX Security Policy](https://github.com/KRONVEX/.github/blob/main/SECURITY.md).

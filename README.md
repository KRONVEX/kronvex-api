<p align="center">
  <a href="https://kronvex.org/api-docs">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="./assets/hero-dark.svg" />
      <source media="(prefers-color-scheme: light)" srcset="./assets/hero-light.svg" />
      <img alt="KRONVEX API — Unified Edge REST API v1 &amp; OpenAPI 3.1.0 Gateway" src="./assets/hero-dark.svg" width="100%" />
    </picture>
  </a>
</p>

<p align="center">
  <a href="https://github.com/KRONVEX/kronvex-api/actions/workflows/ci.yml">
    <img src="https://img.shields.io/github/actions/workflow/status/KRONVEX/kronvex-api/ci.yml?branch=main&style=for-the-badge&logo=githubactions&logoColor=white&label=CI" alt="CI Status" />
  </a>
  <a href="https://api.kronvex.org/v1/health">
    <img src="https://img.shields.io/badge/Live%20API-api.kronvex.org%2Fv1-00D4FF?style=for-the-badge&logo=cloudflare&logoColor=070B14" alt="Live API" />
  </a>
  <a href="spec/openapi.json">
    <img src="https://img.shields.io/badge/OpenAPI-3.1.0-22E53A?style=for-the-badge&logo=openapiinitiative&logoColor=070B14" alt="OpenAPI 3.1.0" />
  </a>
  <a href="spec/kronvex.postman_collection.json">
    <img src="https://img.shields.io/badge/Postman-v2.1%20Collection-FFE024?style=for-the-badge&logo=postman&logoColor=070B14" alt="Postman v2.1" />
  </a>
  <a href="LICENSE">
    <img src="https://img.shields.io/badge/License-Apache%202.0-0D1628?style=for-the-badge&labelColor=FF2E4C" alt="Apache-2.0 License" />
  </a>
</p>

<p align="center">
  <a href="https://kronvex.org/api-docs"><b>Interactive API Explorer</b></a> &nbsp;·&nbsp;
  <a href="spec/openapi.json"><b>OpenAPI 3.1 Spec</b></a> &nbsp;·&nbsp;
  <a href="spec/kronvex.postman_collection.json"><b>Postman Collection</b></a> &nbsp;·&nbsp;
  <a href="spec/kronvex.api-anything.json"><b>api-anything Tier-1</b></a> &nbsp;·&nbsp;
  <a href="#complete-endpoint-reference"><b>21 Endpoints</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/KRONVEX/kronvex-mcp"><b>MCP Server</b></a> &nbsp;·&nbsp;
  <a href="https://github.com/KRONVEX/kronvex-cli"><b>CLI</b></a>
</p>

---

## Unified Three-Surface Edge Architecture

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="./assets/architecture-dark.svg" />
    <source media="(prefers-color-scheme: light)" srcset="./assets/architecture-light.svg" />
    <img alt="KRONVEX Unified 3-Surface Cloudflare Edge Gateway Architecture" src="./assets/architecture-dark.svg" width="100%" />
  </picture>
</p>

A single zero-dependency **Cloudflare Workers** edge gateway powers **both `https://api.kronvex.org` and `https://mcp.kronvex.org`** at `4–5ms` edge execution time — delivering **zero-auth REST `/v1/*`**, formal **OpenAPI 3.1.0 + Postman v2.1 + `api-anything` Tier-1 contracts**, and **Code-Mode MCP `/mcp`** from one auditable codebase.

---

## Standardized Tier-1 JSON Envelope

Every `/v1/*` response returns a predictable, strongly typed envelope with built-in edge latency telemetry (`ms`) and structured error classes:

```json
{
  "ok": true,
  "class": "ok",
  "tier": 1,
  "version": "2.1.0",
  "ms": 4,
  "data": {
    "query": "webgpu",
    "total": 3,
    "results": [
      { "type": "model", "id": "qwen2.5-coder-7b-q4", "title": "Qwen 2.5 Coder 7B (WebGPU)" }
    ]
  }
}
```

---

## Live Quickstart (Zero Auth Required)

### 1. Field-Projected Search (Trim Response Tokens by 75%+)
```bash
curl -sS "https://api.kronvex.org/v1/search?q=webgpu&limit=3&fields=type,id,title"
```

### 2. Multi-Read Batch Execution (Up to 10 Queries in 1 HTTP Round-Trip)
```bash
curl -sS -X POST "https://api.kronvex.org/v1/batch" \
  -H "Content-Type: application/json" \
  -d '{
    "calls": [
      { "id": "hw", "path": "/v1/models/recommend?ramGb=16" },
      { "id": "cite", "path": "/v1/research/1/bibtex" },
      { "id": "radar", "path": "/v1/top21?board=github&limit=5" }
    ]
  }'
```

<details>
<summary><b>Node.js (native fetch) &amp; Python (requests) quick examples</b></summary>

#### Node.js (`>=18`, zero dependencies — see [examples/node-fetch.mjs](examples/node-fetch.mjs))
```javascript
const res = await fetch('https://api.kronvex.org/v1/models/recommend?ramGb=16');
const { ok, ms, data } = await res.json();
console.log({ ok, edgeMs: ms, count: data.models.length });
```

#### Python (see [examples/python-requests.py](examples/python-requests.py))
```python
import requests

r = requests.get("https://api.kronvex.org/v1/research/1/bibtex", timeout=10)
payload = r.json()
print(payload["data"]["bibtex"])
```

</details>

---

## Complete Endpoint Reference (`https://api.kronvex.org`)

| Group | Method | Endpoint | Key Parameters &amp; Capabilities |
| :--- | :---: | :--- | :--- |
| **Core** | `GET` | `/v1/health` | Service health, active surfaces &amp; full route index |
| **Core** | `GET` | `/v1/search` | `q` *(required)*, `category`, `limit`, `fields` (comma-separated projection) |
| **Batch** | `POST` | `/v1/batch` | Execute `1..10` internal `GET /v1/*` calls atomically in one HTTP trip |
| **Apps** | `GET` | `/v1/apps` · `/v1/apps/:id` | Signed Windows &amp; Android cross-platform application metadata |
| **Projects** | `GET` | `/v1/projects` · `/v1/projects/:id` | 11 open-source GitHub repos, AI Academy &amp; 7 Golden Templates (direct `.ZIP`) |
| **Blog** | `GET` | `/v1/blog` · `/v1/blog/:slug` | Daily KRONVEX Blog engineering, languages, AI &amp; science dispatches |
| **Local AI** | `GET` | `/v1/models` · `/v1/models/:id` | Local-first WebGPU/ONNX &amp; GGUF model catalog |
| **Local AI** | `GET` | `/v1/models/recommend` | `ramGb` *(e.g. 8, 16, 32)* — hardware-fitted local AI model recommender |
| **Skills** | `GET` | `/v1/skills` · `/v1/skills/:id` | 12 official published KRONVEX `SKILL.md` `.zip` packages |
| **Research** | `GET` | `/v1/research` · `/v1/research/:id` | Top 21 landmark AI &amp; computing arXiv papers |
| **Research** | `GET` | `/v1/research/:id/bibtex` | Verified instant BibTeX citation string |
| **Radar** | `GET` | `/v1/top21` | `board=github\|hf\|weekly`, `limit` — 6h auto-synced frontier repo/model radar |
| **Org** | `GET` | `/v1/services` · `/v1/work` | Engineering capabilities &amp; audited production case studies |
| **Playbook** | `GET` | `/v1/playbook` | `q` — 16-term AI, SEO/GEO/AEO &amp; engineering systems glossary |
| **Contracts** | `GET` | `/openapi.json` | Formal OpenAPI 3.1.0 specification (CORS open) |
| **MCP** | `POST` | `/mcp` | Stateless Code-Mode MCP Streamable HTTP gateway (`100/100` audit) |

### Error Classes & HTTP Status Contract
- `200 OK` (`class: "ok"`) — Deterministic Tier-1 envelope with `X-Kronvex-Tier: 1`
- `400 Bad Request` (`class: "validation_error"`) — Missing/invalid query parameters or batch bounds (`>10` calls)
- `404 Not Found` (`class: "not_found"`) — Unknown entity ID or route
- `410 Gone` (`class: "deprecated_transport"`) — Legacy `/sse` endpoint retired in favor of Streamable HTTP `/mcp`
- `413 Payload Too Large` — Enforces strict `4 MiB` request body protection

---

## Ecosystem & AI-Framework Contract Import

| Artifact | Path / Live URL | Ready For |
| :--- | :--- | :--- |
| **OpenAPI 3.1.0** | [spec/openapi.json](spec/openapi.json) · [Live](https://api.kronvex.org/openapi.json) | Swagger UI, Redoc, Custom GPT Actions, LangChain, Vercel AI SDK, n8n, Zapier |
| **Postman v2.1** | [spec/kronvex.postman_collection.json](spec/kronvex.postman_collection.json) | One-click Postman Desktop/Web import with pre-built assertions |
| **api-anything Tier-1** | [spec/kronvex.api-anything.json](spec/kronvex.api-anything.json) | Instant `api-anything` proxy &amp; autonomous API discovery agents |

---

## Self-Hosting & Contract Verification

```bash
# Run deterministic OpenAPI 3.1, REST, batch & MCP contract tests
npm test

# Deploy unified gateway to Cloudflare Workers
cd worker && npx wrangler deploy
```

```text
kronvex-api/
├── worker/
│   ├── worker.js                         # Unified Edge Gateway (REST /v1/* + OpenAPI + /mcp)
│   └── wrangler.toml                     # Cloudflare Workers deployment config
├── spec/
│   ├── openapi.json                      # Formal OpenAPI 3.1.0 contract (21 paths)
│   ├── kronvex.postman_collection.json   # Postman v2.1 Collection
│   └── kronvex.api-anything.json         # api-anything Tier-1 specification
├── examples/                             # curl.sh, node-fetch.mjs, python-requests.py
├── assets/                               # Dark/Light adaptive SVG banners & gateway blueprint
├── tests/                                # Contract test suite + deterministic fixtures
└── .github/workflows/ci.yml              # Cross-OS matrix CI (Ubuntu & Windows × Node 20 & 22)
```

---

## KRONVEX Open-Source Ecosystem

<table>
  <thead>
    <tr>
      <th align="left">Repository</th>
      <th align="left">Role in KRONVEX Stack</th>
      <th align="center">Live Surface</th>
      <th align="center">Deps</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a href="https://github.com/KRONVEX/KRONVEX.github.io"><b><code>KRONVEX.github.io</code></b></a></td>
      <td>Flagship Web Platform — Cross-Platform Apps, WebGPU AI &amp; Top-21 Frontier Research</td>
      <td align="center"><a href="https://kronvex.org"><code>kronvex.org</code></a></td>
      <td align="center">Static Edge</td>
    </tr>
    <tr>
      <td><a href="https://github.com/KRONVEX/kronvex-cli"><b><code>kronvex-cli</code></b></a></td>
      <td>35-Capability Agent-Native Terminal, Blog, 12 Skills, 11 Repos, Live MCP, Security/SEO Auditors &amp; Arcade</td>
      <td align="center"><a href="https://kronvex.org/cli"><code>kronvex.org/cli</code></a></td>
      <td align="center"><code>0</code></td>
    </tr>
    <tr>
      <td><a href="https://github.com/KRONVEX/kronvex-mcp"><b><code>kronvex-mcp</code></b></a></td>
      <td>Code-Mode MCP Server (98.4% Token Reduction, 100/100 NexusMCP Audit, HTTP + stdio)</td>
      <td align="center"><a href="https://mcp.kronvex.org/mcp"><code>mcp.kronvex.org</code></a></td>
      <td align="center"><code>0</code></td>
    </tr>
    <tr>
      <td><a href="https://github.com/KRONVEX/kronvex-api"><b><code>kronvex-api</code></b></a></td>
      <td>Unified Edge REST API v1, OpenAPI 3.1.0 Contract, Postman v2.1 &amp; api-anything Spec</td>
      <td align="center"><a href="https://api.kronvex.org/v1/health"><code>api.kronvex.org</code></a></td>
      <td align="center"><code>0</code></td>
    </tr>
  </tbody>
</table>

---

## License & Security

- **License:** [Apache-2.0](LICENSE)
- **Security Policy:** [KRONVEX Security Policy](https://github.com/KRONVEX/.github/blob/main/SECURITY.md)
- **Author & Maintainer:** [Khalid Naami](https://github.com/khalid-naami) (Founder & CEO of KRONVEX · [LinkedIn](https://www.linkedin.com/in/khalid-naami/)) · [kronvex.org](https://kronvex.org) · [KRONVEX LinkedIn](https://www.linkedin.com/company/kronvex-org/)

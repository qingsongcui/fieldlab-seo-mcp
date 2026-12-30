# Security Policy

## Scope & Architecture

- **Free Local MCP Tools (`@fieldlab/seo-mcp`)**: All 6 free tools (`check_ai_crawlers`, `diff_robots_release`, `validate_llms_txt`, `audit_single_url`, `discover_capabilities`, `doctor`) run 100% locally in your Node.js process with zero API key and zero telemetry.
- **Transport Security**: `FIELDLAB_API_URL` enforces `https://` origins (cleartext `http://` is permitted only for local loopback test origins). API keys are never sent over plain HTTP.
- **Local Crawl, Cloud Scoring (Pro)**: When `FIELDLAB_API_KEY` is configured, Pro site audits fetch target URLs locally on your machine and send compact structured payloads to `https://api.fieldlabskills.com`. The cloud API performs deterministic scoring with zero outbound fetches.
- **SSRF & Loopback Protection**: Local fetches block private/link-local/loopback hosts by default unless explicitly opted in via a single `FIELDLAB_LOOPBACK_ORIGIN`.
- **Optional Encrypted Release History**: `FIELDLAB_HISTORY_DIR` is unset by default. When opted in, release snapshots are encrypted at rest with AES-256-GCM in a mode `0700` directory and expire after 35 days.

## Reporting a Vulnerability

Please report security issues privately via the contact on [fieldlabskills.com/support](https://fieldlabskills.com/support/) or message [@George_ONair on X](https://x.com/George_ONair). Do not post API keys or private credentials in public GitHub issues.

# Field Lab SEO & AI Search (GEO) MCP Server (`@fieldlab/seo-mcp`)

[![npm version](https://img.shields.io/npm/v/@fieldlab/seo-mcp)](https://www.npmjs.com/package/@fieldlab/seo-mcp)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Node >= 20](https://img.shields.io/badge/node-%3E%3D20-brightgreen)](https://nodejs.org/)
[![Glama MCP Server](https://glama.ai/mcp/servers/qingsongcui/fieldlab-seo-mcp/badges/card.svg)](https://glama.ai/mcp/servers/qingsongcui/fieldlab-seo-mcp)
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-qingsongcui-fieldlab-seo-mcp-ad12c259/badge.svg)](https://www.tensorblock.co/mcp/servers/github-qingsongcui-fieldlab-seo-mcp-ad12c259)


Deterministic **Technical SEO & AI Search (GEO) MCP server** for **Claude Code, Cursor, Codex**, Windsurf, and any Model Context Protocol (MCP) client.

![Field Lab SEO & GEO MCP — From audit to verified fix](https://fieldlabskills.com/assets/art/mcp-terminal-demo.png)

- **6 Free local tools ($0 forever, MIT, zero API key, zero upload)**: RFC 9309 per-path `robots.txt` audit across 15 classic search, AI search, and AI training crawlers (`OAI-SearchBot`, `ChatGPT-User`, `GPTBot`, `Claude-SearchBot`, `Claude-User`, `ClaudeBot`, `PerplexityBot`, `Perplexity-User`, `Google-Extended`, etc.), pre-release `robots.txt` diff, `/llms.txt` validator, single-page technical SEO & JSON-LD audit, capability routing, and diagnostics.
- **Free 85-page SEO & GEO PDF Manual ($0, no email required)**: Download [The Browser SEO Field Guide (85-page PDF)](https://fieldlabskills.com/assets/resources/the-browser-seo-field-guide.pdf) ([manual overview](https://fieldlabskills.com/manual/)) or follow the [How to Do GEO & Technical SEO step-by-step guide](https://fieldlabskills.com/guides/how-to-do-geo/).
- **1 Shared protocol reader**: `get_skill_protocol` serves 2 full Free English execution protocols locally and 18 Pro protocols via authenticated API.
- **4 Optional Pro tool suites ($9/month at [fieldlabskills.com/pricing](https://fieldlabskills.com/pricing/) · [inspect verbatim Pro sample report](https://fieldlabskills.com/sample-report/))**: 17 actions for up to 50-page batch audits, FATAL→REVENUE commercial roasts, ecommerce price/stock & hreflang reciprocity checks, fail-closed release readbacks, 6-stage AI search evidence ledgers, grounded git-apply fix packs with a 20-check anti-slop gate, Proof KB fact sync, SERP URL-overlap clustering, Reddit 4-gate scoring, and A/B MDE sizing.
- **Workflow comparisons**: [SEO MCP vs Screaming Frog](https://fieldlabskills.com/guides/seo-mcp-vs-screaming-frog/) · [SEO & GEO MCP Servers for Claude Code & Cursor](https://fieldlabskills.com/guides/best-seo-geo-mcp-servers/).
- **6 Built-in MCP prompts**: 1 Free (`pre-release-check`) + 5 Pro (`full-site-seo-roast`, `geo-visibility-sprint`, `grounded-content-upgrade`, `migration-and-recovery`, `honest-backlink-data-study`).

---

## Quick Start (Free, Zero API Key)

Requires **Node.js ≥ 20**.

```bash
npx -y @fieldlab/seo-mcp
```

### Claude Code

```bash
claude mcp add fieldlab-seo -- npx -y @fieldlab/seo-mcp
```

### Cursor / Claude Desktop / Windsurf (`mcp.json`)

```json
{
  "mcpServers": {
    "fieldlab-seo": {
      "command": "npx",
      "args": ["-y", "@fieldlab/seo-mcp"]
    }
  }
}
```

### OpenAI Codex (`~/.codex/config.toml`)

```toml
[mcp_servers.fieldlab_seo]
command = "npx"
args = ["-y", "@fieldlab/seo-mcp"]
```

To unlock optional **Field Lab Pro ($9/month)**, add `"env": { "FIELDLAB_API_KEY": "fl_live_..." }` using your client’s secret settings (API key is emailed automatically on checkout and available anytime via passwordless sign-in at [fieldlabskills.com/account](https://fieldlabskills.com/account/)).

Verify your setup anytime by asking your agent to call `doctor`.

---

## All 11 MCP Tools

Every tool is annotated with MCP safety hints (`readOnlyHint: true`, `destructiveHint: false`, `idempotentHint: true`).

| Tool | Tier | Execution | Purpose |
| --- | --- | --- | --- |
| `check_ai_crawlers` | Free | 100% Local | RFC 9309 per-path `robots.txt` check across 15 search, AI search, and training crawlers (offline or live URL). |
| `diff_robots_release` | Free | 100% Local | Pre-release before/after `robots.txt` diff across critical paths with a GitHub PR checklist. |
| `validate_llms_txt` | Free | 100% Local | Validate `/llms.txt` or `/llms-full.txt` structure, canonical links, and optional live link reachability. |
| `audit_single_url` | Free | 100% Local | Single-page HTTP status, redirect chains, canonical, noindex/X-Robots-Tag, JSON-LD syntax, and CSR readability. |
| `discover_capabilities` | Free | 100% Local | Route a natural-language SEO or GEO task to the matching tool and protocol slug from all 20 protocols. |
| `doctor` | Free | 100% Local | Verify local engine health, HTTPS API origin security, and optional Pro key validity/expiry. |
| `get_skill_protocol` | Free / Pro | Local + API | Return 2 Free protocols locally or fetch 18 Pro protocols via authenticated API. |
| `pro_site_audit_and_roast` | Pro | Local crawl + API | `batch_audit`, `roast`, `commerce_audit`, `hreflang_audit`, `verify_redirects`, `verify_release`, `launch_handoff`. |
| `pro_geo_evidence_and_intents` | Pro | Local crawl + API | `map_intents` (incl. query-only Search Console import), `score_evidence` (6-stage ledger), `engine_probe`, `compare_waves`. |
| `pro_content_and_facts` | Pro | Cloud API | `forge_fix_pack` (grounded unified git diffs), `route_facts` (Proof KB sync), `unslop_check` (20-check English linter). |
| `pro_growth_and_serp` | Pro | Cloud API | `cluster_serp` (locale/device-guarded URL overlap), `score_reddit` (4-gate human queue), `sample_size` (Z-test MDE). |

---

## Why Deterministic MCP Instead of Prompt-Only SEO Skills?

Prompt-only skill files tell an LLM what to check, but models routinely misread RFC 9309 `robots.txt` longest-match rules, treat 503/403/HTML bot challenges as "allowed", invent numbers in copy rewrites, or drop zero-citation runs from GEO denominators.

`@fieldlab/seo-mcp` pairs cleanly with any coding-agent skill workflow by giving your agent **deterministic verification**:
- Never coerces 5xx / timeout / 403 / HTML challenges to "allowed".
- Separates search discovery bots (`OAI-SearchBot`, `Claude-SearchBot`, `PerplexityBot`) from training bots (`GPTBot`, `ClaudeBot`, `Google-Extended`).
- Every report carries explicit scope, coverage counts, exact rule locators, and a SHA-256 evidence fingerprint.

---

## Privacy, Security & Architecture

- **Free tools run 100% locally**: zero API key, zero upload, zero telemetry.
- **Local crawl, cloud scoring for Pro**: Pro site audits crawl target URLs locally on your machine and send compact structured payloads over HTTPS (`https://api.fieldlabskills.com`) for deterministic scoring; the cloud API makes zero outbound fetches to your sites.
- **Optional encrypted local history**: set `FIELDLAB_HISTORY_DIR` to a private (`0700`) absolute directory to persist AES-256-GCM encrypted Pro release baselines for 35 days across MCP restarts (`verify_release` with `beforeSnapshotId`). Unset by default.
- See [SECURITY.md](SECURITY.md) for the full security model and reporting policy.

---

## Free Companion Browser Tools, Original Research & 85-Page PDF

- **100-Site Interactive Benchmark (Dec 2026)**: [AI Crawlers & `llms.txt`: A Study of 100 Tech Websites](https://fieldlabskills.com/research/ai-crawler-benchmark/) · [Download CSV dataset](https://fieldlabskills.com/research/ai-crawler-benchmark/data.csv) (powered by `@fieldlab/seo-mcp`)
- **How to Do GEO & Technical SEO (Step-by-Step Guide)**: [fieldlabskills.com/guides/how-to-do-geo](https://fieldlabskills.com/guides/how-to-do-geo/)
- **Free 85-Page PDF Manual (No Signup)**: [The Browser SEO & GEO Field Guide](https://fieldlabskills.com/manual/) · [Direct 85-Page PDF](https://fieldlabskills.com/assets/resources/the-browser-seo-field-guide.pdf)
- **MCP Setup & Protocol Catalog**: [fieldlabskills.com/mcp](https://fieldlabskills.com/mcp/)
- **Free Browser Tools**: [AI Crawler Checker](https://fieldlabskills.com/tools/ai-crawler-checker/) · [llms.txt Checker & Validator](https://fieldlabskills.com/tools/llms-txt-validator/) · [robots.txt Release Diff](https://fieldlabskills.com/tools/robots-diff/)
- **AI Search Checklist Repo**: [qingsongcui/ai-search-visibility-checklist](https://github.com/qingsongcui/ai-search-visibility-checklist)
- **Pricing**: Free Local MCP ($0, MIT) · [Field Lab Pro ($9/month, 30-day refund)](https://fieldlabskills.com/pricing/)
- **Partner Program**: SEO educators, tool directories, and newsletter authors earn **30% lifetime recurring commission** (180-day attribution) — [join the Field Lab Partner Program](https://affiliates.creem.io/join/fieldlab)

---

## Try & Inspect on Glama

You can inspect `@fieldlab/seo-mcp` on the [Glama MCP Server Directory](https://glama.ai/mcp/servers/qingsongcui/fieldlab-seo-mcp) before installing:

- Browse all 11 tools, parameters, and quality checks on [glama.ai/mcp/servers/qingsongcui/fieldlab-seo-mcp](https://glama.ai/mcp/servers/qingsongcui/fieldlab-seo-mcp)
- Test the server online using [Glama MCP Inspector](https://glama.ai/mcp/inspector)

## License

The published `@fieldlab/seo-mcp` client package, its 6 local tools, its 2 free protocols, and this repository are licensed under the [MIT License](LICENSE). Third-party open-source license notices for bundled dependencies ship inside the npm package in `THIRD_PARTY_LICENSES.txt`.

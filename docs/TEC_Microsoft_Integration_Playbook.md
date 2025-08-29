# TEC Microsoft Integration Playbook (Outlook-only baseline)

Purpose: Consolidate comms and workflows into Microsoft 365 while keeping TEC’s Axioms, provenance, and local-first defaults.

## Objectives
- Single inbox: Outlook-only for TEC (aliases ok), shared mailboxes for projects.
- Copilot usage: retrieval grounded in OneDrive/SharePoint with clear data boundaries.
- Learn Plan Arc I: targeted upskilling to ship RAG+MCP confidently.
- Naming & labels: consistent TEC namespace across repos, Azure, and docs.
- Day-2 ops: repeatable maintenance loop for ingest, vectors, and API.

## Outlook-only Email
- Primary: yourname@tec.studio (example). Aliases: ops@, releases@, legal@.
- Rules: move platform noise → folders; pin canonical threads; @mentions → Follow Up.
- Shared mailboxes: projects/{anthology|tooling|bizdev}. Restrict external send-as.
- Security: MFA required. Safe senders limited. No auto-forward outside tenant.

## Copilot for M365 (guardrails)
- Retrieval scope: OneDrive (TEC workspace), SharePoint (TEC Canon & Releases). Exclude personal.
- Prompt conventions: include context shards (release, project, asset ID); require sources.
- Generated outputs must include Sources and a brief Axiom check (4 & 7).
- DLP: block sharing of artifacts with missing provenance.json.

## Learn Plan — Arc I (4–6 weeks)
- Azure AI Search + RAG basics (docs + quickstarts)
- Azure OpenAI (responsible AI, grounding, content filters)
- Azure Container Apps or App Service basics (deployment, logs)
- GitHub Actions fundamentals + Bicep overview
- Optional: MCP server patterns (tooling, contracts)

## Namespace & Naming
- Email: aliases = short, role-based. No project names in personal mail.
- Repos: tec-<area>-<artifact> (e.g., tec-asimov-engine, tec-nwo).
- Azure: tec-<svc>-<env>-<suffix> (rg: tec-rg-prod-core, aca: tec-aca-dev-rag).
- Labels: [TEC], [Canon], [Release], [Ops], [Learn], [Risk].

## Day-2 Ops (local-first)
- Daily maintenance loop:
  1) Clean curated research
  2) Curated copy from Drive
  3) Ingest with MODEL_EMBED=local
  4) Serve RAG API locally
- In VS Code: run tasks → Clean TEC-Research (execute) → Curated Copy (execute) → Ingest (local) → Serve RAG API (local).
- Vector reset (occasionally): run Datastore reset, then re-ingest.

## Provenance & Axioms
- Every artifact: provenance.json with source, rights, and cost_estimate.
- Block publication if Axiom 4 or 7 fail (Justifiable Force, Transparency Mandate).

## Next Steps
- Finish repo clones under external/. Keep excluded from search.
- Optionally wire an Azure environment with Bicep later; remain local-first now.
- Promote this doc link in README.md and pin in Project Manager.

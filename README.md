# HF-CRM

Eigenes CRM für HF-Consult (Finanzberatung, Einzelunternehmen, M365-Tenant `hf-consult.de`).
Eine Datenbank (Azure SQL, Free Offer), bereitgestellt über **Data API builder (DAB) / SQL MCP Server** als REST + MCP.

> **Agenten:** zuerst `CLAUDE.md` lesen, dann `docs/STATUS.md`.

## Konsumenten

| Konsument | Zugriff | Zweck |
|---|---|---|
| Claude-Routine (Cloud, Max-Abo) | Custom Connector → SQL MCP Server | Termin-Vor-/Nachbereitung, Ablauferinnerungen, Quartalstermine |
| Claude-Artefakt (Dashboard) | `mcp`-Capability über denselben Connector | Mandanten durchtabben, live laden |
| Copilot-Agent (Copilot Studio) | Azure SQL als Wissensquelle (nur lesen) | Interaktive Abfragen in Teams/Chat |
| Später: Telegram-Bot | Cloudflare Worker → Routine-`/fire` | Proaktive Kommunikation Hugo + Ehefrau |

## Architektur

```
Claude-Routine ──┐
                 ├─► SQL MCP Server / DAB (Container App, mcp.hf-consult.de) ─► Azure SQL (Free, Germany West Central)
Claude-Artefakt ─┘          ▲ Entra-JWT                                            ▲
                                                                                    │ Service Principal (db_datareader)
Copilot-Agent (Copilot Studio) ─────────────────────────────────────────────────────┘

Telegram ─► Cloudflare Worker (Allowlist Hugo+Frau) ─► POST /fire ─► Claude-Routine   (Phase 7)
```

## Repo-Struktur

```
hf-crm/
├─ CLAUDE.md                 # Regeln für Agenten (zuerst lesen)
├─ README.md
├─ HANDOVER.md               # aktueller Stand für einen neuen Chat, nächste Schritte, Start-Prompt
├─ HANDOVER-CLOUD.md         # ersetzt durch HANDOVER.md (historisch)
├─ HANDOVER-LOKAL.md         # erledigt (Azure-Setup + Connector, 2026-11-12)
├─ docs/
│  ├─ STATUS.md              # Ist-Stand, nächster Schritt, offene Punkte
│  ├─ ARCHITEKTUR.md         # Gesamtbild mit Diagrammen (Login-Ablauf, Sicherheit, Deployment)
│  ├─ BETRIEB.md             # Runbook: erweitern, ausrollen, Logs, Fehlerbilder, Wartung
│  ├─ LOG.md                 # chronologisches Setup-Log
│  ├─ LOKALE-SESSION.md      # Setup + Start-Prompt für lokale Session (Windows)
│  ├─ 00-entscheidungen.md
│  ├─ 01-azure-basis.md      # Phase 1+2: Abo, Budget, SQL
│  ├─ 02-schema.md           # Phase 3: Gedächtnis-Konzept, Tabellen-Kandidaten (Schema noch nicht final)
│  ├─ 03-dab-mcp.md          # Phase 4
│  ├─ 04-claude-connector.md # Phase 5
│  ├─ 05-copilot.md          # Phase 6
│  ├─ 06-trigger-telegram.md # Phase 7
│  ├─ 07-dashboard.md        # Phase 8
│  ├─ 08-update-termin.md    # Ablauf Update-Termine, Vorbereitung, 2 Artefakte je Mandant, Depot, Themen-Radar
│  ├─ 09-neumandant.md       # Prozess neue Mandanten: Analyse, Konzept, Fragerunde, Agent-Aufgaben (Abschluss offen)
│  ├─ 10-mandanten-artefakt.md # Ziel: 1 Mandant = 1 Artefakt statt VVO-Präsentation
│  └─ HANDOVER-2026-11-11.md # ursprüngliches Übergabedokument
├─ infra/                    # alle Azure-Aktionen als Skript
├─ db/
│  ├─ apply.sh               # SQL-Datei als Entra-Admin ausführen
│  ├─ migrations/            # Schema, nummeriert (leer, Schema offen)
│  └─ setup/                 # DB-User/Rechte (kein Schema)
├─ agent/                    # Agent-Handbuch (README.md), Arbeitsweise (arbeitsweise.md), Fachwissen, Vorlagen (vorlagen/), Lesehilfen (tools/), keine Mandantendaten
├─ .claude/skills/           # Skills für den Agenten (kfz-vergleich, bu-vergleich)
├─ dab/                      # dab-config.json, Caddyfile, start.sh, Dockerfile (DAB + Türsteher)
├─ dashboard/                # HTML des Claude-Artefakts (Phase 8)
└─ .github/workflows/        # Image-Build nach ghcr.io
```

## Lokal weiterarbeiten (PC/Laptop)

```bash
git clone https://github.com/HugoFigueiras-hfconsult/hf-crm.git
```

```bash
cd hf-crm && git pull
```

Voraussetzungen und Stolpersteine für eine lokale Claude-Code-Session: `docs/LOKALE-SESSION.md`. Neuer Chat (lokal oder Cloud): `HANDOVER.md`.

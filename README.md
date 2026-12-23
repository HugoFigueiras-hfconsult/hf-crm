# HF-CRM

Arbeitsgrundlage für HF-Consult (Finanzberatung, Einzelunternehmen, M365-Tenant `hf-consult.de`): Arbeitsanweisungen, Fachwissen, Vorlagen und Skills, mit denen Claude Hugos Mandantenarbeit erledigt. Dazu der Bauplan einer eigenen Datenbank, die **zurückgestellt** ist.

> **Claude-Sessions:** zuerst `CLAUDE.md` lesen, dann `docs/STATUS.md`.

## So läuft es (seit 2026-12-24)

Hugo steuert alles aus dem **Claude-Projekt „HF-Consult“**. Einen eigenen Agenten gibt es nicht.

```
Hugo ─► Claude-Projekt „HF-Consult“ ─┬─► Outlook + OneDrive (Microsoft-365-Connector): Mails, Unterlagen, Profil je Mandant
                                     ├─► Browser: JDC, NAFI, Morgen & Morgen (Hugo meldet sich an)
                                     ├─► Artefakte: Präsentation je Mandant
                                     └─► dieses Repo: Regeln, Fachwissen, Vorlagen, Skills (keine Mandantendaten)

Zurückgestellt: Azure SQL + MCP-Server (mcp.hf-consult.de), steht bereit, ist leer
Verworfen:      Copilot Studio, Telegram-Bot
```

Warum: `docs/00-entscheidungen.md` (2026-12-24). Technik der zurückgestellten Datenbank: `docs/ARCHITEKTUR.md`.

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
│  ├─ 02-schema.md           # Phase 3: Gedächtnis-Konzept, Datenmodell v1 (freigegeben, zurückgestellt)
│  ├─ 03-dab-mcp.md          # Phase 4
│  ├─ 04-claude-connector.md # Phase 5
│  ├─ 05-copilot.md          # Phase 6 (verworfen)
│  ├─ 06-trigger-telegram.md # Phase 7 (verworfen)
│  ├─ 07-dashboard.md        # Phase 8 (zurückgestellt)
│  ├─ 08-update-termin.md    # Ablauf Update-Termine, Vorbereitung, 2 Artefakte je Mandant, Depot, Themen-Radar
│  ├─ 09-neumandant.md       # Prozess neue Mandanten: Analyse, Konzept, Fragerunde, Agent-Aufgaben (Abschluss offen)
│  ├─ 10-mandanten-artefakt.md # Ziel: 1 Mandant = 1 Artefakt statt VVO-Präsentation
│  └─ HANDOVER-2026-11-11.md # ursprüngliches Übergabedokument
├─ infra/                    # alle Azure-Aktionen als Skript
├─ db/
│  ├─ apply.sh               # SQL-Datei als Entra-Admin ausführen
│  ├─ migrations/            # Schema, nummeriert (001 freigegeben, zurückgestellt)
│  └─ setup/                 # DB-User/Rechte (kein Schema)
├─ agent/                    # Agent-Handbuch (README.md), Arbeitsweise (arbeitsweise.md), Fachwissen, Vorlagen (vorlagen/), Lesehilfen (tools/), keine Mandantendaten
├─ .claude/skills/           # Skills für den Agenten (kfz-vergleich, bu-vergleich)
├─ dab/                      # dab-config.json, Caddyfile, start.sh, Dockerfile (DAB + Türsteher)
├─ dashboard/                # Vorlage des Mandanten-Artefakts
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

#!/usr/bin/env bash
# Zentrale Namen/Region für HF-CRM. KEINE Secrets in dieser Datei.
# Wird von allen anderen Skripten gesourct:  source "$(dirname "$0")/00-vars.sh"
#
# Werte, die erst nach einem Schritt bekannt sind, hier nachtragen und committen
# (IDs sind keine Secrets).

# --- Plattform ---------------------------------------------------------------
# Git Bash (Windows): verhindert, dass Argumente mit "/" in Windows-Pfade umgewandelt werden.
export MSYS_NO_PATHCONV=1
# Temp-Dateien für JSON-Bodies (az unter Windows zerlegt Inline-JSON, daher immer @datei)
HFCRM_TMP="${TMPDIR:-${TEMP:-/tmp}}/hf-crm"
# Git Bash: /c/Users/… in C:/Users/… umwandeln, sonst findet das Windows-az die Datei nicht (MSYS_NO_PATHCONV=1)
command -v cygpath >/dev/null 2>&1 && HFCRM_TMP=$(cygpath -m "$HFCRM_TMP")
mkdir -p "$HFCRM_TMP"
new_uuid() { cat /proc/sys/kernel/random/uuid 2>/dev/null || uuidgen 2>/dev/null \
  || powershell.exe -NoProfile -Command "[guid]::NewGuid().ToString()" | tr -d '\r'; }

# --- Region / Gruppe ---------------------------------------------------------
LOC=germanywestcentral
RG=rg-hf-crm

# --- Azure SQL ---------------------------------------------------------------
# Global eindeutig. Suffix einmalig zufällig erzeugt (2026-11-11) und FIX.
# Falls der Name belegt ist: neuen Suffix wählen, hier eintragen, LOG-Eintrag.
SQL_SERVER=sql-hf-crm-106af6
SQL_DB=hfcrm
SQL_FQDN="${SQL_SERVER}.database.windows.net"

# --- Container Apps / DAB ----------------------------------------------------
CAE=cae-hf-crm
CA=ca-hf-crm-dab
DAB_IMAGE=ghcr.io/hugofigueiras-hfconsult/hf-crm-dab:latest   # GHCR verlangt Kleinbuchstaben
MCP_HOST=mcp.hf-consult.de
MCP_URL="https://${MCP_HOST}/mcp"
MCP_PUBLIC_ORIGIN="https://${MCP_HOST}"          # Caddy: Discovery-Dokumente zeigen hierauf
MCP_SCOPE="${MCP_URL}/access_as_user"           # Scope der Entra-App hf-crm-mcp (infra/04-entra.sh)

# --- Entra -------------------------------------------------------------------
ENTRA_APP_MCP=hf-crm-mcp          # App-Registrierung für Claude Custom Connector
ENTRA_APP_COPILOT=hf-crm-copilot  # VERWORFEN 2026-12-24 (Copilot Studio), nie angelegt
CLAUDE_REDIRECT_URI=https://claude.ai/api/mcp/auth_callback

# --- Budget ------------------------------------------------------------------
BUDGET_NAME=budget-hf-crm-5eur
BUDGET_AMOUNT=5                   # in Abrechnungswährung (EUR)

# --- Nach Ausführung nachtragen (keine Secrets) ------------------------------
SUBSCRIPTION_ID="b349b1a4-88aa-4b1f-82bf-8b24bbe47daa"  # Azure subscription 1 (FreeTrial), 2026-11-11
TENANT_ID="14cc25a5-e8d0-4504-90dc-cb97d813d29c"        # HF Consulting = hf-consult.de
MCP_APP_CLIENT_ID="c3f40bf1-158a-4fff-8c08-de80976c7875"  # hf-crm-mcp, angelegt 2026-11-12 (infra/04-entra.sh)

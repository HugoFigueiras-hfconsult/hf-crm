# Handover → neuer Chat

Stand: 2026-12-08 · Repo `HugoFigueiras-hfconsult/hf-crm`, Branch `main` · ersetzt den Stand vom 25.11.

## In einer Minute

- **Ziel:** kein klassisches CRM, sondern **Gedächtnis + Verknüpfung** für Hugos Beratungs-Agenten neben JDC (Bestand), OneDrive (Dokumente) und Outlook. Alles dazu: **`agent/README.md`**.
- **Technik:** Azure SQL (noch leer), MCP-Server `https://mcp.hf-consult.de/mcp` (Caddy + DAB 2.1.5), Claude-Connector **HF-CRM** verbunden. Datenmodell v1 **freigegeben** (25.11., Mandant = Haushalt), das SQL ist **noch nicht ausgeführt**.
- **Hybridphase läuft produktiv:** Claude erledigt echte Mandantenaufgaben auf Zuruf:
  - Mails und Anhänge in Outlook lesen, Antworten als **Entwurf**
  - Profil je Mandant als Markdown im OneDrive-Mandantenordner (`Profil <Vorname Nachname>.md`) lesen und fortschreiben
  - **Kfz-Vergleich** in JDC/NAFI und **BU-Vergleich** in Morgen & Morgen über Claude in Chrome rechnen, PDFs herunterladen und in OneDrive ablegen
  - Transkripte und Gegenangebote **fachlich prüfen** (Fehlaussagen mit Primärquelle)
- **Wie Claude dabei arbeitet:** `agent/arbeitsweise.md`. Portal-Abläufe als Skills: `.claude/skills/kfz-vergleich/`, `.claude/skills/bu-vergleich/`. Fachwissen und Kennzahlen: `agent/fachwissen.md`.

## Neuen Chat einrichten (Projekt)

**Claude Code** (Desktop-App oder Terminal) im Ordner des Repos:
- Skills in `.claude/skills/` werden automatisch geladen.
- Nötig: Connector **Microsoft 365** (Outlook, OneDrive), Erweiterung **Claude in Chrome** in Hugos Edge, Connector **HF-CRM** (erst wichtig, wenn das Schema läuft), Websuche.
- Push ins Repo nur mit Hugos GitHub-Konto (`docs/LOKALE-SESSION.md`).

**claude.ai-Projekt:**
- Als Projektwissen mindestens: `CLAUDE.md`, `HANDOVER.md`, `docs/STATUS.md`, `agent/README.md`, `agent/arbeitsweise.md`, `agent/fachwissen.md`, `docs/09-neumandant.md`, `docs/08-update-termin.md`, `docs/10-mandanten-artefakt.md`, `agent/vorlagen/*` (am einfachsten das GitHub-Repo verbinden).
- Die Skill-Ordner `kfz-vergleich` und `bu-vergleich` je als ZIP bei den Skills hochladen.
- Connectors Microsoft 365, HF-CRM und Claude in Chrome aktivieren.
- Kann der Chat nicht ins Repo pushen: Änderungen an der Doku als Text liefern und in einer Claude-Code-Session einpflegen.

## Lesereihenfolge

1. `CLAUDE.md` (Regeln + Zusammenarbeit mit Hugo)
2. `docs/STATUS.md` (Stand, **Fristen**, offene Punkte)
3. `agent/README.md` (was der Agent tut, Werkzeuge, Abläufe, Regeln, Umsetzungsstand)
4. `agent/arbeitsweise.md` (wie Claude Mandantenaufgaben konkret erledigt)
5. Skills `.claude/skills/*/SKILL.md`, `agent/fachwissen.md`
6. `docs/02-schema.md`, `docs/08-update-termin.md`, `docs/09-neumandant.md`, `docs/10-mandanten-artefakt.md`
7. Bei Technikarbeit: `docs/ARCHITEKTUR.md`, `docs/BETRIEB.md`, lokal zusätzlich `docs/LOKALE-SESSION.md`

## Fällig (Stand 08.12.2026)

| Was | Frist | Wer |
|---|---|---|
| Wiedervorlage **O10** (Erstinformation/Datenschutzhinweise) + **O11** (Aufzeichnung, § 18a FinVermV) | seit 07.12. fällig | Agent erinnert, Hugo entscheidet |
| **O1** Azure-Testversion → Pay-As-You-Go, sonst werden Ressourcen deaktiviert | **11.12.2026** | Hugo |
| **O8** Budget-Alarm 5 € (vor der Umstellung) | mit O1 | Hugo |
| Offene Mandantenaufgaben | laut Profilen | Agent liest alle `Profil *.md` unter `Dokumente/VVO Finance/Mandanten/` und nennt Fälliges |

## Nächste Schritte

0. Fälliges oben ansprechen.
1. **Mandantenarbeit in der Hybridphase** wie bisher (`agent/arbeitsweise.md`). Mandanten ohne Profil-Datei: Hugo fragen, ob Claude eins anlegt (aus Transkript und Unterlagen).
2. **Schema ausführen:** Hugo führt `db/migrations/001_init.sql` im Portal-Abfrage-Editor aus (`docs/BETRIEB.md` Abschnitt 3, Weg A). Danach DAB-Entities in `dab/dab-config.json`, Platzhalter `Verbindungstest` entfernen, Image bauen und ausrollen, über den Connector testen. Mit erfundenen Testdaten starten. Dann die Profile aus OneDrive in `Mandant.Profil` übernehmen.
3. **Artefakt-Vorlage v1** prüfen (Hugo): `dashboard/mandant-vorlage.html`, offene Fragen in `dashboard/README.md`, [Artefakt](https://claude.ai/artifact/6cMyozFZmAAhsVzit74XuZ). Kennzahlen-Faktenbox und Referentenansicht: `docs/10-mandanten-artefakt.md`.
4. **Erste Routine:** Analyse-Nachbereitung mit einer echten Analyse als Testfall (Transkript → Profil, Aufgaben, Unterlagen-Mail-Entwurf). Whiteboard-Bild auslesen testen.
5. **Weitere Skills**, sobald ein Fall kommt: z. B. GKV-Vergleich (KassenKompass in JDC), PHV/Hausrat (Mr. Money). Vorgehen wie bei Kfz/BU: am echten Fall erproben, dann als Skill festhalten.
6. Danach: Update-Termin-Routinen, Themen-Radar (`docs/08-update-termin.md`).

## Zusammenarbeit mit Hugo (wichtig)

- Deutsch, **einfache Sprache**. Hugo ist kein Entwickler. Erst erklären, was passiert und warum, Fachbegriffe übersetzen. Bei komplexen Themen **visualisieren**.
- **Alles ins Repo, Commit + Push nach jedem Schritt.** Hugo wechselt zwischen lokalen und Cloud-Sessions.
- Entscheidungen stehen in `docs/00-entscheidungen.md`: nicht neu diskutieren, außer es gibt einen neuen Grund.
- **Fachliche Korrekturen ausdrücklich erwünscht**, immer und ungefragt: Aussagen aus Hugos Gesprächen an Primärquellen prüfen, mit Link, kurz, ohne Belehrung. Hugo hat viele Aussagen von anderen Beratern übernommen und will sie korrigieren.
- Hugo trägt bewusst Risiken (Datenschutz/AVV ausgesetzt, O10/O11 zurückgestellt). Respektieren, nur an die Wiedervorlagen erinnern.
- Vor Aktionen nach außen (Mails senden, Kündigungen, Anträge, eVB, Freigaben) fragen. Mails an Mandanten nur als Entwurf und **schlank**.
- Login macht Hugo: kurz Bescheid geben und weitermachen.
- Im Chat: erst das Ergebnis, dann Tabelle, dann „Was du entscheiden musst“ und Fristen. Annahmen und Weggelassenes offen nennen.

## Daten-Hygiene

- **Keine Mandantendaten ins Repo** (Namen, Lebensumstände, Gesundheit, Zahlen), auch nicht in Commit-Nachrichten oder als „Beispiel“. Ältere Commits enthalten einige neutralisierte Formulierungen, die Historie wurde nicht umgeschrieben.
- Mandantendaten leben in OneDrive (Profil, Prüfungen, PDFs) und Outlook. Temporäre Kopien von Transkripten und PDFs nach der Arbeit löschen.
- Gesundheit nur als Handlungsfolge („Vertrag unbedingt halten“), keine Diagnosen.
- Der VVO-Leitfaden ist VVO-intern und liegt nicht im Repo.

## Technik-Hinweise

- **Cloud-Session:** Azure-Login blockiert (AADSTS530035). SQL ausführen und Ausrollen nur durch Hugo (Portal/Cloud Shell) oder in einer lokalen Session (`docs/BETRIEB.md` Abschnitt 5).
- **Lokale Session auf Hugos PC:** Stolpersteine in `docs/LOKALE-SESSION.md` Abschnitt 5 (u. a. `git push` braucht eigene `hosts.yml` + `GH_CONFIG_DIR`). Auf dem PC fehlen PDF-Werkzeuge: Lesehilfen `agent/tools/pdftxt.py`, `agent/tools/docxtxt.py`.
- **Connector HF-CRM:** erster Aufruf nach Leerlauf bis ca. 25 s. Bei „Authorization failed“ in claude.ai neu verbinden.
- **Microsoft-365-Connector:** Text-Upload bis 1 MB, Datei-Update ersetzt den ganzen Inhalt, Mail-Entwürfe ohne Anhänge. PDFs per Browser hochladen (`agent/arbeitsweise.md` Abschnitt 5).
- **Claude in Chrome:** nur Tabs in der Tab-Gruppe des Agenten. NAFI-Sitzung läuft nach 16 h ab, dann aus JDC neu öffnen.

## Start-Prompt (in den neuen Chat kopieren)

```
Wir arbeiten am Repo HugoFigueiras-hfconsult/hf-crm (mein Beratungs-Agent, Hybridphase).
Lies zuerst CLAUDE.md und HANDOVER.md, dann docs/STATUS.md, agent/README.md und
agent/arbeitsweise.md. Die Skills kfz-vergleich und bu-vergleich beschreiben die Portale.
Erinnere mich an fällige Wiedervorlagen. Lies danach im OneDrive alle Profile unter
Dokumente/VVO Finance/Mandanten/ und nenn mir offene Mandantenaufgaben mit Frist.
Erklär mir alles in einfacher Sprache, prüf meine Fachaussagen immer mit Quelle,
dokumentiere jede Erkenntnis im Repo und pushe nach jedem Schritt.
Keine Mandantendaten ins Repo, Mails an Mandanten nur als Entwurf.
```

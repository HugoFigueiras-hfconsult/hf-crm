# Handover → neuer Chat

Stand: 2026-12-24 · Repo `HugoFigueiras-hfconsult/hf-crm`, Branch `main` · ersetzt den Stand vom 08.12.

## In einer Minute

- **Richtung (Hugo, 24.12.):** Alles wird aus dem Claude-Projekt „HF-Consult“ gesteuert. **Kein eigener Agent**, kein Copilot Studio, kein Telegram-Bot. „Der Agent“ in der Doku meint Claude in diesem Projekt. Handbuch: **`agent/README.md`**.
- **Gedächtnis:** Profil je Mandant als Markdown im OneDrive, neben JDC (Bestand), OneDrive (Dokumente) und Outlook.
- **Technik zurückgestellt:** Azure SQL (leer), MCP-Server `https://mcp.hf-consult.de/mcp`, Connector HF-CRM. Bleibt stehen, wird nicht ausgebaut, `001_init.sql` **nicht** ausführen. Auslöser für die Wiederaufnahme: `docs/00-entscheidungen.md`.
- **Läuft produktiv:** Claude erledigt echte Mandantenaufgaben auf Zuruf:
  - Mails und Anhänge in Outlook lesen, Antworten als **Entwurf**
  - Profil je Mandant als Markdown im OneDrive-Mandantenordner (`Profil <Vorname Nachname>.md`) lesen und fortschreiben
  - **Kfz-Vergleich** in JDC/NAFI und **BU-Vergleich** in Morgen & Morgen über Claude in Chrome rechnen, PDFs herunterladen und in OneDrive ablegen
  - Transkripte und Gegenangebote **fachlich prüfen** (Fehlaussagen mit Primärquelle)
- **Wie Claude dabei arbeitet:** `agent/arbeitsweise.md`. Portal-Abläufe als Skills: `.claude/skills/kfz-vergleich/`, `.claude/skills/bu-vergleich/`. Fachwissen und Kennzahlen: `agent/fachwissen.md`.

## Wo gearbeitet wird

**Claude-Projekt „HF-Consult“** (Hauptweg): Das Repo ist verbunden, Hugo schreibt seine Aufgabe in den Projekt-Chat.
- Nötig: Connector **Microsoft 365** (Outlook, OneDrive), ein Browser für die Portale (**Claude in Chrome** in Hugos Edge oder der eingebaute Browser der Claude-App, Hugo meldet sich an), Websuche.
- **Nicht nötig:** Connector HF-CRM (zurückgestellt).

**Claude Code lokal** im Ordner des Repos: nur für Technikarbeit an Azure (`docs/LOKALE-SESSION.md`), derzeit nicht gebraucht.

## Lesereihenfolge

1. `CLAUDE.md` (Regeln + Zusammenarbeit mit Hugo)
2. `docs/STATUS.md` (Stand, **Fristen**, offene Punkte)
3. `agent/README.md` (was Claude tut, Werkzeuge, Abläufe, Regeln, Umsetzungsstand)
4. `agent/arbeitsweise.md` (wie Claude Mandantenaufgaben konkret erledigt)
5. Skills `.claude/skills/*/SKILL.md`, `agent/fachwissen.md`
6. `docs/02-schema.md`, `docs/08-update-termin.md`, `docs/09-neumandant.md`, `docs/10-mandanten-artefakt.md`
7. Bei Technikarbeit: `docs/ARCHITEKTUR.md`, `docs/BETRIEB.md`, lokal zusätzlich `docs/LOKALE-SESSION.md`

## Fällig (Stand 24.12.2026)

| Was | Frist | Wer |
|---|---|---|
| Wiedervorlage **O10** (Erstinformation/Datenschutzhinweise) + **O11** (Aufzeichnung, § 18a FinVermV) | seit 07.12. fällig | Agent erinnert, Hugo entscheidet |
| ~~O1~~ Azure-Testversion → Pay-As-You-Go | ✅ 09.12.2026 erledigt | – |
| ~~O8~~ Budget-Alarm 5 € (`budget-hf-crm-5eur`) | ✅ 09.12.2026 erledigt | – |
| Offene Mandantenaufgaben | laut Profilen | Agent liest alle `Profil *.md` unter `Dokumente/VVO Finance/Mandanten/` und nennt Fälliges |

## Nächste Schritte

0. Fälliges oben ansprechen.
1. **Mandantenarbeit** wie bisher (`agent/arbeitsweise.md`). Mandanten ohne Profil-Datei: Hugo fragen, ob Claude eins anlegt (aus Transkript und Unterlagen).
2. **Artefakt-Vorlage v1** prüfen (Hugo): `dashboard/mandant-vorlage.html`, offene Fragen in `dashboard/README.md`, [Artefakt](https://claude.ai/artifact/6cMyozFZmAAhsVzit74XuZ). Kennzahlen-Faktenbox und Referentenansicht: `docs/10-mandanten-artefakt.md`.
3. **Analyse-Nachbereitung** mit einer echten Analyse als Testfall (Transkript → Profil, Aufgaben, Unterlagen-Mail-Entwurf). Whiteboard-Bild auslesen testen.
4. **Weitere Skills**, sobald ein Fall kommt: z. B. GKV-Vergleich (KassenKompass in JDC), PHV/Hausrat (Mr. Money). Vorgehen wie bei Kfz/BU: am echten Fall erproben, dann als Skill festhalten.
5. **Wiederkehrendes** (Fristen-Check über alle Profile, Terminvorbereitung, Themen-Radar aus `docs/08-update-termin.md`) bei Bedarf als geplante Aufgabe im Projekt. Hugo entscheidet, welche.

Zurückgestellt: Schema ausführen, DAB-Entities, Berater-Dashboard. Verworfen: Copilot Studio, Telegram.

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
- **Connector HF-CRM** (zurückgestellt): erster Aufruf nach Leerlauf bis ca. 25 s. Bei „Authorization failed“ in claude.ai neu verbinden.
- **Microsoft-365-Connector:** Text-Upload bis 1 MB, Datei-Update ersetzt den ganzen Inhalt, Mail-Entwürfe ohne Anhänge. PDFs per Browser hochladen (`agent/arbeitsweise.md` Abschnitt 5).
- **Claude in Chrome:** nur Tabs in der Tab-Gruppe des Agenten. NAFI-Sitzung läuft nach 16 h ab, dann aus JDC neu öffnen.

## Start-Prompt (in den neuen Chat kopieren)

```
Wir arbeiten im Projekt HF-Consult mit dem Repo HugoFigueiras-hfconsult/hf-crm.
Alles wird von hier gesteuert, einen eigenen Agenten gibt es nicht, die Datenbank ist zurückgestellt.
Lies zuerst CLAUDE.md und HANDOVER.md, dann docs/STATUS.md, agent/README.md und
agent/arbeitsweise.md. Die Skills kfz-vergleich und bu-vergleich beschreiben die Portale.
Erinnere mich an fällige Wiedervorlagen. Lies danach im OneDrive alle Profile unter
Dokumente/VVO Finance/Mandanten/ und nenn mir offene Mandantenaufgaben mit Frist.
Erklär mir alles in einfacher Sprache, prüf meine Fachaussagen immer mit Quelle,
dokumentiere jede Erkenntnis im Repo und pushe nach jedem Schritt.
Keine Mandantendaten ins Repo, Mails an Mandanten nur als Entwurf.
```

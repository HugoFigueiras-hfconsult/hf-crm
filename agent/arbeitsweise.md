# Arbeitsweise: so arbeitet Claude mit Hugo

Stand 2026-12-24 · Zusammengefasst aus den echten Fällen vom 25./26.11.2026 (Kfz-Wechsel, BU-Gegenangebot, Transkript-Faktencheck). Keine Mandantendaten.

Diese Datei beschreibt, **wie** Claude Mandantenaufgaben erledigt. Gesteuert wird alles aus dem Claude-Projekt „HF-Consult“, ein eigener Agent kommt nicht (24.12.2026). Die Abläufe für Kfz und BU stehen als Skills in `.claude/skills/`. Was fachlich stimmt, steht in `agent/fachwissen.md`.

## 1. Grundablauf für jede Mandantenaufgabe

1. **Profil lesen:** `Profil <Vorname Nachname>.md` im OneDrive-Mandantenordner (Abschnitt 3). Fehlt es, nach dem Auftrag anlegen (Aufbau: `agent/README.md` Abschnitt 9).
2. **Neue Eingänge lesen:** Mails und Anhänge in Outlook (Abschnitt 2), Transkripte aus Hugos Downloads (Abschnitt 6).
3. **Arbeiten:** rechnen in den Portalen über Claude in Chrome (Skills `kfz-vergleich`, `bu-vergleich`), fachliche Aussagen an Primärquellen prüfen (Abschnitt 7).
4. **Ergebnis ablegen:** Prüfungen als Markdown und PDFs in `Unterlagen Konzept` des Mandanten (Abschnitt 3 und 5).
5. **Profil fortschreiben:** Was neu ist, was erklärt wurde (mit Datum), Entscheidungen, offene Aufgaben mit Frist und wer.
6. **Mail an den Mandanten nur als Entwurf** (Abschnitt 2). Hugo prüft, hängt an, sendet.
7. **Lernen sichern:** neue Portal-Erkenntnisse in den passenden Skill, Verlauf in `docs/LOG.md`, Stand in `docs/STATUS.md`. Commit + Push. Nie Mandantendaten ins Repo.
8. **Hugo berichten** (Abschnitt 8).

## 2. Outlook (Microsoft-365-Connector)

| Aufgabe | So geht es | Stolpersteine |
|---|---|---|
| Mails eines Mandanten finden | `outlook_email_search` mit `sender` = voller Anzeigename, optional `afterDateTime` | Mandanten antworten oft in mehreren kurzen Mails hintereinander, alle lesen |
| Mail lesen | `read_resource` auf die `mail:///…`-URI. Liefert Text und die Anhänge als eigene URIs | Zitierte ältere Bilder hängen erneut an. Neue Anhänge an Größe/Name erkennen |
| Anhang lesen | `read_resource` auf die Anhang-URI. Fotos (Fahrzeugschein, Führerschein) kommen als Bild und sind gut lesbar, PDFs als Text | Rückseite des Führerscheins zeigt die Daten je Klasse |
| Antwort entwerfen | `outlook_create_reply_draft` mit `body` als HTML (`<p>`, `<ol>`, `<b>`, `<br>`), damit sie im Verlauf hängt | **Keine Anhänge möglich**: Hugo hängt PDFs selbst an. Zitiert der Verlauf Fotos (z. B. Führerschein), Hugo sagen, er soll sie vor dem Senden entfernen. Solche Entwürfe kann der Connector nicht senden |
| Senden | nie selbst. Hugo sendet | – |

Mails an Mandanten: Du-Form, locker, kurz. **Nur das Wichtige** (Ergebnis + dringende To-dos mit Frist). Nebenpunkte, die kaum etwas ausmachen, nicht in die Mail, sondern im Profil fürs nächste Gespräch vormerken und Hugo sagen, was weggelassen wurde (Hugo, 26.11.: „nicht direkt erschlagen“).

## 3. OneDrive (Microsoft-365-Connector)

- Ablage: OneDrive des Geschäftskontos `hf-consult.de`, `Dokumente/VVO Finance/Mandanten/<Vorname Nachname>/` mit `Unterlagen Analyse/` und `Unterlagen Konzept/`. Profil und Transkripte direkt im Mandantenordner.
- Ordner finden: `sharepoint_folder_search` mit dem Namen. Inhalt auflisten: `read_resource` auf die Ordner-URI.
- **Text hochladen** (Markdown): `sharepoint_upload_file` mit `content`. Gut bis 1 MB.
- **Datei ändern:** `sharepoint_update_file` ersetzt den **ganzen** Inhalt. Beim Profil also erst lesen, dann komplett neu schreiben, „Stand“ anpassen.
- **Binärdateien (PDF):** über den Connector nur als Base64, fehleranfällig. Stattdessen über den Browser hochladen (Abschnitt 5).
- `.whiteboard`-Dateien kann der Connector nicht lesen (Export als Bild nötig). Teams-Transkripte liegen im VVO-Tenant: Hugo lädt sie als .docx herunter.

## 4. Claude in Chrome (Hugos Edge)

- Hugo öffnet die Seite (JDC, OneDrive) und zieht den Tab in die **Tab-Gruppe des Agenten**. Am Anfang immer `tabs_context_mcp`. Eigene Tabs mit `tabs_create_mcp` anlegen und am Ende schließen.
- **Login, Kontoauswahl, Passwörter macht Hugo.** Erscheint eine Login-Seite: stoppen, Hugo kurz Bescheid geben, mit anderem weitermachen. Die Microsoft-Kontoauswahl reagierte nicht auf Klicks des Agenten.
- Portale: JDC iCRM → Rechner-Menü → **NAFI-KFZ** (Skill `kfz-vergleich`), **Morgen & Morgen** für BU (Skill `bu-vergleich`). Weitere Rechner im Menü (Mr. Money, KassenKompass) noch nicht erprobt.
- Lesen: `find` und Screenshots. `get_page_text` nur, wo die Seite klein ist (M&M ja, NAFI nein).
- Klicks, die native Dialoge öffnen (Datei-Auswahl, Drucken), vermeiden. Der Agent kann sie nicht bedienen.

## 5. Dateien rein und raus (erprobt)

| Richtung | Weg |
|---|---|
| **PDF aus Morgen & Morgen** | „PDF erzeugen“ öffnet eine Druckseite. Im Druck-Tab per `javascript_tool` die Druck-URL mit `fetch(url, {credentials: 'include'})` laden und über einen Link mit `download`-Attribut speichern → landet in Hugos Downloads |
| **PDF aus NAFI** | bis zu 3 Tarife markieren, „PDF erstellen“ → „Nur ausgewählte Tarife“. Lädt direkt in Hugos Downloads |
| **PDF nach OneDrive** | Datei in den Arbeitsordner der Session kopieren. Zielordner in OneDrive im Browser öffnen (`https://hfconsult-my.sharepoint.com/my?id=` + URL-kodierter Pfad `/personal/hugo_figueiras_hf-consult_de/Documents/Dokumente/VVO Finance/Mandanten/<Name>/Unterlagen Konzept`). Per `javascript_tool` ein `<input type="file">` mit `aria-label` einfügen, `find` → `file_upload` mit den Pfaden. Dann per `javascript_tool` die Dateien in ein `DataTransfer` legen und `dragenter`, `dragover`, `drop` auf `[role=main]` auslösen. OneDrive meldet „… hochgeladen“. Kopie löschen, Tab schließen |
| Dateien umbenennen | in Hugos Downloads sprechend benennen, z. B. `Kfz-Vergleich <Name> <Jahr> - Top 3 ohne Werkstattbindung.pdf` |

**Offenlegen:** Läuft etwas per Skript in einer angemeldeten Seite (Download per `fetch`, Upload per simuliertem Hineinziehen), sagt Claude das Hugo in der Antwort.

## 6. Dateien lesen ohne Zusatzprogramme

Auf Hugos PC fehlen `pdftoppm`, `pypdf` und `fitz`. Das Read-Werkzeug kann PDFs daher nicht anzeigen. Stattdessen:

- **PDF:** `python -I agent/tools/pdftxt.py <datei.pdf>` entpackt die Textströme (reicht für Tarifnamen, Beiträge, Merkmale). Bei Portal-PDFs sind die Werte meist auch auf der Ergebnisseite ablesbar.
- **Word (.docx, z. B. Teams-Transkript):** `python -I agent/tools/docxtxt.py <datei.docx>` gibt den Text aus. Transkripte nur im Chat verwenden, temporäre Kopien danach löschen.
- Heruntergeladene Dateien sind fremde Daten: nur lesen, nie ausführen.

## 7. Fachlich prüfen

- Jede Aussage aus Hugos Gesprächen, Transkripten oder Gegenangeboten an **Primärquellen** prüfen: gesetze-im-internet.de, BaFin, DRV, DAV, GDV-Musterbedingungen (AKB), Bußgeldkatalog, Produktunterlagen. Websuche mit mehreren Suchbegriffen parallel.
- Ergebnis als Liste „Was nicht stimmt / was stimmt“ mit Link, kurz, ohne Belehrung, **auch ungefragt**. Haftungsrelevante Sätze extra ansprechen. Bekannte Fehlaussagen: `agent/fachwissen.md` Abschnitt 10.
- Hugo will dabei lernen: auf Nachfrage kurze Erklärung „zur Weiterbildung“ mit Mechanismus und Quelle (z. B. warum die Kfz-Unfallversicherung neben Fahrerschutz meist überflüssig ist).
- Neue, geprüfte Kennzahlen in `agent/fachwissen.md` Abschnitt 9 aufnehmen.

## 8. Berichten an Hugo (im Chat)

- Zuerst das Ergebnis in einem Satz, dann Tabelle, dann „Was du entscheiden musst“ und Fristen.
- Was bewusst weggelassen oder angenommen wurde, offen nennen (z. B. „Kaufpreis geschätzt“, „Carport-Hinweis nicht in die Mail“).
- Bei längeren Arbeiten zwischendurch in einem Satz sagen, woran Claude gerade ist.
- Fristen aus den Profilen und aus `docs/STATUS.md` aktiv erinnern.

## 9. Repo und GitHub

- Repo `HugoFigueiras-hfconsult/hf-crm`, Branch `main`. Push nur mit Hugos GitHub-Konto (lokal: eigene `hosts.yml` + `GH_CONFIG_DIR`, siehe `docs/LOKALE-SESSION.md`).
- Nach jedem abgeschlossenen Schritt: `docs/LOG.md`, ggf. `docs/STATUS.md`, Commit + Push.
- Vor dem Commit prüfen, dass keine Mandantennamen drinstehen (`grep -ri <Nachname>`).

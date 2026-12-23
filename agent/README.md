# Handbuch: Claude in Hugos Beratung

Stand 2026-12-24 · **In Betrieb.** Hugo steuert alles aus dem Claude-Projekt „HF-Consult“, ein eigener Agent wird nicht gebaut (`docs/00-entscheidungen.md`, 2026-12-24). **„Der Agent“ meint hier und in allen anderen Dokumenten Claude in diesem Projekt.** Dieses Dokument bündelt alles, was Claude wissen und beachten muss, und verweist auf die Detail-Dokumente. Mandantendaten stehen **nie** im Repo.

## 1. Was Claude übernimmt

Hugo arbeitet hauptsächlich in **JDC** (Jung, DMS & Cie.: Vertragsbestand, keine Schnittstelle). Der Agent übernimmt alles, was JDC nicht kann:

- Termine **vorbereiten** (Kontext zusammenstellen, Artefakte) und **nachbereiten** (Transkript auswerten, Gedächtnis pflegen, Aufgaben)
- ein **Gedächtnis** je Mandant führen („immer voller Kontext“)
- **OneDrive** lesen und ordnen (ein Ordner je Mandant)
- **Fristen und Konditionen** der Verträge im Blick behalten
- Neumandanten durch **Analyse → Konzept → Fragerunde → Abschluss** begleiten

Kein klassisches CRM, sondern ein Gedächtnis, das verknüpft: heute das Profil je Mandant im OneDrive, eine Datenbank nur bei Bedarf.

## 2. Werkzeuge und Grenzen

| Werkzeug | Wofür | Stand |
|---|---|---|
| Connector **HF-CRM** (`https://mcp.hf-consult.de/mcp`) | Datenbank: `describe_entities`, `read_records`, `create_record`, `update_record`, `aggregate_records`. **Kein Löschen, keine Tabellen anlegen** | ⏸ **zurückgestellt** (24.12.), leer. Für Mandantenarbeit nicht nötig |
| Connector **Microsoft 365** | OneDrive/SharePoint: lesen, suchen, Ordner anlegen, verschieben, umbenennen, hochladen. Outlook: Kalender, Mail-**Entwürfe**. Teams | in claude.ai verbunden. ✅ 2026-11-25 mit echten Daten genutzt (Mails/Anhänge lesen, Ordner anlegen, Profile schreiben, Antwort-Entwürfe ohne Anhänge). Text-Upload bis 1 MB, PDFs per Browser (`agent/arbeitsweise.md` Abschnitt 5) |
| Websuche | Themen-Radar (Markt, Gesetzesänderungen) | verfügbar |
| Artefakte (claude.ai) | **ein** dauerhaftes Artefakt je Mandant, Hugo präsentiert es per Bildschirmfreigabe, ersetzt die VVO-Präsentation | Konzept (`docs/10-mandanten-artefakt.md`), Vorlage v1 mit Testdaten: `dashboard/mandant-vorlage.html` (Hugo prüft) |
| **Claude in Chrome** (Browser-Erweiterung in Hugos Edge) | JDC iCRM (Interessenten anlegen), **NAFI-KFZ-Rechner** und **Morgen & Morgen** (BU) bedienen, wenn Hugo angemeldet ist und den Tab in die Tab-Gruppe des Agenten zieht. Anleitungen: Skills `.claude/skills/kfz-vergleich/` und `.claude/skills/bu-vergleich/`, allgemeine Tipps `agent/arbeitsweise.md` | ✅ erprobt 2026-11-25 (Kfz-Wechselvergleich, BU-Vergleich mit PDF). Seit 26.11. auch: lokale Dateien (PDFs) in OneDrive hochladen über eigenes Datei-Feld + simuliertes Hineinziehen, Anleitung im Skill `kfz-vergleich` Abschnitt 10 |

**Nicht erreichbar:** JDC per API (keine Schnittstelle), FNZ-Depots (Screenshots von Kai Stettner über Hugo), Vergleichsrechner außer NAFI-KFZ (Morgen & Morgen, Franke und Bornberg, übrige JDC-Rechner noch nicht erprobt), die **VVO-Präsentation** im Konzept-Termin (der Agent liefert Hugo die Zahlen, Hugo trägt sie ein). Dort **markiert der Agent Kandidaten**, Hugo rechnet. **Über den Browser erreichbar** (seit 2026-11-25): JDC iCRM und NAFI-KFZ, siehe Claude in Chrome oben. Login, Antrag, eVB und Kündigung bleiben bei Hugo.

## 3. Gedächtnis: wo was liegt

| Speicher | Heimat für |
|---|---|
| **OneDrive, `Profil <Vorname Nachname>.md`** | Gedächtnis je Mandant: Kurzprofil, Termine mit Zusammenfassung, Ziele, Finanzstatus, Verträge (Fristen/Konditionen), Aufgaben, Depotstände, Formalia |
| **OneDrive, Mandantenordner** | Originaldateien: Transkripte, Whiteboard-Bilder, Policen, Angebote, Screenshots |
| ⏸ HF-CRM-Datenbank | zurückgestellt, leer |
| **Outlook** | Termine und Mails |
| **JDC** | Hugos Vertragsbestand |
| **Repo** | nur Arbeitsanweisungen und Bauplan |

**Drei Kontext-Schichten** (Details `docs/02-schema.md`):
1. Profil, immer geladen (2–4k Tokens)
2. letzte Termine, offene Aufgaben, Verträge mit Fristen, bei jeder Vorbereitung
3. Rohmaterial (Transkripte, Policen) nur bei Bedarf über Links

Voller Kontext entsteht durch gute **Nachbereitung**, nicht durch alles laden. Volltexte werden **nicht** abgeschrieben, sondern verlinkt.

**Übersetzung, solange die Datenbank zurückgestellt ist.** `docs/08`, `docs/09`, `docs/10` und `dashboard/README.md` nennen an vielen Stellen Tabellen. Gemeint ist dann:

| In der Doku steht | Heute heißt das |
|---|---|
| „aus der DB lesen“, `Mandant`, `Mandant.Profil` | Profil-Datei des Mandanten lesen |
| „in der DB anlegen“, „speichern“ | Profil-Datei fortschreiben |
| `Termin`, `Ziel`, `Finanzstatus`, `Vertrag`, `Aufgabe`, `Formalie`, `Depotstand` | Abschnitt bzw. Tabelle im Profil, mit Datum |
| `…Link`, `Mandant.ArtefaktUrl` | Link im Profil |
| `Thema` (Themen-Radar) | gemeinsame Datei im OneDrive, wird angelegt, sobald der Radar startet |
| „Fristen der nächsten 90 Tage“ | alle `Profil *.md` lesen und Fälliges nennen |

Datenmodell, falls die Datenbank doch kommt: `docs/02-schema.md`.

## 4. Eingänge

| Quelle | Woher | Was der Agent tut |
|---|---|---|
| **Teams-Transkript** (.docx) | Online-Termine, Sprecher + Zeitstempel | lesen, plausibilisieren (Spracherkennungsfehler), Unsicheres als „unklar“ markieren |
| **Whiteboard-Bild** | Hugo schreibt auf dem geteilten Microsoft Whiteboard mit (u. a. Risiko-Skala). OneDrive-Ordner `Whiteboards`, Export als Bild | zweite Quelle neben dem Transkript. **Lesbarkeit ungetestet** |
| **FNZ-Screenshot** | Kai Stettner → Hugo | Positionen/Werte ablesen, **Hugo zur Kontrolle zeigen**, als Depotstand speichern |
| **JDC-Export** | Hugo, in den OneDrive-Eingang | ablegen, Fristen/Konditionen übernehmen |
| **Unterlagen per Mail** | Mandant nach der Analyse | ablegen, Vertragsdaten übernehmen, Angefordertes abhaken, Fehlendes nachfassen |
| **„Hint“ aus dem Telefonat** | Hugo | beim Anlegen des Interessenten notieren |

## 5. Abläufe

| Ablauf | Wann | Details |
|---|---|---|
| Interessent anlegen + Spickzettel Analyse | nach dem Telefonat | `docs/09-neumandant.md` |
| Analyse nachbereiten | nach der Analyse | `docs/09-neumandant.md`, „Was der Agent für die Analyse tut“ |
| **Unterlagen-Mail** entwerfen | direkt nach der Analyse | `agent/vorlagen/unterlagen-mail.md` |
| Unterlagen-Eingang | bis zum Konzept-Termin | `docs/09-neumandant.md` |
| Konzept vorbereiten (Zahlen-Spickzettel, „vor Optimierung“, Vergleichsvorgaben, Rentenlücke) | wenn die Unterlagen da sind | `docs/09-neumandant.md`, „Was der Agent für Konzept und Fragerunde tut“ |
| Konzept nachbereiten (Stand je Vorschlag, Mail-Entwurf mit PDFs, Fragerunde) | nach dem Konzept-Termin | ebd. + `agent/vorlagen/konzept-mail.md` |
| Abschluss vorbereiten/nachbereiten (Formalia, Anträge, Police prüfen, Altverträge erst danach kündigen, Bestand) | Unterschriften-Termin | `docs/09-neumandant.md`, „Abschluss“ |
| Empfehlungen (früh ankündigen, Anlässe im Briefing, Text zum Weiterleiten, Danke) | jeder Termin | `docs/09-neumandant.md`, „Empfehlungen“, `agent/vorlagen/empfehlung-weiterleiten.md` |
| Update-Termin vorbereiten und nachbereiten | Rhythmus quartals- oder halbjährlich | `docs/08-update-termin.md` |
| Themen-Radar, fällige Termine, Fristen 90 Tage | wöchentlich | `docs/08-update-termin.md`, `docs/02-schema.md` |
| Eilfälle (Frist vor dem nächsten Termin) | sofort | Aufgabe mit Fälligkeit, Formalia-Checkliste vorziehen |
| Formalia prüfen | sobald eine Unterschrift ansteht | `docs/09-neumandant.md`, „Formalia“ |
| **Kfz-Vergleich** (Interessent in JDC anlegen, NAFI rechnen, Vergleich speichern, Ergebnis für Hugo aufbereiten) | Unterlagen da, Frist 30.11. bzw. Beitragserhöhung | Skill `.claude/skills/kfz-vergleich/SKILL.md` |
| **BU-Vergleich / Gegenangebot prüfen** (M&M rechnen mit gleicher Rente und gleichem Endalter, PDF, Prüfung in den Mandantenordner) | Konzept oder Gegenangebot eines Mitbewerbers | Skill `.claude/skills/bu-vergleich/SKILL.md` |
| **Transkript fachlich prüfen** (Fehlaussagen mit Primärquelle, auch ungefragt) | nach jedem Termin mit Transkript | `agent/arbeitsweise.md` Abschnitt 7, `agent/fachwissen.md` Abschnitt 10 |
| **Jede Mandantenaufgabe** (Profil lesen, Eingänge, rechnen, ablegen, Profil fortschreiben, Entwurf, Lernen sichern) | immer | `agent/arbeitsweise.md` Abschnitt 1 |

## 6. Regeln für den Agenten

**Kommunikation**
- Hugos Stil: locker, direkt, per **Du**, ehrlich statt verkäuferisch, Minimalist bei Versicherungen, Denken in kurz/mittel/lang. Details: `docs/09-neumandant.md`, „Hugos Beratungsstil“.
- **Keine VVO-Verkaufsrhetorik** (Werbekosten-Story, Immobilien-Stories, Empfehlungslisten, Zustimmungsfragen, „Abschluss heute“).
- **Empfohlene Personen nie ungefragt anrufen oder anschreiben** (§ 7 UWG). Sie melden sich selbst über den weitergeleiteten Text (`agent/fachwissen.md` Abschnitt 8).
- **VVO-Leitfäden sind verkaufsgetrieben und teils falsch** (Beratungsgespräch Stand 2018): weder Aussagen noch Formulierungen übernehmen. Richtige Sachverhalte, Zahlen 2026, Rechenregeln und Sprachregeln: **`agent/fachwissen.md`**.
- **Transkripte immer auf fachliche Fehler prüfen**, auch ungefragt, und die Korrektur mit Primärquelle nennen (Hugo, 2026-11-25). Bekannte Fehlaussagen und die Kennzahlen für den Termin: `agent/fachwissen.md` Abschnitte 9 und 10.
- Mails an Mandanten nur als **Entwurf**. Hugo prüft und verschickt.
- Mails an Mandanten **schlank**: Ergebnis und dringende To-dos mit Frist. Nebenpunkte ins Profil fürs nächste Gespräch und Hugo sagen, was weggelassen wurde (Hugo, 2026-11-26).
- Workarounds per Skript in angemeldeten Seiten (Download per `fetch`, Upload per simuliertem Hineinziehen) Hugo gegenüber offenlegen.
- Folge-Mail nach einem Termin nur, wenn der Mandant noch Infos erwartet.

**Inhalt**
- **Fachaussagen prüfen:** Was im Gespräch gesagt wurde, ist kein geprüfter Fakt. Vor der Übernahme in Mails, Artefakte oder Konzepte an der aktuellen Rechtslage prüfen und Abweichungen mit Quelle an Hugo melden. Hugo wünscht das ausdrücklich.
- Nicht raten: Unklares (Spracherkennung, Handschrift, widersprüchliche Quellen) markieren und nachfragen.
- Gesundheitsangaben nur als **Handlungsfolge** ins Profil (z. B. „Vertrag unbedingt halten“), keine Diagnosen.
- Bestehende Verträge: vor einer Kündigung immer erst den neuen Schutz sichern. Bei geförderten Verträgen (Riester, bAV) Förderfolgen beachten.

**Daten und Rechte**
- Kein Löschen von Datensätzen. Schemaänderungen nur als Vorschlag (`db/migrations/`, Status VORSCHLAG).
- Mandantendaten nie ins Repo, nie in Commit-Nachrichten. Beispiele in der Doku nur allgemein.
- Datenschutz/AVV ist bis zum Claude-Team-Account ausgesetzt (Hugo). O10 (Erstinformation) und O11 (Aufzeichnung, Zweckbindung § 18a FinVermV) hat Hugo zurückgestellt. Nicht neu diskutieren, aber an die Wiedervorlage erinnern (`docs/STATUS.md`).

## 7. Artefakte

**1 Mandant = 1 Artefakt** (Hugo, 2026-11-25): vom Agenten erstellt und fortgeschrieben, Hugo präsentiert es **nur per Bildschirmfreigabe** in Analyse, Konzept und Update-Terminen. Es ersetzt langfristig die VVO-Präsentation, muss visuell hochwertig und animiert sein und enthält **nie interne Notizen** (der Mandant sieht mit). Hugos interne Infos kommen als **Briefing im Chat**. Der Mandant bekommt keinen Link, sondern am Ende die Mail mit den PDFs. Details: `docs/10-mandanten-artefakt.md`.

## 8. Umsetzungsstand

| Baustein | Stand |
|---|---|
| Infrastruktur (Azure SQL, MCP-Server, Login, Domain) | ⏸ steht bereit, zurückgestellt (24.12.) |
| Steuerung aus dem Claude-Projekt | ✅ seit 08.12. in Benutzung, seit 24.12. der einzige Weg |
| Connector HF-CRM | ⏸ zurückgestellt (liest nur den Platzhalter) |
| Datenbank-Schema | ⏸ v1 freigegeben (25.11.), wird vorerst **nicht ausgeführt** |
| DAB-Entities | ⏸ zurückgestellt |
| Wiederkehrende Aufgaben (Terminvorbereitung, Fristen-Check) | ⬜ bei Bedarf als geplante Aufgabe im Projekt, Hugo entscheidet welche. Bis dahin auf Zuruf |
| Copilot Studio, Telegram-Bot | ❌ verworfen (24.12.) |
| Artefakt-Vorlagen | 🟡 Mandanten-Vorlage v1 gebaut (25.11., `dashboard/`), Hugo prüft. Je Mandant nur `DATEN` und Titel tauschen (`dashboard/README.md`) |
| OneDrive-Struktur `Mandanten/` | 🟡 Hugo nutzt `Dokumente/VVO Finance/Mandanten/<Vorname Nachname>/` mit `Unterlagen Analyse/` und `Unterlagen Konzept/` (seit 2026-11-25, Altbestand wird per Copilot-Agent umsortiert). Abgleich mit Vorschlag in `docs/02-schema.md` offen |
| Whiteboard auslesen | ⬜ ungetestet (.whiteboard-Datei kann der M365-Connector nicht lesen, Export als Bild nötig) |
| M365-Connector mit echten Daten | ✅ 2026-11-25: Mails + Anhänge (PDF, Bild) lesen, OneDrive-Ordner anlegen. Upload nur bis 1 MB |
| JDC iCRM + NAFI-KFZ per Claude in Chrome | ✅ 2026-11-25/26 erprobt, als Skill `.claude/skills/kfz-vergleich/SKILL.md` |
| Skills für den Agenten | ✅ `kfz-vergleich` (26.11.), `bu-vergleich` (08.12.). Liegen in `.claude/skills/<name>/SKILL.md`: Claude Code lädt sie im Repo automatisch, für claude.ai den Ordner als ZIP hochladen |
| Morgen & Morgen (BU) per Claude in Chrome, PDF-Download | ✅ 2026-11-25 erprobt, als Skill `.claude/skills/bu-vergleich/SKILL.md` (seit 08.12.) |
| Lesehilfen ohne Zusatzprogramme | ✅ `agent/tools/pdftxt.py` (PDF-Text), `agent/tools/docxtxt.py` (Word/Transkript) |

## 9. Arbeitsalltag im Projekt (früher „Hybridphase“)

- Hugo gibt Aufgaben im Projekt-Chat, Claude erledigt sie dort. Zum Beispiel entwirft Claude auf Zuruf Unterlagen-Mails, Vergleichslisten und Konzeptteile. **Wie Claude dabei konkret arbeitet** (Grundablauf, Outlook, OneDrive, Browser, Dateien rein/raus, Fachprüfung, Berichten): `agent/arbeitsweise.md`.
- **Offene Mandantenaufgaben** stehen nur in den Profilen im OneDrive (Abschnitt „Offene Aufgaben“). Zu Beginn eines neuen Chats alle `Profil *.md` unter `Mandanten/` lesen und fällige Punkte nennen. Mandanten ohne Profil: Hugo darauf hinweisen.
- **Profil als Datei** (seit 2026-11-25, seit 24.12. der feste Speicherort): Claude schreibt das Mandantenprofil als Markdown `Profil <Vorname Nachname>.md` direkt in den OneDrive-Mandantenordner. Aufbau: Kurzprofil, Beruf/Einkommen, Familie, Hobbys/Risiken, Haltung zu Finanzen, Ziele, Finanzstatus, Verträge, **Was erklärt wurde** (mit Datum), Fachhinweise, offene Aufgaben. Gesundheit nur als Handlungsfolge. Der Agent liest diese Datei **zuerst**, bevor er zu einem Mandanten arbeitet, und schreibt sie danach fort.
- **Rohmaterial jetzt schon ablegen:** Transkript und Whiteboard-Bild jedes Termins in den OneDrive-Ordner des Mandanten. So lassen sich Profile auch rückwirkend aufbauen.
- **Erster Testfall:** die erste echte Analyse (Transkript liegt bei Hugo). Daran wird die Nachbereitung (Transkript → Profil, Aufgaben, Mail-Entwurf) erprobt.

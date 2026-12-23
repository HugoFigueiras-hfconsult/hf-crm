# Neue Mandanten: Prozess

> **Seit 2026-12-24:** Die Datenbank ist zurückgestellt. „DB“ und Tabellennamen meinen bis auf Weiteres die Profil-Datei im OneDrive, „der Agent“ meint Claude im Projekt. Übersetzung: `agent/README.md` Abschnitt 3.

Stand 2026-11-25 · **Prozess komplett besprochen:** Rahmen, Analyse, Konzept, Fragerunde, Abschluss, Empfehlungen. Datenmodell v1 als Vorschlag: `docs/02-schema.md`, `db/migrations/001_init.sql`. (seit 24.12. zurückgestellt).

Grundlagen für den Analyse-Teil (2026-11-20): Hugos Beschreibung, der VVO-Leitfaden „Analysegespräch“ (V1, 2024) und **ein** Transkript einer echten Analyse (Fokus Versicherungen, kaum Investment). Beide Dokumente liegen **nicht** im Repo (VVO-intern bzw. personenbezogen). Hier stehen nur allgemeine Erkenntnisse, keine Daten der beratenen Person.

## Rahmen (Hugo, 2026-11-12)

1. **Zugang:** fast immer über **Empfehlung**, von bestehenden Mandanten oder Freunden.
2. **Kurzes Telefonat:** Termin vereinbaren + kurzer „Hint“, worum es geht.
3. **Termine:** meist **online** (Teams, Tablet-Whiteboard geteilt), auf ausdrücklichen Wunsch im angemieteten Büro.
   1. **Analyse**
   2. **Konzeptvorstellung / Beratung**
   3. **Fragerunde**
   4. Danach: wenn alles klar ist → **Unterschriften**, sonst weitere Fragerunden.

## Hugos Beratungsstil (für Texte, Artefakte und Mail-Entwürfe des Agenten)

Aus Hugos Beschreibung und dem Transkript abgeleitet:
- Locker, direkt, per **Du**, ohne Druck („du kannst mir nicht auf den Fuß treten“). Fragt am Ende aktiv nach Feedback (zu technisch? unter Druck gefühlt?).
- **Investment-Spezialist**, Versicherungen als Rundum-Service; bei Versicherungen **Minimalist**: unverzichtbar sind Privathaftpflicht, Krankenversicherung, Arbeitskraftabsicherung (BU, Abwägung nach Kosten/Beruf).
- Denkt in **drei Töpfen: kurz (12–18 Monate) / mittel (2–15/20 Jahre) / lang (Rente)**, bei Zielen wie bei Geldanlagen. Psychologische Trennung: Rente als eigener „Eimer“, damit kurz- und mittelfristiges Geld frei nutzbar ist.
- **Goldene Regel: Einkommen dritteln** in Wohnen / Leben / „Leben später“ (sparen in kurz/mittel/lang).
- Erste Priorität ist oft der **Notgroschen** (Tagesgeld, 2–3 Nettogehälter), dann Altersvorsorge, dann ETF/mittelfristig.
- Ehrlich statt verkäuferisch: benennt schwache oder unpassende Produkte, respektiert bewusste „unvernünftige“ Entscheidungen, solange sie nicht ignorant sind.
- Die VVO-Verkaufsrhetorik (Werbekosten-Argumentation, Immobilien-Stories, Empfehlungsliste mit 10–15 Namen) nutzt Hugo **nicht**. Der Agent übernimmt sie auch nicht.

## Analyse-Termin

### Ablauf (Hugo + Transkript, ca. 60–80 min)

| # | Baustein | Inhalt | Was erfasst wird |
|---|---|---|---|
| 1 | **Ankommen** | Smalltalk, Bezug zum Empfehlungsgeber („was hat X erzählt?“) | Empfohlen von, Beziehung zum Empfehlungsgeber |
| 2 | **Vorstellung + Ablauf** | Wer ist Hugo, VVO als „Werkzeugkasten“, Ablauf Analyse → Konzept → zweiter Termin | – |
| 3 | **Fokus klären** | Versicherungen, Investment oder beides? | Schwerpunkt der Beratung |
| 4 | **Berufliche Ziele** (Zeitstrahl nach Alter) | Alter, Beruf/Tätigkeit, wo in 5–10 Jahren, Selbstständigkeit/Nebengewerbe, Netto-Einkommen, Nebeneinkünfte | Alter, Beruf, Karrierepläne, Einkommen (Spanne) |
| 5 | **Persönliche Ziele** | Geschwister, Eltern (Alter, Absicherung, evtl. Unterstützung nötig?), Partner, Heirat, Kinder, Wohnsituation, Hobbys (auch risikorelevant) | Familie/Umfeld, Pflege-/Unterstützungsrisiko Eltern, Hobbys |
| 6 | **Wirtschaftliche Ziele** kurz / mittel / lang | Wünsche mit Betrag und Zeitpunkt; lang: Wunsch-Rentenalter, Lebensstil im Alter | **Ziele** (Topf, Beschreibung, Betrag, Zeitpunkt) |
| 7 | **Goldene Regel** | Einkommen dritteln: Wohnkosten (warm), Lebenshaltung, „Leben später“ | Wohnkosten, Lebenshaltung, Soll je Drittel |
| 8 | **Ist-Aufstellung „Leben später“** kurz / mittel / lang | kurz: Giro/Tagesgeld/Rücklage; mittel: ETF, Fonds, Bausparer, Aktien; lang: Rentenversicherungen, Riester, bAV, Immobilien | Rücklage, **Sparraten je Topf**, bestehende Anlagen, **Risikoprofil 1–10** |
| 9 | **Versicherungen aufnehmen** | KV (GKV/PKV + Zusatz), Privathaftpflicht, Hausrat, BU, Unfall, Kfz, Tier, Rechtsschutz, bAV, … mit Gesellschaft und Beitrag | Vertragsliste (fremd verwaltet), Auffälligkeiten |
| 10 | **Erklären (Freestyle)** | z. B. 3-Schichten-Modell der Altersvorsorge, Riester/bAV/private Rente, Altersvorsorgedepot 2027 | was erklärt wurde (nicht doppelt erklären) |
| 11 | **Feedback** | Wie war es, zu technisch, Druck? | Stimmung, Haltung zu Finanzen |
| 12 | **Abschluss** | Nächste Schritte, **Folgetermin vereinbaren**, Unterlagen per Mail (immer inkl. Renteninformation), Dank an Empfehlungsgeber weitergeben | Aufgaben, Unterlagenliste |

### Checkliste: mit Hugo geklärt (2026-11-22)

| # | Punkt | Regel | Agent |
|---|---|---|---|
| 1 | **Sparraten** je Topf | Standard in Baustein 8. Wenn unklar: Hausaufgabe an den Mandanten | rechnet Vertragsbeiträge aus den Unterlagen zusammen, hakt beim Betrag „bleibt übrig“ nach |
| 2 | **Renteninformation** | steht immer auf der Unterlagenliste | nimmt sie in jede Unterlagen-Mail auf |
| 3 | **Risikoprofil** (Skala 1–10) | Standard in der Analyse, Hugo zeichnet die Skala aufs geteilte Microsoft Whiteboard | übernimmt Wert, Datum und Quelle, meldet sich, wenn es fehlt |
| 4 | **Krankentagegeld, Pflegezusatz** | nicht automatisch ansprechen | prüft im Hintergrund, zeigt es nur bei Relevanz in der Berater-Ansicht (selbstständig, PKV, Alter, Pflegerisiko der Eltern) |
| 5 | **Folgetermin** | Standard: direkt im Gespräch vereinbaren | verfolgt Unterlagen, erinnert vor dem Termin |
| 6 | **Eilfälle** (Fristen vor dem Konzept-Termin) | dürfen vorgezogen werden, der Folgetermin kann dann abweichen | legt sofort eine Aufgabe mit Fälligkeit an und zieht die Formalia-Checkliste mit vor |

### Zwei Quellen: Transkript und Whiteboard

- Hugo schreibt in jeder Beratung auf dem geteilten Whiteboard mit. Dort steht auch, was nicht ausgesprochen wird (z. B. die markierte Risiko-Skala). Das Transkript allein reicht also nicht.
- Whiteboards von Geschäftskonten liegen in OneDrive im Ordner `Whiteboards`. Vorgesehener Weg: Hugo exportiert als Bild, der Agent legt es neben das Transkript und liest es. **Noch nicht getestet** (Lesbarkeit der Handschrift, ob es ohne Export geht).
- Widersprechen sich die Quellen oder ist etwas unleserlich: nachfragen, nicht raten.
- Fachaussagen aus dem Gespräch sind **keine geprüften Fakten**. Bevor der Agent sie in Mails, Artefakte oder Konzepte übernimmt, prüft er sie an der aktuellen Rechtslage und meldet Hugo Abweichungen.
- **Transkript-Qualität:** Teams-Transkription mit Sprecher und Zeitstempel, aber Spracherkennungsfehler (Namen, Orte, Zahlen, Fachbegriffe). Plausibilisieren und Unsicheres als „unklar“ markieren.

### Formalia

**Hugos Praxis (2026-11-22):** Datenschutz, Geeignetheit, Beratungsdokumentation, Erstinformation und Maklervollmacht kommen, wenn der Mandant dem Konzept zugestimmt hat und es um Unterschriften geht. Nach dem ersten Termin nur auf Wunsch des Mandanten.

**Abgleich mit dem Gesetzestext (Agent, 2026-11-22, keine Rechtsberatung. Von Hugo am 22.11. zurückgestellt, Risiko vorerst akzeptiert, Wiedervorlage 07.12.2026):**

| Formalie | Gesetzlicher Zeitpunkt | Passt zur Praxis? |
|---|---|---|
| Beratungsdokumentation | vor Vertragsschluss in Textform (§ 62 VVG) | ja, wenn vor der Unterschrift übergeben |
| Geeignetheitserklärung | vor Vertragsschluss (§ 18 FinVermV) | ja, wenn vor der Unterschrift übergeben |
| Maklervollmacht | keine feste Frist, nötig vor dem Handeln für den Mandanten | ja |
| Erstinformation Versicherung | **beim ersten Geschäftskontakt**, bei Telefonkontakt unmittelbar danach (§§ 15, 16 VersVermV) | **nein** (O10) |
| Erstinformation Investment | **vor der ersten Anlageberatung**. Mündlich nur auf Wunsch des Anlegers, dann Textform nach Vertragsschluss (§ 12 FinVermV) | **nur eingeschränkt** (O10) |
| Datenschutzhinweise | bei der Erhebung (Art. 13 DSGVO), ohne Unterschrift. Gesundheitsdaten brauchen zusätzlich eine Grundlage nach Art. 9 | **nein** (O10) |
| Aufzeichnung | Zustimmung vorab (§ 201 StGB). Online-/Telefon-Anlageberatung nach § 34f: **Pflicht** mit Vorab-Information und **Zweckbindung** (§ 18a FinVermV) | **offen** (O11) |

Vorschlag zu O10: Erstinformation und Datenschutzhinweise als PDF an die Terminbestätigung nach dem Telefonat hängen, ohne Unterschrift. Für den Versand per Mail statt Papier im Telefonat kurz die Wahl lassen (§ 16 Abs. 2 VersVermV). Alle Unterschriften bleiben beim Abschluss.

Noch unbeantwortet: Soll der Agent die Beratungsdokumentation aus dem Transkript vorentwerfen? (hängt an O11)

### Was der Agent für die Analyse tut

**Vorher** (nach dem Telefonat):
- Mandant als **Interessent** anlegen: Name, empfohlen von, „Hint“ aus dem Telefonat, Termin (Art Analyse, online/Büro).
- **Berater-Spickzettel**: Empfehlungsgeber und was über ihn bekannt ist (Gesprächsöffner), Hint, Analyse-Checkliste (Bausteine + Checkliste oben).

**Nachher** (Teams-Transkript + Whiteboard-Bild liegen vor, O11 beachten):
1. Transkript und Whiteboard-Bild im neuen OneDrive-Ordner des Mandanten ablegen (`02 Termine/`), Ordner dabei anlegen.
2. **Profil** (Markdown) erstmals schreiben: Beruf und Entwicklung, Familie/Umfeld, Hobbys, Haltung zu Finanzen, Lebensstil-Wünsche, was erklärt wurde.
3. **Ziele** kurz / mittel / lang mit Betrag und Zeitpunkt.
4. **Finanzstatus**: Netto (Spanne), Nebeneinkünfte, Wohnkosten, Lebenshaltung, Rücklage, Sparraten je Topf, Drittel-Rechnung (Soll vs. Ist).
5. **Bestehende Verträge** (fremd verwaltet) mit Gesellschaft, Beitrag, Status (aktiv/pausiert), Hinweis.
6. **Aufgaben** nach Zuständigkeit: Unterlagen vom Mandanten, Prüfungen/Vergleiche für Hugo, offene Fragen.
7. **Mail-Entwurf „Unterlagen“** an den Mandanten: konkrete Liste der genannten Verträge und Schreiben, in Hugos Stil.
8. **Mandantenansicht v1** (dauerhaftes Artefakt, siehe `docs/08-update-termin.md`): Lebens-Zeitstrahl mit Zielen (statt Tablet-Skizze), Drittel-Regel, Ist-Aufstellung kurz/mittel/lang. **Berater-Ansicht v1**: Konzept-Ideen nach Priorität, Lücken, Vergleichskandidaten.
9. Lücken markieren (z. B. Sparrate unbekannt, Renteninformation fehlt).
10. Erinnerung: Dank an den Empfehlungsgeber.

**Zwischen Analyse und Konzept** (Unterlagen kommen per Mail):
- Unterlagen im Mandantenordner ablegen, Vertragsdaten (Beitrag, Fristen, Konditionen) übernehmen, angeforderte Unterlagen als erledigt markieren, fehlende nachhaken.
- Vergleichskandidaten für Hugo auflisten. Rechnen tut Hugo, Ausnahme **Kfz**: den NAFI-KFZ-Rechner bedient der Agent selbst (Skill `.claude/skills/kfz-vergleich/SKILL.md`), Antrag und Kündigung bleiben bei Hugo.

Wichtig: Gesundheitsangaben aus dem Gespräch nur als **Konsequenz** ins Profil (nur die Handlungsfolge für den Vertrag), keine Diagnosen. Das gilt unabhängig von der ausgesetzten AVV-Regel, als gute Praxis.

## Konzept-Termin

Grundlagen (2026-11-25): Hugos Beschreibung, vier Folien der VVO-Präsentation (Screenshots ohne Zahlen), der VVO-„Leitfaden Beratungsgespräch“ (Stand 14.05.2018) und der **Aufbau** der Unterlagen-Mail eines echten Konzepts. Leitfaden und Mail liegen **nicht** im Repo (VVO-intern bzw. personenbezogen). Ein Transkript gibt es noch nicht. Hugo nutzt den Leitfaden nur als grobe Orientierung.

### Ablauf (Hugo, 2026-11-25)

| # | Baustein | Inhalt | Werkzeug | Was erfasst wird |
|---|---|---|---|---|
| 1 | **Ankommen** | kurzer Smalltalk | – | – |
| 2 | **Einkommen heute** | Brutto → Steuer → Sozialabgaben (Arbeitslosen-, Kranken-/Pflege-, Rentenversicherung) → Netto → Verwendung: BU, private Vermögensbildung, Lebenshaltung/Luxus/Freizeit, Verbindlichkeiten, Wohnkosten, Absicherung von Risiken | VVO-Folie „Einkommen heute → Einkommen in Zukunft“, linke Seite | Finanzstatus mit Stichtag |
| 3 | **Einkommen in Zukunft** | Was davon braucht man bis ins Alter: Steuer, Kranken-/Pflegeversicherung, Lebenshaltung, Wohnkosten, Absicherung von Risiken | dieselbe Folie, rechte Seite | Bedarf im Alter (Grundlage der Rentenlücke) |
| 4 | **Übersicht** | Vorsorge (Gesundheit, Basisrisiken, Einkommen) und Vermögen (Haus und Wohnen, Kapital), Aufwand je Bereich „vor Optimierung“. In jeden Bereich kann Hugo hineinklicken | VVO-Folie „Übersicht“ | Ist-Aufwand je Bereich |
| 5 | **Gesundheit** | Stand heute vs. Vorschlag (z. B. Krankenkasse, Zahnzusatz) | Vergleiche (siehe unten) | Vorschläge |
| 6 | **Basisrisiken** | Privathaftpflicht, Hausrat, Rechtsschutz, Kfz: heute vs. Vorschlag | Vergleiche | Vorschläge |
| 7 | **Einkommen** (Arbeitskraft) | BU, ggf. Krankentagegeld, Unfall, Todesfall: heute vs. Vorschlag | Vergleiche | Vorschläge |
| 8 | **Haus und Wohnen** | bisher immer übersprungen, Hugo berät (noch) keine Immobilien | – | – |
| 9 | **Kapital kurz + mittel** | drei Töpfe: Heute (kurz) / berufstätige Jahre (mittel) / berufsfreie Jahre (lang). Kurz und mittel werden **bei gleicher Sparrate** verglichen (z. B. je 1.000 € im Monat), damit der Effekt sichtbar wird | VVO-Folien „drei Töpfe“ und „Vermögensaufbau“ | Ziele je Topf, Sparraten-Vorschlag |
| 10 | **Kapital lang** | Rentenlücke erklären, dann zeigen, wie sie kleiner wird, meist mit privater Altersvorsorge. bAV/Riester selten (passt nur bei wenigen, nicht Hugos Stil) | Rentenlücken-Rechnung | Rentenlücke vorher/nachher mit Annahmen, Vorschlag |
| 11 | **Durchgehend** | Zu jedem Bereich ein konkreter **Vertragsvorschlag** mit genauen Konditionen. Dazu ein **Marktvergleich** (alle relevanten Anbieter mit Preis) und ein **Detailvergleich** von drei Anbietern: der günstigste, einer mit gutem Preis-Leistungs-Verhältnis, einer qualitativ top. Sehr interaktiv, viele Fragen zwischendurch | Vergleichsrechner (z. B. Morgen & Morgen) | Vergleichs-PDFs als Link, Fragen und Einwände |
| 12 | **Abschluss des Termins** | Alle PDFs per Mail. Auftrag an den Mandanten: sichten, sacken lassen. Folgetermin für Fragen | Outlook | Fragerunde, Mail |

Im Konzept-Termin wird **nicht** unterschrieben. Der Leitfaden kennt „Abschluss heute“ (Option 1). Hugo arbeitet wie Option 2: drüber schlafen lassen, Fragen in einem zweiten Termin klären.

### Unterlagen nach dem Konzept (Aufbau eines echten Beispiels, ohne Daten)

Die Mail selbst ist kurz („wie besprochen anbei die Dokumente“). Je vorgeschlagenem Bereich hängen an:

| Dokument | Quelle | Inhalt |
|---|---|---|
| Marktvergleich `<Sparte>` | Morgen & Morgen | alle passenden Tarife, sortiert nach Monatsbeitrag, dazu Maximalbeitrag, Berufseinstufung, Rating |
| Leistungsvergleich `<Sparte>` | Morgen & Morgen | drei Tarife nebeneinander, Leistungskriterien mit erfüllt / eingeschränkt / nicht erfüllt |
| Kostenvergleich (bei Tarifen ohne Alterungsrückstellung, z. B. Zahnzusatz) | Morgen & Morgen | Beitragsverlauf je Tarif nach Alter, Beitragsentwicklung der letzten Jahre |
| Krankenkassen-Vergleich | Kassensuche (gesetzlicheKrankenkassen.de) | Beitragssatz, Service, Zusatzleistungen, Bonusprogramm zweier Kassen |
| Altersvorsorge | Anbieter | Produktinformation, Basisinformationsblatt, Angebot |

Die Vergleichs-PDFs enthalten die Eingabedaten des Mandanten (Geburtsdatum, Beruf, weitere Angaben zur Person). Ablage nur in OneDrive (`04 Analysen und Angebote/`), nie im Repo.

## Fragerunde (Hugo, 2026-11-25)

- Folgetermin nach dem Konzept, um die Fragen zu klären.
- Ergebnis ist eines von dreien: **Änderung** am Konzept (neue Vergleiche, erneut schicken), **weiterer Fragetermin** oder **Unterschriften-Termin**.

## Was der Agent für Konzept und Fragerunde tut

**Vor dem Konzept** (sobald die Unterlagen da sind):
1. **Zahlen-Spickzettel** für die VVO-Folien (Übergang, bis das eigene Artefakt steht): Einkommen heute Zeile für Zeile (aus Finanzstatus und Verträgen), Aufwand je Bereich (Gesundheit, Basisrisiken, Einkommen, Haus und Wohnen, Kapital). Hugo trägt die Werte ein, der Agent hat keinen Zugriff auf die Präsentation.
2. **„Vor Optimierung“ je Bereich:** bestehende Verträge mit Beitrag, Leistung, Schwächen und Lücken.
3. **Vergleichsvorgaben** je Bereich vorschlagen (z. B. Höhe BU-Rente, Endalter, wichtige Leistungskriterien), damit Hugo gezielt rechnet. Rechnen tut Hugo (Ausnahme Kfz, siehe oben).
4. **Rentenlücke vorrechnen** nach `agent/fachwissen.md` Abschnitt 6.1 (Bedarf im Alter, Rente brutto minus Kranken-/Pflegeversicherung und Steuer, Annahmen offen). Fehlt die Renteninformation: nachfassen.
5. **Beispiele in Zahlen:** kurz vs. mittel bei gleicher Sparrate, Wirkung der Vorschläge auf die Rentenlücke.
6. **Rechtslage prüfen** (`agent/fachwissen.md`), bevor etwas in Vorschläge, Mails oder Artefakte geht.
7. **Checkliste Unterlagen:** Liegen je vorgeschlagenem Bereich Marktvergleich, Leistungsvergleich und ggf. Angebot vor?
8. **Berater-Ansicht** aktualisieren: Reihenfolge, offene Fragen aus der Analyse, Ziele, an die die Vorschläge anknüpfen.

**Nach dem Konzept** (Transkript + Whiteboard, O11 beachten):
1. Termin zusammenfassen: je Vorschlag Stand (passt / offen / ändern / abgelehnt), Fragen und Einwände des Mandanten.
2. Vorschläge in der DB anlegen bzw. aktualisieren, mit Link auf die Vergleichs-PDFs.
3. **Mail-Entwurf** nach `agent/vorlagen/konzept-mail.md` mit allen PDFs und dem Termin für die Fragerunde. Nur Entwurf, Hugo schickt.
4. Fragerunde: Steht der im Termin vereinbarte Termin im Kalender? Wenn nicht, bei Hugo nachfragen.
5. **Mandanten-Artefakt** fortschreiben (`docs/10-mandanten-artefakt.md`): Übersicht heute/Vorschlag, Rentenlücke vorher/nachher, drei Töpfe mit Sparraten.
6. Status des Mandanten: Konzept → Fragerunde.

**Vor der Fragerunde:** Fragen bündeln, Antworten mit Quelle vorbereiten, geänderte Vergleiche bei Hugo anfordern.

## Fachwissen

Richtige Sachverhalte, Zahlen 2026, Rechenregeln (Rentenlücke, Steuern) und die Liste der falschen Aussagen im VVO-Leitfaden stehen zentral in **`agent/fachwissen.md`**. Der Leitfaden ist verkaufsgetrieben und teils veraltet. Der Agent übernimmt daraus weder Aussagen noch Formulierungen.

## Entscheidungen zum Konzept (Hugo, 2026-11-25)

1. **Vorschläge** werden als `Vertrag` mit Status „Vorschlag“ gespeichert. Beim Abschluss wird daraus der aktive Vertrag.
2. **Nur der empfohlene Tarif** je Bereich kommt in die DB. Die drei verglichenen stehen im verlinkten Leistungsvergleich.
3. Die **Fragerunde** wird im Konzept-Termin fest vereinbart. Der Agent prüft danach, ob der Termin im Kalender steht.
4. Die **Konzept-Mail** wird etwas ausführlicher: Vorlage `agent/vorlagen/konzept-mail.md`. Kurzfassung nur, wenn Hugo den Mandanten schon außerhalb des Termins gebrieft hat.
5. Die **Rentenlücke** rechnet Hugo bisher in der VVO-Präsentation. **Ziel:** weg von der VVO-Präsentation, hin zu **einem eigenen Artefakt je Mandant** für Analyse und Konzept, das der Agent erstellt (`docs/10-mandanten-artefakt.md`). Gezeigt nur per Bildschirmfreigabe, der Mandant bekommt am Ende die Mail mit den PDFs. Bis dahin liefert der Agent die Zahlen als Spickzettel.

## Abschluss (Hugo, 2026-11-25)

„Beim Abschluss passiert eigentlich nicht viel“:
1. **Verträge und Formalia durchgehen:** Anträge, Datenschutz-Einwilligung, Maklervollmacht, Beratungsdokumentation, ggf. Geeignetheitserklärung (Checkliste „Formalia“ oben).
2. **Unterschreiben.**
3. **Nach Empfehlungen fragen.** Für Hugo „richtig unangenehm“, deshalb spricht er es in Analyse und Konzept kaum an, obwohl seine Akquise zu 100 % von Empfehlungen abhängt. Siehe „Empfehlungen“ unten.

### Was der Agent für den Abschluss tut

**Vorher:**
1. **Formalia-Checkliste** (`Formalie`): Was fehlt noch, was muss unterschrieben werden? Liste an Hugo.
2. Je Vorschlag mit Stand „passt“: Antragsunterlagen bereit? Offene Gesundheits- oder Antragsfragen?
3. **Briefing** für Hugo, inklusive **Empfehlungsanlässe** (unten).
4. **Artefakt**, Kapitel „Nächste Schritte“: was heute unterschrieben wird, was danach passiert.

**Nachher:**
1. `Vertrag.Status` Vorschlag → **beantragt**. `Formalie` → unterschrieben, mit Ablage-Link (OneDrive).
2. **Police abwarten und prüfen:** Stimmt die Police mit dem Vorschlag überein (Beitrag, Leistung, Beginn)? Abweichungen an Hugo. Danach Status **aktiv**.
3. **Altverträge erst kündigen, wenn der neue Vertrag steht** (bei BU: Police da). Kündigungsaufgabe mit Frist und `VertragId` anlegen, Kündigung macht Hugo.
4. Mandant mit der Unterschrift auf **Abschluss**, mit der ersten Police auf **Bestand** setzen, `Terminrhythmus` eintragen, ersten Update-Termin **3 Monate** nach dem Abschluss vorschlagen.
5. Empfehlungen festhalten (wer hat den Text weitergeleitet, wer hat sich gemeldet), Dank an Empfehlungsgeber erinnern.

**Absprung:** nach 6 Wochen ohne Rückmeldung Erinnerung an Hugo mit Nachfass-Entwurf (Entscheidungen unten). Setzt Hugo „abgesprungen“: Datum in `StatusSeit`, Grund ins Profil.

## Empfehlungen: so, dass es sich nicht unangenehm anfühlt

Leitidee: **Nicht am Ende nach Namen fragen**, sondern es früh ankündigen, an echte Anlässe anknüpfen und dem Mandanten etwas zum Weiterleiten geben. Dann muss Hugo nie „verkaufen“, und rechtlich ist es sauber (`agent/fachwissen.md` Abschnitt 8).

| # | Baustein | Wann | Was der Agent liefert |
|---|---|---|---|
| 1 | **Früh ankündigen**, ein Satz | Analyse, bei der Vorstellung (Baustein 2) | Satz im Briefing, z. B. „Ich arbeite fast nur über Empfehlungen, so bist du ja auch zu mir gekommen. Wenn du am Ende zufrieden bist, erzähl gern von mir.“ Später ist die Frage dann nur noch eine Erinnerung |
| 2 | **Anlässe statt Listen** | jeder Termin | Aus Transkript und Profil: erwähnte Personen mit passendem Thema (Partner, Geschwister, Kollegen, „mein Bruder fängt gerade an zu arbeiten“). Im Briefing mit einem passenden Satz, z. B. „Du hattest deine Schwester erwähnt … wenn sie mag, kann sie sich gern melden.“ |
| 3 | **Der richtige Moment** | nach positivem Feedback: Ende der Analyse (Hugos Feedback-Frage), nach der Fragerunde, nach der Unterschrift, im Update-Termin nach guten Nachrichten | Markierung im Briefing: „guter Moment für die Empfehlungsfrage“ |
| 4 | **Zum Weiterleiten** statt Namen nennen | nach dem Abschluss (und wenn ein Anlass da ist) | Kurzer Text, den der Mandant per WhatsApp oder Mail weiterleiten kann, mit Hugos Kontakt (`agent/vorlagen/empfehlung-weiterleiten.md`). Die empfohlene Person meldet sich selbst, Hugo ruft niemanden ungefragt an |
| 5 | **Danke sagen** | sobald sich jemand meldet | Erinnerung an Hugo. Kleines Dankeschön höchstens 15 €, wenn der Empfehlungsgeber selbst Versicherungskunde ist. **Nie** Details über die Finanzen der empfohlenen Person erzählen |
| 6 | **Nachhalten** | laufend | Wer hat weitergeleitet, wer hat sich gemeldet. Die empfohlene Person wird **nicht** angerufen oder angeschrieben, solange sie nicht selbst Kontakt aufnimmt oder zugestimmt hat |

Optional (Hugo entscheidet): dezente letzte Folie im Artefakt, z. B. „Zu mir kommt man fast immer über Empfehlungen, so wie du über X.“ Dann sagt das Artefakt den Satz, nicht Hugo.

## Entscheidungen zum Abschluss (Hugo, 2026-11-25)

1. **Anträge** laufen über **JDC**. Der Agent gleicht die Police ab, sobald sie dort vorliegt (Lesen über JDC iCRM, Skill `.claude/skills/kfz-vergleich/SKILL.md`; ob Policen dort als Dokument liegen, beim ersten Fall prüfen).
2. **Status:** Unterschrift → „Abschluss“, erste Police → „Bestand“.
3. **Absprung:** 6 Wochen ohne Rückmeldung (gezählt ab `StatusSeit` bzw. letztem Kontakt). Dann erinnert der Agent Hugo und bietet einen freundlichen Nachfass-Entwurf an. Hugo entscheidet, ob er ihn schickt oder den Mandanten auf „abgesprungen“ setzt.
4. **Erster Update-Termin** 3 Monate nach dem Abschluss, danach der vereinbarte Rhythmus.
5. **Empfehlungen:** Die sechs Bausteine passen (Hugo: „sehr gut“). Offen ist nur noch, ob das Artefakt eine dezente letzte Folie dazu bekommt.

## Auswirkungen aufs Datenmodell (Vorschlag, noch nicht entschieden)

| Wo | Neu | Warum |
|---|---|---|
| `Mandant` | `EmpfohlenVon` (Verweis auf Mandant oder Freitext), `Quelle`, `Erstkontakt` (Hint), `Geburtsjahr`, `Schwerpunkt` (Versicherung/Investment/beides), `Risikoprofil` (1–10) + `RisikoprofilAm` + `RisikoprofilQuelle` | Empfehlungen nachverfolgen und danken, Alter für Zeitstrahl/Rentenrechnung, Geeignetheit |
| `Mandant.Status` | Interessent → Analyse → Konzept → Fragerunde → Abschluss → Bestand (oder abgesprungen) | Pipeline neuer Mandanten |
| `Termin` | `Art` + Analyse / Konzept / Fragerunde / Unterschrift; `Ort` (online/Büro) | – |
| **neu** `Ziel` | `MandantId`, `Topf` (kurz/mittel/lang), `Beschreibung`, `Betrag`, `Zeitpunkt` (Jahr/Alter), `Status` (offen/erreicht/verworfen) | Kern von Hugos Methode; Zeitstrahl im Artefakt; in Update-Terminen nachhalten |
| **neu** `Finanzstatus` | `MandantId`, `Stichtag`, `NettoVon`/`NettoBis`, `Nebeneinkommen`, `Wohnkosten`, `Lebenshaltung`, `Ruecklage`, `SparrateKurz`/`Mittel`/`Lang`, `Notiz` | Drittel-Regel, Grafik im Artefakt, Entwicklung über die Jahre |
| `Vertrag` | `Status` (aktiv/pausiert/gekündigt/Angebot), `Betreuung` (Hugo/fremd), `Hinweis`, `Quelle` (Analyse/Dokument/JDC) | In der Analyse werden v. a. **fremde** Verträge erfasst; JDC kennt nur Hugos Bestand |
| `Aufgabe` | `Zustaendig` (Hugo/Mandant/Agent) | Unterlagen vom Mandanten vs. Prüfungen von Hugo; Rückblick „beide Seiten“ im Update-Termin |
| `Termin` | `WhiteboardLink` | zweite Quelle neben `TranskriptLink` |
| **neu** `Formalie` | `MandantId`, `Art`, `Status` (offen/übergeben/unterschrieben), `Datum`, `AblageLink` | Checkliste: meldet Fehlendes, sobald eine Unterschrift ansteht (auch bei Eilfällen) |
| `Finanzstatus` | `Brutto`, `Steuer`, `AbgabenAV`, `AbgabenKVPV`, `AbgabenRV`, `Verbindlichkeiten` | Folie „Einkommen heute“ im Konzept (2026-11-25) |
| `Finanzstatus` | `RenteLautInfo` (mtl., aus der Renteninformation), `RenteninfoStand`, `Rentenbeginn` (Jahr), `BedarfImAlter`, `Rentenluecke`, `Annahmen` (Text: Inflation, Steigerung) | Rentenlücke im Konzept, in Update-Terminen nachhalten |
| `Vertrag` | `Status` um **Vorschlag**, beantragt, abgelehnt erweitern (ersetzt „Angebot“, **entschieden** Hugo 2026-11-25) | Vorschlag aus dem Konzept wird beim Abschluss zum aktiven Vertrag |
| `Vertrag` | `Bereich` (Gesundheit / Basisrisiken / Einkommen / Haus und Wohnen / Kapital), `Topf` (kurz/mittel/lang, nur Kapital) | Übersicht und drei Töpfe wie in der Präsentation |
| `Vertrag` | `ErsetztVertragId`, `Variante` (welche der drei: günstig / Preis-Leistung / Top), `TerminId` (vorgestellt in), `VergleichLink` (nur der empfohlene Tarif wird gespeichert, Hugo 2026-11-25) | „vor/nach Optimierung“, Vergleichs-PDFs in OneDrive |

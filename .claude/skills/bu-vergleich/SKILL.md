---
name: bu-vergleich
description: Berufsunfähigkeitsversicherung (BU) für einen Mandanten von Hugo vergleichen oder ein Gegenangebot eines anderen Beraters prüfen. Rechnet in Morgen & Morgen (M&M) über das JDC-Maklerportal mit gleicher Rente und gleichem Endalter, lädt das Vergleichs-PDF herunter, schreibt eine BU-Prüfung mit Tabelle, Leistungsmerkmalen, Einordnung, Argumenten und Einwänden in den OneDrive-Mandantenordner und prüft Hugos Aussagen aus dem Transkript. Immer verwenden bei BU, Berufsunfähigkeit, SBU, Gegenangebot, R+V/Canada Life/Hannoversche-Vergleich, Endalter, BU-Rente oder Morgen & Morgen, auch wenn das Portal nicht genannt wird.
---

# BU-Vergleich und Prüfung von Gegenangeboten

Stand 2026-12-08 · erprobt am 25.11.2026 (Gegenangebot eines anderen Beraters fair nachgerechnet, Argumente für das Gespräch). Diese Datei ist die **einzige** Anleitung dafür. Neue Erkenntnisse hier eintragen, ohne Mandantendaten. Allgemeine Werkzeug-Tipps: `agent/arbeitsweise.md`.

## 1. Rahmen

- Werkzeug: **Claude in Chrome** in Hugos Edge, Tab-Gruppe mit JDC iCRM. Login macht Hugo.
- Der Mandant ist in JDC angelegt (sonst wie im Skill `kfz-vergleich` Abschnitt 3). M&M übernimmt Name und Geburtsdatum.
- **Kein Antrag** aus M&M („Jetzt beantragen“) ohne Hugos ausdrückliches Ja.
- **Keine Gesundheitsangaben** in den Rechner oder ins Profil (nur Handlungsfolgen). Die Gesundheitsprüfung macht der Versicherer, bei Unklarheiten erst eine anonyme Risikovoranfrage.

## 2. Was vorher feststehen muss

| Angabe | Hinweis |
|---|---|
| Beruf wie im Arbeitsvertrag | bestimmt die Berufsgruppe und den Preis |
| Anteil Bürotätigkeit in % | wichtig für die Einstufung |
| Raucher ja/nein | Raucher zahlen deutlich mehr. Umstufung nach Rauchstopp je Tarif prüfen |
| Versicherungsbeginn | meist nächster Monatserster |
| Versicherungs- und Leistungsendalter | in der Regel **67** (`agent/fachwissen.md` 9.1: Rente frühestens 63 mit 35 Jahren und 14,4 % Abschlag) |
| Monatliche BU-Rente | nach Netto. **Alle** Angebote mit derselben Rente |
| Gegenangebote | Tarif, Rente, Endalter, **Zahl- und Höchstbeitrag**, Rabatte (z. B. Mitgliedsrabatt einer Bank) |
| Eigene frühere Angebote | im Ordner `Konzept`/`Unterlagen Konzept` des Mandanten |

## 3. Weg zum Rechner

1. JDC iCRM → Kundenliste → Kunde öffnen.
2. Symbol **„Rechner & Beratung“** in der Kundenkopfzeile (oder Taschenrechner in der Zeile der Kundenliste).
3. **„Leben-, Kranken-, SHU-Rechner“** → **Morgen & Morgen**. M&M Office öffnet sich in einem neuen Tab (`mumoffice.morgenundmorgen.de`), danach `tabs_context_mcp`.

## 4. Rechnen

1. Gibt es schon eine Berechnung: in der Liste **duplizieren** und die Kopie bearbeiten.
2. Reiter **Vorgaben, Person:** Beruf eintippen, Vorschlag wählen. Prozent Bürotätigkeit.
3. Reiter **Tarifvorgaben:** Versicherungsbeginn, Versicherungsendalter, Leistungsendalter, monatliche Rente. Feld per Dreifachklick markieren, tippen, mit Tab verlassen.
4. Filter nach Bedarf, z. B. Nachversicherungsgarantie.
5. **Berechnen.** Ergebnis: alle Tarife mit Zahlbeitrag und Höchstbeitrag (im Testfall 135 Tarife von 29 Anbietern).

Stolpersteine:
- Die **Anbietersuche** im Ergebnis kann die Liste auf 0 filtern, auch nach dem Leeren. Dann zurück zu den Vorgaben und neu berechnen.
- Fehlt ein Anbieter, steht der Grund in der Liste der **nicht berechneten Tarife** (Berechnungsprotokoll mit Filterfeld).
- Rabatte wie Mitgliedsrabatte rechnet M&M nicht. Varianten wie „comfort“ und „comfort pro“ mit dem Gegenangebot abgleichen.
- `get_page_text` funktioniert in M&M gut und liefert Ergebnisliste und Vergleich als Text.

## 5. Vergleich und PDF

1. Tarife über die Kästchen links auswählen. **Höchstens 5** kommen in den Vergleich.
2. **Vergleich** öffnen, Ansicht „Leistungskriterien“. `get_page_text` liest alle Merkmale (Leistungsstärke, Verweisung, befristetes Anerkenntnis, § 163 VVG, Nachversicherung, AU/DU-Klausel, Laufzeitende usw.).
3. **PDF erzeugen** öffnet einen Druck-Tab (`/app/api/Folder/PrintPage?id=…&viewType=ALL`). Der Druckdialog ist nicht bedienbar.
4. Download im Druck-Tab per `javascript_tool`: Druck-URL mit `fetch(url, {credentials: 'include'})` laden, Blob über einen Link mit `download`-Attribut speichern, sprechender Name, z. B. `BU-Vergleich <Name> <Rente> EUR bis <Endalter>.pdf`. Hugo sagen, dass es per Skript lief.
5. PDF in den Mandantenordner `Unterlagen Konzept` hochladen (`agent/arbeitsweise.md` Abschnitt 5).

## 6. BU-Prüfung schreiben (Markdown in `Unterlagen Konzept`)

Dateiname `BU-Prüfung <Vorname Nachname> <JJJJ-MM-TT>.md`, oben **„Intern, nicht an die Mandantin/den Mandanten weitergeben“**. Aufbau, der sich bewährt hat:

1. **Kurzfazit** (3–5 Punkte): Sind die Angebote vergleichbar? Wer ist fair gerechnet günstiger? Endalter-Empfehlung. Vorschlag „wenn Sicherheit zählt / wenn Preis zählt“.
2. **Alle Angebote im Überblick:** Tabelle Anbieter/Tarif, Rente, bis Alter, **Zahlbeitrag, Höchstbeitrag**, Quelle. Hinweise darunter: fester Beitrag ja/nein, Rabatte, Variante, unterschiedliche Laufzeitenden, fehlende Anbieter.
3. **Leistungen, die zählen:** Merkmal-Tabelle je Tarif (M&M-Leistungsstärke, volle Rente ab 50 %, abstrakte Verweisung, befristetes Anerkenntnis, Verzicht § 163 VVG, Kräfteverfall, Leistungsberatung, Beitragsfreistellung, Nachversicherung inkl. Grenzen und Ende, gesetzliche EU = BU, AU-Klausel). Darunter Besonderheiten.
4. **Einordnung** je Tarif, fair, mit Stärken und Schwächen. Leistungsquoten nur mit Herkunft (Versicherer oder Ratingagentur, Jahr) und dem Hinweis, dass sie wenig aussagen.
5. **Empfehlungen für das Gespräch:** Endalter, Rentenhöhe festlegen, Höchstbeitrag zeigen, Rauchen, Risikovoranfrage, Rabattbedingungen.
6. **Aussagen aus dem Transkript, die nicht stimmen**, mit Primärquelle. Was gestimmt hat. Haftungsrelevante Sätze extra.
7. **Argumente für das Gespräch** (auf Hugos Wunsch): Grundhaltung (Mitbewerber nicht schlechtreden), Einstiegssatz, je Wunschtarif eine Tabelle „Punkt / unser Tarif / Gegenangebot / was es für den Mandanten heißt“, **„Wo das Gegenangebot vorne liegt“** ehrlich, „Was gegen unseren Tarif spricht“, ein Satz zum Mitnehmen, Tabelle **Einwände und Antworten**. Eigene Fehlaussagen aus früheren Terminen offen richtigstellen.
8. **Nächste Schritte** als Checkliste.

Fakten zu Versicherern immer prüfen, z. B.: Canada Life ist eine irische Gesellschaft (Finanzaufsicht Central Bank of Ireland, BaFin nur Rechtsaufsicht), **kein Mitglied im Sicherungsfonds Protektor** (Klage auf Aufnahme abgewiesen, VG Berlin 1 A 224.07), fester Beitrag ohne Überschüsse. Deutsche Lebensversicherer sind Pflichtmitglied im Sicherungsfonds (§ 221 VAG).

## 7. Ablage und Nacharbeit

- PDF und Prüfung in `Unterlagen Konzept`, Profil des Mandanten fortschreiben (Entscheidung, offene Fragen, Frist der Rückmeldung).
- Antwort an den Mandanten nur als Outlook-Entwurf, schlank (`agent/arbeitsweise.md` Abschnitt 2).
- Neue Erkenntnisse hier, Verlauf in `docs/LOG.md`.

# Phase 3 – DB-Schema

> ⏸ **Zurückgestellt (Hugo, 2026-12-24):** `001_init.sql` vorerst **nicht ausführen**. Gedächtnis ist das Profil je Mandant im OneDrive (`agent/README.md` Abschnitte 3 und 9). Das Datenmodell bleibt freigegeben, falls die Datenbank doch kommt. Alles zu Copilot und Telegram unten ist verworfen.

**Status: ✅ Datenmodell v1 FREIGEGEBEN (Hugo, 2026-11-25)** in `db/migrations/001_init.sql`, noch **nicht ausgeführt**. Tabellen und Auswahlwerte: Abschnitt „Entitäten“ unten. Der Tabellenentwurf aus `docs/HANDOVER-2026-11-11.md` ist ungültig.
Noch **keine** Migration; DAB hat nur den Platzhalter `Verbindungstest`.

## Konzept v0 (Vorschlag Agent, 2026-11-12, noch nicht freigegeben)

### Ausgangspunkt (Hugo, 2026-11-12)

- Hauptsystem ist **JDC** (Jung, DMS & Cie. Portal): Vertragsbestand. **Keine Schnittstelle.** Das CRM von **VVO** wird kaum noch genutzt.
- Der Agent soll alles übernehmen, was in JDC **nicht** geht:
  - Termin-**Transkripte** dem Mandanten zuordnen und darauf zugreifen
  - **Fristen und Konditionen** der Verträge kennen (Quelle JDC oder Kopie in OneDrive)
  - in **OneDrive** navigieren, Dokumente lesen, OneDrive **organisieren** (ein Ordner je Mandant)
  - Termine sauber **vor- und nachbereiten**, Kontext zusammenstellen → braucht ein **Gedächtnis**
- Also **kein klassisches CRM**, sondern eine Datenbank, die **verknüpft** und sich **merkt**.

### Rollen der Speicher („jede Information hat genau einen Heimatort“)

| Speicher | Heimat für | Zugriff Agent |
|---|---|---|
| **JDC** | Vertragsbestand (Wahrheit) | keiner (keine API). Hugo exportiert bei Bedarf (PDF/Excel) in den OneDrive-Eingang |
| **OneDrive** (Ordner je Mandant) | **Dokumente und lange Texte**: Policen, Angebote, Transkripte, Protokolle | Microsoft-365-Connector in claude.ai (lesen, suchen, Ordner anlegen, verschieben, umbenennen) |
| **HF-CRM-Datenbank** | **Gedächtnis + Verknüpfungen**: wer ist wer, welcher Ordner, welche Fristen, was wurde besprochen, was ist offen. Kurzfassungen + Links, keine Volltexte | Connector `HF-CRM` (lesen, anlegen, ändern; kein Löschen) |
| **Outlook** | Termine und Mails (Wahrheit für Zeitpunkte) | Microsoft-365-Connector |
| **GitHub-Repo** | **Arbeitsanweisungen** des Agenten (wie Vorbereitung/Nachbereitung/Ablage gehen) + Bauplan. **Keine Mandantendaten** | Repo-Dateien als Anweisungen für Routinen/Projekte |

**Gedächtnis: Repo oder Datenbank?** Beides, getrennt nach Art:
- *Was* der Agent über Mandanten weiß → **Datenbank** (abfragbar: „alle Fristen in 90 Tagen“, „was weiß ich über Familie X“; erreichbar aus jedem Claude-Zugang und für Copilot/Dashboard; liegt im eigenen Azure-Tenant in der EU, Zugriff nur mit Hugos Login). Das Weiche steht als **Markdown-Profil je Mandant** in der DB (`Mandant.Profil`), das Harte in Tabellen.
- *Wie* der Agent arbeitet → **Repo** (versioniert, gut lesbar, als Anweisung ladbar).
- Mandantendaten **nicht** ins Repo (GitHub, jede Cloud-Session klont eine Kopie, nur in Claude Code erreichbar, übergreifend schlecht abfragbar) und **nicht** in Claudes eingebaute Erinnerungsfunktion (nicht strukturiert, nicht teilbar mit Routinen).

### Voller Kontext: drei Schichten (Entscheidung Hugo 2026-11-12: „immer voller Kontext über den Mandanten“)

| Schicht | Inhalt | Umfang | Wann geladen |
|---|---|---|---|
| **1. Profil** `Mandant.Profil` | Lebendes Markdown-Dokument: Familie, Beruf, Ziele, Vorlieben, Absicherungslage in Worten, Gesprächsverlauf in Kurzform, offene Themen. Der Agent **verdichtet** es nach jedem Termin | 1–3 Seiten, ca. 2–4k Tokens | **immer** (jede Vorbereitung, jede Frage zum Mandanten) |
| **2. Verlauf + harte Daten** | `Termin.Zusammenfassung`/`Ergebnisse` (letzte 3–5), offene `Aufgabe`n, `Vertrag` mit Fristen/Konditionen | ca. 2–3k Tokens | **immer** bei Vorbereitung |
| **3. Rohmaterial** | Volltranskripte, Policen, Angebote | je Transkript ca. 13k Tokens (1 h) | **nur bei Bedarf**, gezielt (z. B. „was genau hat er zur Rente gesagt?“) |

Warum nicht immer alles laden: Alle Transkripte eines Mandanten nach 5 Jahren (4 Termine/Jahr) wären ca. 255k Tokens. Das passt nicht sinnvoll in den Kontext, ist langsam, verbraucht Nutzungslimits und verschlechtert die Antworten („lost in the middle“). **Voller Kontext entsteht dadurch, dass die Nachbereitung jedes Transkript sofort in Profil und Zusammenfassung verdichtet.** Rohmaterial bleibt jederzeit abrufbar.

### Performance (Abwägung Repo vs. DB, 2026-11-12)

- Anzahl der Connector-Aufrufe hängt vom Design ab, nicht von der Zahl der Notizen: Vorbereitung = 2–3 Aufrufe (Profil, offene Aufgaben/Fristen, letzte Termine), parallel möglich. Nachbereitung = Profil 1× schreiben + Termin + wenige Aufgaben.
- Warm ca. 0,5–2 s je Aufruf. **Kaltstart** beim ersten Zugriff nach Leerlauf: Container wacht auf (Sekunden) und die Free-DB läuft nach 60 min Pause wieder an (bis ca. 1 min). Gegenmittel: Morgen-Routine (Terminvorbereitung) weckt alles vorab. Noch nicht gemessen.
- Repo-Dateien wären in Claude-Code-Sessions zwar sofort lesbar, aber nicht im claude.ai-Chat/Handy, nicht für Dashboard/Copilot, übergreifend schlecht abfragbar, und jede Cloud-Session hätte eine Kopie aller Mandantendaten. Token-Kosten sind bei beiden gleich.

### Tabellen v0 (Skelett, Details folgen „on the way“)

| Tabelle | Zweck | Kernfelder |
|---|---|---|
| `Mandant` | Wer, und wo liegt was | `MandantId` (GUID), `Anzeigename`, `Art` (Person/Haushalt/Firma), `Status` (Interessent/aktiv/inaktiv), `OneDriveOrdnerId` + `OneDriveOrdnerPfad`, `JdcKundennummer`, `VvoKundennummer`, `EMail` (Zuordnung von Kalender/Mails), **`Profil`** (Markdown, `NVARCHAR(MAX)`, Schicht 1), `ProfilStand` (wann zuletzt verdichtet), **`Terminrhythmus`** (Quartal/Halbjahr), **`ArtefaktUrl`** (das eine dauerhafte Artefakt, `docs/10-mandanten-artefakt.md`; bis 25.11. zwei Felder), `ErstelltAm`, `GeaendertAm` |
| `Termin` | Jeder Kontakt mit Vor- und Nachbereitung (auch Telefonat) | `TerminId`, `MandantId`, `Beginn`, `Art` (Update, Erstgespräch, Beratung, Telefonat …), `OutlookEventId`, `Vorbereitung` (Kurztext, inkl. welche Themen aus dem Radar gezeigt werden), `Zusammenfassung`, `Ergebnisse`, `TranskriptLink` (OneDrive), `Status` (geplant/vorbereitet/durchgeführt/nachbereitet) |
| `Depotstand` | Depot-Stand je Stichtag (FNZ, heute per Screenshot von Kai Stettner) | `DepotstandId`, `MandantId`, `Stichtag`, `Depotnummer` (optional), `Gesamtwert`, `Einzahlungen` (optional), `QuelleLink` (Screenshot im OneDrive), `ErstelltAm` |
| `DepotPosition` | Positionen eines Depotstands (für Zusammensetzung + Verlauf) | `DepotPositionId`, `DepotstandId`, `Bezeichnung`, `ISIN` (optional), `Anteile` (optional), `Wert`, `Anteil` (%) |
| `Thema` | **Themen-Radar** (zentral): Markt und große Änderungen bei Vorsorge/Versicherung/Steuer | `ThemaId`, `Kategorie` (Markt/Vorsorge/Versicherung/Steuer), `Titel`, `Kurzfassung`, `Zeitraum` bzw. `GiltAb`, `BetrifftWen` (Kriterien in Worten, z. B. „Riester-Vertrag“, „Kinder“), `QuelleLink`, `Status` (aktuell/archiv), `ErstelltAm` |
| `Vertrag` | Kurzinfo für Fristen und Konditionen, **nicht** der Bestand | `VertragId`, `MandantId`, `Sparte`, `Gesellschaft`, `Vertragsnummer`, `Beginn`, `Ablauf`, `KuendigungBis` (Datum), `Beitrag`, `Zahlweise`, `KonditionenKurz`, `QuelleLink` (OneDrive/JDC-Export), `StandVom` |
| `Aufgabe` | Fristen, Wiedervorlagen, To-dos | `AufgabeId`, `MandantId` (optional), `Titel`, `FaelligAm`, `Art` (Frist/Wiedervorlage/To-do), `VertragId`/`TerminId` (optional), `Status` (offen/erledigt), `ErledigtAm` |
| _später, nur mit automatischem Import:_ `Transkript` | Volltext-Kopie für SQL-Suche über alle Transkripte | erst, wenn ein Import **ohne Claude** existiert (siehe Entscheidung 5). Bis dahin: Volltext nur in OneDrive, `Termin.TranskriptLink` verweist darauf |
| _später:_ `ProfilVersion` | Alte Profilstände, falls Verlauf über die Termin-Zusammenfassungen hinaus gebraucht wird | erst bei Bedarf |
| _später:_ `Dokument` | Index wichtiger Dateien mit Kurzbeschreibung | erst, wenn OneDrive-Suche nicht reicht |

Entfallen gegenüber dem ersten Entwurf: Tabelle `Fakt` (einzelne Aussagen) → ersetzt durch `Mandant.Profil` (weniger Aufrufe, liest sich wie eine Akte, Agent verdichtet selbst).

### Gesamtübersicht Tabellen-Kandidaten (Stand 2026-11-25, noch nicht final)

Bündelt die Tabelle oben mit den Ergänzungen aus `docs/08-update-termin.md` und `docs/09-neumandant.md`. Grundlage für `db/migrations/001_init.sql`. Final erst nach dem Gespräch zu Konzept-Termin, Fragerunde und Abschluss.

| Tabelle | Zweck | Felder (Kern + Ergänzungen) | Quelle |
|---|---|---|---|
| `Mandant` | wer, wo liegt was, Gedächtnis | `MandantId`, `Anzeigename`, `Art`, `Status` (Interessent → Analyse → Konzept → Fragerunde → Abschluss → Bestand / abgesprungen / inaktiv), `OneDriveOrdnerId`, `OneDriveOrdnerPfad`, `JdcKundennummer`, `VvoKundennummer`, `EMail`, `Profil` (Markdown), `ProfilStand`, `Terminrhythmus`, `ArtefaktUrl`, `EmpfohlenVon`, `Quelle`, `Erstkontakt` (Hint), `Geburtsjahr`, `Schwerpunkt`, `Risikoprofil`, `RisikoprofilAm`, `RisikoprofilQuelle`, `ErstelltAm`, `GeaendertAm` | 02, 08, 09 |
| `Termin` | jeder Kontakt | `TerminId`, `MandantId`, `Beginn`, `Art` (Analyse, Konzept, Fragerunde, Unterschrift, Update, Beratung, Telefonat), `Ort` (online/Büro), `OutlookEventId`, `Vorbereitung`, `Zusammenfassung`, `Ergebnisse`, `TranskriptLink`, `WhiteboardLink`, `Status` | 02, 09 |
| `Ziel` | Hugos Kern-Methode kurz/mittel/lang | `ZielId`, `MandantId`, `Topf`, `Beschreibung`, `Betrag`, `Zeitpunkt` (Jahr/Alter), `Status` (offen/erreicht/verworfen) | 09 |
| `Finanzstatus` | Drittel-Regel, Verlauf | `FinanzstatusId`, `MandantId`, `Stichtag`, `NettoVon`, `NettoBis`, `Nebeneinkommen`, `Wohnkosten`, `Lebenshaltung`, `Ruecklage`, `SparrateKurz`, `SparrateMittel`, `SparrateLang`, `Notiz`; **Konzept:** `Brutto`, `Steuer`, `AbgabenAV`, `AbgabenKVPV`, `AbgabenRV`, `Verbindlichkeiten`, `RenteLautInfo`, `RenteninfoStand`, `Rentenbeginn`, `BedarfImAlter`, `Rentenluecke`, `Annahmen` | 09 |
| `Vertrag` | Fristen + Konditionen (nicht der Bestand) | `VertragId`, `MandantId`, `Sparte`, `Gesellschaft`, `Vertragsnummer`, `Beginn`, `Ablauf`, `KuendigungBis`, `Beitrag`, `Zahlweise`, `KonditionenKurz`, `Status` (aktiv/pausiert/gekündigt/**Vorschlag**/beantragt/abgelehnt), `Betreuung` (Hugo/fremd), `Hinweis`, `Quelle` (Analyse/Dokument/JDC), `QuelleLink`, `StandVom`; **Konzept:** `Bereich` (Gesundheit/Basisrisiken/Einkommen/Haus und Wohnen/Kapital), `Topf` (kurz/mittel/lang), `ErsetztVertragId`, `Variante` (günstig/Preis-Leistung/Top), `TerminId`, `VergleichLink` | 02, 09 |
| `Aufgabe` | Fristen, Wiedervorlagen, To-dos, Unterlagen | `AufgabeId`, `MandantId`, `Titel`, `FaelligAm`, `Art`, `Zustaendig` (Hugo/Mandant/Agent), `VertragId`, `TerminId`, `Status`, `ErledigtAm` | 02, 09 |
| `Formalie` | Checkliste vor Unterschriften | `FormalieId`, `MandantId`, `Art` (Erstinformation, Datenschutz, Maklervollmacht, Geeignetheit, Beratungsdokumentation, Aufzeichnung), `Status` (offen/übergeben/unterschrieben), `Datum`, `AblageLink` | 09 |
| `Depotstand` | FNZ-Depot je Stichtag | `DepotstandId`, `MandantId`, `Stichtag`, `Depotnummer`, `Gesamtwert`, `Einzahlungen`, `QuelleLink`, `ErstelltAm` | 08 |
| `DepotPosition` | Positionen eines Stands | `DepotPositionId`, `DepotstandId`, `Bezeichnung`, `ISIN`, `Anteile`, `Wert`, `Anteil` | 08 |
| `Thema` | zentrales Themen-Radar | `ThemaId`, `Kategorie`, `Titel`, `Kurzfassung`, `Zeitraum`/`GiltAb`, `BetrifftWen`, `QuelleLink`, `Status`, `ErstelltAm` | 08 |
| _später_ `Transkript`, `ProfilVersion`, `Dokument` | siehe oben | nur bei Bedarf (`Transkript` nur mit Import ohne Claude) | 02 |

Offene Modellfragen: Mandant = Person oder Haushalt (Entscheidung 2), JDC-Exportformat (Entscheidung 4), Felder aus dem Abschluss. **Entschieden 2026-11-25:** Vorschläge als `Vertrag` mit Status „Vorschlag“, nur der empfohlene Tarif. **Entschieden 2026-11-25:** `Mandant.ArtefaktUrl` (1 Mandant = 1 Artefakt, `docs/10-mandanten-artefakt.md`).

### Abläufe (Beispiele)

- **Vorbereitung** (Details, Ablauf im Termin und Artefakte: `docs/08-update-termin.md`; Routine morgens oder auf Zuruf): Outlook-Termine → Mandant über E-Mail/Name zuordnen → aus der DB `Mandant.Profil`, letzte `Termin`e, offene `Aufgabe`n, `Vertrag` mit nahen Fristen (Schichten 1 + 2); aus OneDrive neue Dokumente → Briefing an Hugo, Kurzfassung in `Termin.Vorbereitung`.
- **Nachbereitung** (Reihenfolge):
  1. Transkript landet in OneDrive (`_Eingang`) → Agent ordnet es Mandant + Termin zu und verschiebt die Originaldatei nach `02 Termine/` des Mandanten (Dateiname `JJJJ-MM-TT Art.docx`).
  2. Agent **liest** das Transkript (Microsoft-365-Connector, nur Eingabe-Tokens) → `Termin.Zusammenfassung`/`Ergebnisse` + **`Termin.TranskriptLink`** (Link auf die Datei im Mandantenordner), `Status` = nachbereitet.
  3. **`Mandant.Profil` aktualisieren und verdichten** (Neues einarbeiten, Überholtes ersetzen, Umfang halten).
  4. `Aufgabe`n anlegen. Entwurf einer Folge-Mail in Outlook **nur, wenn der Mandant noch Infos von Hugo erwartet** (Hugo, 2026-11-12).

  Der Volltext wird **nicht** in die DB kopiert: Claude müsste ihn dafür komplett abschreiben (je Gesprächsstunde ca. 13k Output-Tokens, Minuten Schreibzeit, Risiko nicht wortgetreuer Kopie). Rohmaterial bei Bedarf über `TranskriptLink` aus OneDrive lesen.
- **Fristen**: wöchentlich `Vertrag.KuendigungBis`/`Ablauf` und `Aufgabe.FaelligAm` der nächsten 90 Tage → Liste an Hugo.
- **JDC-Abgleich**: Hugo legt Exporte in den OneDrive-Eingang → Agent legt sie im Mandantenordner ab und trägt Fristen/Konditionen in `Vertrag` ein (mit `StandVom` + Link).

### OneDrive-Struktur (Vorschlag)

```
Mandanten/
  _Eingang/                       ← JDC-Exporte, neue Transkripte; der Agent sortiert von hier
  Nachname, Vorname/              ← Ordner-ID steht in Mandant.OneDriveOrdnerId
    01 Verträge/
    02 Termine/                   ← JJJJ-MM-TT Art.docx, Transkripte, Protokolle
    03 Korrespondenz/
    04 Analysen und Angebote/
    05 Unterlagen Mandant/
```

### Offene Entscheidungen (Hugo)

1. ~~**Gesundheitsdaten in Transkripten/Dokumenten**~~ → **Entschieden (Hugo, 2026-11-12): vorerst ignorieren.** Datenschutz/AVV löst Hugo später mit einem Claude-Team-Account. Bis dahin plant das Konzept ohne Datenschutz-Einschränkungen (Regel „Gesundheitsdaten“ in `CLAUDE.md` ausgesetzt). Hintergrund bleibt gültig: Liest der Agent Transkripte/Policen, sieht Claude auch BU/PKV-Gesundheitsangaben (Art. 9 DSGVO); mit dem Max-Plan gibt es keinen AVV (O5).
2. **Mandant = Person oder Haushalt?** Vorschlag: Mandant = die Einheit mit **einem** OneDrive-Ordner (oft der Haushalt); einzelne Personen bei Bedarf später als eigene Tabelle.
3. ~~**Woher kommen Transkripte?**~~ → **Geklärt 2026-11-20: Teams-Besprechungstranskription** (Termine meist online über Teams), als Word-Export (.docx) mit Sprecher + Zeitstempel. Eine Analyse von ca. 80 min ≈ 12.000 Wörter. Spracherkennungsfehler bei Namen/Zahlen → Agent plausibilisiert und markiert Unsicheres.
4. **Was kann JDC exportieren?** Eine Bestandsliste (Excel/CSV) je Mandant oder gesamt wäre ideal: Dann kann der Agent `Vertrag` in einem Rutsch füllen.
5. ~~**Wo liegt der Volltext eines Transkripts?**~~ → **Entschieden (Hugo, 2026-11-12): A, Volltext bleibt in OneDrive, die DB verlinkt (`Termin.TranskriptLink`).** Zuerst war B2 gewählt; revidiert, weil Claude den Text für B2 komplett abschreiben müsste (je Gesprächsstunde ca. 13k Output-Tokens, Minuten Schreibzeit, Risiko nicht wortgetreuer Kopie). B2 wird erst wieder interessant, wenn ein automatischer Import **ohne Claude** existiert (z. B. kleine Azure Function: neue Datei im OneDrive → Text in Tabelle `Transkript`), etwa für SQL-Suche über alle Transkripte. Abwägung zur Nachvollziehbarkeit:

   | Variante | Volltext | Folge |
   |---|---|---|
   | **A. Nur OneDrive** | Datei; DB hat nur `Termin.TranskriptLink` + Zusammenfassung | keine doppelte Ablage; Volltext über den Microsoft-365-Connector bei Bedarf; Suche über alle Transkripte nur per Microsoft-Suche |
   | **B1. DB, Spalte `Termin.TranskriptText`** | in der Termin-Zeile | ⚠️ „letzte 5 Termine lesen“ lädt 5 × ca. 13k Tokens mit, wenn der Agent die Spalte nicht jedes Mal ausdrücklich weglässt → **nicht empfohlen** |
   | **B2. DB, eigene Tabelle `Transkript`** (1:1 zu `Termin`) | eigene Zeile, verknüpft über `TerminId` | Termine bleiben schlank, Volltext nur bei gezielter Abfrage; ein Connector; Suche über **alle** Transkripte per Filter („wer sprach über Pflege?“). Kosten 0 € (siehe unten) |

   Gewählt: **A**. Suche über alle Transkripte läuft damit über die Microsoft-Suche (Microsoft-365-Connector).

### Kosten: Transkripte in der DB (Schätzung 2026-11-12, Grundlage für die verworfene Variante B2)

| Größe | Wert |
|---|---|
| 1 h Gespräch | ca. 8.500 Wörter ≈ 57.000 Zeichen ≈ **110 KB** in `NVARCHAR` (UTF-16) ≈ **13k Tokens** |
| 100 Mandanten × 4 Termine/Jahr | ca. **43 MB/Jahr**, nach 10 Jahren ca. 0,4 GB |
| 100 Mandanten × 8 Termine/Jahr | ca. 87 MB/Jahr, nach 10 Jahren ca. 0,8 GB |
| Free Offer | **32 GB** Daten (geprüft: `maxSizeBytes` = 32 GB) + 32 GB Backup, 100.000 vCore-Sekunden/Monat |

→ Speicher kostet **0 €**, auch nach Jahren (unter 3 % des Freikontingents). Lesen/Schreiben von Text ist für die DB-Rechenzeit vernachlässigbar. Der echte „Preis“ sind Tokens im Kontext (siehe Schichten), nicht der Speicherort.

## Ausgangslage (2026-11-12)

- DB `hfcrm` auf `sql-hf-crm-106af6.database.windows.net` existiert, ist **leer** (Schema `dbo`).
- Die App-Identität `ca-hf-crm-dab` hat `db_datareader` + `db_datawriter` → darf **alle** künftigen Tabellen lesen/schreiben, aber **keine** anlegen/ändern. Neue Tabellen brauchen also keine zusätzlichen Rechte.
- Später kommt `hf-crm-copilot` (nur lesen, `db/setup/02_user_copilot.sql`, Phase 6).
- Der Connector `HF-CRM` in claude.ai läuft. Sobald Entities ausgerollt sind, kann Claude direkt damit arbeiten.

## Rahmenbedingungen (gelten weiter, aus `CLAUDE.md`)

- Portabel: nur Standardtypen, keine Trigger/Funktionen/Stored Procedures, Logik im Agenten (Fallback Supabase/Postgres muss möglich bleiben)
- ~~Keine Gesundheitsdaten (BU/PKV-Angaben) in Feldern, die an Claude gehen~~ → **vorerst ausgesetzt** (Hugo, 2026-11-12, AVV später mit Team-Account), siehe Entscheidung 1
- Originaldokumente inkl. Transkripte in OneDrive, DB hält Zusammenfassung + Link (Entscheidung 5 = A)
- Schemaänderungen durch Agenten nur als Vorschlag

## Hinweise für den Entwurf (DAB + Claude)

- **Jede Tabelle braucht einen Primärschlüssel**, sonst kann DAB sie nicht als Entity anbieten (Views brauchen `key-fields` in der Config).
- Primärschlüssel einfach halten (`INT IDENTITY` oder `UNIQUEIDENTIFIER DEFAULT NEWID()`), Fremdschlüssel als normale Spalten mit `FOREIGN KEY`.
- **Sprechende Spaltennamen** und optional Feldbeschreibungen in der DAB-Config: Claude sieht über `describe_entities` nur Namen und Beschreibungen.
- Zeitstempel als `DATETIME2`, Geldbeträge als `DECIMAL(12,2)`, Texte als `NVARCHAR(n)` (Umlaute). Kein `NVARCHAR(MAX)` für Felder, nach denen gefiltert wird.
- Löschen ist für Claude abgeschaltet. Falls „Archivieren“ nötig ist: Statusfeld (z. B. `Aktiv BIT`) statt Löschen.
- Sensible Daten so schneiden, dass sie in **eigenen Tabellen/Spalten** liegen, die in DAB nicht freigegeben werden. Das ist robuster als Feld-Ausschlüsse.

## Vorgehen (vom Entwurf bis live)

1. Hugo beschreibt fachlich, was das CRM abbilden soll (Objekte, Beziehungen, Felder, was an Claude/Copilot geht).
2. Agent legt den Vorschlag als `db/migrations/001_init.sql` an (Kopf `-- STATUS: VORSCHLAG` + `-- ZWECK:`) und dokumentiert ihn hier (Tabelle pro Entität: Felder, Typ, an Claude ja/nein).
3. Hugo gibt frei → Kopfzeile `-- STATUS: FREIGEGEBEN (Datum)`.
4. **SQL ausführen** (nur Hugo als Entra-Admin), einer der Wege aus `docs/BETRIEB.md` Abschnitt 3:
   - A. Azure-Portal → `hfcrm` → Abfrage-Editor (geht aus jeder Session, auch Cloud)
   - B. Lokale Session:

     ```bash
     ./infra/02b-firewall-myip.sh add
     ```

     ```bash
     ./db/apply.sh db/migrations/001_init.sql
     ```

     ```bash
     ./infra/02b-firewall-myip.sh remove
     ```
   - C. Azure Cloud Shell mit `sqlcmd`
5. DAB-Entities in `dab/dab-config.json` ergänzen, Platzhalter `Verbindungstest` entfernen (`docs/BETRIEB.md` Abschnitt 2).
6. Image bauen + ausrollen (`docs/BETRIEB.md` Abschnitt 4), über den Connector testen, LOG + STATUS.

## Migrationskonventionen

- Dateien `db/migrations/NNN_beschreibung.sql`, fortlaufend, nie nachträglich ändern; Korrekturen = neue Migration
- Jede Datei beginnt mit `-- STATUS:` und `-- ZWECK:`
- Idempotent wo möglich (`IF NOT EXISTS`)
- `db/apply.sh` verweigert Dateien, die noch `-- STATUS: VORSCHLAG` tragen

## Entitäten (Datenmodell v1, freigegeben 2026-11-25)

SQL: `db/migrations/001_init.sql`. Getestet am 2026-11-25 auf SQL Server 2022 (Testcontainer): läuft fehlerfrei, zweimal hintereinander ausführbar, Umlaute, Verknüpfungen und Prüfregeln funktionieren.

Allgemein: Schlüssel sind GUIDs (`…Id`). `ErstelltAm`/`GeaendertAm` in UTC, `GeaendertAm` setzt der Agent. Geld in EUR, Finanzstatus-Beträge pro Monat. **Auswahlwerte ohne Umlaute** (z. B. `uebergeben`), weil sie per Prüfregel fest vorgegeben sind. Zeitangaben im Format `JJJJ-MM-TTThh:mm:ss`.

| Tabelle | Zweck | Wichtige Felder | Auswahlwerte | An Claude | An Copilot |
|---|---|---|---|---|---|
| `Mandant` | wer, wo liegt was, Gedächtnis | `Anzeigename`, `Art`, `Status` + `StatusSeit`, `EMail`, `Geburtsjahr`, `Schwerpunkt`, `Risikoprofil` (+ Am, Quelle), `EmpfohlenVonMandantId` / `EmpfohlenVonText`, `Quelle`, `Erstkontakt` (Hint), `OneDriveOrdnerId`/`-Pfad`, `JdcKundennummer`, `VvoKundennummer`, **`Profil`** (Markdown), `ProfilStand`, `Terminrhythmus`, `ArtefaktUrl` | Art: Person, Haushalt, Firma · Status: Interessent → Analyse → Konzept → Fragerunde → Abschluss → Bestand, abgesprungen, inaktiv · Schwerpunkt: Versicherung, Investment, beides · Risikoprofil 1–10 · Rhythmus: Quartal, Halbjahr, Jahr | lesen, anlegen, ändern | später, lesen |
| `Termin` | jeder Kontakt mit Vor- und Nachbereitung | `MandantId`, `Beginn` (deutsche Ortszeit), `Art`, `Ort`, `Status`, `OutlookEventId`, `Vorbereitung`, `Zusammenfassung`, `Ergebnisse`, `TranskriptLink`, `WhiteboardLink` | Art: Telefonat, Analyse, Konzept, Fragerunde, Unterschrift, Update, Beratung · Ort: online, Buero, Telefon · Status: geplant, vorbereitet, durchgefuehrt, nachbereitet, abgesagt | lesen, anlegen, ändern | später, lesen |
| `Ziel` | drei Töpfe | `MandantId`, `Topf`, `Beschreibung`, `Betrag`, `Jahr` (Zieljahr, aus Alter über `Geburtsjahr`), `Status`, `Notiz` | Topf: kurz, mittel, lang · Status: offen, erreicht, verworfen | lesen, anlegen, ändern | später, lesen |
| `Finanzstatus` | Einkommen, Drittel-Regel, Sparraten, Rentenlücke je Stichtag | `Stichtag`, `Brutto`, `Steuer`, `AbgabenAV`/`KVPV`/`RV`, `NettoVon`/`Bis`, `Nebeneinkommen`, `Wohnkosten`, `Lebenshaltung`, `Verbindlichkeiten`, `Ruecklage`, `SparrateKurz`/`Mittel`/`Lang`, `RenteLautInfo`, `RenteninfoStand`, `Rentenbeginn` (Jahr), `BedarfImAlter`, `Rentenluecke`, `Annahmen` | – | lesen, anlegen, ändern | später, lesen |
| `Vertrag` | bestehende Verträge (eigene + fremde) **und** Vorschläge, Fristen, Konditionen | `MandantId`, `Bereich`, `Topf`, `Sparte`, `Gesellschaft`, `Tarif`, `Vertragsnummer`, `Beginn`, `Ablauf`, `KuendigungBis`, `Beitrag`, `Zahlweise`, `KonditionenKurz`, `Status`, `Betreuung`, `Hinweis`, `Quelle`, `QuelleLink`, `StandVom`, `ErsetztVertragId`, `Variante`, `TerminId`, `VergleichLink` | Bereich: Gesundheit, Basisrisiken, Einkommen, Wohnen, Kapital · Status: aktiv, pausiert, gekuendigt, Vorschlag, beantragt, abgelehnt · Betreuung: Hugo, fremd · Quelle: Analyse, Dokument, JDC, Vergleich · Variante: guenstig, Preis-Leistung, Top · Zahlweise: monatlich … einmalig | lesen, anlegen, ändern | später, lesen |
| `Aufgabe` | Fristen, Wiedervorlagen, To-dos, Unterlagen, Fragen, Kündigungen, Empfehlungen | `MandantId` (optional), `Titel`, `Beschreibung`, `FaelligAm`, `Art`, `Zustaendig`, `VertragId`, `TerminId`, `Status`, `ErledigtAm` | Art: Frist, Wiedervorlage, To-do, Unterlage, Frage, Kuendigung, Empfehlung · Zuständig: Hugo, Mandant, Agent · Status: offen, erledigt, verworfen | lesen, anlegen, ändern | später, lesen |
| `Formalie` | Checkliste vor Unterschriften | `MandantId`, `Art`, `VertragId` (optional), `Status`, `Datum`, `AblageLink` | Art: Erstinformation, Datenschutz, Maklervollmacht, Geeignetheit, Beratungsdokumentation, Aufzeichnung · Status: offen, uebergeben, unterschrieben | lesen, anlegen, ändern | nein |
| `Depotstand` | FNZ-Depot je Stichtag | `MandantId`, `Stichtag`, `Depotnummer`, `Gesamtwert`, `Einzahlungen`, `QuelleLink` | – | lesen, anlegen, ändern | später, lesen |
| `DepotPosition` | Positionen eines Depotstands | `DepotstandId`, `Bezeichnung`, `ISIN`, `Anteile`, `Wert`, `Anteil` (%) | – | lesen, anlegen, ändern | später, lesen |
| `Thema` | zentrales Themen-Radar | `Kategorie`, `Titel`, `Kurzfassung`, `GiltAb`, `Zeitraum`, `BetrifftWen`, `QuelleLink`, `Status` | Kategorie: Markt, Vorsorge, Versicherung, Steuer · Status: aktuell, archiv | lesen, anlegen, ändern | später, lesen |

Löschen ist für Claude überall aus (DAB `delete-record: false`). Statt Löschen: Status (z. B. `verworfen`, `archiv`, `inaktiv`).

**Entschieden (Hugo, 2026-11-25):** Mandant = die Einheit mit **einem** OneDrive-Ordner, meist der **Haushalt** (Entscheidung 2). Zweite Person eines Paares steht im Profil. Eine eigene Tabelle `Person` folgt erst, wenn nötig.

**Bewusst nicht in v1:** `Transkript` (nur mit Import ohne Claude), `ProfilVersion`, `Dokument`, Telegram-Verlauf (Phase 7). JDC-Exportformat (Entscheidung 4) betrifft nur den Import, nicht die Tabellen.

**Nach der Freigabe:** SQL ausführen (`docs/BETRIEB.md` Abschnitt 3, am einfachsten Weg A im Portal), dann DAB-Entities mit Feldbeschreibungen in `dab/dab-config.json`, Platzhalter `Verbindungstest` entfernen, Image bauen und ausrollen, über den Connector testen (Abschnitt 2, 4, 6).

# Bibel lesen, Sprachen lernen — Projektziele

Stand: 01.12.2026 (App-Version 1.11.16b)

## Vision

### Fernziel
Eine iOS-App (später auch Android), die Christen hilft, durch das Lesen der Bibel in Fremdsprachen ihre Sprachkenntnisse zu verbessern und ihren Glauben zu vertiefen. Die App richtet sich an die Christen der ganzen Welt.

### Wo wir stehen
- **Ursprüngliches Teilziel** (deutschsprachige Christen lernen Englisch mit der WEB-Bibel) ist erreicht — als Beta-PWA auf GitHub Pages.
- Daraus ist eine **mehrsprachige Lern-Bibel** geworden: jede Edition kann Haupt- (Lese- und Lernsprache) oder Hilfsbibel sein, Wortübersetzungen in mehreren Sprachen.
- **Nächster Meilenstein:** Veröffentlichung im iOS App Store (Checkliste in `projekt-arbeitspakete.md`).

## Zielgruppe
- Christen mit Grundkenntnissen in der Lesesprache (ab ca. A2)
- Wahlweise Urtext-Leser (Hebräisch/Griechisch)
- Alter und technisches Niveau breit gestreut — die App muss einfach und intuitiv sein

## Sprachen und Bibeln

| Bibel | Rolle | Wortübersetzungen | Training + Einstufungstest |
|---|---|---|---|
| Englisch — WEB | Haupt- und Hilfsbibel | de, es, fr, it | ja (5.615 Wörter) |
| Spanisch — Reina-Valera 1909 (modernisiert) | Haupt- und Hilfsbibel | en | ja (6.846 Wörter) |
| Deutsch — Luther 1912 (modernisiert) | Haupt- und Hilfsbibel | en, es, fr, it | ja (9.973 Wörter) |
| Französisch — Segond 1910 (modernisiert) | Haupt- und Hilfsbibel | NT: de, en, es, it | noch nicht |
| Italienisch — Riveduta 1927 (modernisiert) | Haupt- und Hilfsbibel | in Arbeit (Lukas, Johannes 1–10) | noch nicht |
| Urtext — AT hebräisch (WLC/TAHOT), NT griechisch (Nestle 1904) | Hauptbibel | en (mit Lemma, Strong, Morphologie) | noch nicht |

- Alle Texte gemeinfrei; modernisierte Fassungen sind als „Aktualisiert von KI" gekennzeichnet.
- Oberfläche in fünf Sprachen: Deutsch, Englisch, Spanisch, Französisch, Italienisch.

## Kernfunktionen

### Bibel lesen
- Komplette Bibel (66 Bücher), Wort-für-Wort-Annotationen mit kontextspezifischer Übersetzung
- Mehrwort-Ausdrücke und Satzklammern als Einheit (erst Phrase, dann Einzelwörter)
- Wörter über dem Lese-Level werden markiert und übersetzt; Lese-Level sublevel-genau (18 Stufen A1.1–C2.3)
- Hilfsbibel versweise oder dauerhaft einblendbar
- Farbmarkierungen nach Themen für Verse und Abschnitte; mehrere Themen als senkrecht geteilte Flächen nebeneinander (auf `dev`)
- Benannte Lesezeichen (z. B. „Hauskreis“) versgenau mit Verlauf aller Stationen und Daten; Lesezeichen-Menü auf der Startseite (auf `dev`, noch nicht deployt)
- Automatisches Lesezeichen pro Buch, Volltextsuche mit wählbarem Bereich (Kapitel/Buch/AT/NT/alles)
- Querverweise (TSK, Treasury of Scripture Knowledge, gemeinfrei) unter dem aufgeklappten Vers — bezogen auf den ganzen Vers, in allen Sprachen gleich, keine Stichwort-Verweise (auf `dev`, noch nicht deployt)

### Vorlesen (Text-to-Speech)
- Kapitel vorlesen mit Wort-für-Wort-Hervorhebung, liest über Kapitelgrenzen weiter, auch bei gesperrtem Bildschirm
- Geschwindigkeit 0.2×–1.0×, Audioleiste mit Pause und Vers vor/zurück
- Urtext: hebräisches AT in moderner hebräischer Aussprache, griechisches NT mit neugriechischer Stimme

### Schwierige Wörter (kapitel- und buchweise)
- Wörter anschauen (bekannt/unbekannt markieren), Wörter üben als Quiz oder Lückentext im Kontext — Umschalten mitten in der Einheit

### Vokabeltraining
- Eigener Wortpool je Hauptbibel, 18 Stufen, Lernfokus CEFR-Level oder Häufigkeit in der Bibel
- Spaced Repetition (Leitner-Treppe: 24 h / 2 / 7 / 60 Tage), adaptive Levelanpassung mit Rückfrage
- Verbindliche Mechanik: `dokumentation.md` → „Lernfortschritt" und „Vokabeltraining"; Konzept: `projekt-training-konzept.md`

### Einstufungstest
- Pro Sprache, beim ersten Start bzw. beim Wechsel der Hauptbibel; überspringbar, jederzeit wiederholbar

## Gestaltungsgrundsatz
- Alles, was Fragen wecken könnte, hat eine antippbare Hilfe — **ohne sichtbare Kennzeichnung** (keine Unterstreichung, kein ⓘ).

## Technische Grundsätze
- **Eine einzige HTML-Datei** (React via Babel, kein Build-Schritt); iOS-App via Capacitor
- **PWA** — installierbar, offline nutzbar
- **Bibeldaten getrennt von der App:** Texte, Annotationen und Trainingsdaten im Repo `free-bible-translations`; die App lädt gewählte Übersetzungen vollständig herunter (offline). Ziele: kleinere iOS-App, offline lesen, Daten getrennt pflegen
- **localStorage** für Einstellungen, Lesezeichen, Lernfortschritt
- **GitHub Pages** als Hosting

## Geplant
- Wortübersetzungen und Training für Französisch, Italienisch und den Urtext ausbauen
- Weitere Sprachpaare über die Annotations-Pipeline
- iOS App Store, danach Android (Play Store)

## Offene Fragen
- **Finanzierung:** Tip-Jar (StoreKit, geplant für den App Store); weitergehend im Gespräch: Bezahlung pro Generierung oder KI plus Korrekturen durch Nutzer
- **Community-Korrekturen:** Vertrauens- und Versionierungssystem
- **Architektur der Übersetzungen:** Trennung zwischen sprachunabhängiger und sprachabhängiger Ebene

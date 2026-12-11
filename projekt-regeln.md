# Projektregeln

## Deployment
- Entwickelt wird auf dem Branch `dev`; `dev` liegt auch auf GitHub (Arbeiten vom iPhone/Claude möglich). Jeder Push auf `dev` erscheint als Vorschau unter `…/bible-reader/dev/` (eigene Daten, rote „DEV-Vorschau“-Markierung, siehe `.github/dev-shim.html`)
- Deploy vom iPhone: GitHub → Actions → „Deploy (dev → main)“ → Run workflow (Changelog-Zeile eingeben) — macht dasselbe wie `deploy.sh`
- Deploy vom Mac: `./deploy.sh "Changelog-Zeile"` — bumpt `APP_VERSION`/`APP_DATE` (index.html) und Cache-Name (sw.js), schreibt den Changelog-Eintrag nach `projekt-log.md`, aktualisiert den Versionskopf in `dokumentation.md`, committet, merged `dev` → `main` und pusht (GitHub Pages)
- Die Changelog-Zeile ist Pflicht — sie wird Commit-Message und Log-Eintrag
- `APP_VERSION` trägt bis auf Weiteres den Suffix `b` (Beta)
- **Versionszählung** (`.github/next-version.sh`): letzte Stelle + Anzahl Commits seit dem letzten „Deploy …“-Commit (mind. 1). Die dev-Vorschau zeigt diese Nummer mit Suffix `a` (Alpha, z.B. `1.11.43a`, zählt mit jedem dev-Commit hoch); der Deploy übernimmt genau die zuletzt gezeigte Nummer mit `b`. Im Repo steht in `index.html` immer die letzte Release-Version — die `a`-Nummer setzt nur `pages.yml` beim Bauen der Vorschau ein
- **dev-Vorschau erkennbar:** `pages.yml` ersetzt unter `/dev/` die Icons durch `.github/dev-icon-*.png` (rotes DEV-Band), stellt Homescreen-Titel und Manifest-Namen ein „DEV“ voran und zeigt oben ein rotes Band „DEV · <Version>“ (`.github/dev-shim.html`). Neues DEV-Icon auf dem Homescreen erst nach erneutem „Zum Home-Bildschirm“
- Die letzte Stelle rollt bei 99 über (`1.11.99b` → `1.12.0b`), damit sie zweistellig bleibt und Versionen auch als Text richtig sortieren

## Daten-Quelle (Single Source of Truth)
- Die Web-App lädt zur Laufzeit aus dem Repo-**Root** (`data/`, `bibles/`, `index.html` …);
  GitHub Pages bedient root von `main`
- `www/` (Capacitor `webDir`) und `ios/` sind **reine Ableitungen** und werden NIE von Hand bearbeitet
  (beide sind gitignored)
- Vor jedem iOS-Build: `./sync_www.sh` ausführen — spiegelt root → `www/` und synct `www/` → `ios/`
  (`./sync_www.sh --no-cap` nur nach `www/`, ohne Capacitor-Sync)

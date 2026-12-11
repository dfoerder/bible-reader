#!/usr/bin/env bash
# Gibt die nächste Versionsnummer aus — gemeinsam für Deploy (Suffix b) und dev-Vorschau (Suffix a).
#   .github/next-version.sh b   → z.B. 1.11.21b   (deploy.sh, deploy.yml)
#   .github/next-version.sh a   → z.B. 1.11.21a   (pages.yml, Vorschau unter /dev/)
# Gezählt wird: letzte Stelle von APP_VERSION + Anzahl Commits seit dem letzten „Deploy …“-Commit
# (mindestens 1). So zählt dev mit jedem Commit hoch, und der Deploy übernimmt genau die Nummer,
# die zuletzt in der Vorschau stand — nur mit b statt a. Ab 99 rollt die Stelle über (1.11.99 → 1.12.0).
# Aufruf im Repo-Root eines Klons mit Historie (kein --depth 1).
set -e
SUFFIX="${1:-b}"
CUR=$(grep -o "APP_VERSION = '[^']*'" index.html | grep -o "'[^']*'" | tr -d "'")
BASE=$(echo "$CUR" | sed 's/[a-z]*$//')
MAJOR=$(echo "$BASE" | cut -d. -f1)
MID=$(echo "$BASE" | cut -d. -f2)
MINOR=$(echo "$BASE" | cut -d. -f3)
LAST=$(git log --grep='^Deploy ' -1 --format=%H 2>/dev/null || true)
if [ -n "$LAST" ]; then N=$(git rev-list --count "$LAST..HEAD"); else N=1; fi
[ "$N" -lt 1 ] && N=1
TOTAL=$((MINOR + N))
echo "${MAJOR}.$((MID + TOTAL / 100)).$((TOTAL % 100))${SUFFIX}"

#!/bin/bash
# Käyttö: ./julkaise.sh "commit-viesti"
# Jos viestiä ei anneta, käytetään oletusviestiä.

set -e  # lopeta, jos jokin komento epäonnistuu

VIESTI="${1:-päivitä sivu}"

# 1. Tarkista, että ollaan Git-varastossa
if [ ! -d .git ]; then
  echo "Virhe: tämä hakemisto ei ole Git-varasto."
  exit 1
fi

# 2. Näytä mitä on muuttunut
echo "=== Muutokset ennen committia ==="
git status --short

# 3. Valmistele kaikki muutokset
git add .

# 4. Tarkista, onko jotain committoitavaa
if git diff --cached --quiet; then
  echo "Ei muutoksia committoitavaksi."
  exit 0
fi

# 5. Commitoi
git commit -m "$VIESTI"

# 6. Työnnä GitHubiin
git push

echo "=== Valmis ==="

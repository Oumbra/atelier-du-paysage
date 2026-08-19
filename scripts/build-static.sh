#!/usr/bin/env bash
#
# Construit la version statique du site (dossier dist/), prête à être
# publiée sur GitHub Pages.
#
# Usage : ./scripts/build-static.sh
#
# Ce script est ce qu'utilise aussi le workflow GitHub Actions
# (.github/workflows/deploy.yml) pour construire le site à chaque push
# sur la branche main. Vous pouvez l'exécuter en local pour vérifier le
# résultat avant de pousser (par ex. avec `npm run preview` ensuite).

set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> Installation des dépendances"
if [ -f package-lock.json ]; then
  npm ci
else
  npm install
fi

echo "==> Vérification TypeScript + build Vite"
npm run build

echo
echo "==> Build terminé : dossier dist/ prêt à être publié"
du -sh dist 2>/dev/null || true
echo
echo "Pour prévisualiser localement : npm run preview"

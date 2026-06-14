#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

if [[ ! -d .git ]]; then
  git init -b main
fi

git add app-ads.txt index.html README.md .nojekyll
git diff --cached --quiet && echo "Nothing to commit." || git commit -m "Publish root app-ads.txt for AdMob"

REMOTE="https://github.com/devepictech-oss/devepictech-oss.github.io.git"
if ! git remote get-url origin &>/dev/null; then
  git remote add origin "$REMOTE"
fi

echo ""
echo "Next steps:"
echo "  1. Create public repo: https://github.com/organizations/devepictech-oss/repositories/new"
echo "     Name MUST be: devepictech-oss.github.io"
echo "  2. Run: git push -u origin main"
echo "  3. GitHub → repo Settings → Pages → Source: Deploy from branch → main → / (root)"
echo "  4. Verify: https://devepictech-oss.github.io/app-ads.txt"
echo "  5. AdMob → App settings → Check for updates"

#!/bin/bash
# Deploy: build → Cloudflare Pages (Ozvåag account, free tier). Any failure stops the ship.
set -e

# Pick the right Cloudflare account for this repo (two accounts, one machine).
# ~/.cloudflare/resolve.sh reads account_id from wrangler.* and exports the
# matching API token, so no `wrangler login` and no wrong-account deploy.
if [ -r "$HOME/.cloudflare/resolve.sh" ]; then
  # shellcheck source=/dev/null
  . "$HOME/.cloudflare/resolve.sh"
  cf_env "$(cd "$(dirname "$0")" && pwd)" && echo "==> Auth: ${CF_ACCOUNT_LABEL}"
fi
cd "$(dirname "$0")"
node scripts/build.mjs studies/iberia/study.json
npx --yes wrangler pages deploy web --project-name=layercake --commit-dirty=true

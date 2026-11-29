#!/usr/bin/env bash
# Run ONCE when Bugboo is ready to launch. Makes the repo public and turns on
# every protection that GitHub Free only allows on public repositories.
# Needs: gh signed in as an org owner with the admin:org scope.
set -euo pipefail
R="${1:-bugboofactory/bugboo}"
here="$(cd "$(dirname "$0")" && pwd)"

read -r -p "Make $R PUBLIC now? Type the repo name to confirm: " ok
[ "$ok" = "$R" ] || { echo "Cancelled."; exit 1; }

# A LICENSE must exist before going public.
gh api "repos/$R/contents/LICENSE" >/dev/null 2>&1 || { echo "Add a LICENSE first."; exit 1; }

gh repo edit "$R" --visibility public --accept-visibility-change-consequences

# Security features (free on public repos)
gh api -X PATCH "repos/$R" --input - <<'JSON'
{"security_and_analysis":{
  "secret_scanning":{"status":"enabled"},
  "secret_scanning_push_protection":{"status":"enabled"}}}
JSON
gh api -X PUT "repos/$R/private-vulnerability-reporting"

# Protect main: PR + 1 code-owner review, CI green, linear history,
# no force-push/deletion, conversations resolved, merge queue for heavy PR traffic.
gh api -X POST "repos/$R/rulesets" --input "$here/ruleset-main.json" --jq '"ruleset id \(.id)"'

# Outside contributors: first-time fork PRs need a maintainer's OK before Actions run.
gh api -X PUT "repos/$R/actions/permissions/fork-pr-contributor-approval" -f approval_policy=first_time_contributors || true

echo "Done. Next: enable Discussions if wanted, and require 2FA for the org in Settings > Authentication security."

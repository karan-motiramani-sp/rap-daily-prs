#!/usr/bin/env bash
# RAP (Refresh and Provisioning) Daily Open PRs
# Generates a markdown list of ALL open GitHub PRs that reference ISCRP (RAP team).
# Run daily (e.g. each morning) to review RAP PRs.
# Requires: gh CLI installed and authenticated (gh auth login)

set -e

OUTPUT_DIR="${1:-.}"
mkdir -p "$OUTPUT_DIR"
REPORT_FILE="${OUTPUT_DIR}/RAP-daily-open-PRs.md"
MAX_PR="${MAX_PR:-150}"
DATE=$(date +%Y-%m-%d)
TIME=$(date +%H:%M)

echo "Fetching open PRs mentioning ISCRP (RAP) — max ${MAX_PR}..." >&2

PRS_JSON=$(gh search prs "ISCRP is:open" --limit "$MAX_PR" --json number,title,url,repository,state,updatedAt 2>/dev/null) || {
  echo "Error: gh search failed. Ensure 'gh auth login' has been run." >&2
  exit 1
}

COUNT=$(echo "$PRS_JSON" | jq -r 'length')

{
  echo "# RAP Daily Open PRs"
  echo ""
  echo "**Generated:** ${DATE} ${TIME}  |  **Total:** ${COUNT} open PRs"
  echo ""
  echo "RAP = Refresh and Provisioning (Jira project: **ISCRP**)."
  echo ""
  echo "---"
  echo ""

  current_repo=""
  while IFS='|' read -r repo num title url updated; do
    if [[ -z "$repo" ]]; then continue; fi
    if [[ "$repo" != "$current_repo" ]]; then
      [[ -n "$current_repo" ]] && echo ""
      echo "### ${repo}"
      echo ""
      echo "| # | Title | Updated |"
      echo "|---|-------|--------|"
      current_repo="$repo"
    fi
    updated_short="${updated:0:10}"
    echo "| ${num} | [${title}](${url}) | ${updated_short} |"
  done < <(echo "$PRS_JSON" | jq -r 'sort_by(.repository.nameWithOwner, .number) | .[] | "\(.repository.nameWithOwner)|\(.number)|\(.title)|\(.url)|\(.updatedAt)"')
} > "$REPORT_FILE"

echo "Wrote ${COUNT} PRs to ${REPORT_FILE}" >&2
cat "$REPORT_FILE"

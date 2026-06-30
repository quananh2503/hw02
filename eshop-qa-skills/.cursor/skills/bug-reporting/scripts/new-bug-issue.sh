#!/usr/bin/env bash
# Create a GitHub Issue from a filled-in bug report markdown file.
# Requires: GitHub CLI (`gh`) installed and authenticated (`gh auth login`).
#
# Usage:
#   bash new-bug-issue.sh <module-slug> <path-to-bug-report.md> [path-to-screenshot.png]
#
# Example:
#   bash .cursor/skills/bug-reporting/scripts/new-bug-issue.sh \
#     shopping-cart ai-docs/bugs/cart-negative-qty.md test-results/cart-fail-1.png

set -euo pipefail

MODULE_SLUG="${1:-}"
REPORT_FILE="${2:-}"
SCREENSHOT="${3:-}"

if [[ -z "$MODULE_SLUG" || -z "$REPORT_FILE" ]]; then
  echo "Usage: new-bug-issue.sh <module-slug> <path-to-bug-report.md> [path-to-screenshot.png]" >&2
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) not found. Install it, then run 'gh auth login', or create the issue manually on GitHub Issues." >&2
  exit 1
fi

if [[ ! -f "$REPORT_FILE" ]]; then
  echo "Bug report file not found: $REPORT_FILE" >&2
  exit 1
fi

TITLE=$(grep -m1 -A1 '\*\*Title\*\*' "$REPORT_FILE" | tail -n1 | sed 's/^| *//; s/ *|$//')
if [[ -z "$TITLE" || "$TITLE" == "|" ]]; then
  TITLE="[$MODULE_SLUG] Untitled bug — update Title in $REPORT_FILE"
fi

BODY="$REPORT_FILE"
if [[ -n "$SCREENSHOT" && -f "$SCREENSHOT" ]]; then
  echo -e "\n## Screenshot\n" >> "$REPORT_FILE"
  echo "(attach $SCREENSHOT manually in the GitHub web UI if gh does not upload it inline)" >> "$REPORT_FILE"
fi

gh issue create \
  --title "$TITLE" \
  --body-file "$BODY" \
  --label "bug,$MODULE_SLUG"

echo "Issue created. Copy the returned #NN into the bug report's 'GitHub Issue #' field, the Traceability Matrix, and the Test Run Log."

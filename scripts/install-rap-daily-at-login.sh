#!/usr/bin/env bash
# Install Launch Agent so RAP daily PRs script runs when you log in (macOS).
# Run once from this project root: ./scripts/install-rap-daily-at-login.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
LAUNCH_AGENTS_DIR="$HOME/Library/LaunchAgents"
PLIST_NAME="com.sailpoint.rap-daily-prs.plist"
SOURCE_PLIST="$SCRIPT_DIR/launch-agent-rap-daily-prs.plist"
DEST_PLIST="$LAUNCH_AGENTS_DIR/$PLIST_NAME"

echo "Project: $PROJECT_ROOT"
echo ""

# Replace placeholder with actual project path (use | as sed delimiter to avoid escaping /)
INSTALLED_PLIST=$(sed "s|PROJECT_PLACEHOLDER|$PROJECT_ROOT|g" "$SOURCE_PLIST")

mkdir -p "$LAUNCH_AGENTS_DIR"
echo "$INSTALLED_PLIST" > "$DEST_PLIST"
echo "Wrote $DEST_PLIST"

# Unload if already loaded (idempotent)
launchctl unload "$DEST_PLIST" 2>/dev/null || true
# Load so it runs at next login (and optionally now with RunAtLoad)
launchctl load "$DEST_PLIST"
echo "Launch Agent loaded. The RAP daily PRs script will run when you log in."
echo "Report will be written to: $PROJECT_ROOT/RAP-daily-open-PRs.md"
echo ""
echo "To run it now: $PROJECT_ROOT/scripts/rap-daily-prs.sh"
echo "To stop running at login: launchctl unload $DEST_PLIST"

#!/usr/bin/env bash
# Run inside a project repo: adds the labels, an issue template and a ROADMAP.md (if missing).
# Usage: setup-project.sh [owner/repo]   (defaults to the repo you're in)
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
repo="${1:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}"

label() { gh label create "$1" --color "$2" --description "$3" --repo "$repo" --force >/dev/null; }
label in-progress 1f6feb "Being worked on now"
label needs-you   d4126f "Waiting on a decision or answer from me"
label blocked     b60205 "Can't move until something else happens"
label feature     0e8a16 "New behaviour"
label bug         d73a4a "Something broken"
label chore       c5def5 "Maintenance, cleanup, tooling"
label idea        fbca04 "Not planned yet"

root="$(git rev-parse --show-toplevel)"
mkdir -p "$root/.github/ISSUE_TEMPLATE"
[ -f "$root/.github/ISSUE_TEMPLATE/item.md" ] || cp "$here/templates/.github/ISSUE_TEMPLATE/item.md" "$root/.github/ISSUE_TEMPLATE/"
[ -f "$root/ROADMAP.md" ] || cp "$here/templates/ROADMAP.md" "$root/ROADMAP.md"
grep -qx '.team/' "$root/.git/info/exclude" 2>/dev/null || echo '.team/' >> "$root/.git/info/exclude"
echo "Set up $repo: labels, .github/ISSUE_TEMPLATE/item.md, ROADMAP.md. Commit the new files when ready."

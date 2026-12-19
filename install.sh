#!/usr/bin/env bash
# Installs the team into ~/.claude so it applies to every project.
# Safe to re-run: replaces only the blocks and files it owns.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$dest/agents" "$dest/skills"

rm -f "$dest/agents/tester.md" "$dest/agents/spike.md"  # merged into builder
cp "$here"/agents/*.md "$dest/agents/"
rm -rf "$dest/skills/log-learning" && cp -R "$here/skills/log-learning" "$dest/skills/"
rm -rf "$dest/team" && mkdir -p "$dest/team" && cp -R "$here/scripts" "$here/templates" "$dest/team/"

md="$dest/CLAUDE.md"; touch "$md"
put_block() {  # $1 = file holding a marked block, $2 = marker name
  local start="<!-- claude-team:$2:start -->" end="<!-- claude-team:$2:end -->"
  awk -v s="$start" -v e="$end" '$0==s{skip=1;next} $0==e{skip=0;next} !skip' "$md" > "$md.tmp"
  { cat "$md.tmp"; [ -s "$md.tmp" ] && echo; cat "$1"; } > "$md"; rm "$md.tmp"
}
put_block "$here/lead.md" lead
if [ "${1:-}" != "--no-nicknames" ] && [ -f "$here/personal/nicknames.md" ]; then
  put_block "$here/personal/nicknames.md" nicknames
fi
echo "Installed into $dest: agents (scout builder reviewer), skill log-learning, project setup script in team/, CLAUDE.md blocks."

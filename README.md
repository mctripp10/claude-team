# claude-team

A small Claude Code team for solo development, plus a learning loop.

- `agents/`: scout, builder, reviewer, tester, spike (subagents)
- `skills/log-learning/`: writes concepts and hand-code problems to the Learning Log app
- `lead.md`: instructions for the main session (delegation rules, learning rules)
- `personal/nicknames.md`: optional personal names for the agents, used only in replies
- `learning-log/index.html`: source of the Learning Log app

## Install (on your machine)
```bash
./install.sh            # with nicknames
./install.sh --no-nicknames
```
It copies the agents and skill into `~/.claude/` and adds two marked blocks to `~/.claude/CLAUDE.md`. Re-running updates them in place.

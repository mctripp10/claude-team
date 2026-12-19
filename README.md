# claude-team

A small Claude Code team for solo development, plus a learning loop.

- `agents/`: scout, builder, reviewer (subagents)
- `skills/log-learning/`: writes concepts and hand-code problems to the Learning Log app
- `lead.md`: instructions for the main session (delegation rules, learning rules)
- `personal/nicknames.md`: optional personal names for the agents, used only in replies
- `learning-log/index.html`: source of the Learning Log app
- `scripts/setup-project.sh` + `templates/`: set up a project repo for tracking (labels, issue template, ROADMAP.md)

## Cloud sessions
The Default cloud environment has a setup script that runs `install.sh` at the start of every new cloud session: from an attached claude-team checkout if there is one, otherwise from this (public) repo. Nothing to attach. Changes reach cloud sessions once they're pushed here.

## Windows
PowerShell can't run `install.sh`; use Git Bash: `& "C:\Program Files\Git\bin\bash.exe" ./install.sh`

## Tracking work
- `ROADMAP.md` in each project is your plan: goal, milestones in plain language, decisions. You own it.
- GitHub issues and milestones are the work. The lead drafts issues from the roadmap (you approve), labels `in-progress`, ticks the Plan checklist, comments only at milestones, adds `needs-you` when it needs a decision, and closes issues through pull requests.
- Ideas with no repo yet: issues labelled `idea` in this repo.
- New project: run `~/.claude/team/scripts/setup-project.sh` inside it (after `./install.sh`).
- Optional overview across repos: a GitHub Project board (`gh auth refresh -s project` once, then create it on github.com and add your repos' issues).

## Install (on your machine)
```bash
./install.sh            # with nicknames
./install.sh --no-nicknames
```
It copies the agents and skill into `~/.claude/` and adds two marked blocks to `~/.claude/CLAUDE.md`. Re-running updates them in place.

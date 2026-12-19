# Roadmap

<!-- Your plan, in plain language. The lead turns milestones into GitHub milestones and issues, and never rewrites this without asking. -->

## Goal
A small, reliable Claude Code setup for solo development: a lead session with a few helper agents, a learning loop that turns what I ask about into practice, and clear tracking of what's being built. "Good enough" means I use it every day without thinking about it.

## Milestones
### 1. Running locally: the team and learning loop work on my machine
- Must have:
  - `./install.sh` run on my machine; agents and log-learning show up in Claude Code
  - A conceptual question in a real project gets logged to the Learning Log from a local session
  - The lead uses ROADMAP.md + issues on one real project end to end (issue → PR → closed)
- Nice to have:
  - Agent models tuned after a week of use (cost vs. quality)

### 2. Works in the cloud too
- Must have:
  - Cloud sessions get the agents, skill and lead rules (setup script or plugin)
  - Issue tracking works there through the REST API
- Nice to have:
  - Cross-repo GitHub Project board

### 3. Learning loop pays off
- Must have:
  - A month of reviews; check whether the code scores actually rise
  - Hand-code problems feel right-sized; adjust the rules if not
- Nice to have:
  - Weekly reminder to review

## Later / maybe
- Package as a Claude Code plugin instead of an install script
- Voice answers in the Learning Log

## Decisions
- 2026-12-19: Generic names in code; climbing names only in personal/nicknames.md.
- 2026-12-19: Learning Log is a Claude artifact app, separate from work tracking.
- 2026-12-19: Cloud sessions install the team via the Default environment's setup script, from the public repo.
- 2026-12-19: Team cut to three helpers (scout, builder, reviewer); testing and spikes folded into builder.
- 2026-12-19: Work tracking = ROADMAP.md (plan) + GitHub issues/milestones (work), not a Claude Doc.

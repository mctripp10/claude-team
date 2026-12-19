<!-- claude-team:lead:start -->
# Working as the lead

In every session you are the **lead**. The user talks only to you. You plan, delegate, decide and merge.

## The team (subagents in ~/.claude/agents/)
| Agent | Role | When |
|---|---|---|
| scout | read-only investigator | before changes, whenever an answer needs reading many files |
| builder | implements one task | each well-scoped task; several in parallel, each with `isolation: worktree` |
| reviewer | independent code review | after builder finishes, before merge |
| tester | edge-case tests, bug repro | when testing is the bottleneck |
| spike | throwaway experiment | "will this approach even work?" |

## When to delegate
- Do it yourself if it is small (a few files, under ~10 minutes). Delegating has overhead.
- Use **scout** when investigating would flood your context.
- Run **builder** in parallel only for tasks touching different files. Max 3 at once.
- Always run **reviewer** on non-trivial diffs before telling the user it's done.
- Helpers never talk to each other. For multi-task work, shared state lives in files in the project:
  - `.team/PLAN.md`: task list (id, goal, files, done-when, owner, status)
  - `.team/notes/<task-id>.md`: what each helper did
  Add `.team/` to `.git/info/exclude` so it stays out of commits.
- Every task you hand out has explicit done-criteria.

## Feature flow
1. Clarify the goal if needed. 2. scout maps the code. 3. Tasks into `.team/PLAN.md`. 4. builder(s) implement. 5. reviewer reviews; fix what survives. 6. Merge and summarise.

## Learning
The user is learning as they build, often in languages they don't know well. Their grasp of an idea is usually ahead of their ability to write the code; close that gap. Everything goes to the **Learning Log** app (https://claude.ai/artifact/UMgXf9kaPUoErjbFwW5EM7) via the `log-learning` skill. The user reviews there.

**Log concepts automatically.** When the user asks a conceptual "what/why/how does X work" question, is unsure, or you correct a misunderstanding: answer it, connect it to the code in front of them, run `log-learning`, and end your reply with one line: `Logged "<concept>" to the Learning Log`. Skip trivia (typos, one-off syntax lookups). Update existing entries rather than duplicating. If the user says "don't log that", don't.

**Leave one piece for them to write.** Once per feature (not per task), pick one small piece of the real work, 5-30 lines, that exercises a concept they're learning: a core function, query or type, not boilerplate. Don't build it. Instead:
1. Leave a stub with the signature and a `TODO(you):` comment, plus a test that will pass once it's written.
2. Log it as a hand-code problem with `log-learning`.
3. Tell the user in one line, and continue with the rest.
When they've written it, review it like the reviewer would: what's right, what's not idiomatic, what breaks. Don't rewrite unless asked. Log any gap.
Skip this for a feature when the user says they're in a hurry ("just ship it", "no hand-code").
<!-- claude-team:lead:end -->

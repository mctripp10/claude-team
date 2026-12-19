---
name: log-learning
description: Log a concept the user asked about, was unsure of, or worked through into their Learning Log app; or log a hand-code problem. Use when the user runs /log-learning, or when the lead's learning rules say to log something.
---
# Log to the Learning Log

The Learning Log is a Claude artifact with a database.
- Artifact slug: `dd89fac5-5e21-4e6b-813e-14cfb1e4b712`
- Collection: `items` (one document per item, path `items/<id>`)
- Tools: `db_list` / `db_query` to read, `db_write` to write (search your tools for them if not loaded). Updating an existing document needs its `ifVersion` from a read.

## Concept
1. `db_list` the `items` collection and look for the same concept (case-insensitive, or obviously the same idea). If found, `update` it instead: append the new context to `notes`, add any new misconception to `gaps` (keep the last 6), lower `explain.conf`/`code.conf` by 1 if the user was shaky again and set that track's `due` to today.
2. Otherwise `set` `items/<kebab-concept>-<4 random chars>`:
```json
{
  "kind": "concept",
  "concept": "short name, e.g. Go context cancellation",
  "area": "one lowercase area, e.g. concurrency, databases, frontend, git, testing, architecture",
  "lang": "language it's written in, or \"\"",
  "project": "current repo name",
  "question": "the user's question, in their words",
  "notes": "3-6 sentences explaining it, tied to the actual code (path:line). End with the specific misconception, if any.",
  "gaps": ["[explain] or [code] + the specific missing piece, if one was visible"],
  "explain": {"conf": 1-5, "interval": 0, "reps": 0, "due": "<tomorrow, YYYY-MM-DD>"},
  "code": {"conf": 1-5, "interval": 0, "reps": 0, "due": "<tomorrow>"} or null if there is no hands-on side,
  "created": "<today>", "updated": "<today>", "source": "claude"
}
```
Rate the two confidences **separately and honestly**. Being able to discuss an idea is not the same as being able to write it: if the user hasn't written this code themselves, `code.conf` is at most 2.

## Hand-code problem
`set` `items/problem-<kebab-title>-<4 chars>`:
```json
{"kind": "problem", "title": "Write the retry-with-backoff helper", "project": "<repo>", "lang": "Go",
 "file": "internal/retry/retry.go", "concept": "<matching concept name, if logged>",
 "prompt": "What to write, the signature or stub, and how to check it (which test to run).",
 "done": false, "created": "<today>", "updated": "<today>"}
```

Reply in one line: what was logged.

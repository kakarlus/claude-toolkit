---
name: nts
description: Note This/That Shit. Appends a dated row to a markdown notes table, one file per container (TODO, IDEAS, ...). Notes are global in ~/notes by default, or the current repo's ./notes with `repo`. With no text it notes what was noteworthy in the recent conversation. Invoke with /nts [CONTAINER] [repo] [what to note].
user-invocable: true
---

# /nts — Note This/That Shit

Capture something worth keeping as a row in a notes table. Invoking `/nts` is the authorization to
write: add the row and report it, without asking for approval first.

## Arguments

`/nts [CONTAINER] [repo] [what to note]`

- **CONTAINER** — the first word, when it is in capitals (`TODO`, `IDEAS`) or is the only word
  besides `repo` (`/nts todo`). It names the file: `TODO` → `TODO.md`. Default: `NOTES`.
- **repo** — the word `repo` right after the container (or alone) sends the note to the current
  repo's `notes/` folder instead of the global `~/notes/`.
- **what to note** — everything left. It steers or states the note. When empty, pick the note from
  the recent conversation.

`/nts check staging routing` has no container, so it lands in `NOTES.md` with that text as the steer.

## What to note

The **recent conversation**: the topic in play since the last `/nts`, or the current thread of the
session. Its conclusion, a decision, a feasibility answer, a finding, something to come back to.

The container shapes the row. The same conversation gives a different note per container:

- `TODO` — an action still owed, phrased as the action. One row per task.
- `IDEAS` — the idea and why it is worth doing.
- anything else — the takeaway of what was discussed.

One row per distinct topic; usually that is one row. When the recent conversation holds nothing
that fits the container, say so and write nothing.

Each row has two parts:

- **Note** — one line, under ~100 characters, that states the takeaway itself and reads on its own
  in a long table months later. "cms-staging can be pinned to host C; routing only, data stays prod"
  rather than "Discussed staging".
- **Details** — a few sentences a reader with no access to this conversation can act on: what was
  asked, what was concluded and how certain it is, the names that matter (repo, ticket key, host,
  file path, worker), and what is still open. For a credential, name where it lives, never its value.

## Writing the row

Pipe the note to `add-note.sh`, which sits next to this file. Use this skill's base directory
(shown when the skill loads) as `SKILL_DIR`, so it works whether the skill is installed under
`~/.claude/skills/nts` or by a plugin. On Windows run it through Git Bash, the same shell the Bash
tool uses. The script stamps today's date, creates the file with its header when missing, escapes
table characters, and appends:

```bash
SKILL_DIR="<this skill's base directory>"
bash "$SKILL_DIR/add-note.sh" TODO <<'NTS'
One-line note
Details, as one or more lines.
NTS
```

- First line of the block is the Note; the remaining lines are the Details.
- Add `--repo` after the container for a repo note. From a linked worktree it writes to the main
  checkout's `notes/`, because the worktree is deleted with its branch.
- Several rows in one call: separate the blocks with a line holding only `---`.

Repo notes stay as working-tree files: leave committing them to the user.

## Reply

The file path, then each Note line that was added. Nothing else.

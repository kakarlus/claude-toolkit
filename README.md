# claude-toolkit

Personal Claude Code skills and a mod, as one plugin marketplace.

## Install

```
/plugin marketplace add kakarlus/claude-toolkit
/plugin install skills@carlos-toolkit
/plugin install zoo@carlos-toolkit
```

## What's inside

| Plugin | Command | What it does |
| --- | --- | --- |
| skills | `/ats` | Publishes a visual artifact page (charts, UI before/after, explainer) from the recent conversation |
| skills | `/imstupid [age]` | Re-explains the last technical explanation at a chosen age |
| skills | `/nts [CONTAINER] [repo]` | Appends a dated row to a markdown notes table |
| skills | `/ss [n] [question]` | Reads the newest screenshot(s) |
| zoo | `/zoo [animal] [height]` | Prints a screen-tall ASCII animal, no model turn |

## Known limits

- `/nts` calls `~/.claude/skills/nts/add-note.sh`. Installed as a plugin, the script lives in the plugin cache instead, so copy `plugins/skills/skills/nts` to `~/.claude/skills/nts` for it to work.
- `/ss` is written for macOS (`~/Desktop`, `stat -f`).
- `/ats` expects the Artifact tool and a chrome-devtools MCP.

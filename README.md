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

## Platforms

Works on Windows, macOS and Linux.

- `/ss` has a staging snippet per OS (PowerShell on Windows, bash on macOS and Linux) and finds screenshots in the OS default folders, including OneDrive-redirected Pictures.
- `/nts` runs `add-note.sh` from the skill's own folder, so it works from a plugin install. On Windows it needs Git Bash, which Claude Code already uses.
- `/ats` expects the Artifact tool and a chrome-devtools MCP.
- `/zoo` reads the terminal height from WezTerm, else `$LINES`, else 60. Pass a height to override: `/zoo giraffe 40`.

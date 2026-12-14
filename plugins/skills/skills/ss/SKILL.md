---
name: ss
description: Look at the newest screenshot(s) without dragging them into the window. /ss reads the latest one, /ss 3 the latest three, and any text after the number is the question to answer about them. Invoke with /ss [n] [question].
user-invocable: true
disable-model-invocation: true
---

# /ss — read the latest screenshots

The user has just taken one or more screenshots and wants you looking at them without dragging
files in. Stage the newest ones under safe names, read them, say which files you read, and answer
the question if there is one.

## Step 0 — Parse the argument

- No argument → `n = 1`.
- A leading integer → `n`. Cap at 10; if asked for more, read 10 and say so.
- Any remaining text → the question to answer about the screenshots. With no question, describe
  what each one shows in two or three lines and keep them as context for whatever comes next.

## Step 1 — Stage them

macOS writes screenshots to the folder in `defaults read com.apple.screencapture location`; on
this machine that key is unset, so they land on `~/Desktop` as PNG. Their names contain a
**narrow no-break space (U+202F)** before `am`/`pm` — `Screenshot 2026-09-28 at 3.27.28 pm.png` —
so a path retyped with an ordinary space does not exist as far as Read is concerned. Copy the
newest `n` to `/tmp/ss/` under timestamped names and read the copies. Replace `N` with `n`:

```bash
DIR=$(defaults read com.apple.screencapture location 2>/dev/null || echo ~/Desktop); DIR=${DIR/#\~/$HOME}
rm -rf /tmp/ss; mkdir -p /tmp/ss
find "$DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) -print0 \
  | xargs -0 stat -f '%m|%N' | sort -rn | head -n N \
  | while IFS='|' read -r m p; do
      ext=$(printf '%s' "${p##*.}" | tr 'A-Z' 'a-z')
      dest="/tmp/ss/ss-$(date -r "$m" '+%Y%m%d-%H%M%S').$ext"
      cp "$p" "$dest"
      echo "$(date -r "$m" '+%a %d %b %H:%M:%S')|$(basename "$p")|$dest"
    done
```

One line per file: time taken, original name, staged path. Newest first.

If the newest file is more than an hour old, say its age up front. The user almost always means
one they just took, and a stale pick answers the wrong question.

## Step 2 — Read them

Read each staged path with the Read tool, oldest first, so the set reads in the order it was
taken. Read renders PNG and JPG. Anything else (HEIC, PDF, video) is named in the report as
skipped.

## Step 3 — Report

Open with one line per file — time taken and original filename — so the user can confirm the
right ones were picked. Then the answer to the question, or the short description per
screenshot. Terse.

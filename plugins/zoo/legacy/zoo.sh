#!/bin/bash
# Prints one ASCII zoo animal as tall as the terminal pane, to push chat history off screen.
# Usage: zoo.sh [animal] [height]   env: ZOO_LINES (height override), ZOO_PAD (blank lines on top, default 6)
# Each animal is a fixed head, a middle segment repeated to fill the height, and fixed feet.
set -u
ANIMALS=(giraffe elephant lion tiger zebra monkey penguin flamingo hippo rhino kangaroo panda koala crocodile camel gorilla meerkat polar-bear)
CHROME=8   # rows Claude Code uses below the output: input box, status line, footer, block fences

screen_rows() {
  local r
  if [ -n "${WEZTERM_PANE:-}" ] && command -v wezterm >/dev/null 2>&1; then
    r=$(wezterm cli list --format json 2>/dev/null | jq -r --argjson p "$WEZTERM_PANE" '.[] | select(.pane_id == $p) | .size.rows' 2>/dev/null)
    case "$r" in ''|*[!0-9]*) ;; *) echo "$r"; return ;; esac
  fi
  r=$(stty size < /dev/tty 2>/dev/null | awk '{print $1}')
  case "$r" in ''|*[!0-9]*) ;; *) echo "$r"; return ;; esac
  echo "${LINES:-60}"
}

render() {
  local target=$1 pad=$2 head_n feet_n seg_n avail n i
  head_n=$(printf '%s' "$HEAD" | wc -l | tr -d ' ')
  feet_n=$(printf '%s' "$FEET" | wc -l | tr -d ' ')
  seg_n=${#SEG[@]}
  avail=$(( target - head_n - feet_n ))
  n=$(( (avail + seg_n - 1) / seg_n )); [ "$n" -lt 1 ] && n=1
  for ((i=0; i<pad; i++)); do echo; done
  printf '%s' "$HEAD"
  for ((i=0; i<n; i++)); do printf '%s\n' "${SEG[@]}"; done
  printf '%s' "$FEET"
}

giraffe() {
IFS= read -r -d '' HEAD <<'EOF' || true
           ,    ,
          (.)  (.)
           \    /
        .---'--'---.
       /  (o)  (o)  \
      |      __      |
       \    (__)    /
        `-.______.-'
           |    |
EOF
SEG=('           | o  |' '           |  o |' '           |o   |' '           |  o |')
IFS= read -r -d '' FEET <<'EOF' || true
      _____|    |_____
     /  o    o    o   \
    |   o   o   o   o  |
    |  o   o   o   o   |
     \________________/
      ||   ||   ||  ||
      ||   ||   ||  ||
      ||   ||   ||  ||
      []   []   []  []
EOF
}

elephant() {
IFS= read -r -d '' HEAD <<'EOF' || true
          .-""""""""""-.
      .--'    _    _    `--.
     /  /    (o)  (o)    \  \
    |  |       ____       |  |
     \  \     /    \     /  /
      `--'   |      |   `--'
             |      |
EOF
SEG=('             |  ..  |' '             |      |' '             ( .--. )' '             |      |')
IFS= read -r -d '' FEET <<'EOF' || true
             |      |
              \____/
         ________________
        /                \
       |                  |
       |__________________|
        ||   ||    ||  ||
        ||   ||    ||  ||
        ()   ()    ()  ()
EOF
}

lion() {
IFS= read -r -d '' HEAD <<'EOF' || true
       ,  ,  ,  ,  ,  ,
     (  \/ \/ \/ \/ \/  )
    (   .-"""""""""-.   )
    (  /  (o)   (o)  \  )
    ( |      _|_      | )
    (  \    \___/    /  )
     (  `-._______.-'  )
      `-.,___________,.-'
          |         |
EOF
SEG=('          | /\/\/\/ |' '          | \/\/\/\ |' '          |         |')
IFS= read -r -d '' FEET <<'EOF' || true
        __|         |__
       /               \
      |                 |
      |_________________|
       ||   ||    ||  ||
       ||   ||    ||  ||
       ()   ()    ()  ()
EOF
}

tiger() {
IFS= read -r -d '' HEAD <<'EOF' || true
        /\            /\
       /  \__________/  \
      | (o)          (o) |
      |        __        |
      |  \    (__)    /  |
       \  \__/    \__/  /
        `-.__________.-'
           |        |
EOF
SEG=('           |////////|' '           |        |' '           |\\\\\\\\|' '           |        |')
IFS= read -r -d '' FEET <<'EOF' || true
         __|        |__
        /   ////////   \
       |   \\\\\\\\\\   |
       |________________|
        ||   ||   ||  ||
        ||   ||   ||  ||
        ()   ()   ()  ()
EOF
}

zebra() {
IFS= read -r -d '' HEAD <<'EOF' || true
         |\         /|
         | \_______/ |
        /  (o)   (o)  \
       |       ___     |
       |      (___)    |
        \_____________/
           |#####|
EOF
SEG=('           |     |' '           |#####|')
IFS= read -r -d '' FEET <<'EOF' || true
     ______|     |______
    /  ###   ###   ###  \
   |   ###   ###   ###   |
    \___________________/
      ||   ||    ||   ||
      ||   ||    ||   ||
      []   []    []   []
EOF
}

monkey() {
IFS= read -r -d '' HEAD <<'EOF' || true
           .-"""-.
          /       \
         | (o) (o) |
         |    __   |
          \  (__)  /
           `-----'
        .--|     |--.
       /   |     |   \
      (    |_____|    )
       \__/  | |  \__/
          ___| |___
         (___   ___)
             ) (
EOF
SEG=('             ( )' '             ) (')
IFS= read -r -d '' FEET <<'EOF' || true
             ( )
              )
             /
            (_
EOF
}

penguin() {
IFS= read -r -d '' HEAD <<'EOF' || true
           .-""-.
          /  __  \
         | (o)(o) |
         |   \/   |
          \  __  /
          /|    |\
         / |    | \
        |  |    |  |
EOF
SEG=('        |  | .. |  |' '        |  |    |  |')
IFS= read -r -d '' FEET <<'EOF' || true
        \  |    |  /
         \_|____|_/
           |    |
         _/ \  / \_
        /____\/____\
EOF
}

flamingo() {
IFS= read -r -d '' HEAD <<'EOF' || true
           .--.
          (  o )
           \  (_
            \__ )
             |
             |
         ____|____
        /         \
       (  ~~~~~~~  )
        \_________/
           | |
EOF
SEG=('           | |' '           | |')
IFS= read -r -d '' FEET <<'EOF' || true
           | |
          _| |_
         /  |  \
        /___|___\
EOF
}

hippo() {
IFS= read -r -d '' HEAD <<'EOF' || true
       ____               ____
      (    )             (    )
     .-`--'---------------`--'-.
    |   (o)               (o)   |
    |        ___________        |
    |       ( O       O )       |
    |        \_________/        |
     `-.___________________.-'
       |                   |
EOF
SEG=('       |  ~~~         ~~~  |' '       |                   |')
IFS= read -r -d '' FEET <<'EOF' || true
       |___________________|
        ||    ||     ||  ||
        ||    ||     ||  ||
        []    []     []  []
EOF
}

rhino() {
IFS= read -r -d '' HEAD <<'EOF' || true
              /\
             /  \
             |  |
EOF
SEG=('             |  |' '             |/\|')
IFS= read -r -d '' FEET <<'EOF' || true
           __|  |__
          /        \
         |  (o)  __ |
         |      (  )|
          \______\/_/
        ______|  |______
       /                \
      |                  |
      |__________________|
       ||    ||    ||  ||
       ||    ||    ||  ||
       []    []    []  []
EOF
}

kangaroo() {
IFS= read -r -d '' HEAD <<'EOF' || true
          /\      /\
         /  \____/  \
        |  (o)  (o)  |
        |      _     |
         \    (_)    /
          `-.____.-'
         __|      |__
        /  |      |  \
       (   |      |   )
        \__|      |__/
EOF
SEG=('           |  ()  |' '           |      |')
IFS= read -r -d '' FEET <<'EOF' || true
           |      |
          /        \
         /    ||    \
        /     ||     \
       /______||______\
EOF
}

panda() {
IFS= read -r -d '' HEAD <<'EOF' || true
        (###)        (###)
         .-""""""""""-.
        / (###)  (###) \
       |    (o)  (o)    |
       |       __       |
       |      (__)      |
        \______________/
         |############|
         |############|
EOF
SEG=('         |            |' '         |     ..     |' '         |            |')
IFS= read -r -d '' FEET <<'EOF' || true
         |############|
         |############|
        (####)    (####)
        (####)    (####)
EOF
}

koala() {
IFS= read -r -d '' HEAD <<'EOF' || true
      (@@)          (@@)
       \  .-""""""-.  /
        \/  (o)(o)  \/
        |    (__)    |
         \   ----   /
          `-.____.-'
          /|      |\
         ( |  ||  | )
          \|__||__|/
           |  ||  |
           |__||__|
              ||
EOF
SEG=('              ||' '              ||/' '              ||' '             \||')
IFS= read -r -d '' FEET <<'EOF' || true
              ||
           ___||___
          /   ||   \
         /____||____\
EOF
}

crocodile() {
IFS= read -r -d '' HEAD <<'EOF' || true
           _______
          /  ___  \
         |  (o o)  |
         |   ---   |
         | vvvvvvv |
         | ^^^^^^^ |
         | vvvvvvv |
         |_________|
        /           \
       |   ()   ()   |
EOF
SEG=('       | /\/\/\/\/\/ |' '       |             |')
IFS= read -r -d '' FEET <<'EOF' || true
       |   ()   ()   |
        \           /
         \         /
          \_______/
           \     /
            \___/
EOF
}

camel() {
IFS= read -r -d '' HEAD <<'EOF' || true
           __
          /  \___
         | (o)   \
         |    ___/
          \__/
          |  |
EOF
SEG=('          |  |' '          | .|' '          |  |' '          |. |')
IFS= read -r -d '' FEET <<'EOF' || true
       ___|  |___
      /    __    \
     |    /  \    |
     |   /    \   |
     |__/      \__|
      |          |
      |__________|
       ||  ||  ||
       ||  ||  ||
       []  []  []
EOF
}

gorilla() {
IFS= read -r -d '' HEAD <<'EOF' || true
          .-"""""""-.
         / _       _ \
        | (o)     (o) |
        |     ___     |
        |    (___)    |
         \___________/
        __|         |__
       /  |         |  \
      |   |         |   |
EOF
SEG=('      | | |  (###)  | | |' '      |   |         |   |')
IFS= read -r -d '' FEET <<'EOF' || true
      (___|         |___)
         /           \
        |  |       |  |
        |__|       |__|
EOF
}

meerkat() {
IFS= read -r -d '' HEAD <<'EOF' || true
           .-""-.
          / o  o \
         |   .    |
          \  --  /
           `----'
          /|    |\
         / |    | \
        (_ |    | _)
EOF
SEG=('           | .. |' '           |    |' '           |    |')
IFS= read -r -d '' FEET <<'EOF' || true
           |    |
          /      \
         /  |  |  \
        /___|  |___\
EOF
}

polar_bear() {
IFS= read -r -d '' HEAD <<'EOF' || true
          __          __
         (  )        (  )
         .-""""""""""-.
        /  (o)    (o)  \
       |        _       |
       |       (_)      |
        \      ---     /
         `-.________.-'
          /|        |\
         / |        | \
EOF
SEG=('        |  |   ..   |  |' '        |  |        |  |')
IFS= read -r -d '' FEET <<'EOF' || true
        (__|        |__)
           |        |
          /          \
         |  |      |  |
         |__|      |__|
EOF
}

pick=$(printf '%s' "${1:-}" | tr 'A-Z ' 'a-z-')
[ "$pick" = "polarbear" ] && pick="polar-bear"
if [ -z "$pick" ]; then
  pick=${ANIMALS[$(( $(od -An -N2 -tu2 /dev/urandom | tr -d " ") % ${#ANIMALS[@]} ))]}
fi
case " ${ANIMALS[*]} " in
  *" $pick "*) ;;
  *) echo "unknown animal: $pick"; echo "choose one of: ${ANIMALS[*]}"; exit 1 ;;
esac

height=${2:-${ZOO_LINES:-}}
case "$height" in ''|*[!0-9]*) height=$(( $(screen_rows) - CHROME )) ;; esac
[ "$height" -lt 20 ] && height=20
pad=${ZOO_PAD:-6}

"${pick//-/_}"
render "$height" "$pad"
echo "== ${pick//-/ } =="

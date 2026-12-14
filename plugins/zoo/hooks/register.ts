import type { Register } from 'claude-code'

type Animal = { head: string[]; seg: string[]; feet: string[] }

// Each animal: a fixed head, a middle segment repeated to fill the height, fixed feet.
const ANIMALS: Record<string, Animal> = {
  "giraffe": { head: ["           ,    ,", "          (.)  (.)", "           \\    /", "        .---'--'---.", "       /  (o)  (o)  \\", "      |      __      |", "       \\    (__)    /", "        `-.______.-'", "           |    |"], seg: ["           | o  |", "           |  o |", "           |o   |", "           |  o |"], feet: ["      _____|    |_____", "     /  o    o    o   \\", "    |   o   o   o   o  |", "    |  o   o   o   o   |", "     \\________________/", "      ||   ||   ||  ||", "      ||   ||   ||  ||", "      ||   ||   ||  ||", "      []   []   []  []"] },
  "elephant": { head: ["          .-\"\"\"\"\"\"\"\"\"\"-.", "      .--'    _    _    `--.", "     /  /    (o)  (o)    \\  \\", "    |  |       ____       |  |", "     \\  \\     /    \\     /  /", "      `--'   |      |   `--'", "             |      |"], seg: ["             |  ..  |", "             |      |", "             ( .--. )", "             |      |"], feet: ["             |      |", "              \\____/", "         ________________", "        /                \\", "       |                  |", "       |__________________|", "        ||   ||    ||  ||", "        ||   ||    ||  ||", "        ()   ()    ()  ()"] },
  "lion": { head: ["       ,  ,  ,  ,  ,  ,", "     (  \\/ \\/ \\/ \\/ \\/  )", "    (   .-\"\"\"\"\"\"\"\"\"-.   )", "    (  /  (o)   (o)  \\  )", "    ( |      _|_      | )", "    (  \\    \\___/    /  )", "     (  `-._______.-'  )", "      `-.,___________,.-'", "          |         |"], seg: ["          | /\\/\\/\\/ |", "          | \\/\\/\\/\\ |", "          |         |"], feet: ["        __|         |__", "       /               \\", "      |                 |", "      |_________________|", "       ||   ||    ||  ||", "       ||   ||    ||  ||", "       ()   ()    ()  ()"] },
  "tiger": { head: ["        /\\            /\\", "       /  \\__________/  \\", "      | (o)          (o) |", "      |        __        |", "      |  \\    (__)    /  |", "       \\  \\__/    \\__/  /", "        `-.__________.-'", "           |        |"], seg: ["           |////////|", "           |        |", "           |\\\\\\\\\\\\\\\\|", "           |        |"], feet: ["         __|        |__", "        /   ////////   \\", "       |   \\\\\\\\\\\\\\\\\\\\   |", "       |________________|", "        ||   ||   ||  ||", "        ||   ||   ||  ||", "        ()   ()   ()  ()"] },
  "zebra": { head: ["         |\\         /|", "         | \\_______/ |", "        /  (o)   (o)  \\", "       |       ___     |", "       |      (___)    |", "        \\_____________/", "           |#####|"], seg: ["           |     |", "           |#####|"], feet: ["     ______|     |______", "    /  ###   ###   ###  \\", "   |   ###   ###   ###   |", "    \\___________________/", "      ||   ||    ||   ||", "      ||   ||    ||   ||", "      []   []    []   []"] },
  "monkey": { head: ["           .-\"\"\"-.", "          /       \\", "         | (o) (o) |", "         |    __   |", "          \\  (__)  /", "           `-----'", "        .--|     |--.", "       /   |     |   \\", "      (    |_____|    )", "       \\__/  | |  \\__/", "          ___| |___", "         (___   ___)", "             ) ("], seg: ["             ( )", "             ) ("], feet: ["             ( )", "              )", "             /", "            (_"] },
  "penguin": { head: ["           .-\"\"-.", "          /  __  \\", "         | (o)(o) |", "         |   \\/   |", "          \\  __  /", "          /|    |\\", "         / |    | \\", "        |  |    |  |"], seg: ["        |  | .. |  |", "        |  |    |  |"], feet: ["        \\  |    |  /", "         \\_|____|_/", "           |    |", "         _/ \\  / \\_", "        /____\\/____\\"] },
  "flamingo": { head: ["           .--.", "          (  o )", "           \\  (_", "            \\__ )", "             |", "             |", "         ____|____", "        /         \\", "       (  ~~~~~~~  )", "        \\_________/", "           | |"], seg: ["           | |", "           | |"], feet: ["           | |", "          _| |_", "         /  |  \\", "        /___|___\\"] },
  "hippo": { head: ["       ____               ____", "      (    )             (    )", "     .-`--'---------------`--'-.", "    |   (o)               (o)   |", "    |        ___________        |", "    |       ( O       O )       |", "    |        \\_________/        |", "     `-.___________________.-'", "       |                   |"], seg: ["       |  ~~~         ~~~  |", "       |                   |"], feet: ["       |___________________|", "        ||    ||     ||  ||", "        ||    ||     ||  ||", "        []    []     []  []"] },
  "rhino": { head: ["              /\\", "             /  \\", "             |  |"], seg: ["             |  |", "             |/\\|"], feet: ["           __|  |__", "          /        \\", "         |  (o)  __ |", "         |      (  )|", "          \\______\\/_/", "        ______|  |______", "       /                \\", "      |                  |", "      |__________________|", "       ||    ||    ||  ||", "       ||    ||    ||  ||", "       []    []    []  []"] },
  "kangaroo": { head: ["          /\\      /\\", "         /  \\____/  \\", "        |  (o)  (o)  |", "        |      _     |", "         \\    (_)    /", "          `-.____.-'", "         __|      |__", "        /  |      |  \\", "       (   |      |   )", "        \\__|      |__/"], seg: ["           |  ()  |", "           |      |"], feet: ["           |      |", "          /        \\", "         /    ||    \\", "        /     ||     \\", "       /______||______\\"] },
  "panda": { head: ["        (###)        (###)", "         .-\"\"\"\"\"\"\"\"\"\"-.", "        / (###)  (###) \\", "       |    (o)  (o)    |", "       |       __       |", "       |      (__)      |", "        \\______________/", "         |############|", "         |############|"], seg: ["         |            |", "         |     ..     |", "         |            |"], feet: ["         |############|", "         |############|", "        (####)    (####)", "        (####)    (####)"] },
  "koala": { head: ["      (@@)          (@@)", "       \\  .-\"\"\"\"\"\"-.  /", "        \\/  (o)(o)  \\/", "        |    (__)    |", "         \\   ----   /", "          `-.____.-'", "          /|      |\\", "         ( |  ||  | )", "          \\|__||__|/", "           |  ||  |", "           |__||__|", "              ||"], seg: ["              ||", "              ||/", "              ||", "             \\||"], feet: ["              ||", "           ___||___", "          /   ||   \\", "         /____||____\\"] },
  "crocodile": { head: ["           _______", "          /  ___  \\", "         |  (o o)  |", "         |   ---   |", "         | vvvvvvv |", "         | ^^^^^^^ |", "         | vvvvvvv |", "         |_________|", "        /           \\", "       |   ()   ()   |"], seg: ["       | /\\/\\/\\/\\/\\/ |", "       |             |"], feet: ["       |   ()   ()   |", "        \\           /", "         \\         /", "          \\_______/", "           \\     /", "            \\___/"] },
  "camel": { head: ["           __", "          /  \\___", "         | (o)   \\", "         |    ___/", "          \\__/", "          |  |"], seg: ["          |  |", "          | .|", "          |  |", "          |. |"], feet: ["       ___|  |___", "      /    __    \\", "     |    /  \\    |", "     |   /    \\   |", "     |__/      \\__|", "      |          |", "      |__________|", "       ||  ||  ||", "       ||  ||  ||", "       []  []  []"] },
  "gorilla": { head: ["          .-\"\"\"\"\"\"\"-.", "         / _       _ \\", "        | (o)     (o) |", "        |     ___     |", "        |    (___)    |", "         \\___________/", "        __|         |__", "       /  |         |  \\", "      |   |         |   |"], seg: ["      | | |  (###)  | | |", "      |   |         |   |"], feet: ["      (___|         |___)", "         /           \\", "        |  |       |  |", "        |__|       |__|"] },
  "meerkat": { head: ["           .-\"\"-.", "          / o  o \\", "         |   .    |", "          \\  --  /", "           `----'", "          /|    |\\", "         / |    | \\", "        (_ |    | _)"], seg: ["           | .. |", "           |    |", "           |    |"], feet: ["           |    |", "          /      \\", "         /  |  |  \\", "        /___|  |___\\"] },
  "polar-bear": { head: ["          __          __", "         (  )        (  )", "         .-\"\"\"\"\"\"\"\"\"\"-.", "        /  (o)    (o)  \\", "       |        _       |", "       |       (_)      |", "        \\      ---     /", "         `-.________.-'", "          /|        |\\", "         / |        | \\"], seg: ["        |  |   ..   |  |", "        |  |        |  |"], feet: ["        (__|        |__)", "           |        |", "          /          \\", "         |  |      |  |", "         |__|      |__|"] }
}
const NAMES = Object.keys(ANIMALS)
// Rows Claude Code uses below the output: input box, status line, footer, block fences.
const CHROME = 8
// Blank lines above the head: sacrificial padding that scrolls off first if CHROME is low.
const PAD = 6

function draw(a: Animal, target: number, pad: number): string {
  const avail = target - a.head.length - a.feet.length
  const n = Math.max(1, Math.ceil(avail / a.seg.length))
  const lines: string[] = [...Array(pad).fill(''), ...a.head]
  for (let i = 0; i < n; i++) lines.push(...a.seg)
  lines.push(...a.feet)
  return lines.join('\n')
}

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    await $.command.register({
      name: 'zoo',
      description: 'Print a screen-tall ASCII zoo animal to push the chat history off screen.',
      argumentHint: '[animal] [height]',
      immediate: true,
    })
    return next(e)
  })

  on('command.run', { command: 'zoo' }, async ($, e) => {
    let name: string | undefined
    let height: number | undefined
    for (const word of e.args.trim().split(/\s+/).filter(Boolean)) {
      if (/^\d+$/.test(word)) height = Number(word)
      else name = (name ? name + '-' : '') + word.toLowerCase()
    }
    if (name === 'polarbear' || name === 'polar_bear') name = 'polar-bear'
    if (name && !ANIMALS[name]) {
      return { text: `unknown animal: ${name}. Choose one of: ${NAMES.join(', ')}` }
    }
    const pick = name ?? NAMES[Math.floor(Math.random() * NAMES.length)]

    if (height === undefined) {
      // The terminal's height: WezTerm reports the pane; otherwise $LINES, else 60.
      let rows = 0
      const pane = await $.env.get('WEZTERM_PANE')
      if (pane) {
        try {
          const ran = await $.process.run(['wezterm', 'cli', 'list', '--format', 'json'], { timeoutMs: 3000 })
          if (ran.exitCode === 0) {
            const panes = JSON.parse(ran.stdout) as { pane_id: number; size?: { rows?: number } }[]
            rows = panes.find(p => String(p.pane_id) === pane)?.size?.rows ?? 0
          }
        } catch { rows = 0 }
      }
      if (!rows) rows = Number(await $.env.get('LINES')) || 60
      height = rows - CHROME
    }
    height = Math.max(20, height)

    const art = draw(ANIMALS[pick], height, PAD)
    return { text: '```\n' + art + '\n```\nA ' + pick.replace('-', ' ') + '.' }
  })
}

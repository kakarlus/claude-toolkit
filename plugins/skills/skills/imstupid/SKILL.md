---
name: imstupid
description: Explain the last algorithm, flow or technical explanation at a chosen age, default 10. /imstupid, /imstupid 8 (simpler), /imstupid 14 (closer to the real thing), /imstupid 8 the retry part. Invoke with /imstupid [age] [part that lost you].
user-invocable: true
disable-model-invocation: true
---

# /imstupid [age] — explain it like I'm that age

The user did not follow your last explanation of an algorithm, flow or mechanism. That says the
explanation was too dense, not that they are slow. Re-explain it so a curious child of the chosen
age could follow, without losing the truth of how it works.

## Arguments

- A whole number from 4 to 17 anywhere in the arguments is the **age**. Clamp anything outside
  that range to the nearest end and say so in a few words. No number means **10**.
- Whatever text remains is the **part to explain**: the step, term or piece the user names. With
  no remaining text, explain the most recent algorithm, flow or technical explanation in the
  conversation. If several are candidates, pick the last one and say which in a few words.

## The age sets how simple it is

The younger the age, the smaller the vocabulary, the shorter the steps and the closer the analogy
sits to the child's own life. Every age gets the full structure below; the age changes the dial.

| Age | Analogy world | Steps | Vocabulary |
| --- | --- | --- | --- |
| 4 to 6 | Toys, snacks, hide and seek, one thing at a time | At most 4, one short sentence each | Words a kindergartner uses; no numbers above 10 |
| 7 to 9 | Playground, school, pets, simple games and sharing | Up to 6 short steps | Everyday words; a technical term only if it is the name of the thing |
| 10 to 12 | Kitchens, post offices, queues, team sports, video games | Up to 8 steps | Plain words; one or two technical terms, defined once |
| 13 to 17 | A real-world system, such as a restaurant, a relay race or a library | As many as the mechanism needs | Normal vocabulary; light technical terms with a short definition |

## How to explain

1. **One-sentence version first.** What is this thing for, in plain words, before the table.
2. **One analogy**, from the age's analogy world, carried through every row. Each row maps a step
   to it so the analogy teaches rather than decorates.
3. **A three-column table**, one row per step, in the order things actually happen, within the
   age's step limit:

   | Step | The story | The real deal |
   | --- | --- | --- |
   | 1 | Get the ball from the box | `GET /api/article` |

   - **Step** is the number: 1, 2, 3 and so on.
   - **The story** is the age-specific analogy for that step, in the age's vocabulary. Name what is
     handed on to the next step.
   - **The real deal** is what that same step is in the actual system: an API call such as
     `GET /api/article`, a function, a command, a query or a short code snippet. It must be the
     thing the story row stands for, not a loose neighbour of it. Put code in backticks, keep it to
     one line where possible, and take it from the real code or the earlier explanation instead of
     inventing it. If a step has no code of its own, name the component or action in plain words.
4. **A tiny worked example** after the table, with small, concrete numbers or names, traced step by
   step by row number.
5. **Plain words** in the story column at the age's level. The real-deal column is where the
   technical terms and code live, and it stays accurate at every age.

## Keep it honest

- Every row's story and real deal must describe the same step. If you cannot pair them, the analogy
  is wrong, so change the analogy.
- The analogy must not change how the thing really works. If it breaks down somewhere, say where
  in one line.
- Do not simplify by leaving out the step that makes it work. Simplify the words, not the logic.
  If the step limit forces a merge, merge steps and keep every mechanism.
- Never describe the user as slow or the first explanation as their fault.

## Finish

Close with one line naming the next move: a lower number for simpler, a higher one for closer to
the real thing, for example "Try `/imstupid 8` for simpler, or `/imstupid 14` for more detail."
Nothing else.

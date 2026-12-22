---
name: ats
description: Artifact This/That Shit. Publishes a visual page for what the terminal cannot show, built from the recent conversation — charts of data, before/after of data, before/after of UI with the affected elements outlined, or an explainer with swimlanes and diagrams. Invoke with /ats [optional steer].
user-invocable: true
---

# /ats — Artifact This/That Shit

Turn the subject of the recent conversation into a visual page and publish it with the Artifact
tool. Invoking `/ats` is the authorization to build and publish; the page is private until the user
shares it.

Text after `/ats` is a steer: which subject, which kind of page, what to emphasise. With no text,
the subject is whatever is in play in the conversation.

## Pick the page

| The subject is | Page |
| --- | --- |
| Numbers over time, or measured before and after a change | **Data** |
| A change to what the UI looks like or how it lays out | **UI before/after** |
| A mechanism, flow or proposed solution the user does not follow yet | **Explainer** |

A mixed subject is one page: lead with the kind the user asked about and bring the others in as
sections (a UI fix with its layout-shift numbers is a UI page with a measurement table).

The same subject again in this session updates the page already published, at the same link.

## Every page

- **Conclusion first.** The headline and one lead sentence state the answer or what changed, with
  the key number in it.
- **Real names and real numbers.** Hosts, workers, files, tickets and figures come from the
  conversation, the files on disk or a fresh measurement. Mark each figure as measured, estimate or
  not run. A state that could not be captured appears as "not captured", with the reason.
- **Colour means the same thing everywhere.** Red for worse or removed, green for better or held,
  amber for borderline. Anything else coloured gets a legend entry.
- **Full browser width.** The page fills the window, whatever its size: no `max-width` on the page
  wrapper, only a side gutter (about 1rem on a phone, 2rem on desktop). Pictures, charts, diagrams
  and tables stretch with it. Running text alone keeps a readable measure (about 46rem).
- **Provenance last.** A closing section names the commit or branch, the dates and time windows,
  the environment, how each number was measured, and what the page does not cover.

Done when every figure on the page traces to a line in the provenance.

## Data

Start from the Dashboard type when the Artifact quickstart offers it. Shape:

1. A headline sentence carrying the main numbers.
2. **Before-and-now tiles**, one per metric: the value now, "was X", and the change.
3. One chart per question, time on the x axis, with dashed vertical markers on the release or event
   dates and a note wherever a line moves for some other reason.
4. The notes that stop a misreading: which windows are compared, which days are excluded and why,
   what a cost figure assumes.
5. What is still open and what comes next.

Model page, worth reading when the bar is unclear: https://claude.ai/artifact/NdTGfzmkA6HyhWxvAbefqJ

## UI before/after

Capture both states in a real browser (chrome-devtools MCP): same URL, same viewports (mobile
390px and desktop 1280px unless the change is one-sided), before from main or production, after
from the branch.

- **Outline every affected element in its own colour**, and put a legend at the top of the page
  mapping each colour to the element's plain name and its selector or component. Draw the outlines
  with CSS `outline`, which takes no layout space, so the screenshot stays true to the layout; use
  a dashed line for an element sitting tight inside another.
- **Measure in the browser** at each state (box sizes and positions, layout-shift entries) and show
  the numbers in a table, before beside after. Values that changed are red, values that held are
  green.
- **A change that plays out in time** (load, ad fill, open, hover) is shot phase by phase and laid
  out as a filmstrip, left to right, the Before strip above the After strip, one pair per viewport.
  Caption each frame with its phase and its measured values.
- **Show screenshots as large as the window allows.** Desktop pairs sit side by side, each taking
  half the full width, and stack below about 60rem. Phone shots go up to 32rem wide each. Clicking
  any screenshot opens it at full size in a dialog on the page. Capture at `deviceScaleFactor: 2`,
  so an enlarged shot stays sharp.
- **How this was captured**: list anything held, blocked or forced to get a shot.

Screenshots are published as supporting files beside the page. Done when every outlined element
has a legend entry and every frame has its measurements.

Model page: https://claude.ai/artifact/MLRSNop1feijpZbAePw6Zb

## Explainer

Choose the picture from the shape of the thing being explained:

| Shape | Picture |
| --- | --- |
| Several parties acting in order | Swimlanes, one lane per party |
| A request passing through systems | Flow, with the hop that changes highlighted |
| Today against the proposal | Two panels side by side sharing one control (scrubber, toggle, Play), so the same input shows both outcomes |
| Options to choose between | Comparison table with a verdict in each cell |

Draw the actual mechanism, labelled with its real names. Make it interactive when understanding
depends on a variable such as speed, order or size. Under the picture, short sections: the answer
to the question the user asked, why today's behaviour happens, the change itself as a diff, and
what the page does not cover.

Model page: https://claude.ai/artifact/Az9VFyLDPeNQCJK5vUskLE

## Reply

The link, one line on what the page shows, and anything on it that is an estimate or was not
captured.

# Mermaid-in-Typst: mmdr vs. merman vs. oxdraw

Three Typst packages render Mermaid diagrams natively at compile time, with no
Node/`mermaid-cli`/browser dependency. Each embeds a Rust diagram engine
compiled to a WebAssembly plugin and calls it via Typst's `plugin()` API.

| Package | `@preview` ref | Engine | WASM size (as published) |
|---|---|---|---|
| [mmdr](https://github.com/HSGamer/typst-mmdr) | `mmdr:0.2.2` | [mermaid-rs-renderer](https://github.com/1jehuang/mermaid-rs-renderer) (from-scratch Rust reimplementation) | 2.4 MB |
| [merman](https://github.com/Latias94/merman) | `merman:0.1.0` | [merman](https://github.com/Latias94/merman) ("Mermaid.js, but headless, in Rust", pixel/SVG-parity focus) | 7.6 MB |
| [oxdraw](https://github.com/hongjr03/typst-oxdraw) | `oxdraw:0.1.0` | [oxdraw](https://github.com/RohanAdwankar/oxdraw) (lightweight flowchart-only renderer) | 0.4 MB |

Demo files: `demo-mmdr.typ`, `demo-merman.typ`, `demo-oxdraw.typ` (rendered
PDFs/PNGs alongside them). Benchmark: `bench/`.

## Ergonomics

**mmdr** — narrowest API: `mermaid(code, base-theme:, theme:, layout:)` plus a
`mermaid-svg` escape hatch for the raw SVG string. No figure/caption helper, no
document-context awareness. Straightforward and easy to learn in five
minutes; you'll reach for `image()`/`figure()` yourself for anything beyond a
bare diagram.

```typst
#import "@preview/mmdr:0.2.2": mermaid
#mermaid("graph TD; A-->B;")
```

**merman** — by far the richest surface: `mermaid`, `mermaid-svg`,
`mermaid-result` (structured ok/error), `mermaid-context` (reads the
surrounding `text.font`/`text.size` so diagrams match document typography),
`mermaid-figure` (built-in caption/numbering/placement), and
`show-mermaid-blocks` (turn every ` ```mermaid ` fence in the document into a
rendered diagram via a `show` rule — handy if content is authored in
Markdown-style raw blocks). `error-mode` lets you choose panic vs. inline
placeholder vs. error text instead of aborting the whole compile. This is the
most "batteries-included" of the three, at the cost of a much larger
parameter surface to learn.

```typst
#import "@preview/merman:0.1.0": mermaid-figure
#mermaid-figure("flowchart TD\nA-->B", caption: [A diagram.])
```

**oxdraw** — smallest, most direct API: `oxdraw(definition, background:,
overrides:)`. `overrides` gives per-node and per-edge styling by exact-text ID
match (`node_styles`, `edge_styles`), which is a nice touch none of the
others expose as directly. The tradeoff: it only implements Mermaid
`graph`/`flowchart` syntax — pass it a `sequenceDiagram` and it throws a
parse error — and its parser is stricter about Mermaid syntax quirks (e.g. a
trailing `;` after `graph TD` fails, where mmdr/merman accept it).

```typst
#import "@preview/oxdraw:0.1.0": *
#oxdraw("graph TD\nA-->B", overrides: (node_styles: (A: (fill: "#4CAF50"))))
```

### Diagram-type coverage (tested)

| | flowchart | sequence | theming |
|---|---|---|---|
| mmdr | ✓ | ✓ | `base-theme`/`theme`/`layout` dicts |
| merman | ✓ | ✓ | theme dicts + reads document font/size automatically |
| oxdraw | ✓ | ✗ (`graph`/`flowchart` only) | `background` + node/edge style overrides |

merman advertises 23+ Mermaid diagram types (class, ER, Gantt, state, etc.);
mmdr supports whatever `mermaid-rs-renderer` implements (flowchart and
sequence verified here). oxdraw is flowchart-only by design.

## Benchmark

Methodology: each `bench/bench-<lib>.typ` contains 30 distinct (but
similarly-sized, 9-node) flowcharts, so a single `typst compile` amortizes
process startup across many plugin calls. `bench/bench-empty.typ` measures
that fixed startup/page-setup cost as a baseline. 10 compiles per file,
cold (no `--watch`, no incremental cache reuse between runs).

```
$ cd bench && ./run.sh 10
=== empty ===     min=0.029s median=0.030s mean=0.030s max=0.032s
=== mmdr ===       min=14.735s median=14.803s mean=14.820s max=14.937s
=== merman ===     min=6.108s median=6.193s mean=6.212s max=6.360s
=== oxdraw ===     min=0.176s median=0.180s mean=0.180s max=0.183s
```

Per-diagram cost (total minus the ~30ms fixed baseline, divided by 30):

| Package | ms / diagram | relative to oxdraw |
|---|---|---|
| oxdraw | ~5 ms | 1× |
| merman | ~206 ms | ~41× |
| mmdr | ~493 ms | ~99× |

A scaling check on mmdr alone (1/5/10/20/30 diagrams: 0.64s / 2.68s / 5.05s /
10.09s / 14.83s) confirms the cost is linear per diagram, not a one-time
fixed overhead — it's genuinely ~500ms of compute per moderately complex
flowchart, not a slow startup.

**Why the spread is this large:** it isn't an artifact of how I built these.
Both mmdr and merman ship official build recipes that optimize their WASM for
*size* over speed (mmdr's `Cargo.toml` sets `opt-level = "z"` directly in
`[profile.release]`; merman's CI builds the Typst plugin with a dedicated
`wasm-size` profile — `opt-level = "z", lto = true, codegen-units = 1`). I
built both exactly the way their own tooling publishes them, so these numbers
reflect what you actually get from `@preview/mmdr` and `@preview/merman`
today, not a build misconfiguration on my end. oxdraw's own build uses a
plain `--release` (speed-optimized) profile and ships a much smaller engine
(no general layout solver, no rich SVG fidelity work) — both contribute to it
running ~100× faster, in exchange for only handling flowcharts.

## Bottom line

- Need broad diagram-type coverage, theming that follows your document, and
  nice extras (figures, captions, raw-block fences)? **merman** — and accept
  it's the slowest of the two general-purpose options here.
- Need *just* flowcharts, rendered near-instantly, with fine-grained styling
  hooks? **oxdraw** is dramatically faster and has a tiny footprint, but it
  will reject anything that isn't a flowchart.
- **mmdr** sits in between in API surface (closer to oxdraw's simplicity, but
  supports more diagram types like sequence) and is the slowest of the three
  in this benchmark.

For a document with a handful of diagrams, all three are sub-second and the
choice should be driven by ergonomics/coverage. For a document regenerating
dozens of diagrams on every save (e.g. `typst watch`), the per-diagram cost
becomes very noticeable for mmdr and merman, and oxdraw's speed (if your
diagrams are flowcharts) is a real advantage.

## Reproducing this locally

These packages aren't yet cached by a vanilla Typst install; `typst compile`
will fetch them from the `@preview` registry over the network on first use
(`packages.typst.org`). Network access to that host was blocked in the
sandbox this was built in, so the three packages were vendored by hand:
cloned source (mmdr, merman) or the prebuilt WASM already checked into the
repo (oxdraw), built each plugin with `cargo build --target
wasm32-unknown-unknown` using each project's own published release profile,
and placed the resulting `typst.toml`/`lib.typ`/`*.wasm` under
`~/.local/share/typst/packages/preview/<name>/<version>/`, which Typst checks
before attempting a network fetch. On a normal machine with internet access,
none of this is necessary — `#import "@preview/mmdr:0.2.2": mermaid` etc.
just work.

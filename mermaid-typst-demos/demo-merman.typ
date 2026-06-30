// Demo: rendering Mermaid diagrams in Typst with merman (@preview/merman:0.1.0)
// merman is "Mermaid.js, but headless, in Rust": a from-scratch reimplementation
// targeting pixel/SVG parity with upstream Mermaid, exposed to Typst as a WASM plugin.
#import "@preview/merman:0.1.0": mermaid, mermaid-figure, show-mermaid-blocks

#set page(width: auto, height: auto, margin: 1cm)
#set text(font: "DejaVu Sans", size: 11pt)

= merman demo

== Flowchart

#mermaid("
flowchart TD
  A[Client] -->|HTTP request| B(API Gateway)
  B --> C{Auth valid?}
  C -->|yes| D[Service Layer]
  C -->|no| E[401 Unauthorized]
  D --> F[(Database)]
  D --> G[Cache]
  F --> H[Response]
  G --> H
  H --> A
")

== Sequence diagram, via a figure wrapper

#mermaid-figure(
  "
sequenceDiagram
  participant U as User
  participant W as Web App
  participant S as Server
  participant D as Database
  U->>W: Click \"submit\"
  W->>S: POST /orders
  S->>D: INSERT order
  D-->>S: order id
  S-->>W: 201 Created
  W-->>U: Show confirmation
",
  caption: [A typical order-submission sequence.],
)

== Markdown-style mermaid fences

merman can also turn raw ```` ```mermaid ```` code blocks into rendered
diagrams document-wide, which means existing Markdown-flavored notes
translate over with no call-site changes:

#show raw.where(lang: "mermaid"): show-mermaid-blocks(width: 80%)

```mermaid
graph LR
  Start --> Typst
  Typst --> SVG
```

== Theming via host-theme inheritance

merman can pull font family/size from the surrounding Typst context, so a
diagram automatically matches the document's typography:

#mermaid-figure(
  "graph LR; A[Start] --> B[End];",
  caption: [Themed via document context.],
  context-aware: true,
)

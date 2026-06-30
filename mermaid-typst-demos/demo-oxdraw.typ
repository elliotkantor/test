// Demo: rendering Mermaid diagrams in Typst with oxdraw (@preview/oxdraw:0.1.0)
// typst-oxdraw wraps the "oxdraw" Rust crate, a lightweight Mermaid-flowchart
// renderer, compiled to WASM. It trades diagram-type breadth for a much
// smaller plugin and a tiny, very direct API.
#import "@preview/oxdraw:0.1.0": *

#set page(width: auto, height: auto, margin: 1cm)
#set text(font: "DejaVu Sans", size: 11pt)

= oxdraw demo

== Flowchart

#oxdraw("
graph TD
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

== Raw-block input + background color

#oxdraw(```mermaid
graph LR
  User --> System
  System --> Database
  Database --> Cache
```, background: "#f0f8ff")

== Per-node / per-edge style overrides

#oxdraw(
  "graph TD
A[Input] --> B[Process]
B --> C[Output]",
  background: white,
  overrides: (
    node_styles: (
      A: (fill: "#4CAF50", stroke: "#2E7D32", text: "white"),
      B: (fill: "#2196F3", stroke: "#1976D2"),
      C: (fill: "#FF9800", stroke: "#F57C00"),
    ),
    edge_styles: (
      "A --> B": (color: "#666", line: "dashed"),
      "B --> C": (color: "#E91E63", arrow: "both"),
    ),
  ),
)

// Demo: rendering Mermaid diagrams in Typst with mmdr (@preview/mmdr:0.2.2)
// mmdr wraps "mermaid-rs-renderer", a from-scratch Rust re-implementation of
// Mermaid's layout engine, compiled to WASM and run as a Typst plugin.
#import "@preview/mmdr:0.2.2": mermaid

#set page(width: auto, height: auto, margin: 1cm)
#set text(font: "DejaVu Sans", size: 11pt)

= mmdr demo

== Flowchart

#mermaid("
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

== Sequence diagram

#mermaid("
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
")

== Theming

#mermaid(
  "graph LR; A[Start] --> B[End];",
  base-theme: "default",
  theme: (
    background: "#f4f4f4",
    primary_color: "#ffe0b2",
  ),
)

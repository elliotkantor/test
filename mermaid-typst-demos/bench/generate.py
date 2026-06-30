#!/usr/bin/env python3
"""Generate benchmark .typ files: each contains N distinct flowchart diagrams,
one per library, so plugin render cost dominates over process startup cost."""
import os

N = 30
OUT_DIR = os.path.dirname(os.path.abspath(__file__))


def diagram(i):
    return f"""graph TD
  A{i}[Client {i}] -->|HTTP request| B{i}(API Gateway)
  B{i} --> C{i}{{Auth valid?}}
  C{i} -->|yes| D{i}[Service Layer]
  C{i} -->|no| E{i}[401 Unauthorized]
  D{i} --> F{i}[(Database)]
  D{i} --> G{i}[Cache]
  F{i} --> H{i}[Response]
  G{i} --> H{i}
  H{i} --> A{i}"""


HEADER = """#set page(width: auto, height: auto, margin: 1cm)
#set text(font: "DejaVu Sans", size: 11pt)

"""

LIBS = {
    "mmdr": (
        '#import "@preview/mmdr:0.2.2": mermaid\n\n',
        lambda i: f'#mermaid("{diagram(i)}")\n',
    ),
    "merman": (
        '#import "@preview/merman:0.1.0": mermaid\n\n',
        lambda i: f'#mermaid("{diagram(i)}")\n',
    ),
    "oxdraw": (
        '#import "@preview/oxdraw:0.1.0": *\n\n',
        lambda i: f'#oxdraw("{diagram(i)}")\n',
    ),
}

for name, (import_line, call) in LIBS.items():
    path = os.path.join(OUT_DIR, f"bench-{name}.typ")
    with open(path, "w") as f:
        f.write(import_line)
        f.write(HEADER)
        for i in range(N):
            f.write(call(i))
            f.write("\n")
    print(f"wrote {path}")

# Empty baseline (process startup + page setup, no plugin calls).
with open(os.path.join(OUT_DIR, "bench-empty.typ"), "w") as f:
    f.write(HEADER)
    f.write("Empty baseline.\n")
print("wrote bench-empty.typ")

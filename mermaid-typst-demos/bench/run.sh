#!/usr/bin/env bash
# Benchmarks typst compile time for each mermaid plugin over RUNS iterations.
# Each bench-<lib>.typ contains N distinct diagrams so per-call plugin cost
# dominates over fixed typst process startup, which bench-empty.typ measures.
set -euo pipefail
cd "$(dirname "$0")"
RUNS=${1:-10}
OUT=/tmp/typst-bench-out
mkdir -p "$OUT"

for name in empty mmdr merman oxdraw; do
  echo "=== $name ==="
  times=()
  for i in $(seq 1 "$RUNS"); do
    start=$(date +%s.%N)
    typst compile "bench-$name.typ" "$OUT/$name-$i.pdf" >/dev/null 2>"$OUT/$name-$i.err"
    end=$(date +%s.%N)
    elapsed=$(echo "$end - $start" | bc)
    times+=("$elapsed")
  done
  printf '%s\n' "${times[@]}" | python3 -c "
import sys
vals = sorted(float(x) for x in sys.stdin)
n = len(vals)
mean = sum(vals) / n
median = vals[n // 2] if n % 2 else (vals[n // 2 - 1] + vals[n // 2]) / 2
print(f'  runs={n} min={min(vals):.3f}s median={median:.3f}s mean={mean:.3f}s max={max(vals):.3f}s')
"
done

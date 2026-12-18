#!/usr/bin/env bash
set -euo pipefail

# --- Parameters (edit here) ---
INPUT_FASTA="data/sample_sequences.fasta"
MIN_LEN=30
OUT_DIR="results"
# ------------------------------

mkdir -p "$OUT_DIR"

python3 - "$INPUT_FASTA" "$MIN_LEN" "$OUT_DIR" <<'EOF'
import sys, json

fasta_path, min_len, out_dir = sys.argv[1], int(sys.argv[2]), sys.argv[3]
records, header, seq = [], None, []

with open(fasta_path) as fh:
    for line in fh:
        line = line.strip()
        if not line:
            continue
        if line.startswith(">"):
            if header is not None:
                records.append((header, "".join(seq)))
            header, seq = line[1:], []
        else:
            seq.append(line.upper())
if header is not None:
    records.append((header, "".join(seq)))

kept = [(h, s) for h, s in records if len(s) >= min_len]

with open(f"{out_dir}/01_filtered.fasta", "w") as out:
    for h, s in kept:
        out.write(f">{h}\n{s}\n")

with open(f"{out_dir}/02_stats.tsv", "w") as out:
    out.write("id\tlength\tgc_pct\n")
    for h, s in kept:
        gc = 100.0 * (s.count("G") + s.count("C")) / max(len(s), 1)
        out.write(f"{h}\t{len(s)}\t{gc:.2f}\n")

with open(f"{out_dir}/03_summary.json", "w") as out:
    json.dump(
        {"input_records": len(records), "kept_records": len(kept), "min_len_cutoff": min_len},
        out,
        indent=2,
    )
EOF

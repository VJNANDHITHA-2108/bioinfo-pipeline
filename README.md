# bioinfo-pipeline

Reproducible FASTA filtering and sequence-stats pipeline for Task 03.

## Run
bash run_pipeline.sh

## Parameters
Edit `INPUT_FASTA`, `MIN_LEN`, and `OUT_DIR` at the top of `run_pipeline.sh`.

## Outputs (`results/`)
- `01_filtered.fasta`: sequences meeting `MIN_LEN`
- `02_stats.tsv`: sequence length and GC%
- `03_summary.json`: run counts and cutoff used

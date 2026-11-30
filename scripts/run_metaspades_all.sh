#!/bin/bash
set -euo pipefail

SAMPLES=(
ERR15198444 ERR15198458 ERR15198460 ERR15198461
ERR15198462 ERR15198463 ERR15198468 ERR15198469
ERR15198471 ERR15198473 ERR15198480 ERR15198484
ERR15198485 ERR15198490 ERR15198495 ERR15198501
ERR15198503 ERR15198509 ERR15198519 ERR15198523
ERR15198528 ERR15198532 ERR15198533 ERR15198540
ERR15198541
)

for ID in "${SAMPLES[@]}"; do
    OUT="results/metaspades/$ID"
    LOG="results/metaspades/logs/${ID}.log"

    if [[ -s "$OUT/contigs.fasta" && -s "$OUT/scaffolds.fasta" ]]; then
        echo "Skipping completed sample: $ID"
        continue
    fi

    if [[ -d "$OUT" ]]; then
        echo "Removing incomplete output for: $ID"
        rm -rf "$OUT"
    fi

    echo "Starting MetaSPAdes: $ID"

    metaspades.py \
        -1 "results/host_filtered/${ID}_R1.fastq.gz" \
        -2 "results/host_filtered/${ID}_R2.fastq.gz" \
        -o "$OUT" \
        -t 4 \
        -m 10 \
        > "$LOG" 2>&1

    if [[ ! -s "$OUT/contigs.fasta" || ! -s "$OUT/scaffolds.fasta" ]]; then
        echo "ERROR: Assembly outputs missing for $ID"
        exit 1
    fi

    echo "Finished successfully: $ID"
done

echo "All 25 sample assemblies have completed."

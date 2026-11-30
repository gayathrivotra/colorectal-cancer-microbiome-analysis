#!/bin/bash
set -euo pipefail

PROJECT="$HOME/Documents/Cancer_Microbiome_Project"
REF="$PROJECT/reference/GRCh38_index"

mkdir -p "$PROJECT/results/mapping/unmapped_bam"
mkdir -p "$PROJECT/results/mapping/logs"

SAMPLES=(
ERR15198444 ERR15198458 ERR15198460 ERR15198461 ERR15198462
ERR15198463 ERR15198468 ERR15198469 ERR15198471 ERR15198473
ERR15198480 ERR15198484 ERR15198485 ERR15198490 ERR15198495
ERR15198501 ERR15198503 ERR15198509 ERR15198519 ERR15198523
ERR15198528 ERR15198532 ERR15198533 ERR15198540 ERR15198541
)

for ID in "${SAMPLES[@]}"; do
    echo "Starting $ID"

    R1="$PROJECT/data/fastq/${ID}_1.fastq.gz"
    R2="$PROJECT/data/fastq/${ID}_2.fastq.gz"
    OUT="$PROJECT/results/mapping/unmapped_bam/${ID}_both_unmapped.bam"
    TMP="${OUT}.tmp"
    LOG="$PROJECT/results/mapping/logs/${ID}.log"

    if [[ -s "$OUT" ]]; then
        echo "Already completed: $ID — skipping"
        continue
    fi

    [[ -f "$R1" && -f "$R2" ]] || {
        echo "Missing FASTQ for $ID" >&2
        exit 1
    }

    rm -f "$TMP"

    bowtie2 -p 4 -x "$REF" -1 "$R1" -2 "$R2" \
        2> "$LOG" |
        samtools view -b -f 12 -F 2304 -o "$TMP" -

    samtools quickcheck "$TMP"
    mv "$TMP" "$OUT"

    echo "Finished $ID"
done

echo "All 25 samples processed."

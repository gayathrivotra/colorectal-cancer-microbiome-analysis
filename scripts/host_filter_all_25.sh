#!/bin/bash
set -euo pipefail

PROJECT="$HOME/Documents/Cancer_Microbiome_Project"
REF="$PROJECT/reference/GRCh38_index"
OUTDIR="$PROJECT/results/host_filtered"

mkdir -p "$OUTDIR"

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

    OUT1="$OUTDIR/${ID}_R1.fastq.gz"
    OUT2="$OUTDIR/${ID}_R2.fastq.gz"
    TMP1="$OUTDIR/${ID}_R1.tmp.gz"
    TMP2="$OUTDIR/${ID}_R2.tmp.gz"
    LOG="$OUTDIR/${ID}_mapping.log"

    if [[ -s "$OUT1" && -s "$OUT2" ]] &&
       gzip -t "$OUT1" "$OUT2" 2>/dev/null; then
        echo "Already completed: $ID — skipping"
        continue
    fi

    [[ -f "$R1" && -f "$R2" ]] || {
        echo "Missing FASTQ for $ID" >&2
        exit 1
    }

    rm -f "$TMP1" "$TMP2" "$OUT1" "$OUT2"

    bowtie2 --very-sensitive -p 4 -x "$REF" \
        -1 "$R1" -2 "$R2" \
        2> "$LOG" |
        samtools view -u -f 12 -F 2304 - 2>> "$LOG" |
        samtools fastq -@ 2 \
        -1 "$TMP1" -2 "$TMP2" \
        -0 /dev/null -s /dev/null -n - 2>> "$LOG"

    gzip -t "$TMP1" "$TMP2"

    mv "$TMP1" "$OUT1"
    mv "$TMP2" "$OUT2"

    echo "Finished $ID"
done

echo "All 25 samples have valid filtered FASTQ outputs."

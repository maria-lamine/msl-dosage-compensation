#!/usr/bin/env bash
set -euo pipefail

INDEX="reference/Drosophila_melanogaster.BDGP6.kallisto.idx"
OUT_DIR="kallisto"
SRA_DIR="data/sra"
FASTQ_DIR="data/fastq"

SAMPLES=(
    "control_rep1|SRR034820 SRR034819"
    "control_rep2|SRR034821 SRR034822"
    "msl2_rep1|SRR034823 SRR034824"
    "msl2_rep2|SRR034826 SRR034825"
    "mof_rep1|SRR034827 SRR034828"
    "mof_rep2|SRR034830 SRR034829"
)

for ITEM in "${SAMPLES[@]}"; do
    SAMPLE="${ITEM%%|*}"
    RUNS="${ITEM#*|}"
    
    echo "=========================================="
    echo "Processing $SAMPLE ($RUNS)..."
    echo "=========================================="
    
    FASTQ_FILES=""
    for RUN in $RUNS; do
        if [ ! -d "$SRA_DIR/$RUN" ] && [ ! -f "$SRA_DIR/$RUN.sra" ]; then
            echo "Fetching $RUN..."
            prefetch "$RUN" --output-directory "$SRA_DIR"
        fi
        if [ ! -f "$FASTQ_DIR/$RUN.fastq.gz" ]; then
            echo "Extracting $RUN..."
            fasterq-dump "$SRA_DIR/$RUN" --outdir "$FASTQ_DIR"
            pigz "$FASTQ_DIR/$RUN.fastq"
        fi
        FASTQ_FILES="$FASTQ_FILES $FASTQ_DIR/$RUN.fastq.gz"
    done

    echo "Running Kallisto quantification..."
    kallisto quant -i "$INDEX" \
        -o "$OUT_DIR/$SAMPLE" \
        --single -l 180 -s 30 -t 4 \
        $FASTQ_FILES
done

echo "Finished processing all 6 samples!"

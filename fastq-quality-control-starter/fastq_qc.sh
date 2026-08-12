#!/usr/bin/env bash

# Run FastQC and MultiQC on FASTQ files.
# Usage: ./fastq_qc.sh INPUT_DIRECTORY [OUTPUT_DIRECTORY] [THREADS]

set -euo pipefail

INPUT_DIR="${1:-}"
OUTPUT_DIR="${2:-fastq_qc_results}"
THREADS="${3:-4}"

if [[ -z "$INPUT_DIR" ]]; then
    echo "Usage: $0 INPUT_DIRECTORY [OUTPUT_DIRECTORY] [THREADS]"
    exit 1
fi

if [[ ! -d "$INPUT_DIR" ]]; then
    echo "Error: input directory does not exist: $INPUT_DIR"
    exit 1
fi

if ! [[ "$THREADS" =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: THREADS must be a positive integer."
    exit 1
fi

for tool in fastqc multiqc; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Error: $tool is not installed or is not available in PATH."
        exit 1
    fi
done

mkdir -p "$OUTPUT_DIR/fastqc"

mapfile -t FASTQ_FILES < <(
    find "$INPUT_DIR" -maxdepth 1 -type f \
        \( -name "*.fastq" -o -name "*.fastq.gz" \
           -o -name "*.fq" -o -name "*.fq.gz" \) \
        -print | sort
)

if [[ ${#FASTQ_FILES[@]} -eq 0 ]]; then
    echo "Error: no FASTQ files were found in $INPUT_DIR"
    exit 1
fi

echo "Found ${#FASTQ_FILES[@]} FASTQ file(s)."
echo "Running FastQC with $THREADS thread(s)..."

fastqc \
    --threads "$THREADS" \
    --outdir "$OUTPUT_DIR/fastqc" \
    "${FASTQ_FILES[@]}"

echo "Creating the combined MultiQC report..."

multiqc \
    "$OUTPUT_DIR/fastqc" \
    --outdir "$OUTPUT_DIR" \
    --force

echo "Quality-control analysis completed."
echo "MultiQC report: $OUTPUT_DIR/multiqc_report.html"

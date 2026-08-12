# FASTQ Quality-Control Workflow

A reproducible Linux workflow for assessing sequencing-read quality with
[FastQC](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/) and
[MultiQC](https://multiqc.info/).

## Overview

The Bash script detects FASTQ files in an input directory, runs FastQC on each
file and creates a combined MultiQC report. It supports `.fastq`, `.fastq.gz`,
`.fq` and `.fq.gz` files.

## Applications

- Shotgun metagenomic sequencing
- Amplicon sequencing
- RNA sequencing
- Whole-genome sequencing

## Requirements

- Linux or another Unix-like operating system
- Bash 4 or newer
- FastQC
- MultiQC

For example, the tools can be installed in a dedicated Conda environment:

```bash
conda create -n fastq-qc -c conda-forge -c bioconda fastqc multiqc
conda activate fastq-qc
```

## Usage

Make the script executable:

```bash
chmod +x fastq_qc.sh
```

Run the workflow:

```bash
./fastq_qc.sh /path/to/fastq_files qc_results 4
```

Arguments:

1. Input directory containing FASTQ files
2. Output directory (optional; default: `fastq_qc_results`)
3. Number of FastQC threads (optional; default: `4`)

## Output

```text
qc_results/
├── fastqc/
│   ├── sample_fastqc.html
│   └── sample_fastqc.zip
├── multiqc_data/
└── multiqc_report.html
```

Open `multiqc_report.html` in a web browser to review the combined report.

## Example data

Raw sequencing files are intentionally excluded from this repository. Public
sequencing reads can be downloaded from resources such as the NCBI Sequence
Read Archive and stored locally for testing.

## Author

**Mohammed Anas**  
Biotechnology researcher interested in microbial ecology, metagenomics,
bioinformatics and plant-microbe interactions.

## License

This project is released under the MIT License.

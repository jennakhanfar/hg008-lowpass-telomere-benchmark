#!/usr/bin/env bash
# Download the full-depth HG008-T BAM (160 GB) from the GIAB FTP site hosted by NCBI
# and verify it against the checksums published next to it. Run on an HPC, not a laptop.
set -euo pipefail
BASE=https://ftp.ncbi.nlm.nih.gov/ReferenceSamples/giab/data_somatic/HG008/Liss_lab/BCM_Illumina-WGS_20240313
F=HG008-T_Illumina_195x_GRCh38-GIABv3.bam
mkdir -p data
cd data
wget -c -nv "$BASE/$F" "$BASE/$F.bai" "$BASE/checksum.md5"
grep "$F" checksum.md5 | md5sum -c -

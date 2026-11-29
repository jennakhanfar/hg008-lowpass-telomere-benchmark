# Reproducible benchmarking of low-pass telomere length estimation on GIAB HG008

**Jenna Khanfar** | CBIO7501 Capstone

## Project description

A reproducible Snakemake workflow that takes public deep-sequencing data from the Genome in a Bottle (GIAB) HG008 pancreatic tumor and matched normal, downsamples it from deep coverage (about 120-140x in the tumor) to low-pass depths (down to 0.1x) with seeded replicates, and runs TelSeq at each depth. The deep-sequencing estimate serves as the reference. The workflow produces depth-vs-estimate plots and fits a simple depth-correction parameter. The estimator step is a separate rule, so other telomere length estimators can be added later. The project supports my thesis on estimating telomere length from low-pass whole-genome sequencing.

## Scientific question

How do TelSeq telomere length estimates change as sequencing depth falls from deep to low-pass, and can a simple depth-dependent correction parameter bring low-pass estimates closer to the deep-sequencing reference? The aneuploid tumor genome also lets me ask whether copy number needs to be part of the correction, which a normal genome cannot test.

## GitHub repository

https://github.com/jennakhanfar/hg008-lowpass-telomere-benchmark

## Data used and license

- **GIAB HG008 tumor (HG008-T) and matched normal tissue (HG008-N-D, HG008-N-P):** PCR-free Illumina 2x150 bp whole-genome sequencing, from McDaniel et al., *Scientific Data* 12, 1195 (2025), doi:10.1038/s41597-025-05438-2. Reads are in the NCBI SRA (SRP047086, BioProject PRJNA200694), and alignments are on the GIAB FTP site hosted by NCBI. The donor gave explicit consent for public release of her genomic data. The data descriptor is licensed CC BY 4.0, and I cite it for attribution. The paper does not state a separate data license.
- Large data files and results are not committed to the repository.
- **Code license:** the code in this repository is released under the MIT License (see `LICENSE`). The MIT License covers the code only; the HG008 data keeps the terms of its original source.

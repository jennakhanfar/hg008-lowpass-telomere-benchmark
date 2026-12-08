# Reproducible benchmarking of low-pass telomere length estimation on GIAB HG008

Jenna Khanfar | CBIO7501 capstone

## What is this project about?

A Snakemake workflow that downsamples public deep Illumina data from the Genome in a Bottle (GIAB) HG008 pancreatic tumor from about 142x to low-pass depths with seeded replicates, runs TelSeq at each depth, compares each estimate with the deep-sequencing estimate, and fits a simple depth-correction parameter. It supports my thesis on estimating telomere length from low-pass whole-genome sequencing. The aneuploid tumor also lets me ask whether copy number needs to be part of the correction.

## Is there a publication related to it?

Not for this project. The data come from McDaniel et al., *Scientific Data* 12, 1195 (2025), doi:10.1038/s41597-025-05438-2. TelSeq is described in Ding et al., *Nucleic Acids Research* 42, e75 (2014), doi:10.1093/nar/gku181.

## What is in this repository?

- `workflow/Snakefile`: the workflow
- `config/`: `test.yaml` (small subset), `full.yaml` (full data), `test_data.md5` (checksum of the test subset)
- `scripts/`: helper scripts, `download_full_data.sh`, `fetch_test_data.sh`, and `slurm/` job scripts used on the cluster
- `reports/report.qmd`: Quarto report; every number and figure is computed when it is rendered
- `docs/decisions.md`: analysis decisions and why they were made
- `pixi.toml`, `pixi.lock`: the software environment
- `data/`, `results/`: created when you run the workflow; not stored in Git

## What hardware does it need?

- **Test mode:** Linux x86-64, or a Mac (Intel, or Apple silicon through Rosetta: `softwareupdate --install-rosetta`). About 4 cores, 16 GB of memory and 10 GB of free disk.
- **Full mode:** an HPC node, 8 cores, 16 GB of memory and about 500 GB of disk (the BAM is 160 GB). Use Linux only.

## How do I reproduce the analyses?

Test mode (a ~1.9 GB download; the whole run takes tens of minutes). First install [Pixi](https://pixi.sh) (`curl -fsSL https://pixi.sh/install.sh | bash`). On an Apple-silicon Mac, also run `softwareupdate --install-rosetta --agree-to-license` once.

```bash
git clone https://github.com/jennakhanfar/hg008-lowpass-telomere-benchmark
cd hg008-lowpass-telomere-benchmark
git checkout v0.1.0   # the released version; leave this line out to use the latest main
pixi install --locked
pixi run reproduce
```

Full mode (on an HPC):

```bash
bash scripts/download_full_data.sh
pixi run snakemake --cores 8 --configfile config/full.yaml
REPORT_MODE=full pixi run report
```

## What outputs should I expect?

- `results/test/summary/telseq_vs_depth.tsv`: TelSeq estimate and measured depth per downsample, plus the reference
- `reports/report.html`: the rendered report with the figure, table and software versions

## How can I contact the authors or discuss the project?

Jenna Khanfar, jenna.khanfar@mbzuai.ac.ae, or open an issue on this repository.

## Data

- **Source:** GIAB HG008-T Illumina 2x150 bp PCR-free alignment (GRCh38-GIABv3), from the GIAB FTP site hosted by NCBI: `ftp.ncbi.nlm.nih.gov/ReferenceSamples/giab/data_somatic/HG008/Liss_lab/BCM_Illumina-WGS_20240313/`. Reads are also in the NCBI SRA (SRP047086, BioProject PRJNA200694).
- **Checksums:** published in `checksum.md5` at that location; `scripts/download_full_data.sh` verifies them. The test subset is checked against `config/test_data.md5`.
- **License and consent:** the donor explicitly consented to public release of her genomic data. The data descriptor is licensed CC BY 4.0, cited here for attribution; the paper states no separate data license.
- **Test subset:** about 1.07x of HG008-T made with `samtools view -s 42.0075`, hosted as the GitHub release `test-data-v1`.
- **Availability statement:** the raw data are not stored in this repository. All data are public and available from the sources above.

## Licenses

Code: MIT (see `LICENSE`). Text and figures: CC BY 4.0. The HG008 data keep the terms of their original source.

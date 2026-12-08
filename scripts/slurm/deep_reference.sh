#!/bin/bash
#SBATCH --partition=cpu
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=12:00:00
#SBATCH --output=%j.out
#SBATCH --error=%j.err
cd "$SLURM_SUBMIT_DIR"
F=data/HG008-T_Illumina_195x_GRCh38-GIABv3.bam
mkdir -p results/deep
pixi run mosdepth -n --fast-mode -t 8 results/deep/HG008-T $F
pixi run telseq -m -r 150 $F > results/deep/HG008-T.telseq.tsv

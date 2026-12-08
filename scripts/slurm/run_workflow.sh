#!/bin/bash
#SBATCH --partition=cpu
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=06:00:00
#SBATCH --output=%j.out
#SBATCH --error=%j.err
cd "$SLURM_SUBMIT_DIR"
pixi run snakemake --cores "$SLURM_CPUS_PER_TASK" --configfile "${1:-config/test.yaml}"
#!/bin/bash
#SBATCH --partition=cpu
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=04:00:00
#SBATCH --output=%j.out
#SBATCH --error=%j.err
cd "$SLURM_SUBMIT_DIR"
md5sum data/HG008-T_Illumina_195x_GRCh38-GIABv3.bam > data/T.md5.local

#!/bin/bash
#SBATCH --partition=cpu
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=06:00:00
#SBATCH --output=%j.out
#SBATCH --error=%j.err
cd "$SLURM_SUBMIT_DIR"
F=data/HG008-T_Illumina_195x_GRCh38-GIABv3.bam
pixi run samtools view -@ 8 -b -s 42.0075 -o data/test/HG008-T.subset.bam $F
pixi run samtools index data/test/HG008-T.subset.bam
md5sum data/test/HG008-T.subset.bam > data/test/HG008-T.subset.bam.md5

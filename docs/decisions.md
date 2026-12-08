# Decisions

- **Dataset:** GIAB HG008-T (tumor), Illumina PCR-free 2x150 bp, batch 0823p23, GRCh38-GIABv3 alignment from the BCM_Illumina-WGS_20240313 folder. The deep estimate is a reference, not experimental ground truth, because the data paper reports no telomere measurements.
- **Estimator:** TelSeq only. Another low-pass estimator under development in my group is unpublished and is not part of this public repository.
- **Read length:** TelSeq is run with `-r 150` to match the data. My earlier 1000 Genomes benchmark used the default (100), so the two are not directly comparable. A sensitivity check is still to do.
- **Read groups:** `-m` merges read groups by a weighted average. The merged read-count columns of TelSeq's output are not used.
- **Depth targets:** defined against the measured mean autosome coverage from mosdepth (142.5x for the full BAM), not the 195x in the file name, which is a diploid-region figure.
- **Downsampling:** `samtools view -s SEED.FRACTION`, seeds 1-3. Read pairs are kept together.
- **Test mode:** a ~1.07x subset of HG008-T (`samtools view -s 42.0075`) is hosted as the GitHub release `test-data-v1`, with its checksum in `config/test_data.md5`, so continuous integration does not need the 160 GB file.
- **Platforms:** `linux-64` and `osx-64`. TelSeq has no `osx-arm64` build, so Apple-silicon Macs run the `osx-64` packages under Rosetta.
- **Correction model:** (estimate / reference) - 1 = k / depth, fitted by least squares. In test mode it is fitted on the same data it is applied to, so it illustrates the method and is not a validation.
- **Pixi lock file:** written by Pixi 0.67.2 (lock-file version 6), the version installed on the cluster.

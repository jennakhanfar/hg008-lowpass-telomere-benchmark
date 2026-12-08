#!/usr/bin/env bash
# Download the ~1x HG008-T test subset and verify its checksum.
set -euo pipefail
BASE=https://github.com/jennakhanfar/hg008-lowpass-telomere-benchmark/releases/download/test-data-v1
mkdir -p data/test
for f in HG008-T.subset.bam HG008-T.subset.bam.bai; do
  [ -f "data/test/$f" ] || curl -fL --retry 3 -o "data/test/$f" "$BASE/$f"
done
python - <<'PY'
import hashlib, sys
ok = True
for line in open("config/test_data.md5"):
    expected, path = line.split()
    h = hashlib.md5()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    status = "OK" if h.hexdigest() == expected else "FAILED"
    print(f"{path}: {status}")
    ok &= status == "OK"
sys.exit(0 if ok else 1)
PY

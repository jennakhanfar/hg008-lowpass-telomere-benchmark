#!/usr/bin/env bash
# usage: downsample.sh BAM DEPTHFILE TARGET_DEPTH SEED OUT.bam THREADS
set -euo pipefail
bam=$1; depthfile=$2; target=$3; seed=$4; out=$5; threads=$6
ref=$(cat "$depthfile")
s=$(awk -v t="$target" -v r="$ref" -v seed="$seed" \
  'BEGIN { if (t >= r) { print "ERR"; exit } printf "%d%s", seed, substr(sprintf("%.8f", t/r), 2) }')
[ "$s" != "ERR" ] || { echo "target depth $target >= measured depth $ref" >&2; exit 1; }
samtools view -@ "$threads" -b -s "$s" -o "$out" "$bam"

import pandas as pd

def read_telseq(path):
    with open(path) as fh:
        lines = [l.rstrip("\n") for l in fh if l.strip()]
    i = next(k for k, l in enumerate(lines) if l.startswith("ReadGroup"))
    col = lines[i].split("\t").index("LENGTH_ESTIMATE")
    vals = [float(l.split("\t")[col]) for l in lines[i + 1:]]
    return sum(vals) / len(vals)

def read_depth(path):
    return float(open(path).read().strip())

rows = [dict(kind="reference", target_depth=read_depth(snakemake.input.ref_depth),
             seed=None, measured_depth=read_depth(snakemake.input.ref_depth),
             tl_kb=read_telseq(snakemake.input.ref_telseq))]
for (d, s), tel, dep in zip(snakemake.params.pairs,
                            snakemake.input.ds_telseq, snakemake.input.ds_depth):
    rows.append(dict(kind="downsample", target_depth=float(d), seed=int(s),
                     measured_depth=read_depth(dep), tl_kb=read_telseq(tel)))
pd.DataFrame(rows).to_csv(snakemake.output[0], sep="\t", index=False)
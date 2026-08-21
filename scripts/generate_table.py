import json

samples = [
    ("control_rep1", "SRR034820 SRR034819"),
    ("control_rep2", "SRR034821 SRR034822"),
    ("msl2_rep1", "SRR034823 SRR034824"),
    ("msl2_rep2", "SRR034826 SRR034825"),
    ("mof_rep1", "SRR034827 SRR034828"),
    ("mof_rep2", "SRR034830 SRR034829")
]

print("| Sample Name | SRR Runs | n_processed | n_pseudoaligned | p_pseudoaligned | p_unique |")
print("| :--- | :--- | :--- | :--- | :--- | :--- |")

for sample, runs in samples:
    path = f"kallisto/{sample}/run_info.json"
    with open(path) as f:
        d = json.load(f)
        n_proc = f"{d['n_processed']:,}"
        n_ps = f"{d['n_pseudoaligned']:,}"
        p_ps = f"{d['p_pseudoaligned']:.1f}%"
        p_un = f"{d['p_unique']:.1f}%"
        print(f"| **{sample}** | {runs} | {n_proc} | {n_ps} | {p_ps} | {p_un} |")

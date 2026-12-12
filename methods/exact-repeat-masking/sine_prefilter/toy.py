# toy.py out.fa out.copies.tsv : 200 kb random (seed 5) with copies of query record 1 planted at 0, 5, 10, 20, 30 % substitutions
import random, sys
random.seed(5); q = open(sys.argv[1]).read().split(">")[1].split("\n", 1)[1].replace("\n", "").upper()
g = [random.choice("ACGT") for _ in range(200000)]; rows = []
for i, d in enumerate((0, 0.05, 0.10, 0.20, 0.30)):
    c = [b if random.random() >= d else random.choice([x for x in "ACGT" if x != b]) for b in q]
    p = 20000 + i * 30000; g[p:p + len(c)] = c; rows.append(f"toy\t{p}\t{p+len(c)}\tcopy_d{int(d*100)}")
open(sys.argv[2], "w").write(">toy\n" + "".join(g) + "\n"); open(sys.argv[3], "w").write("\n".join(rows) + "\n")

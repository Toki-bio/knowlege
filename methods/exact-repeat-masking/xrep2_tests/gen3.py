# gen3.py N seed out.fa : gen2.py toy + long-unit DRIFT arrays; background seeded (gen2 used os.urandom, not reproducible).
# Random ACGT, 4 records; planted families with known truth. Truth BED (per-record coordinates):
#   rec start end class family period units      (period/units = 0 for non-tandem classes)
# Classes: tandem (exact arrays), tandem_div (diverged arrays: each unit mutated from one consensus,
# substitutions at 0.9*rate, 1-3 bp indels at 0.1*rate), disp_exact, disp_near, inv_pair (element + its reverse
# complement 200 bp downstream: must not be called tandem), pair_spaced (same-strand copy 500 bp downstream: not
# tandem), xrec_pair (same 300 bp at the end of rec1 and the start of rec2: must not be tandem).
import random, sys, os
N = int(float(sys.argv[1])); random.seed(int(sys.argv[2])); out = sys.argv[3]
tr = bytes.maketrans(bytes(range(256)), bytes(b"ACGT"[i & 3] for i in range(256)))
rng = random.Random(int(sys.argv[2]) + 7)
def rs(n): return bytearray(bytes(rng.getrandbits(8) for _ in range(n)).translate(tr))
seq = bytearray(random.Random(int(sys.argv[2]) + 11).randbytes(N).translate(tr))   # seeded (Python >= 3.9)
comp = bytes.maketrans(b"ACGT", b"TGCA")
def rc(s): return bytearray(bytes(s).translate(comp)[::-1])
def mut(s, rate, indel=False):
    o = bytearray()
    for c in s:
        r = random.random()
        if indel and r < rate * 0.1:
            if random.random() < 0.5: o += rs(random.randint(1, 3)); o.append(c)
            # else deletion of this base
            continue
        if r < rate: o.append(random.choice([x for x in b"ACGT" if x != c]))
        else: o.append(c)
    return o
NREC = 4; cuts = [N * i // NREC for i in range(1, NREC)]
used = [(c - 2000, c + 2000) for c in cuts]
truth = []
def free(p, L): return all(p + L + 50 < a or p > b + 50 for a, b in used)
def place(s, cls, fam, per=0, units=0, at=None):
    L = len(s)
    if at is None:
        while True:
            p = random.randrange(0, N - L)
            if free(p, L): break
    else: p = at
    seq[p:p + L] = s; used.append((p, p + L)); truth.append((p, p + L, cls, fam, per, units))
    return p
# exact arrays (as gen.py)
place(bytearray(b"TTAGGG" * 9500), "tandem", "tel57k", 6, 9500)
u = rs(171); place(u * 200, "tandem", "sat171x200", 171, 200)
place(bytearray(b"CA" * 1000), "tandem", "CAn", 2, 1000)
u = rs(40); place(mut(u * 100, 0.01), "tandem_div", "P40_d1", 40, 100)
# diverged arrays: periods x divergence, own random unit each
nunits = {6: 300, 30: 100, 146: 40, 171: 40, 1000: 10}
for p, n in nunits.items():
    for rate in (0.05, 0.10, 0.20):
        u = rs(p); arr = bytearray()
        for i in range(n): arr += mut(u, rate, indel=True)
        place(arr, "tandem_div", "P%d_d%d" % (p, int(rate * 100)), p, n)
# drift arrays (gen3): long units that change along the array
#  W = random walk: unit i+1 = mut(unit i, rate, indels), so neighbours differ by ~rate and unit length drifts
#  J = length jitter: each unit = one consensus with 2 % substitutions + one random indel of 0..3 % of the unit
for p in (500, 853, 1000, 1700):
    for n in (3, 10):
        for rate in (0.005, 0.01, 0.02):
            u = rs(p); arr = bytearray()
            for i in range(n): arr += u; u = mut(u, rate, indel=True)
            place(arr, "tandem_div", "W%d_n%d_r%s" % (p, n, str(rate)[2:]), p, n)
for p in (853, 1700):
    for n in (3, 10):
        c = rs(p); arr = bytearray()
        for i in range(n):
            u = mut(c, 0.02); k = random.randint(0, int(0.03 * p)); x = random.randrange(0, p - k)
            u = u[:x] + rs(k) + u[x:] if random.random() < 0.5 else u[:x] + u[x + k:]
            arr += u
        place(arr, "tandem_div", "J%d_n%d" % (p, n), p, n)
# interspersed (as gen.py)
e = rs(300)
for i in range(1000): place(e[:], "disp_exact", "E300x1000")
e = rs(300)
for i in range(10): place(e[:], "disp_exact", "E300x10")
e = rs(2000)
for i in range(2): place(e[:], "disp_exact", "segdup2k_x2")
for fam, (n, rate) in {"N1pct_x1000": (1000, 0.01), "N1pct_x10": (10, 0.01), "N1pct_x2": (2, 0.01), "N10pct_x1000": (1000, 0.10)}.items():
    c = rs(300)
    for i in range(n): place(mut(c, rate), "disp_near", fam)
# strand and spacing controls: 20 each
for i in range(20):
    e = rs(300); place(e + rs(200) + rc(e), "inv_pair", "inv300_sp200")
    e = rs(300); place(e + rs(500) + e, "pair_spaced", "pair300_sp500")
# cross-record pair at the first cut: end of rec1, start of rec2
e = rs(300); c = cuts[0]
seq[c - 300:c] = e; truth.append((c - 300, c, "xrec_pair", "xrec300", 0, 0))
seq[c:c + 300] = e; truth.append((c, c + 300, "xrec_pair", "xrec300", 0, 0))
# write records
bounds = [0] + cuts + [N]
with open(out, "wb") as f:
    for r in range(NREC):
        f.write(b">rec%d\n" % (r + 1))
        s = seq[bounds[r]:bounds[r + 1]]
        for i in range(0, len(s), 80): f.write(bytes(s[i:i + 80]) + b"\n")
with open(out + ".truth.bed", "w") as f:
    for t in sorted(truth):
        r = max(i for i in range(NREC) if bounds[i] <= t[0])
        f.write("rec%d\t%d\t%d\t%s\t%s\t%s\t%s\n" % (r + 1, t[0] - bounds[r], t[1] - bounds[r], t[2], t[3], t[4], t[5]))

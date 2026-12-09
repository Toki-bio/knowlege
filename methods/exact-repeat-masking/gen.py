# toy generator: random DNA with planted repeats at known positions; writes toy.fa (one record, 80-col? no: 1 line) and truth.bed
import random,sys
random.seed(int(sys.argv[2]) if len(sys.argv)>2 else 1)
N=int(float(sys.argv[1])); out=sys.argv[3]
import os
rnd=bytearray(os.urandom(N)); tr=bytes.maketrans(bytes(range(256)),bytes(b"ACGT"[i&3] for i in range(256)))
seq=bytearray(rnd.translate(tr))
def rs(n): return bytearray(os.urandom(n).translate(tr))
def mut(s,rate):
    s=bytearray(s)
    for i in range(len(s)):
        if random.random()<rate: s[i]=random.choice([c for c in b"ACGT" if c!=s[i]])
    return s
truth=[]; used=[]
def place(s,cls,fam):
    L=len(s)
    while True:
        p=random.randrange(0,N-L)
        if all(p+L+50<a or p>b+50 for a,b in used): break
    seq[p:p+L]=s; used.append((p,p+L)); truth.append(("toy",p,p+L,cls,fam))
# tandem arrays: telomere 57kb, 171-bp satellite 200 copies, microsat (CA)n 2kb
place(bytearray(b"TTAGGG"*9500),"tandem","tel57k",)
u=rs(171); place(bytearray(bytes(u)*200),"tandem","sat171x200")
place(bytearray(b"CA"*1000),"tandem","CAn")
u=rs(40); place(mut(bytearray(bytes(u)*100),0.01),"tandem_diverged","min40x100_1pct")
# interspersed exact: 300bp x 1000 copies; 300bp x 10; 2kb x 2 (segdup)
e=rs(300)
for i in range(1000): place(bytearray(e),"disp_exact","E300x1000")
e=rs(300)
for i in range(10): place(bytearray(e),"disp_exact","E300x10")
e=rs(2000)
for i in range(2): place(bytearray(e),"disp_exact","segdup2k_x2")
# near copies 1% mismatch vs consensus
for fam,(n,rate) in {"N1pct_x1000":(1000,0.01),"N1pct_x10":(10,0.01),"N1pct_x2":(2,0.01),"N10pct_x1000":(1000,0.10)}.items():
    c=rs(300)
    for i in range(n): place(mut(c,rate),"disp_near",fam)
open(out,"wb").write(b">toy\n"+bytes(seq)+b"\n")
with open(out+".truth.bed","w") as f:
    for t in sorted(truth,key=lambda x:x[1]): f.write("\t".join(map(str,t))+"\n")

# toy text: random words, planted exact duplicate blocks (known byte ranges) + templated log lines (constant 48-byte prefix)
import random,sys,string
random.seed(5); out=sys.argv[1]; nl=int(sys.argv[2])
A=string.ascii_lowercase
def word(): return "".join(random.choice(A) for _ in range(random.randint(5,11)))
lines=[("u"," ".join(word() for _ in range(9))) for _ in range(nl)]
# exact blocks: 300 blocks of 8 lines, each copied 1-4 more times
for b in range(300):
    blk=[("blk%d"%b," ".join(word() for _ in range(9))) for _ in range(8)]
    for c in range(random.randint(2,5)):
        p=random.randrange(len(lines)); lines[p:p]=blk
# templated lines
for i in range(5000):
    p=random.randrange(len(lines))
    lines.insert(p,("templ","2026-12-09 12:00:00 INFO request handled ok id=%s user=%s"%(word(),word())))
off=0; truth=[]
with open(out,"w",newline="\n") as f:
    for cls,l in lines:
        s=l+"\n"
        f.write(s)
        if cls.startswith("blk"): truth.append(["text",off,off+len(s),"block_exact",cls])
        elif cls=="templ": truth.append(["text",off,off+48,"template_const","templ"])
        off+=len(s)
with open(out+".truth.bed","w") as f:
    for t in truth: f.write("\t".join(map(str,t))+"\n")

"""Brute-force checks for README.md (gap counts of numerical semigroups modulo m).
Semigroups are enumerated from the definition; closure, genus, PF(S) are computed directly."""
import itertools, time
from collections import Counter, defaultdict
T0=time.time(); FAIL=0
def check(name, ok, info=""):
    global FAIL
    if not ok: FAIL+=1
    print(f"[{'ok' if ok else 'FAIL'}] {name} {info} ({time.time()-T0:.1f}s)", flush=True)

GMAX=14
def closed(gaps):
    """complement of the finite set `gaps` in N is closed under addition"""
    if not gaps: return True
    F=max(gaps); els=[x for x in range(1,F+1) if x not in gaps]
    return all(a+b not in gaps for a in els for b in els if a+b<=F)
# enumeration: every S of genus g+1 is S'\{x}, S' = S u {F(S)} of genus g, x > F(S')
levels=[{frozenset()}]
for g in range(GMAX):
    nxt=set()
    for G in levels[-1]:
        F=max(G) if G else 0
        # a removable x is a minimal generator, and those are <= F + multiplicity <= F+g+1 (or 1)
        for x in range(F+1, F+g+3):
            H=G|{x}
            if all((x-a in H) for a in range(1,x)  if a not in H): nxt.add(H)
    levels.append(nxt)
check("genus counts n_g agree with OEIS A007323",
      [len(l) for l in levels]==[1,1,2,4,7,12,23,39,67,118,204,343,592,1001,1693][:GMAX+1])
check("closure from the definition (genus<=9)", all(closed(G) for l in levels[:10] for G in l))

def vec(G,m):
    v=[0]*m
    for x in G: v[x%m]+=1
    return tuple(v)
def inPF(G,m):
    """m is a gap and m+s in S for every s in S\\{0}"""
    if m not in G: return False
    F=max(G); return all(m+s not in G for s in range(1,F+1) if s not in G)
def K(v):
    m=len(v)
    for s in range(1,m):
        for t in range(s,m):
            if s+t<m and v[s]+v[t]<v[s+t]: return False
            if s+t>m and v[s]+v[t]+1<v[s+t-m]: return False
            if s+t==m and v[s]+v[t]<v[0]: return False
    return True
def comps(total,parts):
    if parts==1: yield (total,); return
    for a in range(total+1):
        for r in comps(total-a,parts-1): yield (a,)+r
def compress(v):
    m=len(v); G=set(m*k for k in range(1,v[0]+1))
    for s in range(1,m): G|={s+k*m for k in range(v[s])}
    return frozenset(G)

# Theorem A
okA=okU=okC=okF=True; nv=0
for m in range(1,9):
    top=GMAX if m<=5 else (12 if m<=6 else 10)
    for g in range(top+1):
        real=Counter(vec(G,m) for G in levels[g])
        sol={v for v in comps(g,m) if K(v)}
        nv+=len(sol)
        okA&=(set(real)==sol)
        fixed=[G for G in levels[g] if (m not in G) or inPF(G,m)]
        okU&=(len(fixed)==len(sol) and {vec(G,m) for G in fixed}==sol)
        for G in fixed: okF&=(compress(vec(G,m))==G)
        for v in sol:
            C=compress(v); okC&=(C in levels[g])
check("Thm A: gap vectors = integer solutions of (K1)-(K3), m<=8", okA, f"{nv} vectors")
check("Thm A: exactly one S with m in S u PF(S) per vector", okU)
check("Thm A: compression is a semigroup of the same genus", okC)
check("Thm A: S with m in S u PF(S) are the fixed points", okF)
ok=True
for l in levels[1:]:
    for G in l:
        for m in range(2,13):
            C=compress(vec(G,m)); ok&= max(C)<=max(G)
check("Compression never raises the Frobenius number (m<=12)", ok)

# Theorem B(i),(ii)
ok0=ok1=True; att=defaultdict(int)
for l in levels[1:]:
    for G in l:
        g=len(G)
        for m in range(2,13):
            v=vec(G,m); ok0&=((m+1)*v[0]<=2*g)
            for r in range(1,m):
                e=1 if m%2==0 and r%2==0 else 0
                ok1&=(m*v[r]<=2*(g-v[0])+m-1-r-e)
check(f"Thm B(i): (m+1)n_0<=2g, genus<={GMAX}, m<=12", ok0)
check(f"Thm B(ii): m n_r<=2(g-n_0)+m-1-r-eps, genus<={GMAX}, m<=12", ok1)
# sharpness: explicit families, closure tested from the definition
ok=True; cnt=0
for m in range(2,11):
    for k in (1,2,3):
        G=compress((2*k,)+(k,)*(m-1)); ok&=closed(G) and (m+1)*sum(1 for x in G if x%m==0)==2*len(G)
    for r in range(1,m):
        e=1 if m%2==0 and r%2==0 else 0
        for R in ((5,7,9) if r%2 else (6,8,10)):
            v=[0]*m; v[r]=R
            for s in range(1,m):
                if s==r: continue
                p=r-s if s<r else m+r-s; tot=R if s<r else R-1
                if s==p: v[s]=(tot+1)//2
                else: v[s]=tot//2 if s<p else tot-tot//2
            G=compress(v); cnt+=1
            nr=sum(1 for x in G if x%m==r); n0=sum(1 for x in G if x%m==0)
            ok&=closed(G) and m*nr==2*(len(G)-n0)+m-1-r-e and nr==R
check("Thm B: equality families for every m<=10 and every r", ok, f"{cnt} semigroups")

# Theorem B(iii): integer subadditive functions on Z/m
okI=okE=True
for m in range(2,8):
    V=4 if m<=5 else 2
    fs=[f for f in itertools.product(range(V+1),repeat=m) if any(f) and
        all(f[s]+f[t]>=f[(s+t)%m] for s in range(m) for t in range(s,m))]
    subs=[d for d in range(1,m+1) if m%d==0]              # subgroup dZ/m
    for mask in range(1,1<<m):
        A=[a for a in range(m) if mask>>a&1]
        coset=any(all((a-A[0])%d==0 for a in A) and A[0]%d for d in subs)
        eq=False
        for f in fs:
            d=2*len(A)*sum(f)-m*sum(f[a] for a in A)
            if d<0: okI=False
            if d==0: eq=True
        okE&=(eq==coset)
check("Thm B(iii): f(A)<=2|A|/m, equality iff A in a coset r+H without 0 (m<=7, small values)", okI and okE)
print("FAILURES:",FAIL, f"total {time.time()-T0:.1f}s")

"""Exact finite tests of two-sided compression and neutral determinant transport."""
from collections import deque
from itertools import combinations, permutations, product

def binary_rank(cols):
    pivots = {}
    for v in cols:
        while v and v.bit_length() in pivots:
            v ^= pivots[v.bit_length()]
        if v:
            pivots[v.bit_length()] = v
    return len(pivots)

# n=4, c=1. Fix coordinate 3 in the representative, with the exceptional
# coordinate 0 untouched by each of the two neutral SL_3 groups.
start = {tuple(cols)+(8,) for cols in permutations(range(1,8),3)
         if binary_rank(cols)==3}
seen=set(start)
todo=deque(start)
roots=list(permutations((1,2,3),2))
while todo:
    cols=todo.popleft()
    for i,j in roots:
        left=tuple(v ^ (((v>>j)&1)<<i) for v in cols)
        right=list(cols)
        right[j] ^= right[i]
        for nxt in (left,tuple(right)):
            if nxt not in seen:
                seen.add(nxt)
                todo.append(nxt)
assert len(start)==168 and len(seen)==20160
print("Binary GL4 covered:",len(seen),"matrices from",len(start),"small representatives")

def det(matrix):
    a=[list(row) for row in matrix]
    out=1
    for i in range(len(a)):
        r=next((r for r in range(i,len(a)) if a[r][i]%3),None)
        if r is None:
            return 0
        if r!=i:
            a[i],a[r]=a[r],a[i]
            out=-out
        pivot=a[i][i]%3
        out=out*pivot%3
        for j in range(i+1,len(a)):
            t=a[j][i]*pivot%3
            a[j]=[(v-t*w)%3 for v,w in zip(a[j],a[i])]
    return out

def sym_quotient(cols):
    mons=[(i,j) for i in range(3) for j in range(i,3) if (i,j)!=(0,0)]
    def coeff(i,j,r,s):
        ans=cols[i][r]*cols[j][s]
        if r!=s:
            ans+=cols[i][s]*cols[j][r]
        return ans%3
    return [[coeff(i,j,r,s) for r,s in mons] for i,j in mons]

vectors=[v for v in product(range(3),repeat=3) if any(v)]
SL=0
preserving=0
neutral=set()
signed_on_twist=0
for cols in permutations(vectors,3):
    df=det(cols)
    if df!=1:
        continue
    SL+=1
    if any(cols[0][1:]):
        continue
    preserving+=1
    dh=det(sym_quotient(cols))
    assert dh==1
    for t in (1,2):
        dg=df*t**3%3
        dy=dh*t**5%3
        if (dg,dy)==(1,1):
            neutral.add(cols)
        signed_on_twist += (dg,2*dy%3)==(1,1)
assert signed_on_twist==0 and preserving==len(neutral)
assert SL//len(neutral)==13>=3**2
bad=set()
for i,j in permutations(range(3),2):
    for a in (1,2):
        cols=tuple(tuple(int(r==c)+a*int((r,c)==(i,j)) for r in range(3)) for c in range(3))
        if cols not in neutral:
            bad.add(tuple(sorted((i,j))))
assert bad=={(0,1),(0,2)}
covers=[frozenset(x) for size in range(4) for x in combinations(range(3),size)
        if all(set(x)&set(edge) for edge in bad)]
assert min(covers,key=len)=={0}
print("Ternary SL3:",SL,"neutral:",len(neutral),"ordered orbit:",SL//len(neutral),
      "one exceptional coordinate, zero signed lifts of the reflected target")

def rank3(matrix):
    rows=[list(row) for row in matrix]
    r=0
    for j in range(len(rows[0])):
        pivot=next((i for i in range(r,len(rows)) if rows[i][j]%3),None)
        if pivot is None:
            continue
        rows[r],rows[pivot]=rows[pivot],rows[r]
        scale=pow(rows[r][j]%3,-1,3)
        for i in range(r+1,len(rows)):
            coeff=rows[i][j]*scale
            rows[i]=[(a-coeff*b)%3 for a,b in zip(rows[i],rows[r])]
        r+=1
    return r

# The source indecomposable has two scalar arrows (1,0).
# Ordinary isomorphism to (a,b) means exactly a nonzero and b zero.
for a,b in product(range(3),repeat=2):
    H=[[a,-1],[b,0]]
    K=[[1,-a],[0,-b]]
    aug=[[1,0,1,0],[0,0,-a,-b],[a,-1,0,0],[b,0,0,0]]
    assert rank3(aug)-rank3(H)-rank3(K)==int(a!=0 and b==0)
print("Nine affine-rank tests agree with ordered multiplicity")

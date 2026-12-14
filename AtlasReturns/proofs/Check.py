"""Finite checks of proof deformation matrices. Run with assertions enabled."""
from itertools import combinations, product
from math import comb, lcm, prod
from random import Random


def det(rows):
    if not rows:
        return 1
    if len(rows) == 1:
        return rows[0][0]
    return sum((-1)**i*x*det([row[:i]+row[i+1:] for row in rows[1:]])
               for i,x in enumerate(rows[0]) if x)


def minor(matrix, rows, cols):
    return det([[matrix[i][j] for j in cols] for i in rows])


def audit(matrix, constants, xcount):
    # Columns are ordinary runs, then X_j, then N.
    rows,cols = range(len(matrix)),range(len(matrix[0]))
    nr = len(cols)-xcount-1
    m = [sum(abs(row[j]) for row in matrix) for j in range(nr,len(cols)-1)]
    bound = prod(max(1,k) for k in m)
    cost = sum(abs(v) for v in constants)
    augmented = [r[:-1]+[c] for r,c in zip(matrix,constants)]
    delta,dc = 1,0
    for s in range(1,min(len(rows),len(cols))+1):
        for iset in combinations(rows,s):
            for jset in combinations(cols,s):
                v = abs(minor(augmented,iset,jset))
                if jset[-1]<nr:
                    assert v<=1
                if jset[-1]==cols[-1]:
                    dc=max(dc,v)
                else:
                    delta=max(delta,v)
    assert delta<=bound and dc<=cost*bound
    return delta,dc


def direction(matrix,delta):
    # Enumerate possible cofactor witnesses, with N always last.
    nc = len(matrix[0])
    for s in range(min(nc-1,len(matrix))+1):
        for subset in combinations(range(nc-1),s):
            cols=subset+(nc-1,)
            for rows in combinations(range(len(matrix)),s):
                co=[(-1)**k*minor(matrix,rows,cols[:k]+cols[k+1:]) for k in range(s+1)]
                if co[-1]<0:
                    co=[-x for x in co]
                if not co[-1] or min(co)<0:
                    continue
                if all(sum(r[j]*v for j,v in zip(cols,co))==0 for r in matrix):
                    assert 1<=co[-1]<=delta
                    return co[-1]


rng = Random(477)
directions=bounded=0
for q in range(300):
    # A random feasible integer point, including a possible unanchored component.
    nr=3
    y=[rng.randrange(8) for _ in range(nr+1)]+[rng.randrange(1,9)]
    candidates=[]
    for i,j in product(range(-1,nr),repeat=2):
        if i==j:
            continue
        for label in (None,nr,nr+1):
            r=[0]*(nr+2)
            if i>=0:
                r[i]+=1
            if j>=0:
                r[j]-=1
            if label is not None:
                r[label]-=1
            c=sum(x*z for x,z in zip(r,y))
            if c>=0:
                candidates.append((r,c))
    samples=rng.sample(candidates,min(len(candidates),rng.randrange(2,7)))
    matrix=[r for r,c in samples]
    constants=[c for r,c in samples]
    d,dc=audit(matrix,constants,1)
    witness=direction(matrix,d)
    if witness:
        directions+=1
    else:
        bounded+=1
        assert y[-1]<=dc
assert directions and bounded
print("Random feasible incidence systems, ray and bounded:",directions,bounded)

for m in range(1,6):
    # R_i = R_{i-1} + X, R_0 anchored at zero, R_m = N.
    matrix=[]
    for j in range(m):
        r=[0]*(m+2)
        r[j]=1
        if j:
            r[j-1]=-1
        r[m]=-1
        matrix.append(r)
    matrix.append([0]*(m-1)+[1,0,-1])
    d,dc=audit(matrix,[0]*(m+1),1)
    assert d==m and dc==0 and direction(matrix,d)==m
print("Exact chain periods 1 through 5 passed.")


# Nodes are (run, label, child tuple). This verifies run addition, even
# where a binary term sits just below the inserted root.
def parse_tree(a):
    r,s,cs=a
    return "S("*r+s+("("+",".join(map(parse_tree,cs))+")" if cs else "")+")"*r


def substitute(a,t):
    r,s,cs=a
    if s=="v":
        return (r+t[0],t[1],t[2])
    return (r,s,tuple(substitute(c,t) for c in cs))


# Use the matrix S(S^i v + S^j v) = S(S^i v + S^j v) in postulate 10.
zero=(0,"0",())
x=(0,"x",())
for n in range(21):
    for t in [(n,"0",()),(n,"+",(zero,x))]:
        for left,right in product(range(4),repeat=2):
            lhs=(1,"+",((left,"v",()),(right,"v",())))
            assert parse_tree(substitute(lhs,t))==parse_tree(lhs).replace("v",parse_tree(t))
print("Term substitution checks:",21*2*4**2)

L=1
for d in range(1,257):
    L=lcm(L,d)
    if d&(d-1)==0:
        assert L<=4**d
        if d>1:
            half=lcm(*range(1,d//2+1))
            assert comb(d,d//2)%(L//half)==0
print("Residue estimates through D=256 passed.")

"""Small exact tests for Tensor.md. Run with Python 3 without optimization."""
from itertools import product

def unit(i,n):
    return tuple(int(j==i) for j in range(n))

def outer(x,y):
    return tuple(a*b for a in x for b in y)

def basis(a,b,c):
    # Polynomial a*z^2+b*z+c. Distinguished 0, unit 1, variable 2, slacks 3,4.
    coeff=[{(2,1):1,(1,2):-1},{(2,1):b,(2,2):a,(1,1):c}]
    pairs=[(0,2),(2,0)]+[(i,j) for i,j in product(range(1,5),repeat=2)
                        if max(i,j)>=3 and i!=j]
    parts=[(unit(i,5),unit(j,5)) for i,j in pairs]
    for i,j in product((1,2),repeat=2):
        parts.append((unit(i,5)[:3]+(1,1),
                      unit(j,5)[:3]+tuple(-C.get((i,j),0) for C in coeff)))
    return parts

D=tuple(int(i in (0,1,5)) for i in range(25))

def member(M,a,b,c,p=0):
    v=(M[0]-M[5],M[0]-M[1],M[3],M[4],M[15],M[20],
       M[18]+M[11]-M[7],M[24]+a*M[12]+b*M[11]+c*M[6])
    return all(x%p==0 if p else x==0 for x in v)

def rank(rows,p):
    pivots={}
    for row in rows:
        r=[x%p for x in row]
        for j in range(len(r)):
            h=r[j]
            if not h: continue
            if j not in pivots:
                pivots[j]=[x*pow(h,-1,p)%p for x in r]
                break
            r=[(x-h*y)%p for x,y in zip(r,pivots[j])]
    return len(pivots)

for p in (2,3,5,7):
    for c in range(p):
        chart=[]
        for x,y in product(range(p),repeat=2):
            M=outer((1,1,x,0,0),(1,1,y,0,0))
            if member(M,1,0,c,p):
                chart.append(M)
        assert [M[10] for M in chart]==[v for v in range(p) if (v*v+c)%p==0]
        H=[outer(x,y) for x,y in basis(1,0,c)]
        assert all(member(M,1,0,c,p) for M in H+[D])
        assert rank(H,p)==16 and rank(H+[D],p)==17
        assert rank(H+chart,p)==16+bool(chart)
        if p<=3:
            def members():
                for x in product(range(p),repeat=5):
                    for y in product(range(p),repeat=5):
                        M=outer(x,y)
                        if member(M,1,0,c,p):
                            yield M
            assert rank(members(),p)==16+bool(chart)
print("Finite-field charts and spanning dimensions verified.")

# A quadratic with only the two solutions 1/5 and 1/2.
products=[]
for d,c in [(5,6),(2,1)]:
    M=outer((d,d,1,0,0,1),(d,d,1,0,0,c))
    core=tuple(M[6*i+j] for i,j in product(range(5),repeat=2))
    assert member(core,10,-7,1)
    products.append((M[0],M[-1]))
assert products[0][0]*products[1][1]-products[0][1]*products[1][0]==1
print("Two coprime denominators give a unimodular replacement.")

# Construct the source, the two common maps and the images of private
# coordinates explicitly for z^2 = a. Change a to check source independence.
def maps(z):
    pad=lambda x: x+(0,)*6
    left=[(pad(x),pad(y)) for x,y in basis(1,0,-z*z) if x[0]==0]
    right=[(pad(x),pad(y)) for x,y in basis(1,0,-z*z) if x[0]]
    for i,j in product(range(1,5),range(5,11)):
        left.append((unit(i,11),unit(j,11)))
        right.append((unit(j,11),unit(i,11)))
    A=[unit(i,11) for i in range(1,5)]+[x for x,y in right]
    B=[unit(i,11) for i in range(1,5)]+[y for x,y in left]
    v=pad((1,1,z,0,0))
    A.append(v)
    B.append(v)
    src=[(x[1:5]+(0,)*(len(A)-4),unit(4+j,len(B))) for j,(x,y) in enumerate(left)]
    src+=[(unit(4+j,len(A)),y[1:5]+(0,)*(len(B)-4)) for j,(x,y) in enumerate(right)]
    src.append((unit(len(A)-1,len(A)),unit(len(B)-1,len(B))))
    def apply(cols,vec):
        return tuple(sum(a*b for a,b in zip(row,vec)) for row in zip(*cols))
    assert [(apply(A,x),apply(B,y)) for x,y in src]==left+right+[(v,v)]
    assert all(a in (0,1) for pair in src for vec in pair for a in vec)
    assert member(outer(v[:5],v[:5]),1,0,-z*z)
    assert len(src)==65
    return src

assert maps(-3)==maps(0)==maps(2)
print("Fixed zero-one source and shared maps verified on three integral examples.")

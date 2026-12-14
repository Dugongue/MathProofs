"""Verify the square-root examples in finite fields and factor tables on pivot rows."""
from itertools import product

# F_7 contains roots of every entry on this rectangle. Exhaust all root choices.
def det(a,b,c,d,p):
    return (a*d-b*c)%p

rectangles = 0
assignments = 0
p = 7
for x,y,u,v in product(range(p),repeat=4):
    if x>=y or u>=v:
        continue
    roots=[[r for r in range(p) if r*r%p==(a+b)%p] for a,b in product((x,y),(u,v))]
    if all(roots):
        rectangles+=1
        for z in product(*roots):
            assert det(*z,p)
            assignments+=1
assert rectangles and assignments

# Work over F_2 with all 2x2x2 Boolean tables.
# Extract one slice basis in each mode and reconstruct on their product.
words=list(product(range(2),repeat=3))
def bit(row,w):
    return row[words.index(w)]
def check(row):
    pivot=[]
    active=[]
    for j in range(3):
        slices=[tuple(bit(row,w) for w in words if w[j]==i) for i in (0,1)]
        selected=[]
        for i,s in enumerate(slices):
            if any(s) and s not in [slices[k] for k in selected]:
                selected.append(i)
        pivot.append(selected)
        active.append([[k for k in selected if slices[k]==s] for s in slices])
    for w in words:
        y=sum(bit(row,z) for z in product(*(active[j][i] for j,i in enumerate(w))))%2
        assert bit(row,w)==y
    return max(map(len,pivot))
hist=[0]*3
for row in product(range(2),repeat=8):
    hist[check(row)]+=1
assert hist == [1,27,228]
print("F_7 rectangles and root choices",rectangles,assignments)
print("F_2 tables by largest mode rank",hist)

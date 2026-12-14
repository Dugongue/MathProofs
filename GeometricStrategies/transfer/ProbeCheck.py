"""Probe compression in a small truncated algebra over F_11."""
from itertools import product
from random import Random

p = 11
one = (1,0,0,0)
hidden = (0,0,0,1)
def multiply(a,b):
    return tuple(sum(a[i]*b[j-i] for i in range(j+1))%p for j in range(4))
def evaluation(cols):
    v=one
    for x in cols:
        v=multiply(v,x)
    return v

# Linear solve in the signature space. Store echelon rows paired with lifts.
def reduce_row(row,lift,basis):
    for j,(a,b) in sorted(basis.items()):
        c=row[j]
        row=tuple((x-c*y)%p for x,y in zip(row,a))
        lift=tuple((x-c*y)%p for x,y in zip(lift,b))
    return row,lift

def compress(cols,pi):
    # Mode zero is exceptional. Modes 1 through 4 each supply 1,t plus
    # invisible cubic terms. The probe words span the whole algebra.
    def observe(x):
        return (x[2],)
    def signature(x):
        return tuple(observe(multiply(x,evaluation(z)))[0] for z in
                     product(*[(one,c) for c in cols[:5]]))+pi(x)
    basis={}
    for x in [one]+cols[5:]:
        r,v=reduce_row(signature(x),x,basis)
        if any(r):
            j=next(i for i,a in enumerate(r) if a)
            t=pow(r[j],-1,p)
            basis[j]=(tuple(a*t%p for a in r),tuple(a*t%p for a in v))
    new=cols[:5]
    for x in cols[5:]:
        r,v=reduce_row(signature(x),x,basis)
        assert not any(r)
        y=tuple((a-b)%p for a,b in zip(x,v))
        assert pi(x)==pi(y)
        new.append(y)
    assert len(basis)<=4
    if not pi(hidden):
        assert signature(hidden)==signature((0,0,0,0))
    def table(cs):
        return [observe(evaluation(z)) for z in product(*[(one,c) for c in cs])]
    assert table(cols)==table(new)
    return sum(x!=y for x,y in zip(cols,new))

rng=Random(2819)
changes=[0,0]
for trial in range(20):
    rand=lambda:tuple(rng.randrange(p) for i in range(4))
    cols=[rand()]+[(0,1,0,rng.randrange(p)) for _ in range(4)]+[rand() for _ in range(5)]
    changes[0]+=compress(cols,lambda x:())
    changes[1]+=compress(cols,lambda x:(x[3],))
assert changes[0] and not changes[1]
print("40960 word comparisons. Replaced letters without/with cubic observations:", changes)

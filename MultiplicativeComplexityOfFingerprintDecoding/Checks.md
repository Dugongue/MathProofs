# Finite checks for the elimination and degree arguments

The first test uses all 137 coefficient vectors of weight at most two on the 16 squarefree monomials in four variables. It finds an injective 9-bit remainder map on this family. For each of the 16 truth-table coordinates, the test solves a binary linear system to find the lowest degree of a polynomial matching that coordinate on the occupied fingerprints. All 16 minimum degrees exceed two, and the largest equals four.

The second test enumerates the ordered pairs of AND gates on two data bits and one parameter, with affine gate inputs and possible reuse of the first output. For the 261,120 pairs admitting a data pivot, it compares the surviving signals with those of the original circuit on the reconstructed input. This tests one elimination step.

These examples illustrate the [proof](Proof.md). The asymptotic results rely on the mathematical arguments there. Run the block with Python 3.10 or later and assertions enabled. It uses only the standard library.

```python
"""Finite checks of the two algebraic lemmas in the research note. Python 3.10+, no dependencies."""
from itertools import product

def zeta(x, n):
    # Subset zeta transform over F2 is its own inverse.
    a = [(x >> i) & 1 for i in range(1 << n)]
    for j in range(n):
        for i in range(len(a)):
            if i & (1 << j):
                a[i] ^= a[i ^ (1 << j)]
    return sum(v << i for i,v in enumerate(a))

def rank(rows):
    piv = {}
    for x in rows:
        while x:
            i = x.bit_length() - 1
            if i not in piv:
                piv[i] = x
                break
            x ^= piv[i]
    return len(piv)

def deg_min(table,h):
    # Solve for a polynomial extending a partial table by binary linear algebra.
    for deg in range(h+1):
        cols = [i for i in range(1 << h) if i.bit_count() <= deg]
        rows = [sum(1 << j for j,m in enumerate(cols) if (m & x) == m) for x in table]
        if rank(rows) == rank([r | (y << len(cols)) for r,y in zip(rows,table.values())]):
            return deg

def fingerprint_check():
    # Toy class, all coefficient vectors of weight <=2, d=4. Find an
    # irreducible degree-9 modulus by searching for a primitive X.
    d,h = 4,9
    N = 1<<d
    words = [u for u in range(1<<N) if u.bit_count()<=2]
    for p in range((1<<h)+1, 1<<(h+1), 2):
        x, powers = 1,[]
        for _ in range((1<<h)-1):
            powers.append(x)
            x <<= 1
            if x>>h: x ^= p
        if len(set(powers)) != (1<<h)-1: continue
        def H(u):
            v = 0
            for i in range(N):
                if u>>i & 1: v ^= powers[i]
            return v
        image = {H(u):zeta(u,d) for u in words}
        if len(image) == len(words): break
    else: raise AssertionError('No toy fingerprint found')
    assert all(zeta(zeta(u,d),d)==u for u in range(1<<N))
    assert H(p)==0 and rank(powers[:N])==h
    degrees = [deg_min({b:y>>i&1 for b,y in image.items()},h) for i in range(N)]
    assert min(degrees)>2 and max(degrees)==4
    print(f'{len(words)} words, N={N}, h={h}, modulus={p:#b}, max min extension degree={max(degrees)}')
    print('Truth-table coordinates requiring degree > 2:',sum(t>2 for t in degrees))

# A signal is an affine XOR mask over 1, data, parameters, AND results.
# Substitute a pivot variable XOR the whole chosen input wherever the
# pivot occurs. The chosen AND is then zero. Erase references to it.
def eliminate(gates, out, m, b):
    free = ((1<<m)-1)<<1
    for j,(a,c) in enumerate(gates):
        if not (a|c)&free: continue
        term = a if a&free else c
        bit = (term&free) & -(term&free)
        dest = 1 << (1+m+b+j)
        def sub(u):
            return (u ^ (term if u&bit else 0)) & ~dest
        return [(sub(l),sub(r)) for l,r in gates],sub(out),bit,term
    return None

def evaluate(gates,out,m,b,x,w):
    state = 1 | (x<<1) | (w<<(1+m))
    def val(mask): return (mask&state).bit_count()&1
    for j,(u,v) in enumerate(gates):
        state |= (val(u)&val(v)) << (1+m+b+j)
    return val(out),state

def elimination_check():
    # All 2-AND circuits on 2 data bits and one parameter, up to choices
    # of the final linear combination (checked simultaneously as a basis).
    m,b = 2,1
    cnt=0
    for a,c in product(range(16),repeat=2):
        for u,v in product(range(32),repeat=2):
            gates=[(a,c),(u,v)]
            step=eliminate(gates,0,m,b)
            if step is None: continue
            new,_,pivot,term=step
            j=0 if (a|c)&6 else 1
            for w in (0,1):
                for x in range(4):
                    if (x<<1)&pivot: continue
                    _,after=evaluate(new,0,m,b,x,w)
                    lifted=x | ((pivot>>1)*((after&term).bit_count()&1))
                    _,before=evaluate(gates,0,m,b,lifted,w)
                    assert not (before & (1<<(1+m+b+j)))
                    assert before & ~pivot == after
            cnt+=1
    assert cnt == 261120
    print(f'{cnt} two-AND circuits with a data pivot checked, including earlier parameter-only gates')

if __name__=='__main__':
    fingerprint_check()
    elimination_check()
```

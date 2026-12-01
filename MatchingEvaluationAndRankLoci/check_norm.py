"""Exact controls of trace reconstruction and multiplicative sign equations."""
from itertools import product
from random import Random

from characters import feasible
from check import combine, det, elimination, eye, inverse, multiply, random_matrix


class Field:
    def __init__(self,n):
        self.n = n
        self.one = (1,)+(0,)*(n-1)
        self.zero = (0,)*n
        self.units = list(map(tuple,eye(n)))
        x = self.units[1]
        # Both degrees used in this check are prime. Irreducibility follows
        # from divisibility of X^(3^n)-X and absence of linear factors.
        for seed in range(1,3**n):
            coeff = [(seed//3**j)%3 for j in range(n)]
            if any((r**n+sum(c*r**j for j,c in enumerate(coeff)))%3 == 0 for r in range(3)):
                continue
            self.mod = [(j,c) for j,c in enumerate(coeff) if c]
            if self.pow(x,3**n) == x:
                break
        else:
            raise AssertionError("no irreducible polynomial found")

    def mul(self,a,b):
        n = self.n
        coeff = [0]*(2*n-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b):
                    coeff[i+j] += x*y
        for j in range(2*n-2,n-1,-1):
            v = coeff[j]%3
            if v:
                for i,c in self.mod:
                    coeff[j-n+i] -= c*v
        return tuple(x%3 for x in coeff[:n])

    def pow(self,a,t):
        value = self.one
        while t:
            if t%2:
                value = self.mul(value,a)
            a = self.mul(a,a)
            t //= 2
        return value

    def trace(self,a):
        out = [0]*self.n
        for _ in range(self.n):
            out = [(v+w)%3 for v,w in zip(out,a)]
            a = self.pow(a,3)
        assert not any(out[1:])
        return out[0]


def trace_product(a,b):
    return sum(x*y for row,col in zip(a,zip(*b)) for x,y in zip(row,col))%3


def verify_normalized_product(slices,frame,k):
    n = k.n
    inv_anchor = inverse(slices[0])
    z = [multiply(inv_anchor,m) for m in slices]
    pairs = [[multiply(a,b) for b in z] for a in z]
    gram = [[trace_product(a,b) for b in z] for a in z]
    assert det(gram)
    gi = inverse(gram)
    images = list(map(tuple,zip(*frame)))
    anchor = images[0]
    for i,j in product(range(n),repeat=2):
        trilinear = [2*(trace_product(pairs[i][j],a)+trace_product(pairs[j][i],a))%3 for a in z]
        element = multiply([trilinear],gi)[0]
        hidden = combine(element,images)
        assert k.mul(hidden,anchor) == k.mul(images[i],images[j])


def check_reconstruction():
    k = Field(11)
    n = k.n
    rng = Random(98271)
    frames = [random_matrix(n,s,rng) for s in (2,1,2)]
    a,x,z = [list(zip(*p)) for p in frames]
    # Compute the trace as a linear functional once.
    tr = [k.trace(v) for v in k.units]
    def pairing(v,w):
        return sum(t*c for t,c in zip(tr,k.mul(v,w)))%3
    tensor = []
    for u in a:
        row = []
        for v in x:
            p,q = k.mul(u,v),k.mul(k.pow(u,27),k.pow(v,3))
            uv = [(b+c)%3 for b,c in zip(p,q)]
            row.append([pairing(uv,w) for w in z])
        tensor.append(row)
    for i in range(3):
        pieces = []
        for t in range(n):
            matrix = []
            for j in range(n):
                line = []
                for l in range(n):
                    indices = [0]*3
                    indices[i],indices[(i+1)%3],indices[(i+2)%3] = t,j,l
                    line.append(tensor[indices[0]][indices[1]][indices[2]])
                matrix.append(line)
            pieces.append(matrix)
        verify_normalized_product(pieces,frames[i],k)
        if i == 0:
            from orientation import orientation_scalar
            from check import twist
            initial = orientation_scalar(pieces)
            assert initial == orientation_scalar(pieces,[1]*n)
            for signs in product((1,2),repeat=3):
                changes = [random_matrix(n,s,rng) for s in signs]
                changed = twist(pieces,*changes)
                other = orientation_scalar(changed,[2]+[1]*(n-1))
                assert initial*other%3 == signs[0]*signs[1]*signs[2]%3
            print("11 x 11 x 11: raw Pfaffian readout verified for all eight basis-sign triples with different anchors")
    print("11 x 11 x 11: all 363 basis products reconstructed in three independently mixed raw mode frames")


def check_monomials():
    # Independently brute-force the multiplicative group of F27.
    k = Field(3)
    group = [v for v in product(range(3),repeat=3) if v != k.zero]
    n = len(group)
    rng = Random(802)
    tests = 0
    for nv in (1,2,3):
        for _ in range(8):
            exps = [[rng.randrange(-n,n+1) for _ in range(nv)] for _ in range(nv+2)]
            cache = {(g,x):k.pow(g,x%n) for g in group for row in exps for x in row}
            def evaluate(point,row):
                val = k.one
                for g,x in zip(point,row):
                    val = k.mul(val,cache[g,x])
                return val
            witness = rng.choices(group,k=nv)
            rhs = [evaluate(witness,row) for row in exps]
            for attempt in range(2):
                if attempt:
                    rhs[-1] = k.mul(rhs[-1],(-1%3,0,0))
                brute = any(all(evaluate(point,row)==r for row,r in zip(exps,rhs))
                            for point in product(group,repeat=nv))
                assert feasible(list(zip(exps,rhs)),nv,n,k.one,k.mul,k.pow) == brute
                tests += 1
    print(f"multiplicative solver agrees with exhaustive F27 search on {tests} systems")


def check_twisted_profiles():
    k = Field(11)
    group_order = 3**11-1
    support = {(0,0),(3,1)}
    shifts = [(a,b) for a,b in product(range(11),repeat=2)
              if {((i+a)%11,(j+b)%11) for i,j in support} == support]
    assert shifts == [(0,0)]
    for offset in ((1,1,1),(1,1,2)):
        outcomes = set()
        for signs in product((1,2),repeat=3):
            equations = [([1,1,-1],k.one),([27,3,-1],k.one)]
            for i in range(3):
                exponents = [0,0,0]
                exponents[i] = group_order//2
                rhs = (signs[i]*offset[i]%3,)+(0,)*10
                equations.append((exponents,rhs))
            if feasible(equations,3,group_order,k.one,k.mul,k.pow):
                outcomes.add(signs)
        assert outcomes == {s for s in product((1,2),repeat=3) if s[0]*s[1]*s[2]%3 == offset[2]}
    print("11 x 11 x 11: exact four-element self and reflected sign profiles from monomial elimination")

def check_two_mode():
    from coefficient_profile import two_mode_profile
    from itertools import combinations
    from check import flatten
    n,y = 2,3
    k = Field(n)
    rng = Random(731)
    group = [v for v in product(range(3),repeat=n) if v != k.zero]
    def add(values):
        return tuple(sum(col)%3 for col in zip(*values))
    def evaluation(coefs,u,x):
        scalars = [k.mul(k.pow(u,3**p),k.pow(x,3**q)) for p,q in product(range(n),repeat=2)]
        values = [add([k.mul(a,v[j]) for a,v in zip(scalars,coefs)]) for j in range(y)]
        assert all(not any(v[1:]) for v in values)
        return [v[0] for v in values]
    while True:
        v = [[k.zero]*y for _ in range(n*n)]
        for delta in range(n):
            start = [tuple(rng.randrange(3) for _ in range(n)) for j in range(y)]
            for t in range(n):
                v[((delta+t)%n)*n+t] = [k.pow(a,3**t) for a in start]
        old = [evaluation(v,u,x) for u,x in product(k.units,repeat=2)]
        chosen = next((c for c in combinations(range(n*n),y) if det([old[t] for t in c])),None)
        if chosen:
            break
    w = [[tuple((-x)%3 for x in v0[0])]+v0[1:] for v0 in v]
    # A nontrivial relative Frobenius shift as well as the output reflection.
    w = [w[((p+1)%n)*n+q] for p,q in product(range(n),repeat=2)]
    expected = set()
    old_inverse = inverse([old[t] for t in chosen])
    for i,j in product(range(n),repeat=2):
        for a,b in product(group,repeat=2):
            f = [k.mul(a,k.pow(u,3**i)) for u in k.units]
            g = [k.mul(b,k.pow(x,3**j)) for x in k.units]
            new = [evaluation(w,u,x) for u,x in product(f,g)]
            h_transpose = multiply(old_inverse,[new[t] for t in chosen])
            if det(h_transpose) and multiply(old,h_transpose) == new:
                expected.add((det(f),det(g),det(h_transpose)))
    assert expected and expected == two_mode_profile(v,w,k)
    print(f"two-mode coefficient solver: full profile of size {len(expected)} agrees with all 256 semilinear input pairs; output dimension is three")


if __name__ == "__main__":
    check_reconstruction()
    check_monomials()
    check_twisted_profiles()
    check_two_mode()

from itertools import product
from random import Random
from check import frame
from flag_signs import signs
from linear3 import combine, det, eye, inverse
from path_signs import OutsideClass


def staircase(widths):
    levels = [i for i,n in enumerate(widths) for _ in range(n)]
    pairs = [(i,j) for i,a in enumerate(levels) for j,b in enumerate(levels)
             if a+b >= len(widths)-1]
    basis = eye(len(pairs))
    indices = {pair:k for k,pair in enumerate(pairs)}
    return [[basis[indices[i,j]] if (i,j) in indices else [0]*len(pairs)
             for j in range(len(levels))] for i in range(len(levels))]


def reframe(t, f, g, h):
    columns = [z for row in t for z in row]
    return [[combine(combine([a*b % 3 for a in x for b in y],columns),h)
             for y in inverse(g)] for x in inverse(f)]


def exhaustive():
    gl = [[[a,b],[c,d]] for a,b,c,d in product(range(3), repeat=4) if (a*d-b*c) % 3]
    checks = 0
    for t in (staircase([1,1]), staircase([2]), [[[1],[0]],[[0],[0]]]):
        products = sum(t,[])
        n = len(products[0])
        direct = set()
        for f,g in product(gl,repeat=2):
            images = [combine([a*b % 3 for a in x for b in y],products) for x,y in product(f,g)]
            h = [images[products.index(v)] for v in eye(n)]
            if det(h) and all(combine(z,h) == w for z,w in zip(products,images)):
                direct.add((det(f),det(g),det(h)))
            checks += 1
        assert signs(t,t) == direct
    return checks


if __name__ == "__main__":
    rng = Random(613)
    for levels in (1,2,3,4):
        t = staircase([2]*(levels-1)+[1])
        so = signs(t,t)
        assert so == {s for s in product((1,2),repeat=3) if s[0]*s[1]*s[2] % 3 == 1}
        maps = [frame(w,rng) for w in (len(t),len(t[0]),len(t[0][0]))]
        assert signs(t,reframe(t,*maps)) == {
            tuple(a*det(g) % 3 for a,g in zip(s,maps)) for s in so}
    bad = [[[1],[0]],[[0],[1]]]
    try:
        signs(bad,bad)
    except OutsideClass:
        pass
    else:
        raise AssertionError("the scalar idealizer of a nonsingular pairing passed")
    print(f"Four staircase sizes and random independent frames passed; {exhaustive()} input-map pairs checked.")

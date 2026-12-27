"""Check the trigonometric identity as an exact Laurent polynomial."""
from itertools import product

# Formal variables Y=exp(i*pi/8), X=exp(i*z), with Y**8=-1.
def merge(*parts):
    out = {}
    for a in parts:
        for k,v in a.items():
            out[k] = out.get(k,0)+v
    return {k:v for k,v in out.items() if v}


def mul(a,b):
    return merge(*[{((x+u)%8,y+v): i*j*(-1 if ((x+u)//8)%2 else 1)}
                    for (x,y),i in a.items() for (u,v),j in b.items()])


def term(a,b=0):
    return {(a%8,b): -1 if (a//8)%2 else 1}


def neg(p):
    return {k:-v for k,v in p.items()}


def sine(a,b):
    # Twice i times the sine
    return merge(term(a,b),neg(term(-a,-b)))


def check():
    D = mul(sine(10,1),sine(5,-1))
    W1 = mul(sine(5,1),sine(10,-1))
    W2 = mul(sine(15,1),sine(0,-1))
    V = mul(sine(5,1),sine(0,-1))
    factor = merge(term(0),term(2),term(-2))
    assert D==merge(W1,W2,mul(factor,V))
    print("Laurent coefficient identity verified")


def bridges():
    blocks = ["E","EN","ES","ENN","ESS","EENWNE"]
    seen = set()
    for count in range(1,6):
        for parts in product(blocks, repeat=count):
            word = ''.join(parts)
            assert word not in seen
            seen.add(word)
            path = {0j}
            point = 0j
            lines = {}
            for letter in word:
                new = point+dict(E=1,N=1j,S=-1j,W=-1)[letter]
                assert new not in path
                path.add(new)
                if point.real!=new.real:
                    l = min(point.real,new.real)
                    lines[l] = lines.get(l,0)+1
                point = new
            assert sum(v==1 for v in lines.values())==count
    print("Unique bridge concatenations",len(seen))


if __name__=="__main__":
    check()
    bridges()

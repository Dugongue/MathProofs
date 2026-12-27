"""Test the scalar tensor operations on small arrays."""
from itertools import product
from math import prod


def geom(x, n):
    return (x**n-1)//(x-1)


def index_sum(x, n):
    return ((n-1)*x**(n+1)-n*x**n+x)//(x-1)**2


def test(dims):
    volume = prod(dims)
    B = 2**(16*volume)
    strides = [prod(dims[:i]) for i in range(len(dims))]
    cells = [tuple(j//s % l for s,l in zip(strides,dims)) for j in range(volume)]
    def pack(values):
        return sum(value*B**i for i,value in enumerate(values))
    R = geom(B, volume)
    assert R == prod(geom(B**s,l) for s,l in zip(strides,dims))
    A = pack(sum((i+1)*v for i,v in enumerate(c)) for c in cells)
    for i,(s,l) in enumerate(zip(strides,dims)):
        g = geom(B**s,l)
        R0 = R//g
        assert R0*index_sum(B**s,l)==pack(c[i] for c in cells)
        result = (((A*g)//B**(s*(l-1))) & ((B-1)*R0))*g
        ref = [sum(sum((j+1)*v for j,v in enumerate(c[:i]+(t,)+c[i+1:]))
                   for t in range(l)) for c in cells]
        assert result == pack(ref)
    coef = tuple(range(len(dims)))
    mask = 2*prod(geom(B**s * 2**a,l) for s,a,l in zip(strides,coef,dims))
    Z = B//2
    hit = (((Z-1)*R+(mask & A)) & (Z*R))//Z
    assert hit == pack((sum((j+1)*v for j,v in enumerate(c)) >>
                        (1+sum(a*b for a,b in zip(c,coef)))) & 1 for c in cells)


if __name__=="__main__":
    for dims in product((1,2,3),repeat=3):
        test(dims)
    print("27 packed tensor shapes passed")

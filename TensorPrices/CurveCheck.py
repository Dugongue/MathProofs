"""Direct point counts for the sharp Stepanov example. No floating point."""
from BinaryCatalysts import Field


def example(n):
    F = Field(n)
    elements = range(F.q)
    square = lambda a: F.mul(a, a)
    # Embed the fixed field by sending its generator to a root in this field.
    a = next(x for x in elements if square(square(x)) ^ x ^ 1 == 0)
    c = F.mul(a, square(a))
    xs = {x:F.mul(square(x), x) ^ c for x in elements}
    ys = {y:square(y) ^ y for y in elements}
    # The homogenized equation has just [0:1:0] at infinity.
    points = [(x,y) for x in elements for y in elements if xs[x] == ys[y]]
    return 1+len(points),a,c


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    small = example(4)
    large = example(8)
    print("Point count, generator, constant in each power basis",small,large)
    assert small[0] == 25 and large[0] == 225
    for r in range(4,301):
        d,e,m = r*r-r+1,r,r-1
        assert d < r*r and d*e-m*(d+e)==1
        assert (d+r*r*e)//m == (r+1)**2
    print("Configuration thresholds 25 and 26 have least degrees 1 and 2.")

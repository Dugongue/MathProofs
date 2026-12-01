"""Exact small-field controls for norm-minus-one and adjoint isometry."""
from itertools import product


def norm_control(p):
    w = next(x for x in range(1,p) if pow(x,(p-1)//2,p)==p-1)
    if p % 4 == 1:
        c = pow(w,(p-1)//4,p)
        assert c*c % p == p-1
        return

    def sqrt_base(a):
        s = pow(a,(p+1)//4,p)
        assert s*s % p == a
        return s

    def sqrt(a,b):
        if not b:
            if a and pow(a,(p-1)//2,p)==p-1:
                return 0, sqrt_base(-a % p)
            return sqrt_base(a), 0
        s = sqrt_base((a*a+b*b) % p)
        c = (a+s)*pow(2,-1,p) % p
        if pow(c,(p-1)//2,p)!=1:
            c = (a-s)*pow(2,-1,p) % p
        r = sqrt_base(c)
        return r, b*pow(2*r,-1,p) % p

    for a,b in product(range(p),repeat=2):
        x,y = sqrt((a*a-b*b) % p, 2*a*b % p)
        assert (x*x-y*y) % p == (a*a-b*b) % p
        assert 2*x*y % p == 2*a*b % p
    e = p+1
    a,b = p-1,0
    while e % 2 == 0:
        a,b = sqrt(a,b)
        e //= 2
    assert (a*a+b*b) % p == p-1


def matrix(rows):
    return tuple(tuple(row) for row in rows)


def transpose(a):
    return matrix(zip(*a))


def mm(a,b):
    return matrix([[(sum(x*y for x,y in zip(row,col))) % 3 for col in zip(*b)] for row in a])


def adjoint_control():
    all_matrices = [((a,b),(c,d)) for a,b,c,d in product(range(3),repeat=4)]
    identity = ((1,0),(0,1))
    inverses = {a:b for a,b in product(all_matrices,repeat=2) if mm(a,b)==identity}
    for form in all_matrices:
        obtained = {a for a,b in inverses.items() if
                    mm(transpose(a),form)==mm(form,b) and mm(transpose(b),form)==mm(form,a)}
        exact = {a for a in inverses if mm(mm(transpose(a),form),a)==form}
        assert obtained == exact


if __name__ == "__main__":
    primes = [3,5,7,11,13,17,19,23,29,31,41,47,79,127]
    for p in primes:
        norm_control(p)
    adjoint_control()
    print(f"Norm-minus-one passed over {len(primes)} prime base fields.")
    print("Adjoint unitary description agreed for all 81 two-dimensional ternary forms.")

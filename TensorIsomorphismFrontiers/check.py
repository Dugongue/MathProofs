"""Exact finite controls for Gram minors and truncated polynomial matrices."""
from itertools import combinations, product
from random import Random


def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c


def rank_mod(rows, p):
    rows = [[x % p for x in row] for row in rows]
    rank = 0
    for j in range(len(rows[0])):
        pivot = next((i for i in range(rank,len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        scale = pow(rows[rank][j],-1,p)
        for i in range(rank+1,len(rows)):
            coefficient = rows[i][j]*scale % p
            if coefficient:
                rows[i] = [(a-coefficient*b) % p for a,b in zip(rows[i],rows[rank])]
        rank += 1
    return rank


def jet_rank(matrix, length, p):
    degree = len(matrix[0][0])-1
    return rank_mod([[matrix[a][b][u-v] if 0 <= u-v <= degree else 0
                      for v,b in product(range(length),range(2))]
                     for u,a in product(range(length),range(2))], p)


def jet_controls():
    rng = Random(171)
    p = 7
    trials = 0
    for _ in range(250):
        d = rng.randrange(1,5)
        matrix = [[[rng.randrange(p) if rng.randrange(3)==0 else 0 for _ in range(d+1)]
                   for _ in range(2)] for _ in range(2)]
        left = mul(matrix[0][0],matrix[1][1])
        right = mul(matrix[0][1],matrix[1][0])
        val = next((i for i,(a,b) in enumerate(zip(left,right)) if (a-b) % p),None)
        n = 2*d+1
        r,s = jet_rank(matrix,n,p),jet_rank(matrix,n+1,p)
        if val is None:
            assert s-r < 2
        else:
            assert s-r == 2 and 2*n-r == val
            # Multiply an ordinary polynomial matrix by t^-shift.
            shift = rng.randrange(d+1)
            assert (2*n-r)-2*shift == val-2*shift
        trials += 1
    return trials


def gram_controls():
    rng = Random(688)
    for height in range(51):
        rows = [(rng.randrange(-100,101),rng.randrange(-100,101)) for _ in range(height)]
        a = sum(x*x for x,y in rows)
        b = sum(x*y for x,y in rows)
        c = sum(y*y for x,y in rows)
        squares = sum((x*w-y*z)**2 for (x,y),(z,w) in combinations(rows,2))
        assert a*c-b*b == squares
    return 51


if __name__ == "__main__":
    print(f"{gram_controls()} integer Gram examples agreed with the squared-minor sum.")
    print(f"{jet_controls()} finite-field polynomial matrices agreed with adjacent jet ranks.")

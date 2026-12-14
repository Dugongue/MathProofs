"""Exact tests of the deterministic matching inequality. Python 3.10+, assertions enabled."""
from fractions import Fraction as Q
from itertools import product, combinations
from math import prod
from random import Random

# Relabel the current perfect matching to the diagonal. Each entry is
# 0 for absent, 1 for ordinary, and 2 for dangerous for a fixed y.
def check(n, matrix, eps, steps):
    N = n*n
    swaps = [(i,j) for i,j in combinations(range(n),2)
             if matrix[n*i+j] and matrix[n*j+i]]
    degrees = [sum(k in pair for pair in swaps) for k in range(n)]
    if not all(degrees):
        return 0
    c = 1 + eps
    beta = 1 - 6*eps
    counts = [matrix[n*j:n*(j+1)].count(2) for j in range(n)]
    def evaluate(z, first=None, second=None):
        def target(j):
            if j == first:
                return second
            if j == second:
                return first
            return j
        return prod(1+z[j] for j in range(n) if matrix[n*j+target(j)] == 2)
    # The actual number of legal swaps is an admissible d_j.
    decay = [1-beta*d/N for d in degrees]
    for s in steps:
        z = [eps*r**s for r in decay]
        Z = [eps*r**(s+1) for r in decay]
        U = sum(t*m for t,m in zip(z,counts))/N
        lazy_sum = (N-len(swaps))*evaluate(z)
        lazy_sum += sum(evaluate(z,i,j) for i,j in swaps)
        assert (1-c*U)*lazy_sum <= N*evaluate(Z)
    return len(steps)

def run():
    exact = 0
    for M in product(*[(1,2) if k%4==0 else (0,1,2) for k in range(9)]):
        exact += check(3,M,Q(1,25),(0,1,8))
    rng = Random(271828)
    sampled = 0
    for n in range(4,9):
        for _ in range(30):
            M = [rng.choice((1,2) if k%(n+1)==0 else (0,1,2,2)) for k in range(n*n)]
            sampled += check(n,M,Q(1,rng.choice([21,25,50])),(0,n,n*n-1))
    assert exact and sampled
    print('Order-three inequalities checked:',exact)
    print('Larger sample inequalities checked:',sampled)

if __name__ == '__main__':
    run()

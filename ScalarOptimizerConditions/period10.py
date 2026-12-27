"""Rational sine test and combinatorial checks for alternating profiles."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import combinations, product


def multiply(left, right):
    answer = {}
    for i, x in left.items():
        for j, y in right.items():
            answer[i+j] = answer.get(i+j, 0) + x*y
    return answer


p = {1:F("0.94259"), 3:F("0.13954"), 7:F("0.00472"), 11:F("0.00013")}
x = {0:F(1)}
sine = {}
for k in range(1,20):
    x = multiply(x,p)
    if k%2:
        for i, y in x.items():
            sine[i] = sine.get(i,0) + (-1)**(k//2)*y/factorial(k)
bound = sum(map(abs,sine.values())) + 2*sum(p.values())**21/factorial(21)
assert sum(p.values()) < F(3,2)
assert bound < F("0.99997")
lower = 2*p[1]*113/355
assert lower > F("0.60007")
assert F("0.60007")*F("0.94") > F(1000,1773)
print("Sine bound and scalar factor", float(bound), float(lower))

for n in product(range(7),repeat=3):
    group = [i for i in range(3) for _ in range(n[i])]
    triples = list(combinations(group,3))
    for i in range(3):
        assert triples.count((i,i,i)) == comb(n[i],3)
        for j in range(3):
            if i != j:
                assert triples.count(tuple(sorted((i,i,j)))) == comb(n[i],2)*n[j]
    assert triples.count((0,1,2)) == n[0]*n[1]*n[2]
    if len(group)%2:
        assert len(triples)%2 == (len(group)//2)%2
print("343 coordinate multiplicity checks passed")

"""Lee-ball packing obstruction from two exterior shells."""
from fractions import Fraction
from math import comb
import arithmetic


def solve(spec):
    """Is a tiling containing this radius ruled out by the facet theorem?"""
    if type(spec) is not dict or set(spec) not in (
        {"n","radius","minimum"}, {"n","radius","minimum","maximum"}):
        raise ValueError("expected n, radius, minimum and optional maximum")
    n,r,m = (spec[key] for key in ("n","radius","minimum"))
    M = spec.get("maximum")
    if (not all(type(x) is int for x in spec.values())
            or n<3 or r<m or m<1 or (M is not None and M<r)):
        raise ValueError("invalid dimension or radius range")
    if m<n-1 or r<2*n-1:
        return {"answer":False}
    # t is a potential adjoining radius after the exceptional case is removed.
    cutoff = n*(r-n+2)-r-1
    constraints = ["and",[">=",{"t":1},max(n,m)],[">=",{"t":1},cutoff]]
    if M is not None:
        constraints.append(["<=",{"t":1},M])
    def possible(rows):
        question = {"kind":"arithmetic","prefix":[["exists","t"]],"formula":rows}
        result = arithmetic.solve(question)
        if not arithmetic.verify(question,result):
            raise ArithmeticError("invalid projection certificate")
        return result["answer"]
    one = not possible(constraints)
    if possible(constraints+[["<=",{"t":n-1},r+1+n*(n-2)]]):
        raise ArithmeticError("reverse bound failed")
    result = {"answer":True,"first_bound":cutoff,"one_step":one}
    if one:
        V = sum((1<<j)*comb(n,j)*comb(r,j) for j in range(n+1))
        gap = Fraction(1<<n, (1<<n)+2*n*(n+1)*V)
        result["uniform_gap"] = [gap.numerator,gap.denominator]
    if M is not None:
        result["hole_distance"] = r+2 if one else r+2*M+3
    return result

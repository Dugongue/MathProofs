"""Necessary block interval for a repeated Markov maximum."""
from bisect import bisect_left
import arithmetic


def _blocks(n):
    result = []
    p = 3
    while p*p <= n:
        block = 1
        while n % p == 0:
            n //= p
            block *= p
        if block > 1:
            result.append(block)
        p += 2
    if n > 1:
        result.append(n)
    return result


def _products(blocks):
    out = [1]
    for b in blocks:
        out += [b*x for x in out]
    return sorted(out)


def solve(spec):
    """True certifies at most one sorted triple. False is inconclusive."""
    if (type(spec) is not dict or set(spec)!={"maximum"}
            or type(spec["maximum"]) is not int or spec["maximum"] < 1):
        raise ValueError("expected a positive integer maximum")
    m = spec["maximum"]
    if m%4 == 0 or m%3 == 0:
        return {"answer":True,"reason":"impossible coordinate"}
    n = m if m%2 else m//2
    low,high = 0,m+1
    rhs = (3*m)**70
    while high-low>1:
        t = (low+high)//2
        if (t**239 << 49)>rhs:
            high = t
        else:
            low = t
    question = dict(kind="arithmetic",prefix=[["exists","d"]],
                    formula=["and",[">=",{"d":1},high],["<=",{"d":high},n]])
    trace = arithmetic.solve(question)
    if not arithmetic.verify(question,trace):
        raise ArithmeticError("bad projection")
    out = {"answer":True,"minimum":high}
    if not trace["answer"]:
        return out
    blocks = _blocks(n)
    out["blocks"] = blocks
    right = _products(blocks[::2])
    for a in _products(blocks[1::2]):
        i = bisect_left(right,(high+a-1)//a)
        if i<len(right) and high*a*right[i] <= n:
            d = a*right[i]
            out.update(answer=False,split=[d,n//d])
            break
    return out

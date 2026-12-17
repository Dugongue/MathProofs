"""Find full-query lower bounds by grouping cuts of a path."""
from collections import Counter
from itertools import combinations, product, accumulate
from math import factorial, prod, comb
import graphs


def require(x):
    if not x:
        raise ValueError("expected positive integer component sizes and valid cut data")


def shape(a):
    return tuple(sorted(a, reverse=True))


def splits(n, cuts):
    a = [0] + list(cuts) + [n]
    return shape(y-x for x,y in zip(a,a[1:]))


def merges(s):
    for i,j in combinations(range(len(s)),2):
        yield shape([s[i]+s[j]] + [x for h,x in enumerate(s) if h not in (i,j)])


def predicate(n, forbidden, threshold):
    require(type(forbidden) is list and type(threshold) is int and 2 <= threshold <= n+1)
    minimal = set()
    for row in forbidden:
        require(type(row) is list and all(type(x) is int and x>0 for x in row)
                and sum(row)==n)
        minimal.add(shape(row))
    if minimal:
        todo = list(minimal)
        while todo:
            for t in merges(todo.pop()):
                if t not in minimal:
                    minimal.add(t)
                    todo.append(t)
    return lambda s:s[0]>=threshold or s in minimal


def find(n, cuts, positive):
    # Each group has a distinguished cut. No positive cut set can be rainbow.
    d = len(cuts)
    fixed = dict(zip(cuts, range(d)))
    other = [i for i in range(1,n) if i not in fixed]
    rules = []
    for c in combinations(range(1,n),d):
        if not positive(splits(n,c)):
            continue
        scope = [other.index(i) for i in c if i not in fixed]
        seen = {fixed[i] for i in c if i in fixed}
        allowed = [list(v) for v in product(range(d),repeat=len(scope))
                   if len(seen.union(v)) < d]
        rules.append(dict(scope=scope,allowed=allowed))
    task = dict(kind="graphs", domains=[d]*len(other),constraints=rules)
    out = graphs.solve(task)
    if not graphs.verify(task,out):
        raise ArithmeticError("cut coloring certificate failed")
    if not out["answer"]:
        return None
    fixed.update(zip(other,out["certificate"]["witness"]))
    return [fixed[i] for i in range(1,n)]


def solve(spec):
    require(set(spec) <= {"parts","threshold","forbidden","groups"})
    parts = spec["parts"]
    require(type(parts) is list and len(parts)>=2 and
            all(type(x) is int and x>0 for x in parts))
    n,k = sum(parts),len(parts)
    require(n>k)
    threshold = spec.get("threshold",n+1)
    positive = predicate(n,spec.get("forbidden",[]),threshold)
    cuts = list(accumulate(parts))[:-1]
    lam = shape(parts)
    if positive(lam) or not all(positive(t) for t in merges(lam)):
        return dict(answer=False, reason="boundary condition fails")
    groups = spec.get("groups")
    equal = len(set(parts))==1 and k%2==0 and threshold==2*parts[0] and not spec.get("forbidden")
    if "groups" not in spec:
        if equal:
            groups = [2*(i//threshold) if i%threshold else 2*(i//threshold)-1
                      for i in range(1,n)]
        else:
            groups = find(n,cuts,positive)
        if groups is None:
            return dict(answer=False,reason="no cut grouping")
    require(type(groups) is list and len(groups)==n-1 and
            all(type(x) is int and 0<=x<k-1 for x in groups) and
            len({groups[i-1] for i in cuts})==k-1)
    if equal and groups == [2*(i//threshold) if i%threshold else 2*(i//threshold)-1
                            for i in range(1,n)]:
        hits = 1
    else:
        hits = 0
        domains = [[i+1 for i,g in enumerate(groups) if g==j] for j in range(k-1)]
        for c in product(*domains):
            t = splits(n,sorted(c))
            if positive(t):
                return dict(answer=False, reason="positive transversal")
            hits += t==lam
    multiplicity = prod(factorial(m) for m in Counter(parts).values())
    partitions = factorial(n)//(prod(factorial(x) for x in parts)*multiplicity)
    rank = (partitions*prod(factorial(x-1) for x in parts)+hits-1)//hits
    return dict(answer=True, groups=groups, hits=hits, rank=rank,
                edges=n-k, queries=comb(n,2))

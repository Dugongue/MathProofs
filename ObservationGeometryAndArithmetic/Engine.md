# Two integrations with the Universal Engine

These examples use the Python implementation in *EngineArithmetic*, including its geometry parser, module registry and graph solver. Use Python 3.11 or later with SymPy installed. Save the four Python blocks under their indicated filenames together in one folder and make the existing EngineArithmetic directory importable, for example by placing the scripts alongside engine.py. Use normal Python execution with assertions enabled.

## Recovering square bases

[Hidden symmetric slices](TensorRecovery.md) gives the mathematical background. The implementation searches for a rational square basis in degree two. Supply the usual geometry data with kind set to \`hidden_squares\`. The slices must be independent symmetric matrices with integer or rational-string entries. The field can be real or complex and power is a positive integer. Registration adds a dispatch key for this process.

The search computes the infinitesimal stabilizer, lifts candidates for its central quotient, and tries split characteristic polynomials. The verifier needs none of these steps. It checks that the proposed squares are independent and span the input slice space, using exact arithmetic. Thus the flattening lower bound is attained both exactly and in border rank, including on every grouped power. A failed search gives no lower bound beyond the flattening. Rating runs discovery and can be expensive.

### hidden_squares.py

~~~python
"""Exact positive certificates for symmetric slice thresholds in EngineArithmetic."""
import json
import sys
from fractions import Fraction
from functools import lru_cache
from itertools import combinations
from sympy import Matrix, eye, zeros, Rational
import geometry


def column(x):
    return x.reshape(x.rows*x.cols, 1)


def inputs(task):
    if task.get("kind") != "hidden_squares":
        raise ValueError("wrong kind")
    n, r, rows, field = geometry._parse(dict(task, kind="geometry"))
    def entry(row, i, j):
        a = row.get((min(i, j), max(i, j)), Fraction(0))
        return Rational(a.numerator, a.denominator)
    return n, r, [Matrix(n, n, lambda i,j: entry(row,i,j)) for row in rows]


def verify(task, proof):
    """Checks equality of spans directly. No spectral computations."""
    try:
        n, r, slices = inputs(task)
        if set(proof) != {"answer","vectors"} or proof["answer"] is not True:
            return False
        vs = proof["vectors"]
        if type(vs) is not list or len(vs) != r:
            return False
        squares = []
        for v in vs:
            if type(v) is not list or len(v) != n or any(type(a) is not str for a in v):
                return False
            x = Matrix([Rational(Fraction(a)) for a in v])
            squares.append(column(x*x.T))
        B = Matrix.hstack(*squares)
        return B.rank() == r and B.row_join(Matrix.hstack(*map(column,slices))).rank() == r
    except (ValueError, TypeError, KeyError, ArithmeticError, AttributeError):
        return False


@lru_cache(maxsize=8)
def recover(encoded):
    task = json.loads(encoded)
    n, r, slices = inputs(task)
    S = Matrix.hstack(*map(column,slices))
    kernel = S.T.nullspace()
    if not kernel:
        basis = eye(n)
    else:
        ann = Matrix.hstack(*kernel).T
        def conditions(X):
            return column(ann * Matrix.hstack(*[column(X*M+M*X.T) for M in slices]))
        units = eye(n*n)
        eq = Matrix.hstack(*[conditions(units[:,i].reshape(n,n)) for i in range(n*n)])
        A = [v.reshape(n,n) for v in eq.nullspace()]
        cols = Matrix.hstack(*map(column,A))
        pair = Matrix.hstack(*[column(a.T) for a in A]).T
        gram = pair*cols
        W = Matrix.vstack(*[pair*Matrix.hstack(*[column(a*b-b*a) for b in A]) for a in A])
        lift = Matrix.hstack(*W.nullspace())
        C = cols*lift[:,list((gram*lift).rref()[1])]
        m = C.cols
        if not 1 <= m <= n:
            return None
        for t in range((m-1)*m*(m-1)//2+1):
            X = (C*Matrix([t**i for i in range(m)])).reshape(n,n)
            factors = X.charpoly().as_poly().factor_list()[1]
            if len(factors) != m or any(f.degree()!=1 for f,_ in factors):
                continue
            roots = [-f.nth(0)/f.nth(1) for f,_ in factors]
            basis = Matrix.hstack(*[v for z in roots for v in ((X-z*eye(n))**n).nullspace()])
            break
        else:
            return None
    U = basis.inv()
    R = Matrix.hstack(*[column(U*M*U.T) for M in slices])
    support = [(i,j) for i in range(n) for j in range(i,n) if R[i*n+j,:] != zeros(1,r)]
    if len(support) != r or any((i,i) not in support or (j,j) not in support for i,j in support):
        return None
    vs = [[str(a) for a in (basis[:,i]+basis[:,j])] for i,j in support]
    proof = {"answer": True, "vectors": vs}
    return json.dumps(proof) if verify(task, proof) else None


def solve(task):
    raw = recover(json.dumps(task, sort_keys=True, allow_nan=False))
    return json.loads(raw) if raw else None


def recognizes(task):
    try:
        return solve(task) is not None
    except (ValueError, TypeError, KeyError, ArithmeticError, AttributeError):
        return False


def bounds(task):
    n, r, _ = inputs(task)
    return dict(law="rational square basis", matrix_side=n, single_copy_threshold=r,
                uniform_over_positive_powers=True)


def register(engine):
    engine.MODULES["hidden_squares"] = sys.modules[__name__]
~~~

Run \`python replay_engine.py\`. The test uses every simple graph on three and four labelled vertices, adds all loops, then mixes both coordinates and slices with dense invertible matrices. It checks power seven. Expect 8 and 64 successes, rejection of the same number of corrupted certificates, and two abstentions.

### replay_engine.py

~~~python
from itertools import combinations
from copy import deepcopy
from sympy import Matrix
import engine, hidden_squares as h
h.register(engine)
for n in (3,4):
    edges = list(combinations(range(n),2))
    passed = 0
    for mask in range(1 << len(edges)):
        Q = Matrix(n,n,lambda i,j:(i+1)**j)
        xs = [Q[:,i] for i in range(n)] + [Q[:,i]+Q[:,j] for k,(i,j) in enumerate(edges) if mask>>k&1]
        r = len(xs)
        S = Matrix.hstack(*[h.column(x*x.T) for x in xs])*Matrix(r,r,lambda i,j:(i+1)**j)
        task = dict(kind="hidden_squares",power=7,field="real",
                    slices=[[[int(v) for v in row] for row in S[:,i].reshape(n,n).tolist()] for i in range(r)])
        assert engine.rate(task)["rating"]=="guaranteed"
        proof=engine.solve(task)
        assert proof["answer"] and engine.verify(task,proof)
        bad=deepcopy(proof)
        bad["evidence"]["test"]["vectors"][0]=["0"]*n
        assert not engine.verify(task,bad)
        passed+=1
    print(n,passed)
assert not h.recognizes({"kind":"hidden_squares","slices":[[[1,0],[0,1]]]})
assert not h.recognizes({"kind":"hidden_squares","slices":[[[1,0],[0,-1]],[[0,1],[1,0]]]})
print("passed")
~~~

Run \`python prior.py\` for the 1,632 cases with elementary shears and optional slice mixing. The script uses three worker processes.

### prior.py

~~~python
from itertools import combinations,permutations
from multiprocessing import Pool
def check(pair):
    import engine, hidden_squares as h
    h.register(engine)
    n,mask=pair
    E=list(combinations(range(n),2))
    total=0
    for i,j in permutations(range(n),2):
        v=[[int(a==b) for b in range(n)] for a in range(n)]
        v[i][j]=1
        v.extend([[x+y for x,y in zip(v[a],v[b])] for l,(a,b) in enumerate(E) if mask>>l&1])
        s=[[[x*y for y in u] for x in u] for u in v]
        for mixed in (False,True):
            if mixed:
                for z in range(1,len(s)):
                    s[z]=[[x+y for x,y in zip(a,b)] for a,b in zip(s[0],s[z])]
            t=dict(kind="hidden_squares",field="real",slices=s)
            proof=engine.solve(t)
            assert proof["answer"] and engine.verify(t,proof)
            total+=1
    return total
if __name__=="__main__":
    with Pool(3) as pool:
        print(sum(pool.map(check, [(n,k) for n in (3,4) for k in range(1<<(n*(n-1)//2))])))
~~~

## Purchasing observations

[Observation fields](FieldProfiles.md) gives the degree thresholds. For a given subset of observations let the remaining count be j. A common splitting field needs degree j factorial. For the largest individual summand degree required in power a, use the falling factorial with min(a,j) factors. The profile is input data. This explicit finite reduction does not construct the number fields or certify the profile of an arbitrary tensor.

Run \`python prices.py\`. With counts 6, 4, 3, 2 in mask order, purchase costs 3 and 4, and degree limit 12, the optimum for common splitting is 4. For individual summands in powers one through three the optima are 0, 3 and 4. With purchase budget 3 the graph solver should therefore return false, true, true and false. Success is silent.

### prices.py

~~~python
from math import factorial
import engine


def price_task(profile, costs, limit, budget, power=None):
    # Index the list of residual counts by the subset bit mask.
    n = len(costs)
    if len(profile) != 1 << n or any(type(v) is not int or v < 1 for v in profile):
        raise ValueError("invalid counts")
    if any(v > profile[s ^ (1 << i)] for s,v in enumerate(profile)
           for i in range(n) if s >> i & 1):
        raise ValueError("counts must decrease under observation")
    if power is not None and (type(power) is not int or power < 1):
        raise ValueError("positive power required")
    allowed = []
    for s, j in enumerate(profile):
        degree = factorial(j)
        if power is not None:
            degree //= factorial(max(0, j-power))
        if degree <= limit:
            allowed.append([(s >> i) & 1 for i in range(n)])
    return dict(kind="graphs", task="csp", domains=[2]*n, budget=budget,
                costs=[[0,c] for c in costs],
                constraints=[dict(scope=list(range(n)), allowed=allowed)])


if __name__ == "__main__":
    for power, optimum in [(None,4),(1,0),(2,3),(3,4)]:
        task = price_task([6,4,3,2], [3,4], 12, 3, power)
        result = engine.solve(task)
        assert engine.verify(task,result)
        assert result["evidence"]["test"]["certificate"]["optimum"] == optimum
        assert result["answer"] == (optimum <= 3)
~~~

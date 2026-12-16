# Discovering universal identities between cardinalities

Suppose $x$ ranges over a definable set of natural-number tuples. For each of several relations $R_i(x,y)$ we want the exact number $f_i(x)$ of possible tuples $y$. Definability is in the digit logic of rational or implicit algebraic series at fixed prime-power precision. The counts themselves are ordinary integers with no modular reduction.

**Result.** The adapter decides if every requested fiber is finite for every legal $x$. If so, give any finite list of monomials in the $f_i$, including repeated factors and constants. It computes a rational basis of **all** linear identities between those monomials valid on the domain. It also finds a minimum-price fixed list of available monomials from which the full list can be recovered by rational linear combinations. If there is no such reconstruction the plan is null. These guarantees concern the supplied polynomial support and linear reconstruction. The proofs are informal.

### Exact counts without a bound on hidden tuples

Use the digit compiler to build a reachable deterministic automaton with $N$ states accepting precisely the legal pairs $(x,y)$ of one relation. Digits of all coordinates arrive synchronously, least significant first. Padding by high zeros preserves acceptance. This representation also handles an empty tuple $y$, giving a Boolean indicator.

Starting at any reachable state, look for $N$ steps with all parameter digits zero, followed by one more such step with nonzero hidden digit tuple and accepting destination. If a path exists, the first $N$ steps repeat a state. Pump the intervening cycle, keeping the same parameter tuple and moving the last nonzero hidden digit arbitrarily far out. The fiber is infinite. A prefix to that state provides a concrete bad parameter tuple. The test is a finite backward reachability calculation for the stated number of steps.

Conversely if a parameter word has length $\ell$ and admits a hidden tuple requiring more than $\ell+N$ digits, end the joint representation at the last nonzero hidden digit. Its last $N+1$ steps witness the test. Hence when the test fails, **all** tuples in every fiber fit in $\ell+N$ digits. There is one padded encoding per tuple at this length.

For each parameter digit vector $d$ form the integer matrix $M_d$ whose entry $(i,j)$ counts the hidden digit vectors moving state $i$ to state $j$ under $d$. Let $v$ be the accepting column and $e$ the initial row. For any parameter word $w=d_1\ldots d_\ell$ the count is
$$eM_{d_1}\cdots M_{d_\ell} M_0^N v.$$
The final factor counts precisely the padded completions. A domain indicator provides the empty product. All represented functions are zero outside the domain.

### A finite certificate for every identity on the support

For each monomial take the tensor product of the relevant representations, using a fresh factor for every occurrence. Taking products of their scalar outputs computes the monomial. Put the different tensor representations side by side in a direct sum with a separate output column per monomial. Let its state dimension be $D$.

Visit parameter words breadth first, keeping an initial-state row after each word only when it increases the rational span of the rows already kept. Append each digit to retained words. The search retains at most $D$ rows. Its final span contains the initial row and is closed under all digit matrices since every retained row has had all its successors checked. By induction it contains the row of every word. In particular the sampled output rows span *every* vector of monomial values. Any failed linear identity has a counterexample with fewer than $D$ digit positions, since a retained word of length $j$ requires its $j+1$ prefixes including itself to be retained.

The program computes successors on the original factors and materializes sparse tensor rows only for rank testing. It retains a second basis of output rows with their concrete parameter tuples. The right nullspace of this sample matrix gives every universal linear identity. Rational basis vectors are scaled to primitive integer relations. These span over the rationals, with no assertion that they generate an integral lattice.

Treat the monomial columns of the sample matrix as priced observations. Select independent available columns greedily in increasing price order. At every price threshold the selected prefix spans all available columns through that threshold. Thus each selected price is at most the corresponding sorted price in any alternative basis. Nonnegative prices make dependence removable and the greedy cost optimal. If these columns span, row reduction makes the pivot columns an identity matrix. Every remaining column then explicitly gives its reconstruction coefficients. The sample span proof extends these formulas to all legal tuples.

### Two calculations

For natural $n$, count the integers $i<n$ and the pairs $i\le j<n$. Let the counts be $A$ and $B$. For $1,A,A^2,B$ the program finds the relation $A+A^2=2B$. At prices $1,4,5,1$, it obtains all four from $1,A,B$ for price 6.

A second calculation uses two inputs $n,m$ subject to odd Catalan number $C_{n+m}$ and odd $\binom{n+m}n$. Let $R(i)$ count the odd entries of row $i$ of Pascal's triangle. On this domain the program obtains
$$R(n)R(m)=n+m+1.$$
It also checks that the relation space on $R(n)R(m),n+m+1,R(n),R(m),1$ is one dimensional. To see the displayed equality directly, Catalan parity gives $n+m=2^j-1$. The bit supports are complementary. In characteristic two the expansion of $(1+X)^i$ has one term for each subset of the set bits of $i$. Thus the two counts multiply to $2^j$. The program uses an implicit series for the Catalan predicate and a rational function for Pascal coefficients.

### Interface and checks

Install cartier_logic.py from Cartier, and implicit_logic.py from Algebraic for implicit predicates. Call `fiber_basis.register()`. The kind is fiber_basis. The usual fields prime, precision and series specify the coefficient language. Additionally supply the following.

| Field | Meaning |
|---|---|
| parameters | Nonempty list of distinct variable names |
| domain | Formula in those parameters |
| fibers | List of pairs of hidden variable lists and relation formulas |
| terms | Nonempty list of monomials as lists of zero-based fiber indices |
| claim | Integer coefficients for a proposed zero identity on those terms |
| prices | Nonnegative integer prices or null for unavailable terms |

The Boolean answer requires all listed fibers to be finite on the whole domain and the claim to hold everywhere. The result supplies an infinite-fiber witness or the sample vectors, identities, reconstruction and any refuting parameter tuple. Decoder entries are numerator and denominator pairs. The rank field is the dimension of the reachable state span. The number of samples is the dimension of the output span. Verification replays the exact computation.

Run `python test_fiber_basis.py` after extraction. The checks passed both identity examples, infinite fibers and their elimination by domain restriction, decoder tests and 100 generated finite-domain comparisons. Tensor dimensions, digit alphabets and integer coefficients may be large.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Fibers.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Fibers.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## fiber_basis.py

~~~python
"""Rational identities and reconstruction bases for automatic fiber counts."""
from collections import Counter, deque
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm, prod
import cartier_logic as cl
import engine


def parse(P):
    cl.require(type(P) is dict and set(P)=={"kind","prime","precision","series","parameters",
                "domain","fibers","terms","claim","prices"} and P["kind"]=="fiber_basis")
    xs = P["parameters"]
    cl.require(type(xs) is list and xs and all(map(cl.name,xs))
               and type(P["fibers"]) is list and type(P["terms"]) is list and P["terms"])
    envs,formulas = [tuple(xs)],[P["domain"]]
    for pair in P["fibers"]:
        cl.require(type(pair) is list and len(pair)==2 and type(pair[0]) is list
                   and all(map(cl.name,pair[0])))
        envs.append(tuple(xs+pair[0]))
        formulas.append(pair[1])
    for env in envs:
        cl.require(len(env)==len(set(env)))
    for term in P["terms"]:
        cl.require(type(term) is list and all(cl.nat(i) and i<len(P["fibers"]) for i in term))
    for key in ["claim","prices"]:
        cl.require(type(P[key]) is list and len(P[key])==len(P["terms"]))
    cl.require(all(type(c) is int for c in P["claim"])
               and all(c is None or cl.nat(c) for c in P["prices"]))
    S = P["series"]
    cl.require(type(S) is dict)
    if any(type(v) is dict and "equations" in v for v in S.values()):
        import implicit_logic
        source = dict(kind="implicit_logic",prime=P["prime"],precision=P["precision"],
                      series=S,formula=["and"]+formulas)
        # Keep all environment names unavailable to fresh variable selection.
        source["reserved"] = [list(env) for env in envs]
        raw = implicit_logic.compile_problem(source)
        S,formulas = raw["series"],raw["formula"][1:]
    compiler = cl.Compiler(P["prime"],P["precision"],S)
    for f,env in zip(formulas,envs):
        compiler.formula(f,env,True)
    return compiler,envs,formulas


def digits(j,n,p):
    return tuple((j//(p**(n-1-i)))%p for i in range(n))


def pumping_witness(T,bad,p,n,H):
    todo = deque([(0,(0,)*n,1)])
    seen = {0}
    while todo:
        i,x,m = todo.popleft()
        if bad[i]:
            return list(x)
        for a,j in enumerate(T[i]):
            if j not in seen:
                seen.add(j)
                u = tuple(v+m*d for v,d in zip(x,digits(a//H,n,p)))
                todo.append((j,u,m*p))
    raise RuntimeError("unreachable automaton state")


def linear(A,p,n,h):
    T,Y = A
    H = p**h
    bad = [any(Y[j] for j in row[1:H]) for row in T]
    terminal = list(map(int,Y))
    for _ in T:
        bad = [any(bad[j] for j in row[:H]) for row in T]
        terminal = [sum(terminal[j] for j in row[:H]) for row in T]
    if any(bad):
        return None,pumping_witness(T,bad,p,n,H)
    M = [[Counter(row[H*d:H*(d+1)]) for row in T] for d in range(p**n)]
    return (M,terminal),None


def move(v,M):
    out = Counter()
    for i,a in v.items():
        for j,b in M[i].items():
            out[j] += a*b
    return dict(out)


def insert(basis,row):
    """Test span membership with sparse rational elimination."""
    row = {i:F(x) for i,x in row.items() if x}
    while row:
        i = min(row)
        c = row[i]
        if i not in basis:
            basis[i] = {j:x/c for j,x in row.items()}
            return True
        for j,x in basis[i].items():
            y = row.get(j,0)-c*x
            if y:
                row[j] = y
            else:
                row.pop(j,None)
    return False


def tensor_row(vectors,terms):
    row = {}
    for j,indices in enumerate(terms):
        for entry in product(*(vectors[i].items() for i in indices)):
            row[(j,)+tuple(i for i,_ in entry)] = prod(x for _,x in entry)
    return row


def span(modules,terms,p,n):
    todo = deque([([{0:1} for _ in modules],(0,)*n,1)])
    states,outputs,samples = {},{},[]
    while todo:
        V,x,m = todo.popleft()
        if not insert(states,tensor_row(V,terms)):
            continue
        values = [sum(a*T[i] for i,a in v.items()) for v,(_,T) in zip(V,modules)]
        row = [prod(values[i] for i in term) for term in terms]
        if insert(outputs,dict(enumerate(row))):
            samples.append([list(x),row])
        for d in range(p**n):
            nxt = [move(v,M[d]) for v,(M,_) in zip(V,modules)]
            y = tuple(a+m*b for a,b in zip(x,digits(d,n,p)))
            todo.append((nxt,y,m*p))
    return len(states),samples


def coordinates(matrix,order):
    """Produce reduced rows, with pivot columns selected by order."""
    rows = [list(map(F,row)) for row in matrix]
    pivots = []
    for j in order:
        r = len(pivots)
        i = next((i for i in range(r,len(rows)) if rows[i][j]),None)
        if i is None:
            continue
        rows[r],rows[i] = rows[i],rows[r]
        rows[r] = [v/rows[r][j] for v in rows[r]]
        for a in range(len(rows)):
            if a!=r:
                rows[a] = [x-rows[a][j]*y for x,y in zip(rows[a],rows[r])]
        pivots.append(j)
    return pivots,rows


def primitive(row):
    d = lcm(*(v.denominator for v in row))
    v = [int(x*d) for x in row]
    g = gcd(*v)
    return [x//g for x in v]


def summarize(samples,P):
    matrix = [r for _,r in samples]
    n = len(P["terms"])
    pivots,rows = coordinates(matrix,range(n))
    nullspace = []
    for j in range(n):
        if j not in pivots:
            relation = [0]*n
            relation[j] = 1
            for i,k in enumerate(pivots):
                relation[k] = -rows[i][j]
            nullspace.append(primitive(relation))
    prices = P["prices"]
    chosen,B = coordinates(matrix,sorted((i for i in range(n) if prices[i] is not None),
                                          key=prices.__getitem__))
    reconstruction = None
    if len(chosen)==len(matrix):
        decoder = [[[row[j].numerator,row[j].denominator] for row in B] for j in range(n)]
        reconstruction = dict(queries=chosen,cost=sum(prices[j] for j in chosen),decoder=decoder)
    return nullspace,reconstruction


def solve(P):
    compiler,envs,formulas = parse(P)
    p,n = P["prime"],len(envs[0])
    modules = []
    for i,(env,f) in enumerate(zip(envs,formulas)):
        A = compiler.formula(f,env)
        if not i:
            domain = A
        else:
            T,Y = domain
            H = p**(len(env)-n)
            lifted = [tuple(j for j in row for _ in range(H)) for row in T],Y
            A = cl.combine([lifted,A],len(env),p,all)
        module,witness = linear(A,p,n,len(env)-n)
        if witness is not None:
            return dict(answer=False,infinite=dict(fiber=i-1,parameters=witness))
        modules.append(module)
    terms = [[i+1 for i in t] if t else [0] for t in P["terms"]]
    size,samples = span(modules,terms,p,n)
    rel,plan = summarize(samples,P)
    bad = next((x for x,row in samples if sum(a*b for a,b in zip(row,P["claim"]))),None)
    return dict(answer=bad is None,infinite=None,rank=size,samples=samples,
                identities=rel,reconstruction=plan,counterexample=bad)


def recognizes(P):
    try:
        parse(P)
        return True
    except (KeyError,TypeError,ValueError,IndexError):
        return False


def bounds(P):
    return dict(law="automatic counting span",fibers=len(P["fibers"]),
                degree=max(map(len,P["terms"])))


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (KeyError,TypeError,ValueError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["fiber_basis"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_fiber_basis.py

~~~python
from math import comb
from fractions import Fraction as F
from random import Random
import engine
import fiber_basis as fb


def task():
    return dict(kind="fiber_basis",prime=2,precision=1,parameters=["n"],domain=True,
                series={},fibers=[[["i"],["le",{"i":1,"n":-1},-1]],
                [["i","j"],["and",["le",{"j":1,"n":-1},-1],["le",{"i":1,"j":-1},0]]]],
                terms=[[],[0],[0,0],[1]],claim=[0,1,1,-2],prices=[1,4,5,1])


def decode(plan,values):
    selected = [values[j] for j in plan["queries"]]
    return [sum(F(a,b)*x for (a,b),x in zip(row,selected)) for row in plan["decoder"]]


def pascal():
    B = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])
    C = dict(arity=1,equations=[[[1,0,1],[-1,1,0],[-1,0,2]]],
             num=[[1,0,0]],den=[[1,0,0],[-1,0,1]])
    def odd(u,v):
        return ["coef","B",[u,v],[1]]
    def row(u):
        return [["i","j"],["and",["eq",{"i":1,"j":1,u:-1},0],odd("i","j")]]
    legal = ["exists","i",["and",["eq",{"n":1,"m":1,"i":-1},0],["coef","C",["i"],[1]],
                            odd("n","m")]]
    return dict(task(),series={"B":B,"C":C},parameters=["n","m"],domain=legal,
                fibers=[row("n"),row("m"),[["j"],["le",{"j":1,"m":-1,"n":-1},0]]],
                terms=[[0,1],[2],[0],[1],[]],claim=[1,-1,0,0,0],prices=[7,3,1,1,0])


if __name__=="__main__":
    fb.register()
    p = task()
    r = fb.solve(p)
    assert r["answer"] and r["reconstruction"]["cost"]==6
    assert engine.verify(p,engine.solve(p))
    for n in range(256):
        row = [1,n,n*n,n*(n+1)//2]
        assert decode(r["reconstruction"],row)==row
    bad = fb.solve(dict(p,claim=[0,1,0,-2]))
    assert not bad["answer"] and bad["counterexample"][0]>0
    inf = dict(p,fibers=[[["i"],["le",{"n":-1},-7]],p["fibers"][1]])
    w = fb.solve(inf)["infinite"]
    assert w["fiber"]==0 and w["parameters"][0]>=7
    assert fb.solve(dict(inf,domain=["le",{"n":1},6]))["infinite"] is None
    P = pascal()
    result = fb.solve(P)
    assert result["answer"] and fb.verify(P,result) and len(result["identities"])==1
    for x,y in result["samples"]:
        n,m = x
        a,b = (sum(comb(i,j)%2 for j in range(i+1)) for i in x)
        assert y==[a*b,n+m+1,a,b,1]
    rng = Random(21)
    for _ in range(100):
        t = rng.randrange(1,8)
        p = task()
        p["domain"] = ["le",{"n":1},t]
        shift = rng.randrange(-3,5)
        p["fibers"][0][1][2] = shift-1
        p["prices"] = [rng.randrange(6) for _ in range(4)]
        p["claim"] = [rng.randrange(-1,2) for _ in range(4)]
        rows = [[1,max(0,n+shift),max(0,n+shift)**2,n*(n+1)//2] for n in range(t+1)]
        out = fb.solve(p)
        assert out["answer"]==all(sum(a*b for a,b in zip(p["claim"],v))==0 for v in rows)
        assert len(out["identities"])==4-len(fb.coordinates(rows,range(4))[0])
        for row in rows:
            assert decode(out["reconstruction"],row)==row
            for rel in out["identities"]:
                assert sum(a*b for a,b in zip(rel,row))==0
    print("Triangular and complementary Pascal identities, infinity checks and 100 comparisons passed.")
~~~

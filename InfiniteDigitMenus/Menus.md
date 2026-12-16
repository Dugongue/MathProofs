# Optimizing adaptive observations over three infinite domains

**Result.** A hidden world is a tuple of natural numbers. Any natural number $q$ is a legal question, and the answer to the entire task is another natural number $a$. Assume the legal worlds, the observed bit, the positive integer price of each question and the validity of an output are given by formulas of the digit logic of rational coefficients modulo a common prime power. The method below decides whether a finite uniform strategy exists. If so it computes the exact minimum worst-case cost and returns a concrete optimal decision tree.

All three domains can be infinite. Even one level of the tree may have infinitely many question choices at a fixed price. The algorithm needs no search radius, cost cap or depth cap as input. Its budget field asks a separate Boolean question about the resulting optimum. The finite-strategy equivalence is formalized in Lean as UEFiniteMenu.cutoff. The automaton constructions and complexity discussion are informal.

## Existence before optimization

Let $L(x)$ denote legality, $R(x,q)$ the observed bit, and $G(y,a)$ the validity of answer $a$ in world $y$. Test for some $b\in\mathbb N$ satisfying
$$\forall x\; [L(x)\Rightarrow \exists a\;\forall y\;
[(L(y)\land \forall q\le b\ (R(x,q)\leftrightarrow R(y,q)))\Rightarrow G(y,a)]].$$
Every finite tree has a largest question index, taking zero for a tree without questions. Worlds agreeing up to that index follow the same path. In reverse, scan questions $0,\ldots,b$. Each nonempty cell admits a common answer by the formula, and an empty cell can return zero. Hence a finite tree exists exactly in the stated case. Pointwise distinguishability alone would fail here. For example, the thresholds $x\le q$ distinguish every two naturals but no finite tree recovers an arbitrary natural exactly.

Compile the displayed predicate with $b$ free. If no word is accepted there is no finite solution. Otherwise the solver records the least $b$ but does **not** restrict subsequent optimization to that menu. A higher index may cost less or combine several smaller tests.

## Price and synthesis

Fix a history of observed bits $\sigma$ and let $u$ be the tuple of earlier question indices. The formula $D_\sigma(u,a)$ says that $a$ is valid for all legal worlds agreeing with those bits on the earlier questions. For each nonnegative integer budget $t$, compile a relation $W_{\sigma,t}(u)$. It accepts if either a common answer exists, or for some $1\le c\le t$ there is a natural $q$ with
$$\mathrm{Price}(q,c)\land W_{\sigma 0,t-c}(u,q)\land W_{\sigma 1,t-c}(u,q).$$
The conjunction uses the **same** $q$ before eliminating it. Induct on $t$. A correct leaf gives the first option. An affordable question must leave both subtrees affordable for $t-c$, and any such pair of subtrees can be attached to that question. Positive costs make the recursion finite. The solver checks totality, functionality and positivity of the price relation by projection and universal tests. These are semantic checks over all naturals.

Starting at zero, increase $t$ until $W_{\emptyset,t}$ holds. The existence test ensures this search terminates. Reconstruct by taking an accepting $a$ in the leaf option or an accepting $q$ before the projection in the second option, then recurse. An unreachable branch always has a leaf. The verifier replays optimization and synthesis.

The witness procedure reads base-$p$ words least significant digit first. With earlier coordinates fixed, it propagates the smallest partial integer reaching each state at each length. A final test pads the sought value by zero until any remaining fixed digits have been consumed. After those fixed digits, revisiting a state at greater length cannot improve the first successful length. For a fixed suffix, an earlier visit admits the same suffix in fewer digits. At a fixed length the smaller partial value dominates. Every smaller integer has an encoding no longer than a larger one's shortest encoding. Thus the first successful length and minimum value there give the least witness, and exhaustion certifies emptiness.

Explicit digit products and subset constructions can be large. The budget loop is numerical, and the number of history bits is bounded by the budget. The solver is intended for modest optimal costs even when the useful indices are enormous.

## Examples and checks

* Thresholds on $0\le x\le3$ recover $x$ with a cutoff of 2 and optimal price 2 at unit costs. Two binary replies are needed to distinguish four outputs.
* On all naturals require $a=1$ precisely for odd Catalan numbers. The only informative question has index $2^{40}$ and returns Catalan parity. All other questions return false. Every question costs 2. The solver finds the least cutoff $2^{40}$ and a one-question tree of cost 2 without scanning the intervening indices.
* Further tests cover impossible exact recovery on all naturals, empty legality, and a required constant output $2^{40}$. After extraction, `python test_infinite_menu.py` passed those five benchmarks and 64 comparisons with the original finite adaptive planner. The comparisons use infinite menus whose nonconstant prefix is finite. Each synthesized answer and branch price is checked on every legal world in those comparisons.

## Interface

Install cartier_logic.py from the Cartier listing first. Call `infinite_menu.register()` before using the new atom. The kind is infinite_menu. Supply prime, precision and series as in the digit logic, a nonempty list world of distinct variable names, and a nonnegative integer budget. Variable names a, q and c are reserved. Four formulas specify the problem.

| Field | Free variables | Meaning |
|---|---|---|
| legal | world | Allowed hidden tuples |
| read | world and q | True exactly on a positive reply |
| good | world and a | Acceptable task answers |
| price | q and c | Graph of the positive price function |

The solver returns the least cutoff, the minimum cost, the concrete tree and a Boolean answer comparing that cost with the supplied budget. Null cutoff, optimum and tree mean no finite solution. A portfolio pays separately to obtain the Boolean answer.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Menus.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Menus.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## infinite_menu.py

~~~python
"""Price natural-number questions over automatic hidden worlds."""
from functools import lru_cache
from itertools import product
import cartier_logic as cl
import engine


def pack(d,p):
    t = 0
    for a in d:
        t = p*t+a
    return t


def exists(A,p,n=1):
    for _ in range(n):
        A = cl.project(A,p)
    return A


def forall(A,p,n=1):
    return cl.negate(exists(cl.negate(A),p,n))


def witness(A,p,fixed=()):
    """Least value of the last coordinate, with the others supplied."""
    T,Y = A
    prefix = []
    while any(fixed):
        prefix.append(p*pack([x%p for x in fixed],p))
        fixed = [x//p for x in fixed]

    def final(i,t):
        for c in prefix[t:]:
            i = T[i][c]
        return Y[i]

    reach,seen,t,m = {0:0},set(),0,1
    while reach:
        answers = [v for i,v in reach.items() if final(i,t)]
        if answers:
            return min(answers)
        if t>=len(prefix):
            seen.update(reach)
        start = prefix[t] if t<len(prefix) else 0
        nxt = {}
        for i,v in reach.items():
            for d in range(p):
                j = T[i][start+d]
                if j not in seen:
                    u = v+m*d
                    nxt[j] = min(nxt.get(j,u),u)
        reach,t,m = nxt,t+1,m*p
    return None


def parse(P):
    cl.require(type(P) is dict and set(P)=={"kind","prime","precision","series",
                "world","legal","good","read","price","budget"} and P["kind"]=="infinite_menu"
                and cl.nat(P["budget"]) and type(P["world"]) is list
                and all(map(cl.name,P["world"])) and P["world"])
    world = tuple(P["world"])
    cl.require(len(set(world))==len(world) and not set(world)&{"a","q","c"})
    compiler = cl.Compiler(P["prime"],P["precision"],P["series"])
    for key,env in (("legal",world),("good",world+("a",)),("read",world+("q",)),
                    ("price",("q","c"))):
        compiler.formula(P[key],env,True)
    return compiler


class Planner:
    def __init__(self,P):
        self.compiler = parse(P)
        self.p,self.world = P["prime"],tuple(P["world"])
        self.n = len(self.world)
        F = self.compiler.formula
        self.legal = F(P["legal"],self.world)
        self.good = F(P["good"],self.world+("a",))
        self.read = F(P["read"],self.world+("q",))
        self.price = F(P["price"],("q","c"))
        self.valid_price()
        # Caches belong to this input.
        for attr in ("leaf","win","priced","step"):
            setattr(self,attr,lru_cache(None)(getattr(self,attr)))

    def wire(self,A,n,slots):
        T,Y = A
        indices = [pack([d[i] for i in slots],self.p)
                   for d in product(range(self.p),repeat=n)]
        return [tuple(row[i] for i in indices) for row in T],Y

    def join(self,n,autos,fn):
        return cl.combine(autos,n,self.p,fn)

    def valid_price(self):
        p = self.p
        eq = self.compiler.formula(["eq",{"v":1,"w":-1},0],("q","v","w"))
        pos = self.compiler.formula(["le",{"v":-1},-1],("q","v","w"))
        cond = self.join(3,[self.wire(self.price,3,[0,1]),self.wire(self.price,3,[0,2]),
                            eq,pos],lambda y:not y[0] or (y[3] and (not y[1] or y[2])))
        cl.require(all(exists(self.price,p)[1]) and all(cond[1]))

    def cutoff(self):
        # Coordinates b, x, y, q. Test agreement on questions up to b.
        n,p = self.n,self.p
        x,y = list(range(1,n+1)),list(range(n+1,2*n+1))
        j = 2*n+1
        le = self.compiler.formula(["le",{"q":1,"b":-1},0],("b","q"))
        match = forall(self.join(j+1,[self.wire(self.read,j+1,x+[j]),
                        self.wire(self.read,j+1,y+[j]),self.wire(le,j+1,[0,j])],
                        lambda z:not z[2] or z[0]==z[1]),p)
        # Coordinates b, x, a, y.
        a = n+1
        y = [i+1 for i in y]
        good = forall(self.join(j+1,[self.wire(match,j+1,[0]+x+y),
                    self.wire(self.legal,j+1,y),self.wire(self.good,j+1,y+[a])],
                    lambda z:not z[0] or not z[1] or z[2]),p,n)
        answer = exists(good,p)
        cover = forall(self.join(n+1,[self.wire(self.legal,n+1,x),answer],
                                 lambda z:not z[0] or z[1]),p,n)
        return witness(cover,p)

    def leaf(self,bits):
        # Earlier query parameters, one answer, then an arbitrary world.
        m = len(bits)
        k = m+1+self.n
        x = list(range(m+1,k))
        tests = [self.wire(self.read,k,x+[i]) for i in range(m)]
        valid = self.join(k,[self.wire(self.legal,k,x),self.wire(self.good,k,x+[m])]+tests,
                          lambda z:not z[0] or z[1] or z[2:]!=bits)
        return forall(valid,self.p,self.n)

    def priced(self,c):
        eq = self.compiler.formula(["eq",{"c":1},c],("q","c"))
        return exists(self.join(2,[self.price,eq],all),self.p)

    def step(self,bits,b,c):
        # Earlier parameters, then one common new question.
        m = len(bits)
        choices = self.wire(self.priced(c),m+1,[m])
        return self.join(m+1,[choices,self.win(bits+(False,),b-c),
                               self.win(bits+(True,),b-c)],all)

    def win(self,bits,b):
        stop = exists(self.leaf(bits),self.p)
        if all(stop[1]):
            return stop
        options = [stop]
        for c in range(1,b+1):
            if any(self.priced(c)[1]):
                options.append(exists(self.step(bits,b,c),self.p))
        return self.join(len(bits),options,any)

    def tree(self,b,bits=(),prefix=()):
        a = witness(self.leaf(bits),self.p,prefix)
        if a is not None:
            return {"return":a}
        for c in range(1,b+1):
            if not any(self.priced(c)[1]):
                continue
            q = witness(self.step(bits,b,c),self.p,prefix)
            if q is not None:
                return {"ask":q,"price":c,
                        "false":self.tree(b-c,bits+(False,),prefix+(q,)),
                        "true":self.tree(b-c,bits+(True,),prefix+(q,))}
        raise RuntimeError("inconsistent winning state")


def recognizes(P):
    try:
        Planner(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="automatic bounded covers",dimension=len(P["world"]),prime=P["prime"])


def solve(P):
    game = Planner(P)
    n = game.cutoff()
    if n is None:
        return dict(answer=False,cutoff=None,optimum=None,tree=None)
    b = 0
    while not game.win((),b)[1][0]:
        b += 1
    return dict(answer=b<=P["budget"],cutoff=n,optimum=b,tree=game.tree(b))


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["infinite_menu"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_infinite_menu.py

~~~python
from random import Random
import engine
import infinite_menu as im


def eq(x,v):
    return ["eq",{x:1},v]


def problem(legal,read,good,price=None):
    return dict(kind="infinite_menu",prime=2,precision=1,world=["x"],series={},
                legal=legal,read=read,good=good,budget=2,price=eq("c",1) if price is None else price)


def table(rows):
    return ["or",False]+[["and",eq("q",i),eq("x",j)] for i,r in enumerate(rows)
                        for j,b in enumerate(r) if b]


def check(p,cutoff,optimum):
    r = im.solve(p)
    assert (r["cutoff"],r["optimum"])==(cutoff,optimum),(p,r,cutoff,optimum)
    assert im.verify(p,r)
    assert not im.verify(p,dict(r,answer=not r["answer"]))
    assert engine.verify(p,engine.solve(p))
    return r


if __name__=="__main__":
    im.register()
    exact = ["eq",{"x":1,"a":-1},0]
    threshold = ["le",{"x":1,"q":-1},0]
    check(problem(True,threshold,exact),None,None)
    check(problem(False,threshold,False),0,0)
    check(problem(True,False,eq("a",2**40)),0,0)
    check(problem(["le",{"x":1},3],threshold,exact),2,2)
    cat = ["coef","C",["x","x"],[1]]
    p = problem(True,["and",eq("q",2**40),cat],["iff",cat,eq("a",1)],eq("c",2))
    p["series"]["C"] = dict(arity=2,num=[[1,0,0],[-1,0,1]],
                                den=[[1,0,0],[-1,1,0],[-2,1,1],[-1,1,2]])
    t = check(p,2**40,2)["tree"]
    assert t["ask"]==2**40 and t["true"]=={"return":1} and t["false"]=={"return":0}
    for price in (True,False,eq("c",0),["le",{"c":1},3]):
        assert not im.recognizes(problem(True,threshold,exact,price))
    rng = Random(908)
    for _ in range(64):
        W = rng.randint(1,4)
        rows = [[rng.choice([True,False]) for j in range(W)] for i in range(3)]
        prices = [rng.randint(1,2) for i in range(3)]
        price = ["or",["and",["le",{"q":-1},-3],eq("c",1)]]+[
            ["and",eq("q",i),eq("c",v)] for i,v in enumerate(prices)]
        p = problem(["le",{"x":1},W-1],table(rows),exact,price)
        g = engine.Profile.from_tests(["0","1","2"],prices,list(map(str,range(W))))
        g.worlds = (1<<W)-1
        g.ok = {str(i):1<<i for i in range(W)}
        g.bits = [sum(int(b)<<i for i,b in enumerate(r)) for r in rows]
        first = next((q for q in range(3) if g.cell_failure(range(q+1)) is None),None)
        optimum = g.optimize()[0] if first is not None else None
        r = im.solve(p)
        assert (r["cutoff"],r["optimum"])==(first,optimum)
        if optimum is not None:
            for x in range(W):
                cost,t = 0,r["tree"]
                while "ask" in t:
                    q = t["ask"]
                    assert q<3 and t["price"]==prices[q]
                    cost += prices[q]
                    t = t["true" if rows[q][x] else "false"]
                assert t["return"]==x and cost<=optimum
    print("64 adaptive comparisons and 5 quantified benchmarks passed.")
~~~

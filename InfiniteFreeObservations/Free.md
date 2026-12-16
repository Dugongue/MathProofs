# Exact optimization with infinitely many free observations

The hidden data, question indices and possible outputs range over naturals as in the infinite menu solver. Prices are now **nonnegative**, and there can be infinitely many questions of price zero. A strategy must still be a finite binary tree. The method decides existence, computes the minimum worst-case price and provides an executable strategy without iterating through all smaller budgets.

The free-prefix reduction is formalized in Lean as UEFreeMenu.upfront. The digit-automaton algorithm and its termination argument below are informal.

## Why a finite prefix works

For a natural $m$ let $x\sim_m y$ mean agreement on every question of price zero and index at most $m$. Given any finite strategy of price $b$, take $m$ at least as large as every free index appearing in it. Fix one legal $x$ per class. Resolve every free node by the reply of $x$. On all legal $y\sim_m x$ this pruning preserves the original answer and never increases cost. The remaining trees use only positive-price questions.

Conversely, suppose that for some common $m$ each nonempty class has a paid-only strategy of cost at most $b$. Asking all free questions through $m$ first, followed by the appropriate class strategy, gives a finite tree because there are finitely many classes. The Lean statement makes free questions unavailable in the residual strategy by pricing each at $b+1$.

## Keeping the whole price relation

First apply the infinite menu existence test ignoring prices. This asks for a finite cutoff with a common answer on every cell of the questions through that cutoff. If this fails no finite strategy exists. Otherwise let $\delta$ be the least positive question price if one exists. A projection and a least-witness search compute $\delta$ directly from the price graph.

For each paid depth bound $h$ and bit history $\sigma$ construct a digit automaton for
$$W_{\sigma,h}(m,x,u,b).$$
The tuple $u$ contains previous paid query indices. The relevant worlds $y$ are legal, satisfy $y\sim_m x$ and give replies $\sigma$ on $u$. The relation accepts when a depth-$h$ paid strategy of cost at most $b$ suffices there. At depth zero test for an output good for every relevant $y$. At greater depth allow that same leaf or require some $q,c,t$ satisfying
$$\mathrm{Price}(q,c),\quad c>0,\quad c+t=b,$$
$$W_{\sigma0,h-1}(m,x,(u,q),t),\qquad W_{\sigma1,h-1}(m,x,(u,q),t).$$
Conjoin before projection so both continuations share the chosen question. Induction on depth proves the interpretation. Since the price relation is automatic and addition is linear, these operations retain the **entire** budget variable. The resulting root predicate is
$$A_h(b,m)\iff\forall x\ (L(x)\Rightarrow W_{\emptyset,h}(m,x,(),b)).$$

Starting at $h=0$, seek the least $b$ with some $m$ accepted. If no such $b$ exists increase $h$. If there is one, stop when $(h+1)\delta\ge b$, or immediately if there are no positive prices. A strictly cheaper strategy would have at most $h$ paid questions on every branch and could be pruned as above, contradicting minimality. Termination follows from the existence test. Some finite tree has finite paid depth and cost $C$. At all larger depths the minimum is at most $C$ and the stopping threshold eventually reaches $C$.

The plan records this depth bound, optimal cost and the least free limit for that cost at that depth. The depth itself need not be minimal. Explicit products can grow rapidly with the number of nested variables and paid questions. The procedure avoids loops linear in the numeric budget but has no polynomial runtime guarantee.

## Executing without enumerating the free prefix

Start with the set of legal worlds. Project to find the least free $q\le m$ admitting both replies among the remaining worlds. Read it and intersect with the selected reply. That question cannot split the set again. After finitely many steps no free question through $m$ splits the remaining set, which is exactly one free class. The solver obtains a representative by choosing the least possible coordinates successively. It first tries to return a common output. Otherwise it recovers a witnessing paid question from the unprojected step relation, reads it, subtracts its price and continues. This uses only the supplied observations and the instance formulas.

## Interface and checks

Install cartier_logic.py and infinite_menu.py from the Cartier and Menus listings. Use the same fields as infinite_menu with kind free_menu. Prices must be total, single valued and nonnegative. Call `free_menu.register()` to register the Boolean budget decision. To execute a strategy use this pattern with a reader returning a Python Boolean for the actual legal world.

~~~python
solver = free_menu.Solver(problem)
plan = solver.optimum()
if plan is not None:
    answer, spent = solver.execute(plan, reader)
~~~

After extraction, `python test_free_menu.py` passed 100 comparisons against the finite adaptive Engine, with infinite zero-cost extensions of the test menus. Every synthesized strategy in those comparisons was run on all legal worlds. Three additional checks cover empty legality, impossible recovery of an arbitrary natural from free threshold questions, and a four-world task. In that task the sole informative free question has index $2^{40}$ and distinguishes the upper two worlds. The parity question costs $2^{40}+1$. The exact optimum is $2^{40}+1$ and paid depth one suffices. The strategy asks just those two questions.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as Free.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("Free.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## free_menu.py

~~~python
"""Infinite free menus with automata for all prices at a given paid depth."""
import cartier_logic as cl
import infinite_menu as im
import engine
from infinite_menu import witness, exists, forall


def least_tuple(A,p,n):
    xs = ()
    for j in range(n):
        x = witness(exists(A,p,n-j-1),p,xs)
        if x is None:
            raise ValueError("unreachable cell")
        xs += (x,)
    return xs


def accepts(A,p,row):
    T,Y = A
    i = 0
    while any(row):
        i = T[i][im.pack([x%p for x in row],p)]
        row = tuple(x//p for x in row)
    return Y[i]


class Solver(im.Planner):
    def __init__(self,P):
        cl.require(type(P) is dict and P.get("kind")=="free_menu")
        super().__init__(dict(P,kind="infinite_menu"))

    def valid_price(self):
        p = self.p
        F = self.compiler.formula
        eq = F(["eq",{"v":1,"w":-1},0],("q","v","w"))
        cond = self.join(3,[self.wire(self.price,3,[0,1]),self.wire(self.price,3,[0,2]),eq],
                         lambda z:not z[0] or not z[1] or z[2])
        cl.require(all(exists(self.price,p)[1]) and all(cond[1]))

    def prepare(self):
        p,n = self.p,self.n
        F = self.compiler.formula
        zero = F(["eq",{"c":1},0],("q","c"))
        self.free = exists(self.join(2,[self.price,zero],all),p)
        paid = self.join(2,[self.price,cl.negate(zero)],all)
        self.floor = witness(exists(self.wire(paid,2,[1,0]),p),p)
        self.limit = F(["le",{"q":1,"m":-1},0],("m","q"))
        # b, q, t, c where t is the residual budget
        eq = F(["eq",{"b":1,"t":-1,"c":-1},0],("b","q","t","c"))
        self.charge = exists(self.join(4,[eq,self.wire(paid,4,[1,3])],all),p)
        # m, x, y, q
        x,y = list(range(1,n+1)),list(range(n+1,2*n+1))
        j = 2*n+1
        agree = self.join(j+1,[self.wire(self.free,j+1,[j]),self.wire(self.limit,j+1,[0,j]),
                          self.wire(self.read,j+1,x+[j]),self.wire(self.read,j+1,y+[j])],
                          lambda z:not z[0] or not z[1] or z[2]==z[3])
        self.cell = forall(agree,p)

    def leaf(self,bits):
        # m, x, earlier queries, a, y
        n = self.n
        a = n+1+len(bits)
        k = a+1+n
        y = list(range(a+1,k))
        tests = [self.wire(self.read,k,y+[n+1+i]) for i in range(len(bits))]
        valid = self.join(k,[self.wire(self.legal,k,y),self.wire(self.good,k,y+[a]),
                          self.wire(self.cell,k,list(range(n+1))+y)]+tests,
                          lambda z:not z[0] or z[1] or not z[2] or z[3:]!=bits)
        return forall(valid,self.p,n)

    def step(self,bits,h):
        # m, x, earlier queries, b, q, t
        b = self.n+1+len(bits)
        k = b+3
        slots = list(range(b))+[b+1,b+2]
        children = [self.wire(self.win(bits+(d,),h-1),k,slots) for d in (False,True)]
        return exists(self.join(k,[self.wire(self.charge,k,[b,b+1,b+2])]+children,all),self.p)

    def win(self,bits,h):
        # m, x, earlier queries, b
        n = self.n+2+len(bits)
        stop = self.wire(exists(self.leaf(bits),self.p),n,list(range(n-1)))
        if h==0 or all(stop[1]):
            return stop
        return self.join(n,[stop,exists(self.step(bits,h),self.p)],any)

    def root(self,h):
        # b, m, x
        k = self.n+2
        x = list(range(2,k))
        cond = self.join(k,[self.wire(self.legal,k,x),self.wire(self.win((),h),k,[1]+x+[0])],
                         lambda z:not z[0] or z[1])
        return forall(cond,self.p,self.n)

    def optimum(self):
        if self.cutoff() is None:
            return None
        self.prepare()
        h = 0
        while True:
            R = self.root(h)
            b = witness(exists(R,self.p),self.p)
            if b is not None and (self.floor is None or (h+1)*self.floor>=b):
                return dict(cost=b,free_limit=witness(R,self.p,(b,)),paid_depth=h)
            h += 1

    def representative(self,m,reader):
        # Repeatedly take an informative free question in this class.
        p,n = self.p,self.n
        S = self.legal
        k = n+1
        y = list(range(1,k))
        limit = self.compiler.formula(["le",{"q":1},m],("q",))
        menu = self.join(1,[limit,self.free],all)
        test = self.wire(self.read,k,y+[0])
        while True:
            worlds = self.wire(S,k,y)
            splits = [exists(self.join(k,[worlds,r],all),p,n) for r in (test,cl.negate(test))]
            q = witness(self.join(1,[menu]+splits,all),p)
            if q is None:
                return least_tuple(S,p,n)
            bit = reader(q)
            cl.require(type(bit) is bool)
            eq = self.compiler.formula(["eq",{"q":1},q],("q",))
            chosen = exists(self.join(k,[self.read if bit else cl.negate(self.read),
                                         self.wire(eq,k,[n])],all),p)
            S = self.join(n,[S,chosen],all)

    def execute(self,plan,reader):
        m,b,h = plan["free_limit"],plan["cost"],plan["paid_depth"]
        prefix = (m,)+self.representative(m,reader)
        bits,spent = (),0
        while True:
            a = witness(self.leaf(bits),self.p,prefix)
            if a is not None:
                return a,spent
            cl.require(h>0)
            q = witness(self.step(bits,h),self.p,prefix+(b,))
            cl.require(q is not None)
            c = witness(self.price,self.p,(q,))
            d = reader(q)
            cl.require(type(d) is bool and 0<c<=b)
            bits,prefix = bits+(d,),prefix+(q,)
            b,spent,h = b-c,spent+c,h-1


def recognizes(P):
    try:
        Solver(P)
        return True
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def bounds(P):
    return dict(law="symbolic prices and free classes",dimension=len(P["world"]),prime=P["prime"])


def solve(P):
    plan = Solver(P).optimum()
    return dict(answer=plan is not None and plan["cost"]<=P["budget"],plan=plan)


def verify(P,R):
    try:
        return engine.canonical(solve(P))==engine.canonical(R)
    except (TypeError,ValueError,KeyError,IndexError):
        return False


def register():
    import sys
    engine.MODULES["free_menu"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_free_menu.py

~~~python
from random import Random
import engine
import free_menu as fm


def eq(x,b):
    return ["eq",{x:1},b]


def problem(legal,read,price):
    return dict(kind="free_menu",prime=2,precision=1,world=["x"],series={},
                legal=legal,read=read,good=["eq",{"a":1,"x":-1},0],budget=2,price=price)


def table(rows):
    return ["or",False]+[["and",eq("q",i),eq("x",j)] for i,r in enumerate(rows)
                        for j,b in enumerate(r) if b]


if __name__=="__main__":
    fm.register()
    threshold = ["le",{"x":1,"q":-1},0]
    assert fm.solve(problem(True,threshold,eq("c",0)))["plan"] is None
    assert fm.solve(problem(False,threshold,eq("c",0)))["plan"]["cost"]==0
    huge = 2**40
    # Free bit indicates the upper half. The paid parity bit disambiguates.
    free = eq("q",huge)
    read = ["or",["and",free,["le",{"x":-1},-2]],
            ["and",eq("q",0),["or",eq("x",1),eq("x",3)]]]
    price = ["or",["and",eq("q",0),eq("c",huge+1)],
             ["and",["not",eq("q",0)],eq("c",0)]]
    p = problem(["le",{"x":1},3],read,price)
    g = fm.Solver(p)
    w = g.optimum()
    assert w==dict(cost=huge+1,free_limit=huge,paid_depth=1)
    for x in range(4):
        def reader(q):
            assert q in (huge,0)
            return x>=2 if q==huge else bool(x%2)
        assert g.execute(w,reader)==(x,huge+1)
    assert engine.verify(p,engine.solve(p))
    rng = Random(822)
    for _ in range(100):
        W = rng.randint(1,5)
        rows = [[rng.choice([True,False]) for j in range(W)] for i in range(3)]
        prices = [rng.randint(0,3) for i in range(3)]
        price = ["or",["and",["le",{"q":-1},-3],eq("c",0)]]+[
            ["and",eq("q",i),eq("c",v)] for i,v in enumerate(prices)]
        p = problem(["le",{"x":1},W-1],table(rows),price)
        g = engine.Profile.from_tests(["0","1","2"],prices,list(map(str,range(W))))
        g.worlds = (1<<W)-1
        g.ok = {str(i):1<<i for i in range(W)}
        g.bits = [sum(int(b)<<i for i,b in enumerate(r)) for r in rows]
        optimum = g.optimize()[0] if g.cell_failure(range(3)) is None else None
        solver = fm.Solver(p)
        w = solver.optimum()
        assert (w and w["cost"])==optimum,(p,w,optimum)
        if w:
            for x in range(W):
                transcript = []

                def reader(q):
                    transcript.append(q)
                    return q<3 and rows[q][x]

                a,c = solver.execute(w,reader)
                assert a==x and c<=optimum and c==sum(prices[j] for j in transcript if j<3)
    print("100 finite comparisons and 3 infinite-menu cases passed.")
~~~

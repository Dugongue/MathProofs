# Adaptive observation prices over all finite field towers

A legal hidden state is a tuple from the additive base group, the nonzero multiplicative base group and the full-degree sort over $\mathbb F_{p^{nL}}/\mathbb F_{p^n}$. Fix a bound $D$ on the number of paid observations. Permit arbitrarily many free observations, unbounded integer menu indices, several positive prices for the same question and answers with field and integer coordinates.

For each prime $p$ let $m_D(p)$ be the least nonnegative budget such that for every $n\ge1,L\ge3$ a strategy for that tower exists, or infinity if no common finite budget works. Strategies may depend on the tower. At every reachable leaf one answer must work for all remaining worlds. Cost is the worst sum of prices along a path.

**Result.** The optimum $m_D(p)$ has an effective finite table followed by affine formulas or infinity on the reduced residue classes of a computable modulus. One can compute the exact least budget uniform in all three parameters or certify why no finite one exists. This distinguishes an obstruction already at a single prime from individually finite prices growing unboundedly with $p$.

## Observations and free information

The observation at question $q$ in world $w$ is the entire subset
$$\{y:R(w,q,y)\}$$
of a fixed reply tuple sort. With an empty reply tuple this is a bit. A unique reply represents a value observation. The subset interpretation keeps the reading deterministic even when several replies satisfy the predicate. Worlds and replies have only field coordinates, so each fixed tower has finitely many worlds and finitely many possible results per observation.

Two worlds agree on a question exactly when $\forall y\, (R(w,q,y)\leftrightarrow R(z,q,y))$. Write $w\sim z$ when they agree on every free question. Even an infinite free menu induces a partition realizable by finitely many free observations at the given tower. Choose one separating question for each pair of legal worlds in different classes. Observing this finite list upfront identifies the class. Conversely once the class is known every free answer is determined, so later free steps of any strategy can be simulated.

## Adaptive recursion

Fix a free class by a representative and retain a history of paid questions, costs and representative worlds for their observed answers. A world is consistent if it is legal, is in the given free class and agrees with every recorded reading. For residual depth $d$ take the disjunction of two conditions.

* Some answer works for every consistent world.
* If $d>0$, some offered question at integer price $c\ge1$ keeps the accumulated price within budget and for every consistent world $z$ the recursion succeeds at depth $d-1$ after recording that question with the reading at $z$.

Any representative giving the observed reading yields the same updated set of consistent worlds and the same accumulated price. By induction the continuation depends only on these data and the remaining depth. Thus one may choose a single representative for each reachable result and use its strategy on the entire branch. This proves sufficiency, and restriction of a winning strategy to its branches proves necessity.

With free questions require success at every legal representative. Otherwise start with the whole legal set. Empty cells satisfy the stop condition because each answer sort is nonempty. The fixed-depth unrolling is a formula of PrimeMinimum, with $b$ the nonnegative budget and both degrees universally quantified. Its truth is monotone in $b$. Applying PrimeMinimum proves the result. The proof is informal. The procedure computes prices without synthesizing policies or optimizing over unbounded paid depth.

## Interface

Install prime_minimum.py and its dependencies from PrimeMinimum. Register tower_game with tower_game.register(). Supply the following fields.

* world, query, reply and answer are lists of sorts. Use "+", "*" and "root" in any of them. Query and answer may also contain "int".
* legal is a predicate on world variables w0, w1 and so on. free is a predicate on question variables q0, q1 and so on. offer is a predicate on question variables and integer c. Only positive offers are used.
* read is a predicate on world, question and reply variables, with reply names y0, y1 and so on. goal is a predicate on world and answer variables, with answer names a0, a1 and so on.
* depth is a fixed nonnegative paid depth.

Use the Boolean nodes, orbit, shift, arc, capacity and integer of VariableTower with names in place of indices. A lin or mon node takes a dictionary of integer coefficients or exponents keyed by name and an integer target. A root contributes its trace to lin and its norm to mon. Monomial targets are restricted to $\pm1$. Local quantification uses [quantifier, sort, name, body], with quantifier exists or forall. Integer constraints may mention p, n and L, and arc may also use d. Templates have no access to the budget. Use prime_minimum.value(report,p) for a prime lookup.

The listing simplifies unique linear replies with unit coefficient by cancelling identical question and target terms. It uses the current representative as the only candidate answer when the goal is exact identity of the one hidden coordinate or of its trace or norm. That representative belongs to the current cell, so a common exact answer must equal its required value. Deep games and nested field quantifiers can still be expensive.

Run python test_tower_game.py after extraction. Ten games passed, including a moving free index, full-degree observations, exceptional characteristics for free availability, unbounded prime-dependent prices and a price at least $n$ which has no finite bound even at one fixed prime.

## Source and reproducibility

Use Python 3.11 or later with the existing EngineArithmetic modules, including engine.py, on the import path. Save this document as TowerGame.md and extract the listings in an empty directory.

~~~python
from pathlib import Path
import re
s = Path("TowerGame.md").read_text(encoding="utf8")
files = re.findall(r"^## ([a-z_0-9]+\.py)\n\n~~~python\n(.*?)^~~~\n", s, re.M | re.S)
assert len(files) == 2
for name, body in files:
    with Path(name).open("xb") as out:
        out.write(body.encode("utf8"))
~~~

## tower_game.py

~~~python
"""Adaptive observation games over all prime field towers."""
import engine
import arithmetic
import prime_minimum as pm
from frobenius_logic import need
from variable_tower import both,either,neg


def implies(g,h):
    if g==h or (type(g) is list and g[0]=="and" and h in g[1:]):
        return True
    return either(neg(g),h)


def bind(op,E,sorts,fn):
    I = tuple(range(len(E),len(E)+len(sorts)))
    f = fn(E+tuple(sorts),I)
    for i,s in reversed(list(zip(I,sorts))):
        if type(f) is bool:
            break
        f = ["integer_"+op,"u"+str(i),f] if s=="int" else [op,s,f]
    return f


def names(**groups):
    return {k+str(j):i for k,indices in groups.items() for j,i in enumerate(indices)}


def linear(g,E,D,arc=False):
    if type(g) is bool:
        return g
    need(type(g) is list and g)
    op,*a = g
    if op in ("and","or","not"):
        need(op!="not" or len(a)==1)
        return [op]+[linear(h,E,D,arc) for h in a]
    need(len(a) in (2,3) and type(a[0]) is dict)
    row = {}
    for x,v in a[0].items():
        if x in ("p","n","L") or (arc and x=="d"):
            row[x] = v
        else:
            need(x in D and E[D[x]]=="int")
            row["u"+str(D[x])] = v
    out = [op,row,*a[1:]]
    need(arithmetic.recognizes(dict(kind="arithmetic",prefix=[["exists",x] for x in row],formula=out)))
    return out


def template(f,E,D):
    if type(f) is bool:
        return f
    need(type(f) is list and f)
    op,*a = f
    A = [i for i,s in enumerate(E) if s in ("+","root")]
    M = [i for i,s in enumerate(E) if s in ("*","root")]
    Z = [i for i,s in enumerate(E) if s=="root"]
    if op in ("and","or","iff","not"):
        need(a and (op!="not" or len(a)==1) and (op!="iff" or len(a)==2))
        return [op]+[template(x,E,D) for x in a]
    if op in ("exists","forall"):
        need(len(a)==3 and a[0] in ("+","*","root","int") and type(a[1]) is str
             and a[1] and a[1] not in D and a[1] not in ("p","n","L","d","b","c"))
        return bind(op,E,[a[0]],lambda F,I:template(a[2],F,{**D,a[1]:I[0]}))
    if op=="integer":
        need(len(a)==1)
        return [op,linear(a[0],E,D)]
    if op in ("lin","mon"):
        need(len(a)==2 and type(a[0]) is dict and all(type(x) is int for x in a[0].values()))
        need(type(a[1]) is int and (op=="lin" or a[1] in (-1,1)))
        V = A if op=="lin" else M
        row = [0]*len(V)
        for x,v in a[0].items():
            row[V.index(D[x])] = v
        return [op,[[v] for v in row] if op=="lin" else row,a[1]]
    if op=="capacity":
        need(len(a)==3 and type(a[0]) is int and a[0]>=0)
        return [op,a[0],A.index(D[a[1]]),M.index(D[a[2]])]
    need(op in ("orbit","shift","arc") and len(a)==(2 if op=="orbit" else 3))
    if op=="shift":
        need(type(a[2]) is int)
    i,j = (Z.index(D[x]) for x in a[:2])
    return [op,i,j]+([linear(a[2],E,D,True)] if op=="arc" else a[2:])


class Game:
    def __init__(self,P):
        need(type(P) is dict and P.get("kind")=="tower_game" and set(P)==
             {"kind","world","query","reply","answer","legal","free","offer","read","goal","depth"})
        self.P = P
        self.depth = P["depth"]
        need(type(self.depth) is int and self.depth>=0)
        for field in ("world","query","reply","answer"):
            need(type(P[field]) is list and all(s in ("+","*","root") or
                 (s=="int" and field in ("query","answer")) for s in P[field]))
        self.W,self.Q,self.Y,self.A = (P[x] for x in ("world","query","reply","answer"))

        for field,groups in (("legal",dict(w=self.W)),("free",dict(q=self.Q)),
                             ("offer",dict(q=self.Q)),("read",dict(w=self.W,q=self.Q,y=self.Y)),
                             ("goal",dict(w=self.W,a=self.A))):
            E,D = (),{}
            for k,V in groups.items():
                D.update(names(**{k:range(len(E),len(E)+len(V))}))
                E += tuple(V)
            if field=="offer":
                D["c"] = len(E)
                E += ("int",)
            template(P[field],E,D)

    def same(self,E,w,z,q):
        read = self.P["read"]
        if read==["shift","w0","y0",0] and self.Y==["root"]:
            return template(["shift","w0","z0",0],E,names(w=w,z=z))
        if type(read) is list and len(read)==3 and read[0] in ("lin","mon"):
            kind = "+" if read[0]=="lin" else "*"
            row = read[1]
            if self.Y==[kind] and row.get("y0") in (1,-1):
                need(all(k in names(w=w,q=q,y=[len(E)]) for k in row))
                need(type(read[2]) is int and (kind=="+" or read[2] in (1,-1)))
                template(read,E+(kind,),names(w=w,q=q,y=[len(E)]))
                diff = {}
                for j in range(len(w)):
                    c = row.get("w"+str(j),0)
                    if c:
                        diff["w"+str(j)] = c
                        diff["z"+str(j)] = -c
                return template([read[0],diff,0 if kind=="+" else 1],E,names(w=w,z=z))

        def go(F,y):
            a = template(read,F,names(w=w,q=q,y=y))
            b = template(read,F,names(w=z,q=q,y=y))
            return True if a==b else ["iff",a,b]
        return bind("forall",E,self.Y,go)

    def legal(self,E,w):
        return template(self.P["legal"],E,names(w=w))

    def cell(self,E,w,root,history):
        parts = [self.legal(E,w)]
        if root is not None:
            def compare(F,q):
                free = template(self.P["free"],F,names(q=q))
                return implies(free,self.same(F,w,root,q))
            parts.append(bind("forall",E,self.Q,compare))
        for z,q,c in history:
            parts.append(self.same(E,w,z,q))
        return both(*parts)

    def win(self,E,root,history,d):
        def leaf(F,a):
            def works(G,w):
                goal = template(self.P["goal"],G,names(w=w,a=a))
                return implies(self.cell(G,w,root,history),goal)
            return bind("forall",F,self.W,works)
        representative = history[-1][0] if history else root
        goal = self.P["goal"]
        identity = ((self.W in (["+"],["root"]) and self.A==["+"] and goal==["lin",{"w0":1,"a0":-1},0])
                    or (self.W in (["*"],["root"]) and self.A==["*"] and goal==["mon",{"w0":1,"a0":-1},1])
                    or (self.W==self.A==["root"] and goal==["shift","w0","a0",0]))
        if representative is not None and identity:
            stop = leaf(E,representative)
        else:
            stop = bind("exists",E,self.A,leaf)
        if not d or stop is True or self.P["offer"] is False:
            return stop

        def ask(F,I):
            q,c = I[:-1],I[-1]
            paid = template(self.P["offer"],F,{**names(q=q),"c":c})
            positive = ["integer",[">=",{"u"+str(c):1},1]]
            total = {"b":-1,"u"+str(c):1}
            for _,_,j in history:
                total["u"+str(j)] = 1
            budget = ["integer",["<=",total,0]]

            def continuation(G,z):
                cell = self.cell(G,z,root,history)
                child = self.win(G,root,history+[(z,q,c)],d-1)
                return implies(cell,child)
            return both(paid,positive,budget,bind("forall",F,self.W,continuation))
        return either(stop,bind("exists",E,self.Q+["int"],ask))

    def problem(self):
        if self.P["free"] is False:
            f = self.win((),None,[],self.depth)
        else:
            f = bind("forall",(),self.W,lambda E,w:implies(self.legal(E,w),self.win(E,w,[],self.depth)))
        return dict(kind="prime_minimum",prefix=[["forall","n"],["forall","L"]],formula=f)


def recognizes(P):
    try:
        return pm.recognizes(Game(P).problem())
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def bounds(P):
    return dict(law="free observation partition and adaptive continuation",depth=P["depth"])


def solve(P):
    return pm.solve(Game(P).problem())


def verify(P,R):
    try:
        return pm.verify(Game(P).problem(),R)
    except (TypeError,ValueError,IndexError,KeyError):
        return False


def register():
    import sys
    engine.MODULES["tower_game"] = sys.modules[__name__]


if __name__=="__main__":
    register()
    raise SystemExit(engine.main())
~~~

## test_tower_game.py

~~~python
import engine
import tower_game as tg
import prime_minimum as pm


def check(P,expected,status,uniform=None):
    print("case",P["depth"],P["world"],flush=True)
    R = tg.solve(P)
    print(R["status"],R["uniform"],R["modulus"],flush=True)
    assert tg.verify(P,R)
    assert R["status"]==status and R["uniform"]==uniform
    for p in (2,3,5,7,11,13,17,19,29,53,101):
        assert pm.value(R,p)==expected(p),(P,R,p)
    R["status"] = "changed"
    assert not tg.verify(P,R)


if __name__=="__main__":
    tg.register()
    ident = ["lin",{"w0":1,"a0":-1},0]
    observe = ["lin",{"w0":1,"y0":-1},0]
    cost = lambda k:["integer",["=",{"c":1},k]]
    P = dict(kind="tower_game",world=["+"],query=[],reply=["+"],answer=["+"],legal=True,
             free=False,offer=cost(6),read=observe,goal=ident,depth=1)
    check(P,lambda p:6,"bounded",6)
    assert engine.verify(P,engine.solve(P))
    check(dict(P,depth=0),lambda p:None,"infeasible")
    check(dict(P,depth=0,free=True),lambda p:0,"bounded",0)
    check(dict(P,offer=["integer",[">=",{"c":3,"p":-1},0]]),lambda p:(p+2)//3,"unbounded")
    square = ["exists","*","z",["mon",{"z":2},-1]]
    check(dict(P,free=square),lambda p:0 if p==2 or p%4==1 else 6,"bounded",6)
    check(dict(P,query=["int"],offer=["integer",["and",["=",{"c":1,"q0":-1},1],
           [">=",{"q0":1,"p":-1},0]]]),lambda p:p+1,"unbounded")
    check(dict(P,world=["root"],depth=2),lambda p:6,"bounded",6)
    check(dict(P,world=["root"],answer=["root"],reply=["root"],
               goal=["shift","w0","a0",0],read=["shift","w0","y0",0]),
          lambda p:6,"bounded",6)
    check(dict(P,offer=["integer",[">=",{"c":1,"n":-1},0]]),lambda p:None,"infeasible")
    free = ["integer",["=",{"q0":1,"L":-1},0]]
    check(dict(P,query=["int"],free=free,depth=0),lambda p:0,"bounded",0)
    print("Ten tower games passed.")
~~~

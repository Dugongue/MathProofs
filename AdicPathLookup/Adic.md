# Hidden infinite paths and affine observations on the p-adic integers

Suppose the hidden number is a $2$-adic integer $x$ and the visible digits encode $2^k x$, least significant digit first. To determine whether $x$ is even it suffices to read bit $k$. The minimum random-access price is one for unit prices, although a sequential reader needs a prefix of length $k+1$. By contrast, equality of $x$ to zero can be learned with at most one change of mind but no finite set of bit queries decides it.

This extension handles several hidden $p$-adic integers, affine observations and Boolean combinations of valuation comparisons, first digits, valuation residues and divisibility. A more general input permits hidden paths in a finite graph. For both inputs it decides the existence of pointwise answers, a stabilizing reader with the exact minimum change bound, and a finite adaptive lookup strategy with the exact minimum price. The engine concerns decisions valid for **all** hidden histories producing the same visible stream.

## Hidden paths

Let a labelled finite directed graph have a set of starts. Labels are tuples of visible bits. Several edges with the same label may leave a vertex. For each answer $a$ specify a set $B_a$ of vertices. An infinite path rejects $a$ when all but finitely many of its vertices are in $B_a$. Thus on a given visible word the answer is invalid if **some** matching path eventually stays in $B_a$. Different answers may have different rejecting paths. If there is no matching path, every output is acceptable.

### Determinization with cohorts

Maintain the set $R$ of states reachable on the current prefix and one subset $C_a\subseteq R\cap B_a$ per answer. Initially $R$ is the start set and $C_a=R\cap B_a$. After a symbol let $R'$ be the new reachable set. Form
$$
T_a=\operatorname{post}(C_a)\cap B_a,
$$
using edges bearing that symbol. If $T_a$ is nonempty, take $C'_a=T_a$. Otherwise emit color $a$ and restart with $C'_a=R'\cap B_a$.

If a matching path eventually stays in $B_a$, infinitely many restarts are impossible. After a restart sufficiently far along this path, its current state joins the cohort and its future states keep the cohort alive. Conversely suppose restarts cease. From the last restart, or from the initial position when there is none, arbitrarily long suffixes have paths in $B_a$ from the same finite set of reachable starts. Finite branching supplies an infinite such path, and a matching prefix reaches its first vertex. Therefore
$$
a\text{ is valid on the visible word}
\quad\Longleftrightarrow\quad
\text{color }a\text{ occurs infinitely often}.
$$
This is the breakpoint construction for nondeterministic co-Büchi rejection, with a shared reachable set. For $m$ answers and $n$ vertices at most $(1+2^m)^n$ subset configurations are possible. The implementation builds only reachable configurations.

The resulting deterministic recurring-color monitor is exactly the interface of **Omega.md**. Its pointwise test checks whether some visible word has no common answer. Its component algorithm gives the minimum number of changes of a sequential observer. Its closure construction feeds the random-access solver from **Streams.md**. Words outside the projected domain have no effect on finite lookup. For stabilization they also cause no difficulty. If a word has no path then some prefix already has empty reachable set, by finite branching. One may keep the previous answer forever after that prefix without extra changes.

## From p-adic arithmetic to a graph

Fix a prime $p$ and hidden coordinates $x_1,\ldots,x_n\in\mathbb Z_p$. For an integer affine form
$$
F=c+\sum_j a_j x_j
$$
start a carry $h_0=c$. Given the hidden digits $d_{ij}$ at position $i$, divide
$$
h_i+\sum_j a_j d_{ij}=p h_{i+1}+e_i,\qquad 0\le e_i<p.
$$
After multiplying by $p^i$ and summing, the terms telescope. The first $k$ digits $e_i$ agree with $F$ modulo $p^k$. This holds equally for negative coefficients. With $H=\max(|c|,\sum_j|a_j|)$ the carries stay in $[-H,H]$, since the integer being divided lies between $-pH$ and $pH$. Each form therefore requires finite state.

The observations are the simultaneous digits of the specified forms. Encode each digit in $\lceil\log_2 p\rceil$ bits, the low bits of the first observation first. Codes representing integers at least $p$ are unused. Sequential observation receives the whole digit tuple at each step. Random access may choose any bit of any position for its supplied price.

Write $v(0)=+\infty$ and $v(F)$ for the first nonzero digit index of a nonzero form. The allowed atoms are as follows.

| Formula | Meaning |
|---|---|
| **["zero",F]** | $F=0$ |
| **["lt",F,G]** | $v(F)<v(G)$ |
| **["eq",F,G]** | $v(F)=v(G)$ |
| **["lead",F,d]** | The first nonzero digit is $d$ |
| **["div",F,k]** | $p^k$ divides $F$ |
| **["res",F,m,r]** | $v(F)$ is finite and congruent to $r$ modulo $m$ |

A comparison is settled when either form first emits a nonzero digit. If both emit at that step their valuations are equal. For the other atoms a first nonzero digit settles the truth as well. Track the index capped at the largest divisibility threshold and modulo the least common multiple of the requested moduli. A pending atom is interpreted as if unseen digits were zero. Thus the pending defaults for zero, equal valuations and divisibility are true, and the remaining defaults are false. Every atom stabilizes to its exact value. This includes the case of a zero form with no first nonzero digit.

Every Boolean combination also stabilizes. Label a state bad for answer $a$ when its current estimates declare the hidden tuple legal and reject $a$. A path eventually stays bad precisely when the actual tuple is legal and rejects $a$. All hidden digit tuples are allowed at each step, so every $p$-adic tuple produces a path and conversely every infinite path comes from such a tuple. The path construction therefore handles arbitrary shared hidden coordinates and possible noninjectivity of the affine observations. The arithmetic fragment does not include multiplication of two unknown coordinates.

## Implementation and checks

Save the two listings next to **omega.py**, **streams.py** and the Universal Engine modules. Call **adic.install()** to register **adic** and **tails**. Both have the same **goal**, **budget** and **costs** conventions as **Omega.md**. For **point**, the Boolean tests whether every visible stream admits an answer. For **stable** and **lookup**, the cap applies to changes and price respectively. The separate results remain available in all modes.

A **tails** instance supplies a vertex count **size**, start list **start**, triples **[source,symbol,destination]** in **edges** and a dictionary **bad** from answer names to state lists. An **adic** instance supplies **prime**, a hidden coordinate count **variables**, an **observe** list, **legal** and **accept**. Encode an affine form by the list $[c,a_1,\ldots,a_n]$. Formulas use the listed atoms and the engine's Boolean operators. A direct equality of forms can be expressed by the zero test on their difference. Provide one cost per visible bit.

The proofs are informal. The code is exhaustive and state growth can be severe. The checker rebuilds the deterministic monitor and invokes the existing monitor verifier. Run **python test_adic.py** for hidden-sum ambiguity and its resolution under a parity restriction, arbitrary isolated bit positions in five shifted examples, valuation comparisons, 450 finite signed-integer checks of carries and predicates, and 630 periodic hidden-path comparisons against explicit cycles in a graph with a loop phase.

## adic.py

```python
"""Hidden infinite paths with co-Buchi rejection, and affine p-adic observations."""
from itertools import product
from math import isqrt,lcm
import engine
import omega

need = omega.need


def deterministic(costs,goal,budget,start,edges,bad):
    """Rows of bad[a] are states in which rejection of a is allowed to persist."""
    answers = sorted(bad)
    init = frozenset(start)
    root = (init,tuple(init & bad[a] for a in answers))
    states,ids,table = [root],{root:0},[]
    trans = {}
    for i,b,j in edges:
        trans.setdefault((i,b),set()).add(j)
    for live,cohorts in states:
        row = []
        for b in range(1<<len(costs)):
            def post(s):
                return frozenset(j for i in s for j in trans.get((i,b),()))
            after = post(live)
            groups,reset = [],[]
            for a,c in zip(answers,cohorts):
                d = post(c) & bad[a]
                if not d:
                    reset.append(a)
                    d = after & bad[a]
                groups.append(d)
            dest = (after,tuple(groups))
            if dest not in ids:
                ids[dest] = len(states)
                states.append(dest)
            row.append([ids[dest],reset])
        table.append(row)
    return dict(kind="omega",goal=goal,budget=budget,costs=costs,start=0,
                colors=answers,table=table,accept={a:a for a in answers})


def common(p):
    need(type(p) is dict and p["goal"] in ("point","stable","lookup"))
    need(type(p["budget"]) is int and p["budget"]>=0)
    need(type(p["costs"]) is list and p["costs"]
         and all(type(i) is int and i>0 for i in p["costs"]))


def path_graph(p):
    common(p)
    need(p["kind"]=="tails" and set(p)==
         {"kind","goal","budget","costs","size","start","edges","bad"})
    n = p["size"]
    need(type(n) is int and n>=0)
    def checked(z):
        need(type(z) is list and all(type(i) is int and 0<=i<n for i in z))
        return frozenset(z)
    starts = checked(p["start"])
    need(type(p["edges"]) is list and type(p["bad"]) is dict and p["bad"])
    for e in p["edges"]:
        need(type(e) is list and len(e)==3 and type(e[1]) is int
             and 0<=e[1]<1<<len(p["costs"]))
        checked([e[0],e[2]])
    need(all(type(k) is str and k for k in p["bad"]))
    return starts,p["edges"],{k:checked(v) for k,v in p["bad"].items()}


class Adic:
    def __init__(self,p):
        common(p)
        need(p["kind"]=="adic" and set(p)=={"kind","goal","budget","costs","prime",
               "variables","observe","legal","accept"})
        q,n = p["prime"],p["variables"]
        need(type(q) is int and q>=2 and all(q%i for i in range(2,isqrt(q)+1)))
        need(type(n) is int and n>=0 and type(p["observe"]) is list
             and len(p["costs"])==(q-1).bit_length()*len(p["observe"]))
        need(type(p["accept"]) is dict and p["accept"] and
             all(type(k) is str and k for k in p["accept"]))
        self.q,self.n,self.period,self.cap = q,n,1,0
        self.forms,self.atoms = {},{}
        def affine(z):
            need(type(z) is list and len(z)==n+1 and all(type(k) is int for k in z))
            return self.forms.setdefault(tuple(z),len(self.forms))
        self.obs = [affine(z) for z in p["observe"]]
        def parse(f):
            if type(f) is bool:
                return f
            need(type(f) is list and f and type(f[0]) is str)
            op = f[0]
            if op in ("and","or","not","xor","if"):
                return [op]+[parse(x) for x in f[1:]]
            need(len(f)>=2)
            i = affine(f[1])
            if op in ("lt","eq"):
                need(len(f)==3)
                key = (op,i,affine(f[2]))
            elif op=="zero":
                need(len(f)==2)
                key = (op,i)
            elif op=="lead":
                need(len(f)==3 and type(f[2]) is int and 1<=f[2]<q)
                key = (op,i,f[2])
            elif op=="div":
                need(len(f)==3 and type(f[2]) is int and f[2]>=0)
                self.cap = max(self.cap,f[2])
                key = (op,i,f[2])
            else:
                need(op=="res" and len(f)==4 and type(f[2]) is int and f[2]>0
                     and type(f[3]) is int and 0<=f[3]<f[2])
                self.period = lcm(self.period,f[2])
                key = (op,i,f[2],f[3])
            return str(self.atoms.setdefault(key,len(self.atoms)))
        self.legal = parse(p["legal"])
        self.accept = {k:parse(x) for k,x in p["accept"].items()}
        self.init = (tuple(f[0] for f in self.forms),(None,)*len(self.atoms),0,0)
        self.rejected(self.init)

    def rejected(self,state):
        flags = state[1]
        env = {str(i):b if b is not None else a[0] in ("zero","eq","div")
               for i,(a,b) in enumerate(zip(self.atoms,flags))}
        legal = engine.truth(self.legal,env)
        return {k for k,f in self.accept.items() if not engine.truth(f,env) and legal}

    def step(self,state,digits):
        carries,flags,t,u = state
        new,bits = [],[]
        for h,f in zip(carries,self.forms):
            k,v = divmod(h+sum(a*x for a,x in zip(f[1:],digits)),self.q)
            new.append(k)
            bits.append(v)
        out = list(flags)
        for j,a in enumerate(self.atoms):
            if flags[j] is not None:
                continue
            op,i = a[:2]
            v = bits[i]
            if op in ("lt","eq"):
                z = bits[a[2]]
                if v or z:
                    out[j] = bool(v and not z) if op=="lt" else bool(v and z)
            elif v:
                if op=="zero":
                    out[j] = False
                elif op=="lead":
                    out[j] = v==a[2]
                elif op=="div":
                    out[j] = t>=a[2]
                else:
                    out[j] = u%a[2]==a[3]
        b = sum(bits[i]<<((self.q-1).bit_length()*j) for j,i in enumerate(self.obs))
        return (tuple(new),tuple(out),min(t+1,self.cap),(u+1)%self.period),b

    def graph(self):
        states,ids,edges = [self.init],{self.init:0},[]
        bad = {a:set() for a in self.accept}
        for i,s in enumerate(states):
            for a in self.rejected(s):
                bad[a].add(i)
            for digits in product(range(self.q),repeat=self.n):
                dest,b = self.step(s,digits)
                if dest not in ids:
                    ids[dest] = len(states)
                    states.append(dest)
                edges.append((i,b,ids[dest]))
        return [0],edges,bad


def recognizes(p):
    try:
        if p["kind"]=="tails":
            path_graph(p)
        else:
            Adic(p)
        return True
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    if p["kind"]=="tails":
        return dict(law="hidden recurrent paths",states=p["size"],answers=len(p["bad"]))
    a = Adic(p)
    return dict(law="p-adic affine digit transducer",forms=len(a.forms),
                atoms=len(a.atoms),hidden_alphabet=a.q**a.n)


def compile_monitor(p):
    s,e,b = path_graph(p) if p["kind"]=="tails" else Adic(p).graph()
    return deterministic(p["costs"],p["goal"],p["budget"],s,e,b)


def solve(p):
    if not recognizes(p):
        return None
    return omega.solve(compile_monitor(p))


def verify(p,z):
    try:
        return recognizes(p) and omega.verify(compile_monitor(p),z)
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    for k in ("tails","adic"):
        engine.MODULES[k] = sys.modules[__name__]
```

## test_adic.py

```python
from random import Random
from itertools import product
import adic
import engine
import omega


def predicate(f,p=2,obs=None,n=1,goal="stable"):
    obs = [[0,1]] if obs is None else obs
    return dict(kind="adic",prime=p,variables=n,observe=obs,legal=True,
                accept={"yes":f,"no":["not",f]},costs=[1]*((p-1).bit_length()*len(obs)),
                goal=goal,budget=1)


def check(p):
    z = adic.solve(p)
    assert adic.verify(p,z)
    return z


def examples():
    for p in (2,3,5):
        x = [0,1]
        z = check(predicate(["zero",x],p))
        assert z["monitor"]["changes"]==1 and z["conflict"] is None
        assert "conflict" in z["lookup"]
    for k in range(5):
        z = check(predicate(["div",[0,1],1],2,[[0,2**k]],goal="lookup"))
        assert z["answer"] and z["lookup"]["price"]==1
        assert z["lookup"]["tree"]["ask"]==str(k)
    x,y = [0,1,0],[0,0,1]
    p = predicate(["lt",x,y],2,[x,y],2)
    z = check(p)
    assert z["monitor"]["changes"]==1 and z["lookup"]["answer"] is False
    q = predicate(["div",x,1],2,[[0,1,1]],2,goal="point")
    assert check(q)["conflict"] is not None
    q["legal"] = ["div",y,1]
    assert check(q)["lookup"]["price"]==1
    z = check(predicate(["res",[0,1],2,0]))
    assert z["monitor"]["changes"]==1
    adic.install()
    t = engine.solve(p)
    assert t["answer"] and engine.verify(p,t)


def integer_checks():
    rng = Random(723)
    for _ in range(450):
        p = rng.choice([2,3,5,7])
        x,y = (rng.randrange(-200,201) for i in range(2))
        f,g = ([rng.randrange(-11,12) for j in range(3)] for i in range(2))
        def val(h):
            a = h[0]+h[1]*x+h[2]*y
            if not a:
                return float("inf"),0
            i = 0
            while a%p==0:
                a //= p
                i += 1
            return i,a%p
        a,b = val(f)
        c,d = val(g)
        z = predicate(True,p,[f,g],2)
        z["accept"] = dict(zero=["zero",f],lt=["lt",f,g],eq=["eq",f,g],
                           lead=["lead",f,1],div=["div",f,3],res=["res",g,3,1])
        machine = adic.Adic(z)
        state = machine.init
        expected = [f[0]+f[1]*x+f[2]*y,g[0]+g[1]*x+g[2]*y]
        for i in range(20):
            state,symbol = machine.step(state,(x%p,y%p))
            assert symbol == expected[0]%p+((expected[1]%p)<<(p-1).bit_length())
            expected = [v//p for v in expected]
            x //= p
            y //= p
        truth = dict(zero=a==float("inf"),lt=a<c,eq=a==c,
                     lead=b==1,div=a>=3,res=c!=float("inf") and c%3==1)
        assert machine.rejected(state)=={k for k,v in truth.items() if not v}
    return 450


def periodic():
    rng = Random(488)
    count = 0
    for _ in range(45):
        n = 3
        es = [[i,b,j] for i,b,j in product(range(n),range(2),range(n)) if rng.randrange(3)==0]
        bad = [i for i in range(n) if rng.randrange(2)]
        p = dict(kind="tails",goal="point",size=n,start=[0],costs=[1],budget=1,
                 edges=es,bad={"a":bad})
        q = adic.compile_monitor(p)
        # On a repeated word, a rejecting run is equivalent to a reachable
        # cycle in the product of the bad states and the loop phase.
        for period in (1,2,3):
            for word in product((0,1),repeat=period):
                edges = [(i*period+k,b,j*period+(k+1)%period,())
                         for i,b,j in es for k,v in enumerate(word) if b==v]
                reachable = omega.paths(0,edges)
                kept = [e for e in edges if e[0]//period in bad and e[2]//period in bad]
                reject = any(i in reachable and i in omega.paths(j,kept) for i,b,j,c in kept)
                seen,trace,state,k = {},[],0,0
                while (state,k) not in seen:
                    seen[state,k] = len(trace)
                    state,flags = q["table"][state][word[k]]
                    trace.append(bool(flags))
                    k = (k+1)%period
                assert any(trace[seen[state,k]:])!=reject
                count += 1
    return count


if __name__=="__main__":
    examples()
    print(integer_checks(),"carry and valuation checks")
    print(periodic(),"periodic comparisons")
```

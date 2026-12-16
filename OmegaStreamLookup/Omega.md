# Exact lookup, eventual stabilization and the minimum number of changes

For an infinite binary stream there are three different questions.

1. Does every stream have at least one valid answer?
2. Can a reader of successive symbols announce answers that eventually stabilize to a valid one on every stream?
3. Can a finite tree of random-access bit queries already return a valid answer?

This adapter decides all three for finite deterministic monitors with arbitrary Boolean conditions on recurring edge colors. It computes the **minimum worst-case number of changes** in the second problem and the **minimum worst-case price** in the third. Whenever pointwise eventual stabilization is possible, a finite-state strategy with a uniform bound on changes exists.

For the predicate “some bit is one,” one change suffices but no finite query tree works. For “infinitely many bits are one,” every stream has a unique answer but even eventual stabilization is impossible. In contrast, the first bit is recoverable with one query.

## Monitors and recurrence

A finite deterministic graph has one outgoing transition per symbol at each state. A symbol is a tuple of bits. Every edge bears a set of colors. A color is true on an infinite word if it appears on infinitely many traversed edges. Each answer is valid according to a Boolean formula in these color truth values. State memory permits dependence on finite prefixes, for example by moving to an absorbing state. We ignore unreachable states.

For each strongly connected component $C$ let $W(C)$ be the answers valid on **every** infinite path staying in $C$, with any initial state in $C$. A singleton component without an internal edge has $W(C)$ equal to the entire answer set.

To find these sets, enumerate candidate recurrent color sets $I$. Keep only edges whose color sets are contained in $I$. A strongly connected component of this restricted graph realizes $I$ exactly when it has an internal edge and the union of its internal edge colors equals $I$. Indeed a closed walk can visit all its internal edges and return to its start. Conversely every infinite path eventually avoids all colors outside $I$ and eventually stays in one restricted component. All colors in $I$ must be represented on its internal edges.

Intersect the valid answers for each realized $I$ into the corresponding original component's $W(C)$. If any realized set allows no answer, the preceding construction yields a finite stem and repeated loop certifying pointwise failure. Different recurrent sets can have disjoint answer sets even when none is itself a pointwise failure.

## Eventual stabilization

An observer announces one answer before reading and one after each whole symbol. Its new answer can depend on its entire finite history. A change is a difference between consecutive announcements. No initial charge is made.

**Criterion.** An eventually correct stabilizing observer exists if and only if every reachable component has nonempty $W(C)$.

For sufficiency choose one common answer upon entering each component and keep it until departure. The graph of components is acyclic, so each word eventually stays in a final visited component. Finite prefixes have no effect on recurrent colors. The final answer is valid and at most the number of reachable components minus one changes occur.

For necessity suppose some reachable $C$ has no common answer. After entering $C$, any current answer fails on some internal infinite path. Strong connectivity lets the observer's current state reach that path without leaving $C$. If the observer is eventually correct, it must change within a finite continuation in $C$. Repeat at the new prefix. The concatenated word forces infinitely many changes. This contradiction needs no prior uniform change bound.

### An exact recurrence

For a previous output $a$ on entry to a component, define
$$
V(C,a)=\min_{b\in W(C)}
\left(\mathbf 1_{a\ne b}+\max_{D\text{ directly after }C} V(D,b)\right).
$$
The empty maximum is zero. At the initial entry omit the indicator. A reverse order on the component graph computes the values. Holding the minimizing choice until leaving a component attains this bound.

For the converse, fix any observer with finite worst-case change bound and any entry history, including its incoming announcement. Among finite extensions confined to $C$ choose one attaining the largest number of changes while in $C$, counting the entry announcement. Such a maximum exists because the counts are bounded integers. From the resulting prefix no further change is possible on any continuation inside $C$. Its current answer $b$ must belong to $W(C)$, since any internal path can be reached by appending a finite internal walk. At least $\mathbf 1_{a\ne b}$ changes have already been paid. Every outgoing component $D$ can be reached next by first taking an internal walk without changing this output. The remaining worst case is at least $V(D,b)$ by induction, including the change on entering $D$. This proves optimality even against strategies with arbitrary memory.

For each $n$ the examples count ones up to saturation at $n$ and ask for the parity of the final count. Each count state has a zero self-loop, forcing its parity on a word that stays there. The recurrence gives exactly $n$ changes. No fixed finite set of bit positions determines the answer.

## Finite random-access lookup

Let $B_a$ be the words rejecting answer $a$. A finite tree leaf reached through fixed bit tests is a clopen cylinder, possibly empty. Such a cylinder misses $B_a$ exactly when it misses its closure. Consequently replacing each $B_a$ by $\overline{B_a}$ preserves **every** finite tree and its price.

A state has a continuation rejecting $a$ exactly when it can reach a component $C$ with $a\notin W(C)$. A word belongs to $\overline{B_a}$ precisely when every prefix ends in a state with such a continuation. Keep just these states and their internal transitions to obtain a closed rejection graph. Applying **Streams.md** computes the finite optimum or a periodic conflict in the intersection of the closures. This conflict may be only a limit of counterexamples for different answers. The separate pointwise test distinguishes this case from an actual word rejecting every answer.

Finite lookup implies stabilization: after a finite prefix contains all positions used anywhere by the tree, evaluate it once and retain its answer. The examples show that neither reverse implication between consecutive tests is valid.

## Input and checks

Save **omega.py** and **test_omega.py** next to **streams.py** from **Streams.md** and the Universal Engine files. Call **omega.install()** for portfolio use. A problem contains **kind** equal to **omega**, **goal** equal to **point**, **stable** or **lookup**, a nonnegative integer **budget**, positive bit **costs**, the initial state **start**, a list **colors**, a transition **table**, and an **accept** dictionary of engine Boolean formulas. The transition at state $i$ and symbol $j$ is **table[i][j]**, a pair of destination index and edge color list. The symbol integer uses the first bit as the least significant. The pointwise goal ignores the budget. The other goals compare it with changes or query cost respectively.

The returned **conflict** concerns actual words, while **lookup.conflict** concerns closures. **monitor** records the minimum and a component-entry policy. Call **observe** on an iterable of symbol integers to run it. **verify** recomputes the component analysis and invokes the stream plan checker. These arguments are informal and the procedures may take exponential time or more. Run **python test_omega.py** for the examples and 180 comparisons against a separate closed-walk enumeration with two colors. With at most two recurring colors, a tour through one witness edge per color has length at most twice the state count. For the empty color set a simple cycle suffices.

## omega.py

```python
"""Three notions of solvability for a deterministic monitor of an infinite word."""
from functools import lru_cache
from collections import deque
from itertools import product
import engine
import streams

need = streams.require


def layout(p):
    need(type(p) is dict and set(p)=={"kind","goal","budget","costs","start",
                                      "colors","table","accept"})
    need(p["kind"]=="omega" and p["goal"] in ("point","lookup","stable"))
    need(type(p["budget"]) is int and p["budget"]>=0)
    c = p["costs"]
    need(type(c) is list and c and all(type(x) is int and x>0 for x in c))
    colors = p["colors"]
    need(type(colors) is list and all(type(x) is str and x for x in colors)
         and len(set(colors))==len(colors))
    t = p["table"]
    need(type(t) is list and type(p["start"]) is int and 0<=p["start"]<len(t))
    edges = []
    for i,row in enumerate(t):
        need(type(row) is list and len(row)==1<<len(c))
        for b,e in enumerate(row):
            need(type(e) is list and len(e)==2 and type(e[0]) is int and 0<=e[0]<len(t)
                 and type(e[1]) is list and all(x in colors for x in e[1]))
            edges.append((i,b,e[0],frozenset(e[1])))
    a = p["accept"]
    need(type(a) is dict and a and all(type(x) is str and x for x in a))
    for f in a.values():
        engine.truth(f,dict.fromkeys(colors,False))
    return edges


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError,KeyError,ValueError,IndexError,RecursionError):
        return False


def bounds(p):
    edges = layout(p)
    return dict(law="recurrent edge colors",states=len(p["table"]),edges=len(edges),
                color_subsets=1<<len(p["colors"]))


def paths(start,edges):
    routes = {start:[]}
    todo = deque([start])
    while todo:
        u = todo.popleft()
        for i,b,j,a in edges:
            if i==u and j not in routes:
                routes[j] = routes[u]+[b]
                todo.append(j)
    return routes


def partition(states,edges):
    access = {s:paths(s,edges) for s in states}
    pieces = []
    unseen = set(states)
    while unseen:
        v = min(unseen)
        group = {u for u in unseen if u in access[v] and v in access[u]}
        pieces.append(group)
        unseen -= group
    return pieces,access


def tour(entry,inside,access):
    # Visit every internal edge then return to the entry state.
    v = entry
    cycle = []
    for i,b,j,c in inside:
        cycle.extend(access[v][i])
        cycle.append(b)
        v = j
    return cycle+access[v][entry]


def classify(p):
    edges = layout(p)
    start = p["start"]
    reach = paths(start,edges)
    edges = [e for e in edges if e[0] in reach]
    groups,access = partition(reach,edges)
    zone = {i:k for k,g in enumerate(groups) for i in g}
    m = len(groups)
    exits = [set() for _ in groups]
    for i,b,j,c in edges:
        if zone[i]!=zone[j]:
            exits[zone[i]].add(zone[j])
    answers = sorted(p["accept"])
    safe = [set(answers) for _ in groups]
    conflict = None
    for bits in product((False,True),repeat=len(p["colors"])):
        env = dict(zip(p["colors"],bits))
        recurring = {k for k,v in env.items() if v}
        allowed = {a for a in answers if engine.truth(p["accept"][a],env)}
        if len(allowed)==len(answers):
            continue
        sub = [e for e in edges if e[3]<=recurring]
        parts,dist = partition(reach,sub)
        for part in parts:
            inside = [e for e in sub if e[0] in part and e[2] in part]
            if not inside or set().union(*(e[3] for e in inside))!=recurring:
                continue
            s = min(part)
            safe[zone[s]].intersection_update(allowed)
            if not allowed and conflict is None:
                conflict = dict(stem=reach[s],loop=tour(s,inside,dist))
    reject = {}
    for a in answers:
        live = {v for v in reach if any(a not in safe[zone[u]] for u in access[v])}
        reject[a] = dict(size=len(p["table"]),start=[start] if start in live else [],
                         edges=[[i,b,j] for i,b,j,c in edges if i in live and j in live])
    lookup = dict(kind="streams",costs=p["costs"],budget=p["budget"],reject=reject)
    components = [dict(states=sorted(groups[i]),safe=sorted(safe[i]),exits=sorted(exits[i]))
                  for i in range(m)]
    if any(not x for x in safe):
        return lookup,components,conflict,None

    @lru_cache(None)
    def dp(i,old):
        return min((int(old is not None and old!=a)+
                    max((dp(j,a)[0] for j in exits[i]),default=0),a) for a in safe[i])

    k,a = dp(zone[start],None)
    rules = [{old:list(dp(i,old)) for old in answers} for i in range(m)]
    watch = dict(initial=a,changes=k,policy=rules)
    return lookup,components,conflict,watch


def value(p,point,watch,tree):
    if p["goal"]=="point":
        return point is None
    if p["goal"]=="lookup":
        return tree["answer"]
    return watch is not None and watch["changes"]<=p["budget"]


def solve(p):
    if not recognizes(p):
        return None
    lookup,components,point,watch = classify(p)
    tree = streams.solve(lookup)
    return dict(answer=value(p,point,watch,tree),components=components,
                conflict=point,monitor=watch,lookup=tree)


def verify(p,z):
    try:
        lookup,components,point,watch = classify(p)
        tree = z["lookup"]
        expected = dict(answer=value(p,point,watch,tree),components=components,
                        conflict=point,monitor=watch,lookup=tree)
        return (engine.canonical(z)==engine.canonical(expected) and
                streams.verify(lookup,tree))
    except (TypeError,ValueError,KeyError,IndexError,RecursionError,ArithmeticError):
        return False


def observe(p,z,word):
    """Sequential output at time zero, then once after every complete symbol."""
    need(verify(p,z) and z["monitor"] is not None)
    zone = {v:i for i,c in enumerate(z["components"]) for v in c["states"]}
    v = p["start"]
    a = z["monitor"]["initial"]
    yield a
    for b in word:
        need(type(b) is int and 0<=b<len(p["table"][v]))
        w = p["table"][v][b][0]
        if zone[w]!=zone[v]:
            a = z["monitor"]["policy"][zone[w]][a][1]
        v = w
        yield a


def install():
    import sys
    engine.MODULES["omega"] = sys.modules[__name__]
```

## test_omega.py

```python
"""Finite checks for recurrent color semantics and changes."""
from itertools import product
from random import Random
from copy import deepcopy
import json
import engine
import omega


def make(table,colors,accept,budget=2):
    return dict(kind="omega",goal="stable",start=0,costs=[1],
                table=table,colors=colors,accept=accept,budget=budget)


def check(p):
    z = omega.solve(p)
    assert omega.verify(p,json.loads(json.dumps(z)))
    tampered = deepcopy(z)
    tampered["answer"] = not tampered["answer"]
    assert not omega.verify(p,tampered)
    return z


def counter(n):
    return make([[[i,["odd"] if i%2 else []],
                  [min(i+1,n),["odd"] if i%2 else []]] for i in range(n+1)],
                ["odd"],{"odd":"odd","even":["not","odd"]},n)


def examples():
    for n in range(1,9):
        p = counter(n)
        z = check(p)
        assert z["monitor"]["changes"]==n and "conflict" in z["lookup"]
        assert z["conflict"] is None
        data = list(omega.observe(p,z,[1]*n))
        assert sum(a!=b for a,b in zip(data,data[1:]))==n
        assert not check(dict(p,budget=n-1))["answer"]
    p = make([[[0,[]],[0,["one"]]]],["one"],{"yes":"one","no":["not","one"]})
    z = check(p)
    assert z["monitor"] is None and z["conflict"] is None
    assert "conflict" in z["lookup"]
    p = make([[[1,[]],[2,[]]],[[1,[]],[1,[]]],[[2,["one"]],[2,["one"]]]],
             ["one"],{"yes":"one","no":["not","one"]})
    z = check(p)
    assert z["lookup"]["price"]==1 and z["monitor"]["changes"]==1
    omega.install()
    z = engine.solve(dict(p,goal="lookup"))
    assert z["answer"] and engine.verify(dict(p,goal="lookup"),z)
    p = make([[[0,["a"]],[0,["b"]]]],["a","b"],
             {"first":["not","a"],"second":["not","b"]})
    z = check(p)
    assert z["conflict"] is not None
    assert len(z["conflict"]["loop"])>=2


def closed_walks():
    rng = Random(113)
    colors = ["a","b"]
    for _ in range(180):
        n = rng.randrange(1,5)
        table = [[[rng.randrange(n),[a for a in colors if rng.randrange(2)]]
                  for b in range(2)] for i in range(n)]
        opts = ["a","b",["and","a","b"],["not","a"],["xor","a","b"],True,False]
        accept = {k:rng.choice(opts) for k in "ABC"}
        p = make(table,colors,accept)
        _,groups,bad,watch = omega.classify(p)
        failure = False
        for group in groups:
            common = set(accept)
            for v in group["states"]:
                for k in range(1,2*n+1):
                    for word in product(range(2),repeat=k):
                        w,seen = v,set()
                        for b in word:
                            w,new = table[w][b]
                            seen.update(new)
                        if w==v:
                            env = {a:a in seen for a in colors}
                            ok = {a for a,f in accept.items() if engine.truth(f,env)}
                            common &= ok
                            failure |= not ok
            assert set(group["safe"])==common
        assert (bad is not None)==failure
        assert (watch is not None)==all(s["safe"] for s in groups)
    return 180


if __name__=="__main__":
    examples()
    print(closed_walks(),"closed-walk comparisons")
```

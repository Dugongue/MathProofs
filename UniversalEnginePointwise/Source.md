# Executable sources

Save this document as Source.md. Run the following extraction block once in the same directory. It creates a new directory named pointwise and refuses to overwrite it. From there run python -B regression.py and python -B audit.py. See [the interface](Interface.md) for usage. The first nine files are the extensions and checks. The remaining ten reproduce the original engine and nine registered modules.

~~~python
from pathlib import Path
import re
text = Path("Source.md").read_text(encoding="utf8")
pairs = re.findall(r"^### (\w+\.py)\n\n~~~python\n(.*?)^~~~(?=\n|\Z)", text, re.M | re.S)
if len(pairs) != 19 or len(dict(pairs)) != 19:
    raise ValueError("incomplete source")
dest = Path("pointwise")
dest.mkdir()
for name, body in pairs:
    (dest/name).write_bytes(body.encode("utf8"))
~~~

### extended.py

~~~python
"""Universal Engine registry extension. Use this script like engine.py."""
import sys
from dataclasses import astuple
from math import isqrt
import engine
import graphs
import propagation
import signed
import concentration
import tensor
import menus
from propagation import need,q


def parse(t):
    kind = t["kind"]
    if kind=="menu_growth":
        return menus.prepare(t)
    if kind=="signed_bound":
        need(set(t)=={"kind","case","minimum"})
        need(type(t["minimum"]) is int and t["minimum"]>=0)
        need(type(t["case"]) is list and len(t["case"])==8 and type(t["case"][7]) is list)
        return signed.Case(*t["case"][:7],tuple(t["case"][7]))
    if kind=="mean_bound":
        need(set(t)=={"kind","atoms","mass","maximize","threshold"})
        q(t["threshold"])
        need(type(t["atoms"]) is list and all(type(z) is list and len(z)==3 for z in t["atoms"]))
        return (*concentration._problem(t["atoms"],t["mass"],t["maximize"]),t["maximize"])
    need(kind=="failure_rank" and set(t)=={"kind","matrix"})
    m = t["matrix"]
    need(type(m) is list and m and type(m[0]) is list and m[0])
    need(all(type(r) is list and len(r)==len(m[0]) and
             all(type(v) is int and v in (0,1) for v in r) for r in m))
    return m


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def bounds(t):
    p = parse(t)
    if t["kind"]=="failure_rank":
        b,m = len(p),len(p[0])
        return {"law":"zero column","shape":[2*m+b+3,m+3,8*m+b+4]}
    if t["kind"]=="menu_growth":
        return {"law":"periodic affine cells","period":p[1],"ray":[p[2],p[3]]}
    return {"law":t["kind"]}


def solve(t):
    p = parse(t)
    if t["kind"]=="menu_growth":
        return menus.analyze(t)
    if t["kind"]=="signed_bound":
        z = signed.scan(p)
        return {"answer":signed.verify(p,z)>=t["minimum"],"moments":list(astuple(z)[1:])}
    if t["kind"]=="mean_bound":
        z = concentration.solve(*p)
        h,v = q(t["threshold"]),q(z["mean"])
        return {"answer":v<=h if t["maximize"] else v>=h,"optimum":z}
    cover = []
    for j,col in enumerate(zip(*p)):
        if not any(col):
            return {"answer":True,"column":j}
        cover.append(col.index(1))
    return {"answer":False,"cover":cover}


def verify(t,z):
    try:
        p = parse(t)
        need(type(z) is dict and type(z["answer"]) is bool)
        if t["kind"]=="menu_growth":
            return engine.canonical(z)==engine.canonical(menus.analyze(t))
        if t["kind"]=="signed_bound":
            need(set(z)=={"answer","moments"} and type(z["moments"]) is list)
            r = signed.Report(p,*z["moments"])
            return z["answer"] is (signed.verify(p,r)>=t["minimum"])
        if t["kind"]=="mean_bound":
            cert = z["optimum"]
            need(set(z)=={"answer","optimum"} and type(cert) is dict)
            need(concentration.verify(p[0],p[1],cert,p[2]))
            v,h = q(cert["mean"]),q(t["threshold"])
            return z["answer"] is (v<=h if p[2] else v>=h)
        if z["answer"]:
            j = z["column"]
            return (set(z)=={"answer","column"} and type(j) is int and
                    0<=j<len(p[0]) and all(r[j]==0 for r in p))
        cover = z["cover"]
        return (set(z)=={"answer","cover"} and type(cover) is list and len(cover)==len(p[0])
                and all(type(i) is int and 0<=i<len(p) and p[i][j] for j,i in enumerate(cover)))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError,AttributeError):
        return False


def register():
    for k in ("affine_cover","failure_tree"):
        engine.MODULES[k] = propagation
    for k in ("signed_bound","mean_bound","failure_rank","menu_growth"):
        engine.MODULES[k] = sys.modules[__name__]


def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def window(lo,hi,first):
    """Exact finite portfolio. Every column is one even target, every row a candidate."""
    need(type(lo) is type(hi) is int and 4<=lo<=hi and lo%2==hi%2==0)
    need(type(first) is list and first and all(type(p) is int and p>=2 for p in first))
    need(len(set(first))==len(first))
    table = [[int(prime(p) and prime(n-p)) for n in range(lo,hi+1,2)] for p in first]
    task = dict(kind="failure_rank",matrix=table)
    z = solve(task)
    need(verify(task,z))
    t = tensor.failure_tensor(table)
    need(t.verify(t.upper()))
    result = {"shape":list(t.shape),"rank":t.r+int(not z["answer"]),"evidence":z}
    if z["answer"]:
        v = tuple(int(j==z["column"]) for j in range(len(table[0])))
        need(t.decode(t.encode(v))==v)
        result["missed_target"] = lo+2*z["column"]
    else:
        edges = [[i for i,b in enumerate(col) if b] for col in zip(*table)]
        g = dict(kind="graphs",task="catalyst",vertices=len(first),edges=edges,budget=2**len(first))
        opt = graphs.solve(g)
        need(graphs.verify(g,opt) and opt["answer"])
        cert = opt["certificate"]
        result["minimum_menu"] = [p for p,on in zip(first,cert["witness"]) if on]
        result["minimizers"] = cert["count"]
        result["graph"] = opt
    return result


register()
if __name__=="__main__":
    sys.exit(engine.main())
~~~

### audit.py

~~~python
"""Reproducible examples. A proof of a model implication is scoped to the model."""
import json
import extended
import engine
import propagation as p
import concentration
import signed


def examples():
    signed_case = dict(kind="signed_bound",case=[1328,605,723,3,9,3,3,[3]],minimum=2)
    # Alternative sufficient conditions for the same even n at sufficiently large scale.
    # x = 2A/M, y = B/M in one signed row. j refers to one fourth-root population.
    cover = dict(kind="affine_cover",variables=["x","y","j"],
                 given=[[{"j":-1},"<","-0.387089"],[{"j":1},"<=",1]],
                 goals=[[{"y":1,"x":-1},">","-0.732"],[{"j":1},">=","0.606346"]])
    thin = dict(kind="menu_growth",offset=0,
                rule=["or",["=",{"p":1},3],["=",{"p":2,"n":-1},0]])
    mean = dict(kind="mean_bound",atoms=[["a","1/4","1/3"],["b",1,"1/2"]],
                mass=1,maximize=False,threshold="11/24")
    tree = dict(kind="failure_tree",base=8,rho="18/5",actions=[[[1,1]],[[0]*7]])
    rank = dict(kind="failure_rank",matrix=[[1,0],[0,0]])
    return dict(signed=signed_case,cover=cover,menu=thin,mean=mean,tree=tree,rank=rank)


def run():
    cases = examples()
    results = {}
    for name,t in cases.items():
        proof = engine.solve(t)
        p.need(engine.verify(t,proof))
        results[name] = proof["evidence"]["test"]
    # Hypothetical inputs and illustrative costs. No estimate is inferred from its price.
    offers = [[2,[[{"x":1},"<=","0.4"]]],
              [2,[[{"y":-1},"<=","0.3"]]],
              [7,[[{"j":-1},"<=","-0.607"]]],
              [1,[[{"j":1},"<=","0.35"]]]]
    repair = p.frontier(cases["cover"],offers)
    p.need(p.verify_frontier(cases["cover"],offers,repair))
    results["hypothetical"] = dict(offers=offers,selected=repair["selected"],
                                     cost=repair["proof"]["certificate"]["optimum"])
    results["isolated"] = p.solve(dict(kind="failure_tree",base=8,rho="18/5",actions=[[[]]]))
    for first in ([3],[3,5,7,11,13,17,19,23,29,31,37]):
        r = extended.window(100,120,first)
        results["window_"+str(len(first))] = {k:v for k,v in r.items() if k!="graph"}
    c = signed.Case(1328,605,723,3,9,3,3)
    results["bounds_at_1328"] = {k:str(signed.scan(c).bound(k)) for k in
                                  ("signed","switched","joined")}
    results["zero_prime_relaxation"] = {k:[str(v) for v in pair] for k,pair
                                       in concentration.sharp_bounds().items()}
    # The universal goal stays outside the supported languages.
    results["goldbach_all"] = engine.probe({"kind":"all_even_prime_pairs"})
    return results


if __name__=="__main__":
    import sys
    if len(sys.argv)==1:
        print(json.dumps(run(),indent=2))
    else:
        print(json.dumps(examples()[sys.argv[1]],indent=2))
~~~

### propagation.py

~~~python
"""Exact implication, priced repairs and branching certificates."""
from fractions import Fraction as Q
from itertools import product


def need(ok):
    if not ok:
        raise ValueError("invalid observation, schema or certificate")


def q(x):
    need(type(x) in (int,str))
    return Q(x)


def dot(a,b):
    return sum((x*y for x,y in zip(a,b)), Q(0))


def satisfies(row,x):
    a,b,strict = row
    v = dot(a,x)
    return v < b if strict else v <= b


def decide(rows,n):
    m = len(rows)
    live = [(a,b,s,tuple(Q(i == j) for j in range(m)))
            for i,(a,b,s) in enumerate(rows)]
    stack,cols = [],set(range(n))
    while True:
        keep = {}
        for a,b,s,d in live:
            scale = next((abs(x) for x in a if x), None)
            if scale is None:
                if b < 0 or (b == 0 and s):
                    return {"dual":list(map(str,d))}
                continue
            key = tuple(x/scale for x in a)
            score = (b/scale, not s)
            if key not in keep or score < keep[key][0]:
                keep[key] = (score,(a,b,s,d))
        live = [v[1] for v in keep.values()]
        if not live:
            break
        def cost(j):
            return (sum(a[j]>0 for a,*_ in live)*sum(a[j]<0 for a,*_ in live),j)
        k = min(cols,key=cost)
        cols.remove(k)
        pos = [r for r in live if r[0][k]>0]
        neg = [r for r in live if r[0][k]<0]
        stack.append((k,pos,neg))
        live = [r for r in live if r[0][k]==0]
        for a,b,s,d in pos:
            for h,j,t,e in neg:
                u,v = -h[k],a[k]
                live.append((tuple(u*x+v*y for x,y in zip(a,h)),u*b+v*j,s or t,
                             tuple(u*x+v*y for x,y in zip(d,e))))
    x = [Q(0)]*n
    for k,pos,neg in reversed(stack):
        def bound(r):
            return (r[1]-dot(r[0],x))/r[0][k]
        lo = max(map(bound,neg),default=None)
        hi = min(map(bound,pos),default=None)
        if lo is None:
            x[k] = Q(0) if hi is None else hi-1
        else:
            x[k] = lo+1 if hi is None else (lo+hi)/2
    need(all(satisfies(r,x) for r in rows))
    return {"point":list(map(str,x))}


def replay(rows,n,cert):
    """Arithmetic replay, no elimination or search."""
    need(type(cert) is dict)
    if set(cert) == {"point"}:
        need(type(cert["point"]) is list)
        x = list(map(q,cert["point"]))
        need(len(x)==n and all(satisfies(r,x) for r in rows))
        return True
    need(set(cert)=={"dual"} and type(cert["dual"]) is list)
    d = list(map(q,cert["dual"]))
    need(len(d)==len(rows) and all(v>=0 for v in d) and any(d))
    for j in range(n):
        need(dot(d,[a[j] for a,b,s in rows])==0)
    b = dot(d,[b for a,b,s in rows])
    need(b<0 or (b==0 and any(v and r[2] for v,r in zip(d,rows))))
    return False


def row(item,names,goal=False):
    need(type(item) is list and len(item)==3)
    a,op,b = item
    need(type(a) is dict and a.keys()<=set(names))
    need(op in ((">",">=") if goal else ("<","<=")))
    return tuple(q(a.get(i,0)) for i in names),q(b),op in ("<",">=")


def parse(t):
    need(type(t) is dict)
    if t["kind"]=="affine_cover":
        need(set(t)=={"kind","variables","given","goals"})
        names = t["variables"]
        need(type(names) is list and all(type(i) is str and i for i in names))
        need(len(set(names))==len(names))
        need(type(t["given"]) is list and type(t["goals"]) is list and t["goals"])
        data = [row(z,names) for z in t["given"]]
        return len(names),data,[row(z,names,True) for z in t["goals"]]
    need(t["kind"]=="failure_tree" and set(t)=={"kind","base","rho","actions"})
    actions,base,rho = t["actions"],t["base"],q(t["rho"])
    need(type(actions) is list and actions and type(base) is int and base>=2 and rho>=1)
    n = len(actions)
    rows = []
    for i,choices in enumerate(actions):
        need(type(choices) is list)
        for kids in choices:
            need(type(kids) is list and len(kids)<=base)
            need(all(type(j) is int and 0<=j<n for j in kids))
            rows.append((tuple(rho*(i==j)-kids.count(j) for j in range(n)),Q(0),True))
    rows.extend((tuple(-Q(i==j) for j in range(n)),Q(0),True) for i in range(n))
    return n,[],rows


def recognizes(t):
    try:
        parse(t)
        return True
    except (KeyError,ValueError,TypeError,ArithmeticError):
        return False


def bounds(t):
    n,a,b = parse(t)
    return {"law":t["kind"],"coordinates":n,"rows":len(a)+len(b)}


def solve(t):
    n,a,b = parse(t)
    proof = decide(a+b,n)
    ans = ("point" in proof)==(t["kind"]=="failure_tree")
    result = {"answer":ans,"certificate":proof}
    if a:
        result["premises"] = decide(a,n)
    return result


def verify(t,result):
    try:
        n,a,b = parse(t)
        need(type(result) is dict and set(result)==(
            {"answer","certificate","premises"} if a else {"answer","certificate"}))
        if a:
            replay(a,n,result["premises"])
        exists = replay(a+b,n,result["certificate"])
        return result["answer"] is (exists==(t["kind"]=="failure_tree"))
    except (KeyError,ValueError,TypeError,ArithmeticError,IndexError):
        return False


def frontier(t,offers):
    """Cheapest consistent hypotheses implying some goal. Prices are user input."""
    import graphs
    n,a,b = parse(t)
    need(t["kind"]=="affine_cover" and type(offers) is list)
    rows,prices = [],[]
    for item in offers:
        need(type(item) is list and len(item)==2)
        price,extra = item
        need(type(price) is int and price>0 and type(extra) is list and extra)
        rows.append([row(r,t["variables"]) for r in extra])
        prices.append([0,price])
    cuts,witnesses = [],[]
    while True:
        task = {"kind":"graphs","domains":[2]*len(offers),"costs":prices,
                "constraints":cuts}
        result = graphs.solve(task)
        need(graphs.verify(task,result))
        if not result["answer"]:
            return {"outcome":"no consistent repair","excluded":witnesses,
                    "graph":task,"proof":result}
        selected = result["certificate"]["witness"]
        ids = [i for i,v in enumerate(selected) if v]
        extra = [r for i in ids for r in rows[i]]
        data = decide(a+extra,n)
        if "dual" in data:
            scope,banned = ids,1
            witnesses.append({"inconsistent":ids,"proof":data})
        else:
            trial = decide(a+extra+b,n)
            if "dual" in trial:
                return {"outcome":"conditional","selected":ids,"excluded":witnesses,
                        "graph":task,"proof":result,"premises":data,"conclusion":trial}
            x = list(map(q,trial["point"]))
            scope = [i for i,group in enumerate(rows) if not all(satisfies(r,x) for r in group)]
            banned = 0
            witnesses.append({"adversary":trial["point"]})
        cuts.append({"scope":scope,"allowed":[list(z) for z in product((0,1),repeat=len(scope))
                                             if any(v!=banned for v in z)]})


def compile_tree(base,rho,states):
    """One local polyhedron per state and one goal per digit. Bad means goal fails."""
    need(type(base) is int and base>=2 and type(states) is list and states)
    actions,proofs = [],[]
    for item in states:
        need(set(item)=={"variables","given","children"})
        kids = item["children"]
        need(type(kids) is list and len(kids)==base)
        need(all(type(z) is list and len(z)==2 and type(z[0]) is int and
                 0<=z[0]<len(states) for z in kids))
        t = dict(kind="affine_cover",variables=item["variables"],given=item["given"],
                 goals=[z[1] for z in kids])
        n,a,b = parse(t)
        state,records = [],[]
        for mask in product((0,1),repeat=base):
            rows = a+[r if bad else (tuple(-v for v in r[0]),-r[1],not r[2])
                      for r,bad in zip(b,mask)]
            p = decide(rows,n)
            if replay(rows,n,p):
                state.append([z[0] for z,bad in zip(kids,mask) if bad])
            records.append(p)
        actions.append(state)
        proofs.append(records)
    task = dict(kind="failure_tree",base=base,rho=rho,actions=actions)
    return task,proofs


def verify_frontier(t,offers,out):
    """Replay each learned exclusion, the final graph optimum and the selected implication."""
    import graphs,engine
    try:
        n,a,b = parse(t)
        need(t["kind"]=="affine_cover" and type(offers) is list)
        groups,prices = [],[]
        for price,extra in offers:
            need(type(price) is int and price>0 and type(extra) is list and extra)
            groups.append([row(z,t["variables"]) for z in extra])
            prices.append([0,price])
        constraints = []
        for w in out["excluded"]:
            if "adversary" in w:
                need(replay(a+b,n,{"point":w["adversary"]}))
                x = list(map(q,w["adversary"]))
                scope = [i for i,g in enumerate(groups) if any(not satisfies(r,x) for r in g)]
                reject = 0
            else:
                scope = w["inconsistent"]
                need(all(type(i) is int and 0<=i<len(groups) for i in scope))
                need(not replay(a+[r for i in scope for r in groups[i]],n,w["proof"]))
                reject = 1
            constraints.append(dict(scope=scope,allowed=[list(u) for u in
                product((0,1),repeat=len(scope)) if u!=(reject,)*len(scope)]))
        task = dict(kind="graphs",domains=[2]*len(groups),costs=prices,constraints=constraints)
        need(engine.canonical(task)==engine.canonical(out["graph"]))
        z = out["proof"]
        need(graphs.verify(task,z))
        if not z["answer"]:
            return out["outcome"]=="no consistent repair" and "selected" not in out
        ids = [i for i,on in enumerate(z["certificate"]["witness"]) if on]
        need(engine.canonical(ids)==engine.canonical(out["selected"]))
        data = a+[r for i in ids for r in groups[i]]
        return (out["outcome"]=="conditional" and replay(data,n,out["premises"])
                and not replay(data+b,n,out["conclusion"]))
    except (ValueError,TypeError,KeyError,IndexError,ArithmeticError,AttributeError):
        return False
~~~

### alternatives.py

~~~python
"""A complementary pair of integral rank instances for a rational implication."""
from math import isqrt, lcm
from fractions import Fraction as Q
import propagation as p
import tensor


def four(n):
    p.need(type(n) is int and n>=0)
    factor,m = 1,n
    while m and m%4==0:
        factor,m = 2*factor,m//4
    for a in range(min(5,isqrt(m)+1)):
        for b in range(min(4096,isqrt(m-a*a)+1)):
            pair = tensor.two_squares(m-a*a-b*b)
            if pair is not None:
                v = [factor*x for x in (a,b,*pair)]
                if sum(x*x for x in v)==n:
                    return v
    for a in range(isqrt(n)+1):
        for b in range(isqrt(n-a*a)+1):
            v = n-a*a-b*b
            for c in range(isqrt(v)+1):
                d = isqrt(v-c*c)
                if c*c+d*d==v:
                    return [a,b,c,d]
    raise ArithmeticError("missing four squares")


def integers(v):
    m = lcm(*(x.denominator for x in v))
    return [int(x*m) for x in v]


class Alternative:
    """side='point' for feasible rows and 'dual' for their inconsistency."""
    def __init__(self,task,side):
        n,a,b = p.parse(task)
        self.rows = a+b
        self.n = n
        self.side = side
        p.need(side in ("point","dual"))
        raw = [list(u)+[-v] for u,v,_ in self.rows]+[[Q(0)]*n+[Q(-1)]]
        self.scales = [lcm(*(x.denominator for x in u)) for u in raw]
        matrix = [integers(u) for u in raw]
        strict = [int(s) for _,_,s in self.rows]+[1]
        m = len(raw)
        if side=="point":
            self.width = n+1
            self.checks = [([-x for x in u],v) for u,v in zip(matrix,strict)]
            equal = []
        else:
            self.width = m
            self.checks = [([int(i==j) for i in range(m)],0) for j in range(m)]+[(strict,1)]
            equal = list(zip(*matrix))
        def linear(u):
            return [(x,j+1,0) for j,x in enumerate(u) if x]
        equations = [linear(u) for u in equal]
        for k,(u,h) in enumerate(self.checks):
            start = self.width+4*k+1
            equations.append(linear(u)+[(-h,0,0)]+[(-1,j,j) for j in range(start,start+4)])
        self.instance = tensor.compile_system(self.width+4*len(self.checks),equations)

    def encode(self,cert):
        p.need(p.replay(self.rows,self.n,cert)==(self.side=="point"))
        z = list(map(p.q,cert[self.side]))
        if self.side=="point":
            v = integers(z+[Q(1)])
        else:
            z.append(-p.dot(z,[b for a,b,s in self.rows]))
            v = integers([x/h for x,h in zip(z,self.scales)])
        extra = []
        for u,h in self.checks:
            extra.extend(four(sum(x*y for x,y in zip(u,v))-h))
        return self.instance.encode(v+extra)

    def decode(self,terms):
        v = self.instance.decode(terms)[:self.width]
        if self.side=="point":
            z = [Q(x,v[-1]) for x in v[:-1]]
        else:
            z = [x*h for x,h in zip(v[:-1],self.scales)]
        cert = {self.side:list(map(str,z))}
        p.need(p.replay(self.rows,self.n,cert)==(self.side=="point"))
        return cert
~~~

### menus.py

~~~python
"""Audit a fixed linear integer rule for selecting first summands."""
from math import lcm
import operator
import arithmetic
from propagation import need

OPS = {"=":operator.eq, "!=":operator.ne, "<":operator.lt, ">":operator.gt,
       "<=":operator.le, ">=":operator.ge}


def prepare(task):
    need(set(task)=={"kind","rule","offset"} and task["kind"]=="menu_growth")
    r = task["offset"]
    need(type(r) is int and r >= 0 and r%2 == 0)
    _,code = arithmetic._parse({"kind":"arithmetic","prefix":[["exists","n"],["exists","p"]],
                                "formula":task["rule"]})
    period = lcm(*(m for op,a,b,m in (z for z in code if len(z)==4) if m))
    L = 2*period*lcm(*(abs(a[1]) for op,a,b,m in (z for z in code if len(z)==4) if a[1]))
    return code,period,L,r


def matches(code,n,p):
    stack = []
    for z in code:
        op = z[0]
        if op=="constant":
            stack.append(z[1])
        elif op=="not":
            stack.append(not stack.pop())
        elif op in ("and","or"):
            parts = [stack.pop() for _ in range(z[1])]
            stack.append((all if op=="and" else any)(parts))
        else:
            _,(a,b),c,m = z
            v = a*n+b*p
            stack.append(((v-c)%m==0) == (op=="mod") if m else OPS[op](v,c))
    return stack[0]


def analyze(task):
    code,M,L,r = prepare(task)
    cuts = {(0,2),(L,r-1)}
    T = 4
    for z in code:
        if len(z)!=4 or z[-1]:
            continue
        _,(a,b),c,_ = z
        if b:
            h,k = -a*L//b,(c-a*r)//b
            cuts.update(((h,k),(h,k+1)))
        elif a:
            T = max(T,abs(c-a*r)+1)
    cuts = sorted(cuts)
    cuts = cuts[cuts.index((0,2)):cuts.index((L,r-1))+1]
    # Include discarded boundaries when computing the stable ordering.
    all_offsets = [abs(r-1),2]+[abs((c-a*r)//b)+1 for _,(a,b),c,m in
                               (z for z in code if len(z)==4) if b and not m]
    T = max(T,2*max(all_offsets)+M+1)
    forms = []
    for (a,b),(c,d) in zip(cuts,cuts[1:]):
        lo,hi = a*T+b,c*T+d
        for delta in range(min(M,hi-lo)):
            if not matches(code,L*T+r,lo+delta):
                continue
            if c>a:
                return {"answer":True,"ray":[L,r],"start":T,"period":M,
                        "first":[a,b+delta],"stop":[c,d]}
            forms.extend([a,k] for k in range(b+delta,d,M))
    # For every form pick the growing summand and its divisor at t=T.
    divisors = [(a*T+b if a else L*T+r-b) for a,b in forms]
    need(all(d>=2 for d in divisors))
    step = lcm(*divisors)
    return {"answer":False,"ray":[L,r],"start":T,"forms":forms,
            "divisors":divisors,"missed_progression":[L*(T+step)+r,L*step]}
~~~

### signed.py

~~~python
"""Exact finite signed sieve and rational joins. Run directly for tests."""
from dataclasses import dataclass, replace
from fractions import Fraction as F
from functools import lru_cache
from math import ceil
from typing import Mapping


def _need(ok, message):
    if not ok:
        raise ValueError(message)


def _q(x):
    _need(type(x) in (int, F), "expected an integer or Fraction")
    return F(x)


@dataclass(frozen=True)
class Case:
    n: int
    lo: int
    hi: int
    y: int
    z: int
    t: int
    u: int
    remove: tuple = (3,)

    def __post_init__(self):
        _need(all(type(x) is int for x in
                  (self.n, self.lo, self.hi, self.y, self.z, self.t, self.u)),
              "use integer parameters")
        _need(self.n % 2 == 0 and 2 <= self.lo <= self.n//2 <= self.hi < self.n,
              "need a positive even target centered inside the interval")
        _need(2 <= self.y <= self.z < self.lo and (self.z+1)**3 > self.hi,
              "invalid marking thresholds")
        _need(2 <= self.t <= self.lo and 2 <= self.u <= self.lo,
              "a switch must retain every prime")
        _need(type(self.remove) is tuple and
              all(type(k) is int and k >= 2 for k in self.remove) and
              tuple(sorted(set(self.remove))) == self.remove,
              "only distinct increasing composite factor counts")

    @property
    def target(self):
        return self.n, self.lo, self.hi

    @property
    def plan(self):
        return self.y, self.z, self.t, self.u, self.remove

    def domain(self):
        return range(max(self.lo, self.n-self.hi),
                     min(self.hi, self.n-self.lo)+1)


@lru_cache(maxsize=65536)
def _factors(m):
    factors = []
    d = 2
    while d*d <= m:
        while m % d == 0:
            factors.append(d)
            m //= d
        d += 1 if d == 2 else 2
    if m > 1:
        factors.append(m)
    return tuple(factors)


@dataclass(frozen=True)
class Report:
    case: Case
    C: int
    A: int
    E: int
    B: int
    D: int
    N: int
    gap: int

    def __post_init__(self):
        _need(type(self.case) is Case and all(type(k) is int for k in
              (self.C, self.A, self.E, self.B, self.D, self.N, self.gap)),
              "invalid report type")

    def bound(self, channel="joined"):
        """Arithmetic of a report. Use verify first on untrusted input."""
        s = F(self.E-self.B, 2)
        v = F(self.D-self.N)
        _need(channel in ("signed", "switched", "joined"), "unknown channel")
        cap = {"signed": s, "switched": v, "joined": (s+v-self.gap)/2}[channel]
        return F(self.C-self.A, 4) - cap/2


def scan(case):
    """Compute the integer moments without counting prime pairs directly."""
    _need(type(case) is Case, "expected Case")
    C = A = E = B = D = N = gap = 0
    for j in case.domain():
        m = case.n-j
        f = _factors(m)
        if f[0] < case.y:
            continue
        k = sum(v <= case.z for v in f)
        g = _factors(j)
        if len(g) == 1:
            C += 2-k
            A += (2-k)*(-1)**len(f)
        if len(f) != 3 or k != 1:
            continue
        e = int(g[0] >= case.t)
        d = int(g[0] >= case.u)
        b = e*(-1)**len(g)
        removed = d*int(len(g) in case.remove)
        E += e
        B += b
        D += d
        N += removed
        gap += abs((e-b)//2 - (d-removed))
    return Report(case, C, A, E, B, D, N, gap)


def verify(case, report):
    """Replay against an independently specified target and plan, or reject."""
    _need(type(case) is Case and type(report) is Report and report.case == case,
          "target, interval or weights mismatch")
    _need(scan(case) == report, "incorrect integer moments")
    floor = max(0, ceil(report.bound()))
    # Off-diagonal ordered pairs come in twos.
    parity = int(len(_factors(case.n//2)) == 1)
    return floor + ((parity-floor) % 2)


@dataclass(frozen=True)
class Symbol:
    """A shared uncertainty has an explicit originating plan and name."""
    case: Case
    name: str

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.name) is str and self.name,
              "invalid symbol")


@dataclass(frozen=True)
class Affine:
    """Conditional lower row intercept + sum(coefficient * symbol)."""
    case: Case
    intercept: F
    terms: tuple = ()

    def __post_init__(self):
        _need(type(self.case) is Case and type(self.terms) is tuple,
              "expected a case and tuple of terms")
        _q(self.intercept)
        used = set()
        for pair in self.terms:
            _need(type(pair) is tuple and len(pair) == 2, "bad term")
            key, value = pair
            _need(type(key) is Symbol and key.case == self.case and key not in used,
                  "duplicate symbol or incorrect target/weights")
            _q(value)
            used.add(key)

    def at(self, point):
        return _q(self.intercept) + sum(v*_q(point[k]) for k, v in self.terms)


def affine_bound(case, channel="joined"):
    """Express a sieve row over plan-qualified integer moments."""
    numerators = {
        "signed":   (2, -2, -2, 2,  0, 0, 0),
        "switched": (2, -2,  0, 0, -4, 4, 0),
        "joined":   (2, -2, -1, 1, -2, 2, 2),
    }
    _need(channel in numerators, "unknown channel")
    names = ("C", "A", "E", "B", "D", "N", "gap")
    return Affine(case, 0, tuple((Symbol(case, k), F(v, 8))
                                for k, v in zip(names, numerators[channel]) if v))


@dataclass(frozen=True)
class Dual:
    weight: F
    margin: F
    witness: tuple


def dual(left: Affine, right: Affine, box: Mapping):
    """Exact conditional minimax of two rows over a common rational box."""
    _need(type(left) is type(right) is Affine and left.case.target == right.case.target,
          "different target counts")
    a, b = dict(left.terms), dict(right.terms)
    keys = tuple(dict.fromkeys((*a, *b)))
    _need(set(keys) == set(box), "missing or surplus interval")
    low, high = {}, {}
    slopes, cuts = {}, {F(0), F(1)}
    for k in keys:
        low[k], high[k] = map(_q, box[k])
        _need(low[k] <= high[k], "reversed interval")
        slopes[k] = _q(a.get(k, 0))-b.get(k, 0)
        if slopes[k]:
            root = -_q(b.get(k, 0))/slopes[k]
            if 0 < root < 1:
                cuts.add(root)

    def endpoint(t, sign):
        out = {}
        for k in keys:
            v = b.get(k, 0) + t*slopes[k]
            # Break ties by minimizing or maximizing the slope.
            out[k] = low[k] if (v, sign*slopes[k]) >= (0, 0) else high[k]
        return out

    def value(t):
        point = endpoint(t, 1)
        return t*left.at(point)+(1-t)*right.at(point)

    weight = max(sorted(cuts), key=value)
    margin = value(weight)
    lower, upper = endpoint(weight, 1), endpoint(weight, -1)
    if weight == 0:
        point = lower
    elif weight == 1:
        point = upper
    else:
        v = left.at(lower)-right.at(lower)
        w = left.at(upper)-right.at(upper)
        ratio = -v/(w-v) if w != v else F(0)
        point = {k: lower[k]+ratio*(upper[k]-lower[k]) for k in keys}
    _need(all(low[k] <= point[k] <= high[k] for k in keys) and
          max(left.at(point), right.at(point)) == margin, "dual witness failed")
    return Dual(weight, margin, tuple(point.items()))


@dataclass(frozen=True)
class Coverage:
    targets: tuple
    weight: F
    energy: F

    @property
    def at_most(self):
        return min(len(self.targets), self.energy.numerator//self.energy.denominator)

    def covers(self, target):
        _need(type(target) is tuple and all(type(v) is int for v in target)
              and target in self.targets, "outside finite scope")
        _need(self.at_most == 0, "an exception count does not locate exceptions")
        return True


def _positive_square(losses):
    """Minimize sum(max(0, t*x+(1-t)*y)^2), including all breakpoints."""
    cuts = {F(0), F(1)}
    for x, y in losses:
        if x != y:
            r = -y/(x-y)
            if 0 < r < 1:
                cuts.add(r)
    grid = sorted(cuts)
    for l, r in zip(grid, grid[1:]):
        mid = (l+r)/2
        active = [(x-y, y) for x, y in losses if y+(x-y)*mid > 0]
        q = sum(v*v for v, y in active)
        if q:
            cuts.add(max(l, min(r, -sum(v*y for v, y in active)/q)))

    def energy(t):
        return sum((max(F(0), y+(x-y)*t)**2 for x, y in losses), F(0))

    t = min(sorted(cuts), key=energy)
    return t, energy(t)


def coverage(left, right, scale=1):
    """Join two finite channels. Each is an iterable of (Case, Report, mode)."""
    scale = _q(scale)
    _need(scale > 0, "positive scale required")

    def table(channel):
        data = {}
        policy = None
        for case, report, mode in channel:
            verify(case, report)
            _need(case.target not in data, "repeated target")
            if policy is None:
                policy = (case.plan, mode)
            _need(policy == (case.plan, mode), "changing weights within a channel")
            data[case.target] = 1-report.bound(mode)/scale
        return data

    a, b = table(left), table(right)
    _need(a and a.keys() == b.keys(), "mismatched or empty finite scopes")
    targets = tuple(sorted(a))
    t, e = _positive_square([(a[k], b[k]) for k in targets])
    return Coverage(targets, t, e)


def gram_budget(size, xx, xy, yy, uncontrolled=0):
    """Conditional count only. Inputs are joint moments on one common core."""
    _need(type(size) is int and type(uncontrolled) is int and
          0 <= uncontrolled <= size, "invalid scope size")
    a, b, c = map(_q, (xx, xy, yy))
    _need(a >= 0 and c >= 0 and b*b <= a*c, "Gram matrix is not PSD")
    _need(size > uncontrolled or a == b == c == 0, "empty controlled set")
    curvature = a-2*b+c
    t = max(F(0), min(F(1), (c-b)/curvature)) if curvature else F(0)
    energy = t*t*a + 2*t*(1-t)*b + (1-t)**2*c
    return min(size, uncontrolled + energy.numerator//energy.denominator)


def self_test():
    """Small exhaustive checks, explicit crossovers and rejection tests."""
    from itertools import product

    def check(ok):
        if not ok:
            raise AssertionError("signed certificate self-test failed")

    def rejects(f):
        try:
            f()
        except ValueError:
            return
        raise AssertionError("invalid input accepted")

    def prime(k):
        return k >= 2 and all(k % v for v in range(2, k) if v*v <= k)

    c = Case(1328, 605, 723, 3, 9, 3, 3)
    r = scan(c)
    check(r == Report(c, 13, 7, 4, -2, 4, 1, 2))
    check(r.bound("signed") == r.bound("switched") == 0)
    check(r.bound() == F(1, 2) and verify(c, r) == 2)
    check(sum(prime(j) and prime(c.n-j) for j in c.domain()) == 2)
    for channel in ("signed", "switched", "joined"):
        formula = affine_bound(c, channel)
        points = {key: getattr(r, key.name) for key, _ in formula.terms}
        check(formula.at(points) == r.bound(channel))
    rejects(lambda: verify(c, replace(r, A=r.A+1)))
    rejects(lambda: verify(replace(c, y=4), r))
    rejects(lambda: verify(replace(c, n=c.n+2), r))
    rejects(lambda: replace(c, z=7))
    rejects(lambda: replace(c, remove=(1,)))
    rejects(lambda: replace(c, lo=605.0))

    tested = 0
    for n in range(32, 402, 2):
        z = 2
        while (z+1)**3 <= n:
            z += 1
        for width, y, t, u, ks in product(
                (0, n//4), (2, 3), (2, 4), (3, 5), ((), (3,), (2, 4))):
            case = Case(n, n//2-width, n//2+width, y, z, t, u, ks)
            data = scan(case)
            true = sum(prime(j) and prime(n-j) for j in case.domain())
            check(verify(case, data) <= true)
            check(data.bound() >= max(data.bound("signed"), data.bound("switched")))
            check(type(data.bound("switched")) is F)
            tested += 1

    a = Case(1166, 491, 675, 3, 10, 3, 3)
    b = Case(1298, 583, 715, 3, 10, 3, 3)
    left = [(k, scan(k), "signed") for k in (a, b)]
    right = [(k, scan(k), "switched") for k in (b, a)]
    joint = coverage(left, right)
    check((joint.weight, joint.energy) == (F(8, 25), F(9, 25)))
    check(joint.covers(a.target) and joint.covers(b.target))
    check(coverage(right, right).at_most == 1)
    rejects(lambda: coverage(right, right).covers(a.target))
    rejects(lambda: joint.covers(c.target))
    rejects(lambda: coverage(left[:1], right))
    rejects(lambda: coverage(left+left, right))
    rejects(lambda: coverage(left[:1]+right[:1], right))
    rejects(lambda: coverage(left, right, 1.0))
    rejects(lambda: coverage([], []))
    check(gram_budget(2, F(13, 4), -1, 1) == 0)
    check(gram_budget(3, F(13, 4), -1, 1, 1) == 1)
    rejects(lambda: gram_budget(2, 1, -2, 1))

    x = Symbol(a, "shared error")
    y = Symbol(a, "independent error")
    row = Affine(a, 1, ((x, 1),))
    other = Affine(a, 1, ((x, -1),))
    d = dual(row, other, {x: (-2, 2)})
    check(d.margin == 1 and d.weight == F(1, 2) and dict(d.witness)[x] == 0)
    alt = replace(a, y=4)
    z = Symbol(alt, x.name)
    other_plan = Affine(alt, 1, ((z, -1),))
    rejects(lambda: dual(row, other_plan, {x: (-2, 2)}))
    check(dual(row, other_plan, {x: (-2, 2), z: (-2, 2)}).margin == -1)
    rejects(lambda: dual(row, Affine(b, 1), {x: (-2, 2)}))
    rejects(lambda: Affine(a, 1, ((z, 1),)))
    rejects(lambda: dual(row, other, {x: (1, -1)}))
    rejects(lambda: dual(row, other, {x: (-1.0, 2)}))
    boxes = 0
    for i, j, k, l in product(range(-2, 3), repeat=4):
        p = Affine(a, 1, ((x, i), (y, j)))
        q = Affine(a, -1, ((x, k), (y, l)))
        box = {x: (-2, 3), y: (0, F(5, 2))}
        result = dual(p, q, box)
        t = result.weight
        check(0 <= t <= 1)
        corners = [{x: u, y: v} for u, v in product(box[x], box[y])]
        check(min(t*p.at(w)+(1-t)*q.at(w) for w in corners) == result.margin)
        w = dict(result.witness)
        check(max(p.at(w), q.at(w)) == result.margin)
        boxes += 1
    return {"windows": tested, "dual_boxes": boxes, "joined_pairs": verify(c, r),
            "batch_weight": str(joint.weight), "batch_energy": str(joint.energy)}


if __name__ == "__main__":
    print(self_test())
~~~

### tensor.py

~~~python
"""Sparse integer tensors for quadratic certificates. See Tensor.md."""

from math import isqrt


def _require(ok, message):
    if not ok:
        raise ValueError(message)


def _add(table, key, delta):
    value = table.get(key, 0) + delta
    if value:
        table[key] = value
    else:
        table.pop(key, None)


def two_squares(n):
    """Try short Euclidean descents. Accept only a checked identity."""
    if n == 0:
        return (0,0)
    factor = 1
    while n%4 == 0:
        n //= 4
        factor *= 2
    double = n%2 == 0
    m = n//2 if double else n
    if m%4 != 1:
        return None
    for base in (2,3,5,7,11,13,17,19):
        u,v = m,pow(base,(m-1)//4,m)
        if (v*v+1)%m:
            continue
        while v*v>m:
            u,v = v,u%v
        w = isqrt(m-v*v)
        if w*w+v*v==m:
            if double:
                v,w = v+w,v-w
            return factor*v,factor*w
    return None


def _guard(value):
    target = 1+6*value**2
    for d in range(min(4096,isqrt(target//3)+1)):
        pair = two_squares(target-3*d*d)
        if pair is not None:
            b,c = pair
            if b*b+c*c+3*d*d==target:
                return 3*b,3*c,3*d
    return _slow_guard(value)


def _slow_guard(value):
    # The target is one modulo three. The elementary search may be expensive.
    target = 1 + 6 * value**2
    for d in range(isqrt(target // 3) + 1):
        left = target - 3 * d*d
        for c in range(isqrt(left // 2) + 1):
            b = isqrt(left - c*c)
            if b*b + c*c == left:
                return (3*b, 3*c, 3*d)
    raise ArithmeticError("ternary representation missing")


def _expand(terms):
    out = {}
    for left, right, last in terms:
        for i, x in left.items():
            for j, y in right.items():
                for k, z in last.items():
                    _add(out, (i, j, k), x*y*z)
    return out


class RankInstance:
    """Use compile_system to construct. Sparse vector indices start at zero."""

    def __init__(self, nvars, equations, boolean, forbidden, blocks=(), matrix=()):
        self.nvars = nvars
        self.equations = equations + tuple(tuple((v, i, 0) for i, v in enumerate(row, 1))
                                           for row in matrix)
        self.boolean = boolean
        self.forbidden = forbidden
        self.scale = 2 if boolean else 3
        d = nvars if boolean else 4*nvars
        # Matrix index 0 is the pivot, 1 is constant, 2 through d+1 are wires.
        end = d + 2
        forms = [[(1, i, 1), (-1, 1, i)] for i in range(2, end)]
        for equation in equations:
            forms.append([(c*self.scale**((i == 0)+(j == 0)), i+1, j+1)
                          for c, i, j in equation])
        for k in range(nvars):
            i = k + 2
            if blocks:
                continue  # one-hot equations and omitted pairs already force bits
            if boolean:
                forms.append([(1, i, i), (-2, i, 1)])
            else:
                b = 2 + nvars + 3*k
                forms.append([(1, b, b), (1, b+1, b+1), (3, b+2, b+2),
                              (-6, i, i), (-9, 1, 1)])
        first_parameter = end + len(forms)
        for row in matrix:
            forms.append([(v, i, 1) for i, v in enumerate(row, 2)])
        occ = {}
        for h, form in enumerate(forms, end):
            for coefficient, i, j in form:
                _add(occ.setdefault((i, j), {}), h, coefficient)
        self._pairs = {}
        self._units = {}
        self._basis = []
        self._shears = {}
        free = {(i, 0) for i in range(2, end)} | {(0, i) for i in range(2, end)}
        free.update((first_parameter+h, 1) for h in range(len(matrix)))
        for i in range(1, end):
            for j in range(1, end):
                if (i-1, j-1) in forbidden:
                    continue
                offsets = occ.get((i, j), {})
                self._pairs[i, j] = len(self._basis) + 1
                self._basis.append(({i: 1, **offsets}, {j: 1, end: 1}))
                free.add((i, end))
                free.update((h, j) for h in offsets)
        for i, j in sorted(free):
            self._units[i, j] = len(self._basis) + 1
            self._basis.append(({i: 1}, {j: 1}))
        for h, row in enumerate(matrix, first_parameter):
            self._shears[self._units[h, 1]] = {
                self._pairs[i, 1]: -v for i, v in enumerate(row, 2) if v}
        self.r = 1 + len(self._basis)
        self.shape = (end + len(forms), end + 1, self.r)

    def _rest(self, correction):
        for k, (left, right) in enumerate(self._basis, 1):
            last = {k: 1}
            last.update(self._shears.get(k, {}))
            if correction.get(k):
                last[0] = -correction[k]
            yield dict(left), dict(right), last

    def upper(self):
        """A decomposition of length r+1 for every input."""
        return [({0: 1, 1: 1}, {0: 1}, {0: 1}),
                ({0: 1}, {1: 1}, {0: 1}), *self._rest({})]

    def tensor(self):
        """Map (row, column, slice) to nonzero integer entries."""
        return _expand(self.upper())

    def verify(self, terms):
        """Check the full integral tensor equality, irrespective of length."""
        if not isinstance(terms, (list, tuple)):
            return False
        for term in terms:
            if not isinstance(term, (list, tuple)) or len(term) != 3:
                return False
            for v, size in zip(term, self.shape):
                if type(v) is not dict or any(type(i) is not int or not 0 <= i < size
                                              or type(x) is not int for i, x in v.items()):
                    return False
        return _expand(terms) == self.tensor()

    def accepts(self, values):
        values = tuple(values)
        if len(values) != self.nvars or any(type(v) is not int for v in values):
            return False
        if self.boolean and any(v not in (0, 1) for v in values):
            return False
        x = (1,) + values
        return (all(x[i]*x[j] == 0 for i, j in self.forbidden)
                and all(sum(c*x[i]*x[j] for c, i, j in eq) == 0
                        for eq in self.equations))

    def encode(self, values):
        """Turn a satisfying tuple into r outer products."""
        values = tuple(values)
        _require(self.accepts(values), "invalid witness")
        stored = [self.scale*v for v in values]
        if not self.boolean:
            for v in values:
                stored.extend(_guard(v))
        x = {0: 1, 1: 1}
        x.update((i, v) for i, v in enumerate(stored, 2) if v)
        residual = {(i, j): v*w for i, v in x.items() for j, w in x.items()}
        for ij in ((0, 0), (1, 0), (0, 1)):
            _add(residual, ij, -1)
        correction = {}
        for ij, k in self._pairs.items():
            coefficient = residual.get(ij, 0)
            if coefficient:
                correction[k] = coefficient
                left, right = self._basis[k-1]
                for i, v in left.items():
                    for j, w in right.items():
                        _add(residual, (i, j), -coefficient*v*w)
        for ij, coefficient in residual.items():
            correction[self._units[ij]] = coefficient
        return [(x, dict(x), {0: 1}), *self._rest(correction)]

    def decode(self, terms):
        """Verify an arbitrary length-r decomposition and extract its witness."""
        _require(self.verify(terms) and len(terms) == self.r, "invalid short decomposition")
        pivots = [(x, y) for x, y, _ in terms if x.get(0) and y.get(0)]
        _require(len(pivots) == 1, "expected one pivot")
        x, y = pivots[0]
        _require(abs(x[0]*y[0]) == 1, "expected a unit pivot")
        raw = [x[0]*x.get(i+2, 0) for i in range(self.nvars)]
        _require(all(v % self.scale == 0 for v in raw), "invalid scaling")
        values = tuple(v // self.scale for v in raw)
        _require(self.accepts(values), "invalid decoded witness")
        return values


def _pairs(n, pairs):
    result = set()
    for i, j in pairs:
        _require(all(type(x) is int and 1 <= x <= n for x in (i, j)), "bad pair")
        result.update(((i, j), (j, i)))
    return frozenset(result)


def compile_system(nvars, equations, *, boolean=False, forbidden=()):
    """Equations are lists of (c,i,j) for sum c*x[i]*x[j] = 0, x[0] = 1.

    Forbidden pairs (i,j) impose x[i]*x[j] = 0 by omitting matrix entries.
    """
    _require(type(nvars) is int and nvars >= 0 and type(boolean) is bool, "bad domain")
    eqs = tuple(tuple(tuple(term) for term in eq) for eq in equations)
    for eq in eqs:
        for c, i, j in eq:
            _require(all(type(x) is int for x in (c, i, j)) and
                     0 <= i <= nvars and 0 <= j <= nvars, "bad monomial")
    return RankInstance(nvars, eqs, boolean, _pairs(nvars, forbidden))


def choice_tensor(widths, *, forbidden=(), matrix=()):
    """Choose one bit per consecutive block and require matrix times bits = 0."""
    widths = tuple(widths)
    _require(widths and all(type(x) is int and x > 0 for x in widths), "bad blocks")
    rows = tuple(tuple(row) for row in matrix)
    n = sum(widths)
    _require(all(len(row) == n and all(type(v) is int for v in row) for row in rows),
             "bad matrix")
    pairs = set(_pairs(n, forbidden))
    equations = []
    start = 1
    for width in widths:
        block = range(start, start+width)
        pairs.update((i, j) for i in block for j in block if i != j)
        equations.append(((-1, 0, 0),) + tuple((1, i, 0) for i in block))
        start += width
    return RankInstance(n, tuple(equations), True, frozenset(pairs), widths, rows)


def failure_tensor(matrix):
    """Short rank exactly when the nonempty rectangular matrix has a zero column."""
    rows = tuple(tuple(row) for row in matrix)
    _require(rows and rows[0], "empty matrix")
    return choice_tensor([len(rows[0])], matrix=rows)


def self_test():
    """Check sparse reconstruction, arbitrary order, signs and parameter isolation."""
    t = compile_system(2, [[(1, 1, 2), (-6, 0, 0)]])
    assert t.verify(t.upper())
    for witness in ((2, 3), (-3, -2), (1, 6)):
        terms = t.encode(witness)
        assert t.decode(terms) == witness
        x, y, z = terms[0]
        terms[0] = ({i: -v for i, v in x.items()}, y, {0: -z[0]})
        terms.reverse()
        assert t.decode(terms) == witness
        terms[-1][2][0] += 1
        assert not t.verify(terms)
    assert not t.accepts((4, 3))
    assert compile_system(0, []).decode(compile_system(0, []).encode(())) == ()
    b = compile_system(2, [[(1, 1, 0), (1, 2, 0), (-1, 0, 0)]], boolean=True)
    assert b.decode(b.encode((0, 1))) == (0, 1)
    assert not b.accepts((2, -1))
    q = choice_tensor([2, 2], forbidden=[(1, 4)], matrix=[[1, -1, -1, 1]])
    assert q.decode(q.encode((1, 0, 1, 0))) == (1, 0, 1, 0)
    assert not q.accepts((1, 0, 0, 1))
    zero = failure_tensor([[0, 0], [0, 0]])
    assert zero.r == 8*2+2+4
    locations = set()
    for index in range(4):
        data = [[0, 0], [0, 0]]
        data[index//2][index%2] = -7
        t = failure_tensor(data)
        diff = t.tensor()
        for key, v in zero.tensor().items():
            _add(diff, key, -v)
        assert list(diff.values()) == [-7]
        locations.update(diff)
    assert len(locations) == 4
    for mask in range(16):
        data = [[(mask >> (2*i+j)) & 1 for j in range(2)] for i in range(2)]
        t = failure_tensor(data)
        assert t.verify(t.upper())
        for i, witness in enumerate(((1, 0), (0, 1))):
            good = all(row[i] == 0 for row in data)
            assert t.accepts(witness) == good
            if good:
                assert t.decode(t.encode(witness)) == witness
    return True


if __name__ == "__main__":
    print("Tensor checks passed", self_test())
~~~

### concentration.py

~~~python
"""Exact concentration certificates. Run without arguments for a summary."""
from fractions import Fraction as F
from math import comb
import argparse
import json


def rational(x):
    if type(x) not in (int, str, F):
        raise TypeError("use integers, fractions or rational strings")
    return F(x)


def _problem(atoms, mass, maximize):
    rows = [(name, rational(c), rational(s)) for name, c, s in atoms]
    mass = rational(mass)
    if type(maximize) is not bool or not 0 < mass <= sum(c for _, c, _ in rows):
        raise ValueError("invalid direction or infeasible mass")
    if any(type(name) is not str or c < 0 for name, c, _ in rows):
        raise ValueError("expected string names and nonnegative capacities")
    if len({name for name, _, _ in rows}) != len(rows):
        raise ValueError("duplicate names")
    return rows, mass


def solve(atoms, mass, maximize=False):
    """Return a JSON-safe primal and dual certificate for a capped mean."""
    rows, m = _problem(atoms, mass, maximize)
    left, total, allocation = m, F(0), {}
    for name, cap, score in sorted(rows, key=lambda row: row[2], reverse=maximize):
        take = min(left, cap)
        if take:
            price = score
        allocation[name] = str(take)
        total += take*score
        left -= take
    return dict(maximize=maximize, price=str(price), mean=str(total/m),
                allocation=allocation)


def verify(atoms, mass, certificate, maximize=False):
    """Check feasibility and the dual identity without sorting or calling solve."""
    try:
        rows, m = _problem(atoms, mass, maximize)
        if certificate["maximize"] is not maximize:
            return False
        x = {k: rational(v) for k, v in certificate["allocation"].items()}
        if set(x) != {k for k, _, _ in rows} or sum(x.values()) != m:
            return False
        if any(not 0 <= x[k] <= c for k, c, _ in rows):
            return False
        price, mean = rational(certificate["price"]), rational(certificate["mean"])
        side = max if maximize else min
        dual = m*price + sum(c*side(0, s-price) for _, c, s in rows)
        return m*mean == sum(x[k]*s for k, _, s in rows) == dual
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def interval_bounds(cells, mass):
    """Optimize over independent capacities and closed intervals of scores."""
    cells = [(k, c, rational(l), rational(u)) for k, c, l, u in cells]
    if any(l > u for _, _, l, u in cells):
        raise ValueError("reversed interval")
    return (solve(((k, c, l) for k, c, l, _ in cells), mass),
            solve(((k, c, u) for k, c, _, u in cells), mass, True))


K = F("3.75835")
B0 = F("0.764138")
QUARTER = F(1, 4)
HALF = F(1, 2)
THIRD = F(1, 3)
SCALE = 10**18


def floor_at(q, scale=SCALE):
    return F(q*scale//1, scale)


def ceil_at(q, scale=SCALE):
    return -floor_at(-q, scale)


def log_bounds(x):
    x = rational(x)
    if x < 1:
        raise ValueError("log input below one")
    z = (x-1)/(x+1)
    p, acc = z, F(0)
    for i in range(1, 51, 2):
        acc += 2*p/i
        p *= z*z
    return floor_at(acc), ceil_at(acc+2*p/(51*(1-z*z)))


def mass_lower(a):
    """Transfer the same pre-subtraction lower bound to another cutoff."""
    a = rational(a)
    if not F(".223") <= a <= F(".273"):
        raise ValueError("supported exponent range is [.223,.273]")
    if a >= QUARTER:
        return B0-4*log_bounds(a/(HALF-a))[1]
    c = 2-F(7, 32)-THIRD
    split = (c-HALF)/4
    l = max(a, split)
    b = B0+4*log_bounds((HALF-l)/l)[0]
    if a < split:
        b += 2/c*log_bounds(split*(c-5*a)/(a*(c-5*split)))[0]
    return floor_at(b)


def triple_bounds(a, n=48):
    """Polynomial lower integral and geometric tail for the triple volume."""
    a = rational(a)
    if not F(1, 5) < a < THIRD or not 1 <= n <= 200:
        raise ValueError("invalid triple parameters")
    h = 1-3*a
    r, s = h/(1-2*a), h/(1-a)
    weights = [r**j/j for j in range(1, n+1)]
    lo = F(0)
    for i in range(n+1):
        c, d = r**i/(1-2*a), s**i/(1-a)
        for j, w in enumerate(weights, 1):
            p = F(1, i+1)-F(1, (i+j+1)*comb(i+j, j))
            q = F(1, i+1)-F(1, i+j+1)
            lo += w*(c*p+d*q)
    log_tail = r**(n+1)/((n+1)*(1-r))
    inv_tail = r**(n+1)/a + s**(n+1)/(2*a)
    tail = log_tail/(a*(1-a)) + r/(1-r)*inv_tail
    return floor_at(h*lo/3), ceil_at(h*(lo+tail)/3)


def _cut(l, u, below):
    for _ in range(25):
        v = (l+u)/2
        if below(v):
            l = v
        else:
            u = v
    return floor_at((l+u)/2, 10**9)


def _score(t):
    return 1-2*t*(1-t)


def _prices(a, w, v):
    if not THIRD <= w <= HALF or not a <= v <= THIRD:
        raise ValueError("prices outside the proved ranges")
    a = rational(a)
    b = mass_lower(a)
    tlo, thi = triple_bounds(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    g = _score(w)
    loss3 = (1-2*a)*log_bounds((1-2*a)/a)[1]-(1-3*a)-(1-g)*tlo
    loss2 = 1-2*w-2*w*(1-w)*log_bounds((1-w)/w)[0]
    lower = g-(K*(loss3+(g-QUARTER)*four)+4*loss2)/b
    lower = max(lower, THIRD if a >= QUARTER else QUARTER)
    price = _score(v)
    gain = 2*v*(1-v)*log_bounds(v*(1-a)/(a*(1-v)))[1]-2*(v-a)
    upper = price+K*gain/b
    return dict(a=a, mass=b, triple_lower=tlo, triple_upper=thi,
                four_upper=four, min_price_at=w, max_price_at=v,
                lower=floor_at(lower), lower_gain=floor_at(1-g),
                intercept=ceil_at(upper),
                prime_coefficient=ceil_at(1-price))


def analytic(a):
    """Select and evaluate two rational prices for the indicated cutoff."""
    a = rational(a)
    b = mass_lower(a)
    four = max(0, 1-4*a)**3/(144*a**3*(1-3*a))
    rem = max(F(0), b-K*(triple_bounds(a)[1]+four))
    w = _cut(THIRD, HALF, lambda x: 4*log_bounds((1-x)/x)[0] > rem)
    v = _cut(a, THIRD, lambda x: K*log_bounds(x*(1-a)/(a*(1-x)))[0] < b)
    return _prices(a, w, v)


def verify_analytic(a, certificate):
    """Recheck reported bounds from the prices, with no optimization step."""
    try:
        row = {k: rational(v) for k, v in certificate.items()}
        return row == _prices(rational(a), row["min_price_at"], row["max_price_at"])
    except (KeyError, AttributeError, TypeError, ValueError, ZeroDivisionError):
        return False


def sharp_bounds():
    """Bracket both exact extrema at 1/4 for the continuous relaxation."""
    tlo, thi = triple_bounds(QUARTER)
    wl, wu = THIRD, HALF
    vl, vu = QUARTER, THIRD
    for _ in range(40):
        w, v = (wl+wu)/2, (vl+vu)/2
        l, h = log_bounds((1-w)/w)
        if 4*l+K*tlo > B0:
            wl = w
        elif 4*h+K*thi < B0:
            wu = w
        l, h = log_bounds(3*v/(1-v))
        if K*h < B0:
            vl = v
        elif K*l > B0:
            vu = v
    l, h = log_bounds(2)
    def minimum(w, log2):
        return 1-(K*(log2/2-QUARTER)+8*(HALF-w))/B0
    def maximum(v):
        return 1-2*K*(v-QUARTER)/B0
    return {"minimum": (floor_at(minimum(wl, h)), ceil_at(minimum(wu, l))),
            "maximum": (floor_at(maximum(vu)), ceil_at(maximum(vl))),
            "w": (wl, wu), "v": (vl, vu)}


def report():
    rows = []
    for a in (".227", ".25", ".273"):
        r = analytic(a)
        rows.append({k: str(v) for k, v in r.items()})
    return rows


def self_test():
    from itertools import product
    rows = [("x", 2, "-1/2"), ("y", 3, "2/7"), ("z", 1, "3/4"),
            ("tie", 1, "2/7"), ("empty", 0, 10)]
    for mass in range(1, 8):
        for maximize in (False, True):
            cert = solve(rows, mass, maximize)
            vals = [sum(i*F(r[2]) for i, r in zip(xs, rows))/mass
                    for xs in product(*(range(r[1]+1) for r in rows))
                    if sum(xs) == mass]
            if not verify(rows, mass, cert, maximize) or (
                    F(cert["mean"]) != (max if maximize else min)(vals)):
                raise AssertionError("allocation")
            if verify(rows, mass, dict(cert, mean="99"), maximize):
                raise AssertionError("forged optimum")
    cells = [("triple", "1/2", "1/3", "3/8"), ("pair", 1, "1/2", "5/8")]
    lo, hi = interval_bounds(cells, "3/4")
    if lo["mean"] != "7/18" or hi["mean"] != "5/8":
        raise AssertionError("interval example")
    for bad, m in [(rows, 8), (rows, 0), (rows+rows, 1), ([("x", -1, 1)], 1)]:
        try:
            solve(bad, m)
        except ValueError:
            continue
        raise AssertionError("invalid problem accepted")
    for row in report():
        if (not verify_analytic(row["a"], row) or
                verify_analytic(row["a"], dict(row, lower="1"))):
            raise AssertionError("analytic verification")
    extremes = sharp_bounds()
    l, u = extremes["minimum"]
    x, y = extremes["maximum"]
    if not (F(".3870890604") < l <= u < F(".3870890606")
            and F(".6063459578") < x <= y < F(".6063459580")):
        raise AssertionError("extremal enclosure")
    first, mid, last = report()
    if not (F(first["lower"]) > F(".406006")
            and F(first["intercept"]) < F(".612371")
            and F(first["prime_coefficient"]) < F(".422658")
            and F(mid["lower"]) > F(".387089")
            and F(mid["intercept"]) < F(".606346")
            and F(mid["prime_coefficient"]) < F(".411816")
            and F(last["lower"]) > F(".33333")
            and F(last["intercept"]) < F(".602435")
            and F(last["prime_coefficient"]) < F(".398190")):
        raise AssertionError("mean thresholds")
    return True


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--test", "--self-test", action="store_true",
                        help="check finite certificates and analytic enclosures")
    parser.add_argument("--json", action="store_true",
                        help="emit rational certificates as JSON")
    args = parser.parse_args()
    if args.test:
        self_test()
    results = report()
    if args.json:
        print(json.dumps(results, indent=2))
    else:
        def decimal(value, upper=False):
            scale = 10**9
            bound = (ceil_at if upper else floor_at)(F(value), scale)
            whole, rest = divmod(int(bound*scale), scale)
            return f"{whole}.{rest:09d}"

        if args.test:
            print("Tests passed.")
        print("The prime share is denoted by rho. Bounds are asymptotic.")
        for row in results:
            print(f"a={row['a']}   {decimal(row['lower'])} <= mean <= "
                  f"{decimal(row['intercept'], True)} + "
                  f"{decimal(row['prime_coefficient'], True)} rho")
~~~

### regression.py

~~~python
"""End-to-end positive, negative, scope and tamper tests."""
from copy import deepcopy
from itertools import product
from math import isqrt
import json
import random
import engine
baseline = {k:m for k,m in engine.MODULES.items() if hasattr(m,"examples") and k in
            "arithmetic geometry graphs strategies jets polynomial rational sequences hidden".split()}
import extended
import audit
import propagation as p
import tensor
import signed
import concentration
import menus
from alternatives import Alternative,four


def main():
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    count = 0
    for k,m in baseline.items():
        for t,y in m.examples():
            r = engine.solve(t)
            assert engine.verify(t,r) and r["answer"]==y
            count += 1
    assert count==31
    print("Original engine examples",count)
    print("Signed",signed.self_test())
    assert tensor.self_test() and concentration.self_test()
    for n in [*range(400), 17293817533, 10**24+123]:
        assert sum(x*x for x in four(n))==n
        b,c,d = tensor._guard(n)
        assert b*b+c*c+3*d*d==9+54*n*n
    print("Tensor and concentration checks passed")
    results = audit.run()
    assert results["goldbach_all"]["rating"]=="unresolved"
    assert results["hypothetical"]["cost"]==4
    assert results["window_11"]["rank"]==104 and results["window_1"]["missed_target"]==102
    assert results["window_11"]["minimizers"]==31
    cases = audit.examples()
    for k,t in cases.items():
        r = json.loads(json.dumps(engine.solve(t)))
        assert engine.verify(t,r) and engine.rate(t)["rating"]=="guaranteed"
        bad = deepcopy(r)
        bad["evidence"]["test"]["answer"] = not r["answer"]
        assert not engine.verify(t,bad)
        assert not engine.verify(t,r,0)
        assert not engine.verify(dict(t,unexpected=True),r)
    mix = dict(kind="portfolio",atoms=cases,goal=["and","signed","tree","rank","mean",
               ["not","cover"],["not","menu"]])
    proof = engine.solve(mix)
    assert proof["answer"] and engine.verify(mix,proof)
    offers = results["hypothetical"]["offers"]
    for group in ([],offers,offers[-1:],offers[:1]):
        z = p.frontier(cases["cover"],group)
        assert p.verify_frontier(cases["cover"],group,z)
        z["graph"]["domains"].append(2)
        assert not p.verify_frontier(cases["cover"],group,z)
    empty = dict(cases["cover"],given=[[{},"<",0]])
    assert "dual" in p.solve(empty)["premises"]
    assert p.frontier(empty,offers)["outcome"]=="no consistent repair"
    print("Six registry adapters, portfolio, budgets, conflict and tamper checks passed")
    for k in ("cover","tree"):
        t = cases[k]
        proof = p.solve(t)["certificate"]
        alt = Alternative(t,"point")
        assert alt.decode(alt.encode(proof)[::-1])==proof
        t = dict(t,**({"given":[[{"x":1,"y":-1},"<","0.732"]]} if k=="cover"
                      else {"actions":[[[]]]}))
        proof = p.solve(t)["certificate"]
        alt = Alternative(t,"dual")
        cert = alt.decode(alt.encode(proof)[::-1])
        assert "dual" in cert
    assert 18**1000>5**1000*8**614
    states = [dict(variables=["z"],given=[[{"z":1},"<=",0]],
                   children=[[0,[{"z":1},">",0]]]*2)]
    t,proofs = p.compile_tree(2,"3/2",states)
    assert t["actions"]==[[[0,0]]] and p.solve(t)["answer"]
    states[0]["given"] = []
    t,_ = p.compile_tree(2,"3/2",states)
    assert not p.solve(t)["answer"]
    print("Both rank alternatives and local-to-tree compilation passed")
    # Compare the sparse transfer test with exact two-state slope feasibility.
    for x,y,z,w in product(range(4),repeat=4):
        rho = p.Q(3,2)
        t = dict(kind="failure_tree",base=6,rho="3/2",
                 actions=[[[0]*x+[1]*y],[[0]*z+[1]*w]])
        r = p.solve(t)
        # w0=1, w1=t>0. x+y*t>rho and z>(rho-w)*t.
        possible = (x>rho or y>0) and (w>rho or z>0)
        if y and w<rho:
            possible &= max(0,(rho-x)/y)<z/(rho-w)
        assert p.verify(t,r) and r["answer"]==possible
    print("Two-state tests",256)
    rng = random.Random(29)
    for _ in range(150):
        data = []
        for i in range(3):
            op = rng.choice(["=","<","<=",">",">=","!=","mod","nmod"])
            data.append([op,{"n":rng.randint(-2,2),"p":rng.randint(-3,3)},rng.randint(-8,8)]
                        +([rng.randint(1,5)] if "mod" in op else []))
        task = dict(kind="menu_growth",offset=2*rng.randrange(3),
                    rule=["or",data[0],["and",data[1],data[2]]])
        z = menus.analyze(task)
        code,M,L,r = menus.prepare(task)
        T = z["start"]
        for t in (T,T+7):
            n = L*t+r
            if z["answer"]:
                a,b = z["first"]
                c,d = z["stop"]
                assert all(menus.matches(code,n,i) and 2<=i<=n-2 for i in range(a*t+b,c*t+d,M))
            else:
                actual = [i for i in range(2,n-1) if menus.matches(code,n,i)]
                assert sorted(a*t+b for a,b in z["forms"])==actual
        if not z["answer"]:
            first,step = z["missed_progression"]
            for a,b in z["forms"]:
                n = first+2*step
                i = a*((n-r)//L)+b
                v = i if a else n-i
                d = a*T+b if a else L*T+r-b
                assert v>d>=2 and v%d==0
    print("Menu rules",150)
    print("All checks passed")


if __name__=="__main__":
    main()
~~~

### engine.py

~~~python
"""Structural solvability and minimum worst-case observation cost."""
import argparse
import hashlib
import json
import sys
from functools import lru_cache
from itertools import combinations
from pathlib import Path

import arithmetic
import geometry
import graphs
import strategies
import jets
import polynomial
import rational
import sequences
import hidden

MODULES = dict(arithmetic=arithmetic, geometry=geometry, graphs=graphs,
               strategies=strategies, jets=jets, polynomial=polynomial,
               rational=rational, sequences=sequences, hidden=hidden)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def canonical(x):
    return json.dumps(x, sort_keys=True, separators=(",", ":"), allow_nan=False)


def identity(p):
    return hashlib.sha256(canonical(p).encode()).hexdigest()


def truth(expr, lookup):
    if type(expr) is bool:
        return expr
    if type(expr) is str:
        return lookup[expr]
    require(type(expr) is list and expr, "invalid formula")
    op, *args = expr
    values = [truth(x, lookup) for x in args]
    if op == "and":
        return all(values)
    if op == "or":
        return any(values)
    if op == "not" and len(values) == 1:
        return not values[0]
    if op == "if" and len(values) == 3:
        return values[1] if values[0] else values[2]
    if op == "xor" and len(values) == 2:
        return values[0] != values[1]
    raise ValueError("unknown operator or arity")


def single(p):
    return {"kind": "portfolio", "atoms": {"test": p}, "goal": "test"}


def attributes(atom, mod):
    if mod is arithmetic:
        prefix, code = arithmetic._parse(atom)
        return {"law": "integer elimination", "variables": len(prefix),
                "alternations": sum(a[0] != b[0] for a,b in zip(prefix, prefix[1:])),
                "linear_atoms": sum(len(row) == 4 for row in code),
                "modular_atoms": sum(row[0] in ("mod", "nmod") for row in code)}
    if mod is graphs:
        task, dom, _, rules, _, _, borders, work = graphs._plan(atom)
        return {"law": "separator elimination", "task": task,
                "variables": len(dom), "relations": len(rules),
                "induced_width": max(map(len, borders), default=0),
                "bag_assignments": work}
    if mod is geometry:
        n, r, _, field = geometry._parse(atom)
        info = geometry._run(atom, True)
        return {"law": "symmetric pencil" if info is True else info["certificate"]["route"],
                "field": field, "matrix_side": n, "single_copy_threshold": r, "power": atom.get("power", 1),
                "uniform_over_positive_powers": True}
    if mod is not strategies:
        return mod.bounds(atom)
    return {"law": "finite views over integer plays", **strategies.bounds(atom)}


class Profile:
    """Finite outcome worlds. Equal normalized JSON means one shared question."""

    @classmethod
    def from_tests(cls, names, costs, answers):
        game = cls.__new__(cls)
        game.names = names
        game.alias = {q:i for i,q in enumerate(names)}
        game.n = len(names)
        game.costs = costs
        game.available = [i for i,c in enumerate(costs) if c is not None]
        game.worlds = 0
        game.ok = {a:0 for a in answers}
        game.bits = [0]*game.n
        game.diagnostics = {}
        return game

    def __init__(self, problem):
        p = problem if problem.get("kind") == "portfolio" else single(problem)
        require(set(p) <= {"kind", "atoms", "costs", "goal", "accept"},
                "unexpected field")
        require(("goal" in p) != ("accept" in p), "choose goal or accept")
        self.decision = "goal" in p
        accept = ({"yes": p["goal"], "no": ["not", p["goal"]]}
                  if self.decision else p["accept"])
        require(isinstance(accept, dict) and accept and all(
            type(a) is str and a for a in accept), "need named answers")
        costs = p.get("costs", {})
        require(isinstance(p["atoms"], dict) and isinstance(costs, dict)
                and costs.keys() <= p["atoms"].keys(), "invalid names or costs")
        self.names, self.atoms, self.costs, self.alias = [], [], [], {}
        known = {}
        for name, atom in sorted(p["atoms"].items()):
            require(type(name) is str and name and type(atom) is dict
                    and type(atom.get("kind")) is str, "invalid atom")
            require(atom["kind"] != "portfolio", "flatten portfolio formulas")
            c = costs.get(name, 1)
            require(type(c) is int and c > 0, "expected positive question price")
            key = canonical(atom)
            if key not in known:
                known[key] = len(self.names)
                self.names.append(name)
                self.atoms.append(atom)
                self.costs.append(c)
            i = known[key]
            require(c == self.costs[i], "shared question has multiple prices")
            self.alias[name] = i
        self.n = len(self.names)
        require(self.n <= 12, "explicit planner supports up to 12 distinct questions")
        self.available, self.diagnostics = [], {}
        for i, atom in enumerate(self.atoms):
            mod = MODULES.get(atom["kind"])
            covered = bool(mod and mod.recognizes(atom))
            if covered:
                self.available.append(i)
            info = {"kind": atom["kind"], "covered": covered,
                    "price": self.costs[i]}
            if covered:
                info.update(attributes(atom, mod))
            self.diagnostics[self.names[i]] = info

        self.worlds = (1 << (1 << self.n)) - 1
        self.bits = [0] * self.n
        self.ok = {a: 0 for a in sorted(accept)}
        for w in range(1 << self.n):
            mask = 1 << w
            for i in range(self.n):
                if (w >> i) & 1:
                    self.bits[i] |= mask
            env = {a: bool((w >> i) & 1) for a, i in self.alias.items()}
            for a, f in accept.items():
                if truth(f, env):
                    self.ok[a] |= mask

    def common(self, worlds):
        return next((a for a, good in self.ok.items() if not worlds & ~good), None)

    def cell_failure(self, indices):
        """An empty intersection needs at most one rejecting world per output."""
        cells = [self.worlds]
        for i in indices:
            cells = [half for s in cells
                     for half in (s & ~self.bits[i], s & self.bits[i]) if half]
        for s in cells:
            if self.common(s) is None:
                block = {}
                for a, good in self.ok.items():
                    bad = s & ~good
                    w = (bad & -bad).bit_length() - 1
                    block[a] = {key: bool((w >> i) & 1)
                                for i, key in enumerate(self.names)}
                return block
        return None

    def minimal_extensions(self):
        hidden = sorted(set(range(self.n)) - set(self.available))
        found = []
        for k in range(1, len(hidden) + 1):
            for extra in combinations(hidden, k):
                if any(old.issubset(extra) for old in found):
                    continue
                if self.cell_failure(self.available + list(extra)) is None:
                    found.append(set(extra))
        return [[self.names[i] for i in sorted(S)] for S in found]

    def optimize(self):
        @lru_cache(None)
        def visit(s):
            answer = self.common(s)
            if answer is not None:
                return 0, {"return": answer}
            best, tree = None, None
            for i in self.available:
                t = s & self.bits[i]
                f = s ^ t
                if not f or not t:
                    continue
                left, l = visit(f)
                right, r = visit(t)
                price = self.costs[i] + max(left, right)
                if best is None or price < best:
                    best, tree = price, {"ask": self.names[i], "false": l, "true": r}
            require(best is not None, "coverage invariant failed")
            return best, tree
        return visit(self.worlds)

    def check_plan(self, tree, worlds):
        if set(tree) == {"return"}:
            require(not worlds & ~self.ok[tree["return"]], "invalid answer")
            return 0
        require(set(tree) == {"ask", "true", "false"}, "invalid node")
        i = self.alias[tree["ask"]]
        hi = worlds & self.bits[i]
        lo = worlds ^ hi
        require(i in self.available and hi and lo, "unavailable or redundant query")
        return self.costs[i] + max(self.check_plan(tree["false"], lo),
                                   self.check_plan(tree["true"], hi))

    def report(self, budget=None):
        require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
        report = {"attributes": self.diagnostics,
                  "aliases": {k: self.names[i] for k, i in self.alias.items()}}
        block = self.cell_failure(self.available)
        if block is not None:
            fixes = self.minimal_extensions()
            return dict(report, rating="needs_coverage" if fixes else "incomplete_contract",
                        conflict=block, minimal_extensions=fixes)
        price, tree = self.optimize()
        require(self.check_plan(tree, self.worlds) == price, "plan replay failed")
        status = "guaranteed" if budget is None or price <= budget else "over_budget"
        return dict(report, rating=status, minimum_worst_cost=price, plan=tree)


def rate(problem, budget=None):
    return Profile(problem).report(budget)


def solve(problem, budget=None):
    p = Profile(problem)
    report = p.report(budget)
    if report["rating"] != "guaranteed":
        return report
    tree, path, paid = report["plan"], {}, 0
    while "ask" in tree:
        name = tree["ask"]
        i = p.alias[name]
        atom = p.atoms[i]
        mod = MODULES[atom["kind"]]
        result = mod.solve(atom)
        require(result is not None and type(result["answer"]) is bool and
                mod.verify(atom, result), "adapter did not deliver checked evidence")
        path[name] = result
        paid += p.costs[i]
        tree = tree["true" if result["answer"] else "false"]
    a = tree["return"]
    return {"rating": "checked", "problem_sha256": identity(problem),
            "answer": (a == "yes") if p.decision else a,
            "paid": paid, "evidence": path}


def verify(problem, result, budget=None):
    """Check the answer from the actual transcript without calling the optimizer."""
    try:
        p = Profile(problem)
        if set(result) != {"rating", "problem_sha256", "answer", "paid", "evidence"}:
            return False
        if result["rating"] != "checked" or result["problem_sha256"] != identity(problem):
            return False
        worlds, paid = p.worlds, 0
        for name, ev in result["evidence"].items():
            i = p.alias[name]
            if p.names[i] != name or type(ev["answer"]) is not bool:
                return False
            atom = p.atoms[i]
            if not MODULES[atom["kind"]].verify(atom, ev):
                return False
            worlds &= p.bits[i] if ev["answer"] else ~p.bits[i]
            paid += p.costs[i]
        a = result["answer"]
        if p.decision:
            if type(a) is not bool:
                return False
            a = "yes" if a else "no"
        return (type(result["paid"]) is int and paid == result["paid"] and
                (budget is None or type(budget) is int and paid <= budget) and
                worlds != 0 and not worlds & ~p.ok[a])
    except (KeyError, TypeError, ValueError, IndexError, AttributeError, ArithmeticError):
        return False



def probe(problem, budget=None):
    """Try to close a specific instance even without a uniform plan."""
    p = Profile(problem)
    require(budget is None or type(budget) is int and budget >= 0, "invalid budget")
    remaining, spent, path = p.worlds, 0, {}
    for i in sorted(range(p.n), key=lambda i: (p.costs[i], i)):
        if p.common(remaining) is not None:
            break
        if budget is not None and spent + p.costs[i] > budget:
            continue
        atom = p.atoms[i]
        mod = MODULES.get(atom["kind"])
        if mod is None:
            continue
        spent += p.costs[i]
        result = mod.solve(atom)
        if result is None:
            continue
        require(type(result["answer"]) is bool and mod.verify(atom, result),
                "invalid certificate")
        path[p.names[i]] = result
        remaining &= p.bits[i] if result["answer"] else ~p.bits[i]
    a = p.common(remaining)
    if a is None:
        return {"rating": "unresolved", "attempt_cost": spent}
    paid = sum(p.costs[p.alias[k]] for k in path)
    proof = {"rating": "checked", "problem_sha256": identity(problem),
             "answer": (a == "yes") if p.decision else a, "paid": paid, "evidence": path}
    return {"rating": "resolved", "attempt_cost": spent, "proof": proof}


def _unique(pairs):
    d = dict(pairs)
    require(len(pairs) == len(d), "duplicate JSON key")
    return d


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["rate", "solve", "verify", "probe", "frontier"])
    parser.add_argument("problem", type=Path)
    parser.add_argument("proof", nargs="?", type=Path)
    parser.add_argument("--budget", type=int)
    args = parser.parse_args()
    def load(path):
        return json.loads(path.read_bytes(), object_pairs_hook=_unique)
    try:
        task = load(args.problem)
        if args.action == "verify":
            require(args.proof is not None, "supply a result file")
            data = load(args.proof)
            ok = verify(task, data.get("proof", data) if isinstance(data, dict) else data,
                        args.budget)
            print(json.dumps({"verified": ok}))
            return 0 if ok else 1
        require(args.proof is None, "unexpected result file")
        if args.action == "frontier":
            require(args.budget is None, "frontier is unbudgeted")
            result = strategies.information_frontier(task)
        else:
            action = {"rate": rate, "solve": solve, "probe": probe}[args.action]
            result = action(task, args.budget)
        print(json.dumps(result, indent=2, allow_nan=False))
        return 0
    except (OSError, ValueError, TypeError, KeyError, AttributeError, IndexError,
            ArithmeticError, RecursionError, MemoryError) as exc:
        print(json.dumps({"rating": "unassessed", "reason": str(exc)}))
        return 2


if __name__ == "__main__":
    sys.exit(main())
~~~

### arithmetic.py

~~~python
"""Quantified linear integer arithmetic with exact, replayable elimination.

The external language and the proof of the finite projection rules are in
Arithmetic.md. Only Python 3.9+ standard library modules are required.
"""
from hashlib import sha256
from itertools import combinations
from math import gcd, lcm
from fractions import Fraction

_TRUE, _FALSE = ((),), ()
_CMP = {"<", "<=", "=", "!=", ">", ">="}
_MOD = {"mod", "nmod"}


def _require(ok):
    if not ok:
        raise ValueError("invalid arithmetic syntax or certificate")


def _parse(problem):
    """Return prefix and a flat, fully checked postfix program."""
    _require(type(problem) is dict and set(problem) == {"kind", "prefix", "formula"})
    _require(type(problem["kind"]) is str and problem["kind"] == "arithmetic")
    prefix = problem["prefix"]
    _require(type(prefix) is list)
    names = {}
    for entry in prefix:
        _require(type(entry) is list and len(entry) == 2)
        q, name = entry
        _require(type(q) is str and q in ("exists", "forall"))
        _require(type(name) is str and name and name not in names)
        names[name] = len(names)
    todo = [(problem["formula"], False)]
    opened, code = set(), []
    while todo:
        node, closing = todo.pop()
        if closing:
            opened.remove(id(node))
            code.append((node[0], len(node) - 1))
        elif type(node) is bool:
            code.append(("constant", node))
        else:
            _require(type(node) is list and node and type(node[0]) is str)
            op = node[0]
            if op in ("and", "or", "not"):
                _require(id(node) not in opened and (op != "not" or len(node) == 2))
                opened.add(id(node))
                todo.append((node, True))
                todo.extend((part, False) for part in reversed(node[1:]))
                continue
            _require(op in _CMP | _MOD and len(node) == (4 if op in _MOD else 3))
            terms, b = node[1:3]
            _require(type(terms) is dict and type(b) is int)
            m = node[3] if op in _MOD else 0
            _require(type(m) is int and (op not in _MOD or m > 0))
            a = [0] * len(names)
            for key, value in terms.items():
                _require(type(key) is str and key in names and type(value) is int)
                a[names[key]] = value
            code.append((op, tuple(a), b, m))
    return prefix, code


def recognizes(problem):
    try:
        _parse(problem)
        return True
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False


def _digest(rows):
    """Bounded-depth encoding, with no decimal conversion of large integers."""
    h = sha256()
    for row in rows:
        h.update(repr(row).encode("ascii", "backslashreplace"))
        h.update(b"\n")
    return h.hexdigest()


def _input_id(prefix, code):
    def rows():
        for q, var in prefix:
            yield q, ascii(var)
        for item in code:
            if len(item) == 2:
                yield item
            else:
                op, a, b, m = item
                yield op, tuple(map(hex, a)), hex(b), hex(m)
    return _digest(rows())


def _stage_id(dnf):
    return _digest(tuple((op, tuple(map(hex, a)), hex(b), hex(m))
                         for op, a, b, m in clause) for clause in dnf)


def _neg(a):
    return tuple(-v for v in a)


def _atom(op, a, b, m=0):
    """Normalized literal a dot x <= b, = b, or (not) congruent b mod m."""
    g = gcd(m, *a)
    if not g:
        return b >= 0 if op == "le" else b == 0
    if op != "le" and b % g:
        return op == "nmod"
    a, b, m = tuple(v // g for v in a), b // g, m // g
    if m:
        if m == 1:
            return op == "mod"
        a = tuple(v % m for v in a)
        b %= m
        a, b = min((a, b), (tuple(-v % m for v in a), -b % m))
    elif op == "eq" and a < _neg(a):
        a, b = _neg(a), -b
    return op, a, b, m


def _clause(items):
    constraints, bounds = set(), {}
    for literal in items:
        if literal is False:
            return None
        if literal is True:
            continue
        op, a, b, m = literal
        if op == "le":
            bounds[a] = min(bounds.get(a, b), b)
        else:
            if m and ("nmod" if op == "mod" else "mod", a, b, m) in constraints:
                return None
            constraints.add(literal)
    for a, b in bounds.items():
        other = bounds.get(_neg(a))
        if other is not None:
            if b + other < 0:
                return None
            if b + other == 0:
                constraints.add(_atom("eq", a, b))
                continue
        constraints.add(("le", a, b, 0))
    return tuple(sorted(constraints))


def _dnf(clauses):
    values = set()
    for clause in clauses:
        if clause == ():
            return _TRUE
        if clause is not None:
            values.add(clause)
    return tuple(sorted(values))


def _product(left, right):
    if not left or not right:
        return _FALSE
    return _dnf(_clause(x + y) for x in left for y in right)


def _single(op, a, b, m=0):
    return _dnf([_clause([_atom(op, a, b, m)])])


def _opposite(literal):
    op, a, b, m = literal
    if op == "le":
        return _single("le", _neg(a), -b - 1)
    if op == "eq":
        return _dnf(_single("le", a, b - 1) + _single("le", _neg(a), -b - 1))
    return _single("mod" if op == "nmod" else "nmod", a, b, m)


def _complement(dnf):
    out = _TRUE
    for clause in dnf:
        out = _product(out, _dnf(piece for atom in clause for piece in _opposite(atom)))
    return out


def _start(code, invert):
    # Mark polarity in a backwards pass. Only needed disjunctive forms are built.
    signs, todo = [], [invert]
    for item in reversed(code):
        sign = todo.pop()
        signs.append(sign)
        if item[0] in ("and", "or", "not"):
            todo.extend([sign ^ (item[0] == "not")] * item[1])
    stack = []
    for item, sign in zip(code, reversed(signs)):
        op = item[0]
        if op == "constant":
            stack.append(_TRUE if sign ^ item[1] else _FALSE)
        elif op == "not":
            pass
        elif op in ("and", "or"):
            count = item[1]
            pieces = [stack.pop() for _ in range(count)]
            if (op == "and") ^ sign:
                combined = _TRUE
                for piece in pieces:
                    combined = _product(combined, piece)
            else:
                combined = _dnf(c for piece in pieces for c in piece)
            stack.append(combined)
        else:
            op, a, b, m = item
            if op in (">", ">="):
                a, b = _neg(a), -b
            if op in ("<", ">"):
                b -= 1
            if op == "!=":
                sign = not sign
            kind = op if m else "eq" if op in ("=", "!=") else "le"
            stack.append(_opposite((kind, a, b, m)) if sign else _single(kind, a, b, m))
    return stack[0]


def _without(a, j):
    return a[:j] + (0,) + a[j+1:]


def _plan(c, j):
    indices = [i for i, (_, a, _, _) in enumerate(c) if a[j]]
    eqs = [i for i in indices if c[i][0] == "eq"]
    if not indices:
        return "skip", [], 1, 1
    if eqs:
        return "pivot", [min(eqs, key=lambda i: abs(c[i][1][j]))], 1, 1
    low = [i for i in indices if c[i][0] == "le" and c[i][1][j] < 0]
    high = [i for i in indices if c[i][0] == "le" and c[i][1][j] > 0]
    mods = [i for i in indices if c[i][3]]
    banned = sum(c[i][0] == "nmod" for i in mods)
    period = lcm(*(c[i][3] // gcd(c[i][3], c[i][1][j]) for i in mods))
    if not low or not high:
        if not banned:
            return "compatibility", mods, period, 1 + len(mods)*(len(mods)+1)//2
        choice = ("residues", mods, period, period)
    else:
        side = min((low, high), key=lambda rows: sum(abs(c[i][1][j]) for i in rows))
        choice = ("boundary", side, period, period*sum(abs(c[i][1][j]) for i in side))
        # A narrow strip can be enumerated even when the period is enormous.
        for i in low:
            for k in high:
                if c[k][1] == _neg(c[i][1]):
                    width = c[i][2] + c[k][2] + 1
                    if width < choice[3]:
                        choice = ("strip", [i, k], period, width)
    if (1 << banned) < choice[3] and all(not any(_without(c[i][1], j)) for i in indices):
        return "interval", indices, period, 1 << banned
    return choice


def _join(left, right):
    if left is None or right is None:
        return None
    x, m = left
    y, n = right
    g = gcd(m, n)
    if (y-x) % g:
        return None
    step = (y-x)//g * pow(m//g, -1, n//g) % (n//g)
    return x + m*step, m*(n//g)


def _count_interval(active, j, period):
    lo = hi = None
    base, forbidden = (0, 1), []
    for op, a, b, m in active:
        u = a[j]
        if not m:
            if u > 0:
                hi = b//u if hi is None else min(hi, b//u)
            else:
                lo = -((-b)//u) if lo is None else max(lo, -((-b)//u))
        else:
            # A primitive unary modular literal has invertible coefficient.
            pair = (b * pow(u, -1, m) % m, m)
            if op == "mod":
                base = _join(base, pair)
            else:
                forbidden.append(pair)
    if lo is None:
        lo = 0 if hi is None else hi - period + 1
    hi = lo + period - 1 if hi is None else min(hi, lo + period - 1)
    if hi < lo or base is None:
        return 0
    total = 0
    for size in range(len(forbidden)+1):
        for subset in combinations(forbidden, size):
            group = base
            for pair in subset:
                group = _join(group, pair)
            if group is not None:
                x, m = group
                total += (-1)**size * ((hi-x)//m - (lo-1-x)//m)
    return total


def _solve_clause(c, j, plan):
    mode, rows, period, cost = plan
    if mode == "skip":
        return [c], None
    fixed = [atom for atom in c if not atom[1][j]]
    active = [atom for atom in c if atom[1][j]]
    if mode == "interval":
        count = _count_interval(active, j, period)
        return ([tuple(fixed)] if count else []), hex(count)
    if mode == "compatibility":
        out = list(fixed)
        for i in rows:
            _, a, b, m = c[i]
            out.append(_atom("mod", _without(a, j), b, gcd(a[j], m)))
        for i, k in combinations(rows, 2):
            _, a, b, m = c[i]
            _, z, d, n = c[k]
            div = gcd(m*n, m*z[j], n*a[j])
            out.append(_atom("mod", tuple(z[j]*v-a[j]*w for v,w in zip(a,z)),
                             z[j]*b-a[j]*d, div))
        return [_clause(out)], None
    if mode == "residues":
        return [_clause(fixed + [_atom(op, _without(a,j), b-a[j]*r, m)
                                  for op,a,b,m in (c[i] for i in rows)])
                for r in range(period)], None
    out = []
    for i in rows[:1] if mode == "strip" else rows:
        _, a, b, _ = c[i]
        den, sign = abs(a[j]), (1 if a[j] > 0 else -1)
        linear = tuple(-sign*v for v in _without(a,j))
        for slack in range(cost if mode != "boundary" else den*period):
            const = sign*(b-slack)
            branch = fixed + [_atom("mod", linear, -const, den)]
            for op,z,d,n in active:
                v = tuple(den*r+z[j]*s for r,s in zip(_without(z,j),linear))
                branch.append(_atom(op, v, den*d-z[j]*const, den*n))
            out.append(_clause(branch))
    return out, None


def solve(problem):
    """Return a truth value and a compressed trace. No artificial variable box."""
    try:
        prefix, code = _parse(problem)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return None
    inverted = bool(prefix) and prefix[-1][0] == "forall"
    dnf = _start(code, inverted)
    stages = []
    work = len(code)
    for j in reversed(range(len(prefix))):
        if (prefix[j][0] == "forall") != inverted:
            dnf = _complement(dnf)
            inverted = not inverted
        outputs, rules = [], []
        for clause in dnf:
            plan = _plan(clause,j)
            mode, rows, period, cost = plan
            branches, detail = _solve_clause(clause, j, plan)
            work += cost
            outputs.extend(branches)
            rules.append([mode, rows, hex(period), hex(cost), detail])
        dnf = _dnf(outputs)
        stages.append([rules, _stage_id(dnf)])
    _require(dnf in (_TRUE, _FALSE))
    return {"answer": bool(dnf) ^ inverted,
            "certificate": {"input": _input_id(prefix, code), "stages": stages},
            "work": work}


# The checker has its own Boolean compiler, interval counter and projection
# engine. It shares syntax checking and canonical literal/set arithmetic.
def _audit_formula(node, prefix, negated):
    flips = {"<":">=", "<=":">", ">":"<=", ">=":"<", "=":"!=", "!=":"=",
             "mod":"nmod", "nmod":"mod"}
    queue, results = [(node, negated, False)], []
    while queue:
        f, inv, reduce = queue.pop()
        if type(f) is bool:
            results.append(_TRUE if f != inv else _FALSE)
        elif reduce:
            out = _TRUE if (f[0] == "and") != inv else _FALSE
            for _ in f[1:]:
                part = results.pop()
                if (f[0] == "and") != inv:
                    out = _product(part,out)
                else:
                    out = _dnf(part+out)
            results.append(out)
        elif f[0] == "not":
            queue.append((f[1], not inv, False))
        elif f[0] in ("and","or"):
            queue.append((f,inv,True))
            # Reproduce the right-to-left fold. Joining adjacent opposite
            # inequalities into an equation can depend on grouping.
            queue.extend((sub,inv,False) for sub in reversed(f[1:]))
        else:
            rel = flips[f[0]] if inv else f[0]
            row = tuple(f[1].get(name,0) for _,name in prefix)
            rhs = f[2]
            if rel in _MOD:
                out = _single(rel,row,rhs,f[3])
            elif rel == "=":
                out = _single("eq",row,rhs)
            else:
                out = _FALSE
                if rel in ("<", "<=", "!="):
                    out += _single("le",row,rhs-int(rel!="<="))
                if rel in (">", ">=", "!="):
                    out += _single("le",_neg(row),-rhs-int(rel!=">="))
                out = _dnf(out)
            results.append(out)
    return results[0]


def _audit_count(c, j, period):
    # A signed collection of progressions, intersected one literal at a time.
    lower, upper = [], []
    weights = {(0,1): 1}
    for op,a,b,n in c:
        v = a[j]
        if not v:
            continue
        if op == "le":
            bound = Fraction(b,v)
            if v < 0:
                lower.append(bound.__ceil__())
            else:
                upper.append(bound.__floor__())
            continue
        next_weights = dict(weights) if op == "nmod" else {}
        for (x,d),w in weights.items():
            common = gcd(v*d,n)
            offset = b - v*x
            if offset % common:
                continue
            size = n // common
            k = (offset//common * pow(v*d//common, -1, size)) % size
            key = (x+d*k, d*size)
            next_weights[key] = next_weights.get(key,0) + (w if op=="mod" else -w)
        weights = {key:w for key,w in next_weights.items() if w}
    start = max(lower) if lower else min(upper)-period+1 if upper else 0
    stop = min(upper+[start+period-1])
    total = 0
    for (x,d),w in weights.items():
        first = start + (x-start)%d
        if first <= stop:
            total += w*(1 + (stop-first)//d)
    return total


def _audit_rule(c, j, rule):
    _require(type(rule) is list and len(rule)==5)
    mode, rows, tag, budget, detail = rule
    _require(type(mode) is str and type(rows) is list and all(type(i) is int for i in rows))
    _require(type(tag) is str and type(budget) is str)
    # Reject noncanonical, potentially expensive substitutions before replay.
    policy = _plan(c, j)
    _require((mode, rows, tag, budget) == (*policy[:2], hex(policy[2]), hex(policy[3])))
    _require(detail is None or (mode=="interval" and type(detail) is str))
    used = [i for i,(_,a,_,_) in enumerate(c) if a[j]]
    _require(all(i in used for i in rows))
    fixed = tuple(t for t in c if not t[1][j])
    low, high, tests, equal = [], [], [], []
    period = 1
    for i in used:
        op,a,b,m = c[i]
        if m:
            tests.append(i)
            period = lcm(period, m//gcd(a[j],m))
        elif op=="eq":
            equal.append(i)
        elif a[j]>0:
            high.append(i)
        else:
            low.append(i)
    if mode == "skip":
        _require(not used and rows == [] and tag == "0x1" and budget == "0x1")
        return [c],1
    _require(used)
    if mode == "pivot":
        _require(len(rows)==1 and rows[0] in equal and tag=="0x1")
        cost = 1
    else:
        _require(not equal and tag == hex(period))
        if mode == "compatibility":
            _require(rows==tests and (not low or not high))
            _require(all(c[i][0]=="mod" for i in tests))
            cost = 1 + len(rows)*(len(rows)+1)//2
        elif mode == "residues":
            _require(rows==tests and (not low or not high))
            cost = period
        elif mode == "interval":
            _require(rows==used and all(not any(_without(c[i][1],j)) for i in used))
            cost = 2**sum(c[i][0]=="nmod" for i in tests)
        elif mode == "boundary":
            _require(rows and (rows==low or rows==high))
            cost = sum(abs(c[i][1][j])*period for i in rows)
        else:
            _require(mode=="strip" and len(rows)==2 and rows[0] in low and rows[1] in high)
            p,q = (c[i] for i in rows)
            _require(p[1] == _neg(q[1]))
            cost = p[2]+q[2]+1
    _require(cost>0 and budget == hex(cost))
    if mode=="interval":
        count = _audit_count(c,j,period)
        _require(detail==hex(count))
        return ([fixed] if count else []), cost
    if mode=="compatibility":
        passed = list(fixed)
        for idx,i in enumerate(tests):
            _,a,b,m = c[i]
            ga = gcd(a[j],m)
            passed.append(_atom("mod",_without(a,j),b,ga))
            for k in tests[:idx]:
                _,v,d,n = c[k]
                gv = gcd(v[j],n)
                divisor = ga*gv*gcd(m//ga,n//gv)
                diff = tuple(a[j]*w-v[j]*u for u,w in zip(a,v))
                passed.append(_atom("mod",diff,a[j]*d-v[j]*b,divisor))
        return [_clause(passed)],cost
    if mode=="residues":
        outputs = []
        for residue in range(period):
            implications = list(fixed)
            for idx in tests:
                op,a,b,m = c[idx]
                implications.append(_atom(op,_without(a,j),b-a[j]*residue,m))
            outputs.append(_clause(implications))
        return outputs,cost

    # Project using integer cross-products with the tested boundary row.
    outputs = []
    for idx in rows if mode=="boundary" else rows[:1]:
        _,p,q,_ = c[idx]
        u = p[j]
        for offset in range(abs(u)*period if mode=="boundary" else cost):
            atoms = [_atom("mod",_without(p,j),q-offset,abs(u))]
            for op,a,b,m in c:
                if not a[j]:
                    atoms.append((op,a,b,m))
                    continue
                other = tuple(u*y - a[j]*x for x,y in zip(p,a))
                rhs = u*b - a[j]*(q-offset)
                if u < 0:
                    other, rhs = _neg(other), -rhs
                atoms.append(_atom(op,other,rhs,abs(u)*m))
            outputs.append(_clause(atoms))
    return outputs,cost


def verify(problem, result):
    """Replay the certificate with checked coverage and independent projections."""
    try:
        prefix, code = _parse(problem)
        _require(type(result) is dict and set(result)=={"answer","certificate","work"})
        _require(type(result["answer"]) is bool and type(result["work"]) is int)
        proof = result["certificate"]
        _require(type(proof) is dict and set(proof)=={"input","stages"})
        _require(type(proof["input"]) is str and proof["input"]==_input_id(prefix,code))
        stages = proof["stages"]
        _require(type(stages) is list and len(stages)==len(prefix))
        polarity = bool(prefix) and prefix[-1][0]=="forall"
        formula = _audit_formula(problem["formula"],prefix,polarity)
        units = len(code)
        for j, stage in zip(reversed(range(len(prefix))),stages):
            _require(type(stage) is list and len(stage)==2)
            negative = prefix[j][0]=="forall"
            if negative != polarity:
                formula = _complement(formula)
                polarity = negative
            rules, end_id = stage
            _require(type(rules) is list and len(rules)==len(formula))
            _require(type(end_id) is str)
            residual = []
            for clause, rule in zip(formula,rules):
                branch, amount = _audit_rule(clause,j,rule)
                units += amount
                residual.extend(branch)
            formula = _dnf(residual)
            _require(end_id==_stage_id(formula))
        _require(formula in (_TRUE,_FALSE))
        return (units == result["work"] and result["answer"] == ((formula==_TRUE) != polarity))
    except (ValueError, TypeError, IndexError, KeyError, RecursionError, ArithmeticError):
        return False


def _choose(clause):
    """A concrete integer in a satisfiable normalized one-variable clause."""
    if clause is None:
        return None
    eq = next((b for op,a,b,m in clause if op == "eq"), None)
    if eq is not None:
        # Normalization gives the primitive equation x = eq.
        return eq if all(_atom(op, (), b-a[0]*eq, m) is True
                         for op,a,b,m in clause) else None
    lo = next((-b for op,a,b,m in clause if op=="le" and a[0]<0), None)
    hi = next((b for op,a,b,m in clause if op=="le" and a[0]>0), None)
    modular = [row for row in clause if row[3]]
    period = lcm(*(row[3] for row in modular))
    if lo is None:
        lo = 0 if hi is None else hi-period+1
    hi = min(hi,lo+period-1) if hi is not None else lo+period-1
    if period <= (1 << sum(row[0]=="nmod" for row in modular)):
        return next((x for x in range(lo,hi+1) if
                     all((((a[0]*x-b) % m)==0) == (op=="mod")
                         for op,a,b,m in modular)),None)

    def count(start,stop):
        return _count_interval(modular+[("le",(-1,),-start,0),("le",(1,),stop,0)],0,period)
    if not count(lo,hi):
        return None
    while lo < hi:
        mid = (lo+hi)//2
        if count(lo,mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def move(problem, history):
    """Return an integer winning next move or None if no such move exists.

    History assigns an initial segment of the quantified variables. Existential
    turns aim to make the matrix true, universal turns to make it false.
    A malformed or complete history raises ValueError.
    """
    prefix, code = _parse(problem)
    _require(type(history) is list and len(history)<len(prefix)
             and all(type(n) is int for n in history))
    index = len(history)
    inv = prefix[-1][0]=="forall"
    dnf = _start(code,inv)
    for j in reversed(range(index,len(prefix))):
        if (prefix[j][0]=="forall") != inv:
            dnf = _complement(dnf)
            inv = not inv
        if j == index:
            break
        dnf = _dnf(branch for c in dnf for branch in _solve_clause(c,j,_plan(c,j))[0])
    for c in dnf:
        unary = _clause(_atom(op,(a[index],),b-sum(u*v for u,v in zip(a,history)),m)
                        for op,a,b,m in c)
        value = _choose(unary)
        if value is not None:
            return value
    return None


def examples():
    """Representative sentences, including unbounded alternating quantifiers."""
    def sentence(prefix,formula):
        return {"kind":"arithmetic","prefix":prefix,"formula":formula}
    xy = [["forall","x"],["exists","y"]]
    return [
        (sentence(xy,["and",["<=",{"y":7,"x":-1},0],["<",{"x":1,"y":-7},7]]), True),
        (sentence(xy,["=",{"y":2,"x":-1},0]), False),
        (sentence([["exists","x"],["forall","y"]],[">=",{"x":1,"y":-1},0]), False),
        (sentence(xy,["and",["mod",{"y":1,"x":-1},0,12],
                            ["mod",{"y":1,"x":-1},6,18],[">",{"y":1,"x":-3},4]]), True),
        (sentence([["exists","n"]],["and",["mod",{"n":1},7,10**60+7],
                                          ["nmod",{"n":1},7,19],[">",{"n":1},10**100]]),True),
        (sentence([["exists","n"]],["and",["nmod",{"n":1},0,2],
                                          ["nmod",{"n":1},1,2]]),False),
        (sentence([],["not",["or"]]), True)
    ]
~~~

### geometry.py

~~~python
"""Exact threshold tests for independent symmetric slice spaces. See Geometry.md."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement as multisets
from math import comb, gcd

__all__ = ["solve", "recognizes", "verify", "examples"]


def _scalar(x):
    if type(x) not in (int, str):
        raise ValueError
    return Q(x)


def _echelon(rows):
    """Sparse row echelon basis with normalized leading coefficients."""
    E = {}
    for row in rows:
        p = dict(row)
        while p:
            k = min(p)
            a = p[k]
            if k not in E:
                E[k] = {j: Q(b, a) for j, b in p.items() if b}
                break
            for j, b in E[k].items():
                v = p.get(j, 0) - a*b
                if v:
                    p[j] = v
                else:
                    p.pop(j, None)
    return E


def _parse(problem):
    if not isinstance(problem, dict) or problem.get("kind") != "geometry":
        raise ValueError
    if set(problem) - {"kind", "slices", "field", "power"}:
        raise ValueError
    field = problem.get("field", "complex")
    power = problem.get("power", 1)
    if field not in ("real", "complex") or type(power) is not int or power < 1:
        raise ValueError
    S = problem["slices"]
    if not isinstance(S, list) or not S or not isinstance(S[0], list):
        raise ValueError
    n, r = len(S[0]), len(S)
    if not n or r > n*(n+1)//2:
        raise ValueError
    rows = []
    for M in S:
        if not isinstance(M, list) or len(M) != n or any(
                not isinstance(row, list) or len(row) != n for row in M):
            raise ValueError
        a = [[_scalar(x) for x in row] for row in M]
        if any(a[i][j] != a[j][i] for i, j in combinations(range(n), 2)):
            raise ValueError
        rows.append({(i,j): a[i][j] for i,j in multisets(range(n),2) if a[i][j]})
    if len(_echelon(rows)) != r:
        raise ValueError
    return n, r, rows, field


def _coordinates(rows):
    support = set().union(*rows)
    return len(support) == len(rows) and all(
        (i,i) in support and (j,j) in support for i,j in support)


def _minors(n, rows):
    cells = {}
    for s, M in enumerate(rows):
        for (i,j), v in M.items():
            cells.setdefault((i,j), []).append((s, v))
            if i != j:
                cells.setdefault((j,i), []).append((s, v))
    pairs = list(combinations(range(n), 2))
    for p, (i,j) in enumerate(pairs):
        for a,b in pairs[p:]:
            row = {}
            for k,l,sign in ((a,b,1),(b,a,-1)):
                for s,x in cells.get((i,k), ()):
                    for t,y in cells.get((j,l), ()):
                        h = (s,t) if s <= t else (t,s)
                        row[h] = row.get(h, 0) + sign*x*y
            yield {h: v for h,v in row.items() if v}


def _next(E, r):
    return _echelon({tuple(sorted(k+(i,))): v for k,v in p.items()}
                    for p in E.values() for i in range(r))


def _quotient(E, r):
    forms = list(multisets(range(r), 2))
    free = [k for k in forms if k not in E]
    d = len(free)
    coords = {k: [int(i == j) for i in range(d)] for j,k in enumerate(free)}
    for k in sorted(E, reverse=True):
        row = [0]*d
        for m,b in E[k].items():
            if m != k:
                _add(row, coords[m], -b)
        coords[k] = row
    return [[coords[min(i,j),max(i,j)] for j in range(r)] for i in range(r)]


def _add(a, b, c):
    if c:
        for i,x in enumerate(b):
            if x:
                a[i] += c*x


def _combination(v, rows):
    a = [0]*len(rows[0])
    for x,row in zip(v,rows):
        _add(a, row, x)
    return a


def _invert(rows):
    n = len(rows)
    a = [list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(rows)]
    for k in range(n):
        p = next((i for i in range(k,n) if a[i][k]), None)
        if p is None:
            return None
        a[k], a[p] = a[p], a[k]
        a[k] = [Q(v,a[k][k]) if v else 0 for v in a[k]]
        for i in range(n):
            if i != k:
                _add(a[i],a[k],-a[i][k])
    return [row[n:] for row in a]


def _chart(B, h):
    # All coefficient vectors are rows. Invert multiplication by h.
    inv = _invert([_combination(h,row) for row in B])
    if inv is None:
        return None
    return [[_combination(b,inv) for b in row] for row in B]


def _mul(A, x, y):
    a = [0]*len(A)
    for i,v in enumerate(x):
        if v:
            _add(a, _combination(y,A[i]),v)
    return a


def _associative(A):
    # Clearing one common denominator preserves the associativity equations.
    scale = 1
    for M in A:
        for row in M:
            for a in row:
                scale = (scale // gcd(scale, a.denominator))*a.denominator
    A = [[[a.numerator*(scale//a.denominator) for a in row] for row in M] for M in A]
    r = len(A)
    for i,j in combinations(range(r),2):
        for k in range(r):
            if _combination(A[j][k], A[i]) != _combination(A[i][k], A[j]):
                return False
    return True


def _trace(A):
    t = [sum(row[j] for j,row in enumerate(M)) for M in A]
    return [[sum(a*b for a,b in zip(t,row) if a and b) for row in M] for M in A]


def _psd(B):
    a = [row[:] for row in B]
    for i in range(len(a)):
        p = a[i][i]
        if p < 0 or not p and any(a[i][i+1:]):
            return False
        if p:
            for j in range(i+1,len(a)):
                if a[j][i]:
                    _add(a[j],a[i],-Q(a[j][i],p))
    return True


def _kernel(B):
    n = len(B)
    E = _echelon({i:x for i,x in enumerate(row) if x} for row in B)
    for j in range(n):
        if j not in E:
            v = [0]*n
            v[j] = 1
            for i in sorted(E,reverse=True):
                v[i] = -sum(v[k]*x for k,x in E[i].items() if i != k and v[k])
            yield v


def _cyclic(A, h, g):
    v = h
    rows = []
    for _ in range(len(A)):
        rows.append({i:x for i,x in enumerate(v) if x})
        v = _mul(A,v,g)
    return len(_echelon(rows)) == len(A)


def _moment(r, t):
    return [t**i for i in range(r)]


def _result(route, yes, cost, exact=False, **data):
    return {"answer":yes,"work":cost,
            "certificate":{"route":route, "exact_at_threshold":exact, **data}}


def _shape(A, h, B):
    """Recognize a local algebra with a standard monomial basis."""
    n = len(A)
    if len(list(_kernel(B))) != n-1:
        return None
    gens = []
    for i in range(n):
        v = [int(j==i) for j in range(n)]
        _add(v, h, -Q(sum(B[i][j]*h[j] for j in range(n)), n))
        gens.append(v)
    # Keep a coordinate basis modulo the square of the maximal ideal.
    def row(v):
        return {i:x for i,x in enumerate(v) if x}
    basis = list(_echelon(row(_mul(A,x,y)) for x,y in multisets(gens,2)).values())
    selected = []
    for i,v in enumerate(gens):
        if len(_echelon(basis+[row(v)])) > len(basis):
            selected.append(i)
            basis.append(row(v))
    # Each nonzero product in sorted order must add a dimension.
    seen = [row(h)]
    todo = [(0,h)]
    while todo:
        j,v = todo.pop()
        for k in range(j,len(selected)):
            p = _mul(A,v,gens[selected[k]])
            if any(p):
                seen.append(row(p))
                if len(seen) > n or len(_echelon(seen)) < len(seen):
                    return None
                todo.append((k,p))
    return selected if len(seen) == n else None


def _algebra(A, h, field, work, planning):
    """At planning time stop at structural coverage, without trying generators."""
    if not _associative(A):
        return _result("nonassociative",False,work,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return _result("trace", False, work, chart=h)
    rad = list(_kernel(B))
    if all(not any(_mul(A,x,y)) for x,y in multisets(rad,2)):
        return _result("square_zero",True,work,not rad,chart=h)
    shape = _shape(A,h,B)
    if shape is not None:
        return _result("monomial",True,work,False,chart=h,generators=shape)
    r = len(A)
    # Try the individual coordinates, then a finite moment curve.
    for i in range(r+1+(r-1)*(comb(r,2)+r)):
        g = ([int(j==i) for j in range(r)] if i < r else _moment(r,i-r+1))
        if _cyclic(A,h,g):
            return _result("cyclic",True,work,False,chart=h,generator=g)
    return None


def _run(problem, planning):
    n,r,rows,field = _parse(problem)
    if _coordinates(rows):
        return _result("coordinates",True,n*n*r,True)
    if planning and r <= 2:
        return True
    # Units of work are source entries and generated coefficient rows.
    w = n*n*r
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    s = comb(r+1,2)-len(E)
    if s < r:
        return _result("deficit",False,w,degree=2,dimension=s)
    if s == r:
        B = _quotient(E,r)
        for t in range(1+r*(r-1)):
            h = _moment(r,t)
            A = _chart(B,h)
            if A is not None:
                ans = _algebra(A,h,field,w,planning)
                if ans is not None or planning:
                    return ans
                break
    if planning:
        return None
    for j in range(3,7):
        count = comb(r+j-1,j)
        if count > 600:
            break
        w += len(E)*r
        E = _next(E,r)
        s = count-len(E)
        if s < r:
            return _result("deficit",False,w,degree=j,dimension=s)
    return None


def recognizes(problem_dict):
    """Guaranteed coverage. False allows further optional searches."""
    try:
        return _run(problem_dict,True) is not None
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return False


def solve(problem_dict):
    """Return a certificate at every positive grouped power, or None."""
    try:
        return _run(problem_dict,False)
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return None

def _check(problem, result):
    """Check one submitted witness directly, without a chart or generator search."""
    if type(result) is not dict or set(result) != {"work","certificate","answer"}:
        return False
    if type(result["answer"]) is not bool or type(result["work"]) is not int:
        return False
    c = result["certificate"]
    if type(c) is not dict or type(c["exact_at_threshold"]) is not bool:
        return False
    tag = c["route"]
    n,r,rows,field = _parse(problem)
    w = n*n*r
    if tag == "coordinates":
        return _coordinates(rows) and result == _result(tag,True,w,True)
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    if tag == "deficit":
        j = c["degree"]
        if type(j) is not int or not 2 <= j <= 6 or type(c["dimension"]) is not int:
            return False
        for _ in range(3,j+1):
            w += len(E)*r
            E = _next(E,r)
        s = comb(r+j-1,j)-len(E)
        return s < r and result == _result(tag,False,w,degree=j,dimension=s)
    if comb(r+1,2)-len(E) != r:
        return False
    h = c["chart"]
    if type(h) is not list or len(h) != r or any(type(x) is not int for x in h):
        return False
    A = _chart(_quotient(E,r),h)
    if A is None:
        return False
    if not _associative(A):
        return result == _result("nonassociative",False,w,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return result == _result("trace",False,w,chart=h)
    rad = list(_kernel(B))
    data = {"chart":h}
    if tag == "square_zero":
        if any(any(_mul(A,x,y)) for x,y in multisets(rad,2)):
            return False
    elif tag == "cyclic":
        g = c["generator"]
        if type(g) is not list or len(g) != r or any(type(x) is not int for x in g):
            return False
        if not _cyclic(A,h,g):
            return False
        data["generator"] = g
    elif tag == "monomial":
        chosen = c["generators"]
        if type(chosen) is not list or any(type(x) is not int for x in chosen):
            return False
        if _shape(A,h,B) != chosen:
            return False
        data["generators"] = chosen
    else:
        return False
    return result == _result(tag,True,w,not rad,**data)


def verify(problem_dict, result_dict):
    try:
        return _check(problem_dict,result_dict)
    except (KeyError,TypeError,ValueError,ZeroDivisionError,IndexError,OverflowError):
        return False


def _staircase(words):
    return [[[int(tuple(a+b for a,b in zip(x,y)) == z)
              for x in words] for y in words] for z in words]


def examples():
    """Inputs are dense arrays of slices. Answers concern border rank."""
    def case(S, yes, **kw):
        return (dict(kind="geometry",slices=S,**kw),yes)
    pencil = [[[1,0],[0,-1]],[[0,1],[1,0]]]
    tangent = _staircase([(0,),(1,)])
    return [
        case([[[1,0],[0,1]]],False),
        case(tangent,True,field="real",power=7),
        case(pencil,False,field="real"),
        case(pencil,True,field="complex"),
        case(_staircase([(i,) for i in range(4)]),True),
        case(_staircase([(0,0),(1,0),(0,1),(1,1)]),True,field="real"),
        case([[[1,0,0],[0,1,0],[0,0,0]],[[0,0,0],[0,1,0],[0,0,1]]],False),
        case([[[1,0],[0,0]],[[0,1],[1,0]],[[0,0],[0,1]]],True)
    ]
~~~

### graphs.py

~~~python
"""Finite-domain elimination with checkable minima and multiplicities.

See Graphs.md for the input format, the work unit, and the catalyst theorem.
"""

from itertools import product
from math import prod


def _require(ok):
    if not ok:
        raise ValueError("Invalid graph or certificate")


def _nat(v):
    return type(v) is int and v >= 0


def _indices(seq, n):
    _require(type(seq) is list and all(_nat(i) and i < n for i in seq))
    _require(len(set(seq)) == len(seq))
    return tuple(seq)


def _parse(p):
    _require(type(p) is dict and p.get("kind") == "graphs")
    task = p.get("task", "csp")
    common = {"kind", "task", "order", "budget"}
    budget = p.get("budget")
    _require("budget" not in p or _nat(budget))
    rules = []
    if task == "catalyst":
        _require(set(p) <= common | {"vertices", "edges", "inverted"})
        n = p["vertices"]
        _require(_nat(n) and budget is not None and budget > 0)
        _require(type(p["edges"]) is list)
        available = set(_indices(p["inverted"], n)) if "inverted" in p else range(n)
        dom = tuple(2 if i in available else 1 for i in range(n))
        for edge in p["edges"]:
            scope = _indices(edge, n)
            _require(scope)
            rules.append((scope, None))
        costs = None
    else:
        _require(task == "csp" and set(p) <= common | {"domains", "constraints", "costs"})
        _require(type(p["domains"]) is list)
        dom = tuple(p["domains"])
        n = len(dom)
        _require(all(_nat(d) and d for d in dom))
        costs = p.get("costs")
        if "costs" in p:
            _require(type(costs) is list and len(costs) == n)
            for d, row in zip(dom, costs):
                _require(type(row) is list and len(row) == d and all(map(_nat, row)))
        _require(type(p["constraints"]) is list)
        for spec in p["constraints"]:
            _require(type(spec) is dict and set(spec) == {"scope", "allowed"})
            scope = _indices(spec["scope"], n)
            _require(type(spec["allowed"]) is list)
            allowed = set()
            for row in spec["allowed"]:
                _require(type(row) is list and len(row) == len(scope))
                _require(all(_nat(a) and a < dom[i] for a, i in zip(row, scope)))
                allowed.add(tuple(row))
            rules.append((scope, allowed))
    given = _indices(p["order"], n) if "order" in p else None
    _require(given is None or len(given) == n)
    return task, dom, costs, rules, budget, given


def _plan(p):
    task, dom, costs, rules, budget, given = _parse(p)
    adj = {i: set() for i in range(len(dom))}
    for scope, _ in rules:
        for i in scope:
            adj[i].update(scope)
            adj[i].discard(i)
    order, borders = [], []
    work = 0
    while adj:
        if given is None:
            v = min(adj, key=lambda i: (dom[i] * prod(dom[j] for j in adj[i]), i))
        else:
            v = given[len(order)]
        border = adj.pop(v)
        order.append(v)
        borders.append(tuple(sorted(border)))
        work += dom[v] * prod(dom[j] for j in border)
        for j in border:
            adj[j].update(border)
            adj[j].difference_update((j, v))
    return task, dom, costs, rules, budget, order, borders, work


def bound(problem):
    """Exact number of bag assignments evaluated before any pruning."""
    try:
        return _plan(problem)[-1]
    except (ValueError, TypeError, KeyError, OverflowError):
        return None


def recognizes(problem):
    return bound(problem) is not None


def _tuples(dom, scope):
    for code in range(prod(dom[i] for i in scope)):
        values = []
        for i in reversed(scope):
            code, digit = divmod(code, dom[i])
            values.append(digit)
        yield tuple(reversed(values))


def solve(problem):
    try:
        task, dom, costs, rules, budget, order, borders, total = _plan(problem)
    except (ValueError, TypeError, KeyError, OverflowError):
        return None
    n = len(dom)
    pos = {v: k for k, v in enumerate(order)}
    original = [[] for _ in range(n + 1)]
    children = [[] for _ in range(n + 1)]
    for scope, allowed in rules:
        original[min((pos[v] for v in scope), default=n)].append((scope, allowed))
    tables, choices = [], []
    spent = 0
    for k, (v, sep) in enumerate(zip(order, borders)):
        table, pick = {}, {}
        for key in _tuples(dom, sep):
            values = dict(zip(sep, key))
            best, count = None, 0
            for a in range(dom[v]):
                spent += 1
                values[v] = a
                cost = a if task == "catalyst" else (costs[v][a] if costs else 0)
                weight = 1
                for scope, allowed in original[k]:
                    t = tuple(values[i] for i in scope)
                    if not (any(t) if allowed is None else t in allowed):
                        weight = 0
                        break
                if not weight:
                    continue
                for j in children[k]:
                    low, num = tables[j][tuple(values[i] for i in borders[j])]
                    if not num:
                        weight = 0
                        break
                    cost += low
                    weight *= num
                if weight and (best is None or cost < best):
                    best, count = cost, weight
                    pick[key] = a
                elif weight and cost == best:
                    count += weight
            table[key] = [best, count]
        tables.append(table)
        choices.append(pick)
        children[min((pos[i] for i in sep), default=n)].append(k)

    low, count = 0, 1
    for k in children[n]:
        c, t = tables[k][()]
        low += c or 0
        count *= t
    if any(() not in allowed for _, allowed in original[n]):
        count = 0
    witness = None
    if count:
        witness = [0] * n
        for k in reversed(range(n)):
            witness[order[k]] = choices[k][tuple(witness[i] for i in borders[k])]
    optimum = None if not count else ((1 << low) if task == "catalyst" else low)
    cert = {"order": order, "tables": [list(t.values()) for t in tables],
            "optimum": optimum, "count": count, "witness": witness}
    if spent != total:
        raise ArithmeticError("Enumeration disagrees with the plan")
    return {"answer": optimum is not None and (budget is None or optimum <= budget),
            "certificate": cert, "work": spent}


def _check(p, result):
    # Scope elimination here uses a list of live relations, independently of
    # the solver's parent links and border construction.
    task, dom, costs, rules, budget, requested = _parse(p)
    n = len(dom)
    _require(type(result) is dict and set(result) == {"answer", "certificate", "work"})
    _require(type(result["answer"]) is bool and _nat(result["work"]))
    cert = result["certificate"]
    _require(type(cert) is dict and set(cert) ==
             {"order", "tables", "optimum", "count", "witness"})
    order = _indices(cert["order"], n)
    _require(len(order) == n and (requested is None or order == requested))
    _require(type(cert["tables"]) is list and len(cert["tables"]) == n)
    live = [(scope, "hard", allowed) for scope, allowed in rules]
    remaining = set(range(n))
    spent = 0
    for v, table in zip(order, cert["tables"]):
        if requested is None:
            around = {i: {i} for i in remaining}
            for scope, _, _ in live:
                for i in scope:
                    around[i].update(scope)
            _require(v == min(remaining, key=lambda i: (prod(dom[j] for j in around[i]), i)))
        remaining.remove(v)
        bucket = [rel for rel in live if v in rel[0]]
        live = [rel for rel in live if v not in rel[0]]
        sep = sorted({i for scope, _, _ in bucket for i in scope if i != v})
        rows = prod(dom[i] for i in sep)
        spent += dom[v] * rows
        _require(spent <= result["work"] and type(table) is list and len(table) == rows)
        for key, pair in zip(product(*(range(dom[i]) for i in sep)), table):
            _require(type(pair) is list and len(pair) == 2)
            target, multiplicity = pair
            _require((target is None or _nat(target)) and _nat(multiplicity))
            # A row has to certify a lower bound on *each* feasible alternative
            # and account exactly for the mass attaining that bound.
            mass = 0
            values = dict(zip(sep, key))
            for a in range(dom[v]):
                values[v] = a
                score = a if task == "catalyst" else (costs[v][a] if costs else 0)
                ways = 1
                for scope, typ, entries in bucket:
                    if typ == "hard":
                        if entries is None:
                            legal = sum(values[i] for i in scope) >= 1
                        else:
                            legal = tuple(values[i] for i in scope) in entries
                        if not legal:
                            ways = 0
                            break
                    else:
                        index = 0
                        for i in scope:
                            index = index * dom[i] + values[i]
                        term, how_many = entries[index]
                        if not how_many:
                            ways = 0
                            break
                        score += term
                        ways *= how_many
                if ways:
                    _require(target is not None and target <= score)
                    if target == score:
                        mass += ways
            _require(mass == multiplicity and (target is None) == (mass == 0))
        live.append((sep, "message", table))

    _require(spent == result["work"] and _nat(cert["count"]))
    value, count = 0, 1
    for scope, typ, entries in live:
        _require(not scope)
        if typ == "hard":
            count *= int(() in entries)
        else:
            val, num = entries[0]
            value += val or 0
            count *= num
    _require(count == cert["count"])
    witness = cert["witness"]
    optimum = cert["optimum"]
    if not count:
        return witness is None and optimum is None and result["answer"] is False
    _require(_nat(optimum) and optimum == ((1 << value) if task == "catalyst" else value))
    _require(type(witness) is list and len(witness) == n)
    _require(all(_nat(a) and a < d for a, d in zip(witness, dom)))
    if task == "catalyst":
        _require(sum(witness) == value)
        _require(all(any(witness[i] for i in edge) for edge in p["edges"]))
    else:
        _require(sum(costs[i][a] if costs else 0 for i, a in enumerate(witness)) == value)
        for rule in p["constraints"]:
            _require([witness[i] for i in rule["scope"]] in rule["allowed"])
    return result["answer"] == (budget is None or optimum <= budget)


def verify(problem, result):
    """Check every local inequality and attainment count, then the witness."""
    try:
        return _check(problem, result)
    except (ValueError, TypeError, KeyError, IndexError, OverflowError):
        return False


def examples():
    star = {"kind": "graphs", "task": "catalyst", "vertices": 5,
            "edges": [[0, i] for i in range(1, 5)], "budget": 2}
    return [
        (star, True),
        ({**star, "inverted": [1, 2, 3, 4]}, False),
        ({**star, "inverted": [1, 2]}, False),
        ({"kind": "graphs", "task": "catalyst", "vertices": 5,
          "edges": [[0, 1, 2], [2, 3, 4]], "budget": 2}, True),
        ({"kind": "graphs", "domains": [2, 3, 2],
          "constraints": [{"scope": [0, 1], "allowed": [[0, 1], [1, 2]]},
                          {"scope": [1, 2], "allowed": [[1, 1], [2, 0]]}],
          "costs": [[0, 2], [0, 0, 0], [1, 0]], "budget": 1}, True),
        ({"kind": "graphs", "domains": [2] * 3,
          "constraints": [{"scope": [i, (i + 1) % 3], "allowed": [[0, 1], [1, 0]]}
                          for i in range(3)]}, False),
    ]
~~~

### hidden.py

~~~python
"""Price observations over a shared tuple of unbounded integers."""
from functools import lru_cache
import json
import arithmetic
import sequences
import strategies


def need(ok):
    if not ok:
        raise ValueError("invalid hidden observation problem or proof")


def layout(p):
    need(type(p) is dict and set(p)=={"kind","variables","legal","questions","accept","budget"}
         and p["kind"]=="hidden" and type(p["budget"]) is int and p["budget"]>=0)
    need(type(p["variables"]) is list)
    prefix = [["exists", x] for x in p["variables"]]
    need(arithmetic.recognizes(dict(kind="arithmetic",prefix=prefix,formula=True)))
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q, a = p["questions"], p["accept"]
    need(type(q) is dict and len(q)<=12 and type(a) is dict and a
         and all(type(k) is str and k for k in list(q)+list(a)))
    for row in q.values():
        need(type(row) is dict and set(row)=={"cost","test"} and
             (row["cost"] is None or type(row["cost"]) is int and row["cost"]>=0))
    return (prefix, convert(p["legal"]), [convert(q[k]["test"]) for k in sorted(q)],
            [q[k]["cost"] for k in sorted(q)], {k:convert(a[k]) for k in sorted(a)})


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    _, _, tests, _, a = layout(p)
    return dict(law="reachable observation fibers", questions=len(tests),
                max_integer_queries=(1+len(a))*2**len(tests))


def reduce_game(p, supplied=None):
    from engine import Profile
    prefix, legal, tests, costs, accept = layout(p)
    game = Profile.from_tests(sorted(p["questions"]), costs, accept)
    log = []
    if supplied is not None:
        need(type(supplied) is list)
    def exists(f):
        ask = dict(kind="arithmetic",prefix=prefix,formula=f)
        ev = arithmetic.solve(ask) if supplied is None else supplied[len(log)]
        need(arithmetic.verify(ask, ev))
        log.append(ev)
        return ev["answer"]
    for w in range(1<<game.n):
        parts = [f if w>>i & 1 else ["not",f] for i,f in enumerate(tests)]
        cell = ["and", legal, *parts]
        if not exists(cell):
            continue
        game.worlds |= 1<<w
        for i in range(game.n):
            if w>>i & 1:
                game.bits[i] |= 1<<w
        for a, f in accept.items():
            if not exists(["and",cell,["not",f]]):
                game.ok[a] |= 1<<w
    need(supplied is None or len(log)==len(supplied))
    return game, log


def solve(p):
    if not recognizes(p):
        return None
    game, log = reduce_game(p)
    conflict = game.cell_failure(game.available)
    out = dict(answer=False, certificate=log, reachable=game.worlds.bit_count())
    if conflict is not None:
        out.update(conflict=conflict, additions=game.minimal_extensions())
    else:
        price, tree = game.optimize()
        out.update(answer=price<=p["budget"], price=price, tree=tree)
    return out


def verify(p, result):
    try:
        need(type(result) is dict and type(result["answer"]) is bool)
        need(type(result["certificate"]) is list)
        g, _ = reduce_game(p, result["certificate"])
        fields = {"answer","certificate","reachable"}
        need(type(result["reachable"]) is int and result["reachable"]==g.worlds.bit_count())
        if "tree" not in result:
            need(set(result)==fields|{"conflict","additions"} and not result["answer"])
            block = g.cell_failure(g.available)
            need(block is not None and json.dumps(block,sort_keys=True)==
                 json.dumps(result["conflict"],sort_keys=True))
            return result["additions"]==g.minimal_extensions()
        need(set(result)==fields|{"tree","price"} and type(result["price"]) is int)
        price = g.check_plan(result["tree"],g.worlds)
        need(price==result["price"] and result["answer"]==(price<=p["budget"]))
        @lru_cache(None)
        def loses(s,b):
            if b<0:
                return True
            if g.common(s) is not None:
                return False
            for i in g.available:
                t = s & g.bits[i]
                f = s ^ t
                if f and t and not loses(f,b-g.costs[i]) and not loses(t,b-g.costs[i]):
                    return False
            return True
        return loses(g.worlds,price-1)
    except (ValueError, KeyError, IndexError, TypeError, RecursionError, ArithmeticError):
        return False


def play(tree, read):
    while "ask" in tree:
        bit = read(tree["ask"])
        need(type(bit) is bool)
        tree = tree["true" if bit else "false"]
    return tree["return"]


def compile_strategy(p):
    """Allow the same nonlinear tests in the original finite response games."""
    prefix = [["exists", x] for x in p["variables"]]
    def convert(x):
        return sequences.compile_formula(x, prefix)
    q = dict(p,legal=convert(p["legal"]),signals=list(map(convert,p["signals"])),
             rules=[dict(r,payoffs=list(map(convert,r["payoffs"]))) for r in p["rules"]])
    need(strategies.recognizes(q))
    return q


def examples():
    bit = ["sign",[0,{"n":1}],[[-1,[1]]],[1]]
    p = dict(kind="hidden",variables=["n"],legal=[">=",{"n":1},0],
             questions={"even":dict(test=bit,cost=2)},
             accept={"left":bit,"right":["not",bit]},budget=2)
    return [(p,True),(dict(p,budget=1),False)]
~~~

### jets.py

~~~python
"""Exact prices for zero testing via batches of initial Hasse jets."""

from collections import deque
from functools import lru_cache
from math import prod


def _nat(n):
    return type(n) is int and n >= 0


def recognizes(p):
    if type(p) is not dict or p.get("kind") != "jets":
        return False
    if set(p) - {"kind", "degree", "batches", "budget", "errors"}:
        return False
    q, e = p.get("batches"), p.get("errors", 0)
    if (not _nat(p.get("degree")) or type(q) is not list or not _nat(e)
            or ("budget" in p and not _nat(p["budget"])) or (e and len(q) > 11)):
        return False
    width = None
    for row in q:
        if (type(row) is not dict or set(row) != {"depths", "cost"}
                or not _nat(row["cost"]) or type(row["depths"]) is not list
                or not all(map(_nat, row["depths"]))):
            return False
        if width is None:
            width = len(row["depths"])
        if len(row["depths"]) != width:
            return False
    return True


def bounds(p):
    if not recognizes(p):
        raise ValueError("invalid jet problem")
    q = p["batches"]
    columns = list(zip(*(r["depths"] for r in q)))
    states = prod(len(set(col) | {0}) for col in columns)
    return {"law": "Hasse jet coverage", "sites": len(columns), "batches": len(q),
            "degree": p["degree"], "errors": p.get("errors", 0),
            "profile_bound": min(states, 1 << len(q)),
            "noisy_transcript_bound": 3**len(q) if p.get("errors", 0) else 0}


def _join(x, y):
    return tuple(map(max, x, y))


def _profiles(q, d):
    # Keep the cheapest realizing subset for each overlap profile.
    zero = (0,) * (len(q[0]["depths"]) if q else 0)
    table = {zero: (0, ())}
    best = None
    for i, row in enumerate(q):
        for x, (cost, path) in tuple(table.items()):
            y = _join(x, row["depths"])
            pair = (cost + row["cost"], path + (i,))
            if sum(y) > d:
                choice = pair + (y,)
                if best is None or choice < best:
                    best = choice
            elif y not in table or pair < table[y]:
                table[y] = pair
    return table, best


def _no_mask(x, q):
    return sum(1 << j for j, row in enumerate(q) if _join(x, row["depths"]) != x)


def _indices(mask):
    return [i for i in range(mask.bit_length()) if mask >> i & 1]


def _robust(q, e, table):
    n = len(q)
    full = (1 << n) - 1
    masks = {_no_mask(x, q): x for x in table}
    gap = min(masks, key=lambda mask: (mask.bit_count(), mask))
    if gap.bit_count() <= 2*e:
        return None, {"nonzero_orders": list(masks[gap]),
                      "common_no_indices": _indices(gap)[:e]}

    # Distance to the set of truthful nonzero response words.
    queue = deque(masks)
    distances = [n + 1] * (1 << n)
    for word in masks:
        distances[word] = 0
    while queue:
        x = queue.popleft()
        for i in range(n):
            y = x ^ (1 << i)
            if distances[y] > distances[x] + 1:
                distances[y] = distances[x] + 1
                queue.append(y)

    @lru_cache(None)
    def distance(free, no):
        if not free:
            return distances[no]
        bit = free & -free
        return min(distance(free ^ bit, no), distance(free ^ bit, no | bit))

    @lru_cache(None)
    def opt(free, no):
        if no.bit_count() > e:
            return 0, False
        if distance(free, no) > e:
            return 0, True
        # The separation test excludes ambiguous complete transcripts.
        def step(i):
            bit = 1 << i
            return (q[i]["cost"] + max(opt(free ^ bit, no)[0],
                                       opt(free ^ bit, no | bit)[0]), i)
        return min(map(step, _indices(free)))

    def tree(free, no):
        _, i = opt(free, no)
        if type(i) is bool:
            return i
        bit = 1 << i
        return {"ask": i, "yes": tree(free ^ bit, no), "no": tree(free ^ bit, no | bit)}

    price, strategy = opt(full, 0)[0], tree(full, 0)
    opt.cache_clear()
    distance.cache_clear()
    return price, {"tree": strategy, "separation": gap.bit_count()}


def solve(p):
    """Decide existence of an observation plan within the optional inner budget."""
    if not recognizes(p):
        return None
    q, d, e = p["batches"], p["degree"], p.get("errors", 0)
    table, best = _profiles(q, d)
    if e:
        price, certificate = _robust(q, e, table)
    elif best is not None:
        price, path, profile = best
        certificate = {"scan": list(path), "depths": list(profile)}
    else:
        price = None
        profile = max(table, key=sum)
        certificate = {"nonzero_orders": list(profile), "common_no_indices": []}
    return {"answer": price is not None and ("budget" not in p or price <= p["budget"]),
            "minimum_worst_cost": price, "certificate": certificate}


def _equal(x, y):
    if type(x) is not type(y):
        return False
    if type(y) is dict:
        return x.keys() == y.keys() and all(_equal(x[k], v) for k, v in y.items())
    if type(y) is list:
        return len(x) == len(y) and all(map(_equal, x, y))
    return x == y


def verify(p, result):
    """Replay the optimum and compare typed JSON, including the plan or conflict."""
    return recognizes(p) and _equal(result, solve(p))


def examples():
    p = dict(kind="jets",degree=2,batches=[dict(cost=2,depths=[2,1])])
    return [(p,True),(dict(p,errors=1),False)]
~~~

### polynomial.py

~~~python
"""Primitive diagonal equations over prime polynomial rings."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, isqrt, prod
import json


ONE = (1,)


def _trim(a):
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def _plus(a, b, p, sign=1):
    c = list(a) + [0] * max(0, len(b) - len(a))
    for j, x in enumerate(b):
        c[j] = (c[j] + sign*x) % p
    return _trim(c)


def _times(a, b, p):
    if not a or not b:
        return ()
    c = [0] * (len(a) + len(b) - 1)
    for j, x in enumerate(a):
        if x:
            for k, y in enumerate(b):
                c[j+k] = (c[j+k] + x*y) % p
    return _trim(c)


def _power(a, n, p):
    b = ONE
    while n:
        if n & 1:
            b = _times(b, a, p)
        n //= 2
        if n:
            a = _times(a, a, p)
    return b


def _divide(a, b, p):
    r = list(a)
    q = [0] * max(0, len(a)-len(b)+1)
    inv = pow(b[-1], -1, p)
    while len(r) >= len(b):
        j = len(r) - len(b)
        q[j] = t = r[-1]*inv % p
        for k, x in enumerate(b):
            r[j+k] = (r[j+k] - t*x) % p
        while r and not r[-1]:
            r.pop()
    return tuple(q), tuple(r)


def _monic(a, p):
    return _times(a, (pow(a[-1], -1, p),), p)


def _gcd(a, b, p):
    while b:
        a, b = b, _divide(a, b, p)[1]
    return _monic(a, p)


def _jet(a, j, p):
    return _trim([comb(k, j)*a[k] % p for k in range(j, len(a))])


def _layers(f, p):
    """Disjoint squarefree blocks, each tagged by its multiplicity."""
    f, scale = _monic(f, p), 1
    while f != ONE:
        g = _gcd(f, _jet(f, 1, p), p)
        w = _divide(f, g, p)[0]
        i = 1
        while w != ONE:
            v = _gcd(w, g, p)
            block = _divide(w, v, p)[0]
            if block != ONE:
                yield block, scale*i
            w, g = v, _divide(g, v, p)[0]
            i += 1
        f, scale = g[::p], scale*p


def _next(state, p):
    out = []
    for n, unit, layers in state:
        d = gcd(n, p)
        after = []
        for u, e in layers:
            if e % d:
                return None
            j = 0 if d == p else -e*pow(n, -1, p) % p
            after.append((u, (e+n*j)//p))
        out.append((n//d, unit, tuple(after)))
    return tuple(out)


def _parse(a):
    def need(b):
        if not b:
            raise ValueError("unsupported polynomial equation")
    need(type(a) is dict and set(a) <= {"kind", "p", "coeff", "exp",
                                        "ask", "zeros", "residue"})
    need(a.get("kind") == "polynomial")
    p, cs, ns = a.get("p"), a.get("coeff"), a.get("exp")
    need(type(p) is int and p >= 2 and all(p % j for j in range(2, isqrt(p)+1)))
    need(type(cs) is list and type(ns) is list and len(cs) == len(ns) >= 3)
    need(all(type(c) is list and c and c[-1] and
             all(type(x) is int and 0 <= x < p for x in c) for c in cs))
    need(all(type(n) is int and n > 0 for n in ns))
    need(a.get("ask", "exists") in ("exists", "infinite"))
    z = a.get("zeros", 0)
    need(type(z) is int and 0 <= z <= len(cs)-3)
    r = a.get("residue", [0, 1])
    need(type(r) is list and len(r) == 2 and all(type(x) is int for x in r)
         and 0 <= r[0] < r[1])
    slope = Fraction(0)
    for n in ns:
        while n % p == 0:
            n //= p
        slope += Fraction(len(ns)-2, n)
    need(slope < 1)
    return p, cs, ns, z, r


def recognizes(a):
    try:
        _parse(a)
        return True
    except (TypeError, ValueError):
        return False


def _cut(state):
    w = len(state)-2
    c = [sum((len(u)-1)*e for u, e in layers) for _, _, layers in state]
    r = sum((len(u)-1)*min(w, e) for _, _, layers in state for u, e in layers)
    slope = sum(Fraction(w, n) for n, _, _ in state)
    offset = sum(Fraction(w*x, row[0]) for x, row in zip(c, state))
    d = (r - w*(w+1)//2 - offset) // (1-slope)
    return d, [(d-x)//row[0] for x, row in zip(c, state)]


def _depth(h, period, residue):
    a, b = residue
    if not period:
        return [h, 0] if h % b == a else None
    g = gcd(period, b)
    if (a-h) % g:
        return None
    k = (a-h)//g * pow(period//g, -1, b//g) % (b//g)
    return [h + period*k, period*(b//g)]


def _states(a):
    p, cs, ns, z, residue = _parse(a)
    initial = [(n, c[-1], tuple(_layers(tuple(c), p))) for c, n in zip(cs, ns)]
    for m in range(len(cs)-z, len(cs)+1):
        for support in combinations(range(len(cs)), m):
            row = tuple(initial[i] for i in support)
            seen = {}
            while row is not None and row not in seen:
                seen[row] = len(seen)
                row = _next(row, p)
            first = seen.get(row, len(seen))
            for state, h in seen.items():
                period = 0 if h < first else len(seen)-first
                depths = _depth(h, period, residue)
                if depths is not None:
                    d, caps = _cut(state)
                    yield state, dict(support=list(support), depths=depths,
                                      degree_bound=d, variable_bounds=caps)


def bounds(a):
    p = _parse(a)[0]
    cases = 0
    estimates = 0
    for _, row in _states(a):
        cases += 1
        estimates += prod(p**(max(-1, b)+1)-1 for b in row["variable_bounds"])
    return dict(law="Frobenius descent and Hasse determinants",
                depth_classes=cases, seed_box_bound=hex(estimates))


def _minor(terms, p):
    """Alternating expansion indexed by the set of used columns."""
    n = len(terms)-1
    sums = {0: ONE}
    for j in range(n):
        nxt = {}
        jets = [_jet(a, j, p) for a in terms[:-1]]
        for mask, v in sums.items():
            for k, jet in enumerate(jets):
                if mask >> k & 1:
                    continue
                dest = mask | (1 << k)
                sign = (-1)**((mask >> k).bit_count())
                nxt[dest] = _plus(nxt.get(dest, ()), _times(v, jet, p), p, sign)
        sums = nxt
    return sums[(1 << n)-1]


def _terms(row, b, p):
    n, unit, layers = row
    c = (unit,)
    for f, e in layers:
        c = _times(c, _power(f, e, p), p)
    out = {}
    for low in product(range(p), repeat=b+1):
        y = _trim(list(low))
        if y:
            term = _times(c, _power(y, n, p), p)
            out.setdefault(term, y)
    return out


def _partials(tables, p):
    for terms in product(*tables):
        total = ()
        for f in terms:
            total = _plus(total, f, p)
        yield total, terms


def _join(tables, p):
    split = len(tables)//2
    index = {}
    for total, left in _partials(tables[:split], p):
        index.setdefault(total, []).append(left)
    for total, right in _partials(tables[split:], p):
        for left in index.get(_plus((), total, p, -1), ()):
            yield left + right


def _count(state, caps, p):
    if min(caps) < 0:
        return 0, None
    tables = [_terms(row, b, p) for row, b in zip(state, caps)]
    found, sample = 0, None
    for terms in _join(tables, p):
        g = terms[0]
        for f in terms[1:]:
            g = _gcd(g, f, p)
        if g == ONE and _minor(terms, p):
            found += 1
            if sample is None:
                sample = [list(f) for f in terms]
    return found * prod(gcd(n, p-1) for n, _, _ in state), sample


def solve(a):
    if not recognizes(a):
        return None
    p = a["p"]
    trace, finite, infinite = [], 0, False
    for state, record in _states(a):
        count, sample = _count(state, record["variable_bounds"], p)
        record.update(count_per_depth=hex(count), reduced_terms=sample)
        if record["depths"][1]:
            infinite |= count > 0
        else:
            finite += count
        trace.append(record)
    yes = infinite if a.get("ask") == "infinite" else infinite or finite > 0
    return dict(answer=yes, total="infinite" if infinite else hex(finite),
                certificate=trace)


def verify(a, result):
    """Full deterministic replay, including negative and infinite claims."""
    if not recognizes(a) or type(result) is not dict:
        return False
    def canonical(data):
        return json.dumps(data, sort_keys=True, allow_nan=False, separators=(",", ":"))
    try:
        return canonical(result) == canonical(solve(a))
    except (ValueError, TypeError, RecursionError):
        return False


def examples():
    p = dict(kind="polynomial",p=2,coeff=[[1],[0,1],[1,1]],exp=[5]*3,ask="infinite")
    return [(p,True),(dict(p,exp=[10]*3),False)]
~~~

### rational.py

~~~python
"""Rational unit equations and single-base power sums. See Rational.md."""
from math import gcd
import arithmetic


def _require(ok):
    if not ok:
        raise ValueError("invalid rational sentence")


def _affine(e, names):
    if type(e) is int:
        return e, {}
    _require(type(e) is list and len(e) == 2)
    k, a = e
    _require(type(k) is int and type(a) is dict)
    for x, c in a.items():
        _require(type(x) is str and x and type(c) is int)
        _require(names is None or x in names)
    return k, a


# Primitive positive triples represented by their pairs of valuations.
_ONE, _TWO, _THREE = (0, 0), (1, 0), (0, 1)
_TABLE = ((_ONE, _ONE, _TWO),
          (_ONE, _TWO, _THREE),
          (_ONE, _THREE, (2, 0)),
          (_ONE, (3, 0), (0, 2)))


def _eq(left, right, delta):
    # left - right = delta
    a0, a = left
    b0, b = right
    coeff = a.copy()
    for x, c in b.items():
        coeff[x] = coeff.get(x, 0) - c
    coeff = {x: c for x, c in coeff.items() if c}
    rhs = delta - a0 + b0
    d = gcd(*coeff.values())
    if not d:
        return rhs == 0
    if rhs % d:
        return False
    return ["=", coeff, rhs]


def _compile(node, names):
    _require(type(node) is list and len(node) == 4 and node[0] == "unit_sum")
    positive, negative = [], []
    for i, term in enumerate(node[1:]):
        _require(type(term) is list and len(term) == 3)
        s, a, b = term
        _require(type(s) is int and s in (-1, 1))
        side = positive if s * (-1 if i == 2 else 1) > 0 else negative
        side.append((_affine(a, names), _affine(b, names)))
    if not positive or not negative:
        return False
    pair, single = (positive, negative) if len(positive) == 2 else (negative, positive)
    branches = []
    for a, b, c in _TABLE:
        for order in (((a, b),) if a == b else ((a, b), (b, a))):
            rows = [_eq(pair[i][j], single[0][j], order[i][j] - c[j])
                    for i in range(2) for j in range(2)]
            if False in rows:
                continue
            if all(row is True for row in rows):
                return True
            branches.append(["and", *(row for row in rows if row is not True)])
    return ["or", *branches] if branches else False


def compile_atom(node):
    """Compile a single unit_sum to arithmetic, retaining free variables."""
    return _compile(node, None)


def compile_power_sum(a, b, terms):
    """Zero test for sum c_i (a/b)^e_i as an arithmetic formula with free names."""
    _require(type(a) is int and type(b) is int and a > b > 0 and gcd(a, b) == 1)
    _require(type(terms) is list)
    parsed = []
    for t in terms:
        _require(type(t) is list and len(t) == 2 and type(t[0]) is int)
        parsed.append((t[0], _affine(t[1], None)))

    def reduce_sum(items):
        items = [(c, e) for c, e in items if c]
        if not items:
            return True
        if all(c > 0 for c, _ in items) or all(c < 0 for c, _ in items):
            return False
        factor = gcd(*(c for c, _ in items))
        items = [(c // factor, e) for c, e in items]
        size = sum(abs(c) for c, _ in items)
        gap = 0
        while size >= a:
            gap += 1
            size //= a
        c, e = items[0]
        branches = []
        for i in range(1, len(items)):
            h, f = items[i]
            for d in range(-gap, gap + 1):
                guard = _eq(f, e, d)
                if guard is False:
                    continue
                u, v = (a, b) if d >= 0 else (b, a)
                num, den = u**abs(d), v**abs(d)
                rest = [(c * den + h * num, e)]
                rest.extend((q * den, x) for q, x in items[1:i] + items[i+1:])
                tail = reduce_sum(rest)
                if tail is False:
                    continue
                if guard is True and tail is True:
                    return True
                branches.append(tail if guard is True else guard if tail is True
                                else ["and", guard, tail])
        return ["or", *branches] if branches else False

    return reduce_sum(parsed)


def _translate(p):
    _require(type(p) is dict and set(p) == {"kind", "prefix", "formula"})
    _require(p["kind"] == "rational")
    out = dict(kind="arithmetic", prefix=p["prefix"], formula=True)
    _require(arithmetic.recognizes(out))
    names = {x for _, x in p["prefix"]}
    stack = [(p["formula"], False)]
    result, opened, count = [], set(), 0
    while stack:
        node, close = stack.pop()
        if type(node) is bool:
            result.append(node)
            continue
        _require(type(node) is list and node and type(node[0]) is str)
        op = node[0]
        if close:
            opened.remove(id(node))
            start = len(result) - (len(node) - 1)
            result[start:] = [[op, *result[start:]]]
        elif op in ("and", "or", "not"):
            _require(id(node) not in opened)
            opened.add(id(node))
            stack.append((node, True))
            stack.extend((u, False) for u in reversed(node[1:]))
        elif op == "unit_sum":
            result.append(_compile(node, names))
            count += 1
        else:
            result.append(node)
    out["formula"], = result
    _require(arithmetic.recognizes(out))
    return out, count


def compile_problem(problem):
    """Translate every unit_sum, preserving the original integer prefix."""
    return _translate(problem)[0]


def recognizes(problem):
    try:
        compile_problem(problem)
        return True
    except (ValueError, TypeError, RecursionError):
        return False


def bounds(problem):
    out, count = _translate(problem)
    return {"law": "signed rational unit equations over 2 and 3",
            "variables": len(out["prefix"]), "unit_sums": count,
            "primitive_rows_per_atom": 7, "linear_tests_upper_bound": 28 * count}


def solve(problem):
    if not recognizes(problem):
        return None
    return arithmetic.solve(compile_problem(problem))


def verify(problem, result):
    return recognizes(problem) and arithmetic.verify(compile_problem(problem), result)


def move(problem, history):
    return arithmetic.move(compile_problem(problem), history)


def examples():
    return [(dict(kind="rational",prefix=[["exists","x"]],
                  formula=["unit_sum",[1,[0,{"x":1}],0],[1,0,0],[1,0,2]]),True)]
~~~

### sequences.py

~~~python
"""Exact sign intervals, arithmetic progressions and finite difference certificates."""
from math import comb, isqrt, gcd
import arithmetic
import polynomial
import rational


def need(ok):
    if not ok:
        raise ValueError("unsupported sequence or incomplete zero certificate")


def sign(x):
    return (x > 0) - (x < 0)


def add(f, b, j, v):
    a = f.setdefault(b, [])
    a.extend([0] * (j + 1 - len(a)))
    a[j] += v


def clean(f):
    for a in f.values():
        while a and not a[-1]:
            a.pop()
    return {b: a for b, a in f.items() if a}


def shift(f, c):
    g = {}
    for b, a in f.items():
        for j, v in enumerate(a):
            add(g, b, j, (b-c)*v)
            for i in range(j):
                add(g, b, i, b*comb(j, i)*v)
    return clean(g)


def evaluate(f, k):
    return sum(pow(b, k)*sum(v*pow(k, j) for j, v in enumerate(a))
               for b, a in f.items())


def signs(f):
    """Maximal half-open sign intervals, None as right endpoint at infinity."""
    stack = []
    while f:
        stack.append(f)
        f = shift(f, min(f))
    runs = [(0, None, 0)]
    for f in reversed(stack):
        out = []
        def emit(l, u, s):
            if l == u:
                return
            if out and out[-1][2] == s:
                l = out.pop()[0]
            out.append((l, u, s))
        for l, u, step in runs:
            if not step:
                emit(l, u, sign(evaluate(f, l)))
                continue
            def test(k):
                return step * sign(evaluate(f, k))
            end = step*sign(f[max(f)][-1]) if u is None else test(u-1)
            if end < 0:
                emit(l, u, -step)
                continue
            lo, hi = l, u
            if hi is None:
                hi = l+1
                while test(hi) < 0:
                    hi = l + 2*(hi-l)
            else:
                hi -= 1
            while lo < hi:
                mid = (lo+hi)//2
                if test(mid) >= 0:
                    hi = mid
                else:
                    lo = mid+1
            emit(l, lo, -step)
            if test(lo) == 0:
                emit(lo, lo+1, 0)
                lo += 1
            emit(lo, u, step)
        runs = out
    return runs


def intervals(terms):
    need(type(terms) is list)
    f = {}
    for t in terms:
        need(type(t) is list and len(t)==2)
        b, a = t
        need(type(b) is int and type(a) is list and all(type(v) is int for v in a))
        for j, v in enumerate(a):
            add(f, b, j, v)
    yield 0, 1, 1, sign(evaluate(f, 0))
    for r in (1, 2):
        g = {}
        for b, a in f.items():
            if b:
                for j, v in enumerate(a):
                    for i in range(j+1):
                        add(g, b*b, i, v*b**r*comb(j, i)*2**i*r**(j-i))
        for l, u, s in signs(clean(g)):
            yield 2*l+r, None if u is None else 2*u+r, 2, s


def advance(c, v):
    return v[1:] + (sum(a*b for a, b in zip(c, reversed(v))),)


def modular(c, v, m, r):
    need(type(m) is int and m>0 and type(r) is int)
    seen = {}
    v = tuple(x % m for x in v)
    while v not in seen:
        seen[v] = len(seen)
        v = tuple(x % m for x in advance(c, v))
    for w, i in seen.items():
        if w[0] == r % m:
            yield i, 0 if i < seen[v] else len(seen)-seen[v]


def val(x, p):
    need(x != 0)
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


def isolated(c, v, p, t, scan):
    """Count distinct zeros by divided differences on each residue."""
    need(all(type(x) is int for x in (p, t, scan)) and t>0 and scan>=0)
    need(p>=3 and all(p%i for i in range(2, isqrt(p)+1)))
    def jump(w):
        for _ in range(t):
            w = advance(c, w)
        return w
    for i in range(len(c)):
        e = tuple(int(j==i) for j in range(len(c)))
        need(all((x-y)%p==0 for x,y in zip(jump(e), e)))
    for r in range(t):
        w = v
        best = None
        j = fact = 0
        while best is None or j <= 2*best:
            if w[0]:
                score = val(w[0], p) - fact
                if best is None or score <= best:
                    best, d = score, j
            j += 1
            if j >= len(c) and best is None:
                break
            fact += val(j, p)
            w = tuple(x-y for x,y in zip(jump(w), w))
        if best is None:
            yield r, t
        elif d:
            w = v
            hits = []
            for i in range(scan):
                if not w[0]:
                    hits.append(r+t*i)
                if len(hits) == d:
                    break
                w = jump(w)
            need(len(hits)==d)
            for h in hits:
                yield h, 0
        v = advance(c, v)


def meet(x, y):
    l,u,t = x
    a,b,s = y
    g = gcd(s,t)
    if (a-l)%g:
        return None
    d = t*(s//g)
    h = l+t*((a-l)//g*pow(t//g,-1,s//g) % (s//g))
    h += ((max(l,a)-h+d-1)//d)*d
    end = b if u is None else u if b is None else min(u,b)
    return (h,end,d) if end is None or h<end else None


def residues(terms, m, r):
    if m==1:
        yield (0,None,1)
        return
    powers = (1,)*len(terms)
    n, seen, hits = 0, {}, []
    while (n%m, powers) not in seen:
        seen[n%m,powers] = n
        v = sum(h*sum(x*pow(n,j,m) for j,x in enumerate(a))
                for h,(_,a) in zip(powers,terms))
        if (v-r)%m==0:
            hits.append(n)
        powers = tuple(h*b%m for h,(b,_) in zip(powers,terms))
        n += 1
    start = seen[n%m,powers]
    for i in hits:
        yield (i,i+1,1) if i<start else (i,None,n-start)


def pull(terms, parts):
    """Inverse image of a union of truncated progressions under |F|."""
    out = set()
    for l,u,t in parts:
        for direction in (1,-1):
            f = [[b,[direction*x for x in a]] for b,a in terms]
            current = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-l]]]) if s>=0]
            if u is not None:
                upper = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-u]]]) if s<0]
                current = [z for x in current for y in upper if (z:=meet(x,y))]
            for y in residues(f,t,l):
                out.update(z for x in current if (z:=meet(x,y)))
    return sorted(out,key=lambda row:(row[0],row[2],-1 if row[1] is None else row[1]))


def compile_formula(node, prefix):
    def rec(x):
        if type(x) is bool:
            return x
        need(type(x) is list and x and type(x[0]) is str)
        op = x[0]
        if op in ("and", "or", "not"):
            return [op, *(rec(z) for z in x[1:])]
        if op == "power_sum":
            _, a, b, terms = x
            need(type(terms) is list)
            for t in terms:
                need(type(t) is list and len(t)==2)
                rational._affine(t[1], {v for _, v in prefix})
            return rational.compile_power_sum(a,b,terms)
        if op not in ("sign", "orbit", "zeros", "depth"):
            return x
        _, index, *data = x
        layers = []
        while type(index) is list and len(index)==3 and index[0]=="abs":
            _, terms, index = index
            next(intervals(terms))
            layers.append(terms)
        need(type(index) is list and len(index)==2)
        k, a = index
        need(type(k) is int and arithmetic.recognizes(
            dict(kind="arithmetic", prefix=prefix, formula=["=", a, 0])))
        def block(l, u, step):
            if step==0 or u==l+step:
                return ["=", a, l-k]
            atoms = [[">=", a, l-k]]
            if u is not None:
                atoms.append(["<", a, u-k])
            if step>1:
                atoms.append(["mod", a, l-k, step])
            return ["and", *atoms]
        def translate(parts):
            for f in layers:
                parts = pull(f,parts)
            return ["or", *(block(*part) for part in parts)]
        if op=="sign":
            terms, keep = data
            need(type(keep) is list and all(type(s) is int and -1<=s<=1 for s in keep))
            return translate([(l,u,t) for l,u,t,s in intervals(terms) if s in keep])
        if op=="depth":
            eq, = data
            need(polynomial.recognizes(eq) and "ask" not in eq)
            rows = polynomial.solve(eq)["certificate"]
            parts = (row["depths"] for row in rows if int(row["count_per_depth"],16))
        else:
            c, v, *args = data
            need(type(c) is list and type(v) is list and len(c)==len(v)>0
                 and all(type(z) is int for z in c+v))
            need(len(args)==(2 if op=="orbit" else 3))
            parts = (modular if op=="orbit" else isolated)(c, tuple(v), *args)
        return translate([(l,None,t) if t else (l,l+1,1) for l,t in parts])
    converted = rec(node)
    return rational.compile_problem(dict(kind="rational", prefix=prefix, formula=converted))["formula"]


def compile_problem(p):
    need(type(p) is dict and set(p)=={"kind","prefix","formula"} and p["kind"]=="sequences")
    return dict(kind="arithmetic", prefix=p["prefix"], formula=compile_formula(p["formula"],p["prefix"]))


def recognizes(p):
    try:
        compile_problem(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    q = compile_problem(p)
    return dict(law="exact integer index sets", variables=len(q["prefix"]),
                program_size=len(arithmetic._parse(q)[1]))


def solve(p):
    return arithmetic.solve(compile_problem(p)) if recognizes(p) else None


def verify(p, result):
    return recognizes(p) and arithmetic.verify(compile_problem(p), result)


def move(p, history):
    return arithmetic.move(compile_problem(p), history)


def examples():
    zero = ["zeros",[0,{"n":1}],[3,-5],[0,1],3,2,1]
    return [(dict(kind="sequences",prefix=[["exists","n"]],
                  formula=["and",zero,[">",{"n":1},0]]),False)]
~~~

### strategies.py

~~~python
"""Uniform strategies under partial observations of an unbounded integer play."""
from itertools import product
from math import prod
import arithmetic
import graphs


def _need(ok):
    if not ok:
        raise ValueError("Invalid strategy problem or transcript")


def _sentence(p, formula):
    return {"kind": "arithmetic", "prefix": [["exists", v] for v in p["variables"]],
            "formula": formula}


def _layout(p):
    _need(type(p) is dict and set(p) == {
        "kind", "variables", "legal", "signals", "players", "rules"})
    _need(p["kind"] == "strategies" and all(type(p[k]) is list for k in
          ["variables", "signals", "players", "rules"]))
    _need(arithmetic.recognizes(_sentence(p, p["legal"])))
    for signal in p["signals"]:
        _need(arithmetic.recognizes(_sentence(p, signal)))
    dom, offset = [], []
    players = p["players"]
    for player in players:
        _need(type(player) is dict and set(player) == {"sees", "actions"})
        d, sees = player["actions"], player["sees"]
        _need(type(d) is int and d > 0 and type(sees) is list)
        _need(all(type(i) is int and 0 <= i < len(p["signals"]) for i in sees))
        _need(len(set(sees)) == len(sees))
        offset.append(len(dom))
        dom.extend([d] * (1 << len(sees)))
    tests, scopes = 0, []
    for rule in p["rules"]:
        _need(type(rule) is dict and set(rule) == {"players", "payoffs"})
        P, F = rule["players"], rule["payoffs"]
        _need(type(P) is list and type(F) is list)
        _need(all(type(i) is int and 0 <= i < len(players) for i in P)
              and len(set(P)) == len(P))
        _need(len(F) == prod(players[i]["actions"] for i in P))
        for f in F:
            _need(arithmetic.recognizes(_sentence(p, f)))
        seen = sorted({i for j in P for i in players[j]["sees"]})
        for bits in product((0, 1), repeat=len(seen)):
            vals = dict(zip(seen, bits))
            cond = ["and", p["legal"]]
            for i in seen:
                s = p["signals"][i]
                cond.append(s if vals[i] else ["not", s])
            scope = []
            for j in P:
                code = 0
                for i in players[j]["sees"]:
                    code = 2 * code + vals[i]
                scope.append(offset[j] + code)
            scopes.append((scope, cond, F))
            tests += len(F)
    return dom, scopes, tests


def _graph(dom, scopes):
    return {"kind": "graphs", "domains": dom, "constraints": [
        {"scope": scope, "allowed": []} for scope, _, _ in scopes]}


def bounds(p):
    dom, scopes, tests = _layout(p)
    return {"strategy_entries": len(dom), "integer_queries": tests,
            "bag_assignments": graphs.bound(_graph(dom, scopes))}


def recognizes(p):
    try:
        _layout(p)
        return True
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False


def _compile(p, supplied=None):
    dom, scopes, tests = _layout(p)
    graph = _graph(dom, scopes)
    if supplied is not None:
        _need(type(supplied) is list and len(supplied) == tests)
    evidence = []
    for constraint, (scope, cond, F) in zip(graph["constraints"], scopes):
        actions = product(*(range(dom[i]) for i in scope))
        for moves, f in zip(actions, F, strict=True):
            query = _sentence(p, ["and", cond, ["not", f]])
            result = arithmetic.solve(query) if supplied is None else supplied[len(evidence)]
            _need(arithmetic.verify(query, result))
            if not result["answer"]:
                constraint["allowed"].append(list(moves))
            evidence.append(result)
    return graph, evidence


def solve(p):
    if not recognizes(p):
        return None
    graph, checks = _compile(p)
    decision = graphs.solve(graph)
    _need(graphs.verify(graph, decision))
    return {"answer": decision["answer"], "work": len(checks) + decision["work"],
            "certificate": {"checks": checks, "decision": decision}}


def verify(p, result):
    try:
        _need(type(result) is dict and set(result) == {"answer", "work", "certificate"})
        c = result["certificate"]
        _need(type(c) is dict and set(c) == {"checks", "decision"}
              and type(c["checks"]) is list)
        graph, checks = _compile(p, c["checks"])
        d = c["decision"]
        return (graphs.verify(graph, d) and result["answer"] is d["answer"]
                and type(result["work"]) is int
                and result["work"] == len(checks) + d["work"])
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError, AttributeError):
        return False


def examples():
    x = ["mod", {"x": 1}, 1, 2]
    y = ["mod", {"y": 1}, 1, 2]
    odd = ["mod", {"x": 1, "y": 1}, 1, 2]
    even = ["not", odd]

    def task(view):
        return {"kind": "strategies", "variables": ["x", "y"],
                "signals": [x, y], "legal": True,
                "players": [{"sees": [0], "actions": 2},
                            {"sees": view, "actions": 2}],
                "rules": [{"players": [0, 1], "payoffs": [even, odd, odd, even]}]}
    return [(task([1]), True), (task([]), False)]



def information_frontier(problem):
    """Every minimal winning information extension and maximal losing one."""
    from itertools import combinations
    _need(recognizes(problem))
    candidates = [(j, i) for j, a in enumerate(problem["players"])
                  for i in range(len(problem["signals"])) if i not in a["sees"]]
    wins, losses = {}, {}
    for k in range(len(candidates) + 1):
        for extra in combinations(candidates, k):
            s = frozenset(extra)
            if any(old <= s for old in wins):
                continue
            p = dict(problem)
            p["players"] = [dict(actions=a["actions"], sees=list(a["sees"]))
                            for a in problem["players"]]
            for j, i in extra:
                p["players"][j]["sees"].append(i)
            r = solve(p)
            _need(verify(p, r))
            if r["answer"]:
                wins[s] = r
            else:
                losses = {old: z for old, z in losses.items() if not old < s}
                losses[s] = r
    def rows(d):
        return [{"add": [list(t) for t in sorted(s)], "proof": z} for s, z in d.items()]
    edges = [[i for i, t in enumerate(candidates) if t not in s] for s in losses]
    result = {"minimal_winning": rows(wins), "maximal_losing": rows(losses),
              "candidate_order": [list(t) for t in candidates], "edges": edges}
    if edges and wins:
        task = {"kind": "graphs", "task": "catalyst", "vertices": len(candidates),
                "edges": edges, "budget": 1 << len(candidates)}
        proof = graphs.solve(task)
        _need(graphs.verify(task, proof))
        _need(proof["certificate"]["optimum"] == 1 << min(map(len, wins)))
        result["cover"] = proof
    return result


def from_edges(n, edges):
    """One integer and one binary action realize an arbitrary access rule."""
    _need(type(n) is int and n >= 0 and type(edges) is list)
    for e in edges:
        _need(type(e) is list and all(type(i) is int and 0 <= i < n for i in e))
    zero = ["=", {"x": 1}, 0]
    signals = [["or"] + [["=", {"x": 1}, j + 1] for j, e in enumerate(edges) if i in e]
               for i in range(n)]
    return {"kind": "strategies", "variables": ["x"],
            "legal": ["and", [">=", {"x": 1}, 0], ["<=", {"x": 1}, len(edges)]],
            "players": [{"sees": [], "actions": 2}], "signals": signals,
            "rules": [{"players": [0], "payoffs": [zero, ["not", zero]]}]}
~~~

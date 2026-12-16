# Implementation and tests

Install the Python listings from [finite real strategies](../FiniteRealStrategies/Source.md) and [growth quantifiers](../AutomaticGrowthQuantifiers/Quantifiers.md) with their dependencies in the same directory. Import real_automata to register this question type. Run test_real_automata.py for the [examples](README.md).

Provide kind real_automata, prime, precision, series, lists digits and real of distinct free names, and formula. Wrap digit formulas as ["D",expr] and real ones as ["R",expr]. Use and, or, not and iff. A binder has the form ["anyR","x",body], similarly allR, anyD and allD. Growth operators use their original syntax with a mixed body. The answer is nonemptiness over all free parameters. Call fiber(problem,result,digits) for the real condition at a particular tuple.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['real_automata.py', 'test_real_automata.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## real_automata.py

~~~python
"""Automatic families of semialgebraic sets with quantifiers in either sort."""
import json
import sys
import engine
import cartier_logic as cl
import automatic_quantifiers as aq
import finite_real as f
import real_charts as rc

need = cl.require
pack = engine.canonical


def constant(p,n,g):
    return [(0,)*(p**n)],[pack(g)]


def hide(A,p):
    """Eliminate the final digit track. Additional hidden digits are allowed."""
    T,Y = A
    def output(s):
        closure = set(s)
        queue = sorted(s)
        for i in queue:
            for j in T[i][:p]:
                if j not in closure:
                    closure.add(j)
                    queue.append(j)
        return pack(f.OR(*(json.loads(y) for y in sorted({Y[i] for i in closure}))))
    def step(s,d):
        return frozenset(j for i in s for j in T[i][p*d:p*d+p])
    return cl.build(frozenset([0]),range(len(T[0])//p),step,output)


def change(A,fn):
    T,Y = A
    memo = {}
    for y in Y:
        if y not in memo:
            memo[y] = pack(fn(json.loads(y)))
    return cl.minimize(T,[memo[y] for y in Y])


class Compiler:
    def __init__(self,p):
        self.c = aq.Compiler(p["prime"],p["precision"],p["series"])
        self.cache = {}

    def compile(self,g,d=(),r=(),check=False):
        n,p = len(d),self.c.p
        key = (pack(g),d,r)
        if not check and key in self.cache:
            return self.cache[key]
        def sub(h,ds=d,rs=r):
            return self.compile(h,ds,rs,check)
        if type(g) is bool:
            return None if check else constant(p,n,g)
        need(type(g) is list and len(g)>1)
        op,*args = g
        if op=="D":
            need(len(args)==1)
            auto = self.c.formula(args[0],d,check)
            if check:
                return
            T,outputs = auto
            out = T,[pack(y) for y in outputs]
        elif op=="R":
            need(len(args)==1)
            rc.parse(list(r),[],args)
            if check:
                return
            out = constant(p,n,args[0])
        elif op in ("and","or","iff","not"):
            need(op in ("and","or") or len(args)==(2 if op=="iff" else 1))
            autos = [sub(h) for h in args]
            if check:
                return
            def combine(labels):
                xs = list(map(json.loads,labels))
                if op=="iff":
                    a,b = xs
                    h = f.OR(f.AND(a,b),f.AND(f.NOT(a),f.NOT(b)))
                else:
                    h = {"and":f.AND,"or":f.OR,"not":f.NOT}[op](*xs)
                return pack(h)
            out = cl.combine(autos,n,p,combine)
        elif op in ("infinite","summable","sparse","countmod"):
            # Validate arity, names, and side conditions independently of the body.
            self.c.formula([*g[:-1],True],d+r,True)
            names,data = args[0],args[1:-1]
            a = sub(args[-1],d+tuple(names),r)
            if check:
                return
            T,Y = a
            labels = list(dict.fromkeys(Y))
            forms = list(map(json.loads,labels))
            chart = rc.eliminate(list(r),[],forms)
            regions,autos = [],[]
            for row in dict.fromkeys(map(tuple,chart["values"])):
                use = dict(zip(labels,row))
                regions.append(f.AND(*(h if b else f.NOT(h) for b,h in zip(row,forms))))
                autos.append(aq.quantify((T,[use[y] for y in Y]),p,len(names),op,data))
            def select(bits):
                return pack(f.OR(*(a for a,b in zip(regions,bits) if b)))
            out = cl.combine(autos,n,p,select)
        elif op in ("anyD","allD","anyR","allR"):
            need(len(args)==2 and cl.name(args[0]) and args[0] not in d+r)
            v,h = args
            if op.startswith("all"):
                h = ["not",h]
            digital = op.endswith("D")
            a = sub(h,d+(v,),r) if digital else sub(h,d,r+(v,))
            if check:
                return
            out = hide(a,p) if digital else change(a,lambda z:f.project(list(r),[v],z))
            if op.startswith("all"):
                out = change(out,f.NOT)
        else:
            raise ValueError("unknown mixed connective")
        self.cache[key] = out
        return out


def parse(p):
    need(set(p)=={"kind","prime","precision","series","digits","real","formula"}
         and p["kind"]=="real_automata")
    for k in ("digits","real"):
        need(type(p[k]) is list and all(map(cl.name,p[k])))
    names = p["digits"]+p["real"]
    need(len(set(names))==len(names))
    c = Compiler(p)
    c.compile(p["formula"],tuple(p["digits"]),tuple(p["real"]),True)
    return c


def recognizes(p):
    try:
        parse(p)
        return True
    except (ValueError,IndexError,KeyError,TypeError,AttributeError,RecursionError):
        return False


def bounds(p):
    return dict(law="automatic real fibers",digit_tracks=len(p["digits"]),
                real_dimension=len(p["real"]))


def solve(p):
    c = parse(p)
    T,Y = c.compile(p["formula"],tuple(p["digits"]),tuple(p["real"]))
    labels = list(dict.fromkeys(Y))
    forms = list(map(json.loads,labels))
    nonempty = rc.eliminate([],[["exists",v] for v in p["real"]],forms)["values"][0]
    return dict(answer=any(nonempty),transition=list(map(list,T)),
                output=[labels.index(y) for y in Y],regions=forms,nonempty=nonempty)


def fiber(p,z,digits):
    need(len(digits)==len(p["digits"]) and all(map(cl.nat,digits)))
    i,base = 0,p["prime"]
    while any(digits):
        d = 0
        for x in digits:
            d = d*base+x%base
        i = z["transition"][i][d]
        digits = [x//base for x in digits]
    return z["regions"][z["output"][i]]


def verify(p,z):
    try:
        return pack(solve(p))==pack(z)
    except (ValueError,KeyError,IndexError,TypeError,AttributeError,ArithmeticError,RecursionError):
        return False


engine.MODULES["real_automata"] = sys.modules[__name__]
~~~

## test_real_automata.py

~~~python
import engine
import real_automata as ra
from math import comb


def task(g,d=(),r=()):
    s = dict(arity=2,num=[[1,0,0]],den=[[1,0,0],[-1,1,0],[-1,0,1]])
    return dict(kind="real_automata",prime=2,precision=1,series={"B":s},
                formula=g,digits=list(d),real=list(r))


def run():
    pascal = ["D",["coef","B",["n","m"],[1]]]
    g = ["anyR","t",["and",["R",["=",["pow","t",2],"x"]],
         ["iff",pascal,["R",[">","t",0]]]]]
    p = task(g,"nm","x")
    z = ra.solve(p)
    assert ra.verify(p,z)
    assert not ra.verify(p,dict(z,answer=False))
    checks = 0
    for n in range(18):
        for m in range(18):
            h = ra.fiber(p,z,[n,m])
            for x in (-1,0,1,2):
                b = ra.f.project([],["x"],ra.f.AND(h,["=","x",x]))
                assert b==(x>0 or (x==0 and comb(n+m,n)%2==0))
                checks += 1
    print(checks,"fiber comparisons")
    zero = ["D",["eq",{"i":1},0]]
    pos = ["R",[">","t",0]]
    good = ["iff",zero,pos]
    for a,b in (("allD","anyR"),("allR","anyD")):
        x,y = ("i","t") if a=="allD" else ("t","i")
        for h,want in (([a,x,[b,y,good]],True),([b,y,[a,x,good]],False)):
            p = task(h)
            assert ra.solve(p)["answer"] is want
            assert engine.verify(p,engine.solve(p))
    large = ["D",["eq",{"n":1,"i":-1},-(10**70)]]
    z = ra.solve(task(["anyD","i",large],"n"))
    assert z["answer"] and z["regions"]==[True]
    bad = task(["anyD","i",["R",["=","i",1]]])
    assert not ra.recognizes(bad)
    print("alternation, typing and padding passed")


if __name__=="__main__":
    run()


def growth():
    # A triangular finite initial section, or the entire line.
    ext = ["R",[">",["pow","x",2],2]]
    g = ["or",ext,["D",["le",{"i":1,"n":-1},0]]]
    count = 0
    for pre in (["infinite",["i"]],["sparse",["i"]],["countmod",["i"],5,[0,2]],
                ["summable",["i"],1,1],["summable",["i"],3,2]):
        p = task(pre+[g],"n","x")
        z = ra.solve(p)
        for n in range(12):
            h = ra.fiber(p,z,[n])
            for x in (-2,0,1,2):
                full = x*x>2
                want = {"infinite":full,"sparse":not full,
                        "countmod":not full and (n+1)%5 in (0,2),
                        "summable":not full or pre[0]=="summable" and pre[2]>pre[3]}[pre[0]]
                assert ra.f.project([],["x"],ra.f.AND(h,["=","x",x]))==want
                count += 1
    print(count,"growth checks")


if __name__=="__main__":
    growth()
~~~

# Universal Engine checks

These checks use Python 3.11 with the modules from the Universal Engine
transfer package on the import path. The two roles of the engine are
different.

* Exact integer elimination checks the implications in the order
  argument, with variables ranging over all nonnegative integers.
  The first query searches for the least integral factor justified
  by the aggregate inequalities. The other checks bound the number
  of blocks in the obstruction. The combinatorial premises are proved
  in [Order](Order.md).
* The finite engine routes the actual permutation predicate through
  Boolean cardinalities, SAT and a count-preserving three-color
  encoding. A selected chord increments a bit at its row and decrements
  it at its column. The bit stays binary and returns to its initial
  value. The two constraints per row-column pair below are exactly
  these updates, using negated literals to express subtraction.
  For a positive target this gives one scan per feasible set, since
  the first selected endpoint fixes the initial bit. At target zero
  the two constant scans correspond to the two blue matchings.

For the finite replay the oracle independently enumerates matchings
of the cubic graph. It also checks the automatic order directly on
each permutation. These checks validate the transport on small inputs.
The SAT search has no polynomial bound here.

~~~python
from itertools import permutations
import routes
import arithmetic


def possible(names,*conditions):
    q = dict(kind="arithmetic", prefix=[["exists",v] for v in names],
             formula=["and",*conditions])
    r = arithmetic.solve(q)
    assert arithmetic.verify(q,r)
    return r["answer"]


# b blocks, e expensive adjacent pairs, h components of H, n chords.
bounds = [
    [">=",dict(b=1),1], ["<=",dict(b=1,e=1,n=-1),0],
    ["<=",dict(e=2,b=-4),0], ["<=",dict(h=1,b=-1,e=-1),0]
]
factor = next(j for j in range(1,5) if not possible(
    "benh",*bounds,[">",dict(h=1,b=-j),0]))
assert factor == 3
assert not possible("mbh", [">=",dict(m=1),3],
                    [">=",dict(h=1,m=-2),-2], ["<=",dict(h=1,b=-factor),0],
                    ["<",dict(b=3,m=-2),-2])


def selection(pi,r):
    n = len(pi)
    inv = [pi.index(j) for j in range(n)]
    def y(p):
        return n+1+(p%(2*n))
    rows = [["card",list(range(1,n+1)),"=",r]]
    for i in range(n):
        rows.append(["card",[y(2*i),i+1,-y(2*i+1)],"=",1])
        rows.append(["card",[y(2*i+2),inv[i]+1,-y(2*i+1)],"=",1])
    return dict(kind="boolean",n=3*n,constraints=rows)


def order(pi,start=0):
    n = len(pi)
    ends = [((2*i-start)%(2*n),(2*j+1-start)%(2*n)) for i,j in enumerate(pi)]
    f,l = zip(*(sorted(p) for p in ends))
    byfirst = {p:i for i,p in enumerate(f)}
    paths = {}
    for p in sorted(byfirst):
        i,j = byfirst[p],byfirst.get(p-2)
        if j is not None and abs(l[i]-l[j]) == 2:
            paths[i] = paths.pop(j)+[i]
        else:
            paths[i] = [i]
    for p in range(2*n):
        a = [int(x<=p)-int(y<=p) for x,y in ends]
        assert sum(abs(a[i]-a[j]) for path in paths.values()
                   for i,j in zip(path,path[1:])) <= 2
    return list(paths.values())


def check(pi):
    n = len(pi)
    order(pi)
    counts = [0]*(n+1)

    def rec(i,used,r):
        if i == n:
            counts[r] += 1
            return
        for j in (pi[i],i,(i-1)%n):
            if j not in used:
                rec(i+1,used|{j},r+(j==pi[i]))
    rec(0,set(),0)
    for r,total in enumerate(counts):
        p = selection(pi,r)
        z = routes.solve(p)
        assert routes.verify(p,z) and z["answer"] == (total>0)
        if total:
            layer = routes.compile_problem(p,"3color_count")
            assert list(layer.decode(layer.encode(z["witness"]))) == z["witness"]


cases = 0
for n in range(3,7):
    for pi in permutations(range(n)):
        if all(j not in (i,(i-1)%n) for i,j in enumerate(pi)):
            check(pi)
            cases += 1
assert cases == 96


for m in range(3,20,2):
    triples = [[3*i+j for j in range(3)] for i in range(m)]
    word = [-2,-1]+sum(triples,[])+[-2,-1]+sum(triples[::-1],[])
    pi = tuple(word[1::2].index(i) for i in word[::2])
    assert min(len(order(pi,p)) for p in range(len(word))) >= 2*m-2
print("Order bound, rotated examples and finite transfers checked",cases)
~~~

# A finite counterexample test without a bound on the number of types

Fix $n\ge2$ and $m>n$. The following reduction preserves **existence of a counterexample** to complete EFX for nonnegative additive goods. It does not assume a finite menu of ordinal preferences.

## Bounding the values

**Theorem.** If any counterexample exists, there is one in which the values of individual goods in every row are distinct positive integers at most
$$
 B=\left\lfloor\sqrt{(m-n+2)^m}\right\rfloor.
$$
For example, four agents and ten goods require at most 16 bits per value, since $B=32768$. For five agents and ten goods the bound is $16807$.

Choose one strict violation for each labeled allocation. There are finitely many, so a sufficiently small perturbation preserves those violations and gives each row strictly positive, pairwise distinct entries. From now on omit allocations with any empty bundle. They cannot be EFX for strictly positive values when $m>n$, because some other bundle contains at least two goods.

Work in one observer's row. Retain the strict violations assigned to that observer for allocations with no empty bundles. Each is $d\cdot x>0$, where $d$ is the indicator of another bundle after deletion minus the indicator of the observer's own bundle. Its support has size at most $m-(n-2)-1=m-n+1$. Include the strict comparisons giving the row's individual ranking and positivity for its cheapest good. These have support at most two. All coefficients belong to $\{-1,0,1\}$.

Scale the row so each right-hand side can be replaced by one with weak inequality. The resulting nonempty polyhedron has a vertex. Indeed, minimizing the sum of coordinates gives a nonempty compact minimizing face by positivity, and an extreme point of that face suffices. Select $m$ independent tight rows at that vertex, forming a matrix $A$. Multiply the vertex by $|\det A|$, a positive integer. Cramer's rule gives integral coordinates whose magnitudes are determinants with one column replaced by ones. Each new row has squared norm at most $m-n+2$. The determinant bound by the product of row norms proves the formula. Scaling each observer independently preserves every chosen strict comparison, hence every complete allocation still fails.

## Excluding a class of profiles at minimum size

Fix the number of agents. In a counterexample with the fewest possible goods there cannot be a nonempty set $R$ of size divisible by $n$ satisfying both of the following conditions for every row.

* Every good of $R$ is weakly preferred to every good outside it.
* The difference between the largest and smallest values in $R$ is at most the smallest value of any good in the whole instance.

Indeed take an EFX allocation of the remaining goods. Remove strict envy cycles by rotating the bundles, which preserves EFX as the multiset of bundles stays fixed and each participant improves. Take a topological order of the resulting acyclic envy graph with enviers preceding those they envy. In that order run full rounds of favorite picks on $R$ without changing the order between rounds.

An earlier observer's new picks dominate the later agent's new picks round by round. Thus deleting any old good works as before. Deleting a new good also works because it is worth at least any old good to the observer, and envy of an old empty bundle is impossible. A later observer had no initial envy of the earlier agent. In the new picks, match each pick of the earlier agent except the first to the later agent's preceding pick. The loss is at most the difference between the other agent's first pick and the observer's last pick, bounded by the value of any deletion. This proves the exclusion.

In a row-strict minimal counterexample these tests only involve shared top sets of sizes $n,2n,\ldots$. They can be used as a filter when searching by increasing total goods. The circuit below works without the minimum-size assumption and leaves this optional filter out.

## Removing the agent permutations

For a partition into $n$ nonempty bundles, draw an edge between agent $i$ and bundle $A$ when $i$ accepts $A$ against every deletion from any bundle in the partition. A perfect matching is exactly an EFX assignment of these bundles. A partition fails precisely when some nonempty set $S$ of bundles has fewer than $|S|$ neighboring agents, by Hall's theorem.

For a given row and bundle $A$, compare its sum with the sum of every nonempty remainder disjoint from it. Identical comparisons are shared across partitions. In one partition the threshold is the largest sum remaining after any deletion. Comparing against deletions from $A$ itself is automatic. The circuit below counts the agents with a neighbor in $S$ by a unary counter and takes a disjunction over $S$. There are 34,105 partitions for four agents and ten goods, compared with 818,520 labeled surjections. The reduction can still be expensive. No claim is made here that this full circuit has been solved.

The input bits give positive values in little-endian order by agent and good. The implementation permits repeated values and any positive value fitting the stated bit width. This larger domain is sound since any witness is itself a counterexample and the theorem gives completeness. The first row is sorted by renaming goods. Leaving out partitions gives a relaxation useful for ruling out counterexamples. A positive answer on a relaxation needs verification against all partitions.

## Circuit generator

Use Python 3.11. The returned dictionary is a UniversalEngineReductions circuit and can be serialized as JSON. A SAT result on the full circuit gives the individual item values directly in the input bits. When testing a candidate, one can scan partitions and stop at the first perfect matching, then add that partition to a relaxation. The optional parameter takes partitions as tuples of bit masks in the format yielded by `partitions`.

```python
from functools import cache, reduce
from math import isqrt

def partitions(n, m):
    # Add each good to an existing block or start the next block.
    blocks = []
    def visit(g):
        if len(blocks) + m-g < n:
            return
        if g == m:
            yield tuple(blocks)
            return
        for j in range(len(blocks)):
            blocks[j] |= 1 << g
            yield from visit(g+1)
            blocks[j] ^= 1 << g
        if len(blocks) < n:
            blocks.append(1 << g)
            yield from visit(g+1)
            blocks.pop()
    yield from visit(0)

def obstruction(n, m, sample=None):
    assert 2 <= n < m
    bits = isqrt((m-n+2)**m).bit_length()
    width = bits+(m-1).bit_length()
    size = n*m*bits
    gates, outputs = [], []

    def gate(op,*args):
        gates.append([op,*args])
        return size+len(gates)

    zero = gate("and",1,-1)

    def either(a,b):
        return gate("or",a,b)

    def both(a,b):
        return gate("and",a,b)

    def add(x,y):
        c = zero
        out = []
        for a,b in zip(x,y):
            out.append(gate("xor3",a,b,c))
            c = gate("maj",a,b,c)
        return tuple(out)

    @cache
    def total(i,mask):
        assert mask > 0
        g = mask.bit_length()-1
        h = (i*m+g)*bits+1
        x = tuple(range(h,h+bits))+(zero,)*(width-bits)
        rest = mask ^ (1<<g)
        return add(x,total(i,rest)) if rest else x

    @cache
    def at_least(i,x,y):
        # The highest differing bit takes precedence. Equality passes.
        if not y:
            return -zero
        ok = -zero
        for a,b in zip(total(i,x),total(i,y)):
            ok = gate("maj",a,-b,ok)
        return ok

    for i in range(n):
        for g in range(m):
            outputs.append(reduce(either,total(i,1<<g)[:bits]))
            if i == 0 and g:
                outputs.append(at_least(0,1<<(g-1),1<<g))

    for p in partitions(n,m) if sample is None else sample:
        assert len(p)==n and all(a>0 for a in p)
        assert sum(p)==reduce(int.__or__,p)==(1<<m)-1
        accept = []
        for i in range(n):
            row = []
            for a in p:
                tests = [at_least(i,a,b^(1<<g))
                         for b in p if b!=a and b.bit_count()>1
                         for g in range(m) if b & (1<<g)]
                row.append(reduce(both,tests,-zero))
            accept.append(row)

        fail = []
        for s in range(1,1<<n):
            k = s.bit_count()
            # count[t] means that at least t agents have a neighbor so far.
            count = [-zero]+[zero]*k
            for row in accept:
                hit = reduce(either,(row[j] for j in range(n) if s & (1<<j)))
                for t in range(k,0,-1):
                    count[t] = either(count[t],both(hit,count[t-1]))
            fail.append(-count[k])
        outputs.append(reduce(either,fail))
    return dict(kind="circuit",n=size,gates=gates,outputs=outputs)

def read_values(n,m,bits):
    b = isqrt((m-n+2)**m).bit_length()
    assert len(bits)==n*m*b and all(x in (0,1) for x in bits)
    data = [sum(int(bits[h+j])<<j for j in range(b))
            for h in range(0,len(bits),b)]
    assert min(data)>0
    return [data[h:h+m] for h in range(0,n*m,m)]

def find_allocation(values):
    # Independent check of a possible counterexample by exhaustive partitions.
    n,m = len(values),len(values[0])
    for p in partitions(n,m):
        adj = []
        for v in values:
            totals = [sum(v[g] for g in range(m) if mask & (1<<g)) for mask in p]
            need = max(u-min(v[g] for g in range(m) if mask & (1<<g))
                       for u,mask in zip(totals,p))
            adj.append([j for j,u in enumerate(totals) if u>=need])
        owner = {}
        def augment(i,seen):
            for j in adj[i]:
                if j in seen:
                    continue
                seen.add(j)
                if j not in owner or augment(owner[j],seen):
                    owner[j]=i
                    return True
            return False
        if all(augment(i,set()) for i in range(n)):
            out=[0]*n
            for j,i in owner.items():
                out[i]=p[j]
            return tuple(out)
    return None

def test():
    from pysat.solvers import Solver
    import routes
    assert sum(1 for _ in partitions(4,10))==34105
    for n,m in [(2,3),(3,4),(3,5)]:
        p = obstruction(n,m)
        f = routes.compile_problem(p,"sat").instance
        with Solver(name="cadical195",bootstrap_with=f["clauses"]) as solver:
            assert solver.solve() is False
        print(n,m,f["n"],len(f["clauses"]))
    # Omitting all but one partition lets the two agents both reject a singleton.
    p = obstruction(2,3,[(3,4)])
    bits = [bool((v>>j)&1) for v in (2,2,1)*2 for j in range(3)]
    for target in ["sat","3color_count","independent_set"]:
        t = routes.compile_problem(p,target)
        assert tuple(t.decode(t.encode(bits))) == tuple(bits)
    values = read_values(2,3,bits)
    assert values==[[2,2,1],[2,2,1]] and find_allocation(values) is not None

if __name__ == "__main__":
    test()
```

Pass decoded input bits to `read_values` and the resulting matrix to `find_allocation`. A returned tuple gives bundle masks in agent order and refutes the candidate. For a strictly positive candidate with more goods than agents, returning `None` means that no allocation exists.

The small tests use the UniversalEngineReductions Python modules and `python-sat` with CaDiCaL. They test known positive instances for EFX and a deliberately incomplete search. They give no evidence that the larger conjecture holds beyond the cases actually checked.

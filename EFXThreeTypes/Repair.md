# Repairing an allocation with commonly ranked goods

Consider $n$ agents with nonnegative additive values $v_i$. A complete allocation is EFX if for every observer $i$ and every bundle $B$ the observer values her own share at least as much as $B$ after removing any one good from $B$. This includes the removal of a good worth zero.

We give three sufficient conditions. The first repairs arbitrary starting bundles. The second combines different rankings across groups in one linear feasibility test. The third uses only distances between normalized valuations and maximum item values, and gives full envy-freeness. No bound on the number of distinct goods is required.

## A repair lemma

Give $s$ agents one initial bundle $P_j$ each. Reserve goods $T$ that all $s$ agents rank in the same weakly decreasing order, each worth at most every initial good to each observer. Ties are allowed. The initial bundles may be unfair. Let
$$
 H_i=\max_{j,\ g\in P_j} v_i(P_j\setminus\{g\}),\qquad
 D_i=\sum_j (H_i-v_i(P_j))_+ ,
$$
where an empty maximum is zero and $x_+=\max(0,x)$. Write $L_i(T,k)$ for the value left after deleting the $k$ highest-valued goods of $T$, or zero when $|T|\le k$.

**Lemma.** If $L_i(T,s-1)\ge D_i$ for every $i$, the allocation can be made complete and EFX by permuting initial bundles and adding the reserve goods one at a time. No agent loses utility.

**Proof.** Before each addition remove cycles in the strict envy graph. An arc points to an agent whose bundle the observer strictly prefers. Each cycle rotation gives every participant a strictly better bundle. This terminates because there are finitely many assignments of the current bundles. Add the next reserve good to a bundle that nobody envies, which exists by acyclicity.

Track bundles through permutations. Each time a bundle receives a good, deleting any good leaves at most the value it had immediately before the addition, for every observer. The observer's own value never decreases. Thus every bundle that has received a reserve good passes all final EFX tests, by considering its last addition.

Suppose a final obstruction remains for observer $i$, whose final utility is $u_i$. Some untouched initial bundle witnesses $u_i<H_i$, so at most $s-1$ bundles were touched. For each touched bundle originating at $P_j$, just before its last addition its value to $i$ was at most $u_i$. Thus its reserve goods except the last have total value strictly below $H_i-v_i(P_j)$. Summing contradicts $L_i(T,s-1)\ge D_i$ if any bundle was touched. If none was touched then $D_i>0$ from the observer's initial bundle and $T$ is empty, also impossible. This proves the lemma.

The ordinary ordered extension argument starts with EFX and has $D_i=0$. The deficit term quantifies how far one can start from EFX. For background on common orders see [Plaut and Roughgarden](https://arxiv.org/abs/1707.04769).

## Rounding fractional bundles

Suppose a set of goods is split fractionally into $n$ bundles. Let $M_i$ be observer $i$'s maximum value for any of these goods, or zero for the empty set. There is an integral assignment changing the value of each bundle to each observer by at most
$$
 e_i=nM_i .
$$

For a proof, add zero-value dummy goods to bring the fractional sizes of all bundles up to their ceilings. The deficits sum to an integer, so cutting that many unit goods suffices. Fix every integral entry permanently. Keep each good's column sum one and each bundle's row sum integral and fixed. Also preserve all $n$ observer totals on each active row, initially every row.

On the remaining strictly fractional entries move in a nonzero null direction of these equations up to the first boundary, if possible. Otherwise let $f$ be the number of live entries, $q$ the number of live columns, $a$ the number of live active rows and $b$ the number of live inactive rows. With live entries the sum of the live row equations duplicates the sum of the live column equations. Consequently
$$
 f\le q+(n+1)a+b-1,\qquad 2q\le f.
$$
Every live row and column has at least two entries because its remaining sum is an integer. Hence at most $2(n+1)a-2$ entries lie in active rows. With live entries there must be an active row in this no-direction case. Otherwise the bipartite support has a cycle, yielding an alternating null direction. Drop the observer equations on a live active row with at most $2n+1$ entries. Each step fixes an entry or drops a row.

When a row is dropped with $h$ live entries and remaining sum $k$, the eventual error in either direction is at most $\min(k,h-k) M_i$. Indeed the mass gained on entries that round to one equals the mass lost on entries that round to zero. This proves the bound after deleting the dummies.

## A sufficient linear feasibility test

Partition the agents into groups $C$. For each group fix a separate reserve $T_C$, with all reserves disjoint. Write $F$ for the goods outside the reserves. Within each group its reserve must have a common order and be weakly below every good in $F$. Other groups can rank it arbitrarily. Define $M_i,e_i$ on $F$ as above.

Seek fractional bundles $x_C$ of $F$, one per member of group $C$, with $x_C(g)\ge0$ and $\sum_C |C|x_C(g)=1$ for every $g\in F$. For each observer $i$ in group $C$ impose
$$
 v_i(x_C)-v_i(x_B)\ge 2e_i+v_i(T_B)
 \qquad(B\ne C).
$$
Also require the following reserve budget for each $i\in C$.
$$
 L_i(T_C,|C|-1)\ge 2(|C|-1)e_i.
$$

**Theorem.** Feasibility suffices for complete EFX, with no envy across groups.

Round the fractional bundles by the previous argument. In $C$ all base bundles have values in an interval of width $2e_i$ for observer $i$. At least one reaches $H_i$, so $D_i\le 2(|C|-1)e_i$. Apply the repair lemma in each group. Every final bundle in $B$ has value at most $v_i(x_B)+e_i+v_i(T_B)$ to an outside observer $i$. That observer gets at least $v_i(x_C)-e_i$, as needed.

In particular, one common bottom segment suffices if its value to each observer after removing its largest $n-1$ goods is at least $2n(n-1)$ times that observer's maximum value in the prefix. Use a single group with equal fractional shares. The prefix may have arbitrary disagreement, and all goods can be distinct. A much smaller reserve can suffice when an actual starting allocation has small deficits.

## An explicit test from pairwise distances

Take singleton groups and empty reserves. Suppose $n\ge2$ and each valuation is normalized to total one, with vector $p_i$ and largest entry $M_i$. Set $d_{ij}=\sum_g |p_i(g)-p_j(g)|$.

**Theorem.** A complete envy-free allocation exists if for every distinct $i,j$
$$
 d_{ij}\ge 8n^2(n-1)M_i.
$$
This condition is most useful when differences in relative values are small but spread over many items. [Gagushin, Mertzanidis and Psomas](https://arxiv.org/abs/2511.03810) also use fractional separation followed by rounding. Their Corollary 2 uses squared Euclidean distances between Euclidean unit vectors. The linear dependence on the sum of absolute differences here comes from a different fractional assignment.

For each $j,k$ let $z_{jk}$ be the coordinatewise sign of $p_j-p_k$, taking sign zero at equality. Define
$$
 S_j=\sum_k \left(z_{jk}-(p_k\cdot z_{jk})\mathbf 1\right).
$$
Each coordinate has magnitude at most $2(n-1)$. Observer $i$ scores label $j$ by $p_i\cdot S_j=\sum_k (p_i-p_k)\cdot z_{jk}$. Label $i$ maximizes every summand, and at $k=j$ it gains $d_{ij}$ over label $j$. Thus the fractional assignment
$$
 x_j=\frac{\mathbf 1}{n}+
 \frac{S_j-\frac1n\sum_a S_a}{4n(n-1)}
$$
is nonnegative, has column sums one and gives observer $i$ an advantage at least $d_{ij}/(4n(n-1))$ over $j$. Rounding loses at most $2nM_i$ in each comparison. This proves the theorem.

For example, fix $n$ and use $m$ goods in $n$ equal blocks. Agent $i$ values goods in block $i$ at $1+\delta$ and others at one. Then $d_{ij}/M_i=2m\delta/(n(1+\delta))$. The test works at order $1/\delta$ goods for fixed $n$ as $\delta$ tends to zero. The squared-distance test in the cited corollary requires order $1/\delta^2$ on this family. These are sufficient tests, and this example also admits simpler direct allocations for many block sizes.

The tests give no guarantee for arbitrary profiles with concentrated values and no agreed low-value goods. In particular they do not settle the universal additive EFX conjecture.

## Executable repair and checks

Use exact integers or fractions. Each row lists the values of goods numbered from zero. The initial bundles and the reserve in common order must partition the goods. The code checks the outcome directly even if the budget test fails.

```python
from itertools import product

def value(r, b):
    return sum(r[g] for g in b)

def after(r, b):
    return value(r, b) - min((r[g] for g in b), default=0)

def repair(rows, initial, tail):
    n = len(rows)
    assert n == len(initial) and n > 0
    goods = [g for b in initial for g in b] + list(tail)
    assert sorted(goods) == list(range(len(goods)))
    a = [list(b) for b in initial]
    budget = True
    for r in rows:
        assert len(r) == len(goods) and all(x >= 0 for x in r)
        assert all(r[g] >= r[h] for g,h in zip(tail,tail[1:]))
        assert all(not tail or r[g] >= r[tail[0]] for b in a for g in b)
        H = max(after(r,b) for b in a)
        budget &= value(r,tail[n-1:]) >= sum(max(0,H-value(r,b)) for b in a)

    for good in tail:
        while True:
            # Trace incoming envy until a source or a cycle is found.
            chain = []
            j = 0
            while j not in chain:
                chain.append(j)
                k = next((i for i,r in enumerate(rows)
                          if value(r,a[i]) < value(r,a[j])), None)
                if k is None:
                    break
                j = k
            if k is None:
                a[j].append(good)
                break
            cyc = chain[chain.index(j):]
            saved = [a[i] for i in cyc]
            for t,i in enumerate(cyc):
                a[i] = saved[t-1]

    assert sorted(g for b in a for g in b) == sorted(goods)
    assert all(value(r,a[i]) >= value(r,initial[i]) for i,r in enumerate(rows))
    ok = all(value(r,a[i]) >= after(r,b)
             for i,r in enumerate(rows) for b in a)
    assert not budget or ok
    return budget, a if ok else None

if __name__ == "__main__":
    # Three initial goods with values 1 to 3, two common reserve values 0 to 2.
    tested = repaired = 0
    for x,y in product(range(3),repeat=2):
        if y > x:
            continue
        choices = [list(t)+[x,y] for t in product(range(max(1,x),4),repeat=3)]
        for rows in product(choices,repeat=2):
            for who in product(range(2),repeat=3):
                start = [[j for j,w in enumerate(who) if w==i] for i in range(2)]
                test, answer = repair(rows,start,[3,4])
                if test:
                    tested += 1
                    repaired += any(value(r,start[i]) < after(r,b)
                                    for i,r in enumerate(rows) for b in start)
    print(tested,repaired)
    assert repaired > 0

    # Four agents with an envy cycle, zeros and different reserve values.
    rows = [[1,1,3,3,2,2,2,2],[3,3,1,1,2,2,2,2],
            [1,3,3,1,2,2,2,2],[3,1,1,3,2,2,2,2]]
    rows = [r + [1]*12 + [i%2] for i,r in enumerate(rows)]
    assert repair(rows,[[0,1],[2,3],[4,5,6],[7]],list(range(8,21)))[0]
```

# Counting reversible exchanges near the Reed bound

[ProofAtlas 414](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for $\chi\le\lceil(\Delta+1+\omega)/2\rceil$ on every finite simple graph. We prove a stability estimate on maximum independent sets, then turn it into an integral coloring certificate for nonuniform clique expansions. The general conjecture remains open.

The intermediate parameter is the Hall ratio, the maximum of $|V(H)|/\alpha(H)$ over nonempty induced subgraphs. An upper bound for this ratio alone gives no matching upper bound on the chromatic number. The extra distribution hypothesis in the integral theorem is important. The method refines the private-neighbor count behind classical independence bounds. Other methods such as [Shearer's triangle-free bound](https://www.cs.helsinki.fi/njc/njc1_papers/number4/paper5.pdf) give stronger numerical estimates in some regimes. The focus here is a local inequality recording which exchanges account for slack, with no claim of a best numerical constant.

## A stability inequality with no minimum-degree hypothesis

Let $H$ be a nonempty triangle-free graph of order $n$ and maximum degree at most $d$, where $d\ge3$. Put $a=\alpha(H)$ and

$$K=\max\{5d-5,\ d(d-2)\},\qquad c=(d-2)/K.$$

**Theorem 1.** We have

$$ (d-2)(n-2a)\le K((d+3)a-2n),\qquad
\frac{n}{a}\le\frac{d+3+2c}{2+c}
=\frac{d+3}{2}-\frac{c(d-1)}{2(2+c)}.$$

This also bounds the Hall ratio since the same $d$ applies to every induced subgraph.

**Proof.** Fix a maximum independent set $I$. Every outside vertex touches $I$. Write $r(x)=|N(x)\cap I|$. An outside vertex touching just $i\in I$ is private to $i$. Each $i$ has at most one such vertex, since two would be nonadjacent and could jointly replace it. Write $U$ for the number of members of $I$ with no private vertex, $X$ for the set of outside vertices with $r=2$, and

$$ T=\sum_{x\notin I}(r(x)-2)_+,\qquad
S=\sum_{i\in I}(d-\deg i).$$

Counting edges out of $I$ gives
$$ (d+3)a-2n=U+T+S,\qquad |X|\ge n-2a-T.$$
We sum over all maximum sets, writing brackets for sums with this convention.

**Reversible insertion.** A private vertex $z$ enters by replacing its unique neighbor $l$ in $I$. A vertex $z\in X$ with neighbors $k,l$ enters if $k$ has a private vertex $p$. Replace $k$ by $p$, then $l$ by $z$. The edge $pz$ would make a triangle with $k$, so both moves preserve independence. Fix any deterministic choice of $k$ when both work. Call a double neighbor stuck if neither works. There are at most $dU/2$ stuck vertices per set by incidence counting.

Given the resulting set $J$ and the inserted vertex $z$, the last removed vertex $l$ is private to $z$ in $J$, hence unique. Undo that swap. Either this was the entire insertion or the first removed vertex $k$ was one of the remaining neighbors of $z$. In the latter case $p$ is its unique neighbor in the intermediate set. Each proposed $k$ thus gives at most one preimage. This gives at most $d$ preimages in all.

**Charging adjacent vertices.** Count triples $(I,x,z)$ with $x\in X$ and $z$ a neighbor of $x$ outside $I$. Their count is $[\sum_{x\in X}(\deg x-2)]$.

* If $r(z)\ge3$, there are at most $d[T]$ such triples.
* If $z$ is stuck, it has at most $d-2$ neighbors outside $I$, giving at most $d(d-2)[U]/2$ triples.
* Otherwise insert $z$. Neither of the two neighbors of $x$ in $I$ can be removed, since each removed vertex is adjacent to $z$ and the graph is triangle-free. Also $x$ cannot enter as $p$ since it was a double neighbor. Thus $r_J(x)\ge3$. For given $J,x$ there are at most $r_J(x)$ choices for $z$. In the two-swap reversal, $k$ cannot be $x$, which excludes one candidate in addition to $l$. Hence at most $d-1$ preimages per choice. Since $r\le3(r-2)$ for $r\ge3$, the charge is at most $3(d-1)[T]$.

Together these prove the local inequality

$$\left[\sum_{x\in X}(\deg x-2)\right]\le(4d-3)[T]+d(d-2)[U]/2.$$

To replace $\deg x$ by $d$, charge stuck $x$ at most $d-2$ each. Insert every other $x$ as above. Its shortfall $d-\deg x$ appears in $S$ of the resulting set with at most $d$ preimages. Consequently

$$ (d-2)[|X|]\le (4d-3)[T]+d(d-2)[U]+d[S].$$

Apply the lower bound on $|X|$ and use $K\ge 4d-3+(d-2)$. Dividing by the number of maximum sets and rearranging proves the theorem.

## An integral theorem for unequal cliques

Suppose $H$ is triangle-free, $d$-regular with $d\ge3$, and the uniform distribution on maximum independent sets gives every vertex the same inclusion probability. Vertex-transitive graphs satisfy this by symmetry. Let $M$ be the number of maximum sets and $f=Ma/n$ the number through each vertex. Replace each vertex $i$ by a clique of size $w_i=t+s_i$ with $t=\min w_i>0$, joining cliques completely along original edges. Define

$$B=\max_i\sum_{j\in N[i]}s_j,\qquad
A=\max_{ij\in E(H)}(s_i+s_j),\qquad b=t\bmod f.$$

**Theorem 2.** The expansion satisfies Reed's bound whenever

$$
 b(d+1-n/a)+(B-A)/2
 \le t\left((d+3)/2-n/a\right).
$$

In particular the right side can be replaced by $tc(d-1)/(2(2+c))$. For bounded perturbations this gives an explicit threshold valid simultaneously in every residue class, using $b\le f-1$.

**Proof.** Give every maximum set $\lfloor t/f\rfloor$ fresh colors, each used once per clique represented in the set. This consumes $(t-b)n/a$ colors. The remaining clique demands are $b+s_i$. Color them in any vertex order using a disjoint palette of $b(d+1)+B$ colors. When processing a clique the previous neighboring demands plus the current demand fit that palette. The expansion has maximum closed neighborhood $(d+1)t+B$ and clique number $2t+A$ by regularity and absence of triangles. Adding the two color costs and rearranging yields exactly the displayed test, even before rounding.

For example the Petersen graph can be represented by two-element subsets of a five-element set, with disjointness as adjacency. Its five maximum independent sets are the four-pair stars, since an intersecting family without a common point lies in a triangle of pairs. Thus $f=2$, $n/a=5/2$, $d=3$. At $t=5$ the test allows $B-A\le2$. Increasing precisely the three neighbors of one vertex by one gives $B=3,A=1$. The construction uses ten colors on the first four copies and seven on the remainder, meeting the bound of 17.

## Engine and verification

[reed.py](reed.py) works on arbitrary nonempty simple quotients, including those outside the theorem. The vertices are numbered from zero. A pair in the returned classes consists of an independent vertex list and the number of distinct colors using that list. No clique expansion is materialized.

```python
import reed
spec = {"weights":[3]*7, "edges":[[i,(i+1)%7] for i in range(7)]}
out = reed.solve(spec)
assert out["answer"] and out["bound"] == 8
assert sum(t for vertices,t in out["classes"]) == 7
```

At each step enumerate the maximum independent sets on the positive support by branching on membership of a vertex. Put the same rational mass on each until some demand reaches zero. The reported fractional cost is that of this feasible decomposition, with no optimality assertion. Triangle-free layers also give $[U]$ and $[T]$ for the active induced graph. For each active vertex, swapping it out for its private neighbor bijects such choices with maximum sets where the vertex is outside and private, justifying the private count.

Round down the masses and try to complete the residual demands. If that fails, restart with no colors fixed. The small finite-domain case uses the Universal Engine graph solver and certificate checker with subsets as colors and disjointness as the edge relation. Otherwise the search enumerates compatible sets of previously used colors, introducing new colors in consecutive order. Permuting unused colors fixes every earlier assignment, making this restriction complete. Every returned positive certificate is checked against the original demands and edges. The Boolean answer concerns the finite expansion at the stated bound. Enumeration can be exponential and Python memory and recursion limits apply.

[Tests](test_reed.py) check the exchange inequality on 360 seeded triangle-free instances, verify certificates against direct clique enumeration and exercise infeasible and feasible multicoloring budgets. These are written proofs without formal verification.

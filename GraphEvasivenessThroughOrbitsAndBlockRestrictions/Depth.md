# A lower bound by transferring a nonconstant property to equal cells

Let $D(P)$ be deterministic adjacency-query depth for a nonconstant isomorphism-invariant increasing property on $n$ vertices. Write $K_a$ for a clique and $E_a$ for an edgeless graph. The property may be different at every order.

## 1. Equal cells

**Theorem.** Suppose $n=ks$, where $s$ is a prime power, and either

* $k=4$, or
* $k$ is an odd prime for which $(k-1)/2$ equals one or is a prime power.

Then
$$
           D(P)\ \ge\ \binom k2 s^2
             \ =\ \left(1-\frac1k\right)\frac{n^2}2.              \tag{1}
$$
The same conclusion holds with $ks\le n$ if one can fix the graph on the other $n-ks$ vertices and join each such vertex to all or none of the $ks$ vertices so that the remaining graph property on $ks$ vertices is nonconstant.

For example the coefficients of $n^2$ are $3/8$, $2/5$, $3/7$, $5/11$ and $8/17$ for $k=4,5,7,11,17$. These are bounds on specified orders. For comparison [Scheidweiler and Triesch](https://doi.org/10.1137/120888703) obtain $n^2/3-o(n^2)$ for general orders.

### A change of coordinates

Partition the vertices into $k$ cells indexed by $\mathbb Z/k$ with labels in $\mathbb F_s$. Build a chain of translation-invariant internal graphs
$$
                 E_s=H_0\subset H_1\subset\cdots\subset H_L=K_s
$$
by adding one nonzero additive difference up to sign at a time. Each added graph has maximum degree at most two and hence has a proper coloring $c$ by elements of $\mathbb Z/k$.

For a graph $H$ in the chain write $U(H)$ for $k$ disjoint copies, and $J(H)$ for the result of adding all edges between cells. Then
$$
                         U(H_i)\ \subseteq_{\rm iso}\ J(H_{i-1}).
$$
Indeed send $(a,x)$ to $(a+c(x),x)$ using the coloring of the added difference. This is a permutation. Old edges remaining internal are still edges, and every added edge goes between cells.

At the first $i$ with $P(J(H_i))=1$, therefore, $P(U(H_i))=0$. This also holds at $i=0$ by nontriviality. Freeze that internal graph on all cells and leave **all** intercell edges free. Let $f$ on graphs on $k$ vertices be the property induced by choosing the whole bipartite block or none for each pair of cells. It is increasing, invariant under every permutation of the cells and nonconstant.

### Transfer of the signed tests

Suppose $D(P)<\binom k2 s^2$. The actual restriction has a tree saving a free query since simulating the original tree costs at most $D(P)$ queries. Its free coordinates are individual edges. Independent additive translations in the cells form a prime-power group acting transitively on each bipartite block. Every permutation $\pi$ of the cells normalizes these translations. Adjoining $\pi$ yields a cyclic quotient, so the [signed fixed-set test](Divisors.md) on the restriction gives
$$
           \sum_{F=\pi F,\ f(F)=0}(-1)^{o_\pi(F)}=0                \tag{2}
$$
where $o_\pi$ counts chosen orbits of **cell pairs**. This holds for every $\pi$, including the identity. It is important here that we have an actual bound on the depth before freezing any variables. Arbitrary restrictions need not preserve nonevasiveness.

For an odd prime $k$, use a $k$-cycle. The terms in (2) correspond to sets of distances on $\mathbb F_k$ up to sign. The group $\mathbb F_k^\times/\{\pm1\}$ acts regularly on these distances, preserving the terms and their signs. If its order is a positive power of a prime $\ell$, reduction modulo $\ell$ leaves only choices fixed by the whole group. These are the empty and the full choices, and just the empty one is rejected. This contradicts (2). If the group has order one there is a single distance and the same contradiction is exact.

For $k=4$, evaluate (2) on a four-cycle. The two orbits are a perfect matching and its complementary four-cycle. Exactly one must be accepted, necessarily the four-cycle by containment. Thus single edges are rejected and graphs with five edges are accepted. A three-cycle gives exactly one acceptance between a triangle with an isolate and a spanning star. Now sum the **accepted** inputs for the identity permutation, which also has signed sum zero since the whole cube cancels. The three-edge stars and triangles together contribute $-4$, four-cycles contribute $3$, five-edge graphs contribute $-6$, and the clique contributes $1$. Each remaining type with uncertain answer, namely an adjacent pair, a four-vertex path or the complement of an adjacent pair, has twelve labelled copies. Thus this sum is $-6$ modulo twelve, impossible. This proves (1).

**Transfer principle.** The argument works for any $k\ge3$ for which no nonconstant monotone graph property satisfies (2) for every permutation. There is also a homological variant. By Smith theory the complex of rejected graphs of $f$ would have to be acyclic over the field of characteristic dividing $s$, since it is the fixed complex under the independent translations. In particular it would be rationally acyclic. This uses the fixed complex on orbit sets, whose realization is identified with the fixed set by distributing the weight of each vertex equally over its orbit. See [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140) and [Miller](https://arxiv.org/abs/1306.0110).

## 2. Unequal cells and an influence bound

Let $n=q+r$ with $q$ a prime power and $r\ge1$. For a fixed graph $H$ on the $r$ vertices and $J$ a subset of those vertices, join every vertex in $J$ to the entire $q$-set, using no other cross edges. Write $b_H(J)$ for the answer with a clique on the $q$-set minus the answer with an independent set there. This is a zero-one function. Identify subsets with Boolean vectors.

**Theorem.** If $b_H$ is nonzero and has real multilinear degree $d$, then
$$
                      D(P)\ge\binom q2+qd.                         \tag{3}
$$

Indeed select a monomial of degree $d$ with nonzero coefficient, indexed by $T$. Freeze the cross edges outside $T$ to zero, leaving all edges inside the $q$-set and from it to $T$ free. The affine group on $\mathbb F_q$ acts with one internal orbit and one cross orbit for each member of $T$. The signed sum of accepted invariant assignments is, up to sign, the coefficient
$$
                \sum_{J\subseteq T}(-1)^{d-|J|} b_H(J).
$$
If the depth were smaller than the number of free edges the signed test would make this zero. The proof includes $d=0$.

For example if $H$ is empty or complete then $b_H$ is symmetric and is the difference of two threshold functions of $|J|$. If nonconstant it indicates a nonempty proper interval $[a,b]$ of the integer weights $0,\ldots,r$. The top coefficient is, up to sign,
$$
             (-1)^b\binom{r-1}b-(-1)^{a-1}\binom{r-1}{a-1},
$$
with binomial coefficients outside range interpreted as zero. Cancellation requires $0<a\le b<r$, $a+b=r$, and $r$ odd. In that case set one bit to zero. The interval on $r-1$ variables no longer satisfies the cancellation criterion. Thus the depth in this example is at least $\binom q2+q(r-1)$, and at least $\binom n2-\binom r2$ outside the exception. For comparison see the [degree-interval test for the influence of an apex](../EvasivenessBeyondHomomorphisms/Influence.md).

## 3. Forced answers across a cut

Suppose $s$ is a prime power with $\max(q,r)\le s\le n$, and
$$
         D(P)<\min\left\{\binom s2,\ \binom n2-\binom r2\right\}.
$$
Then
$$
                    P(K_{q,r})=1,\qquad P(K_q+K_r)=0.              \tag{4}
$$
Here $+$ denotes disjoint union. First $P(K_s+E_{n-s})=0$, since otherwise fixing $n-s$ isolates gives a nonconstant property on $s$ vertices contradicting the prime-power theorem. The same holds for the dual property. In particular $P(K_q+E_r)=0$, and the graph with complete cross edges and a clique on the $q$-set is accepted, by duality and $r\le s$.

Fix the $r$-set empty internally and leave the rest free. Impose the affine group of the $q$-set and rotation on the $r$-set. To justify the two-orbit test when the rotation order and $q-1$ are not coprime, use the additive translations and **one** permutation acting by a primitive multiplier on the field and by the rotation on the other set. The quotient is cyclic. Translations and this permutation are transitive on the cross edges and on the internal edges separately. Thus the signed test forces $P(K_{q,r})=1$. Repeat for the dual to get (4). Monotonicity now determines the answer with all cross edges, or no cross edges, for every pair of internal graphs.

The order restrictions and the nonzero influence hypothesis in these results matter. The arguments do not force a suitable influence or equal-cell restriction for every property and every order.

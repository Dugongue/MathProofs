# Sixth-deficit graph-cubic threshold

This companion result depends on the full proof of $M(F_G)=|E(G)|+\tau(G)$ in the accompanying graph-cubic note.

**Theorem.** For every $n\ge4$ and every field, deciding whether $M(F_G)\ge T(n)-6$, where $T(n)=\binom n2+n-1$, is deterministically adjacency-query evasive.

**Proof.** Let $H$ contain the missing edges of $G$. As in the companion note,
$$
M(F_G)=T(n)-\bigl(|E(H)|+\omega(H)-1\bigr).
$$
The positive missing-edge complex consists of $H$ with $|E(H)|+\omega(H)\le7$. All graphs with at most four edges qualify, because their largest clique has size at most three. At five edges, precisely the triangle-free graphs qualify. No graph with more edges qualifies.

The signed count of triangle-free five-edge graphs on a fixed no-isolate support of $v$ labeled vertices is
$$
(v,\text{count})=(5,72),(6,1341),(7,4305),(8,5880),(9,3780),(10,945).
$$
Consequently, with $N=\binom n2$, the positive Euler sum is
$$
\begin{aligned}
Q_6(n)
={}&\sum_{r=0}^{4}(-1)^r\binom Nr
 -72\binom n5-1341\binom n6-4305\binom n7\\
 &-5880\binom n8-3780\binom n9-945\binom n{10}\\
={}&-\frac{(n-3)(n-2)}{3840}
 (n^8-26n^6-100n^5+221n^4+1204n^3+924n^2-3504n-640).
\end{aligned}
$$
Direct substitution gives $Q_6(4)=5$ and $Q_6(5)=54$. For $n=6+t$, the octic factor is
$$
247040+706992t+655260t^2+293644t^3+73901t^4
+11060t^5+982t^6+48t^7+t^8>0.
$$
Thus $Q_6(n)<0$ for $n\ge6$, so the Euler sum never vanishes at a nontrivial order. The decision-tree Euler obstruction proves the theorem. For $n\le3$ the threshold is trivial.

The finite count has a short independent certificate. Five-edge graphs with no isolates on $v$ labeled vertices number
$$
A_v=\sum_{j=0}^{v}(-1)^j\binom vj\binom{\binom{v-j}{2}}5,
$$
by inclusion-exclusion over isolated vertices. Enumerate graphs containing a triangle by choosing a triangle and two more edges, deduplicating graphs with more than one triangle. The resulting triangle-containing counts on fixed supports $v=4,5,6,7$ are $6,150,240,105$; no such graph has support above seven. Subtracting these from $A_v$ gives the displayed triangle-free counts. The following exact code performs the short enumeration:

    from itertools import combinations
    from math import comb

    n = 10
    pairs = list(combinations(range(n), 2))
    index = {e: i for i, e in enumerate(pairs)}
    seen = set()
    for vertices in combinations(range(n), 3):
        triangle = {index[e] for e in combinations(vertices, 2)}
        outside = [i for i in range(len(pairs)) if i not in triangle]
        for two in combinations(outside, 2):
            seen.add(sum(1 << i for i in triangle.union(two)))
    containing = {}
    for graph in seen:
        support = 0
        for i, (a, b) in enumerate(pairs):
            if graph >> i & 1:
                support |= (1 << a) | (1 << b)
        v = support.bit_count()
        containing[v] = containing.get(v, 0) + 1
    containing = {v: c // comb(n, v) for v, c in containing.items()}
    assert containing == {4:6, 5:150, 6:240, 7:105}

    def all_five(v):
        return sum((-1)**j * comb(v, j) * comb(comb(v-j, 2), 5)
                   for j in range(v+1) if comb(v-j, 2) >= 5)
    triangle_free = {v: all_five(v) - containing.get(v, 0)
                     for v in range(4, 11) if all_five(v) - containing.get(v, 0)}
    assert triangle_free == {5:72, 6:1341, 7:4305, 8:5880, 9:3780, 10:945}

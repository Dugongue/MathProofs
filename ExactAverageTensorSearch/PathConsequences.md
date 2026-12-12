# A cumulative bound for walks through singular tensor slices

**Research draft.** We sharpen the search bound of [Deterministic square-root search](../TensorSearchAndDeterminants/SingularSlices.md) by controlling the sum of kernel dimensions along a walk. The key point is that one large kernel supplies many possible continuations. If all of them encounter another large kernel, one can exhibit many large-nullity submatrices on disjoint sets of entries.

**Theorem.** Over $k=\mathbb F_q$, for trilinear forms on three copies of $k^n$, the deterministic source test and search of the cited paper can be implemented with a modified cutoff in
$$
             q^{n/2+O(\sqrt n)}\operatorname{poly}(n,\log q)
$$
bit operations on every input. On a uniform source the test accepts with probability at least $1-q^{-n/2+O(\sqrt n)}$. For every accepted source and every target the search recovers the set of all attainable determinant triples of isomorphisms, with one witness per triple. The constants are absolute.

We use the invertible-slice result of [Almost every invertible slice](../TensorSearchAndDeterminants/AverageRecovery.md), and the construction and fixed-path estimates of [the singular-slice paper, §§3–6](../TensorSearchAndDeterminants/SingularSlices.md). We give the new probability estimate in detail.

## 1. The modified search

Fix a projective starting line in the first mode of a uniform tensor. A walk visits the three modes in cyclic order. Each edge requires the tensor contracted against its endpoints to vanish identically in the third mode. Write
$$
    e=2+\lceil\log_q n\rceil,\qquad m=4e,\qquad L=3(m-1).
$$
A completed walk uses $L$ edges. If the starting slice is singular, the walk can always be continued, allowing dependence. At each subsequent vertex the incoming edge witnesses singularity, so the square matrix slice also has nonzero kernel on its outgoing side.

Use the same walks and records as before, with the following change. Charge each expansion its outgoing kernel dimension, including the expansion at the starting line. Suppress an expansion if it would take the total on that branch above
$$
                         B=4\lceil\sqrt n\rceil .
$$
Discard any child dependent on the previous vertices in its mode. Both tests commute with pointed isomorphisms.

At each depth there are at most $q^B$ visited nodes. Indeed give the root mass one and split the mass of each expanded node equally among all children, allowing discarded children to absorb their shares. An expansion charged $a$ has at most $q^a$ children. Every visited node therefore has mass at least $q^{-B}$. This also bounds the cost of visiting discarded children. Trying all scalings and extension-field combinations on each completed walk costs an additional $q^{O(L+em)}$ factor times polynomial work. This gives $q^{O(\sqrt n)}$ per starting line, uniformly on arbitrary inputs.

## 2. A tree of obstructions

Put
$$
                h=\lceil\sqrt n/L\rceil,\qquad R=4L^2 .
$$
Call an expanded vertex large if its outgoing nullity is at least $h$. In the probability argument consider the unrestricted walks before pruning. We may exclude tensors with any slice of nullity above $2\lceil\sqrt n\rceil$, at cost at most $12q^{-3n}$ by the kernel-subspace union bound. We assume $n$ sufficiently large throughout.

Suppose there is no completed independent walk within budget, starting from the specified singular line. Begin any walk. If a dependence occurs before the first large expansion, retain the prefix through this dependence. Otherwise a large expansion must be reached since $L(h-1)<\sqrt n$. Stop at the first such vertex $v$.

Take $R$ branches out of $v$, constructing one at a time. Choose each first child outside the span of *all* vertices already marked in its mode, including those on earlier branches. This is possible since the entire construction marks at most
$$
                      H=1+L+RL=O(L^3)
$$
vertices, and $h>H$ for sufficiently large $n$. On each branch continue arbitrarily and stop at the first subsequent large vertex that would have to be expanded, or upon any dependence on the marked vertices of the same mode. In the latter case stop the entire construction immediately. Reaching the terminal depth independently without another large expansion is impossible. Such a walk costs at most
$$
                  2\lceil\sqrt n\rceil+(L-1)(h-1)< B.
$$
This argument includes the case where $v$ would be the last expansion.

There are thus two possible certificates of failure. One ends in a first dependence, **never** on a first child chosen at the branching vertex. The other is an independent tree with $R$ distinct large leaves. These trees are used only for the probability bound. The search never needs to choose an ordered independent family of branches.

## 3. Counting certificates

Consider any fixed rooted ordered tree prefix with $j$ edges whose vertices are independent within each mode. Extend its marked vectors to bases. The edge conditions set $j$ coordinate lines of tensor entries to zero. These lines are distinct and intersect pairwise in at most one entry. The joint probability is at most $q^{-nj+\binom j2}$. With the root fixed there are at most $q^{nj}$ choices of the remaining vertices. The number of tree shapes and construction orders on at most $H$ vertices is at most $q^{O(H^2)}$, even allowing arbitrary adjacency and an ordering.

For the first certificate, there are at most $q^H$ choices for the dependent line. The parent of this final line has only one previous incident edge, coming from the preceding mode. In particular it is not the vertex at which multiple independent children were selected. In the slice at this parent, the incident edge removes one row or column on the side opposite the new choice. Each other edge removes at most one entry. Thus contraction against the prescribed dependent line still costs at least $n-1-j$ independent equations, by considering untouched rows or columns. The total bound for these certificates is $q^{-n+O(H^2)}$.

For the second certificate, in each large leaf slice select an $(n-H)$-square submatrix using only unmarked indices in the other two modes. No edge condition touches those entries. These submatrices are mutually disjoint, even for leaves in different modes, since every chosen entry has exactly one marked index. Conditional on the prescribed tree edges they are therefore independent uniform square matrices. We impose no conditions on the order in which a search might find these vertices.

The rank of each submatrix is at most $n-h$ on the event in question. Its nullity is at least $h-H$. A uniform square matrix has probability at most $4q^{-a^2}$ of nullity at least $a$, by summing over all $a$-dimensional kernel subspaces. Thus the tree count for these certificates is at most
$$
         q^{O(H^2)}4^R q^{-R(h-H)^2}
                   \le q^{-3n+O(H^2)}
$$
for sufficiently large $n$, since $H/h=o(1)$ and $Rh^2\ge4n$.

It follows that singularity together with the absence of an affordable independent walk has probability at most $q^{-n+O(\log^6(n+1))}$ for the fixed starting line.

## 4. Recovery

For any fixed completed independent walk, conditional just on its edges, the probability of failure of the extension-field combination or of the spanning argument is at most $q^{-n+O(m^2)}$ by §§5–6 of the singular-slice paper. Summing over walks by the coordinate-line estimate costs at most $q^{O(L^2)}$. This bounds the probability of **any** such failing walk, so the nullity cutoff requires no extra conditioning. A noninjective first-mode pencil costs at most $q^{n-n^2}$. Since $\log^6(n+1)=O(\sqrt n)$, the resulting fixed-line bound, including invertible slices, is $q^{-n+O(\sqrt n)}$.

Use coordinate subspaces of dimensions $\lceil n/2\rceil$ and $n+1-\lceil n/2\rceil$ in the two first modes. Test that every enumerated source line has a nonempty list. The theorem's failure probability follows by a union bound. Every transporter carries at least one enumerated line to an enumerated line by the dimension formula. Since all surviving choices are transported, matching the records with the determinant labels of §2 of the singular-slice paper recovers the claimed witnesses within the stated bound. Bounded dimensions may use exhaustive search. $\square$

# Exact matching by correcting signs only after exchanges

A Pfaffian can lose all evidence of a feasible cost through cancellation. We give a sufficient test that ignores the signs of matchings admitting a local improvement. Improvements must preserve the observed cost. They can be different in different parts of the graph, and there is no bound on how many can be applied along one sequence.

The input is a finite loopless graph with ordered vertices, integer edge costs $c_e\ge0$ and integer secondary weights $w_e\ge0$. Parallel edges are allowed. A perfect matching has totals $c(M),w(M)$ by addition. Fix upper bounds $C,W$ on these totals over all matchings, for instance sums of the edge entries. Arithmetic bounds below are polynomial in the graph size and these numerical bounds. A red-edge count uses costs zero and one.

## A sufficient certificate

Specify any family of partial matchings $P$. For each give a replacement on exactly the same vertices of the same cost and strictly smaller secondary weight. A perfect matching containing any $P$ can be improved by substitution. In particular a minimum-weight matching at any fixed attainable cost avoids all the listed patterns.

For a perfect matching let $x$ be its bit vector over $\mathbb F_2$. The sign in the Pfaffian expansion in vertex order is $(-1)^{Q(x)}$, where $Q$ sums $x_e x_f$ over pairs with alternating endpoints. This follows by writing the edges as ordered pairs with smaller endpoint first. The permutation of the endpoints has one inversion modulo two per alternating pair, since a nested pair contributes two and separated pairs none.

Let $L$ be any affine subspace containing the perfect matching vectors avoiding the listed patterns. On this space suppose the sign exponent agrees on all such matchings with a quadratic polynomial $q$, whose polar bilinear form on the translation space of $L$ has rank $r$. One can always take the ambient space and $q=Q$.

**Theorem.** All attainable costs and a matching at any requested attainable cost can be obtained deterministically in $2^r\operatorname{poly}(|V|+|E|,C+1,W+1)$ bit operations, in addition to preparing the certificate. It suffices that the sign condition hold on the minimum-weight matchings at each attainable cost. The algorithm does not require the minimum weights as input.

Here are directly checkable certificates. Take $L$ given by the vertex degree equations modulo two, with optional additional justified linear identities. In $Q$ freely change coefficients on $x_e x_f$ for incompatible edges or for listed two-edge patterns. More generally add any quadratic obtained by linear combinations of known vanishing products or by multiplying affine identities by affine forms and reducing $x_e^2=x_e$. On a parametrization of $L$, vanishing of the polar form of the result is a system of linear equations in these choices. Thus rank zero by this method is detectable by linear algebra. Higher ranks may simply be supplied and checked. Larger exchanges can also be used whenever the claimed sign agreement follows on their avoidance set.

## Proof

Write $L=x_0+D$. If the degree equations have no solution there is no perfect matching. For the argument assume $L$ nonempty. Subtract the constant $q(x_0)$ to obtain a quadratic $f$ on $D$ vanishing at zero. On the radical $R$ of its polar form, $f$ is linear and $f(v+u)=f(v)+f(u)$ for $u\in R$. Extend that linear part to a linear functional $\ell$ on $D$. The function $f-\ell$ descends to $D/R$, of dimension $r$.

Every sign function on this quotient has an expansion in its $2^r$ characters. Indeed the coefficient of a character is the average of the function times that character, by orthogonality. All coefficients can be found with $O(r2^r+1)$ additions by taking successive sums and differences along the coordinate bits, then dividing by $2^r$. Restoring the affine part and extending linear functionals to the edge space gives

$$
(-1)^{q(x)}=\sum_{j=1}^{2^r}a_j(-1)^{\ell_j(x)}
\quad (x\in L)
$$

with rational $a_j$ of denominator dividing $2^r$ and linear edge forms $\ell_j$. Off $L$ the right side need not give the correct sign.

For term $j$ use a skew matrix whose entry above the diagonal at $uv$ is the sum over edges there of

$$
(-1)^{\ell_j(\mathbf e_e)}z^{c_e}y^{w_e},
$$

where $\mathbf e_e$ is the coordinate vector. Sum its Pfaffian over $j$ with coefficients $a_j$. Each monomial of the result comes from an actual perfect matching of the indicated totals. For each attainable cost $k$, the coefficient at its least attainable weight is exactly the positive number of minimizing matchings. Indeed each such matching has sign exponent $q(x)$ and the expansion cancels that sign. All higher coefficients can be ignored. This proves exact support recovery in the cost variable.

For a witness fix the first nonzero weight at that cost. Delete one edge at a time whenever the selected coefficient stays nonzero, using the original twists and the original two exponents. Testing a deletion simply omits its terms. All surviving matchings at these two exponents still have corrected coefficient one. At the end every remaining edge is required and a matching still exists, so the remaining edges give the witness. This avoids assuming that all original exchanges remain available after deletion.

To see the bit bound, interpolate on the integer grid from $1$ to $C+1$ and from $1$ to $W+1$. The degrees are bounded by $C,W$. Use bounds at least as large as individual edge exponents, discarding any edge exceeding a valid total bound. Entries there have polynomial bit length. A Pfaffian of a submatrix is a signed sum of at most $|V|!$ products, hence also has polynomial bit length. For a nonzero pivot move its two indices first, tracking permutation sign, and clear their other entries by simultaneous row and column additions. These additions preserve the Pfaffian by alternation. The resulting Pfaffian is the pivot times that of the remainder. After several pivots each remaining entry is a ratio of the Pfaffian on the pivot indices together with the two given indices to that on just the pivot indices, in the chosen order, by applying the same elimination to these submatrices. Thus reduced fractions stay polynomial in bit length. An all-zero nonempty remainder gives zero. The empty Pfaffian is one. Interpolation has polynomial bit cost by the Lagrange formula on the indicated grids. This proves the theorem.

## Arbitrarily large crossing regions

Suppose a plane drawing consists of noncrossing exterior arcs and disjoint discs. A disc contains an arbitrary collection of chords between distinct boundary terminals. Every crossing is between chords of the same disc. Edges can have finite lists of alternative costs, interpreted as parallel edges. For each pair of crossing chords on four endpoints require that every sum of their two costs can be obtained by at least one of the other two pairings on those endpoints. Missing chords give empty lists. This is a finite test of sumsets. There is no upper bound on the number of terminals per disc.

List the crossing pairs as exchanges. In a disc with $m$ terminals in cyclic order give a chord of index difference $a$ secondary weight $a(m-a)$, unchanged when the other direction is used. Give exterior edges weight zero. For cyclically successive gaps $a,b,c,d>0$ between four endpoints, the crossing pairing exceeds the two uncrossed pairings by $2ac$ and $2bd$ in some order, by expansion. Thus the indicated exchanges strictly decrease the total even if they create crossings elsewhere. A minimum at every fixed cost is crossing-free.

We give the sign justification so that the choice of vertex order imposes no restriction. For a drawing with generic piecewise linear arcs, the parity of pair crossings in a perfect matching differs from $Q$ by an affine function of its edge vector. One way to obtain the coefficients is to start with all vertices in convex order and edges drawn as chords. Move the vertices to the desired positions by a plane homeomorphism. Such a map exists by moving one vertex at a time along a simple polygonal path avoiding the other vertices, using small disc moves along the path and temporary positions if necessary. This preserves crossing parities. Now change the arc for one edge $uv$ at a time. The old arc followed by the reverse of the new one is a closed walk. The change in crossing parity with any disjoint edge $ab$ is the sum modulo two of the winding parities of this walk about $a,b$, since an arc changes sides modulo two each time it crosses the walk. This last fact follows by splitting a generic closed walk at self-intersections into simple closed curves and applying the inside-outside rule to each. Summing over the other edges of any matching using $uv$ gives the sum of the winding parities at **all vertices except $u,v$**, independent of the matching. Matchings omitting $uv$ are unaffected. This gives the required linear correction.

For a polynomial way of finding the correction without building that homeomorphism, compare two drawings by forming the vector of parity differences on all disjoint pairs. For each edge change above its contribution on pairs involving that edge is $h_e(a)+h_e(b)$ for a function on vertices other than its endpoints. Solve the resulting linear system over $\mathbb F_2$ for the $h_e$ using the two parity lists. Existence follows from the argument above. Any solution gives the same needed correction on matchings by summing over endpoints. Parallel copies may be drawn very close together since only disjoint pairs matter. This is related to [Norine, *Pfaffian graphs, T-joins and crossing*](https://www.math.mcgill.ca/~snorin/papers/pfjoins.pdf).

On avoiding matchings crossing parity vanishes. Thus an affine $q$ suffices and the theorem uses a single twist. The secondary bound is polynomial in the number of vertices and edges. In particular all exact red counts and witnesses are available in deterministic polynomial time for this class, even for nonbipartite graphs.

## One application with cost choices

In a disc take a complete bipartite graph, the left terminals consecutive in forward order and the right terminals consecutive in reverse order. Let the allowed costs for $ij$ be all integers from $a_{ij}$ through $b_{ij}$, nonnegative. Suppose for $i<i'$ and $j<j'$,

$$
a_{ij}+a_{i'j'}\le a_{ij'}+a_{i'j},
\qquad
b_{ij}+b_{i'j'}\ge b_{ij'}+b_{i'j}.
$$

The crossing sum interval is then contained in the other bipartite pairing's interval. These are Monge and reverse Monge conditions on separate tables. They permit different lengths and strict containment. The disc can have arbitrary exterior attachments as above. Exact matching at binary-encoded costs with large totals is only covered with the stated numerical dependence.

## Using only some exchanges

There is no need to uncross every pair. If all remaining possible crossings involve a specified set of $p$ edges, the remaining quadratic is a sum of at most $p$ terms $x_e\ell_e(x)$ by assigning each remaining pair to one of these edges. Its polar rank is at most $2p$. Alternatively partition the matchings by the $p$ bits. On each part the remaining sign is affine. Fix the selected edges by removing their endpoints, forbid the other specified edges, and include their fixed exponent and sign contributions. At the globally least weight for any attainable cost all surviving contributions in all parts are still corrected. This gives a $2^p$ bound on the number of Pfaffians before interpolation. The proof uses only a certificate at the observed cost and weight, which is why exchanges across different parts are harmless.

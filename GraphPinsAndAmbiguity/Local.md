# Recovering a Johnson product from adjacency rows

A permutation group on a set of size $n$ is primitive if it is transitive and preserves no equivalence relation other than equality and the universal relation. All graphs here are finite and simple. Logarithms have base two. Ambiguity counts accepting paths of a polynomial-time verifier on a single input.

**Theorem.** There is a deterministic polynomial-time procedure which, on a source graph $X$ with $n\ge 2$ vertices, either

* computes generators for its full automorphism group and permits deterministic polynomial-time isomorphism testing against arbitrary targets, or
* returns no certificate. In this case, if $\operatorname{Aut}(X)$ is primitive, then $|\operatorname{Aut}(X)|\le n^{O(\log n)}$.

No group generators or product decomposition are required in the input. Consequently a single polynomial-time verifier for unrestricted GI has at most $n^{O(\log n)}$ accepting paths whenever the source action is primitive. It can use the [general pinning verifier](../IsomorphismAndArithmeticTests/Graphs.md) on the second branch, retaining its unrestricted ambiguity bound as well. The improvement on the primitive promise concerns ambiguity, with no claim of deterministic polynomial time throughout that promise.

The structural step is explicit. Put $\Omega=\binom{[a]}t$ and $B=|\Omega|$. Suppose in hidden coordinates that
$$
 V(X)=\Omega^j,\qquad
 A_a^j\ \le\ \operatorname{Aut}(X)\ \le\ S_a\wr S_j,
 \qquad a\ge128(t^2+jt),\qquad t,j\ge1,
$$
and the action induced on the $j$ coordinate positions is transitive. Form a graph $Q$ by joining all distinct vertex pairs minimizing Hamming distance between their full adjacency rows, with the diagonal included. Then $Q$ is the Cartesian power $J(a,t)^{\square j}$ in these very coordinates. The edges of $J(a,t)$ replace exactly one element of a $t$-set.

The proof compares displacements in arbitrary sets of coordinates. A top Johnson eigenspace has the wrong sign for a direct spectral comparison. We control its contribution using the binary values of a row.

## 1. One-coordinate operators

Use the uniform probability measure on $\Omega$. For $1\le d\le t$ let $A_d$ average over sets at Johnson distance $d$ from its argument. Here the subscript denotes distance, distinct from alternating group notation above. Let $U_l$ be spanned by the indicators $e_L(Z)=1_{L\subseteq Z}$ for $|L|=l$. These spaces are nested by summing over one-element extensions. Set $U_{-1}=0$ and $W_l=U_l\ominus U_{l-1}$, for $0\le l\le t$.

For falling factorials $(r)_b$ the scalar of $A_d$ on $W_l$ is
$$
 \lambda_l(d)=\sum_{s=0}^{l}(-1)^s\binom ls
 \frac{(t-d)_{l-s}}{(t)_{l-s}}\frac{(d)_s}{(a-t)_s}.
$$
Indeed if $|L\cap Z|=b$, the probability that a random distance-$d$ neighbor of $Z$ contains $L$ is the product of the two ratios with $s=l-b$. Expand this function of $L\cap Z$ by inclusion-exclusion in $e_{L'}$, $L'\subseteq L$. The displayed sum is the coefficient of $e_L$. Thus $A_d$ preserves $U_l$ and is scalar modulo $U_{l-1}$. Symmetry gives the assertion on $W_l$. This is a normalization of the classical Johnson spectrum, compare [Brouwer, Cioabă, Ihringer and McGinnis](https://arxiv.org/abs/1709.09011).

Write $b=a-t$. In particular $\lambda_0(d)=1$ and $\lambda_t(d)=(-1)^d/\binom bd$, of magnitude at most $1/b$. For $1\le l<t$,
$$
 \lambda_l(1)=1-\frac lt-\frac{l(t-l+1)}{tb}
 \ \in\ \left[\frac1{2t},1-\frac1t\right].
$$
For $d\ge2$ in the same range of $l$ we claim
$$
 |\lambda_l(d)|\le \lambda_l(1)-\frac1{2t}.
$$
The term $s=0$ is at most $(t-l)(t-l-1)/(t(t-1))$, which lies below $1-l/t$ by at least $1/t$. Put $z=ld/t$. The absolute sum of the remaining terms is bounded by
$$
 e^{-z}\sum_{s\ge1}\frac{(e ld/b)^s}{s!}
 \le \frac{e t}{b}\,z e^{-z/2}\le\frac{3t}{b}.
$$
Here $(t-d)_{l-s}/(t)_{l-s}\le e^{-(l-s)d/t}$, $(d)_s/(b)_s\le(d/b)^s$, and $e t/b\le1/2$. The correction in $\lambda_l(1)$ is at most $t/b$. Since $b\ge 127 t^2$, this proves the claim.

## 2. A displacement inequality for binary radial functions

Fix $1\le m\le j$ and a base point $o\in\Omega^m$. A radial function depends only on the $m$ intersection sizes with $o$. For $1\le d_i\le t$ put
$$
 D=\frac1m\sum_{i=1}^m A_1^{(i)}-\bigotimes_{i=1}^m A_{d_i},
$$
where a superscript means acting in just that coordinate. Suppose $m\ge2$ or $d_1\ge2$. For every radial binary function $f$,
$$
 \langle f,Df\rangle\ge0
$$
with equality exactly when $f$ is constant outside $\{o\}$.

First consider a spectral subspace $\bigotimes_i W_{l_i}$. The all-zero index gives scalar zero. The all-$t$ index gives a scalar at least $-2/b$. Every other index gives a scalar at least $1/(4mt)$, as follows.

* If some but not all $l_i=t$, the average is at least $1/(2mt)-1/b$ and the absolute product is at most $1/b$.
* In the absence of top indices the single-coordinate case follows from Section 1. Otherwise let $m\ge2$ and $y=m^{-1}\sum_i\lambda_{l_i}(1)$. The product in absolute value is at most $y^m$ by Section 1 and arithmetic-geometric mean. Since some index is positive, $1/(2t)\le y\le1-1/(mt)$. The concave function $y-y^m$ is at least $1/(4mt)$ at both endpoints. At the upper endpoint use $1-y^{m-1}\ge1-y$ and $y\ge1/2$.

Let $P$ project onto $W_t^{\otimes m}$. In one coordinate the radial space has dimension $t+1$ and its intersection with $U_{t-1}$ has dimension at least $t$, by the independent functions $\binom{|Z\cap o_i|}{r}$ for $r<t$. The top projection preserves radial functions because it commutes with the stabilizer of $o_i$. Its diagonal entry at $o_i$ is constant over the whole domain by transitivity, hence equals its normalized rank, at least
$$
 1-\binom a{t-1}/B=1-\frac{t}{b+1}.
$$
Thus the radial part of the top space is one-dimensional. On the product the radial space is the tensor product of these one-coordinate radial function spaces. Its image under $P$ is spanned by a unit vector $w$ with
$$
 |\langle w,B^{m/2}1_{\{o\}}\rangle|^2
 \ \ge\ (1-t/(b+1))^m\ \ge\ 1-mt/(b+1).
$$

Complement $f$ if needed so its support has measure at most $1/2$. This preserves the form since $D1=0$. Suppose its support contains a point other than $o$. A noncentral shell in one coordinate at distance $r\ge1$ has size $\binom tr\binom br\ge tb$. For $r\ge2$ use $\binom br\ge\binom b2$, since $b>2t+1$. Radiality therefore gives $\|f\|^2\ge tb/B^m$. Splitting off the point $o$ gives
$$
 \|Pf\|=|\langle w,f\rangle|
 \le B^{-m/2}+\sqrt{mt/(b+1)}\,\|f\|
 < \tfrac13\|f\|.
$$
The squared norm of the constant component is at most $\|f\|^2/2$. The remaining spaces thus carry more than $\|f\|^2/3$, giving
$$
 \langle f,Df\rangle
 \ \ge\ \left(\frac{1}{12mt}-\frac{2}{b}\right)\|f\|^2>0.
$$
Conversely a function constant outside $o$ is a linear combination of $1$ and $1_{\{o\}}$. Both operators defining $D$ have zero diagonal and preserve constants, proving equality.

## 3. Identification by rows

The two-point orbits of $A_a$ and $S_a$ on $\Omega$ coincide because the two subsets cut $[a]$ into at most four cells, one permitting a parity change. Hence $S_a^j\le\operatorname{Aut}(X)$ and the adjacency of $x,z$ is a binary function $F((|x_i\cap z_i|)_i)$. This includes the diagonal.

Take two rows whose indices differ on exactly the set $S$ of $m$ coordinates, with positive distances $d_i$ there. Their normalized row distance depends only on $S$ and $(d_i)$. Equivalently, average over a uniform row $x$ and a row $y$ obtained by independent uniform distance-$d_i$ moves on $S$, fixing all other coordinates. For a fixed column $z$ and fixed outside row coordinates the adjacency function of $x_S$ is radial with center $z_S$. The expected squared difference of the two entries is
$$
 2\left(\|f\|^2-\left\langle f,\left(\bigotimes_{i\in S} A_{d_i}\right) f\right\rangle\right).
$$
Averaging over columns and outside coordinates gives the normalized row distance. By coordinate transitivity, the row distances for a single step in one coordinate are the same in every coordinate. Section 2 proves that the distance for the proposed move is at least that common value.

For a move other than a single step in one coordinate, equality forces $F$, for each fixed list of the other intersection sizes, to depend on $S$ only through the joint test $x_S=z_S$. All intersection sizes from $0$ to $t$ are possible. Every permutation of $\Omega^S$ applied uniformly to the $S$-coordinates would then preserve $X$. But the supposed upper group preserves Cartesian Johnson adjacency. On $\Omega^S$ this adjacency has both edges and distinct nonedges since $mt\ge2$. Sending an edge to such a nonedge contradicts the upper group. Thus the minimizing pairs are exactly the asserted edges.

## 4. Polynomial reconstruction without supplied parameters

Try all integer triples satisfying the displayed size and threshold conditions. This takes polynomial time since $a,t,j\le n$ and the binomial coefficients and powers have polynomial bit length. Choose any deterministic base vertex in $Q$. The following rules reconstruct an isomorphism with the specified Cartesian power whenever one exists. Reject a proposed triple on inconsistent sizes, failed operations or failure of the final bijection and adjacency checks. Cap all lists of vertices at $n$ and all candidate lists at polynomial sizes given by the constructions below.

* The induced neighborhood at any vertex has one component per coordinate. Within one coordinate its vertices correspond to a removed and an added element, adjacent when they agree on one of these choices. This is connected, including for $t=1$. For each component at the base, take all directed steps into that component and continue a step $u\to v$ by every step $v\to w$ with $w$ in the component of the neighborhood of $v$ containing $u$. There are at most $n^2$ directed edges to process for each initial component. This keeps precisely the chosen coordinate direction and recovers the entire one-coordinate fiber through the base, by connectivity of the Johnson graph.
* A vertex has a unique nearest point in each of these base fibers, obtained by keeping its value in that coordinate. Indeed distances in the Cartesian graph are sums of the Johnson distances. Hence the projections recover a full tuple. Every isomorphism between the proposed powers sends base fibers to the corresponding fibers through the image base and respects these projections.
* On a fiber $J(a,r)$ with $2\le r\le t$, the maximal cliques are the stars consisting of all sets containing a fixed $(r-1)$-set, and the tops consisting of all sets inside a fixed $(r+1)$-set. To see this, for adjacent $U,V$ every common neighbor contains $U\cap V$ or lies inside $U\cup V$. A vertex of the first kind outside the union and one of the second kind missing an element of the intersection are nonadjacent. Thus each clique through the edge extends inside one of the two stated families. Both are maximal since each contains a vertex exclusive to its kind. The sizes $a-r+1$ and $r+1$ distinguish them.
* Every star is the intersection of the closed neighborhoods of a triangle in it, since such a triangle is in no top. Listing all triangles and retaining intersections which are cliques of the star size therefore finds all stars. Identify equal lists. Two distinct stars intersect precisely when the corresponding $(r-1)$-sets are adjacent in $J(a,r-1)$. Descend to $r=1$, label the singleton vertices arbitrarily, and reconstruct the higher subsets by taking unions of their incident star labels. Each descended graph has at most $B$ vertices, and every fiber isomorphism comes from a permutation of the singleton labels.

This also proves that the automorphism group of the proposed Cartesian power is exactly $S_a\wr S_j$. Test a generating set of its base subgroup $S_a^j$ directly on $X$ in the recovered coordinates. If it passes, the only remaining automorphisms to test modulo this subgroup are the $j!\le a^j\le n$ coordinate permutations. Together with the base generators, the successful ones generate the full automorphism group. To compare with $Y$, build its minimizing graph with the same rule and recover the same proposed power. Failure to do so rules out an isomorphism. Otherwise every possible isomorphism of the minimizing graphs differs from a coordinate permutation by a source base permutation. Testing the coordinate permutations on $X,Y$ decides isomorphism. These positive tests and negative conclusions after successful source recognition are valid on arbitrary inputs.

## 5. Size bound on the remaining primitive actions

Apply [Maróti, On the orders of primitive groups, Theorem 1.1](https://doi.org/10.1016/S0021-8693(02)00646-4). Apart from the four bounded Mathieu cases and groups of order at most $n^{1+\lfloor\log n\rfloor}$, we are in the displayed product action with $1\le t\le a/2$, possibly without the threshold on $a$. Primitivity implies transitivity on coordinate positions since equality on a proper nonempty invariant set of positions would be a block relation. If the threshold holds, Sections 3 and 4 succeed, including when $j=t=1$.

Otherwise let $L=\log n$. Then $L\ge jt\log(a/t)\ge jt$ because $\binom at\ge(a/t)^t$. If $a\le t^{3/2}$ then $ja\log a=O(jt^2)=O(L^2)$. If $a>t^{3/2}$ then $\log a<3\log(a/t)$ and
$$
 ja\log a=O(j(t^2+jt)\log(a/t))=O(L^2).
$$
In either case $\log((a!)^j j!)=O(L^2)$. This finishes the order bound.

For the verifier either decide deterministically after successful recognition, or else guess a single isomorphism using fixed-length encodings. One may instead use the general pinning verifier in the latter case since its count on a positive pair is an index in $\operatorname{Aut}(X)$, hence at most its order. Graphs with fewer than two vertices are immediate.

## 6. Columns on smaller subsets

Section 2 applies also to a rectangular array with rows in $\Omega^m$ and a column described by sets $C_i\subseteq [a]$ of sizes $q_i\le t$. For that column suppose its binary entry depends on the row $Z$ only via $(|Z_i\cap C_i|)_i$. For a move other than a one-coordinate single step, the same quadratic form is nonnegative. When every $q_i=t$ equality means that the entry is constant off the matching tuple. If some $q_i<t$, equality requires constancy everywhere.

Indeed when $q_i<t$ any function of $|Z_i\cap C_i|$ is in $U_{q_i}$ by the basis $\binom{|Z_i\cap C_i|}{s}$ for $0\le s\le q_i$. This eliminates the entire all-top spectral component, so strict positivity on the nonconstant part follows already from the first half of Section 2. The assertion applies separately to indicators of finitely many entry colors. Half the sum of their squared differences is the disagreement indicator.

## 7. An explicit threshold for primitive fusions

The row argument also gives a quantitative version of [Eberhard and Muzychuk, Theorem 1.1](https://doi.org/10.5802/alco.271), [Theorem 1 of the preprint](https://arxiv.org/abs/2205.11403). Their proof chooses the ground-set threshold by eventual separation of finitely many polynomials. We give a sufficient threshold directly. For a single Johnson factor the sharper linear-scale threshold of [Uchida](https://doi.org/10.2206/kyushumfs.46.85) already suffices for the fusion classification.

Let $c$ be a symmetric coloring of ordered pairs on $\Omega^j$ with the diagonal a single separate color. Assume $c(x,y)$ is a function of the vector of Johnson distances. For each pair of colors $\alpha,\beta$ assume that
$$
 |\{z:c(x,z)=\alpha,\ c(z,y)=\beta\}|
$$
depends only on $c(x,y)$. Assume also that every off-diagonal color graph is connected. These are precisely the conditions here for a primitive association scheme that is a fusion of the product of Johnson schemes.

**Theorem.** If $a\ge128(t^2+jt)$ then one of the following holds.

1. The color determines the multiset of Johnson distances.
2. After partitioning positions into blocks of a common size $e$ dividing $j$, the color depends only on the set of blocks where the tuples differ, and determines the number of such blocks.

In particular, these are the Cameron and Hamming alternatives of the fusion theorem, without an assumption about the permutation group of the coloring.

**Proof.** Apply the row construction of Section 3 to $c$, summing the binary inequalities for color indicators as in Section 6. The distance between two color rows depends only on the color of the pair, by the intersection counts above. Hence the graph $Q$ of minimizing pairs is a nonempty union of off-diagonal colors and is connected. Let $h_i$ be the distance for a single step in coordinate $i$. For a move with support $S$, the distance is at least the average of the $h_i$ for $i\in S$. Thus any coordinate with $h_i>\min_k h_k$ would be unchanged along all $Q$ edges, contradicting connectivity. All $h_i$ are equal.

Call a nonempty set of positions $S$ admissible if, for fixed outside distances, the color is constant on all nonzero distance vectors on $S$. By Section 2, for a move other than a single step in one coordinate, its pair belongs to $Q$ exactly when its support is admissible. Indeed equality requires every column indicator to be constant off the matching tuple, and all distances are realizable. Conversely the same constancy makes every inequality an equality.

Every nonempty subset of an admissible set is admissible. Intersecting admissible sets $S,T$ have admissible union. To see this, fix an index in their intersection. Starting from a nonzero vector on the union, choose one of $S,T$ on which it is nonzero and replace the subvector there by a single unit at the chosen index. Replace the subvector in the other set in the same way. Neither operation changes the color, and the result is independent of the starting vector.

Consequently $Q$ is a Cartesian product of complete graphs on $\Omega^S$ for the disjoint maximal admissible sets, and Johnson graphs for the uncovered positions. The common-neighbor count for a $Q$ edge is determined by its color. For a product edge the count comes entirely from its changed factor. It is $B^{|S|}-2$ for a complete factor and $a-2$ for a Johnson factor, by the star and top description in Section 4. These counts must all agree. Otherwise the edges with one count form a nonempty union of off-diagonal colors and cannot connect vertices differing in any factor with a different count. When $t=1$ every singleton is admissible. When $t>1$ we have $B>a$. Thus either only Johnson factors occur or all factors are complete with common block size $e$.

Every power of the adjacency matrix of $Q$ has entries determined by the color of the pair, by induction using the intersection counts. So does graph distance. For the complete product this is the number of unequal blocks. Admissibility on each block gives the claimed dependence on the set of unequal blocks.

The implication from total distance to the multiset of distances is also given by [Kivva, Proposition 6.2 and Corollary 6.3](https://arxiv.org/pdf/2612.45366#page=44). Here is a counting argument. In the Johnson product write $r_i$ for the individual distances of $(x,y)$ and $L=\sum_i r_i$ for the graph distance. Induct on $L$, with $L=0$ immediate. For $L>0$ the color of $(x,y)$ determines the list with multiplicity of colors of $(z,y)$ for neighbors $z$ of $x$ at distance $L-1$ from $y$. Each such move decreases exactly one $r_i$ by one, and coordinate $i$ allows precisely $r_i^2$ moves by choosing a removed and an inserted element. The list therefore has length $A=\sum_i r_i^2$. Take any item. Its distance multiset is known by induction. If its sum of squares is $A'$, the original changed entry was $r=(A-A'+1)/2$. Restoring one occurrence of $r-1$ to $r$ recovers the desired multiset. This proves the theorem.

For either alternative, the base symmetric groups on the recovered Johnson symbols or whole blocks preserve $c$. The reconstruction of Section 4 therefore gives polynomial-time isomorphism testing and full automorphism generators for these colored structures as well. In the complete case apply that section with ground size $B^e$, subset size $1$ and power $j/e$, which still satisfy the required threshold.

## Context

[Cameron product actions](https://doi.org/10.1016/S0021-8693(02)00646-4) and [Johnson schemes in isomorphism algorithms](https://arxiv.org/abs/1512.03547) are classical. [Eberhard](https://arxiv.org/abs/2203.03687) distinguishes primitive coherent configurations from configurations with primitive automorphism groups, a distinction essential for the group-order argument here. [Eberhard and Muzychuk](https://arxiv.org/abs/2205.11403) classify primitive fusions of fixed tensor powers of Johnson schemes for sufficiently large ground sets in terms of the subset size and power. Sections 1–5 use the adjacency rows of a single graph. Section 7 gives an explicit sufficient inequality when the parameters grow together. The graph algorithm needs no supplied orbitals, fusion decomposition or generator list. No priority claim is intended.

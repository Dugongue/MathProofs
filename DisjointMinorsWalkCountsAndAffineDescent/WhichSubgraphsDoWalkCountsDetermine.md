# Which connected subgraph counts are linear in adjacency powers?

For a finite simple graph $G$, let $N_S(G)$ count unlabelled, noninduced copies of a fixed connected simple graph $S$. Let $W_j(G)$ be the sum of the entries of $A_G^j$, and $T_j(G)$ its trace. These count ordered walks and rooted closed walks of length $j$, respectively.

**Theorem.** Fix a finite cutoff $L\ge 1$ and a host order $n\ge\max(|V(S)|,L+1)$. Real matrices $\Theta_1,\ldots,\Theta_L$ independent of the host graph satisfy
\[
 N_S(G)=\sum_{j=1}^L \langle \Theta_j,A_G^j\rangle
\]
for all simple graphs $G$ on the given vertex set exactly in the following cases.

| Pattern | Minimum cutoff | Formula |
| --- | ---: | --- |
| Single edge $K_2$ | 1 | $W_1/2$ |
| Three-vertex path $P_3$ | 2 | $(W_2-W_1)/2$ |
| Four-vertex path $P_4$ | 3 | $(W_3-T_3-2W_2+W_1)/2$ |
| Triangle $C_3$ | 3 | $T_3/6$ |
| Four-cycle $C_4$ | 4 | $(T_4-2W_2+W_1)/8$ |

At a fixed host order, an additional constant term can represent the one-vertex count. The same five cases occur for a polynomial in the walk counts with coefficients uniform in the host order, even with arbitrarily high finite powers.

This answers the fixed-coefficient interpretation of Minkov's question and completes the classification suggested by Joshua Grochow's answer. The proof uses permutation averaging, followed by comparison of exact edge supports. [MathOverflow 324822](https://mathoverflow.net/questions/324822/representation-of-subgraph-counts-using-polynomial-of-adjacency-matrix)

## Reduction to edge supports

Average the putative identity over all permutations of the host vertices. Every averaged coefficient matrix is constant on the diagonal and constant off it. The averaged expression is therefore a linear combination of $W_j$ and $T_j$ for $1\le j\le L$. Here $T_1=0$ and $T_2=W_1$, so these trace terms can be absorbed into the other coefficients.

Take one variable $x_e$ for each possible host edge and reduce modulo $x_e^2=x_e$. Squarefree monomials form a basis for functions on the Boolean edge cube. Evaluating on the indicator of a set $U$ adds precisely the coefficients for supports contained in $U$, so subset inversion recovers every coefficient. The coefficient with edge support $E$ in $W_j$ or $T_j$ counts walks of the respective kind using exactly $E$. It vanishes when $|E|>j$, and at degree $j$ each counted walk uses each edge exactly once. For connected $S$ with at least two vertices, $N_S$ is homogeneous of degree $d=|E(S)|$. Its monomials are exactly the edge sets forming copies of $S$, since an edge set determines the vertices of its connected copy.

For every $j\ge3$, the monomial of a simple $j$-edge path occurs in $W_j$ and is absent from $T_j$. A closed walk on a tree traverses every used edge an even number of times. The monomial of $C_j$ occurs in $T_j$. If $j>d$ is the largest remaining power, the path first forces the coefficient of $W_j$ to vanish, and the cycle forces the coefficient of $T_j$ to vanish. At $j=2$ the same elimination uses the two-edge path and only $W_2$. Descending removes every index greater than $d$. When $d>L$, the required degree is impossible.

## Classification of the patterns

For $d\ge3$, compare the degree-$d$ path and cycle supports. If $S$ is neither $P_{d+1}$ nor $C_d$, those two coefficients force both $W_d$ and $T_d$ to vanish from the expression, contradicting the degree-$d$ term of $N_S$. Connectedness handles $d=1,2$, giving a single edge or $P_3$. The one-vertex pattern fails on the host with no edges.

Suppose $S=P_{d+1}$ with $d\ge4$. The degree-$d$ path coefficient forces $W_d$ to have nonzero coefficient. Take a path of $d-2$ edges and attach one leaf at an interior vertex. Its $d-1$ edges occur as the support of a length-$d$ walk by adding an out-and-back detour along the leaf edge. There are four odd-degree vertices, so no walk of length $d-1$ uses all these edges. The support cannot occur in $T_d$ either, because a closed walk on a tree using $d-1$ edges takes at least $2(d-1)>d$ steps. Smaller indices cannot contribute. This unwanted monomial rules out $P_{d+1}$.

Suppose $S=C_d$ with $d\ge5$. The degree-$d$ path forces $W_d$ to have zero coefficient, and the $d$-cycle forces $T_d$ to have nonzero coefficient. The degree-$(d-1)$ monomial of a path on $d$ vertices then forces the coefficient of $W_{d-1}$ to vanish, since this monomial is absent from $T_d$ and $T_{d-1}$ by the tree walk bound. Now take a $(d-2)$-cycle with a pendant edge. Its $d-1$ edges occur in $T_d$ by traversing the cycle once and the pendant edge twice. They cannot occur in $T_{d-1}$ since the pendant edge must be used an even number of times. Smaller indices have degree at most $d-2$. This unwanted monomial rules out $C_d$.

For the remaining five patterns, direct enumeration gives
\[
 W_1=2N_{K_2},\quad W_2=2N_{K_2}+2N_{P_3},\quad
 W_3=2N_{K_2}+4N_{P_3}+2N_{P_4}+6N_{C_3},\quad
 T_3=6N_{C_3},\quad T_4=2N_{K_2}+4N_{P_3}+8N_{C_4}.
\]
A length-three walk using two distinct edges has support $P_3$. Either edge can be repeated, with two orientations for each choice. With three distinct edges the support is a path or a triangle, and the triangle contributes the same six walks as in $T_3$. For closed length-four walks on $P_3$, there are two starting at the middle and one starting at each leaf. For $C_4$ there are four starting vertices and two orientations. The other coefficients follow from walking either way along a path or cycle, or back and forth on an edge. The minimum cutoff in each case follows from the corresponding edge count.

## Polynomial combinations of walk counts

Write $\operatorname{hom}(H,G)$ for the number of graph homomorphisms. These functions are linearly independent as $H$ ranges over isomorphism classes. To see this first for injective counts, consider a finite collection of sources and all sufficiently large host orders. At fixed host order, the squarefree edge supports distinguish their cores after deleting isolates. For a core on $r$ vertices, adjoining $t$ isolates multiplies its injective count by the falling factorial $(n-r)_t$. The different $t$ give linearly independent polynomials in $n$, including for the empty core. This proves independence of the injective counts. Grouping all homomorphisms by kernel partitions gives a triangular change of basis. A partition identifying endpoints of an edge contributes zero, and every proper partition gives an injective count from a graph with fewer vertices. It follows also that the injective count of a connected graph lies in the span of homomorphism counts of connected graphs.

Now $W_j=\operatorname{hom}(P_{j+1},G)$ and $T_j=\operatorname{hom}(C_j,G)$ for $j\ge3$, with $T_1=0$ and $T_2=W_1$ as before. A product of two or more terms counts homomorphisms from the disjoint union of their nonempty connected source graphs. A constant corresponds to the empty graph. By independence and the connected quotient expansion, the disconnected and empty source contributions must all cancel in a polynomial expression for a connected subgraph count. Only a linear combination of the walk counts remains. The theorem applies for any fixed finite cutoff, proving the polynomial claim.

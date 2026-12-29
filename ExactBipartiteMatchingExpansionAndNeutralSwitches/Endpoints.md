# Completing the endpoints by inserting one positive edge

Let $G$ be a balanced bipartite multigraph, with $n$ vertices per shore and costs one on red edges and zero on blue edges. Reject if there is no perfect matching. Let $a,b$ be the extreme costs. For any objective $c$, let $Z_c$ be the union of its minimum perfect matchings. Write $Z_-$ for the red minimum graph and $Z_+$ for the red maximum graph, the latter being the blue minimum graph. Construct these graphs by optimizing with each edge forced.

## 1. Full support or a balanced set of small surplus

**Theorem.** Fix $0<\alpha,\delta\le1$. Suppose $G$ has two-sided vertex expansion $1+\alpha$ up to half the order and $b-a\ge\delta n$. There are effective constants $\theta>0$, $C>0$ and a positive integer $p$, depending only on $\alpha,\delta$, with the following deterministic polynomial-time alternative.

* Produce the entire cost support with witnesses. In each residue modulo $p$ the answer in this outcome is empty or one full arithmetic progression of step $p$.
* Exhibit in $Z_-$ or $Z_+$ a set $S$ on one shore satisfying
$$
 \theta n\le |S|\le n/2,\qquad
       0\le |N_Z(S)|-|S|\le C\log^2(2n).                         \tag{1}
$$

Consequently, if neither optimal graph has such a set, **every** quota is decidable in deterministic polynomial time. In particular this solves all quotas if both optimal graphs have fixed positive two-sided expansion and the spread is linear. In that special case expansion of $G$ follows by inclusion. One may enlarge the period by a fixed multiple so each count at the finitely many small orders occupies a different residue, and solve those orders by exhaustive search. In the asymptotic argument use the period before this enlargement.

For optimization over a fixed residue we invoke [Gu, You and Zhang, Theorem 1.1](https://arxiv.org/pdf/2612.39145). Give the edges labels modulo a fixed integer $p$, forbid the $p-1$ undesired residues, and optimize the actual cost. The [periodic interior argument](Interior.md) is proved separately in this collection. This endpoint theorem does not rely on the quasipolynomial Exact Matching algorithm. Section 4 gives a version using ordinary matching alone under an additional hypothesis.

## 2. An insertion test at arbitrary orders

For any integral assignment costs fix a minimum perfect matching $L$ and integral assignment dual potentials. Subtract them from the costs, giving nonnegative integral slacks $s_e$ that sum to $c(M)-c(L)$ on every perfect matching $M$. For example, after indexing columns by $L$, use shortest path distances $z_i$ on arcs of lengths $c(i,L(j))-c(i,L(i))$, starting at a new source with zero arcs to all vertices. There are no negative cycles and
$$
 s(i,L(j))=c(i,L(j))-c(i,L(i))+z_i-z_j\ge0.
$$
The tight graph $Z^0$ contains exactly the zero-slack edges. It contains $Z_c$ and may include other edges.

**Insertion lemma.** Suppose a perfect matching $M$ has total slack $t$ and there is an ordinary matching $F$ of $m>2t$ edges all of the same positive slack $d$. In polynomial time one can either produce a perfect matching of total slack $t+d$ or exhibit on one shore a set $S$ with
$$
       (m-2t)/4\le |S|\le n/2,\qquad
             |N_{Z_c}(S)|\le |S|+t.                              \tag{2}
$$

**Proof.** Keep the positive edges of $M$ and delete their endpoints. At most $t$ vertices disappear per shore. On the residual graph $H$ of tight edges, $M$ supplies a perfect matching. Try adding a surviving edge $xy$ of $F$ by additionally deleting its row $x$ and column $y$ and matching the rest in $H$. Success increases the slack by precisely $d$.

On failure Hall's theorem in $H-x-y$ gives a row set $U$ not containing $x$ with $|N_H(U)|=|U|$ and $y\in N_H(U)$. A deficient set is obtained by the ordinary alternating search. If $|U|$ exceeds half the residual order, take the opposite set of columns outside $N_H(U)$. It too is tight, its neighbors are exactly the rows outside $U$, and these include $x$. Indeed the residual perfect matching saturates $N_H(U)$ from $U$. We thus obtain a tight set on one shore of size at most $n/2$, with the opposite endpoint of the attempted edge in its neighborhood.

At least $m-2t$ edges survived. If all fail, on one shore the resulting family of tight sets covers through its neighborhoods at least $(m-2t)/2$ distinct endpoints. Tight sets on that shore are closed under union by submodularity of neighborhood size and Hall's inequality. Their union has size at least $(m-2t)/2$. Take any single member reaching $(m-2t)/4$, or accumulate a union until this bound is reached. In the latter case the size is less than $(m-2t)/2\le n/2$. In $Z^0$ the neighborhood can only gain deleted vertices, at most $t$. Passing to $Z_c$ keeps the upper bound, and an optimal matching gives the lower Hall bound. This proves (2).

This step leaves all previous positive edges in place. An arbitrary exchange of one of them for a new edge of the same slack need not preserve completion.

**Strip corollary.** Given any fixed $d$, a matching $F$ as above and $0\le T<m/2$, obtain the true minimum score in each residue modulo $d$ by fixed-modulus optimization. Starting at that minimum, if it is in the strip of total slack at most $T$, iterate the lemma up to the strip boundary. Either the strip is solved exactly in each residue or (2) is found with lower size bound $(m-2T)/4$ and surplus at most $T$. This part has no expansion requirement.

## 3. Why the inserted step can be bounded

For the main theorem we need a matching $F$ of linear size with some bounded positive slack, at both extrema. The **full** graph is sufficient for this part.

In the coordinates of $L$, the directed graph includes the matched loops and has both inward and outward expansion $1+\alpha$ up to half size. The potentials above satisfy $z_j\le z_i+1$ on every arc. For an integral median $z_*$ of the $z_i$, the number of vertices with $z_i\ge z_*+h$ is at most $n(1+\alpha)^{1-h}$ for $h\ge1$. Indeed this set grows backwards by expansion while remaining above the median for $h-1$ steps. The lower tail follows by forward growth. Thus for $X_i=|z_i-z_*|$ the sum of $X_i$ over the indices with $X_i>B$ is at most
$$
      2n\left(B(1+\alpha)^{-B}+
                       \sum_{h>B}(1+\alpha)^{1-h}\right).
$$
On an edge indexed $i,j$ the slack is at most $1+X_i+X_j$. If it exceeds $1+2B$, the larger deviation exceeds $B$ and the slack is at most three times that deviation. Each index can be charged at most twice by a matching, once per shore. Choose a fixed integer $B$ so six times the displayed tail bound is at most $\delta n/2$.

On a maximum-cost matching the total slack is at least $\delta n$. Therefore the edges of slacks $1,\ldots,D_0=1+2B$ carry at least $\delta n/2$. Some one positive slack $d\le D_0$ occurs on at least $\eta n$ disjoint edges, with $\eta=\delta/(2D_0^2)$. Repeat for blue costs. This proof uses binary costs only through the unit bound on differences.

## 4. Assembly and variants

Let $p_0$ be the period in the [interior theorem](Interior.md), and use $p=\operatorname{lcm}(p_0,1,\ldots,D_0)$. Compute minimum and maximum scores in each residue modulo $p$ by the cited fixed-forbidden-set theorem. For large $n$ the common central interval from the interior theorem misses at most $T=\lceil C_0\log^2(2n)\rceil$ at either end, with $C_0$ fixed. That interval has length greater than $2p$, and every residue modulo $p$ that occurs anywhere occurs throughout its part of this interval. Indeed its reduction modulo $p_0$ occurs and the interval is filled in that coarser residue.

For each occurring residue start at its actual minimum and advance by the low-end step $d$ from Section 3, using the insertion lemma while below $a+T$. This fills all needed steps of size $p$ because $d\mid p$. Run the same procedure from the maximum with blue costs while above $b-T$. Any failure gives (1) with $\theta=\eta/8$ for sufficiently large $n$, since $2T\le \eta n/2$. Otherwise these three intervals exhaust the counts between the two true extremities in each residue. Both impossibility and witness recovery follow. This proves the theorem.

**Ordinary matching variant.** If the two supplied matchings of bounded slack in Section 3 can both be chosen with $d=1$ and size at least $\eta n$ for a fixed $\eta>0$, start at the ordinary extrema and fill both strips. Fill $p_0$ additional steps into the common central interval at the lower end. Every residue modulo $p_0$ now occurs, so the whole central interval is attainable. This gives either a full interval with witnesses or (1), using no modular optimization theorem. It suffices to test the unit-slack edges by ordinary maximum matching. For example, if the red graph and blue graph separately have fixed two-sided expansion, the zero potentials work at either end and the full spectrum is $0,\ldots,n$ for all sufficiently large orders.

**Asymmetric use.** If only one optimal graph avoids (1), its entire endpoint strip can be settled. More generally, the test can be run with any explicit step and supply. A found separator belongs to an optimal graph. It need not separate the original graph or identify a missing quota.

For comparison, the [earlier two-extrema method](../AtlasMatchingSpectra/Geometry.md) needs bounded changes in decompositions between assignments. Here the new insertion can use an arbitrarily long tight rematching. Neither the expansion hypotheses nor the absence of the two balanced sets is guaranteed for an unrestricted input.

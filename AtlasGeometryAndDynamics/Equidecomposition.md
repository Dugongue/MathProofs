# Borel equidecompositions with prescribed transport

[ProofAtlas 466](https://www.proofatlas.ai/open-problems/) asks about bounded Borel subsets of three-dimensional space of equal volume and nonempty interior. Wentao Li's preprint [*Borel equidecomposition and the absorption of null sets*](https://hexagonmath.org/pdf/2612.09233v1), Theorem 1.1, gives an affirmative answer. We use its Theorem B as a mathematical input to study how much freedom remains to prescribe which points are matched.

In $\mathbb R^d$, $d\ge 3$, use orientation-preserving rigid motions. Call a bounded Borel set $E$ **covering** if finitely many images of $E$ cover an open ball. This is Li's class $\mathcal C$ in the Euclidean case. It is upward closed among bounded Borel sets. By taking further translations one can cover any fixed compact set. Say that $E$ has the **local covering property** if $E\cap U$ is covering for every open ball $U$ meeting $E$.

Fix covering sets $A,B$ with the same volume $m>0$. Write $\mu,\nu$ for their normalized volume measures. A map $T$ below is a Borel bijection from $A$ onto $B$ given on a finite Borel partition by rigid motions. It preserves volume. Write $\gamma_T=(\mathrm{id},T)_*\mu$ for its graph measure. Use the maximum metric on the product, and let $W_\infty$ be the infimum over couplings of the essential supremum of distance.

**Theorem.** For each precision $\epsilon>0$ the motions may be drawn from a finite set fixed before the coupling $\pi$ of $\mu,\nu$ is specified, with the following conclusions.

1. Every $\pi$ can be approximated by $\gamma_T$ within $\epsilon$ in the bounded Lipschitz distance, testing functions of supremum norm and Lipschitz constant at most one.
2. If both sets have the local covering property, one can require simultaneously $W_\infty(\pi,\gamma_T)<\epsilon$ and
   $\sup_{x\in A}\operatorname{dist}((x,T(x)),\operatorname{supp}\pi)<\epsilon$.
3. Conversely, if the graph-to-support bound alone is possible for every $\pi,\epsilon$, even with motions chosen after seeing $\pi$, both sets have the local covering property.

Thus under the local property we have the pointwise displacement formula

$$
\inf_T\ \sup_{x\in A}|x-T(x)|=W_\infty(\mu,\nu).
$$

Indeed every such map gives a coupling. Conversely a plan with essential displacement at most $R$ is supported on the closed relation $|x-y|\le R$. The graph bound gives pointwise displacement at most $R+2\epsilon$. The local property holds in particular if each set is contained in the closure of its own interior.

## Small disjoint subsets with the covering property

Given a covering set $E$, we can reserve any finite number of pairwise disjoint covering subsets of $E$, each of arbitrarily small volume. Take a finite family $H$ with an open ball $D\subset\bigcup_{h\in H}hE$. Choose points $y_l$ in $D$ so that the finite clouds $\{h^{-1}y_l:h\in H\}$ are disjoint for different $l$. At each choice only finitely many points are forbidden. Use sufficiently small balls $D_l$ about the points so that

$$
E_l=E\cap\bigcup_{h\in H} h^{-1}D_l
$$

are disjoint. Their images under $H$ cover the respective balls, and their volumes are at most $|H|$ times the ball volumes.

## Realizing every matrix on fixed partitions

Partition $A$ into finitely many covering sets $A_i$ and $B$ into finitely many covering sets $B_j$. We claim there is one finite list of motions realizing **every** nonnegative matrix $p_{ij}$ with row sums $\mu(A_i)$ and column sums $\nu(B_j)$, in the sense that

$$
\mu(A_i\cap T^{-1}B_j)=p_{ij}.
$$

Moreover, if $p_{ij}=0$, no point of $A_i$ is sent to $B_j$.

For each pair reserve two disjoint covering subsets in $A_i$ and two in $B_j$, disjoint also across pairs on each side. Denote the first subsets by $E_{ij},F_{ij}$. Fix a translation $t_{ij}$ such that $E_{ij}\cap t_{ij}^{-1}F_{ij}$ has positive volume. Such a translation exists by integrating the intersection volume over translation vectors, obtaining the product of the two volumes.

Choose $\delta>0$ so small that $m\delta$ is less than every such intersection volume, and every row or column marginal exceeds $\delta$ times the number of entries in that row or column. Inside each second reserve fix a covering subset of volume less than $m\delta$. These choices precede the matrix.

For $0<p_{ij}<\delta$, cut off a Borel subset of the intersection of volume $mp_{ij}$ and send it by $t_{ij}$. We can cut any required volume by a coordinate half-space using continuity of the distribution function. Leave zero entries empty. Every row and every column has an entry at least $\delta$. Allocate the remaining points of each cell to these large entries, first assigning their fixed smaller covering subsets and then distributing the rest by volume. Give all residual null points to the last large entry in the cell. Do the same independently on the target side. Each large pair now consists of two sets of equal volume containing fixed covering subsets.

Take a compact ball $P$ containing $A\cup B$. Finitely many images of each fixed covering subset cover $P$. Use the union of those finite families as the input to Li's Theorem B. The resulting one finite list works for all large pairs, independently of the matrix. Adjoin the translations for the small pairs. This proves the claim, including the pointwise assertion.

## Passage to plans

For the first assertion partition a bounding box into finitely many Borel cells of diameter less than $\eta$. On each side take disjoint covering subsets, one per cell, of total normalized mass less than $\eta$. Reassign just those subsets to their designated cells. This gives covering partitions, even for initially empty cells. Realize the matrix $\pi(A_i\times B_j)$ by the claim. Couple $\pi,\gamma_T$ separately inside each positive rectangle by the product of their restrictions divided by the common mass. The probability that either sampled pair uses a reserved subset in either coordinate is at most $4\eta$ by the marginals. Otherwise the sampled pairs are within $\eta$. Thus the difference on any indicated test is at most $9\eta$. Choose $9\eta<\epsilon$.

For the second assertion take finite maximal $\eta$-separated subsets of $A$ and $B$ and the associated nearest-center partitions, breaking ties by order. Boundedness gives finiteness. Each cell has diameter at most $2\eta$ and contains the relative open ball of radius $\eta/3$ about its center. Hence all cells are covering. The same coupling of plans moves points by at most $2\eta$. Every actual graph point belongs to a positive rectangle, which meets the support of $\pi$. Taking $2\eta<\epsilon$ proves both bounds.

## Why the local condition is necessary

The pointwise bound for arbitrarily small $\epsilon$ forces $A\subset\operatorname{supp}\mu$ and $B\subset\operatorname{supp}\nu$, by projection and surjectivity. Write $D(x,r)$ for an open ball. Fix $x\in A$ and $r>0$. Put $U=A\cap D(x,r/2)$, of positive mass. There is a bounded open set $O$ with $\nu(O)<\mu(U)$ and a compact subset $L\subset O$ such that $B\cap L$ is covering. Indeed, if finitely many images of $B$ cover a ball, take the union of the inverse images of a small closed subball for $L$ and of a slightly larger open subball for $O$.

Put $q=\nu(O)$. Couple $\nu|_O$ exclusively from $U$ by the product of $\mu|_U/\mu(U)$ with $\nu|_O$. Couple the remainders by their product divided by $1-q$. Every support point with second coordinate in $O$ has first coordinate in the closed ball of radius $r/2$ around $x$. Choose $\epsilon$ less than both $r/2$ and the distance of $L$ from the complement of $O$. The graph bound gives

$$
B\cap L\subset T(A\cap D(x,r)).
$$

Finitely many motions of $A\cap D(x,r)$ therefore cover a covering set. Composition shows that the patch itself is covering. Apply the same argument to reversed plans and inverse maps. This proves necessity and finishes the theorem.

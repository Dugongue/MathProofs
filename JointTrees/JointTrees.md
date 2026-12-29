# Joint finite index for quadratic inverse trees

This gives a common height input for the single-tree reduction of [ProofAtlas 261](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and a criterion for simultaneous finite index for many maps. The arithmetic input is the classical interpretation of the [framesTower assertion](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/Main.lean). We state its use explicitly in Section 1 and take that assertion as a hypothesis. In particular, the separate surface assumption in [Simple prime divisors and the quadratic arboreal index](../ArborealIndex/ArborealIndex.md) follows from this one input. Eventual stability remains open in general.

Let $A_i$ be any nonempty finite list of quadratic rational maps over a number field $K$. Repetitions are allowed. For each $i$ suppose the two critical points of $A_i$ have disjoint infinite forward orbits. Let $t_i\in\mathbf P^1(K)$ have a regular binary inverse tree $T_i$, with levels tagged. Say a pair $(A_i,t_i)$ is eventually stable if the numbers of Galois orbits at successive levels are bounded.

Use the following relation on **ordered** pairs of indices, including $i=j$. A Möbius map $u$ over $\overline K$ is allowed from $i$ to $j$ if
$$
u A_i u^{-1}=\delta A_j,\qquad \delta A_j=A_j\delta,
$$
for some Möbius map $\delta$. Juxtaposition denotes composition. For the maps in the theorem such a $\delta$ always has order at most two. The choice $\delta=1$ includes the ordinary conjugacies.

**Theorem.** Under the height input, the joint image in $\prod_i\operatorname{Aut}(T_i)$ has finite index if and only if both of the following hold.

* Every pair is eventually stable.
* For every allowed $u$ and every $m\ge0$,
$$
A_j^m u(t_i)=t_j\quad\Longrightarrow\quad i=j,\quad m=0,\quad u=1.
\tag{1}
$$

Necessity is unconditional. The involution in the definition is important because a twist can change the map and still preserve its tower by alternating the coordinate change from level to level.

## 1. A simultaneous radical estimate from one frame

Fix a number field $L$ and finite marked sets $S_i\subset\mathbf P^1(L)$ of sizes $r_i\ge3$ for $1\le i\le d$. Write $h$ for absolute logarithmic height and $N$ for the sum of $\log N\mathfrak p/[L : \mathbf Q]$ over primes where **at least one** $P_i$ reduces to a member of $S_i$. For every $\epsilon>0$, outside a proper closed subset of $(\mathbf P^1)^d$,
$$
N\ \ge\ \sum_i(r_i-2-\epsilon)h(P_i)-O(1).
\tag{2}
$$
All data except the points $P_i$ are fixed.

This is (R) in [Section 1 of the split bound](../SplitGaps/SplitGaps.md), proved directly from the stated frame hypothesis by selecting a logarithmic derivative in each coordinate. We need only $d\le2$, including different marked sets on the two axes.

## 2. Comparing two different maps

We call two maps equivalent if some $u$ as above connects them. First, a Möbius automorphism of a map $A$ in the theorem permutes both its critical points and their images. In coordinates with critical pair $0,\infty$, the map is $L(z^2)$ with $L$ Möbius. The two critical values $a,b$ are distinct, finite, nonzero and not negatives of one another by the disjoint wandering assumption. The only Möbius transformations preserving both pairs are $1$ and $z\mapsto ab/z$. Thus $\operatorname{Aut}(A)$ has order at most two, and a nontrivial member exchanges both pairs.

Twisting $A$ by an automorphism $\delta$ preserves the disjoint wandering property. The iterates are $\delta^n A^n$, and $\delta$ permutes the two critical points. The twisted map has the same automorphism group, since in the nontrivial case $\delta$ commutes with it. It follows that allowed maps conjugate the automorphism groups, are closed under composition and have allowed inverses. This proves equivalence.

**Lemma.** If $A,B$ are inequivalent then for any wandering points $P,Q$ over a number field and any fixed $j\ge0$, the pairs
$$
(A^n(P), B^{n-j}(Q))
$$
eventually avoid every proper closed subset of the product of the two lines.

**Proof.** We may shift the starting point in the first coordinate and take $j=0$. Otherwise an irreducible curve dominating both factors contains infinitely many pairs. By the orbit consequence in [Genus growth in independent inverse images of a curve](../InverseImageGenus/InverseGenus.md) the curve is periodic. We recall the features of the one-map argument in [Section 2 of the single-tree theorem](../ArborealIndex/ArborealIndex.md) that apply separately to each coordinate.

Take a multiple $k\ge4$ of the period. On the normalization the induced self-map $D$ has degree $2^k$, so the normalization has genus at most one. In genus one $D$ is unramified, impossible since above any wandering critical point of $A$ the first projection would ramify along an infinite forward orbit by the local degree formula. Thus the normalization is a line. Its two projections $f,g$ satisfy $A^k f=fD$ and $B^k g=gD$.

For clarity, a projection $f$ is a left factor of an iterate of $A$, up to a change of parameter. If $f,D$ generate the function field, the map $(f,D)$ parametrizes the full pullback $A^k(X)=f(Y)$ birationally by the degree over $X$. Normalization gives
$$
e_f(z)=\frac{e_f(Dz)}{\gcd(e_{A^k}(f(z)),e_f(Dz))}.
$$
Thus ramification points of $f$ have finite forward orbit under $D$, and their images are preperiodic under $A$. Every inverse image under $A^k$ of such a branch value is unramified for $A^k$, because all its critical points wander. Pulling back any ramified point over that value shows every such inverse image is again a branch value. This forces $f$ to have degree one.

Otherwise factor $f=f_1 W,D=D_1 W$ through a common right factor of degree greater than one by Lüroth's theorem. Now $A^k f_1=fD_1=f_1(WD_1)$. Repeating until the projection has degree one gives the left-factor assertion. Every factorization of any iterate of $A$ is at an intermediate level up to a Möbius transformation. Indeed its geometric monodromy is the full binary tree group by new simple critical values at each step and conjugation of one sibling transposition, and its blocks are precisely prefix subtrees. The same holds for $B$.

Hence after one reparametrization $f=A^a$ and $g=B^b u$ for a Möbius map $u$. The equalities $A^a D=A^{a+k}$ and $B^b uDu^{-1}=B^{b+k}$ imply that $D$ and $uDu^{-1}$ are respectively postcompositions of $A^k,B^k$ by Möbius maps. Thus $B^k u=u_k A^k$ for some $u_k$. Comparing intermediate levels gives
$$
B^i u=u_i A^i,\qquad B u_i=u_{i+1} A\qquad(0\le i<k),
$$
with $u_0=u$. Every interior $u_i$ carries the critical pair of $A$ to that of $B$ and the critical value pair of $A$ to that of $B$. There are at most two such maps.

If two adjacent interior maps agree we have conjugacy. Otherwise $u_1=u_3$, and $M=u_2u_1^{-1}$ is the nonidentity involution preserving both pairs for $B$. From $Bu_1=u_2A$ and $Bu_2=u_1A$ we get $BM=MB$ and $u_1 A u_1^{-1}=MB$. Either outcome contradicts inequivalence, proving the lemma.

## 3. Identifying linked trees

Work over a finite extension containing all required coordinate changes and critical points. Finite index and eventual stability are unchanged under finite extension by the subgroup index bound. For $u A_i=\delta A_j u$ the maps
$$
x\longmapsto \delta^n u(x)
$$
at levels $n$ identify the $A_i$-tree of $t_i$ equivariantly with the $A_j$-tree of $u(t_i)$, because $\delta^2=1$. If (1) fails for $i\ne j$, one tree is identified with a subtree of the other. The joint image cannot contain the product of pointwise stabilizers of any finite level since the two actions on those subtrees must agree under the identification. A closed subgroup of finite index would be open and would contain such a product.

For $i=j$ an allowed self-map preserves both the critical pair and the critical value pair, since twisting by an automorphism preserves them. If the automorphism group is trivial the self-map already commutes with $A_i$, and otherwise the two pair-preserving maps are exactly the two automorphisms. A failure of (1) for $m>0$ thus makes $t_i$ periodic by squaring the relation. Its tree contains a rational infinite path. A failure at $m=0$ gives a nonidentity automorphism fixing the root. It acts nontrivially on the tree since it cannot fix every inverse point. The image centralizes it, which precludes openness since a deep exchange supported below a moved vertex does not commute with it. Finally openness forces bounded orbit counts on every tree. This proves necessity.

For sufficiency choose a representative $A$ in each equivalence class and transport all targets to it via the displayed tree identifications. The maps thus left are pairwise inequivalent. For the targets $t,s$ attached to one representative we have
$$
A^m\delta(s)\ne t
$$
for every $m\ge0$ and $\delta\in\operatorname{Aut}(A)$, except for the tautological equality at the same index with $m=0,\delta=1$. Indeed an equality would pull back to (1) by composing allowed maps, using $u A_i^m=\delta^m A_j^m u$ when moving the iterate past a coordinate change.

## 4. Primes acting on a single tree

Fix one of the transported targets $t$ for $A$ and one critical point $c$ of $A$. Put $P_n=A^n(c)$. By eventual stability choose $N$ after which every orbit count in the family is constant over our current field. For counting primes only, take a further fixed extension containing every depth-$N$ point. Use the normalized weights of (2). As in [Sections 3 and 4 of the single-tree theorem](../ArborealIndex/ArborealIndex.md), for every $\beta\in A^{-N}(t)$ the primes satisfying the following conditions have weight
$$
2^{n-N}\widehat h_A(c)+o(2^n).
\tag{3}
$$

* $P_{n-N}$ hits $\beta$ with multiplicity one.
* Neither critical orbit of $A$ hits $t$ at a positive time less than $n$.
* The other critical orbit does not hit $t$ at time $n$.

Here hits are reductions modulo the prime, with multiplicity given by the valuation of the determinant of two local primitive columns. Away from a fixed finite set the first condition implies that $P_n$ hits $t$ simply, by regularity. We show that all primes allowing **any** critical hit for another target up to and including time $n$ can be removed at cost $o(2^n)$.

First suppose the competing orbit is $Q_m=B^m(c')$ for a critical point of an inequivalent map $B$ with target $s$. For fixed $j\ge0$ the weight of simultaneous hits $P_n\equiv t,\ Q_{n-j}\equiv s$ is $o(2^n)$. Indeed use (2) with $\epsilon=1$ and marked sets $A^{-k}(t),B^{-k}(s)$ in a fixed splitting field at $(P_{n-k},Q_{n-j-k})$. The lemma of Section 2 avoids the exceptional set. Outside finitely many primes the hits on the pullbacks are exactly the original hits, whose normalized distinct-prime counts are unchanged under finite extension away from ramification.

The individual upper bounds sum to $h(P_n)+h(Q_{n-j})+O(1)$ by the product formula. The union count is at least
$$
(1-3/2^k)\big(h(P_n)+h(Q_{n-j})\big)-O_{j,k}(1).
$$
Let $n$ tend to infinity and then $k$ tend to infinity. For large shifts $j\ge J$ the sum of all the individual competing weights is $O(2^{n-J}+n)$ by geometric summation. Let $J$ tend to infinity. The same argument works when $B=A$ and $c'$ is the other critical point provided $A$ has no nontrivial automorphism, now using the orbit lemma of the single-tree theorem.

The remaining case is a different target $s$ for the same $A$ with $Q_m=\delta P_m$ for an automorphism $\delta$ of $A$, possibly the identity. Then $P_n\equiv t$ and $Q_m\equiv s$ imply $A^{n-m}\delta^{-1}(s)\equiv t$ away from fixed bad primes. These two points are globally distinct by Section 3. The weight is therefore $O(\min(2^m,2^{n-m}))$ by the two height bounds, which is negligible even after summation over $1\le m\le n$.

Since the list is finite, (3) survives all exclusions. At a remaining good prime every other tree is unramified through depth $n$ by the chain rule and Hensel lifting. In the selected tree exactly one pair of siblings is exchanged by inertia and it lies below $\beta$. Indeed over the maximal unramified extension every parent at depth $n-1$ lifts uniquely. Exactly one reduces to $A(c)$, at distance of valuation one by simplicity and the unramified preceding levels. In critical coordinates only that parent's children require a ramified quadratic extension, by the square-root formula, excluding also residue characteristic two.

Conjugate this inertia element by the joint image over the field used to choose $N$. Constancy of the orbit counts means the parents over each level-$N$ orbit form a single orbit. Varying $\beta$ thus gives all individual sibling exchanges in this tree, each trivial on all others through the same level. Repeat for every tree. At every sufficiently large depth the kernel over the preceding level is therefore the full product of sibling-exchange groups. The joint indices stabilize, giving finite index by closedness.

By the bound in [Waiting time to a split in a quadratic inverse tree](../SplitGaps/SplitGaps.md), in the absence of (1) violations any infinite-index family in the theorem has at least one tree with a path splitting at least $cn/\log n$ times through every sufficiently large depth $n$, for some $c>0$.

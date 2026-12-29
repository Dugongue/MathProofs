# Independent commutators in a quadratic preimage tree

For the quadratic rational maps of [ProofAtlas 261](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) this result removes the surface height assumption in the case of unequal critical heights. It gives a structural conclusion also at equal heights. We use only the **line** height input of [Simple prime divisors and the quadratic arboreal index](../ArborealIndex/ArborealIndex.md), condition (1) there, implied by number field abc. In the GLn source this last input is the fixed-field specialization of [Uniform](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Foundations/Statement.lean), asserted in [AbcNumberFields.uniform](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Main.lean). All uses here are conditional.

Let $\phi$ be quadratic over a number field $K$ with regular binary inverse tree at $t\in\mathbf P^1(K)$. Let $G$ be the Galois image. Assume none of the four obstructions in [Jones's Conjecture 3.11](https://arxiv.org/abs/1402.6018) occurs. Thus $t$ is nonperiodic, at least one critical point wanders, there is no same-time collision of the critical orbits, and no nonidentity $K$-rational Möbius automorphism of $\phi$ fixes $t$. Write
$$
P_n=\phi^n(c_1),\quad Q_n=\phi^n(c_2),\qquad
H_i=\widehat h_\phi(c_i)
$$
for the critical orbits and their canonical heights. For a vertex $v$ write $W_v$ for the full group of automorphisms of its descendant tree, acting trivially outside it, and $W_v'$ for its **closed** commutator subgroup. Write $W$ for the full group on the tree.

**Theorem.** Assume the line input and eventual stability, that is, boundedly many Galois orbits on each level uniformly in the level.

1. At some finite level $l$,
$$
\prod_{|v|=l} W_v'\ \subseteq\ G .
\tag{1}
$$
In particular the logarithm of the index on the first $n$ levels is $O(n)$, and the ratio of the logarithms of the image order and full group order tends to one.
2. If $H_1\ne H_2$, the index $[W:G]$ is finite.
3. In all cases, after passage to the fixed field extension splitting the critical points and a sufficiently deep fixed level, the remaining test for finite index is finite-dimensionality of the space of square-class relations in (8) below.

Together with necessity of eventual stability for finite index, this gives an equivalence at unequal heights under the line input alone. The theorem does not assert eventual stability or rule out the remaining square-class relations at equal heights.

If one critical orbit is finite, the two meet, or there is a nonidentity geometric Möbius automorphism, the line-only case of [Simple prime divisors and the quadratic arboreal index](../ArborealIndex/ArborealIndex.md) already gives finite index. For the main argument assume both orbits are wandering and disjoint and there is no such automorphism. We may replace $K$ by the field splitting the critical points. Finite-index passage preserves eventual stability, changes the index question by only a finite factor and a containment proved for the smaller image holds for the original one. We work with this possibly smaller image throughout.

## 1. Simple hits and open action on individual subtrees

For each fixed auxiliary finite extension use the prime weights $\log N\mathfrak p/[E : \mathbf Q]$ in that field $E$. Work outside finite sets, deleting bad reduction, residue characteristic two and any primes needed to separate a fixed finite inverse level. These deletions may depend on that fixed level. The following facts are from Sections 2–4 of [Simple prime divisors and the quadratic arboreal index](../ArborealIndex/ArborealIndex.md).

* For any fixed vertex $v$ of depth $m$, primes where $P_{n-m}$ hits $v$ simply have weight
$$
2^{n-m}H_1+o(2^n).
\tag{2}
$$
A simple hit means valuation one of the determinant of primitive local homogeneous columns. This implies a simple hit of $t$ at time $n$. Requiring no earlier positive hit of $t$ by $P$ changes the count by $o(2^n)$. Indeed for a hit also at time $i<n$ the prime divides both the coincidence of $P_i$ with $t$ and that of $\phi^{n-i}(t)$ with $t$. Their smaller height bound is $O(\min(2^i,2^{n-i}))$. The same facts hold with $Q,H_2$. The constant in an upper bound for hits of one fixed point by another is absolute after including both point heights, by the product formula.
* For any fixed $j\ge0$ the pairs $(P_i,Q_{i-j})$ eventually avoid any fixed proper algebraic subset of $\mathbf P^1\times\mathbf P^1$. This is the unconditional geometric orbit lemma there. The proof uses the low-genus inverse tower argument and the full geometric monodromy of the quadratic map in the disjoint case.

We spell out the local observation used below. Above a vertex $v$ rational over the auxiliary field, the first $b$ steps of the subtree are unramified at a good prime if there is no critical hit of $v$ at times $1,\ldots,b$. Indeed the special fiber then has distinct inverse images by the chain rule. If there is exactly one hit, simple and at time $b$, inertia exchanges just two siblings at the last step. Over the maximal unramified local extension the parents split. Exactly one reduces to the corresponding critical value, and its local distance from that value has valuation one since the remaining $b-1$ steps are étale there. In coordinates where the quadratic map is a Möbius transformation of a square, its two children require a ramified square root, while all other parents need only square roots of units. All coordinate changes here are fixed and invertible away from a finite set.

Choose $m_0$ after which the number of Galois orbits is constant. At level $m\ge m_0$ every orbit has at least $2^{m-m_0}$ vertices, and the stabilizer of any such vertex acts transitively on each level below it. Indeed each old orbit has a single orbit above it.

**Claim.** For all sufficiently large fixed $m$ the projection of each vertex stabilizer $G_v$ at level $m$ into $W_v$ is open.

Work in the extension splitting level $m$. For one orbit $\mathcal O$ there the sum of (2) over $v\in\mathcal O$, after deleting earlier $P$ hits of $t$, is at least $2^{n-m_0}H_1+o(2^n)$. The hit sets are disjoint. Delete primes where $Q_i$ hits $t$ for any $1\le i\le n-J$. This costs at most
$$
2^{n-J+1}H_2+O(n)
\tag{3}
$$
by individual height bounds. Choose fixed $J$ large enough to spend less than a quarter of the leading lower bound.

For the remaining times $i=n-j$, $0\le j<J$, a $Q$ hit in the same subtree before or at the step tested means
$$
P_{n-m}\equiv Q_{n-m-j}\equiv v.
$$
For each $j$ the weight over **all** $v$ together is at most
$$
2^{n-m}(H_1+H_2)+O(1)
$$
by applying the product formula to the two distinct orbit points. Take $m$ sufficiently large after $J$. For every sufficiently large $n$ a positive weight remains for each orbit. In the indicated subtree the local observation gives a single sibling transposition through level $n$. Conjugation under $G$ transports it to each vertex of the orbit and then to every parent below that vertex by transitivity. Thus the projected group has full successive kernels at every sufficiently large step. It is closed, so is open in $W_v$, proving the claim.

Fix such a level $m$. Let $H$ be the subgroup of $G$ fixing it pointwise. The projections $P(v)$ of $H$ in the groups $W_v$ are open since $H$ has finite index in every $G_v$ at this level. Fix $L\ge m$ so that every $P(v)$ contains the full product of the $W_u$ for its descendants $u$ of depth $L$.

## 2. A quotient between two binary tree actions

We need control of a possible relation between different level-$m$ subtrees. The following lemma concerns full binary trees with depths measured from their respective roots.

**Lemma.** Let $P$ be an open subgroup of the automorphism group of a rooted binary tree and let $\pi:P\to W$ be a continuous surjection onto the full group of a second binary tree. There are integers $b\ge0$ and $j_0\ge0$ such that for every $j\ge j_0$ there is a $P$-equivariant injection from level $j$ of the second tree to level $j+b$ of the first tree, compatible with parents at consecutive levels. The action on the second tree is via $\pi$.

**Proof.** Take $r_0$ with the pointwise level-$r_0$ stabilizer contained in $P$. For $r\ge r_0$ consider the images $N_w=\pi(W_w)$ of the factors for vertices of depth $r$ in the first tree. These commute pairwise. Their product $N$ is open in the second full group, by compactness and finite index, and each $N_w$ is normal in $N$.

The support of a subgroup on the boundary of infinite paths is the set of paths moved by at least one member. The supports of distinct $N_w$ are disjoint. Otherwise pick elements $f,g$ of different factors' images moving the same path. Choose a cylinder $U$ about the path with both $fU$ and $gU$ disjoint from $U$, small enough that every automorphism supported on $U$ belongs to $N$. For noncommuting elements $h,k$ supported there the double commutator $[[f,h],k]$ belongs to the first image and is nonidentity supported on $U$. Indeed $fhf^{-1}$ is supported away from $U$, leaving the commutator of $h^{-1}$ with $k$. This contradicts centralization by $g$.

The supports cover the boundary because $N$ is open and hence moves every path. They are open by definition, so the nonempty ones give a finite clopen partition. Conjugation by $P$ permutes the factors and induces the full group on the second tree. The partition therefore consists of the full level of cylinders at a common depth $j(r)$. To see this, refine the clopen sets to a finite level. In the full group each invariant partition of a level is a partition by prefixes. In a block take a pair with shortest common prefix. The stabilizer of either leaf sweeps the other through its entire half below that prefix, so the block is precisely that prefix class.

On passing from $r$ to $r+1$ each child support is contained in its parent's support. A nonempty support must have a nonempty child support by the covering and disjointness. The two children are interchanged by a swap in $W_w\subseteq P$, so both are nonempty. Thus $j(r+1)=j(r)+1$ and $j(r)\le r$ by counting vertices. Write $b=r_0-j(r_0)$ and $j_0=j(r_0)$. Assign each cylinder of depth $j(r)$ to the unique vertex of depth $r$ whose image has that support. This is the required compatible equivariant injection.

## 3. Ruling out a common subtree action

Let $v,w$ be distinct vertices at level $m$, and $u$ any descendant of $v$ at depth $L$. Let $K_w$ be the kernel of the action of $H$ on the whole subtree of $w$.

**Claim.** $K_w$ cannot fix the subtree of $u$ pointwise.

Suppose otherwise. The stabilizer $H_u$ maps onto $W_u$ by the choice of $L$. This map factors through its image in $W_w$, since $K_w$ acts trivially on the subtree of $u$. That image is open, as $H_u$ has finite index in $H$, and the induced surjection is continuous by compactness. The lemma gives a fixed integer
$$
c=m+b-L
$$
of either sign and compatible $H_u$-equivariant injections
$$
\theta_N\colon \{\text{descendants of }u\text{ at level }N\}
\longrightarrow \{\text{descendants of }w\text{ at level }N+c\}
\tag{4}
$$
at all sufficiently large absolute levels $N$.

Fix $J>|c|+1$ sufficiently large that (3) is less asymptotically than a quarter of $2^{n-L}H_1$. For now fix any sufficiently large $N$ and work in a number field splitting levels $N,N+c$ and the critical points. Sum (2) over the $2^{N-L}$ descendants $z$ of $u$ at depth $N$. Delete earlier $P$ hits of $t$ and all $Q$ hits of $t$ through time $n-J$. The resulting weight exceeds
$$
\tfrac12\, 2^{n-L} H_1
\tag{5}
$$
for all sufficiently large $n$ with $N$ fixed. One may also delete any $P$ hits at times $n<i\le n+c$ at bounded cost, because at such a prime $\phi^{i-n}(t)\equiv t$ for one of finitely many positive differences and $t$ is nonperiodic.

At each remaining prime with $P_{n-N}\equiv z$ simply, there is an inertia element moving a descendant of $z$ at depth $n$. We justify this even if a $Q$ hit occurs elsewhere. The path from $\phi(c_1)$ to $z$ has no critical point in reduction before reaching $z$. If some $P_j$ with $1\le j<n-N$ reduces to $c_1$, then $P_{n-j}\equiv t$, excluded. If it reduces to $c_2$, then $Q_{n-j}\equiv t$, forcing $j<J$. The finitely many possible congruences $P_j\equiv c_2$ have been deleted at bounded cost by disjointness. Hence there is an unramified lift of the parent reducing to $\phi(c_1)$ above $z$, by the simple-root form of Hensel's lemma. The simple hit gives valuation one at the critical value as in Section 1, so inertia exchanges its two children. This argument does not require the other parents to be unramified.

The inertia element fixes the split fixed levels and belongs to $H_u$. By (4) it moves a vertex at depth $n+c$ below $\theta_N(z)$. Therefore there must be a critical hit of $\theta_N(z)$ at some time between $1$ and $n-N$. Such a hit gives a hit of $t$ at time $i\le n+c$ by advancing another $N+c$ steps. It cannot come from $P$. The only possible time for that would be $i=n$, and at that time the level-$m$ ancestor of the $P$ hit is $v$ rather than $w$. These have distinct reductions. We deduce that for some $-c\le j<J$,
$$
P_{n-N}\equiv z,\qquad Q_{n-N-(j+c)}\equiv \theta_N(z).
\tag{6}
$$

The graph in (4) has $2^{N-L}$ points. A nonzero bihomogeneous polynomial of bidegree $(R,R)$ with $R=\lfloor 2^{(N-L)/2}\rfloor$ vanishes on the graph since $(R+1)^2>2^{N-L}$. Fix such a polynomial over the splitting field. For every indicated $j$, the point on the left of (6) avoids its zero set for all sufficiently large $n$ by Section 1, as $j+c\ge0$. By the product formula on its nonzero value, the weight of primes satisfying (6), summed over the possible $j$, is at most
$$
(J+c)\,R\,2^{n-N}(H_1+H_2)+O_{N,J}(1).
\tag{7}
$$
Indeed at a coincidence the value on local primitive columns vanishes in reduction, and the sum of such valuations is bounded by $R$ times the sum of the two absolute heights plus a constant depending on the polynomial. This follows by bounding the evaluation in each absolute value by the two column maxima to degree $R$ times a coefficient norm. The finitely many bad coefficient primes can be deleted.

Choose $N$ large after $J$ and then let $n$ increase. Since $R/2^{N-L}$ tends to zero, (7) contradicts (5). This proves the claim.

## 4. Separating all factors by commutators

We turn the claim into (1). For each level-$m$ vertex $v$, the image of $K_w$ in $P(v)$ for $w\ne v$ is normal and moves some boundary point in each cylinder below $v$ of depth $L$. Any normal subgroup with this property contains the closed commutator groups $W_z'$ independently on every sufficiently deep descendant $z$ of $v$.

Indeed, in each such cylinder choose a smaller cylinder moved disjointly by a member of the subgroup. Double commutators with arbitrary elements supported on the smaller cylinder give its full closed commutator group by the argument of Section 2. Normality transports this containment to every cylinder of the same depth within the original depth-$L$ cylinder because $P(v)$ contains its full automorphism group. Refine to a common depth. All subgroup images in this argument are closed by compactness.

Two normal subgroups with this property have a commutator subgroup whose closure again moves some point in each depth-$L$ cylinder. Both contain $W_z'$ on deep cylinders, and $W_z'$ is nonabelian. For example on a subtree with left and right halves it contains $(g,g^{-1})$ for every automorphism $g$ of a half, by commuting with the top exchange. Such elements need not commute.

Take iterated closed commutators of the $K_w$ for $w\ne v$. Their image in $P(v)$ therefore still has the stated movement property, whereas the iterated commutator lies in every $K_w$ involved by normality. For one other vertex use just its kernel. We can and do take $m\ge1$. Thus the resulting elements act trivially outside $v$ and supply $W_z'$ independently on all sufficiently deep descendants of $v$. Choose a common depth $l$ for all $v$. This proves (1).

For completeness the closed abelianization of a binary tree group is one copy of $\mathbf F_2$ per positive level, given by the permutation sign on that level. On a finite tree the group is generated by elementary exchanges at internal vertices. Those at the same depth are conjugate. An exchange at depth $i$ has negative sign exactly on level $i+1$ since it makes an even number of exchanges on every deeper level. This proves the finite statement and passage to inverse limits proves the closed statement. Consequently the index on $n$ levels under (1) is bounded by a fixed factor times $2^{2^l(n-l)}$ for $n\ge l$. The full group has order $2^{2^n-1}$ on those levels.

## 5. Square classes and the two heights

Work in the field $E$ splitting level $l$ and the critical points over the original field. We may deepen $l$ at will since commutators of smaller subtree groups belong to those of larger subtrees. In the cases where finite index was already known, take $l$ deep enough for (1) over the field splitting the critical points. The image over $E$ is the pointwise stabilizer of that level in the critical-point-field image and still contains (1).

In critical coordinates $c_1=[0:1]$, $c_2=[1:0]$, write a homogeneous lift
$$
F(X,Y)=(aX^2+bY^2,cX^2+dY^2),\qquad ad-bc\ne0 .
$$
Use the displayed columns for $c_i$ and fixed homogeneous columns for each vertex $z$ at depth $l$. Then form the list in $E^\times/E^{\times2}$,
$$
D_{z,s}=(-1)^{2^{s-1}}
\frac{\det(F^s(c_1),z)}{\det(F^s(c_2),z)},
\qquad |z|=l,\quad s\ge1 .
\tag{8}
$$
These determinants are nonzero by tree regularity.

This is the sign character on relative level $s$ below $z$, via the action on a square root. Indeed for a parent column $p$ the children in affine critical coordinates are the two square roots of $-\det(p,F(c_1))/\det(p,F(c_2))$. Permuting parents permutes pairs of children and has even sign on the children. Thus the sign is the character of the product of the chosen roots. The product of their radicands is exactly (8), by factoring the binary form $\det(F^{s-1}(X,Y),z)$ into linear forms with the parent roots and evaluating at $F(c_1)$ and $F(c_2)$.

By (1) finite index is equivalent to finite index on the product of the sign groups. Its continuous linear relations are precisely the finite-support binary relations among (8), since a product character is trivial exactly when the product of radicands is a square. A closed subspace of a countable product of binary groups has finite index exactly when this relation space is finite dimensional. Project onto finite initial coordinate sets and use their codimensions, which are the dimensions of the supported relation spaces. This proves part 3.

Now assume $H_1\ne H_2$. For any finite-support selection of terms in (8), write $S_s$ for the selected vertices at time $s$, $n$ for the last nonempty time and
$$
A=\sum_{s\le n}|S_s|\,2^s\ge 2^n .
$$
Outside fixed bad primes the valuation parity of the product of (8) equals the sum modulo two of the intersection multiplicities of $P_s$ and $Q_s$ with the selected vertices. The iterated homogeneous lifts are primitive at these primes since the reduction has no base points. Thus a square relation requires the set of primes of odd total multiplicity from $P$ alone to be exactly the corresponding set from $Q$ alone.

We claim that the weight of the first set is $H_1 A+o(2^n)$ uniformly in the selection. The upper bound follows by the individual height bounds, with error $O_l(n)$. For the lower bound sum the simple hits from (2) with time $s$ and fixed targets $z$. Their errors sum to $o(2^n)$ since the target list is finite and the weights grow geometrically. Different vertices at the same time cannot contribute the same good prime. If $P_i$ hits $z'$ and $P_s$ hits $z$ for $i<s$, then $\phi^{s-i}(z')\equiv z$. The target equality is impossible in characteristic zero since both vertices lie at the same depth below a nonperiodic $t$. The common weight is at most
$$
O_l\big(\min(2^i,2^{s-i})\big).
$$
Deleting every simple occurrence sharing its prime with any other occurrence therefore costs $O_l(n^2 2^{n/2})$. All remaining simple hits have odd total multiplicity. This proves the claim.

The second set has weight $H_2 A+o(2^n)$ by the same proof. Equality would imply $|H_1-H_2|A=o(2^n)$, impossible for arbitrarily large $n$. All relations are therefore supported on a fixed finite initial list, proving part 2.

The distinction between (7) and the final argument is useful. A persistent identification of subtree actions forces simultaneous hits on a graph with only linearly many pairs in the size of a level, so low-degree interpolation suffices. A relation among the remaining signs can match primes across many pairs. At unequal canonical heights the total weights of the two sides already exclude every such late relation.


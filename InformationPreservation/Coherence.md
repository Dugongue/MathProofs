# An exact threshold for synchronizing finite translations

## 1. The question

Take two towers of affine schemes over $\mathbb Z$, with a map from each level to the preceding one. A horizon $N$ retains the levels from zero to $N$, including all their truncation maps. An integral diagram means the sets of integral points and those maps. No coordinate labels are specified on those sets. Fix a collection $\mathcal M$ of positive moduli.

Suppose we are given **one fixed** isomorphism of the two towers on all finite-ring tests, natural in those rings. At every horizon suppose there exists an isomorphism of the integral diagrams commuting, level by level, with reduction to this fixed comparison modulo every $m\in\mathcal M$. Does there have to be one integral isomorphism at all horizons simultaneously?

**Theorem B.** As a guarantee for all such towers, the answer is yes exactly when

$$
 \bigcap_{m\in\mathcal M}m\mathbb Z=0.
$$

An empty intersection of ideals here is the whole ring. For a set of positive integers the condition is equivalent to unboundedness. When it holds the integral isomorphism is unique relative to the fixed comparison. When it fails, fix any common positive multiple $L$ of all the moduli. There exists one stationary smooth affine correspondence depending on $L$ with the following stronger failure.

* Choose **any** prime $p$ after fixing the correspondence. By varying just the initial integer, all resulting towers satisfy the hypotheses pairwise, even for all moduli dividing $L$. Integral isomorphisms up to a requested horizon are uniformly computable. They can be chosen to respect reductions to every finite ring annihilated by $L$.
* There are also fixed compatible natural isomorphisms of the towers on all nonzero local rings with all maps except those taking $p$ from nonunit to unit. They agree with the finite-ring isomorphisms on the common tests. At other primes even fraction-field comparisons are retained. Neither this statement nor the preceding one supplies reduction compatibility with integral points at moduli outside the specified bound.
* Existence of an infinite integral trajectory is $\Sigma^1_1$-complete. Even existence of a simultaneous isomorphism of the integral towers **without imposing reductions** is $\Sigma^1_1$-complete. Existence with the indicated reductions imposed is also $\Sigma^1_1$-complete for these examples.
* There is a presentation by a repeated finite pattern of symmetric matrix entries. The observed positions have bounded bandwidth and degree at most seven. The entire input is a single changing pin. Every finite block prefix has an integral rank-three completion. Existence of one completion of the infinite array, with all order-four minors zero, is $\Sigma^1_1$-complete. The diagrams use literal principal submatrix truncation.

This last distinction concerns infinite instances with an effective description. A single finite integer matrix completion problem is computably enumerable.

## 2. Why unbounded tests force coherence

Two integral points of an affine scheme which agree after reduction for all the designated moduli are equal. Evaluate each function at both points and take the difference. Thus at each level every admissible horizon map has the same value on each input. The maps from different horizons agree where both are defined, and the same holds for inverses. They give the unique simultaneous isomorphism. This argument works over any ring with a jointly injective family of ring maps. For separated targets over a general base ring one can instead pull back the ideal of the diagonal. For a completely abstract system it suffices that the observations separate the output witnesses. No compactness or height bound is required. Allowing the chosen comparison of reductions to vary with the horizon is a different question.

## 3. Keeping all bounded reductions synchronized

Use the transition rules of [Effective, §§3–5 and 8](Effective/Effective.md), with the following precise modifications. Fix $L\ge1$, let $s=\varphi(L)$ with $\varphi(1)=1$, and choose $k\ge2$ strictly larger than every prime valuation of $L$. In the **unscaled** transition relation, reserve positive powers $q^{s(e+1)}$ of primes $q$ as roots with program index $e$. All remaining positive integers are available for the nonroot tree states and countdowns, by a computable bijection. Take a fixed Diophantine equation $F(u,v,z)=0$ representing the legal transition relation by projection, allowing the sign of the source to vary. Targets must be positive. The same program is decoded for every prime with the prescribed exponent. Countdown states cannot begin an infinite branch.

Use actual states $U,V$ and a tuple $Z$ of unknowns. Introduce a unit $w$. For a degree bound $D$ on $F$, form the integer polynomial

$$
 P=L^D F(Uw/L,V/L,Z/L).
$$

Expand it first, by multiplying each monomial by its appropriate nonnegative power of $L$. No division operation or coordinate for an unscaled argument is used. Include one extra unrestricted variable $X_*$ before imposing the following conditions. For each $X$ in the list consisting of $V$, every coordinate of $Z$ and $X_*$, introduce $Y_X$. Put

$$
 G=P^2+\sum_X(X^k-L^{k-1}Y_X)^2,\qquad
 c=6UwG,\qquad d=2y+c.
$$

The correspondence requires $w,x,y,x+d$ to be units and $A(x-c)+Bd=1$. It has the same smoothness and rationality properties proved in Effective: over the two state variables all remaining coordinates before $A,B$ range over an open of affine space, with $w$ invertible, followed by an affine-line bundle. The open is dense in every geometric fibre because $x,y,x+d,x-c,w$ are nonzero polynomials. Use inverse variables and uniquely determined integral circuit gates if a quadratic presentation is desired.

Over the integers start at $U=L p^{s(e+1)}$. At a nonzero state the three sign conditions force $G=0$ since $|c|\le4$. For a prime $q\mid L$, writing $b=v_q(L)$, the auxiliary equation implies

$$
 v_q(X)\ge\left\lceil b-b/k\right\rceil=b.
$$

This includes $X=0$ with infinite valuation. Consequently $X=Lx'$ and $Y_X=L(x')^k$ for an arbitrary integer $x'$. This is the reason for using a high power. A naive division gate could record a previously hidden residue. Inductively the decoded states are just those in the legal transition system, and zero is unreachable. Conversely any legal edge admits all its scaled lifts, with arbitrary $X_*/L$.

For **each** legal pair of states the possible tuples
$$
 \lambda=(w,x,y,A,B)
$$
are exactly the same, namely $w,x,y$ signs with $x+2y$ a sign and $Ax+2By=1$. Every such tuple has a countably infinite decidable set of certificates for that edge, by the free multiple $X_*$. On any actual step, reduction modulo $L$ sees zero for all scaled states and scaled unknowns including the $Y_X$. The remaining data depend only on $\lambda$. The same holds for every gate and inverse since these are computed from the displayed coordinates.

Match children as in Effective §4, now matching by **both** remaining-depth label and $\lambda$. For any given child the desired class is known, and increasing enumeration gives computable mutually inverse matches in each infinite class. Equality of the tuple gives equality of every coordinate modulo $L$ at each matched step.

We verify that this is equality under a single prescribed comparison on finite rings. On a local ring where $p$ is invertible replace $w$ at the first step by $p^{s(e-f)}w$ when passing from root $e$ to root $f$. This preserves $Uw$. There is no need to invert $L$. Where $p$ is a nonunit the first $c$ is always in the maximal ideal. Use the fixed first chart of Effective §3 for $p=2$, and its second chart for odd $p$, keeping the other free coordinates. All subsequent steps are unchanged since $V$ is preserved. These formulas work under all maps within the respective cases. Use products for finite rings.

In a local factor of a nonzero finite ring annihilated by $L$, the characteristic is a prime power dividing $L$. In the first case the scaling is one by Euler's theorem since the totient of that prime power divides $s$. In the second case the initial $U$ is zero in the factor, so $c=0$ on both sides and the chart change is the identity. Hence the prescribed comparison acts by the identity on the reduced coordinates, as required. The zero ring is immediate.

The branch-space proof of Effective §4 now applies. In the order-doubling proof of Effective §5, match children of the same ordinal or infinite type or countdown label, additionally preserving $\lambda$. Each required class is still countably infinite. Thus the isomorphism in the ill-founded case preserves all the bounded reductions. In the well-founded case even an abstract isomorphism fails by the ranks. Membership in $\Sigma^1_1$ still holds with the modular conditions, since the finitely many prescribed reductions can be checked arithmetically on codes. Isomorphism here is of point towers over the integers. This argument does not replace isomorphisms of schemes by bijections of their integer points.

## 4. A periodic matrix pattern

Use the [circuit construction](Matrix.md) separately for one copy of the transition, with inverse wires set by ordinary products equal to one. Insert a fixed root block carrying one scalar forced by the sole changing pin. Give its wire an outgoing occurrence. Give every step a dedicated incoming occurrence of $U$ and outgoing occurrence of $V$. Compare adjacent state wires by one equality pin, including the link from the root. Reserve the outgoing occurrence even in the last block of a finite prefix. Order the private triples in the same block order starting at the root anchors. Continue the chain from the last triple of one block to the first of the next. The first nine standard rows are supplied only once. No gate after the root needs direct access to them.

This gives a computable array of pins, all zero or one except the root value, with a fixed repeated block after the root. All pins are inside one block or between neighbors. The bandwidth bound applies to the **prescriptions**, while missing entries at arbitrary distance are recovered by dot products. Degree remains at most seven by the reserved occurrences. Each block prefix gives exactly the trajectory scheme with all its certificates, by the explicit inverse coordinate maps. Principal restriction to an earlier prefix gives ordinary truncation. The identifications commute with reduction. Any consistent integral tower element gives one infinite completion since every entry and every minor occurs in some prefix. Conversely any infinite completion gives such a tower element. The arguments for analytical complexity therefore apply to these arrays. For $L=1$ the construction needs no congruence tests.

This is an existence proof of a fixed finite repeating block via a universal Diophantine representation. There is no assertion that its size is practical. The observation bound $L$ is fixed before building it.

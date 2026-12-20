# Prime degrees on one affine family of spheres

One moving sphere suffices to read an arbitrary two-place analytic relation. All residue tests give every residue, the degrees have density one and all compact stages permit every degree. Equality of two degree sets can require a jump beyond membership.

Here analytic means lightface $\Sigma^1_1$ on integers, equivalently existence of an infinite branch through a uniformly recursive tree. Write $p_j$ for the primes in increasing order starting at index zero and
$$
 B=\{0\}\cup\{n\in\mathbb Z: |n|\text{ is composite}\}.
$$

## 1. Realization

**Theorem.** Given any analytic relation $R\subseteq\mathbb N^2$, there is a one-ended simply connected smooth open five-manifold $U$ with a computable exhaustion by finite homotopy models, free second homology and $H_3(U;\mathbb Z)=\mathbb Q$, and two members $P,Q$ of a basis of its second homology, such that the degrees on a sphere in the class $P+tQ$ of all continuous maps $U\to S^2$ are exactly
$$
 D_t=B\ \cup\ \{\pm p_j:R(t,j)\},\qquad t\ge0. \tag{1}
$$
One may fix $U$ independently of $R$ by changing the pair of marks. One may even fix the pair for a universal indexed relation. All marks have embedded representatives in one compact stage for a fixed pair. Consecutive classes form a basis of the same direct summand. Every compact subset containing the marked sphere admits every degree on that sphere.

**Proof.** Use the two-coordinate case of the [effective analytic spectrum theorem](AnalyticSpectra.md), whose [geometric construction](OpenFiveManifolds.md) is included in this collection. Its input is any nonempty analytic subset of $\mathbb Z^2$ closed under multiplication by every integer. The output marks are basis spheres on the same fixed manifold. The construction implements homogeneous quadratic equations by Whitehead products in successive inclusions of compact five-dimensional handlebodies. It encodes integer sequences by holding a common scale $h$ and requiring $h z_{i+1}=z_i^2$ on private chains, forcing integrality of $z_0/h$ when $h\ne0$. Four squares certify avoidance of each forbidden prefix.

Use the set
$$
 S=(B\times\{0\})\ \cup\
 \bigcup_{R(i,j)}\mathbb Z\, p_j(1-3i,3).
$$
This set is analytic and closed under integer multiples. A pair $(a,b)$ of degrees contributes $a+tb$ on the marked class. The first part supplies $B$. Each other contribution is
$$
 k p_j(1+3(t-i)),\qquad k\in\mathbb Z.
$$
If its absolute value is prime, it equals $p_j$, $|k|=1$ and $1+3(t-i)=\pm1$. Reduction modulo three forces the positive sign, so $t=i$. Both signs occur there. No contribution has absolute value one. This proves (1). Parallel copies of the two cores joined by tubes give the required spheres. Subtract consecutive classes to check unimodularity. Every compact set lies in a larger stage modelled by a wedge of spheres carrying the initial generators, where arbitrary degrees on $P,Q$ extend. $\square$

An identical algebraic argument works for computably enumerable $R$ on a closed simply connected stably parallelizable six-manifold with free homology and $H_3=0$, using [the integral classification in this collection](RestrictionSpectra.md). This compact version uses the Diophantine definition of the integers in the rationals as an external hypothesis, as in [Bhargava and Burungale, Theorem A](https://arxiv.org/abs/2611.16130). Only the open case asserts universality of one manifold over arbitrary input relations by changing the pair, and invisibility on compact pieces. In the closed case one may fix one manifold and one pair for a universal computably enumerable relation.

## 2. What remains unchanged

Each $D_t$ misses both units. Yet each maps onto every finite quotient of $\mathbb Z$. For any residue modulo $m>0$ choose a representative $h>1$ and use $h(1+m)$. The integer span is $\mathbb Z$ by degrees four and nine. After localization of the target inverting any prime $p$, degree one follows by composing a degree $p^2$ realization with the inverse of the localized degree $p^2$ map. At the localization at $p$ use another prime. Natural density in symmetric intervals is one since the primes have density zero.

All variation can be confined to any computable infinite subsequence of primes by replacing $p_j$ by that subsequence. In particular its $j$th member can exceed any prescribed computable function of $j$.

## 3. Exact complexity of comparison

Let $H$ denote the set of indices of recursive trees with an infinite branch, using a uniform enumeration by forbidden prefixes. This is complete for analytic subsets of the integers by the tree description. Use for $R(t,j)$ a universal analytic relation, with effective indices for sections given by programs enumerating forbidden prefixes on input $j$. Membership in $D_t$ is then analytic-complete, even at a single fixed prime with $t$ varying.

**Comparison theorem.** For this one fixed manifold and pair, each of the predicates $D_s\subseteq D_t$ and $D_s=D_t$ is complete under computable many-one reductions for complements of sets computably enumerable relative to $H$. These are also upper bounds whenever degree membership is uniformly analytic. In particular comparison has the Turing degree of the jump of $H$.

**Proof.** With oracle $H$ enumerate integer degrees until one witnesses failure of the comparison. This proves the upper bounds. Conversely let a machine with oracle $H$ accept a set $E$. For input $x$ let $j$ range over proposed finite accepting computations, including their claimed oracle answers. Write $A(x,j)$ for syntactic correctness and truth of every positive answer, and $C(x,j)$ for the assertion that at least one negative answer is false. Both predicates are analytic. For $A$ put finitely many branch witnesses in parallel. For $C$ guess a negative query and supply its branch. Then
$$
 x\in E\iff\exists j\ [A(x,j)\land\neg C(x,j)] .
$$
Compute indices for the sections $A(x,\cdot)$ and $(A\land C)(x,\cdot)$ by inserting $x$ in the corresponding programs. The second spectrum is contained in the first. By (1) equality, or inclusion in the opposite direction, holds exactly for $x\notin E$. This proves completeness. $\square$

The closed version has the corresponding $\Pi^0_2$-complete comparison for one affine family under the stated arithmetic hypothesis. Degree membership is computably enumerable by simplicial approximation. The same proof takes $H$ to be the ordinary halting set and uses universal computably enumerable sections.

Finally every analytic quasiorder on the natural numbers embeds after quotienting by mutual comparability into inclusion of spectra on the fixed universal open family. Send $x$ to the index of its principal lower set $\{j:j\preceq x\}$. Transitivity gives inclusion for comparable pairs and reflexivity reads the relation back by testing $j=x$. In particular the whole inclusion structure can be realized while every compact stage and every finite residue observation stays constant.

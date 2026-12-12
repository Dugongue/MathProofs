# Recovering all maximal abelian translates through a point by a finite progression test

Let $A\to T$ be a projective family of abelian varieties in characteristic zero with the group operations given, and $Y$ a relatively closed subset. Take finite algebraic input over a number field. For a geometric point $x\in Y_t$ set
$$
D_N(x)=\{v\in A_t\mid x+jv\in Y_t\text{ for }0\le j\le N\}.
$$

**Unconditional geometric theorem.** One can compute a single $N$ valid in every fiber and at every point such that the geometric irreducible components of $D_N(x)$ **containing zero** are precisely the maximal abelian subvarieties $H$ with $x+H\subseteq Y_t$. Include the trivial subgroup if it is maximal. There is also a computable $L$ such that $x$ belongs to a positive-dimensional abelian translate contained in $Y_t$ exactly when a progression of $L$ pairwise distinct points beginning at $x$ lies in $Y_t$. All these tests are geometric. The steps need not be rational over the field of definition of $x$.

**Conditional arithmetic consequence.** Under [OpenAI's effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex) there is a computable bound depending only on the family and $d$ for the number of $F$-points of $Y_t$ **failing** the long progression test, for each $t\in T(F)$ and each number field $F$ of degree at most $d$ containing the coefficient field. This uses no rank input.

For comparison [the December 2026 work on isolated points on curves, Theorem 1.1](https://hexagonmath.org/pdf/2612.00905v2#page=2) already states uniform counts and covering results in symmetric powers. Our distinction here is the finite geometric test in an arbitrary given abelian family, including extraction of *all* the maximal directions at the point. Geometric failure of a translate test need not coincide with isolation defined using positive Mordell–Weil rank.

## Finding the stopping time

On the space of triples $(t,x,v)$ consider the closed sets imposing the first $N+1$ conditions. They form a descending chain on a Noetherian space. Compute successive sets and test equality of supports by elimination. The first equality between steps $N$ and $N+1$ certifies permanence. In fact $(x,v)\mapsto(x+v,v)$ then preserves the step-$N$ set, so iteration supplies all later terms. This argument works before specialization, hence one stopping time works uniformly.

Write $D=D_N(x)$ in a geometric fiber. It contains zero and is preserved by multiplication by every positive integer. Each component $V$ through zero is an abelian subvariety. Here are details including the possibility of components of different dimensions.

Proceed by decreasing dimension among components through zero. For $n>0$ the image $[n]V$ is irreducible, contains zero and has dimension $\dim V$ by finiteness. If it lies in a component $H$ of larger dimension, then $H$ is already a subgroup by induction. The image of $V$ in $A_t/H$ lies in the finite $n$-torsion and contains zero, forcing $V\subseteq H$, impossible. Thus $[n]V$ itself is a component. Only finitely many such images occur.

For a fixed symmetric ample bundle let $r=\dim V$ and let $B$ be its translation stabilizer, meaning the stabilizer of $V$. By the degree formula for multiplication,
$$
n^{2r}\deg V=|B\cap A_t[n]|\,\deg([n]V).
$$
Indeed pullback of the polarization multiplies its numerical class by $n^2$. The generic degree of the restricted map counts the stabilizing torsion translations since each other torsion translation meets $V$ only on a proper closed subset after translation back. If $\dim B=b$, the torsion count is at most $|\pi_0(B)|n^{2b}$. The degrees on the right are bounded by the finite image list, so $b=r$. Since $0\in V$, the identity component of $B$ lies in $V$ and must equal it.

Conversely every abelian subvariety giving a translate through $x$ lies in $D$, and by irreducibility lies in one of the components through zero. This proves the recovery assertion.

## A single length with distinct terms

Compute an upper bound $C$ on the numbers of geometric components of the fibers $D$, by Bézout on projective equation charts after stratification. If the only component through zero is the origin, $D$ is finite. Indeed for any $v\in D$ all positive multiples lie in $D$. A nontorsion $v$ would give a positive-dimensional subgroup through zero by Zariski closure. To see this, the closures of the positive tails are translates, and stabilize by Noetherianity, so the closure contains the whole cyclic subgroup. If $D$ were positive-dimensional it would contain a nontorsion complex point, as the torsion set is countable. This reasoning can be made over the complex numbers by embedding a finitely generated field of definition and extending algebraic closures. Thus in this case $|D|\le C$.

Take $L>\max(C,N+1)$. A progression of $L$ distinct points forces its step into $D$, so the first $L$ multiples starting with zero are distinct members of $D$. This is impossible in the finite case. Conversely any positive-dimensional direction contains elements of order greater than $L$, giving the required progression. In particular the distinguished locus of points failing the progression test is effectively constructible by projection.

## Uniform counting of the failures

We use [the effective family lemma in the uniform Mordell proof, §2](../ComputableUniformMordellBoundAtBoundedFieldDegree/). The following version for constructible subsets is useful. Let $U$ be a constructible part of a projective family $Z$ over a fixed number field. Require that every positive-dimensional integral subvariety of a geometric fiber **meeting $U$** be of general type. Then the same procedure bounds the number of rational points in $U$ per rational parameter.

Indeed stratify the base as in that proof and carry the constructible restriction along in both inductions. Discard irreducible fibers disjoint from it, a constructible test. On every remaining irreducible family of positive fiber dimension the fibers themselves are of general type, so the fibered power argument applies unchanged. In the interpolation step use $S=U_t(k)$ in place of the entire rational point set. The resulting hypersurface sections inherit the promise on meeting $U$. In the reducible case keep the same bounded-degree subfamilies with the inherited restriction and discard empty intersections. Thus both inductions terminate with the same dimension decreases.

Apply this to the progression failures. A positive-dimensional integral subvariety meeting them has finite stabilizer, since a positive-dimensional stabilizer supplies a translate through every point. By [the general type criterion for subvarieties of abelian varieties](https://www.numdam.org/item/CM_1994__90_1_37_0/) it is of general type.

For varying fields use the primitive element and Segre construction in [§3 of the same uniform Mordell proof](../ComputableUniformMordellBoundAtBoundedFieldDegree/), with the given equations and constructible tests in place of curve equations. In more detail, for each allowed field degree encode the field by a monic separable polynomial, and the parameters and coefficient field embedding by power-basis coordinates. Work on affine parameter charts and impose the defining relations at each root. Over the ordered roots encode tuples of points by the coefficients of the product of linear forms with Vandermonde variables as there. This is a Segre embedding after linear change, invariant under simultaneous reordering. Eliminate the root variables. The geometric fibers are products of the conjugate closed sets with the constructible restriction required in every coordinate. Rational points over the original field inject into rational tuples in this encoding over $\mathbb Q$.

A positive-dimensional subvariety of that product meeting the restriction still has finite stabilizer inside the product abelian variety. Otherwise projection of its connected stabilizer to some factor would have positive dimension and give a forbidden translate through the corresponding coordinate. The same general type criterion therefore applies. Taking the maximum of the family bounds over the finitely many field degrees proves the claim.

# Enumerable positive tests in transcendence degree one

**Theorem.** There is a directed family of fields $K_J$, indexed by arbitrary subsets of the positive integers, with the following properties.

* Each $K_J$ has transcendence degree one over $\mathbb Q$, with algebraic constants exactly $\mathbb Q$. All are contained in one elementary abelian two-extension of $\mathbb Q(t)$. For finite $J$ these are uniformly computable function fields of smooth projective geometrically integral curves.
* The existential predicates with rational coefficients on this family are exactly the tests
$$
                 \exists I\in\mathcal W\quad I\subseteq J,               \tag{1}
$$
where $\mathcal W$ is any computably enumerable family of finite sets. There is no bound on the size of $I$. Field embeddability is exactly inclusion of index sets.
* Each test is realized by any one of the following alternatives. One may ask for representability of a simple rank-three matroid having at most three points on a line and at most six three-point lines through a point. One may instead ask for the lower of two consecutive ranks of a rational three-way tensor, the lower of two consecutive ranks of an absolutely irreducible concise rational cubic, or the lower of two consecutive multiplication costs of a commutative local algebra with radical cube zero. For the cubic and the algebra the ordinary and symmetric versions give the same values, counting weighted cubes for symmetric cubic rank. For the tensor, attainment of the first flattening bound at any positive power is the test.
* The constructed tests, including those in the previous assertion, give a common answer independent of $\mathcal W$ over every algebraic extension of $\mathbb Q$ and every extension of any completion of $\mathbb Q$. In the tensor, cubic and algebra versions one fixed format and threshold per model suffice, with the program index entering only one tensor entry, one cubic coefficient or one product in the algebra.

Thus even testing only function fields of curves suffices for $\Pi^0_2$-complete comparison on this specified family. It suffices even to use singleton indices, whose curves all have genus five.

The [earlier construction](../ExactRankAndFieldTests/Tower39.md) used one independent conic variable per index, so the transcendence degree increased with $|J|$. We impose all the conic conditions using the same function $t$. Ramification at a fresh prime excludes unwanted maps to the elliptic curve and the curve of parameters. A separate ordering argument keeps the tests indistinguishable over algebraic and completed constants. We use [Yangcheng Li, Comparing Rank-Three Matroid Representability over All Fields](https://hexagonmath.org/2612.12145v1), especially Lemmas 2.1, 2.2, 3.1, 3.2 and Proposition 6.1, as preprint inputs.

## 1. The tower of curves

Put
$$
 h=3t^6+21845,\qquad f=t^3+t+1,\qquad g_i=(t-i)^2-2.
$$
Write $C$ for the smooth projective curve $y^2=h$, $F=\mathbb Q(C)$ and $E$ for $Y^2=f(X)$. The branch sets of the double covers given by $h,f,g_i$ are disjoint, including at infinity. Indeed only $f$ has odd degree, the $g_i$ have distinct disjoint real quadratic root pairs, $f$ is irreducible over $\mathbb Q$, $h$ has no real roots and $f$ has a real root.

Choose primes $p_i>257$ recursively with
$$
 p_i\equiv 13\pmod {24},\qquad p_i\equiv1\pmod{p_j}\quad(j<i).
$$
Exclude the primes of bad reduction for $E,C$ and the primes dividing the leading coefficient or discriminant of either $hf\prod_{j\le i}g_j$ or $h f(-t)\prod_{j\le i}g_j$. Take the first eligible prime larger than all previous ones, possible by Dirichlet's theorem. Thus $3$ and all the other $p_j$ are squares modulo $p_i$ by reciprocity, but $2$ is not.

For finite $J$ put
$$
           K_J=F\big(\sqrt{p_j g_j}:j\in J\big).
$$
For infinite $J$ take the union over finite subsets. We work in one algebraic closure. Geometric square-class independence follows from the disjoint branch sets. This gives regularity and presentations of the stated kind by taking smooth projective models. The same applies on adding $\sqrt f$. For singleton $J$ the double cover of $C$ branches at four simple points, giving genus five by Riemann–Hurwitz.

At infinity on $C$ the uniformizer $s=1/t$ has residue field $\mathbb Q(\sqrt3)$ by using $y/t^3$. Since $s^2g_j$ has residue one, the valuation extends unramified to $K_J$ with residue
$$
                   k_J=\mathbb Q(\sqrt3,\sqrt{p_j}:j\in J).
$$
Indeed the residue degrees already account for the whole degree at each finite stage by square-class independence. These fields are formally real. We can order $K_J$ with $t$ positive infinite by embedding into $k_J((s))$ using the power series roots.

## 2. Control of maps

For finite $J$ let $D$ denote the smooth curve for $K_J$ or for $K_J(\sqrt f)$. Every rational map defined over $\mathbb Q$ from $D$ to $E$ or $C$ factors through the subcover obtained by dropping all $\sqrt{p_jg_j}$.

To verify this, the nontrivial characters of the multiquadratic group correspond to double covers $D_\chi$ with radicand a nonempty subproduct of the defining factors. Pullbacks of the Jacobians of these covers generate $\operatorname{Jac}(D)$ up to isogeny. Indeed the invariant differentials for the kernel of a character descend to its quotient curve, by regularity of descended differentials in characteristic zero. The trivial component vanishes since the base has genus zero, so this accounts for each character space by the corresponding quotient. Equivalently the combined map to the quotient Jacobians by pushforward has isomorphic pullback on regular differentials, and one can dualize.

If a character involves some new index, take the largest such $i$. Its radicand is $p_i H$, where $H$ has unit leading coefficient and squarefree reduction at $p_i$ by construction.
 The smooth curve for $H$ therefore has good reduction there, as is seen on the ordinary and reciprocal charts including the possible simple branch at infinity. Its Jacobian has good reduction as well. On the rational $\ell$-adic Tate module for $\ell\ne p_i$, inertia acts trivially on this Jacobian and on those of the target curves, by the good reduction implication of the Néron–Ogg–Shafarevich criterion. But on $\operatorname{Jac}(D_\chi)$ some inertia element acts as minus the identity, since the quadratic twist by $p_i$ is ramified and the double-cover involution acts by negation on the Jacobian. Hence every rational homomorphism from this factor to either target Jacobian vanishes, by faithfulness of Tate modules in characteristic zero.

Consequently any map to a target curve induces a homomorphism on Jacobians invariant under each new involution. The difference of the map and its transform, after an Abel embedding of the target over the algebraic closure, is constant because its induced homomorphism vanishes. The involution has a geometric fixed point at its own branch locus. Evaluating there makes this constant zero. Injectivity of the Abel embedding proves invariance of the map itself and gives the asserted descent.

In particular $E(K_J)=E(\mathbb Q)$ by Li's Lemma 3.1 on $F$. For the twist $f(t)Y^2=f(X)$ we also have precisely the cyclic group generated by $\gamma=(t,1)$. Indeed untwist over $K_J(\sqrt f)$, apply the descent just proved and twist back over $F$, where Li gives the claim. Finally any point of $C$ over $K_J$ comes from an automorphism of $C$. It descends to $F$, cannot be constant since $C(\mathbb Q)=\varnothing$, and is an automorphism by Riemann–Hurwitz.

Every such rational automorphism sends $t$ to $\pm t$. It acts on the canonical line of this genus-two hyperelliptic curve by a rational Möbius transformation preserving the six branch points. They form a regular hexagon in the complex plane.
 The transformation preserves their circle and hence the cyclic order up to reversal. Thus on the line it equals a rotation $t\mapsto \zeta t$ or a reversal $t\mapsto c/t$, since these realize all dihedral permutations and three points determine a Möbius transformation. Rationality forces $\zeta=\pm1$ in the first case and excludes the second since $|c|=(21845/3)^{1/3}$ is irrational.

We will therefore also need the twist assertion in the coordinate $t'=-t$. The same descent works with $f(-t)$ in place of $f$, by the second discriminant exclusion and the same branch argument. Li's assertion on $F$ transfers by the automorphism $t\mapsto -t$. Thus the group over $K_J$ is again precisely the prescribed cyclic group in this coordinate. No lifting of the automorphism to the full tower is required.

## 3. Reading a finite subset

Work first over finite $J$. In either coordinate $t'=\pm t$ the elliptic group data of Li apply. Order the field with $t'$ positive infinite using $1/t'$ as positive infinitesimal. Li's test on a field element $z$ is
$$
        \exists a,b,w_1,\ldots,w_5\quad
       b^2=f(a),\qquad (a-t')z^2+2=\sum_{\nu=1}^5w_\nu^2 .
$$
It implies $z$ has zero residue and is regular at infinity, since $a$ is rational and otherwise the left side has negative odd order, impossible over the formally real residue field. Conversely if $z$ is in $\mathbb Q(t')$ and regular with zero residue, the test succeeds already in $\mathbb Q(t')$ by Li's five-squares argument. This suffices for the integer interpretation of Li's Lemma 3.2, since its multiplication test uses only such rational functions regular at infinity.

For $I$ finite put $P_I=\prod_{i\in I}p_i$. Use the integer Diophantine representation theorem to require that the interpreted integer $m$ belong to the enumerable set $\{P_I:I\in\mathcal W\}$. As in Li (3.1), the twist point $[m]\gamma$ in the chosen coordinate has reading $u_m=X/(t'Y)$ regular at infinity with residue $m$, with zero reading at the group origin. Ask for a field variable $x$ passing the test above on $u_m-x$, and for a point on
$$
                      X^2-2Y^2=xZ^2 .
$$
Thus $x$ is a unit at infinity with residue $P_I$. Reduction of primitive projective coordinates gives a point over $k_J$ on the conic of coefficient $P_I$.

If $i\in I\setminus J$, then $k_J$ embeds in $\mathbb Q_{p_i}$ by our prime conditions and Hensel lifting. At that prime $2$ is a nonsquare unit, so a nonzero norm from adjoining its square root has even valuation, whereas $P_I$ has valuation one. This contradiction forces $I\subseteq J$. Conversely if $I\subseteq J$ take $x=P_I$. This passes the reading test, and every $p_i$ for $i\in I$ is a norm over $K_J$ by
$$
              p_i=\frac{(\sqrt{p_i g_i})^2}{(t-i)^2-2}.
$$
Indeed the numerator is a square and the denominator is itself a norm. Multiplication gives the required point.

## 4. Removing parameters and controlling other fields

Existentially choose a point on the affine chart of $C$ and take its first coordinate as $t'$. By §2 only the two checked coordinates occur on the tower, and either gives exactly (1). Add the following disjunction to the whole test, permitting success also whenever one of these holds.

* $2$ or $3$ is a square, or $-1$ is a sum of four squares.
* There are an affine point $(t',y')$ of $C$ and an affine point $(a,b)$ of $E$ such that $a-t'$ is a sum of four squares.

Neither occurs over $K_J$: its algebraic constants are rational, it is ordered, and for each candidate $t'$ one can choose an ordering with $t'>a$ for every rational $a$. Over any extension of a completion the first alternative holds by the real square root or the local four-square theorem for $-1$ (equivalently isotropy of the five-square form over each finite completion). Over algebraic extensions the answer is exactly the first alternative or existence of an affine point of $C$. Indeed for such a point take $a$ from $E(\mathbb Q)$ greater than every real conjugate of $t'$, possible by Li's Lemma 3.1. The difference is totally positive in the number field generated by the coordinates, hence a sum of four squares by Hasse–Minkowski. This proves agreement without any Brauer-kernel assertion about the covering curves.

Every completion of any tower field at a nontrivial absolute value passes the test. Nontrivial restriction to the constants gives the first alternative. Otherwise restriction to $F$ is still nontrivial by algebraicity and comes from a closed point. At infinity $3$ is a square by Hensel lifting. Else choose $a$ above all real conjugates of the residue of $t$ and distinct from it, express the nonzero residue of $a-t$ as four squares as above, and lift by Hensel at a nonzero coordinate. This gives the second alternative using the generic point of $C$.

## 5. Consequences

Finite systems and their witnesses commute with the directed unions here. Conversely every existential predicate with rational coefficients is enumerable on finite subsets using the explicit multiquadratic presentations. This proves the asserted classification. The singleton predicates force inclusion under any field embedding, and inclusion gives the obvious embedding.

Use [the transfer arguments](../ExactRankAndFieldTests/Tower39.md) for all the stated models, with Li's Proposition 6.1 for the matroids, [product slices](../ArithmeticRankAndLocalDimension/Pencil38.md) for tensors and [the additive rank transfer](../ExactRankAndFieldTests/Algebra39.md) for cubics and algebras. All fields being tested are infinite of characteristic zero. A universal enumerable relation with a program code keeps the formula size fixed. To pin the code $e$ impose the reading test on $u_{\rm code}-e$, exact on these rational functions in either coordinate. The added disjunction remains independent of the code. This gives the one-coefficient assertion as in the transfer arguments.

For comparison on all indices it suffices to check all finite indices. Inclusion and equality are therefore $\Pi^0_2$ predicates by uniform enumerability. For hardness compare the nonempty-set test with the test of intersecting a program's domain, using the former on the left for inclusion. On either all subsets or only singletons this decides totality.

By [the local lifting theorem](Transfer40.md) the same conclusions about two consecutive costs, one varying coefficient and local solubility hold for ordinary rank and weighted Waring rank of concise absolutely irreducible forms of every fixed degree at least three. In particular a fixed form over the rationals can give a complete computably enumerable lower-rank problem on the genus-five function fields while admitting lower-rank lists over every completion of every one of them.

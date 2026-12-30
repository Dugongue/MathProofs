# A rationality criterion after passage to the maximal rationally connected base

Write $K=K_0(\operatorname{Var}_{\mathbb C})/(\mathbb L)$, where $\mathbb L$ is the affine line. Let $\mathcal B$ be the multiplicative monoid of birational classes of connected smooth projective non-uniruled complex varieties, including a point. Write $e_B$ for the basis elements of the monoid ring $\mathbb Z[\mathcal B]$. For an integral variety $V$ let $b(V)$ denote the birational class of the base of the maximal rationally connected fibration of a smooth projective model, and put $r(V)=\dim b(V)$.

There are maps of normalized pre-lambda rings
$$
 K\xrightarrow{\ \mu\ }\mathbb Z[\mathcal B]
 \xrightarrow{\ \iota\ }K,\qquad
 \mu\iota=\operatorname{id},
$$
where $\mu([V])=e_{b(V)}$ for connected smooth projective $V$ and $\iota(e_B)=[B]$ for a smooth projective representative. The target operations are specified in §2.

**Criterion.** For a connected smooth projective $V$ put
$$
 A_n=\mu([\operatorname{Sym}^n V]),\qquad
 Z^\mu_V(t)=\sum_{n\ge0} A_n t^n .
$$
The following conditions are equivalent.

1. $r(V)\ge2$.
2. The numbers $r(\operatorname{Sym}^n V)$ are unbounded.
3. The element $\mu([V])$ freely generates a normalized pre-lambda subring of $\mathbb Z[\mathcal B]$.
4. The elements $A_n$ for $n\ge1$ are algebraically independent over $\mathbb Z$.
5. The series $Z^\mu_V$ is differentially transcendental over $\mathbb Q(t)$.
6. The series $Z^\mu_V$ is irrational over the monoid ring, meaning that it has no expression $P(t)/Q(t)$ with polynomial numerator and denominator over this ring and $Q(0)$ a unit.

In condition 5 polynomial relations among jets are tested in $(\mathbb Q\otimes_{\mathbb Z}\mathbb Z[\mathcal B])((t))$. In the free case the same differential conclusion holds over the rational function field in $t$ with constants the fraction field of the free subring. We use no fraction field for the whole monoid ring.

## 1. The measure and its section

The [stable birational theorem of Larsen and Lunts](https://arxiv.org/abs/math/0110255) identifies $K$ with the integral monoid ring on stable birational classes of connected smooth projectives. The [maximal rationally connected fibration and the theorem of Graber, Harris and Starr, Corollaries 1.3–1.4](https://arxiv.org/pdf/math/0109220#page=2) have three consequences used here.

* The base of the maximal rationally connected fibration is non-uniruled. A dominant rational map with rationally connected general fibre and non-uniruled base realizes that base up to birational equivalence. Indeed a rational curve through a very general point cannot project to a nonconstant rational curve through a very general point of the base.
* Taking a product multiplies the bases. The product fibres are rationally connected and the product of non-uniruled bases is non-uniruled by projection to its factors. In particular multiplying by a projective space does not change the base.
* A dominant rational map with rationally connected general fibre preserves the base, even when the target itself is uniruled. Compose with the maximal rationally connected fibration of the target. The general fibre of the composite is rationally connected by the cited composition theorem. One can take smooth projective models resolving the maps and work over dense opens of the bases.

Thus the assignment on smooth projective generators gives a ring map $\mu$. Every non-uniruled variety is its own base up to birational equivalence. This proves the section assertion for rings.

The kernel is generated already as an additive group by differences $[V]-[B]$ for maximal rationally connected fibrations of connected smooth projectives, taking a smooth projective base model. Indeed subtract $\iota\mu$ of a linear combination of generators. Equivalently this is the universal quotient of $K$ identifying smooth projective source and target for every dominant rational map with rationally connected general fibre.

## 2. Compatibility with the symmetric operations

Use the symmetric convention $\sigma_t(x)=1+xt+\cdots$ taking addition to multiplication and satisfying $\sigma_t(1)=(1-t)^{-1}$. On $K$ the usual symmetric operations descend modulo the affine line by [the affine-line calculation](../FreeSymmetricOperations/README.md). In particular for a smooth projective input the coefficient of degree $n$ is the class of its actual symmetric power and agrees modulo $\mathbb L$ with any smooth projective model of that power by [Shein, Theorem 1.4](https://arxiv.org/pdf/2508.15065).

Put
$$
 \sigma_t(e_B)=1+\sum_{n\ge1}e_{b(\operatorname{Sym}^n B)}t^n
$$
on the monoid basis and extend to integral linear combinations by products and integer powers of series. Birational inputs have birational symmetric powers by using an isomorphic dense open. This defines a normalized pre-lambda structure, including the specified value on a point.

For connected smooth projective $V$ and $B$ representing $b(V)$ one has
$$
 b(\operatorname{Sym}^n V)=b(\operatorname{Sym}^n B).
$$
When $\dim B>0$, over distinct general points of $B$ the fibre on symmetric powers becomes a product of the original general fibres after ordering that tuple. Hence it is rationally connected. For a point base the symmetric power of a rationally connected variety is rationally connected by dominance from its Cartesian power. These arguments can be made on smooth projective models. The third observation in §1 now proves the equality. Shein's comparison proves compatibility of $\mu$ with $\sigma_t$ on the smooth projective generators and additivity gives compatibility everywhere.

To see that the section $\iota$ is also compatible, it suffices to prove that every symmetric power of a non-uniruled $B$ is stably birational to its maximal rationally connected base. For dimension at least two this symmetric power has a non-uniruled smooth model. Indeed $K_B$ is pseudo-effective by [Boucksom, Demailly, Păun and Peternell](https://arxiv.org/abs/math/0405285). The ordering map is étale in codimension one, and the quotient has canonical singularities since a cycle of length $l$ contributes $\dim(B)(l-1)/2$ to the age. Pseudo-effectivity descends from the product by finite pushforward and persists on resolution by nonnegative discrepancies. Applying the same pseudo-effectivity theorem proves the assertion. This also works for quotients by arbitrary permutation subgroups. A point base gives a point.

For a curve $C$ of genus $g\ge1$, write $W_n$ for the image of the degree-$n$ Abel map, translated into the Jacobian. Any subvariety of an abelian variety is non-uniruled since there are no nonconstant maps from a rational curve into an abelian variety. For $n\le g$ a general effective divisor has exactly one section up to scalar. Indeed choose its points successively to impose independent conditions on canonical forms and use Riemann–Roch. Thus $\operatorname{Sym}^n C$ is birational to $W_n$. For $n\ge g$ the map is surjective by Riemann–Roch and the generic line bundle is nonspecial. The general fibre is a projective space of dimension $n-g$, already split over the function field because a point on $C$ gives a normalized Poincaré bundle. Thus the symmetric power is birational to $\operatorname{Jac}(C)\times\mathbb P^{n-g}$. These descriptions agree at $n=g$. This establishes the required stable birationality and finishes the proof of compatibility for $\iota$.

## 3. The dimension cutoff and freeness

Writing $r=r(V)$, the preceding proof gives for every $n\ge1$
$$
 r(\operatorname{Sym}^n V)=
 \begin{cases}
 0 & r=0,\\
 \min(n,g) & r=1,\quad b(V)\text{ a curve of genus }g,\\
 nr & r\ge2.
 \end{cases}
$$
For $r=0$ all the $A_n$ equal one. For $r=1$ they equal $e_{\operatorname{Jac}(C)}$ for all $n\ge g$. In both cases the series is a polynomial plus a constant multiple of a geometric tail. In particular it is rational, its coefficients are dependent and the generator cannot be free. Its derivatives satisfy a nonzero linear differential equation over $\mathbb Q(t)$ since multiplying by $1-t$ gives a polynomial annihilated by sufficiently many differentiations.

Suppose $r\ge2$. On a smooth projective representative $B$ of $b(V)$ the free normalized pre-lambda theorem holds in $K$. In dimensions at least three this is [the mixed tensor theorem](../NonUniruledOperations/README.md). In dimension two the classification of smooth projective surfaces gives the three cases of [general type](../GeneralTypeOperations/README.md), [Kodaira dimension one](../EllipticSurfaceOperations/README.md) and [torsion canonical class on the minimal model](../TorsionSurfaceOperations/README.md). The non-uniruled hypothesis excludes ruled surfaces. All the cited conclusions concern a single generator.

Since $\iota$ is injective and respects the operations, freeness of $[B]=\iota\mu([V])$ gives freeness of $\mu([V])$. In particular the single symmetric operations of positive degrees are distinct polynomial variables, so their classes are algebraically independent. The same implication by $\mu$ gives freeness of $[V]$ before taking the base and even before reducing modulo $\mathbb L$.

## 4. Rationality and differential equations

In the free case apply the [differential criterion for normalized pre-lambda rings, §6](../CycleIndexForests/README.md) to the one input $e_B$. It is independent modulo integers since $B$ has positive dimension. This proves differential transcendence over the indicated coefficient field. More generally the same argument applies to a finite family of inputs in the free subring and gives joint differential algebraic independence exactly for lists additively independent modulo integers.

For irrationality over the full monoid ring one should also exclude denominators with coefficients outside the free subring. In fact independence of the $A_n$ for positive $n$ gives a direct obstruction. A relation $Q(t)Z^\mu_V(t)=P(t)$ with $Q(0)$ a unit implies a fixed linear recurrence on a tail. Taking a sufficiently late Hankel matrix
$$
 (A_{M+i+j})_{0\le i,j\le s},\qquad s=\deg Q,
$$
its last column is a linear combination of earlier columns by solving the recurrence for the latest coefficient. This forces zero determinant, also for $s=0$ when the tail vanishes. Yet the determinant is a nonzero polynomial in the independent variables. The identity permutation contributes the monomial $\prod_{i=0}^s A_{M+2i}$ uniquely, since the lowest index forces the first row and column to pair, and induction applies to the remaining submatrix. This proves the criterion.

The equivalences concern the measure $\mu$. The dimension-zero and dimension-one cases assert eventual stabilization only after applying it. Passing to the maximal rationally connected base can discard stable birational information carried by the fibres.

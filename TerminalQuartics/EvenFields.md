# Approximation and a parity dichotomy for configurations

Let $X=I_k(b)$ be any fibre of the [normal incidence construction](../IntegralExtensions/README.md) over the good open at a rational parameter. Enlarge the common auxiliary block length $R$ once as below. Let $V$ be any smooth proper resolution of $X$.

**Theorem.** Over every totally imaginary number field, rational points in the smooth locus of $X$ approximate arbitrary local points of $X$ at any finitely many places, including singular local targets. The same weak approximation assertion holds for $V$.

Over $\mathbb Q$ let $P$ be the smooth locus of $X$ or the resolution $V$. The configuration space $U_N(P)$ of unordered $N$ distinct geometric points has rational points exactly for even $N$. In those degrees it has weak approximation and the Hilbert property on every nonempty open. In every finite list of prescribed nonempty local open sets one can require a single closed point of degree $N$ with normal closure of group $S_N$ linearly disjoint from any given finite extension, avoiding an arbitrary thin subset simultaneously.

## 1. Approximation of incidence points

Use $D=2d$ as in the incidence construction and choose
$$
 R>(D-1)2^D
$$
in addition to all earlier conditions. Let $K$ be totally imaginary. For every $c\in K$ the affine equation
$$
 u_1^D+\cdots+u_R^D=c
$$
has weak approximation on the locus $u\ne0$. For $c\ne0$ homogenize with one more coordinate. This is a smooth diagonal hypersurface with local points everywhere supplied at infinity by the uniform isotropic tuple of [§6](../IntegralExtensions/README.md). The number-field weak approximation theorem of [Frei and Madritsch, Theorem 1.4](https://arxiv.org/abs/1412.6419) applies by our variable bound. Its application to the affine chart follows by approximation there. For a prescribed place a smooth point at infinity can also be perturbed into that chart by local density. For $c=0$ apply the same theorem to the smooth projective Fermat hypersurface on $R$ coordinates and then approximate the local scales independently by weak approximation in $K$. In this last step use a common affine chart with nonvanishing linear coordinate at all prescribed projective targets, choosing the linear functional by density.

Now take representatives $(x_v,U_v,W_v)$ of the prescribed local points, lifting the projective coordinates. In a zero auxiliary block insert an arbitrarily small nonzero multiple of the local isotropic tuple. This keeps its power sum zero and preserves the matrix equations. Thus we may suppose every block is nonzero. Set $M_v=A(b,x_v,U_v)$.

The triples $(x,M,W)$ with $MW=0$ form the total space of a vector bundle over a split Grassmannian. They have weak approximation by passing to a common dense affine chart, using local density of this chart on the smooth variety. Here the matrix coordinate belongs to the vector bundle of maps from the tautological quotient to the trivial rank-$n$ bundle. Approximate the triples $(x_v,M_v,W_v)$ by a $K$-triple. Recover $c_\alpha$ by writing
$$
 (M-\operatorname{diag}(h_i(b,x)))/\rho(b)=\sum_\alpha c_\alpha B_\alpha .
$$
These coefficients approximate the original local power sums. The power sum map on a nonzero block is a submersion by its derivative. Thus for sufficiently close choices, all prescribed blocks can be adjusted slightly to have exactly these sums locally. The preceding diagonal argument now gives simultaneous global choices in every block. This proves approximation by points of $X$ smooth by the full derivative test. On any smooth proper resolution, first move the local points into a common dense isomorphism open by smoothness. Approximate there and lift, which proves the first theorem.

## 2. Configurations

Over the real numbers $P$ has no points. Thus a real unordered configuration consists entirely of conjugate pairs, proving the obstruction in odd degrees. In even degrees local configurations exist everywhere by §6 of the incidence construction and smooth local coordinates, using conjugate pairs at infinity.

Fix local target configurations at finitely many places, including infinity, and choose a finite Galois extension containing the prescribed constants. At each specified place the configuration determines a degree-$N$ étale algebra. Realize these algebras as the completions of a single degree-$N$ field $K$ by Hilbert irreducibility with weak approximation on monic polynomials. Indeed choose at each place a separable defining polynomial for the algebra, taking distinct translates for repeated field factors. The local algebra type is open by stability of separable algebras. The generic ordering cover is geometrically integral by the independent root variables. Taking its product with the chosen constant extension and keeping the specialization integral enforces the full symmetric group jointly disjoint from the constants. At infinity the algebra is a product of complex fields, so $K$ is totally imaginary.

Use the chosen local identifications to read the targets as tuples of local points of $P_K$. By §1 a single $K$-point approximates them. Its conjugates are distinct by sufficiently close approximation at one place, since distinctness is open. Taking their unordered configuration proves weak approximation with the Galois and disjointness assertions, and the same argument works on nonempty opens.

For clarity, thin-set avoidance follows by adding local conditions before the polynomial specialization. Shrink to an open on which the finitely many covers defining the thin set are finite étale and remove any proper closed exceptions. This loses no prescribed local open by smoothness. An integral cover whose function field contains nontrivial algebraic constants has no rational lift on this normal open. For each remaining cover, geometric monodromy is transitive on the sheets, hence contains a derangement by the orbit-counting lemma. At a fresh sufficiently large prime splitting completely in the constant field of its Galois closure, impose reduction to a point with this Frobenius permutation. Such primes exist by Chebotarev and such reduced points exist by finite-field Chebotarev, equivalently by applying Lang–Weil to the corresponding twist of a geometric component of the Galois closure after spreading out. The twists have bounded complexity since the group and models are fixed. Smooth lifting gives a nonempty local open. No local point there lifts to the cover since finite maps are proper and a lift would give a fixed sheet in the residue field. These finitely many additional conditions exclude the thin set. This proves the theorem.
## Simultaneous versions

The same proof applies to a finite product of such $P$ over distinct parameters and levels, using one permutation on the points of the whole product. Weak approximation over $K$ holds factor by factor, and the real obstruction persists. One may require every projection to have distinct conjugates by shrinking to a dense open before prescribing local approximations. Thus all projections generate the same full degree-$N$ field.

There is also a compatible flag version for a fixed parameter. Prescribe ranks $1\le k_1<\cdots<k_t\le n$ and require each linear extension to be contained in the next. By the incidence description, the largest extension determines $(p,W)$ and the smaller ones form a partial flag inside $W$. This is a flag bundle over $I_{k_t}(b)$. Over its smooth base locus weak approximation follows by first approximating the base and then using the split flag variety in a bundle chart. More explicitly, move the finitely many base targets into a common dense trivialization open by smoothness and local density. The split flag variety has a dense affine cell, so has weak approximation there. The resulting smooth total space has no real points. Thus the same parity dichotomy, approximation and Galois conclusions hold for configurations of these flags.

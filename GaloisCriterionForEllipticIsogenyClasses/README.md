# Exactly which Galois extensions separate a field from an elliptic isogeny class

Let $E$ be a non-CM elliptic curve over a number field $F$. Let $K/F$ be any algebraic Galois extension inside $\overline{\mathbb Q}$. Write $T=O(j(E))$ for its geometric isogeny class in the complex $j$-line. Put

$$
F_{\rm tor}=F(E_{\rm tors}),\qquad
F_{\rm cyc}=F(\mu_\infty),\qquad
\psi(N)=N\prod_{\ell\mid N}(1+1/\ell).
$$

For $z\in T$ let $N(z)$ be the least isogeny degree from $E$ to a curve with invariant $z$.

**Arithmetic dichotomy.** The following conditions are equivalent, unconditionally.

1. $K\cap T$ is finite.
2. $[F_{\rm tor}\cap KF_{\rm cyc}:F_{\rm cyc}]$ is finite.
3. There is a constant $C$ such that every $z\in T$ satisfies

$$
\psi(N(z))/C\le [K(z):K]\le\psi(N(z)).
$$

Under these conditions equality on the right holds for every $N(z)$ prime to one fixed integer. If the conditions fail, there are arbitrarily large $N$ for which **all** $\psi(N)$ cyclic quotients of order $N$ have $j$-invariants in $K$.

**Logical criterion.** Assume [OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). Then the same conditions are equivalent to the following property in the complex field expanded by $K,T$.

Every definable relation on $K^m\times T^n$, even with complex parameters, is a finite union of rectangles definable separately on $K$ and on $T$ using algebraic polynomial traces. The property persists after adding arbitrary extra relations separately on either domain, allowing these in the corresponding factors.

For instance the criterion holds for every Galois extension of bounded derived length, including the maximal abelian extension. It fails for the maximal solvable extension. These results concern a single fixed non-CM curve. They require no uniform open image bound over varying curves.

## A normal subgroup of the adelic image

Write $G,H$ for the images of the absolute Galois groups of $F,K$ on the full Tate module of $E$. By [Serre's open image theorem, with explicit bounds due to Lombardo](https://arxiv.org/abs/1403.3813), $G$ is open in $\mathrm{GL}_2(\widehat{\mathbb Z})$. The closed subgroup $H$ is normal in $G$. The determinant is the cyclotomic character, so

$$
[F_{\rm tor}\cap KF_{\rm cyc}:F_{\rm cyc}]
=[G\cap\mathrm{SL}_2(\widehat{\mathbb Z}):H\cap\mathrm{SL}_2(\widehat{\mathbb Z})].
$$

Indeed $H\cap\mathrm{SL}_2$ is the image of the Galois group fixing $KF_{\rm cyc}$, since a lift of an element of $H$ of determinant one already fixes $F_{\rm cyc}$.

Every cyclic subgroup of order $N$ gives a point of $T$ with least degree $N$, and distinct such subgroups give different points. In fact the homomorphism group to a fixed isogenous elliptic curve is free of rank one. A nonprimitive multiple of its generator has kernel containing full prime torsion, whereas a primitive generator has cyclic kernel since otherwise it factors through multiplication by a prime. Thus the primitive maps are exactly the two signs of a least isogeny. The degrees $[K(z):K]$ count $H$-orbits on cyclic subgroups.

If condition 2 holds then $H\cap\mathrm{SL}_2(\widehat{\mathbb Z})$ is open in $\mathrm{SL}_2(\widehat{\mathbb Z})$. The latter acts transitively on the $\psi(N)$ primitive lines modulo $N$ by completing a primitive vector to a determinant-one basis. Its subgroup of index $C$ has each orbit of size at least $\psi(N)/C$. For $N$ prime to a level of a contained principal congruence subgroup the action remains transitive. This proves condition 3 and the equality claim. Condition 3 implies condition 1.

## Finiteness forces an open determinant-one image

For a prime $\ell$, write $H_\ell^0$ for the subgroup of $\mathrm{SL}_2(\mathbb Z_\ell)$ whose elements, extended by the identity at every other prime, lie in $H$. Define $G_\ell^0$ similarly. The latter is open in $\mathrm{SL}_2(\mathbb Z_\ell)$ and equals that group away from finitely many primes. If $A$ is the $\ell$-component of any element of $H$ and $g\in G_\ell^0$, then

$$
AgA^{-1}g^{-1}\in H_\ell^0 \tag{4}
$$

by normality. This localizes a commutator even when the original adelic image has dependencies between different primes.

If the projection of $H$ is scalar at some prime $\ell$, every cyclic subgroup of order $\ell^k$ is $H$-invariant for every $k$. If the reduction of $H$ is scalar modulo infinitely many primes, the same holds at all those prime levels. Each alternative gives the strong failure in the statement. Suppose neither occurs.

**At every prime**, $H_\ell^0$ is open in $\mathrm{SL}_2(\mathbb Z_\ell)$. Choose a nonscalar $A$ as in (4). The differential of the map $g\mapsto AgA^{-1}g^{-1}$ at the identity is $\operatorname{Ad}_A-1$ on $\mathfrak{sl}_2(\mathbb Q_\ell)$, nonzero since only scalars centralize this Lie algebra. The span of the conjugates of its image under $G_\ell^0$ is the whole Lie algebra. Indeed an invariant subspace for the open group is a Lie ideal by differentiating its action, and this Lie algebra is simple. Choose three independent vectors among these conjugate images. For each use the corresponding conjugate of the commutator map along $g=\exp(tX)$ for sufficiently small $t$. Their product in three independent parameters has invertible differential at zero. The $\ell$-adic inverse function theorem gives an identity neighborhood in its image. All values lie in $H_\ell^0$ by (4) and normality, as required.

**At all but finitely many primes**, $H_\ell^0=\mathrm{SL}_2(\mathbb Z_\ell)$. Take $\ell\ge5$ with $G_\ell^0$ full and some $A$ nonscalar modulo $\ell$. A commutator in (4) is noncentral modulo $\ell$. Otherwise conjugation by $\bar A$ would carry every element of $\mathrm{SL}_2(\mathbb F_\ell)$ to itself times a central sign. The signs form a character, trivial by perfectness, so $\bar A$ would centralize all elementary unipotents and be scalar. The reduction of $H_\ell^0$ is therefore a noncentral normal subgroup of $\mathrm{SL}_2(\mathbb F_\ell)$, hence the whole group by simplicity of $\mathrm{PSL}_2(\mathbb F_\ell)$ and perfectness.

Here is the lifting argument. For every $e\ge1$ take $g\equiv I+\ell^e X\bmod\ell^{e+1}$ in $\mathrm{SL}_2(\mathbb Z_\ell)$ for $X\in\mathfrak{sl}_2(\mathbb F_\ell)$. Such lifts exist by elementary unipotents and diagonal units. Formula (4) realizes $\operatorname{Ad}_{\bar A}X-X$ in the $e$th congruence quotient of $H_\ell^0$. These vectors and their conjugates span the entire trace-zero space. They are not all zero, and invariance under conjugation by elementary unipotents implies invariance under the corresponding Lie brackets by extracting the linear coefficient of a quadratic polynomial in the unipotent parameter. Hence their span is a nonzero Lie ideal, and $\mathfrak{sl}_2(\mathbb F_\ell)$ is simple for $\ell\ge5$. All congruence quotients are full. Closedness proves the lifting assertion.

The product of the $H_\ell^0$ lies in $H$ by closure of the finite-support products. It is open in $\mathrm{SL}_2(\widehat{\mathbb Z})$, proving condition 2 whenever the two scalar alternatives fail. This finishes the arithmetic equivalences and the failure assertion.

## The logical equivalence

If $K\cap T$ is infinite, the equality relation on $K\times T$ contains an infinite diagonal and cannot be a finite union of rectangles, since each nonempty rectangle in that relation is a singleton.

In the other direction condition 3 gives finiteness of $\{z\in T:[K(z):K]\le d\}$ for every $d$. This is the exact finiteness input for the [rectangle argument for arithmetic predicates](../OrthogonalityOfIsogenyClassesAndBoundedDegreePredicates/), now with relative degree over $K$. We give the substitution explicitly.

For a polynomial $P(x,y)$ with algebraic coefficients specialize $x\in K^m$. The zero set in the $y$ variables has geometric components of bounded degrees over fields of bounded relative degree over $K$. Conjugation permutes the bounded list of components, with the original coefficients costing a fixed finite extension. Append the anchor $j(E)$ to each component. At a point of $T^n$ the resulting tuple has special dimension one. A maximal subvariety through it of defect at most one is optimal. Fixing the non-CM anchor drops at least one dimension in its special closure, so the optimum must be a whole irreducible component of that anchor fiber. Its projection is a product of fixed coordinates in $T$ and free modular curves.

The assumed optimum bound controls their degrees and number uniformly in $x$. Projecting pairs of coordinates bounds all modular levels of free blocks. Conjugating the optima over the field of definition bounds the relative degrees over $K$ of the fixed coordinates. Condition 3 therefore leaves a **finite list independent of $x$** of possible products $V$. The trace of $P=0$ is the union of rectangles

$$
\{x\in K^m:P(x,\cdot)|_V=0\}\times(V\cap T^n)
$$

over that list. The first factor is polynomially definable by reduction modulo the ideal of $V$.

Both domains are countable. The finite-fiber elimination in the linked argument removes ordinary complex quantification using generic values and finite root sets, leaving quantifiers over the separate domains. It also handles arbitrary relations confined to each domain. Complex coefficients on algebraic arguments reduce to algebraic coefficients by expansion in a basis of their span over $\overline{\mathbb Q}$. Boolean operations and projection preserve finite unions of rectangles, proving the logical criterion.

## Two sides of the criterion

If $\operatorname{Gal}(K/F)$ is solvable of derived length at most $r$, $H$ contains the $r$th derived subgroup of $G$. At almost every prime its reduction contains $\mathrm{SL}_2(\mathbb F_\ell)$ by perfectness of that group. At every prime it contains a nontrivial local principal congruence subgroup, by starting with one in $G_\ell^0$ and applying [Lombardo, Lemma 3.3](https://arxiv.org/pdf/1403.3813#page=6) repeatedly. Neither scalar alternative occurs.

In the maximal solvable extension, all $2$-power torsion of $E$ is rational. Indeed $\mathrm{GL}_2(\mathbb Z/2^k\mathbb Z)$ is an extension of a subgroup of order six by a $2$-group, and is solvable. Thus every cyclic quotient of $2$-power order has invariant in that extension. This proves failure there.

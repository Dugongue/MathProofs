# Preserving incidence tests over infinite algebraic extensions

The [smooth extension theorem](../SmoothExtensions/README.md) realizes nested point tests by actual linear extensions on one smooth rational cubic. The following version includes infinite cyclotomic towers and, simultaneously, continuum many nonisomorphic infinite algebraic fields. No conjectural height estimate enters.

## Statement

Fix a projective base $B/\mathbb Q$, projective families $Y_1,\dots,Y_n\to B$, an integer $b\ge1$ and a finite list of pairs $(L,p)$ with $L/\mathbb Q$ finite abelian and $p$ an odd prime. Write $\mathbb Q_{\mathrm{cyc},p}$ for the cyclotomic $\mathbb Z_p$-extension of $\mathbb Q$.

There is a collection $\mathcal K$ of algebraic extensions of $\mathbb Q$ containing the following fields.

* The rationals and every $L\mathbb Q_{\mathrm{cyc},p}$ on the list. In particular choosing $L=\mathbb Q(\mu_p)$ includes $\mathbb Q(\mu_{p^\infty})$.
* Continuum many pairwise nonisomorphic infinite algebraic extensions of $\mathbb Q$, in each of which any fixed finite list of rational places chosen at the outset splits completely.

Use **one** cubic and family of marked linear spaces as in the smooth extension theorem. Its good open $U\subset B$ contains every real point and every $B(F)$ for every field $F$ embeddable in an extension of degree at most $b$ of some
$$
 K(t_\alpha\mid\alpha\in I),\qquad K\in\mathcal K,
$$
with algebraically independent variables of arbitrary cardinality. For every such $F$, every $u\in B(F)$ and every $1\le j\le n$, the scheme $I_j(u)$ of actual extensions by $j$ dimensions satisfies
$$
 I_j(u)(F)\ne\varnothing
 \quad\Longleftrightarrow\quad
 \text{some }Y_i(u)(F)\ne\varnothing\quad(i\ge j).
$$
All the smoothness, geometric integrality, ample canonical bundle, index and descent conclusions of the cited theorem retain their stated scopes. In particular the adelic conclusions concern number fields.

A finite list of finitely generated extensions of the prescribed towers can therefore be included with all their subfields, by increasing $b$ before the construction. The tests on the right are taken over $F$ itself. A negative test over $\mathbb Q$ can become positive in a larger field. The assertion does not require or imply a Diophantine definition of the integers over the towers.

## 1. One curve with injective sums

Choose a non-CM elliptic curve $E/\mathbb Q$, for example the Legendre curve with parameter $3$, whose rational $j$-invariant is nonintegral whereas CM invariants are algebraic integers. Put $A=E^d$ for $d>4b$. We construct a smooth geometrically integral projective curve $C\subset A$ containing the origin such that addition
$$
 \sigma_m: \operatorname{Sym}^m C\longrightarrow A
$$
is injective on geometric points for $1\le m\le 2b$.

Take $d-1$ general divisors through the origin in the same sufficiently high very ample power. The resulting curve is smooth away from the origin by Bertini and smooth there by independence of the differentials. It is geometrically connected by the Koszul resolution and Kodaira vanishing, since the negative powers of the ample bundle have no cohomology below degree $d$. Smoothness gives geometric integrality.

Any collision between distinct effective divisors of the same degree $m\le 2b$ would, after cancellation and deletion of the origin, give a relation
$$
 c_1 P_1+\cdots+c_r P_r=0,\qquad
 1\le r\le4b,\quad 0<|c_i|\le 2b
$$
on distinct nonzero points of $C$. The remaining list cannot be empty since the original degrees agree. For each coefficient list the space of such tuples in $A^r$ has dimension at most $d(r-1)$, since the displayed homomorphism to $A$ is surjective by divisibility of the geometric points. Requiring each divisor through the origin to pass through the tuple imposes $r$ independent conditions. Indeed in an initial projective embedding, products of separating hyperplanes interpolate the values on the origin and the $r$ points in degree $r$, and any higher degree works too. Thus the incidence has dimension relative to the parameter space at most
$$
 d(r-1)-(d-1)r=r-d<0.
$$
Avoid the closures of these finitely many images and take rational coefficients in the remaining nonempty open. This proves the claim.

## 2. A uniform finite set of accessible points

Suppose $\mathcal K$ is a collection of algebraic subfields of $\overline{\mathbb Q}$ such that all $E(K)$ with $K\in\mathcal K$ lie in **one** finitely generated subgroup $\Gamma\subset E(\overline{\mathbb Q})$. We show that a finite reduced subscheme $T_0\subset C$ over $\mathbb Q$ contains every point of $C$ over all fields $F$ of the statement.

For $1\le m\le b$ the image of $\sigma_m$ contains no translate of a positive-dimensional abelian subvariety. Indeed suppose it contained $z+D$. For each $v\in D$ take the effective divisors mapping to $z+v$ and $z-v$. Their sum maps to $2z$ and is independent of $v$ by injectivity of $\sigma_{2m}$. A fixed divisor has only finitely many decompositions, a contradiction. Faltings' Mordell–Lang theorem (*The general case of S. Lang's conjecture*, Barsotti Symposium in Algebraic Geometry, 1994) now makes
$$
 \sigma_m(\operatorname{Sym}^m C)\cap\Gamma^d
$$
finite. One can apply the number-field version since all generators are defined over a common number field. The union of all $\operatorname{Sym}^m C(K)$ for $K\in\mathcal K$ is therefore finite for each $m\le b$.

Purely transcendental extension gives no new points of $A$, by restriction to lines and the absence of rational curves on abelian varieties. Only finitely many variables occur in any one point. By geometric injectivity of $\sigma_m$ it gives no new points of $\operatorname{Sym}^m C$ either. Indeed a nonempty geometric fibre with a single geometric point over a rational value has a rational reduced point in characteristic zero.

A point of $C$ over an extension of degree at most $b$ of such a rational function field determines a closed point of degree $m\le b$ over the latter field, hence a rational effective divisor of degree $m$. Its support is among the finite list just obtained. Take the union of all these supports and their rational Galois conjugates, with the reduced structure, and include the origin. This gives $T_0$. Containment of a point in this closed subscheme descends through field extensions, giving the subfield assertion.

## 3. The towers

For the listed cyclotomic towers the required finite generation is the Kato–Rohrlich theorem for elliptic curves over $\mathbb Q$ and cyclotomic extensions of finite abelian fields. See Kato, [*p-adic Hodge theory and values of zeta functions of modular forms*, Theorem 14.4](https://www.numdam.org/item/AST_2004__295__117_0/), Rohrlich, *On L-functions of elliptic curves and cyclotomic towers*, Invent. Math. 75 (1984), and the precise finite-generation statement in [Hung and Lim, Theorem 6.4](https://arxiv.org/pdf/1902.01068#page=21). Take the subgroup generated by these finitely many finitely generated groups and $E(\mathbb Q)$.

Reserve three distinct odd auxiliary primes $\ell,s,s'$ greater than $b$, all the listed $p$, all the listed $[L: \mathbb Q]$ and the number of projective coordinates used for $B$. To produce the other fields use [Mazur and Rubin, *Diophantine stability*, Theorems 1.2 and 4.1](https://arxiv.org/pdf/1503.04642#page=9). Over every number field the elliptic curve remains simple with all geometric endomorphisms defined, since its geometric endomorphism ring is $\mathbb Z$.

For each infinite sequence $(a_i)_{i\ge1}$ of positive integers start at $K_0=\mathbb Q$. At stage $i$ take a cyclic extension $K_i/K_{i-1}$ of degree $q_i^{a_i}$, completely split at the places above the specified places, with $E(K_i)=E(K_{i-1})$. The positive-density choice of primes in Theorem 1.2 lets us take the $q_i$ strictly increasing and avoiding the three reserved primes. The union $K$ has $E(K)=E(\mathbb Q)$. Its finite subfield degrees determine the sequence, since the supremum of the valuation at a prime of those degrees is $a_i$ for $q_i$ and zero for all other primes. Every finite subfield lies in a finite layer. Thus the different sequences give pairwise nonisomorphic fields, as in the cited Theorem 4.1. Include them all in $\mathcal K$. The same $\Gamma$ works throughout.

## 4. Local restrictions and the good open

Apply the proof of [the smooth extension theorem, §§2–6](../SmoothExtensions/README.md) with $C$ in place of its auxiliary curve and $T_0$ as above. We verify the two remaining arithmetic requirements of that proof.

First, choose the primes of its finite local scheme $Z$ to be $s,s'$ in increasing order. A point of $Z$ would contain a field of degree $s$ or $s'$ over $\mathbb Q$. Neither prime divides any finite layer degree in our towers. More precisely a degree-$s$ point field still has degree $s$ after composition with each finite layer, by coprimality of degrees. A factorization of its defining polynomial over the union would already occur at a finite stage. Pure transcendental extension also preserves this degree, which is greater than $b$. The same reasoning applies to $s'$. Thus $Z$ contributes no tested points and retains its original local and index properties.

Second, use the reserved prime $\ell$ for the norm form in §4 of that proof at a fixed auxiliary rational place $v$ of finite residue characteristic. The relevant residue degrees over the prime field are prime to $\ell$. Indeed in the cyclotomic towers every finite Galois layer has degree dividing $[L: \mathbb Q]p^r$ for some $r$. In the other towers each successive layer is cyclic of degree a power of its own $q_i$. In both cases the local residue degrees multiply along the tower and at each Galois step divide the degree of that step. Any further extension of degree at most $b$ multiplies the residue degree by at most $b$. Consequently the residue norm from the degree-$\ell$ finite field extension is still anisotropic after these residue extensions. On normalized integral coordinates the denominator form of §4 is therefore a unit. This supplies the same uniform bound on the perturbation, independent of the degree of the tower layer.

The resulting good open contains the real points and all points over extensions of degree at most $b$ of finite layers. For a point of its closed complement over a degree-at-most-$b$ extension of a rational function field over $K$, descend the finitely many variables, the monic separable primitive polynomial and the point coordinates to a finite layer. The polynomial remains irreducible over the smaller rational function field. After shrinking the affine parameter space, it defines a finite étale cover of that degree carrying the point as a morphism to the complement. A rational specialization over that number field yields a point over an extension of that layer of degree at most $b$, impossible. Subfields again follow by extension.

Finally every tested point on an incidence fibre must project into $T_0^R$ by §2, and the prescribed full-rank matrices exclude every slice there except the origin. On the origin slice the column equations recover exactly the indicated union of the $Y_i$ and $Z$. This takes place over the actual field $F$, so no descent of an existential witness from a larger field is needed. The geometric and adelic arguments of the smooth extension theorem apply unchanged.

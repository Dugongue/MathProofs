# Common Hecke tests for quadratic twists and the cohomology of elliptic curves

Let $K$ be a number field and $E_1,\ldots,E_s$ elliptic curves over $K$ pairwise nonisogenous over $\bar K$, with $\operatorname{End}_K(E_i)=\mathbf Z$. Let $U$ be an $r$-dimensional space over $\mathbf F_2$ of quadratic characters of $G_K$, written additively. Include every character $\kappa_i$ cutting out the field of definition of geometric endomorphisms of a CM member. For non-CM members set $\kappa_i=0$.

The family to separate consists of $E_i^\chi$, $\chi\in U$, up to $K$-isogeny. A test at a prime of common good reduction away from ramification of $U$ reads $a_v=Nv+1-\#E_i^\chi(\mathbf F_v)$. The same primes must serve all members. Any fixed finite set of primes may be forbidden.

**Theorem 1.** Suppose $r\ge2$. The minimum number of tests is the least size of a set $R\subset U^*$ satisfying

$$
\operatorname{span}(R\cap \kappa_i^\perp)=\kappa_i^\perp\qquad(1\le i\le s).
\tag{1}
$$

Each row can be realized by primes in a positive-density Chebotarev set, simultaneously for all curves.

* With only non-CM members and a nonempty family, the minimum is $r$.
* If some $t\in U^*$ satisfies $t(\kappa_i)=1$ for every CM member, at most $2r-2$ tests suffice. This holds when $K$ has a real place. The bound is exact for (1) when all characters in this affine hyperplane occur.
* In general $O(r)$ tests suffice with an absolute constant.

The proof is unconditional. We then use a specified automorphy input from the anonymous GL project to obtain the cohomological injection of [Thorne, Conjecture 2.6](https://ems.press/content/book-chapter-files/28276) for every curve with this endomorphism condition. On the resulting simultaneous cuspidal contribution the tests give rational polynomials in common Hecke operators projecting onto individual isogeny classes.


## Which observations a prime can make

At an allowed prime let $g\in U^*$ be Frobenius evaluation. Then $a_v(E_i^\chi)=(-1)^{g(\chi)}a_v(E_i)$. On geometric endomorphisms tensored with $\mathbf Q$ the non-CM case has just the trivial character. In the CM case the endomorphism algebra is an imaginary quadratic field on which $G_K$ acts by the identity or conjugation. The action is nontrivial by hypothesis, so both the trivial character and $\kappa_i$ occur once. The rational Hom space between $E_i^\chi$ and $E_i^{\chi'}$ over $\bar K$ is this geometric endomorphism algebra twisted by the difference character. A nonzero invariant gives an isogeny after clearing denominators. Thus the twists are $K$-isogenous exactly when $\chi-\chi'\in\langle\kappa_i\rangle$. Distinct indices remain nonisogenous. At CM-inert primes the trace is zero by the self-twist. Hence (1) is necessary by taking annihilators.

Fix a prescribed $g$. We claim there is a positive-density set of primes with this evaluation at which all indices with $g(\kappa_i)=0$ have nonzero traces of pairwise distinct absolute values.

Choose a rational prime $\ell$ and take the joint representation on the rational Tate modules $V_i$ with scalars extended to $\overline{\mathbf Q}_\ell$. Let $H$ be the identity component of the joint Zariski closure. Pass to a finite Galois extension $L/K$ killing the component action and all characters in $U$. Such an extension exists since component cosets are relatively clopen in the compact image. The image of $G_L$ is Zariski dense in $H$, as its finitely many translates cover the original image. The map $G_K\to U^*$ is surjective by independence of a basis of $U$. Fix $\sigma$ above $g$.

By Faltings' semisimplicity and isogeny theorems over $L$, the $H$-modules $V_i$ are semisimple, have no simple constituents in common across indices, and have commuting algebra the geometric endomorphism algebra after scalar extension. Indeed all geometric endomorphisms are defined over $L$, and commuting with a dense subgroup is equivalent to commuting with its closure. Thus a non-CM $V_i$ is irreducible. A CM $V_i$ is the sum of two inequivalent lines. If $g(\kappa_i)=0$, the matrix $\rho_i(\sigma)$ preserves these lines when present.


The functions $h\mapsto\operatorname{tr}(\rho_i(\sigma)\rho_i(h))$ on $H$ for these indices are linearly independent. In fact the linear span of the action of $H$ on their direct sum is an algebra. Its module is faithful and semisimple with mutually distinct simple constituents, so by Artin–Wedderburn this algebra is the product of the full matrix algebras on the constituents. Each indicated trace functional is nonzero on its own blocks by nondegeneracy of the trace pairing, and zero on the others.

Thus the finitely many traces and pairwise sums and differences are nonzero regular functions. Their product is nonzero since $H$ is connected and hence irreducible. By density, some element of $\sigma G_L$ has all the required inequalities. They persist on an open neighborhood in $G_K$. Take a coset of an open normal subgroup inside it and its conjugacy saturation. Chebotarev supplies the asserted primes. We use arithmetic Frobenius on Tate modules here, giving the same traces as geometric Frobenius on their duals.

Choose one such prime per row of (1). Within index $i$ the available signs separate all the twists modulo $\langle\kappa_i\rangle$. To distinguish index $i$ from any other index choose a row in $\kappa_i^\perp$, possible since $r\ge2$. Its trace is nonzero for $i$. The other index either has zero trace or has different absolute value. This proves sufficiency even without knowing the index in advance.

## Common rows for different self-twists

For the second bound take $g_1,\ldots,g_{r-1}$ lifting a basis modulo the line of $t$. Use the pairs $g_j,g_j+t$. They span $U^*$ and for every $\kappa$ with $t(\kappa)=1$ exactly one member of each pair is in $\kappa^\perp$. Those members give a basis there. For a real place take $t$ to be complex conjugation, since conjugation acts nontrivially on imaginary quadratic endomorphisms as seen on invariant differentials. If no CM members occur use any nonzero $t$.

For sharpness in the stated linear problem average over all $\kappa$ in that hyperplane. A row outside $\{0,t\}$ vanishes on exactly half of them, and neither $0$ nor $t$ contributes to rank. Thus $r-1$ independent rows in every kernel require at least $2r-2$ rows. This is a statement about the specified incidence conditions, with no assertion that every such list of CM fields occurs over a prescribed number field.


For the general bound take $m$ independent uniform rows. A missed distinction for $\kappa$ and $u\notin\langle\kappa\rangle$ requires missing the pattern $g(\kappa)=0, g(u)=1$ on every row. Each row realizes it with probability at least $1/4$. Taking $4^r(3/4)^m<1$ suffices by the union bound. Removing repetitions preserves the property. For the connection of the all-hyperplanes condition to minimal codes see [Full Characterization of Minimal Linear Codes as Cutting Blocking Sets](https://arxiv.org/abs/1911.09867).

## The cohomology target

Write $a,b$ for the numbers of real and complex places of $K$. Let $Y_V$ be the spaces in [Thorne, Definition 2.3 and the following discussion](https://ems.press/content/book-chapter-files/28276), at varying open compact finite level $V$. At infinity divide by

$$
U_\infty=\mathbf R_{>0}\cdot
\prod_{v\ {\rm real}}\mathrm{SO}(2)
\prod_{v\ {\rm complex}}\mathrm U(2).
$$

There is one common positive scalar. Put $\mathcal A=\varinjlim_V H^*(Y_V,\mathbf Q)$. For an elliptic curve $E$ write

$$
\pi(E)=\bigotimes_{v\nmid\infty}'\operatorname{rec}_{K_v}^{-1}
(r_v\otimes|\cdot|_v^{1/2},N_v)
$$

in Thorne's geometric Frobenius convention.

**Theorem 2.** Assume the automorphy input specified below for $E/K$ with $\operatorname{End}_K(E)=\mathbf Z$. Then $\mathcal A\otimes\mathbf C$ contains a graded cuspidal contribution of copies of $\pi(E)$ with multiplicity polynomial

$$
2^a T^{a+b}(1+T)^{a+2b-1}.
\tag{2}
$$

In particular one obtains [ProofAtlas 21](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) already in the bottom degree. For the finite family of Theorem 1 assume the input for one curve per twist isogeny class. At a common sufficiently small level away from the test primes, meaning hyperspecial at those primes and sufficiently small elsewhere, each such contribution has nonzero invariants. On the sum of these invariants, the selected Hecke operators generate the projections onto the individual contributions over $\mathbf Q$ in the sense of rational polynomial expressions.


## What is needed from the original source

Use the [revision examined by Sutherland](https://math.mit.edu/~drew/gln/) and in particular [Elliptic.result](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Main.lean), whose [statement](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/EllipticCurves/Modularity/Statement.lean) has fields `IsLFunction` and `IsGaloisSide`. We state the external hypothesis in ordinary representation-theoretic terms to make the scope of the transfer explicit.

Assume its weight-one correspondence with the usual automorphic and local Langlands interpretations. Precisely, there is a single rank-two isobaric object $A$ for $E$, cuspidal if the dual Tate representation is absolutely irreducible. In that case twisting by $|\det|^{1/2}$ gives a unitary cuspidal representation $\Pi$. At each finite $v$ away from an auxiliary $\ell$, the parameter of $A_v$ is the Frobenius-semisimplified Weil–Deligne parameter of first cohomology. At each embedding into $\mathbf C$ its archimedean parameter restricted to $\mathbf C^\times$ has angular and radial pairs $(1,-1/2),(-1,-1/2)$, in the convention $(m,u)\mapsto(z/|z|)^m|z|^{2u}$. The finite assertion must hold for the same $A$ as $\ell$ varies.


The following points matter for this reading.

1. The [cohomology convention](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/EllipticCurves/Defs.lean) takes inverse transpose. The quantifier on $A$ precedes every auxiliary prime. The `away` field compares parameters at ramified primes as well. The `cuspidal` field identifies singleton support, counted with multiplicity, with irreducibility.
2. The [statement collection](https://math.mit.edu/~drew/gln/challenge/Challenge.lean), lines 23889–23904, places both `IsExact` and `IsSerreFactors` on the same realization. The latter identifies the weights with the Hodge list (lines 19564–19575), which the elliptic input fixes to $\{0,1\}$. In the singleton case the former gives the individual pairs $(1-2j,-1/2)$ for these two entries and the positive half twist (lines 19504–19515). The conjugate embedding exchanges the angular signs. In the real restriction formula (lines 825–829 and 1768–1771) one-dimensional summands have angular entry zero, so the two nonzero entries must be one induced block.
3. The finite parameter in lines 1596–1604 uses the chosen correspondence. Its specifications in lines 1557–1585 include character normalization, twisting, determinants and local factors of pairs. Identification with the classical correspondence and the classical cuspidal realization is part of the external hypothesis here. A bare match of traces at good primes would not supply this argument. This note neither verifies the entire source nor asserts that checking a formal statement alone establishes those identifications.


## Proof of Theorem 2

Faltings' theorem over $K$ gives semisimplicity and scalar endomorphism algebra for the rational Tate representation. After extension of scalars this implies absolute irreducibility, also for the dual. The hypothesis yields $\Pi$. For any finite place choose one of two distinct auxiliary primes different from its residue characteristic. Compatibility with twisting gives $\Pi_v$ exactly as in $\pi(E)$, with the same nilpotent operator up to isomorphism. At good primes the half twist divides both geometric eigenvalues by $\sqrt{Nv}$, giving the arithmetic Hecke eigenvalue $a_v(E)$ for the characteristic function of the spherical double coset of $\operatorname{diag}(\varpi_v,1)$, with maximal compact of mass one.

The twist cancels the radial entry at infinity. The real representation is the weight-two discrete series for the full real general linear group, with both signs on restriction to the positive component. At a complex place it is the normalized principal series of the two angular characters of exponents $1,-1$. In both cases the infinitesimal character is that of the trivial representation and the centre acts trivially. At a real place the Harish-Chandra parameter is the pair $1/2,-1/2$, up to permutation. At a complex place the holomorphic and antiholomorphic pairs are this pair and its reverse.

We use the classical injection of cuspidal relative Lie algebra cohomology into ordinary cohomology for arithmetic quotients, and the Casimir formula for the cochain Laplacian (Borel–Wallach, *Continuous Cohomology, Discrete Subgroups, and Representations of Reductive Groups*, and Borel, *Regularization theorems in Lie algebra cohomology. Applications*). In this application one can first take neat finite levels. The cuspidal summand contributed by a copy of $\Pi$ is the finite invariant space tensored with the cohomology of the relative complex at infinity. This construction commutes with finite translations and pullbacks between levels. Equivalently cuspidal harmonic forms are rapidly decreasing and pair nondegenerately with complementary rapidly decreasing forms, giving the injection by cuspidal cohomology theory. Finite levels are of finite homotopy type, so complexification gives the indicated ordinary cohomology with complex coefficients.


The cochain Laplacian is zero by unitarity and the infinitesimal character calculation, so all relative cochains are harmonic. Count the equivariant maps from the exterior powers of the complexified tangent space to the representation.

* At a real place the traceless tangent has rotation weights $2,-2$, both occurring once in the representation. Its zeroth and second exterior powers have weight zero, absent in the discrete series. This gives $2T$.
* At a complex place the traceless tangent is the three-dimensional adjoint module of $\mathrm{SU}(2)$, as is its second exterior power. Restriction of the principal series to the compact group is induction from the diagonal compact torus. On $\mathrm{SU}(2)$ the inducing weight is $2$ up to sign. By compact Frobenius reciprocity this gives one copy of the adjoint and no trivial module. Both the tangent and the representation are trivial on the compact centre, so this counts the full $\mathrm U(2)$ maps. This gives $T+T^2$.
* Of the $a+b$ positive scalar directions only one has been divided out. The remaining $a+b-1$ central directions contribute their exterior algebra with trivial differential.

The product is (2). Passing to the direct limit gives the finite representation with these multiplicities. For the simultaneous statement take the level inside a common stabilizer away from the selected primes and retain the full maximal compacts there. One may shrink further at other primes to ensure neatness. Each invariant space is nonzero by construction.

Write $\lambda_{iv}$ for the integral Hecke eigenvalues, now indexing the distinct twist classes by $i$. For each $j\ne i$ choose a selected prime $v(j)$ at which the two eigenvalues differ. Then on the indicated direct sum

$$
\prod_{j\ne i}
\frac{T_{v(j)}-\lambda_{j,v(j)}I}{\lambda_{i,v(j)}-\lambda_{j,v(j)}}
$$

projects onto the full contribution of $i$ in every degree. The formula excludes no multiplicity inside that contribution. It does not assert a projector on the entire cohomology with zero action on all other automorphic classes. This proves Theorem 2.

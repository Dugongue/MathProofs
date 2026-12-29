# Simultaneous ordinary filtrations with prescribed splitting

We strengthen the reduction in [One extremal line detects simultaneous ordinary reduction](../OrdinaryPrimes/OrdinaryPrimes.md). Fix a prime $\ell$ and use its hypothesis **Range**. This is the following special case of the classical interpretation of [hodgeTateRange](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/Local/Periods/HodgeTateRange/Main.lean). A continuous semisimple $\overline{\mathbf Q}_\ell$-representation of $G_{\mathbf Q}$ defined over a finite extension, de Rham at $\ell$, unramified outside finitely many places, with almost all geometric Frobenius polynomials in $\mathbf Z[X]$ pure of a fixed integral weight $w\ge0$, has nonnegative de Rham weights. We number weights by the indices of the filtration, so the cyclotomic character has weight $-1$.

**Theorem.** Assume Range. Fix any finite Galois extension $C/\mathbf Q$ that is totally real or CM. For a finite list of smooth projective varieties over number fields, infinitely many rational primes $p$ split completely in $C$ and give simultaneous ordinary reduction in all degrees at every place over $p$. At these places the corresponding $p$-adic étale cohomology groups have canonical increasing Galois-stable filtrations with
$$
\operatorname{gr}_a V \simeq U_a(-a)
$$
where $U_a$ is unramified. The same conclusion about filtrations holds simultaneously for all tensor products, duals, direct sums and subquotients over each local field. In particular the primes may be taken $1$ modulo any fixed integer.

The representation statement holds more generally, at the same primes, for any finite family of pure compatible systems with the properties specified in Section 2. It includes **all** coefficient embeddings, at **all** places above each prime. Under a second explicit GLn hypothesis in Section 5 it applies to the companions of any finite list of semisimple geometric Galois representations over number fields.

The ordinary-prime conclusion is conditional. No density lower bound is claimed. Section 4 also gives an unconditional necessary splitting condition on the labels of a given compatible system. This extends the connection of [ProofAtlas 442](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) with the Galois representations of [problem 27](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json).

## 1. A character testing complete splitting

Enlarging a totally real field by an imaginary quadratic field, we may assume $C$ is Galois CM. Write $\Gamma=\operatorname{Gal}(C/\mathbf Q)$, with central complex conjugation $c$. Put $r_1=0,\ r_c=2$ and $r_\tau=1$ on the remaining elements of $\Gamma$. Then $r_\tau+r_{c\tau}=2$.

Let $h$ be the class number and $u$ the order of the roots of unity of $C$. On fractional ideals $\mathfrak a$ define
$$
\psi(\mathfrak a)=\prod_{\tau\in\Gamma}\tau(z)^{u r_\tau},
\qquad (z)=\mathfrak a^h .
$$
For a unit the product with exponents $r_\tau$ is a unit of complex absolute value one at all embeddings by the pairing with $c$. It is a root of unity by Kronecker's theorem. Thus $\psi$ is well defined and multiplicative. At a prime $\mathfrak q$ its value is integral and all conjugates have absolute value $(N\mathfrak q)^{hu}$.

For an embedding $\iota:C\hookrightarrow\overline{\mathbf Q}_\ell$ the character with geometric Frobenius values $\iota\psi(\mathfrak q)$ away from $\ell$ has labeled weights $hu r_\tau$ at $\iota\tau$. Here is the construction with arithmetic reciprocity. On finite ideles $b$ take
$$
\iota\psi((b))^{-1}\prod_{\tau}(\iota\tau)(b_\ell)^{hu r_\tau}.
$$
Here $(b)$ is the ideal of finite valuations and $b_\ell$ the tuple over $\ell$, evaluated in the component selected by the embedding. This character kills principal ideles. Its values are units by the formula for the principal ideal of $\psi((b))$. It therefore factors continuously through arithmetic class field theory, the archimedean factors being complex. On units above $\ell$ it is algebraic, hence de Rham with the indicated weights by the local character theorem, see [Conrad, Appendix B](https://math.stanford.edu/~conrad/papers/locchar.pdf). The sign agrees with arithmetic reciprocity taking the cyclotomic character to the inverse norm on local units.

Induce to $G_{\mathbf Q}$ and sum over all $\iota$ to get $J$. This representation is de Rham by the induction formula for de Rham invariants, and its least weight is zero. Its Frobenius polynomials are rational by conjugation and integral by the ideal formula. At unramified $p\ne\ell$, each $\mathfrak q\mid p$ of degree $f$ contributes the $f$th roots of $\iota\psi(\mathfrak q)$, since Frobenius acts by a cycle of length $f$ on those cosets. The pure weight is $2hu$.

Fix a place $\mathfrak p$ above $p$ to evaluate the algebraic numbers in $C$. Before the embedding permutations the valuations of these roots are
$$
\frac{hu}f\sum_{\tau:\,\tau\mathfrak q=\mathfrak p} r_\tau .
$$
There are $f$ terms and only one possible zero. Consequently the minimum valuation for $J$ vanishes precisely for completely split $p$, by taking $\mathfrak q=\mathfrak p$ in that case. This is the only test on $J$ we will use.

## 2. Passing from labeled systems to rational polynomials

Fix an algebraic closure $\overline{\mathbf Q}$. For each input system over $F$, use a number field $E\subset\overline{\mathbf Q}$, a finite set of exceptional places, monic polynomials $P_v\in E[X]$ away from it, and integer weight multisets $H_\tau$ for embeddings $\tau:F\to\overline{\mathbf Q}$. All roots of $P_v$ at every complex embedding have modulus $(Nv)^{w/2}$ for a fixed integer $w$, possibly negative.

For every rational prime $r$ and embedding $\lambda:\overline{\mathbf Q}\to\overline{\mathbf Q}_r$ assume we have a continuous de Rham representation $V_\lambda$ of $G_F$ over a finite coefficient extension, unramified outside the fixed set and the places over $r$. We require the following compatibilities.

* Its weights at $\lambda\tau$ are $H_\tau$.
* At good $v\nmid r$ its geometric Frobenius polynomial is $\lambda P_v$.
* At good $v\mid r$ unramified over $r$ it is crystalline, with polynomial $\lambda P_v$ for the residue-degree power of crystalline Frobenius on a coefficient component. The other components have the same polynomial by cyclic transport.

Cohomology in a fixed degree of a smooth projective variety satisfies these conditions with $E=\mathbf Q$ by the standard comparison theorems, purity and Katz–Messing. No semisimplicity of the input representations is required.

For each $r$ form
$$
A_r=\bigoplus_{\lambda|_E}\operatorname{Ind}_{G_F}^{G_{\mathbf Q}}V_\lambda,
$$
choosing one extension $\lambda$ for each embedding of $E$. The de Rham weights of $A_r$ are the union of the $H_\tau$ over all $\tau$, repeated $[E : \mathbf Q]$ times. Indeed, locally the induction splits over the places above $r$, and evaluation at the identity gives
$$
D_{\mathrm{dR},\mathbf Q_r}(\operatorname{Ind}_{F_v}^{\mathbf Q_r}V_\lambda)
\simeq D_{\mathrm{dR},F_v}(V_\lambda)
$$
with the right side viewed by restriction of scalars. The same invariant calculation holds for crystalline periods. At unramified $F_v/\mathbf Q_r$ it gives the full dimension and the single Frobenius acts cyclically on the coefficient components.

Thus at good rational $p$ outside finitely many exclusions the common Frobenius polynomial, crystalline for $r=p$ and geometric for $r\ne p$, is
$$
P_p^*(X)=\prod_{\sigma:E\to\overline{\mathbf Q}}
   \prod_{v\mid p} \sigma P_v(X^{f_v}),
\qquad f_v=[\kappa(v):\mathbf F_p].
$$
It is rational and pure of weight $w$. Its roots are integral away from $p$, since for every $r\ne p$ a continuous representation of a profinite group over a finite coefficient field extension preserves a lattice. This also treats negative weights.

Write $h_1\le\cdots\le h_b$ for the weights of $A_r$ and $\nu_1\le\cdots\le\nu_b$ for the valuations of the roots of $P_p^*$ with $v_p(p)=1$. Weak admissibility gives
$$
\sum_{a\le k}\nu_a\ge s_k:=\sum_{a\le k}h_a,\qquad
\sum_{a\le b}\nu_a=s_b=bw/2.
\tag{1}
$$
Indeed at each strict slope break the sum of the first slopes is the Newton number of a Frobenius-stable subspace, at least its induced Hodge number, which in turn is at least the sum of the first weights. Interpolation gives the other inequalities. Equality at the endpoint follows from admissibility, and the rational determinant has absolute value $p^{bw/2}$.

## 3. Enforcing all equalities

Index the systems by $j$ and add this subscript to their data. At our fixed $\ell$ put
$$
T=J\otimes\bigotimes_{j}\ \bigotimes_{h_{j,k}<h_{j,k+1}}
       (\bigwedge^k A_{j,\ell})(s_{j,k}).
$$
Its least weight is zero. Its Frobenius polynomials are rational, pure of a fixed weight $W>0$ and integral away from $p$. Indeed the extra pure weights $kw_j-2s_{j,k}$ are positive by (1) and the strict breaks. At $p$ the minimum valuation is the minimum for $J$ plus the sum of all tested gaps in (1), by triangularization of exterior and tensor powers. The terms are nonnegative. Vanishing is equivalent to complete splitting in $C$ and equality of all polygons, since equality at strict Hodge breaks forces equality everywhere by convexity.

If this happened only finitely often the minimum valuation would be at least $1/M$ at almost every $p$, with $M=\max(2,\dim T)$, since a root of a rational polynomial of degree at most $M$ has local degree at most $M$. Then
$$
\left(T^{\otimes M}(1)\right)^{\mathrm{ss}}
$$
over $\overline{\mathbf Q}_\ell$ would have integral Frobenius polynomials almost everywhere and pure weight $MW-2\ge0$. It is de Rham with least weight $-1$, by exactness of the filtered de Rham functor and stability under subquotients. This contradicts Range. This argument for $J$ and cohomology alone needs none of the general companion existence statements.

## 4. Galois filtrations and the field forced to split

For one of the primes just found, each $A_p$ is crystalline over $\mathbf Q_p$ and has coinciding polygons. Enlarge its finite coefficient field as needed. The subspace of $D_{\mathrm{cris}}(A_p)$ of slopes at most $a$ has dimension $k=\#\{i:h_i\le a\}$ and Newton number $s_k$. By the chain of inequalities proving (1), its induced Hodge number is exactly $s_k$. Its filtration weights are the first $k$ weights since each ordered weight of a filtered subspace is at least the corresponding one of the ambient space. The subspace is weakly admissible with its induced filtration because every stable subspace inherits the required inequality. Here the usual coefficient version follows also by restriction of scalars, with all numbers repeated by the coefficient degree.

By [Colmez and Fontaine](https://webusers.imj-prg.fr/~pierre.colmez/CF.pdf) these nested spaces give a Galois filtration. On the piece of weight $a$, twisting by $a$ gives slopes and weights all zero. This is an unramified representation. Explicitly a linear Frobenius with unit eigenvalues preserves a lattice in both directions by its characteristic polynomial. It defines an unramified continuous representation with that geometric Frobenius matrix, whose filtered module is the specified one of weight zero.

This gives a filtration with scalar inertia $\chi_p^{-a}$ on the piece of index $a$. Such a filtration is unique and functorial. No nonzero map can go from an object with weights bounded above by $a$ to one with weights strictly above $a$, since their inertia composition factors are disjoint by infinitude of the local cyclotomic image. The same argument applied to an identity map compares two filtrations both ways. Intersections and images give the filtrations on subobjects and quotients. The usual tensor, direct sum and dual filtrations have the required inertia actions.

Upon restriction to $G_{F_v}$ the local induction contains the original local representation as a summand. This proves the asserted filtrations there. Although one extension of each coefficient embedding was chosen in Section 2, the argument works for any specified extension because the total polygons depend only on $P_p^*$ and the union of the labels. For varieties the filtered pieces recover the Newton slopes over $F_v$ by crystalline comparison, since unramified pieces have slope zero before the twist. For regular labels each nonzero graded piece has dimension one, giving an upper triangular representation already over a finite coefficient extension.

There is also a necessary splitting condition. Let $F^{\rm nor}$ be the normal closure of $F$ and let $D$ be the subgroup of $\operatorname{Gal}(F^{\rm nor}/\mathbf Q)$ preserving the function $\tau\mapsto H_\tau$ on all embeddings. Put
$$
R=(F^{\rm nor})^{\bigcap_\gamma\gamma D\gamma^{-1}} .
$$
At any unramified prime with the asserted filtrations for all $\lambda$ at all places, $p$ splits completely in $R$. Indeed each graded piece has a single weight at every local embedding. Thus $H_\tau$ is constant on each set of embeddings inducing the same place under $\lambda$. The decomposition group determined by $\lambda$ in the normal closure lies in $D$. Varying $\lambda$ gives all conjugate decomposition groups, proving the assertion. This condition is unconditional. In the other direction, the character in Section 1 enforces complete splitting in any prescribed Galois CM field as an extra simultaneous requirement.

In fact $R$ is contained in the normal closure of $E$. For $\gamma\in G_E$ compare $\lambda$ and $\lambda\gamma$ at one auxiliary prime. The polynomials agree away from a finite set, so Chebotarev and Brauer–Nesbitt identify the semisimplifications. Exactness of de Rham weights gives $H_{\gamma\tau}=H_\tau$. Conjugating this stabilizer containment and intersecting gives the claim.

## 5. Geometric representations

Now additionally assume the classical companion assertion expressed by [CompatibleSystems and IsMember](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/GaloisRepresentations/CompatibleSystems/Statement.lean), see [its assembly](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Results/Clauses/GaloisRepresentations/CompatibleSystems/Main.lean). Specifically we assume that each irreducible continuous representation of $G_F$ over $\overline{\mathbf Q}_r$ for a rational prime $r$, unramified outside finitely many places and de Rham above its coefficient prime, belongs to a pure compatible system as in Section 2. The comparison at the coefficient prime uses the crystalline and Weil–Deligne clauses together. We do not independently certify the source proof or its classical interpretation.

Apply the theorem to all irreducible summands from a finite list of semisimple geometric representations, even with different original coefficient primes. This gives common rational primes with the filtrations on their $p$-adic companions. The result also holds for every semisimple companion with the prescribed polynomials by Chebotarev and Brauer–Nesbitt. It provides a local consequence for the full class in problem 27 while leaving geometric realization as a subquotient of variety cohomology open.

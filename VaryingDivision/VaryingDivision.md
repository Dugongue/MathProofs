# Uniform division descent with a varying ambient group

This note applies the [polynomial orbit theorem and its Galois consequence](PolynomialOrbits.md). The issue is whether a single denominator bound survives variation of the abelian quotient, the torus, the extension classes, the closed subvariety, and the field. We obtain an unconditional result for CM abelian quotients and a reduction in general to uniform arithmetic assertions on abelian varieties alone.

Let $G\to S$ be a smooth separated commutative group of finite type over a scheme of finite type over a number field, in an exact sequence
$$
 0\to V\times T\to G\xrightarrow{\pi} A\to0
$$
with $V$ a vector group, $T$ a torus and $A$ an abelian scheme. Let $X\subset G$ be closed. Fix a bound $d$ on absolute field degree. Take $[F : \mathbb Q]\le d$ over the ground field, $s\in S(F)$ and $x\in X_s(\overline F)$ with some positive multiple in $G_s(F)$. Call $x$ special if $X_s$ geometrically contains $x+H$ for a connected algebraic subgroup whose projection modulo $V_s$ has positive dimension.

**Theorem.** There exists an integer $M>0$, depending only on the family and $d$, such that
$$
 x\ \text{nonspecial}\quad\Longrightarrow\quad Mx\in G_s(F)
 \tag{1}
$$
in either of the following regimes.

1. Restrict to those $s$ for which $A_s$ is of CM type, including dimension zero. This is unconditional.
2. Allow all $s$, assuming the two arithmetic inputs below.

No uniformity is assumed for the division points themselves or for the index of the adelic scalar subgroup on a general abelian variety. In fact the argument uses the scalar subgroup only on a CM part, which need not lift diagonally through the extension by the torus.

### Arithmetic inputs for regime 2

It suffices to assume the following for abelian varieties of bounded dimension over number fields of bounded absolute degree, with bounds allowed to depend on both parameters.

* **Orders.** There are only finitely many isomorphism classes of geometric endomorphism rings.
* **Linear span.** On $B[n]$ of an abelian variety $B/K$, a uniformly bounded positive multiple of any additive operator commuting with $\operatorname{End}_K B$ is an integral linear combination of Galois actions over $K$. The bound is independent of $n$.

These are qualitative consequences of the assertions named **ColemanConjecture** and **Image** in the anonymous project *gln*, [statement file](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbelianVarieties/UniformBounds/Statement.lean), [assembly file](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AbelianVarieties/UniformBounds/Main.lean). For the second, extend the operator arbitrarily as a set map off the torsion subgroup and use the stated sum of Galois actions. We use the assertions as hypotheses and make no independent verification of that project. The inputs are needed only for the abelian fibres and bounded-degree extensions of their fields of definition.

## 1. All differences reduce to CM

Abbreviate $A_s,G_s,T_s$ by $A,G,T$. Put $D=\langle\sigma x-x : \sigma\in\operatorname{Gal}(\overline F/F)\rangle$. We claim there is a uniform integer $m_0>0$ such that
$$
 m_0\pi D\subset A_{\rm CM},
 \tag{2}
$$
where $A_{\rm CM}$ is the sum of the geometric simple CM subvarieties. In regime 1 take $m_0=1$.

For regime 2, let $\Lambda=H_1(A(\mathbb C),\mathbb Z)$, $R=\operatorname{End}_{\overline F} A$, and
$$
 U=\operatorname{End}_R\Lambda,\qquad U^0=U\otimes\mathbb Q.
$$

The pairs $(R,\Lambda)$ up to integral module isomorphism form a finite list by Orders and the Jordan–Zassenhaus theorem for orders in semisimple rational algebras. Indeed $R\otimes\mathbb Q$ is semisimple by Poincaré reducibility, and in bounded dimension there are only finitely many rational modules for each such algebra.

Let $e\in R\otimes\mathbb Q$ be the central idempotent projecting away from the CM factors. In $U^0$ it is exactly the sum of the identities of the noncommutative simple factors. To see this, for a simple factor $B$ of $A$ let $D_B=\operatorname{End}^0 B$ and write $H_1(B,\mathbb Q)$ as a left $D_B$-space of dimension $h$. In the isogeny decomposition the full matrix algebra on copies of $B$ has commutant $\operatorname{Mat}_h(D_B^{\rm op})$. This is commutative just when $h=1$ and $D_B$ is a field, precisely the simple CM case.

For each positive integer $r$ there is a uniform $c>0$ such that, as an integral operator,
$$
 ce=\sum_{\nu} a_\nu\prod_{i=1}^r [u_{\nu i},v_{\nu i}],\qquad
 a_\nu,u_{\nu i},v_{\nu i}\in U,\quad [u,v]=uv-vu.
 \tag{3}
$$
Indeed in a simple noncommutative algebra the left ideal spanned by additive commutators is two-sided, since $[u,v]w=[u,vw]-v[u,w]$. It is nonzero, hence the whole factor. Iterating the expression for the identity by expanding its left coefficients in the same manner gives arbitrary product length. Clear denominators and use the finite list. Enlarge $c$ to ensure $ce\in R$ as well.

Via the comparison $\Lambda/n\Lambda\simeq A[n]$, identity (3) holds at every level. The entries of $U$ commute with the reductions of all endomorphisms in $R$, so Linear span applies to them over **any** bounded extension in question.

Apply Theorem 1 of [Polynomial progressions and torsion differences](PolynomialOrbits.md) to $D$, taking $r$ from that theorem. Choose a common multiplier $L$ in Linear span for all the resulting extensions, possible by taking a factorial. Put $J=(ce)\pi D$, a Galois quotient of $D$ since the decomposition is Galois invariant. On $J$ the operator $ce$ is multiplication by $c$.

For a large prime $p$ in the second alternative of that theorem, use (3) on $A[p]$ after multiplying by $L^{2r}$. The products of $r$ commutators annihilate $J[p]$, by multilinearity and that alternative. Thus $c L^{2r}$ kills $J[p]$, so $J_p=0$ unless $p\mid cL$. Here $J_p$ is the primary subgroup. At the finitely many exceptional large primes, the same theorem concerns elementary subquotients only. We explain how to handle them.

The fixed-prime proof in Sections 3 and 5 of the cited note works for **every fixed prime**, with no restriction on its size. Apply it anew at each exceptional prime and at all the small primes. For each, on a fixed multiple $aJ_p$ the Galois action is abelian over an extension of uniformly bounded degree. Take a new common Linear span multiplier $L'$ for these extensions. Apply (3) multiplied by $(L')^{2r}$ on $A[p^k]$ with $p^k$ killing $J_p$. The commutators now kill $aJ_p$. Thus $ac(L')^{2r}$ kills $J_p$, uniformly in $k$. Changing the multiplier here introduces no additional primes to consider.

We have bounded the exponent of $J$ by a common integer $b$. Since $c(1-e)\in R$ has image in $A_{\rm CM}$, (2) follows with $m_0=bc$.

## 2. Uniform scalars on the two graded pieces

Write $B=A_{\rm CM}$, defined over $F$. There is a finite extension $K/F$, Galois of uniformly bounded degree, splitting $T$, with the following property. For a uniform integer $c_0>0$ and every $\lambda\in(\widehat{\mathbb Z}^{\,\times})^{c_0}$, some element over $K$ acts by $\lambda$ on $B_{\rm tors}$ and by $\lambda^2$ on all roots of unity.

Here is a justification of uniformity. The finite Galois action on the torus character lattice has bounded image order by reduction modulo three, using the torsion-free principal congruence kernel in integral general linear groups. For $B\ne0$ choose a full CM algebra with type $\Phi$ and include its reflex field in $K$. The reflex field has bounded degree since it lies in the splitting field of the algebra of degree $2\dim B$. Include $\mathbb Q(i)$ and take a Galois closure to keep the total degree bounded. Set $h=[K : \mathbb Q]/2$.

For $u\in\widehat{\mathbb Z}^{\,\times}$ use the Artin image of the rational unit idele $u$ embedded diagonally in the finite ideles of $K$, and lift to an absolute Galois element over $K$. Take the reciprocity convention of [Milne, *Complex Multiplication*, Theorem 9.10](https://www.jmilne.org/math/CourseNotes/CM.pdf#page=78), with cyclotomic action $u^{2h}$ on this idele. The theorem gives the action on the rational finite Tate module of $B$ as
$$
 \alpha u^{h},
$$
where $\alpha$ is a rational quasi-isogeny from $B$ to itself. Indeed first norm the idele to the reflex field by functoriality. The reflex norm there on rational scalars has exponent half the reflex degree, since among all conjugate CM types counted with embeddings each embedding of the CM algebra occurs in exactly half, by complex conjugation. This gives exponent $h$.

The operator $\alpha$ preserves every integral Tate lattice, hence also the integral Betti lattice by comparison. It preserves a polarization defined over $K$ because the Weil pairing multiplier $u^{2h}$ is exactly the square of the scalar part. Therefore it preserves the associated positive definite metric on real homology. It belongs to a finite integral isometry group, whose order is bounded by dimension using reduction modulo three again. Raising the Galois element to a common multiple of these orders kills $\alpha$. For $B=0$ only the cyclotomic calculation is needed. Taking $c_0$ a common multiple of the resulting exponents $h$ times the chosen power proves the assertion.

## 3. Lifting progressions through a bounded multiplier

We use the following consequence of Section 2 of [Polynomial progressions and torsion differences](PolynomialOrbits.md). For any fixed positive integer $m$ there are uniform constants $L_m,b_m$ with this property. If $x_j$ are actual $F$-conjugates of $x$ with
$$
 mx_j=mx+jU+\binom j2 W\qquad(0\le j<L_m)
 \tag{4}
$$
for torsion coefficients $U,W$, then $b_m$ kills $U$ and $W$.

Take torsion lifts $mu=U$, $mw=W$, possible by divisibility in the geometric connected group. Color each $j$ by $x_j-x-ju-\binom j2w\in G[m]$. This has boundedly many possibilities by dimension. Apply van der Waerden's theorem with length given by the uniform progression test of degree two in the cited note. On a monochromatic progression of start $a$ and positive step $h$ the actual conjugates have coefficients
$$
 hu+(ah+\tbinom h2)w,\qquad h^2w.
$$
The first point on it is nonspecial because it is a conjugate. The test bounds both orders. Since $h<L_m$, the orders of $w$ and then $u$ are bounded, giving (4) with a common annihilator.

Let $N$ be the subgroup over $K$ fixing $B_{\rm tors}$ and all roots of unity. It is normal even over $F$. By (2), the module $m_0D$ has quotient in $B_{\rm tors}$ and kernel in $T_{\rm tors}$ under projection. Hence $(\sigma-1)^2 m_0D=0$ for $\sigma\in N$. Applying (4) to $x_j=\sigma^j x$ at $m=m_0$ kills $m_0(\sigma x-x)$ by a fixed $b_{m_0}$. Put $m_1=m_0b_{m_0}$ and $y=m_1x$. Every $F$-conjugate of $y$ is fixed by $N$.

## 4. Three weights on the affine action

Write $E=m_1D$ and take $n\ge1$ killing $E$. Introduce the module
$$
 \mathcal U=(\mathbb Z/n)\epsilon\oplus E
$$
with the original action on $E$ and $\sigma\epsilon=\epsilon+(\sigma y-y)$, a group action by the cocycle identity. It factors through $\operatorname{Gal}(\overline F/F)/N$. In this quotient take the elements $g_\mu$ over $K$ acting by the scalar pair $(\mu,\mu^2)$ from Section 2. They are central even over $F$, by their scalar actions and normality of $K/F$. They act with weights $0,1,2$ on the successive quotients of
$$
 \mathcal U\supset E\supset E\cap T_{\rm tors}\supset0,
$$
meaning by $\mu^i$ on quotient $i$.

Choose a single allowed $\lambda$ such that all three differences between $1,\lambda,\lambda^2$ are nonzero integers times profinite units. For instance at every odd prime take $\lambda=2^{c_0}$ and at two take $\lambda=3^{c_0}$. Set $Z=g_\lambda$ on $\mathcal U$.

Put $P_i(z)=\prod_{0\le j\le2,\ j\ne i}(z-\lambda^j)$. There is a positive integer $a$ and coefficients $q_i\in\widehat{\mathbb Z}$ with
$$
 a=\sum_i q_i P_i(z)
$$
as polynomials, by clearing denominators in Lagrange interpolation. Indeed take $q_i=a/P_i(\lambda^i)$ with $a$ divisible by the integer parts of these denominators. All operators commute with the scalar elements. The product
$$
 (g_\mu-\mu^i)P_i(Z)
$$
is zero since its three commuting factors can be ordered so as to lower each successive step of the filtration. Therefore $v_i=q_iP_i(Z)\epsilon$ satisfy
$$
 a\epsilon=v_0+v_1+v_2,\qquad g_\mu v_i=\mu^i v_i.
$$
In particular $v_1,v_2\in E$. The first summand is fixed by $Z$, though we do not assume it fixed by arbitrary Galois elements.

We next bound the orders of $v_1,v_2$. Put $m=am_1$ and $L=L_m$. There exists an integer $t>0$ with $\gcd(t,n)$ uniformly bounded such that every $1+jt$ for $0\le j<L$ is congruent modulo $n$ to an allowed $\mu_j$. At sufficiently large primes $p$ color $1,\ldots,p-1$ by cosets of the $c_0$-th powers modulo $p$, of which there are at most $c_0$. Take a monochromatic progression of length $L$ and divide by its initial term modulo $p$. This supplies a nonzero step modulo $p$ with all terms $c_0$-th powers. Any lift of the step works at higher powers by Hensel's lemma for $p\nmid c_0$. At the finitely many exceptional primes prescribe the step $p^{2v_p(c_0)+1}$, so every term has a root near one by Hensel's lemma. Combine the steps by the Chinese remainder theorem at the prime powers dividing $n$ and take unit roots elsewhere.

Choose conjugates $x_j=g_{\mu_j}x$ using actual lifts. Then
$$
 mx_j-mx=a(g_{\mu_j}\epsilon-\epsilon)
       =j\big(t v_1+(2t+t^2)v_2\big)+\binom j2\,2t^2v_2.
$$
By (4) both coefficients have bounded order. Since $\gcd(2t^2,n)$ is bounded, the order of $v_2$ is bounded, and then so is that of $v_1$.

Finally, for every $\sigma$ over $F$, $(\sigma-1)v_0$ lies in $E$ and is fixed by $Z$ by centrality. On $E$ one has $(Z-\lambda)(Z-\lambda^2)=0$, so its fixed subgroup is killed by the integer part of $(1-\lambda)(1-\lambda^2)$, uniformly. Thus
$$
 a(\sigma y-y)=\sum_i(\sigma-1)v_i
$$
has bounded order for every $\sigma$. This proves (1) by taking a common multiple. $\square$

### Scope

The result is uniform for the fixed finite-type data. No bound in terms of dimension alone is asserted for arbitrary $X$. In regime 2 the argument converts the two stated arithmetic inputs into the denominator assertion without requiring a uniform homothety theorem on the non-CM part. The proof is informal.

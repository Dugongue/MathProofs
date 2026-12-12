# Logarithms and elliptic periods over the field of multiple zeta values

**Status.** This is an informal joint application of [OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf) and [*Algebraic independence of odd zeta values*, §§2–5, especially Propositions 4.2 and 5.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf). We use the ordinary unit-interval path system exactly as presented there. There is no change of tangential endpoints or appeal to a cyclotomic extension of that result. The inputs are taken as stated, with no independent certification or priority claim.

## The joint statement

Let $M$ be the field generated over $\overline{\mathbb Q}$ by $\pi$ and all ordinary multiple zeta values. Use the following finite data.

* Choose algebraic numbers $\alpha_1,\ldots,\alpha_s$ multiplicatively independent modulo roots of unity. Take any logarithms $t_j$ of them.
* Take elliptic curves $E_1,\ldots,E_r$ over $\overline{\mathbb Q}$, pairwise nonisogenous over that field and without complex multiplication. Write each in the form $y^2=4x^3-g_2 x-g_3$. Use the uniformization $x=\wp(z),\,y=\wp'(z)$ and $dz=dx/y$. Choose a period basis $\omega_{i1},\omega_{i2}$ with corresponding quasiperiods $\eta_{i1},\eta_{i2}$ of the Weierstrass zeta function $\zeta_{E_i}$.
* For each $i$ choose $m_i$ algebraic points $P_{ij}$ independent modulo torsion in $E_i(\overline{\mathbb Q})$. Choose any elliptic logarithms $u_{ij}$ of these points.

**Theorem.** The following numbers, taken together, are algebraically independent over $M$:
$$
 t_j,\qquad
 \omega_{i1},\ \omega_{i2},\ \eta_{i1},\qquad
 u_{ij},\ \zeta_{E_i}(u_{ij}).
$$
Here the final function is elliptic zeta, distinct from the Riemann zeta function. The fourth complete period on each curve is recovered by the Legendre relation
$$
 \eta_{i1}\omega_{i2}-\eta_{i2}\omega_{i1}=\pm 2\pi i.
$$
Thus adjoining all the indicated periods including both quasiperiods increases transcendence degree by exactly $s+3r+2\sum_i m_i$. In particular one may adjoin the listed independent numbers to the algebraically independent family $\pi,\zeta(3),\zeta(5),\ldots$ over the algebraic numbers.

## The systems and their periods

Fix a length cutoff $N\ge1$. Write $V_N,P_N,H_N$ for the system, comparison point and Betti group in the odd-zeta paper. Its comparison field $M_N=\overline{\mathbb Q}(P_N)$ contains $\pi$ and the multiple zeta values of weight through $N$. Its transcendence degree is $\dim H_N$ by the comparison torsor and Proposition 5.1. On the dyadic side the Galois image is Zariski dense in $H_N$ after the field extensions in that paper and remains so after further finite extension. Write $U$ for the unipotent kernel of $H_N\to\mathbb G_m$ on the Tate line. By §4.1, the characters on $U^{\rm ab}$ are powers $t^j$ of that Tate character with odd $j\ge3$. The exclusion of $j=1$ is crucial.

Add the relative cohomology of $(\mathbb G_m,\{1,\alpha_j\})$ for each $j$ and of $(E_i,\{O,P_{i1},\ldots,P_{im_i}\})$ for each $i$, using ordinary cohomology if $m_i=0$. These are smooth varieties with smooth reduced boundary divisors of points. Direct sums with $V_N$ are allowed by the period theorem. We describe the Galois matrices on the duals of the relative first cohomologies, which merely replaces each corresponding representation by its contragredient. The comparison matrix and its inverse transpose generate the same field.

Choose closed cycles followed by paths from the base point to the marked points. Relative de Rham classes from functions on the marked set give the identity block on path boundaries after a choice of signs. The torus contributes $2\pi i$ and $t_j$ by integration of $dx/x$. For a curve the closed periods can be taken to be the two periods and two quasiperiods above. We give details because the usual second-kind form has a pole at the starting point.

Omit the curve index and choose an auxiliary algebraic point $Q$ with logarithm $q$, avoiding $O$ and $\pm P_j$ for every $j$. Use the forms $dz$ and $-\wp(z+q)\,dz$. They are algebraic and regular on $E\setminus\{-Q\}$. Removing this one point induces an isomorphism on first cohomology by the residue sequence, since the point class generates degree two. It induces an isomorphism on the relative first cohomology as well by the exact sequences of the pairs. Thus the two forms, with zero boundary corrections, give algebraic relative classes. Their periods on closed cycles have nonzero determinant by Legendre, so they lift a basis of the absolute classes. The path periods are
$$
 u_j,\qquad
 \zeta_E(u_j+q)-\zeta_E(q)
 =\zeta_E(u_j)+\frac{\wp'(u_j)-\wp'(q)}{2(\wp(u_j)-\wp(q))}.
$$
The correction is algebraic. Paths can be chosen with the specified lifts avoiding the extra pole. See [Bertolin and Waldschmidt, §3, Table 1](https://arxiv.org/pdf/2504.14048) for the addition formulas. Hence the combined comparison field is generated by $M_N$ and the displayed list in the theorem, using Legendre to eliminate $\eta_{i2}$.

## Computing the joint dyadic group

Work over a common number field $K$ large enough for the systems, points and markings, enlarging further so the arithmetic Zariski closure $G$ is connected. Here markings mean the chosen algebraic maps and boundary data, without requiring Galois to fix the Betti cycles. All group dimensions may be computed over $\mathbb Q_2$. Write $W_i=V_2(E_i)$ for the rational Tate module. The common reductive image on the Tate line and the $W_i$ is
$$
 R=\{(t,g_1,\ldots,g_r):\det g_i=t,\quad g_i\in\mathrm{GL}(W_i)\}.
$$
This follows from [Lombardo, Theorem 1.1](https://arxiv.org/pdf/1501.04600) for two or more curves, Serre's open image theorem for one as recalled in the period paper, and cyclotomic density for no curves. The determinant identification is the Weil pairing. In particular $\dim R=1+3r$.

On relative homology each marked point supplies an extension of the trivial representation by the corresponding Tate module. With vector-space splittings, the translation coordinates lie in
$$
 V=\mathbb Q_2(1)^s\ \oplus\ \bigoplus_i W_i^{m_i}.
$$
They are the Kummer cocycles. Indeed a path from the identity to a point lifts under multiplication by $2^a$ starting at the identity. Its endpoint is a $2^a$-division point. Changing the path by a closed cycle changes this endpoint by the cycle modulo $2^a$ under the standard identification with $2^a$-torsion. This identifies the fiber of the boundary generator in relative homology modulo $2^a$ with the division torsor. The identification is Galois compatible by comparison with the finite étale multiplication covers, whose monodromy on paths factors through abelianization modulo $2^a$. Taking compatible lifts gives the claimed cocycles, up to the common choice of boundary sign.

Within each collection of copies of a given module the classes are linearly independent in continuous Galois cohomology over $\mathbb Q_2$. For the elliptic points apply the Kummer injections from $E_i(K)/2^a E_i(K)$, and for the logarithms use $K^\times/(K^\times)^{2^a}$. In the latter case work inside a finitely generated group of $S$-units containing all $\alpha_j$. It injects after taking the indicated quotients since a root in $K$ of an $S$-unit is again an $S$-unit. If a linear combination of the cocycles is a coboundary, clear dyadic denominators of the coefficients and of the cobounding vector and reduce at every level $a$. The resulting relation vanishes in the dyadic completion of the finitely generated point group by Mordell–Weil, or of the unit group. Independence modulo torsion survives tensoring the free part with $\mathbb Q_2$, proving the assertion.

Use a Levi splitting of $H_N$ as in the odd-zeta paper. The common Tate character places $G$ inside $(U\times V)\rtimes R$, where $R$ acts on $U$ through $t$. The projections onto $H_N$ and $R$ are surjective. Put $B=\ker(G\to R)$.

* The projection of $B$ to $U$ is all of $U$. Otherwise quotienting $H_N$ by the projected normal subgroup would give a quotient of the reductive group $R$ with nontrivial connected normal unipotent subgroup, impossible.
* The projection of $B$ to $V$ is an $R$-submodule. If proper, a nonzero equivariant map from $V$ to a simple constituent kills it by complete reducibility. The constituents of different types are distinguished by the separate $\mathrm{SL}_2$ factors and the Tate character, and each has scalar endomorphisms. The map therefore takes a nonzero linear combination of one collection of copies. The corresponding pushed-out extension is trivial on $B$, hence factors through $R$ and splits by reductivity. This contradicts the Kummer independence just proved.
* The image of $B$ in $U^{\rm ab}\times V$ is $R$-stable since inner conjugation by $U$ disappears there. It surjects on both factors. They have no simple constituent in common by the character calculation and the nontrivial $\mathrm{SL}_2$ actions. Thus this image is the full product. Also $B$ contains $[U,U]\times\{0\}$, because commutators of lifts from $U$ have zero $V$-coordinate and generate the derived subgroup. Hence $B=U\times V$.

Theorem 7.3 applied to the direct sum now gives transcendence degree at least
$$
 \dim G=\dim H_N+s+3r+2\sum_i m_i.
$$
The comparison-field calculation gives exactly that upper bound. The new entries are therefore independent over $M_N$. Any polynomial relation over $M$ would involve only finitely many ordinary multiple zeta values, hence would already occur for some $N$. This proves the theorem. $\square$

## A case of the split semi-elliptic logarithms conjecture

[Bertolin and Waldschmidt, Conjecture 2.4](https://arxiv.org/pdf/2504.14048#page=5) follows in the non-CM case $m=n$, where all the elliptic arguments represent algebraic points. Their independence assumptions are on the logarithms themselves. To pass to our hypotheses, choose from the ordinary logarithms a basis modulo $2\pi i\mathbb Q$ and from the elliptic logarithms a basis modulo the rational span of the two periods. Exponentiation identifies these quotients with the respective point groups modulo torsion on the spans in question. The selected logarithms satisfy our assumptions. Augment the bases by $2\pi i$ and the two periods respectively. The entire augmented list is algebraically independent over $\overline{\mathbb Q}$ by the theorem and transcendence of $\pi$. The original logarithms are full-row-rank rational linear combinations in the two separate blocks, so are algebraically independent too. This reasoning does not address the alternative hypothesis in which only the Weierstrass zeta value is algebraic.

For example take $y^2=x^3-x+1$ with $P=(0,1)$, rescaling the vertical coordinate by two for the convention above. The invariant $j=-6912/23$ is nonintegral, excluding complex multiplication by integrality of singular moduli. Doubling gives $x(2P)=1/4$, excluding torsion by [Nagell–Lutz](https://www.mathe2.uni-bayreuth.de/stoll/lecture-notes/IntroductoryNumberTheory.pdf#page=58). Thus $\log 2,\log 3$, the two periods, the first quasiperiod, any logarithm of $P$ and its Weierstrass zeta value are seven algebraically independent numbers over $M$.

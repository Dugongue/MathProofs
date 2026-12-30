# Differential independence under arbitrary formal substitutions

Let $X$ be a smooth connected complex projective variety of dimension greater than one. Suppose that $\kappa(X)\ge0$ or that $X$ has a nonzero holomorphic form of positive even degree. Put
$$
 x_n=[\operatorname{Sym}^n X],\qquad
 Z_X(t)=1+\sum_{n\ge1}x_nt^n .
$$
Use either the Grothendieck ring of varieties or its quotient by the affine line class. By [Independent symmetric powers](../IndependentSymmetricPowers/README.md) the $x_n$ for $n\ge1$ are algebraically independent. Let $F$ be the fraction field of the subring they generate over $\mathbb Z$. This choice makes no domain assumption on the ambient ring.

**Theorem.** In $F((t))$, form the differential subfield
$$
 \mathcal B_F=
 \bigcup_{\mathbb Q\subseteq L\subseteq F,\ 
          \operatorname{trdeg}_{\mathbb Q} L<\infty} L((t)).
$$
All the series
$$
 Z_X(\phi(t)),\qquad
 0\ne\phi\in tF[[t]]\cap\mathcal B_F ,
$$
are jointly differentially algebraically independent over $\mathcal B_F$ for $d/dt$. In other words, their derivatives of all orders, including order zero, are jointly algebraically independent. In particular the differential transcendence degree of $F((t))$ over $\mathcal B_F$ is the cardinality of the continuum.

The subfield contains both $F$ and $\mathbb Q((t))$. The theorem allows substitutions of arbitrary positive order, repeated leading terms, nonlinear substitutions tangent to the identity and simultaneous substitutions such as $t$ and $-t$. Its scope includes all rational-coefficient formal substitutions with zero constant term except the zero series. We give a second argument in §4 which works under a weaker hypothesis on the coefficients and a restriction on leading terms.

## 1. A formal independence lemma

Let $K\subseteq F$ be fields of characteristic zero. Define $\mathcal B$ by the same union as above with $K$ replacing $\mathbb Q$. Finite composita preserve finite transcendence degree, and formal differentiation preserves each $L((t))$, so this is a differential field. Let
$$
 f_i(t)=\sum_{n\ge0} a_{i,n}t^n\ \in F[[t]]
$$
be any collection whose positive-index coefficients are jointly algebraically independent over $K$. Then the family $f_i(\phi)$ indexed by all pairs $(i,\phi)$ with $0\ne\phi\in tF[[t]]\cap\mathcal B$ is differentially algebraically independent over $\mathcal B$.

Write $D=z\,d/dz$ on the source series. It suffices to prove algebraic independence of the quantities
$$
 J_{i,\phi,j}=(D^j f_i)(\phi)
 =\sum_{n\ge0} n^j a_{i,n}\phi^n,\qquad j\ge0,
$$
with $n^0=1$. Indeed $dJ_{i,\phi,j}/dt=(\phi'/\phi)J_{i,\phi,j+1}$, so up to each finite order the change between the two systems of jets is triangular with nonzero diagonal over $\mathcal B$.

Suppose there is a relation $P$ in finitely many distinct jet variables, of smallest possible total degree among nonzero polynomial relations. Its coefficients and its substitutions all lie in $L((t))$ for a single $L$ of finite transcendence degree over $K$. Enlarge $L$ by the finitely many constant coefficients $a_{i,0}$ involved. Denote by $P_{i,\phi,j}$ the partial derivative in the corresponding variable evaluated at the jets. Every variable on which $P$ depends has nonzero evaluated partial derivative, by characteristic zero and minimality.

Extend all the positive-index coefficients to a transcendence basis of $F/K$. There is a finite subset of the basis over which $L$ is algebraic after adjoining $K$. Indeed a finite transcendence basis of $L/K$ uses only finitely many ambient basis elements in the algebraic equations for its members. For a fixed active label $i$ and every sufficiently large $N$, the derivation with value one on $a_{i,N}$ and zero on the rest of the ambient basis therefore kills $L$. It extends uniquely over the algebraic extension by separability. Applying it coefficientwise to the relation gives
$$
 \sum_{\phi,j} P_{i,\phi,j}\,N^j\phi^N=0
 \qquad\text{for every sufficiently large }N .
$$
All sums after coefficientwise differentiation are valid because the inner series have positive order.

Over the field $F((t))$, sequences $N\mapsto N^j\alpha^N$ with distinct pairs $(\alpha,j)$ and $\alpha\ne0$ are linearly independent even on any integer tail. To see this, group by $\alpha$ and use the forward shift $S$. On $\alpha^N$ times a polynomial in $N$, $S-\alpha$ lowers the polynomial degree and $S-\beta$ preserves the degree with nonzero leading multiplier if $\beta\ne\alpha$. Kill every group except one by sufficiently high powers of the corresponding operators. A nonzero polynomial cannot vanish on an integer tail. This proves the independence and contradicts the displayed identity.

## 2. Size of the family

Apply §1 with $K=\mathbb Q$ to the indicated independent classes. The field $F$ is countable. Thus $F((t))$ has at most continuum cardinality, while the substitutions $t+\sum_{n\ge2}\epsilon_nt^n$ with $\epsilon_n\in\{0,1\}$ already give a continuum of differentially independent elements. This proves the theorem. The same proof applies simultaneously to any number of series with jointly independent positive-index coefficients.

## 3. A weaker coefficient hypothesis

For a single series $f=\sum a_nt^n$ suppose only that $K(a_0,a_1,\ldots)$ has infinite transcendence degree over $K$. With $\mathcal B$ as in §1, the series $f(\phi)$ are still jointly differentially algebraically independent over $\mathcal B$ as $\phi$ runs over the nonzero substitutions in $tF[[t]]\cap\mathcal B$ with **positive rational leading coefficient**.

Take a minimal relation as before, dropping the label $i$, and choose $L$ as in §1. Infinitely many indices $N$ satisfy
$$
 a_N\text{ transcendental over }L(a_0,\ldots,a_{N-1}).
$$
Otherwise adjoining the whole sequence to $L$ would add only finite transcendence degree. For each such $N$ there is a derivation $\delta$ of $F$ killing that preceding field with $\delta(a_N)=1$, by completing $a_N$ to a transcendence basis over the preceding field. Later coefficients need not be killed. Differentiating yields
$$
 0=\sum_{n\ge N}\delta(a_n)R_n(t),\qquad
 R_n(t)=\sum_{\phi,j}P_{\phi,j}(t)n^j\phi(t)^n .
$$

We prove $\operatorname{ord}_t R_n=mn+c$ for all sufficiently large $n$, where $m$ is the smallest order of an active substitution and $c$ is an integer. For those substitutions of order $m$ put
$$
 E_n(t)=\sum_{\operatorname{ord}_t\phi=m,\ j}
 P_{\phi,j}(t)n^j\big(\phi(t)/t^m\big)^n .
$$
The valuations are bounded below uniformly by the smallest valuation of the partials. The sequence is not identically zero by the shift argument of §1, since the bases $\phi/t^m$ are distinct. Let $c$ be the smallest Laurent exponent whose coefficient sequence is not identically zero. By the binomial expansion of each unit $q(1+w(t))$ with $w\in tF[[t]]$, this coefficient has the form
$$
 \sum_q q^n p_q(n)
$$
for finitely many distinct positive rationals $q$ and polynomials $p_q$ over $F$. Indeed only finitely many binomial terms can affect a fixed Laurent coefficient. This sequence is eventually nonzero. Apply a rational linear functional on the finite-dimensional rational span of the polynomial coefficients preserving a nonzero leading coefficient of the polynomial at the largest active $q$. The resulting rational sequence is eventually nonzero by exponential dominance over lower bases. This argument needs no ordering of $F$.

Thus $\operatorname{ord}_t E_n=c$ eventually. All substitutions of larger order contribute to $R_n$ only in orders at least $(m+1)n$ plus a fixed lower bound. This proves the valuation formula. For a sufficiently large selected $N$, the $n=N$ term in the differentiated relation has strictly smaller valuation than every later nonzero term, an impossibility. This proves the assertion.

## 4. A separate motivic application using only infinite rank

One can obtain the restricted substitution result directly in a field-valued motivic measure using [Vladimir Shein, *Singularities of symmetric powers and irrationality of motivic zeta functions*, Lemma 3.8 and proof of Theorem 1.2](https://arxiv.org/pdf/2508.15065#page=15). For $X$ in the range of the theorem above, the measure used there sends $x_n$ to a basis monomial $[g_n]$ in the group algebra of a multiplicative group of rational functions in an auxiliary variable $s$. The elements $g_n$ are integral polynomials of constant term one, of unbounded degree, and for each fixed weight the coefficients are bounded independently of $n$. We distinguish the basis monomial $[g_n]$ from the ordinary polynomial $g_n(s)$.

The subgroup generated by the $g_n$ has infinite rank. Otherwise the formal logarithms $\log g_n\in s\mathbb Q[[s]]$ would span a finite-dimensional rational vector space. On such a space truncation through some fixed order is injective, by the descending chain of kernels and their zero intersection. But through that order there are only finitely many possible truncations of $g_n$ by integrality and boundedness, hence only finitely many logarithm truncations. This would give only finitely many $g_n$, contradicting unbounded degree.

Consequently there are infinitely many multiplicatively independent $g_n$. Their basis monomials are algebraically independent over $\mathbb Q$ since distinct products are distinct basis elements. Take $F$ to be the fraction field of the rational group algebra of the generated subgroup, a domain by unique factorization of the underlying rational functions and the constant-term normalization. This is countable. Section 3 gives a continuum of differentially independent substituted series even in this particular motivic image, over the corresponding $\mathcal B_F$. This last argument does not require joint algebraic independence of all the symmetric-power classes.

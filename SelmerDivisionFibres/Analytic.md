# Exact Mellin orders of dilated modular differentials

For a rational elliptic curve, the same relative endpoint period space supports a precise range of Mellin jets after modular degeneracy pullbacks. Two prime dilation scales give an unconditional classification by powers of polynomial ideals at every rational Mellin parameter. At fixed raised level the classification respects the full Fricke involution. Three separate prime dilations also distinguish the primitive complex zero divisor from common artificial zeros away from rational parameters.

## Modular realization and the endpoint space

Fix $E/\mathbb Q$ of conductor $N$, its normalized newform $f$, and $\phi:X_0(N)\to E$ with $\phi(\infty)=0$. Choose a rational differential $\omega_E$ on $E$ with $\phi^*\omega_E=2\pi i c f(w)\,dw$, where $c\ne0$. Write $A(z)=\Lambda_E(1+z)$. Let $p,q$ be distinct primes prime to $N$, take integers $a,b\ge0$, and set $M=Np^aq^b$.

For $P(X,Y)=\sum_{i=0}^a\sum_{j=0}^b c_{ij}X^iY^j\in\mathbb Q[X,Y]$, define
$$
f_P(w)=\sum_{i,j}c_{ij}p^iq^j f(p^iq^jw),\qquad
A_P(z)=A(z)P(p^{-z},q^{-z}).
$$
By the change of variables in the Mellin integral, $A_P$ is the completion of $f_P$ using $N$ as the common normalization. The completion at $M$ is $(M/N)^{(1+z)/2}A_P(z)$. This unit preserves all orders. The first Fourier coefficient of $f_P$ is $P(0,0)$. If $P\ne0$, the least $p^iq^j$ among its nonzero terms gives a nonzero coefficient of $f_P$, since these positive integers are distinct. [Atkin–Lehner background and oldform Fricke action](https://arxiv.org/pdf/2110.04078#page=16).

For integer $c_{ij}$, write $\pi_{ij}:X_0(M)\to X_0(N)$ for the degeneracy map represented by $w\mapsto p^iq^jw$. The sum $\Phi_P=\sum_{i,j}[c_{ij}]\phi\circ\pi_{ij}$ uses the group law of $E$ and satisfies $\Phi_P^*\omega_E=2\pi i c f_P(w)\,dw$. For rational coefficients, multiply by a common denominator to realize a nonzero scalar multiple of this differential. A nonzero $P$ gives a finite surjective map of smooth projective curves.

The period space from trace divisors is the same for every such map to $E$. To see this, a rational divisor of degree zero maps to a rational point of $E$. Conversely, for each $R\in E(\mathbb Q)$, a closed point above $R$ of degree $d$ gives a rational trace divisor which maps to $dR$ after subtracting $d[\infty]$. Absolute periods span the same rational period space, because a degree-$e$ map induces a pushforward on absolute first homology whose image contains $eH_1(E,\mathbb Z)$. One can take transfers of cycles avoiding the finitely many branch values. Thus the span of relative periods modulo the algebraic span of absolute periods agrees for all the maps, after using the pullback of the same $\omega_E$. [EndpointMoments.md](../EndpointMellinMoments/EndpointMoments.md).


## Two-prime classification at rational parameters

Fix $\tau\in\mathbb Q$, set $x_\tau=p^{-\tau},y_\tau=q^{-\tau}$, and let $K_\tau=\mathbb Q(x_\tau,y_\tau)$. Write $\mathfrak m_\tau$ for the kernel of evaluation at $(x_\tau,y_\tau)$ on $\mathbb Q[X,Y]$. The order of the polynomial composed with the dilation arc is
$$
\operatorname{ord}_{z=\tau}P(p^{-z},q^{-z})
=\max\{d\ge0:P\in\mathfrak m_\tau^{\,d}\}.
\tag{1}
$$
In particular $P$ adds precisely this order to the primitive Mellin germ. At $\tau=0$ the ideal is $(X-1,Y-1)$.

Indeed $p^{-z}-x_\tau$ and $q^{-z}-y_\tau$ have first derivatives $-x_\tau\log p,-y_\tau\log q$. Let $H_d(U,V)$ be the first nonzero total-degree Taylor part of $P(x_\tau+U,y_\tau+V)$. It is homogeneous of degree $d$ over $K_\tau$. The ratio $\log p/\log q$ is irrational by prime factorization and hence transcendental by Gelfond–Schneider, since $q^{\log p/\log q}=p$. Therefore
$$
H_d(-x_\tau\log p,-y_\tau\log q)\ne0.
$$
This proves the order locally in Taylor coordinates. Over a normal splitting field of $K_\tau$, the evaluation ideal becomes the intersection of the ordinary point ideals at the distinct conjugate pairs. Those ideals are pairwise comaximal. Their intersection to the $d$-th power equals the intersection of their $d$-th powers. Because $P$ is rational, order at least $d$ at the real evaluation point gives order at least $d$ at every conjugate point. Contracting the extended ideal proves (1). [Baker, opening discussion of Gelfond–Schneider](https://www.cambridge.org/core/journals/mathematika/article/linear-forms-in-the-logarithms-of-algebraic-numbers/55674A9E93007ADD34DCEDC12EA4FB4D), [2026 formalization of Gelfond–Schneider](https://arxiv.org/abs/2603.24823).

For $\tau=h/k$ in lowest terms, $k>0$, if at least one of $p,q$ does not divide $k$, then
$$
\mathfrak m_\tau=(X^k-p^{-h},\,Y^k-q^{-h}).
\tag{2}
$$
For example take $q\nmid k$. The field $\mathbb Q(x_\tau)=\mathbb Q(p^{1/k})$, since $h,k$ are coprime. Its degree is $k$ by the Eisenstein polynomial $T^k-p$. It is unramified at $q$, because $q$ divides neither $k$ nor $p$ and so does not divide that polynomial's discriminant. Over any completion above $q$, adjoining $y_\tau$ forces a valuation with denominator $k$. Its ramification index is accordingly a multiple of $k$, and its degree is at most $k$ from $T^k-q^{-h}$. Thus the two-coordinate field has degree $k^2$. Reduction modulo the two monic polynomials in (2) gives a spanning set of $k^2$ monomials, proving equality of the ideals. Formula (1) holds at every rational $\tau$, including when both primes divide the denominator.

## Complete finite jet realization

For each rational $\tau$ and $n\ge0$, the attainable coefficient of $(z-\tau)^n$ in $P(p^{-z},q^{-z})$ belongs to the direct sum
$$
\bigoplus_{i+j=n}K_\tau(\log p)^i(\log q)^j\ \subset\ \mathbb R.
\tag{3}
$$
Conversely, one can prescribe arbitrary elements of these spaces for all $0\le n<d_\tau$ at finitely many distinct rational $\tau$, independently, with a single rational polynomial $P$ satisfying $P(0,0)=1$.

Use the formal coordinates $U=\log(X/x_\tau)$, $V=\log(Y/y_\tau)$ at each evaluation point, with constant terms zero. To finite order these formal power series have coefficients in $K_\tau$ and their invertible linear terms make them a change of coordinates in the truncated local ring. On the dilation arc they become $-(\log p)(z-\tau)$ and $-(\log q)(z-\tau)$ exactly. Their homogeneous degree $n$ pieces give precisely (3), with uniqueness of the coefficients by transcendence of the log ratio. Assign the requested truncated bivariate polynomials in these coordinates at the indicated points and their conjugates, with conjugate coefficients. Points from different rational $\tau$ have disjoint conjugacy sets, since the moduli of the conjugate $X$-coordinates are $p^{-\tau}$. Include the origin as a separate point with constant value 1. The Chinese remainder theorem over a common finite normal field solves these pairwise comaximal jet conditions. Averaging the solution over Galois gives a rational polynomial with the same jets and normalization.

In particular one can independently prescribe **exact** nonnegative additional orders at any finite set of rational parameters, by making the earlier target coefficients zero and the desired leading ones nonzero. This controls the factor multiplying $A(z)$ even if the primitive germ vanishes there. The construction may increase the source level to accommodate its bidegree.


## Fixed level and fixed local signs

The full Fricke action on the normalized basis $f_{ij}=p^iq^j f(p^iq^j w)$ sends $f_{ij}$ to $\eta f_{a-i,b-j}$, where $\eta$ is the eigenvalue of $f$ under the weight-two Fricke operator at $N$. There is also a separate reversal for each newly added prime power, whenever its exponent is positive. For $p^a$ represent its Atkin–Lehner operator at $M$ by
$$
W=\begin{pmatrix}p^a\alpha&\beta\\M\gamma&p^a\delta\end{pmatrix},\qquad \det W=p^a.
$$
For $d=p^iq^j$, $d'=p^{a-i}q^j$, and $B_d=\operatorname{diag}(d,1)$, one has
$$
p^{-i}B_dWB_{d'}^{-1}
=\begin{pmatrix}p^i\alpha&q^j\beta\\Nq^{b-j}\gamma&p^{a-i}\delta\end{pmatrix}
\in\Gamma_0(N).
$$
In weight two with normalized slash action $f|_2 B_d=d f(dw)$, a positive scalar matrix acts trivially. Thus $W$ reverses $i$ with no scalar, and the calculation for $q^b$ reverses $j$. For an exact prime-power divisor $Q$ of $N$, conjugating a determinant-$Q$ Atkin–Lehner matrix at $M$ by $B_d$ gives one at level $N$, since $M/d$ is still divisible by $N$. Consequently the primitive local signs stay unchanged. The full Fricke formula also follows directly from substituting $w\mapsto-1/(Mw)$. [Ishitsuka–Ito–Yoshikawa, Appendix A.2, local oldform action](https://arxiv.org/pdf/2110.04078#page=16).

The bidegree-$(a,b)$ rectangle has the rational basis
$$
B_{ij}(X,Y)=(X-1)^i(X+1)^{a-i}(Y-1)^j(Y+1)^{b-j},\qquad
0\le i\le a,\quad 0\le j\le b.
$$
The separate reciprocal involutions $P\mapsto X^aP(X^{-1},Y)$ and $P\mapsto Y^bP(X,Y^{-1})$ act on $B_{ij}$ by $(-1)^i$ and $(-1)^j$, respectively. Independence follows in each variable by dividing by $(X+1)^a$ and using distinct powers of the nonconstant rational function $(X-1)/(X+1)$, and likewise in $Y$. At $(1,1)$ the first nonzero homogeneous term of $B_{ij}$ is $2^{a+b-i-j}(X-1)^i(Y-1)^j$. Thus there is no cancellation among the lowest-degree terms of distinct basis vectors of the same total degree. Formula (1) proves that in the expansion $P=\sum_{i,j}u_{ij}B_{ij}$, the added central order is exactly
$$
\min_{u_{ij}\ne0}(i+j).
$$
In the simultaneous local-sign eigenspace $(\sigma_p,\sigma_q)$, the codimension of the additional-order-$\ge d$ subspace is exactly the number of pairs in the rectangle with $(-1)^i=\sigma_p$, $(-1)^j=\sigma_q$, and $i+j<d$. If an exponent is zero, omit that local sign and use the only index zero.

In particular, the basis polynomials $(-1)^{i+j}B_{ij}$ have integer coefficients and constant term 1. They produce normalized oldforms and actual maps to the same $E$, at one fixed source level. Holding all local signs fixed fixes the parity of the additional central order but still allows every sum of the two allowed indices. Taking both new local signs positive preserves the primitive functional-equation sign and yields every even order up to $2\lfloor a/2\rfloor+2\lfloor b/2\rfloor$. For clarity, the completion at $M$ satisfies
$$
\Lambda_{M,f_P}(1+z)=\epsilon_E\sigma_p\sigma_q\Lambda_{M,f_P}(1-z).
$$
This follows from reciprocity and the factor $(p^aq^b)^{(1+z)/2}$ in the completion formula. It concerns the displayed oldform Mellin function. The Hasse–Weil function of the target $E$ is the primitive one.


## Primitive complex divisor from three prime dilations

Take three distinct primes $p,q,\ell$ prime to $N$ and nonzero single-variable polynomials $P_v\in\mathbb Q[T]$, one for each $v$. Let $A_v(z)=A(z)P_v(v^{-z})$. Each arises from one of the same-target modular maps above, after denominator clearing. Then for every $z_0\notin\mathbb Q$,
$$
\operatorname{ord}_{z=z_0}A(z)=\min_{v\in\{p,q,\ell\}}\operatorname{ord}_{z=z_0}A_v(z).
\tag{4}
$$
At $z_0=h/k\in\mathbb Q$ in lowest terms with $k>0$, the minimum in (4) is instead the primitive order plus
$$
\min_{v\in\{p,q,\ell\}} \operatorname{mult}_{\,T^k-v^{-h}}(P_v).
\tag{5}
$$
Thus the common analytic zero divisor of the three oldform functions gives the full primitive divisor after an explicit polynomial correction supported on finitely many rational shifts.

A simultaneous artificial zero would make $p^{-z_0},q^{-z_0},\ell^{-z_0}$ algebraic, because they are the roots of the three rational polynomials. The real logarithms of the three distinct primes are $\mathbb Q$-linearly independent by unique factorization. If $z_0\notin\mathbb Q$, the complex numbers $1,-z_0$ are also $\mathbb Q$-linearly independent. The six exponentials theorem then makes at least one of $p,q,\ell,p^{-z_0},q^{-z_0},\ell^{-z_0}$ transcendental, a contradiction. This includes every nonreal $z_0$. At a rational shift, $v^{-h/k}$ has $v$-adic valuation $-h/k$, forcing local ramification degree at least $k$ over $\mathbb Q_v$ and hence global degree at least $k$. It has degree at most $k$ from its binomial equation, so $T^k-v^{-h}$ is its irreducible polynomial over $\mathbb Q$. The local complex map $z\mapsto v^{-z}$ has derivative $-\log(v)v^{-z}\ne0$, preserving zero multiplicity. This proves (5). Each polynomial has finitely many positive real roots and $v^{-\tau}$ is one-to-one for real $\tau$, so the correction has finite support. [Ramachandra, six exponentials](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/14/1/96606/contributions-to-the-theory-of-transcendental-numbers-i), [Waldschmidt, six exponentials and the two-prime conjecture](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/dalag.pdf#page=34).

There are two distinct transcendence questions here. For (4) with arbitrary filters at just $p,q$, the corresponding universal claim is that simultaneous algebraicity of $p^{-z_0}$ and $q^{-z_0}$ forces $z_0\in\mathbb Q$. It is the two-prime instance of the Four Exponentials Conjecture. For the order classification (1) with three or more dilation variables, the analogue for *every* polynomial at the center is equivalent to algebraic independence of the projective ratios $\log p_i/\log p_1$ for $i>1$. In one direction evaluate the first homogeneous Taylor part on the logarithmic tangent. In the other, homogenize a rational polynomial relation among the ratios and evaluate the corresponding homogeneous polynomial in the variables $X_i-1$. A relation cancels the initial order on the dilation arc. Baker's theorem proves independence of linear forms in the logs over the algebraic numbers, so the first-order test extends to any number of distinct primes. [Baker](https://londmathsoc.onlinelibrary.wiley.com/doi/pdf/10.1112/S0025579300003971).

## Scope for complex BSD

The algebraic order in (1), the fixed-sign classification and the rational correction in (5) quantify the vanishing introduced by actual modular maps with the same target and relative endpoint period space. They yield a finite exact comparison for the oldform factors. The complex BSD rank statement concerns the primitive $A$, whose order enters as the common term in all these comparisons. The endpoint data would have to identify the primitive term and force its initial vanishing, a different input from algebraic control of the degeneracy factors.

The two-dilation Schwartz result of [TwoDilations.md](../EndpointMellinMoments/TwoDilations.md) identifies the ambient moment-zero subspace. Here the filtration is computed in an algebraic family of modular differentials, including the exact first nonzero coefficient of each factor. Wang's real-zero and finite period tests concern the cusp-form space analytically. Naccarato's November 2026 conditional result gives analytic rank in $\{2,4\}$ for infinitely many quadratic twists of each fixed rational elliptic curve under the relevant RH. The result leaves the rank-four alternative unresolved. The exact primitive second derivative of $234446\mathrm{a}1$ remains the separate concrete gap. [Wang](https://arxiv.org/abs/2611.02933), [Naccarato](https://arxiv.org/abs/2611.21447), [Kezuka–Zagier, §4](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf#page=10).

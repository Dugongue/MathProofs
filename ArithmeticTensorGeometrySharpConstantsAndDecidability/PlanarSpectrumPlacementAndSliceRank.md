# Euclidean spectral points on algebraic-complexity tensors: cut averages, the placement game, and a sharper planar slice-rank exponent

## Results

| # | Statement (one line) | Status | Inputs |
|---|---|---|---|
| 1 | For every compatible Euclidean system and every placement, the spectral point $F_S$ on any tensor asymptotically equivalent to a direct sum of shared-label products satisfies $F_S(T)\le\prod_c r_c(T)^{\pi(c)}\le\max_c r_c(T)$, with $\pi$ the normalized hyperplane-cut measure; equality in the first step for a single label product. | PROVED | [EG] Thm 1.1 (announced) |
| 1.1 | Consequences: Euclidean points never certify asymptotic or border rank above the largest flattening rank on this class; every Euclidean point gives the group-algebra tensor of any finite group $G$ the value $\lvert G\rvert$, the same as the unit tensor $\langle\lvert G\rvert\rangle$; given $\omega=9/4$, $\langle\lvert G\rvert\rangle\lesssim T_G$ but $T_G\not\lesssim\langle\lvert G\rvert\rangle$ for nonabelian $G$. | PROVED | [EG] Thm 1.1; Wedderburn (KNOWN); for strictness [MM] Cor. 11.1 (announced) |
| 1.2 | Realizable cut distributions $\pi$: on three sites every point of the closed simplex occurs (planar placements); on $k\ge4$ sites the closure of the realizable set (any Hilbert space dimension) misses the uniform distribution on singleton cuts. | PROVED | unconditional |
| 2 | General solution of the Chapter 7 placement problem on three sites: the planar test for $Y_0\lesssim\bigoplus_iY_i$ (label products) over all placements and systems is exactly the family $\psi_\theta(Y_0)\le\sum_i\psi_\theta(Y_i)$, $\theta$ in the simplex; closed form of the optimal triangle for arbitrary wire-size vectors; slice rank shows the single-wire bounds are never sharp. | PROVED | [EG] Thm 1.1; Tao's slice-rank lemma (KNOWN) |
| 3 | Steiner-point packing improves the capstone slice-rank theorem (book Thm 12.2): $\operatorname{sr}(Z)\ge d^{(3\sqrt3\rho-\sqrt{16-9\rho^2})/4}$ with $\rho=1-3(\alpha+\beta)-2\log3/\log d$; limiting exponent $(3\sqrt3-\sqrt7)/4\approx0.6376$ instead of $1/2$. | PROVED | [AT] Thm 1.1 = book Cited result 9.2 (announced) |
| 4 | Optimality: at every triangle placement, the orientation-grouped single-auxiliary-site packing cannot prove an exponent above $(3\sqrt3-\sqrt7)/4$; the equilateral triangle is optimal. | PROVED | unconditional (plane geometry) |
| R | Rectangular exponent from the tripod inequality: [MM] Prop. 8.1 plus one Cauchy–Schwarz step gives $\log\tilde R(T_{a,b,c})\le\lambda^*$ and $\tilde R(T_{a,b,c})=ac$ when $\log b\,\log(ac)\le\log a\log c$. | KNOWN (Amanov–van den Berg–Zuiddam, arXiv 2610.30054); new short derivation, conditional on [MM] Prop. 8.1 | [MM] Prop. 8.1 (announced) |

References used throughout. The book is "Arithmetic Tensor Geometry Done Right" (cited by chapter and item number). [EG] is "Euclidean geometry in the asymptotic spectrum of tensors" (OpenAI, November 24, 2026). [AT] is "Arithmetic tensor geometry" (OpenAI, December 11, 2026). [MM] is "The matrix multiplication exponent is nine fourths" (OpenAI, November 24, 2026). [AvBZ] is A. Amanov, M. van den Berg, J. Zuiddam, "Multiplying matrices via polynomials: exposition and barriers", arXiv 2610.30054.

---

## 0. Definitions and the inputs used

**Tensors and restriction.** Sites form a finite set $S$. A tensor on $S$ has a finite-dimensional complex vector space at each site. $X\preceq Y$ means $X=(\bigotimes_{s}A_s)Y$ for linear maps $A_s$ (book Def. 1.2). $X\lesssim Y$ (asymptotic restriction) means $X^{\otimes n}\preceq\bigoplus_{i=1}^{m_n}Y^{\otimes n}$ with $\log m_n=o(n)$ (book Def. 5.3). $X\sim Y$ means $X\lesssim Y$ and $Y\lesssim X$.

**Labels.** For $\emptyset\ne I\subseteq S$ and $q\ge1$, $D_I(q)=\sum_{j=1}^q\bigotimes_{x\in I}e_j$ with trivial factors outside $I$. A *label product* is $Y=\bigotimes_\nu D_{I_\nu}(q_\nu)$. Examples: every matrix multiplication tensor $T_{a,b,c}=\sum e_{ij}\otimes e_{jk}\otimes e_{ki}$ is the product of three wires, of sizes $b$ (sites 1,2), $c$ (sites 2,3), $a$ (sites 1,3).

**Cuts.** A cut of $S$ is an unordered partition $\{A,S\setminus A\}$, nontrivial if both parts are nonempty. $r_c(T)$ is the rank of the flattening of $T$ across $c$. Each $r_c$ is a spectral point (book §5), hence monotone under $\lesssim$, additive on $\oplus$, multiplicative on $\otimes$. For a label product, $\log r_c(Y)=\sum_{\nu:\,c\text{ separates }I_\nu}\log q_\nu$ (book Thm 2.3), where $c$ separates $I$ if $I$ meets both parts.

**Spectral points** (book Def. 5.1). For nonzero $T$, $1\le\phi(T)\le R(T)$, and $\phi(T)\le\tilde R(T)$ (asymptotic rank), $\phi(T)\ge\tilde Q(T)$.

**Cited input A ([EG] Theorem 1.1; book Cited result 6.1).** For every real Hilbert space $K$ there is a compatible assignment $H(T;x)$ to tensors with legs placed in $K$ such that $H(D_I(q))=W(I)\log q$ for every finite $I\subset K$, where
$$W(I)=\sqrt{2\pi}\,\mathbb E\max_{s\in I}\langle g,s\rangle$$
with $g$ standard Gaussian in the span of $I$ (normalized so a segment gets its length; in the plane $W$ is half the perimeter of the convex hull, book Thm 4.2); for each finite $S$ of positive diameter, $H(T)=W(S)\log F_S(T)$ for a spectral point $F_S$; adjoining unused sites does not change $H$. A spectral point of the form $F_S$ is called a *Euclidean point*. Logarithms are base 2.

**Cited input B ([AT] Theorem 1.1; book Cited result 9.2).** Let $Y$ be a label product on a planar placement $S$ and $Y=Z+G+L$ a two-error decomposition (book Def. 8.1: $Z$ has entries in $2^{-b}\mathbb Z$, $G$ in $2^q\mathbb Z$, $\|L\|_F\le\varepsilon\|Y\|_F$). Put $\alpha=\log(1+3\varepsilon)$, $\beta=b/(b+q)$, $\theta=1-\alpha-\beta$. If $\theta>0$ then $Z\neq0$ and
$$\theta\,w(Y)-P(Z)\le(\alpha+\beta)\operatorname{diam}(S)\log N_Y+\Delta(S)\log3,$$
where $P(Z)=\sup_HH(Z)$ over compatible planar systems, $w(Y)=\sum_\nu\Delta(I_\nu)\log q_\nu$ and $N_Y$ is the number of entries of $Y$.

**Elementary facts used** (book): the sum bound $H(\sum_{i=1}^mT_i)\le\max_iH(T_i)+\Delta(S)\log m$ and its exact form $2^{H(\bigoplus T_i)/\Delta}=\sum_i2^{H(T_i)/\Delta}$ (Thm 5.2); feasible side lengths (Thm 7.1).

---

## 1. Euclidean points on sums of label products are cut averages

**Lemma 1.0 (Crofton form of $W$).** Let $S\subset K$ be finite, spanning a subspace of dimension $m\ge1$. There are numbers $\mu(c)\ge0$, one for each nontrivial cut $c$ of $S$, such that for every $I\subseteq S$
$$W(I)=\sum_{c\text{ separates }I}\mu(c),\qquad W(S)=\sum_{c\text{ nontrivial}}\mu(c).$$
Each $\mu(c)$ depends continuously on the placement of $S$ in a fixed $\mathbb R^m$.

*Proof.* Write $g=\lvert g\rvert u$ with $u$ uniform on the unit sphere of the span, independent of $\lvert g\rvert$. Then $\mathbb E\max_I\langle g,s\rangle=\mathbb E\lvert g\rvert\cdot\mathbb E_u\max_I\langle u,s\rangle$. Since $u$ and $-u$ have the same law, $\mathbb E_u(\max_I+\min_I)\langle u,s\rangle=0$, so $\mathbb E_u\max_I=\tfrac12\mathbb E_u\,b_I(u)$ with $b_I(u)=\max_I\langle u,s\rangle-\min_I\langle u,s\rangle$. For fixed $u$, put $A_{u,t}=\{s\in S:\langle u,s\rangle>t\}$. The set of $t$ for which the cut $\{A_{u,t},S\setminus A_{u,t}\}$ separates $I$ is the half-open interval $[\min_I\langle u,s\rangle,\max_I\langle u,s\rangle)$, of length $b_I(u)$. Hence $W(I)=\nu\{(u,t):\text{the cut of }A_{u,t}\text{ separates }I\}$ with $\nu=\tfrac12\sqrt{2\pi}\,\mathbb E\lvert g\rvert\,(\sigma\otimes dt)$. Let $\mu(c)$ be the $\nu$-measure of the $(u,t)$ inducing $c$; only nontrivial cuts separate anything, and every nontrivial cut separates $S$. For continuity: for fixed $u$ and an ordered cut $(A,S\setminus A)$ the set of inducing $t$ is an interval of length $\max(0,\min_{s\notin A}\langle u,s\rangle-\max_{s\in A}\langle u,s\rangle)$, continuous in the placement and bounded by the diameter; dominated convergence over $u$ gives continuity. $\square$

Put $\pi(c)=\mu(c)/W(S)$, a probability on nontrivial cuts (when $S$ has positive diameter).

**Theorem 1.** Let $H$ be any compatible system (cited input A), $S$ a finite placement of positive diameter, $F_S$ its Euclidean point and $\pi$ as above.

(a) For every label product $Y$ on $S$: $\log F_S(Y)=\sum_c\pi(c)\log r_c(Y)$; in particular $\min_cr_c(Y)\le F_S(Y)\le\max_cr_c(Y)$.

(b) Let $\mathcal L_S$ be the class of tensors $T$ with $T\sim\bigoplus_{i=1}^mY_i$ for some label products $Y_i$. For $T\in\mathcal L_S$,
$$F_S(T)=\sum_i\prod_cr_c(Y_i)^{\pi(c)}\ \le\ \prod_cr_c(T)^{\pi(c)}\ \le\ \max_cr_c(T).$$

*Proof.* (a) By cited input A and additivity of $H$ on tensor products (each label regarded on $S$ by adjoining trivial legs, which does not change $H$), $H(Y)=\sum_\nu W(I_\nu)\log q_\nu$. Lemma 1.0 and the crossing-label formula give $H(Y)=\sum_\nu\sum_{c\text{ sep }I_\nu}\mu(c)\log q_\nu=\sum_c\mu(c)\log r_c(Y)$. Divide by $W(S)$; the bounds follow since $\pi$ is a probability.

(b) Spectral points are monotone under $\lesssim$ (book §5), so $F_S(T)=F_S(\bigoplus Y_i)=\sum_iF_S(Y_i)$, and (a) gives the equality. Cut ranks are spectral points, so $r_c(T)=r_c(\bigoplus Y_i)=\sum_ir_c(Y_i)=:X_c$. With $x_{ic}=r_c(Y_i)$, weighted AM–GM gives $\prod_c(x_{ic}/X_c)^{\pi(c)}\le\sum_c\pi(c)x_{ic}/X_c$; summing over $i$ gives $\sum_i\prod_cx_{ic}^{\pi(c)}\le\prod_cX_c^{\pi(c)}$ (Hölder). Finally $\prod_cX_c^{\pi(c)}\le\max_cX_c$. $\square$

**Corollary 1.1.**
1. *(No Euclidean rank bound beyond flattenings.)* For $T\in\mathcal L_S$, every lower bound on $\tilde R(T)$ or on border rank obtained from Euclidean points is at most $\max_cr_c(T)$, which is itself a spectral lower bound. This covers every matrix multiplication tensor and every graph tensor on any number of sites, and all their direct sums.
2. *(Matrix multiplication; KNOWN in this form: [MM] §1.3.)* On three sites $F_S(T_{n,n,n})=n^2=F_S(D_{ABC}(n^2))$ at every placement in every system.
3. *(Group algebras.)* Let $G$ be a finite group and $T_G=\sum_{g,h}e_g\otimes e_h\otimes e_{(gh)^{-1}}$ its structure tensor on three sites. Every Euclidean point gives $F_S(T_G)=\lvert G\rvert=F_S(D_{ABC}(\lvert G\rvert))$, and all three cut ranks of $T_G$ and of $D_{ABC}(\lvert G\rvert)$ equal $\lvert G\rvert$. Moreover $D_{ABC}(\lvert G\rvert)\lesssim T_G$, and **given [MM] Corollary 11.1** $T_G\not\lesssim D_{ABC}(\lvert G\rvert)$ whenever $G$ is nonabelian, since $\tilde R(T_G)\ge\sum_\rho d_\rho^{9/4}>\sum_\rho d_\rho^2=\lvert G\rvert$.

*Proof.* (1) is Theorem 1(b) with $\pi$ a probability. (2): $T_{n,n,n}$ is the product of three size-$n$ wires; every cut of three sites crosses two of them, so $r_c=n^2$ for all three cuts, and Theorem 1(a) gives $n^2$. (3): By Wedderburn's theorem $\mathbb C[G]\cong\bigoplus_\rho M_{d_\rho}(\mathbb C)$; an algebra isomorphism transports the structure tensor by invertible maps at the three sites, and the structure tensor of $M_d(\mathbb C)$ in the matrix-unit basis (with the third site dualized as above) is $T_{d,d,d}$ (KNOWN; Cohn–Umans, "A group-theoretic approach to fast matrix multiplication", FOCS 2003). So $T_G\cong\bigoplus_\rho T_{d_\rho,d_\rho,d_\rho}\in\mathcal L_S$ and Theorem 1(b) gives $\sum_\rho d_\rho^2=\lvert G\rvert$. Cut ranks add over the direct sum to $\sum_\rho d_\rho^2$. $D_{ABC}(d^2)\lesssim T_{d,d,d}$ because $\tilde Q(T_{d,d,d})=d^2$ (Strassen, KNOWN; also the progression-free construction of book Ch. 6, p. 41), and direct sums preserve $\lesssim$. [MM] Corollary 11.1 gives a spectral point $\phi^*$ with $\phi^*(T_{a,b,c})=(abc)^{3/4}$, so $\tilde R(T_G)\ge\phi^*(T_G)=\sum_\rho d_\rho^{9/4}$. If $G$ is nonabelian some $d_\rho\ge2$, so this exceeds $\lvert G\rvert=\tilde R(D(\lvert G\rvert))$. $\square$

Thus the pair $(T_G,D(\lvert G\rvert))$ for nonabelian $G$ (for example $G=S_3$: $T_G\cong D(2)\oplus T_{2,2,2}$, compared with $D(6)$) has equal cut ranks at all cuts, equal values at every Euclidean point, and is asymptotically strictly ordered. This answers the separation question of the direction in the negative for a family central to the group-theoretic approach to $\omega$: no Euclidean measurement on three sites can separate these tensors.

**Proposition 1.2 (which cut distributions occur).**
(a) For three sites $A,B,C$, $\pi$ is the vector $\theta=(\theta_A,\theta_B,\theta_C)$ of masses of the singleton cuts, with $\theta_X=g(X)/\Delta$, $g(A)=\tfrac12(\lvert AB\rvert+\lvert AC\rvert-\lvert BC\rvert)$ (the detour gain of book Ch. 7). Every point of the closed simplex occurs for some planar placement with at least two distinct sites.
(b) For $k\ge4$ sites, in any Hilbert space, the uniform distribution on the $k$ singleton cuts is not in the closure of the set of realizable $\pi$.

*Proof.* (a) The cuts separating $\{A,B\}$ are $\{A\}$ and $\{B\}$, so $\lvert AB\rvert=\mu_A+\mu_B$ and cyclically, whence $\mu_A=g(A)$. Given $\theta$ in the simplex, take side lengths $\lvert BC\rvert=1-\theta_A$, $\lvert CA\rvert=1-\theta_B$, $\lvert AB\rvert=1-\theta_C$: they are in $[0,1]$ and sum to 2, so book Thm 7.1 realizes them (collinear allowed, a zero side meaning coincident sites), and then $\Delta=1$, $g(X)=\theta_X$; at least two sites are distinct since at most one side is zero.
(b) Normalize $W(S)=1$ and translate the first site to the origin; all $k$ sites lie in a fixed $\mathbb R^{k-1}$ and $\lvert x_i-x_j\rvert=W(\{i,j\})\le1$, a compact set. Suppose realizable $\pi_n\to$ uniform on singletons. Pass to a convergent subsequence of placements; by continuity (Lemma 1.0, and continuity of $W$) the limit placement has $W(S)=1$ and $\pi=$ uniform on singletons. Then every two-element set is separated exactly by its two singleton cuts, so all distances equal $2/k$: the limit is a regular simplex, hence affinely independent. For affinely independent points, $\{x_1,x_2\}$ and $\{x_3,\dots,x_k\}$ have disjoint convex hulls, so a hyperplane strictly separates them and an open set of $(u,t)$ induces this cut, giving it positive mass. Since $k\ge4$ it is not a singleton cut, a contradiction. $\square$

---

## 2. The placement problem of Chapter 7 on three sites

For a tensor $Y$ on $\{A,B,C\}$ and $\theta$ in the simplex put $\psi_\theta(Y)=r_A(Y)^{\theta_A}r_B(Y)^{\theta_B}r_C(Y)^{\theta_C}$, where $r_X$ is the rank of the flattening isolating $X$.

**Theorem 2.** Let $Y_0,Y_1,\dots,Y_m$ be label products on three sites and suppose $Y_0\lesssim\bigoplus_iY_i$ (this holds in particular if $Y_0\preceq\sum_iZ_i$ with $Z_i\preceq Y_i$ of the same format, book Thm 5.2).

(a) The inequalities obtained by applying all compatible planar systems at all placements are exactly
$$\psi_\theta(Y_0)\le\sum_{i=1}^m\psi_\theta(Y_i)\qquad(\theta\in\text{closed simplex}),$$
and each of them is obtained, at the placement with side lengths $(1-\theta_A,1-\theta_B,1-\theta_C)$ opposite $A,B,C$.

(b) *(Single-wire summands, arbitrary wire sizes.)* Let $Y_0=D_{ABC}(d)$ and let each $Y_i$ be one wire, of size $d^{a_i}$, on an edge $e_i$. Let $c_1\ge c_2\ge c_3\ge0$ be the largest exponents on the three edges, sorted ($0$ for an edge with no summand), not all zero, and
$$\tau^*=\max\Bigl(\frac{2}{c_1^{-1}+c_2^{-1}+c_3^{-1}},\ \frac{1}{c_1^{-1}+c_2^{-1}}\Bigr)\quad(1/0=\infty).$$
Then $\tau^*=\min\max(c_{AB}x,c_{BC}y,c_{CA}z)$ over all feasible normalized triangles ($x+y+z=2$, sides in $[0,1]$), the minimum is attained by an explicit triangle given in the proof, and if $\tau^*<1$ the planar method yields exactly the bound $d\le m^{1/(1-\tau^*)}$ (crude sum form).

(c) *(The truth.)* In the situation of (b), with any wire sizes, $D_{ABC}(d)$ is a sum of $m$ such restrictions if and only if $d\le m$. Hence the planar bound of (b) is never sharp: $m^{1/(1-\tau^*)}>m$ whenever $\tau^*>0$.

*Proof.* (a) At a placement $x$ with at least two distinct sites, $\Delta>0$; the exact smooth-max rule gives $F_S(Y_0)\le\sum_iF_S(Y_i)$, and Theorem 1(a) with Proposition 1.2(a) identifies $F_S=\psi_\theta$ on label products with $\theta=\theta(x)$. Conversely every $\theta$ arises (Proposition 1.2(a)). Placements with all sites coincident give no information ($\Delta=0$).

(b) A wire on $AB$ crosses the cuts $\{A\}$ and $\{B\}$, so $\psi_\theta(D_{AB}(d^a))=d^{a(\theta_A+\theta_B)}=d^{a\,x}$ with $x=1-\theta_C=\lvert AB\rvert$ (normalized $\Delta=1$); similarly for the other edges; $\psi_\theta(D_{ABC}(d))=d$. So the test reads $d\le\sum_id^{a_i\ell(e_i)}\le m\,d^{t}$, $t=\max(c_{AB}x,c_{BC}y,c_{CA}z)$. Write $\ell_1,\ell_2,\ell_3$ for the lengths of the edges carrying $c_1,c_2,c_3$. Lower bounds on $t$: from $\ell_j\le t/c_j$ and $\sum\ell_j=2$, $t\ge2/\sum_jc_j^{-1}$; from $\ell_3\le1$, $\ell_1+\ell_2\ge1$, and $\max(c_1\ell_1,c_2\ell_2)\ge1/(c_1^{-1}+c_2^{-1})$ under that constraint. Attainment: if $c_3^{-1}\le c_1^{-1}+c_2^{-1}$, take $\ell_j=t_0/c_j$ with $t_0=2/\sum c_j^{-1}$; these sum to 2, and $\ell_3\le1\iff2\le1+c_3/c_1+c_3/c_2$, which is the case hypothesis; $\ell_1\le\ell_2\le\ell_3$. In this case $t_0\ge1/(c_1^{-1}+c_2^{-1})$. Otherwise (including $c_3=0$) take $\ell_3=1$, $\ell_j=t_1/c_j$ ($j=1,2$) with $t_1=1/(c_1^{-1}+c_2^{-1})$: then $\ell_1+\ell_2=1$ (a flat triangle, allowed by Thm 7.1), $c_3\ell_3=c_3<t_1$ by the case hypothesis, and $t_1>t_0$. In both cases the attained value is the maximum of the two lower bounds. If $\tau^*<1$, $\log d\le\tau^*\log d+\log m$.

(c) A restriction of a wire whose third site is trivial has the form $w\otimes M$ (a vector at the third site times a matrix), which has slice rank at most 1. The diagonal $D_{ABC}(d)$ has slice rank $d$ (T. Tao, "A symmetric formulation of the Croot–Lev–Pach–Ellenberg–Gijswijt capset bound", 2016, Lemma 1; KNOWN). Slice rank is subadditive, so $d\le m$. Conversely $D_{ABC}(d)=\sum_{j\le d}e_j\otimes e_j\otimes e_j$, and each term is a restriction of any nonzero wire. $\square$

*Examples.* Sizes $(d^2,d,d)$: $c=(2,1,1)$, $\tau^*=4/5$, $d\le3^5$ (book Ch. 7). Sizes $(d^a,d^a,d)$: $\tau^*=\max(2a/(a+2),a/2)$, flattening at $a=2$ (book Problem 7.2). The true answer in all these is $d\le3$.

---

## 3. A sharper planar exponent for the slice-rank capstone

Slice rank $\operatorname{sr}(Z)$ is the least number of slices $u\otimes M$ (a vector at one site, a matrix at the other two) summing to $Z$ (book Def. 12.1). Book Theorem 12.2 proves $\operatorname{sr}(Z)\ge\frac1{27}d^{1/2-9t/2}$ for two-error approximations of $D_{ABC}(d)$, using two-wire packings on a unit equilateral triangle. We replace the packing by a single auxiliary site.

**Lemma 3.1 (auxiliary-site packing).** Let $Z_A=\sum_{\ell=1}^su_\ell\otimes M_\ell$ with $u_\ell$ at $A$ and $M_\ell\in\mathbb C^d\otimes\mathbb C^d$ at $B,C$. For every point $P$ of the plane and every compatible planar system,
$$H(Z_A)\le\lvert AP\rvert\log s+(\lvert PB\rvert+\lvert PC\rvert)\log d .$$

*Proof.* Adjoin $P$ as an unused site (no change in $H$). Take wires $D_{AP}(s)$, $D_{PB}(d)$, $D_{PC}(d)$. At $A$ map $e_\ell\mapsto u_\ell$; at $P$ apply the functional $e_\ell\otimes e_b\otimes e_c\mapsto M_\ell(b,c)$; at $B$, $C$ the identity. The result is $\sum_{\ell,b,c}M_\ell(b,c)\,u_\ell\otimes e_b\otimes e_c=Z_A$ with a trivial leg at $P$. Apply monotonicity and the wire values. $\square$

(The same device appears in the repository note ArithmeticTensorFrontiers/Planar.md, §2, for full tensors; here it is applied to one orientation class of slices, with unequal weights.)

For a triangle placement and $\kappa\ge0$ define
$$G_X(\kappa)=\min_P\bigl(\kappa\lvert XP\rvert+\lvert PY\rvert+\lvert PZ\rvert\bigr)\quad(\{X,Y,Z\}=\{A,B,C\}),\qquad\Phi(\kappa)=\max_XG_X(\kappa).$$

**Lemma 3.2 (equilateral value).** On the equilateral triangle with $\Delta=1$ (side $2/3$), for $0\le\kappa<2$,
$$G_X(\kappa)=\Gamma(\kappa):=\frac{\kappa}{\sqrt3}+\frac{\sqrt{4-\kappa^2}}{3}.$$
$\Gamma$ is increasing on $[0,1]$ with $\Gamma'\ge2/(3\sqrt3)$ there, $\Gamma(0)=2/3$, $\Gamma(1)=2/\sqrt3$, and for $2/3\le\rho\le1$ the solution of $\Gamma(\kappa)=\rho$ in $[0,1]$ is $\kappa=\Gamma^{-1}(\rho)=\bigl(3\sqrt3\rho-\sqrt{16-9\rho^2}\bigr)/4$. In particular $\Gamma^{-1}(1)=\kappa_0:=(3\sqrt3-\sqrt7)/4\approx0.63760$.

*Proof.* Put $B=(-\frac13,0)$, $C=(\frac13,0)$, $A=(0,h)$, $h=1/\sqrt3$, $\sigma=\sqrt{4-\kappa^2}$. Upper bound: $P=(0,y)$ with $y=\kappa/(3\sigma)\in[0,h]$ gives $\kappa(h-y)+2\sqrt{1/9+y^2}=\kappa/\sqrt3-\kappa^2/(3\sigma)+\frac23\cdot\frac2\sigma=\kappa/\sqrt3+\sigma/3$. Lower bound by weak duality: for vectors $p_A+p_B+p_C=0$ with $\lvert p_A\rvert\le\kappa$, $\lvert p_B\rvert,\lvert p_C\rvert\le1$ and any $P$, $\kappa\lvert AP\rvert+\lvert PB\rvert+\lvert PC\rvert\ge\sum_Xp_X\cdot(X-P)=\sum_Xp_X\cdot X$. Take $p_B=(-\tfrac\sigma2,-\tfrac\kappa2)$, $p_C=(\tfrac\sigma2,-\tfrac\kappa2)$, $p_A=(0,\kappa)$ (unit, unit, norm $\kappa$, sum zero): then $\sum p_X\cdot X=\kappa h+\frac\sigma2\cdot\frac13\cdot2=\kappa/\sqrt3+\sigma/3$. By symmetry the same holds at each vertex. $\Gamma'(\kappa)=1/\sqrt3-\kappa/(3\sigma)\ge1/\sqrt3-1/(3\sqrt3)$ for $\kappa\le1$. Solving $\frac23\sqrt{1-\kappa^2/4}=\rho-\kappa/\sqrt3$ by squaring gives $4\kappa^2-6\sqrt3\rho\kappa+9\rho^2-4=0$; the smaller root is the stated one and satisfies $\rho-\kappa/\sqrt3\ge0$, so it is a genuine solution; the larger root exceeds 1 for $\rho\ge2/3$. $\square$

**Theorem 3.** Let $d\ge2$ and let $D_{ABC}(d)=Z+G+L$ be a two-error decomposition with $\alpha,\beta$ as in cited input B. Put
$$\rho=1-3(\alpha+\beta)-\frac{2\log3}{\log d}.$$
If $\rho\ge2/3$, then
$$\operatorname{sr}(Z)\ \ge\ d^{\,\Gamma^{-1}(\rho)}=d^{\,(3\sqrt3\rho-\sqrt{16-9\rho^2})/4}.$$
In particular $\operatorname{sr}(Z)\ge3^{-3\sqrt3}\,d^{\kappa_0-\frac{9\sqrt3}{2}(\alpha+\beta)}$, and if $\varepsilon\to0$ and $b/q\to0$ then $\operatorname{sr}(Z)\ge d^{\kappa_0-o(1)}$ with $\kappa_0=(3\sqrt3-\sqrt7)/4\approx0.6376$ (the book obtains exponent $1/2$).

*Proof.* $\rho\ge2/3$ forces $\alpha+\beta\le1/9$, so $\theta=1-\alpha-\beta>0$ and $Z\neq0$ by cited input B. Place $A,B,C$ on the equilateral triangle with $\Delta=1$: $w(D_{ABC}(d))=\log d$, $\operatorname{diam}=2/3$, $\log N_Y=3\log d$. Cited input B gives $P(Z)\ge(1-\alpha-\beta)\log d-2(\alpha+\beta)\log d-\log3$.
Let $r=\operatorname{sr}(Z)\le d$ and write $Z=Z_A+Z_B+Z_C$, grouping slices by the site carrying the vector, with $s_X\le r$ slices in group $X$. By Lemma 3.1 at the optimal $P$ of Lemma 3.2, $H(Z_X)\le\Gamma(\kappa)\log d$ for $\kappa=\log r/\log d\in[0,1]$, for every system. The sum bound over the at most three nonzero groups gives $P(Z)\le\Gamma(\kappa)\log d+\log3$. Comparing, $\Gamma(\kappa)\ge\rho$. As $\Gamma$ is increasing on $[0,1]$ and $\rho\le1<\Gamma(1)$, $\kappa\ge\Gamma^{-1}(\rho)$. For the second form, $\Gamma(\kappa_0)-\Gamma(\kappa)\le1-\rho$ and $\Gamma'\ge2/(3\sqrt3)$ give $\kappa\ge\kappa_0-\frac{3\sqrt3}2(1-\rho)$, which is the stated bound (if $\kappa\ge\kappa_0$ there is nothing to prove). $\square$

*Remarks.* (i) The ladder of packings on the equilateral triangle: one three-way label (exponent $1/3$), the book's two-wire route through a vertex ($1/2$), the foot of the altitude ($1/\sqrt3\approx0.577$), the weighted Fermat point ($\kappa_0\approx0.638$). (ii) Nothing restricts the entries of the $M_\ell$, so the robustness of book Thm 12.2 is kept. (iii) The exact slice rank of $D_{ABC}(d)$ is $d$; the theorem is about approximations with errors.

---

## 4. No triangle and no auxiliary site does better

Fix a triangle placement and let $\kappa_x=\sup\{\kappa\ge0:\Phi(\kappa)<\Delta\}$, the exponent this method proves at that placement in the error-free limit (the derivation of Theorem 3 at a general placement gives exactly the condition $\Phi(\kappa)<\Delta(1-o(1))$). For degenerate placements $\Phi(0)=$ largest side $=\Delta$, so $\kappa_x=0$.

**Theorem 4.** For every triangle in the plane, $\Phi(\kappa_0)\ge\Delta$, where $\kappa_0=(3\sqrt3-\sqrt7)/4$. Hence $\kappa_x\le\kappa_0$ for every placement, with equality for the equilateral triangle: the equilateral placement and the weighted Fermat point solve the optimal-placement problem for this method.

The method here is: group slices by orientation, pack each group through one auxiliary site, apply the sum bound. A packing of one group through a tree of wires with several auxiliary points costs at least as much as through one of them: the flattening $(\ell,b)\mid c$ of a generic group has rank $d$, so the tree edge separating these must carry dimension $d$, and the triangle inequality reduces the tree to a star.

*Proof.* By homogeneity scale to $\Delta=s=1$. Write $a,b,c$ for the sides opposite $A,B,C$, assume $a$ is the largest side (so $A$ is the largest angle), $K$ for the area, $\sigma_0=\sqrt{4-\kappa_0^2}$. Note $\kappa_0/\sqrt3+\sigma_0/3=1$ (Lemma 3.2) and $\kappa_0^2=(17-3\sqrt{21})/8$.

*Step 1 (dual lower bound).* As in Lemma 3.2, for unit vectors $p,q$ with $\lvert p+q\rvert\le\kappa$, $G_A(\kappa)\ge p\cdot(B-A)+q\cdot(C-A)$ (take $p_B=p$, $p_C=q$, $p_A=-p-q$).
(i) If $2\cos(A/2)\le\kappa_0$, take $p,q$ the unit vectors from $A$ towards $B$ and $C$: $\lvert p+q\rvert=2\cos(A/2)$, so $G_A(\kappa_0)\ge b+c=2-a\ge1$.
(ii) For unit $p,q$ with $\lvert p+q\rvert=\kappa$ exactly, write $p+q=\kappa e$, $p-q=\sigma Je$ with $e$ a unit vector and $J$ a rotation by $\pm90°$ (possible since $p+q\perp p-q$ and $\lvert p+q\rvert^2+\lvert p-q\rvert^2=4$). With $u=B-A$, $v=C-A$, the value is $\tfrac12e\cdot[\kappa(u+v)+\sigma J^{\mathsf T}(u-v)]$; maximizing over $e$ and the sign of $J$ gives
$$G_A(\kappa)\ge D_A(\kappa),\qquad D_A^2=\tfrac14\bigl[\kappa^2\lvert u+v\rvert^2+\sigma^2\lvert u-v\rvert^2+8\kappa\sigma K\bigr]=a^2+\kappa^2bc\cos A+2\kappa\sigma K,$$
using $\lvert u+v\rvert^2=2b^2+2c^2-a^2$, $\lvert u-v\rvert=a$, $\lvert u\times v\rvert=2K$ and the law of cosines. At $2\cos(A/2)=\kappa$ the pair of (i) belongs to this family, so then $D_A\ge b+c$.

*Step 2 (reduction to two parameters).* Put $u=1-a\in(0,\tfrac13]$ and $q=(1-b)(1-c)$. Heron gives $K^2=uq$; and $b+c=1+u$, $bc=q+u$, so $bc\cos A=\tfrac12(b^2+c^2-a^2)=u-q$. Hence
$$D_A^2=(1-u)^2+\kappa_0^2(u-q)+2\kappa_0\sigma_0\sqrt{uq}.$$
For fixed $u$, $1-b$ and $1-c$ are $\ge u$ (as $b,c\le a$) and sum to $1-u$, so $q\in[u(1-2u),(1-u)^2/4]$; also $\cos A=2u/(q+u)-1$ decreases in $q$. As a function of $r=\sqrt q$, $D_A^2$ is a concave quadratic, so on any interval of $q$ its minimum is at an endpoint.

*Step 3 (the triangles not covered by (i)).* Let $\gamma_0=2\arccos(\kappa_0/2)$ and suppose $A<\gamma_0$. For this $u$ the admissible $q$ (those with $A<\gamma_0$, closure included) form an interval $[q_{\min},q_{\mathrm{up}}]$ with $q_{\min}=u(1-2u)$. It suffices to show $D_A\ge1$ at both ends.
- Lower end ($b=a$, $c=2u$): $D_A^2-1=u\,e(u)$ with $e(u)=(1+2\kappa_0^2)u-2+2\kappa_0\sigma_0\sqrt{1-2u}$. The function $e$ is concave; $e(0)=2\kappa_0\sigma_0-2>0$ because $\kappa_0^2(4-\kappa_0^2)>1\iff\kappa_0^2>2-\sqrt3\iff1+8\sqrt3>3\sqrt{21}$, true; and $e(1/3)=0$ because $u=1/3$, $b=a$ is the equilateral triangle where $D_A=\Gamma(\kappa_0)=1$. So $e\ge0$ on $[0,\tfrac13]$.
- Upper end, case $q_{\mathrm{up}}<(1-u)^2/4$: then $A=\gamma_0$ there, and Step 1 gives $D_A\ge b+c\ge1$.
- Upper end, case $q_{\mathrm{up}}=(1-u)^2/4$ (isosceles $b=c$, apex angle $\le\gamma_0$): here the median is the altitude $\sqrt u$ and $D_A=\kappa_0v+\frac{\sigma_0}2(1-v^2)$ with $v=\sqrt u$. The condition $D_A\ge1$ is $\frac{\sigma_0}2v^2-\kappa_0v+1-\frac{\sigma_0}2\le0$, i.e. $v$ between the roots, whose product is $(2-\sigma_0)/\sigma_0$. One root is $1/\sqrt3$ (equilateral); the other is $v_-=\sqrt3(2-\sigma_0)/\sigma_0<1/\sqrt3$. Admissibility of the apex angle means $u\ge u_{\min}=(2-\sigma_0)/(2+\sigma_0)$ (the isosceles triangle with apex $\gamma_0$ has legs $2/(2+\sigma_0)$ and base $2\sigma_0/(2+\sigma_0)$, as $\sin(\gamma_0/2)=\sigma_0/2$). Now $u_{\min}\ge v_-^2\iff\sigma_0^2\ge3(4-\sigma_0^2)\iff\kappa_0^2\le1$, true; and $u\le1/3$. So $v\in[v_-,1/\sqrt3]$ and $D_A\ge1$.

Steps 1(i) and 3 cover all nondegenerate triangles, so $\Phi(\kappa_0)\ge G_A(\kappa_0)\ge1=\Delta$. Each $G_X$ is nondecreasing in $\kappa$, so $\Phi(\kappa)\ge\Delta$ for $\kappa\ge\kappa_0$ and $\kappa_x\le\kappa_0$; Lemma 3.2 gives $\kappa_x=\kappa_0$ at the equilateral triangle. $\square$

---

## 5. Remark R: the rectangular exponent from the tripod inequality (KNOWN result, short derivation)

[MM] Proposition 8.1 (first assertion, as used in [MM] §11.3, inequality (11.6); announced) states: for every spectral point $\phi$ on three sites, writing the wire rates $d_{ij}=\log_q\phi(D_{ij}(q))$ as $d_{ij}=x_i+x_j$ ($x_i\ge0$ by the triangle inequality), one has $f(x):=\sum_ix_i-(\sum_ix_i^{-1})^{-1}\le1$ (reciprocal term $0$ if some $x_i=0$).

**Lemma R.1.** Let $w_1,w_2,w_3\ge0$, $w_{\max}=\max w_i>0$, and $\lambda\ge w_{\max}$ with $\sum_i\sqrt{1-w_i/\lambda}\ge1$. Then $w\cdot x\le\lambda$ for all $x\ge0$ with $f(x)\le1$.

*Proof.* If some $x_i=0$ then $\sum x\le1$ and $w\cdot x\le w_{\max}$. Otherwise put $u_i=\sqrt{1-w_i/\lambda}$, $h=(\sum x_i^{-1})^{-1}$. Cauchy–Schwarz gives $(\sum u_i)^2\le(\sum u_i^2x_i)(\sum x_i^{-1})$, so $\sum u_i^2x_i\ge h(\sum u_i)^2\ge h$. Then $w\cdot x=\lambda\sum x_i-\lambda\sum u_i^2x_i\le\lambda(1+h)-\lambda h=\lambda$. $\square$

With $w=(\ln ab,\ln bc,\ln ca)$ (log local dimensions of $T_{a,b,c}$), $\ln\phi(T_{a,b,c})=\sum_iw_ix_i$, so Strassen's formula $\tilde R=\max_\phi\phi$ gives $\ln\tilde R(T_{a,b,c})\le\lambda^*:=\min\{\lambda\ge w_{\max}:\sum\sqrt{1-w_i/\lambda}\ge1\}$; equality in Cauchy–Schwarz ($x_i\propto1/u_i$) shows $\lambda^*$ is the maximum of $w\cdot x$ over the region. If $w_{\max}=\ln(ac)$ is attained (inner dimension $b$ smallest) then $\lambda^*=w_{\max}$ iff $\sqrt{\ln(c/b)}+\sqrt{\ln(a/b)}\ge\sqrt{\ln(ac)}$, which after squaring is $\ln b\cdot\ln(ac)\le\ln a\cdot\ln c$; then the flattening lower bound gives $\tilde R(T_{a,b,c})=ac$. For $a=c=n$, $b=n^k$ this is $k\le1/2$, and in general $\lambda^*$ reproduces the formula of [AvBZ] (abstract: $\omega(a,b,c)=a+b$ if $c(a+b)\le ab$, else $\le(a+b+c)/2+(ab/c+ac/b+bc/a)/4$), checked numerically (Enumeration-only data, E3). Status: the result is KNOWN from [AvBZ]; the two-line derivation from the tripod inequality is new to our knowledge, and shows that the [AvBZ] bound equals the maximum over the whole region allowed by [MM] Proposition 8.1, so it is exact as soon as the spectrum fills that region.

---

## Enumeration-only data

Programs (C++, `g++ -O2 -std=c++17`, each under two minutes) are kept beside this report.

- **E1** (`steiner.cpp`). For triangles with $\Delta=1$ on a $2000\times2000$ grid of side lengths (sides $\le0.999$), $\kappa_x$ computed with the exact weighted Fermat value (vertex optimality tests, otherwise the interior closed form of Step 1(ii)). Maximum found $0.637317$ at sides $(0.6660,0.6670,0.6670)$; at the equilateral triangle $0.637600$, equal to $(3\sqrt3-\sqrt7)/4$ to six digits. Consistent with Theorem 4.
- **E2** (`dcheck.cpp`). Over the same grid with $a$ largest: $\min(D_A^2-1)=6.6\cdot10^{-5}\ge0$ over triangles with largest angle below $\gamma_0=142.82°$ (minimum at the grid point nearest the equilateral triangle), and $\min=-0.083$ over all triangles, confirming that case (i) of Step 1 is needed.
- **E3** (`rect.cpp`). $\lambda^*$ of Remark R versus the [AvBZ] closed form at exponent triples $(1,1,1),(1,1,0.75),(2,1,0.9),(3,2,1.5),(1,0.8,0.7),(5,4,3)$: agreement to nine digits ($2.25$, $2.083333333$, $3.068055556$, $5.0625$, $1.894464286$, $9.204166667$).

## Open questions

1. **W versus GHZ.** Let $W=b\otimes a\otimes a+a\otimes b\otimes a+a\otimes a\otimes b$. Every cut rank of $W$ and of $D_{ABC}(2)$ is 2, $W\lesssim D_{ABC}(2)$ and $D_{ABC}(2)\not\lesssim W$. On collinear placements every system gives $H(W)=\Delta$ (lower bound from the wire inside $W$, upper bound from $D_{ABC}(2)$). Is there a compatible planar system and a nondegenerate triangle with $H(W)<\Delta$? Known bounds at the equilateral triangle: $\Delta\,h(1/3)\le H(W)\le\Delta$, from $\tilde Q(W)=2^{h(1/3)}$. No upper bound below $\Delta$ can come from label products (any label product above $W$ has all cut ranks $\ge2$, hence value $\ge\Delta$ by Theorem 1).
2. **A dimension bound for Euclidean points.** Is $F_S(T)\le\prod_Xn_X^{\theta_X}$ for every tensor $T$ on three sites with local dimensions $n_X$, where $\theta$ is the cut distribution of Proposition 1.2? Matrix multiplication attains it. It would give $F_S(T)\le\max_Xn_X$, and it holds for quantum functionals. The single auxiliary site only gives the weighted Fermat value.
3. **Four or more sites.** Find label products $Y_0,Y_1,\dots,Y_m$ on four sites such that some cut distribution refutes $Y_0\lesssim\bigoplus Y_i$, but no realizable one does. Proposition 1.2(b) shows the realizable set is a proper closed subset.
4. **Beyond Euclidean auxiliary points.** [EG] Theorem 3.1(2) shows that the largest value of tensors with prescribed local dimensions is a minimum over all spectral extensions by one site, not only Euclidean ones. If some planar system admits an extension of the triangle by a tripod centre ($d(p,X)=g(X)/\Delta$), the exponent of Theorem 3 rises to 1 in the error-free limit. Does such an extension exist?

## Relation to earlier work

Theorem 1(a) is the hyperplane-cut form of book Theorem 4.3 ($J=w$ on label products), carried to Hilbert-space placements with the Gaussian mean width of [EG]. Corollary 1.1(2) is [MM] §1.3 ("Euclidean flats give ratio two"). The Hölder extension to direct sums, the group-algebra pair, and Proposition 1.2 appear to be new. Theorem 2 solves in general the optimization that book Chapter 7 and Problems 7.1–7.3 treat case by case, and the slice-rank comparison follows from Tao's lemma. Theorems 3–4 improve book Theorem 12.2, which is a deduction from [AT] Theorem 1.1, from exponent $1/2$ to $(3\sqrt3-\sqrt7)/4$, and show that this is optimal for the method. The auxiliary-site packing is the device of the repository note ArithmeticTensorFrontiers/Planar.md (§2, with the exact one-site optimization of §4), applied there to threshold separation for colouring tensors and not to slice rank. Remark R re-derives the rectangular bounds of Amanov–van den Berg–Zuiddam (arXiv 2610.30054; see also Uznański, arXiv 2610.10494, for $\omega(1,k,1)\le1+k+1/(4k)$) from [MM] Proposition 8.1.

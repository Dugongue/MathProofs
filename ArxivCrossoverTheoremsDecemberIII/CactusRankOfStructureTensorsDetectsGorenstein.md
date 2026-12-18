# Cactus and smoothable rank of structure tensors, and non-Gorenstein Hilbert schemes

## Headline

**Theorem C.** Let $A$ be a finite-dimensional commutative unital algebra of dimension $d$ over an algebraically closed field. Its structure tensor $T_A$ has cactus rank $d$ exactly when $A$ is Gorenstein. It has smoothable rank $d$ exactly when $A$ is Gorenstein and smoothable. This is the cactus and smoothable counterpart of the Bläser–Lysikov theorem that border rank is $d$ exactly when $A$ is smoothable. So for every non-Gorenstein smoothable algebra (for example $\mathbb C[x_1,\dots,x_n]/\mathfrak m^2$ with $n\ge2$, the sink point studied by Gałązka–Michałek), border rank is minimal but cactus rank is not.

**Theorem A.** This extends the Gałązka–Michałek theorem from $(d,N)=(10,9)$ to all $d\ge10$ and $N\ge9$, and from "not Gorenstein" to "not $\mathbb Q$-Gorenstein". At $[(x_1,\dots,x_N)^2]$, either $H_{N+1,N}$ is not normal (which would refute the normality conjecture) or no multiple of its canonical divisor is Cartier.

Honest placement: both are clean, general and complete, but neither answers a famous named question. Theorem C belongs around #25–35 of the top 50, and Theorem A around #30–40. Neither is a top-20 result.

## Results

| # | Statement | Status |
|---|---|---|
| A | For every $N\ge9$, the smoothable component $H_{N+1,N}$ is not Gorenstein at the fat point $P_0=[(x_1,\dots,x_N)^2]$. It is not $\mathbb Q$-Gorenstein there either: no $\mathrm{GL}_N$-equivariant invertible sheaf on the standard chart restricts to $\omega_{\rm reg}^{\otimes m}$ for any $m\ge1$. In particular, if $H_{N+1,N}$ is normal at $P_0$ then $mK$ is not Cartier at $P_0$ for any $m\ge1$ | PROVED |
| A′ | For all $d\ge10$ and $N\ge9$, $H_{d,N}$ has a point at which it is not Gorenstein, and at which it is either not normal or not $\mathbb Q$-Gorenstein | PROVED |
| B | Threshold scheme criterion. Let $T\in A\otimes B\otimes C$ have injective $C$-flattening with image $W$ and $\dim C=r$, and let $X_W=\mathbb PW\cap\mathrm{Seg}(\mathbb PA\times\mathbb PB)$ as a scheme. Then: cactus rank $\le r$ iff $X_W$ contains a Gorenstein length-$r$ subscheme spanning $\mathbb PW$; smoothable rank $\le r$ iff it contains a Gorenstein smoothable spanning one; rank $\le r$ iff it contains $r$ spanning reduced points. For border rank $\le r$: a smoothable spanning one suffices, and some smoothable length-$r$ subscheme is necessary. Border cactus rank $\le r$ implies a length-$r$ subscheme. Every minimal cactus witness is Gorenstein and projects isomorphically | PROVED (the converses for border notions without spanning are OPEN) |
| C | For the structure tensor $T_A$ of a $d$-dimensional commutative unital algebra: $X_W\cong\operatorname{Spec}A$; cactus rank $=d$ iff $A$ is Gorenstein; smoothable rank $=d$ iff $A$ is Gorenstein and smoothable; border rank $=d$ iff $A$ is smoothable (Bläser–Lysikov, reproved); rank $=d$ iff $A\cong k^d$ | PROVED |
| D | For $n\ge2$, the concise tensor $T_n=e_0^{\otimes3}+\sum_{i=1}^n(e_0\otimes e_i+e_i\otimes e_0)\otimes e_i$ of format $(n+1)^{\times3}$ has border rank $n+1$ and cactus, smoothable and ordinary rank all $\ge n+2$. The case $n=2$ is a $3\times3\times3$ example | PROVED |
| E | Deciding cactus rank $\le r$ for a given tensor is in HN (complex solvability of integer polynomial systems), hence in PSPACE and, under GRH, in AM. With the NP-hardness in the repository note GeometryForecasts (Cactus.md), cactus rank is NP-hard and in HN | PROVED |
| F | Gałązka–Michałek (arXiv 2612.28277) checked line by line; no error found. Their Macaulay2 value of the last tangent weight is not needed, and neither possible value is compatible with any Gorenstein index | PROVED (verification) |
| G | Is $T_A$ always in the cactus variety $\kappa_d$? Is smoothability of $A$, equivalently minimal border rank of $T_A$, NP-hard? Does $H_{d,N}$ fail to be Gorenstein for some $(d,N)$ with $N\le8$ or $d\le9$? | OPEN |

Conventions. $k$ is an algebraically closed field (of characteristic $0$ in A and A′). For a finite subscheme $R$ of a projective space $\mathbb P(V)$, the span $\langle R\rangle$ is the intersection of the hyperplanes $H$ with $R\subseteq H$ scheme-theoretically. The cone over it is the annihilator of $\ker(V^*\to H^0(\mathcal O_R(1)))$, so $\dim\widehat{\langle R\rangle}\le\operatorname{length}R$. For $X=\mathrm{Seg}(\mathbb PA\times\mathbb PB\times\mathbb PC)$:

* the cactus rank of $T$ is the least length of a finite $R\subseteq X$ with $[T]\in\langle R\rangle$;
* the smoothable rank is the same with $R$ smoothable;
* border rank and border cactus rank are the least $r$ with $[T]$ in the Zariski closure of the corresponding union for length $\le r$.

All of these are $\ge$ the rank $r$ of any flattening; for the border notions this follows by closedness. A finite scheme is smoothable if it is a limit of reduced schemes in the Hilbert scheme of a smooth ambient variety. This does not depend on the smooth ambient variety: Buczyńska–Buczyński, *Secant varieties to high degree Veronese reembeddings, catalecticant matrices and smoothable Gorenstein schemes*, J. Algebraic Geom. 23 (2014), Section 2. $H_{d,N}$ is the closure in $\mathrm{Hilb}_d(\mathbb C^N)$ of the locus of $d$ distinct points, with its reduced structure.

---

## A. Non-$\mathbb Q$-Gorenstein smoothable components in every $N\ge9$

### Inputs (Gałązka–Michałek, arXiv 2612.28277)

* **(GM1) Chart.** The argument of their §2.1 works verbatim for every $N$. Let $P_0=[I_0]$ with $I_0=(x_1,\dots,x_N)^2$ and $d=N+1$. Algebras with basis $1,x_1,\dots,x_N$ form an affine $\mathrm{GL}_N$-stable open neighbourhood $\operatorname{Spec}R_{\rm univ}$, with coordinates $c^m_{kl}$ given by $x_kx_l=c^1_{kl}+\sum_m c^{m+1}_{kl}x_m$. Scalar multiplication on $\mathbb C^N$ acts with weights $2$ on $c^1_{kl}$ and $1$ on the others. Put $\operatorname{Spec}R=H_{N+1,N}\cap\operatorname{Spec}R_{\rm univ}$. Then $R$ is a positively graded domain with $R_0=\mathbb C$, and every point contracts to $P_0$ (their Lemma 2.1 and Corollary 2.2).
* **(GM2) Lemma 2.5(a,b).** Let $M$ be a graded, torsion-free, $\mathrm{GL}_N$-equivariant $R$-module, bounded below, with $M_{\mathfrak m}$ free of rank one. Then $M=Rs$ is free, and $g\cdot s=\det(g)^k s$ for a fixed $k\in\mathbb Z$.
* **(GM3) The point of Gałązka–Kłosowski–Stańczak.** Their §2.3, from [gks, Prop. 4.2], gives a homogeneous ideal $J\subset\mathbb C[a,b,c,d,e]$ with Hilbert function $(1,5,4)$. It is a smooth point of $\mathrm{Hilb}_{10}(\mathbb C^5)$ and lies on the smoothable component. The tangent space is $\mathbb C(0)^{44}\oplus\mathbb C(-1)^5\oplus\mathbb C(\rho)$ with $\rho\in\{-1,-2\}$. Embedding by $y_j=q_j$ ($j\le4$) gives $P_1\in\mathrm{Hilb}_{10}(\mathbb C^9)$. It is fixed by $\lambda_1=\operatorname{diag}(u\,\mathrm{Id}_5,u^2\mathrm{Id}_4)$, and the weight of $\lambda_1$ on $\det T_{P_1}$ is $-33+\rho$. GM count weights as (degree of target) $-$ (degree of source) in $\operatorname{Hom}(I/I^2,\mathcal O/I)$, where degree means $\lambda$-weight. We use the same convention throughout. A global sign change does not affect any argument below.

### Weight lemma

For a $\lambda$-homogeneous ideal $I$ that is a local complete intersection with homogeneous generators $g_1,\dots,g_s$, we have $T=\operatorname{Hom}(I/I^2,\mathcal O/I)=\bigoplus_j(\mathcal O/I)\cdot g_j^\vee$. If $\mathcal O/I$ has a homogeneous basis of weights $\beta_1,\dots,\beta_\ell$, then
$$\operatorname{wt}\det T=\sum_j\sum_i(\beta_i-\operatorname{wt}g_j).$$
For a disjoint union of fixed subschemes, the tangent space of the Hilbert scheme is the direct sum.

### Theorem A

Let $N\ge9$, and let $U=\operatorname{Spec}R$ be as in (GM1).

1. $U$ is not Gorenstein at $P_0$.
2. For no $m\ge1$ is there a $\mathrm{GL}_N\times\mathbb C^*$-equivariant coherent sheaf $\mathcal L$ on $U$ that is invertible at $P_0$ and agrees with $\omega_{U_{\rm reg}}^{\otimes m}$ on $U_{\rm reg}$.
3. If $H_{N+1,N}$ is normal at $P_0$, it is not $\mathbb Q$-Gorenstein at $P_0$.

**Proof.** We need two smooth fixed points of $U$.

**Point $q'$, for $\lambda'=\operatorname{diag}(u,1,\dots,1)$.** Let $V_0=\{x_1=0\}\cong\mathbb C^{N-1}$. Choose $N$ affinely independent points $p_0,\dots,p_{N-1}\in V_0$. Let $q'$ be the union of:

* the double point at $p_0$ in direction $x_1$, with ideal $(x_1^2,\;x_i-p_{0i}\ (i\ge2))$;
* the reduced points $p_1,\dots,p_{N-1}$.

**$q'$ is a smooth point of $U$.** It has length $N+1$ and is $\lambda'$-fixed. It lies in the chart: on $q'$, $x_1$ restricts to $(\varepsilon,0,\dots,0)$, where $\varepsilon$ is the nilpotent at $p_0$. The functions $1,x_2,\dots,x_N$ restrict to the values at the $N$ support points, and these are independent by affine independence, so $1,x_1,\dots,x_N$ is a basis of $\mathcal O_{q'}$. It is smoothable, being curvilinear plus reduced. Its tangent dimension is $2N+(N-1)N=(N+1)N$, so it is a smooth point of $\mathrm{Hilb}$, hence of $U$, with $T_{q'}U=T_{q'}\mathrm{Hilb}$.

**Weight at $q'$.** By the weight lemma:

* The double point has basis weights $0,1$. Its generator $x_1^2$ has weight $2$ and contributes $(0-2)+(1-2)=-3$. Each of the $N-1$ generators $x_i-p_{0i}$ has weight $0$ and contributes $0+1$. The total is $N-4$.
* A reduced point has basis weight $0$. The generator $x_1$ contributes $-1$ and the others contribute $0$. The total is $-1$.

So
$$\operatorname{wt}_{\lambda'}\det T_{q'}=(N-4)-(N-1)=-3,\qquad \operatorname{wt}\det\lambda'=1.$$

**Point $q_1$, for $\lambda_1=\operatorname{diag}(u\,\mathrm{Id}_5,u^2\mathrm{Id}_4,\mathrm{Id}_{N-9})$.** Write the coordinates as $x$ (5), $y$ (4) and $z$ ($N-9$). Let $q_1$ be the union of:

* the GKS scheme of (GM3) at the origin, cut out by $J+(y_j-q_j)+(z_1,\dots,z_{N-9})$;
* reduced points $p_1,\dots,p_{N-9}$ in the $z$-space, linearly independent.

**$q_1$ is a smooth point of $U$.** It has length $N+1$ and is $\lambda_1$-fixed. It lies in the chart: a relation $c+\sum a_ix_i+\sum b_jz_j=0$ on $q_1$ forces $c=a=0$ on the GKS part, since $1,x,y$ are a basis there, and then $b=0$ at the $p_l$. The GKS part has tangent dimension $90+10(N-9)=10N$ in $\mathbb C^N$, so $q_1$ is smooth, of dimension $N(N+1)$.

**Weight at $q_1$.**

* The GKS part contributes $-33+\rho$.
* Each normal generator $z_l$ has weight $0$. Against basis weights $0,1^{(5)},2^{(4)}$ it contributes $13$.
* Each reduced $p_l$ contributes $5(-1)+4(-2)=-13$.

So
$$\operatorname{wt}_{\lambda_1}\det T_{q_1}=-33+\rho,\qquad \operatorname{wt}\det\lambda_1=13.$$

**Contradiction.** Suppose $\mathcal L$ is as in (2). Then $M=\Gamma(U,\mathcal L)$ satisfies the hypotheses of (GM2), since equivariant coherent modules on $U$ are graded, finitely generated and bounded below. Hence $M=Rs$ and $g\cdot s=\det(g)^ks$. At a smooth $\lambda$-fixed point $q$, $s(q)\neq0$ spans $\mathcal L(q)=(\wedge^{\rm top}T_q^*)^{\otimes m}$. Comparing the two actions gives
$$-m\cdot\operatorname{wt}_\lambda\det T_q=k\cdot\operatorname{wt}\det\lambda .$$
From $q'$ we get $3m=k$. From $q_1$ we get $m(33-\rho)=13k=39m$, that is $\rho=-6$. This contradicts $\rho\in\{-1,-2\}$, so (2) holds.

(1) is the case $m=1$, $\mathcal L=\omega_U$. If $U$ is Gorenstein at $P_0$, then it is Gorenstein everywhere: the Gorenstein locus is open, $\mathbb C^*$-stable and contains the sink. So $\omega_U$ is invertible and equivariant.

For (3): the non-normal locus is closed and $\mathbb C^*$-stable, so normality at $P_0$ gives normality of $U$. Then $\omega^{[m]}=j_*\omega_{U_{\rm reg}}^{\otimes m}$ is reflexive, coherent, equivariant and agrees with $\omega^{\otimes m}_{U_{\rm reg}}$, so (2) applies. ∎

**Remark (why this is stronger than GM).** The divisibility test of GM rules out index $1$ only; with index $m$ it would only force $13\mid m(33-\rho)$, which holds for $13\mid m$. The second point $q'$ pins the character exponent at $k=3m$ independently of $m$. This removes every index. Every "planar" fixed point we tried gives the same exponent: double points, reduced points, and the length-3 point $(x_v,z')^2$ (weight $-2a+b-2$ per point, total again $-3\operatorname{wt}\det\lambda$). This identifies the exponent forced by the curvilinear locus; the GKS point is the only input that violates it.

### Theorem A′ (propagation)

For all $d\ge10$ and $N\ge9$, $H_{d,N}$ has a point where it is not Gorenstein, and where it is either not normal or not $\mathbb Q$-Gorenstein.

**Lemma 1 (graph chart).** Let $\Omega_e\subseteq\mathrm{Hilb}_d(\mathbb C^N)$ be the open set where $x_1,\dots,x_e$ generate $\mathcal O_Z$ as an algebra. This is the surjectivity of $\mathbb C[x_1..x_e]_{\le d-1}\otimes\mathcal O\to\mathcal O^{[d]}$, an open condition. A family $Z\subseteq\mathbb C^N\times S$ in $\Omega_e$ is the graph of $N-e$ sections of $\mathcal O_{\bar Z}$ over its isomorphic projection $\bar Z\subseteq\mathbb C^e\times S$, and conversely. Hence $\Omega_e\cong\operatorname{Tot}\big((\mathcal O^{[d]})^{\oplus(N-e)}\big)$ over $\mathrm{Hilb}_d(\mathbb C^e)$. $Z$ is reduced iff $\bar Z$ is, so $H_{d,N}\cap\Omega_e$ is the restriction of this bundle to $H_{d,e}$. It is Zariski-locally $H_{d,e}\times\mathbb A^{d(N-e)}$.

**Lemma 2 (disjoint points).** On the open set of pairs with disjoint supports, $\mathrm{Hilb}_{d_1}\times\mathrm{Hilb}_{d_2}\to\mathrm{Hilb}_{d_1+d_2}$ is étale. Embedded deformations of $Z_1\sqcup Z_2$ are pairs of embedded deformations, so completed local rings are isomorphic.

Let $\phi$ denote this map. $\phi^{-1}(H_{d_1+d_2})$ is étale over a reduced scheme, so it is reduced. Each of its components dominates, so its generic points are reduced point sets. Hence $\phi^{-1}(H_{d_1+d_2})=(H_{d_1}\times H_{d_2})\cap\Omega$, and $H_{d_1+d_2}$ near $Z_1\sqcup Z_2$ is étale-locally $H_{d_1}\times H_{d_2}$.

**Proof of A′.** Take $Z=V((x_1,\dots,x_9)^2,x_{10},\dots,x_N)\sqcup\{d-10\text{ general points}\}$.

* By Lemma 2 and the smoothness of $H_{d-10,N}$ at reduced points, $H_{d,N}$ at $Z$ is étale-locally $H_{10,N}\times(\text{smooth})$ at $Z_0=V((x_1..x_9)^2,x_{10..N})$.
* Since $Z_0\in\Omega_9$, Lemma 1 makes this Zariski-locally $H_{10,9}\times\mathbb A^{10(N-9)}$ at $P_0$.

Gorenstein, normal, and normal-with-$mK$-Cartier are all local in the smooth and étale topology, in both directions, because the maps are flat with regular fibres and $K$ pulls back to $K$ plus a trivial term. Theorem A with $N=9$ (or GM directly, for Gorenstein) gives the claim. ∎

---

## B. The threshold scheme criterion

**Setting.** Let $T\in A\otimes B\otimes C$ with $\dim C=r$, injective flattening $T_C\colon C^*\to A\otimes B$ and image $W$. Let $\Sigma=\mathrm{Seg}(\mathbb PA\times\mathbb PB)$ and $X_W=\mathbb PW\cap\Sigma$, scheme-theoretically. For a finite scheme $\operatorname{Spec}\mathcal B\to\mathbb PA\times\mathbb PB$ given by unimodular $\alpha\in A\otimes\mathcal B$ and $\beta\in B\otimes\mathcal B$, put
$$\Phi\colon\mathcal B^*\to A\otimes B,\qquad \varphi\mapsto\varphi(\alpha\beta).$$
Its image is the cone over the span of the image scheme. This holds because the kernel of $(A\otimes B)^*\to\mathcal B$, $L\mapsto L(\alpha\beta)$, has annihilator $\operatorname{im}\Phi$.

**Theorem B.**

1. Suppose $R\subseteq\mathbb PA\times\mathbb PB\times\mathbb PC$ is finite, $\operatorname{length}R\le r$ and $[T]\in\langle R\rangle$. Then the projection $\pi\colon R\to R'=\pi(R)$ is an isomorphism, $\operatorname{length}R'=r$, $R'\subseteq X_W$ and $\langle R'\rangle=\mathbb PW$. Moreover $R$ is Gorenstein.
2. Conversely, suppose $R'\subseteq X_W$ is Gorenstein of length $r$ with $\langle R'\rangle=\mathbb PW$. Then there is $R\cong R'$ in $\mathbb PA\times\mathbb PB\times\mathbb PC$ with $[T]\in\langle R\rangle$.
3. (a) If $X_W$ contains a length-$r$ subscheme $R'$ with $\langle R'\rangle=\mathbb PW$ in the smoothable component of $\mathrm{Hilb}_r(\mathbb PA\times\mathbb PB)$, then border rank $T\le r$. (b) Conversely, if border rank $T\le r$, then $X_W$ contains a length-$r$ subscheme in that smoothable component, though possibly with a smaller span. So if every length-$r$ subscheme of $X_W$ spans $\mathbb PW$, then border rank $\le r$ iff $X_W$ has a smoothable length-$r$ subscheme.
4. Hence:
   * cactus rank $\le r$ iff $X_W$ has a Gorenstein spanning length-$r$ subscheme;
   * smoothable rank $\le r$ iff $X_W$ has a Gorenstein smoothable one;
   * rank $\le r$ iff $X_W$ has $r$ spanning reduced points.
5. Border cactus rank $\le r$ implies that $X_W$ has a length-$r$ subscheme.

**Proof.**

**(1)** $\mathcal O_{R'}\hookrightarrow\pi_*\mathcal O_R$, so $\operatorname{length}R'\le\operatorname{length}R\le r$.

First, $W\subseteq\widehat{\langle R'\rangle}$. Let $\psi\in A^*\otimes B^*$ vanish on $R'$ as a section of $\mathcal O(1,1)$, and let $\gamma^*\in C^*$. Then $\pi^*\psi\cdot\gamma^*$ vanishes on $R$ as a section of $\mathcal O(1,1,1)$. So $0=(\psi\otimes\gamma^*)(T)=\psi(T(\gamma^*))$.

Since $\dim W=r\ge\dim\widehat{\langle R'\rangle}$, we get $\operatorname{length}R'=r=\operatorname{length}R$ and $\widehat{\langle R'\rangle}=W$. So $\mathcal O_{R'}\to\pi_*\mathcal O_R$ is an isomorphism, $R\cong R'$, and $R'\subseteq\mathbb PW\cap\Sigma=X_W$.

Write $R=\operatorname{Spec}\mathcal B$ with $\alpha,\beta,\gamma$ after trivialising. By the duality above, $T=\psi(\alpha\beta\gamma)$ for some $\psi\in\mathcal B^*$. Then for $c^*\in C^*$,
$$T(c^*)=\Phi\big(c^*(\gamma)\,\psi\big),\qquad (g\psi)(x):=\psi(gx).$$
$\Phi$ maps the $r$-dimensional $\mathcal B^*$ onto $W$, so it is injective. Since $T_C$ is injective, $c^*\mapsto c^*(\gamma)\psi$ is an injection $C^*\to\mathcal B^*$ of $r$-dimensional spaces. Hence $\mathcal B\psi=\mathcal B^*$, so $\mathcal B^*$ is cyclic and $\mathcal B$ is Gorenstein.

**(2)** Write $R'=\operatorname{Spec}\mathcal B$ via $\alpha,\beta$, and choose $\psi$ with $\mathcal B\psi=\mathcal B^*$. As in (1), $\Phi\colon\mathcal B^*\to W$ is an isomorphism. Define $\tau\colon C^*\to\mathcal B$ by $\tau(c^*)\psi=\Phi^{-1}(T(c^*))$. Then $\tau$ is bijective, so the coordinates of the corresponding $\gamma\in C\otimes\mathcal B$ span $\mathcal B$. In particular they generate the unit ideal, so $(\alpha,\beta,\gamma)$ is a closed embedding $R\cong R'$. Moreover $\psi(\alpha\beta\gamma)$ has slices $\Phi(\tau(c^*)\psi)=T(c^*)$.

**(3a)** Let $\mathcal H=\mathrm{Hilb}_r^{\rm sm}(\mathbb PA\times\mathbb PB)$, the closure of the locus of $r$ distinct points; it is irreducible and projective. On the open set $\Omega\subseteq\mathcal H$ where the restriction $A^*\otimes B^*\to H^0(\mathcal O_R(1,1))$ is surjective (equivalently $\dim\widehat{\langle R\rangle}=r$), the map $R\mapsto\widehat{\langle R\rangle}\in\mathrm{Gr}(r,A\otimes B)$ is a morphism, being the annihilator of the kernel of a surjection of vector bundles. Hence $E=\{(R,M):R\in\Omega,\ M\in\operatorname{Hom}(C^*,\widehat{\langle R\rangle})\}$ is a vector bundle over $\Omega$, so it is irreducible. The map $E\to A\otimes B\otimes C$, $(R,M)\mapsto M$, sends the dense open set where $R$ is reduced into tensors of rank $\le r$. Hence its whole image lies in the closure. $R'\in\Omega$ by hypothesis, and $(R',T_C)\in E$.

**(3b) and (5).** Let $\mathcal U$ be the open set of tensors with injective $C$-flattening, and let $\mathcal H'$ be $\mathrm{Hilb}_r^{\rm sm}$ for (3b) and $\mathrm{Hilb}_r$ for (5). Both are projective. On $\mathcal H'\times\mathcal U$ we have two maps out of $(A\otimes B)^*$: the restriction $\rho$ to the rank-$r$ bundle $\mathcal O^{[r]}(1,1)$, and $\tau\colon L\mapsto L\circ T'_C\in C$, which is surjective on $\mathcal U$. Put
$$\mathcal I=\{\operatorname{rank}(\rho,\tau)\le r\}.$$
It is closed, being a minors condition. Since $\operatorname{rank}\tau=r$, a point lies in $\mathcal I$ iff $\ker\tau\subseteq\ker\rho$. Dually, $\widehat{\langle R'\rangle}=(\ker\rho)^\perp\subseteq(\ker\tau)^\perp=T'(C^*)$, that is, $R'\subseteq\mathbb P\,T'(C^*)$. So the projection $\mathcal Z$ of $\mathcal I$ to $\mathcal U$ is closed. By (1), every tensor in $\mathcal U$ of rank $\le r$ (for (3b)) or cactus rank $\le r$ (for (5)) lies in $\mathcal Z$, witnessed by $R'$ of length $r$. For (3b) this needs $R'$ smoothable: a set of $r$ reduced points is. Hence the closure of these sets, intersected with $\mathcal U$, lies in $\mathcal Z$. This uses only that $\overline{S}\cap\mathcal U$ is the closure of $S\cap\mathcal U$ in $\mathcal U$ for $\mathcal U$ open. A point of $\mathcal Z$ over $T$ is a length-$r$ $R'\subseteq\mathbb PW\cap\Sigma=X_W$, in $\mathcal H'$.

Spanning can fail in the limit: only $\langle R'\rangle\subseteq\mathbb PW$ survives, since rank is only lower semicontinuous. This is why (3) is stated in two halves.

**(4)** follows from (1), (2) and the intrinsic nature of smoothability; $R\cong R'$. The rank case is the classical slice criterion. ∎

The NP-hardness of cactus and border cactus rank in the repository note GeometryForecasts (Cactus.md) is a special case of (5): on its no-instances $X_W$ is reduced of length $<r$. Theorem B adds the exact characterisations (2)–(4) and the Gorenstein mechanism.

---

## C. Structure tensors: a cactus and smoothable Bläser–Lysikov theorem

Let $A$ be commutative and unital with $\dim A=d$, and let $T_A\in A^*\otimes A^*\otimes A$ be its multiplication. The $A$-flattening $\varphi\mapsto\varphi\circ\mu$ is injective because $\varphi(1\cdot a)=\varphi(a)$. Its image $W_A=\{(a,b)\mapsto\varphi(ab)\}$ is characterised by the linear equations $\Phi(a,b)=\Phi(ab,1)$.

**Lemma.** $X_{W_A}\cong\operatorname{Spec}A$, and $\langle X_{W_A}\rangle=\mathbb PW_A$.

**Proof.**

* *The points lie in one chart.* Let $\Phi=\lambda\otimes\mu\neq0$ lie in $W_A$, with $\Phi(a,b)=\varphi(ab)$. Then $\varphi(a)=\lambda(a)\mu(1)$ and $\varphi(b)=\lambda(1)\mu(b)$, so $\lambda(1)\mu(1)=\varphi(1)\ne0$. Hence $X_{W_A}$ lies in the chart $\{\Phi(1,1)\neq0\}$. There, $\Sigma$ is the affine space $\{(\lambda,\mu):\lambda(1)=\mu(1)=1\}$ embedded by $\lambda\otimes\mu$, scheme-theoretically.
* *The equations.* The equations of $W_A$ become $\lambda(a)\mu(b)=\lambda(ab)\mu(1)=\lambda(ab)$. With $a=1$ this gives $\mu=\lambda$, and then $\lambda(a)\lambda(b)=\lambda(ab)$. These are exactly the equations of $\operatorname{Hom}_{\rm alg}(A,-)=\operatorname{Spec}A\subseteq\operatorname{Spec}\operatorname{Sym}A$.
* *The span.* The embedding is $\alpha=\beta=\sum e_i^*\otimes e_i$, whose coordinates span $A$, so it is a closed embedding. Its $\Phi$-map is $\varphi\mapsto\varphi(\alpha\beta)=\varphi\circ\mu$, with image $W_A$. ∎

**Theorem C.** In $T_A$'s format, with threshold $d$:

| Invariant equals $d$ | iff |
|---|---|
| rank | $A\cong k^d$ |
| border rank | $A$ smoothable (Bläser–Lysikov, MFCS 2016) |
| smoothable rank | $A$ Gorenstein and smoothable |
| cactus rank | $A$ Gorenstein |

**Proof.** The only length-$d$ subscheme of $X_{W_A}\cong\operatorname{Spec}A$ is $\operatorname{Spec}A$ itself, and it spans. Apply Theorem B(2)–(4): $\operatorname{Spec}A$ is reduced iff $A\cong k^d$. ∎

**Corollary D.** Let $A_n=k[x_1,\dots,x_n]/\mathfrak m^2$ with $n\ge2$, so $T_{A_n}=T_n$ as in the table. $A_n$ is smoothable (it is the GM sink point, contracted from everything in its chart) and not Gorenstein, since its socle $\mathfrak m$ has dimension $n\ge2$. Hence border rank $=n+1<$ cactus rank $\le$ smoothable rank $\le$ rank. For $n=2$ this is a concise $3\times3\times3$ tensor of minimal border rank whose cactus rank is not minimal.

**Link to Theorem A.** Within $H_{d,N}$, the algebras whose structure tensor has minimal smoothable rank are exactly the Gorenstein ones, an open set. The GM sink $\mathfrak m^2$, where Theorem A locates a non-$\mathbb Q$-Gorenstein singularity of the variety $H_{N+1,N}$, is an algebra whose structure tensor has minimal border rank but non-minimal cactus rank (Corollary D).

---

## E. Cactus rank is in HN

**Proposition.** "cactus rank $T\le r$" holds iff there exist:

* structure constants of a commutative unital associative algebra $\mathcal B$ on $k^r$;
* $\alpha\in A\otimes\mathcal B$, $\beta\in B\otimes\mathcal B$, $\gamma\in C\otimes\mathcal B$, each unimodular (witnessed by $u$ with $\sum u_i\alpha_i=1$, and so on);
* $\psi\in\mathcal B^*$ with $T=\psi(\alpha\beta\gamma)$.

**Proof.** Necessity: trivialise $\mathcal O_R(1,1,1)$ on the finite scheme $R$. Sufficiency: the image $R$ of $\operatorname{Spec}\mathcal B$ has length $\le r$. A linear form vanishing on $R$ pulls back to $0$, so it kills $\psi(\alpha\beta\gamma)$. ∎

This is a system of polynomially many integer equations of degree $\le4$, so the problem is in HN. HN lies in PSPACE, and in AM under GRH (Koiran 1996). Combined with the NP-hardness in the repository note GeometryForecasts, cactus rank over $\mathbb C$ is NP-hard and in HN. This is the same bracket as ordinary rank, which Shitov (arXiv 1611.01559) shows is HN-complete.

---

## F. Check of Gałązka–Michałek (arXiv 2612.28277)

Every step was checked:

* the chart reduction to the $c^m_{kl}$;
* contraction and openness of the Gorenstein locus;
* Lemma 2.5: the units of a positively graded domain are constants, and $\chi$ is algebraic via $M/\mathfrak mM$ because $\mathrm{GL}$ fixes $P_0$;
* the conormal splitting at $P_1$, with tangent dimension $44+5+1+4+20+16=90=10\cdot9$;
* the count $-33+\rho$, and $13\nmid-34,-35$.

No error found. The Macaulay2 value $\rho=-1$ is never used, and Theorem A shows that neither value is compatible with any index. We could not check the statements about Lee's non-Cohen–Macaulay claim (a private communication) or about Ercan's preprint. The abstract's "finte" is a typo.

The second preprint, Lam–Li–Zaffalon (arXiv 2612.29423), concerns Chow–Lam forms of positroid varieties. It has no usable link to this cluster. We checked only the introductory example ($\Pi_\Gamma=V(\Delta_{12},\Delta_{34},\Delta_{56})\subset\mathrm{Gr}(2,6)$ has dimension $5=dm-1$, correct) and did not audit the paper.

## What is new relative to the sources

* **A:** GM prove only non-Gorenstein for $(10,9)$. New here: all $N\ge9$ at the fat point; the index-free (non-$\mathbb Q$-Gorenstein) statement, via a second, curvilinear fixed point that pins the character; independence from the Macaulay2 value.
* **A′:** New: propagation to all $d\ge10$, $N\ge9$ (graph-chart and étale lemmas).
* **B:** New: the exact scheme-theoretic characterisation at the flattening threshold of border, smoothable and cactus rank, with Gorensteinness as the separating condition. The repository note GeometryForecasts (Cactus.md) has only a Hilbert-function necessary condition.
* **C:** New relative to the supplied sources: cactus rank and smoothable rank of structure tensors characterise Gorenstein and Gorenstein-smoothable algebras. Border rank is Bläser–Lysikov.
* **D:** New explicit concise $3\times3\times3$ tensor of minimal border rank with non-minimal cactus rank. It follows from C, but we did not verify that this is absent from the literature.
* **E:** The HN upper bound for cactus rank. Simple, and possibly folklore.

## Enumeration-only data

The program hankel_points.cpp (C++, beside this report) works over $\mathbb F_7$. For each algebra it counts the projective points of $\mathbb PW_A$ that lie on the rank-one locus, and the algebra homomorphisms $A\to\mathbb F_7$. The two counts agree in every case, consistent with the Lemma of §C:

| Algebra | Segre points | Homomorphisms |
|---|---:|---:|
| $k[x,y]/\mathfrak m^2$ | 1 | 1 |
| $k[x]/(x^3)$ | 1 | 1 |
| $k[x]/(x^2(x-1))$ | 2 | 2 |
| $k[x,y,z]/\mathfrak m^2$ | 1 | 1 |
| $k[x,y]/(xy,x^2-y^2)$ | 1 | 1 |

## Open questions

1. **Border cactus at the threshold.** Is the converse of B(5) true? For a non-Gorenstein, non-smoothable algebra $A$ (for example general Hilbert function $(1,4,3)$), is $T_A$ in the cactus variety $\kappa_d$?
2. **Hardness of smoothability.** By Theorem C and Bläser–Lysikov, smoothability of an explicitly given algebra is equivalent to "border rank $T_A\le\dim A$". Is it NP-hard? The gadget of GeometryForecasts does not transfer: for the $m^3=0$ algebra $A_W$, the scheme $X$ acquires an embedded point that equals $\operatorname{Spec}A_W$ itself.
3. **Small cases.** Determine whether $H_{d,N}$ is Gorenstein, or $\mathbb Q$-Gorenstein, for $N\le8$ or $d\le9$. Our method needs a smooth fixed point in the $\mathfrak m^2$ chart whose weight differs from $-3\operatorname{wt}\det\lambda$. Every curvilinear or planar fixed point gives exactly that value.
4. **Exact cactus rank of $T_n$ in Corollary D.** Is it $n+2$?

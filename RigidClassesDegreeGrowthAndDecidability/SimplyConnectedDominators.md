# Simply connected flexible dominators, the middle case of the weight classification, and the structure of the 729-dimensional example

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Simply connected flexible dominators.** Let $T$ be a simply connected closed oriented $n$-manifold, $n\ge5$, with $b_2(T)=0$, whose minimal model is not rationally inflexible. Then there are a simply connected closed oriented $(n-1)$-manifold $N$ and $d_0\ge1$ such that the spin $M=\partial(D^2\times N_0)$ of $N$ ($N_0$ = $N$ minus an open disc) is a simply connected, flexible closed $n$-manifold with $D(M,T)\supseteq d_0\mathbb Z$. | PROVED |
| 2 | For simply connected closed $T$ with $n\ge5$ and $b_2(T)=0$, the following are equivalent: rationally inflexible; strongly inflexible; $D(M,T)$ finite for every simply connected closed $M$; $T$ is not dominated by a simply connected flexible manifold. In particular every manifold $T_{729}$ of Theorem 12.3 is dominated by a simply connected flexible manifold; so an inflexible manifold can be dominated by a flexible one even when both are simply connected (Neofytidis's question, end of Section 12 of the paper). | PROVED |
| 3 | **Structure of $\nu$ in the 729-dimensional algebra $\mathcal N$.** $\nu=t^2m$, where $m=\alpha's-x^{26}(\sigma t-\zeta s)$ is a cocycle representing the Massey product $\langle x^{26},x^{26},s\rangle$; and $\partial\nu=A_s\,\dot s+A_t\,\dot t+dP$ with explicit cocycles $A_s,A_t$ and explicit $P$. Hence the circle transfer of $\omega_{T_{729}}$ is carried by the two loop generators $\mathbf s s,\mathbf s t$ only. | PROVED |
| 4 | Every derivation of $\mathcal N$ of negative degree commuting with $d$ kills $[\nu]$. Consequently, for every $j\ge1$, every map $F:S^j\times T_{729}\to T_{729}$ whose restriction to a slice $\{*\}\times T_{729}$ is homotopic to the identity satisfies $F^*\omega=1\times\omega$: families of self-maps never move the fundamental class, and the circle families of item 2 must leave the identity component. | PROVED (the case $j\ge2$ uses the Lupton–Smith model of adjoint maps) |
| 5 | **Case (iii) is non-empty.** If $R_1$ is rationally inflexible and $R_2$ carries a positive weight detecting its fundamental class, then $R_1\otimes R_2$ has a weight non-negative on generators detecting $[\nu]$ but no positive weight. Explicit examples: $T_{36}\times S^2$ (dimension 38), $P_{208}\times S^k$, $P_{208}\times\mathbb{CP}^k$. All of them are flexible. | PROVED |
| 6 | A nonzero infinitesimally rigid class of positive degree excludes every positive weight. | PROVED |
| 7 | **Algebraic content of Question 12.7.** For $R$ as in Theorem 5.7, the following are equivalent: (a) some weight non-negative on a generating space detects $[\nu]$; (b) some dga endomorphism of $R$ of degree $\notin\{0,\pm1\}$ has linear parts with characteristic polynomials in $\mathbb Z[X]$; (c) some dga endomorphism of degree $\notin\{0,\pm1\}$ preserves a full lattice in every $V^k$. Hence case (iii) is exactly the set of non-strongly-inflexible models on which every lattice-level (rational homotopy) obstruction to flexibility vanishes. | PROVED |
| 8 | If $E$ is a weight non-negative on generators and $T$ is a simply connected finite complex with model $R$, there is $N\ge1$ such that for every $m\equiv1\pmod N$ the automorphism $m^E$ preserves the lattices $\pi_k(T)/\mathrm{tors}$ and $H^k(T;\mathbb Z)/\mathrm{tors}$ for all $k$. | PROVED |
| 9 | Torsion obstructions die under powers: in the Postnikov induction for realising $m^E$ ($m\equiv1$ mod a suitable $N$), whenever the rational obstruction at a stage vanishes, some power of the stage map lifts integrally. | PROVED |
| 10 | Characterisation of inflexibility (Question 12.7 and its converse to Corollary 12.2): the remaining gap is a single rational "discrepancy" class at each Postnikov stage (precise formulation in §6). Whether every manifold in case (iii) is flexible remains open. | OPEN |

"The paper" means *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; short version in the repository note SimplyConnectedStronglyInflexibleManifolds); its results are cited by number: Lemma 2.9 (nonzero degree implies isomorphism), Theorem 2.11 (realisation by manifolds), Definition 2.12 (weights), Proposition 5.5, Lemma 5.6, Theorem 5.7 (Theorem A), Corollary 5.11, Theorem 6.1, Lemma 6.2, Theorem 7.10 ($\mathcal R_{36}$), Theorem 12.1 (integrality), Corollary 12.2, Theorem 12.3 (the algebra $\mathcal N$), Remark 12.4, Questions 12.6 and 12.7. "The companion note on the free loop space" is the repository note StrongInflexibilityIsRationalInflexibility (file LoopSpaceCriterion.md), *Infinitesimal rigidity seen from the free loop space, and the converse to strong inflexibility*; it proves that for simply connected closed $T$ rational inflexibility, strong inflexibility, and the vanishing of $D(S^1\times N,T)$ for all $N$ are equivalent, via the circle transfer $\mathcal T(\omega)\in H^{n-1}(LT;\mathbb Q)$ (its Theorems 1, 2, 4). That result is used, not reproved.

---

## 0. Conventions

$R=(\Lambda V,d)$ denotes a simply connected minimal Sullivan algebra over $\mathbb Q$ of finite type with Poincaré duality cohomology of formal dimension $n$ and fundamental cocycle $\nu$. $\Omega_R$ is the module of Kähler differentials, free on $\dot v$, $v\in V$, with $\partial v=\dot v$, $d\dot v=\partial(dv)$ and $d(r\dot v)=(dr)\dot v+(-1)^{|r|}r\,d\dot v$. A weight is as in Definition 2.12; it *detects* $[\nu]$ if $[\nu]$ has nonzero weight; it is *non-negative on generators* if some homogeneous generating space consists of elements of weight $\ge0$. For closed oriented $n$-manifolds, $D(M,T)$ is the set of degrees of maps $M\to T$; $T$ is flexible if $D(T,T)$ is infinite; $M$ dominates $T$ if some map $M\to T$ has nonzero degree. The four cases (i)–(iv) are those listed after Corollary 12.2.

---

## 1. Simply connected flexible dominators (items 1, 2)

**Theorem 1.** Let $T$ be a simply connected closed oriented $n$-manifold, $n\ge5$, with $b_2(T)=0$, whose minimal model $R$ is not rationally inflexible. Then there are a simply connected closed oriented $(n-1)$-manifold $N$, a closed disc $B\subset N$, and $d_0\ge1$ with the following property. Put $N_0=N\setminus\mathrm{int}\,B$ and
$$M=\partial(D^2\times N_0)=(S^1\times N_0)\cup(D^2\times\partial N_0).$$
Then $M$ is a simply connected closed oriented $n$-manifold, it admits self-maps $\rho_t$ of degree $t$ for every $t\in\mathbb Z$, and there is $G:M\to T$ with $\deg(G\circ\rho_t)=t\,d_0$. In particular $M$ is flexible, it dominates $T$, and $D(M,T)\supseteq d_0\mathbb Z$.

*Proof.* **Step 1: $\pi_1(LT)$ is finite.** The free loop fibration $\Omega T\to LT\to T$ has the section by constant loops, so $\pi_2(LT)\to\pi_2(T)$ is onto, the boundary map $\pi_2(T)\to\pi_1(\Omega T)$ is zero, and $\pi_1(LT)\cong\pi_1(\Omega T)\cong\pi_2(T)\cong H_2(T;\mathbb Z)$ (Hurewicz, $T$ simply connected). Since $b_2(T)=0$ and $T$ is a finite complex, this group is finite. $LT$ is path connected because $T$ is simply connected, and has the homotopy type of a CW complex (Milnor).

**Step 2: a simply connected $N$ detecting the circle transfer.** By Theorem 5.7 the class $[\nu]$ is not infinitesimally rigid, so by the companion note on the free loop space (Theorem 1 there) the circle transfer $\kappa=\mathcal T(\omega_T)\in H^{n-1}(LT;\mathbb Q)$ is nonzero. Let $p:\widetilde L\to LT$ be the universal covering; it is finite by Step 1, so $p^*$ is injective on rational cohomology (transfer: $p_!p^*$ is multiplication by the number of sheets). Choose $c\in H_{n-1}(\widetilde L;\mathbb Q)$ with $\langle p^*\kappa,c\rangle\ne0$. By Thom's theorem (Thom, *Quelques propriétés globales des variétés différentiables*, Théorème II.29) there are a closed oriented $(n-1)$-manifold $N_1$, a map $h_1:N_1\to\widetilde L$ and $\lambda\ne0$ with $(h_1)_*[N_1]=\lambda c$. Connected sums (surgery on $0$-spheres) and surgery on embedded circles representing generators of $\pi_1$ are possible because $n-1\ge4$: circles embed by general position, have trivial normal bundles since $N_1$ is orientable, and surgery on a circle $\gamma$ in a manifold of dimension $\ge4$ replaces $\pi_1$ by $\pi_1/\langle\!\langle\gamma\rangle\!\rangle$. Because $\widetilde L$ is simply connected, $h_1$ extends over each 2-handle (and over each 1-handle) of the trace. The result is a simply connected closed oriented $N$ with $h':N\to\widetilde L$, bordant to $(N_1,h_1)$ over $\widetilde L$; hence $h'_*[N]=\lambda c$. Put $h=p\circ h':N\to LT$. Then $\langle\kappa,h_*[N]\rangle=\lambda\langle p^*\kappa,c\rangle\ne0$.

**Step 3: the circle family.** Let $F=\mathrm{ev}\circ(\mathrm{id}\times h):S^1\times N\to T$. By the companion note (Theorem 2, proof of (vi)$\Rightarrow$(ii)), $\deg F=\pm\langle\kappa,h_*[N]\rangle\ne0$; put $d_0=|\deg F|$. Choose a closed disc $B\subset N$. Since $B$ is contractible and $LT$ is path connected, $h|_B$ is homotopic to the constant map onto the constant loop at a base point $*\in T$; by homotopy extension we may assume $h(B)=\{c_*\}$. Then $F(z,x)=*$ for $x\in B$.

**Step 4: the spin.** $D^2\times N_0$ is a compact $(n+1)$-manifold with boundary $M$. $N_0$ is a compact connected manifold with non-empty boundary, so it has a handle decomposition with handles of index $\le n-2$; hence $D^2\times N_0$ has one with handles of index $\le n-2$, and the dual decomposition relative to $M$ has handles of index $\ge3$. So $M\hookrightarrow D^2\times N_0$ is $2$-connected and $\pi_1(M)\cong\pi_1(N_0)\cong\pi_1(N)=1$ (removing a disc from a manifold of dimension $\ge3$ does not change $\pi_1$). $M$ is orientable as the boundary of an orientable manifold.

Define $G:M\to T$ by $G=F$ on $S^1\times N_0$ and $G\equiv*$ on $D^2\times\partial N_0$; this is continuous since $F\equiv*$ on $S^1\times\partial N_0\subset S^1\times B$. For $t\in\mathbb Z$ let $\pi_t:D^2\to D^2$, $re^{i\phi}\mapsto re^{it\phi}$ (continuous, restricting to $z\mapsto z^t$ on $S^1$), and $\rho_t=(\pi_t\times\mathrm{id})|_M$. It maps $M$ to $M$, and $\deg\rho_t=t$: a point of $S^1\times\mathrm{int}N_0$ has $|t|$ preimages, all with local degree $\mathrm{sign}(t)$.

**Step 5: degrees.** Let $Z=(S^1\times N_0)/(S^1\times\partial N_0)$. The quotient maps $q_1:S^1\times N\to Z$ (collapsing $S^1\times B$) and $q_2:M\to Z$ (collapsing $D^2\times\partial N_0$) both send the fundamental class to the generator of $H_n(Z;\mathbb Z)\cong H_n(S^1\times N_0,S^1\times\partial N_0)\cong\mathbb Z$, by excision, for compatible orientations. $F$ and $G$ both factor through the same map $\bar F:Z\to T$, so $\deg G=\deg F$. Likewise $G\circ\rho_t=\bar F\circ\bar\mu_t\circ q_2$ and $F\circ(\mu_t\times\mathrm{id})=\bar F\circ\bar\mu_t\circ q_1$, where $\mu_t(z)=z^t$ and $\bar\mu_t$ is the induced self-map of $Z$; hence $\deg(G\circ\rho_t)=\deg(F\circ(\mu_t\times\mathrm{id}))=t\deg F$. ∎

**Corollary 2.** Let $T$ be a simply connected closed oriented $n$-manifold, $n\ge5$, $b_2(T)=0$. The following are equivalent: (a) the minimal model of $T$ is rationally inflexible; (b) $T$ is strongly inflexible; (c) $D(M,T)$ is finite for every simply connected closed oriented $n$-manifold $M$; (d) $T$ is not dominated by any simply connected flexible closed manifold.

*Proof.* (a)$\Rightarrow$(b) is Theorem 6.1; (b)$\Rightarrow$(c) is trivial; (c)$\Rightarrow$(a) and (d)$\Rightarrow$(a) are Theorem 1 (contrapositive); (b)$\Rightarrow$(d): if $g:M\to T$ has degree $e\ne0$ and $\varphi:M\to M$ has degree $k\notin\{0,\pm1\}$, then $g\circ\varphi^j$ has degree $ek^j$ (the remark at the end of Section 12 of the paper). ∎

**Application to $T_{729}$.** Every generator of $\mathcal N$ has degree $\ge8$, so $H^2(T_{729};\mathbb Q)=0$; and $\mathcal N$ is not rationally inflexible (Theorem 12.3(2)). Hence every $T_{729}$ is inflexible (Theorem 12.3(4)) and is dominated by a simply connected flexible closed $729$-manifold $M$, with $D(M,T_{729})\supseteq d_0\mathbb Z$. So an inflexible manifold can be dominated by a flexible one even when both manifolds are required to be simply connected, which settles the question of Neofytidis recorded at the end of Section 12 of the paper for these targets.

*Remark (on $b_2>0$).* The hypothesis $b_2(T)=0$ is used only to make $\pi_1(LT)\cong\pi_2(T)$ finite, so that $p^*$ is injective. For $b_2(T)>0$ the same proof works whenever $\mathcal T(\omega_T)$ pulls back nontrivially to the universal cover of $LT$; whether this always holds is left open (Question 3 below).

---

## 2. The structure of $\nu$ in the 729-dimensional algebra (item 3)

Notation of Theorem 12.3: $\mathcal N=\mathcal A\otimes\Lambda(s,t,\sigma,\tau,\zeta)$, $\mathcal A=\mathcal A_3$ the Arkowitz–Lupton algebra, $X:=x^{26}$, $ds=dt=0$, $d\sigma=s^2$, $d\tau=t^3$, $d\zeta=st-X$, $\alpha'\in\mathcal A^{415}$ with $d\alpha'=X^2$, $\nu=\zeta Xst^2-X\sigma t^3+\alpha'st^2$. Let $P_A\in\Omega_{\mathcal A}^{207}$ be the certificate of $X$: $\partial X=dP_A$ (for instance $P_A=26P$ with the explicit $P$ of the repository note RecentResultsCheckedAndExtended, hand-verified there).

**Proposition 3.**
1. $U:=\sigma t-\zeta s$ satisfies $dU=Xs$, and $m:=\alpha's-XU$ is a cocycle of degree $517$ representing an element of the Massey product $\langle[X],[X],[s]\rangle$. Moreover $\nu=t^2m$ exactly.
2. There is $Q_A\in\Omega_{\mathcal A}^{414}$ with $\partial\alpha'=2XP_A+dQ_A$.
3. With
$$A_s=t^2\alpha'+t^2X\zeta+t^3U-2Xs\tau,\qquad A_t=2tm-t^2X\sigma+t^2Us,$$
$$P=t^2U\,\dot\zeta-X\tau\,\dot\sigma+t^2s\,Q_A+2t^2U\,P_A,$$
one has $\partial\nu=A_s\,\dot s+A_t\,\dot t+dP$ in $\Omega_{\mathcal N}$, and $A_s$, $A_t$ are cocycles of $\mathcal N$.
4. Consequently the circle transfer of $\omega_{T_{729}}$ is, in the Vigué–Sullivan model $\mathcal L=\Lambda(\iota V\oplus\mathbf sV)$ of $LT_{729}$ used in the companion note, $\mathcal T(\omega)=\pm[\iota(A_s)\,\mathbf ss+\iota(A_t)\,\mathbf st]$ (in the companion's sign convention, $\sigma(r\dot v)=(-1)^{|r|}\iota(r)\mathbf sv$). It involves only the two loop generators of degrees $101$ and $105$.

*Proof.* (1) $d(\sigma t)=s^2t$ and $d(\zeta s)=(st-X)s$, so $dU=Xs$. Then $dm=X^2s-X\cdot Xs=0$; the defining system $X\cdot X=d\alpha'$, $X\cdot s=dU$ shows $m$ represents $\langle X,X,s\rangle$. Finally $t^2m=\alpha'st^2-Xt^2(\sigma t-\zeta s)=\alpha'st^2-X\sigma t^3+\zeta Xst^2=\nu$, using that $X$ and $t$ are even.

(2) $d(\partial\alpha'-2XP_A)=\partial(X^2)-2X\,dP_A=2X\partial X-2X\partial X=0$. By the Duality Theorem 5.1 for $\mathcal A$ (formal dimension $208$), $H^{415}(\Omega_{\mathcal A})$ is dual to $H^{-207}(\mathrm{Der}\,\mathcal A)$, which is zero: a derivation of degree $-207$ sends every generator (of degree $\le119$) to an element of negative degree. So the cycle is a boundary.

(3) Using $\partial(ab)=(\partial a)b+a\,\partial b$, graded commutativity of the module ($\dot s,\dot t,\partial X$ have even degree; $U,m,\dot\zeta,\dot\sigma$ odd), and $\nu=t^2m$:
$$\partial\nu=2tm\,\dot t+t^2s\,\partial\alpha'+t^2\alpha'\dot s-t^2U\,\partial X-Xt^3\dot\sigma-t^2X\sigma\,\dot t+t^2Xs\,\dot\zeta+t^2X\zeta\,\dot s .$$
Now, with $|t^2U|=309$ and $|X\tau|=525$ odd and $d\dot\zeta=t\dot s+s\dot t-\partial X$, $d\dot\sigma=2s\dot s$:
- $d(t^2U\dot\zeta)=t^2Xs\,\dot\zeta-t^2U(t\dot s+s\dot t-\partial X)$;
- $d(-X\tau\dot\sigma)=-Xt^3\dot\sigma+2X\tau s\,\dot s$;
- $d(t^2sQ_A)=t^2s\,\partial\alpha'-2t^2sXP_A$ by (2);
- $d(t^2UP_A)=t^2XsP_A-t^2U\,dP_A$, so $-2t^2U\,\partial X=2d(t^2UP_A)-2t^2XsP_A$.

Subtracting the first three from $\partial\nu$ and inserting the fourth, all terms in $\dot\zeta$, $\dot\sigma$, $\partial\alpha'$, $\partial X$ and $P_A$ cancel, and what remains is $A_s\dot s+A_t\dot t$. Cocycles: $dA_s=t^2X^2+t^2X(st-X)+t^3Xs-2Xst^3=0$, and, expanding $U$, $A_t=2tm-X\sigma t^2+\sigma st^3-\zeta s^2t^2$ gives $dA_t=-Xs^2t^2+s^3t^3-(s^3t^3-Xs^2t^2)=0$.

(4) By the companion note (Theorem 1, Proposition 1.2), $\mathcal T(\omega)=\pm\sigma_*[\partial\nu]$, and $\sigma$ is a chain map up to sign, so it kills $dP$. ∎

*Consistency check.* The Euler derivation $E$ of Theorem 12.3 gives $E(\nu)=L_E(\partial\nu)=sA_s-tA_t+d L_E(P)$; and indeed $sA_s-tA_t=-\nu-2d(X\sigma\tau)$ by direct expansion ($d(\sigma\tau)=s^2\tau-\sigma t^3$), in agreement with $E[\nu]=-[\nu]$.

*Use.* For any dga map $f:\mathcal N\to B$ and any $f$-derivation $\theta$ commuting with $d$ (a tangent vector to the variety of maps of Section 4.3 of the paper), Proposition 3(3) gives $[\theta f(\nu)]=[\theta(s)f(A_s)+\theta(t)f(A_t)]$: the first-order variation of the degree depends only on the variations of the two classes $f^*[s]\in H^{102}$, $f^*[t]\in H^{106}$. An explicit $N^{728}\to LT_{729}$ only has to detect the class $[\iota(A_s)\mathbf ss+\iota(A_t)\mathbf st]$.

---

## 3. Families of self-maps never move $\omega_{T_{729}}$ (item 4)

**Proposition 4.** Every derivation $\theta$ of $\mathcal N$ of degree $-j<0$ with $d\theta=(-1)^j\theta d$ satisfies $[\theta\nu]=0$.

*Proof.* Suppose $[\theta\nu]\ne0$ in $H^{729-j}(\mathcal N)$. By Poincaré duality there is a cocycle $y$ of degree $j$ with $[y\,\theta\nu]\ne0$. The map $y\theta$ is a derivation of degree $0$ (the sign in its Leibniz rule is $(-1)^{(|y|-j)|a|}=1$) and commutes with $d$, because $y$ is a cocycle of the same parity as $\theta$. By Theorem 12.3(3) its linear part is $\lambda E$ and $(y\theta)[\nu]=-\lambda[\nu]$; hence $\lambda\ne0$ and $y\,\theta(s)$ has a nonzero linear component $\lambda s$. A product of two elements of positive degree is decomposable, so $\theta(s)\in\mathcal N^0=\mathbb Q$, i.e. $j=102$ and $\theta(s)=c\ne0$. Then $\theta(s^2)=2cs$ and $d\theta(\sigma)=\theta(d\sigma)=2cs$, so $s$ would be a coboundary. That is impossible in a minimal algebra, where $d$ takes values in decomposables while $s$ is indecomposable. ∎

**Corollary 4'.** Let $j\ge1$ and $F:S^j\times T_{729}\to T_{729}$ with $F|_{\{*\}\times T_{729}}\simeq\mathrm{id}$. Then $F^*\omega=1\times\omega$.

*Proof.* The cross term of $F^*\omega$ lies in $H^j(S^j)\otimes H^{729-j}(T)$. For $j=1$ it vanishes because $H^{728}(T;\mathbb Q)\cong H^1(T;\mathbb Q)=0$. For $j\ge2$, the adjoint of $F$ is an element of $\pi_j(\mathrm{Map}(T,T),\mathrm{id})$. Its rationalisation is modelled by $v\mapsto v+e\,\theta(v)$, with $\theta$ a cycle of degree $-j$ in $\mathrm{Der}\,\mathcal N$ and $e$ the generator of $H^j(S^j)$ (Lupton–Smith, *Rationalized evaluation subgroups of a map II: Quillen models and adjoint maps*, J. Pure Appl. Algebra 209 (2007), Theorem 2.1 and its adjoint description; rationalisation of mapping-space components by Hilton–Mislin–Roitberg, Theorem II.3.11). So the cross term is $e\times[\theta\nu]=0$ by Proposition 4. ∎

So the circle families of Theorem 1 and of the companion note necessarily come from sources $N$ whose slice maps $\{*\}\times N\to T$ are far from the identity. The obstruction to strong inflexibility is invisible to every sphere-parametrised deformation of the identity of $T_{729}$.

---

## 4. Case (iii) is non-empty (items 5, 6)

**Proposition 6.** If $R$ (any Sullivan algebra) has a nonzero infinitesimally rigid class $u$ of positive degree, then $R$ has no positive weight.

*Proof.* Apply Corollary 5.11 to $f=\mathrm{id}:R\to R$ and a positive weight on $B=R$: then $[f(z)]=u$ would be $0$. ∎

**Theorem 5.** Let $R_1$ be rationally inflexible, and let $R_2$ be a simply connected minimal Sullivan algebra with Poincaré duality cohomology that carries a positive weight $E_2$ (for instance the minimal model of any formal space, Definition 2.12 and the remark after it). Then $R=R_1\otimes R_2$ is in case (iii):
1. the weight $0\otimes E_2$ ($E_2$ on $R_2$, zero on $R_1$) is non-negative on the generating space $V_1\oplus V_2$ and detects $[\nu_1\otimes\nu_2]$;
2. $R$ has no positive weight.

If $T_1,T_2$ are simply connected closed manifolds with models $R_1,R_2$ and $T_2$ is flexible, then $T_1\times T_2$ (model $R$) is flexible.

*Proof.* (1) Weights on tensor products: the derivation $0\otimes E_2$ commutes with $d$ and is diagonalisable with eigenvalues $\ge0$ on generators. $[\nu_2]$ has positive weight $w>0$, because $E_2$ is positive and $[\nu_2]$ has positive degree; so $[\nu_1\otimes\nu_2]$ has weight $w$. (2) $[\nu_1]$ is infinitesimally rigid by Theorem 5.7, with $\partial\nu_1=dP_1$. In $R$ the class $[\nu_1\otimes1]$ is nonzero (Künneth) and $\partial(\nu_1\otimes1)=d(P_1\otimes1)$, since $\Omega_{R}=\Omega_{R_1}\otimes R_2\oplus R_1\otimes\Omega_{R_2}$. Apply Proposition 6. Finally, if $\varphi$ is a self-map of $T_2$ of degree $k\notin\{0,\pm1\}$, then $\mathrm{id}\times\varphi$ has degree $k$. ∎

**Explicit examples.**
- $T_{36}\times S^2$, where $T_{36}$ is a closed manifold with model $\mathcal R_{36}$ (Theorem 7.10). Its dimension is $38$, and the model is $\mathcal R_{36}\otimes\Lambda(x_2,y_3)$, $dy_3=x_2^2$, with weight $x_2\mapsto1$, $y_3\mapsto2$, zero on $\mathcal R_{36}$.
- $P_{208}\times S^k$ ($k\ge2$) and $P_{208}\times\mathbb{CP}^k$, where $P_{208}$ is the Arkowitz–Lupton manifold (model $\mathcal A_3$, which exists by Crowley–Löh, *Functorial semi-norms on singular homology and (in)flexible manifolds*, Theorem 6.8).

All are flexible ($\mathrm{id}\times$ a degree-$2$ map). Thus case (iii) is non-empty, and the answer to Question 12.7 is positive on all products of this form. More generally it is positive for every $T$ in case (iii) that is a product with a flexible factor.

---

## 5. What a non-negative weight is, integrally (items 7–9)

**Theorem 7.** For $R$ as in Theorem 5.7 the following are equivalent.
- (a) Some weight non-negative on generators detects $[\nu]$.
- (b) Some dga endomorphism $\varphi$ of $R$ with $\deg\varphi\notin\{0,\pm1\}$ has, for every $k$, linear part on $V^k$ with characteristic polynomial in $\mathbb Z[X]$.
- (c) Some dga endomorphism $\varphi$ of $R$ with $\deg\varphi\notin\{0,\pm1\}$ preserves a full lattice $\Lambda_k\subset V^k$ for every $k$.
- (d) For every integer $m\ge2$ there is an automorphism of $R$ of degree $m^w$, $w>0$, whose linear part has only eigenvalues in $\{1,m,m^2,\dots\}$.

*Proof.* (a)$\Rightarrow$(d): $\varphi=m^E$ (Definition 2.12, $\varphi_t$ with $t=m$) acts on weight-$w$ generators by $m^w$, $w\ge0$, and has degree $m^{E[\nu]}$. Here $E[\nu]>0$: it is nonzero by assumption and $\ge0$ because all elements have weight $\ge0$. (d)$\Rightarrow$(c): take the lattice spanned by a homogeneous basis of the generating space; $m^w\in\mathbb Z$. (c)$\Rightarrow$(b): an endomorphism preserving a full lattice has an integer matrix in a lattice basis. (b)$\Rightarrow$(a): $\varphi$ is an automorphism by Lemma 2.9, and the proof of Theorem 12.1 uses about the self-map only that $\varphi$ is an automorphism of $R(n)$ of degree $d\notin\{0,\pm1\}$ whose linear parts have monic integral characteristic polynomials. It therefore applies verbatim: Proposition 5.5 with $\ell=v_p\circ N_{K/\mathbb Q}$, $p\mid d$, gives a weight with values $\ell(\mu)\ge0$ on an $E$-stable generating space, extended to $R$ by Lemma 5.6(3) with non-negative weights. ∎

So Question 12.7 is equivalent to asking whether **every rational endomorphism of degree $\ne0,\pm1$ that passes the lattice test on rational homotopy is realised, up to replacing it by another such endomorphism, by a self-map**. Item 8 shows the lattice test is passed by the actual homotopy lattices of $T$, not only by some lattice.

**Proposition 8.** Let $E$ be a weight on $R$ non-negative on generators, and $T$ a simply connected finite complex with minimal model $R$. There is $N\ge1$ such that for every $m\equiv1\pmod N$ the linear part of $m^E$ preserves $\Lambda_k=\mathrm{Hom}(\pi_k(T)/\mathrm{tors},\mathbb Z)\subset V^k$ (via $V^k\cong\mathrm{Hom}(\pi_k(T),\mathbb Q)$) for every $k\le n$, and $H(m^E)$ preserves $H^k(T;\mathbb Z)/\mathrm{tors}$ for every $k$. Moreover $\det$ of these integral maps is a power of $m$.

*Proof.* On $V^k$ the linear part of $m^E$ is $\sum_{w\ge0}m^wP_w$, where $P_w$ are the rational projections onto the weight spaces, $\sum_wP_w=\mathrm{id}$. Choose $N$ with $NP_w(\Lambda_k)\subseteq\Lambda_k$ for all $w$ and all $k\le n$. Then
$$m^E=\mathrm{id}+\sum_{w\ge1}(m^w-1)P_w,$$
and $m-1\mid m^w-1$ for $w\ge0$, so $N\mid m^w-1$ and the sum preserves $\Lambda_k$. The determinant is $\prod_wm^{w\dim}$. The same argument applies to $H^k(T;\mathbb Q)=\bigoplus_wH^k_w$ with the lattice $H^k(T;\mathbb Z)/\mathrm{tors}$. ∎

(With $m\equiv0\pmod N$ instead, the classical choice for positive weights, the weight-$0$ projection $P_0$ would not be integral. The congruence $m\equiv1$ is what makes weight $0$ harmless. Negative weights cannot be handled this way, in accordance with Theorem 12.3.)

**Lemma 9 (torsion obstructions die under powers).** Let $T$ be a simply connected finite complex with Postnikov stages $T_j$ and $k$-invariants $\kappa_k\in H^{k+1}(T_{k-1};\pi_k)$, $\pi_k=\pi_k(T)$. Let $h:T_{k-1}\to T_{k-1}$ be a self-map and $B\in\mathrm{End}(\pi_k)$, and let $m\ge1$ be an integer such that:
1. $h$ induces isomorphisms on $\pi_j\otimes\mathbb Z[1/m]$ for $j<k$, and $B\otimes\mathbb Z[1/m]$ is an isomorphism;
2. $\delta(h,B):=h^*\kappa_k-B_*\kappa_k$ is a torsion class;
3. $B_*$ is the identity on the torsion subgroup $G$ of $H^{k+1}(T_{k-1};\pi_k)$, and $\gcd(m,|G|)=1$.

Then there is $i\ge1$ such that $h^i$ lifts to a self-map of $T_k$ inducing $B^i$ on the fibre $K(\pi_k,k)$.

*Proof.* $T_{k-1}$ has finitely generated homotopy groups, so $H^{k+1}(T_{k-1};\pi_k)$ is finitely generated (Serre) and $G$ is finite. A self-map $g$ of $T_{k-1}$ lifts to a self-map of the principal fibration $T_k\to T_{k-1}$ with fibre map $K(C,k)$ if and only if $g^*\kappa_k=C_*\kappa_k$. For composites,
$$\delta(gg',CC')=g'^*\delta(g,C)+C_*\delta(g',C'),$$
because $g'^*$ commutes with change of coefficients. Hence $\delta(h^i,B^i)=\sum_{a+b=i-1}(h^*)^aB_*^{\,b}\,\delta(h,B)$, and since $\delta(h,B)\in G$ and $B_*|_G=\mathrm{id}$, this equals $\sum_{a=0}^{i-1}\alpha^a\delta$ with $\alpha=h^*|_G$. By (1), $h$ is a $\mathbb Z[1/m]$-local equivalence of simply connected spaces, so $h^*$ is an isomorphism on $H^{k+1}(T_{k-1};\pi_k)\otimes\mathbb Z[1/m]$. By (3), $G=G\otimes\mathbb Z[1/m]$, so $\alpha$ is a bijection of the finite group $G$, and $\alpha^r=\mathrm{id}$ for some $r\ge1$. With $i=r|G|$, $\sum_{a<i}\alpha^a\delta=|G|\sum_{a<r}\alpha^a\delta=0$. ∎

In the realisation of $m^E$ with $m\equiv1\pmod N$, where $N$ is also divisible by the exponents of the finite groups $G$ for $k\le n$, one takes $B=(m^E\text{ on a free complement})\oplus\mathrm{id}_{\mathrm{tors}}$. This $B$ is integral by Proposition 8 and satisfies (1) and (3), because the determinant is a power of $m$ and $m\equiv1$ modulo the exponent of $G$. Condition (2) is exactly the vanishing of the **rational** obstruction. That is the remaining issue (§6).

---

## 6. The characterisation of inflexibility: what is proved and the exact gap (item 10)

Combining the paper with the companion note and the results above, for a simply connected closed manifold $T$ with model $R$:

| case | strongly inflexible | inflexible |
|---|---|---|
| (i) no weight detects $[\nu]$ | yes (Theorem 6.1) | yes |
| (ii) a positive weight detects $[\nu]$ | no | no (flexible: Manin, Amann) |
| (iii) a non-negative but no positive weight | no (companion note; simply connected dominator if $b_2=0$, Theorem 1) | flexible for products with a flexible factor (Theorem 5); open in general |
| (iv) only weights with negative generator values detect | no (same) | yes (Corollary 12.2) |

and, by Theorem 12.1 and Theorem 7, **flexible $\Rightarrow$ (ii) or (iii) $\Leftrightarrow$ some lattice-preserving rational endomorphism of degree $\ne0,\pm1$ exists**.

**The gap, precisely.** Fix $T$ in case (iii), $E$, and $N$ as in Proposition 8 and Lemma 9. Realise $m^E$ by induction on Postnikov stages, keeping at stage $k-1$ a self-map $h_{k-1}$ whose rational model is the restriction $\psi|_{\Lambda V^{<k}}$ of an automorphism $\psi$ of $R(n)$ with linear part $m^{iE}$ ("good" maps). Then the rational obstruction at stage $k$ vanishes ($\psi$ itself supplies a rational lift), Lemma 9 applies, and some power of $h_{k-1}$ lifts integrally. The lift is unique only up to the lattice $L_k=\mathrm{im}\,H^k(T_{k-1};\pi_k)$ inside the twist space $K_k=H^k(\Lambda V^{<k})\otimes\mathrm{Hom}(V^k,\mathbb Q)$. The good lifts form an affine subspace $\psi+W_k$, where $W_k\subseteq K_k$ is the subspace of twists that extend to automorphisms of $R(n)$ with trivial linear part. The induction continues if and only if the **discrepancy** of the integral lift lies in $W_k+L_k$. If every discrepancy lies there, then $T$ is flexible, with a self-map whose rational model has linear part $m^{IE}$ and hence degree $m^{IE[\nu]}$. An automorphism with trivial linear part is unipotent and has degree $1$, so the degree depends only on the linear part.

Two facts limit the shortcuts. Requiring $W_k=K_k$ for all $k$ already fails for $P_{208}\times S^2$, which is nevertheless flexible: the twist $y\mapsto y+x_8x_2$ at $k=10$ does not extend, because $x_8^4x_2$ is not exact. And replacing the lift by powers changes the discrepancy by $\sum_{a<i}\mathrm{Ad}(\psi)^{-a}$, which has eigenvalues $m^{e}$ of both signs on $K_k/W_k$, so powers alone do not force it into the lattice. Whether the converse of Corollary 12.2 holds, that is, whether inflexibility is exactly "no weight non-negative on generators detects $[\nu]$", is therefore equivalent to the vanishing of these discrepancies modulo $W_k+L_k$ for a suitable choice of $m$ and of lifts. It remains OPEN.

---

## Enumeration-only data

None. No computation was used; every identity in Proposition 3 is verified by hand in the text.

---

## Open questions

1. **(Question 12.7 / converse of Corollary 12.2.)** Is every simply connected closed manifold in case (iii) flexible? Equivalently (Theorem 7, §6): can the Postnikov discrepancies in $K_k/(W_k+L_k)$ always be removed for some $m\equiv1\pmod N$? A first test case that is not a product: a non-trivial fibration over $P_{208}$ (weight $0$) with positively weighted fibre, twisted by classes of $P_{208}$.
2. Is there a model in case (iii) that is not, up to isomorphism, a tensor product of a weight-zero algebra and a positively weighted one? By §5 the sub-algebra generated by weight-$0$ generators is always a sub-Sullivan algebra, so case (iii) models are always relative Sullivan algebras $\Lambda V_0\to\Lambda V_0\otimes\Lambda V_+$ with positively weighted fibre; the question is whether the twisting can be essential.
3. For $b_2(T)>0$: does the circle transfer $\mathcal T(\omega_T)$ always pull back nontrivially to the universal cover of $LT$? If so, Theorem 1 and Corollary 2 hold without the hypothesis $b_2=0$.
4. An explicit $728$-manifold $N$ and map $N\to LT_{729}$ detecting $[\iota(A_s)\mathbf ss+\iota(A_t)\mathbf st]$ (Proposition 3), and the resulting explicit $d_0$.

---

## Relation to earlier work

The equivalence "rationally inflexible ⇔ strongly inflexible" for simply connected manifolds, and the domination of $T_{729}$ by $S^1\times N$, are due to the companion note on the free loop space and are used here, not claimed. New here: the domination by a **simply connected** flexible manifold (the spin of $N$, Theorem 1) and the resulting characterisation by simply connected sources (Corollary 2); the explicit Massey-product form $\nu=t^2\langle x^{26},x^{26},s\rangle$ and the explicit reduction of $\partial\nu$ to $\dot s,\dot t$ (Proposition 3); the fact that negative-degree derivations of $\mathcal N$ kill $[\nu]$ (Proposition 4); the first examples of case (iii) together with their flexibility (Theorem 5); the equivalence of non-negative weights with lattice-preserving endomorphisms (Theorem 7, a reformulation of the proof of the paper's Theorem 12.1); and the reduction of Question 12.7 to a rational discrepancy via the congruence choice $m\equiv1$ (Proposition 8, Lemma 9). The spin construction $\partial(D^2\times N_0)$ is classical (Artin spinning). The realisation of positive weights by self-maps is due to Manin and Amann, as cited in the paper. The Lupton–Smith description of adjoint maps by derivations is cited, not reproved. Neofytidis's question (*Fundamental groups of aspherical manifolds and maps of non-zero degree*, Section 5.3) was answered for some inflexible targets by the companion note; Theorem 1 answers it within simply connected manifolds. No literature search beyond the sources named was made, so priority for the items above is provisional.

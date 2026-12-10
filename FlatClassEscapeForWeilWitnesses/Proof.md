# Flat-class escape for Weil witnesses on CM isogeny classes: definitions, statements, proofs

Written proofs, not independently audited. Labels: PROVED / CONDITIONAL / OPEN / KILLED. Nothing here proves a new case of the Hodge conjecture. The Weil frontier (non-split sixfolds, eightfolds) remains open.

## 0. Setting and notation

Setting W of HodgeSandwichAndUniformWitnessReductions (§3): $K=\mathbb{Q}(\sqrt{-d})$, $s=\sqrt{-d}$, $n\ge 2$, a PEL datum $(\Lambda, E, \eta)$: $\Lambda\cong\mathbb{Z}^{4n}$, $E$ an integral symplectic form, $\eta:O_K\to\mathrm{End}(\Lambda)$ with $E(\eta(a)x,y)=E(x,\eta(\bar a)y)$, Weil hermitian form $H$ on $V=\Lambda_{\mathbb{Q}}$ of signature $(n,n)$, discriminant $\delta$. $S^0=\Gamma\backslash\mathfrak{D}$, universal family $A_t=V_{\mathbb{R}}/\Lambda$ with complex structure $J_t$; $\omega\in H^2(A,\mathbb{Z})$ the class of $E$ (fixed), $e_0=\mathrm{Pf}(E)$, $\Omega:=\omega^{2n}=(2n)!\,e_0$. Degrees are $\omega$-degrees: $\deg Z=Z\cdot\omega^{\dim Z}$; the family's $\mathcal{O}(1)$ restricts to $\ell\omega$ with $\ell$ fixed (generic NS is $\mathbb{Q}\omega$ for $n\ge2$), so this changes complexities by the fixed factor $\ell^{n}$.

$\mathbb{W}_t=\wedge^{2n}_K H^1$ (Weil classes). **Flat classes:** $\mathrm{Fl}^k\subset H^{2k}(A,\mathbb{Q})$ = classes that are Hodge at a Hodge-generic point = $\mathrm{SU}(H)$-invariants (Weil). $\mathrm{Fl}^1=\mathbb{Q}\omega$, $\mathrm{Fl}^n=\mathbb{Q}\omega^n\oplus\mathbb{W}$. A cycle is *flat-class* if its class lies in $\mathrm{Fl}$.

## 1. The isogeny class $T_E$ as rational definite subspaces

**Theorem 1. PROVED (classical in substance).** $t\in T_E$ iff there is a $\eta$-$K$-subspace $V_+\subset V$, $\dim_K V_+=n$, on which $H$ is definite (of the sign that makes $E(x,\eta(s)x)>0$), such that $J_t=\eta(s)/\sqrt d$ on $V_{+,\mathbb{R}}$ and $J_t=-\eta(s)/\sqrt d$ on $V_-:=V_+^{\perp_H}$. Thus $T_E=\Gamma\backslash\{$rational maximal definite $K$-subspaces$\}$. For such $t$: $V_+\perp_E V_-$; $L_\pm:=\Lambda\cap V_\pm$ span abelian subvarieties $B_\pm\subset A_t$ with $B_+\times B_-\to A_t$ an isogeny; $K$ acts on $B_+$ by its CM action and on $B_-$ by the conjugate; the central CM action is $i_t(a)=\eta(a)$ on $V_+$, $\eta(\bar a)$ on $V_-$.

*Proof.* ($\Rightarrow$) A $K$-isogeny $\phi:A_t\to E^{2n}$ transports the central CM action $i_0$ of $E^{2n}$ to $i_t\in\mathrm{End}^0(A_t)$, commuting with $\eta$, acting on $V_{\mathbb{R}}$ as $\sqrt d J_t$. Put $V_\pm=\{\eta(s)=\pm i_t(s)\}$; these are rational and $J_t=\pm\eta(s)/\sqrt d$ there. The idempotent $e=\tfrac12(1-\eta(s)i_t(s)/d)$ onto $V_+$ is Rosati-symmetric (both factors are Rosati-skew and commute), so $V_+\perp_E V_-$, hence $\perp_H$. Positivity of $E(x,J_tx)$ gives definiteness on $V_+$ of one sign and on $V_-$ of the other; dimensions are $n,n$ by the signature. ($\Leftarrow$) Given $V_+$, the stated $J$ is a complex structure with $E(x,Jx)>0$ (by the signs), commuting with $\eta$, with $\eta$-eigenspace dimensions $(n,n)$: a point of $\mathfrak{D}$. $V_{\pm,\mathbb{R}}$ are rational complex subspaces, giving $B_\pm$; on $B_+$, $K$ acts by scalars through the CM embedding, so $B_+\sim E^n$ $K$-compatibly; likewise $B_-$ with the conjugate action. $\square$

**Invariants.** $k(t):=[\Lambda:L_+\oplus L_-]=|\pi_+\Lambda/L_+|$ (the map $\Lambda/(L_+\oplus L_-)\to\pi_+\Lambda/L_+$ is bijective). Since $V_+\perp_E V_-$: $\det(E|_{L_+})\det(E|_{L_-})=e_0^2k^2$, i.e. $\deg B_+\cdot\deg B_-=(n!)^2e_0\,k(t)$. Let $f(t)$ be the conductor of the order $O_t=\{a: i_t(a)\in\mathrm{End}(A_t)\}=\mathbb{Z}+f(t)O_K$ (the centre of $\mathrm{End}(A_t)$).

**Proposition 2 (conductor growth law). PROVED.** $k(t)\le(2d\,f(t))^{2n}$. Hence in every decomposition $A_t\cong E_1\times\dots\times E_{2n}$ into elliptic curves (which exists: Shioda–Mitani for surfaces; Schoen 1992, Kani 2011 in general), the lcm of the conductors of $\mathrm{End}(E_j)$ is $\ge k(t)^{1/2n}/(2d)$.

*Proof.* $i_t(fs)=2f\eta(s)e-f\eta(s)$ and $f\eta(s)\Lambda\subseteq\Lambda$, so $i_t(fs)\in\mathrm{End}(\Lambda)$ iff $2f\eta(s)\pi_+\Lambda\subseteq L_+$. Then for $x\in\pi_+\Lambda$, $2fd\,x=-\eta(s)(2f\eta(s)x)\in L_+$, so $\pi_+\Lambda/L_+$, a quotient of $\mathbb{Z}^{2n}$, has exponent dividing $2fd$ and order $\le(2fd)^{2n}$. The centre of $\mathrm{End}(\prod E_j)$ is $\bigcap_j O_{f_j}=O_{\mathrm{lcm} f_j}$. $\square$

**Proposition 3 (finiteness of bounded height). PROVED.** For every $X$, $\{t\in T_E: k(t)\le X\}$ is finite. Consequently the following subsets of $T_E$ are finite, hence never Zariski dense: points with maximal-order centre ($f=1$), points with bounded conductor, points with $L_+$ in a fixed genus, points with $\deg B_+\le X$.

*Proof.* $b_+(x,y)=E(x,\eta(s)y)$ is an integral positive definite symmetric form on $L_+$ with $\det b_+=d^n\det(E|_{L_+})\le d^ne_0^2k^2$; finitely many isometry classes; on each, the $\eta$ with $b_+(\eta x,\eta y)=d\,b_+(x,y)$ form a finite set. Same for $L_-$. Finitely many overlattices of index $k$. So finitely many isomorphism classes of $(\Lambda,E,\eta,V_+)$; isomorphic ones differ by an element of $\mathrm{Aut}(\Lambda,E,\eta)\supseteq\Gamma$ (finite index). Finite conductor bounds $k$ by Prop. 2; a genus contains finitely many classes and $|\mathrm{disc}|$ bounds $k$ via the glue group; $\deg B_+\le X$ is handled by Theorem 5 below (the Hodge locus of $[B_+]$ is the single point $t$). $\square$

## 2. The natural witnesses from the product structure

**Proposition 4 (graph witnesses; finiteness of $D$ on $T_E$, explicit). PROVED.** Let $\psi:V_+\to V_-$ be an $\eta$-antilinear $K$-isomorphism ($i_t$-linear) and $P_\psi$ its graph. Then $Y_\psi=P_{\psi,\mathbb{R}}/(\Lambda\cap P_\psi)$ is an abelian $n$-fold in $A_t$, $\deg Y_\psi=n!\,\mathrm{Pf}(E|_{\Lambda\cap P_\psi})$, and its class has nonzero Weil component. Conversely an $i_t$-stable rational $P$ of $K$-dimension $n$ has nonzero Weil component iff $P\cap V_+=P\cap V_-=0$, i.e. $P$ is such a graph. There is $C=C(n,K)$ with $D(t)\le C\cdot d_{ab}(t)$, $d_{ab}(t):=\min_\psi\deg Y_\psi<\infty$.

*Proof.* The homology class of $Y_P$ is the decomposable vector $\wedge^{2n}(\Lambda\cap P)$; its component in the homology Weil line $\wedge^{2n}V^{\eta+}\oplus\wedge^{2n}V^{\eta-}$ (Poincaré duality maps it to the cohomology Weil line, extreme bidegree to extreme bidegree) is nonzero iff $P_{\mathbb{C}}\cap V^{\eta-}=0$. Splitting by $i_t$-eigenvalues, $P_{\mathbb{C}}\cap V^{\eta-}=(P\cap V_+)_{\mathbb{C}}^{i-}\oplus(P\cap V_-)_{\mathbb{C}}^{i+}$, which vanishes iff $P\cap V_\pm=0$. $\deg Y=\int_Y\omega^n=n!\,\mathrm{Pf}$ (Wirtinger). For the witness: pick $a\in O_K$ generating a power of a split prime, so that the $2n+1$ eigenvalues $\sigma(a)^p\bar\sigma(a)^{2n-p}$ of $\eta(a)^*$ on $H^{2n}$ are distinct; Lagrange interpolation gives $f=\frac1N\sum c_kx^k\in\mathbb{Q}[x]$ with $f(\eta(a)^*)=\pi_{\mathbb{W}}$. Since $\eta(a)^*\omega=N(a)\omega$, $\deg\eta(a)^{*}Z=N(a)^n\deg Z$. So $Z^\pm=\sum_{\pm c_k>0}|c_k|\,\eta(a)^{k*}Y_\psi$, $m=N$, is a witness for $\pi_{\mathbb{W}}[Y_\psi]\ne0$ of complexity $\le C\deg Y_\psi$. $\square$

This is the re-minimized product-structure witness. Its size is a Hermitian-lattice quantity (the least Pfaffian of $E$ on $\Lambda\cap P_\psi$). The next section shows that it, and every other construction from the product structure, escapes to infinity off a proper closed set.

## 3. The escape theorems

**Lemma 5.1 (mass bound). PROVED.** For an effective $k$-cycle $Z$ on $A_t$ with homology $2k$-vector $\xi_Z\in\wedge^{2k}V_{\mathbb{R}}$: $|\xi_Z|_{g_t}\le\deg Z/k!$, where $g_t=E(\cdot,J_t\cdot)$.
*Proof.* For invariant $\varphi$, $|\int_Z\varphi|\le\mathrm{comass}(\varphi)\,\mathrm{vol}(Z)$ and $\mathrm{vol}(Z)=\deg Z/k!$ (Wirtinger). Comass $\le$ Euclidean norm, so by duality $|\xi_Z|\le$ mass norm $\le\mathrm{vol}(Z)$ (Federer 1.8.1). $\square$

**Lemma 5.2 (Hodge norm of Hodge classes is topological). PROVED.** For each $j$ there is a rational quadratic form $Q_j^+$ on $H^{2j}(A,\mathbb{R})$, depending only on $\omega$, such that for every $t$ and every $v\in H^{2j}$ Hodge at $t$: $\|v\|^2_{L^2,t}=Q^+_j(v)$. Explicitly, with the Lefschetz decomposition $v=\sum_i\omega^iv_i$, $Q^+_j(v)=\sum_i\epsilon_i\frac{i!}{(2n-2j+i)!}\int\omega^{2n-2j+2i}v_i^2$ with signs from Weil's formula. Positive on Hodge classes by Hodge–Riemann.
*Proof.* Weil's formula $*L^i\alpha=(-1)^{k(k+1)/2}\frac{i!}{(N-k-i)!}L^{N-k-i}\mathbf{J}\alpha$ ($\alpha$ primitive of degree $k$, $N=2n$), with $\mathbf{J}=1$ on $(p,p)$ classes; cross terms between different Lefschetz pieces integrate to 0. $\square$

Combining (for invariant forms $|\xi_Z|=\mathrm{vol}(A)|v|$ and $\|v\|^2_{L^2}=\mathrm{vol}(A)|v|^2$, $\mathrm{vol}(A)=e_0$): **for every effective $k$-cycle, $Q^+([Z])\le(\deg Z)^2/((k!)^2e_0)$, uniformly over the whole family.**

**Theorem 5 (flat-class escape). PROVED** (uses Cattani–Deligne–Kaplan). For every $B$ there is a proper Zariski-closed $\Sigma(B)\subsetneq S^0$, a finite union of proper special subvarieties, such that for every $t\notin\Sigma(B)$ and every $k$, every effective cycle on $A_t$ of degree $\le B$, and every irreducible component of it, has flat class.

*Proof.* By CDK (J. AMS 8, 1995) applied to the polarized VHS $R^{2j}f_*\mathbb{Z}$, whose Hodge norm on Hodge classes is $Q^+_j$ (Lemma 5.2), the locus $\{(t,v): v \text{ integral},\ \text{Hodge at }t,\ Q^+_j(v)\le R\}$ is algebraic and finite over $S^0$, with finitely many components. Flatness of $v$ is constant on a component, since $\mathrm{Fl}$ is a sub-local system. A component whose class is not flat cannot dominate $S^0$: if it did, $v$ would be Hodge at a Hodge-generic point, so $v\in\mathrm{Fl}$. Let $\Sigma(B)$ be the union over $j\le 2n$ of the images of the non-flat components, with $R=B^2/e_0$; this is proper and closed. Hodge loci in a Shimura variety are finite unions of special subvarieties. Cycle classes are integral and Hodge, and every component of a degree-$\le B$ cycle has degree $\le B$. Apply the displayed bound. $\square$

**Lemma 6 (abelian subvarieties are never flat). PROVED ($n\ge2$).** If $Y\subset A_t$ is an abelian subvariety of dimension $n$, then $[Y]\notin\mathrm{Fl}^n$.
*Proof.* If $[Y]=a\omega^n+w$ then $\Gamma\cap\mathrm{SU}(H)$ fixes $[Y]$ ($\mathrm{SU}$ acts trivially on $\mathbb{W}$). By Borel density, $\mathrm{SU}(H)$ fixes the decomposable vector $\wedge^{2n}P$, so it stabilizes $P$. Over $\bar{\mathbb{Q}}$, $V=V^+\oplus V^-$ is the standard plus the dual representation of $\mathrm{SL}_{2n}$. These are non-isomorphic and irreducible for $2n\ge4$, so the only invariant $2n$-dimensional subspaces are $V^\pm$, and these are not rational. $\square$

**Lemma 7 (mixed degrees). PROVED.** For ample $D_1,\dots,D_n$ on $(A_t,\omega)$, $n\ge2$:
$$\deg(D_1\cdots D_n)\ \ge\ c_n\prod_i(\deg D_i)^{1/(2n-1)},\qquad c_n=\tfrac12((2n)!)^{(n-1)/(2n-1)}.$$
*Proof.* Khovanskii–Teissier gives $(D_1\cdots D_n\omega^n)^n\ge\prod_i D_i^n\omega^n$. With $\lambda$ the eigenvalues of $D$ relative to $\omega$: $D^n\omega^n/\Omega=e_n(\lambda)/\binom{2n}{n}$, $\deg D/\Omega=e_1/2n$, $D^{2n}/\Omega=e_{2n}\ge1/e_0$ (as $D^{2n}=(2n)!h^0(D)$). Now $e_n\ge\lambda_{\max}e_{n-1}(\text{rest})\ge\binom{2n-1}{n-1}\lambda_{\max}^{n/(2n-1)}e_{2n}^{(n-1)/(2n-1)}$ by Maclaurin. Collecting constants gives the bound. $\square$

**Theorem 8 (divisor-ring escape). PROVED ($n\ge2$).** For every $B$ there is a proper closed $\Sigma^{\rm div}(B)$, a finite union of proper special subvarieties, such that for every $t\notin\Sigma^{\rm div}(B)$, every witness for a nonzero Weil class whose $Z^\pm$ are sums of complete intersections of ample divisors has complexity $>B$.
*Proof.* Put $B'=(B/c_n)^{2n-1}$ and $\Sigma^{\rm div}(B)=\Sigma(B')$ restricted to $j=1$. If $t\notin\Sigma^{\rm div}(B)$, every ample divisor of degree $\le B'$ is flat, i.e. lies in $\mathbb{Q}\omega$. A monomial built only from multiples of $\omega$ has class in $\mathbb{Q}\omega^n$, and $\mathbb{W}\cap\mathbb{Q}\omega^n=0$. So some monomial in $Z^+$ or $Z^-$ has a non-flat factor, of degree $>B'$, and by Lemma 7 that monomial has degree $>c_nB'^{1/(2n-1)}=B$. $\square$

**Corollary 9 (the Hermitian-lattice reduction route is KILLED). PROVED.** On every Zariski-dense $T\subseteq T_E$ the following are unbounded:
- the minimal complexity of witnesses having an irreducible component with non-flat class, in particular the graph witnesses $d_{ab}$ (Thm 5 and Lemma 6);
- the minimal complexity of divisor-ring witnesses (Thm 8);
- the height $k(t)$ and the conductor $f(t)$ (Props 2, 3).

Re-minimizing at each point (reduced coordinates, a single genus, maximal-order points, a single $p$-Hecke orbit with reduced representatives) does not help. $D$ is $\Gamma$-invariant, the restricted point sets are finite, and Theorems 5 and 8 hold in every coordinate system.

**Corollary 10 (what a proof of (U) must use). PROVED.** (U) for $(n,K,\delta)$ holds iff there are $B$ and a Zariski-dense $T\subseteq T_E$ such that each $t\in T$ carries an irreducible flat-class $n$-cycle $Y_t$ of degree $\le B$ with nonzero $\mathbb{W}$-component that is not an ample complete intersection. Moreover, if (U) holds with bound $B$, then at every $t\in T_E\setminus(\Sigma(B)\cup\Sigma^{\rm div}(B))$ every witness of complexity $\le B$ has only flat-class components, and none of them is an abelian subvariety or an ample complete intersection.
*Proof.* ($\Leftarrow$) Apply the projector of Prop. 4 to $Y_t$, then Theorem C. ($\Rightarrow$) Theorem 5 applies at $t\notin\Sigma(B)$, and $T_E\setminus\Sigma(B)$ is Zariski dense. Some component of the witness has nonzero $\mathbb{W}$-part, and Theorem 8 excludes ample complete intersections. $\square$

## 4. Sanity checks

- **$n=2$, and $(n=3,\delta=-1)$.** $D\le B_2$ by Markman with Theorem C (C2). Nothing above asserts that $D$ is unbounded. Corollary 10 then predicts, and given Markman PROVES, that at $t\in T_E\setminus\Sigma(B_2)$ the bounded witnesses consist of flat-class cycles that are not divisor products. This is consistent with Markman's cycles, which come from a family over the whole base and so have flat classes.
- **$n=1$.** Here $\mathrm{Fl}^1=\mathbb{Q}\omega\oplus\mathbb{W}$, so Theorem 8 and Lemma 6 do not apply. $D$ is indeed bounded there by flat divisors. In the non-split case elliptic curves grow like $\sqrt{N}$ while $D$ stays bounded, which shows the escape concerns the instrument, not $D$.

## 5. Open
1. (U) itself for $n=3$, $\delta\ne-1$ and for $n=4$: OPEN. The question is equivalent to producing bounded-degree flat-class cycles on a Zariski-dense set (Cor. 10), i.e. a dominating relative cycle family.
2. Effective $\Sigma(B)$: explicit degree and height of the CDK loci in terms of $B$. This would turn Theorems 5 and 8 into explicit growth rates in a special-height function.
3. Witnesses from nef but non-ample complete intersections whose class is flat. These are excluded only when some component is non-flat.

## Credits
Weil (1977); Shioda–Mitani (1974); C. Schoen, Crelle 1992 (products of CM elliptic curves); E. Kani, Products of CM elliptic curves, Collect. Math. 62 (2011); Cattani–Deligne–Kaplan, J. AMS 8 (1995); Federer, Geometric Measure Theory 1.8; Khovanskii, Teissier (Lazarsfeld, Positivity I, §1.6); Borel density; Landherr; Markman arXiv 2502.03415, 2509.23403. Project packages: HodgeSandwichAndUniformWitnessReductions (Theorems B, C), WeilFrontierObstacleErasure (Thms 4–5, Cor. 5.2).

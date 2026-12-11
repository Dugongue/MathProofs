# Proofs: arithmetical forms of six analytic conjectures

Throughout, "Theorem 1" refers to the cell theorem of the companion package CollapseDichotomyForAnalyticConjectures. Its relevant parts: $\exists$ over an effectively compact space with a $\Pi^0_1$ matrix is $\Pi^0_1$, and $\forall$ with a $\Sigma^0_1$ matrix is $\Sigma^0_1$. $\exists$ over an effectively $\sigma$-compact space with an $F_\sigma$ ($\Sigma^0_2$) matrix is $\Sigma^0_2$.

## 1. The Erdős conjecture on arithmetic progressions

For $k\ge3$ let $r_k(N)$ be the largest size of a subset of $\{1,\dots,N\}$ with no $k$-term arithmetic progression. By translation invariance, the same holds for any $N$ consecutive integers. Put $\delta_k(N)=r_k(N)/N$.

**Theorem 1.1.** For each $k\ge3$ the following are equivalent:
(i) every $A\subseteq\mathbb Z_{\ge1}$ without $k$-term progressions has $\sum_{a\in A}1/a<\infty$;
(ii) $\sum_{j\ge0}\delta_k(2^j)<\infty$.
Consequently Erdős's conjecture for $k$-term progressions, i.e. (i), is ZFC-provably equivalent to the $\Sigma^0_2$ sentence $\exists M\,\forall J\,\sum_{j\le J}r_k(2^j)2^{-j}\le M$. The full conjecture ("$\sum_{a\in A}1/a=\infty$ implies arbitrarily long progressions") is $\Pi^0_3$.

*Proof.* (ii)⇒(i). $A\cap[2^j,2^{j+1})$ has no $k$-term progression in an interval of $2^j$ integers, so its size is at most $r_k(2^j)$. Hence $\sum_{a\in A}1/a\le\sum_j r_k(2^j)/2^j$.

(i)⇒(ii), by contraposition. *Monotonicity.* $r_k$ is subadditive, $r_k(M+N)\le r_k(M)+r_k(N)$, by splitting an interval. Hence $r_k(2^j)\le2^{j-i}r_k(2^i)$ for $j\ge i$, i.e. $\delta_k(2^j)\le\delta_k(2^i)$.

*Construction.* Fix $s$ with $2^s\ge2k$ and put $\eta=2^{-s}$. For $m\ge m_0$ (with $2m\ge s$) let $X_m=4^m$ and $B_m=[X_m,(1+\eta)X_m)\cap\mathbb Z$, a block of $\eta X_m=2^{2m-s}$ integers. Let $E_m\subseteq[0,\eta X_m)$ be a $k$-progression-free set of size $r_k(2^{2m-s})$. Put $A=\bigcup_{m\ge m_0}(X_m+E_m)$.

*$A$ has no $k$-term progression.* Let $t_0<\dots<t_{k-1}$ in $A$ have common difference $d>0$. Suppose $t_{k-2}\in B_m$ and $t_{k-1}\in B_{m'}$ with $m<m'$. Then $d\ge X_{m'}-(1+\eta)X_m\ge(4-1-\eta)X_m>2X_m$. Since $k\ge3$, $t_{k-2}=t_0+(k-2)d\ge d>2X_m>(1+\eta)X_m>t_{k-2}$, a contradiction. So $t_{k-2},t_{k-1}\in B_{m'}$ and $d<\eta X_{m'}$. Then $t_0=t_{k-1}-(k-1)d>X_{m'}\big(1-(k-1)\eta\big)\ge X_{m'}\big(1-\tfrac{k-1}{2k}\big)>X_{m'}/2$. Every element of $A$ below $X_{m'}$ is $<(1+\eta)X_{m'-1}=(1+\eta)X_{m'}/4<X_{m'}/2$. So all $t_i$ lie in $[X_{m'},(1+\eta)X_{m'})$, i.e. in $X_{m'}+E_{m'}$. This contradicts the choice of $E_{m'}$.

*Divergence.* $\sum_{a\in A}1/a\ge\sum_m|E_m|/((1+\eta)X_m)=\frac{\eta}{1+\eta}\sum_m\delta_k(2^{2m-s})$. Every $j\ge 2m_0-s$ equals $2m-s$ or $2m-s+1$ for some $m\ge m_0$, and by monotonicity $\delta_k(2^j)\le\delta_k(2^{2m-s})$. So $\sum_j\delta_k(2^j)\le C+2\sum_m\delta_k(2^{2m-s})$. If (ii) fails, $\sum_{a\in A}1/a=\infty$ and (i) fails.

*Level.* $r_k$ is computable by finite search, so (ii) is $\Sigma^0_2$ and the conjunction over $k$ is $\Pi^0_3$. The argument uses only finite combinatorics and the construction of one set, so it goes through in weak systems (RCA$_0$ suffices). $\square$

*Remark.* For $k=3$ (ii) holds by the bound $r_3(N)\ll N/(\log N)^{1+c}$ of Bloom–Sisask (2020), improved by Kelley–Meka (2023). So the $k=3$ case is a theorem. For $k\ge4$ (ii) is open. The face-value form "for all $A\subseteq\mathbb N$" is $\Pi^1_1$: the counterexample class ($k$-free and divergent) is $\Pi^0_1\cap\Pi^0_2$, a $G_\delta$, the complete cell of Theorem 1. The collapse is by *gluing*, not by compactness.

## 2. Littlewood's conjecture

**Theorem 2.1.** Littlewood's conjecture, $\liminf_{n\to\infty}n\|n\alpha\|\|n\beta\|=0$ for all $\alpha,\beta\in\mathbb R$, is equivalent to
$$\forall\varepsilon\in\mathbb Q_{>0}\ \forall N\ \exists N'\ \forall(\alpha,\beta)\in[0,1]^2\ \exists n\in[N,N']:\ n\|n\alpha\|\|n\beta\|<\varepsilon,$$
and hence to a $\Pi^0_2$ sentence.

*Proof.* By periodicity of $\|\cdot\|$ it suffices to take $(\alpha,\beta)\in[0,1]^2$. Littlewood holds iff for all $\varepsilon,N$ the open sets $U_n=\{(\alpha,\beta):n\|n\alpha\|\|n\beta\|<\varepsilon\}$, $n\ge N$, cover $[0,1]^2$. By compactness this happens iff finitely many, $N\le n\le N'$, do. For fixed $(\varepsilon,N,N')$ the function $g=\min_{N\le n\le N'}n\|n\alpha\|\|n\beta\|$ is continuous and computable on the compact square. "$\max g<\varepsilon$" is $\Sigma^0_1$ (Theorem 1, $\forall$ over a compact space with an open matrix). So the statement is $\forall\varepsilon,N\ \exists N'\ \Sigma^0_1$, which is $\Pi^0_2$. $\square$

*Remark.* If Littlewood holds, the function $(\varepsilon,N)\mapsto$ least $N'$ is total and computable. A uniform finite bound is equivalent to the conjecture.

## 3. Kaplansky's conjectures

Let $K$ be $\mathbb Q$ or $\mathbb F_p$, or let "$K$" range over all fields. The *zero-divisor conjecture* says that $K[G]$ has no zero divisors for torsion-free $G$. The *unit conjecture* says that all units are trivial ($\lambda g$). The *idempotent conjecture* says that the only idempotents are $0,1$. *Direct finiteness* says that $ab=1\Rightarrow ba=1$ for all $G$.

**Theorem 3.1.** Each of these statements, for a fixed computable field $K$ or for all fields, is ZFC-provably equivalent to a $\Pi^0_2$ sentence.

*Proof.* We give the zero-divisor case; the others differ only in the clopen condition (C) below. A counterexample $a,b\in K[G]$ lives in $K[H]$ for the finitely generated torsion-free subgroup $H$ generated by the supports. Write $H=F_n/N$. The normal subgroups $N\trianglelefteq F_n$ form a $\Pi^0_1$ class $\mathcal N_n\subseteq2^{F_n}$, a compact space. The conditions $1\in N$, $N$ closed under products, inverses and conjugation by generators are each universal statements about finitely many coordinates. Torsion-freeness of $F_n/N$, $\forall w\forall k\ge1\,(w^k\in N\to w\in N)$, is again $\Pi^0_1$. Fix data $\mathbf d$: words $u_1,\dots,u_r,v_1,\dots,v_t\in F_n$ and coefficients $\alpha_i,\beta_j\in K$. Whether $a=\sum\alpha_iu_i$ and $b=\sum\beta_jv_j$ are non-zero with $ab=0$ in $K[F_n/N]$ depends only on which of the finitely many words $u_iu_{i'}^{-1}$, $v_jv_{j'}^{-1}$, $u_iv_j(u_{i'}v_{j'})^{-1}$ lie in $N$. Each such fact is a single coordinate of $N\in2^{F_n}$, so condition (C) is clopen. The set of $N\in\mathcal N_n$ that are torsion-free and satisfy (C) for $\mathbf d$ is therefore a $\Pi^0_1$ class in a compact space. Its non-emptiness is $\Pi^0_1$ (Theorem 1). The conjecture fails iff some $(n,\mathbf d)$ gives a non-empty class: $\Sigma^0_2$.

For "all fields": the coincidence pattern $\pi$ (which of the above words lie in $N$) is again clopen. Given $\pi$, the existence of coefficients in *some* field of characteristic $p$ (resp. $0$) with $a,b\neq0$, $ab=0$ is an existential sentence with inequations. If it holds in some field it holds in $\overline{\mathbb F}_p$ (resp. $\overline{\mathbb Q}$), by embedding into an algebraically closed field and model completeness of ACF$_p$. It is decidable. So the conjecture over all fields fails iff $\exists p\ \exists n\ \exists\pi$ realisable over $\overline{\mathbb F}_p$ with the $\Pi^0_1$ class for $\pi$ non-empty: again $\Sigma^0_2$. $\square$

*Remark.* Gardam (2021) refuted the unit conjecture over $\mathbb F_2$ with the Promislow group, which is consistent with the $\Sigma^0_2$ form: a specific $(n,\mathbf d)$ with a non-empty class, here even containing a computable point. The face-value form quantifies over all groups, i.e. over arbitrary sets.

## 4. Hilbert's sixteenth problem (finiteness of $H(n)$)

Let $H(n)\in\mathbb N\cup\{\infty\}$ be the supremum, over real planar polynomial vector fields $X$ of degree $\le n$, of the number of limit cycles of $X$. A limit cycle is a periodic orbit having a neighbourhood that contains no other periodic orbit.

**Lemma 4.1.** Let $X$ be a real-analytic planar vector field, $\gamma$ a periodic orbit through $p$ of minimal period $T$, $\Sigma$ the segment through $p$ orthogonal to $X(p)$, and $P$ the Poincaré first-return map of $\Sigma$, analytic near $p$. Then $\gamma$ is a limit cycle iff $P\not\equiv\mathrm{id}$ near $p$, iff $P^{(i)}(p)\neq\mathrm{id}^{(i)}(p)$ for some $i\ge1$.

*Proof.* A periodic orbit close to $\gamma$ is a Jordan curve in a thin annulus around $\gamma$. By planarity it meets $\Sigma$ exactly once: successive intersections of an orbit with a transversal are monotone, so a closed orbit meets it at most once. The intersection point is therefore a fixed point of $P$. Conversely, fixed points of $P$ near $p$ give periodic orbits near $\gamma$. If $P\not\equiv\mathrm{id}$, the analytic function $P-\mathrm{id}$ has an isolated zero at $p$, so $\gamma$ is isolated. If $P\equiv\mathrm{id}$ near $p$, $\gamma$ lies in a period annulus. The last equivalence is the identity theorem. $\square$

**Theorem 4.2.** "$H(n)\ge m$" is $\Sigma^0_2$ uniformly in $(n,m)$. Hence "$H(n)<\infty$" is $\Sigma^0_3$ and the finiteness part of Hilbert's sixteenth problem, $\forall n\,H(n)<\infty$, is $\Pi^0_4$. Any explicit bound $H(n)\le B(n)$ with $B$ computable is $\Pi^0_2$.

*Proof.* Identify fields of degree $\le n$ with coefficient vectors $X\in\mathbb R^{k(n)}$. "$X$ has at least $m$ limit cycles" holds iff there are $(p_l,T_l)_{l\le m}\in(\mathbb R^2\times\mathbb R_{>0})^m$ with:
(a) the solution from $p_l$ exists on $[0,T_l]$ and $\varphi_{T_l}(p_l)=p_l$;
(b) $X(p_l)\neq0$;
(c) $p_l\notin\varphi_{[0,T_k]}(p_k)$ for $l\neq k$;
(d) for each $l$ some derivative of the return map at $p_l$ differs from that of the identity.
Necessity: take the minimal periods and use Lemma 4.1. Sufficiency: (a), (b) give periodic orbits, (c) makes them distinct, and (d) makes them limit cycles by Lemma 4.1. If $T_l$ is a multiple of the minimal period, the corresponding return map is an iterate $P^q$; $P^q\equiv\mathrm{id}$ forces $P\equiv\mathrm{id}$ for an orientation-preserving map of an interval with a fixed point.

Complexity, with $(X,\bar p,\bar T)$ ranging over the $\sigma$-compact space $\mathbb R^{k(n)+3m}$: the set $W$ where the flows exist up to the $T_l$ is effectively open (validated integration certifies existence over a rational box). On $W$ the flow, its derivatives in the initial point (variational equations) and the derivatives of $P$ are computable: $P$ is obtained by the implicit function theorem from the computable return time, with non-degeneracy $|X(p)|^2\neq0$. So (a) is (effectively open) $\cap$ (relatively closed), while (b), (c), (d) are effectively open. The matrix is a Boolean combination of open and closed sets, an effective $F_\sigma$. By Theorem 1, $\exists$ over a $\sigma$-compact space with an $F_\sigma$ matrix is $\Sigma^0_2$. So "$H(n)\ge m$" is $\Sigma^0_2$; then $H(n)<\infty$ is $\exists m\,\neg(\Sigma^0_2)=\Sigma^0_3$, and $\forall n$ gives $\Pi^0_4$. $\square$

*Remark.* Analyticity is what makes the isolation condition $\Sigma^0_1$. For $C^\infty$ fields the analogous condition is not open in general, and the collapse argument breaks.

## 5. Periodic Navier–Stokes regularity

Let $\mathbb T^3=\mathbb R^3/\mathbb Z^3$. Let $\mathcal D$ be the countable set of mean-zero divergence-free trigonometric polynomials with Gaussian-rational coefficients; it is dense in $H^1_{\sigma,0}$. For $v\in H^1_{\sigma,0}$ let $u_v$ be the strong $H^1$ solution on its maximal interval $[0,T^\ast(v))$.

**Theorem 5.1.** Global regularity for periodic Navier–Stokes (Tao, arXiv 0710.1604, Conjecture 1.1) is equivalent to
$$\forall A\in\mathbb N\ \exists B\in\mathbb N\ \forall q\in\mathcal D\ \big(\|q\|_{H^1}<A\ \to\ \forall t\in\mathbb Q\cap[0,1]\ (t<T^\ast(q)\to\|u_q(t)\|_{H^1}\le B)\big).$$
Modulo the effective local theory (E) below, this is a $\Pi^0_3$ sentence.

*Proof.* By Tao's Theorem 1.4 (opened), Conjecture 1.1 is equivalent to Conjecture 1.3: there is a non-decreasing $G$ with $\|u(T)\|_{H^1}\le G(\|u_0\|_{H^1})$ for all smooth solutions on $[0,T]$, $0<T\le1$.

1.3 ⇒ displayed: take $B\ge G(A)$. Data $q\in\mathcal D$ are smooth, and strong solutions with smooth data are smooth on their interval.

Displayed ⇒ 1.3. Fix $A,B$ as given. Let $C_{A,B}=\{v\in H^1_{\sigma,0}:\forall t\in[0,1]\ (t<T^\ast(v)\to\|u_v(t)\|_{H^1}\le B)\}$. *$C_{A,B}$ is closed in $H^1$.* Let $v_k\to v$ with $v_k\in C_{A,B}$, and suppose $t_0<\min(1,T^\ast(v))$ with $\|u_v(t_0)\|>B$. By $H^1$ local well-posedness with continuous dependence, $u_{v_k}$ exists on $[0,t_0]$ for large $k$ and $u_{v_k}\to u_v$ in $C([0,t_0];H^1)$. So $\|u_{v_k}(t_0)\|>B$ for large $k$, a contradiction. By continuity of $t\mapsto u_q(t)$ in $H^1$, the hypothesis gives $q\in C_{A,B}$ for all $q\in\mathcal D$ with $\|q\|<A$. Hence, by density (Theorem 2 of the companion package), the whole open ball $\{\|v\|<A\}$ lies in $C_{A,B}$. Set $G(x)=B(\lceil x\rceil+1)$, made non-decreasing by taking running maxima. Every smooth solution on $[0,T]$, $T\le1$, with $\|u_0\|=x$ coincides with the strong solution (uniqueness) and satisfies $\|u(T)\|\le G(x)$.

*Complexity.* (E): the set $\{(q,t):t<T^\ast(q)\}$ is c.e., and $(q,t)\mapsto u_q(t)\in H^1$ is computable on it. Granting (E), the negation of the inner condition, "$\exists t\in\mathbb Q\cap[0,1]$ with $t<T^\ast(q)$ and $\|u_q(t)\|>B$", is $\Sigma^0_1$, so the sentence is $\forall\exists\forall\,\Pi^0_1=\Pi^0_3$.

(E) is standard effective local theory, which we only sketch. The energy inequality $\frac{d}{dt}\|\nabla u\|^2\le C\|\nabla u\|^6$ (explicit $C$) gives an explicit existence time $\tau(R)=cR^{-4}$ and the bound $2R$ on $[0,\tau(R)]$ for data of norm $\le R$. For trigonometric-polynomial data, the analogous $H^2$ bounds give explicit convergence rates of Galerkin approximations in $C([0,\tau];H^1)$. Restarting from computed approximations with certified norm bounds semi-decides $t<T^\ast(q)$. A posteriori versions of this certification are in Chernyshenko–Constantin–Robinson–Titi (J. Math. Phys. 2007; not opened). $\square$

*Remark.* For $\mathbb R^3$ (the Clay formulation) no analogue of Tao's Theorem 1.4 is known. The paper's closing remark (opened) points to the failure of compactness from translation invariance. The face-value form there is "$\forall u_0$ in a non-$\sigma$-compact Polish space, $\forall T$: $T^\ast(u_0)>T$", a universal quantifier with an open matrix: the complete $\Pi^1_1$ cell of Theorem 1.

## 6. Local connectivity of the Mandelbrot set; density of hyperbolicity

Let $\Phi:\mathbb C\setminus M\to\mathbb C\setminus\overline{\mathbb D}$ be the Douady–Hubbard conformal isomorphism, $\Phi(c)=\lim_n(f_c^n(c))^{2^{-n}}$ with $f_c(z)=z^2+c$, and $\psi=\Phi^{-1}$.

**Lemma 6.1.** $\psi$ is computable on $\{|z|>1\}$, uniformly on compact subsets.

*Proof.* $\mathbb C\setminus M$ is c.e. open (escape: $|f_c^n(c)|>2$), and $\Phi$ is computable on it, with explicit error once $|f_c^n(c)|$ is large. $M\subseteq\overline{D(0,2)}$ and $\psi(z)-z$ is bounded and holomorphic on $|z|>1$ (with $\psi(z)=z+O(1)$). So Cauchy estimates bound $|\psi'|$ on $\{|w-z|\le\rho\}$ whenever this disc lies in $|w|>1$. To compute $\psi(z)$ to precision $\epsilon$, search for a rational $c$ certified in $\mathbb C\setminus M$ with $|\Phi(c)-z|$ small enough that the Lipschitz bound gives $|c-\psi(z)|=|\psi(\Phi(c))-\psi(z)|<\epsilon$. The search succeeds because $\psi(z)\in\mathbb C\setminus M$, which is open, and $\Phi$ is continuous. $\square$

**Theorem 6.2.** (a) MLC ("$M$ is locally connected") is equivalent to the $\Pi^0_3$ sentence
$$\forall\varepsilon\ \exists\delta\ \forall z,w\in\mathbb Q(i),\ 1<|z|,|w|<2:\ |z-w|<\delta\to|\psi(z)-\psi(w)|\le\varepsilon.$$
(b) Density of hyperbolic parameters in $M$ is $\Pi^0_2$.

*Proof.* (a) $M$ is a full continuum. By the Carathéodory–Torhorst theorem (classical), $M$ is locally connected iff $\psi$ extends continuously to $\{|z|\ge1\}$. On a bounded set this is uniform continuity of $\psi$ on $\{1<|z|<2\}$; by continuity of $\psi$ it suffices to test rational points. "$|\psi(z)-\psi(w)|\le\varepsilon$" is $\Pi^0_1$ by Lemma 6.1.

(b) Hyperbolic parameters (those for which $f_c$ has an attracting cycle) are dense in $M$ iff for every rational closed disc $\overline D(c_0,r)$ meeting $M$ there is a hyperbolic parameter in $D(c_0,2r)$. "$\overline D\cap M\neq\emptyset$" is $\Pi^0_1$: compactness plus the c.e. openness of the complement. "There is a hyperbolic parameter in an open disc" is $\Sigma^0_1$: hyperbolicity is open, and it is certified at a rational $c$ by a period $q$ and a rational box $Q$ with $f_c^q(Q)\subseteq\mathrm{int}\,Q$ and $\sup_Q|(f_c^q)'|<1$. Conversely, an attracting cycle admits such a box. So we get $\forall(\Pi^0_1\to\Sigma^0_1)=\Pi^0_2$. $\square$

*Remark.* MLC implies density of hyperbolicity (Douady–Hubbard). Both are face-value statements about a compact continuum and both collapse; the implication between them is between a $\Pi^0_3$ and a $\Pi^0_2$ sentence.

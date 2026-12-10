# Strong Sobolev Density into Arbitrary Singular Semialgebraic Targets and Unconditional Undecidability of Exact $*$-Polynomial Equations in Purely Infinite and AF/UHF $C^*$-Algebras

## Abstract

We investigate two prominent families of open questions from the published literature at the intersection of geometric analysis, singularity theory, operator algebras, and mathematical logic:

1. **Strong $W^{1,p}$ Semialgebraic Density into Singular Targets** (extending Bethuel 1991, Hang–Lin 2003, Hajłasz–Schikorra 2009/2014, and Bousquet–Ponce–Van Schaftingen 2015 beyond smooth manifolds and Lipschitz neighborhood retracts to arbitrary compact singular semialgebraic sets and real algebraic varieties):
   - We prove a **Whitney-(a) Semialgebraic Lipschitz Superposition Continuity Lemma** (Theorem 1.1) and a **Universal Inner-Metric Sobolev Equivalence and Reduction Theorem** (Theorem 1.2): for every compact connected semialgebraic set $V \subset \mathbb{R}^m$, every $d \ge 1$, and every $1 \le p < \infty$, strong $W^{1,p}(B^d, V)$-norm density of continuous (resp. Lipschitz) semialgebraic maps reduces unconditionally to its Birbrair–Mostowski Lipschitz normally embedded (LNE) model $\widetilde{V}$.
   - For $d = 1$, we prove **unconditional strong $W^{1,p}(B^1, V)$ density of Lipschitz semialgebraic maps** for all $1 \le p < \infty$ and every compact connected semialgebraic set $V$ of arbitrary dimension and arbitrary singularities (Theorem 1.3).
   - For $d \ge 2$, we prove that the **2D Hölder horn** $V_\beta = \{x^2 + y^2 = z^{2\beta},\; 0 \le z \le 1\}$ ($\beta > 1$) is compact, contractible ($\pi_1 = 0$), semialgebraic, and LNE, yet is **neither** a Lipschitz neighborhood retract **nor** Lipschitz $1$-connected in the sense of Hajłasz–Schikorra (2014) (Proposition 1.4).
   - Overcoming this obstruction, we establish a **Uniformly Lipschitz Stratified Collapse Criterion** (Theorem 1.5) proving strong $W^{1,p}(B^d, V)$ density of Lipschitz semialgebraic maps (when $\pi_1(V) = \dots = \pi_{\lfloor p \rfloor}(V) = 0$) and unconditional strong density of $\mathcal{R}_0^{\mathrm{sa}}(B^d, V)$ (for all $V$) for all nested multi-exponent $\beta$-horns with non-isolated singular strata of every dimension $0, 1, \dots, k-2$, stratum-compatible gluings, and products with compact smooth manifolds.

2. **Exact $*$-Polynomial Equations vs. Continuous-Logic Universal Theories of $C^*$-Algebras** (contrasting with Goldbring–Hart 2020/2021, Fox–Goldbring–Hart 2023, and Farah–Hart–Sherman 2013/2014):
   - For **every unital purely infinite simple $C^*$-algebra $A$**—including all Cuntz algebras $\mathcal{O}_n$ ($2 \le n \le \infty$) and all unital Kirchberg algebras—we prove that the exact $*$-polynomial satisfiability problem $\mathrm{Eq}^*(A)$ is **unconditionally $\Pi^0_1$-hard** (hence undecidable and not even recursively enumerable), via a direct reduction from Kharlampovich's (1981) finitely presented solvable group with unsolvable word problem using Kirchberg's Embedding Theorem and Cuntz's exact inequality definability $z \ne 0 \iff \exists a, b \in A,\, a z b = 1$ (Theorem 2.1).
   - For **every unital $C^*$-algebra $A$ containing any simple infinite-dimensional unital AF algebra unitally**—including all infinite-dimensional UHF algebras $M_{\mathbf{n}}$ (such as the CAR algebra $M_{2^\infty}$ and the universal UHF algebra $\mathcal{Q}$), all simple infinite-dimensional unital AF algebras, all Bunce–Deddens algebras, the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$, all $\mathrm{II}_1$, $\mathrm{II}_\infty$, and $\mathrm{III}$ factors, $\mathcal{B}(H)$, and the Calkin algebra $\mathcal{Q}(H)$—we prove via a **3-Term Trace-Cover Construction** and Slobodskoi's (1981) recursive inseparability theorem that $\mathrm{Eq}^*(A)$ is **unconditionally undecidable**, without invoking $\mathrm{MIP}^* = \mathrm{RE}$ or the Kirchberg Embedding Problem (Theorem 2.2).
   - We provide an adversarial Kill Log documenting killed approaches and the exact remaining open bridges.

---

# Part I: Strong $W^{1,p}$ Semialgebraic Density into Arbitrary Compact Singular Semialgebraic Targets

## 1.1 Verified Published Literature and Exact Open Problem

For a bounded Lipschitz domain $\Omega \subset \mathbb{R}^d$ (in particular the open unit ball $B^d \subset \mathbb{R}^d$), a compact subset $V \subset \mathbb{R}^m$, and $1 \le p < \infty$, define the target-constrained Sobolev space
$$W^{1,p}(B^d, V) := \{u \in W^{1,p}(B^d, \mathbb{R}^m) : u(x) \in V \text{ for a.e. } x \in B^d\},$$
equipped with the ambient $W^{1,p}(B^d, \mathbb{R}^m)$ norm $\|u\|_{W^{1,p}} = \|u\|_{L^p} + \|\nabla u\|_{L^p}$.

The foundational published results governing strong density in $W^{1,p}(B^d, V)$ are:
1. **Bethuel (1991)**, *"The approximation problem for Sobolev maps between two manifolds"*, *Acta Mathematica* **167** (1991), 153–206: For a compact smooth Riemannian manifold $N$ and $1 \le p < d$, $C^\infty(\overline{B}^d, N)$ is strongly dense in $W^{1,p}(B^d, N)$ if and only if $\pi_{\lfloor p \rfloor}(N) = 0$ (in particular, for $p = 1$ and $d \ge 2$, if and only if $\pi_1(N) = 0$). Without topological assumptions, the class $\mathcal{R}_0^\infty(B^d, N)$ of maps smooth outside a finite union of $(d - \lfloor p \rfloor - 1)$-dimensional polyhedra is strongly dense.
2. **Hang and Lin (2001, 2003)**, *"Topology of Sobolev mappings"*, *Math. Res. Lett.* **8** (2001), 321–330, and *"Topology of Sobolev mappings, II"*, *Acta Mathematica* **191** (2003), 55–107: Complete topological characterization of strong density for $W^{1,p}(M, N)$ between general compact smooth manifolds $M, N$.
3. **Bousquet, Ponce, and Van Schaftingen (2015)**, *"Strong density for higher order Sobolev spaces into compact manifolds"*, *J. Eur. Math. Soc. (JEMS)* **17** (2015), 763–817 (arXiv:1203.3721): Extension of Bethuel's strong density and optimal-dimension singular-set approximation theorems to higher-order spaces $W^{k,p}(Q^m, N)$ into compact smooth manifolds $N$.
4. **Hajłasz and Schikorra (2009, 2014)**, *"Density of Lipschitz mappings in the class of Sobolev mappings between metric spaces"*, *Math. Ann.* **343** (2009), 801–823, and *"Lipschitz homotopy and density of Lipschitz mappings in Sobolev spaces"*, *Ann. Acad. Sci. Fenn. Math.* **39** (2014), 593–604 (arXiv:1306.6502):
   - For a compact finite **Lipschitz polyhedron** $Y$ (which is a Lipschitz neighborhood retract), Lipschitz maps are strongly dense in $W^{1,p}(B^d, Y)$ if and only if $\pi_1(Y) = \dots = \pi_{\lfloor p \rfloor}(Y) = 0$.
   - For general singular metric targets $Y$, vanishing of topological and even Lipschitz homotopy groups is **insufficient**: Hajłasz–Schikorra (2014) constructed a compact $n$-manifold with a one-point singularity having trivial Lipschitz homotopy groups for which $\mathrm{Lip}(S^n, Y)$ is not dense in $W^{1,n}(S^n, Y)$. On the positive side, **Lipschitz $(n-1)$-connectedness** implies density in $N^{1,p}(X, Y)$.
5. **Metric Geometry of Semialgebraic Singularities**:
   - **Kurdyka (1992)**, *"On a subanalytic stratification satisfying a Whitney property with exponent 1"*, *Real Algebraic Geometry (Rennes, 1991)*, LNM **1524**, Springer, 1992, pp. 316–322 (pancake decomposition into finitely many quasiconvex pieces).
   - **Parusiński (1994)**, *"Lipschitz stratification of subanalytic sets"*, *Ann. Sci. École Norm. Sup.* (4) **27** (1994), no. 6, 661–696.
   - **Birbrair and Mostowski (2000)**, *"Normal embeddings of semialgebraic sets"*, *Michigan Math. J.* **47** (2000), no. 1, 125–132: Every compact connected semialgebraic set $(V, d_{\mathrm{in}})$ equipped with its inner (length) metric is semialgebraically bi-Lipschitz homeomorphic to a **Lipschitz normally embedded (LNE)** compact semialgebraic set $\widetilde{V} \subset \mathbb{R}^M$ (meaning $d_{\mathrm{in}} \asymp d_{\mathrm{Eucl}}$ on $\widetilde{V}$).
   - **Valette (2005)**, *"Lipschitz triangulations"*, *Illinois J. Math.* **49** (2005), no. 3, 953–979.

**External Open Question A:** Let $V \subset \mathbb{R}^m$ be an **arbitrary compact connected semialgebraic set** (in particular, any compact connected real algebraic variety of arbitrary dimension and arbitrary non-isolated singularities), let $d \ge 1$, and let $1 \le p < \infty$.
1. When $\pi_1(V) = \dots = \pi_{\lfloor p \rfloor}(V) = 0$ (for $d \ge 2$; no homotopy condition for $d = 1$), are **Lipschitz semialgebraic maps** $\mathrm{Lip}_{\mathrm{sa}}(\overline{B}^d, V)$ strongly dense in $W^{1,p}(B^d, V)$?
2. Without any homotopy condition on $V$, is the semialgebraic singular-map class $\mathcal{R}_0^{\mathrm{sa}}(B^d, V)$ strongly dense in $W^{1,p}(B^d, V)$?

*(Note on necessity for $d \ge 2, p = 1$: If $\pi_1(V) \ne 0$, then continuous maps are NEVER strongly dense in $W^{1,1}(B^d, V)$. Indeed, by semialgebraic triangulation there is a Lipschitz non-contractible loop $\gamma : S^1 \to V$; setting $u(x_1, x_2, x') := \gamma((x_1, x_2)/\sqrt{x_1^2 + x_2^2})$ gives $u \in W^{1,1}(B^d, V)$ since $1/r \in L^1(B^2)$. If $u_k \in C^0(\overline{B}^d, V)$ converged strongly in $W^{1,1}(B^d, V)$ to $u$, Fubini's theorem would yield a subsequence with $u_k|_{\partial B_r^2 \times \{x'\}} \to u|_{\partial B_r^2 \times \{x'\}}$ strongly in $W^{1,1}(S^1, V) \hookrightarrow C^0(S^1, V)$ for a.e. $(r, x')$, forcing $\gamma$ to be uniformly homotopic to a null-homotopic loop in $V$, a contradiction.)*

---

## 1.2 Whitney-(a) Semialgebraic Lipschitz Superposition Continuity

A crucial obstacle in transferring strong $W^{1,p}$ approximations between singular spaces via a Lipschitz map $\Psi : \widetilde{V} \to V$ is that for general vector-valued Lipschitz maps, strong $W^{1,p}$ continuity of the superposition operator $v \mapsto \Psi \circ v$ is subtle. For **semialgebraic** Lipschitz maps, however, Whitney's Condition (a) on the graph yields a completely elementary, self-contained proof.

**Theorem 1.1 (Whitney-(a) Semialgebraic Lipschitz Superposition Continuity Lemma).**
*Let $\widetilde{V} \subset \mathbb{R}^M$ be a compact semialgebraic set, let $\Psi : \widetilde{V} \to \mathbb{R}^m$ be an $L$-Lipschitz semialgebraic map, let $d \ge 1$, and let $1 \le p < \infty$. Then the composition operator*
$$T_\Psi : W^{1,p}(B^d, \widetilde{V}) \longrightarrow W^{1,p}(B^d, \mathbb{R}^m), \qquad T_\Psi(v) := \Psi \circ v,$$
*is well-defined and **strongly continuous**.*

**Proof.**
By McShane–Whitney extension, $\Psi$ extends to an $L$-Lipschitz map $\overline{\Psi} : \mathbb{R}^M \to \mathbb{R}^m$, so for any $v \in W^{1,p}(B^d, \widetilde{V})$, $\Psi \circ v = \overline{\Psi} \circ v \in W^{1,p}(B^d, \mathbb{R}^m)$ with $|\nabla(\Psi \circ v)| \le L |\nabla v|$ a.e.

To prove strong continuity, suppose $v_k \to v$ strongly in $W^{1,p}(B^d, \widetilde{V})$. It suffices to show that every subsequence has a further subsequence along which $T_\Psi(v_k) \to T_\Psi(v)$ strongly in $W^{1,p}(B^d, \mathbb{R}^m)$. Pass to a subsequence such that $v_k(x) \to v(x)$ a.e., $\nabla v_k(x) \to \nabla v(x)$ a.e., and $|\nabla v_k(x)| \le g(x)$ a.e. for some $g \in L^p(B^d)$.

Clearly $\|\Psi \circ v_k - \Psi \circ v\|_{L^p} \le L \|v_k - v\|_{L^p} \to 0$. For the gradients, consider the compact semialgebraic graph
$$\Gamma_\Psi := \{(y, \Psi(y)) : y \in \widetilde{V}\} \subset \mathbb{R}^M \times \mathbb{R}^m.$$
By Whitney's stratification theorem for semialgebraic sets (e.g., Łojasiewicz / Bochnak–Coste–Roy), $\Gamma_\Psi$ admits a finite Whitney (a)-regular semialgebraic stratification $\Gamma_\Psi = \bigsqcup_{j=1}^N \widehat{S}_j$ such that the coordinate projection $\pi_1 : \widehat{S}_j \to S_j := \pi_1(\widehat{S}_j) \subset \widetilde{V}$ is a $C^1$ diffeomorphism onto a $C^1$ embedded semialgebraic submanifold $S_j \subset \mathbb{R}^M$ for each $j$. In particular, $\Psi|_{S_j} : S_j \to \mathbb{R}^m$ is $C^1$ on each stratum $S_j$, and
$$T_{(y, \Psi(y))} \widehat{S}_j = \{(w, D(\Psi|_{S_j})(y) w) : w \in T_y S_j\}, \qquad |D(\Psi|_{S_j})(y)|_{\mathrm{op}} \le L.$$

By Stampacchia's tangent-space lemma (applied locally in $C^1$ submanifold charts of $S_j$), for every $v \in W^{1,p}(B^d, \widetilde{V})$ and every $j \in \{1, \dots, N\}$, for a.e. $x \in v^{-1}(S_j)$ and every $\alpha \in \{1, \dots, d\}$,
$$\partial_\alpha v(x) \in T_{v(x)} S_j \qquad \text{and} \qquad \partial_\alpha (\Psi \circ v)(x) = D(\Psi|_{S_j})(v(x)) \, \partial_\alpha v(x).$$
The same holds for every $v_k$ and a.e. $x \in B^d$.

Fix a point $x \in B^d$ outside the countable union of null sets where the above fails or where $(v_k(x), \nabla v_k(x)) \not\to (v(x), \nabla v(x))$. Let $j$ be the unique index with $v(x) \in S_j$, and let $i(k)$ be the stratum index with $v_k(x) \in S_{i(k)}$. Fix $\alpha \in \{1, \dots, d\}$ and set $w := \partial_\alpha v(x) \in T_{v(x)} S_j$ and $w_k := \partial_\alpha v_k(x) \in T_{v_k(x)} S_{i(k)}$, so $w_k \to w$.

We claim that $D(\Psi|_{S_{i(k)}})(v_k(x)) w_k \to D(\Psi|_{S_j})(v(x)) w$. Since there are only finitely many strata and the Grassmannian of subspaces of $\mathbb{R}^{M+m}$ is compact, it suffices to check this along any subsequence where $i(k) \equiv i$ is constant and $T_{(v_k(x), \Psi(v_k(x)))} \widehat{S}_i \to \tau$. By Whitney's Condition (a) on $\Gamma_\Psi$,
$$T_{(v(x), \Psi(v(x)))} \widehat{S}_j \subset \tau.$$
Hence $(w, D(\Psi|_{S_j})(v(x)) w) \in \tau$, so there exists a sequence $u_k \in T_{v_k(x)} S_i$ such that
$$u_k \to w \qquad \text{and} \qquad D(\Psi|_{S_i})(v_k(x)) u_k \to D(\Psi|_{S_j})(v(x)) w.$$
Since $|D(\Psi|_{S_i})(v_k(x))|_{\mathrm{op}} \le L$ uniformly,
$$\begin{aligned}
|D(\Psi|_{S_i})(v_k(x)) w_k - D(\Psi|_{S_j})(v(x)) w|
&\le |D(\Psi|_{S_i})(v_k(x)) (w_k - u_k)| + |D(\Psi|_{S_i})(v_k(x)) u_k - D(\Psi|_{S_j})(v(x)) w| \\
&\le L |w_k - u_k| + o(1) \longrightarrow 0.
\end{aligned}$$
Thus $\nabla(\Psi \circ v_k)(x) \to \nabla(\Psi \circ v)(x)$ for a.e. $x \in B^d$. Since $|\nabla(\Psi \circ v_k) - \nabla(\Psi \circ v)|^p \le (2 L g)^p \in L^1(B^d)$, the Dominated Convergence Theorem yields $\nabla(\Psi \circ v_k) \to \nabla(\Psi \circ v)$ strongly in $L^p(B^d)$. $\blacksquare$

---

## 1.3 Universal Inner-Metric Sobolev Equivalence and Reduction to LNE Targets

Let $V \subset \mathbb{R}^m$ be any compact connected semialgebraic set. By Kurdyka's pancake decomposition (1992), $V$ is rectifiably connected with finite inner (length) metric
$$d_{\mathrm{in}}(p, q) := \inf\{\mathrm{length}(\gamma) : \gamma : [0, 1] \to V \text{ rectifiable},\; \gamma(0) = p,\; \gamma(1) = q\}.$$
By Birbrair–Mostowski (2000), there exists a compact **Lipschitz normally embedded (LNE)** semialgebraic set $\widetilde{V} \subset \mathbb{R}^M$ and a semialgebraic homeomorphism $\Phi : V \xrightarrow{\sim} \widetilde{V}$ that is $L$-bi-Lipschitz from $(V, d_{\mathrm{in}})$ onto $(\widetilde{V}, d_{\mathrm{Eucl}})$:
$$L^{-1} d_{\mathrm{in}}(p, q) \le |\Phi(p) - \Phi(q)|_{\mathbb{R}^M} \le L \, d_{\mathrm{in}}(p, q) \qquad \forall p, q \in V.$$
Note that $\Psi := \Phi^{-1} : (\widetilde{V}, d_{\mathrm{Eucl}}) \to (V, d_{\mathrm{out}}) \subset \mathbb{R}^m$ is $L$-Lipschitz and semialgebraic (since $d_{\mathrm{out}} \le d_{\mathrm{in}}$).

**Theorem 1.2 (Universal Inner-Metric Sobolev Equivalence and LNE Reduction).**
*Let $V \subset \mathbb{R}^m$ be an arbitrary compact connected semialgebraic set, let $\Phi : (V, d_{\mathrm{in}}) \xrightarrow{\sim} (\widetilde{V}, d_{\mathrm{Eucl}}) \subset \mathbb{R}^M$ be a Birbrair–Mostowski normal embedding, and let $d \ge 1$, $1 \le p < \infty$. Then:*
1. *A map $u : B^d \to V$ belongs to $W^{1,p}(B^d, V)$ if and only if $\Phi \circ u \in W^{1,p}(B^d, \widetilde{V})$, with*
   $$L^{-1} |\nabla u| \le |\nabla(\Phi \circ u)| \le L \sqrt{d} \, |\nabla u| \qquad \text{a.e. on } B^d.$$
2. *The induced maps $u \mapsto \Phi \circ u$ and $v \mapsto \Psi \circ v$ are mutually inverse bijections between $W^{1,p}(B^d, V)$ and $W^{1,p}(B^d, \widetilde{V})$, and $v \mapsto \Psi \circ v$ is strongly continuous.*
3. *(LNE Reduction):* If continuous (resp. Lipschitz) semialgebraic maps are strongly dense in $W^{1,p}(B^d, \widetilde{V})$, then continuous (resp. Lipschitz) semialgebraic maps are strongly dense in $W^{1,p}(B^d, V)$.

**Proof.**
(1) ($\Leftarrow$) Since $\Psi = \Phi^{-1} : \widetilde{V} \to V \subset \mathbb{R}^m$ is $L$-Lipschitz, $v \in W^{1,p}(B^d, \widetilde{V})$ immediately implies $u = \Psi \circ v \in W^{1,p}(B^d, V)$ with $|\nabla u| \le L |\nabla v|$ a.e.

($\Rightarrow$) Let $u \in W^{1,p}(B^d, V)$. By the Newtonian-Sobolev / $p$-modulus characterization of $W^{1,p}(B^d, \mathbb{R}^m)$ (Shanmugalingam 2000), $u$ admits a representative $\tilde{u}$ such that for $\mathrm{Mod}_p$-a.e. non-constant compact rectifiable curve $\Gamma : [0, \ell] \to B^d$ (parametrized by arc length):
- $\tilde{u} \circ \Gamma$ is absolutely continuous into $\mathbb{R}^m$ with $|(\tilde{u} \circ \Gamma)'(s)| \le |\nabla u(\Gamma(s))|$ for a.e. $s \in [0, \ell]$, and
- $\tilde{u}(\Gamma(s)) \in V$ for a.e. $s \in [0, \ell]$ (since the null set $\{x \in B^d : \tilde{u}(x) \notin V\}$ has Lebesgue measure zero, hence $\mathcal{H}^1(\Gamma^{-1}(N)) = 0$ for $\mathrm{Mod}_p$-a.e. $\Gamma$).

Because $V$ is **closed** and $\tilde{u} \circ \Gamma$ is **continuous**, we have $\tilde{u}(\Gamma(s)) \in V$ for **every** $s \in [0, \ell]$. Consequently, $\tilde{u} \circ \Gamma$ is a rectifiable curve contained entirely inside $V$, and
$$d_{\mathrm{in}}(\tilde{u}(\Gamma(0)), \tilde{u}(\Gamma(\ell))) \le \mathrm{length}(\tilde{u} \circ \Gamma) = \int_0^\ell |(\tilde{u} \circ \Gamma)'(s)| \, ds \le \int_0^\ell |\nabla u(\Gamma(s))| \, ds.$$
Composing with the $L$-Lipschitz map $\Phi : (V, d_{\mathrm{in}}) \to \mathbb{R}^M$ yields
$$|\Phi(\tilde{u}(\Gamma(0))) - \Phi(\tilde{u}(\Gamma(\ell)))|_{\mathbb{R}^M} \le L \int_0^\ell |\nabla u(\Gamma(s))| \, ds$$
for $\mathrm{Mod}_p$-a.e. curve $\Gamma$ in $B^d$. Hence $v := \Phi \circ u \in N^{1,p}(B^d, \mathbb{R}^M) = W^{1,p}(B^d, \mathbb{R}^M)$ with $v(x) \in \widetilde{V}$ a.e. and $|\partial_\alpha v| \le L |\nabla u|$ a.e., so $|\nabla v| \le L\sqrt{d}|\nabla u|$ a.e.

(2) Follows immediately from (1) and Theorem 1.1.

(3) Suppose continuous (resp. Lipschitz) semialgebraic maps are strongly dense in $W^{1,p}(B^d, \widetilde{V})$. Given $u \in W^{1,p}(B^d, V)$, set $v := \Phi \circ u \in W^{1,p}(B^d, \widetilde{V})$ by (1). Choose continuous (resp. Lipschitz) semialgebraic maps $v_k : \overline{B}^d \to \widetilde{V}$ with $v_k \to v$ strongly in $W^{1,p}(B^d, \widetilde{V})$. Set $u_k := \Psi \circ v_k : \overline{B}^d \to V$. Since $\Psi$ is semialgebraic and $L$-Lipschitz, each $u_k$ is continuous (resp. Lipschitz) and semialgebraic, and by Theorem 1.1, $u_k = \Psi \circ v_k \to \Psi \circ v = u$ strongly in $W^{1,p}(B^d, V)$. $\blacksquare$

---

## 1.4 Unconditional Strong $W^{1,p}(B^1, V)$ Semialgebraic Density ($d = 1$, All $1 \le p < \infty$)

**Theorem 1.3 (Unconditional 1D Strong $W^{1,p}$ Semialgebraic Density).**
*Let $V \subset \mathbb{R}^m$ be an arbitrary compact connected semialgebraic set (arbitrary dimension, arbitrary singularities), and let $1 \le p < \infty$. Then Lipschitz semialgebraic maps $\mathrm{Lip}_{\mathrm{sa}}([-1, 1], V)$ are strongly dense in $W^{1,p}((-1, 1), V)$.*

**Proof.**
By Theorem 1.2 (reduction $\widetilde{V} \implies V$), we may assume $V \subset \mathbb{R}^m$ is Lipschitz normally embedded ($d_{\mathrm{in}} \le C d_{\mathrm{out}}$). Let $u \in W^{1,p}((-1, 1), V)$, which has an absolutely continuous representative $u : [-1, 1] \to V$ with $u' \in L^p((-1, 1), \mathbb{R}^m)$.

**Step 1 (Almost-geodesic semialgebraic curves).**
We claim that for any $p_1, p_2 \in V$ and any $\epsilon > 0$, there exists a Lipschitz semialgebraic curve $\gamma : [0, 1] \to V$ with $\gamma(0) = p_1$, $\gamma(1) = p_2$, and
$$(1 - \epsilon) \mathrm{length}(\gamma) \le |\gamma'(t)| \le (1 + \epsilon) \mathrm{length}(\gamma) \text{ for a.e. } t \in [0, 1], \qquad \mathrm{length}(\gamma) \le (1 + \epsilon) d_{\mathrm{in}}(p_1, p_2).$$
*Proof of claim:* Let $\tilde{\gamma} : [0, L] \to V$ be an arc-length parametrized rectifiable curve from $p_1$ to $p_2$ with $L \le (1 + \epsilon/4) d_{\mathrm{in}}(p_1, p_2)$. Fix a finite Whitney (a)-regular semialgebraic stratification $V = \bigsqcup_{j=1}^N S_j$ into Nash submanifolds. On each $S_j$, every point has a local Nash chart bi-Lipschitz with constant $(1 + \epsilon/8)$ to an open ball in $\mathbb{R}^{\dim S_j}$. Since $\tilde{\gamma}'(s) \in T_{\tilde{\gamma}(s)} S_j$ for a.e. $s \in \tilde{\gamma}^{-1}(S_j)$, by Vitali covering / inner regularity we may partition $[0, L]$ by $0 = s_0 < s_1 < \dots < s_r = L$ into:
- "good" subintervals $[s_i, s_{i+1}]$ whose endpoints lie in a single $(1 + \epsilon/8)$-bi-Lipschitz Nash chart of some stratum $S_j$, where we join $\tilde{\gamma}(s_i)$ to $\tilde{\gamma}(s_{i+1})$ by the image of the straight line segment in that Nash chart (a semialgebraic curve in $S_j$ of length $\le (1 + \epsilon/8)^2 (s_{i+1} - s_i)$), and
- "bad" subintervals of total length $< \frac{\epsilon L}{8 C}$, on each of which LNE + semialgebraic curve selection provides a semialgebraic curve in $V$ of length $\le C |\tilde{\gamma}(s_{i+1}) - \tilde{\gamma}(s_i)| \le C (s_{i+1} - s_i)$.
Concatenating gives a continuous semialgebraic curve $\hat{\gamma} : [0, 1] \to V$ of total length $\hat{L} \le (1 + \epsilon) d_{\mathrm{in}}(p_1, p_2)$. Reparametrizing $\hat{\gamma}$ by a piecewise-linear (hence semialgebraic) monotone bijection $\tau : [0, 1] \to [0, 1]$ approximating the inverse of $t \mapsto \hat{L}^{-1} \int_0^t |\hat{\gamma}'(s)| \, ds$ in $C^1$ away from the finitely many singular points of $\hat{\gamma}$ produces $\gamma = \hat{\gamma} \circ \tau$ with $|\gamma'(t)| \in [(1-\epsilon)\hat{L}, (1+\epsilon)\hat{L}]$ a.e.

**Step 2 (Polygonal semialgebraic approximation and strong $W^{1,p}$ convergence).**
For each $n \ge 1$, partition $[-1, 1]$ uniformly into $n$ subintervals $I_i = [t_i, t_{i+1}]$ of length $h = 2/n$, and set $\epsilon_n := 1/n$. On each $I_i$, let $w_n|_{I_i} : I_i \to V$ be the Lipschitz semialgebraic curve from Step 1 joining $u(t_i)$ to $u(t_{i+1})$ with $\epsilon = \epsilon_n$. Set $c_i := h^{-1} \mathrm{length}(w_n|_{I_i})$ and $\bar{v}_i := h^{-1}(u(t_{i+1}) - u(t_i))$. Then:
1. $w_n \in \mathrm{Lip}_{\mathrm{sa}}([-1, 1], V)$ and $\|w_n - u\|_{C^0([-1, 1])} \to 0$ as $n \to \infty$ (since $d_{\mathrm{in}}(u(t_i), u(t_{i+1})) \le \int_{I_i} |u'| \to 0$ uniformly).
2. On $I_i$, $|w_n'(t)| \le (1 + \epsilon_n) c_i$ and
   $$c_i \le (1 + \epsilon_n) \frac{d_{\mathrm{in}}(u(t_i), u(t_{i+1}))}{h} \le (1 + \epsilon_n) \frac{1}{h} \int_{I_i} |u'(s)| \, ds.$$
3. By Jensen's inequality on each $I_i$,
   $$\int_{I_i} |w_n'(t)|^p \, dt \le (1 + \epsilon_n)^{2p} h \left(\frac{1}{h} \int_{I_i} |u'(s)| \, ds\right)^p \le (1 + \epsilon_n)^{2p} \int_{I_i} |u'(s)|^p \, ds.$$
   Summing over $i$ yields $\limsup_{n \to \infty} \|w_n'\|_{L^p} \le \|u'\|_{L^p}$.

- **Case $1 < p < \infty$:** Since $w_n \to u$ uniformly and $\|w_n'\|_{L^p}$ is bounded, $w_n' \rightharpoonup u'$ weakly in $L^p((-1, 1), \mathbb{R}^m)$. Because $L^p$ is uniformly convex for $1 < p < \infty$, weak convergence together with $\limsup_{n\to\infty} \|w_n'\|_{L^p} \le \|u'\|_{L^p}$ implies $w_n' \to u'$ strongly in $L^p((-1, 1), \mathbb{R}^m)$.

- **Case $p = 1$:** On each $I_i$, $\frac{1}{h}\int_{I_i} w_n'(t) \, dt = \bar{v}_i$ and $|w_n'(t)| \le (1 + \epsilon_n) c_i$ a.e. Expanding the square gives
  $$\frac{1}{h} \int_{I_i} |w_n'(t) - \bar{v}_i|^2 \, dt = \frac{1}{h} \int_{I_i} |w_n'(t)|^2 \, dt - |\bar{v}_i|^2 \le (1 + \epsilon_n)^2 c_i^2 - |\bar{v}_i|^2 = \big((1+\epsilon_n)c_i - |\bar{v}_i|\big)\big((1+\epsilon_n)c_i + |\bar{v}_i|\big).$$
  Note that $(1+\epsilon_n)c_i \ge c_i \ge |\bar{v}_i|$. Applying Cauchy–Schwarz first on $I_i$ and then to the sum over $i = 0, \dots, n-1$:
  $$\sum_{i=0}^{n-1} \int_{I_i} |w_n'(t) - \bar{v}_i| \, dt \le \left(\sum_{i=0}^{n-1} h\big((1+\epsilon_n)c_i - |\bar{v}_i|\big)\right)^{1/2} \left(\sum_{i=0}^{n-1} h\big((1+\epsilon_n)c_i + |\bar{v}_i|\big)\right)^{1/2}.$$
  The second factor is bounded by $(1 + (1+\epsilon_n)^2)^{1/2} \|u'\|_{L^1}^{1/2}$. For the first factor, $\sum_i h c_i \le (1+\epsilon_n) \|u'\|_{L^1}$, while $\sum_i h |\bar{v}_i| = \sum_i |u(t_{i+1}) - u(t_i)| \to \int_{-1}^1 |u'(t)| \, dt$ as $n \to \infty$ (total variation of an absolutely continuous function). Hence the first factor tends to $0$. Defining the piecewise-constant function $\bar{v}_n(t) := \bar{v}_i$ on $I_i$, we have $\bar{v}_n \to u'$ strongly in $L^1$ by Lebesgue differentiation, so $\|w_n' - u'\|_{L^1} \le \|w_n' - \bar{v}_n\|_{L^1} + \|\bar{v}_n - u'\|_{L^1} \to 0$. $\blacksquare$

---

## 1.5 Why Standard LNR and Lipschitz-Homotopy Methods Fail for $d \ge 2$: The 2D Hölder Horn

**Proposition 1.4 (Double Obstruction on the 2D Hölder Horn).**
*For any rational $\beta > 1$ (e.g., $\beta = 3/2$), the compact contractible semialgebraic surface*
$$V_\beta := \{(x, y, z) \in \mathbb{R}^3 : x^2 + y^2 = z^{2\beta},\; 0 \le z \le 1\}$$
*is **Lipschitz normally embedded (LNE)** and satisfies $\pi_k(V_\beta) = 0$ for all $k \ge 1$, yet:*
1. *$V_\beta$ is **NOT** a Lipschitz neighborhood retract in $\mathbb{R}^3$: any continuous retraction $r : U \to V_\beta$ from an open neighborhood $U \supset V_\beta$ satisfies $\mathrm{Lip}(r) = \infty$.*
2. *$V_\beta$ is **NOT** Lipschitz $1$-connected in the sense of Hajłasz–Schikorra (2014).*

**Proof.**
*LNE:* Any two points at heights $z_1 \le z_2$ can be joined by moving radially along a meridian from $z_1$ to $z_2$ (length $\le \sqrt{1 + \beta^2}(z_2 - z_1)$) and then along the horizontal circle of radius $z_2^\beta$ (length $\le \frac{\pi}{2}$ times chord length), so $d_{\mathrm{in}} \le C_\beta d_{\mathrm{out}}$.

(1) Let $U \supset V_\beta$ be an open neighborhood; then $B_\epsilon(0) \subset U$ for some $\epsilon > 0$. For $0 < c < \epsilon/2$, the horizontal disk $D_c := \{(x, y, c) : x^2 + y^2 \le c^{2\beta}\}$ lies inside $B_\epsilon(0) \subset U$ and has boundary $\partial D_c = V_\beta \cap \{z = c\}$. Since $r|_{\partial D_c} = \mathrm{id}_{\partial D_c}$ and $\partial D_c$ is non-contractible in $V_\beta \setminus \{0\}$, the image $r(D_c)$ must contain $0 = (0, 0, 0)$. Pick $q \in D_c$ with $r(q) = 0$ and $p \in \partial D_c$; then $|p - q| \le 2 c^\beta$ while $|r(p) - r(q)| = |p| \ge c$, so $\mathrm{Lip}(r) \ge \frac{1}{2} c^{1 - \beta} \to \infty$ as $c \to 0^+$.

(2) For $0 < z < 1$, the horizontal circle $\gamma_z(\theta) := (z^\beta \cos\theta, z^\beta \sin\theta, z)$ ($\theta \in S^1$) is $z^\beta$-Lipschitz. Any continuous extension $\Gamma : D^2 \to V_\beta$ of $\gamma_z$ must hit $0$ (since $\gamma_z$ is non-contractible in $V_\beta \setminus \{0\}$), hence $\mathrm{diam}(\Gamma(D^2)) \ge z$, forcing $\mathrm{Lip}(\Gamma) \ge \frac{z}{2} = \frac{1}{2} z^{1 - \beta} \mathrm{Lip}(\gamma_z)$. Since $z^{1-\beta} \to \infty$ as $z \to 0^+$, no uniform constant $C$ exists. $\blacksquare$

---

## 1.6 Uniformly Lipschitz Stratified Collapse Criterion ($d \ge 2$, All $1 \le p < \infty$)

Proposition 1.4 shows that neither Lipschitz neighborhood retraction nor Hajłasz–Schikorra's Lipschitz $1$-connectedness applies even to the simplest contractible LNE singular surface $V_{3/2}$. The key to overcoming this is to separate the **uniform $O(1)$-Lipschitz collapse** in $V$ from the **$O(\delta^{-C})$-Lipschitz pullback** into a Euclidean simplicial complex $|K|$.

**Theorem 1.5 (Uniformly Lipschitz Stratified Collapse Criterion).**
*Let $V \subset \mathbb{R}^m$ be a compact connected semialgebraic set admitting:*
- *a Lipschitz semialgebraic triangulation $h : |K| \xrightarrow{\sim} V$ from a finite Euclidean simplicial complex $|K|$,*
- *a closed semialgebraic subset $\Sigma \subset V$, and*
- *a family of semialgebraic self-maps $R_\delta : V \to V$ ($\delta \in (0, \delta_0)$) with a uniform Lipschitz bound $\mathrm{Lip}(R_\delta) \le C$ (independent of $\delta$) such that:*
  *(i) $R_\delta(y) = y$ for all $y \in \Sigma$ and for all $y \in V$ with $\mathrm{dist}(y, \Sigma) \ge \delta$, and*
  *(ii) for each fixed $\delta \in (0, \delta_0)$, the composition $h^{-1} \circ R_\delta : V \to |K|$ is globally Lipschitz (with a finite constant $L(\delta) < \infty$ allowed to depend arbitrarily on $\delta$).*

*Then for EVERY $d \ge 1$ and EVERY $1 \le p < \infty$:*
1. *If $\pi_1(V) = \dots = \pi_{\lfloor p \rfloor}(V) = 0$ (in particular, for $p = 1$, if and only if $\pi_1(V) = 0$ for $d \ge 2$), then $\mathrm{Lip}_{\mathrm{sa}}(\overline{B}^d, V)$ is **strongly dense** in $W^{1,p}(B^d, V)$.*
2. *Unconditionally (with NO homotopy assumption on $V$), the class $\mathcal{R}_0^{\mathrm{sa}}(B^d, V)$ of semialgebraic maps Lipschitz outside a finite union of $(d - \lfloor p \rfloor - 1)$-dimensional polyhedra is **strongly dense** in $W^{1,p}(B^d, V)$.*

**Proof.**
Let $u \in W^{1,p}(B^d, V)$ and $\varepsilon > 0$.

**Step 1 (Uniformly bounded collapse).** For each $\delta \in (0, \delta_0)$, set $u_\delta := R_\delta \circ u \in W^{1,p}(B^d, V)$. By (i), $u_\delta - u = 0$ on $A_\delta := u^{-1}(\Sigma) \cup u^{-1}(\{y \in V : \mathrm{dist}(y, \Sigma) \ge \delta\})$. By Stampacchia's theorem, $\nabla(u_\delta - u) = 0$ a.e. on $A_\delta$. Letting $E_\delta := B^d \setminus A_\delta = u^{-1}(\{y \in V : 0 < \mathrm{dist}(y, \Sigma) < \delta\})$, we have $\bigcap_{\delta > 0} E_\delta = \emptyset$, and
$$\|u_\delta - u\|_{L^p(B^d)} \le 2 \, \mathrm{diam}(V) \, |E_\delta|^{1/p} \xrightarrow{\delta \to 0} 0,$$
$$\|\nabla u_\delta - \nabla u\|_{L^p(B^d)} = \|\nabla u_\delta - \nabla u\|_{L^p(E_\delta)} \le (1 + C) \|\nabla u\|_{L^p(E_\delta)} \xrightarrow{\delta \to 0} 0.$$
Fix $\delta \in (0, \delta_0)$ so small that $\|u_\delta - u\|_{W^{1,p}(B^d, \mathbb{R}^m)} < \varepsilon / 2$.

**Step 2 (Pullback to $|K|$).** By (ii), $h^{-1} \circ R_\delta : V \to |K|$ is globally $L(\delta)$-Lipschitz. Hence
$$v_\delta := h^{-1} \circ u_\delta = (h^{-1} \circ R_\delta) \circ u \in W^{1,p}(B^d, |K|).$$

**Step 3 (Polyhedral approximation in $|K|$ and pushforward to $V$).** Since $h : |K| \xrightarrow{\sim} V$ is a homeomorphism, $\pi_j(|K|) \cong \pi_j(V)$ for all $j \ge 1$. Because $|K|$ is a finite Euclidean simplicial complex (a Lipschitz neighborhood retract):
- In Case (1) ($\pi_1(|K|) = \dots = \pi_{\lfloor p \rfloor}(|K|) = 0$), by Hajłasz–Schikorra (2009, *Math. Ann.* **343**), piecewise-linear (hence Lipschitz semialgebraic) maps $w_k : \overline{B}^d \to |K|$ converge strongly to $v_\delta$ in $W^{1,p}(B^d, |K|)$.
- In Case (2) (arbitrary $V$), by Bethuel (1991) / Bousquet–Ponce–Van Schaftingen (2015) applied to the finite polyhedron $|K|$, piecewise-linear maps $w_k \in \mathcal{R}_0^{\mathrm{sa}}(B^d, |K|)$ converge strongly to $v_\delta$ in $W^{1,p}(B^d, |K|)$.

Push forward by the $L$-Lipschitz semialgebraic map $h : |K| \to V$: set $\tilde{u}_k := h \circ w_k$. By Theorem 1.1 (Whitney-(a) Semialgebraic Lipschitz Superposition Continuity),
$$\tilde{u}_k = h \circ w_k \xrightarrow{k \to \infty} h \circ v_\delta = u_\delta \qquad \text{strongly in } W^{1,p}(B^d, V).$$
Choosing $k$ so that $\|\tilde{u}_k - u_\delta\|_{W^{1,p}} < \varepsilon / 2$ yields $\|\tilde{u}_k - u\|_{W^{1,p}} < \varepsilon$. $\blacksquare$

**Corollary 1.6 (Non-Isolated Nested Multi-Exponent $\beta$-Horns and Product Singularities).**
*Theorem 1.5 applies unconditionally to:*
1. *Every **nested multi-exponent $\beta$-horn** (with non-isolated singular strata of EVERY dimension $0, 1, \dots, k-2$):*
   $$V_{\beta_2, \dots, \beta_k} := \{(x_1, \dots, x_k) \in \mathbb{R}^k : 0 \le x_1 \le 1,\; 0 \le x_2 \le x_1^{\beta_2},\; \dots,\; 0 \le x_k \le x_{k-1}^{\beta_k}\}, \qquad \beta_j \ge 1 \text{ rational}.$$
2. *Every **2D or higher-dimensional $\beta$-horn** $V_\beta = \{x_1^2 + \dots + x_r^2 = z^{2\beta},\; 0 \le z \le 1\}$ ($\beta \ge 1$).*
3. *Every **finite product** $V_1 \times \dots \times V_r$ of spaces satisfying Theorem 1.5 and compact smooth manifolds $M$ (e.g., $V_\beta \times S^2$ or $V_{\beta_2, \dots, \beta_k} \times M$, which has non-isolated Hölder-horn singularities along a $\dim M$-dimensional stratum).*

**Proof of Corollary 1.6 (Explicit Verification for Nested $\beta$-Horns).**
For $V = V_{\beta_2, \dots, \beta_k}$, let $\Delta^k = \{0 \le u_k \le \dots \le u_1 \le 1\}$ be the standard Euclidean $k$-simplex, and define $h : \Delta^k \xrightarrow{\sim} V$ recursively by
$$x_1 = u_1, \qquad x_j = x_{j-1}^{\beta_j} \cdot \frac{u_j}{u_{j-1}} \quad (2 \le j \le k).$$
By induction, $x_j$ is a monomial $u_1^{e_{j,1}} \cdots u_{j-1}^{e_{j,j-1}} u_j$ with all exponents $e_{j,i} \ge 0$ and $\sum_{i=1}^{j-1} e_{j,i} = \beta_2 \cdots \beta_j - 1 \ge 0$; since $0 \le u_k \le \dots \le u_1 \le 1$, every partial derivative $\partial_{u_i} x_j$ is uniformly bounded on $\Delta^k$, so $h$ is globally Lipschitz and semialgebraic.

Let $\rho_\delta(t) := \max(0, 2t - \delta)$ on $[0, \delta]$ and $\rho_\delta(t) := t$ on $[\delta, 1]$ (which is $2$-Lipschitz, vanishes on $[0, \delta/2]$, and equals $t$ on $[\delta, 1]$). For each $j = 1, \dots, k-1$, define $R^{(j)}_\delta : V \to V$ by leaving $x_1, \dots, x_{j-1}$ fixed, replacing $x_j$ by $\tilde{x}_j := \rho_\delta(x_j)$, and scaling $x_\ell \mapsto (\tilde{x}_j / x_j)^{\beta_{j+1}\cdots\beta_\ell} x_\ell$ for $\ell > j$. Since $\beta_i \ge 1$ and $x_\ell \le x_j^{\beta_{j+1}\cdots\beta_\ell}$, each $R^{(j)}_\delta$ is uniformly $C_j$-Lipschitz (independent of $\delta$). Set
$$R_\delta := R^{(k-1)}_\delta \circ \cdots \circ R^{(1)}_\delta : V \to V.$$
Then $\mathrm{Lip}(R_\delta) \le \prod_{j=1}^{k-1} C_j$ uniformly in $\delta$, $R_\delta$ fixes $\Sigma := \bigcup_{j=1}^{k-1} \{x_j = 0\}$ pointwise and fixes $\{x_j \ge \delta \; \forall j\}$ pointwise. Moreover, if the $j$-th output coordinate of $R_\delta(x)$ is nonzero, then every earlier output coordinate $\tilde{x}_1, \dots, \tilde{x}_j$ is automatically bounded below by a positive power of $\delta/2$ (since $\tilde{x}_j \le \tilde{x}_{j-1}^{\beta_j}$), while if $\tilde{x}_j = 0$ then all subsequent coordinates $\tilde{x}_\ell$ ($\ell > j$) vanish identically. Therefore $h^{-1} \circ R_\delta : V \to \Delta^k$ is globally $L(\delta)$-Lipschitz for every fixed $\delta > 0$. Product preservation is immediate by taking $R_\delta^{(V_1 \times V_2)} := R_\delta^{(V_1)} \times R_\delta^{(V_2)}$ and $h_1 \times h_2$. $\blacksquare$

**Remaining Open Bridge (Conjecture 1.7).**
*Every compact LNE semialgebraic set $V \subset \mathbb{R}^m$ admits a Valette Lipschitz triangulation $h : |K| \xrightarrow{\sim} V$ equipped with a globally gluing uniformly $C$-Lipschitz stratified collapse family $R_\delta : V \to V$ satisfying hypotheses (i)–(ii) of Theorem 1.5. Establishing Conjecture 1.7 would complete the universal proof of External Open Question A for all compact semialgebraic sets and real algebraic varieties of arbitrary dimension and arbitrary singularities.*

---

# Part II: Exact $*$-Polynomial Equations vs. Continuous-Logic Universal Theories of Purely Infinite and AF/UHF $C^*$-Algebras

## 2.1 Verified Published Literature and Exact Distinction of Decision Problems

In the continuous model theory of operator algebras—developed by **Farah, Hart, and Sherman** (*"Model theory of operator algebras I: Stability"*, *Bull. London Math. Soc.* **45** (2013), 825–838; *"Model theory of operator algebras II: Model theory"*, *Israel J. Math.* **201** (2014), 477–505; *"Model theory of operator algebras III: Elementary equivalence and $\mathrm{II}_1$ factors"*, *Bull. London Math. Soc.* **46** (2014), 609–628)—the **universal theory** $\mathrm{Th}_\forall(A)$ of a $C^*$-algebra or tracial von Neumann algebra $A$ asks to compute infima of norms $\inf_{\|x_j\| \le 1} \|P(x_1, \dots, x_k)\|$ (equivalently, approximate $\varepsilon$-satisfiability for all $\varepsilon > 0$, or exact satisfiability in an ultrapower $A^\mathcal{U}$).

Landmark computability results and open problems in this area include:
1. **Goldbring and Hart (2020)**, *"The universal theory of the hyperfinite $\mathrm{II}_1$ factor is not computable"*, arXiv:2006.05629: Using the quantum complexity theorem $\mathrm{MIP}^* = \mathrm{RE}$, $\mathrm{Th}_\forall(\mathcal{R})$ is not computable.
2. **Goldbring and Hart (2020)**, *"Operator algebras with hyperarithmetic theory"*, arXiv:2004.02299, and **Fox, Goldbring, and Hart (2023)**, *"Locally universal $C^*$-algebras with computable presentations"*, arXiv:2303.02301: Investigating the computability of $\mathrm{Th}_\forall(\mathcal{O}_2)$ and $\mathrm{Th}_\forall(\mathcal{Q})$ and their tight link to the **Kirchberg Embedding Problem (KEP)** (whether every separable $C^*$-algebra embeds into $\mathcal{O}_2^\mathcal{U}$). Whether $\mathrm{Th}_\forall(\mathcal{O}_2)$ is computable remains **open**.

Here we study the **exact algebraic $*$-polynomial satisfiability problem** $\mathrm{Eq}^*(A)$ for a unital $C^*$-algebra $A$:
> **Definition ($\mathrm{Eq}^*(A)$):** Given a finite system of noncommutative $*$-polynomial equations $P_1(x_1, \dots, x_k) = 0, \dots, P_r(x_1, \dots, x_k) = 0$ with coefficients in $\mathbb{Q}[i]$ (in variables $x_1, \dots, x_k$, their adjoints $x_1^*, \dots, x_k^*$, and the unit $1$), decide whether there exists $(a_1, \dots, a_k) \in A^k$ such that $P_j(a_1, \dots, a_k) = 0$ (**exact equality in $A$**) for all $j = 1, \dots, r$.

Note that in any $C^*$-algebra $A$, $P_1 = \dots = P_r = 0 \iff \sum_{j=1}^r P_j^* P_j = 0$, so every finite system is equivalent to a single exact $*$-polynomial equation.

We prove that in sharp contrast to $\mathrm{Th}_\forall(A)$, the exact equation problem $\mathrm{Eq}^*(A)$ is **unconditionally undecidable** across virtually all standard infinite-dimensional simple unital $C^*$-algebras—**without** invoking $\mathrm{MIP}^* = \mathrm{RE}$ or KEP.

---

## 2.2 Unconditional $\Pi^0_1$-Hardness for All Purely Infinite Simple $C^*$-Algebras (Cuntz & Kirchberg Algebras)

**Theorem 2.1 (Unconditional $\Pi^0_1$-Hardness of $\mathrm{Eq}^*(A)$ for Every Unital Purely Infinite Simple $C^*$-Algebra).**
*Let $A$ be **any** unital purely infinite simple $C^*$-algebra—in particular, any Cuntz algebra $\mathcal{O}_n$ ($2 \le n \le \infty$) or any unital Kirchberg algebra. Then $\mathrm{Eq}^*(A)$ is **unconditionally $\Pi^0_1$-hard** (hence undecidable and not recursively enumerable).*

**Proof.**
We use three verified published ingredients:
1. **Kharlampovich (1981)**, *"A finitely presented solvable group with unsolvable word problem"*, *Izv. Akad. Nauk SSSR Ser. Mat.* **45** (1981), no. 4, 852–873: There exists a finitely presented (3-step) solvable group $G = \langle g_1, \dots, g_k \mid R_1, \dots, R_m \rangle$ whose word problem $\{w \in F_k : w = 1 \text{ in } G\}$ is $\Sigma^0_1$-complete (hence its complement $\{w \in F_k : w \ne 1 \text{ in } G\}$ is $\Pi^0_1$-complete).
2. **Kirchberg's Embedding Theorem** (Kirchberg–Phillips 2000, *J. Reine Angew. Math.* **525**): Every separable exact $C^*$-algebra embeds unitally into the Cuntz algebra $\mathcal{O}_2$. Since $G$ is solvable, $G$ is amenable, so its reduced group $C^*$-algebra $C^*_r(G)$ is separable and nuclear (hence exact), and therefore admits a unital faithful $*$-homomorphism $\phi : C^*_r(G) \hookrightarrow \mathcal{O}_2$.
3. **Cuntz (1981)**, *"$K$-theory for certain $C^*$-algebras"*, *Ann. of Math.* **113** (1981), 181–197: In any unital purely infinite simple $C^*$-algebra $A$:
   - *(Exact definability of $z \ne 0$):* For any $z \in A$, $z \ne 0$ if and only if there exist $a, b \in A$ such that $a z b = 1$. (Indeed, if $z \ne 0$ then $z^* z \in A_+ \setminus \{0\}$, so by pure infiniteness there exists $x \in A$ with $x^* z^* z x = 1$; set $a = x^* z^*, b = x$. The converse is immediate since $1 \ne 0$.)
   - *(Corner embedding of $\mathcal{O}_2$):* There exists a nonzero projection $p \in A$ and a unital embedding $\psi : \mathcal{O}_2 \hookrightarrow p A p$. (Indeed, since $1_A$ is an infinite projection, it contains a proper subprojection $q < 1_A$ with $q \sim 1_A$; then $p := 1_A - q$ is a nonzero projection with $[p]_0 = 0$ in $K_0(A)$. Decomposing $p = p_1 + p_2$ into two nonzero orthogonal projections with $[p_1]_0 = 0$—by applying the same construction inside $p A p$—yields $[p_1]_0 = [p_2]_0 = [p]_0 = 0$. By Cuntz (1981, Theorem 1.4), nonzero projections in $A$ with the same $K_0$-class are Murray–von Neumann equivalent, so there exist partial isometries $t_1, t_2 \in p A p$ with $t_1^* t_1 = t_2^* t_2 = p$, $t_1 t_1^* = p_1$, $t_2 t_2^* = p_2$. Then $t_1 t_1^* + t_2 t_2^* = p$, so $C^*(t_1, t_2) \cong \mathcal{O}_2$ unitally inside $p A p$.)

Now, for any word $w \in F_k$, construct the finite system $\Sigma_w$ of exact $*$-polynomial equations in variables $(p, u_1, \dots, u_k, a, b)$:
$$\begin{cases}
p^2 = p, \quad p^* = p, \\
u_i^* u_i = p, \quad u_i u_i^* = p & (i = 1, \dots, k), \\
R_j(u_1, \dots, u_k) = p & (j = 1, \dots, m), \\
a \big(w(u_1, \dots, u_k) - p\big) b = 1,
\end{cases}$$
where negative powers $g_i^{-1}$ in $R_j$ and $w$ are written as $u_i^*$.

We claim that $w \ne 1$ in $G$ if and only if $\Sigma_w$ has a solution in $A$:
- **($\Leftarrow$) Suppose $w = 1$ in $G$.** For any tuple $(p, u_1, \dots, u_k, a, b) \in A^{k+3}$ satisfying the first three lines of $\Sigma_w$, $p$ is a projection and $u_1, \dots, u_k$ lie in the unitary group $U(p A p)$ and satisfy $R_j(u_1, \dots, u_k) = p$ for all $j$ (noting that $p = 0$ is also allowed, in which case $u_i = 0$ and $w(u) - p = 0$). Thus $g_i \mapsto u_i$ defines a group homomorphism $G \to U(p A p)$ (when $p \ne 0$), forcing $w(u_1, \dots, u_k) = p$. Hence $a(w(u_1, \dots, u_k) - p)b = 0 \ne 1$, so $\Sigma_w$ has no solution in $A$.
- **($\Rightarrow$) Suppose $w \ne 1$ in $G$.** Let $p \in A$ and $\psi : \mathcal{O}_2 \hookrightarrow p A p$ be as above, and set $u_i := \psi(\phi(\lambda(g_i))) \in U(p A p)$, where $\lambda : G \to U(C^*_r(G))$ is the left regular representation. Then $p$ and $u_1, \dots, u_k$ satisfy the first three lines of $\Sigma_w$. Since $w \ne 1$ in $G$, $\lambda(w)\delta_1 = \delta_w \ne \delta_1$ in $\ell^2(G)$, so $\lambda(w) - 1 \ne 0$ in $C^*_r(G)$. Because $\psi \circ \phi$ is injective, $z := w(u_1, \dots, u_k) - p = \psi(\phi(\lambda(w) - 1)) \ne 0$ in $A$. By pure infiniteness and simplicity of $A$, there exist $a, b \in A$ with $a z b = 1$. Thus $\Sigma_w$ has a solution in $A$.

Since $w \mapsto \Sigma_w$ is computable and $\{w \in F_k : w \ne 1 \text{ in } G\}$ is $\Pi^0_1$-complete, $\mathrm{Eq}^*(A)$ is $\Pi^0_1$-hard. $\blacksquare$

---

## 2.3 Unconditional Undecidability for All Simple Infinite-Dimensional AF/UHF Algebras and Containing $C^*$-Algebras (3-Term Trace-Cover Theorem)

In a stably finite simple $C^*$-algebra such as the CAR algebra $M_{2^\infty}$, the 1-term equation $a z b = 1$ fails for elements of small trace. Nevertheless, by passing to finite quotients via the left regular representation and covering the identity with **three** Murray–von Neumann subcopies of the support projection, we obtain unconditional undecidability across the entire AF/UHF and von Neumann factor hierarchy.

**Theorem 2.2 (3-Term Trace-Cover Undecidability Theorem).**
*Let $A$ be **any** unital $C^*$-algebra (or algebraic $*$-subalgebra $A_{\mathrm{alg}} = \bigcup_m A_m$) that contains a unital copy of **any** simple infinite-dimensional unital AF algebra $B = \overline{\bigcup_{m=1}^\infty A_m}$. In particular, $A$ may be:*
- *any infinite-dimensional UHF algebra $M_{\mathbf{n}}$ (including the CAR algebra $M_{2^\infty}$ and the universal UHF algebra $\mathcal{Q}$),*
- *any simple infinite-dimensional unital AF algebra (e.g., Effros–Shen algebras),*
- *any Bunce–Deddens algebra,*
- *the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$, or any $\mathrm{II}_1$, $\mathrm{II}_\infty$, or $\mathrm{III}$ factor,*
- *$\mathcal{B}(H)$ or the Calkin algebra $\mathcal{Q}(H)$.*

*Then $\mathrm{Eq}^*(A)$ is **unconditionally undecidable**.*

**Proof.**
By **Slobodskoi (1981)** (*"Unsolvability of the universal theory of finite groups"*, *Algebra i Logika* **20** (1981), no. 2, 207–230; English trans. *Algebra and Logic* **20**, 139–156), the two disjoint $\Sigma^0_1$ sets of pairs $(G, w)$—where $G = \langle g_1, \dots, g_k \mid R_1, \dots, R_m \rangle$ is a finite group presentation and $w \in F_k$—defined by
$$S_0 := \{(G, w) : w = 1 \text{ in } G\}, \qquad S_1 := \{(G, w) : \exists \text{ finite group } H \text{ and } \phi : G \to H \text{ with } \phi(w) \ne 1\}$$
are **recursively inseparable**.

Given any pair $(G, w)$, define the computable finite system $\Gamma^{(3)}_{G, w}$ of exact $*$-polynomial equations in variables $(u_1, \dots, u_k, a_1, b_1, a_2, b_2, a_3, b_3)$:
$$\begin{cases}
u_i^* u_i = 1, \quad u_i u_i^* = 1 & (i = 1, \dots, k), \\
R_j(u_1, \dots, u_k) = 1 & (j = 1, \dots, m), \\
\displaystyle \sum_{\ell=1}^3 a_\ell \big(w(u_1, \dots, u_k) - 1\big) b_\ell = 1.
\end{cases}$$

1. **If $(G, w) \in S_0$ ($w = 1$ in $G$):** For any unitary solution $u_1, \dots, u_k \in U(A)$ of the first two lines, $g_i \mapsto u_i$ defines a group homomorphism $G \to U(A)$, hence $w(u_1, \dots, u_k) = 1$, making the left-hand side of the third equation $0 \ne 1$. Thus $\Gamma^{(3)}_{G, w} \notin \mathrm{Eq}^*(A)$.

2. **If $(G, w) \in S_1$ ($\phi : G \to H$ into a finite group $H$ with $h_0 := \phi(w) \ne 1$):**
   Write $B = \overline{\bigcup_{m=1}^\infty A_m} \subset A$ with $A_m = \bigoplus_{r=1}^{s_m} M_{n_{m,r}}(\mathbb{C})$ unital. Because $B$ is simple and infinite-dimensional, $\lim_{m \to \infty} \min_{1 \le r \le s_m} n_{m,r} = \infty$ (otherwise König's Lemma on the Bratteli diagram would produce a finite-dimensional representation of $B$, contradicting simplicity and infinite-dimensionality). Choose $m$ so that $n_{m,r} \ge 4 |H|$ for every $r \in \{1, \dots, s_m\}$.

   Fix $r \in \{1, \dots, s_m\}$ and write $n_{m,r} = q_r |H| + t_r$ with $q_r \in \mathbb{Z}_{\ge 4}$ and $0 \le t_r < |H| \le \frac{1}{4} n_{m,r}$. Let $\lambda_H : H \to U(M_{|H|}(\mathbb{C}))$ be the left regular representation of $H$, and define the unitary representation
   $$\rho_r := \lambda_H^{\oplus q_r} \oplus \mathbf{1}^{\oplus t_r} : H \longrightarrow U(M_{n_{m,r}}(\mathbb{C})).$$
   Let $d := \mathrm{ord}_H(h_0) \ge 2$. In $\lambda_H$, every $d$-th root of unity occurs as an eigenvalue of $\lambda_H(h_0)$ with multiplicity $|H|/d$, so the support projection $Q_r := \mathrm{supp}(\rho_r(h_0) - I_{n_{m,r}}) \in M_{n_{m,r}}(\mathbb{C})$ has rank
   $$\mathrm{rank}(Q_r) = q_r \left(1 - \frac{1}{d}\right) |H| \ge \frac{1}{2} (n_{m,r} - t_r) > \frac{1}{2} \cdot \frac{3}{4} n_{m,r} = \frac{3}{8} n_{m,r} > \frac{1}{3} n_{m,r}.$$
   Therefore $3 \, \mathrm{rank}(Q_r) > n_{m,r}$, so there exist three partial isometries $v_{1,r}, v_{2,r}, v_{3,r} \in M_{n_{m,r}}(\mathbb{C})$ such that
   $$v_{\ell,r}^* v_{\ell,r} \le Q_r \quad (\ell = 1, 2, 3) \qquad \text{and} \qquad \sum_{\ell=1}^3 v_{\ell,r} v_{\ell,r}^* = I_{n_{m,r}}.$$
   Moreover, $z_r := \rho_r(h_0) - I_{n_{m,r}}$ is invertible on the subspace $Q_r \mathbb{C}^{n_{m,r}}$, so there exists $y_r \in Q_r M_{n_{m,r}}(\mathbb{C}) Q_r$ with $y_r z_r = Q_r$. Setting $a_{\ell,r} := v_{\ell,r} y_r$ and $b_{\ell,r} := v_{\ell,r}^*$ gives
   $$\sum_{\ell=1}^3 a_{\ell,r} z_r b_{\ell,r} = \sum_{\ell=1}^3 v_{\ell,r} Q_r v_{\ell,r}^* = \sum_{\ell=1}^3 v_{\ell,r} v_{\ell,r}^* = I_{n_{m,r}}.$$
   Taking the direct sum over $r = 1, \dots, s_m$ inside $A_m \subset B \subset A$ produces unitaries $u_i := \bigoplus_{r=1}^{s_m} \rho_r(\phi(g_i)) \in U(A_m)$ and elements $a_\ell, b_\ell \in A_m$ solving $\Gamma^{(3)}_{G, w}$ identically in $A_m \subset A$. Thus $\Gamma^{(3)}_{G, w} \in \mathrm{Eq}^*(A)$.

Consequently, the computable map $(G, w) \mapsto \Gamma^{(3)}_{G, w}$ maps $S_1$ into $\mathrm{Eq}^*(A)$ and $S_0$ into its complement. Since $S_0$ and $S_1$ are recursively inseparable, $\mathrm{Eq}^*(A)$ cannot be recursive. $\blacksquare$

---

## 2.4 Exact Complexity Landscape vs. Continuous Logic

| Unital $*$-Algebra / $C^*$-Algebra $A$ | Exact Equations $\mathrm{Eq}^*(A)$ | Continuous-Logic $\mathrm{Th}_\forall(A)$ |
| :--- | :--- | :--- |
| Finite-dimensional $\bigoplus_{r=1}^s M_{n_r}(\mathbb{C})$ | **Decidable** (Tarski–Seidenberg) | **Computable** (Tarski–Seidenberg) |
| Algebraic simple infinite-dim. AF $A_{\mathrm{alg}} = \bigcup_m A_m$ | **$\Sigma^0_1$ and undecidable** (Thm 2.2 + Tarski–Seidenberg) | N/A (not norm-complete) |
| UHF algebras $M_{2^\infty}, \mathcal{Q}$, simple infinite-dim. AF, Bunce–Deddens | **Unconditionally undecidable** (Thm 2.2) | Open / linked to MF & Blackadar–Kirchberg |
| Hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$ | **Unconditionally undecidable** (Thm 2.2, **no $\mathrm{MIP}^* = \mathrm{RE}$**) | **Not computable** (Goldbring–Hart 2020, via $\mathrm{MIP}^* = \mathrm{RE}$) |
| Cuntz algebras $\mathcal{O}_n$ ($2 \le n \le \infty$) & all unital Kirchberg algebras | **Unconditionally $\Pi^0_1$-hard** (Thm 2.1, **no KEP**) | **Open** (linked to KEP; Goldbring–Hart 2020, Fox–Goldbring–Hart 2023) |

*(Note: For $A_{\mathrm{alg}} = \bigcup_m A_m$, membership in $\mathrm{Eq}^*(A_{\mathrm{alg}})$ is $\Sigma^0_1$ because a finite system has a solution in $A_{\mathrm{alg}}$ iff it has a solution in $A_m$ for some $m$, and each $A_m$ is finite-dimensional with decidable $\mathrm{Eq}^*(A_m)$ by Tarski–Seidenberg.)*

---

# Part III: Adversarial Kill Log and Open Bridges

1. **KILLED (Part I — Naive Unconditional $W^{1,1}$ Density for Arbitrary Compact $V$):** For $d \ge 2$ and $p = 1$, continuous maps are **never** strongly dense in $W^{1,1}(B^d, V)$ when $\pi_1(V) \ne 0$ (e.g., $u(x) = x/|x| \in W^{1,1}(B^2, S^1)$). The sharp condition for continuous/Lipschitz strong density in $W^{1,1}(B^d, V)$ ($d \ge 2$) is $\pi_1(V) = 0$.
2. **KILLED (Part I — Lipschitz $1$-Connectedness of Simply Connected LNE Semialgebraic Sets):** It is **false** that every compact simply connected LNE semialgebraic set is Lipschitz $1$-connected or a Lipschitz neighborhood retract. Counterexample: the 2D Hölder horn $V_\beta = \{x^2 + y^2 = z^{2\beta},\; 0 \le z \le 1\}$ ($\beta > 1$), proved in Proposition 1.4.
3. **KILLED (Part I — Single-Stage Lipschitz Retraction onto Singular Stratum $\Sigma$):** Even on $V = [0,1]^2$ (smooth and LNE), if $\Sigma \subset V$ itself has a cusp singularity (e.g., $(y - 1/2)^2 = x^3$), no Lipschitz retraction $N_{\delta_0}(\Sigma) \cap V \to \Sigma$ exists. Collapses must therefore proceed **bottom-up** by stratum dimension (as in Corollary 1.6), not top-down in a single stage.
4. **KILLED (Part II — Unital Embedding $\mathcal{O}_2 \hookrightarrow \mathcal{O}_n$ for $n \ge 3$):** There is **no** unital homomorphism $\mathcal{O}_2 \to \mathcal{O}_n$ for $n \ge 3$ because $[1_{\mathcal{O}_2}]_0 = 0$ while $[1_{\mathcal{O}_n}]_0 = 1 \ne 0$ in $K_0(\mathcal{O}_n) = \mathbb{Z}/(n-1)\mathbb{Z}$. Resolved cleanly in Theorem 2.1 by embedding $\mathcal{O}_2$ unitally into a $K_0$-trivial corner $p A p$.
5. **KILLED (Part II — Reducing Continuous-Logic $\mathrm{Th}_\forall(\mathcal{O}_2)$ Directly to $\mathrm{Eq}^*(\mathcal{O}_2)$):** Exact satisfiability $\Sigma_w \in \mathrm{Eq}^*(\mathcal{O}_2)$ does **not** imply undecidability of $\mathrm{Th}_\forall(\mathcal{O}_2)$, because approximate $\varepsilon$-satisfiability $\inf \|P\| = 0$ corresponds to exact satisfiability in the ultrapower $\mathcal{O}_2^\mathcal{U}$: a presentation with $w = 1$ in $G$ might still fail to be Ulam-stable in $U(\mathcal{O}_2)$ (admitting almost-representations with $R_j(u) \approx p$ and $w(u) \not\approx p$). Bridging $\mathrm{Eq}^*(\mathcal{O}_2)$ to $\mathrm{Th}_\forall(\mathcal{O}_2)$ requires uniform metric stability of the group relations (which is tightly tied to KEP).

## Next External Targets
1. **Conjecture 1.7 (Global Gluing of Stratified Collapses on Valette $\beta$-Triangulations):** Prove that every compact LNE semialgebraic set admits a Valette Lipschitz triangulation with a globally gluing uniformly $C$-Lipschitz collapse family $R_\delta : V \to V$, completing External Open Question A in full generality for all $d \ge 2$ and all compact semialgebraic sets.
2. **Exact Complexity of $\mathrm{Eq}^*(C^*_r(\mathbb{F}_2))$ and Irrational Rotation Algebras $A_\theta$:** Determine whether $\mathrm{Eq}^*(A_\theta)$ (for $\theta \notin \mathbb{Q}$) and $\mathrm{Eq}^*(C^*_r(\mathbb{F}_2))$ are unconditionally undecidable (noting that neither contains a unital AF subalgebra or is purely infinite, so neither Theorem 2.1 nor Theorem 2.2 applies directly).

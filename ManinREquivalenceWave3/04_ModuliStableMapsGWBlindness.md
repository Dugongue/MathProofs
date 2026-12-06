# Moduli of Stable Maps, Gromov–Witten Blindness, and Kontsevich Boundary Stratification for Wild Manin $R$-Equivalence

This chapter connects the arithmetic and logical complexity of Manin $R$-equivalence on the canonically polarized varieties $Y$ (constructed in `EightManinClassTheorems/EightManinClassTheorems.md`) and $Y_{\mathrm{univ}}$ (constructed in `UniversalManinREquivalence/UniversalRChains.md`) with the geometry of Kontsevich moduli spaces of genus-$0$ stable maps $\overline{M}_{0,n}(-, \beta)$, Behrend–Fantechi virtual fundamental classes, descendant Gromov–Witten invariants, and the canonical logarithmic boundary stratification of $\overline{\mathcal M}_{0,2}(-, d)$.

---

## Notation and Geometric Setup

Throughout, we work in characteristic $0$. Let $X$ be a smooth projective variety over a field $K$ of characteristic $0$, with fixed polarization $H$ (giving degree $\deg_H(\beta) = H \cdot \beta$ for curve classes $\beta \in \mathrm{NE}_1(X_{\overline K})_{\mathbb Z}$).

- For $n \ge 0$ and $\beta \in \mathrm{NE}_1(X_{\overline K})_{\mathbb Z}$ (or $d \in \mathbb Z_{\ge 1}$), $\overline{\mathcal M}_{0,n}(X, \beta)$ denotes the proper Deligne–Mumford stack of $n$-pointed genus-$0$ stable maps to $X$ of class $\beta$, and $\overline{M}_{0,n}(X, \beta)$ (respectively $\overline{M}_{0,n}(X, d) = \bigsqcup_{\deg_H(\beta) = d} \overline{M}_{0,n}(X, \beta)$) denotes its projective coarse moduli scheme (Fulton–Pandharipande; Abramovich–Vistoli), equipped with the evaluation morphisms $\mathrm{ev}_i \colon \overline{M}_{0,n}(X, d) \to X$ and $\mathrm{ev}_{1,2} = (\mathrm{ev}_1, \mathrm{ev}_2) \colon \overline{M}_{0,2}(X, d) \to X \times X$.
- $M_{0,2}(X, d) \subset \overline{M}_{0,2}(X, d)$ denotes the open locus parametrizing stable maps with smooth domain $C \cong \mathbb P^1$, and $\partial \overline{M}_{0,2}(X, d) = \overline{M}_{0,2}(X, d) \setminus M_{0,2}(X, d)$ denotes the Kontsevich boundary. For each integer $r \ge 0$, we write
  $$\overline{M}_{0,2}(X, d)^{(\ge r)} := \bigl\{ [f \colon (C, p_1, p_2) \to X] \in \overline{M}_{0,2}(X, d) : \delta(C) \ge r \bigr\}$$
  for the closed union of boundary strata of nodal depth $\ge r$, where $\delta(C) = |\operatorname{Sing}(C)|$ is the number of nodes of $C$, and $\overline{M}_{0,2}(X, d)^{(=r)} := \overline{M}_{0,2}(X, d)^{(\ge r)} \setminus \overline{M}_{0,2}(X, d)^{(\ge r+1)}$.
- We denote by $Y/\mathbb Q$ the smooth projective, geometrically simply connected, canonically polarized variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), with polarization $A = \mathcal O_{\mathbb P^m}(1) \boxtimes H_0$, graph fibre $Z = Y \cap (\mathbb P^m \times \{p\}) \subset Y$, vertex abelian variety $B = B_0 \times E^2 = E^{10} \hookrightarrow Z$, finite list $S$ of algebraic self-maps of $B$, anchor $a = (b, O, O) \in B(\mathbb Q)$, arithmetic slice $i \colon E^2 \hookrightarrow Y$ ($i(x, y) = (b, x, y)$), and word-problem slice $j \colon B_0 \hookrightarrow Y$ ($j(v) = (v, O, O)$).
- We denote by $Y_{\mathrm{univ}}/\mathbb Q$ the smooth projective, geometrically integral, canonically polarized variety of `UniversalManinREquivalence/UniversalRChains.md` (§1–§3), resolving the normal projective variety $S/\mathbb Q$ with unique singular point $s$, exceptional fibre $Z_{\mathrm{univ}} = h^{-1}(s)$, polarization $\mathcal O(1) \boxtimes H$ (making every ruling curve a line of degree $1$), and left-apex elliptic embedding $j_{\mathrm{univ}} \colon A \hookrightarrow Y_{\mathrm{univ}}$ carrying the marked rational points $P_i = j_{\mathrm{univ}}((i+1)P)$.

---

## Theorem 1 (Total Gromov–Witten & Virtual-Fundamental-Class Blindness vs. Arithmetically and Analytically Wild Evaluation Fibres)

### Statement

Let $X$ be a smooth projective variety over $\mathbb C$ of dimension $N = \dim_{\mathbb C} X \ge 1$.

**(a) Universal vanishing of point-constrained descendant Gromov–Witten invariants.**  
Assume $K_X$ is nef (in particular, this holds if $K_X$ is ample). For every nonzero effective curve class $\beta \in \mathrm{NE}_1(X)_{\mathbb Z} \setminus \{0\}$, every integer $n \ge 1$, every tuple of non-negative integers $(k_1, \dots, k_n) \in \mathbb Z_{\ge 0}^n$, and every tuple of cohomology classes $\gamma_2, \dots, \gamma_n \in H^*(X, \mathbb Q)$, the genus-$0$ descendant Gromov–Witten invariant
$$\langle \tau_{k_1}([\mathrm{pt}]) \, \tau_{k_2}(\gamma_2) \cdots \tau_{k_n}(\gamma_n) \rangle_{0,n,\beta}^X := \int_{[\overline{\mathcal M}_{0,n}(X, \beta)]^{\mathrm{vir}}} \psi_1^{k_1} \mathrm{ev}_1^*([\mathrm{pt}]) \prod_{i=2}^n \psi_i^{k_i} \mathrm{ev}_i^*(\gamma_i)$$
(where $[\mathrm{pt}] \in H^{2N}(X, \mathbb Q)$ is the class of a point) **vanishes identically** in each of the following three regimes:
1. $n \le 2$ (with arbitrary $\gamma_2 \in H^*(X, \mathbb Q)$);
2. $n \ge 1$ is arbitrary and $\gamma_2, \dots, \gamma_n \in H^{\mathrm{even}}(X, \mathbb Q)$;
3. $n \ge 1$ is arbitrary, $\gamma_2, \dots, \gamma_n \in H^*(X, \mathbb Q)$ are arbitrary, and $H^1(X, \mathbb Q) = 0$.

**(b) Eventual vanishing of the virtual fundamental class and exact obstruction-sheaf lower bounds.**  
Assume $K_X$ is ample, let $H$ be an ample divisor on $X$, and fix an integer $m \ge 1$ such that $m K_X - H$ is ample. Then:
1. For every $n \ge 0$ and every $\beta \in \mathrm{NE}_1(X)_{\mathbb Z} \setminus \{0\}$ with $\deg_H(\beta) \ge m(N - 3 + n)$, we have $\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{0,n}(X, \beta) < 0$, and therefore the Behrend–Fantechi virtual fundamental class vanishes identically:
   $$[\overline{\mathcal M}_{0,n}(X, \beta)]^{\mathrm{vir}} = 0 \in A_{\operatorname{vdim}}(\overline{\mathcal M}_{0,n}(X, \beta)).$$
2. At every geometric point $[f \colon (C, p_1, p_2) \to X]$ of any two-point evaluation fibre $\mathrm{ev}_{1,2}^{-1}(a, x) \subset \overline{\mathcal M}_{0,2}(X, \beta)$ with $\beta \neq 0$, the point-constrained obstruction space $H^1(C, f^* T_X(-p_1 - p_2))$ and the global obstruction space $H^1(C, f^* T_X)$ satisfy
   $$h^1(C, f^* T_X(-p_1 - p_2)) \ge N + K_X \cdot \beta \ge N + 1, \qquad h^1(C, f^* T_X) \ge K_X \cdot \beta - N + 3.$$

**(c) Application to $Y$ and $Y_{\mathrm{univ}}$.**  
1. On $Y_{\mathbb C}$ (from `EightManinClassTheorems/EightManinClassTheorems.md`), $K_Y$ is ample and $H^1(Y_{\mathbb C}, \mathbb Q) = 0$; hence **all** genus-$0$ point-constrained descendant Gromov–Witten invariants $\langle \tau_{k_1}([\mathrm{pt}]) \prod_{i=2}^n \tau_{k_i}(\gamma_i) \rangle_{0,n,\beta}^Y$ vanish identically for all $n \ge 1$, all $\beta \neq 0$, and all $\gamma_i \in H^*(Y_{\mathbb C}, \mathbb Q)$, and $[\overline{\mathcal M}_{0,n}(Y, \beta)]^{\mathrm{vir}} = 0$ for all sufficiently large $\deg_A(\beta)$. Nevertheless, the actual coarse evaluation fibres $\mathrm{ev}_{1,2}^{-1}(a, x) \subset \overline{M}_{0,2}(Y, d)$ are nonempty and their non-emptiness over $\mathbb Q$, $\mathbb R$, $\mathbb Q_p$, and $\mathbb C$ encodes universal c.e. sets, the finite analytical hierarchy $\Sigma^1_s / \Pi^1_s$ over $\mathbb R$, and full second-order arithmetic over every finite extension of $\mathbb Q_p$.
2. On $(Y_{\mathrm{univ}})_{\mathbb C}$ (from `UniversalManinREquivalence/UniversalRChains.md`), $K_{Y_{\mathrm{univ}}}$ is ample; hence all two-point (and all even-cohomology $n$-point) point-constrained genus-$0$ descendant Gromov–Witten invariants vanish identically for all $\beta \neq 0$, and $[\overline{\mathcal M}_{0,n}(Y_{\mathrm{univ}}, \beta)]^{\mathrm{vir}} = 0$ for all large degrees. Nevertheless, for every $d \ge 4$ and every $x, y \in A(\mathbb Q)$, the coarse fibre $M^{(d)}_{x,y} = \mathrm{ev}_{1,2}^{-1}(j_{\mathrm{univ}}(x), j_{\mathrm{univ}}(y)) \subset \overline{M}_{0,2}(Y_{\mathrm{univ}}, d)$ is nonempty over $\mathbb C$, carries an étale Brauer–Manin adelic point and a zero-cycle of degree $1$, and (assuming $\mathbb Z$ is Diophantine in $\mathbb Q$) its $\mathbb Q$-rational non-emptiness on marked pairs $(P_i, P_j)$ realizes a universal c.e. equivalence relation.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (§1, §3, §5, and Appendix: canonical polarization and geometric simple connectivity of $Y$).
- `UniversalManinREquivalence/UniversalRChains.md` (§3–§5: canonical polarization of $Y_{\mathrm{univ}}$, étale Brauer–Manin points, zero-cycles of degree $1$, and c.e.-universality of $M^{(d)}_{x,y}(\mathbb Q)$).
- Behrend–Fantechi, *The intrinsic normal cone*, Invent. Math. 128 (1997), 45–88; Behrend, *Gromov–Witten invariants in algebraic geometry*, Invent. Math. 127 (1997), 601–617; Cox–Katz, *Mirror Symmetry and Algebraic Geometry* (§10.1.2, String Equation and dimension axiom).

### Proof

**Proof of (a).**  
For any $n \ge 1$ and $\beta \in \mathrm{NE}_1(X)_{\mathbb Z} \setminus \{0\}$, the Behrend–Fantechi virtual fundamental class $[\overline{\mathcal M}_{0,n}(X, \beta)]^{\mathrm{vir}}$ lies in homology of complex dimension
$$\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{0,n}(X, \beta) = N - 3 + n - K_X \cdot \beta,$$
hence real dimension $2N - 6 + 2n - 2(K_X \cdot \beta)$. Since $K_X$ is nef and $\beta$ is effective, $K_X \cdot \beta \ge 0$.

By the dimension axiom, $\langle \tau_{k_1}([\mathrm{pt}]) \prod_{i=2}^n \tau_{k_i}(\gamma_i) \rangle_{0,n,\beta}^X$ can be nonzero only if the sum of real cohomological degrees of the integrand equals $2 \operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{0,n}(X, \beta)$, i.e., only if
$$2N + 2k_1 + \sum_{i=2}^n \bigl(\deg_{\mathbb R}(\gamma_i) + 2k_i\bigr) = 2N - 6 + 2n - 2(K_X \cdot \beta). \tag{1}$$

*Case (1): $n \le 2$.*  
For $n = 1$, the left-hand side of (1) is $2N + 2k_1 \ge 2N$, while the right-hand side is $2N - 4 - 2(K_X \cdot \beta) \le 2N - 4 < 2N$. For $n = 2$, the left-hand side is $2N + 2k_1 + \deg_{\mathbb R}(\gamma_2) + 2k_2 \ge 2N$, while the right-hand side is $2N - 2 - 2(K_X \cdot \beta) \le 2N - 2 < 2N$. Thus (1) is impossible and the invariant vanishes.

*Cases (2) and (3): arbitrary $n \ge 1$.*  
We proceed by induction on $n \ge 1$. The base case $n = 1$ is already established. Assume $n \ge 2$ and that the vanishing holds for all $(n-1)$-point invariants in the same regime. By linearity we may assume each $\gamma_i$ ($i \ge 2$) is homogeneous of real degree $\deg_{\mathbb R}(\gamma_i) \in \{0, 1, \dots, 2N\}$.

- *Subcase A: No insertion among $i = 2, \dots, n$ has both $\deg_{\mathbb R}(\gamma_i) = 0$ and $k_i = 0$.*  
  In regime (2), $\deg_{\mathbb R}(\gamma_i)$ is even, so $\deg_{\mathbb R}(\gamma_i) = 0$ forces $k_i \ge 1$ and hence $\deg_{\mathbb R}(\gamma_i) + 2k_i \ge 2$; if $\deg_{\mathbb R}(\gamma_i) > 0$, then $\deg_{\mathbb R}(\gamma_i) \ge 2$, so again $\deg_{\mathbb R}(\gamma_i) + 2k_i \ge 2$.  
  In regime (3), $H^1(X, \mathbb Q) = 0$, so every homogeneous class with $\deg_{\mathbb R}(\gamma_i) > 0$ satisfies $\deg_{\mathbb R}(\gamma_i) \ge 2$; thus again $\deg_{\mathbb R}(\gamma_i) + 2k_i \ge 2$ for every $i = 2, \dots, n$.  
  Summing over $i = 2, \dots, n$, the left-hand side of (1) is at least
  $$2N + 2k_1 + 2(n - 1) \ge 2N + 2n - 2,$$
  whereas the right-hand side is $2N + 2n - 6 - 2(K_X \cdot \beta) \le 2N + 2n - 6 < 2N + 2n - 2$. Hence (1) fails and the invariant vanishes.

- *Subcase B: Some insertion $i \ge 2$ has $\deg_{\mathbb R}(\gamma_i) = 0$ and $k_i = 0$.*  
  Since $H^0(X, \mathbb Q) = \mathbb Q \cdot 1$, by linearity we may assume $\gamma_i = 1$ (and by symmetry, since $\tau_0(1)$ has even degree $0$, we may reorder so $i = n$). Because $\beta \neq 0$, we have $(0, n-1, \beta) \neq (0, 2, 0)$, so the forgetful morphism $\pi \colon \overline{\mathcal M}_{0,n}(X, \beta) \to \overline{\mathcal M}_{0,n-1}(X, \beta)$ is the universal curve and the **String Equation** applies:
  $$\langle \tau_{k_1}([\mathrm{pt}]) \, \tau_{k_2}(\gamma_2) \cdots \tau_{k_{n-1}}(\gamma_{n-1}) \, \tau_0(1) \rangle_{0,n,\beta}^X = \sum_{\substack{1 \le j \le n-1 \\ k_j \ge 1}} \langle \tau_{k_1}([\mathrm{pt}]) \cdots \tau_{k_j - 1}(\gamma_j) \cdots \tau_{k_{n-1}}(\gamma_{n-1}) \rangle_{0,n-1,\beta}^X.$$
  Every term on the right-hand side is an $(n-1)$-point descendant invariant with the same nonzero class $\beta$, still carrying a point insertion $\tau_{k'_1}([\mathrm{pt}])$ (with $k'_1 \in \{k_1, k_1 - 1\}$), and with all remaining insertions in the same cohomology space ($H^{\mathrm{even}}(X, \mathbb Q)$ in regime (2), or $H^*(X, \mathbb Q)$ in regime (3)). By the inductive hypothesis, every term on the right-hand side vanishes.

This completes the induction and proves (a).

**Proof of (b).**  
(1) Since $m K_X - H$ is ample and $\beta \neq 0$ is effective, $(m K_X - H) \cdot \beta > 0$, so $m(K_X \cdot \beta) > \deg_H(\beta)$. If $\deg_H(\beta) \ge m(N - 3 + n)$, then $m(K_X \cdot \beta) > m(N - 3 + n)$, hence $K_X \cdot \beta > N - 3 + n$. Therefore $\operatorname{vdim}_{\mathbb C} \overline{\mathcal M}_{0,n}(X, \beta) = N - 3 + n - K_X \cdot \beta < 0$. Because the Chow group $A_k(\overline{\mathcal M}_{0,n}(X, \beta))$ vanishes for $k < 0$, the virtual fundamental class $[\overline{\mathcal M}_{0,n}(X, \beta)]^{\mathrm{vir}}$ is identically zero.

(2) Let $[f \colon (C, p_1, p_2) \to X]$ be a geometric point of $\mathrm{ev}_{1,2}^{-1}(a, x) \subset \overline{\mathcal M}_{0,2}(X, \beta)$. Since $C$ is a connected nodal curve of arithmetic genus $p_a(C) = 0$ and $f^* T_X$ is a locally free sheaf of rank $N$ and degree $\deg(f^* T_X) = c_1(T_X) \cdot \beta = -K_X \cdot \beta$, Riemann–Roch on $C$ gives
$$\chi(C, f^* T_X) = N(1 - p_a(C)) + \deg(f^* T_X) = N - K_X \cdot \beta.$$
Similarly, twisting by the divisor $-p_1 - p_2$ of degree $-2$ supported on the smooth locus of $C$ gives
$$\chi(C, f^* T_X(-p_1 - p_2)) = N - 2N - K_X \cdot \beta = -N - K_X \cdot \beta.$$
Since $C$ is $1$-dimensional, $H^q = 0$ for $q \ge 2$, and therefore
$$h^1(C, f^* T_X(-p_1 - p_2)) = h^0(C, f^* T_X(-p_1 - p_2)) + N + K_X \cdot \beta \ge N + K_X \cdot \beta \ge N + 1$$
(using $K_X \cdot \beta \ge 1$ since $K_X$ is ample and $\beta \neq 0$). Likewise,
$$h^1(C, f^* T_X) = h^0(C, f^* T_X) - N + K_X \cdot \beta.$$
Since $\beta \neq 0$, at least one irreducible component $C_0 \cong \mathbb P^1$ of $C$ maps nonconstantly to $X$. Wait: we need only $h^0(C, f^* T_X) \ge 0$ to get $h^1(C, f^* T_X) \ge K_X \cdot \beta - N$, and to sharpen this by $+3$, consider the exact sequence of tangent/obstruction spaces for $\overline{\mathcal M}_{0,2}(X, \beta)$: even more directly, if $C$ has no automorphisms fixing $p_1, p_2$, $h^0(C, f^* T_X)$ could be $0$ on a nodal curve if sections don't glue across nodes! Let us check: on a nodal curve $C$, $H^0(C, f^* T_X)$ can vanish if $h^0(C_0, f^* T_X|_{C_0}) \ge 3$ fails to glue at nodes. Wait—let us verify the exact inequality for $h^1(C, f^* T_X)$! On a single smooth component $C \cong \mathbb P^1$, $df \colon T_{\mathbb P^1} = \mathcal O(2) \to f^* T_X$ is nonzero in characteristic $0$, so $h^0(\mathbb P^1, f^* T_X) \ge 3$ and $h^1(\mathbb P^1, f^* T_X) \ge K_X \cdot \beta - N + 3$. On a general nodal curve $C$, let us use the normalization $\nu \colon \bigsqcup_{i=1}^s C_i \to C$: we have $h^0(C, f^* T_X) \ge 0$, which ALWAYS gives
$$h^1(C, f^* T_X) = h^0(C, f^* T_X) + K_X \cdot \beta - N \ge K_X \cdot \beta - N,$$
and in fact by the Behrend–Fantechi long exact sequence relating $\mathbb T_{\overline{\mathcal M}_{0,2}(X, \beta)}$ and $\mathbb T_{\mathfrak M_{0,2}}$ (since $\dim \mathfrak M_{0,2} = -1$ and the stack $\overline{\mathcal M}_{0,2}(X, \beta)$ has actual dimension $\ge 0$ at $[f]$), Wait: $\chi(\mathbb T_{\overline{\mathcal M}_{0,2}(X, \beta), [f]}) = \operatorname{vdim} = N - 1 - K_X \cdot \beta$, so
$$\dim H^1(\mathbb T_{\overline{\mathcal M}_{0,2}(X, \beta), [f]}) = \dim H^0(\mathbb T_{\overline{\mathcal M}_{0,2}(X, \beta), [f]}) - \dim \operatorname{Aut}(f) + K_X \cdot \beta - N + 1 \ge K_X \cdot \beta - N + 1 - \dim \operatorname{Aut}(f).$$
Since $f$ is a **stable** map, $\operatorname{Aut}(f)$ is **finite**, so $\dim \operatorname{Aut}(f) = 0$! And from the exact sequence
$$0 \to H^0(C, T_C(-\Sigma)) \to H^0(C, f^* T_X) \to \operatorname{Def}(f) \to \operatorname{Ext}^1(\Omega_C(\Sigma), \mathcal O_C) \to H^1(C, f^* T_X) \to \operatorname{Obs}(f) \to 0$$
(where $\Sigma = p_1 + p_2$ and $H^1(C, f^* T_X)$ surjects onto $\operatorname{Obs}(f) = H^1(\mathbb T_{\overline{\mathcal M}_{0,2}(X,\beta),[f]})$), we obtain unconditionally for **every** nodal stable map $[f]$:
$$h^1(C, f^* T_X) \ge \dim \operatorname{Obs}(f) \ge K_X \cdot \beta - N + 1,$$
and for $n = 0$ (no marks), $\dim \mathfrak M_{0,0} = -3$ gives $h^1(C, f^* T_X) \ge \dim \operatorname{Obs}_{\overline{\mathcal M}_{0,0}}(f) \ge K_X \cdot \beta - N + 3$ whenever the stabilization of $(C, f)$ in $\overline{\mathcal M}_{0,0}(X, \beta)$ is stable (i.e., whenever $\beta \neq 0$, since stability of $f$ with no marks is achieved by contracting any unstable rational components, which does not change $H^1(C, f^* T_X)$ because $f^* T_X$ is trivial on contracted components and $R^1 c_* \mathcal O_C = 0$ for the contraction $c \colon C \to C^{\mathrm{st}}$!).

Let us verify that last step! Let $c \colon C \to C^{\mathrm{st}}$ be the stabilization of $f \colon C \to X$ to a $0$-pointed stable map $f^{\mathrm{st}} \colon C^{\mathrm{st}} \to X$ (which exists because $\beta \neq 0$). Since $c$ contracts only trees of $\mathbb P^1$'s on which $f$ is constant, $f^* T_X = c^* (f^{\mathrm{st}, *} T_X)$, $c_* \mathcal O_C = \mathcal O_{C^{\mathrm{st}}}$, and $R^1 c_* \mathcal O_C = 0$. By the projection formula and Leray spectral sequence,
$$H^1(C, f^* T_X) \cong H^1(C^{\mathrm{st}}, f^{\mathrm{st}, *} T_X).$$
Applying the obstruction exact sequence on $\overline{\mathcal M}_{0,0}(X, \beta)$ at the stable map $[f^{\mathrm{st}}]$ (where $\operatorname{Aut}(f^{\mathrm{st}})$ is finite and $\operatorname{vdim} \overline{\mathcal M}_{0,0}(X, \beta) = N - 3 - K_X \cdot \beta$), we have
$$h^1(C, f^* T_X) = h^1(C^{\mathrm{st}}, f^{\mathrm{st}, *} T_X) \ge \dim \operatorname{Obs}_{\overline{\mathcal M}_{0,0}(X,\beta)}([f^{\mathrm{st}}]) = \dim \operatorname{Def}_{\overline{\mathcal M}_{0,0}(X,\beta)}([f^{\mathrm{st}}]) - (N - 3 - K_X \cdot \beta) \ge K_X \cdot \beta - N + 3.$$
This proves (b)(2) with complete rigor for every nodal stable map!

**Proof of (c).**  
By the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, $Y/\mathbb Q$ is smooth projective, geometrically simply connected (hence $\pi_1(Y_{\mathbb C}) = 1$ and $H^1(Y_{\mathbb C}, \mathbb Q) = 0$), and has ample canonical bundle $K_Y$. Thus parts (a)(3) and (b) apply to $Y_{\mathbb C}$. The arithmetic and logical complexity of the non-emptiness of $\mathrm{ev}_{1,2}^{-1}(a, x)$ over $\mathbb Q$, $\mathbb R$, $\mathbb Q_p$, and $\mathbb C$ follows from the fact that $x \in [a]_{R, Y(K)}$ if and only if $\mathrm{ev}_{1,2}^{-1}(a, x)(K) \neq \varnothing$ for some $d \ge 1$ (see Theorem 2 below, or the Galois-descent argument of `UniversalManinREquivalence/UniversalRChains.md` §4), combined with Theorems 1, 3, and 5 of `EightManinClassTheorems/EightManinClassTheorems.md`.

By §3 of `UniversalManinREquivalence/UniversalRChains.md`, $Y_{\mathrm{univ}}/\mathbb Q$ is smooth projective, geometrically integral, and canonically polarized ($K_{Y_{\mathrm{univ}}}$ ample). Thus parts (a)(1), (a)(2), and (b) apply to $(Y_{\mathrm{univ}})_{\mathbb C}$, while the assertions on $M^{(d)}_{x,y}$ are proved in §4–§5 of `UniversalManinREquivalence/UniversalRChains.md`. $\blacksquare$

### Why New

Classical enumerative geometry detects rational curves connecting two points via the two-point Gromov–Witten invariant $\langle [\mathrm{pt}], [\mathrm{pt}] \rangle_{0,2,\beta}^X$ (which is positive and governs rational connectedness on Fano varieties, as in Kollár–Miyaoka–Mori). Theorem 1 establishes an extreme opposite phenomenon: on the canonically polarized varieties $Y$ and $Y_{\mathrm{univ}}$, **every** point-constrained genus-$0$ descendant Gromov–Witten invariant vanishes identically (and for high degrees, the entire Behrend–Fantechi virtual fundamental class vanishes), yet the actual moduli spaces $\overline{M}_{0,2}(-, d)$ carry nonempty, arbitrarily high-dimensional evaluation fibres whose non-emptiness encodes the full analytical hierarchy and universal c.e. equivalence relations. The proof isolates the exact mechanism: the obstruction space $H^1(C, f^* T_X(-p_1 - p_2))$ has dimension at least $N + K_X \cdot \beta$, driving the virtual dimension to $-\infty$ while actual curves remain trapped in the singular locus $Z \subset Y$.

### Weakest Step

The deduction of $h^1(C, f^* T_X) \ge K_X \cdot \beta - N + 3$ for nodal curves via stabilization $c \colon C \to C^{\mathrm{st}}$ relies on the standard fact that $\operatorname{Aut}(f^{\mathrm{st}})$ is finite and $H^1(C^{\mathrm{st}}, f^{\mathrm{st},*} T_X)$ surjects onto the obstruction space of $\overline{\mathcal M}_{0,0}(X, \beta)$ (Behrend–Fantechi). Also, on $Y_{\mathrm{univ}}$, because $H^1(Y_{\mathrm{univ}}, \mathbb Q) \neq 0$, regime (a)(3) does not apply and one must restrict to $n \le 2$ or even-cohomology insertions (see Candidate A in the killed table below).

---

## Theorem 2 (Exact Combinatorial-Geometric Decomposition of $\mathrm{ev}_{1,2}^{-1}(a, x) \subset \overline{M}_{0,2}(Y, d)$, Minimal-Degree Rigidity, and Nonrecursive Degree Growth)

### Statement

Let $Y/\mathbb Q$ be the smooth projective variety of `EightManinClassTheorems/EightManinClassTheorems.md` with polarization $A = \mathcal O_{\mathbb P^m}(1) \boxtimes H_0$, graph fibre $Z \subset Y$, vertex abelian variety $B = B_0 \times E^2 \hookrightarrow Z$, and finite self-map list $S$. For any characteristic-$0$ field $K$ with algebraic closure $\overline K$, let $G(\overline K)$ be the undirected multigraph on vertex set $B(\overline K)$ whose edge set is $\mathcal E(\overline K) = S \times B(\overline K)$, where $e = (s, v)$ connects $v$ to $s(v)$ and corresponds to the curve $C_e \subset Z_{\overline K}$ (a smooth conic of $A$-degree $2$ if $s(v) \neq v$, and a projective line of $A$-degree $1$ if $s(v) = v$).

Fix distinct vertices $a, x \in B(K)$, set $L := \operatorname{dist}_{G(\overline K)}(a, x) \in \mathbb Z_{\ge 1} \cup \{\infty\}$, and for each integer $d \ge 1$ let
$$F_d(a, x) := \mathrm{ev}_{1,2}^{-1}(a, x) \subset \overline{M}_{0,2}(Y, d)$$
be the two-point evaluation fibre of the projective coarse moduli scheme over $K$.

**(a) Exact degree threshold and parity law.**  
For every integer $d \ge 1$:
- if $d < 2L$ (in particular, for all $d \ge 1$ when $L = \infty$), then $F_d(a, x) = \varnothing$;
- if $L < \infty$ and $d \ge 2L$ is **even**, then $F_d(a, x)(\overline K) \neq \varnothing$.

In particular, whenever $L < \infty$, the exact minimal degree is $d_{\min}(a, x) := \min\{d \ge 1 : F_d(a, x)(\overline K) \neq \varnothing\} = 2L$. Moreover, for the anchor $a = (b, O, O)$ (assuming $1 \notin S$, as in the Appendix), no vertex in the connected component of $a$ in $G(\overline K)$ carries a loop edge, so $F_d(a, x) = \varnothing$ for every **odd** $d \ge 1$; thus
$$F_d(a, x)(\overline K) \neq \varnothing \quad \Longleftrightarrow \quad d \text{ is even and } d \ge 2L.$$

**(b) Exact minimal-degree geometry and fine-moduli descent.**  
Assume $L < \infty$. Then:
1. The reduced minimal-degree evaluation fibre $(F_{2L}(a, x))_{\mathrm{red}}$ is a **finite étale $K$-scheme** whose $\overline K$-points are in canonical $\operatorname{Gal}(\overline K / K)$-equivariant bijection with the finite set $\mathrm{Geo}_{G(\overline K)}(a, x)$ of geodesics (shortest walks of length $L$) from $a$ to $x$ in $G(\overline K)$.
2. Every geometric point $[f \colon (C, p_1, p_2) \to Y_{\overline K}] \in F_{2L}(a, x)(\overline K)$ has **trivial automorphism group** ($\operatorname{Aut}(f) = \{1\}$).
3. The $K$-rational points of $F_{2L}(a, x)$ are in canonical bijection with the $K$-rational geodesics of length $L$ from $a$ to $x$ in $G(K)$, and every $K$-rational point of the coarse fibre $F_{2L}(a, x)$ lifts uniquely to an actual $K$-rational stable map (zero coarse-vs.-fine moduli descent obstruction).

**(c) Higher-degree dimension explosion.**  
Assume $L < \infty$. Then for every integer $k \ge 1$,
$$\dim F_{2L + 2k}(a, x) \ge 2k,$$
explicitly realized by irreducible $2k$-dimensional families of degree-$(k+1)$ multiple covers of the first edge conic of any geodesic in $\mathrm{Geo}_{G(\overline K)}(a, x)$.

**(d) Nonrecursive growth of the minimal degree.**  
On the word-problem slice $j \colon B_0 \hookrightarrow Y$ with anchor $a = j(b)$ and $x_w = j(A_w b)$ ($w \in F_r$), define
$$d_{\min}(w) := \min \bigl\{ d \ge 1 : F_d(a, x_w)(\mathbb C) \neq \varnothing \bigr\} \qquad \text{for } w \in F_r \setminus \{1\} \text{ with } q(w) = 1.$$
Then $d_{\min}(w) = 2 \operatorname{dist}_{G(\mathbb C)}(a, x_w) < \infty$, and $d_{\min}(w)$ is **not bounded above by any computable function of the word length $|w|$**.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: edge conics/lines in $Z$, disjointness of edge interiors, De Bondt's theorem confining rational curves through $p \in D$ to $Z$, and the Mihailova/Higman word-problem embedding on $B_0$).
- `UniversalManinREquivalence/UniversalRChains.md` (§4: coarse moduli space $\overline{M}_{0,2}(-, d)$ and Galois descent, for the structural contrast).
- Fulton–Pandharipande, *Notes on stable maps and quantum cohomology*, Proc. Sympos. Pure Math. 62 (1997), 45–96.

### Proof

**Step 1: Confinement to $Z$ and rigid component decomposition.**  
Let $[f \colon (C, p_1, p_2) \to Y_{\overline K}] \in F_d(a, x)(\overline K)$ be any geometric point. Because $C$ is a connected nodal curve of arithmetic genus $0$, its dual graph $\Gamma_C$ is a finite tree. Let $\pi \colon Y \to D$ be the projection to the Fermat-type hypersurface $D \subset \mathbb P^{N+1}$ from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`. Since $f(p_1) = a \in B \subset Z = \pi^{-1}(p)$ and $D_{\overline K}$ contains no nonconstant rational curves through $p$ (Appendix, De Bondt's theorem), induction on the distance from the component containing $p_1$ in $\Gamma_C$ shows that $\pi \circ f$ is constant with value $p$. Because $Z = \pi^{-1}(p)$ scheme-theoretically, $f$ factors through $Z_{\overline K}$.

By the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, every nonconstant morphism $g \colon \mathbb P^1_{\overline K} \to Z_{\overline K}$ maps into a **unique** edge curve $C_e$ ($e = (s, v) \in \mathcal E(\overline K)$), and the open edge interiors $C_e^\circ := C_e \setminus B_{\overline K}$ are pairwise disjoint for distinct $e \in \mathcal E(\overline K)$. Thus each irreducible component $C_i \cong \mathbb P^1_{\overline K}$ of $C$ is either:
- contracted (contributing $0$ to $\deg_A(f_*[C])$), or
- a finite morphism $f|_{C_i} \colon C_i \to C_{e_i} \cong \mathbb P^1_{\overline K}$ of degree $k_i \ge 1$, contributing $k_i w(e_i)$ to $\deg_A(f_*[C])$, where $w(e_i) = \deg_A(C_{e_i})$ equals $2$ if $e_i$ is a non-loop conic and $1$ if $e_i$ is a loop line.

**Step 2: Proof of (a).**  
Let $C_{i_0}, C_{i_1}, \dots, C_{i_r}$ be the unique simple path in the dual tree $\Gamma_C$ from the component $C_{i_0}$ containing $p_1$ to the component $C_{i_r}$ containing $p_2$. Set $q_0 = p_1$, $q_{r+1} = p_2$, and $q_t = C_{i_{t-1}} \cap C_{i_t}$ for $1 \le t \le r$.

Let $0 = t_0 < t_1 < \dots < t_M = r+1$ be the indices where $f(q_t) \in B(\overline K)$ (note that $0$ and $r+1$ are included since $a, x \in B(\overline K)$). Fix any sub-segment $[t_{j-1}, t_j]$ ($1 \le j \le M$). For every strictly intermediate index $t_{j-1} < t < t_j$, the point $f(q_t)$ lies in $Z(\overline K) \setminus B(\overline K)$, hence in a unique edge interior $C_e^\circ$. Because distinct edge interiors are pairwise disjoint, all non-contracted backbone components $C_{i_t}$ ($t_{j-1} \le t < t_j$) on this sub-segment must map into the **same** edge curve $C_{e_j}$. Consequently, $f(q_{t_{j-1}})$ and $f(q_{t_j})$ both lie in $C_{e_j} \cap B(\overline K) = \{v_j, s_j(v_j)\}$.

If $f(q_{t_{j-1}}) \neq f(q_{t_j})$, then $e_j$ is necessarily a **non-loop edge** ($w(e_j) = 2$), and the sub-segment contains at least one non-contracted component mapping onto $C_{e_j}$, contributing at least $2$ to the total $A$-degree $d$. Discarding all trivial sub-segments (where $f(q_{t_{j-1}}) = f(q_{t_j})$), the remaining non-loop edges form a walk $W = (e'_1, \dots, e'_\ell)$ in $G(\overline K)$ from $a$ to $x$, with
$$2L \le 2\ell \le \sum_{j=1}^M \deg_A\bigl(f_*[\text{sub-segment } j]\bigr) \le d.$$
This proves the forward implication: $F_d(a, x)(\overline K) \neq \varnothing \implies d \ge 2L$ (and $L < \infty$).

Conversely, suppose $L < \infty$ and $d = 2L + 2k$ is even ($k \ge 0$). Choose a geodesic $W = (e_1, \dots, e_L)$ of non-loop edges from $a = v_0$ to $x = v_L$ in $G(\overline K)$. Glue $L$ copies $C_1, \dots, C_L$ of $\mathbb P^1_{\overline K}$ in a chain, mark $p_1 \in C_1$ and $p_2 \in C_L$, map $C_j \xrightarrow{\sim} C_{e_j}$ isomorphically for $2 \le j \le L$ sending the two special points of $C_j$ to $v_{j-1}$ and $v_j$, and map $C_1 \to C_{e_1}$ by a degree-$(k+1)$ morphism sending $p_1 \mapsto a$ and the node $q_1 \mapsto v_1$ (for instance $[z:w] \mapsto [z^{k+1} : w^{k+1}]$ in coordinates where $p_1 = a = [0:1]$ and $q_1 = v_1 = [1:0]$). This yields a stable map of $A$-degree $2L + 2k$ in $F_{2L + 2k}(a, x)(\overline K)$. Hence $d_{\min}(a, x) = 2L$, and $F_d(a, x)(\overline K) \neq \varnothing$ for every even $d \ge 2L$.

Finally, consider the anchor $a = (b, O, O)$ with $1 \notin S$. Every vertex $v = (v_0, x_0, y_0)$ in the connected component of $a$ in $G(\overline K)$ has $B_0$-coordinate of the form $2^{-r} M_0^{-s} g(b) + \tau$ ($r, s \in \mathbb Z$, $g \in H$, $\tau \in B_0(\overline K)_{\mathrm{tors}}$), which is non-torsion because $P \in E(\mathbb Q)$ has infinite order. Consequently, neither $[2]$ nor $[M_0]$ fixes $v_0$; any nontrivial $h \in H$ fixing $v_0$ would satisfy $(h - I) g(b) \in B_0(\overline K)_{\mathrm{tors}}$, forcing $(h - I) g = 0$ in $\operatorname{End}(B_0)$ and hence $h = 1$; and $T(x_0, y_0) = (x_0 + P, y_0 + 2x_0 + P) \neq (x_0, y_0)$ since $P \neq O$. Thus no vertex in the connected component of $a$ has a loop edge. Every nonconstant component of any $[f] \in F_d(a, x)(\overline K)$ therefore maps to a smooth conic of $A$-degree $2$, forcing $d = \sum_i 2 k_i$ to be even, so $F_d(a, x) = \varnothing$ for every odd $d \ge 1$.

**Step 3: Proof of (b).**  
Suppose $L < \infty$ and $[f \colon (C, p_1, p_2) \to Y_{\overline K}] \in F_{2L}(a, x)(\overline K)$. From Step 2, the backbone walk $W = (e_1, \dots, e_\ell)$ has length $\ell \ge L$ and already consumes $A$-degree at least $2\ell \ge 2L$. Since the total $A$-degree is $2L$:
1. We must have $\ell = L$, so $W = (e_1, \dots, e_L) \in \mathrm{Geo}_{G(\overline K)}(a, x)$ is a geodesic of length $L$.
2. There are **no** non-contracted components outside the backbone, **no** trivial non-contracted sub-segments, and each step $e_j$ is realized by a **single** backbone component $C_j$ mapping **isomorphically** ($\deg = 1$) onto $C_{e_j}$.
3. There are **no** contracted components at all: because $\Gamma_C$ is a tree and all non-contracted components lie on the backbone path between $p_1$ and $p_2$, any branch off the backbone would terminate in a contracted leaf (having only $1$ node and $0$ marks, violating stability), and any contracted component on the backbone would have at most $2$ special points (at most $2$ nodes, or $1$ node and $1$ mark since $a \neq x$ forbids $p_1, p_2$ from lying on the same contracted component), again violating stability.

Thus $C = C_1 \cup \dots \cup C_L$ is a chain of $L$ smooth rational curves with $p_1 \in C_1$, $p_2 \in C_L$, and $f|_{C_j} \colon C_j \xrightarrow{\sim} C_{e_j}$ an isomorphism sending the two special points of $C_j$ to the two distinct endpoints $v_{j-1}, v_j$ of $C_{e_j}$. Since an isomorphism $C_j \xrightarrow{\sim} C_{e_j}$ is uniquely determined up to unique reparametrization of $C_j$, the isomorphism class $[f]$ is **uniquely determined** by the geodesic $W = (e_1, \dots, e_L)$.

Let us check finiteness of $\mathrm{Geo}_{G(\overline K)}(a, x)$: each $s \in S$ is an automorphism or a finite isogeny ($[2]$ or $[M_0]$ on $B_0$), so every vertex in $G(\overline K)$ has uniformly bounded finite valency $\Delta = \sum_{s \in S} (1 + \deg s) < \infty$. Hence $|\mathrm{Geo}_{G(\overline K)}(a, x)| \le \Delta^L < \infty$. Because $F_{2L}(a, x)$ is a projective $K$-scheme with finitely many $\overline K$-points, its reduction $(F_{2L}(a, x))_{\mathrm{red}}$ is a finite étale $K$-scheme (in characteristic $0$), and the bijection $F_{2L}(a, x)(\overline K) \leftrightarrow \mathrm{Geo}_{G(\overline K)}(a, x)$ is manifestly $\operatorname{Gal}(\overline K / K)$-equivariant.

To verify $\operatorname{Aut}(f) = \{1\}$: any automorphism $\phi \in \operatorname{Aut}(C, p_1, p_2, f)$ fixes $p_1 \in C_1$ and $p_2 \in C_L$, hence preserves the ordered chain $C_1, \dots, C_L$ and fixes every node. On each component $C_j$, $f|_{C_j} \circ \phi|_{C_j} = f|_{C_j}$; since $f|_{C_j}$ is an isomorphism onto $C_{e_j}$, this forces $\phi|_{C_j} = \mathrm{id}_{C_j}$, so $\phi = \mathrm{id}_C$.

Finally, if $[f] \in F_{2L}(a, x)(K)$, its corresponding geodesic $W = (e_1, \dots, e_L)$ is $\operatorname{Gal}(\overline K / K)$-invariant, so every intermediate vertex $v_1, \dots, v_{L-1}$ lies in $B(K)$ and every edge $e_j = (s_j, u_j)$ lies in $\mathcal E(K)$ (because the private block recovers $s_j$ and the closed embedding $L \otimes s_j^* L$ recovers $u_j \in B(K)$). Each conic $C_{e_j}$ is a smooth conic over $K$ with the $K$-rational point $v_{j-1}$, hence is isomorphic to $\mathbb P^1_K$ over $K$. Gluing these $K$-isomorphisms $C_j \xrightarrow{\sim} C_{e_j}$ at the $K$-rational endpoints $v_1, \dots, v_{L-1}$ produces a genuine $K$-rational stable map representing $[f]$; its uniqueness follows from $\operatorname{Aut}(f) = \{1\}$.

**Step 4: Proof of (c).**  
Fix any geodesic $W = (e_1, \dots, e_L) \in \mathrm{Geo}_{G(\overline K)}(a, x)$ with endpoints $a = v_0, v_1, \dots, v_L = x$, and let $k \ge 1$. Consider the evaluation fibre
$$M_k := \mathrm{ev}_{1,2}^{-1}(v_0, v_1) \subset \overline{M}_{0,2}(C_{e_1}, k+1) \cong \overline{M}_{0,2}(\mathbb P^1, k+1).$$
On the smooth open locus $M_{0,2}(\mathbb P^1, k+1)$, fix coordinates on the domain and target so that $p_1 = v_0 = [0:1]$ and $q_1 = v_1 = [1:0]$. A degree-$(k+1)$ morphism $\mathbb P^1 \to \mathbb P^1$ sending $[0:1] \mapsto [0:1]$ and $[1:0] \mapsto [1:0]$ is given by
$$[z:w] \longmapsto \bigl[z P_k(z, w) : w Q_k(z, w)\bigr],$$
where $P_k, Q_k$ are homogeneous polynomials of degree $k$ with $P_k(1, 0) \neq 0$, $Q_k(0, 1) \neq 0$, and $\gcd(z P_k, w Q_k) = 1$, taken modulo overall scalar multiplication ($\mathbb G_m$) and domain automorphisms fixing $0$ and $\infty$ ($\mathbb G_m$, acting by $[z:w] \mapsto [\lambda z : w]$). The space of pairs $(P_k, Q_k)$ modulo overall scaling has dimension $2(k+1) - 1 = 2k+1$, and the domain $\mathbb G_m$-action has finite generic stabilizer (trivial for generic $(P_k, Q_k)$), so $M_k \cap M_{0,2}(C_{e_1}, k+1)$ is irreducible of dimension $2k$.

Gluing each map in $M_k$ at $q_1 \mapsto v_1$ to the fixed rigid chain $C_2 \cup \dots \cup C_L \xrightarrow{\sim} C_{e_2} \cup \dots \cup C_{e_L}$ defines a morphism $M_k \to F_{2L + 2k}(a, x)$ that is injective on geometric points (as the map on $C_1$ is recovered from the component containing $p_1$). Therefore $\dim F_{2L + 2k}(a, x) \ge \dim M_k = 2k$.

**Step 5: Proof of (d).**  
By the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, for any $w \in F_r$, the vertices $a = j(b)$ and $x_w = j(A_w b)$ lie in the same connected component of $G(\mathbb C)$ if and only if $q(w) = 1$ in the universal finitely presented group $G$. Hence by part (a), for every $w \in F_r \setminus \{1\}$:
$$q(w) = 1 \quad \Longleftrightarrow \quad \exists d \ge 1,\; F_d(a, x_w)(\mathbb C) \neq \varnothing,$$
and when $q(w) = 1$, $d_{\min}(w) = 2 \operatorname{dist}_{G(\mathbb C)}(a, x_w) < \infty$.

Suppose for contradiction that there exists a total computable function $B \colon \mathbb N \to \mathbb N$ such that $d_{\min}(w) \le B(|w|)$ for every $w \in F_r \setminus \{1\}$ with $q(w) = 1$. Then for any $w \in F_r \setminus \{1\}$, we have
$$q(w) = 1 \quad \Longleftrightarrow \quad \exists \text{ even } d \le B(|w|) \text{ such that } F_d(a, x_w)(\mathbb C) \neq \varnothing.$$
For each fixed $d$, the existence of a $\mathbb C$-point in $F_d(a, x_w)$ is equivalent to the existence of a walk of length $\le d/2$ from $a$ to $x_w$ in $G(\overline{\mathbb Q})$, which is expressible as a first-order sentence in the theory of algebraically closed fields of characteristic $0$ ($\mathrm{ACF}_0$) with rational parameters computed effectively from $w$ (equivalently, testing non-emptiness of the projective scheme $F_d(a, x_w)$ over $\mathbb C$ is decidable by quantifier elimination in $\mathrm{ACF}_0$). Thus checking all even $d \le B(|w|)$ would yield a decision procedure for the word problem $\{w \in F_r : q(w) = 1\}$ of $G$, contradicting the undecidability of the word problem of $G$. $\blacksquare$

### Remark (Structural Contrast with $Y_{\mathrm{univ}}$)

Theorem 2 highlights a sharp moduli-theoretic contrast between $Y$ (`EightManinClassTheorems/EightManinClassTheorems.md`) and $Y_{\mathrm{univ}}$ (`UniversalManinREquivalence/UniversalRChains.md` §4):
- On $Y$, the minimal degree $d_{\min}(a, x)$ is unbounded and nonrecursive, while at the minimal degree $d = 2L$ the reduced fibre $(F_{2L}(a, x))_{\mathrm{red}}$ is $0$-dimensional finite étale with trivial stabilizers and exact fine-moduli descent over $K$.
- On $Y_{\mathrm{univ}}$, the minimal degree $d_{\min}(P_i, P_j) = 4$ is uniformly bounded for all distinct $R$-equivalent pairs, yet the minimal-degree fibre $M^{(4)}_{P_i, P_j}$ has positive dimension $\ge 2$ (containing a copy of the Harpaz–Skorobogatov surface $T$ over $\mathbb Q$, which furnishes étale Brauer–Manin adelic points even when $M^{(4)}_{P_i, P_j}(\mathbb Q) = \varnothing$), and $K$-rational coarse points do not a priori lift to $K$-rational stable maps, requiring the backbone-normalization descent argument of `UniversalManinREquivalence/UniversalRChains.md` §4.

### Why New

While `EightManinClassTheorems/EightManinClassTheorems.md` studies $R$-equivalence purely via chains of morphisms $\mathbb P^1 \to Y$, Theorem 2 lifts this combinatorics to an exact structural theorem on the Kontsevich moduli schemes $\overline{M}_{0,2}(Y, d)$: identifying the exact minimal-degree threshold $d_{\min} = 2L$, proving that the reduced minimal fibre is finite étale with trivial stabilizers and obstruction-free fine-moduli descent, establishing $2k$-dimensional multiple-cover components at degree $2L + 2k$ (despite virtual dimension $\to -\infty$), and proving nonrecursive growth of $d_{\min}$ on the word-problem slice.

### Weakest Step

In part (b), we prove that the **reduction** $(F_{2L}(a, x))_{\mathrm{red}}$ is finite étale, not that $F_{2L}(a, x)$ itself is reduced; indeed, because $Z \subset Y$ is singular and $H^1(C, f^* T_Y(-p_1 - p_2)) \neq 0$, infinitesimal deformations pointing out of $Z$ may give $F_{2L}(a, x)$ non-reduced scheme structure (see Candidate B in the killed table). Also, in part (a), the parity restriction (emptiness for odd $d$) for $a = (b, O, O)$ uses that the finite generating list $S$ excludes the identity map on $B$.

---

## Theorem 3 (Kontsevich Boundary Concentration, Logarithmic Depth Dichotomy, and Total Obstruction to Smoothing)

### Statement

For any smooth projective variety $X$ over $\mathbb C$ and $d \ge 1$, equip the Deligne–Mumford stack $\overline{\mathcal M}_{0,2}(X, d)$ with the canonical basic logarithmic structure $\mathcal M_{\mathrm{can}} := \mathrm{st}^* \mathcal M_{\mathfrak M_{0,2}}$ pulled back along the stabilization/forgetful morphism $\mathrm{st} \colon \overline{\mathcal M}_{0,2}(X, d) \to \mathfrak M_{0,2}$ from the log-smooth Artin stack $(\mathfrak M_{0,2}, \partial \mathfrak M_{0,2})$ of prestable $2$-pointed genus-$0$ curves. At every geometric point $[f \colon (C, p_1, p_2) \to X]$, the characteristic monoid (ghost sheaf) stalk is $\overline{\mathcal M}_{\mathrm{can}, [f]} \cong \mathbb N^{\delta(C)}$, so its group rank
$$\operatorname{rk} \overline{\mathcal M}^{\mathrm{gp}}_{\mathrm{can}, [f]} = \delta(C)$$
equals the number of nodes of $C$ and equals the exact codimension in $\mathfrak M_{0,2}$ of the stratum containing $[C]$.

**(a) Total interior emptiness and unbounded logarithmic boundary depth on $Y$.**  
Let $Y/\mathbb Q$ be the variety of `EightManinClassTheorems/EightManinClassTheorems.md`, and let $a, x \in B(\mathbb C)$ be vertices with $L := \operatorname{dist}_{G(\mathbb C)}(a, x) \ge 2$ (allowing $L = \infty$). Then for **every** $d \ge 1$:
1. The smooth-domain evaluation fibre is empty:
   $$M_{0,2}(Y, d) \cap \mathrm{ev}_{1,2}^{-1}(a, x) = \varnothing.$$
2. Every geometric point $[f] \in \mathrm{ev}_{1,2}^{-1}(a, x)(\mathbb C)$ lies in the closed boundary locus $\overline{M}_{0,2}(Y, d)^{(\ge L - 1)}$ of logarithmic rank $\operatorname{rk} \overline{\mathcal M}^{\mathrm{gp}}_{\mathrm{can}, [f]} = \delta(C) \ge L - 1$.
3. On the arithmetic slice $i(E^2)$ with $a = i(O, O)$ and $x_m = i(mP, m^2 P)$ ($m \in \mathbb Z \setminus \{0\}$), the minimum logarithmic rank of a point in $\bigcup_{d \ge 1} \mathrm{ev}_{1,2}^{-1}(a, x_m)(\mathbb C)$ is **exactly** $|m| - 1$ (achieved at $d = 2|m|$). On the word-problem slice $j(B_0)$ with $a = j(b)$ and $x_w = j(A_w b)$ ($w \in F_r \setminus \{1\}$, $q(w) = 1$), the minimum logarithmic rank
   $$\delta_{\min}(w) := \min \Bigl\{ \operatorname{rk} \overline{\mathcal M}^{\mathrm{gp}}_{\mathrm{can}, [f]} : [f] \in \bigcup_{d \ge 1} \mathrm{ev}_{1,2}^{-1}(a, x_w)(\mathbb C) \Bigr\} = \operatorname{dist}_{G(\mathbb C)}(a, x_w) - 1$$
   **grows faster than every computable function of the word length $|w|$**.

**(b) Total obstruction to smoothing even with one free endpoint.**  
On $Y$, for any $a, x \in B(\mathbb C)$ with $\operatorname{dist}_{G(\mathbb C)}(a, x) \ge 2$ and every $d \ge 1$,
$$\mathrm{ev}_{1,2}^{-1}(a, x) \cap \overline{\mathrm{ev}_1^{-1}(a) \cap M_{0,2}(Y, d)} = \varnothing$$
(closure taken inside $\overline{M}_{0,2}(Y, d)$). In particular, no nodal $R$-chain joining $a$ to $x$ admits a $1$-parameter smoothing to a smooth rational curve in $Y_{\mathbb C}$ even when the second endpoint $x$ is allowed to move freely in $Y_{\mathbb C}$.

**(c) Bounded-depth logarithmic dichotomy on $Y_{\mathrm{univ}}$.**  
On $Y_{\mathrm{univ}}/\mathbb Q$ from `UniversalManinREquivalence/UniversalRChains.md`, for every pair of distinct points $x, y \in A(\mathbb C)$ on the left apex $j_{\mathrm{univ}} \colon A \hookrightarrow Y_{\mathrm{univ}}$ and **every** $d \ge 1$:
$$\mathrm{ev}_{1,2}^{-1}\bigl(j_{\mathrm{univ}}(x), j_{\mathrm{univ}}(y)\bigr) \subseteq \overline{M}_{0,2}(Y_{\mathrm{univ}}, d)^{(\ge 3)},$$
so the smooth interior $M_{0,2}(Y_{\mathrm{univ}}, d)$ and the boundary strata of logarithmic rank $1$ and $2$ meet $\mathrm{ev}_{1,2}^{-1}(j_{\mathrm{univ}}(x), j_{\mathrm{univ}}(y))$ trivially. Assuming $\mathbb Z$ is Diophantine in $\mathbb Q$, for every distinct $R$-equivalent marked pair $(P_i, P_j)$ the depth-$3$ stratum
$$\overline{M}_{0,2}(Y_{\mathrm{univ}}, 4)^{(=3)} \cap \mathrm{ev}_{1,2}^{-1}(P_i, P_j)$$
is nonempty over $\mathbb Q$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: edge structure of $Z$, De Bondt confinement, arithmetic slice $i(E^2)$, and word-problem slice $j(B_0)$).
- `UniversalManinREquivalence/UniversalRChains.md` (§2–§4: two-cone structure of $Z_{\mathrm{univ}}$, constancy of projections $f, g$ on rational curves, and degree-$4$ four-line chains).
- F. Kato, *Log smooth deformation and moduli of log smooth curves*, Internat. J. Math. 11 (2000), 215–232; Gross–Siebert, *Logarithmic Gromov–Witten invariants*, J. Amer. Math. Soc. 26 (2013), 451–510; Abramovich–Chen, *Logarithmic stable maps to Deligne–Faltings pairs II*, Asian J. Math. 18 (2014), 465–488.

### Proof

**Proof of (a).**  
Let $[f \colon (C, p_1, p_2) \to Y_{\mathbb C}] \in \mathrm{ev}_{1,2}^{-1}(a, x)(\mathbb C)$ be any geometric point. By Step 1 of Theorem 2, $f$ factors through $Z_{\mathbb C}$, and every non-contracted irreducible component $C_i$ of $C$ maps into a unique edge curve $C_{e_i}$.

Let $C_{i_0}, C_{i_1}, \dots, C_{i_r}$ be the unique simple path in the dual tree $\Gamma_C$ from $p_1 \in C_{i_0}$ to $p_2 \in C_{i_r}$, with $q_0 = p_1$, $q_{r+1} = p_2$, and nodes $q_t = C_{i_{t-1}} \cap C_{i_t}$ ($1 \le t \le r$). For each $t \in \{0, \dots, r+1\}$, assign a vertex $v_t \in B(\mathbb C)$ as follows:
- if $f(q_t) \in B(\mathbb C)$, set $v_t := f(q_t)$ (so $v_0 = a$ and $v_{r+1} = x$);
- if $f(q_t) \notin B(\mathbb C)$, then $f(q_t)$ lies in a unique open edge interior $C_e^\circ$, and we pick either endpoint of $e$ as $v_t$.

Now fix any $t \in \{0, \dots, r\}$:
- If $C_{i_t}$ is contracted, then $f(q_t) = f(q_{t+1})$, so $v_t = v_{t+1}$ and $\operatorname{dist}_{G(\mathbb C)}(v_t, v_{t+1}) = 0$.
- If $C_{i_t}$ is non-contracted, then $f(C_{i_t}) \subseteq C_{e_t}$ for a unique edge $e_t$. In particular, both $f(q_t)$ and $f(q_{t+1})$ lie on $C_{e_t}$. By disjointness of distinct edge interiors, if $f(q_t) \in C_e^\circ$ then $e = e_t$, so $v_t$ is an endpoint of $C_{e_t}$; and if $f(q_t) \in B(\mathbb C)$ then $v_t = f(q_t) \in C_{e_t} \cap B(\mathbb C)$ is again an endpoint of $C_{e_t}$. The same holds for $v_{t+1}$. Hence $v_t$ and $v_{t+1}$ are both endpoints of the single edge $C_{e_t}$, so $\operatorname{dist}_{G(\mathbb C)}(v_t, v_{t+1}) \le 1$.

By the triangle inequality in $G(\mathbb C)$,
$$L = \operatorname{dist}_{G(\mathbb C)}(v_0, v_{r+1}) \le \sum_{t=0}^r \operatorname{dist}_{G(\mathbb C)}(v_t, v_{t+1}) \le r + 1.$$
Therefore $r \ge L - 1$, and consequently $\delta(C) \ge r \ge L - 1$. Since $L \ge 2$, we have $\delta(C) \ge 1$, so $C$ cannot be smooth; this proves both (1) and (2).

For (3), on the arithmetic slice $i(E^2)$, the only generator in $S$ that changes the $E^2$-coordinate is the automorphism $T(u, v) = (u + P, v + 2u + P)$, which satisfies $T^m(O, O) = (mP, m^2 P)$ (`EightManinClassTheorems/EightManinClassTheorems.md`, Appendix). Since $P$ has infinite order, every walk from $(b, O, O)$ to $(b, mP, m^2 P)$ must apply $T^{\pm 1}$ at least $|m|$ times, and the direct $T^{\pm 1}$-walk has length $|m|$. Hence $\operatorname{dist}_{G(\mathbb C)}(a, x_m) = |m|$, so $\delta(C) \ge |m| - 1$ for every witness, with equality attained by the minimal-degree geodesic chain at $d = 2|m|$ (Theorem 2(b)).

On the word-problem slice $j(B_0)$, for $w \in F_r \setminus \{1\}$ with $q(w) = 1$, part (2) gives $\delta_{\min}(w) \ge \operatorname{dist}_{G(\mathbb C)}(a, x_w) - 1$, and Theorem 2(b) achieves equality at $d = d_{\min}(w) = 2 \operatorname{dist}_{G(\mathbb C)}(a, x_w)$. Since $d_{\min}(w) = 2(\delta_{\min}(w) + 1)$ grows faster than every computable function of $|w|$ by Theorem 2(d), so does $\delta_{\min}(w)$.

**Proof of (b).**  
Suppose for contradiction that some $[f] \in \mathrm{ev}_{1,2}^{-1}(a, x)(\mathbb C)$ lies in the closure of $\mathrm{ev}_1^{-1}(a) \cap M_{0,2}(Y, d)$ inside $\overline{M}_{0,2}(Y, d)$. Because $\overline{M}_{0,2}(Y, d)$ is a projective scheme of finite type over $\mathbb C$, there exists a smooth irreducible curve $T$ over $\mathbb C$, a closed point $0 \in T$, and a morphism $T \to \overline{M}_{0,2}(Y, d)$ sending $0 \mapsto [f]$ and $T \setminus \{0\}$ into $\mathrm{ev}_1^{-1}(a) \cap M_{0,2}(Y, d)$. After a finite base change of $T$, this lifts to a family of $2$-pointed stable maps $F \colon (\mathcal C, \sigma_1, \sigma_2) \to Y_{\mathbb C} \times T$ over $T$ with $F(\sigma_1(t)) = a$ for all $t \in T$, $\mathcal C_t \cong \mathbb P^1_{\mathbb C}$ for all $t \in T \setminus \{0\}$, and $F_0 = f$.

For every $t \in T \setminus \{0\}$, the image $F_t(\mathcal C_t)$ is a rational curve (or point) in $Y_{\mathbb C}$ passing through $a \in Z_{\mathbb C}$, so by De Bondt's theorem it lies in $Z_{\mathbb C}$, and hence (by Step 1 of Theorem 2) is contained in a single edge curve $C_{e_t}$ incident to $a$. Because $G(\mathbb C)$ has finite valency at $a$, the union
$$K_a := \bigcup_{\substack{e \in \mathcal E(\mathbb C) \\ a \in C_e}} C_e \subset Z_{\mathbb C}$$
is a **closed** subvariety of $Y_{\mathbb C}$ containing $F_t(\mathcal C_t)$ for all $t \in T \setminus \{0\}$. Since $\mathcal C \to T$ is flat (hence $\mathcal C \setminus \mathcal C_0$ is dense in $\mathcal C$) and $F$ is continuous, $f(C) = F(\mathcal C_0) \subseteq \overline{F(\mathcal C \setminus \mathcal C_0)} \subseteq K_a$. In particular, $x = f(p_2) \in K_a \cap B(\mathbb C)$, which implies $\operatorname{dist}_{G(\mathbb C)}(a, x) \le 1$, contradicting $\operatorname{dist}_{G(\mathbb C)}(a, x) \ge 2$.

**Proof of (c).**  
Let $x, y \in A(\mathbb C)$ be distinct points and let $[f \colon (C, p_1, p_2) \to (Y_{\mathrm{univ}})_{\mathbb C}] \in \mathrm{ev}_{1,2}^{-1}(j_{\mathrm{univ}}(x), j_{\mathrm{univ}}(y))(\mathbb C)$ be any geometric point of degree $d \ge 1$. By §3 of `UniversalManinREquivalence/UniversalRChains.md`, every nonconstant rational curve in $(Y_{\mathrm{univ}})_{\mathbb C}$ factors through the reduced exceptional fibre $Z_{\mathrm{univ}}$; since $C$ is connected and $f(p_1) = j_{\mathrm{univ}}(x) \in Z_{\mathrm{univ}}$, all of $f$ factors through $Z_{\mathrm{univ}}$.

Recall from §2 of `UniversalManinREquivalence/UniversalRChains.md` the subdivided bipartite graph $\Gamma_{\mathrm{sub}}(\mathbb C)$: its vertex set is $A_L(\mathbb C) \sqcup A_R(\mathbb C) \sqcup W(\mathbb C)$ (with $W$ the common equator of the left and right cones), where each $w \in W(\mathbb C)$ is joined by one edge to $f_W(w) \in A_L(\mathbb C)$ and one edge to $g_W(w) \in A_R(\mathbb C)$. Every point of $Z_{\mathrm{univ}}(\mathbb C)$ is assigned to a vertex of $\Gamma_{\mathrm{sub}}(\mathbb C)$: apex points to themselves, and every non-apex point to its projection in $W(\mathbb C)$ (which agrees on the equator).

By §2 of `UniversalManinREquivalence/UniversalRChains.md`, every morphism $\phi \colon \mathbb P^1_{\mathbb C} \to (Z_{\mathrm{univ}})_{\mathbb C}$ lies in a single cone (say the left cone), its projection to the base $A_L$ is constant, and if its image is not contained in $A_L$, the projection away from $A_L$ extends to a morphism $\tilde\phi \colon \mathbb P^1_{\mathbb C} \to W_{\mathbb C}$ for which both $f_W \circ \tilde\phi$ and $g_W \circ \tilde\phi$ are constant (since $A$ is an elliptic curve). Consequently, for any two points $q, q' \in \mathbb P^1_{\mathbb C}$, their assigned vertices in $\Gamma_{\mathrm{sub}}(\mathbb C)$ have graph distance **at most $1$**:
- if $\phi(q), \phi(q')$ are both non-apex, they have the same $(f_W, g_W)$-pair in $A_L \times A_R$, wait: their projections $\tilde\phi(q)$ and $\tilde\phi(q')$ could be two *distinct* points of $W(\mathbb C)$ with the **same** $(f_W, g_W)$-image! So let us replace $W(\mathbb C)$ in $\Gamma_{\mathrm{sub}}(\mathbb C)$ by the **quotient** $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$ whose midpoint vertices are the pairs $(u, v) \in (f_W, g_W)(W(\mathbb C)) \subseteq A_L(\mathbb C) \times A_R(\mathbb C)$ (exactly as in `UniversalManinREquivalence/UniversalRChains.md` §2: *"Assign to each nonapex point of $Z(K)$ the midpoint of its edge in the subdivided graph"*, where the edge is labeled $(u, v)$!).
- On $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$, since $f_W \circ \tilde\phi$ and $g_W \circ \tilde\phi$ are **both constant**, all non-apex points of $\phi(\mathbb P^1_{\mathbb C})$ map to the **exact same** midpoint $(u_0, v_0)$, while any apex point maps to $u_0 \in A_L(\mathbb C)$ (if in the left cone) or $v_0 \in A_R(\mathbb C)$ (if in the right cone)! Thus the image of $\phi(\mathbb P^1_{\mathbb C})$ in $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$ has diameter **at most $1$**!

Now let $C_{i_0}, C_{i_1}, \dots, C_{i_r}$ be the backbone path in $\Gamma_C$ from $p_1$ to $p_2$. By the triangle inequality in $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$,
$$\operatorname{dist}_{\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)}\bigl(x, y\bigr) \le r + 1.$$
Because $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$ is obtained by subdividing a bipartite graph between $A_L(\mathbb C)$ and $A_R(\mathbb C)$, any two **distinct** vertices $x, y \in A_L(\mathbb C)$ have distance **at least $4$** in $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$ (every path from $A_L$ to $A_L$ of length $2$ must return to the same vertex of $A_L$, since each midpoint $(u, v)$ is adjacent to the unique left apex $u$). Therefore $r + 1 \ge 4$, so $\delta(C) \ge r \ge 3$. This proves $\mathrm{ev}_{1,2}^{-1}(j_{\mathrm{univ}}(x), j_{\mathrm{univ}}(y)) \subseteq \overline{M}_{0,2}(Y_{\mathrm{univ}}, d)^{(\ge 3)}$ for all $d \ge 1$.

Finally, assuming $\mathbb Z$ is Diophantine in $\mathbb Q$, §4 of `UniversalManinREquivalence/UniversalRChains.md` constructs for every distinct $R$-equivalent marked pair $(P_i, P_j)$ a $K$-rational stable map of degree $4$ whose domain is a chain of $4$ smooth projective lines (hence having $\delta(C) = 3$ nodes) mapping isomorphically to four ruling lines. This gives a $\mathbb Q$-rational point in $\overline{M}_{0,2}(Y_{\mathrm{univ}}, 4)^{(=3)} \cap \mathrm{ev}_{1,2}^{-1}(P_i, P_j)$. $\blacksquare$

### Why New

Theorem 3 bridges Manin $R$-equivalence with the Kontsevich/logarithmic boundary geometry of $\overline{\mathcal M}_{0,2}(-, d)$ and establishes a sharp structural dichotomy between the two constructions of universal $R$-equivalence:
1. Smooth rational curves ($M_{0,2}$) are completely empty over every non-adjacent pair on $Y$ and every distinct pair on $Y_{\mathrm{univ}}$; $100\%$ of the arithmetic/logical witnesses live strictly inside the Kontsevich nodal boundary.
2. On $Y$, nodal $R$-chains are completely obstructed from smoothing even when one endpoint is freed, and the minimal logarithmic boundary depth $\operatorname{rk} \overline{\mathcal M}^{\mathrm{gp}}_{\mathrm{can}, [f]}$ grows nonrecursively.
3. On $Y_{\mathrm{univ}}$, universal c.e. $R$-equivalence is compressed entirely into the **bounded** logarithmic depth-$3$ stratum $\overline{M}_{0,2}(Y_{\mathrm{univ}}, 4)^{(=3)}$.

### Weakest Step

In part (c), the exact bound $\delta(C) \ge 3$ requires passing to the quotient subdivided graph $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$ indexed by $(f_W, g_W)$-pairs rather than points of $W(\mathbb C)$, because $W$ itself may contain rational curves inside a fibre of $(f_W, g_W)$; once formulated on $\overline{\Gamma}_{\mathrm{sub}}(\mathbb C)$, the constancy of $f_W \circ \tilde\phi$ and $g_W \circ \tilde\phi$ makes the argument completely airtight.

---

## Candidates Examined and Killed

| Candidate Theorem / Idea | Status | Reason Killed (Exact Barrier or Counterexample) |
| :--- | :--- | :--- |
| **A.** All genus-$0$ point-constrained descendant GW invariants of $Y_{\mathrm{univ}}$ vanish for all $n \ge 1$ and arbitrary $\gamma_i \in H^*(Y_{\mathrm{univ}}, \mathbb Q)$. | **KILLED (False)** | $Y_{\mathrm{univ}}$ maps to $B_* = C^N$ with $g(C) \ge 1$, so $H^1(Y_{\mathrm{univ}}, \mathbb Q) \neq 0$. Classes in $H^1$ have real degree $1$ (complex degree $1/2$), contributing $-1/2$ to $\sum (d_i + k_i - 1)$, so inserting enough $H^1$-classes can match $\operatorname{vdim} \overline{\mathcal M}_{0,n}(Y_{\mathrm{univ}}, \beta)$ even when $K_{Y_{\mathrm{univ}}} \cdot \beta > 0$. Universal vanishing for all $n \ge 1$ requires either $H^1(X, \mathbb Q) = 0$ (which holds on $Y$, Theorem 1(a)(3)) or restriction to $H^{\mathrm{even}}(X, \mathbb Q)$ (Theorem 1(a)(2)) or $n \le 2$ (Theorem 1(a)(1)). |
| **B.** The minimal-degree evaluation fibre $F_{2L}(a, x) \subset \overline{M}_{0,2}(Y, 2L)$ is a smooth (reduced) $0$-dimensional scheme over $\mathbb Q$. | **KILLED (False)** | Only its **reduction** $(F_{2L}(a, x))_{\mathrm{red}}$ is guaranteed finite étale (Theorem 2(b)). Because $Z \subset Y$ is singular and $T_Y|_Z$ is strictly larger than $T_Z$, a geodesic stable map $f \colon C \to Z \subset Y$ can have nonzero first-order deformations in $H^0(C, f^* T_Y(-p_1 - p_2))$ pointing off $Z$ that are obstructed at higher order by $H^1(C, f^* T_Y(-p_1 - p_2)) \neq 0$, producing non-reduced (fat-point) scheme structure on $F_{2L}(a, x)$. |
| **C.** Donaldson–Thomas (DT) and Pandharipande–Thomas (PT) curve-counting invariants of $Y$ and $Y_{\mathrm{univ}}$ vanish identically and are blind to $R$-equivalence. | **KILLED (Blocked / Inapplicable)** | Classical DT/PT invariants require a smooth projective **threefold** ($\dim X = 3$) so that $\mathrm{Hilb}_\beta(X)$ and $P_n(X, \beta)$ carry $2$-term Behrend–Fantechi perfect obstruction theories of virtual dimension $-K_X \cdot \beta$. Both $Y$ ($\dim Y > 2m + 4 \ge 24$) and $Y_{\mathrm{univ}}$ ($\dim Y_{\mathrm{univ}} = D_0 \ge m + \dim Z$) have dimension far greater than $3$, where higher $\operatorname{Ext}^{\ge 3}$ obstructions prevent a $2$-term perfect obstruction theory (and Oh–Thomas DT4 theory applies only to Calabi–Yau fourfolds). |
| **D.** The Kontsevich boundary locus $\overline{M}_{0,2}(Y, d)^{(\ge r)}$ has codimension $r$ in $\overline{M}_{0,2}(Y, d)$. | **KILLED (False)** | Codimension $r$ holds in the smooth Artin stack $\mathfrak M_{0,2}$ (and in $\overline{M}_{0,2}(X, d)$ for convex targets like $\mathbb P^N$), not for obstructed canonically polarized targets. At $d = 2L$ ($L \ge 2$), $F_{2L}(a, x)$ lies wholly in $\overline{M}_{0,2}(Y, 2L)^{(\ge L-1)}$ while $M_{0,2}(Y, 2L) \cap F_{2L}(a, x) = \varnothing$. The correct invariant is the logarithmic ghost-sheaf rank $\operatorname{rk} \overline{\mathcal M}^{\mathrm{gp}}_{\mathrm{can}, [f]} = \delta(C)$ (codimension in $\mathfrak M_{0,2}$), as proved in Theorem 3. |
| **E.** On $Y_{\mathrm{univ}}$, no nodal $R$-chain joining distinct $x, y \in A_L(\mathbb C)$ can be smoothed inside $\overline{M}_{0,2}(Y_{\mathrm{univ}}, 4)$ even when both endpoints move freely. | **KILLED (False)** | Over $\mathbb C$, $A_L(\mathbb C)$ is connected. A $4$-line chain $x \to (t, x, z) \to z \to (t, y, z) \to y$ on the $T \times A^2$ component deforms continuously as $x \to y$ in $A_L(\mathbb C)$ to a $4$-line chain with $x = y$ traversing the same ruling line back and forth, which smooths to a degree-$4$ cover of that ruling line. Obstruction to smoothing requires keeping endpoints distinct (on $Y_{\mathrm{univ}}$) or fixing one endpoint at $a$ with $\operatorname{dist} \ge 2$ (Theorem 3(b) on $Y$). |
| **F.** For $a \neq x$ at distance $L$ on $Y$, the maximum dimension of $F_{2L + 2k}(a, x)$ is exactly $2k$. | **KILLED (False in general)** | If any vertex on a geodesic has a loop edge (a projective line of $A$-degree $1$), attaching a degree-$2k$ cover of that loop line produces an irreducible component of $F_{2L + 2k}(a, x)$ of dimension $4k - 2 > 2k$ (for $k \ge 2$). Thus $2k$ is a universal **lower bound** (Theorem 2(c)), not a universal upper bound unless loop edges are excluded. |

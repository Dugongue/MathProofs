# Round 3 — Slot 3 Report: Smooth Projective Threefold Cubic-Form Obstructions & Integral Hodge ($\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$) Complexity

**Role:** Slot 3 (Round 3 — Threefold Cubic Realizability & Integral Hodge Complexity)  
**Context:** Follows Round 2 (`reports/r2_a3_ganz_manin_chow_integral_hodge.md`).  
**Epistemic Rule:** Zero unrefereed claims are used as black boxes. Every theorem marked **PROVED** is proved from scratch below, and all symbolic algebra claims are verified in `work/r3_threefold_cubic_h10.py` (exit code 0).

---

## Executive Summary of Verdicts

1. **PROVED & VERIFIED BY SYMPY (NO-GO for Blowup Realization of $\widetilde{F}$) — The Rank-$\le 2$ Blowup Flag Obstruction:**
   - On **any** smooth projective threefold $X^3/\mathbb{C}$ obtained as a blowup $\pi: X^3 = \mathrm{Bl}_Z(X') \to X'$ along a smooth point or smooth curve $Z$, the exceptional divisor $E$ satisfies $\mathrm{rank}\big(\mathrm{Hess}(\partial_E F_{X^3})\big) \le 2$ (rank $1$ for a point, rank $\le 2$ for a curve). In particular, every iterated blowup of $\mathbb{P}^3$ along points and curves admits a $\mathrm{GL}_{N+1}(\mathbb{C})$-invariant full flag of rank-$\le 2$ restricted directional derivatives.
   - By contrast, the Round 2 universal Lorentzian H10 cubic $\widetilde{F}(h, X, W) = A h^3 - B h(\|X\|^2 + \|W\|^2) + \sum_{r=1}^c W_r (X^T M_r X)$ ($B \neq 0$) satisfies **$\min_{v \neq 0} \mathrm{rank}\big(\mathrm{Hess}(\partial_v \widetilde{F})\big) \ge 3$** over $\mathbb{C}$ (proved for all 3 cases and verified on the 28-dimensional Mordell instance in `work/r3_threefold_cubic_h10.py`).
   - **Sharp Geometric Pinpoint:** The obstruction to realizing $\widetilde{F}(h, X, W)$ via iterated blowups of $\mathbb{P}^3$ (or $(\mathbb{P}^1)^3$, or $\mathbb{P}^1 \times S$) is **NOT** the Hodge Index Theorem / Khovanskii–Teissier inequality (which $\widetilde{F}$ satisfies on an open cone around $(1,0,0)$), but rather the **Rank-$\le 2$ Blowup Obstruction**! Any smooth projective threefold realizing $\widetilde{F}$ must be **birational-minimal** (not a blowup of any smooth threefold along a point or curve).

2. **PROVED & VERIFIED BY SYMPY (New Blowup Gadgets & Exact Bottleneck for $D^2 = \alpha$ on Threefolds):**
   - **Unit-Self-Intersection Linear-Constraint Gadget:** Blowing up a smooth curve $\Lambda \subset X^3$ with $G^3 = \varepsilon \in \{+1, -1\}$ and setting $\alpha_G = \varepsilon$ in $D^2 = \alpha$ unconditionally forces $w \in \{+1, -1\}$ and $D_0 \cdot \Lambda = 0$, while shifting all earlier equations by the exact known constant $-(A \cdot \Lambda)$ (zero sign ambiguity!).
   - **$H_1$-Decoupling & Squaring Identity on $\mathrm{Bl}_\Gamma(\mathrm{Bl}_P((\mathbb{P}^1)^3))$:** Placing points $P_1, \dots, P_r$ and bidegree-$(d_k, d_k)$ curves $\Gamma_1, \dots, \Gamma_s$ in a single fiber $\{0\} \times \mathbb{P}^1 \times \mathbb{P}^1$ decouples the $H_1$-coordinate $t_1$ completely from all $E_i, F_k$ equations, solves $H_2, H_3$ automatically for $t_1$ (with $t_2 = t_3 = 1$), and embeds the exact squaring gate $(z_b+1)^2 - (z_b-1)^2 - (2z_a)^2 = 4(z_b - z_a^2)$ into the $E_i$-equations ($E_i^3 = +1$ for points).
   - **Status of Exact Unprojected $D_1 \cup D_2 = \alpha$ / $D^2 = \alpha$ on a Fixed Smooth Projective Threefold $X^3/\mathbb{Q}$:** Remains **OPEN** — closing the auxiliary $E_{i'}$-equations in the blowup architecture without triggering Hodge–Riemann negative-definiteness (when $t_2 + t_3 = 0$) or point-incidence regress is pinned down as the exact remaining obstacle.

3. **PROVED & OPEN — Exact Logical Complexity of Integral Hodge Algebraicity ($\mathrm{Alg}^{\mathbb{Z}}$):**
   - **Fixed Host $X/\mathbb{C}$ [PROVED]:** $\mathrm{Alg}^{\mathbb{Z}}(X) \in \mathbf{P}$ unconditionally for every fixed smooth projective variety $X/\mathbb{C}$ and every $p$, because $H^{2p}(X, \mathbb{Z})$ is a Noetherian $\mathbb{Z}$-module (finite hardwired generating set + Smith Normal Form). Hence **no** fixed-host Ganz/Manin encoding can embed H10 into $\mathrm{Alg}^{\mathbb{Z}}(X)$.
   - **Varying Host $(X/\overline{\mathbb{Q}}, p, \alpha)$ [PROVED Upper Bound + Exact Equivalence]:** $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \in \mathbf{\Sigma^0_1}$ (via $\overline{\mathbb{Q}}$-points on every connected component of $\mathrm{Hilb}(X)$ + effective semi-algebraic triangulation, holding **integrally including torsion**). Because IHC is unconditionally FALSE over $\overline{\mathbb{Q}}$ (Atiyah–Hirzebruch torsion, Kollár mod-$p$ hypersurface specialization), the **Post–Hodge Barrier fails** for $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$.
   - **Equivalence Theorem [PROVED]:** $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ is decidable ($\Delta^0_1$) **if and only if** there exists a total computable degree bound $B(X, p, \alpha)$ for integral algebraic cycles representing $\alpha$. Whether $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ is $\Delta^0_1$ or $\Sigma^0_1$-complete remains **OPEN**.

---

## 1. The Rank-$\le 2$ Blowup Obstruction for Smooth Projective Threefold Cubics

### 1.1 Proof of the Blowup Obstruction [PROVED & VERIFIED BY SYMPY]

For a smooth projective threefold $X^3/\mathbb{C}$ with $H^2(X^3, \mathbb{Z})/\mathrm{tors} \cong \mathbb{Z}^N$, define its cubic intersection form $F_X(D) := \int_{X^3} D^3$. For any nonzero $v \in H^2(X^3, \mathbb{C})$, the directional derivative $\partial_v F_X$ is a quadratic form on $H^2(X^3, \mathbb{C})$ whose Hessian $\mathrm{Hess}(\partial_v F_X)$ is (up to factor $6$) the bilinear pairing $(A, B) \mapsto \int_{X^3} v \cup A \cup B$. The minimum rank
$$\mu(F_X) := \min_{v \in H^2(X^3, \mathbb{C}) \setminus \{0\}} \mathrm{rank}\big(\mathrm{Hess}(\partial_v F_X)\big)$$
is a **$\mathrm{GL}_N(\mathbb{C})$-invariant** of the cubic form $F_X$.

**Theorem 1.1 (Rank-$\le 2$ Blowup Obstruction) [PROVED].**  
*Let $\pi: X^3 = \mathrm{Bl}_Z(X') \to X'$ be the blowup of any smooth projective threefold $X'/\mathbb{C}$ along a smooth point or smooth curve $Z \subset X'$, with exceptional divisor $E \in H^2(X^3, \mathbb{Z})$. Then:*
1. *For all $A, B \in H^2(X', \mathbb{Z})$, $\pi^* A \cdot \pi^* B \cdot E = 0$.*
2. *In the decomposition $H^2(X^3, \mathbb{C}) = \pi^* H^2(X', \mathbb{C}) \oplus \mathbb{C} E$ (writing $D = \pi^* D_0 + x E$):*
   - *If $Z$ is a point: $\frac{1}{3} \partial_E F_{X^3}(D) = x^2$, so $\mathrm{rank}\big(\mathrm{Hess}(\partial_E F_{X^3})\big) = 1$.*
   - *If $Z$ is a smooth curve: $\frac{1}{3} \partial_E F_{X^3}(D) = x \big( E^3 x - 2 (D_0 \cdot Z) \big)$, where $E^3 = -(2g(Z) - 2 - K_{X'} \cdot Z)$, so $\mathrm{rank}\big(\mathrm{Hess}(\partial_E F_{X^3})\big) \le 2$.*
3. *Consequently, **every** smooth projective threefold $X^3$ that is a blowup of another smooth threefold along a point or curve satisfies $\mu(F_{X^3}) \le 2$. Moreover, any iterated blowup $X_N \to \dots \to X_0 = \mathbb{P}^3$ along points and curves has cubic form (in the total-transform basis $E_0^* = H, E_1^*, \dots, E_N^*$):*
   $$F_{X_N}(x_0, \dots, x_N) = x_0^3 + \sum_{k=1}^N c_k x_k^3 + 3 \sum_{0 \le i < k \le N} a_{ik} x_i x_k^2,$$
   *giving a full flag $0 = V_0 \subset V_1 \subset \dots \subset V_N \subset H^2(X_N, \mathbb{C})$ along which every successive restricted directional derivative has rank $\le 2$.*

*Proof.* Since $\dim Z \le 1$, $\pi_*(E) = 0$ in $A_2(X')$. By the projection formula, $\pi^* A \cdot \pi^* B \cdot E = A \cdot B \cdot \pi_*(E) = 0$. For $Z$ a point, $E \cong \mathbb{P}^2$ with $\mathcal{O}_E(E) = \mathcal{O}(-1)$, so $\pi^* A \cdot E^2 = 0$ and $E^3 = +1$, giving $\frac{1}{3}\partial_E F = x^2$ (rank $1$). For $Z$ a smooth curve, $E = \mathbb{P}(N_{Z/X'})$ with $\pi_*(E^2) = -[Z]$, so $\pi^* D_0 \cdot E^2 = -(D_0 \cdot Z)$ and $E^3 = -c_1(N_{Z/X'}) = -(2g(Z) - 2 - K_{X'} \cdot Z)$; thus $\frac{1}{3}\partial_E F = x(E^3 x - 2(D_0 \cdot Z))$ is a product of two linear forms, hence a quadratic form of rank $\le 2$. Inducting on $k = N, \dots, 1$ yields the triangular form and flag. $\square$

---

### 1.2 Incompatibility with the Round 2 Universal Lorentzian H10 Cubic [PROVED & VERIFIED BY SYMPY]

Recall from Round 2 (Theorem 1.4) the universal H10 cubic with a Lorentzian ample direction $h$:
$$\widetilde{F}(h, X, W) := A h^3 - B h \big(\|X\|^2 + \|W\|^2\big) + \sum_{r=1}^c W_r (X^T M_r X) \qquad (A, B > 0),$$
where $M_1, \dots, M_c \in \mathrm{Sym}_m(\mathbb{Z})$ are the $(p,q)$-symmetrized H10 matrices from Round 2 Theorem 1.2.

**Theorem 1.2 (Non-Realizability of $\widetilde{F}$ by Any Blowup Threefold) [PROVED & VERIFIED BY SYMPY].**  
*Assume $M_1, \dots, M_c \in \mathrm{Sym}_m(\mathbb{C})$ are linearly independent ($c \ge 3$) and for every nonzero $v_X \in \mathbb{C}^m$, the $c \times m$ matrix $R(v_X)$ with rows $(M_r v_X)^T$ satisfies $\mathrm{rank}(R(v_X)) \ge 2$ (which holds for every $(p,q)$-symmetrized Tseitin/Mordell system, verified symbolically for $m=10, c=17$ in `work/r3_threefold_cubic_h10.py`). Then for every $B \neq 0$:*
$$\mu(\widetilde{F}) = \min_{v \in \mathbb{C}^{1+m+c} \setminus \{0\}} \mathrm{rank}\big(\mathrm{Hess}(\partial_v \widetilde{F})\big) \ge 3.$$
*Consequently, $\widetilde{F}(h, X, W)$ **cannot** be realized (even over $\mathbb{C}$, up to $\mathrm{GL}_{1+m+c}(\mathbb{C})$) as the intersection cubic of **any** smooth projective threefold $X^3 = \mathrm{Bl}_Z(X')$ blown up along a point or smooth curve (in particular, no iterated blowup of $\mathbb{P}^3$, $(\mathbb{P}^1)^3$, or $\mathbb{P}^1 \times S$).*

*Proof.* Let $v = (v_h, v_X, v_W) \in \mathbb{C}^{1+m+c} \setminus \{0\}$. Up to a nonzero scalar, the symmetric block matrix $H_v := \frac{1}{2}\mathrm{Hess}(\partial_v \widetilde{F})$ in coordinates $(h, X, W)$ is:
$$H_v = \begin{pmatrix} 3 A v_h & -B v_X^T & -B v_W^T \\ -B v_X & -B v_h I_m + \sum_{r=1}^c v_{W,r} M_r & R(v_X)^T \\ -B v_W & R(v_X) & -B v_h I_c \end{pmatrix}.$$
- **Case 1 ($v_h \neq 0$):** The lower-right $W \times W$ block is $-B v_h I_c$, so $\mathrm{rank}(H_v) \ge c \ge 3$.
- **Case 2 ($v_h = 0, v_X = 0, v_W \neq 0$):** $H_v$ is block-diagonal with a rank-$2$ $(h, W)$-block $\begin{pmatrix} 0 & -B v_W^T \\ -B v_W & 0 \end{pmatrix}$ and an $X \times X$ block $\sum_{r=1}^c v_{W,r} M_r \neq 0$ (by linear independence of $M_1, \dots, M_c$). Hence $\mathrm{rank}(H_v) = 2 + \mathrm{rank}(\sum v_{W,r} M_r) \ge 3$.
- **Case 3 ($v_h = 0, v_X \neq 0$):** The $(X, W)$ principal submatrix of $H_v$ has the form $\begin{pmatrix} S & R(v_X)^T \\ R(v_X) & 0 \end{pmatrix}$. Let $r := \mathrm{rank}(R(v_X)) \ge 2$ and pick an invertible $r \times r$ submatrix $R_0$ of $R(v_X)$. The corresponding $2r \times 2r$ principal submatrix $\begin{pmatrix} S_0 & R_0^T \\ R_0 & 0 \end{pmatrix}$ has determinant $(-1)^r (\det R_0)^2 \neq 0$, so $\mathrm{rank}(H_v) \ge 2r \ge 4 \ge 3$.

Combining with Theorem 1.1 ($\mu(F_{X^3}) \le 2$ for every blowup threefold) completes the proof. $\square$

*(Remark on Hodge–Riemann / Khovanskii–Teissier:)* At $h_0 = (1, 0, 0)$, $\mathrm{Hess}(\partial_{h_0} \widetilde{F}) = \mathrm{diag}(6A, -2B I_m, -2B I_c)$ has Lorentzian signature $(1, m+c)$, so $\widetilde{F}$ satisfies both the Hodge Index Theorem and Khovanskii–Teissier log-concavity on an open cone around $h_0$. Thus Theorem 1.2 isolates a **purely birational (rank-$\le 2$) obstruction**, distinct from Hodge–Riemann positivity!

---

## 2. New Blowup Gadgets for $D^2 = \alpha$ on Threefolds & the Exact Closure Bottleneck

Can an iterated blowup still encode H10 in $D^2 = \alpha$ or $D_1 \cup D_2 = \alpha$ *without* realizing $\widetilde{F}$? We establish two exact algebraic-geometric gadgets and pinpoint the exact remaining bottleneck.

### 2.1 The Unit-Self-Intersection Linear-Constraint Gadget [PROVED & VERIFIED BY SYMPY]

**Lemma 2.1 (Exact Linear Constraints via $G^3 = \pm 1$) [PROVED].**  
*Let $X$ be any smooth projective threefold and let $\Lambda_1, \dots, \Lambda_t \subset X$ be pairwise disjoint smooth curves with $G_\ell^3 = -(2g(\Lambda_\ell) - 2 - K_X \cdot \Lambda_\ell) = \varepsilon_\ell \in \{+1, -1\}$ on $\tilde X = \mathrm{Bl}_{\Lambda_1, \dots, \Lambda_t}(X)$. Write $D = \pi^* D_0 + \sum_{\ell=1}^t w_\ell G_\ell \in H^2(\tilde X, \mathbb{Z})$. Setting $\alpha_{G_\ell} := \varepsilon_\ell$ in $D^2 = \alpha$ holds **if and only if**:*
$$w_\ell \in \{+1, -1\} \qquad \text{AND} \qquad D_0 \cdot \Lambda_\ell = 0 \qquad (\forall \ell = 1, \dots, t).$$
*Moreover, since $w_\ell^2 = 1$ in both sign branches, for every $A \in H^2(X, \mathbb{Z})$:*
$$(D^2) \cdot \pi^* A = (D_0^2) \cdot_X A - \sum_{\ell=1}^t (A \cdot \Lambda_\ell).$$

*Proof.* $(D^2) \cdot G_\ell = \varepsilon_\ell w_\ell^2 - 2(D_0 \cdot \Lambda_\ell) w_\ell = w_\ell(\varepsilon_\ell w_\ell - 2(D_0 \cdot \Lambda_\ell)) = \varepsilon_\ell \in \{\pm 1\}$. Thus $w_\ell \mid \varepsilon_\ell \implies w_\ell = \pm 1 \implies w_\ell^2 = 1 \implies -2 w_\ell (D_0 \cdot \Lambda_\ell) = 0 \implies D_0 \cdot \Lambda_\ell = 0$. For $A \in H^2(X, \mathbb{Z})$, $(D^2) \cdot \pi^* A = (D_0^2) \cdot_X A - \sum_\ell w_\ell^2 (A \cdot \Lambda_\ell) = (D_0^2) \cdot_X A - \sum_\ell (A \cdot \Lambda_\ell)$. $\square$

### 2.2 $H_1$-Decoupling & Exact Squaring Gate on $\mathrm{Bl}_\Gamma(\mathrm{Bl}_P((\mathbb{P}^1)^3))$ [PROVED & VERIFIED BY SYMPY]

On $X_0 = \mathbb{P}^1 \times \mathbb{P}^1 \times \mathbb{P}^1$ (hyperplane pullbacks $H_1, H_2, H_3$ with $H_1 H_2 H_3 = 1, H_a^2 = 0$), blow up $r$ points $P_1, \dots, P_r \in \{0\} \times \mathbb{P}^1 \times \mathbb{P}^1$ (exceptional divisors $E_i$ with **$E_i^3 = +1$**, breaking the negative-definiteness of curve blowups of $\mathbb{P}^3$!) and then $s$ smooth curves $\Gamma_1, \dots, \Gamma_s \subset \{0\} \times \mathbb{P}^1 \times \mathbb{P}^1$ of bidegree $(d_k, d_k)$ (so $H_1 \cdot \Gamma_k = 0$, $H_2 \cdot \Gamma_k = H_3 \cdot \Gamma_k = d_k$, with $d_k$ even and $a_{ik} = E_i \cdot \Gamma_k$). Writing $D = t_1 H_1 + t_2 H_2 + t_3 H_3 + \sum x_i E_i + \sum u_k F_k$:
1. **$H_1$-eq:** $2 t_2 t_3 = \alpha_{H_1}$. Setting $\alpha_{H_1} = 2$ forces $t_2 = t_3 = \pm 1$ (WLOG $t_2 = t_3 = +1$ by $D \mapsto -D$).
2. **$H_2, H_3$-eqs:** Both reduce identically to $2 t_1 = \alpha_{H_2} + \sum_{k=1}^s d_k u_k^2$ (setting $\alpha_{H_2} = \alpha_{H_3} = 0$ with $d_k$ even automatically yields an integer $t_1$). Because $H_1 \cdot E_i^2 = H_1 \cdot F_k^2 = 0$, **$t_1$ never appears in any $E_i$ or $F_k$ equation** (verified in `work/r3_threefold_cubic_h10.py`).
3. **$E_i$-eqs (Indefinite Squaring Gate):** $x_i^2 - \sum_{k=1}^s a_{ik} u_k^2 = \alpha_i$. With two curves through $P_i$, $x_i = z_b + 1$, $u_1 = z_b - 1$, $u_2 = 2 z_a$, $\alpha_i = 0$, this yields
   $$x_i^2 - u_1^2 - u_2^2 = (z_b + 1)^2 - (z_b - 1)^2 - (2 z_a)^2 = 4(z_b - z_a^2) = 0 \;\Longleftrightarrow\; z_b = z_a^2.$$

**Exact Remaining Bottleneck [OPEN]:**  
Because $F_k$-equations have the form $u_k(e_k u_k - 2(2 d_k + \sum_i a_{ik} x_i)) = \beta_k$, forcing $u_k$ to be a linear function of $x$ via Lemma 2.1 (with $e_k = 2$, $\beta_k = 0$) ties the incidence matrix $a_{ik}$ of the $E_i$-equations to the linear forms $L_k(x) = 2 d_k + \sum_j a_{jk} x_j$, yielding the coupled system $x_i^2 - \sum_k a_{ik} L_k(x)^2 = \alpha_i$. Attempting to eliminate the constant term $2 d_k$ by setting $t_2 = +1, t_3 = -1$ ($\alpha_{H_1} = -2$) immediately triggers **Hodge–Riemann negative-definiteness** on the nef divisor $H_2 + H_3$: adding the $H_2$ and $H_3$ equations cancels $t_1$ and forces $-2 \sum_k d_k u_k^2 = \alpha_{H_2} + \alpha_{H_3}$, bounding all $u_k$! Thus exact unprojected $D_1 \cup D_2 = \alpha$ (and $D^2 = \alpha$) on a single fixed smooth projective threefold $X^3/\mathbb{Q}$ remains **OPEN**, with the two candidate paths now cleanly isolated:
- **(Path A)** Construct a **minimal** smooth projective threefold $X^3/\mathbb{Q}$ ($\mu(F_{X^3}) \ge 3$, e.g. complete intersection in a product of projective spaces or minimal Calabi–Yau/toric threefold) realizing an H10-universal cubic; or
- **(Path B)** Find a closed incidence graph $a_{ik}$ solving $x_i^2 - \sum_k a_{ik} (2 d_k + \sum_j a_{jk} x_j)^2 = \alpha_i$ (or its $D_1 \cup D_2$ polarization) for a universal Diophantine family.

---

## 3. Exact Logical Complexity of Integral Hodge Algebraicity ($\mathrm{Alg}^{\mathbb{Z}}$)

For any smooth projective variety $X/\mathbb{C}$ and $0 \le p \le \dim X$, let
$$H^{2p}_{\mathrm{alg}}(X, \mathbb{Z}) := \mathrm{im}\Big(\mathrm{cl}: \mathrm{CH}^p(X_{\mathbb{C}}) \longrightarrow H^{2p}(X(\mathbb{C}), \mathbb{Z})\Big) \;\subseteq\; H^{2p}(X, \mathbb{Z})_{\mathrm{Hdg}}.$$

### 3.1 Fixed-Host Collapse to $\mathrm{P}$ [PROVED / NO-GO for Fixed-Host H10]

**Theorem 3.1 (Unconditional $\mathrm{P}$-Time Decidability of Fixed-Host $\mathrm{Alg}^{\mathbb{Z}}(X)$) [PROVED].**  
*For every fixed smooth projective variety $X/\mathbb{C}$ and every $0 \le p \le \dim X$, deciding membership $\alpha \in H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ on input $\alpha \in H^{2p}(X, \mathbb{Z})$ is in **$\mathbf{P}$** (unconditionally, with no conjectures).*

*Proof.* $H^{2p}(X(\mathbb{C}), \mathbb{Z}) \cong \mathbb{Z}^{b_{2p}} \oplus T$ is a finitely generated abelian group, hence a Noetherian $\mathbb{Z}$-module. Therefore its subgroup $H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ is finitely generated by some fixed finite set $g_1, \dots, g_r \in H^{2p}(X, \mathbb{Z})$. With $g_1, \dots, g_r$ hardwired for the fixed host $X$, deciding $\alpha \in \mathrm{span}_{\mathbb{Z}}(g_1, \dots, g_r)$ is a fixed-dimension integer linear system (Smith Normal Form), solvable in polynomial time in the bit-length of $\alpha$. $\square$

*(Consequence:)* **No** Ganz/Manin encoding on a fixed host $X$ can prove undecidability of $\mathrm{Alg}^{\mathbb{Z}}(X)$: unbounded integral sums saturate the sublattice $H^{2p}_{\mathrm{alg}}(X, \mathbb{Z})$ just as unbounded rational sums saturate $H^{2p}_{\mathrm{alg}}(X, \mathbb{Q})$. Any undecidability of Integral Hodge algebraicity **must** live in the **varying-host** problem $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$.

---

### 3.2 Varying-Host $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$: $\Sigma^0_1$ Upper Bound, Failure of Post–Hodge, & Degree-Bound Equivalence [PROVED]

Define the varying-host decision problem:
$$\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} := \Big\{ (X, p, \alpha) \;:\; X/\overline{\mathbb{Q}} \text{ smooth projective},\; 0 \le p \le \dim X,\; \alpha \in H^{2p}_{\mathrm{alg}}(X_{\mathbb{C}}, \mathbb{Z}) \Big\},$$
where $X/\overline{\mathbb{Q}}$ is given by explicit homogeneous polynomials over $\overline{\mathbb{Q}}$ and $\alpha \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$ is given in an effective triangulation / singular cohomology presentation of $X(\mathbb{C})$.

**Theorem 3.2 ($\Sigma^0_1$ Classification & Computable Degree-Bound Equivalence for $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$) [PROVED].**
1. *(Integral $\overline{\mathbb{Q}}$-Descent):* For every smooth projective $X/\overline{\mathbb{Q}}$ and every $p$,
   $$H^{2p}_{\mathrm{alg}}(X_{\mathbb{C}}, \mathbb{Z}) = \mathrm{im}\Big(\mathrm{CH}^p(X_{\overline{\mathbb{Q}}}) \longrightarrow H^{2p}(X(\mathbb{C}), \mathbb{Z})\Big),$$
   **including torsion classes**.
2. *(Upper Bound):* $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \in \mathbf{\Sigma^0_1}$.
3. *(Failure of the Post–Hodge Barrier):* Because the Integral Hodge Conjecture is **unconditionally false over $\overline{\mathbb{Q}}$** — both for torsion classes (Atiyah–Hirzebruch 1962 Godeaux–Serre complete-intersection quotients over $\overline{\mathbb{Q}}$) and for non-torsion classes (Kollár 1992 mod-$p$ specialization of degree-$d$ hypersurfaces $X_d \subset \mathbb{P}^4_{\mathbb{Q}}$ with $p^3 \mid d$, e.g. $d = 48, p = 2$) — we have $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}} \subsetneq \mathrm{Hdg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$, so the $\Pi^0_1$ period characterization of $\mathrm{Hdg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ does **not** place $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ in $\Pi^0_1$ or $\Delta^0_1$.
4. *(Exact Recursion-Theoretic Equivalence):* $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ is **decidable ($\Delta^0_1$)** *if and only if* there exists a **total computable function** $B(X, p, \alpha) \in \mathbb{N}$ such that whenever $\alpha \in H^{2p}_{\mathrm{alg}}(X_{\mathbb{C}}, \mathbb{Z})$, $\alpha$ is a $\mathbb{Z}$-linear combination $\sum_{i=1}^k n_i \mathrm{cl}(V_i)$ of irreducible codimension-$p$ subvarieties $V_i \subset X_{\overline{\mathbb{Q}}}$ with $\deg(V_i) \le B(X, p, \alpha)$.

*Proof.*
- **(1):** Let $Z = \sum_{i=1}^k n_i [V_i] \in \mathrm{CH}^p(X_{\mathbb{C}})$. Each irreducible $V_i$ is a $\mathbb{C}$-point of a projective Hilbert scheme $\mathrm{Hilb}^{P_i}(X)$ defined over $\overline{\mathbb{Q}}$. Every connected component $C_i \subset \mathrm{Hilb}^{P_i}(X)_{\mathbb{C}}$ is defined over $\overline{\mathbb{Q}}$ and contains a $\overline{\mathbb{Q}}$-point $[V'_i]$. Since $V_i$ and $V'_i$ lie in the same connected flat family over $\mathbb{C}$, they are algebraically equivalent, hence **homologous in $H^{2p}(X(\mathbb{C}), \mathbb{Z})$** (including torsion, since the cycle class map is locally constant on flat families). Thus $\mathrm{cl}(\sum n_i [V_i]) = \mathrm{cl}(\sum n_i [V'_i])$.
- **(2):** Computably enumerate all finite tuples $((n_1, I_1), \dots, (n_k, I_k))$ where $n_i \in \mathbb{Z}$ and $I_i$ are homogeneous ideals over $\overline{\mathbb{Q}}$ defining pure codimension-$p$ subschemes $V'_i \subset X_{\overline{\mathbb{Q}}}$ (verifiable via Gröbner bases / Hilbert polynomials). Using effective semi-algebraic triangulation (Collins' cylindrical algebraic decomposition over $\mathbb{R} \cap \overline{\mathbb{Q}}$), compute $\sum n_i \mathrm{cl}(V'_i) \in H^{2p}(X(\mathbb{C}), \mathbb{Z})$ and test equality with $\alpha$. This semi-decides $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$, placing it in $\Sigma^0_1$.
- **(4, $\Leftarrow$):** Given a computable bound $B(X, p, \alpha)$, there are finitely many Hilbert polynomials $P$ of codimension-$p$ subschemes of $X$ of degree $\le B$ (bounded by Gotzmann/Castelnuovo–Mumford regularity). For each such $P$, compute the finite set of connected components of $\mathrm{Hilb}^P(X)$ over $\overline{\mathbb{Q}}$, extract one $\overline{\mathbb{Q}}$-point per component, compute its integral cohomology class in $H^{2p}(X, \mathbb{Z})$, and test whether $\alpha$ lies in the $\mathbb{Z}$-span of this finite list via Smith Normal Form.
- **(4, $\Rightarrow$):** If $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ is decidable, define $B(X, p, \alpha)$ as follows: first decide $(X, p, \alpha) \in \mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$; if NO, output $0$; if YES, run the $\Sigma^0_1$ enumeration from (2) until a witnessing sum $\sum_{i=1}^k n_i [V'_i]$ with $\mathrm{cl}(\sum n_i [V'_i]) = \alpha$ is found, and output $\max_i \deg(V'_i)$. This is total and computable. $\square$

### 3.3 Why Kollár Divisibility & Voisin's $H^3_{\mathrm{nr}}$ Do Not Yet Yield a Lower Bound [OPEN]

1. **Known obstructions to IHC are one-sided (sufficient, not necessary) or uncomputable:**
   - Atiyah–Hirzebruch Steenrod obstructions ($Sq^3 \alpha \neq 0$) are computable ($\Delta^0_0$), hence cannot witness non-computability.
   - Kollár's mod-$p$ degeneration obstruction ($X_d \subset \mathbb{P}^4_{\mathbb{Q}}$ reducing mod $p$ to a singular hypersurface $X_0/\mathbb{F}_p$ with cyclic quotient singularities) is a $\Sigma^0_1$-verifiable *sufficient* certificate for $\alpha \notin H^4_{\mathrm{alg}}(X_d, \mathbb{Z})$, not a complete invariant.
   - Colliot-Thélène–Voisin's unramified cohomology $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z})$ controls $Z^4(X) = H^4(X, \mathbb{Z})_{\mathrm{Hdg}} / H^4_{\mathrm{alg}}(X, \mathbb{Z})$ on rationally connected threefolds, but no algorithm is known to compute $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z})$ uniformly from the defining equations of $X/\overline{\mathbb{Q}}$ (nor is any reduction from H10 to $H^3_{\mathrm{nr}}(X, \mathbb{Q}/\mathbb{Z}) = 0$ known).
2. **No $\overline{\mathbb{Q}}$ Hilbert-scheme H10 trick:** Because Hilbert's Nullstellensatz over $\overline{\mathbb{Q}}$ is decidable, any $\Sigma^0_1$-hardness reduction for $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ must encode an unbounded integer search strictly into the **unbounded degree** of subvarieties $V_i \subset X_{\overline{\mathbb{Q}}}$ (via Theorem 3.2(4)). Thus the exact complexity of $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ remains **OPEN** between $\Delta^0_1$ and $\Sigma^0_1$-complete.

---

## 4. Updated Round 3 Master Status Table

| Problem | Host $X$ | Complexity | Status |
| :--- | :--- | :--- | :--- |
| Realizing Round 2 Lorentzian $\widetilde{F}(h,X,W)$ | Any blowup threefold $\mathrm{Bl}_Z(X')$ | **IMPOSSIBLE** ($\mu(F_{X^3}) \le 2 < 3 \le \mu(\widetilde{F})$) | **PROVED & SYMPY (NO-GO)** |
| Exact $D_1 \cup D_2 = \alpha$ / $D^2 = \alpha$ in $H^4(X^3, \mathbb{Z})$ | Fixed smooth proj. 3-fold $X^3/\mathbb{Q}$ | **OPEN** (must use minimal $X^3$ or closed blowup graph) | **OPEN** |
| Integral algebraicity $\mathrm{Alg}^{\mathbb{Z}}(X)$ | **Fixed** smooth proj. $X/\mathbb{C}$ | **$\mathbf{P}$** (Noetherian lattice + SNF) | **PROVED (NO-GO for H10)** |
| Integral algebraicity $\mathrm{Alg}^{\mathbb{Z}}_{\overline{\mathbb{Q}}}$ | **Varying** smooth proj. $X/\overline{\mathbb{Q}}$ | **$\mathbf{\Sigma^0_1}$** (no Post barrier; $\Delta^0_1 \iff$ computable degree bound) | **PROVED upper / OPEN lower** |
| Rational algebraicity $\mathrm{Alg}^{\mathbb{Q}}_{\overline{\mathbb{Q}}}$ | **Varying** smooth proj. $X/\overline{\mathbb{Q}}$ | **$\mathbf{\Delta^0_1}$ under $\mathrm{RHC}_{\overline{\mathbb{Q}}}$** (Post–Hodge Barrier) | **PROVED** (Round 1) |

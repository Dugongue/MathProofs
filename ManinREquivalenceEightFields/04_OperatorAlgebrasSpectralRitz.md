# Crossover Theorems: Manin $R$-Equivalence, Operator Algebras, Spectral Theory, and Buffered Ritz Guarantees

We present three self-contained theorems connecting the smooth projective canonically polarized variety $Y/\mathbb Q$ with universal Manin $R$-equivalence (`EightManinClassTheorems/EightManinClassTheorems.md`) to groupoid $C^*$-algebras, Koopman spectral theory, sharp buffered Ritz guarantees (`BufferedRitzGuarantees/Peripheral.md`), and discrete graph Laplacians.

Throughout, $Y/\mathbb Q$ is the smooth projective geometrically simply connected variety with ample canonical bundle, rational anchor $a = (b, O, O) \in Z(\mathbb Q) \subset Y(\mathbb Q)$, elliptic curve $E : y^2 = x^3 - 2$ with infinite-order point $P = (3,5)$, arithmetic slice $i : E^2 \hookrightarrow Y$, word-problem slice $j : B_0 = E^8 \hookrightarrow Y$, and graph fibre $Z \subset Y$ with vertex subvariety $B = B_0 \times E^2$ from the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`.

---

## Theorem 1. Exact $K$-Theory, Tracial Range, and Amenability Dichotomy for the Real Manin $R$-Equivalence Groupoid $C^*$-Algebras

### Statement
Let $R_Y(\mathbb R) \subseteq Y(\mathbb R) \times Y(\mathbb R)$ be Manin $R$-equivalence on $Y(\mathbb R)$.

1. **(Arithmetic slice)** The restriction $R_{\mathrm{arith}} := R_Y(\mathbb R) \cap (i(E^2(\mathbb R)) \times i(E^2(\mathbb R)))$ is the orbit equivalence relation of a free, minimal, uniquely ergodic $\mathbb Z$-action on $E^2(\mathbb R) \cong \mathbb T^2$. Endowed with its canonical étale groupoid topology, the resulting locally compact Hausdorff étale groupoid $\mathcal G_{\mathrm{arith}}$ satisfies $C^*(\mathcal G_{\mathrm{arith}}) \cong C^*_r(\mathcal G_{\mathrm{arith}})$, and this $C^*$-algebra $\mathcal A_{\mathrm{arith}}$ is **unital, separable, simple, nuclear**, with a **unique tracial state** $\tau$, exact $K$-groups
   $$K_0(\mathcal A_{\mathrm{arith}}) \cong \mathbb Z^3, \qquad K_1(\mathcal A_{\mathrm{arith}}) \cong \mathbb Z^3 \oplus \mathbb Z/2\mathbb Z,$$
   and exact tracial range
   $$\tau_*\bigl(K_0(\mathcal A_{\mathrm{arith}})\bigr) = \mathbb Z + \mathbb Z\theta \subset \mathbb R,$$
   where $\theta \in (0, \tfrac12) \setminus \mathbb Q$ is the normalized real elliptic logarithm of $P = (3,5)$:
   $$\theta = \frac{1}{\Omega_{\mathbb R}} \int_3^\infty \frac{dx}{2\sqrt{x^3-2}}, \qquad \Omega_{\mathbb R} = \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3-2}}.$$
   In particular, the $2$-torsion in $K_1(\mathcal A_{\mathrm{arith}})$ records the quadratic shear coefficient $2$ in $(n+1)^2 = n^2 + 2n + 1$, and $\tau_*(K_0(\mathcal A_{\mathrm{arith}}))$ recovers $\theta$ (up to $\mathrm{GL}_2(\mathbb Z)$-equivalence) as an isomorphism invariant of $\mathcal A_{\mathrm{arith}}$.

2. **(Word-problem slice contrast)** On $j(E^8(\mathbb R)) \subset Y(\mathbb R)$, let $\mathcal G_{\mathrm{wp}}^{\mathrm{aut}} := E^8(\mathbb R) \rtimes H$ be the étale transformation groupoid of the automorphism subgroup $H = \{(u,v) \in F_r \times F_r : q(u) = q(v)\}$ ($r \ge 2$). Then both $C^*(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$ and $C^*_r(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$ are **non-simple** and **non-nuclear**, and $C^*(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}}) \not\cong C^*_r(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix).
- Pimsner–Voiculescu (1980); Rieffel (1981); Archbold–Spielberg / Tomiyama; Brown–Ozawa (Theorem 4.3.4).

### Proof
Since $D$ has no rational curves through $p$ and $S_H \cup \{[2], [M_0]\}$ acts trivially on $E^2$ while $T(x,y) = (x+P, y+2x+P)$ acts trivially on $B_0$, $R_{\mathrm{arith}}$ is the orbit relation of $T$ on $E^2(\mathbb R)$. Via the Abel–Jacobi isomorphism $\Phi_E \times \Phi_E : E^2(\mathbb R) \xrightarrow{\sim} \mathbb T^2$, $T$ conjugates to the Furstenberg skew-product $T_{\mathbb T}(u,v) = (u+\theta, v+2u+\theta) \pmod{\mathbb Z^2}$ with $\theta \notin \mathbb Q$ (as $P$ has infinite order).

$T_{\mathbb T}$ is free ($k\theta \notin \mathbb Z$ for $k \ne 0$), uniquely ergodic (pointwise equidistribution of $e^{2\pi i(m(u+k\theta)+n(v+2ku+k^2\theta))}$ via geometric series for $n = 0$ and van der Corput's inequality for $n \ne 0$, since $2nh\theta \notin \mathbb Z$), and hence minimal. Thus $\mathcal A_{\mathrm{arith}} \cong C(\mathbb T^2) \rtimes_\alpha \mathbb Z$ is unital, separable, simple, nuclear, with unique tracial state $\tau(\sum f_k u^k) = \int_{\mathbb T^2} f_0\,dm_{\mathbb T^2}$ (off-diagonal terms vanish by freeness and a partition of unity).

On $K_0(C(\mathbb T^2)) = \mathbb Z[1] \oplus \mathbb Z\beta$, $T_{\mathbb T}$ is homotopic to $\bigl(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\bigr) \in \mathrm{SL}_2(\mathbb Z)$, so $\mathrm{id} - \alpha_*^{-1} = 0$. On $K_1(C(\mathbb T^2)) = \mathbb Z[z_1] \oplus \mathbb Z[z_2]$, $\alpha_*^{-1}([z_1]) = [z_1]$ and $\alpha_*^{-1}([z_2]) = 2[z_1] + [z_2]$, so $\mathrm{id} - \alpha_*^{-1}$ has matrix $\bigl(\begin{smallmatrix} 0 & -2 \\ 0 & 0 \end{smallmatrix}\bigr)$, with kernel $\mathbb Z[z_1]$ and cokernel $(\mathbb Z/2\mathbb Z)[z_1] \oplus \mathbb Z[z_2]$. The Pimsner–Voiculescu six-term sequence splits into two short exact sequences with free abelian right-hand terms, giving $K_0(\mathcal A_{\mathrm{arith}}) \cong \mathbb Z^3$ and $K_1(\mathcal A_{\mathrm{arith}}) \cong \mathbb Z^3 \oplus \mathbb Z/2\mathbb Z$. Pulling back the Rieffel projection $p_\theta \in A_\theta$ along the first-coordinate projection $\pi_1 : \mathbb T^2 \to \mathbb T$ supplies a generator of $\ker(\mathrm{id} - \alpha_*^{-1}|_{K_1})$ with trace $\theta$, giving $\tau_*(K_0(\mathcal A_{\mathrm{arith}})) = \mathbb Z + \mathbb Z\theta$.

For (2): $O \in E^8(\mathbb R)$ is fixed by $H$. Evaluation at $O$ surjects $C^*(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}}) \twoheadrightarrow C^*(H)$ (non-simple) and yields a $1$-dimensional representation; meanwhile $C_0(E^8(\mathbb R)\setminus\{O\}) \rtimes_r H$ is a proper nonzero ideal in $C^*_r(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$ (non-simple), and $C^*_r(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$ has no $1$-dimensional representation since $H \supseteq \Delta(F_r)$ ($r \ge 2$) is non-amenable (hence $C^* \not\cong C^*_r$). By Brown–Ozawa (Theorem 4.3.4), nuclearity of $C^*_r(\mathcal G_{\mathrm{wp}}^{\mathrm{aut}})$ would force amenability of $H \curvearrowright E^8(\mathbb R)$, hence of its restriction to $\{O\}$, contradicting non-amenability of $H$. $\square$

### Why New
Computes the exact groupoid $C^*$-algebraic invariants ($K$-theory, $2$-torsion, tracial range, and amenability dichotomy) of real Manin $R$-equivalence, showing the quadratic shear $(nP, n^2 P)$ appears as $2$-torsion in $K_1$ and $\theta$ in $\tau_*(K_0)$ while the coexisting word-problem slice is non-amenable and non-nuclear.

### Weakest Step
Invokes standard $C^*$-algebra theorems (Pimsner–Voiculescu, Rieffel projection, Brown–Ozawa Theorem 4.3.4); all dynamical and algebraic steps are self-contained.

---

## Theorem 2. Exact Spectral Decomposition of the Arithmetic Koopman Unitary and Sharp Buffered Ritz Guarantees Across Real and Good-Reduction Fibres

### Statement
Let $U_T$ be the Koopman unitary $(U_T f)(x,y) = f(T(x,y))$ on $L^2(E^2(\mathbb R), m)$, and for each good prime $p$ (`EightManinClassTheorems.md` §8), let $U_{T_p}$ be the finite-dimensional Koopman unitary on $\ell^2(U_a^{\le 2}(\mathbb F_p) \cap i(E^2(\mathbb F_p)))$ of dimension $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$.

1. **(Zero-gap mixed spectrum)** $L^2(E^2(\mathbb R), m) = \mathcal H_0 \oplus \mathcal H_0^\perp$ reduces $U_T$: $U_T|_{\mathcal H_0}$ has pure point spectrum with simple eigenvalues $\{e^{2\pi i m\theta} : m \in \mathbb Z\}$ (dense in $S^1$, $\ker(U_T - I) = \mathbb C\cdot\mathbf 1$), and $U_T|_{\mathcal H_0^\perp}$ has countable Lebesgue spectrum on $S^1$.
2. **(Sharp buffered Ritz guarantee despite zero gap)** For every $r \ge 0$ and $\eta \in (0, 1]$, put $\beta(r, \eta) := \frac{(r+1)\eta^2}{1 + r\eta^2}$. Then for every $(1+r)$-dimensional $\mathcal Q \subset L^2(E^2(\mathbb R), m)$ with $\sin\angle(\mathbb C\cdot\mathbf 1, \mathcal Q) \le \eta$, some Ritz value $\mu \in \sigma(P_{\mathcal Q} U_T|_{\mathcal Q})$ lies in $|z - (1 - \beta(r,\eta))| \le \beta(r,\eta)$, and
   $$\sup_{\substack{\dim \mathcal Q = 1+r \\ \sin\angle(\mathbb C \cdot \mathbf 1, \mathcal Q) \le \eta}} \min_{\mu \in \sigma(P_{\mathcal Q} U_T|_{\mathcal Q})} |1 - \mu| = 2\beta(r, \eta).$$
3. **(Good-reduction saturation)** For every good prime $p$, $U_{T_p}$ has spectral gap $2\sin(\pi/N_p) > 0$, yet along good primes
   $$\limsup_{p \text{ good}} \sup_{\substack{\dim \mathcal Q = 1+r \\ \sin\angle(\mathbb C \cdot \mathbf 1_p, \mathcal Q) \le \eta}} \min_{\mu \in \sigma(P_{\mathcal Q} U_{T_p}|_{\mathcal Q})} |1 - \mu| = 2\beta(r, \eta).$$

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, §8: Silverman's primitive divisor theorem).
- `BufferedRitzGuarantees/Peripheral.md` (exact peripheral disk Ritz bounds and unitary attainment construction).

### Proof
**Part 1.** On characters $e_{m,n}(u,v) = e^{2\pi i(mu+nv)}$, $U_T e_{m,n} = e^{2\pi i(m+n)\theta} e_{m+2n, n}$. Thus $\mathcal H_0 = \overline{\operatorname{span}}\{e_{m,0}\}$ gives pure point spectrum $\{e^{2\pi i m\theta}\}$, while for each $n \ne 0$ and $0 \le c < 2|n|$, $\mathcal H_{c,n} = \overline{\operatorname{span}}\{e_{c+2nk, n} : k \in \mathbb Z\}$ is unitarily equivalent to the bilateral shift on $\ell^2(\mathbb Z)$, giving countable Lebesgue spectrum on $\mathcal H_0^\perp$.

**Part 2.** For the upper bound, restrict to the finite-dimensional subspace $\mathcal M = \mathbb C\cdot\mathbf 1 + \mathcal Q$ and apply `BufferedRitzGuarantees/Peripheral.md` to the contraction $A_{\mathcal M} = P_{\mathcal M} U_T|_{\mathcal M}$ (which fixes $\mathbf 1$ and has the same compression to $\mathcal Q$). For exact sharpness, take the extremal $(r+1) \times (r+1)$ unitary $C = W \operatorname{diag}(\nu_1,\dots,\nu_{r+1}) W^*$ of `BufferedRitzGuarantees/Peripheral.md` whose compression $T_{\mathrm{ext}} = I - D(I - C)D$ has all eigenvalues equal to $1 - 2\beta(r,\eta)$; approximate $\nu_j$ within $\varepsilon$ by distinct eigenvalues $e^{2\pi i m_j \theta}$ ($m_j \ne 0$) in $\mathcal H_0 \ominus \mathbb C\cdot\mathbf 1$ to build $\mathcal Q_\varepsilon$ with $\|T_\varepsilon - T_{\mathrm{ext}}\|_2 < \varepsilon$, and let $\varepsilon \to 0$.

**Part 3.** For each good prime $p$, $U_{T_p}$ is a cyclic shift of order $N_p$ with eigenvalues $\{e^{2\pi i k/N_p}\}$. Approximating $\nu_j$ by distinct nontrivial $N_p$-th roots of unity gives $\|T_p - T_{\mathrm{ext}}\|_2 \le \frac{(r+2)\pi}{N_p}$, and `EightManinClassTheorems.md` §8 gives $\limsup_{p \text{ good}} N_p = \infty$. $\square$

### Why New
Fuses `BufferedRitzGuarantees/Peripheral.md` with the arithmetic Manin-class Koopman unitary: standard gap-based bounds fail at $\lambda = 1$ (zero gap in both point and Lebesgue spectra), yet the buffered Ritz bound is exact and is saturated both over $\mathbb R$ and along good reductions mod $p$.

### Weakest Step
Relies on `EightManinClassTheorems.md` §8 (Silverman's primitive divisor theorem) for $\limsup_{p\text{ good}} N_p = \infty$.

---

## Theorem 3. Uniform Spectral-Gap, Cheeger, and Green's-Function Dichotomy on the Rational-Curve Graph $G_B(K)$ Over Every Characteristic-Zero Field

### Statement
Let $G_B(K)$ be the simple undirected vertex rational-curve graph on $B(K) = B_0(K) \times E^2(K)$ generated by $S = S_H \cup \{[2], [M_0], T\}$ ($r \ge 2$, $S_H$ containing the $r$ diagonal generators $(g_i, g_i)$). Let $G_{\mathrm{full}}(K)$, $G_{\mathrm{wp}}(K)$, and $G_{\mathrm{arith}}(K)$ be the connected components of $a = (b, O, O)$ in $G_B(K)$, $j(B_0(K))$, and $i(E^2(K))$. Then for **every** field extension $K/\mathbb Q$:

1. Every vertex of $G_B(K)$ has degree at most $\Delta_{\max} := 2(|S_H|+1) + 2 + 2^{16} + M_0^{16}$, and $G_{\mathrm{full}}(K) = G_{\mathrm{wp}}(K) \square G_{\mathrm{arith}}(K)$ with $G_{\mathrm{arith}}(K) \cong \mathbb Z$.
2. On $G_{\mathrm{arith}}(K) \cong \mathbb Z$: $h(G_{\mathrm{arith}}(K)) = 0$, $\sigma(L) = [0, 4]$, $\sigma(\mathcal L) = [0, 2]$, $\|M^{\mathrm{lazy}}\| = 1$. On **both** $G = G_{\mathrm{wp}}(K)$ and $G = G_{\mathrm{full}}(K)$:
   $$h(G) \ge 2r - 2 \ge 2, \qquad \inf \sigma(L_G) \ge \bigl(\sqrt{2r-1} - 1\bigr)^2 > 0, \qquad \inf \sigma(\mathcal L_G) \ge \frac{\bigl(\sqrt{2r-1} - 1\bigr)^2}{\Delta_{\max}} > 0,$$
   and lazy random-walk return probabilities decay as $p_{\mathrm{lazy}}^{(n)}(a,a) \le \bigl(1 - \frac{(\sqrt{2r-1}-1)^2}{2\Delta_{\max}}\bigr)^n$.
3. For every $z > 0$, the resolvent $G_z = (L_{G_B(K)} + zI)^{-1}$ on $\ell^2(B(K))$ satisfies $\langle \delta_a, G_z \delta_{j(A_w b)} \rangle > 0 \iff w = 1$ in $G$ (c.e.-complete).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix); elementary Kesten/Young-inequality tree bound.

### Proof
**(1)** Degrees are bounded by $2(|S_H|+1) + 2 + 2^{16} + M_0^{16}$ since $|\ker([m] : E^8(\overline K) \to E^8(\overline K))| = m^{16}$. Because $S_H \cup \{[2], [M_0]\}$ and $T$ act on disjoint factors, $G_{\mathrm{full}}(K) = G_{\mathrm{wp}}(K) \square G_{\mathrm{arith}}(K)$ with $G_{\mathrm{arith}}(K) \cong \mathbb Z$.

**(2)** For any $x \in G_{\mathrm{wp}}(K)$, commuting $[2], [M_0]$ along a walk from $b$ gives $m' x = l h_0 b$ ($l, m' \ge 1, h_0 \in H$). If $(w,w)x = x$, then $l(w u_0, w v_0)b = l(u_0, v_0)b$, forcing $A_w = I_2$ and $w = 1$ since $lP$ has infinite order and $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ is faithful. Thus $\Delta(F_r)$ acts freely on $G_{\mathrm{wp}}(K)$ and $G_{\mathrm{full}}(K)$, yielding a spanning disjoint union $G_{\mathrm{tree}}$ of $2r$-regular trees $T_{2r}$. Forest edge-counting gives $h(G) \ge h(G_{\mathrm{tree}}) \ge 2r - 2$. Orienting edges of each $T_{2r}$ away from a root $o$ and applying $2\operatorname{Re}(\overline{f(u)}f(v)) \le c|f(u)|^2 + c^{-1}|f(v)|^2$ with $c = (2r-1)^{-1/2}$ gives $\langle f, L_G f \rangle \ge \langle f, L_{G_{\mathrm{tree}}} f \rangle \ge (\sqrt{2r-1}-1)^2 \|f\|_2^2$. Since $\deg_G \le \Delta_{\max}$, $\inf\sigma(\mathcal L_G) \ge (\sqrt{2r-1}-1)^2/\Delta_{\max}$, giving the lazy-walk decay bound.

**(3)** For $z > 0$, $T_z := (D+zI)^{-1/2} A (D+zI)^{-1/2}$ has $\|T_z\| \le \frac{\Delta_{\max}}{\Delta_{\max}+z} < 1$, so $G_z = (D+zI)^{-1/2}(\sum_{k=0}^\infty T_z^k)(D+zI)^{-1/2}$ converges in norm with nonnegative terms, and its $(a, j(A_w b))$-entry is strictly positive iff $j(A_w b) \in U_K \iff w = 1$ in $G$. $\square$

### Why New
Establishes the first uniform, field-independent Cheeger, Laplacian, and lazy-walk spectral-gap bounds for a Manin $R$-equivalence rational-curve graph, coexisting with c.e.-complete Green's-function positivity.

### Weakest Step
Completely self-contained modulo the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`.

---

## Candidates Examined and Killed

| Candidate | Source | Reason Killed |
|---|---|---|
| Normalized graph Laplacian on the universal bipartite graph $B_Y(\mathbb Q)$ | `UniversalRChains.md` | Infinite classes form $K_{\infty,\infty}$ (unbounded degree); finite classes have trivial spectrum $\{0,1,2\}$. |
| Diagonal operator $\operatorname{diag}(1/(1+x(nP)^2))_{n \in W_e}$ with $\Sigma^1_1$-complete uncountable spectrum | `EightManinClassTheorems.md` (§6) | Trivial repackaging of Theorem 6 without operator-algebraic depth. |
| Full $K$-theory of the groupoid $C^*$-algebra of all of $Z(\mathbb R)$ including $[2], [M_0]$ | `EightManinClassTheorems.md` (Appendix) | Singular torsion-isotropy obstructions from finite-to-one isogenies block a clean $K$-theory computation. |

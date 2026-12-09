# Agent 2 Report: Weil Projector Audit, Discriminant Compensation, and Auxiliary $n$-Fold Obstructions/Openings

**Scope**: Mathematical audit of `HodgeArchive/proof_dossier.md` (§§2, 3, 4, 8), `HodgeArchive/technical_tracks.md` (§2), and `HodgeArchive/code/verify_projector.py`; exact symbolic computations in `work/audit_weil_projector.py`, `work/discriminant_compensation.py`, and `work/auxiliary_nfold_and_covers.py`; sharp classification of proved results, verified calculations, obstructions, and remaining gaps for generic abelian varieties of Weil type.

---

## 1. Rigorous Audit of §4 (Weil Projector, Signed Pairing, Half-Degree Reduction, Euler Formula)

Let $(A, \iota, \omega)$ be a $2n$-dimensional complex abelian variety of Weil type with respect to an imaginary quadratic field $K = \mathbb{Q}(\sqrt{-d})$ ($d > 0$ squarefree), with balanced signature $(n, n)$ on $H^{1,0}(A)$ and $K$-compatible polarization $\omega$ ($a^\dagger = \bar{a}$).

### 1.1 Verification of Every Step in §4

1. **Exactness of `code/verify_projector.py`** — **PROVED & VERIFIED**.
   - Running `HodgeArchive/code/verify_projector.py` exits with code `0` and confirms that for $2n=6$, $K=\mathbb{Q}(i)$, $a=2+i$, the degree-6 rational polynomial $F(x)/D$ ($D = 930{,}187{,}500{,}000{,}000{,}000$) evaluates to $1$ at $\lambda_0 = -117 - 44i$ and $\lambda_6 = -117 + 44i$, and to $0$ at $\lambda_1, \dots, \lambda_5$.
   - Independently re-derived via Lagrange interpolation in [audit_weil_projector.py](../work/audit_weil_projector.py); exact symbolic difference is `0`.

2. **Distinctness Condition on $a \in \mathcal{O}_K$** — **SHARPENED**.
   - The dossier requires $r = a/\bar{a}$ not to be a root of unity (equivalently, the ideals $(a) \neq (\bar{a})$ in $\mathcal{O}_K$, so $a$ is not a rational multiple of a ramified prime or unit).
   - **Audit catch**: In $K = \mathbb{Q}(\sqrt{-3})$, the tempting small choice $a = 2 + \omega = \frac{3 + \sqrt{-3}}{2}$ (norm $3$) has $r = a/\bar{a} = \zeta_6$ (a 6th root of unity!). It *still works* for **fourfolds** ($2n = 4 < 6$, giving a remarkably clean projector), but **fails** for **sixfolds** ($2n = 6$, since $\lambda_0 = \lambda_6$). For Eisenstein sixfolds, one must use a split prime generator such as $a = 3 + \omega$ (norm $7$, $(3+\omega) \neq (3+\bar{\omega})$).

3. **Self-Adjointness of $P$ and Signed Pairing $B(x, y) = (-1)^n \int_A x \cup y$** — **PROVED**.
   - On $H^{2n}(A, \mathbb{Q})$, since $a\bar{a} = |a|^2$ acts as $|a|^{4n}$ and $a_* a^* = \deg(a) = |a|^{4n}$, the cup-product adjoint of $T = a^*$ is $T^\top = a_* = (\bar{a})^*$, which acts on $U_{2n-j} = \bigwedge^{2n-j} V \otimes \bigwedge^j \bar{V}$ by $\bar{a}^{2n-j} a^j = \lambda_j$.
   - Because $f \in \mathbb{Q}[x]$ satisfies $f(\lambda_{2n-j}) = f(\lambda_j)$, $P^\top = f(T^\top) = P$ and $P^2 = P$.
   - Compatibility $\omega(ax, y) = \omega(x, \bar{a}y)$ forces $\omega \in V \otimes \bar{V}$, so $\omega \wedge U_0 = \omega \wedge U_{2n} = 0$ by exterior degree ($\dim V = 2n$): every Weil class is **primitive** of pure type $(n, n)$.
   - By the Hodge–Riemann bilinear relations on $H^{2n}_{\mathrm{prim}}(A)$, $Q(x, y) = (-1)^{2n(2n-1)/2} \int_A x \cup y = (-1)^n \int_A x \cup y = B(x, y)$ is **strictly positive definite** on $W_{\mathbb{R}} = W_K(A) \otimes_{\mathbb{Q}} \mathbb{R}$ (since $i^{n-n} = 1$).
   - Thus $q(C) := B(P[C], P[C]) = (-1)^n \int_A [C] \cup P[C] \ge 0$, with $q(C) = 0 \iff P[C] = 0$.
   - Writing $w = P[C] = u + \bar{u} \neq 0$ ($u \in U_{2n}$), $B(w, w) = 2 B(u, \bar{u}) = q$, $B(w, Tw) = (\mathrm{Re}\,\lambda_{2n}) q$, $B(Tw, Tw) = |\lambda_{2n}|^2 q$, giving Gram determinant $(\mathrm{Im}\,\lambda_{2n})^2 q^2 > 0$.

4. **Sharpening of Half-Degree Normalized $S = U + U^{-1}$** — **NEW SIMPLIFICATION PROVED & VERIFIED**.
   - Define $U = T / |a|^{2n}$ and $S = U + U^{-1} = (a^* + \bar{a}^*) / |a|^{2n}$. Then $S$ has $n+1$ distinct rational eigenvalues $s_j = 2\mathrm{Re}(r^{j-n}) \in \mathbb{Q}$ ($0 \le j \le n$), and $P = g(S)$ for a degree-$n$ polynomial $g \in \mathbb{Q}[y]$.
   - **Crucial sharpening over dossier §4**: The dossier remarks that $S$ *"reduces polynomial degree, not necessarily intersection cost."* In fact, it **cuts the required intersection numbers in half** (from $I_0, \dots, I_{2n}$ down to $I_0, \dots, I_n$)!
   - **Proof**: Since $\deg([C]) = 2n$ is even, cup product is symmetric, and $(\bar{a}^m)^* = ((a^m)^*)^\top$, we have
     $$I_{-m} := \int_A [C] \cup (\bar{a}^m)^*[C] = \int_A (a^m)^*[C] \cup [C] = \int_A [C] \cup (a^m)^*[C] = I_m.$$
     Expanding $g(u + u^{-1}) = \sum_{m=-n}^n \alpha_m u^m$ (with $\alpha_{-m} = \alpha_m$) and substituting $U^{\pm m} \mapsto I_m / |a|^{2nm}$ yields the exact **$(n+1)$-term formula**:
     $$q(C) = (-1)^n \sum_{m=0}^n c_m I_m, \qquad c_0 = \alpha_0, \quad c_m = \frac{2 \alpha_m}{|a|^{2nm}} \; (1 \le m \le n).$$
   - For the **Gaussian sixfold** ($a = 2+i$), this eliminates $I_4, I_5, I_6$ (avoiding $a^6 = -117 + 44i$ of degree $5^6$) and reduces the denominator from $9.30 \times 10^{17}$ to $1.52 \times 10^7$ (11 orders of magnitude smaller!):

| Weil Family ($2n$, $K$, $a$) | $|a|^2$ | $(\mathrm{Im}\,\lambda_{2n})^2$ | Exact Reduced Formula $q(C) = (-1)^n \sum_{m=0}^n c_m I_m$ |
| :--- | :---: | :---: | :--- |
| Fourfold, $\mathbb{Q}(i)$, $a=2+i$ | $5$ | $576$ | $+\left(\frac{125}{128} I_0 - \frac{5}{88} I_1 + \frac{1}{1408} I_2\right)$ |
| Fourfold, $\mathbb{Q}(\sqrt{-3})$, $a=2+\omega$ | $3$ | $243/4$ | $+\left(\frac{2}{3} I_0 - \frac{1}{9} I_1 + \frac{1}{243} I_2\right)$ |
| Fourfold, $\mathbb{Q}(\sqrt{-2})$, $a=1+\sqrt{-2}$ | $3$ | $32$ | $+\left(\frac{27}{128} I_0 - \frac{3}{32} I_1 + \frac{1}{128} I_2\right)$ |
| **Sixfold**, $\mathbb{Q}(i)$, $a=2+i$ | $5$ | $1936$ | $-\left(\frac{15625}{61952} I_0 - \frac{125}{33792} I_1 + \frac{5}{230912} I_2 - \frac{1}{15240192} I_3\right)$ |
| **Sixfold**, $\mathbb{Q}(\sqrt{-3})$, $a=3+\omega$ | $7$ | $97200$ | $-\left(\frac{117649}{109350} I_0 - \frac{343}{66825} I_1 + \frac{7}{905175} I_2 - \frac{1}{179224650} I_3\right)$ |

5. **Explicit CM Product Verification** — **VERIFIED**.
   - On $A = E^{2n}$ ($K = \mathbb{Q}(i)$, signature $(n,n)$) with $Z = \Delta^n = \{(z_1, \dots, z_n, z_1, \dots, z_n)\}$, [audit_weil_projector.py](../work/audit_weil_projector.py) computes $I_m = (2|a|^{2m} - a^{2m} - \bar{a}^{2m})^n$:
     - Fourfold ($n=2$): $(I_0, I_1, I_2) = (0, 16, 4096) \implies q(Z) = 2$ (exact match with $2(-1)^2 \int u_Z \wedge \bar{u}_Z = 2$).
     - Sixfold ($n=3$): $(I_0, I_1, I_2, I_3) = (0, 64, 262144, 113379904) \implies q(Z) = 2$ (exact match).

6. **Euler Intersection Formula $I_j = \chi(\mathcal{O}_Z \otimes^{\mathbb{L}} (a^j)^*\mathcal{O}_Z)$** — **PROVED (EVEN FOR SINGULAR $Z$)**.
   - Since $T_A$ is trivial, $\mathrm{td}(A) = 1$. Since $a^j: A \to A$ is finite étale (flat), $(a^j)^*\mathcal{O}_Z = \mathcal{O}_{(a^j)^{-1}(Z)}$ with no higher Tor.
   - For any closed subscheme $Z \subset A$ of dimension $\le n$ (even singular or non-reduced, with $[Z]$ its $n$-dimensional fundamental cycle), Fulton's singular Riemann–Roch gives $\mathrm{ch}(\mathcal{O}_Z) = +[Z] + (\text{codim} > n)$.
   - Multiplying by $\mathrm{ch}((a^j)^*\mathcal{O}_Z) = (a^j)^*[Z] + (\text{codim} > n)$ leaves only the top-degree term $[Z] \cup (a^j)^*[Z]$ in codimension $2n$. By HRR, $\chi(\mathcal{O}_Z \otimes^{\mathbb{L}} (a^j)^*\mathcal{O}_Z) = \int_A [Z] \cup (a^j)^*[Z] = I_j$ with **no sign discrepancy**.

---

## 2. Status of the Core Open Problem (Generic Weil Families)

For generic abelian varieties of Weil type of dimension $2n$ over $K = \mathbb{Q}(\sqrt{-d})$ (moduli space $\mathcal{M}_n(K, D)$ of dimension $n^2$, Mumford–Tate group $\mathrm{GU}(n, n)$):

- **Split fourfolds ($n=2$, $D \in N_{K/\mathbb{Q}}(K^\times)$)**: **SOLVED** (Schoen 1988/1998 for $K=\mathbb{Q}(\sqrt{-3}), \mathbb{Q}(i)$; Markman 2024/2025 for *all* imaginary quadratic $K$, exploiting the accidental isomorphism $\mathrm{SU}(2,2) \sim \mathrm{SO}(2,4)$ and hyper-Kähler fourfolds / twisted sheaves).
- **Non-split fourfolds ($n=2$, $D \notin N_{K/\mathbb{Q}}(K^\times)$, $\dim = 4$)**: **GENUINELY OPEN** (e.g. $K=\mathbb{Q}(i), D=3$; $K=\mathbb{Q}(\sqrt{-3}), D=2$; $K=\mathbb{Q}(\sqrt{-2}), D=5$).
- **All generic sixfolds ($n=3$, $\dim = 9$)**: **GENUINELY OPEN**, even for **split discriminant** ($D \equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$) and $K = \mathbb{Q}(i)$ or $\mathbb{Q}(\sqrt{-3})$.

---

## 3. Discriminant Compensation & Exact Bottleneck for Split Sixfolds

### 3.1 Rigorous Reduction Theorem (Proved & Verified)

**Theorem (Arbitrary-Discriminant Fourfolds $\Leftarrow$ Split Sixfolds)**.
*Fix an imaginary quadratic field $K = \mathbb{Q}(\sqrt{-d})$. If the Hodge Conjecture holds for the generic **split** sixfold of Weil type over $K$ (i.e., on the 9-dimensional Shimura variety $\mathcal{M}_3(K, \text{split})$), then it holds unconditionally for **every** abelian fourfold of Weil type over $K$ of **arbitrary discriminant** $D \in \mathbb{Q}_{>0}^\times / N_{K/\mathbb{Q}}(K^\times)$.*

**Proof (audited & verified in [discriminant_compensation.py](../work/discriminant_compensation.py))**:
1. Let $(A, \iota_A, \omega_A)$ be a Weil fourfold with Hermitian form $H_A$ of signature $(2,2)$ and discriminant $D > 0$.
2. Let $E$ be an elliptic curve with CM by $\mathcal{O}_K$, and set $S = E \times E$ with conjugate $K$-action $\iota_S(a)(x,y) = (ax, \bar{a}y)$ and polarization $\omega_S = \omega_1 \oplus D \omega_2$. Its Hermitian form is $H_S = \mathrm{diag}(1, -D)$ (signature $(1,1)$, $\det(H_S) = -D$).
3. On the sixfold $X = A \times S$, the diagonal $K$-action has signature $(3,3)$ and Hermitian form $H_X = H_A \oplus H_S$ of determinant $\det(H_X) = -D^2 \equiv -1 = (-1)^3 \pmod{N_{K/\mathbb{Q}}(K^\times)}$. By **Landherr's theorem** (1936), $H_X$ is $K$-isometric to the standard split form $\mathrm{diag}(1,-1,1,-1,1,-1)$. (In [discriminant_compensation.py](../work/discriminant_compensation.py), we explicitly construct $M \in \mathrm{GL}_6(K)$ with $M^* H_X M = H_{\mathrm{split}}$ for $K=\mathbb{Q}(i)$ with $D=3,7,11$; $K=\mathbb{Q}(\sqrt{-3})$ with $D=2,5,11$; and $K=\mathbb{Q}(\sqrt{-2})$ with $D=5,7$.)
4. By properness of bounded relative cycle spaces (§3 of `proof_dossier.md`), algebraicity of $W_K$ on the generic fibre of $\mathcal{M}_3(K, \text{split})$ spreads to a surjective proper component, hence holds on the 4-dimensional special locus $X = A \times S$.
5. Pick nonzero algebraic classes $\alpha \in W_K(A \times S)$ and $\beta \in W_K(S)$ (algebraic by Lefschetz $(1,1)$ on the surface $S$). The Künneth contraction $\gamma = (\pi_A)_*(\alpha \cup \pi_S^* \beta)$ is algebraic and lies in $W_K(A) \setminus \{0\}$ (verified symbolically: $\int_S u_S \wedge \bar{u}_S \neq 0$ and 2-forms commute), hence spans $W_K(A)$ under $K$. $\blacksquare$

### 3.2 Exact Bottleneck for Split Sixfolds

Why do the Markman / hyper-Kähler / Kuga–Satake methods that solved split fourfolds fail for split sixfolds?
- Split fourfolds live on $\mathrm{SU}(2,2)$, which has the **accidental orthogonal isomorphism** $\mathrm{SU}(2,2) \sim \mathrm{SO}(2,4)$. This embeds $\mathcal{M}_2(K, \text{split})$ into K3 / generalized Kummer / $K3^{[2]}$ moduli spaces via the Kuga–Satake correspondence.
- Split sixfolds live on $\mathrm{SU}(3,3)$ (type $A_5$, dimension $9$), which has **no orthogonal isomorphism** ($\mathrm{SU}(p,q)$ is isogenous to an orthogonal group only for $(1,1)$ and $(2,2)$). Thus hyper-Kähler $H^2$-geometry cannot dominate $\mathcal{M}_3(K, \text{split})$.

---

## 4. Auxiliary $n$-Fold Cup-Product Criterion (§8): Sharp Obstructions & Openings

We tested the auxiliary $n$-fold criterion (§8, Theorems 1267–1268 & 1274): find a varying family of smooth projective $n$-folds $Y$ with a rational Hodge map $u: H^1(A) \to H^1(Y)$ satisfying $\int_Y \bigwedge^{2n} u(w) \neq 0$ over a base dominating $\mathcal{M}_n(K, D)$ (dimension $n^2$).

### 4.1 A Sharp Obstruction: The Product No-Go Theorem (Proved & Verified)

**Theorem (Product Auxiliary $n$-Fold No-Go)**.
*Let $A$ be a generic abelian variety of Weil type of dimension $2n$ (so $\mathrm{MT}(A) = \mathrm{GU}(n,n)$). Let $Y$ be any smooth projective $n$-fold admitting a dominant rational map $Y_1 \times Y_2 \dashrightarrow Y$ from a product of smooth projective varieties with $\dim Y_1, \dim Y_2 \ge 1$ and $\dim Y_1 + \dim Y_2 = n$ (in particular, $Y = C_1 \times \dots \times C_n$, $\mathrm{Sym}^n(C)$, or any quotient $(C_1 \times \dots \times C_n)/G$). Then for **every** rational Hodge map $u: H^1(A) \to H^1(Y)$ and **every** $w \in W_K(A)$,*
$$\int_Y \left(\bigwedge^{2n} u\right)(w) = 0.$$

**Proof (verified by $\mathrm{SL}_{2n}$-invariant counting in [auxiliary_nfold_and_covers.py](../work/auxiliary_nfold_and_covers.py))**:
1. By Schur's lemma on $\bigwedge^{2k}(V \oplus V^\vee)$ for $\mathrm{SL}_{2n}(\mathbb{C})$, the Hodge classes on a generic Weil $2n$-fold satisfy $\mathrm{Hdg}^k(A) = \mathbb{Q} \cdot \omega_A^k$ for **all** $k \neq n$.
2. By Albanese functoriality, a nonzero integer multiple of $u$ is induced by a morphism $f: Y \to A$. Since $A$ contains no rational curves, the rational map $Y_1 \times Y_2 \dashrightarrow Y \to A$ extends to a **morphism** $g: Y_1 \times Y_2 \to A$ with $g_*[Y_1 \times Y_2] = (\deg \pi) f_*[Y]$.
3. By the universal property of Albanese, $g(y_1, y_2) = g_1(y_1) + g_2(y_2)$ (up to translation), so $g_*[Y_1 \times Y_2] = (g_1)_*[Y_1] * (g_2)_*[Y_2]$ (Pontryagin product).
4. Since $\dim Y_i = d_i < n$, we have $2n - d_i \neq n$, so $(g_i)_*[Y_i] \in \mathrm{Hdg}^{2n-d_i}(A) = \mathbb{Q} \cdot \omega_A^{2n-d_i}$.
5. Their Pontryagin product lies in $\mathbb{Q} \cdot \omega_A^n \subset U_n$, which is strictly orthogonal to $W_K(A) = U_0 \oplus U_{2n}$. Hence $\int_Y f^* w = \int_A f_*[Y] \cup w = 0$. (For $Y = C^n$, this is equivalently the vanishing of the Pfaffian $\mathrm{Pf}(M_{kl}) = \mathrm{Pf}(0) = 0$ where $M_{kl} = \int_C u_0(v_k) \wedge u_0(v_l) = c\,\omega_A(v_k, v_l) = 0$ on $V_A \times V_A$.) $\blacksquare$

**Consequence**: Any auxiliary $n$-fold $Y$ witnessing $W_K(A_{\mathrm{gen}})$ **must be genuinely indecomposable** (not rationally dominated by any product of lower-dimensional varieties, ruling out $C^n$, $\mathrm{Sym}^n C$, $S \times C$, and all their finite quotients).

### 4.2 Exact Moduli Dimension Counts for Branched Covers of Curves (`technical_tracks.md` §2)

All counts below were computed and verified in [auxiliary_nfold_and_covers.py](../work/auxiliary_nfold_and_covers.py).

#### A. Cyclic Covers $C \to \mathbb{P}^1$ ($m = 3, 4, 6$) — **FAILS DIMENSION COUNT FOR $n \ge 2$**
- By Chevalley–Weil, $p_1 + q_1 = r_1 - 2 = 2n \implies r_1 = 2n + 2$, giving moduli dimension $r_1 - 3 = 2n - 1 < n^2$ for all $n \ge 2$:
  - Fourfolds ($n=2$): $3 < 4$ (codimension 1 — the Deligne–Mostow / Rohde family).
  - Sixfolds ($n=3$): $5 < 9$ (codimension 4).

#### B. Cyclic Covers $C \to B$ of Higher-Genus Curves ($g_B \ge 1$) — **DOMINATES SPLIT SIXFOLDS AT $g_B = 4, r = 0$!**
- Chevalley–Weil gives $p_1 + q_1 = 2g_B - 2 + r = 2n \implies r = 2n + 2 - 2g_B$, with moduli dimension $\dim \mathcal{M}_{g_B, r} = 2n - 1 + g_B$ ($g_B \ge 2$), maximized at $g_B = n + 1, r = 0$ (unramified covers) where $\max \dim = 3n$:
  - **Fourfolds ($n=2, n^2=4$)**: $g_B = 1, r = 4$ ($\dim = 4$); $g_B = 2, r = 2$ ($\dim = 5$, Schoen's family); $g_B = 3, r = 0$ ($\dim = 6$).
  - **Sixfolds ($n=3, n^2=9$)**: **ONLY** $g_B = 4, r = 0$ (unramified $C_m$-covers of genus-4 curves, $m \in \{3, 4, 6\}$) achieves $\dim \mathcal{M}_4 = 9 = 3^2$!
    - **Period dominance**: The codifferential of the Prym map $\mathcal{R}_4^{(m)} \to \mathcal{M}_3(K, \text{split})$ is the multiplication map $H^0(K_B \otimes L) \otimes H^0(K_B \otimes L^{-1}) \to H^0(K_B^{\otimes 2})$ ($3 \times 3 = 9 \to 9$), which is generically an isomorphism; hence the Prym map is **dominant** onto the 9-dimensional $\mathrm{SU}(3,3)$ moduli space!
    - **Discriminant**: Topologically, $H_1(C, \mathbb{Q})_\chi$ is the orthogonal sum of $g_B - 1 = 3$ hyperbolic planes, so $\mathrm{Prym}(C/B)$ is **always split** ($\det \equiv -1 \pmod{N(K^\times)}$). Combined with §3.1, solving HC for $\mathrm{Prym}(C/B)$ ($g_B = 4, m \in \{3, 4\}$) would simultaneously solve **all** Weil fourfolds of arbitrary discriminant over $\mathbb{Q}(\sqrt{-3})$ or $\mathbb{Q}(i)$!
  - **Eightfolds ($n=4, n^2=16$)**: $\max \dim = 3(4) = 12 < 16$ — cyclic covers of curves can **never** dominate $\mathrm{SU}(4,4)$.

#### C. Non-Abelian Covers of $\mathbb{P}^1$ via Complex Reflection Groups — **PASSES DIMENSION COUNT**
- By parabolic cohomology ($m_\rho = \sum_{j=1}^r \mathrm{rank}(\rho(g_j) - I) - 2d$), if each $g_j$ is a **complex reflection** ($\mathrm{rank}(\rho(g_j) - I) = 1$) in an irreducible non-real representation $\rho$ of dimension $d$ over $K$, then $m_\rho = 2n \implies r = 2n + 2d \implies r - 3 = 2n + 2d - 3$:
  - **Fourfolds ($n=2, n^2=4$)**: Shephard–Todd $G_4$ ($d=2, K=\mathbb{Q}(\sqrt{-3})$, verified explicitly in [auxiliary_nfold_and_covers.py](../work/auxiliary_nfold_and_covers.py)) with $r = 8$ reflections (4 of $\det \omega$, 4 of $\det \omega^2$) gives $(p_\rho, q_\rho) = (2, 2)$ and $r - 3 = 5 > 4$.
  - **Sixfolds ($n=3, n^2=9$)**: Shephard–Todd $G_{25}$ ($d=3, K=\mathbb{Q}(\sqrt{-3})$) with $r = 12$ reflections (6 of $\det \omega$, 6 of $\det \omega^2$) gives $(p_\rho, q_\rho) = (3, 3)$ and $r - 3 = 9 = 3^2$.
- **Remaining gap for non-abelian covers**: Passing $r - 3 \ge n^2$ does not automatically prove full-rank period Jacobian or determine the Hermitian discriminant; both must be computed explicitly.

---

## 5. Summary of Exact Remaining Gaps & Most Promising Frontier

1. **What is completely proved & verified**:
   - Exact §4 Weil projector, Gram determinant, singular-valid Euler formula $I_j = \chi(\mathcal{O}_Z \otimes^{\mathbb{L}} (a^j)^*\mathcal{O}_Z)$, and the **new half-degree $(n+1)$-term intersection reduction** $q(C) = (-1)^n \sum_{m=0}^n c_m I_m$ (cutting the Gaussian sixfold denominator by $10^{11}$ and eliminating $I_4, I_5, I_6$).
   - **Unconditional reduction** of arbitrary-discriminant Weil fourfolds over $K$ to split Weil sixfolds over $K$ via $X = A \times (E \times E)$ with $H_S = \mathrm{diag}(1, -D)$ and Künneth contraction.
   - **Product No-Go Theorem**: No $n$-fold rationally dominated by $Y_1 \times Y_2$ (including $C^n$, $\mathrm{Sym}^n C$, $S \times C$, and their quotients) can ever witness $W_K(A_{\mathrm{gen}})$.
   - **Dominant Prym realization of split sixfolds**: Unramified $C_3$- and $C_4$-covers of genus-4 curves dominate the 9-dimensional split $\mathrm{SU}(3,3)$ moduli space.

2. **The exact open bottleneck**:
   - Realizing $A$ inside $\mathrm{Jac}(C)$ (via unramified $C_3/C_4$-covers of genus-4 curves or $G_{25}$-covers of $\mathbb{P}^1$) does **not** yield an algebraic Weil class from $C^3$ or $\mathrm{Sym}^3(C)$ because of the Product No-Go Theorem.
   - To crack generic split Weil sixfolds (and hence all non-split Weil fourfolds!), one must construct an **indecomposable 3-fold $Y \to \mathrm{Prym}(C/B)$** (e.g., from non-principal theta-divisor geometry / Prym–Brill–Noether / moduli of rank-2 bundles on $B$ or $C$, or a non-divisor-generated coherent sheaf / Bridgeland object $\mathcal{E}$ on $A$ with $P\mathrm{ch}_3(\mathcal{E}) \neq 0$) and certify $q > 0$ using our exact 4-term formula $q(C) = -(c_0 I_0 + c_1 I_1 + c_2 I_2 + c_3 I_3)$.

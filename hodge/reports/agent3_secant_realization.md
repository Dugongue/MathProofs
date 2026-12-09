# Agent 3 Report: Secant Sheaves & Geometric Realization Audit

**Role:** Secant Sheaves & Geometric Realization Analyst  
**Verification Scripts:**
- [audit_secant_sheaves.py](../work/audit_secant_sheaves.py)
- [audit_semiregularity_nogo.py](../work/audit_semiregularity_nogo.py)
- [audit_fano_realization.py](../work/audit_fano_realization.py)

---

## Executive Verdict

1. **Track A (Markman-style Secant Sheaves & Semiregularity):**
   - Every algebraic identity in `technical_tracks.md` §1 is **verified** in SymPy (with one minor normalization correction: $D'^3/6 = ab \sum_{l=1}^4 d_l \prod_{i \neq l} t_i$, so the coordinate parameter $q_c$ absorbs a factor $ab$).
   - **New Positive Realization:** Contrary to the archive's worry that null-correlation pullbacks require direct sums (which fail semiregularity via kernel intersection), a **single indecomposable rank-2 pullback** $V = f^* N$ from $\mathbb{P}^3$ along $h = m(\theta_1 + \theta_2)$ hits the exact negative-cubic target $i_* c_2(V) = \frac{1}{12} d^3 + \frac{q}{6} D'^3$ with $q = \frac{1}{4}$ whenever $ab = 8m^2$ ($a \neq b$).
   - **Hard Semiregularity No-Go Theorem (NEW):** Despite realizing the exact Chern character without direct sums, **no simple centered divisor sheaf $E = i_*(V \otimes M)$ on a smooth ample divisor $S \subset A$ can ever be semiregular for the negative cubic target $q > 0$**. We prove the exact identity
     $$\mathrm{ext}^2_A(E, E) = 12 + \frac{1}{12}\int_A d^4 + \frac{s q}{3}\int_A d \cdot D'^3 + 2\,\mathrm{ext}^1_0(E, E).$$
     Even for the minimal nondegenerate odd polarization $(a, b) = (1, 2)$, $\mathrm{ext}^2(E, E) \ge 20 + 80q > 20$ strictly; for any even $d$ (required for $M$ with $c_1(M) = d/2$ to exist as an untwisted line bundle), $\mathrm{ext}^2(E, E) \ge 140 + 1280q \gg 28 = \dim\big(H^{0,2}(A) \oplus H^{1,3}(A) \oplus H^{2,4}(A)\big)$. Scaling $d \mapsto m d$ blows up $\ker(\sigma)$ as $O(m^4)$ against a fixed $28$-dimensional codomain.

2. **Track B (Ganz Fano-of-Lines, Blowup, and Cayley Realizations):**
   - All algebraic identities in `Hodge_Round2.md` (#1–#5) are **verified**.
   - **Three Hard Obstructions for Realizing a Weil Fourfold $A = F_1(X_d)$:**
     1. *Forced Ambient Dimension & Failure of Generic Ganz Output:* Middle-cohomology landing $H^4(A) \to H^6(X_d)$ forces $n = 6$ ($X_d \subset \mathbb{P}^7$). If Ganz's theorem (`2612.00619v1`) realizes $A$ on $X \subset \mathbb{P}^{N+1}$ with $N > 6$, then $\Phi(H^4(A)) \subset H^{2N-6}(X) \cong \mathbb{Q}$ has rank $\le 1$ and cannot reflect algebraicity.
     2. *Degree Lower Bound $d \ge 8$ (General Type / Calabi–Yau):* Krull's principal ideal theorem forces $d \ge 7$. We prove **$d = 7$ is strictly impossible** via the Sommese–Lazarsfeld Lefschetz theorem for ample vector bundles: a regular zero locus of $\mathrm{Sym}^7(\mathcal{S}^\vee)$ on $\mathrm{Gr}(2,8)$ has $H^1 = H^1(\mathrm{Gr}(2,8)) = 0 \neq \mathbb{Z}^8 = H^1(A)$. Thus $d \ge 8$ (excess dimension), forcing $X_d$ to be Calabi–Yau ($d=8$) or general type ($d \ge 9$) with $h^{3,3}_{\mathrm{prim}}(X_d) \ge 398{,}567$ and $b_6(X_d) \ge 720{,}602$.
     3. *Non-Embedding of Incidence Variety $I \to X_d$:* By Grothendieck–Lefschetz ($\mathrm{Pic}(X_d) = \mathbb{Z} H$), any smooth divisor in $X_d$ is ample and hence has $H^1 = H^1(X_d) = 0$. Since $H^1(I) \cong H^1(A) = \mathbb{Z}^8$, **$q: I \to X_d$ can never be an embedding**; lines must intersect and the normal-bundle retraction formula fails.
   - **Verdict:** Even if $A = F_1(X_d)$ ($d \ge 8$) is achieved with $\Phi(W)_{\mathrm{prim}} \neq 0$ (which would automatically yield an algebraic left inverse on $W$ by Hodge–Riemann definiteness on $H^{3,3}_{\mathrm{prim}}(X_d)$), passing from $(A, W)$ to $(X_d, \Phi(W))$ is a **faithful tautology that strictly worsens the problem**, trading abelian/Shimura/Fourier–Mukai structure for an intractable general-type 6-fold.

---

## Track A: Markman-Style Secant Sheaves & Semiregularity

### 1. Fourfold Split Model & Full 28-Dimensional Hochschild Obstruction Matrix

On a split abelian fourfold $A = A_1 \times A_2$ with $(1,1)$-basis $t_1, t_2, t_3, t_4$ ($t_i = dz_i \wedge d\bar{z}_i$, $t_i^2 = 0$), let $\theta_1 = t_1 + t_2$, $\theta_2 = t_3 + t_4$, $D = a\theta_1 + b\theta_2$, and $D' = b\theta_1 + a\theta_2$, with $d_i = (a, a, b, b)$.

**SymPy Verification (Normalization Catch):**
$$\frac{D'^3}{6} = a^2 b (t_1 t_3 t_4 + t_2 t_3 t_4) + a b^2 (t_1 t_2 t_3 + t_1 t_2 t_4) = a b \sum_{l=1}^4 d_l \prod_{i \neq l} t_i.$$
Thus `technical_tracks.md` §1's two expressions $C = -q D'^3/6$ and $C = -q \sum_l d_l \prod_{i \neq l} t_i$ differ by the scalar factor $ab$ (i.e. $q_c = ab\,q$).

Working in the full exterior algebra $\Lambda^*(V \oplus \bar{V})$ with $v = (0, D, 0, C, 0)$ ($C = -q_c \sum_l d_l \prod_{i \neq l} t_i$), the $28$-dimensional Hochschild cohomology $HT^2(A) = H^0(\Lambda^2 T_A) \oplus H^1(T_A) \oplus H^2(\mathcal{O}_A)$ ($6 + 16 + 6 = 28$) acts on $v$ by contraction and wedge product, splitting cleanly into two orthogonal blocks:

1. **Ordinary Block** $H^1(T_A) \to H^{0,2}(A) \oplus H^{2,4}(A)$ ($12 \times 16$ matrix):
   - Generic $a \neq \pm b$, $q_c \neq 0$: **rank $= 10$, kernel $= 6$** (the $3 + 3 = 6$ deformations preserving the product polarization $(A_1, \theta_1) \times (A_2, \theta_2)$).
   - Degenerate loci ($a = b$, $a = -b$, or $q_c = 0$): rank drops to $6$ (kernel $= 10$).

2. **Bivector/Gerbe Block** $H^0(\Lambda^2 T_A) \oplus H^2(\mathcal{O}_A) \to H^{1,3}(A)$ ($16 \times 12$ matrix):
   Decomposes into six $2 \times 2$ blocks indexed by pairs $(j, k)$ with complement $(i, l)$:

| Pair $(j,k)$ | Comp $(i,l)$ | Type | $2 \times 2$ Block | Determinant | Rank |
|---|---|---|---|---|---|
| $(1,2)$ | $(3,4)$ | Same-block | $\begin{pmatrix} b & b q_c \\ b & b q_c \end{pmatrix}$ | $0$ | $1$ |
| $(3,4)$ | $(1,2)$ | Same-block | $\begin{pmatrix} a & a q_c \\ a & a q_c \end{pmatrix}$ | $0$ | $1$ |
| $(1,3)$ | $(2,4)$ | Cross-block | $\begin{pmatrix} -a & -b q_c \\ b & a q_c \end{pmatrix}$ | $-q_c(a^2 - b^2)$ | $2$ |
| $(1,4)$ | $(2,3)$ | Cross-block | $\begin{pmatrix} -a & -b q_c \\ -b & -a q_c \end{pmatrix}$ | $q_c(a^2 - b^2)$ | $2$ |
| $(2,3)$ | $(1,4)$ | Cross-block | $\begin{pmatrix} a & b q_c \\ b & a q_c \end{pmatrix}$ | $q_c(a^2 - b^2)$ | $2$ |
| $(2,4)$ | $(1,3)$ | Cross-block | $\begin{pmatrix} a & b q_c \\ -b & -a q_c \end{pmatrix}$ | $-q_c(a^2 - b^2)$ | $2$ |

- Total bivector/gerbe rank $= 2(1) + 4(2) = 10$, kernel $= 2$ (the two coupled directions $(-q_c, 1)$ in the same-block pairs).
- **Total across $HT^2(A)$:** $\mathrm{rank}(o) = 10 + 10 = 20$, $\dim \ker(o) = 6 + 2 = 8$. **Fully verified.**
- Note: The rank-$20$ result holds for **both** $q_c > 0$ and $q_c < 0$ (any $q_c \neq 0$, $a \neq \pm b$).

---

### 2. GRR for Centered Divisor Sheaves & HRR Rank-Independence Cancellation

For a smooth ample divisor $i: S \hookrightarrow A$ of class $d$, a line bundle $M$ with $c_1(M) = d/2$, and a rank-$s$ vector bundle $V$ on $S$ with $c_1(V) = 0$, let $E = i_*(V \otimes M)$. Since $\mathrm{td}(A) = 1$ and $\mathrm{td}(S) = \mathrm{td}(N_{S/A})^{-1} = (1 - e^{-d})/d$,
$$\frac{\mathrm{ch}(M)}{\mathrm{td}(N_{S/A})} = e^{d/2}\frac{1 - e^{-d}}{d} = \frac{2\sinh(d/2)}{d} = 1 + \frac{d^2}{24} + \frac{d^4}{1920} + \cdots.$$
Because $2\sinh(d/2)/d$ is an **even** function of $d$, both $\mathrm{ch}_2(E)$ and the $d \cdot c_2(V)$ cross-term in $\mathrm{ch}_4(E)$ vanish identically:
$$\mathrm{ch}(E) = s d + \left(\frac{s}{24} d^3 - i_* c_2(V)\right) + \frac{1}{2} i_* c_3(V) \quad \text{through codimension } 4.$$
Thus achieving $\mathrm{ch}_3(E) = -q D'^3/6$ requires
$$i_* c_2(V) = \frac{s}{24} d^3 + \frac{q}{6} D'^3.$$

For $\mathrm{End}_0(V)$ on $S$, $\mathrm{ch}(\mathrm{End}_0 V) = (s^2 - 1) - 2s c_2(V)$ through codimension $3$ on $S$, and $\mathrm{td}(S) = 1 - \frac{d}{2} + \frac{d^2}{6} - \frac{d^3}{24}$. Hirzebruch–Riemann–Roch on $S$ gives:
$$\chi(S, \mathrm{End}_0 V) = \int_S \left(s d c_2(V) - \frac{s^2 - 1}{24} d^3\right) = \int_A \left(s d \cdot i_* c_2(V) - \frac{s^2 - 1}{24} d^4\right).$$
For $s = 2$, this reproduces $\chi(\mathrm{End}_0 V) = \int_S (2 d c_2 - d^3/8)$. Substituting the target $i_* c_2(V) = \frac{s}{24} d^3 + \frac{q}{6} D'^3$ produces a **rank-independent cancellation** of $s^2 d^4/24$:
$$\chi(S, \mathrm{End}_0 V) = \int_A \left(\frac{d^4}{24} + \frac{s q}{6} d \cdot D'^3\right) = \frac{I_0}{4} a b \Big(a b + 2 s q (a^2 + b^2)\Big),$$
where $I_0 = \int_A \theta_1^2 \theta_2^2 \ge 4$ ($I_0 = 4$ for principally polarized $A_1 \times A_2$).

---

### 3. Single Indecomposable Null-Correlation Pullback Realizes the Exact Target

On $\mathbb{P}^3$, the rank-2 null-correlation bundle $N$ has $\mathrm{ch}(N) = 2 - H^2$ ($c_1 = 0$, $c_2 = H^2$). For a finite morphism $f: S \to \mathbb{P}^3$ with $f^* H = h = u\theta_1 + v\theta_2$ ($u, v > 0$), we have $i_* c_2(f^* N) = d \cdot h^2$:
$$d \cdot h^2 = (2auv + bu^2)\theta_1^2\theta_2 + (av^2 + 2buv)\theta_1\theta_2^2.$$
In the basis $(\theta_1^2 \theta_2, \theta_1 \theta_2^2)$, the ratio $(2auv + bu^2)/(av^2 + 2buv)$ is strictly increasing in $x = u/v$ and sweeps $(0, \infty)$. Eliminating $q$ between the two components of $d \cdot h^2 = \frac{1}{12} d^3 + \frac{q}{6} D'^3$ yields the homogeneous degree-4 compatibility equation:
$$(b^2 - a^2)(ab - 8uv) + 4ab(u^2 - v^2) = 0.$$
Setting $u = v = m$ kills the second term and gives the exact family:
$$a b = 8 m^2 \quad (a \neq b), \qquad q = \frac{1}{4}.$$
For example, choosing $m = 2$, $a = 4$, $b = 8$:
- $h = 2(\theta_1 + \theta_2)$ is **basepoint-free** on $A_1 \times A_2$ (by Lefschetz's theorem for $2\theta_i$), so a general 4-dimensional linear system defines a finite morphism $f: S \to \mathbb{P}^3$ of degree $\int_S h^3 = 1920$.
- $d/2 = 2\theta_1 + 4\theta_2$ is an **integral** divisor class, so $M = \mathcal{O}_S(d/2)$ is an honest untwisted line bundle.
- $V = f^* N$ is a **single** rank-2 $\mu_h$-semistable (generically simple) bundle realizing $\mathrm{ch}(E) = 2d - \frac{1}{24} D'^3$ **without any direct sum**.

---

### 4. Hard Semiregularity No-Go Theorem for Centered Divisor Sheaves

Despite the positive Chern-character realization above, semiregularity fails catastrophically for **every** simple centered divisor sheaf with $q > 0$.

**Theorem (Obstruction-Space Blowup for Simple Centered Divisor Sheaves).**  
Let $A$ be an abelian fourfold, $i: S \hookrightarrow A$ a smooth ample divisor of class $d$, $M \in \mathrm{Pic}(S)$ (or twisted half-line bundle) with $c_1(M) = d/2$, and $V$ a **simple** rank-$s$ vector bundle ($s \ge 2$) on $S$ with $c_1(V) = 0$ and $i_* c_2(V) = \frac{s}{24} d^3 + \frac{q}{6} D'^3$. Let $E = i_*(V \otimes M)$. Then:
$$\mathrm{ext}^2_A(E, E) = 12 + \frac{1}{12}\int_A d^4 + \frac{s q}{3}\int_A d \cdot D'^3 + 2\,\mathrm{ext}^1_0(E, E).$$

**Proof.**
1. By the projection formula and local freeness of $V \otimes M$ on $S$, $\mathcal{R}\mathcal{H}om_A(E, E) \cong i_*\big(\mathcal{E}nd(V) \otimes (L i^* i_* \mathcal{O}_S)^\vee\big)$. Since $\mathrm{char}(\mathbb{C}) = 0$, the trace splitting $\mathcal{E}nd(V) = \mathcal{O}_S \oplus \mathcal{E}nd_0(V)$ splits $\mathrm{RHom}_A(E, E)$ as a direct sum:
   $$\mathrm{RHom}_A(E, E) \cong \mathrm{RHom}_A(i_* \mathcal{O}_S, i_* \mathcal{O}_S) \;\oplus\; \mathrm{RHom}_0(E, E).$$
2. Applying $\mathrm{Hom}_A(-, i_* \mathcal{O}_S)$ to $0 \to \mathcal{O}_A(-S) \to \mathcal{O}_A \to i_* \mathcal{O}_S \to 0$ and using Kodaira vanishing $H^{>0}(A, \mathcal{O}_A(S)) = 0$ kills all connecting maps $H^j(S, \mathcal{O}_S) \to H^j(S, \mathcal{O}_S(S))$, yielding exact dimensions:
   $$\mathrm{ext}^0(i_* \mathcal{O}_S, i_* \mathcal{O}_S) = 1, \qquad \mathrm{ext}^1(i_* \mathcal{O}_S, i_* \mathcal{O}_S) = \frac{1}{24}\int_A d^4 + 7, \qquad \mathrm{ext}^2(i_* \mathcal{O}_S, i_* \mathcal{O}_S) = 12.$$
   (In particular, in the two-row spectral sequence $\mathrm{ext}^2(E, E) = 12 + 2k - r_0 - r_1$, Grothendieck–Verdier duality forces $r_0 = r_1$, and Kodaira vanishing forces $r_0^{\mathrm{tr}} = 0$.)
3. For the traceless summand, $[(L i^* i_* \mathcal{O}_S)^\vee] = [\mathcal{O}_S] - [K_S]$ in $K_0(S)$. By Serre duality on the threefold $S$ for the self-dual bundle $\mathrm{End}_0(V)$, $\chi(S, \mathrm{End}_0(V) \otimes K_S) = -\chi(S, \mathrm{End}_0(V))$, so $\chi_0(E, E) = 2\,\chi(S, \mathrm{End}_0(V))$.
4. By Serre duality on $A$ ($K_A = \mathcal{O}_A$), $\chi_0(E, E) = 2\,\mathrm{ext}^0_0 - 2\,\mathrm{ext}^1_0 + \mathrm{ext}^2_0$. Simplicity of $V$ gives $\mathrm{ext}^0_0 = h^0(\mathrm{End}_0 V) = 0$, hence
   $$\mathrm{ext}^2_0(E, E) = 2\,\chi(S, \mathrm{End}_0 V) + 2\,\mathrm{ext}^1_0(E, E).$$
5. Adding $\mathrm{ext}^2(i_* \mathcal{O}_S, i_* \mathcal{O}_S) = 12$ and substituting $\chi(S, \mathrm{End}_0 V) = \int_A\big(\frac{d^4}{24} + \frac{s q}{6} d \cdot D'^3\big)$ completes the proof. $\square$

**Consequences:**
- **Absolute Failure of Semiregularity for $q > 0$:** In the split fourfold model ($I_0 \ge 4$, $a \neq b \ge 1$, $s \ge 2$),
  $$\mathrm{ext}^2_A(E, E) \ge 12 + \frac{I_0}{2} a^2 b^2 + I_0 s q a b (a^2 + b^2).$$
  - Even for minimal odd $(a, b) = (1, 2)$ (requiring a twisted half-line bundle): $\mathrm{ext}^2 \ge 20 + 80q > 20$ strictly (so the exact rank-20 target $\mathrm{ext}^2 = 20$ is **impossible**).
  - For minimal even $(a, b) = (2, 4)$ (honest line bundle $M$): $\mathrm{ext}^2 \ge 140 + 1280q \gg 28 = \dim(H^{0,2} \oplus H^{1,3} \oplus H^{2,4})$, forcing $\dim \ker(\sigma) \ge 112$.
  - For our explicit basepoint-free null-correlation pullback $(a,b,u,v,q) = (4,8,2,2,1/4)$: $\mathrm{ext}^2 \ge 7180$ against a $28$-dimensional semiregularity codomain!
  - **Scaling backfires:** Scaling $d \mapsto m d$ multiplies $\mathrm{ext}^2(E, E)$ by $m^4$ while $\dim \mathrm{codom}(\sigma) = 28$ is fixed.
- **Bogomolov & BMT Inequalities vs. $q < 0$:**
  - For $q > 0$, both classical Bogomolov ($\int_S c_2(V) \cdot H \ge 0$) and the Bayer–Macrì–Toda cubic discriminant $4(H \cdot \mathrm{ch}_2^B)^2 - 6(H^2 \cdot \mathrm{ch}_1^B)\mathrm{ch}_3^B = 2(H c_2)(s H^3 t^2 + 2 H c_2) \ge 0$ are satisfied automatically. The true obstruction for $q > 0$ is **not** Bogomolov/BMT, it is **obstruction-space blowup** ($\mathrm{ext}^2 \gg 28$).
  - For $q < 0$ (positive cubic $C = +|q| D'^3/6$, where $\chi(E, E) < 0$), Bogomolov imposes a hard no-go for $q < -\frac{s}{4}\max(a/b, b/a)$ (where $\int_S c_2(V) \cdot H < 0$ for all ample $H$). Inside the narrow window $-\frac{sab}{2(a^2+b^2)} \le q \le -\frac{I_0 a^2 b^2 - 16}{2 I_0 s a b (a^2 + b^2)}$ (e.g., $[-0.400, -0.094]$ for $a=2, b=4, s=2$), HRR alone does not forbid $\mathrm{ext}^2 = 20$, but $C$ has the opposite sign to the Markman secant target and no rigid/semiregular bundle construction exists there.

---

## Track B: Ganz Fano-of-Lines, Blowup, and Cayley Realizations

### 1. Cylinder Map Shift & Normal-Bundle Retraction Criterion

For a smooth $f$-dimensional Fano scheme $Y = F_1(X)$ of lines on a smooth $n$-dimensional hypersurface $X \subset \mathbb{P}^{n+1}$ with incidence $I = \{(l, x) \in Y \times X : x \in l\}$ ($p: I \to Y$ a $\mathbb{P}^1$-bundle of relative dimension $b = 1$, $q: I \to X$ of codimension $a = n - f - 1$), the cylinder map
$$\Phi = q_* p^* : H^{2p}(Y, \mathbb{Q}) \longrightarrow H^{2(p + n - f - 1)}(X, \mathbb{Q})$$
lands in the middle cohomology $H^n(X, \mathbb{Q})$ if and only if
$$n = 2f + 2 - 2p.$$
At this forced dimension, $a = f + 1 - 2p$:
- For **middle Hodge classes** on an even-dimensional $Y$ ($f = 2p$, including Weil fourfolds $f=4, p=2 \implies n=6$ and Weil sixfolds $f=6, p=3 \implies n=8$): $n = f + 2$ and $a = 1 = b$, barely meeting the normal-bundle dimension criterion $a \le b$ (`Hodge_Round2.md` #4).
- For **non-middle classes** $p < f/2$ (e.g. $f=6, p=2 \implies n=10$): $a = f + 1 - 2p \ge 3 > b = 1$, so the embedded normal-bundle retraction criterion fails outright.

---

### 2. Exact Griffiths Residue & Cohomological Obstructions for Weil Fourfolds ($n = 6$, $X_d \subset \mathbb{P}^7$)

Using the exact Poincaré polynomial $((1 - t^{d-1})/(1 - t))^8$ of the Jacobian ring $R_F$ of a smooth 6-fold hypersurface $X_d \subset \mathbb{P}^7$:

| $d$ | $\mathrm{exp\_dim}\,F_1(X_d) = 11 - d$ | $h^{6,0}$ | $h^{5,1}$ | $h^{4,2}$ | $h^{3,3}_{\mathrm{prim}}$ | $b_6(X_d)$ | Hodge level |
|---:|---:|---:|---:|---:|---:|---:|---:|
| $2$ | $9$ | $0$ | $0$ | $0$ | $1$ | $2$ | $0$ |
| $3$ | $8$ | $0$ | $0$ | $8$ | $70$ | $87$ | $2$ |
| $4$ | $7$ | $0$ | $1$ | $266$ | $1{,}107$ | $1{,}642$ | $4$ |
| $5$ | $6$ | $0$ | $36$ | $2{,}472$ | $8{,}092$ | $13{,}109$ | $4$ |
| $6$ | $5$ | $0$ | $330$ | $13{,}140$ | $38{,}165$ | $65{,}106$ | $4$ |
| $7$ | $4$ | $0$ | $1{,}708$ | $50{,}288$ | $135{,}954$ | $239{,}947$ | $4$ |
| **$8$** | **$3$** | **$1$** | **$6{,}371$** | **$154{,}645$** | **$398{,}567$** | **$720{,}602$** | **$6$** |
| $9$ | $2$ | $8$ | $19{,}160$ | $406{,}568$ | $1{,}012{,}664$ | $1{,}864{,}137$ | $6$ |
| $10$ | $1$ | $36$ | $49{,}428$ | $949{,}860$ | $2{,}306{,}025$ | $4{,}304{,}674$ | $6$ |

This table and standard Lefschetz theorems establish **three hard obstructions**:

1. **Strict Degree Bound $d \ge 8$ (Impossibility of $d \le 7$):**
   - $F_1(X_d) \subset \mathrm{Gr}(2, 8)$ is the zero locus of a section of the rank-$(d+1)$ vector bundle $\mathrm{Sym}^d(\mathcal{S}^\vee)$ on the $12$-dimensional Grassmannian $\mathrm{Gr}(2, 8)$. By Krull's principal ideal theorem, every nonempty component of $F_1(X_d)$ has dimension $\ge 11 - d$. Thus $\dim F_1(X_d) = 4$ forces $d \ge 7$.
   - **Exclusion of $d = 7$:** If $d = 7$, then $F_1(X_7)$ has the *expected* dimension $4$, so it is the zero locus of a **regular** section of the ample rank-$8$ vector bundle $\mathrm{Sym}^7(\mathcal{S}^\vee)$ on $\mathrm{Gr}(2, 8)$. By the **Sommese–Lazarsfeld Lefschetz theorem for ample vector bundles**, $H^i(\mathrm{Gr}(2,8), \mathbb{Z}) \xrightarrow{\sim} H^i(F_1(X_7), \mathbb{Z})$ for $i < 4$. In particular, $H^1(F_1(X_7), \mathbb{Z}) = 0$, contradicting $H^1(A, \mathbb{Z}) \cong \mathbb{Z}^8$.
   - Hence any smooth hypersurface $X_d \subset \mathbb{P}^7$ with $F_1(X_d) \cong A$ MUST have **$d \ge 8$** (excess dimension), so $X_d$ is Calabi–Yau ($d=8$) or of **general type** ($d \ge 9$) with $h^{3,3}_{\mathrm{prim}}(X_d) \ge 398{,}567$ and $b_6(X_d) \ge 720{,}602$.

2. **Non-Embedding Theorem for $q: I \to X_d$:**
   - Suppose $q: I \to X_d$ were an embedding (i.e., the lines parameterized by $A$ were pairwise disjoint). Then $q(I) \subset X_d$ would be a smooth divisor in a smooth 6-fold hypersurface $X_d \subset \mathbb{P}^7$.
   - By Grothendieck–Lefschetz, $\mathrm{Pic}(X_d) = \mathbb{Z} \cdot H$, so $q(I) \in |m H|$ ($m \ge 1$) is **ample** in $X_d$.
   - By the Lefschetz hyperplane theorem applied to $q(I) \subset X_d$, $0 = H^1(X_d, \mathbb{Z}) \xrightarrow{\sim} H^1(I, \mathbb{Z}) \cong H^1(A, \mathbb{Z}) = \mathbb{Z}^8$, a **contradiction**.
   - Therefore, $q: I \to X_d$ can **never** be an embedding: the lines in $A = F_1(X_d)$ must intersect, and the naive normal-bundle retraction formula $p_* q^* q_* p^*(\alpha) = p_*(c_1(N) p^* \alpha)$ fails (acquiring an uncontrolled residual incidence correspondence $[D_{\mathrm{inc}}]_*(\alpha)$).

3. **Ambient Dimension Mismatch in Ganz (`2612.00619v1`):**
   - Ganz's realization theorem embeds an arbitrary projective scheme $Y$ as $F_1(X)$ for *some* smooth hypersurface $X \subset \mathbb{P}^{N+1}$ of high dimension $N$ and high degree $d$ (to control smoothness and eliminate extraneous lines). It does **not** achieve the razor-thin dimension lock $N = 6$ ($n = 2f + 2 - 2p$). Whenever $N > 6$, $2(2 + N - 5) = 2N - 6 > N$, so $\Phi(H^4(A)) \subset H^{2N-6}(X) \cong \mathbb{Q}$ collapses to rank $\le 1$ and destroys all Hodge-theoretic information on the 2-dimensional Weil sector $W$.

---

### 3. Left Inverse Conditional on $\Phi(W)_{\mathrm{prim}} \neq 0$, and Why Track B Is a Faithful Tautology

- **Conditional Left Inverse:** Suppose $A = F_1(X_d)$ *were* realized at $n = 6$ ($d \ge 8$) AND $\Phi(W)_{\mathrm{prim}} \neq 0$ in $H^{3,3}_{\mathrm{prim}}(X_d)$. Because the Hodge–Riemann intersection pairing on $H^{3,3}_{\mathrm{prim}}(X_d)$ is **negative definite** ($(-1)^{6/2} = -1$), $\int_A w \cdot (\Phi^* \Phi_{\mathrm{prim}}(w)) = \int_{X_d} \Phi_{\mathrm{prim}}(w)^2 < 0$ for any $w \in W$ with $\Phi_{\mathrm{prim}}(w) \neq 0$. Combined with the algebraic Weil projector $P$ on $A$, $P \Phi^* \Phi_{\mathrm{prim}} P$ would be a nonzero (hence invertible on the 2-dimensional irreducible $\mathrm{End}(A)$-module $W$ if $\mathrm{End}$-equivariant, or at least nondegenerate on $W$) algebraic endomorphism of $W$, yielding an algebraic left inverse on $W$. However, **nonvanishing of $\Phi(W)_{\mathrm{prim}}$ is completely unproved**.
- **Blowup & Cayley Retractions:** Both `Hodge_Round2.md` #2 ($S_i T_i = \mathrm{id}$ on $B = \mathrm{Bl}_A \mathbb{P}^{10}$, $c=6, i=3$) and #3 ($\pi_* c_{r-1}(N) = (-1)^{r-1} \implies ST = \mathrm{id}$ on $H \subset \mathbb{P}(V^\vee)$) are verified and classical.
- **Why Passing from $A$ to $X_d$ (or $B$, or $H$) Is a Faithful Tautology:**
  - The Hodge Conjecture for smooth hypersurfaces $X_d \subset \mathbb{P}^7$ of degree $d \ge 8$ is completely open and strictly harder than for abelian fourfolds. A general $X_d$ has $\mathrm{Hdg}^3(X_d) = \mathbb{Q} H^3$; the extra Hodge class $\Phi(w)$ exists *solely* because $X_d$ contains $F_1(X_d) = A$.
  - Any algebraic 3-cycle on $X_d$ built from lines in $F_1(X_d)$ is literally $\Phi([Z])$ for a 2-cycle $Z \subset A$ (circular), while non-line 3-cycles on a general-type degree-$d \ge 8$ 6-fold with $b_6 \ge 720{,}602$ have no known construction mechanism (and lose the group law, endomorphism ring, Shimura variety, and Fourier–Mukai tools of $A$).
  - Likewise, using Ganz's `2612.00619v1` to *refute* Hodge via undecidable $F_1(X)$ fails because algebraicity on any *fixed* complex projective variety $X$ is nonuniformly decidable (`proof_dossier.md` §5), and realizing a pathological scheme as $F_1(X)$ supplies no mechanism to force a Hodge class on $X$ to be non-algebraic.

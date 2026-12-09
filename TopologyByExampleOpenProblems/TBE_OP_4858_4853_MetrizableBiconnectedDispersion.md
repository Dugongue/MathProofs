# TBE-OP-4858 & TBE-OP-4853: Countable Dispersion Sets in Metrizable Biconnected Spaces

## 1. Verdicts

| Problem | Lean Declaration | Verdict |
| :--- | :--- | :--- |
| **TBE-OP-4858** | `SharpnessSeparableBiconnectedCountableDispersionSet` | **INDEPENDENT OF ZFC** (True under `ZFC + CH`; False under `ZFC + MA + (𝔠 = ℵ₂)`). *(Currently labeled `Type A (ZFC)` in `FrontierMined.lean`.)* |
| **TBE-OP-4853** | `SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet` | **OPEN / BLOCKED** (exact proof and counterexample obstructions documented in Section 4). |

---

## 2. Exact Lean 4 Statements & Audit

In `lean/TopologyByExample/OpenProblems/FrontierMined.lean` (lines 669–682):
```lean
def SharpnessSeparableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], SeparableSpace X → MetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X

def SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCompletelyMetrizableSpace X →
    BiconnectedSpace X → HasCountableDispersionSet X
```
Both sharpen `PolishBiconnectedDispersion.hasCountableDispersionSet_of_polishSpace_biconnected` (`PolishSpace X → BiconnectedSpace X → HasCountableDispersionSet X`), dropping completeness (TBE-OP-4858) or separability (TBE-OP-4853). All definitions (`BiconnectedSpace`, `HasCountableDispersionSet`, `SeparableSpace`, `MetrizableSpace`, `IsCompletelyMetrizableSpace`) are clean, with no formalization bugs or vacuities. Note that both existing CH counterexamples in the catalogue (`MillerBiconnectedSet` and `Conj5Complete.Space hCH`) **do** have countable dispersion sets.

---

## 3. Independence of TBE-OP-4858 (`SharpnessSeparableBiconnectedCountableDispersionSet`)

### Part A: Proof under `ZFC + CH`

**Theorem A.** *Assume CH ($\mathfrak{c} = \aleph_1$). Every separable metrizable biconnected space $X$ has a countable dispersion set.*

*Proof.*
1. Since $X$ is separable and metrizable, $X$ is second countable (`SecondCountableTopology X`) and completely normal (`CompletelyNormalSpace X`).
2. Suppose for contradiction that $X$ has no countable dispersion set: for every countable $A \subseteq X$, $A^c$ is not totally disconnected.
3. For each countable $A \subseteq X$, $A^c$ contains a nontrivial preconnected subset. By `BiconnectedSpace X`, any two nontrivial preconnected subsets of $X$ intersect, so $A^c$ has a unique maximal nontrivial preconnected subset $C(A)$ with $A \subseteq B \implies C(B) \subseteq C(A)$.
4. Since $X$ is second countable, the open cover $\bigcup_{A \text{ countable}} (\overline{C(A)})^c$ has a countable subcover $\bigcup_{n \in \mathbb{N}} (\overline{C(A_n)})^c$ (`isOpen_iUnion_countable`). Set $A_0 = \bigcup_{n \in \mathbb{N}} A_n$ (countable). Then $\overline{C(A_0)} \subseteq \overline{C(B)}$ for every countable $B \subseteq X$.
5. Let $Y = C(A_0)$ with the subspace topology. Then $Y$ is nontrivial, second countable, metrizable (hence completely normal), and biconnected.
6. **Claim:** $Y$ has **no countable closed separator**.
   If $S \subseteq Y$ is countable and closed with $Y \setminus S = U \cup V$ (disjoint nonempty open $U, V \subseteq Y$), set $B = A_0 \cup \mathrm{val}'' S$ (countable). Then $C(B) \subseteq C(A_0) = Y$ misses $\mathrm{val}'' S$, so $E = \mathrm{val}^{-1}(C(B))$ lies in $U$ or $V$, say $E \subseteq U$. Picking $x \in V$ and open $O \subseteq X$ with $O \cap Y = V$ gives $C(B) \cap O = \emptyset$, so $x \notin \overline{C(B)}$, contradicting $x \in Y \subseteq \overline{C(A_0)} \subseteq \overline{C(B)}$.
7. Let $\mathcal{G} = \{S \subseteq Y : \mathrm{ClosedSeparator}\; S\}$. By second countability, $|\mathcal{G}| \le |\{S \subseteq Y : \mathrm{IsClosed}\; S\}| \le 2^{\aleph_0} = \mathfrak{c}$ (`mk_closed_le_continuum`, which requires only `SecondCountableTopology`). By Step 6, every $S \in \mathcal{G}$ is uncountable, so by **CH**, $|S| \ge \aleph_1 = \mathfrak{c}$.
8. Since $Y$ is nontrivial, $T_1$, and connected, $Y$ is infinite; pick disjoint 2-element sets $A'_0, B'_0 \subseteq Y$. By Bernstein's transfinite recursion (`exists_disjoint_transversals_of_continuum_family` in `CompactBiconnectedObstructions.lean`, pure set theory), there exist disjoint $A, B \subseteq Y$ containing $A'_0, B'_0$ and meeting every $S \in \mathcal{G}$.
9. By `isPreconnected_of_forall_closedSeparator_inter_nonempty` (which requires only `CompletelyNormalSpace`), both $A$ and $B$ are nontrivial and preconnected, contradicting `BiconnectedSpace Y`. $\blacksquare$

### Part B: Counterexample under `ZFC + MA + (𝔠 = ℵ₂)`

**Theorem B.** *Assume $\mathrm{MA} + (\mathfrak{c} = \aleph_2)$. There exists a planar (hence separable metrizable) biconnected space $M \subset \mathbb{R}^2$ such that $M \setminus S$ is nontrivial and connected for every countable $S \subset M$.*

*Proof.*
Under $\mathrm{MA} + (\mathfrak{c} = \aleph_2)$, we have $2^{\aleph_1} = 2^{\aleph_0} = \mathfrak{c} = \aleph_2$ and $\mathrm{cov}(\mathcal{M}) = \aleph_2 > \aleph_1$. Let $K \subset \mathbb{R}^2$ be the Knaster bucket-handle continuum (`MillerPlane.carrier`), whose intersection with the open strip $\mathbb{R} \times (-1, 1)$ is the vertical Cantor strip $W := C \times (-1, 1)$.

1. **$\aleph_1$-dense independent seed:** By $\omega_1$-recursion (avoiding the meagre union of $\le \aleph_0$ occupied composants and the countably many one-sided isolated Cantor coordinates at each step), construct $D \subset K$ of size $\aleph_1$ that is $\aleph_1$-dense in $K$ and meets each composant of $K$ in at most one point (hence distinct points of $D$ in $W$ have pairwise distinct $x$-coordinates).

2. **Enumerations of length $\omega_2$:**
   - Let $\mathcal{B}$ be the set of all closed connected planar sets $B \subset \mathbb{R}^2$ whose trace separates $K$ and which satisfy $|B \cap D| \le \aleph_0$. Since $|\mathcal{B}| \le 2^{\aleph_0} = \aleph_2$, enumerate $\mathcal{B} \times \omega_1$ as $\{(B_\alpha, \xi_\alpha) : \alpha < \omega_2\}$.
   - Let $\mathcal{T}$ be the set of all subsets $\delta \subseteq D$ that are $\aleph_1$-dense in some strip rectangle $R_\delta = (l_\delta, r_\delta) \times (c_\delta, d_\delta)$ meeting $W = C \times (-1, 1)$ with $-1 \le c_\delta < d_\delta \le 1$. Since $|\mathcal{T}| \le 2^{\aleph_1} = \aleph_2$, enumerate $\mathcal{T}$ as $\{\delta_\alpha : \alpha < \omega_2\}$.

3. **Transfinite recursion of length $\omega_2$:** At stage $\alpha < \omega_2$, given previous points $P_{<\alpha} = \{p_\beta : \beta < \alpha\}$ and previous local separating curves $\Gamma_{<\alpha} = \{\gamma_\beta : \beta < \alpha\}$ (each $\gamma_\beta \subset \mathbb{R} \times (-1, 1)$ formed by continuous functions `lower_β < upper_β` on $[l'_\beta, r'_\beta]$ with vertical caps at $l'_\beta, r'_\beta \notin C$, such that $\gamma_\beta \cap \delta_\beta$ meets every nonempty clopen $U \subseteq C_\beta := C \cap [l'_\beta, r'_\beta]$ in $\aleph_1$ points):

   - **(a) Fresh point $p_\alpha \in (B_\alpha \cap K) \setminus (D \cup P_{<\alpha} \cup \bigcup_{\beta < \alpha} \gamma_\beta)$ in a fresh composant:**
     Since each composant of $K$ is meagre and $\mathrm{cov}(\mathcal{M}) = \aleph_2 > \aleph_1$, pick a composant avoiding the $\le \aleph_1$ occupied composants of $D \cup P_{<\alpha}$ and the countably many exceptional Cantor coordinates. Because this composant is connected and dense in $K$, it meets the separator $B_\alpha$ at some $p \in B_\alpha \cap K$.
     - If $p.2 \notin (-1, 1)$, then $p$ already misses every $\gamma_\beta \subset \mathbb{R} \times (-1, 1)$; set $p_\alpha = p$.
     - Otherwise $p \in C \times (-1, 1)$. Apply boundary bumping to the connected set $B_\alpha$ inside $\mathbb{R} \times (-1, 1)$ (as in `MillerFreshPoints.lean`) to obtain a nondegenerate local subcontinuum $L \subseteq B_\alpha \cap (\mathbb{R} \times (-1, 1))$ containing $p$ (every point of $L$ with $x \in C$ lies in $C \times (-1, 1) \subseteq K$).
       - *Vertical case:* $L$ contains a nondegenerate vertical segment $\{x\} \times [a, b] \subset K$ in $p$'s fresh composant. Each $\gamma_\beta$ meets $\{x\} \times \mathbb{R}$ in at most $2$ points, so $\bigcup_{\beta < \alpha} \gamma_\beta$ meets $L$ in at most $\aleph_1 < \aleph_2 = |[a, b]|$ points; pick $p_\alpha \in L \setminus \bigcup_{\beta < \alpha} \gamma_\beta$.
       - *Horizontal case:* $\pi_1(L) \cap C$ contains a nonempty clopen $U_0 \subseteq C$. For each $\beta < \alpha$, $\pi_1(\gamma_\beta \cap B_\alpha) \cap C$ is closed and **nowhere dense** in $C$: if it contained a nonempty clopen $U' \subseteq C_\beta$, then the closed sets $F_1 = \{x \in U' : (x, \mathrm{lower}_\beta(x)) \in B_\alpha\}$ and $F_2 = \{x \in U' : (x, \mathrm{upper}_\beta(x)) \in B_\alpha\}$ would cover $U'$, so by Baire category one of them would contain a nonempty clopen $U'' \subseteq U' \subseteq C_\beta$, forcing $|B_\alpha \cap \delta_\beta| \ge \aleph_1$ and contradicting $|B_\alpha \cap D| \le \aleph_0$. Since $\mathrm{cov}(\mathcal{M}) > \aleph_1$, pick $x \in U_0$ outside all $\le \aleph_1$ nowhere dense sets $\pi_1(\gamma_\beta \cap B_\alpha) \cap C$ and all $\le \aleph_1$ occupied Cantor coordinates, and pick $p_\alpha = (x, y) \in L$.

   - **(b) Local separating curve $\gamma_\alpha$ for $\delta_\alpha$ avoiding $E_\alpha := (D \setminus \delta_\alpha) \cup P_{\le \alpha}$:**
     Choose a nonempty Cantor window $C_0 = C \cap [l', r'] \subseteq (l_{\delta_\alpha}, r_{\delta_\alpha})$ with $l', r' \notin C$, and split $(c_{\delta_\alpha}, d_{\delta_\alpha}) \subseteq (-1, 1)$ into disjoint open intervals $(c_0, m)$ and $(m, d_0)$. On each $J \in \{(c_0, m), (m, d_0)\}$, define the poset $\mathbb{P}$ of conditions $p = (\mathcal{U}, \mathcal{I}, F)$ where $\mathcal{U}$ is a finite clopen partition of $C_0$, $\mathcal{I}$ assigns a rational open interval $I_U$ with $\overline{I_U} \subseteq J$ to each $U \in \mathcal{U}$, and $F \subset \delta_\alpha \cap (C_0 \times J)$ is finite with $(x, y) \in F \cap (U \times J) \implies y \in I_U$, ordered by refinement of $\mathcal{U}$, shrinking of $I_U$, and inclusion of $F$.
     - **$\sigma$-centered (hence ccc):** There are only countably many pairs $(\mathcal{U}, \mathcal{I})$, and any finite family of conditions sharing $(\mathcal{U}, \mathcal{I})$ has common extension $(\mathcal{U}, \mathcal{I}, \bigcup F_i)$ (since points of $D \cap W$ have pairwise distinct $x$-coordinates).
     - **Dense sets ($\le \aleph_1$ many):**
       1. For each $(x, y) \in E_\alpha$, $D_{(x, y)} = \{p : x \in U \in \mathcal{U}_p \implies y \notin \overline{I_U}\}$ is dense.
       2. Enumerating $\delta_\alpha \cap (C_0 \times J) = \{d_\zeta : \zeta < \omega_1\}$, for each basic clopen $U \subseteq C_0$ and $\xi < \omega_1$, $H_{U, \xi} = \{p : \exists \zeta \ge \xi,\; d_\zeta \in F_p \cap (U \times J)\}$ is dense.
       3. For each $n \in \mathbb{N}$, $C_n = \{p : \forall U \in \mathcal{U}_p,\; \mathrm{diam}(I_U) < 1/n\}$ is dense.
     - By $\mathrm{MA}(\aleph_1)$, a generic filter yields a continuous $h : C_0 \to J$ missing $E_\alpha$ and hitting $\delta_\alpha$ in $\aleph_1$ points over every nonempty clopen $U \subseteq C_0$. Extend `lower` and `upper` continuously across the gaps $[l', r'] \setminus C_0$ (linearly on each gap, staying in $(c_0, m)$ and $(m, d_0)$) and close with vertical caps at $l', r' \notin C$. Both the gap extensions and vertical caps lie in $(\mathbb{R} \setminus C) \times (-1, 1)$, hence are disjoint from $K$, and $\gamma_\alpha$ separates $K$.

4. **Verification of $M = D \cup \{p_\alpha : \alpha < \omega_2\}$:**
   - **No countable dispersion set:** For any countable $S \subset M$ and any closed connected planar separator $B$ of $K$, either $|B \cap D| \ge \aleph_1$ or $B \in \mathcal{B}$ received $\aleph_1$ points $p_\alpha \in B \cap M$; either way $(B \cap M) \setminus S \neq \emptyset$. By `MillerGlobalSeparator`, $M \setminus S$ is connected (and of size $\aleph_2$).
   - **Widely connected:** $M$ meets every composant of $K$ in at most one point, so every nondegenerate connected subset of $M$ is dense in $K$.
   - **Biconnected:** Given any partition $M = A \sqcup B$, let $D_1 = A \cap D$ and $D_2 = B \cap D$. Let $U_1$ be the union of all open $V \subseteq W = C \times (-1, 1)$ with $|V \cap D_1| \le \aleph_0$. By second countability of $W$, $|U_1 \cap D_1| \le \aleph_0$. If $U_1 = \emptyset$, then $D_1$ is $\aleph_1$-dense in $W$ (so $D_1 \in \mathcal{T}$); if $U_1 \neq \emptyset$, then $U_1$ contains a strip rectangle $R = (l, r) \times (c, d)$ meeting $W$ with $-1 \le c < d \le 1$ in which $D_2$ is $\aleph_1$-dense (so $D_2 \in \mathcal{T}$). Thus some $\gamma_\alpha$ separates $K$ with $\gamma_\alpha \cap M$ contained entirely in $A$ (or $B$), forcing the other side to be disconnected or a subsingleton by wide connectedness. $\blacksquare$

---

## 4. Obstruction Audit for TBE-OP-4853 (`SharpnessCompletelyMetrizableBiconnectedCountableDispersionSet`)

**Verdict: `OPEN / BLOCKED`.**
1. **Proof obstruction:** Without separability, both `isOpen_iUnion_countable` (Lindelöf stabilization of $\overline{C(A)}$) and $|\{S \subseteq Y : \mathrm{IsClosed}\; S\}| \le \mathfrak{c}$ (for Bernstein's recursion) fail for completely metrizable spaces of weight $\kappa \ge \aleph_1$.
2. **Counterexample obstruction:**
   - Under CH, Theorem 3A rules out any metric amalgam over a separable metrizable biconnected carrier with singleton core fibers.
   - Under $\mathrm{MA} + (\mathfrak{c} = \aleph_2)$, lifting the $\aleph_1$-seed carrier $M$ into a `Conj5Complete`-style metric amalgam with compact Cantor witnesses $C_\beta$ (each meeting $D$ in a countably infinite set) destroys the ccc of the curve-forcing poset $\mathbb{P}$: compatibility of two conditions in a $\Delta$-system reduces to finding a free pair for a countable-valued set mapping on $\omega_1$, which fails in general.

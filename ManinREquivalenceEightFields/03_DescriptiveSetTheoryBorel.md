# Descriptive Set Theory and Borel Equivalence Relation Classification of Manin $R$-Equivalence over Local Fields

We establish three crossover theorems determining the exact descriptive set-theoretic complexity, Borel reducibility class, and definable-set hierarchy of Manin $R$-equivalence $R_Y$ on the compact Polish spaces $Y(K)$ for local fields $K$ of characteristic $0$ ($K \cong \mathbb R$, $K \cong \mathbb C$, or $[K : \mathbb Q_p] < \infty$), combining `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md` with Borel equivalence relation theory, harmonic analysis on compact groups, and effective descriptive set theory.

Throughout, for a projective scheme $X$ over a local field $K$, $X(K)$ carries its compact metrizable (Polish) $K$-analytic topology. We write $\le_B$ and $\sim_B$ for Borel reducibility and bireducibility, and $E_0$ for eventual equality on $2^{\mathbb N}$.

---

## Theorem 1 (Universal $K_\sigma$ Upper Bound and Exact Borel Reducibility Trichotomy)

### Statement
Let $K$ be a local field of characteristic $0$.

1. **($K_\sigma$ upper bound for all projective schemes.)** For every projective scheme $X$ over $K$, $R_X \subseteq X(K) \times X(K)$ is a **$K_\sigma$ equivalence relation** (a countable union of compact subsets of $X(K)^2$; hence $F_\sigma$, i.e., $\mathbf{\Sigma}^0_2$, and Borel reducible to Rosendal's universal $K_\sigma$ equivalence relation $E_{K_\sigma}$). Every $R_X$-class $[x]_{R, X(K)}$ is $K_\sigma$ in $X(K)$.
2. **(Simultaneous local-field Borel reducibility trichotomy.)** There exist three explicit smooth projective geometrically integral canonically polarized varieties $Y_{\mathrm{sm}}, Y_{E_0}, Y_{\mathrm{nh}}$ over $\mathbb Q$ such that, for **every** local field $K$ of characteristic $0$:
   - **(a) Closed / smooth:** $R_{Y_{\mathrm{sm}}}$ is closed (hence smooth, $R_{Y_{\mathrm{sm}}} \le_B \operatorname{id}(\mathbb R)$) on $Y_{\mathrm{sm}}(K)$.
   - **(b) Hyperfinite and non-smooth ($E_0$-bireducible):** $R_{Y_{E_0}}$ is essentially countable, hyperfinite, and non-smooth on $Y_{E_0}(K)$, i.e., $R_{Y_{E_0}} \sim_B E_0$.
   - **(c) Non-hyperfinite (strictly above $E_0$):** For $Y_{\mathrm{nh}} = Y$ of `EightManinClassTheorems/EightManinClassTheorems.md`, its closed $R_Y$-saturated fibre $Z(K) \subseteq Y(K)$ has $R_Z = R_Y|_{Z(K)}$ essentially countable and non-hyperfinite, whence $E_0 <_B R_Z \le_B R_{Y_{\mathrm{nh}}}$. Replacing the hypersurface envelope with the singleton-curve envelope of `UniversalManinREquivalence/UniversalRChains.md` (§3) yields $\widetilde Y_{\mathrm{nh}}/\mathbb Q$ for which $R_{\widetilde Y_{\mathrm{nh}}}$ is **globally** essentially countable and strictly above $E_0$ on $\widetilde Y_{\mathrm{nh}}(K)$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§3, Appendix); `UniversalManinREquivalence/UniversalRChains.md` (§§1–3).
- Dougherty–Jackson–Kechris (1994, Thm. 5.1 & Cor. 8.2); Harrington–Kechris–Louveau (1990); Rosendal (2005); Pontryagin duality / Peter–Weyl; Banach–Alaoglu.

### Proof

**(1)** Fix $X_{\mathrm{red}} \subseteq \mathbb P^M_K$ cut out by $G_1, \dots, G_r$. For each $d \ge 0$, identify $\mathbb P^{N_d}(K)$ ($N_d = (M+1)(d+1)-1$) with nonzero tuples $F = (F_0, \dots, F_M)$ of degree-$d$ binary forms up to $K^\times$. The locus $V_d(K)$ of tuples landing in $X$ is compact; the basepoint locus $B_d(K)$ is Zariski-closed (by properness of $\mathbb P^1$), so $U_d(K) = V_d(K) \setminus B_d(K) = \bigcup_{m \ge 1} C_{d,m}$ is $\sigma$-compact with $C_{d,m} = \{u \in V_d(K) : \rho_d(u, B_d(K)) \ge 1/m\}$ compact (and $C_{0,m} = V_0(K)$). The evaluation maps $\operatorname{ev}_0, \operatorname{ev}_\infty$ are continuous on $U_d(K)$. For each $\ell \ge 1$, $\mathbf d \in \mathbb N^\ell$, $\mathbf m \in \mathbb Z_{\ge 1}^\ell$, the chain locus $K_{\ell, \mathbf d, \mathbf m} \subseteq \prod C_{d_i, m_i}$ is closed (hence compact), so its continuous image $R_{\ell, \mathbf d, \mathbf m} = \{(\operatorname{ev}_0(f_1), \operatorname{ev}_\infty(f_\ell))\}$ is compact in $X(K)^2$. Taking the countable union gives $R_X$ as $K_\sigma$, and each section $[x]_{R, X(K)}$ is $K_\sigma$.

**(2a)** Take $Y_{\mathrm{sm}}$ to be the unconditional diagonal-graph variety ($W_D = A$) of `UniversalManinREquivalence/UniversalRChains.md` (§§1–3, §5). Since $T(\mathbb A_{\mathbb Q})^{\mathrm{\acute et}, \mathrm{Br}} \ne \varnothing$, $T(K) \ne \varnothing$ for every char-$0$ local field $K$, so $W(K)$ surjects onto $A(K)^2$, collapsing $Z_{\mathrm{sm}}(K)$ to a single $R$-class while $R_{Y_{\mathrm{sm}}}$ is equality outside $Z_{\mathrm{sm}}(K)$. Thus $R_{Y_{\mathrm{sm}}} = \Delta_{Y_{\mathrm{sm}}(K)} \cup (Z_{\mathrm{sm}}(K) \times Z_{\mathrm{sm}}(K))$ is closed and smooth.

**(2b)** Form the graph variety $Z_0$ of $(E, \{x \mapsto x + P\})$ (`EightManinClassTheorems.md` Appendix) and embed it as the unique exceptional fibre of $Y_{E_0}$ via `UniversalRChains.md` (§3). The piecewise-regular decoding retraction reduces $R_{Y_{E_0}}$ to $E_{\mathbb Z P}^{E(K)} \sqcup \Delta_{Y_{E_0}(K) \setminus Z_0(K)}$, which is a Borel $\mathbb Z$-action orbit relation, hence hyperfinite ($R_{Y_{E_0}} \le_B E_0$). Conversely, $G := \overline{\mathbb Z P} \subseteq E(K)$ is an infinite compact metrizable abelian group (since $P$ has infinite order), so its normalized Haar measure $\nu_G$ is atomless, and translation by $P$ is ergodic on $(G, \nu_G)$ by Pontryagin duality / Peter–Weyl (any non-trivial character $\chi$ has $\chi(P) \ne 1$ by density of $\mathbb Z P$). Ergodicity with an atomless measure excludes any Borel reduction to $\mathbb R$, so $E_{\mathbb Z P}^G$ is non-smooth, giving $E_0 \le_B R_{Y_{E_0}}$ by Harrington–Kechris–Louveau.

**(2c)** On $Y_{\mathrm{nh}} = Y$ of `EightManinClassTheorems.md`, $Z(K)$ is closed and $R_Y$-saturated, and $R_Z \sim_B R_Z|_{B(K)}$ is a CBER (uniformly bounded degree). On $A_1 := E^2 \times \{O\}^6 \times \{(O,O)\} \subseteq B$, $\Delta(F_r) \le H$ ($r \ge 2$) acts by $\mathrm{SL}_2(\mathbb Z)$-automorphisms preserving Haar measure $\mu$ on $E(K)^2$. For every $g \in F_r \setminus \{I\}$, $K_g = \ker(g - I)$ has infinite index in $E(K)^2$ (using the identity torus $(E(K)^0)^2$ for $K = \mathbb R, \mathbb C$, and the formal logarithm open subgroup $U^2 \cong \mathcal O_K^2$ for $[K:\mathbb Q_p]<\infty$), so $\mu(K_g) = 0$ and the action is essentially free. If $R_Y \le_B E_0$, then $R_Z|_{A_1(K)}$ and hence its subrelation $E_{F_r}^{E(K)^2}$ would be hyperfinite ($E_{F_r}^{X_0} = \bigcup_n E_n$ with finite $E_n$ on a $\mu$-conull free set $X_0$). Averaging $f \in \ell^\infty(F_r)$ over the finite sets $A_n(x) = \{\gamma \in F_r : \gamma \cdot x \mathrel{E_n} x\}$ and integrating against $\mu$ gives states $m_n \in (\ell^\infty(F_r))^*$ with $|m_n(R_s f) - m_n(f)| \le 2\|f\|_\infty \mu(X_0 \setminus \{x : s^{-1}\cdot x \mathrel{E_n} x\}) \to 0$. Any weak-$*$ cluster point (Banach–Alaoglu) is a right-invariant mean on $F_r \supseteq F_2$, contradicting the paradoxical decomposition of $F_2$. Hence $E_0 <_B R_Z \le_B R_Y$. Applying `UniversalRChains.md` (§3) to $Z$ gives $\widetilde Y_{\mathrm{nh}}$ with global essential countability. $\square$

### Why New
Establishes the universal $K_\sigma$ upper bound for Manin $R$-equivalence over local fields and simultaneously realizes all three Borel benchmarks (smooth, exact $E_0$, and strictly non-hyperfinite $E_0 <_B R$) across $\mathbb R, \mathbb C$, and all $p$-adic local fields by canonically polarized varieties over $\mathbb Q$.

### Weakest Step
Global essential countability in (2c) requires switching to the singleton-curve envelope $\widetilde Y_{\mathrm{nh}}$ (sacrificing simple connectivity); $E_\infty$-universality of $R_Z$ remains open.

---

## Theorem 2 (Exact Atomic Pointclass and the Complex vs. Real/$p$-adic Projective-Hierarchy Dichotomy)

### Statement
Let $Y/\mathbb Q$ and $a \in Y(\mathbb Q)$ be as in `EightManinClassTheorems/EightManinClassTheorems.md`.

1. **(Exact atomic pointclass.)** For every char-$0$ local field $K$, both $R_Y \subseteq Y(K)^2$ and $U_a \subseteq Y(K)$ are **lightface $\Sigma^0_2$** (effectively $K_\sigma$) and **boldface $\mathbf{\Sigma}^0_2$-complete** (Wadge-complete for $F_\sigma$).
2. **(Total $\mathbf{\Delta}^0_3$ Borel collapse over $\mathbb C$.)** For **every** projective variety $X/\mathbb Q$ and every $m \ge 1$, **every** subset $D \subseteq \mathbb C^m$ definable by a first-order formula in $(\mathbb C, R_X)$ with arbitrary complex parameters (of arbitrary quantifier complexity) lies in **$\mathbf{\Delta}^0_3$** ($F_{\sigma\delta} \cap G_{\delta\sigma}$). For $X = Y$, $U_a \times (Y(\mathbb C) \setminus U_a) \in \mathbf{\Delta}^0_3 \setminus (\mathbf{\Sigma}^0_2 \cup \mathbf{\Pi}^0_2)$.
3. **(Full projective-hierarchy explosion over $\mathbb R$ and every finite $K/\mathbb Q_p$.)** For $K = \mathbb R$ and for every finite extension $K/\mathbb Q_p$, and for **every** integer $n \ge 1$, there exists a **parameter-free** first-order definable subset $D_n \subseteq K$ in $(K, U_a)$ (hence in $(K, R_Y)$) that is **boldface $\mathbf{\Sigma}^1_n$-complete** (with $\mathbf{\Pi}^1_n$-complete complement).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§3, §5, Appendix); Weyl (1916); Hurewicz / Kechris (*Classical Descriptive Set Theory*, Thms. 21.18, 22.10, §37); Baire Category Theorem; Hilbert's Basis Theorem.

### Proof
**(1)** *Effective $\Sigma^0_2$:* Basepoint-freeness of $F_0, \dots, F_M \in \overline K[s,t]_d$ is equivalent to surjectivity of $\Phi_F \colon \overline K[s,t]_{d-1}^{M+1} \to \overline K[s,t]_{2d-1}$, $(A_j) \mapsto \sum A_j F_j$, cut out by the computable $2d \times 2d$ minors $P_{d,t}$ of $\Phi_F$. Hence $C_{d,m} = \{[c] \in V_d(K) : \max_t |P_{d,t}(c)|_K / (\max_i |c_i|_K)^{2d} \ge 2^{-m}\}$ is uniformly $\Pi^0_1$ (effectively compact), so $R_{\ell,\mathbf d,\mathbf m}$ is uniformly $\Pi^0_1$ and $R_Y, U_a$ are lightface $\Sigma^0_2$.

*$\mathbf{\Sigma}^0_2$-completeness:* Consider $S_K = i^{-1}(U_a) = \{(mP, m^2 P) : m \in \mathbb Z\} \subseteq E(K)^2$. Over $\mathbb R$ (and $\mathbb C \supseteq \mathbb R$), $E(\mathbb R)^2 \cong \mathbb T^2$ and $S_{\mathbb R} = \{(m\alpha, m^2\alpha) \bmod 1\}$ is countable and dense in $\mathbb T^2$ by Weyl's equidistribution theorem (1916), hence not $G_\delta$ by Baire category. Over $[K:\mathbb Q_p]<\infty$, the elliptic formal logarithm gives $\log_E \colon U \xrightarrow{\sim} p^c \mathbb Z_p$ with $u = \log_E(hP) \ne 0$, and $\Phi(t) = (\log_E^{-1}(tu), \log_E^{-1}(h t^2 u))$ embeds $\mathbb Z_p$ homeomorphically onto a perfect compact $C \subseteq E(K)^2$ in which $S_K \cap C$ is countable and dense, hence not $G_\delta$. By Hurewicz's theorem, both $U_a$ and $R_Y$ are boldface $\mathbf{\Sigma}^0_2$-complete.

**(2)** Let $D \subseteq \mathbb C^m$ be definable in $(\mathbb C, R_X)$ with parameters $\bar c$, and set $F := \overline{\mathbb Q(\bar c)}$ (countable). Every $\sigma \in \operatorname{Aut}(\mathbb C/F)$ preserves $D$. Two tuples lie in the same $\operatorname{Aut}(\mathbb C/F)$-orbit iff they have the same vanishing ideal $I_F(\bar x) \subset F[T_1,\dots,T_m]$. By Hilbert's Basis Theorem, there are only countably many prime ideals $I$ in $F[T_1,\dots,T_m]$, and each orbit $\mathcal O_I = V(f_1,\dots,f_s) \cap \bigcap_{g \notin I} \{g \ne 0\}$ is $\mathbf{\Pi}^0_2$ ($G_\delta$). Hence both $D$ and $\mathbb C^m \setminus D$ are countable unions of $\mathbf{\Pi}^0_2$ sets ($\mathbf{\Sigma}^0_3$), so $D \in \mathbf{\Delta}^0_3$.

**(3)** Over $\mathbb R$, let $\mathcal U_n \subseteq \mathbb N^{\mathbb N}$ be a lightface $\Sigma^1_n$ set that is boldface $\mathbf{\Sigma}^1_n$-complete; the homeomorphism $\gamma \colon \mathbb N^{\mathbb N} \to (2,3)$ onto a $G_\delta$ subset of $\mathbb R$ in `EightManinClassTheorems.md` (§5) defines $D_n = \gamma(\mathcal U_n)$ parameter-freely in $(\mathbb R, U_a)$, which is boldface $\mathbf{\Sigma}^1_n$-complete. Over $[K:\mathbb Q_p]<\infty$, let $\mathcal V_n \subseteq 2^{\mathbb N}$ be lightface $\Sigma^1_n$ and boldface $\mathbf{\Sigma}^1_n$-complete; the base-$p$ coding $\iota(S) = \sum_{k \in S} p^k$ (`EightManinClassTheorems.md` §3) embeds $2^{\mathbb N}$ homeomorphically onto a closed subset of $K$ and defines $D_n = \iota(\mathcal V_n)$ parameter-freely in $(K, U_a)$, which is boldface $\mathbf{\Sigma}^1_n$-complete. $\square$

### Why New
Reveals a sharp descriptive-set-theoretic phase transition: $R_Y$ and $U_a$ have identical atomic complexity ($\Sigma^0_2$ and Wadge-complete $\mathbf{\Sigma}^0_2$) over all char-$0$ local fields, yet first-order definability over $\mathbb C$ collapses universally to $\mathbf{\Delta}^0_3$ while over $\mathbb R$ and every finite $K/\mathbb Q_p$ it explodes through every level $\mathbf{\Sigma}^1_n$ of the projective hierarchy.

### Weakest Step
Over $K/\mathbb Q_p$, we establish $\mathbf{\Sigma}^1_n$-completeness for every $n \ge 1$ without pinning down the minimal first-order prenex block count of the defining formula.

---

## Theorem 3 (Complete Decoupling of Computable Complexity over $\mathbb Q$ and Borel Complexity over Local Fields)

### Statement
All five of the following regimes are realized by explicit smooth projective geometrically integral canonically polarized varieties over $\mathbb Q$:

| Regime | Complexity of $R_Y$ on $Y(\mathbb Q)$ | Borel class of $R_Y$ on $Y(K)$ ($\forall$ char-$0$ local $K$) | Variety |
| :--- | :--- | :--- | :--- |
| **1** | Decidable (equality) | Smooth / closed (equality) | Smooth projective curve of genus $\ge 2$ over $\mathbb Q$ |
| **2** | **Decidable** (via canonical height) | **Exactly $E_0$-bireducible** ($R \sim_B E_0$) | $Y_{E_0}$ (Theorem 1(2b)) |
| **3** | **Trivially decidable** ($|Y(\mathbb Q)/R| = 16$, finite!) | **Non-hyperfinite** ($E_0 <_B R$, globally essentially countable) | $Y_{\mathrm{fin}}$ (singleton-curve envelope of $(E_0^2, \{U, V_1\})$, $E_0 \colon y^2 = x^3 - x$) |
| **4** | **c.e.-universal** | **Non-hyperfinite** ($E_0 <_B R_Z \le_B R$) | $Y$ of `EightManinClassTheorems/EightManinClassTheorems.md` |
| **5** | **c.e.-universal** *(assuming $\mathbb Z$ Diophantine in $\mathbb Q$)* | **Closed / smooth** ($R \le_B \operatorname{id}(\mathbb R)$) | $Y_{\mathrm{univ}}$ of `UniversalManinREquivalence/UniversalRChains.md` (§§1–4) |

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix); `UniversalManinREquivalence/UniversalRChains.md` (§§1–4); Silverman (*The Arithmetic of Elliptic Curves*, Ch. VIII Thm. 9.3, Ch. X §6).

### Proof
Regimes 1, 4, 5 follow from Theorem 1 and the cited sources. For Regime 2, $Y_{E_0}(\mathbb Q) = Z_0(\mathbb Q)$, the decoding retraction $\rho \colon Z_0(\mathbb Q) \to E(\mathbb Q)$ is computable, and $z_1 \mathrel{R} z_2 \iff \rho(z_1) - \rho(z_2) \in \mathbb Z P$, which is decidable via the Néron–Tate canonical height bound $m^2 \hat h(P) \le \frac{1}{2} h_x(\rho(z_1) - \rho(z_2)) + C_E$. For Regime 3, $E_0 \colon y^2 = x^3 - x$ has $E_0(\mathbb Q) = E_0[2]$ of size $4$, so $U = \bigl(\begin{smallmatrix} 1 & 2 \\ 0 & 1 \end{smallmatrix}\bigr)$ and $V_1 = \bigl(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\bigr)$ act as the identity on $E_0(\mathbb Q)^2$, giving $|Y_{\mathrm{fin}}(\mathbb Q)/R| = 16$; yet $U, V_1$ freely generate $F_2 \le \mathrm{SL}_2(\mathbb Z)$, so over every char-$0$ local field $K$, the exact invariant-mean proof of Theorem 1(2c) gives $E_0 <_B R_{Y_{\mathrm{fin}}}$. $\square$

### Why New
Proves complete orthogonality between arithmetic computability over $\mathbb Q$ and Borel complexity over local fields, including the striking Regime 3 ($16$ rational $R$-classes over $\mathbb Q$, yet non-hyperfinite over every local field $K$).

### Weakest Step
Regime 5 inherits the conditional Diophantine hypothesis ($\mathbb Z \subset \mathbb Q$) from `UniversalRChains.md`; Regimes 1–4 are completely unconditional.

---

## Candidates Examined and Killed

| Candidate | Verdict | Reason Killed |
| :--- | :--- | :--- |
| "$R_X$ is closed (or $G_\delta$) on $X(K)$ for every smooth projective $X/K$." | **Killed (False)** | Counterexample: $U_a, R_Y$ are properly $\mathbf{\Sigma}^0_2$-complete (Theorem 2(1)). |
| "On $Y$ of `EightManinClassTheorems.md`, $R_Y \sim_B E_0$." | **Killed (False)** | $\Delta(F_r)$ forces $R_Y$ to be non-hyperfinite ($E_0 <_B R_Z \le_B R_Y$, Theorem 1(2c)). |
| "On $Y$ of `EightManinClassTheorems.md`, $R_Z$ is non-treeable or $E_\infty$-universal." | **Killed (Blocked)** | Transferring non-treeability from $E_{F_2 \times F_2}$ up through the finite-to-one isogenies $[2], [M_0]$ is not self-contained; $E_\infty$-universality remains open. |
| "Every definable subset of $\mathbb C^m$ in $(\mathbb C, R_Y)$ is $\mathbf{\Sigma}^0_2$ or $\mathbf{\Delta}^0_2$." | **Killed (False)** | $U_a \times (Y(\mathbb C) \setminus U_a) \in \mathbf{\Delta}^0_3 \setminus (\mathbf{\Sigma}^0_2 \cup \mathbf{\Pi}^0_2)$. Exact bound is $\mathbf{\Delta}^0_3$ (Theorem 2(2)). |
| "$R_Y$ is globally essentially countable on all of $Y(K)$ for `EightManinClassTheorems.md`." | **Killed (Blocked)** | $D$ is only guaranteed rational-curve-free through $p$; global essential countability uses the singleton-curve envelope $\widetilde Y_{\mathrm{nh}}$ of `UniversalRChains.md` §3. |

# Polar Cylinders, Griffiths Groups, Determinantal Fano Fourfolds, and the Manin $R$-Equivalence / $\mathbb{F}_1$ Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00892`.

---

## Overview

This package establishes a unified set of crossover theorems linking three recent algebraic-geometry developments with the Manin programme on $R$-equivalence, birational/motivic invariants, and the toric ($\mathbb{F}_1$) versus bilinear/determinantal ($\mathrm{BLIN}$) undecidability wall:

1. **Polar cylinders of conic bundle type on smooth del Pezzo surfaces of degree two** — Sungwook Jang, Jaehyun Kim, and Alexander Perepechko, `arXiv:2612.13538`.
2. **A rationally connected Mori fibre space fivefold with non-trivial mod-$2$ Griffiths group in codimension $3$** — Jan Lange, `arXiv:2612.13540`.
3. **A determinantal Fano fourfold $Y \subset \mathbb{P}^8$ with no flat proper degeneration to a Gorenstein toric Fano variety** — `hexagon:2612.00892` (AI-written, unaudited; all consequences relying on it are explicitly marked **Conditional on `hexagon:2612.00892`**).

Across these three axes, we prove sharp unconditional theorems separating:
- **Arithmetic $k$-cylindricity** from **geometric polar cylindricity** and **$R$-equivalence / Brauer–Manin obstructions** on degree-$2$ del Pezzo surfaces, and pin down **dimension $2$** as the exact threshold where $k$-cylindricity forces $R$-triviality on geometrically rational varieties;
- **$0$-cycle / $R$-equivalence triviality** (and even universal $\mathrm{CH}_0$-triviality and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$) from **higher-codimension Griffiths obstructions** $\mathrm{Griff}^{\ge 3}$, **pure Tate Chow motives**, and **affine pavings**;
- **Toric / $\mathbb{F}_1$ binomial decidability** from **projective quadratic/bilinear ($\mathrm{BLIN}$) and determinantal $\Sigma^0_1$-completeness** over $\mathbb{Z}$ and $\mathbb{Q}$ (via an elementary $2$-adic anisotropic projective encoding with zero $\mathbb{Q}$-points at infinity), together with the conditional geometric rigidity of $Y \subset \mathbb{P}^8$ outside the Gorenstein toric degeneration locus.

---

## Summary of Main Results

| Result | Statement (Summary) | Provenance / Hypotheses |
|---|---|---|
| **Theorem 1.1** | **Arithmetic Descent of $\lambda > 3$ Polar $\mathbb{A}^2$-Cylinders**: On a smooth degree-$2$ del Pezzo surface $S$ over a field $k$ of char $0$ with a $k$-conic bundle $\pi : S \to \mathbb{P}^1_k$, a $k$-defined $(-1)$-section $C$, and a smooth $k$-fiber $F_\infty$, every polarization $H_\lambda = -K_S + \lambda F$ ($\lambda > 3$) admits an explicit $k$-defined polar cylinder $U \cong_k \mathbb{A}^2_k$ via $k$-affine modification of $\mathbb{F}_1$. Hence $S$ is $k$-rational, $\|S(k)/R\| = 1$, and $\mathrm{Br}(S)/\mathrm{Br}(k) = 0$. | Unconditional (arithmetic descent of `arXiv:2612.13538`) |
| **Theorem 1.2** | **Dimensional Reduction of $R$-Equivalence under $k$-Cylinders & Exact Dimension-$2$ Threshold**: (i) Any smooth projective $k$-variety $X$ (char $0$) with a $k$-open cylinder $U \cong_k Z \times_k \mathbb{A}^1_k$ satisfies $X(k)/R \xrightarrow{\sim} \bar{Z}(k)/R$ for any smooth projective model $\bar{Z}$ of $Z$. (ii) For geometrically rational surfaces with $X(k) \neq \emptyset$, any $k$-open cylinder forces $k$-rationality, $\|X(k)/R\| = 1$, and $\mathrm{Br}(X)/\mathrm{Br}(k) = 0$. (iii) In dimension $n \ge 3$, $k$-defined polar cylinders do *not* trivialize $R$-equivalence: $X = \bar{Z} \times_k \mathbb{P}^1_k$ is $k$-polar-cylindrical yet $X(k)/R \cong \bar{Z}(k)/R$. | Unconditional |
| **Theorem 1.3** | **Sharp 2×2 Separation on Degree-$2$ Del Pezzo Surfaces**: Over number fields, smooth degree-$2$ del Pezzo surfaces with $k$-conic bundles and $S(k) \neq \emptyset$ can admit geometric $\mathbb{A}^2$-polar cylinders for all $\lambda > 3$ (`arXiv:2612.13538`) while admitting *no* $k$-open cylinder whatsoever (whenever $\|S(k)/R\| > 1$, $\mathrm{Br}(S)/\mathrm{Br}(k) \neq 0$, or $\pi$ is relatively minimal). Conversely, for $0 < \lambda \le 1$, even $k$-rational degree-$2$ del Pezzo surfaces (with $\|S(k)/R\| = 1$) fail to admit polar cylinders of non-ample general member (or ample general member of fiber degree $\le 6$) whenever the conic bundle has no tacnodal pair (`arXiv:2612.13538`). | Unconditional (uses `arXiv:2612.13538`, Iskovskikh, Colliot-Thélène–Sansuc) |
| **Theorem 2.1** | **Non-Tate Motive & Affine-Paving Obstruction for $\mathrm{Griff}^k(X)/2 \neq 0$**: Any smooth complex projective variety $X$ with $\mathrm{Griff}^k(X)/2 \neq 0$ (in particular, Lange's rationally connected Mori fibre space $X_5 \to \mathbb{P}^4$ of `arXiv:2612.13540`) has a non-Tate Chow motive $h(X)_{\mathbb{Z}_{(2)}}$ and admits *no* affine paving (no cellular decomposition), even though $X_5(\mathbb{C})/R = \{*\}$ and $\mathrm{CH}_0(X_5) \cong \mathbb{Z}$. | Unconditional (uses `arXiv:2612.13540`) |
| **Theorem 2.2** | **Blindness of $R$-Equivalence, Universal $\mathrm{CH}_0$-Triviality, and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$ to $\mathrm{Griff}^{\ge 3}$**: (i) Blowing up Clemens' smooth quintic threefold $Y \subset \mathbb{P}^5$ yields a *rational* fivefold $\widetilde{X} = \mathrm{Bl}_Y(\mathbb{P}^5)$ with $\|\widetilde{X}(\Omega)/R\| = 1$ for all fields $\Omega \supset \mathbb{C}$, universal $\mathrm{CH}_0$-triviality, and $[\widetilde{X}] \equiv 1 \pmod{\mathbb{L}}$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L}) \cong \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$, yet $\mathrm{Griff}^3(\widetilde{X}) \cong \mathrm{Griff}^2(Y) \neq 0$. (ii) For Lange's $X_5$, either $X_5$ is not stably rational ($[X_5] \not\equiv 1 \pmod{\mathbb{L}}$) or its non-Tate Chow-motive defect lies strictly in the $\mathbb{L}$-divisible kernel of $K_0(\mathrm{Var}_\mathbb{C}) \to \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$. | Unconditional (uses `arXiv:2612.13540`, Clemens, Larsen–Lunts) |
| **Theorem 3.1** | **Toric/$\mathbb{F}_1$ Decidability vs. Projective Bilinear/Determinantal $\Sigma^0_1$-Completeness**: (i) Projective toric varieties over $\mathbb{Q}$ are $\mathbb{Q}$-rational, $R$-trivial, cellular ($\mathrm{Griff}^* = 0$), and binomial/$\mathbb{F}_1$ subschemes have decidable $\mathbb{Z}$- and $\mathbb{Q}$-point existence. (ii) By contrast, $\mathbb{Q}$-point existence for projective quadratic/bilinear ($\mathrm{BLIN}$) varieties $V \subset \mathbb{P}^{4N}$ over $\mathbb{Z}$ — and for affine $3 \times 3$ determinantal schemes over $\mathbb{Z}$ and $\mathbb{Q}$ — is $\Sigma^0_1$-complete (proved via an explicit $2$-adic anisotropic projective system $a_{j,1}^2 + a_{j,2}^2 + a_{j,3}^2 = 28 t_j^2 + z_0^2$ with zero $\mathbb{Q}$-points at $z_0 = 0$, combined with Bhargava–Burungale `2611.16130`). | Unconditional (uses Bhargava–Burungale `2611.16130`, Matiyasevich) |
| **Theorem 3.2** | **Toric-Degeneration Wall Inside the Rational Fano Locus**: The smooth determinantal Fano fourfold $Y = V(I_3(M)) \subset \mathbb{P}^8$ is rational (blowing up the smooth quadric $Q^4 \cong \mathrm{Gr}(2,4)$ along a smooth surface), hence $R$-trivial and universally $\mathrm{CH}_0$-trivial, yet admits no flat proper degeneration over a smooth connected complex curve to any normal Gorenstein toric Fano variety. Thus the determinantal/$\mathrm{BLIN}$ vs. toric/$\mathbb{F}_1$ wall persists geometrically even inside the rational Fano locus. | **Conditional on `hexagon:2612.00892`** |

---

## Section 1: Polar Cylinders on Degree-$2$ Del Pezzo Surfaces and the $R$-Equivalence / Brauer–Manin Boundary

### 1.1 Preliminaries on Polar Cylinders and $R$-Equivalence

Let $k$ be a field of characteristic $0$ with algebraic closure $\bar{k}$.

- **($R$-equivalence, Manin [Man74])**: For a variety $X$ over $k$, two points $x, y \in X(k)$ are *directly $R$-equivalent* if there exists a $k$-morphism $f : \mathbb{P}^1_k \to X$ with $f(0) = x$ and $f(\infty) = y$. The equivalence relation generated by direct $R$-equivalence is *$R$-equivalence*, and $X(k)/R$ denotes the set of $R$-equivalence classes. By Colliot-Thélène and Sansuc [CTS77, Proposition 10], for smooth proper $k$-varieties, $X(k)/R$ is a $k$-birational invariant.
- **(Cylinders and polar cylinders)**: A *$k$-defined cylinder* in a $k$-variety $X$ is a Zariski-open subset $U \subset X$ admitting a $k$-isomorphism $U \cong_k Z \times_k \mathbb{A}^1_k$ for some $k$-variety $Z$. Given an ample $\mathbb{Q}$-divisor $H$ on a projective $k$-variety $X$, a *$k$-defined $H$-polar cylinder* is a $k$-defined cylinder $U \cong_k Z \times_k \mathbb{A}^1_k$ with $Z$ affine such that $X \setminus U = \mathrm{Supp}(D)$ for an effective $k$-defined $\mathbb{Q}$-divisor $D \sim_{\mathbb{Q}} H$.
- **(Conic bundles on smooth del Pezzo surfaces of degree $2$)**: Let $S$ be a smooth del Pezzo surface of degree $K_S^2 = 2$ over $k$, equipped with a $k$-defined conic bundle $\pi : S \to \mathbb{P}^1_k$ with general fiber class $F$ ($F^2 = 0$, $-K_S \cdot F = 2$). Over $\bar{k}$, $\pi_{\bar{k}}$ has exactly $8 - K_S^2 = 6$ singular fibers $F_1, \dots, F_6$, each a union $F_i = E_i + E_i'$ of two $(-1)$-curves meeting transversely at a single point.

In `arXiv:2612.13538`, Jang, Kim, and Perepechko classify polar cylinders on $S_{\bar{k}}$ for polarizations of conic bundle type and length zero, normalized as $H_\lambda = -K_S + \lambda F$ ($\lambda > 0$). Their main results show:
1. The conic bundle pencil $|F|$ is the unique base-point-free pencil that can arise from a polar cylinder projection; it occurs **if and only if $\lambda > 3$**, and for every $\lambda > 3$ there exists a polar cylinder $U_{\bar{k}} \cong_{\bar{k}} \mathbb{A}^2_{\bar{k}}$.
2. When $\lambda > 1$, constructions from tacnodal or oscnodal pairs of sections yield pencils with both ample and non-ample general members.
3. When $0 < \lambda \le 1$, a polar cylinder whose pencil has a non-ample general member (or an ample general member of fiber degree at most $6$) exists **if and only if** the conic bundle admits a tacnodal pair of sections.

### 1.2 Theorem 1.1: Arithmetic Descent of the $\lambda > 3$ Polar $\mathbb{A}^2$-Cylinder

**Theorem 1.1 (Unconditional).** *Let $S$ be a smooth del Pezzo surface of degree $2$ over a field $k$ of characteristic $0$, equipped with a $k$-defined conic bundle $\pi : S \to \mathbb{P}^1_k$. Suppose that $\pi$ admits a $k$-defined $(-1)$-curve section $C \subset S$ (a smooth geometrically irreducible $k$-curve with $C^2 = -1$ and $C \cdot F = 1$) and a smooth $k$-rational fiber $F_\infty = \pi^{-1}(p_\infty)$ ($p_\infty \in \mathbb{P}^1(k)$). Then for every rational number $\lambda > 3$, the polarization $H_\lambda = -K_S + \lambda F$ admits a $k$-defined polar cylinder $U \cong_k \mathbb{A}^2_k$. Consequently, $S$ is $k$-rational, $|S(k)/R| = 1$, and $\mathrm{Br}(S)/\mathrm{Br}(k) = 0$.*

**Proof.** Over $\bar{k}$, let $F_1, \dots, F_6$ be the six singular fibers of $\pi_{\bar{k}}$, with $F_i = E_i + E_i'$. Since $C$ is a section ($C \cdot F_i = 1$) and $E_i, E_i'$ are effective curves with $C \neq E_i, E_i'$ (as $C$ dominates $\mathbb{P}^1$), $C$ intersects exactly one component of each $F_i$ transversely in one point and is disjoint from the other. Relabeling each fiber so that $C \cdot E_i = 0$ and $C \cdot E_i' = 1$, we obtain two disjoint sets of six pairwise disjoint $(-1)$-curves: $\{E_1, \dots, E_6\}$ and $\{E_1', \dots, E_6'\}$.

Because both $\pi$ and $C$ are defined over $k$, the Galois group $\mathrm{Gal}(\bar{k}/k)$ permutes the singular fibers $\{F_1, \dots, F_6\}$ and preserves intersection numbers with $C$. Therefore $\mathrm{Gal}(\bar{k}/k)$ preserves the set $\{E_1, \dots, E_6\}$ and preserves the set $\{E_1', \dots, E_6'\}$. Hence the disjoint union $E := \bigsqcup_{i=1}^6 E_i$ is a $k$-defined closed subscheme of $S$.

By Castelnuovo's contraction theorem over $k$ (which descends via Galois invariance of the disjoint $(-1)$-curves $E_1, \dots, E_6$), there exists a $k$-birational morphism $\sigma : S \to S_0$ contracting $E$ to a reduced $0$-dimensional $k$-subscheme $Z_6 \subset S_0$ of degree $6$, such that $\pi$ factors through a smooth $\mathbb{P}^1$-bundle $\pi_0 : S_0 \to \mathbb{P}^1_k$ with $K_{S_0}^2 = K_S^2 + 6 = 8$. Since $C$ is disjoint from $E$, its image $C_0 := \sigma(C) \subset S_0$ is a $k$-defined section of $\pi_0$ with $C_0^2 = C^2 = -1$. Every smooth $\mathbb{P}^1$-bundle over $\mathbb{P}^1_k$ admitting a $k$-defined $(-1)$-section is $k$-isomorphic to the Hirzebruch surface $\mathbb{F}_1 = \mathbb{P}(\mathcal{O}_{\mathbb{P}^1_k} \oplus \mathcal{O}_{\mathbb{P}^1_k}(1))$, with $C_0$ as its unique negative section. Moreover, $Z_6$ is disjoint from $C_0$ and from the fiber $F_{0,\infty} := \sigma(F_\infty)$, and $\pi_0$ maps $Z_6$ isomorphically onto a reduced $0$-dimensional $k$-subscheme $\Sigma_6 \subset \mathbb{P}^1_k \setminus \{p_\infty\} \cong_k \mathbb{A}^1_k$ of degree $6$.

On $\mathbb{F}_1$, the complement $V := \mathbb{F}_1 \setminus (C_0 \cup F_{0,\infty})$ is $k$-isomorphic to $\mathbb{A}^2_k = \mathrm{Spec}\, k[x, y]$, where $\pi_0|_V$ is the projection $(x, y) \mapsto x$. Let $P(x) \in k[x]$ be the monic separable polynomial of degree $6$ defining $\Sigma_6 \subset \mathbb{A}^1_k$. Since $Z_6 \to \Sigma_6$ is an isomorphism of finite étale $k$-schemes, the coordinate $y|_{Z_6} \in k[x]/(P(x))$ lifts uniquely to a polynomial $Q(x) \in k[x]$ of degree at most $5$, so that the ideal of $Z_6$ in $k[x, y]$ is $(P(x),\, y - Q(x))$.

Now set
$$U \;:=\; S \setminus \left(C \cup F_\infty \cup \bigcup_{i=1}^6 E_i'\right).$$
Since $\bigcup_{i=1}^6 E_i'$ is $k$-defined, $U$ is a $k$-defined Zariski-open subset of $S$. By construction, $U$ is obtained from $V \cong_k \mathbb{A}^2_k$ by blowing up the ideal $(P(x),\, y - Q(x))$ and deleting the strict transform of $\{P(x) = 0\}$ (which is precisely $\bigcup_{i=1}^6 E_i' \cap \sigma^{-1}(V)$). The remaining affine chart of the blowup is the standard $k$-affine modification
$$U \;=\; \mathrm{Spec}\, k\!\left[x,\, \frac{y - Q(x)}{P(x)}\right] \;\cong_k\; \mathbb{A}^2_k.$$

It remains to verify that $U$ is an $H_\lambda$-polar cylinder for every rational $\lambda > 3$. On $\mathbb{F}_1$, we have $-K_{\mathbb{F}_1} \sim 2C_0 + 3F_0$. Pulling back along $\sigma$ gives
$$-K_S \;\sim\; \sigma^*(-K_{\mathbb{F}_1}) - \sum_{i=1}^6 E_i \;=\; 2C + 3F - \sum_{i=1}^6 E_i.$$
Using $E_i + E_i' \sim F$ for each $i = 1, \dots, 6$, we substitute $E_i \sim F - E_i'$ to obtain
$$-K_S \;\sim\; 2C + 3F - \sum_{i=1}^6 (F - E_i') \;=\; 2C - 3F + \sum_{i=1}^6 E_i'.$$
Hence, for every rational $\lambda > 3$,
$$H_\lambda \;=\; -K_S + \lambda F \;\sim_{\mathbb{Q}}\; 2C + \sum_{i=1}^6 E_i' + (\lambda - 3) F_\infty \;=:\; D_\lambda.$$
Because $\lambda - 3 > 0$, $D_\lambda$ is an effective $k$-defined $\mathbb{Q}$-divisor whose support is exactly $C \cup F_\infty \cup \bigcup_{i=1}^6 E_i' = S \setminus U$. Thus $U \cong_k \mathbb{A}^2_k$ is a $k$-defined $H_\lambda$-polar cylinder.

Finally, since $S$ contains the dense $k$-open subset $U \cong_k \mathbb{A}^2_k$, $S$ is $k$-rational. By birational invariance of $R$-equivalence [CTS77, Proposition 10] and of the unramified Brauer group for smooth proper varieties, we conclude $|S(k)/R| = |\mathbb{P}^2(k)/R| = 1$ and $\mathrm{Br}(S)/\mathrm{Br}(k) = \mathrm{Br}(\mathbb{P}^2_k)/\mathrm{Br}(k) = 0$. $\square$

---

### 1.3 Theorem 1.2: Dimensional Reduction of $R$-Equivalence under $k$-Cylinders and the Exact Dimension-$2$ Threshold

**Theorem 1.2 (Unconditional).** *Let $k$ be a field of characteristic $0$, and let $X$ be a smooth projective geometrically integral $k$-variety of dimension $n \ge 1$.*

1. *(Dimensional Reduction of $R$-Equivalence)* *If $X$ contains a $k$-defined Zariski-open cylinder $U \cong_k Z \times_k \mathbb{A}^1_k$, and $\bar{Z}$ is any smooth projective $k$-model of $Z$, then there is a canonical bijection*
   $$X(k)/R \;\xrightarrow{\;\sim\;}\; \bar{Z}(k)/R.$$
   *In particular, if $X$ contains a $k$-defined open subset $U \cong_k \mathbb{A}^n_k$, then $|X(k)/R| = 1$.*
2. *(Dimension-$2$ Collapse for Geometrically Rational Surfaces)* *If $n = 2$, $X$ is geometrically rational, and $X(k) \neq \emptyset$, then the existence of ANY $k$-defined Zariski-open cylinder $U \cong_k Z \times_k \mathbb{A}^1_k$ (polar or non-polar) implies that $X$ is $k$-rational, $|X(k)/R| = 1$, and $\mathrm{Br}(X)/\mathrm{Br}(k) = 0$.*
3. *(Failure of Collapse in Dimension $n \ge 3$)* *For every smooth projective $k$-variety $\bar{Z}$ of dimension $n - 1 \ge 2$ and every ample divisor $H_{\bar{Z}}$ on $\bar{Z}$, the smooth projective $n$-fold $X := \bar{Z} \times_k \mathbb{P}^1_k$ admits a $k$-defined polar cylinder $U = Z^\circ \times_k \mathbb{A}^1_k$ (for the polarization $p_1^* H_{\bar{Z}} + p_2^* \{\infty\}$, where $Z^\circ := \bar{Z} \setminus \mathrm{Supp}(H_{\bar{Z}})$ is affine), yet $X(k)/R \cong \bar{Z}(k)/R$. In particular, taking $\bar{Z}$ to be a smooth geometrically rational surface over $\mathbb{Q}$ with $|\bar{Z}(\mathbb{Q})/R| > 1$ yields a smooth projective rationally connected threefold over $\mathbb{Q}$ admitting a $\mathbb{Q}$-defined polar cylinder with non-trivial $R$-equivalence; and taking $\bar{Z}$ with undecidable $R$-equivalence over $\mathbb{Q}$ (`hexagon:2612.00539`) yields $k$-polar-cylindrical varieties with undecidable $R$-equivalence in every dimension $n \ge 1 + \dim \bar{Z}$.*

**Proof.**
*(1)* Since $U \cong_k Z \times_k \mathbb{A}^1_k$ is dense open in the smooth geometrically integral $k$-variety $X$, $Z$ is smooth and geometrically integral of dimension $n - 1$. By Hironaka's resolution of singularities in characteristic $0$, $Z$ admits a smooth projective $k$-model $\bar{Z}$ containing $Z$ as a dense open subset. Then $X$ is $k$-birational to $\bar{Z} \times_k \mathbb{P}^1_k$. By birational invariance of $R$-equivalence for smooth proper varieties [CTS77, Proposition 10], we obtain a canonical bijection
$$X(k)/R \;\xrightarrow{\;\sim\;}\; (\bar{Z} \times_k \mathbb{P}^1_k)(k)/R.$$
Since $R$-equivalence commutes with direct products ($(Y_1 \times Y_2)(k)/R \cong Y_1(k)/R \times Y_2(k)/R$, directly from the definition via morphisms from $\mathbb{P}^1_k$) and $|\mathbb{P}^1(k)/R| = 1$, it follows that $X(k)/R \xrightarrow{\sim} \bar{Z}(k)/R$.

*(2)* Suppose $n = 2$, $X$ is geometrically rational, $X(k) \neq \emptyset$, and $U \cong_k Z \times_k \mathbb{A}^1_k \subset X$ is a $k$-defined open cylinder. Then $\bar{Z}$ is a smooth projective geometrically integral $k$-curve, and $X$ is $k$-birational to $\bar{Z} \times_k \mathbb{P}^1_k$. Over $\bar{k}$, $\bar{Z}_{\bar{k}}$ is dominated by $\mathbb{P}^2_{\bar{k}}$ (via the rational map $\mathbb{P}^2_{\bar{k}} \dashrightarrow X_{\bar{k}} \dashrightarrow \bar{Z}_{\bar{k}} \times \mathbb{P}^1_{\bar{k}} \to \bar{Z}_{\bar{k}}$), so $g(\bar{Z}_{\bar{k}}) = 0$ by Lüroth's theorem. Since $X$ and $\bar{Z} \times_k \mathbb{P}^1_k$ are smooth proper $k$-birational varieties, Nishimura's lemma implies $(\bar{Z} \times_k \mathbb{P}^1_k)(k) \neq \emptyset$, hence $\bar{Z}(k) \neq \emptyset$. A smooth projective genus-$0$ curve over $k$ with a $k$-rational point is $k$-isomorphic to $\mathbb{P}^1_k$. Thus $X$ is $k$-birational to $\mathbb{P}^1_k \times_k \mathbb{P}^1_k \sim_k \mathbb{P}^2_k$, i.e., $X$ is $k$-rational, whence $|X(k)/R| = 1$ and $\mathrm{Br}(X)/\mathrm{Br}(k) = 0$.

*(3)* Let $H_{\bar{Z}}$ be an effective ample divisor on $\bar{Z}$ and set $Z^\circ := \bar{Z} \setminus \mathrm{Supp}(H_{\bar{Z}})$, which is affine. On $X = \bar{Z} \times_k \mathbb{P}^1_k$, the divisor $H := p_1^* H_{\bar{Z}} + p_2^* \{\infty\}$ is ample, effective, and $k$-defined, and its complement is
$$X \setminus \mathrm{Supp}(H) \;=\; Z^\circ \times_k (\mathbb{P}^1_k \setminus \{\infty\}) \;\cong_k\; Z^\circ \times_k \mathbb{A}^1_k,$$
which is a $k$-defined $H$-polar cylinder. By Part (1), $X(k)/R \cong \bar{Z}(k)/R$. Choosing $\bar{Z}$ to be a smooth cubic surface or degree-$2$ del Pezzo surface over $\mathbb{Q}$ with $|\bar{Z}(\mathbb{Q})/R| > 1$ (e.g., [Man74], [CTS80], [Cor07]) gives a smooth projective rationally connected threefold over $\mathbb{Q}$ with a $\mathbb{Q}$-defined polar cylinder and non-trivial $R$-equivalence. $\square$

---

### 1.4 Theorem 1.3: The Sharp Boundary Between Geometric Polar Cylinders and Arithmetic Obstructions on Degree-$2$ Del Pezzo Surfaces

Combining Theorems 1.1–1.2 with `arXiv:2612.13538`, Iskovskikh's minimality theorem [Isk79], and Brauer–Manin obstructions on degree-$2$ del Pezzo surfaces yields a sharp separation in both directions.

**Theorem 1.3 (Unconditional).** *For smooth del Pezzo surfaces $S$ of degree $2$ over a number field $k$ equipped with a $k$-defined conic bundle $\pi : S \to \mathbb{P}^1_k$ and $S(k) \neq \emptyset$, geometric polar cylindricity and arithmetic $R$-triviality are logically independent across the parameter $\lambda > 0$ of $H_\lambda = -K_S + \lambda F$:*

1. *(Geometric $\mathbb{A}^2$-polar cylinders do not imply $k$-cylindricity or $R$-triviality)* *By `arXiv:2612.13538`, EVERY such surface $S$ admits a geometric polar cylinder $U_{\bar{k}} \cong_{\bar{k}} \mathbb{A}^2_{\bar{k}}$ for every $\lambda > 3$. However, whenever $|S(k)/R| > 1$, or $\mathrm{Br}(S)/\mathrm{Br}(k) \neq 0$ (e.g., the explicit $\mathbb{Q}$-examples of Corn [Cor07] and Kresch–Tschinkel [KT04]), or $\pi : S \to \mathbb{P}^1_k$ is relatively minimal (which implies $S$ is $k$-irrational by Iskovskikh [Isk79, Theorem 1.6] since $K_S^2 = 2 \le 4$), $S$ admits NO $k$-defined open cylinder $U \cong_k Z \times_k \mathbb{A}^1_k$ whatsoever (for any polarization).*
2. *(Arithmetic $R$-triviality and $k$-rationality do not imply $H_\lambda$-polar cylindricity for $0 < \lambda \le 1$)* *For $0 < \lambda \le 1$, by `arXiv:2612.13538`, $(S_{\bar{k}}, H_\lambda)$ admits a polar cylinder whose pencil has a non-ample general member (or an ample general member of fiber degree $\le 6$) if and only if $\pi_{\bar{k}}$ admits a tacnodal pair of sections. Since the existence of a tacnodal pair is a proper closed condition on the moduli of degree-$2$ del Pezzo conic bundles (equivalently, on the $6$ blown-up points of $\mathbb{F}_1$ in general position), choosing six $k$-rational points on $\mathbb{F}_1$ in general position away from $C_0$ yields a $k$-rational smooth del Pezzo surface $S$ of degree $2$ with $|S(k)/R| = 1$, $\mathrm{Br}(S)/\mathrm{Br}(k) = 0$, and $k$-defined polar $\mathbb{A}^2_k$-cylinders for all $\lambda > 3$ (Theorem 1.1), which nonetheless admits NO polar cylinder of non-ample general member (or ample general member of fiber degree $\le 6$) for any $0 < \lambda \le 1$.*

**Proof.** Part (1) follows immediately from Theorem 1.2(2): any $k$-defined open cylinder on $S$ would force $S$ to be $k$-rational, contradicting $|S(k)/R| > 1$, $\mathrm{Br}(S)/\mathrm{Br}(k) \neq 0$, or Iskovskikh's $k$-irrationality theorem for relatively minimal conic bundles with $K_S^2 \le 4$. Part (2) follows from Theorem 1.1 (blowing up six $k$-rational points in general position on distinct fibers of $\mathbb{F}_1 \setminus C_0$ produces a $k$-rational smooth del Pezzo surface of degree $2$ with $k$-defined $(-1)$-section $C$) combined with the tacnodal-pair criterion of `arXiv:2612.13538` for $0 < \lambda \le 1$: since the locus of configurations admitting a tacnodal pair is a proper Zariski-closed subset of the rational parameter space of $6$-tuples on $\mathbb{F}_1$, and $k$-points are Zariski-dense in $\mathbb{F}_1^6$, there exist infinitely many $k$-rational examples outside the tacnodal locus. $\square$

---

## Section 2: Rationally Connected Varieties with Non-Trivial Griffiths Group (`arXiv:2612.13540`) and the Higher-Codimension Wall in the Manin Programme

### 2.1 Setup and Preliminaries

For a smooth complex projective variety $X$ and an integer $i \ge 0$, the *Griffiths group* in codimension $i$ is
$$\mathrm{Griff}^i(X) \;:=\; \mathrm{CH}^i(X)_{\mathrm{hom}} / \mathrm{CH}^i(X)_{\mathrm{alg}},$$
where $\mathrm{CH}^i(X)_{\mathrm{hom}} = \ker(\mathrm{cl}^i : \mathrm{CH}^i(X) \to H^{2i}(X, \mathbb{Z}))$ is the subgroup of homologically trivial cycles and $\mathrm{CH}^i(X)_{\mathrm{alg}}$ is the subgroup of algebraically trivial cycles. For $i = 1$ (divisors), $\mathrm{Griff}^1(X) = 0$ always, and for $i = \dim X$ ($0$-cycles), $\mathrm{CH}_0(X)_{\mathrm{hom}} = \mathrm{CH}_0(X)_{\mathrm{alg}}$ on every smooth connected complex projective variety, so $\mathrm{Griff}^{\dim X}(X) = 0$.

In `arXiv:2612.13540`, Jan Lange constructs a smooth complex projective **rationally connected** fivefold $X_5$, realized as a **Mori fibre space over $\mathbb{P}^4$**, such that
$$\mathrm{Griff}^3(X_5) / 2 \;\neq\; 0.$$

We now prove how Lange's theorem (together with classical blowup comparison) sharply separates the $0$-cycle / $R$-equivalence layer of the Manin programme from higher-codimension cycle equivalence, pure Tate motives, affine pavings, and the Grothendieck ring $K_0(\mathrm{Var}_\mathbb{C})$.

### 2.2 Theorem 2.1: Non-Tate Motive and Obstruction to Affine Paving

**Theorem 2.1 (Unconditional).** *Let $X$ be any smooth complex projective variety such that $\mathrm{Griff}^k(X)/2 \neq 0$ for some $k \ge 2$ (in particular, Lange's smooth complex projective rationally connected Mori fibre space $X_5 \to \mathbb{P}^4$ of `arXiv:2612.13540` with $k = 3$). Then:*

1. *(Non-Tate Chow motive mod $2$)* *The effective Chow motive $h(X)_{\mathbb{Z}_{(2)}} \in \mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; \mathbb{Z}_{(2)})$ is NOT isomorphic to any finite direct sum of Lefschetz motives $\bigoplus_j \mathbb{L}^{\otimes a_j}_{\mathbb{Z}_{(2)}}$.*
2. *(No affine paving / cellularity)* *$X$ admits NO affine paving (no stratification $X = \bigsqcup_{j=1}^m U_j$ into locally closed subschemes $U_j \cong \mathbb{A}^{d_j}_\mathbb{C}$).*
3. *(Complete separation from $R$-equivalence and $0$-cycles over $\mathbb{C}$)* *For Lange's fivefold $X_5$, we simultaneously have $X_5(\mathbb{C})/R = \{*\}$ and $\mathrm{CH}_0(X_5) \cong \mathbb{Z}$ (with every two points connected by a rational curve $\mathbb{P}^1_\mathbb{C} \to X_5$), yet $\mathrm{Griff}^3(X_5)/2 \neq 0$. Thus $R$-equivalence triviality and $0$-cycle triviality over $\mathbb{C}$ are strictly blind to the codimension-$3$ mod-$2$ Griffiths obstruction, even within the class of rationally connected Mori fibre spaces.*

**Proof.**
*(1)* Let $R = \mathbb{Z}_{(2)}$. For any smooth projective complex variety $Y$ and any correspondence $\Gamma \in \mathrm{CH}^{\dim Y}(Y \times Y) \otimes R$, the induced action $\Gamma_* : \mathrm{CH}^k(Y)_R \to \mathrm{CH}^k(Y)_R$ commutes with the cycle class map $\mathrm{cl}^k : \mathrm{CH}^k(Y)_R \to H^{2k}(Y, R)$ (by functoriality of $\mathrm{cl}$ under pullbacks, intersections, and pushforwards), so $\Gamma_*$ preserves $\mathrm{CH}^k(Y)_{\mathrm{hom}, R}$. Likewise, algebraic equivalence is preserved by pullbacks, intersections, and pushforwards along proper morphisms, so $\Gamma_*$ preserves $\mathrm{CH}^k(Y)_{\mathrm{alg}, R}$. Consequently, $\mathrm{Griff}^k(-)_R$ extends to an additive functor on the category $\mathrm{Chow}^{\mathrm{eff}}(\mathbb{C}; R)$ of effective Chow motives with $R$-coefficients: for a motive $M = (Y, p)$ with projector $p = p^2 \in \mathrm{CH}^{\dim Y}(Y \times Y)_R$, we set $\mathrm{Griff}^k(M) := p_*(\mathrm{Griff}^k(Y)_R)$.

For the Lefschetz motive $\mathbb{L}^{\otimes a}_R = (\mathbb{P}^a, [\mathbb{P}^a \times \{pt\}])$, we have
$$\mathrm{CH}^k(\mathbb{L}^{\otimes a}_R) \;=\; \mathrm{CH}^{k-a}(\mathrm{Spec}\,\mathbb{C})_R \;=\; \begin{cases} R & \text{if } k = a, \\ 0 & \text{if } k \neq a, \end{cases}$$
and for $k = a$ the cycle class map $R \to H^{2a}(\mathbb{L}^{\otimes a}, R) \cong R$ is an isomorphism. Hence $\mathrm{CH}^k(\mathbb{L}^{\otimes a}_R)_{\mathrm{hom}} = 0$ and $\mathrm{Griff}^k(\mathbb{L}^{\otimes a}_R) = 0$ for all $k, a \ge 0$. By additivity of $\mathrm{Griff}^k$ on direct sums, if $h(X)_R \cong \bigoplus_j \mathbb{L}^{\otimes a_j}_R$, then $\mathrm{Griff}^k(X) \otimes \mathbb{Z}_{(2)} = 0$, whence $\mathrm{Griff}^k(X)/2 = 0$, a contradiction.

*(2)* Suppose $X$ admitted an affine paving $X = \bigsqcup_{j=1}^m U_j$ with $U_j \cong \mathbb{A}^{d_j}_\mathbb{C}$ (ordered so that $Z_r := \bigsqcup_{j \le r} U_j$ is closed for each $r$). By Fulton [Ful98, Example 1.9.1 and Example 19.1.11], for every smooth complex projective variety admitting an affine paving, the cycle class map $\mathrm{cl}^k : \mathrm{CH}^k(X) \to H^{2k}(X, \mathbb{Z})$ is an isomorphism for every $k \ge 0$. In particular, $\mathrm{CH}^k(X)_{\mathrm{hom}} = 0$, so $\mathrm{Griff}^k(X) = 0$ for all $k \ge 0$, contradicting $\mathrm{Griff}^k(X)/2 \neq 0$.

*(3)* Because $X_5$ is smooth, complex projective, and rationally connected (`arXiv:2612.13540`), Kollár–Miyaoka–Mori's theorem implies that any two points $x, y \in X_5(\mathbb{C})$ lie on a single rational curve $\mathbb{P}^1_\mathbb{C} \to X_5$. Hence $x \sim_R y$ for all $x, y \in X_5(\mathbb{C})$, giving $X_5(\mathbb{C})/R = \{*\}$, and every degree-$0$ $0$-cycle on $X_5$ is rationally equivalent to $0$, giving $\deg : \mathrm{CH}_0(X_5) \xrightarrow{\sim} \mathbb{Z}$. Combining this with $\mathrm{Griff}^3(X_5)/2 \neq 0$ gives the stated separation. $\square$

### 2.3 Theorem 2.2: Blindness of Universal $\mathrm{CH}_0$-Triviality and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$ to $\mathrm{Griff}^{\ge 3}$

A key subtlety in dimension $5$ is that, unlike $\mathrm{Griff}^2$ (which vanishes whenever a smooth complex projective variety admits an integral decomposition of the diagonal, i.e., is universally $\mathrm{CH}_0$-trivial, by Bloch–Srinivas [BS83]), the codimension-$3$ Griffiths group $\mathrm{Griff}^3$ is **not** forced to vanish even by rationality or universal $\mathrm{CH}_0$-triviality. We make this precise and derive the exact motivic dichotomy for Lange's $X_5$.

**Theorem 2.2 (Unconditional).**
1. *(Rationality, universal $\mathrm{CH}_0$-triviality, and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$ do not kill $\mathrm{Griff}^3$)* *Let $Y \subset \mathbb{P}^5_\mathbb{C}$ be a smooth quintic threefold (embedded as a hypersurface in a hyperplane $\mathbb{P}^4 \subset \mathbb{P}^5$), so that $\mathrm{Griff}^2(Y) \neq 0$ by Clemens [Cle83]. Then the blowup $\widetilde{X} := \mathrm{Bl}_Y(\mathbb{P}^5)$ is a smooth complex projective **rational** fivefold satisfying:*
   - *$|\widetilde{X}(\Omega)/R| = 1$ and $\mathrm{CH}_0(\widetilde{X}_\Omega) \cong \mathbb{Z}$ for EVERY field extension $\Omega \supset \mathbb{C}$ (universal $\mathrm{CH}_0$-triviality);*
   - *$[\widetilde{X}] \equiv 1 \pmod{\mathbb{L}}$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L}) \cong \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$ (Larsen–Lunts [LL03]);*
   - *yet $\mathrm{Griff}^3(\widetilde{X}) \cong \mathrm{Griff}^2(Y) \neq 0$, and the Chow motive $h(\widetilde{X})$ is non-Tate, with its defect $[\widetilde{X}] - [\mathbb{P}^5] = \mathbb{L}([Y] - [\mathbb{P}^3])$ lying strictly in the $\mathbb{L}$-divisible ideal $(\mathbb{L}) \subset K_0(\mathrm{Var}_\mathbb{C})$.*
2. *(Motivic Dichotomy for Lange's Mori Fibre Space $X_5 \to \mathbb{P}^4$ of `arXiv:2612.13540`)* *For Lange's rationally connected fivefold $X_5$, exactly one of the following holds:*
   - **(Case I: Stably irrational)** *$X_5$ is not stably rational, in which case $[X_5] \not\equiv 1 \pmod{\mathbb{L}}$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L}) \cong \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$; or*
   - **(Case II: Stably rational)** *$X_5$ is stably rational (hence universally $\mathrm{CH}_0$-trivial and $[X_5] \equiv 1 \pmod{\mathbb{L}}$), in which case its non-Tate Chow-motive defect (Theorem 2.1(1)) lies strictly in the kernel of the stable-birational quotient $K_0(\mathrm{Var}_\mathbb{C}) \to K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$ — showing that even a Mori fibre space over $\mathbb{P}^4$ can hide a mod-$2$ non-Tate Griffiths obstruction inside $(\mathbb{L})$.*

**Proof.**
*(1)* Since $Y \subset \mathbb{P}^5$ is smooth of codimension $c = 2$, the blowup $\widetilde{X} = \mathrm{Bl}_Y(\mathbb{P}^5)$ is birational to $\mathbb{P}^5$, hence rational over $\mathbb{C}$. Every rational variety over $\mathbb{C}$ is universally $\mathrm{CH}_0$-trivial (by birational invariance of $\mathrm{CH}_0(-_\Omega)$ for smooth proper varieties) and satisfies $|\widetilde{X}(\Omega)/R| = |\mathbb{P}^5(\Omega)/R| = 1$ for every field extension $\Omega \supset \mathbb{C}$. By the blowup relation in $K_0(\mathrm{Var}_\mathbb{C})$, the exceptional divisor is a $\mathbb{P}^1$-bundle over $Y$, so
$$[\widetilde{X}] \;=\; [\mathbb{P}^5] - [Y] + [\mathbb{P}^1][Y] \;=\; [\mathbb{P}^5] + \mathbb{L}[Y].$$
Since $[\mathbb{P}^5] = 1 + \mathbb{L} + \dots + \mathbb{L}^5 \equiv 1 \pmod{\mathbb{L}}$, we have $[\widetilde{X}] \equiv 1 \pmod{\mathbb{L}}$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L}) \cong \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$.

On the other hand, by the blowup formula for Chow groups [Ful98, Theorem 6.7],
$$\mathrm{CH}^3(\widetilde{X}) \;\cong\; \mathrm{CH}^3(\mathbb{P}^5) \oplus \mathrm{CH}^2(Y).$$
Because this splitting is induced by algebraic correspondences (pullback along the blowup $\pi : \widetilde{X} \to \mathbb{P}^5$ and pushforward from the exceptional divisor $j_* \circ p^* : \mathrm{CH}^2(Y) \to \mathrm{CH}^3(\widetilde{X})$), it respects both homological and algebraic equivalence. Since $\mathrm{Griff}^3(\mathbb{P}^5) = 0$, we obtain an isomorphism
$$\mathrm{Griff}^3(\widetilde{X}) \;\cong\; \mathrm{Griff}^2(Y) \;\neq\; 0.$$
In particular, the non-Tate summand $\mathbb{L} \otimes h(Y)$ of $h(\widetilde{X})$ is invisible modulo $\mathbb{L}$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$.

*(2)* By Larsen–Lunts [LL03, Theorem 2.3], the class of a smooth complex projective variety $X$ in $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L}) \cong \mathbb{Z}[\mathrm{SB}_\mathbb{C}]$ equals $1 = [\mathrm{Spec}\,\mathbb{C}]$ if and only if $X$ is stably rational. Applying this to $X_5$ and combining with Theorem 2.1(1) (which proves $h(X_5)_{\mathbb{Z}_{(2)}}$ is non-Tate regardless of whether $X_5$ is stably rational) yields the exact dichotomy. $\square$

**Remark 2.3 (Implications for Manin $R$-Equivalence Encodings).** In the Manin programme (`hexagon:2612.00539`), undecidability of $R$-equivalence is a $0$-cycle / rational-curve phenomenon over non-algebraically-closed fields such as $\mathbb{Q}$. Theorems 2.1 and 2.2 show that over $\mathbb{C}$, the entire $0$-cycle/$R$-equivalence layer collapses on all rationally connected varieties (and even universally over all fields $\Omega \supset \mathbb{C}$ on rational fivefolds like $\mathrm{Bl}_Y(\mathbb{P}^5)$), while higher-codimension cycle equivalence ($\mathrm{Griff}^3$) remains genuinely non-trivial — even modulo $2$ on Mori fibre spaces over $\mathbb{P}^4$ (`arXiv:2612.13540`). Thus $R$-equivalence encodings and $0$-cycle invariants cannot detect higher-codimension Griffiths obstructions.

---

## Section 3: Toric ($\mathbb{F}_1$) Decidability vs. Determinantal ($\mathrm{BLIN}$) Undecidability and the Non-Toric-Degenerating Fano Fourfold (`hexagon:2612.00892`)

### 3.1 Unconditional Geometry of the Determinantal Fourfold $Y \subset \mathbb{P}^8$

Let $M(x) = (L_{ij}(x))_{1 \le i,j \le 4}$ be a general $4 \times 4$ matrix of linear forms on $\mathbb{P}^8$ over a field $k$ of characteristic $0$, and let
$$Y \;=\; V(I_3(M)) \;\subset\; \mathbb{P}^8$$
be the scheme cut out by the sixteen $3 \times 3$ minors of $M(x)$.

**Proposition 3.0 (Unconditional Bilinear/Rational Structure of $Y \subset \mathbb{P}^8$).** *For a general $4 \times 4$ matrix $M(x)$ of linear forms on $\mathbb{P}^8$ over $k$ (char $0$):*
1. *In $\mathbb{P}(\mathrm{Mat}_{4 \times 4}) = \mathbb{P}^{15}$, the locus of matrices of rank $\le 2$ has codimension $(4 - 2)^2 = 4$ and the locus of rank $\le 1$ has codimension $(4 - 1)^2 = 9$. Hence intersecting with a general $\mathbb{P}^8 \subset \mathbb{P}^{15}$ (codimension $7$) produces a smooth fourfold $Y \subset \mathbb{P}^8$ on which $\mathrm{rk}\, M(x) = 2$ identically.*
2. *Consequently, $Y$ is the projection to $\mathbb{P}^8$ of the bilinear incidence locus $\{(x, W) \in \mathbb{P}^8 \times \mathrm{Gr}(2, 4) : M(x)|_W = 0\}$ (locally $8$ bilinear equations $M(x) u_1 = 0$, $M(x) u_2 = 0$), and the two kernel morphisms*
   $$p_1 : Y \to \mathrm{Gr}(2, 4) \cong Q^4, \quad x \mapsto \ker M(x), \qquad p_2 : Y \to \mathrm{Gr}(2, 4) \cong Q^4, \quad x \mapsto \ker M(x)^T$$
   *are birational contractions onto the smooth $4$-dimensional quadric $Q^4 \subset \mathbb{P}^5$ (blowing up $Q^4$ along a smooth surface).*
3. *Therefore, $Y$ is geometrically rational (and $k$-rational whenever $Y(k) \neq \emptyset$, since $Q^4$ is $k$-rational by stereographic projection from $p_1(y) \in Q^4(k)$). In particular, $|Y(\mathbb{C})/R| = 1$, $Y$ is universally $\mathrm{CH}_0$-trivial over $\mathbb{C}$, and $|Y(k)/R| = 1$ whenever $Y(k) \neq \emptyset$.*

**Proof.** Parts (1) and (2) are classical determinantal geometry: the rank-$\le r$ determinantal variety in $\mathbb{P}(\mathrm{Mat}_{4 \times 4})$ has codimension $(4 - r)^2$ and singular locus equal to the rank-$\le (r - 1)$ locus. Since $9 > 8$, a general $\mathbb{P}^8 \subset \mathbb{P}^{15}$ avoids the rank-$\le 1$ locus entirely and meets the smooth rank-$2$ locus transversely, so $Y$ is smooth of dimension $8 - 4 = 4$ with $\mathrm{rk}\, M(x) = 2$ everywhere on $Y$. Thus $x \mapsto \ker M(x)$ and $x \mapsto \ker M(x)^T$ are everywhere-defined morphisms to $\mathrm{Gr}(2, 4) \cong Q^4 \subset \mathbb{P}^5$. For a general $2$-plane $W \in \mathrm{Gr}(2, 4)$, the linear condition $M(x)|_W = 0$ imposes $4 \times 2 = 8$ linearly independent linear equations on $\mathbb{P}^8$, determining a unique point $x \in Y$; hence $p_1, p_2$ are birational. For Part (3), if $y \in Y(k)$ then $p_1(y) \in Q^4(k)$, so stereographic projection from $p_1(y)$ gives a $k$-birational isomorphism $Q^4 \sim_k \mathbb{P}^4_k$; thus $Y \sim_k Q^4 \sim_k \mathbb{P}^4_k$ is $k$-rational, whence $|Y(k)/R| = 1$ and $\mathrm{Br}(Y)/\mathrm{Br}(k) = 0$. $\square$

---

### 3.2 Theorem 3.1: Unconditional Toric ($\mathbb{F}_1$) Decidability vs. Projective Bilinear / Determinantal ($\mathrm{BLIN}$) $\Sigma^0_1$-Completeness

We now prove the sharp unconditional complexity wall between toric/binomial ($\mathbb{F}_1$) varieties and projective quadratic/bilinear ($\mathrm{BLIN}$) and determinantal schemes over $\mathbb{Z}$ and $\mathbb{Q}$.

**Theorem 3.1 (Unconditional; uses Bhargava–Burungale `2611.16130` for $\mathbb{Q}$).**

1. *(Toric / $\mathbb{F}_1$ Geometric Benignity and Decidability)*
   - *Every smooth projective toric variety $X_\Sigma$ over $\mathbb{Q}$ is $\mathbb{Q}$-rational, satisfies $|X_\Sigma(\mathbb{Q})/R| = 1$ and $\mathrm{Br}(X_\Sigma)/\mathrm{Br}(\mathbb{Q}) = 0$, and admits a Białynicki-Birula affine paving (hence has a pure Tate Chow motive and $\mathrm{Griff}^i(X_\Sigma) = 0$ for all $i \ge 0$).*
   - *For any finite system of binomial equations $\mathbf{x}^{\mathbf{a}_j} = \mathbf{x}^{\mathbf{b}_j}$ ($j = 1, \dots, r$, $\mathbf{a}_j, \mathbf{b}_j \in \mathbb{Z}_{\ge 0}^n$; i.e., a Deitmar $\mathbb{F}_1$-subscheme / toric monoid scheme), the existence of a solution in $\mathbb{Z}^n$ (or in $\mathbb{Q}^n$, or in $(\mathbb{Q}^\times)^n$) is **decidable**.*
2. *(Projective Bilinear / Quadratic $\Sigma^0_1$-Completeness over $\mathbb{Q}$)*
   *The decision problem asking whether a projective variety $V \subset \mathbb{P}^K_{\mathbb{Q}}$ defined by a finite system of homogeneous quadratic (equivalently, bilinear) equations with integer coefficients satisfies $V(\mathbb{Q}) \neq \emptyset$ is **$\Sigma^0_1$-complete (undecidable)**.*
3. *(Determinantal $\Sigma^0_1$-Completeness over $\mathbb{Z}$ and $\mathbb{Q}$)*
   *The decision problem asking whether an affine determinantal scheme $W = V(I_3(M_1), \dots, I_3(M_L)) \subset \mathbb{A}^K$ cut out by the $3 \times 3$ minors of $3 \times 3$ matrices of affine-linear forms over $\mathbb{Z}$ has a $\mathbb{Z}$-point (respectively, a $\mathbb{Q}$-point) is **$\Sigma^0_1$-complete (undecidable)**.*

**Proof.**
*(1)* A smooth projective toric variety $X_\Sigma$ over $\mathbb{Q}$ contains the split torus $\mathbb{G}_{m,\mathbb{Q}}^n$ as a dense open subset, hence is $\mathbb{Q}$-rational, giving $|X_\Sigma(\mathbb{Q})/R| = 1$ and $\mathrm{Br}(X_\Sigma)/\mathrm{Br}(\mathbb{Q}) = 0$. Choosing a generic one-parameter subgroup $\lambda : \mathbb{G}_m \to T$ (avoiding all facet normals of $\Sigma$) induces a Białynicki-Birula stratification of $X_\Sigma$ into affine spaces $\mathbb{A}^{d_\sigma}$, so $X_\Sigma$ is cellular, its Chow motive is pure Tate, and $\mathrm{Griff}^*(X_\Sigma) = 0$.

For decidability of a binomial system $\mathbf{x}^{\mathbf{a}_j} = \mathbf{x}^{\mathbf{b}_j}$ ($j = 1, \dots, r$) over $\mathbb{Q}^n$ (or $\mathbb{Z}^n$): branch over the $2^n$ subsets $S \subseteq \{1, \dots, n\}$ specifying which coordinates $x_i$ vanish ($x_i = 0$ for $i \in S$, $x_i \neq 0$ for $i \notin S$). Any equation with both sides containing a coordinate in $S$ holds identically ($0 = 0$); any equation with exactly one side containing a coordinate in $S$ is unsatisfiable on this stratum. On the remaining torus stratum $x_i \in \mathbb{Q}^\times$ ($i \notin S$), the system becomes $\prod_{i \notin S} x_i^{c_{ji}} = 1$ where $c_{ji} = a_{ji} - b_{ji} \in \mathbb{Z}$. This ALWAYS has the solution $x_i = 1$ for all $i \notin S$ (which lies in $\mathbb{Z}^\times \subset \mathbb{Q}^\times$)! More generally, even for inhomogeneous binomial systems $\mathbf{x}^{\mathbf{a}_j} = \gamma_j \mathbf{x}^{\mathbf{b}_j}$ with $\gamma_j \in \mathbb{Q}^\times$: factoring each $\gamma_j = \varepsilon_j \prod_{p \in \mathcal{P}} p^{v_p(\gamma_j)}$ over the finite set $\mathcal{P}$ of primes dividing the numerators/denominators of $\gamma_j$ reduces solvability over $\mathbb{Q}^\times$ (resp. $\mathbb{Z} \setminus \{0\}$) to (a) a linear system over $\mathbb{F}_2$ for the signs $\varepsilon_j \in \{\pm 1\}$, and (b) for each $p \in \mathcal{P}$, a linear system $C \mathbf{e}_p = \mathbf{v}_p$ over $\mathbb{Z}$ (resp. over $\mathbb{Z}_{\ge 0}$, decidable by Smith normal form / integer linear programming), plus checking that the remaining primes can be set to exponent $0$. Every step is effective and terminates.

*(2)* Clearly $\{V \subset \mathbb{P}^K : V(\mathbb{Q}) \neq \emptyset\}$ is recursively enumerable ($\Sigma^0_1$) by enumerating rational tuples in $\mathbb{P}^K(\mathbb{Q})$. To prove $\Sigma^0_1$-hardness, we give a self-contained many-one reduction from $\mathrm{H10}(\mathbb{Z})$ (which is $\Sigma^0_1$-complete by Matiyasevich's theorem) using Bhargava–Burungale (`2611.16130`: $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$).

Let $P(x_1, \dots, x_m) \in \mathbb{Z}[x_1, \dots, x_m]$ be an arbitrary polynomial. By `2611.16130`, there exists a fixed polynomial $D(x, w_1, \dots, w_s) \in \mathbb{Z}[x, w_1, \dots, w_s]$ such that for all $x \in \mathbb{Q}$,
$$x \in \mathbb{Z} \;\Longleftrightarrow\; \exists\, w_1, \dots, w_s \in \mathbb{Q},\; D(x, w_1, \dots, w_s) = 0.$$
We first clear denominators in the rational witnesses $w_{i,j} = u_{i,j} / v_{i,j}$ ($1 \le i \le m$, $1 \le j \le s$) by letting $\widetilde{D}(x_i, u_{i,1}, v_{i,1}, \dots, u_{i,s}, v_{i,s}) \in \mathbb{Z}[\dots]$ be the polynomial obtained by multiplying $D(x_i, u_{i,1}/v_{i,1}, \dots, u_{i,s}/v_{i,s})$ by $\prod_{j=1}^s v_{i,j}^{\deg_{w_j}(D)}$, and adding the Lagrange four-square positivity constraints
$$v_{i,j} \;=\; 1 + y_{i,j,1}^2 + y_{i,j,2}^2 + y_{i,j,3}^2 + y_{i,j,4}^2 \qquad (1 \le i \le m,\; 1 \le j \le s).$$
Observe that:
- If $P(x_1, \dots, x_m) = 0$ has a solution in $\mathbb{Z}^m$, then for each $i$ there exist $w_{i,j} \in \mathbb{Q}$ with $D(x_i, \mathbf{w}_i) = 0$. Writing $w_{i,j} = u_{i,j} / v_{i,j}$ with $u_{i,j} \in \mathbb{Z}$ and $v_{i,j} \in \mathbb{Z}_{\ge 1}$, Lagrange's four-square theorem yields $y_{i,j,1}, \dots, y_{i,j,4} \in \mathbb{Z}$ with $v_{i,j} - 1 = \sum_{r=1}^4 y_{i,j,r}^2$. Thus the expanded system has a solution in which **every** variable lies in $\mathbb{Z} \subset \mathbb{Z}_{(2)}$.
- Conversely, if the expanded system has a solution in $\mathbb{Q}$, then $v_{i,j} = 1 + \sum_{r=1}^4 y_{i,j,r}^2 \ge 1 > 0$, so $v_{i,j} \neq 0$, whence $w_{i,j} := u_{i,j}/v_{i,j} \in \mathbb{Q}$ satisfies $D(x_i, \mathbf{w}_i) = 0$. By `2611.16130`, this forces $x_1, \dots, x_m \in \mathbb{Z}$, and $P(x_1, \dots, x_m) = 0$.

Next, introduce auxiliary variables $t_1, \dots, t_N$ (including all original variables $x_i, u_{i,j}, v_{i,j}, y_{i,j,r}$ and intermediate monomial products) to rewrite the entire expanded polynomial system as a finite system of affine **quadratic** equations
$$q_\ell(t_1, \dots, t_N) \;=\; 0 \qquad (\ell = 1, \dots, L)$$
with integer coefficients. Because every intermediate product of integers is an integer, the quadratic system has a solution in $\mathbb{Q}^N$ if and only if it has a solution in $\mathbb{Z}^N$ (and if and only if $P(\mathbf{x}) = 0$ has a solution in $\mathbb{Z}^m$).

Now homogenize to $\mathbb{P}^{4N}$ with homogeneous coordinates
$$\mathbf{Z} \;=\; (z_0 : t_1 : \dots : t_N : a_{1,1} : a_{1,2} : a_{1,3} : \dots : a_{N,1} : a_{N,2} : a_{N,3})$$
and define the projective variety $V \subset \mathbb{P}^{4N}_{\mathbb{Q}}$ by the homogeneous quadratic equations
$$Q_\ell(z_0, t_1, \dots, t_N) \;=\; 0 \quad (\ell = 1, \dots, L),$$
$$a_{j,1}^2 + a_{j,2}^2 + a_{j,3}^2 \;=\; 28 t_j^2 + z_0^2 \quad (j = 1, \dots, N),$$
where $Q_\ell(z_0, \mathbf{t}) := z_0^2 q_\ell(t_1/z_0, \dots, t_N/z_0)$.

**Claim:** $V(\mathbb{Q}) \neq \emptyset$ if and only if $P(x_1, \dots, x_m) = 0$ has a solution in $\mathbb{Z}^m$.

*Proof of Claim.*
- ($\Leftarrow$) Suppose $P(\mathbf{x}) = 0$ has a solution in $\mathbb{Z}^m$. Then as shown above, there is a solution $(t_1, \dots, t_N) \in \mathbb{Z}^N$ to $q_\ell(\mathbf{t}) = 0$ ($\ell = 1, \dots, L$). For every $j = 1, \dots, N$, the integer $28 t_j^2 + 1$ is positive and satisfies $28 t_j^2 + 1 \equiv 1 \pmod 4$, hence is never of the form $4^a(8b + 7)$. By Legendre's three-square theorem, there exist integers $a_{j,1}, a_{j,2}, a_{j,3} \in \mathbb{Z}$ such that $a_{j,1}^2 + a_{j,2}^2 + a_{j,3}^2 = 28 t_j^2 + 1$. Setting $z_0 = 1$ yields a rational point $\mathbf{Z} \in V(\mathbb{Q})$.
- ($\Rightarrow$) Suppose $\mathbf{Z} \in V(\mathbb{Q})$. We first verify that $z_0 \neq 0$. Suppose for contradiction that $z_0 = 0$. Then for each $j = 1, \dots, N$, we have
  $$a_{j,1}^2 + a_{j,2}^2 + a_{j,3}^2 \;=\; 28 t_j^2 \;=\; 7 (2 t_j)^2.$$
  Clearing denominators, we obtain integers $(A_1, A_2, A_3, B) \in \mathbb{Z}^4$ (with $B$ proportional to $2 t_j$) satisfying $A_1^2 + A_2^2 + A_3^2 + B^2 = 8 B^2 \equiv 0 \pmod 8$. Since every integer square is congruent to $0, 1$, or $4 \pmod 8$, a sum of four squares is $\equiv 0 \pmod 8$ only if either all four are even (each $\equiv 0$ or $4 \pmod 8$) or all four are odd (impossible, since $1 + 1 + 1 + 1 = 4 \not\equiv 0 \pmod 8$). By infinite descent on $2$-adic valuation, $A_1 = A_2 = A_3 = B = 0$, hence $a_{j,1} = a_{j,2} = a_{j,3} = t_j = 0$ for every $j = 1, \dots, N$. Together with $z_0 = 0$, this contradicts $\mathbf{Z} \in \mathbb{P}^{4N}(\mathbb{Q})$.
  Thus $z_0 \neq 0$. Scaling to $z_0 = 1$, we obtain $(t_1, \dots, t_N) \in \mathbb{Q}^N$ satisfying $q_\ell(t_1, \dots, t_N) = 0$ for all $\ell = 1, \dots, L$, which as shown above forces $x_1, \dots, x_m \in \mathbb{Z}$ with $P(x_1, \dots, x_m) = 0$.

This proves the Claim and completes the proof of Part (2).

*(3)* Every Diophantine equation over $\mathbb{Z}$ (or $\mathbb{Q}$, using `2611.16130`) is equivalent to a finite system of affine linear equations $L_r(\mathbf{t}) = 0$ and multiplication equations $t_{i_s} t_{j_s} = t_{k_s}$. Each linear equation $L_r(\mathbf{t}) = 0$ is the vanishing of the $3 \times 3$ determinant
$$\det \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & 0 \\ 0 & 0 & L_r(\mathbf{t}) \end{pmatrix} \;=\; 0,$$
and each multiplication equation $t_{i_s} t_{j_s} - t_{k_s} = 0$ is the vanishing of the $3 \times 3$ determinant
$$\det \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & t_{i_s} \\ 0 & t_{j_s} & t_{k_s} \end{pmatrix} \;=\; 0.$$
Thus $\mathrm{H10}(\mathbb{Z})$ (resp. $\mathrm{H10}(\mathbb{Q})$) reduces many-one to the existence of $\mathbb{Z}$-points (resp. $\mathbb{Q}$-points) on affine $3 \times 3$ determinantal schemes. $\square$

---

### 3.3 Theorem 3.2 (Conditional on `hexagon:2612.00892`): The Toric-Degeneration Wall Inside the Rational Fano Locus

We now cross Proposition 3.0 and Theorem 3.1 with `hexagon:2612.00892` (AI-written, unaudited).

**Theorem 3.2 (Conditional on `hexagon:2612.00892`).** *Assume the main theorem of `hexagon:2612.00892`: for the smooth determinantal Fano fourfold $Y = V(I_3(M)) \subset \mathbb{P}^8$ cut out by the $3 \times 3$ minors of a general $4 \times 4$ matrix of linear forms, no flat proper family over a smooth connected complex curve contains both $Y$ and a normal Gorenstein toric Fano variety as fibers. Then:*

1. *(Separation of Rationality / $R$-Triviality from Toric Degenerability)* *Within the moduli of smooth complex Fano fourfolds, **rationality**, **$R$-equivalence triviality** ($|Y(\mathbb{C})/R| = 1$, and $|Y(k)/R| = 1$ over every field $k$ of definition with $Y(k) \neq \emptyset$), and **universal $\mathrm{CH}_0$-triviality** do NOT imply Gorenstein toric degenerability.*
2. *(Geometric Mirror of the $\mathbb{F}_1$ / $\mathrm{BLIN}$ Wall)* *The dichotomy of Theorem 3.1 between toric/$\mathbb{F}_1$ binomial schemes (decidable) and determinantal/bilinear ($\mathrm{BLIN}$) schemes ($\Sigma^0_1$-complete over $\mathbb{Z}$ and $\mathbb{Q}$) has a rigid geometric counterpart already at the most benign level of smooth rational Fano fourfolds: the $3 \times 3$ determinantal ideal $I_3(M)$ of $Y \subset \mathbb{P}^8$ (equivalent via Proposition 3.0 to the bilinear incidence system $M(x)|_W = 0$) is separated from the entire Gorenstein toric ($\mathbb{F}_1$) Fano locus under all flat proper degenerations over curves.*
3. *(Obstruction to Toric-Degeneration Transfer Principles)* *No universal algorithm or motivic/mirror-symmetry transfer principle can reduce all smooth rational Fano fourfolds (or their anticanonical section rings, contractions, or birational invariants) to normal Gorenstein toric Fano models via flat proper degeneration over a curve.*

**Proof.** By Proposition 3.0, $Y \subset \mathbb{P}^8$ is a smooth rational Fano fourfold (blowing up the smooth quadric $Q^4 = \mathrm{Gr}(2, 4)$ along a smooth surface), hence satisfies $|Y(\mathbb{C})/R| = 1$, is universally $\mathrm{CH}_0$-trivial over $\mathbb{C}$, and satisfies $|Y(k)/R| = 1$ over any field $k$ of definition with $Y(k) \neq \emptyset$. By the hypothesis (`hexagon:2612.00892`), $Y$ admits no flat proper degeneration over a smooth connected complex curve to any normal Gorenstein toric Fano variety. Parts (1), (2), and (3) follow immediately by contrasting this obstruction with Proposition 3.0 and Theorem 3.1. $\square$

---

## Section 4: Unified Architectural Comparison Across the Manin Hierarchy

The following table synthesizes the exact separations proved across Sections 1–3:

| Property / Invariant | Smooth Toric ($\mathbb{F}_1$) Varieties | Degree-$2$ Del Pezzo $S$ with $k$-Conic Bundle (`arXiv:2612.13538`) | Determinantal Fano $4$-fold $Y \subset \mathbb{P}^8$ (`hexagon:2612.00892`) | RC Mori Fibre Space $X_5 \to \mathbb{P}^4$ (`arXiv:2612.13540`) |
|---|---|---|---|---|
| Geometric rationality / RC | Rational | Rational over $\bar{k}$ | Rational (blowup of $Q^4$) | Rationally connected |
| $X(\mathbb{C})/R$ and $\mathrm{CH}_0(X_\mathbb{C})$ | Trivial | Trivial | Trivial | Trivial |
| $X(k)/R$ ($k$ number field) | Trivial | Trivial iff $k$-rational (forced by any $k$-cylinder); can be $> 1$ (BM obstruction) | Trivial whenever $Y(k) \neq \emptyset$ | Open over number fields; trivial over $\mathbb{C}$ |
| Polar $\mathbb{A}^d$-cylinder | Always (torus + BB cells) | Over $\bar{k}$ for $\lambda > 3$; over $k$ if $k$-rational $(-1)$-section; fails for $0 < \lambda \le 1$ w/o tacnodal pair | Rational blowup of $Q^4$ | **No affine paving** (Theorem 2.1(2)) |
| Pure Tate Chow motive ($\mathrm{Griff}^* = 0$) | Yes (BB paving) | Yes over $\bar{k}$ | Controlled by blown-up surface in $Q^4$ | **No** ($\mathrm{Griff}^3(X_5)/2 \neq 0$, Theorem 2.1(1)) |
| Gorenstein toric degeneration | Already toric | Yes (reflexive polygons / weak del Pezzo) | **No** (**Conditional on `hexagon:2612.00892`**) | — |
| Diophantine / Manin complexity | Decidable ($\mathbb{F}_1$ / lattice linear) | Dimension-$2$ exact collapse threshold under $k$-cylinders (Theorem 1.2) | Projective $\mathrm{BLIN}$ and affine $3\times 3$ determinantal families are $\Sigma^0_1$-complete over $\mathbb{Z}, \mathbb{Q}$ (Theorem 3.1) | $R$-equivalence & $0$-cycles blind to $\mathrm{Griff}^{\ge 3}$ (Theorem 2.2) |

---

## Open Questions

1. **Exact arithmetic descent of tacnodal/oscnodal polar cylinders ($0 < \lambda \le 3$)**: For $0 < \lambda \le 3$ on a smooth degree-$2$ del Pezzo surface $S$ over a number field $k$, when does a $k$-rational surface $S$ with a tacnodal pair over $\bar{k}$ admit a *$k$-defined* polar cylinder for $H_\lambda$? By Theorem 1.2(2), $k$-rationality is necessary; is Galois invariance of the tacnodal pair sufficient?
2. **Stable rationality and $K_0(\mathrm{Var}_\mathbb{C})/(\mathbb{L})$ class of Lange's $X_5$**: Which branch of the Theorem 2.2(2) dichotomy holds for Lange's rationally connected Mori fibre space $X_5 \to \mathbb{P}^4$ (`arXiv:2612.13540`) — is $X_5$ stably irrational ($[X_5] \not\equiv 1 \pmod{\mathbb{L}}$), or is it stably rational with its mod-$2$ non-Tate defect hidden inside $(\mathbb{L})$?
3. **Non-Gorenstein / $\mathbb{Q}$-Gorenstein toric degenerations of $Y \subset \mathbb{P}^8$**: Conditionally on `hexagon:2612.00892`, $Y \subset \mathbb{P}^8$ admits no flat degeneration to a normal *Gorenstein* toric Fano variety. Does $Y$ admit a flat degeneration to a $\mathbb{Q}$-Gorenstein (non-Gorenstein) toric Fano fourfold, or is the determinantal ideal $I_3(M)$ obstructed from the entire $\mathbb{Q}$-Gorenstein toric Fano locus?
4. **Minimal dimension for projective determinantal $\Sigma^0_1$-completeness over $\mathbb{Q}$**: Theorem 3.1(2)–(3) establishes $\Sigma^0_1$-completeness for projective quadratic/bilinear ($\mathrm{BLIN}$) varieties and affine $3 \times 3$ determinantal schemes over $\mathbb{Q}$. What is the sharp minimal codimension and matrix size for a *single* projective determinantal variety $V(I_k(M)) \subset \mathbb{P}^N$ over $\mathbb{Q}$ to be $\Sigma^0_1$-complete?

---

## References and Credits

- **[arXiv:2612.13538]** Sungwook Jang, Jaehyun Kim, and Alexander Perepechko, *Polar Cylinders of Conic Bundle Type on Smooth Del Pezzo Surfaces of Degree Two*, arXiv:2612.13538 (refereed-track preprint).
- **[arXiv:2612.13540]** Jan Lange, *A rationally connected variety with non-trivial Griffiths group*, arXiv:2612.13540 (refereed-track preprint).
- **[hexagon:2612.00892]** *A determinantal Fano fourfold with no degeneration to a Gorenstein toric Fano variety*, hexagon:2612.00892 (AI-written, unaudited; all results depending on it are explicitly marked conditional).
- **[2611.16130]** M. Bhargava and A. Burungale, *Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$ and undecidability of Hilbert's Tenth Problem over $\mathbb{Q}$* (house fact).
- **[hexagon:2612.00539]** *Undecidability of $R$-equivalence in the Manin programme* (Manin project context).
- **[hexagon:2612.00484]** *Projective-scheme universality in the Manin programme* (Manin project context).
- **[BS83]** S. Bloch and V. Srinivas, *Remarks on correspondences and algebraic cycles*, Amer. J. Math. 105 (1983), 1235–1253.
- **[Cle83]** H. Clemens, *Homological equivalence, modulo algebraic equivalence, is not finitely generated*, Publ. Math. IHÉS 58 (1983), 19–38.
- **[Cor07]** P. Corn, *The Brauer–Manin obstruction on del Pezzo surfaces of degree 2*, Proc. Lond. Math. Soc. 95 (2007), 735–777.
- **[CTS77]** J.-L. Colliot-Thélène and J.-J. Sansuc, *La $R$-équivalence sur les tores*, Ann. Sci. ÉNS 10 (1977), 175–229.
- **[CTS80]** J.-L. Colliot-Thélène and J.-J. Sansuc, *La descente sur les variétés rationnelles*, Journées de Géométrie Algébrique d'Angers (1980), 223–237.
- **[Ful98]** W. Fulton, *Intersection Theory*, 2nd ed., Springer, 1998.
- **[Isk79]** V. A. Iskovskikh, *Minimal models of rational surfaces over arbitrary fields*, Math. USSR-Izv. 14 (1980), 17–39.
- **[KT04]** A. Kresch and Yu. Tschinkel, *On the arithmetic of del Pezzo surfaces of degree 2*, Proc. Lond. Math. Soc. 89 (2004), 545–569.
- **[LL03]** M. Larsen and V. A. Lunts, *Motivic measures and stable birational geometry*, Mosc. Math. J. 3 (2003), 85–95.
- **[Man74]** Yu. I. Manin, *Cubic Forms: Algebra, Geometry, Arithmetic*, North-Holland, 1974.

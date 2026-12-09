# Master Synthesis — 4-Agent Audit & Grind on the Hodge Conjecture Programme

## 1. Bottom Line Verdict
We did **not** close the Hodge Conjecture, and we **rigorously ruled out** three of the four main approaches in the archive (the Ganz-tech "Trojan horse" / ZFC-independence route, the centered-divisor Markman-style secant-sheaf ansatz, and product-dominated auxiliary $n$-folds). At the same time, we **sharpened and proved** several genuinely clean results that isolate the exact mathematical razor's edge of the open Weil frontier.

## 2. What Survives vs. What Dies

### A. Ganz Tech & Logic/Complexity (Agents 1 & 4 — **CLOSED / KILLED AS A PROOF OR REFUTATION ROUTE**)
- **Literature Audit ([agent1_literature_audit.md](./agent1_literature_audit.md)):**
  - `hexagon:2612.00860v1` does **not exist**.
  - `2612.00484v2`, `2612.00539v1`, `2612.00619v1`, `2612.00734v1` exist on `hexagonmath.org`, but are **unreviewed AI-generated prose** with **no Lean 4 formalization** (contrary to `Pasted text(3).txt`).
  - Markman (`arXiv:2502.03415`) already proved HC for **all Weil fourfolds** (all discriminants) and **all split ($d=-1$) Weil sixfolds** over every imaginary quadratic field $K$.
  - The first genuinely open generic Weil frontier in verified literature is **non-split Weil sixfolds** ($2n=6$, $d \not\equiv -1 \pmod{N_{K/\mathbb{Q}}(K^\times)}$) and **generic split/non-split Weil eightfolds** ($2n=8$).
- **Logic & Obstructions ([agent4_logic_obstructions.md](./agent4_logic_obstructions.md)):**
  - **Post–Hodge Dichotomy over $\overline{\mathbb{Q}}$:** Since $\mathrm{Hdg}_{\overline{\mathbb{Q}}} \in \Pi^0_1$ and $\mathrm{Alg}_{\overline{\mathbb{Q}}} \in \Sigma^0_1$, if $\mathrm{RHC}_{\overline{\mathbb{Q}}}$ holds then *both* are decidable ($\Delta^0_1$) and minimal cycle degrees $B(X,p,\alpha)$ are computable.
  - **Shoenfield Absoluteness:** $\mathrm{RHC}_{\overline{\mathbb{Q}}} \in \Pi^0_2$ and $\mathrm{RHC}_{\mathbb{C}} \in \Pi^1_1$, so neither can be proved independent of $\mathrm{ZFC}$ by forcing or inner models.
  - **New Theorem (Uncomputable Witness Degrees on Constant-Rank Algebraic Families over $\mathbb{C}_{\mathrm{comp}}$):** In the family $A'_e = E_i \times E'_e$ ($\tau_e = 1 + 2^{-s}$ if $e$ halts at $s$, else $1$), every fibre has constant Picard rank $4$ and satisfies Hodge, yet the minimal isogeny/cycle degree $N_e = 2^s(2^s+1)$ vs $1$ is uncomputable.

### B. Secant Sheaves & Fano-of-Lines Realization (Agent 3 — **TWO NEW NO-GO THEOREMS**)
- **Secant Sheaves ([agent3_secant_realization.md](./agent3_secant_realization.md)):**
  - **Positive Chern-character fix:** A single indecomposable rank-2 null-correlation pullback $V = f^* N$ ($h = m(\theta_1+\theta_2)$) hits the exact target $i_* c_2(V) = d^3/12 + q D'^3/6$ with $q=1/4$ whenever $ab = 8m^2$ (e.g. $m=2, a=4, b=8$), eliminating direct sums.
  - **Hard Semiregularity No-Go Theorem:** For *every* simple centered divisor sheaf $E = i_*(V\otimes M)$ on a smooth ample $S \subset A$,
    $$\mathrm{ext}^2_A(E,E) = 12 + \frac{1}{12}\int_A d^4 + \frac{sq}{3}\int_A d\cdot D'^3 + 2\,\mathrm{ext}^1_0(E,E) > 20 \quad (\forall q > 0).$$
    For minimal even $(a,b)=(2,4)$, $\mathrm{ext}^2 \ge 140 + 1280q \gg 28 = \dim(H^{0,2}\oplus H^{1,3}\oplus H^{2,4})$. Thus **no centered divisor sheaf can be semiregular for $q > 0$**.
- **Ganz Fano-of-Lines Realization:**
  - Middle-cohomology landing forces $n = 2f+2-2p$ ($n=6, X_d \subset \mathbb{P}^7$ for a Weil fourfold).
  - Sommese–Lazarsfeld Lefschetz rules out $d=7$, forcing $d \ge 8$ ($b_6(X_d) \ge 720{,}602$).
  - Grothendieck–Lefschetz proves $q: I \to X_d$ can never be an embedding, and passing from $(A,W)$ to $(X_d, \Phi(W))$ is a faithful tautology that strictly worsens the problem.

### C. Weil Projector, Discriminant Compensation & Auxiliary $n$-Folds (Agent 2 + Synthesis — **THE SURVIVING FRONTIER**)
- **Half-Degree Intersection Reduction ([agent2_weil_cycles.md](./agent2_weil_cycles.md)):**
  - Using $I_{-m} = I_m$ and $S = U + U^{-1}$, the Weil certificate cuts required intersections in half from $I_0,\dots,I_{2n}$ to $I_0,\dots,I_n$:
    - **Gaussian sixfold ($n=3, a=2+i$):**
      $$q(C) = -\left(\frac{15625}{61952} I_0 - \frac{125}{33792} I_1 + \frac{5}{230912} I_2 - \frac{1}{15240192} I_3\right).$$
    - **Gaussian eightfold ($n=4, a=2+i$):**
      $$q(C) = \frac{9765625}{142737408} I_0 - \frac{15625}{60960768} I_1 + \frac{125}{162562048} I_2 + \frac{5}{1767862272} I_3 - \frac{1}{169714778112} I_4.$$
    Both verified to yield $q(\Delta^n) = 2$ on $(E\times E)^n$.
- **Universal $(2n \to 2n+2)$ Discriminant Compensation:**
  - Crossing any Weil $2n$-fold $(A,K,D)$ ($\det H_A = (-1)^n|D|$) with $S = E\times E$ ($H_S = \mathrm{diag}(1,-|D|)$) produces a **split** Weil $2(n+1)$-fold $X = A \times S$ ($\det H_X = (-1)^{n+1}|D|^2$). By Landherr's theorem + proper bounded cycle spaces + Künneth contraction, **HC for generic split Weil $2(n+1)$-folds unconditionally implies HC for all Weil $2n$-folds of arbitrary discriminant**.
  - In particular, **closing generic split Weil eightfolds ($2n=8$) unconditionally closes all non-split Weil sixfolds ($2n=6$)**!
- **Product No-Go Theorem:**
  - On a generic Weil $2n$-fold, **no** auxiliary $n$-fold $Y$ rationally dominated by a product $Y_1 \times Y_2$ ($C^n$, $\mathrm{Sym}^n C$, $S\times C$, and all their finite quotients) can ever satisfy $\int_Y \bigwedge^{2n} u(w) \neq 0$.
- **Exact Surviving Open Target:**
  - Construct an **indecomposable** 4-fold $Y \to A_{\mathrm{split}}^{(8)}$ (or an indecomposable 3-fold $Y \to A_{\mathrm{non\text{-}split}}^{(6)}$ / a non-divisor-generated Bridgeland/derived object $\mathcal{E}$ on $A$ outside the centered-divisor ansatz) with $q > 0$ certified by the $(n+1)$-term formula.

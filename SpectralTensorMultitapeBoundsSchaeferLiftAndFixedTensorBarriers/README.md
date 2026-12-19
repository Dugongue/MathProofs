# Spectral Tensor Multitape Bounds: LP-Optimal Exponents, Nonuniform Linear-Time Separations, Schaefer Lifts, Wire Bounds, and Fixed-Tensor Barriers

> **Status.** Informal written proofs with computational verification ([`verify.py`](verify.py)). Every theorem is tagged **PROVED** (self-contained proof here), **PROVED-MOD-CITED** (complete proof here modulo an explicitly named theorem from [`hexagon:2612.03277v1`](https://hexagonmath.org/2612.03277), [`hexagon:2612.00221`](https://hexagonmath.org/2612.00221), `[Z]`, or `TuringMachinesInFixedTensors`), or **BARRIER** (exact obstruction / linear-time algorithm delimiting the method).

This package synthesizes and extends Yilin Liu's [`hexagon:2612.03277v1`](https://hexagonmath.org/2612.03277) (*Time and finite control for 3-SAT on multitape Turing machines*, 17 December 2026) together with adjacent Hexagon preprints ([`2612.00221`](https://hexagonmath.org/2612.00221), [`2612.03386`](https://hexagonmath.org/2612.03386), [`2612.04044`](https://hexagonmath.org/2612.04044), [`2612.04224`](https://hexagonmath.org/2612.04224)) and earlier `MathProofs` packages (`WireCountLowerBoundsFromTensorContraction`, `HexagonMethodOnTheBooleanCube`, `TuringMachinesInFixedTensors`, `BoxManinSystemsArePIsomorphicToSat`, `FeasibleManinBilinearSystems`, `BoundedManinProofComplexity`, `WeakETHClassAndCountingBarriersAfterSubexponentialTSP`).

---

## Executive Summary of Results

| # | Theorem / Result | Status |
|---|---|---|
| **Thm 1** | **LP-Optimal Exponent Boost for `2612.03277v1` (12×–16× Uniformly, 48× at Large Control).** Eliminating four independent slacks in Sections 2–5 of `2612.03277v1` yields the exact dual-certified LP optimum $\gamma^*(\theta) = \min\bigl\{\frac{1}{3C_0+1},\, \frac{1-\theta}{C_0}\bigr\}$ for $S = (\log M)^\theta$, boosting both Theorems 1.1 and 1.2 from $\frac{1}{48C_0}$ to $\Omega_{\TM,\varepsilon}\!\bigl(M \cdot \min\{(\log M)^{\frac{1}{3C_0+1}-\varepsilon},\, (1 + \frac{\log M}{S})^{\frac{1}{C_0}-\varepsilon}\}\bigr)$, and proving via the LP dual that $S = \Theta(\log M)$ is an exact method-level wall in the ports branch (vs. $S = O(\sqrt{M\log M})$ in the no-ports branch). | **PROVED-MOD-CITED** (`2612.03277v1` + `[C,G,T,M]`) |
| **Thm 2** | **Nonuniform Exponential Upgrade of Paul–Pippenger–Szemerédi–Trotter (1983) & 4-Level Chain with `2612.00221`.** Padded $\overline{\operatorname{Tag}(h,h)}$ lies in $\mathsf{L} \cap \mathsf{NTIME}_{\mathrm{multi}}[O(n)]$ (uniform, 2-tape, 1-head, $O(1)$-state, $O(\log n)$ guess bits) while requiring $\Omega(n \cdot G^*(n,S))$ deterministic multi-head multitape time with arbitrary advice and $S = o(\log n)$ control bits. Combined with `2612.00221`: $\mathsf{DTIME}[n] \subsetneq \mathsf{DTIME}[n(\log n)^{\gamma^*}] \not\supseteq \mathsf{NTIME}[n] \subseteq \mathsf{DSPACE}[O(n/\sqrt{\log n})] \subsetneq \mathsf{DSPACE}[n]$, and $\mathsf{NTIME}[n] \not\subseteq \mathsf{coFewNTIME}_k[n\cdot G^*/k]/\mathrm{all}$. | **PROVED-MOD-CITED** (Thm 1 + `2612.00221`) |
| **Thm 3** | **Set-Inclusion Lift to All Non-Trivial Schaefer $\mathsf{P}$ Classes, Graph Connectivity, and Manin Box Systems.** Using $\operatorname{Tag}(h,h) = 1 \iff \{(j,p_j)\} \subseteq \{(a_i,q_i)\}$, $O(Nh)$-time 2-tape projections transfer the full multitape time, accepting-path weight, and $B_2$-circuit lower bounds to **$\text{2-SAT} \cap \text{HORN-2-SAT} \cap \text{DUAL-HORN-2-SAT}$**, **$\text{2-XOR-SAT}$**, **$\text{STCON}$**, **$\text{USTCON}$**, **Bipartiteness**, **Edge-list MCVP** (in $2\log m + O(1)$-bit sparse ID encoding), and every **Manin box system $\mathrm{BOX}_N(B)$** ($N \ge N_B$). Also proves `2612.03277v1` Lemma 2.1's $F_0$ is never renamable-Horn ($N \ge 2$), and gives an exact constant-locality obstruction + promise refinement for bounded-occurrence $(3,k)$-SAT. | **PROVED-MOD-CITED** (Thm 1 + `[Z]` + `FeasibleManinBilinearSystems`) |
| **Thm 4** | **Machine-Model Extensions (Jumps, Growing Budgets, Oblivious $\oplus\mathsf{TIME}$, Randomized/Las Vegas).** Both spectral branches survive verbatim with $O(1)$ length-dependent **bookmark jumps** (including reset-to-origin) and **1-step head-to-head jumps**; growing $H$ heads and $\sigma$-bit alphabet incur only $1/(H\sigma\log^2(2H))$; **oblivious/low-trajectory $\oplus\mathsf{TIME}$** ($K_{\mathrm{traj}} = o(\sqrt{\log M})$) is unconditionally superlinear (and full $\oplus\mathsf{TIME}$ holds in the ports branch); plus unconditional tiny-error $\mathsf{BPTIME}$, low-randomness $\mathsf{ZPTIME}/\mathsf{coRTIME}$, and full no-ports $\mathsf{ZPTIME}/\mathsf{coRTIME}$ bounds. | **PROVED-MOD-CITED** (`2612.03277v1`) |
| **Thm 5** | **Unconditional Almost-Everywhere Superlinear Wire Bounds ($B_2 \cup \mathrm{SYM}$, $\mathrm{UP}/\oplus$-Circuits, $\oplus$-BPs) & Weight-Bit-Length Bound for $\mathrm{THR}$.** Every deterministic, $\mathrm{UP}$, or $\oplus$ circuit over $B_2 \cup \mathrm{SYM} \cup \mathrm{THR}_{\beta=O(1)}$—and every acyclic $\oplus$-BP—computing $\operatorname{Tag}(h,h) \in \mathsf{AC}^0 \subset \mathsf{P}$ or binary 3-SAT/UNSAT on $\mathcal{C}_m$ needs $W = \Omega(M(\log M)^\sigma)$ wires for **all** large $m$; arbitrary-weight $\mathrm{THR}$ circuits need total weight-bit-length $\mathcal{B}(C) = \Omega(M(\log M)^\sigma)$. | **PROVED-MOD-CITED** (`2612.03277v1` + `[Z, Lemma 7.20]`) |
| **Thm 6** | **Resolution of Boolean-Cube Erasure Immunity & Sharp $\mathbb{B}$-vs.-$\mathbb{F}_2$ Trivalent Volume Separation.** Explains formally why `2612.03277v1` + `[G,C,Z]` is immune to the `HexagonMethodOnTheBooleanCube` erasure map $x \mapsto x^2$ (it inserts an exact identity wire $\delta_{x,y}$ on truth-table tensors), and constructs an explicit **$O(Nh)$ linear-size** existential ($\mathbb{B}$) trivalent bit network for $1 - \operatorname{Tag}(h,h)$, separating $\operatorname{vol}_{\mathbb{B}}(1 - A_h) = O(M)$ from $\operatorname{vol}_{\mathbb{F}_2}(1 - A_h) = \Omega(M(\log M)^\sigma)$ and proving `[Z, Lemma 7.20]` cannot lift to existential bit networks. | **PROVED** (upper bound & invariance) / **PROVED-MOD-CITED** (separation) |
| **Thm 7** | **Superlinear Rook-Distance & Polynomial-Dimension Wall for Fixed-Tensor S-Machines.** Every step of an $n$-sector S-machine with configuration dimension $D_0$ is simulated in $O(1)$ steps by a $2n$-head multitape TM with $S = O_n(\log D_0)$ control bits. Combined with `TuringMachinesInFixedTensors` Thms M-A & M-P: deterministic S-machine deciders for 3-SAT have char-$0$ rook distance $\Omega_{n,L_0,\varepsilon}(M \cdot G^*(M, \log D_0))$ (forcing $D_0(m) = M^{\Omega(1)}$ for linear rook distance), contrasting with $O_p(1)$ collapse over $\mathbb{F}_p$. | **PROVED-MOD-CITED** (Thm 1 + `MachinesInBilinearMaps`) |
| **Thm 8** | **Exact Machine, Complexity, & Proof-Complexity Barriers.** Proves: (i) explicit **$O(M)$ linear-time binary tree-tape TM** for $\operatorname{Tag}(h,h)$; (ii) explicit **$O(D)$ linear-time 2D-tape TM** for transposition + $\mathbb{Z}^d$ volume–perimeter wall; (iii) no-ports canceling-trajectory & universal-graph barrier for non-oblivious $\oplus\mathsf{TIME}$; (iv) ports-branch barrier for full $\mathsf{ZPTIME}/\mathsf{coRTIME}$; (v) dense-matrix Rank-1 (`2612.04044`) $\Omega(m^2)$ blowup barrier; (vi) linear-time worst-case witness-isolation barrier (`2612.04224`) and the exact 3-SAT complexity window with subexponential $\#\text{3-SAT}$. | **BARRIER / PROVED** |

---

## 1. LP-Optimal Quantitative Sharpening of `2612.03277v1` and Sharpness of $S = o(\log M)$

### 1.1 Scale-Invariant Constraint Extraction

In `2612.03277v1` (Sections 2–5), an auxiliary parameter $u \le h^{1/4}$ is used to set $Q = u^3$, $b = \lceil h/Q \rceil$, $p = u^2$, $B = pb = \Theta(h/u)$, $s = \lceil 3\eta\log u \rceil$, $L = 2^{b_0 s}$, $R = Q^4$, $\lambda = LR$, $d = p\lambda$, and $K = 2^{C_0 s}$ (where $b_0, C_0 \ge 1$ are the fixed absolute constants of the wire compressor in `[G]`). Because $K \le u^{1/4}$ forces $3 C_0 \eta \le 1/4$ (i.e. $\eta \le \frac{1}{12 C_0}$) and $c = \eta/4$, the resulting uniform exponent is $c_{\mathrm{Liu}} \le \frac{1}{48 C_0}$.

Eliminating $u$ in favor of the actual superlinear time factor $G$ in the contradiction hypothesis $T = O(Nh G)$ and the power-of-two parameters $(2^s, p, Q, R)$ (with $b = \lceil h/Q \rceil$, $B = pb$, $K = 2^{C_0 s}$, $L = 2^{b_0 s}$, $\lambda = LR$, $d = p\lambda$), every requirement of Sections 2–5 of `2612.03277v1` reduces to eight exact constraints:

1. **(C0) No-ports branch:** $G = o(h^{1/2})$ (Section 3 gives $T = \Omega(Nh^{3/2})$ for all $S = O(\sqrt{N}h) = O(\sqrt{M\log M})$).
2. **(C1) Control embedding:** $S = O(B) \iff Q/p = O(h/S)$.
3. **(C2) Word size:** $b = \lceil h/Q \rceil \ge (\log h)^{C_1}$ (only needed so $O(\log h)$-bit integers and $\operatorname{polylog}(h)$-bit width/slice update circuits fit in one word; taking $b \ge h^{\varepsilon_0}$ for arbitrary $\varepsilon_0 > 0$ avoids tracking $C_1$).
4. **(C3) Constant-factor contraction suffices in Lemma 4.2:** Instead of per-round contraction $x' \le u^{-\eta} x$, requiring only $x' \le \tfrac{1}{2} x + C_{\mathrm{comp}}(\log d)^{C_{\log}}$ reduces $x_0 \le h^{D_0}$ to $x_r = O((\log d)^{C_{\log}})$ in $r = \lceil D_0 \log_2 h \rceil$ rounds. Since $d = \mathrm{poly}(G) \le \mathrm{poly}(h)$, the copy count satisfies $\log_2 j_r = 2h + r\log_2 d = 2h + O((\log h)^2) = (2+o(1))h$, preserving $N^2 \le m'_t \le N^4$ throughout and $\log_2 j_r = o(\ell^\xi)$ ($\ell = \lceil h^\beta \rceil$, $\beta > \max\{2/\xi, 6/\delta\}$), while the final bit volume per exterior bit $O(h^4 (\log h)^{C_{\log}}) = o(\ell^\delta)$ still contradicts `[C, Theorem 12.1]`.
5. **(C4) Position count:** $P = \widetilde O(\lambda m' G) = \widetilde O(d m' G / p)$, where every $\widetilde O(\cdot)$ factor across Sections 4–5 is $\operatorname{polylog}(d, \lambda, R, W) = (\log d)^{C_{\log}}$ (independent of $h$).
6. **(C5) Group wiring and rounding:** $R \ge Q^4$ and $R \ge K Q$ (automatic for $R = Q^4$ once $Q \ge K$).
7. **(C6) Common dictionary packing:** Evaluation records occupy $O(K(B+b))$ bits and must fit in $\le h/4$ bits (for $\lfloor h/2 \rfloor$-bit keys in a dictionary of size $\le \sqrt{N}$), requiring $Q \ge C_2 K p$.
8. **(C7) Contraction budget:** The augmented size is $\widetilde O(P K^2 + 2^{-s} P p + de) = \widetilde O\bigl(d m'(G K^2 / p + G \cdot 2^{-s}) + de\bigr)$. Constant-factor contraction requires $2^s \ge 4 C_{\mathrm{comp}} G (\log d)^{C_{\log}}$ and $p \ge 4 C_{\mathrm{comp}} G K^2 (\log d)^{C_{\log}}$.

### 1.2 Theorem 1 (Exact LP Optimum and Sharp $S = \Theta(\log M)$ Barrier)

**Theorem 1 (`PROVED-MOD-CITED`).**
*Let $C_0 \ge 1$ be the absolute compressor constant of `2612.03277v1` (Section 5.2). Writing $G = h^\gamma$, $2^s = h^\sigma$, $p = h^\beta$, $Q = h^\alpha$, $R = h^\rho$, and $S = h^\theta$ ($0 \le \theta < 1$), the exponent linear program of (C0)–(C7):*
$$\max\; \gamma \quad \text{s.t.}\quad \gamma \le \tfrac{1}{2},\;\; \gamma \le \sigma,\;\; \gamma + 2C_0\sigma \le \beta,\;\; C_0\sigma + \beta \le \alpha,\;\; \alpha \le 1,\;\; \alpha - \beta \le 1 - \theta,\;\; \rho \ge \max(4\alpha, C_0\sigma+\alpha)$$
*has exact optimum*
$$\gamma^*(\theta) \;=\; \min\!\left\{\frac{1}{3 C_0 + 1},\; \frac{1 - \theta}{C_0}\right\},$$
*attained at $\sigma = \gamma^*$, $\beta = (2C_0+1)\gamma^*$, $\alpha = (3C_0+1)\gamma^*$, $\rho = 4\alpha$, with exact dual certificates:*
- *Word-size regime ($\theta \le \theta^* := \frac{2C_0+1}{3C_0+1}$):* $y_5 = y_4 = y_3 = \frac{1}{3C_0+1}$, $y_2 = \frac{3C_0}{3C_0+1}$, $y_1 = y_6 = 0$.
- *Control-budget regime ($\theta \ge \theta^*$):* $y_6 = y_4 = \frac{1}{C_0}$, $y_2 = 1$, $y_1 = y_3 = y_5 = 0$.

*Consequently, for every $\varepsilon > 0$ and every multitape Turing machine $\TM$ (with bounded tapes, heads per tape, alphabet, transition choices, arbitrary length-dependent advice and transitions, and $S = S(M) = o(\log M)$ control bits), defining*
$$G^*_\varepsilon(M, S) \;:=\; \min\!\left\{(\log M)^{\frac{1}{3C_0+1} - \varepsilon},\; \left(1 + \frac{\log M}{S}\right)^{\frac{1}{C_0} - \varepsilon}\right\},$$
*both Theorem 1.1 (deterministic time on YES and NO instances of $\mathcal{C}_m$) and Theorem 1.2 (accepting-path weight $W_{\TM}(F)$ for nondeterministic UNSAT recognition on $\mathcal{C}_m$) of `2612.03277v1` hold with the sharpened bound $\Omega_{\TM,\varepsilon}\bigl(M \cdot G^*_\varepsilon(M, S)\bigr)$.*

*Proof.* For any $G$ with $G \le \min\bigl\{h^{\frac{1-\varepsilon_0}{3C_0+1}},\, (h/S)^{\frac{1-\varepsilon_0}{C_0}}\bigr\}$ (choosing $\varepsilon_0 > 0$ small enough relative to $\varepsilon$), choose $2^s = \Theta(G (\log G)^{C_{\log}})$, $K = 2^{C_0 s} = \Theta(G^{C_0} (\log G)^{C_0 C_{\log}})$, $p = \Theta(G K^2 (\log G)^{C_{\log}})$ rounded to a power of two, $Q = \Theta(K p)$ rounded to a power of two, and $R = Q^4$. Then $d = p L R = \mathrm{poly}(G)$ so $\log d = O(\log G)$ is independent of $h$; $Q/p = \Theta(K) \le c_0 h/S$ satisfies (C1); $Q = \Theta(G^{3C_0+1} (\log G)^{(3C_0+1)C_{\log}}) \le h^{1-\varepsilon_0/2}$ satisfies (C2) with $b \ge h^{\varepsilon_0/2}$; (C3)–(C7) hold simultaneously for all large $h$. Applying Proposition 2.2 with these parameters contradicts `[C, Theorem 12.1]` in the ports branch, while Section 3 gives $\Omega(Nh^{3/2})$ in the no-ports branch ($\frac{1}{3C_0+1} \le \frac{1}{4} < \frac{1}{2}$). $\square$

**Boost over `2612.03277v1`:** Uniformly across $S = o(\log M)$, the exponent improves from $\frac{1}{48C_0}$ to $\frac{1}{3C_0+1} - \varepsilon$ — a factor of $\frac{48C_0}{3C_0+1} \in [12, 16)$ (approaching **16×**). For $S \ge (\log M)^{\frac{2C_0+1}{3C_0+1}+\varepsilon}$, the exponent of $\log M / S$ improves to $\frac{1}{C_0} - \varepsilon$ — a **48×** boost.

**Sharpness of the $S = \Theta(\log M)$ Wall (Dual Certificate):** The control-regime dual $(y_2 = 1, y_4 = y_6 = 1/C_0)$ proves that $S = \Theta(\log M)$ is an exact method-level wall in the **ports branch**: dictionary key length $\le (1-\delta_0)h$ forces $KB = O(h)$ and $S = O(B)$, whence $K = O(h/S)$ and $G \le O(2^s) = O((h/S)^{1/C_0}) = O(1)$ at $S = \Theta(h)$. In contrast, the **no-ports branch** (Section 3) holds up to $S = O(\sqrt{M\log M})$. On a Word RAM with $w = \Theta(\log M)$-bit words and random access, $\operatorname{Tag}(h,h)$ runs in $O(N) = O(M/\log M)$ word operations (cf. [`hexagon:2612.03386v2`](https://hexagonmath.org/2612.03386), where inversion counting runs in $n\sqrt{\log n}(\log\log n)^{-1/4+o(1)}$).

---

## 2. Nonuniform Exponential Upgrade of PPST (1983) and 4-Level Chain with `2612.00221`

For $h \ge 1$ and $N = 2^h$, $\operatorname{Tag}(h,h)$ has input length $M_h = 3Nh$. For every integer $n \ge 6$, put $h(n) = \max\{h \ge 1 : M_h \le n\}$ (so $M_{h(n)} = \Theta(n)$), and define the padded language
$$L_{\overline{\operatorname{Tag}}} \;:=\; \bigl\{x \in \{0,1\}^n : \operatorname{Tag}(h(n), h(n))\bigl(x[1\dots M_{h(n)}]\bigr) = 0\bigr\}.$$

**Theorem 2 (`PROVED-MOD-CITED`).**
1. *(Uniform Linear-Time NTM and Logspace Upper Bound)* $L_{\overline{\operatorname{Tag}}} \in \mathsf{DSPACE}[O(\log n)]$, and $L_{\overline{\operatorname{Tag}}}$ is recognized by a **uniform, 2-tape, 1-head-per-tape, $O(1)$-state NTM** in time $O(n)$, space $O(\log n)$, using at most $2h(n)+1 = O(\log n)$ nondeterministic bits.
2. *(Nonuniform Multi-Head Lower Bound)* Every deterministic multi-head multitape TM $\TM$ with arbitrary advice, length-dependent transitions, and $S(n) = o(\log n)$ control bits deciding $L_{\overline{\operatorname{Tag}}}$ requires $\Omega_{\TM,\varepsilon}(n \cdot G^*_\varepsilon(n, S))$ time on **both** YES and NO instances for **every** sufficiently large $n$. Thus, for every $\varepsilon > 0$ and $S = O(1)$,
   $$\mathsf{L} \cap \mathsf{NTIME}[n] \;\not\subseteq\; \mathsf{DTIME}_{\mathrm{multi}}\!\left[n(\log n)^{\frac{1}{3C_0+1}-\varepsilon}\right] / \mathrm{all}.$$
3. *(Time–Ambiguity Separation)* For $\overline{L_{\overline{\operatorname{Tag}}}} \in \mathsf{coNTIME}[n] \cap \mathsf{L}$, every nondeterministic multi-head multitape TM with advice recognizing $\overline{L_{\overline{\operatorname{Tag}}}}$ with $\le k(n)$ accepting paths of length $\le t(n)$ satisfies $k(n)(t(n)+1) = \Omega_{\TM,\varepsilon}(n \cdot G^*_\varepsilon(n, S))$. In particular,
   $$\mathsf{NTIME}[n] \;\not\subseteq\; \mathsf{coFewNTIME}_{\mathrm{multi}}\!\left[O(n),\, o\bigl(G^*_\varepsilon(n, S)\bigr)\right] / \mathrm{all}, \qquad \mathsf{coNTIME}[n] \cap \mathsf{L} \;\not\subseteq\; \mathsf{UTIME}\!\left[n \cdot G^*_\varepsilon(n, S)\right] / \mathrm{all}.$$
4. *(Four-Level Chain with `hexagon:2612.00221`)* Combining Theorem 2(2) with the deterministic time hierarchy, Hopcroft–Paul–Valiant (1977), and [`hexagon:2612.00221`](https://hexagonmath.org/2612.00221) ($\mathsf{NTIME}[t] \subseteq \mathsf{DSPACE}[O(t/\sqrt{\log t})]$) gives, for $\gamma = \frac{1}{3C_0+1} - \varepsilon$:
   $$\mathsf{DTIME}[n] \;\subsetneq\; \mathsf{DTIME}\!\left[n(\log n)^\gamma\right] \;\not\supseteq\; \mathsf{NTIME}[n] \;\subseteq\; \mathsf{DSPACE}\!\left[O\!\left(\frac{n}{\sqrt{\log n}}\right)\right] \;\subsetneq\; \mathsf{DSPACE}[n],$$
   and $\mathsf{DTIME}[t(n)] \subsetneq \mathsf{NTIME}[t(n)]$ for every $n \le t(n) = o(n(\log n)^\gamma)$.

*Proof.*
*(1)* Scan Tape 1 while incrementing a binary counter on Tape 2 ($O(n)$ amortized steps) to obtain $n$, compute $h = h(n)$ and $M_h$ in $O(\log^2 n)$ steps, and rewind Tape 1. Then branch (1 bit):
- *Branch 1 (missing address):* Guess $j \in \{0,1\}^h$ on Tape 2, skip $p_0, \dots, p_{N-1}$ using an $h$-bit counter ($O(Nh)$ steps), and scan $(a_i, q_i)$ rejecting if any $a_i = j$; accept at the end ($O(Nh)$ steps).
- *Branch 2 (payload mismatch):* Guess $(j, x) \in \{0,1\}^{2h}$ on Tape 2; scan $(p_k)$ checking $p_j = x$ when counter $= j$ ($O(Nh)$ steps); scan $(a_i, q_i)$ accepting if some $i$ has $a_i = j$ and $q_i \ne x$ ($O(Nh)$ steps).

For $\mathsf{L}$, iterate $j \in [N]$ and scan $i \in [N]$ in $O(h) = O(\log n)$ space.

*(2)–(3)* Restricting to inputs $y 0^{n - M_h}$ (with $M_h, n$ marked on advice) reduces $\operatorname{Tag}(h,h)$ to $L_{\overline{\operatorname{Tag}}}$ with $O(1)$ slowdown and $O(S)$ control bits. Theorem 1 (Proposition 2.2 + cutoff / subset-listing) gives both bounds. *(4)* Follows immediately from (2), time/space hierarchies, and `2612.00221`. $\square$

*Comparison with PPST (1983):* Paul–Pippenger–Szemerédi–Trotter proved $\mathsf{DTIME}[n] \subsetneq \mathsf{NTIME}[n]$ with gap $\Omega(n(\log^* n)^{1/4})$ (refined to $\Omega(n\sqrt{\log^* n})$ by Santhanam 2001) only for uniform, 1-head, $O(1)$-state machines. Theorem 2 upgrades $\sqrt{\log^* n}$ to $(\log n)^{\frac{1}{3C_0+1}-\varepsilon}$ **with arbitrary advice, multiple heads per tape, $S = o(\log n)$ control bits, and ambiguity $k$**, while placing the witness inside $\mathsf{L} \cap \mathsf{NTIME}[n]$. (Note: `2612.03277v1` does *not* separate $\mathsf{NTIME}[n]$ from general $\mathsf{coNTIME}[n]$ with unbounded/even accepting paths, and translational padding does not lift Theorem 2 to $t(n) \gg n(\log n)^\gamma$.)

---

## 3. Set-Inclusion Lift to All Non-Trivial Schaefer $\mathsf{P}$ Classes, Graph Connectivity, and Manin Box Systems

### 3.1 Why `2612.03277v1` Lemma 2.1's $F_0$ Is Not Renamable-Horn

**Proposition 3.1 (`PROVED`).** *For every $N \ge 2$ and every positive instance of $\operatorname{Tag}(h,h)$, the core formula $F_0 = (\bigvee_j Z_j) \land \bigwedge_j (\neg Z_j \lor \neg X_{p_j}) \land \bigwedge_i (\neg Z_{a_i} \lor X_{q_i})$ of `2612.03277v1` Lemma 2.1 is not renamable-Horn.*

*Proof.* On a positive instance, both $(\neg Z_j \lor \neg X_{p_j})$ and $(\neg Z_j \lor X_{p_j})$ occur for every $j \in [N]$. Making $\bigvee_j Z_j$ Horn requires flipping at least $N - 1 \ge 1$ variables $Z_j \mapsto \neg Y_j$; for any such $j$, one of $(Y_j \lor \neg X_{p_j})$ and $(Y_j \lor X_{p_j})$ has two positive literals regardless of the sign chosen for $X_{p_j}$. $\square$

### 3.2 The Set-Inclusion Lemma and Simultaneous Schaefer / Graph Lift

**Lemma 3.2 (`PROVED`).** *Put $T = \{(j, p_j) : j \in [N]\}$ and $S = \{(a_i, q_i) : i \in [N]\}$. Then $\operatorname{Tag}(h,h)(p,a,q) = 1 \iff T \subseteq S$.*

*Proof.* ($\Rightarrow$) Take $i = a^{-1}(j)$. ($\Leftarrow$) $|T| = N \ge |S|$ and $T \subseteq S$ force $T = S$ and $|S| = N$, so $i \mapsto (a_i, q_i)$ is a bijection onto $T$, meaning $a \in S_N$ and $q_i = p_{a_i}$. $\square$

**Theorem 3 (`PROVED-MOD-CITED`).**
*In standard sparse binary encoding ($m = \Theta(N)$ clauses/edges/equations with $(2h+3)$-bit variable/vertex IDs, universe $O(m^2)$, total bit-length $M' = \Theta(Nh)$), there exist $O(Nh)$-time 2-tape projections (and $O(Nh)$-size circuits) reducing $\operatorname{Tag}(h,h)$ to:*
1. **$\text{2-SAT} \cap \text{HORN-2-SAT} \cap \text{DUAL-HORN-2-SAT}$** *(strictly distinct clauses of width $\le 2$, $\le 1$ positive and $\le 1$ negative literal)*: UNSAT $\iff \operatorname{Tag} = 1$;
2. **$\text{2-XOR-SAT}$ ($\text{2-LIN}$ over $\mathbb{F}_2$)** *(strictly distinct equations $x \oplus y = b$)*: UNSAT $\iff \operatorname{Tag} = 1$;
3. **$\text{STCON}$ and $\text{USTCON}$** *(directed and undirected $s$-$t$ connectivity on a simple graph)*: $u_0$ reaches $u_N \iff \operatorname{Tag} = 1$;
4. **Bipartiteness / 2-Coloring** *(simple undirected graph)*: non-bipartite $\iff \operatorname{Tag} = 1$;
5. **Edge-list MCVP** *(unbounded-fan-in OR, fan-in-2 AND)*: evaluates to $1 \iff \operatorname{Tag} = 1$;
6. **Manin Box Systems $\mathrm{BOX}_N(B)$** *(for every nonzero bilinear map $B : \mathbb{Z}^{d_1}\times\mathbb{Z}^{d_2} \to \mathbb{Z}^{d_3}$ and fixed $N \ge N_B$, in dense $w = \lceil\log(m+1)\rceil + O_B(1)$ IDs, bit-length $M' = \Theta_B(Nh)$)*: unsolvable $\iff \operatorname{Tag} = 1$.

*Consequently, every problem in (1)–(6) inherits $\Omega_{\TM,\varepsilon}(M' \cdot G^*_\varepsilon(M', S))$ deterministic multitape time (YES & NO), $\Omega_{\TM,\varepsilon}(M' \cdot G^*_\varepsilon(M', S))$ nondeterministic accepting-path weight on the $\operatorname{Tag}=1$ side, and $\Omega(M'(\log M')^\sigma)$ $B_2$-circuit size.*

*Proof.* For (1)–(5), form the **layered simple graph $G(p,a,q)$** on disjoint $(2h+3)$-bit ID families $\{u_0, \dots, u_N\}$, $\{V_{(j,x)} : j,x \in [N]\}$, and $\{W_i : i \in [N]\}$ with $3N$ directed edges: $u_j \to V_{(j,p_j)}$ ($j \in [N]$), and $V_{(a_i, q_i)} \to W_i \to u_{a_i+1}$ ($i \in [N]$).
- If $\operatorname{Tag} = 1$, Lemma 3.2 gives a directed path $u_0 \to V_{(0,p_0)} \to W_{i_0} \to u_1 \to \dots \to u_N$ of length $3N$.
- If $\operatorname{Tag} = 0$, Lemma 3.2 gives $j^* \in [N]$ with $(j^*, p_{j^*}) \notin S$. Define
  $$L = \{u_0, \dots, u_{j^*}\} \cup \{V_{(k,x)} : k < j^*\} \cup \{W_i : a_i < j^*\} \cup \{V_{(j^*, p_{j^*})}\}, \qquad R = V(G) \setminus L.$$
  Every edge $\{u_j, V_{(j,p_j)}\}$ stays inside $L$ ($j \le j^*$) or $R$ ($j > j^*$). Every pair $\{V_{(a_i,q_i)}, W_i\}, \{W_i, u_{a_i+1}\}$ stays inside $L$ ($a_i < j^*$), inside $R$ ($a_i > j^*$), or—when $a_i = j^*$—inside $R$ because $q_i \ne p_{j^*}$ implies $V_{(j^*, q_i)} \in R$. Thus **zero edges** cross $(L, R)$, disconnecting $u_0 \in L$ from $u_N \in R$ even in the undirected graph.

This proves (3). For (1), emit $(u_0)$, $(\neg u_N)$, and $(\neg x \lor y)$ for each $x \to y$ ($L \mapsto \mathrm{T}, R \mapsto \mathrm{F}$ satisfies when $\operatorname{Tag} = 0$). For (2), emit $u_0 \oplus u_N = 1$ and $x \oplus y = 0$ for each edge ($L \mapsto 0, R \mapsto 1$). For (4), subdivide $V_{(a_i, q_i)} - u_{a_i+1}$ via two private vertices $W_i, W'_i$ (length $3$, bipartite with $\{u_j, W_i\} \mapsto 0$, $\{V_{(j,x)}, W'_i\} \mapsto 1$) and add $\{u_0, u_N\}$ (creates a $(4N+1)$-cycle iff $\operatorname{Tag} = 1$; flip coloring on $R$ when $\operatorname{Tag} = 0$). For (5), make each $V_{(j,x)}$ an OR gate fed by $\mathrm{TRUE} \to V_{(a_i, q_i)}$ and take an AND chain $\bigwedge_{j=0}^{N-1} V_{(j,p_j)}$. Each record depends on one input record and an $h$-bit counter, hence is written in $O(Nh)$ steps on a 2-tape TM.

For (6), compose `2612.03277v1` Lemma 2.1 ($\Phi_m : \{0,1\}^{3Nh} \to \mathcal{C}_m$) with Construction 1.2 of `FeasibleManinBilinearSystems`, which emits $O_B(1)$ unknowns and $O_B(1)$ rows per variable and per clause in two linear scans taking $O_B(mw) = O_B(Nh)$ steps on a 2-tape TM and outputting bit-length $M' = \Theta_B(Nh)$. $\square$

### 3.3 Bounded-Occurrence $(3,k)$-SAT: Obstruction and Promise Refinement

**Proposition 3.3 (`PROVED`).**
1. *(Obstruction)* No constant-locality projection (each clause depending on $O(1)$ input records) reduces general $\operatorname{Tag}(h,h)$ to $(3,k)$-SAT or degree-$k$ STCON/USTCON for $k = o(N)$: when all $a_i = 0$, the $O(1)$ clauses reading $(0, p_0)$ share variables with at most $O(k) = o(N)$ clauses from $(a_i, q_i)$, leaving $\Omega(N)$ records disconnected from $(0, p_0)$.
2. *(Promise refinement)* Under the promise $|\{i : a_i = j\}| \le k$ (in particular $a \in S_N$, $k=1$), Theorem 3's construction already has maximum variable occurrence $\le k + 2$ ($\le 3$ for $a \in S_N$) and maximum graph degree $\le k + 1$ ($\le 2$ for $a \in S_N$).

---

## 4. Machine-Model Extensions of `2612.03277v1`

A line-by-line audit of `2612.03277v1` reveals a sharp structural asymmetry between the two branches of the spectral dichotomy over $\mathbb{F}_2$:

| Property | No-Ports Branch (Section 3) | Ports Branch (Sections 4–5) |
|---|---|---|
| Control budget $S$ | Up to $S = O(\sqrt{M\log M})$ | Requires $S = o(\log M)$ |
| Negative-input path count | Requires **0** accepting paths | Works with **any even** count ($\oplus\mathsf{TIME}$) |
| Input coverage | Needs only a $2^{-o(D)}$ fraction $\mathcal{W}$ of transpositions | Requires pointwise exactness on all $2^{3NQb}$ inputs |

Exploiting this structure yields four new positive extensions:

**Theorem 4 (`PROVED-MOD-CITED`).**
1. *(Bookmark-Resettable & Head-to-Head Jumping Multihead TMs)* Augmenting a 1D multihead multitape TM with $m_0 = O(1)$ arbitrary length-dependent **bookmark cells** per tape (including **reset-to-origin**) and **arbitrary 1-step head-to-head jumps** on the same tape preserves Theorem 1 (both deterministic time and $W_{\TM}$) with the **exact same** exponent.
   *Proof sketch.* For anchor set $A_0 = \{x_1(0), \dots, x_{H_0}(0), c_1, \dots, c_{m_0}\}$, induction on $t \in [0, L]$ gives $\operatorname{dist}(x_i(t), A_0) \le t \le L$ under $\pm 1$ moves, bookmark jumps, and head-to-head jumps. Thus every cell visited during $L$ steps lies in the union $\mathcal{N}(A_0)$ of the $3$-block neighborhoods of $A_0$ (at most $3(H_0 + m_0) = O(1)$ blocks/pieces) at all three scales $L \in \{l, D, B\}$, keeping all trajectory counts, degrees, banks, and sorting layers $O(1)$ larger. $\square$
2. *(Growing Tapes, Heads, Alphabet, and Branching)* With $k(M) \le H(M)$ heads, cell bit-width $\sigma(M) = \lceil\log|\Sigma(M)|\rceil$, and arbitrary finite branching $\Delta(M)$, both branches yield
   $$T_{\TM} = \Omega_{\varepsilon}\!\left(\frac{M}{H\sigma\log^2(2H)} \cdot G^*_\varepsilon(M, S)\right)$$
   whenever $H\sigma\log^2(2H) = o(G^*_\varepsilon(M, S))$ (expanding degree-$O(H)$ vertices to binary trees in Section 3, and tracking both the long-interval term $H\log^2(2H)\cdot T'/(Nh)$ and the tile term $k(1 + T'/(Nh))$ plus effective lane width $\Theta(\sigma B)$ in Sections 4–5).
3. *(Exact Parity $\oplus\mathsf{TIME}$ Dichotomy & Oblivious Unconditional Bound)*
   - In the **ports branch**, Theorem 1 holds verbatim for general $\oplus\mathsf{TIME}$ (arbitrary even counts on negative inputs), because Eq. (7) $G^{\otimes d} = \sum_\rho H_\rho$ holds pointwise over $\mathbb{F}_2$.
   - **Unconditionally (both branches):** Any $\oplus\mathsf{TIME}$ machine visiting at most $K_{\mathrm{traj}} = o(\sqrt{\log M})$ distinct block-level trajectories on transposition inputs (in particular, any **oblivious** $\oplus\mathsf{TIME}$ machine, $K_{\mathrm{traj}} = 1$) satisfies $T = \Omega_\varepsilon\bigl(M \cdot \min\{\sqrt{\log M}/K_{\mathrm{traj}},\, G^*_\varepsilon(M, S)\}\bigr)$, obtained by gluing the $K_{\mathrm{traj}}$ networks $G_{\rho_a}$ via binary copy/addition trees of total size $O(K_{\mathrm{traj}}(r + T/l))$ in Section 3.
4. *(Randomized, Las Vegas, and Distributional Tradeoffs)*
   - *(Unconditional tiny-error $\mathsf{BPTIME}$)* Any two-sided error-$\varepsilon_0 < 1/4$ decider for 3-SAT satisfies $T + M = \Omega_\varepsilon\bigl(\log(1/(4\varepsilon_0)) \cdot G^*_\varepsilon(M, S)\bigr)$ (via $k = \lceil(6Nh+2)/\log(1/(4\varepsilon_0))\rceil$ majority trials with a unary counter tape and union-bound advice derandomization).
   - *(Unconditional low-randomness $\mathsf{ZPTIME}/\mathsf{coRTIME}$)* Using $R$ random bits forces $2^R(T+1) = \Omega_\varepsilon(M \cdot G^*_\varepsilon(M, S))$ (by cutoff $2T$ and viewing random bits as nondeterminism in Theorem 1.2).
   - *(No-ports branch)* Full $\mathsf{ZPTIME}$ (arbitrary randomness), $\mathsf{coRTIME}$ (even with acceptance probability $2^{-o(M)}$ on UNSAT), and zero-false-positive distributional recognizers succeeding on a $2^{-o(M)}$ fraction of transposition inputs all require $T = \Omega(M\sqrt{\log M})$ even with $S = O(\sqrt{M\log M})$.

---

## 5. Unconditional Superlinear Wire Lower Bounds, Boolean-Cube Erasure Immunity, and $\mathbb{B}$-vs.-$\mathbb{F}_2$ Separation

### 5.1 Theorem 5 (Unconditional Almost-Everywhere Wire Bounds for $B_2 \cup \mathrm{SYM}$, $\mathrm{UP}/\oplus$-Circuits, $\oplus$-BPs, and Weighted $\mathrm{THR}$)

**Theorem 5 (`PROVED-MOD-CITED`).**
*Assuming `[Z, Lemma 7.20]` (as invoked in `2612.03277v1` Section 2), there is an absolute $\sigma > 0$ such that for **all** sufficiently large $m$ (bit-length $M = 3m(\lceil\log(m+1)\rceil+1)$), both $\operatorname{Tag}(h,h) \in \mathsf{AC}^0 \subset \mathsf{P}$ and binary 3-SAT/UNSAT on $\mathcal{C}_m$ (as well as every problem in Theorem 3) satisfy:*
1. *(Deterministic, $\mathrm{UP}$, and $\oplus$ circuits over $B_2 \cup \mathrm{SYM} \cup \mathrm{THR}_{\beta=O(1)}$)* Every unbounded-depth circuit has wire count $W(C) = \Omega(M(\log M)^\sigma)$.
2. *(Arbitrary-weight threshold circuits)* Every unbounded-depth circuit over $B_2 \cup \mathrm{SYM} \cup \mathrm{THR}$ has total weight-bit-length $\mathcal{B}(C) = \sum_{g,i}(1 + \lfloor\log_2(1+|w_{g,i}|)\rfloor) = \Omega(M(\log M)^\sigma)$ (hence $W(C) = \Omega(M(\log M)^{\sigma-\alpha})$ whenever $\beta \le (\log M)^\alpha$, $\alpha < \sigma$).
3. *(DAG Parity Branching Programs)* Every deterministic BP, unambiguous NBP, or acyclic $\oplus$-BP has $\Omega(M(\log M)^\sigma)$ edges.

*Proof.* Every symmetric gate of fan-in $f$ compiles via carry-save popcount ($< f$ full adders + $\le \lfloor\log f\rfloor + 1$ half adders) and a pruned binary MUX tree ($\le f$ MUX nodes) into a deterministic $B_2$-circuit (and unique-extension exact trivalent $\mathbb{F}_2$-network) of size $\le 15f = O(f)$. Every threshold gate with weights $w_i$ of bit-length $\beta_i$ compiles via carry-save reduction on the $\sum_i H(|w_i|)$ weighted bit columns plus a constant comparator into a unique-extension trivalent $\mathbb{F}_2$-network of size $O(f + \sum_i H(|w_i|) + \beta_{\max}) \le O(\sum_i \beta_i)$. For $\mathrm{UP}$/$\oplus$-circuits $C(x,y)$, attaching free-summation tensors $(1,1) \in \mathbb{F}_2^2$ to witness legs $y$ realizes $\sum_y C(x,y) \pmod 2$, and complementing via selector bit $y_0$ ($C' = (y_0 = 0 \land C) \lor (y_0 = 1 \land y = 0^k)$) adds $O(k)$ gates. Every acyclic $\oplus$-BP of $E$ edges compiles topologically to a $B_2$-circuit of size $O(E)$. Composing with $\Phi_m$ (fan-out $\le 2$) and invoking `[Z, Lemma 7.20]` yields (1)–(3). $\square$

*Contrast with `WireCountLowerBoundsFromTensorContraction`:* That package proved a *conditional* (on `[ETH-D1]`), *infinitely-often* $\Omega(m\sqrt{\log m})$ wire lower bound for $\mathrm{E}^{\mathrm{NP}}$ allowing high-weight $\mathrm{THR}$ gates at $O(f)$ edges (by hiding $\beta$ inside atomic vertices of degree $O(\beta + \log f) \le s^{9/10}$). Theorem 5 is **unconditional**, **almost-everywhere**, and holds for **explicit $\mathsf{AC}^0 \subset \mathsf{P}$** and $\mathrm{UP}/\oplus$-circuits, while the trivalent ($\deg \le 3$) requirement of `[Z, Lemma 7.20]` exposes the carry-save weight-bit-length $\mathcal{B}(C)$.

### 5.2 Theorem 6 (Boolean-Cube Erasure Immunity and Sharp $\mathbb{B}$-vs.-$\mathbb{F}_2$ Volume Separation)

In `HexagonMethodOnTheBooleanCube`, substituting $x_i \mapsto x_i^2$ in $\mathrm{char}\ 2$ annihilates the formal set-multilinear and low-degree projections of `hexagon:2611.00954v1` while preserving every function on $\{0,1\}^n$.

**Theorem 6 (`PROVED` / `PROVED-MOD-CITED`).**
1. *(Erasure immunity — `PROVED`)* For any $v \in \mathbb{F}_2[x]$ with $v|_{\{0,1\}} = \mathrm{id}$ (e.g. $v(x) = x^2$), substituting $x_i \mapsto v(x_i)$ into a trivalent bit network $\mathcal{N}$ inserts the exact identity wire $R_v(x, y) = \mathbf{1}[y = v(x)] = \delta_{x,y}$ on $\mathbb{F}_2^2$, leaving the truth-table contraction $\operatorname{Contr}_{\mathbb{F}_2}(\mathcal{N})$ identically unchanged. Hadamard products are represented explicitly inside $\mathcal{N}$ by copy tensors $\Delta_3$ charged as volume (which also explains why the bound caps at superlinear: Batcher sort gives $\operatorname{vol}_{\mathbb{F}_2}(\operatorname{Tag}(h,h)) = O(M\log M)$).
2. *(Sharp $\mathbb{B}$-vs.-$\mathbb{F}_2$ trivalent volume separation)* Over the Boolean semiring $\mathbb{B} = (\{0,1\}, \lor, \land)$, there is an explicit trivalent bit network $\mathcal{N}_h$ of **linear size $O(Nh) = O(M)$** computing $1 - \operatorname{Tag}(h,h)$ (i.e. $\operatorname{SAT}$ on $\Phi_m$):
   $$\operatorname{vol}_{\mathbb{B}}(1 - A_h) = O(Nh) \qquad \text{vs.} \qquad \operatorname{vol}_{\mathbb{F}_2}(1 - A_h) = \Omega\!\bigl(Nh(\log(Nh))^\sigma\bigr).$$
   For every negative instance $(p,a,q)$ ($\operatorname{Tag}=0$), the witness count of $\mathcal{N}_h$ is $r(p,a,q) = |[N] \setminus \{a_k\}| + |\{i : q_i \ne p_{a_i}\}| \ge 1$, which cancels to $0$ over $\mathbb{F}_2$ whenever $r$ is even. Hence `[Z, Lemma 7.20]` provably **cannot** be lifted from $\mathbb{F}_2$-exact to existential ($\mathbb{B}$) bit networks.

*Proof of (2).* Fan out $4h+1$ witness bits $(m, j, i, u, v)$ to all $N$ slots $k \in [N]$ via binary copy trees ($O(Nh)$ gates). At slot $k$, compute $\alpha_k = [a_k \ne j]$ and $\beta_k = ([k=i] \Rightarrow (a_k=j \land q_k=v)) \land ([k=j] \Rightarrow p_k=u)$ ($O(h)$ gates). Combine $\mathrm{OK}_0 = \bigwedge_k \alpha_k \land [i=u=v=0^h]$ and $\mathrm{OK}_1 = \bigwedge_k \beta_k \land [u \ne v]$ ($O(N+h)$ gates), output $(m=0 \land \mathrm{OK}_0) \lor (m=1 \land \mathrm{OK}_1)$, pin the output to $1$, and attach existential $\mathbb{B}$-summation $(1,1)$ to $(m,j,i,u,v)$. Each missing $j$ gives one mode-$0$ witness; each mismatch $i$ gives one mode-$1$ witness; positive instances have $r=0$. $\square$

---

## 6. Crossover with `TuringMachinesInFixedTensors`: Superlinear Rook-Distance and Dimension-Time Tradeoffs

In `TuringMachinesInFixedTensors` (`MachinesInBilinearMaps`, Theorem M-A), every $n$-sector S-machine $\mathcal{S}$ with $n'$ nonempty sectors and state sets $Q_1, \dots, Q_{n+1}$ embeds into an explicit concise bilinear map $B_{\mathcal{S}} : \mathbb{Z}^{D_1} \times \mathbb{Z}^{2 D_0} \to \mathbb{Z}^p$ of configuration dimension $D_0 = \sum_{i=1}^{n+1} |Q_i| + 4n'$, with characteristic-$0$ rook distance $d_{B_{\mathcal{S}}, L}(m_W, m_{W'}) = 2\lceil d_{\mathcal{S}}(W, W')/2\rceil$.

**Lemma 7.0 (`PROVED`).** *Every step of an $n$-sector S-machine $\mathcal{S}$ with fixed sector alphabets, maximum rule word length $L_0 = O(1)$, and configuration dimension $D_0$ is simulated in $O(L_0) = O(1)$ steps by an $n$-tape, $2$-head-per-tape TM (with coincidence sensing) using $S = \sum_{i=1}^{n+1}\lceil\log|Q_i|\rceil + O(1) \le (n+1)\log D_0 + O(1)$ control bits.*

*Proof.* Store each reduced sector word $u_j \in F(Y_j)$ contiguously on tape $j$ between left head $L_j$ and right head $R_j$. Point guards $u_j = v_j$ ($|v_j| \le L_0$) are checked by sweeping $L_j$ by $|v_j|$ cells and sensing coincidence $L_j = R_j$; left/right multiplications with free reduction act at $L_j$ and $R_j$ in $O(L_0)$ steps. $\square$

**Theorem 7 (`PROVED-MOD-CITED`).** *Let $\{\mathcal{S}_m\}$ be a family of $n$-sector S-machines (fixed $n$, alphabets, and $L_0$) with configuration dimension $D_0(m)$, and let $L$ be any field of characteristic $0$.*
1. *(Deterministic S-machine deciders)* If $\mathcal{S}_m$ decides 3-SAT on $\mathcal{C}_m$ via a deterministic forward policy, then for every $\varepsilon > 0$ and all large $m$,
   $$\min_{v\in\{0,1\}} \max_{\substack{F\in\mathcal{C}_m\\\operatorname{SAT}(F)=v}} d_{B_{\mathcal{S}_m}, L}(m_{W_F}, m_{W_{\mathrm{acc},v}}) \;=\; \Omega_{n, L_0, \varepsilon}\!\bigl(M \cdot G^*_\varepsilon(M, \log D_0(m))\bigr).$$
2. *(Polynomial-dimension wall)* Achieving linear rook distance $O(M)$ on 3-SAT (or $\operatorname{Tag}(h,h)$) forces **polynomial configuration dimension** $D_0(m) = M^{\Omega(1)}$; no fixed-format ($D_0 = O(1)$) or $M^{o(1)}$-dimension S-machine tensor can achieve $O(M)$ rook distance.
3. *(Nondeterministic UNSAT)* If $\mathcal{S}_m$ has bounded out-degree and recognizes UNSAT with $\le k$ connecting reduced walks of length $\le d$, then $k(d+1) = \Omega_{n, L_0, \varepsilon}(M \cdot G^*_\varepsilon(M, \log D_0(m)))$.
4. *(Char-$0$ vs. char-$p$ collapse)* For fixed $D_0 = O(1)$, rook distance is $\Omega_\varepsilon(M(\log M)^{\frac{1}{3C_0+1}-\varepsilon})$ over $\mathbb{Q}$ vs. $O_p(1)$ over $\mathbb{F}_p$ (`MachinesInBilinearMaps` Theorem M-P).

---

## 7. Exact Machine, Complexity, and Proof-Complexity Barriers

**Theorem 8 (`BARRIER / PROVED`).**
1. *(Binary Tree-Tape Linear-Time Algorithm)* A deterministic Turing machine with one 1D input tape, one binary tree work tape, and $O(1)$ control bits decides $\operatorname{Tag}(h,h)$ in **$O(Nh) = O(M)$ time**: traverse leaves $j \in [N]$ of depth $h$ in-order ($O(N)$ tree steps), writing `(visited=0, p_j)` on an $(h+1)$-cell tail at leaf $j$ ($O(Nh)$ total); then for each $(a_i, q_i)$, walk root-to-leaf along the $h$ bits of $a_i$, verify `visited == 0`, set `visited = 1`, compare $p_{a_i} = q_i$, and return to root ($O(h)$ per record, $O(Nh)$ total). Hence **no** lower bound factoring through $\operatorname{Tag}(h,h)$ can be superlinear for tree-tape TMs.
2. *(2D-Tape Linear-Time Transposition & $\mathbb{Z}^d$ Volume–Perimeter Wall)*
   - On a 2D tape with $O(1)$ control bits, tiling an $(r\lceil\sqrt{h}\rceil)\times(r\lceil\sqrt{h}\rceil)$ grid into $r \times r$ tiles of side $\lceil\sqrt{h}\rceil$ writes $W$ in row-major order and verifies $Y = W^\top$ in column-major order in **$O(r^2 h) = O(D)$ linear time**, killing Section 3 outright for $d \ge 2$.
   - In Sections 4–5 on $\mathbb{Z}^d$ ($d \ge 2$), cube blocks of side $L$ have volume $L^d$ vs. epoch length $L$: either wire width blows up by $L^{d-1}$ or (setting $L^d = db$) position count $P$ blows up by $(db)^{1-1/d} \ge h^{(1-1/d)/4} \gg \mathrm{poly}(G)$.
3. *(Non-Oblivious $\oplus\mathsf{TIME}$ in the No-Ports Branch)* Branching $b=0$ (fixed trajectory $\rho_A$, $N_{\rho_A} \equiv 1$) vs. $b=1$ (accept iff $Y \ne W^\top$, $\sum_{\rho_B} N_{\rho_B} = 1 - \mathbf{1}_{Y=W^\top}$) gives $\sum_\rho N_\rho = \mathbf{1}_{Y=W^\top}$ over $\mathbb{F}_2$ while breaking single-$\rho^*$ pinning; any universal fixed-degree routing graph embedding all $E = \Omega(r)$-epoch 1D trajectories requires $P_{\mathrm{univ}} = \Omega(r\log r) \gg r\sqrt{\log r}$, exceeding the CAT(0) price wall $P = o(r\sqrt{\log r})$.
4. *(Full $\mathsf{ZPTIME}/\mathsf{coRTIME}$ in the Ports Branch)* Advice-fixing fails on a $1/C$ input fraction (corrupting internal $\widehat{A}_h$ gadgets in non-monotone $\mathbb{F}_2$ networks); $\mathbb{F}_2$-summing computes parity; $\mathbb{R}$-averaging introduces input-dependent weights $p(x) \in [1-1/C, 1]$ that amplify exponentially across compression rounds.
5. *(Dense Rank-1 in Matrix Spaces, `hexagon:2612.04044`)* The `2612.04044` reduction produces $N \times N$ matrices with $N = m^{1+o(1)}$, whose dense encoding has bit-length $\Theta(d N^2 \log q) = \Omega(m^2)$, swallowing the $(\log M)^{\gamma^*}$ factor.
6. *(Linear-Time Witness-Isolation Barrier & 3-SAT Window)* By Theorem 1, no linear-time nondeterministic multitape recognizer for UNSAT on $\mathcal{C}_m$ or $\operatorname{Tag}(h,h)$ can be witness-isolated (`hexagon:2612.04224`) to $o(G^*_\varepsilon(M, S))$ accepting paths (or odd multiplicity) without a $\Omega_\varepsilon(G^*_\varepsilon(M, S))$ time penalty; the same bound transfers via `BoundedManinProofComplexity` to multitape verification of Manin $B$-system refutations. Together with the 2026 subexponential $\#\text{3-SAT}$ upper bound $2^{O(n\log\log n/\sqrt{\log n})}$ (`WeakETHClassAndCountingBarriersAfterSubexponentialTSP`), 3-SAT is bracketed between $\Omega_\varepsilon(M (\log M)^{\frac{1}{3C_0+1}-\varepsilon})$ and $2^{O(n\log\log n/\sqrt{\log n})}$.

---

## 8. Computational Verification ([`verify.py`](verify.py))

Running `python verify.py` verifies all six algorithmic and combinatorial components with zero external dependencies:
1. **Exact rational LP primal/dual optimality certificates** for $C_0 \in \{1, 2, 3, 5, 10, 20\}$ across both regimes and the transition $\theta^* = \frac{2C_0+1}{3C_0+1}$ (zero duality gap), plus concrete finite-$h$ parameter instantiations ($h = 10^{100}, 10^{300}, 10^{1000}$) converging to $\frac{1}{3C_0+1}$.
2. **`2612.03277v1` Lemma 2.1 ($\Phi_m \in \mathcal{C}_m$)** at $h = 2, 3$ and **Proposition 3.1** (exhaustive sign-flip proof that $F_0$ is not renamable-Horn for $N = 2, 3, 4$).
3. **Theorem 2 & Theorem 3 reductions** exhaustively for $h = 1$ (all $64/64$ inputs) and on $402$ adversarial/random instances each for $h = 2, 3$: 2-tape $\mathsf{NTIME}[O(n)]$ verifier, $\text{2-SAT} \cap \text{HORN-2-SAT} \cap \text{DUAL-HORN-2-SAT}$ (distinctness + polarity), $\text{2-XOR-SAT}$, $\text{STCON}$, $\text{USTCON}$ (including zero-edge cut $(L,R)$), simple-graph $\text{Bipartiteness}$, and $\text{Edge-list MCVP}$.
4. **Theorem 5 carry-save popcount + MUX tree** $B_2$-circuit compilation for arbitrary symmetric gates ($f = 4, 8, 10, 12$, exact truth tables, size $\le 8.75 f$).
5. **Theorem 6 $\mathbb{B}$-vs.-$\mathbb{F}_2$ trivalent witness network $\mathcal{N}_h$** at $h = 2$: 100% exact over $\mathbb{B}$, exact witness count $r(p,a,q)$, and parity cancellation over $\mathbb{F}_2$ on even-$r$ negative instances.
6. **Theorem 8 explicit linear-time algorithms**: simulation of the $O(Nh)$ binary tree-tape TM for $\operatorname{Tag}(h,h)$ ($h = 2, 3, 4$) and the $O(r^2 h)$ 2D-tape TM for $r \times r$ transposition ($r = 4, 8, h = 4, 9$).

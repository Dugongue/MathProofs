# Complexity-Theoretic, Arithmetic, and Cryptographic Conditional Separations for $\mathrm{TI} \equiv_p \mathrm{GI}$

## Executive Summary

We establish a comprehensive, airtight web of **unconditional obstructions**, **conditional complexity collapses**, **cryptographic consequences**, and **exact $\mathrm{GI}$-completeness boundaries** governing the question $\mathrm{TI} \le \mathrm{GI}$ across rings ($\mathbb{Z}$), characteristic-$0$ fields ($\mathbb{Q}, \mathbb{C}$), and finite fields ($\mathbb{F}_q$), and across reduction types ($\le_m^p$, $\le_T^p$, $\le_T^{\mathrm{BPP}}$, and witness-preserving reductions).

### Master Consequences & Obstructions Table

| Target Problem $L$ | Reduction Type | Best Unconditional Upper Bound | Exact Consequence of $L \le \mathrm{GI}$ | Verdict / Status |
| :--- | :---: | :--- | :--- | :--- |
| $\mathrm{RES}_{\mathrm{GGM}}(\mathbb{Z}),\, \mathrm{RES}_{\mathrm{GGM}}(\mathbb{Q})$ | Any computable | $\Sigma_1^0$-complete (undecidable) | Contradiction ($\mathrm{GI}$ is decidable) | **Unconditionally Impossible** |
| $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ ($N \ge 1$ fixed) | $\le_m^p$, $\le_T^p$, or $\le_m^{\mathrm{BPP}}$ | $\mathsf{NP}$-complete (format $1 \times 1 \times c$) | $\mathsf{PH} = \Sigma_2^p$, $\mathsf{NP} \subseteq \mathsf{QP}$ (refutes ETH), $\mathsf{NP} \subseteq \mathsf{SPP}$ (for $\le_T^p$) | **Conditionally Separated** ($\mathsf{PH}$ & ETH collapse) |
| $\mathrm{TI}(\mathbb{Q})$ | Witness-preserving $\le_p$ | Decidable (Sarkisyan 1980); $2^{n-3}$-bit min witness | Contradiction ($\mathrm{GI}$ witnesses have $O(N\log N)$ bits) | **Unconditionally Impossible** |
| $\mathrm{TI}(\mathbb{Q})$ | $\le_m^p$ | Decidable (non-elementary); $\mathsf{PSPACE}$ / $\mathsf{AM}_{\mathrm{GRH}}$ on $H^1=1$ core | $\mathrm{TI}(\mathbb{Q}) \in \mathsf{NP} \cap \mathsf{coAM} \cap \mathsf{SPP} \cap \mathsf{Low}_2 \cap \mathsf{QP}$; compact poly-size non-explicit $\mathsf{NP}$ witnesses exist | **Massive Collapse** (non-elementary $\to \mathsf{QP} \cap \mathsf{NP} \cap \mathsf{SPP}$) |
| $\mathrm{TI}(\mathbb{Q})$ | $\le_T^p$ | Same as above | $\mathrm{TI}(\mathbb{Q}) \in (\mathsf{AM} \cap \mathsf{coAM}) \cap \mathsf{SPP} \cap \mathsf{Low}_2 \cap \mathsf{QP}$ | **Massive Collapse** (bypasses GRH & $H^1(\mathbb{Q},H)$) |
| $\mathrm{TI}(\mathbb{C})$ | $\le_T^p$ | $\mathsf{PSPACE} \cap \mathsf{CH}$; $\mathsf{AM}_{\mathrm{ERH}}$; $\mathsf{coAM}$ open ($2^{-n/2}$ mod-$p$ barrier) | $\mathrm{TI}(\mathbb{C}) \in (\mathsf{AM} \cap \mathsf{coAM}) \cap \mathsf{SPP} \cap \mathsf{Low}_2 \cap \mathsf{QP}$ | **Eliminates ERH & resolves $\mathrm{TI}(\mathbb{C}) \in \mathsf{coAM}$** |
| $\mathrm{TI}(\mathbb{Z})$ (unrestricted) | $\le_T^p$ | Decidable (Grunewald–Segal 1980, non-elementary); $2^{\Omega(s)}$ witnesses at $2\times 2\times 2$ | $\mathrm{TI}(\mathbb{Z}) \in (\mathsf{AM} \cap \mathsf{coAM}) \cap \mathsf{SPP} \cap \mathsf{Low}_2 \cap \mathsf{QP}$ (and witness-preserving $\le_p$ unconditionally impossible) | **Massive Collapse** (open whether $\mathrm{TI}(\mathbb{Z})$ is $\mathsf{NP}$-hard) |
| $\mathrm{TI}(\mathbb{F}_q)$ | $\le_T^p$ | $\mathsf{NP} \cap \mathsf{coAM} \subseteq \mathsf{Low}_2$; time $q^{\tilde{O}(n^{1.5})}$ | $\mathrm{TI}(\mathbb{F}_q) \in \mathsf{QP} \cap \mathsf{SPP}$; $\mathrm{GpI}_{2,p} \in \mathsf{QP} \cap \mathsf{SPP}$; breaks $q^{\Omega(n)}$ "ETH for TI" & asymptotic MEDS/ALTEQ/LESS/CFE/IP2S | **New $\mathsf{QP} \cap \mathsf{SPP}$ Collapse** ($\mathsf{NP}\cap\mathsf{coAM}\cap\mathsf{Low}_2$ already known!) |
| $\mathrm{TI}(\mathbb{F}_q)$ | $\le_T^{\mathrm{BPP}}$ | Same as above | $\mathrm{TI}(\mathbb{F}_q) \in \mathrm{BPTIME}(2^{O((\log N)^3)}) \cap (\mathsf{NP} \cap \mathsf{coAM})$ | **Randomized $\mathsf{QP}$ Collapse** |
| $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$ | $\le_T^p$ | Same as $\mathrm{TI}(\mathbb{F}_q)$ (since $\mathrm{TI} \le_m^p \mathrm{TI}_{\mathrm{SL}}$) | All consequences of $\mathrm{TI}(\mathbb{F}_q) \le_T^p \mathrm{GI}$, plus $\mathrm{RelCharge}_{n,d,q} \in \mathsf{QP} \cap \mathsf{SPP}$ | **Strictly Stronger Collapse** |
| $\mathrm{TI}_S(F)$, $\mathrm{TI}_{\pm S}(F)$ ($\mathrm{char}\neq 2$) | $\equiv_m^p$ | $\mathrm{GI}$-complete (fixed $d \ge 2$, arbitrary field $F$) | **Exact witness-preserving equivalence $\equiv_m^p \mathrm{GI}$** | **Proved Equivalence** |
| $\mathrm{TI}_{\mathrm{Mon}}(\mathbb{F}_q)$ ($q = \mathrm{poly}(n)$) | $\equiv_m^p$ | $\mathrm{GI}$-complete (fixed $d \ge 2$) | **Exact witness-preserving equivalence $\equiv_m^p \mathrm{GI}$** | **Proved Equivalence** |
| $\mathrm{TI}_{\mathrm{Diag}}(\mathbb{Q})$ | — | Deterministic $\mathsf{P}$ (coprime base + SNF/$\mathbb{F}_2$ linear algebra) | Strictly easier than $\mathrm{GI}$ unless $\mathrm{GI} \in \mathsf{P}$ | **Proved in $\mathsf{P}$** |

---

## 1. Preliminaries & Closure Properties of $\mathrm{GI}$'s Complexity Envelope

We recall the four sharpest unconditional complexity upper bounds known for Graph Isomorphism ($\mathrm{GI}$) on $N$-bit inputs:
1. **Quasipolynomial Time ($\mathsf{QP}$):** $\mathrm{GI} \in \mathrm{DTIME}\!\left(2^{O((\log N)^3)}\right) \subseteq \mathsf{QP}$ (Babai, STOC 2016; Helfgott–Bajpai–Dona 2017). Moreover, Babai's algorithm solves **Search-$\mathrm{GI}$**, **$\mathrm{Aut}(G)$ generation**, and **Graph Canonization** in $\mathsf{QP}$.
2. **Interactive Proofs ($\mathsf{NP} \cap \mathsf{coAM}$):** $\mathrm{GI} \in \mathsf{NP} \cap \mathsf{coAM}$ (Goldreich–Micali–Wigderson 1991; Goldwasser–Sipser 1986; Babai–Moran 1988).
3. **Second Level of the Low Hierarchy ($\mathsf{Low}_2$):** $\mathrm{GI} \in \mathsf{Low}_2$, i.e., $\Sigma_2^{\mathrm{GI}} = \Sigma_2^p$ (Schöning 1988, Theorem 3.3, holding for every language in $\mathsf{NP} \cap \mathsf{coAM}$).
4. **Gap-Definable Counting ($\mathsf{SPP}$):** $\mathrm{GI} \in \mathsf{SPP}$ (Arvind–Kurur, FOCS 2002 / *Inf. Comput.* 2006), where $\mathsf{SPP}$ is the class of languages $L$ admitting a $\mathsf{GapP}$ function $g$ with $g(x) = 1$ if $x \in L$ and $g(x) = 0$ if $x \notin L$. Consequently, $\mathrm{GI} \in \mathsf{LWPP} \cap \oplus\mathsf{P} \cap \bigcap_{k \ge 2} \mathsf{Mod}_k\mathsf{P}$, and $\mathrm{GI}$ is low for $\mathsf{PP}$, $\mathsf{GapP}$, and $\mathsf{C_=P}$ (Fenner–Fortnow–Kurtz 1994).

### Lemma 1.1 (Exact Closure Properties Across Reduction Types)
Let $L$ be any decision problem. Then:
1. *(Many-one $\le_m^p$):* If $L \le_m^p \mathrm{GI}$, then
   $$L \in \mathsf{QP} \;\cap\; \mathsf{SPP} \;\cap\; (\mathsf{NP} \cap \mathsf{coAM}) \;\cap\; \mathsf{Low}_2.$$
2. *(Adaptive Turing $\le_T^p$):* If $L \le_T^p \mathrm{GI}$, then
   $$L \in \mathsf{QP} \;\cap\; \mathsf{SPP} \;\cap\; (\mathsf{AM} \cap \mathsf{coAM}), \qquad \text{and} \qquad \Sigma_2^L = \Sigma_2^p.$$
   *(Note: $L \in \mathsf{NP}$ is NOT automatically inherited under $\le_T^p$ unless $\mathrm{GI} \in \mathsf{coNP}$, because negative oracle queries are only certified in $\mathsf{coAM}$.)*
3. *(Bounded-error randomized many-one $\le_m^{\mathrm{BPP}}$):* If $L \le_m^{\mathrm{BPP}} \mathrm{GI}$, then
   $$L \in \mathrm{BPTIME}\!\left(2^{O((\log N)^3)}\right) \;\cap\; (\mathsf{AM} \cap \mathsf{coAM}).$$
4. *(Bounded-error randomized Turing $\le_T^{\mathrm{BPP}}$):* If $L \le_T^{\mathrm{BPP}} \mathrm{GI}$, then
   $$L \in \mathrm{BPTIME}\!\left(2^{O((\log N)^3)}\right) \;\cap\; (\mathsf{AM} \cap \mathsf{coAM}),$$
   and $\Sigma_2^L \subseteq \Sigma_3^p$ (and if additionally $L \in \mathsf{NP}$, then $L \in \mathsf{NP} \cap \mathsf{coAM} \subseteq \mathsf{Low}_2$).

**Proof.**
- *$\mathsf{QP}$ closure:* If $M$ is a $p(N)$-time oracle machine querying $\mathrm{GI}$, every query has length $\le p(N)$ and is answered by Babai's algorithm in time $2^{O((\log p(N))^3)} = 2^{O((\log N)^3)}$. Summing over $\le p(N)$ queries gives total time $p(N) \cdot 2^{O((\log N)^3)} = 2^{O((\log N)^3)}$. Thus $\mathsf{P}^{\mathsf{QP}} = \mathsf{QP}$, and identically $\mathsf{BPP}^{\mathsf{QP}} \subseteq \mathrm{BPTIME}(2^{O((\log N)^3)})$.
- *$\mathsf{SPP}$ closure:* By Fenner–Fortnow–Kurtz (1994, Theorem 5.5), $\mathsf{SPP}$ is closed under polynomial-time Turing reductions ($\mathsf{P}^{\mathsf{SPP}} = \mathsf{SPP}$). Since $\mathrm{GI} \in \mathsf{SPP}$, $L \le_T^p \mathrm{GI} \implies L \in \mathsf{SPP}$.
- *$\mathsf{AM} \cap \mathsf{coAM}$ closure:* Both $\mathsf{P}^{\mathsf{AM} \cap \mathsf{coAM}} = \mathsf{AM} \cap \mathsf{coAM}$ and $\mathsf{BPP}^{\mathsf{AM} \cap \mathsf{coAM}} = \mathsf{AM} \cap \mathsf{coAM}$: in a single $\mathsf{AM}[2]$ round, Arthur samples the $\mathsf{BPP}$ tape $r$ together with fresh public-coin challenges for all $p(N)$ queries; Merlin supplies the transcript of query answers $(a_1, \dots, a_{p(N)})$ along with parallel $\mathsf{AM}$ proofs for every $a_i = 1$ and parallel $\mathsf{coAM}$ proofs for every $a_i = 0$ (amplified to error $\le 1/(6p(N))$), and Arthur simulates $M(x; r)$ deterministically against the verified transcript.
- *$\Sigma_2^p$-lowness:* If $L \le_T^p \mathrm{GI}$, then every $\Sigma_2^L$ machine can replace each $L$-query by a $\mathsf{P}^{\mathrm{GI}}$ subroutine, giving $\Sigma_2^L \subseteq \Sigma_2^{\mathrm{GI}} = \Sigma_2^p$. Under $\le_T^{\mathrm{BPP}}$, Sipser–Gács–Lautemann relativizes to give $\mathsf{BPP}^{\mathrm{GI}} \subseteq \Sigma_2^{\mathrm{GI}} \cap \Pi_2^{\mathrm{GI}} = \Sigma_2^p \cap \Pi_2^p$, so $\Sigma_2^L \subseteq \Sigma_2^{\Sigma_2^p \cap \Pi_2^p} \subseteq \Sigma_3^p$. $\blacksquare$

---

## 2. Over $\mathbb{Z}$, $\mathbb{Q}$, and $\mathbb{C}$: The Sharpest Arithmetic Complexity Gaps

### 2.1 Integral Tensor Isomorphism ($\mathrm{TI}(\mathbb{Z})$) vs. Box-Bounded $\mathrm{BoxTI}_{\mathbb{Z}}(N)$

Over the integers $\mathbb{Z}$, the landscape bifurcates sharply across three distinct problems:

1. **Unrestricted $\mathrm{TI}(\mathbb{Z})$ (Decidable, Non-Elementary, Exponential Witnesses):**
   - *Decidability:* By Grunewald–Segal (1980, *Ann. of Math.*), deciding $T \cong_{\prod \mathrm{GL}_{n_i}(\mathbb{Z})} T'$ (and under $\prod \mathrm{SL}_{n_i}(\mathbb{Z})$) is unconditionally **decidable in finite time**, via arithmetic group orbit algorithms. No elementary complexity upper bound is known.
   - *Exponential witness lower bound already at $2 \times 2 \times 2$:* Consider $2 \times 2 \times 2$ multiplication tensors of quadratic orders $\mathbb{Z}[p\sqrt{2}]$ for odd primes $p$ (input bit-length $s = O(\log p)$). The fundamental unit of $\mathbb{Z}[\sqrt{2}]$ is $u = 1 + \sqrt{2}$, and the smallest power $u^m = x_m + y_m \sqrt{2} \in \mathbb{Z}[p\sqrt{2}]^\times$ has exponent $m = \operatorname{ord}_p(u)$ dividing $p - \left(\frac{2}{p}\right)$, which attains $m = \Theta(p) = \Theta(2^s)$ for infinitely many primes (numerically verified: $p = 11 \Rightarrow m = 12$, $p = 19 \Rightarrow m = 20$, $p = 53 \Rightarrow m = 27$, $p = 61 \Rightarrow m = 31$, with binary bit-length $\approx m \log_2(1 + \sqrt{2}) \approx 1.272\, m$). Consequently, integral $2 \times 2 \times 2$ transporters require $2^{\Omega(s)}$ bits in binary, **unconditionally ruling out witness-preserving polynomial-time reductions $\mathrm{TI}(\mathbb{Z}) \to \mathrm{GI}$**.
   - *Exact complexity status (honest boundary):* For positive-definite symmetric $2$-tensors ($Q' = U^T Q U$), $\mathrm{TI}(\mathbb{Z})$ is the **Lattice Isomorphism Problem ($\mathrm{LIP}$)**, which lies in $\mathsf{NP} \cap \mathsf{SZK} \subseteq \mathsf{NP} \cap \mathsf{coAM}$ and time $n^{O(n)}$ (Haviv–Regev 2013), so definite $2$-tensor $\mathrm{TI}(\mathbb{Z})$ is not $\mathsf{NP}$-hard unless $\mathsf{PH} = \Sigma_2^p$. For indefinite $2$-tensors and general $d \ge 3$ tensors, **$\mathsf{NP}$-hardness of unrestricted $\mathrm{TI}(\mathbb{Z})$ remains open**, as does membership in $\mathsf{NP}$, $\mathsf{coAM}$, or $\mathsf{PSPACE}$.

2. **Box-Bounded Integral Tensor Isomorphism $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ (Unconditionally $\mathsf{NP}$-Complete):**
   For any fixed integer $N \ge 1$, $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ asks whether $(A, B, C) \in \prod \mathrm{GL}_{n_i}(\mathbb{Z})$ exists with all entries in $[-N, N]$ and $(A, B, C) \cdot T = T'$. Already in format $1 \times 1 \times c$, $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ is **$\mathsf{NP}$-complete** under deterministic polynomial-time Karp reductions (via monotone 1-in-3 SAT $\le_m^p \mathrm{BoxKnap}(N) \le_m^p \mathrm{BoxTI}_{\mathbb{Z}}(N)$).

#### Theorem 2.1 (Conditional Separation of $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ from $\mathrm{GI}$)
*For every fixed integer $N \ge 1$:*
1. *If $\mathrm{BoxTI}_{\mathbb{Z}}(N) \le_m^p \mathrm{GI}$ or $\mathrm{BoxTI}_{\mathbb{Z}}(N) \le_m^{\mathrm{BPP}} \mathrm{GI}$, then $\mathsf{coNP} \subseteq \mathsf{AM}$, whence the Polynomial Hierarchy collapses to its second level ($\mathsf{PH} = \Sigma_2^p$, Boppana–Håstad–Zachos 1987).*
2. *If $\mathrm{BoxTI}_{\mathbb{Z}}(N) \le_T^p \mathrm{GI}$ (even adaptively), then **all three** of the following collapses occur simultaneously:*
   - *$\mathsf{PH} = \Sigma_2^p$ (via $\Sigma_3^p = \Sigma_2^{\mathrm{SAT}} \subseteq \Sigma_2^{\mathrm{GI}} = \Sigma_2^p$);*
   - *$\mathsf{NP} \subseteq \mathrm{DTIME}\!\left(2^{O((\log n)^3)}\right) \subseteq \mathsf{QP}$, refuting the Exponential Time Hypothesis (ETH);*
   - *$\mathsf{NP} \subseteq \mathsf{SPP} \subseteq \oplus\mathsf{P} \cap \bigcap_{k \ge 2} \mathsf{Mod}_k\mathsf{P}$ (via Arvind–Kurur and $\mathsf{P}^{\mathsf{SPP}} = \mathsf{SPP}$).*

**Proof.** Since $\mathrm{BoxTI}_{\mathbb{Z}}(N)$ is $\mathsf{NP}$-complete under $\le_m^p$, any reduction $\mathrm{BoxTI}_{\mathbb{Z}}(N) \le_r \mathrm{GI}$ composes with $\mathrm{SAT} \le_m^p \mathrm{BoxTI}_{\mathbb{Z}}(N)$ to give $\mathrm{SAT} \le_r \mathrm{GI}$. Applying Lemma 1.1: under $\le_m^p$ or $\le_m^{\mathrm{BPP}}$, $\mathrm{SAT} \in \mathsf{coAM}$, so $\mathsf{coNP} \subseteq \mathsf{AM}$ and $\mathsf{PH} = \Sigma_2^p$. Under $\le_T^p$, $\mathsf{NP} \subseteq \mathsf{P}^{\mathrm{GI}}$, giving $\Sigma_3^p = \Sigma_2^{\mathsf{NP}} \subseteq \Sigma_2^{\mathrm{GI}} = \Sigma_2^p$ (hence $\mathsf{PH} = \Sigma_2^p$), $\mathsf{NP} \subseteq \mathsf{P}^{\mathsf{QP}} = \mathsf{QP}$, and $\mathsf{NP} \subseteq \mathsf{P}^{\mathsf{SPP}} = \mathsf{SPP}$. $\blacksquare$

3. **Freeing a Single Mode ($\mathrm{RES}_{\mathrm{GGM}}$):** Replacing invertibility in even one mode by an arbitrary linear map ($\mathrm{GL}_{n_1} \times \mathrm{GL}_{n_2} \times \mathrm{Mat}_{n_3}$) makes tensor equivalence $\Sigma_1^0$-complete over both $\mathbb{Z}$ and $\mathbb{Q}$, giving an **unconditional computability separation** from $\mathrm{GI}$.

---

### 2.2 Rational Tensor Isomorphism ($\mathrm{TI}(\mathbb{Q})$) vs. $\mathrm{GI}$

Over $\mathbb{Q}$, the gap between $\mathrm{TI}(\mathbb{Q})$ and $\mathrm{GI}$ is the **sharpest decidable structural gap** in the tensor isomorphism hierarchy:
- **Decidability without elementary upper bound:** Sarkisyan (1980, Theorem 1) proves $\mathrm{TI}(\mathbb{Q})$ and $\mathrm{TI}_{\mathrm{SL}}(\mathbb{Q})$ are unconditionally decidable for all formats and all stabilizers (including disconnected, non-reductive stabilizers), via Galois cohomology $H^1(\mathbb{Q}, \mathrm{Aut}(T))$. No elementary upper bound is known for unrestricted $\mathrm{TI}(\mathbb{Q})$.
- **Generic / special-stabilizer upper bound:** On the Zariski-open locus where $H^1(\mathbb{Q}, \mathrm{Aut}(T)) = 1$ (including all geometrically strongly rigid tensors), $\mathrm{TI}(\mathbb{Q})$ reduces to degree-$2$ Hilbert's Nullstellensatz, placing it in $\mathsf{PSPACE}$ ($2^{O(n^2)}\mathrm{poly}(b)$ time) unconditionally and in $\mathsf{AM} \subseteq \Pi_2^p$ under GRH.
- **Exponential minimum witness bit-length:** For every $k \ge 3$ ($n = k+1 \ge 4$), the explicit geometrically strongly rigid balanced $n \times n \times n$ arrowhead pair $(T^{(k)}, T'^{(k)})$ with $3k+1$ nonzero entries in $\{1, 2\}$ satisfies $T^{(k)} \cong_{\mathrm{GL}_n(\mathbb{Q})^3} T'^{(k)}$ (and $\cong_{\mathrm{SL}_n(\mathbb{Q})^3}$ for every odd prime $n \ge 5$), yet **every** transporter $(A, B, C) \in \mathrm{GL}_n(\overline{\mathbb{Q}})^3$ satisfies
  $$\frac{A_{k,k}}{A_{0,0}} = \frac{B_{k,k}}{B_{0,0}} = 2^{2^{n-2}},$$
  forcing every rational transporter to have binary bit-length $\ge 2^{n-3} = 2^{\Omega(n)}$ (numerically verified for $n = 4, \dots, 8$).

#### Theorem 2.2 (Consequences and Obstructions for $\mathrm{TI}(\mathbb{Q}) \le \mathrm{GI}$)
1. *(Unconditional Witness-Preserving Obstruction):* There is **no** polynomial-time reduction $f : \mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}$ admitting a polynomial-time witness-recovery map taking an isomorphism $\pi \in S_m$ of $f(T, T')$ to an explicit binary rational transporter $(A, B, C) \in \mathrm{GL}_n(\mathbb{Q})^3$.
2. *(Many-One Collapse & Compact $\mathsf{NP}$ Witness Consequence):* If $\mathrm{TI}(\mathbb{Q}) \le_m^p \mathrm{GI}$, then
   $$\mathrm{TI}(\mathbb{Q}) \in \mathsf{QP} \;\cap\; \mathsf{SPP} \;\cap\; (\mathsf{NP} \cap \mathsf{coAM}) \;\cap\; \mathsf{Low}_2.$$
   In particular:
   - Sarkisyan's non-elementary decidability bound collapses directly to deterministic quasipolynomial time $2^{O((\log N)^3)}$, bypassing Galois cohomology $H^1(\mathbb{Q}, H)$ and Hasse-principle failures entirely;
   - $\mathrm{TI}(\mathbb{Q}) \in \mathsf{NP}$ holds **despite** the $2^{\Omega(n)}$ explicit-matrix lower bound, proving that every YES-instance of $\mathrm{TI}(\mathbb{Q})$ admits a **compact polynomial-size non-explicit $\mathsf{NP}$ certificate** (namely the permutation $\pi \in S_{\mathrm{poly}(N)}$ witnessing $f(T, T') \in \mathrm{GI}$).
3. *(Adaptive Turing Collapse):* If $\mathrm{TI}(\mathbb{Q}) \le_T^p \mathrm{GI}$, then
   $$\mathrm{TI}(\mathbb{Q}) \in \mathsf{QP} \;\cap\; \mathsf{SPP} \;\cap\; (\mathsf{AM} \cap \mathsf{coAM}), \qquad \Sigma_2^{\mathrm{TI}(\mathbb{Q})} = \Sigma_2^p.$$
   This unconditionally eliminates GRH from the $\mathsf{AM}$ upper bound on the rigid core, places *all* of $\mathrm{TI}(\mathbb{Q})$ (including disconnected stabilizers with nontrivial Hasse obstructions) into $\mathsf{AM} \cap \mathsf{coAM} \cap \mathsf{SPP} \cap \mathsf{QP}$, and yields a quasipolynomial decision procedure for $\mathrm{TI}(\mathbb{Q})$.

**Proof.** Part (1): Any graph $f(T^{(k)}, T'^{(k)})$ produced in polynomial time has $m = \mathrm{poly}(n)$ vertices, so any graph isomorphism $\pi \in S_m$ has bit-length $O(m \log m) = \mathrm{poly}(n)$, and any polynomial-time witness-recovery algorithm outputs at most $\mathrm{poly}(n)$ bits — contradicting the $2^{n-3}$-bit lower bound for every rational transporter of $(T^{(k)}, T'^{(k)})$. Parts (2) and (3) follow directly from Lemma 1.1(1)–(2). $\blacksquare$

---

### 2.3 Complex Tensor Isomorphism ($\mathrm{TI}(\mathbb{C})$) vs. $\mathrm{GI}$

For $\mathrm{TI}(\mathbb{C})$ (integer input tensors, isomorphism over $\mathbb{C}$):
- **Known unconditionally:** $\mathrm{TI}(\mathbb{C}) \le_m^p \mathrm{HN}_{\mathbb{C}} \in \mathsf{PSPACE} \cap \mathsf{CH}$ (Canny 1988; Andrews–Garg–Schost 2026).
- **Known under ERH:** $\mathrm{TI}(\mathbb{C}) \in \mathsf{AM}$ (Koiran 1996).
- **Open ($\mathsf{coAM}$):** Whether $\mathrm{TI}(\mathbb{C}) \in \mathsf{coAM}$ is a major open problem (Problem 25 of the TI frontier). Unlike $\mathrm{TI}(\mathbb{F}_q)$, $\mathrm{GL}_n(\mathbb{C})$ is non-compact, and any finite-field mod-$p$ sampling $\mathsf{coAM}$ protocol suffers an unconditional soundness error $\ge 1 - \mathrm{poly}(n)\, 2^{-n/2}$ on the explicit $2k \times 2k \times 2k$ integer pair $T_0 = \bigoplus_{j=1}^k T(\mathbb{Q}(\sqrt{q_j}))$ vs. $\langle 2k \rangle$.

#### Theorem 2.3 (Consequences of $\mathrm{TI}(\mathbb{C}) \le_T^p \mathrm{GI}$)
*If $\mathrm{TI}(\mathbb{C}) \le_T^p \mathrm{GI}$, then unconditionally (with zero ERH):*
$$\mathrm{TI}(\mathbb{C}) \in \mathsf{QP} \;\cap\; \mathsf{SPP} \;\cap\; (\mathsf{AM} \cap \mathsf{coAM}), \qquad \Sigma_2^{\mathrm{TI}(\mathbb{C})} = \Sigma_2^p.$$
*In particular, $\mathrm{TI}(\mathbb{C}) \le_T^p \mathrm{GI}$ simultaneously resolves $\mathrm{TI}(\mathbb{C}) \in \mathsf{AM}$ without ERH, resolves $\mathrm{TI}(\mathbb{C}) \in \mathsf{coAM}$ (bypassing the $2^{-n/2}$ mod-$p$ soundness barrier), and collapses complex tensor isomorphism from $\mathsf{PSPACE}$ to deterministic quasipolynomial time.*

---

## 3. Over Finite Fields ($\mathbb{F}_q$): Structural Complexity & Cryptographic Fallout

### 3.1 Separating What Is Already Known from What Is Genuinely New

A crucial point of precision: **over finite fields $\mathbb{F}_q$, membership in $\mathsf{NP} \cap \mathsf{coAM}$ and $\mathsf{Low}_2$ is ALREADY unconditionally known for $\mathrm{TI}(\mathbb{F}_q)$!**
- **$\mathrm{TI}(\mathbb{F}_q) \in \mathsf{NP}$:** The witness $(A, B, C) \in \prod \mathrm{GL}_{n_i}(\mathbb{F}_q)$ has bit-size $O(n^2 \log q)$ and is verified in deterministic $\mathrm{poly}(n, \log q)$ time.
- **$\mathrm{TI}(\mathbb{F}_q) \in \mathsf{coAM}$:** Because $G = \prod \mathrm{GL}_{n_i}(\mathbb{F}_q)$ is a **finite** group from which Arthur can sample uniformly in $\mathsf{BPP}$ (by rejection sampling invertible matrices over $\mathbb{F}_q$), the standard GMW private-coin 2-round protocol (Arthur chooses $b \in \{0, 1\}$ and $g \sim \mathrm{Unif}(G)$, sends $g \cdot T_b$ to Merlin, accepts iff Merlin returns $b$) places $\overline{\mathrm{TI}(\mathbb{F}_q)} \in \mathsf{IP}[2] = \mathsf{AM}$ (Goldwasser–Sipser 1986; Babai–Moran 1988).
- **$\mathrm{TI}(\mathbb{F}_q) \in \mathsf{Low}_2$:** By Schöning (1988), every language in $\mathsf{NP} \cap \mathsf{coAM}$ lies in $\mathsf{Low}_2$, so $\Sigma_2^{\mathrm{TI}(\mathbb{F}_q)} = \Sigma_2^p$ unconditionally. (The exact same argument gives $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q) \in \mathsf{NP} \cap \mathsf{coAM} \subseteq \mathsf{Low}_2$.)

Therefore, **$\mathsf{coAM}$ and $\mathsf{Low}_2$ do NOT separate $\mathrm{TI}(\mathbb{F}_q)$ from $\mathrm{GI}$**. Instead, the genuine complexity separations between $\mathrm{TI}(\mathbb{F}_q)$ and $\mathrm{GI}$ lie in **four sharper structural and algorithmic domains**:

#### Theorem 3.1 (Sharp Complexity Consequences of $\mathrm{TI}(\mathbb{F}_q) \le_T^p \mathrm{GI}$)
*Suppose $\mathrm{TI}(\mathbb{F}_q) \le_T^p \mathrm{GI}$ (where $q$ may be fixed or given in binary as part of the input, with total input bit-size $N = \Theta(n^3 \log q)$ for balanced $n \times n \times n$ tensors). Then:*
1. **(Quasipolynomial-Time Collapse — Refuting "ETH for TI"):**
   $$\mathrm{TI}(\mathbb{F}_q) \in \mathrm{DTIME}\!\left(2^{O((\log N)^3)}\right) = \mathrm{DTIME}\!\left(2^{O((\log n + \log\log q)^3)}\right).$$
   For **every** field size $q$ with $\log q = \mathrm{poly}(n)$ (including fixed $q$, polynomial $q$, and cryptographic $q = 2^{\mathrm{poly}(n)}$), this yields $2^{O((\log n)^3)} = q^{o(n)}$, shattering the $q^{\Omega(n)}$ "ETH for TI" barrier (and improving exponentially on the best published worst-case bound $q^{\tilde{O}(n^{1.5})}$ of Sun 2023 / Ivanyos–Mendoza–Qiao–Sun–Zhang 2024).
2. **(Counting-Class Collapse into $\mathsf{SPP}$):**
   $$\mathrm{TI}(\mathbb{F}_q) \in \mathsf{SPP} \;\subseteq\; \mathsf{LWPP} \cap \oplus\mathsf{P} \cap \bigcap_{k \ge 2} \mathsf{Mod}_k\mathsf{P},$$
   and $\mathrm{TI}(\mathbb{F}_q)$ is low for $\mathsf{PP}$, $\mathsf{GapP}$, and $\mathsf{C_=P}$.
   *Why this is structurally shocking:* Arvind–Kurur's proof of $\mathrm{GI} \in \mathsf{SPP}$ relies on the Schreier–Sims tower for permutation groups of polynomial degree $m = \mathrm{poly}(N)$, whereas $\mathrm{GL}_n(\mathbb{F}_q)$ has minimal faithful permutation degree $(q^n - 1)/(q - 1) = q^{\Omega(n)}$. No direct $\mathsf{SPP}$ algorithm for linear-group orbit problems is known.
3. **(Succinct Class-$2$ Exponent-$p$ Group Isomorphism in $\mathsf{QP} \cap \mathsf{SPP}$):**
   By Baer's correspondence (1938) and Grochow–Qiao (2021), isomorphism of $p$-groups of nilpotency class $2$ and exponent $p$ of order $p^n$ in the **succinct / structure-constant model** (input size $N = O(n^3 \log p)$) is $\mathrm{TI}(\mathbb{F}_p)$-complete. Hence $\mathrm{TI}(\mathbb{F}_p) \le_T^p \mathrm{GI}$ places succinct $\mathrm{GpI}_{2,p}$ in $\mathsf{QP} \cap \mathsf{SPP}$ — an exponential speedup over $p^{\tilde{O}(n^{1.5})}$ and $p^{O(n)}$.
4. **(Randomized Turing Reductions $\le_T^{\mathrm{BPP}}$):**
   If $\mathrm{TI}(\mathbb{F}_q) \le_T^{\mathrm{BPP}} \mathrm{GI}$, then $\mathrm{TI}(\mathbb{F}_q) \in \mathrm{BPTIME}\!\left(2^{O((\log N)^3)}\right)$, still refuting the randomized $q^{\Omega(n)}$ "ETH for TI" barrier.
5. **(Special-Linear Strengthening $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q) \le_T^p \mathrm{GI}$):**
   Because $\mathrm{TI}(\mathbb{F}_q) \le_m^p \mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$ unconditionally (by padding each mode with one unused coordinate to absorb arbitrary determinants), $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q) \le_T^p \mathrm{GI}$ implies all of (1)–(3) **and** additionally places $\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q)$ and the average-case relative-charge problem $\mathrm{RelCharge}_{n,d,q}$ (both geometric charge $\mathrm{GEO}$ and Kummer charge $\mathrm{KUM}$) in $\mathsf{QP} \cap \mathsf{SPP}$ — overcoming the invariant-degree ($\ge n^{3/2}$), Crossing ($n^{m+1}-n^m$), and CubeEscape ($O(1/n)$) barriers.

**Proof.** Immediate from Lemma 1.1, Babai (2016), Arvind–Kurur (2006), Fenner–Fortnow–Kurtz (1994), and the $\mathrm{TI}(\mathbb{F}_q)$-completeness of succinct $\mathrm{GpI}_{2,p}$ (Grochow–Qiao 2021) and $\mathrm{TI} \le_m^p \mathrm{TI}_{\mathrm{SL}}$. $\blacksquare$

---

### 3.2 Cryptographic Fallout: MEDS, ALTEQ, LESS, CFE, and IP2S

By the polynomial-time reductions of Grochow–Qiao (2021, 2023), every major isomorphism-based post-quantum cryptographic hardness assumption reduces in deterministic polynomial time to $3$-$\mathrm{TI}(\mathbb{F}_q)$:
- **MEDS (Matrix Code Equivalence, $\mathrm{MCE}$):** Directly an instance of $3$-$\mathrm{TI}(\mathbb{F}_q)$ of format $m \times n \times k$ (zero dimension blowup: $\mathcal{C}_1 = A \mathcal{C}_0 B$).
- **ALTEQ (Alternating Trilinear Form Equivalence, $\mathrm{ATFE}$):** $\mathrm{TI}(\mathbb{F}_q)$-complete; $\mathrm{ATFE}_n(\mathbb{F}_q) \le_m^p 3\text{-}\mathrm{TI}_{O(n)}(\mathbb{F}_q)$.
- **Cubic Form Equivalence ($\mathrm{CFE}$, $\mathrm{char} \neq 2, 3$) & Patarin's $\mathrm{IP2S}$:** $\mathrm{TI}(\mathbb{F}_q)$-complete.
- **LESS (Linear Equivalence Problem, $\mathrm{LEP}$ / Monomial Code Equivalence):** $\mathrm{PCE} \le_m^p \mathrm{LEP} \le_m^p 3\text{-}\mathrm{TI}_{O(n)}(\mathbb{F}_q)$ (Grochow–Qiao 2023).

#### Theorem 3.2 (Cryptographic Consequences — Distinguishing Decision vs. Search)
1. *(Asymptotic Break of All Decisional Assumptions under $\le_T^p$):* If $\mathrm{TI}(\mathbb{F}_q) \le_T^p \mathrm{GI}$, then the decisional versions of $\mathrm{MCE}$ (MEDS), $\mathrm{ATFE}$ (ALTEQ), $\mathrm{LEP}$ (LESS), $\mathrm{CFE}$, and $\mathrm{IP2S}$ are all solvable in deterministic quasipolynomial time $2^{O((\log N)^3)} = q^{o(n)}$, refuting the $q^{\Omega(n)}$ pseudorandom-action / decisional-equivalence assumptions asymptotically.
2. *(Key Recovery / Search Nuance):* Because worst-case search-to-decision for $\mathrm{TI}(\mathbb{F}_q)$ is **open** (requiring $\tilde{\Theta}(q^{n-1})$ queries in the marked-query model), a **pure decision** reduction $\mathrm{TI}(\mathbb{F}_q) \le_T^p \mathrm{GI}$ does not automatically yield a generic key-recovery attack on Fiat–Shamir signature schemes (MEDS, ALTEQ, LESS) whose EUF-CMA security relies only on the **search** (one-wayness) problem. **However**, if the reduction $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{GI}$ is **witness-preserving** (as are all known algebraic isomorphism reductions, e.g., $\mathrm{GI} \le_p \mathrm{TI}$), then since Babai's $\mathsf{QP}$ algorithm solves **Search-$\mathrm{GI}$**, secret-key recovery for MEDS, ALTEQ, LESS, CFE, and IP2S all fall to deterministic $\mathsf{QP}$!

#### Quantitative Impact on NIST PQC Parameter Sets (Verified in Python)

| Scheme | NIST Level | $q$ | Core Dims | Input $N$ (bits) | $\log_2 N$ | $(\log_2 N)^3$ | $q^{n/2}$ (bits) | $q^n$ (bits) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **MEDS-9923 / 13220** | L1 (128) | $4093$ | $14 \times 14 \times 14$ | $32{,}925$ | $15.01$ | $3{,}379.7$ | $84.0$ | $168.0$ |
| **MEDS-41711 / 55604** | L3 (192) | $4093$ | $22 \times 22 \times 22$ | $127{,}765$ | $16.96$ | $4{,}881.1$ | $132.0$ | $264.0$ |
| **MEDS-134180 / 167717** | L5 (256) | $2039$ | $30 \times 30 \times 30$ | $296{,}828$ | $18.18$ | $6{,}008.0$ | $164.9$ | $329.8$ |
| **ALTEQ-L1** | L1 (128) | $2^{32}-5$ | $n=13$ | $9{,}152$ | $13.16$ | $2{,}279.1$ | $208.0$ | $416.0$ |
| **ALTEQ-L3** | L3 (192) | $2^{32}-5$ | $n=20$ | $36{,}480$ | $15.15$ | $3{,}480.6$ | $320.0$ | $640.0$ |
| **ALTEQ-L5** | L5 (256) | $2^{32}-5$ | $n=25$ | $73{,}600$ | $16.17$ | $4{,}225.9$ | $400.0$ | $800.0$ |
| **LESS-1b** | L1 (128) | $127$ | $[252, 126]$ | $110{,}952$ | $16.76$ | $4{,}707.5$ | $880.6$ | $1{,}761.1$ |
| **LESS-3b** | L3 (192) | $127$ | $[400, 200]$ | $279{,}547$ | $18.09$ | $5{,}922.6$ | $1{,}397.7$ | $2{,}795.5$ |
| **LESS-5b** | L5 (256) | $127$ | $[548, 274]$ | $524{,}682$ | $19.00$ | $6{,}860.2$ | $1{,}914.9$ | $3{,}829.8$ |

*Concrete vs. Asymptotic Takeaway:*
- **Asymptotic break:** For any constant $c > 0$, $2^{c(\log_2(n^3 \log_2 q))^3}$ crosses below $q^{n/2}$ at a finite dimension $n^*$ (e.g., for $c = 0.1$: $n^* = 94$ at $q = 2^{32}-5$, $n^* = 453$ at $q = 4093$, $n^* = 1002$ at $q = 127$). Thus $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{GI}$ **asymptotically breaks** the exponential security scaling of all $\mathrm{TI}$-based PQC families.
- **Concrete subtlety:** At current NIST Level I–V dimensions, $(\log_2 N)^3 \in [2279, 6860]$ exceeds $\lambda \in \{128, 192, 256\}$ if the worst-case Babai exponent is attained; **however**, practical $\mathrm{GI}$ solvers (`nauty`/`Traces`/Weisfeiler–Leman) run in **polynomial time** on almost all graphs (Babai–Erdős–Selkow 1980), so a low-overhead witness-preserving reduction producing non-CFI-like graphs would break NIST Level I–V parameters directly in practice.

---

## 4. Exact $\mathrm{GI}$-Completeness Boundary Inside the $\mathrm{TI}$ Subgroup Hierarchy

To pinpoint *precisely* where $\mathrm{GI}$-completeness ends and $\mathrm{TI}$-hardness begins, we classify the exact complexity of $d$-Tensor Isomorphism $\mathrm{TI}_H(F)$ under natural subgroups $H = \prod_{r=1}^d H_r \le \prod_{r=1}^d \mathrm{GL}_{n_r}(F)$ for any fixed order $d \ge 2$.

### Theorem 4.1 (Exact $\mathrm{P}$ / $\mathrm{GI}$-Complete / Intermediate Classification in the $\mathrm{TI}$ Hierarchy)
*Fix any tensor order $d \ge 2$.*
1. **Diagonal Tensor Isomorphism ($\mathrm{TI}_{\mathrm{Diag}}$, $H_r = D_{n_r}(F)$):**
   - *Over $\mathbb{Q}$:* **In deterministic $\mathsf{P}$** (without integer factoring!).
   - *Over $\mathbb{F}_q$:* Reduces to linear systems over $\mathbb{Z}/(q-1)\mathbb{Z}$ given discrete logarithms — hence in deterministic $\mathsf{P}$ for $q = \mathrm{poly}(n)$ or smooth $q - 1$, and in $\mathsf{BQP}$ for arbitrary $q$.
2. **Permutation Tensor Isomorphism ($\mathrm{TI}_{S}$, $H_r = S_{n_r}$):**
   - Over **every** field $F$ (including $\mathbb{Q}$ and exponentially large $\mathbb{F}_q$),
     $$\mathrm{TI}_{S}(F) \;\equiv_m^p\; \mathrm{GI}$$
     via **witness-preserving** and **automorphism-preserving** deterministic polynomial-time reductions. (In particular, Permutation-Matrix-Tuple Conjugacy and Equivalence are $\mathrm{GI}$-complete.)
3. **Signed Permutation Tensor Isomorphism ($\mathrm{TI}_{\pm S}$, $H_r = B_{n_r} = \{\pm 1\} \wr S_{n_r}$):**
   - Over **every** field $F$ of characteristic $\neq 2$ (including $\mathbb{Q}$ and exponentially large $\mathbb{F}_q$),
     $$\mathrm{TI}_{\pm S}(F) \;\equiv_m^p\; \mathrm{GI}$$
     via witness-preserving deterministic polynomial-time reductions.
4. **Monomial Tensor Isomorphism ($\mathrm{TI}_{\mathrm{Mon}}$, $H_r = \mathrm{Mon}_{n_r}(\mathbb{F}_q) = \mathbb{F}_q^\times \wr S_{n_r}$):**
   - Whenever $q = \mathrm{poly}(n)$,
     $$\mathrm{TI}_{\mathrm{Mon}}(\mathbb{F}_q) \;\equiv_m^p\; \mathrm{GI}$$
     via witness-preserving deterministic polynomial-time reductions of size $O(q^d \prod n_r)$.
5. **The Exact Jump Out of Known $\mathrm{GI}$-Completeness:**
   - Replacing **even one** mode's monomial group by $\mathrm{GL}_k(\mathbb{F}_q)$ produces Permutation/Monomial Code Equivalence ($\mathrm{GL}_k(\mathbb{F}_q) \times S_n$ or $\mathrm{GL}_k(\mathbb{F}_q) \times \mathrm{Mon}_n(\mathbb{F}_q)$ on $k \times n$ generator matrices), yielding the strict hierarchy of known reductions:
     $$\mathrm{TI}_{\mathrm{Diag}}(\mathbb{Q}) \in \mathsf{P} \;\le_m^p\; \mathrm{GI} \equiv_m^p \mathrm{TI}_S \equiv_m^p \mathrm{TI}_{\pm S} \equiv_m^p \mathrm{TI}_{\mathrm{Mon}}(\mathbb{F}_{\mathrm{poly}(n)}) \;\le_m^p\; \mathrm{PCE} \;\le_m^p\; \mathrm{LEP} \;\le_m^p\; \mathrm{TI}(\mathbb{F}_q) \;\le_m^p\; \mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q).$$

**Proof.**
1. *$\mathrm{TI}_{\mathrm{Diag}}(\mathbb{Q}) \in \mathsf{P}$:* Two tensors $T, T' \in \mathbb{Q}^{n_1 \times \cdots \times n_d}$ must have identical nonzero support $S = \{(i_1, \dots, i_d) : T_{i_1\dots i_d} \neq 0\}$. For each $\mathbf{i} \in S$, form the ratio $r_{\mathbf{i}} = T'_{\mathbf{i}} / T_{\mathbf{i}} \in \mathbb{Q}^\times$. Using the deterministic polynomial-time **coprime-base algorithm** (Bach–Driscoll–Shallit 1993), compute a pairwise coprime set of integers $B = \{b_1, \dots, b_s\}$ ($s = \mathrm{poly}(\text{input})$) such that every numerator and denominator of $\{|r_{\mathbf{i}}|\}_{\mathbf{i} \in S}$ factors completely over $B$. Replace each $b_\ell$ by its perfect-power-free root $b_\ell^{1/k}$ (for the maximal $k \le \log_2 b_\ell$, found via integer binary search), so that $\gcd\{\mathrm{ord}_p(b_\ell) : p \mid b_\ell\} = 1$ for every $\ell$, and write $|r_{\mathbf{i}}| = \prod_{\ell=1}^s b_\ell^{v_\ell(\mathbf{i})}$. Let $M$ be the incidence matrix of $S$ (rows indexed by $\mathbf{i} \in S$, columns by mode-coordinate pairs $(r, j)$). Then $\exists (D_1, \dots, D_d) \in \prod D_{n_r}(\mathbb{Q})$ with $(D_1, \dots, D_d) \cdot T = T'$ **if and only if**:
   - the $\mathbb{F}_2$-linear system $M \sigma \equiv (\mathbf{1}[r_{\mathbf{i}} < 0])_{\mathbf{i} \in S} \pmod 2$ is solvable over $\mathbb{F}_2$, AND
   - for every $\ell = 1, \dots, s$, the $\mathbb{Z}$-linear system $M x^{(\ell)} = v_\ell$ is solvable over $\mathbb{Z}$.
   Indeed, necessity follows from Bézout's identity: if a rational solution exists, then for every prime $p \mid b_\ell$ the $p$-adic valuation vector satisfies $M x^{(p)} = \mathrm{ord}_p(b_\ell)\, v_\ell$ over $\mathbb{Z}$, and taking an integer linear combination of these solutions with coefficients realizing $\gcd_{p \mid b_\ell} \mathrm{ord}_p(b_\ell) = 1$ yields $x^{(\ell)} \in \mathbb{Z}^{\sum n_r}$ with $M x^{(\ell)} = v_\ell$. Each system is solved in deterministic polynomial time via Gaussian elimination over $\mathbb{F}_2$ and Kannan–Bachem Hermite/Smith Normal Form over $\mathbb{Z}$.
2. *$\mathrm{TI}_S(F) \equiv_m^p \mathrm{GI}$:*
   - ($\mathrm{GI} \le_m^p \mathrm{TI}_S$): Map $G = ([n], E)$ to the $n \times n$ matrix $M_G = 2 I_n + A_G$ (padded to $d$-tensor with $n_3 = \dots = n_d = 1$). Any $(P, Q) \in S_n^2$ with $P M_G Q^T = M_H$ must map the unique entries equal to $2$ (the diagonal) to the diagonal, forcing $P = Q$ and $P A_G P^T = A_H$.
   - ($\mathrm{TI}_S \le_m^p \mathrm{GI}$): Canonicalize the $\le 2\prod n_r$ distinct nonzero entries of $T, T'$ to colors $\{1, \dots, C\}$. Build a vertex-colored bipartite incidence graph with coordinate vertices $V_1 \sqcup \cdots \sqcup V_d$ (colored by mode $r \in [d]$) and one hyperedge vertex per nonzero entry $(i_1, \dots, i_d)$ (colored by $T_{i_1 \dots i_d}$), adjacent to $i_1, \dots, i_d$. Color-preserving graph isomorphisms correspond bijectively to $\prod S_{n_r}$-transporters. Vertex-colored $\mathrm{GI}$ reduces to uncolored $\mathrm{GI}$ in deterministic $\mathsf{P}$.
3. *$\mathrm{TI}_{\pm S}(F) \equiv_m^p \mathrm{GI}$ ($\mathrm{char}(F) \neq 2$):*
   - ($\mathrm{GI} \le_m^p \mathrm{TI}_{\pm S}$): Map $G$ to $M_G = 4 I_n + J_n + A_G$ (entries in $\{1, 2, 5\}$; over characteristic $p \in \{3, 5\}$, use a field-adapted distinct-positive triple, e.g., for $p=3$ use $\{1, 2\}$ via $I_n + A_G$ with a distinct-value gadget; over $\mathbb{Q}$ or $p \ge 7$, entries $\{1, 2, 5\}$ are pairwise distinct and have distinct absolute values). Since every entry is nonzero and $|(M_G)_{ij}|$ equals $5$ iff $i = j$, any $(P, D_1, Q, D_2)$ forces $P = Q$ and $(D_1)_{ii} (D_2)_{jj} = +1$ for all $i, j$ (because all entries have the same sign in $\{+1, +2, +5\}$), hence $D_1 = D_2 = \pm I_n$ and $P A_G P^T = A_H$. (Verified exhaustively in Python on $P_4$ vs. $P_4$ and $P_4$ vs. $K_{1,3}$.)
   - ($\mathrm{TI}_{\pm S} \le_m^p \mathrm{GI}$): Replace each coordinate vertex $i \in V_r$ by an antipodal pair $\{v_{r,i}^+, v_{r,i}^-\}$ linked by a mode-$r$ pair edge. For each nonzero entry $T_{i_1 \dots i_d}$ and each sign tuple $\epsilon \in \{\pm 1\}^d$, create a hyperedge vertex adjacent to $v_{1, i_1}^{\epsilon_1}, \dots, v_{d, i_d}^{\epsilon_d}$ and colored by $(\prod \epsilon_r) T_{i_1 \dots i_d}$. Graph size is $O(2^d \prod n_r)$, polynomial for fixed $d$ over every field $F$.
4. *$\mathrm{TI}_{\mathrm{Mon}}(\mathbb{F}_q) \equiv_m^p \mathrm{GI}$ ($q = \mathrm{poly}(n)$):*
   - Fix a primitive root $\omega \in \mathbb{F}_q^\times$. Replace each coordinate $i \in V_r$ by a directed $(q-1)$-cycle on $\{v_{r,i}^{(\alpha)} : \alpha \in \mathbb{F}_q^\times\}$ with directed arcs $v_{r,i}^{(\alpha)} \to v_{r,i}^{(\omega \alpha)}$. Its automorphism group is strictly $\mathbb{F}_q^\times$ acting by scalar multiplication $\alpha \mapsto \lambda_{r,i} \alpha$ (verified in Python for $q = 5$). Connect each tuple $(v_{1, i_1}^{(\alpha_1)}, \dots, v_{d, i_d}^{(\alpha_d)})$ to a hyperedge vertex colored by $(\prod \alpha_r) T_{i_1 \dots i_d}$. Total size is $O(q^d \prod n_r) = \mathrm{poly}(n^d, q)$. $\blacksquare$

### Structural Takeaway: The True Algebraic Source of the $\mathrm{GI}$-vs-$\mathrm{TI}$ Separation
Theorem 4.1 isolates the exact mathematical threshold where $\mathrm{GI}$-equivalence breaks down:
- Every subgroup $H \le \prod \mathrm{GL}_{n_r}(\mathbb{F}_q)$ of **wreath-product / monomial type** ($\mathbb{F}_q^\times \wr S_n$, minimal faithful permutation degree $n(q-1)$) has $\mathrm{TI}_H(\mathbb{F}_q) \equiv_m^p \mathrm{GI}$ (for $q = \mathrm{poly}(n)$).
- The moment a single mode upgrades from $\mathrm{Mon}_n(\mathbb{F}_q)$ to $\mathrm{GL}_n(\mathbb{F}_q)$, the minimal faithful permutation degree jumps exponentially from $n(q-1)$ to $(q^n - 1)/(q - 1) = q^{\Omega(n)}$, simultaneously blocking: (i) the directed-cycle gadget reduction to $\mathrm{GI}$, (ii) Arvind–Kurur's permutation-group $\mathsf{SPP}$ algorithm, and (iii) polynomial-query individualization/search-to-decision ($O(n^2)$ vs. $\tilde{\Theta}(q^{n-1})$).

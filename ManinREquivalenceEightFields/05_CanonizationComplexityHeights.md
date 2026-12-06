# Manin $R$-Equivalence, Geometric Blindness, and Computational Canonization: Crossover Theorems

**Conventions.** Fix $A \colon y^2 = x^3 - 2$ over $\mathbb Q$ with $P = (3, 5)$ (infinite order, $\hat{h}(P) > 0$), $a_i = (i+1)P$, and $\hat{h}(a_i) = (i+1)^2 \hat{h}(P)$. Let $\beta \colon \{0, 1\}^* \xrightarrow{\sim} \mathbb N$, $\beta(z) = 2^{|z|} + \operatorname{val}_2(z) - 1$, be the shortlex-preserving logspace bijection, so the leading-$1$ binary representation of $\beta(z) + 1$ is $1z$ of bit-length $s(\beta(z)) := \lceil \log_2(\beta(z) + 2) \rceil = |z| + 1$. A *grammar-compressed $R$-canonizer* on binary indices $i \in \mathbb N$ outputs an acyclic binary straight-line grammar (SLP) $G$ expanding to the leading-$1$ binary representation of $c(i) + 1$ with $P_{c(i)} \sim_{R, Y(\mathbb Q)} P_i$ and $P_i \sim_R P_j \implies c(i) = c(j)$.

Theorems 1 and 2 rely on Lemma 0 (assuming $\mathbb Z$ is Diophantine in $\mathbb Q$, Bhargava–Burungale Theorem A); Theorem 3(1)–(2) is **unconditional**.

---

## Lemma 0 (Geometric-Blindness Realization and Néron–Tate Shortlex Alignment)

*Assume $\mathbb Z$ is Diophantine in $\mathbb Q$. For any c.e. equivalence relation $E$ on $\{0, 1\}^*$, there exist a smooth projective geometrically integral canonically polarized variety $Y_E / \mathbb Q$, a projective embedding, and $j \colon A \hookrightarrow Y_E$ such that with $P_i = j(a_i)$:*
1. $P_i \sim_{R, Y_E(\mathbb Q)} P_j \iff \beta^{-1}(i) \, E \, \beta^{-1}(j)$, with shortest rational chain length $4$ for distinct equivalent marked pairs, and $M^{(d)}_{a_i, a_j}(\mathbb Q) \ne \varnothing \iff P_i \sim_R P_j$ for all $d \ge 4$.
2. For every $K/\mathbb Q$, $j_* \colon \operatorname{CH}_0(A_K) \to \operatorname{CH}_0((Y_E)_K)$ factors through degree; for every $d \ge 4$ and $x, y \in A(\mathbb Q)$, $M^{(d)}_{x,y}(\mathbb A_{\mathbb Q})^{\mathrm{\acute et}, \mathrm{Br}} \ne \varnothing$ and $M^{(d)}_{x,y}/K$ has a zero-cycle of degree $1$; and for every place $v$ of $\mathbb Q$, $P_i \sim_{R, Y_E(\mathbb Q_v)} P_j$ via a $\mathbb Q_v$-chain of length $\le 4$.
3. $u <_{\mathrm{shortlex}} v \iff \beta(u) < \beta(v) \iff \hat{h}(a_{\beta(u)}) < \hat{h}(a_{\beta(v)})$, so the unique Néron–Tate canonical-height minimizer in $[P_{\beta(z)}]_R \cap \{P_k\}$ is $P_{\beta(z_{\min})}$ ($z_{\min}$ shortlex-first in $[z]_E$).

**Proof.** Apply `UniversalManinREquivalence/UniversalRChains.md` §§1–5 to $D_E = \{(a_i, a_j) : \beta^{-1}(i) \, E \, \beta^{-1}(j)\}$. Local $R$-equivalence at every place $v$ follows from $M^{(4)}_{a_i, a_j}(\mathbb Q_v) \ne \varnothing$ by the characteristic-$0$ coarse-point descent of `UniversalRChains.md` §4. Shortlex alignment follows from $\hat{h}(a_i) = (i+1)^2 \hat{h}(P)$ with $\hat{h}(P) > 0$. $\square$

---

## Theorem 1 (Geometric-vs.-Computational Complete Invariants and Exact Complexity Thresholds for $R$-Canonization)

### Statement
*Assume $\mathbb Z$ is Diophantine in $\mathbb Q$. All algorithms take binary index $i$ (length $s(i)$) and run in time polynomial in $s(i)$.*

1. **($\mathsf P = \mathsf{NP}$.)** There is a fixed $Y_{\mathrm{NP}} / \mathbb Q$ satisfying Lemma 0 with finite marked $R$-classes and a deterministic logspace complete invariant for global $R$-equivalence on $\{P_i\}$ (while $\operatorname{CH}_0$, étale Brauer–Manin, degree-$1$ zero-cycles, and local $R$-equivalence at every place are completely blind) such that: (a) $\mathsf P = \mathsf{NP}$ $\iff$ (b) $Y_{\mathrm{NP}}$ has a polynomial-time grammar-compressed $R$-canonizer $\iff$ (c) $Y_{\mathrm{NP}}$ has a polynomial-time Néron–Tate canonical-height minimizer on $\{P_i\}$.
2. **($\mathsf P = \mathsf{UP}$.)** For every fixed $b \ge 1$: (a) $\mathsf P = \mathsf{UP}$ $\iff$ (b) every $Y_E$ from Lemma 0 with a polynomial-time (or logspace) complete invariant and marked $R$-classes of size $\le b + 1$ has a polynomial-time grammar-compressed $R$-canonizer $\iff$ (c) every such $Y_E$ with $R \in \mathsf P$ has a polynomial-time Néron–Tate canonical-height minimizer.
3. **($\mathsf{TFNP} \subseteq \mathsf{FP}$.)** $\mathsf{TFNP} \subseteq \mathsf{FP}$ $\iff$ every $Y_E$ from Lemma 0 whose $R$-equivalence on $\{P_i\}$ is the fibre relation of an honest polynomial-time invariant with $\mathsf P$-decidable image has a polynomial-time grammar-compressed $R$-canonizer (and analogously for $\mathsf{TFUP}_{\le b}$ with class size $\le b + 1$).

### Sources Combined
- `UniversalManinREquivalence/UniversalRChains.md` (§§1–5); `CanonizationExtensions/Main.md`; `GrammarCanonizationMonoidCrossovers/README.md` (Theorem 4); Charikar et al. (2005); Silverman Ch. VIII.

### Proof
For (1), apply Lemma 0 to the $B_m$-anchor relation $E_{\mathrm{NP}}$ of `CanonizationExtensions/Main.md`: (a) $\implies$ (c) by shortlex canonization + Lemma 0(3); (c) $\implies$ (b) by literal SLP emission; (b) $\implies$ (a) by choosing $d > k$ so the SLP size bound $C(s(i_w)+1)^k$ on a witness index falls below $2^m/(m-1)$ for $m = d\lceil\log_2(n+2)\rceil$, forcing $c(i_a)$ on the polynomial-length anchor index to expand to a witness (extracting $0$-based bit $1$ in $O(r)$ time). For (2), apply Lemma 0 to the $B_{m(n,d)}$-anchor $\mathrm{UP}_{\le b}$ verifier relation with unique logspace computation transcripts (`CanonizationExtensions/Main.md`). For (3), apply Lemma 0 to the $B_{m(n,d)}$-anchor honest invariant of `GrammarCanonizationMonoidCrossovers/README.md` Theorem 4 and decompress the witness SLP up to its polynomial witness length bound $p(n)$. $\square$

### Why New
Unites geometric blindness of $\operatorname{CH}_0$/Brauer–Manin/local $R$-equivalence with computational complete invariants, hitting $\mathsf P = \mathsf{NP}$, $\mathsf P = \mathsf{UP}$, and $\mathsf{TFNP} \subseteq \mathsf{FP}$ via grammar-compressed $R$-canonization and Néron–Tate height minimization.

### Weakest Step
Conditional on Bhargava–Burungale via Lemma 0; uses binary group-law indices rather than explicit projective coordinates (whose bit-length is $\Theta(i^2)$).

---

## Theorem 2 (Sharp Néron–Tate Canonical-Height Ratio Dichotomy and Degree-$k$ Grammar-Compressed $R$-Canonization on Height-Balanced Classes)

### Statement
*Assume $\mathbb Z$ is Diophantine in $\mathbb Q$.*

1. **(Height-ratio dichotomy: $< 4$ unconditional vs. $\le 1 \iff \mathsf P = \mathsf{NP}$.)** There is a fixed $Y_{\mathrm{ht}} / \mathbb Q$ satisfying Lemma 0 whose marked $R$-classes are finite with uniform Néron–Tate height ratio $\hat{h}(a_j) / \hat{h}(a_i) < 4$ for all equivalent pairs, admitting a deterministic logspace complete invariant and an **unconditional** deterministic logspace explicit $R$-canonizer, yet admitting a polynomial-time **Néron–Tate height-nonincreasing** $R$-canonizer (or nonempty intersecting height-nonincreasing list) **if and only if** $\mathsf P = \mathsf{NP}$.
2. **(Polynomially log-height balanced classes.)** For every $k \ge 1$, there is a fixed $Y_k / \mathbb Q$ satisfying Lemma 0 with finite marked $R$-classes obeying $\log(\hat{h}(a_j) + 2) = O_k((\log(\hat{h}(a_i) + 2))^{k+3})$, a deterministic logspace complete invariant, and an **unconditional** deterministic logspace explicit $R$-canonizer, yet admitting a polynomial-time grammar-compressed $R$-canonizer with at most $C(s(i)+2)^k$ concatenation rules **if and only if** $\mathsf P = \mathsf{NP}$ (in particular, nonexpanding grammar-compressed $R$-canonization at $k = C = 1$).

### Sources Combined
- `UniversalManinREquivalence/UniversalRChains.md` (§§1–5); `CanonizationExtensions/Main.md` ("One extra bit suffices"); `GrammarCanonizationMonoidCrossovers/README.md` (Theorem 1).

### Proof
For (1), apply Lemma 0 to the $+1$-bit relation $E_{\mathrm{ht}}$ ($a(x) = 0\gamma(x)0^{n+1}$ of length $L$, $b(x,w) = 1\gamma(x)w$ of length $L-1$). Leading bits force $\beta(a(x))+1 \in [2^L, 3\cdot 2^{L-1})$ and $\beta(b(x,w))+1 \in [3\cdot 2^{L-2}, 2^L)$, so the ratio of $\beta+1$ values is strictly $< 2$ and $\hat{h}(a_j)/\hat{h}(a_i) < 4$. Anchor-writing is in deterministic logspace; any height-nonincreasing intersecting list on $a(x)$ must contain a witness index iff $x \in \mathrm{SAT}$. For (2), apply Lemma 0 to $R_k$ of `GrammarCanonizationMonoidCrossovers/README.md` Theorem 1 ($d = k + 2$, $m(n) = d\lceil\log_2(n+2)\rceil + 1$); since $\log_2(\hat{h}(a_{\beta(z)}) + 2) = 2|z| + \Theta(1)$, polynomial string balance becomes polynomial log-height balance, and the distinct-substring lower bound $2^{m(n)} \le r(m(n)-1)$ separates degree-$k$ SLPs from unconditional logspace explicit anchor-writing. $\square$

### Why New
Translates the $+1$-bit nonexpanding separation and degree-$k$ grammar separation into intrinsic Diophantine height geometry on $A(\mathbb Q)$.

### Weakest Step
Conditional on Bhargava–Burungale; the height-ratio constant is $4$ rather than $1 + \varepsilon$.

---

## Theorem 3 (Unconditional Manin-Class Incidence and Motivic Realization of the Sharp Randomized Moment Threshold and Nondeterministic Height-Scale Parity Collapse)

### Statement
***Unconditionally***, on $Y / \mathbb Q$ of `EightManinClassTheorems/EightManinClassTheorems.md`, there exist fixed $d, N \ge 1$ and a smooth proper family $L_{\mathrm{par}} \subset Y^N \times E^2$ over $E^2$ (isomorphic to $E^{2d} \times E^2$) such that $i \equiv_{\mathrm{par}} j \iff (L_{\mathrm{par}})_{iP, jP}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing$ is an equivalence relation on $\mathbb N$ **independent of $K/\mathbb Q$**, has finite classes and a deterministic logspace complete invariant, and is realized by a fixed finite tensor diagram in $\mathcal{SH}^{S^1}(K)$. Define the **Néron–Tate height-scale parity**
$$\pi_{\hat{h}}(i) := \left\lfloor \frac{1}{2} \log_2 \frac{\hat{h}((i+1)P)}{\hat{h}(P)} \right\rfloor \bmod 2 \in \{0, 1\},$$
and $M(i, j) = \max(2, s(i), s(j))$.

1. For any rational $r > 0$ and real $\alpha \ge 0$, a randomized grammar-compressed procedure on binary indices with polynomial $r$-th running-time moment and height-scale parity overlap $\Omega(i, j) \ge c M(i, j)^{-\alpha}$ exists **iff** $\mathsf{NP} = \mathsf{RP}$ when $\alpha < r$, and exists **unconditionally** when $\alpha \ge r$.
2. A nondeterministic polynomial-time grammar-compressed procedure with at least one successful branch per input and identical height-scale parity supports across equivalent inputs exists **iff** $\mathsf{NP} = \mathsf{coNP}$.
3. Assuming $\mathbb Z$ is Diophantine in $\mathbb Q$, the exact same thresholds hold for direct global $R$-equivalence on a variety $Y_{\mathrm{par}}/\mathbb Q$ satisfying Lemma 0.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§§1, 7, Appendix); `GrammarCanonizationMonoidCrossovers/README.md` (Theorem 3); `CanonizationExtensions/Main.md`; Shimizu (2020).

### Proof
Apply `EightManinClassTheorems.md` §§1 and 7 to $R_{\mathrm{par}} = \{(i,j) : \beta^{-1}(i) \, E_{\mathrm{par}} \, \beta^{-1}(j)\}$ where $E_{\mathrm{par}}$ is the parity-modified $B_m$-anchor relation of `GrammarCanonizationMonoidCrossovers/README.md` Theorem 3. Because $2^{|z|} \le \beta(z) + 1 < 2^{|z|+1}$, $\pi_{\hat{h}}(\beta(z)) = |z| \bmod 2$ identically and is computable in $O(g)$ time from any SLP $G$ of size $g$ expanding to $1z$. The Markov $r$-th moment bound $p_{i_w}(0) \le O(B(S+1)(\log L)^{2r}/L^r)$ (from $T_{\min} = 2^m/(m-1) = \Omega(L/(\log L)^2)$) yields the $\alpha < r \iff \mathsf{NP} = \mathsf{RP}$ threshold, literal-grammar sampling gives $\alpha \ge r$ unconditionally, and the nondeterministic parity-support argument yields $\mathsf{NP} = \mathsf{coNP}$. Part (3) applies Lemma 0. $\square$

### Why New
Gives a **100% unconditional** algebraic-geometric and $\mathbb A^1$-motivic realization of the sharp $\alpha = r$ randomized moment threshold and $\mathsf{NP} = \mathsf{coNP}$ parity-support collapse under grammar compression, tied directly to the intrinsic Néron–Tate height-scale parity $\pi_{\hat{h}}$.

### Weakest Step
Parts (1)–(2) use Manin-class incidence rather than direct $R$-equivalence (upgraded conditionally in (3)).

---

## Candidates Examined and Killed

| Candidate | Sources | Category | Reason Killed |
|---|---|---|---|
| Unconditional direct $R$-realization of $\mathsf{Ker}$ via `UniversalRChains.md` line 10 | `UniversalRChains.md`, `CanonizationExtensions/Main.md` | Barrier | Lifting DPRM from $\mathbb Z$ to $\mathbb Q$ requires $\mathbb Z$ Diophantine in $\mathbb Q$. |
| Explicit projective-coordinate input/output $R$-canonization on $P_i = j((i+1)P)$ | `UniversalRChains.md`, `CanonizationExtensions/Main.md` | Triviality | Coordinate bit-length is $\Theta(i^2) = \Theta(4^{|z|})$, allowing brute-force SAT in polynomial time. |
| Unconditional direct $R$-realization via the universal group $G$ of `EightManinClassTheorems.md` | `EightManinClassTheorems.md`, `CanonizationExtensions/Main.md` | Unverified blowup | Nies–Sorbi universality is computable, not proved polynomial-time length-preserving. |
| Unconditional $\mathsf{NP}$-hard $R$-canonization via a fixed morphism $f \colon A \to \mathbb P^1$ | `UniversalRChains.md` | Triviality | Fibres have bounded size $\le \deg f$, so canonization is unconditionally in $\mathsf P$. |

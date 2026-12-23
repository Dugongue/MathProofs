# Tier 3 Frontier Report: Tensor Isomorphism Under Classical Group Actions and Determinant-Constrained Equivalence (Problems 17–21)

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../TensorIsomorphismQuestions/README.md) for qualifications and open questions.

This report audits the exact status of Problems 17–21 of the Tensor Isomorphism ($\mathrm{TI}$) frontier, separates fully proved and Lean-formalized theorems from genuinely open regimes, and presents new theorems closing remaining gaps on polynomial-reduction barriers, special unitary hardness, a unified classical-group classification, and exact determinant-constrained equivalence for arbitrary stabilizers.

---

## Executive Scorecard (Problems 17–21)

| # | Problem | Status | Formalized / Proved Scope | Remaining Open Frontier |
|---|---|---|---|---|
| **17** | $\mathrm{TI}_O = \mathrm{TI}$ | **Solved over all non-formally-real fields, all char $2$ fields, and all indefinite forms with linear Witt width; OPEN for definite $O(n)$ over ordered fields** | **Lean-verified**: $\mathrm{TI}_O \le_p \mathrm{TI}$ over every field; $\mathrm{TI} \le_p \mathrm{TI}_O$ over every char $2$ field ($n \mapsto 2n+1$), every non-formally-real field of char $\ne 2$ ($n \mapsto 2sn$, with $s=2$ for all odd $\mathbb{F}_q$ and $s \le 4$ for totally imaginary number fields), and all split/indefinite $O(p,q)$ with $\min(p,q) \ge n$. **NEW**: No polynomial reduction of *any* degree $\mathrm{TI} \to \mathrm{TI}_{O(m)}$ exists over any ordered field ($\mathbb{R}, \mathbb{Q}$). | General (non-polynomial) reductions $\mathrm{TI} \to \mathrm{TI}_{O(n)}$ for positive-definite $O(n)$ over ordered fields ($\mathbb{R}, \mathbb{Q}$); $\mathrm{TI}_{SO} \le_p \mathrm{TI}$ in char $\ne 2$ (reduces to sign/$\mathrm{SL}$ frontier). |
| **18** | $\mathrm{TI}_{\mathrm{Sp}} = \mathrm{TI}$ | **COMPLETELY SOLVED (All Fields)** | **Lean-verified**: $\mathrm{TI}_{\mathrm{Sp}} = \mathrm{TI}$ over **every** field $K$ (including $\operatorname{char} K = 2$), via polynomial-size coordinate projections in both directions, for all 5 CGQTZ actions, plus exact transporter-fiber bijection $\mathrm{Trans}_{\mathrm{Sp}}(\iota A, \iota B) \simeq \mathrm{Sym}_n(K)^3 \times \mathrm{Trans}_{\mathrm{GL}}(A, B)$ ($\#\mathrm{TI} \le_p \#\mathrm{TI}_{\mathrm{Sp}}$). | **None.** Completely closed over every field (note $\mathrm{Sp} \le \mathrm{SL}$ automatically). |
| **19** | $\mathrm{TI}_U = \mathrm{TI}$ | **Solved for finite fields with field change ($\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \equiv_p \mathrm{TI}(\mathbb{F}_q)$), fixed-char same-field $\mathbb{F}_{q^2}$, and split $U(n,n)_{L/K} \equiv_p \mathrm{TI}(K)$; OPEN for definite $U(n)$ over $\mathbb{C}/\mathbb{R}$ and uniform-in-$q$ same-field ascent** | **Lean-verified** (hardness/fibers): $\mathrm{TI}(L) \le_p \mathrm{TI}_{U(n,n)}(L/K)$ and exact fiber bijection $\mathrm{Trans}_U(\iota A, \iota B) \simeq \mathrm{Herm}_n(L/K)^3 \times \mathrm{Trans}_{\mathrm{GL}}(A, B)$ over every involutive field. Deterministic uniform $\mathrm{TI}(\mathbb{F}_{q^2}) \le_p \mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q)$ and $\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \equiv_p \mathrm{TI}(\mathbb{F}_q)$. **NEW**: $\mathrm{TI}(L) \le_p \mathrm{TI}_{\mathrm{SU}(n+1,n+1)}(L/K)$ over every involutive field; $\mathrm{TI}_{U(n,n)}(\mathbb{C}) \equiv_p \mathrm{TI}(\mathbb{R})$; no real-polynomial reduction $\mathrm{TI}(\mathbb{C}) \to \mathrm{TI}_{U(m)}(\mathbb{C})$ for definite $U(m)$. | Hardness for definite $U(n)$ over $\mathbb{C}/\mathbb{R}$; uniform-in-$q$ same-field upper reduction $\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$ (proved equivalent to uniform quadratic field ascent $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$); $\mathrm{TI}_{\mathrm{SU}} \le_p \mathrm{TI}$. |
| **20** | General classification under classical group actions | **Unified 4-Tier Classification Established** | **Lean-verified** GL-Levi Section Master Theorem (all 5 actions + mixed triples $G_1 \times G_2 \times G_3$), maximal parabolic $\mathrm{TI}_{P_{(n,n)}} = \mathrm{TI}$, arbitrary bilinear-form families with linear hyperbolic/Witt width, linear-length reductions among all 5 actions for $O$ and $U$, and polynomial-time algorithms for small adjoint factors ($A = O(\log L)$) and torus-dominated isometry groups ($p \ge 3n$). | Definite orthogonal/unitary hardness over $\mathbb{R}/\mathbb{C}/\mathbb{Q}$; intermediate nonabelian Levi dimensions $\omega(\log n / \log q)$ vs $o(n)$; $\mathrm{SL}/SO/\mathrm{SU}$ containment in $\mathrm{TI}$. |
| **21** | Efficient determinant-constrained equivalence for arbitrary stabilizers | **Exact Complexity Classified (Generators Given vs. Raw / Supplied $g_0$)** | **NEW Theorems**: Given $(g_0, \langle h_1, \dots, h_m \rangle)$: (1) over $\mathbb{Q}$, unconditional deterministic $\mathrm{P}$ via GCD-free bases + Smith Normal Form (no factoring!); (2) over $\mathbb{F}_q$, deterministic $\mathrm{P}$ for fixed $q$ or smooth $q-1$, $\mathrm{BQP}$ for all $q$, $\mathrm{P}^{\mathrm{Fact}(q-1)}$ for $d=1$, and **DDH-hard** for growing $q$, $d \ge 2$; (3) exact counting via $|H|/|\Delta(T)|$ (in $\mathrm{P}$ for solvable/arbitrary finite matrix groups at fixed $q$); (4) connected algebraic stabilizers over $\mathbb{C}$ (and positive $\mathbb{R}$) solved in deterministic $\mathrm{P}$ via Lie algebra trace annihilator. Without generators (supplied $g_0$ only): sharp dichotomy from $\mathrm{P}$ / $\mathrm{GI}$-complete ($J^2=0$) to $\mathrm{TI}$-hard ($J^3=0$). | Unrestricted $\mathrm{TI}_{\mathrm{SL}} \le_T \mathrm{TI}$ over fixed $\mathbb{F}_q$ ($q>2$) without stabilizer generators (equivalent to one-mode determinant testing on promised-isomorphic pencils). |

---

## Problem 17: Orthogonal Tensor Isomorphism ($\mathrm{TI}_O = \mathrm{TI}$)

Let $\mathrm{TI}_O(K)$ denote 3-tensor isomorphism under $O(n, K)^{\times 3}$, where $O(n, K) = \{g \in \mathrm{GL}_n(K) : g^T g = I_n\}$ is the isometry group of the standard dot product. More generally, for any bilinear form $\Phi \in M_m(K)$, let $\mathrm{TI}_{\mathrm{Isom}(\Phi)}(K)$ denote 3-tensor isomorphism under $\mathrm{Isom}(\Phi)^{\times 3}$.

### 17.1 Completely Solved and Lean-Verified Regimes

1. **Universal Upper Reduction ($\mathrm{TI}_{\mathrm{Isom}(\Phi)} \le_p \mathrm{TI}$ over every field):**
   For **every** field $K$ (including $\operatorname{char} K = 2$) and **every** family of bilinear forms $\Phi_n$ (including singular, nonsymmetric, and definite forms), $\mathrm{TI}_{\mathrm{Isom}(\Phi)}(K) \le_p \mathrm{TI}(K)$ via constant coordinate projections of polynomial size. The encoding uses identity couplings to tie each transporter to its inverse transpose, placing the input tensor on dual-action blocks so $\Phi_n$ never needs to be inverted, followed by Futorny–Grochow–Sergeichuk partition removal.

2. **Non-Formally-Real Fields of Characteristic $\ne 2$ ($\mathrm{TI}_O(K) = \mathrm{TI}(K)$):**
   Suppose $\operatorname{char} K \ne 2$ and there exists $M \in M_s(K)$ ($s \ge 1$) satisfying $M^T M = -I_s$ (equivalently, $-1$ is a sum of squares in $K$, i.e., $K$ is not formally real). Then the block matrix
   $$Q = \begin{pmatrix} I_{ns} & \tfrac{1}{2} I_{ns} \\ I_n \otimes M & -\tfrac{1}{2}(I_n \otimes M) \end{pmatrix} \in \mathrm{GL}_{2ns}(K)$$
   satisfies $Q^T Q = \begin{pmatrix} 0 & I_{ns} \\ I_{ns} & 0 \end{pmatrix} = H_{ns}$. Conjugating hyperbolic padding by $Q$ yields a **linear many-one reduction** $\mathrm{TI}(K) \le_p \mathrm{TI}_O(K)$ with output side length $2sn$:
   - **Fields with $\sqrt{-1} \in K$** (e.g., $\mathbb{C}$, $\mathbb{F}_q$ with $q \equiv 1 \pmod 4$): $s = 1$, $M = [i]$, output dimension $2n$.
   - **All finite fields $\mathbb{F}_q$ of odd characteristic**: By pigeonhole on squares, $-1 = a^2 + b^2$ has a solution in $\mathbb{F}_q$, giving $s = 2$ and $M = \begin{pmatrix} a & b \\ b & -a \end{pmatrix}$, output dimension $4n$.
   - **Totally imaginary number fields $K$**: By Siegel's theorem (Pfister's level theorem), the level $s(K) \in \{1, 2, 4\}$; taking $M$ as the left-multiplication matrix of $a + bi + cj + dk$ in the Hamilton quaternions with $a^2+b^2+c^2+d^2 = -1$ gives $s \le 4$ and output dimension $\le 8n$.

3. **Characteristic $2$ ($\mathrm{TI}_O(K) = \mathrm{TI}(K)$ over every char $2$ field):**
   Over **any** field $K$ of characteristic $2$, the standard form $I_{2n+1}$ is congruent to $\langle 1 \rangle \perp H_n$ via the explicit invertible basis $u_i = a_i + b_i$, $v_i = b_i + z + \sum_{r > i}(a_r + b_r)$, $w = z + \sum_{r=1}^n (a_r + b_r)$. Consequently, $\mathrm{TI}(K) \le_p \mathrm{TI}_O(K)$ via a linear reduction of output dimension $2n+1$.

4. **Split and Indefinite Orthogonal Groups $O(p, q)$ (Over Every Field Including $\mathbb{R}, \mathbb{Q}$):**
   Whenever a symmetric form has Witt index $r(n) \ge n$ with total dimension $\mathrm{poly}(n)$ (e.g., split $O(n,n)$, $O(n+c, n)$, $O(3n, n)$), the hyperbolic summand $H_n$ admits the GL-Levi lift $g \mapsto \mathrm{diag}(g, g^{-T}, I_{d-2n})$, proving $\mathrm{TI}_{O(p,q)}(K) = \mathrm{TI}(K)$ over **every** field $K$, including $\mathbb{R}$ and $\mathbb{Q}$.

5. **$\mathrm{SO}$ versus $\mathrm{O}$:**
   - In $\operatorname{char} K = 2$, $\det(g)^2 = 1 \implies \det(g) = 1$, so $SO(n, K) = O(n, K)$ and $\mathrm{TI}_{SO} = \mathrm{TI}_O = \mathrm{TI}$.
   - In $\operatorname{char} K \ne 2$, the hyperbolic Levi lift $\mathrm{diag}(g, g^{-T})$ has determinant $\det(g)\det(g)^{-1} = 1$, and for concise $A$, **every** $O(H_n)$-transporter between hyperbolic paddings $\iota(A), \iota(B)$ automatically has determinant $1$ (Lean-verified). Hence $\mathrm{TI}(K) \le_p \mathrm{TI}_{SO(n,n)}(K)$ over every field, and $\mathrm{TI}(K) \le_p \mathrm{TI}_{SO(2sn)}(K)$ over every non-formally-real field. Conversely, $\mathrm{TI}_{SO} \le_p \mathrm{TI}_{\mathrm{SL}}$; whether $\mathrm{TI}_{SO} \le_p \mathrm{TI}$ in char $\ne 2$ is a single-sign ($\{\pm 1\}^3$) special case of the $\mathrm{SL}$ frontier (Problem 21).

### 17.2 New Theorem: Polynomial-Reduction Impossibility Over Ordered Fields

Prior work formalized that no *affine* reduction (or constant coordinate projection) exists from $\mathrm{TI}(K)$ to $\mathrm{TI}_{O}(K)$ over any ordered field $K$. We strengthen this barrier to **arbitrary polynomial reductions of any degree**.

> **Theorem 17.1 (No Polynomial Reduction to Definite $\mathrm{TI}_O$ Over Ordered Fields).**
> *Let $K$ be any ordered field (e.g., $\mathbb{Q}$ or $\mathbb{R}$). For any $n \ge 1$ and $m \ge 1$, there is no polynomial map $f : K^{n^3} \to K^{m^3}$ (of any total degree) such that for all $A, B \in K^{n^3}$,*
> $$A \sim_{\mathrm{GL}_n(K)^3} B \iff f(A) \sim_{O(m, K)^3} f(B).$$

*Proof.* Fix any $A \in K^{n^3}$. For every $t \in K^\times$, the triple $(t I_n, I_n, I_n) \in \mathrm{GL}_n(K)^3$ satisfies $(tI_n, I_n, I_n) \cdot A = tA$, so $A \sim_{\mathrm{GL}} tA$. By correctness of $f$, $f(tA) \sim_O f(A)$ for all $t \in K^\times$. Since $O(m, K)^3$ preserves the Euclidean squared Frobenius norm $\|X\|_F^2 = \sum_{\alpha} X_\alpha^2$, the univariate polynomial
$$P(t) := \|f(tA)\|_F^2 = \sum_{\alpha \in [m]^3} f_\alpha(tA)^2 \in K[t]$$
satisfies $P(t) = \|f(A)\|_F^2$ for all $t \in K^\times$. Because every ordered field is infinite, $P(t)$ is a constant polynomial in $K[t]$. Let $d = \max_{\alpha} \deg_t f_\alpha(tA)$. If $d \ge 1$, the coefficient of $t^{2d}$ in $P(t)$ is $\sum_{\alpha : \deg_t f_\alpha(tA) = d} c_\alpha^2$, where each $c_\alpha \in K^\times$ is the leading coefficient of $f_\alpha(tA)$. In an ordered field, a nonempty sum of squares of nonzero elements is strictly positive, contradicting $\deg P = 0$. Hence $d = 0$, so $f(tA)$ is independent of $t$. Evaluating at $t = 0$ and $t = 1$ gives $f(A) = f(0)$ for every $A \in K^{n^3}$. Taking $A \ne 0$ gives $f(A) = f(0) \implies f(A) \sim_O f(0) \implies A \sim_{\mathrm{GL}} 0$, a contradiction. $\square$

*Remark (Contrast with Algorithmic Behavior).* Over $\mathbb{Q}$ and $\mathbb{R}$, definite $O(n)$ is compact: every orbit is closed, there is no nullcone, and smoothed exact $\mathrm{TI}_{O(n)}(\mathbb{Q})$ is decidable in deterministic bit-polynomial time via Gram-matrix eigenline alignment. Real monomial code equivalence is $\mathrm{GI}$-complete. Thus any reduction $\mathrm{TI}(\mathbb{Q}) \to \mathrm{TI}_O(\mathbb{Q})$ (if one exists at all) must be genuinely non-polynomial (e.g., involving algebraic/rational normalizations with branch cuts or non-uniform discrete encodings).

---

## Problem 18: Symplectic Tensor Isomorphism ($\mathrm{TI}_{\mathrm{Sp}} = \mathrm{TI}$)

**Status: 100% COMPLETELY SOLVED AND LEAN-FORMALIZED OVER EVERY FIELD (INCLUDING CHARACTERISTIC 2).**

> **Theorem 18.1 ($\mathrm{TI}_{\mathrm{Sp}} = \mathrm{TI}$ Over Every Field).**
> *For every field $K$ (of arbitrary characteristic, including $\operatorname{char} K = 2$):*
> 1. $\mathrm{TI}_{\mathrm{Sp}}(K) \le_p \mathrm{TI}(K)$ *via a polynomial-size coordinate projection (no conciseness assumption).*
> 2. $\mathrm{TI}(K) \le_p \mathrm{TI}_{\mathrm{Sp}}(K)$ *via hyperbolic padding $U \hookrightarrow U \oplus U^*$ doubling each side length ($n \mapsto 2n$, output size $8n^3$), with Levi lift $g \mapsto \mathrm{diag}(g, g^{-T}) \in \mathrm{Sp}(2n, K)$ and orbit reflection via intrinsic mode-support covariance (no conciseness assumption).*
> 3. *The same equivalence holds for all five CGQTZ classical-group actions $(P,Q,R)$, $(P,P,Q)$, $(P,P^{-T},Q)$, $(P,P,P^{-T})$, and $(P,P,P)$.*
> 4. *For concise tensors $A, B \in K^{n \times n \times n}$, the padded symplectic transporter set decomposes functorially as*
>    $$\mathrm{Trans}_{\mathrm{Sp}}(\iota A, \iota B) \;\simeq\; \mathrm{Sym}_n(K)^3 \times \mathrm{Trans}_{\mathrm{GL}}(A, B).$$
>    *In particular, over $K = \mathbb{F}_q$, $|\mathrm{Trans}_{\mathrm{Sp}}(\iota A, \iota B)| = q^{3\binom{n+1}{2}} |\mathrm{Trans}_{\mathrm{GL}}(A, B)|$ (in all characteristics, including char $2$), yielding $\#\mathrm{TI}(\mathbb{F}_q) \le_p \#\mathrm{TI}_{\mathrm{Sp}}(\mathbb{F}_q)$.*

Since every symplectic matrix satisfies $\det(g) = 1$, there is no special-symplectic variant, and no characteristic, field, or parity case remains open.

---

## Problem 19: Unitary Tensor Isomorphism ($\mathrm{TI}_U = \mathrm{TI}$)

Let $L/K$ be a field with an involution $\sigma : L \to L$ ($\sigma^2 = \mathrm{id}$, fixed field $K = L^\sigma$). For an $\varepsilon$-Hermitian form $\Phi$ ($\sigma(\Phi)^T = \varepsilon \Phi$), the unitary group is $U(\Phi, \sigma) = \{g \in \mathrm{GL}_m(L) : \sigma(g)^T \Phi g = \Phi\}$. The three primary conventions are:
1. **Finite fields:** $L = \mathbb{F}_{q^2}$, $K = \mathbb{F}_q$, $\sigma(x) = x^q$, standard Hermitian form $I_m$ (unique nondegenerate Hermitian form up to congruence!).
2. **Complex/real:** $L = \mathbb{C}$, $K = \mathbb{R}$, $\sigma(z) = \bar{z}$, with either positive-definite $U(m)$ or indefinite/split $U(p,q)$.
3. **General separable quadratic extensions $L/K$:** split hyperbolic Hermitian form $H_n = \begin{pmatrix} 0 & I_n \\ I_n & 0 \end{pmatrix}$.

### 19.1 Exact Status Across All Field Conventions

1. **Universal Hardness for Hyperbolic Unitary $U(n,n)_{L/K}$ (Lean-Verified):**
   Over **every** field $L$ with involution $\sigma$ and every $\varepsilon \ne 0$, hyperbolic padding $L^n \hookrightarrow L^n \oplus L^n$ with Levi lift $\mathrm{uLift}_\sigma(a) = \mathrm{diag}(a, \sigma(a^{-T})) \in U(\Phi_\varepsilon, \sigma)$ gives $\mathrm{TI}(L) \le_p \mathrm{TI}_{U(\Phi_\varepsilon, \sigma)}(L/K)$. For concise $A$,
   $$\mathrm{Trans}_{U(\Phi_\varepsilon, \sigma)}(\iota A, \iota B) \;\simeq\; \mathrm{Herm}_{\sigma, \varepsilon}(n)^3 \times \mathrm{Trans}_{\mathrm{GL}}(A, B),$$
   where $\mathrm{Herm}_{\sigma, \varepsilon}(n) = \{U \in M_n(L) : \sigma(U)^T = -\varepsilon U\}$ (which collapses to $\{0\}$ whenever $\sigma(\varepsilon)\varepsilon \ne 1$, giving exact bijection $\mathrm{Trans}_U \simeq \mathrm{Trans}_{\mathrm{GL}}$!).

2. **Finite Fields $\mathbb{F}_{q^2}/\mathbb{F}_q$ (Uniform Deterministic Equivalence With Fixed Field):**
   - **Same-field lower reduction ($\mathrm{TI}(\mathbb{F}_{q^2}) \le_p \mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q)$):** Completely solved in **deterministic polynomial bit time uniformly in $q$** (all characteristics, including char $2$), by deterministically constructing $c \in \mathbb{F}_{q^2}$ with $c^{q+1} = -1$ (giving an explicit hyperbolic basis of $I_{2n}$).
   - **Field-change equivalence ($\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \equiv_p \mathrm{TI}(\mathbb{F}_q)$):** Completely solved!
     - $\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_q)$ deterministically and uniformly in $q$ via restriction of scalars to $\mathbb{F}_q$ with the $\mathbb{F}_{q^2}$-generator mark, the $\mathbb{F}_q$-bilinear form $\mathrm{Tr}_{L/K} h$, and the $\mathbb{F}_q$-trilinear form $\mathrm{Tr}_{L/K} T$ (nondegenerate even in char $2$).
     - $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q)$ deterministically given a quadratic presentation of $\mathbb{F}_{q^2}/\mathbb{F}_q$ (and zero-error expected poly-time without one), by marking both the Hermitian form $J$ and the *bilinear* form $J$ on the hyperbolic space, forcing $\sigma(g)^T J g = J = g^T J g \implies \sigma(g) = g$.
   - **Same-field upper reduction ($\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$):**
     - Solved for every **fixed characteristic $p$** (with $p$-dependent output size).
     - Solved **uniformly in $q$** whenever every self-adjoint primitive idempotent of the simultaneous centroid $\mathcal{C}(T) \cap \mathcal{C}(T)^\dagger$ has odd rational component group (via Lang–Steinberg descent on conjugate-dual pairs $(T_e, T_e^\dagger)$).
     - In general, uniform-in-$q$ $\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$ is **equivalent** to uniform quadratic field ascent $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$!

3. **General Separable Quadratic Extensions $L/K$ and Indefinite $\mathbb{C}/\mathbb{R}$:**
   The restriction-of-scalars + trace-pairing upper reduction and the simultaneous Hermitian+bilinear $J$-mark lower reduction work verbatim for **every** separable quadratic extension $L/K$ (including $\mathbb{C}/\mathbb{R}$!). Therefore:
   > **Theorem 19.1 (Split Unitary Equivalence Over Separable Quadratic Extensions).**
   > *For every separable quadratic extension $L/K$ (in particular $\mathbb{C}/\mathbb{R}$ and $\mathbb{F}_{q^2}/\mathbb{F}_q$),*
   > $$\mathrm{TI}(L) \;\le_p\; \mathrm{TI}_{U(n,n)}(L/K) \;\equiv_p\; \mathrm{TI}(K).$$
   > *In particular, $\mathrm{TI}_{U(n,n)}(\mathbb{C}) \equiv_p \mathrm{TI}(\mathbb{R})$.*

4. **Positive-Definite $U(n)$ Over $\mathbb{C}/\mathbb{R}$:**
   - **Upper:** $\mathrm{TI}_{U(n)}(\mathbb{C}) \le_p \mathrm{TI}(\mathbb{C})$ (Lysikov–Walter 2024, via Kempf–Ness and conjugate-dual pairs $(T, T^\dagger)$) and $\mathrm{TI}_{U(n)}(\mathbb{C}) \le_p \mathrm{TI}(\mathbb{R})$ (by restriction of scalars).
   - **Lower (Barrier):** Applying Theorem 17.1 to $t \in \mathbb{R}^\times$ and the Hermitian Frobenius norm $\|X\|_F^2 = \sum |X_\alpha|^2$ proves:
     > **Corollary 19.2.** *There is no real-polynomial map $f : \mathbb{C}^{n^3} \to \mathbb{C}^{m^3}$ (of any degree in $\mathrm{Re}(A), \mathrm{Im}(A)$) reducing $\mathrm{TI}(\mathbb{C})$ or $\mathrm{TI}(\mathbb{R})$ to positive-definite $\mathrm{TI}_{U(m)}(\mathbb{C})$.*

### 19.2 New Theorem: $\mathrm{SU}$ vs $\mathrm{U}$ — Determinant Obstruction and $\mathrm{TI}$-Hardness of $\mathrm{TI}_{\mathrm{SU}}$

A key structural difference between $\mathrm{Sp}$/$O(n,n)$ and $U(n,n)$ is that the unitary Levi lift $\mathrm{uLift}_\sigma(a) = \mathrm{diag}(a, \sigma(a^{-T}))$ does **not** generally have determinant $1$:
$$\det(\mathrm{uLift}_\sigma(a)) = \frac{\det(a)}{\sigma(\det(a))} \in \ker(N_{L/K}) = U(1)_{L/K}.$$
By Hilbert's Theorem 90, this determinant ranges over the entire norm-1 torus $U(1)_{L/K}$, and equals $1$ iff $\det(a) \in K^\times$. Nevertheless, padding by **one additional hyperbolic plane** restores $\mathrm{TI}$-hardness completely:

> **Theorem 19.3 ($\mathrm{TI}$-Hardness of Special Unitary Tensor Isomorphism $\mathrm{TI}_{\mathrm{SU}}$).**
> *For every field $L$ with involution $\sigma$, $\mathrm{TI}(L) \le_p \mathrm{TI}_{\mathrm{SU}(n+1, n+1)}(L/K)$ via a linear coordinate-projection reduction of side length $2n+2$. In particular, over every finite field $\mathbb{F}_{q^2}/\mathbb{F}_q$, $\mathrm{TI}(\mathbb{F}_{q^2}) \le_p \mathrm{TI}_{\mathrm{SU}(2n+2)}(\mathbb{F}_{q^2}/\mathbb{F}_q)$ in deterministic polynomial time.*

*Proof.* Embed $L^n$ into the first $n$ coordinates of the $(n+1)$-dimensional isotropic half of $H_{n+1} = L^{n+1} \oplus L^{n+1}$. Given any $a \in \mathrm{GL}_n(L)$, set $a_{\mathrm{ext}} := \mathrm{diag}(a, \det(a)^{-1}) \in \mathrm{SL}_{n+1}(L)$ and define
$$L_\sigma(a) := \mathrm{diag}\bigl(a_{\mathrm{ext}},\, \sigma(a_{\mathrm{ext}}^{-T})\bigr) = \mathrm{diag}\bigl(a,\, \det(a)^{-1},\, \sigma(a^{-T}),\, \sigma(\det(a))\bigr).$$
Then $\sigma(L_\sigma(a))^T H_{n+1} L_\sigma(a) = H_{n+1}$ (so $L_\sigma(a) \in U(n+1, n+1)$) and $\det(L_\sigma(a)) = \det(a_{\mathrm{ext}})\sigma(\det(a_{\mathrm{ext}}))^{-1} = 1 \cdot 1^{-1} = 1$, so $L_\sigma(a) \in \mathrm{SU}(n+1, n+1)$. On the padded tensor $\iota(A)$ supported in $L^n \oplus \{0\}$, $L_\sigma(a)$ acts as $a$, proving forward preservation. Conversely, any $\mathrm{SU}(n+1, n+1)^3$-transporter is in particular a $\mathrm{GL}_{2n+2}(L)^3$-transporter, so by intrinsic mode-support covariance it maps the active mode supports of $\iota(A)$ onto those of $\iota(B)$ inside $L^n$; restricting and extending on complements recovers a $\mathrm{GL}_n(L)^3$-transporter (without assuming conciseness). Over $\mathbb{F}_{q^2}/\mathbb{F}_q$, transporting $H_{n+1}$ to $I_{2n+2}$ via the deterministic hyperbolic basis of Theorem 1 preserves both $U$ and $\mathrm{SU}$ (since conjugation preserves determinant). $\square$

*(Verified computationally in Python over $\mathbb{C}/\mathbb{R}$ for $n=2,3,4$ and over $\mathbb{F}_{q^2}/\mathbb{F}_q$ for $q = 3, 5, 7$.)*

Conversely, $\mathrm{TI}_{\mathrm{SU}}(L/K)$ imposes the determinant-one constraint $\det_L(g) = 1$ inside $U(1)_{L/K}$, placing its upper bound at the determinant-constrained ($\mathrm{TI}_{\mathrm{SL}}$) frontier.

---

## Problem 20: General Classification of Tensor Isomorphism Complexity Under Classical Group Actions

Synthesizing the GL-Levi Section Master Theorem, the universal form-isometry compiler, the polynomial-reduction norm barrier, and the small-adjoint / torus-unipotent algorithms yields a **unified 4-tier complexity classification** for classical group actions $G_1 \times G_2 \times G_3$ (and all five CGQTZ actions $(P,Q,R), (P,P,Q), (P,P^{-T},Q), (P,P,P^{-T}), (P,P,P)$).

### 20.1 The Master Structural Criterion: GL-Levi Sections

> **Definition (Polynomial-Size GL-Levi Section).** A family of linear groups $G(m) \le \mathrm{GL}_m(K)$ admits a *polynomial-size GL-Levi section* if for every $n \ge 1$ there exists $m = \mathrm{poly}(n)$ and a decomposition $K^m = U_n \oplus U'_n$ with $\dim U_n \ge n$ such that every $g \in \mathrm{GL}(U_n)$ extends to $\mathrm{diag}(g, g') \in G(m)$.

> **Theorem 20.1 (Master Classification of Classical Group Actions).**
> *Let $K$ be a field. Classical group families $G(m) \le \mathrm{GL}_m(K)$ partition into four complexity tiers:*
>
> - **Tier A ($\mathrm{TI}(K)$-Complete, $\mathrm{TI}_G(K) \equiv_p \mathrm{TI}(K)$):** Every family that (i) admits a polynomial-size GL-Levi section and (ii) is defined by bilinear-form or flag/subspace constraints (or separable trace-reducible unitary constraints over $K$). This tier includes:
>   - $\mathrm{GL}_n(K)$ (all fields);
>   - $\mathrm{Sp}_{2n}(K)$ (all fields, including char $2$);
>   - Split orthogonal $O(n,n)$ and indefinite $O(p,q)$ with Witt index $\min(p,q) \ge n$ (all fields, including $\mathbb{R}, \mathbb{Q}$);
>   - Standard orthogonal $O(m, K)$ over **every non-formally-real field** and **every field of char $2$**;
>   - Maximal parabolic $P_{(n,n)}(K)$ and any parabolic $P_{(n_1,\dots,n_r)}$ with $\max_i n_i \ge n$ (all fields);
>   - Arbitrary bilinear-form isometry groups $\mathrm{Isom}(B_a(n) \oplus W(n))$ and $\mathrm{Isom}(D \otimes C \oplus W)$ with linear hyperbolic/Witt width (including nonsymmetric and singular forms, all fields);
>   - Split unitary $U(n,n)_{L/K}$ over the fixed field $K$ for every separable quadratic extension $L/K$ (in particular $U(m, q^2) \equiv_p \mathrm{TI}(\mathbb{F}_q)$ uniformly, and $U(n,n)(\mathbb{C}) \equiv_p \mathrm{TI}(\mathbb{R})$);
>   - **All mixed-group triples** $G_1 \times G_2 \times G_3$ drawn from Tier A (since GL-Levi sections act independently per mode, and the form/flag compiler handles distinct constraints per mode).
>
> - **Tier B (Determinant-Constrained Frontier, $\mathrm{TI}(K) \le_p \mathrm{TI}_G(K) \le_p \mathrm{TI}_{\mathrm{SL}}(K)$ or Norm-1 Frontier):** Groups admitting a GL-Levi section (hence $\mathrm{TI}$-hard) but imposing a determinant-one constraint not enforced by bilinear forms alone:
>   - $\mathrm{SL}_n(K)$ for $|K| > 2$ (trivial over $\mathbb{F}_2$);
>   - $SO(n,n)$ and non-formally-real $SO(m, K)$ in $\operatorname{char} K \ne 2$ (single $\pm 1$ sign character per mode; collapses to Tier A in char $2$);
>   - $\mathrm{SU}(n+1,n+1)_{L/K}$ and $\mathrm{SU}(2n+2, q^2)$ (norm-1 determinant constraint $\det_L(g) = 1$ in $U(1)_{L/K}$);
>   - **Mixed triples** with at least one $\mathrm{SL}$ factor (e.g., $\mathrm{SL}_n \times \mathrm{GL}_n \times \mathrm{GL}_n$): over fixed $\mathbb{F}_q$ ($q > 2$), testing a single mode's determinant is Turing-equivalent to full $\mathrm{TI}_{\mathrm{SL}}$.
>
> - **Tier C (Compact / Definite Groups: Contained in $\mathrm{TI}$, Polynomial-Reduction Barrier):**
>   - Positive-definite $O(n)$ and $SO(n)$ over ordered fields ($\mathbb{R}, \mathbb{Q}$);
>   - Positive-definite $U(n)$ and $\mathrm{SU}(n)$ over $\mathbb{C}/\mathbb{R}$.
>   - All lie in $\mathrm{TI}$ (via form compiler for $O$, Lysikov–Walter / realification for $U$), admit **no polynomial reduction** from $\mathrm{TI}$ (Theorem 17.1 & Corollary 19.2), and are in deterministic $\mathrm{P}$ under smoothed exact perturbations.
>
> - **Tier D (Tractable / Polynomial-Time Isometry Groups, $\mathrm{TI}_G \in \mathrm{P}$):**
>   - Arbitrary ordered bilinear-form tuples $\mathbf{B}$ over fixed odd $\mathbb{F}_q$ whose swap-adjoint algebra $E(\mathbf{B})$ has largest simple factor dimension $A = O(\log L)$: deterministic time $q^{O(A)}\mathrm{poly}(L)$ (returns witness + stabilizer generators + exact determinant profile).
>   - Nondegenerate bilinear forms $B$ over $\mathbb{F}_q$ with $p \ge 3n$ whose asymmetry $\sigma = B^{-1}B^T$ has every Jordan block size occurring at most once per eigenvalue (so the reductive Levi factor is a torus $D$ of arbitrary dimension up to $n/2$, or more generally has nonabelian part of dimension $O(\log n / \log q)$): solvable in polynomial time via $D$-equivariant canonical forms for $D \ltimes U$.

**Action-Equivalence Note:** For standard $O(n)$ (every field) and standard $U(n)$ ($\mathbb{C}/\mathbb{R}$ and $\mathbb{F}_{q^2}/\mathbb{F}_q$), all five CGQTZ actions are mutually equivalent via **linear-length** ($O(n_1+n_2+n_3)$) constant-free projections, completely resolving the classical-group linear-length question.

**Remaining Open Gaps in Problem 20:**
1. Whether definite $\mathrm{TI}_O(\mathbb{R}/\mathbb{Q})$ or definite $\mathrm{TI}_U(\mathbb{C})$ is $\mathrm{TI}$-hard under non-polynomial reductions, $\mathrm{GI}$-complete, or intermediate.
2. Intermediate nonabelian Levi dimensions $\omega(\log n / \log q) \ll \dim(L_{\mathrm{ss}}) \ll n$ (e.g., Witt index $\Theta(\log^2 n)$ or $\Theta(n^\varepsilon)$).
3. Containment of Tier B ($\mathrm{SL}, SO, \mathrm{SU}$) in $\mathrm{TI}$.

---

## Problem 21: Efficient Determinant-Constrained Equivalence for Arbitrary Stabilizers

Let $T, T' \in K^{n_1 \times \cdots \times n_d}$ be $d$-way tensors under $G = \mathrm{GL}_{n_1}(K) \times \cdots \times \mathrm{GL}_{n_d}(K)$, with determinant homomorphism $\mathbf{det}: G \to (K^\times)^d$. Given a $\mathrm{GL}$-transporter $g_0 \in \mathrm{Trans}_G(T, T')$, the realized determinant set is the coset
$$\mathbf{det}(\mathrm{Trans}_G(T, T')) = \mathbf{det}(g_0) \cdot \Delta(T), \qquad \Delta(T) := \mathbf{det}(\mathrm{Aut}_G(T)) \le (K^\times)^d.$$
Thus a transporter $g \in \mathrm{Trans}_G(T, T')$ with prescribed determinant $\mathbf{det}(g) = \mathbf{c} \in (K^\times)^d$ (in particular $\mathbf{c} = (1,\dots,1)$ for $\mathrm{SL}$) exists if and only if
$$\mathbf{b} := \mathbf{det}(g_0)^{-1} \mathbf{c} \in \Delta(T).$$
For finite $H = \mathrm{Aut}_G(T)$, every fiber of $\mathbf{det}|_H$ has identical cardinality $|H_{\mathrm{SL}}| = |H| / |\Delta(T)|$, so for any subgroup $\Lambda \le (K^\times)^d$:
$$|\{g \in \mathrm{Trans}_G(T, T') : \mathbf{det}(g) \in \mathbf{c}\Lambda\}| = \mathbf{1}[\mathbf{b} \in \Delta(T)\Lambda] \cdot |\Delta(T) \cap \Lambda| \cdot \frac{|H|}{|\Delta(T)|}.$$

We establish the **exact computational complexity** of this problem across all four stabilizer-presentation regimes.

### 21.1 Arbitrary Finite Matrix Group Stabilizers Over $\mathbb{F}_q$ (Generators Given)

Suppose we are given $g_0 \in G(\mathbb{F}_q)$ and arbitrary generators $S = \{h_1, \dots, h_m\}$ of $H = \mathrm{Aut}_G(T)$ (abelian, solvable, or non-solvable). Because $\mathbf{det}$ factors through $H / [H, H]$, membership in $\Delta(T) = \langle \mathbf{det}(h_1), \dots, \mathbf{det}(h_m) \rangle \le (\mathbb{F}_q^\times)^d$ is an abelian subgroup membership problem independent of the nonabelian structure of $H$.

> **Theorem 21.1 (Exact Complexity for Arbitrary Finite-Field Stabilizers Given Generators).**
> 1. **Fixed $q$ or $B$-smooth $q-1$ ($B = \mathrm{poly}(\log q)$):** Deciding $\mathbf{b} \in \Delta(T)$, computing $|\Delta(T)|$, and constructing an explicit witness $h = \prod_{j=1}^m h_j^{x_j} \in H$ ($0 \le x_j < q-1$) with $\mathbf{det}(g_0 h) = \mathbf{c}$ are all in **deterministic polynomial time** $\mathrm{poly}(d, m, \sum n_i, B, \log q)$.
>    *Method:* Compute discrete logarithms $\mathbf{v}_j = (\log_\gamma \det h_{j,i})_{i=1}^d$ and $\mathbf{w} = (\log_\gamma b_i)_{i=1}^d$ (via Pohlig–Hellman), then apply Kannan–Bachem/Storjohann Smith Normal Form to $[V \mid (q-1)I_d] \in \mathbb{Z}^{d \times (m+d)}$. The invariant factors $s_1, \dots, s_d \mid (q-1)$ give $|\Delta(T)| = \prod_{i=1}^d \frac{q-1}{s_i}$, exact solvability, and an explicit exponent vector $\mathbf{x}$.
> 2. **Arbitrary growing $q$ (binary input):**
>    - **Quantum:** In $\mathrm{BQP}$ (via Shor's discrete logarithm + SNF).
>    - **Single-mode constraint ($d = 1$):** In deterministic $\mathrm{P}^{\mathrm{Fact}(q-1)}$ with **no discrete logarithms**: in the cyclic group $\mathbb{F}_q^\times$, $|\Delta| = \mathrm{lcm}_j \mathrm{ord}(a_j)$ is computable from the factorization of $q-1$, and $b \in \Delta \iff b^{|\Delta|} = 1$.
>    - **Multi-mode constraint ($d \ge 2$):** **DDH-hard** (strictly equivalent to multi-coordinate DDH / subgroup membership in $(\mathbb{F}_q^\times)^d$): given a DDH instance $(g, g^a, g^b, g^c)$ in a prime-order subgroup $G_r \le \mathbb{F}_q^\times$, $(g^b, g^c) \in \langle (g, g^a) \rangle \iff c \equiv ab \pmod r$.
> 3. **Exact Counting $|H_{\mathrm{SL}}| = |H| / |\Delta(T)|$:**
>    - For **solvable** matrix groups $H \le \mathrm{GL}_N(\mathbb{F}_q)$ over fixed $q$: **deterministic polynomial time** (computing $|H|$ via Luks's solvable matrix group algorithm and $|\Delta(T)|$ via SNF).
>    - For **arbitrary** matrix groups $H \le \mathrm{GL}_N(\mathbb{F}_q)$ over fixed $q$: **Las Vegas randomized polynomial time** (computing $|H|$ via Babai–Beals–Seress matrix group recognition, and $|\Delta(T)|$ via SNF); in $\mathrm{BQP}$ for arbitrary growing $q$.

*(Verified in Python over $\mathbb{F}_{11}$ against brute-force BFS: exact $|\Delta(T)|$, exact witness $\mathbf{x}$, and exact YES/NO classification.)*

### 21.2 Finitely Generated Stabilizers Over $\mathbb{Q}$ (Unconditional Deterministic Polynomial Time — No Factoring!)

In sharp contrast to the DDH barrier over growing $\mathbb{F}_q$, over $\mathbb{Q}$ the problem is **unconditionally in deterministic polynomial time** without integer factorization:

> **Theorem 21.2 (Unconditional Polynomial-Time Determinant Equivalence Over $\mathbb{Q}$).**
> *Given $g_0 \in G(\mathbb{Q})$, a target $\mathbf{c} \in (\mathbb{Q}^\times)^d$, and generators $h_1, \dots, h_m$ of any finitely generated subgroup $H \le \mathrm{Aut}_G(T)$, deciding whether $\mathbf{b} = \mathbf{det}(g_0)^{-1}\mathbf{c} \in \mathbf{det}(H)$ and computing an integer exponent vector $\mathbf{x} \in \mathbb{Z}^m$ with $\prod_{j=1}^m \mathbf{det}(h_j)^{x_j} = \mathbf{b}$ is in **unconditional deterministic polynomial time**.*

*Proof.* Compute $\mathbf{a}_j = \mathbf{det}(h_j) \in (\mathbb{Q}^\times)^d$ and $\mathbf{b} \in (\mathbb{Q}^\times)^d$ in exact rational arithmetic (polynomial bit length via Bareiss/modular determinant). Collect all positive numerators and denominators of all entries $a_{j,i}, b_i$ into a list of positive integers. Using the Bach–Driscoll–Shallit (1993) algorithm, compute in deterministic polynomial time a **coprime base (GCD-free basis)** $B = \{q_1, \dots, q_r\} \subseteq \mathbb{Z}_{>1}$ of pairwise coprime integers together with exact exponent vectors $e_{j,i,k}, e_{\mathbf{b},i,k} \in \mathbb{Z}$ such that
$$|a_{j,i}| = \prod_{k=1}^r q_k^{e_{j,i,k}}, \qquad |b_i| = \prod_{k=1}^r q_k^{e_{\mathbf{b},i,k}},$$
and sign bits $s_{j,i}, s_{\mathbf{b},i} \in \{0, 1\}$. Because $q_1, \dots, q_r$ are pairwise coprime, $\langle -1, q_1, \dots, q_r \rangle \cong (\mathbb{Z}/2\mathbb{Z}) \times \mathbb{Z}^r$. Hence $\prod_j \mathbf{a}_j^{x_j} = \mathbf{b}$ holds in $(\mathbb{Q}^\times)^d$ if and only if there exist $\mathbf{x} \in \mathbb{Z}^m$ and slack variables $\mathbf{y} \in \mathbb{Z}^d$ solving the exact linear Diophantine system
$$\begin{pmatrix} E & 0 \\ S & 2I_d \end{pmatrix} \begin{pmatrix} \mathbf{x} \\ \mathbf{y} \end{pmatrix} = \begin{pmatrix} \mathbf{e}_{\mathbf{b}} \\ \mathbf{s}_{\mathbf{b}} \end{pmatrix}$$
over $\mathbb{Z}$. Solving via Smith Normal Form (Kannan–Bachem / Storjohann) decides existence and outputs $\mathbf{x} \in \mathbb{Z}^m$ in deterministic polynomial time. $\square$

*(Verified in Python on composite rational triples with signs, confirming exact coprime base, YES witness recovery, and NO rejection.)*

### 21.3 Connected Algebraic Stabilizers $H^0$ via Lie Algebras Over $\mathbb{C}$, $\mathbb{R}$, $\mathbb{Q}$, and $\mathbb{F}_q$

When $H = \mathrm{Aut}_G(T)$ is an algebraic group not given by explicit generators, its Lie algebra
$$\mathfrak{h} = \mathrm{Lie}(\mathrm{Aut}_G(T)) = \left\{(X_1, \dots, X_d) \in \bigoplus_{i=1}^d \mathfrak{gl}_{n_i}(K) : \sum_{i=1}^d X_i^{(i)} \cdot T = 0\right\}$$
is computable in deterministic polynomial time by linear algebra. The differential of $\mathbf{det}$ at the identity is the trace map $d\mathbf{det}_I(X_1, \dots, X_d) = (\operatorname{tr}(X_1), \dots, \operatorname{tr}(X_d))$.

> **Theorem 21.3 (Determinant Image of Connected Algebraic Stabilizers).**
> *Let $T_\Delta := \overline{\mathbf{det}(H^0)} \le \mathbb{G}_m^d$ be the image subtorus.*
> 1. **Over $\mathbb{C}$ (any algebraically closed field of char $0$):** $\mathbf{det}(H^0(\mathbb{C})) = T_\Delta(\mathbb{C})$ is **completely determined in deterministic polynomial time** from $\mathfrak{h}$ alone. Specifically, compute an integer basis $\{\mathbf{m}^{(1)}, \dots, \mathbf{m}^{(k)}\}$ of the annihilator lattice
>    $$X^*(T_\Delta^\perp) = \left\{\mathbf{m} \in \mathbb{Z}^d : \sum_{i=1}^d m_i \operatorname{tr}(X_i) = 0 \;\;\forall (X_1,\dots,X_d) \in \mathfrak{h}\right\};$$
>    then $\mathbf{b} \in \mathbf{det}(H^0(\mathbb{C})) \iff \prod_{i=1}^d b_i^{m_i^{(r)}} = 1$ for all $r = 1, \dots, k$.
> 2. **Over $\mathbb{R}$:** Since $\det(\exp X) = e^{\operatorname{tr} X}$, $\exp(\mathfrak{h}(\mathbb{R})) \subseteq H^0(\mathbb{R})$ maps onto the identity component $T_\Delta(\mathbb{R})^0 = T_\Delta(\mathbb{R}) \cap (\mathbb{R}_{>0})^d$. Thus membership in $\mathbf{det}(H^0(\mathbb{R}))$ for positive determinant tuples is also in **deterministic polynomial time** (with at most $2^d$ sign cosets remaining in $T_\Delta(\mathbb{R}) / T_\Delta(\mathbb{R})^0$).
> 3. **Over $\mathbb{Q}$:** The annihilator condition $\prod_i b_i^{m_i} = 1$ is necessary, but **not** sufficient in general: $\mathbf{det}(H^0(\mathbb{Q}))$ can have infinite index in $T_\Delta(\mathbb{Q})$ (e.g., for a $2\times 2\times 2$ GHZ tensor, $T_\Delta = \{(\alpha,\beta,(\alpha\beta)^{-1})\}$, while the scalar torus yields only squares $\{(\lambda^2, \mu^2, (\lambda\mu)^{-2})\}$).
> 4. **Over $\mathbb{F}_q$ (characteristic $p$):**
>    - **$p$-Transparency:** Since $|\mathbb{F}_q^\times| = q - 1$ is coprime to $p$, every $p$-element (the entire unipotent radical $R_u(H)$ and all transvections) lies in $\ker(\mathbf{det})$. Thus $\Delta(T)$ depends only on the reductive quotient (maximal tori + component group $\pi_0(H)$).
>    - **Lang's Theorem:** If $K_0 = \ker(\mathbf{det}|_{H^0})$ is connected, then $H^0(\mathbb{F}_q) \to T_\Delta(\mathbb{F}_q)$ is surjective; otherwise its cokernel injects into $H^1(\mathbb{F}_q, \pi_0(K_0))$.

*(Verified in Python: for the $2\times 2\times 2$ GHZ tensor, $\dim \mathfrak{h} = 4$, $\operatorname{rank}(d\mathbf{det}_I) = 2$, $X^*(T_\Delta^\perp) = \mathbb{Z}(1,1,1)$; for the unstable $2\times 2\times 2$ W-state, $\dim \mathfrak{h} = 5$, $\operatorname{rank}(d\mathbf{det}_I) = 3$, $X^*(T_\Delta^\perp) = 0$.)*

### 21.4 Raw / Supplied-$g_0$ Regime (Without Stabilizer Generators)

When $g_0$ is supplied but generators of $\mathrm{Aut}_G(T)$ are **not** given, the problem exhibits a sharp complexity phase transition controlled by the radical nilpotency index and algebraic structure:
- **Hardness:**
  - **Cube-zero radicals ($J^3 = 0$):** Over every fixed $\mathbb{F}_q$ ($q > 2$), supplied determinant-one correction is **$\mathrm{TI}$-hard** on centrally indecomposable unital multiplication tensors.
  - **Finite local rings:** Over every fixed finite commutative local ring with nontrivial unit group (including $\mathbb{F}_2[\varepsilon]/(\varepsilon^2)$), $\mathrm{TI}$ reduces to supplied determinant-one correction.
  - **Square-zero radicals ($J^2 = 0$):** With supplied $g_0$, determinant-one correction is in **$\mathrm{P}$** in fixed even characteristic and **$\mathrm{GI}$-complete** (under Turing reductions) in fixed odd characteristic.
  - **One-mode equivalence:** Over fixed $\mathbb{F}_q$ ($q > 2$), unrestricted $\mathrm{TI}_{\mathrm{SL}} \le_T \mathrm{TI}$ is equivalent to testing a **single mode's determinant** on promised-isomorphic concise pencils (with finite symmetry modulo scalars).
- **Tractable / $\mathrm{TI}$-Reducible Families (Without Generators):**
  - Small swap-adjoint factors $A = O(\log L)$ (deterministic $\mathrm{P}$ computes $g_0$ and stabilizer generators);
  - Complete rank-frame data with semisimple label algebra $L_A$ of logarithmic simple-factor dimension, or commutative étale $L_A$ with a logarithmic leg (deterministic $\mathrm{P}^{\mathrm{TI}}$);
  - Self-dual surviving simple constituents in characteristic $2$ (deterministic $\mathrm{P}^{\mathrm{TI}}$);
  - Unrestricted equal-characteristic binary local algebras $R$ over $\mathbb{F}_2$ (two-way equivalence $\mathrm{TI}_{\mathrm{SL}}(R) \equiv_p \mathrm{TI}(\mathbb{F}_2)$).

---

## Summary of Remaining Open Frontier (Tier 3)

1. **Definite $O(n)$ over $\mathbb{R}/\mathbb{Q}$ and definite $U(n)$ over $\mathbb{C}/\mathbb{R}$:** Closed against all polynomial reductions (Theorem 17.1 & Corollary 19.2); whether non-polynomial reductions from $\mathrm{TI}$ exist or whether these problems are strictly easier (e.g., $\mathrm{GI}$-like or intermediate) remains open.
2. **Uniform-in-$q$ same-field $\mathrm{TI}_U(\mathbb{F}_{q^2}/\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$:** Proved equivalent to uniform quadratic field ascent $\mathrm{TI}(\mathbb{F}_q) \le_p \mathrm{TI}(\mathbb{F}_{q^2})$.
3. **Intermediate nonabelian Levi dimensions in $\mathrm{Isom}(B)$:** Closing the gap between $O(\log n / \log q)$ (in $\mathrm{P}$) and $\Omega(n)$ ($\mathrm{TI}$-complete).
4. **Unrestricted $\mathrm{TI}_{\mathrm{SL}} \le_T \mathrm{TI}$ (and $\mathrm{TI}_{SO}, \mathrm{TI}_{\mathrm{SU}} \le_T \mathrm{TI}$) without stabilizer generators:** Reduced to single-mode determinant testing on balanced cubes with finite symmetry modulo scalars.

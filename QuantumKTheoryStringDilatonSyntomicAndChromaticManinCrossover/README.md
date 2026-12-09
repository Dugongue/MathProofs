# Permutation-Equivariant Quantum $K$-Theory, Mod-$(p,v_1)$ Syntomic and Chromatic Height-$1$ Computability, and Finite-Alphabet Manin Box Resolving Complexity

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00866`. No formal verification and no computation-as-proof are used.

> **Provenance note on external inputs.**
> - `arXiv:2612.09614` (K. Amini, Y.-C. Chou, L. Herr, Y.-P. Lee, *"Permutation-equivariant String and Dilaton equations in quantum K-theory"*) is a refereed-track preprint proving completely permutation-equivariant String and Dilaton equations in quantum $K$-theory for all genera.
> - `arXiv:2612.08918` (D. Schrimpel, *"The mod $(p,v_1)$ syntomic cohomology of $ku$"*) is a refereed-track preprint computing the mod $(p,v_1)$ syntomic cohomology of $ku$ at all odd primes $p \ge 3$, proving $E_2$-collapse of the motivic spectral sequence converging to $V(1)_*\mathrm{TC}(ku)$, and determining $V(1)_* K(ku_3^\wedge)$ at the previously unresolved prime $p = 3$.
> - `arXiv:2612.13530` (E. C. Peterson, P. VanKoughnett, *"$H^* M_1^1$ via Devinatz-Hopkins"*) is a refereed-track preprint reproducing the complete calculation of $H^* M_1^1$ via Devinatz–Hopkins's analysis of the Morava stabilizer group's crystalline representation.
> - `hexagon:2612.00866` (Q. Peng, P. Wu, *"The metric dimension of Hamming graphs with growing alphabets"*) is an unaudited preprint. Every result depending on it is explicitly labelled **Conditional on `hexagon:2612.00866`** via the named black-box hypothesis `(H-HammingMD)`.
> - We use the established Diophantine undecidability theorems for $\mathbb{Q}$ (`arXiv:2611.16130`, Bhargava–Burungale) and for totally real number fields (`arXiv:2612.08971`), together with the $K_2$ computability and supersingular Brauer–Manin blindness results of `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` (modulo `arXiv:2612.06070` and `arXiv:2612.13266`) and the coordinate-pinning framework of `InterleavedCodesQAC0ForcingAndBilinearManinCrossover`.

---

## Overview

This package establishes three crossovers linking recent advances in quantum $K$-theory, chromatic/syntomic homotopy theory, and Hamming-graph metric dimension to the structural complexity and computability hierarchies of the Manin programme:

1. **Permutation-equivariant String and Dilaton equations (`arXiv:2612.09614`) vs. the Kontsevich–Manin enumerative-to-arithmetic counting hierarchy (Part I):**
   - Unconditionally, we prove an exact **normal-form and dynamic-programming elimination theorem** for $S_n$-equivariant String–Dilaton correlator algebras, together with a **Schur–Weyl exponential-to-polynomial state-space compression theorem** showing that full $S_n$-permutation equivariance reduces the $n$-point insertion space on a target $X$ of $K$-theory rank $r$ from $r^n$ (ordered) and $p(n) = e^{\Theta(\sqrt{n})}$ (unrestricted $R(S_n)$) down to $\binom{n+r-1}{r-1} = \Theta(n^{r-1})$ (and $p_{\le r}(n) = \Theta(n^{r-1})$ irreducible $S_n$-types), with exact termination on the unstable-range boundary.
   - Combining this with Amini–Chou–Herr–Lee (`arXiv:2612.09614`) and classical genus-$0$ toric/Fano $J$-function reconstruction separates the **enumerative $K$-theoretic curve-counting tier** (effective / polynomial-time elimination in the number of String/Dilaton insertions) from both **finite-field projective point counting** (`#P`-complete over $\mathbb{F}_2$ via explicit degree-$\le 2$ projective intersections, unconditionally proved here) and **global rational-point existence** ($\Sigma^0_1$-complete over $\mathbb{Q}$ via `arXiv:2611.16130`).
2. **Mod-$(p,v_1)$ syntomic cohomology of $ku$ (`arXiv:2612.08918`) and $H^* M_1^1$ via Devinatz–Hopkins (`arXiv:2612.13530`) vs. chromatic height-$1$ computability and non-abelian $\pi_1$ blindness (Part II):**
   - Unconditionally, we prove that $E_2$-collapse of any bounded-filtration spectral sequence of finite-dimensional $\mathbb{F}_p$-vector spaces eliminates all extension-dimension ambiguity ($\dim_{\mathbb{F}_p} A_n = \sum_{t-s=n} \dim_{\mathbb{F}_p} E_2^{s,t}$). Applying this to Schrimpel (`arXiv:2612.08918`) and Peterson–VanKoughnett (`arXiv:2612.13530`) yields **uniform all-odd-prime effective computability** of $\dim_{\mathbb{F}_p} V(1)_n K(ku_p^\wedge)$ (closing the $p = 3$ gap) and $\dim_{\mathbb{F}_p} H^s(M_1^1)_t$, extending the computable $K$-theoretic floor of `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` (where $|K_2(\mathcal{O}_F)|$ is computable across totally real fields) to chromatic height $1$ and its height-$2$ redshift image.
   - Contrasting with this computable chromatic floor, we prove unconditionally via Baumslag–Dyer–Heller acyclic embeddings and suspension contractibility that there exist finitely presented groups $\Gamma$ with **$\Sigma^0_1$-complete word problem** whose classifying spaces $B\Gamma$ satisfy $\Sigma^\infty_+ B\Gamma \simeq \mathbb{S}$, rendering **every** generalized (co)homology theory — including $ku$, $K(1)$, $BP$, and all height-$1$ chromatic invariants — completely blind to $\pi_1(B\Gamma)$, alongside mod-$p$ Brauer–Manin blindness on $E \times E$ and $\Sigma^0_1$-complete rational-point existence.
3. **Metric dimension of growing-alphabet Hamming graphs (`hexagon:2612.00866`) vs. unique-witness pinning in finite-alphabet Manin boxes (Part III):**
   - Unconditionally, we establish the exact equivalence between Hamming-distance unique-witness signatures on a $d$-dimensional finite-alphabet box $B(a_1, \dots, a_d) = \prod_{i=1}^d \{0, \dots, a_i - 1\}$ and resolving sets of $K_{a_1} \square \cdots \square K_{a_d}$, and prove the sharp **dominant-alphabet pigeonhole lower bound** $\beta \ge A - 1$ ($A = \max_i a_i$) alongside the elementary constructive upper bound $\beta \le \sum_{i=1}^d (a_i - 1) + \mathbf{1}[\min_i a_i = 2]$.
   - Conditionally on `(H-HammingMD)` (`hexagon:2612.00866`), we deduce (i) an **exact dominant-coordinate collapse phase transition** at $A = 2v + 1$ for $4$-variable boxes (where $\beta = A - 1$ matches the unconditional lower bound with zero multi-coordinate overhead), (ii) the balanced $4$-variable box law $\beta(H(4, a)) = \frac{32}{19} a + O(1)$, and (iii) **super-exponential saturation of the $2a$ barrier** ($2 - c_d = d^{-\Theta(d)}$) for fixed-$d$ growing-alphabet boxes, sharply contrasting non-adaptive Hamming-distance resolving with direct coordinate pinning (`InterleavedCodesQAC0ForcingAndBilinearManinCrossover`).

---

## Results Table

| # | Statement | Status / Provenance |
|---|---|---|
| **Theorem 1** | **String–Dilaton normal-form elimination & 3-tier enumerative-vs.-arithmetic separation:** (a) Any strictly degree-lowering $S_n$-equivariant String–Dilaton reduction system eliminates $m$ String/Dilaton insertions in $O(m^2 \cdot (r(D+1))^{n_0} \cdot (n+D))$ dynamic-programming steps over the reduced base table; (b) modulo `arXiv:2612.09614`, all-genus permutation-equivariant String/Dilaton descendants are effectively reducible to reduced correlators (and computable in genus $0$ on $\mathbb{P}^r$ and smooth toric Fano targets); (c) projective $\mathbb{F}_2$-point counting on explicit degree-$\le 2$ projective intersections is `#P`-complete and affine/quasi-projective $\mathbb{Q}$-point existence is $\Sigma^0_1$-complete. | (a) & (c) **Unconditional** (using `arXiv:2611.16130` for $\mathbb{Q}$); (b) **Unconditional modulo `arXiv:2612.09614`** |
| **Theorem 2** | **Schur–Weyl $S_n$-equivariant state-space compression & unstable-range boundary:** For a smooth projective target $X$ with $\mathrm{rank}\,K^0(X) = r$, complete $S_n$-equivariance compresses the $n$-point insertion space from $r^n$ (ordered) and $p(n) = e^{\Theta(\sqrt{n})}$ (full $R(S_n)$) to $\binom{n+r-1}{r-1} = \Theta(n^{r-1})$ (and $p_{\le r}(n) = \Theta(n^{r-1})$ Schur–Weyl irreducibles), while String–Dilaton reduction terminates exactly at the unstable-range boundary $(0,3,0)$, $(1,1,0)$, $(g \ge 2, 0, 0)$, or $(g, 0, \beta \neq 0)$. | **Unconditional** |
| **Theorem 3** | **Spectral-sequence collapse computability & uniform height-$1$/redshift computability:** (a) $E_2$-collapse of any bounded-filtration spectral sequence of finite-dimensional $\mathbb{F}_p$-vector spaces determines $\dim_{\mathbb{F}_p} A_n = \sum_{t-s=n} \dim_{\mathbb{F}_p} E_2^{s,t}$ with zero extension ambiguity; (b) modulo `arXiv:2612.08918`, $\dim_{\mathbb{F}_p} V(1)_n \mathrm{TC}(ku)$ and $\dim_{\mathbb{F}_p} V(1)_n K(ku_p^\wedge)$ are uniformly effectively computable for all odd primes $p \ge 3$ (including $p = 3$); (c) modulo `arXiv:2612.13530`, $\dim_{\mathbb{F}_p} H^s(M_1^1)_t$ is finite and effectively computable for all $(p, s, t)$. | (a) **Unconditional**; (b) **Unconditional modulo `arXiv:2612.08918`**; (c) **Unconditional modulo `arXiv:2612.13530`** |
| **Theorem 4** | **Chromatic-computable floor vs. stable-homotopy blindness to non-abelian $\pi_1$ & arithmetic undecidability:** There exists a finitely presented acyclic group $\Gamma$ whose word problem is $\Sigma^0_1$-complete yet whose classifying space satisfies $\Sigma^\infty_+ B\Gamma \simeq \mathbb{S}$, so **every** generalized (co)homology theory (in particular $ku$, $K(1)$, $BP$, and all chromatic height-$1$ invariants) is completely blind to $\Gamma$ and identical to that of a point; this sits in a strict three-tier obstruction hierarchy above the computable height-$0$/height-$1$ $K$-theoretic floor and mod-$p$ Brauer–Manin blindness on $E \times E$. | **Unconditional** (using Baumslag–Dyer–Heller 1980 and Novikov–Boone; cross-referenced with `arXiv:2612.06070`, `arXiv:2612.13266`, `arXiv:2611.16130`, `arXiv:2612.08971`) |
| **Theorem 5** | **Finite-alphabet Manin box resolving dictionary & unconditional bounds:** Resolving sets of $K_{a_1} \square \cdots \square K_{a_d}$ are in exact bijection with non-adaptive Hamming-distance unique-witness signatures on $B(a_1, \dots, a_d)$ (bounding every subvariety $\mathcal{S} \subseteq B(a_1, \dots, a_d)$), and satisfy $A - 1 \le \beta(K_{a_1} \square \cdots \square K_{a_d}) \le \sum_{i=1}^d (a_i - 1) + \mathbf{1}[\min_i a_i = 2]$ where $A = \max_i a_i$, strictly improving the information-theoretic bound $(\sum \log a_i)/\log(d+1)$ from logarithmic to linear in $A$. | **Unconditional** |
| **Theorem 6** | **Dominant-alphabet collapse, $4$-box piecewise-linear law, and super-exponential saturation of the $2a$ wall:** On $4$-variable boxes $B(a_1, a_2, a_3, a_4)$, Hamming-distance unique-witness complexity collapses sharply to the unconditional floor $\beta = A - 1$ for $A \ge 2v + 1$ (with strict jump possible at $A = 2v$), obeys $\beta = \Phi_4(a_1,a_2,a_3,a_4) + E$ ($E \in [-11, 16)$) with diagonal rate $\frac{32}{19} a$, and for every fixed $d \ge 2$ satisfies $\beta(H(d,a))/a \to c_d < 2$ with $2 - c_d = d^{-\Theta(d)}$ and $126/71 \le c_5 \le 228/125$. | **Conditional on `hexagon:2612.00866`** (`(H-HammingMD)`) |

---

## Named Conditional Hypothesis

We isolate the single black-box claim imported from the unaudited Hexagon preprint:

- **`(H-HammingMD)` (from `hexagon:2612.00866`, Q. Peng and P. Wu):**
  1. For every quadruple of positive integers $(a_1, a_2, a_3, a_4)$, the metric dimension $\beta(K_{a_1} \square K_{a_2} \square K_{a_3} \square K_{a_4})$ equals $\Phi_4(a_1, a_2, a_3, a_4) + E$ where $\Phi_4$ is an explicit nonconvex piecewise linear function and $E \in [-11, 16)$ uniformly in $(a_1, a_2, a_3, a_4)$. On the diagonal $a_1 = a_2 = a_3 = a_4 = a$, $\Phi_4(a, a, a, a) = \frac{32}{19} a$ (attained up to $O(1)$ by repeating a block of $32$ landmarks on $19$ symbols per coordinate).
  2. If the two largest orders among $(a_1, a_2, a_3, a_4)$ are $v \le A$, then $\beta(K_{a_1} \square K_{a_2} \square K_{a_3} \square K_{a_4}) = A - 1$ whenever $A \ge 2v + 1$, whereas at $A = 2v$ the metric dimension can strictly exceed $A - 1$.
  3. For each fixed integer $d \ge 2$, the limit $c_d := \lim_{a \to \infty} \frac{\beta(K_a^{\square d})}{a}$ exists and satisfies $c_d < 2$, with $\log\!\big(\frac{1}{2 - c_d}\big) = \Theta(d \log d)$ as $d \to \infty$, and $\frac{126}{71} \le c_5 \le \frac{228}{125}$.

---

## Part I: Permutation-Equivariant Quantum $K$-Theory and the Kontsevich–Manin Enumerative-vs.-Arithmetic Hierarchy

### Section 1. String–Dilaton Normal-Form Elimination and the Three-Tier Counting Separation

Let $X$ be a smooth projective variety over $\mathbb{C}$ (or $\mathbb{Q}$) with finite-rank Grothendieck group $K^0(X)$ of rank $r = \mathrm{rank}_{\mathbb{Z}}\,K^0(X)$ and effective curve-class monoid $\mathrm{NE}(X)_{\mathbb{Z}}$. For each genus $g \ge 0$, curve class $\beta \in \mathrm{NE}(X)_{\mathbb{Z}}$, and integer $n \ge 0$ in the **stable range** (meaning either $\beta \neq 0$, or $\beta = 0$ and $2g - 2 + n > 0$), the moduli stack of $n$-pointed genus-$g$ stable maps $\overline{\mathcal{M}}_{g,n}(X, \beta)$ carries a virtual structure sheaf $\mathcal{O}^{\mathrm{vir}}_{g,n,\beta}$, evaluation morphisms $\mathrm{ev}_i : \overline{\mathcal{M}}_{g,n}(X, \beta) \to X$, universal cotangent line bundles $L_i$ at the $i$-th marked point ($1 \le i \le n$), and a natural action of the symmetric group $S_n$ permuting the marked points.

In Givental's permutation-equivariant quantum $K$-theory, the $S_n$-equivariant $K$-theoretic Gromov–Witten correlators take values in a coefficient ring $\mathcal{R}$ (encoding $S_n$-characters / symmetric functions over $\mathbb{Z}[q^{\pm 1}]$ and Novikov variables $Q^\beta$). The two distinguished descendant insertions are:
- the **String (unit) insertion** $\mathbf{1} := [\mathcal{O}_X] \cdot L^0$, and
- the **Dilaton insertion** $\mathbf{d} := [\mathcal{O}_X] \cdot (1 - L)$ (the $K$-theoretic lift of the cohomological $\psi$-class insertion, since $c_1(L) = \psi$).

In `arXiv:2612.09614`, Amini–Chou–Herr–Lee prove completely permutation-equivariant String and Dilaton equations in quantum $K$-theory for **all genera $g \ge 0$**, expressing any correlator containing a String insertion $\mathbf{1}$ or a Dilaton insertion $(1 - L)$ (in the range where the forgetful morphism $\pi : \overline{\mathcal{M}}_{g,n}(X, \beta) \to \overline{\mathcal{M}}_{g,n-1}(X, \beta)$ is defined) as an explicit finite linear combination of $(n-1)$-pointed permutation-equivariant correlators of the same $(g, \beta)$ and non-increasing total descendant degree.

To separate the purely algebraic complexity of String–Dilaton elimination from the geometric input of `arXiv:2612.09614`, we formalize a **strictly degree-lowering $S_n$-equivariant String–Dilaton reduction system** on a graded correlator space $\mathcal{C}_{g, \beta} = \bigoplus_{n \ge n_{\min}(g,\beta)} \mathcal{C}_{g, \beta, n}$, where:
- $n_{\min}(0, 0) = 3$, $n_{\min}(1, 0) = 1$, and $n_{\min}(g, \beta) = 0$ otherwise;
- each basis monomial $M$ of $\mathcal{C}_{g, \beta, n}$ is a multiset of $n$ descendant insertions $\tau_i = \phi_i L^{k_i}$ (with $\phi_i$ drawn from a fixed basis of $K^0(X)$ containing $\mathbf{1} = [\mathcal{O}_X]$ and $k_i \in \mathbb{Z}_{\ge 0}$), of total descendant degree $D(M) := \sum_{i=1}^n k_i$;
- whenever $n > n_{\min}(g, \beta)$ and $M$ contains at least one String insertion $\mathbf{1}$ (resp. Dilaton insertion $\mathbf{d}$), the String equation (resp. Dilaton equation) rewrites $\langle M \rangle^{S_n}_{g, \beta}$ as an explicit $\mathcal{R}$-linear combination of at most $C_0 \cdot (n + D(M))$ correlators $\langle M' \rangle^{S_{n-1}}_{g, \beta}$ with $n - 1$ marked points and $D(M') \le D(M)$ (for a constant $C_0$ depending only on $r$).

#### Theorem 1 (String–Dilaton Elimination and the Three-Tier Enumerative-vs.-Arithmetic Separation)
1. *(Unconditional normal-form and dynamic-programming elimination)* In any strictly degree-lowering $S_n$-equivariant String–Dilaton reduction system for fixed $(g, \beta)$, let $M$ be an $n$-point monomial of total descendant degree $D$ containing $m_S$ String insertions and $m_D$ Dilaton insertions, with $n_0 := \max(n - m_S - m_D,\, n_{\min}(g, \beta))$ and $m := n - n_0$. Then:
   - Every reduction sequence eliminating $m$ String/Dilaton insertions terminates in exactly $m$ steps at a finite $\mathcal{R}$-linear combination of **reduced correlators** $\langle M' \rangle^{S_{n_0}}_{g, \beta}$ with $n_0$ marked points, no remaining eliminable String/Dilaton insertions, and descendant degree $D(M') \le D$.
   - Given an oracle or precomputed table for the reduced correlators at $(g, \beta, n_0)$ of degree $\le D$, evaluating $\langle M \rangle^{S_n}_{g, \beta}$ by bottom-up dynamic programming over the directed acyclic graph of reachable $(n', M')$ states takes $O(m^2 \cdot (r(D+1))^{n_0} \cdot (n + D))$ arithmetic operations over $\mathcal{R}$ — polynomial in $(n, D)$ for fixed $r$ and $n_0$, avoiding the $n!$ growth of naive ordered marked-point expansions.
2. *(Modulo `arXiv:2612.09614`: Effective all-genus reduction & genus-$0$ toric/Fano computability)* By Amini–Chou–Herr–Lee (`arXiv:2612.09614`), the permutation-equivariant quantum $K$-theory of every smooth projective variety $X$ satisfies the completely permutation-equivariant String and Dilaton equations at **all genera $g \ge 0$**. Consequently, for every fixed $(g, \beta)$, all String/Dilaton-padded $S_n$-equivariant $K$-theoretic Gromov–Witten invariants reduce effectively to the reduced correlators at $n_0$. In particular, in genus $0$ on $X = \mathbb{P}^r$ or any smooth projective toric Fano variety (where the permutation-equivariant $K$-theoretic $J$-function is explicitly given by the Givental–Tonita $q$-hypergeometric $I$-function), every String/Dilaton-padded $S_n$-equivariant $K$-theoretic correlator is **effectively computable** (and in $\mathrm{FP}$ with respect to $m$ and $D$ for fixed $X$ and $\beta$).
3. *(Unconditional arithmetic contrast: `#P`-completeness over $\mathbb{F}_2$ and $\Sigma^0_1$-completeness over $\mathbb{Q}$)* In sharp contrast to the effective enumerative curve-counting tier of Part (2):
   - **(a) `#P`-completeness of projective $\mathbb{F}_2$-point counting:** Counting the number of $\mathbb{F}_2$-rational points $|V(\mathbb{F}_2)|$ of an explicit projective scheme $V \subset \mathbb{P}^N_{\mathbb{F}_2}$ cut out by homogeneous quadratic equations (degree $\le 2$) is **`#P`-complete** (under polynomial-time Turing reductions).
   - **(b) $\Sigma^0_1$-completeness of $\mathbb{Q}$-rational point existence:** By Bhargava–Burungale (`arXiv:2611.16130`), deciding whether an explicit affine (or quasi-projective) scheme $U \subset \mathbb{A}^N_{\mathbb{Q}}$ has a $\mathbb{Q}$-rational point $U(\mathbb{Q}) \neq \emptyset$ is **$\Sigma^0_1$-complete** (undecidable).

   Consequently, inside the Kontsevich–Manin geometric hierarchy on algebraic varieties, the all-genus $S_n$-equivariant $K$-theoretic String/Dilaton recursion tier is **unconditionally separated** from global rational-point existence ($\mathrm{FP} \subsetneq \Sigma^0_1\text{-complete}$), and separated from finite-field projective point counting under $\mathrm{FP} \neq \#\mathrm{P}$.

**Proof.**
*(1)* At each reduction step on a state $(n', M')$ with $n' > n_0$ and at least one String or Dilaton insertion in $M'$, the number of marked points strictly decreases from $n'$ to $n' - 1$, while the total descendant degree $D(M')$ is non-increasing ($\le D$) and the multiset of non-String, non-Dilaton base classes only receives shifts in descendant exponents $k_i \in \{0, \dots, D\}$. Thus every path in the reduction graph has length exactly $m = n - n_0$ and terminates at $n' = n_0$ with $D(M') \le D$.

To bound the number of reachable intermediate states at fixed $r = \mathrm{rank}\,K^0(X)$ and fixed $n_0$: every reachable multiset $M'$ at level $n' \in [n_0, n]$ consists of at most $n_0$ non-String, non-Dilaton insertions (each specified by a basis class in $\{1, \dots, r\}$ and an exponent $k_i \in \{0, \dots, D\}$) together with $n' - n_0$ String/Dilaton insertions (specified by the pair $(m'_S, m'_D)$ with $m'_S + m'_D = n' - n_0$). The number of choices for the non-String/Dilaton core is at most $(r(D+1))^{n_0}$, and the number of choices for $(m'_S, m'_D)$ with $m'_S + m'_D \le m$ is $\binom{m+2}{2} = O(m^2)$. Evaluating the DAG bottom-up from $n' = n_0$ to $n' = n$ therefore requires at most $O(m^2 \cdot (r(D+1))^{n_0} \cdot (n + D))$ arithmetic operations over $\mathcal{R}$, which is polynomial in $(n, D)$ for fixed $(r, n_0)$.

*(2)* Follows directly by instantiating Part (1) with the all-genus permutation-equivariant String and Dilaton equations proved in `arXiv:2612.09614`, together with the explicit closed-form $q$-hypergeometric $J$-function of $\mathbb{P}^r$ and smooth projective toric Fano varieties in genus $0$ (Givental–Tonita / Givental's permutation-equivariant quantum $K$-theory).

*(3a)* Membership in `#P` is immediate: given an explicit system of homogeneous polynomials over $\mathbb{F}_2$ in $N + 1$ variables, a nondeterministic polynomial-time machine guesses a nonzero vector $x \in \mathbb{F}_2^{N+1} \setminus \{0\}$ (each nonzero vector determines a unique point of $\mathbb{P}^N(\mathbb{F}_2)$ since $\mathbb{F}_2^\times = \{1\}$) and accepts iff all polynomials vanish at $x$.

For `#P`-hardness, we reduce from `#3SAT`. Let $\Phi(x_1, \dots, x_n) = \bigwedge_{j=1}^m C_j$ be a $3$-CNF formula on Boolean variables $x_1, \dots, x_n \in \{0, 1\} = \mathbb{F}_2$. For each clause $C_j = (\ell_{j,1} \vee \ell_{j,2} \vee \ell_{j,3})$, encode each literal's falsity linearly in $\mathbb{F}_2[x_0, x_1, \dots, x_n]_1$ by setting $\widetilde{x_i} := x_0 + x_i$ and $\widetilde{\neg x_i} := x_i$ (so on the affine chart $x_0 = 1$, $\widetilde{\ell}(1, x) = 1$ iff $\ell$ is false and $0$ iff $\ell$ is true). Introduce $m$ auxiliary homogeneous variables $w_1, \dots, w_m$ and define the projective scheme $V_\Phi \subset \mathbb{P}^{n+m}_{\mathbb{F}_2}$ with homogeneous coordinates $[x_0 : x_1 : \dots : x_n : w_1 : \dots : w_m]$ cut out by the $2m$ homogeneous **quadratic** equations:
$$x_0 w_j = \widetilde{\ell}_{j,1}(x) \widetilde{\ell}_{j,2}(x), \qquad w_j \widetilde{\ell}_{j,3}(x) = 0 \qquad (1 \le j \le m).$$
Let $H_\Phi := V_\Phi \cap \{x_0 = 0\} \subset \mathbb{P}^{n+m-1}_{\mathbb{F}_2}$ be its hyperplane section at $x_0 = 0$. On the open affine chart $x_0 \neq 0$, every point of $(V_\Phi \setminus H_\Phi)(\mathbb{F}_2)$ has a unique representative with $x_0 = 1$; for each $x = (x_1, \dots, x_n) \in \mathbb{F}_2^n$, the first equation uniquely forces $w_j = \widetilde{\ell}_{j,1}(1, x) \widetilde{\ell}_{j,2}(1, x) \in \mathbb{F}_2$, and the second equation holds if and only if $\widetilde{\ell}_{j,1}(1, x) \widetilde{\ell}_{j,2}(1, x) \widetilde{\ell}_{j,3}(1, x) = 0$, i.e., clause $C_j$ is satisfied by $x$. Hence $(V_\Phi \setminus H_\Phi)(\mathbb{F}_2)$ is in exact bijection with the satisfying assignments of $\Phi$, giving
$$\#\mathrm{SAT}(\Phi) = |V_\Phi(\mathbb{F}_2)| - |H_\Phi(\mathbb{F}_2)|.$$
This is a 2-query polynomial-time Turing reduction from `#3SAT` to counting $\mathbb{F}_2$-points on projective intersections of quadrics, proving `#P`-completeness.

*(3b)* By Bhargava–Burungale (`arXiv:2611.16130`), $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, so Hilbert's Tenth Problem $\mathrm{H10}(\mathbb{Q})$ — deciding whether an arbitrary explicit polynomial system $P_1(x_1, \dots, x_N) = \dots = P_k(x_1, \dots, x_N) = 0$ over $\mathbb{Z}$ has a solution in $\mathbb{Q}^N$ — is $\Sigma^0_1$-complete. Every such system defines an explicit affine (hence quasi-projective) scheme $U \subset \mathbb{A}^N_{\mathbb{Q}}$, so $U(\mathbb{Q}) \neq \emptyset$ is $\Sigma^0_1$-complete. $\square$

---

### Section 2. Schur–Weyl $S_n$-Equivariant State-Space Compression and the Unstable-Range Boundary

Why does **complete $S_n$-permutation equivariance** (`arXiv:2612.09614`) yield a sharp structural complexity advantage over tracking ordered $n$-point correlators (or unrestricted $S_n$-character tables)? Theorem 2 quantifies the exact compression via Schur–Weyl duality and characterizes the termination boundary of String–Dilaton elimination.

#### Theorem 2 (Unconditional: Schur–Weyl $S_n$-Equivariant State-Space Compression and Unstable-Range Boundary)
*Let $X$ be a smooth projective variety with $V := K^0(X) \otimes_{\mathbb{Z}} \mathbb{Q}$ of dimension $r = \mathrm{rank}\,K^0(X) \ge 1$.*
1. *(Exponential-to-polynomial state-space compression)* For every $n \ge 1$:
   - The space of ordered $n$-point primary insertions $V^{\otimes n}$ has dimension $r^n$.
   - The $S_n$-coinvariant (symmetric) insertion space $\mathrm{Sym}^n(V) = (V^{\otimes n})_{S_n}$ has dimension $\binom{n + r - 1}{r - 1} = \Theta_r(n^{r-1})$.
   - By Schur–Weyl duality, the number of distinct irreducible $S_n$-representations appearing with nonzero multiplicity in $V^{\otimes n}$ equals the number $p_{\le r}(n)$ of partitions of $n$ into at most $r$ parts, which satisfies the exact two-sided bound
     $$\frac{1}{r!} \binom{n + r - 1}{r - 1} \le p_{\le r}(n) \le \binom{n + r - 1}{r - 1},$$
     so $p_{\le r}(n) = \Theta_r(n^{r-1})$ — an exponential compression relative to ordered insertions $r^n$ (for $r \ge 2$) and a superpolynomial compression relative to the full representation ring $R(S_n)$ of rank $p(n) \sim \frac{1}{4n\sqrt{3}} e^{\pi\sqrt{2n/3}}$.
2. *(Exact unstable-range boundary)* The forgetful morphism $\pi : \overline{\mathcal{M}}_{g,n}(X, \beta) \to \overline{\mathcal{M}}_{g,n-1}(X, \beta)$ is defined on a stable triple $(g, n, \beta)$ if and only if $(g, n-1, \beta)$ is also stable. Consequently, the minimal stable triples at which String/Dilaton reduction must terminate are **precisely**:
   $$(0, 3, 0), \qquad (1, 1, 0), \qquad (g, 0, 0) \text{ for } g \ge 2, \qquad \text{and} \qquad (g, 0, \beta) \text{ for } g \ge 0,\ \beta \neq 0.$$

**Proof.**
*(1)* Clearly $\dim_{\mathbb{Q}} V^{\otimes n} = r^n$ and $\dim_{\mathbb{Q}} \mathrm{Sym}^n(V) = \binom{n + r - 1}{r - 1} = \frac{n^{r-1}}{(r-1)!} + O_r(n^{r-2}) = \Theta_r(n^{r-1})$. By Schur–Weyl duality over $\mathbb{Q}$, the commuting actions of $\mathrm{GL}(V)$ and $S_n$ on $V^{\otimes n}$ decompose it as
$$V^{\otimes n} \cong \bigoplus_{\substack{\lambda \vdash n \\ \ell(\lambda) \le r}} \mathbb{S}_\lambda(V) \otimes_{\mathbb{Q}} \mathcal{S}^\lambda,$$
where $\mathcal{S}^\lambda$ is the irreducible Specht module of $S_n$ indexed by $\lambda$ and $\mathbb{S}_\lambda(V)$ is the Schur functor, which is nonzero if and only if the number of nonzero parts $\ell(\lambda)$ satisfies $\ell(\lambda) \le \dim V = r$. Hence the number of distinct irreducible $S_n$-modules appearing in $V^{\otimes n}$ is exactly $p_{\le r}(n)$.

To prove the two-sided bound, let $\mathcal{W}_r(n) := \{ (c_1, \dots, c_r) \in \mathbb{Z}_{\ge 0}^r : c_1 + \cdots + c_r = n \}$ be the set of weak compositions of $n$ into $r$ parts, so $|\mathcal{W}_r(n)| = \binom{n + r - 1}{r - 1}$. Sorting the entries of a tuple $c \in \mathcal{W}_r(n)$ in non-increasing order defines a surjection $\mathrm{sort} : \mathcal{W}_r(n) \twoheadrightarrow \mathcal{P}_{\le r}(n)$ onto the set of partitions of $n$ into at most $r$ parts. Each fiber $\mathrm{sort}^{-1}(\lambda)$ is the $S_r$-orbit of $(\lambda_1, \dots, \lambda_r)$ in $\mathbb{Z}_{\ge 0}^r$, whose size lies between $1$ and $r!$. Summing over $\lambda \in \mathcal{P}_{\le r}(n)$ yields
$$p_{\le r}(n) \le |\mathcal{W}_r(n)| = \binom{n + r - 1}{r - 1} \le r! \, p_{\le r}(n),$$
which rearranges to $\frac{1}{r!} \binom{n + r - 1}{r - 1} \le p_{\le r}(n) \le \binom{n + r - 1}{r - 1} = \Theta_r(n^{r-1})$.

*(2)* A triple $(g, n, \beta)$ with $g, n \ge 0$ and $\beta \in \mathrm{NE}(X)_{\mathbb{Z}}$ is stable if and only if either $\beta \neq 0$, or ($\beta = 0$ and $2g - 2 + n > 0$). Thus $(g, n, \beta)$ is stable while $(g, n-1, \beta)$ is not stable (or $n = 0$) in precisely four disjoint cases:
- $\beta \neq 0$: $(g, n-1, \beta)$ fails stability iff $n = 0$, giving $(g, 0, \beta)$;
- $\beta = 0, g = 0$: $n - 2 > 0$ and $(n - 1) - 2 \le 0$ iff $n = 3$, giving $(0, 3, 0)$;
- $\beta = 0, g = 1$: $n > 0$ and $n - 1 \le 0$ iff $n = 1$, giving $(1, 1, 0)$;
- $\beta = 0, g \ge 2$: $2g - 2 + n > 0$ holds for all $n \ge 0$, so $(g, n-1, 0)$ fails iff $n = 0$, giving $(g, 0, 0)$. $\square$

---

## Part II: Mod-$(p,v_1)$ Syntomic Cohomology of $ku$, $H^* M_1^1$, and the Chromatic-vs.-Arithmetic Obstruction Hierarchy

### Section 3. Spectral-Sequence Collapse Computability and Uniform Chromatic Height-$1$/Redshift Computability

In `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` (Theorem 6, modulo Chen `arXiv:2612.06070`), the algebraic $K$-theory invariant $F \mapsto |K_2(\mathcal{O}_F)|$ (chromatic height $0$ / arithmetic $K_2$) was shown to be effectively computable across the entire class of totally real number fields $F$, despite $\mathrm{H10}(F)$ being $\Sigma^0_1$-complete on every such field (`arXiv:2612.08971`). We now extend this computable $K$-theoretic floor to **chromatic height $1$** ($H^* M_1^1$ via `arXiv:2612.13530`) and its **chromatic redshift image at height $2$** ($V(1)_* K(ku_p^\wedge)$ at all odd primes $p \ge 3$ via `arXiv:2612.08918`).

#### Theorem 3 (Spectral-Sequence Collapse Computability and Uniform Height-$1$ / Redshift Computability)
1. *(Unconditional zero-extension-ambiguity dimension law under $E_2$-collapse)* Let $\{E_r^{s,t}, d_r\}_{r \ge 2}$ be a spectral sequence of $\mathbb{F}_p$-vector spaces converging strongly to a graded $\mathbb{F}_p$-vector space $A_*$ such that for every total degree $n \in \mathbb{Z}$, only finitely many bidegrees $(s, t)$ with $t - s = n$ have $E_2^{s, t} \neq 0$, and each $E_2^{s, t}$ is finite-dimensional over $\mathbb{F}_p$. If the spectral sequence collapses at the $E_2$-page ($d_r = 0$ for all $r \ge 2$), then for every $n \in \mathbb{Z}$:
   $$\dim_{\mathbb{F}_p} A_n = \sum_{t - s = n} \dim_{\mathbb{F}_p} E_2^{s, t}.$$
   In particular, if $(s, t) \mapsto \dim_{\mathbb{F}_p} E_2^{s, t}$ and the finite support set $\{ (s, t) : t - s = n,\, E_2^{s, t} \neq 0 \}$ are effectively computable, then $n \mapsto \dim_{\mathbb{F}_p} A_n$ is **effectively computable** with zero higher-differential or extension ambiguity.
2. *(Modulo `arXiv:2612.08918`: Uniform all-odd-prime computability of $V(1)_*\mathrm{TC}(ku)$ and $V(1)_* K(ku_p^\wedge)$)* By Schrimpel (`arXiv:2612.08918`), for **every** odd prime $p \ge 3$ (unifying Ausoni's $p \ge 5$ computation and resolving the previously open prime $p = 3$), the mod $(p, v_1)$ syntomic cohomology of $ku$ is explicitly determined and the motivic spectral sequence
   $$E_2^{s, t} = H^{t-s}_{\mathrm{syn}}(ku; \mathbb{F}_p(t))/(p, v_1) \Longrightarrow V(1)_{t-s}\mathrm{TC}(ku)$$
   collapses at the $E_2$-page. Consequently, by Part (1) and the cyclotomic trace determination of $V(1)_* K(ku_p^\wedge)$ in `arXiv:2612.08918`, both $\dim_{\mathbb{F}_p} V(1)_n \mathrm{TC}(ku)$ and $\dim_{\mathbb{F}_p} V(1)_n K(ku_p^\wedge)$ are finite and **uniformly effectively computable** functions of $(p, n)$ for all odd primes $p \ge 3$ and all $n \in \mathbb{Z}$.
3. *(Modulo `arXiv:2612.13530`: Effective computability of $H^* M_1^1$)* By Peterson–VanKoughnett (`arXiv:2612.13530`, reproducing Shimomura et al. via Devinatz–Hopkins's crystalline representation of the Morava stabilizer group), the chromatic comodule cohomology $H^s(M_1^1)_t = \mathrm{Ext}^{s, t}_{BP_* BP}(BP_*, M_1^1)$ is explicitly determined as a $v_1$-periodic graded $\mathbb{F}_p$-vector space; in particular, for every prime $p$ and every bidegree $(s, t)$, $\dim_{\mathbb{F}_p} H^s(M_1^1)_t$ is finite and **effectively computable** from $(p, s, t)$.

**Proof.**
*(1)* Because $d_r = 0$ for all $r \ge 2$, we have $E_\infty^{s, t} = E_2^{s, t}$ for all $(s, t)$. Strong convergence provides a finite exhaustive, Hausdorff filtration
$$0 = F^{N_1} A_n \subseteq F^{N_1 - 1} A_n \subseteq \cdots \subseteq F^{N_0} A_n = A_n$$
whose associated graded quotients are $F^s A_n / F^{s+1} A_n \cong E_\infty^{s, n+s} = E_2^{s, n+s}$. Since every short exact sequence $0 \to U \to W \to Q \to 0$ of finite-dimensional vector spaces over the field $\mathbb{F}_p$ splits and satisfies $\dim_{\mathbb{F}_p} W = \dim_{\mathbb{F}_p} U + \dim_{\mathbb{F}_p} Q$, induction on the filtration length gives
$$\dim_{\mathbb{F}_p} A_n = \sum_{s = N_0}^{N_1 - 1} \dim_{\mathbb{F}_p}\!\left(F^s A_n / F^{s+1} A_n\right) = \sum_{t - s = n} \dim_{\mathbb{F}_p} E_2^{s, t}.$$
Effective computability of $n \mapsto \dim_{\mathbb{F}_p} A_n$ from the finite support and $E_2$-dimensions is immediate.

*(2)* In `arXiv:2612.08918`, Schrimpel explicitly computes the mod $(p, v_1)$ syntomic cohomology $E_2$-page of $ku$ at all odd primes $p \ge 3$ (finite-dimensional in each bidegree, with finite support in each total degree $n = t - s$) and proves that the motivic spectral sequence converging to $V(1)_*\mathrm{TC}(ku)$ collapses at $E_2$, yielding also the explicit determination of $V(1)_* K(ku_p^\wedge)$ at all odd primes including $p = 3$. Applying Part (1) directly gives uniform effective computability of $\dim_{\mathbb{F}_p} V(1)_n \mathrm{TC}(ku)$ and $\dim_{\mathbb{F}_p} V(1)_n K(ku_p^\wedge)$ for all odd $p \ge 3$ and $n \in \mathbb{Z}$.

*(3)* Immediate from the explicit complete calculation of $H^* M_1^1$ in `arXiv:2612.13530` (reproducing Shimomura et al. via Devinatz–Hopkins's crystalline representation analysis): each bidegree $(s, t)$ has an explicitly determined finite $\mathbb{F}_p$-basis, so $(p, s, t) \mapsto \dim_{\mathbb{F}_p} H^s(M_1^1)_t$ is effectively computable. $\square$

---

### Section 4. Stable-Homotopy Blindness to Non-Abelian $\pi_1$ and the Three-Tier Obstruction Hierarchy

Theorem 3 shows that chromatic height-$1$ invariants ($H^* M_1^1$) and their algebraic $K$-theory redshift image ($V(1)_* K(ku_p^\wedge)$) are completely computable across all odd primes $p \ge 3$, paralleling the computability of $|K_2(\mathcal{O}_F)|$ on the arithmetic height-$0$ floor. We now prove unconditionally that **every** generalized homology and cohomology theory — including $ku$, $K(1)$, $BP$, and all chromatic height-$1$ invariants — is completely blind to non-abelian $\pi_1$ undecidability, placing chromatic height-$1$ invariants at the bottom of a sharp three-tier obstruction hierarchy.

#### Theorem 4 (Unconditional: Stable-Homotopy Blindness to Non-Abelian $\pi_1$ Undecidability and the Three-Tier Obstruction Hierarchy)
1. *(Acyclic non-abelian $\pi_1$ blindness — unconditional)* There exists a finitely presented discrete group $\Gamma = \langle S \mid R \rangle$ such that:
   - **(a) $\Sigma^0_1$-complete word problem:** Deciding whether a word $w \in F(S)$ represents the identity $1 \in \Gamma$ is $\Sigma^0_1$-complete (undecidable).
   - **(b) Suspension contractibility:** The classifying space $B\Gamma = K(\Gamma, 1)$ satisfies $\Sigma B\Gamma \simeq *$ (weakly contractible), and hence its unreduced suspension spectrum splits canonically as $\Sigma^\infty_+ B\Gamma \simeq \mathbb{S}$ (equivalent to the suspension spectrum of a point).
   - **(c) Complete blindness of all generalized (co)homology theories:** For **every** spectrum $E$ (in particular $E = H\mathbb{Z}$, $H\mathbb{F}_p$, $ku$, $KU$, $K(1)$, $E(1)$, and $BP$), the collapse map $c : B\Gamma \to *$ induces isomorphisms
     $$c_* : E_*(B\Gamma) \xrightarrow{\;\sim\;} E_*(*) \qquad \text{and} \qquad c^* : E^*(*) \xrightarrow{\;\sim\;} E^*(B\Gamma).$$
     Thus every chromatic height-$1$ and $ku$-theoretic invariant of $B\Gamma$ is completely indistinguishable from that of a point, while $\pi_1(B\Gamma) = \Gamma$ retains a $\Sigma^0_1$-complete word problem.
2. *(Strict three-tier obstruction hierarchy)* Combining Part (1) with Theorem 3 and `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` yields a strict three-tier stratification:
   - **Tier I (Computable abelian / height-$0, 1$ $K$-theoretic floor):** $|K_2(\mathcal{O}_F)|$ across all totally real fields $F$ (modulo `arXiv:2612.06070`), $\dim_{\mathbb{F}_p} H^s(M_1^1)_t$ (modulo `arXiv:2612.13530`), and $\dim_{\mathbb{F}_p} V(1)_n K(ku_p^\wedge)$ for all odd $p \ge 3$ (modulo `arXiv:2612.08918`) are uniformly effectively computable.
   - **Tier II (Mod-$p$ cohomological blindness on abelian surfaces):** On $E \times E$ over a $p$-adic field with good supersingular reduction, $\mathrm{Br}(E \times E)[p]$ annihilates a nonzero class in $T(E \times E)/p \hookrightarrow CH_0(E \times E)/p$ (modulo `arXiv:2612.13266`).
   - **Tier III ($\Sigma^0_1$-complete arithmetic and non-abelian $\pi_1$ obstructions):** Rational-point existence over $\mathbb{Q}$ (`arXiv:2611.16130`) and totally real fields (`arXiv:2612.08971`), and the word problem in $\pi_1(B\Gamma)$ for finitely presented acyclic groups $\Gamma$ (Part 1), are $\Sigma^0_1$-complete and completely invisible to all generalized (co)homology theories on $B\Gamma$.

**Proof.**
*(1)* Let $G = \langle S_0 \mid R_0 \rangle$ be a finitely presented group with $\Sigma^0_1$-complete word problem (Novikov 1955; Boone 1959). By the theorem of Baumslag–Dyer–Heller (1980, *The topology of discrete groups*, J. Pure Appl. Algebra 16, 1–47, Theorem A), every finitely presented group embeds into a finitely presented **acyclic** group $\Gamma = \langle S \mid R \rangle$, meaning that $\widetilde{H}_k(B\Gamma; \mathbb{Z}) = 0$ for all $k \ge 1$.
- **(a)** Since $G \hookrightarrow \Gamma$ is an injective homomorphism from a finitely generated group $G = \langle S_0 \rangle$ into $\Gamma = \langle S \rangle$, each generator $s \in S_0$ maps to a fixed word $\varphi(s) \in F(S)$, and a word $w \in F(S_0)$ represents $1$ in $G$ if and only if $\varphi(w)$ represents $1$ in $\Gamma$. This gives a many-one reduction from the word problem of $G$ to that of $\Gamma$. Since $\Gamma$ is finitely presented, its word problem is in $\Sigma^0_1$ (by enumerating products of conjugates of relators), hence is $\Sigma^0_1$-complete.
- **(b)** Take $B\Gamma$ to be a connected CW complex of type $K(\Gamma, 1)$. By the Seifert–van Kampen theorem, the reduced suspension $\Sigma B\Gamma$ of any path-connected CW complex is **simply connected** ($\pi_1(\Sigma B\Gamma) = 0$). By the suspension isomorphism in reduced singular homology,
  $$\widetilde{H}_k(\Sigma B\Gamma; \mathbb{Z}) \cong \widetilde{H}_{k-1}(B\Gamma; \mathbb{Z}) = 0 \qquad \text{for all } k \in \mathbb{Z}.$$
  Since $\Sigma B\Gamma$ is a simply connected CW complex with vanishing reduced integral homology in all degrees, the Hurewicz theorem yields $\pi_k(\Sigma B\Gamma) = 0$ for all $k \ge 1$, and Whitehead's theorem implies that $\Sigma B\Gamma$ is contractible ($\Sigma B\Gamma \simeq *$). Therefore the reduced suspension spectrum $\Sigma^\infty B\Gamma \simeq *$ is contractible, and the canonical splitting $\Sigma^\infty_+ B\Gamma \simeq \mathbb{S} \vee \Sigma^\infty B\Gamma$ reduces to $\Sigma^\infty_+ B\Gamma \simeq \mathbb{S}$ via $c : B\Gamma \to *$.
- **(c)** For any spectrum $E$, $E_*(B\Gamma) = \pi_*(E \wedge \Sigma^\infty_+ B\Gamma)$ and $E^*(B\Gamma) = [\Sigma^\infty_+ B\Gamma, E]_{-*}$. Since $\Sigma^\infty_+ c : \Sigma^\infty_+ B\Gamma \xrightarrow{\sim} \mathbb{S}$ is a weak equivalence of spectra, $c_*$ and $c^*$ are isomorphisms for every spectrum $E$.

*(2)* Follows directly by synthesizing Part (1), Theorem 3, and `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` (Theorems 5 and 6). $\square$

---

## Part III: Metric Dimension of Growing-Alphabet Hamming Graphs and Unique-Witness Pinning in Finite-Alphabet Manin Boxes

### Section 5. Finite-Alphabet Manin Box Resolving Dictionary and Unconditional Bounds

In `InterleavedCodesQAC0ForcingAndBilinearManinCrossover`, unique-witness **coordinate pinning** was analyzed for $\{0,1\}$-box bilinear systems: revealing a subset $I \subseteq \{1, \dots, d\}$ of coordinate values $x_i$ uniquely identifies a solution $x \in \mathcal{S}$. We now consider a dual, **aggregate-distance** identification model on a **$d$-dimensional finite-alphabet Manin box**
$$B(a_1, \dots, a_d) := \prod_{i=1}^d \{0, 1, \dots, a_i - 1\}$$
(for example, $d$-tuples of bounded integers in $[0, a_i - 1]$, or $d$-variable points in $\mathbb{F}_q^d$ with $a_1 = \dots = a_d = q$).

Given a subset of **landmarks** (reference vectors) $W = \{w^{(1)}, \dots, w^{(k)}\} \subseteq B(a_1, \dots, a_d)$, define the **Hamming-distance signature map**
$$\mathrm{sig}_W : B(a_1, \dots, a_d) \to \{0, 1, \dots, d\}^k, \qquad \mathrm{sig}_W(x) := \big(d_H(x, w^{(1)}), \dots, d_H(x, w^{(k)})\big),$$
where $d_H(x, w) := |\{i \in \{1, \dots, d\} : x_i \neq w_i\}|$ is the Hamming distance. We call $W$ a **non-adaptive Hamming unique-witness set** for $B(a_1, \dots, a_d)$ (resp. for a subvariety $\mathcal{S} \subseteq B(a_1, \dots, a_d)$) if $\mathrm{sig}_W$ is injective on $B(a_1, \dots, a_d)$ (resp. on $\mathcal{S}$). Let $\beta_{\mathrm{ext}}(\mathcal{S})$ denote the minimum cardinality of a set $W \subseteq B(a_1, \dots, a_d)$ such that $\mathrm{sig}_W|_{\mathcal{S}}$ is injective.

#### Theorem 5 (Unconditional: Finite-Alphabet Manin Box Resolving Dictionary and Sharp Elementary Bounds)
*Let $d \ge 1$ and $a_1, \dots, a_d \ge 2$ be integers, and set $A := \max_{1 \le i \le d} a_i$.*
1. *(Exact graph-theoretic bijection and universal subvariety bound)* A subset $W \subseteq B(a_1, \dots, a_d)$ is a non-adaptive Hamming unique-witness set for $B(a_1, \dots, a_d)$ **if and only if** $W$ is a resolving set of the Cartesian product of complete graphs $G(a_1, \dots, a_d) := K_{a_1} \square K_{a_2} \square \cdots \square K_{a_d}$. In particular, for **every** subvariety (or arbitrary subset) $\mathcal{S} \subseteq B(a_1, \dots, a_d)$,
   $$\beta_{\mathrm{ext}}(\mathcal{S}) \le \beta\big(K_{a_1} \square \cdots \square K_{a_d}\big).$$
2. *(Sharp dominant-alphabet pigeonhole lower bound vs. information-theoretic bound)* While injectivity of $\mathrm{sig}_W$ into $\{0, 1, \dots, d\}^{|W|}$ gives only the logarithmic information-theoretic lower bound $\beta(K_{a_1} \square \cdots \square K_{a_d}) \ge \frac{\sum_{i=1}^d \log a_i}{\log(d + 1)}$, the metric dimension satisfies the **linear** lower bound
   $$\beta\big(K_{a_1} \square \cdots \square K_{a_d}\big) \ge A - 1.$$
3. *(Elementary constructive upper bound)* Let $\mathbf{1}[\min_i a_i = 2]$ be $1$ if some $a_i = 2$ and $0$ if all $a_i \ge 3$. Then
   $$\beta\big(K_{a_1} \square \cdots \square K_{a_d}\big) \le \sum_{i=1}^d (a_i - 1) + \mathbf{1}[\min_i a_i = 2].$$

**Proof.**
*(1)* The vertex set of $K_{a_1} \square \cdots \square K_{a_d}$ is $B(a_1, \dots, a_d)$, and two vertices are adjacent iff they differ in exactly one coordinate. Since the graph distance in a Cartesian product is the sum of the factor distances and the distance between two distinct vertices in $K_{a_i}$ is $1$, the graph distance in $K_{a_1} \square \cdots \square K_{a_d}$ is identically the Hamming distance $d_H(x, y)$. Hence $W$ is a resolving set iff $\mathrm{sig}_W$ is injective on $B(a_1, \dots, a_d)$, which trivially implies injectivity of $\mathrm{sig}_W|_{\mathcal{S}}$ for every $\mathcal{S} \subseteq B(a_1, \dots, a_d)$.

*(2)* Without loss of generality $a_1 = A$. Suppose for contradiction that $W \subseteq B(a_1, \dots, a_d)$ is a resolving set with $|W| \le A - 2$. The set of first coordinates $\{ w_1 : w \in W \} \subseteq \{0, \dots, A - 1\}$ has cardinality at most $|W| \le A - 2$, so there exist two distinct symbols $\alpha \neq \beta \in \{0, \dots, A - 1\}$ such that $w_1 \notin \{\alpha, \beta\}$ for every $w \in W$. Consider the two distinct vectors $x := (\alpha, 0, \dots, 0)$ and $y := (\beta, 0, \dots, 0)$ in $B(a_1, \dots, a_d)$. For every $w \in W$, we have $x_1 = \alpha \neq w_1$ and $y_1 = \beta \neq w_1$, while $x_i = y_i = 0$ for all $i \ge 2$. Therefore $d_H(x, w) = d_H(y, w)$ for all $w \in W$, contradicting injectivity of $\mathrm{sig}_W$. Hence $|W| \ge A - 1$.

*(3)* For each $i \in \{1, \dots, d\}$ and each $s \in \{1, \dots, a_i - 1\}$, let $e_{i, s} \in B(a_1, \dots, a_d)$ denote the vector with $s$ in coordinate $i$ and $0$ in all other coordinates, and let $\mathbf{0} := (0, \dots, 0)$. For any $x \in B(a_1, \dots, a_d)$, let $w(x) := d_H(x, \mathbf{0}) = |\{j : x_j \neq 0\}|$ be its Hamming weight. Direct calculation shows that for every $i \in \{1, \dots, d\}$ and $s \in \{1, \dots, a_i - 1\}$:
$$d_H(x, e_{i, s}) = \begin{cases} w(x) - 1 & \text{if } x_i = s, \\ w(x) & \text{if } x_i \notin \{0, s\}, \\ w(x) + 1 & \text{if } x_i = 0. \end{cases}$$
- If we take $W_1 := \{\mathbf{0}\} \cup \{ e_{i, s} : 1 \le i \le d,\, 1 \le s \le a_i - 1 \}$ of size $1 + \sum_{i=1}^d (a_i - 1)$, then $w(x) = d_H(x, \mathbf{0})$ is known, and for each $i$, $x_i = s$ iff $d_H(x, e_{i, s}) = w(x) - 1$ (and $x_i = 0$ iff $d_H(x, e_{i, s}) = w(x) + 1$ for all $s$). Thus $W_1$ resolves $B(a_1, \dots, a_d)$.
- If $a_i \ge 3$ for all $i$, we can omit $\mathbf{0}$ and take $W_0 := \{ e_{i, s} : 1 \le i \le d,\, 1 \le s \le a_i - 1 \}$ of size $\sum_{i=1}^d (a_i - 1)$. Indeed, for each coordinate $i$, there are $a_i - 1 \ge 2$ landmarks $e_{i, 1}, \dots, e_{i, a_i - 1}$. If $x_i \neq 0$, the values $\{d_H(x, e_{i, s})\}_{s=1}^{a_i - 1}$ are NOT all equal: the unique minimum $w(x) - 1$ occurs at $s = x_i$ while all other $s \neq x_i$ give $w(x)$. If $x_i = 0$, all $a_i - 1 \ge 2$ values are equal (to $w(x) + 1$). Thus the profile on $W_0$ uniquely determines every coordinate $x_i$, so $W_0$ is a resolving set of size $\sum_{i=1}^d (a_i - 1)$. $\square$

---

### Section 6. Dominant-Alphabet Collapse, $4$-Box Piecewise-Linear Law, and Super-Exponential Saturation of the $2a$ Wall

Transporting `(H-HammingMD)` (`hexagon:2612.00866`) through the unconditional dictionary of Theorem 5 yields a sharp quantitative picture of Hamming-distance unique-witness complexity on finite-alphabet Manin boxes.

#### Theorem 6 (Conditional on `hexagon:2612.00866` `(H-HammingMD)`: Dominant-Alphabet Collapse, $4$-Box Law, and Super-Exponential $2a$-Wall Saturation)
*Assume `(H-HammingMD)` (`hexagon:2612.00866`).*
1. *(Exact dominant-alphabet collapse phase transition at $A = 2v + 1$)* On any $4$-dimensional finite-alphabet Manin box $B(a_1, a_2, a_3, a_4)$ whose two largest alphabet sizes are $v \le A$, whenever $A \ge 2v + 1$, the non-adaptive Hamming unique-witness complexity **collapses identically to the single-coordinate pigeonhole lower bound** of Theorem 5(2):
   $$\beta\big(B(a_1, a_2, a_3, a_4)\big) = A - 1,$$
   so the three smaller coordinates incur **zero** landmark overhead. At the threshold $A = 2v$, strictly more than $A - 1$ landmarks can be required.
2. *(Uniform $4$-variable box law and balanced $4$-box compression)* For arbitrary $(a_1, a_2, a_3, a_4)$, $\beta(B(a_1, a_2, a_3, a_4)) = \Phi_4(a_1, a_2, a_3, a_4) + E$ with $E \in [-11, 16)$ uniformly, where $\Phi_4$ is nonconvex piecewise linear. In particular, on the balanced $4$-variable box $B(a, a, a, a)$ (such as $\mathbb{F}_q^4$ with $a = q$),
   $$\beta\big(B(a, a, a, a)\big) = \frac{32}{19} a + O(1),$$
   strictly improving the elementary bound $4a - 4$ of Theorem 5(3) by an asymptotic factor of $\frac{76}{32} = 2.375$, via periodic $32$-landmark blocks over $19$-symbol coordinate slices.
3. *(Super-exponential saturation of the $2a$ barrier for $d$-variable boxes)* For every fixed dimension $d \ge 2$, as the alphabet size $a \to \infty$ (e.g., $d$-variable systems over $\mathbb{F}_q$ as $q \to \infty$), the universal Hamming unique-witness complexity satisfies
   $$\beta\big(B(a, \dots, a)\big) = (c_d + o(1)) a, \qquad c_d < 2,$$
   strictly below $2a$ for every fixed $d$ (vastly beating the naive $d(a - 1)$ bound as $d$ grows), yet the relative savings $2 - c_d$ below the $2a$ wall decay **super-exponentially** in $d$:
   $$2 - c_d = \exp\!\big(-\Theta(d \log d)\big) = d^{-\Theta(d)},$$
   with explicit $5$-variable bracket $\frac{126}{71} \le c_5 \le \frac{228}{125}$ ($1.7746 < c_5 < 1.8240$).
4. *(Structural contrast with direct coordinate pinning)* On a $d$-variable alphabet-$a$ box $B(a, \dots, a)$:
   - Direct coordinate pinning (`InterleavedCodesQAC0ForcingAndBilinearManinCrossover`) uses $d$ queries (independent of $a$, each returning $\log_2 a$ bits) on the full box, while minimum/worst-case pinning on structured $\{0,1\}$-box bilinear varieties $\mathcal{B}(G)$ jumps to $\mathrm{NP}$-complete / $\Sigma_2^p$-complete.
   - Non-adaptive Hamming-distance resolving (Theorems 5–6) receives only $\log_2(d + 1)$ bits per query, forcing $\Theta(a)$ landmarks (bounded by $c_d a < 2a$ independently of $d$ as $a \to \infty$, saturating $2a$ at rate $d^{-\Theta(d)}$), while providing a single **variety-independent** unique-witness signature for every subvariety $\mathcal{S} \subseteq B(a, \dots, a)$.

**Proof.**
Parts (1), (2), and (3) follow directly by transporting clauses (2), (1), and (3) of `(H-HammingMD)` (`hexagon:2612.00866`) through the exact bijection of Theorem 5(1), noting that $\log(1/(2 - c_d)) = \Theta(d \log d)$ is equivalent to $2 - c_d = \exp(-\Theta(d \log d)) = d^{-\Theta(d)}$ and comparing with the unconditional bounds $A - 1$ and $\sum (a_i - 1)$ of Theorem 5(2)–(3). Part (4) combines Parts (1)–(3) with Theorem 5(1) and Theorem 3.2 of `InterleavedCodesQAC0ForcingAndBilinearManinCrossover`. $\square$

---

## Open Questions

1. **Higher-genus quantum $K$-theory reconstruction complexity:** While `arXiv:2612.09614` reduces all String and Dilaton insertions at all genera $g \ge 0$ to reduced correlators (Theorem 1), determining the reduced higher-genus invariants themselves on general Fano targets requires Givental's adelic / quantization formalism. For a fixed smooth projective toric Fano variety $X$ and fixed genus $g \ge 1$, is the degree-$\beta$ reduced permutation-equivariant $K$-theoretic Gromov–Witten invariant computable in polynomial time in $\log(\text{height}(\beta))$?
2. **Chromatic height-$2$ and $p = 2$ syntomic computability:** Schrimpel (`arXiv:2612.08918`) closes the $p = 3$ gap for $V(1)_* K(ku_p^\wedge)$ at all odd primes $p \ge 3$. Does the analogous syntomic / motivic spectral sequence for $V(1)_* \mathrm{TC}(ku)$ at $p = 2$ (with suitable generalized Moore spectrum) or for $K(\mathrm{tmf})$ (chromatic height $2 \to 3$ redshift) exhibit effective finite-page collapse, or do higher differentials introduce non-elementary / undecidable phenomena?
3. **Structured subvariety resolving complexity inside $H(d, a)$:** Theorem 5(1) and Theorem 6 bound $\beta_{\mathrm{ext}}(\mathcal{S}) \le \beta(H(d, a)) \sim c_d a$ universally for every subvariety $\mathcal{S} \subseteq \mathbb{F}_q^d$. When $\mathcal{S} = V(\mathbb{F}_q)$ is an explicit low-degree algebraic hypersurface or complete intersection in $\mathbb{F}_q^d$, what is the complexity of computing the exact intrinsic/extrinsic metric dimension $\beta_{\mathrm{ext}}(V(\mathbb{F}_q))$?
4. **Removing the conditional hypothesis `(H-HammingMD)`:** Independent audit of `hexagon:2612.00866` — in particular verifying the uniform $[-11, 16)$ error bound for $\Phi_4$ and the exact $A = 2v + 1$ threshold — would render Theorem 6 unconditional.

---

## References and Credits

- **K. Amini, Y.-C. Chou, L. Herr, and Y.-P. Lee**, *"Permutation-equivariant String and Dilaton equations in quantum K-theory"*, `arXiv:2612.09614` (2026).
- **D. Schrimpel**, *"The mod $(p,v_1)$ syntomic cohomology of $ku$"*, `arXiv:2612.08918` (2026).
- **E. C. Peterson and P. VanKoughnett**, *"$H^* M_1^1$ via Devinatz-Hopkins"*, `arXiv:2612.13530` (2026).
- **Q. Peng and P. Wu**, *"The metric dimension of Hamming graphs with growing alphabets"*, `hexagon:2612.00866` (2026, unaudited preprint; isolated as `(H-HammingMD)`).
- **M. Bhargava and A. Burungale**, Diophantine definability of $\mathbb{Z}$ in $\mathbb{Q}$ and undecidability of $\mathrm{H10}(\mathbb{Q})$, `arXiv:2611.16130` (2026); totally real number fields, `arXiv:2612.08971` (2026).
- **G. Baumslag, E. Dyer, and A. Heller**, *"The topology of discrete groups"*, J. Pure Appl. Algebra 16 (1980), 1–47.
- **P. S. Novikov** (1955) and **W. W. Boone** (1959), unsolvability of the word problem for finitely presented groups.
- **A. Givental**, *"Permutation-equivariant quantum K-theory I–VIII"*, arXiv:1508.02690 et seq. (2015–2018); **Y.-P. Lee**, *"Quantum K-theory, I: Foundations"*, Duke Math. J. 121 (2004), 389–424.
- **Related packages in this series:** `ShimuraRigidPointsMalleAndGaloisSymbolManinCrossover` (using `arXiv:2612.06070`, X. Chen; `arXiv:2612.13266`, T. Hiranouchi) and `InterleavedCodesQAC0ForcingAndBilinearManinCrossover`.

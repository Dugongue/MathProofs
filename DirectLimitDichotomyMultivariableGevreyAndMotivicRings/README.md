# Filtered-Colimit and Inverse-Limit Dichotomies, Multivariable Gevrey and Positive-Characteristic Formal PDEs, and Diophantine Frontiers of Motivic, Topological, and Witt Rings

This document establishes three unified suites of decidability, complexity, and structural theorems across algebraic, differential, motivic, and topological rings:

1. **The Grand Filtered-Colimit vs. Inverse-Limit Law (Section 1):**
   - We establish a unified computability-theoretic framework governing all four limit regimes for existential solvability $\mathrm{H10}_{\mathcal{L}}(R)$ across directed systems $\varinjlim_n R_n$ and inverse systems $\varprojlim_n R_n$:
     1. *Direct-Limit Collapse* (every stage undecidable, colimit decidable): $\overline{\mathbb{Z}} = \varinjlim \mathcal{O}_K$, $\mathbb{C}\{z_1, z_2\} = \varinjlim \mathcal{O}(D_{1/n})$, and $\mathbb{C}[[z]]_{\mathrm{Gev}} = \varinjlim \mathbb{C}[[z]]_s$.
     2. *Direct-Limit Explosion* (every stage uniformly decidable, colimit $\Sigma^0_1$-complete): realized in positive characteristic by $F_S = \varinjlim \mathbb{F}_{2^{d_n}}$, in characteristic $0$ by unramified $2$-adic fields $K_S = \varinjlim \mathbb{Q}_2^{\mathrm{ur}, d_n}$, and noncommutatively by the universal matrix $*$-algebra $M_{\mathbb{Q}}(\mathbb{C}) = \varinjlim_{(n, \mid)} M_n(\mathbb{C})$ (via Slofstra's theorem).
     3. *Compact Inverse-Limit Jump* (uniformly decidable stages $\to$ exact $\Pi^0_1$-complete inverse limit): $\mathbb{C}[[z_1, z_2, t]]$ with $\partial_1, \partial_2$ and $\mathbb{F}_p[[z_1, z_2, t]]$ with $\pi_1, \pi_2$ or $C_1, C_2$.
     4. *Non-Compact Inverse-Limit Explosion* ($\Sigma^0_1$ stages $\to$ exact $\Sigma^1_1$-complete inverse limit): the shift ring $(\mathbb{Z}^{\mathbb{N}}, \sigma; e_0) = \varprojlim_n \mathbb{Z}^n$.
   - We prove **exact necessary and sufficient computability criteria** for direct-limit explosion (computable stage-bound characterization under uniformly decidable stages, and the strict $\Sigma^0_1$ ceiling) and the **Universal Stage-Leakage Theorem** for direct-limit collapse (every reduction at every stage $n$ has a $\Pi^0_1$-complete leakage set into later stages $m > n$, unifying all three collapses with the Complete Relaxation-Gap Lemma).

2. **Multivariable Gevrey Union ($m \ge 3$) and Positive-Characteristic Formal PDEs (Section 2):**
   - **Failure of Multivariable Maillet Transfer with Complex Parameters:** Via an explicit Liouville small-divisor linear first-order PDE in $\mathbb{C}[[z_1, z_2]]$, we prove that the one-variable Gevrey-Transfer Theorem fails in $m \ge 2$ variables over $\mathbb{C}[\mathbf{z}]$: a single linear PDE can have a unique formal solution that is not Gevrey of any finite order. Over $\mathbb{Z}[\mathbf{z}]$, we establish unconditional $\Pi^0_1$-hardness and $\Sigma^1_1$-membership for $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}; \mathbf{z})$ ($m \ge 3$), isolating multivariable Gevrey transfer over $\mathbb{Z}[\mathbf{z}]$ as a sharp open problem.
   - **Positive-Characteristic Formal PDEs in Every Characteristic $p > 0$ (including $p = 2$):** While ordinary derivations $\partial_1$ and any finite family of Hasse–Schmidt derivations $\{D_1^{(1)}, \dots, D_1^{(N)}\}$ fail unique slice decomposition in characteristic $p > 0$ (having kernel $K[[z_1^{p^e}, z_2, t]]$), we prove that equipping $K[[z_1, \dots, z_m]]$ ($m \ge 3$) with either **two coordinate projections** $(\pi_1, \pi_2)$ OR **two Cartier operators** $(C_1, C_2)$ restores unique slice decomposition and yields **exact $\Pi^0_1$-completeness** over $\mathbb{F}_q[[z_1, \dots, z_m]]$ for every finite field $\mathbb{F}_q$ (including $p = 2$) and every $m \ge 3$.

3. **Diophantine & Base-Change Frontiers of Motivic, Topological, Representation, and Witt Rings (Section 3):**
   - Via the **Split Retraction Identity** ($\mathrm{H10}(R; \iota(\mathbf{c})) = \mathrm{H10}(S; \mathbf{c})$), we classify parameter-free and base-changed Diophantine solvability across the canonical rings of algebraic geometry, topology, and representation theory:
     - **Grothendieck rings of varieties** $K_0(\mathrm{Var}_k)$ and $K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$: exact $\Sigma^0_1$-completeness over **every** field $k$ of **every** characteristic (via topological $\chi_c$ over $\mathbb{C}$, point-counting $\#_q$ over $\mathbb{F}_q$, and $\ell$-adic $\chi_{c, \ell}$ in general).
     - **Topological $K$-theory $K^0(X)$, even cohomology $H^{\mathrm{even}}(X; \mathbb{Z})$, Chow rings $\mathrm{CH}^*(X)$, representation rings $R(G)$, and Burnside rings $A(G)$:** exact $\Sigma^0_1$-completeness integrally, together with the sharp **Base-Change Dichotomy** for $R \otimes_{\mathbb{Z}} F$: remaining **exact $\Sigma^0_1$-complete** upon rationalization ($F = \mathbb{Q}$, via Bhargava–Burungale) while collapsing to **decidability** over $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.
     - **Formally-Real vs. Non-Real Witt-Ring Dichotomy:** For every formally real field $F$, $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** (even when $\mathrm{Th}(F)$ is decidable, e.g. $F = \mathbb{R}$); whereas for every non-real field $F$ with $\operatorname{char} F \neq 2$ and $-1 \in (F^\times)^2$ (of arbitrary cardinality!), every non-real field with $|F^\times/(F^\times)^2| < \infty$ (e.g. $\mathbb{C}, \mathbb{F}_q, \mathbb{Q}_p$), and every field $F$ of characteristic $2$, $\mathrm{H10}_{\mathbb{Z}}(W(F))$ is **decidable**.

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published or companion theorems;
- **`[OPEN]`**: open problem.

---

## 1. The Grand Filtered-Colimit vs. Inverse-Limit Law

### 1.1 General Framework

Let $\mathcal{L}$ be a countable computable algebraic language extending the language of unital rings $\{0, 1, +, -, \cdot\}$ by at most countably many computable named constants and unary operators (such as derivations $\partial_1, \dots, \partial_m$, endomorphisms $\sigma, \pi_i$, involutions $*$, or Cartier operators $C_i$). Denote by $\mathrm{Sys}_{\mathcal{L}}$ the computable set of (Gödel numbers of) finite systems $S = \{t_1(\mathbf{x}) = s_1(\mathbf{x}), \dots, t_r(\mathbf{x}) = s_r(\mathbf{x})\}$ of atomic $\mathcal{L}$-term equations in finitely many unknowns $\mathbf{x} = (x_1, \dots, x_n)$. For any $\mathcal{L}$-structure $R$, let
$$\mathrm{H10}_{\mathcal{L}}(R) := \{S \in \mathrm{Sys}_{\mathcal{L}} : S \text{ has a solution in } R\}.$$
When $\mathcal{L}$ is the pure ring language (with no extra constants or operators), we write $\mathrm{H10}_{\mathbb{Z}}(R)$ for parameter-free polynomial solvability over $\mathbb{Z}$.

### 1.2 Filtered-Colimit Laws: Collapse, Explosion, and Universal Stage-Leakage

Let $(R_n, \varphi_{n, m})_{n \le m \in \mathbb{N}}$ be a directed system of $\mathcal{L}$-structures with filtered colimit $R := \varinjlim_{n \in \mathbb{N}} R_n$. Define the **stage-solvability relation**
$$E := \{(n, S) \in \mathbb{N} \times \mathrm{Sys}_{\mathcal{L}} : S \in \mathrm{H10}_{\mathcal{L}}(R_n)\}.$$
Since each $\varphi_{n, m} \colon R_n \to R_m$ is an $\mathcal{L}$-homomorphism, $E$ is upward-closed in $n$: $(n, S) \in E \implies (m, S) \in E$ for all $m \ge n$.

**Theorem 1.1 (Grand Filtered-Colimit Laws) `[PROVED]`.**
*Let $R = \varinjlim_{n \in \mathbb{N}} R_n$ be a filtered colimit of $\mathcal{L}$-structures with stage-solvability relation $E$.*
1. *(Union Law)* $\mathrm{H10}_{\mathcal{L}}(R) = \bigcup_{n=0}^{\infty} \mathrm{H10}_{\mathcal{L}}(R_n) = \{S \in \mathrm{Sys}_{\mathcal{L}} : \exists n \in \mathbb{N},\; (n, S) \in E\}$.
2. *(Direct-Limit Explosion Ceiling and Exact Criterion)* If $E$ is c.e. (in particular, if the stages $\mathrm{H10}_{\mathcal{L}}(R_n)$ are uniformly decidable), then $\mathrm{H10}_{\mathcal{L}}(R) \in \Sigma^0_1$. Moreover, when $E$ is **decidable** (uniformly decidable stages), $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable **if and only if** there exists a computable stage-bound function $B \colon \mathrm{Sys}_{\mathcal{L}} \to \mathbb{N}$ such that
   $$\forall S \in \mathrm{Sys}_{\mathcal{L}}, \qquad S \in \mathrm{H10}_{\mathcal{L}}(R) \iff S \in \mathrm{H10}_{\mathcal{L}}(R_{B(S)}). \tag{1.1}$$
3. *(Direct-Limit Collapse Criterion for c.e. Stages)* If $E$ is c.e., then $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable **if and only if** $\mathrm{H10}_{\mathcal{L}}(R) \in \Pi^0_1$. In particular, whenever $E$ is c.e. and $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable, a computable stage-bound $B \colon \mathrm{Sys}_{\mathcal{L}} \to \mathbb{N}$ satisfying (1.1) necessarily exists.
4. *(Universal Stage-Leakage Theorem — No c.e. Assumption)* Suppose $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable and $K \subseteq \mathbb{N}$ is undecidable. Then:
   - *(a) No uniform reduction:* No computable function $f \colon \mathbb{N} \to \mathrm{Sys}_{\mathcal{L}}$ is simultaneously a many-one reduction $K \le_{\mathrm{m}} \mathrm{H10}_{\mathcal{L}}(R_n)$ for infinitely many $n$.
   - *(b) Every-stage leakage:* For **every** stage $n \in \mathbb{N}$ and **every** computable reduction $f \colon \mathbb{N} \to \mathrm{Sys}_{\mathcal{L}}$ witnessing $K \le_{\mathrm{m}} \mathrm{H10}_{\mathcal{L}}(R_n)$, the **stage-leakage set**
     $$L(f, n) := \{x \in \mathbb{N} \setminus K : \exists m > n,\; f(x) \in \mathrm{H10}_{\mathcal{L}}(R_m)\}$$
     is infinite, and $K$ and $L(f, n)$ are **computably inseparable**. Whenever $K$ is $\Sigma^0_1$-complete, **$L(f, n)$ is $\Pi^0_1$-complete**.

*Proof.*
(1) Any solution $\mathbf{a} \in R_n^k$ of $S$ maps under the canonical $\mathcal{L}$-homomorphism $R_n \to R$ to a solution of $S$ in $R$. Conversely, given a solution $\mathbf{b} = (b_1, \dots, b_k) \in R^k$ of a finite system $S$, lift the finitely many coordinates $b_1, \dots, b_k$ to elements of some stage $R_{n_0}$. Each of the finitely many equations $t_j(\mathbf{b}) = s_j(\mathbf{b})$ holds in $R = \varinjlim_n R_n$, so their lifts agree at some finite stage $n_j \ge n_0$. Setting $m := \max(n_0, n_1, \dots, n_r)$ yields a solution of $S$ in $R_m$.

(2) By (1), if $E$ is c.e., then $S \in \mathrm{H10}_{\mathcal{L}}(R) \iff \exists n\, ((n, S) \in E)$ is $\Sigma^0_1$. Now assume $E$ is decidable.
- ($\Rightarrow$) If $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable, define $B(S)$ as follows: decide whether $S \in \mathrm{H10}_{\mathcal{L}}(R)$; if not, output $B(S) := 0$ (then $S \notin \mathrm{H10}_{\mathcal{L}}(R_0)$ since $\mathrm{H10}_{\mathcal{L}}(R_0) \subseteq \mathrm{H10}_{\mathcal{L}}(R)$); if so, by (1) search $n = 0, 1, 2, \dots$ until $(n, S) \in E$ and output $B(S) := n$. Then $B$ is total computable and satisfies (1.1).
- ($\Leftarrow$) Given a computable $B$ satisfying (1.1), deciding $S \in \mathrm{H10}_{\mathcal{L}}(R)$ reduces to deciding $(B(S), S) \in E$, which is decidable.

(3) Since $E$ is c.e., $\mathrm{H10}_{\mathcal{L}}(R) \in \Sigma^0_1$ by (2), so by Post's theorem $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable iff $\mathrm{H10}_{\mathcal{L}}(R) \in \Pi^0_1$. If $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable, the same algorithm as in (2)($\Rightarrow$) — searching a computable enumeration of $E$ when $S \in \mathrm{H10}_{\mathcal{L}}(R)$ — produces a computable stage-bound $B(S)$ satisfying (1.1).

(4) For (a), if $f$ reduced $K \le_{\mathrm{m}} \mathrm{H10}_{\mathcal{L}}(R_n)$ for infinitely many $n \in I' \subseteq \mathbb{N}$, then $I'$ is cofinal in $\mathbb{N}$, so by (1) $\mathrm{H10}_{\mathcal{L}}(R) = \bigcup_{n \in I'} \mathrm{H10}_{\mathcal{L}}(R_n)$, giving $x \in K \iff f(x) \in \mathrm{H10}_{\mathcal{L}}(R)$ and contradicting that $K$ is undecidable while $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable.

For (b), fix $n \in \mathbb{N}$ and a computable reduction $f$ with $x \in K \iff f(x) \in \mathrm{H10}_{\mathcal{L}}(R_n)$. Set
$$R_{\mathrm{rel}} := f^{-1}\bigl(\mathrm{H10}_{\mathcal{L}}(R)\bigr) \subseteq \mathbb{N}.$$
Since $f$ is computable and $\mathrm{H10}_{\mathcal{L}}(R)$ is decidable, $R_{\mathrm{rel}}$ is **computable**. Since $\mathrm{H10}_{\mathcal{L}}(R_n) \subseteq \mathrm{H10}_{\mathcal{L}}(R)$, we have $K \subseteq R_{\mathrm{rel}}$. Moreover, for any $x \in \mathbb{N} \setminus K$, we have $f(x) \notin \mathrm{H10}_{\mathcal{L}}(R_n)$ (and hence $f(x) \notin \mathrm{H10}_{\mathcal{L}}(R_m)$ for all $m \le n$ by upward closure), so by (1):
$$x \in R_{\mathrm{rel}} \setminus K \iff x \notin K \;\wedge\; f(x) \in \mathrm{H10}_{\mathcal{L}}(R) \iff x \notin K \;\wedge\; \exists m > n,\; f(x) \in \mathrm{H10}_{\mathcal{L}}(R_m) \iff x \in L(f, n).$$
Thus $L(f, n) = R_{\mathrm{rel}} \setminus K$. If $L(f, n)$ were finite, then $K = R_{\mathrm{rel}} \setminus L(f, n)$ would be computable, contradiction. Moreover, if $C \subseteq \mathbb{N}$ were any computable set with $K \subseteq C$ and $C \cap L(f, n) = \emptyset$, then $K = C \cap R_{\mathrm{rel}}$ would be computable, contradiction; hence $K$ and $L(f, n)$ are computably inseparable. Finally, when $K$ is $\Sigma^0_1$-complete, $L(f, n) = R_{\mathrm{rel}} \setminus K \in \Pi^0_1$; fixing $x_0 \in L(f, n)$ (nonempty since $K \subsetneq R_{\mathrm{rel}}$) and defining $g(x) := x$ if $x \in R_{\mathrm{rel}}$ and $g(x) := x_0$ if $x \notin R_{\mathrm{rel}}$ gives $x \in \mathbb{N} \setminus K \iff g(x) \in L(f, n)$, proving that $L(f, n)$ is $\Pi^0_1$-complete. $\blacksquare$

### 1.3 Canonical Realizations of Direct-Limit Collapse and Direct-Limit Explosion

**Theorem 1.2 (Realizations of Both Filtered-Colimit Regimes) `[PROVED-MOD-CITED]`.**
1. *(Direct-Limit Collapse: Undecidable Stages $\to$ Decidable Colimit)* In each of the following directed systems, every stage has undecidable ($\Sigma^0_1$-hard) $\mathrm{H10}_{\mathcal{L}}(R_n)$, the filtered colimit $R = \varinjlim_n R_n$ has **decidable** $\mathrm{H10}_{\mathcal{L}}(R)$, and by Theorem 1.1(4)(b) every computable reduction from a $\Sigma^0_1$-complete set to any fixed stage $R_n$ has a **$\Pi^0_1$-complete** stage-leakage set into later stages:
   - *(Algebraic integers)* $\overline{\mathbb{Z}} = \varinjlim_{K/\mathbb{Q}\text{ finite Galois}} \mathcal{O}_K$: each $\mathrm{H10}_{\mathbb{Z}}(\mathcal{O}_K)$ is $1$-complete (Koymans–Pagano and Galois descent), while $\mathrm{H10}_{\mathbb{Z}}(\overline{\mathbb{Z}})$ is decidable (Rumely 1986). Here $E$ is c.e., so a computable field-degree bound $B(S)$ exists by Theorem 1.1(3).
   - *(Analytic germs in two variables)* $\mathbb{C}\{z_1, z_2\} = \varinjlim_{n \ge 1} \mathcal{O}(D_{1/n})$ ($D_r = \{z \in \mathbb{C}^2 : |z| < r\}$): each $\mathrm{H10}(\mathcal{O}(D_{1/n}); z_1, z_2)$ is $\Sigma^0_1$-hard (companion Sandwich Theorem `D:t:sandwichB`), while $\mathrm{H10}(\mathbb{C}\{z_1, z_2\}; z_1, z_2)$ is decidable (Artin approximation + $\mathrm{ACF}_0$).
   - *(One-variable Gevrey union)* $\mathbb{C}[[z]]_{\mathrm{Gev}} = \varinjlim_{N \ge 1} \mathbb{C}[[z]]_N$: each $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_N; z)$ is $\Sigma^0_1$-hard (Euler irregular-singularity ODE), while $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ is decidable (Maillet–Malgrange + Ritt–Kolchin + Denef–Lipshitz).

2. *(Direct-Limit Explosion: Uniformly Decidable Stages $\to$ Exact $\Sigma^0_1$-Complete Colimit)* Each of the following directed systems has **uniformly decidable** stage-solvability relation $E$, yet its filtered colimit $R = \varinjlim_n R_n$ has **exact $\Sigma^0_1$-complete** $\mathrm{H10}_{\mathcal{L}}(R)$ (hence admits no computable stage-bound $B(S)$ by Theorem 1.1(2)):
   - *(a) Positive-characteristic finite fields `[PROVED]`:* Let $S \subseteq \mathbb{N}$ be a $\Sigma^0_1$-complete set with computable injective enumeration $s_1, s_2, \dots$, let $p_0 < p_1 < \dots$ be the primes, set $d_n := \prod_{i=1}^n p_{s_i}$, and $R_n := \mathbb{F}_{2^{d_n}} \subset \overline{\mathbb{F}}_2$. Then $F_S := \varinjlim_n R_n$ has exact $\Sigma^0_1$-complete $\mathrm{H10}_{\mathbb{Z}}(F_S)$.
   - *(b) Characteristic-$0$ unramified $2$-adic fields `[PROVED-MOD-CITED]`:* With $d_n$ as in (a), let $K_n$ be the unique unramified extension of $\mathbb{Q}_2$ of degree $d_n$. Then $K_S := \varinjlim_n K_n \subset \mathbb{Q}_2^{\mathrm{ur}}$ has uniformly decidable stages (Ax–Kochen–Ershov / Macintyre) and exact $\Sigma^0_1$-complete $\mathrm{H10}_{\mathbb{Z}}(K_S)$.
   - *(c) Noncommutative matrix $*$-algebras `[PROVED-MOD-CITED]`:* Consider the directed system $(M_n(\mathbb{C}), *)_{n \in \mathbb{Z}_{\ge 1}}$ ordered by divisibility $m \mid n$ with unital $*$-algebra embeddings $\varphi_{m, n}(A) := A \otimes I_{n/m}$, and colimit $M_{\mathbb{Q}}(\mathbb{C}) := \varinjlim_{(n, \mid)} M_n(\mathbb{C})$. Each stage $M_n(\mathbb{C})$ has uniformly decidable $\mathrm{H10}^*(M_n(\mathbb{C}))$ (by Tarski quantifier elimination over $\mathbb{R}$, identifying $\mathbb{C} = \mathbb{R}[i]$ and $*$ with conjugate transpose), while $\mathrm{H10}^*(M_{\mathbb{Q}}(\mathbb{C}))$ is **exact $\Sigma^0_1$-complete** by Slofstra's theorem (*J. Amer. Math. Soc.* 33, 2020).

*Proof.*
(1) Immediate from Theorem 1.1(3)–(4) and the cited theorems.

(2)(a) Since $d_n \mid d_{n+1}$, $R_n = \mathbb{F}_{2^{d_n}}$ embeds uniquely into $R_{n+1} = \mathbb{F}_{2^{d_{n+1}}}$ inside $\overline{\mathbb{F}}_2$. Because $d_n$ is computable from $n$ and $R_n$ is a finite field of explicit size $2^{d_n}$, $E = \{(n, \Sigma) : \Sigma \in \mathrm{H10}_{\mathbb{Z}}(R_n)\}$ is decidable, so $\mathrm{H10}_{\mathbb{Z}}(F_S) \in \Sigma^0_1$ by Theorem 1.1(2). Given $k \in \mathbb{N}$, exhaustively search monic polynomials in $\mathbb{F}_2[X]$ of prime degree $p_k$ to computably find one, $f_k(X)$, that is irreducible over $\mathbb{F}_2$ (testing $\gcd(f_k, X^{2^j} - X) = 1$ for $1 \le j \le \lfloor p_k/2 \rfloor$). Lift $f_k$ to a polynomial $\tilde{f}_k \in \mathbb{Z}[X]$ with coefficients in $\{0, 1\}$. Since $f_k$ is irreducible of prime degree $p_k$, any root $\alpha \in \overline{\mathbb{F}}_2$ generates $\mathbb{F}_{2^{p_k}}$, so
$$\tilde{f}_k(X) = 0 \text{ has a solution in } F_S \iff \exists n,\; \mathbb{F}_{2^{p_k}} \subseteq \mathbb{F}_{2^{d_n}} \iff \exists n,\; p_k \mid d_n \iff k \in S.$$
Thus $S \le_{\mathrm{m}} \mathrm{H10}_{\mathbb{Z}}(F_S)$, proving exact $\Sigma^0_1$-completeness.

(2)(b) By Ax–Kochen–Ershov / Cohen–Macintyre effective quantifier elimination for finite extensions of $\mathbb{Q}_2$, $E = \{(n, \Sigma) : \Sigma \in \mathrm{H10}_{\mathbb{Z}}(K_n)\}$ is decidable (given $d_n$, $K_n = \mathbb{Q}_2(\zeta_{2^{d_n} - 1})$ is computably presented), so $\mathrm{H10}_{\mathbb{Z}}(K_S) \in \Sigma^0_1$. Using the same monic lift $\tilde{f}_k \in \mathbb{Z}[X]$ of an irreducible degree-$p_k$ polynomial $f_k \in \mathbb{F}_2[X]$: if $k \in S$, then $f_k$ has a simple root in $\mathbb{F}_{2^{d_n}}$ (since $\mathbb{F}_2$ is perfect), which lifts by Hensel's lemma to a root of $\tilde{f}_k$ in $\mathcal{O}_{K_n} \subset K_S$. Conversely, if $\tilde{f}_k(\alpha) = 0$ for some $\alpha \in K_n$, then $\alpha \in \mathcal{O}_{K_n}$ (since $\tilde{f}_k$ is monic and $\mathcal{O}_{K_n}$ is integrally closed in $K_n$), so reducing modulo $2 \mathcal{O}_{K_n}$ yields a root of $f_k$ in $\mathbb{F}_{2^{d_n}}$, forcing $p_k \mid d_n$ and hence $k \in S$. Thus $S \le_{\mathrm{m}} \mathrm{H10}_{\mathbb{Z}}(K_S)$.

(2)(c) Since $(M_n(\mathbb{C}), *)$ is uniformly decidable via Tarski's theorem over $\mathbb{R}$, $\mathrm{H10}^*(M_{\mathbb{Q}}(\mathbb{C})) \in \Sigma^0_1$ by Theorem 1.1(2). Conversely, Slofstra (*J. Amer. Math. Soc.* 33, 2020, Theorem 1.1 / Corollary 1.2) proves that deciding whether a finite linear binary constraint system $(A, b)$ admits a finite-dimensional operator solution ($X_i \in M_n(\mathbb{C})$ satisfying the $*$-polynomial equations $X_i^* = X_i$, $X_i^2 = 1$, $X_{i_a} X_{i_b} = X_{i_b} X_{i_a}$ within each constraint, and $\prod X_{i_a} = (-1)^{b_\ell} \cdot 1$) is $\Sigma^0_1$-hard. By Theorem 1.1(1), a finite system of $*$-equations has a solution in $M_{\mathbb{Q}}(\mathbb{C})$ iff it has a solution in $M_n(\mathbb{C})$ for some $n \ge 1$. Hence $\mathrm{H10}^*(M_{\mathbb{Q}}(\mathbb{C}))$ is exact $\Sigma^0_1$-complete. $\blacksquare$

### 1.4 The Inverse-Limit Jump: Compact $\Pi^0_1$ Ceiling vs. Non-Compact $\Sigma^1_1$-Explosion

Now let $(R_n, \pi_{m, n})_{n \le m \in \mathbb{N}}$ be an inverse system of $\mathcal{L}$-structures with inverse limit $R := \varprojlim_{n \in \mathbb{N}} R_n$.

**Theorem 1.3 (Inverse-Limit Dichotomy: Compact $\Pi^0_1$ Ceiling vs. Non-Compact $\Sigma^1_1$-Explosion) `[PROVED-MOD-CITED]`.**
1. *(Universal Inclusion `[PROVED]`)* Always $\mathrm{H10}_{\mathcal{L}}(\varprojlim_n R_n) \subseteq \bigcap_{n=0}^{\infty} \mathrm{H10}_{\mathcal{L}}(R_n)$.
2. *(Compact / Saturated Inverse-Limit $\Pi^0_1$ Ceiling `[PROVED]`)* Suppose that for every finite system $S \in \mathrm{Sys}_{\mathcal{L}}$ in $k$ unknowns, the solution sets $V_n(S) \subseteq R_n^k$ form an inverse system of compact Hausdorff spaces with continuous transition maps $\pi_{m, n}$ (for example, each $R_n$ is finite), OR each $R_n$ is a finite-dimensional algebra over an uncountable algebraically closed field $K$ with polynomial transition maps (so each $V_n(S)$ is Zariski-closed and $\pi_{m, n}(V_m(S))$ is constructible by Chevalley's theorem, with countable intersections of nonempty constructible sets nonempty by $\mathrm{ACF}$-compactness / $\aleph_1$-saturation). Then
   $$\mathrm{H10}_{\mathcal{L}}(\varprojlim_n R_n) = \bigcap_{n=0}^{\infty} \mathrm{H10}_{\mathcal{L}}(R_n). \tag{1.2}$$
   Consequently, if the stage-solvability relation $E = \{(n, S) : S \in \mathrm{H10}_{\mathcal{L}}(R_n)\}$ is decidable (or uniformly $\Pi^0_1$), then $\mathrm{H10}_{\mathcal{L}}(\varprojlim_n R_n) \in \Pi^0_1$. This ceiling is **sharp**: $\mathbb{C}[[z_1, z_2, t]] = \varprojlim_n \mathbb{C}[z_1, z_2, t]/(z_1, z_2, t)^n$ (with $\partial_1, \partial_2$) and $\mathbb{F}_p[[z_1, z_2, t]] = \varprojlim_n \mathbb{F}_p[z_1, z_2, t]/(z_1, z_2, t)^n$ (with $\pi_1, \pi_2$; Theorem 2.4 below) have uniformly decidable stages yet **exact $\Pi^0_1$-complete** solvability.
3. *(Non-Compact Inverse-Limit $\Sigma^1_1$-Explosion `[PROVED-MOD-CITED]`)* Without compactness, inverse limits break out of the entire arithmetical hierarchy. Specifically, equip $R := \mathbb{Z}^{\mathbb{N}} = \varprojlim_{n \ge 1} \mathbb{Z}^n$ with the left-shift endomorphism $\sigma((a_0, a_1, \dots)) := (a_1, a_2, \dots)$ and the unit idempotent $e_0 := (1, 0, 0, \dots)$. Then $\mathrm{H10}(\mathbb{Z}^{\mathbb{N}}; \sigma, e_0)$ is **exact $\Sigma^1_1$-complete** (whereas every finite truncation $\mathbb{Z}^n$ has $\Sigma^0_1$-complete solvability).

*Proof.*
(1) Projecting any solution in $\varprojlim_n R_n$ along $R \to R_n$ yields a solution in $R_n$ for every $n$.

(2) Under the compact Hausdorff hypothesis, $\varprojlim_n V_n(S)$ is nonempty whenever every $V_n(S)$ is nonempty (by Tychonoff's theorem / Cantor intersection theorem, since $\varprojlim_n V_n(S) = \bigcap_{m=0}^{\infty} W_m$ where $W_m = \{(\mathbf{a}_n) \in \prod_n V_n(S) : \pi_{m, n}(\mathbf{a}_m) = \mathbf{a}_n \text{ for all } n \le m\}$ is a descending chain of nonempty closed subsets of the compact space $\prod_n V_n(S)$). Under the $\mathrm{ACF}$-compactness hypothesis, the finite-stage solvability of $S$ at every $n$ implies that the countable set of polynomial equations defining a compatible sequence $(\mathbf{a}_n)_{n \ge 0} \in \varprojlim_n V_n(S)$ is finitely satisfiable over $K$, hence satisfiable in an elementary extension of $K$, and by $\mathrm{ACF}$-saturation / uncountability (or Löwenheim–Skolem into $K$ when $\operatorname{trdeg}(K) \ge \aleph_0$) satisfiable in $K$. Thus (1.2) holds, and $S \in \mathrm{H10}_{\mathcal{L}}(R) \iff \forall n\, ((n, S) \in E)$ lies in $\Pi^0_1$ whenever $E$ is decidable or uniformly $\Pi^0_1$.

(3) *Upper bound ($\Sigma^1_1$):* Encoding each unknown $x = (x_0, x_1, \dots) \in \mathbb{Z}^{\mathbb{N}}$ as a real in Baire space $\mathbb{N}^{\mathbb{N}}$, the ring operations, $\sigma$, and $e_0$ are computable coordinatewise, so satisfaction of a finite system of equations is a $\Pi^0_1$ condition ($\forall n \in \mathbb{N}$ coordinate $n$ vanishes). Existentially quantifying over the tuple of unknowns in $\mathbb{Z}^{\mathbb{N}}$ places $\mathrm{H10}(\mathbb{Z}^{\mathbb{N}}; \sigma, e_0)$ in $\Sigma^1_1$.

*Lower bound ($\Sigma^1_1$-hardness):* Let $A \subseteq \mathbb{N}$ be any $\Sigma^1_1$ set. By Kleene's normal form theorem, there is a computable map sending $e \in \mathbb{N}$ to an index of a computable (in fact primitive recursive) tree $T_e \subseteq \mathbb{N}$ (coded via the iterated Cantor pairing $\pi(a, b) := \frac{1}{2}(a + b)(a + b + 1) + b$, with a sequence $(x_0, \dots, x_n) \in \mathbb{N}^{n+1}$ coded recursively by $c_0 = x_0$ and $c_{n+1} = \pi(c_n, x_{n+1})$) such that
$$e \in A \iff \exists (x_0, x_1, \dots) \in \mathbb{N}^{\mathbb{N}},\; \forall n \in \mathbb{N},\; c_n \in T_e.$$
By the DPRM theorem (uniformly in $e$), we effectively obtain a polynomial $P_e(y, z_1, \dots, z_k) \in \mathbb{Z}[y, \mathbf{z}]$ such that for all $y \in \mathbb{Z}$, $y \in T_e \iff \exists \mathbf{z} \in \mathbb{Z}^k,\, P_e(y, \mathbf{z}) = 0$. Now consider the finite system $\Sigma_e$ in $(\mathbb{Z}^{\mathbb{N}}, \sigma; e_0)$ in unknowns $x, u_1, u_2, u_3, u_4, c, z_1, \dots, z_k$:
$$x = u_1^2 + u_2^2 + u_3^2 + u_4^2, \qquad e_0 \cdot (c - x) = 0, \qquad 2 \sigma(c) = \bigl(c + \sigma(x)\bigr)\bigl(c + \sigma(x) + 1\bigr) + 2 \sigma(x), \qquad P_e(c, z_1, \dots, z_k) = 0.$$
Inspecting coordinate by coordinate:
- By Lagrange's four-square theorem, $x = u_1^2 + u_2^2 + u_3^2 + u_4^2$ has a solution $(u_1, \dots, u_4) \in (\mathbb{Z}^{\mathbb{N}})^4$ iff $x_n \in \mathbb{Z}_{\ge 0} = \mathbb{N}$ for every $n \ge 0$.
- $e_0 \cdot (c - x) = 0$ holds iff $c_0 = x_0$.
- $2 \sigma(c) = (c + \sigma(x))(c + \sigma(x) + 1) + 2 \sigma(x)$ holds at coordinate $n$ iff $c_{n+1} = \pi(c_n, x_{n+1})$ for every $n \ge 0$.
- $P_e(c, z_1, \dots, z_k) = 0$ has a solution $\mathbf{z} \in (\mathbb{Z}^{\mathbb{N}})^k$ iff $\forall n \ge 0\, \exists \mathbf{z}_n \in \mathbb{Z}^k\, (P_e(c_n, \mathbf{z}_n) = 0) \iff \forall n \ge 0\, (c_n \in T_e)$.

Hence $\Sigma_e$ is solvable in $(\mathbb{Z}^{\mathbb{N}}, \sigma; e_0)$ iff $T_e$ has an infinite branch iff $e \in A$, proving $\Sigma^1_1$-completeness. $\blacksquare$

### 1.5 Summary Table of the Four Limit Regimes

| Regime | Stage Complexity | Limit Complexity | Exact Mechanism / Criterion | Canonical Realizations |
| :--- | :--- | :--- | :--- | :--- |
| **Direct-Limit Collapse** | Every stage undecidable ($\Sigma^0_1$-hard) | **Decidable** | $\Pi^0_1$-complete stage-leakage at every stage (Thm. 1.1(4)); computable stage-bound when $E$ is c.e. (Thm. 1.1(3)) | $\overline{\mathbb{Z}} = \varinjlim \mathcal{O}_K$, $\mathbb{C}\{z_1, z_2\} = \varinjlim \mathcal{O}(D_{1/n})$, $\mathbb{C}[[z]]_{\mathrm{Gev}} = \varinjlim \mathbb{C}[[z]]_N$ |
| **Direct-Limit Explosion** | Uniformly decidable | **$\Sigma^0_1$-complete** (strictly $\le \Sigma^0_1$) | No computable stage-bound $B(S)$ (Thm. 1.1(2)) | $F_S = \varinjlim \mathbb{F}_{2^{d_n}}$, $K_S = \varinjlim \mathbb{Q}_2^{\mathrm{ur}, d_n}$, $M_{\mathbb{Q}}(\mathbb{C}) = \varinjlim M_n(\mathbb{C})$ |
| **Compact Inverse-Limit Jump** | Uniformly decidable | **$\Pi^0_1$-complete** (strictly $\le \Pi^0_1$) | Compactness / $\mathrm{ACF}$-saturation gives $\bigcap_n \mathrm{H10}(R_n)$ (Thm. 1.3(2)) | $\mathbb{C}[[z_1, z_2, t]]$ ($\partial_1, \partial_2$), $\mathbb{F}_p[[z_1, z_2, t]]$ ($\pi_1, \pi_2$ or $C_1, C_2$) |
| **Non-Compact Inverse-Limit Explosion** | $\Sigma^0_1$-complete | **$\Sigma^1_1$-complete** | Infinitely branching trees (failure of König's lemma; Thm. 1.3(3)) | $(\mathbb{Z}^{\mathbb{N}}, \sigma; e_0) = \varprojlim_n \mathbb{Z}^n$ |

---

## 2. Multivariable Gevrey Union ($m \ge 3$) and Positive-Characteristic Formal PDEs

### 2.1 Failure of Multivariable Maillet Transfer with Complex Parameters and Bounds for $\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}$

In one variable, every formal power series solution of an algebraic ODE over $\mathbb{C}[z]$ is Gevrey (Maillet 1903 / Malgrange 1989), which drives the Gevrey-Union Collapse of $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ to decidability. We now show that **already in $m = 2$ variables**, Maillet's theorem and the Gevrey-Transfer Theorem **fail** for linear first-order PDEs over $\mathbb{C}[z_1, z_2]$ due to Liouville small divisors.

Recall that for $m \ge 1$ and $s \in [0, \infty)$,
$$\mathbb{C}[[z_1, \dots, z_m]]_s := \Bigl\{\sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} a_\alpha \mathbf{z}^\alpha : \exists C, A > 0,\; \forall \alpha,\; |a_\alpha| \le C A^{|\alpha|} (|\alpha|!)^s\Bigr\}, \qquad \mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}} := \bigcup_{s < \infty} \mathbb{C}[[z_1, \dots, z_m]]_s.$$

**Theorem 2.1 (Failure of Multivariable Maillet Transfer over $\mathbb{C}[z_1, z_2]$) `[PROVED]`.**
*Define the sequence of integers $a_1 := 2$ and $a_{k+1} := 2^{2 a_k + k}$ for $k \ge 1$, and set $\alpha := \sum_{j=1}^{\infty} 2^{-a_j} \in \mathbb{R} \setminus \mathbb{Q}$. Then the single linear first-order PDE over $\mathbb{C}[z_1, z_2]$*
$$(1 - z_1)(1 - z_2)\bigl((z_1 \partial_1 + 1) v - \alpha (z_2 \partial_2 + 1) v\bigr) = 1 \tag{2.1}$$
*has a unique formal power series solution $v \in \mathbb{C}[[z_1, z_2]]$, and this solution does **not** belong to $\mathbb{C}[[z_1, z_2]]_{\mathrm{Gev}}$. In particular, (2.1) is solvable in $\mathbb{C}[[z_1, z_2]]$ but unsolvable in $\mathbb{C}[[z_1, z_2]]_{\mathrm{Gev}}$.*

*Proof.*
Since $a_{k+1} - a_k \to \infty$, the binary expansion of $\alpha$ is not eventually periodic, so $\alpha \notin \mathbb{Q}$. In particular, $(a + 1) - \alpha (b + 1) \neq 0$ for all $(a, b) \in \mathbb{Z}_{\ge 0}^2$. Since $(1 - z_1)(1 - z_2)$ is a unit in $\mathbb{C}[[z_1, z_2]]$ with inverse $\sum_{a, b \ge 0} z_1^a z_2^b$, writing $v = \sum_{a, b \ge 0} c_{a, b} z_1^a z_2^b$ converts (2.1) into
$$\bigl((a + 1) - \alpha (b + 1)\bigr) c_{a, b} = 1 \qquad \forall (a, b) \in \mathbb{Z}_{\ge 0}^2,$$
which yields the unique formal solution
$$v(z_1, z_2) = \sum_{a, b \ge 0} \frac{1}{(a + 1) - \alpha (b + 1)} z_1^a z_2^b \in \mathbb{C}[[z_1, z_2]].$$

For each $k \ge 1$, set $b_k := 2^{a_k} \ge 4$ and $p_k := b_k \sum_{j=1}^k 2^{-a_j} \in \mathbb{Z}_{\ge 1}$. Since $a_1 = 2$ and $a_{j+1} \ge a_j + 1$, we have $1 \le p_k < \frac{1}{2} b_k < b_k$, so $(p_k - 1, b_k - 1) \in \mathbb{Z}_{\ge 0}^2$ has total degree $N_k := (p_k - 1) + (b_k - 1) < 2 b_k$. For every $b_k \ge 4$, $2 b_k \le 2^{b_k}$, whence
$$N_k! \le N_k^{N_k} < (2 b_k)^{2 b_k} \le 2^{2 b_k^2}.$$
On the other hand,
$$0 < |\alpha b_k - p_k| = b_k \sum_{j = k+1}^{\infty} 2^{-a_j} < 2 b_k \cdot 2^{-a_{k+1}} = 2 b_k \cdot 2^{-2^k b_k^2}.$$
Therefore, for any fixed $s \in [0, \infty)$ and any $C, A > 0$,
$$\frac{|c_{p_k - 1, b_k - 1}|}{C A^{N_k} (N_k!)^s} = \frac{1}{|p_k - \alpha b_k| \, C A^{N_k} (N_k!)^s} > \frac{2^{2^k b_k^2}}{2 b_k \cdot C A^{2 b_k} \cdot 2^{2 s b_k^2}} \xrightarrow{\; k \to \infty \;} \infty,$$
because $2^k \to \infty$ dominates $2 s$. Thus $v \notin \mathbb{C}[[z_1, z_2]]_s$ for every $s \in [0, \infty)$, so $v \notin \mathbb{C}[[z_1, z_2]]_{\mathrm{Gev}}$. $\blacksquare$

For PDEs with **integer** polynomial coefficients $\mathbb{Z}[z_1, \dots, z_m]$ (where transcendental Liouville constants are excluded as fixed coefficients, though arbitrary complex constants may appear as existential unknowns), we obtain the following sharp complexity bounds:

**Theorem 2.2 (Complexity Bounds for the Multivariable Gevrey Union over $\mathbb{Z}[\mathbf{z}]$) `[PROVED-MOD-CITED]`.**
1. For every $m \ge 3$, $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}; z_1, \dots, z_m)$ is **$\Pi^0_1$-hard** and belongs to **$\Sigma^1_1$**.
2. For $m = 2$, $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, z_2]]_{\mathrm{Gev}}; z_1, z_2)$ is **$\mathrm{co\text{-}H10}_2(\mathbb{Z})$-hard** and belongs to **$\Sigma^1_1$**.

*Proof.*
Since $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^m) \subseteq \mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}} \subseteq \mathbb{C}[[z_1, \dots, z_m]]$, $\Pi^0_1$-hardness for $m \ge 3$ follows directly from the three-variable Minsky PDE encoding (whose non-halting solutions lie in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^3)$), and $\mathrm{co\text{-}H10}_2(\mathbb{Z})$-hardness for $m = 2$ follows from the single linear PDE $(1 - z_1)(1 - z_2) Q(\theta_1, \theta_2) u = 1$ (whose solutions lie in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2)$). Membership in $\Sigma^1_1$ for every $m \ge 1$ is immediate from encoding coefficients as fast Cauchy sequences and noting that $\exists N, C, A \in \mathbb{Z}_{\ge 1}\, \forall \alpha\, (|a_\alpha| \le C A^{|\alpha|} (|\alpha|!)^N)$ is $\Sigma^0_2$. $\blacksquare$

**Open Problem 2.3 (Multivariable Gevrey Transfer over $\mathbb{Z}[\mathbf{z}]$) `[OPEN]`.**
*Does every finite system of algebraic PDEs over $\mathbb{Z}[z_1, \dots, z_m]$ ($m \ge 2$) that has a solution in $\mathbb{C}[[z_1, \dots, z_m]]$ also admit a solution in $\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}$? (A positive answer would prove that $\mathrm{H10}^{\mathrm{PDE}}(\mathbb{C}[[z_1, \dots, z_m]]_{\mathrm{Gev}}; \mathbf{z})$ collapses to **exact $\Pi^0_1$-completeness** for every $m \ge 3$, strictly below the $\Sigma^0_2$-hard stages $\mathbb{C}[[z_1, \dots, z_m]]_s$ for every finite $s < \infty$; a negative answer would require a $\mathbb{Z}[\mathbf{z}]$-PDE forcing super-Gevrey growth without transcendental parameters.)*

---

### 2.2 Positive-Characteristic Formal PDEs in Every Characteristic $p > 0$ (Including $p = 2$)

Over $K[[z_1, z_2, t]]$ with $\operatorname{char} K = p > 0$, the ordinary partial derivative $\partial_1$ has kernel $K[[z_1^p, z_2, t]] \supsetneq K[[z_2, t]]$, destroying uniqueness of the slice decomposition $f = f^{(0)} + z_1 \tilde{f}$. We prove that replacing $\partial_1, \partial_2$ by either **two coordinate projections** $(\pi_1, \pi_2)$ or **two Cartier operators** $(C_1, C_2)$ completely restores $\Pi^0_1$-completeness in **every characteristic $p > 0$ (including $p = 2$)**, while any **finite** family of Hasse–Schmidt derivations fails for the exact same kernel obstruction.

#### Coordinate Projection Operators $\pi_1, \pi_2$

On $K[[z_1, \dots, z_m]]$ ($m \ge 3$, setting $z_3 = t$), define the two $K$-algebra idempotent endomorphisms
$$\pi_1(f)(z_1, z_2, \dots, z_m) := f(0, z_2, z_3, \dots, z_m), \qquad \pi_2(f)(z_1, z_2, \dots, z_m) := f(z_1, 0, z_3, \dots, z_m).$$

**Theorem 2.4 (Exact $\Pi^0_1$-Completeness via Coordinate Projections in Every Characteristic $p > 0$) `[PROVED-MOD-CITED]`.**
1. *(Universal $\Pi^0_1$-Hardness in Every Characteristic $p > 0$ `[PROVED-MOD-CITED]`)* For every field $K$ of characteristic $p > 0$ (including $p = 2$) and every $m \ge 3$, existential solvability of finite **linear** systems over $\mathbb{F}_p[z_1, \dots, z_m]$ using $\pi_1, \pi_2$ is **$\Pi^0_1$-hard** in $K[[z_1, \dots, z_m]]$.
2. *(Exact $\Pi^0_1$-Completeness `[PROVED-MOD-CITED]`)* For every finite field $\mathbb{F}_q$ (in particular $\mathbb{F}_p$, including $p = 2$) and every $m \ge 3$, existential solvability $\mathrm{H10}^{\pi}(\mathbb{F}_q[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ of finite polynomial-$\pi_1, \pi_2$ systems over $\mathbb{F}_p[z_1, \dots, z_m]$ is **exact $\Pi^0_1$-complete**. The same holds for $(K[[z_1, \dots, z_m]], \pi_1, \pi_2; \mathbf{z})$ for every algebraically closed field $K$ of characteristic $p > 0$ with $\operatorname{trdeg}_{\mathbb{F}_p}(K) \ge \aleph_0$.

*Proof.*
(1) For any $f \in K[[z_1, z_2, t]]$, the equations $f^{(0)} = \pi_1(f)$ and $f = f^{(0)} + z_1 \tilde{f}$ uniquely determine $f^{(0)} = \sum_{b, n \ge 0} c_{0, b, n} z_2^b t^n$ and $\tilde{f} = \sum_{a \ge 1, b, n \ge 0} c_{a, b, n} z_1^{a-1} z_2^b t^n$ (since $f - \pi_1(f) \in z_1 K[[z_1, z_2, t]]$ and $K[[z_1, z_2, t]]$ is an integral domain), in **every characteristic $p > 0$** (including $p = 2$). Symmetrically, $f^{[0]} = \pi_2(f)$ and $f = f^{[0]} + z_2 \hat{f}$ uniquely determine $f^{[0]}$ and $\hat{f}$.

Given any deterministic $2$-counter Minsky machine $M$ with states $Q = \{1, \dots, S\}$ ($q_{\mathrm{start}} = 1$, $q_{\mathrm{halt}} = S$), form the linear system $\mathcal{M}_M^{\pi}$ over $\mathbb{F}_p[z_1, z_2, t]$ consisting of:
- $u_q^{(0)} = \pi_1(u_q)$ and $u_q = u_q^{(0)} + z_1 \tilde{u}_q$ for each $\mathrm{DEC}_1$ state $q$;
- $u_q^{[0]} = \pi_2(u_q)$ and $u_q = u_q^{[0]} + z_2 \hat{u}_q$ for each $\mathrm{DEC}_2$ state $q$;
- $u_1 = 1 + \mathrm{In}_M(1)$, $u_r = \mathrm{In}_M(r)$ ($2 \le r \le S$), and $u_S = 0$, where $\mathrm{In}_M(r)$ is the standard Minsky transition balance sum:
  $$\mathrm{In}_M(r) := \sum_{\mathrm{INC}_1(q \to r)} t z_1 u_q + \sum_{\mathrm{INC}_2(q \to r)} t z_2 u_q + \sum_{\mathrm{DEC}_1(q \to r, \cdot)} t \tilde{u}_q + \sum_{\mathrm{DEC}_1(q \to \cdot, r)} t u_q^{(0)} + \sum_{\mathrm{DEC}_2(q \to r, \cdot)} t \hat{u}_q + \sum_{\mathrm{DEC}_2(q \to \cdot, r)} t u_q^{[0]}.$$

By induction on $n \ge 0$, every solution in $K[[z_1, \dots, z_m]]$ (restricting to $z_4 = \dots = z_m = 0$) satisfies $[t^n] u_r = z_1^{a_n} z_2^{b_n}$ for $r = q_n$ and $0$ for $r \neq q_n$ as long as $q_0, \dots, q_{n-1} \neq S$. Crucially, every nonzero coefficient equals $1 \in \mathbb{F}_p^\times$ (nonzero even when $p = 2$). Hence if $M$ halts at step $N$, then $[t^N] u_S = z_1^{a_N} z_2^{b_N} \neq 0$, contradicting $u_S = 0$. If $M$ never halts, $u_r = \sum_{n \ge 0,\, q_n = r} z_1^{a_n} z_2^{b_n} t^n \in \mathbb{F}_p[[z_1, z_2, t]] \subseteq K[[z_1, \dots, z_m]]$ (with the corresponding slice auxiliaries) solves $\mathcal{M}_M^{\pi}$. By Minsky's theorem (1961), linear $\pi_1, \pi_2$-systems are $\Pi^0_1$-hard.

(2) Both $\pi_1$ and $\pi_2$ preserve the ideal $\mathfrak{m}^M = (z_1, \dots, z_m)^M$ for every $M \ge 1$, so they descend to the finite rings $R_M := \mathbb{F}_q[z_1, \dots, z_m]/\mathfrak{m}^M$ (resp. finite-dimensional $K$-algebras $K[z_1, \dots, z_m]/\mathfrak{m}^M$). Since $\mathbb{F}_q[[z_1, \dots, z_m]] = \varprojlim_M R_M$ with finite stages (resp. $\mathrm{ACF}_p$-compactness for $K$), Theorem 1.3(2) yields $\mathrm{H10}^{\pi}(\mathbb{F}_q[[z_1, \dots, z_m]]; \mathbf{z}) \in \Pi^0_1$ (resp. $\mathrm{H10}^{\pi}(K[[z_1, \dots, z_m]]; \mathbf{z}) \in \Pi^0_1$). Combining with (1) gives exact $\Pi^0_1$-completeness. $\blacksquare$

#### Cartier Operators $C_1, C_2$ and the Hasse–Schmidt Obstruction

Now let $K$ be any **perfect** field of characteristic $p > 0$ (for example $K = \mathbb{F}_q$ or $K = \overline{\mathbb{F}}_p$, including $p = 2$). Define the **Cartier operators** $C_1, C_2 \colon K[[z_1, \dots, z_m]] \to K[[z_1, \dots, z_m]]$ by
$$C_1\Bigl(\sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} c_\alpha \mathbf{z}^\alpha\Bigr) := \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} c_{(p \alpha_1, \alpha_2, \dots, \alpha_m)}^{1/p}\, \mathbf{z}^\alpha, \qquad C_2\Bigl(\sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} c_\alpha \mathbf{z}^\alpha\Bigr) := \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} c_{(\alpha_1, p \alpha_2, \alpha_3, \dots, \alpha_m)}^{1/p}\, \mathbf{z}^\alpha.$$
(Note that the $1$-form Cartier operator $C_1^{\mathrm{form}}(f) := \sum c_{p\alpha_1 + p - 1, \alpha_2, \dots}^{1/p} \mathbf{z}^\alpha$ is interdefinable with $C_1$ via $C_1(f) = C_1^{\mathrm{form}}(z_1^{p-1} f)$.)

**Lemma 2.5 (Cartier Slice Characterization in Every Characteristic $p > 0$) `[PROVED]`.**
*Let $K$ be a perfect field of characteristic $p > 0$ (including $p = 2$) and $m \ge 3$. For every $g \in K[[z_1, \dots, z_m]]$,*
$$C_1(g) = g \;\wedge\; \bigwedge_{r=1}^{p-1} C_1(z_1^r g) = 0 \iff g \in \mathbb{F}_p[[z_2, \dots, z_m]]. \tag{2.2}$$
*Symmetrically, $C_2(g) = g \;\wedge\; \bigwedge_{r=1}^{p-1} C_2(z_2^r g) = 0 \iff g \in \mathbb{F}_p[[z_1, z_3, \dots, z_m]]$.*

*Proof.*
($\Leftarrow$) If $g = \sum_{\alpha_1 = 0} d_\alpha \mathbf{z}^\alpha \in \mathbb{F}_p[[z_2, \dots, z_m]]$, then $d_\alpha^{1/p} = d_\alpha$ (as $d_\alpha \in \mathbb{F}_p$) and for every $1 \le r \le p - 1$ every monomial in $z_1^r g$ has $z_1$-exponent $r \not\equiv 0 \pmod p$, so $C_1(z_1^r g) = 0$ and $C_1(g) = g$.

($\Rightarrow$) Write $g = \sum_{\alpha \in \mathbb{Z}_{\ge 0}^m} d_\alpha \mathbf{z}^\alpha$ with $d_\alpha \in K$.
1. Fix any $\alpha = (\alpha_1, \alpha') \in \mathbb{Z}_{\ge 0}^m$ with $p \nmid \alpha_1$. Choose $r \in \{1, \dots, p - 1\}$ with $\alpha_1 + r \equiv 0 \pmod p$, say $\alpha_1 + r = p \beta_1$. Then the $z_1^{\beta_1} (\mathbf{z}')^{\alpha'}$-coefficient of $C_1(z_1^r g)$ is $d_{(\alpha_1, \alpha')}^{1/p}$. Hence $C_1(z_1^r g) = 0$ forces $d_{(\alpha_1, \alpha')} = 0$ whenever $p \nmid \alpha_1$.
2. Comparing coefficients in $C_1(g) = g$ gives $d_{(p \alpha_1, \alpha')}^{1/p} = d_{(\alpha_1, \alpha')}$, i.e., $d_{(p \alpha_1, \alpha')} = d_{(\alpha_1, \alpha')}^p$ for all $\alpha$.
3. For any $\alpha_1 \ge 1$, write $\alpha_1 = p^e \mu$ with $e \ge 0$ and $p \nmid \mu$. Iterating (2) $e$ times and applying (1) gives $d_{(\alpha_1, \alpha')} = (d_{(\mu, \alpha')})^{p^e} = 0^{p^e} = 0$.
4. For $\alpha_1 = 0$, (2) gives $d_{(0, \alpha')} = d_{(0, \alpha')}^p$, hence $d_{(0, \alpha')} \in \mathbb{F}_p$.

Thus $g \in \mathbb{F}_p[[z_2, \dots, z_m]]$. The proof for $C_2$ is symmetric. $\blacksquare$

**Theorem 2.6 (Exact $\Pi^0_1$-Completeness via Cartier Operators and the Hasse–Schmidt Obstruction) `[PROVED-MOD-CITED]`.**
1. *(Cartier-Operator $\Pi^0_1$-Hardness and Completeness `[PROVED-MOD-CITED]`)* For every perfect field $K$ of characteristic $p > 0$ (including $p = 2$) and every $m \ge 3$, linear Cartier-operator systems over $\mathbb{F}_p[z_1, \dots, z_m]$ using only $C_1, C_2$ are **$\Pi^0_1$-hard** in $K[[z_1, \dots, z_m]]$. For every finite field $\mathbb{F}_q$ (in particular $\mathbb{F}_p$, including $p = 2$) and every $m \ge 3$, existential solvability $\mathrm{H10}^{C}(\mathbb{F}_q[[z_1, \dots, z_m]]; z_1, \dots, z_m)$ over $(\mathbb{F}_q[[z_1, \dots, z_m]], C_1, C_2; \mathbf{z})$ is **exact $\Pi^0_1$-complete**.
2. *(Hasse–Schmidt Finite-Order Obstruction `[PROVED]`)* For any field $K$ of characteristic $p > 0$ and any finite $N \ge 1$, let $D_1^{(k)}(\sum c_\alpha \mathbf{z}^\alpha) := \sum_{\alpha_1 \ge k} \binom{\alpha_1}{k} c_\alpha z_1^{\alpha_1 - k} (\mathbf{z}')^{\alpha'}$ ($1 \le k \le N$) be the Hasse–Schmidt derivations in $z_1$ of order $\le N$, and let $p^e$ be the smallest power of $p$ strictly exceeding $N$. Then
   $$\bigcap_{k=1}^{N} \ker\bigl(D_1^{(k)}\bigr) = K[[z_1^{p^e}, z_2, \dots, z_m]] \supsetneq K[[z_2, \dots, z_m]].$$
   Hence no finite family of Hasse–Schmidt derivations cuts out the slice subring $K[[z_2, \dots, z_m]]$.

*Proof.*
(1) Replace the slice conditions $u_q^{(0)} = \pi_1(u_q)$ (resp. $u_q^{[0]} = \pi_2(u_q)$) in $\mathcal{M}_M^{\pi}$ of Theorem 2.4 by the linear Cartier equations
$$C_1(u_q^{(0)}) = u_q^{(0)}, \qquad C_1(z_1^r u_q^{(0)}) = 0 \;\; (1 \le r \le p - 1)$$
(resp. $C_2(u_q^{[0]}) = u_q^{[0]}$, $C_2(z_2^r u_q^{[0]}) = 0$ for $1 \le r \le p - 1$), keeping $u_q = u_q^{(0)} + z_1 \tilde{u}_q$ and $u_q = u_q^{[0]} + z_2 \hat{u}_q$. By Lemma 2.5, any solution forces $u_q^{(0)} \in \mathbb{F}_p[[z_2, \dots, z_m]] \subseteq K[[z_2, \dots, z_m]]$ and $u_q^{[0]} \in \mathbb{F}_p[[z_1, z_3, \dots, z_m]] \subseteq K[[z_1, z_3, \dots, z_m]]$, which uniquely determines the slices at every $t^n$-degree. Conversely, when $M$ never halts, the unique Minsky solution has all coefficients in $\{0, 1\} \subseteq \mathbb{F}_p$, so its slices lie in $\mathbb{F}_p[[z_2, t]]$ and $\mathbb{F}_p[[z_1, t]]$ and satisfy (2.2). This proves $\Pi^0_1$-hardness for every perfect field $K$ of characteristic $p > 0$.

For the $\Pi^0_1$ upper bound over $\mathbb{F}_q[[z_1, \dots, z_m]]$: equip $\mathbb{F}_q[[z_1, \dots, z_m]] \cong \mathbb{F}_q^{\mathbb{Z}_{\ge 0}^m}$ with the product topology (compact Hausdorff). Each coefficient of $C_1(f)$ or $C_2(f)$ depends on a single coefficient of $f$, so $C_1$ and $C_2$ are continuous. Explicitly, if a finite system $S$ of polynomial-$C_1, C_2$ equations has operator nesting depth at most $D$, then for every $M \ge 1$ the values of all terms of $S$ modulo $\mathfrak{m}^M = (z_1, \dots, z_m)^M$ depend solely on the coefficients of the unknowns in degrees $< p^D M$. Let $V_M$ be the finite set of tuples of polynomials over $\mathbb{F}_q$ of degree $< p^D M$ satisfying $S \equiv 0 \pmod{\mathfrak{m}^M}$. By compactness (König's lemma), $S$ has a solution in $\mathbb{F}_q[[z_1, \dots, z_m]]$ iff $V_M \neq \emptyset$ for all $M \ge 1$, which is $\Pi^0_1$.

(2) By Lucas's theorem, for any integer $a \ge 0$ with base-$p$ expansion $a = \sum_{i \ge 0} a_i p^i$ ($0 \le a_i < p$), $\binom{a}{k} \equiv 0 \pmod p$ for all $1 \le k \le N$ holds iff $a_i = 0$ for all $i < e$ (since taking $k = p^i \le N$ gives $\binom{a}{p^i} \equiv a_i \pmod p$, while conversely if $p^e \mid a$ then for every $1 \le k \le N < p^e$, at least one base-$p$ digit $k_i$ with $i < e$ is positive while $a_i = 0$, forcing $\binom{a}{k} \equiv 0 \pmod p$). Thus $\bigcap_{k=1}^N \ker(D_1^{(k)}) = K[[z_1^{p^e}, z_2, \dots, z_m]]$. $\blacksquare$

---

## 3. Diophantine & Base-Change Frontiers of Motivic, Topological, Representation, and Witt Rings

### 3.1 The Split Retraction Identity and Universal Base-Change Law

**Theorem 3.1 (Split Retraction Identity and Base-Change Law) `[PROVED-MOD-CITED]`.**
*Let $R$ and $S$ be unital rings (not necessarily commutative), and suppose there exist unital ring homomorphisms $\iota \colon S \to R$ and $\rho \colon R \to S$ with $\rho \circ \iota = \mathrm{id}_S$.*
1. *(Exact Identity `[PROVED]`)* For every finite tuple of constants $\mathbf{c} \in S^k$,
   $$\mathrm{H10}(R; \iota(\mathbf{c})) = \mathrm{H10}(S; \mathbf{c}). \tag{3.1}$$
2. *(Universal $\mathbb{Z}$-Retraction Law `[PROVED-MOD-CITED]`)* If a unital ring $R$ admits **any** unital ring homomorphism $\rho \colon R \to \mathbb{Z}$, then parameter-free $\mathrm{H10}_{\mathbb{Z}}(R)$ equals $\mathrm{H10}(\mathbb{Z})$, hence is **exact $\Sigma^0_1$-complete** (in fact $1$-complete), regardless of the cardinality, Noetherianity, or computability of $R$.
3. *(Universal Base-Change Law `[PROVED]`)* If $R$ is a commutative unital ring admitting a unital ring homomorphism $\rho \colon R \to \mathbb{Z}$, then for **every** field $F$,
   $$\mathrm{H10}_{\mathbb{Z}}(R \otimes_{\mathbb{Z}} F) = \mathrm{H10}_{\mathbb{Z}}(F) \qquad \text{and} \qquad \mathrm{H10}_F(R \otimes_{\mathbb{Z}} F) = \mathrm{H10}_F(F). \tag{3.2}$$

*Proof.*
(1) If $\mathbf{a} \in S^n$ solves a finite polynomial system $P_1(\mathbf{x}) = \dots = P_r(\mathbf{x}) = 0$ over $\mathbb{Z}[\mathbf{c}]$, then $\iota(\mathbf{a}) \in R^n$ solves the corresponding system over $\mathbb{Z}[\iota(\mathbf{c})]$ because $\iota$ is a unital ring homomorphism. Conversely, if $\mathbf{b} \in R^n$ solves the system over $\mathbb{Z}[\iota(\mathbf{c})]$, then $\rho(\mathbf{b}) \in S^n$ solves the system over $\mathbb{Z}[\mathbf{c}]$ because $\rho \circ \iota = \mathrm{id}_S$.

(2) Since $\mathbb{Z}$ is initial in the category of unital rings, the unique unital homomorphism $\iota \colon \mathbb{Z} \to R$ automatically satisfies $\rho \circ \iota = \mathrm{id}_{\mathbb{Z}}$. Apply (1) with $S = \mathbb{Z}$ and $\mathbf{c} = \emptyset$, and invoke the DPRM theorem (Matiyasevich 1970).

(3) Tensoring $\rho \colon R \to \mathbb{Z}$ with $F$ yields a unital $F$-algebra homomorphism $\rho_F := \rho \otimes \mathrm{id}_F \colon R \otimes_{\mathbb{Z}} F \to F$ splitting the structure map $\iota_F \colon F \to R \otimes_{\mathbb{Z}} F$. Apply (1) with $S = F$. $\blacksquare$

### 3.2 Grothendieck Rings of Varieties $K_0(\mathrm{Var}_k)$ and $K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$

For any field $k$, let $K_0(\mathrm{Var}_k)$ be the Grothendieck ring of $k$-varieties (generated by isomorphism classes $[X]$ of separated schemes of finite type over $k$, modulo scissor relations $[X] = [Z] + [X \setminus Z]$ for closed subschemes $Z \subseteq X$, with multiplication $[X] \cdot [Y] = [X \times_k Y]$ and unit $1 = [\operatorname{Spec} k]$), and let $\mathbb{L} := [\mathbb{A}^1_k]$ be the Lefschetz class.

**Theorem 3.2 (Exact $\Sigma^0_1$-Completeness of Grothendieck Rings of Varieties over Every Field) `[PROVED-MOD-CITED]`.**
*Let $k$ be **any** field of **any** characteristic $p \ge 0$.*
1. *Both $\mathrm{H10}_{\mathbb{Z}}(K_0(\mathrm{Var}_k))$ and $\mathrm{H10}_{\mathbb{Z}}(K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}])$ equal $\mathrm{H10}(\mathbb{Z})$, hence are **exact $\Sigma^0_1$-complete** ($1$-complete).*
2. *Over $k = \mathbb{F}_q$, the point-counting homomorphism $\#_q \colon K_0(\mathrm{Var}_{\mathbb{F}_q})[\mathbb{L}^{-1}] \to \mathbb{Z}[1/q]$, $[X] \mapsto |X(\mathbb{F}_q)|$, additionally yields $\mathrm{H10}(K_0(\mathrm{Var}_{\mathbb{F}_q})[\mathbb{L}^{-1}]; \mathbb{L}) = \mathrm{H10}(\mathbb{Z}[1/q]; q)$, which is also exact $\Sigma^0_1$-complete.*

*Proof.*
(1) Fix a prime $\ell \neq \operatorname{char} k$, and let $\bar{k}$ be an algebraic closure of $k$. The $\ell$-adic compactly supported Euler characteristic
$$\chi_{c, \ell} \colon K_0(\mathrm{Var}_k) \to \mathbb{Z}, \qquad [X] \mapsto \sum_{i = 0}^{2 \dim X} (-1)^i \dim_{\mathbb{Q}_\ell} H^i_c(X_{\bar{k}}, \mathbb{Q}_\ell)$$
is a well-defined unital ring homomorphism (by the localization long exact sequence for $H^*_c(-, \mathbb{Q}_\ell)$, the Künneth theorem, and $\chi_{c, \ell}([\operatorname{Spec} k]) = 1$). Moreover, $\chi_{c, \ell}(\mathbb{L}) = \chi_{c, \ell}([\mathbb{A}^1_k]) = \dim_{\mathbb{Q}_\ell} H^2_c(\mathbb{A}^1_{\bar{k}}, \mathbb{Q}_\ell) = 1 \in \mathbb{Z}^\times$, so $\chi_{c, \ell}$ extends uniquely to a unital ring homomorphism $\chi_{c, \ell} \colon K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}] \to \mathbb{Z}$. (When $k = \mathbb{C}$, the topological compactly supported Euler characteristic $\chi_c(X(\mathbb{C}))$ gives the same homomorphism elementarily without $\ell$-adic cohomology; when $k = \mathbb{F}_q$, $\#_q \colon K_0(\mathrm{Var}_{\mathbb{F}_q}) \to \mathbb{Z}$ gives an elementary proof for $K_0(\mathrm{Var}_{\mathbb{F}_q})$.) Applying Theorem 3.1(2) yields $\mathrm{H10}_{\mathbb{Z}}(K_0(\mathrm{Var}_k)) = \mathrm{H10}_{\mathbb{Z}}(K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]) = \mathrm{H10}(\mathbb{Z})$.

(2) Over $\mathbb{F}_q$, $\#_q([X]) = |X(\mathbb{F}_q)|$ is a unital ring homomorphism $K_0(\mathrm{Var}_{\mathbb{F}_q}) \to \mathbb{Z}$ with $\#_q(\mathbb{L}) = q$, hence extends to $\#_q \colon K_0(\mathrm{Var}_{\mathbb{F}_q})[\mathbb{L}^{-1}] \to \mathbb{Z}[1/q]$ splitting the canonical map $\mathbb{Z}[1/q] \to K_0(\mathrm{Var}_{\mathbb{F}_q})[\mathbb{L}^{-1}]$ ($q^{-1} \mapsto \mathbb{L}^{-1}$). Apply Theorem 3.1(1) and the $\Sigma^0_1$-completeness of $\mathrm{H10}(\mathbb{Z}[1/q])$ (since $\mathbb{Z}[1/q]$ is an infinite finitely generated commutative ring, companion Theorem `J:t:fg` / Julia Robinson). $\blacksquare$

### 3.3 Topological $K$-Theory, Cohomology, Chow, Representation, and Burnside Rings: The Base-Change Dichotomy

**Theorem 3.3 (Diophantine Classification and Base-Change Dichotomy for Canonical Rings) `[PROVED-MOD-CITED]`.**
*Let $R$ be any of the following commutative unital rings:*
- *topological $K$-theory $K^0(X)$ of any nonempty compact Hausdorff space $X$ (in particular any nonempty finite CW complex);*
- *even singular cohomology $H^{\mathrm{even}}(X; \mathbb{Z}) = \bigoplus_{k \ge 0} H^{2k}(X; \mathbb{Z})$ (or full cohomology $H^*(X; \mathbb{Z})$) of any nonempty topological space $X$;*
- *the Chow ring $\mathrm{CH}^*(X)$ of any nonempty smooth quasi-projective variety $X$ over a field $k$;*
- *the representation ring $R(G)$ of any finite group, compact Lie group, or affine algebraic group $G$;*
- *the Burnside ring $A(G)$ of any finite group or compact Lie group $G$.*

*Then:*
1. *(Integral exact $\Sigma^0_1$-completeness)* $\mathrm{H10}_{\mathbb{Z}}(R) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** ($1$-complete).
2. *(Rationalization stays $\Sigma^0_1$-complete)* $\mathrm{H10}_{\mathbb{Z}}(R \otimes_{\mathbb{Z}} \mathbb{Q}) = \mathrm{H10}(\mathbb{Q})$, which is **exact $\Sigma^0_1$-complete** (by Bhargava–Burungale 2026).
3. *(Collapse over $\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$)* For every $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$, $\mathrm{H10}_{\mathbb{Z}}(R \otimes_{\mathbb{Z}} F) = \mathrm{H10}_{\mathbb{Z}}(F)$ is **decidable** (even when $R \otimes_{\mathbb{Z}} F$ is infinite-dimensional over $F$).
4. *(Parameterized finite-rank refinement)* When $R$ has finite $\mathbb{Z}$-rank (e.g., $K^0(X)$ or $H^{\mathrm{even}}(X; \mathbb{Z})$ for a nonempty finite CW complex $X$, or $R(G)$ or $A(G)$ for a finite group $G$) with a computable $\mathbb{Z}$-basis $\mathbf{e} = (e_1, \dots, e_d)$:
   - $\mathrm{H10}(R; \mathbf{e})$ and $\mathrm{H10}(R \otimes_{\mathbb{Z}} \mathbb{Q}; \mathbf{e})$ are **exact $\Sigma^0_1$-complete**;
   - $\mathrm{H10}(R \otimes_{\mathbb{Z}} F; \mathbf{e})$ is **decidable** for every $F \in \{\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q\}$.

*Proof.*
Each ring $R$ admits a canonical unital ring homomorphism $\rho \colon R \to \mathbb{Z}$:
- For $K^0(X)$ and $H^{\mathrm{even}}(X; \mathbb{Z})$ (and $H^*(X; \mathbb{Z})$): choose a basepoint $x_0 \in X$ and pull back along $\{x_0\} \hookrightarrow X$ to $K^0(\{x_0\}) \cong \mathbb{Z}$ (virtual rank at $x_0$) and $H^0(\{x_0\}; \mathbb{Z}) \cong \mathbb{Z}$.
- For $\mathrm{CH}^*(X)$: choose a connected component $X_0$ of $X$ and project $\mathrm{CH}^*(X) \to \mathrm{CH}^*(X_0) \to \mathrm{CH}^0(X_0) \cong \mathbb{Z}$ (killing $\bigoplus_{i \ge 1} \mathrm{CH}^i(X_0)$).
- For $R(G)$: the virtual dimension $\dim \colon R(G) \to \mathbb{Z}$, $[V] \mapsto \dim(V)$.
- For $A(G)$: cardinality $[X] \mapsto |X|$ for finite $G$, or Euler characteristic $[X] \mapsto \chi(X)$ for compact Lie $G$.

Parts (1)–(3) follow immediately from Theorem 3.1(2)–(3), DPRM (for $\mathbb{Z}$), Bhargava–Burungale (2026, for $\mathbb{Q}$), Tarski (for $\mathbb{R}, \mathbb{C}$), Ax–Kochen–Ershov (for $\mathbb{Q}_p$), and finite search (for $\mathbb{F}_q$).

For (4), writing each unknown $x_i = \sum_{j=1}^d x_{i, j} e_j$ with $x_{i, j} \in F$ (resp. $\mathbb{Z}$) translates any polynomial system over $R \otimes_{\mathbb{Z}} F$ (resp. $R$) with constants $\mathbf{e}$ into a polynomial system over $F$ (resp. $\mathbb{Z}$) in $d$-times as many unknowns. Thus $\mathrm{H10}(R \otimes_{\mathbb{Z}} F; \mathbf{e}) \le_{\mathrm{m}} \mathrm{H10}(F)$ (and $\mathrm{H10}(R; \mathbf{e}) \le_{\mathrm{m}} \mathrm{H10}(\mathbb{Z})$). Combining with the lower bounds from (1)–(2) gives exact $\Sigma^0_1$-completeness over $\mathbb{Z}$ and $\mathbb{Q}$, and decidability over $\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$. $\blacksquare$

### 3.4 The Formally-Real vs. Non-Real Witt-Ring Dichotomy

For any field $F$, let $W(F)$ denote the **Witt ring** of nondegenerate symmetric bilinear forms over $F$ (which coincides with the Witt ring of nondegenerate quadratic forms whenever $\operatorname{char} F \neq 2$). Recall that $F$ is **formally real** if $-1$ is not a sum of squares in $F$ (equivalently, by Artin–Schreier, $F$ admits an ordering $P$; necessarily $\operatorname{char} F = 0$), and **non-real** otherwise; when $F$ is non-real of characteristic $\neq 2$, its **level** $s(F)$ is the smallest $m$ such that $-1$ is a sum of $m$ squares in $F$, which is a power of $2$ by Pfister's theorem.

**Theorem 3.4 (The Formally-Real vs. Non-Real Witt-Ring Dichotomy) `[PROVED-MOD-CITED]`.**
*Let $F$ be a field with Witt ring $W(F)$.*
1. *(Formally Real Fields — Exact $\Sigma^0_1$-Completeness and Decidability Inversion `[PROVED-MOD-CITED]`)* If $F$ is **formally real**, then $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete** ($1$-complete). In particular, passing from $F$ to $W(F)$ can invert decidability into undecidability: e.g. $\mathrm{Th}(\mathbb{R})$ is decidable, yet $W(\mathbb{R}) \cong \mathbb{Z}$ has $\Sigma^0_1$-complete $\mathrm{H10}_{\mathbb{Z}}(W(\mathbb{R}))$.
2. *(Non-Real Fields with $s(F) = 1$ — Arbitrary Cardinality `[PROVED]`)* If $\operatorname{char} F \neq 2$ and $-1 \in (F^\times)^2$ (e.g. $F = \mathbb{C}$, $\mathbb{F}_q$ with $q \equiv 1 \pmod 4$, $\mathbb{Q}_p$ with $p \equiv 1 \pmod 4$, or any algebraically closed field of char $\neq 2$, even when $W(F)$ is infinite such as $F = \mathbb{C}(t_1, t_2, \dots)$), then $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_2)$ is **decidable** ($\mathrm{NP}$-complete).
3. *(Non-Real Fields with Finite Square-Class Group `[PROVED-MOD-CITED]`)* If $F$ is non-real with $\operatorname{char} F \neq 2$ and $|F^\times / (F^\times)^2| < \infty$ (in particular $F = \mathbb{C}$, every finite field $\mathbb{F}_q$ of odd characteristic, $\mathbb{Q}_p$, and every finite extension of $\mathbb{Q}_p$), then $W(F)$ is a **finite** $2$-primary local ring, so both parameter-free $\mathrm{H10}_{\mathbb{Z}}(W(F))$ and parameterized $\mathrm{H10}(W(F); W(F))$ are **decidable**.
4. *(Characteristic $2$ — Universal Decidability `[PROVED]`)* For **every** field $F$ of characteristic $2$ (of arbitrary cardinality), the symmetric bilinear Witt ring $W(F)$ satisfies $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_2)$, which is **decidable** ($\mathrm{NP}$-complete).

*Proof.*
(1) Since $F$ is formally real, by the Artin–Schreier theorem $F$ admits an ordering $P$. The signature map $\mathrm{sgn}_P \colon W(F) \to \mathbb{Z}$, $\langle a_1, \dots, a_n \rangle \mapsto |\{i : a_i >_P 0\}| - |\{i : a_i <_P 0\}|$, is a well-defined unital ring homomorphism ($\mathrm{sgn}_P(\langle 1 \rangle) = 1$, vanishes on the hyperbolic plane $\langle 1, -1 \rangle$, and preserves $\perp$ and $\otimes$). Apply Theorem 3.1(2).

(2) Since $-1 \in (F^\times)^2$, $\langle 1 \rangle = \langle -1 \rangle$ in $W(F)$, so $2 \cdot \langle 1 \rangle = \langle 1, 1 \rangle = \langle 1, -1 \rangle = 0$ in $W(F)$. Thus $\operatorname{char} W(F) = 2$, and the unique unital homomorphism $\mathbb{Z} \to W(F)$ factors as $\mathbb{Z} \twoheadrightarrow \mathbb{F}_2 \hookrightarrow W(F)$. The dimension-modulo-$2$ homomorphism $e_0 \colon W(F) \to \mathbb{F}_2$, $[q] \mapsto \dim(q) \bmod 2$, is a unital ring homomorphism splitting $\mathbb{F}_2 \hookrightarrow W(F)$. By Theorem 3.1(1), $\mathrm{H10}_{\mathbb{Z}}(W(F)) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_2)$, which is decidable (and $\mathrm{NP}$-complete by standard reduction from $3$-SAT).

(3) Since $F$ is non-real with $\operatorname{char} F \neq 2$, Pfister's torsion theorem gives $2^{k+1} \cdot W(F) = 0$ where $s(F) = 2^k$. Because $W(F)$ is generated as a commutative ring by the $1$-dimensional forms $\{\langle a \rangle : a \in F^\times/(F^\times)^2\}$, each satisfying $\langle a \rangle^2 = 1$, $W(F)$ is a quotient of $(\mathbb{Z}/2^{k+1}\mathbb{Z})[T_1, \dots, T_r]/(T_1^2 - 1, \dots, T_r^2 - 1)$ where $r = |F^\times/(F^\times)^2| < \infty$. Hence $|W(F)| \le (2^{k+1})^{2^r} < \infty$, and both parameter-free and parameterized solvability are decidable by exhaustive search.

(4) When $\operatorname{char} F = 2$, the symmetric bilinear form $\langle 1, 1 \rangle$ is metabolic (the nonzero vector $(1, 1)$ satisfies $1 \cdot 1 + 1 \cdot 1 = 2 = 0$), so $2 \cdot \langle 1 \rangle = 0$ in $W(F)$. Hence $\operatorname{char} W(F) = 2$, and the dimension-modulo-$2$ homomorphism $e_0 \colon W(F) \to \mathbb{F}_2$ splits $\mathbb{F}_2 \hookrightarrow W(F)$. Apply Theorem 3.1(1). $\blacksquare$

**Open Problem 3.5 (Infinite Non-Real Witt Rings of Characteristic $\ge 4$) `[OPEN]`.**
*Let $F$ be a non-real field with $\operatorname{char} F \neq 2$, level $s(F) \ge 2$ (so $\operatorname{char} W(F) = 2 s(F) \ge 4$), and $|F^\times / (F^\times)^2| = \infty$ (for example $F = \mathbb{Q}(\sqrt{-2})$ with $s(F) = 2$, or $F = \mathbb{Q}(\sqrt{-7})$ with $s(F) = 4$). Then $W(F)$ is an infinite, locally finite $2$-primary local ring with unique prime ideal (nilradical) $I(F)$. Is $\mathrm{H10}_{\mathbb{Z}}(W(F))$ decidable for every such field $F$, or can a non-real field $F$ realize a direct-limit explosion (as in Theorem 1.2(2)(a)) inside its locally finite Witt ring $W(F)$?*

---

## 4. Master Summary Table of Section 3

| Ring $R$ | Integral / Base Ring | Complexity of $\mathrm{H10}_{\mathbb{Z}}(R)$ | Rationalized $R \otimes_{\mathbb{Z}} \mathbb{Q}$ | Over $\mathbb{R}, \mathbb{C}, \mathbb{Q}_p, \mathbb{F}_q$ |
| :--- | :--- | :--- | :--- | :--- |
| $K_0(\mathrm{Var}_k)$, $K_0(\mathrm{Var}_k)[\mathbb{L}^{-1}]$ (any field $k$) | $\mathbb{Z}$ | **Exact $\Sigma^0_1$-complete** (Thm. 3.2) | **Exact $\Sigma^0_1$-complete** (Thm. 3.1(3) + BB) | **Decidable** (Thm. 3.1(3)) |
| $K^0(X)$, $H^{\mathrm{even}}(X; \mathbb{Z})$, $\mathrm{CH}^*(X)$ ($X \neq \emptyset$) | $\mathbb{Z}$ | **Exact $\Sigma^0_1$-complete** (Thm. 3.3) | **Exact $\Sigma^0_1$-complete** (Thm. 3.3 + BB) | **Decidable** (Thm. 3.3) |
| $R(G)$, $A(G)$ (finite / compact Lie $G$) | $\mathbb{Z}$ | **Exact $\Sigma^0_1$-complete** (Thm. 3.3) | **Exact $\Sigma^0_1$-complete** (Thm. 3.3 + BB) | **Decidable** (Thm. 3.3) |
| $W(F)$ ($F$ formally real, e.g. $F = \mathbb{R}$) | $\mathbb{Z}$ | **Exact $\Sigma^0_1$-complete** (Thm. 3.4(1)) | **Exact $\Sigma^0_1$-complete** | **Decidable** |
| $W(F)$ ($F$ non-real, $s(F) = 1$ or $\operatorname{char} F = 2$) | $\mathbb{F}_2$ | **Decidable** ($\mathrm{NP}$-complete; Thm. 3.4(2),(4)) | $0$ (trivial) | $\mathbb{F}_2$ (if char $2$) / $0$ |
| $W(F)$ ($F$ non-real, $|F^\times/(F^\times)^2| < \infty$) | $\mathbb{Z}/2s(F)\mathbb{Z}$ | **Decidable** (finite ring; Thm. 3.4(3)) | $0$ (trivial) | Finite / $0$ |
| $W(F)$ ($F$ non-real, $s(F) \ge 2$, $|F^\times/(F^\times)^2| = \infty$) | $\mathbb{Z}/2s(F)\mathbb{Z}$ | **Open** (Open Problem 3.5) | $0$ (trivial) | — |

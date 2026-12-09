# Exact $\Pi^0_1$-Completeness of One-Variable Linear Mahler Equations in All Characteristics, Formal-vs.-Convergent $\Sigma^0_2$ Separations at $m = 1$, and Non-Modular $\Sigma^0_2$-Hardness for Entire $q$-Difference Equations

This note establishes four suites of unconditional decidability- and complexity-frontier theorems for one-variable Mahler, differential–Mahler, and $q$-difference functional equations across all characteristics ($0$ and $p > 0$) and across formal, convergent, Gevrey, Tate, and entire function rings:

1. **Exact $\Pi^0_1$-Completeness of One-Variable Linear $(M_2, M_3, M_5)$-Mahler Equations in All Characteristics (Section 1):**
   - Using the characteristic-free unique $d$-section decomposition $f(z) = \sum_{r=0}^{d-1} z^r M_d(f_r)(z)$ (Lemma 1.1), we encode arbitrary deterministic $2$-counter Minsky machines in **one variable** via the monomial encoding $z^{5^n 2^{a_n} 3^{b_n}}$ using only **linear order-$1$ $(M_2, M_3, M_5)$-Mahler equations over $\mathbb{Z}[z]$** and **zero derivatives** (Theorem 1.2).
   - Over every field $K$ of arbitrary characteristic ($0$ or $p > 0$), the system is solvable in $K[[z]]$ if and only if the machine never halts; when it never halts, the unique formal solution has coefficients in $\{0, 1\} \subset \mathbb{Z}$, hence lies in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D})$ (char $0$) and $\mathcal{O}_L[[z]] \subset \mathcal{O}_b(\mathbb{D}^\circ_L) \subset \mathcal{O}(\mathbb{D}^\circ_L)$ (non-Archimedean $L$). Scaling $M_5$ by $\pi \in \mathfrak{m}_L \setminus \{0\}$ places the unique solution inside the **Tate algebra $L\langle z \rangle$**, contrasting sharply with multiplicative $q$-difference equations $\tau_\pi$ (which fail in both $L\langle z \rangle$ and $\mathcal{O}(\mathbb{D}^\circ_L)$).
   - Combined with Kőnig's lemma (for profinite rings) and $\mathrm{ACF}$-compactness + Löwenheim–Skolem + Tarski quantifier elimination (for algebraically closed fields of infinite transcendence degree), this yields **exact $\Pi^0_1$-completeness** of $\mathrm{H10}^{M_2, M_3, M_5}(R; z)$ for **every finite-field power series ring $\mathbb{F}_q[[z]]$**, $\mathbb{Z}_p[[z]]$, $\mathbb{C}[[z]]$, $\mathbb{C}_p[[z]]$, $\overline{\mathbb{F}_p(t)}[[z]]$, and $\widehat{\overline{\mathbb{F}_q((t))}}[[z]]$.

2. **Operator-Count Reductions: Two-Operator $\Pi^0_1$-Completeness via Frobenius in $\mathbb{F}_q[[z]]$ and via a Clock Variable in $K[[z, t]]$ (Section 2):**
   - Over every finite field $\mathbb{F}_q$ ($q = p^k$), the Frobenius identity $M_q(f) = f^q$ supplies the clock operator as a degree-$q$ polynomial. Consequently, **two** Mahler operators $(M_{\ell_1}, M_{\ell_2})$ (for any distinct primes $\ell_1, \ell_2 \neq p$) suffice for **exact $\Pi^0_1$-completeness** of $\mathrm{H10}^{M_{\ell_1}, M_{\ell_2}}(\mathbb{F}_q[[z]]; z)$ in **one variable** (Theorem 2.1), whereas a single operator $M_q$ adds **zero** expressive power beyond pure ring equations $\mathrm{H10}(\mathbb{F}_q[[z]]; z)$.
   - In two variables $K[[z, t]]$, two linear Mahler operators $(M_2^{(z)}, M_3^{(z)})$ acting on $z$ (with $t$ as the clock) give exact $\Pi^0_1$-completeness in all characteristics (Proposition 2.2).

3. **Strict Formal-vs.-Convergent and Formal-vs.-Tate $\Sigma^0_2$ Separations at $m = 1$ (Section 3):**
   - Combining the Euler irregular-singularity Gevrey sandwich $\mathcal{E}_N$ with a **one-variable $(\theta - k)$-leading-monomial extraction gadget** (Lemma 3.1) and coprime-invariant $2$-counter simulation, we prove that for **one-variable** differential–Mahler equations:
     - $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(\mathbb{C}[[z]]; z)$ is **exact $\Pi^0_1$-complete**, whereas
     - $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(R; z)$ is **$\Sigma^0_2$-hard** for every finite Gevrey index $s \in [0, \infty)$ and every ring $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subseteq R \subseteq \mathbb{C}[[z]]_s$ (including $\mathbb{Q}\{z\}$, $\mathbb{R}\{z\}$, $\mathbb{C}\{z\}$, $\mathcal{O}_{\mathbb{R}}(\mathbb{D})$, $\mathcal{O}(\mathbb{D})$, and $\mathbb{C}[[z]]_s$) (Theorem 3.2).
   - In the non-Archimedean setting, a **derivative-free** $3$-equation $\tau_\pi$-eigenfunction gadget yields the same strict **$\Pi^0_1$ vs. $\Sigma^0_2$ separation** between $L[[z]]$ and the Tate algebra $L\langle z \rangle$ in **all characteristics $0$ and $p > 0$** (Theorem 3.3).

4. **Breaking the $E_\pi$-Modular $\Pi^0_1$ Barrier: $\Sigma^0_2$-Hardness of Non-Modular Global $q$-Difference Equations over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$ (Section 4):**
   - Over algebraically closed complete valued fields ($\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$), $E_\pi$-modular $q$-difference systems in entire functions are exact $\Pi^0_1$-complete. Using the $3$-equation $\tau_\pi$-eigenfunction gadget $\tau_\pi(c) = c$, $\tau_\pi(f) = c f$, $f - 1 = (z - 1) g$ (Lemma 4.1) to existentially define $c = \pi^k$ ($k \in \mathbb{Z}_{\ge 0}$) inside $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ and $\mathcal{O}(\mathbb{C})$, we prove that **full (non-modular) pure first-order $q$-difference solvability** $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ (for every complete non-Archimedean field $L$ of arbitrary characteristic, including $\mathbb{C}_p$ and $\widehat{\overline{\mathbb{F}_q((t))}}$) and $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}(\mathbb{C}); z)$ are **$\Sigma^0_2$-hard** (Theorem 4.2)—strictly exceeding $\Pi^0_1$.

Every major statement is tagged `[PROVED]` (complete self-contained proof herein), `[PROVED-MOD-CITED]` (proved herein modulo explicitly named published theorems), or `[OPEN]`.

---

## 0. Notation and Preliminaries

Let $R$ be a commutative ring with $1$ and $R[[z]]$ its ring of formal power series in one variable. For every integer $d \ge 2$, the **Mahler operator** $M_d \colon R[[z]] \to R[[z]]$ is the injective $R$-algebra endomorphism
$$(M_d f)(z) := f(z^d).$$
Note that $M_d$ restricts to an endomorphism of:
- $\mathcal{O}(\mathbb{D})$, $\mathcal{O}_{\mathbb{R}}(\mathbb{D})$, and $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) := \mathcal{O}(\mathbb{D}) \cap \mathbb{Q}[[z]]$, where $\mathbb{D} := \{z \in \mathbb{C} : |z| < 1\}$;
- every Gevrey-$s$ ring $\mathbb{C}[[z]]_s := \{\sum_{n \ge 0} a_n z^n \in \mathbb{C}[[z]] : \exists C, A \ge 1,\; \forall n,\; |a_n| \le C A^n (n!)^s\}$ ($s \in [0, \infty)$; in particular $\mathbb{C}[[z]]_0 = \mathbb{C}\{z\}$) and their union $\mathbb{C}[[z]]_{\mathrm{Gev}} := \bigcup_{s < \infty} \mathbb{C}[[z]]_s$;
- for any complete non-Archimedean valued field $(L, |\cdot|)$ with valuation ring $\mathcal{O}_L := \{x \in L : |x| \le 1\}$ and maximal ideal $\mathfrak{m}_L := \{x \in L : |x| < 1\}$, the bounded open-disc ring $\mathcal{O}_b(\mathbb{D}^\circ_L) := \{\sum a_n z^n \in L[[z]] : \sup_n |a_n| < \infty\}$, the open-disc ring $\mathcal{O}(\mathbb{D}^\circ_L) := \{\sum a_n z^n : \forall r \in (0, 1),\; |a_n| r^n \to 0\}$, the **Tate algebra** $L\langle z \rangle := \{\sum a_n z^n \in L[[z]] : |a_n| \to 0\}$, and the entire ring $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) := \{\sum a_n z^n : \forall R > 0,\; |a_n| R^n \to 0\}$.

For any list of operators $\mathcal{F}$ (such as $\{M_2, M_3, M_5\}$, $\{\frac{d}{dz}, M_2, M_3, M_5\}$, or $\{\tau_\pi\}$) acting on a ring $A$ containing distinguished constants $\mathbf{c}$ (e.g., $z$, or $\pi, z$), denote by $\mathrm{H10}^{\mathcal{F}}(A; \mathbf{c})$ the decision problem: given a finite system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$ (projected to $\mathbb{F}_p[\mathbf{c}]$ in characteristic $p > 0$) in unknowns $u_1, \dots, u_m$ and finitely many iterates of operators from $\mathcal{F}$ applied to them, decide whether there exists $(u_1, \dots, u_m) \in A^m$ satisfying all equations identically.

A **deterministic $2$-counter Minsky machine** $M$ consists of a finite state set $Q = \{1, 2, \dots, S\}$ with start state $q_{\mathrm{start}} = 1$ and halt state $q_{\mathrm{halt}} = S$, where each $q \in \{1, \dots, S - 1\}$ carries one of four instructions on counter pairs $(a, b) \in \mathbb{Z}_{\ge 0}^2$:
- $\mathrm{INC}_1(q \to q')$: $(q, a, b) \mapsto (q', a + 1, b)$;
- $\mathrm{INC}_2(q \to q')$: $(q, a, b) \mapsto (q', a, b + 1)$;
- $\mathrm{DEC}_1(q \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: if $a > 0$, $(q_{\mathrm{pos}}, a - 1, b)$; if $a = 0$, $(q_{\mathrm{zero}}, 0, b)$;
- $\mathrm{DEC}_2(q \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: if $b > 0$, $(q_{\mathrm{pos}}, a, b - 1)$; if $b = 0$, $(q_{\mathrm{zero}}, a, 0)$.

---

## 1. Exact $\Pi^0_1$-Completeness of One-Variable Linear Mahler Equations in All Characteristics

### 1.1 Unique $d$-Section Decomposition (All Characteristics)

#### Lemma 1.1 (Characteristic-Free Unique $d$-Section Decomposition) `[PROVED]`
Let $R$ be any commutative ring with $1$ (of arbitrary characteristic $0$ or $p > 0$) and let $d \ge 2$ be any integer.
1. For every $f(z) = \sum_{m=0}^\infty c_m z^m \in R[[z]]$, there exist **unique** $f_0, f_1, \dots, f_{d-1} \in R[[z]]$ such that
   $$f(z) = \sum_{r=0}^{d-1} z^r \, M_d(f_r)(z). \tag{1.1}$$
   Explicitly, $f_r(z) = \sum_{k=0}^\infty c_{dk + r} z^k$ for $0 \le r \le d - 1$.
2. If $f \in z R[[z]]$ (i.e., $c_0 = 0$), then $f_0 \in z R[[z]]$ and $\sum_{r=1}^{d-1} z^r M_d(f_r) \in z R[[z]]$.
3. If $f$ belongs to any of $\mathcal{O}_{\mathbb{Q}}(\mathbb{D})$, $\mathcal{O}(\mathbb{D})$, $\mathbb{C}\{z\}$, $\mathbb{C}[[z]]_{\mathrm{Gev}}$, $\mathcal{O}_b(\mathbb{D}^\circ_L)$, $\mathcal{O}(\mathbb{D}^\circ_L)$, or $L\langle z \rangle$, then so do all $f_0, \dots, f_{d-1}$ (and if $f \in \mathbb{C}[[z]]_s$, then $f_r \in \mathbb{C}[[z]]_{ds}$).

**Proof.**
(1) Writing $f_r(z) = \sum_{k=0}^\infty b_{r, k} z^k$, we have $\sum_{r=0}^{d-1} z^r M_d(f_r)(z) = \sum_{r=0}^{d-1} \sum_{k=0}^\infty b_{r, k} z^{dk + r}$. By Euclidean division in $\mathbb{Z}_{\ge 0}$, every $m \ge 0$ has a unique representation $m = dk + r$ with $k \ge 0$ and $0 \le r \le d - 1$. Equating $[z^m]$ on both sides yields $b_{r, k} = c_{dk + r}$ uniquely, with no division by $d$.

(2) Comparing $[z^0]$ in (1.1) gives $0 = c_0 = b_{0, 0}$, so $f_0 \in z R[[z]]$; every term $z^r M_d(f_r)$ with $r \ge 1$ is divisible by $z$.

(3) Each $f_r$ has coefficients $(c_{dk + r})_{k \ge 0}$, a subsequence of $(c_m)_{m \ge 0}$. For $\mathcal{O}(\mathbb{D})$ (and $\mathcal{O}(\mathbb{D}^\circ_L)$), if $|c_m| \rho^m \to 0$ for every $\rho \in (0, 1)$, then for every $r_0 \in (0, 1)$ choosing $\rho = r_0^{1/d} \in (0, 1)$ gives $|c_{dk + r}| r_0^k = \rho^{-r} |c_{dk + r}| \rho^{dk + r} \to 0$. For $\mathbb{C}[[z]]_s$ ($s \ge 0$), $|c_m| \le C A^m (m!)^s$ ($A \ge 1$) and $(dk + r)! \le C_{d, r} d^{dk} (k!)^d$ yield $|c_{dk + r}| \le C' (A^d d^{ds})^k (k!)^{ds}$, so $f_r \in \mathbb{C}[[z]]_{ds}$ (in particular $f_r \in \mathbb{C}\{z\}$ when $s = 0$, and $f_r \in \mathbb{C}[[z]]_{\mathrm{Gev}}$ when $f \in \mathbb{C}[[z]]_{\mathrm{Gev}}$). For $\mathcal{O}_b(\mathbb{D}^\circ_L)$ and $L\langle z \rangle$, $\sup_k |c_{dk + r}| \le \sup_m |c_m|$ and $|c_{dk + r}| \to 0$ are immediate. $\blacksquare$

---

### 1.2 The One-Variable Linear $(M_2, M_3, M_5)$-Mahler Minsky System

Given a deterministic $2$-counter Minsky machine $M$ with states $Q = \{1, \dots, S\}$ and a nonzero parameter $\lambda \in R$ (we take $\lambda = 1$ over $\mathbb{Z}[z]$ for general fields, $\mathcal{O}_{\mathbb{Q}}(\mathbb{D})$, and $\mathcal{O}_b(\mathbb{D}^\circ_L)$; and $\lambda = \pi \in \mathfrak{m}_L \setminus \{0\}$ over $\mathbb{Z}[\pi, z]$ for the Tate algebra $L\langle z \rangle$), define the finite **linear order-$1$ $(M_2, M_3, M_5)$-Mahler system** $\mathcal{M}_M^{\mathrm{Mah}, \lambda}$ in unknowns $u_1, \dots, u_S, \tilde{u}_1, \dots, \tilde{u}_S$, plus auxiliary unknowns $w_q$ for each $\mathrm{INC}_1$ or $\mathrm{INC}_2$ state $q$, $(u_{q, 0}, u_{q, 1}, u_{q, \mathrm{odd}})$ for each $\mathrm{DEC}_1$ state $q$, and $(v_{q, 0}, v_{q, 1}, v_{q, 2}, v_{q, \mathrm{nz}})$ for each $\mathrm{DEC}_2$ state $q$:

1. **Zero constant terms:**
   $$u_r = z \tilde{u}_r \qquad (1 \le r \le S). \tag{1.2}$$
2. **Increment and $d$-section auxiliaries (order-$1$, no nested Mahler operators):**
   - For each $\mathrm{INC}_1$ state $q$: $w_q = M_2(u_q)$.
   - For each $\mathrm{INC}_2$ state $q$: $w_q = M_3(u_q)$.
   - For each $\mathrm{DEC}_1$ state $q$: $u_{q, \mathrm{odd}} = z M_2(u_{q, 1})$ and $u_q = M_2(u_{q, 0}) + u_{q, \mathrm{odd}}$.
   - For each $\mathrm{DEC}_2$ state $q$: $v_{q, \mathrm{nz}} = z M_3(v_{q, 1}) + z^2 M_3(v_{q, 2})$ and $u_q = M_3(v_{q, 0}) + v_{q, \mathrm{nz}}$.
3. **Transition balance equations:** For each $r \in \{1, \dots, S\}$, set
   $$\mathrm{In}_M^{\mathrm{Mah}, \lambda}(r) := \lambda \Biggl( \sum_{\mathrm{INC}_1(q \to r)} M_5(w_q) + \sum_{\mathrm{INC}_2(q \to r)} M_5(w_q) + \sum_{\mathrm{DEC}_1(q \to r, \cdot)} M_5(u_{q, 0}) + \sum_{\mathrm{DEC}_1(q \to \cdot, r)} M_5(u_{q, \mathrm{odd}}) + \sum_{\mathrm{DEC}_2(q \to r, \cdot)} M_5(v_{q, 0}) + \sum_{\mathrm{DEC}_2(q \to \cdot, r)} M_5(v_{q, \mathrm{nz}}) \Biggr), \tag{1.3}$$
   and impose
   $$u_1 = z + \mathrm{In}_M^{\mathrm{Mah}, \lambda}(1), \qquad u_r = \mathrm{In}_M^{\mathrm{Mah}, \lambda}(r) \quad (2 \le r \le S). \tag{1.4}$$
4. **Non-halting equation:**
   $$u_S = 0. \tag{1.5}$$

For any $f(z) = \sum_{m=1}^\infty c_m z^m \in z K[[z]]$ and any $n \in \mathbb{Z}_{\ge 0}$, define the **$5$-adic level-$n$ projection**
$$\Pi_n(f) := \sum_{\substack{m \ge 1 \\ v_5(m) = n}} c_m z^m.$$
Since $v_5(5m) = v_5(m) + 1$ for every $m \ge 1$, we have $\Pi_0(M_5(h)) = 0$ and $\Pi_{n+1}(M_5(h)) = M_5(\Pi_n(h))$ for every $h \in z K[[z]]$. Because $\gcd(2, 5) = \gcd(3, 5) = 1$, every $m \ge 1$ satisfies $v_5(2m) = v_5(3m) = v_5(m)$, so $\Pi_n$ commutes with $M_2$, $M_3$, and with the $2$- and $3$-section projections $u_q \mapsto u_{q, 0}$, $u_q \mapsto u_{q, \mathrm{odd}}$, $u_q \mapsto v_{q, 0}$, and $u_q \mapsto v_{q, \mathrm{nz}}$.

#### Theorem 1.2 (Exact $\Pi^0_1$-Completeness of One-Variable Linear Mahler Equations in All Characteristics) `[PROVED-MOD-CITED]`
1. *(Characteristic-Free Linear Mahler Encoding `[PROVED]`)* Let $K$ be **any** field of **arbitrary characteristic ($0$ or $p > 0$)** and let $\lambda \in K^\times$. For every deterministic $2$-counter Minsky machine $M$, the linear order-$1$ $(M_2, M_3, M_5)$-Mahler system $\mathcal{M}_M^{\mathrm{Mah}, \lambda}$ has a solution in $K[[z]]$ **if and only if** $M$ started in $(1, 0, 0)$ never halts. Whenever $M$ never halts, the **unique** formal solution in $K[[z]]$ is
   $$u_r(z) = \sum_{\substack{n \ge 0 \\ q_n = r}} \lambda^n z^{5^n 2^{a_n} 3^{b_n}} \qquad (1 \le r \le S), \tag{1.6}$$
   where $(q_n, a_n, b_n)_{n \ge 0}$ is the deterministic run of $M$ from $(1, 0, 0)$.
   - When $\lambda = 1$: every unknown has coefficients in $\{0, 1\} \subset \mathbb{Z}$, so the solution belongs to $\mathcal{O}_{\mathbb{Q}}(\mathbb{D})$ (char $0$) and $\mathcal{O}_L[[z]] \subset \mathcal{O}_b(\mathbb{D}^\circ_L) \subset \mathcal{O}(\mathbb{D}^\circ_L)$ (for every non-Archimedean valued field $L$).
   - When $L$ is a complete non-Archimedean valued field and $\lambda = \pi \in \mathfrak{m}_L \setminus \{0\}$: the $n$-th coefficient is $\pi^n \to 0$, so the unique solution belongs to the **Tate algebra $L\langle z \rangle$**.
2. *(Universal $\Pi^0_1$-Hardness `[PROVED-MOD-CITED]`)* Linear order-$1$ $(M_2, M_3, M_5)$-Mahler solvability over $\mathbb{Z}[z]$ is **$\Pi^0_1$-hard** in $K[[z]]$ for every field $K$ (all characteristics), in every ring $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subseteq R \subseteq \mathbb{C}[[z]]$ (including $\mathbb{Q}\{z\}$, $\mathbb{R}\{z\}$, $\mathbb{C}\{z\}$, $\mathcal{O}(\mathbb{D})$, $\mathbb{C}[[z]]_s$, $\mathbb{C}[[z]]_{\mathrm{Gev}}$), and in $\mathcal{O}_b(\mathbb{D}^\circ_L)$ and $\mathcal{O}(\mathbb{D}^\circ_L)$ for every non-Archimedean valued field $L$. Over $\mathbb{Z}[\pi, z]$, linear order-$1$ $(M_2, M_3, M_5)$-Mahler solvability is **$\Pi^0_1$-hard** in the **Tate algebra $L\langle z \rangle$** for every complete non-Archimedean valued field $L$.
3. *(Exact $\Pi^0_1$-Completeness `[PROVED-MOD-CITED]`)* The full polynomial $(M_2, M_3, M_5)$-Mahler solvability problem $\mathrm{H10}^{M_2, M_3, M_5}(R; z)$ is **exact $\Pi^0_1$-complete** for:
   - **every finite-field power series ring $R = \mathbb{F}_q[[z]]$** (all prime powers $q = p^k$, including $p = 2, 3, 5$) and **$R = \mathbb{Z}_p[[z]]$**;
   - **every algebraically closed field power series ring $R = K[[z]]$** with $\operatorname{trdeg}_{F_0}(K) \ge \aleph_0$, where $F_0$ is the prime subfield of $K$ (in particular, $\mathbb{C}[[z]]$, $\mathbb{C}_p[[z]]$, $\overline{\mathbb{F}_p(t)}[[z]]$, and $\widehat{\overline{\mathbb{F}_q((t))}}[[z]]$).

**Proof.**
(1) Consider any solution of (1.2)–(1.4) in $K[[z]]$. By (1.2) and Lemma 1.1(2), every $u_r, w_q, u_{q, 0}, u_{q, \mathrm{odd}}, v_{q, 0}, v_{q, \mathrm{nz}}$ lies in $z K[[z]]$. We prove by induction on $n \ge 0$ that as long as $q_0, \dots, q_{n-1} \neq S$,
$$\Pi_n(u_r) = \begin{cases} \lambda^n z^{5^n 2^{a_n} 3^{b_n}} & \text{if } r = q_n, \\ 0 & \text{if } r \neq q_n. \end{cases} \tag{1.7}$$
- *Base case $n = 0$:* Every term in $\mathrm{In}_M^{\mathrm{Mah}, \lambda}(r)$ is $\lambda M_5(h)$ for some $h \in z K[[z]]$, so $\Pi_0(\mathrm{In}_M^{\mathrm{Mah}, \lambda}(r)) = 0$. Since $v_5(1) = 0$, $\Pi_0(z) = z = \lambda^0 z^{5^0 2^0 3^0}$, giving (1.7) at $n = 0$.
- *Inductive step $n \to n + 1$:* Assume (1.7) holds at $n$ and $q_n \neq S$. Since $\Pi_n$ commutes with $M_2$, $M_3$, and the $2$- and $3$-section projections, every $q \neq q_n$ contributes $0$ to $\Pi_{n+1}(\mathrm{In}_M^{\mathrm{Mah}, \lambda}(r))$. For $q = q_n$, we have $\Pi_n(u_{q_n}) = \lambda^n z^{5^n 2^{a_n} 3^{b_n}}$:
  - $\mathrm{INC}_1(q_n \to q')$: $\Pi_{n+1}(\lambda M_5(M_2(u_{q_n}))) = \lambda^{n+1} z^{5^{n+1} 2^{a_n + 1} 3^{b_n}}$.
  - $\mathrm{INC}_2(q_n \to q')$: $\Pi_{n+1}(\lambda M_5(M_3(u_{q_n}))) = \lambda^{n+1} z^{5^{n+1} 2^{a_n} 3^{b_n + 1}}$.
  - $\mathrm{DEC}_1(q_n \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: by Lemma 1.1(1), if $a_n \ge 1$ then $5^n 2^{a_n} 3^{b_n}$ is even, so $\Pi_n(u_{q_n, 0}) = \lambda^n z^{5^n 2^{a_n - 1} 3^{b_n}}$ and $\Pi_n(u_{q_n, \mathrm{odd}}) = 0$; if $a_n = 0$ then $5^n 3^{b_n}$ is odd, so $\Pi_n(u_{q_n, 0}) = 0$ and $\Pi_n(u_{q_n, \mathrm{odd}}) = \lambda^n z^{5^n 3^{b_n}}$. Applying $\lambda M_5$ delivers $\lambda^{n+1} z^{5^{n+1} 2^{a_{n+1}} 3^{b_{n+1}}}$ to $q_{n+1}$ and $0$ to the other branch.
  - $\mathrm{DEC}_2(q_n \to q_{\mathrm{pos}}, q_{\mathrm{zero}})$: by Lemma 1.1(1), if $b_n \ge 1$ then $3 \mid 5^n 2^{a_n} 3^{b_n}$, so $\Pi_n(v_{q_n, 0}) = \lambda^n z^{5^n 2^{a_n} 3^{b_n - 1}}$ and $\Pi_n(v_{q_n, \mathrm{nz}}) = 0$; if $b_n = 0$ then $3 \nmid 5^n 2^{a_n}$, so $\Pi_n(v_{q_n, 0}) = 0$ and $\Pi_n(v_{q_n, \mathrm{nz}}) = \lambda^n z^{5^n 2^{a_n}}$. Applying $\lambda M_5$ again yields (1.7) at $n + 1$.

Now evaluate (1.5):
- If $M$ halts at a first step $N \ge 1$ ($q_N = S$), then (1.7) forces $\Pi_N(u_S) = \lambda^N z^{5^N 2^{a_N} 3^{b_N}} \neq 0$ (since $\lambda \in K^\times$), contradicting $u_S = 0$.
- If $M$ never halts, then since every $m \ge 1$ has a unique $5$-adic valuation $v_5(m) \in \mathbb{Z}_{\ge 0}$, (1.7) uniquely determines every $u_r$ by (1.6) (with $u_S = 0$), and Lemma 1.1(1) uniquely determines all auxiliary unknowns as the corresponding sub-sums (with shifted exponents). For $\lambda = 1$, every coefficient lies in $\{0, 1\}$, so every unknown converges absolutely on $\mathbb{D}$ (majorized by $\sum_{m \ge 1} |z|^m$) and lies in $\mathcal{O}_L[[z]] \subset \mathcal{O}_b(\mathbb{D}^\circ_L)$. For $\lambda = \pi \in \mathfrak{m}_L \setminus \{0\}$, the $n$-th term has coefficient $\pi^n$ with $|\pi^n| = |\pi|^n \to 0$, so every unknown lies in $L\langle z \rangle$.

(2) Immediate from (1) and Minsky's theorem (*Ann. of Math.* 74 (1961), 437–455), which states that non-halting of deterministic $2$-counter Minsky machines from $(1, 0, 0)$ is $\Pi^0_1$-complete.

(3) It remains to prove $\Pi^0_1$-membership. Note that for every $d \ge 2$ and every $N \ge 1$, $M_d(z^N R[[z]]) \subseteq z^{dN} R[[z]] \subseteq z^N R[[z]]$, so $M_d$ induces a well-defined ring endomorphism on $R[z]/(z^N)$ commuting with the canonical projections $R[z]/(z^{N+1}) \twoheadrightarrow R[z]/(z^N)$. Let $\Sigma$ be any finite polynomial $(M_2, M_3, M_5)$-Mahler system over $\mathbb{Z}[z]$ in unknowns $u_1, \dots, u_m$.
- **Profinite case ($R = \mathbb{F}_q[[z]]$ or $R = \mathbb{Z}_p[[z]]$):** Write $R = \varprojlim_N R_N$ with $R_N := \mathbb{F}_q[z]/(z^N)$ (resp. $(\mathbb{Z}/p^N\mathbb{Z})[z]/(z^N)$). Each $R_N$ is finite and $M_d$ is well-defined on $R_N$. Let $S_N \subseteq R_N^m$ be the finite computable set of solutions of $\Sigma$ in $R_N^m$. The projections $S_{N+1} \to S_N$ form a finitely branching tree, so by Kőnig's lemma $\Sigma$ is solvable in $R$ if and only if $\forall N \ge 1,\; S_N \neq \emptyset$, which is $\Pi^0_1$.
- **Algebraically closed case ($R = K[[z]]$ with $\operatorname{trdeg}_{F_0}(K) \ge \aleph_0$):** For each $N \ge 1$, let $\Phi_N$ be the existential first-order sentence in the language of rings asserting the existence of coefficients $(a_{j, 0}, \dots, a_{j, N-1})_{1 \le j \le m}$ such that the truncated polynomials $\sum_{k=0}^{N-1} a_{j, k} z^k$ solve $\Sigma$ modulo $z^N$. Clearly solvability in $K[[z]]$ implies $K \models \Phi_N$ for all $N \ge 1$. Conversely, if $K \models \Phi_N$ for all $N \ge 1$, then the first-order theory $\mathrm{ACF}_{\operatorname{char}(K)}$ together with all coefficient equations of $\Sigma$ in countably many new constants $\{c_{j, k} : 1 \le j \le m,\; k \ge 0\}$ is finitely satisfiable in $K$. By Compactness and downward Löwenheim–Skolem, it has a countable model $K_0 \models \mathrm{ACF}_{\operatorname{char}(K)}$ containing a solution $\mathbf{u} \in K_0[[z]]^m$. Since $\operatorname{trdeg}_{F_0}(K_0) \le \aleph_0 \le \operatorname{trdeg}_{F_0}(K)$ and $K$ is algebraically closed, $K_0$ embeds into $K$, transporting $\mathbf{u}$ to a solution in $K[[z]]^m$. By Tarski's computable quantifier elimination for $\mathrm{ACF}_{\operatorname{char}(K)}$, deciding whether $K \models \Phi_N$ is computable uniformly in $(\Sigma, N)$, so $\Sigma$ is solvable in $K[[z]]$ iff $\forall N \ge 1,\; K \models \Phi_N$, which is $\Pi^0_1$. $\blacksquare$

*(Remark: In Theorem 1.2(3), the hypothesis $\operatorname{trdeg}_{F_0}(K) \ge \aleph_0$ is essential for $\overline{\mathbb{F}}_p[[z]]$ and $\overline{\mathbb{Q}}[[z]]$, where compactness yields a model of transcendence degree $\aleph_0$ that does not embed into an algebraic closure of $F_0$. For $\overline{\mathbb{F}}_p[[z]]$ and $\overline{\mathbb{Q}}[[z]]$, Theorem 1.2(2) still proves $\Pi^0_1$-hardness.)*

---

## 2. Operator-Count Reductions: Frobenius in $\mathbb{F}_q[[z]]$ and Two-Variable $K[[z, t]]$

Over a finite field $\mathbb{F}_q$ ($q = p^k$), every element $a \in \mathbb{F}_q$ satisfies $a^q = a$, so the Freshman's Dream gives the identity
$$f(z)^q = \Bigl(\sum_{m=0}^\infty a_m z^m\Bigr)^q = \sum_{m=0}^\infty a_m^q z^{qm} = \sum_{m=0}^\infty a_m z^{qm} = M_q(f)(z) \qquad (\forall f \in \mathbb{F}_q[[z]]). \tag{2.1}$$
This simultaneously trivializes the single operator $M_q$ and slashes the operator count for $\Pi^0_1$-completeness in $\mathbb{F}_q[[z]]$ from three down to **two**!

#### Theorem 2.1 (Two-Operator $\Pi^0_1$-Completeness and Single-Operator Frobenius Collapse over $\mathbb{F}_q[[z]]$) `[PROVED-MOD-CITED]`
Let $\mathbb{F}_q$ be any finite field of characteristic $p > 0$ ($q = p^k$).
1. **(Single-operator Frobenius collapse `[PROVED]`):** Every polynomial $M_q$-Mahler equation over $\mathbb{F}_q[z]$ is identically equivalent in $\mathbb{F}_q[[z]]$ to a pure polynomial equation over $\mathbb{F}_q[z]$ (replacing $M_q(f)$ by $f^q$). Hence $\mathrm{H10}^{M_q}(\mathbb{F}_q[[z]]; z) = \mathrm{H10}(\mathbb{F}_q[[z]]; z)$ adds zero expressive power over pure ring equations.
2. **(Two-operator exact $\Pi^0_1$-completeness in one variable `[PROVED-MOD-CITED]`):** For **any** two distinct primes $\ell_1, \ell_2$ different from $p$ (e.g., $(M_2, M_3)$ for $p \ge 5$, $(M_3, M_5)$ for $p = 2$, and $(M_2, M_5)$ for $p = 3$), the one-variable two-operator Mahler solvability problem $\mathrm{H10}^{M_{\ell_1}, M_{\ell_2}}(\mathbb{F}_q[[z]]; z)$ is **exact $\Pi^0_1$-complete** (already for degree-$q$ polynomial equations).

**Proof.**
(1) Immediate from (2.1).

(2) $\Pi^0_1$-membership follows from Kőnig's lemma exactly as in Theorem 1.2(3). For $\Pi^0_1$-hardness, take the Minsky system $\mathcal{M}_M^{\mathrm{Mah}, 1}$ of Section 1.2 with $\lambda = 1$, replacing $(M_2, M_3)$ by $(M_{\ell_1}, M_{\ell_2})$ (using the $\ell_1$- and $\ell_2$-section decompositions of Lemma 1.1(1)) and replacing every occurrence of $M_5(h)$ by the degree-$q$ polynomial $h^q = M_q(h)$ via (2.1). Since $\gcd(\ell_1, p) = \gcd(\ell_2, p) = 1$, every transition multiplies every exponent $m \ge 1$ by $q = p^k$, strictly increasing $v_p(m)$ by $k$, while the $\ell_1$- and $\ell_2$-operators preserve $v_p(m)$. Inducting on $n \ge 0$ over the slices $v_p(m) \in [kn, k(n+1) - 1]$ exactly as in Theorem 1.2(1) shows that the unique solution of (1.2)–(1.4) in $\mathbb{F}_q[[z]]$ has
$$\sum_{\substack{m \ge 1 \\ kn \le v_p(m) < k(n+1)}} ([z^m] u_r) z^m = \begin{cases} z^{q^n \ell_1^{a_n} \ell_2^{b_n}} & \text{if } r = q_n, \\ 0 & \text{if } r \neq q_n, \end{cases}$$
so the system with $u_S = 0$ is solvable in $\mathbb{F}_q[[z]]$ if and only if $M$ never halts from $(1, 0, 0)$. $\blacksquare$

#### Proposition 2.2 (Two-Operator Linear $\Pi^0_1$-Completeness in Two Variables $K[[z, t]]$) `[PROVED-MOD-CITED]`
On $K[[z, t]]$, let $M_2^{(z)}(f)(z, t) := f(z^2, t)$ and $M_3^{(z)}(f)(z, t) := f(z^3, t)$. For every field $K$ of arbitrary characteristic ($0$ or $p > 0$), linear order-$1$ $(M_2^{(z)}, M_3^{(z)})$-Mahler solvability over $\mathbb{Z}[z, t]$ is **$\Pi^0_1$-hard** in $K[[z, t]]$ (and in every ring $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2) \subseteq R \subseteq \mathbb{C}[[z, t]]$), and **exact $\Pi^0_1$-complete** in $\mathbb{F}_q[[z, t]]$ and in $K[[z, t]]$ whenever $K \models \mathrm{ACF}$ with $\operatorname{trdeg}_{F_0}(K) \ge \aleph_0$.

**Proof.**
Encode the step-$n$ configuration $(q_n, a_n, b_n)$ as $t^n z^{2^{a_n} 3^{b_n}}$ in $u_{q_n}(z, t)$: take the system $\mathcal{M}_M^{\mathrm{Mah}, 1}$ of Section 1.2 with $M_2^{(z)}, M_3^{(z)}$ and replace every $M_5(\cdot)$ in (1.3) by multiplication by $t$. Inducting on the $t$-degree $n \ge 0$ (as in Theorem 1.2(1)) shows that $[t^n] u_r = z^{2^{a_n} 3^{b_n}}$ for $r = q_n$ and $0$ for $r \neq q_n$. On a non-halting run, $u_r(z, t) = \sum_{q_n = r} z^{2^{a_n} 3^{b_n}} t^n \in \mathcal{O}_{\mathbb{Q}}(\mathbb{D}^2)$ (majorized by $\sum_{n \ge 0} |t|^n$). The $\Pi^0_1$ upper bounds follow by Kőnig's lemma and $\mathrm{ACF}$-compactness. $\blacksquare$

#### Remark 2.3 and Open Problem 2.4 (The Rank-$3$ vs. Rank-$2$ Parallel in Characteristic $0$) `[OPEN]`
In characteristic $0$, the multiplicative monoid $\langle 2, 3, 5 \rangle \cong \mathbb{Z}_{\ge 0}^3$ has rank $3$ (supplying two counters and a strictly increasing clock), matching the $3$-variable threshold $m = 3$ for formal PDEs in $\mathbb{C}[[z_1, z_2, t]]$. Dropping to two Mahler operators $(M_2, M_3)$ in $\mathbb{C}[[z]]$ drops the monoid rank to $2$ (matching $m = 2$ for formal PDEs in $\mathbb{C}[[z_1, z_2]]$), where the lack of a third independent clock coordinate reintroduces the backward-ghost obstruction.
- **Open Problem 2.4 `[OPEN]`:** Determine the exact decidability/complexity of $\mathrm{H10}^{M_2, M_3}(\mathbb{C}[[z]]; z)$ and of single-operator $\mathrm{H10}^{M_2}(\mathbb{C}[[z]]; z)$ (both belong to $\Pi^0_1$ by $\mathrm{ACF}_0$-compactness).

---

## 3. Strict Formal-vs.-Convergent and Formal-vs.-Tate $\Sigma^0_2$ Separations at $m = 1$

We now prove that in **one variable ($m = 1$)**, combining $(M_2, M_3, M_5)$ with $\frac{d}{dz}$ (over $\mathbb{C}$) or with $\tau_\pi$ (over any complete non-Archimedean field $L$, zero derivatives!) produces a **strict $\Pi^0_1$-vs.-$\Sigma^0_2$ complexity jump** between formal power series and convergent/Gevrey/Tate series.

### 3.1 The One-Variable $(\theta - k)$-Leading-Monomial Extraction Gadget

Write $\theta := z \frac{d}{dz}$. For any integer $N \ge 1$, consider the $(N + 1)$-equation linear first-order Euler ODE system $\mathcal{E}_N(k, v_0, \dots, v_{N-1})$ over $\mathbb{Z}[z]$:
$$k' = 0, \qquad z v_j' = v_{j+1} \;\; (0 \le j \le N - 2), \qquad z^2 v_{N-1}' - k z v_{N-1} - v_0 = -z. \tag{3.1}$$

#### Lemma 3.1 (Euler Gevrey Sandwich and One-Variable Leading-Monomial Extraction) `[PROVED]`
Fix an integer $N \ge 1$ and any real $s \in [0, N)$. Consider the finite differential–$M_5$-Mahler system $\mathcal{L}_N$ over $\mathbb{Z}[z]$ in unknowns $(k, v_0, \dots, v_{N-1}, w, \tilde{w}, w_1, w_2, w_3, w_4)$ consisting of $\mathcal{E}_N(k, v_0, \dots, v_{N-1})$ together with:
$$(\theta - k) w = 0, \qquad v_0 = w + (\theta - k) \tilde{w}, \qquad w = \sum_{r=1}^4 z^r M_5(w_r). \tag{3.2}$$
1. **(Soundness in $\mathbb{C}[[z]]_s$):** For every solution of $\mathcal{L}_N$ in $\mathbb{C}[[z]]_s$, $k$ is a constant integer $k \in \mathbb{Z}_{\ge 1}$ with $5 \nmid k$, and
   $$w(z) = c_k z^k \qquad \text{with } c_k := (-1)^{k-1} ((k - 1)!)^N \in \mathbb{Z} \setminus \{0\}.$$
2. **(Completeness in $\mathbb{Q}[z]$):** Conversely, for every $k \in \mathbb{Z}_{\ge 1}$ with $5 \nmid k$, $\mathcal{L}_N$ has a solution with $v_0, \dots, v_{N-1}, w, w_1, \dots, w_4 \in \mathbb{Z}[z]$ and $\tilde{w} \in \mathbb{Q}[z]$ (hence all unknowns lie in $\mathbb{Q}[z] \subset \mathcal{O}_{\mathbb{Q}}(\mathbb{D})$).

**Proof.**
(1) From $k' = 0$ in $\mathbb{C}[[z]]_s$, $k \in \mathbb{C}$ is constant. Write $v_0(z) = \sum_{n=0}^\infty c_n z^n$. From $v_j = \theta^j v_0 = \sum_{n=0}^\infty n^j c_n z^n$ ($0 \le j \le N - 1$), substituting into $z^2 v_{N-1}' - k z v_{N-1} - v_0 = -z$ and comparing $[z^n]$ yields:
$$-c_0 = 0, \qquad -c_1 = -1, \qquad c_n = (n - 1)^{N-1}(n - 1 - k) c_{n-1} \quad (n \ge 2). \tag{3.3}$$
Suppose for contradiction that $k \notin \mathbb{Z}_{\ge 1}$. Then $c_n \neq 0$ for all $n \ge 1$. Choose an integer $J > 2|k| + 1$; for every $j \ge J$, $|j - k| \ge j/2$, so for all $n > J$,
$$|c_n| = |c_J| \prod_{j=J}^{n-1} j^{N-1} |j - k| \ge |c_J| \cdot 2^{-(n - J)} \left(\frac{(n - 1)!}{(J - 1)!}\right)^N.$$
Since $s < N$, we have $(n!)^{N - s} n^{-N} A^{-n} 2^{-n} \to \infty$ as $n \to \infty$ for every $A \ge 1$, contradicting $v_0 \in \mathbb{C}[[z]]_s$. Thus $k \in \mathbb{Z}_{\ge 1}$.

With $k \in \mathbb{Z}_{\ge 1}$, (3.3) forces $c_n = 0$ for all $n \ge k + 1$, and
$$c_k = \prod_{j=1}^{k-1} j^{N-1}(j - k) = (-1)^{k-1} ((k - 1)!)^N \neq 0.$$
Now $(\theta - k)(\sum_{n \ge 0} b_n z^n) = \sum_{n \ge 0} (n - k) b_n z^n$. Thus $(\theta - k) w = 0$ forces $w(z) = \lambda z^k$ for some $\lambda \in \mathbb{C}$, while comparing $[z^k]$ in $v_0 = w + (\theta - k) \tilde{w}$ gives $c_k = \lambda + (k - k)([z^k]\tilde{w}) = \lambda$, so $w(z) = c_k z^k$ with $c_k \neq 0$. Finally, every monomial on the right-hand side of $w = \sum_{r=1}^4 z^r M_5(w_r)$ has exponent $\not\equiv 0 \pmod{5}$; since $c_k \neq 0$, this forces $5 \nmid k$.

(2) Given $k \in \mathbb{Z}_{\ge 1}$ with $5 \nmid k$, define $v_0(z) := \sum_{n=1}^k c_n z^n \in \mathbb{Z}[z]$ via (3.3), $v_j := \theta^j v_0 \in \mathbb{Z}[z]$, $w := c_k z^k \in \mathbb{Z}[z]$, and $\tilde{w} := \sum_{n=1}^{k-1} \frac{c_n}{n - k} z^n \in \mathbb{Q}[z]$. Writing $k = 5q + r_0$ with $q \ge 0$ and $r_0 \in \{1, 2, 3, 4\}$, set $w_{r_0} := c_k z^q \in \mathbb{Z}[z]$ and $w_r := 0$ for $r \neq r_0$. All equations of $\mathcal{L}_N$ hold identically. $\blacksquare$

---

### 3.2 Coprime-Invariant $2$-Counter Reduction and the $m = 1$ Separation Theorem

For self-containedness, we recall the standard coprime-invariant $2$-counter reduction for $\Sigma^0_2$ sets: given any $\Sigma^0_2$ set $A \subseteq \mathbb{N}$, write $e \in A \iff \exists m \in \mathbb{Z}_{\ge 1},\; (e, m) \notin W$ for a c.e. set $W \subseteq \mathbb{N} \times \mathbb{Z}_{\ge 1}$. By Minsky's theorem (1961), for each $e \in \mathbb{N}$ we effectively construct a deterministic $3$-counter machine $M_e^{(3)}$ on $(c_1, c_2, c_3)$ that zeroes $c_2, c_3$, halts immediately if $c_1 = 0$, and otherwise halts iff $(e, c_1) \in W$. Compiling $M_e^{(3)}$ into a $2$-counter machine $M_e^{(2)}$ via Minsky's Gödel encoding $a = 2^{c_1} 3^{c_2} 5^{c_3} r$ ($\gcd(r, 30) = 1$, $b = 0$) leaves the coprime factor $r$ invariant and invisible at every step; hence for every $a_0 \in \mathbb{Z}_{\ge 1}$, $M_e^{(2)}$ started in $(1, a_0, 0)$ never halts iff $v_2(a_0) \ge 1$ and $(e, v_2(a_0)) \notin W$. Prepending a $3$-state preamble to $M_e^{(2)}$—first zeroing counter $b$ ($\mathrm{DEC}_2(q_0 \to q_0, q_1)$), then testing $a = 0$ ($\mathrm{DEC}_1(q_1 \to q_2, q_{\mathrm{halt}})$) and restoring $a$ ($\mathrm{INC}_1(q_2 \to q_3)$) before entering $M_e^{(2)}$—produces a deterministic $2$-counter machine $\widetilde{M}_e^{(2)}$ such that for **all** $(a_0, b_0) \in \mathbb{Z}_{\ge 0}^2$:
$$\widetilde{M}_e^{(2)} \text{ started in } (1, a_0, b_0) \text{ never halts} \iff a_0 \ge 1 \text{ and } v_2(a_0) \ge 1 \text{ and } (e, v_2(a_0)) \notin W. \tag{3.4}$$

#### Theorem 3.2 (Strict $\Pi^0_1$ vs. $\Sigma^0_2$ Separation at $m = 1$ for Differential–Mahler Equations) `[PROVED-MOD-CITED]`
1. **(Formal $\mathbb{C}[[z]]$ — Exact $\Pi^0_1$-completeness):** $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(\mathbb{C}[[z]]; z)$ is **exact $\Pi^0_1$-complete**.
2. **(Convergent and finite-Gevrey rings — $\Sigma^0_2$-hardness at $m = 1$):** For every finite Gevrey index $s \in [0, \infty)$ and every differential–Mahler ring $R$ with
   $$\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subseteq R \subseteq \mathbb{C}[[z]]_s$$
   (in particular $\mathbb{Q}\{z\}$, $\mathbb{R}\{z\}$, $\mathbb{C}\{z\}$, $\mathcal{O}_{\mathbb{R}}(\mathbb{D})$, $\mathcal{O}(\mathbb{D})$, and $\mathbb{C}[[z]]_s$), $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(R; z)$ is **$\Sigma^0_2$-hard** (and belongs to $\Sigma^1_1$ whenever $s \in \mathbb{Q}_{\ge 0}$). In particular, $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(\mathbb{C}[[z]]_s; z)$ is **strictly harder** than $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(\mathbb{C}[[z]]; z)$ already at $m = 1$.
3. **(Gevrey union $\mathbb{C}[[z]]_{\mathrm{Gev}}$):** Unlike pure one-variable ODEs (where $\mathrm{H10}^{\mathrm{diff}}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ collapses to decidable), $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(\mathbb{C}[[z]]_{\mathrm{Gev}}; z)$ is **$\Pi^0_1$-hard**.

**Proof.**
(1) $\Pi^0_1$-hardness is immediate from Theorem 1.2(2) (forgetting $\frac{d}{dz}$). For $\Pi^0_1$-membership, if a finite differential–Mahler system $\Sigma$ over $\mathbb{Z}[z]$ has derivative order at most $r$, then the equations modulo $z^N$ involve only the Taylor coefficients $\{a_{j, 0}, \dots, a_{j, N + r - 1}\}$ (since $\frac{d^i}{dz^i}(f) \bmod z^N$ depends on $f \bmod z^{N+i}$ and $M_d(f) \bmod z^N$ depends on $f \bmod z^N$). By $\mathrm{ACF}_0$-compactness, downward Löwenheim–Skolem, and Tarski quantifier elimination (exact same argument as Theorem 1.2(3)), $\Sigma$ is solvable in $\mathbb{C}[[z]]$ iff it is solvable modulo $z^N$ for all $N \ge 1$, which is $\Pi^0_1$.

(2) Let $N := \lfloor s \rfloor + 1 > s$. Given a $\Sigma^0_2$ set $A \subseteq \mathbb{N}$ and $e \in \mathbb{N}$, let $\widetilde{M}_e^{(2)}$ be the deterministic $2$-counter machine satisfying (3.4) with states $\{1, \dots, S\}$. Form the finite first-order differential–$(M_2, M_3, M_5)$-Mahler system $\mathcal{S}_{e, N}$ over $\mathbb{Z}[z]$ by combining:
- the leading-monomial extraction system $\mathcal{L}_N$ of Lemma 3.1 (yielding $w = c_k z^k$ with $k \in \mathbb{Z}_{\ge 1}$, $5 \nmid k$, $c_k \neq 0$);
- equations (1.2), (1.3) (with $\lambda = 1$), and (1.5) ($u_S = 0$) of $\mathcal{M}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, 1}$, with (1.4) modified to
  $$u_1 = w + \mathrm{In}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, 1}(1), \qquad u_r = \mathrm{In}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, 1}(r) \quad (2 \le r \le S). \tag{3.5}$$

*Soundness in $\mathbb{C}[[z]]_s$:* Suppose $\mathcal{S}_{e, N}$ is solvable in $\mathbb{C}[[z]]_s$. By Lemma 3.1(1), $k \in \mathbb{Z}_{\ge 1}$, $5 \nmid k$, and $w = c_k z^k$ with $c_k \in \mathbb{Z} \setminus \{0\}$. Factor $k = 2^{a_0} 3^{b_0} r_0$ with $\gcd(r_0, 30) = 1$. Since $v_5(k) = 0$ and $k \ge 1$, we have $\Pi_0(w) = c_k z^{2^{a_0} 3^{b_0} r_0}$ and $\Pi_n(w) = 0$ for all $n \ge 1$. Because $\gcd(r_0, 30) = 1$, divisibility by $2$ and $3$ of $5^n 2^{a_n} 3^{b_n} r_0$ depends only on $(a_n, b_n)$, and the factor $r_0$ is preserved identically by every transition of (3.5). Inducting on $n \ge 0$ exactly as in Theorem 1.2(1) shows that as long as $q_0, \dots, q_{n-1} \neq S$,
$$\Pi_n(u_r) = \begin{cases} c_k z^{5^n 2^{a_n} 3^{b_n} r_0} & \text{if } r = q_n, \\ 0 & \text{if } r \neq q_n, \end{cases}$$
where $(q_n, a_n, b_n)_{n \ge 0}$ is the run of $\widetilde{M}_e^{(2)}$ from $(1, a_0, b_0)$. Since $c_k \neq 0$ and $u_S = 0$, $\widetilde{M}_e^{(2)}$ never halts from $(1, a_0, b_0)$. By (3.4), $m := v_2(a_0) \ge 1$ satisfies $(e, m) \notin W$, so $e \in A$.

*Completeness in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D})$:* Conversely, if $e \in A$, choose $m \in \mathbb{Z}_{\ge 1}$ with $(e, m) \notin W$, and set $k := 2^{2^m}$. Then $k \in \mathbb{Z}_{\ge 1}$, $5 \nmid k$, $a_0 = v_2(k) = 2^m \ge 2$, $b_0 = v_3(k) = 0$, $r_0 = 1$, and $v_2(a_0) = m \ge 1$. By (3.4), $\widetilde{M}_e^{(2)}$ never halts from $(1, a_0, 0)$. Solve $\mathcal{L}_N$ in $\mathbb{Q}[z] \subset \mathcal{O}_{\mathbb{Q}}(\mathbb{D})$ via Lemma 3.1(2), and set $u_r(z) := c_k \sum_{q_n = r} z^{5^n 2^{a_n} 3^{b_n}}$ ($1 \le r \le S$). Since every nonzero coefficient equals $c_k \in \mathbb{Z}$, each $u_r$ (and every auxiliary unknown) converges absolutely on $\mathbb{D}$ (majorized by $|c_k| \sum_{m \ge 1} |z|^m$), hence lies in $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subseteq R$.

For rational $s \ge 0$, coding Taylor coefficients by fast Cauchy sequences of rationals places $\mathrm{H10}^{\mathrm{diff}, M_2, M_3, M_5}(R; z)$ in $\Sigma^1_1$ (both $\frac{d}{dz}$ and $M_d$ are computable on Taylor coefficient arrays, and the Gevrey-$s$ / $\mathcal{O}(\mathbb{D})$ bounds are arithmetical).

(3) Immediate from Theorem 1.2(2), since $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subset \mathbb{C}[[z]]_{\mathrm{Gev}} \subset \mathbb{C}[[z]]$. $\blacksquare$

---

### 3.3 Characteristic-Free Derivative-Free $\Pi^0_1$ vs. $\Sigma^0_2$ Separation Between $L[[z]]$ and $L\langle z \rangle$

Remarkably, the exact same $\Pi^0_1$-vs.-$\Sigma^0_2$ separation occurs in **all characteristics ($0$ and $p > 0$)** with **zero derivatives** between $L[[z]]$ and the Tate algebra $L\langle z \rangle$, using the multiplicative $q$-shift $\tau_\pi(f)(z) := f(\pi z)$!

#### Lemma 3.3 (Characteristic-Free $3$-Equation $\tau_\pi$-Eigenfunction Gadget) `[PROVED]`
Let $(L, |\cdot|)$ be any complete non-Archimedean valued field of arbitrary characteristic ($0$ or $p > 0$) with $\pi \in \mathfrak{m}_L \setminus \{0\}$ (resp. let $L = \mathbb{C}$ with $\pi = \frac{1}{2}$). Let $A$ be either $L\langle z \rangle$ or $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ (resp. $A = \mathcal{O}(\mathbb{C})$), equipped with $\tau_\pi(f)(z) = f(\pi z)$. Consider the $3$-equation first-order $q$-difference system in unknowns $(c, f, g)$:
$$\tau_\pi(c) = c, \qquad \tau_\pi(f) = c \cdot f, \qquad f - 1 = (z - 1) g. \tag{3.6}$$
1. Every solution $(c, f, g) \in A^3$ of (3.6) has the form
   $$c = \pi^k, \qquad f(z) = z^k, \qquad g(z) = \sum_{j=0}^{k-1} z^j \qquad \text{for some } k \in \mathbb{Z}_{\ge 0}.$$
2. Conversely, for every $k \in \mathbb{Z}_{\ge 0}$, $(\pi^k, z^k, \sum_{j=0}^{k-1} z^j) \in L[z]^3 \subset A^3$ solves (3.6).

**Proof.**
(1) Write $c(z) = \sum_{n=0}^\infty c_n z^n \in L[[z]]$. Then $\tau_\pi(c) = c$ gives $\pi^n c_n = c_n$ for all $n \ge 0$. Since $0 < |\pi| < 1$, we have $|\pi^n| = |\pi|^n < 1$ so $\pi^n \neq 1$ for all $n \ge 1$; hence $c_n = 0$ for all $n \ge 1$ and $c \in L$ is constant. Next, writing $f(z) = \sum_{n=0}^\infty a_n z^n$, $\tau_\pi(f) = c f$ gives $(\pi^n - c) a_n = 0$ for all $n \ge 0$. Because evaluation at $z = 1$ is a well-defined ring homomorphism $A \to L$ (as $|1| = 1$ lies in the closed unit disc $\mathbb{D}_L$, $\mathbb{A}^{1,\mathrm{an}}_L$, and $\mathbb{C}$), the third equation $f - 1 = (z - 1) g$ forces $f(1) = 1$, so $f \neq 0$. Thus there exists $k \in \mathbb{Z}_{\ge 0}$ with $a_k \neq 0$, forcing $c = \pi^k$. For every $n \neq k$, $|\pi^n| \neq |\pi^k|$ implies $\pi^n \neq \pi^k$, so $a_n = 0$. Hence $f(z) = a_k z^k$, and $f(1) = 1$ gives $a_k = 1$, so $f(z) = z^k$ and $g(z) = (z^k - 1)/(z - 1) = \sum_{j=0}^{k-1} z^j$.

(2) Immediate since $z^k - 1 = (z - 1) \sum_{j=0}^{k-1} z^j$ holds in $\mathbb{Z}[z]$. $\blacksquare$

#### Theorem 3.4 (Characteristic-Free Derivative-Free $\Pi^0_1$ vs. $\Sigma^0_2$ Separation Between $L[[z]]$ and $L\langle z \rangle$) `[PROVED-MOD-CITED]`
Let $(L, |\cdot|)$ be any complete non-Archimedean valued field of **arbitrary characteristic ($0$ or $p > 0$)** with $\pi \in \mathfrak{m}_L \setminus \{0\}$.
1. **($\Sigma^0_2$-hardness in the Tate algebra $L\langle z \rangle$):** The derivative-free functional solvability problem $\mathrm{H10}^{\tau_\pi, M_2, M_3, M_5}(L\langle z \rangle; \pi, z)$ is **$\Sigma^0_2$-hard**.
2. **(Exact $\Pi^0_1$-completeness in $L[[z]]$):** Whenever $L$ is algebraically closed with $\operatorname{trdeg}_{F_0}(L) \ge \aleph_0$ and $\pi$ is either algebraic over $F_0$ with computable minimal polynomial or transcendental over $F_0$ (in particular $L = \mathbb{C}_p$ with $\pi = p$, and $L = \widehat{\overline{\mathbb{F}_q((t))}}$ with $\pi = t$), $\mathrm{H10}^{\tau_\pi, M_2, M_3, M_5}(L[[z]]; \pi, z)$ is **exact $\Pi^0_1$-complete**.

**Proof.**
(1) Given a $\Sigma^0_2$ set $A \subseteq \mathbb{N}$ and $e \in \mathbb{N}$, combine: (i) the $3$-equation gadget (3.6) in $(c, f, g)$, which by Lemma 3.3 forces $f = z^k$ ($k \in \mathbb{Z}_{\ge 0}$); (ii) the $5$-section constraint $f = \sum_{r=1}^4 z^r M_5(w_r)$, which forces $5 \nmid k$ (in particular $k \ge 1$); and (iii) the $\pi$-scaled linear Mahler Minsky system $\mathcal{M}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, \pi}$ of Section 1.2 with $u_1 = f + \mathrm{In}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, \pi}(1)$ and $u_r = \mathrm{In}_{\widetilde{M}_e^{(2)}}^{\mathrm{Mah}, \pi}(r)$ ($2 \le r \le S$). Soundness in $L\langle z \rangle$ and completeness in $L\langle z \rangle$ (with $k = 2^{2^m}$ and $u_r(z) = \sum_{q_n = r} \pi^n z^{5^n 2^{a_n} 3^{b_n}} \in L\langle z \rangle$) follow verbatim from Theorem 3.2(2) and Theorem 1.2(1).

(2) $\Pi^0_1$-hardness follows from Theorem 1.2(2). Since both $\tau_\pi$ and $M_d$ preserve $z^N L[[z]]$ for every $N \ge 1$, the $\mathrm{ACF}_{\operatorname{char}(L)}$-compactness, Löwenheim–Skolem, and Tarski quantifier elimination proof of Theorem 1.2(3) (over $F_1 := F_0(\pi) \subset L$, using that $\operatorname{trdeg}_{F_1}(L) \ge 2^{\aleph_0} > \aleph_0$ because $L$ is complete) places $\mathrm{H10}^{\tau_\pi, M_2, M_3, M_5}(L[[z]]; \pi, z)$ in $\Pi^0_1$. $\blacksquare$

*(Note why $L[[z]]$ avoids the $\Sigma^0_2$ lower bound of (1): in $L[[z]]$, $z - 1$ is a unit, so $f = 0, g = (1 - z)^{-1}$ trivially solves $f - 1 = (z - 1) g$.)*

---

## 4. Breaking the $E_\pi$-Modular $\Pi^0_1$ Barrier: $\Sigma^0_2$-Hardness of Non-Modular Global $q$-Difference Equations over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$

In pure first-order $q$-difference equations over entire functions $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ (or $\mathcal{O}(\mathbb{C})$ with $\tau_{1/2}(f)(z) = f(z/2)$), the $E_\pi$-modular fragment—where equations hold modulo the $q$-Pochhammer entire function $E_\pi(z) = \prod_{k \ge 0} (1 - \pi^k z)$—is exact $\Pi^0_1$-complete over every algebraically closed complete valued field ($\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$). It was left open whether **non-modular** global $q$-difference equations can break past $\Pi^0_1$ over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, or $\mathbb{C}$.

Lemma 3.3 resolves this decisively: the $3$-equation non-modular gadget $\tau_\pi(c) = c$, $\tau_\pi(f) = c f$, $f - 1 = (z - 1) g$ existentially defines $c = \pi^k$ ($k \in \mathbb{Z}_{\ge 0}$) directly in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ and $\mathcal{O}(\mathbb{C})$, lifting the complexity of full pure first-order $q$-difference equations strictly above $\Pi^0_1$ to **$\Sigma^0_2$-hardness**!

#### Theorem 4.1 ($\Sigma^0_2$-Hardness of Full Pure First-Order $q$-Difference Equations over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$) `[PROVED-MOD-CITED]`
1. **(All complete non-Archimedean fields, all characteristics):** For **every** complete non-Archimedean valued field $(L, |\cdot|)$ of arbitrary characteristic ($0$ or $p > 0$) and every $\pi \in \mathfrak{m}_L \setminus \{0\}$—in particular, **$L = \mathbb{C}_p$ ($\pi = p$)** and **$L = \widehat{\overline{\mathbb{F}_q((t))}}$ ($\pi = t$)**—the pure first-order $q$-difference solvability problem $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ (zero derivatives, coefficients in $\mathbb{Z}[\pi, z]$) is **$\Sigma^0_2$-hard**.
2. **(Complex entire functions $\mathcal{O}(\mathbb{C})$):** With $\tau_{1/2}(f)(z) = f(z/2)$ and coefficients strictly in $\mathbb{Z}[z]$, the pure first-order $q$-difference solvability problem $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}(\mathbb{C}); z)$ is **$\Sigma^0_2$-hard** (and belongs to $\Sigma^1_1$).
3. **(Strict modular-vs.-non-modular separation):** Over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$, full non-modular $\mathrm{H10}^{\tau_\pi}$ is **strictly harder** than $E_\pi$-modular $\mathrm{H10}^{\tau_\pi, E_\pi\text{-mod}}$ (which is exact $\Pi^0_1$-complete).

**Proof.**
(1) Given a $\Sigma^0_2$ set $A \subseteq \mathbb{N}$ and $e \in \mathbb{N}$, let $M_e^{(2)}$ be the coprime-invariant deterministic $2$-counter Minsky machine of Section 3.2, so that for every $k \in \mathbb{Z}_{\ge 0}$,
$$M_e^{(2)} \text{ started in } (1, k + 1, 0) \text{ never halts} \iff v_2(k + 1) \ge 1 \text{ and } (e, v_2(k + 1)) \notin W.$$
Construct the finite first-order $q$-difference system $\Sigma_e^{\mathrm{glob}}$ over $\mathbb{Z}[\pi, z]$ in unknowns $(c, f, g, E, \widetilde{E}, \{s_q\}_{q \in Q}, a_1, a_2, z_1, z_2, w_1, w_2)$ plus divisibility quotients by taking:
- the $3$-equation non-modular eigenfunction gadget (3.6):
  $$\tau_\pi(c) = c, \qquad \tau_\pi(f) = c \cdot f, \qquad f - 1 = (z - 1) g;$$
- the $q$-Pochhammer clock equations $E = (1 - z) \tau_\pi(E)$ and $E - 1 = z \widetilde{E}$ (whose unique entire solution is $E_\pi(z) = \prod_{k \ge 0} (1 - \pi^k z)$, with exact $E_\pi$-divisibility and unconditional Weierstrass–Lagrange interpolation on $\{\pi^{-n} : n \ge 0\}$);
- the one-hot state equations, zero-test equations, transition equations, and non-halting equation $s_S = E \cdot r_{\mathrm{halt}}$ for $M_e^{(2)}$ with geometric counter encoding $a_j(\pi^{-n}) = \pi^{c_j^{(n)}}$;
- the **parameterized initial-configuration equations** at $z = 1$ ($n = 0$):
  $$s_1 - 1 = (z - 1) t_0, \qquad a_1 - \pi c = (z - 1) t_1, \qquad a_2 - 1 = (z - 1) t_2. \tag{4.1}$$

*Soundness ($\Rightarrow$):* Suppose $\Sigma_e^{\mathrm{glob}}$ has a solution in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. By Lemma 3.3(1), $c = \pi^k$ for some $k \in \mathbb{Z}_{\ge 0}$. Evaluating (4.1) at $z = 1$ gives $s_1(1) = 1$, $a_1(1) = \pi c = \pi^{k+1}$, and $a_2(1) = 1 = \pi^0$. Inducting on $n \ge 0$ along the clock orbit $\{\pi^{-n} : n \ge 0\}$ shows that $(q^{(n)}, a_1(\pi^{-n}), a_2(\pi^{-n})) = (q^{(n)}, \pi^{c_1^{(n)}}, \pi^{c_2^{(n)}})$ traces the deterministic run of $M_e^{(2)}$ started in $(1, k + 1, 0)$. Since $s_S(\pi^{-n}) = 0$ for all $n \ge 0$, $M_e^{(2)}$ never halts from $(1, k + 1, 0)$, so $m := v_2(k + 1) \ge 1$ satisfies $(e, m) \notin W$, whence $e \in A$.

*Completeness ($\Leftarrow$):* If $e \in A$, choose $m \in \mathbb{Z}_{\ge 1}$ with $(e, m) \notin W$, and set $k := 2^m - 1 \in \mathbb{Z}_{\ge 0}$ (so $k + 1 = 2^m$ and $v_2(k + 1) = m \ge 1$). Then $M_e^{(2)}$ started in $(1, k + 1, 0)$ never halts. By Lemma 3.3(2), $(c, f, g) = (\pi^k, z^k, \sum_{j=0}^{k-1} z^j) \in L[z]^3 \subset \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)^3$ solves (3.6). By unconditional non-Archimedean Weierstrass–Lagrange interpolation on $\{\pi^{-n} : n \ge 0\}$ (constructing $\phi_n(z) := (\prod_{j \neq n}(1 - \pi^{j-n}))^{-1} \prod_{j \neq n}(1 - \pi^j z)$ and $w(z) := \sum_{n=0}^\infty w_n \phi_n(z) (\pi^n z)^{M_n}$ with $M_n$ chosen so $|w_n| \|\phi_n\|_{|\pi|^{-(n-1)}} |\pi|^{M_n} \le |\pi|^n$), the infinite run sequences $s_{q, n} := \delta_{q, q^{(n)}}$, $a_{j, n} := \pi^{c_j^{(n)}}$, $z_{j, n} := \delta_{0, c_j^{(n)}}$, and $w_{j, n} := 0$ (if $c_j^{(n)} = 0$) or $(\pi^{c_j^{(n)}} - 1)^{-1}$ (if $c_j^{(n)} \ge 1$) interpolate to entire functions in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, and exact $E_\pi$-divisibility supplies all auxiliary quotients.

(2) In $\mathcal{O}(\mathbb{C})$ with $\tau_{1/2}(f)(z) = f(z/2)$, apply the identical construction with $\pi = \frac{1}{2}$, clearing denominators so all coefficients lie in $\mathbb{Z}[z]$: the initial condition $a_1 - \pi c = (z - 1) t_1$ becomes $2 a_1 - c = (z - 1) t_1$ (forcing $a_1(1) = c/2 = 2^{-(k+1)}$), increment is $2 a_j - \tau_{1/2}(a_j) \equiv 0$, and decrement is $a_j - 2 \tau_{1/2}(a_j) \equiv 0 \pmod{\tau_{1/2}(E_{1/2})}$. Lemma 3.3(1)–(2) and Archimedean Weierstrass–Lagrange interpolation on $\{2^n : n \ge 0\}$ yield $\Sigma^0_2$-hardness. Coding Taylor coefficients of complex entire functions by fast Cauchy sequences of rationals places $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}(\mathbb{C}); z)$ in $\Sigma^1_1$.

(3) Immediate by comparing (1)–(2) with exact $\Pi^0_1$-completeness of the $E_\pi$-modular fragment over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$. $\blacksquare$

#### Open Problem 4.2 (Exact Complexity of Full $\mathrm{H10}^{\tau_\pi}$ over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}$) `[OPEN]`
Theorem 4.1 proves that full non-modular $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}(\mathbb{C}); z)$ and $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p}); p, z)$ lie in the range $[\Sigma^0_2\text{-hard},\; \Sigma^1_1]$. Can non-modular global $q$-difference equations over $\mathbb{C}$ or $\mathbb{C}_p$ enforce a global boundedness / recurrence witness to achieve $\Sigma^1_1$-completeness, or are they strictly below $\Sigma^1_1$ (e.g., $\Sigma^0_2$-complete)?

---

## 5. Summary Complexity Landscape

| One-Variable Function Ring $R$ | Operators $\mathcal{F}$ | $\operatorname{char}$ | Complexity of $\mathrm{H10}^{\mathcal{F}}(R; \cdot)$ | Result |
|---|---|---|---|---|
| $\mathbb{F}_q[[z]]$ ($q = p^k$), $\mathbb{Z}_p[[z]]$ | $M_2, M_3, M_5$ (linear) | $p > 0$ / $0$ | **Exact $\Pi^0_1$-complete** | Thm 1.2 |
| $\mathbb{C}[[z]]$, $\mathbb{C}_p[[z]]$, $\overline{\mathbb{F}_p(t)}[[z]]$, $\widehat{\overline{\mathbb{F}_q((t))}}[[z]]$ | $M_2, M_3, M_5$ (linear) | $0$ / $p > 0$ | **Exact $\Pi^0_1$-complete** | Thm 1.2 |
| $\mathbb{F}_q[[z]]$ ($q = p^k$, $\ell_1 \neq \ell_2 \neq p$) | $M_{\ell_1}, M_{\ell_2}$ (2 ops!) | $p > 0$ | **Exact $\Pi^0_1$-complete** | Thm 2.1 |
| $\mathbb{F}_q[[z]]$ ($q = p^k$) | $M_q$ (single op) | $p > 0$ | $= \mathrm{H10}(\mathbb{F}_q[[z]]; z)$ (Frobenius) | Thm 2.1 |
| $L\langle z \rangle$, $\mathcal{O}_b(\mathbb{D}^\circ_L)$, $\mathcal{O}(\mathbb{D}^\circ_L)$ | $M_2, M_3, M_5$ (linear) | $0$ / $p > 0$ | **$\Pi^0_1$-hard** | Thm 1.2 |
| $\mathbb{C}[[z]]$ | $\frac{d}{dz}, M_2, M_3, M_5$ | $0$ | **Exact $\Pi^0_1$-complete** | Thm 3.2 |
| $\mathcal{O}_{\mathbb{Q}}(\mathbb{D}) \subseteq R \subseteq \mathbb{C}[[z]]_s$ ($0 \le s < \infty$) | $\frac{d}{dz}, M_2, M_3, M_5$ | $0$ | **$\Sigma^0_2$-hard** ($\in \Sigma^1_1$ for $s \in \mathbb{Q}_{\ge 0}$) | Thm 3.2 |
| $\mathbb{C}[[z]]_{\mathrm{Gev}}$ | $\frac{d}{dz}, M_2, M_3, M_5$ | $0$ | **$\Pi^0_1$-hard** ($\in \Sigma^1_1$) | Thm 3.2 |
| $\mathbb{C}_p[[z]]$, $\widehat{\overline{\mathbb{F}_q((t))}}[[z]]$ | $\tau_\pi, M_2, M_3, M_5$ | $0$ / $p > 0$ | **Exact $\Pi^0_1$-complete** | Thm 3.4 |
| Tate algebra $L\langle z \rangle$ (any complete non-Arch. $L$) | $\tau_\pi, M_2, M_3, M_5$ | $0$ / $p > 0$ | **$\Sigma^0_2$-hard** (zero derivatives!) | Thm 3.4 |
| $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p})$, $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\widehat{\overline{\mathbb{F}_q((t))}}})$, $\mathcal{O}(\mathbb{C})$ | $\tau_\pi$ ($E_\pi$-modular) | $0$ / $p > 0$ | **Exact $\Pi^0_1$-complete** | Prior |
| $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p})$, $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\widehat{\overline{\mathbb{F}_q((t))}}})$, $\mathcal{O}(\mathbb{C})$ | $\tau_\pi$ (full non-modular) | $0$ / $p > 0$ | **$\Sigma^0_2$-hard** ($\in \Sigma^1_1$ for $\mathcal{O}(\mathbb{C})$) | Thm 4.1 |

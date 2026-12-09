# Exact $\Sigma^1_1$-Completeness and the $\Pi^0_1$/$\Sigma^1_1$ Dichotomy for Pure $q$-Difference Equations in Non-Archimedean and Real Entire Functions

This note establishes the exact analytical-hierarchy complexity of pure first-order one-variable $q$-difference polynomial equations $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$—with **no derivative $\frac{d}{dz}$** and **coefficients in $\mathbb{Z}[\pi, z]$**—across **all characteristics ($0$ and $p > 0$)** and across both non-Archimedean and Archimedean complete valued fields:

1. **Unconditional Non-Archimedean Weierstrass–Lagrange Interpolation and Exact $E_\pi$-Divisibility (Lemma 1.1):** Over every complete non-Archimedean valued field $(L, |\cdot|)$ of arbitrary characteristic and every $\pi \in \mathfrak{m}_L \setminus \{0\}$, the $q$-Pochhammer entire function $E_\pi(z) = \prod_{k \ge 0} (1 - \pi^k z)$ is uniquely defined by $E = (1 - z) \tau_\pi(E)$ and $E - 1 = z \widetilde{E}$, cuts out the exact ideal of entire functions vanishing on $\{\pi^{-n} : n \ge 0\}$, and supports **unconditional interpolation**: **every** sequence $(w_n)_{n \ge 0} \in L^{\mathbb{N}}$ (with **no growth bound**) interpolates to an entire function $w \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ with $w(\pi^{-n}) = w_n$.
2. **Universal Characteristic-Free $\Pi^0_1$-Hardness (Theorem 2.1):** For **every** complete non-Archimedean valued field $(L, |\cdot|)$ of arbitrary characteristic ($0$ or $p > 0$) and arbitrary value group (discrete or non-discrete—including $\mathbb{Q}_p$, $\mathbb{C}_p$, $\mathbb{F}_q((t))$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}((t))$), the pure first-order $q$-difference solvability problem $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is **$\Pi^0_1$-hard** (hence undecidable), via a direct geometric-counter encoding $c \mapsto \pi^c$ of deterministic $2$-counter Minsky machines.
3. **Exact $\Sigma^1_1$-Completeness over Every Local Field in All Characteristics $0$ and $p > 0$ (Theorem 3.2 & Corollary 3.3):** Over **every** complete discretely valued field $(L, v)$ with uniformizer $\pi$ and residue field $k$ of arbitrary characteristic, a single Hensel $\ell$-th power equation $y^\ell - (1 + \pi v^\ell) = E_\pi q_y$ ($\ell = 2$ if $\operatorname{char}(k) \neq 2$; $\ell = 3$ if $\operatorname{char}(k) = 2$) existentially defines the integrality condition $v(\pi^{-n}) \in \mathcal{O}_L$ for all $n \ge 0$ (Lemma 3.1). Coupled with unconditional interpolation of the non-vanishing witness $v u - 1 = E_\pi q_u$ and a valuation countdown clock, this encodes recurring nondeterministic $2$-counter Minsky machines, proving that:
   - $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is **$\Sigma^1_1$-hard** for **every** complete discretely valued field $(L, v)$ (including $\mathbb{Q}_p$, finite extensions $L/\mathbb{Q}_p$, $\mathbb{F}_q((t))$, and $K((t))$ for any field $K$);
   - $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ and $\mathrm{H10}^{\mathrm{diff}, \tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ are **exact $\Sigma^1_1$-complete** for **every non-Archimedean local field $L$** (every finite extension of $\mathbb{Q}_p$ and every $\mathbb{F}_q((t))$).
4. **Sharp $\Pi^0_1$ vs. $\Sigma^1_1$ Dichotomy for $E_\pi$-Modular Systems over Algebraically Closed Fields (Theorem 4.1):** For **every** algebraically closed complete non-Archimedean field $(L, |\cdot|)$ (such as $\mathbb{C}_p$ and $\widehat{\overline{\mathbb{F}_q((t))}}$), the restriction of $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ to $E_\pi$-modular systems is **exact $\Pi^0_1$-complete** (via Compactness, Löwenheim–Skolem, and quantifier elimination for $\mathrm{ACF}$). Thus the jump from $\Pi^0_1$ to $\Sigma^1_1$ is governed precisely by the existential definability of the valuation ring $\mathcal{O}_L$ in $L$.
5. **Domain Sharpness (Proposition 4.2) and Archimedean Real/Complex Counterparts (Theorem 5.1):** The multiplicative $q$-shift interpolation engine fails in both the Tate algebra $L\langle z \rangle$ and the open-disc ring $\mathcal{O}(\mathbb{D}^\circ_L)$, making $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ its sharp analytic domain. In the Archimedean setting with $\tau_{1/2}(f)(z) = f(z/2)$ and coefficients in $\mathbb{Z}[z]$, the same engine proves **exact $\Sigma^1_1$-completeness** of $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}_{\mathbb{R}}(\mathbb{C}); z)$ for real entire functions and **exact $\Pi^0_1$-completeness** of $E_{1/2}$-modular systems in $\mathcal{O}(\mathbb{C})$.

Every major statement is tagged `[PROVED]` (complete self-contained proof herein), `[PROVED-MOD-CITED]` (proved herein modulo explicitly named published theorems), or `[OPEN]`.

---

## 1. Setup, Exact $E_\pi$-Divisibility, and Unconditional Non-Archimedean Interpolation

Let $(L, |\cdot|)$ be a complete non-Archimedean valued field of **arbitrary characteristic** ($\operatorname{char}(L) = 0$ or $\operatorname{char}(L) = p > 0$), with valuation ring $\mathcal{O}_L := \{x \in L : |x| \le 1\}$ and maximal ideal $\mathfrak{m}_L := \{x \in L : |x| < 1\}$. Assume the valuation is nontrivial and fix $\pi \in \mathfrak{m}_L \setminus \{0\}$, so $0 < |\pi| < 1$.

The ring of **entire analytic functions** on the affine line over $L$ is
$$\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) := \Big\{ f(z) = \sum_{n=0}^\infty a_n z^n \in L[[z]] : \forall R > 0,\; \lim_{n \to \infty} |a_n| R^n = 0 \Big\},$$
equipped with the multiplicative Gauss norms $\|f\|_R := \sup_{n \ge 0} |a_n| R^n$ ($R > 0$). For each $R > 0$, the Tate algebra $L\langle R^{-1} z \rangle := \{\sum_{n \ge 0} a_n z^n \in L[[z]] : |a_n| R^n \to 0\}$ is a complete non-Archimedean Banach $L$-algebra under $\|\cdot\|_R$, and $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) = \bigcap_{R > 0} L\langle R^{-1} z \rangle$ is a Fréchet $L$-algebra.

The **multiplicative $q$-shift** $\tau_\pi \colon \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) \to \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ is the $L$-algebra automorphism defined by
$$(\tau_\pi f)(z) := f(\pi z).$$
Let $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ denote the decision problem: given a finite system of polynomial $q$-difference equations
$$P_i\big(\pi, z, f_1, \dots, f_m, \tau_\pi(f_1), \dots, \tau_\pi^r(f_m)\big) = 0 \qquad (1 \le i \le s)$$
with coefficients in $\mathbb{Z}[\pi, z]$ (projected to $\mathbb{F}_p[\pi, z]$ when $\operatorname{char}(L) = p > 0$), decide whether there exists $(f_1, \dots, f_m) \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)^m$ satisfying all equations identically. Every hardness reduction in this note uses only **first-order** equations ($r = 1$).

#### Lemma 1.1 (Unique $E_\pi$, Exact $E_\pi$-Divisibility, and Unconditional Interpolation on $\{\pi^{-n}\}$) `[PROVED]`
Let $(L, |\cdot|)$ be any complete non-Archimedean valued field of arbitrary characteristic, and fix $\pi \in \mathfrak{m}_L \setminus \{0\}$.
1. **($q$-Pochhammer function $E_\pi$):** The first-order $q$-difference system
   $$E = (1 - z) \, \tau_\pi(E), \qquad E - 1 = z \cdot \widetilde{E}$$
   has a **unique** solution $(E, \widetilde{E}) \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)^2$, given by
   $$E = E_\pi(z) := \prod_{k=0}^\infty (1 - \pi^k z) = \sum_{k=0}^\infty \frac{(-1)^k \pi^{k(k-1)/2}}{\prod_{j=1}^k (1 - \pi^j)} z^k \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L),$$
   whose zero set in $L$ (and in $\widehat{\overline{L}}$) is $\{\pi^{-n} : n \in \mathbb{Z}_{\ge 0}\}$, with every zero simple.
2. **(Exact $E_\pi$-divisibility):** An entire function $g \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ satisfies $g(\pi^{-n}) = 0$ for all $n \in \mathbb{Z}_{\ge 0}$ **if and only if** there exists $q \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ with $g = E_\pi \cdot q$. Likewise, $g(\pi^{-n}) = 0$ for all $n \ge 1$ **if and only if** there exists $q \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ with $g = \tau_\pi(E_\pi) \cdot q$.
3. **(Unconditional Weierstrass–Lagrange interpolation on $\{\pi^{-n}\}$):** For **every** sequence $(w_n)_{n \ge 0} \in L^{\mathbb{N}}$ (with **no growth restriction**), there exists an entire function $w \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ such that
   $$w(\pi^{-n}) = w_n \qquad \text{for all } n \in \mathbb{Z}_{\ge 0}.$$

**Proof.**
(1) Writing $E(z) = \sum_{k=0}^\infty c_k z^k \in L[[z]]$, the equation $E - 1 = z \widetilde{E}$ forces $c_0 = 1$, and $E(z) = (1 - z) E(\pi z)$ gives $(1 - \pi^k) c_k = -\pi^{k-1} c_{k-1}$ for all $k \ge 1$. Since $0 < |\pi| < 1$, we have $|1 - \pi^k| = 1 \neq 0$, so $c_k = (-1)^k \pi^{k(k-1)/2} \prod_{j=1}^k (1 - \pi^j)^{-1}$ is uniquely determined with $|c_k| = |\pi|^{k(k-1)/2}$. For every $R > 0$, $|c_k| R^k = |\pi|^{k(k-1)/2} R^k \to 0$, so $E_\pi \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ and $\widetilde{E} = (E_\pi - 1)/z \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. On every disc $|z| \le R$, the partial products $\prod_{k=0}^N (1 - \pi^k z)$ converge in $\|\cdot\|_R$ to a solution of $E = (1 - z) \tau_\pi(E)$ with $E(0) = 1$, which must equal $E_\pi$ by uniqueness; hence its zeros are precisely $\{\pi^{-n} : n \ge 0\}$, all simple.

(2) The $(\Leftarrow)$ direction is immediate since $E_\pi(\pi^{-n}) = 0$ for all $n \ge 0$ and $\tau_\pi(E_\pi)(\pi^{-n}) = E_\pi(\pi^{-(n-1)}) = 0$ for all $n \ge 1$. For $(\Rightarrow)$, suppose $g \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ vanishes at every $\pi^{-n}$ ($n \ge 0$). Fix any $R > 0$, and let $K_R := \max(\{-1\} \cup \{k \ge 0 : |\pi|^{-k} \le R\})$. Factor $E_\pi(z) = P_R(z) U_R(z)$, where
$$P_R(z) := \prod_{k=0}^{K_R} (1 - \pi^k z), \qquad U_R(z) := \prod_{k = K_R + 1}^\infty (1 - \pi^k z).$$
For every $k > K_R$, we have $|\pi|^k R < 1$, so $\|1 - \pi^k z - 1\|_R = |\pi|^k R \le |\pi|^{K_R + 1} R < 1$. By the non-Archimedean triangle inequality and multiplicativity of $\|\cdot\|_R$, the partial products of $U_R$ converge in $L\langle R^{-1} z \rangle$ with $\|U_R - 1\|_R \le |\pi|^{K_R + 1} R < 1$; hence $U_R$ is a unit in $L\langle R^{-1} z \rangle$ with inverse $U_R^{-1} = \sum_{j=0}^\infty (1 - U_R)^j$.

Meanwhile, for any $h(z) = \sum_{j=0}^\infty a_j z^j \in L\langle R^{-1} z \rangle$ and any $\alpha \in L$ with $|\alpha| \le R$ and $h(\alpha) = 0$, the coefficients $b_m := \sum_{j=m+1}^\infty a_j \alpha^{j - m - 1}$ satisfy $|b_m| R^m \le R^{-1} \sup_{j \ge m+1} |a_j| R^j \to 0$ and $(z - \alpha) \sum_{m=0}^\infty b_m z^m = h(z)$, so $h / (z - \alpha) \in L\langle R^{-1} z \rangle$. Applying this inductively to $\alpha = \pi^{-k}$ ($0 \le k \le K_R$) yields $g / P_R \in L\langle R^{-1} z \rangle$, and therefore $q_R := (g / P_R) U_R^{-1} \in L\langle R^{-1} z \rangle$ satisfies $E_\pi q_R = g$. Since $L[[z]]$ is an integral domain and $E_\pi \neq 0$, the formal quotient $q := q_R \in L[[z]]$ is independent of $R > 0$ and lies in $\bigcap_{R > 0} L\langle R^{-1} z \rangle = \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. The identical argument for $\tau_\pi(E_\pi)(z) = \prod_{k=1}^\infty (1 - \pi^k z)$ proves the second assertion.

(3) For each $n \ge 0$, the product
$$D_n := \prod_{j \neq n} (1 - \pi^{j - n}) = \Big(\prod_{j=0}^{n-1} (1 - \pi^{j - n})\Big) \Big(\prod_{k=1}^\infty (1 - \pi^k)\Big)$$
converges in $L$ with $|D_n| = |\pi|^{-n(n+1)/2} \neq 0$, so
$$\phi_n(z) := D_n^{-1} \prod_{j \neq n} (1 - \pi^j z) \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$$
satisfies $\phi_n(\pi^{-m}) = \delta_{n, m}$ for all $m \ge 0$. Let $(w_n)_{n \ge 0} \in L^{\mathbb{N}}$ be arbitrary. Set $M_0 := 0$; for each $n \ge 1$, put $R_n := |\pi|^{-(n-1)}$, observe that $\|\pi^n z\|_{R_n} = |\pi|^n R_n = |\pi| < 1$, and choose an integer $M_n \in \mathbb{Z}_{\ge 0}$ large enough that
$$|w_n| \cdot \|\phi_n\|_{R_n} \cdot |\pi|^{M_n} \le |\pi|^n.$$
Define
$$w(z) := \sum_{n=0}^\infty w_n \, \phi_n(z) \, (\pi^n z)^{M_n}.$$
For any fixed $R > 0$ and all $n \ge 1$ with $R_n \ge R$, monotonicity and multiplicativity of Gauss norms give
$$\big\| w_n \, \phi_n(z) \, (\pi^n z)^{M_n} \big\|_R \le \big\| w_n \, \phi_n(z) \, (\pi^n z)^{M_n} \big\|_{R_n} = |w_n| \, \|\phi_n\|_{R_n} \, |\pi|^{M_n} \le |\pi|^n \longrightarrow 0 \qquad (n \to \infty).$$
By completeness of $L\langle R^{-1} z \rangle$ for every $R > 0$, the series converges in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. Because evaluation at $z = \pi^{-m}$ is continuous with respect to $\|\cdot\|_{|\pi|^{-m}}$, term-by-term evaluation gives
$$w(\pi^{-m}) = \sum_{n=0}^\infty w_n \, \phi_n(\pi^{-m}) \, (\pi^n \pi^{-m})^{M_n} = w_m \cdot 1 \cdot 1^{M_m} = w_m \qquad (\forall m \ge 0). \qquad \blacksquare$$

---

## 2. Universal Characteristic-Free $\Pi^0_1$-Hardness via Geometric-Counter Minsky Machines

We now show that pure first-order $q$-difference equations in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ simulate arbitrary deterministic $2$-counter Minsky machines by encoding a counter value $c \in \mathbb{Z}_{\ge 0}$ as the geometric power $\pi^c \in \mathcal{O}_L$.

A deterministic $2$-counter Minsky machine $M = (Q, q_0, q_{\mathrm{halt}}, \delta)$ consists of a finite state set $Q$, an initial state $q_0 \in Q$, a halting state $q_{\mathrm{halt}} \in Q$, and an instruction for each $q \in Q \setminus \{q_{\mathrm{halt}}\}$ of one of two forms ($j \in \{1, 2\}$):
- $\mathrm{INC}(j, q')$: increment counter $C_j$ by $1$, leave the other counter unchanged, and enter $q'$;
- $\mathrm{JZDEC}(j, q_{\mathrm{zero}}, q_{\mathrm{pos}})$: if $C_j = 0$, leave both counters unchanged and enter $q_{\mathrm{zero}}$; if $C_j > 0$, decrement $C_j$ by $1$, leave the other counter unchanged, and enter $q_{\mathrm{pos}}$.

#### Theorem 2.1 (Universal Characteristic-Free $\Pi^0_1$-Hardness of $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$) `[PROVED-MOD-CITED]`
Let $(L, |\cdot|)$ be **any** complete non-Archimedean valued field of **arbitrary characteristic ($0$ or $p > 0$)** and **arbitrary value group** (discrete or non-discrete—including $\mathbb{Q}_p$, $\mathbb{C}_p$, $\mathbb{F}_q((t))$, $\widehat{\overline{\mathbb{F}_q((t))}}$, and $\mathbb{C}((t))$), and fix $\pi \in \mathfrak{m}_L \setminus \{0\}$. There is a computable map $M \mapsto \Sigma_M$ from deterministic $2$-counter Minsky machines to finite first-order $q$-difference systems over $\mathbb{Z}[\pi, z]$ such that
$$\Sigma_M \text{ is solvable in } \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) \iff M \text{ does not halt from } (q_0, 0, 0).$$
Consequently, **$\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is $\Pi^0_1$-hard (undecidable)**.

**Proof.**
Given $M = (Q, q_0, q_{\mathrm{halt}}, \delta)$, construct the finite first-order $q$-difference system $\Sigma_M$ in unknowns $E, \widetilde{E}$, state indicators $\{s_q : q \in Q\}$, counters $a_1, a_2$, zero-test indicators $z_1, z_2$, nonzero witnesses $w_1, w_2$, and auxiliary divisibility quotients $r_\bullet, u_\bullet, t_\bullet, h_\bullet$:

1. **Clock locus $E = E_\pi(z)$:**
   $$E = (1 - z) \, \tau_\pi(E), \qquad E - 1 = z \cdot \widetilde{E}.$$
2. **Mutually exclusive one-hot state encoding on $\{\pi^{-n} : n \ge 0\}$ (valid in all characteristics, including $\operatorname{char}(L) = 2$):**
   $$s_q (s_q - 1) = E \cdot r_q \;\; (q \in Q), \qquad s_q s_{q'} = E \cdot r_{q, q'} \;\; (q \neq q' \in Q), \qquad \sum_{q \in Q} s_q - 1 = E \cdot r_{\mathrm{sum}}.$$
3. **Exact zero-test on $\{\pi^{-n} : n \ge 0\}$ ($j \in \{1, 2\}$):**
   $$z_j (z_j - 1) = E \cdot u_{j, 1}, \qquad z_j (a_j - 1) = E \cdot u_{j, 2}, \qquad (1 - z_j)\big((a_j - 1) w_j - 1\big) = E \cdot u_{j, 3}.$$
4. **Initial configuration $(q_0, 0, 0)$ at $n = 0$ ($z = 1$) and non-halting:**
   $$s_{q_0} - 1 = (z - 1) t_0, \qquad a_1 - 1 = (z - 1) t_1, \qquad a_2 - 1 = (z - 1) t_2, \qquad s_{q_{\mathrm{halt}}} = E \cdot r_{\mathrm{halt}}.$$
5. **Transition laws from step $n$ ($\tau_\pi(\cdot)$ at $z = \pi^{-(n+1)}$) to step $n + 1$ ($(\cdot)$ at $z = \pi^{-(n+1)}$):**
   For each $q \in Q \setminus \{q_{\mathrm{halt}}\}$, writing $j' := 3 - j$ for the other counter:
   - If $\delta(q) = \mathrm{INC}(j, q')$:
     $$\tau_\pi(s_q)(s_{q'} - 1) = \tau_\pi(E) h_{q, \mathrm{st}}, \qquad \tau_\pi(s_q)\big(a_j - \pi \, \tau_\pi(a_j)\big) = \tau_\pi(E) h_{q, j}, \qquad \tau_\pi(s_q)\big(a_{j'} - \tau_\pi(a_{j'})\big) = \tau_\pi(E) h_{q, j'}.$$
   - If $\delta(q) = \mathrm{JZDEC}(j, q_{\mathrm{zero}}, q_{\mathrm{pos}})$:
     $$\tau_\pi(s_q) \tau_\pi(z_j) (s_{q_{\mathrm{zero}}} - 1) = \tau_\pi(E) h_{q, 0, \mathrm{st}}, \qquad \tau_\pi(s_q) \tau_\pi(z_j) \big(a_j - \tau_\pi(a_j)\big) = \tau_\pi(E) h_{q, 0, j},$$
     $$\tau_\pi(s_q) \tau_\pi(z_j) \big(a_{j'} - \tau_\pi(a_{j'})\big) = \tau_\pi(E) h_{q, 0, j'},$$
     $$\tau_\pi(s_q)\big(1 - \tau_\pi(z_j)\big)(s_{q_{\mathrm{pos}}} - 1) = \tau_\pi(E) h_{q, +, \mathrm{st}}, \qquad \tau_\pi(s_q)\big(1 - \tau_\pi(z_j)\big)\big(\pi \, a_j - \tau_\pi(a_j)\big) = \tau_\pi(E) h_{q, +, j},$$
     $$\tau_\pi(s_q)\big(1 - \tau_\pi(z_j)\big)\big(a_{j'} - \tau_\pi(a_{j'})\big) = \tau_\pi(E) h_{q, +, j'}.$$

We verify both directions:

($\Rightarrow$) Suppose $\Sigma_M$ has a solution in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. By Lemma 1.1(1), $E = E_\pi$. For every $n \ge 0$, evaluating (2) at $z = \pi^{-n}$ gives $s_q(\pi^{-n}) \in \{0, 1\}$, $s_q(\pi^{-n}) s_{q'}(\pi^{-n}) = 0$ ($q \neq q'$), and $\sum_{q \in Q} s_q(\pi^{-n}) = 1$; hence in every characteristic there is a **unique** $q^{(n)} \in Q$ with $s_{q^{(n)}}(\pi^{-n}) = 1$ and $s_q(\pi^{-n}) = 0$ for $q \neq q^{(n)}$. By (4), $s_{q_{\mathrm{halt}}}(\pi^{-n}) = 0$ for all $n \ge 0$, so $q^{(n)} \neq q_{\mathrm{halt}}$. Evaluating (3) at $z = \pi^{-n}$ forces $z_j(\pi^{-n}) = 1 \iff a_j(\pi^{-n}) = 1$.

We prove by induction on $n \ge 0$ that $(q^{(n)}, a_1(\pi^{-n}), a_2(\pi^{-n})) = (q^{(n)}, \pi^{c_1^{(n)}}, \pi^{c_2^{(n)}})$, where $(q^{(n)}, c_1^{(n)}, c_2^{(n)})$ is the $n$-th configuration of $M$ starting from $(q_0, 0, 0)$. For $n = 0$, (4) evaluated at $z = 1$ gives $q^{(0)} = q_0$ and $a_1(1) = a_2(1) = 1 = \pi^0$. Assume the claim holds at step $n$. Since $0 < |\pi| < 1$, we have $\pi^{c_j^{(n)}} = 1 \iff c_j^{(n)} = 0$, so $z_j(\pi^{-n}) = 1 \iff c_j^{(n)} = 0$. Evaluating (5) at $z = \pi^{-(n+1)}$ (where $\tau_\pi(E)(\pi^{-(n+1)}) = E_\pi(\pi^{-n}) = 0$ and $(\tau_\pi f)(\pi^{-(n+1)}) = f(\pi^{-n})$) and using $\pi \neq 0$ in $L$ for the decrement equation $\pi a_j(\pi^{-(n+1)}) = \pi^{c_j^{(n)}} \implies a_j(\pi^{-(n+1)}) = \pi^{c_j^{(n)} - 1}$, we obtain that $(q^{(n+1)}, a_1(\pi^{-(n+1)}), a_2(\pi^{-(n+1)}))$ matches the $(n+1)$-th configuration of $M$. Since $q^{(n)} \neq q_{\mathrm{halt}}$ for all $n \ge 0$, $M$ never halts.

($\Leftarrow$) Suppose $M$ does not halt from $(q_0, 0, 0)$, with infinite run $(q^{(n)}, c_1^{(n)}, c_2^{(n)})_{n \ge 0}$. Define sequences in $L$ by $s_{q, n} := \delta_{q, q^{(n)}}$, $a_{j, n} := \pi^{c_j^{(n)}}$, $z_{j, n} := \delta_{0, c_j^{(n)}}$, and
$$w_{j, n} := \begin{cases} 0 & \text{if } c_j^{(n)} = 0, \\ (\pi^{c_j^{(n)}} - 1)^{-1} & \text{if } c_j^{(n)} \ge 1. \end{cases}$$
(Note that $|\pi^{c_j^{(n)}} - 1| = 1$ whenever $c_j^{(n)} \ge 1$, so $w_{j, n}$ is well-defined and uniformly bounded by $1$.) By Lemma 1.1(3), these sequences interpolate to entire functions $s_q, a_j, z_j, w_j \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, and by Lemma 1.1(2) all divisibility quotients $r_\bullet, u_\bullet, t_\bullet, h_\bullet$ exist in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, solving $\Sigma_M$.

By Minsky's theorem (*Ann. of Math.* 74 (1961), 437–455), the halting problem for deterministic $2$-counter machines is $\Sigma^0_1$-complete; hence its complement (non-halting) is $\Pi^0_1$-complete, proving $\Pi^0_1$-hardness of $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$. $\blacksquare$

---

## 3. Exact $\Sigma^1_1$-Completeness over Every Local Field in All Characteristics

We now strengthen Theorem 2.1 from $\Pi^0_1$ to **$\Sigma^1_1$-completeness** over every non-Archimedean local field (and $\Sigma^1_1$-hardness over every complete discretely valued field) by combining a single Hensel $\ell$-th power integrality equation with a valuation countdown clock.

#### Lemma 3.1 (Single-Equation Existential Integrality on $\{\pi^{-n}\}$ in Complete Discretely Valued Fields) `[PROVED]`
Let $(L, v)$ be a complete discretely valued field with normalized valuation $v \colon L^\times \twoheadrightarrow \mathbb{Z}$, valuation ring $\mathcal{O}_L$, uniformizer $\pi$ ($v(\pi) = 1$), and residue field $k = \mathcal{O}_L / \pi \mathcal{O}_L$. Choose a prime $\ell \in \{2, 3\}$ with $\ell \neq \operatorname{char}(k)$ (specifically, $\ell = 2$ if $\operatorname{char}(k) \neq 2$, and $\ell = 3$ if $\operatorname{char}(k) = 2$).
1. For any $x \in L$, there exists $y \in L$ satisfying $y^\ell = 1 + \pi x^\ell$ **if and only if** $x \in \mathcal{O}_L$.
2. An entire function $f \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ satisfies $f(\pi^{-n}) \in \mathcal{O}_L$ for all $n \in \mathbb{Z}_{\ge 0}$ **if and only if** there exist $y, q \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ such that
   $$y^\ell - (1 + \pi f^\ell) = E_\pi \cdot q.$$

**Proof.**
(1) ($\Rightarrow$) Suppose $y^\ell = 1 + \pi x^\ell$ with $y \in L$, and assume for contradiction that $v(x) \le -1$. Since $\ell \ge 2$, we have $v(\pi x^\ell) = 1 + \ell v(x) \le 1 - \ell \le -1 < 0 = v(1)$, so the strict ultrametric triangle inequality gives $v(1 + \pi x^\ell) = 1 + \ell v(x) \equiv 1 \pmod{\ell}$, contradicting $v(y^\ell) = \ell v(y) \equiv 0 \pmod{\ell}$. Hence $v(x) \ge 0$, i.e., $x \in \mathcal{O}_L$.

($\Leftarrow$) Suppose $x \in \mathcal{O}_L$, and set $P(T) := T^\ell - (1 + \pi x^\ell) \in \mathcal{O}_L[T]$. Then $v(P(1)) = v(-\pi x^\ell) \ge 1$, while $v(P'(1)) = v(\ell) = 0$ because $\ell \neq \operatorname{char}(k)$. Starting from $y_0 := 1$, Newton's iteration $y_{m+1} := y_m - P(y_m)/P'(y_m)$ satisfies $y_m \equiv 1 \pmod{\pi \mathcal{O}_L}$ (so $v(P'(y_m)) = v(\ell y_m^{\ell - 1}) = 0$) and $v(P(y_{m+1})) \ge 2 v(P(y_m))$ for all $m \ge 0$ (by Taylor expansion of the polynomial $P$ at $y_m$). Thus $(y_m)$ converges in the complete field $L$ to a root $y \in 1 + \pi \mathcal{O}_L \subset \mathcal{O}_L$ with $y^\ell = 1 + \pi x^\ell$.

(2) ($\Rightarrow$) Evaluating $y^\ell - (1 + \pi f^\ell) = E_\pi q$ at $z = \pi^{-n}$ gives $y(\pi^{-n})^\ell = 1 + \pi f(\pi^{-n})^\ell$, whence $f(\pi^{-n}) \in \mathcal{O}_L$ by (1). ($\Leftarrow$) If $f(\pi^{-n}) \in \mathcal{O}_L$ for all $n \ge 0$, then by (1) there exist $y_n \in L$ with $y_n^\ell = 1 + \pi f(\pi^{-n})^\ell$. By Lemma 1.1(3), $(y_n)$ interpolates to $y \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, and by Lemma 1.1(2) there exists $q \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ with $y^\ell - (1 + \pi f^\ell) = E_\pi q$. $\blacksquare$

---

Recall that a **nondeterministic $2$-counter Minsky machine** $M = (Q, q_0, q_{\mathrm{rec}}, \Delta)$ has a finite state set $Q$, initial state $q_0 \in Q$, designated **recurrent state** $q_{\mathrm{rec}} \in Q$, and for each $q \in Q$ either a deterministic instruction $\mathrm{INC}(j, q')$ or $\mathrm{JZDEC}(j, q_{\mathrm{zero}}, q_{\mathrm{pos}})$, or a binary nondeterministic choice $\mathrm{CHOICE}(q_1, q_2)$ (with $q_1 \neq q_2$, leaving both counters unchanged and entering either $q_1$ or $q_2$). By Harel (*J. ACM* 33 (1986), no. 1, 224–248) and Alur–Henzinger (*J. ACM* 41 (1994), no. 1, 181–203, Lemma 9 / Theorem 10), the **recurrence problem**
$$\mathrm{REC}_{2\mathrm{CM}} := \big\{ M : M \text{ has an infinite run from } (q_0, 0, 0) \text{ visiting } q_{\mathrm{rec}} \text{ infinitely often} \big\}$$
is **$\Sigma^1_1$-complete**.

#### Theorem 3.2 (Exact $\Sigma^1_1$-Completeness of Pure First-Order $q$-Difference Equations over Every Local Field) `[PROVED-MOD-CITED]`
Let $(L, v)$ be a complete discretely valued field of **arbitrary characteristic ($0$ or $p > 0$)** with uniformizer $\pi$ and residue field $k$.
1. **($\Sigma^1_1$-hardness for all complete DVFs):** There is a computable map $M \mapsto \Sigma^{\mathrm{rec}}_M$ from nondeterministic $2$-counter Minsky machines to finite first-order $q$-difference systems over $\mathbb{Z}[\pi, z]$ such that
   $$\Sigma^{\mathrm{rec}}_M \text{ is solvable in } \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L) \iff M \in \mathrm{REC}_{2\mathrm{CM}}.$$
   In particular, $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is **$\Sigma^1_1$-hard** for every complete discretely valued field $(L, v)$ (including $\mathbb{Q}_p$, every finite extension $L/\mathbb{Q}_p$, $\mathbb{F}_q((t))$, and $K((t))$ for any field $K$).
2. **(Exact $\Sigma^1_1$-completeness for all local fields):** Whenever $L$ is a **non-Archimedean local field** (i.e., a finite extension of $\mathbb{Q}_p$ or $\mathbb{F}_q((t))$), the pure first-order $q$-difference solvability problem $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is **exact $\Sigma^1_1$-complete**.

**Proof.**
(1) Let $\ell \in \{2, 3\}$ be a prime with $\ell \neq \operatorname{char}(k)$. Given a nondeterministic $2$-counter machine $M = (Q, q_0, q_{\mathrm{rec}}, \Delta)$, form $\Sigma^{\mathrm{rec}}_M$ by taking equations (1)–(3) and the initial conditions of (4) from Theorem 2.1 (dropping $s_{q_{\mathrm{halt}}} = E r_{\mathrm{halt}}$), keeping the deterministic transition equations of (5), adding for each $\mathrm{CHOICE}(q_1, q_2)$ state $q$ ($q_1 \neq q_2$) the transition equations
$$\tau_\pi(s_q)(s_{q_1} + s_{q_2} - 1) = \tau_\pi(E) h_{q, \mathrm{st}}, \qquad \tau_\pi(s_q)\big(a_1 - \tau_\pi(a_1)\big) = \tau_\pi(E) h_{q, 1}, \qquad \tau_\pi(s_q)\big(a_2 - \tau_\pi(a_2)\big) = \tau_\pi(E) h_{q, 2},$$
and adjoining **three valuation-countdown-clock equations** in new unknowns $v, y, u, q_y, q_u, h_{\mathrm{clk}}$:
$$\text{(I)}\quad y^\ell - (1 + \pi v^\ell) = E \cdot q_y, \qquad \text{(II)}\quad v \cdot u - 1 = E \cdot q_u, \qquad \text{(III)}\quad \big(1 - \tau_\pi(s_{q_{\mathrm{rec}}})\big)\big(\pi v - \tau_\pi(v)\big) = \tau_\pi(E) \cdot h_{\mathrm{clk}}.$$

- **Soundness ($\Rightarrow$):** Suppose $\Sigma^{\mathrm{rec}}_M$ is solvable in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$. Because $q_1 \neq q_2$ in every $\mathrm{CHOICE}(q_1, q_2)$ state and exactly one $s_{q'}(\pi^{-(n+1)})$ equals $1$ (with all others $0$), the equation $s_{q_1}(\pi^{-(n+1)}) + s_{q_2}(\pi^{-(n+1)}) = 1$ forces $q^{(n+1)} \in \{q_1, q_2\}$ in **every** characteristic (including $\operatorname{char}(L) = 2$). By induction as in Theorem 2.1, $(q^{(n)}, c_1^{(n)}, c_2^{(n)})_{n \ge 0}$ is a valid infinite run of $M$ starting from $(q_0, 0, 0)$.

  For every $n \ge 0$, equation (I) and Lemma 3.1(2) force $v(\pi^{-n}) \in \mathcal{O}_L$, while equation (II) evaluated at $z = \pi^{-n}$ gives $v(\pi^{-n}) u(\pi^{-n}) = 1$, forcing $v(\pi^{-n}) \neq 0$. Thus $d_n := v_L(v(\pi^{-n})) \in \mathbb{Z}_{\ge 0}$ is a well-defined non-negative integer for every $n \ge 0$. Suppose for contradiction that $q_{\mathrm{rec}}$ is visited only finitely often, so there exists $N_0 \ge 0$ with $s_{q_{\mathrm{rec}}}(\pi^{-n}) = 0$ for all $n \ge N_0$. Evaluating (III) at $z = \pi^{-(n+1)}$ for $n \ge N_0$ yields $\pi v(\pi^{-(n+1)}) = v(\pi^{-n})$, so $1 + d_{n+1} = d_n$, i.e., $d_{n+1} = d_n - 1$ for all $n \ge N_0$. Then $d_{N_0 + d_{N_0} + 1} = -1 < 0$, contradicting $d_n \ge 0$. Hence the run visits $q_{\mathrm{rec}}$ infinitely often, so $M \in \mathrm{REC}_{2\mathrm{CM}}$.

- **Completeness ($\Leftarrow$):** Suppose $M$ has an infinite run $(q^{(n)}, c_1^{(n)}, c_2^{(n)})_{n \ge 0}$ from $(q_0, 0, 0)$ visiting $q_{\mathrm{rec}}$ infinitely often. For every $n \ge 0$, the waiting time to the next visit,
  $$d_n := \min\{k \ge 0 : q^{(n + k)} = q_{\mathrm{rec}}\} \in \mathbb{Z}_{\ge 0},$$
  is finite, and satisfies $d_{n+1} = d_n - 1$ whenever $q^{(n)} \neq q_{\mathrm{rec}}$. Set $v_n := \pi^{d_n} \in \mathcal{O}_L \setminus \{0\}$ and $u_n := \pi^{-d_n} \in L^\times$ for all $n \ge 0$. By **unconditional interpolation** (Lemma 1.1(3)), both $(v_n)_{n \ge 0}$ and $(u_n)_{n \ge 0}$ (regardless of how fast $d_n$ grows!) interpolate to entire functions $v, u \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, as do the run sequences $s_q, a_j, z_j, w_j$. Since $v(\pi^{-n}) \in \mathcal{O}_L$, Lemma 3.1(2) yields $y, q_y \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ solving (I). Since $v(\pi^{-n}) u(\pi^{-n}) - 1 = 0$ for all $n \ge 0$ and $(1 - s_{q_{\mathrm{rec}}}(\pi^{-n}))(\pi v(\pi^{-(n+1)}) - v(\pi^{-n})) = 0$ for all $n \ge 0$, Lemma 1.1(2) supplies $q_u, h_{\mathrm{clk}} \in \mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ solving (II)–(III), together with all remaining divisibility quotients.

(2) It remains to verify $\Sigma^1_1$-membership when $L$ is a non-Archimedean local field.
- If $\operatorname{char}(L) = 0$, $L$ is a finite extension of $\mathbb{Q}_p$ of degree $d$; by Krasner's lemma, $L \cong K \otimes_{\mathbb{Q}} \mathbb{Q}_p$ for a number field $K$, so $\mathcal{O}_L$ is a free $\mathbb{Z}_p$-module of rank $d$ with an integral multiplication table. Every element $a \in L$ is coded by a pair $(s, \beta) \in \mathbb{Z} \times \{0, \dots, p-1\}^{d \times \mathbb{N}}$ representing $p^s \tilde{a}$ ($\tilde{a} \in \mathcal{O}_L$), and field addition, multiplication, and multiplication by the fixed uniformizer $\pi \in \mathcal{O}_L$ are computable on codes.
- If $\operatorname{char}(L) = p > 0$, $L \cong \mathbb{F}_q((t))$ with $\pi = t$; every element $a \in L$ is coded by $(s, \beta) \in \mathbb{Z} \times \mathbb{F}_q^{\mathbb{N}}$ representing $t^s \sum_{j \ge 0} \beta_j t^j$, and field operations are computable on codes.

In both cases, the predicate $v_L(a) \ge B$ ($B \in \mathbb{Z}$) is $\Pi^0_1$ in the code of $a$. A tuple $(f_1, \dots, f_m) \in L[[z]]^m$ with $f_r(z) = \sum_{n=0}^\infty a_{r, n} z^n$ is coded by a single real $\alpha \in \mathbb{N}^{\mathbb{N}}$ listing the codes of all $a_{r, n}$. Then:
- **Entireness** of each $f_r$ is equivalent to
  $$\forall M \in \mathbb{N}\; \forall K \in \mathbb{N}\; \exists N_0 \in \mathbb{N}\; \forall n \ge N_0,\quad v_L(a_{r, n}) - M n \ge K,$$
  which is arithmetical ($\Pi^0_3$) in $\alpha$.
- **Satisfaction of a finite $q$-difference system** $\Sigma = \{P_i(\pi, z, \bar{f}, \tau_\pi(\bar{f}), \dots, \tau_\pi^r(\bar{f})) = 0 : 1 \le i \le s\}$ is equivalent to the vanishing of every Taylor coefficient $C_{i, N}(\alpha) \in L$ of $P_i(\dots)$:
  $$\forall i \in \{1, \dots, s\}\; \forall N \in \mathbb{N}\; \forall B \in \mathbb{N},\quad v_L(C_{i, N}(\alpha)) \ge B.$$
  Because each $C_{i, N}(\alpha)$ is a computable polynomial in $\pi$ and $\{a_{r, n} : 1 \le r \le m,\; 0 \le n \le N\}$, this condition is $\Pi^0_1$ in $(\Sigma, \alpha)$.

Hence $\Sigma \in \mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z) \iff \exists \alpha \in \mathbb{N}^{\mathbb{N}}\, [\mathrm{Entire}(\alpha) \wedge \mathrm{Solves}(\Sigma, \alpha)]$ has an arithmetical matrix, placing $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ in $\Sigma^1_1$. Combining with (1) gives exact $\Sigma^1_1$-completeness. $\blacksquare$

#### Corollary 3.3 (Exact $\Sigma^1_1$-Completeness of Differential–$q$-Difference Equations over Local Fields) `[PROVED-MOD-CITED]`
For every non-Archimedean local field $L$ (finite extension of $\mathbb{Q}_p$ or $\mathbb{F}_q((t))$) with uniformizer $\pi$, the combined differential–$q$-difference solvability problem $\mathrm{H10}^{\mathrm{diff}, \tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$ is **exact $\Sigma^1_1$-complete**.

**Proof.**
$\Sigma^1_1$-hardness is immediate from Theorem 3.2(1) (forgetting $\frac{d}{dz}$). Since $\frac{d}{dz}(\sum_{n \ge 0} a_n z^n) = \sum_{n \ge 0} (n+1) a_{n+1} z^n$ is computable on Taylor coefficient codes in both characteristic $0$ and characteristic $p > 0$, the exact same $\Sigma^1_1$ upper bound as in Theorem 3.2(2) applies. $\blacksquare$

---

## 4. The Sharp $\Pi^0_1$ vs. $\Sigma^1_1$ Dichotomy over Algebraically Closed Fields and Domain Sharpness

Over an algebraically closed complete non-Archimedean field such as $\mathbb{C}_p = \widehat{\overline{\mathbb{Q}_p}}$ or $\widehat{\overline{\mathbb{F}_q((t))}}$, Lemma 3.1 fails because $\mathcal{O}_L$ is not existentially definable in $L$. We prove that this is not an artifact of the proof: on the entire class of **$E_\pi$-modular** $q$-difference systems (which encompasses both Theorem 2.1 and Theorem 3.2), solvability over algebraically closed complete non-Archimedean fields collapses sharply to **exact $\Pi^0_1$-completeness**.

Call a finite first-order $q$-difference system $\Sigma$ over $\mathbb{Z}[\pi, z]$ **$E_\pi$-modular** if its unknowns partition into $(E, \widetilde{E})$, primary functions $\bar{f} = (f_1, \dots, f_m)$, and fresh auxiliary quotients $(t_i, r_j, h_k)$, with equations consisting of:
- $E = (1 - z) \tau_\pi(E)$ and $E - 1 = z \widetilde{E}$;
- initial conditions $P_i(\pi, \bar{f}) = (z - 1) t_i$;
- pointwise conditions $Q_j(\pi, \bar{f}) = E \cdot r_j$;
- shift-transition conditions $R_k(\pi, \bar{f}, \tau_\pi(\bar{f})) = \tau_\pi(E) \cdot h_k$.

Denote the corresponding decision problem by $\mathrm{H10}^{\tau_\pi, E_\pi\text{-mod}}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$.

#### Theorem 4.1 (Sharp $\Pi^0_1$-Completeness of $E_\pi$-Modular Systems over Algebraically Closed Complete Non-Archimedean Fields) `[PROVED-MOD-CITED]`
Let $(L, |\cdot|)$ be **any** algebraically closed complete non-Archimedean valued field with $\pi \in \mathfrak{m}_L \setminus \{0\}$ such that either $\pi$ is algebraic over the prime subfield $F_0 \subset L$ with computable minimal polynomial (e.g., $\pi = p$ in $\mathbb{C}_p$) or $\pi$ is transcendental over $F_0$ (e.g., $\pi = t$ in $\widehat{\overline{\mathbb{F}_q((t))}}$). Then
$$\mathrm{H10}^{\tau_\pi, E_\pi\text{-mod}}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z)$$
is **exact $\Pi^0_1$-complete**.

**Proof.**
**Lower bound ($\Pi^0_1$-hardness):** Every system $\Sigma_M$ constructed in Theorem 2.1 is $E_\pi$-modular.

**Upper bound ($\Pi^0_1$-membership):** Let $\Sigma$ be an $E_\pi$-modular system. By Lemma 1.1(1)–(3), $\Sigma$ is solvable in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ **if and only if** there exists an infinite sequence $(\bar{a}_n)_{n \ge 0} \in (L^m)^{\mathbb{N}}$ satisfying
$$\forall i,\; P_i(\pi, \bar{a}_0) = 0; \qquad \forall n \ge 0\; \forall j,\; Q_j(\pi, \bar{a}_n) = 0; \qquad \forall n \ge 0\; \forall k,\; R_k(\pi, \bar{a}_{n+1}, \bar{a}_n) = 0.$$
For each $N \in \mathbb{Z}_{\ge 0}$, let $\Phi_N(\pi)$ be the existential first-order sentence asserting the existence of a finite prefix $(\bar{a}_0, \dots, \bar{a}_N) \in (L^m)^{N+1}$ satisfying the initial conditions, $Q_j(\pi, \bar{a}_n) = 0$ ($0 \le n \le N$), and $R_k(\pi, \bar{a}_{n+1}, \bar{a}_n) = 0$ ($0 \le n < N$).

We claim that $\Sigma$ is solvable in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ **if and only if** $(L, \pi) \models \Phi_N(\pi)$ for every $N \ge 0$.
- ($\Rightarrow$) Immediate by truncating an infinite solution $(\bar{a}_n)_{n \ge 0}$ to $(\bar{a}_0, \dots, \bar{a}_N)$.
- ($\Leftarrow$) Suppose $(L, \pi) \models \Phi_N(\pi)$ for all $N \ge 0$. Let $F_1 := F_0(\pi) \subset L$, and consider the first-order theory $T$ in the language $\{+, -, \cdot, 0, 1, c_\pi\} \cup \{c_{n, r} : n \ge 0,\; 1 \le r \le m\}$ consisting of $\mathrm{ACF}_{\operatorname{char}(L)}$, the quantifier-free diagram of $F_1$ (interpreting $c_\pi$ as $\pi$), and all equations $P_i(c_\pi, \bar{c}_0) = 0$, $Q_j(c_\pi, \bar{c}_n) = 0$, $R_k(c_\pi, \bar{c}_{n+1}, \bar{c}_n) = 0$ ($n \ge 0$). Every finite subset of $T$ is satisfied in $L$ via a witness to $\Phi_N(\pi)$ for sufficiently large $N$. By the Compactness Theorem and the downward Löwenheim–Skolem Theorem, $T$ has a **countable** model $K \models \mathrm{ACF}_{\operatorname{char}(L)}$ containing an isomorphic copy of $F_1$ and a sequence $(\bar{c}_n)_{n \ge 0} \in (K^m)^{\mathbb{N}}$ solving the full infinite system.

  On the other hand, because $(L, |\cdot|)$ is complete and $0 < |\pi| < 1$, the map $\{0, 1\}^{\mathbb{N}} \to L$, $(\epsilon_k) \mapsto \sum_{k=0}^\infty \epsilon_k \pi^k$, is injective (if $\epsilon, \epsilon'$ first differ at $k_0$, their images differ by norm $|\pi|^{k_0} > 0$). Thus $|L| \ge 2^{\aleph_0}$. Since $F_1$ is countable, $\operatorname{tr.deg}_{F_1}(L) = |L| \ge 2^{\aleph_0} > \aleph_0 \ge \operatorname{tr.deg}_{F_1}(K)$. Mapping a transcendence basis of $K/F_1$ injectively into a transcendence basis of $L/F_1$ extends (as $L$ is algebraically closed) to an $F_1$-embedding $\iota \colon K \hookrightarrow L$. Then $(\iota(\bar{c}_n))_{n \ge 0} \in (L^m)^{\mathbb{N}}$ solves the infinite system in $L^{\mathbb{N}}$, so $\Sigma$ is solvable in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$.

Finally, by Tarski's computable quantifier elimination for $\mathrm{ACF}_{\operatorname{char}(L)}$, $\Phi_N(Y)$ is effectively equivalent to a quantifier-free formula $\psi_N(Y)$ over $F_0$; testing whether $\psi_N(\pi)$ holds in $F_1$ is computable (using either the minimal polynomial of $\pi$ or the transcendence of $\pi$ over $F_0$). Hence $\Sigma \in \mathrm{H10}^{\tau_\pi, E_\pi\text{-mod}}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L); \pi, z) \iff \forall N \ge 0,\; (L, \pi) \models \Phi_N(\pi)$ is $\Pi^0_1$. $\blacksquare$

#### Proposition 4.2 (Analytic Domain Sharpness of the Multiplicative $q$-Shift Engine) `[PROVED]`
Let $(L, |\cdot|)$ be a complete non-Archimedean valued field and $\pi \in \mathfrak{m}_L \setminus \{0\}$.
1. **(Closed unit disc $L\langle z \rangle$):** In the Tate algebra $L\langle z \rangle$, the $q$-Pochhammer function factors as $E_\pi(z) = (1 - z) U(z)$ with $U(z) = \prod_{k \ge 1} (1 - \pi^k z) \in L\langle z \rangle^\times$; hence $(E_\pi) = (1 - z)$ in $L\langle z \rangle$, and $E_\pi$-divisibility enforces only evaluation at $z = 1$.
2. **(Open unit disc $\mathcal{O}(\mathbb{D}^\circ_L)$):** In $\mathcal{O}(\mathbb{D}^\circ_L) := \{\sum_{n \ge 0} a_n z^n \in L[[z]] : \forall r \in (0, 1),\; |a_n| r^n \to 0\}$, every function vanishing on $\{\pi^n : n \ge 1\}$ vanishes identically; hence no nonzero analytic function on $\mathbb{D}^\circ_L$ cuts out the forward orbit $\{\pi^n : n \ge 1\}$.

**Proof.**
(1) In $L\langle z \rangle$, $\|U - 1\|_1 \le \sup_{k \ge 1} |\pi|^k = |\pi| < 1$, so $U^{-1} = \sum_{j=0}^\infty (1 - U)^j \in L\langle z \rangle$.
(2) If $f(z) = \sum_{n=m}^\infty a_n z^n \in \mathcal{O}(\mathbb{D}^\circ_L)$ with $a_m \neq 0$, then $g(z) := \sum_{k=0}^\infty a_{m+k} z^k \in \mathcal{O}(\mathbb{D}^\circ_L)$ is continuous at $0$ with $g(0) = a_m \neq 0$, so $g(\pi^n) \to a_m \neq 0$ and $f(\pi^n) = \pi^{mn} g(\pi^n) \neq 0$ for all sufficiently large $n$. $\blacksquare$

---

## 5. Archimedean Counterparts: Real Entire Functions $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ and $\mathcal{O}(\mathbb{C})$

The identical $q$-shift engine transfers verbatim to the Archimedean setting with $q = \frac{1}{2}$, $\tau_{1/2}(f)(z) := f(z/2)$, and coefficients strictly in **$\mathbb{Z}[z]$**. Let $\mathcal{O}(\mathbb{C})$ be the ring of complex entire functions and $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) := \{f \in \mathcal{O}(\mathbb{C}) : f(\mathbb{R}) \subseteq \mathbb{R}\}$ the subring of real entire functions (entire power series with real coefficients).

#### Theorem 5.1 (Exact $\Sigma^1_1$-Completeness in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ and $\Pi^0_1$-Completeness of $E_{1/2}$-Modular Systems in $\mathcal{O}(\mathbb{C})$) `[PROVED-MOD-CITED]`
Equip $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ and $\mathcal{O}(\mathbb{C})$ with the multiplicative $q$-shift $\tau_{1/2}(f)(z) = f(z/2)$ and coefficients in $\mathbb{Z}[z]$ (no derivative $\frac{d}{dz}$, no additive shift).
1. **($\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ — Exact $\Sigma^1_1$-completeness):** The pure first-order $q$-difference solvability problem $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}_{\mathbb{R}}(\mathbb{C}); z)$ is **exact $\Sigma^1_1$-complete**.
2. **($\mathcal{O}(\mathbb{C})$ — $\Pi^0_1$-hardness and $E_{1/2}$-modular $\Pi^0_1$-completeness):** The problem $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}(\mathbb{C}); z)$ is **$\Pi^0_1$-hard**, and its restriction $\mathrm{H10}^{\tau_{1/2}, E_{1/2}\text{-mod}}(\mathcal{O}(\mathbb{C}); z)$ to $E_{1/2}$-modular systems is **exact $\Pi^0_1$-complete**.

**Proof.**
First, $E_{1/2}(z) := \prod_{k=0}^\infty (1 - 2^{-k} z) \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$ is the unique solution in $\mathcal{O}(\mathbb{C})$ of $E = (1 - z) \tau_{1/2}(E)$ and $E - 1 = z \widetilde{E}$, with simple zeros precisely at $\{2^n : n \ge 0\}$. An entire function $g \in \mathcal{O}(\mathbb{C})$ (resp. $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$) vanishes on $\{2^n : n \ge 0\}$ iff $g / E_{1/2} \in \mathcal{O}(\mathbb{C})$ (resp. $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, since $E_{1/2}(0) = 1$ implies $g / E_{1/2} \in \mathbb{R}[[z]]$). For any sequence $(w_n)_{n \ge 0} \in \mathbb{C}^{\mathbb{N}}$ (resp. $\mathbb{R}^{\mathbb{N}}$), the Lagrange functions $\phi_n(z) := \frac{E_{1/2}(z)/(1 - 2^{-n} z)}{\prod_{j \neq n}(1 - 2^{n - j})} \in \mathcal{O}_{\mathbb{R}}(\mathbb{C})$ satisfy $\phi_n(2^m) = \delta_{n, m}$; choosing $M_0 := 0$ and $M_n \in \mathbb{Z}_{\ge 0}$ ($n \ge 1$) with $|w_n| \cdot \sup_{|z| \le 2^{n-1}} |\phi_n(z)| \cdot 2^{-M_n} \le 2^{-n}$ yields an entire function $w(z) := \sum_{n=0}^\infty w_n \phi_n(z) (2^{-n} z)^{M_n}$ in $\mathcal{O}(\mathbb{C})$ (resp. $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$) satisfying $w(2^m) = w_m$ for all $m \ge 0$.

(1) Encode a nondeterministic $2$-counter machine $M$ as in Theorem 3.2, replacing $\pi$ by $\frac{1}{2}$ and clearing the denominator $2$ (so increment is $2 a_j - \tau_{1/2}(a_j) \equiv 0$, decrement is $a_j - 2 \tau_{1/2}(a_j) \equiv 0$, and the countdown clock is $(1 - \tau_{1/2}(s_{q_{\mathrm{rec}}}))(v - 2 \tau_{1/2}(v)) \equiv 0 \pmod{\tau_{1/2}(E)}$), and replacing the Hensel integrality equation (I) by the **real unit-interval equation**
$$y^2 + v^2 - 1 = E \cdot q_y, \qquad v \cdot u - 1 = E \cdot q_u.$$
At every $z = 2^n$, these force $0 < |v(2^n)| \le 1$; if $q_{\mathrm{rec}}$ is never visited after step $N_0$, then $|v(2^{N_0 + k})| = 2^k |v(2^{N_0})| \to \infty$, a contradiction. Conversely, for any recurring run with waiting times $d_n \in \mathbb{Z}_{\ge 0}$, setting $v_n := 2^{-d_n} \in (0, 1]$, $y_n := \sqrt{1 - 4^{-d_n}} \in [0, 1]$, and $u_n := 2^{d_n} \in \mathbb{R}$ interpolates into $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$. Thus $\mathrm{H10}^{\tau_{1/2}}(\mathcal{O}_{\mathbb{R}}(\mathbb{C}); z)$ is $\Sigma^1_1$-hard. Coding a tuple of real entire functions by fast Cauchy sequences of rationals for all Taylor coefficients $(a_{r, n})_{n \ge 0}$ puts entireness ($\forall M \in \mathbb{N}\; \exists N_0\; \forall n \ge N_0,\; |a_{r, n}| M^n \le 1$) and Taylor-coefficient vanishing in the arithmetical hierarchy, giving $\Sigma^1_1$-membership.

(2) Encoding deterministic $2$-counter machines as in Theorem 2.1 (with $2 a_j - \tau_{1/2}(a_j)$ and $a_j - 2 \tau_{1/2}(a_j)$) proves $\Pi^0_1$-hardness; the exact Compactness + Löwenheim–Skolem + Tarski $\mathrm{ACF}_0$ argument of Theorem 4.1 proves $\Pi^0_1$-completeness of $\mathrm{H10}^{\tau_{1/2}, E_{1/2}\text{-mod}}(\mathcal{O}(\mathbb{C}); z)$. $\blacksquare$

---

## 6. Summary Landscape and Open Frontier

| Entire Function Ring with $\tau_\pi$ ($0 < |\pi| < 1$) | $\operatorname{char}$ | $E_\pi$-Modular $\mathrm{H10}^{\tau_\pi}$ | Full $\mathrm{H10}^{\tau_\pi}$ (No $\frac{d}{dz}$) | Full $\mathrm{H10}^{\mathrm{diff}, \tau_\pi}$ |
|---|---|---|---|---|
| Local field $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$, $[L : \mathbb{Q}_p] < \infty$ | $0$ | **$\Sigma^1_1$-complete** (Thm 3.2) | **$\Sigma^1_1$-complete** (Thm 3.2) | **$\Sigma^1_1$-complete** (Cor 3.3) |
| Local field $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{F}_q((t))})$ ($\pi = t$) | $p > 0$ | **$\Sigma^1_1$-complete** (Thm 3.2) | **$\Sigma^1_1$-complete** (Thm 3.2) | **$\Sigma^1_1$-complete** (Cor 3.3) |
| Any complete DVF $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_L)$ (e.g. $K((t))$) | $0$ or $p > 0$ | **$\Sigma^1_1$-hard** (Thm 3.2) | **$\Sigma^1_1$-hard** (Thm 3.2) | **$\Sigma^1_1$-hard** (Cor 3.3) |
| Real entire $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$ ($\pi = \frac{1}{2}$, coeff. in $\mathbb{Z}[z]$) | $0$ | **$\Sigma^1_1$-complete** (Thm 5.1) | **$\Sigma^1_1$-complete** (Thm 5.1) | **$\Sigma^1_1$-complete** (Thm 5.1) |
| Alg. closed $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p})$ ($\pi = p$), $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\widehat{\overline{\mathbb{F}_q((t))}}})$ ($\pi = t$) | $0$ or $p > 0$ | **$\Pi^0_1$-complete** (Thm 4.1) | **$\Pi^0_1$-hard** (Thm 2.1) | **$\Pi^0_1$-hard** (Thm 2.1) |
| Complex entire $\mathcal{O}(\mathbb{C})$ ($\pi = \frac{1}{2}$, coeff. in $\mathbb{Z}[z]$) | $0$ | **$\Pi^0_1$-complete** (Thm 5.1) | **$\Pi^0_1$-hard** (Thm 5.1) | **$\Pi^0_1$-hard** (Thm 5.1) |

> **Open Problem 6.1 (Exact Complexity of Full Non-Modular $\mathrm{H10}^{\tau_\pi}$ over $\mathbb{C}_p$ and $\mathbb{C}$)** `[OPEN]`
> By Theorems 4.1 and 5.1(2), no $E_\pi$-modular system can exceed $\Pi^0_1$ over $\mathbb{C}_p$, $\widehat{\overline{\mathbb{F}_q((t))}}$, or $\mathbb{C}$. Can **non-modular** global $q$-difference equations in $\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p})$ (or $\mathcal{O}(\mathbb{C})$) enforce boundedness on $\{\pi^{-n}\}$—or is full $\mathrm{H10}^{\tau_\pi}(\mathcal{O}(\mathbb{A}^{1,\mathrm{an}}_{\mathbb{C}_p}); p, z)$ strictly below $\Sigma^1_1$ (even $\Pi^0_1$-complete)?

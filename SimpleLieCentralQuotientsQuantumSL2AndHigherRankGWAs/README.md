# Central Quotients of Simple Lie Algebras, Quantum $\mathfrak{sl}_2$, Higher-Rank Generalized Weyl Algebras, and the Real/$p$-Adic Middle Regime

This document establishes four major advances in the equational decidability and undecidability theory of noncommutative algebras in characteristic $0$:

1. **Universal Binomial-Degree Rigidity Lemma (Theorem 1.1):** A 10-line, dimension-independent mechanism forcing $c \in \mathbb{Z}_{\ge 0}$ (and $u = E^c$) from the constant-free system $[H, E] = E \neq 0$, $(c + 1)\tilde c = 1$, $[E, u] = [E, v] = 0$, $[H, u] = c u$, $u - 1 = (E - 1) v$ inside **any** filtered $K$-algebra ($\operatorname{char} K = 0$) whose associated graded is a domain with $\mathcal{F}_0 = K$—regardless of Gelfand–Kirillov dimension.
2. **Exact $\chi = \chi_0$ vs. $\chi \neq \chi_0$ Phase Transition for Central Quotients $U_\chi(\mathfrak{s})$ of ALL Simple and Semisimple Lie Algebras (Theorems 2.1, 2.2):** For every finite-dimensional complex simple Lie algebra $\mathfrak{s}$ (types $A_\ell, B_\ell, C_\ell, D_\ell, E_6, E_7, E_8, F_4, G_2$) and every central character $\chi \colon Z(U(\mathfrak{s})) \to \mathbb{C}$:
   - At the trivial character $\chi = \chi_0$: constant-free $\mathrm{Eq}(U_{\chi_0}(\mathfrak{s}))$ is **decidable**.
   - At **every** $\chi \neq \chi_0$ (algebraic or transcendental, even uncomputable transcendental!): constant-free $\mathrm{Eq}(U_\chi(\mathfrak{s}))$ is **$\Sigma^0_1$-complete**, via a single $\chi$-independent computable reduction using the Chevalley–Serre relations of $\mathfrak{s}$ and Casimir ideal generation $\sum_{k=1}^\ell C_k(\mathbf{H}, \mathbf{E}, \mathbf{F}) W_k = 1$.
   - The same sharp dichotomy holds for every finite-dimensional complex semisimple Lie algebra $\mathfrak{g} = \mathfrak{s}_1 \oplus \dots \oplus \mathfrak{s}_r$, while with-constants $\mathrm{Eq}(U_\chi(\mathfrak{s}); h_1, e_1)$ is $\Sigma^0_1$-complete for **every** $\chi$ (including $\chi_0$).
3. **Quantum Group $U_q(\mathfrak{sl}_2)$, Central Quotients $U_{q,\lambda}(\mathfrak{sl}_2)$, and Quantized Coordinate Ring $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ (Theorems 3.2, 3.3):**
   - For $U_{q,\lambda}(\mathfrak{sl}_2) = U_q(\mathfrak{sl}_2)/(\Omega_q - \lambda)$ over any characteristic-$0$ field $K$ and **any** $q \in K^\times \setminus \{\pm 1\}$ (**both** roots of unity and non-roots of unity!):
     - At the two augmented values $\lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$ (collapsing to $\lambda = 0$ when $q = \pm i$): constant-free $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$).
     - At **every** other $\lambda \in K$: constant-free $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2))$ is **$\Sigma^0_1$-hard** via a single $(q, \lambda)$-independent Laurent-unit reduction (and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for every such $(q, \lambda)$, even uncomputable transcendental!).
     - With the single constant $k$: $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2); k)$ is **$\Sigma^0_1$-complete** over $\mathbb{C}$ for **every** $q \in \mathbb{C}^\times \setminus \{\pm 1\}$ and **every** $\lambda \in \mathbb{C}$.
   - For $U_q(\mathfrak{sl}_2)$ ($q \neq \pm 1$) and $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ (all $q \in \mathbb{C}^\times$, including $q = 1$ and roots of unity): constant-free $\mathrm{Eq}$ is **decidable** (via the counit), whereas with-constants $\mathrm{Eq}$ is **$\Sigma^0_1$-complete**.
4. **Higher-Rank Generalized Weyl Algebras and Complete Resolution of the Real/$p$-Adic Middle Regime (Theorems 4.1, 4.2):**
   - Complete constant-free dichotomy for all tensor-product higher-rank GWAs $B(\mathbf{a}) = B(a_1) \otimes_{\mathbb{C}} \dots \otimes_{\mathbb{C}} B(a_n)$ (including all Weyl algebras $A_n(K)$).
   - **Resolution of the non-algebraically closed middle regime:** For $a(h) = (h^2 + 1)((h - 1)^2 + 1) \in \mathbb{R}[h]$, $B(a)$ admits a surjection $B(a) \twoheadrightarrow \mathbb{C}$ but does **not** retract onto $\mathbb{C}$ (as $\mathbb{C} \not\hookrightarrow B(a)$ since $B(a)^\times = \mathbb{R}^\times$). Using the single $a$-independent equation $X F E + Y E F = Z^2 + 1$ over $\mathbb{R}$ (and Hensel's Lemma + Krasner's Lemma over $\mathbb{Q}_p$), we prove that **constant-free $\mathrm{Eq}(B(a))$ is $\Sigma^0_1$-hard throughout the entire middle regime**, yielding a **100% exhaustive Augmentation Dichotomy** for $B(a)$ over all four classical decidable characteristic-$0$ fields $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$ (and over every number field $K$).

Status tags denote:
- **`[PROVED]`**: proved completely and self-containedly herein;
- **`[PROVED-MOD-CITED]`**: proved completely herein modulo explicitly named published theorems (Matiyasevich's / DPRM theorem, Denef 1978, Kostant 1963, Serre's presentation theorem, Krasner's Lemma, and quantifier elimination for $\mathrm{ACF}_0, \mathrm{RCF}, \mathbb{Q}_p$);
- **`[OPEN]`**: open problem.

---

### Notation and Decision Problems

For an associative unital ring $A$ and a finite tuple of constants $\mathbf{g} = (g_1, \dots, g_r) \in A^r$:
- $\mathrm{Eq}(A; \mathbf{g})$ is the decision problem: given a finite system of noncommutative polynomial equations $P_1(\mathbf{g}, \mathbf{u}) = \dots = P_m(\mathbf{g}, \mathbf{u}) = 0$ with coefficients in $\mathbb{Z}$, decide whether there exists $\mathbf{u} \in A^s$ solving all equations in $A$.
- **Constant-free** $\mathrm{Eq}(A)$ is the case $r = 0$ (coefficients in $\mathbb{Z}$ only).
- For a commutative ring $R$, $\mathrm{H10}(R) := \mathrm{Eq}(R)$ and $\mathrm{H10}(R; \mathbf{g}) := \mathrm{Eq}(R; \mathbf{g})$.
- For $a, b \in A$, $[a, b] := ab - ba$ and $C_A(S) := \{a \in A : [a, s] = 0 \text{ for all } s \in S\}$.

---

## 1. The Universal Binomial-Degree Rigidity Lemma

Previous constant-free $\Sigma^0_1$-hardness proofs in degree-$1$ Generalized Weyl Algebras relied on quadratic growth ($\operatorname{GKdim} \le 2$) to force $c$ and $u$ to be algebraic over $K(E)$ and then used a pole-order argument on $K(t)$. That method breaks down in GK-dimension $\ge 3$ (such as $A_n(K)$ for $n \ge 2$ or $U_\chi(\mathfrak{s})$ for $\operatorname{rank}(\mathfrak{s}) \ge 2$). The following 10-line lemma completely eliminates any GK-dimension bound.

**Theorem 1.1 (Universal Binomial-Degree Rigidity Lemma) `[PROVED]`.**
*Let $K$ be any field of characteristic $0$, and let $B$ be a $K$-algebra equipped with an exhaustive ascending $\mathbb{Z}_{\ge 0}$-filtration $K = \mathcal{F}_0 \subseteq \mathcal{F}_1 \subseteq \mathcal{F}_2 \subseteq \dots$ ($\mathcal{F}_i \mathcal{F}_j \subseteq \mathcal{F}_{i+j}$, $\bigcup_{m \ge 0} \mathcal{F}_m = B$) such that the associated graded algebra $\operatorname{gr}(B) := \bigoplus_{m \ge 0} \mathcal{F}_m / \mathcal{F}_{m-1}$ is an integral domain. Define $\deg(x) := \min\{m \ge 0 : x \in \mathcal{F}_m\}$ for $x \in B \setminus \{0\}$ (and $\deg(0) := -\infty$). Then:*
1. *$B$ is a domain, $\deg(xy) = \deg(x) + \deg(y)$ for all $x, y \in B \setminus \{0\}$, $\deg(x) = 0 \iff x \in K^\times$, and $B^\times = K^\times$.*
2. *Suppose $H, E, c, \tilde c, u, v \in B$ satisfy*
   $$[H, E] = E \neq 0, \qquad (c + 1)\tilde c = 1, \qquad [E, u] = [E, v] = 0, \qquad [H, u] = c u, \qquad u - 1 = (E - 1) v. \tag{1.1}$$
   *Then $c \in \mathbb{Z}_{\ge 0}$ and $u = E^c$ (in particular, $c \le \deg(u)/\deg(E)$).*
3. *Conversely, for any $H, E \in B$ with $[H, E] = E$ and any $m \in \mathbb{Z}_{\ge 0}$, the assignment $c = m$, $\tilde c = (m + 1)^{-1} \in K^\times$, $u = E^m$, $v = \sum_{r=0}^{m-1} E^r$ satisfies (1.1).*

*Proof.*
(1) Since $\operatorname{gr}(B)$ is a domain, the leading symbols of nonzero $x, y \in B$ have nonzero product, giving $xy \neq 0$ and $\deg(xy) = \deg(x) + \deg(y)$. If $x \in B^\times$, then $0 = \deg(1) = \deg(x) + \deg(x^{-1})$ forces $\deg(x) = 0$, so $x \in \mathcal{F}_0 \setminus \{0\} = K^\times$.

(2) From $(c + 1)\tilde c = 1$, we have $c + 1 \in B^\times = K^\times$, so $c \in K \subseteq Z(B)$. Since $[H, E] = E \neq 0$, we have $E \notin K$, whence $\delta := \deg(E) \ge 1$ and $\deg(E - 1) = \delta \ge 1$.

Let $R := C_B(E)$ and $D := \mathrm{ad}(H) \colon B \to B$. For any $r \in R$, the Jacobi identity gives $[E, D(r)] = [[E, H], r] + [H, [E, r]] = [-E, r] + 0 = 0$, so $D$ restricts to a $K$-derivation $D \colon R \to R$ satisfying $D(E - 1) = E = 1 + (E - 1)$. Moreover, $E - 1 \in Z(R)$, so $D((E - 1)^k) = k(E - 1)^{k-1} + k(E - 1)^k$ for every $k \ge 1$.

For each $k \ge 0$, write $\binom{c}{k} := \frac{c(c-1)\cdots(c-k+1)}{k!} \in K$ (well-defined since $\operatorname{char} K = 0$). We claim by induction on $n \ge 1$ that there exists $w_n \in R$ such that
$$u = \sum_{k=0}^{n-1} \binom{c}{k} (E - 1)^k + (E - 1)^n w_n. \tag{1.2}$$
For $n = 1$, (1.2) is $u = 1 + (E - 1)v$ with $w_1 := v \in R$. Assuming (1.2) for $n \ge 1$, apply $D$ to both sides (using $D(u) = c u$ and $c \in K$):
$$c u = \sum_{k=1}^{n-1} k\binom{c}{k}(E - 1)^{k-1} + \sum_{k=1}^{n-1} k\binom{c}{k}(E - 1)^k + n(E - 1)^{n-1}\bigl(1 + (E - 1)\bigr) w_n + (E - 1)^n D(w_n).$$
For $0 \le j \le n - 2$, $(j + 1)\binom{c}{j + 1} + j\binom{c}{j} = c\binom{c}{j}$. Subtracting $c u = \sum_{j=0}^{n-1} c\binom{c}{j}(E - 1)^j + c(E - 1)^n w_n$ cancels all terms $(E - 1)^j$ with $0 \le j \le n - 2$ and leaves
$$\left(n w_n - (c - n + 1)\binom{c}{n - 1}\right)(E - 1)^{n-1} = (E - 1)^n\bigl((c - n) w_n - D(w_n)\bigr).$$
Cancelling the nonzero factor $(E - 1)^{n-1}$ in the domain $B$ and dividing by $n \in K^\times$ gives
$$w_n = \binom{c}{n} + (E - 1) w_{n+1}, \qquad w_{n+1} := \frac{1}{n}\bigl((c - n) w_n - D(w_n)\bigr) \in R,$$
establishing (1.2) for $n + 1$.

Now suppose for contradiction that $c \notin \mathbb{Z}_{\ge 0}$. Then $\binom{c}{k} \neq 0$ for all $k \ge 0$. Choose $n \in \mathbb{Z}_{\ge 1}$ with $(n - 1)\delta > \deg(u)$. Then $\sum_{k=0}^{n-1} \binom{c}{k}(E - 1)^k$ has degree $(n - 1)\delta > \deg(u)$, so
$$\deg\left(u - \sum_{k=0}^{n-1} \binom{c}{k}(E - 1)^k\right) = (n - 1)\delta.$$
By (1.2), the expression inside $\deg(\cdot)$ equals $(E - 1)^n w_n$, whose degree is either $-\infty$ (if $w_n = 0$) or $n\delta + \deg(w_n) \ge n\delta > (n - 1)\delta$ (if $w_n \neq 0$), a contradiction.

Therefore $c = m \in \mathbb{Z}_{\ge 0}$. Then $\binom{m}{k} = 0$ for all $k > m$ and $\sum_{k=0}^m \binom{m}{k}(E - 1)^k = E^m$, so (1.2) gives $u - E^m = (E - 1)^n w_n$ for all $n > m$. Taking $n > \max(m, \deg(u - E^m)/\delta)$ forces $w_n = 0$, hence $u = E^m$.

(3) Immediate by direct substitution since $[H, E^m] = m E^m$ and $(E - 1)\sum_{r=0}^{m-1} E^r = E^m - 1$. $\blacksquare$

**Remark 1.2 (Scalar-Rescaled Form).** *Over any field $K$ of characteristic $0$, replacing $[H, E] = E$ and $[H, u] = c u$ in (1.1) by $[H, E] = 2 E$ and $[H, u] = 2 c u$ is equivalent (via $\tilde H := \frac{1}{2} H \in B$) and keeps all coefficients in $\mathbb{Z}$.*

---

## 2. Central Quotients $U_\chi(\mathfrak{s})$ for ALL Simple and Semisimple Lie Algebras

Let $\mathfrak{s}$ be a finite-dimensional split simple Lie algebra of rank $\ell \ge 1$ over a field $K$ of characteristic $0$ (types $A_\ell, B_\ell, C_\ell, D_\ell, E_6, E_7, E_8, F_4, G_2$), with Cartan matrix $(a_{ij})_{1 \le i, j \le \ell} \in M_\ell(\mathbb{Z})$ and Chevalley generators $h_1, \dots, h_\ell, e_1, \dots, e_\ell, f_1, \dots, f_\ell$. By Serre's theorem, $\mathfrak{s}$ is presented as a Lie algebra over $K$ by the Chevalley–Serre relations:
$$\begin{aligned}
&[h_i, h_j] = 0, \qquad [h_i, e_j] = a_{ij} e_j, \qquad [h_i, f_j] = -a_{ij} f_j, \qquad [e_i, f_j] = \delta_{ij} h_i, \\
&(\mathrm{ad}\, e_i)^{1 - a_{ij}}(e_j) = 0, \qquad (\mathrm{ad}\, f_i)^{1 - a_{ij}}(f_j) = 0 \qquad (1 \le i \neq j \le \ell).
\end{aligned} \tag{2.1}$$

By the Harish-Chandra isomorphism (defined over $\mathbb{Q}$ for the split $\mathbb{Q}$-form $\mathfrak{s}_{\mathbb{Q}}$), the center $Z(U(\mathfrak{s}_{\mathbb{Q}}))$ is a polynomial ring $\mathbb{Q}[C_1, \dots, C_\ell]$ in $\ell$ algebraically independent generators, normalized so that the counit (trivial representation) $\varepsilon \colon U(\mathfrak{s}) \to K$ satisfies $\varepsilon(C_k) = 0$ for all $1 \le k \le \ell$. Clearing rational denominators, we fix once and for all noncommutative polynomials $C_1, \dots, C_\ell \in \mathbb{Z}\langle h_i, e_i, f_i \rangle$ (with zero constant term) such that $Z(U(\mathfrak{s})) = K[C_1, \dots, C_\ell]$.

For any central character $\chi \in \operatorname{Hom}_{K\text{-alg}}(Z(U(\mathfrak{s})), K)$, let
$$U_\chi(\mathfrak{s}) := U(\mathfrak{s}) / (\ker \chi) U(\mathfrak{s}) = U(\mathfrak{s}) / \bigl(C_1 - \chi(C_1), \dots, C_\ell - \chi(C_\ell)\bigr),$$
and denote by $\chi_0 := \varepsilon|_{Z(U(\mathfrak{s}))}$ the trivial central character ($\chi_0(C_k) = 0$ for all $k$).

By Kostant (1963, *Lie group representations on polynomial rings*, Amer. J. Math. 85, Theorem 0.13), the induced PBW filtration on $U_\chi(\mathfrak{s}_{\overline{K}})$ has associated graded
$$\operatorname{gr}(U_\chi(\mathfrak{s}_{\overline{K}})) \cong \overline{K}[\mathcal{N}],$$
the coordinate ring of the nilpotent cone $\mathcal{N} \subseteq \mathfrak{s}_{\overline{K}}^*$, which is an irreducible normal variety of dimension $d := \dim \mathfrak{s} - \ell \ge 2$. Since $\operatorname{gr}(U_\chi(\mathfrak{s})) \hookrightarrow \operatorname{gr}(U_\chi(\mathfrak{s}_{\overline{K}})) \cong \overline{K}[\mathcal{N}]$ with $\mathcal{F}_0 = K$, $U_\chi(\mathfrak{s})$ satisfies the hypotheses of Theorem 1.1 for **every** $\chi$.

**Theorem 2.1 (Exact $\chi = \chi_0$ vs. $\chi \neq \chi_0$ Phase Transition for All Simple Lie Algebras) `[PROVED-MOD-CITED]`.**
*Let $\mathfrak{s}$ be any finite-dimensional split simple Lie algebra of rank $\ell \ge 1$ over a field $K$ of characteristic $0$, and let $\chi \colon Z(U(\mathfrak{s})) \to K$ be a central character.*
1. *(With constants)* *For **every** $\chi$ (including $\chi = \chi_0$), $\mathrm{Eq}(U_\chi(\mathfrak{s}); h_1, e_1)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for every $\chi$, and over $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$ for computable $\chi$).*
2. *(Constant-free at $\chi = \chi_0$)* *Constant-free $\mathrm{Eq}(U_{\chi_0}(\mathfrak{s})) \equiv_{\mathrm m} \mathrm{H10}(K)$; in particular, constant-free $\mathrm{Eq}(U_{\chi_0}(\mathfrak{s}))$ is **decidable** for $K \in \{\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p\}$.*
3. *(Constant-free at every $\chi \neq \chi_0$)* *There is a **single $\chi$-independent computable map** $G \mapsto \mathcal{S}_{\mathfrak{s}, G}$ from finite Diophantine systems over $\mathbb{Z}$ to finite constant-free systems over $\mathbb{Z}$ (zero constants beyond $\mathbb{Z}$, not even naming $\chi$) such that, for every characteristic-$0$ field $K$ and **every** $\chi \neq \chi_0$, $\mathcal{S}_{\mathfrak{s}, G}$ is solvable in $U_\chi(\mathfrak{s})$ if and only if $G$ has an integer solution. Consequently, constant-free $\mathrm{Eq}(U_\chi(\mathfrak{s}))$ is **$\Sigma^0_1$-hard** for every $\chi \neq \chi_0$.*
4. *(Unconditional $\Sigma^0_1$-completeness over $\mathbb{C}$)* *For **every** $\chi \in \operatorname{Hom}_{\mathbb{C}\text{-alg}}(Z(U(\mathfrak{s}_{\mathbb{C}})), \mathbb{C}) \setminus \{\chi_0\}$—algebraic or transcendental, even uncomputable transcendental—constant-free $\mathrm{Eq}(U_\chi(\mathfrak{s}_{\mathbb{C}}))$ is **$\Sigma^0_1$-complete**.*

*Proof.*
(1) Let $\pi_\chi \colon \mathfrak{s} \to U_\chi(\mathfrak{s})$ be the canonical Lie algebra homomorphism. Its kernel is a Lie ideal of the simple Lie algebra $\mathfrak{s}$; if $\ker(\pi_\chi) = \mathfrak{s}$, then $U_\chi(\mathfrak{s}) = K$, contradicting $\operatorname{GKdim}(U_\chi(\mathfrak{s})) = \dim \mathfrak{s} - \ell \ge 2$. Hence $\pi_\chi$ is injective, so $e_1 \neq 0$ in $U_\chi(\mathfrak{s})$ and $[h_1, e_1] = 2 e_1$. Given $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, impose for each $1 \le j \le s$ and $\sigma \in \{+, -\}$:
$$(c_j^\sigma + 1)\tilde c_j^\sigma = 1, \quad [e_1, u_j^\sigma] = [e_1, v_j^\sigma] = 0, \quad [h_1, u_j^\sigma] = 2 c_j^\sigma u_j^\sigma, \quad u_j^\sigma - 1 = (e_1 - 1) v_j^\sigma, \quad G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0.$$
By Theorem 1.1 and Remark 1.2, this system is solvable in $U_\chi(\mathfrak{s})$ if and only if $G$ has an integer solution. Matiyasevich's theorem gives $\Sigma^0_1$-hardness; the $\Sigma^0_1$ upper bound follows as in (4) below.

(2) At $\chi = \chi_0$, the counit $\varepsilon \colon U(\mathfrak{s}) \to K$ vanishes on $\ker \chi_0 = (C_1, \dots, C_\ell)$ and descends to a split $K$-algebra surjection $\bar\varepsilon \colon U_{\chi_0}(\mathfrak{s}) \twoheadrightarrow K$ with $\bar\varepsilon \circ \iota = \mathrm{id}_K$. Thus $\iota$ and $\bar\varepsilon$ transport solutions of any constant-free system between $K$ and $U_{\chi_0}(\mathfrak{s})$.

(3) Given a finite Diophantine system $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, let $\mathcal{S}_{\mathfrak{s}, G}$ be the constant-free system over $\mathbb{Z}$ in unknowns $\mathbf{H} = (H_1, \dots, H_\ell)$, $\mathbf{E} = (E_1, \dots, E_\ell)$, $\mathbf{F} = (F_1, \dots, F_\ell)$, $\mathbf{W} = (W_1, \dots, W_\ell)$, and $(c_j^\sigma, \tilde c_j^\sigma, u_j^\sigma, v_j^\sigma)$ ($1 \le j \le s$, $\sigma \in \{+, -\}$) consisting of:
- the Chevalley–Serre relations (2.1) for $(\mathbf{H}, \mathbf{E}, \mathbf{F})$;
- the $\chi$-independent Casimir ideal-generation equation
  $$\sum_{k=1}^\ell C_k(\mathbf{H}, \mathbf{E}, \mathbf{F}) W_k = 1; \tag{2.2}$$
- for each $1 \le j \le s$ and $\sigma \in \{+, -\}$:
  $$(c_j^\sigma + 1)\tilde c_j^\sigma = 1, \quad [E_1, u_j^\sigma] = [E_1, v_j^\sigma] = 0, \quad [H_1, u_j^\sigma] = 2 c_j^\sigma u_j^\sigma, \quad u_j^\sigma - 1 = (E_1 - 1) v_j^\sigma,$$
  together with $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$.

*Completeness:* Since $\chi \neq \chi_0$, there exists $k_0 \in \{1, \dots, \ell\}$ with $\chi(C_{k_0}) \neq 0$. Given an integer solution $m_j = a_j - b_j$ ($a_j, b_j \in \mathbb{Z}_{\ge 0}$) of $G$, set $(\mathbf{H}, \mathbf{E}, \mathbf{F}) = (\mathbf{h}, \mathbf{e}, \mathbf{f})$, $W_{k_0} = \chi(C_{k_0})^{-1} \in K^\times$, $W_k = 0$ ($k \neq k_0$), $c_j^+ = a_j$, $\tilde c_j^+ = (a_j + 1)^{-1}$, $u_j^+ = e_1^{a_j}$, $v_j^+ = \sum_{r=0}^{a_j - 1} e_1^r$ (and similarly for $b_j$). All equations of $\mathcal{S}_{\mathfrak{s}, G}$ hold in $U_\chi(\mathfrak{s})$.

*Soundness:* Suppose $\mathcal{S}_{\mathfrak{s}, G}$ has a solution in $U_\chi(\mathfrak{s})$. By Serre's presentation theorem, $(\mathbf{H}, \mathbf{E}, \mathbf{F})$ defines a Lie algebra homomorphism $\phi \colon \mathfrak{s} \to U_\chi(\mathfrak{s})^-$ extending uniquely to a $K$-algebra homomorphism $\tilde\phi \colon U(\mathfrak{s}) \to U_\chi(\mathfrak{s})$. Since $\mathfrak{s}$ is **simple**, $\ker(\phi) \trianglelefteq \mathfrak{s}$ is either $\{0\}$ or $\mathfrak{s}$. If $\ker(\phi) = \mathfrak{s}$, then $\mathbf{H} = \mathbf{E} = \mathbf{F} = \mathbf{0}$, so $\tilde\phi = \varepsilon$ and $C_k(\mathbf{H}, \mathbf{E}, \mathbf{F}) = \varepsilon(C_k) = 0$ for all $1 \le k \le \ell$, contradicting (2.2). Therefore $\ker(\phi) = \{0\}$; in particular, $E_1 = \phi(e_1) \neq 0$ and $[H_1, E_1] = 2 E_1$. By Theorem 1.1 and Remark 1.2 applied to $U_\chi(\mathfrak{s})$, every $c_j^\sigma \in \mathbb{Z}_{\ge 0}$, so $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$. Matiyasevich's theorem yields $\Sigma^0_1$-hardness.

(4) Let $\lambda_k := \chi(C_k) \in \mathbb{C}$ ($1 \le k \le \ell$), $\boldsymbol{\lambda} := (\lambda_1, \dots, \lambda_\ell) \in \mathbb{C}^\ell$, and let $\mathfrak{p} := \{f \in \mathbb{Q}[T_1, \dots, T_\ell] : f(\boldsymbol{\lambda}) = 0\}$. By Hilbert's Basis Theorem, $\mathfrak{p} = (f_1, \dots, f_r)$ is finitely generated; fix these generators (depending only on $\chi$). Then $F := \operatorname{Frac}(\mathbb{Q}[\mathbf{T}]/\mathfrak{p}) \cong \mathbb{Q}(\lambda_1, \dots, \lambda_\ell)$ is a computable field (equality in $\mathbb{Q}[\mathbf{T}]/\mathfrak{p}$ is decidable by Gröbner bases).

Given any finite system $P_1(\mathbf{u}) = \dots = P_m(\mathbf{u}) = 0$ over $\mathbb{Z}$, because $C_k - \lambda_k$ are central in $U(\mathfrak{s}_{\mathbb{C}})$, we have $(\ker \chi) U(\mathfrak{s}_{\mathbb{C}}) = \sum_{k=1}^\ell (C_k - \lambda_k) U(\mathfrak{s}_{\mathbb{C}})$. Hence the system is solvable in $U_\chi(\mathfrak{s}_{\mathbb{C}})$ if and only if there exist $\mathbf{u}$ and $Q_{i,k}$ ($1 \le i \le m$, $1 \le k \le \ell$) in $U(\mathfrak{s}_{\mathbb{C}})$ such that
$$P_i(\mathbf{u}) = \sum_{k=1}^\ell (C_k - \lambda_k) Q_{i,k} \qquad (1 \le i \le m) \quad \text{in } U(\mathfrak{s}_{\mathbb{C}}).$$
For each PBW degree bound $D \ge 0$, expanding all unknowns $\mathbf{u}, Q_{i,k}$ in the $\mathbb{Q}$-structure-constant PBW basis of $U(\mathfrak{s})$ of degree $\le D$ with coefficient indeterminates $\mathbf{y} = (y_1, \dots, y_N)$ yields a finite polynomial system $R_1(\boldsymbol{\lambda}, \mathbf{y}) = \dots = R_M(\boldsymbol{\lambda}, \mathbf{y}) = 0$ with $R_j \in \mathbb{Q}[\mathbf{T}, \mathbf{y}]$. By Hilbert's Nullstellensatz over $F \cong \mathbb{Q}(\boldsymbol{\lambda}) \subseteq \mathbb{C}$ (since $\mathbb{C}$ is algebraically closed, $F \hookrightarrow \mathbb{C}$ extends to $\overline{F} \hookrightarrow \mathbb{C}$), this system has a solution in $\mathbb{C}^N$ if and only if $1 \notin (R_1, \dots, R_M)$ in $F[\mathbf{y}]$, which is decidable by Gröbner bases over $F$. Dovetailing over $D = 0, 1, 2, \dots$ gives a $\Sigma^0_1$ semi-decision procedure. $\blacksquare$

**Theorem 2.2 (Extension to All Semisimple Lie Algebras) `[PROVED-MOD-CITED]`.**
*Let $\mathfrak{g} = \mathfrak{s}_1 \oplus \dots \oplus \mathfrak{s}_r$ be any finite-dimensional split semisimple Lie algebra over a field $K$ of characteristic $0$, and let $\chi = (\chi_1, \dots, \chi_r) \colon Z(U(\mathfrak{g})) \cong \bigotimes_{t=1}^r Z(U(\mathfrak{s}_t)) \to K$ be a central character. Then $U_\chi(\mathfrak{g}) \cong U_{\chi_1}(\mathfrak{s}_1) \otimes_K \dots \otimes_K U_{\chi_r}(\mathfrak{s}_r)$ satisfies:*
1. *If $\chi = \chi_0$ (i.e., $\chi_t = \chi_{0, t}$ for every $1 \le t \le r$): constant-free $\mathrm{Eq}(U_{\chi_0}(\mathfrak{g})) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$).*
2. *If $\chi \neq \chi_0$ (i.e., $\chi_{t_0} \neq \chi_{0, t_0}$ for at least one $t_0 \in \{1, \dots, r\}$): constant-free $\mathrm{Eq}(U_\chi(\mathfrak{g}))$ is **$\Sigma^0_1$-hard** over every characteristic-$0$ field $K$, and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for every $\chi \neq \chi_0$.*

*Proof.*
(1) The counit splits $U_{\chi_0}(\mathfrak{g}) \twoheadrightarrow K$.
(2) Under the PBW filtration on $U_\chi(\mathfrak{g}_{\overline{K}})$, $\operatorname{gr}(U_\chi(\mathfrak{g}_{\overline{K}})) \cong \overline{K}[\mathcal{N}_1 \times \dots \times \mathcal{N}_r]$, which is an integral domain with $\mathcal{F}_0 = \overline{K}$, so $U_\chi(\mathfrak{g})$ satisfies Theorem 1.1. Pick $t_0$ with $\chi_{t_0} \neq \chi_{0, t_0}$ and use the system $\mathcal{S}_{\mathfrak{s}_{t_0}, G}$ from Theorem 2.1(3): completeness uses the embedding $U_{\chi_{t_0}}(\mathfrak{s}_{t_0}) \hookrightarrow U_\chi(\mathfrak{g})$, soundness applies Theorem 1.1 to $U_\chi(\mathfrak{g})$, and the $\Sigma^0_1$ upper bound over $\mathbb{C}$ follows verbatim as in Theorem 2.1(4). $\blacksquare$

---

## 3. Quantum Group $U_q(\mathfrak{sl}_2)$, Central Quotients $U_{q,\lambda}(\mathfrak{sl}_2)$, and $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$

Let $K$ be a field of characteristic $0$ and $q \in K^\times$ with $q^2 \neq 1$. The quantum enveloping algebra $U_q(\mathfrak{sl}_2)$ over $K$ is generated by $k, k^{-1}, e, f$ subject to
$$k k^{-1} = k^{-1} k = 1, \qquad k e = q^2 e k, \qquad k f = q^{-2} f k, \qquad [e, f] = \frac{k - k^{-1}}{q - q^{-1}}.$$
The quantum Casimir element
$$\Omega_q := f e + \frac{q k + q^{-1} k^{-1}}{(q - q^{-1})^2} = e f + \frac{q^{-1} k + q k^{-1}}{(q - q^{-1})^2}$$
lies in $Z(U_q(\mathfrak{sl}_2))$. For any $\lambda \in K$, define the central quotient
$$U_{q,\lambda}(\mathfrak{sl}_2) := U_q(\mathfrak{sl}_2) / (\Omega_q - \lambda).$$
In $U_{q,\lambda}(\mathfrak{sl}_2)$, we have $f e = a_{q,\lambda}(k)$ and $e f = a_{q,\lambda}(q^{-2} k)$, where
$$a_{q,\lambda}(k) := \lambda - \frac{q k + q^{-1} k^{-1}}{(q - q^{-1})^2} \in K[k, k^{-1}].$$
Thus $U_{q,\lambda}(\mathfrak{sl}_2) \cong K[k, k^{-1}](\sigma_{q^2}, a_{q,\lambda})$ is a Laurent Generalized Weyl Algebra with $\sigma_{q^2}(k) = q^{-2} k$.

### 3.1 Structure, Units, and $1$-Dimensional Augmentations of $U_{q,\lambda}(\mathfrak{sl}_2)$

**Lemma 3.1 (Structure and Units of $U_{q,\lambda}(\mathfrak{sl}_2)$ for All $q^2 \neq 1$) `[PROVED]`.**
*Let $K$ be a field of characteristic $0$, $q \in K^\times$ with $q^2 \neq 1$ (root of unity or non-root of unity), and $\lambda \in K$.*
1. *$U_{q,\lambda}(\mathfrak{sl}_2) = \bigoplus_{n \in \mathbb{Z}} U_{q,\lambda, n}$ is $\mathbb{Z}$-graded with $U_{q,\lambda, n} = K[k, k^{-1}] e^n$ ($n \ge 0$) and $U_{q,\lambda, n} = K[k, k^{-1}] f^{-n}$ ($n < 0$). It embeds in the skew Laurent domain $K(k)[e^{\pm 1}; \sigma_{q^2}]$ via $f \mapsto a_{q,\lambda}(k) e^{-1}$; in particular, $U_{q,\lambda}(\mathfrak{sl}_2)$ is a domain.*
2. *The unit group is $U_{q,\lambda}(\mathfrak{sl}_2)^\times = \{\alpha k^r : \alpha \in K^\times, r \in \mathbb{Z}\}$.*
3. *$U_{q,\lambda}(\mathfrak{sl}_2)$ admits a $1$-dimensional $K$-algebra representation $U_{q,\lambda}(\mathfrak{sl}_2) \twoheadrightarrow K$ if and only if*
   $$\lambda \in \left\{\frac{q + q^{-1}}{(q - q^{-1})^2},\; -\frac{q + q^{-1}}{(q - q^{-1})^2}\right\}.$$
   *(These two augmented values are distinct unless $q = \pm i$, in which case they coincide at $\lambda = 0$.) Moreover, $\gcd\bigl(a_{q,\lambda}(k), a_{q,\lambda}(q^{-2} k)\bigr) = 1$ in $K[k, k^{-1}]$ if and only if $\lambda \neq \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$.*

*Proof.*
(1) The defining relations make $U_{q,\lambda}(\mathfrak{sl}_2)$ a $\mathbb{Z}$-graded Laurent GWA over $K[k, k^{-1}]$. The assignment $k \mapsto k$, $e \mapsto e$, $f \mapsto a_{q,\lambda}(k) e^{-1}$ preserves all relations and maps the $K$-basis $\{k^i e^n : i \in \mathbb{Z}, n \ge 0\} \cup \{k^i f^m : i \in \mathbb{Z}, m \ge 1\}$ to linearly independent elements of the domain $K(k)[e^{\pm 1}; \sigma_{q^2}]$.

(2) Every unit of $K(k)[e^{\pm 1}; \sigma_{q^2}]$ is homogeneous $r(k) e^n$ ($r(k) \in K(k)^\times, n \in \mathbb{Z}$), so any $u \in U_{q,\lambda}(\mathfrak{sl}_2)^\times$ is homogeneous. Since $a_{q,\lambda}(k) = \lambda - \frac{q k + q^{-1} k^{-1}}{(q - q^{-1})^2}$ has two distinct nonzero $k$-monomials ($k$ and $k^{-1}$), $a_{q,\lambda}(q^{-2j} k) \notin K[k, k^{-1}]^\times$ for all $j \in \mathbb{Z}$. If $u = p(k) e^n$ with $n > 0$, then $u^{-1} = s(k) f^n$ gives $1 = u u^{-1} = p(k) s(q^{-2n} k) \prod_{j=1}^n a_{q,\lambda}(q^{-2j} k)$ in $K[k, k^{-1}]$, impossible. Similarly $n < 0$ is impossible. Hence $u \in K[k, k^{-1}]^\times = \{\alpha k^r : \alpha \in K^\times, r \in \mathbb{Z}\}$.

(3) If $\varepsilon \colon U_{q,\lambda}(\mathfrak{sl}_2) \to K$ is a $K$-algebra homomorphism, then $\alpha := \varepsilon(k) \in K^\times$, and $k e = q^2 e k$, $k f = q^{-2} f k$ with $q^2 \neq 1$ force $\varepsilon(e) = \varepsilon(f) = 0$. Applying $\varepsilon$ to $f e = a_{q,\lambda}(k)$ and $e f = a_{q,\lambda}(q^{-2} k)$ gives $a_{q,\lambda}(\alpha) = a_{q,\lambda}(q^{-2} \alpha) = 0$. Subtracting yields
$$a_{q,\lambda}(\alpha) - a_{q,\lambda}(q^{-2} \alpha) = -\frac{\alpha - \alpha^{-1}}{q - q^{-1}} = 0 \iff \alpha = \pm 1,$$
and $a_{q,\lambda}(\pm 1) = 0 \iff \lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$. Conversely, for $\lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$, $k \mapsto \pm 1, e \mapsto 0, f \mapsto 0$ defines a split $K$-algebra surjection $U_{q,\lambda}(\mathfrak{sl}_2) \twoheadrightarrow K$. The same calculation over $\overline{K}$ shows that $a_{q,\lambda}(k)$ and $a_{q,\lambda}(q^{-2} k)$ share a root in $\overline{K}^\times$ iff $\lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$, so $\gcd(a_{q,\lambda}(k), a_{q,\lambda}(q^{-2} k)) = 1$ in $K[k, k^{-1}]$ iff $\lambda \neq \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$. $\blacksquare$

### 3.2 Exact Quantum Phase Transition for $U_{q,\lambda}(\mathfrak{sl}_2)$ (Roots of Unity and Non-Roots of Unity)

**Theorem 3.2 (Exact Phase Transition for $U_{q,\lambda}(\mathfrak{sl}_2)$) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$, $q \in K^\times$ with $q^2 \neq 1$ (root of unity or non-root of unity), and $\lambda \in K$.*
1. *(With the single constant $k$)* *For **every** $q \in K^\times \setminus \{\pm 1\}$ and **every** $\lambda \in K$, $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2); k)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for every $(q, \lambda)$).*
2. *(Constant-free at the two augmented values)* *If $\lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$, then constant-free $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$).*
3. *(Constant-free at every non-augmented $\lambda$)* *There is a **single $(q, \lambda)$-independent computable reduction** $G \mapsto \mathcal{Q}_G$ from finite Diophantine systems over $\mathbb{Z}$ to finite constant-free systems over $\mathbb{Z}$ such that, for every characteristic-$0$ field $K$, every $q \in K^\times \setminus \{\pm 1\}$, and **every** $\lambda \in K \setminus \left\{\pm \frac{q + q^{-1}}{(q - q^{-1})^2}\right\}$, $\mathcal{Q}_G$ is solvable in $U_{q,\lambda}(\mathfrak{sl}_2)$ if and only if $G$ has an integer solution. Consequently, constant-free $\mathrm{Eq}(U_{q,\lambda}(\mathfrak{sl}_2))$ is **$\Sigma^0_1$-hard** for every such $(q, \lambda)$, and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for **every** $q \in \mathbb{C}^\times \setminus \{\pm 1\}$ and $\lambda \in \mathbb{C} \setminus \left\{\pm \frac{q + q^{-1}}{(q - q^{-1})^2}\right\}$ (even uncomputable transcendental).*

*Proof.*
(2) Immediate from Lemma 3.1(3).

(3) Given a finite Diophantine system $G = \{P_1(\mathbf{m}) = \dots = P_m(\mathbf{m}) = 0\}$ over $\mathbb{Z}$, let $\mathcal{Q}_G$ be the constant-free system over $\mathbb{Z}$ in unknowns $K_1, K_1', Q_0, \tilde Q_0, Q_1, E_1, F_1, X, Y$, $(u_j, \tilde u_j, w_j)_{1 \le j \le s}$, and $(H_i)_{1 \le i \le m}$:
$$\begin{aligned}
&K_1 K_1' = 1, \qquad Q_0 \tilde Q_0 = 1, \qquad (Q_0 - 1) Q_1 = 1, \qquad K_1 E_1 = Q_0 E_1 K_1, \qquad X F_1 E_1 + Y E_1 F_1 = 1, \\
&u_j \tilde u_j = 1, \qquad u_j - 1 = (K_1 - 1) w_j \quad (1 \le j \le s), \qquad P_i(w_1, \dots, w_s) = (K_1 - 1) H_i \quad (1 \le i \le m).
\end{aligned} \tag{3.1}$$

*Completeness:* Since $\lambda \neq \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$, Lemma 3.1(3) gives $\gcd(a_{q,\lambda}(k), a_{q,\lambda}(q^{-2} k)) = 1$ in the PID $K[k, k^{-1}]$, so Bézout's identity yields $P(k), Q(k) \in K[k, k^{-1}]$ with $P(k) f e + Q(k) e f = 1$. Given an integer solution $\mathbf{n} = (n_1, \dots, n_s) \in \mathbb{Z}^s$ of $G$, set $K_1 = k$, $K_1' = k^{-1}$, $Q_0 = q^2$, $\tilde Q_0 = q^{-2}$, $Q_1 = (q^2 - 1)^{-1}$, $E_1 = e$, $F_1 = f$, $X = P(k)$, $Y = Q(k)$, $u_j = k^{n_j}$, $\tilde u_j = k^{-n_j}$, $w_j = \frac{k^{n_j} - 1}{k - 1} \in \mathbb{Z}[k, k^{-1}]$, and $H_i = \frac{P_i(w_1, \dots, w_s)}{k - 1} \in \mathbb{Z}[k, k^{-1}]$ (well-defined since evaluating $w_j$ at $k = 1$ gives $n_j$ and $P_i(\mathbf{n}) = 0$). All equations of (3.1) hold in $U_{q,\lambda}(\mathfrak{sl}_2)$.

*Soundness:* Suppose (3.1) has a solution in $U_{q,\lambda}(\mathfrak{sl}_2)$.
1. From $X F_1 E_1 + Y E_1 F_1 = 1$, $E_1 \neq 0$.
2. By Lemma 3.1(2), both $Q_0$ and $Q_0 - 1$ lie in $U_{q,\lambda}(\mathfrak{sl}_2)^\times = \{\alpha k^r : \alpha \in K^\times, r \in \mathbb{Z}\}$. If $Q_0 = \alpha k^r$ with $r \neq 0$, then $Q_0 - 1 = \alpha k^r - 1$ has two nonzero $k$-monomials and cannot lie in $K^\times k^{\mathbb{Z}}$. Thus $Q_0 \in K^\times \setminus \{1\}$.
3. From $K_1 K_1' = 1$, $K_1 = \alpha k^r$ ($\alpha \in K^\times, r \in \mathbb{Z}$). If $r = 0$, then $K_1 \in K^\times \subseteq Z(U_{q,\lambda}(\mathfrak{sl}_2))$, so $K_1 E_1 = Q_0 E_1 K_1$ gives $(1 - Q_0) K_1 E_1 = 0$, contradicting $Q_0 \neq 1$, $K_1 \neq 0$, $E_1 \neq 0$ in the domain $U_{q,\lambda}(\mathfrak{sl}_2)$. Hence $r \neq 0$.
4. Since $K_1 \in U_{q,\lambda, 0} = K[k, k^{-1}]$, left multiplication by $K_1 - 1$ preserves every $\mathbb{Z}$-graded component $U_{q,\lambda, n}$. For each $j$, $u_j \in U_{q,\lambda}^\times \subseteq K[k, k^{-1}]$ has degree $0$, so the degree-$n$ component ($n \neq 0$) of $u_j - 1 = (K_1 - 1) w_j$ gives $(K_1 - 1) w_{j, n} = 0 \implies w_{j, n} = 0$, whence $w_j \in K[k, k^{-1}]$.
5. Decompose $K[k, k^{-1}] = \bigoplus_{\mathcal{C} \in \mathbb{Z}/r\mathbb{Z}} V_{\mathcal{C}}$ where $V_{\mathcal{C}} = \bigoplus_{t \in \mathcal{C}} K k^t$ and $V_{\mathcal{C}_0} = K[K_1, K_1^{-1}]$. Left multiplication by $K_1 - 1$ preserves every $V_{\mathcal{C}}$. Writing $u_j = \beta_j k^{t_j}$, if $t_j \notin r\mathbb{Z}$ then the $\mathcal{C}_0$-component of $u_j - 1 = (K_1 - 1) w_j$ reads $-1 = (K_1 - 1) w_j^{(\mathcal{C}_0)}$, impossible in $K[K_1, K_1^{-1}]$ (evaluate at $K_1 = 1$). Thus $t_j = r n_j$ ($n_j \in \mathbb{Z}$), so $u_j = \mu_j K_1^{n_j} \in V_{\mathcal{C}_0}$. Taking the $\mathcal{C}_0$-component of $u_j - 1 = (K_1 - 1) w_j$ and evaluating at $K_1 = 1$ forces $\mu_j = 1$, and for $\mathcal{C} \neq \mathcal{C}_0$ gives $w_j^{(\mathcal{C})} = 0$. Therefore $u_j = K_1^{n_j}$ and $w_j = \frac{K_1^{n_j} - 1}{K_1 - 1} \in \mathbb{Z}[K_1, K_1^{-1}]$.
6. Finally, taking the degree-$0$ component and then the $\mathcal{C}_0$-component of $P_i(w_1, \dots, w_s) = (K_1 - 1) H_i$ gives $P_i(w_1, \dots, w_s) = (K_1 - 1) H_{i, 0}^{(\mathcal{C}_0)}$ in $K[K_1, K_1^{-1}]$. Evaluating at $K_1 = 1$ yields $P_i(n_1, \dots, n_s) = 0$ in $K$ (hence in $\mathbb{Z}$, as $\operatorname{char} K = 0$).

Matiyasevich's theorem gives $\Sigma^0_1$-hardness. For the $\Sigma^0_1$ upper bound over $\mathbb{C}$ for arbitrary (even uncomputable transcendental) $(q, \lambda)$, let $\mathfrak{p} := \{f \in \mathbb{Q}[T_1, T_2] : f(q, \lambda) = 0\}$, which is finitely generated by Hilbert's Basis Theorem, and apply Hilbert's Nullstellensatz over the computable field $F := \operatorname{Frac}(\mathbb{Q}[T_1, T_2]/\mathfrak{p}) \cong \mathbb{Q}(q, \lambda)$ to the basis-support expansion of the equations, exactly as in Theorem 2.1(4).

(1) With the constant $k$ given, simply take $K_1 := k$ (so $r = 1 \neq 0$ automatically) and impose the second line of (3.1); steps 4–6 of the soundness proof apply verbatim for **every** $\lambda \in K$. $\blacksquare$

### 3.3 Augmentation Collapse vs. With-Constants Universality for $U_q(\mathfrak{sl}_2)$ and $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$

Recall that for any $q \in \mathbb{C}^\times$, the quantized coordinate ring $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ is generated by $a, b, c, d$ subject to
$$a b = q b a, \quad a c = q c a, \quad b d = q d b, \quad c d = q d c, \quad b c = c b, \quad a d - d a = (q - q^{-1}) b c, \quad a d - q b c = 1.$$

**Theorem 3.3 (Augmentation Collapse and With-Constants Universality for $U_q(\mathfrak{sl}_2)$ and $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$) `[PROVED-MOD-CITED]`.**
1. *For $U_q(\mathfrak{sl}_2)$ over any characteristic-$0$ field $K$ and any $q \in K^\times \setminus \{\pm 1\}$:*
   - *Constant-free $\mathrm{Eq}(U_q(\mathfrak{sl}_2)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$).*
   - *With the single constant $k$, $\mathrm{Eq}(U_q(\mathfrak{sl}_2); k)$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** over $\mathbb{C}$ for every $q \in \mathbb{C}^\times \setminus \{\pm 1\}$).*
2. *For $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ and **every** $q \in \mathbb{C}^\times$ (including $q = 1$, roots of unity, and non-roots of unity):*
   - *Constant-free $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))) \equiv_{\mathrm m} \mathrm{H10}(\mathbb{C})$ is **decidable**.*
   - *With constants, $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})); a, b, c, d)$ is **$\Sigma^0_1$-complete** (and $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})); b)$ is already $\Sigma^0_1$-complete whenever $q$ is not a root of unity).*

*Proof.*
(1) The counit $\varepsilon(k) = \varepsilon(k^{-1}) = 1$, $\varepsilon(e) = \varepsilon(f) = 0$ splits $U_q(\mathfrak{sl}_2) \twoheadrightarrow K$, giving constant-free $\mathrm{Eq}(U_q(\mathfrak{sl}_2)) \equiv_{\mathrm m} \mathrm{H10}(K)$. With constant $k$, consider the system $u_j \tilde u_j = 1$, $u_j - 1 = (k - 1) w_j$, $P_i(w_1, \dots, w_s) = (k - 1) H_i$. Any integer solution of $G$ lifts to $\mathbb{Z}[k, k^{-1}] \subseteq U_q(\mathfrak{sl}_2)$; conversely, any solution in $U_q(\mathfrak{sl}_2)$ maps under the canonical quotient $U_q(\mathfrak{sl}_2) \twoheadrightarrow U_{q, 0}(\mathfrak{sl}_2)$ (which fixes $k$) to a solution in $U_{q, 0}(\mathfrak{sl}_2)$, forcing $G$ to have an integer solution by Theorem 3.2(1).

(2) The counit $\varepsilon(a) = \varepsilon(d) = 1$, $\varepsilon(b) = \varepsilon(c) = 0$ splits $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})) \twoheadrightarrow \mathbb{C}$ for every $q \in \mathbb{C}^\times$, so constant-free $\mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})))$ is decidable. For with-constants $\Sigma^0_1$-hardness:
- *If $q$ is not a root of unity:* In the PBW basis $\{a^i b^j c^k : i, j, k \ge 0\} \cup \{d^l b^j c^k : l \ge 1, j, k \ge 0\}$, we have $a^i b^j c^k \cdot b = q^i b \cdot a^i b^j c^k$ and $d^l b^j c^k \cdot b = q^{-l} b \cdot d^l b^j c^k$. Since $q^n \neq 1$ for all $n \in \mathbb{Z} \setminus \{0\}$, we obtain $C_{\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))}(b) = \mathbb{C}[b, c] = (\mathbb{C}[c])[b]$. Restricting all unknowns of Denef's (1978) uniform system $\mathcal{D}_G(b)$ over $\mathbb{Z}[b]$ to $C_{\mathcal{O}_q}(b)$ via $[u_r, b] = 0$ gives $\mathrm{H10}(\mathbb{Z}) \le_{\mathrm m} \mathrm{Eq}(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})); b)$.
- *If $q$ is a primitive $m$-th root of unity ($m \ge 1$, including $q = 1$):* Define the $\mathbb{C}$-algebra homomorphism
  $$\pi_0 \colon \mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})) \longrightarrow \mathbb{C}[a^{\pm 1}][b; \sigma_q], \qquad \pi_0(a) = a,\; \pi_0(d) = a^{-1},\; \pi_0(b) = b,\; \pi_0(c) = 0,$$
  where $a b = q b a$ in the target skew polynomial ring; all seven defining relations of $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ are visibly preserved. The center of $\mathbb{C}[a^{\pm 1}][b; \sigma_q]$ is $\mathbb{C}[a^{\pm m}, b^m] = (\mathbb{C}[a^{\pm m}])[b^m]$, and $b^m \in Z(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})))$. Given $G$, restrict all unknowns of Denef's (1978) uniform system $\mathcal{D}_G(b^m)$ over $\mathbb{Z}[b^m]$ to $Z(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})))$ by imposing $[u_r, a] = [u_r, b] = [u_r, c] = [u_r, d] = 0$. Any integer solution of $G$ gives a solution in $\mathbb{Z}[b^m] \subseteq Z(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})))$; conversely, any solution in $Z(\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C})))$ maps under $\pi_0$ to a solution of $\mathcal{D}_G(b^m)$ in $(\mathbb{C}[a^{\pm m}])[b^m]$, which forces $G$ to have an integer solution by Denef (1978).

The $\Sigma^0_1$ upper bound over $\mathbb{C}$ for every $q \in \mathbb{C}^\times$ follows via Hilbert's Nullstellensatz over $\mathbb{Q}(q)$ as in Theorem 2.1(4). $\blacksquare$

---

## 4. Higher-Rank Generalized Weyl Algebras and Complete Resolution of the Real/$p$-Adic Middle Regime

### 4.1 Higher-Rank Tensor-Product Generalized Weyl Algebras

Let $K$ be a field of characteristic $0$, $n \ge 1$, and $\mathbf{a} = (a_1, \dots, a_n)$ with $a_i(h) \in K[h] \setminus \{0\}$ of degree $d_i := \deg(a_i) \ge 0$. Consider the rank-$n$ Generalized Weyl Algebra
$$B(\mathbf{a}) := K[h_1, \dots, h_n](\boldsymbol{\sigma}, \mathbf{a}) \cong B(a_1) \otimes_K B(a_2) \otimes_K \dots \otimes_K B(a_n),$$
where $\sigma_i(h_j) = h_j - \delta_{ij}$ and $B(a_i) = K[h_i](\sigma_i, a_i(h_i))$. This family includes all higher Weyl algebras $A_n(K) \cong B(h_1, \dots, h_n)$ and all tensor products $U_{\lambda_1}(\mathfrak{sl}_2) \otimes_K \dots \otimes_K U_{\lambda_n}(\mathfrak{sl}_2)$.

**Theorem 4.1 (Complete Constant-Free Dichotomy for Higher-Rank Tensor-Product GWAs) `[PROVED-MOD-CITED]`.**
*Let $K$ be a field of characteristic $0$ and $a_1, \dots, a_n \in K[h] \setminus \{0\}$.*
1. *(Augmentation collapse)* *$B(\mathbf{a})$ admits a $1$-dimensional $K$-algebra representation $B(\mathbf{a}) \twoheadrightarrow K$ if and only if for **every** $i \in \{1, \dots, n\}$ there exists $\alpha_i \in K$ with $a_i(\alpha_i) = a_i(\alpha_i - 1) = 0$. In that case, constant-free $\mathrm{Eq}(B(\mathbf{a})) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** over $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{Q}_p$).*
2. *(Constant-free $\Sigma^0_1$-hardness)* *If there exists at least one $i_0 \in \{1, \dots, n\}$ such that $\gcd(a_{i_0}(h), a_{i_0}(h - 1)) = 1$ in $K[h]$, then constant-free $\mathrm{Eq}(B(\mathbf{a}))$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for computable $\mathbf{a}$ over $\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p$). In particular, constant-free $\mathrm{Eq}(A_n(K))$ is **$\Sigma^0_1$-complete** for every $n \ge 1$ and $K \in \{\mathbb{Q}, \overline{\mathbb{Q}}, \mathbb{R}, \mathbb{C}, \mathbb{Q}_p\}$.*
3. *(Complete dichotomy over $\overline{K}$)* *When $K = \overline{K}$ (in particular $\mathbb{C}$ or $\overline{\mathbb{Q}}$), constant-free $\mathrm{Eq}(B(\mathbf{a}))$ is **decidable** if and only if $\operatorname{Res}_h(a_i(h), a_i(h - 1)) = 0$ for all $i$, and **$\Sigma^0_1$-complete** (for computable $\mathbf{a}$) otherwise.*

*Proof.*
(1) $\operatorname{Hom}_{K\text{-alg}}(B(\mathbf{a}), K) \cong \prod_{i=1}^n \operatorname{Hom}_{K\text{-alg}}(B(a_i), K)$, and $\operatorname{Hom}_{K\text{-alg}}(B(a_i), K) \neq \emptyset \iff \exists \alpha_i \in K: a_i(\alpha_i) = a_i(\alpha_i - 1) = 0$.

(2) We treat two exhaustive cases according to whether any $d_i = 0$.

*Case 1: $d_i = \deg(a_i) \ge 1$ for all $1 \le i \le n$.*
Each $B(a_i)$ carries its weighted $\mathbb{Z}_{\ge 0}$-filtration $\mathcal{F}^{(i)}_\bullet$ ($\deg h_i = 2$, $\deg e_i = \deg f_i = d_i$) with $\mathcal{F}^{(i)}_0 = K$ and geometrically integral associated graded $\operatorname{gr}(B(a_i)) \cong K[\bar h_i, \bar e_i, \bar f_i]/(\bar f_i \bar e_i - c_i \bar h_i^{d_i})$. The tensor-product filtration on $B(\mathbf{a})$ has $\mathcal{F}_0 = K$ and associated graded $\bigotimes_{i=1}^n \operatorname{gr}(B(a_i))$, which is an integral domain. Hence $B(\mathbf{a})$ satisfies Theorem 1.1. Given $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, impose
$$[H, E] = E, \qquad [H, F] = -F, \qquad X F E + Y E F = 1,$$
together with (1.1) for each $(c_j^\sigma, \tilde c_j^\sigma, u_j^\sigma, v_j^\sigma)$ and $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$. Completeness uses $B(a_{i_0}) \hookrightarrow B(\mathbf{a})$ and Bézout's identity $P(h_{i_0}) a_{i_0}(h_{i_0}) + Q(h_{i_0}) a_{i_0}(h_{i_0} - 1) = 1$; soundness follows because $X F E + Y E F = 1$ forces $E \neq 0$, and Theorem 1.1 forces $c_j^\sigma \in \mathbb{Z}_{\ge 0}$.

*Case 2: At least one $d_i = 0$.*
Reordering factors, suppose $d_1 = \dots = d_r = 0$ ($r \ge 1$) and $d_{r+1}, \dots, d_n \ge 1$. Then $B(\mathbf{a})$ is $\mathbb{Z}^n$-graded with $B(\mathbf{a}) = \bigoplus_{\mathbf{m} \in \mathbb{Z}^n} K[\mathbf{h}] v_{\mathbf{m}}$ and unit group $B(\mathbf{a})^\times = K^\times \cdot \langle e_1, \dots, e_r \rangle \cong K^\times \times \mathbb{Z}^r$. Given $G = \{P_1 = \dots = P_m = 0\}$ over $\mathbb{Z}$, impose the constant-free Laurent-unit system:
$$[H, E] = E, \quad E E' = 1, \quad u_j \tilde u_j = 1, \quad u_j - 1 = (E - 1) w_j, \quad [E, H_i] = 0, \quad P_i(w_1, \dots, w_s) = (E - 1) H_i.$$
*Completeness:* Set $H = h_1$, $E = e_1$, $E' = e_1^{-1}$, $u_j = e_1^{n_j}$, $\tilde u_j = e_1^{-n_j}$, $w_j = (e_1^{n_j} - 1)/(e_1 - 1)$, $H_i = P_i(\mathbf{w})/(e_1 - 1) \in \mathbb{Z}[e_1, e_1^{-1}]$.
*Soundness:* From $E E' = 1$ and $[H, E] = E \neq 0$, we have $E = \alpha e_1^{k_1} \cdots e_r^{k_r}$ with $\mathbf{k} := (k_1, \dots, k_r) \in \mathbb{Z}^r \setminus \{\mathbf{0}\}$, homogeneous of degree $\tilde{\mathbf{k}} := (k_1, \dots, k_r, 0, \dots, 0) \in \mathbb{Z}^n \setminus \{\mathbf{0}\}$. Let $\Gamma := \mathbb{Z}\tilde{\mathbf{k}} \subseteq \mathbb{Z}^n$ and decompose $B(\mathbf{a}) = \bigoplus_{\mathcal{C} \in \mathbb{Z}^n/\Gamma} V_{\mathcal{C}}$ where $V_{\mathcal{C}} = \bigoplus_{\mathbf{m} \in \mathcal{C}} K[\mathbf{h}] v_{\mathbf{m}}$ and $V_\Gamma = \bigoplus_{t \in \mathbb{Z}} K[\mathbf{h}] E^t$. Left multiplication by $E - 1$ preserves every $V_{\mathcal{C}}$. Since $u_j \in B(\mathbf{a})^\times$ is homogeneous, if $\deg(u_j) \notin \Gamma$ then the $\Gamma$-component of $u_j - 1 = (E - 1) w_j$ is $-1 = (E - 1) w_j^{(\Gamma)}$, impossible (any nonzero $g \in V_\Gamma$ makes $(E - 1) g$ have $E$-degree span $\ge 1$, whereas $-1$ has span $0$). Thus $u_j = \mu_j E^{n_j}$ ($n_j \in \mathbb{Z}$) and $w_j^{(\mathcal{C})} = 0$ for $\mathcal{C} \neq \Gamma$. Writing $w_j = \sum_t p_t(\mathbf{h}) E^t \in V_\Gamma$ and comparing $E^t$-coefficients in $\mu_j E^{n_j} - 1 = \sum_t (\sigma^{\mathbf{k}}(p_{t-1}) - p_t) E^t$ (where $\sigma^{\mathbf{k}}(h_l) = h_l - k_l$) inductively from the finite endpoints forces $\mu_j = 1$ and $w_j = \frac{E^{n_j} - 1}{E - 1} \in \mathbb{Z}[E, E^{-1}]$. Next, $[E, H_i] = 0$ applied to the $\Gamma$-component $H_i^{(\Gamma)} = \sum_t q_t(\mathbf{h}) E^t$ yields $\sigma^{\mathbf{k}}(q_t) = q_t$ for all $t$. Taking the $\Gamma$-component of $P_i(\mathbf{w}) = (E - 1) H_i$ and summing the coefficients of $E^t$ over all $t \in \mathbb{Z}$ gives
$$P_i(n_1, \dots, n_s) = \sum_{t \in \mathbb{Z}} \bigl(\sigma^{\mathbf{k}}(q_{t-1}) - q_t\bigr) = \sum_{t \in \mathbb{Z}} (q_{t-1} - q_t) = 0.$$
Thus $\mathbf{n} \in \mathbb{Z}^s$ solves $G$, giving $\Sigma^0_1$-hardness by Matiyasevich's theorem. (3) is immediate. $\blacksquare$

---

### 4.2 Complete Resolution of the Non-Algebraically Closed Middle Regime (Over $\mathbb{R}$, $\mathbb{Q}_p$, and Number Fields)

When $K$ is not algebraically closed (e.g., $K = \mathbb{R}$ or $\mathbb{Q}_p$), a polynomial $a(h) \in K[h] \setminus \{0\}$ can fall into the **arithmetic middle regime** where $g(h) := \gcd(a(h), a(h - 1)) \in K[h]$ has degree $\ge 2$ yet has **no root in $K$**—for example, $a(h) = (h^2 + 1)((h - 1)^2 + 1) \in \mathbb{R}[h]$ (where $g(h) = (h - 1)^2 + 1$).

**Crucial Structural Observation:** In this example over $\mathbb{R}$, $B(a)$ admits a surjection $\varepsilon \colon B(a) \twoheadrightarrow \mathbb{R}[h]/((h - 1)^2 + 1) \cong \mathbb{C}$ (sending $h \mapsto 1 + i$, $e, f \mapsto 0$), which obstructs Bézout's identity $X F E + Y E F = 1$. However, **$\varepsilon$ is NOT a retraction onto $\mathbb{C}$**: since $B(a)^\times = \mathbb{R}^\times$, the equation $Z^2 + 1 = 0$ has **no solution in $B(a)$**, so $\mathbb{C} \not\hookrightarrow B(a)$!

This exact obstruction to $\mathbb{C} \hookrightarrow B(a)$ turns out to be a **weapon**: replacing $X F E + Y E F = 1$ by $X F E + Y E F = Z^2 + 1$ completely breaks the middle regime over $\mathbb{R}$, and Hensel's Lemma + Krasner's Lemma break it over $\mathbb{Q}_p$ (and every number field)!

**Theorem 4.2 (Complete Augmentation Dichotomy for $B(a)$ over $\mathbb{R}$, $\mathbb{Q}_p$, and Number Fields) `[PROVED-MOD-CITED]`.**
*Let $K$ be $\mathbb{R}$, $\mathbb{Q}_p$, or a number field, and let $a(h) \in K[h] \setminus \{0\}$.*
1. *(Augmented regime)* *If there exists $\alpha \in K$ with $a(\alpha) = a(\alpha - 1) = 0$ (equivalently, $\operatorname{Hom}_{K\text{-alg}}(B(a), K) \neq \emptyset$), then constant-free $\mathrm{Eq}(B(a)) \equiv_{\mathrm m} \mathrm{H10}(K)$ (**decidable** for $K \in \{\mathbb{R}, \mathbb{Q}_p\}$).*
2. *(Non-augmented regime—including the entire middle regime!)* *If there is **no** $\alpha \in K$ with $a(\alpha) = a(\alpha - 1) = 0$ (equivalently, $\operatorname{Hom}_{K\text{-alg}}(B(a), K) = \emptyset$), then **constant-free $\mathrm{Eq}(B(a))$ is $\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** for every computable $a \in K[h]$ over $K \in \{\mathbb{R}, \mathbb{Q}_p\}$, and for every $a \in K[h]$ over every number field $K$). Moreover, over $K = \mathbb{R}$, a **single $a$-independent reduction** works simultaneously for all $a(h) \in \mathbb{R}[h]$ of degree $\ge 1$ with $\operatorname{Hom}_{\mathbb{R}\text{-alg}}(B(a), \mathbb{R}) = \emptyset$.*

*Proof.*
(1) Follows from the split surjection $B(a) \twoheadrightarrow K$ ($h \mapsto \alpha, e, f \mapsto 0$).

(2) If $\deg(a) = 0$, $a \in K^\times$ and Theorem 4.1(2) (Case 2, $n = 1$) already gives $\Sigma^0_1$-hardness. Assume now that $d := \deg(a) \ge 1$, so $B(a)$ satisfies Theorem 1.1 with $\mathcal{F}_0 = K$ and $B(a)^\times = K^\times$. Let $g(h) := \gcd(a(h), a(h - 1)) \in K[h]$ (monic); by hypothesis, $g(h)$ has no root in $K$.

**Claim:** *There exists a polynomial $F(Z) \in \mathbb{Z}[Z]$ with $\deg(F) \ge 2$ and **no root in $K$** (specifically, $F(Z) = Z^2 + 1$ when $K = \mathbb{R}$), together with $Z(h) \in K[h]$, such that $g(h) \mid F(Z(h))$ in $K[h]$.*

*Proof of Claim:* If $g(h) = 1$, take any $F(Z) \in \mathbb{Z}[Z]$ with no root in $K$ (e.g., $F(Z) = Z^2 + 1$ for $K = \mathbb{R}$; for $\mathbb{Q}_p$ or a number field $K$, any irreducible quadratic over $K$ with integer coefficients) and $Z(h) = 0$. Suppose now $\deg(g) \ge 1$, and write $g(h) = \prod_{j=1}^m p_j(h)^{e_j}$ with $p_1, \dots, p_m \in K[h]$ distinct monic irreducible polynomials, each of degree $d_j \ge 2$ (since $g$ has no root in $K$). Let $L_j := K[h]/(p_j(h))$, a finite extension of $K$ of degree $d_j \ge 2$.
- *If $K = \mathbb{R}$:* Every $L_j \cong \mathbb{C}$, so $F(Z) := Z^2 + 1 \in \mathbb{Z}[Z]$ has no root in $\mathbb{R}$ and has a simple root $i \in L_j$ for every $j$.
- *If $K = \mathbb{Q}_p$:* For each $j$, write $L_j = \mathbb{Q}_p(\alpha_j)$ with monic minimal polynomial $P_j \in \mathbb{Q}_p[Z]$ of degree $d_j \ge 2$. By density of $\mathbb{Q}$ in $\mathbb{Q}_p$ and Krasner's Lemma, choose a monic $Q_j \in \mathbb{Q}[Z]$ of degree $d_j$ sufficiently $p$-adically close to $P_j$ so that $Q_j$ is irreducible over $\mathbb{Q}_p$ (hence has no root in $\mathbb{Q}_p$) and has a root $\beta_j \in L_j$. Clearing denominators gives $f_j \in \mathbb{Z}[Z]$ irreducible over $\mathbb{Q}_p$ with $f_j(\beta_j) = 0$. Let $F(Z) \in \mathbb{Z}[Z]$ be the product of the distinct polynomials among $f_1, \dots, f_m$. Then $F$ is squarefree in $\mathbb{Q}[Z]$ (hence separable in characteristic $0$), has no root in $\mathbb{Q}_p$, and has a simple root $\beta_j \in L_j$ for every $j$.
- *If $K$ is a number field:* For each $j$, $L_j / \mathbb{Q}$ is a finite extension with $[L_j : \mathbb{Q}] = d_j [K : \mathbb{Q}] > [K : \mathbb{Q}]$ (as $d_j \ge 2$). By the Primitive Element Theorem, choose $\beta_j \in L_j$ with $\mathbb{Q}(\beta_j) = L_j$, and let $f_j \in \mathbb{Z}[Z]$ be a primitive $\mathbb{Z}$-multiple of the minimal polynomial of $\beta_j$ over $\mathbb{Q}$. Every root of $f_j$ in $\overline{\mathbb{Q}}$ has degree $[L_j : \mathbb{Q}] > [K : \mathbb{Q}]$ over $\mathbb{Q}$, so $f_j$ has **no root in $K$** and has $\beta_j$ as a simple root in $L_j$. Taking $F(Z) \in \mathbb{Z}[Z]$ to be the product of the distinct polynomials among $f_1, \dots, f_m$ gives a squarefree $F \in \mathbb{Z}[Z]$ with no root in $K$ and a simple root $\beta_j \in L_j$ for every $j$.

Now, in all three cases ($K = \mathbb{R}$, $\mathbb{Q}_p$, or any number field), for each $1 \le j \le m$, $F(Z)$ has a simple root $\beta_j$ in the residue field $L_j = K[h]/(p_j(h))$ of the Artinian local ring $R_j := K[h]/(p_j(h)^{e_j})$. By Hensel's Lemma (Newton iteration in the nilpotent maximal ideal $(p_j) R_j$, valid since $\operatorname{char} K = 0$), $\beta_j$ lifts to $z_j \in R_j$ with $F(z_j) = 0$ in $R_j$. By the Chinese Remainder Theorem, there exists $Z(h) \in K[h]$ with $Z(h) \equiv z_j \pmod{p_j(h)^{e_j}}$ for all $j$, whence $g(h) \mid F(Z(h))$ in $K[h]$. This proves the Claim.

By Bézout's identity in $K[h]$ ($P(h) a(h) + Q(h) a(h - 1) = g(h)$) multiplied by $F(Z(h))/g(h) \in K[h]$, there exist $X(h), Y(h), Z(h) \in K[h]$ such that
$$X(h) a(h) + Y(h) a(h - 1) = F(Z(h)).$$
Given any finite Diophantine system $G(m_1, \dots, m_s) = 0$ over $\mathbb{Z}$, form the constant-free system over $\mathbb{Z}$:
$$[H, E] = E, \qquad [H, F_0] = -F_0, \qquad X F_0 E + Y E F_0 = F(Z),$$
together with (1.1) for each $(c_j^\sigma, \tilde c_j^\sigma, u_j^\sigma, v_j^\sigma)$ and $G(c_1^+ - c_1^-, \dots, c_s^+ - c_s^-) = 0$.
- *Completeness:* Set $H = h$, $E = e$, $F_0 = f$, $X = X(h)$, $Y = Y(h)$, $Z = Z(h)$, and use Theorem 1.1(3).
- *Soundness:* If $E = 0$, then $F(Z) = X F_0 E + Y E F_0 = 0$ in $B(a)$. Since $\deg(F) \ge 2$ and $\deg(Z^k) = k\deg(Z)$ in $B(a)$, $\deg(Z) \ge 1$ would give $\deg(F(Z)) = (\deg F)\deg(Z) \ge 2$, contradiction. Hence $\deg(Z) \le 0$, i.e., $Z \in K$, contradicting that $F$ has no root in $K$. Therefore $E \neq 0$, and Theorem 1.1 forces $c_j^\sigma \in \mathbb{Z}_{\ge 0}$, so $m_j := c_j^+ - c_j^- \in \mathbb{Z}$ solves $G(\mathbf{m}) = 0$.

Matiyasevich's theorem gives $\Sigma^0_1$-hardness, and the $\Sigma^0_1$ upper bound for computable $a$ follows from quantifier elimination for $\mathrm{RCF}$ and $\mathbb{Q}_p$ (and direct enumeration over number fields). $\blacksquare$

---

## 5. Expanded Universal Quantization Phase-Transition Law and Open Frontiers

Synthesizing Theorems 2.1, 2.2, 3.2, 3.3, 4.1, and 4.2 with the previously classified families ($U(\mathfrak{h}_3)/(z-\lambda)$, $T_q(\mathbb{C})$, $A_1^q(\mathbb{C})$) yields a sweeping unification across **eight** canonical classes of noncommutative algebras:

| Algebra Family $A$ | Parameter Regime | $1$-dim Augmentation $A \twoheadrightarrow K$? | Constant-Free $\mathrm{Eq}(A)$ | With-Constants $\mathrm{Eq}(A; \mathbf{g})$ |
|---|---|---|---|---|
| **Heisenberg quotient** $U(\mathfrak{h}_3)/(z-\lambda)$ ($K = \mathbb{C}$) | $\lambda = 0$ / $\lambda \neq 0$ | Yes / No | Decidable / $\Sigma^0_1$-complete | $\Sigma^0_1$-complete |
| **Simple/semisimple central quotient** $U_\chi(\mathfrak{s})$ ($K = \mathbb{C}$, ALL types $A$–$G$) | $\chi = \chi_0$ / $\chi \neq \chi_0$ | Yes / No | **Decidable / $\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** |
| **Quantum torus** $T_q(\mathbb{C})$ | $q = 1$ / $q \neq 1$ | Yes / No | Decidable / $\Sigma^0_1$-complete | $\Sigma^0_1$-complete |
| **Quantum Weyl algebra** $A_1^q(\mathbb{C})$ | $q \neq 1$ / $q = 1$ | Yes / No | Decidable / $\Sigma^0_1$-complete | $\Sigma^0_1$-complete |
| **Quantum $\mathfrak{sl}_2$ central quotient** $U_{q,\lambda}(\mathfrak{sl}_2)$ ($K = \mathbb{C}$, ALL $q^2 \neq 1$) | $\lambda = \pm \frac{q + q^{-1}}{(q - q^{-1})^2}$ / all other $\lambda$ | Yes / No | **Decidable / $\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** |
| **Quantum group / coord. ring** $U_q(\mathfrak{sl}_2)$ ($q^2 \neq 1$), $\mathcal{O}_q(\mathrm{SL}_2(\mathbb{C}))$ (all $q \in \mathbb{C}^\times$) | All $q$ | Yes (counit) | **Decidable** | **$\Sigma^0_1$-complete** |
| **Higher-rank GWA** $B(a_1) \otimes \dots \otimes B(a_n)$ ($K = \mathbb{C}$, computable $\mathbf{a}$) | $\forall i, \operatorname{Res}(a_i, \sigma a_i) = 0$ / $\exists i, \neq 0$ | Yes / No | **Decidable / $\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** |
| **Real/$p$-adic GWA** $B(a)$ ($K \in \{\mathbb{R}, \mathbb{Q}_p\}$, computable $a$) | $\exists \alpha \in K: a(\alpha) = a(\alpha - 1) = 0$ / $\nexists \alpha$ | Yes / No | **Decidable / $\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** |

### Next-Frontier Open Problems

**Open Problem 5.1 (Higher-Rank Quantum Group Central Quotients $U_{q,\chi}(\mathfrak{s})$) `[OPEN]`.**
*Let $\mathfrak{s}$ be a complex simple Lie algebra of rank $\ell \ge 2$, $q \in \mathbb{C}^\times$ not a root of unity, and $U_{q,\chi}(\mathfrak{s}) := U_q(\mathfrak{s})/(\ker \chi) U_q(\mathfrak{s})$ the central quotient at a central character $\chi$ of the quantum Harish-Chandra center. There are $2^\ell$ augmented characters $\chi_\epsilon$ ($\epsilon \in \{\pm 1\}^\ell$, corresponding to $k_i \mapsto \epsilon_i, e_i, f_i \mapsto 0$) at which constant-free $\mathrm{Eq}(U_{q,\chi_\epsilon}(\mathfrak{s}))$ is decidable. Is constant-free $\mathrm{Eq}(U_{q,\chi}(\mathfrak{s}))$ $\Sigma^0_1$-complete for every $\chi \notin \{\chi_\epsilon : \epsilon \in \{\pm 1\}^\ell\}$? (Note: the unit group of $U_{q,\chi}(\mathfrak{s})$ is $\mathbb{C}^\times \cdot \langle k_1, \dots, k_\ell \rangle \cong \mathbb{C}^\times \times \mathbb{Z}^\ell$; the key challenge is forcing $K_1 \notin \mathbb{C}^\times$ via a $\chi$-independent quantum Casimir equation without naming $q$.)*

**Open Problem 5.2 (Non-Diagonal Higher-Rank GWAs and Sklyanin Algebras) `[OPEN]`.**
*Extend Theorem 4.1 to non-diagonal higher-rank Generalized Weyl Algebras $K[h_1, \dots, h_n](\boldsymbol{\sigma}, \mathbf{a})$ (where $\sigma_i(h_j) = h_j - \gamma_{ij}$ with non-diagonal shift matrix $(\gamma_{ij})$) and to $3$-dimensional Sklyanin algebras $S(a, b, c)$ (which are Noetherian Artin–Schelter regular domains of GK-dimension $3$ with $\mathcal{F}_0 = \mathbb{C}$, hence satisfy Theorem 1.1, but are graded-augmented at $x, y, z \mapsto 0$ while their central quotients $S(a, b, c)/(g - \lambda)$ for $\lambda \neq 0$ have no $1$-dimensional representations).*

**Open Problem 5.3 (General Augmentation Dichotomy for Affine Noetherian Domains over $\mathbb{C}$) `[OPEN]`.**
*Does $\operatorname{Hom}_{\mathbb{C}\text{-alg}}(A, \mathbb{C}) = \emptyset$ imply constant-free $\Sigma^0_1$-hardness of $\mathrm{Eq}(A)$ for every finitely generated Noetherian domain $A$ over $\mathbb{C}$ of Gelfand–Kirillov dimension $\ge 2$?*

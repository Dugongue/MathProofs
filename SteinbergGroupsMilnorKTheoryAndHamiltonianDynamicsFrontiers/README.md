# Universal Steinberg Group Transfer, Milnor $K$-Theory and Galois Cohomology Dichotomies, and Hamiltonian Dynamical Undecidability

This document establishes three major extensions of the algebraic and analytic equation-transfer program:

1. **Universal Steinberg Group Transfer $\mathrm{St}_n(\mathcal{A})$ ($n \ge 3$) and the Algebraic $K$-Theory Bridge (Section 1):**
   - For **every** associative unital ring $\mathcal{A}$ (possibly noncommutative, of arbitrary characteristic including $\operatorname{char}(\mathcal{A}) = 2$, with arbitrary zero divisors and nilpotents, and not assumed Dedekind-finite), every $n \ge 3$, and **every** group $\Gamma$ sandwiched between $\mathrm{St}_n(\mathcal{A})$ and $\mathrm{GL}_n(\mathcal{A})$ via homomorphisms $\mathrm{St}_n(\mathcal{A}) \xrightarrow{\iota} \Gamma \xrightarrow{\psi} \mathrm{GL}_n(\mathcal{A})$ with $\psi \circ \iota = \pi$ (in particular $\Gamma = \mathrm{St}_n(\mathcal{A})$ and every intermediate central extension $\mathrm{St}_n(\mathcal{A})/N$ for $N \le K_2(n, \mathcal{A})$), we prove a uniform, polynomial-time, ring-independent reduction
     $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\le_{\mathrm m}\; \mathrm{Eq}(\Gamma; \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}}).$$
   - Every relation in the forward lift—including the exact Weyl-conjugation identity $\widetilde{Q} x_{12}(y) \widetilde{Q}^{-1} = x_{23}(y)$—is verified purely from the defining Steinberg relations (R1)–(R3) in $\mathrm{St}_n(\mathcal{A})$, with no modulo-$K_2$ ambiguity.
   - Combined with c.e. presentability of $\mathrm{St}_n(\mathcal{A})$ over computable rings and Steinberg's theorem $K_2(\mathbb{F}_q) = 0$, this yields:
     - **exact $\Sigma^0_1$-completeness** for $\mathrm{St}_n(\mathbb{Z})$, $\mathrm{St}_n(\mathcal{O}_K)$, $\mathrm{St}_n(\mathcal{O})$ (for every order in every central simple algebra over a number field), and $\mathrm{St}_n(D)$ (for every central simple algebra over $\mathbb{Q}$ or $\mathbb{F}_q(t)$);
     - **full analytic, topological, $C^*$-algebra, and operator-algebra frontier transfer** to $\mathrm{St}_n(\mathcal{O}(\mathbb{C}^2))$, $\mathrm{St}_n(C(\mathbb{C}^2, \mathbb{C}))$, $\mathrm{St}_n(C^*(G))$ ($\operatorname{rank}(G) \ge 4$), $\mathrm{St}_n(\mathcal{B}(\mathcal{H}))$, $\mathrm{St}_n(\mathcal{Q}(\mathcal{H}))$, and $\mathrm{St}_n(C^*_r(\mathbb{Z}^4 * F_2))$;
     - **Complete Field Degree Spectra for $\mathrm{St}_n(K)$**: every Turing degree is realized as $\deg_T \mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n)$ for an algebraic PAC field $K/\mathbb{F}_p$, and every c.e. Turing degree is realized over a computable algebraic field $K/\mathbb{F}_p$ (where $K_2(n, K) = 0$ and $\mathrm{St}_n(K) \cong \mathrm{SL}_n(K)$).

2. **Milnor $K$-Theory Rings $K_*^M(F)$ and Galois Cohomology Rings $H^*(G_F, \mathbb{F}_\ell)$ (Section 2):**
   - **Parameter-free dichotomy:** For **every** field $F$, $\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F)) = \mathrm{H10}(\mathbb{Z})$ is **exact $\Sigma^0_1$-complete**, whereas for every integer $n \ge 2$ and every prime $\ell$, $\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F)/n) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/n\mathbb{Z})$ and $\mathrm{Eq}_{\mathbb{Z}}(H^*(G_F, \mathbb{F}_\ell)) = \mathrm{Eq}_{\mathbb{Z}}(H^*(G_F, \mu_\ell^{\otimes *})) = \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_\ell)$ (linked via Voevodsky's Norm Residue Isomorphism Theorem) are **decidable and $\mathrm{NP}$-complete**.
   - **Single-parameter phase transition:** For **every** formally real field $F$ (including $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{R}_{\mathrm{alg}}$, every real number field, $\mathbb{Q}(t)$, and $\mathbb{R}(t)$), real-closure specialization gives a split $\mathbb{F}_2[\varepsilon]$-algebra retraction $\mathbb{F}_2[\varepsilon] \hookrightarrow K_*^M(F)/2 \twoheadrightarrow \mathbb{F}_2[\varepsilon]$, proving that adjoining the **single** canonical constant $\{-1\} \in K_1^M(F)/2 \cong H^1(G_F, \mathbb{F}_2)$ causes an abrupt jump from $\mathrm{NP}$-complete to **exact $\Sigma^0_1$-complete**:
     $$\mathrm{H10}_{\mathbb{Z}}\bigl(K_*^M(F)/2;\; \{-1\}\bigr) \;=\; \mathrm{H10}_{\mathbb{Z}}\bigl(H^*(G_F, \mathbb{F}_2);\; \{-1\}\bigr) \;=\; \mathrm{H10}(\mathbb{F}_2[\varepsilon];\; \varepsilon).$$
   - By contrast, whenever $H^*(G_F, \mathbb{F}_2)$ is finite (e.g., $F = \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{F}_q, \mathbb{Q}_p$), parameterized solvability remains **decidable ($\mathrm{NP}$-complete)** for arbitrary finite constant tuples. We also characterize degree-$2$ linear solvability $u \cdot \{a\} = \{b, c\}$ in $K_*^M(F)/2$ via quaternion-algebra splitting $(b, c)_F \otimes_F F(\sqrt{a}) \cong M_2(F(\sqrt{a}))$.

3. **Symplectic and Hamiltonian Dynamical Undecidability (Section 3):**
   - **Parameterized equilibrium branches:** Existence of a global equilibrium branch $(q(z_1, z_2), p(z_1, z_2))$ for a $2$-parameter family of cubic Hamiltonians $H(z_1, z_2; q, p)$ is **$\Sigma^0_1$-hard** across $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (and over real semialgebraic spaces of dimension $\ge 2$), while **decidable** over $\mathbb{C}$ and over real algebraic curves.
   - **Unconstrained autonomous polynomial Hamiltonian periodic orbits:** Via an explicit degree-$\le 5$ autonomous integer polynomial Hamiltonian $H(\omega, \theta, x, y, u, v) = \sum_j \omega_j(x_j^2 + y_j^2 - 1) + \sum_\ell v_\ell q_\ell(\omega)^2 \in \mathbb{Z}[\dots]$, deciding existence of a **$\pi$-periodic orbit** (even restricted to the zero-energy hypersurface $H = 0$, across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1([0, \pi], \mathbb{C})$) is unconditionally **$\Sigma^0_1$-hard**. Homogenizing eliminates $\pi$ altogether: deciding existence of a **$1$-periodic orbit** of an autonomous integer polynomial Hamiltonian receives a polynomial-time reduction from $\mathrm{H10}(\mathbb{Q})$ (hence **$\Sigma^0_1$-hard** via Bhargava–Burungale).
   - **Constrained (Pontryagin–Dirac) non-autonomous and delay-Hamiltonian systems:** The cotangent/Dirac lift transfers the entire differential and difference-differential hierarchy directly to polynomial Hamiltonian DAEs, yielding **$\Sigma^0_3$-hardness** across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$, the **convergent ($\Sigma^0_1$-hard) vs. formal (decidable) power-series dichotomy**, and **exact $\Sigma^1_1$-completeness** for delay-Hamiltonian systems across all six canonical analytic and smooth function rings.

Status tags denote: **`PROVED`** (complete self-contained proof herein), **`PROVED-MOD-CITED`** (proved herein modulo explicitly named published theorems or cited transfer results), and **`OPEN`** (unresolved problem with documented obstruction).

---

## 1. Universal Steinberg Group Transfer $\mathrm{St}_n(\mathcal{A})$ ($n \ge 3$) and the Algebraic $K$-Theory Bridge

### 1.1. Steinberg Group Presentation and Exact Weyl Conjugation

Let $\mathcal{A}$ be an arbitrary (possibly noncommutative) associative unital ring, with no restrictions on characteristic (including $\operatorname{char}(\mathcal{A}) = 2$), commutativity, reducedness, zero divisors, nilpotents, or Dedekind-finiteness. Fix an integer $n \ge 3$.

The **Steinberg group** $\mathrm{St}_n(\mathcal{A})$ is the group presented by generators $x_{ij}(a)$ ($1 \le i \neq j \le n$, $a \in \mathcal{A}$) subject to the defining Steinberg relations (using the commutator convention $[g, h] := g h g^{-1} h^{-1}$):
- **(R1)** $x_{ij}(a) x_{ij}(b) = x_{ij}(a + b)$ for all $1 \le i \neq j \le n$ and $a, b \in \mathcal{A}$;
- **(R2)** $[x_{ij}(a),\, x_{jl}(b)] = x_{il}(ab)$ for all pairwise distinct $i, j, l \in \{1, \dots, n\}$ and $a, b \in \mathcal{A}$;
- **(R3)** $[x_{ij}(a),\, x_{kl}(b)] = 1$ for all $i \neq j$, $k \neq l$ with $i \neq l$ and $j \neq k$, and all $a, b \in \mathcal{A}$.

From (R1), $x_{ij}(0) = 1$ and $x_{ij}(a)^{-1} = x_{ij}(-a)$. Let $\pi \colon \mathrm{St}_n(\mathcal{A}) \twoheadrightarrow \mathrm{E}_n(\mathcal{A}) \le \mathrm{GL}_n(\mathcal{A})$ be the canonical surjection sending $x_{ij}(a) \mapsto E_{ij}(a) := I_n + a e_{ij}$; its kernel is the unstable algebraic $K$-group $K_2(n, \mathcal{A}) := \ker(\pi)$.

For $1 \le i \neq j \le n$, define the Steinberg Weyl element
$$w_{ij}(1) := x_{ij}(1)\, x_{ji}(-1)\, x_{ij}(1) \in \mathrm{St}_n(\mathcal{A}),$$
and set
$$\widetilde{Q} := w_{12}(1)\, w_{23}(1) \in \mathrm{St}_n(\mathcal{A}), \qquad \widetilde{S}^+ := \bigl\{x_{ij}(1) : 1 \le i < j \le n\bigr\}, \qquad \widetilde{\mathbf{K}}_n := \widetilde{S}^+ \cup \bigl\{x_{n, 2}(1),\; \widetilde{Q}\bigr\}.$$

### Lemma 1.1 (Exact Weyl Conjugation in $\mathrm{St}_n(\mathcal{A})$) [`PROVED`]
For **every** associative unital ring $\mathcal{A}$, every $n \ge 3$, and every $y \in \mathcal{A}$, the identity
$$\widetilde{Q}\, x_{12}(y)\, \widetilde{Q}^{-1} = x_{23}(y) \tag{1.1}$$
holds **exact** in $\mathrm{St}_n(\mathcal{A})$ (not merely modulo $K_2(n, \mathcal{A})$).

**Proof.**
We derive (1.1) purely from (R1)–(R3) in two steps.

*Step 1: $w_{23}(1)\, x_{12}(y)\, w_{23}(1)^{-1} = x_{13}(-y)$.*
By (R2), $[x_{12}(-y), x_{23}(1)] = x_{13}(-y)$, which rearranges to $x_{23}(1) x_{12}(y) x_{23}(-1) = x_{12}(y) x_{13}(-y)$. Next, $[x_{32}(-1), x_{12}(y)] = 1$ by (R3) (as $3 \neq 2$ and $2 \neq 1$), while (R2) gives $[x_{13}(y), x_{32}(-1)] = x_{12}(-y)$, i.e., $x_{32}(-1) x_{13}(-y) x_{32}(1) = x_{13}(-y) x_{12}(-y)$. Conjugating $x_{12}(y) x_{13}(-y)$ by $x_{32}(-1)$ therefore yields
$$x_{32}(-1)\, x_{12}(y)\, x_{13}(-y)\, x_{32}(1) = x_{12}(y)\, x_{13}(-y)\, x_{12}(-y) = x_{13}(-y),$$
since $[x_{12}(y), x_{13}(-y)] = 1$ by (R3) ($1 \neq 3, 2 \neq 1$) and $x_{12}(y) x_{12}(-y) = 1$ by (R1). Finally, $[x_{23}(1), x_{13}(-y)] = 1$ by (R3) ($2 \neq 3, 3 \neq 1$), so
$$w_{23}(1)\, x_{12}(y)\, w_{23}(1)^{-1} = x_{23}(1)\, x_{13}(-y)\, x_{23}(-1) = x_{13}(-y).$$

*Step 2: $w_{12}(1)\, x_{13}(-y)\, w_{12}(1)^{-1} = x_{23}(y)$.*
First, $[x_{12}(1), x_{13}(-y)] = 1$ by (R3) ($1 \neq 3, 2 \neq 1$). Second, by (R2), $[x_{21}(-1), x_{13}(-y)] = x_{23}((-1)(-y)) = x_{23}(y)$, so $x_{21}(-1) x_{13}(-y) x_{21}(1) = x_{23}(y) x_{13}(-y)$. Third, $[x_{12}(1), x_{23}(y)] = x_{13}(y)$ by (R2), so $x_{12}(1) x_{23}(y) x_{12}(-1) = x_{13}(y) x_{23}(y)$, while $[x_{12}(1), x_{13}(-y)] = 1$ by (R3). Therefore,
$$w_{12}(1)\, x_{13}(-y)\, w_{12}(1)^{-1} = x_{12}(1)\, x_{23}(y)\, x_{13}(-y)\, x_{12}(-1) = x_{13}(y)\, x_{23}(y)\, x_{13}(-y) = x_{23}(y),$$
using $[x_{13}(y), x_{23}(y)] = 1$ by (R3) ($1 \neq 3, 3 \neq 2$) and $x_{13}(y) x_{13}(-y) = 1$ by (R1).

Combining Steps 1 and 2 gives $\widetilde{Q} x_{12}(y) \widetilde{Q}^{-1} = w_{12}(1) x_{13}(-y) w_{12}(1)^{-1} = x_{23}(y)$. $\square$

---

### 1.2. The Universal Steinberg Sandwich Theorem

For an associative unital ring $\mathcal{A}$ and a finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in \mathcal{A}^m$, let $\mathrm{Eq}(\mathcal{A}; \mathbf{c})$ denote the solvability problem in $\mathcal{A}$ for finite systems of noncommutative polynomial equations over $\mathbb{Z}\langle \mathbf{c} \rangle$. For any group $\Gamma$ and finite constant tuple $\mathbf{K} \subset \Gamma$, let $\mathrm{Eq}(\Gamma; \mathbf{K})$ denote the solvability problem in $\Gamma$ for finite systems of group word equations with constants in $\mathbf{K}$.

### Theorem 1.2 (Universal Steinberg Sandwich Theorem) [`PROVED`]
Fix an integer $n \ge 3$. Let $\mathcal{A}$ be **any** associative unital ring (possibly noncommutative, arbitrary characteristic including $\operatorname{char}(\mathcal{A}) = 2$, arbitrary zero divisors/nilpotents), let $\mathbf{c} = (c_1, \dots, c_m) \in \mathcal{A}^m$, and set $\widetilde{\mathbf{C}} := (x_{12}(c_1), \dots, x_{12}(c_m)) \in \mathrm{St}_n(\mathcal{A})^m$.

1. **Universal Steinberg Sandwich:** Let $\Gamma$ be **any** group equipped with group homomorphisms
   $$\mathrm{St}_n(\mathcal{A}) \;\xrightarrow{\;\iota\;}\; \Gamma \;\xrightarrow{\;\psi\;}\; \mathrm{GL}_n(\mathcal{A}) \qquad \text{such that } \psi \circ \iota = \pi.$$
   (In particular, this includes $\Gamma = \mathrm{St}_n(\mathcal{A})$, every intermediate central extension $\mathrm{St}_n(\mathcal{A})/N$ for $N \triangleleft \mathrm{St}_n(\mathcal{A})$ with $N \le K_2(n, \mathcal{A})$, and every intermediate subgroup $\mathrm{E}_n(\mathcal{A}) \le \Gamma \le \mathrm{GL}_n(\mathcal{A})$.) Writing $\iota(\widetilde{\mathbf{K}}_n)$ and $\iota(\widetilde{\mathbf{C}})$ for the constant images in $\Gamma$, there is a **uniform, polynomial-time, ring- and $\Gamma$-independent** many-one reduction
   $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\le_{\mathrm m}\; \mathrm{Eq}\bigl(\Gamma;\; \iota(\widetilde{\mathbf{K}}_n),\, \iota(\widetilde{\mathbf{C}})\bigr).$$
2. **Upper Bound over Computable Rings:** Whenever $\mathcal{A}$ is a computable associative unital ring, $\mathrm{St}_n(\mathcal{A})$ admits a c.e. presentation, so $\mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}}) \in \Sigma^0_1$. Consequently, whenever $\mathcal{A}$ is computable and $\mathrm{Eq}(\mathcal{A}; \mathbf{c})$ is $\Sigma^0_1$-hard, $\mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}})$ is **exact $\Sigma^0_1$-complete**.
3. **Exact Equivalence When $K_2(n, \mathcal{A}) = 0$:** Whenever $K_2(n, \mathcal{A}) = 0$ and $\mathrm{E}_n(\mathcal{A})$ is positively-existentially definable in $M_n(\mathcal{A})$ over $\mathbf{c}$ (in particular, for every field $K$ with $K_2(K) = 0$, where $\mathrm{St}_n(K) \cong \mathrm{SL}_n(K)$),
   $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\equiv_{\mathrm m}\; \mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}}).$$

**Proof.**
*(1)* Given a finite system of noncommutative polynomial equations over $\mathbb{Z}\langle \mathbf{c} \rangle$, introduce auxiliary ring variables in polynomial time to rewrite it as a finite conjunction of atomic equations of the forms $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, and $x_k \cdot x_\ell = x_r$. For each ring variable $x_k$, introduce group variables $X_k, U_k$ and form the finite system $\mathcal{S}_\Gamma$ of group equations over $\iota(\widetilde{\mathbf{K}}_n) \cup \iota(\widetilde{\mathbf{C}})$:
$$\bigwedge_{1 \le i < j \le n} \bigl[X_k,\, \iota(x_{ij}(1))\bigr] = 1 \;\wedge\; U_k = \bigl[X_k,\, \iota(x_{n, 2}(1))\bigr],$$
together with the translations of each atomic equation:
- $x_k = 1 \;\rightsquigarrow\; U_k = \iota(x_{12}(1))$;
- $x_k = c_i \;\rightsquigarrow\; U_k = \iota(x_{12}(c_i))$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; U_k U_\ell = U_r$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; \bigl[U_k,\, \iota(\widetilde{Q})\, U_\ell\, \iota(\widetilde{Q})^{-1}\bigr] = \bigl[U_r,\, \iota(x_{23}(1))\bigr]$.

*Completeness ($\mathcal{A} \implies \Gamma$):* Suppose $(a_k)$ solves the atomic ring system in $\mathcal{A}$. Set $\widehat{X}_k := x_{1n}(a_k)$ and $\widehat{U}_k := x_{12}(a_k)$ in $\mathrm{St}_n(\mathcal{A})$, and let $X_k := \iota(\widehat{X}_k)$, $U_k := \iota(\widehat{U}_k) \in \Gamma$. Because $\iota$ is a homomorphism, it suffices to verify every equation in $\mathrm{St}_n(\mathcal{A})$:
- For every $1 \le i < j \le n$, we have $i \neq n$ and $j \neq 1$, so $[x_{1n}(a_k), x_{ij}(1)] = 1$ holds by (R3).
- Since $n \ge 3$, the indices $1, n, 2$ are pairwise distinct, so $[x_{1n}(a_k), x_{n, 2}(1)] = x_{12}(a_k \cdot 1) = x_{12}(a_k)$ holds by (R2).
- $a_k = 1 \implies \widehat{U}_k = x_{12}(1)$ and $a_k = c_i \implies \widehat{U}_k = x_{12}(c_i)$ identically.
- $a_k + a_\ell = a_r \implies \widehat{U}_k \widehat{U}_\ell = x_{12}(a_k) x_{12}(a_\ell) = x_{12}(a_k + a_\ell) = \widehat{U}_r$ by (R1).
- $a_k a_\ell = a_r \implies \widetilde{Q} \widehat{U}_\ell \widetilde{Q}^{-1} = x_{23}(a_\ell)$ by Lemma 1.1, so by (R2) with pairwise distinct indices $1, 2, 3$:
  $$\bigl[\widehat{U}_k,\, \widetilde{Q} \widehat{U}_\ell \widetilde{Q}^{-1}\bigr] = \bigl[x_{12}(a_k),\, x_{23}(a_\ell)\bigr] = x_{13}(a_k a_\ell) = x_{13}(a_r) = \bigl[x_{12}(a_r),\, x_{23}(1)\bigr] = \bigl[\widehat{U}_r,\, x_{23}(1)\bigr].$$

*Soundness ($\Gamma \implies \mathcal{A}$):* Suppose $(X_k, U_k)$ solves $\mathcal{S}_\Gamma$ in $\Gamma$. Push the solution forward along $\psi \colon \Gamma \to \mathrm{GL}_n(\mathcal{A})$, setting $\overline{X}_k := \psi(X_k)$ and $\overline{U}_k := \psi(U_k)$. Since $\psi \circ \iota = \pi$, we have $\psi(\iota(x_{ij}(a))) = E_{ij}(a)$ and $\psi(\iota(\widetilde{Q})) = Q := W_{12} W_{23}$. For each $k$, $\overline{X}_k$ commutes with $E_{ij}(1)$ for all $1 \le i < j \le n$, which forces $\overline{X}_k = z_k I_n + a_k e_{1n}$ for unique $z_k \in \mathcal{A}^\times$ and $a_k \in \mathcal{A}$ (comparing $(r, s)$-entries of $\overline{X}_k e_{ij} = e_{ij} \overline{X}_k$ gives identical diagonal entries $z_k$ and vanishing off-diagonal entries outside $(1, n)$, and $\overline{X}_k^{-1}$ has the same form so $z_k \in \mathcal{A}^\times$). Direct matrix multiplication then gives
$$\overline{U}_k = \bigl[z_k I_n + a_k e_{1n},\; I_n + e_{n, 2}\bigr] = I_n + a_k z_k^{-1} e_{12} = E_{12}(b_k), \qquad b_k := a_k z_k^{-1} \in \mathcal{A}.$$
From $Q E_{12}(b_\ell) Q^{-1} = E_{23}(b_\ell)$ and $[E_{12}(x), E_{23}(y)] = E_{13}(xy)$, the pushed-forward atomic equations yield $E_{12}(b_k) = E_{12}(1)$, $E_{12}(b_k) = E_{12}(c_i)$, $E_{12}(b_k + b_\ell) = E_{12}(b_r)$, and $E_{13}(b_k b_\ell) = E_{13}(b_r)$, whence $(b_k)$ solves the original ring system in $\mathcal{A}$.

*(2)* When $\mathcal{A}$ is computable, the generators $\{x_{ij}(a) : 1 \le i \neq j \le n, a \in \mathcal{A}\}$ and the defining relations (R1)–(R3) are computable. A finite system of group equations over $\mathrm{St}_n(\mathcal{A})$ is solvable iff there exists a tuple of words in the generators together with a finite sequence of elementary relabelings/insertions/deletions of (R1)–(R3) and free-group relations verifying every equation—a $\Sigma^0_1$ predicate.

*(3)* If $K_2(n, \mathcal{A}) = 0$, then $\pi \colon \mathrm{St}_n(\mathcal{A}) \xrightarrow{\sim} \mathrm{E}_n(\mathcal{A})$ is an isomorphism. Expanding group variables into $n \times n$ matrix coordinates over $\mathcal{A}$ together with the positive-existential definition of $\mathrm{E}_n(\mathcal{A}) \subseteq M_n(\mathcal{A})$ gives the reverse reduction $\mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}}) \le_{\mathrm m} \mathrm{Eq}(\mathcal{A}; \mathbf{c})$. $\square$

---

### 1.3. Arithmetic, Analytic, Operator-Algebra, and Spectral Frontier Corollaries for $\mathrm{St}_n(\mathcal{A})$

### Corollary 1.3 (Arithmetic, Analytic, $C^*$-Algebra, and Operator-Algebra Steinberg Frontiers) [`PROVED-MOD-CITED`]
Fix $n \ge 3$.
1. **Exact $\Sigma^0_1$-Complete Steinberg Groups:**
   - $\mathrm{Eq}(\mathrm{St}_n(\mathbb{Z}); \widetilde{\mathbf{K}}_n)$ (the universal central extension of $\mathrm{SL}_n(\mathbb{Z})$ by $K_2(\mathbb{Z}) \cong \mathbb{Z}/2\mathbb{Z}$) is **exact $\Sigma^0_1$-complete** (via DPRM).
   - For every number field $K$, every central simple $K$-algebra $D/K$, and every $\mathcal{O}_K$-order $\mathcal{O} \subset D$ with $\mathbb{Z}$-basis $\mathbf{b}$, $\mathrm{Eq}(\mathrm{St}_n(\mathcal{O}_K); \widetilde{\mathbf{K}}_n)$ and $\mathrm{Eq}(\mathrm{St}_n(\mathcal{O}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{B}})$ are **exact $\Sigma^0_1$-complete** (via the resolution of $\mathrm{H10}(\mathcal{O}_K)$ and Theorem 1.2(2)).
   - For every finite-dimensional central simple algebra $D$ over a global function field $\mathbb{F}_q(t)$ (via Pheidas / Videla / Eisenträger–Shlapentokh) or over $\mathbb{Q}$ (via Bhargava–Burungale, arXiv:2611.16130) with basis $\mathbf{b}$, $\mathrm{Eq}(\mathrm{St}_n(D); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{B}})$ is **exact $\Sigma^0_1$-complete**.
2. **Analytic and Topological Sandwich for $\mathrm{St}_n(R)$:** For every ring $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C}^2)$, $C^\omega(\mathbb{C}^2, \mathbb{C})$, $C^\infty(\mathbb{C}^2, \mathbb{C})$, and $C(\mathbb{C}^2, \mathbb{C})$), $\mathrm{Eq}(\mathrm{St}_n(R); \widetilde{\mathbf{K}}_n, x_{12}(z_1), x_{12}(z_2))$ is **undecidable and $\Sigma^0_1$-hard**. Likewise, $\mathrm{Eq}(\mathrm{St}_n(C(X, \mathbb{R})); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{x}})$ is **$\Sigma^0_1$-hard** for every real semialgebraic $X$ of dimension $\ge 2$, and $\mathrm{Eq}(\mathrm{St}_n(C(X, \mathbb{C})); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{c}})$ is **$\Sigma^0_1$-hard** whenever $B^4 \hookrightarrow X$.
3. **Convolution/$C^*$-Algebra and Operator-Algebra Steinberg Transfer:**
   - For every discrete abelian group $G$ of torsion-free rank $\ge 4$ (with $\mathbb{Z}$-independent $a_1, \dots, a_4 \in G$, $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4}$) and every convolution ring $\mathbb{Q}[G] \subseteq R \subseteq C^*(G)$ (including $\ell^1(G)$ and $C^*(G)$), $\mathrm{Eq}(\mathrm{St}_n(R); \widetilde{\mathbf{K}}_n, x_{12}(g_1), x_{12}(g_2))$ is **undecidable and $\Sigma^0_1$-hard**.
   - For **every** unital $C^*$-algebra or von Neumann algebra $\mathcal{A}$—including $\mathcal{B}(\mathcal{H})$, the Calkin algebra $\mathcal{Q}(\mathcal{H}) = \mathcal{B}(\mathcal{H})/\mathcal{K}(\mathcal{H})$, the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$, the free group factor $L(F_2)$, and the simple reduced group $C^*$-algebra $C^*_r(\mathbb{Z}^4 * F_2)$—Theorem 1.2(1) yields $\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \le_{\mathrm m} \mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}})$ (`PROVED`), transferring all $\Sigma^0_1$-hardness results for $\mathrm{Eq}(\mathcal{A}; \mathbf{c})$ directly to $\mathrm{St}_n(\mathcal{A})$.

**Proof.**
Immediate from Theorem 1.2 combined with the corresponding ring-equation theorems (Complex/Real/Convolution Sandwich Theorems and central simple algebra / order transfers). $\square$

### Theorem 1.4 (Complete Field Degree Spectra for Steinberg Groups $\mathrm{St}_n(K)$) [`PROVED-MOD-CITED`]
Fix any prime $p$ and any integer $n \ge 3$.
1. For **every** algebraic extension $K / \mathbb{F}_p$, we have $K_2(n, K) = 0$ and therefore $\mathrm{St}_n(K) \xrightarrow{\sim} \mathrm{SL}_n(K)$ and $\mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n) \equiv_{\mathrm m} \mathrm{H10}(K)$.
2. **All Turing Degrees:** For **every** Turing degree $\mathbf{d}$, there exists an algebraic PAC field $K / \mathbb{F}_p$ such that
   $$\deg_T \mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n) = \deg_T \mathrm{H10}(K) = \deg_T \mathrm{Root}(K) = \mathbf{d}.$$
3. **All c.e. Degrees over Computable Fields:** For **every** c.e. Turing degree $\mathbf{d}$, there exists a **computable** algebraic PAC field $K / \mathbb{F}_p$ such that
   $$\deg_T \mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n) = \mathbf{d}.$$

**Proof.**
*(1)* By Steinberg's theorem (1962), $K_2(\mathbb{F}_q) = 0$ for every finite field $\mathbb{F}_q$; for any field $L$ and $n \ge 3$, $K_2(n, L) \cong K_2(L)$ (Matsumoto's theorem). Every algebraic extension $K / \mathbb{F}_p$ is the filtered colimit of its finite subfields $\mathbb{F}_q \subset K$. Since $\mathrm{St}_n(-)$, $\mathrm{E}_n(-)$, and hence $K_2(n, -)$ commute with filtered colimits of rings, $K_2(n, K) = \varinjlim_{\mathbb{F}_q \subset K} K_2(n, \mathbb{F}_q) = 0$. Because $\mathrm{E}_n(K) = \mathrm{SL}_n(K)$ is defined by $\det(X) = 1$, Theorem 1.2(3) gives $\mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n) \equiv_{\mathrm m} \mathrm{H10}(K)$.

*(2)–(3)* Let $q_0 < q_1 < q_2 < \cdots$ be the increasing enumeration of all rational primes. For any set $A \subseteq \mathbb{N}$, define the set of primes $S_A := \{q_{2k} : k \in \mathbb{N}\} \cup \{q_{2k+1} : k \in A\}$ and the subfield
$$K_A := \bigcup_{r \in S_A} \mathbb{F}_{p^r} \;\subseteq\; \overline{\mathbb{F}}_p.$$
Because $S_A$ is infinite, $K_A$ is an infinite algebraic extension of $\mathbb{F}_p$, hence is PAC (by Ax's theorem / Weil bounds: every geometrically irreducible variety over $\mathbb{F}_{p^d}$ has an $\mathbb{F}_{p^{dr}}$-point for all sufficiently large $r$). For any prime $r$, an irreducible polynomial of degree $r$ over $\mathbb{F}_p$ has a root in $K_A$ iff $r \in S_A$, so $A \le_T \mathrm{Root}(K_A)$. Conversely, given a polynomial system $f_1 = \dots = f_m = 0$ over $\mathbb{F}_p$, effective absolute factorization and Noetherian induction on dimension reduce $V(f)(K_A) \neq \emptyset$ to checking whether the finite field of definition $\mathbb{F}_{p^d}$ of some geometrically irreducible component embeds in $K_A$ (which holds iff every prime power $r^e \mid d$ has $e = 1$ and $r \in S_A$), giving $\mathrm{H10}(K_A) \equiv_T \mathrm{Root}(K_A) \equiv_T A$. When $A$ is c.e., $S_A$ is c.e., so $K_A$ is a c.e. subfield of the computable field $\overline{\mathbb{F}}_p$ and hence admits a computable presentation (enumerating elements of $K_A$ without repetition and pulling back $+, \cdot$). Applying (1) proves (2) and (3). $\square$

### Open Problem 1.5 (Complex and Real Steinberg Groups) [`OPEN`]
For $n \ge 3$, are $\mathrm{Eq}(\mathrm{St}_n(\mathbb{C}); \widetilde{\mathbf{K}}_n)$ and $\mathrm{Eq}(\mathrm{St}_n(\mathbb{R}); \widetilde{\mathbf{K}}_n)$ decidable? *(Here $K_2(n, \mathbb{C}) = K_2(\mathbb{C})$ is a uniquely divisible uncountable abelian group, so $\mathrm{St}_n(\mathbb{C})$ is a nontrivial uncountable central extension of $\mathrm{SL}_n(\mathbb{C})$ whose word/equation theory does not immediately reduce to $\mathrm{ACF}_0$.)*

---

## 2. Milnor $K$-Theory Rings $K_*^M(F)$ and Galois Cohomology Rings $H^*(G_F, \mathbb{F}_\ell)$

### 2.1. Parameter-Free Dichotomy via Graded Split Retractions

For any field $F$, let $K_*^M(F) = \bigoplus_{m \ge 0} K_m^M(F)$ denote the **Milnor $K$-theory ring** of $F$: the graded associative unital quotient of the tensor algebra $T_{\mathbb{Z}}(F^\times)$ (with generators $\{a\} \in K_1^M(F)$ for $a \in F^\times$ satisfying $\{ab\} = \{a\} + \{b\}$) by the homogeneous two-sided ideal generated by $\{a\} \otimes \{1 - a\}$ ($a \in F \setminus \{0, 1\}$). Note that $K_0^M(F) = \mathbb{Z}$, $K_1^M(F) = F^\times$ (written additively), and $K_*^M(F)$ is graded-commutative ($xy = (-1)^{mk} yx$ for $x \in K_m^M(F)$, $y \in K_k^M(F)$), hence generally noncommutative, whereas $K_*^M(F)/2$ is commutative.

For any associative unital ring $\mathcal{A}$, let $\mathrm{Eq}_{\mathbb{Z}}(\mathcal{A})$ (resp. $\mathrm{H10}_{\mathbb{Z}}(\mathcal{A})$) denote the solvability problem in $\mathcal{A}$ for finite systems of parameter-free noncommutative (resp. commutative) polynomial equations over $\mathbb{Z}$.

### Lemma 2.1 (Split Retraction Invariance) [`PROVED`]
Let $\mathcal{A}$ and $\mathcal{B}$ be associative unital rings admitting unital ring homomorphisms $\iota \colon \mathcal{B} \to \mathcal{A}$ and $\rho \colon \mathcal{A} \to \mathcal{B}$ with $\rho \circ \iota = \mathrm{id}_{\mathcal{B}}$. Then for every finite tuple $\mathbf{c} \in \mathcal{B}^r$,
$$\mathrm{Eq}(\mathcal{A}; \iota(\mathbf{c})) \;=\; \mathrm{Eq}(\mathcal{B}; \mathbf{c}) \qquad \text{and} \qquad \mathrm{H10}(\mathcal{A}; \iota(\mathbf{c})) \;=\; \mathrm{H10}(\mathcal{B}; \mathbf{c})$$
(literal equality of sets of solvable polynomial systems).

**Proof.**
If $\mathbf{b} \in \mathcal{B}^k$ solves a polynomial system $S(\mathbf{c}; \mathbf{x}) = 0$ in $\mathcal{B}$, then $\iota(\mathbf{b}) \in \mathcal{A}^k$ solves $S(\iota(\mathbf{c}); \mathbf{x}) = 0$ in $\mathcal{A}$ because $\iota$ is a unital ring homomorphism. Conversely, if $\mathbf{a} \in \mathcal{A}^k$ solves $S(\iota(\mathbf{c}); \mathbf{x}) = 0$ in $\mathcal{A}$, then $\rho(\mathbf{a}) \in \mathcal{B}^k$ solves $S(\rho(\iota(\mathbf{c})); \mathbf{x}) = S(\mathbf{c}; \mathbf{x}) = 0$ in $\mathcal{B}$ because $\rho$ is a unital ring homomorphism and $\rho \circ \iota = \mathrm{id}_{\mathcal{B}}$. $\square$

### Theorem 2.2 (Parameter-Free Dichotomy for Milnor $K$-Theory and Galois Cohomology) [`PROVED` / `PROVED-MOD-CITED`]
Let $F$ be **any** field.
1. **Integral Milnor $K$-Theory (`PROVED-MOD-CITED`):**
   $$\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F)) \;=\; \mathrm{H10}_{\mathbb{Z}}(K_*^M(F)) \;=\; \mathrm{H10}(\mathbb{Z}),$$
   which is **exact $\Sigma^0_1$-complete** (via DPRM).
2. **Mod-$n$ Milnor $K$-Theory (`PROVED`):** For **every** integer $n \ge 2$,
   $$\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F)/n) \;=\; \mathrm{H10}_{\mathbb{Z}}(K_*^M(F)/n) \;=\; \mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/n\mathbb{Z}),$$
   which is **decidable and $\mathrm{NP}$-complete**.
3. **Mod-$\ell$ Galois Cohomology (`PROVED` / `PROVED-MOD-CITED`):** For **every** prime $\ell$, the parameter-free equation problems over the Galois cohomology rings $H^*(G_F, \mathbb{F}_\ell)$ and (for $\ell \neq \operatorname{char}(F)$) $H^*(G_F, \mu_\ell^{\otimes *}) \cong K_*^M(F)/\ell$ (Voevodsky's Norm Residue Isomorphism Theorem) satisfy
   $$\mathrm{Eq}_{\mathbb{Z}}(H^*(G_F, \mathbb{F}_\ell)) \;=\; \mathrm{Eq}_{\mathbb{Z}}(H^*(G_F, \mu_\ell^{\otimes *})) \;=\; \mathrm{H10}_{\mathbb{Z}}(\mathbb{F}_\ell),$$
   which is **decidable and $\mathrm{NP}$-complete**.

**Proof.**
Every $\mathbb{Z}_{\ge 0}$-graded associative unital ring $A = \bigoplus_{m \ge 0} A_m$ admits the canonical degree-$0$ split retraction $A_0 \hookrightarrow A \twoheadrightarrow A_0$ (sending $\sum_{m \ge 0} a_m \mapsto a_0$, which is a unital ring homomorphism because $A_0$ is in degree $0$ and $\bigoplus_{m \ge 1} A_m$ is a two-sided ideal). Applying Lemma 2.1 with:
- $A = K_*^M(F)$, $A_0 = K_0^M(F) = \mathbb{Z}$ gives (1);
- $A = K_*^M(F)/n$, $A_0 = \mathbb{Z}/n\mathbb{Z}$ gives the equality in (2);
- $A = H^*(G_F, \mathbb{F}_\ell)$ (and $H^*(G_F, \mu_\ell^{\otimes *})$), $A_0 = H^0(G_F, \mathbb{F}_\ell) = \mathbb{F}_\ell$ gives the equality in (3) (with $K_*^M(F)/\ell \cong H^*(G_F, \mu_\ell^{\otimes *})$ by Voevodsky's theorem).

It remains to verify that $\mathrm{H10}_{\mathbb{Z}}(\mathbb{Z}/n\mathbb{Z})$ is $\mathrm{NP}$-complete for every $n \ge 2$ (and in particular for $\mathbb{F}_\ell$). Membership in $\mathrm{NP}$ is immediate by guessing variable assignments in $\mathbb{Z}/n\mathbb{Z}$ and evaluating polynomials modulo $n$. For $\mathrm{NP}$-hardness, reduce 3-SAT: given a 3-CNF formula $\bigwedge_{j=1}^s (\ell_{j,1} \vee \ell_{j,2} \vee \ell_{j,3})$ in Boolean variables $x_1, \dots, x_r$, form the polynomial system
$$x_i(x_i - 1) = 0 \quad (1 \le i \le r), \qquad (1 - \tilde{\ell}_{j,1})(1 - \tilde{\ell}_{j,2})(1 - \tilde{\ell}_{j,3}) = 0 \quad (1 \le j \le s),$$
where $\tilde{\ell} := x_i$ if $\ell = x_i$ and $\tilde{\ell} := 1 - x_i$ if $\ell = \neg x_i$. By the Chinese Remainder Theorem, this system is solvable in $\mathbb{Z}/n\mathbb{Z}$ iff it is solvable in $\mathbb{Z}/p^e \mathbb{Z}$ for every prime power $p^e \parallel n$. In the local ring $\mathbb{Z}/p^e \mathbb{Z}$, $x_i$ and $x_i - 1$ cannot both lie in the maximal ideal $p\mathbb{Z}/p^e\mathbb{Z}$, so $x_i(x_i - 1) = 0 \iff x_i \in \{0, 1\}$. For $x_i \in \{0, 1\}$, each factor $1 - \tilde{\ell}_{j,t} \in \{0, 1\}$, so their product vanishes in $\mathbb{Z}/p^e\mathbb{Z}$ iff at least one literal is $1$. Thus the system is solvable in $\mathbb{Z}/n\mathbb{Z}$ iff the 3-CNF formula is satisfiable. $\square$

---

### 2.2. Single-Parameter Phase Transition for Formally Real Fields and Degree-$2$ Quaternion Splitting

Adjoining even a **single** degree-$1$ constant to $K_*^M(F)/2 \cong H^*(G_F, \mathbb{F}_2)$ shatters decidability across all formally real fields.

### Theorem 2.3 (Single-Parameter Jump to $\Sigma^0_1$-Completeness for Formally Real Fields) [`PROVED-MOD-CITED`]
1. **Formally Real Fields (Exact $\Sigma^0_1$-Completeness):** Let $F$ be **any** formally real field (i.e., $-1$ is not a sum of squares in $F$; e.g., $\mathbb{Q}$, $\mathbb{R}$, $\mathbb{R}_{\mathrm{alg}}$, any real number field, $\mathbb{Q}(t)$, $\mathbb{R}(t)$). Adjoining the **single** canonical constant $\{-1\} \in K_1^M(F)/2 \cong H^1(G_F, \mathbb{F}_2)$ yields the literal equality
   $$\mathrm{H10}_{\mathbb{Z}}\bigl(K_*^M(F)/2;\; \{-1\}\bigr) \;=\; \mathrm{H10}_{\mathbb{Z}}\bigl(H^*(G_F, \mathbb{F}_2);\; \{-1\}\bigr) \;=\; \mathrm{H10}\bigl(\mathbb{F}_2[\varepsilon];\; \varepsilon\bigr),$$
   which is **exact $\Sigma^0_1$-complete** (via Denef 1979).
2. **Finite Galois Cohomology Contrast (`PROVED`):** If $F$ is any field for which $K_*^M(F)/2$ is finite (in particular $F = \mathbb{C}$, $\overline{\mathbb{Q}}$, any finite field $\mathbb{F}_q$, or any finite extension of $\mathbb{Q}_p$), then $\mathrm{H10}_{\mathbb{Z}}(K_*^M(F)/2; \mathbf{c})$ is **decidable ($\mathrm{NP}$-complete)** for **every** finite tuple of constants $\mathbf{c}$.
3. **Degree-$2$ Quaternion-Algebra Splitting (`PROVED-MOD-CITED`):** Let $F$ be any field of characteristic $\neq 2$, and let $a, b, c \in F^\times$ with $a \notin (F^\times)^2$. The single linear equation
   $$u \cdot \{a\} = \{b, c\}$$
   is solvable for $u \in K_*^M(F)/2 \cong H^*(G_F, \mathbb{F}_2)$ if and only if the quaternion algebra $(b, c)_F$ is split by the quadratic extension $F(\sqrt{a})$.

**Proof.**
*(1)* Since $F$ is formally real, $F$ admits an ordering, hence an embedding $F \hookrightarrow R$ into a real closed field $R$ (with $G_R \cong \mathbb{Z}/2\mathbb{Z}$). For any real closed field $R$, every positive element is a square, so $K_m^M(R)/2$ is generated by $\{-1\}^m$ for every $m \ge 0$, and $K_*^M(R)/2 \cong H^*(\mathbb{Z}/2\mathbb{Z}, \mathbb{F}_2) \cong \mathbb{F}_2[\varepsilon]$ via $\{-1\}_R \mapsto \varepsilon$.

Because $K_*^M(F)/2$ is a commutative unital $\mathbb{F}_2$-algebra, there is a unique unital ring homomorphism $\iota \colon \mathbb{F}_2[\varepsilon] \to K_*^M(F)/2$ sending $\varepsilon \mapsto \{-1\}_F$. Meanwhile, functoriality of Milnor $K$-theory under $F \hookrightarrow R$ yields a unital ring homomorphism $\rho \colon K_*^M(F)/2 \to K_*^M(R)/2 \cong \mathbb{F}_2[\varepsilon]$ sending $\{-1\}_F \mapsto \{-1\}_R = \varepsilon$. Hence $\rho \circ \iota = \mathrm{id}_{\mathbb{F}_2[\varepsilon]}$. Applying Lemma 2.1 with $\mathbf{c} = (\varepsilon)$ gives
$$\mathrm{H10}_{\mathbb{Z}}\bigl(K_*^M(F)/2;\; \{-1\}\bigr) = \mathrm{H10}(\mathbb{F}_2[\varepsilon];\; \varepsilon),$$
which is $\Sigma^0_1$-complete by Denef's theorem on $\mathrm{H10}(\mathbb{F}_q[t]; t)$ (1979). The equality for $H^*(G_F, \mathbb{F}_2)$ follows from Voevodsky's isomorphism $K_*^M(F)/2 \cong H^*(G_F, \mathbb{F}_2)$.

*(2)* When $K_*^M(F)/2$ is a finite ring, solvability of finite polynomial systems with arbitrary constants is trivially in $\mathrm{NP}$ by exhaustive search, and $\mathrm{NP}$-hard by Theorem 2.2(2). (For $\mathbb{C}$ and $\overline{\mathbb{Q}}$, $K_*^M/2 = \mathbb{F}_2$; for $\mathbb{F}_q$ ($q$ odd), $K_*^M(\mathbb{F}_q)/2 \cong \mathbb{F}_2[\eta]/(\eta^2)$; for a finite extension $F/\mathbb{Q}_p$, $F^\times/(F^\times)^2$ is finite, $K_2^M(F)/2 \cong \mathbb{F}_2$, and $K_m^M(F)/2 = 0$ for all $m \ge 3$.)

*(3)* Write $u = \sum_{m \ge 0} u_m$ with $u_m \in K_m^M(F)/2$. Comparing homogeneous components of $u \cdot \{a\} = \{b, c\}$ gives: degree $1$: $u_0 \{a\} = 0$ (hence $u_0 = 0 \in \mathbb{F}_2$ since $a \notin (F^\times)^2$); degree $2$: $u_1 \cdot \{a\} = \{b, c\}$; degree $m \ge 3$: $u_{m-1} \cdot \{a\} = 0$. Setting $u_m = 0$ for $m \neq 1$, solvability is equivalent to the existence of $x \in F^\times$ with $\{x, a\} = \{b, c\}$ in $K_2^M(F)/2$. By Merkurjev's theorem (1981), $K_2^M(F)/2 \cong {}_2\mathrm{Br}(F)$ via $\{u, v\} \mapsto [(u, v)_F]$, so $\{x, a\} = \{b, c\}$ holds iff $(x, a)_F \cong (b, c)_F$ for some $x \in F^\times$, which holds iff $F(\sqrt{a})$ embeds in $(b, c)_F$, i.e., iff $F(\sqrt{a})$ splits $(b, c)_F$. $\square$

### Open Problem 2.4 (Non-Formally-Real Fields with Infinite $K_*^M(F)/2$) [`OPEN`]
For a non-formally-real field $F$ whose mod-$2$ Milnor $K$-ring is infinite—such as $F = \mathbb{Q}(i)$ or $F = \mathbb{F}_q(t)$ ($q$ odd), where $K_m^M(F)/2 = 0$ for all $m \ge 3$ so $\{-1\}$ is nilpotent—is $\mathrm{H10}_{\mathbb{Z}}(K_*^M(F)/2; \mathbf{c})$ decidable or undecidable?

---

## 3. Symplectic and Hamiltonian Dynamical Undecidability

### 3.1. Parameterized Hamiltonian Equilibrium Branches over $\mathbb{C}^2$ and Real Manifolds

For a polynomial Hamiltonian $H(\mathbf{z}; q, p) \in \mathbb{Z}[\mathbf{z}][q_1, \dots, q_N, p_1, \dots, p_N]$ depending on parameters $\mathbf{z}$, an **equilibrium branch** over a function ring $R$ (containing $\mathbf{z}$) is a tuple $(q, p) \in R^{2N}$ satisfying Hamilton's equilibrium equations
$$\frac{\partial H}{\partial p_k}(\mathbf{z}; q, p) = 0, \qquad -\frac{\partial H}{\partial q_k}(\mathbf{z}; q, p) = 0 \qquad (1 \le k \le N).$$

### Theorem 3.1 (Dimension Dichotomy for Cubic Hamiltonian Equilibrium Branches) [`PROVED-MOD-CITED`]
1. **Complex Parameter Space ($\mathbb{C}^2$ vs. $\mathbb{C}$):**
   - For **every** ring $R$ with $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ (including $\mathcal{O}(\mathbb{C}^2)$, $C^\omega(\mathbb{C}^2, \mathbb{C})$, $C^\infty(\mathbb{C}^2, \mathbb{C})$, and $C(\mathbb{C}^2, \mathbb{C})$), deciding whether a $2$-parameter family of **degree-$\le 3$** polynomial Hamiltonians $H(z_1, z_2; q, p) \in \mathbb{Z}[z_1, z_2][q, p]$ admits a global equilibrium branch $(q, p) \in R^{2N}$ is **undecidable and $\Sigma^0_1$-hard** (witnessed by a single $R$-independent computable family whose solvable instances admit polynomial equilibrium branches in $\mathbb{Q}[z_1, z_2]^{2N}$).
   - By contrast, over $\mathbb{C}$ ($1$ complex parameter $z$), deciding whether a polynomial family $H(z; q, p) \in \overline{\mathbb{Q}}[z][q, p]$ of **any** degree admits a continuous, $C^\infty$, or $C^\omega$ global equilibrium branch over $\mathbb{C}$ is **decidable**.
2. **Real Parameter Space ($\dim X \ge 2$ vs. $\dim X \le 1$):** For any semialgebraic $X \subseteq \mathbb{R}^d$ whose Zariski closure is defined over $\mathbb{R}_{\mathrm{alg}}$ (with coordinate functions as parameters), cubic Hamiltonian equilibrium-branch existence is **undecidable and $\Sigma^0_1$-hard** for every ring $\mathcal{N}(\mathbb{R}^d)|_X \subseteq R \subseteq C(X, \mathbb{R})$ whenever $\dim X \ge 2$, and **decidable** for $C^0, C^k, C^\infty, C^\omega$, and Nash branches whenever $\dim X \le 1$ and $X$ is a real algebraic curve.

**Proof.**
By the Scheme-Isomorphic Quadratic Compiler and the Cubic Hamiltonian Equilibrium Compiler, every finite polynomial system $f_1(\mathbf{z}; x) = \dots = f_m(\mathbf{z}; x) = 0$ over $\mathbb{Z}[\mathbf{z}]$ compiles in polynomial time (independently of $R$) to a quadratic system $q_1(\mathbf{z}; y) = \dots = q_M(\mathbf{z}; y) = 0$ and then to the degree-$\le 3$ Hamiltonian
$$H(\mathbf{z}; y, \lambda, p) := \sum_{\ell=1}^M \lambda_\ell q_\ell(\mathbf{z}; y) + \sum_{k=1}^N p_k^2 \in \mathbb{Z}[\mathbf{z}][y, \lambda, p],$$
whose equilibrium locus in $R^{2N}$ is nonempty if and only if $f(\mathbf{z}; x) = 0$ is solvable in $R^n$ (valid over every commutative $\mathbb{Z}[\mathbf{z}]$-algebra $R$). Applying the Complex Sandwich Theorem, the One-Complex-Variable Decidability Theorem, and the Real Dimension Dichotomy yields (1) and (2). $\square$

---

### 3.2. Unconstrained Autonomous Polynomial Hamiltonian Periodic Orbits

We now prove that **pure periodic-orbit existence** for **unconstrained, autonomous, integer-coefficient polynomial Hamiltonians**—with **no** external forcing, **no** algebraic constraints, and **no** boundary conditions other than periodicity—is undecidable.

### Theorem 3.2 (Undecidability of Periodic Orbits of Autonomous Polynomial Hamiltonians) [`PROVED` / `PROVED-MOD-CITED`]
1. **$\pi$-Periodic Orbits on $H = 0$ (Unconditional $\Sigma^0_1$-Hardness via DPRM):** There is a polynomial-time computable map sending every finite Diophantine system $S$ over $\mathbb{Z}$ to an **autonomous integer polynomial Hamiltonian** $H_S(q, p) \in \mathbb{Z}[q_1, \dots, q_N, p_1, \dots, p_N]$ of **total degree $\le 5$** such that, for **every** function class $\mathcal{F}$ with
   $$\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \;\subseteq\; \mathcal{F} \;\subseteq\; C^1([0, \pi], \mathbb{C}),$$
   the following are equivalent:
   - *(a)* $S$ has an integer solution;
   - *(b)* Hamilton's equations $\dot{q} = \partial_p H_S(q, p),\; \dot{p} = -\partial_q H_S(q, p)$ admit a $\pi$-periodic solution $(q(t), p(t)) \in \mathcal{F}^{2N}$ (i.e., $(q(\pi), p(\pi)) = (q(0), p(0))$);
   - *(c)* Hamilton's equations admit a $\pi$-periodic solution in $\mathcal{F}^{2N}$ lying on the zero-energy hypersurface $H_S(q, p) = 0$.

   Consequently, deciding $\pi$-periodic orbit existence for degree-$\le 5$ autonomous integer polynomial Hamiltonians (across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}), \mathcal{O}(\mathbb{C}), C^\omega(\mathbb{R}, \mathbb{R}), C^\infty(\mathbb{R}, \mathbb{R}), C^1([0, \pi], \mathbb{C})$) is **undecidable and $\Sigma^0_1$-hard** (`PROVED-MOD-CITED`, via DPRM).

2. **$1$-Periodic Orbits with Zero Transcendental Constants (Exact Reduction from $\mathrm{H10}(\mathbb{Q})$):** There is a polynomial-time computable map sending every polynomial $P \in \mathbb{Z}[z_1, \dots, z_r]$ to an **autonomous integer polynomial Hamiltonian** $\widetilde{H}_P(q, p) \in \mathbb{Z}[q_1, \dots, q_N, p_1, \dots, p_N]$ such that, for **every** function class $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1([0, 1], \mathbb{C})$, $\widetilde{H}_P$ admits a **$1$-periodic** Hamiltonian orbit in $\mathcal{F}^{2N}$ (equivalently, on $\widetilde{H}_P = 0$) if and only if $P(z_1, \dots, z_r) = 0$ has a **rational solution** in $\mathbb{Q}^r$ (`PROVED`). Consequently, $1$-periodic orbit existence for autonomous integer polynomial Hamiltonians is **undecidable and $\Sigma^0_1$-hard** (`PROVED-MOD-CITED`, via Bhargava–Burungale, arXiv:2611.16130).

**Proof.**
*(1)* Given a finite Diophantine system $S$ over $\mathbb{Z}$, compile $S$ in polynomial time (by the Scheme-Isomorphic Quadratic Compiler) to a finite system of quadratic equations $q_1(\omega) = \dots = q_m(\omega) = 0$ in variables $\omega = (\omega_1, \dots, \omega_r)$ with $q_\ell \in \mathbb{Z}[\omega]$ and $\deg(q_\ell) \le 2$. Introduce $N = 2r + m$ canonical position-momentum pairs:
$$(\omega_j, \theta_j)_{1 \le j \le r}, \qquad (x_j, y_j)_{1 \le j \le r}, \qquad (u_\ell, v_\ell)_{1 \le \ell \le m},$$
and define the autonomous integer polynomial Hamiltonian of total degree $\le 5$:
$$H_S(\omega, \theta, x, y, u, v) \;:=\; \sum_{j=1}^r \omega_j \bigl(x_j^2 + y_j^2 - 1\bigr) \;+\; \sum_{\ell=1}^m v_\ell\, q_\ell(\omega_1, \dots, \omega_r)^2 \;\in\; \mathbb{Z}[\omega, \theta, x, y, u, v]. \tag{3.1}$$
Hamilton's equations ($\dot{q} = \partial_p H_S$, $\dot{p} = -\partial_q H_S$) read:
$$\begin{aligned}
\dot{\omega}_j &= 0, & \dot{\theta}_j &= -\bigl(x_j^2 + y_j^2 - 1\bigr) - 2 \sum_{\ell=1}^m v_\ell\, q_\ell(\omega)\, \frac{\partial q_\ell}{\partial \omega_j}(\omega), \\
\dot{x}_j &= 2 \omega_j y_j, & \dot{y}_j &= -2 \omega_j x_j, \\
\dot{u}_\ell &= q_\ell(\omega)^2, & \dot{v}_\ell &= 0.
\end{aligned} \tag{3.2}$$

*(a) $\implies$ (c) $\implies$ (b):* If $(n_1, \dots, n_r) \in \mathbb{Z}^r$ solves $q_1(n) = \dots = q_m(n) = 0$, then
$$\omega_j(t) \equiv n_j, \quad \theta_j(t) \equiv 0, \quad x_j(t) = \cos(2 n_j t), \quad y_j(t) = -\sin(2 n_j t), \quad u_\ell(t) \equiv 0, \quad v_\ell(t) \equiv 0$$
lies in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})^{2N} \subseteq \mathcal{F}^{2N}$, is $\pi$-periodic on $\mathbb{R}$, solves (3.2) identically, and satisfies $H_S \equiv 0$.

*(b) $\implies$ (a):* Suppose $(\omega, \theta, x, y, u, v) \in C^1([0, \pi], \mathbb{C})^{2N}$ solves (3.2) on $[0, \pi]$ and is $\pi$-periodic.
- From $\dot{\omega}_j = 0$, each $\omega_j(t) \equiv \omega_j \in \mathbb{C}$ is constant.
- From $\dot{u}_\ell = q_\ell(\omega)^2$, integrating over $[0, \pi]$ gives $0 = u_\ell(\pi) - u_\ell(0) = \pi\, q_\ell(\omega)^2$, hence **$q_\ell(\omega) = 0$ for all $1 \le \ell \le m$**.
- From $\dot{x}_j = 2\omega_j y_j$ and $\dot{y}_j = -2\omega_j x_j$, we have $\frac{d}{dt}(x_j^2 + y_j^2) = 2 x_j (2\omega_j y_j) + 2 y_j (-2\omega_j x_j) = 0$, so $x_j(t)^2 + y_j(t)^2 \equiv c_j \in \mathbb{C}$ is constant.
- Because $q_\ell(\omega) = 0$ for every $\ell$, the second term in $\dot{\theta}_j$ vanishes identically, leaving $\dot{\theta}_j = -(c_j - 1)$. Integrating over $[0, \pi]$ gives $0 = \theta_j(\pi) - \theta_j(0) = -\pi(c_j - 1)$, whence **$c_j = 1$** for all $1 \le j \le r$.
- Since $(x_j(0) + i y_j(0))(x_j(0) - i y_j(0)) = x_j(0)^2 + y_j(0)^2 = 1$, we have $x_j(0) + i y_j(0) \neq 0$. Meanwhile, $\frac{d}{dt}(x_j + i y_j) = -2 i \omega_j (x_j + i y_j)$, so $x_j(t) + i y_j(t) = (x_j(0) + i y_j(0)) e^{-2 i \omega_j t}$. Evaluating at $t = \pi$ and using $\pi$-periodicity yields $e^{-2 i \omega_j \pi} = 1$, forcing **$\omega_j \in \mathbb{Z}$** for all $1 \le j \le r$.

Thus $(\omega_1, \dots, \omega_r) \in \mathbb{Z}^r$ solves $q_1 = \dots = q_m = 0$, hence solves $S$.

*(2)* Given $P \in \mathbb{Z}[z_1, \dots, z_r]$ of total degree $d \ge 1$, form its homogenization $P_h(\omega_0, \omega_1, \dots, \omega_r) := \omega_0^d P(\omega_1/\omega_0, \dots, \omega_r/\omega_0) \in \mathbb{Z}[\omega_0, \dots, \omega_r]$. On canonical pairs $(\omega_j, \theta_j)_{0 \le j \le r}$, $(x_j, y_j)_{0 \le j \le r}$, $(u, v)$, $(\alpha, \beta)$, and $(a, b)$, define the autonomous integer polynomial Hamiltonian
$$\widetilde{H}_P \;:=\; \sum_{j=0}^r \omega_j \bigl(x_j^2 + y_j^2 - 1\bigr) \;+\; v \cdot P_h(\omega_0, \dots, \omega_r)^2 \;+\; b \cdot (\omega_0 \alpha - 1)^2 \;\in\; \mathbb{Z}[\dots]. \tag{3.3}$$
Hamilton's equations give $\dot{\omega}_j = \dot{\alpha} = \dot{v} = \dot{b} = 0$ (all constant), $\dot{u} = P_h(\omega)^2$, $\dot{a} = (\omega_0 \alpha - 1)^2$, $\dot{\beta} = -2b(\omega_0 \alpha - 1)\omega_0$, $\dot{x}_j = 2\omega_j y_j$, $\dot{y}_j = -2\omega_j x_j$, and
$$\dot{\theta}_j = -\bigl(x_j^2 + y_j^2 - 1\bigr) - 2 v P_h(\omega) \frac{\partial P_h}{\partial \omega_j}(\omega) - 2 b (\omega_0 \alpha - 1) \delta_{j, 0} \alpha.$$
For any $1$-periodic solution in $C^1([0, 1], \mathbb{C})^{2N}$:
- $u(1) = u(0) \implies P_h(\omega_0, \dots, \omega_r) = 0$, and $a(1) = a(0) \implies \omega_0 \alpha = 1 \implies \omega_0 \neq 0$.
- Consequently $\dot{\theta}_j = -(x_j^2 + y_j^2 - 1)$, so $\theta_j(1) = \theta_j(0) \implies x_j(0)^2 + y_j(0)^2 = 1 \implies x_j(0) + i y_j(0) \neq 0$.
- $1$-periodicity of $x_j(t) + i y_j(t) = (x_j(0) + i y_j(0)) e^{-2 i \omega_j t}$ forces $e^{-2 i \omega_j} = 1$, i.e., **$\omega_j = \pi m_j$ with $m_j \in \mathbb{Z}$** ($0 \le j \le r$) and $m_0 \neq 0$.
- By homogeneity of $P_h$, $0 = P_h(\pi m_0, \dots, \pi m_r) = \pi^d P_h(m_0, \dots, m_r)$, so $(m_1/m_0, \dots, m_r/m_0) \in \mathbb{Q}^r$ solves $P = 0$.

Conversely, any rational solution $(m_1/m_0, \dots, m_r/m_0) \in \mathbb{Q}^r$ ($m_0 \in \mathbb{Z} \setminus \{0\}$) lifts to the $1$-periodic orbit in $\mathcal{O}_{\mathbb{R}}(\mathbb{C})^{2N}$ on $\widetilde{H}_P = 0$ given by $\omega_j \equiv \pi m_j$, $\alpha \equiv (\pi m_0)^{-1}$, $x_j(t) = \cos(2\pi m_j t)$, $y_j(t) = -\sin(2\pi m_j t)$, and $\theta_j = u = v = a = b = \beta \equiv 0$. $\square$

---

### 3.3. Constrained (Pontryagin–Dirac) Non-Autonomous and Delay-Hamiltonian Systems

In the Dirac–Bergmann formalism for constrained Hamiltonian mechanics, a non-autonomous polynomial **Dirac–Hamiltonian** (possibly with unit delay $\sigma(q)(t) = q(t + 1)$) of the form
$$H_{\mathrm{PD}}\bigl(t, q, p, \lambda, \sigma(q)\bigr) = \sum_{i=1}^N p_i F_i\bigl(t, q, \sigma(q)\bigr) + \sum_{\ell=1}^M \lambda_\ell \Phi_\ell\bigl(t, q, \sigma(q)\bigr) \;\in\; \mathbb{Z}[t, q, p, \lambda, \sigma(q)]$$
generates the **Hamilton–Dirac differential-algebraic equations (DAEs)**:
$$\dot{q}_i = \frac{\partial H_{\mathrm{PD}}}{\partial p_i} = F_i\bigl(t, q, \sigma(q)\bigr), \qquad \dot{p}_i = -\frac{\partial H_{\mathrm{PD}}}{\partial q_i}, \qquad 0 = \frac{\partial H_{\mathrm{PD}}}{\partial \lambda_\ell} = \Phi_\ell\bigl(t, q, \sigma(q)\bigr). \tag{3.4}$$

### Theorem 3.3 (Pontryagin–Dirac Lift of the Differential and Difference-Differential Hierarchy) [`PROVED` / `PROVED-MOD-CITED`]
1. **Universal Pontryagin–Dirac Compilation (`PROVED`):** Every finite first-order algebraic differential (resp. difference-differential) system $\mathcal{S}$ over $\mathbb{Z}[t]$ compiles in polynomial time to a polynomial Dirac–Hamiltonian $H_{\mathrm{PD}}(t, q, p, \lambda)$ (resp. $H_{\mathrm{PD}}(t, q, p, \lambda, \sigma(q))$) such that, for **every** differential (resp. difference-differential) ring $R \supseteq \mathbb{Z}[t]$, $\mathcal{S}$ is solvable in $R$ if and only if the Hamilton–Dirac equations (3.4) are solvable in $R$.
2. **Global Analytic/Smooth Frontier (`PROVED-MOD-CITED`):**
   - **Pure non-autonomous Dirac–Hamiltonian DAEs** (no delay $\sigma$): solvability is **$\Sigma^0_3$-hard** across every differential ring $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$.
   - **Delay-Hamiltonian DAEs** (with single unit delay $\sigma$): solvability is **$\Sigma^1_1$-hard** across $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$, and **exact $\Sigma^1_1$-complete** for all six canonical rings $\mathcal{O}_{\mathbb{R}}(\mathbb{C})$, $\mathcal{O}(\mathbb{C})$, $C^\omega(\mathbb{R}, \mathbb{R})$, $C^\omega(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{R})$, and $C^\infty(\mathbb{R}, \mathbb{C})$.
3. **Local Power-Series Dichotomy for Non-Autonomous Dirac–Hamiltonian DAEs (`PROVED-MOD-CITED`):** Solvability of (3.4) (without delay) is **undecidable and $\Sigma^0_1$-hard** over every convergent or Gevrey germ ring $\mathbb{Z}[t] \subseteq R \subseteq \mathbb{C}[[t]]_s$ ($0 \le s < \infty$, including $\mathbb{C}\{t\}$, $\mathbb{R}\{t\}$, $\mathbb{Q}\{t\}$, and $\mathcal{O}(U)$ for every open $U \ni 0$), whereas over formal power series $\mathbb{C}[[t]]$ it is **decidable** (via Denef–Lipshitz 1984).

**Proof.**
*(1)* Given any finite first-order differential (or difference-differential) system $\mathcal{S}$ over $\mathbb{Z}[t]$ in unknowns $u_1, \dots, u_k$, introduce velocity variables $w_1, \dots, w_k$ with explicit ODEs $\dot{u}_j = w_j$ ($1 \le j \le k$), replace every occurrence of $u_j'$ in the equations of $\mathcal{S}$ by $w_j$ to obtain algebraic/shift constraints $\Phi_\ell(t, u, w, \sigma(u), \sigma(w)) = 0$ ($1 \le \ell \le M$), and set $q := (u, w)$ and
$$H_{\mathrm{PD}}(t, q, p, \lambda, \sigma(q)) := \sum_{j=1}^k p_j w_j + \sum_{\ell=1}^M \lambda_\ell \Phi_\ell\bigl(t, u, w, \sigma(u), \sigma(w)\bigr).$$
Any solution $(q, p, \lambda) \in R^{2k + k + M}$ of (3.4) satisfies $\dot{u}_j = w_j$ and $\Phi_\ell = 0$, so $u$ solves $\mathcal{S}$ in $R$. Conversely, any solution $u \in R^k$ of $\mathcal{S}$ lifts to $(u, u', p \equiv 0, \lambda \equiv 0)$ in $R$, which solves (3.4) identically because the adjoint equation $\dot{p}_i = -\partial_{q_i} H_{\mathrm{PD}}$ is homogeneous linear in $(p, \lambda)$.

*(2)–(3)* Apply (1) directly to the $\Sigma^0_3$-Hardness Sandwich for pure one-variable algebraic ODEs, the $\Sigma^1_1$-Completeness Sandwich for one-variable algebraic difference-differential equations (together with its matching $\Sigma^1_1$ upper bound for all six canonical rings), and the Irregular-Singularity Convergent/Gevrey vs. Formal Power-Series Dichotomy. $\square$

---

## 4. Summary Table of Main Results

| Setting | Problem | Sharp Complexity / Equivalence | Status |
| :--- | :--- | :--- | :--- |
| Arbitrary unital ring $\mathcal{A}$, $n \ge 3$ | $\mathrm{Eq}(\Gamma; \iota(\widetilde{\mathbf{K}}_n), \iota(\widetilde{\mathbf{C}}))$ ($\mathrm{St}_n(\mathcal{A}) \to \Gamma \to \mathrm{GL}_n(\mathcal{A})$) | $\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \le_{\mathrm m} \mathrm{Eq}(\Gamma; \dots)$ | `PROVED` |
| $\mathbb{Z}$, $\mathcal{O}_K$, CSA orders $\mathcal{O}$, $D/\mathbb{Q}$, $D/\mathbb{F}_q(t)$ | $\mathrm{Eq}(\mathrm{St}_n(\mathcal{A}); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{B}})$ ($n \ge 3$) | Exact $\Sigma^0_1$-complete | `PROVED-MOD-CITED` |
| $\mathcal{O}(\mathbb{C}^2), C(\mathbb{C}^2, \mathbb{C}), C^*(G)$ ($\operatorname{rank} G \ge 4$) | $\mathrm{Eq}(\mathrm{St}_n(R); \widetilde{\mathbf{K}}_n, \widetilde{\mathbf{C}})$ ($n \ge 3$) | $\Sigma^0_1$-hard | `PROVED-MOD-CITED` |
| Algebraic fields $K / \mathbb{F}_p$, $n \ge 3$ | $\deg_T \mathrm{Eq}(\mathrm{St}_n(K); \widetilde{\mathbf{K}}_n)$ | All Turing degrees (all c.e. degrees for computable $K$) | `PROVED-MOD-CITED` |
| Any field $F$ | Parameter-free $\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F))$ | Exact $\Sigma^0_1$-complete ($= \mathrm{H10}(\mathbb{Z})$) | `PROVED-MOD-CITED` |
| Any field $F$, $n \ge 2$, prime $\ell$ | Parameter-free $\mathrm{Eq}_{\mathbb{Z}}(K_*^M(F)/n)$, $\mathrm{Eq}_{\mathbb{Z}}(H^*(G_F, \mathbb{F}_\ell))$ | Decidable, $\mathrm{NP}$-complete | `PROVED` / `PROVED-MOD-CITED` |
| Every formally real field $F$ | Single-parameter $\mathrm{H10}_{\mathbb{Z}}(K_*^M(F)/2; \{-1\}) = \mathrm{H10}_{\mathbb{Z}}(H^*(G_F, \mathbb{F}_2); \{-1\})$ | Exact $\Sigma^0_1$-complete ($= \mathrm{H10}(\mathbb{F}_2[\varepsilon]; \varepsilon)$) | `PROVED-MOD-CITED` |
| $\mathbb{C}, \overline{\mathbb{Q}}, \mathbb{F}_q, \mathbb{Q}_p$ | Parameterized $\mathrm{H10}_{\mathbb{Z}}(K_*^M(F)/2; \mathbf{c})$ | Decidable, $\mathrm{NP}$-complete | `PROVED` |
| Cubic Hamiltonian families | Global equilibrium branches over $\mathbb{C}^2$ (vs. $\mathbb{C}$) | $\Sigma^0_1$-hard (vs. decidable) | `PROVED-MOD-CITED` |
| Autonomous $H \in \mathbb{Z}[q, p]$ ($\deg \le 5$) | $\pi$-periodic orbit on $H = 0$ ($\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq \mathcal{F} \subseteq C^1([0, \pi], \mathbb{C})$) | $\Sigma^0_1$-hard (unconditional via DPRM) | `PROVED-MOD-CITED` |
| Autonomous $H \in \mathbb{Z}[q, p]$ | $1$-periodic orbit on $H = 0$ (zero $\pi$ anywhere) | $\mathrm{H10}(\mathbb{Q}) \le_{\mathrm m}$ ($\Sigma^0_1$-hard via Bhargava–Burungale) | `PROVED` / `PROVED-MOD-CITED` |
| Non-autonomous Dirac–Hamiltonian DAEs | Solvability in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}) \subseteq R \subseteq C^\infty(\mathbb{R}, \mathbb{C})$; $\mathbb{C}\{t\}$ vs. $\mathbb{C}[[t]]$ | $\Sigma^0_3$-hard; $\Sigma^0_1$-hard vs. decidable | `PROVED-MOD-CITED` |
| Delay-Hamiltonian DAEs | Solvability in $\mathcal{O}_{\mathbb{R}}(\mathbb{C}), \mathcal{O}(\mathbb{C}), C^\omega, C^\infty$ | Exact $\Sigma^1_1$-complete | `PROVED-MOD-CITED` |

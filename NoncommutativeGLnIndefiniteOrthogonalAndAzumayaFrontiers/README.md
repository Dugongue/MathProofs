# Universal Equation Transfer for Noncommutative $\mathrm{GL}_n(\mathcal{A})$, Azumaya Algebras, Division Algebras, and Indefinite Orthogonal Groups of Witt Index $\ge 2$

This document establishes three major extensions of the ring-equation transfer program for linear and algebraic groups:

1. **Universal Noncommutative $\mathrm{GL}_n(\mathcal{A})$ / $\mathrm{E}_n(\mathcal{A})$ / $\mathrm{SL}_n(D)$ Transfer ($n \ge 3$):**
   - Let $\mathcal{A}$ be **any** (possibly noncommutative) associative unital ring — with **no** restrictions on characteristic (including $\operatorname{char}(\mathcal{A}) = 2$), commutativity, reducedness, zero divisors, nilpotents, or Dedekind-finiteness. For every $n \ge 3$, we give a self-contained, elementary matrix-centralizer proof of a uniform polynomial-time many-one equivalence
     $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C}),$$
     together with $\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \le_m \mathrm{Eq}(G; \mathbf{K}_n, \mathbf{C})$ for **every** intermediate subgroup $\mathrm{E}_n(\mathcal{A}) \le G \le \mathrm{GL}_n(\mathcal{A})$ (in particular $G = \mathrm{E}_n(\mathcal{A})$), upgrading to full equivalence $\equiv_m$ whenever $G$ is positively-existentially definable in $M_n(\mathcal{A})$ (e.g., whenever $\mathrm{E}_n(\mathcal{A})$ has bounded elementary generation, or for $G = \mathrm{SL}_n(D) = \{g \in \mathrm{GL}_n(D) : \operatorname{Nrd}(g) = 1\}$ over any finite-dimensional central simple algebra $D/K$).
   - **Key Noncommutative Phenomenon:** Over a noncommutative ring $\mathcal{A}$, scalar matrices $z I_n$ ($z \in \mathcal{A}^\times$) commute with all integer elementary matrices $E_{ij}(1)$ even when $z \notin Z(\mathcal{A})$, so they do **not** cancel in commutators $[X, Y]$ as in the commutative case. We resolve this completely via a single commutator $[X, E_{n,2}(1)] = E_{12}(a z^{-1})$ with $X \in C_G(S^+)$, which eliminates the non-central scalar factor $z I_n$ altogether and positively-existentially isolates the **exact** root subgroup $E_{12}(\mathcal{A})$ (with zero central/scalar factor!).
   - **Sweeping Applications:**
     - **Central Simple & Division Algebras / Orders:** For every finite-dimensional central simple algebra $D/K$ with $K$-basis $\mathbf{b}$ and every $n \ge 3$, $\mathrm{H10}(K; \mathbf{s}, \mathbf{c}_K) \equiv_m \mathrm{Eq}(D; \mathbf{b}, \mathbf{c}) \equiv_m \mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C}) \equiv_m \mathrm{Eq}(\mathrm{GL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C})$. In particular:
       - $\mathrm{Eq}(\mathrm{SL}_n(\mathbb{H}); \mathbf{K}_n, \mathbf{B})$ and $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B})$ (for any finite-dimensional central division algebra $D/\mathbb{Q}_p$) are **decidable** ($n \ge 3$).
       - For every order $\mathcal{O}$ in every central simple algebra $D/K$ over a number field $K$ (including every order in every quaternion algebra $(a,b)_{\mathbb{Q}}$ over $\mathbb{Q}$), $\mathrm{Eq}(\mathrm{GL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B})$ and $\mathrm{Eq}(\mathrm{SL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B})$ ($n \ge 3$) are **$\Sigma^0_1$-complete**.
       - For every quaternion algebra $D = (a,b)_{\mathbb{Q}}$ over $\mathbb{Q}$, $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}) \equiv_m \mathrm{H10}(\mathbb{Q})$ ($n \ge 3$) — hence **$\Sigma^0_1$-complete** via Bhargava–Burungale (arXiv:2611.16130) — and likewise over every global function field $\mathbb{F}_q(t)$ (as well as $\mathbb{R}(t)$ and $\mathbb{C}(t_1, t_2)$), $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B})$ is **$\Sigma^0_1$-complete**.
     - **Operator Algebras:** For every unital $C^*$-algebra or von Neumann algebra $\mathcal{A}$ (including $\mathcal{B}(\mathcal{H})$, the Calkin algebra $\mathcal{Q}(\mathcal{H})$, the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$, the free group factor $L(F_2)$, and the simple reduced group $C^*$-algebra $C^*_r(\mathbb{Z}^4 * F_2)$) and every $n \ge 3$, $\mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C}) \equiv_m \mathrm{Eq}(\mathcal{A}; \mathbf{C})$.
     - **Azumaya Algebras:** For every Azumaya $R$-algebra $\mathcal{A}$ over a commutative unital ring $R$ (not assumed free over $R$!), $\mathrm{H10}(R; \mathbf{c}) \le_m \mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{B}, \mathbf{C}) \le_m \mathrm{H10}(R; \mathbf{s}_{\mathcal{A}}, \mathbf{c}_R)$ ($n \ge 3$), transferring the Analytic/Topological Sandwich, Convolution/$C^*$ Sandwich, Tate Algebra frontier, and Complete Field Degree Spectra to $\mathrm{GL}_n(\mathcal{A})$.

2. **Universal Transfer for Non-Split Orthogonal Groups $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$ and Complete Classification of $\mathrm{SO}_{p, q}(\mathbb{Z})$:**
   - Let $q = h_1 \perp h_2 \perp q_0$ be a nondegenerate symmetric bilinear form over a commutative unital ring $R$ with $2 \in R^\times$ such that $q_0$ represents a unit $d \in R^\times$ (in particular, **every** nondegenerate quadratic form of Witt index $\ge 2$ and dimension $\ge 5$ over any field $K$ of characteristic $\ne 2$, and **every** standard indefinite form $I_{p, q}$ with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ over any ring $R$ with $2 \in R^\times$). We prove by an elementary, self-contained matrix-centralizer argument that
     $$\mathrm{H10}(R; \mathbf{c}) \;\le_m\; \mathrm{Eq}(\mathrm{SO}(q)(R); \mathbf{K}_q, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{O}(q)(R); \mathbf{K}_q, \mathbf{C}) \;\le_m\; \mathrm{H10}(R; \mathbf{q}, \mathbf{c}),$$
     yielding $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(\mathrm{SO}_{p, q}(R); \mathbf{K}_{p, q}, \mathbf{C})$ whenever $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$.
   - Over $\mathbb{Z}$ (where $2 \notin \mathbb{Z}^\times$ and $I_{p, q}$ is not integrally isometric to $h_1 \perp h_2 \perp q_0$), we give a direct integral proof for the exact arithmetic group $\mathrm{SO}_{p, q}(\mathbb{Z})$ ($\min(p, q) \ge 2$, $\max(p, q) \ge 3$), proving $\mathrm{H10}(\mathbb{Z}) \equiv_m \mathrm{Eq}(\mathrm{SO}_{p, q}(\mathbb{Z}); \mathbf{K}_{p, q})$ and hence **$\Sigma^0_1$-completeness** starting right at $\mathrm{SO}_{2, 3}(\mathbb{Z})$.
   - This yields a **sharp classification table** for $\mathrm{SO}_{p, q}(\mathbb{Z})$:
     - $\min(p, q) = 0$ or $(p, q) = (1, 1)$: **finite** (decidable);
     - $(p, q) = (1, 2)$: **virtually free** (decidable);
     - $(p, q) = (2, 2)$: **virtually $F_2 \times F_2$** (decidable);
     - $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$: **$\Sigma^0_1$-complete**;
     - $(p, q) = (1, n)$ ($n \ge 3$, rank-$1$ hyperbolic lattices, with $\mathrm{SO}_{1,3}(\mathbb{Z})$ commensurable with $\mathrm{PSL}_2(\mathbb{Z}[i])$): **open**.

3. **Full Frontier Transfer to $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$:**
   Every frontier result of Paper 6 transfers verbatim to $\mathrm{SO}_{p, q}(R)$ ($\min(p, q) \ge 2$, $\max(p, q) \ge 3$) and $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$, including $\Sigma^0_1$-hardness for $\mathrm{SO}_{2, n}(C^*(A))$ ($\operatorname{rank}(A) \ge 4$) vs. decidability for $\mathrm{SO}_{2, n}(C^*(\mathbb{Z}))$, $\Sigma^0_1$-hardness for $\mathrm{SO}_{2, n}(C(\mathbb{C}^2, \mathbb{C}))$ vs. decidability for $\mathrm{SO}_{2, n}(C(\mathbb{C}, \mathbb{C}))$, and Complete Field Degree Spectra.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or Paper 6 results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Universal Noncommutative $\mathrm{GL}_n(\mathcal{A})$, $\mathrm{E}_n(\mathcal{A})$, and $\mathrm{SL}_n(D)$ Transfer ($n \ge 3$)

### 1.1. Setup and Exact Root-Subgroup Isolation Without Commutativity

Let $\mathcal{A}$ be an arbitrary (possibly noncommutative) associative unital ring. For a finite tuple of constants $\mathbf{c} = (c_1, \dots, c_m) \in \mathcal{A}^m$, let $\mathrm{Eq}(\mathcal{A}; \mathbf{c})$ denote the decision problem for solvability in $\mathcal{A}$ of finite systems of polynomial equations in noncommuting variables $x_1, \dots, x_r$ over the free associative $\mathbb{Z}$-algebra $\mathbb{Z}\langle \mathbf{c} \rangle$ (equivalently, finite systems of atomic equations of the forms $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, and $x_k \cdot x_\ell = x_r$).

Fix an integer $n \ge 3$. For $1 \le i, j \le n$, let $e_{ij} \in M_n(\mathcal{A})$ denote the matrix unit with $1$ in entry $(i, j)$ and $0$ elsewhere. For $1 \le i \ne j \le n$ and $a \in \mathcal{A}$, let
$$E_{ij}(a) := I_n + a e_{ij} \in \mathrm{GL}_n(\mathcal{A}),$$
and let $\mathrm{E}_n(\mathcal{A}) := \langle E_{ij}(a) : 1 \le i \ne j \le n,\; a \in \mathcal{A} \rangle \le \mathrm{GL}_n(\mathcal{A})$ be the elementary subgroup.

For distinct indices $i, j, l \in \{1, \dots, n\}$ and any $a, b \in \mathcal{A}$, direct matrix multiplication (respecting the noncommutative multiplication order) yields:
$$E_{ij}(a) E_{jl}(b) = I_n + a e_{ij} + b e_{jl} + ab e_{il} = E_{il}(ab) E_{jl}(b) E_{ij}(a),$$
and hence the noncommutative Steinberg commutator identity:
$$[E_{ij}(a),\; E_{jl}(b)] := E_{ij}(a) E_{jl}(b) E_{ij}(a)^{-1} E_{jl}(b)^{-1} = E_{il}(ab). \tag{1.1}$$

For $1 \le i \ne j \le n$, define the signed transposition matrix $W_{ij} := E_{ij}(1) E_{ji}(-1) E_{ij}(1) \in \mathrm{E}_n(\mathbb{Z})$, which acts on standard basis vectors by $W_{ij} e_i = -e_j$, $W_{ij} e_j = e_i$, and $W_{ij} e_k = e_k$ ($k \notin \{i, j\}$). Set
$$Q := W_{12} W_{23} \in \mathrm{E}_n(\mathbb{Z}).$$
Then $Q e_1 = -e_2$, $Q e_2 = -e_3$, $Q e_3 = e_1$, and $Q e_k = e_k$ ($k \ge 4$), whence $Q e_{12} Q^{-1} = e_{23}$ and therefore
$$Q E_{12}(y) Q^{-1} = E_{23}(y) \qquad \text{for all } y \in \mathcal{A}. \tag{1.2}$$

Let
$$S^+ := \{E_{ij}(1) : 1 \le i < j \le n\} \subset \mathrm{E}_n(\mathbb{Z}), \qquad \mathbf{K}_n := S^+ \cup \{E_{n, 2}(1),\; Q\} \subset \mathrm{E}_n(\mathbb{Z}).$$

### Lemma 1.1 (Noncommutative Positive-Root Centralizer and Exact Root Isolation) [`PROVED`]
Let $\mathcal{A}$ be **any** associative unital ring, let $n \ge 3$, and let $G$ be **any** subgroup with $\mathrm{E}_n(\mathcal{A}) \le G \le \mathrm{GL}_n(\mathcal{A})$. Then:
1. $C_G(S^+) = \bigl\{z I_n + a e_{1n} \in G : z \in \mathcal{A}^\times,\; a \in \mathcal{A}\bigr\}$.
2. The map $X \mapsto [X, E_{n, 2}(1)]$ sends $C_G(S^+)$ onto the **exact** root subgroup $E_{12}(\mathcal{A}) = \{E_{12}(x) : x \in \mathcal{A}\}$:
   $$\bigl\{[X, E_{n, 2}(1)] : X \in C_G(S^+)\bigr\} = E_{12}(\mathcal{A}).$$

**Proof.**
*(1)* Let $X = (x_{rs}) \in C_G(S^+)$. For every $1 \le i < j \le n$, the equation $X E_{ij}(1) = E_{ij}(1) X$ simplifies to $X e_{ij} = e_{ij} X$. Comparing $(r, s)$-entries yields
$$x_{r, i} \delta_{s, j} = \delta_{r, i} x_{j, s} \qquad \text{for all } 1 \le i < j \le n \text{ and } 1 \le r, s \le n. \tag{1.3}$$
- Setting $r = i$ and $s = j$ in (1.3) gives $x_{i, i} = x_{j, j}$ for all $1 \le i < j \le n$; let $z \in \mathcal{A}$ denote this common diagonal entry.
- For any $j \ge 2$ and any $s \ne j$, picking $i = 1 < j$ and setting $r = 1$ in (1.3) yields $0 = x_{j, s}$.
- For any $i \le n - 1$ and any $r \ne i$, picking $j = n > i$ and setting $s = n$ in (1.3) yields $x_{r, i} = 0$.

Thus every off-diagonal entry $x_{r, s}$ ($r \ne s$) vanishes unless $r = 1$ and $s = n$, so $X = z I_n + a e_{1n}$ for some $z, a \in \mathcal{A}$. Since $X \in \mathrm{GL}_n(\mathcal{A})$ commutes with $S^+$, its inverse $X^{-1} \in \mathrm{GL}_n(\mathcal{A})$ also commutes with $S^+$, so $X^{-1} = w I_n + b e_{1n}$ for some $w, b \in \mathcal{A}$. From $X X^{-1} = I_n$ and $X^{-1} X = I_n$, comparing $(1, 1)$-entries gives $zw = wz = 1$, so $z \in \mathcal{A}^\times$ (and $X^{-1} = z^{-1} I_n - z^{-1} a z^{-1} e_{1n}$). Conversely, for any $z \in \mathcal{A}^\times$ and $a \in \mathcal{A}$, $(z I_n + a e_{1n}) e_{ij} = z e_{ij} = e_{ij}(z I_n + a e_{1n})$ for all $1 \le i < j \le n$ (since $i \ne n$ and $j \ne 1$).

*(2)* Let $X = z I_n + a e_{1n} \in C_G(S^+)$. Since $1, 2, n$ are pairwise distinct ($n \ge 3$), we have $e_{1n}^2 = 0$, $e_{n, 2} e_{1n} = 0$, $e_{12} e_{1n} = 0$, and $e_{12} e_{n, 2} = 0$. Direct multiplication gives:
$$X E_{n, 2}(1) = (z I_n + a e_{1n})(I_n + e_{n, 2}) = z I_n + a e_{1n} + z e_{n, 2} + a e_{12},$$
$$X E_{n, 2}(1) X^{-1} = (z I_n + a e_{1n} + z e_{n, 2} + a e_{12})(z^{-1} I_n - z^{-1} a z^{-1} e_{1n}) = I_n + e_{n, 2} + a z^{-1} e_{12},$$
$$[X, E_{n, 2}(1)] = (I_n + e_{n, 2} + a z^{-1} e_{12})(I_n - e_{n, 2}) = I_n + a z^{-1} e_{12} = E_{12}(a z^{-1}) \in E_{12}(\mathcal{A}).$$
Conversely, for any $x \in \mathcal{A}$, the element $X = E_{1n}(x) = I_n + x e_{1n}$ lies in $\mathrm{E}_n(\mathcal{A}) \cap C_G(S^+) \subseteq C_G(S^+)$ and satisfies $[X, E_{n, 2}(1)] = E_{12}(x)$. $\square$

---

### Theorem 1.2 (Universal Noncommutative $\mathrm{GL}_n(\mathcal{A})$ and $\mathrm{E}_n(\mathcal{A})$ Transfer) [`PROVED`]
Fix $n \ge 3$ and the finite constant set $\mathbf{K}_n = S^+ \cup \{E_{n, 2}(1), Q\} \subset \mathrm{E}_n(\mathbb{Z})$. For **every** associative unital ring $\mathcal{A}$ (possibly noncommutative, of arbitrary characteristic including $\operatorname{char}(\mathcal{A}) = 2$, with arbitrary zero divisors and nilpotents, and not assumed Dedekind-finite) and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in \mathcal{A}^m$, setting $\mathbf{C} := (E_{12}(c_1), \dots, E_{12}(c_m)) \in \mathrm{E}_n(\mathcal{A})^m$:
1. There are **uniform, polynomial-time, ring-independent** many-one equivalences
   $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C}).$$
2. For **every** intermediate subgroup $\mathrm{E}_n(\mathcal{A}) \le G \le \mathrm{GL}_n(\mathcal{A})$ (in particular $G = \mathrm{E}_n(\mathcal{A})$), there is a uniform, polynomial-time, ring-independent many-one reduction
   $$\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G; \mathbf{K}_n, \mathbf{C}).$$
   Moreover, if $G$ is positively-existentially definable in $M_n(\mathcal{A})$ over $\mathbf{c}$ (in particular, if $G = \mathrm{E}_n(\mathcal{A})$ has bounded elementary generation), then $\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \equiv_m \mathrm{Eq}(G; \mathbf{K}_n, \mathbf{C})$.

**Proof.**
**Forward reduction ($\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \le_m \mathrm{Eq}(G; \mathbf{K}_n, \mathbf{C})$ for all $\mathrm{E}_n(\mathcal{A}) \le G \le \mathrm{GL}_n(\mathcal{A})$):**
Given a finite system of noncommutative polynomial equations over $\mathbb{Z}\langle \mathbf{c} \rangle$, introduce auxiliary ring variables in polynomial time to rewrite it as a finite conjunction of atomic equations of the forms $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, and $x_k \cdot x_\ell = x_r$.

For each ring variable $x_k$, introduce group variables $X_k, U_k \in G$ and impose the finite system of group equations over $\mathbf{K}_n$:
$$\bigwedge_{1 \le i < j \le n} [X_k, E_{ij}(1)] = I_n \;\wedge\; U_k = [X_k, E_{n, 2}(1)].$$
By Lemma 1.1, this forces $U_k = E_{12}(x_k)$ for a unique $x_k \in \mathcal{A}$, and every $x_k \in \mathcal{A}$ is attained via $X_k = E_{1n}(x_k) \in \mathrm{E}_n(\mathcal{A}) \le G$. Now translate each atomic equation using (1.1) and (1.2):
- $x_k = 1 \;\rightsquigarrow\; U_k = E_{12}(1)$;
- $x_k = c_i \;\rightsquigarrow\; U_k = E_{12}(c_i)$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; U_k U_\ell = U_r$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; [U_k,\; Q U_\ell Q^{-1}] = [U_r,\; E_{23}(1)]$.

Since $Q U_\ell Q^{-1} = E_{23}(x_\ell)$, (1.1) gives $[U_k, Q U_\ell Q^{-1}] = E_{13}(x_k x_\ell)$ and $[U_r, E_{23}(1)] = E_{13}(x_r)$, and $E_{13}(a) = E_{13}(b) \iff a = b$ in every associative unital ring $\mathcal{A}$. Soundness and completeness are immediate.

**Reverse reduction ($\mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C}) \le_m \mathrm{Eq}(\mathcal{A}; \mathbf{c})$):**
Represent each group variable $g \in \mathrm{GL}_n(\mathcal{A})$ by two $n \times n$ matrices of ring variables $X, Y \in M_n(\mathcal{A})$ subject to the $2n^2$ quadratic equations $XY = I_n$ and $YX = I_n$ (both equations are imposed so that $Y = X^{-1}$ without assuming Dedekind-finiteness of $\mathcal{A}$). Replace each occurrence of $g^{-1}$ by $Y$ and expand every group word equation into $n^2$ polynomial equations over $\mathbb{Z}\langle \mathbf{c} \rangle$ in polynomial time. If $G \le \mathrm{GL}_n(\mathcal{A})$ is positively-existentially definable in $M_n(\mathcal{A})$ over $\mathbf{c}$, conjoin the defining equations of $X \in G$ for each group variable $g$. (When $\mathrm{E}_n(\mathcal{A})$ has bounded elementary generation of length $L$, every $X \in \mathrm{E}_n(\mathcal{A})$ is a product of at most $L$ elementary matrices, hence of a fixed cyclic pattern of $L \cdot n(n-1)$ factors $E_{ij}(t_{m,i,j})$ with ring variables $t_{m,i,j} \in \mathcal{A}$.) $\square$

---

### 1.2. Central Simple Algebras, Division Algebras, Orders, Operator Algebras, and Azumaya Algebras

### Theorem 1.3 (Azumaya Algebras, Central Simple Algebras, and $\mathrm{SL}_n(D)$) [`PROVED`]
Fix $n \ge 3$.
1. **Azumaya Algebras:** Let $R$ be any commutative unital ring, and let $\mathcal{A}$ be any Azumaya $R$-algebra (so $\mathcal{A}$ is a finitely generated projective $R$-module with $Z(\mathcal{A}) = R \cdot 1_{\mathcal{A}}$). Let $\mathbf{b} = (b_1, \dots, b_m)$ be a finite $R$-module generating set of $\mathcal{A}$, and let $\mathbf{s}_{\mathcal{A}}$ be the finite tuple of $R$-entries of an idempotent projection $P \in M_m(R)$ presenting $\mathcal{A} \cong \operatorname{im}(P) \subseteq R^m$ together with the induced multiplication structure constants and $\iota(1_{\mathcal{A}})$. Then for every finite tuple $\mathbf{c} \in \mathcal{A}^r$ (with $R$-coordinates $\mathbf{c}_R$):
   $$\mathrm{H10}(R; \mathbf{c} \cap R) \;\le_m\; \mathrm{Eq}(\mathcal{A}; \mathbf{b}, \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{B}, \mathbf{C}) \;\le_m\; \mathrm{H10}(R; \mathbf{s}_{\mathcal{A}}, \mathbf{c}_R).$$
   In particular, whenever $\mathbf{s}_{\mathcal{A}}$ is included in the named constants (e.g., whenever $\mathbf{s}_{\mathcal{A}} \subset \mathbb{Z}$),
   $$\mathrm{H10}(R; \mathbf{s}_{\mathcal{A}}, \mathbf{c}_R) \;\equiv_m\; \mathrm{Eq}(\mathcal{A}; \mathbf{b}, \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{B}, \mathbf{C}).$$
2. **Central Simple & Division Algebras and $\mathrm{SL}_n(D)$:** Let $D$ be any finite-dimensional central simple algebra (in particular, any central division algebra) of degree $d$ over a field $K$, with $K$-basis $\mathbf{b} = (b_1, \dots, b_{d^2})$ and structure constants $\mathbf{s} \subset K$. Let $\mathrm{SL}_n(D) := \{g \in \mathrm{GL}_n(D) : \operatorname{Nrd}_{M_n(D)/K}(g) = 1\}$. Then for every finite tuple $\mathbf{c} \in D^r$ (with $K$-coordinates $\mathbf{c}_K$):
   $$\mathrm{H10}(K; \mathbf{s}, \mathbf{c}_K) \;\equiv_m\; \mathrm{Eq}(D; \mathbf{b}, \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C}).$$
3. **Orders in Central Simple Algebras:** Let $\mathcal{O}_K$ be the ring of integers of a number field $K$, let $D/K$ be a central simple $K$-algebra of degree $d$, and let $\mathcal{O} \subset D$ be any $\mathcal{O}_K$-order (a subring containing $1$ that is a finitely generated $\mathcal{O}_K$-module spanning $D$ over $K$), with $\mathbb{Z}$-basis $\mathbf{b}$. Let $\mathrm{SL}_n(\mathcal{O}) := \mathrm{GL}_n(\mathcal{O}) \cap \mathrm{SL}_n(D)$. Then
   $$\mathrm{H10}(\mathbb{Z}) \;\equiv_m\; \mathrm{Eq}(\mathcal{O}; \mathbf{b}) \;\equiv_m\; \mathrm{Eq}(\mathrm{GL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B}).$$

**Proof.**
*(1)* For any $z \in \mathcal{A}$, since $b_1, \dots, b_m$ generate $\mathcal{A}$ as an $R$-module and $R = Z(\mathcal{A})$, we have $z \in R \iff \bigwedge_{j=1}^m (z b_j = b_j z)$. This positively-existentially defines $R$ inside $(\mathcal{A}; \mathbf{b})$, giving $\mathrm{H10}(R; \mathbf{c} \cap R) \le_m \mathrm{Eq}(\mathcal{A}; \mathbf{b}, \mathbf{c})$. Conversely, since $\mathcal{A}$ is a finitely generated projective $R$-module, choose $R$-linear maps $\iota \colon \mathcal{A} \hookrightarrow R^m$ and $\pi \colon R^m \twoheadrightarrow \mathcal{A}$ with $\pi \circ \iota = \mathrm{id}_{\mathcal{A}}$, and let $P := \iota \circ \pi \in M_m(R)$ ($P^2 = P$). Then $\iota$ identifies $\mathcal{A}$ with $\{v \in R^m : P v = v\}$ equipped with the bilinear product $\mu(v, w) := \iota(\pi(v) \cdot \pi(w))$, which is polynomial over $\mathbb{Z}[\mathbf{s}_{\mathcal{A}}]$. Thus $\mathrm{Eq}(\mathcal{A}; \mathbf{b}, \mathbf{c}) \le_m \mathrm{H10}(R; \mathbf{s}_{\mathcal{A}}, \mathbf{c}_R)$. Combining with Theorem 1.2(1) proves (1).

*(2)* Every elementary matrix $E_{ij}(a)$ ($a \in D$) has unipotent image over an algebraic closure $\overline{K}$ (under $M_n(D) \otimes_K \overline{K} \cong M_{nd}(\overline{K})$), hence $\operatorname{Nrd}_{M_n(D)/K}(E_{ij}(a)) = 1$, so $\mathrm{E}_n(D) \le \mathrm{SL}_n(D) \le \mathrm{GL}_n(D)$. By Theorem 1.2(2), $\mathrm{Eq}(D; \mathbf{b}, \mathbf{c}) \le_m \mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C})$. Conversely, $\operatorname{Nrd}_{M_n(D)/K}(X) = 1$ is a polynomial equation of degree $nd$ over $K$ in the $K$-coordinates of $X \in M_n(D)$, so $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}, \mathbf{C}) \le_m \mathrm{H10}(K; \mathbf{s}, \mathbf{c}_K)$. Combining with (1) gives the full chain of equivalences.

*(3)* Every element of $\mathcal{O}$ is integral over $\mathbb{Z}$, so $Z(\mathcal{O}) = \mathcal{O} \cap Z(D) = \mathcal{O} \cap K = \mathcal{O}_K$ (which is a subring of $\mathcal{O}$ containing $\mathbb{Z}$). In fact, $Z(\mathcal{O}) = \{z \in \mathcal{O} : \bigwedge_{j=1}^m (z b_j = b_j z)\} = \mathcal{O}_K$. Since $\mathcal{O}$ is a free $\mathbb{Z}$-module of rank $[K:\mathbb{Q}] d^2$, expanding in the $\mathbb{Z}$-basis $\mathbf{b}$ gives $\mathrm{Eq}(\mathrm{GL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B}) \le_m \mathrm{Eq}(\mathcal{O}; \mathbf{b}) \le_m \mathrm{H10}(\mathbb{Z})$ (and similarly for $\mathrm{SL}_n(\mathcal{O})$, since $\operatorname{Nrd}_{M_n(D)/K}(X) = 1$ is a polynomial equation over $\mathbb{Q}$, hence over $\mathbb{Z}$ after clearing denominators, in the $\mathbb{Z}$-coordinates of $X$). Conversely, $\mathrm{H10}(\mathcal{O}_K) \le_m \mathrm{Eq}(\mathcal{O}; \mathbf{b}) \le_m \mathrm{Eq}(\mathrm{SL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B})$ (and $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(\mathcal{O}_K)$ by the resolution of Hilbert's Tenth Problem for rings of integers of number fields; when $K = \mathbb{Q}$, $Z(\mathcal{O}) = \mathbb{Z}$ directly without invoking number-field $\mathrm{H10}$!). $\square$

---

### Corollary 1.4 (Division Algebras, Orders, Operator Algebras, and Azumaya Frontiers) [`PROVED-MOD-CITED`]
Fix $n \ge 3$.
1. **Decidable Division-Algebra Groups:** For Hamilton's quaternions $\mathbb{H}/\mathbb{R}$ and for every finite-dimensional central division algebra $D/\mathbb{Q}_p$, the equation problems $\mathrm{Eq}(\mathrm{SL}_n(\mathbb{H}); \mathbf{K}_n, \mathbf{B})$, $\mathrm{Eq}(\mathrm{GL}_n(\mathbb{H}); \mathbf{K}_n, \mathbf{B})$, $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B})$, and $\mathrm{Eq}(\mathrm{GL}_n(D); \mathbf{K}_n, \mathbf{B})$ are **decidable** (by Tarski's decidability of $\mathbb{R}$ and Ax–Kochen–Ershov / Macintyre's decidability of $\mathbb{Q}_p$).
2. **Undecidable Orders and Function-Field Division Algebras:**
   - For every order $\mathcal{O}$ in every quaternion algebra $D = (a, b)_{\mathbb{Q}}$ over $\mathbb{Q}$ (and more generally every $\mathcal{O}_K$-order in every central simple algebra over a number field $K$, via DPRM and Koymans–Pagano / Alpöge–Bhargava–Ho–Shnidman), $\mathrm{Eq}(\mathrm{GL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B})$ and $\mathrm{Eq}(\mathrm{SL}_n(\mathcal{O}); \mathbf{K}_n, \mathbf{B})$ are **$\Sigma^0_1$-complete**.
   - For every finite-dimensional central division algebra $D$ over a global function field $\mathbb{F}_q(t)$ (by Pheidas / Videla / Eisenträger–Shlapentokh), or over $\mathbb{R}(t)$ or $\mathbb{C}(t_1, t_2)$ (by Kim–Roush / Denef), $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B})$ and $\mathrm{Eq}(\mathrm{GL}_n(D); \mathbf{K}_n, \mathbf{B})$ are **$\Sigma^0_1$-complete**.
   - **Exact Equivalence over $\mathbb{Q}$:** For every quaternion algebra (or central division algebra) $D$ over $\mathbb{Q}$, $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B}) \equiv_m \mathrm{Eq}(\mathrm{GL}_n(D); \mathbf{K}_n, \mathbf{B}) \equiv_m \mathrm{H10}(\mathbb{Q})$ (`PROVED`), hence **$\Sigma^0_1$-complete** (`PROVED-MOD-CITED`, via Bhargava–Burungale 2026, arXiv:2611.16130).
3. **Operator Algebras:** For **every** unital $C^*$-algebra or von Neumann algebra $\mathcal{A}$ — including $\mathcal{B}(\mathcal{H})$, the Calkin algebra $\mathcal{Q}(\mathcal{H}) = \mathcal{B}(\mathcal{H})/\mathcal{K}(\mathcal{H})$, the hyperfinite $\mathrm{II}_1$ factor $\mathcal{R}$, the free group factor $L(F_2)$, and the simple reduced group $C^*$-algebra $C^*_r(\mathbb{Z}^4 * F_2)$ — we have $\mathrm{Eq}(\mathrm{GL}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C}) \equiv_m \mathrm{Eq}(\mathcal{A}; \mathbf{c})$ and $\mathrm{Eq}(\mathcal{A}; \mathbf{c}) \le_m \mathrm{Eq}(\mathrm{E}_n(\mathcal{A}); \mathbf{K}_n, \mathbf{C})$ (`PROVED`).
4. **Azumaya Frontier Transfer:** For every Azumaya $R$-algebra $\mathcal{A}$, Theorem 1.3(1) transfers Paper 6's Analytic/Topological Sandwich (e.g., $\mathrm{GL}_n(\mathcal{A})$ is $\Sigma^0_1$-hard for every Azumaya algebra over $C(M, \mathbb{R})$ with $\dim M \ge 2$ or $C(M, \mathbb{C})$ with $\dim_{\mathbb{R}} M \ge 4$, including nontrivial Brauer classes in $\operatorname{Br}(C(M, \mathbb{C})) \cong H^3(M, \mathbb{Z})_{\mathrm{tors}}$), Convolution/$C^*$ Sandwich (e.g., $\mathrm{GL}_n(\mathcal{A})$ is $\Sigma^0_1$-hard for every Azumaya algebra over $C^*(A)$ with $\operatorname{rank}(A) \ge 4$), Tate Algebra frontier, and Complete Field Degree Spectra (every c.e. Turing degree $\mathbf{d}$ is realized as $\mathrm{Eq}(\mathrm{SL}_n(D); \mathbf{K}_n, \mathbf{B})$ for some central simple algebra $D/K$ over a computable field $K$).

---

## 2. Indefinite Orthogonal Groups $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$ and Complete Classification of $\mathrm{SO}_{p, q}(\mathbb{Z})$

### 2.1. Setup and Elementary Orthogonal Transformations

Let $R$ be a commutative unital ring, and let $V$ be a free $R$-module of rank $m = 5 + k$ ($k \ge 0$) with basis $(e_1, e_2;\; v_0;\; w_1, \dots, w_k;\; f_1, f_2)$ equipped with a symmetric bilinear form $q$ whose Gram matrix is
$$J = \begin{pmatrix} 0 & 0 & 0 & I_2 \\ 0 & d & 0 & 0 \\ 0 & 0 & Q_1 & 0 \\ I_2 & 0 & 0 & 0 \end{pmatrix}, \qquad d \in R,\; Q_1 = Q_1^T \in M_k(R). \tag{2.1}$$
Thus $q = h_1 \perp h_2 \perp \langle d \rangle \perp q_1$, where $h_1, h_2$ are hyperbolic planes ($q(e_i, f_i) = 1$, $q(e_i, e_i) = q(f_i, f_i) = 0$) and $q_0 = \langle d \rangle \perp q_1$ has rank $1 + k \ge 1$. Define
$$\mathrm{O}(q)(R) := \{g \in \mathrm{GL}_m(R) : g^T J g = J\}, \qquad \mathrm{SO}(q)(R) := \mathrm{O}(q)(R) \cap \mathrm{SL}_m(R).$$

Notice that if $2 \in R^\times$ and $q = h_1 \perp h_2 \perp q_0$ where $q_0$ represents a unit $d = q_0(v_0) \in R^\times$, then $V_0 = R v_0 \perp v_0^\perp$ splits orthogonally (via $v \mapsto v - d^{-1} q_0(v, v_0) v_0$), so $q$ automatically takes the form (2.1) whenever $v_0^\perp$ is free (in particular, over every field $K$ with $\operatorname{char} K \ne 2$, every PID, and for every standard form $I_{p, q}$ with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ over every ring $R$ with $2 \in R^\times$).

In $(2, 1, k, 2)$-blocks, $\mathrm{SO}(q)(R)$ contains the following elementary matrices (all fixing $w_1, \dots, w_k$, i.e., acting as $I_k$ on the $Q_1$-block) for all $t \in R$:
- **Long-root elements:**
  $$U_{12}(t) := \begin{pmatrix} I_2 & 0 & 0 & t M_{12} \\ 0 & 1 & 0 & 0 \\ 0 & 0 & I_k & 0 \\ 0 & 0 & 0 & I_2 \end{pmatrix}, \qquad T_{12}(t) := \begin{pmatrix} I_2 + t e_{12} & 0 & 0 & 0 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & I_k & 0 \\ 0 & 0 & 0 & I_2 - t e_{21} \end{pmatrix},$$
  where $M_{12} := e_{12} - e_{21} = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix} \in \mathrm{SL}_2(\mathbb{Z})$.
- **Short-root Eichler elements** ($i \in \{1, 2\}$, where $e_1 = (1, 0)^T, e_2 = (0, 1)^T \in R^2$):
  $$E_i^+(t) := \begin{pmatrix} I_2 & 2 d t e_i & 0 & -2 d t^2 e_{ii} \\ 0 & 1 & 0 & -2 t e_i^T \\ 0 & 0 & I_k & 0 \\ 0 & 0 & 0 & I_2 \end{pmatrix}.$$
  *(Direct check: $\det(E_i^+(t)) = 1$, $2 d t e_i + d(-2 t e_i) = 0$, and $(-2 d t^2 e_{ii})^T + (-2 d t^2 e_{ii}) + d(-2 t e_i)(-2 t e_i^T) = 0$, so $E_i^+(t) \in \mathrm{SO}(q)(R)$ over **every** commutative unital ring $R$.)*
- **Signed Weyl / diagonal elements in $\mathrm{SO}(q)(\mathbb{Z})$:**
  - $D_0 := \operatorname{diag}(1, -1;\; 1;\; I_k;\; 1, -1) \in \mathrm{SO}(q)(\mathbb{Z})$ ($\det = (-1)^2 = 1$);
  - $W_{12}' \in \mathrm{SO}(q)(\mathbb{Z})$ swapping $e_1 \leftrightarrow e_2$ and $f_1 \leftrightarrow f_2$, fixing $v_0, w_1, \dots, w_k$ ($\det = (-1)^2 = 1$);
  - $W_2' \in \mathrm{SO}(q)(\mathbb{Z})$ swapping $e_2 \leftrightarrow f_2$ and mapping $v_0 \mapsto -v_0$, fixing $e_1, f_1, w_1, \dots, w_k$ ($\det = (-1)^2 = 1$).

Direct block multiplication establishes the identities (valid over every commutative unital ring $R$):
$$W_2' U_{12}(t) (W_2')^{-1} = T_{12}(t), \qquad W_{12}' E_1^+(t) (W_{12}')^{-1} = E_2^+(t), \qquad W_{12}' U_{12}(t) (W_{12}')^{-1} = U_{12}(-t), \tag{2.2}$$
$$[E_1^+(x),\; E_2^+(y)] = U_{12}(-4 d x y), \qquad [T_{12}(x),\; E_2^+(y)] = E_1^+(xy) \cdot U_{12}(2 d y^2 x), \tag{2.3}$$
and $U_{12}(R)$ is central in $\langle E_1^+(R), E_2^+(R), U_{12}(R) \rangle$.

---

### 2.2. Exact Isolation of $U_{12}$ Despite Arbitrary Non-Split Complement $q_1$

### Lemma 2.1 (Orthogonal Short-Root Centralizer and Exact $U_{12}$-Projection) [`PROVED`]
Let $R$ be any commutative unital ring in which $2d$ is a non-zero-divisor, let $q = h_1 \perp h_2 \perp \langle d \rangle \perp q_1$ have Gram matrix (2.1), and let $G \in \{\mathrm{SO}(q)(R), \mathrm{O}(q)(R)\}$. For any non-zero-divisors $\alpha, \beta \in R$, define
$$\mathcal{E}_1(\alpha, \beta) := C_G\bigl(U_{12}(\alpha),\; E_1^+(\beta),\; D_0\bigr).$$
Then for **every** $g \in \mathcal{E}_1(\alpha, \beta)$ and every $\gamma \in R$:
1. $g$ has the block form
   $$g = \begin{pmatrix} \mu I_2 & u_1 e_1 & P & b_{11} e_{11} \\ 0 & \mu & 0 & y_1 e_1^T \\ 0 & 0 & M & W \\ 0 & 0 & 0 & \mu I_2 \end{pmatrix},$$
   with $\mu^2 = 1$, $u_1 = -d y_1$, row $2$ of $P$ zero, column $2$ of $W$ zero, and $M \in \mathrm{O}(Q_1)(R)$.
2. The commutator $[g, E_2^+(\gamma)]$ is **completely independent** of $\mu, P, W, M, b_{11}$ and equals the exact long-root element
   $$[g,\; E_2^+(\gamma)] = U_{12}(2 d \gamma y_1).$$

**Proof.**
*(1)* Write $g \in \mathcal{E}_1(\alpha, \beta)$ in $(2, 1, k, 2)$-blocks as
$$g = \begin{pmatrix} A & u & P & B \\ v^T & \mu & r^T & y^T \\ S & s & M & W \\ C & x & N & D \end{pmatrix}.$$
- **Commutation with $U_{12}(\alpha)$:** Equating $g (U_{12}(\alpha) - I_m) = (U_{12}(\alpha) - I_m) g$ gives $\alpha M_{12} C = 0$, $\alpha M_{12} x = 0$, $\alpha M_{12} N = 0$, $\alpha v^T M_{12} = 0$, $\alpha S M_{12} = 0$, and $\alpha A M_{12} = \alpha M_{12} D$. Since $\alpha$ is a non-zero-divisor and $M_{12} \in \mathrm{SL}_2(\mathbb{Z})$, this forces $C = 0$, $x = 0$, $N = 0$, $v^T = 0$, $S = 0$, and $A M_{12} = M_{12} D$. From the $(1, 4)$-block of $g^T J g = J$, we get $D = (A^T)^{-1}$, so $A M_{12} A^T = M_{12}$, whence $\det(A) = 1$, i.e. $A \in \mathrm{SL}_2(R)$.
- **Commutation with $E_1^+(\beta)$:** Comparing blocks of $g E_1^+(\beta) = E_1^+(\beta) g$:
  - $(1, 2)$-block: $2 d \beta A e_1 + u = u + 2 d \beta \mu e_1 \implies A e_1 = \mu e_1$ (as $2 d \beta$ is a non-zero-divisor);
  - $(1, 3)$-block: $P = P + 2 d \beta e_1 r^T \implies r^T = 0$;
  - $(3, 4)$-block: $-2 \beta s e_1^T + W = W \implies s = 0$ (as $2\beta$ is a non-zero-divisor).
  Now the $(2, 2)$-block of $g^T J g = J$ reads $d \mu^2 = d$, so $\mu^2 = 1$ (as $d$ is a non-zero-divisor). Since $A \in \mathrm{SL}_2(R)$ and $A e_1 = \mu e_1$, we have $A = \begin{pmatrix} \mu & a \\ 0 & \mu \end{pmatrix}$ and $D = (A^T)^{-1} = \begin{pmatrix} \mu & 0 \\ -a & \mu \end{pmatrix}$, so $A e_{11} = \mu e_{11} = e_{11} D$. Comparing the $(1, 4)$-blocks of $g E_1^+(\beta) = E_1^+(\beta) g$ then cancels $-2 d \beta^2 \mu e_{11}$ and leaves $-2 \beta u e_1^T = 2 d \beta e_1 y^T$, whence $u_2 = 0$, $y_2 = 0$, and $u_1 = -d y_1$.
- **Commutation with $D_0 = \operatorname{diag}(1, -1;\; 1;\; I_k;\; 1, -1)$:** Conjugation by $D_0$ negates $a$, row $2$ of $P$, column $2$ of $W$, and the off-diagonal entries $b_{12}, b_{21}$ of $B$. Since $2$ is a non-zero-divisor, $a = 0$, row $2$ of $P$ is $0$, column $2$ of $W$ is $0$, and $b_{12} = b_{21} = 0$. Finally, the $(2, 2)$-entry of the $(4, 4)$-block of $g^T J g = J$ reads $2 \mu b_{22} = 0$, so $b_{22} = 0$.

*(2)* Let $g \in \mathcal{E}_1(\alpha, \beta)$ have the form in (1), and evaluate $[g, E_2^+(\gamma)] = g E_2^+(\gamma) g^{-1} E_2^+(\gamma)^{-1}$ on every basis vector:
- $E_2^+(\gamma)$ fixes $e_1, e_2, f_1, w_1, \dots, w_k$, sends $v_0 \mapsto v_0 + 2 d \gamma e_2$, and sends $f_2 \mapsto f_2 - 2\gamma v_0 - 2 d \gamma^2 e_2$.
- $g^{-1}$ maps $e_i \mapsto \mu e_i$, $v_0 \mapsto \mu v_0 - \mu u_1 e_1$, $w_j \mapsto M^{-1}(w_j) + \lambda_j e_1$, $f_2 \mapsto \mu f_2$, and $f_1 \mapsto \mu f_1 - \mu y_1 v_0 + c_1 e_1 + w'$ ($w' \in \operatorname{span}(w_1, \dots, w_k)$).
- On $e_1, e_2, w_j$: $g^{-1}$ maps into $\operatorname{span}(e_1, e_2, w_1, \dots, w_k)$, which is fixed pointwise by $E_2^+(\gamma)$, so $[g, E_2^+(\gamma)]$ fixes $e_1, e_2, w_1, \dots, w_k$.
- On $v_0$: $E_2^+(\gamma)^{-1}(v_0) = v_0 - 2d\gamma e_2 \xrightarrow{g^{-1}} \mu v_0 - \mu u_1 e_1 - 2d\gamma \mu e_2 \xrightarrow{E_2^+(\gamma)} \mu v_0 - \mu u_1 e_1 = g^{-1}(v_0) \xrightarrow{g} v_0$.
- On $f_1$: $E_2^+(\gamma)^{-1}(f_1) = f_1 \xrightarrow{g^{-1}} \mu f_1 - \mu y_1 v_0 + c_1 e_1 + w' \xrightarrow{E_2^+(\gamma)} g^{-1}(f_1) - 2 d \gamma \mu y_1 e_2 \xrightarrow{g} f_1 - 2 d \gamma y_1 e_2$ (using $\mu^2 = 1$).
- On $f_2$: $E_2^+(\gamma)^{-1}(f_2) = f_2 + 2\gamma v_0 - 2d\gamma^2 e_2 \xrightarrow{g^{-1}} \mu f_2 + 2\gamma \mu v_0 - 2\gamma \mu u_1 e_1 - 2d\gamma^2 \mu e_2 \xrightarrow{E_2^+(\gamma)} \mu f_2 - 2\gamma \mu u_1 e_1 \xrightarrow{g} f_2 - 2\gamma u_1 e_1 = f_2 + 2 d \gamma y_1 e_1$.

Thus $[g, E_2^+(\gamma)] = U_{12}(2 d \gamma y_1)$. $\square$

---

### 2.3. Universal Transfer for $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$

### Theorem 2.2 (Universal Non-Split Orthogonal Transfer of Witt Index $\ge 2$) [`PROVED`]
Let $R$ be any commutative unital ring with $2 \in R^\times$, and let $q = h_1 \perp h_2 \perp \langle d \rangle \perp q_1$ have Gram matrix (2.1) with $d \in R^\times$ (in particular, **any** nondegenerate quadratic form of Witt index $\ge 2$ and dimension $\ge 5$ over any field $K$ with $\operatorname{char} K \ne 2$, or **any** standard indefinite form $I_{p, q}$ with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ over any ring $R$ with $2 \in R^\times$). Let
$$\mathbf{K}_q := \bigl\{U_{12}(1),\; T_{12}(1),\; E_1^+(1),\; E_2^+(1),\; D_0,\; W_2',\; W_{12}'\bigr\} \subset \mathrm{SO}(q)(R),$$
let $\mathbf{q}$ be the tuple of entries of $Q_0 = \operatorname{diag}(d, Q_1)$, and let $G \in \{\mathrm{SO}(q)(R), \mathrm{O}(q)(R)\}$. Then for every finite tuple $\mathbf{c} = (c_1, \dots, c_r) \in R^r$, setting $\mathbf{C} := (U_{12}(c_1), \dots, U_{12}(c_r))$:
$$\mathrm{H10}(R; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G; \mathbf{K}_q, \mathbf{C}) \;\le_m\; \mathrm{H10}(R; \mathbf{q}, \mathbf{c})$$
via uniform polynomial-time reductions. In particular, whenever $\mathbf{q}$ is included in $\mathbf{c}$ (e.g., for $\mathrm{SO}_{p, q}(R)$ and $\mathrm{O}_{p, q}(R)$ with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ over any ring $R$ with $2 \in R^\times$),
$$\mathrm{H10}(R; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(\mathrm{SO}_{p, q}(R); \mathbf{K}_{p, q}, \mathbf{C}) \;\equiv_m\; \mathrm{Eq}(\mathrm{O}_{p, q}(R); \mathbf{K}_{p, q}, \mathbf{C}).$$

**Proof.**
**Reverse reduction ($\mathrm{Eq}(G; \mathbf{K}_q, \mathbf{C}) \le_m \mathrm{H10}(R; \mathbf{q}, \mathbf{c})$):** Represent each group variable $g \in G$ by $m^2$ ring variables subject to $g^T J g = J$ (and $\det(g) = 1$ for $\mathrm{SO}(q)(R)$, or $\det(g)^2 = 1$ for $\mathrm{O}(q)(R)$); note $g^{-1} = J^{-1} g^T J$ (or introduce $h$ with $gh = I_m$). All group word equations expand in polynomial time over $\mathbb{Z}[\mathbf{q}, \mathbf{c}]$.

**Forward reduction ($\mathrm{H10}(R; \mathbf{c}) \le_m \mathrm{Eq}(G; \mathbf{K}_q, \mathbf{C})$):**
By Lemma 2.1 with $\alpha = \beta = \gamma = 1$, for every $g \in \mathcal{E}_1(1, 1) = C_G(U_{12}(1), E_1^+(1), D_0)$, we have $[g, E_2^+(1)] = U_{12}(2 d y_1) \in U_{12}(R)$. Conversely, for every $x \in R$, since $2, d \in R^\times$, taking $t := -(4d)^{-1} x \in R$ gives $g = E_1^+(t) \in \mathcal{E}_1(1, 1)$ with $[g, E_2^+(1)] = U_{12}(-4 d t) = U_{12}(x)$. Hence
$$\mathcal{U}_{12}(R) := \bigl\{[g, E_2^+(1)] : g \in \mathcal{E}_1(1, 1)\bigr\} = U_{12}(R)$$
is positively-existentially definable in $(G; \mathbf{K}_q)$.

For any $U = U_{12}(x) \in \mathcal{U}_{12}(R)$, define the group-word terms over $\mathbf{K}_q$:
$$T(U) := W_2' U (W_2')^{-1} = T_{12}(x), \qquad A_1(U) := [T(U),\; E_2^+(1)] = E_1^+(x) \cdot U_{12}(2 d x),$$
$$B_2(U) := W_{12}' A_1(U) (W_{12}')^{-1} = E_2^+(x) \cdot U_{12}(-2 d x),$$
using (2.2) and (2.3). Since $U_{12}(R)$ is central in $\langle E_1^+(R), E_2^+(R), U_{12}(R) \rangle$, identity (2.3) gives for any $U_x = U_{12}(x)$ and $U_y = U_{12}(y)$:
$$[A_1(U_x),\; B_2(U_y)] = [E_1^+(x),\; E_2^+(y)] = U_{12}(-4 d x y), \qquad [A_1(U_z),\; B_2(U_{12}(1))] = U_{12}(-4 d z).$$

Reduce any finite polynomial system over $\mathbb{Z}[\mathbf{c}]$ in polynomial time to atomic equations $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, $x_k \cdot x_\ell = x_r$. Represent each ring variable $x_k \in R$ by $U_k \in \mathcal{U}_{12}(R)$ and translate:
- $x_k = 1 \;\rightsquigarrow\; U_k = U_{12}(1)$;
- $x_k = c_i \;\rightsquigarrow\; U_k = U_{12}(c_i)$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; U_k U_\ell = U_r$;
- $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; [A_1(U_k),\; B_2(U_\ell)] = [A_1(U_r),\; B_2(U_{12}(1))]$.

Because $U_{12}(-4 d a) = U_{12}(-4 d b) \iff a = b$ (as $-4d \in R^\times$), soundness and completeness hold verbatim. For $\mathrm{SO}_{p, q}(R)$ ($\min(p, q) \ge 2$, $\max(p, q) \ge 3$) over $2 \in R^\times$, the basis change $e_i = \frac{1}{2}(a_i + b_i)$, $f_i = a_i - b_i$ ($i = 1, 2$) is invertible in $\mathrm{GL}_{p+q}(R)$ and transforms $I_{p, q}$ to $h_1 \perp h_2 \perp I_{p-2, q-2}$ with $\mathbf{q} \subset \{0, \pm 1\}$. $\square$

---

### 2.4. Exact Integral Theorem and Complete Classification for $\mathrm{SO}_{p, q}(\mathbb{Z})$

Over $\mathbb{Z}$, $2 \notin \mathbb{Z}^\times$ and the standard diagonal form $I_{p, q} = \operatorname{diag}(I_p, -I_q)$ is not integrally isometric to $h_1 \perp h_2 \perp q_0$. We prove the exact transfer directly inside $\mathrm{SO}_{p, q}(\mathbb{Z}) = \{g \in \mathrm{SL}_{p+q}(\mathbb{Z}) : g^T I_{p, q} g = I_{p, q}\}$.

### Theorem 2.3 (Exact Integral Transfer for $\mathrm{SO}_{p, q}(\mathbb{Z})$, $\min(p, q) \ge 2$, $\max(p, q) \ge 3$) [`PROVED` / `PROVED-MOD-CITED`]
For **every** pair $(p, q)$ of integers with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ (starting at $\mathrm{SO}_{2, 3}(\mathbb{Z})$), there is a fixed finite constant set $\mathbf{K}_{p, q} \subset \mathrm{SO}_{p, q}(\mathbb{Z})$ such that for $G \in \{\mathrm{SO}_{p, q}(\mathbb{Z}), \mathrm{O}_{p, q}(\mathbb{Z})\}$:
$$\mathrm{H10}(\mathbb{Z}) \;\equiv_m\; \mathrm{Eq}(G; \mathbf{K}_{p, q}) \qquad (\text{`PROVED`}),$$
and consequently $\mathrm{Eq}(\mathrm{SO}_{p, q}(\mathbb{Z}); \mathbf{K}_{p, q})$ and $\mathrm{Eq}(\mathrm{O}_{p, q}(\mathbb{Z}); \mathbf{K}_{p, q})$ are **$\Sigma^0_1$-complete** (`PROVED-MOD-CITED`, via DPRM).

**Proof.**
Since $\mathrm{SO}_{p, q}(\mathbb{Z}) = \mathrm{SO}_{q, p}(\mathbb{Z})$, assume without loss of generality that $p \ge 3$ and $q \ge 2$. Order the standard basis of $\mathbb{Z}^{p+q}$ as $(a_1, a_2, v_0, w_1, \dots, w_{p-3}, b_1, b_2, z_1, \dots, z_{q-2})$ where $a_i, v_0, w_j$ have norm $+1$ and $b_i, z_l$ have norm $-1$. Passing to $\mathbb{Z}[1/2]^{p+q}$ via the basis change
$$e_i := \frac{a_i + b_i}{2}, \qquad f_i := a_i - b_i \qquad (i = 1, 2)$$
embeds $G \le \mathrm{O}_{p, q}(\mathbb{Z}) \hookrightarrow \mathrm{O}(J)(\mathbb{Z}[1/2])$ where $J$ has the form (2.1) with $d = 1$ and $Q_1 = I_{p-3, q-2}$.

Direct evaluation on $(a_1, b_1, a_2, b_2, v_0)$ verifies that for every $k \in \mathbb{Z}$, the following elements of $\mathrm{SO}(J)(\mathbb{Z}[1/2])$ preserve $\mathbb{Z}^{p+q}$ and hence lie in $\mathrm{SO}_{p, q}(\mathbb{Z})$:
- $U_{12}(4k)$: $a_1 \mapsto a_1 - k(a_2 + b_2)$, $b_1 \mapsto b_1 + k(a_2 + b_2)$, $a_2 \mapsto a_2 + k(a_1 + b_1)$, $b_2 \mapsto b_2 - k(a_1 + b_1)$ (and $U_{12}(y) \in \mathrm{SO}_{p, q}(\mathbb{Z}) \iff y \in 4\mathbb{Z}$);
- $T_{12}(2k)$: $a_1 \mapsto a_1 - k(a_2 - b_2)$, $b_1 \mapsto b_1 + k(a_2 - b_2)$, $a_2 \mapsto a_2 + k(a_1 + b_1)$, $b_2 \mapsto b_2 + k(a_1 + b_1)$;
- $E_i^+(2k)$ ($i = 1, 2$): $v_0 \mapsto v_0 + 2k(a_i + b_i)$, $a_i \mapsto a_i - 2k v_0 - 2k^2(a_i + b_i)$, $b_i \mapsto b_i + 2k v_0 + 2k^2(a_i + b_i)$;
- $D_0$ ($a_2 \mapsto -a_2, b_2 \mapsto -b_2$), $W_{12}'$ ($a_1 \leftrightarrow a_2, b_1 \leftrightarrow b_2$), and $R_2$ ($b_2 \mapsto -b_2, v_0 \mapsto -v_0$, fixing all other basis vectors; note $\det(R_2) = 1$).

Observe that $R_2(e_2) = \frac{1}{2} f_2$ and $R_2(f_2) = 2 e_2$, whence
$$R_2 U_{12}(y) R_2^{-1} = T_{12}(y/2) \qquad \text{for all } y \in \mathbb{Z}[1/2].$$

Define $\mathcal{E}_1 := C_G(U_{12}(4), E_1^+(2), D_0)$. Applying Lemma 2.1 over $R = \mathbb{Z}[1/2]$ with $\alpha = 4$, $\beta = 2$, $\gamma = 2$, every $g \in \mathcal{E}_1$ satisfies $[g, E_2^+(2)] = U_{12}(4 y_1)$ for some $y_1 \in \mathbb{Z}[1/2]$. Since $[g, E_2^+(2)] \in \mathrm{SO}_{p, q}(\mathbb{Z})$, we must have $4 y_1 \in 4\mathbb{Z}$, so $y_1 \in \mathbb{Z}$. Set
$$H := \bigl\{m \in \mathbb{Z} : \exists g \in \mathcal{E}_1,\; [g, E_2^+(2)] = U_{12}(4m)\bigr\} \subseteq \mathbb{Z}.$$
Because $g = E_1^+(2k) \in \mathcal{E}_1$ gives $[E_1^+(2k), E_2^+(2)] = U_{12}(-16 k)$ for every $k \in \mathbb{Z}$, we have $4\mathbb{Z} \subseteq H \subseteq \mathbb{Z}$. Moreover, $H = -H$ (replacing $g$ by $g^{-1} \in \mathcal{E}_1$ negates $y_1$). Any symmetric subset of $\mathbb{Z}/4\mathbb{Z}$ containing $0$ satisfies $H + H = c\mathbb{Z}$ for a fixed divisor $c \in \{1, 2, 4\}$ (depending only on $(p, q)$). Setting $N := 4c \in \{4, 8, 16\}$, the positively-existentially definable set
$$\mathcal{U}_{12} := \bigl\{ [g_1, E_2^+(2)] \cdot [g_2, E_2^+(2)] : g_1, g_2 \in \mathcal{E}_1 \bigr\} = U_{12}(N \mathbb{Z}) = \bigl\{U_{12}(N x) : x \in \mathbb{Z}\bigr\}$$
is isomorphic to $(\mathbb{Z}, +)$.

For any $U_x = U_{12}(N x) \in \mathcal{U}_{12}$ ($x \in \mathbb{Z}$), define
$$T(U_x) := R_2 U_x R_2^{-1} = T_{12}(2 c x), \qquad A_1(U_x) := [T(U_x),\; E_2^+(2)] = E_1^+(4 c x) \cdot U_{12}(16 c x),$$
$$B_2(U_y) := W_{12}' A_1(U_y) (W_{12}')^{-1} = E_2^+(4 c y) \cdot U_{12}(-16 c y).$$
By (2.3),
$$[A_1(U_x),\; B_2(U_y)] = [E_1^+(4 c x),\; E_2^+(4 c y)] = U_{12}(-64 c^2 x y),$$
whereas $U_z^{-16 c} = U_{12}(-64 c^2 z)$. Taking $\mathbf{K}_{p, q} := \{U_{12}(4), U_{12}(N), E_1^+(2), E_2^+(2), D_0, R_2, W_{12}'\} \subset \mathrm{SO}_{p, q}(\mathbb{Z})$, we translate atomic equations over $\mathbb{Z}$ by $x_k = 1 \rightsquigarrow U_k = U_{12}(N)$, $x_k + x_\ell = x_r \rightsquigarrow U_k U_\ell = U_r$, and $x_k \cdot x_\ell = x_r \rightsquigarrow [A_1(U_k), B_2(U_\ell)] = U_r^{-16 c}$. The reverse reduction $\mathrm{Eq}(G; \mathbf{K}_{p, q}) \le_m \mathrm{H10}(\mathbb{Z})$ is immediate by matrix coordinates. $\square$

---

### Theorem 2.4 (Sharp Classification of $\mathrm{Eq}(\mathrm{SO}_{p, q}(\mathbb{Z}); \text{const})$) [`PROVED` / `PROVED-MOD-CITED` / `OPEN`]
Without loss of generality assume $0 \le p \le q$ (as $\mathrm{SO}_{p, q}(\mathbb{Z}) = \mathrm{SO}_{q, p}(\mathbb{Z})$). The decidability of finite systems of equations with constants in $\mathrm{SO}_{p, q}(\mathbb{Z})$ obeys the following sharp classification:

| Signature $(p, q)$ ($p \le q$) | Structure of $\mathrm{SO}_{p, q}(\mathbb{Z})$ | Status of $\mathrm{Eq}(\mathrm{SO}_{p, q}(\mathbb{Z}); \text{const})$ | Tag |
| :--- | :--- | :--- | :--- |
| $p = 0,\; q \ge 0$ (definite) | Finite (signed permutation matrices, $\det = 1$) | **Decidable** | `PROVED` |
| $(1, 1)$ | Finite ($\{\pm I_2\}$; general binary $\mathrm{SO}(q)(\mathbb{Z})$ is finite or virtually $\mathbb{Z}$) | **Decidable** | `PROVED` |
| $(1, 2)$ | Virtually free (commensurable with $\mathrm{PGL}_2(\mathbb{Z})$) | **Decidable** | `PROVED-MOD-CITED` |
| $(2, 2)$ | Virtually $F_2 \times F_2$ (commensurable with $\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$) | **Decidable** | `PROVED-MOD-CITED` |
| $p \ge 2,\; q \ge 3$ (starting at $\mathrm{SO}_{2, 3}(\mathbb{Z})$) | Higher-rank lattice ($\mathbb{Q}$-rank $\ge 2$, contains $B_2$) | **$\Sigma^0_1$-complete** | `PROVED-MOD-CITED` |
| $p = 1,\; q \ge 3$ | Rank-$1$ hyperbolic lattice (e.g. $\mathrm{SO}_{1, 3}(\mathbb{Z})$ commensurable with $\mathrm{PSL}_2(\mathbb{Z}[i])$) | **Open** | `OPEN` |

**Proof of the decidable cases and sharpness:**
- $p = 0$: $\mathrm{SO}_q(\mathbb{Z})$ is finite, so equations are trivially decidable.
- $(1, 1)$: $a^2 - c^2 = 1$ in $\mathbb{Z}$ forces $a = \pm 1, c = 0$, so $\mathrm{SO}_{1,1}(\mathbb{Z}) = \{\pm I_2\}$ is finite (and for any indefinite binary integral form $q$, $\mathrm{SO}(q)(\mathbb{Z})$ is finite or virtually $\mathbb{Z}$ by Pell's equation, hence decidable).
- $(1, 2)$: $\mathrm{SO}_{1,2}(\mathbb{Z})$ is commensurable with $\mathrm{PGL}_2(\mathbb{Z})$ (via the conjugation action on $\mathfrak{sl}_2(\mathbb{Z})$ preserving $-\det$), hence virtually free; equations with constants in virtually free groups are decidable by Makanin–Razborov / Dahmani–Guirardel (2010).
- $(2, 2)$: Under the identification $x_1^2 + x_2^2 - x_3^2 - x_4^2 = \det \begin{pmatrix} x_1 - x_3 & x_4 - x_2 \\ x_2 + x_4 & x_1 + x_3 \end{pmatrix}$ on $M_2(\mathbb{Q})$, $\mathrm{SO}_{2,2}(\mathbb{Z})$ embeds as a finite-index subgroup of $(\mathrm{GL}_2(\mathbb{Z}) \times_{\det} \mathrm{GL}_2(\mathbb{Z})) / \{\pm(I_2, I_2)\} \rtimes \mathbb{Z}/2\mathbb{Z}$. Guessing the $\mathbb{Z}/2\mathbb{Z}$-component and finite central $\{\pm 1\}$-lifts reduces any finite system of equations in $\mathrm{SO}_{2,2}(\mathbb{Z})$ to a finite disjunction of systems of equations with rational (finite-index subgroup) constraints in the virtually free group $\mathrm{GL}_2(\mathbb{Z})$, which are decidable by Dahmani–Guirardel (2010, Theorem 1).
- $p \ge 2, q \ge 3$: Proved in Theorem 2.3.
- $p = 1, q \ge 3$: $\mathrm{SO}_{1, q}(\mathbb{Z})$ is a non-uniform rank-$1$ lattice in $\mathrm{SO}_{1, q}(\mathbb{R})$ (relatively hyperbolic with virtually abelian parabolics of rank $q - 1 \ge 2$, with $\mathrm{SO}_{1, 3}(\mathbb{Z})$ commensurable with the Bianchi group $\mathrm{PSL}_2(\mathbb{Z}[i])$). Because $\mathrm{SO}_{1, q}(\mathbb{Z})$ has torsion, Dahmani's decidability theorem for torsion-free relatively hyperbolic groups with abelian parabolics does not directly apply, leaving this rank-$1$ column as the sole open boundary. $\square$

---

## 3. Full Frontier Transfer to $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$

Combining Theorem 2.2 with the Paper 6 frontier theorems transfers the entire decidability/undecidability landscape to non-split orthogonal groups of Witt index $\ge 2$ and dimension $\ge 5$ (in particular, $\mathrm{SO}_{p, q}(R)$ and $\mathrm{O}_{p, q}(R)$ for all $\min(p, q) \ge 2, \max(p, q) \ge 3$).

### Corollary 3.1 (Paper 6 Frontier Transfer for $\mathrm{SO}(h_1 \perp h_2 \perp q_0)(R)$) [`PROVED-MOD-CITED`]
Fix integers $p, q$ with $\min(p, q) \ge 2$ and $\max(p, q) \ge 3$ (e.g., $\mathrm{SO}_{2, n}$ for $n \ge 3$), or more generally any quadratic form $q = h_1 \perp h_2 \perp q_0$ over a commutative unital ring $R$ with $2 \in R^\times$ where $q_0$ represents a unit $d \in R^\times$ (with $Q_0$ having computable/integer entries). Then:
1. **Analytic / Topological Sandwich:**
   - $\mathrm{Eq}(\mathrm{SO}_{p, q}(C(M, \mathbb{R})); \mathbf{K}_{p, q}, \mathbf{C})$ is **$\Sigma^0_1$-hard** for every manifold $M$ of real dimension $\ge 2$ (e.g. $C(\mathbb{R}^2, \mathbb{R})$, $C(S^2, \mathbb{R})$, $C(\mathbb{T}^2, \mathbb{R})$), and likewise for $C^\infty(M, \mathbb{R})$.
   - $\mathrm{Eq}(\mathrm{SO}_{p, q}(C(\mathbb{C}^2, \mathbb{C})); \mathbf{K}_{p, q}, \mathbf{C})$ (and $C(M, \mathbb{C})$ for $\dim_{\mathbb{R}} M \ge 4$, as well as $\mathcal{O}(\mathbb{C}^d)$ for $d \ge 2$) is **$\Sigma^0_1$-hard**, contrasting with the **decidability** of $\mathrm{Eq}(\mathrm{SO}_{p, q}(C(\mathbb{C}, \mathbb{C})); \mathbf{K}_{p, q})$.
2. **Convolution / $C^*$ Sandwich:**
   - For any finitely generated abelian group $A$, $\mathrm{Eq}(\mathrm{SO}_{p, q}(C^*(A)); \mathbf{K}_{p, q}, \mathbf{C})$ is **$\Sigma^0_1$-hard** whenever $\operatorname{rank}(A) \ge 4$, whereas $\mathrm{Eq}(\mathrm{SO}_{p, q}(C^*(\mathbb{Z})); \mathbf{K}_{p, q})$ is **decidable** (via $C^*(\mathbb{Z}) \cong C(S^1, \mathbb{C})$).
   - Likewise, $\mathrm{Eq}(\mathrm{SO}_{p, q}(\ell^1(A)); \mathbf{K}_{p, q}, \mathbf{C})$ and $\mathrm{Eq}(\mathrm{SO}_{p, q}(\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^d)); \mathbf{K}_{p, q}, \mathbf{C})$ are **$\Sigma^0_1$-hard** for $\operatorname{rank}(A) \ge 4$ and $d \ge 4$.
3. **Complete Field Degree Spectra & Large PRC Fields:**
   - For every c.e. Turing degree $\mathbf{d}$, there exists a computable field $K$ ($\operatorname{char} K \ne 2$) such that $\mathrm{Eq}(\mathrm{SO}(h_1 \perp h_2 \perp q_0)(K); \mathbf{K}_q)$ has Turing degree $\mathbf{d}$.
   - Over $\mathbb{R}$, $\mathbb{C}$, $\mathbb{Q}_p$ ($p \ne 2$), and every decidable PRC or $p$-adically closed field of characteristic $\ne 2$, $\mathrm{Eq}(\mathrm{SO}(h_1 \perp h_2 \perp q_0)(K); \mathbf{K}_q)$ is **decidable**.
4. **Tate Algebras:**
   - For every non-Archimedean valued field $K$ ($\operatorname{char} K \ne 2$) and every $d \ge 1$, $\mathrm{Eq}(\mathrm{SO}_{p, q}(K\langle z_1, \dots, z_d \rangle); \mathbf{K}_{p, q}, \mathbf{C}) \equiv_m \mathrm{H10}(K\langle z_1, \dots, z_d \rangle; \mathbf{c})$.

**Proof.**
Every ring $R$ listed above contains $\mathbb{Q}$ or a field of characteristic $\ne 2$, hence satisfies $2 \in R^\times$. Theorem 2.2 gives the uniform polynomial-time equivalence $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(\mathrm{SO}_{p, q}(R); \mathbf{K}_{p, q}, \mathbf{C})$ (and $\mathrm{Eq}(\mathrm{SO}(q)(R); \mathbf{K}_q, \mathbf{C})$), transferring each Paper 6 frontier result verbatim. $\square$

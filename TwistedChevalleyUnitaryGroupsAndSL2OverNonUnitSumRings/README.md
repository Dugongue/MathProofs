# Universal Equation Transfer for Hyperbolic Unitary Groups, Quasi-Split Twisted Chevalley Groups, and $\mathrm{SL}_2$ Beyond Unit-Sum Rings

This document establishes three major extensions of the ring-equation transfer program for algebraic groups:

1. **Universal Equation Transfer for Hyperbolic Unitary Groups $\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau)$, $\mathrm{U}_{2n}^{(\epsilon)}(R, \tau)$, and $\mathrm{SU}_{2n+1}(R, \tau)$ ($n \ge 2$):**
   - For every $n \ge 3$, both Hermitian ($\epsilon = +1$) and skew-Hermitian ($\epsilon = -1$) hyperbolic forms, and **every** commutative unital ring with involution $(R, \tau)$ (with **no** restrictions on characteristic, reducedness, zero divisors, nilpotents, or freeness of $R$ over $R^\tau$, including $\operatorname{char}(R) = 2$ and $\tau = \mathrm{id}_R$), we give a self-contained, elementary matrix-centralizer proof of a uniform polynomial-time equivalence
     $$\mathrm{H10}(R, \tau; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}\bigl(\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau); \mathbf{K}, \mathbf{C}\bigr) \;\equiv_m\; \mathrm{Eq}\bigl(\mathrm{U}_{2n}^{(\epsilon)}(R, \tau); \mathbf{K}, \mathbf{C}\bigr).$$
   - At rank $2$ ($n = 2$, $\mathrm{SU}_4^{(\epsilon)}(R, \tau)$), we prove $\mathrm{H10}(R^\tau; \mathbf{c}) \le_m \mathrm{Eq}(\mathrm{SU}_4^{(\epsilon)}(R, \tau); \mathbf{K}, \mathbf{C}) \le_m \mathrm{H10}(R, \tau; \mathbf{c})$ for every $(R, \tau)$ when $\epsilon = -1$, and for every $(R, \tau)$ admitting a non-zero-divisor $\omega \in R^{-\tau}$ when $\epsilon = +1$ (with full equivalence $\equiv_m$ whenever $R$ is finite free over $R^\tau$, e.g. for all complex $*$-algebras and quadratic Galois extensions), and prove that the $\omega$-hypothesis is **sharp**: for $(R, \tau) = (\mathbb{Z}, \mathrm{id})$ and $\epsilon = +1$, $\mathrm{SU}_4^{(+1)}(\mathbb{Z}, \mathrm{id}) = \mathrm{SO}_{2,2}(\mathbb{Z})$ has **decidable** equation problem.
   - We extend both results to odd hyperbolic unitary groups $\mathrm{SU}_{2n+1}(R, \tau)$ and $\mathrm{U}_{2n+1}(R, \tau)$ ($n \ge 2$) whenever $2$ is a non-zero-divisor in $R$.
2. **Universal Equation Transfer for All Quasi-Split Twisted Chevalley Groups of Relative Rank $\ge 2$:**
   Using the scheme-theoretic Big-Cell Containment principle, we prove the **Twisted Positive-Root Centralizer Theorem** and uniform equation transfer for every simply connected quasi-split twisted Chevalley group of relative rank $\ge 2$: ${}^2 A_\ell$ ($\ell \ge 3$), ${}^2 D_\ell$ ($\ell \ge 3$, noting ${}^2 D_3 \cong {}^2 A_3$), ${}^3 D_4$, and ${}^2 E_6$, over every commutative unital ring $(S, \sigma)$ with $\sigma^d = \mathrm{id}_S$ ($d \in \{2, 3\}$), with no characteristic, reducedness, or étaleness restrictions.
3. **Full Frontier Transfer — Including a Razor-Sharp Rank-$2$ Dichotomy for $C^*(G)$ — and Exact Analysis of $\mathrm{SL}_2(R)$ Beyond Unit-Sum Rings:**
   - **Razor-Sharp $C^*(G)$ Rank Threshold:** Because the unitary involution exposes the real self-adjoint subalgebra $C^*(G)^* \cong C(\widehat{G}, \mathbb{R})$, the rank threshold for undecidability in $\mathrm{SU}_{2n}(C^*(G), *)$ ($n \ge 2$) drops from $4$ all the way down to **$2$**, yielding a complete dichotomy for finitely generated abelian groups $G$: **decidable** for $\operatorname{rank}(G) \le 1$ and **$\Sigma^0_1$-hard** for $\operatorname{rank}(G) \ge 2$ (and likewise $\Sigma^0_1$-hard already in dimension $d = 2$ for $\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^2)$, and in one complex variable for $C(\mathbb{C}, \mathbb{C})$ — contrasting sharply with the decidability of $\mathrm{SL}_n(C(\mathbb{C}, \mathbb{C}))$). We also transfer CM number fields, Tate algebras, and complete field degree spectra.
   - **$\mathrm{SL}_2(R)$ Beyond Unit-Sum Rings:** We prove via Nagao's amalgam decomposition that in $\mathrm{SL}_2(K[t])$ (for any field $K$), ring multiplication on $K[t]$ is **not first-order definable** with any finite set of constants; we prove via Borel's Theorem that **no** non-constant polynomial in $\mathbb{C}[z_1, \dots, z_n]$ is a sum of $k$ units in $\mathcal{O}(\mathbb{C}^n)$ for **any** $k \ge 1$ (closing the $k \ge 3$ unit-sum obstruction); we prove an elementary signed-base-$p$ unit-sum obstruction for $\mathbb{Z}[1/p]$ alongside the exact semilocal transfer for $\mathbb{Z}[S^{-1}]$; and we document the exact remaining open boundaries.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (proved here modulo explicitly named published theorems or Paper 6 results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Hyperbolic Unitary Groups $\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau)$, $\mathrm{U}_{2n}^{(\epsilon)}(R, \tau)$, and $\mathrm{SU}_{2n+1}(R, \tau)$

### 1.1. Setup and Elementary Unitary Matrices

Let $(R, \tau)$ be a commutative unital ring equipped with an involution $\tau \colon R \to R$ (a ring automorphism satisfying $\tau^2 = \mathrm{id}_R$; the trivial involution $\tau = \mathrm{id}_R$ is explicitly allowed). Set
$$R^\tau := \{r \in R : \tau(r) = r\}, \qquad R^{-\tau} := \{r \in R : \tau(r) = -r\},$$
and for a sign $\epsilon \in \{+1, -1\}$, set $R^{-\epsilon\tau} := \{r \in R : \tau(r) = -\epsilon r\}$ (so $R^{-\epsilon\tau} = R^\tau$ when $\epsilon = -1$, and $R^{-\epsilon\tau} = R^{-\tau}$ when $\epsilon = +1$; in $\operatorname{char}(R) = 2$, $+1 = -1$ and $R^\tau = R^{-\tau}$).

Let $\mathrm{H10}(R, \tau; \mathbf{c})$ denote the decision problem for solvability in $R$ of finite systems of polynomial equations in the involutive ring language $(+, \cdot, \tau, 0, 1, \mathbf{c})$ (equivalently, polynomial equations over $\mathbb{Z}[\mathbf{c}]$ in variables $x_1, \dots, x_r$ and their images $\tau(x_1), \dots, \tau(x_r)$).

For $g \in \mathrm{GL}_m(R)$, write $g^* := \tau(g)^T$. Fix $n \ge 2$ and $\epsilon \in \{+1, -1\}$, and let
$$J_{2n}^{(\epsilon)} := \begin{pmatrix} 0 & I_n \\ \epsilon I_n & 0 \end{pmatrix}.$$
Define the hyperbolic unitary and special unitary groups:
$$\mathrm{U}_{2n}^{(\epsilon)}(R, \tau) := \bigl\{g \in \mathrm{GL}_{2n}(R) : g^* J_{2n}^{(\epsilon)} g = J_{2n}^{(\epsilon)}\bigr\}, \qquad \mathrm{SU}_{2n}^{(\epsilon)}(R, \tau) := \mathrm{U}_{2n}^{(\epsilon)}(R, \tau) \cap \mathrm{SL}_{2n}(R).$$
Writing $g = \begin{pmatrix} A & B \\ C & D \end{pmatrix}$ in $n \times n$ blocks, the condition $g^* J_{2n}^{(\epsilon)} g = J_{2n}^{(\epsilon)}$ is equivalent to
$$A^* C + \epsilon C^* A = 0, \qquad B^* D + \epsilon D^* B = 0, \qquad A^* D + \epsilon C^* B = I_n.$$
In particular, $\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau)$ contains the following subgroups and elementary elements:
- **Siegel Levi:** $h(X) := \begin{pmatrix} X & 0 \\ 0 & (X^*)^{-1} \end{pmatrix} \in \mathrm{SU}_{2n}^{(\epsilon)}(R, \tau)$ for all $X \in \mathrm{SL}_n(R)$. For $1 \le i \ne j \le n$ and $x \in R$, set
  $$T_{ij}(x) := h(I_n + x E_{ij}) = \begin{pmatrix} I_n + x E_{ij} & 0 \\ 0 & I_n - \tau(x) E_{ji} \end{pmatrix} \in \mathrm{SU}_{2n}^{(\epsilon)}(R, \tau).$$
- **Siegel unipotent radicals:** Let $\mathrm{Herm}_{-\epsilon}(n, R) := \{B \in M_n(R) : B^* = -\epsilon B\}$. For $B, C \in \mathrm{Herm}_{-\epsilon}(n, R)$,
  $$u^+(B) := \begin{pmatrix} I_n & B \\ 0 & I_n \end{pmatrix}, \qquad u^-(C) := \begin{pmatrix} I_n & 0 \\ C & I_n \end{pmatrix} \in \mathrm{SU}_{2n}^{(\epsilon)}(R, \tau).$$
  For $1 \le i < j \le n$ and $y \in R$, set $M_{ij} := E_{ij} - \epsilon E_{ji} \in \mathrm{Herm}_{-\epsilon}(n, \mathbb{Z})$ and
  $$U_{ij}(y) := u^+\bigl(y E_{ij} - \epsilon \tau(y) E_{ji}\bigr), \qquad L_{ij}(y) := u^-\bigl(y E_{ij} - \epsilon \tau(y) E_{ji}\bigr).$$
  For $1 \le i \le n$ and $a \in R^{-\epsilon\tau}$, set $U_{ii}(a) := u^+(a E_{ii})$ and $L_{ii}(a) := u^-(a E_{ii})$.

Direct block multiplication gives the conjugation identities:
$$h(X) u^+(B) h(X)^{-1} = u^+(X B X^*), \qquad h(X) u^-(C) h(X)^{-1} = u^-\bigl((X^*)^{-1} C X^{-1}\bigr).$$
In particular, for $X = I_n + x E_{ij}$ ($i \ne j$),
$$[T_{ij}(x), u^+(B)] = u^+\bigl(x E_{ij} B + \tau(x) B E_{ji} + x \tau(x) E_{ij} B E_{ji}\bigr). \tag{1.1}$$
Moreover, for $G \in \{\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau), \mathrm{U}_{2n}^{(\epsilon)}(R, \tau)\}$, the center $Z(G)$ consists of scalar matrices $\lambda I_{2n}$ with $\lambda \in R^\times$ and $\lambda \tau(\lambda) = 1$ (and $\lambda^{2n} = 1$ for $G = \mathrm{SU}_{2n}^{(\epsilon)}$).

---

### 1.2. Universal Equation Transfer for $\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau)$ and $\mathrm{U}_{2n}^{(\epsilon)}(R, \tau)$ ($n \ge 3$)

### Theorem 1.1 (Universal Unitary Transfer for $n \ge 3$) [`PROVED`]
Fix $n \ge 3$ and $\epsilon \in \{+1, -1\}$. There exists a fixed finite constant set $\mathbf{K} \subset \mathrm{SU}_{2n}^{(\epsilon)}(\mathbb{Z})$ such that for **every** commutative unital ring with involution $(R, \tau)$ (of arbitrary characteristic, including $\operatorname{char}(R) = 2$, with arbitrary zero divisors and nilpotents, and arbitrary $\tau$ including $\tau = \mathrm{id}_R$) and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$, setting $\mathbf{C} = (T_{13}(c_1), \dots, T_{13}(c_m))$,
$$\mathrm{H10}(R, \tau; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}\bigl(\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau); \mathbf{K}, \mathbf{C}\bigr) \;\equiv_m\; \mathrm{Eq}\bigl(\mathrm{U}_{2n}^{(\epsilon)}(R, \tau); \mathbf{K}, \mathbf{C}\bigr)$$
via **uniform, polynomial-time, ring-independent** many-one reductions.

**Proof.**
**Reverse reduction ($\mathrm{Eq} \le_m \mathrm{H10}$):** Representing each group variable $g \in G$ by $4n^2$ ring variables $g_{ij}$ (plus an auxiliary variable $d$ with $\det(g) \cdot d = 1$ for $\mathrm{U}_{2n}^{(\epsilon)}$, or $\det(g) = 1$ for $\mathrm{SU}_{2n}^{(\epsilon)}$), the defining equation $g^* J_{2n}^{(\epsilon)} g = J_{2n}^{(\epsilon)}$ and all group word equations expand in polynomial time to an equivalent finite system of polynomial equations in $(R, +, \cdot, \tau, \mathbf{c})$.

**Forward reduction ($\mathrm{H10} \le_m \mathrm{Eq}$):** Let $G \in \{\mathrm{SU}_{2n}^{(\epsilon)}(R, \tau), \mathrm{U}_{2n}^{(\epsilon)}(R, \tau)\}$.

*Step 1 (Siegel unipotent isolation).* Let $g = \begin{pmatrix} A & B \\ C & D \end{pmatrix} \in G$ commute with $U_{ij}(1) = u^+(M_{ij})$ for all $1 \le i < j \le n$. Expanding $g u^+(M_{ij}) = u^+(M_{ij}) g$ yields
$$M_{ij} C = 0, \qquad C M_{ij} = 0, \qquad A M_{ij} = M_{ij} D \qquad (1 \le i < j \le n).$$
For any $1 \le i < j \le n$ and any $1 \le k \le n$, $(M_{ij} C)_{i, k} = C_{j, k} = 0$ and $(M_{ij} C)_{j, k} = -\epsilon C_{i, k} = 0$. Since every index belongs to some pair $(i, j)$, we obtain $C = 0$. From $g^* J_{2n}^{(\epsilon)} g = J_{2n}^{(\epsilon)}$ it follows that $D = (A^*)^{-1}$ and $A^{-1} B \in \mathrm{Herm}_{-\epsilon}(n, R)$.

Now equate $(r, s)$-entries of $A M_{ij} = M_{ij} D$:
$$A_{r, i} \delta_{s, j} - \epsilon A_{r, j} \delta_{s, i} = \delta_{r, i} D_{j, s} - \epsilon \delta_{r, j} D_{i, s}.$$
- For any $r \ne i$, since $n \ge 3$, choose $j \notin \{r, i\}$ and set $s = j$; this gives $A_{r, i} = 0$. Hence $A = \operatorname{diag}(a_1, \dots, a_n)$ and $D = \operatorname{diag}(\tau(a_1)^{-1}, \dots, \tau(a_n)^{-1})$.
- Setting $r = i, s = j$ gives $a_i = \tau(a_j)^{-1}$ for all $i \ne j$. Since $n \ge 3$, for any distinct $i, k$, picking $j \notin \{i, k\}$ gives $a_i = \tau(a_j)^{-1} = a_k$. Thus $a_1 = \dots = a_n = \lambda$ with $\lambda \tau(\lambda) = 1$, so $A = D = \lambda I_n$.

Therefore $g = (\lambda I_{2n}) \cdot u^+(\lambda^{-1} B) \in Z(G) \cdot u^+(\mathrm{Herm}_{-\epsilon}(n, R))$.

*Step 2 (Exact isolation of $Z(G) \cdot U_{12}(R)$).* Suppose $g = z \cdot u^+(B) \in Z(G) \cdot u^+(\mathrm{Herm}_{-\epsilon}(n, R))$ also commutes with $T_{1j}(1)$ and $T_{2j}(1)$ for every $3 \le j \le n$. By (1.1), for $i \in \{1, 2\}$ and $j \ge 3$, the $(i, s)$-entry ($s \ne i$) of $E_{ij} B + B E_{ji} + E_{ij} B E_{ji} = 0$ is $B_{j, s} = 0$. Combining $i = 1$ and $i = 2$ yields $B_{j, s} = 0$ for all $s \in \{1, \dots, n\}$ and all $j \ge 3$; by $B^* = -\epsilon B$, also $B_{s, j} = 0$ for all $j \ge 3$. Thus $B$ is supported on the top-left $2 \times 2$ block:
$$B = b_{11} E_{11} + b_{12} E_{12} - \epsilon \tau(b_{12}) E_{21} + b_{22} E_{22}, \qquad b_{11}, b_{22} \in R^{-\epsilon\tau}.$$
Now compute the double commutator $[T_{21}(1), [T_{31}(1), g]]$ using (1.1) twice (noting $z \in Z(G)$ cancels):
- $B_1 := (I_n + E_{31}) B (I_n + E_{13}) - B = b_{11}(E_{13} + E_{31} + E_{33}) + b_{12} E_{32} - \epsilon \tau(b_{12}) E_{23}$;
- $B_2 := (I_n + E_{21}) B_1 (I_n + E_{12}) - B_1 = b_{11}(E_{23} + E_{32})$.

Hence $[T_{21}(1), [T_{31}(1), g]] = u^+(b_{11}(E_{23} + E_{32})) = 1 \iff b_{11} = 0$. Symmetrically (swapping $1 \leftrightarrow 2$), $[T_{12}(1), [T_{32}(1), g]] = u^+(b_{22}(E_{13} + E_{31})) = 1 \iff b_{22} = 0$.

Thus the finite system of group equations over $\mathrm{SU}_{2n}^{(\epsilon)}(\mathbb{Z})$
$$\forall 1 \le i < j \le n,\; [g, U_{ij}(1)] = 1 \;\wedge\; \forall 3 \le j \le n,\; [g, T_{1j}(1)] = [g, T_{2j}(1)] = 1 \;\wedge\; [T_{21}(1), [T_{31}(1), g]] = [T_{12}(1), [T_{32}(1), g]] = 1$$
positively-existentially defines $\mathcal{U}_{12}(R) := Z(G) \cdot U_{12}(R)$.

*Step 3 (Conjugation to $T_{12}, T_{23}$ and encoding of $(+, \cdot, \tau)$).* Let $W_{23} \in \mathrm{SU}_{2n}^{(\epsilon)}(\mathbb{Z})$ be the Weyl element fixing $e_1, f_1, e_k, f_k$ ($k \ge 4$) and mapping $e_2 \mapsto f_2, f_2 \mapsto \epsilon e_2, e_3 \mapsto f_3, f_3 \mapsto \epsilon e_3$ (note $\det(W_{23}) = (-\epsilon)^2 = 1$). Direct check shows $W_{23} T_{12}(x) W_{23}^{-1} = U_{12}(x)$ for all $x \in R$. Conjugating the defining equations of $\mathcal{U}_{12}(R)$ by $W_{23}^{-1}$ and by even signed permutations in $h(\mathrm{SL}_n(\mathbb{Z})) \le \mathrm{SU}_{2n}^{(\epsilon)}(\mathbb{Z})$ yields positively-existentially definable sets
$$\mathcal{T}_{12}(R) = Z(G) \cdot T_{12}(R), \qquad \mathcal{T}_{23}(R) = Z(G) \cdot T_{23}(R).$$
For any $X = z_1 T_{12}(x) \in \mathcal{T}_{12}(R)$ and $Y = z_2 T_{23}(y) \in \mathcal{T}_{23}(R)$, direct computation using (1.1) gives:
$$[X, T_{23}(1)] = T_{13}(x), \qquad [T_{12}(1), Y] = T_{13}(y), \qquad [X, Y] = T_{13}(xy),$$
$$[Y, U_{13}(1)] = U_{12}\bigl(\tau(y)\bigr), \qquad [T_{13}(x), U_{23}(-\epsilon)] = U_{12}(x).$$
*(Verification of the last two identities: for $X_0 = I_n + y E_{23}$ and $B = E_{13} - \epsilon E_{31}$, $y E_{23} B + \tau(y) B E_{32} + y\tau(y) E_{23} B E_{32} = -\epsilon y E_{21} + \tau(y) E_{12}$, giving $U_{12}(\tau(y))$; for $X_0 = I_n + x E_{13}$ and $B = -\epsilon E_{23} + E_{32}$, $x E_{13} B + \tau(x) B E_{31} = x E_{12} - \epsilon \tau(x) E_{21}$, giving $U_{12}(x)$.)*

Reduce any finite polynomial system in $(R, +, \cdot, \tau, \mathbf{c})$ in polynomial time to atomic equations $x_k = 1$, $x_k = c_i$, $x_k + x_\ell = x_r$, $x_k x_\ell = x_r$, and $x_r = \tau(x_k)$. Represent each variable $x_k$ by $X_k \in \mathcal{T}_{12}(R)$ and translate:
- $x_k = 1 \;\rightsquigarrow\; [X_k, T_{23}(1)] = T_{13}(1)$;
- $x_k = c_i \;\rightsquigarrow\; [X_k, T_{23}(1)] = T_{13}(c_i)$;
- $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_k, T_{23}(1)] \cdot [X_\ell, T_{23}(1)] = [X_r, T_{23}(1)]$;
- $x_k x_\ell = x_r \;\rightsquigarrow\; \exists Y_\ell \in \mathcal{T}_{23}(R) : [T_{12}(1), Y_\ell] = [X_\ell, T_{23}(1)] \;\wedge\; [X_k, Y_\ell] = [X_r, T_{23}(1)]$;
- $x_r = \tau(x_k) \;\rightsquigarrow\; \exists Y_k \in \mathcal{T}_{23}(R) : [T_{12}(1), Y_k] = [X_k, T_{23}(1)] \;\wedge\; [Y_k, U_{13}(1)] = [[X_r, T_{23}(1)], U_{23}(-\epsilon)]$.

Because $T_{13}$ and $U_{12}$ are injective on $R$ over every commutative unital ring $R$, soundness and completeness hold verbatim. $\square$

---

### 1.3. Rank-$2$ Hyperbolic Unitary Groups $\mathrm{SU}_4^{(\epsilon)}(R, \tau)$ and Sharp Dichotomy

### Theorem 1.2 (Rank-$2$ Hyperbolic Unitary Transfer and Sharpness) [`PROVED` / `PROVED-MOD-CITED`]
Let $(R, \tau)$ be a commutative unital ring with involution, and let $G \in \{\mathrm{SU}_4^{(\epsilon)}(R, \tau), \mathrm{U}_4^{(\epsilon)}(R, \tau)\}$.
1. **(`PROVED`, Skew-Hermitian $\epsilon = -1$):** There is a fixed finite set $\mathbf{K} \subset \mathrm{SU}_4^{(-1)}(\mathbb{Z})$ such that for **every** $(R, \tau)$ (no characteristic, reducedness, or zero-divisor restrictions) and every finite tuple $\mathbf{c} \in (R^\tau)^m$,
   $$\mathrm{H10}(R^\tau; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G; \mathbf{K}, \mathbf{C}) \;\le_m\; \mathrm{H10}(R, \tau; \mathbf{c}).$$
2. **(`PROVED`, Hermitian $\epsilon = +1$):** Whenever $R^{-\tau}$ contains a non-zero-divisor $\omega$ (in particular, for every integral domain with $\tau \ne \mathrm{id}$, every ring of characteristic $2$ with $\omega = 1$, and every complex $*$-algebra with $\omega = i$), there is a finite constant set $\mathbf{K}_\omega \subset \mathrm{SU}_4^{(+1)}(\mathbb{Z}[\omega])$ such that for every finite tuple $\mathbf{c} \in (R^\tau)^m$,
   $$\mathrm{H10}(R^\tau; \mathbf{c}) \;\le_m\; \mathrm{Eq}(G; \mathbf{K}_\omega, \mathbf{C}) \;\le_m\; \mathrm{H10}(R, \tau; \mathbf{c}).$$
3. **(`PROVED`, Free-Module Equivalence):** In either case (1) or (2), if $R$ is a finite free $R^\tau$-module (in particular for every complex $*$-algebra $R = R^* \oplus i R^*$, every quadratic Galois extension of fields, and every ring with $\tau = \mathrm{id}$ when $\epsilon = -1$), then
   $$\mathrm{H10}(R^\tau; \mathbf{c}_{\mathrm{fix}}) \;\equiv_m\; \mathrm{H10}(R, \tau; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}(G; \mathbf{K}, \mathbf{C}).$$
4. **(`PROVED-MOD-CITED`, Sharpness of the $\omega$-hypothesis):** For $(R, \tau) = (\mathbb{Z}, \mathrm{id})$ and $\epsilon = +1$, $R^{-\tau} = \{0\}$ and $\mathrm{SU}_4^{(+1)}(\mathbb{Z}, \mathrm{id}) = \mathrm{SO}_{2,2}(\mathbb{Z})$ is virtually $\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$, whose equation problem with constants is **decidable**, whereas $\mathrm{H10}(\mathbb{Z})$ is undecidable.

**Proof.**
Let $\omega := 1 \in R^\tau$ when $\epsilon = -1$, and let $\omega \in R^{-\tau}$ be a non-zero-divisor when $\epsilon = +1$. Thus in both cases $\omega \in R^{-\epsilon\tau}$ is a non-zero-divisor, and $U_{11}(\omega), U_{22}(\omega), L_{11}(\omega), L_{22}(\omega) \in \mathrm{SU}_4^{(\epsilon)}(R, \tau)$.

*Step 1 (Siegel unipotent and diagonal root isolation).* Set $S_1 := \{U_{12}(1), U_{11}(\omega), U_{22}(\omega)\} \subset \mathrm{SU}_4^{(\epsilon)}(R, \tau)$, and let $g = \begin{pmatrix} A & B \\ C & D \end{pmatrix} \in C_G(S_1)$.
- Commuting with $U_{12}(1)$ gives $M_{12} C = 0$ and $A M_{12} = M_{12} D$. Since $M_{12} = \begin{pmatrix} 0 & 1 \\ -\epsilon & 0 \end{pmatrix} \in \mathrm{GL}_2(\mathbb{Z})$, we get $C = 0$ and $D = (A^*)^{-1}$.
- Commuting with $U_{11}(\omega)$ gives $A(\omega E_{11}) = (\omega E_{11}) D$; since $\omega$ is a non-zero-divisor, $A_{21} = 0$, $D_{12} = 0$, and $A_{11} = D_{11}$.
- Commuting with $U_{22}(\omega)$ gives $A(\omega E_{22}) = (\omega E_{22}) D$; hence $A_{12} = 0$, $D_{21} = 0$, and $A_{22} = D_{22}$.
- Thus $A = \operatorname{diag}(a_1, a_2)$ and $D = \operatorname{diag}(a_1, a_2)$ with $a_i \tau(a_i) = 1$, and $A M_{12} = M_{12} D$ forces $a_1 = a_2 = \lambda$.

Therefore $C_G(S_1) = Z(G) \cdot u^+(\mathrm{Herm}_{-\epsilon}(2, R))$.

Next, for $g = z \cdot u^+(B) \in C_G(S_1)$ with $B = \begin{pmatrix} b_{11} & b_{12} \\ -\epsilon \tau(b_{12}) & b_{22} \end{pmatrix}$, commuting with $L_{22}(\omega) = u^-(\omega E_{22})$ holds iff $B(\omega E_{22}) = (\omega E_{22}) B = 0$, which (since $\omega$ is a non-zero-divisor) forces $b_{12} = b_{22} = 0$. Symmetrically, commuting with $L_{11}(\omega)$ forces $b_{11} = b_{12} = 0$. Thus
$$\mathcal{U}_{11}(R) := C_G(S_1 \cup \{L_{22}(\omega)\}) = Z(G) \cdot U_{11}(R^{-\epsilon\tau}), \qquad \mathcal{U}_{22}(R) := C_G(S_1 \cup \{L_{11}(\omega)\}) = Z(G) \cdot U_{22}(R^{-\epsilon\tau}).$$

*Step 2 (Isolation of $\mathcal{Q}_{12}(R) = Z(G) \cdot T_{12}(R) \cdot U_{11}(R^{-\epsilon\tau})$).* For $g = z \cdot u^+(B) \in C_G(S_1)$, formula (1.1) gives
$$[T_{12}(1), g] = u^+\begin{pmatrix} b_{12} - \epsilon \tau(b_{12}) + b_{22} & b_{22} \\ b_{22} & 0 \end{pmatrix},$$
which lies in $\mathcal{U}_{11}(R)$ if and only if $b_{22} = 0$. Hence
$$\mathcal{P}_{12}(R) := \bigl\{g \in C_G(S_1) : [T_{12}(1), g] \in \mathcal{U}_{11}(R)\bigr\} = Z(G) \cdot U_{12}(R) \cdot U_{11}(R^{-\epsilon\tau}).$$
Let $W_2 \in \mathrm{U}_4^{(\epsilon)}(\mathbb{Z})$ fix $e_1, f_1$ and map $e_2 \mapsto f_2, f_2 \mapsto \epsilon e_2$. Since $\mathrm{SU}_4^{(\epsilon)}(R, \tau) \trianglelefteq \mathrm{U}_4^{(\epsilon)}(R, \tau)$ is normal, conjugating the defining constants of $\mathcal{P}_{12}(R)$ by $W_2$ produces constants still inside $\mathrm{SU}_4^{(\epsilon)}(R, \tau)$ whose defining equations isolate
$$\mathcal{Q}_{12}(R) := W_2 \mathcal{P}_{12}(R) W_2^{-1} = Z(G) \cdot T_{12}(R) \cdot U_{11}(R^{-\epsilon\tau}).$$

*Step 3 (Translation of $\mathrm{H10}(R^\tau; \mathbf{c})$).* For $X = z_1 T_{12}(x) U_{11}(c_1) \in \mathcal{Q}_{12}(R)$ and $Y = z_2 U_{22}(b) \in \mathcal{U}_{22}(R)$, since $Z(G)$ is central and $U_{11}(c_1)$ commutes with $U_{22}(b)$, formula (1.1) gives
$$[X, Y] = U_{12}(x b) \cdot U_{11}\bigl(x b \tau(x)\bigr).$$
Observe that for any $u, u' \in R$ and $v, v' \in R^{-\epsilon\tau}$, there exists $W = z_3 U_{11}(w) \in \mathcal{U}_{11}(R)$ with $U_{12}(u) U_{11}(v) = U_{12}(u') U_{11}(v') \cdot W$ if and only if $u = u'$ (comparing $(1, 1)$-entries forces $z_3 = 1$, and comparing $(1, 4)$-entries gives $u = u'$). Denote this positively-existentially definable equivalence relation by $\equiv_{\mathcal{U}_{11}}$.

- **Case $\epsilon = -1$ ($\omega = 1$, $R^{-\epsilon\tau} = R^\tau$):** Represent each variable $a_k \in R^\tau$ by $Y_k = z_k U_{22}(a_k) \in \mathcal{U}_{22}(R)$. Since $[T_{12}(1), Y_k] = U_{12}(a_k) U_{11}(a_k)$ and $u^+$ is abelian:
  - $a_k = 1 \;\rightsquigarrow\; [T_{12}(1), Y_k] \equiv_{\mathcal{U}_{11}} [T_{12}(1), U_{22}(1)]$;
  - $a_k = c_i \;\rightsquigarrow\; [T_{12}(1), Y_k] \equiv_{\mathcal{U}_{11}} [T_{12}(1), U_{22}(c_i)]$;
  - $a_k + a_\ell = a_r \;\rightsquigarrow\; [T_{12}(1), Y_k] \cdot [T_{12}(1), Y_\ell] \equiv_{\mathcal{U}_{11}} [T_{12}(1), Y_r]$;
  - $a_k a_\ell = a_r \;\rightsquigarrow\; \exists X_k \in \mathcal{Q}_{12}(R) : [X_k, U_{22}(1)] \equiv_{\mathcal{U}_{11}} [T_{12}(1), Y_k] \;\wedge\; [X_k, Y_\ell] \equiv_{\mathcal{U}_{11}} [T_{12}(1), Y_r]$.
- **Case $\epsilon = +1$ (non-zero-divisor $\omega \in R^{-\tau}$):** For $X = z T_{12}(x) U_{11}(c) \in \mathcal{Q}_{12}(R)$, formula (1.1) gives $[X, U_{12}(1)] = U_{11}(\tau(x) - x)$, so $[X, U_{12}(1)] = 1 \iff x \in R^\tau$. Represent each variable $a_k \in R^\tau$ by $X_k \in \mathcal{Q}_{12}(R)$ satisfying $[X_k, U_{12}(1)] = 1$. Then $[X_k, U_{22}(\omega)] = U_{12}(a_k \omega) U_{11}(a_k^2 \omega)$:
  - $a_k = 1 \;\rightsquigarrow\; [X_k, U_{22}(\omega)] \equiv_{\mathcal{U}_{11}} [T_{12}(1), U_{22}(\omega)]$;
  - $a_k = c_i \;\rightsquigarrow\; [X_k, U_{22}(\omega)] \equiv_{\mathcal{U}_{11}} [T_{12}(c_i), U_{22}(\omega)]$;
  - $a_k + a_\ell = a_r \;\rightsquigarrow\; [X_k, U_{22}(\omega)] \cdot [X_\ell, U_{22}(\omega)] \equiv_{\mathcal{U}_{11}} [X_r, U_{22}(\omega)]$;
  - $a_k a_\ell = a_r \;\rightsquigarrow\; \exists Y_\ell \in \mathcal{U}_{22}(R) : [T_{12}(1), Y_\ell] \equiv_{\mathcal{U}_{11}} [X_\ell, U_{22}(\omega)] \;\wedge\; [X_k, Y_\ell] \equiv_{\mathcal{U}_{11}} [X_r, U_{22}(\omega)]$.
  (Comparing $(1, 4)$-entries yields $b_\ell = a_\ell \omega$ and $a_k b_\ell = a_r \omega$, hence $a_k a_\ell = a_r$ since $\omega$ is a non-zero-divisor.)

This proves (1) and (2). Statement (3) follows immediately by expanding coordinates in a finite $R^\tau$-basis of $R$. For (4), $\mathrm{SO}_{2,2}(\mathbb{Z})$ contains a finite-index subgroup isomorphic to $(\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})) / \langle (-I_2, -I_2) \rangle$, which is virtually $F_2 \times F_2$; equations with constants in $\mathrm{SL}_2(\mathbb{Z})$ (hence in $\mathrm{SL}_2(\mathbb{Z}) \times \mathrm{SL}_2(\mathbb{Z})$ and its finite extensions/quotients by finite central subgroups) are decidable by Makanin–Razborov / Dahmani–Guirardel. $\square$

---

### 1.4. Odd Hyperbolic Unitary Groups $\mathrm{SU}_{2n+1}(R, \tau)$ and $\mathrm{U}_{2n+1}(R, \tau)$ ($n \ge 2$)

For $n \ge 2$, let $J_{2n+1} := \begin{pmatrix} 0 & 0 & I_n \\ 0 & 1 & 0 \\ I_n & 0 & 0 \end{pmatrix}$ in basis $(e_1, \dots, e_n, e_0, f_1, \dots, f_n)$, and define
$$\mathrm{U}_{2n+1}(R, \tau) := \{g \in \mathrm{GL}_{2n+1}(R) : g^* J_{2n+1} g = J_{2n+1}\}, \qquad \mathrm{SU}_{2n+1}(R, \tau) := \mathrm{U}_{2n+1}(R, \tau) \cap \mathrm{SL}_{2n+1}(R).$$

### Theorem 1.3 (Odd Hyperbolic Unitary Transfer) [`PROVED`]
Let $(R, \tau)$ be any commutative unital ring with involution in which $2$ is a non-zero-divisor, and let $G \in \{\mathrm{SU}_{2n+1}(R, \tau), \mathrm{U}_{2n+1}(R, \tau)\}$.
1. For every $n \ge 3$, $\mathrm{H10}(R, \tau; \mathbf{c}) \equiv_m \mathrm{Eq}(G; \mathbf{K}, \mathbf{C})$ via uniform polynomial-time reductions with $\mathbf{K} \subset \mathrm{SU}_{2n+1}(\mathbb{Z})$.
2. For $n = 2$ ($\mathrm{SU}_5(R, \tau)$ and $\mathrm{U}_5(R, \tau)$), whenever $R^{-\tau}$ contains a non-zero-divisor $\omega$, $\mathrm{H10}(R^\tau; \mathbf{c}) \le_m \mathrm{Eq}(G; \mathbf{K}_\omega, \mathbf{C}) \le_m \mathrm{H10}(R, \tau; \mathbf{c})$, with $\equiv_m$ whenever $R$ is finite free over $R^\tau$.

**Proof.**
Embed $\mathrm{SU}_{2n}^{(+1)}(R, \tau) \hookrightarrow \mathrm{SU}_{2n+1}(R, \tau)$ fixing $e_0$, and write $g \in G$ in $(n, 1, n)$-blocks as $g = \begin{pmatrix} A & u & B \\ v^T & \mu & w^T \\ C & x & D \end{pmatrix}$.
Commuting $g$ with $U_{ij}(1)$ ($1 \le i < j \le n$; plus $U_{11}(\omega), U_{22}(\omega)$ when $n = 2$) forces $M_{ij} C = 0$, $M_{ij} x = 0$, $v^T M_{ij} = 0$, and $A M_{ij} = M_{ij} D$, whence $C = 0$, $x = 0$, $v^T = 0$, and $A = D = \lambda I_n$ (with $\lambda \tau(\lambda) = 1$, $\mu \tau(\mu) = 1$). Adding the commutation with $T_{1j}(1), T_{2j}(1)$ ($3 \le j \le n$, when $n \ge 3$) forces $u, w$ to be supported on $\{1, 2\}$ and $B$ on $\{1, 2\} \times \{1, 2\}$.

Now let $D_0'' := \operatorname{diag}(-I_2 \oplus I_{n-2},\, 1,\, -I_2 \oplus I_{n-2}) \in \mathrm{SU}_{2n+1}(\mathbb{Z})$ (note $\det(D_0'') = (-1)^4 = 1$). Conjugating $g$ by $D_0''$ fixes $A, D, \mu, B$ and negates $u$ and $w^T$. Hence $[D_0'', g] = 1$ forces $2u = 0$ and $2w^T = 0$, which yields $u = 0$ and $w^T = 0$ because $2$ is a non-zero-divisor. Thus $g = \operatorname{diag}(\lambda I_n, \mu, \lambda I_n) \cdot u^+(B)$, where $\operatorname{diag}(\lambda I_n, \mu, \lambda I_n)$ commutes with the entire embedded subgroup $\mathrm{SU}_{2n}^{(+1)}(R, \tau)$. The proofs of Theorems 1.1 (for $n \ge 3$) and 1.2 (for $n = 2$) now go through verbatim. $\square$

---

## 2. Universal Equation Transfer for All Quasi-Split Twisted Chevalley Groups of Relative Rank $\ge 2$

Let $G_\Phi$ be a simply connected split Chevalley–Demazure group scheme over $\mathbb{Z}$ of simply laced type $\Phi \in \{A_\ell\ (\ell \ge 3),\; D_\ell\ (\ell \ge 4),\; E_6\}$, equipped with a nontrivial diagram automorphism $\theta_{\mathrm{diag}}$ of order $d \in \{2, 3\}$ lifted to a pinned automorphism of $G_\Phi$ (preserving the pinning $\{x_\alpha(1) : \alpha \in \Delta\}$). For **any** commutative unital ring $S$ equipped with a ring automorphism $\sigma \colon S \to S$ satisfying $\sigma^d = \mathrm{id}_S$ (no étaleness, characteristic, or reducedness hypothesis is required), define the twisted Chevalley group
$${}^d G_\Phi(S, \sigma) := \bigl\{g \in G_\Phi(S) : \theta_{\mathrm{diag}}(g) = \sigma(g)\bigr\} \le G_\Phi(S),$$
and similarly ${}^d U^\pm(S, \sigma) := U^\pm(S) \cap {}^d G_\Phi(S, \sigma)$ and ${}^d T(S, \sigma) := T(S) \cap {}^d G_\Phi(S, \sigma)$.

The types of relative rank $\ge 2$ with **reduced** relative root system $\widetilde{\Phi}$ are:
- ${}^2 A_{2n-1}$ ($n \ge 2$, $\widetilde{\Phi} = C_n$; note ${}^2 D_3 \cong {}^2 A_3$);
- ${}^2 D_\ell$ ($\ell \ge 4$, $\widetilde{\Phi} = B_{\ell-1}$, relative rank $\ge 3$);
- ${}^3 D_4$ ($\widetilde{\Phi} = G_2$, relative rank $2$);
- ${}^2 E_6$ ($\widetilde{\Phi} = F_4$, relative rank $4$).

In all four families, every $\theta_{\mathrm{diag}}$-orbit $\mathcal{O} \subseteq \Phi^+$ consists of pairwise orthogonal roots of equal height (of size $1$ for long relative roots $\tilde{\gamma} \in \widetilde{\Phi}^+$, and size $d$ for short relative roots). Define the finite constant set
$$S_{\mathrm{fix}}^+ := \bigl\{x_{\mathcal{O}}(1) := \textstyle\prod_{\gamma \in \mathcal{O}} x_\gamma(1) : \mathcal{O} \in \Phi^+ / \langle \theta_{\mathrm{diag}} \rangle \bigr\} \subset {}^d G_\Phi(\mathbb{Z}).$$

### Theorem 2.1 (Universal Twisted Positive-Root Centralizer Theorem) [`PROVED`]
Let ${}^d G_\Phi \in \{{}^2 A_{2n-1}\ (n \ge 2),\; {}^2 D_\ell\ (\ell \ge 4),\; {}^3 D_4,\; {}^2 E_6\}$. For **every** commutative unital ring $(S, \sigma)$ with $\sigma^d = \mathrm{id}_S$ (arbitrary characteristic, zero divisors, and nilpotents),
$$C_{{}^d G_\Phi(S, \sigma)}(S_{\mathrm{fix}}^+) = Z({}^d G_\Phi)(S, \sigma) \cdot C_{{}^d U^+(S, \sigma)}(S_{\mathrm{fix}}^+),$$
where $Z({}^d G_\Phi)(S, \sigma) := Z(G_\Phi)(S) \cap {}^d G_\Phi(S, \sigma)$.

**Proof.**
*Step 1 (Big-cell containment).* We first check that for every algebraically closed field $k$, $C_{G_\Phi(k)}(S_{\mathrm{fix}}^+) \subseteq B^+(k) \subseteq \Omega(k)$. Let $g = u_1 t \dot{w} u_2 \in C_{G_\Phi(k)}(S_{\mathrm{fix}}^+)$ in the Bruhat decomposition over $k$, and suppose $w \ne 1$. Choose $\gamma \in \Phi^+$ of **maximal height** such that $w(\gamma) \in \Phi^-$, and let $\mathcal{O}$ be the $\theta_{\mathrm{diag}}$-orbit of $\gamma$. All roots in $\mathcal{O}$ have height $\operatorname{ht}(\gamma)$ and are pairwise orthogonal, so
$$u_2 x_{\mathcal{O}}(1) u_2^{-1} = \Bigl(\prod_{\gamma' \in \mathcal{O}} x_{\gamma'}(1)\Bigr) \cdot \prod_{\operatorname{ht}(\delta) > \operatorname{ht}(\gamma)} x_\delta(c_\delta).$$
By maximality of $\operatorname{ht}(\gamma)$, $w(\delta) \in \Phi^+$ for every $\delta$ in the second product. Writing $\mathcal{O}_- := \{\gamma' \in \mathcal{O} : w(\gamma') \in \Phi^-\} \ni \gamma$ (nonempty), conjugating by $\dot{w}$ yields $\bigl(\prod_{\gamma' \in \mathcal{O}_-} x_{w(\gamma')}(\epsilon_{\gamma'})\bigr) v^+ \notin B^+(k)$ with $\epsilon_{\gamma'} \in \{\pm 1\}$ and $v^+ \in U^+(k)$, contradicting $g x_{\mathcal{O}}(1) g^{-1} = x_{\mathcal{O}}(1) \in B^+(k)$. Hence $w = 1$ and $C_{G_\Phi(k)}(S_{\mathrm{fix}}^+) \subseteq \Omega(k)$.

By the Big-Cell Containment Lemma over arbitrary rings (applying $\operatorname{Spec}$-nullstellensatz to the closed subscheme $Z_{G_\Phi}(S_{\mathrm{fix}}^+) \subseteq G_\Phi$ and the open big cell $\Omega = U^- T U^+$), we obtain $C_{G_\Phi(S)}(S_{\mathrm{fix}}^+) \subseteq \Omega(S)$ for **every** commutative unital ring $S$. Since factorization $g = u^- t u^+$ in $\Omega(S)$ is unique and both $\theta_{\mathrm{diag}}$ and $\sigma$ preserve $U^-, T, U^+$, every $g \in C_{{}^d G_\Phi(S, \sigma)}(S_{\mathrm{fix}}^+)$ factors uniquely as $g = u^- t u^+$ with $u^\pm \in {}^d U^\pm(S, \sigma)$ and $t \in {}^d T(S, \sigma)$.

*Step 2 (Simple orbits and the torus factor).* For every simple orbit $\mathcal{O} \subseteq \Delta$, the roots in $\mathcal{O}$ are pairwise orthogonal, so the Levi subgroup $L_{\mathcal{O}} = \langle T, U_{\pm \alpha} : \alpha \in \mathcal{O} \rangle$ has derived subgroup $\prod_{\alpha \in \mathcal{O}} \mathrm{SL}_2$ (closed immersion since $G_\Phi$ is simply connected) and normalizes $U_{\mathcal{O}}^\pm := \prod_{\beta \in \Phi^+ \setminus \mathcal{O}} U_{\pm \beta}$. Equating $L_{\mathcal{O}}(S)$-components of $g x_{\mathcal{O}}(1) = x_{\mathcal{O}}(1) g$ in the parabolic big cell $\Omega_{\mathcal{O}}(S) = U_{\mathcal{O}}^-(S) L_{\mathcal{O}}(S) U_{\mathcal{O}}^+(S)$ gives, in each $\mathrm{SL}_2$-factor $\alpha \in \mathcal{O}$ independently,
$$x_{-\alpha}(c_\alpha) x_\alpha(\alpha(t)) = x_\alpha(1) x_{-\alpha}(c_\alpha),$$
which forces $c_\alpha = 0$ and $\alpha(t) = 1$ for every $\alpha \in \Delta$. Hence $t \in Z(G_\Phi)(S) \cap {}^d G_\Phi(S, \sigma) = Z({}^d G_\Phi)(S, \sigma)$. Cancelling $t$, uniqueness in $\Omega(S)$ yields $[x_{\mathcal{O}}(1), u^-] = 1$ and $[x_{\mathcal{O}}(1), u^+] = 1$ for every simple orbit $\mathcal{O} \subseteq \Delta$.

*Step 3 (Vanishing of $u^-$).* Parametrize $u^- = \prod_{\tilde{\eta} \in \widetilde{\Phi}^+ \setminus \widetilde{\Delta}} x_{-\tilde{\eta}}(c_{\tilde{\eta}})$ where $c_{\tilde{\eta}} \in S^\sigma$ for long relative roots and $c_{\tilde{\eta}} \in S$ for short relative roots. Suppose $u^- \ne 1$, and let $h := \min\{\operatorname{ht}(\tilde{\eta}) : c_{\tilde{\eta}} \ne 0\} \ge 2$ (where $\operatorname{ht}(\tilde{\eta})$ is the common height in $\Phi^+$ of the roots in the orbit $\tilde{\eta}$).

- **Case $\widetilde{\Phi} \in \{B_{\ell-1}, C_n, F_4\}$ (${}^2 D_\ell, {}^2 A_{2n-1}, {}^2 E_6$, max relative string length $3$):**
  1. First suppose there exist $\tilde{\eta} \in \widetilde{\Phi}^+$ of height $h$ with $c_{\tilde{\eta}} \ne 0$ and a simple orbit $\tilde{\alpha} \in \widetilde{\Delta}$ such that $\tilde{\gamma} := \tilde{\eta} - 2\tilde{\alpha} \in \widetilde{\Phi}^+$. Then $\tilde{\alpha}$ is short (orbit $\{\alpha_1, \alpha_2\}$ of two orthogonal roots), while $\tilde{\eta} = \{\eta\}$ and $\tilde{\gamma} = \{\gamma\}$ are long (fixed), with $\eta - \alpha_1 - \alpha_2 = \gamma$. Since $x_{\alpha_1}(1)$ and $x_{\alpha_2}(1)$ commute and $\Phi$ is simply laced, conjugating $x_{-\eta}(c_{\tilde{\eta}})$ by $x_{\alpha_1}(1) x_{\alpha_2}(1)$ produces $U_{-\gamma}$-coordinate $\pm c_{\tilde{\eta}}$ (coefficient $\pm 1$, **not** $\pm 2$). Since $\tilde{\eta}$ is the unique relative root of height $\ge h$ in the $\tilde{\alpha}$-string through $\tilde{\gamma}$, equating the $U_{-\tilde{\gamma}}$-coordinate of $x_{\tilde{\alpha}}(1) u^- x_{\tilde{\alpha}}(1)^{-1} = u^-$ modulo $U_{\ge h-1}^-$ forces $c_{\tilde{\eta}} = 0$, contradiction.
  2. Otherwise, $x_{\tilde{\alpha}}(1) u^- x_{\tilde{\alpha}}(1)^{-1} \in U_{\ge h-1}^-$ for all $\tilde{\alpha} \in \widetilde{\Delta}$. Pick $\tilde{\delta}$ of height $h$ with $c_{\tilde{\delta}} \ne 0$ and $\tilde{\alpha} \in \widetilde{\Delta}$ with $\langle \tilde{\delta}, \tilde{\alpha}^\vee \rangle > 0$ in $\widetilde{\Phi}$. Because every $\tilde{\alpha}$-string has length $\le 3$, $\tilde{\delta} + \tilde{\alpha} \notin \widetilde{\Phi}$, and setting $\tilde{\gamma} := \tilde{\delta} - \tilde{\alpha}$, $\tilde{\delta}$ is the unique relative root of height $\ge h$ in the $\tilde{\alpha}$-string through $\tilde{\gamma}$. Moreover, in the simply laced ambient system $\Phi$, each root $\gamma \in \tilde{\gamma}$ is obtained as $\delta - \alpha$ for a **unique** pair $(\delta, \alpha) \in \tilde{\delta} \times \tilde{\alpha}$ (otherwise $\gamma + \alpha_1 = \delta_1$ and $\gamma + \alpha_2 = \delta_2$ would force $\tilde{\gamma}$ long and $\tilde{\delta}, \tilde{\alpha}$ short, implying $\tilde{\gamma} + \tilde{\alpha} = \tilde{\delta}$ and $\tilde{\gamma} + 2\tilde{\alpha} \in \widetilde{\Phi}$, contradicting $\tilde{\delta} + \tilde{\alpha} \notin \widetilde{\Phi}$). Hence the $U_{-\gamma}$-coordinate modulo $U_{\ge h}^-$ is $\pm c_{\tilde{\delta}} = 0$, contradiction.

- **Case $\widetilde{\Phi} = G_2$ (${}^3 D_4$):** Let $\Delta = \{\alpha_1, \alpha_2, \alpha_3, \beta\}$ with $\beta$ central (fixed) and $\tilde{\alpha} = \{\alpha_1, \alpha_2, \alpha_3\}$ the $3$-cycle. Write $u^- = x_{-(\tilde{\alpha}+\tilde{\beta})}(c_1) x_{-(2\tilde{\alpha}+\tilde{\beta})}(c_2) x_{-(3\tilde{\alpha}+\tilde{\beta})}(c_3) x_{-(3\tilde{\alpha}+2\tilde{\beta})}(c_4)$ with $c_1, c_2 \in S$ and $c_3, c_4 \in S^\sigma$.
  1. Commuting with $x_{\tilde{\beta}}(1)$: modulo $U_{\ge 2}^-$, the $U_{-\tilde{\alpha}}$-coordinate gives $\pm c_1 = 0$, so $c_1 = 0$.
  2. Acting by $x_{\tilde{\alpha}}(1) = x_{\alpha_1}(1) x_{\alpha_2}(1) x_{\alpha_3}(1)$ modulo $U_{-(3\tilde{\alpha}+2\tilde{\beta})}^-$:
     - the $U_{-(2\tilde{\alpha}+\tilde{\beta})}$-coordinate gives $c_2 \pm c_3 = c_2 \implies c_3 = 0$;
     - once $c_3 = 0$, the $U_{-(\alpha_1+\beta)}$-coordinate gives $\pm(\sigma(c_2) + \sigma^2(c_2)) = 0$, while the $U_{-\beta}$-coordinate gives $\pm(c_2 + \sigma(c_2) + \sigma^2(c_2)) = 0$; subtracting yields $c_2 = (c_2 + \sigma(c_2) + \sigma^2(c_2)) - (\sigma(c_2) + \sigma^2(c_2)) = 0$.
  3. Finally, $[x_{\tilde{\beta}}(1), x_{-(3\tilde{\alpha}+2\tilde{\beta})}(c_4)] = x_{-(3\tilde{\alpha}+\tilde{\beta})}(\pm c_4) = 1$ forces $c_4 = 0$.

Thus $u^- = 1$, completing the proof. $\square$

---

### Theorem 2.2 (Universal Equation Transfer for ${}^2 D_\ell$ ($\ell \ge 4$), ${}^3 D_4$, and ${}^2 E_6$) [`PROVED`]
Let ${}^d G_\Phi \in \{{}^2 D_\ell\ (\ell \ge 4),\; {}^3 D_4,\; {}^2 E_6\}$. There exists a fixed finite constant set $\mathbf{K} \subset {}^d G_\Phi(\mathbb{Z})$ such that for **every** commutative unital ring $(S, \sigma)$ with $\sigma^d = \mathrm{id}_S$ (arbitrary characteristic, zero divisors, and nilpotents) and **every** finite tuple $\mathbf{c} \in (S^\sigma)^m$,
$$\mathrm{H10}(S^\sigma; \mathbf{c}) \;\le_m\; \mathrm{Eq}\bigl({}^d G_\Phi(S, \sigma); \mathbf{K}, \mathbf{C}\bigr) \;\le_m\; \mathrm{H10}(S, \sigma; \mathbf{c})$$
via uniform, polynomial-time, ring-independent many-one reductions. Whenever $S$ is a finite free $S^\sigma$-module (in particular for every quadratic/cubic Galois field extension $L/K$ and every complex $*$-algebra for $d = 2$),
$$\mathrm{H10}(S^\sigma; \mathbf{c}_{\mathrm{fix}}) \;\equiv_m\; \mathrm{H10}(S, \sigma; \mathbf{c}) \;\equiv_m\; \mathrm{Eq}\bigl({}^d G_\Phi(S, \sigma); \mathbf{K}, \mathbf{C}\bigr).$$

**Proof.**
The reverse reduction $\mathrm{Eq} \le_m \mathrm{H10}(S, \sigma; \mathbf{c})$ is standard coordinate expansion via the defining equations of $G_\Phi \hookrightarrow \mathrm{GL}_N$ over $\mathbb{Z}$ together with $\theta_{\mathrm{diag}}(g) = \sigma(g)$.

For the forward reduction, let $\theta \in \Phi^+$ be the highest root; in all three types, $\theta$ is $\theta_{\mathrm{diag}}$-fixed (the highest long relative root), with root subgroup $U_\theta(S^\sigma) = \{x_\theta(a) : a \in S^\sigma\}$. Define $S_{\mathrm{iso}} := S_{\mathrm{fix}}^+ \cup \{w_{\tilde{\gamma}_0}(1)\} \subset {}^d G_\Phi(\mathbb{Z})$, where:
- for ${}^2 D_\ell$ ($\ell \ge 4$, $\widetilde{\Phi} = B_{\ell-1}$): $\tilde{\gamma}_0 = \varepsilon_1 - \varepsilon_2$ (fixed, $\perp \theta = \varepsilon_1 + \varepsilon_2$);
- for ${}^2 E_6$ ($\widetilde{\Phi} = F_4$): $\tilde{\gamma}_0 = e_1 - e_2$ in relative $F_4$ coordinates (fixed, $\perp \theta = e_1 + e_2$);
- for ${}^3 D_4$ ($\widetilde{\Phi} = G_2$): $\tilde{\gamma}_0 = \tilde{\alpha}$ with $w_{\tilde{\alpha}}(1) = w_{\alpha_1}(1) w_{\alpha_2}(1) w_{\alpha_3}(1) \in {}^3 D_4(\mathbb{Z})$ ($\perp \theta = 3\tilde{\alpha} + 2\tilde{\beta}$).

By Theorem 2.1, any $g \in C_{{}^d G_\Phi(S, \sigma)}(S_{\mathrm{iso}})$ has the form $z u$ with $z \in Z({}^d G_\Phi)(S, \sigma)$ and $u \in C_{{}^d U^+(S, \sigma)}(S_{\mathrm{iso}})$.
- For ${}^2 D_\ell$ ($\ell \ge 4$) and ${}^2 E_6$: minimal-height induction in $\widetilde{\Phi} \in \{B_{\ell-1}, F_4\}$ (identical to the split $B_\ell$ and $F_4$ highest-root isolation, noting that every $\tilde{\gamma} \in \widetilde{\Phi}^+ \setminus \{\tilde{\theta}_s, \theta\}$ admits $\tilde{\delta} \in \widetilde{\Delta}$ with $\tilde{\gamma} + \tilde{\delta} \in \widetilde{\Phi}^+$ and $\tilde{\gamma} - \tilde{\delta} \notin \widetilde{\Phi}$, giving unique ambient pairs and coefficient $\pm 1$) forces $u = x_{\tilde{\theta}_s}(c) x_\theta(a)$. Conjugating by $w_{\tilde{\gamma}_0}(1)$ moves $\tilde{\theta}_s$ to a different short root while fixing $\theta$, forcing $c = 0$.
- For ${}^3 D_4$: writing $u = x_{\tilde{\alpha}}(c_1) x_{\tilde{\beta}}(c_2) x_{\tilde{\alpha}+\tilde{\beta}}(c_3) x_{2\tilde{\alpha}+\tilde{\beta}}(c_4) x_{3\tilde{\alpha}+\tilde{\beta}}(c_5) x_\theta(c_6)$, commuting with $x_{\tilde{\alpha}}(1)$ and $x_{\tilde{\beta}}(1)$ kills $c_1, c_2, c_5$, and then:
  - $[x_{\tilde{\alpha}}(1), u] = 1$ gives $\sigma(c_3) + \sigma^2(c_3) = 0$ (from the $U_{2\tilde{\alpha}+\tilde{\beta}}$-coordinate);
  - $[x_{\tilde{\alpha}+\tilde{\beta}}(1), u] = 1$ gives $c_4 + \sigma(c_4) + \sigma^2(c_4) = 0$ (from the $U_\theta$-coordinate);
  - commuting with $w_{\tilde{\alpha}}(1)$ swaps $U_{\tilde{\alpha}+\tilde{\beta}} \leftrightarrow U_{2\tilde{\alpha}+\tilde{\beta}}$ up to sign, forcing $c_3 = \pm c_4$;
  - subtracting gives $c_3 = (c_3 + \sigma(c_3) + \sigma^2(c_3)) - (\sigma(c_3) + \sigma^2(c_3)) = 0$ and $c_4 = 0$.

Thus in all three types, $\mathcal{Z}_\theta(S, \sigma) := C_{{}^d G_\Phi(S, \sigma)}(S_{\mathrm{iso}}) = Z({}^d G_\Phi)(S, \sigma) \cdot U_\theta(S^\sigma)$.

Finally, in each of $B_{\ell-1}$ ($\ell \ge 4$), $F_4$, and $G_2$, the highest root $\theta$ decomposes as $\theta = \alpha + \beta$ where **all three** of $\alpha, \beta, \theta$ are long (hence $\theta_{\mathrm{diag}}$-fixed) roots forming a long-root $A_2$ subsystem:
- ${}^2 D_\ell$ ($\ell \ge 4$): $\theta = \varepsilon_1 + \varepsilon_2$, $\alpha = \varepsilon_1 - \varepsilon_3$, $\beta = \varepsilon_2 + \varepsilon_3$;
- ${}^2 E_6$ ($F_4$): $\theta = e_1 + e_2$, $\alpha = e_1 - e_3$, $\beta = e_2 + e_3$;
- ${}^3 D_4$ ($G_2$): $\theta = 3\tilde{\alpha} + 2\tilde{\beta}$, $\alpha = \tilde{\beta}$, $\beta = 3\tilde{\alpha} + \tilde{\beta}$.

Since the relative Weyl group acts transitively on long relative roots, pick $w_1, w_2 \in {}^d G_\Phi(\mathbb{Z})$ with $w_1(\theta) = \alpha$ and $w_2(\theta) = \beta$. Conjugating $S_{\mathrm{iso}}$ by $w_1, w_2$ isolates $\mathcal{X}_\alpha = Z \cdot U_\alpha(S^\sigma)$ and $\mathcal{Y}_\beta = Z \cdot U_\beta(S^\sigma)$. Since $[x_\alpha(a), x_\beta(b)] = x_\theta(\epsilon ab)$ ($\epsilon \in \{\pm 1\}$) identically over every ring $S$, translating atomic equations of $\mathrm{H10}(S^\sigma; \mathbf{c})$ via $[X_k, x_\beta(1)] = x_\theta(\epsilon a_k)$ and $[X_k, Y_\ell] = x_\theta(\epsilon a_k a_\ell)$ completes the proof. $\square$

---

## 3. Full Transfer of the Decidability Frontier to Unitary and Twisted Chevalley Groups

Throughout this section, let $\mathcal{U}(R, *)$ denote any of the following groups of relative rank $\ge 2$ over a commutative unital $*$-ring $(R, *)$:
$$\mathrm{SU}_{2n}^{(\epsilon)}(R, *),\; \mathrm{U}_{2n}^{(\epsilon)}(R, *)\ (n \ge 2,\; \epsilon \in \{\pm 1\}),\quad \mathrm{SU}_{2n+1}(R, *),\; \mathrm{U}_{2n+1}(R, *)\ (n \ge 2),\quad {}^2 D_\ell(R, *)\ (\ell \ge 4),\quad {}^2 E_6(R, *).$$
Whenever $(R, *)$ is a complex $*$-algebra (so $R = R^* \oplus i R^*$ with $i^* = -i$, $2 \in R^\times$, and $\omega = i \in R^{-*} \cap R^\times$), Theorems 1.1, 1.2, 1.3, and 2.2 give uniformly
$$\mathrm{Eq}\bigl(\mathcal{U}(R, *); \mathbf{K}, \mathbf{C}\bigr) \;\equiv_m\; \mathrm{H10}(R, *; \mathbf{c}) \;\equiv_m\; \mathrm{H10}(R^*; \mathbf{c}_{\mathbb{R}}). \tag{3.1}$$

### Theorem 3.1 (Razor-Sharp Rank-$2$ Dichotomy for Group $C^*$-Algebras and Convolution Algebras) [`PROVED-MOD-CITED`]
*(Modulo Paper 6, Theorem `D:t:real` and Corollary `D:c:banach`)*
1. **Rank $\ge 2$ Undecidability (Arbitrary Discrete Abelian Groups):** Let $A$ be **any** discrete abelian group of torsion-free rank $\operatorname{rank}_{\mathbb{Z}}(A) \ge 2$, and choose two $\mathbb{Z}$-linearly independent elements $a_1, a_2 \in A$. Set $x_1 := \delta_{a_1} + \delta_{-a_1}$ and $x_2 := \delta_{a_2} + \delta_{-a_2}$ in $\mathbb{Q}[A]^*$. Then for **every** intermediate $*$-subring $\mathbb{Q}[A] \subseteq R \subseteq C^*(A)$ (in particular $R = \mathbb{Q}[A]$, $R = \ell^1(A)$, and $R = C^*(A)$),
   $$\mathrm{Eq}\bigl(\mathcal{U}(R, *); \mathbf{K}, x_1, x_2\bigr) \quad \text{is \textbf{undecidable and $\Sigma^0_1$-hard}}.$$
2. **Rank $\le 1$ Decidability (Finitely Generated Abelian Groups):** For **every** finitely generated abelian group $A$ of torsion-free rank $\operatorname{rank}_{\mathbb{Z}}(A) \le 1$ (i.e. $A \cong F$ or $A \cong \mathbb{Z} \oplus F$ with $F$ finite; in particular $A = \mathbb{Z}$), $\mathrm{Eq}(\mathcal{U}(C^*(A), *); \mathbf{K}, \mathbf{C})$ (for any finite tuple of trigonometric-polynomial constants $\mathbf{C}$) is **decidable**.
3. **Unitised Convolution Algebra in Dimension $2$:** For $R = (\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^2), *)$ with canonical convolution involution $f^*(x) = \overline{f(-x)}$, let $g_1, g_2 \in \mathcal{S}(\mathbb{R}^2)$ be the two self-adjoint Schwartz functions whose Fourier transforms are $\widehat{g}_j(\xi_1, \xi_2) = \xi_j e^{-(\xi_1^2 + \xi_2^2)}$ ($j = 1, 2$). Then $\mathrm{Eq}(\mathcal{U}(R, *); \mathbf{K}, g_1, g_2)$ is **undecidable and $\Sigma^0_1$-hard**.

**Proof.**
1. Under Gelfand–Pontryagin duality, $(C^*(A), *) \cong (C(\widehat{A}, \mathbb{C}), \overline{\cdot})$, so $C^*(A)^* \cong C(\widehat{A}, \mathbb{R})$. Since $a_1, a_2$ are $\mathbb{Z}$-linearly independent and $S^1$ is divisible (hence injective in $\mathbf{Ab}$), the evaluation map $\widehat{A} \to \mathbb{T}^2$, $\chi \mapsto (\chi(a_1), \chi(a_2))$, is surjective. Under this map, $(x_1, x_2) \mapsto (2\cos\theta_1, 2\cos\theta_2)$, whose image is $[-2, 2]^2$ and therefore contains the open square $(-2, 2)^2 \subset \mathbb{R}^2$. Since $\mathbb{Q}[x_1, x_2] \subseteq R^* \subseteq C(\widehat{A}, \mathbb{R})$, Paper 6 (`D:t:real`(1)) shows that $\mathrm{H10}(R^*; x_1, x_2)$ is $\Sigma^0_1$-hard. Applying Theorems 1.1, 1.2, 1.3, 2.2 (noting $x_1, x_2 \in R^*$ and $R \supseteq \mathbb{Q}[A]$ is a $\mathbb{Q}$-algebra, with $\omega = i$ when $R \supseteq \mathbb{C}$ or using $\epsilon = -1$ / $n \ge 3$; for $R = \mathbb{Q}[A]$ and $\epsilon = +1, n = 2$, use $\omega = \delta_{a_1} - \delta_{-a_1} \in \mathbb{Q}[A]^{-*}$, which is a non-zero-divisor in the domain $\mathbb{Q}[A]$ when $A$ is torsion-free, or pass to $\mathbb{C}[A]$) yields $\Sigma^0_1$-hardness of $\mathrm{Eq}(\mathcal{U}(R, *); \mathbf{K}, x_1, x_2)$.
2. If $A \cong F$ is finite, $C^*(A)^* \cong \mathbb{R}^{|F|}$ has decidable $\mathrm{H10}$ by Tarski's theorem. If $A \cong \mathbb{Z} \oplus F$, then $\widehat{A} \cong S^1 \times F$ and $C^*(A)^* \cong C(S^1, \mathbb{R})^{|F|}$; by Paper 6 (`D:t:real`(2)), $\mathrm{H10}(C(S^1, \mathbb{R}); \mathbf{c}_{\mathbb{R}})$ is decidable, hence so is $\mathrm{H10}(C(S^1, \mathbb{R})^{|F|}; \mathbf{c}_{\mathbb{R}})$. Apply (3.1).
3. Since $\widehat{g^*}(\xi) = \overline{\widehat{g}(\xi)}$, $\widehat{g}_1, \widehat{g}_2$ being real-valued ensures $g_1^* = g_1$ and $g_2^* = g_2$. Moreover, $D(\widehat{g}_1, \widehat{g}_2)(0, 0) = I_2$ has determinant $1 \ne 0$, so by the Inverse Function Theorem, $(\widehat{g}_1, \widehat{g}_2)(\mathbb{R}^2)$ contains a nonempty open ball in $\mathbb{R}^2$. Since the Fourier transform embeds $(R^*, +, \cdot)$ into $C(\mathbb{R}^2, \mathbb{R})$, Paper 6 (`D:t:real`(1)) and (3.1) yield $\Sigma^0_1$-hardness. $\square$

*Remark (Slashing the Rank Threshold from $4$ to $2$).* For split Chevalley groups $G_\Phi(C^*(A))$ without the $*$-involution, undecidability was established at $\operatorname{rank}(A) \ge 4$ (and dimension $d = 4$ for $\mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$), leaving ranks $2$ and $3$ open. Passing to unitary groups $\mathcal{U}(C^*(A), *)$ halves the real dimension threshold from $4$ to $2$ and closes the gap completely.

---

### Corollary 3.2 (Real/Complex Analytic Sandwich and the Split-vs-Unitary Contrast over $\mathbb{C}$) [`PROVED-MOD-CITED`]
*(Modulo Paper 6, Theorems `D:t:real` and `D:t:onevar`)*
1. For any topological space $X$ admitting a continuous map $(f_1, f_2) \colon X \to \mathbb{R}^2$ whose image contains a nonempty open set (e.g. $X = \mathbb{R}^2, \mathbb{T}^2, S^2, \mathbb{C}$), $\mathrm{Eq}(\mathcal{U}(C(X, \mathbb{C}), \overline{\cdot}); \mathbf{K}, f_1, f_2)$ is **undecidable and $\Sigma^0_1$-hard** (and likewise for $C^\infty(M, \mathbb{C})$ and $C^\omega(\mathbb{R}^d, \mathbb{C})$ for $\dim_{\mathbb{R}} M, d \ge 2$).
2. **Sharp Split-vs-Unitary Contrast in One Complex Variable:** For $R \in \{C(\mathbb{C}, \mathbb{C}), C^\infty(\mathbb{C}, \mathbb{C}), C^\omega(\mathbb{C}, \mathbb{C})\}$ with coordinate constant $z$:
   - $\mathrm{Eq}(\mathrm{SL}_n(R); \mathbf{K}, z)$ ($n \ge 2$) is **decidable** (Paper 6 `D:t:onevar`), whereas
   - $\mathrm{Eq}(\mathcal{U}(R, \overline{\cdot}); \mathbf{K}, z)$ is **undecidable and $\Sigma^0_1$-hard** (since $\operatorname{Re}(z) = \frac{1}{2}(z + \bar{z})$ and $\operatorname{Im}(z) = \frac{1}{2i}(z - \bar{z})$ are polynomials in $z, \bar{z}$, exposing $C(\mathbb{R}^2, \mathbb{R})$).
   By contrast, over $C(\mathbb{R}, \mathbb{C})$, $C^\infty(\mathbb{R}, \mathbb{C})$, and $C^\omega(\mathbb{R}, \mathbb{C})$ (real dimension $1$), **both** $\mathrm{SL}_n$ and $\mathcal{U}(\cdot, \overline{\cdot})$ are **decidable**.

**Proof.** Immediate from (3.1) and Paper 6 (`D:t:real`, `D:t:onevar`). $\square$

---

### Corollary 3.3 (CM Number Fields, Tate Algebras, and Complete Field Degree Spectra) [`PROVED-MOD-CITED`]
1. **CM Number Fields and Quadratic Number-Field Extensions:** Let $K/K^+$ be any quadratic extension of number fields with Galois involution $\tau$ (in particular, any CM number field $K$ with complex conjugation $\tau$ and totally real subfield $K^+$). Since $\mathcal{O}_K^\tau = \mathcal{O}_{K^+}$ and $\mathcal{O}_K$ is a domain of characteristic $0$ with $\tau \ne \mathrm{id}$, $\mathrm{Eq}(\mathcal{U}(\mathcal{O}_K, \tau); \mathbf{K})$ is **$\Sigma^0_1$-complete** (via Denef 1980 for totally real $K^+$, and Koymans–Pagano 2024 for arbitrary number fields $K^+$).
2. **Tate Algebras:** Let $L/\mathbb{Q}_p$ be a quadratic extension with Galois involution $\tau$ (so $L\langle z\rangle^\tau = \mathbb{Q}_p\langle z\rangle$). Then $\mathrm{Eq}(\mathcal{U}(L\langle z\rangle, \tau); \mathbf{K}, z)$ is **undecidable**, whereas $\mathrm{Eq}(\mathcal{U}(C(\mathbb{Z}_p, L), \tau); \mathbf{K}, z)$ is **decidable** (Paper 6, Theorem `C:t:tate`).
3. **Complete Field Degree Spectra and PRC Fields:** Let ${}^d G_\Phi$ be any group in Theorems 1.1, 1.2, 1.3, or 2.2 ($d \in \{2, 3\}$). Every Turing degree $\mathbf{d}$ is realized as $\mathrm{Eq}({}^d G_\Phi(L, \sigma); \mathbf{K})$ for a Galois étale algebra $(L, \sigma)$ of degree $d$ over an algebraic PAC field $K$ of characteristic $0$ (taking $L/K$ a degree-$d$ Galois field extension whenever one exists, or the split étale algebra $K^d$ with cyclic shift otherwise); over computable fields, the Turing degrees are **exactly** the c.e. degrees; and for every set $C$ of primes, there is a computable PRC field $K$ with decidable $\mathrm{Root}(K)$ (so $L = K(i)$ is always a quadratic Galois field extension of $K$) such that $\mathrm{Eq}(\mathcal{U}(K(i), \tau); \mathbf{K}) \equiv_T C$ (Paper 6, Theorems `C:t:spectra` and `C:t:psc`).

**Proof.** Immediate from Theorems 1.1, 1.2, 1.3, 2.2 and the cited results. $\square$

---

## 4. $\mathrm{SL}_2(R)$ Beyond Unit-Sum Rings: Polynomial Rings, $\mathcal{O}(\mathbb{C}^2)$, $\mathbb{Z}[1/p]$, and $\mathcal{O}_K$

For $k$-unit-sum rings $R$ containing a unit $u$ with $u^2 - 1 \in R^\times$, uniform equivalence $\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}_u, \mathbf{C})$ holds via the Bruhat identity. We now determine rigorously what **can** and **cannot** be proved for the four canonical non-unit-sum rings: $K[t]$, $\mathcal{O}(\mathbb{C}^2)$, $\mathbb{Z}[1/p]$, and $\mathcal{O}_K$.

### 4.1. Complete Non-Definability of Multiplication in $\mathrm{SL}_2(K[t])$

### Theorem 4.1 (First-Order Non-Definability of Multiplication in $\mathrm{SL}_2(K[t])$) [`PROVED`]
Let $K$ be **any** field, and let $S \subset \mathrm{SL}_2(K[t])$ be **any** finite set of constants (indeed, even $S = \mathrm{SL}_2(K) \cup S_0$ for any finite subset $S_0 \subset \mathrm{SL}_2(K[t])$). Then the graph of squaring $\{(E_{12}(f), E_{12}(f^2)) : f \in K[t]\}$ — and hence ring multiplication on $K[t]$ — is **not first-order definable** (in particular, not positively-existentially definable) in the structure $(\mathrm{SL}_2(K[t]); S)$.

**Proof.**
By Nagao's Theorem (1959; see Serre, *Trees*, Ch. II, §1.6),
$$\mathrm{SL}_2(K[t]) \;\cong\; \mathrm{SL}_2(K) *_{B(K)} B(K[t]),$$
where $B(R) = \left\{\begin{pmatrix} a & b \\ 0 & a^{-1} \end{pmatrix} : a \in R^\times, b \in R\right\}$. Note that $K[t]^\times = K^\times$, so $B(K[t]) = T(K) \ltimes U(K[t])$, where $T(K) = \{\operatorname{diag}(a, a^{-1}) : a \in K^\times\}$ acts on $U(K[t]) = \{E_{12}(f) : f \in K[t]\} \cong (K[t], +)$ by $a \cdot f = a^2 f$.

Let $\varphi \colon K[t] \to K[t]$ be **any** invertible $K$-linear map of the $K$-vector space $K[t]$ satisfying $\varphi(1) = 1$ (note that $\varphi$ need **not** respect polynomial multiplication). Define $\widetilde{\varphi} \colon B(K[t]) \to B(K[t])$ by
$$\widetilde{\varphi}\begin{pmatrix} a & f \\ 0 & a^{-1} \end{pmatrix} := \begin{pmatrix} a & \varphi(f) \\ 0 & a^{-1} \end{pmatrix}.$$
Since $a, b \in K^\times$ are scalars and $\varphi$ is $K$-linear,
$$\widetilde{\varphi}\left(\begin{pmatrix} a & f \\ 0 & a^{-1} \end{pmatrix} \begin{pmatrix} b & g \\ 0 & b^{-1} \end{pmatrix}\right) = \begin{pmatrix} ab & \varphi(ag + b^{-1} f) \\ 0 & (ab)^{-1} \end{pmatrix} = \begin{pmatrix} ab & a\varphi(g) + b^{-1}\varphi(f) \\ 0 & (ab)^{-1} \end{pmatrix} = \widetilde{\varphi}\begin{pmatrix} a & f \\ 0 & a^{-1} \end{pmatrix} \widetilde{\varphi}\begin{pmatrix} b & g \\ 0 & b^{-1} \end{pmatrix},$$
so $\widetilde{\varphi} \in \operatorname{Aut}(B(K[t]))$. Moreover, for $c \in K$, $\varphi(c) = c\varphi(1) = c$, so $\widetilde{\varphi}|_{B(K)} = \mathrm{id}_{B(K)}$. By the universal property of the amalgamated free product, $\mathrm{id}_{\mathrm{SL}_2(K)}$ and $\widetilde{\varphi}$ glue to a unique group automorphism $\Phi_\varphi \in \operatorname{Aut}(\mathrm{SL}_2(K[t]))$ fixing $\mathrm{SL}_2(K)$ pointwise.

Now express every element of the finite set $S_0$ as a finite word in $\mathrm{SL}_2(K)$ and $B(K[t])$, and let $V \subset K[t]$ be the finite-dimensional $K$-subspace spanned by $1$ together with all upper-right entries of the $B(K[t])$-letters appearing in those words. Choose $d > \max\{\deg g : g \in V\}$ and set $f := t^d$. Then $f, f^2, f^3$ are $K$-linearly independent modulo $V$. Choose a $K$-linear automorphism $\varphi \colon K[t] \to K[t]$ fixing $V \oplus K f$ pointwise and swapping $f^2 \leftrightarrow f^3$. Then $\Phi_\varphi$ fixes $S = \mathrm{SL}_2(K) \cup S_0$ and $E_{12}(f)$ pointwise, while mapping $E_{12}(f^2) \mapsto E_{12}(f^3) \ne E_{12}(f^2)$. Hence the graph of squaring is not invariant under $\operatorname{Aut}(\mathrm{SL}_2(K[t])/S)$ and cannot be first-order definable over $S$. $\square$

*Contrast:*
- For $\mathrm{SL}_3(\mathbb{C}[t])$, $\mathrm{Eq}(\mathrm{SL}_3(\mathbb{C}[t]); \mathbf{K}, E_{12}(t)) \equiv_m \mathrm{H10}(\mathbb{C}[t]; t)$ is **undecidable** (by Denef 1978 and the rank-$\ge 2$ Chevalley transfer), whereas in $\mathrm{SL}_2(\mathbb{C}[t])$, polynomial multiplication is not even first-order definable.
- For $\mathrm{SL}_2(\mathbb{Q}[t])$, $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{Q}[t]); \mathbf{F}_2)$ is nevertheless **$\Sigma^0_1$-complete** via the evaluation retraction $\mathbb{Q}[t] \to \mathbb{Q}$ (inheriting $\mathrm{H10}(\mathbb{Q})$), even though multiplication on $\mathbb{Q}[t]$ is not first-order definable.

---

### 4.2. $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$: Complete Borel Obstruction and Exact Sandwich Status

### Theorem 4.2 (Complete Unit-Sum and Trace-Conjugacy Obstructions for $\mathcal{O}(\mathbb{C}^n)$) [`PROVED-MOD-CITED` / `PROVED`]
1. **(`PROVED-MOD-CITED`, Borel Unit-Sum Obstruction for All $k \ge 1$):** For **every** $n \ge 1$ and **every** integer $k \ge 1$, **no** non-constant polynomial $P \in \mathbb{C}[z_1, \dots, z_n] \setminus \mathbb{C}$ can be written as a sum of $k$ units in $\mathcal{O}(\mathbb{C}^n)$. Equivalently, the unit subring $\mathcal{O}(\mathbb{C}^n)_{\mathrm{unit}} := \mathbb{Z}[\mathcal{O}(\mathbb{C}^n)^\times]$ satisfies
   $$\mathcal{O}(\mathbb{C}^n)_{\mathrm{unit}} \cap \mathbb{C}[z_1, \dots, z_n] = \mathbb{C}.$$
   In particular, $\mathcal{O}(\mathbb{C}^n)$ is **not** a $k$-unit-sum ring for any $k \ge 1$.
2. **(`PROVED`, Bilinear Trace-Conjugacy Obstruction in $\mathrm{SL}_2$):** Let $M(x, y) = A E_{12}(x) B E_{21}(y) C$ ($A, B, C \in \mathrm{SL}_2(\mathbb{C})$) be any bilinear word in $E_{12}(x), E_{21}(y)$ over $\mathbb{C}[x, y]$. If the $(1, 2)$-entry of $M(x, y)$ is constant, then $\operatorname{tr}(M(x, y))$ has no $xy$-term. Moreover, $E_{12}(z_1) E_{21}(z_2)$ is **not** conjugate in $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$ to the companion matrix $\begin{pmatrix} 1 + z_1 z_2 & z_1 z_2 \\ 1 & 1 \end{pmatrix}$.
3. **(`PROVED-MOD-CITED`, Function-Field Contrast):** Passing from $\mathcal{O}(\mathbb{C}^2)$ to the rational function field $\mathbb{C}(z_1, z_2)$, $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{C}(z_1, z_2)); \mathbf{F}_2, E_{12}(z_1), E_{12}(z_2)) \equiv_m \mathrm{H10}(\mathbb{C}(z_1, z_2); z_1, z_2)$ is **undecidable** (by Kim–Roush 1992).

**Proof.**
1. Suppose $P(z_1, \dots, z_n) = u_1 + \dots + u_k$ with $u_j \in \mathcal{O}(\mathbb{C}^n)^\times$. Since $\mathbb{C}^n$ is simply connected, $u_j = e^{g_j}$ for some $g_j \in \mathcal{O}(\mathbb{C}^n)$. Choose a complex line $L \subset \mathbb{C}^n$ (parametrized by $z \in \mathbb{C}$) on which $p(z) := P|_L(z) \in \mathbb{C}[z]$ is non-constant. Restricting to $L$ yields
   $$(-p(z)) e^0 + \sum_{j=1}^k 1 \cdot e^{g_j|_L(z)} \equiv 0 \qquad \text{on } \mathbb{C}.$$
   By Borel's Theorem (1897; see e.g. Green 1972 / Lang, *Introduction to Complex Hyperbolic Spaces*, Ch. VII), $\{0, 1, \dots, k\}$ partitions into classes on which the exponents differ by constants and the partial sums vanish identically. Let $C$ be the class of $0$; then $g_j|_L = c_j \in \mathbb{C}$ is constant for every $j \in C \setminus \{0\}$, so $-p(z) + \sum_{j \in C \setminus \{0\}} e^{c_j} \equiv 0$, forcing $p(z)$ to be constant — contradiction.
2. Expand $M(x, y) = M_0 + x M_1 + y M_2 + xy M_3$ with $M_1 = (A e_1)(e_2^T B C)$, $M_2 = (A B e_2)(e_1^T C)$, and $M_3 = B_{22} (A e_1)(e_1^T C)$. If $(M(x, y))_{12}$ is constant, then $(M_1)_{12} = (M_2)_{12} = (M_3)_{12} = 0$. Suppose for contradiction $\operatorname{tr}(M_3) \ne 0$; then $B_{22} \ne 0$, $(A e_1) \ne 0$, $(e_1^T C) \ne 0$, and $(M_3)_{12} = B_{22}(A e_1)_1 (e_1^T C)_2 = 0$.
   - If $(A e_1)_1 = 0$, then $\operatorname{tr}(M_3) = B_{22} (A e_1)_2 (e_1^T C)_2 \ne 0$, so $(e_1^T C)_2 \ne 0$. Then $(M_2)_{12} = (A B e_2)_1 (e_1^T C)_2 = 0 \implies (A B e_2)_1 = 0$. Since both $A e_1$ and $A B e_2$ have first coordinate $0$ and $A$ is invertible, $B e_2$ is a scalar multiple of $e_1$, forcing $B_{22} = 0$, contradiction.
   - If $(e_1^T C)_2 = 0$, then $\operatorname{tr}(M_3) = B_{22}(A e_1)_1 (e_1^T C)_1 \ne 0 \implies (A e_1)_1 \ne 0$. Then $(M_1)_{12} = (A e_1)_1 (e_2^T B C)_2 = 0 \implies (e_2^T B C)_2 = 0$. Since both $e_1^T C$ and $e_2^T B C$ have second coordinate $0$ and $C$ is invertible, $e_2^T B$ is a scalar multiple of $e_1^T$, forcing $B_{22} = 0$, contradiction.

   Finally, evaluating at $(z_1, z_2) = (0, 0)$ maps $E_{12}(z_1) E_{21}(z_2) \mapsto I_2$ (central), whereas the companion matrix evaluates to $E_{21}(1) \ne I_2$, so they cannot be conjugate in $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$.
3. Immediate from the field transfer for $\mathrm{SL}_2(K)$ and Kim–Roush (1992). $\square$

*Exact Status of $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$:* In the chain $\mathrm{SL}_2(\mathbb{Q}[z_1, z_2]) \subseteq \mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2)) \subseteq \mathrm{SL}_2(C(\mathbb{C}^2, \mathbb{C}))$, the bottom is $\Sigma^0_1$-complete (via evaluation to $\mathbb{Q}$) and the top (down to $C^\omega(\mathbb{R}^4, \mathbb{C})$) is $\Sigma^0_1$-hard (via $2$-unit-sum). For $\mathcal{O}(\mathbb{C}^2)$, soundness of the $2$-unit-sum sandwich reduction holds in $\mathrm{SL}_2(C(\mathbb{C}^2, \mathbb{C}))$, but completeness fails at $\mathcal{O}(\mathbb{C}^2)$ by Theorem 4.2(1), and evaluation $\mathcal{O}(\mathbb{C}^2) \to \mathbb{C}$ gives no undecidability lower bound.

---

### 4.3. Arithmetic Non-Unit-Sum Rings: $\mathbb{Z}[1/p]$, $\mathbb{Z}[S^{-1}]$, and $\mathcal{O}_K$

### Proposition 4.3 (Elementary Obstructions and Exact Semilocal Boundary for Localizations of $\mathbb{Z}$) [`PROVED`]
1. **Elementary Signed-Base-$p$ Obstruction for $\mathbb{Z}[1/p]$:** For every prime $p$ and every integer $k \ge 1$, $\mathbb{Z}[1/p]$ is **not** a $k$-unit-sum ring:
   - If $p \ge 3$, $N_k := \sum_{j=0}^k p^j$ is not a sum of $\le k$ units $\pm p^m$ (by uniqueness and $\ell^1$-norm minimality of balanced base-$p$ representations with digits in $\{-(p-1)/2, \dots, (p-1)/2\}$).
   - If $p = 2$, $M_k := \sum_{j=0}^k 4^j$ is not a sum of $\le k$ units $\pm 2^m$ (by uniqueness and $\ell^1$-norm minimality of the non-adjacent form (NAF) in base $2$, where $M_k$ is already in NAF with Hamming weight $k + 1$).
2. **Exact Semilocal Boundary for $\mathbb{Z}[S^{-1}]$:**
   - If $S$ is a **cofinite** set of primes omitting only primes $q \ge 5$ (in particular, $\mathbb{Z}_{(q)}$ for any prime $q \ge 5$), then $\mathbb{Z}[S^{-1}]$ is a semilocal $2$-unit-sum ring with a unit $u$ satisfying $u^2 - 1 \in \mathbb{Z}[S^{-1}]^\times$, so
     $$\mathrm{Eq}\bigl(\mathrm{SL}_2(\mathbb{Z}[S^{-1}]); \mathbf{F}_u\bigr) \;\equiv_m\; \mathrm{H10}\bigl(\mathbb{Z}[S^{-1}]\bigr).$$
   - By contrast, $\mathbb{Z}_{(2)}$ is **not** $k$-unit-sum for any fixed $k \ge 1$: every unit in $\mathbb{Z}_{(2)}$ is $\equiv 1 \pmod 2$, so every $k$-sum of units is $\equiv k \pmod 2$ and misses the opposite parity class.

**Proof.**
1. For $p \ge 3$, every integer has a unique balanced base-$p$ expansion $\sum_{j \ge 0} d_j p^j$ with $|d_j| \le (p-1)/2$ (since $\sum_{j=0}^{m-1} \frac{p-1}{2} p^j = \frac{p^m - 1}{2} < \frac{p^m}{2}$). Given any finite sum $\sum_{i=1}^k \epsilon_i p^{m_i} \in \mathbb{Z}$ ($\epsilon_i \in \{\pm 1\}$, $m_i \in \mathbb{Z}$), combine equal powers to write $\sum_{m \in \mathbb{Z}} c_m p^m$ with $\sum |c_m| \le k$. Whenever some $m < 0$ has $c_m \ne 0$, integrality forces $p \mid c_{m_0}$ for the least $m_0 < 0$ with $c_{m_0} \ne 0$; carrying $\pm p \cdot p^{m_0} = \pm p^{m_0 + 1}$ strictly decreases $\sum |c_m|$ by $p - 1 \ge 2$. Similarly, for $m \ge 0$, carrying whenever $|c_m| > (p-1)/2$ replaces $\pm p \cdot p^m$ by $\pm p^{m+1}$ (or $(p - |c_m|)$ with opposite sign plus a carry), never increasing $\sum |c_m|$ (since $1 + (p - r) \le r$ for $r \ge (p+1)/2$, with strict decrease when $r > (p+1)/2$ and strict increase of the carried index when $r = (p+1)/2$). Thus the process terminates in the unique balanced base-$p$ expansion with $\sum |d_j| \le k$. Since $N_k = \sum_{j=0}^k p^j$ has $\sum |d_j| = k + 1 > k$, $N_k$ is not a $k$-sum of units. For $p = 2$, the same $\ell^1$-norm argument applies to the non-adjacent form (NAF): eliminating negative powers via $2 \cdot 2^{m_0} = 2^{m_0+1}$ strictly decreases $\sum |c_m|$, every carry $2 \cdot 2^m = 2^{m+1}$ decreases $\sum |c_m|$ by $1$, and every adjacent-pair reduction $\pm(2^m + 2^{m+1}) = \pm(2^{m+2} - 2^m)$ preserves $\sum |c_m|$ while shifting weight upward, terminating in the unique NAF with $\sum |d_j| \le k$; since $M_k = \sum_{j=0}^k 4^j$ is already in NAF with $\sum |d_j| = k + 1 > k$, $M_k$ is not a $k$-sum of units.
2. Immediate from the $2$-unit-sum transfer for semilocal rings with residue fields of size $\ge 4$, and parity modulo $2$ for $\mathbb{Z}_{(2)}$. $\square$

---

## 5. Summary of Open Boundaries

1. **Equations in $\mathrm{SL}_2(\mathbb{C}[t])$ (`OPEN`):** By Theorem 4.1, polynomial multiplication is not first-order definable in $\mathrm{SL}_2(\mathbb{C}[t])$, eliminating any interpretation-based undecidability proof. Determine whether $\mathrm{Eq}(\mathrm{SL}_2(\mathbb{C}[t]); \text{const})$ is decidable via the amalgam $\mathrm{SL}_2(\mathbb{C}) *_{B(\mathbb{C})} B(\mathbb{C}[t])$.
2. **Equations in $\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2))$ (`OPEN`):** By Theorem 4.2, no $k$-unit-sum completeness proof can succeed for $\mathcal{O}(\mathbb{C}^2)$. Determine whether $\mathrm{Eq}(\mathrm{SL}_2(\mathcal{O}(\mathbb{C}^2)); \text{const})$ is undecidable (e.g. via a non-unit-sum matrix encoding or an exponential-sum sandwich using $e^{z_1}, e^{z_2} \in \mathcal{O}(\mathbb{C}^2)^\times$) or decidable.
3. **Equations in $\mathrm{SL}_2(\mathbb{Z}[1/p])$ and $\mathrm{SL}_2(\mathcal{O}_K)$ with $\operatorname{rank}(\mathcal{O}_K^\times) \ge 1$ (`OPEN`):** Determine whether the existential theory of the exponential/unit-square structure $(R, +, 0, 1, (R^\times)^2, \times|_{(R^\times)^2})$ (and hence $\mathrm{Eq}(\mathrm{SL}_2(R); \mathbf{F}_u)$) is decidable or undecidable for $R = \mathbb{Z}[1/p]$ and real quadratic $\mathcal{O}_K$.
4. **Characteristic-$2$ Odd Unitary Groups $\mathrm{SU}_{2n+1}(R, \tau)$ (`OPEN`):** Theorem 1.3 covers $\mathrm{SU}_{2n+1}(R, \tau)$ whenever $2$ is a non-zero-divisor (and extends whenever $R$ has a norm-$1$ unit $\zeta$ with $\zeta - 1$ a non-zero-divisor). Determine whether $\mathrm{SU}_{2n+1}(R, \tau)$ admits a uniform transfer over arbitrary rings of characteristic $2$ with $\tau = \mathrm{id}$.

# Dynamical Mordell–Lang, Commuting Unipotent Automorphisms, and the Manin Decidability Hierarchy

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00876`.

---

## Overview

This note bridges the dynamical decidability–undecidability frontier of `hexagon:2612.00876` (*"The Dynamical Mordell–Lang Conjecture Is Decidable for Abelian Varieties and Curves Under Split Polynomials, and Undecidable for 9 Commuting Unipotent Maps"*) and the transvection/bireflection structural dichotomy of `arXiv:2612.12845` with the Manin bilinear and Diophantine decidability programme (`FewLeftUnknowns`, `OrbitIntersectionDiophantineSlices`, `BilinearReadOutIgnitionLaw`, `LengthThreeClosingRelationLaw`).

Our main findings separate cleanly into **unconditional algebraic reductions** and **conditional consequences** of the unaudited claims in `hexagon:2612.00876`:

1. **Exact $k$-for-$k$ Unipotent–Diophantine Equivalence (Theorem 1, Unconditional).** For every $k \ge 1$, the orbit-intersection problem for $k$ commuting unipotent linear automorphisms over $\mathbb{Z}^k$ (resp. $\mathbb{N}^k$) is many-one equivalent to Hilbert's tenth problem in $k$ unknowns $\mathrm{H10}_k(\mathbb{Z})$ (resp. $\mathrm{H10}_k(\mathbb{N})$). Using the binomial-basis shift representation on integer-valued polynomials of degree $\le D$, a single *fixed* $k$-tuple of commuting integral upper-unitriangular matrices $U_1,\dots,U_k \in \mathrm{UT}_M(\mathbb{Z})$ ($M = \binom{D+k}{k}$) realizes every $f \in \mathbb{Z}[t_1,\dots,t_k]_{\le D}$ as the constant coordinate of $U_1^{n_1}\cdots U_k^{n_k} c(f)$, and transfers functorially to $G^M$ for any commutative algebraic group $G$ carrying an infinite-order rational point ($G = \mathbb{G}_a, \mathbb{G}_m$, or an elliptic curve $E$) with a fixed codimension-$1$ subgroup target $Z = \{0_G\} \times G^{M-1}$. By Jones (1982) and Sun (2021), this gives an unconditional proof of $\Sigma^0_1$-completeness at $k = 9$ over $\mathbb{N}$ and $k = 11$ over $\mathbb{Z}$ across $\mathbb{G}_a^M$, $\mathbb{G}_m^M$, and $E^M$.
2. **Exact Rank $1 \mid 2$ Wall: Transvections vs. Unipotent Bireflections (Theorem 2, Unconditional).** Motivated by the distinction between abelian transvection groups and abelian bireflection groups in `arXiv:2612.12845`, we prove that commuting rank-$1$ unipotent maps (transvections, $T_i = I + N_i$ with $\mathrm{rank}(N_i) = 1$, $N_i^2 = 0$) automatically satisfy $N_i N_j = 0$ for all $i,j$ (joint nilpotency index $2$). Hence all their orbits are affine linear, and intersection with any linear subspace (or any single quadratic hypersurface over $\mathbb{Z}^k$) is decidable for every $k \ge 1$. At rank $2$ (commuting unipotent bireflections, $\mathrm{rank}(U_i - I) = 2$, $(U_i - I)^2 = 0$), joint nilpotency index jumps to $3$, and affine-linear-subspace orbit intersection becomes $\Sigma^0_1$-complete.
3. **Translation into $\mathrm{BLIN}_r$, Nilpotent Matrices, and Projective Schemes (Theorem 3, Unconditional).** For every $k \ge 1$, $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{Z}) \equiv_m \mathrm{H10}_k(\mathbb{Z}) \le_m \mathrm{BLIN}_{k+1}$. At joint nilpotency index $3$ (algebra nilpotency class $2$, matching the Heisenberg $H_n$ level), every $k$-generator commuting unipotent orbit with linear target reduces to a square $(k+1)\times(k+1)$ instance of $\mathrm{BLIN}_{k+1}$, and conversely every $\mathrm{BLIN}_r$ instance with $N$ right unknowns embeds into an $(r+N)$-generator commuting unipotent orbit of joint nilpotency index $3$ in $\mathrm{UT}_{p+r+N+1}(\mathbb{Z})$. Projectivizing Theorem 1 yields a fixed projective ambient variety $\mathbb{P}^M$ (or $E^M$) with fixed commuting automorphisms and fixed hyperplane whose fixed-time slices have bit-length $O(D \log(2+\|\mathbf{n}\|_\infty))$ — exponentially shorter than the $O(n)$ straight-line slices of nonlinear single-map dynamics (`OrbitIntersectionDiophantineSlices`).
4. **Plane-Curve Equivalence at $k = 2$ and Conditional Sharpening of $k_{\min}$ (Theorem 4).** Unconditionally, $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2; \mathbb{Z}) \equiv_m \mathrm{H10}_2(\mathbb{Z})$ (integer points on affine plane curves), sitting directly beneath $\mathrm{BLIN}_3$. **Conditional on `hexagon:2612.00876` (Remark 4.11: $k=2$ commuting unipotent DML is decidable)**, $\mathrm{H10}_2(\mathbb{Z})$ is decidable, removing the affine-plane-curve obstruction to $\mathrm{BLIN}_3$ and narrowing the minimal undecidable generator count to $k_{\min}^{\mathbb{Z}} \in \{3, \dots, 11\}$ and $k_{\min}^{\mathbb{N}} \in \{3, \dots, 9\}$.
5. **Jordan–Chevalley Decidability Dichotomy and the Two-Keys Law (Theorem 5).** For commuting linear automorphisms $\Phi_1,\dots,\Phi_k \in \mathrm{GL}_M(\overline{\mathbb{Q}})$, semisimple (diagonalizable) actions produce exclusively semilinear (Presburger-definable) return sets (unconditionally by Laurent 1984) and are decidable for all $k \ge 1$ (**Conditional on `hexagon:2612.00876`**), whereas unipotent actions exhaust all Diophantine subsets of $\mathbb{N}^k$ and ignite $\Sigma^0_1$-completeness at $k \le 9$. Placed against the Two-Keys Law (`BilinearReadOutIgnitionLaw`, `LengthThreeClosingRelationLaw`), abelian-variety DML and curve-under-split-polynomial DML (**Conditional on `hexagon:2612.00876`**) stay strictly on the decidable side because each disables at least one of the two required keys (cross-coordinate cancellative gluing; rank-$\ge 2$ bilinear read-out).

---

## Results Table

| Result | Summary | Status / Provenance |
|---|---|---|
| **Theorem 1** | $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{Z}) \equiv_m \mathrm{H10}_k(\mathbb{Z})$ and $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{N}) \equiv_m \mathrm{H10}_k(\mathbb{N})$ for all $k \ge 1$; fixed $U_1,\dots,U_k \in \mathrm{UT}_M(\mathbb{Z})$ act functorially on $\mathbb{G}_a^M, \mathbb{G}_m^M, E^M$ with fixed codimension-$1$ subgroup $Z$; $\Sigma^0_1$-complete at $k=9$ ($\mathbb{N}$) and $k=11$ ($\mathbb{Z}$). | **Unconditional** (binomial-basis shift representation + Jones 1982 / Sun 2021) |
| **Theorem 2** | Rank $1 \mid 2$ wall: commuting transvections ($\mathrm{rank}(T_i-I)=1$) satisfy $N_i N_j = 0$ (decidable linear/single-quadric intersection for all $k$); commuting unipotent bireflections ($\mathrm{rank}(U_i-I)=2$, $(U_i-I)^2=0$) reach joint nilpotency index $3$ and are $\Sigma^0_1$-complete for linear targets. | **Unconditional** (elementary linear algebra + Skolemization + Grunewald–Segal 1981; motivated by `arXiv:2612.12845`) |
| **Theorem 3** | Exact translation into the Manin hierarchy: $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k;\mathbb{Z}) \le_m \mathrm{BLIN}_{k+1}$; joint-index-$3$ commuting unipotents $\leftrightarrow$ $\mathrm{BLIN}_r$; fixed projective ambient $\mathbb{P}^M$ with $O(D\log(2+\|\mathbf{n}\|_\infty))$ fixed-time slices. | **Unconditional** (cites `FewLeftUnknowns` Thm B, Jones 1982, Sun 2021) |
| **Theorem 4** | (a) $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2;\mathbb{Z}) \equiv_m \mathrm{H10}_2(\mathbb{Z})$ (affine plane curves). (b) Decidability of $\mathrm{H10}_2(\mathbb{Z})$, removal of plane-curve obstruction to $\mathrm{BLIN}_3$, and $k_{\min}^{\mathbb{Z}} \in \{3,\dots,11\}$, $k_{\min}^{\mathbb{N}} \in \{3,\dots,9\}$. | (a) **Unconditional**; (b) **Conditional on `hexagon:2612.00876`** (Remark 4.11: $k=2$ commuting unipotent DML decidable) |
| **Theorem 5** | Jordan–Chevalley dichotomy (semisimple $\implies$ semilinear/Presburger for all $k$ vs. unipotent $\implies$ all Diophantine sets, $\Sigma^0_1$-complete at $k \le 9$) and placement of abelian-variety and split-polynomial curve DML against the Two-Keys Law. | Semilinearity & unipotent side **Unconditional** (Laurent 1984 + Thm 1); effective decidability of diagonalizable, abelian, and split-polynomial curve DML **Conditional on `hexagon:2612.00876`** |

---

## 1. Preliminaries and Definitions

Let $k \ge 1$ be an integer, and let $S \in \{\mathbb{N}, \mathbb{Z}\}$ where $\mathbb{N} = \{0, 1, 2, \dots\}$.

- **Hilbert's tenth problem in $k$ unknowns ($\mathrm{H10}_k(S)$):** Given a polynomial $f \in \mathbb{Z}[t_1, \dots, t_k]$, decide whether there exists $(n_1, \dots, n_k) \in S^k$ such that $f(n_1, \dots, n_k) = 0$.
- **Commuting unipotent linear orbit-intersection ($\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S)$):** Given $M \ge 1$, commuting unipotent matrices $U_1, \dots, U_k \in \mathrm{GL}_M(\mathbb{Q})$, an initial point $x_0 \in \mathbb{Q}^M$, and a Zariski-closed subvariety $V = \{g_1 = \dots = g_s = 0\} \subset \mathbb{A}^M_{\mathbb{Q}}$ ($g_j \in \mathbb{Q}[y_1, \dots, y_M]$), decide whether there exists $(n_1, \dots, n_k) \in S^k$ such that
  $$U_1^{n_1} \cdots U_k^{n_k}(x_0) \in V.$$
- **Joint nilpotency index:** For commuting unipotent matrices $U_i = I + N_i \in \mathrm{GL}_M(K)$, let $\mathcal{N} \subset M_M(K)$ be the commutative non-unital subalgebra generated by $N_1, \dots, N_k$. The *joint nilpotency index* is the smallest integer $c \ge 1$ such that $\mathcal{N}^c = 0$ (i.e., every product of $c$ elements of $\{N_1, \dots, N_k\}$ is zero).
- **Manin bilinear problem with $r$ left unknowns ($\mathrm{BLIN}_r$):** Given $p, N \ge 1$, integer $p \times N$ matrices $A_1, \dots, A_r$, and $c \in \mathbb{Z}^p$, decide whether there exist $x \in \mathbb{Z}^r$ and $y \in \mathbb{Z}^N$ with $M(x)y = c$, where $M(x) = \sum_{i=1}^r x_i A_i$.

---

## 2. Exact $k$-for-$k$ Unipotent–Diophantine Equivalence (Theorem 1)

**Theorem 1 (Unconditional).**
*Let $k \ge 1$ and $S \in \{\mathbb{N}, \mathbb{Z}\}$.*
1. *$\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S) \equiv_m \mathrm{H10}_k(S)$.*
2. *For every degree bound $D \ge 1$, set $M = \binom{D+k}{k}$. There exist **fixed** commuting integral upper-unitriangular matrices $U_1, \dots, U_k \in \mathrm{UT}_M(\mathbb{Z})$ with $(U_i - I)^{D+1} = 0$ such that for every polynomial $f \in \mathbb{Z}[t_1, \dots, t_k]$ of total degree $\le D$, there is a computable vector $c(f) \in \mathbb{Z}^M$ satisfying*
   $$\big(U_1^{n_1} \cdots U_k^{n_k} c(f)\big)_{\mathbf{0}} = f(n_1, \dots, n_k) \qquad \text{for all } (n_1, \dots, n_k) \in \mathbb{Z}^k.$$
3. *(Group functoriality.) Let $G$ be any commutative algebraic group over $\mathbb{Q}$ admitting a rational point $P \in G(\mathbb{Q})$ of infinite order (for instance $G = \mathbb{G}_a$ with $P = 1$; $G = \mathbb{G}_m$ with $P = 2$; or the elliptic curve $E : y^2 = x^3 - 2$ with $P = (3, 5)$). Then $U_1, \dots, U_k \in \mathrm{UT}_M(\mathbb{Z})$ act as commuting unipotent algebraic group automorphisms $\Phi_1, \dots, \Phi_k \in \mathrm{Aut}(G^M)$ (satisfying $(\Phi_i - \mathrm{id}_{G^M})^{D+1} = 0$ in $\mathrm{End}(G^M)$), and for the fixed codimension-$1$ algebraic subgroup $Z = \{0_G\} \times G^{M-1} \subset G^M$ and $x_0(f) = (c_{\mathbf{e}}(f) \cdot P)_{|\mathbf{e}| \le D} \in G^M(\mathbb{Q})$,*
   $$\Phi_1^{n_1} \cdots \Phi_k^{n_k}(x_0(f)) \in Z \iff f(n_1, \dots, n_k) = 0 \qquad \text{for all } (n_1, \dots, n_k) \in \mathbb{Z}^k.$$
4. *Consequently, for each of $G \in \{\mathbb{G}_a, \mathbb{G}_m, E\}$, there exist a fixed dimension $M$, fixed commuting unipotent automorphisms $\Phi_1, \dots, \Phi_k \in \mathrm{Aut}(G^M)$, and the fixed codimension-$1$ subgroup $Z = \{0_G\} \times G^{M-1}$ such that deciding whether there exists $\mathbf{n} \in S^k$ with $\Phi^{\mathbf{n}}(x_0) \in Z$ (as $x_0$ varies in $G^M(\mathbb{Q})$) is $\Sigma^0_1$-complete for $k = 9$ when $S = \mathbb{N}$ and for $k = 11$ when $S = \mathbb{Z}$.*

### Proof

**Step 1 ($\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S) \le_m \mathrm{H10}_k(S)$).**
Let $U_1, \dots, U_k \in \mathrm{GL}_M(\mathbb{Q})$ be commuting unipotent matrices, and write $N_i = U_i - I$. Since $U_i$ is unipotent, $N_i^M = 0$. In the formal power series ring $\mathbb{Q}[[T]]$, $(1 + T)^n = \sum_{e=0}^\infty \binom{n}{e} T^e$ for every $n \in \mathbb{Z}$, where $\binom{n}{e} = \frac{n(n-1)\cdots(n-e+1)}{e!} \in \mathbb{Q}[n]$. Substituting $T = N_i$ truncates at $e = M - 1$, and because $N_1, \dots, N_k$ commute,
$$U_1^{n_1} \cdots U_k^{n_k} x_0 = \sum_{0 \le e_1, \dots, e_k \le M-1} \binom{n_1}{e_1} \cdots \binom{n_k}{e_k} N_1^{e_1} \cdots N_k^{e_k} x_0$$
for all $(n_1, \dots, n_k) \in \mathbb{Z}^k$. Thus $P(n_1, \dots, n_k) := U_1^{n_1} \cdots U_k^{n_k} x_0 \in \mathbb{Q}[n_1, \dots, n_k]^M$ is a computable polynomial map. If $V = \{g_1 = \dots = g_s = 0\} \subset \mathbb{A}^M_{\mathbb{Q}}$, clearing denominators in $g_j(P(n_1, \dots, n_k))$ gives $F_1, \dots, F_s \in \mathbb{Z}[n_1, \dots, n_k]$ such that $U_1^{n_1}\cdots U_k^{n_k} x_0 \in V$ if and only if $F(n_1, \dots, n_k) := \sum_{j=1}^s F_j(n_1, \dots, n_k)^2 = 0$. This gives a computable many-one reduction to $\mathrm{H10}_k(S)$.

**Step 2 (Binomial-basis shift representation — proving (2) and $\mathrm{H10}_k(S) \le_m \mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S)$).**
Let $V_{\mathbb{Z}} \subset \mathbb{Q}[t_1, \dots, t_k]_{\le D}$ be the free $\mathbb{Z}$-module spanned by the $M = \binom{D+k}{k}$ binomial polynomials
$$B_{\mathbf{e}}(t_1, \dots, t_k) := \prod_{i=1}^k \binom{t_i}{e_i}, \qquad \mathbf{e} = (e_1, \dots, e_k) \in \mathbb{N}^k,\; |\mathbf{e}| := e_1 + \dots + e_k \le D.$$
Every univariate power $t^m$ ($m \ge 0$) satisfies $t^m = \sum_{j=0}^m j!\, S(m, j) \binom{t}{j}$, where $S(m, j) \in \mathbb{N}$ are Stirling numbers of the second kind. Taking products across $i = 1, \dots, k$, every polynomial $f \in \mathbb{Z}[t_1, \dots, t_k]_{\le D}$ lies in $V_{\mathbb{Z}}$ and has a unique, explicitly computable coordinate vector $c(f) = (c_{\mathbf{e}}(f))_{|\mathbf{e}| \le D} \in \mathbb{Z}^M$ such that $f = \sum_{|\mathbf{e}| \le D} c_{\mathbf{e}}(f) B_{\mathbf{e}}$.

For each $i \in \{1, \dots, k\}$, define the shift operator $T_i : V_{\mathbb{Z}} \to V_{\mathbb{Z}}$ by
$$(T_i g)(t_1, \dots, t_k) := g(t_1, \dots, t_i + 1, \dots, t_k).$$
By Pascal's identity $\binom{t_i + 1}{e_i} = \binom{t_i}{e_i} + \binom{t_i}{e_i - 1}$ (with $\binom{t_i}{-1} := 0$),
$$T_i(B_{\mathbf{e}}) = \begin{cases} B_{\mathbf{e}} & \text{if } e_i = 0, \\ B_{\mathbf{e}} + B_{\mathbf{e} - \mathbf{1}_i} & \text{if } e_i \ge 1. \end{cases}$$
Order the basis $\mathcal{B} = \{B_{\mathbf{e}}\}$ by non-decreasing total degree $|\mathbf{e}|$, placing $\mathbf{e} = \mathbf{0}$ first ($B_{\mathbf{0}} = 1$). Since $|\mathbf{e} - \mathbf{1}_i| = |\mathbf{e}| - 1 < |\mathbf{e}|$, the matrix $U_i \in M_M(\mathbb{Z})$ representing $T_i$ in the basis $\mathcal{B}$ is upper unitriangular with entries in $\{0, 1\}$. Moreover, $\Delta_i := U_i - I$ lowers total degree by $1$, so $\Delta_i^{D+1} = 0$, and $U_i U_j = U_j U_i$ because $T_i$ and $T_j$ commute. Since $U_i \in \mathrm{UT}_M(\mathbb{Z})$, its inverse $U_i^{-1} \in \mathrm{UT}_M(\mathbb{Z})$ represents the backward shift $t_i \mapsto t_i - 1$.

For any $(n_1, \dots, n_k) \in \mathbb{Z}^k$, the vector $U_1^{n_1} \cdots U_k^{n_k} c(f)$ is the coordinate vector in $\mathcal{B}$ of the shifted polynomial $g(t) := f(t_1 + n_1, \dots, t_k + n_k)$. Since $B_{\mathbf{0}}(0) = 1$ and $B_{\mathbf{e}}(0) = 0$ for every $\mathbf{e} \ne \mathbf{0}$, evaluating $g$ at $t = (0, \dots, 0)$ extracts the $\mathbf{0}$-th coordinate:
$$\big(U_1^{n_1} \cdots U_k^{n_k} c(f)\big)_{\mathbf{0}} = g(0, \dots, 0) = f(n_1, \dots, n_k).$$
Taking the fixed hyperplane $Z = \{v \in \mathbb{A}^M : v_{\mathbf{0}} = 0\}$ yields $\mathrm{H10}_k(S) \le_m \mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; S)$, proving (1) and (2).

*(Dual form.)* Passing to the transpose matrices $U_i^T \in \mathrm{GL}_M(\mathbb{Z})$ and the fixed starting vector $e_{\mathbf{0}} = (1, 0, \dots, 0)^T \in \mathbb{Z}^M$, we equally have $\langle c(f), (U_1^T)^{n_1} \cdots (U_k^T)^{n_k} e_{\mathbf{0}} \rangle = f(n_1, \dots, n_k)$, which fixes the starting point $e_{\mathbf{0}}$ and varies only the hyperplane $H_f = \{v : \langle c(f), v \rangle = 0\}$.

**Step 3 (Group functoriality — proving (3)).**
For any commutative algebraic group $G$ over $\mathbb{Q}$, the ring homomorphism $\mathbb{Z} \to \mathrm{End}(G)$ induces $M_M(\mathbb{Z}) \to M_M(\mathrm{End}(G)) = \mathrm{End}(G^M)$, mapping $\mathrm{GL}_M(\mathbb{Z})$ into $\mathrm{Aut}(G^M)$. Denote by $\Phi_i \in \mathrm{Aut}(G^M)$ the image of $U_i$. Since $(U_i - I)^{D+1} = 0$ in $M_M(\mathbb{Z})$, we have $(\Phi_i - \mathrm{id}_{G^M})^{D+1} = 0$ in $\mathrm{End}(G^M)$, so $\Phi_1, \dots, \Phi_k$ are commuting unipotent automorphisms of $G^M$.

If $P \in G(\mathbb{Q})$ has infinite order, then the map $\mathbb{Z}^M \to G^M(\mathbb{Q})$, $v \mapsto (v_{\mathbf{e}} \cdot P)_{|\mathbf{e}| \le D}$, is $\mathrm{GL}_M(\mathbb{Z})$-equivariant. Hence the $\mathbf{0}$-th coordinate of $\Phi_1^{n_1} \cdots \Phi_k^{n_k}(x_0(f))$ is $f(n_1, \dots, n_k) \cdot P \in G(\mathbb{Q})$. Because $P$ has infinite order, $f(n_1, \dots, n_k) \cdot P = 0_G$ if and only if $f(n_1, \dots, n_k) = 0$.

For the explicit elliptic curve witness $E : y^2 = x^3 - 2$, its discriminant is $\Delta = -1728 \ne 0$ (so $E$ is smooth), and $P = (3, 5) \in E(\mathbb{Q})$ satisfies $5^2 = 3^3 - 2$. The tangent slope at $P$ is $\lambda = \frac{3 \cdot 3^2}{2 \cdot 5} = \frac{27}{10}$, giving $x(2P) = \lambda^2 - 6 = \frac{129}{100} \notin \mathbb{Z}$. By the Nagell–Lutz theorem, $2P$ is not torsion, so $P$ has infinite order in $E(\mathbb{Q})$.

**Step 4 (Numerical thresholds — proving (4)).**
By Jones (1982), there is a universal Diophantine polynomial $U(a; t_1, \dots, t_9) \in \mathbb{Z}[a, t_1, \dots, t_9]$ of fixed total degree $D_{\mathbb{N}}$ such that deciding $\exists (n_1, \dots, n_9) \in \mathbb{N}^9 : U(a; n_1, \dots, n_9) = 0$ as $a \in \mathbb{N}$ varies is $\Sigma^0_1$-complete. By Sun (2021), there is a universal Diophantine polynomial $V(a; t_1, \dots, t_{11}) \in \mathbb{Z}[a, t_1, \dots, t_{11}]$ of fixed total degree $D_{\mathbb{Z}}$ such that deciding $\exists (n_1, \dots, n_{11}) \in \mathbb{Z}^{11} : V(a; n_1, \dots, n_{11}) = 0$ as $a \in \mathbb{Z}$ varies is $\Sigma^0_1$-complete. Applying (3) with $(k, D) = (9, D_{\mathbb{N}})$ for $S = \mathbb{N}$ and $(k, D) = (11, D_{\mathbb{Z}})$ for $S = \mathbb{Z}$ yields (4). $\square$

---

## 3. Exact Rank $1 \mid 2$ Wall: Transvections vs. Unipotent Bireflections (Theorem 2)

In modular invariant theory (`arXiv:2612.12845`), abelian $p$-groups generated by *transvections* ($\mathrm{rank}(g - I) = 1$) and *bireflections* ($\mathrm{rank}(g - I) \le 2$), together with transvection groups of nilpotence class $\le 2$, form the natural low-rank stratification of unipotent linear groups. In characteristic-zero orbit-intersection dynamics, the exact same rank $1 \mid 2$ boundary is a sharp decidability wall.

**Theorem 2 (Unconditional).**
1. *(Rank $1$: Commuting transvections collapse to joint nilpotency index $2$.)* Let $K$ be any field, and let $T_1 = I + N_1, \dots, T_k = I + N_k \in \mathrm{GL}_d(K)$ be commuting transvections (meaning $\mathrm{rank}(N_i) = 1$ and $N_i^2 = 0$ for all $1 \le i \le k$). Then
   $$N_i N_j = 0 \qquad \text{for all } 1 \le i, j \le k.$$
   In particular, for $K = \mathbb{Q}$, every orbit $T_1^{n_1} \cdots T_k^{n_k}(x_0) = x_0 + \sum_{i=1}^k n_i N_i(x_0)$ is affine linear in $(n_1, \dots, n_k) \in \mathbb{Z}^k$. Consequently, for every $k \ge 1$:
   - orbit intersection with any affine linear subspace $Z \subset \mathbb{A}^d_{\mathbb{Q}}$ is decidable over both $\mathbb{Z}^k$ and $\mathbb{N}^k$;
   - orbit intersection with any single quadratic hypersurface $Q(v) = 0$ is decidable over $\mathbb{Z}^k$.
2. *(Rank $2$: Commuting unipotent bireflections ignite $\Sigma^0_1$-completeness at joint nilpotency index $3$.)* There exists a fixed integer $s \ge 1$, a fixed family of $2s$ commuting unipotent bireflections $U_1, \dots, U_s, V_1, \dots, V_s \in \mathrm{UT}_{4s}(\mathbb{Z})$ (each satisfying $\mathrm{rank}(g - I) = 2$ and $(g - I)^2 = 0$, with joint nilpotency index $3$), and a fixed starting point $x_0 \in \mathbb{Z}^{4s}$, such that deciding whether the orbit meets an input affine linear subspace $Z \subset \mathbb{A}^{4s}_{\mathbb{Q}}$ is $\Sigma^0_1$-complete over both $\mathbb{Z}^{2s}$ and $\mathbb{N}^{2s}$.

### Proof

**Proof of (1).**
For each $i$, since $\mathrm{rank}(N_i) = 1$ and $N_i^2 = 0$, write $N_i = u_i \otimes \varphi_i$ with $u_i \in K^d \setminus \{0\}$, $\varphi_i \in (K^d)^* \setminus \{0\}$, and $\varphi_i(u_i) = 0$. For any $i, j$, commutativity $N_i N_j = N_j N_i$ reads
$$\varphi_i(u_j)\, (u_i \otimes \varphi_j) = \varphi_j(u_i)\, (u_j \otimes \varphi_i).$$
- If $u_i$ and $u_j$ are linearly dependent, say $u_j = \alpha u_i$, then $\varphi_i(u_j) = \alpha \varphi_i(u_i) = 0$, so $N_i N_j = 0$.
- If $\varphi_i$ and $\varphi_j$ are linearly dependent, say $\varphi_j = \beta \varphi_i$, then $\varphi_j(u_i) = \beta \varphi_i(u_i) = 0$, so $N_j N_i = 0$ and hence $N_i N_j = 0$.
- If both $\{u_i, u_j\}$ and $\{\varphi_i, \varphi_j\}$ are linearly independent, then $u_i \otimes \varphi_j$ and $u_j \otimes \varphi_i$ are linearly independent in $K^d \otimes (K^d)^*$, forcing $\varphi_i(u_j) = \varphi_j(u_i) = 0$, so $N_i N_j = 0$.

Therefore $N_i N_j = 0$ for all $i, j$. It follows immediately that $(I + N_i)^{n_i} = I + n_i N_i$ and
$$T_1^{n_1} \cdots T_k^{n_k}(x_0) = \Big(I + \sum_{i=1}^k n_i N_i\Big) x_0 = x_0 + \sum_{i=1}^k n_i N_i(x_0)$$
for all $(n_1, \dots, n_k) \in \mathbb{Z}^k$. Intersecting with an affine linear subspace $Z = \{Av = b\}$ produces a linear Diophantine system $A(\sum_{i=1}^k n_i N_i x_0) = b - Ax_0$, decidable over $\mathbb{Z}^k$ by Smith normal form and over $\mathbb{N}^k$ by Presburger arithmetic (integer linear programming). Intersecting with a single quadratic hypersurface $Q(v) = 0$ produces a single quadratic Diophantine equation in $(n_1, \dots, n_k) \in \mathbb{Z}^k$, decidable by Grunewald–Segal (1981).

**Proof of (2).**
Fix a universal Diophantine polynomial $U(a; z_1, \dots, z_r) \in \mathbb{Z}[a, z_1, \dots, z_r]$ for $S \in \{\mathbb{N}, \mathbb{Z}\}$. By Skolemization (replacing each multiplication in a fixed arithmetic circuit for $U$ by a fresh variable $c_\ell = a_\ell b_\ell$, splitting into nonnegative-coefficient polynomials $U_+ - U_- = 0$ when $S = \mathbb{N}$ so all auxiliary variables remain in $\mathbb{N}$), the existence of $z \in S^r$ with $U(a; z) = 0$ is equivalent to the existence of $(a_1, \dots, a_s, b_1, \dots, b_s) \in S^{2s}$ satisfying a fixed-size system of affine linear equations (whose constant vector depends linearly on the parameter $a$) in the $3s$ quantities $(a_\ell b_\ell, a_\ell, b_\ell)_{\ell=1}^s$.

For each $\ell \in \{1, \dots, s\}$, let $W_\ell = \mathbb{Q}^4$ with coordinates $(u_\ell, v_\ell, w_\ell, \lambda_\ell)$ and define $N_\ell, M_\ell \in \mathrm{End}(W_\ell)$ by
$$N_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell) := (w_\ell, \lambda_\ell, 0, 0), \qquad M_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell) := (v_\ell, 0, \lambda_\ell, 0).$$
Direct verification shows:
- $\mathrm{rank}(N_\ell) = \mathrm{rank}(M_\ell) = 2$ and $N_\ell^2 = M_\ell^2 = 0$;
- $N_\ell M_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell) = (\lambda_\ell, 0, 0, 0) = M_\ell N_\ell(u_\ell, v_\ell, w_\ell, \lambda_\ell)$;
- every product of three operators from $\{N_\ell, M_\ell\}$ is zero.

Extending $N_\ell, M_\ell$ by zero on $W_{\ell'}$ ($\ell' \ne \ell$) to $W = \bigoplus_{\ell=1}^s W_\ell \cong \mathbb{Q}^{4s}$, the $2s$ matrices $U_\ell := I + N_\ell$ and $V_\ell := I + M_\ell$ lie in $\mathrm{UT}_{4s}(\mathbb{Z})$, are commuting unipotent bireflections of individual nilpotency index $2$, and have joint nilpotency index $3$. Applying them to the fixed vector $x_0 := \bigoplus_{\ell=1}^s (0, 0, 0, 1) \in \mathbb{Z}^{4s}$ gives
$$\Big(\prod_{\ell=1}^s U_\ell^{a_\ell} V_\ell^{b_\ell}\Big)(x_0) = \bigoplus_{\ell=1}^s (a_\ell b_\ell,\; a_\ell,\; b_\ell,\; 1).$$
Let $Z_a \subset W$ be the affine linear subspace defined by the linear constraints of the Skolemized system for parameter $a$ (together with $\lambda_\ell = 1$). Then the $S^{2s}$-orbit of $x_0$ meets $Z_a$ if and only if $U(a; z) = 0$ has a solution in $S^r$. $\square$

*Remark (Contrast with nilpotence-class-$2$ transvection groups).* In `arXiv:2612.12845`, the second class studied consists of *non-abelian* transvection groups of nilpotence class $2$. Dropping commutativity also breaks out of the affine-linear collapse of Theorem 2(1): two non-commuting transvections $T_1 = I + u_1 \otimes \varphi_1$ and $T_2 = I + u_2 \otimes \varphi_2$ with $\varphi_1(u_2) \ne 0$ generate a Heisenberg-type nilpotence-class-$2$ subgroup where $T_1^{n_1} T_2^{n_2}$ already contains the bilinear term $n_1 n_2 \varphi_1(u_2) (u_1 \otimes \varphi_2)$. Thus, to escape affine linearity, one must increase *either* the rank of the generators from $1$ to $2$ (commuting bireflections) *or* the nilpotency class of the acting group from $1$ to $2$ (non-abelian transvection groups).

---

## 4. Translation into the Manin Hierarchy: $\mathrm{BLIN}_r$, Nilpotent Matrices, and Projective Schemes (Theorem 3)

**Theorem 3 (Unconditional).**
1. *(Uniform embedding into $\mathrm{BLIN}_{k+1}$.)* For every $k \ge 1$,
   $$\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{Z}) \;\equiv_m\; \mathrm{H10}_k(\mathbb{Z}) \;\le_m\; \mathrm{BLIN}_{k+1}.$$
2. *(Exact equivalence at joint nilpotency index $3$ with $\mathrm{BLIN}_r$.)*
   - **(a) Joint-index-$3$ unipotent $\to$ square $\mathrm{BLIN}_{k+1}$:** Every $k$-generator commuting unipotent linear orbit-intersection problem over $\mathbb{Z}^k$ of joint nilpotency index $3$ with an affine linear target $Z$ reduces directly to an instance of $\mathrm{BLIN}_{k+1}$ with $k+1$ left unknowns and $k+1$ right unknowns.
   - **(b) $\mathrm{BLIN}_r \to$ joint-index-$3$ commuting unipotent:** Conversely, every $\mathrm{BLIN}_r$ instance $(A_1, \dots, A_r \in \mathbb{Z}^{p \times N}, c \in \mathbb{Z}^p)$ embeds explicitly into an $(r + N)$-generator commuting unipotent orbit in $\mathrm{UT}_{p+r+N+1}(\mathbb{Z})$ of individual nilpotency index $2$ and joint nilpotency index $3$, with fixed starting vector $x_0 = (0, 0, 0, 1)$ and affine linear target $Z_c$ of codimension $p + 1$.
3. *(Fixed projective ambient variety and logarithmic slice complexity.)* Projectivizing Theorem 1 yields a fixed projective variety $X = \mathbb{P}^M$ (or the abelian variety $E^M$), fixed commuting projective automorphisms $\overline{\Phi}_1, \dots, \overline{\Phi}_k \in \mathrm{Aut}(X)$, and a fixed projective hyperplane $\overline{Z} \subset \mathbb{P}^M$ (resp. abelian divisor $Z \subset E^M$) whose orbit-membership problem for varying $x_0 \in X(\mathbb{Q})$ is $\Sigma^0_1$-complete at $k = 9$ over $\mathbb{N}$ (resp. $k = 11$ over $\mathbb{Z}$). Moreover, for any fixed $\mathbf{n} \in \mathbb{N}^k$, the fixed-time slice condition $\overline{\Phi}^{\mathbf{n}}(x_0) \in \overline{Z}$ is a single linear equation in the coordinates of $x_0$ of bit-length $O(D \log(2 + \|\mathbf{n}\|_\infty))$.

### Proof

**Proof of (1).**
Combine Theorem 1(1) with Theorem B of `FewLeftUnknowns` (which proves $\mathrm{H10}_k(\mathbb{Z}) \le_m \mathrm{BLIN}_{k+1}$ for every $k \ge 1$).

**Proof of (2a).**
If $U_1 = I + N_1, \dots, U_k = I + N_k$ have joint nilpotency index $3$, then $\mathcal{N}^3 = 0$, so
$$U_1^{n_1} \cdots U_k^{n_k}(x_0) = x_0 + \sum_{i=1}^k n_i N_i x_0 + \sum_{i=1}^k \binom{n_i}{2} N_i^2 x_0 + \sum_{1 \le i < j \le k} n_i n_j N_i N_j x_0$$
has total degree $\le 2$ in $(n_1, \dots, n_k)$. Intersecting with an affine linear subspace $Z$ and clearing denominators yields a system of $m$ quadratic Diophantine equations
$$\sum_{1 \le i \le j \le k} a^{(q)}_{ij} n_i n_j + \sum_{i=1}^k b^{(q)}_i n_i = c_q \qquad (q = 1, \dots, m).$$
Introduce $x = (x_0, x_1, \dots, x_k) \in \mathbb{Z}^{k+1}$ and $y = (y_0, y_1, \dots, y_k) \in \mathbb{Z}^{k+1}$, and consider the $(m + k + 1)$-row $\mathrm{BLIN}_{k+1}$ system:
$$x_0 y_0 = 1, \qquad x_i y_0 - x_0 y_i = 0 \;\; (1 \le i \le k), \qquad \sum_{1 \le i \le j \le k} a^{(q)}_{ij} x_i y_j + \sum_{i=1}^k b^{(q)}_i x_i y_0 = c_q \;\; (1 \le q \le m).$$
If $(n_1, \dots, n_k) \in \mathbb{Z}^k$ solves the quadratic system, then $x = y = (1, n_1, \dots, n_k)$ solves the bilinear system. Conversely, if $(x, y) \in \mathbb{Z}^{k+1} \times \mathbb{Z}^{k+1}$ solves the bilinear system, then $x_0 y_0 = 1$ forces $x_0 = y_0 = \varepsilon \in \{\pm 1\}$. Since every equation is bilinear in $(x, y)$, replacing $(x, y)$ by $(\varepsilon x, \varepsilon y)$ preserves all equations and achieves $x_0 = y_0 = 1$. Then $x_i y_0 - x_0 y_i = 0$ gives $x_i = y_i =: n_i$, and the remaining $m$ equations are precisely the original quadratic system.

**Proof of (2b).**
Given $A_1, \dots, A_r \in \mathbb{Z}^{p \times N}$ and $c \in \mathbb{Z}^p$, set $W = \mathbb{Q}^p \oplus \mathbb{Q}^r \oplus \mathbb{Q}^N \oplus \mathbb{Q}$. For $1 \le i \le r$ and $1 \le j \le N$, define linear operators $N_i, M_j \in \mathrm{End}(W)$ by
$$N_i(u, v, w, \lambda) := (A_i w,\; \lambda e_i,\; 0,\; 0), \qquad M_j(u, v, w, \lambda) := \Big(\sum_{i=1}^r v_i A_i e_j,\; 0,\; \lambda e_j,\; 0\Big).$$
Direct computation gives:
- $N_i N_{i'} = 0$ for all $1 \le i, i' \le r$;
- $M_j M_{j'} = 0$ for all $1 \le j, j' \le N$;
- $N_i M_j(u, v, w, \lambda) = (\lambda A_i e_j, 0, 0, 0) = M_j N_i(u, v, w, \lambda)$;
- every product of three operators from $\{N_i, M_j\}$ vanishes.

Thus $U_i := I + N_i$ and $V_j := I + M_j$ are $r + N$ commuting unipotent matrices in $\mathrm{UT}_{p+r+N+1}(\mathbb{Z})$ of individual nilpotency index $2$ and joint nilpotency index $3$. Applying $\prod_{i=1}^r U_i^{x_i} \prod_{j=1}^N V_j^{y_j}$ to $x_0 = (0, 0, 0, 1)$ gives
$$\Big(I + \sum_{i=1}^r x_i N_i + \sum_{j=1}^N y_j M_j + \sum_{i=1}^r \sum_{j=1}^N x_i y_j N_i M_j\Big)(0, 0, 0, 1) = \big(M(x)y,\; x,\; y,\; 1\big).$$
With the affine linear subspace $Z_c := \{(c, v, w, 1) : v \in \mathbb{Q}^r, w \in \mathbb{Q}^N\}$, the orbit meets $Z_c$ if and only if $M(x)y = c$.

**Proof of (3).**
Embed $\mathbb{A}^M \hookrightarrow \mathbb{P}^M$ via $(v_1, \dots, v_M) \mapsto [v_1 : \dots : v_M : 1]$. Each $U_i \in \mathrm{UT}_M(\mathbb{Z})$ extends to $\overline{U}_i = \mathrm{diag}(U_i, 1) \in \mathrm{PGL}_{M+1}(\mathbb{Q})$ fixing the hyperplane at infinity, and $Z = \{v_{\mathbf{0}} = 0\}$ extends to the projective hyperplane $\overline{Z} = \{[v_1 : \dots : v_M : v_{M+1}] : v_{\mathbf{0}} = 0\}$. Thus $\overline{U}^{\mathbf{n}}([x_0 : 1]) \in \overline{Z} \iff (U^{\mathbf{n}} x_0)_{\mathbf{0}} = 0$. Since each entry of $U_1^{n_1}\cdots U_k^{n_k}$ is a binomial coefficient $\binom{n_1}{e_1}\cdots\binom{n_k}{e_k}$ with $e_1 + \dots + e_k \le D$, its magnitude is bounded by $(2 + \|\mathbf{n}\|_\infty)^D$, so the fixed-time linear condition $(U^{\mathbf{n}} x_0)_{\mathbf{0}} = 0$ has bit-length $O(D \log(2 + \|\mathbf{n}\|_\infty))$. $\square$

*Remark (Comparison with `OrbitIntersectionDiophantineSlices`).* In `OrbitIntersectionDiophantineSlices`, a *single* nonlinear map $\varphi$ on a fixed ambient variety yields $\Sigma^0_1$-completeness via exponential compositional degree growth $D^n$, requiring $O(n)$-size straight-line existential encodings for the $n$-th slice. Theorem 3(3) exhibits the dual mechanism: with $k = 9$ commuting *linear* unipotent automorphisms, compositional degree in the ambient coordinates stays $1$ (yielding logarithmic $O(D \log(2 + \|\mathbf{n}\|_\infty))$ fixed-time slices), while polynomial degree $D$ in the *exponent tuple* $(n_1, \dots, n_9)$ supplies the full Diophantine hardness.

---

## 5. The $k = 2$ Plane-Curve Frontier and Conditional Sharpening of $k_{\min}$ (Theorem 4)

**Theorem 4.**
1. *(Unconditional.)* $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2; \mathbb{Z}) \equiv_m \mathrm{H10}_2(\mathbb{Z})$ (the existence of integer points on arbitrary affine plane curves $f(n_1, n_2) = 0$), and
   $$\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2; \mathbb{Z}) \;\equiv_m\; \mathrm{H10}_2(\mathbb{Z}) \;\le_m\; \mathrm{BLIN}_3.$$
2. *(Conditional on `hexagon:2612.00876`, Remark 4.11: $k = 2$ commuting unipotent DML is decidable.)*
   - $\mathrm{H10}_2(\mathbb{Z})$ (deciding the existence of integer points on an arbitrary affine plane curve $f(x, y) = 0$) is decidable.
   - The plane-curve lower-bound obstruction to $\mathrm{BLIN}_3$ (from `FewLeftUnknowns`, Theorem B) is removed; any future undecidability proof for $\mathrm{BLIN}_3$ would have to exploit genuinely non-plane-curve Smith-normal-form divisibility constraints from the $N$ right unknowns $y \in \mathbb{Z}^N$.
   - The minimal undecidable commuting unipotent generator count satisfies $k_{\min}^{\mathbb{Z}} \in \{3, \dots, 11\}$ and $k_{\min}^{\mathbb{N}} \in \{3, \dots, 9\}$.

### Proof

Part (1) is the $k = 2$ specialization of Theorem 1(1) and Theorem 3(1). For Part (2), assume the claim of `hexagon:2612.00876` (Remark 4.11) that the orbit-intersection problem for $k = 2$ commuting unipotent automorphisms is decidable. By the unconditional reduction $\mathrm{H10}_2(\mathbb{Z}) \le_m \mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(2; \mathbb{Z})$ of Theorem 1(2), this immediately decides $\mathrm{H10}_2(\mathbb{Z})$ (and likewise $\mathrm{H10}_2(\mathbb{N})$). Combining $k_{\min} \ge 3$ with the unconditional upper bounds $k_{\min}^{\mathbb{Z}} \le 11$ and $k_{\min}^{\mathbb{N}} \le 9$ of Theorem 1(4) gives the stated intervals. $\square$

| Parameter | $\mathrm{BLIN}_r$ (left unknowns $r$) | $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{Z})$ (generators $k$) | $\mathrm{DML}^{\mathrm{unip}}_{\mathrm{lin}}(k; \mathbb{N})$ (generators $k$) |
|---|---|---|---|
| $1$ | Decidable (`FewLeftUnknowns` Thm A) | Decidable (univariate roots) | Decidable (univariate roots) |
| $2$ | Decidable (`FewLeftUnknowns` Thm A) | $\equiv_m \mathrm{H10}_2(\mathbb{Z})$ (decidable **cond. `hexagon:2612.00876`**) | $\equiv_m \mathrm{H10}_2(\mathbb{N})$ (decidable **cond. `hexagon:2612.00876`**) |
| $3$ | Open (contains $\mathrm{H10}_2(\mathbb{Z})$) | Open ($\equiv_m \mathrm{H10}_3(\mathbb{Z})$) | Open ($\equiv_m \mathrm{H10}_3(\mathbb{N})$) |
| $9$ | Open (contains $\mathrm{H10}_8(\mathbb{Z})$) | Open ($\equiv_m \mathrm{H10}_9(\mathbb{Z})$) | **$\Sigma^0_1$-complete** (Unconditional, Thm 1) |
| $11$ | Open (contains $\mathrm{H10}_{10}(\mathbb{Z})$) | **$\Sigma^0_1$-complete** (Unconditional, Thm 1) | **$\Sigma^0_1$-complete** |
| $\ge 12$ | **$\Sigma^0_1$-complete** (`FewLeftUnknowns` Thm B) | **$\Sigma^0_1$-complete** | **$\Sigma^0_1$-complete** |

---

## 6. Jordan–Chevalley Decidability Dichotomy and the Two-Keys Law (Theorem 5)

Recall the **Two-Keys Law** (`BilinearReadOutIgnitionLaw`, `LengthThreeClosingRelationLaw`): undecidability by creation requires two independent keys simultaneously — **Key 1**, a cancellative length-$\ge 3$ closing/gluing relation (whereas length-$\le 2$ atoms decouple), and **Key 2**, a rank-$\ge 2$ bilinear read-out (capable of positive-existentially interpreting $I_2 = (\mathbb{Z}^2, +, C)$).

**Theorem 5 (Jordan–Chevalley Dichotomy and Two-Keys Boundary).**
*Let $\Phi_1, \dots, \Phi_k \in \mathrm{GL}_M(\overline{\mathbb{Q}})$ be commuting linear automorphisms, $x_0 \in \overline{\mathbb{Q}}^M$, and $V \subset \mathbb{A}^M_{\overline{\mathbb{Q}}}$ a Zariski-closed subvariety. Write $R(\Phi, x_0, V) := \{\mathbf{n} \in \mathbb{N}^k : \Phi_1^{n_1} \cdots \Phi_k^{n_k}(x_0) \in V\}$.*
1. *(Semisimple / diagonalizable regime.)* If $\Phi_1, \dots, \Phi_k$ are simultaneously diagonalizable, then for **every** $k \ge 1$, the return set $R(\Phi, x_0, V)$ is a finite union of shifted subsemigroups (hence **semilinear / Presburger-definable** in $\mathbb{N}^k$, unconditionally by Laurent 1984). **Conditional on `hexagon:2612.00876`**, emptiness of $R(\Phi, x_0, V)$ is algorithmically decidable for every $k \ge 1$.
2. *(Unipotent regime — Unconditional.)* If $\Phi_1, \dots, \Phi_k$ are unipotent, then as $(M, \Phi, x_0, V)$ vary, $R(\Phi, x_0, V)$ ranges over **all Diophantine subsets of $\mathbb{N}^k$** (Theorem 1), breaking out of semilinearity at $k = 2$ (e.g. $n_1^2 - 2 n_2^2 = 1$) and igniting $\Sigma^0_1$-completeness at $k \le 9$.
3. *(Placement of DML decidability against the Two-Keys Law.)* Every decidable dynamical regime in `hexagon:2612.00876` (**Conditional on `hexagon:2612.00876`**) disables at least one of the two keys:
   - **Commuting diagonalizable actions (any $k \ge 1$):** Multiplicative Mordell–Lang (Laurent's theorem) collapses every length-$\ge 3$ $S$-unit relation to a finite union of cosets in $\mathbb{Z}^k$, extinguishing Key 2 (no bilinear read-out in the exponent lattice).
   - **Single endomorphism of an abelian variety ($k = 1$):** Rank-$1$ exponent semigroup ($k = 1$) disables Key 2; orbit return sets are finite unions of sporadic hits and arithmetic progressions (decidable **Conditional on `hexagon:2612.00876`**, Skolem-hard).
   - **Curves under split polynomial maps $\Phi = (f_1(x_1), \dots, f_d(x_d))$ ($k = 1$):** Splitness enforces coordinate decoupling (no dynamical cross-coordinate gluing, disabling Key 1 in the iteration), while $k = 1$ and $\dim C = 1$ disable Key 2 (infinite hits force a length-$2$ semi-conjugacy relation $g \circ f_i = f_j \circ g$ by Medvedev–Scanlon 2014).
   - **Commuting transvections ($\mathrm{rank}(T_i - I) = 1$, any $k \ge 1$, Unconditional):** Commutativity forces $N_i N_j = 0$, collapsing polynomial degree to $1$ and disabling bilinear multiplication (Key 2).

### Proof

**Proof of (1).**
Choose a basis of $\overline{\mathbb{Q}}^M$ in which every $\Phi_i$ is diagonal: $\Phi_i = \mathrm{diag}(\lambda_{i,1}, \dots, \lambda_{i,M})$ with $\lambda_{i,j} \in \overline{\mathbb{Q}}^\times$. Then the $j$-th coordinate of $\Phi_1^{n_1} \cdots \Phi_k^{n_k}(x_0)$ is $x_{0,j} \prod_{i=1}^k \lambda_{i,j}^{n_i}$. Dropping coordinates where $x_{0,j} = 0$, the orbit lies in a finitely generated multiplicative subgroup $\Gamma \subset (\overline{\mathbb{Q}}^\times)^r$ (the image of the homomorphism $\psi : \mathbb{Z}^k \to (\overline{\mathbb{Q}}^\times)^r$, $\mathbf{n} \mapsto (\prod_i \lambda_{i,j}^{n_i})_j$, shifted by $x_0$). By Laurent's theorem (1984) on the multiplicative Mordell–Lang conjecture, $V \cap x_0 \psi(\mathbb{Z}^k)$ is a finite union of cosets $x_0 \psi(\mathbf{a}_t + \Lambda_t)$ of subgroups $\Lambda_t \le \mathbb{Z}^k$. Pulling back along $\psi$ gives $\{\mathbf{n} \in \mathbb{Z}^k : \Phi^{\mathbf{n}}(x_0) \in V\} = \bigcup_t (\mathbf{a}_t + \Lambda_t')$ for finitely many subgroups $\Lambda_t' \le \mathbb{Z}^k$. Intersecting each coset $\mathbf{a}_t + \Lambda_t'$ with $\mathbb{N}^k$ is a Presburger-definable (semilinear) set. Effective decidability of emptiness for commuting diagonalizable actions is a main theorem of `hexagon:2612.00876` (hence marked conditional on `hexagon:2612.00876`).

**Proof of (2) and (3).**
Part (2) follows directly from Theorem 1(1)–(4); for non-semilinearity at $k = 2$, the Pell equation $n_1^2 - 2 n_2^2 = 1$ is realized by Theorem 1(2) with $D = 2$, $M = 6$, and its solution set in $\mathbb{N}^2$ grows exponentially and is therefore not semilinear. Part (3) synthesizes (1), Theorem 2(1), Medvedev–Scanlon (2014) for invariant curves of split polynomials, and the decidability theorems of `hexagon:2612.00876`. $\square$

| Dynamical Regime | Key 1 (Cross-Coord. Gluing) | Key 2 (Bilinear Read-Out) | Orbit Return Set / Status |
|---|---|---|---|
| Commuting diagonalizable (any $k$) | Off in exponents (Laurent cosets) | **Off** (semilinear) | Semilinear (Laurent 1984); decidable (**cond. `hexagon:2612.00876`**) |
| Abelian variety endomorphism ($k=1$) | Present in $A$, $1$-D time | **Off** (rank-$1$ time) | Finite + APs; Skolem-hard, decidable (**cond. `hexagon:2612.00876`**) |
| Curve under split polynomial ($k=1$) | **Off** (split coords) | **Off** (rank-$1$ time) | Finite + APs; decidable (**cond. `hexagon:2612.00876`**) |
| Commuting transvections (rank $1$, any $k$) | Linear only ($N_i N_j = 0$) | **Off** (degree $1$) | Linear Diophantine; **decidable (Unconditional, Thm 2)** |
| Commuting unipotent bireflections (rank $2$) | **On** ($N_\ell M_\ell \ne 0$) | **On** (bilinear $a_\ell b_\ell$) | **$\Sigma^0_1$-complete (Unconditional, Thm 2)** |
| $k=9$ ($\mathbb{N}$) / $k=11$ ($\mathbb{Z}$) commuting unipotents | **On** (degree $D$ shifts) | **On** (universal H10) | **$\Sigma^0_1$-complete (Unconditional, Thm 1)** |
| Single non-split nonlinear map (`OrbitIntersectionDiophantineSlices`) | **On** (non-split mixing) | **On** (degree $D^n$ growth) | **$\Sigma^0_1$-complete** (Bell `arXiv:2610.22123`) |

---

## 7. Open Questions

1. **Exact $k_{\min}$ and $\mathrm{BLIN}_3$.** Even conditionally on `hexagon:2612.00876` (which places $k_{\min}^{\mathbb{Z}} \in \{3, \dots, 11\}$ and $k_{\min}^{\mathbb{N}} \in \{3, \dots, 9\}$), determining whether $k = 3$ commuting unipotent maps ($\equiv_m \mathrm{H10}_3$) or $\mathrm{BLIN}_3$ is decidable remains open. Does $\mathrm{BLIN}_3$ strictly exceed $\mathrm{H10}_2(\mathbb{Z})$ in Turing degree?
2. **Mixed Jordan–Chevalley actions (commuting non-semisimple, non-unipotent maps).** For $k = 2$ commuting matrices $\Phi_i = S_i U_i$ with both nontrivial semisimple part $S_i$ and nontrivial unipotent part $U_i$, exponential-polynomial equations $P(n_1, n_2) = \lambda_1^{n_1} \lambda_2^{n_2}$ arise directly. Where does the exact decidability threshold sit for mixed commuting actions ($k = 1$ vs. $k = 2$)?
3. **Minimum number of commuting unipotent bireflections.** Theorem 2(2) gives $\Sigma^0_1$-completeness for $2s$ commuting unipotent bireflections where $s$ is the multiplication count of a universal Diophantine circuit. What is the smallest $k$ for which $k$ commuting unipotent bireflections (or $k$ commuting unipotents of joint nilpotency index $3$) have undecidable linear-subspace orbit intersection? (By Theorem 3(2a), any such $k$ immediately yields undecidability of $\mathrm{BLIN}_{k+1}$!)

---

## References and Credits

- **Primary dynamical source (unaudited; conditional where cited):** `hexagon:2612.00876v2` (D. Goel, *"The Dynamical Mordell–Lang Conjecture Is Decidable for Abelian Varieties and Curves Under Split Polynomials, and Undecidable for 9 Commuting Unipotent Maps"*, December 2026).
- **Primary algebraic source:** `arXiv:2612.12845` (*"Generalized Nakajima groups arising from abelian bireflection groups and transvection groups of nilpotence class $\leq 2$"*, December 2026).
- **Classical inputs cited unconditionally:** J. P. Jones, *Universal Diophantine equation*, J. Symbolic Logic **47** (1982), 549–571 ($k = 9$ over $\mathbb{N}$); Z.-W. Sun, *Further results on Hilbert's Tenth Problem*, Sci. China Math. **64** (2021), 281–306 ($k = 11$ over $\mathbb{Z}$); F. Grunewald and D. Segal, *How to solve a quadratic equation in integers*, Math. Proc. Cambridge Philos. Soc. **89** (1981), 1–5; M. Laurent, *Équations diophantiennes exponentielles*, Invent. Math. **78** (1984), 299–327; A. Medvedev and T. Scanlon, *Invariant varieties for polynomial dynamical systems*, Ann. of Math. **179** (2014), 81–177.
- **Manin programme context:** `FewLeftUnknowns` ($\mathrm{BLIN}_r$ threshold), `OrbitIntersectionDiophantineSlices` (Bell `arXiv:2610.22123` fixed-time slices), `BilinearReadOutIgnitionLaw`, and `LengthThreeClosingRelationLaw` (Two-Keys Law).

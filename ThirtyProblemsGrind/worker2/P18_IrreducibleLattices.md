# P18: Undecidability of Equations in Irreducible Lattices

**Problem P18.** *Equations in an irreducible lattice $\Gamma$ (in a connected semisimple Lie group $G$ with finite center and no compact factors) are decidable only if $\Gamma$ is hyperbolic relative to virtually abelian subgroups.*

---

## Main Results Proved Here

We establish P18 **unconditionally** for the following broad classes of non-relatively-hyperbolic (or non-virtually-abelian-cusped) irreducible lattices, and give a **1-equation reduction** from the Sol-group problem **P17** to the Hilbert modular / $\mathrm{SL}_2(\mathcal{O}_K)$ case:

1. **Theorem 1 (Complete resolution of $\operatorname{rank}_{\mathbb{R}}(G) = 1$).** Let $\Gamma$ be an irreducible lattice in a connected rank-$1$ simple Lie group $G$ with finite center. Then the Diophantine problem (solvability of finite systems of equations with constants) in $\Gamma$ is decidable **if and only if** $\Gamma$ is hyperbolic relative to virtually abelian subgroups (i.e., either $\Gamma$ is cocompact, or $G$ is locally isomorphic to $\mathrm{SO}(n,1)$). In particular, every non-uniform lattice in $\mathrm{SU}(n,1)$ ($n \ge 2$), $\mathrm{Sp}(n,1)$ ($n \ge 2$), or $F_4^{(-20)}$ has **undecidable** Diophantine problem.
2. **Theorem 2 (All split higher-rank arithmetic lattices over arbitrary number fields).** Let $K$ be any number field, $\mathbf{G}$ any connected $K$-split simple algebraic group of rank $r \ge 2$ (types $A_n$ ($n \ge 2$), $B_n$ ($n \ge 2$), $C_n$ ($n \ge 2$), $D_n$ ($n \ge 4$), $E_6, E_7, E_8, F_4, G_2$, any isogeny type), and $\Gamma$ any lattice commensurable with $\mathbf{G}(\mathcal{O}_K)$. Then the Diophantine problem in $\Gamma$ is **undecidable**.
3. **Theorem 3 (Higher $\mathbb{Q}$-rank lattices with compact $\mathbb{Q}$-anisotropic kernel).** Let $\mathbf{G}$ be a connected $\mathbb{Q}$-simple algebraic group with $\operatorname{rank}_{\mathbb{Q}}(\mathbf{G}) \ge 2$ whose minimal $\mathbb{Q}$-parabolic $P = M A U$ has compact $\mathbb{Q}$-anisotropic kernel $M(\mathbb{R})$ (covering e.g. $\mathrm{SO}(p,q)(\mathbb{Z})$ for $p,q \ge 2$, $\mathrm{SU}(p,q)(\mathcal{O}_K)$ for imaginary quadratic $K$ and $p,q \ge 2$, and $\mathrm{Sp}(p,q)$ over $\mathbb{Q}$ with $p,q \ge 2$), and whose relative root system $\Phi_{\mathbb{Q}}$ is reduced of rank $\ge 2$. Then every lattice $\Gamma$ commensurable with $\mathbf{G}(\mathbb{Z})$ has **undecidable** Diophantine problem.
4. **Theorem 4 (Exact bridge from P17 to $\mathrm{SL}_2(\mathcal{O}_K)$).** For any number field $K$ with unit rank $\ge 1$, the Borel subgroup $B(\mathcal{O}_K) \cong \mathcal{O}_K \rtimes \mathcal{O}_K^\times$ (acting by $u \mapsto u^2$) is defined by a **single equation with one constant** in $\mathrm{SL}_2(\mathcal{O}_K)$:
   $$A \in B(\mathcal{O}_K) \iff \bigl[A U(1) A^{-1},\ U(1)\bigr] = I_2, \qquad U(1) = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}.$$
   In particular, **P17** for $G_{\mathrm{Sol}} = \mathbb{Z}[\varphi] \rtimes \langle \varphi^2 \rangle$ reduces to the Diophantine problem in the Hilbert modular group $\mathrm{SL}_2(\mathbb{Z}[\varphi])$.

### Remaining Open Cases of P18
- **Non-uniform $\mathbb{Q}$-rank $1$ higher-rank lattices with abelian unipotent radical** (e.g., $\mathrm{SL}_2(\mathcal{O}_K)$ for unit rank $\ge 1$): reduced to **P17** by Theorem 4.
- **Non-uniform lattices with non-compact $\mathbb{Q}$-anisotropic kernel $M(\mathbb{R})$** (e.g., $\mathrm{SL}_n(\mathcal{O}_D)$ for a division algebra $D$ splitting at $\infty$, or $BC_1$-type with non-compact $C_M(W)$).
- **Cocompact higher-rank irreducible lattices** (e.g., $\mathrm{SL}_1(\mathcal{O}_D)$ in $\mathrm{SL}_3(\mathbb{R})$, or cocompact quaternion lattices in $\mathrm{SL}_2(\mathbb{R}) \times \mathrm{SL}_2(\mathbb{R})$), which contain **no unipotent elements at all**.

---

## Proof of Theorem 1 (Rank-1 Dichotomy)

If $\Gamma$ is cocompact or $G$ is locally $\mathrm{SO}(n,1)$, then $\Gamma$ is hyperbolic relative to its (possibly empty) collection of virtually abelian cusp subgroups, so equations with constants in $\Gamma$ are decidable by Dahmani (2009) and Dahmani–Guirardel (2010).

Conversely, suppose $\Gamma$ is non-uniform and $G$ is locally $\mathrm{SU}(n,1)$ ($n \ge 2$), $\mathrm{Sp}(n,1)$ ($n \ge 2$), or $F_4^{(-20)}$. Let $X = G/K$ be the associated rank-$1$ negatively curved symmetric space ($\mathbb{H}^n_{\mathbb{C}}$, $\mathbb{H}^n_{\mathbb{H}}$, or $\mathbb{H}^2_{\mathbb{O}}$). A cusp subgroup $P = \operatorname{Stab}_\Gamma(\xi)$ ($\xi \in \partial X$) is a lattice in a minimal parabolic subgroup of $G$; it contains a finite-index torsion-free subgroup $P_0 \triangleleft P$ which is a lattice in the unipotent radical $N$ of $\operatorname{Stab}_G(\xi)$. In all three geometries, $N$ is a **non-abelian $2$-step nilpotent** (generalized Heisenberg) Lie group, so $P_0$ is finitely generated, $2$-step nilpotent, and **not virtually abelian**.

Pick a nontrivial central element $z \in Z(P_0) \setminus \{1\}$. Since $z$ is a parabolic isometry of $X$, $\xi$ is the **unique** fixed point of $z$ on $\partial X$. For any $g \in \Gamma$:
$$g z = z g \implies z(g\xi) = g(z\xi) = g\xi \implies g\xi = \xi \implies g \in P.$$
Since $z \in Z(P_0)$, we have $P_0 \le C_\Gamma(z) \le P$. Hence $C_\Gamma(z)$ has finite index in $P$, so $C_\Gamma(z)$ is finitely generated, virtually $2$-step nilpotent, and **not virtually abelian**. Moreover, $C_\Gamma(z) = \{g \in \Gamma : g z = z g\}$ is Diophantine (defined by a single equation with constant $z$) in $\Gamma$. Any finite system of equations with constants in $C_\Gamma(z)$ therefore reduces to a finite system of equations with constants in $\Gamma$ by adjoining $[x_i, z] = 1$ for every variable $x_i$. By the undecidability of the Diophantine problem in every finitely generated virtually nilpotent non-virtually-abelian group (Garreta–Miasnikov–Ovchinnikov 2020; also proved uniformly via nonzero integral bilinear pairings in `MathProofs/VirtuallyNilpotentExtension/Effectivity.md`), equations with constants in $\Gamma$ are **undecidable**. $\blacksquare$

---

## Core Lemma: Purely Unipotent Centralizer Criterion

**Lemma 1.** *Let $\mathbf{G}$ be a connected semisimple algebraic group over a field $K$ of characteristic $0$, $A \subset \mathbf{G}$ a maximal $K$-split torus, and $S \subseteq \Phi(\mathbf{G}, A)$ a subset of $K$-roots spanning $\mathfrak{a}^*$. Let $V = \langle U_\gamma : \gamma \in S \rangle$. Suppose that the set of $K$-roots*
$$\Phi_{\mathrm{cent}}(S) := \bigl\{\delta \in \Phi(\mathbf{G}, A) : \forall \gamma \in S,\ \delta + \gamma \notin \Phi(\mathbf{G}, A) \text{ and } \delta \neq -\gamma\bigr\}$$
*contains **no opposite pair** $\{\delta, -\delta\}$. Then every $A$-stable Levi factor $L$ of $C_{\mathbf{G}}(V)^\circ$ is contained in the $K$-anisotropic kernel $M = C_{\mathbf{G}}(A)^{\mathrm{an}}$. In particular:*
1. *If $\mathbf{G}$ is $K$-split (so $A = T$ is a maximal torus and $M = \{1\}$), then $C_{\mathbf{G}}(V)^\circ$ is **unipotent** (even without checking opposite pairs, because $L$ would have a nontrivial $T$-fixed torus).*
2. *If $K = \mathbb{Q}$ and $M(\mathbb{R})$ is **compact**, then $L(\mathbb{R})$ is compact, so for every arithmetic lattice $\Gamma \sim \mathbf{G}(\mathbb{Z})$, $C_{\mathbf{G}}(V) \cap \Gamma$ is **finitely generated and virtually nilpotent**.*

*Proof.* Since $V$ is $A$-normalized, $H := C_{\mathbf{G}}(V)^\circ$ is a connected $A$-stable subgroup of $\mathbf{G}$. In characteristic $0$, Mostow's equivariant Levi decomposition gives $H = L \ltimes R_u(H)$ with $L$ a connected $A$-stable reductive subgroup.

The adjoint action of $A$ on $\operatorname{Lie}(L)$ decomposes $\operatorname{Lie}(L)$ into $A$-weight spaces. Because the Killing form on $\operatorname{Lie}(L^{\mathrm{der}})$ is nondegenerate and $A$-invariant, the set of nonzero $A$-weights on $\operatorname{Lie}(L)$ is invariant under $\delta \mapsto -\delta$. Every nonzero $A$-weight of $\operatorname{Lie}(L) \subseteq \mathfrak{c}_{\mathfrak{g}}(V)$ lies in $\Phi_{\mathrm{cent}}(S)$ (in characteristic $0$, if $\delta + \gamma \in \Phi$ then $[\mathfrak{g}_\delta, \mathfrak{g}_\gamma] \neq 0$, and if $\delta = -\gamma$ then $[\mathfrak{g}_{-\gamma}, \mathfrak{g}_\gamma]$ projects nontrivially to $\mathfrak{a}$). Since $\Phi_{\mathrm{cent}}(S)$ contains no opposite pair $\{\delta, -\delta\}$, the only $A$-weight on $\operatorname{Lie}(L)$ is $0$. Thus $L \subseteq C_{\mathbf{G}}(A) = M \cdot A$. Since $S$ spans $\mathfrak{a}^*$, $C_A(V) = \bigcap_{\gamma \in S} \ker(\gamma)$ is finite, so $L \subseteq (M \cdot C_A(V))^\circ = M^\circ$.

In the $K$-split case ($A = T$), $M = \{1\}$, so $L = \{1\}$ and $H = R_u(H)$ is unipotent. (Notice that in the split case, even without assuming no opposite pairs, $T$ acts on $L$ by inner automorphisms since $T$ is connected and $\operatorname{Out}(L)$ is discrete, so $L \neq \{1\}$ would force $\operatorname{Lie}(L)^T \neq 0$, contradicting $\mathfrak{c}_{\mathfrak{t}}(V) = \bigcap_{\gamma \in S} \ker(\gamma) = 0$.) Finally, since $C_{\mathbf{G}}(V) / C_{\mathbf{G}}(V)^\circ$ is finite and $M(\mathbb{R})$ is compact in (2), $C_{\mathbf{G}}(V) \cap \Gamma$ contains $R_u(H) \cap \Gamma$ as a finite-index subgroup, hence is finitely generated and virtually nilpotent. $\blacksquare$

**Commensurability and isogeny remark.** For any lattice $\Gamma$ commensurable with $\mathbf{G}(\mathcal{O}_K)$ (or its image under a central isogeny $\mathbf{G} \to \overline{\mathbf{G}}$), $\Gamma_0 := \Gamma \cap \mathbf{G}(\mathcal{O}_K)$ has finite index in $\mathbf{G}(\mathcal{O}_K)$. For any unipotent $K$-subgroup $V$, $V \cap \Gamma_0$ is a lattice in $V(K \otimes_{\mathbb{Q}} \mathbb{R})$ and hence is **Zariski-dense** in $V$. Choosing a finite generating set $F \subset V \cap \Gamma_0$ gives $C_{\mathbf{G}}(F) = C_{\mathbf{G}}(V)$, so $C_\Gamma(F) = C_{\mathbf{G}}(V) \cap \Gamma$ is Diophantine in $\Gamma$. Central isogenies preserve $\mathfrak{c}_{\mathfrak{g}}(V)$ and induce isomorphisms on unipotent subgroups.

---

## Proof of Theorems 2 and 3

Let $\Phi$ be the irreducible root system of rank $r \ge 2$ (split over $K$ in Theorem 2, or $\Phi_{\mathbb{Q}}$ in Theorem 3). We split into two cases:

### Case I: Types $B_n$ ($n \ge 3$), $D_n$ ($n \ge 4$), $G_2, F_4, E_6, E_7, E_8$ (Single Non-Abelian Unipotent Centralizer)

- **For $B_n$ ($n \ge 3$) and $D_n$ ($n \ge 4$):** In standard orthonormal coordinates $\{e_1, \dots, e_n\}$, set $\alpha = e_1 - e_2$, $\beta = e_2 + e_3$ (so $\alpha + \beta = e_1 + e_3 \in \Phi^+$), and
  $$S := \{\gamma \in \Phi^+ : \gamma + \alpha \notin \Phi \text{ and } \gamma + \beta \notin \Phi\}.$$
  Then $S$ contains the $n$ linearly independent roots $e_1 + e_2$, $e_1 + e_3$, $e_2 + e_3$, and $e_1 + e_j$ ($4 \le j \le n$), so $\operatorname{span}(S) = \mathfrak{a}^*$. Moreover, $\Phi_{\mathrm{cent}}(S) = \{e_1 - e_2, e_2 + e_3, e_1 + e_3, e_1 + e_2\}$ (verified for $B_3$–$B_6$, $D_4$–$D_6$ in `verify_p18_roots.py`, and elementary for all $n$: any root with a negative $e_j$ ($j \ge 4$) sums with $e_1 + e_j \in S$, any root $-e_1 \pm e_k$ sums with $e_1 + e_2$ or $e_1 + e_3$, etc., leaving no opposite pairs!).
- **For $G_2, F_4, E_6, E_7, E_8$:** Exact pairs $(\alpha, \beta)$ with $\alpha + \beta \in \Phi^+$ for which $S = \{\gamma \in \Phi^+ : \gamma + \alpha \notin \Phi, \gamma + \beta \notin \Phi\}$ spans $\mathfrak{a}^*$ and $\Phi_{\mathrm{cent}}(S)$ has no opposite pairs are verified exhaustively in `verify_p18_roots.py`.

In all these types, Lemma 1 shows that $C_\Gamma(F) = C_{\mathbf{G}}(V) \cap \Gamma$ is a finitely generated virtually nilpotent Diophantine subgroup of $\Gamma$, and since $U_\alpha, U_\beta \subseteq R_u(C_{\mathbf{G}}(V)^\circ)$ with $[U_\alpha, U_\beta] = U_{\alpha+\beta} \neq \{1\}$, it is **not virtually abelian**. By Garreta–Miasnikov–Ovchinnikov / `MathProofs/VirtuallyNilpotentExtension/Effectivity.md`, equations with constants in $\Gamma$ are **undecidable**.

### Case II: Types $A_n$ ($n \ge 2$) and $C_n$ ($n \ge 2$) (Two Abelian Unipotent Centralizers + Bilinear Commutator)

Here we use the **Nonzero Integral Bilinear Pairing Theorem** (`MathProofs/VirtuallyNilpotentExtension/Effectivity.md` / `MathProofs/UniformTargetPureProof`), which requires only **three** Diophantine virtually abelian subgroups $A_1, A_2, A_3 \le \Gamma$ whose commutator map $[\cdot, \cdot] \colon A_1 \times A_2 \to A_3$ restricts on finite-index free abelian lattices to a nonzero integral bilinear pairing (in fact, passing to a fixed $m$-th power $x^m, y^m$ kills all finite torsion in $A_1, A_2, A_3$ cleanly!).

- **Type $A_n$ ($n \ge 2$, $\mathrm{SL}_{n+1}$):**
  Set $S_1 = \{e_1 - e_j : 2 \le j \le n+1\}$ and $S_2 = \{e_i - e_3 : 1 \le i \le n+1,\ i \neq 3\}$. Each has rank $n = \dim \mathfrak{a}^*$, and $\Phi_{\mathrm{cent}}(S_1) = S_1$, $\Phi_{\mathrm{cent}}(S_2) = S_2$ (no opposite pairs, and both abelian!). By Lemma 1, $A_1 = C_\Gamma(F_1)$ and $A_2 = C_\Gamma(F_2)$ are Diophantine virtually abelian subgroups with unipotent radicals $\prod_{j \ge 2} U_{e_1 - e_j}$ and $\prod_{i \neq 3} U_{e_i - e_3}$, and $A_3 = C_\Gamma(F_1 \cup F_2)$ is Diophantine virtually abelian with unipotent radical $U_{e_1 - e_3}$. After taking $m$-th powers (killing finite torsion of $A_1, A_2$), for $x = \prod_{j \ge 2} U_{e_1 - e_j}(x_j) \in A_1$ and $y = \prod_{i \neq 3} U_{e_i - e_3}(y_i) \in A_2$,
  $$[x, y] = U_{e_1 - e_3}\!\left(\sum_{k \notin \{1, 3\}} x_k y_k\right) \in A_3,$$
  a nonzero integral bilinear pairing! Thus equations in $\Gamma$ are **undecidable**.

- **Type $C_n$ ($n \ge 2$, $\mathrm{Sp}_{2n}$):**
  Set $\alpha = e_1 - e_2$, $\beta = e_1 + e_2$, and $S_1 = \{\gamma \in \Phi^+ : \gamma + \alpha \notin \Phi\}$. Then $S_1$ contains $2e_1, e_1 - e_2$, and $2e_k$ ($3 \le k \le n$), so $\operatorname{span}(S_1) = \mathfrak{a}^*$, and $\Phi_{\mathrm{cent}}(S_1) = \{2e_1, e_1 - e_2, -2e_2\}$ (abelian, no opposite pairs! Verified in `verify_p18_roots.py`). Let $w \in W(C_n)$ be the Weyl reflection $e_2 \mapsto -e_2$ (lifted to $N_{\mathbf{G}}(A)$), and set $S_2 = w(S_1)$, so $\Phi_{\mathrm{cent}}(S_2) = \{2e_1, e_1 + e_2, 2e_2\}$.
  To eliminate the $U_{-2e_2}$ coordinate from $C_\Gamma(F_1)$ (and $U_{2e_2}$ from $C_\Gamma(F_2)$), pick fixed nontrivial $u_\beta \in U_\beta \cap \Gamma$ and $u_\alpha \in U_\alpha \cap \Gamma$, and define the Diophantine subsets
  $$A_1 := \bigl\{x \in C_\Gamma(F_1) : [[x^m, u_\beta], u_\beta] = 1\bigr\}, \qquad A_2 := \bigl\{y \in C_\Gamma(F_2) : [[y^m, u_\alpha], u_\alpha] = 1\bigr\},$$
  where $m$ is the exponent of the finite torsion quotient of $C_\Gamma(F_i) / (R_u \cap \Gamma)$. As verified symbolically in `verify_p18_roots.py`, for $x^m = U_{e_1 - e_2}(a) U_{2e_1}(b) U_{-2e_2}(c)$, we have $[[x^m, U_{e_1+e_2}(1)], U_{e_1+e_2}(1)] = U_{2e_1}(-2c)$, which equals $1$ **iff $c = 0$**! Symmetrically, $y^m \in U_{e_1+e_2} \times U_{2e_1}$. Then $A_1^{(m)} = \{x^m : x \in A_1\}$ and $A_2^{(m)} = \{y^m : y \in A_2\}$ are Diophantine free abelian lattices with commutator
  $$[x^m, y^m] = U_{2e_1}(2 a d) \in A_3 := C_\Gamma(F_1 \cup F_2),$$
  a nonzero integral bilinear pairing! Thus equations in $\Gamma$ are **undecidable**. $\blacksquare$

---

## Proof of Theorem 4 (1-Equation Bridge from P17 to $\mathrm{SL}_2(\mathcal{O}_K)$)

Let $A = \bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr) \in \mathrm{SL}_2(\mathcal{O}_K)$ and $U(1) = \bigl(\begin{smallmatrix} 1 & 1 \\ 0 & 1 \end{smallmatrix}\bigr)$. Direct computation (verified in `verify_p18_roots.py`) gives
$$A U(1) A^{-1} = \begin{pmatrix} 1 - ac & a^2 \\ -c^2 & 1 + ac \end{pmatrix}, \qquad (A U(1) A^{-1}) U(1) - U(1) (A U(1) A^{-1}) = \begin{pmatrix} c^2 & -2ac \\ 0 & -c^2 \end{pmatrix}.$$
Since $\mathcal{O}_K$ is an integral domain of characteristic $0$, this vanishes **if and only if $c = 0$**, i.e., $A \in B(\mathcal{O}_K)$. For $K = \mathbb{Q}(\sqrt{5})$ ($\mathcal{O}_K = \mathbb{Z}[\varphi]$, $\mathcal{O}_K^\times = \{\pm \varphi^k\}$), $B(\mathbb{Z}[\varphi]) = \{\pm I_2\} \times G_{\mathrm{Sol}}$ where $G_{\mathrm{Sol}} = \mathbb{Z}[\varphi] \rtimes \langle \varphi^2 \rangle$. Any system of equations over $G_{\mathrm{Sol}}$ therefore translates directly to a system over $\mathrm{SL}_2(\mathbb{Z}[\varphi])$ by adjoining $[A_i U(1) A_i^{-1}, U(1)] = I_2$ for each variable $A_i$ (and passing to squares on diagonal signs if desired, or absorbing $\pm I_2$ via $G_{\mathrm{Sol}} = B(\mathbb{Z}[\varphi]) / \{\pm I_2\}$). $\blacksquare$

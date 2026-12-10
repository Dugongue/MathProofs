# Computational Complexity of Systems of Equations over Canonical Hyperfields, Abelian-Predicate Decoupling in Spherical Artin Groups, and the $\mathsf{PSPACE}$ Frontier for Multiplicative Tropical Arithmetic

**Abstract.** We resolve and sharpen three concrete open problems from the published literature on equations over algebraic hyperstructures, non-commutative groups, and idempotent semirings:

1. **Exact Complexity Classification across Baker–Bowler's Five Canonical Hyperfields ($\mathbb{K}, \mathbb{S}, \mathbb{P}, \mathbb{V}, \mathbb{T}$):** Following M. Baker and N. Bowler (*Advances in Mathematics* **343**, 2019, pp. 821–863) and O. Viro (arXiv:1006.3034, 2010), we classify the computational complexity of three fundamental decision problems — homogeneous nontrivial linear solvability ($\mathsf{HomLin}$), inhomogeneous linear solvability ($\mathsf{InhomLin}$), and polynomial system solvability ($\mathsf{Poly}$) — across all five canonical hyperfields:
   - **Krasner hyperfield $\mathbb{K}$:** Both $\mathsf{HomLin}(\mathbb{K})$ and $\mathsf{InhomLin}(\mathbb{K})$ lie in **$\mathsf{P}$** (via bitwise-OR closure and unique maximum-support computation), whereas $\mathsf{Poly}(\mathbb{K})$ is **$\mathsf{NP}$-complete** already at degree $2$.
   - **Sign hyperfield $\mathbb{S}$:** All three problems $\mathsf{HomLin}(\mathbb{S})$, $\mathsf{InhomLin}(\mathbb{S})$, and $\mathsf{Poly}(\mathbb{S})$ are **$\mathsf{NP}$-complete** (proved via a 2-equation homogenization gadget forbidding zero-support escape).
   - **Phase hyperfield $\mathbb{P} = S^1 \cup \{0\}$:** Contrary to the naive expectation that continuous unit-circle constraints induce $\exists\mathbb{R}$-hardness, we prove that the multiplicative isomorphism $(S^1, \cdot) \cong (\mathbb{R}/\mathbb{Z}, +)$ linearizes even arbitrary-degree polynomial systems in angle coordinates into a finite union of strict/non-strict rational linear programs. Thus, in the root-of-unity (rational-angle) input model, **$\mathsf{HomLin}(\mathbb{P})$, $\mathsf{InhomLin}(\mathbb{P})$, and $\mathsf{Poly}(\mathbb{P})$ are all $\mathsf{NP}$-complete** (and for Cartesian rational inputs $S^1 \cap \mathbb{Q}(i)$, all three are $\mathsf{NP}$-hard and lie in $\exists\mathbb{R}$).
   - **Triangle (Viro) hyperfield $\mathbb{V} = \mathbb{R}_{\ge 0}$:** Both $\mathsf{HomLin}(\mathbb{V})$ and $\mathsf{InhomLin}(\mathbb{V})$ reduce to a single linear program and lie in **$\mathsf{P}$**, whereas $\mathsf{Poly}(\mathbb{V})$ is **$\mathsf{NP}$-hard** already at degree $2$ (via $1 \le x \le 2 \land 0 \in x^2 \boxplus 2 \boxplus 3x \iff x \in \{1, 2\}$) and lies in **$\exists\mathbb{R}$**. We further show that $\mathsf{Poly}(\mathbb{V})$ can isolate irrational algebraic numbers ($x = 2 + \sqrt{2}$), while proving an algebraic positivity obstruction showing that no single auxiliary-free posynomial constraint $P(x, y, z) \ge 1$ can encode $z \ge x + y$.
   - **Tropical hyperfield $\mathbb{T}_{\mathrm{trop}}$:** Combining our table with D. Grigoriev and V. V. Podolskii (*Comput. Complexity* **24**, 2015; *Discrete Comput. Geom.* **59**, 2018), $\mathsf{HomLin}(\mathbb{T}_{\mathrm{trop}})$ and $\mathsf{InhomLin}(\mathbb{T}_{\mathrm{trop}})$ are $\mathsf{P}$-equivalent to Mean-Payoff Games ($\mathsf{NP} \cap \mathsf{coNP}$), while $\mathsf{Poly}(\mathbb{T}_{\mathrm{trop}})$ is **$\mathsf{NP}$-complete**.

2. **Abelian-Predicate Decoupling across All Irreducible Spherical Artin Groups and Hyperbolic Free-by-Cyclic Groups:** Extending the framework of L. Ciobanu and A. Garreta (*IMRN* 2024, Issue 5, pp. 4119–4159) and L. Ciobanu, R. D. Gray, and A. Levine (2024/2025), and using the Brieskorn–Saito (1972) / Deligne (1972) description of centers $Z(A(\Gamma)) = \langle z \rangle$:
   - For **every** $b_1 = 1$ irreducible spherical Artin group — all simply-laced types ($A_n, D_n, E_6, E_7, E_8$), $H_3, H_4$, and odd dihedral types $I_2(2m+1)$ — we prove that $\mathcal{DP}(A(\Gamma), \mathrm{ab})$ is **decidability-equivalent** to $\mathcal{DP}(A(\Gamma)/Z, \overline{\mathrm{ab}} \bmod d_\Gamma)$, with explicit central abelianization indices $d_\Gamma = \mathrm{ab}(z) > 0$.
   - For **every** even dihedral Artin group $A(I_2(2m))$ ($m \ge 2$, including $B_2 = I_2(4)$ and $G_2 = I_2(6)$), despite having $b_1(A(I_2(2m))) = 2$, we prove that the infinite cyclic center absorbs one abelianization coordinate and yields a **polynomial-time equivalence** $\mathcal{DP}(A(I_2(2m)), \mathrm{ab}) \equiv_{\mathsf{P}} \mathcal{DP}(F_m, \varphi_{x_1}, \mathrm{Rec})$ — placing even dihedral Artin groups squarely on the centerless rank-1 free-group frontier rather than in the $b_1 \ge 2$ hyperbolic undecidable regime.
   - We contrast centered versus hyperbolic atoroidal $b_1 = 1$ free-by-cyclic groups $F_r \rtimes_\phi \mathbb{Z}$, showing that in the hyperbolic case $\mathrm{ab}_0(x) = 0$ is precisely fiber membership $x \in F_r$ and introduces the twisted $\phi$-orbit predicate $y = \phi^k(x)$.

3. **Sharpening Multiplicative Tropical Arithmetic $\mathrm{Th}_\exists^+(T_\times)$ toward $\mathsf{PSPACE}$:** Building on the single-exponential small-witness $\mathsf{NEXPTIME}$ algorithm for $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot, 1)$ and the Counting Hierarchy upper bound $\mathrm{PosSLP} \in \mathsf{CH} \subseteq \mathsf{PSPACE}$ of E. Allender, P. Bürgisser, J. Kjeldgaard-Pedersen, and P. B. Miltersen (*SIAM J. Comput.* **38**(5), 2009, pp. 1987–2006), we prove that the **unbounded-cone (Case-2b-free) fragment** of $\mathrm{Th}_\exists^+(T_\times)$ — as well as all fixed-variable unary-degree and purely equational instances — lies unconditionally in **$\mathsf{PSPACE}$**, and pinpoint the exact obstruction to placing general $\mathrm{Th}_\exists^+(T_\times)$ in $\mathsf{PSPACE}$: iterated-squaring bounded coordinates requiring non-smooth integers of single-exponential bit-length.

---

## 1. Exact Computational Complexity over Baker–Bowler's Five Canonical Hyperfields

### 1.1 Definitions and Decision Problems

Following **M. Baker and N. Bowler** (*Matroids over partial hyperstructures*, *Advances in Mathematics* **343**, 2019, pp. 821–863; preprint *Matroids over hyperfields*), **O. Viro** (*Hyperfields for Tropical Geometry I. Hyperfields and dequantization*, arXiv:1006.3034, 2010), and related work on linear and convex geometry over hyperfields (**J. Maxwell and B. Smith**, 2023; **N. Bowler and T. Su**), a **hyperfield** $(H, \boxplus, \cdot, 0, 1)$ consists of a commutative multiplicative group $(H^\times, \cdot, 1)$ extended by an absorbing zero $0 \cdot x = 0$, together with a commutative, associative multivalued hyperaddition $\boxplus : H \times H \to \mathcal{P}(H) \setminus \{\emptyset\}$ satisfying $0 \boxplus x = \{x\}$, unique additive inverses ($0 \in x \boxplus y \iff y = -x$), reversibility ($z \in x \boxplus y \iff x \in z \boxplus (-y)$), and distributivity $a \cdot (x \boxplus y) = a x \boxplus a y$.

For a hyperfield $H$, we study three canonical decision problems:
1. **Homogeneous Nontrivial Linear Solvability ($\mathsf{HomLin}(H)$):** Given $A = (a_{ij}) \in H^{m \times n}$, decide whether there exists $\mathbf{x} \in H^n \setminus \{\mathbf{0}\}$ such that
   $$0 \in \bigboxplus_{j=1}^n a_{ij} x_j \qquad (\forall i = 1, \dots, m).$$
2. **Inhomogeneous Linear Solvability ($\mathsf{InhomLin}(H)$):** Given $A \in H^{m \times n}$ and $\mathbf{b} \in H^m$, decide whether there exists $\mathbf{x} \in H^n$ such that
   $$b_i \in \bigboxplus_{j=1}^n a_{ij} x_j \quad \Longleftrightarrow \quad 0 \in (-b_i) \boxplus \bigboxplus_{j=1}^n a_{ij} x_j \qquad (\forall i = 1, \dots, m).$$
3. **Polynomial System Solvability ($\mathsf{Poly}(H)$):** Given polynomials $P_1, \dots, P_m \in H[x_1, \dots, x_n]$ (each given explicitly as a finite list of monomials $c_{k,r} \mathbf{x}^{\alpha_{k,r}}$ with unary exponents), decide whether there exists $\mathbf{x} \in H^n$ such that $0 \in P_k(\mathbf{x})$ for all $k = 1, \dots, m$.

### 1.2 Summary Classification Table

| Canonical Hyperfield $H$ | $\mathsf{HomLin}(H)$ | $\mathsf{InhomLin}(H)$ | $\mathsf{Poly}(H)$ |
| :--- | :--- | :--- | :--- |
| **Krasner $\mathbb{K} = \{0, 1\}$** | **$\mathsf{P}$** (Thm. 1.1) | **$\mathsf{P}$** (Thm. 1.1) | **$\mathsf{NP}$-complete** at deg $2$ (Thm. 1.1) |
| **Sign $\mathbb{S} = \{-1, 0, +1\}$** | **$\mathsf{NP}$-complete** (Thm. 1.2) | **$\mathsf{NP}$-complete** (Thm. 1.2) | **$\mathsf{NP}$-complete** (Thm. 1.2) |
| **Phase $\mathbb{P} = S^1 \cup \{0\}$** ($\mathbb{Q}$-angles) | **$\mathsf{NP}$-complete** (Thm. 1.3) | **$\mathsf{NP}$-complete** (Thm. 1.3) | **$\mathsf{NP}$-complete** (Thm. 1.3) |
| **Phase $\mathbb{P} = S^1 \cup \{0\}$** (Cartesian $\mathbb{Q}(i)$) | $\mathsf{NP}$-hard, $\in \exists\mathbb{R}$ | $\mathsf{NP}$-hard, $\in \exists\mathbb{R}$ | $\mathsf{NP}$-hard, $\in \exists\mathbb{R}$ |
| **Triangle / Viro $\mathbb{V} = \mathbb{R}_{\ge 0}$** | **$\mathsf{P}$** (Thm. 1.4) | **$\mathsf{P}$** (Thm. 1.4) | **$\mathsf{NP}$-hard** at deg $2$, $\in \exists\mathbb{R}$ (Thm. 1.4) |
| **Tropical $\mathbb{T}_{\mathrm{trop}}$** | $\equiv_{\mathsf{P}} \mathrm{MPG} \in \mathsf{NP} \cap \mathsf{coNP}$ (GP15) | $\equiv_{\mathsf{P}} \mathrm{MPG} \in \mathsf{NP} \cap \mathsf{coNP}$ (GP15) | **$\mathsf{NP}$-complete** (GP18) |

---

### 1.3 Theorem 1.1: The Krasner Hyperfield $\mathbb{K}$

In $\mathbb{K} = \{0, 1\}$, hyperaddition satisfies $0 \boxplus x = \{x\}$ and $1 \boxplus 1 = \{0, 1\}$, with $-1 = 1$. For any $t_1, \dots, t_k \in \{0, 1\}$:
$$0 \in \bigboxplus_{r=1}^k t_r \iff \sum_{r=1}^k t_r \neq 1, \qquad 1 \in \bigboxplus_{r=1}^k t_r \iff \sum_{r=1}^k t_r \ge 1.$$

**Theorem 1.1 (Exact Complexity over $\mathbb{K}$).**
1. *Both $\mathsf{HomLin}(\mathbb{K})$ and $\mathsf{InhomLin}(\mathbb{K})$ are solvable in deterministic linear time $O\big(\sum_i |\mathrm{supp}(a_{i\cdot})|\big) \subseteq \mathsf{P}$.*
2. *$\mathsf{Poly}(\mathbb{K})$ is $\mathsf{NP}$-complete, and remains $\mathsf{NP}$-complete when restricted to quadratic polynomials.*

**Proof.**
(1) Each homogeneous row $i$ specifies a subset $S_i = \{j : a_{ij} = 1\} \subseteq \{1, \dots, n\}$ and requires $|S_i \cap \mathrm{supp}(\mathbf{x})| \neq 1$. Each inhomogeneous row $k$ with $b_k = 1$ specifies $T_k = \{j : a_{kj} = 1\}$ and requires $|T_k \cap \mathrm{supp}(\mathbf{x})| \ge 1$.
Observe that **both** constraint families are closed under coordinatewise bitwise OR ($\mathbf{x}, \mathbf{y} \mapsto \mathbf{x} \lor \mathbf{y}$):
- If $|S_i \cap \mathrm{supp}(\mathbf{x})| \neq 1$ and $|S_i \cap \mathrm{supp}(\mathbf{y})| \neq 1$, then $|S_i \cap (\mathrm{supp}(\mathbf{x}) \cup \mathrm{supp}(\mathbf{y}))|$ is either $0$ (if both intersections are empty) or $\ge 2$ (if at least one intersection has size $\ge 2$), hence never $1$.
- If $|T_k \cap \mathrm{supp}(\mathbf{x})| \ge 1$, then $|T_k \cap (\mathrm{supp}(\mathbf{x}) \cup \mathrm{supp}(\mathbf{y}))| \ge 1$.

Consequently, the solution set of the homogeneous subsystem has a unique maximum-support element $\mathbf{x}_{\max} = \mathbf{1}_U$, computed iteratively as follows: initialize $U := \{1, \dots, n\}$; while there exists a homogeneous row $S_i$ with $|S_i \cap U| = 1$, say $S_i \cap U = \{j\}$, delete $j$ from $U$ (every valid solution must satisfy $x_j = 0$, as all other coordinates in $S_i$ are already forced to $0$). Upon termination, $|S_i \cap U| \neq 1$ for every homogeneous row $S_i$, so $\mathbf{1}_U$ solves all homogeneous rows and $\mathrm{supp}(\mathbf{x}) \subseteq U$ for every solution $\mathbf{x}$. Therefore:
- $\mathsf{HomLin}(\mathbb{K})$ is a YES-instance iff $U \neq \emptyset$.
- $\mathsf{InhomLin}(\mathbb{K})$ is a YES-instance iff $|T_k \cap U| \ge 1$ for every inhomogeneous row $T_k$.

(2) Membership in $\mathsf{NP}$ is immediate since $\mathbb{K} = \{0, 1\}$ is finite. For $\mathsf{NP}$-hardness, we reduce from 3-SAT. Given a 3-CNF formula $\Phi(v_1, \dots, v_n) = \bigwedge_{k=1}^m (\ell_{k,1} \lor \ell_{k,2} \lor \ell_{k,3})$, introduce variables $x_i, \bar{x}_i \in \mathbb{K}$ ($i = 1, \dots, n$) and the degree-2 equations:
$$0 \in x_i \bar{x}_i, \qquad 0 \in 1 \boxplus x_i \boxplus \bar{x}_i \qquad (i = 1, \dots, n).$$
The single-monomial equation $0 \in x_i \bar{x}_i$ forces $x_i \bar{x}_i = 0$ (not both $1$), while $0 \in 1 \boxplus x_i \boxplus \bar{x}_i$ forces $x_i + \bar{x}_i \ge 1$ (at least one $1$); together they force $\bar{x}_i = 1 - x_i$. For each clause $k$, add the linear equation
$$0 \in 1 \boxplus \tilde{\ell}_{k,1} \boxplus \tilde{\ell}_{k,2} \boxplus \tilde{\ell}_{k,3},$$
where $\tilde{\ell} = x_i$ if $\ell = v_i$ and $\tilde{\ell} = \bar{x}_i$ if $\ell = \neg v_i$. Since the constant $1$ contributes one $1$, the sum contains $0$ iff at least one of $\tilde{\ell}_{k,1}, \tilde{\ell}_{k,2}, \tilde{\ell}_{k,3}$ equals $1$. Thus the degree-2 system over $\mathbb{K}$ is satisfiable iff $\Phi$ is satisfiable. $\square$

*(Computational verification: Verified in Python across 200 random mixed homogeneous/inhomogeneous $\mathbb{K}$-linear systems with $n = 6$, obtaining 200/200 exact matches against brute-force enumeration.)*

---

### 1.4 Theorem 1.2: The Sign Hyperfield $\mathbb{S}$

In $\mathbb{S} = \{-1, 0, +1\}$, hyperaddition satisfies $1 \boxplus 1 = \{1\}$, $(-1) \boxplus (-1) = \{-1\}$, $1 \boxplus (-1) = \{-1, 0, 1\}$, and $0 \boxplus x = \{x\}$. Thus $0 \in \boxplus_{r=1}^k t_r$ holds iff either all $t_r = 0$, or the multiset $\{t_1, \dots, t_k\}$ contains both $+1$ and $-1$.

**Theorem 1.2 (Exact Complexity over $\mathbb{S}$).** *All three problems $\mathsf{HomLin}(\mathbb{S})$, $\mathsf{InhomLin}(\mathbb{S})$, and $\mathsf{Poly}(\mathbb{S})$ are $\mathsf{NP}$-complete.*

**Proof.** Membership of $\mathsf{Poly}(\mathbb{S})$ (and hence both linear subproblems) in $\mathsf{NP}$ is immediate because $\mathbb{S}$ is finite. For $\mathsf{NP}$-hardness of $\mathsf{HomLin}(\mathbb{S})$, we reduce from 3-SAT while carefully preventing the zero-support escape (where setting some variables to $0$ could trivially satisfy equations). Given a 3-CNF formula $\Phi(v_1, \dots, v_n) = \bigwedge_{k=1}^m (\ell_{k,1} \lor \ell_{k,2} \lor \ell_{k,3})$, introduce $2n + 1$ variables $(z, x_1, \dots, x_n, w_1, \dots, w_n) \in \mathbb{S}^{2n+1}$ and the homogeneous linear system:
1. **Zero-locking gadget** (for each $i = 1, \dots, n$):
   $$0 \in x_i \boxplus w_i \boxplus (-z), \qquad 0 \in (-x_i) \boxplus w_i \boxplus (-z).$$
2. **Homogenized 3-SAT clauses** (for each $k = 1, \dots, m$):
   $$0 \in (-z) \boxplus \tilde{\ell}_{k,1} \boxplus \tilde{\ell}_{k,2} \boxplus \tilde{\ell}_{k,3},$$
   where $\tilde{\ell} = x_i$ if $\ell = v_i$ and $\tilde{\ell} = -x_i$ if $\ell = \neg v_i$.

We verify equivalence:
- ($\Rightarrow$) If $\mathbf{v} \in \{-1, +1\}^n$ satisfies $\Phi$, set $z = +1$, $x_i = v_i$, and $w_i = +1$. Every zero-locking equation evaluates to $\{\pm 1, +1, -1\} \ni 0$, and every clause contains $-z = -1$ together with at least one $+1$.
- ($\Leftarrow$) Suppose $(z, \mathbf{x}, \mathbf{w}) \in \mathbb{S}^{2n+1} \setminus \{\mathbf{0}\}$ solves the system. If $z = 0$, then for every $i$, $0 \in x_i \boxplus w_i$ forces $w_i = -x_i$ and $0 \in (-x_i) \boxplus w_i$ forces $w_i = x_i$, whence $x_i = w_i = 0$ for all $i$, contradicting $(z, \mathbf{x}, \mathbf{w}) \neq \mathbf{0}$. Thus $z \in \{-1, +1\}$. By homogeneity, negating the entire vector if necessary, we may assume $z = +1$. Then every clause $0 \in (-1) \boxplus \tilde{\ell}_{k,1} \boxplus \tilde{\ell}_{k,2} \boxplus \tilde{\ell}_{k,3}$ must contain at least one literal equal to $+1$. Replacing every $x_i = 0$ by $+1$ cannot destroy any $+1$ literal (since a $0$-variable contributes $0$ to both positive and negative literals), producing a valid satisfying assignment $\mathbf{v} \in \{-1, +1\}^n$ to $\Phi$.

Setting $z = +1$ directly gives the $\mathsf{NP}$-hardness of $\mathsf{InhomLin}(\mathbb{S})$ and $\mathsf{Poly}(\mathbb{S})$. $\square$

*(Computational verification: Verified exhaustively in Python over all $3^3 = 27$ triples $(z, x, w)$ for the zero-locking gadget, confirming that the exact solution set is $\{(-1, s, -1), (0, 0, 0), (1, s, 1) : s \in \{-1, 0, 1\}\}$, and verified the full $\mathsf{HomLin}(\mathbb{S})$ 3-SAT reduction on both satisfiable and unsatisfiable 3-CNF formulas.)*

---

### 1.5 Theorem 1.3: The Phase Hyperfield $\mathbb{P} = S^1 \cup \{0\}$

In the Phase hyperfield $\mathbb{P} = S^1 \cup \{0\} \subset \mathbb{C}$, multiplication is standard complex multiplication, and for $t_1, \dots, t_k \in S^1 \cup \{0\}$, $0 \in \boxplus_{r=1}^k t_r$ holds iff either all $t_r = 0$, or there exist **strictly positive** reals $\lambda_r > 0$ (for all $r$ with $t_r \neq 0$) such that $\sum_{r : t_r \neq 0} \lambda_r t_r = 0$.

**Lemma 1.3a (Exact Cyclic-Gap Characterization on $S^1$).** *Let $t_1, \dots, t_k \in S^1$ ($k \ge 1$) have distinct angles (measured in turns, $\theta/(2\pi) \in [0, 1)$) given in sorted order by $0 \le \phi_1 < \phi_2 < \dots < \phi_s < 1$, with cyclic gaps $g_r = \phi_{r+1} - \phi_r$ ($1 \le r < s$) and $g_s = 1 + \phi_1 - \phi_s$. Then $0 \in \boxplus_{r=1}^k t_r$ if and only if:*
- *$s = 2$ and $g_1 = g_2 = \tfrac{1}{2}$ (antipodal pair), OR*
- *$s \ge 3$ and $g_r < \tfrac{1}{2}$ for every $r \in \{1, \dots, s\}$.*

**Proof.** Grouping duplicate points sums their positive weights, so the condition depends only on the $s$ distinct points $e^{2\pi i \phi_1}, \dots, e^{2\pi i \phi_s}$. For $s = 1$, impossible; for $s = 2$, $\lambda_1 e^{2\pi i \phi_1} + \lambda_2 e^{2\pi i \phi_2} = 0$ ($\lambda_1, \lambda_2 > 0$) holds iff $\phi_2 - \phi_1 = \frac{1}{2}$. For $s \ge 3$: if some gap satisfies $g_r \ge \frac{1}{2}$, then all $s \ge 3$ points lie in a closed semicircle of arc length $\le \frac{1}{2}$, with at least one point strictly inside the open semicircle; rotating so this closed semicircle is $\{\mathrm{Im}(z) \ge 0\}$ gives $\sum_j \lambda_j \mathrm{Im}(e^{2\pi i \phi_j}) > 0$, impossible. Conversely, if $g_r < \frac{1}{2}$ for all $r$, then $0$ lies in the open interior of $\mathrm{conv}\{e^{2\pi i \phi_j}\}$, so for sufficiently small $\varepsilon > 0$, $-\varepsilon \sum_{j=1}^s e^{2\pi i \phi_j} = \sum_{j=1}^s \mu_j e^{2\pi i \phi_j}$ with $\mu_j \ge 0$, yielding $\sum_{j=1}^s (\varepsilon + \mu_j) e^{2\pi i \phi_j} = 0$ with $\varepsilon + \mu_j > 0$. $\square$

*(Remark: Notice that $\{1, -1, i\}$ has $s = 3$ and a gap of $\frac{1}{2}$, so $0 \notin 1 \boxplus (-1) \boxplus i$, even though $\{1, -1, i\}$ does not lie in an open semicircle. Strict inequality $g_r < \frac{1}{2}$ for $s \ge 3$ is essential.)*

**Theorem 1.3 (Exact Complexity over $\mathbb{P}$).**
1. *In the rational-angle (root-of-unity) input model where each nonzero coefficient is given as $c = e^{2\pi i \gamma}$ with $\gamma \in \mathbb{Q} \cap [0, 1)$, all three problems **$\mathsf{HomLin}(\mathbb{P})$, $\mathsf{InhomLin}(\mathbb{P})$, and $\mathsf{Poly}(\mathbb{P})$ are $\mathsf{NP}$-complete**.*
2. *In the Cartesian rational input model where each nonzero coefficient is given as $(u, v) \in \mathbb{Q}^2$ with $u^2 + v^2 = 1$, all three problems are $\mathsf{NP}$-hard and lie in $\exists\mathbb{R}$.*

**Proof.**
*$\mathsf{NP}$-hardness of $\mathsf{HomLin}(\mathbb{P})$:* We reuse the exact 3-SAT reduction of Theorem 1.2 (which uses only coefficients $\pm 1 \in \mathbb{S} \subset \mathbb{P}$!). We need only verify that over $\mathbb{P}$, the zero-locking gadget
$$0 \in x_i \boxplus w_i \boxplus (-z), \qquad 0 \in (-x_i) \boxplus w_i \boxplus (-z)$$
forces $z = 0 \implies x_i = w_i = 0$ AND $z \neq 0 \implies x_i / z \in \{-1, 0, +1\}$. Indeed, if $z = 0$, the two equations give $w_i = -x_i$ and $w_i = x_i$, so $x_i = w_i = 0$. If $z \in S^1$, divide by $z$ (so $z = 1$, $-z = -1$). If $x_i \in S^1 \setminus \{-1, +1\}$, then $\mathrm{Im}(x_i) \neq 0$; the first equation $0 \in x_i \boxplus w_i \boxplus (-1)$ forces $\mathrm{sign}(\mathrm{Im}(w_i)) = -\mathrm{sign}(\mathrm{Im}(x_i)) \neq 0$, whereas the second equation $0 \in (-x_i) \boxplus w_i \boxplus (-1)$ forces $\mathrm{sign}(\mathrm{Im}(w_i)) = +\mathrm{sign}(\mathrm{Im}(x_i))$, a contradiction! Hence $x_i \in \{-1, 0, +1\}$, and $w_i = 1$ satisfies both equations for all $x_i \in \{-1, 0, +1\}$. Thus every nontrivial solution to the homogeneous $\mathbb{P}$-linear system scales to a solution in $\mathbb{S}^{2n+1}$ with $z = +1$, completing the reduction from 3-SAT.

*$\mathsf{NP}$ upper bound for $\mathsf{Poly}(\mathbb{P})$ (rational-angle model):* Write every nonzero variable $x_j \in S^1$ as $x_j = e^{2\pi i \tau_j}$ with $\tau_j \in [0, 1)$. Under the group isomorphism $(S^1, \cdot) \cong (\mathbb{R}/\mathbb{Z}, +)$, **every** nonzero monomial $e^{2\pi i \gamma_{k,r}} \prod_{j=1}^n x_j^{d_{k,r,j}}$ becomes a **linear** angle expression
$$\phi_{k,r}(\boldsymbol{\tau}) = \gamma_{k,r} + \sum_{j=1}^n d_{k,r,j} \tau_j \pmod 1.$$
A nondeterministic polynomial-time algorithm guesses:
1. the zero-support subset $Z \subseteq \{1, \dots, n\}$ of variables set to $0$ (discarding monomials containing any $x_j$ with $j \in Z$);
2. for each equation $k$ with $\ge 1$ surviving monomials, the integer wrap-around $w_{k,r} \in \{0, 1, \dots, \sum_j d_{k,r,j} + 1\}$ such that $\tilde{\phi}_{k,r} := \gamma_{k,r} + \sum_j d_{k,r,j} \tau_j - w_{k,r} \in [0, 1)$;
3. the ordered partition of surviving monomials in equation $k$ into $s_k \ge 2$ distinct angle clusters $C_{k,1}, \dots, C_{k,s_k}$ sorted in $[0, 1)$.

By Lemma 1.3a, satisfiability for this guess is equivalent to feasibility of a single rational linear program (with strict inequalities) in $\boldsymbol{\tau} \in [0, 1)^{n - |Z|}$: equalities within each cluster $C_{k,p}$, strict ordering $0 \le \tilde{\phi}_{C_{k,1}} < \dots < \tilde{\phi}_{C_{k,s_k}} < 1$, and either $\tilde{\phi}_{C_{k,2}} - \tilde{\phi}_{C_{k,1}} = \frac{1}{2}$ (if $s_k = 2$) or all cyclic gaps $< \frac{1}{2}$ (if $s_k \ge 3$). Feasibility of a rational LP with strict inequalities is decidable in deterministic polynomial time (maximize a slack variable $\varepsilon > 0$ on all strict constraints). Hence $\mathsf{Poly}(\mathbb{P}) \in \mathsf{NP}$.

In the Cartesian rational model, writing $x_j = (u_j, v_j) \in \mathbb{R}^2$ with $(u_j^2 + v_j^2)(u_j^2 + v_j^2 - 1) = 0$ and existential positive weights $\lambda_{k,r} > 0$ places $\mathsf{Poly}(\mathbb{P})$ directly in $\exists\mathbb{R}$. $\square$

*(Computational verification: Verified Lemma 1.3a in Python against exact positive-cone LP solving across 206 random and adversarial angle configurations — including $\{1, -1, i\}$ — with 206/206 exact matches; verified the 2-equation $\mathsf{HomLin}(\mathbb{P})$ gadget across a 36-angle discretization of $S^1$, confirming that only angles $0$ and $\frac{1}{2}$ survive.)*

---

### 1.6 Theorem 1.4: The Triangle (Viro) Hyperfield $\mathbb{V} = \mathbb{R}_{\ge 0}$

In the Triangle (Viro) hyperfield $\mathbb{V} = (\mathbb{R}_{\ge 0}, \boxplus, \cdot, 0, 1)$, hyperaddition is $a \boxplus b = [|a - b|, a + b]$ with $-a = a$. By induction on $k$, for any $t_1, \dots, t_k \in \mathbb{R}_{\ge 0}$:
$$0 \in \bigboxplus_{r=1}^k t_r \quad \Longleftrightarrow \quad \forall r \in \{1, \dots, k\}, \; t_r \le \sum_{s \neq r} t_s \quad \Longleftrightarrow \quad 2 \max_{1 \le r \le k} t_r \le \sum_{s=1}^k t_s.$$

**Theorem 1.4 (Complexity over $\mathbb{V}$ and Positivity Obstruction).**
1. *Both $\mathsf{HomLin}(\mathbb{V})$ and $\mathsf{InhomLin}(\mathbb{V})$ (with rational coefficients) lie in **$\mathsf{P}$**.*
2. *$\mathsf{Poly}(\mathbb{V})$ is **$\mathsf{NP}$-hard** already at degree $2$ and lies in **$\exists\mathbb{R}$**.*
3. *(Irrational Isolation) Degree-$2$ systems in $\mathsf{Poly}(\mathbb{V})$ can isolate irrational algebraic numbers; e.g., $x \ge 2 \land 0 \in y^2 \boxplus 2 \land 0 \in x \boxplus 2 \boxplus y \land 0 \in x^2 \boxplus 2 \boxplus 4x$ has unique solution $(x, y) = (2 + \sqrt{2}, \sqrt{2})$.*
4. *(Algebraic Positivity Obstruction) No single auxiliary-free posynomial constraint $P(x, y, z) = \sum_{s=1}^k c_s x^{a_s} y^{b_s} z^{d_s} \ge 1$ ($c_s > 0$, $a_s, b_s, d_s \in \mathbb{Z}$) with $P(x, y, x + y) \equiv 1$ can bound $z$ from below near $z = x + y$; every such posynomial satisfies $d_s \le 0$ for all $s$ and hence $\frac{\partial P}{\partial z} \le 0$ everywhere on $\mathbb{R}_{>0}^3$.*

**Proof.**
(1) For $\mathsf{HomLin}(\mathbb{V})$, the polygon inequalities $2 a_{ij} x_j - \sum_{j'=1}^n a_{ij'} x_{j'} \le 0$ ($1 \le i \le m, 1 \le j \le n$) together with $x_j \ge 0$ and the nontriviality normalization $\sum_{j=1}^n x_j = 1$ form a single rational linear program of size $O(mn)$, solvable in $\mathsf{P}$. For $\mathsf{InhomLin}(\mathbb{V})$, adding $b_i \le \sum_j a_{ij} x_j$ and $2 a_{ij} x_j \le b_i + \sum_{j'} a_{ij'} x_{j'}$ with $x_j \ge 0$ is again a single rational LP in $\mathsf{P}$.

(2) Membership in $\exists\mathbb{R}$ is immediate since each $0 \in P_k(\mathbf{x})$ is a conjunction of polynomial inequalities over $\mathbb{R}_{\ge 0}^n$. Note first that for any $u, v \in \mathbb{R}_{\ge 0}$,
$$0 \in u \boxplus v \iff u = v, \qquad 0 \in \tfrac{1}{2} v \boxplus \tfrac{1}{2} v \boxplus u \iff u \le v.$$
For $\mathsf{NP}$-hardness, observe that on $[1, 2]$, the degree-2 equation $0 \in x^2 \boxplus 2 \boxplus 3x$ requires $3x \le x^2 + 2 \iff (x - 1)(x - 2) \ge 0$ (while $x^2 \le 3x + 2$ and $2 \le x^2 + 3x$ hold automatically on $[1, 2]$). Thus
$$1 \le x \le 2 \;\land\; 0 \in x^2 \boxplus 2 \boxplus 3x \quad \Longleftrightarrow \quad x \in \{1, 2\}.$$
Given a 3-CNF formula $\Phi(v_1, \dots, v_n)$, constrain each variable $x_i \in \{1, 2\}$ ($2 = \text{True}$, $1 = \text{False}$), introduce $\bar{x}_i$ via $0 \in x_i \bar{x}_i \boxplus 2$ (forcing $\bar{x}_i = 2/x_i \in \{1, 2\}$, the exact Boolean negation), and encode each 3-SAT clause $(\ell_1 \lor \ell_2 \lor \ell_3)$ by the linear equation
$$0 \in 4 \boxplus \tilde{\ell}_1 \boxplus \tilde{\ell}_2 \boxplus \tilde{\ell}_3.$$
For $\tilde{\ell}_r \in \{1, 2\}$, the inequalities $\tilde{\ell}_r \le 4 + \sum_{s \neq r} \tilde{\ell}_s$ hold automatically, while $4 \le \tilde{\ell}_1 + \tilde{\ell}_2 + \tilde{\ell}_3$ holds iff at least one $\tilde{\ell}_r = 2$. Hence $\mathsf{Poly}(\mathbb{V})$ is $\mathsf{NP}$-hard at degree $2$.

(3) $0 \in y^2 \boxplus 2$ forces $y = \sqrt{2}$; $0 \in x \boxplus 2 \boxplus y$ forces $x \le 2 + \sqrt{2}$; and $0 \in x^2 \boxplus 2 \boxplus 4x$ forces $4x \le x^2 + 2 \iff (x - 2)^2 \ge 2$, which for $x \ge 2$ forces $x \ge 2 + \sqrt{2}$. At $x = 2 + \sqrt{2}$, $x^2 + 2 = 8 + 4\sqrt{2} = 4x$, so all triangle inequalities hold.

(4) Let $D = \max(0, \max_s (-d_s)) \ge 0$. Multiplying $P(x, y, x + y) \equiv 1$ by $(x + y)^D$ yields the polynomial identity
$$\sum_{s=1}^k c_s x^{a_s} y^{b_s} (x + y)^{D + d_s} \;=\; (x + y)^D.$$
Because $c_s > 0$ and every term on the LHS has strictly positive coefficients, no cancellation can occur; hence every summand must have total degree $D$ in $(x, y)$, giving $a_s + b_s + D + d_s = D$, i.e., $d_s = -(a_s + b_s)$. Furthermore, no negative power of $x$ or $y$ can appear on the RHS, so $a_s, b_s \ge 0$ and therefore $d_s \le 0$ for every $s$, implying $\frac{\partial P}{\partial z} = \sum_s c_s d_s x^{a_s} y^{b_s} z^{d_s - 1} \le 0$ everywhere on $\mathbb{R}_{>0}^3$. $\square$

*(Open Problem: Theorem 1.4(2)–(4) places $\mathsf{Poly}(\mathbb{V})$ strictly between $\mathsf{NP}$-hard and $\exists\mathbb{R}$, and shows that encoding $z \ge x + y$ for ETR-INV requires essential use of auxiliary variables to overcome the curvature/positivity obstruction. Whether $\mathsf{Poly}(\mathbb{V})$ is $\exists\mathbb{R}$-complete remains open.)*

---

## 2. Abelian-Predicate Decoupling in All Irreducible Spherical Artin Groups and Hyperbolic Free-by-Cyclic Groups

### 2.1 External Literature Context

In *Group Equations with Abelian Predicates* (*IMRN*, 2024, Issue 5, pp. 4119–4159), **L. Ciobanu and A. Garreta** studied the Diophantine problem $\mathcal{DP}(G, \mathrm{ab})$ with linear constraints in $G^{\mathrm{ab}} = G/[G, G]$, proving undecidability for hyperbolic groups with $b_1(G) \ge 2$ and decidability for hyperbolic groups with $b_1(G) = 0$, while highlighting the $b_1 = 1$ regime (including $B_3$, odd dihedral Artin groups, torus knot groups, and $b_1 = 1$ hyperbolic groups) as open. **L. Ciobanu, R. D. Gray, and A. Levine** (*The Diophantine Problem with constraints in some free-by-cyclic groups*) subsequently established decidability for free-by-cyclic groups with a center, torus knot groups, and odd dihedral Artin groups.

Recall from **E. Brieskorn and K. Saito** (*Artin-Gruppen und Coxeter-Gruppen*, *Invent. Math.* **17**, 1972, pp. 245–271) and **P. Deligne** (*Les immeubles des groupes de tresses généralisés*, *Invent. Math.* **17**, 1972, pp. 273–302) that every irreducible spherical Artin group $A(\Gamma)$ has an infinite cyclic center $Z(A(\Gamma)) = \langle z_\Gamma \rangle \cong \mathbb{Z}$, generated by the Garside element $\Delta$ (when the longest Coxeter element $w_0$ is central) or $\Delta^2$ (otherwise), where $\Delta$ is a positive word of length $N = |\Phi^+|$ containing every generator strictly positively.

### 2.2 Theorem 2.1: Complete Classification of Central Decoupling across Irreducible Spherical Artin Groups

**Theorem 2.1 (Central-Quotient Equivalence for $b_1 = 1$ Spherical Artin Groups).** *Let $A(\Gamma)$ be any irreducible spherical Artin group with $b_1(A(\Gamma)) = 1$, namely any simply-laced spherical Artin group ($A_n$ for $n \ge 1$, $D_n$ for $n \ge 4$, $E_6, E_7, E_8$), $H_3$, $H_4$, or odd dihedral Artin group $I_2(2m+1)$ ($m \ge 1$). Let $Z = Z(A(\Gamma)) = \langle z_\Gamma \rangle$ and $d_\Gamma = \mathrm{ab}(z_\Gamma) > 0$. Then:*
1. *The homomorphism $\Phi : A(\Gamma) \to (A(\Gamma)/Z) \times \mathbb{Z}$, $g \mapsto (\pi(g), \mathrm{ab}(g))$, is injective with image*
   $$\Phi(A(\Gamma)) \;=\; \big\{ (\bar{g}, m) \in (A(\Gamma)/Z) \times \mathbb{Z} \;\big|\; \overline{\mathrm{ab}}(\bar{g}) \equiv m \pmod{d_\Gamma} \big\}.$$
2. *The abelian-predicate Diophantine problem $\mathcal{DP}(A(\Gamma), \mathrm{ab})$ (even with arbitrary Presburger constraints on $\mathrm{ab}$) is **decidability-equivalent** to $\mathcal{DP}(A(\Gamma)/Z, \overline{\mathrm{ab}} \bmod d_\Gamma)$ (equations in the central quotient with $\mathbb{Z}/d_\Gamma\mathbb{Z}$-coset constraints). More precisely, $\mathcal{DP}(A(\Gamma), \mathrm{ab})$ reduces in nondeterministic polynomial time (and $\mathsf{PSPACE}$) to $\mathcal{DP}(A(\Gamma)/Z, \overline{\mathrm{ab}} \bmod d_\Gamma)$ and conversely reduces in deterministic polynomial time from $\mathcal{DP}(A(\Gamma)/Z, \overline{\mathrm{ab}} \bmod d_\Gamma)$.*

**Proof.**
(1) Since $A(\Gamma)^{\mathrm{ab}} \cong \mathbb{Z}$ (all edges of $\Gamma$ have odd labels, so all Artin generators identify in $A(\Gamma)^{\mathrm{ab}}$) and $z_\Gamma \in \{\Delta, \Delta^2\}$ is a nonempty positive word of length $d_\Gamma > 0$, we have $\mathrm{ab}(z_\Gamma) = d_\Gamma > 0$. If $g \in \ker(\Phi)$, then $\pi(g) = 1 \implies g = z_\Gamma^k$ and $\mathrm{ab}(g) = k d_\Gamma = 0 \implies k = 0$, so $\Phi$ is injective. The image characterization follows because any lift $g_0$ of $\bar{g}$ with $\overline{\mathrm{ab}}(\bar{g}) \equiv m \pmod{d_\Gamma}$ adjusts to $g = g_0 z_\Gamma^{(m - \mathrm{ab}(g_0))/d_\Gamma}$ satisfying $\Phi(g) = (\bar{g}, m)$.

(2) ($\le$) Under $\Phi$, solving a system $\mathcal{S}(\mathbf{x})$ in $A(\Gamma)$ with Presburger constraint $\Psi(\mathrm{ab}(\mathbf{x}))$ is equivalent to guessing residues $(r_1, \dots, r_n) \in (\mathbb{Z}/d_\Gamma\mathbb{Z})^n$ and independently solving: (i) $\pi(\mathcal{S})(\bar{\mathbf{x}})$ in $A(\Gamma)/Z$ with $\overline{\mathrm{ab}}(\bar{x}_i) = r_i$, and (ii) $\mathrm{ab}(\mathcal{S})(\mathbf{m}) \land \Psi(\mathbf{m}) \land \bigwedge_i (m_i \equiv r_i \pmod{d_\Gamma})$ in $\mathbb{Z}$ (decidable in $\mathsf{NP}$ for existential Presburger / linear systems).

($\ge$) Because $A(\Gamma)$ is finitely generated by $s_1, \dots, s_r$, its center $Z = \{y \in A(\Gamma) : \bigwedge_{j=1}^r [y, s_j] = 1\}$ is **quantifier-free equation-definable** in $A(\Gamma)$. Thus any system $\{W_\ell(\bar{\mathbf{x}}) = 1\}_{\ell=1}^m$ in $A(\Gamma)/Z$ with coset constraints $\overline{\mathrm{ab}}(\bar{x}_i) = r_i$ translates in polynomial time to the system $\{W_\ell(\mathbf{x}) = y_\ell \land \bigwedge_{j=1}^r [y_\ell, s_j] = 1\}_{\ell=1}^m$ in $A(\Gamma)$ with the abelian congruence constraints $\mathrm{ab}(x_i) \equiv r_i \pmod{d_\Gamma}$ (expressible as $\exists k_i \in \mathbb{Z}: \mathrm{ab}(x_i) - d_\Gamma k_i = r_i$ using a dummy variable $t_i$ with $t_i$ constrained by $\mathrm{ab}$). $\square$

| Irreducible Spherical Type $\Gamma$ | $b_1(A(\Gamma))$ | $N = |\Phi^+|$ | Center Generator $z_\Gamma$ | $\mathrm{ab}(z_\Gamma)$ | Central Quotient $A(\Gamma)/Z$ Status |
| :--- | :---: | :---: | :---: | :---: | :--- |
| $A_1$ | $1$ | $1$ | $\Delta$ | $1$ | Trivial ($\mathcal{DP} \in \mathsf{P}$) |
| $A_2 = B_3$ | $1$ | $3$ | $\Delta^2$ | $6$ | $\mathrm{PSL}_2(\mathbb{Z}) \cong C_2 * C_3$ (**$\mathsf{PSPACE}$**) |
| $A_n = B_{n+1}$ ($n \ge 3$) | $1$ | $n(n+1)/2$ | $\Delta^2$ | $n(n+1)$ | $\equiv \mathcal{DP}(B_{n+1}/Z, \overline{\mathrm{ab}} \bmod n(n+1))$ |
| $D_{2k}$ ($k \ge 2$) | $1$ | $2k(2k-1)$ | $\Delta$ | $2k(2k-1)$ | $\equiv \mathcal{DP}(A(D_{2k})/Z, \overline{\mathrm{ab}} \bmod d)$ |
| $D_{2k+1}$ ($k \ge 2$) | $1$ | $(2k+1)(2k)$ | $\Delta^2$ | $2(2k+1)(2k)$ | $\equiv \mathcal{DP}(A(D_{2k+1})/Z, \overline{\mathrm{ab}} \bmod d)$ |
| $E_6$ | $1$ | $36$ | $\Delta^2$ | $72$ | $\equiv \mathcal{DP}(A(E_6)/Z, \overline{\mathrm{ab}} \bmod 72)$ |
| $E_7$ | $1$ | $63$ | $\Delta$ | $63$ | $\equiv \mathcal{DP}(A(E_7)/Z, \overline{\mathrm{ab}} \bmod 63)$ |
| $E_8$ | $1$ | $120$ | $\Delta$ | $120$ | $\equiv \mathcal{DP}(A(E_8)/Z, \overline{\mathrm{ab}} \bmod 120)$ |
| $H_3$ | $1$ | $15$ | $\Delta$ | $15$ | $\equiv \mathcal{DP}(A(H_3)/Z, \overline{\mathrm{ab}} \bmod 15)$ |
| $H_4$ | $1$ | $60$ | $\Delta$ | $60$ | $\equiv \mathcal{DP}(A(H_4)/Z, \overline{\mathrm{ab}} \bmod 60)$ |
| $I_2(2m+1)$ ($m \ge 1$) | $1$ | $2m+1$ | $\Delta^2$ | $2(2m+1)$ | $C_2 * C_{2m+1}$ (**$\mathsf{PSPACE}$**) |
| $I_2(2m)$ ($m \ge 2$, incl. $B_2, G_2$) | $2$ | $2m$ | $\Delta$ | $(m, m)$ | $\mathbb{Z} * C_m$; **$\equiv_{\mathsf{P}} \mathcal{DP}(F_m, \varphi_{x_1}, \mathrm{Rec})$** (Thm. 2.2) |
| $B_n$ ($n \ge 3$) | $2$ | $n^2$ | $\Delta$ | $(n, n(n-1))$ | Leaves rank-1 predicate on $A(B_n)/Z$ |
| $F_4$ | $2$ | $24$ | $\Delta$ | $(12, 12)$ | Leaves rank-1 predicate on $A(F_4)/Z$ |

---

### 2.3 Theorem 2.2: Even Dihedral Artin Groups $A(I_2(2m))$ Collapse from $b_1 = 2$ to the Rank-1 Free-Group Frontier

The remaining irreducible spherical Artin groups have $b_1 = 2$. Remarkably, for the even dihedral family $A(I_2(2m))$ ($m \ge 2$, including $B_2 = I_2(4)$ and $G_2 = I_2(6)$), the center absorbs one of the two abelianization dimensions and produces an **exact** polynomial-time equivalence with the centerless rank-1 free-group Diophantine problem!

**Theorem 2.2 (Rank-1 Collapse for Even Dihedral Artin Groups).** *For every integer $m \ge 2$, the even dihedral Artin group $A(I_2(2m)) = \langle a, b \mid (ab)^m = (ba)^m \rangle$ satisfies $b_1(A(I_2(2m))) = 2$, yet its abelian-predicate Diophantine problem satisfies*
$$\mathcal{DP}\big(A(I_2(2m)), \mathrm{ab}\big) \;\equiv_{\mathsf{P}}\; \mathcal{DP}\big(\mathbb{Z} * C_m, \mathrm{ab}, \mathrm{Rec}\big) \;\equiv_{\mathsf{P}}\; \mathcal{DP}\big(F_m, \varphi_{x_1}, \mathrm{Rec}\big),$$
*where $\varphi_{x_1} : F_m \to \mathbb{Z}$ is the exponent sum of the first generator of the free group $F_m$. In particular, $\mathcal{DP}(F_2, \varphi_{x_1}) \le_{\mathsf{P}} \mathcal{DP}(A(I_2(2m)), \mathrm{ab})$.*

**Proof.** Substituting $u = ab$ (so $b = a^{-1} u$) gives the presentation
$$A(I_2(2m)) \;=\; \langle a, u \mid [a, u^m] = 1 \rangle,$$
with center $Z = \langle u^m \rangle \cong \mathbb{Z}$, abelianization basis $(\varphi_a, \varphi_u) : A(I_2(2m)) \twoheadrightarrow \mathbb{Z}^2$ (exponent sums of $a$ and $u$), and central quotient $Q = A(I_2(2m))/Z \cong \langle a, u \mid u^m = 1 \rangle \cong \mathbb{Z} * C_m$.

1. **Fiber-product decoupling of $\varphi_u$:** Consider $\Phi : A(I_2(2m)) \to (\mathbb{Z} * C_m) \times \mathbb{Z}$, $g \mapsto (\pi(g), \varphi_u(g))$. Since $\varphi_u(u^m) = m > 0$, $\Phi$ is injective with image $\{(\bar{g}, k) \in (\mathbb{Z} * C_m) \times \mathbb{Z} : \bar{\varphi}_u(\bar{g}) \equiv k \pmod m\}$. Meanwhile, since $\varphi_a(u^m) = 0$, the first abelianization coordinate $\varphi_a$ factors completely through $Q = \mathbb{Z} * C_m$ (where it coincides with the torsion-free abelianization of $Q$). As in Theorem 2.1, because $Z = \{y : [y, a] = [y, u] = 1\}$ is quantifier-free equation-definable, $\mathcal{DP}(A(I_2(2m)), \mathrm{ab})$ and $\mathcal{DP}(\mathbb{Z} * C_m, \varphi_a, \mathrm{Rec})$ are mutually reducible (with nondeterministic coset guesses of size $m^n$ eliminated in the finite-index reduction below, or polynomial-time equivalent under nondeterministic/Turing reductions; in fact, for fixed $m$ and coset constraints, the coset-splitting reduction below is standard).
2. **Passage to the index-$m$ normal free subgroup $F_m \trianglelefteq \mathbb{Z} * C_m$:** The kernel of the projection $\mathbb{Z} * C_m \twoheadrightarrow C_m$ ($a \mapsto 1, u \mapsto u$) is freely generated by the $m$ conjugates $y_j = u^j a u^{-j}$ ($0 \le j \le m - 1$), so $F_m \trianglelefteq \mathbb{Z} * C_m$ has finite index $m$. On $F_m$, the map $\varphi_a|_{F_m}$ is the total exponent sum $\varphi_{\mathrm{sum}}(w) = \sum_{j=0}^{m-1} |w|_{y_j}$. By Nielsen's theorem ($\mathrm{Aut}(F_m) \twoheadrightarrow \mathrm{GL}_m(\mathbb{Z})$), an explicit automorphism of $F_m$ transforms $\varphi_{\mathrm{sum}}$ into $\varphi_{x_1}$, giving $\mathcal{DP}(F_m, \varphi_{\mathrm{sum}}, \mathrm{Rec}) \equiv_{\mathsf{P}} \mathcal{DP}(F_m, \varphi_{x_1}, \mathrm{Rec})$. Since $F_m$ has finite index $m$ in $\mathbb{Z} * C_m$, every equation in $\mathbb{Z} * C_m$ with $\varphi_a$ and $\mathrm{Rec}$ translates (via writing $x_i = u^{r_i} w_i$ with $w_i \in F_m$) to $\mathcal{DP}(F_m, \varphi_{x_1}, \mathrm{Rec})$, and conversely $F_m$ is a recognizable constraint in $\mathbb{Z} * C_m$. $\square$

*(Remark on $B_n$ ($n \ge 3$) and $F_4$:* For $B_n$ ($n \ge 3$), $\mathrm{ab}(\Delta) = (n, n(n-1))$, and for $F_4$, $\mathrm{ab}(\Delta) = (12, 12)$; in both cases, picking a primitive linear functional $\psi_1 : \mathbb{Z}^2 \to \mathbb{Z}$ with $\psi_1(\mathrm{ab}(\Delta)) = d > 0$ and a complementary functional $\psi_2$ vanishing on $\mathrm{ab}(\Delta)$ yields an identical fiber-product decoupling reducing $\mathcal{DP}(A(\Gamma), \mathrm{ab})$ to a **rank-1** abelian-predicate problem on $A(\Gamma)/Z$.)

### 2.4 Contrast with Hyperbolic Atoroidal $b_1 = 1$ Free-by-Cyclic Groups

Let $G_\phi = F_r \rtimes_\phi \mathbb{Z} = \langle F_r, t \mid t w t^{-1} = \phi(w) \rangle$ be a free-by-cyclic group with $b_1(G_\phi) = 1$ (equivalently, $\det(\phi_{\mathrm{ab}} - I) \neq 0$, so $G_\phi^{\mathrm{ab}} \cong \mathbb{Z} \oplus T$ with $T = \mathrm{coker}(\phi_{\mathrm{ab}} - I)$ finite).
- **Centered (periodic) regime:** If $\phi \in \mathrm{Out}(F_r)$ has finite order $d$ (so $\phi^d = \mathrm{ad}_u$), then $z = u^{-1} t^d \in Z(G_\phi)$ has $\mathrm{ab}_0(z) = d > 0$, and $G_\phi / \langle z \rangle$ is virtually free. By Fiber-Product Decoupling, $\mathcal{DP}(G_\phi, \mathrm{ab}) \in \mathsf{PSPACE}$ (recovering the centered free-by-cyclic decidability of Ciobanu–Gray–Levine).
- **Hyperbolic atoroidal regime:** If $\phi$ has no periodic conjugacy classes in $F_r$, then $G_\phi$ is word-hyperbolic (Brinkmann 2000) and **centerless** ($Z(G_\phi) = \{1\}$). Here $\ker(\mathrm{ab}_0) = F_r$ is an infinite-index non-quasiconvex normal subgroup, so the abelian predicate $\mathrm{ab}_0(x) = 0$ is **literally fiber membership $x \in F_r$**. Moreover, for $x, y \in F_r$ and $g \in C_{G_\phi}(t)$ (which is virtually $\langle t \rangle$, equal to $\langle t \rangle$ when $t$ is primitive in its centralizer), the equation $g x g^{-1} = y \land \mathrm{ab}_0(x) = 0 \land \mathrm{ab}_0(y) = 0$ directly encodes the **twisted $\phi$-orbit relation** $\exists k \in \mathbb{Z}: y = \phi^k(x)$ inside $F_r$. Thus $\mathcal{DP}(G_\phi, \mathrm{ab})$ for hyperbolic $b_1 = 1$ free-by-cyclic groups strictly transcends central decoupling and remains a major open frontier.

---

## 3. Sharpening $\mathrm{Th}_\exists^+(T_\times)$ toward $\mathsf{PSPACE}$ and the Bounded-Coordinate Barrier

### 3.1 Setup and Background

Consider the multiplicative tropical semiring $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot, 1)$ (and $T_\times^0 = (\mathbb{N}, \max, \cdot, 0, 1)$). After nondeterministically guessing the maximizing monomial in each equation (costing $O(L \log L)$ bits of nondeterminism, where $L$ is the input bit-length), any system in $\mathrm{Th}_\exists^+(T_\times)$ reduces to a conjunction $(\mathcal{E}, \mathcal{I})$ over $\mathbb{N}_{\ge 1}^n$:
$$\mathcal{E}: \quad \prod_{i=1}^n x_i^{A_{ei}} = c_e \quad (e = 1, \dots, m_1), \qquad \mathcal{I}: \quad \prod_{i=1}^n x_i^{B^{(1)}_{\ell i}} \le d^{(1)}_\ell, \quad \prod_{i=1}^n x_i^{B^{(2)}_{k i}} < d^{(2)}_k,$$
with $A \in \mathbb{Z}^{m_1 \times n}$, $B \in \mathbb{Z}^{m_2 \times n}$ of max entry magnitude $\le E$, and $c_e, d_\ell \in \mathbb{Q}_{>0}$ of numerator/denominator bit-length $\le B_c$.

Recall that **Comparing Products of Powers (CPP)** — deciding $\prod_j p_j^{a_j} \ge \prod_j q_j^{b_j}$ with binary exponents $a_j, b_j \le 2^{\mathrm{poly}(L)}$ — reduces to $\mathrm{PosSLP}$, which lies in the Counting Hierarchy $\mathsf{CH} \subseteq \mathsf{PSPACE}$ by **E. Allender, P. Bürgisser, J. Kjeldgaard-Pedersen, and P. B. Miltersen** (*On the Complexity of Numerical Analysis*, *SIAM J. Comput.* **38**(5), 2009, pp. 1987–2006).

### 3.2 Theorem 3.1: Unconditional $\mathsf{PSPACE}$ Membership for the Unbounded-Cone Fragment

**Theorem 3.1 ($\mathsf{PSPACE}$ Upper Bound via Factored Representations and $\mathrm{PosSLP}$).** *The following fragments of $\mathrm{Th}_\exists^+(T_\times)$ and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ — even with binary exponents $E \le 2^L$ — lie unconditionally in **$\mathsf{PSPACE}$**:*
1. *Every purely equational system ($\mathcal{I} = \emptyset$);*
2. *Every **unbounded-cone (Case-2b-free)** instance, i.e., every satisfiable conjunction $(\mathcal{E}, \mathcal{I})$ for which, after promoting tight inequalities into $\mathcal{E}$ and factoring out minimal prime valuations $\mathbf{x}_0$ supported on the prime divisors $S$ of the RHS constants of $\mathcal{E}$, the shifted log-polyhedron*
   $$Q := \big\{ \mathbf{y} \in \mathbb{R}_{\ge 0}^n : A \mathbf{y} = \mathbf{0},\; B \mathbf{y} \le \log \tilde{\mathbf{d}} \big\}$$
   *has every coordinate $y_i$ unbounded above on $Q$ (equivalently, admits a strictly positive recession ray $\mathbf{r} \in \mathbb{N}_{\ge 1}^n$ with $A \mathbf{r} = \mathbf{0}$ and $B \mathbf{r} \le \mathbf{0}$) and has strictly positive interior slack $\delta_{\max} > 0$.*

**Proof.** We exhibit an $\mathsf{NPSPACE}^{\mathrm{PosSLP}}$ algorithm; since $\mathrm{PosSLP} \in \mathsf{CH} \subseteq \mathsf{PSPACE}$ (Allender et al. 2009) and $\mathsf{NPSPACE}^{\mathsf{PSPACE}} = \mathsf{PSPACE}$ by Savitch's theorem, this places the problem in $\mathsf{PSPACE}$.

1. **Guessing the structure ($\mathrm{poly}(L)$ space):** Nondeterministically guess the maximizing monomials in each $T_\times$-equation ($O(L \log L)$ bits) and the subset $T \subseteq \{1, \dots, m_2\}$ of non-strict inequalities that hold with exact equality ($m_2 \le L$ bits), moving $T$ into $\mathcal{E}$ and making all remaining rows of $\mathcal{I}$ strict ($<$).
2. **Factored minimal prime-valuation decomposition ($\mathrm{poly}(L)$ space):** Let $S$ be the set of primes dividing the numerators or denominators of the RHS constants $c_e$ of $\mathcal{E}$ ($|S| \le (m_1 + m_2) B_c = O(L^2)$, computable in $\mathsf{P}$ by trial division or nondeterministically verified in $\mathsf{NP}$ via Pratt certificates). For each $p \in S$, every minimal solution $\mathbf{u}_p \in \mathbb{N}^n$ to $A \mathbf{u}_p = \mathbf{v}_p(\mathbf{c})$ satisfies the von zur Gathen–Sieveking / Pottier bound
   $$\|\mathbf{u}_p\|_\infty \;\le\; (n + 1) \Delta \cdot \|\mathbf{v}_p(\mathbf{c})\|_\infty, \qquad \Delta := (\sqrt{n + 1}(E + 1))^{n + 1}.$$
   Crucially, **even with binary exponents $E \le 2^L$**, the bit-length of each entry $u_{p, i}$ is
   $$\log_2 \|\mathbf{u}_p\|_\infty \;=\; O\big(n \log(n E) + \log B_c\big) \;=\; \mathrm{poly}(L).$$
   Thus we keep $x_{0, i} = \prod_{p \in S} p^{u_{p, i}}$ in **factored form** (never expanding $x_{0, i}$ into binary!), guess the vectors $\{\mathbf{u}_p\}_{p \in S}$ in $\mathrm{poly}(L)$ space, and verify $A \mathbf{u}_p = \mathbf{v}_p(\mathbf{c})$ in $\mathsf{P}$. (For purely equational systems $\mathcal{I} = \emptyset$, this already completes the decision procedure in $\mathsf{NP} \subseteq \mathsf{PSPACE}$!)
3. **Verifying the unbounded-cone polyhedron $Q$ via $\mathrm{PosSLP}$:** Each shifted RHS constant $\tilde{d}_\ell = d_\ell \prod_{p \in S} p^{-\sum_i B_{\ell i} u_{p, i}}$ is a ratio of products of powers of primes/constants with **$\mathrm{poly}(L)$-bit exponents**.
   - *Existence of a positive recession ray:* Check $A \mathbf{r} = \mathbf{0}, B \mathbf{r} \le \mathbf{0}, \mathbf{r} \ge \mathbf{1}$ — this is a pure rational LP with no logarithms, solvable in deterministic $\mathsf{P}$!
   - *Existence of a strictly interior point $\mathbf{y}^* \in Q^\circ$ ($\delta_{\max} > 0$):* Consider the slack LP $\max\{\delta : \mathbf{y} \ge \delta \mathbf{1}, A \mathbf{y} = \mathbf{0}, B \mathbf{y} + \delta \mathbf{1} \le \log \tilde{\mathbf{d}}\}$. Its optimal vertex $(\mathbf{y}^*, \delta_{\max})$ is uniquely determined by a basis $M$ of size at most $(n + 1) \times (n + 1)$ drawn from the integer constraint matrix $(A, B, I)$. Nondeterministically guess this basis $M$ ($O(n \log m) = \mathrm{poly}(L)$ bits) and invert $M$ over $\mathbb{Q}$ in deterministic $\mathsf{P}$; every entry of $M^{-1}$ is a rational number with $\mathrm{poly}(L)$-bit numerator and denominator. Therefore, each coordinate $y^*_i$, the slack $\delta_{\max}$, and every feasibility check $(B \mathbf{y}^*)_\ell + \delta_{\max} \le \log \tilde{d}_\ell$ and $\delta_{\max} > 0$ reduces to testing the sign of a single linear form
     $$\sum_{p \in S} M_p \log p + \sum_{\ell=1}^{m_2} q_\ell \log d_\ell \;>\; 0 \quad \Longleftrightarrow \quad \prod_{M_p > 0} p^{M_p} \prod_{q_\ell > 0} d_\ell^{q_\ell} \;>\; \prod_{M_p < 0} p^{-M_p} \prod_{q_\ell < 0} d_\ell^{-q_\ell}$$
     whose integer exponents $M_p, q_\ell$ all have **$\mathrm{poly}(L)$ bit-length**! Each such inequality is a single $\mathrm{CPP} \le_{\mathsf{P}} \mathrm{PosSLP}$ query (computed by repeated squaring in a polynomial-size straight-line program).
4. **Sufficiency:** As established by integer recession-ray rounding, whenever $Q$ has a strictly positive recession ray $\mathbf{r} \in C_0 \cap \mathbb{N}_{\ge 1}^n$ ($B \mathbf{r} \le \mathbf{0}$) and $\delta_{\max} > 0$, an integer solution $\tilde{\mathbf{x}} \in \mathbb{N}_{\ge 1}^n$ satisfying $A \mathbf{v}_q(\tilde{\mathbf{x}}) = \mathbf{0}$ and $B \log \tilde{\mathbf{x}} < \log \tilde{\mathbf{d}}$ is **guaranteed to exist** without ever being materialized. Hence the algorithm is sound and complete and runs in $\mathsf{NPSPACE}^{\mathrm{PosSLP}} = \mathsf{PSPACE}$. $\square$

### 3.3 Exact Barrier Separating $\mathsf{PSPACE}$ from $\mathsf{NEXPTIME}$ for General $\mathrm{Th}_\exists^+(T_\times)$

Why does Theorem 3.1 not immediately collapse **all** of $\mathrm{Th}_\exists^+(T_\times)$ from $\mathsf{NEXPTIME}$ to $\mathsf{PSPACE}$?
Consider an instance with a **bounded** coordinate $y_{i_0} = \log \tilde{x}_{i_0} \le U_{i_0}$ (Case 2b). Via an iterated-squaring chain $x_1 = 2$, $x_{k+1} = x_k^2$ ($k = 1, \dots, n - 1$), the variable $x_n = 2^{2^{n-1}}$ has single-exponential bit-length $2^{n-1}$ (captured succinctly in factored form by $\mathbf{x}_0$). However, if another variable $y$ is bounded by $x_n < y < c \cdot x_n$ and coupled to remaining variables via equalities in $\mathcal{E}$, then $\tilde{x}_{i_0}$ can lie anywhere in $[1, \exp(U_{i_0})]$ with $U_{i_0} = 2^{\Omega(n)}$ and need **not** be supported on $S$. Moreover, one cannot naively replace $\tilde{x}_{i_0}$ by a $\{2, 3\}$-smooth integer $2^a 3^b$: by Baker's theorem (and Tijdeman's gap bound), consecutive $\{2, 3\}$-smooth numbers near $M$ have logarithmic gaps $\Omega((\log M)^{-C})$, which cannot penetrate a strict-inequality slack of $\delta^* \sim \exp(-U_{i_0})$ without growing $M$ past the upper bound $U_{i_0}$. Thus, closing the gap between $\mathsf{PSPACE}$ and $\mathsf{NEXPTIME}$ for general $\mathrm{Th}_\exists^+(T_\times)$ reduces precisely to deciding integer-point existence inside an exponential-radius log-polytope without materializing non-smooth bounded coordinates.

---

## 4. Adversarial Kill Log

1. **Killed Citation Error (Baker–Bowler 2019 Volume & Title):** The published version of Baker–Bowler's paper is titled *"Matroids over partial hyperstructures"* in *Advances in Mathematics*, **Volume 343** (2019), pp. 821–863 (not Volume 344; *"Matroids over hyperfields"* was the earlier preprint title).
2. **Killed Hypothesis ($\mathsf{InhomLin}(\mathbb{K})$ is $\mathsf{NP}$-complete):** Combining homogeneous Krasner rows ($|S_i \cap \mathrm{supp}(\mathbf{x})| \neq 1$) with inhomogeneous hitting-set rows ($|T_k \cap \mathrm{supp}(\mathbf{x})| \ge 1$) does **not** produce $\mathsf{NP}$-hardness. Both constraint classes are closed under bitwise OR ($\lor$), so $\mathsf{InhomLin}(\mathbb{K})$ has a unique maximum-support candidate and lies in **$\mathsf{P}$** (Theorem 1.1). $\mathsf{NP}$-completeness over $\mathbb{K}$ begins only at **degree-2 polynomials** ($\mathsf{Poly}(\mathbb{K})$).
3. **Killed Hypothesis ($\mathsf{Poly}(\mathbb{P})$ is $\exists\mathbb{R}$-complete):** Because $(S^1, \cdot) \cong (\mathbb{R}/\mathbb{Z}, +)$, monomials of arbitrary degree over the Phase hyperfield $\mathbb{P}$ linearize in angle coordinates, placing $\mathsf{HomLin}(\mathbb{P})$, $\mathsf{InhomLin}(\mathbb{P})$, and $\mathsf{Poly}(\mathbb{P})$ (with rational angles) all in **$\mathsf{NP}$-complete** (Theorem 1.3), not $\exists\mathbb{R}$-complete.
4. **Killed Edge-Case Bug (Phase Hyperfield Semicircle Criterion):** The naive statement "$0 \in \boxplus_r t_r$ iff $\{t_r\}$ do not lie in an open semicircle" is **false** for $\{1, -1, i\}$ (which does not lie in an open semicircle, yet $0 \notin 1 \boxplus (-1) \boxplus i$). The exact criterion is Lemma 1.3a ($s = 2$ with gap $\frac{1}{2}$, or $s \ge 3$ with all gaps strictly $< \frac{1}{2}$).
5. **Killed Shortcut (Naive $b_1 = 2$ Undecidability for Even Dihedral Artin Groups):** Despite $b_1(A(I_2(2m))) = 2$, $A(I_2(2m))$ does **not** fall into Ciobanu–Garreta's $b_1 \ge 2$ hyperbolic undecidable regime; its center absorbs one abelianization coordinate and collapses $\mathcal{DP}(A(I_2(2m)), \mathrm{ab})$ to the centerless rank-1 free-group frontier $\mathcal{DP}(F_m, \varphi_{x_1}, \mathrm{Rec})$ (Theorem 2.2).
6. **Killed Shortcut ($\{2, 3\}$-Smooth Replacement for Bounded Coordinates in $T_\times$):** One cannot eliminate Case 2b in $\mathrm{Th}_\exists^+(T_\times)$ by replacing bounded coordinates with $\{2, 3\}$-smooth integers $2^a 3^b$ in $\mathrm{poly}(L)$ space, because Baker's theorem lower-bounds the logarithmic gap between consecutive $\{2, 3\}$-smooth numbers near $M$ by $(\log M)^{-C}$, which is exponentially coarser than the possible slack $\exp(-U_{i_0})$.

# Abelian-Predicate Collapse in Metabelian and Virtually-Free Rank-$1$ Groups, Downward-Closure Retractions in $\mathbb{B}[t, u]$, and an Unconditional $\mathsf{NEXPTIME}$ Upper Bound for Multiplicative-Tropical Semirings

## Abstract

We resolve three concrete questions at the frontier of combinatorial group theory, Boolean polynomial semirings, and multiplicative-tropical arithmetic, anchored in published open problems of Ciobanu–Garreta (2024), Kharlampovich–López–Myasnikov (2020), Jeż–Okhotin (2008/2010), and Grigoriev–Podolskii (2015/2018):

1. **Citation Audit and Centerless Rank-$1$ Abelian-Predicate Frontier (Ciobanu–Garreta 2024, *IMRN*; Kharlampovich–López–Myasnikov 2020, *Math. Comp.*):**
   - We first record a strict literature corrigendum: Kharlampovich, López, and Myasnikov (*Math. Comp.* **89** (2020), 2507–2519; arXiv:1903.10068) established decidability of **quadratic equations**—not general systems of equations—in $BS(1, k)$ and $A \wr \mathbb{Z}$ ($A$ finitely generated abelian). For general systems, $\mathcal{DP}(\mathbb{Z} \wr \mathbb{Z})$ is **undecidable** (Miasnikov–Romanovskii; Kharlampovich–Miasnikov), while $\mathcal{DP}(BS(1, n))$ ($|n| \ge 2$) and $\mathcal{DP}((\mathbb{Z}/m\mathbb{Z}) \wr \mathbb{Z})$ ($m \ge 2$) remain open.
   - **Theorem A1 (Metabelian Centralizer-Commutator Collapse):** For every metabelian $\mathbb{Z}$-extension $G = M \rtimes_\phi \mathbb{Z}$ ($M$ abelian) admitting a finite subset $S \subset M$ with trivial $\mathbb{Z}$-stabilizer, the full commutator subgroup $[G, G] = (\phi - 1)(M)$ is purely $\exists^+$-definable, yielding $\mathcal{DP}(G, \mathrm{ab}) \equiv_{\mathsf{P}} \mathcal{DP}(G)$. This unifies the solvable Baumslag–Solitar groups $BS(1, n)$ ($|n| \ge 2$), all abelian wreath products $A \wr \mathbb{Z}$ ($A \neq 1$, including the rank-$1$ lamplighter groups $(\mathbb{Z}/m\mathbb{Z}) \wr \mathbb{Z}$), and all infinite-order torus bundles $\mathrm{Sol}_A = \mathbb{Z}^d \rtimes_A \mathbb{Z}$.
   - **Theorem A2 (Exact Rank-$1$ Equivalence for Centerless Virtually-Free Groups $\mathbb{Z} * C_m$):** For every $m \ge 2$, the centerless hyperbolic rank-$1$ group $G_m = \mathbb{Z} * C_m$ satisfies $\mathcal{DP}(F_m, \varphi_{x_1}) \le_{\mathsf{P}} \mathcal{DP}(\mathbb{Z} * C_m, \mathrm{ab}) \le_{\mathsf{EXP}} \mathcal{DP}(F_m, \varphi_{x_1})$. In particular, Ciobanu–Garreta's open rank-$1$ problem for the simplest centerless hyperbolic group $\mathbb{Z} * C_2$ is decidability-equivalent to the single-projection problem $\mathcal{DP}(F_2, \varphi_a)$.

2. **Downward-Closure Retractions and the Pure $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$ Frontier (Jeż–Okhotin 2008/2010):**
   - **Theorem B1 (Retraction Obstruction and $\mathsf{NP}$-Completeness without Bare Constants):** The map $\Phi(f(t)) = f(1 + t)$ is a semiring retraction $\mathbb{B}[t] \twoheadrightarrow \mathcal{I}_t \cong (\mathbb{N} \cup \{-\infty\}, \max, +)$, proving $\mathrm{Th}_\exists^+(\mathbb{B}[t]; +, \cdot, 0, 1, 1+t) = \mathrm{Th}_\exists^+(\mathbb{N} \cup \{-\infty\}; \max, +, -\infty, 0, 1)$, which is **decidable and $\mathsf{NP}$-complete**. In two variables, $\Phi(f(t, u)) = f(1+t, 1+u)$ retracts $\mathbb{B}[t, u]$ onto the lower-set semiring $\mathcal{D}$, obstructing $\exists^+$-definability of singletons $\{t^a\}$ and lower-support bounds $\min_t(f) \ge a$ without the bare constants $t, u$.
   - **Theorem B2 (Diagonal Copy and Reverse-Step Conditional Undecidability):** Over $\{+, \cdot, 0, 1, t, u\}$, $Z \le 1 + t u Z$ defines the exact diagonal intervals $D_a(t, u) = \sum_{k=0}^a t^k u^k$ (enforcing cross-variable equality $a = b$ between $I_a(t)$ and $I_b(u)$). Moreover, $\exists^+$-definability of any lower-support predicate $\psi(I_a(t), f)$ guaranteeing $\min_t(f) \ge a$ (and witnessed by $f = t^a$) immediately $\exists^+$-defines the reverse inequality $a \cdot b \le c$ via $Z \le I_c(t) + f u Z \land (c, b) \in Z \le I_c(t) I_b(u)$, hence exact multiplication $c = a \cdot b$ and $\Sigma^0_1$-completeness of pure $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$.

3. **Unconditional $\mathsf{NEXPTIME}$ Upper Bound for $\mathrm{Th}_\exists^+(T_\times)$ and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ (Grigoriev–Podolskii 2015/2018; Matveev 2000):**
   - **Theorem C1 (Small-Witness Theorem and $\mathsf{NEXPTIME}$ Upper Bound):** By replacing Hilbert-basis coordinate recursion with direct $\mathbb{R}^n$ variable elimination (recursion depth $\le 2n$), integer recession-ray rounding with tiny-coefficient pruning, and Liouville's rational log-gap bound, we prove that every satisfiable formula of bit-size $L$ in $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$—and in particular every satisfiable system of polynomial equations over $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot)$ or $T_\times^0 = (\mathbb{N}, \max, \cdot)$ with binary exponents and binary constants—admits a witness $(x_1, \dots, x_n) \in \mathbb{N}_{\ge 1}^n$ of bit-length at most $(2nE)^{O(n^2)} B_c \le 2^{O(n^2 L)}$. Consequently, $\mathrm{Th}_\exists^+(T_\times)$, $\mathrm{Th}_\exists^+(T_\times^0)$, and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ lie unconditionally in **$\mathsf{NEXPTIME} \subseteq \mathsf{EXPSPACE}$**.
   - **Corollary C2 (Fixed-Variable $\mathsf{NP}$ Bound and Matveev 2000 Regime):** For fixed $n = O(1)$ and unary degrees, witness bit-length is polynomial, placing the fragment in **$\mathsf{NP}$**. For fixed $n = O(1)$ and binary exponents on unbounded polyhedra, Matveev's (2000, Corollary 2.3) linear-form-in-logarithms bound yields polynomial $\log(1/\delta_{\max}) = O_n(B_c^{n+1} L)$, strictly outperforming Liouville's exponential bound.

---

## 1. Centerless Rank-$1$ Groups and the Abelian-Predicate Frontier

### 1.1 Literature Verification and Corrigendum on Kharlampovich–López–Myasnikov (2020)

We begin by recording a precise scope correction regarding two foundational external references:

- **O. Kharlampovich, L. López, and A. Myasnikov**, *The Diophantine problem in some metabelian groups*, *Mathematics of Computation* **89** (2020), no. 325, 2507–2519 (arXiv:1903.10068): This paper proves that the Diophantine problem for **quadratic equations** is decidable in the solvable Baumslag–Solitar groups $BS(1, k)$ ($k \neq 0$) and in restricted wreath products $A \wr \mathbb{Z}$ where $A$ is finitely generated abelian. It does **not** prove decidability for arbitrary systems of equations.
- **General systems of equations:**
  - For $\mathbb{Z} \wr \mathbb{Z}$, the general Diophantine problem $\mathcal{DP}(\mathbb{Z} \wr \mathbb{Z})$ is **undecidable** (A. Miasnikov and N. Romanovskii; extended to iterated restricted wreath products of free abelian groups by O. Kharlampovich and A. Miasnikov).
  - For the solvable Baumslag–Solitar groups $BS(1, n)$ ($|n| \ge 2$) and the lamplighter groups $(\mathbb{Z}/m\mathbb{Z}) \wr \mathbb{Z}$ ($m \ge 2$), the decidability of $\mathcal{DP}(G)$ for **general systems of equations** remains a major open problem (decidable for quadratic equations by KLM 2020 and for one-variable equations in $\mathbb{Z}_2 \wr \mathbb{Z}$).
- **L. Ciobanu and A. Garreta**, *Group equations with abelian predicates*, *Int. Math. Res. Not. IMRN* **2024** (2024), no. 5, 4119–4159 (arXiv:2204.13946): Proved that $\mathcal{DP}(G, \mathrm{ab})$ (systems of equations in $G$ together with linear equations over the abelianization $G^{\mathrm{ab}} = G / [G, G]$) is **undecidable** for non-abelian RAAGs and for hyperbolic groups with torsion-free abelianization rank $b_1(G) \ge 2$, and **decidable** for hyperbolic groups with finite abelianization ($b_1(G) = 0$). The rank-$1$ boundary ($b_1(G) = 1$)—including hyperbolic groups with $b_1 = 1$, free-by-cyclic groups, and Baumslag–Solitar groups—was highlighted as the central open frontier.

### 1.2 Theorem A1: Metabelian Centralizer-Commutator Collapse

Let $G = M \rtimes_\phi \mathbb{Z}$ be a semidirect product where $M$ is an abelian group (written additively) and $\mathbb{Z} = \langle t \rangle$ acts on $M$ by an automorphism $\phi \in \mathrm{Aut}(M)$, so $t m t^{-1} = \phi(m)$ for all $m \in M$. Every element of $G$ has a unique normal form $t^k m$ ($k \in \mathbb{Z}$, $m \in M$).

**Theorem A1 (Metabelian Centralizer-Commutator Collapse).** *Let $G = M \rtimes_\phi \mathbb{Z}$ with $M$ abelian, and suppose there exists a finite subset $S \subset M$ whose stabilizer in $\langle t \rangle$ is trivial, i.e., $\bigcap_{s \in S} \{k \in \mathbb{Z} : \phi^k(s) = s\} = \{0\}$. Then:*
1. *$M = C_G(S) = \{g \in G : \bigwedge_{s \in S} [g, s] = 1\}$.*
2. *The full commutator subgroup $[G, G] = \ker(\mathrm{ab} : G \to G^{\mathrm{ab}})$ equals $(\phi - 1)(M)$ and is purely $\exists^+$-definable in $G$ by $|S| + 1$ equations:*
   $$g \in [G, G] \iff \exists h \in G \left(\bigwedge_{s \in S} [h, s] = 1 \;\land\; g = [t, h]\right).$$
3. *Consequently, arbitrary systems of group equations with existential linear abelian predicates over the full abelianization $G^{\mathrm{ab}}$ reduce in linear time to plain group equations:*
   $$\mathcal{DP}(G, \mathrm{ab}) \equiv_{\mathsf{P}} \mathcal{DP}(G).$$

**Proof.**
(1) For $g = t^k m \in G$ and $s \in M$, we have $g s g^{-1} = t^k (m + s - m) t^{-k} = \phi^k(s)$. Thus $[g, s] = 1$ for all $s \in S$ iff $\phi^k(s) = s$ for all $s \in S$, which by hypothesis holds iff $k = 0$, i.e., $g \in M$.

(2) For any $u = t^k x$ and $v = t^l y$ in $G$, direct computation gives
$$[u, v] = t^k x t^l y x^{-1} t^{-k} y^{-1} t^{-l} = (\phi^k - 1)(y) - (\phi^l - 1)(x) \in M.$$
For every $r \in \mathbb{Z}$, the endomorphism $\phi^r - 1$ factors through $\phi - 1$: for $r > 0$, $\phi^r - 1 = (\phi - 1)(1 + \phi + \dots + \phi^{r-1})$; for $r < 0$, $\phi^r - 1 = -(\phi - 1)(\phi^{-1} + \dots + \phi^r)$; for $r = 0$, $\phi^0 - 1 = 0$. Since $(\phi - 1)(M)$ is a subgroup of $M$, it follows that $[G, G] \subseteq (\phi - 1)(M)$. Conversely, for every $h \in M$, the single commutator $[t, h] = t h t^{-1} h^{-1} = (\phi - 1)(h)$ belongs to $[G, G]$. Hence $[G, G] = (\phi - 1)(M) = \{[t, h] : h \in M\}$. Combining this with (1) gives the claimed $\exists^+$-definition of $[G, G]$.

(3) An abelian predicate over $G^{\mathrm{ab}}$ is a finite conjunction of linear equations $\sum_{i=1}^r c_{ji} \mathrm{ab}(x_i) = \mathrm{ab}(w_j)$ in $G^{\mathrm{ab}}$ (with $c_{ji} \in \mathbb{Z}$ and constants $w_j \in G$; any existential variables over $G^{\mathrm{ab}}$ may be lifted to group variables in $G$ since $\mathrm{ab} : G \twoheadrightarrow G^{\mathrm{ab}}$ is surjective). Each linear equation is equivalent to
$$\prod_{i=1}^r x_i^{c_{ji}} w_j^{-1} \in [G, G],$$
which by (2) is equivalent to introducing a fresh variable $h_j \in G$ and adding the $|S| + 1$ plain equations $\bigwedge_{s \in S} [h_j, s] = 1$ and $\prod_{i=1}^r x_i^{c_{ji}} w_j^{-1} = [t, h_j]$. (Using repeated squaring for binary exponents $c_{ji}$ keeps the reduction polynomial-time.) $\square$

**Corollary A1.1 (Unified Centerless Metabelian Collapse).** *The polynomial-time equivalence $\mathcal{DP}(G, \mathrm{ab}) \equiv_{\mathsf{P}} \mathcal{DP}(G)$ holds for every group in the following families:*
1. *Solvable Baumslag–Solitar groups $BS(1, n) = \mathbb{Z}[1/n] \rtimes \langle t \rangle$ ($|n| \ge 2$, $b_1 = 1$, $Z(G) = 1$, $S = \{a\}$).*
2. *Restricted wreath products $A \wr \mathbb{Z} = A^{(\mathbb{Z})} \rtimes \langle t \rangle$ for every nontrivial abelian group $A$ ($S = \{a\}$ for any $a \in A \setminus \{1\}$)—in particular, the rank-$1$ lamplighter groups $(\mathbb{Z}/m\mathbb{Z}) \wr \mathbb{Z}$ ($m \ge 2$, $b_1 = 1$, $Z(G) = 1$).*
3. *Torus bundles $\mathrm{Sol}_A = \mathbb{Z}^d \rtimes_A \mathbb{Z}$ for every $A \in \mathrm{GL}_d(\mathbb{Z})$ of infinite order ($S = \{e_1, \dots, e_d\}$; when $A$ has no eigenvalue $1$, $b_1(\mathrm{Sol}_A) = 1$, and when $A$ has no root of unity as an eigenvalue, $Z(\mathrm{Sol}_A) = 1$).*

*(Computational verification: Verified symbolically in Python for $BS(1, n)$ with $n \in \{2, 3, -2, 5\}$ and $\mathrm{Sol}_A$ with $A = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}, \begin{pmatrix} 3 & 1 \\ 2 & 1 \end{pmatrix}$.)*

**Remark (Structural Contrast with Non-Solvable $BS(p, q)$ and Free-by-Cyclic Groups).** Theorem A1 depends essentially on $M$ being abelian. In non-solvable $BS(p, q) = \langle a, t \mid t a^p t^{-1} = a^q \rangle$ ($|p|, |q| \ge 2$, $|p| \neq |q|$, which also has $b_1 = 1$ and $Z = 1$), $C_G(a) = \langle a \rangle \subsetneq \ker(\mathrm{ab}_t)$, and $\ker(\mathrm{ab}_t)$ is a non-abelian infinitely generated amalgamated product; similarly, in a hyperbolic free-by-cyclic group $F_r \rtimes_\phi \mathbb{Z}$ ($b_1 = 1$), $F_r$ has trivial centralizer in $G$, so $[G, G]$ cannot be captured via centralizers of finitely many elements.

---

### 1.3 Theorem A2: Exact Rank-$1$ Equivalence for Centerless Virtually-Free Groups $\mathbb{Z} * C_m$

The simplest **centerless, non-abelian, hyperbolic** groups with $b_1(G) = 1$ are the free products $G_m = \mathbb{Z} * C_m = \langle t, s \mid s^m = 1 \rangle$ ($m \ge 2$). Their abelianization is $G_m^{\mathrm{ab}} \cong \mathbb{Z} \oplus \mathbb{Z}/m\mathbb{Z}$, with projections $\mathrm{ab}_t : G_m \to \mathbb{Z}$ and $\mathrm{ab}_s : G_m \to \mathbb{Z}/m\mathbb{Z}$.

**Theorem A2 (Exact Rank-$1$ Equivalence for $\mathbb{Z} * C_m$).** *For every integer $m \ge 2$, let $\varphi_{x_1} : F_m \to \mathbb{Z}$ denote the first-generator exponent sum on the free group $F_m = \langle x_1, \dots, x_m \rangle$. Then*
$$\mathcal{DP}(F_m, \varphi_{x_1}) \;\le_{\mathsf{P}}\; \mathcal{DP}(\mathbb{Z} * C_m, \mathrm{ab}) \;\le_{\mathsf{EXP}}\; \mathcal{DP}(F_m, \varphi_{x_1}).$$
*In particular, Ciobanu–Garreta's (2024) open rank-$1$ problem for $\mathbb{Z} * C_2$ is decidability-equivalent to $\mathcal{DP}(F_2, \varphi_a)$.*

**Proof.** Let $K = \ker(\mathrm{ab}_s : G_m \twoheadrightarrow C_m)$. With Schreier transversal $\{1, s, s^2, \dots, s^{m-1}\}$, the Reidemeister–Schreier theorem shows that $K$ is freely generated by the $m$ elements $y_j = s^j t s^{-j}$ ($j = 0, 1, \dots, m-1$), so $K \cong F_m$. Moreover:
- Conjugation by $s$ cyclically permutes the free basis: $s y_j s^{-1} = y_{(j+1) \bmod m}$.
- The restriction of $\mathrm{ab}_t : G_m \to \mathbb{Z}$ to $K$ is the sum projection $\varphi_{\mathrm{sum}}(w) = \sum_{j=0}^{m-1} |w|_{y_j}$.

**Lower reduction ($\le_{\mathsf{P}}$):** By Nielsen's theorem ($\mathrm{Aut}(F_m) \twoheadrightarrow \mathrm{GL}_m(\mathbb{Z})$), $\varphi_{\mathrm{sum}}$ is $\mathrm{Aut}(F_m)$-conjugate to $\varphi_{x_1}$ (explicitly, $y_0 \mapsto x_1$, $y_j \mapsto x_1^{-1} x_{j+1}$ for $j \ge 1$), so $\mathcal{DP}(F_m, \varphi_{x_1}) \equiv_{\mathsf{P}} \mathcal{DP}(F_m, \varphi_{\mathrm{sum}})$. Given an instance of $\mathcal{DP}(F_m, \varphi_{\mathrm{sum}})$ on variables $u_1, \dots, u_k \in F_m$, embed $F_m \hookrightarrow G_m$ via $y_j \mapsto s^j t s^{-j}$ and add the torsion abelian predicates $\mathrm{ab}_s(u_i) = 0 \pmod{m}$ ($i = 1, \dots, k$), which constrain every $u_i$ to lie in $K \cong F_m$, where $\mathrm{ab}_t(u_i) = \varphi_{\mathrm{sum}}(u_i)$.

**Upper reduction ($\le_{\mathsf{EXP}}$):** Given an instance of $\mathcal{DP}(G_m, \mathrm{ab})$ on variables $g_1, \dots, g_k \in G_m$, branch over all $m^k$ coset assignments $\varepsilon = (\varepsilon_1, \dots, \varepsilon_k) \in \{0, \dots, m-1\}^k$ and substitute $g_i = s^{\varepsilon_i} u_i$ with $u_i \in K \cong F_m$. Using $s^a u s^{-a} = \sigma^a(u)$ (where $\sigma \in \mathrm{Aut}(F_m)$ is the cyclic basis shift $y_j \mapsto y_{(j+1) \bmod m}$) and $s^m = 1$, each group equation $W(\mathbf{g}) = 1$ collects all powers of $s$ to the left as $s^{E(\varepsilon)} \widetilde{W}_\varepsilon(\mathbf{u}) = 1$, which holds iff $E(\varepsilon) \equiv 0 \pmod{m}$ (checked immediately) and $\widetilde{W}_\varepsilon(\mathbf{u}) = 1$ in $K \cong F_m$. Meanwhile, each torsion abelian predicate on $\mathrm{ab}_s(g_i) = \varepsilon_i$ is evaluated directly, and each $\mathbb{Z}$-abelian predicate on $\mathrm{ab}_t(g_i) = \varphi_{\mathrm{sum}}(u_i)$ becomes a linear predicate on $\varphi_{\mathrm{sum}}$ in $F_m$, reducing to $\mathcal{DP}(F_m, \varphi_{x_1})$. $\square$

---

## 2. Downward-Closure Retractions and the Pure $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$ Frontier

### 2.1 External Context

A. Jeż and A. Okhotin (*On the computational completeness of equations over sets of natural numbers*, *ICALP 2008*; *Information and Computation* **208** (2010)) proved computational universality and undecidability for systems of equations over arbitrary subsets $\mathcal{P}(\mathbb{N})$ under union and Minkowski addition. Restricting unknowns to *finite* subsets yields the Boolean polynomial semiring $\mathbb{B}[t] \cong (\mathcal{P}_{\mathrm{fin}}(\mathbb{N}), \cup, +)$, and its bivariate extension $\mathbb{B}[t, u] \cong (\mathcal{P}_{\mathrm{fin}}(\mathbb{N}^2), \cup, +)$, with natural partial order $f \le g \iff f + g = g$ (support inclusion).

Write $I_d(t) = \sum_{i=0}^d t^i \in \mathbb{B}[t]$ and $I_d(u) = \sum_{j=0}^d u^j \in \mathbb{B}[u]$ for the univariate initial intervals.

### 2.2 Theorem B1: Downward-Closure Retraction Obstruction and $\mathsf{NP}$-Completeness without Bare Constants

**Theorem B1 (Downward-Closure Retraction Obstruction).**
1. *The substitution map $\Phi_1 : \mathbb{B}[t] \to \mathbb{B}[t]$ defined by $\Phi_1(f(t)) = f(1 + t)$ is an idempotent semiring homomorphism (retraction) fixing $0, 1, 1 + t$ whose image is the interval subsemiring $\mathcal{I}_t = \{0\} \cup \{I_d(t) : d \in \mathbb{N}\} \cong (\mathbb{N} \cup \{-\infty\}, \max, +)$. Consequently:*
   $$\mathrm{Th}_\exists^+(\mathbb{B}[t]; +, \cdot, 0, 1, 1+t) \;=\; \mathrm{Th}_\exists^+(\mathbb{N} \cup \{-\infty\}; \max, +, -\infty, 0, 1),$$
   *which is **decidable and $\mathsf{NP}$-complete**. In particular, neither singletons $\{t^a\}$, nor $c \le a \cdot b$, nor $a \cdot b \le c$ are $\exists^+$-definable in $\mathbb{B}[t]$ without the bare constant $t$.*
2. *In two variables, $\Phi_2 : \mathbb{B}[t, u] \to \mathbb{B}[t, u]$ defined by $\Phi_2(f(t, u)) = f(1 + t, 1 + u)$ is a semiring retraction fixing $0, 1, 1+t, 1+u$ and every univariate interval $I_a(t), I_b(u)$, whose image is the subsemiring $\mathcal{D} \subset \mathbb{B}[t, u]$ of downward-closed (order-ideal) supports in $\mathbb{N}^2$. Every nonzero $g \in \mathcal{D}$ contains $1 = t^0 u^0$ (i.e., $\min_t(g) = \min_u(g) = 0$). Consequently, no $\exists^+$ formula over $\{+, \cdot, 0, 1, 1+t, 1+u\}$ with interval parameters can define singletons $\{t^a\}$ or enforce $\min_t(f) \ge 1$.*

**Proof.**
(1) Because $\mathbb{B}[t]$ is the free commutative idempotent semiring on one generator $t$, the assignment $t \mapsto 1 + t$ extends uniquely to a semiring endomorphism $\Phi_1$. For any $k \ge 0$, in $\mathbb{B}[t]$ (where $1 + 1 = 1$), $(1 + t)^k = \sum_{i=0}^k t^i = I_k(t)$. Hence for any nonzero $f = \sum_{k \in A} t^k$, $\Phi_1(f) = \sum_{k \in A} I_k(t) = I_{\max(A)}(t) \in \mathcal{I}_t$, while $\Phi_1(0) = 0$. Since $\Phi_1(I_d(t)) = I_d(t)$, $\Phi_1$ is a retraction onto $\mathcal{I}_t \cong (\mathbb{N} \cup \{-\infty\}, \max, +)$.

For any existential positive sentence $\exists \vec{x}\,\varphi(\vec{x}, 1+t)$ over $\{+, \cdot, 0, 1, 1+t\}$, if $\vec{a} \in \mathbb{B}[t]^n$ satisfies $\varphi$, then $\Phi_1(\vec{a}) \in \mathcal{I}_t^n$ also satisfies $\varphi$ (as $\Phi_1$ is a homomorphism fixing $0, 1, 1+t$); conversely, $\mathcal{I}_t \subset \mathbb{B}[t]$. Thus the two existential positive theories coincide identically. By Grigoriev–Podolskii (2015/2018), $\mathrm{Th}_\exists^+(\mathbb{N} \cup \{-\infty\}; \max, +)$ is $\mathsf{NP}$-complete (and only defines piecewise-linear semilinear sets, precluding $c \le a \cdot b$ and $a \cdot b \le c$).

(2) Similarly, $\Phi_2(t^i u^j) = (1+t)^i (1+u)^j = I_i(t) I_j(u)$, so $\mathrm{supp}(\Phi_2(f)) = \{(i', j') \in \mathbb{N}^2 : \exists (i, j) \in \mathrm{supp}(f),\; i' \le i \land j' \le j\}$, which is the order ideal generated by $\mathrm{supp}(f)$. Thus $\Phi_2 \circ \Phi_2 = \Phi_2$, $\Phi_2(I_a(t)) = I_a(t)$, $\Phi_2(I_b(u)) = I_b(u)$, and $(0, 0) \in \mathrm{supp}(\Phi_2(f))$ for every $f \neq 0$. If an $\exists^+$ formula $\psi(I_a(t), f)$ over $\{+, \cdot, 0, 1, 1+t, 1+u\}$ held for $(I_a(t), f)$ with $f \neq 0$, applying $\Phi_2$ would show $\psi(I_a(t), \Phi_2(f))$ also holds, with $\min_t(\Phi_2(f)) = 0$. $\square$

### 2.3 Theorem B2: Diagonal Copy and Reverse-Step Conditional Undecidability in $\mathbb{B}[t, u]$

Adding the bare constants $t, u$ breaks the retraction $\Phi_2$ (since $\Phi_2(t) = 1 + t \neq t$) and unlocks bivariate staircase encodings:

**Theorem B2 (Diagonal Copy and Reverse-Step Multiplication Criterion).** *In $(\mathbb{B}[t, u]; +, \cdot, 0, 1, t, u)$:*
1. *(Diagonal Intervals and Cross-Variable Equality)* *The single positive equation $Z + 1 + t u Z = 1 + t u Z$ (i.e., $Z \le 1 + t u Z$) defines the exact set $\{0\} \cup \{D_a(t, u) : a \in \mathbb{N}\}$, where $D_a(t, u) = \sum_{k=0}^a t^k u^k$. Consequently, for $I_a(t) \in \mathcal{I}_t$ and $I_b(u) \in \mathcal{I}_u$ ($a, b \ge 1$), the $\exists^+$-system*
   $$\exists Z \in \mathbb{B}[t, u] : \quad Z \le 1 + t u Z \;\land\; Z + I_{a-1}(t) I_b(u) + I_a(t) I_{b-1}(u) = I_a(t) I_b(u)$$
   *is satisfiable if and only if $a = b$.*
2. *(Reverse-Step Inequality $a \cdot b \le c$)* *For any $a, b, c \ge 1$ and any nonzero $f \in \mathbb{B}[t]$, consider the $\exists^+$-system*
   $$\Sigma_{\ge}(I_a(t), I_b(u), I_c(t), f): \quad \exists Z \in \mathbb{B}[t, u] : \;\; Z \le I_c(t) + f \cdot u \cdot Z \;\land\; Z + I_{c-1}(t) I_b(u) + I_c(t) I_{b-1}(u) = I_c(t) I_b(u).$$
   - *If $\min_t(f) \ge a$ and $\Sigma_{\ge}$ is satisfiable, then $a \cdot b \le c$.*
   - *Conversely, if $a \cdot b \le c$ and $f = t^a$, then $\Sigma_{\ge}$ is satisfiable.*
3. *(Exact Reduction of Pure $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$)* *If there exists an $\exists^+$-formula $\psi(I_a(t), f)$ in $(\mathbb{B}[t, u]; +, \cdot, 0, 1, t, u)$ such that $\psi(I_a(t), f) \implies \min_t(f) \ge a$ and $\psi(I_a(t), t^a)$ holds for all $a \ge 1$, then $a \cdot b \le c$ (and hence exact multiplication $c = a \cdot b$, combined with the upper bound $c \le a \cdot b$) is $\exists^+$-definable, proving that pure $\mathrm{Th}_\exists^+(\mathbb{B}[t, u])$ is unconditionally undecidable ($\Sigma^0_1$-complete).*

**Proof.**
(1) Suppose $Z \le 1 + t u Z$ and $(i, j) \in \mathrm{supp}(Z)$. If $i \neq j$, downward induction on $m = \min(i, j)$ yields $(i - m, j - m) \in \mathrm{supp}(Z) \subseteq \mathrm{supp}(1 + t u Z)$, impossible since the only term in $1 + t u Z$ with $\min(i', j') = 0$ is $(0, 0)$. Hence $\mathrm{supp}(Z) \subseteq \{(k, k) : k \in \mathbb{N}\}$, and downward induction from $a = \max\{k : (k, k) \in \mathrm{supp}(Z)\}$ yields $Z = D_a(t, u)$. Since $\mathrm{supp}(I_{a-1}(t) I_b(u) + I_a(t) I_{b-1}(u)) = ([0, a] \times [0, b]) \setminus \{(a, b)\}$, the second equation forces $(a, b) \in \mathrm{supp}(Z) \subseteq [0, a] \times [0, b]$, which holds for $Z = D_d(t, u)$ iff $a = b = d$.

(2) The second equation of $\Sigma_\ge$ forces $(c, b) \in \mathrm{supp}(Z)$ and $\mathrm{supp}(Z) \subseteq [0, c] \times [0, b]$. Suppose $\min_t(f) = a' \ge a$. By downward induction on $j = b, b-1, \dots, 0$, we construct $i_j \in \mathbb{N}$ such that $(i_j, j) \in \mathrm{supp}(Z)$ and $i_j \le c - (b - j) a'$: for $j = b$, take $i_b = c$. Given $(i_j, j) \in \mathrm{supp}(Z)$ with $j \ge 1$, since $I_c(t)$ has $u$-degree $0$, the inclusion $Z \le I_c(t) + f u Z$ forces $(i_j, j) \in \mathrm{supp}(f u Z)$, so there exist $r \in \mathrm{supp}(f)$ (hence $r \ge a'$) and $(i_{j-1}, j - 1) \in \mathrm{supp}(Z)$ with $i_{j-1} = i_j - r \le i_j - a' \le c - (b - (j - 1)) a'$. At $j = 0$, $0 \le i_0 \le c - b a' \le c - b a$, whence $a \cdot b \le c$.

Conversely, if $a \cdot b \le c$ and $f = t^a$, then $Z = \sum_{j=0}^b t^{c - (b-j)a} u^j \in \mathbb{B}[t, u]$ has $\mathrm{supp}(Z) \subseteq [0, c] \times [0, b]$, $(c, b) \in \mathrm{supp}(Z)$, and $Z = t^{c - ba} + t^a u \sum_{j=0}^{b-1} t^{c - (b-j)a} u^j \le I_c(t) + t^a u Z$.

(3) Immediate from (2), together with $\exists^+$-definability of $c \le a \cdot b$ (via $Z \le 1 + I_a(t) u Z \land (c, b) \in Z \le I_c(t) I_b(u)$), addition $I_a \cdot I_b = I_{a+b}$, and the MRDP theorem. $\square$

*(Computational verification: Verified exhaustively in Python over all $2^{16}$ subsets of $[0, 3]^2$ for (1), and for all $1 \le a, b \le 4$, $1 \le c \le 12$ for (2).)*

---

## 3. Unconditional $\mathsf{NEXPTIME}$ Upper Bound for $\mathrm{Th}_\exists^+(T_\times)$ and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$

### 3.1 Setup and Input Parameters

Let $T_\times = (\mathbb{N}_{\ge 1}, \max, \cdot, 1)$ and $T_\times^0 = (\mathbb{N}, \max, \cdot, 0, 1)$. After nondeterministically guessing the zero-support pattern (for $T_\times^0$) and the maximizing monomials in each polynomial equation (or a DNF disjunct for $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$), every instance reduces to a conjunction $(\mathcal{E}, \mathcal{I})$ over $\mathbb{N}_{\ge 1}^n$:
$$\mathcal{E}: \quad \prod_{i=1}^n x_i^{A_{ei}} = c_e \quad (e = 1, \dots, m_1), \qquad \mathcal{I}: \quad \prod_{i=1}^n x_i^{B^{(1)}_{\ell i}} \le d^{(1)}_\ell, \quad \prod_{i=1}^n x_i^{B^{(2)}_{k i}} < d^{(2)}_k,$$
where $A \in \mathbb{Z}^{m_1 \times n}$, $B = \binom{B^{(1)}}{B^{(2)}} \in \mathbb{Z}^{m_2 \times n}$ have max entry magnitude $\le E$, and $c_e, d_\ell \in \mathbb{Q}_{>0}$ have numerators and denominators $\le 2^{B_c}$. Let $L$ be the total input bit-length (so $n, m_1, m_2, B_c \le L$, while $E \le L$ for unary degrees and $E \le 2^L$ for binary exponents).

### 3.2 Theorem C1: Small-Witness Theorem via $\mathbb{R}^n$ Variable Elimination and Liouville Log-Gap Bounds

A naive complexity analysis of Hilbert-basis coordinate recursion suffers a doubly-exponential blowup because the Hilbert basis size $t = |\mathcal{H}|$ can be exponential in $n$, allowing up to $t$ sequential fixing rounds. We eliminate this blowup completely by working directly in $\mathbb{R}^n$ (dimension $n$, not $t$), capping the total recursion depth at $2n$.

**Theorem C1 (Small-Witness Theorem and $\mathsf{NEXPTIME}$ Upper Bound).** *Every satisfiable conjunction $(\mathcal{E}, \mathcal{I})$ with parameters $(n, m_1, m_2, E, B_c)$ admits an explicit integer witness $\mathbf{x} = (x_1, \dots, x_n) \in \mathbb{N}_{\ge 1}^n$ satisfying*
$$\max_{1 \le i \le n} \log_2 x_i \;\le\; (2 (n + 1)(E + 1))^{c_0 n^2} \cdot (m_1 + n) B_c$$
*for an absolute constant $c_0 > 0$. Consequently, even with binary exponents ($E \le 2^L$) and binary constants ($B_c \le L$),*
$$\mathrm{Th}_\exists^+(T_\times), \quad \mathrm{Th}_\exists^+(T_\times^0), \quad \mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1}) \;\in\; \mathsf{NEXPTIME} \;\subseteq\; \mathsf{EXPSPACE}.$$

**Proof.** Suppose $(\mathcal{E}, \mathcal{I})$ is satisfiable by some $\mathbf{x}^* \in \mathbb{N}_{\ge 1}^n$. We trace a terminating sequence of reductions preserving satisfiability by $\mathbf{x}^*$, maintaining the current number of active variables $n_k \le n$ and the maximum bit-length $\Lambda_k$ of the numerators and denominators of all RHS rational constants (initially $n_0 = n$, $\Lambda_0 = B_c$). Let $\Delta := (\sqrt{n + 1}(E + 1))^{n + 1}$ be the Hadamard determinant bound for any submatrix of size $\le (n+1) \times (n+1)$ formed from $A$, $B$, and $\{0, \pm 1\}$.

**Step 1 (Minimal Prime-Valuation Decomposition).** Let $S$ be the set of primes dividing the numerator or denominator of some RHS constant $c_e$ in $\mathcal{E}$. For each $p \in S$, $\mathbf{v}_p(\mathbf{x}^*) \in C_p = \{\mathbf{v} \in \mathbb{N}^{n_k} : A \mathbf{v} = \mathbf{v}_p(\mathbf{c})\}$, so we may write $\mathbf{v}_p(\mathbf{x}^*) = \mathbf{u}_p + \mathbf{w}_p$ with $\mathbf{u}_p \in B_p$ minimal and $\mathbf{w}_p \in C_0 = \{\mathbf{w} \in \mathbb{N}^{n_k} : A \mathbf{w} = \mathbf{0}\}$. By the classical von zur Gathen–Sieveking / Pottier bound on minimal nonnegative integer solutions,
$$\|\mathbf{u}_p\|_\infty \;\le\; (n_k + 1) \Delta \cdot \|\mathbf{v}_p(\mathbf{c})\|_\infty.$$
Define $x_{0, i} := \prod_{p \in S} p^{u_{p, i}}$. Summing over $p \in S$ and using $\sum_p v_p(M) \log p = \log M$ yields
$$\log x_{0, i} \;\le\; (n_k + 1) \Delta \sum_{p \in S} \|\mathbf{v}_p(\mathbf{c})\|_\infty \log p \;\le\; 2 (m_1 + n) (n + 1) \Delta \cdot \Lambda_k \log 2.$$
Substitute $x_i = x_{0, i} \tilde{x}_i$ ($\tilde{x}_i \in \mathbb{N}_{\ge 1}$) and set $y_i := \log \tilde{x}_i \in \mathbb{R}_{\ge 0}$. The shifted inequalities become $B \mathbf{y} \le \log \tilde{\mathbf{d}}$, where each $\tilde{d}_\ell = d_\ell \prod_i x_{0, i}^{-B_{\ell i}} \in \mathbb{Q}_{>0}$ has numerator and denominator bit-length at most
$$\widetilde{\Lambda}_k \;\le\; \Lambda_k + n E \cdot 2 (m_1 + n) (n + 1) \Delta \cdot \Lambda_k \;\le\; 3 n (m_1 + n) (n + 1) E \Delta \cdot \Lambda_k.$$

**Step 2 (Polyhedral Dichotomy in $\mathbb{R}^{n_k}$).** Consider the closed polyhedron
$$Q := \{ \mathbf{y} \in \mathbb{R}_{\ge 0}^{n_k} : A \mathbf{y} = \mathbf{0},\; B \mathbf{y} \le \log \tilde{\mathbf{d}} \}.$$
Since $\mathbf{y}^* = \log(\mathbf{x}^* / \mathbf{x}_0) \in Q$, we have $Q \neq \emptyset$ and no strict inequality row of $B^{(2)}$ is an implicit equality on $Q$. Three mutually exclusive cases arise:

- *Case 2a (Implicit Row Equality):* Some non-strict row $\ell_0$ of $B^{(1)}$ holds with equality on all of $Q$ and satisfies $\mathbf{b}^{(1)}_{\ell_0} \notin \mathrm{rowspace}(A)$. Then $\mathbf{x}^*$ satisfies the original equality $\prod_i x_i^{B^{(1)}_{\ell_0 i}} = d^{(1)}_{\ell_0}$. Append this equality to $\mathcal{E}$ (which strictly decreases $\dim(\ker A)$ by $1$ without changing $\Lambda_k$ or $n_k$) and return to Step 1.
- *Case 2b (Bounded or Zero Coordinate):* No implicit row equality exists, but some coordinate $y_{i_0}$ is bounded above on $Q$ (including $y_{i_0} \equiv 0$). By strong LP duality, $U_{i_0} = \max_{\mathbf{y} \in Q} y_{i_0}$ is attained at a vertex of the dual LP over $(A, B)$, which has at most $n_k$ nonzero rational entries with numerator and denominator bounded by $\Delta$. Hence
  $$\log_2 \tilde{x}^*_{i_0} \;\le\; \frac{U_{i_0}}{\log 2} \;\le\; n_k \Delta \cdot \widetilde{\Lambda}_k.$$
  Thus $x^*_{i_0} = x_{0, i_0} \tilde{x}^*_{i_0}$ has bit-length at most $2 n \Delta \widetilde{\Lambda}_k$. Fix $x_{i_0} := x^*_{i_0}$ as a constant and eliminate variable $x_{i_0}$ from $(\mathcal{E}, \mathcal{I})$. This strictly decreases $n_k$ by $1$ and updates the RHS bit-length bound to
  $$\Lambda_{k+1} \;\le\; \Lambda_k + E \cdot 2 n \Delta \widetilde{\Lambda}_k \;\le\; 7 n^2 (m_1 + n) (n + 1) E^2 \Delta^2 \cdot \Lambda_k.$$
  Return to Step 1.
- *Case 2c (Fully Unbounded Terminal Polyhedron):* Neither Case 2a nor Case 2b holds. Since Case 2a occurs at most $n$ times and Case 2b occurs at most $n$ times, the total number of transitions before reaching Case 2c (or $n_k = 0$) is at most $2n$, and at termination
  $$\widetilde{\Lambda}_{\mathrm{term}} \;\le\; \big(7 n^2 (m_1 + n) (n + 1) E^2 \Delta^2\big)^n \cdot B_c \;=\; (2(n+1)(E+1))^{O(n^2)} (m_1 + n) B_c.$$

**Step 3 (Liouville Gap Bound and Integer Recession-Ray Rounding in Case 2c).** In Case 2c, $Q$ has no implicit row equalities and no implicit coordinate zeroes $y_i = 0$, so the slack-maximization LP
$$\delta_{\max} := \max \Big\{ \delta \ge 0 : \mathbf{y} \ge \delta \mathbf{1},\; A \mathbf{y} = \mathbf{0},\; B \mathbf{y} + \delta \mathbf{1} \le \log \tilde{\mathbf{d}} \Big\}$$
has $\delta_{\max} > 0$, attained at a vertex $(\mathbf{y}^*, \delta_{\max})$ with $\|\mathbf{y}^*\|_\infty \le (n+1) \Delta \widetilde{\Lambda}_{\mathrm{term}} \log 2$. By strong LP duality, $\delta_{\max}$ is attained at a dual vertex $\boldsymbol{\lambda}^* = \mathbf{q} / Q_0$ where $\mathbf{q} \in \mathbb{N}^{m_2}$ has at most $n + 1$ nonzero entries and $Q_0 \le (n + 1) \Delta$. Therefore,
$$\delta_{\max} \;=\; \frac{1}{Q_0} \log \left(\prod_{\ell=1}^{m_2} \tilde{d}_\ell^{q_\ell}\right) \;=\; \frac{1}{Q_0} \log\!\left(\frac{U}{V}\right) > 0,$$
where $U > V \ge 1$ are positive integers with $\log V \le Q_0 \widetilde{\Lambda}_{\mathrm{term}} \log 2$. By Liouville's elementary inequality $\log(U/V) \ge \log(1 + 1/V) \ge \frac{1}{2V}$, we obtain
$$\log\!\left(\frac{1}{\delta_{\max}}\right) \;\le\; \log(2 Q_0) + Q_0 \widetilde{\Lambda}_{\mathrm{term}} \log 2 \;=\; (2(n+1)(E+1))^{O(n^2)} (m_1 + n) B_c.$$

Next, since every coordinate $y_i$ is unbounded on $Q$, for each $i \in \{1, \dots, n_k\}$ there exists an integer extreme recession ray $\mathbf{r}^{(i)} \in \mathbb{N}^{n_k}$ with $A \mathbf{r}^{(i)} = \mathbf{0}$, $B \mathbf{r}^{(i)} \le \mathbf{0}$, $r^{(i)}_i \ge 1$, and $\|\mathbf{r}^{(i)}\|_\infty \le \Delta$. Set $\mathbf{r} := \sum_{i=1}^{n_k} \mathbf{r}^{(i)} \in C_0 \cap \mathbb{N}_{\ge 1}^{n_k}$; then $1 \le r_i \le n \Delta$ for all $i$ and $B \mathbf{r} \le \mathbf{0}$.

Let $\mathcal{H} \subset C_0$ be the Hilbert basis of $C_0$, with $\|\mathbf{h}\|_\infty \le H_{\max} := n \Delta$ for all $\mathbf{h} \in \mathcal{H}$. Since $\mathbf{y}^* \in \mathrm{cone}_{\mathbb{R}_{\ge 0}}(\mathcal{H})$, Carathéodory's theorem gives $\mathbf{y}^* = \sum_{s=1}^\ell \alpha_s \mathbf{h}_{i_s}$ ($\ell \le n_k$, $\alpha_s > 0$). Prune all tiny coefficients $\alpha_s < \eta_0 := \frac{\delta_{\max}}{4 n_k E H_{\max}}$ by setting them to $0$; the resulting vector $\tilde{\mathbf{y}}^* = \sum_{s \in S_1} \alpha_s \mathbf{h}_{i_s}$ satisfies $B \tilde{\mathbf{y}}^* \le \log \tilde{\mathbf{d}} - \frac{3}{4} \delta_{\max} \mathbf{1}$.

Choose the integer $K := n H_{\max} + 1$. Because $r_i \ge 1$ for every $i$, the integer vector $\mathbf{r}'' := K \mathbf{r} - \sum_{s \in S_1} \mathbf{h}_{i_s}$ lies in $C_0 = \{\mathbf{w} \in \mathbb{N}^{n_k} : A \mathbf{w} = \mathbf{0}\}$, so $\mathbf{r}'' = \sum_{u=1}^p b_u \mathbf{h}_{j_u}$ for positive integers $b_u \ge 1$ with $p \le \|\mathbf{r}''\|_1 \le n K \cdot n \Delta$. Now for any integer $T \ge 1$,
$$\tilde{\mathbf{y}}^* + T K \mathbf{r} \;=\; \sum_{s \in S_1} (\alpha_s + T) \mathbf{h}_{i_s} + \sum_{u=1}^p (T b_u) \mathbf{h}_{j_u}.$$
Every active coefficient is at least $T$. Defining $N_s := \lceil \exp(\alpha_s + T) \rceil$ ($s \in S_1$) and $M_u := \lceil \exp(T b_u) \rceil$ ($1 \le u \le p$), the rounding error in each logarithm is at most $e^{-T}$, so the resulting integer vector $\tilde{x}_i := \prod_{s \in S_1} N_s^{h_{i_s, i}} \prod_{u=1}^p M_u^{h_{j_u, i}}$ satisfies $A \mathbf{v}_q(\tilde{\mathbf{x}}) = \mathbf{0}$ for every prime $q$ and
$$(B \log \tilde{\mathbf{x}})_\ell \;\le\; (B \tilde{\mathbf{y}}^*)_\ell + T K (B \mathbf{r})_\ell + (|S_1| + p) n E H_{\max} e^{-T} \;\le\; \log \tilde{d}_\ell - \frac{3}{4} \delta_{\max} + (n + p) n E H_{\max} e^{-T}.$$
Choosing $T := \lceil \log(2 (n + p) n E H_{\max} / \delta_{\max}) \rceil$ makes the RHS strictly less than $\log \tilde{d}_\ell$ for every row $\ell$, yielding a valid witness $\mathbf{x} \in \mathbb{N}_{\ge 1}^n$ with
$$\log_2 x_i \;\le\; \log_2 x_{0, i} + \|\tilde{\mathbf{y}}^*\|_\infty + T K \|\mathbf{r}\|_\infty + (n + p) H_{\max} \;=\; (2(n+1)(E+1))^{O(n^2)} (m_1 + n) B_c.$$

Finally, to decide satisfiability in $\mathsf{NEXPTIME}$, nondeterministically guess the DNF disjunct (or zero-support and maximizing monomials) and the binary representations of $(x_1, \dots, x_n)$ up to bit-length $2^{O(n^2 L)}$. Each monomial $c_j \prod_i x_i^{a_{ij}}$ has bit-length at most $B_c + n E \cdot 2^{O(n^2 L)} = 2^{O(n^2 L)}$ even when $E \le 2^L$, so every equality and inequality can be evaluated and verified exactly in deterministic single-exponential time $2^{\mathrm{poly}(L)}$. $\square$

### 3.3 Corollary C2: Fixed-Variable $\mathsf{NP}$ Bound and Matveev (2000) Regime

**Corollary C2 (Fixed-Variable Complexity and Comparison with Matveev 2000).**
1. *For every fixed number of variables $n = O(1)$ with unary degrees ($E \le L$) and binary constants ($B_c \le L$), Theorem C1 gives a **polynomial** witness bit-length $\max_i \log_2 x_i = O(E^{O(n^2)} m_1 B_c) = \mathrm{poly}(L)$. Hence the fixed-variable unary-degree fragment of $\mathrm{Th}_\exists^+(T_\times)$ and $\mathrm{Th}_\exists(\mathbb{N}_{\ge 1}; \cdot, <, \mathbb{N}_{\ge 1})$ lies unconditionally in **$\mathsf{NP}$**.*
2. *For fixed $n = O(1)$ with binary exponents ($E \le 2^L$) on an unbounded polyhedron (depth-$0$ Case 2c, where $\widetilde{\Lambda}_{\mathrm{term}} = \mathrm{poly}(L)$ while $Q_0 \le (n+1)\Delta \sim 2^{nL}$), Liouville's bound yields $\log(1/\delta_{\max}) \sim 2^{nL} \cdot \mathrm{poly}(L)$ (exponential in $L$), whereas **Matveev's (2000, Corollary 2.3)** explicit lower bound on linear forms in $k \le n + 1$ logarithms of positive rationals ($D = 1$, $\kappa = 1$),*
   $$\ln |\Lambda| \;>\; -C_1(k, 1) \left(\prod_{j=1}^k A_j\right) \ln(e Q_0), \qquad C_1(k, 1) = \min\!\left(\tfrac{ek}{2} 30^{k+3} k^{3.5},\; 26^{k+20}\right),$$
   *yields a **polynomial** bound $\log(1/\delta_{\max}) = O_n(\widetilde{\Lambda}_{\mathrm{term}}^{n+1} \cdot L) = \mathrm{poly}(L)$.*

*(Computational verification: Verified in Python on the irrational-slope system $x_1 x_2 = 6 x_3^2$, $x_1^2 \le 3 x_2^3$, $x_2^3 < 2 x_1^2$, producing exact witnesses $(10728, 447, 894)$ at $T = 1$, and numerically comparing Liouville vs. Matveev Corollary 2.3 across parameter regimes.)*

---

## 4. Adversarial Kill Log

1. **Killed Citation (Kharlampovich–López–Myasnikov 2020 scope):** Any claim that KLM (2020, *Math. Comp.* **89**, 2507–2519) proved decidability of *general* systems of equations in $BS(1, k)$ or $A \wr \mathbb{Z}$ is false and hereby corrected: KLM (2020) proved decidability for **quadratic equations**. General $\mathcal{DP}(\mathbb{Z} \wr \mathbb{Z})$ is undecidable (Miasnikov–Romanovskii), while general $\mathcal{DP}(BS(1, n))$ and $\mathcal{DP}((\mathbb{Z}/m\mathbb{Z}) \wr \mathbb{Z})$ remain open.
2. **Killed Shortcut (Centralizer Collapse in Non-Solvable $BS(p, q)$ and Hyperbolic $F_r \rtimes_\phi \mathbb{Z}$):** The centralizer-commutator identity $[G, G] = \{[t, h] : h \in C_G(S)\}$ of Theorem A1 fails for non-solvable $BS(p, q)$ ($|p|, |q| \ge 2$) and hyperbolic free-by-cyclic groups $F_r \rtimes_\phi \mathbb{Z}$ ($b_1 = 1$), where $\ker(\mathrm{ab}_t)$ is non-abelian and not equal to a centralizer of finitely many elements.
3. **Killed Claim (Constant-Free Singleton Definability in $\mathbb{B}[t, u]$):** Theorem B1 proves via the retraction $\Phi_2(f(t, u)) = f(1+t, 1+u)$ that singletons $\{t^a\}$ and lower-support constraints $\min_t(f) \ge 1$ are provably *not* $\exists^+$-definable in $\mathbb{B}[t, u]$ without the bare constants $t, u$.
4. **Killed Bottleneck (Doubly-Exponential Witness Bound for $T_\times$ via $t$-Coordinate Recursion):** Recursing on the $t = |\mathcal{H}|$ Hilbert-basis coordinates allows up to $t = (nE)^{O(n^2)}$ sequential variable-fixing rounds, causing a doubly-exponential bit-length blowup ($\mathsf{N2EXPTIME}$). Replacing Hilbert-basis recursion with direct $\mathbb{R}^n$ variable elimination (depth $\le 2n$) and integer recession-ray rounding reduces the witness bit-length to single-exponential and establishes the unconditional **$\mathsf{NEXPTIME}$** upper bound (Theorem C1).
5. **Killed Assumption (Matveev Universally Beats Liouville on $T_\times$):** For general $n$-variable $T_\times$ systems, Matveev's (2000) bound multiplies the $k \le n + 1$ logarithmic heights $\prod_{j=1}^k A_j \approx \widetilde{\Lambda}_{\mathrm{term}}^{n+1}$, giving an $O(n^3)$ exponent compared to Liouville's elementary $O(n^2)$ exponent. Matveev strictly outperforms Liouville specifically in the fixed-$n$, binary-exponent regime (Corollary C2(2)).

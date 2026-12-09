# The Measurable-vs-Continuous Cliff, Noncommutative $C^*$-Algebra Sandwiches, and the Nondiscrete Rigid Analytic Frontier

This note establishes three main families of results extending the analytic, operator-algebraic, and non-Archimedean Diophantine decidability frontier:

1. **The Measurable-vs-Continuous Cliff Theorem:** On every nonempty bounded semialgebraic open set $D \subset \mathbb{C}^n$ ($n \ge 1$) and on $\mathbb{C}^n$ itself, relaxing continuity ($C^0$) to bounded Borel measurability $B_b(D, \mathbb{C})$, the commutative von Neumann algebra $L^\infty(D, \mu; \mathbb{C})$, all Borel functions $B(\mathbb{C}^n, \mathbb{C})$, or measurable functions modulo null sets $L^0(D, \mu; \mathbb{C})$ collapses the Diophantine problem $\mathrm{H10}(R; z_1, \dots, z_n)$ completely back to **decidability**. Moreover, every instance $S'_G$ of the topological sandwich family on the unit ball $D_1 \subset \mathbb{C}^2$ admits a piecewise-holomorphic bounded Borel solution (hence an $L^\infty(D_1, \mu; \mathbb{C})$-solution), making the continuity gap $\Pi^0_1$-hard.
2. **Noncommutative $C^*$-Algebra and Operator-Algebra Sandwich Theorems:** Extending the commutative Banach/Gelfand sandwich theorem to matrix algebras $M_k(R)$, noncommutative unital $\mathbb{Q}$-algebras admitting a homomorphism to $C(T, \mathbb{C})$ with commuting lifts (covering multivariable Toeplitz $C^*$-algebras $\mathcal{T}(B_n)$ for $n \ge 3$, tensor-product Toeplitz algebras $\mathcal{T}^{\otimes k}$ for $k \ge 4$, and full group $C^*$-algebras $C^*(\Gamma)$), and—via a centralizer-compression theorem—to **simple** reduced group $C^*$-algebras such as $C^*_r(\mathbb{Z}^4 * \mathbb{Z}/2\mathbb{Z})$ and $C^*_r(\mathbb{Z}^4 * F_2)$ that admit no nonzero commutative quotients at all.
3. **The Non-Archimedean Rigid Analytic Frontier (Nondiscrete Norms and Open-vs-Closed Polydisc Duality):** A sharp obstruction showing that power-root unit-ball definitions $y^\ell = 1 + \pi x^\ell$ fail over every nondiscrete complete non-Archimedean field (and define an unbounded set over $\mathbb{C}_p$); a universal **degree-$2$ unit-ball duality** showing that the single equation $(1 - z_1 f) u = 1$ existentially defines the *open* unit ball in the Tate algebra $L\langle z_1, \dots, z_m\rangle$ and the *closed* unit ball in the bounded open-polydisc algebra $\mathcal{O}_b(D^\circ_m)$ over *every* complete non-Archimedean field $L$ (discrete or nondiscrete, in all characteristics, including $\mathbb{C}_p$); and a sharp finite/infinite-dimensional dichotomy for quasi-compact reduced rigid analytic spaces over non-Archimedean local fields.

Every major statement is tagged `PROVED` (self-contained), `PROVED-MOD-CITED` (self-contained modulo explicitly named published or companion-paper theorems), or `OPEN`.

---

## 1. The Measurable-vs-Continuous Cliff Theorem

Throughout this section, $\mathbb{R}_{\mathrm{alg}}$ denotes the real closed field of real algebraic numbers, $\mu$ denotes Lebesgue measure on $\mathbb{R}^d$ (identifying $\mathbb{C}^n \cong \mathbb{R}^{2n}$), and a *semialgebraic set* (resp. *semialgebraic function*) means one defined by a quantifier-free formula over $\mathbb{R}_{\mathrm{alg}}$ (equivalently, computable from rational parameters via real algebraic coordinates).

### Lemma 1.1 (Semialgebraic Measure-Zero Equivalence) `[PROVED-MOD-CITED]`
Let $B \subseteq \mathbb{R}^d$ ($d \ge 1$) be a semialgebraic set. The following are equivalent:
1. $\mu(B) = 0$;
2. $\operatorname{int}(B) = \emptyset$;
3. $\dim(B) \le d - 1$ (semialgebraic dimension);
4. $\operatorname{int}(\overline{B}) = \emptyset$ (i.e., $B$ is nowhere dense in $\mathbb{R}^d$).

**Proof.**
$(1) \Rightarrow (2)$: Every nonempty open subset of $\mathbb{R}^d$ contains a nonempty open ball, which has strictly positive Lebesgue measure.

$(2) \Rightarrow (3)$: By cylindrical algebraic decomposition / semialgebraic cell decomposition (Bochnak–Coste–Roy, *Real Algebraic Geometry*, Theorem 2.3.1), $B$ is a finite union of semialgebraic cells, and $\dim(B)$ is the maximum dimension of a cell. A $d$-dimensional cell in $\mathbb{R}^d$ is a nonempty open set, so $\operatorname{int}(B) = \emptyset$ forces $\dim(B) \le d - 1$.

$(3) \Rightarrow (4)$: By Bochnak–Coste–Roy, Proposition 2.8.13, $\dim(\overline{B}) = \dim(B) \le d - 1$, so $\overline{B}$ cannot contain a nonempty open ball; hence $\operatorname{int}(\overline{B}) = \emptyset$.

$(4) \Rightarrow (2)$: Immediate from $B \subseteq \overline{B}$.

$(3) \Rightarrow (1)$: Since $\dim(\overline{B}^{\mathrm{Zar}}) = \dim(B) \le d - 1$ (Bochnak–Coste–Roy, Proposition 2.8.2), $B$ is contained in the zero locus $Z(q) = \{x \in \mathbb{R}^d : q(x) = 0\}$ of a nonzero polynomial $q \in \mathbb{R}[x_1, \dots, x_d]$. We show $\mu_d(Z(q)) = 0$ by induction on $d$. For $d = 1$, $Z(q)$ is finite, so $\mu_1(Z(q)) = 0$. For $d \ge 2$, write $q(x', x_d) = \sum_{j=0}^N a_j(x') x_d^j$ with $a_N \not\equiv 0$ in $\mathbb{R}[x_1, \dots, x_{d-1}]$. By induction, $\mu_{d-1}(Z(a_N)) = 0$. For every $x' \notin Z(a_N)$, the slice $\{x_d \in \mathbb{R} : q(x', x_d) = 0\}$ is finite, hence of $\mu_1$-measure $0$. Since $Z(q)$ is closed (hence Borel), Fubini's theorem gives $\mu_d(Z(q)) = 0$, whence $\mu(B) = 0$. $\blacksquare$

### Lemma 1.2 (Piecewise-Continuous Semialgebraic Selection) `[PROVED-MOD-CITED]`
Let $S \subseteq \mathbb{R}^n$ and $Z \subseteq S \times \mathbb{R}^m$ be semialgebraic sets such that the coordinate projection $\pi \colon Z \to S$ is surjective. Then there exists a semialgebraic map $u \colon S \to \mathbb{R}^m$ such that:
1. $(x, u(x)) \in Z$ for every $x \in S$;
2. there is a finite partition $S = \bigsqcup_{i=1}^k C_i$ into semialgebraic cells $C_i$ (each locally closed in $\mathbb{R}^n$, hence Borel) such that $u|_{C_i}$ is continuous for every $i$.

In particular, $u$ is **Borel-measurable**.

**Proof.** We induct on $m \ge 1$. For $m = 1$, apply cylindrical algebraic decomposition (Bochnak–Coste–Roy, Theorem 2.3.1) to $Z \subseteq \mathbb{R}^n \times \mathbb{R}$ and $S \subseteq \mathbb{R}^n$. This yields a finite partition $S = \bigsqcup_{i=1}^k C_i$ into semialgebraic cells (each locally closed in $\mathbb{R}^n$, hence Borel) such that over each cell $C_i$, there exist continuous semialgebraic functions $\xi_{i,1} < \dots < \xi_{i, s_i}$ on $C_i$ (possibly $s_i = 0$) with the property that for every $x \in C_i$, the fibre $Z_x = \{t \in \mathbb{R} : (x, t) \in Z\}$ is a fixed nonempty union of graphs $\{\xi_{i,j}(x)\}$ and open intervals $(\xi_{i,j}(x), \xi_{i,j+1}(x))$ (with $\xi_{i,0} = -\infty$, $\xi_{i, s_i+1} = +\infty$). Define $u|_{C_i} \colon C_i \to \mathbb{R}$ by choosing:
- $u(x) = \xi_{i,j}(x)$ if $Z_x$ contains the graph of $\xi_{i,j}$;
- otherwise, if $Z_x$ contains $(\xi_{i,j}(x), \xi_{i,j+1}(x))$ with $1 \le j < s_i$, set $u(x) = \frac{1}{2}(\xi_{i,j}(x) + \xi_{i,j+1}(x))$;
- if $Z_x$ contains $(-\infty, \xi_{i,1}(x))$, set $u(x) = \xi_{i,1}(x) - 1$;
- if $Z_x$ contains $(\xi_{i, s_i}(x), +\infty)$, set $u(x) = \xi_{i, s_i}(x) + 1$;
- if $Z_x = \mathbb{R}$, set $u(x) = 0$.

Then $u$ is semialgebraic, $(x, u(x)) \in Z$ for all $x \in S$, and $u|_{C_i}$ is continuous on each $C_i$. For any open $U \subseteq \mathbb{R}$, $(u|_{C_i})^{-1}(U)$ is open in $C_i$, hence of the form $C_i \cap V_i$ for an open $V_i \subseteq \mathbb{R}^n$, hence Borel; thus $u^{-1}(U) = \bigsqcup_{i=1}^k (C_i \cap V_i)$ is Borel.

For $m \ge 2$, let $Z_1 = \{(x, t) \in S \times \mathbb{R} : \exists w \in \mathbb{R}^{m-1},\; (x, t, w) \in Z\}$, which is semialgebraic by Tarski–Seidenberg and projects onto $S$. By the $m = 1$ case, there is a piecewise-continuous semialgebraic section $u_1 \colon S \to \mathbb{R}$ of $Z_1 \to S$. Set $Z' = \{(x, w) \in S \times \mathbb{R}^{m-1} : (x, u_1(x), w) \in Z\}$, which is semialgebraic (since the graph of $u_1$ is semialgebraic) and projects onto $S$. By the induction hypothesis, $Z' \to S$ admits a piecewise-continuous semialgebraic section $(u_2, \dots, u_m) \colon S \to \mathbb{R}^{m-1}$. Taking common refinements of the two finite cell decompositions of $S$ yields a finite cell partition on which $u = (u_1, \dots, u_m)$ is continuous, hence Borel-measurable. $\blacksquare$

---

For a semialgebraic set $S \subseteq \mathbb{R}^d$ (or $X \subseteq \mathbb{C}^n$), denote by:
- $\mathrm{SA}_{\mathrm{pw}}(S, \mathbb{K})$ (for $\mathbb{K} \in \{\mathbb{R}, \mathbb{C}\}$) the ring of piecewise-continuous semialgebraic functions $S \to \mathbb{K}$ (continuous on each piece of some finite partition of $S$ into semialgebraic cells);
- $\mathrm{SA}_{\mathrm{pw}, b}(S, \mathbb{K})$ the subring of bounded functions in $\mathrm{SA}_{\mathrm{pw}}(S, \mathbb{K})$;
- $B(S, \mathbb{K})$ and $B_b(S, \mathbb{K})$ the rings of all Borel-measurable and all bounded Borel-measurable functions $S \to \mathbb{K}$;
- $\ell^\infty(S, \mathbb{K})$ the ring of all bounded functions $S \to \mathbb{K}$;
- $L^\infty(D, \mu; \mathbb{K})$ the commutative von Neumann algebra (for $\mathbb{K} = \mathbb{C}$) or real Banach algebra (for $\mathbb{K} = \mathbb{R}$) of essentially bounded Lebesgue-measurable functions on $D$ modulo $\mu$-a.e. equality;
- $L^0(D, \mu; \mathbb{K})$ the ring of all Lebesgue-measurable functions on $D$ modulo $\mu$-a.e. equality.

### Theorem 1.3 (The Measurable-vs-Continuous Cliff Theorem) `[PROVED-MOD-CITED]`
Let $n \ge 1$.

1. **(Unbounded Borel / Measurable Sandwich)** Let $S \subseteq \mathbb{R}^n$ (resp. $X \subseteq \mathbb{C}^n$) be any nonempty semialgebraic set defined over $\mathbb{R}_{\mathrm{alg}}$. Then for **every** ring $R$ with
   $$\mathrm{SA}_{\mathrm{pw}}(S, \mathbb{R}) \subseteq R \subseteq \mathbb{R}^S \qquad \text{(resp. } \mathrm{SA}_{\mathrm{pw}}(X, \mathbb{C}) \subseteq R \subseteq \mathbb{C}^X\text{)}$$
   — in particular $R = B(S, \mathbb{R})$, $R = B(X, \mathbb{C})$, $R = \mathcal{M}_{\mathrm{Leb}}(X, \mathbb{C})$, and $R = \mathbb{C}^X$ — a finite polynomial system $P(x, u) = 0$ over $\mathbb{Z}[x_1, \dots, x_n]$ (resp. $P(z, u) = 0$ over $\overline{\mathbb{Q}}[z_1, \dots, z_n]$) is solvable in $R$ if and only if
   $$\forall x \in S,\; \exists u \in \mathbb{R}^m,\; P(x, u) = 0 \qquad \text{(resp. } \forall z \in X,\; \exists u \in \mathbb{C}^m,\; P(z, u) = 0\text{)}.$$
   Hence $\mathrm{H10}(R; x_1, \dots, x_n)$ (resp. $\mathrm{H10}(R; z_1, \dots, z_n)$) is **decidable** (and coincides across the entire sandwich). When $X = \mathbb{C}^n$ (or any $\overline{\mathbb{Q}}$-constructible set), the condition is even a first-order sentence in $\mathrm{ACF}_0$.

2. **(Bounded Borel and von Neumann Algebra $L^\infty$ Sandwich)** Let $D \subseteq \mathbb{R}^n$ (resp. $D \subseteq \mathbb{C}^n$) be any nonempty **bounded** semialgebraic open set defined over $\mathbb{R}_{\mathrm{alg}}$. Then for **every** ring $R$ in
   $$\big\{R : \mathrm{SA}_{\mathrm{pw}, b}(D, \mathbb{C}) \subseteq R \subseteq \ell^\infty(D, \mathbb{C})\big\} \;\cup\; \big\{L^\infty(D, \mu; \mathbb{C})\big\}$$
   (and analogously over $\mathbb{R}$), a finite polynomial system $P(z, u) = 0$ over $\overline{\mathbb{Q}}[z_1, \dots, z_n]$ is solvable in $R$ if and only if
   $$\exists M > 0,\; \forall z \in D,\; \exists u \in \mathbb{C}^m,\; \big(\max_{1 \le j \le m} |u_j| \le M \;\wedge\; P(z, u) = 0\big).$$
   In particular, $\mathrm{H10}(L^\infty(D, \mu; \mathbb{C}); z_1, \dots, z_n)$ and $\mathrm{H10}(B_b(D, \mathbb{C}); z_1, \dots, z_n)$ are **decidable** for every $n \ge 1$.

3. **(Unbounded $L^0(D, \mu)$)** Let $D \subseteq \mathbb{C}^n$ (or $D \subseteq \mathbb{R}^n$) be any nonempty semialgebraic open set (bounded or unbounded) defined over $\mathbb{R}_{\mathrm{alg}}$. Then $P(z, u) = 0$ is solvable in $L^0(D, \mu; \mathbb{C})$ if and only if the semialgebraic set $E := \{z \in D : \exists u \in \mathbb{C}^m,\; P(z, u) = 0\}$ is **dense** in $D$, i.e.,
   $$\forall w \in D,\; \forall \varepsilon > 0,\; \exists z \in D,\; \big(|z - w|^2 < \varepsilon^2 \;\wedge\; \exists u \in \mathbb{C}^m,\; P(z, u) = 0\big).$$
   Hence $\mathrm{H10}(L^0(D, \mu; \mathbb{C}); z_1, \dots, z_n)$ is **decidable** for every $n \ge 1$.

4. **(The Continuity Cliff on Every Open Ball in $\mathbb{C}^n$, $n \ge 2$)** On the open unit ball $D_1 = \{z \in \mathbb{C}^n : |z| < 1\}$ ($n \ge 2$),
   $$\mathrm{H10}(\mathcal{O}(D_1); z) \subseteq \mathrm{H10}(C(D_1, \mathbb{C}); z) \subsetneq \mathrm{H10}(L^\infty(D_1, \mu; \mathbb{C}); z) = \mathrm{H10}(B_b(D_1, \mathbb{C}); z) \subsetneq \mathrm{H10}(B(D_1, \mathbb{C}); z) \subsetneq \mathrm{H10}(L^0(D_1, \mu; \mathbb{C}); z),$$
   where $\mathrm{H10}(R; z_1, \dots, z_n)$ is **undecidable ($\Sigma^0_1$-hard)** for every ring $\mathbb{Q}[z_1, \dots, z_n] \subseteq R \subseteq C(D_1, \mathbb{C})$ (including $\mathcal{O}(D_1)$, $H^\infty(D_1)$, $A(D_1)$, $C^\infty(D_1)$, and $C(D_1, \mathbb{C})$), yet **decidable** for $L^\infty(D_1, \mu; \mathbb{C})$, $B_b(D_1, \mathbb{C})$, $B(D_1, \mathbb{C})$, and $L^0(D_1, \mu; \mathbb{C})$.

**Proof.** By separating real and imaginary parts ($z_k = x_k + i y_k$, $u_j = a_j + i b_j$), every complex polynomial system over $\overline{\mathbb{Q}}[z_1, \dots, z_n]$ translates computably into a real polynomial system over $\mathbb{R}_{\mathrm{alg}}[x_1, y_1, \dots, x_n, y_n]$ in $2m$ real unknowns, and measurability/boundedness holds iff it holds for real and imaginary parts. Thus it suffices to prove (1)–(3) in the real case over $S, D \subseteq \mathbb{R}^d$.

(1) If $P(x, u) = 0$ has a solution $u \in (\mathbb{R}^S)^m$, then pointwise evaluation gives $\forall x \in S\; \exists u \in \mathbb{R}^m\; P(x, u) = 0$. Conversely, if $\forall x \in S\; \exists u \in \mathbb{R}^m\; P(x, u) = 0$, then $Z = \{(x, u) \in S \times \mathbb{R}^m : P(x, u) = 0\}$ is semialgebraic and projects onto $S$. Lemma 1.2 yields a section $u \in \mathrm{SA}_{\mathrm{pw}}(S, \mathbb{R})^m \subseteq R^m$ solving $P(x, u) = 0$. The condition $\forall x \in S\; \exists u \in \mathbb{R}^m\; P(x, u) = 0$ is a first-order sentence in $\mathrm{RCF} = \mathrm{Th}(\mathbb{R}; +, \cdot, <, 0, 1)$, which is decidable by Tarski's theorem (and in $\mathrm{ACF}_0$ when $X \subseteq \mathbb{C}^n$ is $\overline{\mathbb{Q}}$-constructible).

(2) Since $D$ is bounded, the coordinate functions $x_1, \dots, x_d$ lie in $\mathrm{SA}_{\mathrm{pw}, b}(D, \mathbb{R})$ and in $L^\infty(D, \mu; \mathbb{R})$. Let
$$E_M := \{x \in D : \exists u \in [-M, M]^m,\; P(x, u) = 0\}.$$
First observe that $E_M$ is **closed in $D$**: if $x_k \in E_M$ converges to $x \in D$, choose $u^{(k)} \in [-M, M]^m$ with $P(x_k, u^{(k)}) = 0$; by compactness of $[-M, M]^m$, a subsequence $u^{(k_j)}$ converges to some $u \in [-M, M]^m$, and continuity of $P$ gives $P(x, u) = 0$, so $x \in E_M$.

- If $P(x, u) = 0$ has a solution $[u] \in L^\infty(D, \mu; \mathbb{R})^m$, choose measurable representatives $u_1, \dots, u_m$ and set $M = \max_j \|u_j\|_\infty + 1$. Then there is a $\mu$-null set $N \subset D$ such that for all $x \in D \setminus N$, $u(x) \in [-M, M]^m$ and $P(x, u(x)) = 0$; hence $D \setminus N \subseteq E_M$. Every nonempty open ball $B \subseteq D$ has $\mu(B) > 0$, so $B \cap (D \setminus N) \neq \emptyset$, whence $E_M$ is dense in $D$. Because $E_M$ is closed in $D$, we conclude $E_M = D$.
- If $P(x, u) = 0$ has a solution $u \in \ell^\infty(D, \mathbb{R})^m$, set $M = \max_j \sup_{x \in D} |u_j(x)|$; then immediately $E_M = D$.
- Conversely, suppose there exists $M > 0$ with $E_M = D$. Since $D$ and $P$ are defined over $\mathbb{R}_{\mathrm{alg}}$ and $\mathrm{RCF}$ is real closed, there exists $M_0 \in \mathbb{R}_{\mathrm{alg}} \cap (0, \infty)$ with $E_{M_0} = D$. Then $Z_{M_0} = \{(x, u) \in D \times [-M_0, M_0]^m : P(x, u) = 0\}$ is semialgebraic and projects onto $D$. By Lemma 1.2, $Z_{M_0} \to D$ admits a section $u \in \mathrm{SA}_{\mathrm{pw}, b}(D, \mathbb{R})^m$ (bounded by $M_0$ everywhere on $D$). This solves $P(x, u) = 0$ in every ring $R$ with $\mathrm{SA}_{\mathrm{pw}, b}(D, \mathbb{R}) \subseteq R \subseteq \ell^\infty(D, \mathbb{R})$, and its equivalence class $[u]$ solves $P(x, u) = 0$ in $L^\infty(D, \mu; \mathbb{R})$.

Finally, $\exists M > 0\; \forall x \in D\; \exists u \in [-M, M]^m\; P(x, u) = 0$ is a first-order sentence in $\mathrm{RCF}$, hence decidable.

(3) Let $E = \{x \in D : \exists u \in \mathbb{R}^m,\; P(x, u) = 0\}$, which is semialgebraic by Tarski–Seidenberg, hence Borel.
- If $[u] \in L^0(D, \mu; \mathbb{R})^m$ solves $P(x, u) = 0$, then $D \setminus E$ is contained in a $\mu$-null set, so $\mu(D \setminus E) = 0$. Since $D$ is open, every nonempty open ball in $D$ meets $E$, so $E$ is dense in $D$.
- Conversely, if $E$ is dense in $D$, then since $D$ is open, $\operatorname{int}(D \setminus E) = \emptyset$. Because $D \setminus E$ is semialgebraic, Lemma 1.1 implies $\mu(D \setminus E) = 0$. Applying Lemma 1.2 to $Z = \{(x, u) \in E \times \mathbb{R}^m : P(x, u) = 0\} \twoheadrightarrow E$ gives a Borel-measurable section $u \colon E \to \mathbb{R}^m$; extending $u$ by $0$ on the null Borel set $D \setminus E$ produces a Borel-measurable (hence Lebesgue-measurable) function whose class $[u] \in L^0(D, \mu; \mathbb{R})^m$ satisfies $P(x, u) = 0$ $\mu$-a.e. on $D$.

Density of $E$ in $D$ is a first-order sentence in $\mathrm{RCF}$, hence decidable.

(4) Undecidability ($\Sigma^0_1$-hardness) for $\mathbb{Q}[z] \subseteq R \subseteq C(D_1, \mathbb{C})$ is companion-paper Corollary `D:c:examples(i)`, while decidability for $L^\infty(D_1, \mu; \mathbb{C})$, $B_b(D_1, \mathbb{C})$, $B(D_1, \mathbb{C})$, and $L^0(D_1, \mu; \mathbb{C})$ follows from (1)–(3). The three strict inclusions are witnessed explicitly by:
- $u^2 = z_1$: solvable in $B_b(D_1, \mathbb{C})$ (via the principal branch of $\sqrt{z_1}$, bounded by $1$), hence in $L^\infty(D_1, \mu; \mathbb{C})$, but unsolvable in $C(D_1, \mathbb{C})$;
- $(z_1 - 1) u = 1$: solvable in $\mathcal{O}(D_1) \subseteq B(D_1, \mathbb{C})$ (since $z_1 \neq 1$ on $D_1$), but unsolvable in $L^\infty(D_1, \mu; \mathbb{C})$ (since $|z_1 - 1|^{-1}$ is unbounded on $D_1$);
- $z_1 u = 1$: solvable in $L^0(D_1, \mu; \mathbb{C})$ (since $\{z_1 = 0\}$ has measure $0$), but unsolvable in $B(D_1, \mathbb{C})$ (fails at $z_1 = 0$). $\blacksquare$

> **Remark 1.4 (Arbitrary Bounded Semialgebraic Constants and the $4$-Torus $L^\infty(\mathbb{T}^4, \mu_{\mathrm{Haar}})$).** The proof of Theorem 1.3(2)–(3) extends verbatim to any finite tuple of bounded semialgebraic functions $f_1, \dots, f_k \in L^\infty(D, \mu; \mathbb{C})$ (even discontinuous ones, on bounded or unbounded semialgebraic open $D \subseteq \mathbb{R}^d$): the set $E_M = \{x \in D : \exists u,\; |u| \le M \wedge P(f(x), u) = 0\}$ is still semialgebraic, so by Lemma 1.1, $\mu(D \setminus E_M) = 0 \iff E_M$ is dense in $D$, which is first-order in $\mathrm{RCF}$. In particular, via rational stereographic parametrization $t_k \in \mathbb{R} \mapsto \frac{1 - t_k^2 + 2 i t_k}{1 + t_k^2} \in S^1$, the commutative von Neumann algebra $L^\infty(\mathbb{T}^4, \mu_{\mathrm{Haar}}; \mathbb{C})$ of the $4$-torus has **decidable** $\mathrm{H10}(L^\infty(\mathbb{T}^4, \mu_{\mathrm{Haar}}; \mathbb{C}); z_1, z_2, z_3, z_4)$, in sharp contrast with $C(\mathbb{T}^4, \mathbb{C}) \cong C^*(\mathbb{Z}^4)$ (companion-paper Corollary `D:c:banach(2)`).

### Theorem 1.5 (Universal Bounded-Borel Solvability of the Sandwich Family and the Continuity Gap) `[PROVED-MOD-CITED]`
Let $G \mapsto S'_G$ be the computable reduction of companion-paper Theorem `D:t:sandwichB` for the open unit ball $D_1 \subset \mathbb{C}^2$ (so $S'_G$ is a finite system over $\mathbb{Z}[z_1, z_2]$). Then:
1. $S'_G$ is solvable in $C(D_1, \mathbb{C})$ (equivalently in $\mathcal{O}(D_1)$, $H^\infty(D_1)$, or $\mathbb{Q}[z_1, z_2]$) **if and only if** $G \in \mathrm{H10}(\mathbb{Z})$;
2. **every** $S'_G$ (even for unsolvable $G$) is solvable in $B_b(D_1, \mathbb{C})$ and in $L^\infty(D_1, \mu; \mathbb{C})$—in fact, by a piecewise-holomorphic function on a finite partition of $D_1$ into differences of open balls;
3. the **continuity gap** $\mathrm{H10}(L^\infty(D_1, \mu; \mathbb{C}); z_1, z_2) \setminus \mathrm{H10}(C(D_1, \mathbb{C}); z_1, z_2)$ (and likewise with $\mathcal{O}(D_1)$ or $H^\infty(D_1)$ in place of $C(D_1, \mathbb{C})$) is **$\Pi^0_1$-hard** (and $\mathrm{H10}(L^\infty(D_1, \mu; \mathbb{C}); z_1, z_2) \setminus \mathrm{H10}(\mathbb{Q}[z_1, z_2]; z_1, z_2)$ is **$\Pi^0_1$-complete**).

**Proof.**
(1) This is companion-paper Theorem `D:t:sandwichB` and Remark `D:r:sandwich(2)`.

(2) Recall from companion-paper Section `D:ss:sandwich` that $W_G = \Sigma \setminus D \subset \mathcal{A} = E^m$ is a smooth affine surface, $A = (\Gamma_0 \setminus \{o_0\}) \cup (\Gamma_{0'} \setminus \{o_{0'}\})$ is a reduced nodal curve with ideal generated by $\ell_1, \dots, \ell_t \in \mathbb{Q}[W_G]$, $f \colon A \to \widehat{C}$ is given on both branches by $t \mapsto \iota(t - Q_1)$ (where $\iota(x, y) = (x, y, 1)$ on $E \setminus \{O\}$ and $o_0 = j_0(Q_1)$, $o_{0'} = j_{0'}(Q_1)$), and $\pi' \colon W_G \to \mathbb{A}^2_{\mathbb{Q}}$ is a finite flat morphism with free basis $e_1, \dots, e_b$.

Consider the global regular morphism $\psi \colon W_G \to E$ defined by
$$\psi(w) := \mathrm{pr}_0(w) + \mathrm{pr}_{0'}(w) - Q_1.$$
On $\Gamma_0 \setminus \{o_0\}$, $\psi(j_0(t)) = t + O - Q_1 = t - Q_1 \neq O$ (since $t \neq Q_1$), and on $\Gamma_{0'} \setminus \{o_{0'}\}$, $\psi(j_{0'}(t)) = O + t - Q_1 = t - Q_1 \neq O$. Hence $A \cap \psi^{-1}(O) = \emptyset$, so $U_A := W_G \setminus \psi^{-1}(O)$ is a Zariski-open neighborhood of $A$ in $W_G$, and $F_{\mathrm{loc}} := \iota \circ \psi \colon U_A \to \widehat{C}$ is a regular morphism extending $f$ on all of $A$.

Now fix any point $z_0 \in \overline{D_1}$. Since $\pi' \colon W_G \to \mathbb{A}^2$ is finite flat of degree $b$, the analytic base change splits as
$$R_{z_0}^{\mathrm{an}} := \mathcal{O}_{\mathbb{C}^2, z_0}^{\mathrm{an}} \otimes_{\mathbb{Q}[y]} \mathbb{Q}[W_G] \;\cong\; \prod_{w \in \pi'^{-1}(z_0)} \mathcal{O}_{W_G, w}^{\mathrm{an}}.$$
We solve the lifted system $\hat{S}_G$ independently in each factor $\mathcal{O}_{W_G, w}^{\mathrm{an}}$:
- If $w \notin A$, then $\ell_1, \dots, \ell_t$ do not all vanish at $w$, so $\sum_l \ell_l h_l = 1$ for some $h_l \in \mathcal{O}_{W_G, w}^{\mathrm{an}}$; setting $(X, Y, Z) = (0, 1, 1)$, $(U, V, W) = (0, 1, 0)$, and $P_{\bullet, l} = (\bullet - \tilde{f}_\bullet) h_l$ solves $\hat{S}_G$ in $\mathcal{O}_{W_G, w}^{\mathrm{an}}$.
- If $w \in A$, then $w \in U_A$, so $F_{\mathrm{loc}} = (X, Y, Z) \in (\mathcal{O}_{W_G, w}^{\mathrm{an}})^3$ satisfies the cubic equation with $Z = 1$ (so $(U, V, W) = (0, 0, 1)$ gives $U X + V Y + W Z = 1$). Since $F_{\mathrm{loc}}|_A = f = \tilde{f}|_A$ and $\ell_1, \dots, \ell_t$ generate the ideal of the reduced curve $A$ in $\mathbb{Q}[W_G]$ (hence in $\mathcal{O}_{W_G, w}^{\mathrm{an}}$), we have $F_{\mathrm{loc}, \bullet} - \tilde{f}_\bullet = \sum_l \ell_l P_{\bullet, l}$ for some $P_{\bullet, l} \in \mathcal{O}_{W_G, w}^{\mathrm{an}}$.

Thus $\hat{S}_G$ has a solution in $R_{z_0}^{\mathrm{an}}$, which means $S'_G$ has a holomorphic (hence bounded continuous) solution $u^{(z_0)}$ on some open ball $B(z_0, 2\varepsilon_{z_0}) \subset \mathbb{C}^2$, bounded on $B(z_0, \varepsilon_{z_0})$. By compactness of $\overline{D_1}$, finitely many balls $B_k = B(z_k, \varepsilon_{z_k})$ ($1 \le k \le N$) cover $\overline{D_1}$. Setting $E_k := (D_1 \cap B_k) \setminus \bigcup_{j < k} B_j$ gives a finite Borel partition $D_1 = \bigsqcup_{k=1}^N E_k$, and defining $u(z) := u^{(z_k)}(z)$ for $z \in E_k$ yields a bounded Borel-measurable (piecewise-holomorphic) solution of $S'_G$ on $D_1$, hence a solution in $B_b(D_1, \mathbb{C})$ and in $L^\infty(D_1, \mu; \mathbb{C})$.

(3) By (1)–(2), $G \notin \mathrm{H10}(\mathbb{Z}) \iff S'_G \in \mathrm{H10}(L^\infty(D_1, \mu; \mathbb{C}); z_1, z_2) \setminus \mathrm{H10}(C(D_1, \mathbb{C}); z_1, z_2)$, giving $\Pi^0_1$-hardness (since $\overline{\mathrm{H10}(\mathbb{Z})}$ is $\Pi^0_1$-complete). For $\mathbb{Q}[z_1, z_2]$, $\mathrm{H10}(\mathbb{Q}[z_1, z_2]; z_1, z_2)$ is $\Sigma^0_1$-complete and $\mathrm{H10}(L^\infty(D_1, \mu; \mathbb{C}); z_1, z_2)$ is computable by Theorem 1.3(2), so their difference lies in $\Pi^0_1$ and is therefore $\Pi^0_1$-complete. $\blacksquare$

> **Remark 1.6 (The Gelfand Spectrum Paradox for Commutative $C^*$-Algebras).** The commutative von Neumann algebra $L^\infty(D_1, \mu; \mathbb{C})$ is a unital $C^*$-algebra, hence isometrically $*$-isomorphic to $C(X_{D_1}, \mathbb{C})$, where $X_{D_1} = \Delta(L^\infty(D_1, \mu; \mathbb{C}))$ is its Gelfand spectrum. Although $C(\overline{D_1}, \mathbb{C}) \hookrightarrow L^\infty(D_1, \mu; \mathbb{C}) \cong C(X_{D_1}, \mathbb{C})$ is an isometric $*$-embedding carrying $(z_1, z_2)$ to $(z_1, z_2)$, $\mathrm{H10}(C(\overline{D_1}, \mathbb{C}); z_1, z_2)$ is $\Sigma^0_1$-hard while $\mathrm{H10}(C(X_{D_1}, \mathbb{C}); z_1, z_2)$ is decidable. There is no contradiction with companion-paper Corollary `D:c:banach(1)`: the spectrum $X_{D_1}$ of a von Neumann algebra is hyperstonean (extremally disconnected, hence totally disconnected), so no topological arc—much less a $4$-ball $B^4$—embeds into $X_{D_1}$, and the Gelfand transform $(\Gamma z_1, \Gamma z_2) \colon X_{D_1} \to \overline{D_1}$ admits no continuous local section over any nonempty open subset of $\mathbb{C}^2$.

---

## 2. Noncommutative $C^*$-Algebra and Operator-Algebra Sandwich Theorems

For a (not necessarily commutative) unital ring $B$ and a finite tuple $\mathbf{c} = (c_1, \dots, c_r)$ in $B$, let $\mathrm{Eq}(B; \mathbf{c})$ denote the decision problem for solvability in $B$ of finite systems of noncommutative polynomial equations $P_1(X_1, \dots, X_n) = \dots = P_m(X_1, \dots, X_n) = 0$ with $P_j \in \mathbb{Z}\langle c_1, \dots, c_r, X_1, \dots, X_n \rangle$.

### Theorem 2.1 (Matrix-Algebra Transfer) `[PROVED]`
Let $R$ be any commutative unital ring, let $k \ge 1$, and let $g_1, \dots, g_r \in R$. Let $E_{11} \in M_k(R)$ be the $(1, 1)$ matrix unit and $S = \sum_{i=1}^{k-1} E_{i, i+1} + E_{k, 1} \in M_k(R)$ the cyclic shift matrix. Then
$$\mathrm{H10}(R; g_1, \dots, g_r) \le_{\mathrm{m}} \mathrm{Eq}\big(M_k(R); E_{11}, S, g_1 I_k, \dots, g_r I_k\big).$$
In particular, for every commutative unital $C^*$-algebra $\mathcal{A} = C(X, \mathbb{C})$ with $B^4 \hookrightarrow X$ and every $k \ge 1$, there exist $g_1, g_2 \in \mathcal{A}$ such that $\mathrm{Eq}(M_k(\mathcal{A}); E_{11}, S, g_1 I_k, g_2 I_k)$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.** For all $1 \le i, j \le k$, one verifies directly that $S^{k - i + 1} E_{11} S^{j - 1} = E_{i, j}$. Hence a matrix $X \in M_k(R)$ commutes with both $E_{11}$ and $S$ if and only if $X$ commutes with every $E_{ij}$ ($1 \le i, j \le k$). If $X E_{ij} = E_{ij} X$ for all $i, j$, then comparing $(q, p)$-entries of $X E_{pp} = E_{pp} X$ gives $X_{q, p} = 0$ for $q \neq p$, and comparing $(i, j)$-entries of $X E_{ij} = E_{ij} X$ gives $X_{i, i} = X_{j, j}$; hence $X = r I_k$ for a unique $r \in R$. Conversely, every scalar matrix $r I_k$ commutes with $E_{11}$ and $S$.

Given a finite commutative polynomial system $P_1(x_1, \dots, x_n) = \dots = P_m(x_1, \dots, x_n) = 0$ over $\mathbb{Z}[g_1, \dots, g_r]$, form the noncommutative system in unknowns $X_1, \dots, X_n$:
$$P_j(X_1, \dots, X_n) = 0 \;\;(1 \le j \le m), \qquad X_t E_{11} - E_{11} X_t = 0, \qquad X_t S - S X_t = 0 \;\;(1 \le t \le n),$$
with $g_s$ replaced by $g_s I_k$. Its solutions in $M_k(R)$ are precisely $(r_1 I_k, \dots, r_n I_k)$ where $(r_1, \dots, r_n) \in R^n$ solves $P = 0$. The $C^*$-algebra consequence follows from companion-paper Corollary `D:c:banach(1)`. $\blacksquare$

### Theorem 2.2 (Noncommutative Sandwich Theorem) `[PROVED-MOD-CITED]`
Let $\mathcal{B}$ be a (possibly noncommutative) unital $\mathbb{Q}$-algebra, let $g_1, g_2 \in \mathcal{B}$ be two **commuting** elements ($g_1 g_2 = g_2 g_1$), let $T$ be a topological space, and let $\chi \colon \mathcal{B} \to C(T, \mathbb{C})$ be a unital ring homomorphism. Suppose $\gamma = (\chi(g_1), \chi(g_2)) \colon T \to \mathbb{C}^2$ admits a continuous section $\sigma$ over a nonempty open subset $U \subseteq \mathbb{C}^2$. Then there is a computable family $G \mapsto S'_G$ of finite systems over $\mathbb{Z}\langle g_1, g_2 \rangle$ (requiring no commutator equations) such that $S'_G$ is solvable in $\mathcal{B}$ if and only if $G \in \mathrm{H10}(\mathbb{Z})$. In particular, $\mathrm{Eq}(\mathcal{B}; g_1, g_2)$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.** Take the computable family $G \mapsto S'_G$ produced by companion-paper Theorem `D:t:sandwichB` for the commutative ring $C(T, \mathbb{C})$ with constants $(\chi(g_1), \chi(g_2))$ and section $\sigma$, fixing an arbitrary ordering of factors in each monomial to view $S'_G$ as a system over $\mathbb{Z}\langle g_1, g_2 \rangle$.
- ($\Rightarrow$) If $G \in \mathrm{H10}(\mathbb{Z})$, then by the forward direction of Theorem `D:t:sandwichB`, $S'_G$ admits a solution $u \in \mathbb{Q}[y_1, y_2]^M$. Since $g_1 g_2 = g_2 g_1$ and $\mathcal{B}$ is a unital $\mathbb{Q}$-algebra, there is a unique unital $\mathbb{Q}$-algebra homomorphism $\mathrm{ev}_g \colon \mathbb{Q}[y_1, y_2] \to \mathcal{B}$ sending $y_k \mapsto g_k$; then $\mathrm{ev}_g(u) \in \mathcal{B}^M$ solves $S'_G$ in $\mathcal{B}$.
- ($\Leftarrow$) If $u \in \mathcal{B}^M$ solves $S'_G$ in $\mathcal{B}$, then since $\chi \colon \mathcal{B} \to C(T, \mathbb{C})$ is a unital ring homomorphism into a *commutative* ring, $\chi(u) \in C(T, \mathbb{C})^M$ solves $S'_G$ in $C(T, \mathbb{C})$ with constants $(\chi(g_1), \chi(g_2))$. By the backward direction of Theorem `D:t:sandwichB` applied to $C(T, \mathbb{C})$, $G \in \mathrm{H10}(\mathbb{Z})$. $\blacksquare$

### Corollary 2.3 (Toeplitz Algebras and Noncommutative Full Group $C^*$-Algebras) `[PROVED-MOD-CITED]`
In each of the following noncommutative unital $C^*$-algebras $\mathcal{B}$, $\mathrm{Eq}(\mathcal{B}; g_1, g_2)$ is **undecidable ($\Sigma^0_1$-hard)**:
1. **(Multivariable ball Toeplitz algebras)** For every $n \ge 3$, let $\mathcal{T}(B_n)$ be the Toeplitz $C^*$-algebra on the Hardy space $H^2(S^{2n-1})$ or the Bergman space $L^2_a(B_n)$ of the open unit ball $B_n \subset \mathbb{C}^n$, with $g_1 = T_{z_1}$ and $g_2 = T_{z_2}$.
2. **(Tensor-product Toeplitz algebras)** For every $k \ge 4$, let $\mathcal{T}^{\otimes k}$ be the $k$-fold spatial tensor product of the classical Toeplitz algebra $\mathcal{T}$ with commuting shifts $S_j = 1 \otimes \dots \otimes S \otimes \dots \otimes 1$, and set $g_1 = S_1 + 2 S_2$, $g_2 = S_3 + 2 S_4$.
3. **(Noncommutative full group $C^*$-algebras)** Let $\Gamma$ be any discrete group containing four **mutually commuting** elements $a_1, a_2, a_3, a_4 \in \Gamma$ whose images in the abelianization $\Gamma^{\mathrm{ab}} = \Gamma / [\Gamma, \Gamma]$ are $\mathbb{Z}$-linearly independent (for example, any semidirect product $N \rtimes \mathbb{Z}^4$, or any right-angled Artin group whose defining graph contains a $K_4$ clique). Set $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4} \in \mathbb{Q}[\Gamma]$. Then for every ring $R$ with $\mathbb{Q}[\Gamma] \subseteq R \subseteq C^*(\Gamma)$ (including $\mathbb{Q}[\Gamma]$, $\ell^1(\Gamma)$, and $C^*(\Gamma)$), $\mathrm{Eq}(R; g_1, g_2)$ is undecidable and $\Sigma^0_1$-hard.

**Proof.**
(1) Since $z_1, z_2$ are holomorphic on $B_n$, $T_{z_1} T_{z_2} = T_{z_1 z_2} = T_{z_2} T_{z_1}$ commute in $\mathcal{T}(B_n)$. By the Coburn–Venugopalkrishna exact sequence $0 \to \mathcal{K} \to \mathcal{T}(B_n) \xrightarrow{\chi} C(S^{2n-1}, \mathbb{C}) \to 0$, we have $\chi(T_{z_j}) = z_j|_{S^{2n-1}}$. For $n \ge 3$, the map $(z_1, z_2) \colon S^{2n-1} \to \mathbb{C}^2$ admits the continuous section $\sigma(z_1, z_2) = \big(z_1, z_2, \sqrt{1 - |z_1|^2 - |z_2|^2}, 0, \dots, 0\big)$ over the open unit ball $D_1 \subset \mathbb{C}^2$. Apply Theorem 2.2.

(2) The shifts $S_1, \dots, S_k$ mutually commute, so $g_1 g_2 = g_2 g_1$. The symbol quotient $\chi \colon \mathcal{T}^{\otimes k} \twoheadrightarrow C(\mathbb{T}^k, \mathbb{C})$ sends $S_j \mapsto z_j$, so $(\chi(g_1), \chi(g_2)) = (z_1 + 2 z_2, z_3 + 2 z_4)$ admits a continuous local section over a nonempty open subset of $\mathbb{C}^2$ (as in companion-paper Corollary `D:c:banach(2)`). Apply Theorem 2.2.

(3) Since $a_1, a_2, a_3, a_4$ mutually commute in $\Gamma$, $g_1$ and $g_2$ commute in $\mathbb{Q}[\Gamma] \subseteq R \subseteq C^*(\Gamma)$. The abelianization map $\Gamma \twoheadrightarrow \Gamma^{\mathrm{ab}}$ induces a surjective $*$-homomorphism $\chi \colon C^*(\Gamma) \twoheadrightarrow C^*(\Gamma^{\mathrm{ab}}) \cong C(\widehat{\Gamma^{\mathrm{ab}}}, \mathbb{C})$ sending $g_1, g_2$ to the Fourier transforms of $\delta_{\bar{a}_1} + 2\delta_{\bar{a}_2}$ and $\delta_{\bar{a}_3} + 2\delta_{\bar{a}_4}$. Since $\bar{a}_1, \dots, \bar{a}_4$ are $\mathbb{Z}$-linearly independent in $\Gamma^{\mathrm{ab}}$, the proof of companion-paper Corollary `D:c:banach(2)` produces a continuous local section of $(\chi(g_1), \chi(g_2))$ over a nonempty open subset of $\mathbb{C}^2$. Apply Theorem 2.2 to $R$. $\blacksquare$

---

We now go **beyond** algebras admitting commutative quotients, and prove undecidability for **simple** noncommutative $C^*$-algebras (which have no nontrivial two-sided ideals and therefore no nonzero homomorphism into any $C(T, \mathbb{C})$).

### Theorem 2.4 (Centralizer Sandwich Theorem for Reduced Group $C^*$-Algebras and Simple $C^*$-Algebras) `[PROVED-MOD-CITED]`
Let $\Gamma$ be a discrete group containing an abelian subgroup $H = \langle a_1, \dots, a_s \rangle$ of torsion-free rank at least $4$ (for instance $H = \langle a_1, a_2, a_3, a_4 \rangle \cong \mathbb{Z}^4$) such that:
$$\text{for every } \gamma \in \Gamma \setminus H, \text{ the } H\text{-conjugacy class } \{h^{-1} \gamma h : h \in H\} \text{ is infinite.}$$
Let $\lambda \colon \Gamma \to \mathcal{U}(\ell^2(\Gamma))$ be the left regular representation. Then:
1. **(Exact centralizer identity)** The relative commutant of $\{\lambda_{a_1}, \dots, \lambda_{a_s}\}$ in $C^*_r(\Gamma)$ is
   $$C^*_r(\Gamma) \cap \{\lambda_{a_1}, \dots, \lambda_{a_s}\}' = C^*_r(H) \cong C(\widehat{H}, \mathbb{C}).$$
   More generally, for every ring $R$ with $\mathbb{Q}[\Gamma] \subseteq R \subseteq C^*_r(\Gamma)$, $R \cap \{\lambda_{a_1}, \dots, \lambda_{a_s}\}' = R \cap C^*_r(H)$.
2. **(Undecidability)** For every ring $R$ with $\mathbb{Q}[\Gamma] \subseteq R \subseteq C^*_r(\Gamma)$ (including $\mathbb{Q}[\Gamma]$, $\ell^1(\Gamma)$, and $C^*_r(\Gamma)$), $\mathrm{Eq}(R; \lambda_{a_1}, \dots, \lambda_{a_s})$ is **undecidable ($\Sigma^0_1$-hard)**.
3. **(Simple $C^*$-algebras)** In particular, for any nontrivial discrete group $\Gamma_0 \neq \{1\}$, the free product $\Gamma = \mathbb{Z}^4 * \Gamma_0$ satisfies the hypothesis with $H = \mathbb{Z}^4$, so $C^*_r(\mathbb{Z}^4 * \Gamma_0)$ is a **simple** unital $C^*$-algebra (with unique tracial state, admitting no nonzero homomorphism to any commutative ring) whose equation problem $\mathrm{Eq}(C^*_r(\mathbb{Z}^4 * \Gamma_0); \lambda_{a_1}, \lambda_{a_2}, \lambda_{a_3}, \lambda_{a_4})$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**
(1) Since $H$ is abelian and generated by $a_1, \dots, a_s$, we clearly have $C^*_r(H) \subseteq C^*_r(\Gamma) \cap \{\lambda_{a_1}, \dots, \lambda_{a_s}\}'$. Conversely, suppose $x \in C^*_r(\Gamma)$ commutes with $\lambda_{a_1}, \dots, \lambda_{a_s}$. Since $\lambda_{a_j^{-1}} = \lambda_{a_j}^{-1}$ also commutes with $x$, we have $x \lambda_h = \lambda_h x$ for all $h \in H$.

Let $\delta_e \in \ell^2(\Gamma)$ be the unit vector at the identity $e \in \Gamma$, and write $x \delta_e = \sum_{\gamma \in \Gamma} c_\gamma \delta_\gamma \in \ell^2(\Gamma)$ (so $\sum_{\gamma \in \Gamma} |c_\gamma|^2 < \infty$). Let $\rho \colon \Gamma \to \mathcal{U}(\ell^2(\Gamma))$ be the right regular representation $(\rho_g f)(t) = f(t g)$, so $\rho_g \delta_\gamma = \delta_{\gamma g^{-1}}$ and $\rho_g$ commutes with every element of $C^*_r(\Gamma)$. For every $h \in H$, since $\lambda_{h^{-1}} \delta_e = \delta_{h^{-1}} = \rho_h \delta_e$, we have
$$x \delta_e = \lambda_h x \lambda_{h^{-1}} \delta_e = \lambda_h x \rho_h \delta_e = \lambda_h \rho_h (x \delta_e) = \sum_{\gamma \in \Gamma} c_\gamma \delta_{h \gamma h^{-1}} = \sum_{\gamma' \in \Gamma} c_{h^{-1} \gamma' h} \delta_{\gamma'}.$$
Comparing coefficients gives $c_{h^{-1} \gamma h} = c_\gamma$ for all $\gamma \in \Gamma$ and $h \in H$. Because $\sum_{\gamma \in \Gamma} |c_\gamma|^2 < \infty$ and every $\gamma \in \Gamma \setminus H$ has an infinite $H$-conjugacy class, we must have $c_\gamma = 0$ for all $\gamma \in \Gamma \setminus H$. Hence $x \delta_e \in \ell^2(H)$.

Now let $E_H \colon C^*_r(\Gamma) \to C^*_r(H)$ be the canonical conditional expectation, obtained by continuous extension of the contractive map $y \mapsto P_{\ell^2(H)} y P_{\ell^2(H)}$ on $\mathbb{C}[\Gamma]$ (which sends $\lambda_\gamma \mapsto \lambda_\gamma$ for $\gamma \in H$ and $\lambda_\gamma \mapsto 0$ for $\gamma \notin H$). Then $(E_H(x)) \delta_e = P_{\ell^2(H)}(x \delta_e) = x \delta_e$. Since $\delta_e$ is separating for $C^*_r(\Gamma)$ (if $y \in C^*_r(\Gamma)$ satisfies $y \delta_e = 0$, then $y \delta_\gamma = y \rho_{\gamma^{-1}} \delta_e = \rho_{\gamma^{-1}} y \delta_e = 0$ for all $\gamma \in \Gamma$, whence $y = 0$), we conclude $x = E_H(x) \in C^*_r(H)$. Intersecting with $R$ gives $R \cap \{\lambda_{a_1}, \dots, \lambda_{a_s}\}' = R \cap C^*_r(H)$.

(2) Set $R_H := R \cap C^*_r(H)$, so $\mathbb{Q}[H] \subseteq R_H \subseteq C^*_r(H) = C^*(H)$ (as $H$ is abelian). Adding the commutator equations $X_t \lambda_{a_j} - \lambda_{a_j} X_t = 0$ ($1 \le j \le s$) to every unknown $X_t$ restricts all unknowns to $R_H$ by (1), giving a computable many-one reduction
$$\mathrm{H10}(R_H; \lambda_{a_1}, \dots, \lambda_{a_s}) \le_{\mathrm{m}} \mathrm{Eq}(R; \lambda_{a_1}, \dots, \lambda_{a_s}).$$
Since $H$ has torsion-free rank $\ge 4$, companion-paper Corollary `D:c:banach(2)` shows that $\mathrm{H10}(R_H; \lambda_{a_1}, \dots, \lambda_{a_s})$ is undecidable and $\Sigma^0_1$-hard.

(3) In $\Gamma = \mathbb{Z}^4 * \Gamma_0$ ($\Gamma_0 \neq \{1\}$), every $\gamma \in \Gamma \setminus \mathbb{Z}^4$ has a reduced normal form containing at least one nontrivial letter from $\Gamma_0$. For any $h \in \mathbb{Z}^4 \setminus \{1\}$, $h^{-1} \gamma h = \gamma$ is impossible by uniqueness of reduced normal forms in a free product; hence $C_{\mathbb{Z}^4}(\gamma) = \{1\}$ and the $\mathbb{Z}^4$-conjugacy class of $\gamma$ is infinite. Simplicity and unique trace of $C^*_r(\mathbb{Z}^4 * \Gamma_0)$ follow from de la Harpe / Powers (as $|\mathbb{Z}^4| = \infty$ and $|\Gamma_0| \ge 2$). $\blacksquare$

> **Open Problem 2.5** `[OPEN]`
> 1. **(Non-commuting lifts in $C^*(F_4)$)** For the free group $F_4 = \langle a_1, a_2, a_3, a_4 \rangle$, the full group $C^*$-algebra $C^*(F_4)$ surjects onto $C(\mathbb{T}^4, \mathbb{C})$, yet no two non-power elements of $F_4$ commute. Is $\mathrm{Eq}(C^*(F_4); u_1, u_2, u_3, u_4)$ undecidable?
> 2. **($\mathrm{II}_1$ factors)** For $\Gamma = \mathbb{Z}^4 * \mathbb{Z}/2\mathbb{Z}$, the relative commutant of $\mathbb{Z}^4$ in the group von Neumann algebra $L(\Gamma) = C^*_r(\Gamma)''$ is $L(\mathbb{Z}^4) \cong L^\infty(\mathbb{T}^4, \mu_{\mathrm{Haar}}; \mathbb{C})$, whose $\mathrm{H10}$ collapses to decidability by Remark 1.4. Is $\mathrm{Eq}(L(\Gamma); \lambda_{a_1}, \dots, \lambda_{a_4})$ decidable or undecidable?

---

## 3. The Non-Archimedean Rigid Analytic Frontier

Let $(L, |\cdot|)$ be a complete non-Archimedean valued field with valuation ring $\mathcal{O}_L = \{c \in L : |c| \le 1\}$, maximal ideal $\mathfrak{m}_L = \{c \in L : |c| < 1\}$, and residue field $\widetilde{L} = \mathcal{O}_L / \mathfrak{m}_L$. For $m \ge 1$, consider the two fundamental non-Archimedean $L$-Banach algebras of analytic functions on the closed and open unit polydiscs:
- the **Tate algebra** (closed unit polydisc):
  $$L\langle z_1, \dots, z_m\rangle := \Big\{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha \in L[[z_1, \dots, z_m]] : |a_\alpha| \to 0 \text{ as } |\alpha| \to \infty\Big\}, \qquad \|f\| := \sup_{\alpha} |a_\alpha|;$$
- the **bounded open-polydisc algebra** (open unit polydisc $D^\circ_m = \{|z_i| < 1\}$):
  $$\mathcal{O}_b(D^\circ_m) := \Big\{\sum_{\alpha \in \mathbb{N}^m} a_\alpha z^\alpha \in L[[z_1, \dots, z_m]] : \|f\| := \sup_{\alpha} |a_\alpha| < \infty\Big\} = \mathcal{O}_L[[z_1, \dots, z_m]] \otimes_{\mathcal{O}_L} L.$$

### Lemma 3.1 (Initial-Form Multiplicativity for $\rho$-Gauss Norms) `[PROVED]`
Let $(L, |\cdot|)$ be any valued field, $m \ge 1$, and $\rho \in (0, 1]$. Let $R_\rho \subseteq L[[z_1, \dots, z_m]]$ be the subring of all formal power series $h = \sum_{\alpha \in \mathbb{N}^m} h_\alpha z^\alpha$ such that $|h_\alpha| \rho^{|\alpha|} \to 0$ as $|\alpha| \to \infty$, equipped with $\|h\|_\rho := \max_{\alpha \in \mathbb{N}^m} |h_\alpha| \rho^{|\alpha|}$. For $h \in R_\rho \setminus \{0\}$, let $\beta(h) \in \mathbb{N}^m$ denote the lexicographically largest multi-index attaining $|h_\alpha| \rho^{|\alpha|} = \|h\|_\rho$. Then for all $g, u \in R_\rho \setminus \{0\}$:
$$\|g u\|_\rho = \|g\|_\rho \|u\|_\rho \qquad \text{and} \qquad \beta(g u) = \beta(g) + \beta(u).$$

**Proof.** Set $\beta_1 = \beta(g)$ and $\beta_2 = \beta(u)$. For every $\gamma \in \mathbb{N}^m$, the ultrametric inequality gives
$$|(g u)_\gamma| \rho^{|\gamma|} = \Big|\sum_{\gamma_1 + \gamma_2 = \gamma} g_{\gamma_1} u_{\gamma_2}\Big| \rho^{|\gamma|} \le \max_{\gamma_1 + \gamma_2 = \gamma} \big(|g_{\gamma_1}| \rho^{|\gamma_1|}\big) \big(|u_{\gamma_2}| \rho^{|\gamma_2|}\big) \le \|g\|_\rho \|u\|_\rho.$$
When $\gamma >_{\mathrm{lex}} \beta_1 + \beta_2$, every pair $(\gamma_1, \gamma_2)$ with $\gamma_1 + \gamma_2 = \gamma$ has either $\gamma_1 >_{\mathrm{lex}} \beta_1$ or $\gamma_2 >_{\mathrm{lex}} \beta_2$, so strictly $|(g u)_\gamma| \rho^{|\gamma|} < \|g\|_\rho \|u\|_\rho$. When $\gamma = \beta_1 + \beta_2$, the term $g_{\beta_1} u_{\beta_2}$ has $\rho$-norm $\|g\|_\rho \|u\|_\rho$, while every other pair $(\gamma_1, \gamma_2) \neq (\beta_1, \beta_2)$ with $\gamma_1 + \gamma_2 = \beta_1 + \beta_2$ has either $\gamma_1 >_{\mathrm{lex}} \beta_1$ or $\gamma_2 >_{\mathrm{lex}} \beta_2$, hence strictly smaller $\rho$-norm. By the strict ultrametric triangle inequality, $|(g u)_{\beta_1 + \beta_2}| \rho^{|\beta_1 + \beta_2|} = \|g\|_\rho \|u\|_\rho$. Both claims follow. $\blacksquare$

### Theorem 3.2 (Sharp Obstruction for Power-Root Unit-Ball Definitions over Nondiscrete Fields) `[PROVED]`
Let $(L, |\cdot|)$ be a complete non-Archimedean valued field whose value group $|L^\times|$ is **nondiscrete** (dense in $\mathbb{R}_{>0}$, e.g., $L = \mathbb{C}_p$), and let $(\mathcal{A}, \|\cdot\|)$ be any uniform (power-multiplicative) commutative $L$-Banach algebra. Fix any $\pi \in \mathfrak{m}_L \setminus \{0\}$ and any integer $\ell \ge 2$ with $\operatorname{char}(\widetilde{L}) \nmid \ell$, and set
$$S_{\pi, \ell} := \{x \in \mathcal{A} : \exists y \in \mathcal{A},\; y^\ell = 1 + \pi x^\ell\}.$$
Then:
1. $S_{\pi, \ell}$ contains the open ball $\{x \in \mathcal{A} : \|x\| < |\pi|^{-1/\ell}\}$, which **strictly contains** the closed unit ball $\mathcal{A}^\circ = \{x \in \mathcal{A} : \|x\| \le 1\}$;
2. if $L$ is **algebraically closed** (e.g., $L = \mathbb{C}_p$), then $S_{\pi, \ell}$ is **unbounded** in $\mathcal{A}$: we have $L \subseteq S_{\pi, \ell}$, and for every $c \in L$ with $|c| > |\pi|^{-1/\ell}$, $S_{\pi, \ell}$ contains the open ball $\{x \in \mathcal{A} : \|x - c\| < |c|\}$.

**Proof.**
(1) If $\|x\| < |\pi|^{-1/\ell}$, then $u := \pi x^\ell$ satisfies $\|u\| = |\pi| \|x\|^\ell < 1$. Since $\operatorname{char}(\widetilde{L}) \nmid \ell$, every binomial coefficient $c_j = \binom{1/\ell}{j} \in \mathbb{Z}[1/\ell]$ maps into $\mathcal{O}_L$ (hence $|c_j| \le 1$), so $y := \sum_{j=0}^\infty c_j u^j$ converges in $\mathcal{A}$ and satisfies $y^\ell = 1 + u = 1 + \pi x^\ell$. Because $|L^\times|$ is dense in $\mathbb{R}_{>0}$ and $|\pi|^{-1/\ell} > 1$, there exists $c \in L$ with $1 < |c| < |\pi|^{-1/\ell}$; then $c \cdot 1 \in S_{\pi, \ell} \setminus \mathcal{A}^\circ$.

(2) Assume $L$ is algebraically closed. For every $c \in L$, $1 + \pi c^\ell \in L$ has an $\ell$-th root $y \in L \subseteq \mathcal{A}$, so $L \subseteq S_{\pi, \ell}$. Now let $c \in L$ satisfy $|c| > |\pi|^{-1/\ell}$ (so $|\pi c^\ell| > 1$), and write $x = c + h$ with $\|h\| < |c|$. Then $x^\ell - c^\ell = \sum_{j=1}^\ell \binom{\ell}{j} c^{\ell - j} h^j$ has norm $\le |c|^{\ell - 1} \|h\| < |c|^\ell$, so
$$1 + \pi x^\ell = \pi c^\ell \Big(1 + \frac{1}{\pi c^\ell} + \frac{x^\ell - c^\ell}{c^\ell}\Big) = \pi c^\ell (1 + v)$$
with $\|v\| \le \max(|\pi c^\ell|^{-1}, \|h\| / |c|) < 1$. Choosing $\alpha \in L$ with $\alpha^\ell = \pi c^\ell$ and setting $y = \alpha \sum_{j=0}^\infty \binom{1/\ell}{j} v^j \in \mathcal{A}$ gives $y^\ell = 1 + \pi x^\ell$. Thus $S_{\pi, \ell}$ contains the open ball $\{x \in \mathcal{A} : \|x - c\| < |c|\}$ for every $c \in L$ with $|c| > |\pi|^{-1/\ell}$. $\blacksquare$

---

Despite Theorem 3.2, we now establish a **universal degree-$2$ existential unit-ball duality** that works over *every* complete non-Archimedean field $L$ (discrete or nondiscrete, in all characteristics, including $\mathbb{C}_p$) without $\ell$-th roots or characteristic restrictions.

### Theorem 3.3 (Universal Degree-$2$ Unit-Ball Duality: Closed vs. Open Polydiscs) `[PROVED]`
Let $(L, |\cdot|)$ be **any** complete non-Archimedean valued field (discrete or nondiscrete, of arbitrary characteristic), and let $m \ge 1$.

1. **(Open unit ball in Tate algebras)** For every $f \in L\langle z_1, \dots, z_m\rangle$:
   $$\|f\| < 1 \iff \exists u \in L\langle z_1, \dots, z_m\rangle,\; (1 - z_1 f) u = 1.$$
   In particular, for constants $c \in L \subset L\langle z_1, \dots, z_m\rangle$, both $\{c \in L : |c| < 1\}$ and $\{c \in L : |c| > 1\}$ are existentially definable in $L\langle z_1, \dots, z_m\rangle$ over $\mathbb{Z}[z_1]$ (by $(1 - c z_1) u = 1$ and $(c - z_1) u = 1$, respectively).
2. **(Closed unit ball in discrete Tate algebras)** If $L = K$ is **discretely valued** with uniformizer $\pi$, then for every $f \in K\langle z_1, \dots, z_m\rangle$:
   $$\|f\| \le 1 \iff \exists u \in K\langle z_1, \dots, z_m\rangle,\; (1 - \pi z_1 f) u = 1.$$
   This defines the closed unit ball $\mathcal{O}_K\langle z_1, \dots, z_m\rangle$ by a single **degree-$2$** equation in **all characteristics** (including $\operatorname{char}(\widetilde{K}) = 2$).
3. **(Closed unit ball in bounded open-polydisc algebras — even over $\mathbb{C}_p$!)** For every $f \in \mathcal{O}_b(D^\circ_m)$ (over **any** complete non-Archimedean field $L$, including $L = \mathbb{C}_p$):
   $$\|f\| \le 1 \iff \exists u \in \mathcal{O}_b(D^\circ_m),\; (1 - z_1 f) u = 1.$$
   Thus the **closed unit ball** $\mathcal{O}_L[[z_1, \dots, z_m]]$ is existentially definable in $\mathcal{O}_b(D^\circ_m)$ by a single degree-$2$ equation over $\mathbb{Z}[z_1]$, even when $|L^\times|$ is nondiscrete!

**Proof.**
(1) ($\Rightarrow$) If $\|f\| < 1$, then $\|z_1 f\| = \|f\| < 1$, so $u := \sum_{k=0}^\infty (z_1 f)^k$ converges in $L\langle z_1, \dots, z_m\rangle$ and satisfies $(1 - z_1 f) u = 1$.

($\Leftarrow$) Suppose $(1 - z_1 f) u = 1$ in $L\langle z_1, \dots, z_m\rangle = R_1$, and suppose for contradiction that $\|f\| \ge 1$. Write $f = \sum_{\alpha} a_\alpha z^\alpha$, and pick $\alpha_0 \in \mathbb{N}^m$ with $|a_{\alpha_0}| = \|f\| \ge 1$. Set $g := 1 - z_1 f$. Its constant term is $1$, while its $(\alpha_0 + e_1)$-term is $-a_{\alpha_0} z^{\alpha_0 + e_1}$ of norm $\|f\| \ge 1$. Hence $\|g\|_1 = \|f\|$, and since $\alpha_0 + e_1 >_{\mathrm{lex}} \mathbf{0}$, the lex-largest multi-index attaining $\|g\|_1$ satisfies $\beta(g) \ge_{\mathrm{lex}} \alpha_0 + e_1 >_{\mathrm{lex}} \mathbf{0}$. By Lemma 3.1 (with $\rho = 1$), $\beta(g) + \beta(u) = \beta(g u) = \beta(1) = \mathbf{0}$, contradicting $\beta(g) >_{\mathrm{lex}} \mathbf{0}$ and $\beta(u) \in \mathbb{N}^m$.

For a constant $c \in L$: if $c = 0$, $|c| > 1$ is false and $(0 - z_1) u = 1$ is unsolvable (evaluate at $z_1 = 0$); if $c \neq 0$, then $(c - z_1) u = 1 \iff (1 - c^{-1} z_1)(c u) = 1 \iff |c^{-1}| < 1 \iff |c| > 1$.

(2) When $L = K$ is discretely valued with uniformizer $\pi$, $\|f\| \le 1 \iff \|\pi f\| < 1$. Apply (1) to $\pi f$.

(3) ($\Rightarrow$) If $f \in \mathcal{O}_b(D^\circ_m)$ satisfies $\|f\| \le 1$, then $f \in \mathcal{O}_L[[z_1, \dots, z_m]]$, so $z_1 f \in z_1 \mathcal{O}_L[[z_1, \dots, z_m]]$. The formal geometric series $u := \sum_{k=0}^\infty (z_1 f)^k$ converges $(z_1)$-adically in $\mathcal{O}_L[[z_1, \dots, z_m]] \subset \mathcal{O}_b(D^\circ_m)$ (with $\|u\| \le 1$) and satisfies $(1 - z_1 f) u = 1$.

($\Leftarrow$) Suppose $(1 - z_1 f) u = 1$ in $\mathcal{O}_b(D^\circ_m)$, and suppose for contradiction that $\|f\| = \sup_\alpha |a_\alpha| > 1$. Choose $\alpha_0 \in \mathbb{N}^m$ with $|a_{\alpha_0}| > 1$, and choose $\rho \in (0, 1)$ close enough to $1$ so that $|a_{\alpha_0}| \rho^{|\alpha_0| + 1} > 1$. Since every $h \in \mathcal{O}_b(D^\circ_m)$ has bounded coefficients and $\rho < 1$, we have $\mathcal{O}_b(D^\circ_m) \subseteq R_\rho$. Set $g := 1 - z_1 f$. Its constant term has $\rho$-norm $1$, while its $(\alpha_0 + e_1)$-term has $\rho$-norm $|a_{\alpha_0}| \rho^{|\alpha_0| + 1} > 1$. Therefore $\mathbf{0}$ does not attain $\|g\|_\rho$, so $\beta(g) >_{\mathrm{lex}} \mathbf{0}$. By Lemma 3.1, $\beta(g) + \beta(u) = \beta(1) = \mathbf{0}$, contradiction. $\blacksquare$

### Corollary 3.4 (Degree-$2$ Residue Transfer for Open-Polydisc Algebras — Discrete and $\mathbb{C}_p$) `[PROVED]`
Let $m \ge 1$.
1. For every complete discretely valued field $K$ with uniformizer $\pi$ and residue field $k$ (and computable section $k_0 \to O_0 \subseteq \mathcal{O}_K$), Theorem 3.3(3) yields a computable many-one reduction (using only degree-$2$ unit-ball equations):
   $$\mathrm{H10}\big(k[[z_1, \dots, z_m]]; k_0, z_1, \dots, z_m\big) \le_{\mathrm{m}} \mathrm{H10}\big(\mathcal{O}_b(D^\circ_m(K)); O_0, \pi, z_1, \dots, z_m\big).$$
2. Even over the **nondiscrete** field $\mathbb{C}_p$ (with $\pi = p$), Theorem 3.3(3) yields a computable many-one reduction:
   $$\mathrm{H10}\big((\mathcal{O}_{\mathbb{C}_p}/p\mathcal{O}_{\mathbb{C}_p})[[z_1, \dots, z_m]]; z_1, \dots, z_m\big) \le_{\mathrm{m}} \mathrm{H10}\big(\mathcal{O}_b(D^\circ_m(\mathbb{C}_p)); p, z_1, \dots, z_m\big).$$

**Proof.** Given a finite polynomial system $P_1(x) = \dots = P_J(x) = 0$ over $k_0[z_1, \dots, z_m]$ (resp. $\mathbb{F}_p[z_1, \dots, z_m]$), lift to $\widetilde{P}_j$ over $O_0[z_1, \dots, z_m]$ (resp. $\mathbb{Z}[z_1, \dots, z_m]$) and form the system
$$(1 - z_1 x_i) u_i = 1 \;\;(1 \le i \le n), \qquad (1 - z_1 h_j) v_j = 1, \qquad \widetilde{P}_j(x) = \pi h_j \;\;(1 \le j \le J)$$
(with $\pi = p$ in (2)). By Theorem 3.3(3), solutions in $\mathcal{O}_b(D^\circ_m)$ correspond precisely to tuples $x_i, h_j \in \mathcal{O}_L[[z_1, \dots, z_m]]$ with $\widetilde{P}_j(x) \in \pi \mathcal{O}_L[[z_1, \dots, z_m]]$, i.e., solutions of $P_j(x) = 0$ modulo $\pi \mathcal{O}_L[[z_1, \dots, z_m]]$. $\blacksquare$

---

Finally, we establish a sharp dichotomy for **general quasi-compact reduced rigid analytic spaces** (and strictly $K$-analytic Berkovich spaces) over non-Archimedean local fields.

### Theorem 3.5 (Finite/Infinite-Dimensional Dichotomy for Quasi-Compact Reduced Rigid Analytic Spaces) `[PROVED-MOD-CITED]`
Let $K$ be a non-Archimedean local field (a finite extension of $\mathbb{Q}_p$ or $\mathbb{F}_q((s))$) with uniformizer $\pi$ and finite residue field $k$. Let $X$ be any **quasi-compact reduced rigid analytic space** over $K$ (covered by finitely many reduced affinoid subdomains $X = \bigcup_{i=1}^s \operatorname{Sp} \mathcal{A}_i$). Equip $\mathcal{O}(X)$ with the supremum norm $\|f\|_{\mathrm{sup}} := \max_{1 \le i \le s} \|f|_{\operatorname{Sp} \mathcal{A}_i}\|_{\mathrm{sup}}$, and set $\mathcal{O}(X)^\circ := \{f \in \mathcal{O}(X) : \|f\|_{\mathrm{sup}} \le 1\}$, $\mathcal{O}(X)^{\circ\circ} := \{f \in \mathcal{O}(X) : \|f\|_{\mathrm{sup}} < 1\}$, $\overline{\mathcal{O}(X)} := \mathcal{O}(X)^\circ / \pi \mathcal{O}(X)^\circ$, and $\widetilde{\mathcal{O}(X)} := \mathcal{O}(X)^\circ / \mathcal{O}(X)^{\circ\circ}$. Then:

1. $(\mathcal{O}(X), \|\cdot\|_{\mathrm{sup}})$ is a uniform (power-multiplicative) commutative $K$-Banach algebra whose norm takes values in $\{0\} \cup |\pi|^{\frac{1}{e}\mathbb{Z}}$ for some integer $e \ge 1$; in particular, $\mathcal{O}(X)^\circ$ is existentially definable in $\mathcal{O}(X)$ via $y^\ell = 1 + \pi x^\ell$ ($\ell > e$, $\operatorname{char}(k) \nmid \ell$), and for every finite tuple $\mathbf{c}$ in $\mathcal{O}(X)^\circ$:
   $$\mathrm{H10}(\overline{\mathcal{O}(X)}; \overline{\mathbf{c}}) \le_{\mathrm{m}} \mathrm{H10}(\mathcal{O}(X); \pi, \mathbf{c}).$$
2. **Sharp Dichotomy:**
   - **(Finite-dimensional case)** If $\dim_K \mathcal{O}(X) < \infty$, then $\mathcal{O}(X) \cong \prod_{j=1}^r K_j$ is a finite product of finite field extensions $K_j / K$. In particular, when $\operatorname{char}(K) = 0$, $\mathrm{H10}(\mathcal{O}(X); \mathbf{c})$ is **decidable** for every finite tuple $\mathbf{c}$ of computable constants.
   - **(Infinite-dimensional case)** If $\dim_K \mathcal{O}(X) = \infty$, then $\widetilde{\mathcal{O}(X)}$ (and hence $\overline{\mathcal{O}(X)}$) is infinite and contains an element transcendental over $k$. Whenever $\overline{\mathcal{O}(X)}$ is finitely generated over $k$ (in particular, for every positive-dimensional reduced affinoid space $X = \operatorname{Sp} \mathcal{A}$), there exists a finite tuple $\mathbf{c}$ in $\mathcal{O}(X)^\circ$ such that $\mathrm{H10}(\mathcal{O}(X); \pi, \mathbf{c})$ is **undecidable ($\Sigma^0_1$-hard)**.

**Proof.**
(1) Since each $\mathcal{A}_i$ is a reduced $K$-affinoid algebra, $\|\cdot\|_{\mathrm{sup}}$ on $\mathcal{A}_i$ is a complete power-multiplicative $K$-Banach algebra norm taking values in $\{0\} \cup |\pi|^{\frac{1}{e_i}\mathbb{Z}}$ for some $e_i \ge 1$ (Bosch–Güntzer–Remmert, 6.2.1/4 and 6.2.4/1). Because $\mathcal{O}(X) = \ker\big(\prod_i \mathcal{A}_i \to \prod_{i, j} \mathcal{O}(\operatorname{Sp} \mathcal{A}_i \cap \operatorname{Sp} \mathcal{A}_j)\big)$ is a closed subalgebra of the uniform $K$-Banach algebra $\prod_{i=1}^s \mathcal{A}_i$, its supremum norm is complete, power-multiplicative, and takes values in $\{0\} \cup |\pi|^{\frac{1}{e}\mathbb{Z}}$ with $e = \operatorname{lcm}(e_1, \dots, e_s)$. Existential definability of $\mathcal{O}(X)^\circ$ and the residue-algebra reduction follow immediately from the binomial power-root proof (for $\ell > e$, $\operatorname{char}(k) \nmid \ell$, identical to the uniform Banach algebra unit-ball theorem).

(2) First suppose $\dim_K \mathcal{O}(X) < \infty$. Since $X$ is reduced, $\mathcal{O}(X)$ is a finite-dimensional reduced commutative $K$-algebra, hence Artinian reduced, hence a finite product $\prod_{j=1}^r K_j$ of finite field extensions $K_j / K$. When $\operatorname{char}(K) = 0$, each $K_j$ is a finite extension of $\mathbb{Q}_p$, whose first-order theory (with computable parameters) is decidable by Ax–Kochen–Ershov and Macintyre; solving a polynomial system in $\prod_{j=1}^r K_j$ is equivalent to solving its projections in each $K_j$, hence decidable.

Conversely, suppose that every element of $\widetilde{\mathcal{O}(X)} = \mathcal{O}(X)^\circ / \mathcal{O}(X)^{\circ\circ}$ is algebraic over $k$; we show $\dim_K \mathcal{O}(X) < \infty$. Because $\|\cdot\|_{\mathrm{sup}}$ is power-multiplicative, $\widetilde{\mathcal{O}(X)}$ is reduced (if $f^N \in \mathcal{O}(X)^{\circ\circ}$, then $\|f\|^N = \|f^N\| < 1$, so $\|f\| < 1$). Moreover, $\widetilde{\mathcal{O}(X)}$ embeds into $\prod_{i=1}^s (\mathcal{A}_i^\circ / \mathcal{A}_i^{\circ\circ})$, which is a finite product of reduced finitely generated $k$-algebras (since $K$ is a local field, each $\mathcal{A}_i^\circ / \mathcal{A}_i^{\circ\circ}$ is finite over $k[T_1, \dots, T_{d_i}]$). In any finitely generated integral domain over the finite field $k$, the algebraic closure of $k$ is a finite field; since $\prod_i (\mathcal{A}_i^\circ / \mathcal{A}_i^{\circ\circ})$ has finitely many minimal primes, any reduced subring all of whose elements are algebraic over $k$ is finite! Thus $\widetilde{\mathcal{O}(X)} \cong \prod_{j=1}^r k_j$ is a finite product of finite fields.

Since $\|\mathcal{O}(X) \setminus \{0\}\|_{\mathrm{sup}} \subseteq |\pi|^{\frac{1}{e}\mathbb{Z}}$, we have $(\mathcal{O}(X)^{\circ\circ})^e \subseteq \pi \mathcal{O}(X)^\circ$, so $\mathcal{O}(X)^\circ$ is $\mathcal{O}(X)^{\circ\circ}$-adically complete. By Hensel's lemma for complete rings, the orthogonal idempotents of $\widetilde{\mathcal{O}(X)}$ lift to orthogonal idempotents of $\mathcal{O}(X)^\circ$, splitting $\mathcal{O}(X) \cong \prod_{j=1}^r B_j$ where each $B_j$ is a uniform $K$-Banach algebra with $B_j^\circ / B_j^{\circ\circ} \cong k_j$ a finite field. Take any nonzero $f \in B_j$. Then $\|f\| = |\pi|^{m/e}$ for some $m \in \mathbb{Z}$, so $\|\pi^{-m} f^e\| = 1$. Hence the image of $\pi^{-m} f^e$ in $k_j = B_j^\circ / B_j^{\circ\circ}$ is nonzero, hence invertible in $k_j$; by completeness of $B_j^\circ$, $\pi^{-m} f^e \in (B_j^\circ)^\times$, so $f \in B_j^\times$. Thus each $B_j$ is a complete valued field extension of $K$ with finite residue field $k_j$ and value group contained in $|\pi|^{\frac{1}{e}\mathbb{Z}}$, whence $[B_j : K] \le e \cdot [k_j : k] < \infty$, and $\dim_K \mathcal{O}(X) = \sum_{j=1}^r [B_j : K] < \infty$.

Contrapositively, $\dim_K \mathcal{O}(X) = \infty$ implies $\widetilde{\mathcal{O}(X)}$ contains an element transcendental over $k$. Finally, if $\overline{\mathcal{O}(X)}$ is finitely generated over $k$ (and infinite), then it is an infinite finitely generated commutative ring, so companion-paper Theorem `J:t:fg` together with (1) gives $\Sigma^0_1$-hardness of $\mathrm{H10}(\mathcal{O}(X); \pi, \mathbf{c})$ for a finite generating tuple $\mathbf{c}$ of $\overline{\mathcal{O}(X)}$. $\blacksquare$

> **Open Problem 3.6** `[OPEN]`
> Is the closed unit ball $\mathcal{O}_{\mathbb{C}_p}\langle z_1, \dots, z_m\rangle$ existentially definable (or first-order definable) in the Tate algebra $\mathbb{C}_p\langle z_1, \dots, z_m\rangle$, and is $\mathrm{H10}(\mathbb{C}_p\langle z_1, \dots, z_m\rangle; z_1, \dots, z_m)$ undecidable? (Theorem 3.3(1) shows that the *open* unit ball $\mathfrak{m}_{\mathbb{C}_p}\langle z_1, \dots, z_m\rangle$ is existentially definable by $(1 - z_1 f) u = 1$, while Theorem 3.3(3) shows that the *closed* unit ball $\mathcal{O}_{\mathbb{C}_p}[[z_1, \dots, z_m]]$ is existentially definable in $\mathcal{O}_b(D^\circ_m(\mathbb{C}_p))$.)

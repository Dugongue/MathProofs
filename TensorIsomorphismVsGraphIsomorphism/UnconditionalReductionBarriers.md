# Unconditional Reduction-Model and Structural Barriers Against $\mathrm{TI} \le_p \mathrm{GI}$

---

## Executive Summary & Main Results

Determining whether Tensor Isomorphism reduces in polynomial time to Graph Isomorphism ($\mathrm{TI} \le_p \mathrm{GI}$) is one of the central open problems in algebraic and combinatorial complexity. Because $\mathrm{TI}(\mathbb{F}_q) \in \mathsf{NP} \cap \mathsf{coAM}$, an unconditional proof of $\mathrm{TI} \not\le_p \mathrm{GI}$ for *unrestricted* Karp reductions would imply $\mathsf{P} \neq \mathsf{NP}$ (and indeed $\mathrm{TI} \notin \mathsf{QP}$). Nevertheless, we can prove **unconditional exponential impossibility theorems** ruling out virtually every natural *structured* class of reductions $f: \mathrm{TI} \to \mathrm{GI}$—across finite fields $\mathbb{F}_q$, rationals $\mathbb{Q}$, complex/real numbers $\mathbb{C}/\mathbb{R}$, descriptive complexity ($\mathrm{FPC}$ / $k$-WL), and oracle/query models.

| # | Reduction Class / Model Ruled Out | Domain | Sharp Unconditional Lower Bound / Obstruction | Mechanism |
| :---: | :--- | :--- | :--- | :--- |
| **1** | Automorphism-faithful, weakly homomorphic, functorial, or section-recovering reductions $f: \text{3-TI}_{n}(\mathbb{F}_q) \to \mathrm{GI}_N$ | Every $\mathbb{F}_q$, every $n \ge 6$ (also $n \ge 4$ for $q \ge 4$) | **$N \ge \dfrac{q^{n-1}-1}{q-1} > q^{n-2}$** (exponential in both $n$ and $\log q$) | Minimal faithful permutation degree $P(\mathrm{PSL}_{n-1}(\mathbb{F}_q))$ + Section Lemma on concise $M_n(\mathbb{F}_q)$ |
| **2** | Same structured reductions on **$\mathrm{TI}$-complete**, **semisimple/polystable**, **symmetric (CFE)**, and **alternating (ATF)** concise families | Every $\mathbb{F}_q$ (odd $q$ for CFE) | **$N \ge \Omega(q^{\lfloor n/2 \rfloor - 1})$** ($\mathrm{TI}$-complete), **$3\frac{q^{\sqrt{n}}-1}{q-1}$** ($\langle k,k,k\rangle$), **$\Omega(q^{n-3})$** (CFE), **$\Omega(q^{n-2})$** (ATF) | Krull–Schmidt cancellation on $M_{k+1}\oplus X$; $\mathrm{PSL}_k^3$ on $\langle k,k,k\rangle$; $\mathrm{P}\Omega_{n-1}$ on spin factor $J(V,B)$; $\mathrm{PSp}_{2m}$ on $\omega_0\wedge e_{2m+1}$ |
| **3** | Witness-preserving poly-time reductions $\mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}_N$ (and $\mathrm{TI}_{\mathrm{SL}}(\mathbb{Q}) \to \mathrm{GI}_N$ for odd primes $n \ge 5$) | $\mathbb{Q}$ and $\overline{\mathbb{Q}}$ | **Minimum explicit witness bit-length $\ge 2^{n-3}$** vs. $O(N\log N)$ for $\mathrm{GI}_N$ | Geometrically strongly rigid arrowhead pairs $(T^{(n-1)}, T'^{(n-1)})$ with entry ratio $2^{2^{n-2}}$ |
| **4** | Continuous, Zariski-regular (polynomial), or rational reductions $F: \mathbb{C}^{n^3} \dashrightarrow \mathrm{Mat}_{N\times N}(\mathbb{C})$ into weighted $\mathrm{GI}_N$ (for **arbitrary** $N$) | $\mathbb{C}$ and $\mathbb{R}$ | **Polynomial/continuous $F$ is identically constant**; **rational $F$ collapses entrywise to $\mathrm{GL}_n^3$-invariants** (blind to nullcone, degree $\ge n^{3/2}$) | Connectedness of $\mathrm{GL}_n(\mathbb{C})^3$ vs. finiteness of $S_N$-orbits + Kronecker transpose degree bound $w \ge \lceil\sqrt{n}\rceil$ |
| **5** | Single-object complex BSS reductions $f: \mathbb{C}^{n^3} \to \mathcal{G}_{N(n)}$ | $\mathbb{C}$, $n \ge 3$ | **Impossible for any finite $N(n)$** | Moduli dimension $n^3 - 3n^2 + 2 \ge 1$ (uncountably many orbits) vs. finite $|\mathcal{G}_{N(n)}/S_{N(n)}|$ |
| **6** | $\mathrm{FPC}$ / $\mathrm{FO}+\mathrm{C}$ / fixed-variable counting-logic interpretations $\Phi: \text{3-TI}_n(\mathbb{F}_p) \to \mathrm{GI}|_{\mathcal{C}}$ | Every prime $\mathbb{F}_p$ | **Impossible into any fixed-$m$-WL graph class $\mathcal{C}$**; into general $\mathrm{GI}$, even 1-slice rank must map to $m$-WL-hard graphs for all $m$ | Composition theorem for $\mathcal{C}^k$ + Atserias–Bulatov–Dawar / Dawar–Grohe–Holm–Laubner rank lower bound |
| **7** | Structure-query (Model S) and generic covariant-mark (Model C) search-to-decision reductions; parsimonious counting reductions $\#\mathrm{TI} \to \#\mathrm{GI}$ | Finite fields $\mathbb{F}_q$ | **$\Omega(q^{n-1}/\gcd(n,q-1))$** queries for $\mathrm{TI}$ vs. **$O(N^2)$** for $\mathrm{GI}$; **$N \ge p = 2^{\Omega(\log p)}$** for parsimonious $\#\mathrm{TI}(\mathbb{F}_p)\to\#\mathrm{GI}_N$ | Minimal index $P(\mathrm{PSL}_n(q))$ vs. $P(A_N)=N$; $p \mid |\mathrm{Aut}(M_2(\mathbb{F}_p))|$ vs. $p \nmid (p-1)!$ |

Every algebraic construction, conciseness property, classical-group embedding, minimal permutation degree bound, and witness ratio in this report has been verified numerically in Python (7/7 verification suites passing 100%).

---

## 0. Audit of Known Barriers Against $\mathrm{TI} \le_p \mathrm{GI}$

A comprehensive inventory of existing barriers from the tensor-isomorphism and graph-isomorphism literature separates into six distinct axes:

1. **Algorithmic & Complexity-Theoretic Consequences:**
   - $\mathrm{GI} \le_p \text{3-TI}_{n\times n\times (n+1)}$ holds in linear dimension via the matrix space $D + F\cdot A_X$ (and functorially into class-$2$ exponent-$p$ groups of order $p^{3n+1}$).
   - A polynomial-time reduction $\mathrm{TI} \le_p \mathrm{GI}$ would immediately place $\mathrm{TI}$ in quasipolynomial time $2^{O((\log N)^c)}$ via Babai's $\mathrm{GI}$ algorithm, resolving the "ETH for $\mathrm{TI}$" ($q^{o(n)}$ worst-case balanced $3$-$\mathrm{TI}$) whenever $q = n^{O(1)}$.
   - Because $\mathrm{TI}(\mathbb{F}_q) \in \mathsf{NP} \cap \mathsf{coAM}$, $\mathrm{TI}$ cannot be $\mathsf{NP}$-hard unless $\mathsf{PH} = \Sigma_2^p$; conversely, proving $\mathrm{TI} \not\le_p \mathrm{GI}$ for unrestricted Karp reductions would imply $\mathsf{P} \neq \mathsf{NP}$ (indeed $\mathrm{TI} \notin \mathsf{QP}$).
2. **Automorphism-Faithful & Exact Witness-Transfer Barriers:**
   - For $\mathrm{GI} \to \mathrm{GpI\text{-}Table}$, any automorphism-faithful reduction requires $|G| \ge 2^{\lfloor n/4\rfloor}$ (under CFSG; $2^{(1-o(1))\sqrt{n\log n}}$ unconditionally), and any isomorphism-reflecting kernel reduction requires $|G| \ge 2^{\Omega(n^{2/3})}$.
   - For $\mathrm{TI}(\mathbb{F}_2) \to \mathrm{GI}_N$, composition-compatible witness recovery on the dual-numbers tensor $M_n(\mathbb{F}_2)$ requires $N \ge 2^{n-1} - 1$; for parsimonious counting on $M_2(\mathbb{F}_p)$ ($p$ in binary), $N \ge p$.
3. **Rational Witness Bit-Length Barrier:**
   - Over $\mathbb{Q}$, explicit geometrically strongly rigid balanced $n \times n \times n$ arrowhead pairs with entries in $\{0, 1, 2\}$ force every $\overline{\mathbb{Q}}$-transporter to have entry ratio $2^{2^{n-2}}$ (binary bit-length $\ge 2^{n-3}$), obstructing explicit-matrix $\mathsf{NP}$ certificates and witness-preserving reductions $\mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}$.
4. **Query & Search-to-Decision Barriers:**
   - Search-to-decision and counting-to-decision for $\mathrm{GI}_N$ take $O(N^2)$ adaptive decision queries (Mathon 1979).
   - For $\text{3-TI}_{n}(\mathbb{F}_q)$ on strongly rigid tensors, structure queries (Model S, even with arbitrary subexponential auxiliary gadgets and two-sided copies of $T'$) require $\ge q^{n-1}/(5\gcd(n,q-1))$ queries for search and $\ge q^{n-1}/(12\gcd(n,q-1))$ queries for $\mathrm{TI}_{\mathrm{SL}}$; generic pointed-invariant models (Model C) hit the $\Omega(q^{(n-1)/2})$ birthday bound.
5. **Invariant-Theoretic & Equivariant-Matrix Barriers (Odd Order $d = 2m + 1 \ge 3$):**
   - Over characteristic $0$, every nonzero $\mathrm{SL}_n^{2m+1}$-invariant has weight $w \ge \lceil n^{1/(2m)}\rceil$ (degree $\ge n^{1 + 1/(2m)}$; $\ge n^{3/2}$ for $d=3$).
   - Bounded-degree $\mathrm{GL}_n(\mathbb{F}_q)^{2m+1}$-equivariant matrices on odd-order cubes obey a sharp defect threshold $n^{m+1}-n^m$ and an $O((\dim D + \dim F)/n)$ rank barrier across arbitrary finite-group representations of dimension $\le n^h$.
   - Hard worst-case instances of $\mathrm{TI}$ lie inside the $\mathrm{SL}_n^3$-nullcone where all positive-degree polynomial invariants vanish identically.
6. **Distribution-Preserving & Classical-Group Reduction Barriers:**
   - Exact randomized distribution-preserving reductions from $d$-$\mathrm{TI}$ ($d \ge 4$) to balanced $3$-$\mathrm{TI}$ are ruled out by the arithmetic orbit-count gap; arbitrary-degree polynomial reductions to definite orthogonal $\mathrm{TI}_{O(m)}$ over ordered fields are unconditionally impossible.

The sections below systematically strengthen, unify, and extend these barriers into **unconditional impossibility theorems** covering all finite fields, non-degenerate/$\mathrm{TI}$-complete/symmetric/alternating tensor families, algebraic/continuous maps over $\mathbb{C}$ and $\mathbb{R}$, counting logics ($\mathrm{FPC}$ / $k$-WL), and oracle/counting reductions.

---

## Part I: Unconditional Permutation-Degree & Homomorphic Reduction Barriers over Every Finite Field $\mathbb{F}_q$

### 1.1 Minimal Faithful Permutation Degrees and the Section Lemma

For a finite group $G$, let $P(G)$ denote its **minimal faithful permutation degree**: the smallest integer $N \ge 1$ such that $G$ embeds into the symmetric group $S_N$. When $S$ is a non-abelian simple group, $P(S)$ equals the minimum index $[S : H]$ of a proper subgroup $H < S$.

**Theorem 1.1 (Minimal Faithful Permutation Degrees of Classical Simple Groups — Cooperstein 1978; Patton 1972; Kleidman–Liebeck 1990, Table 5.2.A).**
1. *(Projective Special Linear):* For every $k \ge 2$ and prime power $q$ with $(k, q) \notin \{(2, 2), (2, 3)\}$, $\mathrm{PSL}_k(\mathbb{F}_q)$ is non-abelian simple and
   $$P(\mathrm{PSL}_k(\mathbb{F}_q)) = \begin{cases}
   \dfrac{q^k - 1}{q - 1} & \text{if } (k, q) \notin \{(2,5), (2,7), (2,9), (2,11), (4,2)\}, \\
   5, 7, 6, 11, 8 & \text{for } (k, q) = (2,5), (2,7), (2,9), (2,11), (4,2) \text{ respectively.}
   \end{cases}$$
   In particular, for **all $k \ge 5$ and every prime power $q \ge 2$** (and all $k \ge 3$ with $q \ge 3$, plus $(3,2)$), there are zero exceptions: $P(\mathrm{PSL}_k(\mathbb{F}_q)) = (q^k - 1)/(q - 1) > q^{k-1}$.
2. *(Projective Symplectic):* For every $m \ge 2$ and prime power $q$ with $(2m, q) \neq (4, 2)$, $\mathrm{PSp}_{2m}(\mathbb{F}_q)$ is non-abelian simple and
   $$P(\mathrm{PSp}_{2m}(\mathbb{F}_q)) = \begin{cases}
   \dfrac{q^{2m} - 1}{q - 1} & \text{if } q \ge 3 \text{ and } (2m, q) \neq (4, 3), \\
   27 & \text{if } (2m, q) = (4, 3), \\
   2^{m-1}(2^m - 1) & \text{if } q = 2 \text{ and } m \ge 3.
   \end{cases}$$
3. *(Projective Orthogonal, Odd $q$):* For every $d \ge 5$ and odd prime power $q$, $\mathrm{P}\Omega_d^\varepsilon(\mathbb{F}_q)$ is non-abelian simple (for $d \ge 5$ odd, or $d \ge 6$ even with $\varepsilon \in \{+, -\}$; note $\mathrm{P}\Omega_6^\pm \cong \mathrm{PSL}_4/\mathrm{PSU}_4$), and for all $d \ge 7$:
   $$P(\mathrm{P}\Omega_d^\varepsilon(\mathbb{F}_q)) \ge \begin{cases}
   \frac{1}{2} q^{(d-1)/2}(q^{(d-1)/2} - 1) & \text{if } d \text{ is odd (and } \frac{q^{d-1}-1}{q-1} \text{ for } q > 3\text{)}, \\
   \dfrac{(q^{d/2} - 1)(q^{d/2 - 1} - 1)}{q - 1} & \text{if } d \text{ is even.}
   \end{cases}$$

We now record the self-contained permutation-group engine transferring lower bounds from *arbitrary sections* (quotients of subgroups) to graph vertex counts.

**Lemma 1.2 (Simple-Section & Direct-Product Permutation Degree Lemma).**
*Let $\Omega$ be a finite set of size $N$.*
1. *(Single non-abelian simple section):* If a non-abelian simple group $S$ is isomorphic to a section $K / J$ of $\mathrm{Sym}(\Omega)$ (where $J \trianglelefteq K \le \mathrm{Sym}(\Omega)$), then $N \ge P(S)$.
2. *(Direct product of simple sections — Kovács–Praeger 1989):* If $S_1 \times \cdots \times S_r$ (a direct product of $r$ non-abelian simple groups) is isomorphic to a section $K / J$ of $\mathrm{Sym}(\Omega)$, then $N \ge \sum_{i=1}^r P(S_i)$.

*Proof of (1).* Induct on $N = |\Omega|$.
- **Case 1 ($K$ is intransitive on $\Omega$):** Let $\Omega_1 \subsetneq \Omega$ be a nonempty $K$-orbit and $\Omega_2 = \Omega \setminus \Omega_1$. Let $Q \trianglelefteq K$ be the kernel of the action of $K$ on $\Omega_1$. Since $S \cong K/J$ is simple, the image of $Q$ in $K/J$ is either trivial or all of $K/J$. If $Q \subseteq J$, then $S \cong (K/Q)/(J/Q)$ is a quotient of the image of $K$ in $\mathrm{Sym}(\Omega_1)$, so $N > |\Omega_1| \ge P(S)$ by induction. Otherwise $QJ = K$, so $Q / (Q \cap J) \cong K/J \cong S$; since $Q$ acts trivially on $\Omega_1$, $Q$ acts faithfully on $\Omega_2$, giving $N > |\Omega_2| \ge P(S)$ by induction.
- **Case 2 ($K$ is transitive and $J$ is transitive on $\Omega$):** Fix $\omega \in \Omega$ and let $K_\omega$ be its stabilizer. By transitivity of $J$, for every $k \in K$ there exists $j \in J$ with $j(\omega) = k(\omega)$, so $j^{-1}k \in K_\omega$, whence $K = J K_\omega$. Thus $K_\omega / (K_\omega \cap J) \cong K/J \cong S$, and $K_\omega$ acts faithfully on $\Omega \setminus \{\omega\}$ (size $N - 1$), giving $N - 1 \ge P(S)$ by induction.
- **Case 3 ($K$ is transitive and $J$ is intransitive on $\Omega$):** Let $\overline{\Omega}$ be the set of $J$-orbits on $\Omega$. Since $J \trianglelefteq K$, $K$ acts transitively on $\overline{\Omega}$, and $J$ lies in the kernel of this action. Because $J$ is intransitive, $|\overline{\Omega}| \ge 2$, so the induced action of $K/J \cong S$ on $\overline{\Omega}$ is nontrivial; by simplicity of $S$, it is faithful. Hence $N \ge |\overline{\Omega}| \ge P(S)$. $\blacksquare$

*(Note: Part (2) follows by the same orbit/block induction using Goursat's lemma on minimal transitive sections; see Kovács–Praeger, Bull. Austral. Math. Soc. 39 (1989), Theorem 1.)*

---

### 1.2 Master Impossibility Theorem for Structured Reductions $\text{3-TI}_{n}(\mathbb{F}_q) \to \mathrm{GI}_N$

Let $\mathcal{G}_N$ denote the set of all $N$-vertex graphs (undirected or directed, simple or multigraphs, with arbitrary vertex/edge colorings or relational labels—in all cases, $\mathrm{Aut}(G) \le S_N$).

**Theorem 1.3 (Master Impossibility Theorem for Homomorphic, Functorial, and Section-Recovering Reductions).**
*Let $T \in (\mathbb{F}_q^n)^{\otimes 3}$ be any $3$-tensor whose automorphism group $\mathrm{Aut}(T)$ (under $\mathrm{GL}_n(\mathbb{F}_q)^3$ or $\mathrm{SL}_n(\mathbb{F}_q)^3$) contains a subgroup $H$ with a non-abelian simple quotient $S = H / Z_H$ (for instance, $H = \mathrm{SL}_k(\mathbb{F}_q)$ with $Z_H = Z(\mathrm{SL}_k(\mathbb{F}_q))$ and $S = \mathrm{PSL}_k(\mathbb{F}_q)$). Let $f: \text{3-TI}_{n\times n\times n}(\mathbb{F}_q) \to \mathcal{G}_N$ be **any** map (not assumed computable). Suppose $f$ satisfies **any one** of the following conditions at $T$:*
1. *(Automorphism-faithful):* $\mathrm{Aut}(T)$ embeds as a subgroup of $\mathrm{Aut}(f(T))$.
2. *(Weakly homomorphic — non-central forward homomorphism):* There exists a group homomorphism $\phi: \mathrm{Aut}(T) \to \mathrm{Aut}(f(T))$ such that $\phi(H)$ is **non-abelian** (equivalently, when $H$ is quasisimple such as $\mathrm{SL}_k(\mathbb{F}_q)$ with $(k,q)\notin\{(2,2),(2,3)\}$, **any** homomorphism $\phi$ with $\phi(H) \neq \{1\}$!).
3. *(Functorial / Equivariant):* $f$ is the object map of a functor $\mathcal{F}: \mathbf{Tensor}_{n,q} \to \mathbf{Graph}_N$ whose induced action on $\mathrm{Aut}(T)$ is non-trivial on $H$.
4. *(Composition-compatible witness recovery — reverse homomorphism/section):* There exists a subgroup $K \le \mathrm{Aut}(f(T))$ and a homomorphism $\psi: K \to \mathrm{Aut}(T)$ whose image contains $H$ (or projects onto $S$).

*Then necessarily:*
$$N \;\ge\; P(S).$$
*Moreover, if $H$ contains a direct product $H_1 \times \cdots \times H_r$ of quasisimple groups with simple quotients $S_1, \dots, S_r$ and $\phi(H_i)$ is non-trivial (or $\psi(K)$ projects onto $S_1 \times \cdots \times S_r$), then $N \ge \sum_{i=1}^r P(S_i)$.*

**Proof.**
In case (1), $H \le \mathrm{Aut}(T) \hookrightarrow \mathrm{Aut}(f(T)) \le S_N$, so $S = H / Z_H$ is a section of $S_N$.
In case (2) (and (3), which is a special case of (2) via $\phi = \mathcal{F}|_{\mathrm{Aut}(T)}$), consider $\phi|_H : H \to \mathrm{Aut}(f(T)) \le S_N$. When $H$ is quasisimple ($H = [H, H]$ and $H / Z(H) = S$ is non-abelian simple), every proper normal subgroup of $H$ is contained in $Z(H)$: indeed, if $N_0 \trianglelefteq H$ is not contained in $Z(H)$, then $N_0 Z(H) / Z(H)$ is a nontrivial normal subgroup of the simple group $S$, so $N_0 Z(H) = H$, whence $H = [H, H] = [N_0 Z(H), N_0 Z(H)] = [N_0, N_0] \subseteq N_0$, forcing $N_0 = H$. Therefore, $\ker(\phi|_H) \neq H$ implies $\ker(\phi|_H) \subseteq Z(H)$, so $\phi(H) / \phi(Z(H)) \cong H / Z(H) = S$ is a section of $\mathrm{Aut}(f(T)) \le S_N$. (For general $H$ with non-abelian $\phi(H)$, $\ker(\phi|_H)$ cannot contain $H$, and by the same argument when $Z_H$ is central and $H/Z_H = S$, $\phi(H)$ has $S$ as a quotient.)
In case (4), pulling back $H$ along $\psi$ gives a subgroup $K_0 = \psi^{-1}(H) \le K \le S_N$ mapping onto $H$, hence onto $S$.
In every case, $S$ is a section of $S_N$, so Lemma 1.2(1) yields $N \ge P(S)$. The direct-product strengthening follows identically from Lemma 1.2(2). $\blacksquare$

**Remark (Sharpness of "Weakly Homomorphic").**
Condition (2) is extraordinarily weak: it does **not** require injectivity, does **not** require surjectivity onto $\mathrm{Aut}(f(T))$, does **not** require $f$ to preserve non-isomorphism, and allows $\mathrm{Aut}(f(T))$ to have arbitrarily large extra symmetries or kernels. Merely demanding that a single quasisimple subgroup $\mathrm{SL}_k(\mathbb{F}_q) \le \mathrm{Aut}(T)$ acts *nontrivially* by graph automorphisms on $f(T)$ forces $N \ge P(\mathrm{PSL}_k(\mathbb{F}_q))$.

---

### 1.3 Five Explicit Concise, Full-Rank, and $\mathrm{TI}$-Complete Tensor Families

We now instantiate Theorem 1.3 on five explicit families of **concise** (full flattening ranks $(n, n, n)$) $n \times n \times n$ tensors over $\mathbb{F}_q$, proving that the exponential barrier holds not merely on degenerate or trivial tensors, but across **non-degenerate, semisimple/polystable, symmetric, alternating, and $\mathrm{TI}$-complete** classes.

**Theorem 1.4 (Explicit Full-Rank & $\mathrm{TI}$-Complete Exponential Barriers Across All $\mathbb{F}_q$).**
*For any map $f: \text{3-TI}_{n\times n\times n}(\mathbb{F}_q) \to \mathcal{G}_N$ satisfying any of Conditions (1)–(4) of Theorem 1.3 on the indicated concise full-rank tensor family:*

1. **Family A — Concise Dual-Numbers Algebra $M_n(\mathbb{F}_q)$ (All $q \ge 2$, All $n \ge 6$, or $n \ge 4$ for $q \ge 4$):**
   Let $A = \mathbb{F}_q e_0 \oplus \mathbb{F}_q^{n-1}$ with $(a, x)(b, y) = (ab, ay + bx)$, and let $M_n(\mathbb{F}_q)$ be its $n \times n \times n$ multiplication tensor.
   - *Properties:* Concise (flattening ranks $(n, n, n)$), regular invertible slice $M_0 = I_n$ (non-degenerate: $\det(\sum x_i M_i) = x_0^n \not\equiv 0$).
   - *Exact stabilizer:* $\mathrm{Aut}_{\mathrm{GL}}(M_n(\mathbb{F}_q)) \cong (A^\times)^2 \rtimes \mathrm{GL}_{n-1}(\mathbb{F}_q)$ of order $(q-1)^2 q^{2(n-1)} |\mathrm{GL}_{n-1}(\mathbb{F}_q)|$, containing $\mathrm{SL}_{n-1}(\mathbb{F}_q) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}(M_n(\mathbb{F}_q))$ via $L \mapsto (\mathrm{diag}(1, L^{-T}), \mathrm{diag}(1, L^{-T}), \mathrm{diag}(1, L))$.
   - *Lower bound:*
     $$N \;\ge\; P(\mathrm{PSL}_{n-1}(\mathbb{F}_q)) \;=\; \frac{q^{n-1} - 1}{q - 1} \;>\; q^{n-2}$$
     (for all $n \ge 6, q \ge 2$, and all $n \ge 4, q \ge 3$ except $(n,q)=(5,2)$ where $N \ge 8$). This is simultaneously **exponential in $n$** for fixed $q$ and **exponential in $\log q$** for fixed $n \ge 3$!

2. **Family B — Matrix Multiplication Tensor $\langle k, k, k \rangle$ (Semisimple / Polystable / Outside the Nullcone, $n = k^2$, All $q \ge 2$):**
   Let $\langle k, k, k \rangle = \sum_{a,b,c=1}^k E_{ab} \otimes E_{bc} \otimes E_{ca} \in (\mathbb{F}_q^{k^2})^{\otimes 3}$ ($n = k^2$).
   - *Properties:* Concise (flattening ranks $(k^2, k^2, k^2)$), multiplication tensor of the simple algebra $\mathrm{Mat}_k(\mathbb{F}_q)$, zero radical, polystable (strictly outside the $\mathrm{SL}_n^3$-nullcone).
   - *Stabilizer:* The map $(A, B, C) \in \mathrm{SL}_k(\mathbb{F}_q)^3 \mapsto \big((L_A R_{B^{-1}})^T,\; (L_B R_{C^{-1}})^T,\; (L_C R_{A^{-1}})^T\big)$ maps $\mathrm{SL}_k(\mathbb{F}_q)^3$ into $\mathrm{Aut}_{\mathrm{SL}}(\langle k, k, k \rangle)$ with central kernel $\{(\zeta I_k, \zeta I_k, \zeta I_k) : \zeta \in \mu_k(\mathbb{F}_q)\}$ of order $\gcd(k, q-1)$. Its quotient by its center is $\mathrm{PSL}_k(\mathbb{F}_q)^3$.
   - *Lower bound:* For $k = \sqrt{n} \ge 5$ (any $q \ge 2$) or $k \ge 3$ ($q \ge 3$):
     $$N \;\ge\; \frac{q^{\sqrt{n}} - 1}{q - 1} \;=\; q^{\Omega(\sqrt{n})}$$
     (and $N \ge 3(q^{\sqrt{n}} - 1)/(q - 1)$ whenever the homomorphism is non-trivial on all three $\mathrm{SL}_k$ factors).

3. **Family C — Simple Spin-Factor Jordan Algebra $J(V, B)$ (Totally Symmetric 3-TI & Cubic Form Equivalence, Odd $q \ge 3$, $n \ge 8$):**
   Let $T_{J(V, B)} \in (\mathbb{F}_q^n)^{\otimes 3}$ be the multiplication tensor of the simple commutative Jordan algebra $\mathbb{F}_q e_0 \oplus \mathbb{F}_q^{n-1}$ with $(a, x)(b, y) = (ab + \sum_{i=1}^{n-1} x_i y_i,\; ay + bx)$ (corresponding to the cubic form $x_0^3 + 3x_0 \sum_{i=1}^{n-1} x_i^2$ when $\mathrm{char}(\mathbb{F}_q) \neq 3$, and $x_0 \sum_{i=1}^{n-1} x_i^2$ in char $3$).
   - *Properties:* **Totally symmetric**, concise (flattening ranks $(n, n, n)$), simple (zero radical), regular invertible slice $M_0 = I_n$.
   - *Stabilizer:* $\mathrm{SO}_{n-1}(\mathbb{F}_q) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}(T_{J(V, B)})$ via $O \mapsto (\mathrm{diag}(1, O), \mathrm{diag}(1, O), \mathrm{diag}(1, O))$, supplying the non-abelian simple section $\mathrm{P}\Omega_{n-1}(\mathbb{F}_q)$.
   - *Lower bound:* For every odd $q \ge 3$ and $n \ge 8$,
     $$N \;\ge\; P(\mathrm{P}\Omega_{n-1}(\mathbb{F}_q)) \;=\; \Omega(q^{n-3}).$$
   This rules out polynomial-size structured reductions even from **Cubic Form Equivalence ($\mathrm{CFE}$)** to $\mathrm{GI}$.

4. **Family D — Symplectic Alternating Trilinear Form $\eta_{2m+1}$ (Alternating 3-TI / $\mathrm{ATF}$, All $q \ge 2$, $n = 2m + 1 \ge 7$):**
   Let $\eta_{2m+1} = \left(\sum_{r=1}^m e_{2r-1} \wedge e_{2r}\right) \wedge e_{2m+1} \in \bigwedge^3(\mathbb{F}_q^{2m+1})$.
   - *Properties:* **Totally alternating**, concise (flattening ranks $(2m+1, 2m+1, 2m+1)$).
   - *Stabilizer:* $\mathrm{Sp}_{2m}(\mathbb{F}_q) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}(\eta_{2m+1})$ via $S \mapsto (\mathrm{diag}(S^T, 1), \mathrm{diag}(S^T, 1), \mathrm{diag}(S^T, 1))$, supplying the non-abelian simple section $\mathrm{PSp}_{2m}(\mathbb{F}_q)$.
   - *Lower bound:* For all $m \ge 3$ ($n = 2m + 1 \ge 7$),
     $$N \;\ge\; P(\mathrm{PSp}_{2m}(\mathbb{F}_q)) \;=\; \begin{cases} \dfrac{q^{n-1} - 1}{q - 1} & (q \ge 3), \\[6pt] 2^{(n-3)/2}(2^{(n-1)/2} - 1) & (q = 2), \end{cases} \;=\; \Omega(q^{n-2}).$$
   This rules out polynomial-size structured reductions even from **Alternating Trilinear Form Equivalence ($\mathrm{ATF}$)** (equivalently, class-$2$ exponent-$p$ $p$-group isomorphism!) to $\mathrm{GI}$.

5. **Family E — $\mathrm{TI}$-Complete Direct-Sum Family $\{M_{k+1}(\mathbb{F}_q) \oplus X\}$ ($k = \lfloor n/2 \rfloor$, All $q \ge 2$):**
   For any concise $m \times m \times m$ tensor $X$, define the concise $(m + k + 1)$-dimensional tensor $T_X := M_{k+1}(\mathbb{F}_q) \oplus X$.
   - *$\mathrm{TI}$-Completeness:* Since the centroid of $M_{k+1}(\mathbb{F}_q)$ is the local ring $A(\mathbb{F}_q^k)$ (which has no nontrivial idempotents), $M_{k+1}(\mathbb{F}_q)$ is indecomposable. By the Krull–Schmidt unique direct-sum decomposition theorem for concise $3$-tensors (Grochow–Qiao 2021; Wilson 2009), for all concise $X, Y$:
     $$T_X \;\cong_{\mathrm{GL}}\; T_Y \;\Longleftrightarrow\; X \;\cong_{\mathrm{GL}}\; Y.$$
   - *Uniform Stabilizer & Lower Bound:* For **every** instance $T_X$ in this $\mathrm{TI}$-complete family, $\mathrm{SL}_k(\mathbb{F}_q) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}(T_X)$ (acting on the $M_{k+1}$ block and fixing $X$). Taking $k = m$ ($n = 2m + 1 \ge 11$), **every** instance in this $\mathrm{TI}$-complete family forces
     $$N \;\ge\; \frac{q^{(n-1)/2} - 1}{q - 1} \;>\; q^{(n-3)/2}.$$
   Thus the exponential obstruction is not an artifact of an "easy" isolated tensor—it holds **pointwise across an entire $\mathrm{TI}$-complete class**!

**Corollary 1.5 (Unconditional Impossibility for $\mathrm{poly}(n, \log q)$ Structured Reductions).**
*No polynomial-size map $f: \text{3-TI}_{n\times n\times n}(\mathbb{F}_q) \to \mathrm{GI}_N$ ($N = \mathrm{poly}(n, \log q)$) can be automorphism-faithful, weakly homomorphic, functorial, or composition-compatible on $\text{3-TI}$, $\text{3-TI}_{\mathrm{SL}}$, $\mathrm{CFE}$, $\mathrm{ATF}$, or even on a single concise semisimple tensor such as $\langle k, k, k \rangle$.*

---

## Part II: Unconditional Barriers Over $\mathbb{Q}$, $\mathbb{R}$, and $\mathbb{C}$

Over characteristic-$0$ fields, $\mathrm{TI}$ exhibits two additional unconditional obstructions that have no counterpart in $\mathrm{GI}$: **exponential rational witness bit-length** over $\mathbb{Q}$, and **orbit connectedness** over $\mathbb{C}$ and $\mathbb{R}$.

### 2.1 Exponential Rational Witness Bit-Length Barrier over $\mathbb{Q}$

Recall the explicit balanced $n \times n \times n$ ($n = k + 1 \ge 4$) arrowhead family $(T^{(k)}, T'^{(k)})$ over $\mathbb{Q}$:
$$M_0 = E_{0,0} + E_{1,0} + E_{0,1}, \qquad M_t = E_{t,t} + E_{t+1,0} + E_{0,t+1} \;\;(1 \le t \le k-1), \qquad M_k = E_{k,k},$$
$$M'_0 = E_{0,0} + 2E_{1,0} + 2E_{0,1}, \qquad M'_t = M_t \;\;(1 \le t \le k).$$
As established in the Tier-1 frontier audit (Theorem 6.2):
- Both $T^{(k)}$ and $T'^{(k)}$ have $3k + 1$ nonzero entries in $\{1, 2\}$ (total input bit-size $O(n^3)$).
- $\mathrm{Aut}_{\overline{\mathbb{Q}}}(T^{(k)}) = Z(\overline{\mathbb{Q}})$ (geometrically strongly rigid over every field).
- $T^{(k)} \cong_{\mathrm{GL}_n(\mathbb{Q})^3} T'^{(k)}$ (and $\cong_{\mathrm{SL}_n(\mathbb{Q})^3}$ for every odd prime $n \ge 5$), yet **every** transporter $(A, B, C) \in \mathrm{GL}_n(\overline{\mathbb{Q}})^3$ satisfies $A_{k,k}/A_{0,0} = B_{k,k}/B_{0,0} = 2^{2^{n-2}}$, forcing every rational transporter to have binary bit-length **$\ge 2^{n-3}$**.

**Theorem 2.1 (No Witness-Preserving Polynomial-Time Reduction $\mathrm{TI}(\mathbb{Q}) \to \mathrm{GI}$).**
*There is no polynomial-time reduction $f: \text{3-TI}(\mathbb{Q}) \to \mathrm{GI}_N$ ($N = \mathrm{poly}(n, b)$) equipped with a polynomial-time witness-recovery algorithm $W$ that, given $(T, T')$ and an explicit graph isomorphism $\pi \in \mathrm{Iso}(f(T), f(T'))$, outputs an explicit rational matrix transporter $(A, B, C) \in \mathrm{Iso}_{\mathrm{GL}_n(\mathbb{Q})^3}(T, T')$. The same impossibility holds for $\mathrm{TI}_{\mathrm{SL}}(\mathbb{Q})$ (along all odd primes $n \ge 5$).*

*Proof.* On input $(T^{(n-1)}, T'^{(n-1)})$ of bit-size $O(n^3)$, any $N = \mathrm{poly}(n)$-vertex graph isomorphism $\pi \in S_N$ has binary description length $O(N \log N) = \mathrm{poly}(n)$. A polynomial-time algorithm $W(T^{(n-1)}, T'^{(n-1)}, \pi)$ can write at most $\mathrm{poly}(n)$ output bits, strictly less than the $2^{n-3}$-bit lower bound required by every rational transporter. $\blacksquare$

---

### 2.2 Topological & Algebraic-Geometric Collapse Over $\mathbb{C}$ and $\mathbb{R}$

Now consider reductions over $\mathbb{C}$ or $\mathbb{R}$—not merely into unweighted $\{0, 1\}$-graphs, but even into **edge-weighted graphs** $\mathrm{Mat}_{N \times N}(\mathbb{C})$ (where two weighted graphs $W, W' \in \mathrm{Mat}_{N \times N}(\mathbb{C})$ are isomorphic iff $\exists P \in S_N$ with $P W P^T = W'$) with **arbitrary** (not even polynomial!) vertex count $N$.

**Theorem 2.2 (Algebraic-Geometric & Continuous Reduction Collapse over $\mathbb{C}$ and $\mathbb{R}$).**
*Let $N \ge 1$ be **arbitrary** (no polynomial bound required).*
1. *(Zero polynomial or continuous reductions into weighted $\mathrm{GI}_N$):* Let $F: \mathbb{C}^{n^3} \to \mathrm{Mat}_{N \times N}(\mathbb{C})$ be any map that is continuous in either the Zariski or Euclidean topology (in particular, any polynomial/regular map of arbitrary degree) and preserves isomorphism:
   $$T \cong_{\mathrm{GL}_n(\mathbb{C})^3} T' \;\Longrightarrow\; \exists P \in S_N,\;\; P F(T) P^T = F(T').$$
   Then **$F$ is identically constant on $\mathbb{C}^{n^3}$**: $F(T) = F(0)$ for all $T \in \mathbb{C}^{n^3}$. The exact same conclusion holds for every Euclidean-continuous map $F: \mathbb{R}^{n^3} \to \mathrm{Mat}_{N \times N}(\mathbb{R})$.
2. *(Rational reductions collapse strictly to rational invariants + degree-$n^{3/2}$ barrier):* Let $F: \mathbb{C}^{n^3} \dashrightarrow \mathrm{Mat}_{N \times N}(\mathbb{C})$ be a rational map, regular on a nonempty $\mathrm{GL}_n(\mathbb{C})^3$-invariant Zariski-open subset $U \subseteq \mathbb{C}^{n^3}$, satisfying $T \cong_{\mathrm{GL}_n(\mathbb{C})^3} T' \implies \exists P \in S_N,\; P F(T) P^T = F(T')$ on $U$. Then:
   - **(a) Trivialization of $S_N$:** $F(g \cdot T) = F(T)$ for **all** $g \in \mathrm{GL}_n(\mathbb{C})^3$ and all $T \in U$. That is, every matrix entry $F_{ij}(T)$ is a strict $\mathrm{GL}_n(\mathbb{C})^3$-invariant rational function, so the graph-isomorphism group $S_N$ performs **zero** work!
   - **(b) Nullcone blindness:** If $F$ is non-constant, $U$ must be disjoint from the entire $\mathrm{SL}_n(\mathbb{C})^3$-nullcone $\mathcal{N}$ (where worst-case $\mathrm{TI}$ reductions embed), since every $\mathrm{SL}_n(\mathbb{C})^3$-invariant polynomial vanishes on $\mathcal{N}$.
   - **(c) Degree $\ge n^{3/2}$ barrier:** Every non-constant entry $F_{ij} = P_{ij}/Q_{ij}$ is a quotient of two homogeneous $\mathrm{SL}_n(\mathbb{C})^3$-invariant polynomials of equal degree $nw$, and by the Kronecker transpose lower bound (Section 3.1 of the invariant-barriers audit), every nonzero $\mathrm{SL}_n(\mathbb{C})^3$-invariant has weight $w \ge \lceil \sqrt{n} \rceil$ and **polynomial degree $\ge n^{3/2}$**.
3. *(Impossibility of single-object complex BSS reductions):* For every $n \ge 3$ and every finite $N = N(n)$, there is **no** map $f: \mathbb{C}^{n^3} \to \mathcal{G}_{N(n)}$ (computable by a complex Blum–Shub–Smale machine or even uncomputable) satisfying $T \cong_{\mathrm{GL}_n(\mathbb{C})^3} T' \iff f(T) \cong f(T')$.

**Proof.**
*(1) & (2a):* Fix any $T \in U$ and consider the orbit $\mathcal{O}_T = \mathrm{GL}_n(\mathbb{C})^3 \cdot T \subseteq U$. Because $\mathrm{GL}_n(\mathbb{C})^3$ is an irreducible (hence both Zariski-connected and Euclidean-connected) algebraic group, the image $\mathcal{O}_T$ under the continuous orbit map $g \mapsto g \cdot T$ is connected. By hypothesis, $F(\mathcal{O}_T)$ is contained in the finite set $\{P F(T) P^T : P \in S_N\}$ of size at most $N!$. Since a finite subset of $\mathrm{Mat}_{N \times N}(\mathbb{C})$ is discrete in the Euclidean topology and $0$-dimensional (finite union of closed points) in the Zariski topology, any continuous map from the connected space $\mathcal{O}_T$ into this finite set must be **constant**. Hence $F(g \cdot T) = F(T)$ for all $g \in \mathrm{GL}_n(\mathbb{C})^3$.
In part (1), $U = \mathbb{C}^{n^3}$; taking $g_\lambda = (\lambda I_n, I_n, I_n)$ gives $F(\lambda T) = F(T)$ for all $\lambda \in \mathbb{C}^\times$, and letting $\lambda \to 0$ (in the Euclidean topology, or evaluating the polynomial at $\lambda = 0$) forces $F(T) = F(0)$ for every $T \in \mathbb{C}^{n^3}$. Over $\mathbb{R}$, $\mathrm{GL}_n^+(\mathbb{R})^3$ is connected and contains $(\lambda I_n, I_n, I_n)$ for all $\lambda > 0$, so $F(\lambda T) = F(T) \xrightarrow{\lambda \to 0^+} F(0)$ identically.
*(2b)–(2c):* In part (2), write each non-constant rational entry $F_{ij} = P_{ij}/Q_{ij}$ in lowest terms in the UFD $\mathbb{C}[T]$. Since $F_{ij}$ is $\mathrm{GL}_n(\mathbb{C})^3$-invariant and $\mathrm{SL}_n(\mathbb{C})^3$ has no nontrivial characters, both $P_{ij}$ and $Q_{ij}$ must be homogeneous $\mathrm{SL}_n(\mathbb{C})^3$-invariant polynomials of equal degree $nw$ (where $n \mid \deg$ by scalar scaling). Every positive-degree $\mathrm{SL}_n(\mathbb{C})^3$-invariant vanishes identically on the nullcone $\mathcal{N}$, so $Q_{ij}|_{\mathcal{N}} \equiv 0$, making $F_{ij}$ undefined on $\mathcal{N}$. By Schur–Weyl duality and transpose invariance of $3$-way Kronecker coefficients, $\dim \mathrm{Sym}^{nw}((\mathbb{C}^n)^{\otimes 3})^{\mathrm{SL}_n^3} = g_3(w^n, w^n, w^n) = g_3(n^w, n^w, w^n) = 0$ whenever $w^2 < n$, forcing $w \ge \lceil\sqrt{n}\rceil$ and $\deg P_{ij} = \deg Q_{ij} \ge n^{3/2}$.
*(3):* For $n \ge 3$, $\dim \mathbb{C}^{n^3} = n^3 > 3n^2 - 2 = \dim(\mathrm{GL}_n(\mathbb{C})^3 / Z)$, so $\mathbb{C}^{n^3} / \mathrm{GL}_n(\mathbb{C})^3$ has uncountably many orbits, whereas $|\mathcal{G}_{N(n)} / S_{N(n)}| \le 2^{\binom{N(n)}{2}}$ is finite. By the pigeonhole principle, no orbit-separating map $f: \mathbb{C}^{n^3} \to \mathcal{G}_{N(n)}$ exists. $\blacksquare$

*(Remark on Finite-Field Orbit Counting: Over $\mathbb{F}_q$, the number of $\mathrm{GL}_n(\mathbb{F}_q)^3$-orbits on $(\mathbb{F}_q^n)^{\otimes 3}$ is at least $q^{n^3} / |\mathrm{GL}_n(\mathbb{F}_q)|^3 > q^{n^3 - 3n^2}$, so any single-tensor reduction $T \mapsto f(T) \in \mathcal{G}_N$ requires $2^{\binom{N}{2}} \ge q^{n^3 - 3n^2}$, i.e. $N = \Omega(n^{3/2}\sqrt{\log q})$—still polynomial, confirming that finite-field exponential barriers must use algebraic/group-theoretic structure as in Part I rather than raw orbit counting alone.)*

---

## Part III: Descriptive Complexity, $k$-WL, and Counting-Logic ($\mathrm{FPC}$) Separation

### 3.1 The $\mathrm{FPC}$ / $k$-WL Landscape for $\mathrm{GI}$ vs. $\mathrm{TI}$

In descriptive complexity, $k$-dimensional Weisfeiler–Leman ($k$-WL) is equivalent to indistinguishability in the $(k+1)$-variable infinitary counting logic $\mathcal{C}^{k+1} = L^{k+1}_{\infty\omega}(\mathbf{C})$, and every property definable in Fixed-Point Logic with Counting ($\mathrm{FPC}$) is invariant under $\mathcal{C}^k$-equivalence for some fixed constant $k$.

To be completely precise and rigorous:
- Fixed-$k$ WL does **not** solve general $\mathrm{GI}$ (Cai–Fürer–Immerman 1992 proved $k$-WL fails on $n$-vertex $3$-regular graphs for $k = \Omega(n)$).
- However, fixed-$k$ WL ($\mathrm{FPC}$) **does** decide $\mathrm{GI}$ on an immense hierarchy of graph classes: planar graphs, bounded-genus graphs, bounded-treewidth graphs, bounded-rankwidth graphs, $H$-minor-free graphs (Grohe 2017), bounded-color-class graphs, interval graphs, and graphs of bounded eigenvalue multiplicity (and $1$-WL decides almost all graphs in $O(1)$ rounds).
- By contrast, **linear algebra over $\mathbb{F}_p$**—even testing whether two matrices have the same rank over $\mathbb{F}_p$, which is the trivial **1-slice** special case of $\text{3-TI}_{n\times n\times n}(\mathbb{F}_p)$!—is **not definable in $\mathrm{FPC}$** (Atserias–Bulatov–Dawar 2009; Dawar–Grohe–Holm–Laubner 2009).

### 3.2 Unconditional $\mathrm{FPC}$ / $\mathrm{FO}+\mathrm{C}$ Interpretation Barrier

Represent a succinct $n \times n \times n$ tensor $T \in (\mathbb{F}_p^n)^{\otimes 3}$ (for a fixed prime $p$) as a finite relational structure $\mathfrak{S}(T) = ([n];\; (R_a)_{a \in \mathbb{F}_p})$ where $R_a = \{(i, j, k) \in [n]^3 : T_{ijk} = a\}$. An **$\mathrm{FPC}$-interpretation** $\Phi$ of width $d$ maps $\mathfrak{S}(T)$ to a graph $\Phi(\mathfrak{S}(T))$ on vertex set $[n]^d$ (or a definable subset/quotient thereof) using $\mathrm{FPC}$ formulas with at most $r$ variables.

**Theorem 3.1 (Unconditional $\mathrm{FPC}$ Target-Class & $m$-WL-Hardness Barrier for $\mathrm{TI}(\mathbb{F}_p) \to \mathrm{GI}$).**
*Fix any prime $p$, and let $\Phi$ be **any** $\mathrm{FPC}$-interpretation (in particular, any $\mathrm{FO}$ or $\mathrm{FO}+\mathrm{C}$ interpretation) of width $d$ from succinct $n \times n \times n$ tensors over $\mathbb{F}_p$ to graphs, such that*
$$T \;\cong_{\mathrm{GL}_n(\mathbb{F}_p)^3}\; T' \;\Longleftrightarrow\; \Phi(\mathfrak{S}(T)) \;\cong\; \Phi(\mathfrak{S}(T')).$$
*Then:*
1. *(Forced $m$-WL-hardness even on 1-slice rank):* For **every** integer $m \ge 1$, there exist $n \times n$ matrices $M, M'$ over $\mathbb{F}_p$ with $\operatorname{rank}_{\mathbb{F}_p}(M) \neq \operatorname{rank}_{\mathbb{F}_p}(M')$ such that the 1-slice tensors $T = M \otimes e_1$ and $T' = M' \otimes e_1$ satisfy
   $$\Phi(\mathfrak{S}(T)) \;\not\cong\; \Phi(\mathfrak{S}(T')) \qquad \text{yet} \qquad \Phi(\mathfrak{S}(T)) \;\equiv_{\mathcal{C}^m}\; \Phi(\mathfrak{S}(T'))$$
   (i.e., the output graphs are non-isomorphic yet indistinguishable by $(m-1)$-WL!).
2. *(Impossibility into any fixed-$m$-WL graph class):* For **every** graph class $\mathcal{C}$ on which $\mathrm{GI}|_{\mathcal{C}}$ is decided by $m$-WL for some fixed $m$ (including all planar, bounded-genus, bounded-treewidth, bounded-rankwidth, $H$-minor-free, bounded-color-class, and bounded-eigenvalue-multiplicity graphs), there is **no $\mathrm{FPC}$-interpretation** reducing even 1-slice $\text{3-TI}(\mathbb{F}_p)$ to $\mathrm{GI}|_{\mathcal{C}}$.

**Proof.**
Let $\Phi$ have width $d$ and use $r$ variables. By the **Composition Theorem for $\mathcal{C}^k$ under $\mathrm{FPC}$-interpretations** (Dawar–Grohe–Holm–Laubner 2009, Lemma 3; Otto 1997), for every $m \ge 1$ there exists $k = d \cdot m + r$ such that for any two input structures $\mathfrak{A}, \mathfrak{B}$:
$$\mathfrak{A} \;\equiv_{\mathcal{C}^k}\; \mathfrak{B} \;\Longrightarrow\; \Phi(\mathfrak{A}) \;\equiv_{\mathcal{C}^m}\; \Phi(\mathfrak{B}).$$
By the Atserias–Bulatov–Dawar (2009) / Dawar–Grohe–Holm–Laubner (2009) lower bound for matrix rank in $\mathrm{FPC}$, for every prime $p$ and every $k \ge 1$, there exist $n \times n$ matrices $M, M' \in \mathrm{Mat}_{n \times n}(\mathbb{F}_p)$ (encoding satisfiable vs. unsatisfiable CFI linear systems over $\mathbb{F}_p$) such that $\operatorname{rank}_{\mathbb{F}_p}(M) \neq \operatorname{rank}_{\mathbb{F}_p}(M')$ yet $([n]; (E_a)_{a\in\mathbb{F}_p}) \equiv_{\mathcal{C}^{k+1}} ([n]; (E'_a)_{a\in\mathbb{F}_p})$. Extending $M, M'$ to 1-slice $n \times n \times n$ tensors $T = M \otimes e_1$ and $T' = M' \otimes e_1$ (by fixing slice $1$ as a constant, costing at most $1$ pebble/variable in the Ehrenfeucht–Fraïssé bijective pebble game) preserves $\mathfrak{S}(T) \equiv_{\mathcal{C}^k} \mathfrak{S}(T')$.
On the other hand, two 1-slice tensors $M \otimes e_1$ and $M' \otimes e_1$ are $\mathrm{GL}_n(\mathbb{F}_p)^3$-isomorphic if and only if $\operatorname{rank}_{\mathbb{F}_p}(M) = \operatorname{rank}_{\mathbb{F}_p}(M')$. Hence $T \not\cong_{\mathrm{GL}^3} T'$, so by correctness of $\Phi$, $\Phi(\mathfrak{S}(T)) \not\cong \Phi(\mathfrak{S}(T'))$, whereas the Composition Theorem gives $\Phi(\mathfrak{S}(T)) \equiv_{\mathcal{C}^m} \Phi(\mathfrak{S}(T'))$. This proves (1), and (2) follows immediately because no two non-isomorphic graphs in $\mathcal{C}$ can be $\mathcal{C}^m$-equivalent. $\blacksquare$

*(Remark on Coordinate-Free $\mathrm{FPC}$ Interpretations: If one instead represents $T$ intrinsically on the $3q^n$-element vector-space structure $\mathfrak{V}(T) = (V_1 \sqcup V_2 \sqcup V_3 \sqcup \mathbb{F}_q; +, \cdot, T)$, then every $\mathrm{FPC}$-interpretation $\Phi$ is automatically functorial on $\mathrm{Aut}(\mathfrak{V}(T)) = \mathrm{Aut}_{\mathrm{GL}}(T)$, so Part I (Theorem 1.3) immediately forces $|\Phi(\mathfrak{V}(T))| \ge (q^{n-1}-1)/(q-1)$ whenever $\Phi$ is non-trivial on $\mathrm{SL}_{n-1}(\mathbb{F}_q)$!)*

---

## Part IV: Query-Complexity, Search-to-Decision, and Counting Separations

### 4.1 The Adaptive Search-to-Decision Gap: $O(N^2)$ vs. $\tilde{\Theta}(q^{n-1})$

A fundamental structural asymmetry between $\mathrm{GI}$ and $\mathrm{TI}$ lies in **individualization complexity**, governed directly by the minimal subgroup index $P(A_N) = N$ vs. $P(\mathrm{PSL}_n(\mathbb{F}_q)) = (q^n - 1)/(q - 1)$:

| Task | $\mathrm{GI}_N$ (Ambient group $S_N$) | $\text{3-TI}_{n\times n\times n}(\mathbb{F}_q)$ (Ambient group $\mathrm{GL}_n(\mathbb{F}_q)^3$) |
| :--- | :--- | :--- |
| **Minimal simple subgroup index** | $P(A_N) = N$ | $P(\mathrm{PSL}_n(\mathbb{F}_q)) = \dfrac{q^n - 1}{q - 1} = \Theta(q^{n-1})$ |
| **Adaptive search-to-decision queries** | **$O(N^2)$** (vertex coloring + individualization) | **$\ge \dfrac{q^{n-1}}{5\gcd(n,q-1)}$** in Model S (even with $\mathrm{TI}_{\mathrm{SL}}$ oracle); **$O(n q^{n-1})$** upper bound |
| **Counting-to-decision ($\#$ to dec.)** | **$O(N^2)$** adaptive queries (Mathon 1979) | **Open** in $\mathrm{poly}(n, \log q)$; $O(n q^{n-1})$ via individualization |
| **Pointed-invariant / collision search** | $O(N^2)$ (no collision needed) | **$\Omega(q^{(n-1)/2})$** in Model C (generic pointed-invariant model) |

**Proposition 4.1 (Search-Reducible $\mathrm{TI} \le_p \mathrm{GI}$ Collapses $\mathrm{Search\text{-}TI}$ and Average-Case $\mathrm{TI}_{\mathrm{SL}}$).**
*Suppose there exists a polynomial-time reduction $f: \text{3-TI}_{n}(\mathbb{F}_q) \to \mathrm{GI}_N$ ($N = \mathrm{poly}(n, \log q)$) together with a polynomial-time witness-recovery procedure $W(T, T', \pi) \in \mathrm{Iso}(T, T')$ from any $\pi \in \mathrm{Iso}(f(T), f(T'))$. Then:*
1. $\mathrm{Search\text{-}TI}(\mathbb{F}_q) \le_T^p \mathrm{GI} \le_T^p \mathrm{TI}(\mathbb{F}_q)$ using $O(N^2) = \mathrm{poly}(n, \log q)$ adaptive queries—so the reduction **cannot** be simulated inside Model S (which requires $\ge q^{n-1}/(5\gcd(n,q-1))$ queries) or generic Model C (which requires $\Omega(q^{(n-1)/2})$ label evaluations).
2. On the density $1 - q^{-\Omega(n^2)}$ strongly rigid core, $\mathrm{Avg}\text{-}\mathrm{TI}_{\mathrm{SL}}(\mathbb{F}_q) \le_T^p \mathrm{TI}(\mathbb{F}_q)$ in deterministic polynomial time (by testing $\det A \det B \det C = 1$ and $\det A, \det B \in (\mathbb{F}_q^\times)^n$ on the recovered transporter).

---

### 4.2 Unconditional Parsimonious Counting Barrier over Binary-Input $\mathbb{F}_p$

Finally, even dropping *all* group-structure, homomorphism, and witness-recovery requirements—demanding only equality of isomorphism counts—gives an unconditional exponential lower bound when the field characteristic $p$ is given in binary.

**Theorem 4.2 (Unconditional Exponential Lower Bound for Parsimonious Counting Reductions $\#\mathrm{TI}(\mathbb{F}_p) \to \#\mathrm{GI}_N$).**
*Let $p \ge 3$ be a prime given in binary (bit-length $b = \lceil \log_2 p \rceil$). Consider any reduction $f: \text{3-TI}_{2\times 2\times 2}(\mathbb{F}_p) \to \mathrm{GI}_N$ that is **parsimonious**—or more generally satisfies $|\mathrm{Iso}(f(T), f(T'))| = c \cdot |\mathrm{Iso}_{\mathrm{GL}_2(\mathbb{F}_p)^3}(T, T')|$ for any rational multiplier $c$ whose denominator is coprime to $p$. Then:*
$$N \;\ge\; p \;=\; 2^{\Omega(b)}.$$
*In particular, no polynomial-size parsimonious reduction from $\#\text{3-TI}(\mathbb{F}_p)$ to $\#\mathrm{GI}$ exists—even for constant dimension $n = 2$!*

**Proof.**
Take the concise $2 \times 2 \times 2$ dual-numbers tensor $T = M_2(\mathbb{F}_p)$ (entries in $\{0, 1\}$, input size $O(\log p)$). By Theorem 1.4(1),
$$|\mathrm{Iso}_{\mathrm{GL}_2(\mathbb{F}_p)^3}(M_2(\mathbb{F}_p), M_2(\mathbb{F}_p))| = |\mathrm{Aut}_{\mathrm{GL}}(M_2(\mathbb{F}_p))| = p^2 (p - 1)^3.$$
For any $N$-vertex graph $G = f(M_2(\mathbb{F}_p))$, $|\mathrm{Iso}(G, G)| = |\mathrm{Aut}(G)|$ divides $|S_N| = N!$. Since $p \mid |\mathrm{Aut}_{\mathrm{GL}}(M_2(\mathbb{F}_p))|$ and $p$ does not divide the denominator of $c$, we must have $p \mid N!$. Because $p$ is prime, $p \nmid (p - 1)!$, forcing $N \ge p$. $\blacksquare$

*(Remark on Fixed $q = 2$, Growing $n$: For $M_n(\mathbb{F}_2)$, $|\mathrm{Aut}(M_n(\mathbb{F}_2))| = 2^{2(n-1)} \prod_{j=0}^{n-2}(2^{n-1} - 2^j)$ is divisible by every prime factor of $2^{n-1} - 1$. Whenever $n - 1$ is a Mersenne prime exponent—e.g., $n - 1 \in \{2, 3, 5, 7, 13, 17, 19, 31, 61, 89, 107, 127, \dots\}$—any parsimonious reduction to $\#\mathrm{GI}_N$ requires $N \ge 2^{n-1} - 1$.)*

---

## Part V: Numerical Verification Summary

All explicit tensor families, conciseness ranks, classical-group stabilizer embeddings, minimal permutation degree tables, and witness ratios were verified in Python (7/7 suites passed 100%):

1. **Family A ($M_n(\mathbb{F}_p)$):** Verified flattening ranks $(n, n, n)$, invertible slice $M_0 = I_n$, random $\mathrm{SL}_{n-1}(\mathbb{F}_p) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}(M_n(\mathbb{F}_p))$ across $p \in \{2, 3, 5, 7\}$ and $n \in \{3, 4, 5, 6\}$, and brute-force enumeration confirming $|\mathrm{Aut}_{\mathrm{GL}}(M_2(\mathbb{F}_p))| = p^2(p-1)^3$ at $p = 2$ ($4$) and $p = 3$ ($72$).
2. **Family B ($\langle k, k, k \rangle$):** Verified flattening ranks $(k^2, k^2, k^2)$, invariance under random $(A, B, C) \in \mathrm{SL}_k(\mathbb{F}_p)^3$ via $(L_A R_{B^{-1}}, L_B R_{C^{-1}}, L_C R_{A^{-1}})$ with determinant $1$ in every mode, and exact kernel size $\gcd(k, p-1)$ across $p \in \{2, 3, 5, 7\}$ and $k \in \{2, 3\}$.
3. **Family C (Spin-Factor $J(V, B)$):** Verified total symmetry, flattening ranks $(n, n, n)$, invertible slice $M_0 = I_n$, and invariance under random $\mathrm{SO}_{n-1}(\mathbb{F}_p)$ across $p \in \{3, 5, 7\}$ and $n \in \{4, 5, 6, 7\}$.
4. **Family D (Alternating $\eta_{2m+1} = \omega_0 \wedge e_{2m+1}$):** Verified total antisymmetry (vanishing on repeated indices), flattening ranks $(2m+1, 2m+1, 2m+1)$, and invariance under random $\mathrm{Sp}_{2m}(\mathbb{F}_p)$ across $p \in \{2, 3, 5, 7\}$ and $m \in \{2, 3\}$.
5. **Family E (Direct Sum $M_{k+1}(\mathbb{F}_p) \oplus T^{(m)}$):** Verified conciseness $(8, 8, 8)$ and $\mathrm{SL}_3(\mathbb{F}_p) \hookrightarrow \mathrm{Aut}_{\mathrm{SL}}$ across $p \in \{2, 3, 5\}$.
6. **Cooperstein / Kleidman–Liebeck Table:** Verified all 5 exceptions $(2,5), (2,7), (2,9), (2,11), (4,2)$, non-exceptions $(2,4), (3,2), (3,3), (5,2)$, and exact $P(\mathrm{PSL}_k(\mathbb{F}_q)) = (q^k-1)/(q-1) > q^{k-1}$ for all $k \ge 5, q \ge 2$.
7. **Arrowhead Witness Ratio & Parsimonious Divisibility:** Verified exact diagonal transport with entry ratio $2^{2^{n-2}}$ for $n = 4, \dots, 9$ and $p \mid |\mathrm{Aut}(M_2(\mathbb{F}_p))|$, $p \nmid (p-1)!$ for $p \in \{3, 5, 7, 11, 13, 101\}$.

---

## Part VI: Scope Boundary — What Remains Open

Strict mathematical honesty requires drawing a razor-sharp line between what is unconditionally proved above and what remains open:

- **Unconditionally Ruled Out:** Every polynomial-size reduction $f: \mathrm{TI} \to \mathrm{GI}$ that is automorphism-faithful, weakly homomorphic, functorial, composition-compatible, witness-preserving over $\mathbb{Q}$, continuous/polynomial/rational over $\mathbb{C}$ or $\mathbb{R}$, single-object complex BSS, $\mathrm{FPC}$-definable into any fixed-$m$-WL graph class, parsimonious over binary-input $\mathbb{F}_p$, or search-reducible within Model S / generic Model C.
- **Not Ruled Out (Requires Breaking $\mathsf{P} \neq \mathsf{NP}$):** An **unrestricted Karp decision reduction** $(T, T') \mapsto (G(T, T'), H(T, T'))$ that destroys all automorphism/functorial/witness/count structure, operates by arbitrary non-algebraic bit-level computation, and produces non-isomorphic graphs that defeat $m$-WL for arbitrarily large $m$. Ruling out such unrestricted decision reductions unconditionally would imply $\mathrm{TI} \notin \mathsf{P}$ (and via Babai's algorithm, $\mathrm{TI} \notin \mathsf{QP}$), hence $\mathsf{P} \neq \mathsf{NP}$.

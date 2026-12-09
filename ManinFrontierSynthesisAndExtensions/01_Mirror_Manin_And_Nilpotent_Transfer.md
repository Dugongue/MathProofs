# Mirror Manin: Determinant Obstructions, Unmarked Algebraic Universality, and Nilpotent Equation Transfer

This document establishes rigorous, self-contained proofs for four interconnected themes:
1. The exact determinant-coset obstruction, character-restricted orbit structure, and partial algorithmic closures for Tensor Isomorphism ($\mathrm{TI}$) versus Special-Linear Tensor Isomorphism ($\mathrm{TI}_{\mathrm{SL}}$).
2. A sparse-weight extension theorem for small representations of $\mathrm{SL}_n(\mathbb{F}_q)$ and the resulting no-go theorem for split bounded-arity multilinear $\mathrm{SL}$-enforcement networks.
3. Unmarked $\mathrm{TI}$-completeness for commutative split local algebras with $J^3 = 0$ in **all** characteristics, together with Morita, derived Morita, and formal DGA quasi-isomorphism consequences.
4. The **Universal Nilpotent Equation Equivalence Law** for the Heisenberg group $H_3(R)$, Heisenberg Lie algebra $\mathfrak{h}_3(R)$, and strictly upper-triangular associative algebra $\mathfrak{n}_3(R)$ over arbitrary commutative unital rings $R$, and the immediate transfer of the entire Paper 6 decidability frontier to these nilpotent structures.

Status tags: `PROVED` (complete self-contained proof here), `PROVED-MOD-CITED` (complete proof modulo explicitly cited external theorems or Paper 6 results), `OPEN` (unresolved problem with documented obstruction).

---

## 1. Determinant-Coset Obstructions and Partial Closures for $\mathrm{TI}$ vs. $\mathrm{TI}_{\mathrm{SL}}$

Fix a field $K$ (when complexity statements are made, $K = \mathbb{F}_q$ is a fixed finite field of order $q$, with $m = q - 1$, and tensors are presented by explicit dense structure constants).

For finite-dimensional $K$-vector spaces $U, V, W$ of dimensions $a, b, c > 0$, we work either in the **covariant tensor convention** $T \in U \otimes V \otimes W$ under $G = \mathrm{GL}(U) \times \mathrm{GL}(V) \times \mathrm{GL}(W)$ acting by $(P,Q,R)\cdot T = (P \otimes Q \otimes R)(T)$, or in the **bilinear map convention** $B \colon U \times V \to W$ where $(P,Q,R)$ transports $B$ to $B'$ iff $B'(Pu, Qv) = R B(u,v)$. Passing between conventions dualizes $U$ and $V$ (inverting their determinants); determinant-one conditions are identical in both conventions. Let $G_{\mathrm{SL}} = \mathrm{SL}(U) \times \mathrm{SL}(V) \times \mathrm{SL}(W) = \ker(\delta)$, where
$$\delta \colon G \longrightarrow A := (K^\times)^3, \qquad \delta(P,Q,R) = (\det P, \det Q, \det R).$$

### Theorem 1.1 (Determinant-Coset Obstruction and $\mathrm{TI} \le_T^P \mathrm{TI}_{\mathrm{SL}}$) [`PROVED`]
Let $T, S \in U \otimes V \otimes W$, let $H_T = \mathrm{Stab}_G(T)$, and let $D_T = \delta(H_T) \le A$.
1. If $g_0 \in G$ satisfies $g_0 \cdot T = S$, then the set of determinant labels of all transporters from $T$ to $S$ is the coset $\delta(g_0) D_T \subseteq A$. In particular, $T$ and $S$ are $G_{\mathrm{SL}}$-equivalent if and only if $\delta(g_0)^{-1} \in D_T$.
2. The $G_{\mathrm{SL}}$-orbits contained in the $G$-orbit $G \cdot T$ are in canonical bijection with the quotient group $A / D_T$.
3. Over a fixed finite field $\mathbb{F}_q$, $\mathrm{TI} \le_T^P \mathrm{TI}_{\mathrm{SL}}$ via at most $(q-1)^3$ non-adaptive oracle queries.

**Proof.**
1. Any $g \in G$ satisfies $g \cdot T = S = g_0 \cdot T$ iff $g_0^{-1} g \in H_T$, i.e., $g \in g_0 H_T$. Applying the homomorphism $\delta$ yields $\delta(g_0 H_T) = \delta(g_0) D_T$. Since $G_{\mathrm{SL}} = \ker(\delta)$, there exists $g \in g_0 H_T \cap G_{\mathrm{SL}}$ iff $1 \in \delta(g_0) D_T$, iff $\delta(g_0)^{-1} \in D_T$.
2. The map $G \cdot T \to A / D_T$ sending $g \cdot T \mapsto \delta(g) D_T$ is well-defined (if $g \cdot T = g' \cdot T$ then $g^{-1} g' \in H_T$ so $\delta(g)^{-1}\delta(g') \in D_T$), surjective (since $\delta \colon G \to A$ is surjective), and constant on $G_{\mathrm{SL}}$-orbits. By (1), two elements $g \cdot T$ and $g' \cdot T$ have the same image iff $\delta(g^{-1}g') \in D_T$, iff they lie in the same $G_{\mathrm{SL}}$-orbit.
3. For each $a = (a_1, a_2, a_3) \in (\mathbb{F}_q^\times)^3$, fix a triple of diagonal matrices $d_a \in G$ with $\delta(d_a) = a$. Then $T$ and $S$ are $G$-equivalent iff there exists $a \in (\mathbb{F}_q^\times)^3$ such that $T$ and $d_a^{-1} \cdot S$ are $G_{\mathrm{SL}}$-equivalent (since any $g \in G$ factors as $d_{\delta(g)} \cdot g_1$ with $g_1 \in G_{\mathrm{SL}}$). For fixed $q$, there are $(q-1)^3 = O(1)$ queries. $\square$

---

### Theorem 1.2 (Scalar Balancing Smith Normal Form and Parity Table) [`PROVED`]
Let $T \in V_1 \otimes \dots \otimes V_k$ be a $k$-tensor over a field $K$ with $\dim V_i = n_i \ge 1$. Consider the scalar balancing subgroup
$$Z_{\mathrm{bal}} = \{(\lambda_1 I_{V_1}, \dots, \lambda_k I_{V_k}) : \lambda_1 \cdots \lambda_k = 1\} \le \mathrm{Stab}_{\prod \mathrm{GL}(V_i)}(T).$$
For $1 \le j \le k-1$, let $\Delta_j = \gcd\bigl\{\prod_{i \in I} n_i : I \subseteq \{1,\dots,k\},\, |I| = j\bigr\}$ (with $\Delta_0 = 1$), and set $s_j = \Delta_j / \Delta_{j-1}$. Then
$$(K^\times)^k / \delta(Z_{\mathrm{bal}}) \cong K^\times \times \prod_{j=1}^{k-1} K^\times / (K^\times)^{s_j}.$$
In particular, for $k = 3$ over $K = \mathbb{F}_3$ (where $K^\times = \{\pm 1\} \cong \mathbb{Z}/2\mathbb{Z}$), the residual dimension $\dim_{\mathbb{F}_2}\bigl((\mathbb{F}_3^\times)^3 / \delta(Z_{\mathrm{bal}})\bigr)$ is:
- $1$ if at least two of $n_1, n_2, n_3$ are odd (when all three are odd, $\delta(Z_{\mathrm{bal}})$ is the even-parity plane, leaving only the total sign $\det P \det Q \det R$);
- $2$ if exactly one of $n_1, n_2, n_3$ is odd;
- $3$ if all three of $n_1, n_2, n_3$ are even.

**Proof.**
Parametrize $Z_{\mathrm{bal}}$ by $(\lambda_1, \dots, \lambda_{k-1}) \in (K^\times)^{k-1}$ with $\lambda_k = (\lambda_1 \cdots \lambda_{k-1})^{-1}$. Then $\delta \colon (K^\times)^{k-1} \to (K^\times)^k$ is the homomorphism induced by the $k \times (k-1)$ integer matrix
$$M = \begin{pmatrix} n_1 & 0 & \cdots & 0 \\ 0 & n_2 & \cdots & 0 \\ \vdots & & \ddots & \vdots \\ 0 & 0 & \cdots & n_{k-1} \\ -n_k & -n_k & \cdots & -n_k \end{pmatrix}.$$
We compute the $j \times j$ minors of $M$ for $1 \le j \le k-1$:
- If a $j \times j$ submatrix uses only rows from $\{1,\dots,k-1\}$, say row set $S$ and column set $C$ ($|S|=|C|=j$), its determinant is $\pm \prod_{i \in S} n_i$ when $S = C$, and $0$ otherwise.
- If it uses row set $S \subseteq \{1,\dots,k-1\}$ of size $j-1$ together with row $k$, and column set $C$ of size $j$, then any column in $S \setminus C$ produces a zero row; hence a nonzero determinant requires $S \subset C$, say $C = S \cup \{r\}$ with $r \notin S$. Expanding along column $r$ (whose only nonzero entry in the submatrix is $-n_k$ in row $k$) gives $\pm n_k \prod_{i \in S} n_i$.

Thus the nonzero $j \times j$ minors of $M$ are precisely $\pm \prod_{i \in I} n_i$ as $I$ ranges over all $j$-element subsets of $\{1,\dots,k\}$. Hence the $j$-th determinantal divisor of $M$ is $\Delta_j$, and the Smith normal form of $M$ over $\mathbb{Z}$ is $U M V = \begin{pmatrix} \operatorname{diag}(s_1, \dots, s_{k-1}) \\ 0 \end{pmatrix}$ for $U \in \mathrm{GL}_k(\mathbb{Z})$, $V \in \mathrm{GL}_{k-1}(\mathbb{Z})$. Since $U$ and $V$ induce automorphisms of $(K^\times)^k$ and $(K^\times)^{k-1}$ respectively, the cokernel $(K^\times)^k / \delta(Z_{\mathrm{bal}})$ is isomorphic to $K^\times \times \prod_{j=1}^{k-1} K^\times / (K^\times)^{s_j}$.

For $k=3$ and $K = \mathbb{F}_3$, $K^\times/(K^\times)^s$ has order $1$ if $s$ is odd and $2$ if $s$ is even. Counting odd/even values of $\Delta_1 = \gcd(n_1,n_2,n_3)$ and $\Delta_2 = \gcd(n_1n_2, n_1n_3, n_2n_3)$:
- If $\ge 2$ dimensions are odd, $\Delta_1$ and $\Delta_2$ are both odd, so $s_1, s_2$ are odd, giving $\dim_{\mathbb{F}_2} = 1$. When all three are odd, the columns $(1,0,1)^T$ and $(0,1,1)^T$ over $\mathbb{F}_2$ span the hyperplane $x_1 + x_2 + x_3 = 0$.
- If exactly one dimension is odd, $\Delta_1$ is odd and $\Delta_2$ is even, so $s_1$ is odd and $s_2$ is even, giving $\dim_{\mathbb{F}_2} = 2$.
- If all three are even, $s_1$ and $s_2$ are both even, giving $\dim_{\mathbb{F}_2} = 3$. $\square$

---

### Theorem 1.3 (Cyclic-Containment Criterion for Universal Character Tests) [`PROVED`]
Let $A$ be a finite abelian group (written additively), and let $\widehat{A} = \mathrm{Hom}(A, \mathbb{C}^\times)$ be its character group. For a nonempty subset $\mathcal{X} \subseteq \widehat{A}$, the following are equivalent:
1. For **every** subgroup $D \le A$ and **every** element $x \in A$, one has $0 \in x + D$ if and only if for every $\chi \in \mathcal{X}$ there exists $y \in x + D$ with $\chi(y) = 1$.
2. Every cyclic prime-power subgroup $L \le \widehat{A}$ is contained in $\langle \chi \rangle$ for some $\chi \in \mathcal{X}$.

**Proof.**
Note that $\exists y \in x + D$ with $\chi(y) = 1$ holds iff $\chi(x) \in \chi(D)$.

$(2) \Rightarrow (1)$: The forward implication ($0 \in x + D \Rightarrow \chi(0) = 1$) is trivial. Conversely, suppose $x \notin D$. Then $x + D$ is a nonzero element of the finite abelian group $A/D$. By primary decomposition, $A/D$ has a character of prime-power order nontrivial on $x + D$; pulling it back to $A$ yields $\psi \in \widehat{A}$ of prime-power order such that $\psi|_D = 1$ and $\psi(x) \ne 1$. By (2), $\langle \psi \rangle \subseteq \langle \chi \rangle$ for some $\chi \in \mathcal{X}$, so $\psi = \chi^r$ for some $r \ge 1$. If $\chi(x) \in \chi(D)$, then $\chi(x) = \chi(d)$ for some $d \in D$, whence $\psi(x) = \chi(x)^r = \chi(d)^r = \psi(d) = 1$, a contradiction. Thus the test for $\chi$ fails.

$(1) \Rightarrow (2)$: Let $L \le \widehat{A}$ be a cyclic subgroup of prime-power order $\ell^e$ ($e \ge 1$). Set $D = L^\perp = \{a \in A : \psi(a) = 1\ \forall \psi \in L\}$. By Pontryagin duality, $A/D \cong \widehat{L} \cong \mathbb{Z}/\ell^e\mathbb{Z}$. Choose $x \in A$ such that $x + D$ has order $\ell$ in $A/D$ (the unique subgroup of order $\ell$ in $A/D$). Since $x \notin D$, by (1) there exists $\chi \in \mathcal{X}$ such that $\chi(x) \notin \chi(D)$. Let $H = \langle \chi \rangle \le \widehat{A}$. Since $\chi(x) \notin \chi(D)$, the restriction of $H$ to $x + D$ is not trivial on $D^\perp \cap H$ — more directly, $\chi(x) \notin \chi(D)$ means there is a character of $\chi(A)/\chi(D)$ nontrivial on $\chi(x)$, i.e., a power $\psi = \chi^r \in \langle \chi \rangle$ such that $\psi(D) = 1$ and $\psi(x) \ne 1$. Then $\psi \in D^\perp = L$. Every proper subgroup of the cyclic $\ell$-group $L$ has order dividing $\ell^{e-1}$, hence annihilates the order-$\ell$ element $x + D \in A/D$. Since $\psi(x) \ne 1$, $\psi$ must generate $L$; therefore $L = \langle \psi \rangle \subseteq \langle \chi \rangle$. $\square$

---

### Theorem 1.4 (Exact Augmentation Criterion and Binary Character Covers) [`PROVED`]
1. **Augmentation criterion:** Let $M \colon A \to A'$ be a homomorphism of abelian groups, $E \le A'$ a subgroup ("noise"), and $D \le A$ a subgroup. For an augmentation whose attained label set on a coset $x + D$ is exactly $M(x + D) + E$, membership $0 \in M(x + D) + E$ is equivalent to $0 \in x + D$ for all $x \in A$ if and only if $M^{-1}(M(D) + E) = D$, equivalently iff the induced homomorphism $A/D \to A'/(M(D) + E)$ is injective.
2. **Binary character orbit splitting:** Let $\chi \colon G \to \{\pm 1\}$ be a surjective homomorphism and $K_\chi = \ker(\chi)$. A $G$-orbit $G \cdot T$ splits into $2 / |\chi(H_T)| \in \{1, 2\}$ $K_\chi$-orbits. When $|\chi(H_T)| = 1$ (orientation-rigid orbit), the relative sign $s(T, S) = \chi(g)$ is independent of the choice of transporter $g \in G$ with $g \cdot T = S$, and satisfies the cocycle laws $s(T, T) = 1$ and $s(T, U) = s(T, S) s(S, U)$.

**Proof.**
(1) $0 \in M(x + D) + E \iff M(x) \in M(D) + E \iff x \in M^{-1}(M(D) + E)$. This equals $x \in D$ for all $x \in A$ iff $M^{-1}(M(D) + E) = D$, which is precisely injectivity of $A/D \to A'/(M(D) + E)$.
(2) Immediate from Theorem 1.1 applied to the character $\chi \colon G \to \{\pm 1\}$ in place of $\delta$. $\square$

---

### Theorem 1.5 (Kernel Reflection, Markov Descent, Paired Frames, and Group-Theoretic Reductions) [`PROVED`]
1. **Kernel reflection and Markov invariant:** Let $\beta \colon U \otimes V \to W$ be a concise bilinear map with $\dim U = a$, $\dim V = b$, $\dim W = c$, and $C = \ker \beta$ (dimension $d = ab - c$). A pair $(P, Q) \in \mathrm{GL}(U) \times \mathrm{GL}(V)$ extends to a unique $R \in \mathrm{GL}(W)$ with $R \beta = \beta' (P \otimes Q)$ if and only if $(P \otimes Q)(C) = C'$. In compatible volume bases (extending a basis of $C$ by lifts of the prescribed $W$-basis, rescaled on one vector of $C$ when $C \ne 0$ to match the ambient volume of $U \otimes V$),
   $$\det R = \frac{(\det P)^b (\det Q)^a}{\det(P \otimes Q|_C)}$$
   (with $\det(P \otimes Q|_0) = 1$). The reflected tensor $C \hookrightarrow U \otimes V$ preserves both $\mathrm{GL}$- and $\mathrm{SL}$-equivalence on the full-rank flattening family. The invariant $\Delta(a,b,c) = a^2 + b^2 + c^2 - abc$ is preserved by $(a,b,c) \mapsto (a,b,ab-c)$. If $\Delta(a,b,c) > 0$, iterated reflection and sorting strictly decrease $a+b+c$ until reaching either a deficient flattening or $\min(a,b,c) \le 2$.
2. **Paired-Frame Theorem:** Let $X \subset V$, $X' \subset V'$ and $Y \subset V^*$, $Y' \subset (V')^*$ be finite spanning sets. Bijections $f \colon X \to X'$ and $h \colon Y \to Y'$ satisfying $h(y)(f(x)) = y(x)$ for all $(x,y) \in X \times Y$ extend uniquely to mutually contragredient linear isomorphisms $P \colon V \to V'$ and $P^{-T} \colon V^* \to (V')^*$. Consequently, when polynomial-size equivariant spanning covector frames exist across modes, both $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ reduce in polynomial time to Graph Isomorphism ($\mathrm{GI}$) over fixed $\mathbb{F}_q$.
3. **Sylow and extension bounds:** For a finite stabilizer $H$ and $\delta \colon H \to A = (\mathbb{F}_q^\times)^3$:
   - The $\ell$-primary part of $\delta(H)$ equals $\delta(P_\ell)$ for any Sylow $\ell$-subgroup $P_\ell \le H$; normal $p$-subgroups ($p = \operatorname{char}(\mathbb{F}_q)$) lie in $\ker(\delta)$.
   - For any normal subgroup $N \trianglelefteq H$ with quotient $Q = H/N$, the quotient $\delta(H)/\delta(N)$ is a homomorphic image of $Q^{\mathrm{ab}}$. If $Q^{\mathrm{ab}} \cong \prod_j \mathbb{Z}/d_j\mathbb{Z}$, then $|\delta(H)/\delta(N)| \mid \prod_j \gcd(d_j, q-1)$.

**Proof.**
1. Necessity of $(P \otimes Q)(C) = C'$ follows from $R \beta = \beta'(P \otimes Q)$; sufficiency follows by passing to the quotient $(U \otimes V)/C \xrightarrow{\sim} W$. The short exact sequence $0 \to C \to U \otimes V \to W \to 0$ gives $\det(P \otimes Q) = \det(P \otimes Q|_C) \det R$ in compatible bases, and $\det(P \otimes Q) = (\det P)^b (\det Q)^a$. For the invariant:
   $$a^2 + b^2 + (ab-c)^2 - ab(ab-c) = a^2 + b^2 + c^2 - abc = \Delta(a,b,c).$$
   If $3 \le a \le b \le c \le ab/2$, then $f(c) = c^2 - abc + a^2 + b^2$ has $f'(c) = 2c - ab \le 0$ on $[b, ab/2]$, so
   $$\Delta(a,b,c) = f(c) \le f(b) = a^2 - (a-2)b^2 \le a^2 - (a-2)a^2 = (3-a)a^2 \le 0,$$
   with equality only at $(3,3,3)$. Thus $\Delta > 0$ and $\min(a,b,c) \ge 3$ forces $c > ab/2$ (for the largest coordinate $c$), so $ab - c < c$ strictly reduces $a+b+c$; since dimensions are positive integers, this terminates with a deficient flattening or $\min(a,b,c) \le 2$.
2. If $\sum_{x \in X} c_x x = 0$, then for every $y \in Y$, $h(y)\bigl(\sum c_x f(x)\bigr) = \sum c_x y(x) = y\bigl(\sum c_x x\bigr) = 0$. Since $Y'$ spans $(V')^*$, $\sum c_x f(x) = 0$. Thus $f$ extends uniquely to a linear map $P \colon V \to V'$; the inverse bijections yield $P^{-1}$. For $y \in Y$, $(P^{-T} y)(f(x)) = y(x) = h(y)(f(x))$ for all $x \in X$; since $X'$ spans $V'$, $h(y) = P^{-T} y$. Encoding the pairings $y(x)$ and all tensor evaluations on the frames as a colored incidence graph (of polynomial size when the frames are polynomial) reduces transporter existence to $\mathrm{GI}$, and standard $\mathrm{GI}$ individualization + pointwise stabilizer chains recover an initial transporter and generators for the stabilizer, from which $\delta(H_T)$ is computed directly.
3. Since Sylow $\ell$-subgroups map onto Sylow $\ell$-subgroups of quotients, $\delta(P_\ell)$ is the $\ell$-primary part of $\delta(H)$. Any $p$-subgroup maps to a $p$-subgroup of $(\mathbb{F}_q^\times)^3$, whose order $(q-1)^3$ is coprime to $p$, hence maps to $1$. For $N \trianglelefteq H$, $\delta$ descends to a homomorphism $Q = H/N \to A/\delta(N)$; since $A/\delta(N)$ is abelian of exponent dividing $q-1$, this factors through $Q^{\mathrm{ab}} / (q-1)Q^{\mathrm{ab}}$, giving the divisibility bound. $\square$

---

## 2. The Universal Split-Network Obstruction

Throughout this section, fix a finite field $K = \mathbb{F}_q$ with $q > 2$ (for $q = 2$, $\mathrm{SL}_n(\mathbb{F}_2) = \mathrm{GL}_n(\mathbb{F}_2)$ so $\mathrm{TI}_{\mathrm{SL}} = \mathrm{TI}$ trivially), and set $m = q - 1 \ge 2$. Let $D \le \mathrm{GL}_n(\mathbb{F}_q)$ be the full diagonal torus $(\mathbb{F}_q^\times)^n$, and $D_0 = D \cap \mathrm{SL}_n(\mathbb{F}_q)$ the determinant-one diagonal torus.

### Theorem 2.1 (Sparse-Weight Extension Theorem for Small $\mathrm{SL}_n(\mathbb{F}_q)$-Representations) [`PROVED`]
Fix $q > 2$ and a real constant $C \ge 1$, and set $r_0 = \lceil C \rceil$ and $r = r_0 + 1$. Let $n \ge 3$ satisfy
$$n > \max\bigl(mr,\, 2r_0 + 2\bigr) \qquad \text{and} \qquad \frac{1}{m}\binom{n}{r} > n^C.$$
(Such $n$ exists for all sufficiently large $n$ depending only on $q$ and $C$.) Then **every** representation $\rho \colon \mathrm{SL}_n(\mathbb{F}_q) \to \mathrm{GL}(W)$ over $\mathbb{F}_q$ with $\dim_{\mathbb{F}_q} W \le n^C$ extends to a representation $\widehat{\rho} \colon \mathrm{GL}_n(\mathbb{F}_q) \to \mathrm{GL}(W)$ such that every $D$-weight $\widetilde{w} \in (\mathbb{Z}/m\mathbb{Z})^n$ occurring in $\widehat{\rho}|_D$ has Hamming support $|\operatorname{supp}(\widetilde{w})| \le r_0$.

**Proof.**
**Step 1 (Weight-space decomposition and $S_n$-invariance).**
The abelian group $D_0$ has order $m^{n-1}$, coprime to $\operatorname{char}(\mathbb{F}_q)$, and exponent $m = q - 1$. Since $\mathbb{F}_q$ contains all $m$-th roots of unity, $\rho|_{D_0}$ decomposes completely into $1$-dimensional weight spaces:
$$W = \bigoplus_{[w] \in \widehat{D_0}} W_{[w]},$$
where $\widehat{D_0} = (\mathbb{Z}/m\mathbb{Z})^n / \Delta$, with $\Delta = \{(c,c,\dots,c) : c \in \mathbb{Z}/m\mathbb{Z}\}$. For any permutation $\pi \in S_n$ with permutation matrix $P_\pi$, the matrix $\widetilde{P}_\pi = \operatorname{diag}(\operatorname{sgn}(\pi), 1, \dots, 1) P_\pi$ lies in $\mathrm{SL}_n(\mathbb{F}_q)$, normalizes $D_0$, and acts on $D_0$ by permuting coordinates. Thus $\rho(\widetilde{P}_\pi)$ permutes the weight spaces $W_{[w]}$ according to the coordinate permutation action of $S_n$ on $\widehat{D_0}$. Hence the set of occurring weight classes $[w]$ (those with $W_{[w]} \ne 0$) is $S_n$-invariant.

**Step 2 (Weight concentration and unique sparse representatives).**
Let $[w] \in \widehat{D_0}$ occur in $W$, choose any representative $w \in (\mathbb{Z}/m\mathbb{Z})^n$, and let $a_0, \dots, a_{m-1}$ be the multiplicities of the $m$ residues in $w$, with $a_{\max} = \max_j a_j$. Then $\sum a_j = n$, so $a_{\max} \ge n/m > r$. The $S_n$-orbit of $w$ in $(\mathbb{Z}/m\mathbb{Z})^n$ has size $n! / \prod_j a_j! \ge \binom{n}{a_{\max}}$. Since the projection $(\mathbb{Z}/m\mathbb{Z})^n \to \widehat{D_0}$ is $m$-to-$1$, the $S_n$-orbit of $[w]$ in $\widehat{D_0}$ has size at least $\frac{1}{m}\binom{n}{a_{\max}}$.

If $a_{\max} \le n - r$, then $r \le a_{\max} \le n - r$, so $\binom{n}{a_{\max}} \ge \binom{n}{r}$, giving an orbit of size at least $\frac{1}{m}\binom{n}{r} > n^C \ge \dim W$, a contradiction. Therefore $a_{\max} \ge n - r_0$. Subtracting the majority residue yields a representative $\widetilde{w} \in (\mathbb{Z}/m\mathbb{Z})^n$ of $[w]$ with $|\operatorname{supp}(\widetilde{w})| \le r_0$.

This sparse representative $\widetilde{w}$ is unique: if $\widetilde{w}_1, \widetilde{w}_2$ both have support $\le r_0$ and $\widetilde{w}_1 - \widetilde{w}_2 = (c,\dots,c) \in \Delta$, then since $n > 2r_0$, some coordinate $k$ lies outside $\operatorname{supp}(\widetilde{w}_1) \cup \operatorname{supp}(\widetilde{w}_2)$, forcing $c = 0$.

**Step 3 (Extension to $D$ and transvection commutation).**
Define a homomorphism $A \colon D \to \mathrm{GL}(W)$ by letting $A(d)$ act on each $W_{[w]}$ as the scalar $\prod_{k=1}^n d_k^{\widetilde{w}_k}$. Clearly $A|_{D_0} = \rho|_{D_0}$.

Fix $i \ne j$ and $t \in \mathbb{F}_q$, and let $u_{ij}(t) = I + t E_{ij} \in \mathrm{SL}_n(\mathbb{F}_q)$ be the elementary transvection. The subgroup $D_{0,ij} = \{d \in D_0 : d_i = d_j = 1\}$ commutes with $u_{ij}(t)$, so $\rho(u_{ij}(t))$ commutes with $\rho(D_{0,ij})$. Hence, if the matrix block of $\rho(u_{ij}(t))$ from $W_{[w]}$ to $W_{[w']}$ is nonzero, then $\widetilde{w}$ and $\widetilde{w}'$ restrict to the same character of $D_{0,ij}$, meaning $\widetilde{w}'_k - \widetilde{w}_k = c$ (a constant) for all $k \notin \{i, j\}$. Because $n - 2 > 2r_0$, there exists $k \notin \{i,j\} \cup \operatorname{supp}(\widetilde{w}) \cup \operatorname{supp}(\widetilde{w}')$, which forces $c = 0$. Thus $\widetilde{w}'_k = \widetilde{w}_k$ for all $k \notin \{i, j\}$.

Now let $d \in D$ be arbitrary. Choose any index $h \notin \{i, j\}$ (possible since $n \ge 3$), and define $s \in D_0$ by $s_k = d_k$ for $k \ne h$ and $s_h = d_h (\det d)^{-1}$. Then $s_i/s_j = d_i/d_j$, so $s u_{ij}(t) s^{-1} = d u_{ij}(t) d^{-1}$. On every nonzero block $W_{[w]} \to W_{[w']}$ of $\rho(u_{ij}(t))$, conjugation by $A(d)$ scales the block by $\prod_{k=1}^n d_k^{\widetilde{w}'_k - \widetilde{w}_k}$, while conjugation by $A(s)$ scales it by $\prod_{k=1}^n s_k^{\widetilde{w}'_k - \widetilde{w}_k}$. Because $\widetilde{w}'_k - \widetilde{w}_k = 0$ for all $k \notin \{i,j\}$ (in particular for $k = h$) and $s_k = d_k$ for all $k \ne h$, these two scalars are identical. Hence
$$A(d) \rho(u_{ij}(t)) A(d)^{-1} = A(s) \rho(u_{ij}(t)) A(s)^{-1} = \rho(s u_{ij}(t) s^{-1}) = \rho(d u_{ij}(t) d^{-1}).$$
Since transvections generate $\mathrm{SL}_n(\mathbb{F}_q)$, it follows that $A(d) \rho(g) A(d)^{-1} = \rho(d g d^{-1})$ for all $g \in \mathrm{SL}_n(\mathbb{F}_q)$ and $d \in D$.

**Step 4 (Semidirect product extension to $\mathrm{GL}_n(\mathbb{F}_q)$).**
Let $D_1 = \{\operatorname{diag}(a, 1, \dots, 1) : a \in \mathbb{F}_q^\times\} \le D$, so $\mathrm{GL}_n(\mathbb{F}_q) = \mathrm{SL}_n(\mathbb{F}_q) \rtimes D_1$. Define $\widehat{\rho}(g d_1) = \rho(g) A(d_1)$ for $g \in \mathrm{SL}_n(\mathbb{F}_q)$ and $d_1 \in D_1$. For $g_1, g_2 \in \mathrm{SL}_n(\mathbb{F}_q)$ and $d_1, d_2 \in D_1$,
$$\widehat{\rho}(g_1 d_1 g_2 d_2) = \rho(g_1) \rho(d_1 g_2 d_1^{-1}) A(d_1 d_2) = \rho(g_1) A(d_1) \rho(g_2) A(d_1)^{-1} A(d_1) A(d_2) = \widehat{\rho}(g_1 d_1) \widehat{\rho}(g_2 d_2).$$
Finally, any $d \in D$ factors as $d = s d_1$ with $s \in D_0$ and $d_1 \in D_1$, so $\widehat{\rho}(d) = \rho(s) A(d_1) = A(s) A(d_1) = A(d)$. Thus $\widehat{\rho}$ extends $\rho$ and has $D$-weights of support $\le r_0$. $\square$

---

### Theorem 2.2 (No-Go Theorem for Split Bounded-Arity Multilinear $\mathrm{SL}$-Enforcement Networks) [`PROVED`]
Fix $q > 2$, $C \ge 1$, and an integer arity bound $k \ge 1$, and set $r_0 = \lceil C \rceil$. Let $n$ satisfy the hypotheses of Theorem 2.1 together with $n > k r_0$. Consider a multilinear network $\mathcal{N}$ over $\mathbb{F}_q$ consisting of:
- a distinguished natural space $V = \mathbb{F}_q^n$,
- auxiliary spaces $W_1, \dots, W_s$ with $\dim_{\mathbb{F}_q} W_\alpha \le n^C$ for each $\alpha$,
- a family of structural tensors $T_\beta \in \bigotimes_{j=1}^{k_\beta} U_{\beta,j}^{\epsilon_{\beta,j}}$, where $U_{\beta,j} \in \{V, W_1, \dots, W_s\}$, $\epsilon_{\beta,j} \in \{+1, -1\}$ (primal or dual), and $k_\beta \le k$ (marked vectors correspond to $k_\beta = 1$).

Suppose $\mathcal{N}$ admits a sort-preserving homomorphic lift $\sigma \colon \mathrm{SL}_n(\mathbb{F}_q) \to \mathrm{GL}(V) \times \prod_{\alpha=1}^s \mathrm{GL}(W_\alpha)$ such that $\pi_V \circ \sigma = \mathrm{id}_{\mathrm{SL}(V)}$ and $\sigma(g)$ fixes every $T_\beta$. Then $\sigma$ extends to a homomorphic lift $\widehat{\sigma} \colon \mathrm{GL}_n(\mathbb{F}_q) \to \mathrm{GL}(V) \times \prod_{\alpha=1}^s \mathrm{GL}(W_\alpha)$ with $\pi_V \circ \widehat{\sigma} = \mathrm{id}_{\mathrm{GL}(V)}$ that fixes every $T_\beta$.

In particular, no such split network can enforce $\det(g|_V) = 1$. This applies automatically whenever:
1. every $g \in \mathrm{SL}_n(\mathbb{F}_q)$ has a **unique** sort-preserving lift to $\mathrm{Aut}(\mathcal{N})$, or
2. the kernel $N = \ker(\mathrm{Aut}_{\mathrm{sort}}(\mathcal{N}) \to \mathrm{SL}_n(\mathbb{F}_q))$ has order coprime to $|\mathrm{SL}_n(\mathbb{F}_q)|$ (by the Schur–Zassenhaus theorem).

**Proof.**
Apply Theorem 2.1 to each $\rho_\alpha = \pi_{W_\alpha} \circ \sigma$ to obtain $\widehat{\rho}_\alpha \colon \mathrm{GL}_n(\mathbb{F}_q) \to \mathrm{GL}(W_\alpha)$ with $D$-weights of support $\le r_0$. Equip $V$ with its natural $\mathrm{GL}_n(\mathbb{F}_q)$-action, whose $D$-weights are the standard basis vectors $e_1, \dots, e_n$ (support $1 \le r_0$). Set $\widehat{\sigma} = (\mathrm{id}_{\mathrm{GL}(V)}, \widehat{\rho}_1, \dots, \widehat{\rho}_s)$.

Dualization negates $D$-weights and tensor products add them; therefore every $D$-weight occurring in $\bigotimes_{j=1}^{k_\beta} U_{\beta,j}^{\epsilon_{\beta,j}}$ has Hamming support at most $k_\beta r_0 \le k r_0$. Since $T_\beta$ is $\mathrm{SL}_n(\mathbb{F}_q)$-invariant, it is $D_0$-invariant, so its nonzero components lie exclusively in $D$-weight spaces whose weights are constant vectors $(c,\dots,c) \in \Delta$. Because $n > k r_0$, the only constant vector of support $\le k r_0$ is $0$. Hence $T_\beta$ is $D$-invariant. Since $T_\beta$ is already $\mathrm{SL}_n(\mathbb{F}_q)$-invariant and $\mathrm{GL}_n(\mathbb{F}_q) = \mathrm{SL}_n(\mathbb{F}_q) \cdot D$, $T_\beta$ is $\mathrm{GL}_n(\mathbb{F}_q)$-invariant.

For (1), uniqueness of lifts forces $\sigma(g_1 g_2) = \sigma(g_1)\sigma(g_2)$ by closure of $\mathrm{Aut}_{\mathrm{sort}}(\mathcal{N})$ under composition. For (2), the Schur–Zassenhaus theorem provides a complement isomorphic to $\mathrm{SL}_n(\mathbb{F}_q)$, i.e., a homomorphic section $\sigma$. $\square$

---

### Proposition 2.3 (Permutation Sign and Faithful Permutation Degree Lower Bound) [`PROVED`]
Let $q$ be a prime power and $n \ge 2$.
1. If $q$ is odd, the permutation sign of $P \in \mathrm{GL}_n(\mathbb{F}_q)$ acting on all $q^n$ vectors of $\mathbb{F}_q^n$ equals $\eta(\det P)$, where $\eta \colon \mathbb{F}_q^\times \to \{\pm 1\}$ is the unique quadratic character.
2. Every faithful permutation representation of $\mathrm{GL}_n(\mathbb{F}_q)$ has degree at least $q^{n-1}$.

**Proof.**
1. Every transvection $u_{ij}(t)$ has odd prime order $p$, so its cycles have odd length and its permutation sign is $+1 = \eta(1)$. A diagonal matrix $\operatorname{diag}(a, 1, \dots, 1)$ acts on $q^{n-1}$ fibres of size $q$ by scalar multiplication by $a$. For a generator $a$ of $\mathbb{F}_q^\times$, each fibre has one fixed point ($0$) and one $(q-1)$-cycle (even length, sign $-1$); since $q^{n-1}$ is odd, the total sign is $(-1)^{q^{n-1}} = -1 = \eta(a)$. Since transvections and such diagonal matrices generate $\mathrm{GL}_n(\mathbb{F}_q)$, the two homomorphisms $\mathrm{GL}_n(\mathbb{F}_q) \to \{\pm 1\}$ agree.
2. Let $E = \left\{\begin{pmatrix} 1 & v \\ 0 & I_{n-1} \end{pmatrix} : v \in \mathbb{F}_q^{n-1}\right\} \le \mathrm{GL}_n(\mathbb{F}_q)$, an elementary abelian $p$-group of order $q^{n-1}$, and consider the complex permutation module $\mathbb{C}[\Omega]$ of a faithful permutation action on $\Omega$. Restricting to $E$, faithfulness implies that at least one nontrivial character $\chi \in \widehat{E}$ occurs in $\mathbb{C}[\Omega]$. The subgroup $\{\operatorname{diag}(1, A) : A \in \mathrm{GL}_{n-1}(\mathbb{F}_q)\}$ normalizes $E$ and acts transitively on $\widehat{E} \setminus \{1\}$ (via the nondegenerate trace pairing), so all $q^{n-1} - 1$ nontrivial characters occur in $\mathbb{C}[\Omega]$. Together with the trivial character (spanned by the all-ones vector), this gives $|\Omega| = \dim_{\mathbb{C}} \mathbb{C}[\Omega] \ge q^{n-1}$. $\square$

---

## 3. Unmarked Algebraic Universality and Exact Thresholds

### Theorem 3.1 (Isotopy Straightening) [`PROVED`]
Let $E, F$ be finite-dimensional unital associative algebras over an arbitrary field $K$. Suppose $f, g, h \colon E \to F$ are $K$-linear isomorphisms satisfying $f(x)g(y) = h(xy)$ for all $x, y \in E$. Put $a = f(1)$ and $b = g(1)$. Then $a, b \in F^\times$, the map $\sigma(x) = a^{-1} h(x) b^{-1}$ is a unital $K$-algebra isomorphism $E \xrightarrow{\sim} F$ with $f(x) = a\sigma(x)$ and $g(y) = \sigma(y)b$, and in any fixed pair of bases of $E$ and $F$,
$$\det \sigma = \frac{\det f \cdot \det g}{\det h}.$$
Consequently, finite-dimensional unital associative algebra isomorphism reduces in polynomial time to ordinary $\mathrm{TI}$ (via multiplication tensors).

**Proof.**
Setting $y = 1$ gives $f(x)b = h(x)$, so right multiplication $R_b = h \circ f^{-1}$ on $F$ is bijective. Setting $x = 1$ gives $a g(y) = h(y)$, so left multiplication $L_a = h \circ g^{-1}$ is bijective. Surjectivity of $L_a$ yields $a' \in F$ with $a a' = 1$; then $L_a(a'a - 1) = (aa')a - a = 0$, and injectivity of $L_a$ forces $a'a = 1$. Thus $a \in F^\times$, and symmetrically $b \in F^\times$.

Now $h(1) = f(1)g(1) = ab$, so $\sigma(1) = a^{-1}(ab)b^{-1} = 1$. Moreover $f = L_a \circ \sigma$ and $g = R_b \circ \sigma$, while $h = L_a \circ R_b \circ \sigma$. For all $x, y \in E$,
$$a \sigma(x)\sigma(y) b = f(x)g(y) = h(xy) = a \sigma(xy) b,$$
and multiplying by $a^{-1}$ on the left and $b^{-1}$ on the right gives $\sigma(x)\sigma(y) = \sigma(xy)$. Finally, taking determinants (note $\det(L_a)$ and $\det(R_b)$ are basis-independent endomorphism determinants on $F$) yields
$$\frac{\det f \cdot \det g}{\det h} = \frac{\det(L_a)\det(\sigma)\cdot \det(R_b)\det(\sigma)}{\det(L_a)\det(R_b)\det(\sigma)} = \det \sigma. \quad \square$$

---

### Theorem 3.2 (Unmarked Commutative Radical-Cube-Zero $\mathrm{TI}$-Completeness in All Characteristics) [`PROVED`]
Let $K$ be an **arbitrary** field (including $\operatorname{char}(K) = 2$ and $K = \mathbb{F}_2$). There is a polynomial-time construction assigning to every concise bilinear map $B \colon U \times V \to W$ (with $\dim U = a > 0$, $\dim V = b > 0$, $\dim W = c > 0$) a commutative split local standard-graded $K$-algebra $A(B)$ with Jacobson radical $J$ satisfying $J^3 = 0$, such that for any two concise bilinear maps $B_1, B_2 \colon U \times V \to W$ of the same dimensions $(a, b, c)$:
$$B_1 \cong_{\mathrm{TI}} B_2 \iff A(B_1) \cong_{\mathrm{Alg}} A(B_2)$$
(unmarked $K$-algebra isomorphism).

Over any fixed finite field $\mathbb{F}_q$:
1. Unmarked isomorphism of commutative split local algebras with $J^3 = 0$ is $\mathrm{TI}$-complete (while $J^2 = 0$ is classified by $\dim J$ alone).
2. On this same $J^3 = 0$ family, Morita equivalence, derived Morita equivalence, and quasi-isomorphism of the associated formal simply-connected DGAs (with $J/J^2$ placed in degree $2$, $J^2$ in degree $4$, and $d = 0$) all coincide with algebra isomorphism, and are therefore $\mathrm{TI}$-complete.

**Proof.**
**Step 1 (Construction of $A(B)$).**
Choose auxiliary $K$-vector spaces $E$ of dimension $e = a + b + 1$ and $F$ of dimension $f = 2(a + b + 1)$. Set
$$U' = U \oplus E, \qquad V' = V \oplus F, \qquad W' = W \oplus (U \otimes F) \oplus (E \otimes V) \oplus (E \otimes F).$$
Note that $\dim U' = 2a + b + 1$ and $\dim V' = 2a + 3b + 2$, so $\dim V' - \dim U' = 2b + 1 > 0$. Define a bilinear map $B' \colon U' \times V' \to W'$ by
$$B'\bigl((u, e_0),\, (v, f_0)\bigr) = \bigl(B(u, v),\, u \otimes f_0,\, e_0 \otimes v,\, e_0 \otimes f_0\bigr).$$
Because $B$ is concise (in particular surjective onto $W$) and the other three components are identity maps on tensor products, the linearization $\beta' \colon U' \otimes V' \to W'$ is surjective with kernel
$$\ker \beta' = \ker \beta \subseteq U \otimes V \subseteq U' \otimes V',$$
where $\beta \colon U \otimes V \to W$ is the linearization of $B$.

Define $A(B) = K \cdot 1 \oplus U' \oplus V' \oplus W'$ as a commutative unital $K$-algebra with $J = U' \oplus V' \oplus W'$ by declaring $J \cdot W' = 0$, $U' \cdot U' = 0$, $V' \cdot V' = 0$, and $u' \cdot v' = v' \cdot u' = B'(u', v')$ for $u' \in U', v' \in V'$. Associativity holds automatically because all triple products in $J$ vanish ($J^3 = 0$). Every element of $K^\times + J$ is invertible (as $(1+z)^{-1} = 1 - z + z^2$ for $z \in J$) and every element of $J$ is nilpotent, so $J$ is the unique maximal ideal (Jacobson radical), $A(B)$ is split local, and surjectivity of $\beta'$ gives $J^2 = W'$. Moreover $\dim A(B) = O((a+b)^2 + c)$ is polynomial in $(a,b,c)$.

**Step 2 (Intrinsic characterization of $U'$ and $V'$ in all characteristics).**
Let $\mu \colon (J/J^2) \times (J/J^2) \to J^2$ be the symmetric bilinear map induced by multiplication on $J/J^2 = U' \oplus V' = U \oplus E \oplus V \oplus F$. Call a subspace $L \subseteq J/J^2$ **totally annihilating** if $\mu(x, y) = 0$ for all $x, y \in L$. Clearly $U'$ and $V'$ are totally annihilating, of dimensions $2a+b+1 > a+b$ and $2a+3b+2 > a+b$.

We claim that **every** totally annihilating subspace $L \subseteq J/J^2$ satisfies either $L \subseteq U'$, or $L \subseteq V'$, or $\dim L \le a + b$.

Write each $x \in L$ as $x = (u(x), e(x), v(x), f(x)) \in U \oplus E \oplus V \oplus F$, and set $u'(x) = (u(x), e(x)) \in U'$, $v'(x) = (v(x), f(x)) \in V'$. Projecting $\mu(x,y) = 0$ onto $(E \otimes V) \oplus (E \otimes F) = E \otimes V'$ and onto $(U \otimes F) \oplus (E \otimes F) = U' \otimes F$ yields, for all $x, y \in L$:
$$(\dagger)\quad e(x) \otimes v'(y) + e(y) \otimes v'(x) = 0 \in E \otimes V',$$
$$(\ddagger)\quad u'(x) \otimes f(y) + u'(y) \otimes f(x) = 0 \in U' \otimes F.$$
- **Case 1:** There exists $x \in L$ with $e(x) \ne 0$ and $v'(x) \ne 0$. Choose $\alpha \in E^*$ with $\alpha(e(x)) = 1$. Applying $\alpha \otimes \mathrm{id}_{V'}$ to $(\dagger)$ gives $v'(y) = t(y) v'(x)$ for all $y \in L$, where $t(y) = -\alpha(e(y)) \in K$. Substituting this back into $(\dagger)$ gives $(t(y)e(x) + e(y)) \otimes v'(x) = 0$; since $v'(x) \ne 0$, we obtain $e(y) = -t(y)e(x)$ for all $y \in L$. (This holds in **every** characteristic, including $\operatorname{char}(K) = 2$!) Hence the linear map $\pi_{E,V'} \colon L \to E \oplus V'$, $y \mapsto (e(y), v'(y))$, has image of dimension at most $1$. Its kernel $\{y \in L : e(y) = 0,\, v'(y) = 0\}$ lies in $U$, so $\dim L \le \dim U + 1 = a + 1 \le a + b$ (since $b \ge 1$).
- **Case 2:** For every $x \in L$, either $e(x) = 0$ or $v'(x) = 0$. Since no vector space over any field is a union of two proper subspaces, either $v'(L) = 0$ (whence $L \subseteq U'$) or $e(L) = 0$.
- **Case 3:** $e(L) = 0$. Apply the exact same dichotomy to $(\ddagger)$: if some $x \in L$ has $u'(x) \ne 0$ and $f(x) \ne 0$, then $\pi_{U',F} \colon L \to U' \oplus F$ has image dimension $\le 1$ and kernel in $V$, giving $\dim L \le b + 1 \le a + b$ (since $a \ge 1$). Otherwise, either $u'(L) = 0$ (whence $L \subseteq V'$) or $f(L) = 0$. In the latter subcase, both $e(L) = 0$ and $f(L) = 0$, so $L \subseteq U \oplus V$ and $\dim L \le a + b$.

This proves the claim. Therefore $U'$ and $V'$ are the **unique** maximal totally annihilating subspaces of $J/J^2$ of dimension $> a + b$, and they are intrinsically distinguished from each other by $\dim U' = 2a + b + 1 < 2a + 3b + 2 = \dim V'$.

**Step 3 (Equivalence of $\mathrm{TI}$ and unmarked isomorphism).**
If $(P, Q, R)$ transports $B_1$ to $B_2$, extending by $\mathrm{id}_K$, $\mathrm{id}_E$, $\mathrm{id}_F$, and the induced tensor-product maps $P \otimes \mathrm{id}_F$, $\mathrm{id}_E \otimes Q$, $\mathrm{id}_E \otimes \mathrm{id}_F$ on $W'$ yields a $K$-algebra isomorphism $A(B_1) \xrightarrow{\sim} A(B_2)$.

Conversely, let $\sigma \colon A(B_1) \xrightarrow{\sim} A(B_2)$ be any unmarked $K$-algebra isomorphism. Then $\sigma(J_1) = J_2$ and $\sigma(J_1^2) = J_2^2$, so $\sigma$ induces linear isomorphisms $\bar{\sigma} \colon J_1/J_1^2 \to J_2/J_2^2$ and $R' \colon J_1^2 \to J_2^2$ intertwining $\mu_1, \mu_2$. By Step 2, $\bar{\sigma}$ must restrict to isomorphisms $P' \colon U' \to U'$ and $Q' \colon V' \to V'$. Hence $(P' \otimes Q')(C_1) = C_2$, where $C_i = \ker \beta_i' = \ker \beta_i \subseteq U \otimes V$.

Let $U_{0,i} \subseteq U$ and $V_{0,i} \subseteq V$ be the minimal left and right support spaces of $C_i$ (obtained by contracting $C_i$ with all covectors in $(V')^*$ and $(U')^*$ respectively). Then $P'(U_{0,1}) = U_{0,2}$ and $Q'(V_{0,1}) = V_{0,2}$, so $\dim U_{0,1} = \dim U_{0,2} \le a$ and $\dim V_{0,1} = \dim V_{0,2} \le b$. Extend $P'|_{U_{0,1}}$ to any linear isomorphism $P \colon U \to U$ and $Q'|_{V_{0,1}}$ to any linear isomorphism $Q \colon V \to V$ (if $C_1 = C_2 = 0$, any $P \in \mathrm{GL}(U), Q \in \mathrm{GL}(V)$ works). Since $C_1 \subseteq U_{0,1} \otimes V_{0,1}$, we have $(P \otimes Q)(C_1) = (P' \otimes Q')(C_1) = C_2$. By surjectivity of $\beta_1, \beta_2$, $P \otimes Q$ descends to a unique $R \in \mathrm{GL}(W)$ transporting $B_1$ to $B_2$.

**Step 4 (Complexity and categorical consequences).**
For non-concise input tensors over $\mathbb{F}_q$, compute the three flattening ranks in polynomial time; if they differ, reject; if zero, accept; otherwise compress to concise supports and apply $A(\cdot)$. The reverse reduction to $\mathrm{TI}$ is Theorem 3.1. When $J^2 = 0$, $(a, x)(b, y) = (ab, ay + bx)$ is determined by $\dim J$.

For (2):
- **Morita equivalence:** Over a split local finite-dimensional algebra $A$, every finitely generated projective module is free ($A^r$). If $A_2 \cong \mathrm{End}_{A_1}(A_1^r)^{\mathrm{op}} \cong M_r(A_1^{\mathrm{op}})$, then $A_2/J_2 \cong M_r(K)$; split locality of $A_2$ forces $r = 1$, and commutativity gives $A_2 \cong A_1$.
- **Derived Morita equivalence:** Derived equivalence preserves the zeroth Hochschild cohomology $HH^0(A) = Z(A)$ (Rickard's theorem). Since $A(B)$ is commutative, $Z(A(B)) = A(B)$, so derived equivalence coincides with isomorphism.
- **Formal connected DGA quasi-isomorphism:** Equip $A(B)$ with the doubled grading $|1| = 0$, $|U' \oplus V'| = 2$, $|W'| = 4$, and $d = 0$. This DGA is connected ($H^0 = K$, $H^1 = 0$) and formal. Any zigzag of quasi-isomorphisms induces an isomorphism of graded cohomology algebras $H^*(A(B_1)) \cong H^*(A(B_2))$, i.e., $A(B_1) \cong A(B_2)$, and conversely any graded algebra isomorphism is a DGA isomorphism (note that for standard-graded local algebras, ungraded isomorphism implies graded isomorphism via the associated radical-graded algebra $\mathrm{gr}_J(A) \cong A$). $\square$

---

### Theorem 3.3 (Marked Poincaré Duality Realization and Determinant Collapse) [`PROVED`]
1. For every concise trilinear form $\tau \colon U \times V \times Z \to K$, let $X = U \oplus V \oplus Z$ and define the multigraded commutative Poincaré duality (Gorenstein) algebra $A_\tau = K \oplus X \oplus X^* \oplus K\omega$ of Hilbert function $(1, \dim X, \dim X, 1)$ by placing $U, V, Z$ in unit multidegrees $(1,0,0), (0,1,0), (0,0,1)$, their duals in complementary multidegrees $(0,1,1), (1,0,1), (1,1,0)$, $\omega$ in $(1,1,1)$, with $uv = \tau(u,v,-) \in Z^*$, $uz = \tau(u,-,z) \in V^*$, $vz = \tau(-,v,z) \in U^*$, complementary evaluation $x\alpha = \alpha(x)\omega$, and all other positive-degree products zero. Then $A_\tau$ is associative, commutative, standard graded, and Gorenstein of socle degree $3$. Multigraded $\omega$-preserving isomorphisms $A_{\tau_1} \xrightarrow{\sim} A_{\tau_2}$ are in exact groupoid bijection with transporters $(P,Q,R)$ of $\tau_1$ to $\tau_2$, yet every such isomorphism has **total determinant $1$**.
2. More generally, for any graded Poincaré duality algebra $A = \bigoplus_{i=0}^D A_i$ over $K$ of odd formal degree $D$, any graded algebra automorphism $\sigma$ scaling the top generator $\omega \in A_D$ by $c \in K^\times$ satisfies $\det(\sigma) = c^{\dim A / 2}$.

**Proof.**
1. Triple products of degree-$1$ elements from distinct modes evaluate to $\tau(u,v,z)\omega$ in every parenthesization; repeated-mode triples vanish because dual outputs pair only with their complementary modes; higher degrees vanish. Thus $A_\tau$ is associative and commutative. Conciseness implies $X \cdot X = X^*$ and $X \cdot X^* = K\omega$, so $A_\tau$ is standard graded with nondegenerate pairing into $K\omega$. Any multigraded $\omega$-preserving isomorphism restricts to $(P,Q,R)$ on $(U,V,Z)$ preserving $\tau$, and the perfect pairings uniquely force the dual actions to be $(P^{-T}, Q^{-T}, R^{-T})$. Thus $\det(\sigma) = 1 \cdot \det P \det Q \det R \cdot (\det P)^{-1} (\det Q)^{-1} (\det R)^{-1} \cdot 1 = 1$.
2. For $i < D/2$, choosing dual bases of $A_i$ and $A_{D-i}$ with pairing matrix $M_i$, the condition $\sigma(x)\sigma(y) = c\omega$ translates to $P_i^T M_i P_{D-i} = c M_i$, giving $\det(P_i)\det(P_{D-i}) = c^{\dim A_i}$. Multiplying over all $0 \le i < D/2$ yields $\det(\sigma) = c^{\sum_{i < D/2} \dim A_i} = c^{\dim A / 2}$. $\square$

---

### Remark 3.4 (Obstruction to Naive Padding for Unmarked Socle-Degree-3 Gorenstein Universality) [`OPEN`]
A standard-graded commutative Gorenstein algebra of socle degree $3$ is determined by its symmetric trilinear form $F(x,y,z)\omega = xyz$ on $A_1$. One might attempt to extend Theorem 3.2 to **unmarked** socle-degree-3 Gorenstein algebras by padding $X' = (U \oplus E_1) \oplus (V \oplus E_2) \oplus (W \oplus E_3)$ with $E_3$ containing $E_1^* \otimes E_2^*$ and pairing $\langle e_1, e_2, \phi \rangle = \phi(e_1 \otimes e_2)$. However, unlike the $J^3 = 0$ algebra where $W'$ is an annihilating output ideal, here $E_3$ lies in degree $1$ and admits large mixed totally annihilating subspaces ($L^2 = 0$, i.e., $F(L, L, X') = 0$): for any nonzero $v_0 \in E_2$, the subspace $\langle v_0 \rangle \oplus (E_1^* \otimes v_0^\perp) \subseteq E_2 \oplus E_3$ satisfies $L^2 = 0$ and has dimension $1 + \dim E_1 (\dim E_2 - 1)$, obstructing mode recovery. Thus unmarked $\mathrm{TI}$-completeness for socle-degree-3 Gorenstein algebras remains `OPEN`.

---

## 4. Universal Nilpotent Equation Equivalence Law and Transfer of the Decidability Frontier

Let $R$ be an **arbitrary commutative ring with $1$** (no domain, Noetherian, or characteristic assumptions; $\operatorname{char}(R) = 2$ and arbitrary zero divisors are permitted). Let $\mathbf{c} = (c_1, \dots, c_m) \in R^m$ be any finite (possibly empty) tuple of named ring constants. Recall that $\mathrm{H10}(R; \mathbf{c})$ is the set of finite systems of polynomial equations over $\mathbb{Z}[\mathbf{c}]$ admitting a solution in $R$.

Consider the three canonical $3$-dimensional nilpotent structures over $R$:
1. **The Heisenberg group $H_3(R)$:** underlying set $R^3$ with group law
   $$(a, b, c) \cdot (a', b', c') = (a + a',\, b + b',\, c + c' + a b'),$$
   identity $1 = (0,0,0)$, inverse $(a,b,c)^{-1} = (-a, -b, ab - c)$, and commutator
   $$[(a,b,c), (a',b',c')] := (a,b,c)(a',b',c')(a,b,c)^{-1}(a',b',c')^{-1} = (0, 0, a b' - a' b).$$
   Fix the standard generators $A = (1,0,0)$, $B = (0,1,0)$, and central constants $C_i = (0,0,c_i)$ ($1 \le i \le m$). Let $\mathrm{Eq}(H_3(R); A, B, \mathbf{C})$ be the decision problem for finite systems of group word equations over $H_3(R)$ with constants $A, B, C_1, \dots, C_m$.
2. **The Heisenberg Lie ring $\mathfrak{h}_3(R)$:** underlying additive group $R^3$ with Lie bracket
   $$[(a,b,c), (a',b',c')] = (0, 0, a b' - a' b).$$
   (This is alternating, $[X,X] = 0$, and satisfies the Jacobi identity $[[X,Y],Z] = 0$ in **every** commutative ring $R$, including $\operatorname{char}(R) = 2$.) Fix $e_1 = (1,0,0)$, $e_2 = (0,1,0)$, and $C_i = (0,0,c_i)$. Let $\mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{h}_3(R); e_1, e_2, \mathbf{C})$ be the decision problem for finite systems of Lie-ring equations (in the language $\{0, +, -, [\cdot,\cdot]\}$) with constants $e_1, e_2, \mathbf{C}$.
3. **The strictly upper-triangular associative nilpotent ring $\mathfrak{n}_3(R)$:** underlying additive group $R^3$ (identifying $(a,b,c)$ with $\begin{pmatrix} 0 & a & c \\ 0 & 0 & b \\ 0 & 0 & 0 \end{pmatrix}$) with associative multiplication
   $$(a, b, c) \cdot (a', b', c') = (0, 0, a b'),$$
   satisfying $\mathfrak{n}_3(R)^3 = 0$. Fix $E = (1,0,0)$, $F = (0,1,0)$, and $C_i = (0,0,c_i)$. Let $\mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_3(R); E, F, \mathbf{C})$ be the decision problem for finite systems of non-unital ring equations (in $\{0, +, -, \cdot\}$) with constants $E, F, \mathbf{C}$.

### Theorem 4.1 (Universal Nilpotent Equation Equivalence Law) [`PROVED`]
For **every** commutative unital ring $R$ and **every** finite tuple $\mathbf{c} = (c_1, \dots, c_m) \in R^m$,
$$\mathrm{H10}(R; \mathbf{c}) \equiv_m \mathrm{Eq}(H_3(R); A, B, \mathbf{C}) \equiv_m \mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{h}_3(R); e_1, e_2, \mathbf{C}) \equiv_m \mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_3(R); E, F, \mathbf{C}),$$
via **uniform, polynomial-time, ring-independent** many-one reductions.

**Proof.**
**Reverse reductions ($\mathrm{Eq} \le_m \mathrm{H10}$).**
In all three structures, replace each unknown $U_j$ by a triple of ring unknowns $(u_{j,1}, u_{j,2}, u_{j,3})$. Because the coordinates of the constants $A, B$ (resp. $e_1, e_2$; $E, F$) lie in $\{0,1\}$, the coordinates of $C_i$ lie in $\{0, c_i\}$, and all structure operations — group multiplication $(a+a', b+b', c+c'+ab')$, group inversion $(-a,-b,ab-c)$, Lie bracket $(0,0,ab'-a'b)$, associative product $(0,0,ab')$, and addition/subtraction — are given by fixed $\mathbb{Z}$-polynomials in the coordinates, every finite system of equations in $H_3(R)$, $\mathfrak{h}_3(R)$, or $\mathfrak{n}_3(R)$ translates directly and uniformly into an equivalent finite system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$ in $R$.

**Forward reductions ($\mathrm{H10} \le_m \mathrm{Eq}$).**
By introducing auxiliary ring variables for subexpressions, any finite system of polynomial equations over $\mathbb{Z}[\mathbf{c}]$ is uniformly and polynomially equivalent (over every commutative ring $R$ with $1$) to a finite system $\mathcal{S}$ of atomic equations in variables $x_1, \dots, x_n$ of the four forms:
$$(1)\ x_k = 1, \qquad (2)\ x_k = c_i, \qquad (3)\ x_k + x_\ell = x_r, \qquad (4)\ x_k \cdot x_\ell = x_r.$$

- **Encoding into $H_3(R)$:**
  First verify the commutator identity in $H_3(R)$:
  $$(a,b,c)(a',b',c')(a,b,c)^{-1}(a',b',c')^{-1} = (a+a',b+b',c+c'+ab')(-a-a',-b-b',ab-c+a'b'-c'+ab')$$
  $$= \bigl(0,\, 0,\, c+c'+ab'+ab-c+a'b'-c'+ab' - (a+a')(b+b')\bigr) = (0, 0, ab' - a'b),$$
  valid in every commutative unital ring $R$.

  For each ring variable $x_k$ ($1 \le k \le n$), introduce a group variable $X_k \in H_3(R)$ and impose $[X_k, A] = 1$. Writing $X_k = (a_k, b_k, z_k)$, we have $[X_k, A] = (0, 0, -b_k) = (0,0,0) \iff b_k = 0$. Thus $X_k = (a_k, 0, z_k)$, and $[X_k, B] = (0, 0, a_k)$. Now translate each atomic equation of $\mathcal{S}$:
  - $x_k = 1 \;\rightsquigarrow\; [X_k, B] = [A, B]$ (forces $(0,0,a_k) = (0,0,1) \iff a_k = 1$).
  - $x_k = c_i \;\rightsquigarrow\; [X_k, B] = C_i$ (forces $a_k = c_i$).
  - $x_k + x_\ell = x_r \;\rightsquigarrow\; [X_k, B]\cdot [X_\ell, B] = [X_r, B]$ (forces $(0,0,a_k + a_\ell) = (0,0,a_r)$).
  - $x_k \cdot x_\ell = x_r$: introduce an auxiliary group variable $Y_\ell \in H_3(R)$ and impose
    $$[Y_\ell, B] = 1, \qquad [A, Y_\ell] = [X_\ell, B], \qquad [X_k, Y_\ell] = [X_r, B].$$
    The first equation forces $Y_\ell = (0, y_\ell, w_\ell)$; the second gives $(0, 0, y_\ell) = (0, 0, a_\ell)$, i.e., $y_\ell = a_\ell$; the third gives $(0, 0, a_k y_\ell) = (0, 0, a_r)$, i.e., $a_k a_\ell = a_r$.

  Soundness: any solution $(X_k, Y_\ell)$ in $H_3(R)$ yields a solution $x_k = a_k$ of $\mathcal{S}$ in $R$. Completeness: given any solution $(x_1, \dots, x_n) \in R^n$ of $\mathcal{S}$, setting $X_k = (x_k, 0, 0)$ and $Y_\ell = (0, x_\ell, 0)$ satisfies every group equation identically.

- **Encoding into $\mathfrak{h}_3(R)$:**
  Identical to $H_3(R)$, replacing group commutators by Lie brackets, $1$ by $0$, $(A, B)$ by $(e_1, e_2)$, and central multiplication $[X_k, B]\cdot[X_\ell, B] = [X_r, B]$ by central addition $[X_k, e_2] + [X_\ell, e_2] = [X_r, e_2]$. Since $[(a,b,c), (1,0,0)] = (0,0,-b)$ and $[(a,0,z),(0,y,w)] = (0,0,ay)$ hold identically in every commutative ring $R$, soundness and completeness follow verbatim.

- **Encoding into $\mathfrak{n}_3(R)$:**
  For each ring variable $x_k$, introduce $X_k = (a_k, b_k, z_k) \in \mathfrak{n}_3(R)$. Observe that $X_k F = (0, 0, a_k)$ extracts $a_k$ directly (without even needing $E X_k = 0$), while for any auxiliary $Y_\ell = (a'_\ell, b'_\ell, w_\ell) \in \mathfrak{n}_3(R)$, $E Y_\ell = (0, 0, b'_\ell)$ extracts $b'_\ell$ and $X_k Y_\ell = (0, 0, a_k b'_\ell)$! Thus we translate $\mathcal{S}$ directly as:
  - $x_k = 1 \;\rightsquigarrow\; X_k F = E F$,
  - $x_k = c_i \;\rightsquigarrow\; X_k F = C_i$,
  - $x_k + x_\ell = x_r \;\rightsquigarrow\; (X_k + X_\ell - X_r) F = 0$,
  - $x_k \cdot x_\ell = x_r \;\rightsquigarrow\; E Y_\ell = X_\ell F \ \wedge\ X_k Y_\ell = X_r F$.

  Soundness and completeness (via $X_k = (x_k, 0, 0)$ and $Y_\ell = (0, x_\ell, 0)$) are immediate in every commutative unital ring $R$. $\square$

**Remark 4.1a (Necessity of constants and nilpotency-index phenomenon).**
1. In the constant-free language, every system of equations in $H_3(R)$, $\mathfrak{h}_3(R)$, or $\mathfrak{n}_3(R)$ is trivially satisfied by setting all variables to the identity $1$ (resp. $0$); thus at least the two generators $(A, B)$ (resp. $(e_1, e_2)$, $(E, F)$) are necessary for nontriviality.
2. Although every triple product in $\mathfrak{n}_3(R)$ vanishes identically ($\mathfrak{n}_3(R)^3 = 0$), systems of equations remain ring-universal because distinct equations can reuse the same unknowns $X_k$, coupling quadratic products across the system.

---

### Corollaries: Transfer of the Paper 6 Decidability Frontier to $H_3(R)$, $\mathfrak{h}_3(R)$, and $\mathfrak{n}_3(R)$

Because Theorem 4.1 is uniform, many-one, and holds for every commutative unital ring $R$ and every finite tuple of constants $\mathbf{c}$, every theorem of Paper 6 on $\mathrm{H10}(R; \mathbf{c})$ transfers verbatim to $\mathrm{Eq}(H_3(R); A, B, \mathbf{C})$, $\mathrm{Eq}_{\mathrm{Lie}}(\mathfrak{h}_3(R); e_1, e_2, \mathbf{C})$, and $\mathrm{Eq}_{\mathrm{Assoc}}(\mathfrak{n}_3(R); E, F, \mathbf{C})$. Let $\mathcal{N}_3(R; \mathbf{c})$ denote any one of these three equation problems.

#### Corollary 4.2 (Analytic and Topological Sandwich for Nilpotent Structures) [`PROVED-MOD-CITED`]
1. *(Paper 6, Theorem `D:t:sandwich`)* There is a **single computable family** of finite equation systems $\mathcal{G}_P$ over $(H_3(\mathbb{Z}[z_1,z_2]); A, B, C_{z_1}, C_{z_2})$ (and likewise for $\mathfrak{h}_3$ and $\mathfrak{n}_3$) such that for **every** ring $R$ with $\mathbb{Q}[z_1, z_2] \subseteq R \subseteq C(\mathbb{C}^2, \mathbb{C})$ — including $\mathcal{O}(\mathbb{C}^2)$, entire functions of finite order or exponential type, $C^\omega(\mathbb{R}^4, \mathbb{C})$, $C^\infty(\mathbb{R}^4, \mathbb{C})$, and $C^0(\mathbb{R}^4, \mathbb{C})$ — $\mathcal{G}_P$ is solvable in $H_3(R)$ if and only if $P \in \mathrm{H10}(\mathbb{Z})$. Hence $\mathcal{N}_3(R; z_1, z_2)$ is undecidable and $\Sigma^0_1$-hard uniformly across the entire sandwich.
2. *(Paper 6, Theorems `D:t:onevar`, `D:t:cc`, `D:t:smooth`, `D:t:analytic`)* By contrast, in one complex variable, $\mathcal{N}_3(R; z)$ is **decidable** for $R \in \{C(\mathbb{C}, \mathbb{C}),\, C^\infty(\mathbb{C}, \mathbb{C}),\, C^\omega(\mathbb{C}, \mathbb{C})\}$.

**Proof.** Immediate from Theorem 4.1 applied to the cited theorems of Paper 6 (noting that the uniform reduction maps the single computable family $S_G$ over $\mathbb{Z}[z_1,z_2]$ of `D:t:sandwich` to a single computable family $\mathcal{G}_P$ over $H_3(\mathbb{Z}[z_1,z_2])$). $\square$

---

#### Corollary 4.3 (Convolution and $C^*$-Algebra Sandwich for Nilpotent Structures) [`PROVED-MOD-CITED`]
*(Paper 6, Corollary `D:c:banach`)*
1. Let $G$ be any discrete abelian group of torsion-free rank $\ge 4$, choose four $\mathbb{Z}$-linearly independent elements $a_1, a_2, a_3, a_4 \in G$, and set $g_1 = \delta_{a_1} + 2\delta_{a_2}$, $g_2 = \delta_{a_3} + 2\delta_{a_4} \in \mathbb{Q}[G]$. Then for **every** convolution ring $R$ with $\mathbb{Q}[G] \subseteq R \subseteq C^*(G)$ (including $\ell^1(G)$ and $C^*(G)$), $\mathcal{N}_3(R; g_1, g_2)$ is **undecidable and $\Sigma^0_1$-hard**.
2. By contrast, for $G = \mathbb{Z}$, $\mathcal{N}_3(C^*(\mathbb{Z}); \delta_1)$ is **decidable**.
3. For the unitised convolution algebra $R = \mathbb{C}\delta_0 \oplus L^1(\mathbb{R}^4)$ (and $\mathbb{C}\delta_0 \oplus \mathcal{S}(\mathbb{R}^4)$), there exist two Schwartz functions $g_1, g_2$ such that $\mathcal{N}_3(R; g_1, g_2)$ is undecidable and $\Sigma^0_1$-hard.

**Proof.** Immediate from Theorem 4.1 and Paper 6, Corollary `D:c:banach`. $\square$

---

#### Corollary 4.4 (Complete Field Degree Spectrum and Large PRC Fields for Nilpotent Structures) [`PROVED-MOD-CITED`]
*(Paper 6, Theorems `C:t:spectra`, `C:t:psc`)* Using **only** the two standard generators (no extra ring constants $\mathbf{c}$):
1. **Arbitrary Turing degrees:** Every Turing degree $\mathbf{d}$ is realized as the Turing degree of $\mathrm{Eq}(H_3(K); A, B)$ (and $\mathfrak{h}_3(K)$, $\mathfrak{n}_3(K)$) for an algebraic PAC field $K$ of characteristic $0$.
2. **Computable fields:** As $K$ ranges over computable fields, the Turing degrees of $\mathrm{Eq}(H_3(K); A, B)$ are **exactly** the c.e. degrees (realized both by algebraic extensions of $\mathbb{F}_p$ and by algebraic PAC fields of characteristic $0$).
3. **Large PRC fields:** For every set $C$ of primes, there is a pseudo-real closed (PRC, hence large) field $K$ with computable root set $\mathrm{Root}(K)$ such that $\mathrm{Eq}(H_3(K); A, B) \equiv_T C$. In particular, there exists a computable algebraic PRC field $K$ with decidable $\mathrm{Root}(K)$ and $\Sigma^0_1$-complete $\mathrm{Eq}(H_3(K); A, B)$.

**Proof.** Immediate from Theorem 4.1 with $\mathbf{c} = \emptyset$ and Paper 6, Theorems `C:t:spectra` and `C:t:psc`. $\square$

---

#### Corollary 4.5 (Residue-Ring Sandwich and Non-Archimedean Contrast for Nilpotent Structures) [`PROVED-MOD-CITED`]
*(Paper 6, Theorem `C:t:residue`, Corollary `C:c:resring`, Theorem `C:t:tate`)*
1. Let $L \supseteq \mathbb{Q}$ be any field carrying a valuation with residue field $\mathbb{Q}$. For **every** commutative $\mathbb{Q}$-algebra $R$ admitting a ring homomorphism $\varphi \colon R \to L$ (not necessarily a field or a domain), $\mathrm{H10}(\mathbb{Q}) \le_m \mathrm{Eq}(H_3(R); A, B)$ uniformly in $R$. In particular, $\mathrm{Eq}(H_3(R); A, B)$ is $\Sigma^0_1$-hard (via the Bhargava–Burungale theorem that $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$).
2. For $R = \mathbb{Q}((t))$, $\mathrm{Eq}(H_3(\mathbb{Q}((t))); A, B)$ is $\Sigma^0_1$-complete (computably isomorphic to $\mathrm{H10}(\mathbb{Q})$), even though $\mathbb{Q}((t))$ is a large field in which $\mathbb{Z}$ is not Diophantine.
3. For every complete discretely valued field $K$ with uniformizer $\pi$, $\mathcal{N}_3(K\langle z\rangle; z, \pi)$ is undecidable over the $1$-variable Tate algebra $K\langle z\rangle$ (for $K = \mathbb{Q}_p$, $\mathcal{N}_3(\mathbb{Q}_p\langle z\rangle; z)$ already suffices), whereas $\mathcal{N}_3(C(\mathbb{Z}_p, \mathbb{Q}_p); z)$ and $\mathcal{N}_3(C(\mathbb{Q}_p, \mathbb{Q}_p); z)$ are **decidable**.

**Proof.** Immediate from Theorem 4.1 and Paper 6, Theorem `C:t:residue`, Corollary `C:c:resring`, and Theorem `C:t:tate`. $\square$

---

## 5. Adversarial Audit Log and Open Problems

### 5.1 Claims Rejected, Qualified, or Repaired

| Candidate Claim / Construction | Audit Verdict & Reason |
| :--- | :--- |
| Naive rank-marker padding (adding orthogonal symmetric-form blocks of dimensions $D, 2D, 4D$) to achieve unmarked commutative $J^3 = 0$ universality | **REJECTED.** Recovers the symmetrized matrix space and its common radical, but fails to separate the two input modes $U$ and $V$. Replaced by the auxiliary cross-product padding of Theorem 3.2. |
| Augmenting $B(u,v)$ to $\widehat{B}(u,v) = (B(u,v), u \otimes v)$ to eliminate zero divisors | **REJECTED.** Its linearization is injective on $U \otimes V$, so after output compression all bilinear maps of the same dimensions become equivalent, destroying all isomorphism information. |
| Square-zero-vector argument ($x^2 = 0$) for recovering $U', V'$ in commutative $J^3 = 0$ algebras | **REPAIRED.** Polarization of $x^2 = 0$ divides by $2$ and fails in $\operatorname{char}(K) = 2$. Replaced in Theorem 3.2 by totally annihilating subspaces ($\mu(L,L) = 0$) and the characteristic-free functional-contraction argument on $E \otimes V'$ and $U' \otimes F$. |
| Naive trilinear padding $E_1 \times E_2 \times (E_1^* \otimes E_2^*)$ for unmarked socle-degree-3 Gorenstein universality | **REJECTED (obstruction identified).** Admits large mixed totally annihilating subspaces $\langle v_0 \rangle \oplus (E_1^* \otimes v_0^\perp)$ of dimension $1 + \dim E_1(\dim E_2 - 1)$ (Remark 3.4). |
| Universal character test requires testing generators of *every* cyclic prime-power subgroup separately | **REPAIRED.** Unnecessarily strong; Theorem 1.3 proves the exact necessary and sufficient condition is cyclic containment ($L \subseteq \langle \chi \rangle$ for some $\chi \in \mathcal{X}$). |
| Trivial extension $G(A) = A \oplus A^*$ as an *unmarked* Gorenstein reduction | **QUALIFIED.** The dual ideal $A^*$ need not be characteristic (e.g., for $A = K[x]/(x^2)$, $G(A) \cong K[x,y]/(x^2, y^2)$ swaps $x$ and $y$), blocking naive unmarked quotient recovery; remains valid only as a *marked* reduction. |
| Universal determinant-graph gadget with unique lifts or coprime auxiliary kernel | **REFUTED** for fixed $q > 2$, bounded arity, and polynomial dimensions by Theorem 2.2 (Split-Network Obstruction). |
| Universality of equations in general bilinear central extensions $H_B(R)$ | **QUALIFIED.** Associativity and commutator $B(u,v') - B(u',v)$ hold for any bilinear $B \colon U \times V \to W$, but ring-equation universality requires definable restrictions to $U$ and $V$ and nondegeneracy, established here only for $H_3(R)$ (Theorem 4.1). |
| Constant-free group/Lie/nilpotent-ring equations | **QUALIFIED.** Constant-free systems always admit the trivial solution ($1$ or $0$) and are trivially decidable; Theorem 4.1 explicitly tracks the minimal required generators $(A, B)$, $(e_1, e_2)$, $(E, F)$ and named constants $\mathbf{C}$. |

### 5.2 Open Problems

1. **Non-Split Orientation Universality (`OPEN`):** Does $\mathrm{TI}_{\mathrm{SL}} \le_T^P \mathrm{TI}$ hold over a fixed finite field $\mathbb{F}_q$ ($q > 2$)? By Theorem 2.2, any polynomial-size bounded-arity multilinear gadget realizing $\mathrm{SL}_n(\mathbb{F}_q)$ must have a **non-split** automorphism extension $1 \to N \to H \to \mathrm{SL}_n(\mathbb{F}_q) \to 1$ with $\gcd(|N|, |\mathrm{SL}_n(\mathbb{F}_q)|) > 1$ (or be instance-dependent / unbounded-arity).
2. **Unmarked Socle-Degree-3 Gorenstein / Symmetric Trilinear Form $\mathrm{TI}$-Completeness (`OPEN`):** Does ordinary $\mathrm{TI}$ reduce in polynomial time to unmarked isomorphism of standard-graded commutative Gorenstein algebras of socle degree $3$ (equivalently, similarity of concise symmetric trilinear forms $F'(Px, Py, Pz) = c F(x, y, z)$)?
3. **Unmarked 2-Step Nilpotent Lie Algebra $\mathrm{TI}$-Completeness (`OPEN`):** While marked 2-step Lie algebras are $\mathrm{TI}$-complete (and $\mathrm{TI}$-completeness of unmarked 2-step Lie algebras over $\operatorname{char} \ne 2$ is closely tied to alternating matrix-space equivalence), a clean characteristic-free unmarked reduction parallel to Theorem 3.2 (valid in $\operatorname{char} = 2$) remains to be established.
4. **General Bilinear Central Extensions (`OPEN`):** Classify the bilinear maps $B \colon U \times V \to W$ over $\mathbb{Z}$ for which the associated $2$-step nilpotent group scheme $H_B(R)$ satisfies $\mathrm{Eq}(H_B(R); \mathbf{G}) \equiv_m \mathrm{H10}(R)$ uniformly across all commutative unital rings $R$.

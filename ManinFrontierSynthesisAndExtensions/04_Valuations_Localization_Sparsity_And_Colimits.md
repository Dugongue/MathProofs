# Non-Archimedean Banach Unit Balls, Smooth Principal-Open Localization, One-Auxiliary Sparsity, Support-Semiring Relaxations, and Filtered-Colimit Laws

This note develops five connected themes around the Diophantine decidability frontier:
1. **Complete non-Archimedean Banach algebras:** existential definability of the unit ball and residue-algebra transfer for uniform (power-multiplicative) Banach algebras, yielding undecidability for all positive-dimensional reduced affinoid algebras over non-Archimedean local fields.
2. **Smooth principal-open localization:** reduction of arbitrary Diophantine systems to integral points on smooth, geometrically integral, rational principal opens of affine space over $\mathbb{Z}$, over every totally real ring of integers $\mathcal{O}_K$ (uniformly as degree-$5$ hypersurfaces), and over every imaginary quadratic ring of integers $\mathcal{O}_K$.
3. **Unconditional one-auxiliary sparsity lower bounds:** calculus of auxiliary dimension $\operatorname{adim}(A)$ and unconditional lower bounds $\operatorname{adim}(A) \ge 2$ for $\mathbb{N}$, primes, squarefree integers, irrational-density Beatty sequences, sums of two squares, and sets without natural density.
4. **Support-semiring relaxations, relaxation gaps, and filtered-colimit laws:** $\mathrm{NP}$-completeness and Presburger decidability of the interval quotient $\mathcal{I}(\mathbb{Z})$ of the Boolean Laurent semiring $\mathbb{B}[\mathbb{Z}]$, the Complete Relaxation-Gap Lemma, the Filtered-Colimit No-Uniform-Reduction Theorem, computable stage bounds, enumeration-degree bounds, and explicit reconciliation with direct-limit collapse in analytic function rings.
5. **Universal c.e. equivalence relations and Zariski-density complexity:** infinitely many complete classes in every universal c.e. equivalence relation, $\Pi^0_2$-completeness of Zariski density in $\mathbb{A}^n_K$ for every $n \ge 1$ over any computable infinite field $K$, and non-computable stabilization times for degree-$\le d$ vanishing ideals.

Every result is tagged `PROVED` (self-contained), `PROVED-MOD-CITED` (self-contained modulo explicitly cited external or companion-paper theorems), or `OPEN`.

---

## 1. Complete Non-Archimedean Banach Algebra Unit Balls and Residue Transfer

Let $(K, |\cdot|)$ be a complete discretely valued field with valuation ring $\mathcal{O}_K = \{c \in K : |c| \le 1\}$, uniformizer $\pi$ ($0 < |\pi| < 1$), residue field $k = \mathcal{O}_K / \pi \mathcal{O}_K$, and value group $|K^\times| = |\pi|^{\mathbb{Z}}$.

A **uniform (power-multiplicative) commutative non-Archimedean $K$-Banach algebra** is a commutative unital $K$-algebra $\mathcal{A}$ equipped with a complete ultrametric norm $\|\cdot\| : \mathcal{A} \to \mathbb{R}_{\ge 0}$ satisfying:
- $\|0\| = 0$, $\|1\| = 1$, and $\|a + b\| \le \max(\|a\|, \|b\|)$ for all $a, b \in \mathcal{A}$;
- $\|c a\| = |c| \|a\|$ for all $c \in K$ and $a \in \mathcal{A}$;
- $\|a b\| \le \|a\| \|b\|$ and $\|a^n\| = \|a\|^n$ for all $a, b \in \mathcal{A}$ and all $n \ge 1$.

Its **unit ball** is the $\mathcal{O}_K$-subalgebra $\mathcal{A}^\circ := \{a \in \mathcal{A} : \|a\| \le 1\}$.

### Lemma 1.1 (Integrality of Binomial Coefficients) `[PROVED]`
Let $\ell \ge 2$ be an integer. For every $j \ge 0$, the rational number
$$\binom{1/\ell}{j} := \frac{\frac{1}{\ell}\left(\frac{1}{\ell}-1\right)\cdots\left(\frac{1}{\ell}-j+1\right)}{j!}$$
lies in $\mathbb{Z}[1/\ell]$.

**Proof.** Let $p$ be any prime with $p \nmid \ell$. Then $\ell \in \mathbb{Z}_p^\times$, so $1/\ell \in \mathbb{Z}_p$. The polynomial $f_j(t) = \frac{t(t-1)\cdots(t-j+1)}{j!} \in \mathbb{Q}[t]$ is continuous on $\mathbb{Z}_p$ and maps the dense subset $\mathbb{Z} \subset \mathbb{Z}_p$ into $\mathbb{Z} \subseteq \mathbb{Z}_p$. By continuity, $f_j(\mathbb{Z}_p) \subseteq \mathbb{Z}_p$, so $\binom{1/\ell}{j} = f_j(1/\ell) \in \mathbb{Z}_p \cap \mathbb{Q} = \mathbb{Z}_{(p)}$. Since this holds for every prime $p \nmid \ell$, we have $\binom{1/\ell}{j} \in \bigcap_{p \nmid \ell} \mathbb{Z}_{(p)} = \mathbb{Z}[1/\ell]$. $\blacksquare$

### Theorem 1.2 (Uniform Banach Algebra Unit-Ball Theorem) `[PROVED]`
Let $(\mathcal{A}, \|\cdot\|)$ be a uniform commutative non-Archimedean $K$-Banach algebra whose norm takes values in $\{0\} \cup |\pi|^{\frac{1}{e}\mathbb{Z}}$ for some integer $e \ge 1$. Let $\ell \ge 2$ be any integer such that $\ell > e$ and $\operatorname{char}(k) \nmid \ell$ (in particular, if $\|\mathcal{A} \setminus \{0\}\| \subseteq |\pi|^{\mathbb{Z}}$, any $\ell \ge 2$ with $\operatorname{char}(k) \nmid \ell$ works). Then for every $x \in \mathcal{A}$:
$$x \in \mathcal{A}^\circ \iff \exists y \in \mathcal{A} \text{ such that } y^\ell = 1 + \pi x^\ell.$$

**Proof.**
($\Rightarrow$) Suppose $x \in \mathcal{A}^\circ$, so $\|x\| \le 1$. Set $u = \pi x^\ell$. Then $\|u\| = |\pi|\|x\|^\ell \le |\pi| < 1$. Since $\operatorname{char}(k) \nmid \ell$, $\ell$ is a unit in $\mathcal{O}_K$, so the canonical homomorphism $\mathbb{Z} \to \mathcal{O}_K$ extends to $\mathbb{Z}[1/\ell] \to \mathcal{O}_K$. By Lemma 1.1, every $c_j := \binom{1/\ell}{j}$ maps into $\mathcal{O}_K$, hence $|c_j| \le 1$. Thus $\|c_j u^j\| = |c_j|\|u^j\| \le \|u\|^j \le |\pi|^j \to 0$ as $j \to \infty$. Because $\mathcal{A}$ is complete and ultrametric, the series
$$y := \sum_{j=0}^\infty c_j u^j$$
converges in $\mathcal{A}^\circ$. In the formal power series ring $\mathbb{Q}[[T]]$, $\left(\sum_{j=0}^\infty c_j T^j\right)^\ell = 1 + T$, giving the identities in $\mathbb{Z}[1/\ell]$:
$$\sum_{j_1 + \dots + j_\ell = m} c_{j_1} \cdots c_{j_\ell} = \begin{cases} 1 & m \in \{0, 1\}, \\ 0 & m \ge 2. \end{cases}$$
In a non-Archimedean Banach algebra, the Cauchy product of convergent series converges to the product of their sums (since $\max_{j_1+\dots+j_\ell = m} \|c_{j_1} u^{j_1}\| \cdots \|c_{j_\ell} u^{j_\ell}\| \le |\pi|^m \to 0$), whence $y^\ell = 1 + u = 1 + \pi x^\ell$.

($\Leftarrow$) Suppose $y^\ell = 1 + \pi x^\ell$ for some $y \in \mathcal{A}$, and suppose for contradiction that $\|x\| > 1$. Since $\|\mathcal{A} \setminus \{0\}\| \subseteq |\pi|^{\frac{1}{e}\mathbb{Z}}$, we have $\|x\| = |\pi|^{-n/e}$ for some integer $n \ge 1$. By power-multiplicativity,
$$\|\pi x^\ell\| = |\pi|\|x\|^\ell = |\pi|^{(e - \ell n)/e}.$$
Since $\ell > e$ and $n \ge 1$, we have $\ell n \ge \ell > e$, so $e - \ell n < 0$ and therefore $\|\pi x^\ell\| > 1 = \|1\|$. By the strict ultrametric triangle inequality,
$$\|y\|^\ell = \|y^\ell\| = \|1 + \pi x^\ell\| = \|\pi x^\ell\| = |\pi|^{(e - \ell n)/e}.$$
In particular $y \neq 0$, so $\|y\| = |\pi|^{m/e}$ for some $m \in \mathbb{Z}$, giving $|\pi|^{\ell m/e} = |\pi|^{(e - \ell n)/e}$. Since $0 < |\pi| < 1$, we obtain $\ell m = e - \ell n$, hence $\ell \mid e$, contradicting $\ell > e$. $\blacksquare$

> **Remark 1.3 (Sharpness of $\ell > e$ and Discreteness).** The hypothesis $\ell > e$ is sharp: if $e = 3$ and $\ell = 2$, an element $x$ with $\|x\| = |\pi|^{-1/3} > 1$ has $\|\pi x^2\| = |\pi|^{1/3} < 1$, so $1 + \pi x^2$ is a square by the binomial series even though $x \notin \mathcal{A}^\circ$. Likewise, for nondiscrete (e.g., divisible) value groups such as $\mathbb{C}_p\langle z\rangle$, no $\ell$ works because $\ell$-th roots of $\pi$ exist in the base field. Note also that power-multiplicativity is strictly weaker than multiplicativity and covers non-domain algebras (such as products and reduced affinoids with multiple components).

### Theorem 1.4 (Residue-Algebra Transfer for Uniform Banach Algebras) `[PROVED]`
Let $(\mathcal{A}, \|\cdot\|)$ satisfy the hypotheses of Theorem 1.2, and set $\overline{\mathcal{A}} := \mathcal{A}^\circ / \pi \mathcal{A}^\circ$. Let $\mathbf{c} = (c_1, \dots, c_r)$ be a finite tuple in $\mathcal{A}^\circ$ with image $\overline{\mathbf{c}}$ in $\overline{\mathcal{A}}$, and let $O_0 \subseteq \mathcal{O}_K$ be a computable subring whose image $k_0 \subseteq k$ admits a computable section $s : k_0 \to O_0$ (for instance $O_0 = \mathbb{Z}$ when $\operatorname{char}(K) = 0$, or $O_0 = \mathbb{F}_q$ when $K = \mathbb{F}_q((s))$). Then there is a computable many-one reduction:
$$\mathrm{H10}(\overline{\mathcal{A}}; k_0, \overline{\mathbf{c}}) \le_{\mathrm{m}} \mathrm{H10}(\mathcal{A}; O_0, \pi, \mathbf{c}).$$

**Proof.** Fix an integer $\ell > e$ with $\operatorname{char}(k) \nmid \ell$. Given a finite polynomial system $P_1(x) = \dots = P_J(x) = 0$ in unknowns $x = (x_1, \dots, x_n)$ with coefficients in $k_0[\overline{\mathbf{c}}]$, use the computable section $s$ to lift each $P_j$ to a polynomial $\widetilde{P}_j(x)$ over $O_0[\mathbf{c}]$. Construct the system $\Sigma_P$ over $O_0[\pi, \mathbf{c}]$ in unknowns $x_1, \dots, x_n$, $y_1, \dots, y_n$, $h_1, \dots, h_J$, $w_1, \dots, w_J$:
$$y_i^\ell = 1 + \pi x_i^\ell \quad (1 \le i \le n), \qquad w_j^\ell = 1 + \pi h_j^\ell \quad (1 \le j \le J), \qquad \widetilde{P}_j(x) = \pi h_j \quad (1 \le j \le J).$$
- If $P_1(\bar x) = \dots = P_J(\bar x) = 0$ has a solution $\bar x \in \overline{\mathcal{A}}^n$, choose lifts $x_i \in \mathcal{A}^\circ$ of $\bar x_i$. Then $\widetilde{P}_j(x) \in \pi \mathcal{A}^\circ$ for each $j$, so $\widetilde{P}_j(x) = \pi h_j$ for some $h_j \in \mathcal{A}^\circ$. By Theorem 1.2, there exist $y_i, w_j \in \mathcal{A}$ solving $y_i^\ell = 1 + \pi x_i^\ell$ and $w_j^\ell = 1 + \pi h_j^\ell$.
- Conversely, if $\Sigma_P$ has a solution in $\mathcal{A}$, then Theorem 1.2 forces $x_i, h_j \in \mathcal{A}^\circ$ for all $i, j$. Reducing $\widetilde{P}_j(x) = \pi h_j$ modulo $\pi \mathcal{A}^\circ$ yields $P_j(\bar x) = 0$ in $\overline{\mathcal{A}}$ for all $j$. $\blacksquare$

### Corollary 1.5 (Multi-Variable Tate, Laurent, and Reduced Affinoid Algebras) `[PROVED-MOD-CITED]`
1. **(Multi-variable Tate and Laurent affinoid algebras)** For every complete discretely valued field $K$ with residue field $k$, uniformizer $\pi$, and every $m \ge 1$:
   $$\mathrm{H10}(k[z_1, \dots, z_m]; z) \le_{\mathrm{m}} \mathrm{H10}(K\langle z_1, \dots, z_m\rangle; z, \pi),$$
   $$\mathrm{H10}(k[z_1^{\pm 1}, \dots, z_m^{\pm 1}]; z, z^{-1}) \le_{\mathrm{m}} \mathrm{H10}(K\langle z_1^{\pm 1}, \dots, z_m^{\pm 1}\rangle; z, z^{-1}, \pi).$$
   In particular, both are undecidable whenever $\mathrm{H10}(k[z_1,\dots,z_m]; z)$ is undecidable (which holds for every field $k$ by Denef, recovering and extending companion-paper Theorem `C:t:tate(1)` without point-evaluation or separable residue extensions).
2. **(Arbitrary reduced affinoid algebras over local fields)** Let $K$ be a non-Archimedean local field (a finite extension of $\mathbb{Q}_p$ or $\mathbb{F}_q((s))$) with uniformizer $\pi$, and let $\mathcal{A}$ be any reduced $K$-affinoid algebra of Krull dimension $d \ge 1$. Then there exists a finite tuple $\mathbf{c}$ in $\mathcal{A}^\circ$ such that $\mathrm{H10}(\mathcal{A}; \pi, \mathbf{c})$ is $\Sigma^0_1$-hard (hence undecidable).

**Proof.**
(1) The Gauss norm on $K\langle z_1, \dots, z_m\rangle$ and on $K\langle z_1^{\pm 1}, \dots, z_m^{\pm 1}\rangle$ is multiplicative (hence power-multiplicative) with values in $\{0\} \cup |\pi|^{\mathbb{Z}}$ ($e = 1$), and the quotients $\mathcal{A}^\circ / \pi \mathcal{A}^\circ$ are $k[z_1, \dots, z_m]$ and $k[z_1^{\pm 1}, \dots, z_m^{\pm 1}]$, respectively. Apply Theorem 1.4.

(2) Since $\mathcal{A}$ is a reduced $K$-affinoid algebra, its supremum seminorm $\|\cdot\|_{\mathrm{sup}}$ is a complete power-multiplicative $K$-Banach algebra norm (Bosch–Güntzer–Remmert, *Non-Archimedean Analysis*, 6.2.4/1). By Noether normalization for affinoid algebras (BGR 6.1.2/1), there is a finite injective homomorphism $B := K\langle T_1, \dots, T_d\rangle \hookrightarrow \mathcal{A}$. Since $K$ is a local field, $\|\mathcal{A}\setminus\{0\}\|_{\mathrm{sup}} \subseteq |\pi|^{\frac{1}{e}\mathbb{Z}}$ for some $e \ge 1$ (BGR 6.2.1/4), and $\mathcal{A}^\circ$ is the integral closure of $B^\circ = \mathcal{O}_K\langle T_1, \dots, T_d\rangle$ in $\mathcal{A}$ (BGR 6.3.4/1). Since $K$ is either of characteristic $0$ (where the trace pairing gives finiteness) or $F$-finite ($[K : K^p] = p < \infty$, so $B^\circ$ is $F$-finite and hence Nagata by Kunz's theorem), $\mathcal{A}^\circ$ is a finite $B^\circ$-module. Therefore $\overline{\mathcal{A}} = \mathcal{A}^\circ / \pi \mathcal{A}^\circ$ is a finite $k[T_1, \dots, T_d]$-algebra of Krull dimension $d \ge 1$, where $k$ is a finite field. Thus $\overline{\mathcal{A}}$ is an infinite finitely generated commutative ring. Let $\mathbf{c}$ be a finite tuple in $\mathcal{A}^\circ$ whose image generates $\overline{\mathcal{A}}$ as a ring. By companion-paper Theorem `J:t:fg`, $\mathrm{H10}(\overline{\mathcal{A}}; \overline{\mathbf{c}})$ is $1$-complete (hence $\Sigma^0_1$-hard). Theorem 1.4 gives $\mathrm{H10}(\overline{\mathcal{A}}; \overline{\mathbf{c}}) \le_{\mathrm{m}} \mathrm{H10}(\mathcal{A}; \pi, \mathbf{c})$. $\blacksquare$

---

## 2. Smooth Principal-Open Localization over $\mathbb{Z}$ and Rings of Integers $\mathcal{O}_K$

### Lemma 2.1 (Universal Quadraticization) `[PROVED]`
Let $R$ be any commutative unital ring. Given any finite system of polynomial equations $f_1(x) = \dots = f_r(x) = 0$ over $R$ in $x = (x_1, \dots, x_n)$, there is a computable system of polynomial equations $q_1(x, w) = \dots = q_m(x, w) = 0$ over $R$, each of total degree $\le 2$, such that the projection $(x, w) \mapsto x$ induces a scheme isomorphism
$$\operatorname{Spec} R[x, w]/(q_1, \dots, q_m) \xrightarrow{\;\sim\;} \operatorname{Spec} R[x]/(f_1, \dots, f_r).$$
In particular, solvability over every $R$-algebra is preserved, with bijective witness correspondence.

**Proof.** Represent each $f_i$ by an arithmetic circuit over $R[x]$ and introduce one auxiliary variable $w_g$ for each gate, with defining equations $w_g - (u + v) = 0$, $w_g - u v = 0$, $w_g + u = 0$, $w_g - c = 0$ ($c \in R$), and $w_{\mathrm{out}, i} = 0$. Each equation has degree $\le 2$. Eliminating the gate variables inductively in topological order yields inverse $R$-algebra homomorphisms between $R[x, w]/(q)$ and $R[x]/(f)$. $\blacksquare$

### Theorem 2.2 (General Unit-Detector Criterion for Smooth Principal Opens) `[PROVED]`
Let $R$ be a commutative unital ring. Suppose there exist:
1. a polynomial $F \in R[x_1, \dots, x_n]$ whose zero set $Z(F)(R)$ equals $Z(f_1, \dots, f_r)(R)$ for a given system $f_1 = \dots = f_r = 0$, and
2. a polynomial $h \in R[T]$ such that for all $t \in R$, $h(t) \in R^\times \iff t = 0$.

Then the principal open subscheme
$$U := D(h(F(x))) = \operatorname{Spec} R[x_1, \dots, x_n, y] / \big(h(F(x)) y - 1\big) \subset \mathbb{A}^n_R$$
is smooth over $R$ of relative dimension $n$, and the projection $(x, y) \mapsto x$ induces a bijection $U(R) \xrightarrow{\sim} Z(f_1, \dots, f_r)(R)$.

**Proof.** Since $U \cong D(h(F(x)))$ is an open subscheme of $\mathbb{A}^n_R$, $U \to \operatorname{Spec} R$ is smooth of relative dimension $n$ (equivalently, $\frac{\partial}{\partial y}(h(F(x)) y - 1) = h(F(x))$ is a unit in $\mathcal{O}(U)$). For $(x, y) \in R^{n+1}$, $h(F(x)) y = 1$ holds iff $h(F(x)) \in R^\times$ and $y = h(F(x))^{-1}$, which by hypothesis holds iff $F(x) = 0$ and $y = h(0)^{-1}$. $\blacksquare$

### Theorem 2.3 (Smooth Degree-$5$ Principal-Open Localization over Totally Real $\mathcal{O}_K$) `[PROVED-MOD-CITED]`
Let $K$ be a totally real number field (in particular $K = \mathbb{Q}$), and let $R \subseteq \mathcal{O}_K$ be any subring of its ring of integers (for example $R = \mathcal{O}_K$ or $R = \mathbb{Z}$).
1. For any polynomials $f_1, \dots, f_r \in R[x_1, \dots, x_n]$, set $E(x) = \sum_{i=1}^r f_i(x)^2$ and $H(x, t) = 1 + t^2 + E(x) \in R[x, t]$. Then for all $(x, t, y) \in R^{n+2}$:
   $$(1 + t^2 + E(x)) y = 1 \iff f_1(x) = \dots = f_r(x) = 0,\; t = 0,\; y = 1.$$
2. The affine scheme
   $$U := \operatorname{Spec} R[x_1, \dots, x_n, t, y] / \big((1 + t^2 + E(x)) y - 1\big) = D(H) \subset \mathbb{A}^{n+1}_R$$
   is smooth over $R$ of relative dimension $n + 1$, and **every fibre** $U_{\kappa(\mathfrak{p})}$ over every prime $\mathfrak{p} \in \operatorname{Spec} R$ is a nonempty principal open of $\mathbb{A}^{n+1}_{\kappa(\mathfrak{p})}$, hence smooth, geometrically integral, and rational over $\kappa(\mathfrak{p})$.
3. After quadraticization (Lemma 2.1), $\deg H \le 4$, so $U$ is a **degree-$5$ hypersurface** in $\mathbb{A}^{n+2}_R$.
4. For $R = \mathcal{O}_K$ (with $K$ any totally real number field), deciding whether a smooth degree-$5$ principal-open hypersurface $D(H) \subset \mathbb{A}^{m}_{\mathcal{O}_K}$ ($\deg H \le 4$, all fibres geometrically integral and rational) has an $\mathcal{O}_K$-point is **$1$-complete** (and $\Sigma^0_1$-complete). When $K/\mathbb{Q}$ is Galois, the same holds for parameter-free equations over $\mathbb{Z}$.

**Proof.**
(1) The reverse implication is immediate. Conversely, suppose $(1 + t^2 + E(x)) y = 1$ with $x \in R^n$ and $t, y \in R \subseteq \mathcal{O}_K$. Then $1 + t^2 + E(x) \in \mathcal{O}_K^\times$, so $|N_{K/\mathbb{Q}}(1 + t^2 + E(x))| = 1$. Let $\sigma_1, \dots, \sigma_d : K \hookrightarrow \mathbb{R}$ be the $d = [K:\mathbb{Q}]$ real embeddings of $K$. Then
$$N_{K/\mathbb{Q}}(1 + t^2 + E(x)) = \prod_{j=1}^d \left(1 + \sigma_j(t)^2 + \sum_{i=1}^r \sigma_j(f_i(x))^2\right).$$
Each factor is a real number $\ge 1$, so their product has absolute value $1$ if and only if every factor equals $1$, i.e., $\sigma_j(t)^2 + \sum_{i=1}^r \sigma_j(f_i(x))^2 = 0$ for all $j$. Since $\sigma_j(t), \sigma_j(f_i(x)) \in \mathbb{R}$, this forces $\sigma_j(t) = 0$ and $\sigma_j(f_i(x)) = 0$ for all $i, j$. By injectivity of $\sigma_1$, we get $t = 0$ and $f_i(x) = 0$ for all $i$, hence $y = 1$.

(2) Smoothness over $R$ follows from Theorem 2.2. For any prime $\mathfrak{p} \in \operatorname{Spec} R$, the coefficient of $t^2$ in $H(x, t) = 1 + t^2 + E(x)$ is $1 \notin \mathfrak{p}$, so the reduction $\overline{H} \in \kappa(\mathfrak{p})[x, t]$ is nonzero. Hence $U_{\kappa(\mathfrak{p})} = D(\overline{H}) \subset \mathbb{A}^{n+1}_{\kappa(\mathfrak{p})}$ is a nonempty principal open of affine space, which is smooth, geometrically integral, and rational over $\kappa(\mathfrak{p})$.

(3) If every $f_i$ has degree $\le 2$, then $E = \sum f_i^2$ has degree $\le 4$, $H = 1 + t^2 + E$ has degree $\le 4$, and $H(x, t) y - 1$ has degree $\le 5$.

(4) By Koymans–Pagano (and companion-paper Theorem `J:t:fg`), $\mathrm{H10}(\mathcal{O}_K)$ is $1$-complete (and by companion-paper Proposition `C:p:fgchar0` / Theorem `J:t:lattice(d)`, $\mathrm{H10}_{\mathbb{Z}}(\mathcal{O}_K)$ is $1$-complete when $K/\mathbb{Q}$ is Galois). Parts (1)–(3) give a computable many-one reduction to smooth degree-$5$ principal opens, and solvability is c.e., so Myhill's theorem yields $1$-completeness. $\blacksquare$

> **Remark 2.4 (Why $t^2$ Matters, and Why $4E + y^2 = 1$ Fails over $\mathbb{Z}$).** Without the extra term $t^2$, the polynomial $1 + E(x)$ can vanish identically modulo a prime $p$ (e.g., $E = 1^2$ gives $1 + E = 2 \equiv 0 \pmod 2$), making the special fibre $U_{\mathbb{F}_2}$ empty. Adding $t^2$ guarantees nonemptiness and geometric integrality of *every* fibre. By contrast, an alternative equation such as $4E(x) + y^2 = 1$ (with $y$ invertible) has $\partial/\partial y = 2y$, which vanishes in characteristic $2$, so it is smooth only over $\mathbb{Z}[1/2]$, not over $\mathbb{Z}$.

### Theorem 2.5 (Smooth Principal-Open Localization over Imaginary Quadratic $\mathcal{O}_K$) `[PROVED-MOD-CITED]`
Let $K = \mathbb{Q}(\sqrt{-d})$ ($d > 0$ squarefree) be an imaginary quadratic field with ring of integers $\mathcal{O}_K$. Choose any non-square $a \in \mathcal{O}_K \setminus (K^\times)^2$ (e.g., $a = -1$ if $d \neq 1$, or $a = 2$ if $d = 1$), and define the anisotropic binary form $N(u, v) = u^2 - a v^2$.
1. For every $z \in \mathcal{O}_K$, $1 + 5z \in \mathcal{O}_K^\times \iff z = 0$.
2. Given any finite system $f_1 = \dots = f_r = 0$ over $\mathcal{O}_K$, compressing recursively via $F_1 = f_1$, $F_{i+1} = N(F_i, f_{i+1})$, and setting $H(x, t) := 1 + 5(t^2 - a F_r(x)^2)$, the principal open
   $$U = \operatorname{Spec} \mathcal{O}_K[x, t, y] / \big(H(x, t) y - 1\big) = D(H) \subset \mathbb{A}^{n+1}_{\mathcal{O}_K}$$
   is smooth over $\mathcal{O}_K$ with nonempty, smooth, geometrically integral, rational fibres over every prime of $\operatorname{Spec} \mathcal{O}_K$, and $U(\mathcal{O}_K) \xrightarrow{\sim} Z(f_1, \dots, f_r)(\mathcal{O}_K)$.
3. Deciding whether a smooth principal open $D(H) \subset \mathbb{A}^m_{\mathcal{O}_K}$ (with all fibres geometrically integral and rational) has an $\mathcal{O}_K$-point is $1$-complete.

**Proof.**
(1) If $1 + 5z = u \in \mathcal{O}_K^\times$ with $z \neq 0$, then $u \neq 1$ and $25 \mid N_{K/\mathbb{Q}}(5z) = N_{K/\mathbb{Q}}(u - 1)$. However, the unit group $\mathcal{O}_K^\times$ is $\{\pm 1\}$ (for $d \notin \{1,3\}$), $\{\pm 1, \pm i\}$ (for $d = 1$), or $\{\pm 1, \pm \omega, \pm \omega^2\}$ (for $d = 3$). For every $u \in \mathcal{O}_K^\times \setminus \{1\}$, $N_{K/\mathbb{Q}}(u - 1) \in \{1, 2, 3, 4\}$, none of which is divisible by $25$. Contradiction.

(2) Since $a \notin (K^\times)^2$, $N(u, v) = 0 \iff u = v = 0$ in $\mathcal{O}_K$. By induction, $F_r(x) = 0 \iff f_1(x) = \dots = f_r(x) = 0$, and $t^2 - a F_r(x)^2 = 0 \iff t = 0$ and $F_r(x) = 0$. By (1), $H(x, t) \in \mathcal{O}_K^\times \iff t = 0$ and $f_1(x) = \dots = f_r(x) = 0$. For any prime $\mathfrak{p} \in \operatorname{Spec} \mathcal{O}_K$: if $\mathfrak{p} \mid 5$, then $H \equiv 1 \not\equiv 0 \pmod{\mathfrak{p}}$; if $\mathfrak{p} \nmid 5$, then the coefficient $5$ of $t^2$ in $H$ lies outside $\mathfrak{p}$, so $H \not\equiv 0 \pmod{\mathfrak{p}}$. Hence every fibre $U_{\kappa(\mathfrak{p})}$ is a nonempty principal open of $\mathbb{A}^{n+1}_{\kappa(\mathfrak{p})}$.

(3) Immediate from (2) and companion-paper Theorem `J:t:fg` (and `J:t:lattice(d)` since imaginary quadratic $K/\mathbb{Q}$ is Galois). $\blacksquare$

> **Open Problem 2.6** `[OPEN]` Does there exist a polynomial unit detector $h \in \mathcal{O}_K[T]$ (satisfying $h(t) \in \mathcal{O}_K^\times \iff t = 0$) for number fields $K$ of mixed signature with infinite unit group, such as $K = \mathbb{Q}(\sqrt[3]{2})$?

---

## 3. Unconditional One-Auxiliary-Unknown Sparsity Lower Bounds

For a Diophantine subset $A \subseteq \mathbb{Z}$, define its **auxiliary dimension** $\operatorname{adim}(A) \in \mathbb{N}$ to be the minimum $k \ge 0$ such that there exists $P \in \mathbb{Z}[u, z_1, \dots, z_k]$ with
$$A = \{u \in \mathbb{Z} : \exists z_1, \dots, z_k \in \mathbb{Z},\; P(u, z_1, \dots, z_k) = 0\}.$$
(Over $\mathbb{Z}$, a finite system $P_1 = \dots = P_r = 0$ is equivalent to $\sum_{i=1}^r P_i^2 = 0$ with the same auxiliary unknowns, so single-equation and finite-system auxiliary dimensions coincide.)

### Proposition 3.1 (Calculus of Auxiliary Dimension) `[PROVED-MOD-CITED]`
For Diophantine subsets $A, B \subseteq \mathbb{Z}$:
1. $\operatorname{adim}(A) = 0$ if and only if $A$ is finite or $A = \mathbb{Z}$.
2. $\operatorname{adim}(A \cap B) \le \operatorname{adim}(A) + \operatorname{adim}(B)$.
3. $\operatorname{adim}(A \cup B) \le \max(\operatorname{adim}(A), \operatorname{adim}(B))$.
4. For every polynomial $f \in \mathbb{Z}[v]$, $\operatorname{adim}(f^{-1}(A)) \le \operatorname{adim}(A)$.
5. There exists a universal finite constant $C_0 \in \mathbb{N}$ such that $\operatorname{adim}(A) \le C_0$ for every c.e. subset $A \subseteq \mathbb{Z}$.

**Proof.**
(1) A univariate polynomial $P(u) \in \mathbb{Z}[u]$ vanishes on all of $\mathbb{Z}$ if $P \equiv 0$, and on finitely many integers otherwise.
(2) If $A = \{u : \exists z \in \mathbb{Z}^a, P(u, z) = 0\}$ and $B = \{u : \exists w \in \mathbb{Z}^b, Q(u, w) = 0\}$, then $A \cap B = \{u : \exists (z, w) \in \mathbb{Z}^{a+b}, P(u, z)^2 + Q(u, w)^2 = 0\}$.
(3) Let $k = \max(a, b)$; padding the shorter tuple with dummy unknowns yields $A \cup B = \{u : \exists z \in \mathbb{Z}^k, P(u, z) Q(u, z) = 0\}$.
(4) $f^{-1}(A) = \{v : \exists z \in \mathbb{Z}^a, P(f(v), z) = 0\}$.
(5) By the DPRM theorem applied to a universal c.e. relation $U \subseteq \mathbb{N} \times \mathbb{Z}$, there exists $P_U \in \mathbb{Z}[e, u, z_1, \dots, z_{C_0}]$ such that $(e, u) \in U \iff \exists z \in \mathbb{Z}^{C_0}, P_U(e, u, z) = 0$. Specializing $e$ to an index of $A$ gives $\operatorname{adim}(A) \le C_0$. $\blacksquare$

### Theorem 3.2 (Unconditional One-Auxiliary Density and Sparsity Dichotomy) `[PROVED-MOD-CITED]`
Let $A \subseteq \mathbb{Z}$ satisfy $\operatorname{adim}(A) \le 1$. Set $A^+(X) := |A \cap [1, X]|$ and $A^-(X) := |A \cap [-X, -1]|$. Then:
1. There exists a rational number $q \in \mathbb{Q} \cap [0, 1]$ such that as $X \to \infty$,
   $$A^+(X) = q X + O(\sqrt{X}) \qquad \text{and} \qquad A^-(X) = q X + O(\sqrt{X}).$$
   In particular, the one-sided natural densities $d^+(A) := \lim_{X\to\infty} A^+(X)/X$ and $d^-(A) := \lim_{X\to\infty} A^-(X)/X$ both exist, are equal, and are rational.
2. **(Sparse-or-periodic dichotomy)** If $d^+(A) = 0$ (or $d^-(A) = 0$), then $|A \cap [-X, X]| = O(\sqrt{X})$.

**Proof.** By companion-paper Theorem `J:t:onevar`, $A = F \cup P \cup E$, where $F \subseteq \mathbb{Z}$ is finite, $P = \bigcup_{j=1}^s (a_j + m_j \mathbb{Z})$ is a finite union of residue classes ($m_j \ge 1$, possibly $s = 0$), and $|E \cap [-X, X]| = O(\sqrt{X})$. If $s = 0$, take $q = 0$; then $|A \cap [-X, X]| \le |F| + |E \cap [-X, X]| = O(\sqrt{X})$. If $s \ge 1$, let $M = \operatorname{lcm}(m_1, \dots, m_s)$ and $r = |P \cap [0, M-1]|$, and set $q = r/M \in \mathbb{Q} \cap [0, 1]$. Then $|P \cap [1, X]| = q X + O(1)$ and $|P \cap [-X, -1]| = q X + O(1)$. Since $A$ differs from $P$ on a subset of $F \cup E$ of size $O(\sqrt{X})$ in $[-X, X]$, both $A^+(X)$ and $A^-(X)$ equal $q X + O(\sqrt{X})$. Finally, $d^+(A) = 0$ forces $q = 0$, hence $P = \emptyset$ and $|A \cap [-X, X]| = O(\sqrt{X})$. $\blacksquare$

### Corollary 3.3 (Unconditional $\operatorname{adim}(A) \ge 2$ Lower Bounds) `[PROVED-MOD-CITED]`
Each of the following Diophantine subsets $A \subseteq \mathbb{Z}$ satisfies $\operatorname{adim}(A) \ge 2$ unconditionally:
1. $\mathbb{N} = \{u \in \mathbb{Z} : u \ge 0\}$ (and more generally any set with $d^+(A) \neq d^-(A)$, or any subset of $\mathbb{N}$ with $A^+(X) \neq O(\sqrt{X})$).
2. The set of primes $\mathbb{P}$ and the symmetric set $\pm \mathbb{P}$.
3. The set of positive squarefree integers $Q_{\mathrm{sf}}^+$ and the symmetric set of all squarefree integers $Q_{\mathrm{sf}} = \{n \in \mathbb{Z} : n \text{ is squarefree}\}$.
4. Every Beatty sequence $B_\alpha = \{\lfloor n\alpha \rfloor : n \in \mathbb{Z}\}$ (or $n \in \mathbb{N}$) for any computable irrational $\alpha > 1$.
5. The set $S_2 = \{n \in \mathbb{Z} : |n| = a^2 + b^2 \text{ for some } a, b \in \mathbb{Z}\}$ (and $S_2 \cap \mathbb{N}$).
6. Any c.e. subset $A \subseteq \mathbb{Z}$ whose one-sided natural density $d^+(A)$ does not exist (for instance $\bigcup_{k \ge 0} [2^{2k}, 2^{2k+1}]$).

**Proof.** Each set is c.e. (hence Diophantine by DPRM), and violates Theorem 3.2:
(1) $d^+(\mathbb{N}) = 1 \neq 0 = d^-(\mathbb{N})$.
(2) $d^+(\mathbb{P}) = 0$, yet by Chebyshev's elementary lower bound $\pi(X) \gg X / \log X$, violating $|A \cap [-X, X]| = O(\sqrt{X})$ (same for $\pm \mathbb{P}$).
(3) $d^+(Q_{\mathrm{sf}}^+) = d^+(Q_{\mathrm{sf}}) = 6/\pi^2 \notin \mathbb{Q}$.
(4) $d^+(B_\alpha) = 1/\alpha \notin \mathbb{Q}$.
(5) $d^+(S_2) = 0$, yet by Landau's theorem $|S_2 \cap [1, X]| \sim c X / \sqrt{\log X} \gg \sqrt{X}$ (in fact, even elementarily, the primes $p \equiv 1 \pmod 4$ lie in $S_2$ and already have count $\gg X / \log X$).
(6) $d^+(A)$ does not exist. $\blacksquare$

> **Open Problem 3.4** `[OPEN]` Does $\operatorname{adim}(\mathbb{N}) = 2$ or $\operatorname{adim}(\mathbb{N}) = 3$? (Gauss's three-triangular-numbers / $u = a^2 + b^2 + c^2 + c$ gives $\operatorname{adim}(\mathbb{N}) \le 3$, and Corollary 3.3 gives $\operatorname{adim}(\mathbb{N}) \ge 2$.)

---

## 4. Support-Semiring Relaxations, Relaxation Gaps, and Filtered-Colimit Laws

### 4.1 The Interval Quotient of $\mathbb{B}[\mathbb{Z}]$

Let $\mathbb{B}[\mathbb{Z}]$ be the Boolean Laurent semiring of finite subsets of $\mathbb{Z}$ with addition $\cup$ ($0 = \emptyset$) and multiplication given by Minkowski sum $X + Y = \{x + y : x \in X, y \in Y\}$ ($1 = \{0\}$). Define the **integer-interval semiring**
$$\mathcal{I}(\mathbb{Z}) := \{\emptyset\} \cup \{[a, b] \cap \mathbb{Z} : a, b \in \mathbb{Z},\; a \le b\},$$
with convexified union $I \oplus J := \operatorname{conv}_{\mathbb{Z}}(I \cup J)$ and Minkowski sum $I \odot J := I + J$, where $\operatorname{conv}_{\mathbb{Z}}(\emptyset) = \emptyset$ and $\operatorname{conv}_{\mathbb{Z}}(S) = [\min S, \max S] \cap \mathbb{Z}$ for nonempty finite $S \subseteq \mathbb{Z}$.

### Theorem 4.1 (Interval Quotient: Presburger Decidability and $\mathrm{NP}$-Completeness) `[PROVED]`
1. The map $\operatorname{conv}_{\mathbb{Z}} : \mathbb{B}[\mathbb{Z}] \to \mathcal{I}(\mathbb{Z})$ is a surjective semiring homomorphism. In particular, $\mathcal{I}(\mathbb{Z})$ is a non-selective idempotent commutative semiring (e.g., $[0,0] \oplus [2,2] = [0,2]$) that identifies $\{0, 2\}$ with $\{0, 1, 2\}$.
2. The full first-order theory $\operatorname{Th}(\mathcal{I}(\mathbb{Z}); \oplus, \odot, \{c\}_{c \in \mathcal{I}(\mathbb{Z})})$ is decidable.
3. Solvability of finite systems of polynomial equations over $\mathcal{I}(\mathbb{Z})$ (with interval constants) is **$\mathrm{NP}$-complete**.

**Proof.**
(1) Clearly $\operatorname{conv}_{\mathbb{Z}}(\emptyset) = \emptyset$ and $\operatorname{conv}_{\mathbb{Z}}(\{0\}) = [0, 0]$. For nonempty finite $S, T \subseteq \mathbb{Z}$, $\min(S \cup T) = \min(\min S, \min T)$ and $\max(S \cup T) = \max(\max S, \max T)$, so $\operatorname{conv}_{\mathbb{Z}}(S \cup T) = \operatorname{conv}_{\mathbb{Z}}(S) \oplus \operatorname{conv}_{\mathbb{Z}}(T)$. Likewise $\min(S + T) = \min S + \min T$ and $\max(S + T) = \max S + \max T$, and $[a, b] + [c, d] = [a + c, b + d]$ (any $k \in [a+c, b+d]$ equals $(k - c) + c$ if $k \le b + c$ and $b + (k - b)$ if $k > b + c$), so $\operatorname{conv}_{\mathbb{Z}}(S + T) = \operatorname{conv}_{\mathbb{Z}}(S) \odot \operatorname{conv}_{\mathbb{Z}}(T)$. The cases with $\emptyset$ are immediate. Since $\operatorname{conv}_{\mathbb{Z}}$ is surjective onto $\mathcal{I}(\mathbb{Z})$ and preserves $0, 1, +, \cdot$, $\mathcal{I}(\mathbb{Z})$ is a commutative semiring.

(2) Encode each element of $\mathcal{I}(\mathbb{Z})$ by $(\varepsilon, a, b) \in \{0, 1\} \times \mathbb{Z}^2$ with $(\varepsilon = 0 \Rightarrow a = b = 0)$ representing $\emptyset$, and $(\varepsilon = 1 \Rightarrow a \le b)$ representing $[a, b]$. Both $\oplus$ (using $\min, \max$) and $\odot$ (using $+$) are quantifier-free definable in Presburger arithmetic $(\mathbb{Z}; 0, 1, +, <)$. Hence $\operatorname{Th}(\mathcal{I}(\mathbb{Z}))$ interprets in Presburger arithmetic and is decidable.

(3) *Membership in $\mathrm{NP}$:* Given a system of polynomial equations $P_r(X) = Q_r(X)$ ($1 \le r \le m$) in $X_1, \dots, X_n$, nondeterministically guess which $X_i$ are $\emptyset$ and delete all monomials containing an empty variable. For each remaining variable $X_i = [a_i, b_i]$ ($a_i \le b_i$), each surviving monomial $c \odot \prod_i X_i^{e_i}$ has lower endpoint $\min(c) + \sum_i e_i a_i$ and upper endpoint $\max(c) + \sum_i e_i b_i$, both linear in $(a, b)$. For each equation $P_r(X) = Q_r(X)$, verify that either both sides are empty or both are nonempty; in the latter case, nondeterministically guess which surviving monomials on each side attain the minimum lower endpoint and the maximum upper endpoint. This produces a polynomial-size integer linear program in $(a_1, b_1, \dots, a_n, b_n)$, whose feasibility is in $\mathrm{NP}$ (Papadimitriou).

*$\mathrm{NP}$-hardness:* Reduce from $3$-SAT. For each Boolean variable $v_i$, introduce unknowns $X_i, \overline{X}_i$ and impose
$$X_i \oplus \overline{X}_i = [0, 1], \qquad X_i \odot \overline{X}_i = [1, 1].$$
If $X_i = [a, b]$ and $\overline{X}_i = [c, d]$ solve these, then $a + c = 1 = b + d$ with $a \le b$ and $c \le d$ forces $a = b$ and $c = d$, so $X_i = [a, a]$ and $\overline{X}_i = [c, c]$ with $a + c = 1$; then $[\min(a,c), \max(a,c)] = [0, 1]$ forces $(X_i, \overline{X}_i) \in \{([0,0], [1,1]), ([1,1], [0,0])\}$. Identify $[1,1]$ with $\mathrm{true}$ and $[0,0]$ with $\mathrm{false}$. Each $3$-SAT clause $\ell_1 \vee \ell_2 \vee \ell_3$ is encoded by $L_1 \oplus L_2 \oplus L_3 \oplus [0, 0] = [0, 1]$, which holds iff at least one literal $L_j$ equals $[1, 1]$. $\blacksquare$

### 4.2 The Complete Relaxation-Gap Lemma

### Theorem 4.2 (Complete Relaxation-Gap Lemma) `[PROVED]`
Let $P \subseteq \mathbb{N}$ be a $\Sigma^0_1$-complete set, and let $R \subseteq \mathbb{N}$ be any computable set with $P \subseteq R$. Then the **relaxation gap** $G := R \setminus P$ is **$\Pi^0_1$-complete**.

**Proof.** Since $R$ is computable and $P \in \Sigma^0_1$, $G = R \cap \overline{P} \in \Pi^0_1$. Because $P$ is undecidable and $R$ is computable, $P \subsetneq R$, so we may fix an element $g_0 \in G = R \setminus P$. Define the computable function $f : \mathbb{N} \to \mathbb{N}$ by
$$f(x) := \begin{cases} x & \text{if } x \in R, \\ g_0 & \text{if } x \notin R. \end{cases}$$
If $x \in R$, then $f(x) = x$, and $x \in G \iff x \notin P$. If $x \notin R$, then $x \notin P$ (as $P \subseteq R$) and $f(x) = g_0 \in G$. Thus $x \in \overline{P} \iff f(x) \in G$ for all $x \in \mathbb{N}$. Since $\overline{P}$ is $\Pi^0_1$-complete, $G$ is $\Pi^0_1$-complete. $\blacksquare$

### Corollary 4.3 (Complete False-Positive Regions Across Relaxations) `[PROVED-MOD-CITED]`
Each of the following relaxation gaps is $\Pi^0_1$-complete:
1. **(Interval relaxation of $\mathbb{B}[\mathbb{Z}]$)** Polynomial systems over $\mathbb{B}[\mathbb{Z}]$ (with constants $1, \{1\}$) that are solvable in $\mathcal{I}(\mathbb{Z})$ but unsolvable in $\mathbb{B}[\mathbb{Z}]$ (combining companion-paper Theorem `J:t:BZ` with Theorems 4.1 and 4.2).
2. **(Local-to-global failure regions)** Polynomial systems over $\mathbb{Z}$ (or $\mathcal{O}_K$) that are solvable in $\mathbb{R}$ (or in $\mathbb{Z}_p$ for a fixed finite set of primes, or in $\mathbb{R} \times \prod_p \mathbb{Z}_p$) yet have no $\mathbb{Z}$-solution (resp. $\mathcal{O}_K$-solution).
3. **(Coercive real-energy relaxation)** Quartic energy polynomials $E(x) = \sum q_i(x)^2$ over $\mathbb{Z}$ with $\inf_{x \in \mathbb{R}^n} E(x) = 0$ yet $\min_{x \in \mathbb{Z}^n} E(x) \ge 1$. $\blacksquare$

### 4.3 Filtered-Colimit Laws and Reconciliation with Analytic Direct-Limit Collapse

Let $(R_i, \varphi_{ij})_{i \le j \in I}$ be a directed system of commutative rings with compatible named constants $\mathbf{c}_i$ ($\varphi_{ij}(\mathbf{c}_i) = \mathbf{c}_j$), and let $R = \varinjlim_{i \in I} R_i$ with induced constants $\mathbf{c}$.

### Theorem 4.4 (Filtered-Colimit Union, No-Uniform-Reduction, Stage-Bound, and Enumeration-Degree Laws) `[PROVED]`
1. **(Union law)** $\mathrm{H10}(R; \mathbf{c}) = \bigcup_{i \in I} \mathrm{H10}(R_i; \mathbf{c}_i)$.
2. **(No-Uniform-Reduction Theorem)** If $\mathrm{H10}(R; \mathbf{c})$ is decidable and $K \subseteq \mathbb{N}$ is undecidable, then there is no computable function $f$ from $\mathbb{N}$ to finite systems over $\mathbb{Z}[\mathbf{c}]$ that is simultaneously a many-one reduction $K \le_{\mathrm{m}} \mathrm{H10}(R_i; \mathbf{c}_i)$ for all $i$ in a cofinal subset $I' \subseteq I$.
3. **(Computable stage-bound theorem)** Suppose $I = (\mathbb{N}, \le)$, $\mathrm{H10}(R; \mathbf{c})$ is decidable, and the stage-membership relation $\{(n, S) : S \in \mathrm{H10}(R_n; \mathbf{c}_n)\}$ is c.e. Then there is a computable function $N(S)$ such that every $S \in \mathrm{H10}(R; \mathbf{c})$ already belongs to $\mathrm{H10}(R_{N(S)}; \mathbf{c}_{N(S)})$.
4. **(Enumeration-degree bound)** Let $(R_i)_{i \in \mathbb{N}}$ be a family of rings in a common constant language such that $\{(i, S) : S \in \mathrm{H10}(R_i; \mathbf{c})\}$ is c.e. For any directed set of indices $D \subseteq \mathbb{N}$ with colimit $M_D = \varinjlim_{i \in D} R_i$, $\mathrm{H10}(M_D; \mathbf{c})$ is enumeration-reducible to $D$ ($\mathrm{H10}(M_D; \mathbf{c}) \le_{\mathrm{e}} D$), hence $\mathrm{H10}(M_D; \mathbf{c}) \le_{\mathrm{T}} D'$.

**Proof.**
(1) A finite system $S$ over $\mathbb{Z}[\mathbf{c}]$ involves finitely many unknowns and finitely many polynomial equations; any solution in $R$ lifts to some stage $R_{i_0}$, and the finitely many equations hold at some stage $j \ge i_0$. Conversely, any solution in $R_i$ maps to a solution in $R$.

(2) Suppose $n \in K \iff f(n) \in \mathrm{H10}(R_i; \mathbf{c}_i)$ for all $i \in I'$ with $I' \subseteq I$ cofinal. By (1) and cofinality, $\mathrm{H10}(R; \mathbf{c}) = \bigcup_{i \in I'} \mathrm{H10}(R_i; \mathbf{c}_i)$, so $f(n) \in \mathrm{H10}(R; \mathbf{c}) \iff n \in K$. Thus $K \le_{\mathrm{m}} \mathrm{H10}(R; \mathbf{c})$, contradicting that $\mathrm{H10}(R; \mathbf{c})$ is decidable and $K$ is undecidable.

(3) Given $S$, decide whether $S \in \mathrm{H10}(R; \mathbf{c})$. If not, set $N(S) = 0$. If so, by (1) there exists $n$ with $(n, S)$ in the c.e. relation $\{(n, S) : S \in \mathrm{H10}(R_n; \mathbf{c}_n)\}$; search the enumeration until the first such $n$ appears and output $N(S) = n$.

(4) By (1), $S \in \mathrm{H10}(M_D; \mathbf{c}) \iff \exists i \in D,\; (i, S) \in E$, where $E = \{(i, S) : S \in \mathrm{H10}(R_i; \mathbf{c})\}$ is c.e. This is directly an enumeration reduction $\mathrm{H10}(M_D; \mathbf{c}) \le_{\mathrm{e}} D$, so $\mathrm{H10}(M_D; \mathbf{c})$ is c.e. in $D$, whence $\mathrm{H10}(M_D; \mathbf{c}) \le_{\mathrm{T}} D'$. $\blacksquare$

### Remark 4.5 (Explicit Reconciliation with Companion-Paper `D:p:continuation` and `J:t:lattice(d)`) `[PROVED-MOD-CITED]`
Theorem 4.4(2) explains why there is no contradiction in either of the companion paper's direct-limit collapses:
1. **Analytic germs (`D:p:continuation`):** Each ring $R_n = \mathcal{O}(D_{1/n})$ ($D_r = \{z \in \mathbb{C}^2 : |z| < r\}$) has $\Sigma^0_1$-hard $\mathrm{H10}(\mathcal{O}(D_{1/n}); z_1, z_2)$, yet the filtered colimit $\mathbb{C}\{z_1, z_2\} = \varinjlim_n \mathcal{O}(D_{1/n})$ has decidable $\mathrm{H10}(\mathbb{C}\{z_1, z_2\}; z_1, z_2)$. In the proof of companion-paper Theorem `D:t:sandwichB`, the reduction $G \mapsto S^{(n)}_G$ for stage $n$ rescales the Noether normalization $\pi : W_G \to \mathbb{A}^2_{\mathbb{Q}}$ by an **$n$-dependent** integer $\lambda_G(n) > n \sqrt{\rho_0(G)}$ (where $\rho_0(G)$ is the Hardt triviality radius of $(W_G, A)$). Consequently, no single reduction $f$ works across all stages $n$: for any fixed stage $n$, the image $\pi'(A(\mathbb{C}))$ misses $0$, so passing to a sufficiently small disc $D_{1/m}$ ($m \gg n$) pushes the boundary curve $A$ outside $D_{1/m}$, trivializing the $H^2$ obstruction and making every instance $S^{(n)}_G$ solvable in $\mathcal{O}(D_{1/m})$.
2. **Algebraic integers (`J:t:lattice(d)`):** $\overline{\mathbb{Z}} = \bigcup_K \mathcal{O}_K$ ($K/\mathbb{Q}$ finite Galois) has decidable $\mathrm{H10}_{\mathbb{Z}}(\overline{\mathbb{Z}})$ (Rumely), while every stage $\mathcal{O}_K$ has $1$-complete $\mathrm{H10}_{\mathbb{Z}}(\mathcal{O}_K)$. Here the reduction $f_K$ depends on $K$ through the minimal polynomial of a primitive element of $K$ and the $K$-dependent Koymans–Pagano definition of $\mathbb{Z}$ in $\mathcal{O}_K$, so no uniform reduction holds across cofinally many $K$.

---

## 5. Universal c.e. Equivalence Relations and Zariski-Density Bounds

### Proposition 5.1 (Infinitely Many Complete Classes in Universal Ceers) `[PROVED]`
Let $E \subseteq \mathbb{N} \times \mathbb{N}$ be a **universal c.e. equivalence relation** (every c.e. equivalence relation $F$ computably reduces to $E$: $x F y \iff g(x) E g(y)$ for some computable $g$). Then $E$ has a computable sequence $(a_i)_{i \in \mathbb{N}}$ of representatives whose equivalence classes $[a_i]_E := \{z \in \mathbb{N} : z E a_i\}$ are pairwise disjoint and each $\Sigma^0_1$-complete.

**Proof.** Fix a $\Sigma^0_1$-complete set $K \subseteq \mathbb{N}$ and fix $k_0 \in K$. Define the c.e. equivalence relation $F$ on $\mathbb{N}$ (via a computable pairing $\langle \cdot, \cdot \rangle$) by
$$\langle i, x \rangle F \langle j, y \rangle \iff i = j \;\wedge\; \big(x = y \;\vee\; (x \in K \wedge y \in K)\big).$$
Let $g : \mathbb{N} \to \mathbb{N}$ be a computable reduction from $F$ to $E$, and set $a_i := g(\langle i, k_0 \rangle)$. For $i \neq j$, $\langle i, k_0 \rangle \not F \langle j, k_0 \rangle$, so $a_i \not E a_j$, whence the classes $[a_i]_E$ are pairwise disjoint. For each fixed $i$, $[a_i]_E$ is c.e., and for every $x \in \mathbb{N}$:
$$x \in K \iff \langle i, x \rangle F \langle i, k_0 \rangle \iff g(\langle i, x \rangle) \in [a_i]_E$$
(since $k_0 \in K$, both sides hold when $x = k_0$, and when $x \neq k_0$ the middle condition reduces to $x \in K$). Thus $K \le_{\mathrm{m}} [a_i]_E$, so $[a_i]_E$ is $\Sigma^0_1$-complete. $\blacksquare$

### Theorem 5.2 (Zariski Density and Vanishing-Ideal Stabilization for c.e. Sets) `[PROVED]`
Let $K$ be a computable infinite field, let $n \ge 1$, and let $(W_e)_{e \in \mathbb{N}}$ be a standard effective enumeration of all c.e. subsets of $K^n$ (with finite stage approximations $W_e = \bigcup_{s=0}^\infty W_{e,s}$).
1. **(Monotone finite properties)** If $\mathcal{P}$ is any decidable, upward-closed property of finite subsets of $K^n$, then $\{e : \exists s,\; \mathcal{P}(W_{e,s})\} \in \Sigma^0_1$.
2. **($\Pi^0_2$-completeness of Zariski density in all dimensions)** The set
   $$\mathrm{ZD}_n(K) := \{e \in \mathbb{N} : W_e \text{ is Zariski dense in } \mathbb{A}^n_K\}$$
   is **$\Pi^0_2$-complete** for every $n \ge 1$.
3. **(Degree-$\le d$ vanishing-subspace stabilization)** For each $d \ge 0$, let $V_d = K[x_1, \dots, x_n]_{\le d}$ and $I_d(S) = \{f \in V_d : f(w) = 0 \;\forall w \in S\}$. As $s$ increases, $I_d(W_{e,s})$ undergoes at most $\binom{n+d}{d}$ strict decreases and stabilizes at a finite stage $s^*(e, d)$ with $I_d(W_{e, s^*}) = I_d(W_e)$. However, even for $n = 1$ and $d = 0$, there is **no computable upper bound** on $s^*(e, d)$.

**Proof.**
(1) Immediate from $\exists s,\; \mathcal{P}(W_{e,s})$ with decidable matrix.

(2) *Upper bound:* $W_e$ is Zariski dense in $\mathbb{A}^n_K$ iff $\forall f \in K[x_1, \dots, x_n] \setminus \{0\}\; \exists w \in W_e\; (f(w) \neq 0)$. Since $K$ is computable, $K[x_1, \dots, x_n] \setminus \{0\}$ is computable and $f(w) \neq 0$ is decidable, so $\mathrm{ZD}_n(K) \in \Pi^0_2$.

*Lower bound:* Fix a computable enumeration $(p_0, p_1, p_2, \dots)$ of $K^n$. Given an index $e$ of a c.e. set $U_e \subseteq \mathbb{N}$, computably define an index $h(e)$ of a c.e. subset $W_{h(e)} \subseteq K^n$ by enumerating $p_k$ into $W_{h(e)}$ whenever $|U_{e,s}| \ge k + 1$. If $U_e$ is infinite, then $W_{h(e)} = K^n$, which is Zariski dense in $\mathbb{A}^n_K$ because $K$ is infinite. If $U_e$ is finite, then $W_{h(e)}$ is finite, hence vanishes on the nonzero polynomial $\prod_{v \in W_{h(e)}} (x_1 - v_1)$ and is not Zariski dense. Thus $\mathrm{Inf} \le_{\mathrm{m}} \mathrm{ZD}_n(K)$, proving $\Pi^0_2$-completeness.

(3) Since $V_d \supseteq I_d(W_{e,0}) \supseteq I_d(W_{e,1}) \supseteq \dots$ is a descending chain of $K$-subspaces of $V_d$ and $\dim_K V_d = \binom{n+d}{d}$, there are at most $\binom{n+d}{d}$ strict inclusions, so $I_d(W_{e,s})$ stabilizes at some finite stage $s^*(e, d)$. For $n = 1, d = 0$, $V_0 = K$ has dimension $1$. Given an index $e$ of a Turing machine, define $W_{g(e), s} = \emptyset$ until $\varphi_e(e)$ halts, and $W_{g(e), s} = \{0\}$ thereafter. Then $I_0(W_{g(e), s})$ drops from $K$ to $\{0\}$ precisely at the halting stage of $\varphi_e(e)$. A computable bound $T(e) \ge s^*(g(e), 0)$ would decide $\varphi_e(e)\downarrow \iff W_{g(e), T(e)} \neq \emptyset$, contradiction. $\blacksquare$

---

## 6. Adversarial Audit and Corrections Log

The following table records the principal audit findings, corrections, and extensions made relative to earlier draft notes:

| Topic | Audit Finding / Issue | Resolution |
|---|---|---|
| Non-Archimedean Banach unit ball | Earlier note required a *multiplicative* norm with values in $|\pi|^{\mathbb{Z}}$; did not check ramified norm values $|\pi|^{\frac{1}{e}\mathbb{Z}}$ or non-domain affinoids. | Strengthened to **power-multiplicative (uniform)** norms with values in $|\pi|^{\frac{1}{e}\mathbb{Z}}$ and sharp threshold $\ell > e$ (Remark 1.3 gives counterexample for $\ell \le e$); combined with `J:t:fg` to prove $\Sigma^0_1$-hardness for **all positive-dimensional reduced affinoid algebras over local fields** (Corollary 1.5). |
| Smooth principal-open localization | Earlier note checked $(1+E)y = 1$ only over $\mathbb{Z}$; special fibre $U_{\mathbb{F}_p}$ could be empty when $1+E \equiv 0 \pmod p$ (e.g. $E=1^2$, $p=2$). Earlier $4E+y^2=1$ failed smoothness at $p=2$. | Added dummy variable $t^2$ to guarantee **every fibre** is nonempty, smooth, geometrically integral, and rational; extended to **all totally real $\mathcal{O}_K$** (uniform degree $5$, Theorem 2.3) and **all imaginary quadratic $\mathcal{O}_K$** (via $1+5z$, Theorem 2.5). |
| One-auxiliary sparsity bounds | Earlier note left lower bounds $\operatorname{adim}(A) \ge 2$ conditional on an unverified plane-curve theorem. | Made **unconditional** via companion-paper Theorem `J:t:onevar`, with explicit $O(\sqrt{X})$ error term and sparse-or-periodic dichotomy (Theorem 3.2, Corollary 3.3). |
| Interval quotient $\mathcal{I}(\mathbb{Z})$ | Earlier note proved only Presburger decidability and left $\mathbb{B}[\mathbb{Z}]$ hardness conditional. | Made $\mathbb{B}[\mathbb{Z}]$ hardness unconditional via `J:t:BZ`, proved exact **$\mathrm{NP}$-completeness** of polynomial systems over $\mathcal{I}(\mathbb{Z})$ (Theorem 4.1), and derived $\Pi^0_1$-completeness of the interval relaxation gap (Corollary 4.3). |
| Filtered-colimit stage bound & analytic collapse | Earlier note required stages to be uniformly *decidable* for the stage-bound theorem and flagged analytic collapse only as an audit requirement. | Relaxed stage-bound hypothesis to uniformly **c.e.** stages (Theorem 4.4(3)), and gave the explicit reconciliation with `D:p:continuation` via the $n$-dependent Hardt scaling $\lambda_G(n)$ (Remark 4.5). |
| Zariski density of c.e. sets | Earlier note proved $\Pi^0_2$-completeness only on the $\mathbb{Q}$-line ($n=1$). | Extended $\Pi^0_2$-completeness of $\mathrm{ZD}_n(K)$ to **all dimensions $n \ge 1$** and every computable infinite field $K$ (Theorem 5.2(2)). |

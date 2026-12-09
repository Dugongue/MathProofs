# Witt Standard Identities, Noetherian Braided Hopf Algebras, and Cyclic-Quiver Hall/Kazhdan–Lusztig Polynomials: Crossovers with the Manin Program

**Status.** Informal written proof, not independently audited; unconditional modulo the cited arXiv preprints and house facts.

---

## Summary of Results

| Result | Statement (Summary) | Provenance / Hypotheses |
|---|---|---|
| **Theorem 1.1** | For the one-sided or two-sided Witt algebra $\mathfrak{w} \in \{W_1, W\}$ over any characteristic-$0$ field $k$, $Z(U(\mathfrak{w})) = k$ is quantifier-free definable in $U(W_1)$ by $2$ linear commutation equations ($[x, e_{-1}] = [x, e_2] = 0$) and in $U(W)$ by $3$ linear commutation equations ($[x, e_{-2}] = [x, e_1] = [x, e_2] = 0$). Hence $\mathrm{H10}(k) \le_m \mathrm{H10}(U(\mathfrak{w}))$; over $\mathbb{Q}$ and every totally real number field $k$, $\mathrm{H10}(U(\mathfrak{w}))$ is $\Sigma^0_1$-complete. | Unconditional modulo house facts (Bhargava–Burungale `2611.16130`, `2612.08971`) |
| **Theorem 1.2** | Over any characteristic-$0$ field $k$, a two-sided ideal $I \subset U(\mathfrak{w})$ is nonzero if and only if $U(\mathfrak{w})/I$ satisfies a weak standard identity $s_N$ on the image $\overline{\mathfrak{w}}$ of $\mathfrak{w}$. In $U(\mathfrak{w})$ itself, $s_{2m}(e_4, e_{4^2}, \dots, e_{4^{2m}}) \neq 0$ for all $m \ge 1$, with exact leading PBW coefficient $m!\prod_{j=1}^m (4^{2j} - 4^{2j-1})$ on $e_{4+4^2}\cdots e_{4^{2m-1}+4^{2m}} \in S^m(\mathfrak{w})$. | Unconditional modulo Petukhov (`arXiv:2612.12139`) |
| **Theorem 1.3** | (a) **Total PI collapse:** Over any characteristic-$0$ field $k$, $U(\mathfrak{w})$ has no nontrivial PI quotients ($U(\mathfrak{w})/I$ is PI iff $I \supseteq \mathfrak{w}U(\mathfrak{w})$), so Petukhov's weak standard identity is strictly weaker than a full PI identity for every nonzero ideal $I \subsetneq \mathfrak{w}U(\mathfrak{w})$. (b) **Non-PI weak-identity $\mathrm{H10}$ persistence:** For $I_{\mathrm{Weyl}} = \ker(U(W_1) \to A_1) \neq 0$, the quotient $B = U(W_1)/I_{\mathrm{Weyl}} \cong k + A_1\partial_t$ satisfies a weak standard identity on $\overline{W_1}$ yet is non-PI and has $C_B(\bar{e}_{-1}, \bar{e}_0) = k = Z(B)$, so $\mathrm{H10}(B)$ remains $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field. | Unconditional modulo `arXiv:2612.12139`, Kaplansky, Braun, and house facts |
| **Proposition 1.4** | By Billig–Mazorchuk (`arXiv:2612.13555`), every simple $\mathfrak{sl}_2$-module $M$ embeds into a simple $2$-differentiable $AV$-module $\widetilde{M}$ of finite $\mathfrak{sl}_2$-length with $\widetilde{M}/M$ a finite direct sum of highest/lowest weight modules; thus the entire $U(\mathfrak{sl}_2)$-Casimir spectrum lifts to $U(W)$-modules despite $Z(U(W)) = k$. | Unconditional modulo Billig–Mazorchuk (`arXiv:2612.13555`) |
| **Lemma 2.1** | **Universal Pell–Chebyshev ignition:** For every $\mathbb{N}$-graded integral domain $D = \bigoplus_{j \ge 0} D_j$ over a characteristic-$0$ field $k$ with $D_0 = k$ and nonzero homogeneous $t \in D_m$ ($m \ge 1$), every solution $(X, Y) \in D^2$ of $X^2 - (t^2-1)Y^2 = 1$ with $X - 1 \in (t-1)D$ is $(X_n(t), Y_n(t))$ ($n \in \mathbb{Z}$), $k[t]$ is divisibility-closed in $D$, and $b = a^2 \iff (t-1)^2 \mid_D (X_a(t) - 1 - Y_b(t)(t-1))$. Hence $(\mathbb{Z}; +, \cdot)$ is positively existentially interpretable in $(D; +, \cdot, 0, 1, t)$ and $\mathrm{H10}(D)$ is undecidable over every characteristic-$0$ field $k$ (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$). | Unconditional |
| **Theorem 2.2** | **Sharp $\operatorname{injdim} = 0$ vs. $\ge 1$ decidability wall for braided Hopf algebras:** Let $k$ be a characteristic-$0$ field with decidable $\mathrm{H10}(k)$ ($\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$), $K$ a finite-dimensional Hopf algebra, and $R \in {}^K_K\mathcal{YD}$ a connected $\mathbb{N}$-graded finitely generated prime noetherian PI braided Hopf algebra. By Chao–Dai–Xu (`arXiv:2612.12991`), $S_R$ is bijective and $\operatorname{injdim}(R) = \operatorname{GKdim}_k(R\# K) - \operatorname{GKdim}_k(K) = \operatorname{GKdim}_k(R)$. If $\operatorname{injdim}(R) = 0$, both $\mathrm{H10}(R)$ and $\mathrm{H10}(R\# K)$ are **decidable**; if $\operatorname{injdim}(R) \ge 1$, $\mathrm{H10}(R)$ is **undecidable** (and if $R$ is a domain and $K = kG$ for a finite group $G$ acting by graded automorphisms, $\mathrm{H10}(R\# kG)$ is also **undecidable** via the corner $e(R\# kG)e \cong R^G$). | Unconditional modulo Chao–Dai–Xu (`arXiv:2612.12991`) |
| **Theorem 2.3** | For every nonzero finite-dimensional abelian or split-semisimple Lie algebra $\mathfrak{g}$ over any characteristic-$0$ field $k$, $Z(U(\mathfrak{g})) \cong k[c_1, \dots, c_r]$ ($r \ge 1$) implies $\mathrm{H10}(U(\mathfrak{g}))$ is undecidable over **every** characteristic-$0$ field $k$ (including $\mathbb{R}, \mathbb{C}$), contrasting with $Z(U(\mathfrak{w})) = k$ in Theorem 1.1 and pairing with the smash-product Auslander–Gorenstein ascent/descent of `arXiv:2612.12991`. | Unconditional modulo Harish-Chandra and `arXiv:2612.12991` |
| **Theorem 3.1** | For the cyclic quiver $\Delta_n = \hat{A}_{n-1}^{(1)}$, dimension vector $\mathbf{d} = (d_0, \dots, d_{n-1})$, and nilpotent orbit $\mathcal{O}_\mu$ ($M_\mu = \bigoplus_{k=1}^s S_{i_k}[l_k]^{\oplus m_k}$, $\ell(\mu) = \sum m_k$), $\operatorname{ord}_{q=1} |\mathcal{O}_\mu(\mathbb{F}_q)| = |\mathbf{d}| - \ell(\mu)$ and $\lim_{q \to 1} |\mathcal{O}_\mu(\mathbb{F}_q)|/(q-1)^{|\mathbf{d}| - \ell(\mu)} = (\prod_{i=0}^{n-1} d_i!)/(\prod_{k=1}^s m_k!) \in \mathrm{FP}$. On the **completely periodic** locus of Renda Ma (`arXiv:2612.13397`) ($\mu^{(0)} = \cdots = \mu^{(n-1)} = \pi \vdash r$), this specializes to vanishing order $n(r - \ell(\pi))$ and reduced shadow $(r!/\prod_l m_l!)^n$. | Unconditional |
| **Theorem 3.2** | For every $n \ge 1$ and $\mathbf{d} \in \mathbb{Z}_{\ge 0}^n$, the $\mathbb{F}_q$-point count $P_{\Delta_n, \mathbf{d}}(q) = \#\mathcal{N}(\Delta_n, \mathbf{d})(\mathbb{F}_q)$ (and likewise for any $G_{\mathbf{d}}$-invariant subvariety containing $0$, including every orbit closure $\overline{\mathcal{O}_\lambda}$ and the Manin bilinear locus $\mathcal{N}_2(\Delta_n, \mathbf{d}) = \{X_{i+1}X_i = 0\}$) satisfies $P(1) = 1$, and $P'_{\Delta_n, \mathbf{d}}(1) = \sum_{i=0}^{n-1} d_i d_{i+1}$ ($n \ge 2$) or $d(d-1)$ ($n = 1$), both in $\mathrm{FP}$. By contrast, the intersection cohomology / inverse $\hat{A}_{n-1}^{(1)}$ Kazhdan–Lusztig transition (governed on the completely periodic locus by `arXiv:2612.13397`'s proofs of Hubery's Conjecture 19) retains strictly positive stalk Betti numbers $P_{\mu, \lambda}(1) \ge 1$ for all $\mu \le \lambda$. | Unconditional modulo `arXiv:2612.13397` and Lusztig |
| **Theorem 3.3** | **Symmetry-breaking `#P`-completeness cliff:** For every finite graph $G = (V, E)$ with $|V| = m$, there is an explicit linear subspace $L_G \subset \operatorname{Rep}(\Delta_3, (m,m,m))$ such that $\#(L_G \cap \mathcal{N}_2(\Delta_3, (m,m,m)))(\mathbb{F}_q) = \sum_{I \in \operatorname{IS}(G)} (q-1)^{|I|}$. Breaking $G_{\mathbf{d}}$-symmetry preserves $P_G(1) = 1$ and $P'_G(1) = m \in \mathrm{FP}$, while making $\mathbb{F}_q$-point counting `#P`-complete at every fixed $q \ge 2$. | Unconditional |

---

## 1. Standard Identities, Two-Sided Ideals in $U(\mathfrak{w})$, and Noncommutative $\mathrm{H10}$

### 1.1 Setup and Cited Results

Let $k$ be a field of characteristic $0$. We consider both standard forms of the Witt algebra over $k$:
- the **one-sided Witt algebra** $W_1 = \operatorname{Der}_k(k[t])$ with basis $\{e_n = t^{n+1}\partial_t : n \ge -1\}$, and
- the **two-sided Witt algebra** $W = \operatorname{Der}_k(k[t, t^{-1}])$ with basis $\{e_n = t^{n+1}\partial_t : n \in \mathbb{Z}\}$,

with Lie bracket $[e_m, e_n] = (n - m) e_{m+n}$. Throughout this section, $\mathfrak{w}$ denotes either $W_1$ or $W$. Both algebras are infinite-dimensional and simple over every characteristic-$0$ field extension $K/k$:
- In $W_1 \otimes_k K$, any nonzero ideal $J$ contains a nonzero $x = \sum_{j=a}^b c_j e_j$ ($c_b \neq 0$); applying $\operatorname{ad}(e_{-1})^{b+1}$ yields $(b+1)! c_b e_{-1} \in J$, hence $e_{-1} \in J$, and then $[e_{-1}, e_{n+1}] = (n+2)e_n \in J$ gives $e_n \in J$ for all $n \ge -1$.
- In $W \otimes_k K$, any nonzero ideal $J$ is $\operatorname{ad}(e_0)$-graded and hence contains some $e_m$; for every $n \neq 2m$, $[e_m, e_{n-m}] = (n-2m)e_n \in J$, and choosing $r \notin \{0, 2m\}$ gives $[e_r, e_{2m-r}] = (2m-2r)e_{2m} \in J$.

In `arXiv:2612.12139` (*"Standard identities and two-sided ideals in the enveloping algebra of the Witt algebra"*), Alexey V. Petukhov proves:

> **Theorem (Petukhov, `arXiv:2612.12139`).** *For any nonzero two-sided ideal $I \subset U(\mathfrak{w})$ over a field $k$ of characteristic $0$, the quotient $U(\mathfrak{w})/I$ satisfies a weak standard identity on the image $\overline{\mathfrak{w}}$ of $\mathfrak{w}$: there exists $N = N(I) \ge 1$ such that the standard polynomial*
> $$s_N(x_1, \dots, x_N) = \sum_{\sigma \in S_N} \operatorname{sgn}(\sigma) x_{\sigma(1)} \cdots x_{\sigma(N)}$$
> *vanishes for all $x_1, \dots, x_N \in \overline{\mathfrak{w}}$.*

In `arXiv:2612.13555` (*"$AV$-envelopes of simple $\mathfrak{sl}_2$-modules"*), Yuly Billig and Volodymyr Mazorchuk prove:

> **Theorem (Billig–Mazorchuk, `arXiv:2612.13555`).** *Every simple $\mathfrak{sl}_2$-module $M$ embeds into a simple $2$-differentiable $AV$-module $\widetilde{M}$ on the circle (admitting compatible actions of $V = W$ and $A = k[t,t^{-1}]$), such that $\widetilde{M}$ has finite length as an $\mathfrak{sl}_2$-module and $\widetilde{M}/M$ is a finite direct sum of highest weight and lowest weight $\mathfrak{sl}_2$-modules.*

---

### 1.2 Theorem 1.1 (Trivial Center and $\Sigma^0_1$-Completeness of $\mathrm{H10}(U(\mathfrak{w}))$)

**Theorem 1.1.** *Let $k$ be any field of characteristic $0$ and $\mathfrak{w} \in \{W_1, W\}$.*
1. *The center of $U(\mathfrak{w})$ is $Z(U(\mathfrak{w})) = k$.*
2. *In $U(W_1)$, $k = \{x \in U(W_1) : x e_{-1} = e_{-1} x \text{ and } x e_2 = e_2 x\}$; in $U(W)$, $k = \{x \in U(W) : x e_{-2} = e_{-2} x,\; x e_1 = e_1 x,\; x e_2 = e_2 x\}$.*
3. *Consequently, $\mathrm{H10}(k) \le_m \mathrm{H10}(U(\mathfrak{w}))$ (using at most $2$ parameters for $W_1$ and $3$ for $W$). In particular, over $k = \mathbb{Q}$ and over every totally real number field $k$, $\mathrm{H10}(U(\mathfrak{w}))$ is $\Sigma^0_1$-complete.*

**Proof.**
*(1)* Let $u \in Z(U(\mathfrak{w}))$, and let $d \ge 0$ be its PBW filtration degree. Suppose for contradiction that $d \ge 1$, and let $\operatorname{gr}(u) \in S^d(\mathfrak{w}) = \operatorname{gr}_d U(\mathfrak{w})$ be its leading symbol. Since $\operatorname{ad}(x)(u) = 0$ for all $x \in \mathfrak{w}$, $\operatorname{gr}(u)$ is annihilated by the adjoint derivation $D_x = \operatorname{ad}(x)$ on $S(\mathfrak{w})$ for every $x \in \mathfrak{w}$.

Because $\operatorname{gr}(u)$ is a finite $k$-linear combination of PBW monomials in $\{e_n\}$, only finitely many basis vectors $e_n$ appear in $\operatorname{gr}(u)$. Let $M = \max\{n : e_n \text{ appears in } \operatorname{gr}(u)\}$ and $m = \min\{n : e_n \text{ appears in } \operatorname{gr}(u)\}$. Write
$$\operatorname{gr}(u) = \sum_{j=0}^{s} c_j e_M^j,$$
where $1 \le s \le d$, $c_j \in S^{d-j}(\operatorname{span}_k\{e_n : m \le n < M\})$, and $c_s \neq 0$. Choose an integer $r > \max(|M|, |m|, 1)$ such that $M + r > M$ and $n + r \neq M + r$ for all $n < M$. Then $e_{M+r}$ does not occur in $\operatorname{gr}(u)$, and in $D_{e_r}(\operatorname{gr}(u))$ the basis vector $e_{M+r}$ can arise solely from $D_{e_r}(e_M) = (M - r)e_{M+r}$ applied to the powers of $e_M$. Consequently, the coefficient of $e_{M+r} e_M^{s-1}$ in $D_{e_r}(\operatorname{gr}(u)) \in S^d(\mathfrak{w})$ is $s(M - r) c_s$. Since $\operatorname{char} k = 0$, $s \ge 1$, $M - r \neq 0$, and $c_s \neq 0$, we obtain $D_{e_r}(\operatorname{gr}(u)) \neq 0$, a contradiction. Hence $d = 0$, so $Z(U(\mathfrak{w})) = k$.

*(2)* We verify that $W_1$ is generated as a Lie algebra by $\{e_{-1}, e_2\}$ and $W$ is generated as a Lie algebra by $\{e_{-2}, e_1, e_2\}$:
- In $W_1$: $[e_{-1}, e_2] = 3e_1$, $[e_{-1}, e_1] = 2e_0$, and by induction $[e_1, e_n] = (n-1)e_{n+1}$ for all $n \ge 2$ (with $n-1 \neq 0$ in characteristic $0$). Thus $\langle e_{-1}, e_2 \rangle_{\mathrm{Lie}} = W_1$.
- In $W$: $[e_{-2}, e_1] = 3e_{-1}$, $[e_{-1}, e_1] = 2e_0$, $[e_1, e_n] = (n-1)e_{n+1}$ for $n \ge 2$, and $[e_{-1}, e_{-n}] = -(n-1)e_{-n-1}$ for $n \ge 2$. Thus $\langle e_{-2}, e_1, e_2 \rangle_{\mathrm{Lie}} = W$.

Since $U(\mathfrak{w})$ is generated as a $k$-algebra by $\mathfrak{w}$, an element $x \in U(\mathfrak{w})$ commutes with these Lie generators if and only if $x$ commutes with all of $\mathfrak{w}$, i.e., $x \in Z(U(\mathfrak{w})) = k$.

*(3)* Given any system of polynomial equations $f_1(x_1, \dots, x_r) = \cdots = f_\ell(x_1, \dots, x_r) = 0$ over $k$ (or $\mathbb{Z}$), adjoining the $2r$ (resp. $3r$) linear commutation equations constraining each $x_i$ to $Z(U(\mathfrak{w})) = k$ yields an equivalent system over $U(\mathfrak{w})$. Hence $\mathrm{H10}(k) \le_m \mathrm{H10}(U(\mathfrak{w}))$. For $k = \mathbb{Q}$ and every totally real number field $k$, $\mathrm{H10}(k)$ is $\Sigma^0_1$-complete by Bhargava–Burungale (`2611.16130`, `2612.08971`), and $U(\mathfrak{w})$ has a computable PBW presentation over $k$, so $\mathrm{H10}(U(\mathfrak{w})) \in \Sigma^0_1$ as well. $\square$

---

### 1.3 Theorem 1.2 (Sharp Weak-Standard-Identity Dichotomy for $U(\mathfrak{w})/I$)

**Theorem 1.2.** *Let $k$ be a field of characteristic $0$, $\mathfrak{w} \in \{W_1, W\}$, and $I \subset U(\mathfrak{w})$ a two-sided ideal. Then $I \neq 0$ if and only if $U(\mathfrak{w})/I$ satisfies a weak standard identity $s_N(\overline{\mathfrak{w}}) = 0$ for some $N \ge 1$.*

**Proof.**
*($\Rightarrow$)* Immediate from Petukhov (`arXiv:2612.12139`).

*($\Leftarrow$)* We prove that $s_N$ does not vanish on $\mathfrak{w}$ in $U(\mathfrak{w})$ for any $N \ge 1$. Since $s_{2m+2}(x_1, \dots, x_{2m+2}) = \sum_{j=1}^{2m+2} (-1)^{j-1} x_j s_{2m+1}(x_1, \dots, \widehat{x_j}, \dots, x_{2m+2})$, it suffices to prove $s_{2m}(\mathfrak{w}) \neq 0$ for every $m \ge 1$.

In any associative algebra, grouping permutations in $S_{2m}$ by the $2^m$ independent transpositions of the adjacent pairs $(2j-1, 2j)$ ($1 \le j \le m$) gives the exact identity
$$s_{2m}(x_1, \dots, x_{2m}) = \frac{1}{2^m} \sum_{\sigma \in S_{2m}} \operatorname{sgn}(\sigma) \prod_{j=1}^m [x_{\sigma(2j-1)}, x_{\sigma(2j)}].$$
Evaluating on $x_r = e_{a_r} \in \mathfrak{w}$ with the lacunary exponents $a_r = 4^r$ ($r = 1, \dots, 2m$), each product $\prod_{j=1}^m [e_{a_{\sigma(2j-1)}}, e_{a_{\sigma(2j)}}]$ has PBW degree $m$. Projecting to $S^m(\mathfrak{w}) = \operatorname{gr}_m U(\mathfrak{w})$, the leading symbol is
$$\overline{s_{2m}}(e_{a_1}, \dots, e_{a_{2m}}) = \frac{1}{2^m} \sum_{\sigma \in S_{2m}} \operatorname{sgn}(\sigma) \prod_{j=1}^m (a_{\sigma(2j)} - a_{\sigma(2j-1)}) \, e_{a_{\sigma(2j-1)} + a_{\sigma(2j)}} \in S^m(\mathfrak{w}).$$
Because the base-$4$ representation of $4^i + 4^j$ ($1 \le i < j \le 2m$) uniquely determines the unordered pair $\{i, j\}$, a permutation $\sigma \in S_{2m}$ yields the PBW monomial $e_{a_1+a_2} e_{a_3+a_4} \cdots e_{a_{2m-1}+a_{2m}}$ in $S^m(\mathfrak{w})$ if and only if $\sigma$ preserves the partition $\{\{1,2\}, \{3,4\}, \dots, \{2m-1, 2m\}\}$. There are precisely $2^m m!$ such permutations:
- permuting the $m$ pairs of size $2$ among themselves is an even permutation (sign $+1$) and leaves the product unchanged;
- swapping $(2j-1, 2j)$ within a pair multiplies both $\operatorname{sgn}(\sigma)$ and $(a_{\sigma(2j)} - a_{\sigma(2j-1)})$ by $-1$, leaving their product invariant.

Hence all $2^m m!$ contributing permutations enter with the same sign, so the coefficient of $e_{a_1+a_2}\cdots e_{a_{2m-1}+a_{2m}}$ in $\overline{s_{2m}}(e_{a_1}, \dots, e_{a_{2m}})$ is
$$\frac{1}{2^m} \cdot 2^m m! \prod_{j=1}^m (4^{2j} - 4^{2j-1}) = m! \prod_{j=1}^m 3 \cdot 4^{2j-1} \neq 0$$
in characteristic $0$. Therefore $s_{2m}(e_4, e_{4^2}, \dots, e_{4^{2m}}) \neq 0$ in $U(\mathfrak{w})$. $\square$

---

### 1.4 Theorem 1.3 (Total PI Collapse vs. Non-PI Weak-Standard-Identity $\mathrm{H10}$ Persistence)

**Theorem 1.3.** *Let $k$ be a field of characteristic $0$ and $\mathfrak{w} \in \{W_1, W\}$.*
1. *(Total PI collapse.) A quotient $A = U(\mathfrak{w})/I$ is a PI algebra if and only if $I \supseteq \mathfrak{w} U(\mathfrak{w})$ (i.e., $A = 0$ or $A \cong k$). In particular, for every nonzero two-sided ideal $I \subsetneq \mathfrak{w} U(\mathfrak{w})$, $U(\mathfrak{w})/I$ is non-PI while still satisfying a weak standard identity on $\overline{\mathfrak{w}}$.*
2. *(Non-PI weak-identity $\mathrm{H10}$ persistence.) Let $I_{\mathrm{Weyl}} = \ker(\varphi: U(W_1) \to A_1)$ be the kernel of the differential-operator representation $\varphi(e_n) = t^{n+1}\partial_t$ into the first Weyl algebra $A_1 = k\langle t, \partial_t \mid [\partial_t, t] = 1\rangle$. Then $I_{\mathrm{Weyl}} \neq 0$ (it contains $e_0 e_2 - e_1^2 - e_2$), $B = U(W_1)/I_{\mathrm{Weyl}} \cong k + A_1 \partial_t$ satisfies a weak standard identity on $\overline{W_1}$ yet is non-PI, and $C_B(\bar{e}_{-1}, \bar{e}_0) = k = Z(B)$. Consequently, $\mathrm{H10}(B)$ is $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field $k$.*

**Proof.**
*(1)* Suppose $A = U(\mathfrak{w})/I$ is a PI algebra. By Theorem 1.1(2), $\mathfrak{w}$ is finitely generated as a Lie algebra, so $A$ is a finitely generated PI $k$-algebra. Let $P$ be any primitive ideal of $A$. By Kaplansky's theorem, $A/P$ is a central simple algebra finite-dimensional over its center $K$ (a field extension of $k$), hence embeds into $M_d(\overline{K})$ for some $d \ge 1$. The induced Lie algebra homomorphism $\mathfrak{w} \otimes_k \overline{K} \to \mathfrak{gl}_d(\overline{K})$ must vanish because $\mathfrak{w} \otimes_k \overline{K}$ is simple and infinite-dimensional. Thus $\overline{\mathfrak{w}} \subset P$ for every primitive ideal $P$ of $A$, whence $\overline{\mathfrak{w}} \subset J(A)$ (the Jacobson radical of $A$).

By Braun's theorem (1984), the Jacobson radical of any finitely generated PI algebra over a field is nilpotent: $J(A)^r = 0$ for some $r \ge 1$. Because $\mathfrak{w}$ is simple and non-abelian, $\overline{\mathfrak{w}} = [\overline{\mathfrak{w}}, \overline{\mathfrak{w}}] \subset J(A)^2$, and by induction $\overline{\mathfrak{w}} \subset J(A)^m$ for all $m \ge 1$. Taking $m = r$ gives $\overline{\mathfrak{w}} = 0$, so $I \supseteq \mathfrak{w} U(\mathfrak{w})$. The converse is immediate since $0$ and $k$ are commutative.

*(2)* In $A_1$, direct computation gives
$$\varphi(e_0 e_2 - e_1^2 - e_2) = (t\partial_t)(t^3\partial_t) - (t^2\partial_t)^2 - t^3\partial_t = (t^4\partial_t^2 + 3t^3\partial_t) - (t^4\partial_t^2 + 2t^3\partial_t) - t^3\partial_t = 0,$$
while $e_0 e_2 - e_1^2 - e_2 \neq 0$ in $U(W_1)$ by PBW. Thus $I_{\mathrm{Weyl}} \neq 0$, so $B = U(W_1)/I_{\mathrm{Weyl}}$ satisfies a weak standard identity on $\overline{W_1}$ by Petukhov (`arXiv:2612.12139`) and is non-PI by part (1).

Since $\varphi(e_n) = t^{n+1}\partial_t \in A_1\partial_t$ for all $n \ge -1$, we have $B = \operatorname{im}(\varphi) \subseteq k + A_1\partial_t$. Conversely, every $t^a \partial_t^b$ ($a \ge 0, b \ge 1$) lies in $\operatorname{im}(\varphi)$ by induction on $b$: for $b = 1$, $t^a \partial_t = \varphi(e_{a-1})$; for $b \ge 2$, $(t^a\partial_t^{b-1})\partial_t = t^a\partial_t^b \in \operatorname{im}(\varphi)$ since $\partial_t = \varphi(e_{-1})$. Thus $B = k + A_1\partial_t$.

Every element $u \in B$ has a unique normal form $u = c + \sum_{j \ge 1} f_j(t)\partial_t^j$ with $c \in k$ and $f_j \in k[t]$. Now compute $C_B(\bar{e}_{-1}, \bar{e}_0)$:
- $[\partial_t, u] = \sum_{j \ge 1} f_j'(t)\partial_t^j = 0 \iff f_j(t) = c_j \in k$ for all $j \ge 1$ (since $\operatorname{char} k = 0$).
- For $u = c + \sum_{j \ge 1} c_j \partial_t^j$, $[t\partial_t, u] = -\sum_{j \ge 1} j c_j \partial_t^j = 0 \iff c_j = 0$ for all $j \ge 1$.

Hence $C_B(\bar{e}_{-1}, \bar{e}_0) = k = Z(B)$. By the same reduction as in Theorem 1.1(3), $\mathrm{H10}(k) \le_m \mathrm{H10}(B)$, and $B$ has a computable presentation over $k$, so $\mathrm{H10}(B)$ is $\Sigma^0_1$-complete over $\mathbb{Q}$ and every totally real number field $k$. $\square$

---

### 1.5 Proposition 1.4 ($\mathfrak{sl}_2 \subset W$ Central-Character Lift via $AV$-Envelopes)

**Proposition 1.4.** *Embed $\mathfrak{sl}_2 = \operatorname{span}_k\{e_{-1}, e_0, e_1\} \subset W$ over a characteristic-$0$ field $k$, with Casimir element $\Omega = e_0^2 - e_0 - e_{-1}e_1 \in Z(U(\mathfrak{sl}_2))$. For every central character $\chi: Z(U(\mathfrak{sl}_2)) = k[\Omega] \to k$ realized by a simple $\mathfrak{sl}_2$-module $M$, there exists a simple $2$-differentiable $AV$-module $\widetilde{M}$ (in particular, a $U(W)$-module) containing $M$ as a $U(\mathfrak{sl}_2)$-submodule such that $\widetilde{M}$ has finite $\mathfrak{sl}_2$-length and $\widetilde{M}/M$ is a finite direct sum of highest weight and lowest weight $\mathfrak{sl}_2$-modules. Thus the entire $\mathfrak{sl}_2$-Casimir spectrum lifts to $U(W)$-actions even though $\Omega \notin Z(U(W)) = k$.*

**Proof.** Immediate from Billig–Mazorchuk (`arXiv:2612.13555`) and Theorem 1.1(1): since $M \hookrightarrow \widetilde{M}$ is a $U(\mathfrak{sl}_2)$-embedding, $\Omega$ acts on $M \subset \widetilde{M}$ by the scalar $\chi(\Omega)$, while $[\Omega, e_2] \neq 0$ in $U(W)$ because $Z(U(W)) = k$. $\square$

---

## 2. Noetherian Braided Hopf Algebras, Gorenstein Dimension, and the $\operatorname{injdim} = 0$ vs. $\ge 1$ Wall

### 2.1 Background from Chao–Dai–Xu (`arXiv:2612.12991`)

In `arXiv:2612.12991` (*"Bijectivity of the antipode and Gorenstein properties of noetherian braided Hopf algebras"*), Kuok Fai Chao, Xinan Dai, and Feng Xu prove:

> **Theorem (Chao–Dai–Xu, `arXiv:2612.12991`).** *Let $R$ be a braided Hopf algebra in the Yetter–Drinfeld category ${}^K_K\mathcal{YD}$ of a Hopf algebra $K$ over a field $k$.*
> 1. *If both regular $R$-modules ${}_R R$ and $R_R$ have finite uniform dimension, then the antipode $S_R$ of $R$ is bijective whenever either $S_K$ is bijective or the $K$-action on $R$ is locally finite.*
> 2. *If the bosonization $R\# K$ is noetherian PI, then $R$ is noetherian PI, Auslander–Gorenstein, and satisfies the AS-Gorenstein condition (both with respect to the augmentation and in the sense of Wu and Zhang), with*
>    $$\operatorname{injdim}({}_R R) = \operatorname{injdim}(R_R) = \operatorname{GKdim}_k(R\# K) - \operatorname{GKdim}_k(K).$$
>    *When $K$ is finite-dimensional, it suffices to assume $R$ is noetherian PI; in this case $R$ is also GK-Cohen–Macaulay on both sides.*
> 3. *Auslander–Gorenstein ascent and descent and $\operatorname{Ext}$ degree shifts hold for smash products with polycyclic-by-finite group algebras and enveloping algebras of finite-dimensional Lie algebras.*

---

### 2.2 Lemma 2.1 (Universal Pell–Chebyshev Ignition in Connected $\mathbb{N}$-Graded Domains)

**Lemma 2.1.** *Let $k$ be a field of characteristic $0$, and let $D = \bigoplus_{j \ge 0} D_j$ be an $\mathbb{N}$-graded integral domain over $k$ with $D_0 = k$ and $D_+ = \bigoplus_{j \ge 1} D_j \neq 0$. Fix any nonzero homogeneous element $t \in D_m$ ($m \ge 1$), and define the Chebyshev polynomials $X_n(t), Y_n(t) \in \mathbb{Z}[t] \subset D$ ($n \in \mathbb{Z}$) by $X_n(t) + Y_n(t)\sqrt{t^2-1} = (t + \sqrt{t^2-1})^n$ (so $X_{-n} = X_n$, $Y_{-n} = -Y_n$). Then:*
1. *A pair $(X, Y) \in D^2$ satisfies $X^2 - (t^2-1)Y^2 = 1$ and $X - 1 \in (t-1)D$ if and only if $(X, Y) = (X_n(t), Y_n(t))$ for a unique $n \in \mathbb{Z}$.*
2. *The subring $k[t] \subset D$ is divisibility-closed in $D$: if $f, g \in k[t]$ ($g \neq 0$) and $g \mid_D f$, then $g \mid_{k[t]} f$.*
3. *For all $a, b \in \mathbb{Z}$, $b = a^2 \iff (t-1)^2 \mid_D \bigl(X_a(t) - 1 - Y_b(t)(t-1)\bigr)$.*
4. *Consequently, $(\mathbb{Z}; +, \cdot, 0, 1)$ is positively existentially interpretable in $(D; +, \cdot, 0, 1, t)$, so $\mathrm{H10}(D)$ (with parameter $t$) is undecidable over every characteristic-$0$ field $k$ (including $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}$, and $\mathbb{Q}_p$).*

**Proof.**
Write $\deg: D \setminus \{0\} \to \mathbb{Z}_{\ge 0}$ for the $\mathbb{N}$-grading degree; since $D$ is an $\mathbb{N}$-graded domain, $\deg(ab) = \deg(a) + \deg(b)$, $\deg(t) = m \ge 1$, and $D_0 = k$.

*(1)* We first show by strong induction on $\deg(Y)$ that every solution $(X, Y) \in D^2$ of $X^2 - (t^2-1)Y^2 = 1$ has the form $\pm(X_n(t), Y_n(t))$ for some $n \in \mathbb{Z}$. If $Y = 0$, then $X^2 = 1 \implies X = \pm 1 = \pm X_0(t)$ (since $D$ is a domain). Now suppose $Y \neq 0$, and let $x = \operatorname{lt}(X)$, $y = \operatorname{lt}(Y)$ be the top-degree homogeneous parts of $X, Y$. Because $\deg(t^2 Y^2) = 2m + 2\deg(Y) > 0 = \deg(1)$, the top-degree parts of $X^2$ and $t^2 Y^2$ must cancel: $x^2 = t^2 y^2$, whence $x = \varepsilon t y$ for a unique $\varepsilon \in \{+1, -1\}$. Set
$$X' = t X - \varepsilon(t^2-1)Y, \qquad Y' = t Y - \varepsilon X.$$
Then $(X', Y') \in D^2$ satisfies $X'^2 - (t^2-1)Y'^2 = 1$, since $X' + Y'\sqrt{t^2-1} = (X + Y\sqrt{t^2-1})(t - \varepsilon\sqrt{t^2-1})$. Moreover,
$$(t Y - \varepsilon X)(t Y + \varepsilon X) = t^2 Y^2 - X^2 = Y^2 - 1.$$
Because $\operatorname{lt}(tY + \varepsilon X) = 2ty \neq 0$ (as $\operatorname{char} k = 0$), we have $\deg(tY + \varepsilon X) = m + \deg(Y)$. If $Y' \neq 0$, taking degrees yields
$$\deg(Y') + m + \deg(Y) = \deg(Y^2 - 1) \le 2\deg(Y) \implies \deg(Y') \le \deg(Y) - m < \deg(Y).$$
(In particular, if $\deg(Y) = 0$, then $Y' \neq 0$ is impossible, so $Y' = 0$.) By the induction hypothesis (or $Y' = 0 \implies X' = \pm 1$), we have $X' + Y'\sqrt{t^2-1} = \delta (t + \sqrt{t^2-1})^r$ for some $\delta \in \{+1, -1\}$ and $r \in \mathbb{Z}$. Multiplying by $t + \varepsilon\sqrt{t^2-1} = (t + \sqrt{t^2-1})^\varepsilon$ gives $X + Y\sqrt{t^2-1} = \delta(t + \sqrt{t^2-1})^{r+\varepsilon}$, so $(X, Y) = \delta(X_n(t), Y_n(t))$ with $n = r + \varepsilon \in \mathbb{Z}$.

Now impose $X - 1 \in (t-1)D$. Since $X_n(1) = 1$, we have $X_n(t) - 1 \in (t-1)k[t] \subset (t-1)D$. Conversely, if $-X_n(t) - 1 = (t-1)W$ for some $W \in D$, then $-2 = (X_n(t) - 1) + (t-1)W \in (t-1)D$, so $(t-1) \mid_D 2$. Taking degrees in $D$ gives $0 = \deg(2) \ge \deg(t-1) = m \ge 1$, a contradiction. Thus $X - 1 \in (t-1)D$ forces $\delta = +1$, and $n \in \mathbb{Z}$ is uniquely determined by $Y_n(t) \equiv n \pmod{(t-1)k[t]}$ (as $\operatorname{char} k = 0$).

*(2)* Let $f, g \in k[t]$ ($g \neq 0$) with $f = g Q$ for some $Q \in D$. By Euclidean division in $k[t]$, write $f = q g + r$ with $q, r \in k[t]$ and $\deg_t(r) < \deg_t(g)$. Then $r = g(Q - q)$ in $D$. If $r \neq 0$, then
$$m\deg_t(r) = \deg(r) = \deg(g) + \deg(Q - q) \ge \deg(g) = m\deg_t(g),$$
contradicting $\deg_t(r) < \deg_t(g)$. Thus $r = 0$ and $Q = q \in k[t]$.

*(3)* Expanding $(t + \sqrt{t^2-1})^n$ in powers of $(t-1)$ gives, for every $n \in \mathbb{Z}$,
$$X_n(t) \equiv 1 + n^2(t-1) \pmod{(t-1)^2 k[t]}, \qquad Y_n(t) \equiv n \pmod{(t-1)k[t]}.$$
Hence $X_a(t) - 1 - Y_b(t)(t-1) \equiv (a^2 - b)(t-1) \pmod{(t-1)^2 k[t]}$. By part (2), $(t-1)^2$ divides $X_a(t) - 1 - Y_b(t)(t-1)$ in $D$ if and only if it divides it in $k[t]$, which (since $\operatorname{char} k = 0$) holds if and only if $b = a^2$.

*(4)* Represent each $a \in \mathbb{Z}$ by the pair $(X_a(t), Y_a(t)) \in D^2$ (positively existentially defined by $X^2 - (t^2-1)Y^2 = 1$ and $\exists W,\, X - 1 = (t-1)W$). Addition on $\mathbb{Z}$ is given by the Pell group law
$$X_{a+b} = X_a X_b + (t^2-1)Y_a Y_b, \qquad Y_{a+b} = X_a Y_b + Y_a X_b,$$
and squaring $b = a^2$ is given by part (3): $\exists W \in D,\; X_a - 1 - Y_b(t-1) = (t-1)^2 W$. Multiplication $c = ab$ is then positively existentially defined via $(a+b)^2 = a^2 + b^2 + 2c$. Thus $(\mathbb{Z}; +, \cdot, 0, 1)$ is positively existentially interpretable in $(D; +, \cdot, 0, 1, t)$, so $\mathrm{H10}(\mathbb{Z}) \le_m \mathrm{H10}(D)$ by Matiyasevich's theorem. $\square$

---

### 2.3 Theorem 2.2 (Sharp $\operatorname{injdim} = 0$ vs. $\operatorname{injdim} \ge 1$ Wall for Braided Hopf Algebras)

**Theorem 2.2.** *Let $k$ be a characteristic-$0$ field with decidable $\mathrm{H10}(k)$ (e.g., $\mathbb{R}$, $\mathbb{C}$, $\overline{\mathbb{Q}}$, or $\mathbb{Q}_p$), let $K$ be a finite-dimensional Hopf algebra over $k$, and let $R \in {}^K_K\mathcal{YD}$ be a connected $\mathbb{N}$-graded ($R_0 = k$) finitely generated prime noetherian PI braided Hopf algebra. By Chao–Dai–Xu (`arXiv:2612.12991`), the antipode $S_R$ is bijective and $R$ is Auslander–Gorenstein, AS-Gorenstein, and GK-Cohen–Macaulay with*
$$\operatorname{injdim}(R) = \operatorname{GKdim}_k(R\# K) - \operatorname{GKdim}_k(K) = \operatorname{GKdim}_k(R).$$
*Then:*
1. *($\operatorname{injdim}(R) = 0$, Frobenius island.) If $\operatorname{injdim}(R) = 0$, then $\dim_k R < \infty$, so both $R$ and $R\# K$ are finite-dimensional $k$-algebras, and both $\mathrm{H10}(R)$ and $\mathrm{H10}(R\# K)$ are **decidable** (reducible to $\mathrm{H10}(k)$).*
2. *($\operatorname{injdim}(R) \ge 1$, Gorenstein ignition wall.) If $\operatorname{injdim}(R) \ge 1$, then $\mathrm{H10}(R)$ is **undecidable** (even over $\mathbb{R}, \mathbb{C}, \overline{\mathbb{Q}}, \mathbb{Q}_p$). Moreover, if $R$ is a domain and $K = kG$ for a finite group $G$ acting on $R$ by grading-preserving automorphisms, then $\mathrm{H10}(R\# kG)$ is also **undecidable**.*

**Proof.**
Since $R$ is noetherian, both regular $R$-modules have finite uniform dimension; since $\dim_k K < \infty$, the $K$-action on $R$ is locally finite and $\operatorname{GKdim}_k(K) = 0$. By Chao–Dai–Xu (`arXiv:2612.12991`), $S_R$ is bijective and $\operatorname{injdim}(R) = \operatorname{GKdim}_k(R\# K) - \operatorname{GKdim}_k(K) = \operatorname{GKdim}_k(R)$.

*(1)* If $\operatorname{injdim}(R) = 0$, then $\operatorname{GKdim}_k(R) = 0$. A finitely generated PI algebra of GK-dimension $0$ over a field $k$ is finite-dimensional over $k$. Since $\dim_k K < \infty$, $R\# K \cong R \otimes_k K$ is also finite-dimensional over $k$. Choosing a $k$-basis of $R$ (resp. $R\# K$) reduces any system of polynomial equations over $R$ (resp. $R\# K$) to a polynomial system over $k$, so $\mathrm{H10}(R)$ and $\mathrm{H10}(R\# K)$ are decidable.

*(2)* Suppose $\operatorname{injdim}(R) = \operatorname{GKdim}_k(R) \ge 1$. Because $R$ is $\mathbb{N}$-graded, its center $Z(R)$ is an $\mathbb{N}$-graded subalgebra of $R$: if $z = \sum_j z_j \in Z(R)$ commutes with every homogeneous $r \in R_n$, comparing degrees in $0 = \sum_j [z_j, r]$ shows each $z_j \in Z(R)$. Since $R$ is prime, $Z(R)$ is an integral domain with $Z(R)_0 = k$. Because $R$ is a finitely generated prime PI algebra over $k$, Posner's theorem and the PI GK-dimension equality give $\operatorname{trdeg}_k(\operatorname{Frac}(Z(R))) = \operatorname{GKdim}_k(R) \ge 1$, so $Z(R)_+ \neq 0$.

Fix any nonzero homogeneous $t \in Z(R)_m$ ($m \ge 1$). By Lemma 2.1, $\mathrm{H10}(Z(R))$ (with parameter $t$) is undecidable. Since $R$ is finitely generated as a $k$-algebra (say by $r_1, \dots, r_s$), $Z(R) = \{x \in R : [x, r_i] = 0,\; 1 \le i \le s\}$ is quantifier-free definable in $R$, hence $\mathrm{H10}(Z(R)) \le_m \mathrm{H10}(R)$, proving $\mathrm{H10}(R)$ is undecidable.

Finally, suppose $R$ is a domain and $K = kG$ for a finite group $G$ acting on $R$ by grading-preserving automorphisms. Set $H = R\# kG$ and let $e = \frac{1}{|G|} \sum_{g \in G} g \in kG \subset H$ ($\operatorname{char} k = 0$). Then $e^2 = e$, and for every $r \in R$, $e r e = \left(\frac{1}{|G|} \sum_{g \in G} g(r)\right) e$. Thus the corner ring $e H e = \{x \in H : e x = x = x e\}$ is isomorphic as a $k$-algebra (with identity $e$) to the fixed ring $R^G$, and is quantifier-free definable in $(H; +, \cdot, 0, 1, e)$. By Montgomery–Small's theorem, $R^G$ is a finitely generated $k$-algebra (as $R$ is affine noetherian PI and $|G|^{-1} \in k$), so $Z(R^G)$ is quantifier-free definable in $R^G \cong e H e$, hence in $H$. Since $R$ is an $\mathbb{N}$-graded domain, $Z(R^G)$ is a connected $\mathbb{N}$-graded domain with $Z(R^G)_0 = k$; moreover, for any nonzero homogeneous $z \in Z(R)_m$ ($m \ge 1$), the product $t_G = \prod_{g \in G} g(z) \in (Z(R)^G)_{|G|m} \subseteq Z(R^G)_{|G|m}$ is nonzero of positive degree. Applying Lemma 2.1 to $Z(R^G)$ with $t_G$ yields undecidability of $\mathrm{H10}(Z(R^G))$, and hence of $\mathrm{H10}(R\# kG)$. $\square$

---

### 2.4 Theorem 2.3 (Enveloping Algebras of Finite-Dimensional Lie Algebras vs. Witt Algebra)

**Theorem 2.3.** *Let $k$ be any field of characteristic $0$, and let $\mathfrak{g} \neq 0$ be a finite-dimensional Lie algebra over $k$ that is either abelian or split semisimple. Then $U(\mathfrak{g})$ is Auslander–Gorenstein of injective dimension $\dim_k \mathfrak{g}$ (matching the ascent/descent shift of `arXiv:2612.12991`), and $\mathrm{H10}(U(\mathfrak{g}))$ is **undecidable** over every characteristic-$0$ field $k$ (including $\mathbb{R}$ and $\mathbb{C}$).*

**Proof.**
If $\mathfrak{g}$ is abelian of dimension $d \ge 1$, then $U(\mathfrak{g}) \cong k[t_1, \dots, t_d]$ is a connected $\mathbb{N}$-graded domain with $t_1$ in degree $1$, so Lemma 2.1 directly gives undecidability of $\mathrm{H10}(U(\mathfrak{g}))$.

If $\mathfrak{g}$ is split semisimple of rank $r \ge 1$, then $U(\mathfrak{g})$ is generated as a $k$-algebra by a finite basis of $\mathfrak{g}$, so $Z(U(\mathfrak{g}))$ is quantifier-free definable in $U(\mathfrak{g})$. By the Harish-Chandra isomorphism, $Z(U(\mathfrak{g})) \cong k[c_1, \dots, c_r]$ is a polynomial ring in $r \ge 1$ algebraically independent generators, which carries a connected $\mathbb{N}$-grading with $\deg(c_i) = 1$. By Lemma 2.1, $\mathrm{H10}(Z(U(\mathfrak{g})))$ is undecidable, hence $\mathrm{H10}(U(\mathfrak{g}))$ is undecidable over every characteristic-$0$ field $k$. $\square$

*Remark (Contrast with Theorem 1.1).* Theorem 2.3 shows that for finite-dimensional semisimple Lie algebras, the Harish-Chandra center drives $\mathrm{H10}$ undecidability over *all* characteristic-$0$ fields (including $\mathbb{C}$ and $\mathbb{R}$), whereas for the infinite-dimensional simple Witt algebra $\mathfrak{w}$, $Z(U(\mathfrak{w})) = k$ collapses to the base field, leaving $\mathrm{H10}(U(\mathfrak{w}))$ over $\mathbb{C}$ and $\mathbb{R}$ open while still giving $\Sigma^0_1$-completeness over $\mathbb{Q}$ and totally real fields.

---

## 3. Cyclic-Quiver Nilpotent Manin Systems, $q \to 1$ Reductions, and Inverse $\hat{A}_{n-1}^{(1)}$ Kazhdan–Lusztig Polynomials

### 3.1 Setup and Cited Result (`arXiv:2612.13397`)

Let $\Delta_n = \hat{A}_{n-1}^{(1)}$ ($n \ge 1$) be the cyclic quiver with vertex set $\mathbb{Z}/n\mathbb{Z} = \{0, 1, \dots, n-1\}$ and arrows $i \to i + 1 \pmod n$. For a dimension vector $\mathbf{d} = (d_0, \dots, d_{n-1}) \in \mathbb{Z}_{\ge 0}^n$, set $|\mathbf{d}| = \sum_{i=0}^{n-1} d_i$, let
$$\operatorname{Rep}(\Delta_n, \mathbf{d}) = \prod_{i=0}^{n-1} M_{d_{i+1} \times d_i}$$
be the representation space with gauge group $G_{\mathbf{d}} = \prod_{i=0}^{n-1} \operatorname{GL}_{d_i}$ acting by $g \cdot (X_i) = (g_{i+1} X_i g_i^{-1})$, and let $\mathcal{N}(\Delta_n, \mathbf{d}) \subset \operatorname{Rep}(\Delta_n, \mathbf{d})$ be the closed subvariety of nilpotent representations. We also consider the $2$-step nilpotent **Manin bilinear locus**
$$\mathcal{N}_2(\Delta_n, \mathbf{d}) = \{(X_0, \dots, X_{n-1}) \in \operatorname{Rep}(\Delta_n, \mathbf{d}) : X_{i+1} X_i = 0 \text{ for all } i \in \mathbb{Z}/n\mathbb{Z}\} \subseteq \mathcal{N}(\Delta_n, \mathbf{d}).$$
Every nilpotent representation $M_\mu \in \mathcal{N}(\Delta_n, \mathbf{d})(\mathbb{F}_q)$ decomposes uniquely (up to isomorphism) into indecomposable nilpotent strings $S_i[l]$ (top $i \in \mathbb{Z}/n\mathbb{Z}$, length $l \ge 1$):
$$M_\mu = \bigoplus_{k=1}^s S_{i_k}[l_k]^{\oplus m_k}, \qquad \ell(\mu) := \sum_{k=1}^s m_k, \qquad \sum_{k=1}^s m_k l_k = |\mathbf{d}|,$$
parametrized by a multipartition $\mu = (\mu^{(0)}, \dots, \mu^{(n-1)})$. A multipartition $\mu$ is **completely periodic** if $\mu^{(0)} = \mu^{(1)} = \cdots = \mu^{(n-1)} = \pi$ for a single partition $\pi \vdash r$ (with $\mathbf{d} = (r, \dots, r)$).

In `arXiv:2612.13397` (*"Proofs of a conjecture by Lusztig-Schiffmann-Hubery and inverse $\hat{\mathcal{A}}_{n-1}^{(1)}$ Kazhdan-Lusztig polynomials"*), Renda Ma gives three proofs of Conjecture 19 in Hubery's paper (the Lusztig–Schiffmann–Hubery conjecture on Hall polynomials / transition matrices for the cyclic quiver $\hat{A}_{n-1}^{(1)}$) and uses this to compute inverse $\hat{A}_{n-1}^{(1)}$ Kazhdan–Lusztig polynomials of completely periodic type.

---

### 3.2 Theorem 3.1 (Exact $q \to 1$ Vanishing Order and Multinomial Shadow of Cyclic-Quiver Orbits)

**Theorem 3.1.** *For every $n \ge 1$, every dimension vector $\mathbf{d} = (d_0, \dots, d_{n-1}) \in \mathbb{Z}_{\ge 0}^n$, and every nilpotent $G_{\mathbf{d}}$-orbit $\mathcal{O}_\mu \subset \mathcal{N}(\Delta_n, \mathbf{d})$ with $M_\mu = \bigoplus_{k=1}^s S_{i_k}[l_k]^{\oplus m_k}$ and $\ell(\mu) = \sum_{k=1}^s m_k$:*
1. *The orbit count $|\mathcal{O}_\mu(\mathbb{F}_q)| \in \mathbb{Z}[q]$ vanishes at $q = 1$ to exact order*
   $$\operatorname{ord}_{q=1} |\mathcal{O}_\mu(\mathbb{F}_q)| = |\mathbf{d}| - \ell(\mu),$$
   *with exact reduced $q \to 1$ shadow*
   $$\lim_{q \to 1} \frac{|\mathcal{O}_\mu(\mathbb{F}_q)|}{(q - 1)^{|\mathbf{d}| - \ell(\mu)}} = \frac{\prod_{i=0}^{n-1} d_i!}{\prod_{k=1}^s m_k!} \in \mathbb{Z}_{>0}.$$
2. *In particular, for every **completely periodic** multipartition $\mu$ ($\mu^{(0)} = \cdots = \mu^{(n-1)} = \pi \vdash r$ with $m_l$ parts of size $l$ and $\ell(\pi) = \sum_l m_l$), the vanishing order is $n(r - \ell(\pi))$ and the reduced $q \to 1$ shadow is $(r! / \prod_{l \ge 1} m_l!)^n$.*
3. *Given $\mathbf{d}$ and $\mu$ in unary (or explicit multiplicity encoding), both $\operatorname{ord}_{q=1}|\mathcal{O}_\mu(\mathbb{F}_q)|$ and the reduced $q \to 1$ shadow are computable in polynomial time ($\mathrm{FP}$).*

**Proof.**
By the orbit-stabilizer theorem over $\mathbb{F}_q$,
$$|\mathcal{O}_\mu(\mathbb{F}_q)| = \frac{|G_{\mathbf{d}}(\mathbb{F}_q)|}{|\operatorname{Aut}(M_\mu)(\mathbb{F}_q)|} = \frac{\prod_{i=0}^{n-1} |\operatorname{GL}_{d_i}(\mathbb{F}_q)|}{|\operatorname{Aut}(M_\mu)(\mathbb{F}_q)|}.$$
Since $|\operatorname{GL}_d(\mathbb{F}_q)| = q^{\binom{d}{2}} \prod_{j=1}^d (q^j - 1) = (q-1)^d q^{\binom{d}{2}} \prod_{j=1}^d (1 + q + \cdots + q^{j-1})$, we have
$$\operatorname{ord}_{q=1} |G_{\mathbf{d}}(\mathbb{F}_q)| = \sum_{i=0}^{n-1} d_i = |\mathbf{d}|, \qquad \lim_{q \to 1} \frac{|G_{\mathbf{d}}(\mathbb{F}_q)|}{(q-1)^{|\mathbf{d}|}} = \prod_{i=0}^{n-1} d_i!.$$
For the automorphism group $\operatorname{Aut}(M_\mu)(\mathbb{F}_q) = \operatorname{End}(M_\mu)^\times$, let $J = \operatorname{rad}\operatorname{End}(M_\mu)$. Because $M_\mu$ is finite-dimensional, $J$ is nilpotent, so $1 + J$ is a normal unipotent subgroup of $\operatorname{Aut}(M_\mu)(\mathbb{F}_q)$ of order $q^{\dim_{\mathbb{F}_q} J}$ (which equals $1$ at $q = 1$). By Krull–Schmidt and Schur's lemma (since $\operatorname{End}(S_i[l]) / \operatorname{rad}\operatorname{End}(S_i[l]) \cong \mathbb{F}_q$),
$$\operatorname{Aut}(M_\mu)(\mathbb{F}_q) / (1 + J) \cong \prod_{k=1}^s \operatorname{GL}_{m_k}(\mathbb{F}_q).$$
Therefore,
$$\operatorname{ord}_{q=1} |\operatorname{Aut}(M_\mu)(\mathbb{F}_q)| = \sum_{k=1}^s m_k = \ell(\mu), \qquad \lim_{q \to 1} \frac{|\operatorname{Aut}(M_\mu)(\mathbb{F}_q)|}{(q-1)^{\ell(\mu)}} = \prod_{k=1}^s m_k!.$$
Taking the quotient gives (1). Statement (2) follows immediately by substituting $d_i = r$ for all $i$ and observing that each part $l$ of $\pi$ occurs $n$ times in $\mu$ with multiplicity $m_l$ at each vertex. Statement (3) is immediate since factorials of unary integers are computed in $\mathrm{FP}$. $\square$

---

### 3.3 Theorem 3.2 (Tits $q = 1$ Collapse, First Derivative Formula, and IC/KL Stalk Persistence)

**Theorem 3.2.** *Let $n \ge 1$ and $\mathbf{d} = (d_0, \dots, d_{n-1}) \in \mathbb{Z}_{\ge 0}^n$.*
1. *(Exact $q = 1$ collapse.) For every $G_{\mathbf{d}}$-invariant subvariety $\mathcal{V} \subseteq \mathcal{N}(\Delta_n, \mathbf{d})$ containing $0$ (in particular, $\mathcal{N}(\Delta_n, \mathbf{d})$, $\mathcal{N}_2(\Delta_n, \mathbf{d})$, and every orbit closure $\overline{\mathcal{O}_\lambda}$), the counting polynomial $P_{\mathcal{V}}(q) = \#\mathcal{V}(\mathbb{F}_q)$ satisfies $P_{\mathcal{V}}(1) = 1$.*
2. *(Exact first reduced count in $\mathrm{FP}$.) For $\mathcal{V} \in \{\mathcal{N}(\Delta_n, \mathbf{d}), \mathcal{N}_2(\Delta_n, \mathbf{d})\}$,*
   $$P'_{\mathcal{V}}(1) = \lim_{q \to 1} \frac{\#\mathcal{V}(\mathbb{F}_q) - 1}{q - 1} = \begin{cases} \sum_{i=0}^{n-1} d_i d_{i+1} & \text{if } n \ge 2, \\ d_0(d_0 - 1) & \text{if } n = 1, \end{cases}$$
   *which lies in $\mathrm{FP}$.*
3. *(Contrast with IC / inverse $\hat{A}_{n-1}^{(1)}$ Kazhdan–Lusztig polynomials.) While the naive $\mathbb{F}_q$-point count $\#\overline{\mathcal{O}_\lambda}(\mathbb{F}_q)$ collapses to $1$ at $q = 1$ (and its $k$-th derivative at $q = 1$ is blind to all orbits $\mathcal{O}_\mu \subset \overline{\mathcal{O}_\lambda}$ with $|\mathbf{d}| - \ell(\mu) > k$), the intersection cohomology Kazhdan–Lusztig polynomials $P_{\mu, \lambda}(q) \in \mathbb{Z}_{\ge 0}[q]$ (whose inverse matrix on the completely periodic locus is computed via Hubery's Conjecture 19 in `arXiv:2612.13397`) satisfy $P_{\mu, \lambda}(1) \ge 1$ for every $\mu \le \lambda$.*

**Proof.**
*(1)* Write $\#\mathcal{V}(\mathbb{F}_q) = \sum_{\mathcal{O}_\mu \subset \mathcal{V}} |\mathcal{O}_\mu(\mathbb{F}_q)|$. By Theorem 3.1(1), $\operatorname{ord}_{q=1}|\mathcal{O}_\mu(\mathbb{F}_q)| = |\mathbf{d}| - \ell(\mu) = \sum_{k=1}^s m_k (l_k - 1) \ge 0$, with equality if and only if $l_k = 1$ for all $k$, i.e., $M_\mu = \bigoplus_{i=0}^{n-1} S_i[1]^{\oplus d_i}$ is the zero representation ($|\mathcal{O}_0(\mathbb{F}_q)| = 1$). Every other orbit vanishes at $q = 1$, hence $P_{\mathcal{V}}(1) = 1$.

*(2)* Only orbits $\mathcal{O}_\mu$ with $|\mathbf{d}| - \ell(\mu) = 1$ contribute to $P'_{\mathcal{V}}(1)$. The condition $\sum_k m_k(l_k - 1) = 1$ holds if and only if $M_\mu$ has exactly one summand $S_i[2]$ of length $2$ (for some $i \in \mathbb{Z}/n\mathbb{Z}$) and all remaining summands of length $1$; every such representation satisfies $X_{j+1} X_j = 0$ for all $j$, hence lies in both $\mathcal{N}_2(\Delta_n, \mathbf{d})$ and $\mathcal{N}(\Delta_n, \mathbf{d})$.
- For $n \ge 2$: $S_i[2]$ has dimension $1$ at vertices $i$ and $i+1$, so it occurs whenever $d_i, d_{i+1} \ge 1$, with remaining multiplicities $d_i - 1$, $d_{i+1} - 1$, and $d_j$ ($j \notin \{i, i+1\}$). By Theorem 3.1(1), its contribution to $P'_{\mathcal{V}}(1)$ is $\frac{d_i! d_{i+1}!}{1! (d_i-1)! (d_{i+1}-1)!} = d_i d_{i+1}$. Summing over $i \in \mathbb{Z}/n\mathbb{Z}$ gives $\sum_{i=0}^{n-1} d_i d_{i+1}$.
- For $n = 1$: $S_0[2]$ has dimension $2$, occurring whenever $d_0 \ge 2$, with remaining multiplicity $d_0 - 2$ for $S_0[1]$. By Theorem 3.1(1), its contribution is $\frac{d_0!}{1!(d_0-2)!} = d_0(d_0 - 1)$ (agreeing with the Fine–Herstein formula $\#\mathcal{N}(\Delta_1, d_0)(\mathbb{F}_q) = q^{d_0(d_0-1)}$).

*(3)* By Lusztig's positivity and stalk-cohomology interpretation for quiver varieties, $P_{\mu, \lambda}(q) = \sum_{j \ge 0} \dim \mathcal{H}^{2j}(\mathrm{IC}_{\overline{\mathcal{O}_\lambda}})_\mu \, q^j \in \mathbb{Z}_{\ge 0}[q]$ with $P_{\mu, \lambda}(0) = 1$, hence $P_{\mu, \lambda}(1) \ge 1$ for every $\mu \le \lambda$; on the completely periodic locus, the inverse transition matrix is explicitly governed by Hubery's Conjecture 19 as proved in `arXiv:2612.13397`. $\square$

---

### 3.4 Theorem 3.3 (Symmetry-Breaking `#P`-Completeness Cliff on Linear Slices)

**Theorem 3.3.** *For every finite simple graph $G = (V, E)$ with $V = \{1, \dots, m\}$, let $L_G \subset \operatorname{Rep}(\Delta_3, (m, m, m))$ be the linear subspace of triples $(X_0, X_1, X_2)$ defined by*
$$X_2 = 0, \qquad X_0 = \operatorname{diag}(u_1, \dots, u_m), \qquad (X_1)_{ij} = \begin{cases} u_i & \text{if } \{i, j\} \in E, \\ 0 & \text{otherwise,} \end{cases}$$
*for $(u_1, \dots, u_m) \in \mathbb{A}^m$. Then for every prime power $q$:*
$$P_G(q) := \#\bigl(L_G \cap \mathcal{N}_2(\Delta_3, (m, m, m))\bigr)(\mathbb{F}_q) = \sum_{I \in \operatorname{IS}(G)} (q - 1)^{|I|},$$
*where $\operatorname{IS}(G)$ is the set of independent sets of $G$. Consequently, breaking $G_{\mathbf{d}}$-symmetry by the linear slice $L_G$ preserves the trivial $q = 1$ shadow $P_G(1) = 1$ and $P'_G(1) = m \in \mathrm{FP}$, while making $\mathbb{F}_q$-point counting `#P`-complete at every fixed $q \ge 2$ (and in particular $P_G(2) = \#\operatorname{IS}(G)$).*

**Proof.**
Since $X_2 = 0$, the equations $X_2 X_1 = 0$ and $X_0 X_2 = 0$ hold identically on $L_G$. For the remaining equation $X_1 X_0 = 0$, the $(i, j)$-entry is
$$(X_1 X_0)_{ij} = (X_1)_{ij} u_j = \begin{cases} u_i u_j & \text{if } \{i, j\} \in E, \\ 0 & \text{otherwise.} \end{cases}$$
Hence $(X_0, X_1, 0) \in L_G \cap \mathcal{N}_2(\Delta_3, (m, m, m))(\mathbb{F}_q)$ if and only if $u_i u_j = 0$ for every $\{i, j\} \in E$, i.e., $\operatorname{supp}(u) = \{i \in V : u_i \neq 0\}$ is an independent set of $G$. Each $I \in \operatorname{IS}(G)$ is the support of exactly $(q - 1)^{|I|}$ vectors $u \in \mathbb{F}_q^m$, giving $P_G(q) = \sum_{I \in \operatorname{IS}(G)} (q-1)^{|I|}$. Evaluating at $q = 1$ gives $P_G(1) = 1$ (from $I = \emptyset$) and $P'_G(1) = |V| = m$ (from singleton independent sets). At $q = 2$, $P_G(2) = \#\operatorname{IS}(G)$ is `#P`-complete (Valiant / Greenhill), and for every fixed $q \ge 2$, evaluating the independence polynomial $I(G; x) = \sum_{I \in \operatorname{IS}(G)} x^{|I|}$ at any fixed positive integer $x = q - 1 \ge 1$ is `#P`-complete (by standard vertex-gadget / $k$-stretching reduction from $\#\operatorname{IS}(G)$). $\square$

---

## Open Questions

1. **$\mathrm{H10}(U(W_1))$ over $\mathbb{C}$ and $\mathbb{R}$:** Since $Z(U(W_1)) = k$ (Theorem 1.1), central-ring Pell–Chebyshev ignition (Lemma 2.1) does not apply over $\mathbb{C}$ or $\mathbb{R}$. Can a connected $\mathbb{N}$-graded commutative subalgebra (such as $k[e_0]$ or a maximal commutative subalgebra) be existentially defined inside $U(W_1)$ over $\mathbb{C}$?
2. **Non-prime / non-graded braided Hopf algebras:** In Theorem 2.2, does the $\operatorname{injdim}(R) = 0$ vs. $\ge 1$ decidability wall over $\mathbb{C}$ extend to non-graded affine noetherian PI braided Hopf algebras $R \in {}^K_K\mathcal{YD}$ (where $Z(R)$ may be a Laurent-type affine domain rather than connected $\mathbb{N}$-graded)?
3. **Complexity of computing $P_{\mu, \lambda}(1)$ on the completely periodic locus:** Given completely periodic multipartitions $\mu \le \lambda$ for $\hat{A}_{n-1}^{(1)}$, what is the exact counting complexity of evaluating the Kazhdan–Lusztig stalk Betti number $P_{\mu, \lambda}(1)$ (and its inverse from `arXiv:2612.13397`) as a function of $n$ and $r$?

---

## References and Provenance

- **A. V. Petukhov**, *"Standard identities and two-sided ideals in the enveloping algebra of the Witt algebra"*, `arXiv:2612.12139` (2026).
- **K. F. Chao, X. Dai, F. Xu**, *"Bijectivity of the antipode and Gorenstein properties of noetherian braided Hopf algebras"*, `arXiv:2612.12991` (2026).
- **R. Ma**, *"Proofs of a conjecture by Lusztig-Schiffmann-Hubery and inverse $\hat{\mathcal{A}}_{n-1}^{(1)}$ Kazhdan-Lusztig polynomials"*, `arXiv:2612.13397` (2026).
- **Y. Billig, V. Mazorchuk**, *"$AV$-envelopes of simple $\mathfrak{sl}_2$-modules"*, `arXiv:2612.13555` (2026).
- **M. Bhargava, A. Burungale**, `arXiv:2611.16130` ($\mathbb{Z}$ Diophantine in $\mathbb{Q}$, hence $\mathrm{H10}(\mathbb{Q})$ undecidable) and `arXiv:2612.08971` (totally real number fields) — treated as house facts.
- **Manin Project Context**: `OreExtensionsLaurentPhenomenonSkewBracesManinCrossover` (noncommutative PI/Ore $\mathrm{H10}$ transfer) and `CountingManinSystemsAtQEqualsOne` (Tits $q \to 1$ rank-$0$ truncation vs. reduced-count `#P`-completeness).
- **Classical references**: A. Braun (1984) on nilpotency of the Jacobson radical of affine PI algebras; J. Denef (1978) on $\mathrm{H10}$ for polynomial rings; N. J. Fine and I. N. Herstein (1958) on nilpotent matrices over finite fields; S. Montgomery and L. W. Small on fixed rings of affine PI algebras.

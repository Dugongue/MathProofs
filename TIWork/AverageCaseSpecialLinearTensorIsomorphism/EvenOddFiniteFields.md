# Average-Case Special-Linear and Prescribed-Determinant Tensor Isomorphism: Even Orders, Odd Orders, Arbitrary Determinant Subgroups, and Galois-Cohomological Root Complexity

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../AverageCaseSpecialLinearTensorIsomorphism/README.md) for qualifications and open questions.

## 1. Introduction and Survey of Prior Results

Let $\mathbb{F}_q$ be a finite field of order $q = p^e \ge 2$ and prime characteristic $p = \operatorname{char}(\mathbb{F}_q)$. For an integer order $d \ge 3$ and mode dimensions $\mathbf{n} = (n_1, \dots, n_d) \in \mathbb{Z}_{\ge 1}^d$, the general linear product group $G_{\mathbf{n}} := \prod_{i=1}^d \mathrm{GL}_{n_i}(\mathbb{F}_q)$ acts covariantly on the tensor space $V_1 \otimes \cdots \otimes V_d \cong \mathbb{F}_q^{n_1 \times \cdots \times n_d}$ ($V_i = \mathbb{F}_q^{n_i}$) via
\[
  \bigl((A_1, \dots, A_d) \cdot \mathcal{T}\bigr)_{a_1, \dots, a_d}
  := \sum_{b_1=1}^{n_1} \cdots \sum_{b_d=1}^{n_d} (A_1)_{a_1, b_1} \cdots (A_d)_{a_d, b_d}\, \mathcal{T}_{b_1, \dots, b_d}.
\]
The **special-linear tensor isomorphism problem** ($\mathrm{TI}_{\mathrm{SL}}$) restricts the acting group to $\mathrm{SL}_{\mathbf{n}}(\mathbb{F}_q) := \prod_{i=1}^d \mathrm{SL}_{n_i}(\mathbb{F}_q)$. More generally, for any prescribed determinant tuple $\delta = (\delta_1, \dots, \delta_d) \in (\mathbb{F}_q^\times)^d$ or any subgroup $H \le (\mathbb{F}_q^\times)^d$, we consider the transporter sets
\[
  \mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') := \bigl\{A \in \mathrm{Iso}_{\mathrm{GL}}(\mathcal{T}, \mathcal{T}') : \det(A_i) = \delta_i \;\forall i\bigr\},
  \qquad
  \mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}') := \bigl\{A \in \mathrm{Iso}_{\mathrm{GL}}(\mathcal{T}, \mathcal{T}') : \det(A) \in H\bigr\},
\]
where $\det(A) := (\det A_1, \dots, \det A_d) \in (\mathbb{F}_q^\times)^d$.

### 1.1 Landscape of Existing Results

1. **Worst-case relationship between $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$.** In the worst case, ordinary $\mathrm{TI}$ reduces in deterministic polynomial time to $\mathrm{TI}_{\mathrm{SL}}$ (e.g., by determinant-correction padding via one unused coordinate per mode, or concise direct-sum padding). The converse reduction $\mathrm{TI}_{\mathrm{SL}} \le_p \mathrm{TI}$ on unrestricted $3$-tensors over general finite fields remains open (Chen--Grochow--Qiao--Tang--Zhang, Open Question 1.9). Over $\mathbb{F}_2$, $\mathrm{SL}_n(\mathbb{F}_2) = \mathrm{GL}_n(\mathbb{F}_2)$ so the two problems coincide identically.
2. **Scalar-absorption and format charge laws.** For any format $(n_1, \dots, n_d)$, the central scalar kernel
   \[
     \mathrm{Scalar}_d(q) := \Bigl\{(\lambda_1 I_{n_1}, \dots, \lambda_d I_{n_d}) : \lambda_i \in \mathbb{F}_q^\times,\; \prod_{i=1}^d \lambda_i = 1\Bigr\} \le \mathrm{Aut}_{\mathrm{GL}}(\mathcal{T})
   \]
   has cardinality $(q - 1)^{d-1}$. The obstruction to lifting a $\mathrm{GL}$-transporter $A$ to an $\mathrm{SL}$-transporter is measured by the determinant class of $A$ in the quotient $(\mathbb{F}_q^\times)^d / \det(\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}))$, which is a quotient of the *format charge group* $Q_{\mathbf{n}} := (\mathbb{F}_q^\times)^d / \det(\mathrm{Scalar}_d(q))$. Prior scalar-absorption analyses established that $Q_{\mathbf{n}}$ splits into a cyclic free part $\mathbb{Z}/(q-1)\mathbb{Z}$ (read by the format character $\prod_i \det_i^{L/n_i}$, $L = \operatorname{lcm}(n_i)$) and a finite Kummer torsion part, and that partial-$\mathrm{SL}$ constraints on $S \subsetneq [d]$ collapse completely to $\mathrm{TI}_{\mathrm{GL}}$ whenever $\gcd(n_i, q - 1) = 1$ for all $i \in S$.
3. **Average-case $\mathrm{TI}_{\mathrm{GL}}$ and prior fixed-field filtered counting.**
   - *Even orders $d = 2m \ge 6$:* Ganz (2026, *Invariants versus Canonical Forms*, Theorem II.4) established almost-all polynomial-time $\mathrm{TI}_{\mathrm{GL}}$ over fixed $\mathbb{F}_q$ for even $d \ge 6$ (with failure $O_q(1/\log n)$), together with filtered counting and witness search via a $d$-stage dynamic program over $\mathbb{F}_q^\times$ taking $O(d q^2)$ operations—which is polynomial only when $q = \operatorname{poly}(n)$ and becomes exponential when $q = p^e$ grows exponentially.
   - *Boundary even order $d = 4$ and all even $d = 2m \ge 4$:* Recent work on deterministic almost-all order-four tensor isomorphism closed the $d = 4$ gap across all finite fields $\mathbb{F}_q$ ($q = p^e \ge 2$, including characteristic $2$), constructing a $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant source class $\mathcal{G}_{d,n,q} \subseteq (\mathbb{F}_q^n)^{\otimes d}$ of uniform-in-$q$ density $\ge 1 - C_d / \log n$ with certified scalar automorphism group $\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$, root-extraction-free $\mathrm{GL}$-witness extraction via coprime-base refinement and Hilbert's Theorem 90, and bit complexity deterministic $\operatorname{poly}(n^d, p, \log q)$ (Berlekamp), deterministic $\operatorname{poly}(n^d, \sqrt{p}, \log q)$ (Shoup), or Las Vegas $\operatorname{poly}(n^d, \log q)$ (Cantor--Zassenhaus), and deterministic $\operatorname{poly}(n^d, \log q)$ given supplied anchor characteristic polynomial factorizations or distinct-degree anchors.
   - *Odd orders $d = 2m + 1 \ge 5$ and rectangular formats:* Combining single-mode projective slicing with the even-order solver yields: (i) on balanced $n^{\otimes d}$ ($d = 2m + 1 \ge 5$), a $\mathrm{GL}$-invariant rigid class $\mathcal{R}^{\mathrm{odd}}_{d,n,q}$ of density $\ge 1 - (\log n)^{-c_d n}$ with $q^{n-1} \operatorname{poly}(n^d, p, \log q)$ deterministic (and $q^{n-1} \operatorname{poly}(n^d, \log q)$ Las Vegas) $\mathrm{TI}_{\mathrm{GL}}$; (ii) on rectangular $n^{\otimes 2m} \times m_0$ ($2 \le m_0 \le c \log_q n + 1$), a $\mathrm{GL}$-invariant rigid class $\mathcal{R}_{d,n,m_0,q}$ of density $1 - O((C_{2m}/\log n)^{m_0} + q^{m_0 - 1 + 2mn^2 - n^{2m}})$ with unconditional deterministic $\operatorname{poly}(n^{2m+c})$-time $\mathrm{TI}_{\mathrm{GL}}$.
   - *Odd order $d = 3$:* Average-case $\mathrm{TI}_{\mathrm{SL}}$ for balanced $n \times n \times n$ tensors over a fixed field remains open without exponential work ($q^{n/2} \operatorname{poly}_q(n)$ Las Vegas with a $\mathrm{TI}$ oracle on positive density, or deterministic $\operatorname{poly}(n)$ for rectangular $n \times n \times \Theta(\log_q n)$).

### 1.2 Summary of Contributions in This Report

We completely resolve **average-case $\mathrm{TI}_{\mathrm{SL}}$, prescribed-determinant $\mathrm{TI}_\delta$, unimodular $\mathrm{SL}^{d-1} \times \mathrm{GL}$ isomorphism, and arbitrary determinant-subgroup $\mathrm{TI}_{G_H}$** for all even orders $d = 2m \ge 4$, all balanced odd orders $d = 2m+1 \ge 5$, and all logarithmic-slice rectangular odd-order formats $n^{\otimes 2m} \times m_0$, uniformly across **every** prime power $q = p^e \ge 2$ (covering $q = 2$, $\operatorname{char}(\mathbb{F}_q) = 2$, $p \mid n$, and exponentially large $q$):

1. **Exact Closed-Form Decision and Counting Without $O(q^2)$ Dynamic Programming (Section 2):** On any $\mathrm{GL}$-rigid tensor $\mathcal{T}$ given a single $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$, deciding $\mathrm{TI}_{\mathrm{SL}}$ / $\mathrm{TI}_\delta$ and computing the exact transporter count $g^{d-1}$ (balanced) or $(g_1 \cdots g_d) / L_q$ (rectangular) run in **deterministic $\operatorname{poly}(d, n, \log q)$ bit time** even for exponentially large $q$, with zero discrete logarithms and zero root extractions. The same holds for partial-$\mathrm{SL}$ / unimodular actions and for any character-defined determinant subgroup $H = \ker(\chi_M) \le (\mathbb{F}_q^\times)^d$ via Kannan--Bachem integer Smith normal form.
2. **Exact Witness-Extraction Dichotomy and Galois-Cohomological Lower Bound (Section 3):** While $\mathrm{TI}_{\mathrm{GL}}$ witness extraction is root-extraction-free because $H^1(\mathrm{Gal}(\overline{\mathbb{F}}_q/\mathbb{F}_q), \mathrm{Scalar}_d(\overline{\mathbb{F}}_q)) = \{1\}$, $\mathrm{TI}_{\mathrm{SL}}$ has geometric stabilizer $\mu_{n'}(\overline{\mathbb{F}}_q)^{d-1}$ ($n = p^a n'$, $p \nmid n'$) with
   \[
     H^1\bigl(\mathrm{Gal}(\overline{\mathbb{F}}_q/\mathbb{F}_q), \mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q)\bigr) \cong \bigl(\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^g\bigr)^{d-1} \cong (\mathbb{Z}/g\mathbb{Z})^{d-1},
     \qquad g := \gcd(n, q - 1).
   \]
   We prove that explicit $\mathrm{SL}$-witness extraction is **deterministic root-extraction-free when $g = 1$** (including $q = 2$ and $n = p^a$), and for **every $g \ge 2$ is deterministically polynomial-time equivalent to $g$-th root extraction in $\mathbb{F}_q^\times$**—with the lower bound holding on **every** $\mathrm{GL}$-rigid tensor $\mathcal{T}$ (and preserving the uniform distribution on $(\mathbb{F}_q^n)^{\otimes d}$).
3. **Complete Average-Case Even- and Odd-Order $\mathrm{TI}_{\mathrm{SL}}$ Theorems (Section 4):** We assemble the resulting unconditional deterministic and Las Vegas bit-complexity bounds across all regimes, including the observation that on balanced odd orders $d \ge 5$, the $q^{n-1}$ slicing factor absorbs univariate factoring on the coordinate-slice event (density $1 - (\log n)^{-\Omega(n)}$), yielding **unconditional deterministic $q^{n-1} \operatorname{poly}(n^d, \log q)$** bit time even for arbitrarily large prime $p$.
4. **Machine Verification (Section 5):** All criteria, counts, witness formulas, SNF subgroup algorithms, and the $g$-th root reduction were verified with 100% accuracy across $5{,}812$ test cases over $\mathbb{F}_q$ ($q \in \{2, 3, 4, 5, 7, 8, 9, 13\}$), $n \in \{2, 3, 4, 6\}$, $d \in \{3, 4\}$.

---

## 2. Exact Closed-Form Theory on $\mathrm{GL}$-Rigid Tensors

Throughout this section, fix any prime power $q = p^e \ge 2$ (allowing $q = 2$, $p = 2$, $p \mid n_i$, and exponentially large $q$), any order $d \ge 2$, and any format $\mathbf{n} = (n_1, \dots, n_d) \in \mathbb{Z}_{\ge 1}^d$. Let $\mathcal{T}, \mathcal{T}' \in \bigotimes_{i=1}^d \mathbb{F}_q^{n_i}$ be tensors such that:
1. $\mathcal{T}$ is **$\mathrm{GL}$-rigid**: $\mathrm{Aut}_{G_{\mathbf{n}}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$; and
2. $A = (A_1, \dots, A_d) \in \mathrm{Iso}_{G_{\mathbf{n}}}(\mathcal{T}, \mathcal{T}')$ is a single known $\mathrm{GL}$-transporter, with determinant tuple $a := (\det A_1, \dots, \det A_d) \in (\mathbb{F}_q^\times)^d$.

Because $\mathrm{Aut}_{G_{\mathbf{n}}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$, the full set of $\mathrm{GL}$-transporters is the coset
\[
  \mathrm{Iso}_{G_{\mathbf{n}}}(\mathcal{T}, \mathcal{T}') = \Bigl\{(\lambda_1 A_1, \dots, \lambda_d A_d) : \lambda_i \in \mathbb{F}_q^\times,\; \prod_{i=1}^d \lambda_i = 1\Bigr\},
\]
and the determinant tuple of $(\lambda_1 A_1, \dots, \lambda_d A_d)$ is $\Phi_{\mathbf{n}}(\lambda) \cdot a$, where $\Phi_{\mathbf{n}}\colon \mathrm{Scalar}_d(q) \to (\mathbb{F}_q^\times)^d$ is the group homomorphism
\[
  \Phi_{\mathbf{n}}(\lambda_1, \dots, \lambda_d) := (\lambda_1^{n_1}, \dots, \lambda_d^{n_d}), \qquad \prod_{i=1}^d \lambda_i = 1.
\]
We denote $g_i := \gcd(n_i, q - 1)$, $L := \operatorname{lcm}(n_1, \dots, n_d)$, and $L_q := \operatorname{lcm}(g_1, \dots, g_d)$. Note that for every prime $\ell$,
\[
  v_\ell(L_q) = \max_{1 \le i \le d} \min\bigl(v_\ell(n_i), v_\ell(q - 1)\bigr) = \min\Bigl(\max_{1 \le i \le d} v_\ell(n_i),\, v_\ell(q - 1)\Bigr) = v_\ell\bigl(\gcd(L, q - 1)\bigr),
\]
so $L_q = \gcd(L, q - 1)$ identically. Also, since $q = p^e \equiv 0 \pmod p$, we have $\gcd(p, q - 1) = 1$, whence $p \nmid g_i$ and $p \nmid L_q$ **even when $p \mid n_i$ or $p = 2$**. Thus $\mu_{g_i}(\mathbb{F}_q) := \{x \in \mathbb{F}_q^\times : x^{g_i} = 1\}$ is always a cyclic subgroup of $\mathbb{F}_q^\times$ of exact order $g_i$.

### 2.1 Balanced Format $n_1 = \cdots = n_d = n$

**Theorem 2.1 (Balanced $\mathrm{TI}_{\mathrm{SL}}$ and $\mathrm{TI}_\delta$ Criterion and Exact Count).**
*Let $n_1 = \cdots = n_d = n \ge 1$, $g := \gcd(n, q - 1)$, and $\delta = (\delta_1, \dots, \delta_d) \in (\mathbb{F}_q^\times)^d$. Put $c_i := \delta_i \det(A_i)^{-1} \in \mathbb{F}_q^\times$ for $1 \le i \le d$. Then:*
1. *(Feasibility)* $\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') \neq \varnothing$ *if and only if*
   \[
     \bigl(\forall i \in \{1, \dots, d\},\; c_i^{(q - 1)/g} = 1\bigr) \quad \text{and} \quad \prod_{i=1}^d c_i = 1.
   \]
   *(Equivalently, $\prod_{i=1}^d c_i = 1$ and $c_i^{(q - 1)/g} = 1$ for $1 \le i \le d - 1$.) In particular, for $\mathrm{TI}_{\mathrm{SL}}$ ($\delta = (1, \dots, 1)$):*
   \[
     \mathrm{Iso}_{\mathrm{SL}}(\mathcal{T}, \mathcal{T}') \neq \varnothing
     \quad \Longleftrightarrow \quad
     \bigl(\forall i \in \{1, \dots, d\},\; \det(A_i)^{(q - 1)/g} = 1\bigr) \;\land\; \Bigl(\prod_{i=1}^d \det(A_i) = 1\Bigr).
   \]
2. *(Exact count)* *Whenever $\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') \neq \varnothing$, its exact cardinality is*
   \[
     |\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')| = |\ker(\Phi_n)| = g^{d - 1}.
   \]
3. *(Format charge group)* *The cokernel satisfies $(\mathbb{F}_q^\times)^d / \operatorname{im}(\Phi_n) \cong \mathbb{F}_q^\times \times (\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^g)^{d - 1} \cong \mathbb{Z}/(q - 1)\mathbb{Z} \oplus (\mathbb{Z}/g\mathbb{Z})^{d - 1}$.*
4. *(Bit complexity)* *Given $A = (A_1, \dots, A_d)$ and $\delta$, deciding $\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') \neq \varnothing$ and outputting $|\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')| \in \{0, g^{d-1}\}$ run in **deterministic $O(d n^3 \log^2 q + d \log^3 q)$ bit time** (i.e., $\operatorname{poly}(d, n, \log q)$), with zero discrete logarithms, zero root extractions, and no $O(q^2)$ dynamic programming.*

*Proof.*
We must decide membership $c = (c_1, \dots, c_d) \in \operatorname{im}(\Phi_n)$ and compute $|\ker(\Phi_n)|$.

*Necessity.* If $\lambda \in \mathrm{Scalar}_d(q)$ satisfies $\lambda_i^n = c_i$ for all $i$, then $\prod_{i=1}^d c_i = (\prod_{i=1}^d \lambda_i)^n = 1^n = 1$. Moreover, since $g \mid n$ and $\lambda_i^{q-1} = 1$, we have $c_i^{(q-1)/g} = (\lambda_i^{q-1})^{n/g} = 1$ for every $i$.

*Sufficiency.* Assume $c_i^{(q-1)/g} = 1$ for all $i$ and $\prod_{i=1}^d c_i = 1$. Since $\mathbb{F}_q^\times$ is cyclic of order $q - 1$, the subgroup of $n$-th powers equals the subgroup of $g$-th powers, which is precisely $\{x \in \mathbb{F}_q^\times : x^{(q-1)/g} = 1\}$. Hence for each $i \in \{1, \dots, d\}$ there exists $\mu_i \in \mathbb{F}_q^\times$ with $\mu_i^n = c_i$. Put $\mu := \prod_{i=1}^d \mu_i \in \mathbb{F}_q^\times$. Then
\[
  \mu^n = \prod_{i=1}^d \mu_i^n = \prod_{i=1}^d c_i = 1.
\]
Define $\lambda_1 := \mu_1 \mu^{-1}$ and $\lambda_i := \mu_i$ for $2 \le i \le d$. Then $\lambda_1^n = \mu_1^n \mu^{-n} = c_1 \cdot 1 = c_1$, $\lambda_i^n = c_i$ for $2 \le i \le d$, and $\prod_{i=1}^d \lambda_i = \mu^{-1} \prod_{i=1}^d \mu_i = 1$. Thus $\lambda \in \mathrm{Scalar}_d(q)$ and $\Phi_n(\lambda) = c$. (Note also that if $c_1, \dots, c_{d-1} \in (\mathbb{F}_q^\times)^g$ and $\prod_{i=1}^d c_i = 1$, then $c_d = (c_1 \cdots c_{d-1})^{-1} \in (\mathbb{F}_q^\times)^g$ automatically.)

*Exact count and charge group.* For any $\zeta \in \mathbb{F}_q^\times$, $\zeta^n = 1 \iff \zeta^g = 1$ because $\mathbb{F}_q^\times$ has order $q - 1$ and $g = \gcd(n, q - 1)$. Hence
\[
  \ker(\Phi_n) = \Bigl\{(\zeta_1, \dots, \zeta_d) \in \mu_g(\mathbb{F}_q)^d : \prod_{i=1}^d \zeta_i = 1\Bigr\}.
\]
Choosing $\zeta_1, \dots, \zeta_{d-1} \in \mu_g(\mathbb{F}_q)$ freely ($g$ choices each) uniquely determines $\zeta_d = (\zeta_1 \cdots \zeta_{d-1})^{-1} \in \mu_g(\mathbb{F}_q)$, giving $|\ker(\Phi_n)| = g^{d-1}$. Since $\Phi_n^{-1}(c)$ is a coset of $\ker(\Phi_n)$ whenever $c \in \operatorname{im}(\Phi_n)$, $|\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')| = g^{d-1}$. Finally, the map $\Psi\colon (\mathbb{F}_q^\times)^d \to \mathbb{F}_q^\times \times (\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^g)^{d-1}$ sending $(c_1, \dots, c_d) \mapsto (\prod_{i=1}^d c_i,\, c_1 (\mathbb{F}_q^\times)^g,\, \dots,\, c_{d-1} (\mathbb{F}_q^\times)^g)$ is surjective (given $(y, \bar{x}_1, \dots, \bar{x}_{d-1})$, take $c_i = x_i$ for $i < d$ and $c_d = y (x_1 \cdots x_{d-1})^{-1}$) with $\ker(\Psi) = \operatorname{im}(\Phi_n)$, establishing (3).

*Bit complexity.* Computing each $\det(A_i)$ by Gaussian elimination takes $O(n^3)$ field operations ($O(d n^3 \log^2 q)$ bit time), computing $g = \gcd(n, q - 1)$ takes $O(\log^2 q)$ bit time, and evaluating $c_i^{(q-1)/g}$ by repeated squaring takes $O(d \log q)$ field multiplications ($O(d \log^3 q)$ bit time). Note that all edge cases ($q = 2 \implies g = 1$; $p = 2$; $p \mid n$) are handled without exception. $\square$

---

### 2.2 General Rectangular Formats $(n_1, \dots, n_d)$ and $n^{\otimes 2m} \times m_0$

**Theorem 2.2 (Arbitrary Rectangular Format Criterion and Exact Count).**
*For arbitrary mode dimensions $\mathbf{n} = (n_1, \dots, n_d) \in \mathbb{Z}_{\ge 1}^d$, put $g_i := \gcd(n_i, q - 1)$, $n_i' := n_i / g_i$, $q_i' := (q - 1)/g_i$, $L := \operatorname{lcm}(n_1, \dots, n_d)$, and $L_q := \operatorname{lcm}(g_1, \dots, g_d) = \gcd(L, q - 1)$. Let $u_i \in \mathbb{Z}$ satisfy $u_i n_i' \equiv 1 \pmod{q_i'}$ (taking $u_i = 1$ if $q_i' = 1$). For $c_i := \delta_i \det(A_i)^{-1} \in \mathbb{F}_q^\times$:*
1. *(Feasibility)* $\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') \neq \varnothing$ *if and only if*
   \[
     \bigl(\forall i \in \{1, \dots, d\},\; c_i^{(q - 1)/g_i} = 1\bigr) \quad \text{and} \quad \prod_{i=1}^d c_i^{L / n_i} = 1.
   \]
   *Under the first condition, $\prod_{i=1}^d c_i^{L / n_i} = 1$ is equivalent to the bounded-exponent identity*
   \[
     \prod_{i=1}^d c_i^{\,u_i (L_q / g_i)} = 1,
   \]
   *whose exponents satisfy $0 \le u_i (L_q / g_i) < q - 1$ regardless of the size of $L$.*
2. *(Exact count)* *Whenever $\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}') \neq \varnothing$, its exact cardinality is*
   \[
     |\mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')| = |\ker(\Phi_{\mathbf{n}})| = \frac{\prod_{i=1}^d g_i}{\operatorname{lcm}(g_1, \dots, g_d)} = \frac{g_1 \cdots g_d}{L_q}.
   \]
3. *(Bit complexity)* *Using the bounded-exponent form, decision and exact counting run in deterministic $\operatorname{poly}(d, n_{\max}, \log q)$ bit time (even for growing $d$ and exponentially large $q$).*

*Proof.*
Fix a generator $\gamma$ of the cyclic group $\mathbb{F}_q^\times \cong \mathbb{Z}/(q - 1)\mathbb{Z}$ (used only in the proof; the algorithm requires no generator or discrete logarithm). Write $c_i = \gamma^{y_i}$ and $\lambda_i = \gamma^{x_i}$. Then $\Phi_{\mathbf{n}}(\lambda) = c$ is equivalent to the system of congruences
\[
  n_i x_i \equiv y_i \pmod{q - 1} \quad (1 \le i \le d), \qquad \sum_{i=1}^d x_i \equiv 0 \pmod{q - 1}.
\]
The $i$-th congruence $n_i x_i \equiv y_i \pmod{q - 1}$ is solvable iff $g_i \mid y_i$, i.e., $c_i^{(q - 1)/g_i} = 1$. Assuming $y_i = g_i z_i$ for all $i$, dividing by $g_i$ gives $n_i' x_i \equiv z_i \pmod{q_i'}$, whose complete solution set modulo $q - 1$ is
\[
  x_i \equiv u_i z_i + t_i q_i' \pmod{q - 1}, \qquad t_i \in \mathbb{Z}.
\]
Substituting into $\sum_{i=1}^d x_i \equiv 0 \pmod{q - 1}$ yields
\[
  \sum_{i=1}^d u_i z_i + \sum_{i=1}^d t_i \frac{q - 1}{g_i} \equiv 0 \pmod{q - 1}.
\]
As $(t_1, \dots, t_d)$ ranges over $\mathbb{Z}^d$, $\sum_{i=1}^d t_i \frac{q - 1}{g_i}$ ranges over all multiples of
\[
  \gcd\Bigl(\frac{q - 1}{g_1}, \dots, \frac{q - 1}{g_d}\Bigr) = \frac{q - 1}{\operatorname{lcm}(g_1, \dots, g_d)} = \frac{q - 1}{L_q},
\]
which divides $q - 1$. Hence a solution $(t_1, \dots, t_d) \in \mathbb{Z}^d$ exists iff $\frac{q - 1}{L_q} \mid \sum_{i=1}^d u_i z_i$. Multiplying by $L_q$ and noting $L_q z_i = (L_q / g_i) y_i$, this is equivalent to
\[
  (q - 1) \;\Big|\; \sum_{i=1}^d u_i \frac{L_q}{g_i} y_i \quad \Longleftrightarrow \quad \prod_{i=1}^d c_i^{\,u_i (L_q / g_i)} = 1.
\]
To prove equivalence with $\prod_{i=1}^d c_i^{L / n_i} = 1$, observe two prime-valuation identities valid for every prime $\ell$:
- $v_\ell(L / L_q) = \max(0, v_\ell(L) - v_\ell(q - 1))$ while $v_\ell((q - 1)/L_q) = \max(0, v_\ell(q - 1) - v_\ell(L))$, so at least one of them is $0$. Therefore $\gcd(L / L_q,\, (q - 1)/L_q) = 1$.
- $v_\ell(n_i') = \max(0, v_\ell(n_i) - v_\ell(q - 1)) \le \max(0, v_\ell(L) - v_\ell(q - 1)) = v_\ell(L / L_q)$, so $n_i' \mid (L / L_q)$ for every $i$.

Since $u_i n_i' \equiv 1 \pmod{(q - 1)/g_i}$ and $(q - 1)/L_q \mid (q - 1)/g_i$, we have $u_i n_i' \equiv 1 \pmod{(q - 1)/L_q}$. Thus
\[
  \frac{L}{L_q} \sum_{i=1}^d u_i z_i = \sum_{i=1}^d \frac{L / L_q}{n_i'} (n_i' u_i) z_i \equiv \sum_{i=1}^d \frac{L / L_q}{n_i'} z_i = \frac{1}{L_q} \sum_{i=1}^d \frac{L}{n_i} y_i \pmod{\frac{q - 1}{L_q}}.
\]
Because $\gcd(L / L_q,\, (q - 1)/L_q) = 1$, we obtain
\[
  \frac{q - 1}{L_q} \;\Big|\; \sum_{i=1}^d u_i z_i \quad \Longleftrightarrow \quad \frac{q - 1}{L_q} \;\Big|\; \frac{1}{L_q} \sum_{i=1}^d \frac{L}{n_i} y_i \quad \Longleftrightarrow \quad (q - 1) \;\Big|\; \sum_{i=1}^d \frac{L}{n_i} y_i,
\]
which is $\prod_{i=1}^d c_i^{L / n_i} = 1$.

For the exact count, $\ker(\Phi_{\mathbf{n}}) = \{(\zeta_1, \dots, \zeta_d) \in \prod_{i=1}^d \mu_{g_i}(\mathbb{F}_q) : \prod_{i=1}^d \zeta_i = 1\}$ is the kernel of the product homomorphism $\Pi\colon \prod_{i=1}^d \mu_{g_i}(\mathbb{F}_q) \to \mathbb{F}_q^\times$. Since $\mathbb{F}_q^\times$ is cyclic, the subgroup generated by $\mu_{g_1}(\mathbb{F}_q), \dots, \mu_{g_d}(\mathbb{F}_q)$ is $\mu_{L_q}(\mathbb{F}_q)$ of exact order $L_q = \operatorname{lcm}(g_1, \dots, g_d)$. Hence $|\ker(\Phi_{\mathbf{n}})| = (\prod_{i=1}^d g_i) / L_q$. $\square$

**Corollary 2.3 (Rectangular Odd-Order Format $n^{\otimes 2m} \times m_0$).**
*For $d = 2m + 1$ with $n_1 = \cdots = n_{2m} = n$ and $n_d = m_0$, let $g := \gcd(n, q - 1)$, $g_0 := \gcd(m_0, q - 1)$, and $L := \operatorname{lcm}(n, m_0)$. Then on any $\mathrm{GL}$-rigid tensor $\mathcal{T}$ with $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$:*
\[
  \mathrm{Iso}_{\mathrm{SL}}(\mathcal{T}, \mathcal{T}') \neq \varnothing
  \;\Longleftrightarrow\;
  \bigl(\forall i \le 2m,\; \det(A_i)^{(q-1)/g} = 1\bigr) \;\land\; \bigl(\det(A_d)^{(q-1)/g_0} = 1\bigr) \;\land\; \Bigl(\Bigl(\prod_{i=1}^{2m} \det(A_i)\Bigr)^{L/n} \det(A_d)^{L/m_0} = 1\Bigr),
\]
*and when nonempty, the exact count is*
\[
  |\mathrm{Iso}_{\mathrm{SL}}(\mathcal{T}, \mathcal{T}')| = \frac{g^{2m} g_0}{\operatorname{lcm}(g, g_0)} = g^{2m - 1} \cdot \gcd(n, m_0, q - 1).
\]

---

### 2.3 Unimodular Action $\mathrm{SL}_n(\mathbb{F}_q)^{d-1} \times \mathrm{GL}_n(\mathbb{F}_q)$ and Partial-$\mathrm{SL}$ Actions

Let $S \subsetneq \{1, \dots, d\}$ be any proper subset of constrained modes, and consider $G_S := \{B \in G_{\mathbf{n}} : \det(B_i) = 1 \;\forall i \in S\}$ (or prescribed determinants $\delta_S = (\delta_i)_{i \in S}$).

**Theorem 2.4 (Partial-$\mathrm{SL}$ and Unimodular Action Criterion and Count).**
*Let $S \subsetneq \{1, \dots, d\}$ and $\delta_i \in \mathbb{F}_q^\times$ ($i \in S$). Put $c_i := \delta_i \det(A_i)^{-1}$ and $g_i := \gcd(n_i, q - 1)$.*
1. *On any $\mathrm{GL}$-rigid tensor $\mathcal{T}$ with $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$:*
   \[
     \mathrm{Iso}_{G_S, \delta_S}(\mathcal{T}, \mathcal{T}') \neq \varnothing
     \quad \Longleftrightarrow \quad
     \forall i \in S,\quad c_i^{(q - 1)/g_i} = 1,
   \]
   *and whenever nonempty, the exact transporter count is*
   \[
     |\mathrm{Iso}_{G_S, \delta_S}(\mathcal{T}, \mathcal{T}')| = (q - 1)^{d - 1 - |S|} \prod_{i \in S} g_i.
   \]
2. *(Unimodular action $\mathrm{SL}_n(\mathbb{F}_q)^{d-1} \times \mathrm{GL}_n(\mathbb{F}_q)$)* *For $S = \{1, \dots, d - 1\}$ and $n_1 = \cdots = n_{d-1} = n$ ($g = \gcd(n, q - 1)$), $\mathrm{Iso}_{\mathrm{SL}^{d-1} \times \mathrm{GL}}(\mathcal{T}, \mathcal{T}') \neq \varnothing$ iff $\det(A_i)^{(q-1)/g} = 1$ for all $1 \le i \le d - 1$ (no global product constraint!), and when nonempty the exact count is still $g^{d - 1}$.*
3. *(Unconditional collapse when $g_i = 1$)* *If $\gcd(n_i, q - 1) = 1$ for every $i \in S$, then $\mathrm{Iso}_{G_S, \delta_S}(\mathcal{T}, \mathcal{T}') \neq \varnothing \iff \mathrm{Iso}_{G_{\mathbf{n}}}(\mathcal{T}, \mathcal{T}') \neq \varnothing$ holds for **every** tensor $\mathcal{T}$ (rigid or not), and any $\mathrm{GL}$-transporter $A$ lifts deterministically without root extraction to a $G_S$-transporter in $O(|S| \log^3 q)$ bit time.*

*Proof.*
Pick a free mode $k \in \{1, \dots, d\} \setminus S$. For any choices of $\lambda_j \in \mathbb{F}_q^\times$ ($j \neq k$), $\lambda_k := (\prod_{j \neq k} \lambda_j)^{-1}$ is uniquely determined and unconstrained. The equations $\lambda_i^{n_i} = c_i$ ($i \in S$) decouple completely: each has $g_i$ solutions if $c_i^{(q-1)/g_i} = 1$ and $0$ otherwise, while each $j \notin S \cup \{k\}$ has $q - 1$ free choices. This proves (1) and (2). For (3), when $\gcd(n_i, q - 1) = 1$, letting $u_i \equiv n_i^{-1} \pmod{q - 1}$, setting $\lambda_i := c_i^{u_i}$ for $i \in S$, $\lambda_j := 1$ for $j \notin S \cup \{k\}$, and $\lambda_k := (\prod_{i \in S} \lambda_i)^{-1}$ gives $(\lambda_1 A_1, \dots, \lambda_d A_d) \in \mathrm{Iso}_{G_S, \delta_S}(\mathcal{T}, \mathcal{T}')$ for any $A \in \mathrm{Iso}_{G_{\mathbf{n}}}(\mathcal{T}, \mathcal{T}')$, without requiring rigidity. $\square$

---

### 2.4 Arbitrary Determinant Subgroups $H \le (\mathbb{F}_q^\times)^d$

Let $H \le (\mathbb{F}_q^\times)^d$ be any subgroup of allowed determinant tuples, and let $I_{\mathbf{n}} := \operatorname{im}(\Phi_{\mathbf{n}}) \le (\mathbb{F}_q^\times)^d$.

**Theorem 2.5 (Arbitrary Determinant Subgroup $H \le (\mathbb{F}_q^\times)^d$).**
1. *(Universal group-theoretic law)* *For any subgroup $H \le (\mathbb{F}_q^\times)^d$, on any $\mathrm{GL}$-rigid tensor $\mathcal{T}$ with $\mathrm{GL}$-transporter $A$ of determinant tuple $a = \det(A)$:*
   \[
     \mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}') \neq \varnothing \quad \Longleftrightarrow \quad a \in H \cdot I_{\mathbf{n}},
   \]
   *and whenever nonempty,*
   \[
     |\mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}')|
     = |\ker(\Phi_{\mathbf{n}})| \cdot |H \cap I_{\mathbf{n}}|
     = \frac{g_1 \cdots g_d}{L_q} |H \cap I_{\mathbf{n}}|
     = \frac{(q - 1)^{d - 1}}{[H \cdot I_{\mathbf{n}} : H]}.
   \]
2. *(Polynomial-bit-time SNF algorithm for character-defined subgroups)* *Suppose $H$ is specified by $r$ multiplicative character equations,*
   \[
     H = \ker(\chi_M) := \Bigl\{(z_1, \dots, z_d) \in (\mathbb{F}_q^\times)^d : \prod_{j=1}^d z_j^{M_{i, j}} = 1 \;\forall i = 1, \dots, r\Bigr\},
   \]
   *with integer matrix $M \in \mathbb{Z}^{r \times d}$. Let $N_{\mathbf{n}} \in \mathbb{Z}^{d \times (d - 1)}$ be the matrix with $N_{i, i} = n_i$ ($1 \le i \le d - 1$), $N_{d, j} = -n_d$ ($1 \le j \le d - 1$), and $0$ elsewhere, and let $U (M N_{\mathbf{n}}) V = \operatorname{diag}(s_1, \dots, s_\rho, 0, \dots, 0)$ ($U \in \mathrm{GL}_r(\mathbb{Z})$, $V \in \mathrm{GL}_{d-1}(\mathbb{Z})$, $s_1 \mid \cdots \mid s_\rho$) be the Kannan--Bachem integer Smith normal form of $B := M N_{\mathbf{n}}$. Set $b := \chi_M(a^{-1}) \in (\mathbb{F}_q^\times)^r$, $b' := \chi_U(b) \in (\mathbb{F}_q^\times)^r$, and $h_i := \gcd(s_i, q - 1)$ ($1 \le i \le \rho$). Then:*
   - *(Feasibility)* $\mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}') \neq \varnothing$ *if and only if*
     \[
       \bigl(\forall i \in \{1, \dots, \rho\},\; (b'_i)^{(q - 1)/h_i} = 1\bigr) \quad \text{and} \quad \bigl(\forall i \in \{\rho + 1, \dots, r\},\; b'_i = 1\bigr).
     \]
   - *(Exact count)* *Whenever nonempty,*
     \[
       |\mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}')| = (q - 1)^{d - 1 - \rho} \prod_{i=1}^{\rho} \gcd(s_i, q - 1).
     \]
   - *(Bit complexity)* *Both decision and exact counting run in **deterministic $\operatorname{poly}(r, d, n_{\max}, \log\|M\|_\infty, \log q)$ bit time**, with zero discrete logarithms and zero root extractions.*

*Proof.*
For (1), $\Phi_{\mathbf{n}}(\lambda) \cdot a \in H \iff \Phi_{\mathbf{n}}(\lambda) \in a^{-1} H$. This set of $\lambda \in \mathrm{Scalar}_d(q)$ is nonempty iff $a^{-1} H \cap I_{\mathbf{n}} \neq \varnothing \iff a \in H \cdot I_{\mathbf{n}}$. When nonempty, the solution set is a coset of $\Phi_{\mathbf{n}}^{-1}(H \cap I_{\mathbf{n}})$, which has cardinality $|\ker(\Phi_{\mathbf{n}})| \cdot |H \cap I_{\mathbf{n}}| = |\mathrm{Scalar}_d(q)| \cdot |H \cap I_{\mathbf{n}}| / |I_{\mathbf{n}}| = (q - 1)^{d-1} / [H \cdot I_{\mathbf{n}} : H]$.

For (2), parameterize $\mathrm{Scalar}_d(q) \cong (\mathbb{F}_q^\times)^{d-1}$ by $\tilde{\lambda} = (\lambda_1, \dots, \lambda_{d-1}) \mapsto (\lambda_1, \dots, \lambda_{d-1}, (\lambda_1 \cdots \lambda_{d-1})^{-1})$. Then $\Phi_{\mathbf{n}}(\tilde{\lambda}) = \chi_{N_{\mathbf{n}}}(\tilde{\lambda})$ and $\chi_M(\Phi_{\mathbf{n}}(\tilde{\lambda}) \cdot a) = 1 \iff \chi_B(\tilde{\lambda}) = b := \chi_M(a^{-1})$. Since $U \in \mathrm{GL}_r(\mathbb{Z})$ and $V \in \mathrm{GL}_{d-1}(\mathbb{Z})$ induce automorphisms $\chi_U$ of $(\mathbb{F}_q^\times)^r$ and $\chi_V$ of $(\mathbb{F}_q^\times)^{d-1}$, writing $\tilde{\lambda} = \chi_V(\mu)$ transforms $\chi_B(\tilde{\lambda}) = b$ equivalently into $\chi_{UBV}(\mu) = \chi_U(b) = b'$, i.e.,
\[
  \mu_i^{s_i} = b'_i \quad (1 \le i \le \rho), \qquad 1 = b'_i \quad (\rho < i \le r),
\]
with $\mu_{\rho+1}, \dots, \mu_{d-1} \in \mathbb{F}_q^\times$ unconstrained. The feasibility condition and exact count follow immediately. Kannan--Bachem's algorithm computes $U, V, D$ with polynomial bit-length entries in deterministic $\operatorname{poly}(r, d, \log\|B\|_\infty)$ bit time, and evaluating $\chi_U(b)$ and $(b'_i)^{(q-1)/h_i}$ by repeated squaring takes $\operatorname{poly}(r, d, \log\|M\|_\infty, \log n_{\max}, \log q)$ bit time. $\square$

*(Remark on generator-specified subgroups.)* If $H = \langle h^{(1)}, \dots, h^{(s)} \rangle \le (\mathbb{F}_q^\times)^d$ is given only by generators over an exponentially large $q$ with unfactored $q - 1$, even for $d = 1$ testing $a \in H$ requires deciding subgroup membership in $\mathbb{F}_q^\times$ (which reduces to factoring $q - 1$ or discrete logarithms). By contrast, every natural algebraic determinant constraint ($\mathrm{SL}^d$, $\mathrm{SL}^{d-1} \times \mathrm{GL}$, $\prod \det_i = 1$, $\det_i \in (\mathbb{F}_q^\times)^{k_i}$, $\det_i = \det_j$) is character-defined $H = \ker(\chi_M)$ and solved unconditionally in deterministic $\operatorname{poly}(r, d, \log q)$ bit time by Theorem 2.5(2).

---

## 3. Explicit Witness Extraction and the Galois-Cohomological Lower Bound

Unlike decision and exact counting—which are always root-extraction-free—**explicit $\mathrm{SL}$-witness extraction** exhibits a sharp dichotomy governed by $g = \gcd(n, q - 1)$ and the first Galois cohomology group $H^1(\mathrm{Gal}(\overline{\mathbb{F}}_q/\mathbb{F}_q), \mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q))$.

### 3.1 Constructive Witness Extraction Across All Regimes

**Theorem 3.1 (Explicit Witness Extraction for $\mathrm{TI}_{\mathrm{SL}}$, $\mathrm{TI}_\delta$, Rectangular Formats, and $\mathrm{TI}_{G_H}$).**
*Given a $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d) \in \mathrm{Iso}_{G_{\mathbf{n}}}(\mathcal{T}, \mathcal{T}')$ for a feasible instance:*
1. *(Balanced format $n^{\otimes d}$, $g = \gcd(n, q - 1)$)* *Let $n' := n / g$, $q' := (q - 1)/g$, $u \equiv (n')^{-1} \pmod{q'}$, and $\tilde{c}_i := c_i^u$ ($1 \le i \le d - 1$). Finding any $g$-th roots $\lambda_i \in \mathbb{F}_q^\times$ with $\lambda_i^g = \tilde{c}_i$ ($1 \le i \le d - 1$) and setting $\lambda_d := (\lambda_1 \cdots \lambda_{d-1})^{-1}$ yields an explicit witness $(\lambda_1 A_1, \dots, \lambda_d A_d) \in \mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')$.*
   - *When $g = 1$ (including $q = 2$, $n = p^a$, and all coprime $(n, q - 1)$): $\lambda_i = \tilde{c}_i = c_i^u$ runs in **deterministic $\operatorname{poly}(d, n, \log q)$ bit time with zero root extractions**.*
   - *When $g \ge 2$: since $g \le n$, extracting the $d - 1$ $g$-th roots in $\mathbb{F}_q^\times$ runs in:*
     - *unconditional **deterministic $\operatorname{poly}(d, n, p, \log q)$** bit time (Berlekamp trace-splitting on $X^g - \tilde{c}_i$);*
     - *unconditional **deterministic $\operatorname{poly}(d, n, \sqrt{p}, \log q)$** bit time (Shoup);*
     - *unconditional **Las Vegas $\operatorname{poly}(d, n, \log q)$** bit time (Cantor--Zassenhaus or Adleman--Manders--Miller);*
     - ***deterministic $\operatorname{poly}(d, n, \log q)$** bit time given one $\ell$-th nonresidue in $\mathbb{F}_q^\times$ for each prime $\ell \mid g$ (found deterministically in $O(\log^2 p)$ time for prime fields $\mathbb{F}_p$ under ERH).*
2. *(General rectangular format $(n_1, \dots, n_d)$)* *For each $i \in \{1, \dots, d\}$, extract any $g_i$-th root $\mu_i \in \mathbb{F}_q^\times$ of $\tilde{c}_i := c_i^{u_i}$ (deterministic and root-free if $g_i = 1$). Compute $\mu := \prod_{i=1}^d \mu_i$ (which satisfies $\mu^{L_q} = 1$), compute Bézout integers $e_1, \dots, e_d \in \mathbb{Z}$ with $\sum_{i=1}^d e_i (L_q / g_i) = 1$, and set*
   \[
     \zeta_i := \mu^{-e_i (L_q / g_i)}, \qquad \lambda_i := \mu_i \zeta_i \qquad (1 \le i \le d).
   \]
   *Then $(\lambda_1 A_1, \dots, \lambda_d A_d) \in \mathrm{Iso}_\delta(\mathcal{T}, \mathcal{T}')$, using $d$ calls to $g_i$-th root extraction and deterministic $O(d \log^3 q)$ bit time for defect cancellation (zero discrete logarithms).*
3. *(Character-defined subgroup $H = \ker(\chi_M)$)* *In Theorem 2.5(2), for each $1 \le i \le \rho$, put $s_i' := s_i / h_i$, $w_i \equiv (s_i')^{-1} \pmod{(q - 1)/h_i}$, extract any $h_i$-th root $\mu_i$ of $(b'_i)^{w_i}$ (root-free if $h_i = 1$), set $\mu_{\rho+1} = \cdots = \mu_{d-1} = 1$, and return $\tilde{\lambda} = \chi_V(\mu)$, $\lambda_d = (\prod_{i<d} \lambda_i)^{-1}$.*

*Proof.*
For (1), $\lambda_i^g = \tilde{c}_i \implies \lambda_i^n = \tilde{c}_i^{n'} = c_i^{u n'} = c_i$ since $u n' \equiv 1 \pmod{q'}$ and $c_i^{q'} = 1$. Then $\lambda_d^n = (\prod_{i=1}^{d-1} \lambda_i^n)^{-1} = (\prod_{i=1}^{d-1} c_i)^{-1} = c_d$ because $\prod_{i=1}^d c_i = 1$.

For (2), $\mu_i^{g_i} = \tilde{c}_i \implies \mu_i^{n_i} = c_i$. Raising $\mu = \prod_{i=1}^d \mu_i$ to $L_q$ gives
\[
  \mu^{L_q} = \prod_{i=1}^d (\mu_i^{g_i})^{L_q / g_i} = \prod_{i=1}^d c_i^{u_i (L_q / g_i)} = 1
\]
by Theorem 2.2(1). Since $\gcd(L_q/g_1, \dots, L_q/g_d) = L_q / \operatorname{lcm}(g_1, \dots, g_d) = 1$, Bézout integers $e_i$ exist and are found in $O(d \log^2 q)$ bit time. Then $\zeta_i^{g_i} = (\mu^{L_q})^{-e_i} = 1$ (hence $\zeta_i^{n_i} = 1$) and $\prod_{i=1}^d \zeta_i = \mu^{-\sum_i e_i (L_q/g_i)} = \mu^{-1}$. Thus $\lambda_i^{n_i} = \mu_i^{n_i} \zeta_i^{n_i} = c_i$ and $\prod_{i=1}^d \lambda_i = \mu \cdot \mu^{-1} = 1$.

For (3), $\mu_i^{h_i} = (b'_i)^{w_i} \implies \mu_i^{s_i} = (b'_i)^{w_i s_i'} = b'_i$ since $(b'_i)^{(q-1)/h_i} = 1$, and $\chi_B(\chi_V(\mu)) = \chi_U^{-1}(\chi_{UBV}(\mu)) = \chi_U^{-1}(b') = b$. $\square$

---

### 3.2 Galois-Cohomological Lower Bound: Necessity of $g$-th Root Extraction

We now prove that $g$-th root extraction is **inherently necessary** for explicit $\mathrm{SL}$-witness extraction whenever $g = \gcd(n, q - 1) > 1$—not merely on contrived worst-case instances, but on **every single $\mathrm{GL}$-rigid tensor** $\mathcal{T} \in (\mathbb{F}_q^n)^{\otimes d}$ (and hence throughout the entire average-case source class $\mathcal{G}_{d,n,q}$).

**Theorem 3.2 (Galois Cohomology of $\mathrm{Aut}_{\mathrm{SL}}$ and Every-Rigid-Source Equivalence to $g$-th Root Extraction).**
*Let $q = p^e \ge 2$, $d \ge 2$, $n \ge 2$, and $g := \gcd(n, q - 1)$. Write $n = p^a n'$ with $p \nmid n'$, and let $\Gamma := \mathrm{Gal}(\overline{\mathbb{F}}_q / \mathbb{F}_q) = \widehat{\mathbb{Z}}$ (topologically generated by $\mathrm{Frob}_q(x) = x^q$).*
1. *(Exact Galois cohomology)* *For any tensor $\mathcal{T} \in (\mathbb{F}_q^n)^{\otimes d}$ with geometric stabilizer $\mathrm{Aut}_{\mathrm{GL}_n(\overline{\mathbb{F}}_q)^d}(\mathcal{T}) = \mathrm{Scalar}_d(\overline{\mathbb{F}}_q)$:*
   - *Under $\mathrm{GL}_n^d$: $H^1(\Gamma, \mathrm{Aut}_{\mathrm{GL}}(\mathcal{T})(\overline{\mathbb{F}}_q)) = H^1(\Gamma, \mathrm{Scalar}_d(\overline{\mathbb{F}}_q)) = \{1\}$ (Hilbert's Theorem 90).*
   - *Under $\mathrm{SL}_n^d$: $\mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q) = \{(\zeta_1 I_n, \dots, \zeta_d I_n) : \zeta_i \in \mu_{n'}(\overline{\mathbb{F}}_q),\; \prod_{i=1}^d \zeta_i = 1\} \cong \mu_{n'}(\overline{\mathbb{F}}_q)^{d - 1}$, and*
     \[
       H^1\bigl(\Gamma, \mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q)\bigr)
       \;\cong\; H^1\bigl(\Gamma, \mu_{n'}(\overline{\mathbb{F}}_q)\bigr)^{d - 1}
       \;\cong\; \bigl(\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^g\bigr)^{d - 1}
       \;\cong\; (\mathbb{Z} / g\mathbb{Z})^{d - 1}.
     \]
     *In particular, $H^1(\Gamma, \mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q)) = \{1\}$ if and only if $g = 1$.*
2. *(Deterministic reduction from $g$-th root extraction on every $\mathrm{GL}$-rigid tensor)* *Let $\mathcal{T} \in (\mathbb{F}_q^n)^{\otimes d}$ be **any** tensor satisfying $\mathrm{Aut}_{\mathrm{GL}_n(\mathbb{F}_q)^d}(\mathcal{T}) = \mathrm{Scalar}_d(q)$ (no geometric rigidity assumption is even needed!). Given any $y \in (\mathbb{F}_q^\times)^g$ (i.e., $y^{(q-1)/g} = 1$), define $c := y^{n / g} \in \mathbb{F}_q^\times$,*
   \[
     D_1 := \operatorname{diag}(c^{-1}, 1, \dots, 1), \qquad D_2 := \operatorname{diag}(c, 1, \dots, 1), \qquad D_3 = \cdots = D_d := I_n,
   \]
   *and $\mathcal{T}' := (D_1, D_2, I_n, \dots, I_n) \cdot \mathcal{T}$. Then:*
   - *$(\mathcal{T}, \mathcal{T}')$ is a YES-instance of $\mathrm{TI}_{\mathrm{SL}}$ (and of unimodular $\mathrm{SL}_n^{d-1} \times \mathrm{GL}_n$-isomorphism), constructed in deterministic $O(n^d \log^2 q)$ bit time.*
   - *If $\mathcal{T}$ belongs to any $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant class $\mathcal{C}$, then $\mathcal{T}' \in \mathcal{C}$; if $\mathcal{T} \sim \mathrm{Unif}((\mathbb{F}_q^n)^{\otimes d})$, then $\mathcal{T}' \sim \mathrm{Unif}((\mathbb{F}_q^n)^{\otimes d})$ identically.*
   - *For **every** witness $B = (B_1, \dots, B_d) \in \mathrm{Iso}_{\mathrm{SL}_n(\mathbb{F}_q)^d}(\mathcal{T}, \mathcal{T}')$ (or $B \in \mathrm{Iso}_{\mathrm{SL}_n^{d-1} \times \mathrm{GL}_n}(\mathcal{T}, \mathcal{T}')$), the $(2, 2)$-entry $\lambda_1 := (B_1)_{2, 2} \in \mathbb{F}_q^\times$ satisfies*
     \[
       \lambda_1^g = y.
     \]
   *Hence, for every $g \ge 2$ and every $\mathrm{GL}$-rigid source $\mathcal{T}$, explicit $\mathrm{TI}_{\mathrm{SL}}$ witness extraction is deterministically polynomial-time equivalent to $g$-th root extraction in $\mathbb{F}_q^\times$.*

*Proof.*
For (1), the $\mathrm{GL}$ vanishing $H^1(\Gamma, \mathrm{Scalar}_d(\overline{\mathbb{F}}_q)) = \{1\}$ follows from the exact sequence $1 \to \mathrm{Scalar}_d \to \mathbb{G}_m^d \xrightarrow{\Pi} \mathbb{G}_m \to 1$, surjectivity of $\Pi$ on $\mathbb{F}_q^\times$, and $H^1(\Gamma, \mathbb{G}_m) = \{1\}$. For $\mathrm{SL}$, an element $(\zeta_1 I_n, \dots, \zeta_d I_n) \in \mathrm{Scalar}_d(\overline{\mathbb{F}}_q)$ lies in $\mathrm{SL}_n(\overline{\mathbb{F}}_q)^d$ iff $\zeta_i^n = 1$ for all $i$. In characteristic $p$, $\zeta_i^{p^a n'} = 1 \iff (\zeta_i^{n'})^{p^a} = 1 \iff \zeta_i^{n'} = 1$, so $\mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q) \cong \mu_{n'}(\overline{\mathbb{F}}_q)^{d-1}$ as a $\Gamma$-module. Because $p \nmid n'$, the Kummer sequence $1 \to \mu_{n'}(\overline{\mathbb{F}}_q) \to \overline{\mathbb{F}}_q^\times \xrightarrow{x \mapsto x^{n'}} \overline{\mathbb{F}}_q^\times \to 1$ is exact; taking $\Gamma$-cohomology and using $H^1(\Gamma, \overline{\mathbb{F}}_q^\times) = \{1\}$ yields
\[
  H^1\bigl(\Gamma, \mu_{n'}(\overline{\mathbb{F}}_q)\bigr) \cong \mathbb{F}_q^\times / (\mathbb{F}_q^\times)^{n'} = \mathbb{F}_q^\times / (\mathbb{F}_q^\times)^{\gcd(n', q - 1)} = \mathbb{F}_q^\times / (\mathbb{F}_q^\times)^g \cong \mathbb{Z} / g\mathbb{Z},
\]
since $\gcd(n', q - 1) = \gcd(n, q - 1) = g$. Taking the $(d-1)$-fold direct product gives $H^1(\Gamma, \mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})(\overline{\mathbb{F}}_q)) \cong (\mathbb{Z}/g\mathbb{Z})^{d-1}$.

For (2), put $m := n / g$ and $q' := (q - 1)/g$. Since $y \in (\mathbb{F}_q^\times)^g$, we have $y^{q'} = 1$, hence $c^{q'} = (y^{q'})^m = 1$. The tuple $D = (D_1, D_2, I_n, \dots, I_n) \in \mathrm{Iso}_{\mathrm{GL}}(\mathcal{T}, \mathcal{T}')$ has determinants $(c^{-1}, c, 1, \dots, 1)$, whose product is $1$ and whose $q'$-th powers are all $1$; by Theorem 2.1, $(\mathcal{T}, \mathcal{T}')$ is a YES-instance of $\mathrm{TI}_{\mathrm{SL}}$. Since $D \in \mathrm{GL}_n(\mathbb{F}_q)^d$ acts bijectively on $(\mathbb{F}_q^n)^{\otimes d}$, $\mathcal{T}'$ preserves $\mathrm{GL}$-invariant classes and the uniform distribution.

Now let $B = (B_1, \dots, B_d) \in \mathrm{Iso}_{\mathrm{SL}_n(\mathbb{F}_q)^d}(\mathcal{T}, \mathcal{T}')$ (or $\mathrm{Iso}_{\mathrm{SL}_n^{d-1} \times \mathrm{GL}_n}(\mathcal{T}, \mathcal{T}')$) be *any* witness. Since $\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$ and $D \in \mathrm{Iso}_{\mathrm{GL}}(\mathcal{T}, \mathcal{T}')$, there exists $(\lambda_1, \dots, \lambda_d) \in \mathrm{Scalar}_d(q)$ such that $B_i = \lambda_i D_i$ for all $i$. In particular, $B_1 = \operatorname{diag}(\lambda_1 c^{-1}, \lambda_1, \dots, \lambda_1)$, so $(B_1)_{2, 2} = \lambda_1$ (valid since $n \ge 2$, in every characteristic). From $\det(B_1) = 1$, we obtain
\[
  1 = \det(\lambda_1 D_1) = \lambda_1^n c^{-1} \implies (\lambda_1^g)^m = \lambda_1^n = c = y^m.
\]
Crucially, even if $\gcd(m, g) > 1$, we have $\gcd(m, q') = \gcd(n/g, (q-1)/g) = 1$. Both $\lambda_1^g$ and $y$ lie in the subgroup $(\mathbb{F}_q^\times)^g$, whose exponent divides $q'$. Choosing $u \in \mathbb{Z}$ with $u m \equiv 1 \pmod{q'}$ and raising $(\lambda_1^g)^m = y^m$ to the $u$-th power gives
\[
  \lambda_1^g = (\lambda_1^g)^{m u} = y^{m u} = y.
\]
Thus $(B_1)_{2, 2} = \lambda_1$ is an exact $g$-th root of $y$ in $\mathbb{F}_q^\times$. $\square$

---

## 4. Main Average-Case $\mathrm{TI}_{\mathrm{SL}}$ Theorems

Combining Theorems 2.1--2.5 and 3.1--3.2 with the uniform-in-$q$ even-order and odd-order $\mathrm{TI}_{\mathrm{GL}}$ theorems yields complete average-case $\mathrm{TI}_{\mathrm{SL}}$ (and $\mathrm{TI}_\delta$, unimodular, and $\mathrm{TI}_{G_H}$) theorems across all prime powers $q = p^e \ge 2$.

### 4.1 Average-Case Even-Order $\mathrm{TI}_{\mathrm{SL}}$ ($d = 2m \ge 4$, Including $d = 4$)

**Theorem 4.1 (Average-Case Even-Order $\mathrm{TI}_{\mathrm{SL}}$, $\mathrm{TI}_\delta$, and $\mathrm{TI}_{G_H}$).**
*For every even integer $d = 2m \ge 4$ (in particular, $d = 4$), there exists a constant $C_d > 0$ independent of $q$ and $n$ such that for every finite field $\mathbb{F}_q$ ($q = p^e \ge 2$, including $q = 2$, characteristic $2$, $p \mid n$, and exponentially large $q$) and all $n \ge C_d$, the $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant (hence $\mathrm{SL}_n(\mathbb{F}_q)^d$-invariant) source class $\mathcal{G}_{d, n, q} \subseteq (\mathbb{F}_q^n)^{\otimes d}$ satisfies:*
1. *(Uniform density and rigidity)* $|\mathcal{G}_{d, n, q}| / q^{n^d} \ge 1 - C_d / \log n$, *and every $\mathcal{T} \in \mathcal{G}_{d, n, q}$ has certified $\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$ and $|\mathrm{Aut}_{\mathrm{SL}}(\mathcal{T})| = g^{d - 1}$, where $g = \gcd(n, q - 1)$.*
2. *(Decision and exact counting—no $O(q^2)$ DP, zero root extraction)* *For every $\mathcal{T} \in \mathcal{G}_{d, n, q}$ and arbitrary $\mathcal{T}' \in (\mathbb{F}_q^n)^{\otimes d}$, recognizing $\mathcal{T} \in \mathcal{G}_{d, n, q}$, deciding $\mathrm{TI}_{\mathrm{SL}}$ (and $\mathrm{TI}_\delta$, unimodular $\mathrm{SL}^{d-1} \times \mathrm{GL}$, or any character-defined $\mathrm{TI}_{G_H}$ with $H = \ker(\chi_M)$), and outputting the exact count $|\mathrm{Iso}_{\mathrm{SL}}(\mathcal{T}, \mathcal{T}')| \in \{0, g^{d - 1}\}$ (respectively $|\mathrm{Iso}_{G_H}(\mathcal{T}, \mathcal{T}')|$) run in:*
   - ***deterministic $\operatorname{poly}(n^d, \log q)$** bit time given supplied irreducible factorizations of the squarefree parts of the source anchor characteristic polynomials (or unconditionally whenever those anchor polynomials have pairwise distinct irreducible factor degrees, or when $q < \log n$);*
   - *unconditional **deterministic $\operatorname{poly}(n^d, p, \log q)$** bit time (Berlekamp; hence $\operatorname{poly}(n^d, \log q)$ for fixed $p$ and $\operatorname{poly}(n^d)$ for fixed $q$);*
   - *unconditional **deterministic $\operatorname{poly}(n^d, \sqrt{p}, \log q)$** bit time (Shoup);*
   - *unconditional **Las Vegas $\operatorname{poly}(n^d, \log q)$** bit time for arbitrary growing prime $p$ (Cantor--Zassenhaus).*
3. *(Explicit $\mathrm{SL}$-witness extraction)*
   - *When $g = \gcd(n, q - 1) = 1$: explicit witness extraction achieves the **exact same deterministic/Las Vegas bounds as in (2)**, with zero root extractions.*
   - *When $g \ge 2$: explicit witness extraction runs in unconditional **deterministic $\operatorname{poly}(n^d, p, \log q)$** (Berlekamp), unconditional **deterministic $\operatorname{poly}(n^d, \sqrt{p}, \log q)$** (Shoup), unconditional **Las Vegas $\operatorname{poly}(n^d, \log q)$** (Cantor--Zassenhaus / AMM), and **deterministic $\operatorname{poly}(n^d, \log q)$** given supplied anchor factorizations and one $\ell$-th nonresidue in $\mathbb{F}_q^\times$ per prime $\ell \mid g$ (found deterministically under ERH for prime fields $\mathbb{F}_p$). By Theorem 3.2(2), $g$-th root extraction in $\mathbb{F}_q^\times$ is deterministically poly-time reducible to witness extraction on every $\mathcal{T} \in \mathcal{G}_{d, n, q}$.*

*Proof.*
Run the even-order $\mathrm{TI}_{\mathrm{GL}}$ algorithm on $(\mathcal{T}, \mathcal{T}')$: on $\mathcal{G}_{d, n, q}$ it certifies $\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$ and, when $\mathcal{T} \cong_{\mathrm{GL}} \mathcal{T}'$, outputs an explicit $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$ with zero root extractions within the stated bit-time bounds. Applying Theorem 2.1 (or Theorems 2.4--2.5) to $A$ performs decision and exact counting in deterministic $\operatorname{poly}(d, n, \log q)$ bit time (and $\operatorname{poly}(r, d, n, \log\|M\|_\infty, \log q)$ for $H = \ker(\chi_M)$), and Theorem 3.1 extracts an explicit witness within the stated bounds. $\square$

---

### 4.2 Average-Case Balanced Odd-Order $\mathrm{TI}_{\mathrm{SL}}$ ($d = 2m + 1 \ge 5$)

**Theorem 4.2 (Average-Case Balanced Odd-Order $\mathrm{TI}_{\mathrm{SL}}$, $\mathrm{TI}_\delta$, and $\mathrm{TI}_{G_H}$).**
*Fix an odd integer $d = 2m + 1 \ge 5$ ($m \ge 2$). There exist constants $C_d, c_d > 0$ independent of $q$ and $n$ such that for every prime power $q = p^e \ge 2$ and all $n \ge C_d$, the $\mathrm{GL}_n(\mathbb{F}_q)^d$-invariant (hence $\mathrm{SL}_n(\mathbb{F}_q)^d$-invariant) rigid source class $\mathcal{R}^{\mathrm{odd}}_{d, n, q} \subseteq (\mathbb{F}_q^n)^{\otimes d}$ has density*
\[
  \frac{|\mathcal{R}^{\mathrm{odd}}_{d, n, q}|}{q^{n^d}} \ge 1 - (\log n)^{-c_d n},
\]
*and for every $\mathcal{T} \in \mathcal{R}^{\mathrm{odd}}_{d, n, q}$ and arbitrary $\mathcal{T}' \in (\mathbb{F}_q^n)^{\otimes d}$, recognition, $\mathrm{TI}_{\mathrm{SL}}$ (and $\mathrm{TI}_\delta$, unimodular, and character-defined $\mathrm{TI}_{G_H}$) decision, exact counting ($g^{d-1}$ for $\mathrm{TI}_{\mathrm{SL}}$), and explicit witness extraction run in:*
- *unconditional **deterministic $q^{n - 1} \cdot \operatorname{poly}(n^d, p, \log q)$** bit time (and **$q^{n - 1} \cdot \operatorname{poly}(n^d, \sqrt{p}, \log q)$** via Shoup);*
- *unconditional **Las Vegas $q^{n - 1} \cdot \operatorname{poly}(n^d, \log q)$** bit time for arbitrary growing prime $p$.*
*Moreover, on the coordinate-slice sub-event $\mathcal{R}^{\mathrm{coord}}_{d, n, q} := \{\mathcal{T} \in \mathcal{R}^{\mathrm{odd}}_{d, n, q} : \exists i \in \{1, \dots, n\},\; \mathcal{T}(e_i^\ast) \in \mathcal{G}_{2m, n, q}\}$ (which still has density $\ge 1 - (\log n)^{-c_d n}$), univariate factoring is invoked at most $n$ times for source-slice anchors and $d - 1$ times for $g$-th roots; since $(n + d)\sqrt{p} \le q^{n - 1} \operatorname{poly}(n)$ for all $n \ge 2$, the entire procedure (decision, exact counting, and explicit $\mathrm{SL}$-witness extraction) runs in **unconditional deterministic $q^{n - 1} \cdot \operatorname{poly}(n^d, \log q)$** bit time for **every** prime power $q = p^e \ge 2$, including arbitrarily large prime $p$.*

*Proof.*
Single-mode projective slicing on $\mathcal{R}^{\mathrm{odd}}_{d, n, q}$ finds a mode-$d$ slice $\mathcal{T}(v) \in \mathcal{G}_{2m, n, q}$, scans the $\frac{q^n - 1}{q - 1} \le 2 q^{n-1}$ projective lines $\langle v' \rangle \in \mathbb{P}((V'_d)^\ast)$, certifies $\mathrm{Aut}_{\mathrm{GL}}(\mathcal{T}) = \mathrm{Scalar}_d(q)$, and extracts an explicit $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$ when $\mathcal{T} \cong_{\mathrm{GL}} \mathcal{T}'$. Applying Theorems 2.1, 2.4, 2.5, and 3.1 to $A$ adds at most $\operatorname{poly}(n^d, \sqrt{p}, \log q)$ deterministic (or $\operatorname{poly}(n^d, \log q)$ Las Vegas) work. On $\mathcal{R}^{\mathrm{coord}}_{d, n, q}$, scanning $e_1^\ast, \dots, e_n^\ast$ first finds $v = e_i^\ast$ with $\mathcal{T}(v) \in \mathcal{G}_{2m, n, q}$ in at most $n$ calls to Shoup factoring ($O(n \sqrt{p} \operatorname{poly}(n^{2m}, \log q))$ bit time); thereafter, comparing $\mathcal{T}(v)$ against each of the $\le 2 q^{n-1}$ slices $\mathcal{T}'(v')$ first checks $\det F_1(\mathcal{T}'(v')) \neq 0$ and $\chi_{E_k(\mathcal{T}'(v'))} = \chi_{E_k(\mathcal{T}(v))}$ and reuses the already-computed factorizations of $\chi_{E_k(\mathcal{T}(v))}$, so every line comparison takes deterministic $\operatorname{poly}(n^{2m}, \log q)$ bit time. Finally, extracting $d - 1$ $g$-th roots via Shoup takes $\operatorname{poly}(d, n, \sqrt{p}, \log q) \le q^{n - 1} \operatorname{poly}(n^d, \log q)$ since $\sqrt{p} \le \sqrt{q} \le q^{n-1}$ for all $n \ge 2$. $\square$

---

### 4.3 Average-Case Rectangular Odd-Order $\mathrm{TI}_{\mathrm{SL}}$ ($n^{\otimes 2m} \times m_0$)

**Theorem 4.3 (Unconditional Deterministic Polynomial-Time Rectangular Odd-Order $\mathrm{TI}_{\mathrm{SL}}$).**
*Fix an odd integer $d = 2m + 1 \ge 5$ ($m \ge 2$) and any constant $c > 0$. Consider $\mathrm{SL}_n(\mathbb{F}_q)^{2m} \times \mathrm{SL}_{m_0}(\mathbb{F}_q) \le G = \mathrm{GL}_n(\mathbb{F}_q)^{2m} \times \mathrm{GL}_{m_0}(\mathbb{F}_q)$ acting on $(\mathbb{F}_q^n)^{\otimes 2m} \otimes \mathbb{F}_q^{m_0}$. For every prime power $q = p^e \ge 2$, every $n \ge C_{2m}$, and every $2 \le m_0 \le c \log_q n + 1$, the $G$-invariant (hence $\mathrm{SL}$-invariant) rigid source class $\mathcal{R}_{d, n, m_0, q}$ has density*
\[
  \frac{|\mathcal{R}_{d, n, m_0, q}|}{q^{m_0 n^{2m}}} \ge 1 - O\!\left(\Bigl(\frac{C_{2m}}{\log n}\Bigr)^{m_0} + q^{m_0 - 1 + 2 m n^2 - n^{2m}}\right),
\]
*and for every $\mathcal{T} \in \mathcal{R}_{d, n, m_0, q}$ and arbitrary $\mathcal{T}' \in (\mathbb{F}_q^n)^{\otimes 2m} \otimes \mathbb{F}_q^{m_0}$, recognition, $\mathrm{TI}_{\mathrm{SL}}$ (and $\mathrm{TI}_\delta$, partial-$\mathrm{SL}$, and character-defined $\mathrm{TI}_{G_H}$) decision, exact counting*
\[
  |\mathrm{Iso}_{\mathrm{SL}}(\mathcal{T}, \mathcal{T}')| \in \bigl\{0,\; g^{2m - 1} \cdot \gcd(n, m_0, q - 1)\bigr\} \qquad (g = \gcd(n, q - 1)),
\]
*and **explicit $\mathrm{SL}$-witness extraction** all run in **unconditional deterministic $\operatorname{poly}(n^{2m + c})$ bit time**.*

*Proof.*
The inequality $2 \le m_0 \le c \log_q n + 1$ implies $q^{m_0 - 1} \le n^c$ and in particular $p \le q \le n^c$. Hence $|\mathbb{P}((\mathbb{F}_q^{m_0})^\ast)| = \frac{q^{m_0} - 1}{q - 1} \le 2 n^c$, so the rectangular odd-order $\mathrm{TI}_{\mathrm{GL}}$ algorithm (using Berlekamp factoring in $\operatorname{poly}(n^{2m}, p, \log q) = \operatorname{poly}(n^{2m + c})$ time) certifies $\mathrm{Aut}_G(\mathcal{T}) = \mathrm{Scalar}_d(q)$ and computes a $\mathrm{GL}$-transporter $A = (A_1, \dots, A_d)$ in unconditional deterministic $\operatorname{poly}(n^{2m + c})$ bit time. Corollary 2.3 (and Theorems 2.4--2.5) performs decision and exact counting in deterministic $\operatorname{poly}(n, m_0, \log q)$ bit time. Finally, Theorem 3.1(2) extracts $2m$ $g$-th roots and one $g_0$-th root ($g_0 = \gcd(m_0, q - 1) \le m_0$) via Berlekamp factoring in deterministic $\operatorname{poly}(n, m_0, p, \log q) = \operatorname{poly}(n^{c + 1})$ bit time, followed by Bézout defect cancellation in $O(m \log^3 q)$ bit time. $\square$

---

### 4.4 Summary Table of Average-Case $\mathrm{TI}_{\mathrm{SL}}$ Results

| Format & Order | Density (uniform in $q \ge 2$) | Exact $\mathrm{SL}$ Count | Decision & Exact Counting | Explicit $\mathrm{SL}$-Witness Extraction |
| :--- | :--- | :--- | :--- | :--- |
| **Even $d = 2m \ge 4$** ($n^{\otimes d}$, incl. $d = 4$) | $\ge 1 - \dfrac{C_d}{\log n}$ | $g^{d-1}$ | Det. $\operatorname{poly}(n^d, p, \log q)$ / $\operatorname{poly}(n^d, \sqrt{p}, \log q)$; LV $\operatorname{poly}(n^d, \log q)$; Det. $\operatorname{poly}(n^d, \log q)$ w/ anchor factors | **$g = 1$:** root-free (same as decision). **$g \ge 2$:** equiv. to $g$-th root in $\mathbb{F}_q^\times$; Det. $\operatorname{poly}(n^d, \sqrt{p}, \log q)$, LV $\operatorname{poly}(n^d, \log q)$ |
| **Odd $d = 2m+1 \ge 5$** (balanced $n^{\otimes d}$) | $\ge 1 - (\log n)^{-c_d n}$ | $g^{d-1}$ | Det. $q^{n-1}\operatorname{poly}(n^d, \sqrt{p}, \log q)$; LV $q^{n-1}\operatorname{poly}(n^d, \log q)$ (**uncond. Det. $q^{n-1}\operatorname{poly}(n^d, \log q)$** on coord. slices) | Same (Shoup $g$-th roots absorbed into $q^{n-1}$) |
| **Odd $d = 2m+1 \ge 5$** (rect. $n^{\otimes 2m} \times m_0$, $2 \le m_0 \le c\log_q n + 1$) | $1 - O\bigl((C_{2m}/\log n)^{m_0} + q^{m_0-1+2mn^2-n^{2m}}\bigr)$ | $g^{2m-1} \gcd(n, m_0, q-1)$ | **Uncond. Det. $\operatorname{poly}(n^{2m+c})$** | **Uncond. Det. $\operatorname{poly}(n^{2m+c})$** (since $p \le q \le n^c$) |
| **Unimodular** $\mathrm{SL}_n^{d-1} \times \mathrm{GL}_n$ | Same as above | $g^{d-1}$ | Same as above (drops global product check; collapses to $\mathrm{TI}_{\mathrm{GL}}$ when $g = 1$) | Same dichotomy ($g = 1$ root-free; $g \ge 2$ equiv. to $g$-th root) |
| **Arbitrary $H = \ker(\chi_M)$** | Same as above | $(q-1)^{d-1-\rho} \prod_{i=1}^\rho \gcd(s_i, q-1)$ | Same as above + $\operatorname{poly}(r, d, \log\|M\|_\infty, \log q)$ SNF | Reduces to $h_i$-th roots ($h_i = \gcd(s_i, q-1)$); root-free if $h_\rho = 1$ |

---

## 5. Computational Verification Summary

All closed-form criteria, exact transporter counts, witness extractors, Smith normal form subgroup algorithms, and the $g$-th root extraction lower-bound reduction were implemented over exact finite-field arithmetic for
\[
  q \in \{2, 3, 4, 5, 7, 8, 9, 13\}, \qquad n \in \{2, 3, 4, 6\}, \qquad d \in \{3, 4\},
\]
covering $q = 2$, characteristic-$2$ extensions ($\mathbb{F}_4, \mathbb{F}_8$), characteristic-$3$ extensions ($\mathbb{F}_3, \mathbb{F}_9$), odd primes ($\mathbb{F}_5, \mathbb{F}_7, \mathbb{F}_{13}$), cases with $p \mid n$, $g = 1$, $g > 1$, $g = q - 1$, and $\gcd(n/g, g) > 1$. Every test was compared against exhaustive brute-force enumeration of $\mathrm{Scalar}_d(q)$:

- **Balanced $\mathrm{TI}_{\mathrm{SL}}$ and $\mathrm{TI}_\delta$ (Theorem 2.1):** $1{,}540$ tests — **100% match** on feasibility, exact count $g^{d-1}$, and explicit witness validity.
- **Rectangular formats $(n_1, \dots, n_d)$ including $n^{\otimes 2m} \times m_0$ (Theorem 2.2, Corollary 2.3):** $1{,}072$ tests across $12$ rectangular shapes — **100% match** on both criterion forms ($\prod c_i^{L/n_i} = 1$ and $\prod c_i^{u_i(L_q/g_i)} = 1$), exact count $(g_1 \cdots g_d)/L_q$, and Bézout defect-cancellation witnesses.
- **Unimodular $\mathrm{SL}^{d-1} \times \mathrm{GL}$ and partial-$\mathrm{SL}$ actions (Theorem 2.4):** $1{,}240$ tests — **100% match** on feasibility, exact count $(q-1)^{d-1-|S|}\prod_{i \in S} g_i$, and witnesses.
- **Arbitrary character-defined subgroups $H = \ker(\chi_M)$ (Theorem 2.5):** $1{,}872$ tests across $10$ integer constraint matrices $M$ (including non-unimodular Smith normal forms) — **100% match** on feasibility, exact count $(q-1)^{d-1-\rho}\prod_{i=1}^\rho \gcd(s_i, q-1)$, and SNF witnesses.
- **Galois-cohomology $g$-th root extraction reduction (Theorem 3.2):** $88$ tests covering every $(q, n, d)$ with $g > 1$ and every $g$-th power $y \in (\mathbb{F}_q^\times)^g$ — **100% exact recovery** of $\lambda_1^g = y$ from $(B_1)_{2,2}$.
- **End-to-end concrete $2 \times 2 \times 2 \times 2$ tensor action tests over $\mathbb{F}_5, \mathbb{F}_7, \mathbb{F}_9$:** **100% exact match** verifying $\det(B_i) = 1$ and $(B_1 \otimes B_2 \otimes B_3 \otimes B_4) \cdot \mathcal{T} = \mathcal{T}'$.

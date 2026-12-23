# Algebraic Invariants, Relative-Determinant Charge Extraction, and Structural Barriers for Average-Case $\mathrm{TI}_{\mathrm{SL}}$

> **Earlier draft.** The arguments and status labels below are provisional. See the [revised notes](../../AverageCaseSpecialLinearTensorIsomorphism/README.md) for qualifications and open questions.

---

## Executive Summary

We analyze the structural relationship between average-case Special-Linear Tensor Isomorphism ($\mathrm{TI}_{\mathrm{SL}}$) and General-Linear Tensor Isomorphism ($\mathrm{TI}_{\mathrm{GL}}$) across tensor orders $d \ge 2$ and shapes over finite fields $\mathbb{F}_q$. Our main findings establish a sharp **parity and aspect-ratio dichotomy**:

1. **Exact Geometric/Kummer Charge Decomposition (All $d \ge 2$).** On the generic strongly rigid core ($\mathrm{Aut}_{\mathrm{GL}}(T) = \mathrm{Scalar}_d(q)$), the $\mathrm{SL}_n(\mathbb{F}_q)^d$-orbits inside a $\mathrm{GL}_n(\mathbb{F}_q)^d$-orbit are canonically parameterized by
   $$(\mathbb{F}_q^\times)^d / S_{n,d}(q) \;\cong\; \mathbb{F}_q^\times \times (\mathbb{Z}/g\mathbb{Z})^{d-1}, \qquad g = \gcd(n, q - 1).$$
   Every polynomial $\mathrm{SL}_n^d$-invariant transforms by a balanced character $(\prod_{i=1}^d \det A_i)^w$ and is **algebraically blind** to the entire Kummer subgroup $(\mathbb{Z}/g\mathbb{Z})^{d-1}$.

2. **Polynomial-Time Charge Extraction in Positive Regimes (Without Solving $\mathrm{TI}_{\mathrm{GL}}$):**
   - **Balanced even order $d = 2m \ge 2$:** The balanced flattening determinant $\det(\mathrm{Flat}(T))$ is computable in $O(n^{m\omega})$ time (polynomial in input size $N = n^{2m}$) and transforms by $\pi(A)^{n^{m-1}}$. Whenever $\gcd(n, q - 1) = 1$, it extracts the exact geometric charge $\pi(A)$ directly, yielding an average-case polynomial-time many-one equivalence $\mathrm{Avg}\text{-}2m\text{-}\mathrm{TI}_{\mathrm{SL}} \equiv_m^p \mathrm{Avg}\text{-}2m\text{-}\mathrm{TI}_{\mathrm{GL}}$.
   - **Rectangular $n \times n \times m$ with $m \in \{2, 3, 4\}$:** The determinantal hypersurface $F_T(x_1, \dots, x_m) = \det(\sum_{k=1}^m x_k M_k)$ is generically smooth precisely for $m \le 4$ (because the rank-$\le n-2$ locus has codimension $4$). Its Macaulay resultant $\mathrm{Res}(\nabla F_T)$ is computable in polynomial time $O_m(n^{(m-1)\omega})$ and extracts $\chi_{\mathrm{prim}}(A_1, A_2, A_3)^{g_m (n-1)^{m-1}}$ where $g_m = \gcd(n, m)$ and $\chi_{\mathrm{prim}} = (\det A_1 \det A_2)^{m/g_m} (\det A_3)^{n/g_m}$. For $m = 3$, combining $\mathrm{Res}(\nabla F_T)$ with the Hessian resultant $\mathrm{Res}(\nabla H_{F_T})$ further reduces the exponent gcd to divide $4 g_3$. For all $m \ge 5$ and $n \ge 2$, $\mathrm{Res}(\nabla F_T) \equiv 0$ identically.
   - **Rectangular $n \times a \times m$ in constant-grade Koszul regimes:** Whenever $m/a = (n-k)/(k+1)$ with $k = O(1)$ and $T$ concise, the $k$-th Koszul flattening $L_T^{(k)}: \bigwedge^k V_1 \otimes V_3^* \to \bigwedge^{k+1} V_1 \otimes V_2$ is square of polynomial size $\binom{n}{k} m$ and generically invertible, extracting $(\det A_1)^{e_1}(\det A_2)^{e_2}(\det A_3)^{e_3}$ in polynomial time.

3. **Three Structural Barriers for Balanced Odd Order $d = 2m + 1 \ge 3$:**
   - **Minimum Invariant Degree Lower Bound (Char $0$):** By transpose symmetry of $d$-way Kronecker coefficients, every nonzero $\mathrm{SL}_n^{2m+1}$-invariant on $(k^n)^{\otimes (2m+1)}$ has weight $w \ge \lceil n^{1/(2m)} \rceil$ (total degree $\ge n^{1 + 1/(2m)}$; for $d = 3$, $w \ge \lceil \sqrt{n} \rceil$ and degree $\ge n^{3/2}$).
   - **Generalized Sharp Defect Threshold (All Odd $d = 2m + 1 \ge 3$):** Extending the 3-cube crossing theorem, any $\mathrm{GL}_n(\mathbb{F}_q)^{2m+1}$-equivariant matrix $F: (\mathbb{F}_q^n)^{\otimes (2m+1)} \to \mathrm{Hom}(P, Q)$ of reduced degree $D$ between summands of exterior words of length $\le h$ (under $n \ge C(h,m)$ and $D + 2h < (n - 2h)(q - 1)$) whose kernel and cokernel defects are both strictly below $n^{m+1} - n^m$ at even one tensor has **constant rank** everywhere and **constant determinant** (if square). The threshold $n^{m+1} - n^m$ is **exact** for every odd $d = 2m+1$.
   - **Generalized Finite-Group Rank Obstruction (All Odd $d = 2m + 1 \ge 3$):** Extending the 3-cube rank obstruction to arbitrary representations $D, F$ of $\mathrm{GL}_n(\mathbb{F}_q)^{2m+1}$ of dimension $\le n^h$, every bounded-degree equivariant $L: (\mathbb{F}_q^n)^{\otimes (2m+1)} \to \mathrm{Hom}(D, F)$ satisfies $\mathrm{rank}(L(T) - L(0)) \le C_{q, h, d}(\dim D + \dim F)/n$. The slot-counting gap $a + b = 2s + (2m+1)t \implies s + mt \le \max(a,b) - \lceil t/2 \rceil \le \max(a,b) - 1$ holds for **every odd $d$** and vanishes for **every even $d$**.

4. **Worst-Case vs. Average-Case Separation & Reductions:**
   - Worst-case $\mathrm{TI}_{\mathrm{SL}}$ reduces to nullcone cubes where **every** positive-degree $\mathrm{SL}_n^3$-invariant vanishes identically (information-theoretic invariant blindness).
   - Average-case $\mathrm{TI}_{\mathrm{SL}}$ on $n \ge 6$ lies outside the nullcone with probability $1 - O_n(1/q)$, where coprime-weight invariants exist and algebraically determine $\pi(A)$ completely — isolating the $\gcd(n, q-1) = 1$ obstruction as purely **computational**, while $\gcd(n, q-1) > 1$ retains an **algebraic** Kummer obstruction.
   - For $q = \mathrm{poly}(n)$ and $d = O(1)$, average-case $d$-$\mathrm{TI}_{\mathrm{GL}}$ reduces to average-case $d$-$\mathrm{TI}_{\mathrm{SL}}$ via $(q - 1) g^{d-1}$ non-adaptive coset-rerandomized queries.

All algebraic identities, Kronecker bounds, resultant transformation laws, Koszul determinant formulas, quotient indices, and generalized defect thresholds were verified numerically over $\mathbb{F}_q$.

---

## 1. Exact Geometric / Kummer Charge Decomposition

Let $k = \mathbb{F}_q$, $d \ge 2$, $V_1, \dots, V_d \cong k^n$, and $A = V_1 \otimes \dots \otimes V_d$. The group $G = \mathrm{GL}_n(k)^d$ acts naturally on $A$, with determinant homomorphism
$$\delta: G \longrightarrow (k^\times)^d, \qquad \delta(A_1, \dots, A_d) = (\det A_1, \dots, \det A_d),$$
and total (geometric) charge homomorphism $\Pi: (k^\times)^d \to k^\times$, $\Pi(u_1, \dots, u_d) = \prod_{i=1}^d u_i$, so $\pi := \Pi \circ \delta$.

The scalar automorphism subgroup is
$$\mathrm{Scalar}_d(q) = \{(\lambda_1 I_n, \dots, \lambda_d I_n) : \lambda_i \in k^\times,\; \prod_{i=1}^d \lambda_i = 1\} \le \mathrm{Aut}_G(T).$$
Its image under $\delta$ is
$$S_{n,d}(q) := \delta(\mathrm{Scalar}_d(q)) = \left\{(\lambda_1^n, \dots, \lambda_d^n) : \lambda_i \in k^\times,\; \prod_{i=1}^d \lambda_i = 1\right\}.$$

### Theorem 1.1 (Exact Orbit Quotient and Invariant Blindness)
Let $g = \gcd(n, q - 1)$ and $d \ge 2$.
1. **Exact characterization of $S_{n,d}(q)$:**
   $$S_{n,d}(q) = \left\{(u_1, \dots, u_d) \in \big((k^\times)^g\big)^d : \prod_{i=1}^d u_i = 1\right\}.$$
2. **Split quotient decomposition:**
   $$(k^\times)^d / S_{n,d}(q) \;\cong\; k^\times \times \big(k^\times / (k^\times)^g\big)^{d-1} \;\cong\; k^\times \times (\mathbb{Z}/g\mathbb{Z})^{d-1},$$
   of exact cardinality $(q - 1) \cdot g^{d-1}$.
3. **Strongly rigid $\mathrm{SL}$-isomorphism criterion:** If $T \in A$ is strongly rigid ($\mathrm{Aut}_G(T) = \mathrm{Scalar}_d(q)$) and $T' = (A_1, \dots, A_d) \cdot T$, then
   $$T \cong_{\mathrm{SL}} T' \;\Longleftrightarrow\; \prod_{i=1}^d \det(A_i) = 1 \;\;\text{and}\;\; \det(A_i) \in (k^\times)^g \text{ for all } 1 \le i \le d.$$
4. **Algebraic blindness of polynomial invariants to the Kummer part:** Every homogeneous $\mathrm{SL}_n(k)^d$-invariant polynomial $f \in k[A]^{\mathrm{SL}_n^d}$ of degree $N$ satisfies $n \mid N$ and transforms under $G$ by the balanced character
   $$f((A_1, \dots, A_d) \cdot T) = \left(\prod_{i=1}^d \det(A_i)\right)^{N/n} f(T).$$
   Consequently, $f$ is strictly invariant under $\ker(\pi)$ and cannot distinguish any of the $g^{d-1}$ Kummer classes in $\ker(\Pi)/S_{n,d}(q) \cong (\mathbb{Z}/g\mathbb{Z})^{d-1}$.

**Proof.**
(1) Since $k^\times$ is cyclic of order $q - 1$, $(k^\times)^n = (k^\times)^g$. The inclusion $\subseteq$ is immediate since $\prod \lambda_i^n = (\prod \lambda_i)^n = 1$. Conversely, if $u_i \in (k^\times)^g = (k^\times)^n$ with $\prod u_i = 1$, choose $\mu_i \in k^\times$ with $\mu_i^n = u_i$. Then $\zeta := \prod_{i=1}^d \mu_i$ satisfies $\zeta^n = \prod u_i = 1$. Setting $\lambda_1 = \mu_1 \zeta^{-1}$ and $\lambda_i = \mu_i$ for $i \ge 2$ yields $\lambda_1^n = \mu_1^n \zeta^{-n} = u_1$ and $\prod_{i=1}^d \lambda_i = 1$, so $(u_1, \dots, u_d) \in S_{n,d}(q)$.

(2) Under the isomorphism $\ker(\Pi) \xrightarrow{\sim} (k^\times)^{d-1}$ given by projection to the first $d - 1$ coordinates, $S_{n,d}(q)$ maps onto $((k^\times)^g)^{d-1}$, so $\ker(\Pi)/S_{n,d}(q) \cong (k^\times/(k^\times)^g)^{d-1} \cong (\mathbb{Z}/g\mathbb{Z})^{d-1}$. The short exact sequence
$$1 \longrightarrow \ker(\Pi)/S_{n,d}(q) \longrightarrow (k^\times)^d / S_{n,d}(q) \xrightarrow{\;\Pi\;} k^\times \longrightarrow 1$$
splits via $c \mapsto (c, 1, \dots, 1) \bmod S_{n,d}(q)$. Hence $|(k^\times)^d / S_{n,d}(q)| = (q - 1) g^{d-1}$.

(3) Every transporter $T \to T'$ has the form $A \cdot s$ with $s \in \mathrm{Scalar}_d(q)$, so the attainable determinant set is $\delta(A) \cdot S_{n,d}(q)$, which contains $(1, \dots, 1)$ iff $\delta(A) \in S_{n,d}(q)$.

(4) Because $\mathrm{SL}_n^d$ acts trivially on $f$, the $G$-action factors through $\delta$, so $f(g \cdot T) = \prod_{i=1}^d (\det A_i)^{w_i} f(T)$ for integers $w_i$. Evaluating on $(\lambda_1 I_n, \dots, \lambda_d I_n)$ gives $(\prod \lambda_i)^N = \prod \lambda_i^{n w_i}$ as polynomials in $\lambda_i$, forcing $n w_i = N$ for all $i$. $\square$

---

## 2. Positive Regimes: Direct Polynomial-Time Charge Extraction

### 2.1 Balanced Even-Order Tensors ($d = 2m \ge 2$)

For $T \in (k^n)^{\otimes 2m}$, let $\mathrm{Flat}(T) \in \mathrm{Mat}_{n^m \times n^m}(k)$ be the balanced matricization grouping modes $\{1, \dots, m\}$ as rows and $\{m+1, \dots, 2m\}$ as columns.

#### Theorem 2.1 (Even-Order Polynomial-Time Charge Extraction)
1. For every $(A_1, \dots, A_{2m}) \in \mathrm{GL}_n(k)^{2m}$,
   $$\det \mathrm{Flat}\big((A_1, \dots, A_{2m}) \cdot T\big) = \left(\prod_{i=1}^{2m} \det(A_i)\right)^{n^{m-1}} \det \mathrm{Flat}(T).$$
2. $\det \mathrm{Flat}(T)$ is computable in $O(n^{m\omega})$ field operations, which is $O(N^{\omega/2})$ in the dense input size $N = n^{2m}$.
3. For $T \sim \mathrm{Unif}((k^n)^{\otimes 2m})$, $\det \mathrm{Flat}(T) \ne 0$ with probability $\prod_{j=1}^{n^m} (1 - q^{-j}) \ge 1 - (q - 1)^{-1}$ (for $q > 2$).
4. Whenever $\gcd(n, q - 1) = 1$, we have both $g = 1$ (trivial Kummer group) and $\gcd(n^{m-1}, q - 1) = 1$. Thus for strongly rigid $T$ with $\det \mathrm{Flat}(T) \ne 0$ and promised $T' = A \cdot T$:
   - $\pi(A) = \big(\det \mathrm{Flat}(T') / \det \mathrm{Flat}(T)\big)^{(n^{m-1})^{-1} \bmod (q-1)}$ is extracted in deterministic polynomial time without solving $\mathrm{TI}_{\mathrm{GL}}$;
   - $T \cong_{\mathrm{SL}} T' \iff \big(T \cong_{\mathrm{GL}} T' \;\wedge\; \det \mathrm{Flat}(T') = \det \mathrm{Flat}(T)\big)$.

**Proof.** $\mathrm{Flat}(A \cdot T) = (A_1 \otimes \dots \otimes A_m)\, \mathrm{Flat}(T)\, (A_{m+1} \otimes \dots \otimes A_{2m})^T$. Since $\det(A_1 \otimes \dots \otimes A_m) = \prod_{i=1}^m (\det A_i)^{n^{m-1}}$, the determinant identity follows immediately. Uniformity of $T$ makes $\mathrm{Flat}(T)$ a uniform random $n^m \times n^m$ matrix over $\mathbb{F}_q$. $\square$

---

### 2.2 Rectangular $n \times n \times m$ Tensors and the Smoothness Boundary $m \le 4$ vs. $m \ge 5$

Represent $T \in k^n \otimes k^n \otimes k^m$ as an $m$-tuple of $n \times n$ matrices $(M_1, \dots, M_m)$. Under $(A_1, A_2, A_3) \in \mathrm{GL}_n(k) \times \mathrm{GL}_n(k) \times \mathrm{GL}_m(k)$, the slices transform as $M'_k = \sum_{j=1}^m (A_3)_{k,j}\, A_1 M_j A_2^T$. Define the homogeneous **determinantal form** of degree $n$ in $m$ variables:
$$F_T(x_1, \dots, x_m) := \det\!\left(\sum_{k=1}^m x_k M_k\right) \in k[x_1, \dots, x_m]_n.$$
It satisfies the exact covariance law
$$F_{T'}(x) = \det(A_1)\det(A_2)\, F_T(A_3^T x).$$
Let $g_m := \gcd(n, m)$. The unique primitive $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m$-character vanishing on the scalar torus $\{(\lambda_1 I_n, \lambda_2 I_n, \lambda_3 I_m) : \lambda_1 \lambda_2 \lambda_3 = 1\}$ is
$$\chi_{\mathrm{prim}}(A_1, A_2, A_3) := \big(\det A_1 \det A_2\big)^{m / g_m} \cdot (\det A_3)^{n / g_m}.$$

#### Theorem 2.2 (Macaulay Resultant Charge Extraction and the $m \le 4$ Smoothness Boundary)
Assume $\mathrm{char}(k) \nmid n$. Let $\nabla F_T = (\partial_{x_1} F_T, \dots, \partial_{x_m} F_T)$ be the gradient of $F_T$, consisting of $m$ homogeneous forms of degree $n - 1$ in $m$ variables, and let $\mathrm{Res}(\nabla F_T)$ be their Macaulay resultant.
1. **Exact Transformation Law:** For every $(A_1, A_2, A_3) \in \mathrm{GL}_n(k) \times \mathrm{GL}_n(k) \times \mathrm{GL}_m(k)$,
   $$\mathrm{Res}(\nabla F_{T'}) = \Big(\big(\det A_1 \det A_2\big)^m \cdot (\det A_3)^n\Big)^{(n-1)^{m-1}} \mathrm{Res}(\nabla F_T) = \chi_{\mathrm{prim}}(A_1, A_2, A_3)^{g_m (n-1)^{m-1}} \mathrm{Res}(\nabla F_T).$$
2. **Polynomial-Time Computability for Fixed $m$:** $F_T$ has $\binom{n + m - 1}{m - 1} = O_m(n^{m-1})$ coefficients, and the Macaulay matrix for $\nabla F_T$ has degree $D = m(n - 2) + 1$ and size $N_{\mathrm{Mac}} = \binom{m(n-2) + m}{m - 1} = O_m(n^{m-1})$. Thus $\mathrm{Res}(\nabla F_T)$ is computable in deterministic $O_m(n^{(m-1)\omega})$ time.
3. **Sharp Geometric Smoothness Boundary ($m \le 4$ vs. $m \ge 5$):**
   - For **$m \in \{2, 3, 4\}$**, the determinantal hypersurface $\{F_T = 0\} \subset \mathbb{P}^{m-1}$ is smooth on a nonempty Zariski-open subset of $k^n \otimes k^n \otimes k^m$, so $\mathrm{Res}(\nabla F_T) \ne 0$ generically (probability $1 - O_{n,m}(1/q)$).
   - For **$m \ge 5$ and $n \ge 2$**, $\mathrm{Res}(\nabla F_T) \equiv 0$ **identically** on all $n \times n \times m$ tensors.
4. **Hessian Resultant Companion for $m = 3$ ($n \ge 4$):** For $n \times n \times 3$, let $H_{F_T} = \det(\partial_{x_i}\partial_{x_j} F_T)$ be the Hessian ternary form of degree $3(n - 2)$. Then $H_{F_{T'}}(x) = c^3 (\det A_3)^2 H_{F_T}(A_3^T x)$ (where $c = \det A_1 \det A_2$), and its Macaulay resultant $\mathrm{Res}(\nabla H_{F_T})$ is computable in $O(n^{2\omega})$ time and satisfies
   $$\mathrm{Res}(\nabla H_{F_{T'}}) = \chi_{\mathrm{prim}}(A_1, A_2, A_3)^{3 g_3 (3n - 7)^2} \mathrm{Res}(\nabla H_{F_T}).$$
   Since $3(n - 1) - (3n - 7) = 4$, we have $\gcd((n-1)^2, 3(3n-7)^2) \mid 16$ (and divides $4$ whenever $n$ is even), allowing recovery of $\chi_{\mathrm{prim}}(A_1, A_2, A_3)$ up to small $2$-power and $g_3$-power roots without solving $\mathrm{TI}_{\mathrm{GL}}$.

**Proof.**
(1) Write $c = \det A_1 \det A_2$ and $B = A_3^T$, so $F_{T'}(x) = c F_T(Bx)$ and $\nabla F_{T'}(x) = c B^T (\nabla F_T)(Bx)$. The multivariate resultant of $m$ forms of degree $d = n - 1$ in $m$ variables is homogeneous of degree $d^{m-1}$ in each form, transforms by $(\det M)^{d^{m-1}}$ under linear mixing $P \mapsto M P$, and transforms by $(\det B)^{d^m}$ under coordinate substitution $x \mapsto B x$. Applying $M = c B^T$ (with $\det M = c^m \det B$) gives total factor
$$(c^m \det B)^{d^{m-1}} \cdot (\det B)^{d^m} = c^{m d^{m-1}} (\det B)^{(d + 1) d^{m-1}} = \big(c^m (\det B)^n\big)^{(n-1)^{m-1}}.$$
(3) In $\mathrm{Mat}_{n \times n}(\overline{k})$, the determinantal variety $D_{n-2}$ of matrices of rank $\le n - 2$ has codimension $(n - (n - 2))^2 = 4$. For $m \le 4$, a generic $(m - 1)$-plane $\mathbb{P}^{m-1} \subset \mathbb{P}(\mathrm{Mat}_{n \times n})$ is disjoint from $\mathbb{P}(D_{n-2})$ and meets the smooth locus $\mathbb{P}(D_{n-1} \setminus D_{n-2})$ transversely (by Bertini's theorem), so $\{F_T = 0\}$ is smooth and $\mathrm{Res}(\nabla F_T) \ne 0$. Conversely, for $m \ge 5$ and $n \ge 2$, $\dim \mathbb{P}^{m-1} = m - 1 \ge 4 = \mathrm{codim}\, \mathbb{P}(D_{n-2})$, so every $(m - 1)$-plane meets $\mathbb{P}(D_{n-2})$ in projective dimension $\ge m - 5 \ge 0$. At any rank-$\le n-2$ point, all $(n - 1) \times (n - 1)$ minors vanish, hence $\nabla F_T = 0$, forcing $\mathrm{Res}(\nabla F_T) = 0$ identically.
(4) Applying (1) to the degree-$3(n-2)$ form $H_{F_T}$ with scalar factor $\tilde{c} = c^3 (\det B)^2$ yields
$$\tilde{c}^{3(3n-7)^2} (\det B)^{3(n-2)(3n-7)^2} = c^{9(3n-7)^2} (\det B)^{(6 + 3n - 6)(3n-7)^2} = \big(c^3 (\det B)^n\big)^{3(3n-7)^2}. \qquad \square$$

**Remark (Balanced Cubes $n = 3, 4$ vs. $n \ge 5$).** Setting $m = n$ in Theorem 2.2 explains why balanced $3 \times 3 \times 3$ and $4 \times 4 \times 4$ cubes admit direct polynomial-size determinantal-hypersurface invariants ($\mathrm{Res}(\nabla F_T)$ of weights $12$ and $108$, respectively), whereas for **all balanced $n \times n \times n$ cubes with $n \ge 5$**, the determinantal hypersurface is identically singular and $\mathrm{Res}(\nabla F_T) \equiv 0$.

---

### 2.3 Rectangular $n \times a \times m$ Tensors in Constant-Grade Koszul Regimes

For $T \in V_1 \otimes V_2 \otimes V_3$ of shape $n \times a \times m$ and any $1 \le k \le n - 1$, consider the $k$-th Koszul flattening
$$L_T^{(k)}: \bigwedge^k V_1 \otimes V_3^* \longrightarrow \bigwedge^{k+1} V_1 \otimes V_2, \qquad \omega \otimes \alpha \longmapsto \sum_{i,j,l} T_{ijl}\, \alpha(e_l)\, (e_i \wedge \omega) \otimes e_j.$$

#### Proposition 2.3 (Exact Transformation of Square Koszul Flattenings)
Suppose $\binom{n}{k} m = \binom{n}{k+1} a$, equivalently $m/a = (n - k)/(k + 1)$. Then $L_T^{(k)}$ is a square matrix of size $M = \binom{n}{k} m$, and for every $(A_1, A_2, A_3) \in \mathrm{GL}_n \times \mathrm{GL}_a \times \mathrm{GL}_m$:
$$\det L_{(A_1, A_2, A_3) \cdot T}^{(k)} = (\det A_1)^{e_1} (\det A_2)^{e_2} (\det A_3)^{e_3} \det L_T^{(k)},$$
where
$$e_1 = \frac{1}{n}\binom{n}{k} m = \frac{1}{n}\binom{n}{k+1} a, \qquad e_2 = \binom{n}{k+1}, \qquad e_3 = \binom{n}{k}.$$
In particular, $n e_1 = a e_2 = m e_3 = M$. For any fixed constant $k = O(1)$, $M = O(n^k m)$ is polynomial in the input size, so $\det L_T^{(k)}$ is a polynomial-time $\mathrm{SL}$-invariant (and is generically nonzero whenever $T$ is concise, e.g. $a m \ge n$ and $a \ge 2$). By contrast, for balanced cubes ($a = m = n$, $n$ odd), squareness forces $k = (n - 1)/2$ and $M = n \binom{n}{(n-1)/2} = \Theta(2^n \sqrt{n})$, which is exponential.

**Proof.** $L_{T'}^{(k)} = (\bigwedge^{k+1} A_1 \otimes A_2)\, L_T^{(k)}\, (\bigwedge^k A_1^{-1} \otimes A_3^T)$. Using $\det(\bigwedge^r A_1) = (\det A_1)^{\binom{n-1}{r-1}}$ and $\binom{n-1}{k} a - \binom{n-1}{k-1} m = \frac{k+1}{n}\binom{n}{k+1} a - \frac{k}{n}\binom{n}{k} m = \frac{1}{n}\binom{n}{k} m$ gives $e_1, e_2, e_3$. $\square$

---

## 3. Structural Barriers for Balanced Odd-Order Cubes ($d = 2m + 1 \ge 3$)

We now prove three complementary barriers showing why direct polynomial-time charge extraction breaks down for **every** balanced odd order $d = 2m + 1 \ge 3$.

### 3.1 Minimum Degree Lower Bound for $\mathrm{SL}_n^{2m+1}$-Invariants

#### Theorem 3.1 (Kronecker Transpose Lower Bound for All Odd Orders)
Over a field $k$ of characteristic $0$, let $d = 2m + 1 \ge 3$ be odd and let $w \ge 1$. If $\mathrm{Sym}^{nw}((k^n)^{\otimes (2m+1)})^{\mathrm{SL}_n^{2m+1}} \ne 0$, then
$$w \ge \lceil n^{1/(2m)} \rceil, \qquad \text{so } \deg = n w \ge n^{1 + 1/(2m)}.$$
In particular, for $d = 3$, every nonzero $\mathrm{SL}_n^3$-invariant has weight $w \ge \lceil \sqrt{n} \rceil$ and degree $\ge n^{3/2}$.

**Proof.** By Schur–Weyl duality, $\dim \mathrm{Sym}^{nw}((k^n)^{\otimes d})^{\mathrm{SL}_n^d} = g_d(w^n, \dots, w^n)$, the $d$-way Kronecker coefficient of $d$ copies of the $n \times w$ rectangle $(w^n) \vdash nw$. Since tensoring with the sign representation of $S_{nw}$ transposes a partition and $\mathrm{sgn}^{\otimes 2m} = \mathrm{triv}$ for even $2m$, transposing the first $2m$ partitions preserves the Kronecker coefficient:
$$g_{2m+1}(\underbrace{w^n, \dots, w^n}_{2m+1}) = g_{2m+1}(\underbrace{n^w, \dots, n^w}_{2m},\, w^n) = \dim \mathrm{Hom}_{\mathrm{GL}_w^{2m}}\!\Big(\mathbb{S}_{(w^n)}\big((k^w)^{\otimes 2m}\big),\; \bigotimes_{i=1}^{2m} (\det_{\mathrm{GL}_w})^{\otimes n}\Big).$$
The Schur functor $\mathbb{S}_{(w^n)}(U)$ vanishes whenever $\dim U < n$ (the number of rows of $(w^n)$). Taking $U = (k^w)^{\otimes 2m}$ of dimension $w^{2m}$, nonvanishing requires $w^{2m} \ge n$, i.e. $w \ge \lceil n^{1/(2m)} \rceil$. $\square$

*(Numerical confirmation for $d = 3$: $g_3(w^n, w^n, w^n)$ for $n = 2, 3, 4$ first becomes nonzero at $w = 2 = \lceil \sqrt{n} \rceil$; at $n = 5$, $g_3(2^5, 2^5, 2^5) = 0$ and the minimum weight jumps to $w = 3 = \lceil \sqrt{5} \rceil$.)*

---

### 3.2 Generalized Sharp Defect Threshold for Equivariant Matrices on Odd-Order Cubes

We generalize the sharp defect threshold of bounded-degree equivariant matrices on 3-cubes to **all odd orders $d = 2m + 1 \ge 3$**.

Let $k = \mathbb{F}_q$, $d = 2m + 1 \ge 3$ odd, $V_1, \dots, V_d \cong k^n$, $A = \bigotimes_{i=1}^d V_i$, and $G = \prod_{i=1}^d \mathrm{GL}(V_i)$. A **letter** is $V_i$ or $V_i^*$ ($1 \le i \le d$); a **word** is a tensor product of exterior powers of letters, with **length** equal to the sum of exterior exponents. Let $P, Q$ be arbitrary finite direct sums and equivariant direct summands of words of length at most $h$.

#### Theorem 3.2 (Generalized Sharp Defect Threshold for Odd-Order Cubes)
Let $F: A \to \mathrm{Hom}(P, Q)$ be a $G$-equivariant map on $\mathbb{F}_q$-points whose entries have reduced polynomial degree at most $D$. Assume $h \ge m + 1$,
$$n \ge \max\!\left(2h,\; \frac{2^{m+3} h^{2m+2}}{(m+1)!},\; 4 h^2,\; 2^{m+4} (m + 2)!\right), \qquad D + 2h < (n - 2h)(q - 1).$$
If both defects $\dim \ker F(T_0)$ and $\dim \mathrm{coker}\, F(T_0)$ are **strictly below $n^{m+1} - n^m$** at even a single tensor $T_0 \in A$, then:
1. $\mathrm{rank}\, F(T)$ is **constant** on all of $A$ (and over $\overline{k}$).
2. After adjoining the identity of a fixed representation, equivariant polynomial changes of basis with polynomial inverses carry $F(T)$ to the stabilized $F(0)$.
3. In particular, if $P$ and $Q$ have equal dimension, $\det F(T)$ is **constant** on $A$; and if $F(T_0)$ is invertible at one tensor, $F(T)$ is invertible everywhere with a **polynomial** equivariant inverse.
4. **Exact Sharpness:** For every odd $d = 2m + 1 \ge 3$ and every $n \ge 2$, the threshold $n^{m+1} - n^m$ is **exact**, attained by the direct sum of the balanced flattening
   $$M_T: V_1^* \otimes \dots \otimes V_m^* \longrightarrow V_{m+1} \otimes \dots \otimes V_{2m+1}$$
   and its transpose $M_T^T$, which vanishes at $0$ and has both defects equal to $(n^{m+1} + n^m) - 2n^m = n^{m+1} - n^m$ on every full-rank flattening.
5. **Determinant Twists:** Allowing arbitrary tensoring of individual words with powers of the $d$ determinant characters preserves all conclusions under the stronger degree bound $D + 2h < n - 2h$.

**Proof.**
*Step 1 (Finite-field equivariance forces ordinary diagrams).* By the exact $\mathrm{GL}_b(k)$ degree bound (every nonconstant $\mathrm{GL}_b(k)$-invariant function on $b \times M$ matrices has reduced degree $\ge b(q - 1)$), fixing independent covectors in each of the $d$ modes and applying the unused-coordinate subgroup in each mode successively eliminates all unused rows whenever $D + 2h < (n - 2h)(q - 1)$. By multilinearity and uniqueness of reduced polynomials, $F(T)$ is a linear combination of ordinary diagrams built from:
- **wires** pairing one primal and one dual slot of the same mode (through wires, caps on two source slots, cups on two target slots), and
- **copies of $T$**, each consuming $r$ dual slots of distinct modes from the source and producing $d - r$ primal slots of the complementary modes in the target.

*Step 2 (Odd-order slot-counting lemma).* Consider any diagram from a source word of maximum length $j$ to a target word of length $\le j$. Each through wire has net (output $-$ input) $= 0$; each cup has net $+2$; each copy of $T$ with $r$ incoming source slots and $d - r$ outgoing target slots has net
$$(d - r) - r = 2m + 1 - 2r.$$
If $r \le m$, then $2m + 1 - 2r \ge +1 > 0$. Since total output length $\le j =$ total input length, any non-through diagram MUST contain either:
- a **cap** (2 opposite source slots of the same mode), or
- a **copy of $T$** consuming **$r \ge m + 1$** source dual slots of distinct modes.

*Step 3 (Common kernel for $j \ge m + 2$).* Fix $T_0$ and a type $\tau$ of maximum length $j \in [m + 2, h]$. On the span of strictly increasing $j$-tuples of basis indices (dimension $\binom{n}{j}$), impose:
- all applicable cap contractions (each of rank $\le \binom{n}{j - 2}$), and
- all applicable $(m + 1)$-slot $T_0$-contractions into the complementary $m$ modes of $T_0$ (each of rank $\le n^m \binom{n}{j - m - 1}$).
Every non-through diagram from $\tau$ to length $\le j$ vanishes on the common kernel $U$, whose dimension satisfies
$$\dim U \ge \binom{n}{j} - \binom{j}{2}\binom{n}{j - 2} - \binom{j}{m + 1} n^m \binom{n}{j - m - 1}.$$
Under the assumed lower bound on $n$, we have $n - h \ge n/2$, whence:
$$\frac{\binom{j}{2}\binom{n}{j-2}}{\binom{n}{j}} \le \frac{2h^4}{n^2} \le \frac{1}{8}, \qquad \frac{\binom{j}{m+1} n^m \binom{n}{j-m-1}}{\binom{n}{j}} \le \frac{2^{m+1} h^{2m+2}}{(m+1)!\, n} \le \frac{1}{4},$$
and therefore
$$\dim U \ge \frac{5}{8}\binom{n}{j} \ge \frac{5}{8}\binom{n}{m+2} \ge \frac{5}{8}\frac{(n/2)^{m+2}}{(m+2)!} \ge \frac{5}{2} n^{m+1} > n^{m+1} - n^m.$$
Tensoring any nonzero kernel vector of the leading through-map with $U$ embeds a subspace of dimension $\ge \dim U > n^{m+1} - n^m$ into $\ker F(T_0)$ (and dually for $\mathrm{coker}\, F(T_0)$ via the transpose). Thus the leading through-map on every length-$j$ type is an isomorphism. By the standard weight-raising nilpotency argument (central scalar $(tI, \dots, tI)$ raises weight by $d \cdot \deg_T > 0$, so $I_L + N(T)$ has a polynomial equivariant inverse) and stabilization by shorter words, we eliminate all length-$j$ words inductively down to $j = m + 1$.

*Step 4 (Exact analysis at length $j = m + 1$ and termination).* Between words $W, W'$ of lengths $\le m + 1$, a copy of $T$ attaches to $r \le m + 1$ slots of $W$ and $d - r \le m + 1$ slots of $W'$. Since $r + (d - r) = 2m + 1$, necessarily $\{r, d - r\} = \{m, m + 1\}$:
- If $r = m + 1$, then $W$ is a **pure $(m+1)$-dual type** $V_{i_1}^* \otimes \dots \otimes V_{i_{m+1}}^*$ ($i_1 < \dots < i_{m+1}$);
- If $d - r = m + 1$, then $W'$ is a **pure $(m+1)$-primal type** $V_{i_1} \otimes \dots \otimes V_{i_{m+1}}$ ($i_1 < \dots < i_{m+1}$).

Crucially, every pure $(m+1)$-dual or pure $(m+1)$-primal type has **all $m + 1$ letters distinct** (no exterior blocks of size $\ge 2$, trivial label group $\Pi$), so ALL ordered $(m+1)$-tuples of indices give a basis of dimension $n^{m+1}$. On a pure $(m+1)$-dual type, there is no cap and only the single $(m+1)$-slot contraction against $T_0$ into the complementary $m$ modes (rank $\le n^m$), giving a common kernel $U$ of dimension at least $n^{m+1} - n^m$ (and in the backward direction, no $T$-diagram enters, so $U^*$ has dimension $n^{m+1}$). Dually for pure $(m+1)$-primal types. Since both defects at $T_0$ are strictly below $n^{m+1} - n^m$, the leading through-maps on all pure $(m+1)$-dual and pure $(m+1)$-primal types are isomorphisms and are eliminated by the same stabilization and Schur-complement step.

After eliminating all pure $(m+1)$-dual and pure $(m+1)$-primal types, **no copy of $T$ can fit anywhere** between the remaining words (every remaining word of length $m + 1$ has neither $m + 1$ distinct duals nor $m + 1$ distinct primals, and no two words of lengths $\le m$ have total length $\ge 2m + 1$). Hence the remaining matrix is identically constant ($T$-independent). $\square$

---

### 3.3 Generalized Finite-Group Rank Obstruction on Odd-Order Cubes

We also extend the arbitrary-representation rank obstruction to **all odd orders $d = 2m + 1 \ge 3$**.

#### Theorem 3.3 (Generalized CubeEscape Barrier for All Odd Orders)
Fix $q > 2$, odd $d = 2m + 1 \ge 3$, and $h \ge 1$. Let $D, F$ be **arbitrary representations of the finite group** $G = \mathrm{GL}_n(\mathbb{F}_q)^d$ over $\mathbb{F}_q$ of dimensions at most $n^h$. Let $L: (\mathbb{F}_q^n)^{\otimes d} \to \mathrm{Hom}(D, F)$ be $G$-equivariant of reduced degree at most $\Delta = O_{q,h,d}(1)$. Then for all $n$ sufficiently large and every $T \in (\mathbb{F}_q^n)^{\otimes d}$,
$$\mathrm{rank}\big(L(T) - L(0)\big) \;\le\; C_{q, h, d} \cdot \frac{\dim D + \dim F}{n}.$$
Consequently, for any finite equivariant complex $(D_\bullet, L_\bullet(T))$ with $L_j(0) = 0$ and $\dim D_j \le n^h$,
$$\sum_j \dim H_j(T) \;\ge\; \left(1 - \frac{4 C_{q, h, d}}{n}\right) \sum_j \dim D_j.$$

**Proof Sketch (Odd-Order Slot-Counting Generalization).**
Replace $L$ by $L - L(0)$. Restricting to the diagonal tori in each of the $d$ modes decomposes $M \in \{D, F^*\}$ into simultaneous weight spaces $M_\alpha$. Since $\dim M \le n^h$, every occurring weight in each mode has a majority exponent with support size $\le h$. The single-mode codimension-filtering steps (removing supports touching $6h + 6$ reserved coordinates, enforcing invariance under the normalized $\mathrm{SL}$ on inactive coordinates, and performing the three-coordinate local projection) operate **one mode at a time** with the other $d - 1$ modes as spectators; repeating across all $d$ modes incurs total codimension $O_{q, h, d}(\dim M / n)$.

On the surviving test spaces, $L(T) - L(0)$ decomposes into $O_{q,h,d}(1)$ pattern-pair terms. A pattern in $D$ with $a$ active slots and reference dimension $m_D$ satisfies $m_D n^a = O_{h,d}(\dim D)$ (up to $(h!)^d$ permutations), and similarly $m_F n^b = O_{h,d}(\dim F)$. Each surviving term uses $s$ cross-side matched pairs (each an $n \times n$ identity of rank $n$) and $t \ge 1$ copies of entrywise Frobenius powers of $T$, each consuming $d = 2m + 1$ active slots split across the two sides:
$$a + b = 2s + (2m + 1)t.$$
Any bipartition of the $d = 2m + 1$ modes of a single copy of $T$ into $r$ and $d - r$ modes has flattening rank at most $n^{\min(r, 2m+1-r)} \le n^m$. Therefore the Kronecker product for this term has rank at most $\min(m_D, m_F) \cdot n^{s + mt}$. Since $a + b = 2s + (2m + 1)t$, we have
$$\max(a, b) \ge \left\lceil \frac{a + b}{2} \right\rceil = s + mt + \left\lceil \frac{t}{2} \right\rceil \ge s + mt + 1 \qquad (\forall\, t \ge 1),$$
whence $s + mt \le \max(a, b) - 1$ and
$$\min(m_D, m_F)\, n^{s + mt} \;\le\; \min(m_D, m_F)\, n^{\max(a, b) - 1} \;=\; O_{h, d}\!\left(\frac{\dim D + \dim F}{n}\right).$$
Summing over the $O_{q, h, d}(1)$ terms and restoring the discarded $O_{q,h,d}((\dim D + \dim F)/n)$ codimension completes the proof. $\square$

**Why Even Orders Escape:** For even $d = 2m$, the balanced bipartition $r = m$ gives flattening rank $n^m$ while $a + b = 2s + 2mt$ yields $\max(a, b) = s + mt$ with **zero gap** — attained by the invertible square flattening $\mathrm{Flat}(T)$ of Theorem 2.1.

---

## 4. Worst-Case vs. Average-Case $\mathrm{TI}_{\mathrm{SL}}$ Separation and Reductions

### 4.1 Average-Case Charge Equivalence and Coset-Rerandomization Reduction

Let $\mathcal{D}_{n,d,q} = \mathrm{Unif}((\mathbb{F}_q^n)^{\otimes d})$. Define the **Average-Case Relative Charge Decision Problem** $\mathrm{RelCharge}_{n,d,q}$: given $(T, T')$ with $T \sim \mathcal{D}_{n,d,q}$ and $T' = A \cdot T$ for $A \sim \mathrm{Unif}(\mathrm{GL}_n(\mathbb{F}_q)^d)$, decide whether $A \in \mathrm{SL}_n(\mathbb{F}_q)^d \cdot \mathrm{Scalar}_d(q)$.

#### Theorem 4.1 (Average-Case Structural Reductions Across Orders $d \ge 3$)
Let $g = \gcd(n, q - 1)$ and assume $n \ge 6$ (so a uniform $T \sim \mathcal{D}_{n,d,q}$ is strongly rigid with probability $1 - O_{n,d}(1/q)$).
1. **Exact Decomposition:** On the strongly rigid core,
   $$\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{SL}} \;\equiv_T^p\; \mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{GL}} \;+\; \mathrm{RelCharge}_{n,d,q}.$$
2. **Average-Case $\mathrm{TI}_{\mathrm{GL}} \le_T^p \mathrm{TI}_{\mathrm{SL}}$ for Polynomial Field Size:** If $q = \mathrm{poly}(n)$ and $d = O(1)$, then $\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{GL}}$ reduces in randomized polynomial time to $\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{SL}}$ via $(q - 1) g^{d-1}$ **non-adaptive** queries that preserve the exact target distributions:
   - Fix a complete set $\mathcal{R}$ of $(q - 1) g^{d-1}$ diagonal representatives for $(k^\times)^d / S_{n,d}(q)$ (specifically $D_{c, u_2, \dots, u_d} = (\mathrm{diag}(c, 1, \dots, 1), \mathrm{diag}(u_2, 1, \dots, 1), \dots, \mathrm{diag}(u_d, 1, \dots, 1))$ with $c \in k^\times$ and $u_i \in k^\times / (k^\times)^g$).
   - For each $R \in \mathcal{R}$, sample independent $S \sim \mathrm{Unif}(\mathrm{SL}_n(k)^d)$ and query $\mathcal{O}_{\mathrm{SL}}(T,\, S R T')$. Accept iff at least one query accepts.
   - If $T' \sim \mathcal{D}_{n,d,q}$ is independent of $T$, every $S R T'$ is uniform and independent of $T$. If $T' = A \cdot T$ with $A \sim \mathrm{Unif}(G)$ and $T$ is strongly rigid, then for **exactly one** $R \in \mathcal{R}$ we have $R A \in \mathrm{SL}_n(k)^d \cdot \mathrm{Scalar}_d(q)$, so $S R T' \sim \mathrm{Unif}(\mathrm{SL}_n(k)^d) \cdot T$.
3. **Search-to-Decision Asymmetry:**
   - **Search-$\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{GL}}$** solves $\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{SL}}$ and extracts the exact charge in $O(d n^\omega)$ time for **all** $n, d, q$ (including $\gcd(n, q-1) > 1$ and exponentially large $q$).
   - **Decision-$\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{GL}}$** solves $\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{SL}}$ iff $\mathrm{RelCharge}_{n,d,q} \in \mathrm{BPP}^{\mathrm{Avg}\text{-}d\text{-}\mathrm{TI}_{\mathrm{GL}}}$.

### 4.2 Structural Comparison: Worst-Case vs. Average-Case $\mathrm{TI}_{\mathrm{SL}}$

| Regime | $\mathrm{SL}$-Nullcone Status | Geometric Charge $\pi(A)$ | Kummer Charge $(\mathbb{Z}/g\mathbb{Z})^{d-1}$ | Complexity of $\mathrm{RelCharge}$ |
| :--- | :--- | :--- | :--- | :--- |
| **Worst-case $3$-cubes** | Hard instances lie **inside** the $\mathrm{SL}_n^3$-nullcone (all invariants $= 0$) | Algebraically invisible to all polynomial invariants | Algebraically invisible to all polynomial invariants | Open (equivalent to unrestricted $\mathrm{TI}_{\mathrm{SL}} \le \mathrm{TI}_{\mathrm{GL}}$) |
| **Average-case even $d = 2m$, $g = 1$** | Outside nullcone w.p. $1 - O(q^{-1})$ | Extracted directly by $\det(\mathrm{Flat}(T))$ | Trivial ($g = 1$) | **In $\mathrm{P}$** ($O(n^{m\omega})$); $\mathrm{Avg}\text{-}\mathrm{TI}_{\mathrm{SL}} \equiv_m^p \mathrm{Avg}\text{-}\mathrm{TI}_{\mathrm{GL}}$ |
| **Average-case $n \times n \times m$, $m \in \{2,3,4\}$** | Smooth $\{F_T = 0\}$ w.p. $1 - O(q^{-1})$ | Extracted up to small roots by $\mathrm{Res}(\nabla F_T)$ (+ Hessian for $m=3$) | Depends on $\gcd(n, m, q-1)$ | **In $\mathrm{P}$** ($O_m(n^{(m-1)\omega})$) for coprime exponents |
| **Average-case odd $d = 2m+1$, $g = 1$** | Outside nullcone w.p. $1 - O(q^{-1})$ | Algebraically determined by coprime-weight invariants ($d=3, n \ge 3$) | Trivial ($g = 1$) | **Computational barrier:** degree $\ge n^{1+1/(2m)}$; Crossing ($n^{m+1}-n^m$) & CubeEscape ($O(1/n)$) block bounded-degree equivariants |
| **Average-case odd $d = 2m+1$, $g > 1$** | Outside nullcone w.p. $1 - O(q^{-1})$ | Algebraically determined | **Algebraically invisible** to all polynomial $\mathrm{SL}_n^d$-invariants | Both computational and algebraic obstructions |

---

## 5. Summary of Numerical Verification Checks (Over $\mathbb{F}_q$)

All key algebraic identities and bounds were verified in Python over finite fields:
1. **Exact Quotient Index (Theorem 1.1):** Direct enumeration of $S_{n,d}(q)$ confirmed $|(\mathbb{F}_q^\times)^d / S_{n,d}(q)| = (q - 1) \gcd(n, q - 1)^{d-1}$ across all $48$ triples $(q, n, d) \in \{7, 13, 17, 19\} \times \{2, 3, 4, 6\} \times \{2, 3, 4\}$.
2. **Even-Order Flattening Charge (Theorem 2.1):** Verified $\det \mathrm{Flat}(T') / \det \mathrm{Flat}(T) = \pi(A)^n$ on random $3 \times 3 \times 3 \times 3$ tensors over $\mathbb{F}_{10007}$.
3. **Macaulay Resultant Law & $m \le 4$ vs. $m \ge 5$ Boundary (Theorem 2.2):** Verified $\mathrm{Res}(\nabla F_{T'}) / \mathrm{Res}(\nabla F_T) = ((\det A_1 \det A_2)^m (\det A_3)^n)^{(n-1)^{m-1}}$ over $\mathbb{F}_{10007}$ for $(n, m) \in \{(3,2), (4,2), (2,3), (3,3), (4,3), (2,4)\}$, confirmed $\mathrm{Res}(\nabla F_T) = 0$ at $(n, m) = (2, 5)$, and verified the Hessian resultant law $\mathrm{Res}(\nabla H_{F_{T'}})/\mathrm{Res}(\nabla H_{F_T}) = \chi_{\mathrm{prim}}^{3(3n-7)^2}$ on random $4 \times 4 \times 3$ tensors over $\mathbb{F}_{10007}$.
4. **Rectangular Koszul Flattenings (Proposition 2.3):** Verified $\det L_{T'}^{(k)} / \det L_T^{(k)} = (\det A_1)^{e_1}(\det A_2)^{e_2}(\det A_3)^{e_3}$ over $\mathbb{F}_{10007}$ for concise triples $(n, a, m, k) \in \{(5, 2, 4, 1), (5, 3, 3, 2), (6, 3, 4, 2)\}$.
5. **Kronecker Minimum Weight Bound (Theorem 3.1):** Computed $g_3(w^n, w^n, w^n)$ via Murnaghan–Nakayama for $n \in \{2, 3, 4, 5\}$, confirming $g_3(2^5, 2^5, 2^5) = 0$ and exact tightness of $w \ge \lceil \sqrt{n} \rceil$.
6. **Generalized Crossing Bounds & Sharpness (Theorem 3.2):** Verified the explicit $n$-threshold guarantees $\dim U \ge n^{m+1} - n^m$ for all $d \in \{3, 5, 7\}$ and $j \in [m+2, h]$, and verified the $d = 5$ ($m = 2$) direct-sum flattening achieves exact defect $n^3 - n^2$ for $n = 2$ (size $12 \times 12$, defect $4$) and $n = 3$ (size $36 \times 36$, defect $18$) over $\mathbb{F}_{10007}$.

# Non-Algebraic Kummer Character Sums of Three-Tensors: Exact Moments, Uniform Nonvanishing, Complexity, and Sub-Exponential Bounds

## Abstract

For an $n \times n \times n$ tensor $T$ over a finite field $\mathbb{F}_q$ with $\gamma = \gcd(n, q-1) > 1$ and a nontrivial multiplicative character $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ (extended by $\chi(0) = 0$) satisfying $\chi^n = 1$, the finite-field character sum
$$
\Sigma_\chi(T) = \sum_{x \in \mathbb{F}_q^n} \chi(\det M_T(x))
$$
is an explicit non-algebraic $\mathrm{GL}_n(\mathbb{F}_q)^3$-semi-invariant that transforms by the Kummer character $\chi(\det g_2 \cdot \det g_3)$. We establish four main results for $\Sigma_\chi(T)$:

1. **Exact moments and a sharp $n=2$ vs. $n \ge 3$ nonvanishing dichotomy.** For a uniform random tensor $T \in \mathbb{F}_q^{n \times n \times n}$, we prove $\mathbb{E}[\Sigma_\chi(T)] = 0$, compute the exact second moment $\mathbb{E}[|\Sigma_\chi(T)|^2] = (q^n - 1)(q - 1)\rho_{n,q}$ (where $\rho_{n,q} = \prod_{i=1}^n (1 - q^{-i})$), and derive an **exact formula** for the fourth moment $\mathbb{E}[|\Sigma_\chi(T)|^4]$ via additive Fourier analysis on $\mathbb{F}_q^{n \times n}$ and the Kung–Stong cycle index for characteristic polynomials of random matrices over $\mathbb{F}_q$. Using Weil's Riemann Hypothesis for curves over $\mathbb{F}_q$, we prove that the kurtosis ratio satisfies
   $$
   \frac{\mathbb{E}[|\Sigma_\chi(T)|^4]}{\big(\mathbb{E}[|\Sigma_\chi(T)|^2]\big)^2} = 2 + \mathbf{1}_{\chi^2 = 1} + O\!\left(q^{-\min(n-1,\, \lceil n^2/2 \rceil/2 - 2)}\right) \quad \text{for all } n \ge 3,
   $$
   yielding an **unconditional uniform nonvanishing bound** $\Pr_T(\Sigma_\chi(T) \ne 0) \ge 0.32$ for every $n \ge 3$, every prime power $q$, and every nontrivial $\chi$ with $\chi^n = 1$ (asymptotically $\ge 1/3 - o(1)$ for quadratic $\chi$ and $\ge 1/2 - o(1)$ for $\operatorname{ord}(\chi) \ge 3$). In sharp contrast, for $n = 2$ (necessarily $\chi$ quadratic, $q$ odd), $\Pr_T(\Sigma_\chi(T) \ne 0) = \Theta(1/q) \to 0$.
2. **Exact complexity and ETH lower bounds.** For every fixed prime power $q \ge 3$ and every nontrivial character $\chi$ of order $d \mid (q-1)$ (with $d \mid n$), we give a direct diagonal-pencil reduction from counting proper $q$-colorings of graphs showing that computing $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard (and $\mathsf{GapP}$-complete under Turing reductions for $d = 2$), deciding whether $\Sigma_\chi(T) \ne 0$ is $\mathsf{NP}$-hard, and under the Exponential Time Hypothesis ($\mathrm{ETH}$) neither problem admits a $2^{o(n)}$-time algorithm.
3. **Relative-vs-absolute separation and cryptographic barrier.** On promised isomorphic rigid pairs $(T, g \cdot T)$ with $\Sigma_\chi(T) \ne 0$, the relative ratio $\mathrm{KUM}_\chi(T, T') = \Sigma_\chi(T')/\Sigma_\chi(T) = \chi(\det g_2 \det g_3)$ lies in $\mathsf{FP}^{\mathsf{NP}}$, so $\mathrm{KUM}_\chi$ is not $\mathsf{\#P}$-hard unless $\mathsf{PH} = \Delta_2^p$. Conversely, combining our unconditional nonvanishing bound $\Pr_T(\Sigma_\chi(T) \ne 0) \ge 0.32$ with the pseudorandom-action framework shows that any oracle-free polynomial-time algorithm computing $\Sigma_\chi$ (or $\mathrm{KUM}_\chi$) breaks $\mathrm{PRA}(2)$ (or $\mathrm{PRA}(1)$) with constant advantage $\ge 0.05$.
4. **Information-theoretic Monte Carlo barrier and sub-exponential upper bound.** Any estimator that reads the Kummer character $\chi(\det g_2 \det g_3)$ from $N$ i.i.d. uniform evaluations of $x \mapsto \chi(\det M_T(x))$ and $x \mapsto \chi(\det M_{T'}(x))$ requires $N = \Omega(q^{n-1}/(d-1))$ samples (proved unconditionally via KL divergence, Parseval on $\mathbb{Z}/d\mathbb{Z}$, and Pinsker's inequality). On the upper-bound side, direct projective evaluation of $\Sigma_\chi(T)$ runs in deterministic time $O(n^\omega q^{n-1}) = 2^{O(N^{1/3} \log q)}$ in the tensor input size $N = n^3$, providing an unconditional sub-exponential-in-$N$ Kummer-charge reader that succeeds on at least $32\%$ of all uniform $n \times n \times n$ tensors ($n \ge 3$) without a $\mathrm{TI}$ oracle.

All exact moment identities, Weil root bounds, transformation laws, empirical nonvanishing rates, and the $\#q\text{-COL}$ reduction are verified computationally across small parameters. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (whether $\mathrm{TI}_{\mathrm{SL}} \le_p \mathrm{TI}$) remains open.

---

## Summary of Results

| Result | Statement | Status |
|---|---|---|
| Prop. 1.1 (Projective reduction & 3-mode Kummer law) | $\Sigma_\chi^{(m)}(T) = (q-1)\widetilde{\Sigma}_\chi^{(m)}(T)$ transforms by $\chi(\prod_{j \ne m} \det g_j)$ for $m \in \{1,2,3\}$; all three modes vanish unless $\chi^n = 1$ | Proved; verified |
| Thm. 2.1 (Exact 1st & 2nd moments) | $\mathbb{E}[\widetilde{\Sigma}_\chi] = 0$, $\mathbb{E}[|\widetilde{\Sigma}_\chi|^2] = |P|\rho_{n,q}$, and $\mathbb{E}[|\Sigma_\chi|^2] = (q^n - 1)(q - 1)\rho_{n,q}$ | Proved; verified |
| Lem. 2.2 (Matrix Fourier transform of $\chi \circ \det$) | $\widehat{f}(A) = 0$ if $\operatorname{rank}(A) < n$, $\widehat{f}(A) = \overline{\chi(\det A)}\widehat{f}(I_n)$ for $A \in \mathrm{GL}_n$, and $|\widehat{f}(I_n)| = q^{-n^2/2}$ | Proved |
| Lem. 2.3 ($\mathrm{GL}_n$ trace sum) | $\sum_{M \in \mathrm{GL}_n(\mathbb{F}_q)} \psi(\operatorname{tr}(M)) = (-1)^n q^{\binom{n}{2}}$ for any nontrivial additive character $\psi$ | Proved; verified |
| Thm. 2.4 (Exact 4th moment & Kung–Stong formula) | Exact decomposition $\mathbb{E}[|\widetilde{\Sigma}_\chi|^4] = C_1 + C_{2a} + C_{2b} + C_{2c} + C_3$, where collinear 4-tuple correlations equal $E(\lambda) = \rho_{n,q}^2 [u^n] \prod_{j=1}^\infty L(u q^{-j}, \Phi)$ with $\deg L = 2$ and reciprocal roots $|\alpha_1|=|\alpha_2|=\sqrt{q}$ | Proved (using Kung–Stong & Weil RH); verified |
| Cor. 2.5 (Uniform nonvanishing for $n \ge 3$ vs. $n=2$) | For all $n \ge 3$ and valid $(q, \chi)$, $\Pr_T(\Sigma_\chi(T) \ne 0) \ge 0.32$ (asymptotically $\ge 1/3 - o(1)$ if $\chi^2=1$, $\ge 1/2 - o(1)$ if $\chi^2 \ne 1$). For $n=2$, $\Pr_T(\Sigma_\chi(T) \ne 0) = \Theta(1/q) \to 0$ | Proved; verified |
| Thm. 3.1 ($\mathsf{\#P}$-hardness, $\mathsf{NP}$-hardness of nonvanishing, & ETH) | For fixed $q \ge 3$ and $\operatorname{ord}(\chi) = d \mid (q-1)$, computing $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard ($\mathsf{GapP}$-complete under Turing reductions for $d=2$), deciding $\Sigma_\chi(T) \ne 0$ is $\mathsf{NP}$-hard, and both require $2^{\Omega(n)}$ time under ETH | Proved; verified |
| Prop. 3.2 (Relative vs. absolute separation & PRA barrier) | $\mathrm{KUM}_\chi \in \mathsf{FP}^{\mathsf{NP}}$ (not $\mathsf{\#P}$-hard unless $\mathsf{PH} = \Delta_2^p$). Oracle-free PPT computation of $\Sigma_\chi$ breaks $\mathrm{PRA}(2)$ with advantage $\ge 0.05$ | Proved |
| Thm. 4.1 (Information-theoretic Monte Carlo lower bound) | Reading $\chi(\det g_2 \det g_3)$ with advantage $\delta$ from $N$ i.i.d. uniform evaluations of $\chi(\det M_T(x))$ and $\chi(\det M_{T'}(x))$ requires $N = \Omega(\delta^2 q^{n-1}/(d-1))$ | Proved |
| Prop. 4.2 (Sub-exponential upper bound in input size) | Exact projective evaluation reads the Kummer character in deterministic time $O(n^\omega q^{n-1}) = 2^{O(N^{1/3}\log q)}$ ($N = n^3$) on $\ge 32\%$ of uniform tensors ($n \ge 3$) | Proved |

---

## 1. Setting, Projective Normalization, and Three-Mode Kummer Readers

Let $\mathbb{F}_q$ be a finite field of order $q = p^r$, let $n \ge 2$, and let $V = \mathbb{F}_q^n \otimes \mathbb{F}_q^n \otimes \mathbb{F}_q^n \cong \mathbb{F}_q^{n \times n \times n}$. The group $G = \mathrm{GL}_n(\mathbb{F}_q)^3$ acts on $V$ by
$$
(g \cdot T)_{abc} = \sum_{i,j,k=1}^n (g_1)_{ai} (g_2)_{bj} (g_3)_{ck} T_{ijk}, \qquad g = (g_1, g_2, g_3) \in G.
$$
Write $d_m = \det g_m \in \mathbb{F}_q^\times$ for $m \in \{1, 2, 3\}$, $\pi(g) = d_1 d_2 d_3$, and $\gamma = \gcd(n, q-1)$. For $T \in V$, let $M_1, \dots, M_n \in \mathbb{F}_q^{n \times n}$ denote its mode-1 slices ($(M_i)_{jk} = T_{ijk}$), and define the linear matrix pencil
$$
M_T(x) = \sum_{i=1}^n x_i M_i, \qquad x = (x_1, \dots, x_n)^T \in \mathbb{F}_q^n.
$$
By direct expansion,
$$
M_{g \cdot T}(x) = g_2 \, M_T(g_1^T x) \, g_3^T. \tag{1.1}
$$
Analogously, contracting mode 2 or mode 3 yields pencils $M_T^{(2)}(x)$ and $M_T^{(3)}(x)$ satisfying $M_{g \cdot T}^{(2)}(x) = g_1 M_T^{(2)}(g_2^T x) g_3^T$ and $M_{g \cdot T}^{(3)}(x) = g_1 M_T^{(3)}(g_3^T x) g_2^T$.

Let $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ be a nontrivial multiplicative character of order $d \ge 2$, extended to $\mathbb{F}_q$ by $\chi(0) = 0$. Define the mode-$m$ Kummer character sum ($m \in \{1, 2, 3\}$):
$$
\Sigma_\chi^{(m)}(T) = \sum_{x \in \mathbb{F}_q^n} \chi\!\left(\det M_T^{(m)}(x)\right),
$$
writing $\Sigma_\chi(T) = \Sigma_\chi^{(1)}(T)$ when $m = 1$. Let $P = \mathbb{P}^{n-1}(\mathbb{F}_q)$ denote projective $(n-1)$-space over $\mathbb{F}_q$, with cardinality
$$
|P| = \frac{q^n - 1}{q - 1},
$$
and fix a set of representatives $\{x_p \in \mathbb{F}_q^n \setminus \{0\} : p \in P\}$.

**Proposition 1.1 (Projective reduction and three-mode Kummer transformation law).**
1. For every $g = (g_1, g_2, g_3) \in G$ and $m \in \{1, 2, 3\}$,
   $$
   \Sigma_\chi^{(m)}(g \cdot T) = \chi\!\Big(\prod_{j \ne m} \det g_j\Big) \Sigma_\chi^{(m)}(T).
   $$
2. If $\chi^n \ne 1$, then $\Sigma_\chi^{(m)}(T) = 0$ identically.
3. If $\chi^n = 1$ (equivalently $d \mid \gamma$), then $\chi(\det M_T^{(m)}(\lambda x)) = \chi(\det M_T^{(m)}(x))$ for all $\lambda \in \mathbb{F}_q^\times$, so the value $\chi(\det M_T^{(m)}(x_p))$ is independent of the choice of representative $x_p$ for $p \in P$, and
   $$
   \Sigma_\chi^{(m)}(T) = (q - 1) \, \widetilde{\Sigma}_\chi^{(m)}(T), \qquad \widetilde{\Sigma}_\chi^{(m)}(T) := \sum_{p \in P} \chi\!\left(\det M_T^{(m)}(x_p)\right).
   $$
4. On a strongly rigid tensor $T$ (meaning $\operatorname{Aut}(T) = \{(aI, bI, cI) : abc = 1\}$), if $T' = g \cdot T$ has geometric charge $\pi(g) = d_1 d_2 d_3 = 1$, then whenever $\Sigma_\chi^{(1)}(T) \ne 0$ and $\Sigma_\chi^{(2)}(T) \ne 0$, the ratios
   $$
   \frac{\Sigma_\chi^{(1)}(T')}{\Sigma_\chi^{(1)}(T)} = \chi(d_2 d_3) = \chi(d_1)^{-1}, \qquad \frac{\Sigma_\chi^{(2)}(T')}{\Sigma_\chi^{(2)}(T)} = \chi(d_1 d_3) = \chi(d_2)^{-1}
   $$
   determine the $\chi$-component of both Kummer coordinates $(d_1, d_2) \in (\mathbb{F}_q^\times / (\mathbb{F}_q^\times)^n)^2$.

*Proof.* Part 1 follows from (1.1) and the bijection $x \mapsto g_1^T x$ on $\mathbb{F}_q^n$ (and symmetrically for $m = 2, 3$). For Part 2 and Part 3, $\det M_T^{(m)}(0) = 0$ contributes $\chi(0) = 0$, while for $x \ne 0$ and $\lambda \in \mathbb{F}_q^\times$, $\det M_T^{(m)}(\lambda x) = \lambda^n \det M_T^{(m)}(x)$, so $\chi(\det M_T^{(m)}(\lambda x)) = \chi(\lambda)^n \chi(\det M_T^{(m)}(x))$. Summing over $\lambda \in \mathbb{F}_q^\times$ yields $0$ if $\chi^n \ne 1$, and $(q-1)\chi(\det M_T^{(m)}(x))$ if $\chi^n = 1$. Part 4 follows immediately from $d_1 d_2 d_3 = 1$. $\blacksquare$

Note that $\gamma = \gcd(n, q-1) > 1$ forces $q \ge 3$ and $n \ge 2$ (and for $n = 3$, forces $3 \mid (q-1)$, hence $q \ge 4$). Throughout Section 2 we assume $\chi$ is nontrivial with $\chi^n = 1$, and work with the projective sum $\widetilde{\Sigma}_\chi(T) = \sum_{p \in P} X_p$, where $X_p := \chi(\det M_T(x_p))$.

---

## 2. Exact Moments and Uniform Nonvanishing on Uniform Cubes

Throughout this section, $T$ is drawn uniformly at random from $\mathbb{F}_q^{n \times n \times n}$, and we set
$$
\rho_{n,q} := \frac{|\mathrm{GL}_n(\mathbb{F}_q)|}{q^{n^2}} = \prod_{i=1}^n (1 - q^{-i}),
$$
with the convention $\rho_{0,q} = 1$. Note that $\rho_{n,q}$ is strictly increasing in $q$ and strictly decreasing in $n$, with $\rho_{n,q} > \rho_{\infty, q} := \prod_{i=1}^\infty (1 - q^{-i}) > 1 - q^{-1} - q^{-2}$ for all $q \ge 2$; in particular, $\rho_{n,q} > \rho_{\infty, 3} > 0.5601$ for all $q \ge 3$ and all $n \ge 1$.

A key structural fact we use repeatedly is **linear independence implies stochastic independence**: for any $k$ linearly independent vectors $v_1, \dots, v_k \in \mathbb{F}_q^n$, the linear map $T \mapsto (M_T(v_1), \dots, M_T(v_k))$ from $\mathbb{F}_q^{n^3}$ to $(\mathbb{F}_q^{n \times n})^k$ is surjective, so $(M_T(v_1), \dots, M_T(v_k))$ are mutually independent uniform random matrices in $\mathbb{F}_q^{n \times n}$.

### 2.1 Exact First and Second Moments

**Theorem 2.1 (Exact first and second moments).** Let $n \ge 2$, let $q$ be a prime power, and let $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ be a nontrivial multiplicative character with $\chi^n = 1$. For a uniform $T \in \mathbb{F}_q^{n \times n \times n}$:
$$
\mathbb{E}_T[\widetilde{\Sigma}_\chi(T)] = 0, \qquad \mathbb{E}_T\!\left[|\widetilde{\Sigma}_\chi(T)|^2\right] = |P| \rho_{n,q} = \frac{q^n - 1}{q - 1} \prod_{i=1}^n (1 - q^{-i}),
$$
and consequently
$$
\mathbb{E}_T[\Sigma_\chi(T)] = 0, \qquad \mathbb{E}_T\!\left[|\Sigma_\chi(T)|^2\right] = (q^n - 1)(q - 1) \prod_{i=1}^n (1 - q^{-i}).
$$

*Proof.* For a single uniform matrix $M \in \mathbb{F}_q^{n \times n}$, $\Pr(\det M \ne 0) = \rho_{n,q}$, and conditional on $\det M \ne 0$, $\det M$ is uniform on $\mathbb{F}_q^\times$ because $\det : \mathrm{GL}_n(\mathbb{F}_q) \to \mathbb{F}_q^\times$ is a surjective group homomorphism. Since $\chi$ is nontrivial, $\mathbb{E}[\chi(\det M)] = \rho_{n,q} \cdot \frac{1}{q-1}\sum_{a \in \mathbb{F}_q^\times} \chi(a) = 0$, while $\mathbb{E}[|\chi(\det M)|^2] = \Pr(\det M \ne 0) = \rho_{n,q}$.

Hence $\mathbb{E}[\widetilde{\Sigma}_\chi(T)] = \sum_{p \in P} \mathbb{E}[X_p] = 0$. For the second moment,
$$
\mathbb{E}_T\!\left[|\widetilde{\Sigma}_\chi(T)|^2\right] = \sum_{p, p' \in P} \mathbb{E}[X_p \overline{X_{p'}}].
$$
Whenever $p \ne p'$, the representatives $x_p, x_{p'}$ are linearly independent, so $M_T(x_p)$ and $M_T(x_{p'})$ are independent uniform matrices and $\mathbb{E}[X_p \overline{X_{p'}}] = \mathbb{E}[X_p]\overline{\mathbb{E}[X_{p'}]} = 0$. The diagonal terms $p = p'$ each contribute $\mathbb{E}[|X_p|^2] = \rho_{n,q}$, giving $|P|\rho_{n,q}$. Multiplying by $(q-1)^2$ gives $\mathbb{E}[|\Sigma_\chi(T)|^2]$. $\blacksquare$

### 2.2 Additive Fourier Analysis on $\mathbb{F}_q^{n \times n}$

To compute the exact fourth moment $\mathbb{E}_T[|\widetilde{\Sigma}_\chi(T)|^4]$, we introduce the additive Fourier transform on $\mathbb{F}_q^{n \times n}$. Fix a nontrivial additive character $\psi : \mathbb{F}_q \to \mathbb{C}^\times$ (e.g., $\psi(a) = e^{2\pi i \operatorname{Tr}_{\mathbb{F}_q/\mathbb{F}_p}(a)/p}$). For any function $h : \mathbb{F}_q^{n \times n} \to \mathbb{C}$, define
$$
\widehat{h}(A) = \frac{1}{q^{n^2}} \sum_{M \in \mathbb{F}_q^{n \times n}} h(M) \psi(\operatorname{tr}(AM)), \qquad A \in \mathbb{F}_q^{n \times n}.
$$
By Fourier inversion and Parseval's identity,
$$
h(M) = \sum_{A \in \mathbb{F}_q^{n \times n}} \widehat{h}(A) \overline{\psi(\operatorname{tr}(AM))}, \qquad \sum_{A \in \mathbb{F}_q^{n \times n}} |\widehat{h}(A)|^2 = \frac{1}{q^{n^2}} \sum_{M \in \mathbb{F}_q^{n \times n}} |h(M)|^2. \tag{2.1}
$$

**Lemma 2.2 (Fourier transform of $\chi \circ \det$).** Let $f(M) = \chi(\det M)$ for a nontrivial multiplicative character $\chi$ of $\mathbb{F}_q^\times$. Then:
1. $\widehat{f}(A) = 0$ for every singular matrix $A \notin \mathrm{GL}_n(\mathbb{F}_q)$.
2. For every $A \in \mathrm{GL}_n(\mathbb{F}_q)$, $\widehat{f}(A) = \overline{\chi(\det A)} \, \widehat{f}(I_n)$.
3. $|\widehat{f}(I_n)| = q^{-n^2/2}$.
4. If $\chi^n = 1$, then $\widehat{\bar{f}}(I_n) = \overline{\widehat{f}(I_n)}$.

*Proof.* For any $g, h \in \mathrm{GL}_n(\mathbb{F}_q)$, substituting $M' = h M g$ gives
$$
\widehat{f}(g A h) = \frac{1}{q^{n^2}} \sum_{M} \chi(\det M) \psi(\operatorname{tr}(A h M g)) = \overline{\chi(\det g \det h)} \, \widehat{f}(A). \tag{2.2}
$$
If $\operatorname{rank}(A) < n$, then $\dim \operatorname{im}(A) < n$, so for any $\lambda \in \mathbb{F}_q^\times$ we may choose $g \in \mathrm{GL}_n(\mathbb{F}_q)$ acting as the identity on $\operatorname{im}(A)$ and scaling a $1$-dimensional complement subspace by $\lambda$; then $gA = A$ and $\det g = \lambda$, so (2.2) yields $\widehat{f}(A) = \overline{\chi(\lambda)}\widehat{f}(A)$. Choosing $\lambda$ with $\chi(\lambda) \ne 1$ forces $\widehat{f}(A) = 0$, proving (1). Setting $g = A$, $h = I_n$ in (2.2) proves (2). By Parseval (2.1),
$$
\rho_{n,q} = \frac{1}{q^{n^2}} \sum_M |f(M)|^2 = \sum_{A \in \mathrm{GL}_n(\mathbb{F}_q)} |\widehat{f}(A)|^2 = q^{n^2} \rho_{n,q} |\widehat{f}(I_n)|^2,
$$
giving $|\widehat{f}(I_n)| = q^{-n^2/2}$ and proving (3). Finally,
$$
\overline{\widehat{f}(I_n)} = \frac{1}{q^{n^2}} \sum_M \bar{\chi}(\det M) \psi(\operatorname{tr}(-M)) = \widehat{\bar{f}}(-I_n) = \chi((-1)^n) \widehat{\bar{f}}(I_n) = \widehat{\bar{f}}(I_n)
$$
whenever $\chi^n = 1$, proving (4). $\blacksquare$

**Lemma 2.3 ($\mathrm{GL}_n(\mathbb{F}_q)$ trace sum).** For any $n \ge 1$ and any nontrivial additive character $\psi$ of $\mathbb{F}_q$,
$$
S_n := \sum_{M \in \mathrm{GL}_n(\mathbb{F}_q)} \psi(\operatorname{tr}(M)) = (-1)^n q^{\binom{n}{2}}.
$$
Equivalently, for $g(M) = \mathbf{1}_{\det M \ne 0}$, $\widehat{g}(A) = (-1)^n q^{-n(n+1)/2}$ for every $A \in \mathrm{GL}_n(\mathbb{F}_q)$.

*Proof.* We induct on $n$. For $n = 1$, $S_1 = \sum_{a \in \mathbb{F}_q^\times} \psi(a) = -1 = (-1)^1 q^0$. For $n \ge 2$, partition $M \in \mathrm{GL}_n(\mathbb{F}_q)$ by its first column $v_1 = (a, u^T)^T \in \mathbb{F}_q^n \setminus \{0\}$ with $a \in \mathbb{F}_q$, $u \in \mathbb{F}_q^{n-1}$.
- If $u \ne 0$, pick $P \in \mathrm{GL}_{n-1}(\mathbb{F}_q)$ with $Pu = e_1$. Conjugating $M$ by $\operatorname{diag}(1, P)$ preserves $\det M$ and $\operatorname{tr}(M)$ and maps $v_1$ to $(a, 1, 0, \dots, 0)^T$. Performing the row operation $R_1 \leftarrow R_1 - a R_2$ shows that $\det M$ depends on $(m_{12}, m_{22})$ only through the difference $m_{12} - a m_{22}$, whereas $\operatorname{tr}(M) = a + m_{22} + \sum_{i=3}^n m_{ii}$. Holding $m_{12} - a m_{22}$ and all other entries fixed and summing over $m_{22} \in \mathbb{F}_q$ yields $\sum_{m_{22} \in \mathbb{F}_q} \psi(m_{22}) = 0$. Thus all matrices with $u \ne 0$ contribute $0$.
- If $u = 0$, then $a \in \mathbb{F}_q^\times$ and $M = \begin{pmatrix} a & r^T \\ 0 & B \end{pmatrix}$ is invertible iff $B \in \mathrm{GL}_{n-1}(\mathbb{F}_q)$, with $r \in \mathbb{F}_q^{n-1}$ arbitrary ($q^{n-1}$ choices). Since $\operatorname{tr}(M) = a + \operatorname{tr}(B)$,
  $$
  S_n = \Big(\sum_{a \in \mathbb{F}_q^\times} \psi(a)\Big) q^{n-1} S_{n-1} = -q^{n-1} S_{n-1} = (-1)^n q^{\binom{n}{2}}.
  $$
For $g(M) = \mathbf{1}_{\det M \ne 0}$, $\widehat{g}(A) = q^{-n^2} \sum_{M \in \mathrm{GL}_n} \psi(\operatorname{tr}(AM)) = q^{-n^2} S_n = (-1)^n q^{-n(n+1)/2}$ for all $A \in \mathrm{GL}_n(\mathbb{F}_q)$. $\blacksquare$

### 2.3 Exact Fourth Moment and the Kung–Stong Generating Function

Expand the fourth moment of $\widetilde{\Sigma}_\chi(T)$:
$$
\mathbb{E}_T\!\left[|\widetilde{\Sigma}_\chi(T)|^4\right] = \sum_{p_1, p_2, p_3, p_4 \in P} \mathbb{E}\!\left[X_{p_1} X_{p_2} \overline{X_{p_3}} \overline{X_{p_4}}\right]. \tag{2.3}
$$
Observe that if any single representative $x_{p_i}$ lies outside $\operatorname{span}(\{x_{p_j} : j \ne i\})$, then $M_T(x_{p_i})$ is independent of $(M_T(x_{p_j}))_{j \ne i}$, so the expectation factors out $\mathbb{E}[X_{p_i}] = 0$ (or $\overline{\mathbb{E}[X_{p_i}]} = 0$) and vanishes. Thus every nonzero term in (2.3) has the property that each $x_{p_i}$ lies in the span of the other three.

Let $r = \dim \operatorname{span}(x_{p_1}, x_{p_2}, x_{p_3}, x_{p_4}) \in \{1, 2, 3, 4\}$. For $r = 4$ all terms vanish. The remaining cases partition cleanly into five classes:
- **$r = 1$** ($p_1 = p_2 = p_3 = p_4$): $|P|$ tuples, each giving $\mathbb{E}[|X_p|^4] = \rho_{n,q}$, total $C_1 = |P|\rho_{n,q}$.
- **$r = 2$, 2 distinct points (pattern $2+2$)**: $(p_1 = p_3 \ne p_2 = p_4)$ and $(p_1 = p_4 \ne p_2 = p_3)$ each occur $|P|(|P|-1)$ times with value $\rho_{n,q}^2$; $(p_1 = p_2 \ne p_3 = p_4)$ occurs $|P|(|P|-1)$ times with value $|\mathbb{E}[X_p^2]|^2 = \rho_{n,q}^2 \mathbf{1}_{\chi^2 = 1}$. (Pattern $3+1$ vanishes because the singleton is outside the span of the repeated point.) Total:
  $$
  C_{2a} = (2 + \mathbf{1}_{\chi^2 = 1}) |P|(|P| - 1) \rho_{n,q}^2.
  $$
- **$r = 2$, 3 distinct collinear points (pattern $2+1+1$)**: There are $|P|(|P|-1)(q-1)$ ordered triples $(a, b, c)$ of distinct collinear points in $P$; rescaling representatives yields $x_c = c_1 x_a + c_2 x_b$ ($c_1, c_2 \in \mathbb{F}_q^\times$).
  - For the $4$ opposite-sign pairings of the repeated point (e.g., $p_1 = p_3 = a$, $p_2 = b$, $p_4 = c$), Fourier inversion of $\bar{f}(c_1 M_1 + c_2 M_2)$ together with Lemmas 2.2 and 2.3 gives
    $$
    \mathbb{E}[|X_a|^2 X_b \overline{X_c}] = \sum_{A \in \mathrm{GL}_n} \widehat{\bar{f}}(A) \widehat{g}(-c_1 A) \widehat{f}(-c_2 A) = |\mathrm{GL}_n| \cdot |\widehat{f}(I_n)|^2 \widehat{g}(I_n) = (-1)^n \rho_{n,q} q^{-n(n+1)/2}.
    $$
  - For the $2$ same-sign pairings ($p_1 = p_2 = a$ or $p_3 = p_4 = a$), set $f_2(M) = \chi^2(\det M)$. If $\chi^2 = 1$, then $f_2 = g$ and both pairings again equal $(-1)^n \rho_{n,q} q^{-n(n+1)/2}$. If $\chi^2 \ne 1$, Fourier inversion gives
    $$
    \mathbb{E}[X_a^2 \overline{X_b} \overline{X_c}] = \sum_{A \in \mathrm{GL}_n} \widehat{\bar{f}}(A) \widehat{f_2}(-c_1 A) \widehat{\bar{f}}(-c_2 A) = q^{n^2} \rho_{n,q} \widehat{\bar{f}}(I_n)^2 \widehat{f_2}(I_n),
    $$
    whose modulus is $\rho_{n,q} q^{-n^2/2}$ by Lemma 2.2(3). Hence
    $$
    C_{2b} = 6(-1)^n |P|(|P|-1)(q-1) \rho_{n,q} q^{-n(n+1)/2} \quad (\text{if } \chi^2 = 1),
    $$
    and in general $|C_{2b}| \le |P|(|P|-1)(q-1)\rho_{n,q}\big(4 q^{-n(n+1)/2} + 2 q^{-n^2/2}\big)$.
- **$r = 3$, 4 points in general position in a 2-plane**: If 3 of the 4 points are collinear, the 4th lies outside their span and the expectation is $0$. Otherwise, there are $N_3 = |P|(|P|-1)(|P|-q-1)(q-1)^2$ ordered 4-tuples with $r = 3$ and no 3 collinear, and each satisfies $x_{p_4} = c_1 x_{p_1} + c_2 x_{p_2} + c_3 x_{p_3}$ ($c_1, c_2, c_3 \in \mathbb{F}_q^\times$). Expanding $\bar{f}(c_1 M_1 + c_2 M_2 + c_3 M_3)$ via Fourier inversion and applying Lemma 2.2 (noting $\chi((-c_j)^n) = 1$ since $\chi^n = 1$):
  $$
  \mathbb{E}[X_{p_1} X_{p_2} \overline{X_{p_3}} \overline{X_{p_4}}] = \sum_{A \in \mathrm{GL}_n} \widehat{\bar{f}}(A) \widehat{f}(-c_1 A) \widehat{f}(-c_2 A) \widehat{\bar{f}}(-c_3 A) = |\mathrm{GL}_n| \cdot |\widehat{f}(I_n)|^4 = \frac{\rho_{n,q}}{q^{n^2}}.
  $$
  Thus $C_3 = |P|(|P|-1)(|P|-q-1)(q-1)^2 \rho_{n,q} q^{-n^2}$ (which is $0$ for $n = 2$).
- **$r = 2$, 4 distinct collinear points**: After rescaling $x_{p_1}, x_{p_2}, x_{p_3}, x_{p_4}$ (which leaves $X_{p_i}$ unchanged because $\chi^n = 1$), any 4 distinct collinear points satisfy $x_{p_3} = x_{p_1} + x_{p_2}$ and $x_{p_4} = x_{p_1} + \lambda x_{p_2}$ for a unique cross-ratio $\lambda \in \mathbb{F}_q \setminus \{0, 1\}$. For each $\lambda \in \mathbb{F}_q \setminus \{0, 1\}$, there are exactly $|P|(|P|-1)(q-1)$ ordered 4-tuples of distinct collinear points with cross-ratio $\lambda$, and each has expectation
  $$
  E(\lambda) := \mathbb{E}_{M_1, M_2}\!\left[\chi(\det M_1)\chi(\det M_2)\overline{\chi(\det(M_1 + M_2))}\overline{\chi(\det(M_1 + \lambda M_2))}\right].
  $$
  Thus $C_{2c} = |P|(|P|-1)(q-1) \sum_{\lambda \in \mathbb{F}_q \setminus \{0, 1\}} E(\lambda)$.

We now evaluate $E(\lambda)$ **exactly** using the Kung–Stong cycle index and Weil's Riemann Hypothesis for curves.

**Theorem 2.4 (Exact fourth moment and Kung–Stong evaluation of $E(\lambda)$).** Let $n \ge 2$, $q$ a prime power, and $\chi$ nontrivial with $\chi^n = 1$. Then:
1. The exact fourth moment is $\mathbb{E}_T[|\widetilde{\Sigma}_\chi(T)|^4] = C_1 + C_{2a} + C_{2b} + C_{2c} + C_3$.
2. For each $\lambda \in \mathbb{F}_q \setminus \{0, 1\}$, define the completely multiplicative function on monic polynomials $P \in \mathbb{F}_q[t]$ by
   $$
   \Phi_\lambda(P) := \chi(P(0)) \, \overline{\chi(P(-1))} \, \overline{\chi(P(-\lambda^{-1}))},
   $$
   and its $L$-function $L(s, \Phi_\lambda) := \sum_{P \text{ monic}} \Phi_\lambda(P) s^{\deg P}$. Then $L(s, \Phi_\lambda) = (1 - \alpha_1 s)(1 - \alpha_2 s)$ is a polynomial of degree $2$ whose reciprocal roots satisfy $|\alpha_1| = |\alpha_2| = \sqrt{q}$, and
   $$
   E(\lambda) = \rho_{n,q}^2 \, [u^n] \prod_{j=1}^\infty L(u q^{-j}, \Phi_\lambda) = \rho_{n,q}^2 \sum_{k=0}^n \frac{(-\alpha_1)^k (-\alpha_2)^{n-k} q^{-\binom{k+1}{2} - \binom{n-k+1}{2}}}{\rho_{k,q} \rho_{n-k,q}}. \tag{2.4}
   $$
3. Consequently, for every $n \ge 2$ and every $\lambda \in \mathbb{F}_q \setminus \{0, 1\}$,
   $$
   |E(\lambda)| \le \rho_{n,q}^2 \sum_{k=0}^n \frac{q^{-(k^2 + (n-k)^2)/2}}{\rho_{k,q} \rho_{n-k,q}}. \tag{2.5}
   $$

*Proof.* Part 1 is established above. For Part 2, condition on $M_1 \in \mathrm{GL}_n(\mathbb{F}_q)$ (which occurs with probability $\rho_{n,q}$) and set $N = M_1^{-1} M_2$, which is uniform on $\mathbb{F}_q^{n \times n}$ and independent of $M_1$. Factoring out $\det M_1$ from all four determinants cancels $\chi(\det M_1)^2 \overline{\chi(\det M_1)}^2 = 1$, leaving
$$
E(\lambda) = \rho_{n,q} \, \mathbb{E}_{N \sim \mathbb{F}_q^{n \times n}}\!\left[\chi(\det N) \overline{\chi(\det(I + N))} \overline{\chi(\det(I + \lambda N))}\right].
$$
Let $c_N(t) = \det(t I - N)$ be the monic characteristic polynomial of $N$. Since $\chi^n = 1$, we have $\chi(\det N) = \chi((-1)^n c_N(0)) = \chi(c_N(0))$, $\chi(\det(I + N)) = \chi(c_N(-1))$, and $\chi(\det(I + \lambda N)) = \chi((-\lambda)^n c_N(-\lambda^{-1})) = \chi(c_N(-\lambda^{-1}))$. Thus
$$
E(\lambda) = \rho_{n,q} \, \mathbb{E}_{N \sim \mathbb{F}_q^{n \times n}}[\Phi_\lambda(c_N)].
$$
By the Kung–Stong cycle index identity for $\mathrm{GL}_n(\mathbb{F}_q)$ / $\mathbb{F}_q^{n \times n}$ (Kung 1981; Stong 1988; Fulman 1999, Theorem 1), the generating function for the law of $c_N$ across all matrix sizes $n \ge 0$ is
$$
1 + \sum_{n=1}^\infty u^n \sum_{P \in \mathcal{M}_n} \frac{\Pr_{N \in \mathbb{F}_q^{n \times n}}(c_N = P)}{\rho_{n,q}} P = \prod_{f \text{ monic irred}} \prod_{j=1}^\infty \left(1 - q^{-j \deg f} u^{\deg f} f\right)^{-1},
$$
where $\mathcal{M}_n$ is the set of monic polynomials of degree $n$ over $\mathbb{F}_q$. Because $\Phi_\lambda$ is completely multiplicative on monic polynomials ($\Phi_\lambda(P_1 P_2) = \Phi_\lambda(P_1)\Phi_\lambda(P_2)$), applying the homomorphism $P \mapsto \Phi_\lambda(P)$ term-by-term yields
$$
1 + \sum_{n=1}^\infty u^n \frac{\mathbb{E}_N[\Phi_\lambda(c_N)]}{\rho_{n,q}} = \prod_{j=1}^\infty \prod_{f \text{ irred}} \left(1 - \Phi_\lambda(f) (u q^{-j})^{\deg f}\right)^{-1} = \prod_{j=1}^\infty L(u q^{-j}, \Phi_\lambda).
$$
Now evaluate $L(s, \Phi_\lambda) = \sum_{d=0}^\infty s^d \sum_{P \in \mathcal{M}_d} \Phi_\lambda(P)$. For every $d \ge 3$, Lagrange interpolation shows that the evaluation map $P \mapsto (P(0), P(-1), P(-\lambda^{-1}))$ is a surjective affine-linear map $\mathcal{M}_d \to \mathbb{F}_q^3$, so its three coordinates are independent uniform elements of $\mathbb{F}_q$, whence $\sum_{P \in \mathcal{M}_d} \Phi_\lambda(P) = 0$ for all $d \ge 3$. Thus $L(s, \Phi_\lambda)$ is a polynomial of degree at most $2$.

More precisely, for any monic irreducible polynomial $g(t) = \prod_{i=1}^{\deg g}(t - \theta_i)$, $\Phi_\lambda(g) = \chi\big(N_{\mathbb{F}_{q^{\deg g}}/\mathbb{F}_q}(f(\theta_1))\big)$ where $f(t) = \frac{-t}{(t+1)(t+\lambda^{-1})}$. The rational function $f(t)$ has simple zeros at $t = 0$ and $t = \infty$ and simple poles at $t = -1$ and $t = -\lambda^{-1}$ (4 distinct ramification points on $\mathbb{P}^1$, since $\lambda \notin \{0, 1\}$), and is not a $d$-th power in $\overline{\mathbb{F}_q}(t)$ for any $d \ge 2$. Therefore $L(s, \Phi_\lambda)$ is the Artin–Weil $L$-function of the geometrically irreducible rank-1 tame Kummer sheaf $\mathcal{L}_\chi(f)$ on $\mathbb{P}^1 \setminus \{0, -1, -\lambda^{-1}, \infty\}$. By Weil's Riemann Hypothesis for curves over finite fields (Weil 1948), $L(s, \Phi_\lambda) = (1 - \alpha_1 s)(1 - \alpha_2 s)$ has degree $4 - 2 = 2$ and reciprocal roots satisfying $|\alpha_1| = |\alpha_2| = \sqrt{q}$.

Applying Euler's $q$-series identity $\prod_{j=1}^\infty (1 - \alpha q^{-j} u) = \sum_{k=0}^\infty \frac{(-\alpha)^k q^{-\binom{k+1}{2}}}{\rho_{k,q}} u^k$ to both factors $(1 - \alpha_1 q^{-j} u)$ and $(1 - \alpha_2 q^{-j} u)$ gives (2.4). Finally, $|\alpha_1|^k |\alpha_2|^{n-k} q^{-\binom{k+1}{2} - \binom{n-k+1}{2}} = q^{n/2 - (k^2 + (n-k)^2 + n)/2} = q^{-(k^2 + (n-k)^2)/2}$, proving (2.5). $\blacksquare$

### 2.4 Uniform Nonvanishing for $n \ge 3$ and the $n = 2$ Dichotomy

**Corollary 2.5 (Sharp nonvanishing dichotomy: $n \ge 3$ vs. $n = 2$).** Let $q$ be a prime power and $\chi$ a nontrivial multiplicative character of $\mathbb{F}_q^\times$ with $\chi^n = 1$.
1. **Uniform nonvanishing for all $n \ge 3$:** Define the kurtosis ratio $R(n, q, \chi) := \mathbb{E}[|\Sigma_\chi(T)|^4] / (\mathbb{E}[|\Sigma_\chi(T)|^2])^2$. Then for all $n \ge 3$:
   $$
   R(n, q, \chi) \le 2 + \mathbf{1}_{\chi^2 = 1} + O\!\left(q^{-\min(n-1,\, \lceil n^2/2 \rceil/2 - 2)}\right),
   $$
   and unconditionally for **every** $n \ge 3$ and every valid $(q, \chi)$:
   $$
   \Pr_{T \sim \mathbb{F}_q^{n \times n \times n}}\!\big(\Sigma_\chi(T) \ne 0\big) \ge \frac{1}{R(n, q, \chi)} \ge 0.32.
   $$
   Asymptotically as $q \to \infty$ or $n \to \infty$, $\Pr_T(\Sigma_\chi(T) \ne 0) \ge \frac{1}{3} - o(1)$ when $\chi^2 = 1$ and $\Pr_T(\Sigma_\chi(T) \ne 0) \ge \frac{1}{2} - o(1)$ when $\chi^2 \ne 1$.
2. **Exceptional vanishing for $n = 2$:** When $n = 2$ (so $q$ is odd and $\chi$ is the quadratic character), $\widetilde{\Sigma}_\chi(T) \ne 0$ if and only if the binary quadratic form $\det(x_1 M_1 + x_2 M_2)$ is a nonzero scalar multiple of the square of a linear form over $\mathbb{F}_q$. Consequently,
   $$
   \Pr_{T \sim \mathbb{F}_q^{2 \times 2 \times 2}}\!\big(\Sigma_\chi(T) \ne 0\big) = \Theta\!\left(\frac{1}{q}\right) \longrightarrow 0 \quad \text{as } q \to \infty,
   $$
   while $R(2, q, \chi) = \Theta(q)$.

*Proof.* For Part 1, divide each of the five terms of Theorem 2.4(1) by $(|P|\rho_{n,q})^2$:
- $\frac{C_1}{(|P|\rho_{n,q})^2} = \frac{1}{|P|\rho_{n,q}}$.
- $\frac{C_{2a}}{(|P|\rho_{n,q})^2} = (2 + \mathbf{1}_{\chi^2 = 1})(1 - |P|^{-1}) < 2 + \mathbf{1}_{\chi^2 = 1}$.
- $\frac{|C_{2b}|}{(|P|\rho_{n,q})^2} \le \frac{q-1}{\rho_{n,q}}(4 q^{-n(n+1)/2} + 2 q^{-n^2/2})$.
- By (2.5), the $\rho_{n,q}^2$ factors cancel cleanly:
  $$
  \frac{|C_{2c}|}{(|P|\rho_{n,q})^2} \le (q - 1)(q - 2) \sum_{k=0}^n \frac{q^{-(k^2 + (n-k)^2)/2}}{\rho_{k,q}\rho_{n-k,q}}. \tag{2.6}
  $$
- $\frac{C_3}{(|P|\rho_{n,q})^2} = \frac{|P|-q-1}{|P|\rho_{n,q}}(q-1)^2 q^{-n^2} < \frac{q^{-(n^2 - n)}}{\rho_{n,q}}$.

Notice that $\min_{0 \le k \le n} (k^2 + (n-k)^2) = \lceil n^2/2 \rceil$, so (2.6) is $O(q^{2 - \lceil n^2/2 \rceil / 2})$, which is $O(q^{-1/2})$ for $n = 3$ and $O(q^{-2})$ for $n \ge 4$. We now verify the uniform numerical bound for all $n \ge 3$:
- **Case $n = 3$:** Since $\chi \ne 1$ and $\chi^3 = 1$, $\operatorname{ord}(\chi) = 3$, so $3 \mid (q-1)$, $q \ge 4$, and $\chi^2 \ne 1$. Every upper-bound term above is strictly decreasing in $q$ for $q \ge 4$, so $R(3, q, \chi)$ is bounded by its value at $q = 4$:
  $$
  R(3, q, \chi) \le 2 + 0.069 + 0.022 + 0.745 + 0.001 = 2.837 < 3,
  $$
  giving $\Pr(\Sigma_\chi \ne 0) \ge 1/R > 0.352$ for all $q \ge 4$.
- **Case $n \ge 4$:** Here $q \ge 3$ and $\rho_{k,q} \ge \rho_{\infty, 3} > 0.5601$ for all $k \ge 1$. For $n = 4$, $(q-1)(q-2)q^{-4}$ is strictly decreasing in $q$ for $q \ge 3$, so all error terms are maximized at $(n, q) = (4, 3)$, where direct evaluation gives $R(4, 3, \chi) \le 3.085$, hence $\Pr(\Sigma_\chi \ne 0) \ge 1/3.085 > 0.324$. For $n \ge 5$ and $q \ge 3$, $k^2 + (n-k)^2 \ge 13$, so (2.6) is at most $0.005$ and $R(n, q, \chi) < 3.03$.

Applying the Paley–Zygmund inequality $\Pr(Z > 0) \ge (\mathbb{E}[Z])^2 / \mathbb{E}[Z^2]$ to $Z = |\widetilde{\Sigma}_\chi(T)|^2$ yields $\Pr(\Sigma_\chi(T) \ne 0) \ge 1/R(n, q, \chi) \ge 0.32$ for all $n \ge 3$.

For Part 2 ($n = 2$, $q$ odd, $\chi$ quadratic), write $\det(x_1 M_1 + x_2 M_2) = a x_1^2 + b x_1 x_2 + c x_2^2$ with discriminant $\Delta = b^2 - 4ac$. By the classical Jacobsthal/Gauss identity for character sums of binary quadratic forms over $\mathbb{F}_q$:
- If $\Delta \ne 0$, then $\widetilde{\Sigma}_\chi(T) = \chi(a) + \sum_{t \in \mathbb{F}_q} \chi(a t^2 + b t + c) = \chi(a) - \chi(a) = 0$ (and similarly if $a = 0, b \ne 0$).
- If $\Delta = 0$ and $(a, b, c) \ne (0, 0, 0)$, then $\det(x_1 M_1 + x_2 M_2) = \alpha (\ell(x))^2$ for a nonzero linear form $\ell$ and $\alpha \in \mathbb{F}_q^\times$, so $\widetilde{\Sigma}_\chi(T) = q \chi(\alpha) \ne 0$.

By the second moment formula $\mathbb{E}[|\widetilde{\Sigma}_\chi|^2] = (q+1)(1 - q^{-1})(1 - q^{-2}) = q - q^{-1} - q^{-2} + q^{-3}$, and the fact that $|\widetilde{\Sigma}_\chi(T)| \in \{0, q\}$ for every $T$, we obtain the **exact** nonvanishing probability for $n = 2$:
$$
\Pr_{T \sim \mathbb{F}_q^{2 \times 2 \times 2}}\!\big(\Sigma_\chi(T) \ne 0\big) = \frac{\mathbb{E}[|\widetilde{\Sigma}_\chi|^2]}{q^2} = \frac{(q+1)(1-q^{-1})(1-q^{-2})}{q^2} = \frac{1}{q} - \frac{1}{q^3} - \frac{1}{q^4} + \frac{1}{q^5} = \Theta\!\left(\frac{1}{q}\right). \qquad \blacksquare
$$
*(Check at $n = 2, q = 3$: $\frac{4 \cdot (2/3) \cdot (8/9)}{9} = \frac{64}{243} = \frac{1728}{6561} \approx 0.263374$, matching our exhaustive enumeration of all $3^8 = 6{,}561$ tensors in Section 5.)*

---

## 3. Exact Complexity, Relative Evaluation, and Cryptographic Barriers

### 3.1 $\mathsf{\#P}$-Hardness, $\mathsf{NP}$-Hardness of Nonvanishing, and ETH Lower Bounds

For any fixed prime power $q \ge 3$ and nontrivial character $\chi$ of $\mathbb{F}_q^\times$ of order $d \mid (q-1)$, the character sum $\Sigma_\chi(T) = \sum_{k=0}^{d-1} \zeta_d^k N_k(T)$ is a $\mathbb{Z}[\zeta_d]$-linear combination of the $d$ counting functions $N_k(T) = \#\{x \in \mathbb{F}_q^n : \chi(\det M_T(x)) = \zeta_d^k\} \in \mathsf{\#P}$. In particular, $\Sigma_\chi \in \mathsf{FP}^{\mathsf{\#P}}$ for every $d$, and for $d = 2$ (quadratic character, $q$ odd, $n$ even), $\Sigma_\chi(T) = N_0(T) - N_1(T) \in \mathsf{GapP}$.

We now prove matching hardness for **every** fixed $q \ge 3$ and **every** nontrivial character $\chi$ of order $d \mid (q-1)$, via a direct diagonal-pencil encoding of proper $q$-colorings.

**Theorem 3.1 ($\mathsf{\#P}$-hardness, $\mathsf{NP}$-hardness of nonvanishing, and ETH lower bound).** Fix any prime power $q \ge 3$ and any nontrivial multiplicative character $\chi : \mathbb{F}_q^\times \to \mathbb{C}^\times$ of order $d \mid (q-1)$. Restrict to $n \times n \times n$ tensors over $\mathbb{F}_q$ with $d \mid n$.
1. Computing $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard (via a single-query polynomial-time scaling reduction from counting proper $q$-colorings). For $d = 2$ ($q$ odd, $n$ even), computing $\Sigma_\chi(T)$ is $\mathsf{GapP}$-complete under polynomial-time Turing reductions.
2. Deciding whether $\Sigma_\chi(T) \ne 0$ is $\mathsf{NP}$-hard.
3. Assuming the Exponential Time Hypothesis ($\mathrm{ETH}$), neither computing $\Sigma_\chi(T)$ nor deciding $\Sigma_\chi(T) \ne 0$ admits a $2^{o(n)}$-time algorithm.

*Proof.* Let $G = (V, E)$ be an undirected loopless graph with $m = |V|$ vertices and $e = |E|$ edges, and let $P_G(q)$ denote the number of proper $q$-colorings of $G$ (assignments $c : V \to \mathbb{F}_q$ with $c(u) \ne c(v)$ for all $(u, v) \in E$). Set
$$
n := d(e + m),
$$
which is divisible by $d$ (so $\chi^n = 1$) and satisfies $n \ge 2m$ since $d \ge 2$. Partition the $n$ coordinates of $x \in \mathbb{F}_q^n$ into vertex colors $x_1, \dots, x_m$, dummy variables $z_1, \dots, z_m$, and $r = n - 2m = de + (d-2)m$ unused variables $w_1, \dots, w_r$. Define the $n \times n$ diagonal pencil of homogeneous linear forms
$$
M_{T_G}(x) := \operatorname{diag}\!\Big(\underbrace{x_u - x_v, \dots, x_u - x_v}_{d \text{ copies for each } (u,v) \in E},\ \underbrace{z_1, \dots, z_1}_{d \text{ copies}}, \dots, \underbrace{z_m, \dots, z_m}_{d \text{ copies}}\Big).
$$
Since every diagonal entry is a homogeneous linear form in $x \in \mathbb{F}_q^n$, $M_{T_G}(x) = \sum_{i=1}^n x_i M_i$ is the mode-1 slice pencil of an explicitly constructible $n \times n \times n$ tensor $T_G$ over $\mathbb{F}_q$ (in time $\mathrm{poly}(m + e)$). Its determinant is a $d$-th power:
$$
\det M_{T_G}(x) = \left(\prod_{(u,v) \in E} (x_u - x_v) \cdot \prod_{j=1}^m z_j\right)^{\!d}.
$$
Because $\chi$ has order $d$, $\chi(a^d) = 1$ for every $a \in \mathbb{F}_q^\times$ and $\chi(0) = 0$. Therefore,
$$
\chi(\det M_{T_G}(x)) = \left(\prod_{(u,v) \in E} \mathbf{1}_{x_u \ne x_v}\right) \left(\prod_{j=1}^m \mathbf{1}_{z_j \ne 0}\right).
$$
Summing over all $(x_1, \dots, x_m, z_1, \dots, z_m, w_1, \dots, w_r) \in \mathbb{F}_q^n$ yields the exact identity
$$
\Sigma_\chi(T_G) = q^{de + (d-2)m} (q - 1)^m \, P_G(q). \tag{3.1}
$$
1. Counting proper $q$-colorings $P_G(q)$ is $\mathsf{\#P}$-complete for every fixed integer $q \ge 3$ (Jaeger–Vertigan–Welsh 1990). Dividing $\Sigma_\chi(T_G)$ by the positive constant $q^{de + (d-2)m}(q-1)^m$ recovers $P_G(q)$ in one query. For $d = 2$, $\mathsf{FP}^{\mathsf{\#P}} = \mathsf{FP}^{\mathsf{GapP}}$ gives Turing $\mathsf{GapP}$-completeness.
2. Since $q^{de + (d-2)m}(q-1)^m > 0$, we have $\Sigma_\chi(T_G) \ne 0 \iff P_G(q) > 0 \iff G$ is $q$-colorable. Since $q$-Coloring is $\mathsf{NP}$-complete for every fixed $q \ge 3$, deciding $\Sigma_\chi(T) \ne 0$ is $\mathsf{NP}$-hard.
3. By the Sparsification Lemma (Impagliazzo–Paturi–Zane 2001), $\mathrm{ETH}$ implies that 3-SAT on $N$ variables and $M = O(N)$ clauses has no $2^{o(N)}$-time algorithm. The standard linear-size reduction from 3-SAT to 3-Coloring produces a graph $G_0$ with $O(N)$ vertices and $O(N)$ edges. For any fixed $q \ge 3$, adjoining a $(q-3)$-clique connected to every vertex of $G_0$ yields a graph $G$ with $m = O(N)$ vertices and $e = O(N)$ edges that is $q$-colorable iff the 3-SAT instance is satisfiable. Our construction produces a tensor $T_G$ of dimension $n = d(e + m) = O(d N) = O(N)$ (for fixed $q$). Thus any $2^{o(n)}$-time algorithm for deciding $\Sigma_\chi(T) \ne 0$ (or computing $\Sigma_\chi(T)$) would solve 3-SAT in $2^{o(N)}$ time, refuting $\mathrm{ETH}$. $\blacksquare$

**Remark (Orbit random self-reducibility vs. full worst-case-to-average-case RSR).** By Proposition 1.1(1), $\Sigma_\chi(T)$ is *orbit random self-reducible*: given any $T \in V$ and uniform $g \in G$, $g \cdot T$ is uniform on the orbit $G \cdot T$ and $\Sigma_\chi(T) = \chi(\det g_2 \det g_3)^{-1} \Sigma_\chi(g \cdot T)$. (In particular, applying a random $g \in G$ to $T_G$ in Theorem 3.1 hides the diagonal structure without changing the complexity.) However, unlike the algebraic invariants $\mathrm{per}_3$ and $f_{p,1}$ (which are low-degree polynomials over $\mathbb{F}_q$ and hence admit Lipton-style worst-case-to-average-case random self-reductions over all of $V$), $\Sigma_\chi(T)$ is *non-algebraic* (and vanishes identically modulo $p$ over $\mathbb{F}_p$). Whether $\Sigma_\chi(T)$ admits a worst-case-to-average-case reduction over all of $V = \mathbb{F}_q^{n \times n \times n}$ remains **open**.

### 3.2 Relative-vs-Absolute Separation and Cryptographic Barrier

Define the promise problem $\mathrm{KUM}_\chi$: given a strongly rigid tensor $T \in \mathbb{F}_q^{n \times n \times n}$ with $\Sigma_\chi(T) \ne 0$ and a tensor $T' \in G \cdot T$, output the relative ratio
$$
\mathrm{KUM}_\chi(T, T') := \frac{\Sigma_\chi(T')}{\Sigma_\chi(T)} = \chi(\det g_2 \cdot \det g_3).
$$

**Proposition 3.2 (Relative-vs-absolute separation and $\mathrm{PRA}$ barrier).**
1. $\mathrm{KUM}_\chi \in \mathsf{FP}^{\mathsf{NP}}$. Consequently, $\mathrm{KUM}_\chi$ is not $\mathsf{\#P}$-hard (under polynomial-time Turing reductions) unless $\mathsf{PH} = \Delta_2^p$.
2. Let $n \ge 8$ (so random tensors are strongly rigid with probability $1 - o(1)$) and $\chi$ be nontrivial with $\chi^n = 1$ (order $d \ge 2$). Any oracle-free PPT algorithm that computes $\Sigma_\chi(T)$ on all (or a $1 - o(1)$ fraction of) uniform tensors breaks the pseudorandom-action assumption $\mathrm{PRA}(2)$ of Ji–Qiao–Song–Yun with constant advantage at least $\frac{1}{2}(0.32)^2 - o(1) > 0.05$. Likewise, any oracle-free PPT algorithm solving $\mathrm{KUM}_\chi$ on uniform isomorphic pairs $(T, g \cdot T)$ with error $\eta \le 1/16$ breaks $\mathrm{PRA}(1)$ or $\mathrm{PRA}(2)$ with constant advantage.

*Proof.*
1. Given $(T, T')$ promised to satisfy $T' = g \cdot T$, the language "there exists $g \in \mathrm{GL}_n(\mathbb{F}_q)^3$ extending a given prefix of bits such that $g \cdot T = T'$" lies in $\mathsf{NP}$. Using bit-by-bit self-reduction with an $\mathsf{NP}$ oracle, we find a transporter $g = (g_1, g_2, g_3)$ in polynomial time and output $\chi(\det g_2 \det g_3)$. Since $T$ is strongly rigid, any two transporters differ by $(aI, bI, cI)$ with $abc = 1$, which shifts $\chi(\det g_2 \det g_3)$ by $\chi(b^n c^n) = \chi(bc)^n = 1$; thus the output is well-defined and equals $\Sigma_\chi(T')/\Sigma_\chi(T)$. If $\mathsf{\#P} \subseteq \mathsf{FP}^{\mathrm{KUM}_\chi}$, then Toda's theorem yields $\mathsf{PH} \subseteq \mathsf{P}^{\mathsf{\#P}} \subseteq \mathsf{P}^{\mathsf{NP}} = \Delta_2^p$.
2. Given a $\mathrm{PRA}(2)$ challenge $(s_1, s_2, t_1, t_2)$, accept iff all four values $\Sigma_\chi(s_1), \Sigma_\chi(s_2), \Sigma_\chi(t_1), \Sigma_\chi(t_2)$ are nonzero and $\Sigma_\chi(t_1)/\Sigma_\chi(s_1) = \Sigma_\chi(t_2)/\Sigma_\chi(s_2)$. Let $\varepsilon := \Pr_T(\Sigma_\chi(T) \ne 0) \ge 0.32$ (Corollary 2.5).
   - If $t_i = g \cdot s_i$ for a shared $g \in G$, then $\Sigma_\chi(t_i)/\Sigma_\chi(s_i) = \chi(\det g_2 \det g_3)$ for both $i = 1, 2$ whenever $\Sigma_\chi(s_1)\Sigma_\chi(s_2) \ne 0$, so the distinguisher accepts with probability $\varepsilon^2$.
   - If $t_1, t_2$ are uniform and independent of $s_1, s_2$, then for uniform $t_2$ the action $t_2 \mapsto (I, \operatorname{diag}(\lambda, 1, \dots, 1), I) \cdot t_2$ preserves uniformity while multiplying $\Sigma_\chi(t_2)$ by $\chi(\lambda)$, which is uniform on $\mu_d$. Conditional on all four sums being nonzero (probability $\varepsilon^4$), equality of ratios holds with probability at most $1/d$.
   Hence the distinguishing advantage is at least $\varepsilon^2 - \varepsilon^4/d \ge \varepsilon^2(1 - 1/d) \ge \frac{1}{2}(0.32)^2 = 0.0512$. The $\mathrm{KUM}_\chi$ statement follows identically by comparing $\mathrm{KUM}_\chi(s_1, t_1) \stackrel{?}{=} \mathrm{KUM}_\chi(s_2, t_2)$ against $\mathrm{PRA}(2)$ and a two-step hybrid of $\mathrm{PRA}(1)$. $\blacksquare$

Thus, just as in the geometric-charge setting for $\mathrm{per}_3$, absolute evaluation of $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard whereas relative evaluation $\mathrm{KUM}_\chi$ lies in $\mathsf{FP}^{\mathsf{NP}}$, and our unconditional nonvanishing theorem closes the gap needed to rule out oracle-free polynomial-time evaluation of $\Sigma_\chi$ under $\mathrm{PRA}(2)$.

---

## 4. Information-Theoretic Monte Carlo Barrier and Sub-Exponential Kummer Bounds

### 4.1 Exact Sample-Complexity Lower Bound for Monte Carlo Evaluation

Since $\Sigma_\chi(T) = (q-1)\widetilde{\Sigma}_\chi(T)$ is a sum of $|P| = \frac{q^n - 1}{q - 1}$ terms of modulus at most $1$ whose typical magnitude is $|\widetilde{\Sigma}_\chi(T)| \approx \sqrt{|P|\rho_{n,q}} = \Theta(q^{(n-1)/2})$ (Theorem 2.1), naive Monte Carlo sampling suffers from a severe signal-to-noise barrier. We now prove an **unconditional information-theoretic lower bound** showing that *no* estimator using $N$ i.i.d. uniform evaluations of $p \mapsto \chi(\det M_T(x_p))$ and $p' \mapsto \chi(\det M_{T'}(x_{p'}))$ can read the Kummer character with constant advantage unless $N = \Omega(q^{n-1}/(d-1))$.

**Theorem 4.1 (Information-theoretic sample-complexity lower bound).** Let $n \ge 2$, $q$ a prime power, and $\chi$ a nontrivial multiplicative character of order $d \mid \gamma$. Consider the Kummer distinguishing game:
- Draw $T \sim \mathrm{Unif}(\mathbb{F}_q^{n \times n \times n})$ and $g \sim \mathrm{Unif}(G)$ conditioned on either $\chi(\det g_2 \det g_3) = 1$ (hypothesis $H_0$) or $\chi(\det g_2 \det g_3) = \zeta$ for a fixed $\zeta \in \mu_d \setminus \{1\}$ (hypothesis $H_1$), and set $T' = g \cdot T$.
- An algorithm observes $N$ i.i.d. uniform character evaluations $Y_j = \chi(\det M_T(x_{p_j}))$ ($p_j \sim \mathrm{Unif}(P)$) and $N$ i.i.d. uniform character evaluations $Y'_j = \chi(\det M_{T'}(x_{p'_j}))$ ($p'_j \sim \mathrm{Unif}(P)$), and outputs a guess for $H_0$ vs. $H_1$.

Then the distinguishing advantage of **any** (even computationally unbounded) estimator $\mathcal{A}(Y_1, \dots, Y_N, Y'_1, \dots, Y'_N)$ satisfies
$$
\operatorname{Adv}(\mathcal{A}) \le 2\sqrt{\frac{(d - 1) N}{|P|}} + \frac{8}{|P| \rho_{n,q}}. \tag{4.1}
$$
In particular, achieving constant advantage $\delta > 0$ requires
$$
N = \Omega\!\left(\frac{\delta^2 |P|}{d - 1}\right) = \Omega\!\left(\frac{\delta^2 q^{n-1}}{d - 1}\right)
$$
samples (and $N = \Omega(\delta^2 q^{n-1})$ for the quadratic character $d = 2$).

*Proof.* For a fixed tensor $T$, let $P_T$ denote the probability distribution of $Y = \chi(\det M_T(x_p))$ for $p \sim \mathrm{Unif}(P)$, supported on $\{0\} \cup \mu_d$. Write $\pi_*(T) = \Pr_{p}(Y = 0) = 1 - \rho(T)$ and $\pi_k(T) = \Pr_p(Y = \zeta_d^k)$ for $k \in \{0, \dots, d-1\}$, where $\rho(T) := \frac{1}{|P|}\#\{p \in P : \det M_T(x_p) \ne 0\}$. Let $P_{\mathrm{avg}}(T)$ denote the symmetrized distribution that assigns mass $\pi_*(T)$ to $0$ and equal mass $\rho(T)/d$ to each $\zeta_d^k$.

Crucially, $P_{\mathrm{avg}}(g \cdot T) = P_{\mathrm{avg}}(T)$ for every $g \in G$, because $x \mapsto g_1^T x$ permutes $P$ and $\det M_{g \cdot T}(x) = 0 \iff \det M_T(g_1^T x) = 0$. Therefore, under both $H_0$ and $H_1$, replacing $P_{T'}^{\otimes N}$ by $P_{\mathrm{avg}}(T)^{\otimes N}$ yields the **exact same** joint distribution $(P_T^{\otimes N}, P_{\mathrm{avg}}(T)^{\otimes N})$ (which carries zero information about $H_0$ vs. $H_1$). By the triangle inequality for total variation distance and the fact that $T' = g \cdot T$ has the same marginal distribution as $T$,
$$
\operatorname{Adv}(\mathcal{A}) \le 2 \, \mathbb{E}_T\!\left[ d_{\mathrm{TV}}\!\left(P_T^{\otimes N},\, P_{\mathrm{avg}}(T)^{\otimes N}\right) \right]. \tag{4.2}
$$

To bound $\mathrm{KL}(P_T \,\|\, P_{\mathrm{avg}}(T))$ for a fixed $T$ with $\rho(T) > 0$, use $\mathrm{KL}(P \,\|\, Q) \le \chi^2(P \,\|\, Q)$:
$$
\mathrm{KL}(P_T \,\|\, P_{\mathrm{avg}}(T)) \le \sum_{k=0}^{d-1} \frac{\big(\pi_k(T) - \rho(T)/d\big)^2}{\rho(T)/d} = \frac{d}{\rho(T)} \sum_{k=0}^{d-1} \Big(\pi_k(T) - \frac{\rho(T)}{d}\Big)^2.
$$
The discrete Fourier coefficients of $(\pi_0(T), \dots, \pi_{d-1}(T))$ on $\mathbb{Z}/d\mathbb{Z}$ are $\sum_{k=0}^{d-1} \pi_k(T) \zeta_d^{rk} = \frac{1}{|P|}\widetilde{\Sigma}_{\chi^r}(T)$ for $r = 1, \dots, d-1$ (and $\rho(T)$ for $r = 0$). By Parseval's identity on $\mathbb{Z}/d\mathbb{Z}$,
$$
\sum_{k=0}^{d-1} \Big(\pi_k(T) - \frac{\rho(T)}{d}\Big)^2 = \frac{1}{d} \sum_{r=1}^{d-1} \left|\frac{\widetilde{\Sigma}_{\chi^r}(T)}{|P|}\right|^2,
$$
and hence
$$
\mathrm{KL}\!\left(P_T^{\otimes N} \,\big\|\, P_{\mathrm{avg}}(T)^{\otimes N}\right) = N \cdot \mathrm{KL}(P_T \,\|\, P_{\mathrm{avg}}(T)) \le \frac{N}{\rho(T) |P|^2} \sum_{r=1}^{d-1} \left|\widetilde{\Sigma}_{\chi^r}(T)\right|^2. \tag{4.3}
$$

Now let $\mathcal{E} = \{T : \rho(T) \ge \rho_{n,q}/2\}$. Since $\mathbf{1}_{\det M_T(x_p) \ne 0}$ ($p \in P$) are pairwise independent Bernoulli($\rho_{n,q}$) random variables, $\operatorname{Var}_T(\rho(T)) = \frac{\rho_{n,q}(1 - \rho_{n,q})}{|P|}$, so Chebyshev's inequality gives
$$
\Pr(\mathcal{E}^c) \le \frac{\operatorname{Var}_T(\rho(T))}{(\rho_{n,q}/2)^2} = \frac{4(1 - \rho_{n,q})}{|P|\rho_{n,q}} \le \frac{4}{|P|\rho_{n,q}}.
$$
On the event $\mathcal{E}$, Pinsker's inequality $d_{\mathrm{TV}}(P, Q) \le \sqrt{\frac{1}{2}\mathrm{KL}(P \,\|\, Q)}$ combined with (4.3) gives
$$
d_{\mathrm{TV}}\!\left(P_T^{\otimes N},\, P_{\mathrm{avg}}(T)^{\otimes N}\right) \le \sqrt{\frac{N}{\rho_{n,q} |P|^2} \sum_{r=1}^{d-1} \left|\widetilde{\Sigma}_{\chi^r}(T)\right|^2}.
$$
Taking expectations over $T$, applying Jensen's inequality $\mathbb{E}[\sqrt{Z}] \le \sqrt{\mathbb{E}[Z]}$, and invoking Theorem 2.1 ($\mathbb{E}_T[|\widetilde{\Sigma}_{\chi^r}(T)|^2] = |P|\rho_{n,q}$ for every $r \in \{1, \dots, d-1\}$, since each $\chi^r$ is nontrivial and $(\chi^r)^n = 1$):
$$
\mathbb{E}_T\!\left[ d_{\mathrm{TV}}\!\left(P_T^{\otimes N},\, P_{\mathrm{avg}}(T)^{\otimes N}\right) \right] \le \Pr(\mathcal{E}^c) + \sqrt{\frac{N}{\rho_{n,q} |P|^2} \cdot (d - 1)|P|\rho_{n,q}} \le \frac{4}{|P|\rho_{n,q}} + \sqrt{\frac{(d - 1) N}{|P|}}.
$$
Substituting this into (4.2) yields (4.1), and hence achieving advantage $\delta > 0$ (for $|P|\rho_{n,q} \ge 16/\delta$) requires $N = \Omega(\delta^2 |P| / (d - 1)) = \Omega(\delta^2 q^{n-1}/(d - 1))$. $\blacksquare$

### 4.2 Sub-Exponential Kummer-Charge Reading in Input Size $N = n^3$

**Proposition 4.2 (Unconditional $O(n^\omega q^{n-1})$-time Kummer reader).** Let $n \ge 3$, $q$ a prime power, and $\chi$ a nontrivial multiplicative character of $\mathbb{F}_q^\times$ with $\chi^n = 1$. Given an isomorphic pair $(T, T' = g \cdot T)$ where $T$ is uniform in $\mathbb{F}_q^{n \times n \times n}$, direct evaluation of the projective sums $\widetilde{\Sigma}_\chi^{(1)}(T)$ and $\widetilde{\Sigma}_\chi^{(1)}(T')$:
1. runs in deterministic time $O(n^\omega q^{n-1})$ field operations (where $\omega < 2.372$ is the matrix multiplication exponent, or $O(n^3 q^{n-1})$ via Gaussian elimination), which is $2^{O(N^{1/3} \log q)}$—**sub-exponential** in the tensor input size $N = n^3$;
2. succeeds in outputting $\chi(\det g_2 \det g_3)$ with probability at least $0.32$ over uniform $T$ (and asymptotically $\ge 1/3 - o(1)$ for $\chi^2 = 1$, $\ge 1/2 - o(1)$ for $\chi^2 \ne 1$), without any $\mathrm{TI}$ oracle and without recovering the transporter $g$.

*Proof.* Computing $\widetilde{\Sigma}_\chi(T) = \sum_{p \in P} \chi(\det M_T(x_p))$ evaluates $|P| = (q^n - 1)/(q - 1) = O(q^{n-1})$ determinants of $n \times n$ matrices over $\mathbb{F}_q$, each taking $O(n^\omega)$ field operations. Whenever $\widetilde{\Sigma}_\chi(T) \ne 0$ (which occurs with probability $\ge 0.32$ by Corollary 2.5), $\widetilde{\Sigma}_\chi(T')/\widetilde{\Sigma}_\chi(T) = \chi(\det g_2 \det g_3)$ by Proposition 1.1(1). $\blacksquare$

This establishes a clean complexity-theoretic picture for the Kummer part of $\mathrm{TI}_{\mathrm{SL}}$:
- **Upper bound:** $O(n^\omega q^{n-1}) = 2^{O(N^{1/3} \log q)}$ deterministic time on $\ge 32\%$ of uniform tensors ($n \ge 3$) via $\Sigma_\chi$, beating generic $q^{\Theta(n^2)} = 2^{\Theta(N^{2/3} \log q)}$ transporter search.
- **Lower bounds on the $\Sigma_\chi$ route:** Exact evaluation of $\Sigma_\chi(T)$ is $\mathsf{\#P}$-hard and requires $2^{\Omega(n)} = 2^{\Omega(N^{1/3})}$ time under $\mathrm{ETH}$ (for fixed $q \ge 3$); Monte Carlo approximation of $\Sigma_\chi$ requires $\Omega(q^{n-1}/(d-1))$ samples unconditionally; and oracle-free polynomial-time evaluation breaks $\mathrm{PRA}(2)$.
- **What remains open:** Because $\mathrm{KUM}_\chi \in \mathsf{FP}^{\mathsf{NP}}$, our lower bounds do not rule out an algorithm (especially one with a $\mathrm{TI}$ oracle) that computes $\mathrm{KUM}_\chi(T, T')$ *without* evaluating $\Sigma_\chi(T)$, nor do they settle whether $\Sigma_\chi(T)$ is worst-case-to-average-case random self-reducible over all of $\mathbb{F}_q^{n \times n \times n}$.

---

## 5. Computational Verification

All exact identities and bounds were independently verified by a companion Python script (`verify_track5.py`):

1. **Three-mode Kummer transformation law (Prop. 1.1):** Tested across $(n, q, d) \in \{(2,3,2), (2,5,2), (3,4,3), (3,7,3), (4,3,2), (4,5,4)\}$ (including the non-prime field $\mathbb{F}_4$) on 255 total mode-tensor checks; all 255 matched $\Sigma_\chi^{(m)}(g \cdot T) = \chi(\prod_{j \ne m} \det g_j)\Sigma_\chi^{(m)}(T)$ to $< 1.5 \times 10^{-14}$.
2. **$\mathrm{GL}_n(\mathbb{F}_q)$ trace sum (Lem. 2.3):** Exhaustively verified $\sum_{M \in \mathrm{GL}_n(\mathbb{F}_q)} \psi(\operatorname{tr}(M)) = (-1)^n q^{\binom{n}{2}}$ for $\mathrm{GL}_1(\mathbb{F}_3)$, $\mathrm{GL}_1(\mathbb{F}_5)$, $\mathrm{GL}_2(\mathbb{F}_2)$, $\mathrm{GL}_2(\mathbb{F}_3)$, $\mathrm{GL}_2(\mathbb{F}_5)$, and $\mathrm{GL}_3(\mathbb{F}_2)$.
3. **Exhaustive 2nd and 4th moments ($n = 2, q = 3$):** Over all $3^8 = 6{,}561$ tensors in $\mathbb{F}_3^{2 \times 2 \times 2}$:
   - $\mathbb{E}[\widetilde{\Sigma}_\chi] = 0$ (exact),
   - $\mathbb{E}[|\widetilde{\Sigma}_\chi|^2] = 2.37037037 = 4 \cdot \frac{2}{3} \cdot \frac{8}{9}$ (diff $4.44 \times 10^{-16}$),
   - $\mathbb{E}[|\widetilde{\Sigma}_\chi|^4] = 21.33333333 = C_1 + C_{2a} + C_{2b} + C_{2c}$ (diff $3.55 \times 10^{-15}$),
   - $\Pr(\Sigma_\chi \ne 0) = 1728 / 6561 = 0.263374$.
4. **Weil roots of $L(s, \Phi_\lambda)$ (Thm. 2.4):** Verified $|\alpha_1| = |\alpha_2| = \sqrt{q}$ to $< 10^{-9}$ for all $\lambda \in \mathbb{F}_q \setminus \{0, 1\}$ over $\mathbb{F}_3$ ($d=2$), $\mathbb{F}_4$ ($d=3$), $\mathbb{F}_5$ ($d=2$), and $\mathbb{F}_7$ ($d=3$).
5. **Empirical moments and nonvanishing rates vs. theoretical bounds (Thm. 2.1, Cor. 2.5):**

| $(n, q, d)$ | Samples $B$ | Emp. $\mathbb{E}[\|\widetilde{\Sigma}_\chi\|^2]$ | Exact $\|P\|\rho_{n,q}$ | Emp. $R$ | Theo. UB on $R$ | Emp. $\Pr(\Sigma_\chi \ne 0)$ | PZ LB ($1/R_{\mathrm{UB}}$) |
|---|---:|---:|---:|---:|---:|---:|---:|
| $(2, 3, 2)$ | 10,000 | 2.40 | 2.37 | 3.744 | — ($n=2$) | 0.2671 | — ($\approx 1/q = 0.333$) |
| $(2, 5, 2)$ | 10,000 | 4.66 | 4.61 | 5.362 | — ($n=2$) | 0.1865 | — ($\approx 1/q = 0.200$) |
| $(2, 7, 2)$ | 10,000 | 6.56 | 6.72 | 7.474 | — ($n=2$) | 0.1338 | — ($\approx 1/q = 0.143$) |
| $(3, 4, 3)$ | 10,000 | 14.58 | 14.53 | 2.154 | 2.740 | 0.6783 | 0.3650 |
| $(3, 7, 3)$ | 4,000 | 47.70 | 47.72 | 1.997 | 2.643 | 0.7250 | 0.3784 |
| $(4, 3, 2)$ | 5,000 | 22.20 | 22.54 | 3.001 | 3.084 | 0.7464 | 0.3242 |
| $(4, 5, 2)$ | 2,000 | 119.10 | 118.66 | 2.999 | 3.034 | 0.8080 | 0.3296 |
| $(4, 5, 4)$ | 2,000 | 119.85 | 118.66 | 2.013 | 2.041 | 0.9400 | 0.4900 |

6. **Exact $\#q\text{-COL} \to \Sigma_\chi(T)$ reduction (Thm. 3.1):** Verified exact equality (3.1) on $P_2$, $P_3$, $K_3$ over $\mathbb{F}_3$ ($d=2$, both minimal and padded) and $P_2$ over $\mathbb{F}_4$ ($d=3$).

---

## References

- X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, *Matrix space isomorphism and tensor isomorphism*, arXiv:2306.03135 (Open Question 1.9).
- J. Fulman, *Cycle indices for the finite classical groups*, J. Group Theory **2** (1999), 251–289.
- R. Impagliazzo, R. Paturi, F. Zane, *Which problems have strongly exponential complexity?*, J. Comput. Syst. Sci. **63** (2001), 512–530.
- F. Jaeger, D. L. Vertigan, D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Philos. Soc. **108** (1990), 35–53.
- Z. Ji, Y. Qiao, F. Song, A. Yun, *General linear group action on tensors: a candidate for post-quantum cryptography*, TCC 2019, arXiv:1906.04330.
- J. P. S. Kung, *The cycle structure of a linear transformation over a finite field*, Linear Algebra Appl. **36** (1981), 141–155.
- R. Stong, *Some asymptotic results on finite vector spaces*, Adv. in Appl. Math. **9** (1988), 167–199.
- S. Toda, *PP is as hard as the polynomial-time hierarchy*, SIAM J. Comput. **20** (1991), 865–877.
- A. Weil, *On some exponential sums*, Proc. Natl. Acad. Sci. USA **34** (1948), 204–207.

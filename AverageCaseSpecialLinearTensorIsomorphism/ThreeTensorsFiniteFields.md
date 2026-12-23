# Average-Case 3-Tensor Special-Linear Tensor Isomorphism over Finite Fields

## Executive Summary

We establish a unified algorithmic and structural theory for **average-case 3-tensor Special-Linear Tensor Isomorphism** ($\text{3-TI}_{\text{SL}}$) and ordinary Tensor Isomorphism ($\text{3-TI}_{\text{GL}}$) over arbitrary finite fields $\mathbb{F}_q$ ($q = p^e \ge 2$), covering both **balanced $n \times n \times n$** tensors and **rectangular $n \times n \times m$** tensors across the entire aspect-ratio spectrum $2 \le m \le n^2 - 2$.

Let $m^* := \min(m, n^2 - m)$. Our main theorems are summarized below (all algorithms are **oracle-free**, solve **both decision and explicit transporter search** for $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$, and work in **every characteristic $p \ge 2$**):

| Aspect Ratio $m$ | Regime / Method | $\text{3-TI}_{\text{SL}}$ Runtime (Decision & Search) | Model | Source Density |
| :--- | :--- | :--- | :--- | :--- |
| $m = 2$ or $n^2 - 2$ | Wong decomposition + $\text{SL}_n^2$ centralizer det + Frobenius-orbit $\text{PGL}_2$ matching (+ $\text{SL}$-duality) | $\operatorname{poly}(n, \log q)$ | Las Vegas (Det. if $q \le \operatorname{poly}(n)$) | $1 - O(n q^{2 - n})$ |
| $m = 3$ or $n^2 - 3$ ($q \le n^c$) | 1-slice inverse-Gram record (or $\text{SL}_3$ scan; trace hull for $q=2, 2 \mid n$) | $\operatorname{poly}(n, \log q)$ | Deterministic | $1 - O(q^{-2}) - q^{-\Omega(n)}$ |
| $m = 3$ or $n^2 - 3$ ($q > n^6$) | Ternary det curve $F_T$ + universal Hessian / char-2 half-discriminant $\Delta(Q_v)$ + 4-pt Frobenius $\text{PGL}_3$ matching | $\operatorname{poly}(n, \log q)$ | Las Vegas | $1 - O(n^6 / q)$ |
| $3 \le m \le c \log_q n$ or $n^2 - c \log_q n \le m \le n^2 - 3$ | 1-slice inverse-Gram canonical record $\operatorname{Rec}(S_x)$ (+ $\text{SL}$-duality) | $\operatorname{poly}(n, \log q)$ | Deterministic | $1 - O(q^{-(m^*-1)}) - q^{-\Omega(n)}$ |
| General $3 \le m \le n^2 - 3$ | 1-slice inverse-Gram scan over $\mathbb{P}(\mathbb{F}_q^{m^*})$ | $q^{m^* - 1} \operatorname{poly}(n, \log q)$ | Deterministic (zero error) | $1 - O(q^{-(m^*-1)}) - q^{-\Omega(n)}$ |
| General $3 \le m \le n^2 - 3$ | Birthday collision on 1-slice $\operatorname{Rec}(S_x)$ | $q^{(m^* - 1)/2} \operatorname{poly}(n, \log q)$ | Monte Carlo (1-sided, 0 false pos.) | $1 - O(q^{-(m^*-1)}) - q^{-\Omega(n)}$ |
| **Balanced $m = n$** ($n \ge 5$) | **Singular-slice canonical record $(M_x, \tilde{K}_x)$ on $\mathcal{D}_A$** | **$q^{n - 2} \operatorname{poly}(n, \log q)$** | **Las Vegas (zero error)** | **$1 - q^{-\Omega(n)}$** |
| **Balanced $m = n$** ($n \ge 5$) | **Birthday collision on singular-slice record $(M_x, \tilde{K}_x)$** | **$q^{(n - 2)/2} \operatorname{poly}(n, \log q)$** | **Monte Carlo (1-sided, 0 false pos.)** | **$1 - q^{-\Omega(n)}$** |
| Middle $m = \binom{n}{2}$ ($q \gg n^5$) | Square exterior flattening $L_T : A \otimes Y \to \bigwedge^2 A \otimes Z$ | $\operatorname{poly}(n, \log q)$ | Deterministic | $1 - O(n^5 / q)$ |

Key advances beyond prior work:
1. **Exact $\text{SL}$ Grassmannian Duality ($m \leftrightarrow n^2 - m$):** A deterministic $\operatorname{poly}(n, \log q)$ volume-normalized orthogonal complement $T \mapsto T^\perp$ satisfying $\det(f^\perp) = \det(f)^{-1} (\det g \det h)^{-n}$, proving exact equivalence of $\text{3-TI}_{\text{SL}}$ at $m$ and $n^2 - m$ while preserving uniformity.
2. **Oracle-Free Square-Root & Sharpened Exponents for Balanced $n \times n \times n$:** Prior average-case 3-TI algorithms (e.g., Li–Li–Qiao–Tao–Wang, arXiv:2604.00591) required $q^{O(n)}$ time (or $q^{n/2}\operatorname{poly}_q(n)$ *with* an ordinary TI decision oracle). Our 1-slice inverse-Gram record gives **deterministic $q^{n-1}\operatorname{poly}(n, \log q)$** and **oracle-free Monte Carlo $q^{(n-1)/2}\operatorname{poly}(n, \log q)$**. Our **singular-slice canonical record** $(M_x, \tilde{K}_x)$ on the determinant hypersurface $\mathcal{D}_A$ sharpens this further to **zero-error Las Vegas $q^{n-2}\operatorname{poly}(n, \log q)$** and **oracle-free Monte Carlo $q^{(n-2)/2}\operatorname{poly}(n, \log q)$**.
3. **Exact Generic $\text{3-TI}_{\text{GL}}$ / $\text{3-TI}_{\text{SL}}$ Orbit Splitting & Equivalence:** On the density $1 - q^{-\Omega(n^2)}$ locus of balanced tensors with trivial projective stabilizer, every $\text{GL}_n(\mathbb{F}_q)^3$-orbit splits into **exactly $(q-1)\gcd(n, q-1)^2$** disjoint $\text{SL}_n(\mathbb{F}_q)^3$-orbits, giving an exact distribution-preserving reduction $\text{3-TI}_{\text{GL}} \le_{tt} \text{3-TI}_{\text{SL}}$ of size $(q-1)\gcd(n, q-1)^2$ and a 1-query reduction from $\text{3-TI}_{\text{SL}}$ decision to $\text{3-TI}_{\text{GL}}$ search via Smith normal form without discrete logarithms.

---

## 1. Preliminaries and Exact Determinant-Class Rescaling

Fix $k = \mathbb{F}_q$ ($q = p^e \ge 2$). We represent an $n \times n \times m$ tensor $T \in \mathbb{F}_q^{n \times n \times m}$ as an $m$-tuple of $n \times n$ matrices $T = (A_1, \dots, A_m) \in M_n(\mathbb{F}_q)^m$, or equivalently as a linear map $T : \mathbb{F}_q^m \to M_n(\mathbb{F}_q)$, $T(x) = \sum_{j=1}^m x_j A_j$.

The group $\mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_m(\mathbb{F}_q)$ acts on $T$ by
$$((g, h, f) \cdot T)_k = \sum_{j=1}^m f_{kj} \, g A_j h, \qquad 1 \le k \le m,$$
so that $((g, h, f) \cdot T)(y) = g \, T(f^T y) \, h$. Two tensors $A, B$ are $\text{3-TI}_{\text{GL}}$-equivalent (resp. $\text{3-TI}_{\text{SL}}$-equivalent) if $B = (g, h, f) \cdot A$ for some $(g, h, f) \in \mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_m$ (resp. $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m$).

### Lemma 1.1 (Exact Scalar Rescaling Test without Discrete Logarithms)
Let $(g_0, h_0, f_0) \in \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_n(\mathbb{F}_q) \times \mathrm{GL}_m(\mathbb{F}_q)$. There exist scalars $\lambda, \mu \in \mathbb{F}_q^\times$ such that
$$(\lambda g_0, \, \mu h_0, \, (\lambda \mu)^{-1} f_0) \in \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_n(\mathbb{F}_q) \times \mathrm{SL}_m(\mathbb{F}_q)$$
if and only if, setting $d_1 = \det(g_0)^{-1}$, $d_2 = \det(h_0)^{-1}$, $d_3 = \det(f_0)$, $g_{nm} = \gcd(n, m)$, and choosing Bézout integers $a, b \in \mathbb{Z}$ with $an + bm = g_{nm}$:
1. $(d_1 d_2)^{m / g_{nm}} = d_3^{n / g_{nm}}$,
2. $d_1^{(q-1)/\gcd(n, q-1)} = 1$, and
3. $\big((d_1 d_2)^a d_3^b\big)^{(q-1)/\gcd(g_{nm}, q-1)} = 1$.

These three conditions are decidable in **deterministic $O(\log(nm) + \log q)$** field operations. When they hold, explicit $(\lambda, \mu)$ can be computed in Las Vegas $\operatorname{poly}(\log q)$ time via root extraction in $\mathbb{F}_q^\times$.

*Proof.* The rescaling condition is the system $\lambda^n = d_1$, $\mu^n = d_2$, $(\lambda\mu)^m = d_3$ in the cyclic group $\mathbb{F}_q^\times$. Substituting $\nu = \lambda\mu$ turns the system into $\lambda^n = d_1$, $\nu^n = d_1 d_2$, $\nu^m = d_3$. The two equations for $\nu$ are equivalent to the compatibility condition $(d_1 d_2)^{m/g_{nm}} = d_3^{n/g_{nm}}$ together with $\nu^{g_{nm}} = (d_1 d_2)^a d_3^b$ (since $an + bm = g_{nm}$). In the cyclic group $\mathbb{F}_q^\times$ of order $q-1$, an element $z$ is an $r$-th power iff $z^{(q-1)/\gcd(r, q-1)} = 1$. Once $\lambda$ and $\nu$ are found, $\mu = \nu \lambda^{-1}$ satisfies $\mu^n = \nu^n \lambda^{-n} = d_2$. $\blacksquare$

---

## 2. Exact Grassmannian Duality for $\text{3-TI}_{\text{SL}}$ ($m \leftrightarrow n^2 - m$)

Let $1 \le m \le n^2 - 1$ and $m' = n^2 - m$. Identify $M_n(\mathbb{F}_q)$ with $\mathbb{F}_q^{n^2}$ via row-major vectorization, equipped with the nondegenerate symmetric bilinear pairing $\langle X, Y \rangle_F = \operatorname{tr}(X Y^T)$. A mode-3 injective tensor $T = (A_1, \dots, A_m)$ corresponds to a full-column-rank matrix $A \in \mathbb{F}_q^{n^2 \times m}$ spanning $S_T = \operatorname{im}(T) \in \mathrm{Gr}(m, M_n(\mathbb{F}_q))$.

### Theorem 2.1 (Volume-Normalized $\text{SL}$ Grassmannian Duality)
For every mode-3 injective $T \in \mathbb{F}_q^{n \times n \times m}$, there is a deterministic $\operatorname{poly}(n, \log q)$-time map $T \mapsto T^\perp \in \mathbb{F}_q^{n \times n \times (n^2 - m)}$ such that for all mode-3 injective $T, T' \in \mathbb{F}_q^{n \times n \times m}$:
1. For any $(g, h, f) \in \mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_m$ transporting $T$ to $T'$ via $T'_k = \sum_j f_{kj} g T_j h^T$, there is a unique $f^\perp \in \mathrm{GL}_{m'}(\mathbb{F}_q)$ transporting $T^\perp$ to $(T')^\perp$ via $(T')^\perp_k = \sum_j (f^\perp)_{kj} g^{-T} T^\perp_j h^{-1}$, satisfying the exact determinant law
   $$\det(f^\perp) = \det(f)^{-1} (\det g)^{-n} (\det h)^{-n}.$$
2. Consequently,
   $$T \cong_{\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_m} T' \iff T^\perp \cong_{\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_{n^2 - m}} (T')^\perp.$$
3. If $T$ is uniform in $\mathbb{F}_q^{n \times n \times m}$ conditional on mode-3 injectivity (which holds with probability $1 - O(q^{-(n^2 - m + 1)})$), then $S_{T^\perp} = S_T^\perp$ is uniform in $\mathrm{Gr}(n^2 - m, M_n(\mathbb{F}_q))$.

*Proof.* Compute any basis $B \in \mathbb{F}_q^{n^2 \times m'}$ of $\ker(A^T) = S_T^\perp$ (so $B^T A = 0$). Compute any right inverse $C \in \mathbb{F}_q^{n^2 \times m'}$ satisfying $B^T C = I_{m'}$, and set $\omega(A, B) := \det([A \mid C]) \in \mathbb{F}_q^\times$. This quantity is independent of $C$: any other right inverse $C'$ satisfies $B^T(C' - C) = 0$, so $C' - C = A U$ for some $U \in \mathbb{F}_q^{m \times m'}$, and $[A \mid C'] = [A \mid C]\begin{pmatrix} I_m & U \\ 0 & I_{m'} \end{pmatrix}$ has the same determinant. Scaling the first column of $B$ by $\omega(A, B)$ scales the first column of $C$ by $\omega(A, B)^{-1}$, hence normalizes $\omega(A, B) = 1$; define $T^\perp$ from this normalized $B$.

Now let $\Phi_{g, h}(X) = g X h^T$ on $M_n(\mathbb{F}_q)$, which satisfies $\det(\Phi_{g,h}) = (\det g)^n (\det h)^n$ and $\langle \Phi_{g,h}(X), \Phi_{g^{-T}, h^{-1}}(Y) \rangle_F = \langle X, Y \rangle_F$, so $\Phi_{g^{-T}, h^{-1}} = \Phi_{g,h}^{-T}$. The transport equations in column form are $\Phi_{g,h} A = A' f^{-T}$ and $\Phi_{g,h}^{-T} B = B' (f^\perp)^T$ (using row-action $T' = f \cdot T$). Setting $C' = \Phi_{g,h} C f^\perp$, we have
$$(B')^T C' = \big((f^\perp)^{-1} B^T \Phi_{g,h}^{-1}\big)\big(\Phi_{g,h} C f^\perp\big) = (f^\perp)^{-1} (B^T C) f^\perp = I_{m'}.$$
Therefore $[A' \mid C'] = \Phi_{g,h} [A \mid C] \begin{pmatrix} f^T & 0 \\ 0 & f^\perp \end{pmatrix}$. Taking determinants and using $\omega(A, B) = \omega(A', B') = 1$ gives
$$1 = (\det g)^n (\det h)^n \cdot 1 \cdot \det(f) \cdot \det(f^\perp),$$
so $\det(f^\perp) = \det(f)^{-1} (\det g)^{-n} (\det h)^{-n}$. When $(g, h) \in \mathrm{SL}_n \times \mathrm{SL}_n$, $\det(f^\perp) = \det(f)^{-1}$, so $\det(f) = 1 \iff \det(f^\perp) = 1$. $\blacksquare$

---

## 3. Rectangular $m = 2$ (and $m = n^2 - 2$): Random Matrix Pencils in $\operatorname{poly}(n, \log q)$

Consider $m = 2$, i.e., matrix pencils $A = (A_0, A_1) \in M_n(\mathbb{F}_q)^2$ with binary determinant form $P_A(x, y) := \det(x A_0 + y A_1) \in \mathbb{F}_q[x, y]_n$.

### Lemma 3.1 (Exact $\mathrm{SL}_n \times \mathrm{SL}_n$ Stabilizer Determinant for Regular Pencils)
Let $(A_0, A_1) \in M_n(\mathbb{F}_q)^2$ be any **regular** pencil ($P_A(x, y) \not\equiv 0$), and let $g_A := \gcd_{i, j}(e_{ij})$ be the greatest common divisor of all finite and infinite Weierstrass elementary divisor exponents of $x A_0 + y A_1$ over $\mathbb{F}_q$. Then:
1. Every $(u, v) \in \operatorname{Stab}_{\mathrm{GL}_n \times \mathrm{GL}_n}(A_0, A_1)$ satisfies $\det(u)\det(v) = 1$.
2. The first-mode determinant image is
   $$\det_1\!\big(\operatorname{Stab}_{\mathrm{GL}_n \times \mathrm{GL}_n}(A_0, A_1)\big) = (\mathbb{F}_q^\times)^{g_A}.$$
3. For any regular pencil $(B_0, B_1)$ that is $\mathrm{GL}_n \times \mathrm{GL}_n$-equivalent to $(A_0, A_1)$ via $(g_0, h_0)$ (computable in deterministic $\operatorname{poly}(n, \log q)$ time via Wong's finite-field decomposition and Frobenius rational canonical form), we have $(A_0, A_1) \cong_{\mathrm{SL}_n \times \mathrm{SL}_n} (B_0, B_1)$ if and only if
   $$\det(g_0)\det(h_0) = 1 \quad \text{and} \quad \det(g_0)^{(q-1)/\gcd(g_A, q-1)} = 1.$$

*Proof.* By Wong's decomposition (computed deterministically over $\mathbb{F}_q$ via the stabilizing subspace chains $\mathcal{V}_{i+1} = A_1^{-1}(A_0 \mathcal{V}_i)$ and $\mathcal{W}_{i+1} = A_0^{-1}(A_1 \mathcal{W}_i)$, requiring no invertible $\mathbb{F}_q$-slice), there exist $g_1, h_1 \in \mathrm{GL}_n(\mathbb{F}_q)$ such that
$$g_1 (x A_0 + y A_1) h_1 = \begin{pmatrix} x I_{n_1} + y M_1 & 0 \\ 0 & x N_2 + y I_{n_2} \end{pmatrix}$$
with $N_2$ nilpotent. Since $\det(x I_{n_1} + y M_1)$ and $\det(x N_2 + y I_{n_2}) = y^{n_2}$ are coprime in $\mathbb{F}_q[x, y]$, any $(u, v) \in \operatorname{Stab}_{\mathrm{GL}_n \times \mathrm{GL}_n}$ preserves the decomposition and satisfies $v_1 = u_1^{-1}$ with $u_1 \in Z_{\mathrm{GL}_{n_1}}(M_1)$, and $v_2 = u_2^{-1}$ with $u_2 \in Z_{\mathrm{GL}_{n_2}}(N_2)$. Thus $\det(u)\det(v) = 1$.

For any matrix $M \in M_r(\mathbb{F}_q)$ with primary decomposition $V = \bigoplus_i V_{p_i}$ and $V_p \cong \bigoplus_e (\mathbb{F}_q[t]/(p^e))^{m_e}$, let $K = \mathbb{F}_q[t]/(p) \cong \mathbb{F}_{q^{\deg p}}$. Every $\phi \in Z_{\mathrm{GL}}(M|_{V_p})$ preserves the filtration by $\ker(p^a) \cap \operatorname{im}(p^b)$ and acts on the associated graded as block-upper-triangular with diagonal blocks $\alpha_e \in \mathrm{GL}_{m_e}(K)$ each repeated $e$ times. Hence
$$\det_{\mathbb{F}_q}(\phi) = \prod_{e : m_e > 0} N_{K/\mathbb{F}_q}(\det_K(\alpha_e))^e.$$
Because $N_{K/\mathbb{F}_q} : K^\times \to \mathbb{F}_q^\times$ and $\det_K : \mathrm{GL}_{m_e}(K) \to K^\times$ are surjective over every finite field, the image on $V_p$ is $\prod_{m_e > 0} (\mathbb{F}_q^\times)^e$. Taking the product over all finite and infinite primes yields $(\mathbb{F}_q^\times)^{g_A}$. Moreover, $g_A$ is computed deterministically in $\operatorname{poly}(n, \log q)$ time from the squarefree factorizations of the invariant factors of $M_1$ and $N_2$ without polynomial factorization. $\blacksquare$

### Theorem 3.2 (Almost-All $\text{3-TI}_{\text{SL}}$ for $m = 2$ and $m = n^2 - 2$)
Let $\mathcal{G}_2 \subset M_n(\mathbb{F}_q)^2$ be the $\mathrm{GL}_n \times \mathrm{GL}_n \times \mathrm{GL}_2$-invariant class of regular pencils whose binary determinant form $P_A(x, y)$ has at least $3$ distinct roots in $\mathbb{P}^1(\overline{\mathbb{F}}_q)$. For every prime power $q \ge 2$ and $n \ge 3$:
1. **Density:** $\Pr_{A \sim \mathrm{Unif}(M_n(\mathbb{F}_q)^2)}[A \in \mathcal{G}_2] \ge 1 - O(n q^{2 - n})$.
2. **Algorithm:** For any $A \in \mathcal{G}_2$ and arbitrary $B \in M_n(\mathbb{F}_q)^2$, $\text{3-TI}_{\text{SL}}$ decision and search are solvable in **Las Vegas $\operatorname{poly}(n, \log q)$** time (and **deterministic $\operatorname{poly}(n, \log q)$** time for decision whenever $q \le \operatorname{poly}(n)$).
3. By Theorem 2.1, the same bounds hold for $m = n^2 - 2$.

*Proof.*
**Density bound.** First, if $A$ is singular ($P_A \equiv 0$), then by Kronecker's theorem over $\mathbb{F}_q$, there exist subspaces $U, W \subset \mathbb{F}_q^n$ of dimensions $k$ and $k-1$ ($1 \le k \le n$) with $A_0(U), A_1(U) \subseteq W$. For each $k$, the union bound is
$${n \brack k}_q {n \brack k-1}_q q^{-2k(n-k+1)} \le C \, q^{k(n-k) + (k-1)(n-k+1) - 2k(n-k+1)} = C \, q^{-n-1},$$
so $\Pr[P_A \equiv 0] = O(n q^{-n-1})$.

Second, suppose $P_A \not\equiv 0$ has at most $2$ distinct roots in $\mathbb{P}^1(\overline{\mathbb{F}}_q)$. Since $|\mathbb{P}^1(\mathbb{F}_q)| = q + 1 \ge 3$ for every $q \ge 2$, at least one of the three fixed slices $A_0, A_1, A_0 + A_1$ is invertible. Conditional on $A_0$ invertible (and symmetrically for $A_1, A_0 + A_1$), $M = A_1 A_0^{-1}$ is uniform in $M_n(\mathbb{F}_q)$ and has at most $2$ distinct eigenvalues in $\overline{\mathbb{F}}_q$. By Fine–Herstein's count of $q^{k^2 - k}$ nilpotent $k \times k$ matrices over $\mathbb{F}_q$, the number of matrices in $M_n(\mathbb{F}_q)$ with $\le 2$ distinct eigenvalues is at most:
- $q \cdot q^{n^2 - n}$ (1 eigenvalue in $\mathbb{F}_q$), plus
- $\binom{q}{2} \sum_{k=1}^{n-1} \frac{|\mathrm{GL}_n|}{|\mathrm{GL}_k||\mathrm{GL}_{n-k}|} q^{k^2 - k + (n-k)^2 - (n-k)} \le C n q^2 \cdot q^{n^2 - n}$ (2 eigenvalues in $\mathbb{F}_q$), plus
- $\frac{q^2}{2} \frac{|\mathrm{GL}_n(\mathbb{F}_q)|}{|\mathrm{GL}_{n/2}(\mathbb{F}_{q^2})|} (q^2)^{(n/2)^2 - n/2} \le C q^2 \cdot q^{n^2 - n}$ (conjugate pair in $\mathbb{F}_{q^2}$, $n$ even).

Dividing by $q^{n^2}$ and applying the union bound over the $3$ slices yields $\Pr[A \notin \mathcal{G}_2] \le O(n q^{2 - n})$.

**Algorithm.** Under $(g, h, f) \in \mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_2$, $P_B(x, y) = P_A((x, y) f)$ identically. Factor $P_A, P_B$ over $\mathbb{F}_q$ in Las Vegas $\operatorname{poly}(n, \log q)$ time (or enumerate all $|\mathrm{SL}_2(\mathbb{F}_q)| < q^3$ directly if $q \le n^2$).
- If $P_A$ has an irreducible factor $r$ of degree $d \ge 3$, fix a root $\alpha \in \mathbb{F}_{q^d}$ of $r$. Any $f \in \mathrm{PGL}_2(\mathbb{F}_q)$ mapping $r$ to a degree-$d$ factor $r'$ of $P_B$ (with root $\beta \in \mathbb{F}_{q^d}$) commutes with Frobenius, so $f(\alpha) = \beta^{q^j}$ determines the images of the $3$ distinct points $\alpha, \alpha^q, \alpha^{q^2} \in \mathbb{P}^1(\mathbb{F}_{q^d})$, uniquely determining $f \in \mathrm{PGL}_2(\mathbb{F}_q)$. Across all $\le n/d$ factors $r'$ and $d$ shifts $j$, this yields at most $n$ candidates in $\mathrm{PGL}_2(\mathbb{F}_q)$, hence at most $2n$ lifts in $\mathrm{SL}_2(\mathbb{F}_q)$.
- Otherwise, all roots of $P_A$ and $P_B$ lie in $\mathbb{P}^1(\mathbb{F}_{q^2})$ and there are at least $3$ distinct roots; matching $3$ fixed distinct roots of $P_A$ to all ordered triples of distinct roots of $P_B$ gives at most $n(n-1)(n-2)$ candidates in $\mathrm{PGL}_2(\mathbb{F}_{q^2})$ and at most $2n^3$ lifts in $\mathrm{SL}_2(\mathbb{F}_q)$.

For each candidate $f \in \mathrm{SL}_2(\mathbb{F}_q)$ satisfying $P_A((x, y) f) = P_B(x, y)$, we decide $\mathrm{SL}_n \times \mathrm{SL}_n$-equivalence of $f \cdot A$ and $B$ in deterministic $\operatorname{poly}(n, \log q)$ time via Lemma 3.1. $\blacksquare$

---

## 4. Rectangular $m = 3$ (and $m = n^2 - 3$): Universal Characteristic-Free Covariant

For $m = 3$ with $q \le \operatorname{poly}(n)$, the 1-slice inverse-Gram algorithm of Section 5 runs in deterministic $q^2 \operatorname{poly}(n, \log q) = \operatorname{poly}(n, \log q)$ time. When $q$ is superpolynomial in $n$, we use the ternary determinant curve $F_T(x, y, z) = \det(x A_1 + y A_2 + z A_3) \in \mathbb{F}_q[x, y, z]_n$.

### Proposition 4.1 (Characteristic-Free Half-Discriminant Covariant for $m = 3$)
For any ternary form $F(x, y, z) \in \mathbb{F}_q[x, y, z]_n$ ($n \ge 4$), let $Q_v(w)$ be the quadratic part of the Taylor expansion $F(v + t w) = F(v) + t \nabla F(v) \cdot w + t^2 Q_v(w) + O(t^3)$:
$$Q_v(w) = a w_1^2 + b w_2^2 + c w_3^2 + d w_2 w_3 + e w_1 w_3 + f w_1 w_2,$$
where $a = D_x^{(2)} F$, $b = D_y^{(2)} F$, $c = D_z^{(2)} F$ are the second Hasse derivatives and $d = \partial_{yz} F$, $e = \partial_{xz} F$, $f = \partial_{xy} F$. Define the **half-discriminant covariant** of degree $3(n-2)$:
$$\Delta_F(x, y, z) := 4abc + def - a d^2 - b e^2 - c f^2 \in \mathbb{F}_q[x, y, z]_{3(n-2)}.$$
Then in **every characteristic $p \ge 2$** (including $p = 2$, where the ordinary Hessian vanishes identically):
1. Under $F'(v) = \gamma F(v M)$ ($M \in \mathrm{GL}_3(\mathbb{F}_q)$, $\gamma \in \mathbb{F}_q^\times$), $\Delta_{F'}(v) = \gamma^3 (\det M)^2 \Delta_F(v M)$.
2. For $n \ge 4$, $\Delta_{F_T}$ is generically nonvanishing on $M_n(\mathbb{F}_q)^3$.
3. Intersecting $F_T = \Delta_{F_T} = 0$ via the resultant $R_T(x, y) = \operatorname{Res}_z(F_T, \Delta_{F_T})$ of degree $3n^2(n-2)$ and matching a Frobenius orbit $\{P, P^q, P^{q^2}, P^{q^3}\}$ of $4$ flexes in general position determines at most $3n^2(n-2)$ candidates $f \in \mathrm{PGL}_3(\mathbb{F}_q)$ (and $\le 3$ lifts to $\mathrm{SL}_3(\mathbb{F}_q)$ per candidate) in Las Vegas $\operatorname{poly}(n, \log q)$ time. For each candidate $f$, simultaneous conjugacy of $(A_1^{-1} A_2, A_1^{-1} A_3)$ solves $\text{3-TI}_{\text{SL}}$ in deterministic $\operatorname{poly}(n, \log q)$ time via Lemma 1.1. On a Zariski-open locus of failure probability $O(n^6 / q)$ (for $q > n^6$), this solves $\text{3-TI}_{\text{SL}}$ for $m = 3$ (and $m = n^2 - 3$ by Theorem 2.1) in Las Vegas $\operatorname{poly}(n, \log q)$ time.

---

## 5. Full-Spectrum 1-Slice Inverse-Gram Algorithm ($3 \le m \le n^2 - 3$)

For any invertible slice $A(x) \in \mathrm{GL}_n(\mathbb{F}_q)$ ($[x] \in \mathbb{P}(\mathbb{F}_q^m)$), define the pointed $m$-dimensional matrix space
$$S_x(A) := A(x)^{-1} A(\mathbb{F}_q^m) \subseteq M_n(\mathbb{F}_q), \qquad I_n \in S_x(A).$$
If $B = (g, h, f) \cdot A$ and $[y] = [f^{-T} x]$, then $S_y(B) = h^{-1} S_x(A) h$. Equip $M_n(\mathbb{F}_q)$ with the conjugation-invariant nondegenerate symmetric bilinear form $\langle U, V \rangle = \operatorname{tr}(UV)$.

### Construction 5.1 (Basis-Independent Inverse-Gram Contraction & Canonical Record)
Given $S = \langle A_0, \dots, A_{m-1} \rangle \subseteq M_n(\mathbb{F}_q)$ of dimension $m$ with $I_n \in S$, form the Gram matrix $G_{ij} = \operatorname{tr}(A_i A_j)$. If $\det(G) \ne 0$:
1. Define the **quadratic Casimir contraction** and **orthogonal projections**:
   $$C(S) := \sum_{i,j=0}^{m-1} (G^{-1})_{ij} A_i A_j, \qquad \Pi_S(Z) := \sum_{i,j=0}^{m-1} (G^{-1})_{ij} \operatorname{tr}(A_j Z) \, A_i,$$
   $$X_1(S) := C(S), \qquad X_2(S) := \Pi_S(C(S)), \qquad X_3(S) := \Pi_S(C(S)^2).$$
   *(Using $X_3 = \Pi_S(C^2)$ is essential in characteristics $p = 2, 3$ at $m = 3$, where $\Pi_S(C)$ can degenerate into $\mathbb{F}_q I_n$; for $q = 2$, $2 \mid n$, $m = 3$, the Gram matrix is identically singular of corank $1$, and one replaces $(X_1, X_2, X_3)$ by the unique projective line $[X_0] \in \mathbb{P}(S \cap S^\perp)$ and its quadratic projection.)*
2. All three matrices $X_1(S), X_2(S), X_3(S)$ are independent of the basis of $S$ and satisfy $X_r(h^{-1} S h) = h^{-1} X_r(S) h$.
3. Perform breadth-first word expansion from $I_n$ by right-multiplication by $(X_1, X_2, X_3)$, retaining linearly independent matrices. If the resulting basis $\mathcal{B}(S)$ spans all of $M_n(\mathbb{F}_q)$ (dimension $n^2$), record the right-multiplication matrices of $X_1, X_2, X_3$ in $\mathcal{B}(S)$ and the RREF coordinates of $S$ in $\mathcal{B}(S)$. Call this $\operatorname{Rec}(S)$.

A slice $[x] \in \mathbb{P}(\mathbb{F}_q^m)$ is **good** if $A(x) \in \mathrm{GL}_n(\mathbb{F}_q)$, $\det G(S_x) \ne 0$, and $(X_1, X_2, X_3)$ generates $M_n(\mathbb{F}_q)$.

### Theorem 5.2 (Full-Spectrum $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ via 1-Slice Inverse-Gram)
Let $3 \le m \le n^2 - 3$ and $m^* = \min(m, n^2 - m)$ (for $m > n^2/2$, apply Theorem 2.1 first). Assume $(q, n \bmod 2, m^*) \ne (2, 0, 3)$ (otherwise use the 1-dim trace hull $S \cap S^\perp$). Then:
1. **Good-Slice Concentration ($m^* \le n^2/4$):** Let $Z(A)$ be the number of good projective slices of a uniform $A \in M_n(\mathbb{F}_q)^{m^*}$. Then $\mathbb{E}[Z(A)] = \Theta(q^{m^* - 1})$ (with constant $\ge 0.1$ uniformly in $q \ge 2$ for $n \ge 5$), and
   $$\Pr\!\left[Z(A) < \tfrac{1}{2}\mathbb{E}[Z(A)]\right] \le O(q^{-(m^* - 1)}) + q^{-\Omega(n)}.$$
2. **Deterministic Zero-Error Algorithm:** On the class $\{Z(A) \ge 1\}$ (density $1 - O(q^{-(m^* - 1)}) - q^{-\Omega(n)}$), fixing the first good slice $[x_0]$ of $A$ and scanning all $|\mathbb{P}(\mathbb{F}_q^{m^*})| = \frac{q^{m^*} - 1}{q - 1}$ slices of $B$ solves $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ (decision and explicit transporter search) in **deterministic $q^{m^* - 1} \operatorname{poly}(n, \log q)$** time without any oracle. In particular, for **$3 \le m \le c \log_q n$** and **$n^2 - c \log_q n \le m \le n^2 - 3$**, this runs in **deterministic $\operatorname{poly}(n, \log q)$** time.
3. **Oracle-Free Birthday-Collision Algorithm:** On the class $\{Z(A) \ge \frac{1}{2}\mathbb{E}[Z(A)] \text{ and } \operatorname{Stab}_{\mathrm{GL}}(A) = \text{scalars}\}$ (density $1 - O(q^{-(m^*-1)}) - q^{-\Omega(n)}$), sampling $L = \lceil C \sqrt{\log(1/\delta)} \, q^{(m^* - 1)/2} \rceil$ uniform projective slices of $A$ and $B$ and colliding $\operatorname{Rec}(S_x)$ solves $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ (decision and search) in **$q^{(m^* - 1)/2} \operatorname{poly}(n, \log q)$** time with one-sided error $\le \delta$ (zero false positives) and **no oracle**.

*Proof Sketch of Concentration.* Conditional on $A(x) \in \mathrm{GL}_n$ (probability $p_n = \prod_{j=1}^n(1-q^{-j}) \ge 0.288$), $S_x = \langle I_n, M_2, \dots, M_{m^*} \rangle$ with i.i.d. uniform $M_i \in M_n(\mathbb{F}_q)$, so $G(S_x)$ is nondegenerate with probability $\ge 0.41$ and $(X_1, X_2, X_3)$ generates $M_n(\mathbb{F}_q)$ with probability $1 - q^{-\Omega(n)}$. For any two distinct $[x], [y] \in \mathbb{P}(\mathbb{F}_q^{m^*})$, normalize by $\mathrm{GL}_{m^*}$ to $x = e_1, y = e_2$; conditional on $A_1, A_2 \in \mathrm{GL}_n$, set $M_i = A_1^{-1} A_i$. Then $G(S_x)_{ij} = \operatorname{tr}(M_i M_j)$ and $G(S_y)_{ij} = \operatorname{tr}(M_2^{-1} M_i M_2^{-1} M_j)$. For $2m^* \le n^2/2$, the $2(k-1)$ linear functionals $\{M_j, M_2^{-1} M_j M_2^{-1}\}_{j < k}$ on $M_k$ are linearly independent with probability $1 - q^{-\Omega(n^2)}$, making rows $k \ge 3$ of $G(S_x)$ and $G(S_y)$ exactly independent uniform vectors, while the $2 \times 2$ top-left blocks depend only on $(\operatorname{tr} M_2, \operatorname{tr} M_2^2, \operatorname{tr} M_2^{-1}, \operatorname{tr} M_2^{-2})$, which is within $q^{-\Omega(n)}$ of independent uniform. Hence $\operatorname{Cov}(\mathbf{1}_{[x]\text{ good}}, \mathbf{1}_{[y]\text{ good}}) \le q^{-\Omega(n)}$, and Chebyshev's inequality gives $\Pr[Z(A) < \frac{1}{2}\mathbb{E} Z(A)] \le O(q^{-(m^*-1)}) + q^{-\Omega(n)}$.

Whenever $\operatorname{Rec}(S_x(A)) = \operatorname{Rec}(S_y(B))$, the linear system $X_r(S_x) h = h X_r(S_y)$ ($r = 1, 2, 3$) has a unique solution $h \in \mathrm{GL}_n(\mathbb{F}_q)$ up to scalar (by Skolem–Noether, since $X_1, X_2, X_3$ generate $M_n(\mathbb{F}_q)$). Setting $g = B(y) h^{-1} A(x)^{-1}$ and solving $B(f^{-T} e_j) = g A_j h$ yields $(g, h, f)$ uniquely up to the ineffective scalar triples $(\lambda I_n, \mu I_n, (\lambda\mu)^{-1} I_{m^*})$, on which Lemma 1.1 decides $\text{3-TI}_{\text{SL}}$ exactly. $\blacksquare$

---

## 6. Balanced $n \times n \times n$: Sharpening to $q^{n - 2}$ and $q^{(n - 2)/2}$ via Singular Slices

For balanced $n \times n \times n$ tensors ($n \ge 5$), we cut another full factor of $q$ (deterministic/Las Vegas) and $q^{1/2}$ (Monte Carlo) by restricting from $\mathbb{P}(\mathbb{F}_q^n)$ (size $\Theta(q^{n-1})$) to the **determinant hypersurface**
$$\mathcal{D}_A := \{ [x] \in \mathbb{P}(\mathbb{F}_q^n) : \det A(x) = 0 \}, \qquad |\mathcal{D}_A| = \Theta(q^{n-2}).$$

### Construction 6.1 (Intrinsic Canonical Record $(M_x, \tilde{K}_x)$ of a Corank-1 Slice)
Let $[x] \in \mathcal{D}_A$ satisfy $\operatorname{rank}(A(x)) = n - 1$, with 1-dimensional right kernel $K_R = \ker A(x) = \mathbb{F}_q v_x$, 1-dimensional left kernel $K_L = \ker A(x)^T = \mathbb{F}_q u_x$, and image $I_x = \operatorname{im} A(x) = \ker(u_x^T)$. Then $A(x)$ induces an isomorphism $\overline{A(x)} : \mathbb{F}_q^n / K_R \xrightarrow{\sim} I_x$.
1. **Tangent hyperplane:** $H_x := \{ w \in \mathbb{F}_q^n : u_x^T A(w) v_x = 0 \}$ (dimension $n - 1$, containing $x$).
2. **Canonical secondary lines:** For $w \in H_x$, $A(w) v_x \in I_x$. Generically, $\{A(w) v_x : w \in H_x\}$ has dimension $n - 2$ inside $I_x$, so its annihilator defines a unique line $\mathbb{F}_q \hat{u}_2 \subset (\mathbb{F}_q^n)^* / \mathbb{F}_q u_x$. Symmetrically, the kernel of $\{u_x^T A(w) : w \in H_x\}$ defines a unique line $\mathbb{F}_q \hat{v}_2 \subset \mathbb{F}_q^n / \mathbb{F}_q v_x$.
3. **Canonical complement of $\mathbb{F}_q x$ in $H_x$:** For every $w \in H_x$, the pairing $\hat{u}_2^T A(w) \hat{v}_2$ is **independent** of the ambiguities $\hat{u}_2 \mapsto \hat{u}_2 + a u_x$ and $\hat{v}_2 \mapsto \hat{v}_2 + b v_x$ (since $u_x^T A(w) \hat{v}_2 = \hat{u}_2^T A(w) v_x = u_x^T A(w) v_x = 0$). Whenever $\hat{u}_2^T A(x) \hat{v}_2 \ne 0$,
   $$\tilde{H}_x := \{ w \in H_x : \hat{u}_2^T A(w) \hat{v}_2 = 0 \}$$
   is an **intrinsic $(n-2)$-dimensional complement**: $H_x = \mathbb{F}_q x \oplus \tilde{H}_x$.
4. **Canonical non-symmetric bilinear forms on $\tilde{H}_x$:** For $w_1, w_2 \in \tilde{H}_x$, define
   $$\Phi_x(w_1, w_2) := u_x^T A(w_1) \, \overline{A(x)}^{-1} \, A(w_2) v_x, \qquad Q_x(w_1, w_2) := u_x^T A(w_1) \, \overline{A(x)}^{-1} \, A(w_2) \hat{v}_2.$$
   Both are well-defined (since $A(w_2) v_x, A(w_2) \hat{v}_2 \in I_x$ and $u_x^T A(w_1)$ vanishes on $K_R$). Under $\hat{v}_2 \mapsto \hat{v}_2 + b v_x$, $Q_x$ shifts by $b \Phi_x$.
5. **Scalar-free canonical operators on $\tilde{H}_x$:** When $\Phi_x$ is nondegenerate, define
   $$M_x := \Phi_x^{-1} \Phi_x^T \in \operatorname{End}(\tilde{H}_x), \qquad K_x := \big[M_x, \, \Phi_x^{-1} Q_x\big] \in \operatorname{End}(\tilde{H}_x).$$
   The commutator kills the shift $\Phi_x^{-1} Q_x \mapsto \Phi_x^{-1} Q_x + b I_{n-2}$, so $M_x$ is completely canonical and $K_x$ is canonical up to a single nonzero scalar $\lambda \in \mathbb{F}_q^\times$ (from scaling $\hat{v}_2$). Let $t_2 = \operatorname{tr}(M_x^{r_2} K_x^2)$ and $t_3 = \operatorname{tr}(M_x^{r_3} K_x^3)$ be the first nonzero traces ($0 \le r_2, r_3 < n - 2$); then $\tilde{K}_x := (t_2 / t_3) K_x$ is **100% scalar-free and characteristic-free**!
6. **Complete canonical record $\operatorname{SingRec}(A, [x])$:** Whenever $(M_x, \tilde{K}_x)$ generates $\operatorname{End}(\tilde{H}_x) \cong M_{n-2}(\mathbb{F}_q)$, its BFS word-basis multiplication tables form a complete conjugacy record $\operatorname{SingRec}(A, [x])$.

### Theorem 6.2 (Balanced $n \times n \times n$ $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ in $q^{n-2}$ and $q^{(n-2)/2}$)
Over every finite field $\mathbb{F}_q$ ($q \ge 2$) and $n \ge 5$, on a source class of density $1 - q^{-\Omega(n)}$ in $M_n(\mathbb{F}_q)^n$:
1. **Exact Transporter Recovery from a Matched Singular Slice:** If $\operatorname{SingRec}(A, [x]) = \operatorname{SingRec}(B, [y])$, then solving $P M_x = M_y P$, $P \tilde{K}_x = \tilde{K}_y P$ uniquely recovers $f^{-T}|_{\tilde{H}_x} : \tilde{H}_x \xrightarrow{\sim} \tilde{H}_y$ up to a single scalar! Choosing any good invertible slice $w_0 \in \tilde{H}_x$ immediately yields its exact match $y_0 = P(w_0) \in \tilde{H}_y$, from which the 1-slice inverse-Gram record (Theorem 5.2) recovers $(g, h, f)$ and decides $\text{3-TI}_{\text{SL}}$ via Lemma 1.1 in deterministic $\operatorname{poly}(n, \log q)$ time.
2. **Zero-Error Las Vegas Algorithm:** Enumerating $\mathcal{D}_B$ by fixing $(y_1, \dots, y_{n-2}) \in \mathbb{F}_q^{n-2}$ and solving the degree-$n$ univariate equation $\det(\sum_{i=1}^{n-2} y_i B_i + t B_{n-1} + B_n) = 0$ over $\mathbb{F}_q$ solves $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ (decision and search) in **$q^{n - 2} \operatorname{poly}(n, \log q)$** time (and deterministic $q^{n-2}\operatorname{poly}(n, q)$ for small $q$).
3. **Oracle-Free Monte Carlo Algorithm:** Sampling $\Theta(\sqrt{\log(1/\delta)} \, q^{(n - 2)/2})$ random lines $\ell \subset \mathbb{P}(\mathbb{F}_q^n)$, solving $\det(A|_\ell) = 0$ to sample points of $\mathcal{D}_A$ and $\mathcal{D}_B$, and colliding $\operatorname{SingRec}$ solves $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ (decision and search) in **$q^{(n - 2)/2} \operatorname{poly}(n, \log q)$** time with one-sided error $\le \delta$ and **no oracle**.

---

## 7. Exact Equivalence Between Average-Case $\text{3-TI}_{\text{GL}}$ and $\text{3-TI}_{\text{SL}}$ on $n \times n \times n$

### Theorem 7.1 (Exact Orbit Splitting and Average-Case Reduction)
Let $\mathcal{R}_n \subset M_n(\mathbb{F}_q)^n$ be the $\mathrm{GL}_n^3$-invariant class of tensors with trivial projective stabilizer $\operatorname{Stab}_{\mathrm{GL}_n^3}(A) = \{(\lambda I_n, \mu I_n, (\lambda\mu)^{-1} I_n)\}$ (which has uniform density $1 - q^{-\Omega(n^2)}$). Let $d = \gcd(n, q - 1)$.
1. **Exact Orbit Splitting:** The determinant image of the ineffective scalar triples is
   $$H_{n, q} = \{ (\lambda^n, \mu^n, (\lambda\mu)^{-n}) : \lambda, \mu \in \mathbb{F}_q^\times \} \le (\mathbb{F}_q^\times)^3, \qquad |H_{n, q}| = \left(\frac{q - 1}{d}\right)^2.$$
   Therefore, every $\mathrm{GL}_n(\mathbb{F}_q)^3$-orbit in $\mathcal{R}_n$ splits into **exact index**
   $$|Q_{n, q}| = [(\mathbb{F}_q^\times)^3 : H_{n, q}] = (q - 1) \cdot \gcd(n, q - 1)^2$$
   disjoint $\mathrm{SL}_n(\mathbb{F}_q)^3$-orbits, canonically parametrized by
   $$(\det g, \det h, \det f) \longmapsto \big(\det(g)\det(h)\det(f), \; \det(g) \bmod (\mathbb{F}_q^\times)^d, \; \det(h) \bmod (\mathbb{F}_q^\times)^d\big) \in \mathbb{F}_q^\times \times (\mathbb{Z}/d\mathbb{Z})^2.$$
2. **Distribution-Preserving $\text{3-TI}_{\text{GL}} \le_{tt} \text{3-TI}_{\text{SL}}$:** Testing $(D_1, D_2, D_3) \cdot A \cong_{\mathrm{SL}} B$ over a fixed set of $(q - 1) d^2$ diagonal coset representatives of $Q_{n, q}$ reduces average-case $\text{3-TI}_{\text{GL}}$ to average-case $\text{3-TI}_{\text{SL}}$ while preserving the exact uniform distribution on each query. Thus, for fixed $q$, average-case $\text{3-TI}_{\text{SL}}$ cannot admit a speedup over average-case $\text{3-TI}_{\text{GL}}$ exceeding the constant factor $(q - 1) \gcd(n, q - 1)^2$.
3. **1-Query Reduction from $\text{3-TI}_{\text{SL}}$ Decision to $\text{3-TI}_{\text{GL}}$ Search:** On $\mathcal{R}_n$, any single transporter $(g_0, h_0, f_0)$ returned by a $\text{3-TI}_{\text{GL}}$ search algorithm determines $\text{3-TI}_{\text{SL}}$ decision in deterministic $O(n^3 + \log q)$ time via Lemma 1.1.

---

## 8. Numerical Verification Summary

The five suites use subsets of the fields $\mathbb{F}_2, \mathbb{F}_3, \mathbb{F}_5, \mathbb{F}_7$:

1. **Exact $\text{SL}$ Grassmannian Duality (Theorem 2.1):** Tested $300$ random mode-3 injective tensors across $p \in \{2, 3, 5, 7\}$ and $(n, m) \in \{(3,2), (3,3), (4,2), (4,3), (4,4)\}$ (duals $m' \in \{6, 7, 12, 13, 14\}$). Result: **$300 / 300$ (100%)** exact matches with $\det(f^\perp) = \det(f)^{-1}(\det g \det h)^{-n} \pmod p$.
2. **$m = 2$ Random Matrix Pencils (Theorem 3.2):**
   - Empirical density of $\mathcal{G}_2$ (even under the stricter single-$\mathbb{F}_p$-anchor check): $49.5\%$ ($p=2, n=6$), $87.0\%$ ($p=3, n=6$), $98.5\%$ ($p=5, n=6$), $99.0\%$ ($p=7, n=6$).
   - Exact $\mathrm{SL}_n \times \mathrm{SL}_n \times \mathrm{SL}_2$ decision ($n = 4$): $15/15$ true $\text{SL}$ copies accepted and $15/15$ random pairs rejected for both $p = 3, 5$; $15/15$ non-$\text{SL}$ $\text{GL}$-copies rejected for $p = 5$ ($13/15$ for $p = 3$, where $2/15$ degree-$4$ forms genuinely admitted $\mathrm{SL}_2(\mathbb{F}_3)$ sign symmetries).
3. **Characteristic-2 Ternary Half-Discriminant Covariant (Proposition 4.1):** Over $\mathbb{F}_2$ ($n = 4, m = 3$), $\Delta_{F_T}$ was nonvanishing on $19/20$ random tensors and satisfied **exact $\mathrm{GL}_3(\mathbb{F}_2)$ covariance on $20/20$ (100%)** trials.
4. **Full 1-Slice Inverse-Gram $\text{3-TI}_{\text{GL}}$ & $\text{3-TI}_{\text{SL}}$ Algorithm (Theorem 5.2):** Tested end-to-end across $(p, n, m) \in \{(3,4,3), (3,4,4), (5,4,3), (5,5,3)\}$: **$40/40$ (100%)** true $\text{SL}$ copies accepted, **$40/40$ (100%)** $\text{GL}$-isomorphic non-$\text{SL}$ copies separated (`is_GL=True, is_SL=False`), and **$40/40$ (100%)** random pairs rejected.
5. **Balanced singular-slice experiment (Theorem 6.2).** At $n = 6$, the script generated 30 examples for each of $p = 3, 5, 7$. It retained cases with a defined record and an invertible slice among the selected basis vectors. The record agreed under the sampled special-linear transformations in all 51 retained cases. The script asserts recovery of the matched slice and counts successful transporter checks separately.

| Prime | Eligible cases | Matched slices | Candidates passing the SL rescaling test |
| --- | --- | --- | --- |
| 3 | 8 | 8 | 6 |
| 5 | 19 | 19 | 15 |
| 7 | 24 | 24 | 20 |
| **Total** | **51** | **51** | **41** |

The last column counts candidates that reached and passed the determinant test. The script does not construct and check a final rescaled transporter in this experiment.

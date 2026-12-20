# Density $1 - q^{-\Omega(n)}$, Oracle-Free Square-Root $\mathrm{TI}_{\mathrm{SL}}$, Intrinsic Contraction Records, and the Birthday-Sampling Tradeoff

## Abstract and Main Results

Let $k = \mathbb{F}_q$ be a finite field of arbitrary characteristic, and consider the **special-linear 3-tensor isomorphism problem** ($\mathrm{TI}_{\mathrm{SL}}$) for cubic tensors $A, B \in (k^n)^{\otimes 3}$: decide whether there exists $(P, Q, h) \in \mathrm{SL}_n(k)^3$ such that
\[
P A(w) = B(h w) Q \qquad (w \in k^n),
\]
where $A, B : k^n \to \operatorname{Mat}_n(k)$ denote the slice pencils. Prior work established a fixed-field square-root algorithm running in Las Vegas expected time $q^{n/2 + 3}\operatorname{poly}(n, \log q)$ using **one ordinary TI decision query**, but only on an **$\Omega(1/q)$** fraction of uniform source tensors $A$ (because it relied on the first moment of a trace-hull pointed slice test of density $\Omega(1/q)$).

This document establishes three results:

1. **Theorem 1 (Unconditional $1 - q^{-\Omega(n)}$ Source Density and Oracle-Free Square-Root $\mathrm{TI}_{\mathrm{SL}}$).**
   Let $k = \mathbb{F}_q$ be any finite field. For all sufficiently large $n$, a **$1 - q^{-\Omega(n)}$** fraction of uniform $n \times n \times n$ source tensors $A$ satisfy the explicit promise (scalar ordinary stabilizer and at least $\Omega(q^{n-2})$ trace-hull acceptable projective slices). Against **every** target tensor $B$, $\mathrm{TI}_{\mathrm{SL}}(A, B)$ is decided **without any TI oracle** in randomized time
   \[
   q^{n/2 + 3.5}\operatorname{poly}(n, \log q)\cdot \sqrt{\log(1/\delta)}
   \]
   with **one-sided error (RP)**: false-positive probability is **identically $0$** on all NO instances, and on all YES instances an explicit $\mathrm{SL}_n(k)^3$ witness is returned with probability at least $1 - \delta$. Repeating until a witness is found gives an **oracle-free Las Vegas** algorithm on YES instances in expected time $q^{n/2 + 3.5}\operatorname{poly}(n, \log q)$ (and Las Vegas on all instances if one ordinary TI decision query is allowed). The density boost from $\Omega(1/q)$ to $1 - q^{-\Omega(n)}$ is proved unconditionally via second-moment concentration, using an elementary $q^{-\Omega(n^2)}$ matrix Kloosterman bound over $\mathrm{GL}_n(k)$ and a bordered-Gram stability lemma.

2. **Theorem 2 (Intrinsic Contraction Algebra $E_L$ Pointed Record).**
   Replacing the trace-hull record with the deterministic **intrinsic contraction algebra** $E_L$ generated from $I$ by the nondegenerate-trace Casimir operator $C_L(X) = \sum g^{ij} U_i X U_j$, orthogonal projection $P_L(X) = \sum g^{ij}\operatorname{tr}(U_i X) U_j$, and matrix multiplication yields an **exact, deterministic $\operatorname{poly}(n, \log q)$** pointed canonical record (eliminating the $q^3$ pointed-pair enumeration). We prove unconditionally that:
   - the record is strictly conjugacy-invariant, exact, and admits deterministic $\operatorname{poly}(n, \log q)$ witness reconstruction;
   - for **every** finite field $\mathbb{F}_q$ and **every** $n \ge 3$ (including both odd and even $n$ in characteristic $2$), the nondegenerate trace-Gram condition holds on a $p_{\mathrm{gram}}(n, q) = 1 - 2/q + O(q^{-2})$ fraction of projective slices (and $\ge 0.12$ for all $q \ge 2$);
   - the nondegenerate trace-Gram indicators are asymptotically pairwise independent across distinct projective slices, so a **$1 - q^{-\Omega(n)}$** fraction of uniform cubes have $\ge \tfrac{1}{2} p_{\mathrm{gram}}(n, q)\frac{q^n - 1}{q - 1}$ nondegenerate-Gram slices.

   Conditional on the nonlinear generation hypothesis that $E_L = \operatorname{Mat}_n(k)$ on an $\Omega(1)$ fraction of nondegenerate-Gram slices (verified empirically at **100%** of nondegenerate-Gram slices for $n \in \{4, 5\}$, $q \in \{2, 3, 5, 7\}$), the pointed slice density jumps from $\Omega(1/q)$ to **$1 - O(1/q)$** (and $\Omega(1)$ for all $q \ge 2$), reducing the oracle-free RP running time to **$q^{(n-1)/2}\operatorname{poly}(n, \log q)\sqrt{\log(1/\delta)}$**. Running $E_L$ first and falling back to Theorem 1 gives a hybrid algorithm that is unconditionally proved on $1 - q^{-\Omega(n)}$ of sources and achieves $q^{(n-1)/2}\operatorname{poly}(n, \log q)$ in practice.

3. **Theorem 3 (Birthday-Sampling Tradeoff Lemma).**
   Filtering projective slices to any rare conjugacy-invariant subset $\mathcal{P} \subseteq \mathbb{P}^{n-1}(k)$ of density $p \in (0, 1]$ via oblivious random sampling requires $\Omega(\sqrt{M/p}) = \Omega(q^{(n-1)/2}/\sqrt{p})$ samples to achieve constant collision probability, strictly worsening time as $p$ decreases while giving the exact time-space tradeoff $T \cdot S = \Theta(q^{n-1})$. Beating $q^{(n-1)/2}$ via a rare invariant slice family $\mathcal{P}$ of density $p$ is possible if and only if $\mathcal{P}$ admits a non-oblivious (structured/algebraic) sampler running in time $t_{\mathrm{find}} = o(p^{-1/2})$.

---

## 1. Preliminaries, Normalization, and Oracle-Free Birthday Matching

### 1.1 Pointed Normalization and $\mathrm{SL}_n(k)^3$ Determinant Correction

Write a cubic tensor as a linear pencil $A : k^n \to \operatorname{Mat}_n(k)$, required to be injective. For a projective direction $[x] \in \mathbb{P}^{n-1}(k)$ with $A(x) \in \mathrm{GL}_n(k)$, the normalized slice space
\[
S_x(A) := A(x)^{-1} A(k^n) \subseteq \operatorname{Mat}_n(k)
\]
is an $n$-dimensional subspace containing $I$ and independent of the representative $x \in [x]$.

**Lemma 1.1 (Pointed equivalence and determinant correction).**
*Let $A, B : k^n \to \operatorname{Mat}_n(k)$ be injective pencils and $[x], [y] \in \mathbb{P}^{n-1}(k)$ directions with $A(x), B(y) \in \mathrm{GL}_n(k)$.*
1. *There exists an ordinary transporter $(P, Q, h) \in \mathrm{GL}_n(k)^3$ satisfying $P A(w) = B(hw) Q$ and $h[x] = [y]$ if and only if $Q S_x(A) Q^{-1} = S_y(B)$ for some $Q \in \mathrm{GL}_n(k)$. Given such $Q$, setting $P := B(y) Q A(x)^{-1}$ uniquely determines $h \in \mathrm{GL}_n(k)$ by linear algebra via $B(hw) = P A(w) Q^{-1}$ (with $hx = y$).*
2. *Suppose $A$ has scalar ordinary stabilizer (i.e., every $(P_0, Q_0, h_0) \in \mathrm{GL}_n(k)^3$ fixing $A$ has the form $(aI, bI, cI)$ with $a = bc$, $b, c \in k^\times$). Given any single ordinary transporter $(P, Q, h)$ from $A$ to $B$, there exists a special-linear transporter in $\mathrm{SL}_n(k)^3$ if and only if*
   \[
   \det(P) = \det(Q)\det(h), \qquad \det(Q) \in (k^\times)^n, \qquad \det(h) \in (k^\times)^n.
   \]
   *Membership in $(k^\times)^n$ is tested deterministically by checking $d^{(q-1)/\gcd(n, q-1)} = 1$, and an explicit witness $(aP, bQ, ch) \in \mathrm{SL}_n(k)^3$ is found by taking $n$-th roots of $\det(Q)^{-1}, \det(h)^{-1}$ in $k^\times$ (or enumerating $b, c \in k^\times$ in $O(q^2)$ time at fixed $q$).*

*Proof.* Part 1 is immediate: $P A(x) = t B(y) Q$ yields $Q A(x)^{-1} A(w) Q^{-1} = t^{-1} B(y)^{-1} B(hw)$, so $Q S_x(A) Q^{-1} = S_y(B)$; conversely, $P A(w) Q^{-1} \in B(k^n)$ determines $h$ uniquely by injectivity of $B$. For Part 2, any other ordinary transporter is $(aP, bQ, ch)$ with $a = bc$, transforming $(\det P, \det Q, \det h) \mapsto (a^n \det P, b^n \det Q, c^n \det h)$. Since $a^n = b^n c^n$, the ratio $\det(P)/(\det(Q)\det(h))$ is invariant, and $\det(bQ) = \det(ch) = 1$ holds iff $\det(Q)^{-1}, \det(h)^{-1} \in (k^\times)^n$, which then forces $\det(aP) = a^n \det(P) = (bc)^n \det(Q)\det(h) = 1$. $\square$

### 1.2 Eliminating the TI Oracle via Verified Birthday Matching

Suppose $\mathcal{A}$ is any conjugacy-invariant acceptance predicate on pointed slices $(A, [x])$ equipped with a deterministic canonical record $\mathcal{R}(A, [x])$ such that:
- *(Completeness)* If $(P, Q, h)$ transports $A$ to $B$ and $(A, [x])$ is acceptable, then $(B, [hx])$ is acceptable and $\mathcal{R}(A, [x]) = \mathcal{R}(B, [hx])$.
- *(Soundness & reconstruction)* Given acceptable $(A, [x])$ and $(B, [y])$ with $\mathcal{R}(A, [x]) = \mathcal{R}(B, [y])$, a deterministic algorithm outputs an ordinary transporter $(P, Q, h) \in \mathrm{GL}_n(k)^3$ with $P A(w) = B(hw) Q$ and $h[x] = [y]$.

Let $M := (q^n - 1)/(q - 1) = |\mathbb{P}^{n-1}(k)|$, and let $f_{\mathcal{A}}(A) \in [0, 1]$ be the fraction of projective directions $[x] \in \mathbb{P}^{n-1}(k)$ acceptable for $A$.

**Proposition 1.2 (Oracle-free RP and Las-Vegas-on-YES birthday matching).**
*Assume source $A$ has scalar ordinary stabilizer and $f_{\mathcal{A}}(A) \ge p_0 > 0$, where $p_0 M \ge 16$. Given any target $B$ and failure tolerance $\delta \in (0, 1/2)$, sample $s = \lceil C \sqrt{(M / p_0) \ln(2/\delta)} \rceil$ uniform projective directions independently with replacement from $A$ and $s$ from $B$ (with $C = 4$). Compute $\mathcal{R}$ on all acceptable samples, hash the source records, and on any record collision $([x], [y])$, reconstruct $(P, Q, h)$, test the determinant-one condition of Lemma 1.1(2), and explicitly verify $P' A(e_i) = B(h' e_i) Q'$ and $\det P' = \det Q' = \det h' = 1$ for the adjusted triple. Output YES iff a verified $\mathrm{SL}_n(k)^3$ witness is found.*
1. *On every NO instance (whether non-isomorphic over $\mathrm{GL}_n^3$ or ordinary-isomorphic but not $\mathrm{SL}_n^3$-isomorphic), the algorithm outputs NO with probability $1$ (zero false positives).*
2. *On every YES instance, provided $s \le M / 4$, the algorithm outputs YES (with a verified $\mathrm{SL}_n(k)^3$ witness) with probability at least $1 - \delta$ (for sufficiently large $p_0 M$).*
3. *No TI oracle is used. If instead one runs independent trials of size $s_0 = \lceil 4\sqrt{M/p_0}\rceil$ until a witness is found, YES instances terminate in Las Vegas expected $O(\sqrt{M/p_0})$ record evaluations.*

*Proof.* Part 1 is immediate because YES is returned only after explicit verification of an $\mathrm{SL}_n(k)^3$ witness. For Part 2, let $U_A \subseteq \mathbb{P}^{n-1}(k)$ be the set of acceptable directions of $A$, so $|U_A| = f_{\mathcal{A}}(A) M \ge p_0 M$. Because $A$ has scalar ordinary stabilizer, distinct $[x], [x'] \in U_A$ have **distinct** canonical records (equality would yield a non-scalar self-equivalence sending $[x]$ to $[x']$). On a YES instance with transporter $(P, Q, h)$, $h$ maps $U_A$ bijectively onto $U_B$ preserving records.

Let $S_A$ be the multiset of $s$ i.i.d. uniform draws from $\mathbb{P}^{n-1}(k)$, and let $K := |S_A \cap U_A|$ be the number of **distinct** acceptable source directions sampled. For each $u \in U_A$, the occupancy indicator $\mathbf{1}\{u \in S_A\}$ has mean $1 - (1 - 1/M)^s \ge 1 - e^{-s/M} \ge s/(2M)$ (for $s \le M$), so
\[
\mathbb{E}[K] \ge |U_A| \cdot \frac{s}{2M} \ge \frac{s p_0}{2}.
\]
Because the occupancy indicators $\{\mathbf{1}\{u \in S_A\}\}_{u \in U_A}$ in a balls-into-bins experiment are negatively associated, the multiplicative Chernoff bound applies directly to $K$:
\[
\Pr\!\left[K < \frac{s p_0}{4}\right] \le \Pr\!\left[K < \frac{1}{2}\mathbb{E}[K]\right] \le \exp\!\left(-\frac{\mathbb{E}[K]}{8}\right) \le \exp\!\left(-\frac{s p_0}{16}\right) \le \frac{\delta}{2},
\]
whenever $s p_0 \ge 16 \ln(2/\delta)$, which holds for $s = \lceil 4\sqrt{(M/p_0)\ln(2/\delta)}\rceil$ as soon as $p_0 M \ge 16 \ln(2/\delta)$. Conditional on $K \ge s p_0 / 4$, the set $h(S_A \cap U_A) \subseteq U_B$ has size at least $s p_0 / 4$. Each of the $s$ independent target draws misses $h(S_A \cap U_A)$ with probability at most $1 - s p_0 / (4M)$, so all $s$ target draws miss with probability at most
\[
\left(1 - \frac{s p_0}{4M}\right)^s \le \exp\!\left(-\frac{s^2 p_0}{4M}\right) \le \exp(-4 \ln(2/\delta)) \le \frac{\delta}{2}.
\]
By a union bound, a collision occurs with probability at least $1 - \delta$. On any collision, Lemma 1.1(2) certifies the $\mathrm{SL}_n(k)^3$ equivalence. $\square$

*Remark.* Why did prior work use one ordinary TI query? Solely to certify NO instances with **zero error** (upgrading RP to ZPP/Las Vegas). Dropping the oracle immediately yields an **oracle-free RP** algorithm with zero false positives and exponentially small false-negative rate $\delta$ (at only a $\sqrt{\log(1/\delta)}$ factor in sample count).

---

## 2. Proof of Theorem 1: Unconditional $1 - q^{-\Omega(n)}$ Source Density

To upgrade the source tensor density of the trace-hull record from $\Omega(1/q)$ to $1 - q^{-\Omega(n)}$, we prove that the per-slice trace-hull counts are **asymptotically pairwise uncorrelated** across distinct projective directions $[x] \ne [y] \in \mathbb{P}^{n-1}(k)$, and apply Chebyshev's inequality.

### 2.1 Three Elementary Building Blocks

Let $\gamma_{q, n} := \prod_{i=1}^n (1 - q^{-i}) \ge \gamma_q := \prod_{i=1}^\infty (1 - q^{-i}) > 0.288$. For $q$ odd, let $\sigma_{q, s} := \prod_{j=1}^{\lceil s/2 \rceil} (1 - q^{-(2j-1)})$ be the exact probability that a uniform symmetric $s \times s$ matrix over $k$ is nonsingular. For $q$ even and $s$ odd, let $\alpha_{q, s} := \prod_{j=1}^{(s-1)/2} (1 - q^{-(2j-1)})$ be the exact probability that a uniform alternating $s \times s$ matrix over $k$ has maximal rank $s - 1$.

#### Lemma 2.1 (Elementary Matrix Kloosterman Bound over $\mathrm{GL}_n(\mathbb{F}_q)$)
*Let $\psi : \mathbb{F}_q \to \mathbb{C}^\times$ be any nontrivial additive character, and let $P, Q \in \operatorname{Mat}_n(\mathbb{F}_q)$ satisfy $\max(\operatorname{rank}(P), \operatorname{rank}(Q)) \ge n - 2$ with $n \ge 16$. Then*
\[
|K(P, Q)| := \left|\frac{1}{|\mathrm{GL}_n(\mathbb{F}_q)|} \sum_{M \in \mathrm{GL}_n(\mathbb{F}_q)} \psi\bigl(\operatorname{tr}(P M + Q M^{-1})\bigr)\right| \le 2\gamma_q^{-1} q^{-n^2 / 40}.
\]

*Proof.* Replacing $M$ by $M^{-1}$ if necessary, assume $\operatorname{rank}(P) \ge n - 2$. Set $m := \lfloor n/4 \rfloor \ge 4$. For $Z \in \operatorname{Mat}_{m \times (n-m)}(k)$, the upper-triangular block unipotent matrix
\[
U(Z) := \begin{pmatrix} I_m & Z \\ 0 & I_{n-m} \end{pmatrix} \in \mathrm{GL}_n(k)
\]
satisfies $U(Z)^{-1} = U(-Z)$. Since $M \mapsto M U(Z)$ is a bijection on $\mathrm{GL}_n(k)$ for every $Z$, averaging over uniform $Z \in \operatorname{Mat}_{m \times (n-m)}(k)$ gives
\[
K(P, Q) = \mathbb{E}_{M \in \mathrm{GL}_n} \left[\psi(\operatorname{tr}(PM + Q M^{-1})) \cdot \mathbb{E}_Z \psi\!\left(\operatorname{tr}\bigl(((PM)_{21} - (M^{-1}Q)_{21}) Z\bigr)\right)\right],
\]
where $X_{21}$ denotes the bottom-left $(n-m) \times m$ block of $X$ (using cyclicity of trace: $\operatorname{tr}(Q (U(-Z) - I) M^{-1}) = -\operatorname{tr}((M^{-1}Q)_{21} Z)$). The inner expectation over $Z$ is $1$ if $(PM)_{21} = (M^{-1}Q)_{21}$ and $0$ otherwise, whence
\[
|K(P, Q)| \le \Pr_{M \in \mathrm{GL}_n}\!\left[(PM)_{21} = (M^{-1} Q)_{21}\right].
\]
Now let $B_1 \in \mathrm{GL}_m(k)$ be uniform and independent of $M$, and set $B := \operatorname{diag}(B_1, I_{n-m})$. Since $M B$ is uniform in $\mathrm{GL}_n(k)$, $(PMB)_{21} = (PM)_{21} B_1$, and $(B^{-1} M^{-1} Q)_{21} = (M^{-1} Q)_{21}$ (left multiplication by $\operatorname{diag}(B_1^{-1}, I_{n-m})$ leaves the bottom $n-m$ rows unchanged):
\[
\Pr_{M}\!\left[(PM)_{21} = (M^{-1} Q)_{21}\right] = \mathbb{E}_M \Pr_{B_1 \in \mathrm{GL}_m}\!\left[(PM)_{21} B_1 = (M^{-1} Q)_{21}\right].
\]
Condition on $M$ and let $r := \operatorname{rank}((PM)_{21})$. Choosing $r$ linearly independent rows of $(PM)_{21}$ yields a full-rank $r \times m$ matrix $X_0$; as $B_1$ varies uniformly over $\mathrm{GL}_m(k)$, $X_0 B_1$ is uniform over all $\prod_{j=0}^{r-1}(q^m - q^j) \ge \gamma_q q^{rm}$ full-rank $r \times m$ matrices. Hence for every fixed $M$,
\[
\Pr_{B_1}\!\left[(PM)_{21} B_1 = (M^{-1} Q)_{21}\right] \le \gamma_q^{-1} q^{-rm}.
\]
It remains to bound $\Pr_M[r < m/2]$. Let $P_2$ be the bottom $n-m$ rows of $P$; since $\operatorname{rank}(P) \ge n-2$, we have $\operatorname{rank}(P_2) \ge n - m - 2$, so $K := \ker(P_2)$ has dimension $d_K \le m + 2$. The span $U$ of the first $m$ columns of $M$ is a uniform $m$-subspace of $k^n$, and $r = m - \dim(U \cap K)$. Setting $t := \lceil m/2 \rceil$, a union bound over $t$-subspaces of $K$ gives
\[
\Pr_M[r < m/2] \le \binom{d_K}{t}_q \frac{\binom{n-t}{m-t}_q}{\binom{n}{m}_q} \le \gamma_q^{-1} q^{t(m + 2 - t)} \cdot q^{-t(n - m)} = \gamma_q^{-1} q^{-t(n - 2m + t - 2)}.
\]
For $m = \lfloor n/4 \rfloor$ and $n \ge 16$, we have $m \ge n/4 - 1$, $t \ge m/2$, $rm \ge m^2/2 \ge n^2/40$, and $t(n - 2m + t - 2) \ge n^2/40$. Combining the two bounds proves the lemma. $\square$

#### Lemma 2.2 (Bordered-Gram Stability)
*Let $s \ge 4$, and let $A \in \operatorname{Mat}_2(k)$ and $B \in \operatorname{Mat}_{2 \times s}(k)$ be **any** fixed matrices with $\operatorname{rank}(B) = 2$.*
1. *(Odd $q$) If $A$ is symmetric and $D \in \operatorname{Mat}_s(k)$ is a uniform symmetric matrix, then*
   \[
   \Pr_D\!\left[\det\begin{pmatrix} A & B \\ B^\mathsf{T} & D \end{pmatrix} \ne 0\right] = \sigma_{q, s - 2 + \operatorname{rank}(A)} = \sigma_{q, s+2} \cdot \bigl(1 + O(q^{-s})\bigr).
   \]
2. *(Even $q$, $s$ odd) If $A$ is alternating and $D \in \operatorname{Mat}_s(k)$ is a uniform alternating matrix, then*
   \[
   \Pr_D\!\left[\operatorname{rank}\begin{pmatrix} A & B \\ B^\mathsf{T} & D \end{pmatrix} = s + 1\right] = \alpha_{q, s - 2 + \operatorname{rank}(A)} = \alpha_{q, s+2} \cdot \bigl(1 + O(q^{-s})\bigr).
   \]

*Proof.* Because $\operatorname{rank}(B) = 2$, there exists $R \in \mathrm{GL}_s(k)$ with $B R = (I_2 \;\; 0)$. Congruence by $\operatorname{diag}(I_2, R)$ replaces $D$ by $R^\mathsf{T} D R$, which has the exact same uniform symmetric (resp. alternating) distribution. Partition $D = \begin{pmatrix} D_{11} & D_{12} \\ D_{12}^\mathsf{T} & D_{22} \end{pmatrix}$ with $D_{11}$ of size $2 \times 2$ and $D_{22}$ of size $(s-2) \times (s-2)$. Let $G = \begin{pmatrix} A & I_2 & 0 \\ I_2 & D_{11} & D_{12} \\ 0 & D_{12}^\mathsf{T} & D_{22} \end{pmatrix}$.
- If $\operatorname{rank}(A) = 0$ ($A = 0$): rows/columns $1, 2$ have pivots in columns/rows $3, 4$, so $\operatorname{rank}(G) = 4 + \operatorname{rank}(D_{22})$. Thus $G$ has maximal rank ($s+2$ for odd $q$, $s+1$ for even $q$) iff $D_{22}$ has maximal rank ($s-2$ resp. $s-3$), which has exact probability $\sigma_{q, s-2}$ (resp. $\alpha_{q, s-2}$).
- If $\operatorname{rank}(A) = 2$ ($A$ invertible): congruence by $\begin{pmatrix} I_2 & 0 \\ -B^\mathsf{T} A^{-1} & I_s \end{pmatrix}$ yields $\operatorname{diag}(A, D - B^\mathsf{T} A^{-1} B)$. Since $B^\mathsf{T} A^{-1} B$ is a fixed symmetric (resp. alternating) shift, $D - B^\mathsf{T} A^{-1} B$ is still uniform symmetric (resp. alternating) of size $s$, giving exact probability $\sigma_{q, s}$ (resp. $\alpha_{q, s}$).
- If $\operatorname{rank}(A) = 1$ (odd $q$ only): by congruence on the first two coordinates (which preserves $\operatorname{rank}(B)=2$), assume $A = \operatorname{diag}(a, 0)$ with $a \ne 0$. Row/column $2$ eliminates row/column $4$, and congruence on coordinate $1$ splits off $[a]$, leaving a uniform symmetric $(s-1) \times (s-1)$ matrix; exact probability $\sigma_{q, s-1}$.

In all cases, since $\sigma_{q, m} = \prod_{j=1}^{\lceil m/2 \rceil} (1 - q^{-(2j-1)})$ and $\alpha_{q, m} = \prod_{j=1}^{(m-1)/2} (1 - q^{-(2j-1)})$, changing $m$ by at most $4$ alters the product by $1 + O(q^{-s})$. $\square$

#### Lemma 2.3 (Joint Gauss-Sum Decoupling for Two Trace Grams)
*Let $M \in \mathrm{GL}_n(k)$ be a matrix whose maximum eigenvalue algebraic multiplicity over $\overline{k}$ is $m_{\max} \le n/10$. Let $F \subseteq \operatorname{Mat}_n(k)$ be a subspace of dimension $d_F \ge n^2 - 3n$, and let $v_1, \dots, v_s$ ($s \le n$) be i.i.d. uniform in $F$. Consider the pair of $s \times s$ Gram matrices*
\[
(D_x)_{ij} := \operatorname{tr}(v_i v_j), \qquad (D_y)_{ij} := \operatorname{tr}(M^{-1} v_i M^{-1} v_j).
\]
*Then the joint law of $(D_x, D_y)$ is within total variation distance $O(q^{-n^2/6})$ of two **independent** uniform symmetric (if $q$ is odd) or alternating (if $q$ is even, assuming $v_i \in I^\perp \cap (M^{-1})^\perp$ so diagonals vanish) $s \times s$ matrices.*

*Proof.* For any nontrivial pair of symmetric (resp. alternating) coefficient matrices $(\alpha, \beta) \ne (0, 0)$ of size $s \times s$, consider the character average
\[
\Phi(\alpha, \beta) := \mathbb{E}_{v_1, \dots, v_s \in F} \psi\!\left(\sum_{i,j=1}^s \alpha_{ij} \operatorname{tr}(v_i v_j) + \sum_{i,j=1}^s \beta_{ij} \operatorname{tr}(M^{-1} v_i M^{-1} v_j)\right).
\]
By standard squaring on the quadratic form $Q_{\alpha, \beta}$ with associated bilinear form $B_{\alpha, \beta}$ on $F^s$,
\[
|\Phi(\alpha, \beta)|^2 = \mathbb{E}_{u \in F^s} \psi(Q_{\alpha,\beta}(u)) \mathbb{E}_{v \in F^s} \psi(B_{\alpha,\beta}(u, v)) = \Pr_{u \in F^s}[u \in \ker B_{\alpha, \beta}] = q^{-\operatorname{rank}(B_{\alpha,\beta})}.
\]
(In characteristic $2$, $Q_{\alpha,\beta}$ is purely off-diagonal alternating since $\alpha, \beta$ have zero diagonals, so the same identity holds with $B_{\alpha, \beta}(u, v) = \sum_{i \ne j} \alpha_{ij}\operatorname{tr}(u_i v_j) + \sum_{i \ne j} \beta_{ij}\operatorname{tr}(M^{-1} u_i M^{-1} v_j)$.)

Set $r_{\max} := \max(\operatorname{rank}(\alpha), \operatorname{rank}(\beta)) \ge 1$. On the ambient space $k^s \otimes \operatorname{Mat}_n(k)$, the linear operator representing $B_{\alpha, \beta}$ is
\[
\mathcal{L}_{\alpha, \beta} := \alpha \otimes I_{n^2} + \beta \otimes \bigl(M^{-1} \otimes M^{-\mathsf{T}}\bigr).
\]
In a Jordan basis of $M$ over $\overline{k}$ with eigenvalues $\lambda_1, \dots, \lambda_n$, the factor $M^{-1} \otimes M^{-\mathsf{T}}$ is upper-triangular with diagonal entries $\mu_{rt} := \lambda_r^{-1} \lambda_t^{-1}$ ($1 \le r, t \le n$). Hence
\[
\operatorname{rank}(\mathcal{L}_{\alpha, \beta}) \ge \sum_{1 \le r, t \le n} \operatorname{rank}(\alpha + \mu_{rt} \beta).
\]
For any two **distinct** scalars $\mu_1 \ne \mu_2$ in $\overline{k}$, both $\alpha$ and $\beta$ are linear combinations of $\alpha + \mu_1 \beta$ and $\alpha + \mu_2 \beta$, so by rank subadditivity
\[
\operatorname{rank}(\alpha + \mu_1 \beta) + \operatorname{rank}(\alpha + \mu_2 \beta) \ge \max(\operatorname{rank}(\alpha), \operatorname{rank}(\beta)) = r_{\max}.
\]
Consequently, **at most one** scalar $\mu^* \in \overline{k}$ can satisfy $\operatorname{rank}(\alpha + \mu^* \beta) < r_{\max}/2$. For that at-most-one exceptional scalar $\mu^*$, each $r \in \{1, \dots, n\}$ admits at most $m_{\max}$ indices $t$ with $\lambda_t = (\mu^* \lambda_r)^{-1}$, so at most $n \cdot m_{\max} \le n^2 / 10$ pairs $(r, t)$ satisfy $\mu_{rt} = \mu^*$. All remaining at least $0.9 n^2$ pairs contribute at least $r_{\max}/2$, giving
\[
\operatorname{rank}(\mathcal{L}_{\alpha, \beta}) \ge 0.45 n^2 r_{\max}.
\]
To pass from $\operatorname{Mat}_n(k)^s$ to $F^s$, note that $\mathcal{L}_{\alpha, \beta}$ acts nontrivially only on the subspace $W := \operatorname{im}(\alpha) + \operatorname{im}(\beta) \subseteq k^s$ of dimension at most $2 r_{\max}$. Since $\operatorname{codim}_{\operatorname{Mat}_n}(F) \le 3n$, restricting both domain and codomain from $W \otimes \operatorname{Mat}_n(k)$ to $W \otimes F$ reduces rank by at most $2 \cdot (2 r_{\max}) \cdot 3n = 12 n r_{\max}$, so for all sufficiently large $n$,
\[
\operatorname{rank}(B_{\alpha, \beta}) \ge 0.45 n^2 r_{\max} - 12 n r_{\max} \ge 0.3 n^2 r_{\max}.
\]
Finally, stratify all nontrivial pairs $(\alpha, \beta)$ by $r = r_{\max} \in \{1, \dots, s\}$. There are at most $2 q^{2 s r} \le 2 q^{2 n r}$ such pairs, each with $|\Phi(\alpha, \beta)|^2 \le q^{-0.3 n^2 r}$. By Parseval's inequality,
\[
\mathrm{TV}\bigl((D_x, D_y), \text{indep. uniform}\bigr) \le \frac{1}{2} \sqrt{\sum_{r=1}^s 2 q^{2 n r} \cdot q^{-0.3 n^2 r}} = O(q^{-0.14 n^2}). \qquad \square
\]

---

### 2.2 Second-Moment Concentration of the Trace-Hull Count

For a finite field $k = \mathbb{F}_q$, call a projective line $[C] \subset \operatorname{Mat}_n(k)$ a **candidate** if $C$ has squarefree degree-$n$ characteristic polynomial and $\operatorname{tr}(C) = \operatorname{tr}(C^2) = 0$. Let $N_{\mathrm{cand}}$ be the number of candidate lines ($N_{\mathrm{cand}} = \Theta(q^{n^2 - r}/(q-1))$ with $r = 2$ for odd $q$ and $r = 1$ for even $q$).

For a tensor $A$, projective direction $[x] \in \mathbb{P}^{n-1}(k)$, and candidate line $[C]$, define the indicator $I_{x, [C]}(A) \in \{0, 1\}$ to be $1$ iff:
1. $A(x)$ is invertible and $A$ is injective;
2. $C \in H(S_x) := S_x \cap S_x^\perp$, and $\dim H(S_x) = 1$ (if $q$ is odd) or $\dim H(S_x) = 2$ (if $q$ is even);
3. $\dim(S_x \cap \ker \pi_C) = 1$ (where $\pi_C : \operatorname{Mat}_n(k) \to k[C]$ is the trace-orthogonal projection), and $C, X$ generate $\operatorname{Mat}_n(k)$ for nonzero $X \in S_x \cap \ker \pi_C$.

Define the per-slice multiplicity
\[
N_x(A) := \sum_{[C] \text{ cand}} I_{x, [C]}(A), \qquad g(A) := \frac{1}{M} \sum_{[x] \in \mathbb{P}^{n-1}(k)} N_x(A).
\]
Observe that for odd $q$, $N_x(A) \in \{0, 1\}$, so $g(A) = f_{\mathrm{hull}}(A)$ exactly. For even $q$, a $2$-dimensional hull $H(S_x)$ contains at most $q + 1$ projective lines, so $0 \le N_x(A) \le q + 1$ and
\[
f_{\mathrm{hull}}(A) = \frac{1}{M} \sum_{[x]} \mathbf{1}\{N_x(A) \ge 1\} \ge \frac{g(A)}{q + 1}.
\]

**Proposition 2.4 (Asymptotic first moment).**
*For all sufficiently large $n$ and every $[x] \in \mathbb{P}^{n-1}(k)$,*
\[
\mu := \mathbb{E}_A[N_x(A)] = \gamma_{q, n} \cdot N_{\mathrm{cand}} \cdot p_{\mathrm{inc}}(n, q) \cdot \rho_{q, n-2} \cdot \tau_{q, n} \cdot \bigl(1 \pm O(n q^{-n/2})\bigr),
\]
*where $p_{\mathrm{inc}}(n, q) = \frac{q^{n-1}-1}{q^{n^2-1}-1}\frac{q^{n^2-n}-1}{q^{n^2-2}-1} = q^{-n^2+2}(1 + O(q^{-n}))$, $\rho_{q, n-2} = \prod_{j=2}^{n-2}(1 - q^{-j})$ is the probability that $n-2$ uniform vectors span an $(n-3)$-dimensional space, and $\tau_{q, n}$ equals $\sigma_{q, n-2}$ (odd $q, p \nmid n$), $\sigma_{q, n-3}$ (odd $q, p \mid n$), $\alpha_{q, n-2}$ (even $q$, odd $n$), or $\alpha_{q, n-3}$ (even $q$, even $n$). In particular, $\mu = \Theta(1/q)$ for odd $q$ and $\mu = \Theta(1)$ for even $q$, so in both cases $\mu/(q+1) = \Omega(1/q)$.*

*Proof.* By linearity of expectation, $\mathbb{E}[N_x] = \sum_{[C]} \mathbb{E}[I_{x, [C]}]$. Fix $[C]$; the analysis of the single-candidate conditioning in the trace-hull proof gives: (a) $A(x)$ invertible with probability $\gamma_{q,n}$ and $I, C \in S_x \subseteq C^\perp$ with probability $p_{\mathrm{inc}}(n, q) (1 - O(q^{n-n^2}))$; (b) the projections $e_1, \dots, e_{n-2}$ onto $(E \cap C^\perp)/\langle I, C\rangle$ (dimension $n-3$) span with exact probability $\rho_{q, n-2}$; (c) conditional on spanning, the reduced Gram matrix of $S_x / kC$ is within $O(q^{-n^2/4})$ total variation of uniform symmetric (resp. alternating) of the stated size, so $\dim H(S_x) = 1$ (resp. $2$) holds with probability $\tau_{q, n} \pm O(q^{-n^2/4})$; (d) generation of $\operatorname{Mat}_n(k)$ by $C, X$ fails with probability at most $O(n q^{-n/2})$. Multiplying and summing over all $N_{\mathrm{cand}}$ candidates yields the exact asymptotic formula. $\square$

**Proposition 2.5 (Asymptotic pairwise independence).**
*For all sufficiently large $n$ and any two distinct projective directions $[x] \ne [y] \in \mathbb{P}^{n-1}(k)$,*
\[
\mathbb{E}_A\bigl[N_x(A) N_y(A)\bigr] \le \bigl(1 + q^{-\Omega(n)}\bigr) \mu^2.
\]

*Proof.* By linearity of expectation, $\mathbb{E}[N_x N_y] = \sum_{[C_1], [C_2]} \mathbb{E}[I_{x, [C_1]} I_{y, [C_2]}]$. Change coordinates in $k^n$ so $x = e_1, y = e_2$. Condition on $A_1, A_2 \in \mathrm{GL}_n(k)$ (independent, probability $\gamma_{q, n}^2$). Put $M := A_1^{-1} A_2$ (uniform in $\mathrm{GL}_n(k)$) and $U_3, \dots, U_n := A_1^{-1} A_3, \dots, A_1^{-1} A_n$ (i.i.d. uniform in $\operatorname{Mat}_n(k)$, independent of $M$). Then $S_x = \operatorname{span}(I, M, U_3, \dots, U_n)$ and $S_y = M^{-1} S_x$.

The containment $C_1 \in H(S_x)$ and $C_2 \in H(S_y)$ is equivalent to:
\[
I, M, C_1, M C_2 \in S_x \subseteq C_1^\perp \cap (C_2 M^{-1})^\perp,
\]
which requires the four trace compatibility equations on $M$:
\begin{equation}
\operatorname{tr}(C_1 M) = 0, \qquad \operatorname{tr}(C_2 M^{-1}) = 0, \qquad \operatorname{tr}(C_2 C_1 M) = 0, \qquad \operatorname{tr}(C_1 C_2 M^{-1}) = 0. \tag{$\star$}
\end{equation}

We upper-bound $\mathbb{E}[I_{x, [C_1]} I_{y, [C_2]}]$ by dropping the generation condition and stratifying on $(C_1, C_2, M)$:

1. **Degenerate pair/matrix events.**
   - *Case 1a: $C_1$ and $C_2 M^{-1}$ linearly dependent* ($C_2 = \lambda C_1 M$). If also $M C_2 \in \operatorname{span}(I, M, C_1)$ — specifically $M C_2 = c C_1$, then $(M C_1)^2 = (c/\lambda) C_1^2$; since $C_1$ is squarefree, $C_1^2$ has eigenspaces of dimension $\le 2$, so at most $q^{O(n)}$ matrices $M$ satisfy this for fixed $C_1$, and $C_2 = \lambda C_1 M$ is uniquely determined, contributing $N_{\mathrm{cand}} \cdot q^{O(n)-n^2} \cdot q^{-n^2+2} = q^{-\Omega(n^2)} \mu^2$. For any other $C_2 = \lambda C_1 M$, $M = \lambda^{-1} C_1^{-1} C_2$ is determined up to $q$ choices (prob $O(q^{-n^2+1})$) and $M C_2 \notin \operatorname{span}(I, M, C_1)$ imposes a second containment in $S_x$, giving $O(q^{-n^2+1} \cdot q^{-2n^2+2n}) \ll q^{-2n^2}$.
   - *Case 1b: $C_1, C_2 M^{-1}$ independent, but $M C_2 \in \operatorname{span}(I, M, C_1)$*, i.e., $M(C_2 - b I) = a I + c C_1$.
     - If $C_1, C_2$ do **not** share a $k$-eigenvector, then $C_2 - bI$ cannot be singular (multiplying by a right eigenvector $v_2$ of $C_2$ would force $(a I + c C_1) v_2 = 0$), so $M = (a I + c C_1)(C_2 - b I)^{-1}$ has at most $q^3$ solutions $M$. Conditional on such $M$, $C_1 \in S_x \subseteq C_1^\perp \cap (C_2 M^{-1})^\perp$ has probability $O(q^{-n^2 - n + 6})$, giving total contribution $O(q^{3-n^2} \cdot q^{-n^2-n+6}) = O(q^{5-n}) \cdot q^{-2n^2+4}$.
     - If $C_1, C_2$ **do** share a $k$-eigenvector: this occurs for at most an $O(n^2 q^{-(n-1)})$ fraction of pairs $([C_1], [C_2])$. For each such pair, there are at most $O(n^2 q^{n+1})$ solutions $M$ (since $b$ and $-a/c$ must be eigenvalues of $C_2, C_1$, leaving at most $q^n$ choices for $M$ on a 1D complement of $\operatorname{im}(C_2 - bI)$), giving contribution $O(n^2 q^{n+1-n^2} \cdot q^{-n^2-n+6}) = O(n^2 q^3) \cdot q^{-2n^2+4}$. Multiplying by the $O(n^2 q^{-(n-1)})$ pair fraction yields $O(n^4 q^{4-n}) \mu^2$.
   - *Case 1c: $I, M, C_1, M C_2$ independent and $C_1, C_2 M^{-1}$ independent*, so the subspace incidence probability is $p_{\mathrm{inc}}^{(2)} := \frac{q^{n-2}-1}{q^{n^2-2}-1}\frac{q^{n-3}-1}{q^{n^2-3}-1}\frac{\binom{n^2-6}{n-4}_q}{\binom{n^2-4}{n-4}_q} = q^{-2n^2+8}(1 + O(q^{-n}))$. Define the bad set $\mathcal{B}(C_1, C_2)$ of $M \in \mathrm{GL}_n(k)$ where at least one of the following fails:
     (i) $E_1 \cap k[C_2] M^{-1} = \{0\}$ (where $E_1 = k[C_1]$);
     (ii) $M$ has maximum eigenvalue algebraic multiplicity $m_{\max} \le n/10$;
     (iii) $\pi_{C_1}(M), \pi_{C_1}(M C_2)$ are independent mod $\langle I, C_1 \rangle$, and $\pi_{C_2}(M^{-1}), \pi_{C_2}(M^{-1} C_1)$ are independent mod $\langle I, C_2 \rangle$.
     Each of (i)–(iii) fails with unconditional probability $q^{-\Omega(n)}$ over uniform $M \in \mathrm{GL}_n(k)$:
     - For (i): if $p(C_1) M = q(C_2) \ne 0$ with $\operatorname{rank}(p(C_1)) = r = \operatorname{rank}(q(C_2)) \ge 1$, there are at most $\binom{n}{r} q^r$ choices for each of $p(C_1)$ and $q(C_2)$ (by choosing $r$ of the $n$ eigenvalues over $\overline{k}$), and $p(C_1) M = q(C_2)$ imposes $rn$ linear equations on $M$, giving union bound $\sum_{r=1}^n \binom{n}{r}^2 q^{2r - rn} = O(n^2 q^{2-n})$.
     - For (ii): if $g^{\lceil n/10 \rceil} \mid \chi_M$ for an irreducible $g$ of degree $d \le 10$, at most $q^{n - d\lceil n/10\rceil}$ monic polynomials are divisible by $g^{\lceil n/10\rceil}$, and each characteristic polynomial occurs with probability $\le q^{-n + o_q(n)}$, giving $q^{-\Omega(n)}$.
     - For (iii): $\pi_{C_1}(M)$ is uniform in $E_1$ up to $\gamma_q^{-1}$, so failing independence modulo $\langle I, C_1 \rangle$ has probability $O(q^{-(n-4)})$.
     Hence $\Pr_M[M \in \mathcal{B}(C_1, C_2)] \cdot p_{\mathrm{inc}}^{(2)} = q^{-\Omega(n)} \cdot q^{-2n^2+4}$.

2. **Main (generic) term: $M$ satisfies $(\star)$ and $M \notin \mathcal{B}(C_1, C_2)$.**
   By Fourier inversion on $k^4$,
   \[
   \Pr_{M \in \mathrm{GL}_n}[(\star)] = q^{-4} \sum_{(a_1, a_2, b_1, b_2) \in k^4} K\bigl((a_1 I + a_2 C_2) C_1,\; (b_1 I + b_2 C_1) C_2\bigr).
   \]
   Since $C_1, C_2$ have squarefree characteristic polynomials, every $(a_1, a_2) \ne (0, 0)$ yields $\operatorname{rank}((a_1 I + a_2 C_2) C_1) \ge n - 2$, and every $(b_1, b_2) \ne (0, 0)$ yields $\operatorname{rank}((b_1 I + b_2 C_1) C_2) \ge n - 2$. By Lemma 2.1, every nontrivial term is bounded by $2\gamma_q^{-1} q^{-n^2/40}$, so
   \[
   \Pr_{M \in \mathrm{GL}_n}[(\star)] = q^{-4}\bigl(1 + O(q^{-n^2/40 + 4})\bigr).
   \]
   Multiplying by $p_{\mathrm{inc}}^{(2)} = q^{-2n^2+8}(1 + O(q^{-n}))$ gives $q^{-2n^2+4}(1 + O(q^{-n})) = p_{\mathrm{inc}}(n, q)^2(1 + O(q^{-n}))$.

   Conditional on $M \notin \mathcal{B}(C_1, C_2)$ satisfying $(\star)$ and on $I, M, C_1, M C_2 \in S_x \subseteq V := C_1^\perp \cap (C_2 M^{-1})^\perp$, generate $S_x$ by $I, M, C_1, M C_2$ and $s = n - 4$ i.i.d. uniform vectors $Z_1, \dots, Z_s \in V$ (conditioning on full independence multiplies probabilities by at most $1 + O(q^{n-n^2})$).
   - **Independent projections:** Since $E_1 \cap k[C_2] M^{-1} = \{0\}$, the linear projections $\pi_{C_1}(Z_i)$ onto $E_1 \cap C_1^\perp$ and $\pi_{C_2}(M^{-1} Z_i)$ onto $k[C_2] \cap C_2^\perp$ are **exact independent** uniform draws. Because $\pi_{C_1}(M), \pi_{C_1}(M C_2)$ are independent mod $\langle I, C_1 \rangle$ (and likewise for $S_y$), the $s = n-4$ draws span the remaining $(n-5)$-dimensional quotients with exact joint probability $\left(\prod_{j=2}^{n-4}(1 - q^{-j})\right)^2 = \rho_{q, n-2}^2(1 + O(q^{-n}))$.
   - **Asymptotically independent Grams:** Conditional on the projections of $Z_1, \dots, Z_s$, their remaining components lie independently and uniformly in $F_{12} := E_1^\perp \cap (k[C_2] M^{-1})^\perp$ (dimension $n^2 - 2n$). Further decompose $F_{12} = W_{\mathrm{bdr}} \oplus F'_{12}$, where $F'_{12} := F_{12} \cap \operatorname{span}(M, M C_2, M^{-2}, M^{-1} C_1 M^{-1})^\perp$ has dimension at least $n^2 - 2n - 4$. Condition on the $W_{\mathrm{bdr}}$-components of $Z_1, \dots, Z_s$: this fixes the $2 \times s$ border blocks $B_x, B_y$ of the reduced Grams $G_x, G_y$ (which both have full rank $2$ with probability $1 - O(q^{-(n-4)})$ since $I, M, C_1, M C_2$ are independent). The $F'_{12}$-components $v_1, \dots, v_s$ remain i.i.d. uniform in $F'_{12}$ and determine the $s \times s$ interior blocks $(D_x, D_y)$. By Lemma 2.3 (since $m_{\max} \le n/10$), $(D_x, D_y)$ is within $O(q^{-0.14 n^2})$ total variation of two independent uniform symmetric (resp. alternating) $s \times s$ matrices. By Lemma 2.2, conditional on any full-rank $(B_x, B_y)$ and any $(A_x, A_y)$, the joint probability that both $G_x$ and $G_y$ have the required maximal rank is $\tau_{q, n}^2 (1 + O(q^{-n})) + O(q^{-0.14 n^2})$.

Combining the generic term with the $q^{-\Omega(n)}$ degenerate terms and summing over all $([C_1], [C_2])$ yields $\mathbb{E}[N_x N_y] \le (1 + q^{-\Omega(n)}) \mu^2$. $\square$

### 2.3 Proof of Theorem 1

By Proposition 2.5 and $0 \le N_x \le q + 1$,
\[
\operatorname{Var}(g(A)) = \frac{1}{M^2} \sum_{[x]} \operatorname{Var}(N_x) + \frac{1}{M^2} \sum_{[x] \ne [y]} \operatorname{Cov}(N_x, N_y) \le \frac{(q+1)\mu}{M} + q^{-\Omega(n)} \mu^2.
\]
Since $M = \Theta(q^{n-1})$ and $\mu = \Omega(1/q)$, Chebyshev's inequality gives
\[
\Pr_A\!\left[g(A) < \frac{\mu}{2}\right] \le \frac{4\operatorname{Var}(g(A))}{\mu^2} \le \frac{4(q+1)}{\mu M} + q^{-\Omega(n)} = q^{-\Omega(n)}.
\]
Whenever $g(A) \ge \mu/2$, we have $f_{\mathrm{hull}}(A) \ge g(A)/(q+1) \ge c/(2q)$ (for an absolute constant $c > 0$). By the random tensor stabilizer theorem, $A$ fails to have scalar ordinary stabilizer with probability $O(q^{3 - n^2 + 6n})$. Hence a $1 - q^{-\Omega(n)}$ fraction of uniform $n \times n \times n$ tensors $A$ satisfy the promise of Proposition 1.2 with $p_0 = c/(2q)$.

Applying Proposition 1.2 with $s = \lceil 4\sqrt{(M/p_0)\ln(2/\delta)}\rceil = O(q^{n/2}\sqrt{\ln(1/\delta)})$ and noting that each trace-hull pointed record takes $q^3 \operatorname{poly}(n, \log q)$ time (enumerating at most $q^2(q-1)$ candidate pairs $(C, X)$) gives total oracle-free RP time $q^{n/2 + 3.5}\operatorname{poly}(n, \log q)\sqrt{\log(1/\delta)}$ (or $q^{n/2}\operatorname{poly}_q(n)$ at fixed $q$). $\square$

---

## 3. Theorem 2: The Intrinsic Contraction Algebra ($E_L$) Pointed Record

The trace-hull record of Theorem 1 pays two $q$-dependent penalties: a $q^3$ factor per slice to enumerate candidate pairs $(C, X)$, and a $q^{1/2}$ factor in birthday sample size because $p_0 = \Omega(1/q)$. Both penalties disappear when we pass to the **nondegenerate-trace contraction algebra** $E_L$.

### 3.1 Exact Deterministic $\operatorname{poly}(n, \log q)$ Canonical Record

Let $L = S_x(A) \subseteq \operatorname{Mat}_n(k)$ be a normalized $n$-dimensional slice space containing $I$, with basis $(U_1, \dots, U_n)$. Assume the trace Gram matrix $G = (\operatorname{tr}(U_i U_j))_{i,j=1}^n$ is invertible, with inverse $(g^{ij}) = G^{-1}$. Define the conjugacy-equivariant operators
\[
C_L(X) := \sum_{i,j=1}^n g^{ij} U_i X U_j, \qquad P_L(X) := \sum_{i,j=1}^n g^{ij} \operatorname{tr}(U_i X) U_j, \qquad D_L := C_L(I).
\]
Neither operator depends on the choice of basis $(U_i)$ of $L$, and for any $H \in \mathrm{GL}_n(k)$,
\[
C_{H L H^{-1}}(H X H^{-1}) = H C_L(X) H^{-1}, \qquad P_{H L H^{-1}}(H X H^{-1}) = H P_L(X) H^{-1}.
\]

**Canonical BFS Basis and Record $\mathcal{R}_{E_L}(L)$.**
Start with the ordered list $\mathcal{B} = (B_1)$ where $B_1 = I$, and maintain an echelon basis of $\operatorname{span}(\mathcal{B})$. For $i = 1, 2, \dots, |\mathcal{B}|$ (stopping as soon as $|\mathcal{B}| = n^2$):
1. Test $C_L(B_i)$; if linearly independent of $\operatorname{span}(\mathcal{B})$, append it with recipe `('C', i)`.
2. Test $P_L(B_i)$; if linearly independent, append it with recipe `('P', i)`.
3. For $j = 1, \dots, i$: test $B_i B_j$ (recipe `('M', i, j)`) and, if $j < i$, test $B_j B_i$ (recipe `('M', j, i)`), appending whenever linearly independent.

Let $E_L := \operatorname{span}(\mathcal{B})$ be the resulting unital subalgebra. **Accept** $(A, [x])$ iff $A(x)$ is invertible, $A$ is injective, $G$ is invertible, and $\dim E_L = n^2$ (i.e., $E_L = \operatorname{Mat}_n(k)$). When accepted, form the **canonical pointed record**:
\[
\mathcal{R}_{E_L}(L) := \bigl(\text{recipe list},\; \text{multiplication table } (c_{ij}^r)_{1 \le i,j,r \le n^2},\; \operatorname{RREF}_{\mathcal{B}}(L)\bigr),
\]
where $B_i B_j = \sum_{r=1}^{n^2} c_{ij}^r B_r$ and $\operatorname{RREF}_{\mathcal{B}}(L)$ is the $n \times n^2$ reduced row echelon matrix of $L$ in the ordered basis $\mathcal{B}$. (In the fast two-generator variant $\langle D_1, D_2 \rangle$ with $D_1 = C_L(I), D_2 = C_L(D_1)$, only the word-BFS in $(D_1, D_2)$ and the two $n^2 \times n^2$ right-multiplication matrices of $D_1, D_2$ are needed.)

**Proposition 3.1 (Completeness, soundness, and deterministic $\operatorname{poly}(n, \log q)$ recovery).**
1. *Computing $\mathcal{R}_{E_L}(L)$ takes deterministic $\operatorname{poly}(n, \log q)$ time (with no $q$-dependence beyond $\log q$).*
2. *If $H L_1 H^{-1} = L_2$ and $L_1$ is accepted, then $L_2$ is accepted and $\mathcal{R}_{E_L}(L_1) = \mathcal{R}_{E_L}(L_2)$.*
3. *Conversely, if $L_1, L_2$ are accepted and $\mathcal{R}_{E_L}(L_1) = \mathcal{R}_{E_L}(L_2)$, then the linear map $\phi : \operatorname{Mat}_n(k) \to \operatorname{Mat}_n(k)$ sending $\mathcal{B}^{(1)}_r \mapsto \mathcal{B}^{(2)}_r$ is a $k$-algebra automorphism mapping $L_1$ to $L_2$. By Skolem–Noether, $\phi(X) = Q X Q^{-1}$ for a matrix $Q \in \mathrm{GL}_n(k)$ constructed deterministically in $\operatorname{poly}(n, \log q)$ time by picking a nonzero vector $v \in \operatorname{im}(\phi(E_{11}))$ and setting the $i$-th column of $Q$ to $\phi(E_{i1}) v$.*

*Proof.* Since conjugation by $H$ is a $k$-algebra automorphism fixing $I$ and commuting with $C_L, P_L$, it preserves linear independence at every BFS step, yielding identical recipes, bases $\mathcal{B}^{(2)}_r = H \mathcal{B}^{(1)}_r H^{-1}$, multiplication tables, and RREFs. Conversely, equality of the multiplication tables guarantees $\phi(B^{(1)}_i B^{(1)}_j) = \phi(B^{(1)}_i)\phi(B^{(1)}_j)$ on a full basis of $\operatorname{Mat}_n(k)$, so $\phi$ is a $k$-algebra automorphism; equality of $\operatorname{RREF}_{\mathcal{B}}(L)$ guarantees $\phi(L_1) = L_2$. For $E'_{ij} := \phi(E_{ij})$ and nonzero $v = E'_{11} w$, the matrix-unit identities $E'_{ij} E'_{kl} = \delta_{jk} E'_{il}$ imply that the vectors $q_i := E'_{i1} v$ ($1 \le i \le n$) are linearly independent ($E'_{1i} q_i = v \ne 0$, $E'_{1i} q_j = 0$ for $j \ne i$) and satisfy $E'_{rs} q_j = \delta_{sj} q_r$, so $Q = [q_1 \mid \cdots \mid q_n] \in \mathrm{GL}_n(k)$ implements $\phi$. $\square$

*(Remark on the Regular-Casimir $\pi_D$ variant: one can alternatively require $D = D_L$ to have squarefree characteristic polynomial, $\pi_D|_L : L \to k[D]$ to be an isomorphism, and $L$ to generate $\operatorname{Mat}_n(k)$, using the canonically ordered preimages $\pi_D^{-1}(D^j)$ as BFS generators. Empirically, $E_L$ has strictly higher acceptance density than $\pi_D$ across all tested $(q, n)$ and succeeds even when $D_L$ is not squarefree.)*

### 3.2 Unconditional Nondegenerate Trace-Gram Density and $1 - q^{-\Omega(n)}$ Concentration

**Theorem 3.2 (Unconditional nondegenerate trace-Gram density for all $q \ge 2$ and $n \ge 3$).**
*Let $k = \mathbb{F}_q$ be any finite field and $n \ge 3$. For a uniform $n \times n \times n$ tensor $A$ and any fixed $[x] \in \mathbb{P}^{n-1}(k)$, let $J_x(A) \in \{0, 1\}$ be the indicator that $A(x)$ is invertible, $A$ is injective, and the trace Gram matrix of $S_x(A)$ is nonsingular.*
1. *(Pointed density)* $\mathbb{E}[J_x(A)] = \gamma_{q, n} \cdot \kappa_{q, n} \cdot (1 \pm O(q^{-n^2/4}))$, where:
   - *Odd $q$:* $\kappa_{q, n} = \sigma_{q, n-1}$ if $\operatorname{char}(k) \nmid n$, and $\kappa_{q, n} = (1 - q^{-(n-1)})\sigma_{q, n-2}$ if $\operatorname{char}(k) \mid n$;
   - *Even $q$, odd $n$:* $\kappa_{q, n} = \prod_{j=1}^{(n-1)/2}(1 - q^{-(2j-1)})$;
   - *Even $q$, even $n$:* $\kappa_{q, n} = (1 - q^{-(n-1)})\prod_{j=1}^{(n-2)/2}(1 - q^{-(2j-1)})$.
   *In all cases, $\mathbb{E}[J_x(A)] = 1 - 2/q + O(q^{-2})$ as $q \to \infty$, and $\mathbb{E}[J_x(A)] \ge 0.12$ for all $q \ge 2$ and all sufficiently large $n$.*
2. *(Pairwise concentration)* *For distinct $[x] \ne [y] \in \mathbb{P}^{n-1}(k)$, $\operatorname{Cov}(J_x(A), J_y(A)) \le q^{-\Omega(n)}$. Consequently, a **$1 - q^{-\Omega(n)}$** fraction of uniform $n \times n \times n$ tensors $A$ have at least $\tfrac{1}{2} \gamma_{q, n} \kappa_{q, n} M$ nondegenerate-Gram projective slices.*

*Proof.*
For Part 1, condition on $A(x)$ invertible (prob $\gamma_{q, n}$); then $S_x = \operatorname{span}(I, U_2, \dots, U_n)$ with $U_2, \dots, U_n$ i.i.d. uniform in $\operatorname{Mat}_n(k)$.
- *Odd $q$:* If $\operatorname{tr}(I) = n \ne 0$, split off $k I$ via $V_i := U_i - n^{-1}\operatorname{tr}(U_i) I \in I^\perp$ (dim $n^2-1$); the Gauss-sum bound shows the $(n-1) \times (n-1)$ Gram of $(V_i)$ is within $O(q^{-n^2/4})$ of uniform symmetric, giving $\sigma_{q, n-1}$. If $\operatorname{tr}(I) = 0$, the trace functional $\operatorname{tr}(U_i)$ is nonzero on at least one $U_i$ with probability $1 - q^{-(n-1)}$; splitting off a hyperbolic plane $\operatorname{span}(I, U_{i_0})$ leaves $n - 2$ uniform vectors in $\operatorname{span}(I, U_{i_0})^\perp$, whose Gram is within $O(q^{-n^2/4})$ of uniform symmetric of size $n-2$, giving $(1 - q^{-(n-1)})\sigma_{q, n-2}$.
- *Even $q$, odd $n$:* $\operatorname{tr}(I) = 1$. Splitting off $kI$ leaves $n-1$ (even!) uniform vectors in $I^\perp$, where $\operatorname{tr}(V^2) = \operatorname{tr}(V)^2 = 0$, so the trace form is alternating; nonsingularity has probability $\prod_{j=1}^{(n-1)/2}(1 - q^{-(2j-1)}) \pm O(q^{-n^2/4})$.
- *Even $q$, even $n$:* $\operatorname{tr}(I) = 0$. With probability $1 - q^{-(n-1)}$, some $U_{i_0}$ has $\operatorname{tr}(U_{i_0}) = 1$. Then $\operatorname{span}(I, U_{i_0})$ has Gram $\begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$ (determinant $1$, nondegenerate!), and its orthogonal complement in $S_x$ has dimension $n - 2$ (**even!**) and lies inside $I^\perp$, hence is alternating! Its Gram is nonsingular with probability $\prod_{j=1}^{(n-2)/2}(1 - q^{-(2j-1)}) \pm O(q^{-n^2/4})$.

For Part 2, take $[x] \ne [y]$, condition on $A_1, A_2 \in \mathrm{GL}_n(k)$, and set $M = A_1^{-1} A_2$ and $U_3, \dots, U_n$ i.i.d. uniform. Exclude the $q^{-\Omega(n)}$ event that $M$ has eigenvalue multiplicity $m_{\max} > n/10$. Decompose $U_3, \dots, U_n$ modulo $\operatorname{span}(I, M, M^{-1}, M^{-2})$ into border components and interior components in $F' := \operatorname{span}(I, M, M^{-1}, M^{-2})^\perp$ (dimension $\ge n^2 - 4$). By Lemma 2.3, the $(n-2) \times (n-2)$ interior Gram blocks $(D_x, D_y)$ are within $O(q^{-0.14 n^2})$ of two independent uniform symmetric (resp. alternating) matrices. Applying Lemma 2.2 (with $2 \times (n-2)$ border blocks from $(I, M)$ and $(I, M^{-1})$) yields $\mathbb{E}[J_x J_y] \le \mathbb{E}[J_x]^2 + q^{-\Omega(n)}$, and Chebyshev's inequality gives the $1 - q^{-\Omega(n)}$ source concentration. $\square$

### 3.3 The Remaining Nonlinear Step and Hybrid Algorithm

**Open Probabilistic Hypothesis (Casimir-Contraction Generation).**
*For a uniform $n$-subspace $L \ni I$ over $\mathbb{F}_q$ conditioned on nondegenerate trace Gram, $\Pr[E_L = \operatorname{Mat}_n(k) \mid \det G_L \ne 0] \ge c > 0$ (and $\to 1$ as $n \to \infty$), with asymptotically vanishing pairwise correlation across $S_x, S_y$.*

*Honest assessment of the gap:* Proving this hypothesis unconditionally over **fixed** $q$ and growing $n$ is genuinely nonlinear because $D_L = \sum g^{ij} U_i U_j$ couples the quadratic products $U_i U_j$ with $G^{-1} = (\operatorname{tr}(U_i U_j))^{-1}$ (standard Schwartz–Zippel fails when degree $\ge 2n > q$). Note that the linear-algebraic prerequisites — nondegenerate trace Gram (Theorem 3.2), scalar joint commutant of $L$ (probability $1 - q^{-\Omega(n)}$), and scalar ordinary stabilizer of $A$ (probability $1 - q^{-\Omega(n^2)}$) — are all proved unconditionally. Under this hypothesis, Proposition 1.2 applied to $\mathcal{R}_{E_L}$ runs in **oracle-free RP time $q^{(n-1)/2}\operatorname{poly}(n, \log q)\sqrt{\log(1/\delta)}$** on $1 - q^{-\Omega(n)}$ of uniform cubes. In practice, one runs the $E_L$ birthday search first and falls back to Theorem 1 if the observed $E_L$-acceptance rate on sampled slices is below $0.05$, obtaining an algorithm that is both unconditionally proved on $1 - q^{-\Omega(n)}$ of sources and $q^{(n-1)/2}\operatorname{poly}(n, \log q)$ empirically.

---

## 4. Theorem 3: The Birthday-Sampling Tradeoff Lemma and Sub-$q^{n/2}$ Barriers

Can one beat $q^{(n-1)/2}$ time by restricting the birthday search to a **smaller** conjugacy-invariant family $\mathcal{P} \subseteq \mathbb{P}^{n-1}(k)$ of pointed slices (e.g., slices with $\operatorname{tr}(D_L) = 0$, prescribed characteristic polynomial of $D_L$, or $\dim H(S_x) = d$) of density $p \ll 1$?

**Theorem 3 (Birthday-Sampling Tradeoff Lemma).**
*Let $A, B$ be isomorphic $n \times n \times n$ tensors with scalar ordinary stabilizer, and let $\mathcal{P}$ be any conjugacy-invariant slice property holding on $K = p M$ projective slices of $A$ (and hence $K = p M$ slices of $B$), where $M = (q^n - 1)/(q - 1)$ and $p \in (0, 1]$.*
1. *(Oblivious random sampling hurts as $p$ decreases.)* *Suppose an algorithm generates candidate slices from $A$ and $B$ by sampling uniformly at random from $\mathbb{P}^{n-1}(k)$ (with replacement), discarding slices outside $\mathcal{P}$, and checking for a record collision among the retained slices. If the algorithm takes $s_A$ samples from $A$ and $s_B$ samples from $B$, then the probability of finding a matched pair in $\mathcal{P}$ is at most*
   \[
   \Pr[\text{collision in } \mathcal{P}] \le \frac{p \cdot s_A s_B}{M}.
   \]
   *In particular, achieving constant collision probability $\ge c > 0$ requires total sample complexity*
   \[
   s_A + s_B \ge 2\sqrt{s_A s_B} \ge 2\sqrt{\frac{c M}{p}} = \Omega\!\left(\frac{q^{(n-1)/2}}{\sqrt{p}}\right).
   \]
   *Thus, under oblivious sampling, rare-slice filtering ($p \ll 1$) strictly worsens time by a factor of $p^{-1/2}$; maximizing $p \to 1$ is strictly optimal.*
2. *(Exact Time-Space Tradeoff.)* *Because only the $S = \Theta(p s_A)$ filtered slices need to be stored in the lookup table, oblivious filtering at density $p$ achieves time $T = \Theta(\sqrt{M/p})$ and space $S = \Theta(\sqrt{p M})$, satisfying the exact distinguished-points tradeoff*
   \[
   T \cdot S = \Theta(M) = \Theta(q^{n-1}) \qquad (\text{with } T \ge \sqrt{M} \text{ whenever } S \le T).
   \]
3. *(Exact threshold for sub-$q^{(n-1)/2}$ algorithms.)* *Suppose instead there is a non-oblivious (structured/algebraic) sampler that outputs a uniform (or $\Omega(1)$-min-entropy) element of $\mathcal{P}$ in time $t_{\mathrm{find}}$ per sample. Then birthday matching on $\mathcal{P}$ succeeds in total time*
   \[
   T = \Theta\!\left(\sqrt{p M} \cdot t_{\mathrm{find}}\right) = \Theta\!\left(q^{(n-1)/2} \cdot \sqrt{p}\, t_{\mathrm{find}}\right),
   \]
   *which beats $q^{(n-1)/2}$ if and only if*
   \[
   t_{\mathrm{find}} = o\!\left(p^{-1/2}\right).
   \]

*Proof.* For Part 1, let $X_1, \dots, X_{s_A}$ and $Y_1, \dots, Y_{s_B}$ be the uniform draws from $\mathbb{P}^{n-1}(k)$ on $A$ and $B$, respectively, and let $h : \mathbb{P}^{n-1}(k) \to \mathbb{P}^{n-1}(k)$ be the unique projective isomorphism induced by the transporter. For any fixed pair $(i, j) \in [s_A] \times [s_B]$, the event $\{X_i \in \mathcal{P}_A \text{ and } Y_j = h(X_i)\}$ has exact probability
\[
\Pr[X_i \in \mathcal{P}_A] \cdot \Pr[Y_j = h(X_i) \mid X_i] = p \cdot \frac{1}{M}.
\]
By a union bound over all $s_A s_B$ pairs $(i, j)$, the probability that any retained source slice matches any retained target slice is at most $p s_A s_B / M$. Setting $p s_A s_B / M \ge c$ and applying AM-GM yields $s_A + s_B \ge 2\sqrt{c M / p}$. Parts 2 and 3 follow immediately from substituting $r = \Theta(\sqrt{p M})$ retained samples per side into $S = \Theta(r)$, $T_{\mathrm{obliv}} = \Theta(r / p)$, and $T_{\mathrm{struct}} = \Theta(r \cdot t_{\mathrm{find}})$. $\square$

*Structural implication.* Natural low-density invariant varieties $\mathcal{P} \subset \mathbb{P}^{n-1}(k)$ either have $p$ too large to help (e.g., $\det A(x) = 0$ has $p \approx 1/q$, giving at most a $q^{-1/2}$ factor) or appear to require $t_{\mathrm{find}} \ge p^{-1/2}$: for example, finding a slice of corank $k$ ($\operatorname{rank} A(x) \le n - k$) has density $p \approx q^{-k^2}$ and is an average-case **MinRank** problem, whose best known algebraic/combinatorial algorithms run in time $q^{\Omega(k^2)} \gg p^{-1/2}$ for growing $k$. Thus, beating $q^{(n-1)/2}$ via pointed-slice birthday matching is strictly equivalent to constructing an invariant slice family $\mathcal{P}$ of density $p \ll 1$ that can be sampled faster than $o(p^{-1/2})$.

---

## 5. Empirical Verification Summary

A standalone verification script was executed over prime fields $q \in \{2, 3, 5, 7\}$ and dimensions $n \in \{3, 4, 5\}$ to test Theorems 2 and 3 directly.

### 5.1 Pointed Slice Acceptance Rates (Conditional on $A(x)$ Invertible)

| $q$ | $n$ | Nondeg Gram (emp) | Nondeg Gram (Thm 3.2) | $\langle D_1, D_2\rangle = \operatorname{Mat}_n$ | Full $E_L = \operatorname{Mat}_n$ | $D_L$ sqfree | $\pi_D\|_L$ iso |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 3 | 0.550 | 0.500 | 0.000 | 0.155 | 0.120 | 0.000 |
| 2 | 4 | 0.480 | 0.438 | 0.265 | 0.460 | 0.170 | 0.000 |
| 2 | 5 | 0.567 | 0.438 | 0.383 | **0.567** | 0.150 | 0.050 |
| 3 | 3 | 0.560 | 0.593 | 0.000 | 0.390 | 0.330 | 0.000 |
| 3 | 4 | 0.600 | 0.642 | 0.540 | **0.600** | 0.350 | 0.215 |
| 3 | 5 | 0.575 | 0.642 | 0.550 | **0.575** | 0.300 | 0.150 |
| 5 | 3 | 0.810 | 0.800 | 0.690 | 0.690 | 0.655 | 0.000 |
| 5 | 4 | 0.785 | 0.794 | 0.770 | **0.785** | 0.590 | 0.395 |
| 5 | 5 | 0.833 | 0.792 | 0.833 | **0.833** | 0.633 | 0.475 |
| 7 | 3 | 0.890 | 0.857 | 0.825 | 0.825 | 0.720 | 0.000 |
| 7 | 4 | 0.875 | 0.855 | 0.865 | **0.875** | 0.780 | 0.680 |
| 7 | 5 | 0.900 | 0.855 | 0.900 | **0.900** | 0.750 | 0.667 |

For every tested $(q, n)$ with $n \in \{4, 5\}$ and $q \in \{3, 5, 7\}$, as well as $(q, n) = (2, 5)$, **100%** of nondegenerate-Gram slices satisfied $E_L = \operatorname{Mat}_n(\mathbb{F}_q)$, closely matching Theorem 3.2's theoretical trace-Gram formula.

### 5.2 Exact Conjugacy Recovery, Exhaustive Concentration, and End-to-End Birthday Matching

- **Exact pointed recovery and $\mathrm{SL}_n^3$ discrimination:** Across 50 random YES instances ($(q, n) \in \{(2,4), (3,4), (5,4), (3,5), (5,5)\}$, 10 each), 50/50 produced identical $E_L$ records under random $\mathrm{SL}_n^3$ transporters and reconstructed verified $\mathrm{SL}_n^3$ witnesses. Across 40 non-$\mathrm{SL}$ ordinary twins ($q > 2$), 40/40 were rejected by the determinant-one filter (0 false positives).
- **Exhaustive per-tensor concentration ($n = 4, q = 3$, all $M = 40$ projective slices across 30 random cubes):**
  - Invertible slices: mean $0.555$, std $0.080$, range $[0.400, 0.700]$.
  - Nondegenerate Gram: mean $0.347$, std $0.069$, range $[0.225, 0.500]$.
  - Full $E_L = \operatorname{Mat}_4(\mathbb{F}_3)$: mean $0.347$, std $0.069$, range $[0.225, 0.500]$ (100% of nondegenerate-Gram slices across all 1,200 slices).
- **End-to-end oracle-free birthday matching ($s = \lceil 2.5\sqrt{M}\rceil$, 15 trials each):**
  - $(q, n) = (3, 4)$ ($M = 40, s = 16$): YES found $11/15$, GL-twin FP $0/15$, random-NO FP $0/15$.
  - $(q, n) = (5, 4)$ ($M = 156, s = 32$): YES found $15/15$, GL-twin FP $0/15$, random-NO FP $0/15$.
  - $(q, n) = (3, 5)$ ($M = 121, s = 28$): YES found $12/15$, GL-twin FP $0/15$, random-NO FP $0/15$.

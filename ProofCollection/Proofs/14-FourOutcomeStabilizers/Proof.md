# Infinite Mutually 3-Fold Unbiased 4-Outcome Stabilizer Families, the Exact m-k Symmetric Degree-4 Hankel Spectral Bound, and l-Fold Bargmann Holonomy

## Proofs

---

## 1. Proof of Lemma 1.1 and Theorem 1

### Proof of Lemma 1.1

(1) For two isotropic subspaces $G_r, G_s \subset \mathbb{F}_2^{2n}$ of dimension $2$, the associated $4$-outcome Pauli stabilizer measurements are pairwise unbiased if and only if no nonzero Pauli operator in $G_s$ commutes with all of $G_r$, i.e., $G_r^\perp \cap G_s = \{0\}$. In coordinates with respect to the chosen bases $\{g_{r,1}, g_{r,2}\}$ and $\{g_{s,1}, g_{s,2}\}$, this condition is $\ker(M_{rs}) = \{0\}$, which is equivalent to $M_{rs} \in \mathrm{GL}_2(\mathbb{F}_2)$.

(2) Let $b \in G_j \setminus \{0\}$ have coordinate vector $u \in \mathbb{F}_2^2 \setminus \{0\}$ and $c \in G_\ell \setminus \{0\}$ have coordinate vector $v \in \mathbb{F}_2^2 \setminus \{0\}$. Then $b + c \in G_i^\perp$ if and only if $M_{ij} u + M_{i\ell} v = 0$ over $\mathbb{F}_2$, which since $M_{i\ell} \in \mathrm{GL}_2(\mathbb{F}_2)$ holds if and only if $v = M_{i\ell}^{-1} M_{ij} u$. For this unique $v$, the symplectic inner product is
$$\langle b, c \rangle = u^T M_{j\ell} v = u^T \big(M_{j\ell} M_{i\ell}^{-1} M_{ij}\big) u = u^T R_{ij\ell} u \pmod 2.$$
By the symplectic characterization of $3$-fold unbiasedness for Pauli stabilizer triples (no commuting nonzero pair $(b, c) \in (G_j \setminus \{0\}) \times (G_\ell \setminus \{0\})$ satisfies $b + c \in G_i^\perp$), the condition holds for $(i, j, \ell)$ if and only if $u^T R_{ij\ell} u = 1 \pmod 2$ for all three nonzero vectors $u \in \{(1,0), (0,1), (1,1)\}$. Evaluating on these three vectors gives
$$(R_{ij\ell})_{11} = 1, \qquad (R_{ij\ell})_{22} = 1, \qquad (R_{ij\ell})_{12} + (R_{ij\ell})_{21} = 1 \pmod 2,$$
which uniquely characterizes $R_{ij\ell} \in \{L, L^T\}$, where $L = \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix}$ and $L^T = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$. $\square$

### Proof of Theorem 1

**(1)–(2)** By definition, $\Omega_m^T = \Omega_m$ and $\operatorname{diag}(\Omega_m) = 0$ over $\mathbb{F}_2$, so $\Omega_m$ defines an alternating bilinear form on $\mathbb{F}_2^{2m}$. By the classification of alternating bilinear forms over $\mathbb{F}_2$, every such form of rank $2n$ is congruent to the direct sum of the standard symplectic form on $\mathbb{F}_2^{2n}$ and a zero form of dimension $2m - 2n$; hence there exists a linear map $\phi : \mathbb{F}_2^{2m} \to \mathbb{F}_2^{2n}$ pulling back the standard symplectic form to $\Omega_m$, realizing $\Omega_m$ as the symplectic Gram matrix of $2m$ Pauli operators on $n = \frac{1}{2}\operatorname{rank}_{\mathbb{F}_2}(\Omega_m)$ qubits.

Since each $2 \times 2$ diagonal block of $\Omega_m$ is $0_{2\times 2}$, each pair of generators spans a $2$-dimensional isotropic subspace $G_r \subset \mathbb{F}_2^{2n}$ (linear independence of the two generators of $G_r$ is guaranteed because $M_{rs} \in \{L, L^T\} \subset \mathrm{GL}_2(\mathbb{F}_2)$ for any $s \ne r$). For any triple of indices $1 \le i < j < \ell \le m$, the three cyclic products of Lemma 1.1(2) are:
- $(i, j, \ell)$: $M_{j\ell} M_{i\ell}^{-1} M_{ij} = L L^{-1} L = L$,
- $(j, \ell, i)$: $M_{\ell i} M_{ji}^{-1} M_{j\ell} = L^T (L^T)^{-1} L = L$,
- $(\ell, i, j)$: $M_{ij} M_{\ell j}^{-1} M_{\ell i} = L (L^T)^{-1} L^T = L$.

Hence every pair is unbiased and every triple is $3$-fold unbiased by Lemma 1.1.

To compute $\operatorname{rank}_{\mathbb{F}_2}(\Omega_m)$, note that over $\mathbb{F}_2$, $L^2 = I_2$, so $L^{-1} = L$, and set
$$M := L^{-1} L^T = L L^T = \begin{pmatrix} 1 & 1 \\ 1 & 0 \end{pmatrix}.$$
Then $M^2 = \begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix}$, $M^3 = I_2$, and $I_2 + M + M^2 = 0$. A vector $v = (v_0, \dots, v_{m-1}) \in (\mathbb{F}_2^2)^m$ lies in $\ker(\Omega_m)$ if and only if for every $r \in \{0, \dots, m - 1\}$,
$$\sum_{s < r} L^T v_s + \sum_{s > r} L v_s = 0 \iff \sum_{s < r} M v_s + \sum_{s > r} v_s = 0,$$
where we multiplied on the left by $L^{-1} = L$. Subtracting equation $r$ from equation $r + 1$ (equivalently adding them over $\mathbb{F}_2$) yields
$$M v_r + v_{r+1} = 0 \iff v_{r+1} = M v_r \qquad (0 \le r \le m - 2).$$
Thus every kernel vector has the unique geometric-progression form $v_s = M^s u$ for some $u \in \mathbb{F}_2^2$. Substituting $v_s = M^s u$ into equation $r = 0$ gives
$$\left(\sum_{s=1}^{m-1} M^s\right) u = 0,$$
and when this holds, every equation $r \ge 1$ also holds automatically by the difference relation $v_{r+1} = M v_r$. Using $M^3 = I_2$ and $I_2 + M + M^2 = 0$, the sum $\sum_{s=1}^{m-1} M^s$ equals:
- $0$ if $m - 1 \equiv 0 \pmod 3$ (i.e., $m \equiv 1 \pmod 3$), giving $\dim\ker(\Omega_m) = 2$ and $\operatorname{rank}_{\mathbb{F}_2}(\Omega_m) = 2m - 2$;
- $M \in \mathrm{GL}_2(\mathbb{F}_2)$ if $m - 1 \equiv 1 \pmod 3$, giving $\dim\ker(\Omega_m) = 0$ and $\operatorname{rank}_{\mathbb{F}_2}(\Omega_m) = 2m$;
- $M + M^2 = I_2 \in \mathrm{GL}_2(\mathbb{F}_2)$ if $m - 1 \equiv 2 \pmod 3$, giving $\dim\ker(\Omega_m) = 0$ and $\operatorname{rank}_{\mathbb{F}_2}(\Omega_m) = 2m$.

This proves parts (1) and (2).

**(3)** For $m = 4 \equiv 1 \pmod 3$, $n_{\min}(\Omega_4) = 3$ qubits ($d = 8$). Explicitly, the four isotropic $2$-dimensional subspaces
$$G_1 = \langle ZII, IZI \rangle, \quad G_2 = \langle XII, IXI \rangle, \quad G_3 = \langle IYX, YXY \rangle, \quad G_4 = \langle YIX, XYZ \rangle$$
have pairwise commutation matrices in $\mathrm{GL}_2(\mathbb{F}_2)$ and satisfy $R_{ij\ell} \in \{L, L^T\}$ for all $4$ triples (direct matrix check confirms $A_a B_b A_a = \frac{1}{4} A_a$ for all $6$ pairs and $A_a B_b C_c A_a + A_a C_c B_b A_a = \frac{1}{8} A_a$ for all $4$ triples). Direct diagonalization of all $4^4 = 256$ Hermitian operators $S_{abcd} = A_a + B_b + C_c + D_d$ on $\mathbb{C}^8$ shows that every $S_{abcd}$ has one of only two spectra (each eigenvalue of multiplicity $2$):
- $\{0,\; \frac{3 - \sqrt{3}}{2},\; 1,\; \frac{3 + \sqrt{3}}{2}\}$ (top eigenvalue $\frac{3 + \sqrt{3}}{2} \approx 2.36602540$), or
- $\{0.125441,\; 0.364335,\; 1.167452,\; 2.342772\}$.

Hence $\max_{a,b,c,d}\|S_{abcd}\| = \frac{3 + \sqrt{3}}{2}$. By the standard dual upper bound on the white-noise compatibility visibility of projective measurements,
$$\eta^*(4, 4) \le \eta(A, B, C, D) \le \frac{1}{4}\max_{a,b,c,d}\|A_a + B_b + C_c + D_d\| = \frac{3 + \sqrt{3}}{8} \approx 0.59150635. \quad \square$$

---

## 2. Proof of Theorem 2

**(1) Exact Operator Moments.** Expand $S_{\vec{a}}^p = \big(\sum_{r=1}^m A^{(r)}_{a_r}\big)^p$ into $m^p$ operator words of length $p$, and average $\operatorname{Tr}(\cdot)$ over all $\vec{a} \in \{0,\dots,k-1\}^m$ using $(A^{(r)}_a)^2 = A^{(r)}_a$, cyclicity of the trace, and $\sum_{a=0}^{k-1} A^{(r)}_a = I$:
- $p = 1$: $m$ single-letter words, each summing to $k^{m-1}\operatorname{Tr}(I) = k^{m-1} d$, giving $\mu_1 = \frac{m}{k}$.
- $p = 2$: $m$ single-letter words ($\frac{m}{k}$) and $m(m-1)$ two-letter words $A^{(r)}_{a_r} A^{(s)}_{a_s}$ ($r \ne s$), each summing to $k^{m-2} d$, giving $\mu_2 = \frac{m}{k} + \frac{m(m-1)}{k^2}$.
- $p = 3$: $m$ single-letter words ($\frac{m}{k}$), $3m(m-1)$ two-letter words (every $3$-letter word in two distinct letters has two adjacent equal letters cyclically, so it reduces under trace to $A^{(r)}_{a_r} A^{(s)}_{a_s}$, giving $\frac{3m(m-1)}{k^2}$), and $m(m-1)(m-2)$ three-letter words ($\frac{m(m-1)(m-2)}{k^3}$).
- $p = 4$: partition the $m^4$ words by the number of distinct letters:
  - $1$ letter: $m$ words $\to \frac{m}{k}$.
  - $2$ letters: of the $14 m(m-1)/2 = 7 m(m-1)$ ordered words using exactly $2$ letters, $6 m(m-1)$ reduce cyclically to $A^{(r)} A^{(s)}$ ($\to \frac{6m(m-1)}{k^2}$), while the remaining $m(m-1)$ alternating words $A^{(r)}_{a_r} A^{(s)}_{a_s} A^{(r)}_{a_r} A^{(s)}_{a_s}$ ($r \ne s$) contribute
    $$\frac{1}{k^2 d}\sum_{r \ne s}\sum_{a,b=0}^{k-1}\operatorname{Tr}\big(A^{(r)}_a A^{(s)}_b A^{(r)}_a A^{(s)}_b\big).$$
    For each pair $(r, s)$ with $r \ne s$, since $A^{(r)}_a$ and $A^{(s)}_b$ are orthogonal projections,
    $$\begin{aligned}
    \sum_{a,b}\Big\|A^{(r)}_a A^{(s)}_b A^{(r)}_a - \frac{1}{k} A^{(r)}_a\Big\|_{\mathrm{HS}}^2
    &= \sum_{a,b}\operatorname{Tr}\big(A^{(r)}_a A^{(s)}_b A^{(r)}_a A^{(s)}_b\big) - \frac{2}{k}\sum_{a,b}\operatorname{Tr}\big(A^{(r)}_a A^{(s)}_b\big) + \frac{1}{k^2}\sum_{a,b}\operatorname{Tr}(A^{(r)}_a) \\
    &= \sum_{a,b}\operatorname{Tr}\big(A^{(r)}_a A^{(s)}_b A^{(r)}_a A^{(s)}_b\big) - \frac{d}{k}.
    \end{aligned}$$
    Summing over all ordered pairs $r \ne s$ (twice the unordered sum defining $\mathcal{D}_2$) yields $\frac{m(m-1)}{k^3} + \frac{2\mathcal{D}_2}{k^2 d}$.
  - $3$ letters: there are $6m(m-1)(m-2)$ words (3 ways to choose the repeated letter among 3 distinct letters, $\binom{4}{2} = 6$ placements of the pair, $2$ orderings of the other two letters, divided by $3!$, times $m(m-1)(m-2)$ gives $6m(m-1)(m-2)$). Both adjacent-repeat words ($A_r A_r A_s A_t \to A_r A_s A_t$) and non-adjacent-repeat words ($A_r A_s A_r A_t$, which upon summing over $a_s$ gives $A_r I A_r A_t = A_r A_t$, and then over $a_r, a_t$ gives $k^{m-3} d$) contribute $k^{m-3} d$ each, yielding $\frac{6m(m-1)(m-2)}{k^3}$.
  - $4$ distinct letters: $m(m-1)(m-2)(m-3)$ words, each summing to $k^{m-4} d$, yielding $\frac{m(m-1)(m-2)(m-3)}{k^4}$.

Summing all terms proves part (1).

**(2) Universal Closed-Form Lower Bound.** For any $u \in \mathbb{R}$, the polynomial $P_4(x; \Lambda, u) := x(\Lambda - x)(x - u)^2$ is nonnegative on $[0, \Lambda]$. Since $0 \preceq S_{\vec{a}} \preceq \Lambda I$ for every $\vec{a}$, we have $\frac{1}{k^m d}\sum_{\vec{a}}\operatorname{Tr}(P_4(S_{\vec{a}}; \Lambda, u)) \ge 0$. Expanding $P_4$ and using $\mu_4 = \mu_4^{(0)} + \frac{2\mathcal{D}_2}{k^2 d} \ge \mu_4^{(0)}$ (where $\mu_4^{(0)}$ denotes $\mu_4$ at $\mathcal{D}_2 = 0$, leaving $\mu_1, \mu_2, \mu_3$ untouched) gives
$$\Lambda\big(\mu_3 - 2u\mu_2 + u^2\mu_1\big) \;\ge\; \mu_4 - 2u\mu_3 + u^2\mu_2 \;\ge\; \mu_4^{(0)} - 2u\mu_3 + u^2\mu_2 \qquad (\forall u \in \mathbb{R}).$$
Introducing the $2 \times 2$ Hankel matrices
$$H_0 := \begin{pmatrix} \mu_1 & \mu_2 \\ \mu_2 & \mu_3 \end{pmatrix}, \qquad H_1 := \begin{pmatrix} \mu_2 & \mu_3 \\ \mu_3 & \mu_4^{(0)} \end{pmatrix},$$
direct algebraic computation yields
$$\mu_1 = \frac{m}{k} > 0, \qquad \det(H_0) = \mu_1 \mu_3 - \mu_2^2 = \frac{m^2(k - 1)(m - 1)}{k^4} > 0 \qquad (\forall m \ge 2,\; k \ge 2).$$
By Sylvester's criterion, $H_0$ is strictly positive definite for all $m \ge 2, k \ge 2$. Therefore, for every $u \in \mathbb{R}$, the denominator $(u, -1) H_0 (u, -1)^T = \mu_3 - 2u\mu_2 + u^2\mu_1$ is strictly positive, and $\Lambda$ is bounded below by the supremum of the generalized Rayleigh quotient $\frac{v^T H_1 v}{v^T H_0 v}$ over $v = (u, -1)^T$ (and by continuity at the boundary ray $v = (1, 0)^T$), which equals the largest generalized eigenvalue of $(H_1, H_0)$. Direct symbolic expansion gives
$$\det(H_1 - \Lambda H_0) = \frac{m^2(k - 1)(m - 1)}{k^6}\Big(k^2 \Lambda^2 - 2k(k + m - 2)\Lambda + (k + m - 2)^2 - \big((k - 1)(m - 1) + 1\big)\Big).$$
The larger root of this quadratic in $\Lambda$ is
$$\Lambda_{\mathrm{deg4}}(m, k) = \frac{k + m - 2 + \sqrt{(k - 1)(m - 1) + 1}}{k} = 1 + \frac{m - 2 + \sqrt{(k - 1)(m - 1) + 1}}{k},$$
and dividing by $m$ yields $\frac{\Lambda}{m} \ge \eta_{\mathrm{Hankel}}(m, k)$.

**(3) Symmetry, Sharpness, and Strict Dominance.**
- Symmetry under $m \leftrightarrow k$ is immediate from the formula.
- At $m = 2$, $\eta_{\mathrm{Hankel}}(2, k) = \frac{k + \sqrt{k}}{2k} = \frac{1 + 1/\sqrt{k}}{2}$ (exact and sharp for mutually unbiased bases in $\mathbb{C}^k$).
- At $k = 2$, $\eta_{\mathrm{Hankel}}(m, 2) = \frac{m + \sqrt{m}}{2m} = \frac{1 + 1/\sqrt{m}}{2}$ (exact and sharp for anticommuting dichotomic Clifford observables).
- Comparing $\eta_{\mathrm{Hankel}}(m, k)$ with $\eta_{\mathrm{pw}}(m, k) = \frac{m + k - 2 + \sqrt{k}}{mk}$ reduces to
  $$(k - 1)(m - 1) + 1 - k = (k - 1)(m - 2) > 0,$$
  which holds strictly for all $m \ge 3, k \ge 2$ (with equality at $m = 2$).
- Comparing $\eta_{\mathrm{Hankel}}(m, k)$ with $\eta_{\mathrm{deg2}}(m, k) = \frac{k + 2m - 2 + \sqrt{(k-2)^2 + 4m(k-1)}}{2mk}$ reduces to
  $$(k - 2) + 2\sqrt{(k - 1)(m - 1) + 1} \;>\; \sqrt{(k - 2)^2 + 4m(k - 1)}.$$
  Both sides are positive for $k \ge 2, m \ge 2$, and the difference of their squares simplifies identically to
  $$\big((k - 2) + 2\sqrt{(k - 1)(m - 1) + 1}\big)^2 - \big((k - 2)^2 + 4m(k - 1)\big) = 4(k - 2)\Big(\sqrt{(k - 1)(m - 1) + 1} - 1\Big),$$
  which is strictly positive for all $k \ge 3, m \ge 2$ (with equality at $k = 2$).

Combining both comparisons shows $\eta_{\mathrm{Hankel}}(m, k) > \max(\eta_{\mathrm{deg2}}(m, k), \eta_{\mathrm{pw}}(m, k))$ strictly for all $m \ge 3, k \ge 3$. $\square$

---

## 3. Proof of Theorem 3

**(1) Unitarity.** For each $j \in \{1, \dots, \ell\}$ (indices modulo $\ell$), define the operator
$$U_{j+1, j} := \sqrt{k}\, A^{(j+1)}_{a_{j+1}} A^{(j)}_{a_j} : \operatorname{ran}(A^{(j)}_{a_j}) \to \operatorname{ran}(A^{(j+1)}_{a_{j+1}}).$$
By pairwise unbiasedness,
$$U_{j+1, j}^\dagger U_{j+1, j} = k\, A^{(j)}_{a_j} A^{(j+1)}_{a_{j+1}} A^{(j)}_{a_j} = A^{(j)}_{a_j}, \qquad U_{j+1, j} U_{j+1, j}^\dagger = k\, A^{(j+1)}_{a_{j+1}} A^{(j)}_{a_j} A^{(j+1)}_{a_{j+1}} = A^{(j+1)}_{a_{j+1}}.$$
Thus each $U_{j+1, j}$ is a unitary isomorphism between $\operatorname{ran}(A^{(j)}_{a_j})$ and $\operatorname{ran}(A^{(j+1)}_{a_{j+1}})$ (in particular, every projection has equal rank $r = d / k$). Consequently, the composition
$$W_{a_1\dots a_\ell} = U_{1, \ell} U_{\ell, \ell-1} \cdots U_{3, 2} U_{2, 1} = k^{\ell/2} A^{(1)}_{a_1} A^{(\ell)}_{a_\ell} \cdots A^{(2)}_{a_2} A^{(1)}_{a_1}$$
is unitary on $\operatorname{ran}(A^{(1)}_{a_1})$.

**(2) Exact Trace Average.** Summing sequentially over $a_2, a_3, \dots, a_\ell$ using $\sum_{a_j=0}^{k-1} A^{(j)}_{a_j} = I$ and then over $a_1$ using $(A^{(1)}_{a_1})^2 = A^{(1)}_{a_1}$ gives
$$\sum_{a_1, \dots, a_\ell = 0}^{k-1} \operatorname{Tr}(W_{a_1\dots a_\ell}) = k^{\ell/2} \sum_{a_1=0}^{k-1} \operatorname{Tr}\big((A^{(1)}_{a_1})^2\big) = k^{\ell/2} \operatorname{Tr}(I) = k^{\ell/2} d.$$
Since the right-hand side is real, taking real parts and dividing by the total eigenvalue count $k^\ell r = k^{\ell - 1} d$ yields
$$\frac{1}{k^{\ell - 1} d} \sum_{a_1, \dots, a_\ell = 0}^{k-1} \operatorname{Re}\operatorname{Tr}(W_{a_1\dots a_\ell}) = \frac{k^{\ell/2} d}{k^{\ell - 1} d} = k^{1 - \ell/2}.$$

**(3) $4$-Fold Cocycle / Triangulation Identity.** By pairwise unbiasedness of $(A, C)$, $U_{CA} U_{AC} = C_c$ on $\operatorname{ran}(C_c)$, so inserting $C_c = U_{CA} U_{AC}$ into $W_{abcd}^{(A,B,C,D)} = U_{AD} U_{DC} U_{CB} U_{BA}$ gives
$$W_{abcd}^{(A,B,C,D)} = (U_{AD} U_{DC} U_{CA})(U_{AC} U_{CB} U_{BA}) = W_{acd}^{(A,C,D)} \cdot W_{abc}^{(A,B,C)} \qquad \text{on } \operatorname{ran}(A_a).$$
Similarly, using $D_d = U_{DB} U_{BD}$ and $B_b = U_{BA} U_{AB}$ (where $U_{DB} := \sqrt{k}\, D_d B_b$, $U_{BD} := U_{DB}^\dagger$, $U_{AB} := U_{BA}^\dagger$), we obtain
$$W_{abcd}^{(A,B,C,D)} = U_{AD} (U_{DB} U_{BD}) U_{DC} U_{CB} U_{BA} = (U_{AD} U_{DB} U_{BA})(U_{AB} U_{BD} U_{DC} U_{CB} U_{BA}) = W_{abd}^{(A,B,D)} \cdot \Big(U_{BA}^\dagger W_{bcd}^{(B,C,D)} U_{BA}\Big)$$
on $\operatorname{ran}(A_a)$, completing the proof. $\square$

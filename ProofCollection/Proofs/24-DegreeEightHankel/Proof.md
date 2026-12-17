# The Degree-8 Non-Commutative Hankel Hierarchy, m-k Symmetry Breaking, and Symplectic Uniqueness for (4, 4) Quantum Compatibility

## Proofs

---

## 1. Proof of Theorem 1.1

**(1)–(2)** Exhaustive cyclic reduction of all $B_7 = 877$ set partitions of $\{1, \dots, 7\}$ and $B_8 = 4140$ set partitions of $\{1, \dots, 8\}$ under Rules 1–3 ([15 Degree Six Hankel](../15-DegreeSixHankel/Proof.md), Lemma 1.1: adjacent collapse, distance-$2$ contraction $ABA = \frac{1}{k} A$, and singleton averaging) leaves:
- at $L = 7$: only the scalar reductions $k^{-p}$ and the length-$6$ pattern $(0, 1, 2, 0, 1, 2)$ ($7$ partitions with $(b, p) = (3, 0)$ and $7$ with $(4, 1)$), whose average equals $(2 - k)/k^5$ identically under $\mathcal{D}_3 = 0$; hence $\mu_7 = \mu_7^{(0)}(m, k)$ is completely universal;
- at $L = 8$: only scalar reductions, $(0, 1, 2, 0, 1, 2)$, and exactly three irreducible length-$8$ cyclic patterns on $4$ distinct letters ($b = 4, p = 0$): $P_1 = (0, 1, 2, 0, 3, 1, 2, 3)$ (multiplicity $4$), $P_2 = (0, 1, 2, 0, 3, 2, 1, 3)$ (multiplicity $2$), and $P_3 = (0, 1, 2, 3, 0, 1, 2, 3)$ (multiplicity $1$). Hence $\mu_8 = \mu_8^{\mathrm{red}}(m, k) + (m)_4 c_4$ with $c_4 = 4 E(P_1) + 2 E(P_2) + E(P_3)$.

**(3)** Fix any ordered $4$-tuple $(A, B, C, D)$ of distinct measurements from $\mathbf{A}$. For each $b, c \in \{0, \dots, k - 1\}$, define
$$T^{(A)}_{bc} := \sum_{a=0}^{k-1} A_a B_b C_c A_a, \qquad T^{(D)}_{bc} := \sum_{d=0}^{k-1} D_d B_b C_c D_d.$$
By $3$-fold unbiasedness summed over $a$, $T^{(A)}_{bc} + (T^{(A)}_{bc})^\dagger = \frac{2}{k^2}\sum_a A_a = \frac{2}{k^2} I_d$, and identically for $T^{(D)}_{bc}$. Write $T^{(A)}_{bc} = \frac{1}{k^2} I_d + i K^{(A)}_{bc}$ and $T^{(D)}_{bc} = \frac{1}{k^2} I_d + i K^{(D)}_{bc}$, where $K^{(A)}_{bc}, K^{(D)}_{bc}$ are Hermitian and traceless (since $\operatorname{Tr}(T^{(A)}_{bc}) = \operatorname{Tr}(B_b C_c) = d/k^2 \in \mathbb{R}$). Then
$$\operatorname{Tr}\bigl(T^{(A)}_{bc} T^{(D)}_{bc}\bigr) = \frac{d}{k^4} - \operatorname{Tr}\bigl(K^{(A)}_{bc} K^{(D)}_{bc}\bigr), \qquad \operatorname{Tr}\bigl(T^{(A)}_{bc} (T^{(D)}_{bc})^\dagger\bigr) = \frac{d}{k^4} + \operatorname{Tr}\bigl(K^{(A)}_{bc} K^{(D)}_{bc}\bigr).$$
Averaging over $b, c \in \{0, \dots, k - 1\}$ and dividing by $k^4 d$ (and then averaging over all $(m)_4$ ordered $4$-tuples) yields
$$E(P_1) = \frac{1}{k^6} - \frac{1}{k^4 d}\sum_{b, c}\operatorname{Tr}\bigl(K^{(A)}_{bc} K^{(D)}_{bc}\bigr), \qquad E(P_2) = \frac{1}{k^6} + \frac{1}{k^4 d}\sum_{b, c}\operatorname{Tr}\bigl(K^{(A)}_{bc} K^{(D)}_{bc}\bigr),$$
giving $E(P_1) + E(P_2) = \frac{2}{k^6}$ identically!

Next, by mutual orthogonality of $\{A_a\}$ and unitarity of $W_{abc} := k^{3/2} A_a C_c B_b A_a$ on $\operatorname{ran}(A_a)$ ([14 Four Outcome Stabilizers](../14-FourOutcomeStabilizers/Proof.md), Theorem 3),
$$\operatorname{Tr}\bigl(T^{(A)}_{bc} (T^{(A)}_{bc})^\dagger\bigr) = \sum_{a=0}^{k-1} \operatorname{Tr}(A_a B_b C_c A_a C_c B_b A_a) = \sum_{a=0}^{k-1} k^{-3}\operatorname{Tr}(W_{abc}^\dagger W_{abc}) = \sum_{a=0}^{k-1} k^{-3}\operatorname{Tr}(A_a) = \frac{d}{k^3}.$$
Therefore $\|K^{(A)}_{bc}\|_{\mathrm{HS}}^2 = \frac{d}{k^3} - \frac{d}{k^4} = \frac{(k - 1)d}{k^4}$, so $\frac{1}{k^4 d}\sum_{b, c}\|K^{(A)}_{bc}\|_{\mathrm{HS}}^2 = \frac{k - 1}{k^6}$. By Cauchy–Schwarz,
$$\left|\frac{1}{k^4 d}\sum_{b, c}\operatorname{Tr}\bigl(K^{(A)}_{bc} K^{(D)}_{bc}\bigr)\right| \le \frac{k - 1}{k^6} \implies E(P_1) \ge \frac{1}{k^6} - \frac{k - 1}{k^6} = \frac{2 - k}{k^6}.$$

Finally, for $P_3 = (0, 1, 2, 3, 0, 1, 2, 3)$, the $4$-fold Bargmann holonomy $W_{abcd} := k^2 A_a D_d C_c B_b A_a$ is unitary on $\operatorname{ran}(A_a)$ with mean real eigenvalue $\overline{\cos\theta_{abcd}} = k^{-1}$ ([14 Four Outcome Stabilizers](../14-FourOutcomeStabilizers/Proof.md), Theorem 3(2)). Pairing $(A, B, C, D)$ with $(A, D, C, B)$ gives
$$E(P_3) = \frac{1}{k^5}\overline{\operatorname{Re}(e^{2i\theta_{abcd}})} = \frac{1}{k^5}\bigl(2\overline{\cos^2\theta_{abcd}} - 1\bigr) = \frac{2 - k^2}{k^7} + \frac{2}{k^5}\operatorname{Var}(\cos\theta_{abcd}) \ge \frac{2 - k^2}{k^7}.$$
Combining $c_4 = 2(E(P_1) + E(P_2)) + 2 E(P_1) + E(P_3) = \frac{4}{k^6} + 2 E(P_1) + E(P_3)$ yields $c_4 \ge \frac{4k + 2(2 - k)k + (2 - k^2)}{k^7} = \frac{-3k^2 + 8k + 2}{k^7}$. $\square$

---

## 2. Proof of Theorem 2.1

**(1)–(2)** Symbolic expansion of $\det(H_0^{(4)})$ from the exact universal moments $\mu_1, \dots, \mu_7$ yields
$$\det\!\bigl(H_0^{(4)}\bigr) = \frac{m^4(k - 3)(k - 2)^2(k - 1)^3(m - 3)(m - 2)^2(m - 1)^3}{k^{16}} > 0 \qquad (\forall m \ge 4,\; k \ge 4).$$
Together with $\Delta_1, \Delta_2, \Delta_3 > 0$ ([15 Degree Six Hankel](../15-DegreeSixHankel/Proof.md)), Sylvester's criterion guarantees $H_0^{(4)} \succ 0$ unconditionally for all $m, k \ge 4$.

Because $c_4$ enters $H_1^{(4)}(c_4) - \Lambda H_0^{(4)}$ solely in the $(3, 3)$-entry with coefficient $(m)_4$, expanding along the last row and substituting $\Lambda = (y + m + k - 4)/k$ yields the exact identity
$$Q_4(y; m, k, c_4) = Q_4^{\mathrm{sym}}(y; m, k) - \frac{k^8\bigl(c_4 - c_4^{\mathrm{sym}}(k)\bigr)}{(k - 3)(k - 2)(k - 1)}\Bigl((y - 1)^3 - (2mk - 3m - 3k + 9)(y - 1) - 2(m + k - 3)\Bigr),$$
where $c_4^{\mathrm{sym}}(k) = (-k^2 + 2k + 6)/k^7$ and $Q_4^{\mathrm{sym}}(y; m, k)$ is the manifestly $m \leftrightarrow k$ symmetric depressed quartic in Theorem 2.1(2). Reading off the $y^3$-coefficient gives $a_3(k, c_4) = -\frac{k(c_4 k^7 + k^2 - 2k - 6)}{(k - 3)(k - 2)(k - 1)}$, so $a_3 = 0 \iff c_4 = c_4^{\mathrm{sym}}(k)$. Since $c_4^{\mathrm{sym}}(k) - c_4^{\mathrm{uncond}}(k) = \frac{2(k - 1)(k - 2)}{k^7} > 0$ for all $k \ge 4$, $c_4^{\mathrm{uncond}}(k)$ produces $a_3 = \frac{2k}{k - 3} > 0$ and breaks $m \leftrightarrow k$ symmetry.

**(3)** For any real cubic $g(x) = \sum_{j=0}^3 c_j x^j$, $x(\Lambda - x) g(x)^2 \ge 0$ on $[0, \Lambda]$ gives $\Lambda\, c^T H_0^{(4)} c \ge c^T H_1^{(4)}(c_4) c \ge c^T H_1^{(4)}(c_4^{\mathrm{uncond}}) c$ (since $H_1^{(4)}(c_4) - H_1^{(4)}(c_4^{\mathrm{uncond}}) = \operatorname{diag}(0, 0, 0, (m)_4(c_4 - c_4^{\mathrm{uncond}})) \succeq 0$). At $(m, k) = (4, 4)$, $c_4^{\mathrm{uncond}}(4) = -14/4^7$ yields $Q_4(y) = y^4 + 8y^3 - 48y^2 - 144y + 72$, whose largest root $y_{\max} \approx 5.3928808318$ gives $\Lambda/4 \ge (4 + y_{\max})/16 \approx 0.5870550520$. $\square$

---

## 3. Proof of Theorem 3.1

By [14 Four Outcome Stabilizers](../14-FourOutcomeStabilizers/Proof.md) Lemma 1.1(1), pairwise unbiasedness forces every off-diagonal $2 \times 2$ commutation block $M_{rs} \in \mathrm{GL}_2(\mathbb{F}_2)$ ($r \ne s$). Changing the $\mathbb{F}_2$-bases of $G_2, G_3, G_4$ individually (which preserves the four stabilizer measurements) normalizes $M_{12} = M_{13} = M_{14} = L := \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix}$ (note $L^2 = (L^T)^2 = I_2$ over $\mathbb{F}_2$).

By [14 Four Outcome Stabilizers](../14-FourOutcomeStabilizers/Proof.md) Lemma 1.1(2), $3$-fold unbiasedness of $(1, 2, 3)$, $(1, 2, 4)$, and $(1, 3, 4)$ requires $M_{23}, M_{24}, M_{34} \in \{L, L^T\}$, and $3$-fold unbiasedness of $(2, 3, 4)$ requires $R_{234} = M_{34} M_{24}^{-1} M_{23} = M_{34} M_{24} M_{23} \in \{L, L^T\}$. Testing all $2^3 = 8$ triples $(M_{23}, M_{24}, M_{34}) \in \{L, L^T\}^3$:
- $(L, L^T, L)$ and $(L^T, L, L^T)$ give $L L^T L = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix} \notin \{L, L^T\}$ (invalid);
- the remaining $6$ triples $\{(L, L, L), (L, L, L^T), (L, L^T, L^T), (L^T, L, L), (L^T, L^T, L), (L^T, L^T, L^T)\}$ form the exact $S_3$-permutation orbit of $(L, L, L)$ ($\Omega_4$) acting on $(G_2, G_3, G_4)$ (swapping $G_r \leftrightarrow G_s$ transposes $M_{rs} \leftrightarrow M_{rs}^T$ while keeping $M_{12} = M_{13} = M_{14} = L$).

Since $\operatorname{rank}_{\mathbb{F}_2}(\Omega_4) = 6$, every valid Gram matrix has rank $6$ and is symplectically congruent to $\Omega_4 \oplus 0_{2(n-3)}$, hence Clifford-equivalent to $\Omega_4 \otimes I_{2^{n-3}}$. Direct evaluation averaged over all $24$ permutations of $\Omega_4$ gives $E(P_1) = -4/4^7$, $E(P_2) = 12/4^7$, $E(P_3) = -8/4^7$, hence $c_4 = 0$, and $\frac{1}{4}\max\|S_{abcd}\| = \frac{3 + \sqrt{3}}{8} \approx 0.59150635$. $\square$

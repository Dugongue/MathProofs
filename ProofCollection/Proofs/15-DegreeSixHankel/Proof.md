# Exact m-k Symmetric Degree-6 Hankel Cubic Bound for All Pairwise Unbiased (m, k)-Tuples and Exact Quartic Spectra of Mutually 3-Fold Unbiased Stabilizer Families

## Proofs

---

## 1. Proof of Lemma 1.1

Expand $S_{\vec{a}}^L = \big(\sum_{r=1}^m A^{(r)}_{a_r}\big)^L$ into $m^L$ operator words $w = A^{(r_1)}_{a_{r_1}} \cdots A^{(r_L)}_{a_{r_L}}$ of length $L$, and evaluate $\mathbb{E}_{\vec{a}}[\operatorname{Tr}(w)] / d := \frac{1}{k^m d}\sum_{\vec{a}}\operatorname{Tr}(w)$ using three exact reduction rules valid under cyclic trace for any pairwise unbiased $m$-tuple of $k$-outcome PVMs:
1. **Idempotence (distance-$1$ repeat)**: cyclically collapse adjacent identical letters using $(A^{(r)}_a)^2 = A^{(r)}_a$ (no factor).
2. **Pairwise unbiasedness (distance-$2$ repeat)**: cyclically contract $A^{(r)}_a A^{(s)}_b A^{(r)}_a = \frac{1}{k} A^{(r)}_a$ ($r \ne s$), multiplying by $k^{-1}$ and removing two letters.
3. **Singleton averaging**: whenever a letter $r$ appears *only once* in the cyclic word, averaging over $a_r \in \{0, \dots, k-1\}$ replaces $A^{(r)}_{a_r}$ by $\frac{1}{k} I$, removing the letter and multiplying by $k^{-1}$.

**Case $L = 5$**: If a cyclic word of length $5$ contains any letter appearing once, Rule 3 reduces its length to $\le 4$ (where every word reduces completely by Rules 1–3). Otherwise every letter appears at least twice, so at most $2$ distinct letters appear in a cycle of length $5$; by the pigeonhole principle some letter repeats at cyclic distance $1$ or $2$, triggering Rule 1 or Rule 2 and reducing length to $\le 4$. Thus *every* word of length $5$ reduces completely to a scalar $k^{-c}$ independent of the measurements, proving that $\mu_5 = \mu_5^{(0)}$ is universal.

**Case $L = 6$**: A cyclic word of length $6$ that is immune to Rules 1, 2, and 3 must have:
- no letter appearing only once (Rule 3), so at most $3$ distinct letters;
- no cyclic distance-$1$ repeat (Rule 1) and no cyclic distance-$2$ repeat (Rule 2), so any two occurrences of the same letter must lie at antipodal positions (cyclic distance $3$).

This forces every letter to appear exactly twice at antipodal positions, leaving *only* the single irreducible cyclic word pattern $(i, j, \ell, i, j, \ell)$ with three distinct indices $i, j, \ell \in \{1, \dots, m\}$ (note that $(i, j, \ell, i, \ell, j)$ has $\ell$ at cyclic distance $2$ and therefore reduces under Rule 2 to $k^{-4}$).

There are $m(m-1)(m-2) = 6\binom{m}{3}$ ordered words of type $(i, j, \ell, i, j, \ell)$, i.e., $6$ per unordered triple $\{i, j, \ell\}$. Writing $A = A^{(i)}$, $B = A^{(j)}$, $C = A^{(\ell)}$ and recalling the unitary $3$-fold Bargmann holonomy operator $W_{abc} := k^{3/2} A_a C_c B_b A_a$ on $\operatorname{ran}(A_a)$ (whose eigenvalues $e^{i\phi}$ over all $k^3 r = k^2 d$ eigenvalues satisfy $\overline{\cos\phi} = k^{-1/2}$), we have
$$\operatorname{Tr}(A_a B_b C_c A_a B_b C_c) = k^{-3}\operatorname{Tr}\big((W_{abc}^\dagger)^2\big).$$
Summing over both orientations $(i, j, \ell)$ and $(i, \ell, j)$ pairs $W_{abc}^2$ with $(W_{abc}^\dagger)^2$, so the contribution of each word of type $(i, j, \ell, i, j, \ell)$ averages to
$$\frac{1}{k^4}\overline{\operatorname{Re}(e^{2i\phi})} = \frac{1}{k^4}\big(2\overline{\cos^2\phi} - 1\big) = \frac{1}{k^4}\left(\frac{2}{k} - 1 + 2\operatorname{Var}(\cos\phi)\right) = \frac{2 - k}{k^5} + \frac{2}{k^4}\operatorname{Var}(\cos\phi).$$
Meanwhile, for each unordered triple $\{i, j, \ell\}$,
$$\begin{aligned}
\mathcal{D}_3(A^{(i)}, A^{(j)}, A^{(\ell)})
&= \sum_{a,b,c=0}^{k-1} \Big\|A_a B_b C_c A_a + A_a C_c B_b A_a - \frac{2}{k^2} A_a\Big\|_{\mathrm{HS}}^2 \\
&= \frac{1}{k^3}\sum_{a,b,c=0}^{k-1} \Big\|W_{abc} + W_{abc}^\dagger - \frac{2}{\sqrt{k}} I_{\operatorname{ran}(A_a)}\Big\|_{\mathrm{HS}}^2 \\
&= \frac{4}{k^3} \cdot (k^2 d)\,\operatorname{Var}(\cos\phi) = \frac{4d}{k}\operatorname{Var}(\cos\phi).
\end{aligned}$$
Hence the $6$ words of type $(i, j, \ell, i, j, \ell)$ per unordered triple contribute a variance excess of
$$6 \cdot \frac{2}{k^4}\operatorname{Var}(\cos\phi) = \frac{12}{k^4}\operatorname{Var}(\cos\phi) = \frac{3}{k^3 d}\mathcal{D}_3(A^{(i)}, A^{(j)}, A^{(\ell)}).$$
Summing over all $\binom{m}{3}$ unordered triples gives $\mu_6 = \mu_6^{(0)} + \frac{3}{k^3 d}\mathcal{D}_3 \ge \mu_6^{(0)}$, with equality if and only if $\mathcal{D}_3 = 0$, i.e., every triple is $3$-fold unbiased. Summing the scalar weights $k^{-c}$ (and $(2 - k)k^{-5}$ for the $m(m-1)(m-2)$ irreducible words at $L = 6$) over all set partitions of $\{1, \dots, L\}$ ($L = 5, 6$) yields the explicit polynomials $\mu_5^{(0)}$ and $\mu_6^{(0)}$ in Lemma 1.1. $\square$

---

## 2. Proof of Theorem 1

For any real quadratic polynomial $g(x) = c_0 + c_1 x + c_2 x^2$, the degree-$6$ polynomial $x(\Lambda - x)g(x)^2$ is nonnegative on $[0, \Lambda]$. Since $0 \preceq S_{\vec{a}} \preceq \Lambda I$ for every $\vec{a} \in \{0, \dots, k-1\}^m$, taking the averaged trace gives
$$\frac{1}{k^m d}\sum_{\vec{a}} \operatorname{Tr}\!\big(S_{\vec{a}}(\Lambda I - S_{\vec{a}})g(S_{\vec{a}})^2\big) \ge 0.$$
Setting $c = (c_0, c_1, c_2)^T \in \mathbb{R}^3$ and invoking $\mu_6 = \mu_6^{(0)} + \frac{3}{k^3 d}\mathcal{D}_3 \ge \mu_6^{(0)}$ from Lemma 1.1 (which increases only the $(3,3)$-entry of the quadratic form while leaving $H_0^{(3)}$ and all other entries unchanged), we obtain
$$\Lambda\, c^T H_0^{(3)} c \;\ge\; c^T \big(H_1^{(3)} + \operatorname{diag}(0, 0, \mu_6 - \mu_6^{(0)})\big) c \;\ge\; c^T H_1^{(3)} c \qquad (\forall c \in \mathbb{R}^3).$$

**(1) Strict Positive Definiteness of $H_0^{(3)}$ and Exact Cubic Factorization.** Using $\mu_1, \dots, \mu_5$ (from [14 Four Outcome Stabilizers](../14-FourOutcomeStabilizers/Proof.md) and Lemma 1.1), direct symbolic computation yields the three leading principal minors of $H_0^{(3)}$:
$$\Delta_1 = \frac{m}{k}, \qquad \Delta_2 = \frac{m^2(k - 1)(m - 1)}{k^4}, \qquad \Delta_3 = \det\!\big(H_0^{(3)}\big) = \frac{m^3(k - 2)(k - 1)^2(m - 2)(m - 1)^2}{k^9}.$$
All three are strictly positive for every $m \ge 3, k \ge 3$, so $H_0^{(3)} \succ 0$ unconditionally by Sylvester's criterion. Consequently, $\Lambda \ge \max_{c \ne 0} \frac{c^T H_1^{(3)} c}{c^T H_0^{(3)} c}$, which equals the largest generalized eigenvalue of $(H_1^{(3)}, H_0^{(3)})$, i.e., the largest root of $\det(H_1^{(3)} - \Lambda H_0^{(3)}) = 0$.

Substituting $\mu_1, \dots, \mu_5, \mu_6^{(0)}$ and $k\Lambda = y + m + k - 3$ into $\det(H_1^{(3)} - \Lambda H_0^{(3)})$ yields the exact factorization
$$\det\!\big(H_1^{(3)} - \Lambda H_0^{(3)}\big) = -\frac{m^3(k - 2)(k - 1)^2(m - 2)(m - 1)^2}{k^{12}}\Big(y^3 - p(m, k)\, y - q(m, k)\Big),$$
with $p(m, k) = 2mk - 3m - 3k + 9$ and $q(m, k) = 2(m + k - 3)$.

**(2) Discriminant Positivity.** Set $a := m - 3 \ge 0$ and $b := k - 3 \ge 0$. Then
$$p = 2ab + 3(a + b + 3) \ge 3(a + b + 3) = \frac{3}{2} q, \qquad p \ge 9,$$
whence
$$4p^3 - 27q^2 \ge 4p\left(\frac{3}{2}q\right)^2 - 27q^2 = 9q^2(p - 3) \ge 54 q^2 > 0.$$
Therefore $y^3 - py - q = 0$ has three distinct real roots and $\frac{3q}{2p}\sqrt{\frac{3}{p}} \in (0, 1)$.

**(3)–(4) Closed Form, Symmetry, and Special Cases.** By Vieta's trigonometric formula, the unique largest root of $y^3 - py - q = 0$ is
$$y_{\max} = 2\sqrt{\frac{p}{3}}\cos\!\left(\frac{1}{3}\arccos\!\left(\frac{3q}{2p}\sqrt{\frac{3}{p}}\right)\right),$$
and solving $\frac{\Lambda}{m} = \frac{m + k - 3 + y_{\max}}{mk}$ gives $\eta_{\mathrm{Hankel}}^{(6)}(m, k)$. Manifest $m \leftrightarrow k$ symmetry follows from the symmetry of $p(m, k)$ and $q(m, k)$.
- At $m = 3$: $p = 3k$, $q = 2k$, so $2\sqrt{p/3} = 2\sqrt{k}$, $\frac{3q}{2p}\sqrt{\frac{3}{p}} = \frac{1}{\sqrt{k}}$, and $\eta_{\mathrm{Hankel}}^{(6)}(3, k) = \frac{k + 2\sqrt{k}\cos(\frac{1}{3}\arccos(1/\sqrt{k}))}{3k} = \frac{1}{3} + \frac{2}{3\sqrt{k}}\cos(\frac{1}{3}\arccos(1/\sqrt{k})) = \eta_{\mathrm{hol}}(3, k)$.
- At $k = 3$: by $m \leftrightarrow k$ symmetry, $\eta_{\mathrm{Hankel}}^{(6)}(m, 3) = \eta_{\mathrm{hol}}(3, m)$; at $m = 4$, $\frac{1}{3}\arccos(\frac{1}{2}) = \frac{\pi}{9}$, giving $\frac{1 + \cos(\pi/9)}{3} \approx 0.64656421$.
- At $(m, k) = (4, 4)$: $p = 17$, $q = 10$, giving $y^3 - 17y - 10 = 0$ and $\eta_{\mathrm{Hankel}}^{(6)}(4, 4) \approx 0.58691401$. $\square$

---

## 3. Proof of Theorem 2

**(1)** Let $G_1 = \langle ZII, IZI \rangle$, $G_2 = \langle XII, IXI \rangle$, $G_3 = \langle IYX, YXY \rangle$, $G_4 = \langle YIX, XYZ \rangle$ on $\mathbb{C}^8$. Each projection $A_a, B_b, C_c, D_d$ has rank $2$; all $6$ pairs satisfy $P Q P = \frac{1}{4} P$ and all $4$ triples satisfy $P Q R P + P R Q P = \frac{1}{8} P$. Every quadruple sum $S_{abcd} = A_a + B_b + C_c + D_d$ has each eigenvalue of multiplicity $2$ (verified across all $256$ quadruples), so its distinct eigenvalues $\lambda_1, \lambda_2, \lambda_3, \lambda_4$ have halved power sums $p_j := \frac{1}{2}\operatorname{Tr}(S_{abcd}^j)$:
- $p_1 = \frac{1}{2}(2 + 2 + 2 + 2) = 4$,
- $p_2 = 4 + 12 \cdot \frac{1}{4} = 7$,
- $p_3 = 4 + 36 \cdot \frac{1}{4} + 4 \cdot 3 \cdot \frac{1}{8} = \frac{29}{2}$ (where each of the $4$ triples contributes $3$ cyclic pairings of $PQR + PRQ$, each with halved trace $\frac{1}{2}\operatorname{Tr}(\frac{1}{8} P) = \frac{1}{8}$).

By Newton's identities, the first three elementary symmetric polynomials of $(\lambda_1, \lambda_2, \lambda_3, \lambda_4)$ are completely independent of $(a, b, c, d)$:
$$e_1 = p_1 = 4, \qquad e_2 = \frac{p_1^2 - p_2}{2} = \frac{9}{2}, \qquad e_3 = \frac{p_3 - e_1 p_2 + e_2 p_1}{3} = \frac{\frac{29}{2} - 28 + 18}{3} = \frac{3}{2}.$$
Only the constant term $e_4$ depends on the $4$-fold Bargmann holonomy $W_{abcd} = 16 A_a D_d C_c B_b A_a$ on $\operatorname{ran}(A_a) \cong \mathbb{C}^2$. Direct evaluation over all $256$ quadruples shows that $\operatorname{Re}(\operatorname{eig}(W_{abcd}))$ is scalar on $\operatorname{ran}(A_a)$ and equals $1$ on exactly $64$ quadruples (giving $e_4 = 0$) and $0$ on the remaining $192$ quadruples (giving $e_4 = \frac{1}{8}$), yielding
$$q_{abcd}(x) = x^4 - 4x^3 + \frac{9}{2}x^2 - \frac{3}{2}x + \frac{1 - \operatorname{Re}(\operatorname{eig}(W_{abcd}))}{8}.$$
When $\operatorname{Re}(\operatorname{eig}(W_{abcd})) = 1$, $q_{abcd}(x) = x(x - 1)(x^2 - 3x + \frac{3}{2})$ has largest root $\frac{3 + \sqrt{3}}{2} \approx 2.36602540$; when $\operatorname{Re}(\operatorname{eig}(W_{abcd})) = 0$, the largest root is $\approx 2.342772$.

**(2)** For the $5$-qubit ($d = 32$) stabilizer groups $G_1 = \langle ZIIII, IZIII \rangle$, $G_2 = \langle XIIII, IXIII \rangle$, $G_3 = \langle IYXII, YXYII \rangle$, $G_4 = \langle YXZYI, IYYYX \rangle$, $G_5 = \langle XYZXY, YIXIY \rangle$, direct matrix verification confirms that all $5$ groups are isotropic, all $10$ pairs are unbiased, all $10$ triples are $3$-fold unbiased, and all $4^5 = 1024$ quintuple sums $S_{abcde}$ share the identical top eigenvalue $\Lambda = 2.76445898$. Applying the dual upper bound $\eta^*(5, 4) \le \frac{\Lambda}{5}$ yields $\eta^*(5, 4) \le 0.55289180$. $\square$

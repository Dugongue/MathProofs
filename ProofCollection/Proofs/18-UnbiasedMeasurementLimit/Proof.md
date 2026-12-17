# Convergence of Pairwise Unbiased Quantum Measurement Sums to the Marcenko-Pastur Law and the Exact Chebyshev 2 + 2 cos(pi / (r + 1)) -> 4 Limit

## Proofs

---

## 1. Proof of Lemma 1.1

First note two elementary consequences of pairwise unbiasedness $A^{(r)}_a A^{(s)}_b A^{(r)}_a = \frac{1}{k} A^{(r)}_a$ ($r \ne s$): summing over $b$ and taking traces shows $\operatorname{Tr}(A^{(r)}_a) = d/k$ for all $r, a$, and
$$\big\|A^{(r)}_a A^{(s)}_b\big\|_{\mathrm{op}}^2 = \big\|(A^{(r)}_a A^{(s)}_b)^\dagger (A^{(r)}_a A^{(s)}_b)\big\|_{\mathrm{op}} = \big\|A^{(s)}_b A^{(r)}_a A^{(s)}_b\big\|_{\mathrm{op}} = \frac{1}{k}\big\|A^{(s)}_b\big\|_{\mathrm{op}} = \frac{1}{k} \implies \big\|A^{(r)}_a A^{(s)}_b\big\|_{\mathrm{op}} = \frac{1}{\sqrt{k}}.$$

**(1) Non-crossing words.** We induct on $b = |\pi(w)|$. For $b = 1$, $w = (r, \dots, r)$, so $(A^{(r)}_{a_r})^L = A^{(r)}_{a_r}$ and $E(w) = \frac{1}{k d}\sum_{a=0}^{k-1}\operatorname{Tr}(A^{(r)}_a) = \frac{1}{kd}\operatorname{Tr}(I_d) = k^{-1}$. For $b \ge 2$, every non-crossing partition $\pi(w) \in \mathrm{NC}(L)$ possesses at least one *interval block*—a maximal contiguous run of identical letters in the cyclic word $w$ that appears nowhere else in $w$. Collapsing that run via $(A^{(r)}_{a_r})^s = A^{(r)}_{a_r}$ leaves the letter $r$ appearing *exactly once* in the cycle. Averaging over $a_r \in \{0, \dots, k-1\}$ replaces $A^{(r)}_{a_r}$ by $\frac{1}{k} I_d$, removing the block, multiplying $E(w)$ by $k^{-1}$, and leaving a non-crossing word on $b - 1$ distinct letters. By induction, $E(w) = k^{-1} \cdot k^{-(b - 1)} = k^{-b}$.

**(2) Crossing words.** Let $w$ represent a crossing partition $\pi(w) \notin \mathrm{NC}(L)$ with $b$ distinct letters. Repeatedly apply two operations to the cyclic word $w$:
- *(Collapse)* Collapse any cyclically adjacent pair of identical letters via $(A^{(r)}_{a_r})^2 = A^{(r)}_{a_r}$. By cyclicity of trace and idempotence, this leaves $E(w)$ and $b$ unchanged; moreover, collapsing two adjacent elements of the same block preserves any cyclic alternating quadruple $(i_1, i_2, i_3, i_4)$ witnessing a crossing, so the crossing property is preserved.
- *(Singleton removal)* If some letter $r$ appears only *once* in the cyclic word, average over $a_r \in \{0, \dots, k-1\}$ to replace $A^{(r)}_{a_r}$ by $\frac{1}{k} I_d$. This multiplies $E(w)$ by $k^{-1}$, decreases $b \mapsto b - 1$, and preserves the crossing property (since a singleton block has size $1$ and cannot participate in a crossing).

Each step strictly reduces the word length while preserving the crossing property (hence the word can never reach $b' \le 1$, since every partition with at most one block is non-crossing). The process therefore terminates in a cyclically reduced crossing word $w' = (s_1, \dots, s_{L'})$ with $b' \ge 2$ distinct letters, $s_i \ne s_{i+1}$ for all $i \in \{1, \dots, L'\}$ (indices mod $L'$), and every letter appearing at least twice, so
$$L' \;\ge\; 2 b' \;\ge\; 4.$$
For any fixed outcome tuple $\vec{a}$, idempotence $(A^{(s_i)}_{a_{s_i}})^2 = A^{(s_i)}_{a_{s_i}}$ and cyclicity of the trace yield
$$\operatorname{Tr}\!\big(A^{(s_1)}_{a_{s_1}} A^{(s_2)}_{a_{s_2}} \cdots A^{(s_{L'})}_{a_{s_{L'}}}\big) = \operatorname{Tr}\!\Big(A^{(s_1)}_{a_{s_1}} \cdot \big(A^{(s_1)}_{a_{s_1}} A^{(s_2)}_{a_{s_2}}\big)\big(A^{(s_2)}_{a_{s_2}} A^{(s_3)}_{a_{s_3}}\big)\cdots\big(A^{(s_{L'})}_{a_{s_{L'}}} A^{(s_1)}_{a_{s_1}}\big)\Big).$$
Each of the $L'$ factors $A^{(s_i)}_{a_{s_i}} A^{(s_{i+1})}_{a_{s_{i+1}}}$ has $s_i \ne s_{i+1}$ and hence operator norm $k^{-1/2}$; by submultiplicativity, their product $M$ satisfies $\|M\|_{\mathrm{op}} \le k^{-L'/2}$. Because $P := A^{(s_1)}_{a_{s_1}}$ is an orthogonal projection of rank $d/k$, choosing an orthonormal basis $\{u_j\}_{j=1}^{d/k}$ of $\operatorname{ran}(P)$ gives
$$\Big|\operatorname{Tr}(P M)\Big| = \Big|\sum_{j=1}^{d/k} \langle u_j | M | u_j \rangle\Big| \le \frac{d}{k}\|M\|_{\mathrm{op}} \le \frac{d}{k}\cdot k^{-L'/2} = d\cdot k^{-1 - L'/2} \le d\cdot k^{-b' - 1}.$$
Averaging over all $k^{b'}$ outcome tuples for $w'$ and dividing by $d$ gives $|E(w')| \le k^{-b' - 1}$. Multiplying back the $k^{-(b - b')}$ factor from the $b - b'$ removed singletons proves $|E(w)| \le k^{-b - 1}$. $\square$

---

## 2. Proof of Theorem 1

Grouping all $m^L$ words in the expansion of $S_{\vec{a}}^L$ by their induced set partition $\pi \in \mathcal{P}(L)$ (each partition with $b = |\pi|$ blocks corresponds to $(m)_b := m(m-1)\cdots(m-b+1)$ words) and applying Lemma 1.1 yields
$$\mu_L(m, k) = \sum_{\pi \in \mathrm{NC}(L)} \frac{(m)_{|\pi|}}{k^{|\pi|}} + \sum_{\pi \notin \mathrm{NC}(L)} (m)_{|\pi|}\, E(w_\pi).$$
For every $\pi \in \mathrm{NC}(L)$ with $b = |\pi|$, $\frac{(m)_b}{k^b} = (m/k)^b (1 + O_b(m^{-1}))$, and there are exactly $N(L, b) = \frac{1}{L}\binom{L}{b}\binom{L}{b-1}$ non-crossing partitions of $\{1, \dots, L\}$ into $b$ blocks; hence the non-crossing sum equals $M_L^{\mathrm{MP}}(m/k) + O_L(k^{-1}) \to M_L^{\mathrm{MP}}(\gamma)$. For every crossing partition $\pi \notin \mathrm{NC}(L)$ with $b = |\pi|$, Lemma 1.1(2) gives
$$\big|(m)_b E(w_\pi)\big| \le m^b \cdot k^{-b - 1} = \frac{(m/k)^b}{k} = O_L(k^{-1}) \longrightarrow 0.$$
Combining the two sums gives $|\mu_L(m, k) - M_L^{\mathrm{MP}}(m/k)| \le C'_L(\gamma)\, k^{-1}$ and $\lim_{k \to \infty}\mu_L(m, k) = M_L^{\mathrm{MP}}(\gamma)$ for every $L \ge 1$. Since $\nu_{\mathrm{MP},\gamma}$ is compactly supported on $[0, (1 + \sqrt{\gamma})^2]$, its moments uniquely determine the measure, so convergence of all moments implies weak convergence $\bar{\nu}_{m, k} \Rightarrow \nu_{\mathrm{MP},\gamma}$. At $\gamma = 1$, $\sum_{b=1}^L N(L, b) = C_L = \frac{1}{L+1}\binom{2L}{L}$. $\square$

---

## 3. Proof of Theorem 2

**(1) Exact Chebyshev Generalized Eigenvalues.** Multiplying the Marčenko–Pastur measure
$$d\nu_{\mathrm{MP},\gamma}(x) = \frac{\sqrt{(b - x)(x - a)}}{2\pi x}\,\mathbf{1}_{[a, b]}(x)\, dx + \max(0, 1 - \gamma)\,\delta_0(dx)$$
($a = (1 - \sqrt{\gamma})^2$, $b = (1 + \sqrt{\gamma})^2$) by $x$ annihilates the atom at $0$ and cancels the denominator $x$, leaving the shifted semicircle / Chebyshev weight of the second kind on $[a, b]$:
$$x\, d\nu_{\mathrm{MP},\gamma}(x) = \frac{1}{2\pi}\sqrt{(b - x)(x - a)}\,\mathbf{1}_{[a, b]}(x)\, dx.$$
Since this measure is strictly positive on the interval $(a, b)$ of positive length $4\sqrt{\gamma} > 0$, its $r \times r$ Gram matrix $H_{0,\mathrm{MP}}^{(r)}(\gamma)$ in the monomial basis $\{1, x, \dots, x^{r-1}\}$ is strictly positive definite for every $r \ge 1$. Making the affine substitution $x = 1 + \gamma + 2\sqrt{\gamma}\, t$ ($t \in [-1, 1]$) transforms $x\, d\nu_{\mathrm{MP},\gamma}(x)$ into $\frac{2\gamma}{\pi}\sqrt{1 - t^2}\,\mathbf{1}_{[-1, 1]}(t)\, dt$, whose degree-$r$ orthogonal polynomial is the Chebyshev polynomial of the second kind $U_r(t)$ (satisfying $U_r(\cos\theta) = \frac{\sin((r+1)\theta)}{\sin\theta}$). By the Gaussian quadrature theorem for Hankel pencils, the $r$ generalized eigenvalues of $(H_{1,\mathrm{MP}}^{(r)}(\gamma), H_{0,\mathrm{MP}}^{(r)}(\gamma))$ are the $r$ roots of $U_r\!\left(\frac{x - (1 + \gamma)}{2\sqrt{\gamma}}\right) = 0$, namely
$$x_j = 1 + \gamma + 2\sqrt{\gamma}\cos\!\left(\frac{j\pi}{r + 1}\right) \qquad (j = 1, \dots, r).$$
The largest generalized eigenvalue is $\Lambda_r(\gamma) = 1 + \gamma + 2\sqrt{\gamma}\cos\!\left(\frac{\pi}{r + 1}\right)$.

**(2) Universal Asymptotic Spectral Lower Bound.** Fix any integer $r \ge 1$. For any finite $(m, k)$ and any real polynomial $g(x) = \sum_{j=0}^{r-1} c_j x^j$, the degree-$2r$ polynomial $x(\Lambda - x) g(x)^2$ is nonnegative on $[0, \Lambda]$ (where $\Lambda := \max_{\vec{a}}\|S_{\vec{a}}\|$), so averaging $\operatorname{Tr}(S_{\vec{a}}(\Lambda I - S_{\vec{a}}) g(S_{\vec{a}})^2) \ge 0$ yields
$$\Lambda\, c^T H_0^{(r)}(m, k)\, c \;\ge\; c^T H_1^{(r)}(m, k)\, c \qquad (\forall c \in \mathbb{R}^r).$$
By Theorem 1, as $k \to \infty$ with $m/k \to \gamma > 0$, $H_0^{(r)}(m, k) \to H_{0,\mathrm{MP}}^{(r)}(\gamma) \succ 0$ and $H_1^{(r)}(m, k) \to H_{1,\mathrm{MP}}^{(r)}(\gamma)$ entrywise. Hence for all sufficiently large $k$, $H_0^{(r)}(m, k) \succ 0$ and $\Lambda \ge \lambda_{\max}(H_1^{(r)}(m, k), H_0^{(r)}(m, k))$, which converges continuously to $\Lambda_r(\gamma)$. Therefore
$$\liminf_{k \to \infty} \max_{\vec{a}} \|S_{\vec{a}}\| \;\ge\; \Lambda_r(\gamma) = 1 + \gamma + 2\sqrt{\gamma}\cos\!\left(\frac{\pi}{r + 1}\right).$$
Since this holds for every $r \ge 1$, letting $r \to \infty$ gives $\liminf_{k \to \infty}\max_{\vec{a}}\|S_{\vec{a}}\| \ge 1 + \gamma + 2\sqrt{\gamma} = (1 + \sqrt{\gamma})^2$. Specializing to complete $(p + 1)$-MUB sets in prime dimensions $d = p$ ($\gamma = 1$) gives $\liminf_{p \to \infty}\max_{\vec{\ell}}\|S_{\vec{\ell}}\| \ge 4$. $\square$

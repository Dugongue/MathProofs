# Manin $R$-Equivalence Meets Algebraic Statistics, Information Geometry, and Statistical Complexity

This chapter develops three crossover theorems connecting the arithmetic geometry of a single Manin $R$-equivalence class—specifically the smooth projective simply connected variety $Y/\mathbb Q$, the rational anchor $a \in Y(\mathbb Q)$, the closed embedding $i\colon E^2 \hookrightarrow Y$ for $E\colon y^2 = x^3 - 2$ with $P = (3, 5)$, and the smooth proper incidence family $L \subset Y^N \times E^2$ constructed in `EightManinClassTheorems/EightManinClassTheorems.md`—with **algebraic statistics** (toric and lattice ideals, Markov bases, Birch's maximum likelihood theorem), **information geometry** (Fisher–Rao metrics, Amari–Chentsov tensors, and Kullback–Leibler divergences of exponential families), and **statistical hypothesis testing complexity** (information projection and the arithmetical hierarchy).

Throughout, we use the fixed geometric data of `EightManinClassTheorems/EightManinClassTheorems.md`:
- $E/\mathbb Q$ is the elliptic curve $y^2 = x^3 - 2$ with origin $O$ and rational point $P = (3, 5)$ of infinite order.
- $Y \subset \mathbb P^M_{\mathbb Q}$ is the fixed smooth projective geometrically simply connected variety with ample canonical bundle, rational anchor $a \in Y(\mathbb Q)$, and closed embedding $i\colon E^2 \hookrightarrow Y$ over $\mathbb Q$ such that over every characteristic-zero extension $K/\mathbb Q$,
  $$i(x, y) \in [a]_{R, Y(K)} \iff (x, y) = (mP, m^2 P) \quad \text{for some } m \in \mathbb Z.$$
- In good reduction (removing the finitely many primes dividing a fixed integer $M_{\mathrm{bad}} \ge 1$), for every prime $p \nmid M_{\mathrm{bad}}$, the bounded-degree Manin class $U_a^{\le 2}(\mathbb F_p)$ intersects $i(E^2(\mathbb F_p))$ in the exact trace
  $$S_p := i^{-1}\bigl(U_a^{\le 2}(\mathbb F_p)\bigr) = \bigl\{(nP_p, n^2 P_p) : n \in \mathbb Z/N_p\mathbb Z\bigr\} \subset E^2(\mathbb F_p),$$
  where $P_p$ is the reduction of $P$ and $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$.

---

## Theorem 1. Toric Ideal, Exact Minimum Markov Basis Degree, and Birch MLE Threshold of the Manin $R$-Class Statistical Models

### Statement

1. **Mod-$p$ lattice ideal and exact minimum Markov basis degree.** Let $p \nmid M_{\mathrm{bad}}$ be any good prime of `EightManinClassTheorems/EightManinClassTheorems.md` §8 such that $N_p = \ell$ is an odd prime (which occurs for every sufficiently large prime $\ell$ by Silverman's primitive divisor theorem). Index the mod-$p$ Manin $R$-class trace $S_p = \{(nP_p, n^2 P_p) : n \in \mathbb F_\ell\}$ by $\mathbb F_\ell = \mathbb Z/\ell\mathbb Z$, and define the sufficient-statistic homomorphism
   $$\phi_p\colon \mathbb Z^\ell \longrightarrow \mathbb Z \times \langle P_p \rangle^2 \cong \mathbb Z \times \mathbb F_\ell^2, \qquad \phi_p(e_n) = (1,\, n,\, n^2) \quad (n \in \mathbb F_\ell),$$
   with kernel lattice $\mathcal L_p = \ker(\phi_p) \subset \mathbb Z^\ell$ and homogeneous lattice ideal
   $$I_{\mathcal L_p} = \bigl\langle p^{u^+} - p^{u^-} : u \in \mathcal L_p \bigr\rangle \subset \mathbb C[p_0, \dots, p_{\ell-1}].$$
   Then:
   - **(a) Non-primality and lattice rank:** $\phi_p$ is surjective, $\mathcal L_p$ has rank $\ell - 1$ and index $\ell^2$ in $\{u \in \mathbb Z^\ell : \sum_n u_n = 0\}$, and $I_{\mathcal L_p}$ is a non-prime homogeneous binomial ideal (since $\mathcal L_p$ is not saturated).
   - **(b) Exact minimum Markov basis degree:** For **every** odd prime $\ell = N_p \ge 3$, $I_{\mathcal L_p}$ contains **zero** nontrivial binomials of degree $\le 2$ (equivalently, $S_p$ is a Sidon set in $E^2(\mathbb F_p)$) and contains nontrivial cubic binomials (explicitly, $p_1^2 p_{-2} - p_{-1}^2 p_2 \in I_{\mathcal L_p}$). Consequently, every minimal Markov basis $\mathcal B \subset \mathcal L_p$ for the sufficient statistic $\phi_p$ has minimum move degree **exactly $3$**.
   - **(c) Squarefree Prouhet–Tarry–Escott threshold:** $I_{\mathcal L_p}$ contains a **squarefree** cubic binomial if and only if $\ell \ge 7$ (explicitly, $p_1 p_2 p_{-3} - p_{-1} p_{-2} p_3 \in I_{\mathcal L_p}$).

2. **Characteristic-zero integer moment toric model, stabilization, and Birch MLE threshold.** For $N \ge 1$, consider the characteristic-zero truncated Manin $R$-orbit $\Sigma_N = \{(mP, m^2P) : 1 \le m \le N\} \subset i^{-1}(U_{\mathbb Q})$ and its integer moment design matrix
   $$A_N = \begin{pmatrix} 1 & 1 & \cdots & 1 \\ 1 & 2 & \cdots & N \\ 1 & 4 & \cdots & N^2 \end{pmatrix} \in \mathbb Z^{3 \times N},$$
   with prime toric ideal $I_{A_N} = \langle p^{u^+} - p^{u^-} : u \in \ker_{\mathbb Z}(A_N) \rangle \subset \mathbb C[p_1, \dots, p_N]$ and log-linear statistical model
   $$\mathcal M_N^{\mathrm{int}} = \left\{ p \in \Delta_{N-1}^\circ : p_m = \frac{\exp(\theta_1 m + \theta_2 m^2)}{\sum_{j=1}^N \exp(\theta_1 j + \theta_2 j^2)},\ (\theta_1, \theta_2) \in \mathbb R^2 \right\}.$$
   Then:
   - **(a) Minimum binomial degree:** $I_{A_N} = 0$ for $N \le 3$; $I_{A_4} = \langle p_1 p_3^3 - p_2^3 p_4 \rangle$ has minimum degree $4$; for all $N \ge 5$, $I_{A_N}$ has minimum degree **exactly $3$** (via $p_1 p_4^2 - p_2^2 p_5$); and $I_{A_N}$ contains a squarefree cubic binomial if and only if $N \ge 7$ (via $p_1 p_5 p_6 - p_2 p_3 p_7$).
   - **(b) Mod-$p$ stabilization:** For every fixed $N \ge 1$ and degree $k \ge 1$, whenever $p \nmid M_{\mathrm{bad}}$ is a good prime with $N_p = \ell > k N^2$, the degree-$k$ homogeneous part of $I_{\mathcal L_p} \cap \mathbb C[p_1, \dots, p_N]$ equals the degree-$k$ homogeneous part of $I_{A_N}$.
   - **(c) Exact Birch MLE characterization and threshold:** For $N \ge 3$ and any empirical count vector $u = (u_1, \dots, u_N) \in \mathbb Z_{\ge 0}^N$ with $n = \sum_{m=1}^N u_m > 0$, empirical moments $\bar m = \frac{1}{n}\sum m u_m$ and $\overline{m^2} = \frac{1}{n}\sum m^2 u_m$, the maximum likelihood estimate $\hat p \in \mathcal M_N^{\mathrm{int}}$ exists and is unique if and only if
     $$\max_{1 \le m \le N-1} \bigl((2m+1)\bar m - m(m+1)\bigr) \;<\; \overline{m^2} \;<\; (N+1)\bar m - N.$$
     Equivalently, $\operatorname{supp}(u)$ is not contained in $\{1, N\}$ or in any adjacent pair $\{m, m+1\}$ ($1 \le m \le N-1$). In particular, the **maximum likelihood threshold** (the smallest $k$ such that every sample with $|\operatorname{supp}(u)| \ge k$ admits a unique MLE in $\mathcal M_N^{\mathrm{int}}$) is **exactly $3$**.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§8: exact mod-$p$ Manin $R$-class trace $S_p = \{(nP_p, n^2 P_p)\}$ and Silverman's primitive divisor theorem).
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30** (1988), 226–237 (Proposition 10).
- P. Diaconis and B. Sturmfels, *Algebraic algorithms for sampling from conditional distributions*, Ann. Statist. **26** (1998), 363–397 (Fundamental Theorem of Markov Bases, Theorem 3.1).
- M. W. Birch, *Maximum likelihood in three-way contingency tables*, J. R. Stat. Soc. Ser. B **25** (1963), 220–233; S. Sullivant, *Algebraic Statistics*, AMS GSM 194 (2018), §§7.1, 9.3.

### Proof

**Existence of odd prime orders $N_p = \ell$.** By Silverman (1988, Proposition 10), for every sufficiently large integer $m$, the denominator of $x(mP)$ on an integral minimal Weierstrass model of $E$ has a primitive prime divisor $p$ (dividing that denominator and no denominator of $x(jP)$ for $1 \le j < m$). Each of the finitely many primes $p \mid M_{\mathrm{bad}}$ can be primitive for at most one index $m$. Hence for every sufficiently large prime $\ell$, any primitive prime divisor $p$ of the denominator of $x(\ell P)$ satisfies $p \nmid M_{\mathrm{bad}}$ and $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p) = \ell$, as in `EightManinClassTheorems/EightManinClassTheorems.md` §8.

**Part 1(a).** Let $\ell \ge 3$ be an odd prime. To see that $\phi_p\colon \mathbb Z^\ell \to \mathbb Z \times \mathbb F_\ell^2$ is surjective, note that $\phi_p(e_0) = (1, 0, 0)$, while $\phi_p(e_1 - e_0) = (0, 1, 1)$ and $\phi_p(e_2 - e_0) = (0, 2, 4)$. The determinant $\det\begin{pmatrix} 1 & 2 \\ 1 & 4 \end{pmatrix} = 2 \not\equiv 0 \pmod \ell$, so $(1, 1)$ and $(2, 4)$ span $\mathbb F_\ell^2$ over $\mathbb F_\ell$. Thus $\phi_p$ is surjective. Since $\mathbb Z^\ell / \mathcal L_p \cong \mathbb Z \times \mathbb F_\ell^2$ has rank $1$ and torsion subgroup of order $\ell^2$, the kernel $\mathcal L_p$ is a sublattice of $H_0 = \{u \in \mathbb Z^\ell : \sum_{n} u_n = 0\}$ of rank $\ell - 1$ and index $\ell^2$. Because $\ell(e_1 - e_0) \in \mathcal L_p$ while $e_1 - e_0 \notin \mathcal L_p$, the binomial $p_1^\ell - p_0^\ell = (p_1 - p_0)(p_1^{\ell-1} + \dots + p_0^{\ell-1})$ belongs to $I_{\mathcal L_p}$, whereas neither factor lies in $I_{\mathcal L_p}$: indeed $I_{\mathcal L_p}$ is graded by $\operatorname{im}(\phi_p)$ and every homogeneous polynomial in $I_{\mathcal L_p}$ vanishes when all $p_n = 1$, so $p_1^{\ell-1} + \dots + p_0^{\ell-1} \notin I_{\mathcal L_p}$, and $p_1 - p_0 \notin I_{\mathcal L_p}$ because $\phi_p(e_1) \neq \phi_p(e_0)$. Thus $I_{\mathcal L_p}$ is not prime.

**Part 1(b).** Recall the lattice-ideal form of the Fundamental Theorem of Markov Bases (Diaconis–Sturmfels 1998, Theorem 3.1): since $\mathcal L_p \subset H_0$ satisfies $\mathcal L_p \cap \mathbb Z_{\ge 0}^\ell = \{0\}$, each fiber $\mathcal F_t = \{u \in \mathbb Z_{\ge 0}^\ell : \phi_p(u) = t\}$ is finite, and a finite subset $\mathcal B \subset \mathcal L_p$ connects every fiber $\mathcal F_t$ if and only if $\{p^{b^+} - p^{b^-} : b \in \mathcal B\}$ generates $I_{\mathcal L_p}$. Indeed, if $\{p^{b^+} - p^{b^-}\}$ generates $I_{\mathcal L_p}$, then for any $u, v \in \mathcal F_t$, expanding $p^u - p^v = \sum_i c_i p^{w_i}(p^{b_i^+} - p^{b_i^-})$ and taking the $t$-homogeneous component yields a linear combination of $\mathcal B$-edges in $\mathcal F_t$ telescoping from $p^u$ to $p^v$, forcing $u$ and $v$ to lie in the same connected component; conversely, a $\mathcal B$-path from $u^+$ to $u^-$ in $\mathcal F_{\phi_p(u^+)}$ writes $p^{u^+} - p^{u^-}$ as a polynomial combination of $\{p^{b^+} - p^{b^-}\}$. In particular, the minimum degree of a move in any minimal Markov basis equals the minimum degree of a nonzero homogeneous binomial in $I_{\mathcal L_p}$.

A nonzero homogeneous binomial $p^{u^+} - p^{u^-} \in I_{\mathcal L_p}$ of degree $k = \sum u_n^+ = \sum u_n^- \ge 1$ corresponds to two distinct multisets $A = \{a_1, \dots, a_k\}$ and $B = \{b_1, \dots, b_k\}$ in $\mathbb F_\ell$ satisfying the modular Prouhet–Tarry–Escott equations
$$\sum_{i=1}^k a_i = \sum_{i=1}^k b_i \quad \text{and} \quad \sum_{i=1}^k a_i^2 = \sum_{i=1}^k b_i^2 \qquad \text{in } \mathbb F_\ell.$$
- For $k = 1$: $a_1 = b_1$ forces $A = B$, so no degree-$1$ binomial exists.
- For $k = 2$: since $\ell$ is odd, $2 \in \mathbb F_\ell^\times$, so
  $$2 a_1 a_2 = (a_1 + a_2)^2 - (a_1^2 + a_2^2) = (b_1 + b_2)^2 - (b_1^2 + b_2^2) = 2 b_1 b_2 \implies a_1 a_2 = b_1 b_2.$$
  Hence $(T - a_1)(T - a_2) = (T - b_1)(T - b_2)$ in the UFD $\mathbb F_\ell[T]$, forcing $\{a_1, a_2\} = \{b_1, b_2\}$ as multisets. Thus $I_{\mathcal L_p}$ contains zero nontrivial binomials of degree $\le 2$ (equivalently, $(a_1 P_p, a_1^2 P_p) + (a_2 P_p, a_2^2 P_p) = (b_1 P_p, b_1^2 P_p) + (b_2 P_p, b_2^2 P_p)$ implies $\{a_1, a_2\} = \{b_1, b_2\}$, i.e., $S_p$ is a Sidon set in $E^2(\mathbb F_p)$).
- For $k = 3$: take $A = \{1, 1, -2\}$ and $B = \{-1, -1, 2\}$ in $\mathbb F_\ell$. Both multisets have sum $0$ and sum of squares $1^2 + 1^2 + (-2)^2 = 6$ in $\mathbb F_\ell$. Moreover, $A \cap B = \varnothing$: since $\ell$ is an odd prime, $1 \not\equiv -1$, $1 \not\equiv 2$, $-2 \not\equiv -1$, and $-2 \not\equiv 2$ (as $4 \not\equiv 0 \pmod \ell$). (At $\ell = 3$, $-2 \equiv 1$ and $2 \equiv -1$, so $A = \{1, 1, 1\}$ and $B = \{2, 2, 2\}$ remain disjoint.) Thus $p_1^2 p_{-2} - p_{-1}^2 p_2 \in I_{\mathcal L_p}$ is a nontrivial cubic binomial for every odd prime $\ell \ge 3$, proving that the minimum Markov basis degree is exactly $3$.

**Part 1(c).** A squarefree cubic binomial in $I_{\mathcal L_p}$ requires two disjoint subsets $A, B \subset \mathbb F_\ell$ of size $3$, hence $|A \sqcup B| = 6 \le \ell$, which is impossible for $\ell \in \{3, 5\}$. Conversely, for every prime $\ell \ge 7$, take $A = \{1, 2, -3\}$ and $B = \{-1, -2, 3\}$ in $\mathbb F_\ell$: both have sum $0$ and sum of squares $1 + 4 + 9 = 14$, and the pairwise differences among $\{1, 2, 3, -1, -2, -3\}$ have integer absolute values in $\{1, 2, 3, 4, 5, 6\}$, all nonzero modulo $\ell \ge 7$. Thus $p_1 p_2 p_{-3} - p_{-1} p_{-2} p_3 \in I_{\mathcal L_p}$ is a squarefree cubic binomial.

**Part 2(a).** Since $\mathbb Z^N / \ker_{\mathbb Z}(A_N) \cong \operatorname{im}_{\mathbb Z}(A_N) \subset \mathbb Z^3$ is torsion-free, $\ker_{\mathbb Z}(A_N)$ is saturated and $I_{A_N}$ is a prime toric ideal. For $N \le 3$, the Vandermonde columns of $A_N$ are linearly independent, so $\ker_{\mathbb Z}(A_N) = 0$ and $I_{A_N} = 0$. For $N = 4$, $\operatorname{rank}(A_4) = 3$, so $\ker_{\mathbb Z}(A_4)$ has rank $1$; the vector $v = (1, -3, 3, -1)^{\mathsf T}$ lies in $\ker_{\mathbb Z}(A_4)$ (as the third finite difference of any quadratic polynomial vanishes) and is primitive ($\gcd = 1$), so $\ker_{\mathbb Z}(A_4) = \mathbb Z v$ and $I_{A_4} = \langle p_1 p_3^3 - p_2^3 p_4 \rangle$ has minimum degree $4$.

For any $N \ge 1$, the exact same polynomial factorization argument over $\mathbb Q$ shows $I_{A_N}$ has zero nontrivial binomials of degree $\le 2$. For $N \ge 5$, the multisets $\{1, 4, 4\}$ and $\{2, 2, 5\}$ have common sum $9$ and common sum of squares $33$, giving the nontrivial cubic binomial $p_1 p_4^2 - p_2^2 p_5 \in I_{A_N}$. For a squarefree cubic binomial, $N \le 5$ is trivially impossible; for $N = 6$, any partition $\{1, 2, 3, 4, 5, 6\} = A \sqcup B$ with $|A| = |B| = 3$ would require $\sum_{a \in A} a = \sum_{b \in B} b = 21/2 \notin \mathbb Z$, impossible. For $N \ge 7$, $A = \{1, 5, 6\}$ and $B = \{2, 3, 7\}$ are disjoint with common sum $12$ and common sum of squares $62$, giving the squarefree cubic binomial $p_1 p_5 p_6 - p_2 p_3 p_7 \in I_{A_N}$.

**Part 2(b).** Fix $N \ge 1$ and $k \ge 1$, and let $\ell = N_p > k N^2$. Since $\ell > N$, the natural embedding $\{1, \dots, N\} \hookrightarrow \mathbb F_\ell$ identifies $\mathbb C[p_1, \dots, p_N]$ as a subring of $\mathbb C[p_0, \dots, p_{\ell-1}]$. Because both $I_{A_N}$ and $I_{\mathcal L_p} \cap \mathbb C[p_1, \dots, p_N]$ are spanned as $\mathbb C$-vector spaces by homogeneous binomials $p^{u^+} - p^{u^-}$ (a lattice ideal intersected with a coordinate subring is the lattice ideal of the intersected lattice, since the grading respects supports), it suffices to check degree-$k$ binomials $p^{u^+} - p^{u^-}$ supported on $\{1, \dots, N\}$. Clearly $u \in \ker_{\mathbb Z}(A_N)$ implies $u \in \mathcal L_p$. Conversely, if $u \in \mathcal L_p$ is supported on $\{1, \dots, N\}$ with $\|u^+\|_1 = \|u^-\|_1 = k$, then
$$\left|\sum_{m=1}^N m u_m\right| \le k N < \ell \quad \text{and} \quad \left|\sum_{m=1}^N m^2 u_m\right| \le k N^2 < \ell.$$
Since both sums are congruent to $0 \pmod \ell$, they must vanish identically in $\mathbb Z$, so $u \in \ker_{\mathbb Z}(A_N)$.

**Part 2(c).** For $\theta = (\theta_1, \theta_2) \in \mathbb R^2$, let $\psi(\theta) = \log \sum_{m=1}^N e^{\theta_1 m + \theta_2 m^2}$. The log-likelihood of $u$ (divided by $n$) is
$$\ell_u(\theta) = \theta_1 \bar m + \theta_2 \overline{m^2} - \psi(\theta).$$
Its Hessian is $-\nabla^2 \psi(\theta) = -\operatorname{Cov}_{p_\theta}(m, m^2)$, which is strictly negative definite for every $\theta \in \mathbb R^2$ because the $N \ge 3$ points $(m, m^2) \in \mathbb R^2$ are not collinear (no nontrivial affine function vanishes on $3$ points of a parabola). Thus $\ell_u$ is strictly concave on $\mathbb R^2$, so it has at most one critical point (hence at most one maximizer), and a maximizer exists if and only if $\ell_u(\theta) \to -\infty$ as $\|\theta\| \to \infty$ (equivalently, $\sup_{\|\theta\|=1} \lim_{t \to +\infty} \frac{1}{t}\ell_u(t\theta) < 0$).

For any unit vector $v = (v_1, v_2) \in S^1$,
$$\lim_{t \to +\infty} \frac{1}{t}\ell_u(t v) = \bigl(v_1 \bar m + v_2 \overline{m^2}\bigr) - \max_{1 \le m \le N} (v_1 m + v_2 m^2).$$
This is strictly negative for all $v \in S^1$ if and only if the point $(\bar m, \overline{m^2})$ lies in the open interior of the convex hull $P_N = \operatorname{conv}\{(m, m^2) : 1 \le m \le N\} \subset \mathbb R^2$. Because $(m, m^2)$ lies on the strictly convex parabola $y = x^2$, the polygon $P_N$ is a strictly convex $N$-gon whose $N$ facet-defining inequalities are the $N-1$ lower secant lines through $(m, m^2)$ and $(m+1, (m+1)^2)$,
$$y \ge (2m+1)x - m(m+1) \qquad (1 \le m \le N-1),$$
and the single upper chord through $(1, 1)$ and $(N, N^2)$,
$$y \le (N+1)x - N.$$
Thus $(\bar m, \overline{m^2}) \in \operatorname{int}(P_N)$ if and only if all $N$ inequalities hold strictly, giving the displayed criterion. Since a convex combination of vertices of a convex polytope lies in its boundary if and only if its support is contained in a single proper face, and the proper faces of $P_N$ are its vertices and its $N$ edges $\{m, m+1\}$ ($1 \le m \le N-1$) and $\{1, N\}$, any sample with $|\operatorname{supp}(u)| \ge 3$ cannot lie in a proper face and therefore admits a unique MLE, while $|\operatorname{supp}(u)| = 2$ fails on any boundary edge (e.g. $\{1, 2\}$). Hence the ML threshold is exactly $3$. $\square$

### Why New
While Markov bases of rational normal curves and Vandermonde-moment designs are well studied in algebraic statistics, the mod-$p$ Manin $R$-class trace $S_p = \{(nP_p, n^2 P_p)\} \subset E^2(\mathbb F_p)$ of `EightManinClassTheorems/EightManinClassTheorems.md` §8 naturally produces a **non-saturated modular lattice ideal** $I_{\mathcal L_p}$ parameterized by good-reduction elliptic orders $N_p = \ell$. Theorem 1 determines its exact minimum Markov basis degree ($= 3$ for every odd prime $\ell$), its exact squarefree Prouhet–Tarry–Escott threshold ($\ell = 7$), its degree-by-degree stabilization to the characteristic-zero moment toric ideal $I_{A_N}$, and the exact Birch MLE boundary and threshold ($= 3$) of the characteristic-zero model.

### Weakest Step
In Part 1, the existence of good primes $p \nmid M_{\mathrm{bad}}$ with $N_p = \ell$ for every sufficiently large prime $\ell$ relies on Silverman's primitive divisor theorem (Silverman 1988, Proposition 10), which is ineffective in the threshold $\ell_0$ unless combined with effective linear forms in elliptic logarithms. Also, Part 1 determines the exact *minimum* Markov basis degree ($= 3$) rather than the *maximum* degree of a minimal Markov move of $I_{\mathcal L_p}$ (which grows with $\ell$; see the killed-candidates table below).

---

## Theorem 2. Quantitative Information Geometry of Exponential Families on the Real Manin $R$-Orbit

### Statement

Fix the projective embedding $i\colon E^2 \hookrightarrow Y \subset \mathbb P^M$ over $\mathbb Q$, and compose with the real-analytic orthogonal projection-matrix embedding
$$\psi\colon \mathbb P^M(\mathbb R) \hookrightarrow \operatorname{Sym}_{M+1}(\mathbb R) \cong \mathbb R^K, \qquad \psi([z_0 : \dots : z_M]) = \frac{z z^{\mathsf T}}{\|z\|_2^2}, \qquad K = \frac{(M+1)(M+2)}{2},$$
equipped with the Frobenius inner product $\langle A, B \rangle = \operatorname{tr}(AB)$ (so $\psi(\mathbb P^M(\mathbb R)) \subset S^{K-1}$). Let $M_2 := \psi(i(E^2(\mathbb R))) \subset S^{K-1}$ be the embedded real torus, let $\mu$ be the pushforward of the normalized Haar measure on $E^2(\mathbb R)$ to $M_2$, and let
$$V_0 := \operatorname{aff}(M_2) - \operatorname{aff}(M_2) \subseteq \mathbb R^K$$
be the direction subspace of the affine span of $M_2$. For each $N \ge 1$, let $x_m := \psi(i(mP, m^2 P)) \in M_2$ ($1 \le m \le N$) be the $N$-point real Manin $R$-orbit, and define the discrete and continuum $K$-parameter exponential families
$$p_\eta^{(N)}(m) = \frac{1}{N} \frac{e^{\langle \eta, x_m \rangle}}{Z_N(\eta)}, \qquad Z_N(\eta) = \frac{1}{N}\sum_{m=1}^N e^{\langle \eta, x_m \rangle}, \qquad \psi_N(\eta) = \log Z_N(\eta),$$
$$dp_\eta^{(\infty)}(x) = \frac{e^{\langle \eta, x \rangle}}{Z_\infty(\eta)}\, d\mu(x), \qquad Z_\infty(\eta) = \int_{M_2} e^{\langle \eta, x \rangle}\, d\mu(x), \qquad \psi_\infty(\eta) = \log Z_\infty(\eta).$$
Let $g^{(N)}(\eta) = \nabla^2 \psi_N(\eta) = \operatorname{Cov}_{p_\eta^{(N)}}(x)$ and $g^{(\infty)}(\eta) = \nabla^2 \psi_\infty(\eta) = \operatorname{Cov}_{p_\eta^{(\infty)}}(x)$ denote their Fisher–Rao information matrices, and $T^{(N)}(\eta) = \nabla^3 \psi_N(\eta)$ and $T^{(\infty)}(\eta) = \nabla^3 \psi_\infty(\eta)$ their Amari–Chentsov skewness tensors.

Then there exists an effective unconditional exponent $\delta = \frac{1}{2\mu} > 0$ (where $\mu = \mu(E, P) \ge 1$ is the Diophantine exponent of $P$ given by the David–Hirata-Kohno theorem on linear forms in elliptic logarithms) such that for every $R > 0$ and every integer $j \ge 0$:
1. **Uniform $C^j$-convergence of cumulant generating functions:**
   $$\sup_{\|\eta\| \le R} \bigl\|\nabla^j \psi_N(\eta) - \nabla^j \psi_\infty(\eta)\bigr\| = O_{R, j}\!\left(N^{-\delta} (\log N)^{1/2}\right) \qquad (N \ge 2).$$
   In particular, the log-partition functions $\psi_N$, Fisher–Rao metrics $g^{(N)}$, and Amari–Chentsov tensors $T^{(N)}$ converge uniformly on $\{\|\eta\| \le R\}$ at rate $O_R(N^{-\delta}(\log N)^{1/2})$.
2. **Uniform convergence of Kullback–Leibler divergences:**
   $$\sup_{\|\eta_1\|, \|\eta_2\| \le R} \Bigl|D_{\mathrm{KL}}\bigl(p_{\eta_1}^{(N)} \,\big\|\, p_{\eta_2}^{(N)}\bigr) - D_{\mathrm{KL}}\bigl(p_{\eta_1}^{(\infty)} \,\big\|\, p_{\eta_2}^{(\infty)}\bigr)\Bigr| = O_R\!\left(N^{-\delta} (\log N)^{1/2}\right).$$
3. **Strict positive definiteness and convergence of Fisher–Rao Riemannian geometry:** For every $\eta \in \mathbb R^K$, $\ker g^{(\infty)}(\eta) = V_0^\perp$, so $g^{(\infty)}(\eta)|_{V_0}$ is a strictly positive definite Riemannian metric on $V_0$. For every $R > 0$, there exists $N_0(R)$ such that $g^{(N)}(\eta)|_{V_0}$ is strictly positive definite on $B_R(V_0) = \{\eta \in V_0 : \|\eta\| \le R\}$ for all $N \ge N_0(R)$, and the Levi-Civita connection, Amari $\alpha$-connections, and Riemannian curvature tensor of $(B_R(V_0), g^{(N)}|_{V_0})$ converge uniformly to those of $(B_R(V_0), g^{(\infty)}|_{V_0})$ at rate $O_R(N^{-\delta}(\log N)^{1/2})$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: real elliptic uniformization of $E\colon y^2 = x^3 - 2$, $P = (3, 5)$ of infinite order, and the real Manin $R$-orbit $i(mP, m^2P)$).
- S. David and N. Hirata-Kohno, *Linear forms in elliptic logarithms*, J. Reine Angew. Math. **628** (2009), 37–89 (Theorem 1.6: optimal linear dependence on $\log B$ for linear forms in elliptic logarithms).
- S. Amari and H. Nagaoka, *Methods of Information Geometry*, AMS Translations of Mathematical Monographs **191** (2000), Ch. 2–3 (exponential families, Fisher–Rao metric, Amari–Chentsov tensor, and dual $\alpha$-connections).

### Proof

**Step 1: Diophantine type of the real elliptic angle $\alpha$.** Since $x^3 - 2 = 0$ has a unique real root $2^{1/3}$, the real locus $E(\mathbb R)$ is a compact connected $1$-dimensional real Lie group, hence admits a real-analytic Lie group isomorphism $\Phi\colon \mathbb T = \mathbb R/\mathbb Z \xrightarrow{\sim} E(\mathbb R)$ obtained by rescaling the real Weierstrass parameterization by the fundamental real period $\omega_1 = \int_{2^{1/3}}^\infty (x^3 - 2)^{-1/2}\, dx > 0$. Let $u = \frac{1}{2}\int_3^\infty (x^3 - 2)^{-1/2}\, dx \in (0, \omega_1/2)$ be the real elliptic logarithm of $P = (3, 5) \in E(\mathbb Q)$, and set $\alpha = u/\omega_1 \in (0, 1/2)$, so that $\Phi(m\alpha) = mP$ for all $m \in \mathbb Z$.

Because $P$ has infinite order, $k u - m \omega_1 \neq 0$ for all integers $k \ge 1$ and $m \in \mathbb Z$. Applying the homogeneous linear-forms-in-elliptic-logarithms bound of David–Hirata-Kohno (2009, Theorem 1.6) to the two elliptic logarithms $u$ and $\omega_1$ on $E/\mathbb Q$ with integer coefficients $k, -m$ (where $|m| \le k + 1$ whenever $|k\alpha - m| \le 1/2$), we obtain effective constants $\mu = \mu(E, P) \ge 1$ and $c_0 = c_0(E, P) > 0$ such that
$$\|k\alpha\|_{\mathbb R/\mathbb Z} = \min_{m \in \mathbb Z} |k\alpha - m| = \frac{1}{\omega_1} \min_{m \in \mathbb Z} |k u - m \omega_1| \ge c_0 k^{-\mu} \qquad \text{for all } k \ge 1.$$
(Here $\mu \ge 1$ automatically by Dirichlet's approximation theorem.)

**Step 2: Quantitative Weyl sum bounds for $(m\alpha, m^2\alpha)$.** For $(h_1, h_2) \in \mathbb Z^2 \setminus \{(0, 0)\}$, write $e(t) = e^{2\pi i t}$ and consider
$$S_N(h_1, h_2) := \sum_{m=1}^N e\bigl((h_1 m + h_2 m^2)\alpha\bigr).$$
- *Case 1 ($h_2 = 0$, $h_1 \neq 0$):* Summing the geometric series and using $|\sin(\pi t)| \ge 2t$ on $[0, 1/2]$ yields
  $$|S_N(h_1, 0)| \le \frac{1}{|\sin(\pi h_1 \alpha)|} \le \frac{1}{2\|h_1 \alpha\|_{\mathbb R/\mathbb Z}} \le \frac{|h_1|^\mu}{2 c_0}.$$
- *Case 2 ($h_2 \neq 0$):* Put $q = 2|h_2| \ge 2$. Expanding $|S_N(h_1, h_2)|^2$ and setting $d = m - n$ gives
  $$|S_N(h_1, h_2)|^2 = N + \sum_{1 \le |d| \le N-1} e\bigl((h_1 d + h_2 d^2)\alpha\bigr) \sum_{\substack{1 \le n \le N \\ 1 \le n + d \le N}} e(2 h_2 d n \alpha).$$
  The inner geometric sum of length $N - |d| \le N$ is bounded in modulus by $\min\!\bigl(N,\, (2\|2 h_2 d \alpha\|_{\mathbb R/\mathbb Z})^{-1}\bigr)$, so
  $$|S_N(h_1, h_2)|^2 \le N + 2 \sum_{d=1}^{N-1} \min\!\left(N,\, \frac{1}{2\|q d \alpha\|_{\mathbb R/\mathbb Z}}\right) \le N + 2 \sum_{k=1}^{qN} \min\!\left(N,\, \frac{1}{2\|k \alpha\|_{\mathbb R/\mathbb Z}}\right).$$
  For $N \ge 2$, Dirichlet's approximation theorem furnishes coprime integers $a, r$ with $1 \le r \le N$ and $|\alpha - a/r| < (rN)^{-1}$. Comparing with Step 1 gives $c_0 r^{-\mu-1} \le |\alpha - a/r| < (rN)^{-1}$, hence $r > (c_0 N)^{1/\mu}$. Partition $\{1, \dots, qN\}$ into at most $qN/r + 1$ consecutive blocks $B = \{m_0 + 1, \dots, m_0 + r\}$ of length at most $r$. For $k = m_0 + j \in B$ ($1 \le j \le r$),
  $$k\alpha = \Bigl(m_0\alpha + \frac{j a}{r}\Bigr) + j\Bigl(\alpha - \frac{a}{r}\Bigr), \qquad \left|j\Bigl(\alpha - \frac{a}{r}\Bigr)\right| < \frac{r}{rN} = \frac{1}{N} \le \frac{1}{r}.$$
  As $j$ runs from $1$ to $r$, the unperturbed points $x_j = m_0 \alpha + ja/r \pmod 1$ form $r$ equally spaced points $\theta_0 + s/r \pmod 1$ ($\theta_0 \in [0, 1/r)$, $0 \le s \le r-1$). Excluding at most $4$ values ($s \in \{0, 1, r-2, r-1\}$), each of which contributes at most $N$, the remaining points satisfy $\|k\alpha\|_{\mathbb R/\mathbb Z} > (s-1)/r$ for $2 \le s \le \lfloor r/2 \rfloor$ and $\|k\alpha\|_{\mathbb R/\mathbb Z} > (r - 2 - s)/r$ for $\lfloor r/2 \rfloor + 1 \le s \le r - 3$. Hence
  $$\sum_{k \in B} \min\!\left(N,\, \frac{1}{2\|k\alpha\|_{\mathbb R/\mathbb Z}}\right) \le 4N + 2\sum_{t=1}^{\lfloor r/2 \rfloor} \frac{r}{2t} \le 4N + r(1 + \log r).$$
  Summing over all $\le qN/r + 1$ blocks and using $(c_0 N)^{1/\mu} < r \le N$ (and $2 - 1/\mu \ge 1$ since $\mu \ge 1$), we obtain
  $$|S_N(h_1, h_2)|^2 \le N + 2\left(\frac{qN}{r} + 1\right)\bigl(4N + r(1 + \log r)\bigr) \le C_1 |h_2|\, N^{2 - 1/\mu} \log N,$$
  for an effective constant $C_1 = C_1(E, P) > 0$. Setting $\delta = \frac{1}{2\mu} > 0$ and taking square roots yields
  $$\frac{1}{N} |S_N(h_1, h_2)| \le C_2 |h_2|^{1/2} N^{-\delta} (\log N)^{1/2} \qquad (h_2 \neq 0,\ N \ge 2).$$

**Step 3: Uniform moment convergence via Fourier decay on $\mathbb T^2$.** Define the map $\gamma\colon \mathbb T^2 \to M_2 \subset S^{K-1}$ by $\gamma(\theta_1, \theta_2) = \psi(i(\Phi(\theta_1), \Phi(\theta_2)))$. Because $\Phi$, $i$, and $\psi$ are real-analytic, $\gamma \in C^\infty(\mathbb T^2, \mathbb R^K)$, and $\gamma_*(d\theta_1 d\theta_2) = \mu$. Fix $R > 0$ and an integer $j \ge 0$. For any multi-index of coordinate projections $x_{a_1} \cdots x_{a_j}$ ($a_1, \dots, a_j \in \{1, \dots, K\}$) and any $\|\eta\| \le R$, the function
$$G_{\eta}(\theta_1, \theta_2) := \gamma_{a_1}(\theta_1, \theta_2) \cdots \gamma_{a_j}(\theta_1, \theta_2)\, e^{\langle \eta, \gamma(\theta_1, \theta_2) \rangle}$$
belongs to $C^\infty(\mathbb T^2)$, and all its partial derivatives up to order $s := \lceil \mu \rceil + 3$ are bounded uniformly for $\|\eta\| \le R$ by a constant $M_{R, j}$. Repeated integration by parts on $\mathbb T^2$ therefore yields
$$|\widehat{G_\eta}(h_1, h_2)| \le C_{R, j} (1 + |h_1| + |h_2|)^{-s} \qquad \text{for all } (h_1, h_2) \in \mathbb Z^2,\ \|\eta\| \le R.$$
By uniform convergence of the Fourier series of $G_\eta$ on $\mathbb T^2$,
$$\frac{1}{N}\sum_{m=1}^N G_\eta(m\alpha, m^2\alpha) - \int_{\mathbb T^2} G_\eta\, d\theta_1 d\theta_2 = \sum_{(h_1, h_2) \neq (0, 0)} \widehat{G_\eta}(h_1, h_2) \cdot \frac{1}{N} S_N(h_1, h_2).$$
Splitting the sum into $h_2 = 0$ and $h_2 \neq 0$ and inserting the Step 2 bounds gives
$$\begin{aligned}
\left|\frac{1}{N}\sum_{m=1}^N G_\eta(m\alpha, m^2\alpha) - \int_{\mathbb T^2} G_\eta\, d\theta_1 d\theta_2\right|
&\le \frac{C_{R,j}}{2 c_0 N} \sum_{h_1 \neq 0} |h_1|^{\mu - s} + C_2 C_{R,j} N^{-\delta} (\log N)^{1/2} \sum_{(h_1, h_2) \neq (0,0)} (1 + |h_1| + |h_2|)^{1/2 - s}.
\end{aligned}$$
Since $s = \lceil \mu \rceil + 3$, both series converge (as $\mu - s \le -3$ and $1/2 - s \le -7/2$). Since $\delta = \frac{1}{2\mu} \le \frac{1}{2} < 1$, the second term dominates and the raw moment tensors $M_j^{(N)}(\eta) = \frac{1}{N}\sum_{m=1}^N x_m^{\otimes j} e^{\langle \eta, x_m \rangle}$ satisfy
$$\sup_{\|\eta\| \le R} \bigl\|M_j^{(N)}(\eta) - M_j^{(\infty)}(\eta)\bigr\| = O_{R, j}\!\left(N^{-\delta}(\log N)^{1/2}\right) \qquad (j \ge 0).$$

**Step 4: Proof of Parts 1, 2, and 3.** Since $\|x\| = 1$ on $M_2 \subset S^{K-1}$, we have $e^{-R} \le Z_N(\eta), Z_\infty(\eta) \le e^R$ for all $\|\eta\| \le R$.
- *Part 1:* For $j = 0$, $\log$ is $e^R$-Lipschitz on $[e^{-R}, e^R]$, so $|\psi_N(\eta) - \psi_\infty(\eta)| \le e^R |Z_N(\eta) - Z_\infty(\eta)| = O_R(N^{-\delta}(\log N)^{1/2})$. For every $j \ge 1$, the $j$-th cumulant tensor $\nabla^j \psi_N(\eta)$ is a fixed universal polynomial in $Z_N(\eta)^{-1}$ and $M_1^{(N)}(\eta), \dots, M_j^{(N)}(\eta)$ (obtained by differentiating $\log Z_N(\eta)$ $j$ times). Since $Z_N(\eta)^{-1} \in [e^{-R}, e^R]$ and all $M_r^{(N)}(\eta)$ are uniformly bounded on $\|\eta\| \le R$, locally Lipschitz continuity of polynomials yields $\sup_{\|\eta\| \le R} \|\nabla^j \psi_N(\eta) - \nabla^j \psi_\infty(\eta)\| = O_{R, j}(N^{-\delta}(\log N)^{1/2})$.
- *Part 2:* For any exponential family, direct substitution of the density gives the Bregman divergence identity
  $$D_{\mathrm{KL}}\bigl(p_{\eta_1}^{(N)} \,\big\|\, p_{\eta_2}^{(N)}\bigr) = \langle \eta_1 - \eta_2, \nabla \psi_N(\eta_1) \rangle - \psi_N(\eta_1) + \psi_N(\eta_2),$$
  and the exact same identity holds for $p_\eta^{(\infty)}$ with $\psi_\infty$. Subtracting the two and applying Part 1 for $j = 0, 1$ immediately yields Part 2.
- *Part 3:* For any $\eta \in \mathbb R^K$ and $v \in \mathbb R^K$,
  $$v^{\mathsf T} g^{(\infty)}(\eta) v = \operatorname{Var}_{p_\eta^{(\infty)}}\bigl(\langle v, x \rangle\bigr) = \int_{M_2} \bigl(\langle v, x \rangle - \langle v, \nabla \psi_\infty(\eta) \rangle\bigr)^2\, dp_\eta^{(\infty)}(x) \ge 0.$$
  Because $dp_\eta^{(\infty)}$ has a strictly positive continuous density on $M_2$ with respect to $\mu$ and $\operatorname{supp}(\mu) = M_2$, we have $v^{\mathsf T} g^{(\infty)}(\eta) v = 0$ if and only if $x \mapsto \langle v, x \rangle$ is constant on $M_2$, i.e., $v \in V_0^\perp$. Thus $\ker g^{(\infty)}(\eta) = V_0^\perp$ and $g^{(\infty)}(\eta)|_{V_0}$ is strictly positive definite for every $\eta$. By compactness of $B_R(V_0)$, $\lambda_0(R) := \inf_{\eta \in B_R(V_0)} \lambda_{\min}(g^{(\infty)}(\eta)|_{V_0}) > 0$. By Part 1 ($j = 2$), there exists $N_0(R)$ such that $\lambda_{\min}(g^{(N)}(\eta)|_{V_0}) \ge \frac{1}{2}\lambda_0(R) > 0$ for all $N \ge N_0(R)$ and $\eta \in B_R(V_0)$. On $B_R(V_0)$, the inverse metric $(g^{(N)}|_{V_0})^{-1}$, the Christoffel symbols of the Levi-Civita connection and Amari $\alpha$-connections (given by $\Gamma_{ijk}^{(\alpha)} = \frac{1-\alpha}{2} T_{ijk}$ in natural coordinates, with $\Gamma_{ij}^{(\alpha)k} = g^{kl}\Gamma_{ijl}^{(\alpha)}$), and the Riemannian curvature tensor are fixed rational expressions in $g^{(N)}|_{V_0}$, $\nabla g^{(N)}|_{V_0} = T^{(N)}|_{V_0}$, $\nabla^2 g^{(N)}|_{V_0} = \nabla^4 \psi_N|_{V_0}$, and $(g^{(N)}|_{V_0})^{-1}$ with denominators bounded away from $0$ uniformly on $B_R(V_0)$ for $N \ge N_0(R)$. By Part 1 for $j = 2, 3, 4$, all of these tensors converge uniformly on $B_R(V_0)$ to their continuum limits at rate $O_R(N^{-\delta}(\log N)^{1/2})$. $\square$

### Why New
This theorem equips the real Manin $R$-class orbit $\Sigma_N = \{i(mP, m^2P) : 1 \le m \le N\}$ with a canonical dualistic information-geometric structure $(B_R(V_0), g^{(N)}, \nabla^{(N, \alpha)})$ and proves **unconditional polynomial-rate $C^j$-convergence** of its entire Fisher–Rao geometry (metric, KL divergence, Amari–Chentsov tensor, and curvature) to the continuum exponential family on $M_2 = \psi(i(E^2(\mathbb R)))$. The proof fuses David–Hirata-Kohno transcendence bounds for elliptic logarithms, quantitative Weyl differencing, and smooth Fourier analysis on $\mathbb T^2$.

### Weakest Step
The exponent $\delta = \frac{1}{2\mu}$ depends on the Diophantine exponent $\mu(E, P)$ supplied by David–Hirata-Kohno (2009, Theorem 1.6); while $\mu(E, P)$ is unconditionally finite and effectively computable, its known explicit numerical value is large, making $\delta$ small in absolute terms. (On the CM curve $E\colon y^2 = x^3 - 2$, sharper CM-specific bounds for $\mu$ exist, but the theorem holds with no assumption beyond finite Diophantine type of $u/\omega_1$.)

---

## Theorem 3. Exact Information Projection and Arithmetical Completeness of Statistical Distinguishability for Real Manin Incidence Families

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of `EightManinClassTheorems/EightManinClassTheorems.md` §1 realizing a standard effective enumeration $(W_e)_{e \in \mathbb N}$ of all computably enumerable subsets of $\mathbb N$. For each $e \in \mathbb N$, define the real Manin incidence closure
$$K_e := \overline{\bigl\{s \in E(\mathbb R) : L_{(eP, s)}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\bigr\}}^{\, E(\mathbb R)} \subset E(\mathbb R).$$
Let $\mu_E$ be the unique normalized Haar probability measure on $E(\mathbb R)$, and for any closed subset $K \subset E(\mathbb R)$, let $\mathcal P(K)$ be the set of all Borel probability measures $\nu$ on $E(\mathbb R)$ with $\nu(K) = 1$ (with the convention $\inf_{\nu \in \varnothing} = +\infty$ and $-\log 0 = +\infty$). Define the **minimum Kullback–Leibler divergence** (information projection / worst-case Chernoff–Stein exponent for testing the Haar null $H_0\colon \mu_E$ against the composite alternative $H_1\colon \nu \in \mathcal P(K)$) by
$$I(K \| \mu_E) := \inf_{\nu \in \mathcal P(K)} D_{\mathrm{KL}}(\nu \| \mu_E) \in [0, +\infty].$$
Then:
1. **Exact information-projection identity:** For every closed subset $K \subset E(\mathbb R)$,
   $$I(K \| \mu_E) = -\log \mu_E(K) \in [0, +\infty].$$
   When $\mu_E(K) > 0$, the infimum is achieved uniquely by the conditional Haar measure $\nu^* = \mu_E(\cdot \mid K)$. When $\mu_E(K) = 0$, every $\nu \in \mathcal P(K)$ is mutually singular with $\mu_E$, so $I(K \| \mu_E) = +\infty$ and $H_0$ is perfectly distinguishable from $H_1$ from a single sample.
2. **Exact complexity of finite KL divergence (non-singularity):** The index set
   $$A_{\mathrm{fin}} := \bigl\{e \in \mathbb N : I(K_e \| \mu_E) < \infty\bigr\} = \bigl\{e \in \mathbb N : \mu_E(K_e) > 0\bigr\}$$
   is **$\Sigma^0_3$-complete** under computable many-one reductions.
3. **Exact complexity of zero KL divergence (indistinguishability):** The index set
   $$A_{\mathrm{zero}} := \bigl\{e \in \mathbb N : I(K_e \| \mu_E) = 0\bigr\} = \bigl\{e \in \mathbb N : K_e = E(\mathbb R)\bigr\}$$
   is **$\Pi^0_2$-complete** under computable many-one reductions.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (§1: exact real incidence readout $\{s \in E(\mathbb R) : L_{(eP, s)}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\} = \{nP : n \in W_e\}$; §6: contrast with $\Sigma^1_1$-completeness of uncountability of the closure).
- I. Csiszár, *I-divergence geometry of probability distributions and minimization problems*, Ann. Probab. **3** (1975), 146–158 (information projection and Pythagorean identity).
- R. I. Soare, *Turing Computability: Theory and Applications*, Springer (2016) ($\Pi^0_2$-completeness of $\mathrm{Inf}$ and $\Sigma^0_3$-completeness of $\mathrm{Cof}$).

### Proof

**Part 1.** If $\mu_E(K) = 0$ (including $K = \varnothing$), then any $\nu \in \mathcal P(K)$ satisfies $\nu(K) = 1$ and $\mu_E(K) = 0$, so $\nu \not\ll \mu_E$ and hence $D_{\mathrm{KL}}(\nu \| \mu_E) = +\infty$. Thus $I(K \| \mu_E) = +\infty = -\log \mu_E(K)$, and the single-sample test $\phi(x) = \mathbf 1_K(x)$ achieves both Type-I error $\mu_E(K) = 0$ and Type-II error $\nu(E(\mathbb R) \setminus K) = 0$ for every $\nu \in \mathcal P(K)$.

Now assume $\mu_E(K) > 0$, and let $\nu^* = \mu_E(\cdot \mid K) = \mu_E(K)^{-1} \mathbf 1_K \mu_E \in \mathcal P(K)$. Directly,
$$D_{\mathrm{KL}}(\nu^* \| \mu_E) = \int_K \log\bigl(\mu_E(K)^{-1}\bigr)\, d\nu^* = -\log \mu_E(K).$$
For any $\nu \in \mathcal P(K)$ with $D_{\mathrm{KL}}(\nu \| \mu_E) < \infty$, we have $\nu \ll \mu_E$ with density $f = \frac{d\nu}{d\mu_E}$ vanishing $\mu_E$-a.e. outside $K$ and satisfying $\int_K f\, d\mu_E = 1$. Hence $\nu \ll \nu^*$ with $\frac{d\nu}{d\nu^*} = \mu_E(K) f$ on $K$, and
$$D_{\mathrm{KL}}(\nu \| \mu_E) = \int_K f \log f\, d\mu_E = \int_K f \log\bigl(\mu_E(K) f\bigr)\, d\mu_E - \log \mu_E(K) = D_{\mathrm{KL}}(\nu \| \nu^*) - \log \mu_E(K).$$
By Gibbs' inequality (strict convexity of $t \mapsto t\log t - t + 1 \ge 0$, vanishing iff $t = 1$), $D_{\mathrm{KL}}(\nu \| \nu^*) \ge 0$ with equality if and only if $\nu = \nu^*$. Hence $I(K \| \mu_E) = -\log \mu_E(K)$, uniquely attained at $\nu^*$.

**Setup for Parts 2 and 3.** By `EightManinClassTheorems/EightManinClassTheorems.md` §1, the real incidence locus over $eP$ is precisely $R_e := \{nP : n \in W_e\} \subset E(\mathbb R)$, so $K_e = \overline{R_e}$. Using the real-analytic Lie group isomorphism $\Phi\colon \mathbb T = \mathbb R/\mathbb Z \xrightarrow{\sim} E(\mathbb R)$ of Theorem 2, $\Phi_*(\lambda) = \mu_E$ (where $\lambda$ is Lebesgue measure on $\mathbb T$) and $\Phi(n\alpha) = nP$, where $\alpha = u/\omega_1 \in (0, 1/2)$ is irrational. We verify that $\alpha$ is a **computable real number**: substituting $x = 2^{1/3} t^{-2}$ ($t \in (0, 1]$) in $\omega_1 = \int_{2^{1/3}}^\infty (x^3 - 2)^{-1/2}\, dx$ gives $\omega_1 = 2^{5/6}\int_0^1 (1 - t^6)^{-1/2}\, dt$, and substituting $t = 1 - v^2$ eliminates the endpoint singularity to yield the integral of an explicit smooth algebraic function on $[0, 1]$:
$$\omega_1 = 2^{5/6} \int_0^1 \frac{2\, dv}{\sqrt{\sum_{j=0}^5 (1 - v^2)^j}}, \qquad u = 2^{-1/6} \int_0^{(2^{1/3}/3)^{1/2}} \frac{dt}{\sqrt{1 - t^6}}.$$
Both integrals are computable positive real numbers, hence $\alpha = u/\omega_1$ is computable. Because $\alpha$ is irrational, $n\alpha \bmod 1$ is irrational for every $n \ge 1$ and never hits any rational endpoint in $\mathbb Q/\mathbb Z$; consequently, for any finite union $\mathcal F_m$ of closed rational intervals in $\mathbb T$, membership $n\alpha \bmod 1 \in \mathcal F_m$ is uniformly computable in $(n, m)$ (including $n = 0$, where $0 \in \mathcal F_m$ is directly decidable).

**Part 2 ($\Sigma^0_3$-completeness of $A_{\mathrm{fin}}$).**
- *$\Sigma^0_3$ upper bound:* Let $(\mathcal F_m)_{m \in \mathbb N}$ be an effective enumeration of all finite unions of closed rational intervals in $\mathbb T$, so $\lambda(\mathcal F_m) \in \mathbb Q \cap [0, 1]$ is computable from $m$. By compactness of $\widetilde K_e := \Phi^{-1}(K_e)$ and outer regularity of Lebesgue measure,
  $$\mu_E(K_e) = \lambda(\widetilde K_e) = \inf\bigl\{\lambda(\mathcal F_m) : \widetilde K_e \subseteq \mathcal F_m\bigr\}.$$
  Indeed, $\widetilde K_e \subseteq \mathcal F_m$ implies $\lambda(\widetilde K_e) \le \lambda(\mathcal F_m)$, while for any $\varepsilon > 0$ an open cover $V \supset \widetilde K_e$ with $\lambda(V) < \lambda(\widetilde K_e) + \varepsilon$ contains a finite union $\mathcal F_m \supset \widetilde K_e$ of closed rational intervals (by compactness). Since $\mathcal F_m$ is closed and $\widetilde K_e = \overline{\{n\alpha \bmod 1 : n \in W_e\}}$, we have
  $$\widetilde K_e \subseteq \mathcal F_m \iff \forall n \in \mathbb N\ \forall s \in \mathbb N\ \bigl(n \in W_{e, s} \implies n\alpha \bmod 1 \in \mathcal F_m\bigr),$$
  where $(W_{e, s})_{s \in \mathbb N}$ is the effective stage enumeration of $W_e$. Therefore,
  $$\begin{aligned}
  \mu_E(K_e) > 0
  &\iff \exists k \ge 1\ \forall m \in \mathbb N\ \Bigl(\widetilde K_e \subseteq \mathcal F_m \implies \lambda(\mathcal F_m) \ge \frac{1}{k}\Bigr) \\
  &\iff \exists k \ge 1\ \forall m \in \mathbb N\ \exists \langle n, s \rangle \in \mathbb N\ \Bigl(\lambda(\mathcal F_m) \ge \frac{1}{k} \;\lor\; \bigl(n \in W_{e, s} \land n\alpha \bmod 1 \notin \mathcal F_m\bigr)\Bigr).
  \end{aligned}$$
  Because the matrix is computable, $A_{\mathrm{fin}} \in \Sigma^0_3$.

- *$\Sigma^0_3$ lower bound:* We reduce from the $\Sigma^0_3$-complete set $\mathrm{Cof} = \{i \in \mathbb N : W_i \text{ is cofinite}\}$. Work on the upper open arc $E^+(\mathbb R) = \{(x, \sqrt{x^3 - 2}) : x > 2^{1/3}\}$, and fix the pairwise disjoint open rational intervals $J_M = (2 + 2^{-M-1}, 2 + 2^{-M}) \subset (2, 3)$ for $M \ge 0$, together with a computable dense sequence $(q_{M, k})_{k \ge 1}$ of rationals in $J_M$. For each $M \ge 0$ and $k \ge 1$, search for the least $n = n(M, k) \ge 1$ such that $y(nP) > 0$, $x(nP) \in J_M$, and $|x(nP) - q_{M, k}| < 2^{-k}$. Since $\{nP : n \ge 1\}$ is dense in $E(\mathbb R)$ and $(x(nP), y(nP)) \in \mathbb Q^2$ is computable by rational elliptic addition, this search always terminates and $(M, k) \mapsto n(M, k)$ is total computable.

  Given $i \in \mathbb N$, define $L_M(s)$ to be the largest integer $L \ge 0$ such that $\{M, M+1, \dots, M + L - 1\} \subseteq W_{i, s}$. Enumerate a c.e. set $W_{g(i)}$ (with $g$ total computable by the $s$-$m$-$n$ theorem) as follows: at stage $s \ge 1$, for every $M \in \{0, \dots, s\}$ and every $k \in \{1, \dots, L_M(s)\}$, enumerate $n(M, k)$ into $W_{g(i)}$.
  - If $i \in \mathrm{Cof}$, choose $M_0 \ge 0$ such that $\{x \in \mathbb N : x \ge M_0\} \subseteq W_i$. Then $L_{M_0}(s) \to \infty$ as $s \to \infty$, so $n(M_0, k) \in W_{g(i)}$ for every $k \ge 1$. Since $|x(n(M_0, k)P) - q_{M_0, k}| < 2^{-k}$ and $(q_{M_0, k})_{k \ge 1}$ is dense in $J_{M_0}$, the closure $K_{g(i)}$ contains the entire arc $\{(x, \sqrt{x^3 - 2}) : x \in \overline{J_{M_0}}\}$, which has strictly positive Haar measure $\mu_E(K_{g(i)}) > 0$.
  - If $i \notin \mathrm{Cof}$, then for every $M \ge 0$ there is a least $x_M \ge M$ with $x_M \notin W_i$, so $L_M(s) \le x_M - M$ for all $s \ge 0$. Thus $R_{g(i)}$ contains at most $x_M - M$ points with $x$-coordinate in $J_M$. For every $M_1 \ge 1$, the set $R_{g(i)} \cap \{(x, y) \in E^+(\mathbb R) : x > 2 + 2^{-M_1}\}$ is a finite union of finite sets, hence finite. Therefore the only possible accumulation point of $R_{g(i)}$ outside $R_{g(i)}$ itself is $(2, \sqrt{6})$, so $K_{g(i)} \subseteq R_{g(i)} \cup \{(2, \sqrt{6})\}$ is countable, giving $\mu_E(K_{g(i)}) = 0$.

  Hence $i \in \mathrm{Cof} \iff g(i) \in A_{\mathrm{fin}}$, proving $\Sigma^0_3$-completeness of $A_{\mathrm{fin}}$.

**Part 3 ($\Pi^0_2$-completeness of $A_{\mathrm{zero}}$).** Since $K_e$ is closed and $\mu_E$ gives strictly positive measure to every nonempty open subset of $E(\mathbb R)$, we have $I(K_e \| \mu_E) = 0 \iff \mu_E(K_e) = 1 \iff K_e = E(\mathbb R)$.
- *$\Pi^0_2$ upper bound:* Let $(U_k)_{k \in \mathbb N}$ be an effective enumeration of all basic open arcs $\{(x, \pm\sqrt{x^3 - 2}) : a < x < b\}$ with $a, b \in \mathbb Q$, $2^{1/3} < a < b$ (tested computably via $a > 0 \land a^3 > 2 \land b > a$). Since $\bigcup_k U_k$ is dense in $E(\mathbb R)$,
  $$K_e = E(\mathbb R) \iff \forall k \in \mathbb N\ \exists \langle n, s \rangle \in \mathbb N\ \bigl(n \in W_{e, s} \land nP \in U_k\bigr).$$
  The matrix is computable, so $A_{\mathrm{zero}} \in \Pi^0_2$.
- *$\Pi^0_2$ lower bound:* Reduce from the $\Pi^0_2$-complete set $\mathrm{Inf} = \{i \in \mathbb N : W_i \text{ is infinite}\}$. Define $W_{h(i)}$ by enumerating $k$ whenever a $k$-th distinct element enters $W_i$. If $i \in \mathrm{Inf}$, then $W_{h(i)} = \mathbb Z_{\ge 1}$, so $R_{h(i)} = \{kP : k \ge 1\}$ is dense in $E(\mathbb R)$ and $K_{h(i)} = E(\mathbb R)$. If $i \notin \mathrm{Inf}$, then $W_{h(i)}$ is finite, so $K_{h(i)} = R_{h(i)}$ is finite and strictly smaller than $E(\mathbb R)$. Thus $i \in \mathrm{Inf} \iff h(i) \in A_{\mathrm{zero}}$, proving $\Pi^0_2$-completeness. $\square$

### Why New
In `EightManinClassTheorems/EightManinClassTheorems.md` §6, testing **uncountability** of the real Manin incidence closure is shown to be $\Sigma^1_1$-complete (first level of the analytical hierarchy). Theorem 3 establishes a sharp **three-tier statistical-complexity hierarchy** for the exact same geometric family $(K_e)_{e \in \mathbb N}$:
- Statistical indistinguishability ($\inf_{\nu \in \mathcal P(K_e)} D_{\mathrm{KL}}(\nu \| \mu_E) = 0 \iff K_e = E(\mathbb R)$): **$\Pi^0_2$-complete**;
- Finite Stein exponent / non-singularity ($\inf_{\nu \in \mathcal P(K_e)} D_{\mathrm{KL}}(\nu \| \mu_E) < \infty \iff \mu_E(K_e) > 0$): **$\Sigma^0_3$-complete**;
- Uncountability ($|K_e| > \aleph_0$): **$\Sigma^1_1$-complete**.

### Weakest Step
The $\Sigma^0_3$ upper bound in Part 2 relies on the computability of $\alpha = u/\omega_1$ (verified explicitly via the change of variables $x = 2^{1/3} t^{-2}$, $t = 1 - v^2$) and the irrationality of $n\alpha \bmod 1$ for $n \ge 1$ so that membership in closed rational intervals of $\mathbb T$ is decidable without endpoint ambiguity. If one replaced $E(\mathbb R)$ by a real abelian variety with a torsion generator or a non-computable real parameter, the endpoint decidability step would require modification.

---

## Candidates Examined and Killed

| Candidate Idea | Verdict | Reason Killed |
|---|---|---|
| **Claiming the mod-$p$ Manin $R$-class ideal $I_{\mathcal L_p}$ is a *prime* toric ideal, or vanishes for $\ell \in \{3, 5\}$** | **Killed** | $\mathbb Z^\ell / \mathcal L_p \cong \mathbb Z \times \mathbb F_\ell^2$ has $\ell$-torsion, so $\mathcal L_p$ is *not* saturated and $I_{\mathcal L_p}$ is a non-prime lattice ideal (containing the reducible binomial $p_1^\ell - p_0^\ell$). Moreover, $p_1^2 p_{-2} - p_{-1}^2 p_2 \in I_{\mathcal L_p}$ is a nontrivial cubic binomial for *every* odd prime $\ell \ge 3$ (reducing to $p_1^3 - p_2^3$ at $\ell = 3$ and $p_1^2 p_3 - p_4^2 p_2$ at $\ell = 5$). Only *squarefree* cubic binomials require $\ell \ge 7$. |
| **Claiming $I_{\mathcal L_p}$ is generated *entirely* in degree $3$ (bounded maximum Markov basis degree)** | **Killed** | Already at $\ell = 5$, checking all multisets of size $3$ in $\mathbb F_5$ with sum $0$ shows that $\{0, 0, 0\}$ is the *unique* such multiset with sum of squares $0 \pmod 5$; hence $p_0^3$ has no degree-$3$ neighbor in $I_{\mathcal L_5}$, whereas $p_0^4 - p_1 p_2 p_3 p_4 \in I_{\mathcal L_5}$ is a minimal generator of degree $4$ (since $1+2+3+4 = 10 \equiv 0$ and $1+4+9+16 = 30 \equiv 0 \pmod 5$). Thus degree-$3$ moves do not generate $I_{\mathcal L_p}$ in general. |
| **Proving Fisher–Rao convergence via 2D Koksma–Hlawka + Erdős–Turán–Koksma discrepancy** | **Killed (bypassed)** | The 2D Erdős–Turán–Koksma inequality introduces extra $(\log N)^2$ losses and requires estimating the Hardy–Krause total variation of $\exp(\langle \eta, \gamma(\theta_1, \theta_2) \rangle)$ on $[0, 1]^2$. Direct Fourier expansion on $\mathbb T^2$ using $C^\infty$ regularity of $\gamma$ and Weyl differencing is strictly cleaner, self-contained, and yields the sharper rate $O_R(N^{-1/(2\mu)}(\log N)^{1/2})$ for all derivatives $\nabla^j \psi_N$. |
| **Claiming $g^{(\infty)}(\eta)$ is strictly positive definite on the full ambient space $\mathbb R^K$** | **Killed** | The projection-matrix image $\psi(\mathbb P^M(\mathbb R)) \subset \operatorname{Sym}_{M+1}(\mathbb R)$ satisfies the affine relation $\operatorname{tr}(X) = 1$, so $I_{M+1} \in \ker g^{(\infty)}(\eta)$ always. Strict positive definiteness holds precisely on the direction space $V_0 = \operatorname{aff}(M_2) - \operatorname{aff}(M_2)$ (with $\ker g^{(\infty)}(\eta) = V_0^\perp$ identically). |
| **Using Wasserstein distance $W_1(\mathcal P(K_e), \mu_E)$ instead of KL divergence in Theorem 3** | **Killed** | Because $E(\mathbb R)$ is compact, $W_1(\nu, \mu_E)$ is always finite, and $\inf_{\nu \in \mathcal P(K_e)} W_1(\nu, \mu_E) = 0 \iff K_e = E(\mathbb R)$ (only $\Pi^0_2$-complete). It completely misses the $\Sigma^0_3$-complete singularity phase transition $\mu_E(K_e) > 0 \iff \inf D_{\mathrm{KL}} < \infty$. |

# Harmonic Analysis, Discrete Fourier Restriction, Rajchman Measures, and Ergodic Multipliers on Manin $R$-Equivalence Traces

---

## Overview and Geometric Setup

Let $Y/\mathbb{Q}$ be the fixed smooth projective, geometrically simply connected, canonically polarized variety with rational anchor $a \in Y(\mathbb{Q})$, elliptic curve $E \colon y^2 = x^3 - 2$ with infinite-order rational point $P = (3,5) \in E(\mathbb{Q})$, and closed embedding $i \colon E^2 \hookrightarrow Y$ over $\mathbb{Q}$ constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix). For any extension $K/\mathbb{Q}$, writing $U_K := [a]_{R, Y(K)}$ for the Manin $R$-equivalence class of $a$, the trace on the marked slice $i(E^2)$ is
$$i^{-1}(U_K) = \bigl\{(mP, m^2 P) : m \in \mathbb{Z}\bigr\} \subset E^2(K).$$
Three structural readouts of this same geometry—its good-reduction bounded-degree trace over $\mathbb{F}_p$ (§8), the real incidence closures of the smooth proper family $L \subset Y^N \times E^2$ (§1, §6), and the real Archimedean orbit $\{(mP, m^2 P)\}_{m \in \mathbb{Z}} \subset E^2(\mathbb{R})$—naturally generate central problems in **discrete and continuous harmonic analysis**:

1. **Theorem 1** establishes the exact flat Gauss-sum Fourier spectrum and the **exact sharp $L^2 \to L^4$ Fourier extension / $L^{4/3} \to L^2$ Fourier restriction theorem** (with exact finite-prime constant $(2 - 1/\ell)^{1/4}$, complete classification of extremizers, and sharp asymptotic constant $2^{1/4}$) on the mod-$p$ Manin $R$-class trace $S_p \subset \langle P_p \rangle^2$ for all good primes of odd prime order $N_p = \ell$.
2. **Theorem 2** establishes a complete harmonic-analytic dichotomy between **sets of uniqueness ($U$-sets)**, **sets of multiplicity ($M$-sets)**, and **supports of Rajchman measures ($M_0$-sets)** for the real Manin incidence closures $K_e = \overline{\{nP : n \in W_e\}} \subset E(\mathbb{R}) \cong \mathbb{T}$, including explicit measure-zero uncountable realizations of both $U$ and $M_0$, exact $\Sigma^0_3$-completeness of positive Haar measure, and $\Sigma^0_3$-hardness of $\mathcal{I}_{M_0}$ and $\mathcal{I}_M$ ($\Pi^0_3$-hardness of $\mathcal{I}_U$).
3. **Theorem 3** analyzes the empirical Manin $R$-orbit convolution operators $T_N f = \nu_N * f$ on $E^2(\mathbb{R}) \cong \mathbb{T}^2$, proving the sharp functional-analytic trichotomy: **strong convergence** $T_N \to P_0$ on $L^p$ ($1 \le p < \infty$) and $C(E^2(\mathbb{R}))$, **maximal failure of operator-norm convergence** $\|T_N - P_0\|_{L^2 \to L^2} = 1$ for every $N \ge 1$, and **unconditional power-saving operator-norm decay** $\|T_N - P_0\|_{H^s \to L^2} \ll_s N^{-\frac{s}{\kappa(2s+1)}} (\log N)^{1/2}$ on every Sobolev space $H^s(E^2(\mathbb{R}))$ ($s > 0$) via David–Hirata-Kohno lower bounds for linear forms in elliptic logarithms.

---

## Theorem 1: Exact Flat Gauss-Sum Spectrum and Sharp $L^2 \to L^4$ Fourier Extension / $L^{4/3} \to L^2$ Restriction on Mod-$p$ Manin $R$-Class Traces

### Statement

Let $Y/\mathbb{Q}$, $a \in Y(\mathbb{Q})$, $i \colon E^2 \hookrightarrow Y$, and the polarization $A = \mathcal{O}_{\mathbb{P}^m}(1) \boxtimes \mathcal{O}_D(b)$ ($b \ge 3$) be as in `EightManinClassTheorems/EightManinClassTheorems.md` §8, and let $M \in \mathbb{Z}_{\ge 1}$ be the product of the finitely many bad primes excluded when spreading out the smooth projective model and graph-fibre data over $\mathbb{Z}[1/M]$. For each good prime $p \nmid M$, let $P_p \in E(\mathbb{F}_p)$ be the reduction of $P = (3,5)$, let $N_p := \operatorname{ord}_{E(\mathbb{F}_p)}(P_p)$, and let
$$S_p := i^{-1}\!\left(U_a^{\le 2}(\mathbb{F}_p)\right) = \bigl\{(n P_p, n^2 P_p) : n \in \mathbb{Z}\bigr\} \subset \langle P_p \rangle^2$$
be the trace of the bounded-degree Manin $R$-class of $a$ over $\mathbb{F}_p$.

Suppose $p \nmid M$ is a good prime whose order $N_p = \ell$ is an **odd prime**. Identify $\langle P_p \rangle^2 \cong \mathbb{F}_\ell^2$ via $(a P_p, b P_p) \leftrightarrow (a, b)$, under which $S_p = \{(n, n^2) : n \in \mathbb{F}_\ell\}$. Equip $S_p$ with the normalized surface probability measure $\sigma_p := \frac{1}{\ell}\sum_{x \in S_p} \delta_x$ and $\mathbb{F}_\ell^2$ with counting measure. Define the Fourier transform of $\sigma_p$, the Fourier extension operator $\mathcal{E}_p \colon L^2(S_p, \sigma_p) \to L^4(\mathbb{F}_\ell^2)$, and the Fourier transform of $g \colon \mathbb{F}_\ell^2 \to \mathbb{C}$ by
$$\widehat{\sigma_p}(\xi) := \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} e^{-2\pi i (\xi_1 n + \xi_2 n^2)/\ell}, \qquad (\mathcal{E}_p f)(x) := (f \sigma_p)^\vee(x) = \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} f(n, n^2) \, e^{2\pi i (x_1 n + x_2 n^2)/\ell},$$
$$\widehat{g}(\xi) := \sum_{x \in \mathbb{F}_\ell^2} g(x) \, e^{-2\pi i (x_1 \xi_1 + x_2 \xi_2)/\ell} \qquad (\xi = (\xi_1, \xi_2), \; x = (x_1, x_2) \in \mathbb{F}_\ell^2).$$

Then:
1. **(Abundance of odd prime orders.)** There exists an effective constant $\ell_0 = \ell_0(Y, E, P, M)$ such that every odd prime $\ell \ge \ell_0$ occurs as $N_p = \ell$ for at least one good prime $p \nmid M$. In particular, infinitely many good primes $p \nmid M$ have odd prime order $N_p$.
2. **(Exact flat Gauss-sum Fourier spectrum.)** For every $\xi = (\xi_1, \xi_2) \in \mathbb{F}_\ell^2$,
   $$|\widehat{\sigma_p}(\xi_1, \xi_2)| = \begin{cases} 1 & \text{if } (\xi_1, \xi_2) = (0, 0), \\ 0 & \text{if } \xi_2 = 0 \text{ and } \xi_1 \neq 0, \\ \ell^{-1/2} & \text{if } \xi_2 \neq 0. \end{cases}$$
3. **(Exact algebraic $L^4$ identity and sharp $L^2 \to L^4$ extension.)** For every $f \colon S_p \to \mathbb{C}$,
   $$\|\mathcal{E}_p f\|_{L^4(\mathbb{F}_\ell^2)}^4 = 2 \|f\|_{L^2(S_p, \sigma_p)}^4 - \frac{1}{\ell} \|f\|_{L^4(S_p, \sigma_p)}^4.$$
   Consequently, the exact operator norm of $\mathcal{E}_p \colon L^2(S_p, \sigma_p) \to L^4(\mathbb{F}_\ell^2)$ is
   $$\|\mathcal{E}_p\|_{L^2(S_p, \sigma_p) \to L^4(\mathbb{F}_\ell^2)} = \left(2 - \frac{1}{\ell}\right)^{1/4},$$
   and a nonzero function $f \in L^2(S_p, \sigma_p)$ attains equality if and only if $|f|$ is constant on $S_p$ (independently of the phases of $f$).
4. **(Sharp dual $L^{4/3} \to L^2$ restriction and uniform constant.)** For every $g \colon \mathbb{F}_\ell^2 \to \mathbb{C}$,
   $$\bigl\|\widehat{g}\big|_{S_p}\bigr\|_{L^2(S_p, \sigma_p)} \le \left(2 - \frac{1}{\ell}\right)^{1/4} \|g\|_{L^{4/3}(\mathbb{F}_\ell^2)},$$
   with equality attained for $g(x) := |\sigma_p^\vee(x)|^2 \sigma_p^\vee(x)$. Taking the supremum over all good primes $p \nmid M$ of odd prime order yields the exact $p$-independent sharp constant
   $$\sup_{\substack{p \nmid M \\ N_p \text{ odd prime}}} \|\mathcal{E}_p\|_{L^2(S_p, \sigma_p) \to L^4(\mathbb{F}_{N_p}^2)} = \sup_{\substack{p \nmid M \\ N_p \text{ odd prime}}} \|\mathcal{E}_p^*\|_{L^{4/3}(\mathbb{F}_{N_p}^2) \to L^2(S_p, \sigma_p)} = 2^{1/4}.$$

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §8 ("Every sufficiently large finite cyclic ring in good reductions"): good-reduction spreading out over $\mathbb{Z}[1/M]$, exact identification of the bounded-degree Manin $R$-class trace $S_p = \{(n P_p, n^2 P_p)\}$, and application of Silverman's primitive divisor theorem.
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30** (1988), Proposition 10 (primitive prime divisors of denominators of $x(mP)$ on minimal Weierstrass models).
- G. Mockenhaupt and T. Tao, *Restriction and Kakeya phenomena for finite fields*, Duke Math. J. **121** (2004), 35–74 (finite-field Stein–Tomas / paraboloid Fourier restriction framework).

### Proof

**(1) Abundance of odd prime orders.**
Fix a global minimal Weierstrass model of $E \colon y^2 = x^3 - 2$ over $\mathbb{Z}$ (the equation $y^2 = x^3 - 2$ is already minimal at all primes, with discriminant $\Delta = -1728 \cdot 4 \cdot (-2)^2 / \dots$, specifically $\Delta = -16(4 \cdot 0^3 + 27(-2)^2) = -1728 = -2^6 \cdot 3^3$). Write $x(mP) = A_m / D_m^2$ in lowest terms with $D_m \in \mathbb{Z}_{\ge 1}$. By Silverman's primitive divisor theorem (Silverman 1988, Proposition 10), there exists an effective constant $m_0 = m_0(E, P)$ such that for every integer $m \ge m_0$, $D_m$ admits a primitive prime divisor $p$: that is, $p \mid D_m$ and $p \nmid D_j$ for all $1 \le j < m$.

Each prime $q \mid M$ can be a primitive divisor of $D_m$ for at most one index $m \ge 1$ (namely the least index $m$ with $q \mid D_m$). Since $M$ has only finitely many prime factors, there exists $\ell_0 \ge m_0$ such that for every odd prime $\ell \ge \ell_0$, any primitive prime divisor $p$ of $D_\ell$ satisfies $p \nmid M$. Because $p$ is a prime of good reduction for $E$, divisibility $p \mid D_j$ is equivalent to $j P_p = O$ in $E(\mathbb{F}_p)$. Primitivity of $p$ at $\ell$ therefore means $\ell P_p = O$ and $j P_p \neq O$ for all $1 \le j < \ell$, i.e., $N_p = \ell$. This proves (1).

**(2) Exact flat Gauss-sum Fourier spectrum.**
Write $\psi(t) := e^{2\pi i t / \ell}$ for $t \in \mathbb{F}_\ell$.
- If $(\xi_1, \xi_2) = (0, 0)$, then $\widehat{\sigma_p}(0, 0) = \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} 1 = 1$.
- If $\xi_2 = 0$ and $\xi_1 \neq 0$, then $\widehat{\sigma_p}(\xi_1, 0) = \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} \psi(-\xi_1 n) = 0$ by character orthogonality on $\mathbb{F}_\ell$.
- If $\xi_2 \neq 0$, since $\ell$ is odd, $2\xi_2 \in \mathbb{F}_\ell^\times$. Completing the square in $\mathbb{F}_\ell$ gives
  $$\xi_1 n + \xi_2 n^2 = \xi_2 \bigl(n + (2\xi_2)^{-1}\xi_1\bigr)^2 - (4\xi_2)^{-1}\xi_1^2.$$
  Substituting $m = n + (2\xi_2)^{-1}\xi_1$, which permutes $\mathbb{F}_\ell$, we obtain
  $$\widehat{\sigma_p}(\xi_1, \xi_2) = \frac{1}{\ell} \psi\bigl((4\xi_2)^{-1}\xi_1^2\bigr) \, G(-\xi_2), \qquad G(a) := \sum_{m \in \mathbb{F}_\ell} \psi(a m^2) \quad (a \in \mathbb{F}_\ell^\times).$$
  To evaluate $|G(a)|$ for $a \in \mathbb{F}_\ell^\times$, expand the squared modulus:
  $$|G(a)|^2 = \sum_{m, k \in \mathbb{F}_\ell} \psi\bigl(a(m^2 - k^2)\bigr) = \sum_{u, v \in \mathbb{F}_\ell} \psi(a u v),$$
  where the change of variables $(m, k) \mapsto (u, v) = (m + k, m - k)$ is a bijection on $\mathbb{F}_\ell^2$ because $2$ is invertible in $\mathbb{F}_\ell$. For fixed $u \in \mathbb{F}_\ell$, the inner sum $\sum_{v \in \mathbb{F}_\ell} \psi(a u v)$ equals $\ell$ if $u = 0$ and $0$ if $u \neq 0$ (since $a \neq 0$). Hence $|G(a)|^2 = \ell$, so $|G(-\xi_2)| = \ell^{1/2}$ and $|\widehat{\sigma_p}(\xi_1, \xi_2)| = \ell^{-1} \cdot \ell^{1/2} = \ell^{-1/2}$.

**(3) Exact algebraic $L^4$ identity and sharp $L^2 \to L^4$ extension.**
Write $f(n) := f(n, n^2)$ for $n \in \mathbb{F}_\ell$. Expanding $|(\mathcal{E}_p f)(x)|^4 = |(\mathcal{E}_p f)(x)|^2 \cdot |(\mathcal{E}_p f)(x)|^2$ and summing over $x = (x_1, x_2) \in \mathbb{F}_\ell^2$ gives
$$\|\mathcal{E}_p f\|_{L^4(\mathbb{F}_\ell^2)}^4 = \frac{1}{\ell^4} \sum_{n_1, n_2, n_3, n_4 \in \mathbb{F}_\ell} f(n_1) f(n_2) \overline{f(n_3) f(n_4)} \sum_{x_1, x_2 \in \mathbb{F}_\ell} \psi\!\left(x_1(n_1 + n_2 - n_3 - n_4) + x_2(n_1^2 + n_2^2 - n_3^2 - n_4^2)\right).$$
By character orthogonality on $\mathbb{F}_\ell^2$, the inner sum over $(x_1, x_2)$ equals $\ell^2$ if
$$n_1 + n_2 = n_3 + n_4 \qquad \text{and} \qquad n_1^2 + n_2^2 = n_3^2 + n_4^2 \qquad \text{in } \mathbb{F}_\ell, \tag{$\star$}$$
and $0$ otherwise. We solve $(\star)$ in the field $\mathbb{F}_\ell$: squaring the first equation and subtracting the second yields $2 n_1 n_2 = 2 n_3 n_4$. Since $\ell$ is odd, $n_1 n_2 = n_3 n_4$. Thus the monic quadratic polynomials
$$(T - n_1)(T - n_2) = T^2 - (n_1 + n_2)T + n_1 n_2 = T^2 - (n_3 + n_4)T + n_3 n_4 = (T - n_3)(T - n_4)$$
coincide in $\mathbb{F}_\ell[T]$. Because $\mathbb{F}_\ell[T]$ is a unique factorization domain, the unordered pairs $\{n_1, n_2\}$ and $\{n_3, n_4\}$ are equal. Hence the solution set of $(\star)$ is the union of the two loci
$$\mathcal{D}_1 = \{(n_1, n_2, n_1, n_2) : n_1, n_2 \in \mathbb{F}_\ell\}, \qquad \mathcal{D}_2 = \{(n_1, n_2, n_2, n_1) : n_1, n_2 \in \mathbb{F}_\ell\},$$
whose intersection is the diagonal $\mathcal{D}_1 \cap \mathcal{D}_2 = \{(n, n, n, n) : n \in \mathbb{F}_\ell\}$. By inclusion–exclusion,
$$\sum_{(n_1, n_2, n_3, n_4) \text{ solves } (\star)} f(n_1) f(n_2) \overline{f(n_3) f(n_4)} = 2 \sum_{n_1, n_2 \in \mathbb{F}_\ell} |f(n_1)|^2 |f(n_2)|^2 - \sum_{n \in \mathbb{F}_\ell} |f(n)|^4 = 2 \left(\sum_{n \in \mathbb{F}_\ell} |f(n)|^2\right)^2 - \sum_{n \in \mathbb{F}_\ell} |f(n)|^4.$$
Multiplying by $\ell^2 / \ell^4 = \ell^{-2}$ gives the exact identity
$$\|\mathcal{E}_p f\|_{L^4(\mathbb{F}_\ell^2)}^4 = 2 \left(\frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} |f(n)|^2\right)^2 - \frac{1}{\ell} \left(\frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} |f(n)|^4\right) = 2 \|f\|_{L^2(S_p, \sigma_p)}^4 - \frac{1}{\ell} \|f\|_{L^4(S_p, \sigma_p)}^4.$$

Since $\sigma_p$ is a probability measure on $S_p$, the Cauchy–Schwarz inequality gives
$$\|f\|_{L^2(S_p, \sigma_p)}^2 = \int_{S_p} |f|^2 \cdot 1 \, d\sigma_p \le \left(\int_{S_p} |f|^4 \, d\sigma_p\right)^{1/2} \left(\int_{S_p} 1 \, d\sigma_p\right)^{1/2} = \|f\|_{L^4(S_p, \sigma_p)}^2,$$
with equality if and only if $|f|^2$ is constant on $S_p$ (i.e., $|f|$ is constant on $S_p$). Squaring gives $\|f\|_{L^4(S_p, \sigma_p)}^4 \ge \|f\|_{L^2(S_p, \sigma_p)}^4$, and substituting into the exact identity yields
$$\|\mathcal{E}_p f\|_{L^4(\mathbb{F}_\ell^2)}^4 \le \left(2 - \frac{1}{\ell}\right) \|f\|_{L^2(S_p, \sigma_p)}^4,$$
with equality for nonzero $f$ if and only if $|f|$ is constant on $S_p$. Taking fourth roots proves (3).

**(4) Sharp dual $L^{4/3} \to L^2$ restriction and uniform constant.**
Equip $\mathbb{F}_\ell^2$ and $(S_p, \sigma_p)$ with the inner products $\langle g, h \rangle_{\mathbb{F}_\ell^2} = \sum_{x \in \mathbb{F}_\ell^2} g(x) \overline{h(x)}$ and $\langle f_1, f_2 \rangle_{L^2(\sigma_p)} = \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} f_1(n, n^2) \overline{f_2(n, n^2)}$. For any $f \in L^2(S_p, \sigma_p)$ and $g \in L^{4/3}(\mathbb{F}_\ell^2)$,
$$\langle \mathcal{E}_p f, g \rangle_{\mathbb{F}_\ell^2} = \frac{1}{\ell} \sum_{n \in \mathbb{F}_\ell} f(n, n^2) \overline{\sum_{x \in \mathbb{F}_\ell^2} g(x) \, e^{-2\pi i (x_1 n + x_2 n^2)/\ell}} = \bigl\langle f, \, \widehat{g}\big|_{S_p} \bigr\rangle_{L^2(\sigma_p)}.$$
Thus the adjoint $\mathcal{E}_p^* \colon L^{4/3}(\mathbb{F}_\ell^2) \to L^2(S_p, \sigma_p)$ is precisely the Fourier restriction operator $g \mapsto \widehat{g}|_{S_p}$. By exact Banach-space duality $(L^{4/3})^* = L^4$ and $(L^2)^* = L^2$,
$$\|\mathcal{E}_p^*\|_{L^{4/3}(\mathbb{F}_\ell^2) \to L^2(S_p, \sigma_p)} = \|\mathcal{E}_p\|_{L^2(S_p, \sigma_p) \to L^4(\mathbb{F}_\ell^2)} = \left(2 - \frac{1}{\ell}\right)^{1/4}.$$
For $g(x) := |\sigma_p^\vee(x)|^2 \sigma_p^\vee(x)$ (corresponding to the extremizer $f \equiv 1$ of $\mathcal{E}_p$), we have $\|g\|_{L^{4/3}(\mathbb{F}_\ell^2)} = \|\sigma_p^\vee\|_{L^4(\mathbb{F}_\ell^2)}^3 = (2 - 1/\ell)^{3/4}$ and
$$\bigl\|\widehat{g}\big|_{S_p}\bigr\|_{L^2(\sigma_p)} \ge \frac{\bigl|\langle 1, \mathcal{E}_p^* g \rangle_{L^2(\sigma_p)}\bigr|}{\|1\|_{L^2(\sigma_p)}} = \langle \sigma_p^\vee, g \rangle_{\mathbb{F}_\ell^2} = \|\sigma_p^\vee\|_{L^4(\mathbb{F}_\ell^2)}^4 = 2 - \frac{1}{\ell} = \left(2 - \frac{1}{\ell}\right)^{1/4} \|g\|_{L^{4/3}(\mathbb{F}_\ell^2)},$$
so equality is attained. Finally, by (1), the odd primes $\ell = N_p$ realized by good primes $p \nmid M$ are unbounded, so $\sup_{\ell} (2 - 1/\ell)^{1/4} = 2^{1/4}$. $\square$

### Why New

While finite-field Fourier restriction on the parabola $\mathbb{P}_\ell \subset \mathbb{F}_\ell^2$ is a classical model case in discrete harmonic analysis (Mockenhaupt–Tao 2004), its realization here as the **exact mod-$p$ trace of a single bounded-degree Manin $R$-equivalence class** on a fixed smooth projective variety $Y/\mathbb{Q}$ is new, and the proof gives more than the asymptotic Stein–Tomas bound: it establishes the **exact finite-prime algebraic identity** $\|\mathcal{E}_p f\|_{L^4}^4 = 2\|f\|_{L^2}^4 - \ell^{-1}\|f\|_{L^4}^4$, the exact sharp operator norm $(2 - 1/\ell)^{1/4}$, the complete phase-independent classification of extremizers, and the arithmetic realization of an infinite sequence of odd prime moduli via Silverman's primitive divisor theorem. As shown in the "Candidates Examined and Killed" table below, primality of $N_p = \ell$ is genuinely sharp: the $L^2 \to L^4$ norm blows up along composite orders $N_p = 3^k$.

### Weakest Step

Part (1) relies on Silverman's primitive divisor theorem (1988, Proposition 10) to guarantee that every sufficiently large odd prime $\ell$ occurs as $N_p = \ell$ for a good prime $p \nmid M$; all harmonic-analytic steps (2)–(4) are completely elementary and self-contained.

---

## Theorem 2: Harmonic-Analytic Dichotomy ($U$-Sets vs. $M$-Sets vs. Rajchman $M_0$-Sets) and Exact Complexity for Real Manin Incidence Closures

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of `EightManinClassTheorems/EightManinClassTheorems.md` §1 and §6, realizing a standard effective enumeration $(W_e)_{e \ge 0}$ of all computably enumerable subsets of $\mathbb{N}$ via
$$L_{eP, nP}(\mathbb{R}) \cap [a^N]_{R, Y^N(\mathbb{R})} \neq \varnothing \quad \Longleftrightarrow \quad n \in W_e \qquad (e, n \in \mathbb{N}),$$
with no other real second-parameter hits on the fibre over $eP$. For each $e \in \mathbb{N}$, let
$$K_e := \overline{\bigl\{n P : n \in W_e\bigr\}}^{\, E(\mathbb{R})} \subset E(\mathbb{R})$$
be the real closure of the $e$-th Manin incidence locus. Identify the compact connected 1-dimensional real Lie group $E(\mathbb{R})$ with $\mathbb{T} := \mathbb{R}/\mathbb{Z}$ via the canonical real-analytic Lie group isomorphism $\Phi \colon E(\mathbb{R}) \xrightarrow{\sim} \mathbb{T}$ sending $O \mapsto 0$ (normalized by $\Phi(Q) = \frac{1}{\Omega} \int_O^Q \frac{dx}{2y} \bmod 1$, where $\Omega = \int_{\sqrt[3]{2}}^\infty \frac{dx}{\sqrt{x^3 - 2}} > 0$ is the real period), and let $\mu_E$ denote the normalized Haar measure on $E(\mathbb{R})$.

Recall that a closed subset $K \subset \mathbb{T}$ is a **set of uniqueness** ($K \in U$) if every trigonometric series $\sum_{n \in \mathbb{Z}} c_n e^{2\pi i n x}$ converging to $0$ on $\mathbb{T} \setminus K$ has $c_n = 0$ for all $n$; otherwise $K$ is a **set of multiplicity** ($K \in M$). Further, $K$ is an **$M_0$-set** ($K \in M_0$) if $K$ supports a nonzero finite Borel **Rajchman measure** $\mu$ (meaning $\widehat{\mu}(n) := \int_{\mathbb{T}} e^{-2\pi i n x} \, d\mu(x) \to 0$ as $|n| \to \infty$). Identify $K_e$ with $\Phi(K_e) \subset \mathbb{T}$, and define the index sets
$$\mathcal{I}_U := \{e \in \mathbb{N} : K_e \in U\}, \qquad \mathcal{I}_M := \{e \in \mathbb{N} : K_e \in M\}, \qquad \mathcal{I}_{M_0} := \{e \in \mathbb{N} : K_e \in M_0\},$$
$$\mathcal{I}_{\mathrm{pos}} := \{e \in \mathbb{N} : \mu_E(K_e) > 0\}.$$

Then:
1. **(Measure-theoretic / cardinality extremes.)** For every $e \in \mathbb{N}$:
   - if $K_e$ is countable, then $K_e \in U$;
   - if $\mu_E(K_e) > 0$, then $K_e \in M_0 \subset M$.
2. **(Uncountable Haar-measure-zero $U / M_0$ dichotomy.)** There exist explicit computable indices $e_1, e_2 \in \mathbb{N}$ such that both $K_{e_1}$ and $K_{e_2}$ are **uncountable** closed subsets of $E(\mathbb{R})$ of **Haar measure zero** ($\mu_E(K_{e_1}) = \mu_E(K_{e_2}) = 0$), yet
   $$K_{e_1} \in U \qquad \text{and} \qquad K_{e_2} \in M_0 \subset M.$$
3. **(Exact arithmetical classification of positive measure and hardness of $U, M, M_0$.)** Under computable many-one reductions:
   - $\mathcal{I}_{\mathrm{pos}} = \{e \in \mathbb{N} : \mu_E(K_e) > 0\}$ is **$\Sigma^0_3$-complete**;
   - $\mathcal{I}_{M_0}$ and $\mathcal{I}_M$ are **$\Sigma^0_3$-hard**, and $\mathcal{I}_U$ is **$\Pi^0_3$-hard**. In particular, deciding whether $K_e$ is a set of uniqueness (or supports a Rajchman measure) is undecidable even relative to the second Turing jump $\mathbf{0}''$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, §1 and §6: the fixed smooth proper family $L \subset Y^N \times E^2$ enumerating all c.e. sets $W_e$ over $\mathbb{R}$, and the density/approximation technique on $E(\mathbb{R})$.
- N. Bari (1923), Cantor–Young (1908), and R. Salem–A. Zygmund (1955), *Sur un théorème de Piatetçki-Shapiro*, C. R. Acad. Sci. Paris **240**, 2040–2042; see A. S. Kechris and A. Louveau, *Descriptive Set Theory and the Structure of Sets of Uniqueness*, LMS Lecture Note Series **128** (1987), Ch. I (§2, §5) and Ch. VI (§1–2), and A. Zygmund, *Trigonometric Series*, Vol. I, Ch. IX.
- R. I. Soare, *Recursively Enumerable Sets and Degrees* (1987), Ch. IV (standard $\Sigma^0_3$-completeness in the arithmetical hierarchy).

### Proof

**Preliminary: Computability of $\alpha = \Phi(P)$.**
For $E \colon y^2 = x^3 - 2$, the cubic $x^3 - 2$ has a unique real root $\sqrt[3]{2}$, so $E(\mathbb{R})$ has a single connected component and $\Phi \colon E(\mathbb{R}) \xrightarrow{\sim} \mathbb{T}$ is a real-analytic Lie group isomorphism. Substituting $u = (x - \sqrt[3]{2})^{1/2}$ on $[\sqrt[3]{2}, 3]$ and $v = x^{-1/2}$ on $[3, \infty)$ transforms both $\Omega = \int_{\sqrt[3]{2}}^\infty \frac{dx}{\sqrt{x^3 - 2}}$ and $u_P := \int_3^\infty \frac{dx}{2\sqrt{x^3 - 2}}$ into proper integrals of explicit computable smooth functions over compact intervals. Hence $\Omega$ and $u_P$ are computable positive real numbers, and $\alpha := \Phi(P) = u_P / \Omega \in (0, 1/2)$ is a computable irrational real number (irrational because $P$ has infinite order in $E(\mathbb{Q})$).

Consequently, for any $n \in \mathbb{N}$ and $k \in \mathbb{N}$, $n\alpha \bmod 1$ can be effectively approximated to within $2^{-k}$. By Kronecker's theorem, $\{n\alpha \bmod 1 : n \ge 1\}$ is dense in $\mathbb{T}$. Therefore, given any rational point $q \in \mathbb{T}$ and any rational $\varepsilon > 0$, the effective search over $n = 1, 2, 3, \dots$ computing $n\alpha \bmod 1$ to accuracy $\varepsilon / 4$ until the rational approximation lies within $\varepsilon / 2$ of $q$ in the circle metric $|x - y|_{\mathbb{T}} := \min_{m \in \mathbb{Z}} |x - y - m|$ always terminates and outputs an integer $n \ge 1$ satisfying $|(n\alpha \bmod 1) - q|_{\mathbb{T}} < \varepsilon$.

**(1) Countable vs. positive Haar measure.**
- If $K_e$ is countable, then $\Phi(K_e)$ is a countable closed subset of $\mathbb{T}$, hence a $U$-set by the Cantor–Young theorem (Kechris–Louveau, Ch. I, Theorem 5.1).
- If $\mu_E(K_e) > 0$, then the restricted Haar measure $\nu := \mu_E|_{K_e}$ pushes forward via $\Phi$ to a nonzero finite Borel measure supported on $\Phi(K_e)$ that is absolutely continuous with respect to Lebesgue measure on $\mathbb{T}$ (with $L^1$ density $\mathbf{1}_{\Phi(K_e)}$). By the Riemann–Lebesgue lemma, $\widehat{\Phi_* \nu}(n) \to 0$ as $|n| \to \infty$, so $\Phi(K_e) \in M_0$. By Riemann's localization theorem for trigonometric series with coefficients tending to $0$ (Zygmund, Vol. I, Ch. IX, Theorem 6.3), the Fourier–Stieltjes series $\sum_{n \in \mathbb{Z}} \widehat{\Phi_* \nu}(n) e^{2\pi i n x}$ converges to $0$ outside $\Phi(K_e)$ while $\widehat{\Phi_* \nu}(0) = \mu_E(K_e) > 0$; thus $M_0 \subset M$ and $K_e \in M_0 \subset M$.

**(2) Uncountable Haar-measure-zero $U / M_0$ dichotomy.**
For any real number $\xi > 2$, let $C_\xi \subset [0, 1]$ be the symmetric constant-ratio Cantor set of dissection ratio $1/\xi$:
$$C_\xi := \left\{ (\xi - 1) \sum_{k=1}^\infty \varepsilon_k \xi^{-k} : \varepsilon_k \in \{0, 1\} \right\} \subset [0, 1],$$
viewed as a closed subset of $\mathbb{T} = \mathbb{R}/\mathbb{Z}$ under the projection $[0, 1] \to \mathbb{T}$ (which identifies only the two endpoints $0$ and $1$). At stage $m \ge 1$, $C_\xi$ is covered by $2^m$ closed intervals of length $\xi^{-m}$, so its Lebesgue measure is $\lim_{m \to \infty} (2/\xi)^m = 0$, while $C_\xi$ is homeomorphic to $\{0, 1\}^{\mathbb{N}}$ (up to identifying $0$ and $1$) and hence uncountable.

By the **Salem–Zygmund theorem** (Salem 1943; Salem–Zygmund 1955; Kechris–Louveau, Ch. VI, Theorems 1.1 and 2.2):
- $C_\xi \in U$ if and only if $\xi$ is a Pisot–Vijayaraghavan (PV) number (a real algebraic integer $> 1$ whose Galois conjugates all lie strictly inside the unit disk);
- whenever $\xi > 2$ is **not** a PV number, the canonical Cantor–Lebesgue probability measure $\mu_\xi$ on $C_\xi$ (pushforward of the fair Bernoulli measure on $\{0, 1\}^{\mathbb{N}}$, with Fourier–Stieltjes transform $\widehat{\mu_\xi}(n) = e^{-\pi i n} \prod_{k=1}^\infty \cos(\pi n (\xi - 1)\xi^{-k})$) satisfies $\widehat{\mu_\xi}(n) \to 0$ as $|n| \to \infty$, so $C_\xi \in M_0$.

Take $\xi_1 = 3$ (a rational integer $> 1$, hence a PV number, so $C_3 \in U$) and $\xi_2 = 5/2$ (a rational non-integer $> 2$, hence not an algebraic integer and not a PV number, so $C_{5/2} \in M_0$). For each rational $\xi \in \{3, 5/2\}$, let $Q_\xi^{(k)}$ ($k \ge 1$) be the finite set of $2^k$ rational left endpoints of the $k$-th stage intervals of $C_\xi$:
$$Q_\xi^{(k)} := \left\{ (\xi - 1) \sum_{j=1}^k \varepsilon_j \xi^{-j} : (\varepsilon_1, \dots, \varepsilon_k) \in \{0, 1\}^k \right\} \subset C_\xi.$$
Clearly $Q_\xi := \bigcup_{k \ge 1} Q_\xi^{(k)}$ is dense in $C_\xi$. Define a c.e. set $W_{e(\xi)}$ as follows: at stage $k = 1, 2, \dots$, for each $q \in Q_\xi^{(k)}$, run the effective Kronecker search to find $n \ge 1$ with $|(n\alpha \bmod 1) - q|_{\mathbb{T}} < 2^{-k}$, and enumerate $n$ into $W_{e(\xi)}$.

Let $D_\xi := \{n\alpha \bmod 1 : n \in W_{e(\xi)}\}$, which is countable. We claim that $\Phi(K_{e(\xi)}) = \overline{D_\xi} = C_\xi \cup D_\xi$:
- For every $q \in Q_\xi$, $q \in Q_\xi^{(k)}$ for all sufficiently large $k$ (by appending zeros $\varepsilon_j = 0$), so $D_\xi$ contains points within $2^{-k}$ of $q$ for every large $k$; hence $Q_\xi \subset \overline{D_\xi}$, and therefore $C_\xi = \overline{Q_\xi} \subset \overline{D_\xi}$.
- Conversely, let $x \in \overline{D_\xi} \setminus D_\xi$. Since each stage $k$ enumerates only finitely many ($2^k$) elements into $W_{e(\xi)}$, $x$ must be a limit of a sequence $(d_r)_{r \ge 1}$ of elements of $D_\xi$ produced at stages $k_r \to \infty$. By construction, $\operatorname{dist}_{\mathbb{T}}(d_r, C_\xi) < 2^{-k_r} \to 0$. Since $C_\xi$ is compact, $x \in C_\xi$.

Thus $\Phi(K_{e(\xi)}) = C_\xi \cup D_\xi$. Since $C_\xi$ is uncountable and has Lebesgue measure $0$ while $D_\xi$ is countable, $K_{e(\xi)}$ is uncountable and satisfies $\mu_E(K_{e(\xi)}) = 0$. Setting $e_1 := e(3)$ and $e_2 := e(5/2)$:
- $\Phi(K_{e_1}) = C_3 \cup \bigcup_{d \in D_3} \{d\}$ is a countable union of closed $U$-sets ($C_3$ and singletons), so by **Bari's theorem** (a countable union of closed $U$-sets is a $U$-set; Kechris–Louveau, Ch. I, Theorem 5.1), $K_{e_1} \in U$.
- $\Phi(K_{e_2}) = C_{5/2} \cup D_{5/2} \supset C_{5/2}$ supports the nonzero Rajchman measure $\mu_{5/2}$, so $K_{e_2} \in M_0 \subset M$.

**(3) $\Sigma^0_3$-completeness of $\mathcal{I}_{\mathrm{pos}}$ and $\Sigma^0_3$-hardness of $\mathcal{I}_{M_0}, \mathcal{I}_M$.**

*Upper bound for $\mathcal{I}_{\mathrm{pos}}$.* We show that its complement $\{e \in \mathbb{N} : \mu_E(K_e) = 0\}$ is $\Pi^0_3$. By outer regularity of Haar (Lebesgue) measure on $\mathbb{T}$ and compactness of $\Phi(K_e)$, we have $\mu_E(K_e) = 0$ if and only if for every $k \ge 1$ there exists a finite union $U = \bigcup_{j=1}^r (a_j, b_j)$ of open rational arcs in $\mathbb{T}$ with total measure $\mu(U) < 2^{-k}$ such that $\Phi(K_e) \subset U$.

For any fixed finite union $U$ of open rational arcs and rational $\delta > 0$, let $U_\delta := \{x \in \mathbb{T} : \operatorname{dist}_{\mathbb{T}}(x, \mathbb{T} \setminus U) \ge \delta\}$, which is a computable finite union of **closed** rational arcs. We claim:
$$\Phi(K_e) \subset U \quad \Longleftrightarrow \quad \exists \delta \in \mathbb{Q}_{>0} \; \forall n \in \mathbb{N} \; \bigl(n \in W_e \implies n\alpha \bmod 1 \in U_\delta\bigr).$$
Indeed, if $\Phi(K_e) \subset U$, compactness gives $\operatorname{dist}_{\mathbb{T}}(\Phi(K_e), \mathbb{T} \setminus U) > 0$, so choosing rational $\delta > 0$ below this distance yields $\{n\alpha \bmod 1 : n \in W_e\} \subset \Phi(K_e) \subset U_\delta$. Conversely, if $\{n\alpha \bmod 1 : n \in W_e\} \subset U_\delta$, then since $U_\delta$ is closed we get $\Phi(K_e) = \overline{\{n\alpha \bmod 1 : n \in W_e\}} \subset U_\delta \subset U$.

Now check the arithmetical complexity of the right-hand side:
- The predicate "$n\alpha \bmod 1 \in U_\delta$" is $\Pi^0_1$ (uniformly in $n, U, \delta$), because $\mathbb{T} \setminus U_\delta$ is a computable finite union of open rational arcs and $\alpha$ is a computable real, so membership in $\mathbb{T} \setminus U_\delta$ is $\Sigma^0_1$.
- The predicate "$n \in W_e$" is $\Sigma^0_1$, so its negation is $\Pi^0_1$.
- Therefore "$n \in W_e \implies n\alpha \bmod 1 \in U_\delta$" is a disjunction of two $\Pi^0_1$ predicates, hence $\Pi^0_1$.
- Prefixing $\forall n \in \mathbb{N}$ keeps the predicate $\Pi^0_1$; prefixing $\exists U \text{ (with } \mu(U) < 2^{-k}) \, \exists \delta \in \mathbb{Q}_{>0}$ produces a $\Sigma^0_2$ predicate; and prefixing $\forall k \ge 1$ yields a $\Pi^0_3$ definition of $\{e : \mu_E(K_e) = 0\}$. Hence $\mathcal{I}_{\mathrm{pos}} \in \Sigma^0_3$.

*Lower bound ($\Sigma^0_3$-hardness of $\mathcal{I}_{\mathrm{pos}}$, $\mathcal{I}_{M_0}$, and $\mathcal{I}_M$).* Consider the standard $\Sigma^0_3$-complete index set
$$A := \bigl\{i \in \mathbb{N} : \exists m \in \mathbb{N} \text{ such that } W_i^{[m]} \text{ is infinite}\bigr\},$$
where $W_i^{[m]} := \{k \in \mathbb{N} : \langle m, k \rangle \in W_i\}$ is the $m$-th column of $W_i$ under a fixed computable pairing $\langle \cdot, \cdot \rangle$. (To see that $A$ is $\Sigma^0_3$-hard: for any $\Sigma^0_3$ predicate $\exists m \, \forall x \, \exists y \, R(z, m, x, y)$ with $R$ computable, the computable map $z \mapsto i(z)$ defined by $\langle m, k \rangle \in W_{i(z)} \iff \forall x \le k \, \exists y \, R(z, m, x, y)$ satisfies $i(z) \in A \iff \exists m \, \forall x \, \exists y \, R(z, m, x, y)$.)

For each $m \ge 0$, define the pairwise disjoint closed subintervals of $(0, 1) \subset \mathbb{T}$:
$$I_m := \bigl[2^{-m-1} + 2^{-m-3}, \; 2^{-m} - 2^{-m-3}\bigr], \qquad \widetilde{I}_m := \bigl[2^{-m-1} + 2^{-m-4}, \; 2^{-m} - 2^{-m-4}\bigr],$$
so $I_m \subset \operatorname{int}(\widetilde{I}_m)$ and the closed intervals $\widetilde{I}_m$ are pairwise disjoint with their sole accumulation point being $0 \in \mathbb{T}$. For each $m \ge 0$, fix a uniform computable enumeration $(q_{m, r})_{r \ge 0}$ of all rational numbers in $I_m$.

Given $i \in \mathbb{N}$, define a computable index $f(i)$ enumerating $W_{f(i)}$ as follows: simulate the enumeration of $W_i$; whenever a new (say the $r$-th distinct, $r \ge 0$) element appears in the $m$-th column $W_i^{[m]}$, run the effective Kronecker search to find $n \ge 1$ satisfying
$$\bigl|(n\alpha \bmod 1) - q_{m, r}\bigr|_{\mathbb{T}} < 2^{-r - m - 4},$$
and enumerate this $n$ into $W_{f(i)}$. Note that every point enumerated for column $m$ lies in $\widetilde{I}_m$, since $2^{-r-m-4} \le 2^{-m-4}$.

We check both cases:
- **If $i \in A$:** There exists $m \ge 0$ such that $W_i^{[m]}$ is infinite. Then for every $r \ge 0$, $W_{f(i)}$ contains an element $n_r$ with $|(n_r \alpha \bmod 1) - q_{m, r}|_{\mathbb{T}} < 2^{-r-m-4}$. For any $x \in I_m$ and any $\varepsilon > 0$, since $\{q_{m, r} : r \ge 0\}$ is dense in $I_m$ and $I_m$ has no isolated points, there exist infinitely many $r$ with $|q_{m, r} - x| < \varepsilon / 2$; choosing such an $r$ with $2^{-r-m-4} < \varepsilon / 2$ yields $|(n_r \alpha \bmod 1) - x|_{\mathbb{T}} < \varepsilon$. Thus $I_m \subset \Phi(K_{f(i)})$, so $\mu_E(K_{f(i)}) \ge |I_m| = 2^{-m-2} > 0$, and hence $f(i) \in \mathcal{I}_{\mathrm{pos}} \subset \mathcal{I}_{M_0} \subset \mathcal{I}_M$ by (1).
- **If $i \notin A$:** Every column $W_i^{[m]}$ is finite. Therefore $D_{f(i)} := \{n\alpha \bmod 1 : n \in W_{f(i)}\}$ meets each disjoint closed interval $\widetilde{I}_m$ in only finitely many points. Since $\widetilde{I}_m \subset (2^{-m-1}, 2^{-m})$ converges to $0 \in \mathbb{T}$ as $m \to \infty$, the only possible accumulation point of $D_{f(i)}$ in $\mathbb{T}$ is $0$. Hence $\Phi(K_{f(i)}) \subset \{0\} \cup D_{f(i)}$ is **countable**, so $\mu_E(K_{f(i)}) = 0$ and $K_{f(i)} \in U$ by (1).

Thus $i \in A \iff f(i) \in \mathcal{I}_{\mathrm{pos}} \iff f(i) \in \mathcal{I}_{M_0} \iff f(i) \in \mathcal{I}_M \iff f(i) \notin \mathcal{I}_U$. This proves that $\mathcal{I}_{\mathrm{pos}}$ is $\Sigma^0_3$-complete, $\mathcal{I}_{M_0}$ and $\mathcal{I}_M$ are $\Sigma^0_3$-hard, and $\mathcal{I}_U$ is $\Pi^0_3$-hard. $\square$

### Why New

`EightManinClassTheorems/EightManinClassTheorems.md` §6 classified the purely topological property of uncountability of the real incidence closure ($\Sigma^1_1$-complete). Theorem 2 brings the **classical harmonic-analytic hierarchy** ($U$-sets, $M$-sets, and Rajchman $M_0$-sets) into the Manin $R$-equivalence setting, proving that the fixed smooth proper family $L \subset Y^N \times E^2$ simultaneously realizes uncountable Haar-measure-zero $U$-sets and $M_0$-sets (requiring Bari's theorem to handle the countable isolated-point set $D$ forced by Kronecker approximation), establishes exact $\Sigma^0_3$-completeness of positive Haar measure $\mathcal{I}_{\mathrm{pos}}$, and proves $\Pi^0_3$-hardness of uniqueness $\mathcal{I}_U$.

### Weakest Step

Part (2) invokes the classical Salem–Zygmund Pisot characterization of symmetric Cantor sets $C_\xi$ ($\xi = 3$ vs. $\xi = 5/2$) and Bari's countable-union theorem for closed $U$-sets; Part (3) is completely self-contained once Cantor–Young and Riemann–Lebesgue are used. Notice also that Part (3) gives a $\Pi^0_3$ lower bound on $\mathcal{I}_U$ rather than $\Pi^1_1$-completeness (see the "Candidates Examined and Killed" table for why the §6 tree coding cannot yield $\Pi^1_1$-completeness).

---

## Theorem 3: Ergodic Multipliers of the Manin $R$-Orbit on $E^2(\mathbb{R})$ — Strong Convergence, Exact $L^2$ Norm Failure, and Unconditional Sobolev Power-Saving Decay

### Statement

Let $E \colon y^2 = x^3 - 2$ and $P = (3,5) \in E(\mathbb{Q})$, and identify the compact connected 2-dimensional real Lie group $E^2(\mathbb{R})$ with $\mathbb{T}^2 = (\mathbb{R}/\mathbb{Z})^2$ via $\Phi \times \Phi$, sending the Manin $R$-class trace $i^{-1}(U_{\mathbb{R}}) = \{(mP, m^2 P) : m \in \mathbb{Z}\}$ to $\{(m\alpha, m^2\alpha) \bmod \mathbb{Z}^2 : m \in \mathbb{Z}\}$, where $\alpha = \Phi(P) \in \mathbb{R} \setminus \mathbb{Q}$. For each $N \ge 1$, define the empirical Manin $R$-orbit probability measure and its convolution operator on $L^p(E^2(\mathbb{R}), \mu_{E^2})$ ($1 \le p \le \infty$) and $C(E^2(\mathbb{R}))$ by
$$\nu_N := \frac{1}{N} \sum_{m=1}^N \delta_{(mP, m^2 P)}, \qquad (T_N f)(x, y) := (\nu_N * f)(x, y) = \frac{1}{N} \sum_{m=1}^N f(x - mP, \, y - m^2 P),$$
and let $P_0 f := \int_{E^2(\mathbb{R})} f \, d\mu_{E^2}$ denote the rank-$1$ orthogonal projection onto constants. For any real $s > 0$, let $H^s(E^2(\mathbb{R}))$ denote the $L^2$-Sobolev space with norm
$$\|f\|_{H^s}^2 := \sum_{h \in \mathbb{Z}^2} (1 + |h|^2)^s |\widehat{f}(h)|^2,$$
where $|h| := \max(|h_1|, |h_2|)$ and $\widehat{f}(h) := \int_{\mathbb{T}^2} f(x, y) e^{-2\pi i (h_1 x + h_2 y)} \, dx \, dy$.

Then:
1. **(Strong ergodic convergence.)** As $N \to \infty$, $T_N \to P_0$ in the strong operator topology on $L^p(E^2(\mathbb{R}))$ for every $1 \le p < \infty$, and on $C(E^2(\mathbb{R}))$:
   $$\lim_{N \to \infty} \|(T_N - P_0) f\|_{L^p} = 0 \quad (\forall f \in L^p, \; 1 \le p < \infty), \qquad \lim_{N \to \infty} \|(T_N - P_0) f\|_{C} = 0 \quad (\forall f \in C).$$
2. **(Maximal failure of operator-norm convergence.)** For **every** integer $N \ge 1$,
   $$\|T_N - P_0\|_{L^2(E^2(\mathbb{R})) \to L^2(E^2(\mathbb{R}))} = 1,$$
   and moreover $\|T_N - P_0\|_{L^p \to L^p} \ge 1$ for all $1 \le p \le \infty$ and $\|T_N - P_0\|_{C \to C} \ge 1$.
3. **(Unconditional power-saving operator-norm decay on Sobolev spaces.)** There exist effective constants $\kappa = \kappa(E, P) \ge 1$ and, for every $s > 0$, $C_s = C_s(E, P, s) > 0$, such that for every integer $N \ge 2$,
   $$\|T_N - P_0\|_{H^s(E^2(\mathbb{R})) \to L^2(E^2(\mathbb{R}))} \le C_s \, N^{-\frac{s}{\kappa(2s + 1)}} (\log N)^{1/2}.$$
   In particular, for every $s > 0$ there is an effective exponent $\delta_s > 0$ (e.g., $\delta_s = \frac{s}{2\kappa(2s+1)}$) such that $\|T_N - P_0\|_{H^s \to L^2} \ll_{E,P,s} N^{-\delta_s}$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md`, Introduction and Appendix ("Interpreting arithmetic with one class", "Matching internal and actual integers over the reals"): the real Manin $R$-class trace $\{(mP, m^2 P)\}_{m \in \mathbb{Z}} \subset E^2(\mathbb{R})$ and the circle uniformization of $E(\mathbb{R})$.
- S. David and N. Hirata-Kohno, *Linear forms in elliptic logarithms*, J. Reine Angew. Math. **628** (2009), 37–89, Theorem 1.2 (optimal linear-in-$\log B$ lower bounds for linear forms in elliptic logarithms on elliptic curves over $\overline{\mathbb{Q}}$).
- H. Weyl (1916) / R. C. Vaughan, *The Hardy–Littlewood Method*, 2nd ed. (1997), Ch. 2 (Weyl differencing and Dirichlet spacing bounds for quadratic exponential sums).

### Proof

Under $\Phi \times \Phi \colon E^2(\mathbb{R}) \xrightarrow{\sim} \mathbb{T}^2$, $T_N$ acts on Fourier coefficients by $\widehat{T_N f}(h) = \widehat{\nu_N}(h) \widehat{f}(h)$, where for $h = (h_1, h_2) \in \mathbb{Z}^2$,
$$\widehat{\nu_N}(h_1, h_2) = \frac{1}{N} \sum_{m=1}^N e^{-2\pi i (h_1 m + h_2 m^2)\alpha}.$$
Clearly $\widehat{\nu_N}(0, 0) = 1$ and $|\widehat{\nu_N}(h)| \le 1$ for all $h \in \mathbb{Z}^2$. Let $\|t\|_{\mathbb{T}} := \min_{k \in \mathbb{Z}} |t - k| \in [0, 1/2]$ denote the distance to the nearest integer, so that $|1 - e^{-2\pi i t}| = 2 |\sin(\pi t)| \ge 4 \|t\|_{\mathbb{T}}$.

**(1) Strong ergodic convergence.**
First we show that $\lim_{N \to \infty} \widehat{\nu_N}(h) = 0$ for every $h = (h_1, h_2) \neq (0, 0)$.
- **Case $h_2 = 0$, $h_1 \neq 0$:** Since $\alpha \notin \mathbb{Q}$, $\|h_1 \alpha\|_{\mathbb{T}} > 0$. Summing the geometric series gives
  $$|\widehat{\nu_N}(h_1, 0)| = \frac{1}{N} \left|\frac{1 - e^{-2\pi i N h_1 \alpha}}{1 - e^{-2\pi i h_1 \alpha}}\right| \le \frac{2}{N \cdot 4 \|h_1 \alpha\|_{\mathbb{T}}} = \frac{1}{2 N \|h_1 \alpha\|_{\mathbb{T}}} \xrightarrow{N \to \infty} 0. \tag{1}$$
- **Case $h_2 \neq 0$:** Write $S_N(h) := N \widehat{\nu_N}(h) = \sum_{m=1}^N e^{-2\pi i (h_1 m + h_2 m^2)\alpha}$. Expanding $|S_N(h)|^2$ and setting $d = m - n \in \{-(N-1), \dots, N-1\}$ gives
  $$|S_N(h)|^2 = N + \sum_{1 \le |d| \le N-1} e^{-2\pi i (h_1 d + h_2 d^2)\alpha} \sum_{n \in I_d} e^{-2\pi i (2 d h_2 \alpha) n},$$
  where $I_d = \{n \in \{1, \dots, N\} : 1 \le n + d \le N\}$ is a block of $N - |d| \le N$ consecutive integers. Bounding each inner geometric sum by $\min\!\left(N, \frac{1}{2 \|2 d h_2 \alpha\|_{\mathbb{T}}}\right)$ and combining $\pm d$ yields the **Weyl differencing bound**
  $$|\widehat{\nu_N}(h)|^2 = \frac{|S_N(h)|^2}{N^2} \le \frac{1}{N} + \frac{2}{N^2} \sum_{d=1}^{N-1} \min\!\left(N, \, \frac{1}{2 \|2 d h_2 \alpha\|_{\mathbb{T}}}\right). \tag{2}$$
  For any fixed $\varepsilon \in (0, 1/4)$, since $2 h_2 \alpha \notin \mathbb{Q}$, Weyl's equidistribution theorem for linear rotations implies that the proportion of $d \in \{1, \dots, N-1\}$ with $\|2 d h_2 \alpha\|_{\mathbb{T}} < \varepsilon$ converges to $2\varepsilon$ as $N \to \infty$; for the remaining $d$ the summand is at most $(2\varepsilon)^{-1}$. Hence
  $$\limsup_{N \to \infty} |\widehat{\nu_N}(h)|^2 \le 0 + 2 \cdot (2\varepsilon) + \lim_{N \to \infty} \frac{2}{N^2} \cdot N \cdot \frac{1}{2\varepsilon} = 4\varepsilon.$$
  Since $\varepsilon > 0$ is arbitrary, $\lim_{N \to \infty} \widehat{\nu_N}(h) = 0$.

Now let $X$ be either $C(E^2(\mathbb{R}))$ or $L^p(E^2(\mathbb{R}))$ ($1 \le p < \infty$). Because $\nu_N$ is a probability measure, Minkowski's inequality gives $\|T_N\|_{X \to X} \le 1$, so $\|T_N - P_0\|_{X \to X} \le 2$ for all $N \ge 1$. On any trigonometric polynomial $Q = \sum_{h \in F} c_h e_h$ ($F \subset \mathbb{Z}^2$ finite, $e_h(x, y) = e^{2\pi i (h_1 x + h_2 y)}$),
$$\|(T_N - P_0) Q\|_X \le \|(T_N - P_0) Q\|_\infty \le \sum_{h \in F \setminus \{0\}} |c_h| \, |\widehat{\nu_N}(h)| \xrightarrow{N \to \infty} 0.$$
Since trigonometric polynomials are dense in $X$ (by Stone–Weierstrass for $C$ and standard approximation for $L^p$, $1 \le p < \infty$), a standard $\varepsilon/3$ argument yields $\|(T_N - P_0) f\|_X \to 0$ for every $f \in X$.

**(2) Exact failure of operator-norm convergence.**
Fix any integer $N \ge 1$ and any $\varepsilon > 0$. By Dirichlet's approximation theorem (since $\alpha \notin \mathbb{Q}$), there exists a nonzero integer $h_1 \in \mathbb{Z} \setminus \{0\}$ such that $\|h_1 \alpha\|_{\mathbb{T}} < \frac{\varepsilon}{2\pi N}$. For every $m \in \{1, \dots, N\}$,
$$\bigl|e^{-2\pi i m h_1 \alpha} - 1\bigr| \le 2\pi m \|h_1 \alpha\|_{\mathbb{T}} \le 2\pi N \|h_1 \alpha\|_{\mathbb{T}} < \varepsilon,$$
so averaging over $m = 1, \dots, N$ gives $|\widehat{\nu_N}(h_1, 0) - 1| < \varepsilon$, hence $|\widehat{\nu_N}(h_1, 0)| > 1 - \varepsilon$.

For the character $e_{(h_1, 0)}$, we have $\|e_{(h_1, 0)}\|_{L^p} = \|e_{(h_1, 0)}\|_C = 1$, $P_0 e_{(h_1, 0)} = 0$, and $(T_N - P_0) e_{(h_1, 0)} = \widehat{\nu_N}(h_1, 0) e_{(h_1, 0)}$. Hence for every $1 \le p \le \infty$ (and for $C$),
$$\|T_N - P_0\|_{L^p \to L^p} \ge |\widehat{\nu_N}(h_1, 0)| > 1 - \varepsilon.$$
Letting $\varepsilon \to 0^+$ gives $\|T_N - P_0\|_{L^p \to L^p} \ge 1$ and $\|T_N - P_0\|_{C \to C} \ge 1$. On $L^2$, Plancherel's theorem gives the exact identity
$$\|T_N - P_0\|_{L^2 \to L^2} = \sup_{h \in \mathbb{Z}^2 \setminus \{(0,0)\}} |\widehat{\nu_N}(h)| \le 1,$$
so $\|T_N - P_0\|_{L^2 \to L^2} = 1$ for every $N \ge 1$.

**(3) Unconditional Sobolev power-saving decay.**
*Step 1: Diophantine lower bound for $\alpha$ via elliptic logarithms.*
Recall $\alpha = u_P / \Omega$, where $u_P = \int_3^\infty \frac{dx}{2\sqrt{x^3 - 2}}$ is an elliptic logarithm of the non-torsion rational point $P = (3, 5) \in E(\mathbb{Q})$ and $\Omega = \int_{\sqrt[3]{2}}^\infty \frac{dx}{\sqrt{x^3 - 2}}$ is a nonzero real period of $E/\mathbb{Q}$ (an elliptic logarithm of $O$). For any integer $q \ge 1$ and any $p \in \mathbb{Z}$, the linear form $\Lambda(q, p) := q u_P - p \Omega$ is nonzero because $\exp_E(\Lambda(q, p)) = q P \neq O$. By the theorem of **David and Hirata-Kohno** (2009, Theorem 1.2), which achieves the optimal linear dependence on $\log B$ where $B = \max(|q|, |p|, 2)$, there exists an effective constant $C = C(E, P) > 0$ such that
$$\log |q u_P - p \Omega| \ge -C \log \max(|q|, |p|, 2).$$
Choosing $p \in \mathbb{Z}$ nearest to $q \alpha$ gives $|p| \le q + 1 \le 2q$, so $\max(q, |p|, 2) \le 2q$. Dividing by $\Omega$ yields effective constants $c_0 = c_0(E, P) > 0$ and $\kappa = \kappa(E, P) \ge 1$ such that
$$\|q \alpha\|_{\mathbb{T}} \ge c_0 \, q^{-\kappa} \qquad \text{for all } q \in \mathbb{Z}_{\ge 1}. \tag{3}$$

*Step 2: Quantitative spacing bound for the Weyl sum (2).*
Fix $N \ge 2$ and $h = (h_1, h_2) \in \mathbb{Z}^2$ with $h_2 \neq 0$, and set $\beta := 2 |h_2| \alpha$. By Dirichlet's approximation theorem with parameter $Q = N$, there exist coprime integers $a, r$ with $1 \le r \le N$ such that
$$\beta = \frac{a}{r} + \eta, \qquad |\eta| \le \frac{1}{r N}.$$
First, combining $|r \beta - a| = r |\eta| \le 1/N$ with (3) for $q = 2 r |h_2|$ gives
$$c_0 (2 r |h_2|)^{-\kappa} \le \|2 r |h_2| \alpha\|_{\mathbb{T}} \le \frac{1}{N} \implies r \ge \frac{c_0^{1/\kappa}}{2 |h_2|} N^{1/\kappa}. \tag{4}$$

Next, cover $\{1, \dots, N - 1\}$ by $\lceil (N - 1)/r \rceil \le \frac{N}{r} + 1$ consecutive blocks of length $r$: $d = k r + j$ ($0 \le k \le \lfloor (N - 1)/r \rfloor$, $1 \le j \le r$). On a fixed block $k$, write
$$d \beta = x_j + j \eta \pmod{1}, \qquad x_j := \frac{a j}{r} + k r \eta \pmod{1}.$$
Because $\gcd(a, r) = 1$, as $j$ runs through $\{1, \dots, r\}$, the points $x_j$ form a translate of $\frac{1}{r}\mathbb{Z}/\mathbb{Z}$ on $\mathbb{T}$. Hence, partitioning $[0, 1)$ into the $r$ half-open intervals $J_m := [\frac{m}{r}, \frac{m+1}{r})$ ($m = 0, 1, \dots, r - 1$), **exactly one** $x_j$ lies in each $J_m$; denote its interval index by $m(j)$. Since $1 \le j \le r$ and $|\eta| \le \frac{1}{r N} \le \frac{1}{r^2}$ (as $r \le N$), we have $|j \eta| \le \frac{1}{r}$, and therefore
$$\|d \beta\|_{\mathbb{T}} = \|x_j + j \eta\|_{\mathbb{T}} \ge \|x_j\|_{\mathbb{T}} - \frac{1}{r} \ge \frac{\min(m(j), \, r - 1 - m(j)) - 1}{r}.$$
- For the at most $4$ values of $j$ with $m(j) \in \{0, 1, r - 2, r - 1\}$, bound $\min\!\left(N, \frac{1}{2\|d\beta\|_{\mathbb{T}}}\right) \le N$, contributing at most $4 N$.
- For each remaining $j$ (so $2 \le m(j) \le r - 3$), set $t := \min(m(j), r - 1 - m(j)) - 1 \in \{1, \dots, \lfloor r/2 \rfloor\}$. Each $t$ is attained by at most $2$ indices $m(j)$ and gives $\frac{1}{2\|d\beta\|_{\mathbb{T}}} \le \frac{r}{2t}$.

Summing over $j = 1, \dots, r$ on one block gives
$$\sum_{j=1}^r \min\!\left(N, \, \frac{1}{2\|(kr+j)\beta\|_{\mathbb{T}}}\right) \le 4 N + 2 \sum_{t=1}^{\lfloor r/2 \rfloor} \frac{r}{2 t} \le 4 N + r(1 + \log r).$$
Summing over all $\le \frac{N}{r} + 1$ blocks and inserting into (2) yields, using $1 \le r \le N$,
$$|\widehat{\nu_N}(h)|^2 \le \frac{1}{N} + \frac{2}{N^2}\left(\frac{N}{r} + 1\right)\bigl(4 N + r(1 + \log r)\bigr) \le \frac{8}{r} + \frac{13 + 4 \log N}{N}.$$
Applying the lower bound (4) on $r$ (and noting $N^{-1} \le N^{-1/\kappa} \le |h_2| N^{-1/\kappa}$ since $\kappa \ge 1$ and $|h_2| \ge 1$), we obtain for every $h = (h_1, h_2)$ with $h_2 \neq 0$:
$$|\widehat{\nu_N}(h)|^2 \le \left(\frac{16}{c_0^{1/\kappa}} + 13 + 4 \log N\right) |h_2| N^{-1/\kappa} \le C_1^2 \, |h_2| N^{-1/\kappa} \log N, \tag{5}$$
for an effective constant $C_1 = C_1(E, P) > 0$.

*Step 3: Frequency splitting and optimization.*
By Plancherel's theorem,
$$\|T_N - P_0\|_{H^s \to L^2} = \sup_{h \in \mathbb{Z}^2 \setminus \{(0,0)\}} \frac{|\widehat{\nu_N}(h)|}{(1 + |h|^2)^{s/2}} \le \sup_{h \in \mathbb{Z}^2 \setminus \{(0,0)\}} \frac{|\widehat{\nu_N}(h)|}{|h|^s}.$$
Set the frequency cutoff $M := N^\theta$ with $\theta := \frac{1}{\kappa(2s + 1)} \in (0, 1/\kappa)$. Let $h = (h_1, h_2) \neq (0, 0)$ with $H := |h| = \max(|h_1|, |h_2|) \ge 1$:
- **High frequencies ($H > M$):** Since $|\widehat{\nu_N}(h)| \le 1$,
  $$\frac{|\widehat{\nu_N}(h)|}{H^s} < M^{-s} = N^{-s \theta} = N^{-\frac{s}{\kappa(2s + 1)}}.$$
- **Low frequencies with $h_2 = 0$ ($1 \le |h_1| = H \le M$):** By (1) and (3),
  $$\frac{|\widehat{\nu_N}(h_1, 0)|}{H^s} \le \frac{H^{\kappa - s}}{2 c_0 N} \le \frac{M^\kappa}{2 c_0 N} = \frac{1}{2 c_0} N^{-(1 - \kappa \theta)} = \frac{1}{2 c_0} N^{-\frac{2s}{2s + 1}} \le \frac{1}{2 c_0} N^{-\frac{s}{\kappa(2s + 1)}},$$
  since $\kappa \ge 1$.
- **Low frequencies with $h_2 \neq 0$ ($1 \le |h_2| \le H \le M$):** By (5),
  $$\frac{|\widehat{\nu_N}(h)|}{H^s} \le |\widehat{\nu_N}(h)| \le C_1 M^{1/2} N^{-1/(2\kappa)} (\log N)^{1/2} = C_1 N^{-\frac{1 - \kappa\theta}{2\kappa}} (\log N)^{1/2} = C_1 N^{-\frac{s}{\kappa(2s + 1)}} (\log N)^{1/2}.$$

Combining all three cases yields $\|T_N - P_0\|_{H^s \to L^2} \le C_s N^{-\frac{s}{\kappa(2s + 1)}} (\log N)^{1/2}$ with $C_s = \max(1, (2c_0)^{-1}, C_1)$ for all $N \ge 2$. $\square$

### Why New

This theorem connects the algebraic Manin $R$-class trace $\{(mP, m^2 P)\} \subset E^2(\mathbb{R})$ directly to **quantitative ergodic harmonic analysis** and **elliptic transcendence theory**. It proves a sharp functional-analytic phase transition on the real locus of the marked slice: the Manin $R$-orbit convolution averages converge strongly on $L^p$ ($1 \le p < \infty$) and $C$, fail maximally in operator norm on $L^2$ ($\|T_N - P_0\|_{L^2 \to L^2} = 1$ identically), and yet exhibit **unconditional power-saving operator-norm decay** on every Sobolev space $H^s$ ($s > 0$) with an explicit exponent $\frac{s}{\kappa(2s+1)}$ governed by the elliptic-logarithm irrationality exponent $\kappa(E, P)$ of David–Hirata-Kohno.

### Weakest Step

Part (3) depends on David–Hirata-Kohno (2009, Theorem 1.2) to supply the finite irrationality exponent $\kappa(E, P)$ (i.e., linear dependence on $\log B$ rather than $\log B (\log \log B)^3$ as in earlier bounds of David 1995, which would only yield sub-polynomial decay $\exp(-c (\log N)^{1/4})$). Every harmonic-analytic step—Weyl differencing, Dirichlet spacing, and frequency optimization—is completely elementary and explicit.

---

## Candidates Examined and Killed

| Candidate Claim | Verdict | Precise Reason / Counterexample / Barrier |
| :--- | :--- | :--- |
| **A.** Uniform $L^2(S_p, \sigma_p) \to L^4((\mathbb{Z}/N_p\mathbb{Z})^2)$ Fourier extension bound across **all** good primes $p \nmid M$ (without restricting to odd prime order $N_p = \ell$). | **Killed (False)** | By Silverman's primitive divisor theorem, for every sufficiently large $k \ge 1$ there exists a good prime $p \nmid M$ with $N_p = 3^k$. In $\mathbb{Z}/3^k\mathbb{Z}$, the system $n_1 + n_2 \equiv n_3 + n_4$ and $n_1^2 + n_2^2 \equiv n_3^2 + n_4^2 \pmod{3^k}$ reduces to $(n_1 - n_3)(n_1 - n_4) \equiv 0 \pmod{3^k}$, which for each $n_1$ has $(k+1)3^k - k 3^{k-1}$ solutions $(n_3, n_4)$. Testing $f \equiv 1$ gives $\|\mathcal{E}_p(1)\|_{L^4}^4 = k + 1 - k/3 \to \infty$ as $k \to \infty$, so no $p$-uniform $L^2 \to L^4$ bound exists across composite orders. |
| **B.** Literal equality $K_e = C_3$ (realizing the middle-thirds Cantor set *without* extraneous isolated points) as a real Manin incidence closure. | **Killed (Blocked)** | Enumerating approximations $n\alpha \bmod 1$ within $2^{-k}$ of endpoints of $C_3$ cannot force $n\alpha \bmod 1 \in C_3$ (indeed it is an open Diophantine problem whether $\{n\alpha \bmod 1 : n \ge 1\}$ meets $C_3$ infinitely often). Thus $K_e = C_3 \cup D$ with a countable isolated-point set $D$ accumulating on $C_3$. **Rescued in Theorem 2(2)** via Bari's theorem, which preserves $U$-setness under adding the countable set $D$. |
| **C.** $\Pi^1_1$-completeness of $\mathcal{I}_U = \{e : K_e \in U\}$ via the ternary tree coding of `EightManinClassTheorems/EightManinClassTheorems.md` §6. | **Killed (Blocked)** | In §6, the tree encoding embeds $\overline{E_T}$ into an affine copy of the middle-thirds Cantor set $C_3$, which is a $U$-set even when $T$ is ill-founded (so the reduction produces $U$-sets on both sides). Replacing base $3$ by non-Pisot base $5/2$ fails because the variable block lengths $\sigma_j$ along an arbitrary infinite branch destroy the constant-ratio product structure needed for Salem's Rajchman criterion. Adapting Kaufman–Solovay's $\mathbf{\Pi}^1_1$-completeness of $U$ in $\mathcal{K}(\mathbb{T})$ from $\Pi^0_1$ closed sets to *overt* closures $K_e = \overline{\{n\alpha \bmod 1 : n \in W_e\}}$ remains open. |
| **D.** Operator-norm convergence $T_N \to P_0$ on $L^2(E^2(\mathbb{R}))$, or strong convergence $T_N \to P_0$ on $L^\infty(E^2(\mathbb{R}))$. | **Killed (False)** | On $L^2$, $\|T_N - P_0\|_{L^2 \to L^2} = 1$ for every $N \ge 1$ (Theorem 3(2)). On $L^\infty$, let $U \subset E^2(\mathbb{R})$ be an open set of Haar measure $\mu_{E^2}(U) \le 1/2$ containing the countable set $\{(-mP, -m^2 P) : m \ge 1\}$. For every $N \ge 1$, there exists a nonempty open neighborhood $B_N$ of $(O, O)$ such that $(x - mP, y - m^2 P) \in U$ for all $(x, y) \in B_N$ and $1 \le m \le N$; hence $(T_N \mathbf{1}_U)(x, y) = 1$ on the positive-measure set $B_N$ while $P_0 \mathbf{1}_U \le 1/2$, giving $\|(T_N - P_0)\mathbf{1}_U\|_{L^\infty} \ge 1/2$ for all $N \ge 1$. |
| **E.** Unconditional polynomial Sobolev decay $\|T_N - P_0\|_{H^s \to L^2} \ll_s N^{-\delta_s}$ using only earlier elliptic-logarithm bounds of David (1995) ($\log |\Lambda| \ge -C \log B (\log \log B)^3$). | **Killed (Insufficient)** | The extra $(\log \log B)^3$ factor in David (1995) weakens $\|q\alpha\|_{\mathbb{T}}$ from $q^{-\kappa}$ to $\exp(-C \log q (\log \log q)^3)$, which breaks the polynomial lower bound $r \gg M^{-1} N^{1/\kappa}$ in Dirichlet spacing and yields only sub-polynomial decay. **Rescued in Theorem 3(3)** by invoking the optimal linear-in-$\log B$ bound of David–Hirata-Kohno (2009, Theorem 1.2). |

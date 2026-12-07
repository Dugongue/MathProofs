# Wave 7, Chapter 1: Coding Theory, Algebraic-Geometry (Goppa) Codes, and Error-Correcting Bounds on $E(\mathbb F_p)$ and Mod-$p$ Manin $R$-Class Traces

Let $E \colon y^2 = x^3 - 2$ be the elliptic curve over $\mathbb Q$ with rational point $P = (3, 5)$ of infinite order, and let $(Y, a, i, A)$ be the fixed smooth projective geometrically simply connected variety over $\mathbb Q$, rational anchor $a \in Y(\mathbb Q)$, closed embedding $i \colon E^2 \hookrightarrow Y$, and polarization $A = \mathcal O_{\mathbb P^m}(1) \boxtimes \mathcal O_D(b)$ ($b \ge 3$) constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (§8 and Appendix). Denote by $S_{\mathrm{bad}}$ the finite set of primes (containing $2$ and $3$) removed when spreading out the smooth projective model of $(Y, a, Z, i, A)$ in `EightManinClassTheorems/EightManinClassTheorems.md` §8. For every good prime $p \notin S_{\mathrm{bad}}$, let $P_p \in E(\mathbb F_p)$ be the reduction of $P$, let $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$, and let $M_p = N_p / \gcd(N_p, 2)$. By `EightManinClassTheorems/EightManinClassTheorems.md` §8, the trace of the bounded-degree Manin $R$-class $U_a^{\le 2}$ on the arithmetic slice $i(E_{\mathbb F_p}^2)$ is exactly
$$S_p = \bigl\{(n P_p,\, n^2 P_p) : n \in \mathbb Z\bigr\} \subset \langle P_p \rangle^2 \subset E(\mathbb F_p)^2,$$
and the doubled-code arithmetic interpretation recovers the cyclic ring $R_p = \mathbb Z/M_p\mathbb Z$.

---

## Theorem 1 (Exact MDS / Near-MDS Dichotomy, Covering Radius, and Composite Breakdown for Parity-Check Codes on Mod-$p$ Manin $R$-Class Traces)

### Statement

For every good prime $p \notin S_{\mathrm{bad}}$ with $N_p \ge 4$, identify $\langle P_p \rangle \cong \mathbb Z/N_p\mathbb Z$ via $n P_p \leftrightarrow n \bmod N_p$, and let $H_p \in M_{3 \times N_p}(\mathbb Z/N_p\mathbb Z)$ be the matrix whose columns are the projective lifts $(1, n, n^2)^T$ ($n = 0, 1, \dots, N_p - 1$) of the mod-$p$ Manin trace $S_p$. Define the $\mathbb Z/N_p\mathbb Z$-linear code
$$C_{\mathrm{ring}}(S_p) := \ker(H_p) \subseteq (\mathbb Z/N_p\mathbb Z)^{N_p},$$
equipped with the Hamming metric $d_H$. Then the following hold:

1. **Prime MDS regime.** If $N_p = \ell \ge 5$ is prime, then $C(S_p) := C_{\mathrm{ring}}(S_p)$ is a cyclic $[\ell, \ell - 3, 4]_\ell$ **MDS code** over $\mathbb F_\ell$, dual to the $[\ell, 3, \ell - 2]_\ell$ Reed–Solomon evaluation code of polynomials of degree $\le 2$ over $\mathbb F_\ell$. Its weight distribution is given by $A_0 = 1$, $A_1 = A_2 = A_3 = 0$, and
   $$A_w = \binom{\ell}{w}(\ell - 1)\sum_{j=0}^{w-4} (-1)^j \binom{w-1}{j} \ell^{w-4-j} \qquad (4 \le w \le \ell).$$
   Its covering radius is **exactly** $\rho(C(S_p)) = 3$, and its deep-hole cosets (cosets at maximum Hamming distance $3$ from $C(S_p)$) are precisely the $\ell - 1$ cosets with syndromes $(0, 0, c)^T$ ($c \in \mathbb F_\ell^\times$), corresponding to the unique point at infinity $(0 : 0 : 1)$ of the projective closure of the Manin parabola $S_p$.
2. **Composite breakdown.** If $N_p \ge 4$ is composite, then the minimum Hamming distance drops sharply to $d_H(C_{\mathrm{ring}}(S_p)) = 2$, with exact weight-$2$ codeword count
   $$A_2\bigl(C_{\mathrm{ring}}(S_p)\bigr) = \frac{N_p}{2} \sum_{\substack{d \mid N_p \\ d < N_p}} (d - 1)\,\varphi(N_p / d) > 0.$$
   When $N_p = 2\ell$ with $\ell \ge 5$ prime, passing from $S_p$ to the doubled-code ring $R_p = \mathbb Z/M_p\mathbb Z = \mathbb F_\ell$ of `EightManinClassTheorems/EightManinClassTheorems.md` §8 restores the exact $[\ell, \ell - 3, 4]_\ell$ MDS code.
3. **Unconditional realization of all regimes.** For every sufficiently large integer $N$, there exists a good prime $p \notin S_{\mathrm{bad}}$ with $N_p = N$. In particular, infinitely many good primes realize the prime MDS regime $N_p = \ell$, infinitely many realize the composite breakdown $d_H = 2$, and infinitely many realize the doubled-code MDS recovery $N_p = 2\ell$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` §8 and Appendix (mod-$p$ trace $S_p = \{(nP_p, n^2 P_p)\}$, doubled-code ring $\mathbb Z/M_p\mathbb Z$, and good-reduction spreading out).
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30** (1988), 226–237, Proposition 10 (primitive prime divisors of elliptic divisibility denominators).
- Classical coding theory of MDS codes, Reed–Solomon duality, and covering radius of affine conic parity-check codes (MacWilliams–Sloane, *The Theory of Error-Correcting Codes*, Ch. 11).

### Proof

**Part 1 (Prime MDS regime).** Assume $N_p = \ell \ge 5$ is prime, so $\mathbb Z/N_p\mathbb Z = \mathbb F_\ell$. Any three distinct columns of $H_p$, indexed by distinct $a, b, c \in \mathbb F_\ell$, form the $3 \times 3$ Vandermonde matrix
$$\begin{pmatrix} 1 & 1 & 1 \\ a & b & c \\ a^2 & b^2 & c^2 \end{pmatrix},$$
whose determinant $(b-a)(c-a)(c-b)$ is nonzero in $\mathbb F_\ell$. Hence $\operatorname{rank}(H_p) = 3$, so $\dim_{\mathbb F_\ell} C(S_p) = \ell - 3$. Since every $3$ columns are linearly independent and any $4$ columns are linearly dependent (as $\operatorname{rank}(H_p) = 3$ and $\ell \ge 4$), the minimum distance is $d_H(C(S_p)) = 4 = \ell - (\ell - 3) + 1$, so $C(S_p)$ is an $[\ell, \ell - 3, 4]_\ell$ MDS code. Under the cyclic shift $n \mapsto n + 1$ of $\mathbb F_\ell$, each column transforms as
$$\begin{pmatrix} 1 \\ n+1 \\ (n+1)^2 \end{pmatrix} = \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & 0 \\ 1 & 2 & 1 \end{pmatrix} \begin{pmatrix} 1 \\ n \\ n^2 \end{pmatrix}.$$
Since the $3 \times 3$ lower-triangular matrix is invertible over $\mathbb F_\ell$, the kernel $\ker(H_p) = C(S_p)$ is invariant under the cyclic shift, so $C(S_p)$ is cyclic. Its dual $C(S_p)^\perp = \operatorname{rowsp}(H_p)$ consists of the evaluations $\{(c_0 + c_1 n + c_2 n^2)_{n \in \mathbb F_\ell} : c_0, c_1, c_2 \in \mathbb F_\ell\}$, which is the $[\ell, 3, \ell - 2]_\ell$ Reed–Solomon code.

For the weight enumerator, fix any subset $I \subseteq \mathbb F_\ell$ of size $w$ with $4 \le w \le \ell$. For any $J \subseteq I$, let $N(J)$ be the number of codewords in $C(S_p)$ supported inside $J$, and let $E(I)$ be the number supported on all of $I$. Because every three columns are linearly independent, $N(J) = \ell^{|J|-3}$ for $|J| \ge 3$, while $N(J) = 1$ for $|J| \le 3$. By inclusion-exclusion and the identity $\sum_{r=0}^w (-1)^{w-r}\binom{w}{r} = 0$,
$$E(I) = \sum_{J \subseteq I} (-1)^{w - |J|} N(J) = \sum_{r=4}^w (-1)^{w-r}\binom{w}{r}(\ell^{r-3} - 1).$$
Substituting $\ell^{r-3} - 1 = (\ell - 1)\sum_{i=0}^{r-4} \ell^i$ and setting $j = w - 4 - i$, the coefficient of $(\ell - 1)\ell^{w-4-j}$ is
$$\sum_{r = w - j}^w (-1)^{w-r}\binom{w}{r} = \sum_{t=0}^j (-1)^t \binom{w}{t} = (-1)^j \binom{w-1}{j},$$
where the final equality follows by telescoping $\binom{w}{t} = \binom{w-1}{t} + \binom{w-1}{t-1}$. Summing $E(I)$ over all $\binom{\ell}{w}$ subsets $I$ of size $w$ yields the stated formula for $A_w$.

For the covering radius $\rho(C(S_p))$, recall that $\rho(C(S_p))$ is the smallest integer $t$ such that every syndrome $s = (s_0, s_1, s_2)^T \in \mathbb F_\ell^3$ is a linear combination of at most $t$ columns of $H_p$. Since $\operatorname{rank}(H_p) = 3$, any three columns span $\mathbb F_\ell^3$, so $\rho(C(S_p)) \le 3$. We classify the minimum weight $w(s)$ of a coset with syndrome $s \ne 0$:

- **Case $s_0 = 0, s_1 = 0, s_2 \ne 0$.** Suppose $(0, 0, s_2)^T = \alpha(1, a, a^2)^T + \beta(1, b, b^2)^T$ with $\alpha, \beta \in \mathbb F_\ell$ and $a, b \in \mathbb F_\ell$. The first coordinate gives $\beta = -\alpha$, and the second gives $\alpha(a - b) = 0$. Since $s_2 \ne 0$, we must have $\alpha \ne 0$, hence $a = b$, which forces $s_2 = \alpha(a^2 - b^2) = 0$, a contradiction. Thus $w(s) = 3$.
- **Case $s_0 = 0, s_1 \ne 0$.** Since $\ell$ is odd, we may choose $a \in \mathbb F_\ell$ with $2a \ne s_2/s_1$ and set $b = s_2/s_1 - a$. Then $a \ne b$ and $a + b = s_2/s_1$. Setting $\alpha = s_1/(a - b)$ and $\beta = -\alpha$ gives $\alpha(1, a, a^2)^T + \beta(1, b, b^2)^T = (0, s_1, s_2)^T$, so $w(s) = 2$.
- **Case $s_0 \ne 0$.** Rescaling $s$ by $s_0^{-1}$, assume $s_0 = 1$. If $s_2 = s_1^2$, then $s = (1, s_1, s_1^2)^T$ is a column of $H_p$, so $w(s) = 1$. If $s_2 \ne s_1^2$, set $c = 4(s_2 - s_1^2) \in \mathbb F_\ell^\times$. Because $\ell \ge 5$, we have $|\mathbb F_\ell^\times| = \ell - 1 \ge 4 > 2$, so there exists $t \in \mathbb F_\ell^\times$ with $t^2 \ne -c$. Define $v = (t + c/t)/2 \in \mathbb F_\ell^\times$ and $u = (t - c/t)/2 \in \mathbb F_\ell$. Then $v^2 - u^2 = c$, so $u^2 + c = v^2 \ne 0$. Put $e_1 = u + 2s_1$ and $e_2 = e_1 s_1 - s_2$. The quadratic $T^2 - e_1 T + e_2$ has discriminant $e_1^2 - 4e_2 = (e_1 - 2s_1)^2 + 4(s_2 - s_1^2) = u^2 + c = v^2 \ne 0$, so it has two distinct roots $a, b \in \mathbb F_\ell$. Solving the nonsingular $2 \times 2$ linear system $\alpha + \beta = 1$, $\alpha a + \beta b = s_1$ yields $\alpha, \beta \in \mathbb F_\ell$, and using $a^2 = e_1 a - e_2$ and $b^2 = e_1 b - e_2$ gives
  $$\alpha a^2 + \beta b^2 = e_1(\alpha a + \beta b) - e_2(\alpha + \beta) = e_1 s_1 - e_2 = s_2.$$
  Hence $s = \alpha(1, a, a^2)^T + \beta(1, b, b^2)^T$ has $w(s) = 2$.

Therefore $\rho(C(S_p)) = 3$, and the deep-hole cosets are precisely those with syndromes $(0, 0, c)^T$ ($c \in \mathbb F_\ell^\times$).

**Part 2 (Composite breakdown).** Suppose $N_p \ge 4$ is composite. No nonzero codeword of $C_{\mathrm{ring}}(S_p)$ can have weight $1$: if $c_a (1, a, a^2)^T \equiv (0, 0, 0)^T \pmod{N_p}$, then the first entry forces $c_a \equiv 0 \pmod{N_p}$. A weight-$2$ codeword supported on an unordered pair $\{a, b\} \subset \mathbb Z/N_p\mathbb Z$ ($a \ne b$) with nonzero entries $c_a, c_b \in \mathbb Z/N_p\mathbb Z$ satisfies
$$c_a + c_b \equiv 0, \qquad a c_a + b c_b \equiv 0, \qquad a^2 c_a + b^2 c_b \equiv 0 \pmod{N_p}.$$
The first congruence gives $c_b = -c_a$, turning the second into $(a - b) c_a \equiv 0 \pmod{N_p}$, which automatically implies the third congruence $(a + b)(a - b) c_a \equiv 0 \pmod{N_p}$. For each $a \in \mathbb Z/N_p\mathbb Z$ and each nonzero difference $h = b - a \in \{1, \dots, N_p - 1\}$, the number of nonzero $c_a \in \mathbb Z/N_p\mathbb Z$ with $h c_a \equiv 0 \pmod{N_p}$ is $\gcd(h, N_p) - 1$. Dividing by $2$ to account for unordered pairs $\{a, b\}$, the exact number of weight-$2$ codewords is
$$A_2\bigl(C_{\mathrm{ring}}(S_p)\bigr) = \frac{N_p}{2} \sum_{h=1}^{N_p - 1} \bigl(\gcd(h, N_p) - 1\bigr) = \frac{N_p}{2} \sum_{\substack{d \mid N_p \\ d < N_p}} (d - 1)\,\varphi(N_p / d).$$
Since $N_p$ is composite, it has a proper divisor $d > 1$, so $A_2 > 0$ and $d_H(C_{\mathrm{ring}}(S_p)) = 2$. When $N_p = 2\ell$ with $\ell \ge 5$ prime, the doubled-code ring $R_p = \mathbb Z/M_p\mathbb Z$ has $M_p = \ell$, so the parity-check matrix over $R_p = \mathbb F_\ell$ with columns $(1, m, m^2)^T$ ($m \in \mathbb F_\ell$) coincides with $H_p$ in Part 1 and yields the $[\ell, \ell - 3, 4]_\ell$ MDS code.

**Part 3 (Unconditional realization).** By Silverman's primitive divisor theorem (Silverman 1988, Proposition 10), for every sufficiently large integer $N$, the denominator of $x(NP)$ on an integral minimal Weierstrass model of $E$ has a primitive prime divisor $p$ (dividing the denominator of $x(NP)$ and dividing no denominator of $x(jP)$ for $1 \le j < N$). Each bad prime in the finite set $S_{\mathrm{bad}}$ can be primitive for at most one index $N$, so for all sufficiently large $N$, every such primitive prime $p$ satisfies $p \notin S_{\mathrm{bad}}$. At a good prime $p$, divisibility of the denominator of $x(jP)$ by $p$ is equivalent to $jP_p = O$ in $E(\mathbb F_p)$, whence $N_p = N$. Taking $N$ to range over sufficiently large primes $\ell$, sufficiently large composite integers, and sufficiently large doubled primes $2\ell$ establishes all three claims. $\square$

### Why New

This theorem translates the mod-$p$ Manin $R$-class trace $S_p = \{(nP_p, n^2 P_p)\}$ of `EightManinClassTheorems/EightManinClassTheorems.md` §8 into a canonical family of parity-check codes, establishing a sharp prime-versus-composite dichotomy ($d_H = 4$ MDS vs. $d_H = 2$ with an exact divisor-sum formula for $A_2$), pinning down the exact covering radius $\rho = 3$ and all $\ell - 1$ deep-hole cosets, and showing that the doubled-code ring construction of §8 acts as an exact MDS-recovery mechanism when $N_p = 2\ell$.

### Weakest Step

The realization of all regimes in Part 3 relies on Silverman's primitive divisor theorem, which is effective in principle but does not give an explicit density of good primes $p$ realizing prime $N_p = \ell$ versus composite $N_p$ among all primes up to $X$.

---

## Theorem 2 (Exact MDS vs. Near-MDS Dichotomy and Duality for Elliptic Goppa Codes on the Manin Orbit $\langle P_p \rangle \subset E(\mathbb F_p)$)

### Statement

Let $E \colon y^2 = x^3 - 2$ and $P = (3, 5)$. Let $p \ge 5$ be any prime of good reduction for $E$ (in particular, any $p \notin S_{\mathrm{bad}}$, where $\langle P_p \rangle$ is the first-coordinate projection of the mod-$p$ Manin $R$-class trace $S_p$) such that $N_p := \operatorname{ord}_{E(\mathbb F_p)}(P_p) \ge 4$. Set $n_p := N_p - 1$, let $D_p := \sum_{j=1}^{N_p - 1} (j P_p)$ be the reduced effective divisor supported on $\langle P_p \rangle \setminus \{O\}$, and for each integer $1 \le m \le n_p - 1$ let
$$C_L(D_p, mO) := \bigl\{\bigl(f(P_p), f(2P_p), \dots, f((N_p - 1)P_p)\bigr) : f \in L(mO)\bigr\} \subseteq \mathbb F_p^{n_p}$$
be the functional elliptic algebraic-geometry (Goppa) code over $\mathbb F_p$. Then:

1. **Exact parameters and MDS / near-MDS dichotomy.** The code $C_L(D_p, mO)$ has length $n_p$, dimension $k = m$, and exact minimum Hamming distance
   $$d_H\bigl(C_L(D_p, mO)\bigr) = \begin{cases} n_p - m + 1 \text{ (MDS)} & \text{if } m = 1, \text{ or } (m = n_p - 1 \text{ and } N_p \text{ is odd}), \\ n_p - m \text{ (near-MDS)} & \text{if } 2 \le m \le n_p - 2, \text{ or } (m = n_p - 1 \text{ and } N_p \text{ is even}). \end{cases}$$
   In particular, $C_L(D_p, mO)$ always satisfies $R + \delta \in \{1,\, 1 + 1/n_p\}$.
2. **Duality and explicit weight-$1$ mechanism.** When $N_p$ is odd, the dual code $C_L(D_p, mO)^\perp = C_\Omega(D_p, mO)$ is monomially equivalent to $C_L(D_p, (n_p - m)O)$. When $N_p$ is even, $D_p \sim (N_p - 2)O + T_2$ where $T_2 = (N_p/2)P_p \in E(\mathbb F_p)[2] \setminus \{O\}$; at $m = n_p - 1$, the unique (up to scalar) differential in $\Omega((N_p - 2)O - D_p)$ is regular at $T_2$, forcing the standard basis vector $e_{T_2}$ to lie in $C_L(D_p, (n_p - 1)O)$ and causing the drop from $d_H = 2$ to $d_H = 1$.
3. **Supersingular vs. ordinary length dichotomy and unconditional realization.** For every supersingular prime $p \equiv 2 \pmod 3$ ($p \ge 5$), the group $E(\mathbb F_p) \cong \mathbb Z/(p + 1)\mathbb Z$ is cyclic, so $n_p + 1 \mid p + 1$ and $n_p \le p$. Consequently, every prime $p \ge 5$ with $n_p > p$ has ordinary reduction $p \equiv 1 \pmod 3$, and yields near-MDS codes (and an MDS code at $m = n_p - 1$ when $N_p$ is odd) over $\mathbb F_p$ of length strictly exceeding the affine Reed–Solomon limit $p$; this occurs explicitly at $p = 13$, where $N_{13} = |E(\mathbb F_{13})| = 19$ and $n_{13} = 18 > p + 1$. Furthermore, by Silverman's primitive divisor theorem, both the odd-$N_p$ (MDS at $m = n_p - 1$) and even-$N_p$ (near-MDS at $m = n_p - 1$) regimes occur for infinitely many good primes $p \notin S_{\mathrm{bad}}$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` §8 (orbit $\langle P_p \rangle$ of $P = (3,5)$ on $E \colon y^2 = x^3 - 2$ in good reductions, Silverman's primitive divisor theorem).
- Algebraic-geometry (Goppa) codes on elliptic curves, Riemann–Roch and residue duality (Stichtenoth, *Algebraic Function Fields and Codes*, Ch. 2; Tsfasman–Vlăduţ–Nogin, *Algebraic Geometric Codes: Basic Notions*, §4.1).
- Arithmetic of CM elliptic curves $y^2 = x^3 - D$ over $\mathbb F_p$ and the Weil pairing (Silverman, *The Arithmetic of Elliptic Curves*, Ch. III & V).

### Proof

**Part 1 (Parameters and exact MDS / near-MDS dichotomy).** Since $E_{\mathbb F_p}$ has genus $g = 1$ and $1 \le m < n_p = \deg(D_p)$, the Riemann–Roch theorem gives $\dim_{\mathbb F_p} L(mO) = m + 1 - 1 = m$. The kernel of the evaluation map $\operatorname{ev}_{D_p} \colon L(mO) \to \mathbb F_p^{n_p}$ is $L(mO - D_p) = \{0\}$ because $\deg(mO - D_p) = m - n_p < 0$. Thus $k = \dim_{\mathbb F_p} C_L(D_p, mO) = m$.

Every nonzero $f \in L(mO)$ has at most $m$ zeros in $E(\overline{\mathbb F}_p)$ counted with multiplicity, so $\operatorname{wt}(\operatorname{ev}_{D_p}(f)) \ge n_p - m$. Combined with the Singleton bound $d_H \le n_p - k + 1 = n_p - m + 1$, we have $d_H(C_L(D_p, mO)) \in \{n_p - m,\, n_p - m + 1\}$. Equality $d_H = n_p - m$ holds if and only if there exists a nonzero $f \in L(mO)$ having $m$ distinct zeros $Q_1, \dots, Q_m \in \operatorname{supp}(D_p)$, i.e., $\operatorname{div}(f) = Q_1 + \cdots + Q_m - mO$. By Abel's theorem on the elliptic curve $E_{\mathbb F_p}$, a degree-$0$ divisor $\sum_{r=1}^m (Q_r - O)$ is principal if and only if $\sum_{r=1}^m Q_r = O$ in $E(\mathbb F_p)$. Writing $Q_r = j_r P_p$ with distinct $j_r \in S := (\mathbb Z/N_p\mathbb Z) \setminus \{0\}$, we obtain the exact equivalence:
$$d_H\bigl(C_L(D_p, mO)\bigr) = n_p - m \quad \Longleftrightarrow \quad \exists\, I \subseteq S \text{ with } |I| = m \text{ and } \sum_{j \in I} j \equiv 0 \pmod{N_p}.$$

Set $N = N_p \ge 4$. We determine completely the pairs $(N, m)$ ($1 \le m \le N - 2$) for which such a zero-sum subset $I \subseteq S$ exists:

- **$m = 1$.** Every singleton $\{j\} \subset S$ has $j \not\equiv 0 \pmod N$. No such $I$ exists, so $d_H = n_p = n_p - 1 + 1$ (MDS).
- **$m = 2$.** Since $N \ge 4$, we have $1 \not\equiv N - 1 \pmod N$, so $I = \{1, N - 1\} \subset S$ has size $2$ and sum $0 \pmod N$. Hence $d_H = n_p - 2$ (near-MDS).
- **$m = N - 2$.** Any subset $I \subset S$ of size $N - 2$ has the form $I = S \setminus \{a\}$ for some $a \in S$, with sum
  $$\sum_{j \in S \setminus \{a\}} j \equiv \frac{N(N - 1)}{2} - a \pmod N.$$
  If $N$ is odd, then $N(N - 1)/2 \equiv 0 \pmod N$, so this sum is $-a \not\equiv 0 \pmod N$ for all $a \in S$; hence no such $I$ exists and $d_H = 2 = n_p - m + 1$ (MDS). If $N$ is even, then $N(N - 1)/2 \equiv N/2 \pmod N$, so taking $a = N/2 \in S$ gives a zero-sum subset $I = S \setminus \{N/2\}$ of size $N - 2$, whence $d_H = 1 = n_p - m$ (near-MDS).
- **$3 \le m \le N - 3$ (which implies $N \ge 6$).** We show that a zero-sum subset $I \subset S$ of size $m$ always exists.
  - *Subcase $m$ even:* Partition the non-involution elements of $S$ into $\lfloor (N - 1)/2 \rfloor$ disjoint pairs $P_x = \{x, N - x\}$ ($1 \le x < N/2$), each summing to $0 \pmod N$. Since $m \le N - 3 < N - 1$ is even, we have $m/2 \le \lfloor (N - 1)/2 \rfloor$, so the union of any $m/2$ pairs $P_x$ is a zero-sum subset of size $m$.
  - *Subcase $m$ odd and $N$ even:* Set $m' = N - 1 - m$; then $m'$ is even and $2 \le m' \le N - 4$. Since $N \ge 6$, $1 < N/2 - 1$, so $J_0 = \{1, N/2 - 1\} \subset S$ has size $2$ and sum $N/2$. The pairs $P_x = \{x, N - x\}$ for $2 \le x \le N/2 - 2$ are pairwise disjoint, disjoint from $J_0$, and number $(N - 6)/2 \ge (m' - 2)/2$. Let $J$ be the union of $J_0$ and any $(m' - 2)/2$ such pairs $P_x$; then $|J| = m'$ and $\sum_{j \in J} j \equiv N/2 \pmod N$. Since $\sum_{j \in S} j \equiv N/2 \pmod N$, the complement $I = S \setminus J$ has size $m$ and sum $0 \pmod N$.
  - *Subcase $m$ odd and $N$ odd:* Here $N \ge 7$ and $\sum_{j \in S} j \equiv 0 \pmod N$, so $I \subset S$ of size $m$ has sum $0 \pmod N$ if and only if $S \setminus I$ of size $N - 1 - m$ does. Replacing $m$ by $r := \min(m, N - 1 - m)$ if necessary, we have $r$ odd and $3 \le r \le (N - 1)/2$. The triple $T = \{1, 2, N - 3\} \subset S$ consists of three distinct elements (since $N \ge 7$) with sum $0 \pmod N$, and is disjoint from all pairs $P_x = \{x, N - x\}$ with $4 \le x \le (N - 1)/2$. There are $(N - 1)/2 - 3 = (N - 7)/2$ such pairs. Because $r \le (N - 1)/2$ and $N \ge 7$, we have $r \le N - 4$, so $(r - 3)/2 \le (N - 7)/2$. Taking the union of $T$ and any $(r - 3)/2$ such pairs $P_x$ produces a zero-sum subset of size $r$, and taking its complement in $S$ if $r = N - 1 - m$ produces a zero-sum subset of size $m$.

This proves the exact MDS / near-MDS dichotomy in all cases.

**Part 2 (Duality and weight-$1$ mechanism).** By the residue theorem on $E_{\mathbb F_p}$, the dual code is $C_L(D_p, mO)^\perp = C_\Omega(D_p, mO) = \{(\operatorname{res}_{jP_p}(\eta))_{j=1}^{N_p - 1} : \eta \in \Omega(mO - D_p)\}$. Let $\omega = dx/(2y)$ be the invariant differential on $E_{\mathbb F_p}$, which satisfies $\operatorname{div}(\omega) = 0$.

When $N_p$ is odd, $\sum_{j=1}^{N_p - 1} j P_p = \frac{N_p(N_p - 1)}{2} P_p = O$, so by Abel's theorem $D_p - (N_p - 1)O = \operatorname{div}(h)$ for some $h \in \mathbb F_p(E)^\times$. Setting $\eta_0 = \omega / h$, we have $\operatorname{div}(\eta_0) = (N_p - 1)O - D_p$, so $\eta_0$ has simple poles at each $jP_p$ with nonzero residues $c_j = \operatorname{res}_{jP_p}(\eta_0) \in \mathbb F_p^\times$. Writing any $\eta \in \Omega(mO - D_p)$ as $\eta = f \eta_0$, we have $\operatorname{div}(f) = \operatorname{div}(\eta) - \operatorname{div}(\eta_0) \ge -(n_p - m)O$, i.e., $f \in L((n_p - m)O)$, and $\operatorname{res}_{jP_p}(\eta) = c_j f(jP_p)$. Thus $C_L(D_p, mO)^\perp$ is monomially equivalent to $C_L(D_p, (n_p - m)O)$.

When $N_p$ is even, $\sum_{j=1}^{N_p - 1} j P_p = (N_p/2)P_p = T_2 \in E(\mathbb F_p)[2] \setminus \{O\}$, so $D_p - (N_p - 2)O - T_2 = \operatorname{div}(h)$ for some $h \in \mathbb F_p(E)^\times$. Then $\eta_1 := \omega / h$ has divisor $\operatorname{div}(\eta_1) = (N_p - 2)O + T_2 - D_p$, which shows that $\eta_1 \in \Omega((N_p - 2)O - D_p)$ and that $\eta_1$ is regular at $T_2$ (so $\operatorname{res}_{T_2}(\eta_1) = 0$). Since $\dim_{\mathbb F_p} C_\Omega(D_p, (N_p - 2)O) = n_p - (n_p - 1) = 1$, $\eta_1$ spans $\Omega((N_p - 2)O - D_p)$. Every codeword in $C_L(D_p, (N_p - 2)O)^\perp$ therefore vanishes at the $T_2$-coordinate, which means $e_{T_2} \in C_L(D_p, (N_p - 2)O)$.

**Part 3 (Supersingular vs. ordinary length dichotomy and realization).** Let $p \ge 5$ be a prime with $p \equiv 2 \pmod 3$. Then $\gcd(3, p - 1) = 1$, so $x \mapsto x^3$ is a bijection on $\mathbb F_p$. Hence the map $(x, y) \mapsto (x^3 - 2, y)$ shows that as $x$ ranges over $\mathbb F_p$, $x^3 - 2$ ranges bijectively over $\mathbb F_p$, taking $0$ once and each nonzero square $(p - 1)/2$ times, giving $|E(\mathbb F_p)| = 1 + 1 + 2 \cdot \frac{p - 1}{2} = p + 1$ (supersingular reduction). Moreover, $x^3 - 2 = 0$ has a unique root in $\mathbb F_p$, so $E(\mathbb F_p)[2] \cong \mathbb Z/2\mathbb Z$. Writing $E(\mathbb F_p) \cong \mathbb Z/d_1\mathbb Z \times \mathbb Z/d_2\mathbb Z$ with $d_1 \mid d_2$, the Weil pairing gives $d_1 \mid (p - 1)$, while $d_1^2 \mid d_1 d_2 = p + 1$ gives $d_1 \mid (p + 1)$. Hence $d_1 \mid \gcd(p - 1, p + 1) = 2$. Since $E(\mathbb F_p)[2] \cong \mathbb Z/2\mathbb Z$, we cannot have $2 \mid d_1$, so $d_1 = 1$ and $E(\mathbb F_p) \cong \mathbb Z/(p + 1)\mathbb Z$ is cyclic. Thus $N_p = n_p + 1$ divides $p + 1$, forcing $n_p \le p$.

Consequently, any good prime $p \ge 5$ with $n_p > p$ must satisfy $p \equiv 1 \pmod 3$. At $p = 13$, the cubes modulo $13$ are $0$ (attained once) and $1, 5, 8, 12$ (each attained three times); subtracting $2$ yields $11, 12, 3, 6, 10 \pmod{13}$, of which $12, 3, 10$ are nonzero squares modulo $13$ (since $5^2 \equiv 12$, $4^2 \equiv 3$, $6^2 \equiv 10$). Thus $|E(\mathbb F_{13})| = 1 + 3 \cdot 3 \cdot 2 = 19$. Since $19$ is prime and $P_{13} = (3, 5) \ne O$, we obtain $N_{13} = 19$ and $n_{13} = 18 > 14 = p + 1$. Finally, Silverman's primitive divisor theorem (as in Theorem 1, Part 3) supplies infinitely many good primes $p \notin S_{\mathrm{bad}}$ with odd $N_p$ and infinitely many with even $N_p$. $\square$

### Why New

While general elliptic AG codes are known to be either MDS or near-MDS via Abel's theorem, this theorem solves the resulting zero-sum subset problem completely and explicitly on the punctured cyclic Manin orbit $\langle P_p \rangle \setminus \{O\}$ for all $N_p \ge 4$ and all dimensions $1 \le m \le N_p - 2$, links the parity-controlled MDS boundary $m = n_p - 1$ to an explicit $2$-torsion regularity mechanism in the dual differential code, and proves the exact cyclic supersingular length barrier $n_p \le p$ for $E \colon y^2 = x^3 - 2$.

### Weakest Step

As in Theorem 1, showing unconditionally that infinitely many good primes $p \equiv 1 \pmod 3$ satisfy $n_p > p + 1$ (beyond the explicit instance $p = 13$ and the Hasse bound $n_p \le p + 2\sqrt{p}$) would require quantitative lower bounds on $\operatorname{ord}_{E(\mathbb F_p)}(P_p)$ for ordinary primes, which remains open in full generality (related to the elliptic Artin conjecture).

---

## Theorem 3 (Exact Four-Level Arithmetical Hierarchy of Coding-Theoretic Properties on the Fixed Smooth Proper Manin Incidence Family)

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family over $E^2$ from `EightManinClassTheorems/EightManinClassTheorems.md` §1 (isomorphic over $E^2$ to $E^{2d} \times E^2$, with fibres translates of one connected abelian subvariety), satisfying over *every* field $K/\mathbb Q$:
$$L_{eP, nP}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing \quad \Longleftrightarrow \quad n \in W_e \qquad (e, n \in \mathbb N),$$
where $(W_e)_{e \ge 0}$ is a standard effective enumeration of all computably enumerable subsets of $\mathbb N$. Fix the explicit computable bijection $\iota \colon \bigsqcup_{m \ge 1} \mathbb F_2^m \xrightarrow{\sim} \mathbb N$ given by
$$\iota\bigl(m,\, (v_0, \dots, v_{m-1})\bigr) := 2^m - 2 + \sum_{j=0}^{m-1} v_j 2^j.$$
For each parameter $e \in \mathbb N$ and each block length $m \ge 1$, define the **Manin-incidence binary linear code** of length $m$:
$$C_{e, m} := \operatorname{span}_{\mathbb F_2}\bigl\{v \in \mathbb F_2^m : L_{eP, \iota(m, v)P}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing\bigr\} \subseteq \mathbb F_2^m,$$
which is independent of the field $K/\mathbb Q$. Set $k_{e, m} := \dim_{\mathbb F_2}(C_{e, m})$ and $d_{e, m} := d_H(C_{e, m})$ (with the standard convention $d_H(\{0\}) = \infty$). Then under computable many-one reductions:

1. **Uniform minimum-distance guarantee ($\Pi^0_1$-complete).** For every fixed integer $d_0 \ge 2$, the set
   $$\mathcal D_{\ge d_0} := \bigl\{e \in \mathbb N : \forall m \ge 1,\; d_{e, m} \ge d_0\bigr\}$$
   is $\Pi^0_1$-complete (and remains $\Pi^0_1$-complete when restricted to indices $e$ for which $C_{e, m} \ne \{0\}$ for all $m \ge d_0$).
2. **Unbounded dimension ($\Pi^0_2$-complete).** The set
   $$\mathcal U_{\mathrm{dim}} := \bigl\{e \in \mathbb N : \sup_{m \ge 1} k_{e, m} = \infty\bigr\}$$
   is $\Pi^0_2$-complete.
3. **Positive upper asymptotic rate ($\Sigma^0_3$-complete) and unbounded minimum distance ($\Pi^0_3$-complete).** The sets
   $$\mathcal R_{>0} := \left\{e \in \mathbb N : \limsup_{m \to \infty} \frac{k_{e, m}}{m} > 0\right\}, \qquad \mathcal U_{\mathrm{dist}} := \bigl\{e \in \mathbb N : \forall D \ge 1\; \exists m \ge 1\; (C_{e, m} \ne \{0\} \land d_{e, m} \ge D)\bigr\}$$
   are $\Sigma^0_3$-complete and $\Pi^0_3$-complete, respectively.
4. **Asymptotic goodness / Gilbert–Varshamov threshold ($\Sigma^0_4$-complete).** The set
   $$\mathcal G_{\mathrm{good}} := \bigl\{e \in \mathbb N : \exists R_0, \delta_0 > 0 \text{ such that } k_{e, m} \ge R_0 m \text{ and } d_{e, m} \ge \delta_0 m \text{ for infinitely many } m\bigr\}$$
   is $\Sigma^0_4$-complete.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` §1 (the fixed smooth proper Manin incidence family $L \subset Y^N \times E^2$ enumerating $(W_e)_{e \ge 0}$ over every field $K/\mathbb Q$).
- Computability theory and the arithmetical hierarchy $\Sigma^0_n / \Pi^0_n$ (Rogers, *Theory of Recursive Functions and Effective Computability*, Ch. 14; Soare, *Turing Computability*, Ch. 4).
- Gilbert–Varshamov greedy existence bound for binary linear codes (MacWilliams–Sloane, *The Theory of Error-Correcting Codes*, Ch. 1).

### Proof

First note that $\iota$ maps $\mathbb F_2^m$ bijectively onto the integer interval $[2^m - 2,\, 2^{m+1} - 3]$, so $\iota \colon \bigsqcup_{m \ge 1} \mathbb F_2^m \to \mathbb N$ is a computable bijection. By `EightManinClassTheorems/EightManinClassTheorems.md` §1, $v \in \mathbb F_2^m$ belongs to the generating set of $C_{e, m}$ if and only if $\iota(m, v) \in W_e$, independently of $K/\mathbb Q$. Let $(W_{e, s})_{s \ge 0}$ be the standard computable stage-$s$ approximation to $W_e$ ($W_{e, 0} \subseteq W_{e, 1} \subseteq \cdots$, $\bigcup_s W_{e, s} = W_e$), and set
$$C_{e, m, s} := \operatorname{span}_{\mathbb F_2}\bigl\{v \in \mathbb F_2^m : \iota(m, v) \in W_{e, s}\bigr\}, \qquad k_{e, m, s} := \dim_{\mathbb F_2}(C_{e, m, s}), \qquad d_{e, m, s} := d_H(C_{e, m, s}).$$
Because $\mathbb F_2^m$ is finite and $C_{e, m, s}$ is an increasing chain of subspaces stabilizing to $C_{e, m}$, the sequence $k_{e, m, s}$ is computable, monotone non-decreasing in $s$, and stabilizes to $k_{e, m}$, whereas $d_{e, m, s}$ is computable, monotone non-increasing in $s$, and stabilizes to $d_{e, m}$. In particular, for any integers $K, D \ge 1$:
$$k_{e, m} \ge K \iff \exists s \in \mathbb N,\; k_{e, m, s} \ge K \quad (\Sigma^0_1), \qquad d_{e, m} \ge D \iff \forall s \in \mathbb N,\; d_{e, m, s} \ge D \quad (\Pi^0_1).$$
Throughout, we use standard computable pairing $\langle \cdot, \cdot \rangle \colon \mathbb N^2 \xrightarrow{\sim} \mathbb N$ and the $s$-$m$-$n$ theorem to pass from uniform c.e. constructions to total computable index functions.

**Part 1 ($\Pi^0_1$-completeness of $\mathcal D_{\ge d_0}$).** By the equivalence above, $e \in \mathcal D_{\ge d_0} \iff \forall m \ge 1\; \forall s \in \mathbb N\; (d_{e, m, s} \ge d_0)$, which is $\Pi^0_1$. For hardness, reduce from the $\Pi^0_1$-complete set $\overline{K} = \{i \in \mathbb N : i \notin W_i\}$. Given $i \in \mathbb N$, define $W_{f(i)}$ by enumerating $\iota(m, \mathbf{1}_m)$ (the all-ones vector of length $m$) for all $m \ge d_0$, and, if $i$ ever enters $W_i$, also enumerating $\iota(d_0, e_1)$ where $e_1 = (1, 0, \dots, 0) \in \mathbb F_2^{d_0}$. If $i \notin W_i$, then $C_{f(i), m} = \{0, \mathbf{1}_m\}$ (with $d_{f(i), m} = m \ge d_0$) for all $m \ge d_0$ and $C_{f(i), m} = \{0\}$ (with $d_{f(i), m} = \infty$) for $m < d_0$, so $f(i) \in \mathcal D_{\ge d_0}$. If $i \in W_i$, then $e_1 \in C_{f(i), d_0}$, so $d_{f(i), d_0} = 1 < d_0$ and $f(i) \notin \mathcal D_{\ge d_0}$.

**Part 2 ($\Pi^0_2$-completeness of $\mathcal U_{\mathrm{dim}}$).** We have
$$e \in \mathcal U_{\mathrm{dim}} \iff \forall K \ge 1\; \exists m \ge 1\; \exists s \in \mathbb N\; (k_{e, m, s} \ge K),$$
which is $\Pi^0_2$. For hardness, reduce from the $\Pi^0_2$-complete set $\mathrm{Inf} = \{i \in \mathbb N : W_i \text{ is infinite}\}$. Given $i \in \mathbb N$, define $W_{g(i)}$ by enumerating $\iota(x, e_1), \dots, \iota(x, e_x)$ (the standard basis of $\mathbb F_2^x$) whenever $x \ge 1$ enters $W_i$. Then $k_{g(i), x} = x$ if $x \in W_i$ and $k_{g(i), x} = 0$ if $x \notin W_i$, so $\sup_m k_{g(i), m} = \infty \iff i \in \mathrm{Inf}$.

**Part 3 ($\Sigma^0_3$-completeness of $\mathcal R_{>0}$ and $\Pi^0_3$-completeness of $\mathcal U_{\mathrm{dist}}$).** For $\mathcal R_{>0}$, note that $\limsup_{m \to \infty} k_{e, m}/m > 0$ is equivalent to
$$\exists r \ge 1\; \forall M \ge 1\; \exists m \ge M\; \exists s \in \mathbb N\; (r \cdot k_{e, m, s} \ge m),$$
which is $\Sigma^0_3$. For $\Sigma^0_3$-hardness, recall that $\mathcal A := \{i \in \mathbb N : \exists r \ge 1\; (W_i^{[r]} \text{ is infinite})\}$, where $W_i^{[r]} = \{x \in \mathbb N : \langle r, x \rangle \in W_i\}$, is $\Sigma^0_3$-complete (given any $\Sigma^0_3$ predicate $\exists r\; \forall M\; \exists y\; R(i, r, M, y)$ with $R$ computable, enumerating $\langle r, M \rangle$ whenever $\forall M' \le M\; \exists y\; R(i, r, M', y)$ yields a computable reduction to $\mathcal A$). Given $i \in \mathbb N$, define $W_{h(i)}$ as follows: whenever $\langle r, x \rangle$ with $r, x \ge 1$ enters $W_i$, set $m = 2^r(2x + 1)$ (an injection $\mathbb N_{\ge 1}^2 \to \mathbb N_{\ge 1}$) and enumerate $\iota(m, e_1), \dots, \iota(m, e_{\lceil m/r \rceil})$ into $W_{h(i)}$.
- If $i \in \mathcal A$, choose $r \ge 1$ with $W_i^{[r]}$ infinite; then for infinitely many $m = 2^r(2x + 1)$, $k_{h(i), m} = \lceil m/r \rceil \ge m/r$, so $\limsup_m k_{h(i), m}/m \ge 1/r > 0$ and $h(i) \in \mathcal R_{>0}$.
- If $i \notin \mathcal A$, fix any integer $R \ge 1$. Only finitely many $m = 2^r(2x + 1)$ with $1 \le r \le R$ have $\langle r, x \rangle \in W_i$. For all sufficiently large $m$, either $k_{h(i), m} = 0$ or $k_{h(i), m} = \lceil m/r \rceil \le \frac{m}{R+1} + 1$, whence $\limsup_m k_{h(i), m}/m \le \frac{1}{R+1}$. Letting $R \to \infty$ gives $\limsup_m k_{h(i), m}/m = 0$, so $h(i) \notin \mathcal R_{>0}$.

For $\mathcal U_{\mathrm{dist}}$, note that $C_{e, m} \ne \{0\} \iff \exists s_1\; (k_{e, m, s_1} \ge 1)$, so
$$e \in \mathcal U_{\mathrm{dist}} \iff \forall D \ge 1\; \exists m \ge 1\; \exists s_1 \in \mathbb N\; \forall s_2 \in \mathbb N\; \bigl(k_{e, m, s_1} \ge 1 \land d_{e, m, s_2} \ge D\bigr),$$
which is $\Pi^0_3$. For $\Pi^0_3$-hardness, reduce from the $\Pi^0_3$-complete set $\overline{\mathrm{Cof}} = \{i \in \mathbb N : \mathbb N \setminus W_i \text{ is infinite}\}$. Given $i \in \mathbb N$, define $W_{q(i)}$ by enumerating $\iota(m, \mathbf{1}_m)$ for every $m \ge 1$, and enumerating $\iota(m, e_1)$ whenever $m \ge 1$ enters $W_i$. Then $C_{q(i), m} \ne \{0\}$ for all $m \ge 1$, with $d_{q(i), m} = m$ if $m \notin W_i$ and $d_{q(i), m} = 1$ if $m \in W_i$. Thus $q(i) \in \mathcal U_{\mathrm{dist}} \iff \mathbb N_{\ge 1} \setminus W_i \text{ is infinite} \iff i \in \overline{\mathrm{Cof}}$.

**Part 4 ($\Sigma^0_4$-completeness of $\mathcal G_{\mathrm{good}}$).** Replacing $R_0, \delta_0 > 0$ by $1/r$ for $r \ge 1$, we have
$$e \in \mathcal G_{\mathrm{good}} \iff \exists r \ge 1\; \forall M \ge 1\; \exists m \ge M\; \exists s_1 \in \mathbb N\; \forall s_2 \in \mathbb N\; \bigl(r \cdot k_{e, m, s_1} \ge m \land r \cdot d_{e, m, s_2} \ge m\bigr),$$
which is $\Sigma^0_4$.

To prove $\Sigma^0_4$-hardness, we first establish an explicit computable Gilbert–Varshamov family of binary linear codes. For any $0 < \delta \le 1/2$, setting $t = \delta/(1 - \delta) \in (0, 1]$ gives $t^{\delta m} \le t^{\lfloor \delta m \rfloor}$ and hence
$$\sum_{j=0}^{\lfloor \delta m \rfloor} \binom{m}{j} \le t^{-\delta m} \sum_{j=0}^{\lfloor \delta m \rfloor} \binom{m}{j} t^j \le t^{-\delta m} (1 + t)^m = \bigl(\delta^{-\delta}(1 - \delta)^{-(1 - \delta)}\bigr)^m.$$
At $\delta = 1/8$, we have $\bigl(8 / 7^{7/8}\bigr)^8 = 2^{24}/7^7 = 16{,}777{,}216 / 823{,}543 < 64 = 2^6$ (since $2^{18} = 262{,}144 < 823{,}543$), so $8 / 7^{7/8} < 2^{3/4}$ and therefore
$$\sum_{j=0}^{\lfloor m/8 \rfloor} \binom{m}{j} < 2^{\frac{3}{4} m} \qquad \text{for all } m \ge 1.$$
By greedy choice of basis vectors $v_1, \dots, v_k \in \mathbb F_2^m$, if $V_{j-1} = \operatorname{span}\{v_1, \dots, v_{j-1}\}$ has minimum distance $> m/8$, then the union of Hamming balls $\bigcup_{u \in V_{j-1}} B_H(u, \lfloor m/8 \rfloor)$ has size at most $2^{j-1} \sum_{i=0}^{\lfloor m/8 \rfloor} \binom{m}{i} < 2^{j - 1 + 3m/4} \le 2^m$ whenever $j \le \lfloor m/4 \rfloor$; choosing $v_j$ outside this union preserves minimum distance $> m/8$ and linear independence. Thus, by finite exhaustive search, for every $m \ge 1$ we can computably find a binary linear code $B_m \subseteq \mathbb F_2^m$ with $\dim_{\mathbb F_2}(B_m) = \lfloor m/4 \rfloor$ and $d_H(B_m) > m/8$.

Now reduce from the $\Sigma^0_4$-complete set $\mathcal B := \{i \in \mathbb N : \exists r \ge 1\; (\mathbb N \setminus W_i^{[r]} \text{ is infinite})\}$ (completeness follows immediately by applying the uniform reduction to $\overline{\mathrm{Cof}}$ on each column $r$). Define a computable injection $(r, x) \mapsto M(r, x)$ on $\mathbb N_{\ge 1}^2$ by recursion on $\langle r, x \rangle$: let $M(r, x)$ be the least multiple of $r$ strictly greater than $\max\bigl(20r,\, \max_{\langle r', x' \rangle < \langle r, x \rangle} M(r', x')\bigr)$. Write $M(r, x) = r \cdot m(r, x)$ with $m(r, x) \ge 20$. Let $B_{r, m} \subseteq \mathbb F_2^{rm}$ be the code obtained by padding every codeword of $B_m$ with $(r - 1)m$ trailing zeros; then $\dim_{\mathbb F_2}(B_{r, m}) = \lfloor m/4 \rfloor$ and $d_H(B_{r, m}) > m/8$.

Given $i \in \mathbb N$, define $W_{t(i)}$ as follows:
- For every $r, x \ge 1$, immediately enumerate $\iota(M(r, x), v)$ for every vector $v$ in the computed basis of $B_{r, m(r, x)} \subseteq \mathbb F_2^{M(r, x)}$.
- Whenever $\langle r, x \rangle$ ($r, x \ge 1$) enters $W_i$, enumerate $\iota(M(r, x), e_1)$ into $W_{t(i)}$.

We verify $i \in \mathcal B \iff t(i) \in \mathcal G_{\mathrm{good}}$:
- **($\Rightarrow$)** Suppose $i \in \mathcal B$, and choose $r \ge 1$ such that $\{x \ge 1 : \langle r, x \rangle \notin W_i\}$ is infinite. For every such $x$, $M = M(r, x) = r m$ satisfies $C_{t(i), M} = B_{r, m}$, so
  $$k_{t(i), M} = \lfloor m/4 \rfloor \ge \frac{m}{5} = \frac{M}{5r} \ge \frac{M}{8r} \quad (\text{since } m \ge 20), \qquad d_{t(i), M} > \frac{m}{8} = \frac{M}{8r}.$$
  Since infinitely many such $M$ occur, taking $R_0 = \delta_0 = 1/(8r)$ gives $t(i) \in \mathcal G_{\mathrm{good}}$.
- **($\Leftarrow$)** Suppose $i \notin \mathcal B$, so for every $r \ge 1$ the set $\{x \ge 1 : \langle r, x \rangle \notin W_i\}$ is finite. Fix any integer $r_0 \ge 1$, and consider any $M \ge 1$:
  - If $M$ is not of the form $M(r, x)$, then $C_{t(i), M} = \{0\}$, so $k_{t(i), M} = 0 < M/r_0$.
  - If $M = M(r, x)$ with $r > r_0$, then $m = M/r \ge 20$ implies $1 \le m/20$, so
    $$k_{t(i), M} \le \dim_{\mathbb F_2}(B_{r, m}) + 1 = \lfloor m/4 \rfloor + 1 \le \frac{m}{4} + \frac{m}{20} = \frac{3M}{10r} < \frac{M}{r_0}.$$
  - If $M = M(r, x)$ with $1 \le r \le r_0$, then all but finitely many such $(r, x)$ satisfy $\langle r, x \rangle \in W_i$, which forces $e_1 \in C_{t(i), M}$ and hence $d_{t(i), M} = 1 < M/r_0$ once $M > r_0$.

  Thus for every $r_0 \ge 1$, only finitely many $M$ satisfy both $k_{t(i), M} \ge M/r_0$ and $d_{t(i), M} \ge M/r_0$, whence $t(i) \notin \mathcal G_{\mathrm{good}}$. $\square$

### Why New

This theorem upgrades the c.e.-universality of the fixed smooth proper Manin incidence family $L \subset Y^N \times E^2$ of `EightManinClassTheorems/EightManinClassTheorems.md` §1 into an exact four-level arithmetical hierarchy ($\Pi^0_1$, $\Pi^0_2$, $\Sigma^0_3/\Pi^0_3$, and $\Sigma^0_4$-completeness) for the fundamental invariants of binary linear code families, notably showing that asymptotic goodness (the Gilbert–Varshamov threshold) sits strictly at $\Sigma^0_4$-completeness because dimension and minimum distance have opposite monotonicity under c.e. generator enumeration.

### Weakest Step

The construction of $C_{e, m}$ uses the computable pairing $\iota$ to index binary vectors $v \in \mathbb F_2^m$ along the integer parameter $nP$ of the fixed family $L$, rather than reading off $C_{e, m}$ directly as a mod-$p$ reduction of a single geometric variety; achieving comparable $\Sigma^0_4$-completeness purely from mod-$p$ algebraic-geometry codes is blocked by the decidability of the eventual first-order theory of the interpreted cyclic rings in `EightManinClassTheorems/EightManinClassTheorems.md` §8.

---

## Candidates Examined and Killed

| Candidate idea | Verdict | Precise reason for rejection |
|---|---|---|
| Claiming covering radius $\rho(C(S_p)) = 2$ for prime $N_p = \ell \ge 5$ (permitted by the sphere-covering bound) | **Killed (False)** | Every syndrome $(0, 0, c)^T$ ($c \in \mathbb F_\ell^\times$) corresponds to the point at infinity $(0 : 0 : 1)$ of the projective Manin parabola and lies on no secant of the affine parabola $\{(1 : a : a^2)\}$, forcing $\rho(C(S_p)) = 3$. |
| Claiming the elliptic Goppa code $C_L(D_p, mO)$ on $\langle P_p \rangle \setminus \{O\}$ is MDS for all $1 \le m \le n_p - 1$ | **Killed (False)** | Zero-sum subsets of size $m$ exist in $(\mathbb Z/N_p\mathbb Z) \setminus \{0\}$ for every $2 \le m \le N_p - 3$ (and for $m = N_p - 2$ when $N_p$ is even), giving $d_H = n_p - m$ (near-MDS) by Abel's theorem. |
| Claiming infinitely many supersingular primes $p \equiv 2 \pmod 3$ realize maximal-length codes $n_p = p$ (i.e., $P_p$ generates $E(\mathbb F_p)$) | **Killed (Blocked)** | Equivalent to the elliptic Artin primitive root conjecture for $(E, P)$ on supersingular primes, which is open unconditionally (known only under GRH). |
| Claiming elliptic AG codes $C_L(D_p, mO)$ on $E(\mathbb F_p)$ beat the Tsfasman–Vlăduţ–Zink (TVZ) asymptotic bound over a fixed finite field $\mathbb F_q$ | **Killed (False / Blocked)** | Over a fixed $\mathbb F_p$, Hasse's bound $n_p \le p + 2\sqrt{p}$ bounds the block length, preventing an infinite asymptotic family; beating the $q$-ary GV bound requires curves of growing genus $g \to \infty$ over a fixed $\mathbb F_q$. |
| Claiming unbounded minimum distance $\mathcal U_{\mathrm{dist}}$ on $\mathcal C_e$ is $\Pi^0_2$-complete (like $\mathcal U_{\mathrm{dim}}$) | **Killed (False)** | Under c.e. enumeration of generators, $k_{e, m, s}$ is non-decreasing ($\Sigma^0_1$ threshold) while $d_{e, m, s}$ is non-increasing ($\Pi^0_1$ threshold), pushing $\mathcal U_{\mathrm{dist}}$ up a full level to $\Pi^0_3$-completeness (and $\mathcal G_{\mathrm{good}}$ to $\Sigma^0_4$-completeness). |
| Building an unconditional fixed-degree $\Sigma^0_4$-complete code family from the coarse stable-map evaluation fibre $M_{x, y}$ of `UniversalManinREquivalence/UniversalRChains.md` | **Killed (Weaker / Conditional)** | The fixed-degree ($d = 4$) universality in `UniversalManinREquivalence/UniversalRChains.md` is conditional on $\mathbb Z$ being Diophantine in $\mathbb Q$, whereas `EightManinClassTheorems/EightManinClassTheorems.md` §1 gives an unconditional fixed smooth proper family valid over every $K/\mathbb Q$. |

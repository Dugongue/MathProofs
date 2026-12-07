# Wave 6, Chapter 1: Additive Combinatorics, Sidon Sets, Additive Energy, and Gowers $U^2$/$U^3$ Uniformity Norms for Manin $R$-Equivalence Traces

This chapter establishes three crossover theorems connecting the Manin $R$-equivalence constructions of `EightManinClassTheorems/EightManinClassTheorems.md` (§1, §8, and Appendix) with additive combinatorics: exact additive energy, Sidon ($B_2$) rigidity, $k$-fold sumset phase transitions, Gowers $U^2$/$U^3$ uniformity norms, and the exact arithmetical completeness of Szemerédi-type density and syndeticity properties on Manin incidence loci.

Throughout, $Y/\mathbb{Q}$ denotes the fixed smooth projective geometrically simply connected variety with ample canonical bundle $K_Y$, rational anchor $a = (b, O, O) \in Y(\mathbb{Q})$, and closed embedding $i : E^2 \hookrightarrow Y$ over $\mathbb{Q}$ constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), where $E : y^2 = x^3 - 2$ and $P = (3, 5) \in E(\mathbb{Q})$ has infinite order. For any finite subset $A$ of an abelian group $G$, we write
$$E_2(A) := \bigl|\{(a_1, a_2, a_3, a_4) \in A^4 : a_1 + a_2 = a_3 + a_4\}\bigr|$$
for its additive energy, and for $f : G \to \mathbb{C}$ on a finite abelian group $G$ and $s \ge 1$, we use the standard Gowers uniformity norm
$$\|f\|_{U^s(G)}^{2^s} := \mathbb{E}_{x, h_1, \dots, h_s \in G} \prod_{\omega \in \{0,1\}^s} \mathcal{C}^{|\omega|} f\bigl(x + \omega_1 h_1 + \cdots + \omega_s h_s\bigr),$$
where $\mathbb{E}_{x \in G} := |G|^{-1} \sum_{x \in G}$ and $\mathcal{C}$ denotes complex conjugation.

---

## Theorem 1 (Exact Additive Energy, Cube Rigidity, Sumset Thresholds, and the $U^2$/$U^3$ Gowers Dichotomy for Mod-$p$ Manin $R$-Class Traces)

### Statement
Let $\mathcal{Y}/\mathbb{Z}[1/M]$ be the good integral model of $(Y, a, i, E, P)$ with polarization $A = \mathcal{O}_{\mathbb{P}^m}(1) \boxtimes \mathcal{O}_D(b)$ ($b \ge 3$) from `EightManinClassTheorems/EightManinClassTheorems.md` §8. For each good prime $p \nmid M$, let $P_p \in E(\mathbb{F}_p)$ be the reduction of $P$, let $N_p := \operatorname{ord}(P_p)$ be its order in $E(\mathbb{F}_p)$ (so $N_p \ge 2$ since $P = (3,5)$ is integral), let $N'_p := N_p / \gcd(N_p, 2)$ be the doubled-code modulus of §8, and let
$$S_p := i^{-1}\!\bigl(U_{a,p}^{\le 2}\bigr) = \bigl\{(n P_p, n^2 P_p) : n \in \mathbb{Z}\bigr\} \subset G_p := \langle P_p \rangle^2 \cong (\mathbb{Z}/N_p\mathbb{Z})^2$$
be the mod-$p$ Manin $R$-class trace of $A$-degree at most $2$. Then:

1. **Exact additive energy and Sidon characterization across all good primes.** For every good prime $p$,
   $$E_2(S_p) = \gcd(N_p, 2)^2 \cdot N_p \cdot \prod_{q^k \parallel N'_p} q^{k-1}\bigl((k+1)q - k\bigr).$$
   In particular, $S_p$ is a Sidon ($B_2$) set in $G_p$ **if and only if** $N_p$ is an odd prime. By contrast, when $N_p = 2\ell$ ($\ell$ odd prime), $E_2(S_p) = 4N_p^2 - 4N_p$; and when $N_p = 3^k$ ($k \ge 1$), $E_2(S_p) = \frac{2k+3}{3} N_p^2$. By Silverman's primitive divisor theorem, every sufficiently large odd prime $\ell$, every sufficiently large $2\ell$, and every sufficiently large power $3^k$ is realized as $N_p$ for some good prime $p$.

2. **Exact sumsets, difference sets, and $s$-cube rigidity for odd prime orders.** Suppose $N_p = \ell$ is an odd prime, so $G_p \cong \mathbb{F}_\ell^2$ and $|S_p| = \ell$. Then:
   - $E_2(S_p) = 2\ell^2 - \ell$, $|S_p + S_p| = \frac{\ell(\ell+1)}{2}$, and $|S_p - S_p| = \ell^2 - \ell + 1$;
   - $|S_p + S_p + S_p| = \ell^2$ (i.e., $3S_p = G_p$) for every odd prime $\ell \ge 5$, whereas $|3S_p| = 8 = \ell^2 - 1$ when $\ell = 3$;
   - For every integer $s \ge 2$, the indicator $1_{S_p}$ attains the **exact global minimum** of $\|1_A\|_{U^s(G_p)}$ among all $\ell$-element subsets $A \subseteq G_p$:
     $$\|1_{S_p}\|_{U^s(G_p)}^{2^s} = \frac{s\ell - (s-1)}{\ell^{2s+1}},$$
     and the balanced indicator $f_p := 1_{S_p} - \ell^{-1}$ satisfies
     $$\|f_p\|_{U^2(G_p)}^4 = \frac{\ell - 1}{\ell^5}.$$

3. **Exact $U^2$/$U^3$ Gowers dichotomy for the Manin-trace quadratic phase.** When $N_p = \ell$ is an odd prime, $S_p$ is the graph of the squaring map $\sigma_p : \langle P_p \rangle \to \langle P_p \rangle$, $nP_p \mapsto n^2 P_p$. For every nontrivial character $\chi \in \widehat{\langle P_p \rangle} \setminus \{1\}$, the induced Manin-trace phase $\psi_{p,\chi} := \chi \circ \sigma_p : \langle P_p \rangle \to S^1$ satisfies
   $$\|\psi_{p,\chi}\|_{U^2(\langle P_p \rangle)} = \ell^{-1/4}, \qquad \|\psi_{p,\chi}\|_{U^3(\langle P_p \rangle)} = 1.$$

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` §8 and Appendix (the mod-$p$ bounded-degree Manin $R$-class trace $S_p = \{(nP_p, n^2 P_p)\}$, the doubled-code modulus $N'_p = N_p / \gcd(N_p, 2)$, and realization of orders via Silverman's primitive divisor theorem).
- Silverman, *Wieferich's criterion and the $abc$-conjecture* / *Integer points on curves of genus 1*, Proposition 10 (primitive prime divisors of denominators of $x(mP)$ for all sufficiently large $m$).
- Gowers (2001) and Tao–Vu, *Additive Combinatorics*, Ch. 11 (Gowers $U^s$ uniformity norms, Fourier characterization of $U^2$, and quadratic phase obstructions to $U^3$).

### Proof
Under the canonical group isomorphism $\phi_p : (\mathbb{Z}/N_p\mathbb{Z})^2 \xrightarrow{\sim} G_p$, $(u, v) \mapsto (uP_p, vP_p)$, the trace $S_p$ corresponds to the modular parabola $\mathcal{P}_{N_p} := \{(n, n^2) \bmod N_p : n \in \mathbb{Z}/N_p\mathbb{Z}\}$, which has cardinality $N_p$. All additive invariants and Gowers norms are preserved by $\phi_p$.

**Proof of (1).** Let $N = N_p$ and $N' = N'_p = N / \gcd(N, 2)$. A quadruple $(x, y, z, w) \in (\mathbb{Z}/N\mathbb{Z})^4$ satisfies $(x, x^2) + (y, y^2) = (z, z^2) + (w, w^2)$ in $(\mathbb{Z}/N\mathbb{Z})^2$ if and only if $w \equiv x + y - z \pmod{N}$ and
$$x^2 + y^2 - z^2 - (x + y - z)^2 \equiv 0 \pmod{N}.$$
Expanding the left-hand side yields the identity
$$x^2 + y^2 - z^2 - (x+y-z)^2 = -2z^2 - 2xy + 2xz + 2yz = 2(x - z)(z - y).$$
For each fixed $z \in \mathbb{Z}/N\mathbb{Z}$ ($N$ choices), the map $(x, y) \mapsto (a, b) := (x - z, z - y)$ is a bijection of $(\mathbb{Z}/N\mathbb{Z})^2$ onto itself, and $w = x + y - z$ is uniquely determined by $(x, y, z)$. Hence
$$E_2(S_p) = N \cdot \bigl|\{(a, b) \in (\mathbb{Z}/N\mathbb{Z})^2 : 2ab \equiv 0 \pmod{N}\}\bigr| = N \cdot \bigl|\{(a, b) \in (\mathbb{Z}/N\mathbb{Z})^2 : ab \equiv 0 \pmod{N'}\}\bigr|.$$
The reduction map $(\mathbb{Z}/N\mathbb{Z})^2 \to (\mathbb{Z}/N'\mathbb{Z})^2$ is surjective with fibre size $\gcd(N, 2)^2$, so setting $Z(M) := |\{(a, b) \in (\mathbb{Z}/M\mathbb{Z})^2 : ab \equiv 0 \pmod{M}\}|$, we obtain
$$E_2(S_p) = \gcd(N, 2)^2 \cdot N \cdot Z(N').$$
By the Chinese Remainder Theorem, $Z(M)$ is multiplicative in $M$. For a prime power $M = q^k$ ($k \ge 1$), $a = 0$ allows all $q^k$ values of $b$, while for each $0 \le j \le k-1$ there are $\varphi(q^{k-j}) = q^{k-j} - q^{k-j-1}$ elements $a \in \mathbb{Z}/q^k\mathbb{Z}$ with $v_q(a) = j$, each requiring $q^{k-j} \mid b$ ($q^j$ choices for $b$). Thus
$$Z(q^k) = q^k + \sum_{j=0}^{k-1} (q^{k-j} - q^{k-j-1}) q^j = q^k + k(q^k - q^{k-1}) = q^{k-1}\bigl((k+1)q - k\bigr).$$
This yields the stated exact formula for $E_2(S_p)$ (with the empty product equal to $1$ when $N' = 1$).

For any $N$-element set $A$, trivial solutions ($a_1 = a_3, a_2 = a_4$ or $a_1 = a_4, a_2 = a_3$) contribute $2N^2 - N$ to $E_2(A)$, and $A$ is Sidon if and only if $E_2(A) = 2N^2 - N$. Here $E_2(S_p) = 2N^2 - N$ holds iff $\gcd(N, 2)^2 Z(N') = 2N - 1$:
- If $N = \ell$ is an odd prime, then $\gcd(N, 2) = 1$, $N' = \ell$, and $Z(\ell) = 2\ell - 1$, so $E_2(S_p) = 2\ell^2 - \ell$ and $S_p$ is Sidon.
- If $2 \mid N$ (with $N \ge 2$), then $N = 2N'$ and $\gcd(N, 2)^2 Z(N') = 4 Z(N')$. For $N' = 1$ ($N = 2$), $4Z(1) = 4 > 3 = 2N - 1$; for $N' \ge 2$, $Z(N') \ge 2N' - 1$ (since $a = 0$ or $b = 0$ alone gives $2N' - 1$ pairs), so $4Z(N') \ge 4N - 4 > 2N - 1$. Hence $S_p$ is never Sidon when $2 \mid N$.
- If $N$ is odd and composite, then either $N = q^k$ with $q \ge 3, k \ge 2$, in which case $Z(q^k) = (k+1)N - k N/q \ge 3N - \frac{2}{3}N = \frac{7}{3}N > 2N - 1$; or $N = AB$ with $\gcd(A, B) = 1$ and $A, B \ge 3$, in which case $Z(N) = Z(A)Z(B) \ge (2A-1)(2B-1) = 4N - 2(A+B) + 1 = 2N - 1 + 2(A-1)(B-1) > 2N - 1$.

Thus $S_p$ is Sidon iff $N_p$ is an odd prime. Substituting $N_p = 2\ell$ ($\ell$ odd prime) gives $N'_p = \ell$ and $E_2(S_p) = 4(2\ell)(2\ell - 1) = 16\ell^2 - 8\ell = 4N_p^2 - 4N_p$; substituting $N_p = 3^k$ gives $E_2(S_p) = 3^k \cdot 3^{k-1}(3(k+1) - k) = \frac{2k+3}{3} N_p^2$. Finally, by Silverman's primitive divisor theorem (Silverman, Proposition 10), for every sufficiently large integer $m$, the denominator of $x(mP)$ on a minimal integral Weierstrass model of $E$ has a primitive prime divisor $p$. Since each bad prime $p \mid M$ can be primitive at only one index $m$, all sufficiently large $m$ (in particular all sufficiently large odd primes $\ell$, all sufficiently large $2\ell$, and all sufficiently large $3^k$) are realized as $N_p$ at a good prime $p$.

**Proof of (2).** Assume $N_p = \ell$ is an odd prime.
- *Sumset and difference set:* Since $S_p$ is Sidon of size $\ell$, all $\binom{\ell+1}{2}$ unordered pairs $\{a, b\} \subseteq S_p$ have distinct sums, giving $|S_p + S_p| = \ell(\ell+1)/2$. For differences, $(x, x^2) - (y, y^2) = (z, z^2) - (w, w^2)$ is equivalent to $(x, x^2) + (w, w^2) = (z, z^2) + (y, y^2)$, which by Sidon-ness forces either $(x, y) = (z, w)$ or $x = y$ and $z = w$. Thus $(0, 0)$ has $\ell$ representations while every nonzero difference has a unique representation, giving $|S_p - S_p| = \ell(\ell - 1) + 1 = \ell^2 - \ell + 1$.
- *3-fold sumset:* For $\ell = 3$, $\mathcal{P}_3 = \{(0,0), (1,1), (2,1)\} \subset \mathbb{F}_3^2$. Checking all sums of three elements shows that every pair except $(0, 1)$ occurs: indeed, $x^2 + y^2 + z^2 \equiv 1 \pmod 3$ requires exactly one of $x, y, z$ to be nonzero (since squares in $\mathbb{F}_3$ are $0, 1$), which forces $x + y + z \not\equiv 0 \pmod 3$. Hence $|3S_p| = 8$.

  Now suppose $\ell \ge 5$, so $2, 3 \in \mathbb{F}_\ell^\times$. Given any $(u, v) \in \mathbb{F}_\ell^2$, set $a := u/3 \in \mathbb{F}_\ell$ and write $x = a + x'$, $y = a + y'$, $z = a - x' - y'$. Then $x + y + z = u$ holds identically, and
  $$x^2 + y^2 + z^2 = 3a^2 + 2(x'^2 + x'y' + y'^2) = \frac{u^2}{3} + \frac{1}{2}\bigl((2x' + y')^2 + 3y'^2\bigr).$$
  Thus $(u, v) \in 3\mathcal{P}_\ell$ if and only if there exist $X, Y \in \mathbb{F}_\ell$ (via the bijection $X = 2x' + y'$, $Y = y'$) such that
  $$X^2 + 3Y^2 = 2\left(v - \frac{u^2}{3}\right) =: c \in \mathbb{F}_\ell.$$
  The sets $\{X^2 : X \in \mathbb{F}_\ell\}$ and $\{c - 3Y^2 : Y \in \mathbb{F}_\ell\}$ each have cardinality $(\ell + 1)/2$ (since $3 \ne 0$ in $\mathbb{F}_\ell$). Because $(\ell + 1)/2 + (\ell + 1)/2 = \ell + 1 > \ell$, they must intersect by the pigeonhole principle. Hence every $(u, v) \in \mathbb{F}_\ell^2$ lies in $3\mathcal{P}_\ell$, i.e., $|3S_p| = \ell^2$.
- *Exact $U^s$ cube rigidity and balanced $U^2$ norm:* For any subset $A \subseteq G_p$ of size $\ell$ and any $s \ge 2$,
  $$|G_p|^{s+1} \|1_A\|_{U^s(G_p)}^{2^s} = \bigl|\{(x, h_1, \dots, h_s) \in G_p^{s+1} : x + \omega \cdot \mathbf{h} \in A \ \forall \omega \in \{0,1\}^s\}\bigr|.$$
  The degenerate tuples with at most one $h_i \ne 0$ consist of $\ell$ tuples with all $h_i = 0$ and $s\ell(\ell - 1)$ pairwise distinct tuples with a unique $h_i \ne 0$ (choosing $i$, $x \in A$, and $x + h_i \in A \setminus \{x\}$). Hence $\|1_A\|_{U^s(G_p)}^{2^s} \ge (s\ell^2 - (s-1)\ell)/\ell^{2s+2} = (s\ell - (s-1))/\ell^{2s+1}$.

  For $A = \mathcal{P}_\ell$, let $(x, h_1, \dots, h_s)$ be any $s$-cube in $\mathcal{P}_\ell$, with $x = (u, u^2)$ and $h_i = (a_i, b_i)$. The conditions $x + h_i \in \mathcal{P}_\ell$ force $b_i = 2u a_i + a_i^2$. For every $1 \le i < j \le s$, the 2-face condition $x + h_i + h_j \in \mathcal{P}_\ell$ then forces
  $$(2u a_i + a_i^2) + (2u a_j + a_j^2) = b_i + b_j = 2u(a_i + a_j) + (a_i + a_j)^2 \implies 2 a_i a_j = 0 \text{ in } \mathbb{F}_\ell.$$
  Since $\ell$ is odd and $\mathbb{F}_\ell$ is a field, at most one $a_i$ is nonzero; and whenever $a_j = 0$, $b_j = 2ua_j + a_j^2 = 0$, so $h_j = (0, 0)$. Therefore $\mathcal{P}_\ell$ contains *only* the degenerate $s$-cubes, achieving exact equality $\|1_{S_p}\|_{U^s(G_p)}^{2^s} = (s\ell - (s-1))/\ell^{2s+1}$ for every $s \ge 2$.

  For the balanced indicator $f_p = 1_{S_p} - \ell^{-1}$, since $\widehat{f_p}(0, 0) = 0$ and $\widehat{f_p}(\xi) = \widehat{1_{S_p}}(\xi)$ for $\xi \ne (0,0)$, Plancherel's identity gives
  $$\|f_p\|_{U^2(G_p)}^4 = \|1_{S_p}\|_{U^2(G_p)}^4 - \bigl|\widehat{1_{S_p}}(0,0)\bigr|^4 = \frac{2\ell - 1}{\ell^5} - \frac{1}{\ell^4} = \frac{\ell - 1}{\ell^5}.$$

**Proof of (3).** Under the isomorphism $\mathbb{F}_\ell \xrightarrow{\sim} \langle P_p \rangle$, $n \mapsto nP_p$, any nontrivial character $\chi \in \widehat{\langle P_p \rangle} \setminus \{1\}$ has the form $\chi(nP_p) = e_\ell(cn)$ for some $c \in \mathbb{F}_\ell^\times$, where $e_\ell(t) := e^{2\pi i t / \ell}$. Thus $\psi_{p,\chi}(nP_p) = e_\ell(c n^2)$.
- *Exact $U^2$ norm:* For every $\xi \in \mathbb{F}_\ell$,
  $$\bigl|\widehat{\psi_{p,\chi}}(\xi)\bigr|^2 = \frac{1}{\ell^2} \sum_{n, m \in \mathbb{F}_\ell} e_\ell\bigl(c(n^2 - m^2) - \xi(n - m)\bigr) = \frac{1}{\ell^2} \sum_{h \in \mathbb{F}_\ell} e_\ell(ch^2 - \xi h) \sum_{m \in \mathbb{F}_\ell} e_\ell(2cmh).$$
  Since $2c \in \mathbb{F}_\ell^\times$, the inner sum equals $\ell$ if $h = 0$ and $0$ otherwise. Thus $|\widehat{\psi_{p,\chi}}(\xi)| = \ell^{-1/2}$ for all $\xi \in \mathbb{F}_\ell$, whence
  $$\|\psi_{p,\chi}\|_{U^2(\langle P_p \rangle)}^4 = \sum_{\xi \in \mathbb{F}_\ell} \bigl|\widehat{\psi_{p,\chi}}(\xi)\bigr|^4 = \ell \cdot \ell^{-2} = \ell^{-1}, \qquad \|\psi_{p,\chi}\|_{U^2(\langle P_p \rangle)} = \ell^{-1/4}.$$
- *Exact $U^3$ norm:* For any $x, h_1, h_2, h_3 \in \mathbb{F}_\ell$, the third finite difference of the quadratic polynomial $Q(n) = cn^2$ vanishes identically:
  $$\sum_{\omega \in \{0,1\}^3} (-1)^{|\omega|} Q(x + \omega_1 h_1 + \omega_2 h_2 + \omega_3 h_3) = 0.$$
  Hence $\prod_{\omega \in \{0,1\}^3} \mathcal{C}^{|\omega|} \psi_{p,\chi}(x + \omega \cdot \mathbf{h}) = e_\ell(0) = 1$ for every $(x, h_1, h_2, h_3) \in \mathbb{F}_\ell^4$, giving $\|\psi_{p,\chi}\|_{U^3(\langle P_p \rangle)} = 1$. $\blacksquare$

### Why New
While the additive combinatorics of the modular parabola $\mathcal{P}_\ell \subset \mathbb{F}_\ell^2$ is classical, this theorem identifies it intrinsically as the mod-$p$ Manin $R$-equivalence trace $S_p = i^{-1}(U_{a,p}^{\le 2})$ of the fixed simply connected variety $Y$ from `EightManinClassTheorems/EightManinClassTheorems.md` §8, gives the exact closed-form additive energy $E_2(S_p)$ across *all* good primes (odd prime, even, and composite orders) in terms of the exact doubled-code modulus $N'_p = N_p/\gcd(N_p, 2)$ of §8, establishes the exact $s$-cube minimization $\|1_{S_p}\|_{U^s}^{2^s} = (s\ell - (s-1))/\ell^{2s+1}$ for all $s \ge 2$ together with the sharp $\ell = 3$ vs. $\ell \ge 5$ threshold for $3S_p = G_p$, and cleanly separates 2D cube rigidity from the 1D $U^2$/$U^3$ Gowers dichotomy of the character pullback $\psi_{p,\chi}$.

### Weakest Step
The realization of every sufficiently large odd prime $\ell$, even $2\ell$, and prime power $3^k$ as $N_p$ relies externally on Silverman's primitive divisor theorem (Silverman, Proposition 10), which is already an explicit ingredient of `EightManinClassTheorems/EightManinClassTheorems.md` §8; all additive-energy, sumset, and Gowers-norm computations are completely self-contained.

---

## Theorem 2 (Characteristic-Zero Sidon Rigidity, $k$-Fold Sumset Phase Transition, and Projection-Induced Doubling Collapse of the Truncated Manin $R$-Orbit $\Sigma_N$)

### Statement
Let $K/\mathbb{Q}$ be any characteristic-zero field, and let $S_K := i^{-1}(U_K) = \{(mP, m^2P) : m \in \mathbb{Z}\} \subset E^2(\mathbb{Q}) \subset E^2(K)$ be the Manin $R$-equivalence trace on $E^2(K)$ from `EightManinClassTheorems/EightManinClassTheorems.md`. For each integer $N \ge 1$, define the truncated $N$-element Manin $R$-orbit
$$\Sigma_N := \bigl\{(mP, m^2 P) : 1 \le m \le N\bigr\} \subset S_{\mathbb{Q}} \subset E^2(\mathbb{Q}),$$
and let $\pi_1, \pi_2 : E^2(\mathbb{Q}) \to E(\mathbb{Q})$ be the two coordinate projections. Then:

1. **Hereditary Sidon rigidity and $r_3$-freeness.** The entire infinite trace $S_K$ is a Sidon ($B_2$) set in $E^2(K)$ and contains no nontrivial $3$-term arithmetic progression. Consequently, for every $N \ge 1$:
   $$E_2(\Sigma_N) = 2N^2 - N, \qquad |\Sigma_N + \Sigma_N| = \frac{N(N+1)}{2}, \qquad |\Sigma_N - \Sigma_N| = N^2 - N + 1,$$
   and $\Sigma_N$ is hereditarily maximally anti-structured: every subset $A \subseteq \Sigma_N$ with doubling $|A + A| \le K_0 |A|$ satisfies $|A| \le 2K_0 - 1$, and every subset $A \subseteq \Sigma_N$ with $E_2(A) \ge c |A|^3$ ($c > 0$) satisfies $|A| \le 2/c$.

2. **Exact $k$-fold sumset phase transition.** As $N \to \infty$, the $k$-fold sumsets $k\Sigma_N$ exhibit a sharp three-regime growth law:
   $$|2\Sigma_N| = \frac{N(N+1)}{2} = \Theta(N^2), \qquad |3\Sigma_N| = \Theta\!\left(\frac{N^3}{\sqrt{\log N}}\right), \qquad |k\Sigma_N| = \Theta_k(N^3) \quad \text{for every fixed } k \ge 4.$$
   In particular, $\Sigma_N$ is a $B_2$-set for all $N$, fails to be a $B_3$-set for all $N \ge 7$, has strictly sub-cubic $3$-fold sumset growth, and saturates the cubic lattice-box bound $\Theta_k(N^3)$ starting at $k = 4$.

3. **Three-tier projection-induced doubling collapse.** Although $\Sigma_N$ has maximal doubling $(N+1)/2$, minimal energy $2N^2 - N$, and no nontrivial $3$-APs, its first coordinate projection $\pi_1(\Sigma_N) = \{mP : 1 \le m \le N\} \subset E(\mathbb{Q})$ is an exact $N$-term arithmetic progression with minimal doubling and maximal energy:
   $$\bigl|\pi_1(\Sigma_N) + \pi_1(\Sigma_N)\bigr| = 2N - 1, \qquad E_2\bigl(\pi_1(\Sigma_N)\bigr) = \frac{2N^3 + N}{3}.$$
   Meanwhile, its second coordinate projection $\pi_2(\Sigma_N) = \{m^2 P : 1 \le m \le N\}$ occupies the intermediate regime: it is $3$-AP-free (by Fermat's theorem on squares in arithmetic progression), with $|2\pi_2(\Sigma_N)| = \Theta(N^2 / \sqrt{\log N})$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix: exact characteristic-zero trace $S_K = \{(mP, m^2P) : m \in \mathbb{Z}\}$ independent of $K/\mathbb{Q}$, infinite order of $P = (3,5)$ on $E : y^2 = x^3 - 2$).
- Landau (1908) / Bernays (1912) (asymptotic count $\Theta(X/\sqrt{\log X})$ of integers $\le X$ representable by a positive definite primitive binary quadratic form of discriminant $-3$ or $-4$).
- Legendre's three-square theorem (every positive integer not of the form $4^a(8b+7)$ is a sum of three integer squares) and Fermat's theorem (no three distinct integer squares form an arithmetic progression).

### Proof
Since $P \in E(\mathbb{Q})$ has infinite order, the group homomorphism $\iota : \mathbb{Z}^2 \to E^2(K)$, $(u, v) \mapsto (uP, vP)$, is injective. Thus $S_K$ is group-isomorphically identified with $\mathcal{P}_{\mathbb{Z}} := \{(m, m^2) : m \in \mathbb{Z}\} \subset \mathbb{Z}^2$, and $\Sigma_N$ with $P_N := \{(m, m^2) : 1 \le m \le N\}$.

**Proof of (1).** If $(a, a^2) + (b, b^2) = (c, c^2) + (d, d^2)$ in $\mathbb{Z}^2$, then $d = a + b - c$ and $0 = a^2 + b^2 - c^2 - (a+b-c)^2 = 2(a - c)(c - b)$, so $a = c$ or $b = c$, hence $\{a, b\} = \{c, d\}$. Thus $S_K$ is a Sidon set. If $x + z = 2y$ for $x, y, z \in S_K$, then $x + z = y + y$ forces $\{x, z\} = \{y, y\}$, so $x = y = z$; hence $S_K$ is $3$-AP-free. Every finite subset $A \subseteq S_K$ is itself Sidon, so $E_2(A) = 2|A|^2 - |A|$, $|A + A| = |A|(|A|+1)/2$, and $|A - A| = |A|^2 - |A| + 1$. In particular, $|A + A| \le K_0 |A|$ implies $(|A|+1)/2 \le K_0$, i.e., $|A| \le 2K_0 - 1$; and $E_2(A) \ge c|A|^3$ implies $2|A|^2 - |A| \ge c|A|^3$, i.e., $|A| < 2/c$.

**Proof of (2).** For $N \ge 7$, $(1, 1) + (5, 25) + (6, 36) = (12, 62) = (2, 4) + (3, 9) + (7, 49)$ shows that $P_N$ is not a $B_3$-set.

*Regime $k = 3$:* Let $(u, v) \in 3P_N$, so $u = b_1 + b_2 + b_3$ and $v = b_1^2 + b_2^2 + b_3^2$ with $b_i \in [1, N]$. Substituting $b_3 = u - b_1 - b_2$ and completing the square yields the exact identity
$$6v - 2u^2 = (3b_1 - u)^2 + 3(b_1 + 2b_2 - u)^2 =: X^2 + 3Y^2.$$
Note that $0 \le 6v - 2u^2 \le 6(3N^2) = 18N^2$, and every integer of the form $X^2 + 3Y^2$ is representable by the discriminant-$-3$ form $Q(r, s) := r^2 + rs + s^2$ via the identity $X^2 + 3Y^2 = (X - Y)^2 + (X - Y)(2Y) + (2Y)^2$. By Landau's theorem for the binary quadratic form $Q(r, s)$, the number of integers $M \in [0, 18N^2]$ representable by $Q$ is $O(N^2 / \sqrt{\log N})$. Since $u$ takes at most $3N$ values ($3 \le u \le 3N$) and $(u, M)$ uniquely determines $(u, v)$, summing over $u$ gives $|3P_N| = O(N^3 / \sqrt{\log N})$.

For the matching lower bound (for $N \ge 12$), consider any integer $a \in [\lfloor N/3 \rfloor + 1, \lfloor 2N/3 \rfloor]$ and any integer $n \in [1, \lfloor N/12 \rfloor^2]$ representable as $n = x^2 + xy + y^2$ with $x, y \in \mathbb{Z}$. Since
$$x^2 + xy + y^2 = \left(x + \frac{y}{2}\right)^2 + \frac{3}{4}y^2 = \left(y + \frac{x}{2}\right)^2 + \frac{3}{4}x^2 = \frac{1}{4}(x+y)^2 + \frac{3}{4}(x-y)^2,$$
we have $|x|, |y| \le \frac{2}{\sqrt{3}}\frac{N}{12} < \frac{N}{6}$ and $|x + y| \le \frac{N}{6}$. Hence $b_1 := a + x$, $b_2 := a + y$, and $b_3 := a - x - y$ all lie in $[1, N]$, and satisfy
$$b_1 + b_2 + b_3 = 3a, \qquad b_1^2 + b_2^2 + b_3^2 = 3a^2 + 2(x^2 + xy + y^2) = 3a^2 + 2n.$$
Distinct pairs $(a, n)$ yield distinct pairs $(3a, 3a^2 + 2n) \in 3P_N$. By Landau's theorem, there are $\Omega(N^2 / \sqrt{\log N})$ representable integers $n \le \lfloor N/12 \rfloor^2$, and there are $\Omega(N)$ choices of $a$, so $|3P_N| = \Omega(N^3 / \sqrt{\log N})$. Combining both bounds gives $|3\Sigma_N| = \Theta(N^3 / \sqrt{\log N})$.

*Regime $k \ge 4$:* For the upper bound, every $(u, v) \in kP_N$ lies in $[k, kN] \times [k, kN^2]$, so $|kP_N| \le k^2 N^3 = O_k(N^3)$. For the lower bound, it suffices to treat $k = 4$ (since for $k > 4$, translating $4P_N$ by $(k-4)(1, 1)$ injects $4P_N$ into $kP_N$). Assume $N \ge 18$, and let $a \in [\lfloor N/3 \rfloor + 1, \lfloor 2N/3 \rfloor]$. For any integers $p, q, r \in [0, \lfloor N/9 \rfloor]$, set
$$x_1 := p + q + r, \quad x_2 := p - q - r, \quad x_3 := -p + q - r, \quad x_4 := -p - q + r.$$
Then $x_1 + x_2 + x_3 + x_4 = 0$, $|x_i| \le p + q + r \le \lfloor N/3 \rfloor$ so $b_i := a + x_i \in [1, N]$, and direct expansion gives the Hadamard identity
$$x_1^2 + x_2^2 + x_3^2 + x_4^2 = 4(p^2 + q^2 + r^2).$$
Hence $(4a, 4a^2 + 4m) \in 4P_N$ for every $m = p^2 + q^2 + r^2$ with $m \le \lfloor N/9 \rfloor^2$ (since $p, q, r \ge 0$ and $p^2 + q^2 + r^2 = m$ automatically force $p, q, r \le \lfloor N/9 \rfloor$). By Legendre's three-square theorem, every integer $m \in [1, \lfloor N/9 \rfloor^2]$ with $m \equiv 1, 2, 3, 5, 6 \pmod 8$ is a sum of three integer squares. This yields $\Omega(N)$ choices of $a$ and $\Omega(N^2)$ choices of $m$, all producing distinct pairs $(4a, 4a^2 + 4m) \in 4P_N$. Thus $|k\Sigma_N| = \Theta_k(N^3)$ for every fixed $k \ge 4$.

**Proof of (3).** Under $\iota$, $\pi_1(\Sigma_N)$ is identified with $\{1, \dots, N\} \subset \mathbb{Z}$, whose sumset $\{2, \dots, 2N\}$ has size $2N - 1$. The representation count of $s \in [2, 2N]$ as $a + b$ ($1 \le a, b \le N$) is $r(s) = N - |s - (N+1)|$, so
$$E_2\bigl(\pi_1(\Sigma_N)\bigr) = \sum_{s=2}^{2N} r(s)^2 = N^2 + 2 \sum_{j=1}^{N-1} j^2 = N^2 + \frac{(N-1)N(2N-1)}{3} = \frac{2N^3 + N}{3}.$$
Finally, $\pi_2(\Sigma_N)$ is identified with $\{1^2, \dots, N^2\} \subset \mathbb{Z}$, which contains no nontrivial $3$-AP by Fermat's theorem on squares in arithmetic progression; and by Landau's theorem on sums of two squares, $|2\pi_2(\Sigma_N)| = \Theta(N^2 / \sqrt{\log N})$ (every $n \le N^2$ representable as $a^2 + b^2$ has $a, b \le N$, and every element of $2\pi_2(\Sigma_N)$ is a sum of two squares $\le 2N^2$). $\blacksquare$

### Why New
This theorem gives the exact characteristic-zero additive-combinatorial profile of the truncated Manin $R$-orbit $\Sigma_N \subset E^2(\mathbb{Q})$, exhibiting simultaneously: (i) hereditary Sidon rigidity and maximal Balog–Szemerédi–Gowers anti-structure, (ii) the sharp $k$-fold sumset phase transition $\Theta(N^2) \to \Theta(N^3/\sqrt{\log N}) \to \Theta_k(N^3)$ at $k = 2, 3, 4$, and (iii) the complete three-tier collapse under coordinate projections from a Sidon set ($\Sigma_N$) to an $r_3$-free intermediate set ($\pi_2(\Sigma_N)$) to a rigid arithmetic progression ($\pi_1(\Sigma_N)$).

### Weakest Step
The $k = 3$ and $\pi_2$ asymptotics cite Landau's classical counting theorem for integers representable by positive definite binary quadratic forms ($x^2 + xy + y^2$ and $x^2 + y^2$), and $k = 4$ cites Legendre's three-square theorem; all algebraic reductions, bounds, and exact identities are completely self-contained.

---

## Theorem 3 (Exact Arithmetical Hierarchy of Additive-Combinatorial Properties on the Smooth Proper Manin Incidence Family)

### Statement
Let $L \subset Y^N \times E^2$ be the fixed smooth proper family (isomorphic over $E^2$ to $E^{2d} \times E^2$) from `EightManinClassTheorems/EightManinClassTheorems.md` §1, realizing a standard effective enumeration $(W_e)_{e \ge 0}$ of all computably enumerable subsets of $\mathbb{N}$ via
$$L_{eP, nP}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing \iff n \in W_e \qquad (e, n \in \mathbb{N})$$
over every characteristic-zero field $K/\mathbb{Q}$. For each $e \in \mathbb{N}$, let
$$\mathcal{I}_e(K) := \bigl\{nP \in E(K) : n \in \mathbb{N},\ L_{eP, nP}(K) \cap [a^N]_{R, Y^N(K)} \ne \varnothing\bigr\} = \{nP : n \in W_e\} \subset \mathbb{N}P \subset E(\mathbb{Q})$$
be the Manin incidence locus at parameter $eP$, with asymptotic and Banach densities $\overline{d}, \underline{d}, d^*$ measured relative to the semigroup $\mathbb{N}P \cong \mathbb{N}$. Then, uniformly for every characteristic-zero field $K/\mathbb{Q}$, the following decision problems on $e \in \mathbb{N}$ have the exact arithmetical degrees listed (under computable many-one reductions):

1. **$\Pi^0_1$-complete:**
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ is a Sidon } (B_2) \text{ set}\}$;
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ is } 3\text{-AP-free}\}$.

2. **$\Pi^0_2$-complete:**
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ contains arbitrarily long arithmetic progressions}\}$;
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ is thick (contains arbitrarily long contiguous blocks } \{aP, (a+1)P, \dots, (a+k-1)P\}\text{)}\}$.

3. **$\Sigma^0_3$-complete:**
   - $\{e \in \mathbb{N} : d^*(\mathcal{I}_e(K)) > 0\}$ (positive upper Banach density — the Szemerédi hypothesis);
   - $\{e \in \mathbb{N} : \overline{d}(\mathcal{I}_e(K)) > 0\}$ (positive upper asymptotic density);
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ is piecewise syndetic}\}$;
   - $\{e \in \mathbb{N} : \mathcal{I}_e(K) \text{ is syndetic (bounded gaps)}\}$;
   - $\{e \in \mathbb{N} : \underline{d}(\mathcal{I}_e(K)) > 0\}$ (positive lower asymptotic density).

In particular, although Szemerédi's theorem guarantees that $d^*(\mathcal{I}_e(K)) > 0$ implies arbitrarily long arithmetic progressions in $\mathcal{I}_e(K)$, deciding the Szemerédi hypothesis on the fixed geometric family $L \to E^2$ is strictly harder ($\Sigma^0_3$-complete) than deciding its conclusion ($\Pi^0_2$-complete).

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` §1 (the fixed smooth proper family $L \subset Y^N \times E^2$ realizing $(W_e)_{e \ge 0}$ uniformly over every $K/\mathbb{Q}$).
- Fekete's subadditivity lemma (identifying upper Banach density $d^*(A) = \inf_{L \ge 1} \sup_{a \in \mathbb{N}} |A \cap [a, a+L-1]|/L$).
- Classical computability theory (Soare / Rogers: $\Pi^0_2$-completeness of $\mathrm{Inf} = \{i : W_i \text{ is infinite}\}$, $\Sigma^0_3$-completeness of $\mathrm{Cof} = \{i : W_i \text{ is cofinite}\}$ and $\mathrm{InfRow} = \{i : \exists k \, (W_i^{[k]} \text{ is infinite})\}$).

### Proof
Because $P \in E(\mathbb{Q})$ has infinite order, $n \mapsto nP$ is an additive-group isomorphism $\mathbb{Z} \xrightarrow{\sim} \mathbb{Z}P$ identifying $\mathcal{I}_e(K)$ with $W_e \subseteq \mathbb{N}$ independently of $K/\mathbb{Q}$. Let $(W_{e, s})_{s \ge 0}$ be a standard computable stagewise enumeration of $W_e$ with $W_{e, 0} \subseteq W_{e, 1} \subseteq \cdots$ and $W_e = \bigcup_{s \ge 0} W_{e, s}$.

**Proof of (1) ($\Pi^0_1$-completeness).**
- *Upper bounds:* $W_e$ is Sidon iff $\forall a, b, c, d, s \, ((a, b, c, d \in W_{e, s} \land a+b = c+d) \implies \{a, b\} = \{c, d\})$, which is $\Pi^0_1$. Similarly, $W_e$ is $3$-AP-free iff $\forall a, d, s \, (d \ge 1 \implies \neg(a \in W_{e, s} \land a+d \in W_{e, s} \land a+2d \in W_{e, s}))$, which is $\Pi^0_1$.
- *Lower bounds:* Let $\forall t \, R(x, t)$ be any $\Pi^0_1$ predicate ($R$ computable). For Sidon-ness, computably construct $e = f_1(x)$ so that $W_{f_1(x)}$ enumerates $0, 1, 3$ immediately, and enumerates $4$ iff $\exists t \, \neg R(x, t)$. Then $W_{f_1(x)} = \{0, 1, 3\}$ (Sidon, since pairwise sums $0, 1, 2, 3, 4, 6$ are distinct) when $\forall t \, R(x, t)$ holds, and $W_{f_1(x)} = \{0, 1, 3, 4\}$ (not Sidon, since $0 + 4 = 1 + 3$) otherwise. For $3$-AP-freeness, construct $e = f_2(x)$ so that $W_{f_2(x)}$ enumerates $0, 1$ immediately, and enumerates $2$ iff $\exists t \, \neg R(x, t)$. Then $W_{f_2(x)}$ is $3$-AP-free iff $\forall t \, R(x, t)$ holds.

**Proof of (2) ($\Pi^0_2$-completeness).**
- *Upper bounds:* Because finite subsets of $W_e$ appear at some finite stage $s$,
  $$W_e \text{ has arbitrarily long APs} \iff \forall k \ge 1 \, \exists a \in \mathbb{N} \, \exists d \ge 1 \, \exists s \in \mathbb{N} \, \forall j < k \, (a + jd \in W_{e, s}),$$
  which is $\Pi^0_2$. Setting $d = 1$ gives the same $\Pi^0_2$ form for thickness.
- *Lower bounds:* Reduce from the $\Pi^0_2$-complete set $\mathrm{Inf} = \{i : W_i \text{ is infinite}\}$. Given $i \in \mathbb{N}$, computably construct $e = f_3(i)$ so that whenever $W_i$ acquires its $k$-th distinct element ($k = 1, 2, \dots$), $W_{f_3(i)}$ enumerates the contiguous block $\{2^{2k}, 2^{2k} + 1, \dots, 2^{2k} + k - 1\}$. If $W_i$ is infinite, $W_{f_3(i)}$ is thick (and hence contains arbitrarily long APs); if $W_i$ is finite, $W_{f_3(i)}$ is finite (and hence contains neither arbitrarily long APs nor arbitrarily long intervals).

**Proof of (3) ($\Sigma^0_3$-completeness).**
- *Upper bounds:*
  - For upper Banach density, let $f_e(L) := \sup_{a \in \mathbb{N}} |W_e \cap [a, a+L-1]|$. For all $L_1, L_2 \ge 1$ and $a \in \mathbb{N}$, $|W_e \cap [a, a+L_1+L_2-1]| = |W_e \cap [a, a+L_1-1]| + |W_e \cap [a+L_1, a+L_1+L_2-1]| \le f_e(L_1) + f_e(L_2)$, so $f_e$ is subadditive. By Fekete's lemma, $d^*(W_e) = \lim_{L \to \infty} f_e(L)/L = \inf_{L \ge 1} f_e(L)/L$. Hence
    $$d^*(W_e) > 0 \iff \exists k \ge 1 \, \forall L \ge 1 \, \exists a, s \in \mathbb{N} \, \bigl(k \cdot |W_{e, s} \cap [a, a+L-1]| \ge L\bigr),$$
    which is $\Sigma^0_3$.
  - For upper asymptotic density, $\overline{d}(W_e) > 0 \iff \exists k \ge 1 \, \forall M \ge 1 \, \exists N \ge M \, \exists s \, (k \cdot |W_{e, s} \cap [1, N]| \ge N)$, which is $\Sigma^0_3$.
  - For piecewise syndeticity, $W_e$ is piecewise syndetic iff $\exists B \ge 1 \, \forall L \ge 1 \, \exists a, s \in \mathbb{N} \, \forall m < L \, \exists j < B \, (a + m + j \in W_{e, s})$, which is $\Sigma^0_3$.
  - For syndeticity, $W_e$ is syndetic iff $\exists B \ge 1 \, \forall n \in \mathbb{N} \, \exists j < B \, \exists s \, (n + j \in W_{e, s})$, which is $\Sigma^0_3$.
  - For lower asymptotic density, $\underline{d}(W_e) > 0 \iff \exists k, N_0 \ge 1 \, \forall N \ge N_0 \, \exists s \, (k \cdot |W_{e, s} \cap [1, N]| \ge N)$, which is $\Sigma^0_3$.

- *Lower bounds for $d^* > 0$, $\overline{d} > 0$, and piecewise syndeticity:* Reduce from the $\Sigma^0_3$-complete set $\mathrm{InfRow} := \{i \in \mathbb{N} : \exists k \in \mathbb{N} \, (W_i^{[k]} \text{ is infinite})\}$, where $W_i^{[k]} := \{n : \langle k, n \rangle \in W_i\}$. Fix a standard computable bijection $\langle \cdot, \cdot \rangle : \mathbb{N} \times \mathbb{N}_{\ge 1} \xrightarrow{\sim} \mathbb{N}_{\ge 1}$ satisfying $r = \langle k, m \rangle \ge k + 1$ for all $k \ge 0, m \ge 1$. For each $r \ge 1$, define the dyadic block $B_r := [2^{2r}, 2^{2r+1})$; these blocks are pairwise disjoint, and the gap between $B_r$ and $B_{r+1}$ is $2^{2r+2} - 2^{2r+1} = 2^{2r+1}$.

  Given $i \in \mathbb{N}$, computably construct $e = g(i)$ as follows: whenever $W_i^{[k]}$ acquires its $m$-th distinct element ($k \ge 0, m \ge 1$), set $r = \langle k, m \rangle$ and enumerate into $W_{g(i)}$ the progression of step $k+1$ filling $B_r$:
  $$A_r := \bigl\{2^{2r} + j(k+1) : 0 \le j < \lfloor 2^{2r}/(k+1) \rfloor\bigr\} \subset B_r.$$
  (Note $k + 1 \le r < 2^{2r}$, so $A_r$ is nonempty.)
  - If $i \in \mathrm{InfRow}$, fix $k$ such that $W_i^{[k]}$ is infinite. Then $A_r \subseteq W_{g(i)}$ for infinitely many $r = \langle k, m \rangle$. At $N = 2^{2r+1}$, $|W_{g(i)} \cap [1, N]| \ge |A_r| = \lfloor 2^{2r}/(k+1) \rfloor$, so $\overline{d}(W_{g(i)}) \ge \frac{1}{2(k+1)} > 0$. Consequently $d^*(W_{g(i)}) \ge \overline{d}(W_{g(i)}) > 0$, and since the blocks $B_r$ have unbounded length $2^{2r}$ with internal gaps at most $k+1$, $W_{g(i)}$ is also piecewise syndetic.
  - If $i \notin \mathrm{InfRow}$, then $W_i^{[k]}$ is finite for every $k \in \mathbb{N}$. Fix any integer $K \ge 1$. Only finitely many active indices $r = \langle k, m \rangle$ satisfy $k < K$; choose $R_0$ larger than all such active indices and large enough that $2^{2R_0 + 1} > K + 1$, and set $N_0 := 2^{2R_0 + 1}$. Every active block $B_r$ with $r > R_0$ has $k \ge K$, so consecutive elements of $A_r$ differ by $k + 1 \ge K + 1$; and distinct blocks $B_r, B_{r'}$ ($R_0 < r < r'$) are separated by at least $2^{2r+1} > K + 1$. Therefore any two distinct elements of $W_{g(i)} \cap [N_0, \infty)$ lie at distance at least $K + 1$. It follows that for every $a \in \mathbb{N}$ and $L \ge 1$,
    $$|W_{g(i)} \cap [a, a+L-1]| \le N_0 + \left\lceil \frac{L}{K+1} \right\rceil \le N_0 + 1 + \frac{L}{K+1}.$$
    Dividing by $L$, taking $\sup_a$, and letting $L \to \infty$ gives $d^*(W_{g(i)}) \le \frac{1}{K+1}$. Since $K \ge 1$ was arbitrary, $d^*(W_{g(i)}) = 0$, whence $\overline{d}(W_{g(i)}) = 0$ and $W_{g(i)}$ is not piecewise syndetic (every piecewise syndetic set with gap bound $B$ has $d^* \ge 1/B > 0$).

- *Lower bounds for syndeticity and $\underline{d} > 0$:* Reduce from the $\Sigma^0_3$-complete set $\mathrm{Cof} = \{i : W_i \text{ is cofinite}\}$. Partition $\mathbb{N}_{\ge 1}$ into factorial blocks $J_m := [m!, (m+1)!)$ ($m \ge 1$). Given $i \in \mathbb{N}$, computably construct $e = h(i)$ so that $W_{h(i)}$ enumerates the entire block $J_m$ iff $m \in W_i$.
  - If $W_i$ is cofinite, then $W_{h(i)}$ is cofinite, hence syndetic and $\underline{d}(W_{h(i)}) = 1 > 0$.
  - If $W_i$ is not cofinite, then $J_m \cap W_{h(i)} = \varnothing$ for infinitely many $m$. Since $|J_m| = m \cdot m! \to \infty$, $W_{h(i)}$ has arbitrarily large gaps (not syndetic), and along $N_m = (m+1)! - 1$ we have
    $$\frac{|W_{h(i)} \cap [1, N_m]|}{N_m} \le \frac{m!}{(m+1)! - 1} \xrightarrow[m \to \infty]{} 0,$$
    so $\underline{d}(W_{h(i)}) = 0$. $\blacksquare$

### Why New
Whereas `EightManinClassTheorems/EightManinClassTheorems.md` §6 determines the analytical complexity ($\Sigma^1_1$-complete) of the topological closure $\overline{H_e}^{\,\mathbb{R}}$ of the real elliptic readout, Theorem 3 classifies the *additive-combinatorial* properties of the Manin incidence locus $\mathcal{I}_e(K) \subset E(K)$ itself, uniformly over *every* characteristic-zero field $K/\mathbb{Q}$, proving an exact three-tier arithmetical hierarchy $\Pi^0_1 <_m \Pi^0_2 <_m \Sigma^0_3$ and revealing the strict complexity jump between the Szemerédi hypothesis ($d^* > 0$, $\Sigma^0_3$-complete) and its conclusion (arbitrarily long APs, $\Pi^0_2$-complete).

### Weakest Step
The reduction relies on the fixed smooth proper family $L \subset Y^N \times E^2$ of `EightManinClassTheorems/EightManinClassTheorems.md` §1 and standard completeness of $\mathrm{Inf}$, $\mathrm{Cof}$, and $\mathrm{InfRow}$; every upper bound and many-one reduction is verified directly with no external black boxes.

---

## Candidates Examined and Killed

| Candidate Idea | Verdict | Exact Mathematical Reason for Rejection |
|---|---|---|
| Claim that $f_p = 1_{S_p} - \ell^{-1}$ on $G_p \cong \mathbb{F}_\ell^2$ has anomalously large Gowers $U^3$ norm due to a quadratic phase obstruction | **Killed** | False on $G_p$: the 2-face equations of an $s$-cube in $\mathcal{P}_\ell \subset \mathbb{F}_\ell^2$ force $2a_i a_j = 0$, so $\mathcal{P}_\ell$ has *no* non-degenerate $s$-cubes for any $s \ge 2$ and actually *minimizes* $\|1_A\|_{U^s(G_p)}$ among all $\ell$-element sets. The quadratic $U^2$/$U^3$ obstruction lives instead on the 1D character pullback $\psi_{p,\chi}(nP_p) = \chi(n^2 P_p)$ on $\langle P_p \rangle$ (proved in Theorem 1(3)). |
| Claim that $3S_p = G_p$ for *every* odd prime order $N_p = \ell$ | **Killed** | False at $\ell = 3$: $(0, 1) \notin 3\mathcal{P}_3$ since $x^2 + y^2 + z^2 \equiv 1 \pmod 3$ forces $x + y + z \not\equiv 0 \pmod 3$, giving $|3S_p| = 8 = 3^2 - 1$. The exact threshold is $\ell \ge 5$ (Theorem 1(2)). |
| Claim that $S_p$ is Sidon for all odd orders $N_p$ (or all good primes $p$) | **Killed** | False for all composite odd $N_p$ and all even $N_p \ge 2$: by the exact formula $E_2(S_p) = \gcd(N_p, 2)^2 N_p \prod_{q^k \parallel N'_p} q^{k-1}((k+1)q - k)$, $S_p$ is Sidon iff $N_p$ is an odd prime (Theorem 1(1)). |
| Claim that the truncated characteristic-zero Manin orbit $\Sigma_N$ is a $B_3$-set or has cubic $3$-fold sumset growth $|3\Sigma_N| = \Theta(N^3)$ | **Killed** | False on both counts: $\Sigma_N$ is not $B_3$ for $N \ge 7$ (witnessed by $(1,1)+(5,25)+(6,36) = (2,4)+(3,9)+(7,49)$), and every $(u, v) \in 3P_N$ satisfies $6v - 2u^2 = X^2 + 3Y^2$, forcing strictly sub-cubic growth $|3\Sigma_N| = \Theta(N^3 / \sqrt{\log N})$ by Landau's theorem. Cubic growth $\Theta_k(N^3)$ starts only at $k = 4$ (Theorem 2(2)). |
| Claim that $\{e : d^*(\mathcal{I}_e(K)) > 0\}$ is $\Pi^0_3$-complete or $\Sigma^1_1$-complete (by analogy with §6 of `EightManinClassTheorems/EightManinClassTheorems.md`) | **Killed** | False: by Fekete's subadditivity lemma, $d^*(W_e) = \inf_{L \ge 1} \sup_a |W_e \cap [a, a+L-1]|/L$, which collapses $d^*(W_e) > 0$ to $\Sigma^0_3$ (and $\Sigma^0_3$-completeness is proved in Theorem 3(3)). |
| Using the naive $\mathrm{Cof}$-block reduction $I_m$ (of length $m+1$) to prove $\Sigma^0_3$-hardness of $d^* > 0$ or $\underline{d} > 0$ | **Killed** | Fails for both: when $W_i$ is infinite but not cofinite, $W_{f(i)}$ still contains arbitrarily long intervals $I_m$, giving $d^* = 1 > 0$; and gaps of length $m+1$ at position $\Theta(m^2)$ only remove $O(1/\sqrt{N})$ density, leaving $\underline{d} = 1$. Replaced by the dyadic-block $\mathrm{InfRow}$ reduction for $d^*, \overline{d}, \mathrm{PSynd}$ and factorial blocks $J_m = [m!, (m+1)!)$ for $\mathrm{Synd}, \underline{d}$ (Theorem 3(3)). |

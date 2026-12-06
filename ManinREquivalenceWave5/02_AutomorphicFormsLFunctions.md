# Automorphic Forms, Hecke Größßencharaktere, Hasse–Weil $L$-Functions, and the CM Arithmetic of $E : y^2 = x^3 - 2$ in Universal Manin $R$-Equivalence

This chapter connects the Manin $R$-equivalence constructions of `EightManinClassTheorems/EightManinClassTheorems.md` and `UniversalManinREquivalence/UniversalRChains.md` with the arithmetic of the CM elliptic curve $E : y^2 = x^3 - 2$, its Hecke Größßencharakter $\psi_E$, and the Hasse–Weil $L$-functions of the ambient varieties and incidence families. Every arithmetic identity, sign, conductor, and cohomological degree bound is derived from first principles.

---

## Theorem 1. Exact CM Hecke Größßencharakter, Supersingular/Ordinary Splitting, and Mod-$p$ Manin $R$-Class Structure on $E : y^2 = x^3 - 2$

### Statement

Let $E/\mathbb Q$ be the elliptic curve $y^2 = x^3 - 2$ with basepoint $P = (3, 5) \in E(\mathbb Q)$, and let $K = \mathbb Q(\sqrt{-3})$ with ring of integers $\mathcal O_K = \mathbb Z[\zeta_3]$, where $\zeta_3 = \frac{-1 + \sqrt{-3}}{2}$.

1. **(CM, good reduction, and torsion.)** The curve $E$ has discriminant $\Delta = -1728 = -2^6 3^3$, good reduction at every prime $p \ge 5$, additive reduction at $p \in \{2, 3\}$, complex multiplication $\operatorname{End}(E_{\overline{\mathbb Q}}) \cong \mathcal O_K$, and trivial rational torsion $E(\mathbb Q)_{\mathrm{tors}} = \{O\}$. In particular, $P = (3, 5)$ has infinite order.
2. **(Exact Hecke Größßencharakter.)** For every ideal $\mathfrak a \subset \mathcal O_K$ coprime to $6$, let $\alpha \in \mathcal O_K$ be the unique generator of $\mathfrak a$ satisfying $\alpha \equiv 1 \pmod 3$, and define
   \[
     \psi_E(\mathfrak a) := \left(\frac{-2}{N_{K/\mathbb Q}(\alpha)}\right)\alpha,
   \]
   where $\left(\frac{-2}{\cdot}\right)$ is the quadratic Dirichlet character of conductor $8$. Then $\psi_E$ is a primitive Hecke Größßencharakter of $K$ of infinity type $(1, 0)$ and exact conductor $\mathfrak f_{\psi_E} = (24)$.
3. **(Exact point count and mod-$p$ Manin $R$-class order.)** Let $Y/\mathbb Q$ be the smooth projective variety of `EightManinClassTheorems/EightManinClassTheorems.md` (§8 and Appendix), and for each good prime $p \ge 5$ of the spread-out model of $Y$, let $P_p \in E(\mathbb F_p)$ be the reduction of $P$, $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$ the size of the arithmetic trace of the bounded-degree Manin $R$-class $U_a^{\le 2}$ on $Y_{\mathbb F_p}$, and $R_p := \mathbb Z / \bigl(N_p / \gcd(N_p, 2)\bigr)\mathbb Z$ the interpreted cyclic ring of §8.
   - **(Supersingular primes: $p \equiv 2 \pmod 3$.)** The reduction $E_{\mathbb F_p}$ is supersingular with $a_p(E) = 0$, and $E(\mathbb F_p) \cong \mathbb Z/(p+1)\mathbb Z$ is **cyclic** of exact order $p + 1$. Consequently $N_p \mid (p + 1)$. Moreover, for every $p > 5$ with $p \equiv 2 \pmod 3$, letting $\alpha_p \in \mathbb F_p$ denote the unique cube root of $2$ in $\mathbb F_p$, one has $3 - \alpha_p \not\equiv 0 \pmod p$ and
     \[
       P_p \notin 2E(\mathbb F_p)
       \;\Longleftrightarrow\;
       v_2(N_p) = v_2(p + 1)
       \;\Longleftrightarrow\;
       \left(\frac{3 - \alpha_p}{p}\right) = -1.
     \]
     In particular, if $p \equiv 5 \pmod{12}$ ($p > 5$), then $|R_p|$ is always odd (dividing $(p+1)/2$) and $2 \mid N_p \iff \left(\frac{3 - \alpha_p}{p}\right) = -1$; if $p \equiv 11 \pmod{12}$ and $\left(\frac{3 - \alpha_p}{p}\right) = -1$, then $2^{v_2(p+1)-1} \mid |R_p|$ (so $|R_p|$ is even).
   - **(Ordinary primes: $p \equiv 1 \pmod 3$.)** The prime $p$ splits as $(p) = \mathfrak p \overline{\mathfrak p}$ in $\mathcal O_K$ with a unique generator $\pi$ of $\mathfrak p$ satisfying $\pi \equiv -1 \pmod 3$. The curve $E_{\mathbb F_p}$ is ordinary with Hecke eigenvalue
     \[
       a_p(E) = \psi_E(\mathfrak p) + \overline{\psi_E(\mathfrak p)} = -\left(\frac{-2}{p}\right)(\pi + \bar\pi),
     \]
     and exact group order
     \[
       \#E(\mathbb F_p) = p + 1 + \left(\frac{-2}{p}\right)(\pi + \bar\pi) = N_{K/\mathbb Q}\!\left(1 + \left(\frac{-2}{p}\right)\pi\right),
     \]
     so $N_p \mid N_{K/\mathbb Q}\!\left(1 + \left(\frac{-2}{p}\right)\pi\right)$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (§8: good-reduction bounded-degree Manin $R$-class $U_a^{\le 2}$ and interpreted cyclic ring $\mathbb Z/(N_p/\gcd(N_p, 2))\mathbb Z$; Appendix: $E : y^2 = x^3 - 2$, $P = (3, 5)$).
- Classical CM and Jacobi-sum arithmetic of $y^2 = x^3 + D$ (Deuring; Ireland–Rosen, *A Classical Introduction to Modern Number Theory*, Ch. 9 & Ch. 18; Silverman, *The Arithmetic of Elliptic Curves*, Ch. VII & Ch. X).

### Proof

**Step 1: Discriminant, CM, and trivial rational torsion.**
For $E : y^2 = x^3 - 2$, the standard Weierstrass invariants are $c_4 = 0$, $c_6 = 1728$, and $\Delta = -16(27 \cdot (-2)^2) = -1728 = -2^6 3^3$. Thus $E$ has good reduction at every prime $p \ge 5$, and since $p \mid c_4$ and $p \mid c_6$ for $p \in \{2, 3\}$ (with $v_p(\Delta) < 12$, so the model is globally minimal), $E$ has additive reduction at $p = 2$ and $p = 3$.

The morphism $[\zeta_3] : E_{\overline{\mathbb Q}} \to E_{\overline{\mathbb Q}}$, $(x, y) \mapsto (\zeta_3 x, y)$, is a nontrivial automorphism of order $3$ fixing $O$. In the integral domain $\operatorname{End}(E_{\overline{\mathbb Q}})$, we have $([\zeta_3] - [1])([\zeta_3]^2 + [\zeta_3] + [1]) = [\zeta_3]^3 - [1] = 0$ with $[\zeta_3] \neq [1]$, hence $[\zeta_3]^2 + [\zeta_3] + [1] = 0$. This embeds $\mathcal O_K = \mathbb Z[\zeta_3] \hookrightarrow \operatorname{End}(E_{\overline{\mathbb Q}})$. Because $\operatorname{char}(\mathbb Q) = 0$, $\operatorname{End}(E_{\overline{\mathbb Q}})$ is an order in an imaginary quadratic field; since $\mathcal O_K$ is maximal, $\operatorname{End}(E_{\overline{\mathbb Q}}) \cong \mathcal O_K$.

For any prime $p \ge 5$ of good reduction, the kernel of reduction $E_1(\mathbb Q_p) \cong \widehat{E}(p\mathbb Z_p)$ is torsion-free (as $e(\mathbb Q_p/\mathbb Q_p) = 1 < p - 1$), so reduction modulo $p$ induces an injection $E(\mathbb Q)_{\mathrm{tors}} \hookrightarrow E(\mathbb F_p)$.
- At $p = 5$: since $\gcd(3, 4) = 1$, $x \mapsto x^3 - 2$ is a bijection on $\mathbb F_5$. As $u$ runs over $\mathbb F_5$, $y^2 = u$ has $1$ solution for $u = 0$, $2$ solutions each for $u \in \{1, 4\}$, and $0$ solutions for $u \in \{2, 3\}$. Including $O$ gives $\#E(\mathbb F_5) = 1 + 5 = 6$.
- At $p = 7$: the cubes in $\mathbb F_7$ are $0$ (from $x = 0$), $1$ (from $x \in \{1, 2, 4\}$), and $-1 \equiv 6$ (from $x \in \{3, 5, 6\}$). Thus $x^3 - 2$ takes the values $5$ (once), $6$ (three times), and $4$ (three times). Among $\{4, 5, 6\}$, only $4 = (\pm 2)^2$ is a square in $\mathbb F_7$, yielding $3 \times 2 = 6$ affine points and $\#E(\mathbb F_7) = 7$.

Hence $\#E(\mathbb Q)_{\mathrm{tors}} \mid \gcd(6, 7) = 1$, so $E(\mathbb Q)_{\mathrm{tors}} = \{O\}$. Since $P = (3, 5) \neq O$, $P$ has infinite order.

**Step 2: Supersingular primes $p \ge 5$, $p \equiv 2 \pmod 3$.**
Since $\gcd(3, p - 1) = 1$, the map $x \mapsto x^3 - 2$ is a bijection $\mathbb F_p \to \mathbb F_p$. Therefore
\[
  \#E(\mathbb F_p) = 1 + \sum_{u \in \mathbb F_p} \left(1 + \left(\frac{u}{p}\right)\right) = p + 1,
\]
so $a_p(E) = 0$ and $E_{\mathbb F_p}$ is supersingular.

Write $E(\mathbb F_p) \cong \mathbb Z/n_1\mathbb Z \times \mathbb Z/n_2\mathbb Z$ with $n_1 \mid n_2$ and $n_1 n_2 = p + 1$. By the nondegeneracy of the Weil pairing on $E[n_1](\overline{\mathbb F}_p) = E[n_1](\mathbb F_p)$, we have $\mu_{n_1} \subset \mathbb F_p^\times$, so $n_1 \mid (p - 1)$. Consequently $n_1 \mid \gcd(p + 1, p - 1) = 2$. Because $x \mapsto x^3$ is bijective on $\mathbb F_p$, the equation $x^3 - 2 = 0$ has a unique root $\alpha_p \in \mathbb F_p$, so $E[2](\mathbb F_p) = \{O, (\alpha_p, 0)\}$ has order $2 < 4$. Thus $n_1 \neq 2$, forcing $n_1 = 1$ and $E(\mathbb F_p) \cong \mathbb Z/(p+1)\mathbb Z$. In particular, $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$ divides $p + 1$.

Now assume $p > 5$ and $p \equiv 2 \pmod 3$. In the cyclic group $E(\mathbb F_p)$ of even order $p + 1$, the subgroup $2E(\mathbb F_p)$ has index $2$, and an element $Q \in E(\mathbb F_p)$ lies outside $2E(\mathbb F_p)$ if and only if $v_2(\operatorname{ord}(Q)) = v_2(p + 1)$. Consider the $\mathbb F_p$-algebra $A := \mathbb F_p[T]/(T^3 - 2)$. Since $T^3 - 2 = (T - \alpha_p)(T^2 + \alpha_p T + \alpha_p^2)$ and $T^2 + \alpha_p T + \alpha_p^2$ is irreducible over $\mathbb F_p$ (its discriminant is $-3\alpha_p^2$, and $\left(\frac{-3}{p}\right) = \left(\frac{p}{3}\right) = -1$), we have $A \cong \mathbb F_p \times \mathbb F_{p^2}$. Standard $2$-descent gives an injective homomorphism
\[
  \Delta : E(\mathbb F_p)/2E(\mathbb F_p) \hookrightarrow \ker\!\left(N_{A/\mathbb F_p} : A^\times/(A^\times)^2 \to \mathbb F_p^\times/(\mathbb F_p^\times)^2\right),
\]
mapping any $(x, y) \in E(\mathbb F_p) \setminus \{O, (\alpha_p, 0)\}$ to $(x - \alpha_p, x - \zeta_3 \alpha_p) \pmod{(A^\times)^2}$. (Indeed, for $Q = (u, v) \in E(\mathbb F_p)$ with $v \neq 0$, the duplication formula gives $x(2Q) = \frac{u^4 + 16u}{4v^2}$, and using $\alpha_p^3 = 2$ one checks directly that
\[
  x(2Q) - \alpha_p = \frac{u^4 - 4\alpha_p u^3 + 16u + 8\alpha_p}{4v^2} = \left(\frac{u^2 - 2\alpha_p u - 2\alpha_p^2}{2v}\right)^2 \in (\mathbb F_p^\times)^2.)
\]
The norm $N_{\mathbb F_{p^2}/\mathbb F_p} : \mathbb F_{p^2}^\times \to \mathbb F_p^\times$ is surjective between cyclic groups of even orders, so it induces an isomorphism $\mathbb F_{p^2}^\times/(\mathbb F_{p^2}^\times)^2 \xrightarrow{\sim} \mathbb F_p^\times/(\mathbb F_p^\times)^2$. Hence in $\ker(N_{A/\mathbb F_p})$, the second coordinate is uniquely determined by the first, so projection onto the first coordinate yields an injective homomorphism
\[
  \delta : E(\mathbb F_p)/2E(\mathbb F_p) \hookrightarrow \mathbb F_p^\times/(\mathbb F_p^\times)^2, \qquad (x, y) \mapsto (x - \alpha_p) \pmod{(\mathbb F_p^\times)^2}.
\]
Since both groups have order $2$, $\delta$ is an isomorphism. For $p > 5$, $y(P_p) = 5 \not\equiv 0 \pmod p$, so $P_p \neq (\alpha_p, 0)$ and $3 - \alpha_p \not\equiv 0 \pmod p$. Therefore $P_p \notin 2E(\mathbb F_p) \iff \delta(P_p) \neq 1 \iff \left(\frac{3 - \alpha_p}{p}\right) = -1$. The statements on $|R_p| = N_p / \gcd(N_p, 2)$ follow immediately from $v_2(p+1) = 1$ for $p \equiv 5 \pmod{12}$ and $v_2(p+1) \ge 2$ for $p \equiv 11 \pmod{12}$.

**Step 3: Ordinary primes $p \ge 7$, $p \equiv 1 \pmod 3$.**
Let $\rho(u) = \left(\frac{u}{p}\right)$ be the quadratic character of $\mathbb F_p^\times$ (extended by $\rho(0) = 0$), and let $\chi : \mathbb F_p^\times \to \mu_3 \subset \mathbb C^\times$ be a nontrivial cubic character (extended by $\chi(0) = 0$). For every $v \in \mathbb F_p$, $\#\{x \in \mathbb F_p : x^3 = v\} = 1 + \chi(v) + \bar\chi(v)$, and for every $u \in \mathbb F_p$, $\#\{y \in \mathbb F_p : y^2 = u\} = 1 + \rho(u)$. Counting affine solutions to $y^2 - x^3 = -2$ gives
\[
  \#E(\mathbb F_p) - 1 = \sum_{u - v = -2} (1 + \rho(u))(1 + \chi(v) + \bar\chi(v)) = p + S + \overline{S},
\]
where $S = \sum_{u - v = -2} \rho(u)\chi(v)$ (all single-character sums vanish). Substituting $u = -2a$ and $v = 2b$ (so $a + b = 1$) and using $\chi(-1) = \chi((-1)^3) = 1$, we obtain
\[
  S = \rho(-2)\chi(2) \sum_{a + b = 1} \rho(a)\chi(b) = \rho(-2)\chi(2) J(\rho, \chi).
\]
Now evaluate $J(\rho, \chi)$ directly in terms of $J(\chi, \chi)$: since $\sum_{a \in \mathbb F_p} \chi(1 - a) = 0$,
\[
  J(\rho, \chi) = \sum_{a \in \mathbb F_p} (1 + \rho(a))\chi(1 - a) = \sum_{t \in \mathbb F_p} \chi(1 - t^2) = \sum_{t \in \mathbb F_p} \chi(1 - t)\chi(1 + t).
\]
Setting $1 - t = 2s$ (so $1 + t = 2(1 - s)$, valid since $p \neq 2$) yields
\[
  J(\rho, \chi) = \chi(4) \sum_{s \in \mathbb F_p} \chi(s)\chi(1 - s) = \bar\chi(2) J(\chi, \chi).
\]
The cubic characters $\chi(2)$ and $\bar\chi(2)$ cancel identically:
\[
  S = \rho(-2)\chi(2)\bar\chi(2) J(\chi, \chi) = \left(\frac{-2}{p}\right) J(\chi, \chi),
\]
and hence
\[
  a_p(E) = -\left(\frac{-2}{p}\right)\bigl(J(\chi, \chi) + \overline{J(\chi, \chi)}\bigr).
\]

We now identify $J(\chi, \chi) \in \mathbb Z[\zeta_3]$. First, $J(\chi, \chi) = \frac{g(\chi)^2}{g(\bar\chi)}$ (where $g(\chi) = \sum_{t \in \mathbb F_p^\times} \chi(t)\zeta_p^t$ is the Gauss sum of modulus $\sqrt{p}$), so $|J(\chi, \chi)|^2 = p$. Second, since $\chi(s) \in \{1, \zeta_3, \zeta_3^2\}$ satisfies $\chi(s) - 1 \in (1 - \zeta_3)$ for all $s \in \mathbb F_p^\times$, and $(1 - \zeta_3)^2 = -3\zeta_3$ generates the ideal $(3)$ in $\mathcal O_K$, we have
\[
  0 \equiv \sum_{s = 2}^{p - 1} (\chi(s) - 1)(\chi(1 - s) - 1) = J(\chi, \chi) - 2\sum_{s = 2}^{p - 1} \chi(s) + (p - 2) = J(\chi, \chi) + p \pmod 3,
\]
using $\sum_{s = 2}^{p - 1} \chi(s) = -\chi(1) = -1$. Since $p \equiv 1 \pmod 3$, this gives $J(\chi, \chi) \equiv -1 \pmod 3$.

In $\mathcal O_K$, $(3) = (1 - \zeta_3)^2$, so $(\mathcal O_K / (3))^\times$ has order $6$, and the $6$ global units $\mathcal O_K^\times = \{\pm 1, \pm \zeta_3, \pm \zeta_3^2\}$ represent all $6$ unit classes modulo $3$. Thus every prime ideal $\mathfrak p$ above $p$ has a unique generator $\pi \equiv -1 \pmod 3$ (and a unique generator $-\pi \equiv 1 \pmod 3$). Since $J(\chi, \chi) \in \mathcal O_K$ has norm $p$ and satisfies $J(\chi, \chi) \equiv -1 \pmod 3$, it must equal either $\pi$ or $\bar\pi$. Consequently $J(\chi, \chi) + \overline{J(\chi, \chi)} = \pi + \bar\pi$, proving
\[
  a_p(E) = -\left(\frac{-2}{p}\right)(\pi + \bar\pi)
  \quad\text{and}\quad
  \#E(\mathbb F_p) = p + 1 + \left(\frac{-2}{p}\right)(\pi + \bar\pi) = N_{K/\mathbb Q}\!\left(1 + \left(\frac{-2}{p}\right)\pi\right).
\]
Since $\pi + \bar\pi \equiv -2 \equiv 1 \pmod 3$, we have $p \nmid a_p(E)$ (for $p \ge 7$, $|a_p(E)| < 2\sqrt{p} < p$ and $a_p(E) \neq 0$ since $a_p(E) \equiv \pm 1 \pmod 3$), so $E_{\mathbb F_p}$ is ordinary.

**Step 4: Verification of $\psi_E$ and its exact conductor.**
Because $\mathcal O_K$ is a PID and $\mathcal O_K^\times \xrightarrow{\sim} (\mathcal O_K/(3))^\times$, every ideal $\mathfrak a$ coprime to $6$ has a unique generator $\alpha \equiv 1 \pmod 3$, and the map $\mathfrak a \mapsto \alpha$ is multiplicative. Since $\left(\frac{-2}{N_{K/\mathbb Q}(\cdot)}\right)$ is multiplicative, $\psi_E$ is a homomorphism on ideals coprime to $6$. If $\alpha \equiv 1 \pmod{24}$, then $\alpha \equiv 1 \pmod 3$ and $N_{K/\mathbb Q}(\alpha) \equiv 1 \pmod 8$, so $\psi_E((\alpha)) = \alpha$; thus $\psi_E$ is a Hecke Größßencharakter of infinity type $(1, 0)$ whose conductor $\mathfrak f_{\psi_E}$ divides $(24) = (2)^3(\sqrt{-3})^2$.

To prove $\mathfrak f_{\psi_E} = (24)$ exactly, it suffices to rule out the two maximal proper divisors $(12)$ and $(8\sqrt{-3})$ of $(24)$:
- For $\alpha = 1 + 12\zeta_3 \equiv 1 \pmod{12}$: $\alpha \equiv 1 \pmod 3$ and $N_{K/\mathbb Q}(\alpha) = 1 - 12 + 144 = 133 \equiv 5 \pmod 8$, so $\left(\frac{-2}{133}\right) = -1$ and $\psi_E((\alpha)) = -\alpha \neq \alpha$.
- For $\alpha = 1 + 8\sqrt{-3} \equiv 1 \pmod{8\sqrt{-3}}$: since $\sqrt{-3} = 1 + 2\zeta_3$, we have $\alpha = 9 + 16\zeta_3 \equiv \zeta_3 \pmod 3$, so the unique generator $\equiv 1 \pmod 3$ is $\zeta_3^2\alpha$; moreover $N_{K/\mathbb Q}(\alpha) = 1 + 192 = 193 \equiv 1 \pmod 8$, so $\psi_E((\alpha)) = \zeta_3^2\alpha \neq \alpha$.

Hence $\mathfrak f_{\psi_E} = (24)$. Finally, on a split prime $\mathfrak p = (\pi)$ with $\pi \equiv -1 \pmod 3$, the generator $\equiv 1 \pmod 3$ is $-\pi$, so $\psi_E(\mathfrak p) = -\left(\frac{-2}{p}\right)\pi$ and $\psi_E(\mathfrak p) + \overline{\psi_E(\mathfrak p)} = a_p(E)$. $\square$

### Why New

In `EightManinClassTheorems/EightManinClassTheorems.md` (§8), the good-reduction mod-$p$ Manin $R$-class $U_a^{\le 2}$ is analyzed solely through Silverman's primitive-divisor theorem for $x(2nP)$ and the eventual theory of the interpreted rings $R_p = \mathbb Z/(N_p/\gcd(N_p, 2))\mathbb Z$. Theorem 1 equips those exact mod-$p$ Manin $R$-class rings with a complete, explicit CM automorphic arithmetic: it proves from scratch the exact Hecke Größßencharakter $\psi_E$ of conductor $(24)$ (exploiting the exact cancellation of the cubic character $\chi(2)$ for $D = -2$), proves cyclicity of $E(\mathbb F_p)$ at all supersingular primes $p \equiv 2 \pmod 3$, and gives an explicit Legendre-symbol criterion $\left(\frac{3-\alpha_p}{p}\right) = -1$ controlling the $2$-adic valuation of $N_p$ and the parity of $|R_p|$.

### Weakest Step

The weakest step is the parity criterion for $p \equiv 11 \pmod{12}$: while $\left(\frac{3-\alpha_p}{p}\right) = -1$ is equivalent to $v_2(N_p) = v_2(p+1)$ (and hence sufficient for $|R_p|$ to be even), it is not necessary for $|R_p|$ to be even when $v_2(p+1) \ge 3$ (where $2 \le v_2(N_p) < v_2(p+1)$ can occur).

---

## Theorem 2. Exact Hasse–Weil $L$-Function Factorization on $B = E^{10}$ and Automorphic Blindness on the C.E.-Universal Incidence Family $L \subset Y^N \times E^2$

### Statement

Let $E : y^2 = x^3 - 2$, $P = (3, 5)$, and $\psi_E$ be as in Theorem 1.

1. **(Automorphy and Coates–Wiles vanishing on the vertex abelian variety $B = E^{10}$.)** Let $B = B_0 \times E^2 = E^{10}/\mathbb Q$ be the vertex abelian variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix). Then for every prime $p$ (including the bad primes $p = 2, 3$), the local Euler factors of $L(E/\mathbb Q, s)$ and $L(\psi_E, s)$ coincide identically, so
   \[
     L(E/\mathbb Q, s) = L(\psi_E, s) = L(f_E, s)
   \]
   for the unique weight-$2$ cuspidal CM newform $f_E(\tau) = \sum_{(\mathfrak a, 6) = 1} \psi_E(\mathfrak a) q^{N_{K/\mathbb Q}(\mathfrak a)} \in S_2^{\mathrm{new}}(\Gamma_0(1728))$. Consequently,
   \[
     L(H^1(B), s) = L(\psi_E, s)^{10} = L(f_E, s)^{10}
   \]
   is automorphic (associated to the isobaric sum $\pi_{f_E}^{\boxplus 10}$ on $\mathrm{GL}_{20}(\mathbb A_{\mathbb Q})$), extends to an entire function on $\mathbb C$, satisfies the functional equation
   \[
     \Lambda(H^1(B), s) := \left(\left(\frac{\sqrt{1728}}{2\pi}\right)^s \Gamma(s) L(\psi_E, s)\right)^{10} = +\Lambda(H^1(B), 2 - s),
   \]
   and vanishes at the central point $s = 1$ to order
   \[
     \operatorname{ord}_{s=1} L(H^1(B), s) = 10\,\operatorname{ord}_{s=1} L(E/\mathbb Q, s) \ge 10.
   \]
2. **(Complete Hasse–Weil $L$-function blindness on the c.e.-universal incidence family.)** Let $L \subset Y^N \times E^2$ be the smooth proper family over $E^2$ of `EightManinClassTheorems/EightManinClassTheorems.md` (§1), with fibre dimension $2d$ and c.e.-universal Manin incidence
   \[
     L_{eP, nP}(\mathbb Q) \cap [a^N]_{R, Y^N(\mathbb Q)} \neq \varnothing \;\Longleftrightarrow\; n \in W_e \qquad (e, n \in \mathbb N).
   \]
   Then for **every** rational base point $(t, s) \in E^2(\mathbb Q)$, the fibre $L_{t, s}$ satisfies:
   - $L(H^1(L_{t, s}), s) = L(\psi_E, s)^{2d} = L(f_E, s)^{2d}$ (entire, automorphic, with $\operatorname{ord}_{s=1} L(H^1(L_{t, s}), s) \ge 2d$);
   - for every degree $0 \le k \le 4d$, the Hasse–Weil $L$-function $L(H^k(L_{t, s}), s)$ is a finite product of shifted Hecke $L$-functions of powers of $\psi_E$, $\zeta(s - r)$, and $L(\chi_{-3}, s - r)$ that is **strictly independent** of $(t, s) \in E^2(\mathbb Q)$.

   In particular, the full Hasse–Weil zeta function $Z(L_{t, s}, s) = \prod_{k=0}^{4d} L(H^k(L_{t, s}), s)^{(-1)^k}$ and all automorphic/analytic invariants of the fibres are completely blind to the c.e.-complete Manin incidence predicate $n \in W_e$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (§1: smooth proper family $L \subset Y^N \times E^2$ isomorphic over $E^2$ to $E^{2d} \times E^2$; Appendix: $B = E^{10}$).
- Theorem 1 above.
- Hecke (1920), functional equation and entireness of Größßencharakter $L$-functions; Hecke–Shimura automorphic induction for imaginary quadratic Größßencharaktere; Coates–Wiles (1977, *On the conjecture of Birch and Swinnerton-Dyer*, Invent. Math. 39, Theorem 1).

### Proof

**Step 1: Exact Euler-factor equality $L(E/\mathbb Q, s) = L(\psi_E, s)$ at every prime $p$.**
We compare the local Euler factors of $L(E/\mathbb Q, s)$ and $L(\psi_E, s)$ at every rational prime $p$:
- **Bad primes $p \in \{2, 3\}$:** By Theorem 1(1), $E$ has additive reduction at $p = 2$ and $p = 3$, so the local Euler factor of $L(E/\mathbb Q, s)$ at $p \in \{2, 3\}$ is $1$. By Theorem 1(2), the conductor of $\psi_E$ is $\mathfrak f_{\psi_E} = (24) = (2)^3(\sqrt{-3})^2$, which is divisible by both primes $(2)$ and $(\sqrt{-3})$ of $\mathcal O_K$ lying over $2$ and $3$. Hence the local Euler factors of $L(\psi_E, s)$ at $(2)$ and $(\sqrt{-3})$ are also $1$.
- **Good ordinary primes $p \equiv 1 \pmod 3$:** Here $(p) = \mathfrak p \overline{\mathfrak p}$ splits in $\mathcal O_K$, with $\psi_E(\overline{\mathfrak p}) = \overline{\psi_E(\mathfrak p)}$, $\psi_E(\mathfrak p)\overline{\psi_E(\mathfrak p)} = p$, and $\psi_E(\mathfrak p) + \overline{\psi_E(\mathfrak p)} = a_p(E)$ by Theorem 1(3). Thus the product of the two Euler factors of $L(\psi_E, s)$ above $p$ is
  \[
    (1 - \psi_E(\mathfrak p)p^{-s})^{-1}(1 - \overline{\psi_E(\mathfrak p)}p^{-s})^{-1}
    = (1 - a_p(E)p^{-s} + p^{1-2s})^{-1}
    = L_p(E/\mathbb Q, s).
  \]
- **Good supersingular primes $p \ge 5$, $p \equiv 2 \pmod 3$:** Here $(p)$ is inert in $\mathcal O_K$ of norm $p^2$. The unique generator of $(p)$ congruent to $1 \pmod 3$ is $-p$, and $N_{K/\mathbb Q}(-p) = p^2 \equiv 1 \pmod 8$, so $\psi_E((p)) = -p$. Thus the single Euler factor of $L(\psi_E, s)$ above $p$ is
  \[
    (1 - (-p)(p^2)^{-s})^{-1} = (1 + p^{1 - 2s})^{-1} = (1 - a_p(E)p^{-s} + p^{1-2s})^{-1} = L_p(E/\mathbb Q, s),
  \]
  since $a_p(E) = 0$ by Theorem 1(3).

Therefore $L(E/\mathbb Q, s) = L(\psi_E, s)$ identically for $\operatorname{Re}(s) > 3/2$.

**Step 2: Automorphy, functional equation, and Coates–Wiles vanishing on $B = E^{10}$.**
By Hecke's theorem on primitive Größßencharaktere of nontrivial infinity type $(1, 0)$, $L(\psi_E, s)$ extends to an entire function on $\mathbb C$ and satisfies the functional equation $\Lambda(\psi_E, s) = w(\psi_E)\Lambda(\psi_E, 2 - s)$ with conductor $|D_K| N_{K/\mathbb Q}(\mathfrak f_{\psi_E}) = 3 \cdot 24^2 = 1728$ and root number $w(\psi_E) \in \{\pm 1\}$ (since $\overline{L(\psi_E, \bar s)} = L(\psi_E, s)$). By Hecke–Shimura, $f_E(\tau) = \sum_{(\mathfrak a, 6) = 1} \psi_E(\mathfrak a) q^{N_{K/\mathbb Q}(\mathfrak a)}$ is a cuspidal newform in $S_2^{\mathrm{new}}(\Gamma_0(1728))$ with $L(f_E, s) = L(\psi_E, s)$.

For $B = E^{10}$, the Künneth formula in $\ell$-adic étale cohomology gives a $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-equivariant isomorphism
\[
  H^1(B_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^1(E_{\overline{\mathbb Q}}, \mathbb Q_\ell)^{\oplus 10}.
\]
Taking $I_p$-invariants commutes with finite direct sums, so for every prime $p$ (taking $\ell \neq p$),
\[
  H^1(B_{\overline{\mathbb Q}}, \mathbb Q_\ell)^{I_p} \cong \bigl(H^1(E_{\overline{\mathbb Q}}, \mathbb Q_\ell)^{I_p}\bigr)^{\oplus 10},
\]
and hence $L_p(H^1(B), s) = L_p(E/\mathbb Q, s)^{10}$ at every prime $p$. Globally, $L(H^1(B), s) = L(\psi_E, s)^{10} = L(f_E, s)^{10}$, which is entire and satisfies $\Lambda(H^1(B), s) = w(\psi_E)^{10} \Lambda(H^1(B), 2 - s) = +\Lambda(H^1(B), 2 - s)$ because $w(\psi_E)^2 = 1$.

By Theorem 1(1), $P = (3, 5) \in E(\mathbb Q)$ has infinite order, so $E(\mathbb Q)$ is infinite. Because $E/\mathbb Q$ has CM by the maximal order $\mathcal O_K$ of $K = \mathbb Q(\sqrt{-3})$ (class number $1$), the Coates–Wiles theorem gives $L(E/\mathbb Q, 1) = 0$, i.e. $\operatorname{ord}_{s=1} L(E/\mathbb Q, s) \ge 1$. Therefore $\operatorname{ord}_{s=1} L(H^1(B), s) = 10\,\operatorname{ord}_{s=1} L(E/\mathbb Q, s) \ge 10$.

**Step 3: Constancy of all Hasse–Weil $L$-functions on the fibres $L_{t, s}$.**
By `EightManinClassTheorems/EightManinClassTheorems.md` (§1), the family $L \to E^2$ is isomorphic over $E^2$ to $E^{2d} \times E^2$. Consequently, for every $(t, s) \in E^2(\mathbb Q)$, the fibre $L_{t, s}$ is isomorphic over $\mathbb Q$ to the fixed abelian variety $E^{2d}$. In degree $1$, the exact same Künneth argument as in Step 2 gives $L(H^1(L_{t, s}), s) = L(\psi_E, s)^{2d} = L(f_E, s)^{2d}$ with $\operatorname{ord}_{s=1} L(H^1(L_{t, s}), s) \ge 2d$.

For arbitrary $0 \le k \le 4d$, the Künneth decomposition
\[
  H^k(L_{t, s, \overline{\mathbb Q}}, \mathbb Q_\ell)
  \cong \bigoplus_{\substack{i_1 + \dots + i_{2d} = k \\ i_j \in \{0, 1, 2\}}} \bigotimes_{j=1}^{2d} H^{i_j}(E_{\overline{\mathbb Q}}, \mathbb Q_\ell)
\]
is independent of $(t, s) \in E^2(\mathbb Q)$. Since $H^0(E) = \mathbb Q_\ell$, $H^2(E) = \mathbb Q_\ell(-1)$, and $H^1(E) \cong \operatorname{Ind}_K^{\mathbb Q}(\psi_{E,\ell})$ (where $\psi_{E,\ell}$ is the $\ell$-adic character associated to $\psi_E$), every tensor power $H^1(E)^{\otimes m}$ decomposes over $\overline{\mathbb Q}_\ell$ into a direct sum of twists of $\operatorname{Ind}_K^{\mathbb Q}(\psi_{E,\ell}^a \bar\psi_{E,\ell}^b)$ ($a + b = m$, with the diagonal terms $a = b$ contributing $\operatorname{Ind}_K^{\mathbb Q}(\mathbb Q_\ell(-a)) \cong \mathbb Q_\ell(-a) \oplus \chi_{-3}(-a)$). Hence every $L(H^k(L_{t,s}), s)$ is a finite product of shifted Hecke $L$-functions of powers of $\psi_E$, $\zeta(s - r)$, and $L(\chi_{-3}, s - r)$, and is strictly constant across $(t, s) \in E^2(\mathbb Q)$. $\square$

### Why New

This theorem bridges the Diophantine/recursion-theoretic incidence family $L \subset Y^N \times E^2$ of `EightManinClassTheorems/EightManinClassTheorems.md` (§1) with the Langlands/automorphic $L$-function framework. It establishes that the vertex abelian variety $B = E^{10}$ and every fibre $L_{t, s}$ have completely explicit, automorphic, entire $L$-functions with forced high-order central vanishing ($\ge 10$ on $B$, $\ge 2d$ on $L_{t,s}$), while demonstrating a sharp structural blindness: the entire Hasse–Weil zeta function $Z(L_{t, s}, s)$ is constant in $(t, s)$ and therefore carries zero information about the c.e.-complete Manin $R$-class incidence $L_{eP, nP}(\mathbb Q) \cap [a^N]_R \neq \varnothing$.

### Weakest Step

The weakest step is the lower bound $\operatorname{ord}_{s=1} L(E/\mathbb Q, s) \ge 1$ (giving $\ge 10$ on $B$ and $\ge 2d$ on $L_{t,s}$) rather than exact equality: proving $\operatorname{ord}_{s=1} L(E/\mathbb Q, s) = 1$ requires showing $L'(E/\mathbb Q, 1) \neq 0$, which lies beyond purely qualitative algebraic methods without verified numerical computation or an explicit Gross–Zagier height check.

---

## Theorem 3. Artin–Hecke and Langlands $L$-Function Blindness in Low Degrees on $Y$ and $Y_{\mathrm{univ}}$

### Statement

1. **(Pure Tate / Riemann-zeta low-degree $L$-functions on $Y$.)** Let $Y/\mathbb Q$ be the smooth projective geometrically simply connected variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), constructed as a smooth ample divisor inside the complete intersection $W \subset \mathbb P^m \times D$ of $c$ smooth ample divisors, where $D \subset \mathbb P^{N+1}$ is a smooth projective hypersurface of dimension $N > c + m + 5$ and $d_Y := \dim Y = m + N - c - 1$. Then $\min(d_Y, N) \ge 19$, and for every degree $0 \le k < \min(d_Y, N)$ (in particular, for all $0 \le k \le 18$) and every prime $\ell$,
   \[
     H^k(Y_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong
     \begin{cases}
       0 & \text{if } k \text{ is odd}, \\
       \mathbb Q_\ell(-r)^{\oplus (\min(r, m) + 1)} & \text{if } k = 2r \text{ is even},
     \end{cases}
   \]
   as $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-representations. Consequently, at **every** prime $p$ (with no bad-prime exceptions), the global Hasse–Weil $L$-function is
   \[
     L(H^k(Y), s) =
     \begin{cases}
       1 & \text{if } k \text{ is odd}, \\
       \zeta(s - r)^{\min(r, m) + 1} & \text{if } k = 2r \text{ is even},
     \end{cases}
     \qquad (0 \le k < \min(d_Y, N)),
   \]
   completely independent of the universal finitely presented group $G$, the CM elliptic curve $E : y^2 = x^3 - 2$, its Größßencharakter $\psi_E$, and the wild Manin $R$-class $U_a$.

2. **(Equator-blind low-degree $L$-functions on $Y_{\mathrm{univ}}$.)** Let $Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$ be the smooth projective canonically polarized variety of `UniversalManinREquivalence/UniversalRChains.md` (§3), cut out as a smooth complete intersection of $c$ divisors in an ample linear system $|L_V|$ with dimension $D_0 = m + N - c > \dim Z \ge 1$, over a positive-genus smooth projective geometrically integral curve $C/\mathbb Q$ with $C(\mathbb Q) = \{p\}$. Then for every $0 \le k < D_0$ and every prime $\ell$, restriction induces a $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-equivariant isomorphism
   \[
     H^k((\mathbb P^m \times C^N)_{\overline{\mathbb Q}}, \mathbb Q_\ell) \xrightarrow{\;\sim\;} H^k(Y_{\mathrm{univ}, \overline{\mathbb Q}}, \mathbb Q_\ell).
   \]
   In particular, since $D_0 \ge 2$, the degree-$1$ Hasse–Weil $L$-function is
   \[
     L(H^1(Y_{\mathrm{univ}}), s) = L(H^1(C), s)^N,
   \]
   and every $L(H^k(Y_{\mathrm{univ}}), s)$ ($0 \le k < D_0$) depends only on $(C, m, N)$ and is completely independent of the equator scheme $W_D$, the elliptic curve $A$, the Harpaz–Skorobogatov surface $T$, and the $R$-equivalence relation on $Y_{\mathrm{univ}}(\mathbb Q)$.

3. **(Isospectral low-degree pairs with opposite $R$-equivalence complexity.)** Assuming $\mathbb Z$ is Diophantine in $\mathbb Q$ (as in `UniversalManinREquivalence/UniversalRChains.md`), fixing a single Poonen singleton curve $C/\mathbb Q$ and padding the two constructions (diagonal equator vs. c.e.-universal equator) to common parameters $(m, c, D_0, N)$ yields two smooth projective canonically polarized varieties $Y_1, Y_2/\mathbb Q$ of dimension $D_0$ such that
   \[
     L(H^k(Y_1), s) = L(H^k(Y_2), s) \qquad \text{for all } 0 \le k < D_0
   \]
   (in particular $L(H^1(Y_1), s) = L(H^1(Y_2), s) = L(H^1(C), s)^N$), while $R$-equivalence on the marked elliptic curve $A \hookrightarrow Y_1$ is decidable (diagonal) and on $A \hookrightarrow Y_2$ is c.e.-universal.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: construction of $Y \subset W \subset \mathbb P^m \times D$ with $N > c + m + 5$ and $\dim Z = 11$).
- `UniversalManinREquivalence/UniversalRChains.md` (§1–§3: smooth complete intersection $Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$ of codimension $c$ and dimension $D_0$, with both the conditional c.e.-universal equator and the unconditional diagonal equator).
- Artin vanishing for $\ell$-adic étale cohomology of affine varieties (SGA 4, Exposé XIV, Cor. 3.2) and Poincaré duality (Milne, *Étale Cohomology*, Ch. VI).

### Proof

**Step 1: Complete-intersection Lefschetz theorem in $\ell$-adic cohomology.**
We first prove the following general lemma without assuming smoothness of intermediate intersections: *Let $V/\mathbb Q$ be a smooth projective variety of dimension $d$, let $L$ be an ample line bundle on $V$, and let $X = V(s_1, \dots, s_c) \subset V$ be a smooth complete intersection of codimension $c$ cut out by $s_1, \dots, s_c \in H^0(V, L)$, of dimension $d_X = d - c$. Then for every prime $\ell$ and every $0 \le k < d_X$, restriction induces a $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-equivariant isomorphism $H^k(V_{\overline{\mathbb Q}}, \mathbb Q_\ell) \xrightarrow{\sim} H^k(X_{\overline{\mathbb Q}}, \mathbb Q_\ell)$.*

*Proof of lemma.* Set $U := V \setminus X = \bigcup_{i=1}^c U_i$, where $U_i := V \setminus V(s_i)$. Because $L$ is ample, each $U_i$ is affine, and since $V$ is separated, every finite intersection $U_{i_0 \dots i_p} = U_{i_0} \cap \dots \cap U_{i_p}$ is a smooth affine variety of dimension $d$. For each $n \ge 1$, consider the Čech spectral sequence for the finite Zariski open cover $\{U_i\}_{i=1}^c$ of $U_{\overline{\mathbb Q}}$:
\[
  E_1^{p, q} = \bigoplus_{1 \le i_0 < \dots < i_p \le c} H^q(U_{i_0 \dots i_p, \overline{\mathbb Q}}, \mathbb Z/\ell^n\mathbb Z) \;\Longrightarrow\; H^{p+q}(U_{\overline{\mathbb Q}}, \mathbb Z/\ell^n\mathbb Z).
\]
By Artin vanishing, $H^q(U_{i_0 \dots i_p, \overline{\mathbb Q}}, \mathbb Z/\ell^n\mathbb Z) = 0$ for all $q > d$. Moreover $E_1^{p, q} = 0$ for all $p \ge c$. Hence $H^i(U_{\overline{\mathbb Q}}, \mathbb Z/\ell^n\mathbb Z) = 0$ for all $i > d + c - 1$ and all $n \ge 1$. Taking $\varprojlim_n$ and tensoring with $\mathbb Q_\ell$ gives $H^i(U_{\overline{\mathbb Q}}, \mathbb Q_\ell) = 0$ for all $i > d + c - 1$.

Since $U_{\overline{\mathbb Q}}$ is smooth of dimension $d$, Poincaré duality yields
\[
  H^j_c(U_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^{2d - j}(U_{\overline{\mathbb Q}}, \mathbb Q_\ell)^\vee(-d) = 0
  \quad\text{whenever } 2d - j > d + c - 1, \text{ i.e., } j \le d - c = d_X.
\]
In the $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-equivariant long exact sequence of compactly supported cohomology for $X \hookrightarrow V \hookleftarrow U$,
\[
  H^k_c(U_{\overline{\mathbb Q}}, \mathbb Q_\ell) \to H^k(V_{\overline{\mathbb Q}}, \mathbb Q_\ell) \to H^k(X_{\overline{\mathbb Q}}, \mathbb Q_\ell) \to H^{k+1}_c(U_{\overline{\mathbb Q}}, \mathbb Q_\ell),
\]
both outer terms vanish whenever $k + 1 \le d_X$, i.e., $k < d_X$. This proves the lemma.

**Step 2: Proof of (1) for $Y \subset \mathbb P^m \times D$.**
In `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), $Z \subset \mathbb P^m$ is a union of $\mathbb P^1$-bundles over $B = E^{10}$, so $\dim Z = 11$. Since $Z$ is a proper subscheme of $\mathbb P^m$ (for instance $B$ embeds in the common block while private blocks are nontrivial), $m \ge \dim Z + 1 = 12$ and $c \ge 1$. Because $N > c + m + 5$, we have $N \ge 1 + 12 + 6 = 19$ and
\[
  d_Y = m + N - c - 1 \ge m + (m + 6) - 1 = 2m + 5 \ge 29 > 19,
\]
so $\min(d_Y, N) \ge 19$.

Applying the lemma with $c = 1$ to the smooth hypersurface $D \subset \mathbb P^{N+1}$ (of dimension $N$) gives, for all $0 \le j < N$,
\[
  H^j(D_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^j(\mathbb P^{N+1}_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong
  \begin{cases}
    \mathbb Q_\ell(-j/2) & \text{if } j \text{ is even}, \\
    0 & \text{if } j \text{ is odd}.
  \end{cases}
\]
Applying the lemma inductively to the $c$ smooth ample sections defining $W \subset \mathbb P^m \times D$ and then to the smooth ample divisor $Y \subset W$ gives, for all $0 \le k < d_Y$,
\[
  H^k(Y_{\overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^k((\mathbb P^m \times D)_{\overline{\mathbb Q}}, \mathbb Q_\ell)
  \cong \bigoplus_{i + j = k} H^i(\mathbb P^m_{\overline{\mathbb Q}}, \mathbb Q_\ell) \otimes H^j(D_{\overline{\mathbb Q}}, \mathbb Q_\ell).
\]
For $k < \min(d_Y, N)$, every summand has $j \le k < N$, so both factors vanish in odd degrees. Hence $H^k(Y_{\overline{\mathbb Q}}, \mathbb Q_\ell) = 0$ when $k$ is odd, giving $L(H^k(Y), s) = 1$. When $k = 2r < \min(d_Y, N)$, the nonzero summands correspond to pairs $(a, b)$ with $a + b = r$, $0 \le a \le m$, and $b \ge 0$ (automatically $2b \le 2r < N$), of which there are $\min(r, m) + 1$, each contributing $\mathbb Q_\ell(-a) \otimes \mathbb Q_\ell(-b) = \mathbb Q_\ell(-r)$.

For every rational prime $p$, choose a prime $\ell \neq p$. The cyclotomic representation $\mathbb Q_\ell(-r)$ is unramified at $p$ (regardless of whether $Y$ has good reduction at $p$), with geometric Frobenius $\operatorname{Frob}_p$ acting as multiplication by $p^r$. Hence the local Euler factor at every prime $p$ is $(1 - p^{r - s})^{-(\min(r, m) + 1)}$, and globally $L(H^{2r}(Y), s) = \zeta(s - r)^{\min(r, m) + 1}$.

**Step 3: Proof of (2) and (3) for $Y_{\mathrm{univ}} \subset \mathbb P^m \times C^N$.**
Applying Step 1 directly to the smooth complete intersection $Y_{\mathrm{univ}} \subset V = \mathbb P^m \times C^N$ of $c$ divisors in the ample system $|L_V|$ gives a $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-equivariant isomorphism
\[
  H^k((\mathbb P^m \times C^N)_{\overline{\mathbb Q}}, \mathbb Q_\ell) \xrightarrow{\;\sim\;} H^k(Y_{\mathrm{univ}, \overline{\mathbb Q}}, \mathbb Q_\ell)
\]
for every $0 \le k < D_0$. Since $D_0 > \dim Z \ge 1$, we have $1 < D_0$; by Künneth and $H^1(\mathbb P^m_{\overline{\mathbb Q}}, \mathbb Q_\ell) = 0$,
\[
  H^1(Y_{\mathrm{univ}, \overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^1(C_{\overline{\mathbb Q}}, \mathbb Q_\ell)^{\oplus N}.
\]
Taking $I_p$-invariants at every prime $p$ (with $\ell \neq p$) gives $L(H^1(Y_{\mathrm{univ}}), s) = L(H^1(C), s)^N$, and similarly every $L(H^k(Y_{\mathrm{univ}}), s)$ for $0 \le k < D_0$ is determined solely by $H^*(C_{\overline{\mathbb Q}}, \mathbb Q_\ell)$ and $(m, N)$.

Finally, for (3), fix a single Poonen singleton curve $C/\mathbb Q$ with $C(\mathbb Q) = \{p\}$, and let $Z_1 \subset \mathbb P^{m_1}$ (diagonal equator) and $Z_2 \subset \mathbb P^{m_2}$ (c.e.-universal equator, assuming $\mathbb Z$ is Diophantine in $\mathbb Q$) be the two reduced double-cone schemes of `UniversalManinREquivalence/UniversalRChains.md` (§1–§2). Embed both linearly into $\mathbb P^m$ for $m := \max(m_1, m_2)$, choose a common $D_0 > \max(\dim Z_1, \dim Z_2)$ with $D_0 \ge m + \max(\dim Z_1, \dim Z_2)$, choose a common degree $a_0 > m + 1$ generating both ideal sheaves, and pad both lists of defining equations with zero equations to a common length $c > m + D_0$. Then $N = c - m + D_0$ is identical for both envelopes $Y_1, Y_2 \subset \mathbb P^m \times C^N$, so Part (2) gives $H^k(Y_{1, \overline{\mathbb Q}}, \mathbb Q_\ell) \cong H^k(Y_{2, \overline{\mathbb Q}}, \mathbb Q_\ell)$ as $\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$-representations, and hence $L(H^k(Y_1), s) = L(H^k(Y_2), s)$, for all $0 \le k < D_0$. $\square$

### Why New

Theorem 3 establishes a quantitative **cohomological and $L$-function blindness theorem** for both Manin $R$-equivalence constructions:
- On $Y$ (`EightManinClassTheorems/EightManinClassTheorems.md`), all Hasse–Weil $L$-functions below degree $19$ are pure powers of shifted Riemann zeta functions (with zero bad-prime discrepancies), hiding the entire CM elliptic curve $E$ and universal group $G$ inside middle-and-higher primitive cohomology.
- On $Y_{\mathrm{univ}}$ (`UniversalManinREquivalence/UniversalRChains.md`), the proof via the affine Čech spectral sequence + Artin vanishing avoids any assumption of smooth intermediate intersections and produces pairs of smooth projective canonically polarized varieties with identical $L(H^k, s)$ for all $k < D_0$ (including identical $L(H^1, s) = L(H^1(C), s)^N$) yet opposite decidability of Manin $R$-equivalence.

### Weakest Step

The weakest step is the degree ceiling $k < \min(d_Y, N)$ (resp. $k < D_0$): in the middle cohomology $H^{d_Y}(Y_{\overline{\mathbb Q}}, \mathbb Q_\ell)$ (resp. $H^{D_0}(Y_{\mathrm{univ}, \overline{\mathbb Q}}, \mathbb Q_\ell)$), the Lefschetz isomorphism breaks down and primitive cohomology enters; whether $L(H^{d_Y}(Y), s)$ or $L(H^{D_0}(Y_{\mathrm{univ}}), s)$ is automorphic or even analytically continuable is completely open.

---

## Candidates Examined and Killed

| Candidate Idea | Status | Exact Reason Killed |
| :--- | :---: | :--- |
| **K1.** Claiming $2 \mid N_p \iff P_p \notin 2E(\mathbb F_p) \iff \left(\frac{3-\alpha_p}{p}\right) = -1$ for all supersingular primes $p \equiv 2 \pmod 3$ ($p > 5$). | **Killed (False)** | False when $p \equiv 11 \pmod{12}$: then $4 \mid (p+1) = \#E(\mathbb F_p)$, so elements of even order (including the unique $2$-torsion point $(\alpha_p, 0)$) lie inside $2E(\mathbb F_p)$. The true equivalence is $v_2(N_p) = v_2(p+1) \iff \left(\frac{3-\alpha_p}{p}\right) = -1$, which reduces to $2 \mid N_p$ only for $p \equiv 5 \pmod{12}$. |
| **K2.** Claiming exact analytic rank $\operatorname{ord}_{s=1} L(H^1(B), s) = 10$ (and $\operatorname{ord}_{s=1} L(H^1(L_{t,s}), s) = 2d$) without computation. | **Killed (Blocked)** | Coates–Wiles (1977) rigorously yields $\operatorname{ord}_{s=1} L(E/\mathbb Q, s) \ge 1$ from $P = (3, 5)$ having infinite order, but proving $L'(E/\mathbb Q, 1) \neq 0$ requires verified numerical evaluation or a Gross–Zagier height calculation on a specific Heegner point. |
| **K3.** Proving positive Dirichlet density of primes $p$ where the mod-$p$ Manin $R$-class fills all of $E(\mathbb F_p)$ (i.e., $N_p = \#E(\mathbb F_p)$). | **Killed (Blocked by GRH)** | This is the Lang–Trotter elliptic analogue of Artin's primitive root conjecture for the single fixed CM curve $E$ and point $P$; positive density (Gupta–Murty 1986) is conditional on GRH, and even infinitude of such primes is open unconditionally for a fixed $E$. |
| **K4.** Proving automorphy and meromorphic continuation of the full Hasse–Weil zeta function $Z(Y, s)$ or middle-degree $L(H^{d_Y}(Y), s)$. | **Killed (Blocked by Langlands)** | At $k = d_Y \ge 29$, primitive cohomology of high Hodge level enters $H^{d_Y}(Y_{\overline{\mathbb Q}}, \mathbb Q_\ell)$; automorphy and meromorphic continuation of $L(H^{d_Y}(Y), s)$ are open instances of the Langlands/Hasse–Weil conjectures. |
| **K5.** Distinguishing accepted vs. rejected pairs $(eP, nP)$ in $L \subset Y^N \times E^2$ via Néron models, conductors, or Tamagawa numbers of the fibres $L_{eP, nP}$. | **Killed (Trivially false)** | Since $L \cong E^{2d} \times E^2$ over $E^2$, every fibre $L_{t, s}$ is isomorphic over $\mathbb Q$ to the fixed abelian variety $E^{2d}$. All intrinsic arithmetic invariants (Néron model, conductor, Tamagawa numbers, $L$-functions) are strictly constant in $(t, s)$; only the ambient embedding $L_{t, s} \hookrightarrow Y^N$ varies. |

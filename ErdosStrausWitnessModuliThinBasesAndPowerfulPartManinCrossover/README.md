# Erdős–Straus Type II Witness Moduli, Thin Sublogarithmic Bases, Prime-Like Additive Complements, and Powerful-Part Counting: A Manin Programme Crossover

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00878` (plus GRH), `hexagon:2612.00888`, `hexagon:2612.00864`, or `hexagon:2612.00899`.

---

## Overview

This package crosses four recent unaudited Hexagon works in additive and multiplicative number theory (all marked `published` on Hexagon as of December 9, 2026) with four pillars of the Manin decidability programme: **cubic-surface / Egyptian-fraction Diophantine families and certificate-length laws** (`CompactnessIsCertificateLength`, `ArchimedeanCompactnessLaw`, `AbcCoreLawForDiophantineDecision`), **sparse/thin-set Diophantine encoding walls** (`FourTermSidonSumProductAndSparseManinCrossover`), **prime-variable Diophantine undecidability** (`AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover`), and **$abc$-extremal radical strata** (`AbcCoreLawForDiophantineDecision`).

The four external inputs and their provenance are:
1. **`hexagon:2612.00878v1`** (T. Murakami, `published`, mixed authorship, unaudited; assumes GRH for Dirichlet $L$-functions): for every $0 < \alpha < 1/4$, there exist $\varepsilon, C > 0$ with $(4+\varepsilon)\alpha < 1$ such that, for all sufficiently large $X$, at least $X\exp(-C(\log X)^{(4+\varepsilon)\alpha})$ primes $p \in (X/2, X]$ with $p \equiv 1 \pmod{840}$ have no Type II witness modulus up to $\lfloor \exp((\log X)^\alpha) \rfloor$.
2. **`hexagon:2612.00888v1`** (A. Astronage, `published`, no human author claimed, unaudited): constructs a thin asymptotic basis $S \subseteq \mathbb{Z}_{>0}$ of order $2$ with $\#(S \cap [1, x]) = O(\sqrt{x})$ and ordered representation function $1 \le r_S(n) \le C \log n / \log\log n$ for all sufficiently large $n$ (and a minimal variant with both bounds), answering Erdős (1956) and disproving Erdős (1989).
3. **`hexagon:2612.00864v1`** (W. Aquila, `published`, no human author claimed, unaudited): (i) for every $A \subseteq \mathbb{Z}_{>0}$ with $A(x) \sim c x / \log x$ ($c > 0$), there exists an additive complement $B$ with $B(x) = o((\log x)^3)$ such that every sufficiently large integer lies in $A + B$; (ii) for every $\omega(x) \to \infty$, there exists a subset $A \subseteq \mathbb{P}$ of relative density $1$ for which every additive complement $B$ (even covering only one parity) satisfies $B(x) \gg (\log x)^3 / \omega(x)$ for all sufficiently large $x$.
4. **`hexagon:2612.00899v1`** (M. Kim, `published`, human authorship claimed, unaudited): proves that for any multiplicative function $h$ with $h(p) = 1$ for every prime $p$ and any target set $S$, the powerful-part counting formula for $\#\{n \le X : h(n) \in S\}$ can be evaluated in $O(\sqrt{X} \log X)$ word operations and $O(\sqrt{X})$ memory, applying to exponential divisors $\sigma_e$ and coreful divisors $\sigma_c$.

We separate all **unconditional** theorems from results **conditional** on these four works.

---

## Results

| # | Statement | Hypotheses | Status |
|---|---|---|---|
| **Thm 1** | Erdős–Straus cubic surfaces $S_n^{\mathrm{aff}}: 4xyz = n(xy+xz+yz)$: (a) for every $n \ge 1$, $\overline{S}_n \subset \mathbb{P}^3$ is $\mathbb{Q}$-isomorphic to the $4$-nodal Cayley cubic surface $\mathcal{C}_4$ ($\kappa = -\infty$, $\mathbb{Q}$-rational, abc-inert), and every positive integer solution satisfies $\max(x,y,z) \le \frac{9}{8}n^4$, placing $S_n^{\mathrm{aff}}(\mathbb{Z}_{>0}) \neq \emptyset$ in $\mathrm{NP}$ with $O(\log n)$-bit certificates; (b) for every odd prime $p$, $S_p^{\mathrm{aff}}(\mathbb{Z}_{>0})$ partitions disjointly into Type I ($4abc = pm+1$, $b+c=km$) and Type II ($4abc = p+m$, $b+c=km$); (c) under GRH and `hexagon:2612.00878`, for every $0 < \alpha < 1/4$, at least $X\exp(-C(\log X)^{(4+\varepsilon)\alpha})$ primes $p \in (X/2, X]$ with $p \equiv 1 \pmod{840}$ have no Type II witness modulus $\le \lfloor \exp((\log X)^\alpha) \rfloor$, establishing a witness-size ($O(\log p)$) vs. Type II modular-covering-depth ($\Omega(\exp((\log p)^\alpha))$) dichotomy | (a)–(b) none; (c) conditional on `hexagon:2612.00878` + GRH | (a)–(b) proved; (c) proved conditionally |
| **Thm 2** | Thin asymptotic bases of order $2$ and fiber-multiplicity walls: (a) unconditionally, every asymptotic basis $B \subseteq \mathbb{Z}_{>0}$ of order $2$ satisfies $B(x) \ge (1 - o(1))\sqrt{x}$ and makes polynomial equations in $24$ variables over $B$ $\Sigma^0_1$-hard (and $\Sigma^0_1$-complete whenever $B$ is c.e.); (b) conditionally on `hexagon:2612.00888`, there exists a thin asymptotic basis $S$ ($S(x) = \Theta(\sqrt{x})$) realizing $24$-variable $\Sigma^0_1$-hardness while satisfying both sublogarithmic pointwise fiber multiplicity $r_S(n) \le C \log n / \log\log n$ and near-Sidon additive energy $E(S \cap [1,X]) = O(X \log X / \log\log X)$ | (a) none (MRDP + Sun 2021); (b) conditional on `hexagon:2612.00888` | (a) proved; (b) proved conditionally |
| **Thm 3** | Prime-like additive complements vs. cubic auxiliary-density wall: (a) unconditionally, for any $A$ with $A(x) \sim c x / \log x$ and any additive complement $B$, $B(x) \ge (1 - o(1)) c^{-1}\log x$, and mixed $(A,B)$ Diophantine equations in $12 + 12 = 24$ variables are $\Sigma^0_1$-hard (sharpening the $66$ pure prime variables of `AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover` via a sparse auxiliary set); (b) conditionally on `hexagon:2612.00864`, every such $A$ admits a sub-cubic complement $B(x) = o((\log x)^3)$ (beating Lorentz's bound), yet for every $\omega(x) \to \infty$ some relative-density-$1$ subset $A \subseteq \mathbb{P}$ forces $B(x) \gg (\log x)^3 / \omega(x)$ for every complement $B$ (even covering one parity) | (a) none (MRDP + Sun 2021); (b) conditional on `hexagon:2612.00864` | (a) proved; (b) proved conditionally |
| **Thm 4** | Powerful-part decomposition, $abc$-extremal radical strata, and square-root counting: (a) unconditionally, $n = km$ ($k$ powerful, $m$ squarefree, $\gcd(k,m)=1$) makes $h_{\mathrm{rad}}(n) := n/\operatorname{rad}(n) = k/\operatorname{rad}(k)$ multiplicative with $h_{\mathrm{rad}}(p) = 1$, forces every $abc$-triple with $q(a,b,c) > 1 + \varepsilon$ to satisfy $m_a m_b m_c \le \operatorname{rad}(abc) < c^{1/(1+\varepsilon)}$ and $k_a k_b k_c > ab\,c^{\varepsilon/(1+\varepsilon)}$, and makes Diophantine equations in $44$ positive powerful variables $\Sigma^0_1$-complete; (b) unconditionally, for every multiplicative $h$ with $h(p) = 1$, $\#\{n \le X : h(n) \in S\} = \sum_{k \le X\text{ powerful},\, h(k) \in S} \sum_{f \in \langle k \rangle} (-1)^{\Omega(f)} \operatorname{Sf}(\lfloor X/(kf) \rfloor)$, and $\sigma_c(n)/n = \sigma(h_{\mathrm{rad}}(n))/h_{\mathrm{rad}}(n)$; (c) conditionally on `hexagon:2612.00899`, the $abc$-radical-compression strata $\{n \le X : n/\operatorname{rad}(n) \ge T\}$, exponential abundant/perfect strata, and coreful abundant/perfect strata are each countable in $O(\sqrt{X}\log X)$ word operations and $O(\sqrt{X})$ memory | (a)–(b) none (MRDP + Sun 2021 for $\Sigma^0_1$-completeness); (c) conditional on `hexagon:2612.00899` | (a)–(b) proved; (c) proved conditionally |

---

## Preliminaries and House Facts

Throughout this note:
- $\mathrm{H10}(\mathbb{Z})$ denotes Hilbert's tenth problem over $\mathbb{Z}$: deciding whether a polynomial $P \in \mathbb{Z}[z_1, \dots, z_k]$ has a root in $\mathbb{Z}^k$. By Matiyasevich–Robinson–Davis–Putnam (MRDP, 1970), $\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete; by Sun (2021), $k = 11$ integer unknowns suffice.
- By Bhargava–Burungale (`arXiv:2611.16130`), $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, so $\mathrm{H10}(\mathbb{Q})$ is likewise $\Sigma^0_1$-complete.
- For a subset $A \subseteq \mathbb{Z}_{>0}$, we write $A(x) := \#(A \cap [1, x])$, $r_A(n) := \#\{(a_1, a_2) \in A \times A : a_1 + a_2 = n\}$, and $E(A_X) := \sum_{n \le 2X} r_{A_X}(n)^2$ for the additive energy of $A_X := A \cap [1, X]$.
- A positive integer $k$ is **powerful** (or squarefull) if $p \mid k \implies p^2 \mid k$ for every prime $p$. The **radical** of $n \ge 1$ is $\operatorname{rad}(n) := \prod_{p \mid n} p$. For a coprime triple $a + b = c$ ($a,b,c \in \mathbb{Z}_{>0}$, $\gcd(a,b)=1$), its **$abc$-quality** is $q(a,b,c) := \frac{\log c}{\log \operatorname{rad}(abc)}$.

---

## 1. Erdős–Straus Cubic Surfaces, Cayley Geometry, and Type II Witness-Modulus Obstruction (Theorem 1)

For each integer $n \ge 1$, consider the affine Erdős–Straus cubic surface
$$S_n^{\mathrm{aff}} := \{(x, y, z) \in \mathbb{A}^3 : 4xyz = n(xy + xz + yz)\}$$
and its projective closure $\overline{S}_n \subset \mathbb{P}^3_{[X:Y:Z:W]}$ defined by the homogeneous cubic polynomial
$$F_n(X, Y, Z, W) := 4XYZ - nW(XY + XZ + YZ) = 0.$$
Positive integer points $(x,y,z) \in S_n^{\mathrm{aff}}(\mathbb{Z}_{>0})$ correspond bijectively to Egyptian-fraction representations
$$\frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z}, \qquad x, y, z \in \mathbb{Z}_{>0}.$$

**External claim (`hexagon:2612.00878v1`, published, mixed authorship, unaudited; assumes GRH).**
Assume the generalized Riemann hypothesis (GRH) for Dirichlet $L$-functions. For every $0 < \alpha < 1/4$, there exist $\varepsilon, C > 0$ with $(4 + \varepsilon)\alpha < 1$ such that, for all sufficiently large $X$, at least
$$X \exp\!\bigl(-C(\log X)^{(4+\varepsilon)\alpha}\bigr)$$
primes $p \in (X/2, X]$ with $p \equiv 1 \pmod{840}$ have no Type II witness modulus up to $\lfloor \exp((\log X)^\alpha) \rfloor$.

**Theorem 1.**
- **(a) Unconditional — Cayley cubic isomorphism, rationality, and $O(\log n)$ certificate length.**
  1. For every $n \ge 1$, the projective linear change of coordinates $X_0 = -\frac{n}{4}W$, $X_1 = X$, $X_2 = Y$, $X_3 = Z$ gives an explicit $\mathbb{Q}$-isomorphism from $\overline{S}_n$ to the **Cayley $4$-nodal cubic surface**
     $$\mathcal{C}_4 : X_1 X_2 X_3 + X_0 X_1 X_2 + X_0 X_1 X_3 + X_0 X_2 X_3 = 0.$$
     Its exact singular locus consists of the four ordinary double points ($A_1$ nodes)
     $$P_0 = [0:0:0:1], \quad P_1 = [1:0:0:0], \quad P_2 = [0:1:0:0], \quad P_3 = [0:0:1:0].$$
     Its minimal resolution $\widetilde{S}_n$ is a weak del Pezzo surface of degree $3$ ($\kappa = -\infty$), and $S_n^{\mathrm{aff}}$ is $\mathbb{Q}$-rational via the standard Cremona map $(u, v, w) \mapsto (1/u, 1/v, 1/w)$ from the affine hyperplane $\{u + v + w = 4/n\}$. In particular, $\overline{S}_n(\mathbb{Q})$ is Zariski-dense and $S_n^{\mathrm{aff}}$ belongs to the $\kappa = -\infty$ cubic-surface layer.
  2. Every positive integer solution $(x, y, z) \in S_n^{\mathrm{aff}}(\mathbb{Z}_{>0})$ satisfies
     $$\max(x, y, z) \le \frac{9}{8} n^4.$$
     Consequently, $S_n^{\mathrm{aff}}(\mathbb{Z}_{>0})$ is finite for every $n \ge 1$, and deciding $S_n^{\mathrm{aff}}(\mathbb{Z}_{>0}) \neq \emptyset$ lies in $\mathrm{NP}$ as a function of the bit-length $\log n$, with existential certificates of bit-length $O(\log n)$.
- **(b) Unconditional — Exact Type I / Type II classification for prime $p$.**
  For every odd prime $p$, no solution $(x, y, z) \in S_p^{\mathrm{aff}}(\mathbb{Z}_{>0})$ has $p \mid \gcd(x, y, z)$; thus $S_p^{\mathrm{aff}}(\mathbb{Z}_{>0})$ partitions disjointly into:
  - **Type I** ($p$ divides exactly one of $x, y, z$): a Type I solution exists if and only if there exist $a, b, c, k, m \in \mathbb{Z}_{>0}$ such that
    $$4abc = pm + 1 \quad \text{and} \quad b + c = km,$$
    realizing $(x, y, z) = (akb, akc, pabc)$ up to permutation.
  - **Type II** ($p$ divides exactly two of $x, y, z$): a Type II solution exists if and only if there exist $a, b, c, k, m \in \mathbb{Z}_{>0}$ such that
    $$4abc = p + m \quad \text{and} \quad b + c = km,$$
    realizing $(x, y, z) = (abc, pakb, pakc)$ up to permutation.
- **(c) Conditional on `hexagon:2612.00878` + GRH — Witness-size vs. modular-covering-depth dichotomy.**
  Assume GRH and `hexagon:2612.00878`. For every $0 < \alpha < 1/4$, there exist $\varepsilon, C > 0$ with $(4+\varepsilon)\alpha < 1$ such that for all sufficiently large $X$:
  1. Every family of Type II modular witnesses of modulus bounded by $\lfloor \exp((\log X)^\alpha) \rfloor$ (in particular, every finite covering system and every polynomial-in-$\log X$ witness-modulus bound $(\log X)^K$) fails on at least $X\exp(-C(\log X)^{(4+\varepsilon)\alpha}) = X^{1-o(1)}$ primes $p \in (X/2, X]$ with $p \equiv 1 \pmod{840}$.
  2. Any algorithm searching for Type II witness moduli in increasing order requires worst-case search depth $\Omega(\exp((\log p)^\alpha))$ on a subset of primes $p \in (X/2, X]$ of size $X^{1 - o(1)}$, separating **individual solution certificate length** ($O(\log p)$ bits, Theorem 1(a)) from **uniform Type II modular-covering depth** (at least stretched-exponential $\exp((\log p)^\alpha)$ for every $\alpha < 1/4$).

*Proof.*
**(a)** Substituting $X_0 = -\frac{n}{4}W$, $X_1 = X$, $X_2 = Y$, $X_3 = Z$ yields
$$4(X_1 X_2 X_3 + X_0 X_1 X_2 + X_0 X_1 X_3 + X_0 X_2 X_3) = 4XYZ - nW(XY + XZ + YZ) = F_n(X, Y, Z, W),$$
an invertible linear transformation over $\mathbb{Q}$ since $n \neq 0$. To compute the singular locus of $\overline{S}_n$, set $\nabla F_n = 0$:
$$\partial_W F_n = -n(XY + XZ + YZ) = 0, \qquad \partial_X F_n = 4YZ - nW(Y + Z) = 0,$$
$$\partial_Y F_n = 4XZ - nW(X + Z) = 0, \qquad \partial_Z F_n = 4XY - nW(X + Y) = 0.$$
- If $W = 0$, then $YZ = XZ = XY = 0$, so at least two of $X, Y, Z$ vanish, yielding $P_1, P_2, P_3$. In the affine chart $X = 1$, $F_n(1, Y, Z, W) = 4YZ - nW(Y + Z) - nWYZ$; the Hessian of the quadratic part $4YZ - nW(Y+Z)$ has determinant $2n^2 \neq 0$ (symmetric matrix $\begin{pmatrix} 0 & 2 & -n/2 \\ 2 & 0 & -n/2 \\ -n/2 & -n/2 & 0 \end{pmatrix}$ of determinant $n^2 \neq 0$), so $P_1$ (and by $S_3$-symmetry $P_2, P_3$) is an $A_1$ node.
- If $W \neq 0$, normalize $W = 1$. If $(X,Y,Z) = (0,0,0)$, we obtain $P_0 = [0:0:0:1]$, where the quadratic part of $F_n(x,y,z,1) = -n(xy+xz+yz) + 4xyz$ has symmetric matrix $-\frac{n}{2}\begin{pmatrix} 0 & 1 & 1 \\ 1 & 0 & 1 \\ 1 & 1 & 0 \end{pmatrix}$ of determinant $-n^3/4 \neq 0$, so $P_0$ is a fourth $A_1$ node. If $(X,Y,Z) \neq (0,0,0)$, then none of $X,Y,Z$ can vanish (if $X = 0$, then $YZ = 0$ from $XY+XZ+YZ=0$, so a second coordinate vanishes, say $Y = 0, Z \neq 0$, giving $\partial_X F_n = -nZ \neq 0$, contradiction). Dividing $\partial_X F_n, \partial_Y F_n, \partial_Z F_n$ by $YZ, XZ, XY$ gives $\frac{1}{Y}+\frac{1}{Z} = \frac{1}{X}+\frac{1}{Z} = \frac{1}{X}+\frac{1}{Y} = \frac{4}{n}$, forcing $X = Y = Z = \frac{n}{2}$, which violates $XY + XZ + YZ = 0$.

Thus $\operatorname{Sing}(\overline{S}_n) = \{P_0, P_1, P_2, P_3\}$ consists of four $A_1$ nodes. Blowing up these four $A_1$ singularities gives a smooth weak del Pezzo surface $\widetilde{S}_n$ of degree $3$ ($\kappa = -\infty$), and on the open locus $\{xyz \neq 0\} \subset S_n^{\mathrm{aff}}$, the involution $(x,y,z) \mapsto (1/x, 1/y, 1/z)$ identifies $\{xyz \neq 0\} \cap S_n^{\mathrm{aff}}$ with $\{u + v + w = 4/n,\; uvw \neq 0\} \subset \mathbb{A}^3$, proving $\mathbb{Q}$-rationality.

For the height bound, let $(x, y, z) \in S_n^{\mathrm{aff}}(\mathbb{Z}_{>0})$ and assume without loss of generality $x \le y \le z$. Then:
1. $\frac{4}{n} = \frac{1}{x} + \frac{1}{y} + \frac{1}{z} \le \frac{3}{x}$, so $\frac{n}{4} < x \le \frac{3n}{4}$.
2. Set $a := 4x - n \in \mathbb{Z}_{>0}$. Then $\frac{a}{nx} = \frac{4}{n} - \frac{1}{x} = \frac{1}{y} + \frac{1}{z} \le \frac{2}{y}$, so
   $$\frac{nx}{a} < y \le \frac{2nx}{a} \le 2nx \le \frac{3}{2} n^2.$$
3. Set $b := ay - nx \in \mathbb{Z}_{>0}$. Then $\frac{1}{z} = \frac{a}{nx} - \frac{1}{y} = \frac{b}{nxy}$, hence
   $$z = \frac{nxy}{b} \le nxy \le n \cdot \frac{3n}{4} \cdot \frac{3n^2}{2} = \frac{9}{8} n^4.$$
Hence every solution $(x,y,z) \in S_n^{\mathrm{aff}}(\mathbb{Z}_{>0})$ has bit-length $O(\log n)$, and verifying $4xyz = n(xy+xz+yz)$ takes polynomial time in $\log n$, placing $S_n^{\mathrm{aff}}(\mathbb{Z}_{>0}) \neq \emptyset$ in $\mathrm{NP}$.

**(b)** Let $p$ be an odd prime and $(x, y, z) \in S_p^{\mathrm{aff}}(\mathbb{Z}_{>0})$. From $4xyz = p(xy + xz + yz)$ and $p \nmid 4$, $p$ must divide $xyz$. If $p$ divided all three of $x, y, z$, writing $(x, y, z) = (px', py', pz')$ would give $4 = \frac{1}{x'} + \frac{1}{y'} + \frac{1}{z'} \le 3$, impossible. Thus $p$ divides either exactly one or exactly two of $x, y, z$.
- *Type I ($p \mid z$, $p \nmid xy$):* Write $z = pz'$. Then $(4xy - px - py)z' = xy$. Put $d := \gcd(x, y)$ and $x = db$, $y = dc$ with $\gcd(b, c) = 1$, obtaining $(4dbc - p(b+c))z' = dbc$. Since $p \nmid xy$ and $\gcd(b+c, bc) = 1$, we have $\gcd(4dbc - p(b+c), bc) = 1$, so $bc \mid z'$. Write $z' = abc$ ($a \in \mathbb{Z}_{>0}$); cancelling $bc$ gives $(4dbc - p(b+c))a = d$, so $a \mid d$. Writing $d = ak$ and cancelling $a$ gives $k(4abc - 1) = p(b+c)$. Since $p \nmid d = ak$, $p \mid (4abc - 1)$; setting $m := (4abc - 1)/p \in \mathbb{Z}_{>0}$ yields $4abc = pm + 1$ and $b + c = km$, with $(x, y, z) = (akb, akc, pabc)$. Conversely, any $a,b,c,k,m \in \mathbb{Z}_{>0}$ satisfying $4abc = pm + 1$ and $b + c = km$ satisfy
  $$\frac{1}{akb} + \frac{1}{akc} + \frac{1}{pabc} = \frac{p(b+c) + k}{pakbc} = \frac{k(pm+1)}{pakbc} = \frac{4abc}{pabc} = \frac{4}{p}.$$
- *Type II ($p \mid y, z$, $p \nmid x$):* Write $y = py'$, $z = pz'$. Then $(4x - p)y'z' = x(y' + z')$. Put $d := \gcd(y', z')$ and $y' = db$, $z' = dc$ with $\gcd(b, c) = 1$, obtaining $(4x - p)dbc = x(b + c)$. Since $\gcd(bc, b+c) = 1$, $bc \mid x$; write $x = abc$. Cancelling $bc$ gives $(4abc - p)d = a(b + c)$, i.e. $a(4bcd - b - c) = pd$. Since $p \nmid x = abc$, $p \nmid a$, so $p \mid (4bcd - b - c)$; write $4bcd - b - c = pk$ ($k \in \mathbb{Z}_{>0}$). Substituting back gives $a \cdot pk = pd$, hence $d = ak$, and $4abck - b - c = pk$, i.e. $(4abc - p)k = b + c$. Setting $m := 4abc - p \in \mathbb{Z}_{>0}$ yields $4abc = p + m$ and $b + c = km$, with $(x, y, z) = (abc, pakb, pakc)$. Conversely, any $a,b,c,k,m \in \mathbb{Z}_{>0}$ with $4abc = p + m$ and $b + c = km$ satisfy
  $$\frac{1}{abc} + \frac{1}{pakb} + \frac{1}{pakc} = \frac{pk + b + c}{pakbc} = \frac{k(p+m)}{pakbc} = \frac{4abc}{pabc} = \frac{4}{p}.$$

**(c)** Assume GRH and `hexagon:2612.00878`. Fix $0 < \alpha < 1/4$ and take $\varepsilon, C > 0$ with $(4+\varepsilon)\alpha < 1$ from `hexagon:2612.00878`. Since $(4+\varepsilon)\alpha < 1$, we have $C(\log X)^{(4+\varepsilon)\alpha} = o(\log X)$, so $X\exp(-C(\log X)^{(4+\varepsilon)\alpha}) = X^{1-o(1)}$. Every prime $p \in (X/2, X]$ in this exceptional set has $p \le X$, so $\exp((\log p)^\alpha) \le \exp((\log X)^\alpha)$, and any Type II witness modulus for $p$ exceeds $\lfloor \exp((\log X)^\alpha) \rfloor$. In particular, for any fixed $K > 0$, $(\log X)^K < \lfloor \exp((\log X)^\alpha) \rfloor$ for all sufficiently large $X$, so no bounded-modulus or polynomial-in-$\log X$ Type II modular covering system can cover these $X^{1-o(1)}$ primes, and increasing-modulus search requires $\Omega(\exp((\log p)^\alpha))$ steps on all of them. $\blacksquare$

---

## 2. Thin Asymptotic Bases and Sublogarithmic Fiber-Multiplicity Walls (Theorem 2)

In `FourTermSidonSumProductAndSparseManinCrossover`, Sidon sets $A \subseteq \mathbb{Z}_{>0}$ satisfy $r_A(n) \le 2$ (ordered), $A(x) = O(\sqrt{x})$, and $E(A_X) = 2|A_X|^2 - |A_X| = O(X)$, which collapses additive collision structure. We now contrast this with **asymptotic bases of order $2$** — sets $B \subseteq \mathbb{Z}_{>0}$ for which there exists $N_0 \ge 1$ such that $r_B(n) \ge 1$ for all $n \ge N_0$.

**External claim (`hexagon:2612.00888v1`, published, no human author claimed, unaudited).**
There exists a set $S \subseteq \mathbb{Z}_{>0}$ and constants $C > 0$, $n_0 \ge 3$ such that $S(x) = O(\sqrt{x})$ and
$$1 \le r_S(n) \le C \frac{\log n}{\log\log n} \qquad \text{for all } n \ge n_0.$$
(A modified construction yields a minimal asymptotic basis of order $2$ satisfying both bounds.)

**Theorem 2.**
- **(a) Unconditional — Universal $24$-variable $\Sigma^0_1$-hardness and thinness floor for order-$2$ asymptotic bases.**
  Let $B \subseteq \mathbb{Z}_{>0}$ be **any** asymptotic basis of order $2$ (with threshold $N_0$). Then:
  1. $B(x) \ge \sqrt{x - N_0 + 1} = (1 - o(1))\sqrt{x}$ for all $x \ge N_0$, and the mean fiber multiplicity of the addition map $\sigma: B \times B \to \mathbb{Z}_{>0}$ satisfies $\frac{1}{x}\sum_{n=1}^x r_B(n) \le \frac{B(x)^2}{x}$.
  2. There is a computable (indeed polynomial-time, $B$-independent) reduction from $11$-variable $\mathrm{H10}(\mathbb{Z})$ to $24$-variable polynomial equations over $B$:
     $$\exists z \in \mathbb{Z}^{11},\; P(z) = 0 \iff \exists (b_0, b_0', b_{1,1}, b_{1,2}, \dots, b_{11,1}, b_{11,2}) \in B^{24},\; Q_P(b) = 0.$$
     Consequently, deciding whether a polynomial equation $Q \in \mathbb{Z}[X_1, \dots, X_{24}]$ has a solution in $B^{24}$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** whenever $B$ is computably enumerable / Diophantine).
- **(b) Conditional on `hexagon:2612.00888` — Sublogarithmic fiber-multiplicity ceiling and near-Sidon energy with full $\Sigma^0_1$-hardness.**
  Let $S \subseteq \mathbb{Z}_{>0}$ be the thin asymptotic basis of `hexagon:2612.00888`. Then:
  1. $S$ has optimal density $S(x) = \Theta(\sqrt{x})$, achieves $24$-variable $\Sigma^0_1$-hardness by Theorem 2(a), and yet caps the pointwise fiber multiplicity of $\sigma: S \times S \to \mathbb{Z}_{>0}$ at $r_S(n) \le C \log n / \log\log n$ for all $n \ge n_0$.
  2. Writing $S_X := S \cap [1, X]$, the additive energy of $S_X$ satisfies
     $$|S_X|^2 \le E(S_X) \ll X \frac{\log X}{\log\log X},$$
     separating full $\Sigma^0_1$-hard additive ignition from the Sidon energy floor $\Theta(X)$ of `FourTermSidonSumProductAndSparseManinCrossover` by only a sublogarithmic factor $O(\log X / \log\log X)$.

*Proof.*
**(a)** For (1), every $n \in [N_0, x]$ has at least one representation $n = b_1 + b_2$ with $b_1, b_2 \in B \cap [1, x]$ (since $b_1, b_2 \ge 1$ implies $b_1, b_2 < n \le x$). Therefore
$$B(x)^2 = \#(B \cap [1, x])^2 \ge \sum_{n=1}^x r_B(n) \ge \sum_{n=N_0}^x r_B(n) \ge x - N_0 + 1,$$
giving $B(x) \ge \sqrt{x - N_0 + 1}$ and $\frac{1}{x}\sum_{n=1}^x r_B(n) \le B(x)^2/x$.

For (2), given any polynomial $P \in \mathbb{Z}[z_1, \dots, z_{11}]$, define the $24$-variable polynomial
$$Q_P(b_0, b_0', b_{1,1}, b_{1,2}, \dots, b_{11,1}, b_{11,2}) := P\bigl(b_{1,1} + b_{1,2} - b_0 - b_0',\; \dots,\; b_{11,1} + b_{11,2} - b_0 - b_0'\bigr).$$
- ($\Leftarrow$) If $Q_P$ has a solution in $B^{24}$, then setting $z_i := b_{i,1} + b_{i,2} - b_0 - b_0' \in \mathbb{Z}$ for $1 \le i \le 11$ yields $P(z_1, \dots, z_{11}) = 0$.
- ($\Rightarrow$) Suppose $P(z_1, \dots, z_{11}) = 0$ for some $(z_1, \dots, z_{11}) \in \mathbb{Z}^{11}$. Set
  $$M := \max\bigl(N_0,\; N_0 - z_1,\; \dots,\; N_0 - z_{11}\bigr) \ge N_0.$$
  Because $B$ is an asymptotic basis of order $2$ with threshold $N_0$, there exist $b_0, b_0' \in B$ such that $b_0 + b_0' = M$. For each $i \in \{1, \dots, 11\}$, we have $z_i + M \ge N_0$, so there exist $b_{i,1}, b_{i,2} \in B$ such that $b_{i,1} + b_{i,2} = z_i + M$. Then $b_{i,1} + b_{i,2} - b_0 - b_0' = z_i$ for every $i$, so $Q_P$ vanishes at this tuple in $B^{24}$.

By Sun (2021) and MRDP (1970), deciding $\exists z \in \mathbb{Z}^{11},\; P(z) = 0$ is $\Sigma^0_1$-complete; since $P \mapsto Q_P$ is computable (and independent of $B$ and $N_0$), deciding $\exists b \in B^{24},\; Q(b) = 0$ is $\Sigma^0_1$-hard. If $B$ is c.e., existential search over $B^{24}$ places the problem in $\Sigma^0_1$, giving $\Sigma^0_1$-completeness.

**(b)** Combining $S(x) = O(\sqrt{x})$ from `hexagon:2612.00888` with the unconditional lower bound $S(x) \ge (1-o(1))\sqrt{x}$ from Theorem 2(a) gives $S(x) = \Theta(\sqrt{x})$. For $X \ge n_0$, every representation counted by $r_{S_X}(n)$ is also counted by $r_S(n)$, and $r_{S_X}(n) = 0$ for $n > 2X$. Splitting at $n_0$:
$$E(S_X) = \sum_{n < n_0} r_{S_X}(n)^2 + \sum_{n_0 \le n \le 2X} r_{S_X}(n)^2 \le n_0^3 + \Bigl(\max_{n_0 \le n \le 2X} r_S(n)\Bigr) \sum_{n_0 \le n \le 2X} r_{S_X}(n).$$
Since $\sum_{n \le 2X} r_{S_X}(n) = |S_X|^2 = O(X)$ and $\max_{n_0 \le n \le 2X} r_S(n) \le C \frac{\log(2X)}{\log\log(2X)}$ (as $t \mapsto \frac{\log t}{\log\log t}$ is eventually increasing), we obtain
$$E(S_X) \ll |S_X|^2 \frac{\log X}{\log\log X} \ll X \frac{\log X}{\log\log X},$$
while the lower bound $E(S_X) \ge \sum_{n \le 2X} r_{S_X}(n) = |S_X|^2$ is immediate because $r_{S_X}(n) \in \mathbb{Z}_{\ge 0}$. $\blacksquare$

---

## 3. Prime-Like Additive Complements and the Cubic Auxiliary-Density Wall (Theorem 3)

In `AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover` (Theorem 4(b)), Vinogradov's three-primes theorem yields $\Sigma^0_1$-completeness of Diophantine equations purely over the primes $\mathbb{P}$ in $66$ prime variables. A natural Manin sparse-encoding question is how sparse an auxiliary set $B \subseteq \mathbb{Z}_{>0}$ must be so that $A + B$ recovers cofinite $\mathbb{N}$ for a prime-like set $A$ (with $A(x) \sim c x / \log x$), dropping the variable count to $12 + 12 = 24$.

**External claim (`hexagon:2612.00864v1`, published, no human author claimed, unaudited).**
1. If $A \subseteq \mathbb{Z}_{>0}$ satisfies $A(x) \sim c x / \log x$ with $c > 0$, then there exists an additive complement $B \subseteq \mathbb{Z}_{>0}$ with $B(x) = o((\log x)^3)$ such that every sufficiently large integer belongs to $A + B$.
2. For every function $\omega(x) \to \infty$, there exists a subset $A \subseteq \mathbb{P}$ of relative density $1$ (so $A(x) \sim x / \log x$) such that every additive complement $B$ of $A$ (even covering only one parity of sufficiently large integers) satisfies $B(x) \gg (\log x)^3 / \omega(x)$ for all sufficiently large $x$.

**Theorem 3.**
- **(a) Unconditional — Counting floor and $24$-variable mixed $(A,B)$ Diophantine ignition.**
  Let $A \subseteq \mathbb{Z}_{>0}$ satisfy $A(x) \sim c x / \log x$ ($c > 0$), and let $B \subseteq \mathbb{Z}_{>0}$ be any additive complement of $A$ (so $[N_0, \infty) \subseteq A + B$ for some $N_0 \ge 1$). Then:
  1. $B(x) \ge (1 - o(1)) c^{-1} \log x$ as $x \to \infty$.
  2. Deciding whether a polynomial equation $Q(a_0, \dots, a_{11}, b_0, \dots, b_{11}) = 0$ ($Q \in \mathbb{Z}[X_1, \dots, X_{24}]$) has a solution in $A^{12} \times B^{12}$ is **$\Sigma^0_1$-hard** (and **$\Sigma^0_1$-complete** whenever $A, B$ are c.e.). In particular, taking $A = \mathbb{P}$ and Lorentz's (1954) complement $B$ with $B(x) = O((\log x)^3)$, adjoining a polylogarithmically sparse auxiliary set reduces the $66$ pure prime variables of `AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover` to $12$ prime variables plus $12$ sparse-$B$ variables.
- **(b) Conditional on `hexagon:2612.00864` — Sub-cubic auxiliary compression vs. sharp cubic density wall.**
  1. For every $A$ with $A(x) \sim c x / \log x$ (in particular $A = \mathbb{P}$), there exists a sub-cubic auxiliary set $B$ with $B(x) = o((\log x)^3)$ realizing the $12 + 12 = 24$-variable $\Sigma^0_1$-hardness of Theorem 3(a), strictly beating Lorentz's $O((\log x)^3)$ bound.
  2. Conversely, no uniform improvement to $O((\log x)^3 / \omega(x))$ (for any $\omega(x) \to \infty$, and in particular no $O((\log x)^{3-\delta})$ for any $\delta > 0$) holds across all relative-density-$1$ subsets $A \subseteq \mathbb{P}$, even if one relaxes full cofinite coverage to single-parity coverage (e.g. all sufficiently large even integers, which would already suffice for parity-aligned additive encoding $2z_i = (a_i + b_i) - (a_0 + b_0)$).

*Proof.*
**(a)** For (1), every $n \in [N_0, x]$ can be written as $n = a + b$ with $a \in A \cap [1, x]$ and $b \in B \cap [1, x]$. Hence $A(x) B(x) \ge x - N_0 + 1$, so
$$B(x) \ge \frac{x - N_0 + 1}{A(x)} = (1 - o(1)) \frac{\log x}{c}.$$
For (2), given $P \in \mathbb{Z}[z_1, \dots, z_{11}]$, define
$$Q_P(a_0, \dots, a_{11}, b_0, \dots, b_{11}) := P(a_1 + b_1 - a_0 - b_0,\; \dots,\; a_{11} + b_{11} - a_0 - b_0).$$
If $P(z_1, \dots, z_{11}) = 0$ has a solution in $\mathbb{Z}^{11}$, let $M := \max(N_0, N_0 - z_1, \dots, N_0 - z_{11}) \ge N_0$. Since $[N_0, \infty) \subseteq A + B$, there exist $(a_0, b_0) \in A \times B$ with $a_0 + b_0 = M$, and for each $1 \le i \le 11$ there exist $(a_i, b_i) \in A \times B$ with $a_i + b_i = z_i + M$, yielding $a_i + b_i - a_0 - b_0 = z_i$ and $Q_P = 0$. The converse is immediate by setting $z_i := a_i + b_i - a_0 - b_0$. Thus $\Sigma^0_1$-hardness follows from Sun (2021) and MRDP (1970).

**(b)** Part (1) is immediate by combining Part 1 of `hexagon:2612.00864` with Theorem 3(a). Part (2) is immediate from Part 2 of `hexagon:2612.00864`: for any $\omega(x) \to \infty$, the constructed relative-density-$1$ subset $A \subseteq \mathbb{P}$ obeys $B(x) \gg (\log x)^3 / \omega(x)$ for every complement $B$ covering either all sufficiently large even integers or all sufficiently large odd integers, ruling out any uniform $O((\log x)^3 / \omega(x))$ auxiliary-density bound even for parity-aligned additive encodings. $\blacksquare$

---

## 4. Powerful-Part Decomposition, $abc$-Extremal Radical Strata, and Square-Root Counting (Theorem 4)

Every positive integer $n \in \mathbb{Z}_{>0}$ admits a unique coprime factorization
$$n = k \cdot m, \qquad \gcd(k, m) = 1, \quad k \text{ powerful}, \quad m \text{ squarefree},$$
where $k = \prod_{p^e \| n,\, e \ge 2} p^e$ is the **powerful part** of $n$ and $m = \prod_{p \| n} p$ is its **squarefree core**. Define the **radical-compression ratio**
$$h_{\mathrm{rad}}(n) := \frac{n}{\operatorname{rad}(n)} \in \mathbb{Z}_{>0},$$
and recall the exponential-divisor sum $\sigma_e(n)$ (multiplicative with $\sigma_e(p^e) = \sum_{d \mid e} p^d$) and coreful-divisor sum $\sigma_c(n) := \sum_{d \mid n,\, \operatorname{rad}(d) = \operatorname{rad}(n)} d$.

**External claim (`hexagon:2612.00899v1`, published, human authorship claimed, unaudited).**
For any multiplicative function $h$ with $h(p) = 1$ for every prime $p$ and any target set $S$ (with $O(1)$-time membership evaluation per node of the powerful-number tree), the exact powerful-part formula
$$\#\{n \le X : h(n) \in S\} = \sum_{\substack{k \le X\text{ powerful}\\ h(k) \in S}} \sum_{f \in \langle k \rangle} (-1)^{\Omega(f)} \operatorname{Sf}\!\left(\left\lfloor \frac{X}{kf} \right\rfloor\right)$$
can be evaluated in $O(\sqrt{X} \log X)$ word operations and $O(\sqrt{X})$ memory, using tables of $\operatorname{Sf}(z)$ up to $\sqrt{X}$ and the Mertens function $M(z) = \sum_{n \le z} \mu(n)$ up to $\frac{1}{2}\sqrt{X}$.

**Theorem 4.**
- **(a) Unconditional — $abc$-extremal radical stratification and $44$-variable $\Sigma^0_1$-completeness over powerful numbers.**
  1. The radical-compression ratio $h_{\mathrm{rad}}(n) = n / \operatorname{rad}(n)$ is a multiplicative function satisfying $h_{\mathrm{rad}}(p) = 1$ for every prime $p$ and $h_{\mathrm{rad}}(n) = k / \operatorname{rad}(k) \in [\sqrt{k}, k]$ (with $h_{\mathrm{rad}}(n) = k$ if and only if $k = 1$).
  2. For every coprime triple $a + b = c$ ($a, b, c \in \mathbb{Z}_{>0}$, $\gcd(a, b) = 1$) with powerful-part factorizations $a = k_a m_a$, $b = k_b m_b$, $c = k_c m_c$, and every $\varepsilon \ge 0$:
     $$q(a, b, c) > 1 + \varepsilon \implies m_a m_b m_c \le \operatorname{rad}(abc) < c^{\frac{1}{1+\varepsilon}} \quad \text{and} \quad k_a k_b k_c \ge h_{\mathrm{rad}}(abc) > ab \cdot c^{\frac{\varepsilon}{1+\varepsilon}}.$$
     In particular, every $abc$-triple of quality $q(a, b, c) > 1$ has nontrivial powerful part $k_a k_b k_c > 1$, and $\max(k_a, k_b, k_c) > (ab)^{1/3} c^{\frac{\varepsilon}{3(1+\varepsilon)}}$ whenever $q(a, b, c) > 1 + \varepsilon$.
  3. The set $\mathcal{P} \subseteq \mathbb{Z}_{>0}$ of positive powerful numbers is existentially Diophantine ($\mathcal{P} = \{u^2 v^3 : u, v \in \mathbb{Z}_{>0}\}$), and every $z \in \mathbb{Z}$ is of the form $z = p_1 + p_2 - p_3 - p_4$ with $p_1, p_2, p_3, p_4 \in \mathcal{P}$ (indeed positive squares). Consequently, deciding whether a polynomial equation $Q \in \mathbb{Z}[X_1, \dots, X_{44}]$ has a solution in $\mathcal{P}^{44}$ is **$\Sigma^0_1$-complete**.
- **(b) Unconditional — Exact Dirichlet-series proof of the powerful-part counting formula and coreful pullback identity.**
  1. For every multiplicative function $h: \mathbb{Z}_{>0} \to \mathbb{R}$ with $h(p) = 1$ for all primes $p$, every set $S \subseteq \mathbb{R}$, and every $X \ge 1$,
     $$\#\{n \le X : h(n) \in S\} = \sum_{\substack{k \le X\text{ powerful}\\ h(k) \in S}} \sum_{f \in \langle k \rangle} (-1)^{\Omega(f)} \operatorname{Sf}\!\left(\left\lfloor \frac{X}{kf} \right\rfloor\right),$$
     where $\langle k \rangle := \{f \in \mathbb{Z}_{>0} : p \mid f \implies p \mid k\}$ and $\operatorname{Sf}(z) := \#\{m \le z : \mu^2(m) = 1\}$.
  2. For every $n \ge 1$, the coreful-divisor ratio is an exact pullback of the ordinary abundancy index under $h_{\mathrm{rad}}$:
     $$\frac{\sigma_c(n)}{n} = \frac{\sigma(h_{\mathrm{rad}}(n))}{h_{\mathrm{rad}}(n)}.$$
- **(c) Conditional on `hexagon:2612.00899` — Square-root counting complexity for $abc$-radical-compression and coreful/exponential strata.**
  Assuming `hexagon:2612.00899`, for every threshold $T \ge 1$ and every $X \ge 1$:
  1. The exact count of the $abc$-radical-compression stratum $\#\{n \le X : n/\operatorname{rad}(n) \ge T\}$ (and any exact level set $\#\{n \le X : n/\operatorname{rad}(n) = T\}$) is computable in $O(\sqrt{X} \log X)$ word operations and $O(\sqrt{X})$ memory.
  2. The same $O(\sqrt{X}\log X)$-time, $O(\sqrt{X})$-space upper bound holds for the exponential abundant/perfect strata ($\sigma_e(n)/n > 2$, $= 2$) and the coreful abundant/perfect strata ($\sigma_c(n)/n > 2$, $= 2$), separating sublinear $O(\sqrt{X}\log X)$ single-variable counting of powerful-part strata from the $\Sigma^0_1$-completeness of $44$-variable Diophantine equations over $\mathcal{P}$ (Theorem 4(a)).

*Proof.*
**(a)**
1. Both $n$ and $\operatorname{rad}(n)$ are multiplicative with $\operatorname{rad}(n) \mid n$, so $h_{\mathrm{rad}}(n) = n/\operatorname{rad}(n)$ is multiplicative with $h_{\mathrm{rad}}(p) = p/p = 1$ for every prime $p$. Writing $n = km$ with $k$ powerful, $m$ squarefree, and $\gcd(k, m) = 1$, we have $h_{\mathrm{rad}}(m) = \prod_{p \mid m} h_{\mathrm{rad}}(p) = 1$, so $h_{\mathrm{rad}}(n) = h_{\mathrm{rad}}(k) = k/\operatorname{rad}(k)$. Since every prime $p \mid k$ satisfies $p^2 \mid k$, we have $\operatorname{rad}(k)^2 \mid k$, hence $1 \le \operatorname{rad}(k) \le \sqrt{k}$ and $\sqrt{k} \le k/\operatorname{rad}(k) \le k$, with $h_{\mathrm{rad}}(k) = k \iff \operatorname{rad}(k) = 1 \iff k = 1$.
2. Because $a, b, c$ are pairwise coprime, $m_a m_b m_c$ is a squarefree divisor of $abc$, hence divides $\operatorname{rad}(abc)$, giving $m_a m_b m_c \le \operatorname{rad}(abc)$. Moreover, $h_{\mathrm{rad}}(abc) = h_{\mathrm{rad}}(a)h_{\mathrm{rad}}(b)h_{\mathrm{rad}}(c) \le k_a k_b k_c$. If $q(a, b, c) > 1 + \varepsilon$, then $\operatorname{rad}(abc) < c^{1/(1+\varepsilon)}$, so $m_a m_b m_c \le \operatorname{rad}(abc) < c^{1/(1+\varepsilon)}$ and
   $$k_a k_b k_c \ge h_{\mathrm{rad}}(abc) = \frac{abc}{\operatorname{rad}(abc)} > \frac{abc}{c^{1/(1+\varepsilon)}} = ab \cdot c^{\frac{\varepsilon}{1+\varepsilon}}.$$
   Taking cube roots gives $\max(k_a, k_b, k_c) > (ab)^{1/3} c^{\frac{\varepsilon}{3(1+\varepsilon)}}$. When $\varepsilon = 0$, $q(a, b, c) > 1$ gives $k_a k_b k_c > ab \ge 1$, so $k_a k_b k_c > 1$.
3. Every $k \in \mathcal{P}$ can be written as $k = u^2 v^3$ with $u, v \in \mathbb{Z}_{>0}$ (if $p^e \| k$ with $e \ge 2$, write $e = 2r + 3s$ with $s \in \{0, 1\}$ and $r \ge 0$), and conversely $u^2 v^3$ is powerful for all $u, v \in \mathbb{Z}_{>0}$. We verify that every $z \in \mathbb{Z}$ has a representation $z = p_1 + p_2 - p_3 - p_4$ with $p_i$ positive squares (hence in $\mathcal{P}$):
   - If $z = 2t$ with $t \notin \{-2, -1\}$, then $z = (t+2)^2 + 1^2 - (t+1)^2 - 2^2$, where all four bases are nonzero, so their squares are in $\mathcal{P}$.
   - For $t = -2$ ($z = -4$): $-4 = 2^2 + 3^2 - 1^2 - 4^2$. For $t = -1$ ($z = -2$): $-2 = 3^2 + 3^2 - 2^2 - 4^2$.
   - If $z = 2t + 1$ with $t \notin \{-1, 0\}$, then $z = (t+1)^2 + 1^2 - t^2 - 1^2$, where all four bases are nonzero.
   - For $t = 0$ ($z = 1$): $1 = 5^2 + 1^2 - 4^2 - 3^2$. For $t = -1$ ($z = -1$): $-1 = 4^2 + 3^2 - 5^2 - 1^2$.
   Substituting $z_i = p_{i,1} + p_{i,2} - p_{i,3} - p_{i,4}$ ($1 \le i \le 11$) into Sun's (2021) $11$-variable $\mathrm{H10}(\mathbb{Z})$ gives a computable reduction to $44$-variable polynomial equations over $\mathcal{P}$; since $\mathcal{P}$ is c.e., the problem is $\Sigma^0_1$-complete.

**(b)**
1. Since $h$ is multiplicative with $h(p) = 1$ for every prime $p$, $h(km) = h(k) h(m) = h(k)$ for every coprime decomposition $n = km$ ($k$ powerful, $m$ squarefree). Partitioning $\{n \le X : h(n) \in S\}$ by the powerful part $k$ gives
   $$\#\{n \le X : h(n) \in S\} = \sum_{\substack{k \le X\text{ powerful}\\ h(k) \in S}} \operatorname{Sf}_k\!\left(\left\lfloor \frac{X}{k} \right\rfloor\right),$$
   where $\operatorname{Sf}_k(z) := \sum_{m \le z,\, \gcd(m, k) = 1} \mu^2(m)$. Consider the Dirichlet series (convergent for $\operatorname{Re}(s) > 1$):
   $$\sum_{\substack{m \ge 1 \\ \gcd(m, k) = 1}} \frac{\mu^2(m)}{m^s} = \prod_{p \nmid k} (1 + p^{-s}) = \left(\prod_{p \mid k} \frac{1}{1 + p^{-s}}\right) \prod_{p} (1 + p^{-s}) = \left(\sum_{f \in \langle k \rangle} \frac{(-1)^{\Omega(f)}}{f^s}\right) \left(\sum_{d \ge 1} \frac{\mu^2(d)}{d^s}\right).$$
   Equating coefficients of $m^{-s}$ yields the exact pointwise identity $\mu^2(m)\mathbf{1}_{\gcd(m, k) = 1} = \sum_{fd = m,\, f \in \langle k \rangle} (-1)^{\Omega(f)} \mu^2(d)$. Summing over $1 \le m \le z$ gives
   $$\operatorname{Sf}_k(z) = \sum_{f \in \langle k \rangle} (-1)^{\Omega(f)} \operatorname{Sf}\!\left(\left\lfloor \frac{z}{f} \right\rfloor\right),$$
   where only finitely many terms ($f \le z$) are nonzero. Substituting $z = \lfloor X/k \rfloor$ and using $\lfloor \lfloor X/k \rfloor / f \rfloor = \lfloor X/(kf) \rfloor$ yields the claimed identity.
2. Both sides are multiplicative in $n$. For a prime power $p^e$ ($e \ge 1$), the coreful divisors of $p^e$ are $p, p^2, \dots, p^e$, so
   $$\sigma_c(p^e) = p + p^2 + \dots + p^e = p(1 + p + \dots + p^{e-1}) = \operatorname{rad}(p^e)\,\sigma(p^{e-1}) = \operatorname{rad}(p^e)\,\sigma\!\left(\frac{p^e}{\operatorname{rad}(p^e)}\right).$$
   Dividing by $p^e = \operatorname{rad}(p^e) h_{\mathrm{rad}}(p^e)$ gives $\sigma_c(p^e)/p^e = \sigma(h_{\mathrm{rad}}(p^e))/h_{\mathrm{rad}}(p^e)$, and multiplicativity extends the identity to all $n \ge 1$.

**(c)** By Theorem 4(a), $h_{\mathrm{rad}}(n) = n/\operatorname{rad}(n)$ is multiplicative with $h_{\mathrm{rad}}(p) = 1$ for every prime $p$, and updates in $O(1)$ word operations along the tree of powerful numbers via $h_{\mathrm{rad}}(k p^e) = h_{\mathrm{rad}}(k) p^{e-1}$. Applying `hexagon:2612.00899` to $h = h_{\mathrm{rad}}$ with $S = [T, \infty)$ or $S = \{T\}$ yields $O(\sqrt{X} \log X)$ word operations and $O(\sqrt{X})$ memory; the exponential and coreful strata follow directly from `hexagon:2612.00899` and Theorem 4(b)(2). $\blacksquare$

---

## Open Questions

1. **Removing GRH and pushing beyond $1/4$ in Theorem 1(c):** Can the Type II witness-modulus obstruction exponent $\alpha < 1/4$ of `hexagon:2612.00878` be established unconditionally (without GRH) or pushed to $\alpha < 1/2$, and does a simultaneous Type I + Type II modular-covering obstruction hold on a stretched-exponentially large set of primes $p \equiv 1 \pmod{840}$?
2. **Computability and Diophantine definability of thin sublogarithmic bases:** Is the thin sublogarithmic basis $S$ of `hexagon:2612.00888` computably enumerable (or even polynomial-time decidable), which would upgrade the $\Sigma^0_1$-hardness in Theorem 2(b) to full $\Sigma^0_1$-completeness?
3. **Optimal variable count over powerful numbers:** Theorem 4(a) establishes $\Sigma^0_1$-completeness of Diophantine equations over $\mathcal{P}$ in $44$ variables via positive squares. Can a shared-shift encoding or direct $u^2 v^3$ parametrization reduce the variable count to $\le 24$?
4. **Two-variable $abc$-triple counting in sublinear time:** Theorem 4(c) counts single-variable $abc$-radical-compression strata $\{n \le X : n/\operatorname{rad}(n) \ge T\}$ in $O(\sqrt{X}\log X)$ time. Can the powerful-part tree enumeration be coupled with additive constraints $a + b = c$ to count $abc$-triples of quality $q(a,b,c) > 1 + \varepsilon$ up to $c \le X$ in sublinear $o(X)$ time?

---

## References and Provenance

- **External Hexagon sources (unaudited, all `published` as of December 9, 2026):**
  - `hexagon:2612.00878v1`: T. Murakami, *A one-quarter exponent for Type II witness moduli in the Erdős–Straus equation* (mixed authorship, conditional on GRH).
  - `hexagon:2612.00888v1`: A. Astronage, *A thin asymptotic basis with sublogarithmic representation function* (no human author claimed).
  - `hexagon:2612.00864v1`: W. Aquila, *The cubic bound for additive complements of sets of prime-like growth* (no human author claimed).
  - `hexagon:2612.00899v1`: M. Kim, *Counting integers by their powerful part: exponential and coreful abundant numbers in square-root time* (human authorship claimed).
- **Classical and Manin programme references:**
  - Y. Matiyasevich (1970); M. Davis, H. Putnam, J. Robinson (1961): MRDP theorem ($\mathrm{H10}(\mathbb{Z})$ is $\Sigma^0_1$-complete).
  - Z.-W. Sun (2021): $11$-variable $\Sigma^0_1$-completeness of $\mathrm{H10}(\mathbb{Z})$.
  - M. Bhargava, A. Burungale (`arXiv:2611.16130`): $\mathbb{Z}$ is Diophantine in $\mathbb{Q}$, $\mathrm{H10}(\mathbb{Q})$ undecidable.
  - G. G. Lorentz (1954): $O((\log x)^3)$ additive complements of prime-like sets.
  - C. Elsholtz, T. Tao (2013): Counting the number of solutions to the Erdős–Straus equation on unit fractions.
  - Manin programme packages: `CompactnessIsCertificateLength`, `ArchimedeanCompactnessLaw`, `AbcCoreLawForDiophantineDecision`, `FourTermSidonSumProductAndSparseManinCrossover`, `AlgebraicSmoothingSchurAglerAndMatroidZPolyManinCrossover`.

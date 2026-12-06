# Persistent Homology, Spectral Expansion, and Arithmetical Complexity in Manin $R$-Equivalence

This chapter develops three crossover theorems connecting the universal Manin $R$-equivalence variety $Y/\mathbb Q$ of `EightManinClassTheorems/EightManinClassTheorems.md` (and, via a bifiltration corollary, the priced boundary-matroid persistence framework of `StrangeConvexFour/Persistence.md`) with **topological data analysis (Vietoris–Rips persistent homology)**, **expander graphs and super-approximation**, and **effective descriptive/arithmetical complexity**.

Throughout, $Y/\mathbb Q$ denotes the smooth projective geometrically simply connected variety with ample canonical bundle constructed in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, $a \in Y(\mathbb Q)$ is its rational anchor, $E/\mathbb Q$ is the elliptic curve $y^2 = x^3 - 2$ with infinite-order rational point $P = (3,5)$, and $i \colon E^2 \hookrightarrow Y$ is the closed embedding satisfying
\[
  i(x,y) \in U_K := [a]_{R, Y(K)} \;\Longleftrightarrow\; (x,y) = (mP, m^2P) \text{ for some } m \in \mathbb Z
\]
over every field extension $K/\mathbb Q$.

---

## Theorem 1: Vietoris–Rips Persistent Homology Convergence of Finite $R$-Chain Truncations

### Statement

Let $M_2 := i(E^2(\mathbb R)) \subset Y(\mathbb R)$ be the real $2$-torus slice of $Y$, and for each integer $\ell \ge 1$ let
\[
  \Sigma_\ell := \bigl\{i(mP, m^2P) : m \in \mathbb Z,\ |m| \le \ell\bigr\} \subset M_2
\]
be the finite point cloud of $R$-chain vertices of length at most $\ell$ in the arithmetic slice. Equip $M_2$ with either:
1. the flat $\ell_\infty$ product torus metric $d_\infty$ induced by the real elliptic-logarithm Lie group isomorphism $\Phi = (\phi, \phi) \circ i^{-1} \colon M_2 \xrightarrow{\sim} \mathbb T^2 = (\mathbb R/\mathbb Z)^2$ (where $\mathbb R/\mathbb Z$ has circumference $1$), or
2. any smooth Riemannian metric $d_M$ on $M_2$ (for instance, the restriction of the Fubini–Study metric from a projective embedding $Y(\mathbb R) \hookrightarrow \mathbb P^M(\mathbb R)$).

Then:
1. **(Effective Gromov–Hausdorff convergence.)** There exist effective constants $C, c > 0$ (depending only on $E, P, i$, and the chosen metric on $M_2$) such that for all $\ell \ge 3$,
   \[
     d_{\mathrm{GH}}(\Sigma_\ell, M_2) \;\le\; d_H^{M_2}(\Sigma_\ell, M_2) \;\le\; \varepsilon(\ell) := C \exp\!\left(-c\,\frac{\log \ell}{(\log\log \ell)^3}\right).
   \]
2. **(Vietoris–Rips persistence diagram convergence.)** For every field $\mathbb F$ and every homological degree $k \ge 0$, the Vietoris–Rips persistence module $H_k(\mathrm{VR}(M_2); \mathbb F)$ is $q$-tame and
   \[
     d_B\bigl(\mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell)),\, \mathrm{Dgm}_k(\mathrm{VR}(M_2))\bigr) \;\le\; 2\,\varepsilon(\ell) \;\longrightarrow\; 0 \qquad (\ell \to \infty).
   \]
3. **(Exact asymptotic recovery of the $2$-torus Betti numbers.)** There exists an explicit threshold $r_0 > 0$ depending only on $(M_2, d)$ (with $r_0 = 1/3$ for the flat product metric $d_\infty$) such that whenever $8\varepsilon(\ell) < r_0$, the number of persistent bars $(b, d) \in \mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ satisfying $b \le 2\varepsilon(\ell)$ and $d \ge r_0 - 2\varepsilon(\ell)$ is **exactly**
   \[
     b_k(\mathbb T^2) = \binom{2}{k} = \begin{cases} 1 & k = 0, \\ 2 & k = 1, \\ 1 & k = 2, \\ 0 & k \ge 3, \end{cases}
   \]
   even though $\Sigma_\ell$ is finite ($0$-dimensional and totally disconnected) for every $\ell$.

**Corollary (Priced boundary-matroid extraction of torus persistence).** *For any truncation horizon $L \ge 1$, ordering the finitely many pairwise distances in $\Sigma_L$ into integer grades endows the $3$-skeleton of $\mathrm{VR}(\Sigma_L)$ with a two-parameter filtration $\gamma_\sigma = (\max_{v \in \sigma} |m(v)|,\, \mathrm{rk}(\operatorname{diam}(\sigma))) \in \mathbb Z^2$ ($R$-chain length $\times$ Rips scale). By Theorem 1 of `StrangeConvexFour/Persistence.md`, its priced boundary-matroid value oracles reconstruct the bidegrees up to componentwise shifts and compute every persistence rank $\rho_k\bigl((\ell, 2\varepsilon(\ell)), (\ell, r_0 - 2\varepsilon(\ell))\bigr) = \binom{2}{k}$ (for $\ell \le L$ with $8\varepsilon(\ell) < r_0$) in at most $3$ oracle evaluations per query.*

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: arithmetic slice $i \colon E^2 \hookrightarrow Y$, real uniformization of $E: y^2 = x^3 - 2$, $P = (3,5)$).
- `StrangeConvexFour/Persistence.md` (Theorem, parts 1–2: priced boundary-matroid value oracles and 3-query multipersistence rank extraction).
- S. David, *Minorations de formes linéaires de logarithmes elliptiques*, Mém. Soc. Math. France **62** (1995), Théorème 2.1 (and N. Hirata-Kohno, *Invent. Math.* **104** (1991), Théorème 2.1).
- P. Erdős and P. Turán / J. F. Koksma (2D Erdős–Turán–Koksma discrepancy inequality; see L. Kuipers and H. Niederreiter, *Uniform Distribution of Sequences*, Ch. 2).
- F. Chazal, V. de Silva, and S. Oudot, *Persistence stability for geometric complexes*, Geom. Dedicata **173** (2014), Proposition 5.1 and Theorem 5.2.
- J.-C. Hausmann, *On the Vietoris–Rips complexes and a cohomology theory for metric spaces*, Ann. of Math. Stud. **138** (1995), Theorem 3.5; and the Nerve Theorem (A. Hatcher, *Algebraic Topology*, Corollary 4G.3).

### Proof

**Step 1: Elliptic-logarithm Diophantine lower bound.**
Since $E: y^2 = x^3 - 2$ has discriminant $\Delta = -1728 < 0$, the cubic $x^3 - 2$ has a unique real root $2^{1/3}$, so $E(\mathbb R)$ is a compact connected $1$-dimensional Lie group. Let $\omega = \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3-2}} > 0$ be its real period with respect to the invariant differential $\frac{dx}{2y}$, and let $\phi \colon E(\mathbb R) \xrightarrow{\sim} \mathbb R/\mathbb Z$ be the normalized real elliptic logarithm sending $O \mapsto 0$ and $P \mapsto \alpha \pmod 1$, where $u \in (0, \omega)$ is the real elliptic logarithm of $P$ and $\alpha = u/\omega \in (0,1)$. Because $P$ has infinite order in $E(\mathbb Q)$, $\alpha$ is irrational, and for every integer $q \ge 1$ and $p \in \mathbb Z$, the linear form $\Lambda = q u - p \omega$ in two elliptic logarithms ($u$ of $P$ and $\omega$ of $O$) is nonzero.

By David's lower bound for linear forms in elliptic logarithms (David 1995, Théorème 2.1, applied to $k = 2$ logarithms over $\mathbb Q$), there exists an effective constant $C_1 > 0$ depending only on $(E, P)$ such that for all integers $q \ge 3$ and $p \in \mathbb Z$ with $|p| \le q + 1$,
\[
  |q u - p \omega| \;\ge\; \omega \exp\!\bigl(-C_1 (\log q)(\log\log q)^3\bigr).
\]
Writing $\|x\| := \min_{p \in \mathbb Z} |x - p|$, it follows that for all integers $q \ge 3$,
\[
  \|q\alpha\| \;\ge\; \exp\!\bigl(-C_1 (\log q)(\log\log q)^3\bigr). \tag{1.1}
\]

**Step 2: Weyl differencing and discrepancy of $S_\ell := \Phi(\Sigma_\ell) \subset \mathbb T^2$.**
Under $\Phi = (\phi, \phi) \circ i^{-1}$, the finite set $\Sigma_\ell$ maps to
\[
  S_\ell = \bigl\{(m\alpha \bmod 1,\, m^2\alpha \bmod 1) : -\ell \le m \le \ell\bigr\} \subset \mathbb T^2,
\]
which has cardinality $2\ell + 1$. Let $D(S_\ell) := \sup_R \bigl|\frac{|S_\ell \cap R|}{2\ell+1} - \mathrm{Area}(R)\bigr|$ be its discrepancy over all axis-aligned rectangles $R \subset [0,1)^2$. By the $2$-dimensional Erdős–Turán–Koksma inequality, for every integer $H \ge 1$,
\[
  D(S_\ell) \;\le\; C_{\mathrm{ETK}} \left( \frac{1}{H} + \sum_{\substack{(h_1, h_2) \in \mathbb Z^2 \setminus \{(0,0)\} \\ |h_1|, |h_2| \le H}} \frac{1}{\overline{h_1}\,\overline{h_2}} \left| \frac{1}{2\ell+1} W(h_1, h_2; \ell) \right| \right), \tag{1.2}
\]
where $\overline{h} := \max(1, |h|)$, $e(x) := e^{2\pi i x}$, and $W(h_1, h_2; \ell) := \sum_{m=-\ell}^{\ell} e\bigl((h_1 m + h_2 m^2)\alpha\bigr)$.

*Case 1: $h_2 = 0$, $1 \le |h_1| \le H$.* The sum is a geometric progression, so
\[
  \left|\frac{1}{2\ell+1} W(h_1, 0; \ell)\right| \;\le\; \frac{1}{2(2\ell+1)\|h_1 \alpha\|}. \tag{1.3}
\]

*Case 2: $1 \le |h_2| \le H$.* Squaring $W(h_1, h_2; \ell)$ and substituting $k = m_1 - m_2 \in [-2\ell, 2\ell]$ (so $m_1^2 - m_2^2 = k(2m_2 + k)$), the inner sum over $m_2$ is a geometric series of ratio $e(2h_2 k \alpha)$ and length $2\ell + 1 - |k|$, giving
\[
  |W(h_1, h_2; \ell)|^2 \;\le\; (2\ell+1) + 2 \sum_{k=1}^{2\ell} \min\!\left(2\ell+1,\, \frac{1}{2\|2h_2 k \alpha\|}\right). \tag{1.4}
\]
By Dirichlet's approximation theorem with parameter $Q = \ell$, there exist integers $1 \le q \le \ell$ and $a \in \mathbb Z$ with $\gcd(a,q) = 1$ such that $\bigl|2h_2\alpha - \frac{a}{q}\bigr| \le \frac{1}{q\ell}$. Partition $\{1, \dots, 2\ell\}$ into at most $\frac{2\ell}{q} + 1$ blocks of length $q$ of the form $k = bq + r$ ($0 \le r < q$). Within a fixed block $b$, writing $\theta_b = 2h_2 bq \alpha \pmod 1$, each value $y_r = 2h_2(bq+r)\alpha \pmod 1$ differs from the grid point $x_r = \frac{ar}{q} + \theta_b \pmod 1$ by $|\varepsilon_r| \le \frac{q-1}{q\ell} < \frac{1}{\ell} \le \frac{1}{q}$. Since $\gcd(a,q) = 1$, the points $x_r$ are spaced by $1/q$ on $\mathbb R/\mathbb Z$. Hence:
- at most $4$ indices $r$ have $\|y_r\| < 1/q$ (contributing at most $4(2\ell+1)$), and
- for each $1 \le j \le \lfloor q/2 \rfloor$, at most $6$ indices $r$ have $\|y_r\| \in [j/q, (j+1)/q)$ (since $x_r$ must lie within $1/q$ of $[- (j+1)/q, -j/q) \cup [j/q, (j+1)/q)$), each contributing at most $\frac{q}{2j}$.

Summing over $r$ and then over all at most $\frac{2\ell}{q} + 1$ blocks yields
\[
  \sum_{k=1}^{2\ell} \min\!\left(2\ell+1,\, \frac{1}{2\|2h_2 k \alpha\|}\right) \;\le\; \left(\frac{2\ell}{q} + 1\right)\bigl(4(2\ell+1) + 3q(1 + \log q)\bigr) \;\ll\; \frac{\ell^2}{q} + \ell \log \ell.
\]
Dividing (1.4) by $(2\ell+1)^2$ gives
\[
  \left|\frac{1}{2\ell+1} W(h_1, h_2; \ell)\right|^2 \;\ll\; \frac{1}{q} + \frac{\log \ell}{\ell}. \tag{1.5}
\]
Now bound $q$ from below using (1.1). Since $\|2h_2 q \alpha\| \le |2h_2 q \alpha - a| \le 1/\ell$, applying (1.1) to $m := 2|h_2|q$ (noting that for sufficiently large $\ell$, $\|2h_2 q \alpha\| \le 1/\ell$ forces $m \ge 3$) yields
\[
  C_1 (\log m)(\log\log m)^3 \;\ge\; \log \ell.
\]
If $x := \log m \le C_1^{-1}\log \ell$, then $\log x \le \log(C_1^{-1}\log \ell)$, so for all sufficiently large $\ell$ we obtain $x \ge c_1 \frac{\log \ell}{(\log\log \ell)^3}$ with $c_1 := (2C_1)^{-1}$ (and if $x > C_1^{-1}\log\ell$, the inequality holds trivially). Therefore
\[
  q \;=\; \frac{m}{2|h_2|} \;\ge\; \frac{1}{2|h_2|}\exp\!\left(c_1\,\frac{\log \ell}{(\log\log \ell)^3}\right). \tag{1.6}
\]

Set $c_2 := \min(c_1/4,\, 1/(2C_1))$ and $H := \left\lfloor \exp\!\left(c_2\,\frac{\log \ell}{(\log\log \ell)^3}\right) \right\rfloor$ for $\ell$ large enough that $H \ge 3$.
- In (1.2), the term $1/H$ is $\ll \exp\!\left(-c_2\,\frac{\log \ell}{(\log\log \ell)^3}\right)$.
- For the $h_2 = 0$ sum, (1.1) and (1.3) give, since $(\log H)(\log\log H)^3 \le c_2 \log \ell \le \frac{1}{2C_1}\log\ell$ for large $\ell$,
  \[
    \sum_{1 \le |h_1| \le H} \frac{1}{|h_1|} \cdot \frac{1}{2(2\ell+1)\|h_1\alpha\|} \;\ll\; \frac{\log H}{\ell} \cdot \ell^{1/2} \;\ll\; \frac{\log \ell}{\ell^{1/2}}.
  \]
- For the $h_2 \neq 0$ sum, substituting (1.5) and (1.6) gives
  \[
    \sum_{|h_1| \le H}\sum_{1 \le |h_2| \le H} \frac{1}{\overline{h_1}\,|h_2|}\left(|h_2|^{1/2}\exp\!\left(-\frac{c_1}{2}\frac{\log \ell}{(\log\log \ell)^3}\right) + \left(\frac{\log\ell}{\ell}\right)^{1/2}\right)
    \;\ll\; (\log H) H^{1/2}\exp\!\left(-\frac{c_1}{2}\frac{\log\ell}{(\log\log\ell)^3}\right) + (\log H)^2\left(\frac{\log\ell}{\ell}\right)^{1/2}.
  \]
  Since $H^{1/2} \le \exp\!\left(\frac{c_1}{8}\frac{\log\ell}{(\log\log\ell)^3}\right)$, this is $\ll \exp\!\left(-\frac{c_1}{4}\frac{\log\ell}{(\log\log\ell)^3}\right)$.

Combining all terms in (1.2) and adjusting the leading constant for small $\ell \ge 3$ gives an effective constant $C_2 > 0$ such that
\[
  D(S_\ell) \;\le\; C_2 \exp\!\left(-c_2\,\frac{\log \ell}{(\log\log \ell)^3}\right) \qquad (\ell \ge 3). \tag{1.7}
\]

**Step 3: Discrepancy to Hausdorff and Gromov–Hausdorff distance.**
Let $\delta := d_H^{\mathbb T^2, \infty}(S_\ell, \mathbb T^2) = \sup_{x \in \mathbb T^2} \min_{s \in S_\ell} d_\infty(x, s) \in [0, 1/2]$. For any $\eta \in (0, \delta)$ (with $\eta < 1/2$), there exists $x \in \mathbb T^2$ whose open $\ell_\infty$-ball $B_\infty(x, \eta)$ is disjoint from $S_\ell$. When projected to $[0,1)^2$, $B_\infty(x, \eta)$ is a disjoint union of at most $4$ axis-aligned open rectangles whose areas sum to $(2\eta)^2 = 4\eta^2$; hence at least one such rectangle $R \subset [0,1)^2$ has $\mathrm{Area}(R) \ge \eta^2$ and $S_\ell \cap R = \varnothing$. Therefore $D(S_\ell) \ge \eta^2$. Letting $\eta \uparrow \delta$ yields
\[
  d_H^{\mathbb T^2, \infty}(S_\ell, \mathbb T^2) \;\le\; D(S_\ell)^{1/2}.
\]
Because $M_2$ is compact and $\Phi^{-1} \colon \mathbb T^2 \to M_2$ is a smooth diffeomorphism, any smooth Riemannian metric $d_M$ on $M_2$ is bi-Lipschitz equivalent to $d_\infty$: there exists $L_0 \ge 1$ such that $d_M(\Phi^{-1}(x), \Phi^{-1}(y)) \le L_0\, d_\infty(x, y)$ for all $x, y \in \mathbb T^2$ (with $L_0 = 1$ for $d_\infty$ itself). Since $\Sigma_\ell \subset M_2$, the Gromov–Hausdorff distance satisfies $d_{\mathrm{GH}}(\Sigma_\ell, M_2) \le d_H^{M_2}(\Sigma_\ell, M_2) \le L_0\, D(S_\ell)^{1/2}$. Substituting (1.7) proves Part 1 with $c := c_2 / 2$.

**Step 4: Persistence stability and exact Betti-number recovery.**
Since $(M_2, d)$ and $(\Sigma_\ell, d)$ are compact (hence totally bounded) metric spaces, Proposition 5.1 and Theorem 5.2 of Chazal–de Silva–Oudot (2014) imply that $H_k(\mathrm{VR}(M_2); \mathbb F)$ is $q$-tame for every $k \ge 0$ and
\[
  d_B\bigl(\mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell)),\, \mathrm{Dgm}_k(\mathrm{VR}(M_2))\bigr) \;\le\; 2\, d_{\mathrm{GH}}(\Sigma_\ell, M_2) \;\le\; 2\,\varepsilon(\ell). \tag{1.8}
\]
This proves Part 2.

For Part 3, we exhibit $r_0 > 0$ such that for all $0 < r \le r' < r_0$, the Vietoris–Rips inclusion $\mathrm{VR}_r^<(M_2) \hookrightarrow \mathrm{VR}_{r'}^<(M_2)$ is a homotopy equivalence to $M_2 \cong \mathbb T^2$:
- For any smooth Riemannian metric $d_M$ on the closed manifold $M_2$, Hausmann's Theorem (Hausmann 1995, Theorem 3.5) provides an explicit $r_0 = r_0(M_2, d_M) > 0$ (bounded in terms of injectivity radius and sectional curvature) with this property.
- For the flat product metric $d_\infty$ on $\mathbb T^2 = S^1 \times S^1$, we obtain the sharp threshold $r_0 = 1/3$ directly by the Nerve Theorem. For any $0 < r \le 1/3$, cover $\mathbb T^2$ by the open $\ell_\infty$-squares $W_{x,y} := B_{S^1}(x, r/2) \times B_{S^1}(y, r/2)$ for $(x,y) \in \mathbb T^2$. As shown in Step 2 of Theorem 3 below, any finite subset of $S^1$ of diameter $< r \le 1/3$ lies in a unique shortest closed arc of length $< r$ and therefore has nonempty intersection of open $r/2$-balls; applying this coordinatewise shows that a finite subset $\sigma \subset \mathbb T^2$ has $\operatorname{diam}_\infty(\sigma) < r$ if and only if $\bigcap_{(x,y) \in \sigma} W_{x,y} \neq \varnothing$. Thus $\mathrm{VR}_r^<(\mathbb T^2, d_\infty)$ equals the nerve $\mathcal N(\{W_{x,y}\})$. Every nonempty finite intersection of $W_{x,y}$ is a product of two open arcs of length $< r \le 1/3$, hence contractible. By the Nerve Theorem (and its functoriality with respect to $r \le r' \le 1/3$), $\mathrm{VR}_r^<(\mathbb T^2, d_\infty) \hookrightarrow \mathrm{VR}_{r'}^<(\mathbb T^2, d_\infty)$ is a homotopy equivalence to $\mathbb T^2$ for all $0 < r \le r' \le 1/3$.

Consequently, on the open interval $(0, r_0)$ the persistence module $H_k(\mathrm{VR}_\bullet(M_2); \mathbb F)$ is constant of rank $b_k(\mathbb T^2) = \binom{2}{k}$. Therefore, in $\mathrm{Dgm}_k(\mathrm{VR}(M_2))$:
- there are **precisely** $b_k(\mathbb T^2)$ points $(0, d_{k,j})$ with $d_{k,j} \ge r_0$, and
- there are **no** points $(b, d)$ with $0 < b < r_0$, nor with $b = 0$ and $0 < d < r_0$ (any such interval summand would prevent the structure map across its birth or death inside $(0, r_0)$ from being an isomorphism).

Now assume $8\varepsilon(\ell) < r_0$, and fix a $2\varepsilon(\ell)$-matching between $\mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ and $\mathrm{Dgm}_k(\mathrm{VR}(M_2))$ guaranteed by (1.8):
1. Each of the $b_k(\mathbb T^2)$ points $(0, d_{k,j}) \in \mathrm{Dgm}_k(\mathrm{VR}(M_2))$ has $\ell_\infty$-distance $\frac{d_{k,j}}{2} \ge \frac{r_0}{2} > 2\varepsilon(\ell)$ from the diagonal, so it must be matched to a distinct point $(b', d') \in \mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ with $b' \le 2\varepsilon(\ell)$ and $d' \ge d_{k,j} - 2\varepsilon(\ell) \ge r_0 - 2\varepsilon(\ell)$.
2. Conversely, suppose $(b', d') \in \mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ satisfies $b' \le 2\varepsilon(\ell)$ and $d' \ge r_0 - 2\varepsilon(\ell)$. Its $\ell_\infty$-distance to the diagonal is $\frac{d' - b'}{2} \ge \frac{r_0 - 4\varepsilon(\ell)}{2} > 2\varepsilon(\ell)$ (since $8\varepsilon(\ell) < r_0$), so it cannot be matched to the diagonal. Nor can it be matched to a point $(b, d) \in \mathrm{Dgm}_k(\mathrm{VR}(M_2))$ with $b \ge r_0$, because $b - b' \ge r_0 - 2\varepsilon(\ell) > 2\varepsilon(\ell)$. Thus it must be matched to one of the $b_k(\mathbb T^2)$ points $(0, d_{k,j})$.

Hence the count of bars in $\mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ with $b' \le 2\varepsilon(\ell)$ and $d' \ge r_0 - 2\varepsilon(\ell)$ is exactly $b_k(\mathbb T^2) = \binom{2}{k}$.

**Proof of Corollary.** For a fixed horizon $L \ge 1$, the $3$-skeleton of $\mathrm{VR}(\Sigma_L)$ has finitely many simplices, and the pairwise distances among points of $\Sigma_L$ take finitely many values $0 = \delta_0 < \delta_1 < \dots < \delta_u$. Assigning each simplex $\sigma$ the integer bidegree $\gamma_\sigma = (\max_{v \in \sigma} |m(v)|,\, j)$ where $\operatorname{diam}(\sigma) = \delta_j$ yields a finite $\mathbb Z^2$-filtered chain complex $C_\bullet^{(L)}$ over $\mathbb F$ satisfying $\gamma_\tau \le \gamma_\sigma$ whenever $\tau \subset \sigma$. For any $\ell \le L$ with $8\varepsilon(\ell) < r_0$, choosing $j_1$ largest with $\delta_{j_1} \le 2\varepsilon(\ell)$ and $j_2$ smallest with $\delta_{j_2} \ge r_0 - 2\varepsilon(\ell)$, the persistence rank $\rho_k\bigl((\ell, j_1), (\ell, j_2)\bigr)$ equals the number of bars of $\mathrm{Dgm}_k(\mathrm{VR}(\Sigma_\ell))$ alive across $[2\varepsilon(\ell), r_0 - 2\varepsilon(\ell)]$, which by Part 3 equals $\binom{2}{k}$. By Theorem 1(2) of `StrangeConvexFour/Persistence.md`, each such rank query is evaluated using at most $3$ calls to the priced boundary-matroid value oracles. $\blacksquare$

### Why New
This is the first theorem connecting Diophantine transcendence bounds for elliptic logarithms (David 1995) and Weyl differencing on the quadratic Manin $R$-chain orbit $\{(mP, m^2P)\}$ to quantitative Gromov–Hausdorff and Vietoris–Rips persistent homology stability, showing that finite $0$-dimensional truncations of a single Manin $R$-equivalence class effectively recover the full homology of the real $2$-torus $i(E^2(\mathbb R)) \subset Y(\mathbb R)$ at an explicit sub-power rate, and linking the resulting $2$-parameter ($R$-chain length $\times$ scale) filtration to the priced boundary-matroid oracle framework of `StrangeConvexFour/Persistence.md`.

### Weakest Step
The convergence rate $\varepsilon(\ell) = C \exp\!\left(-c \frac{\log \ell}{(\log\log \ell)^3}\right)$ is sub-power rather than pure power-saving $\ell^{-\delta}$, because the best unconditional lower bounds for linear forms in elliptic logarithms (Hirata-Kohno 1991; David 1995; David–Hirata-Kohno 2009) retain a $(\log\log B)^3$ factor in the exponent. If a finite irrationality measure $\|q\alpha\| \ge c q^{-\mu}$ is established for $\alpha = u/\omega$, the identical Weyl-differencing argument immediately upgrades $\varepsilon(\ell)$ to a power-saving bound $O(\ell^{-\delta})$.

---

## Theorem 2: Spectral Expansion Dichotomy Between the Mihailova and Arithmetic Layers in Good Reductions $Y_{\mathbb F_p}$

### Statement

Consider the spread-out integral model of $Y, Z, B = B_0 \times E^2$, the anchor $a = (b, O, O)$, and the polarization $A = \mathcal O_{\mathbb P^m}(1) \boxtimes \mathcal O_D(b_0)$ ($b_0 \ge 3$) over $\mathbb Z[1/M]$ from Section 8 and the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`. For every good prime $p \nmid M$, let $P_p \in E(\mathbb F_p)$ be the reduction of $P = (3,5)$ and let $N_p := \operatorname{ord}_{E(\mathbb F_p)}(P_p)$.

In the good fibre $Z(\mathbb F_p) \subset Y(\mathbb F_p)$, every self-map $s \in S$ in the defining list of $Z$ has its own private projective block, so the bounded-degree ($A$-degree $\le 2$) Manin $R$-chain graph on $B(\mathbb F_p)$ anchored at $a_p = (b_p, O, O)$ is canonically edge-colored by $S$. Define two geometrically distinguished connected subgraphs anchored at $a_p$:
- the **arithmetic layer** $\mathcal G_p^{\mathrm{arith}}$ on $\{b_p\} \times E^2(\mathbb F_p)$, spanned by the single $T$-block edges $T(x, y) = (x + P_p, y + 2x + P_p)$ and their inverses;
- the **Mihailova group layer** $\mathcal G_p^{\mathrm{grp}}$ on $B_0(\mathbb F_p) \times \{(O, O)\}$, spanned by the finite symmetric generating set $S_H = \{(g_i, g_i)^{\pm 1}\}_{i=1}^r \cup \{(r_j, 1)^{\pm 1}\}_{j=1}^s$ of the Mihailova subgroup $H = \{(u,v) \in F_r \times F_r : q(u) = q(v)\} \le \mathrm{SL}_2(\mathbb Z) \times \mathrm{SL}_2(\mathbb Z)$.

Then there exist an integer $Q_0 \ge 1$ (divisible by $6$) and constants $c_0, c_E, C_0 > 0$ depending only on $(Y, H, S_H, E, P)$ such that:
1. **(Zero-expansion arithmetic layer at all good primes.)** For every good prime $p$ with $N_p \ge 3$, $\mathcal G_p^{\mathrm{arith}}$ is isomorphic to the $2$-regular cycle $C_{N_p}$, with
   \[
     N_p \;\ge\; c_E \sqrt{\log p} \;\longrightarrow\; \infty, \qquad
     h(\mathcal G_p^{\mathrm{arith}}) \;=\; \frac{2}{\lfloor N_p / 2 \rfloor} \;\longrightarrow\; 0, \qquad
     \operatorname{diam}(\mathcal G_p^{\mathrm{arith}}) \;=\; \lfloor N_p / 2 \rfloor.
   \]
2. **(Uniform expander Mihailova layer over square-free orders.)** For every good prime $p$ whose point order $N_p$ is square-free and satisfies $\gcd(N_p, Q_0) = 1$:
   - the graph $\mathcal G_p^{\mathrm{grp}}$ is canonically isomorphic to the $|S_H|$-regular Cayley graph
     \[
       \operatorname{Cay}\bigl(\mathrm{SL}_2(\mathbb Z/N_p\mathbb Z) \times \mathrm{SL}_2(\mathbb Z/N_p\mathbb Z),\, \pi_{N_p}(S_H)\bigr),
     \]
     of vertex cardinality $|\mathcal G_p^{\mathrm{grp}}| = N_p^6 \prod_{\ell \mid N_p} (1 - \ell^{-2})^2 = \Theta(N_p^6)$;
   - the family $\bigl\{\mathcal G_p^{\mathrm{grp}} : p \nmid M,\ N_p \text{ square-free},\ \gcd(N_p, Q_0) = 1\bigr\}$ is a **uniform expander family**:
     \[
       h(\mathcal G_p^{\mathrm{grp}}) \;\ge\; c_0 \;>\; 0, \qquad
       \operatorname{diam}(\mathcal G_p^{\mathrm{grp}}) \;\le\; C_0 \log N_p \;=\; O(\log p).
     \]
3. **(Abundance of simultaneous dichotomy primes.)** For **every** sufficiently large square-free integer $q$ with $\gcd(q, Q_0) = 1$ (in particular, for every sufficiently large prime $\ell$), there exists a good prime $p$ with $N_p = q$, so the expansion dichotomy between $\mathcal G_p^{\mathrm{grp}}$ and $\mathcal G_p^{\mathrm{arith}}$ is realized simultaneously inside infinitely many good reductions $Y_{\mathbb F_p}$.

*Remark.* The restriction to the geometrically distinguished $S_H$-blocks (omitting the scalar isogeny blocks $[2]$ and $[M_0]$ on $B_0$) is **necessary**: as recorded in the Candidates Examined and Killed table below, adjoining $[2]$ and $[M_0]$ creates an abelian determinant quotient whose Cheeger constant tends to $0$.

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Section 8: good reduction $Y_{\mathbb F_p}$, $U_a^{\le 2}$ staying in $Z(\mathbb F_p)$, and Silverman's primitive divisor theorem; Appendix: explicit embedding $F_r = \langle V_1^i U V_1^{-i} \rangle \le \mathrm{SL}_2(\mathbb Z)$, Mihailova subgroup $H$, action on $B_0 = E^8$, and $T$-action on $E^2$).
- C. R. Matthews, L. N. Vaserstein, and B. Weisfeiler, *Congruence properties of Zariski-dense subgroups. I*, Proc. London Math. Soc. (3) **48** (1984), 514–532 (Strong Approximation).
- A. Salehi Golsefidy and P. P. Varjú, *Expansion in perfect groups*, Geom. Funct. Anal. **22** (2012), 1832–1891, Theorem 1 (Super-approximation for thin Zariski-dense subgroups over square-free moduli).
- J. H. Silverman, *Wieferich's criterion and the $abc$-conjecture*, J. Number Theory **30** (1988), Proposition 10 (Primitive divisors in elliptic divisibility sequences), and J. H. Silverman, *The Arithmetic of Elliptic Curves*, Ch. VIII (Néron–Tate canonical height).

### Proof

**Step 1: The arithmetic layer $\mathcal G_p^{\mathrm{arith}}$ and the lower bound $N_p \ge c_E \sqrt{\log p}$.**
By Section 8 of `EightManinClassTheorems/EightManinClassTheorems.md`, for every good prime $p \nmid M$, every $A$-degree $\le 2$ rational chain starting at $a_p$ remains inside $Z(\mathbb F_p)$, and stepping along the $T$-block moves $(b_p, x, y) \mapsto (b_p, T^{\pm 1}(x, y))$. Since $T^n(O, O) = (nP_p, n^2 P_p)$, we have $T^n(O, O) = (O, O)$ if and only if $N_p \mid n$, and the first coordinates $n P_p$ ($0 \le n < N_p$) are pairwise distinct. Thus $\mathcal G_p^{\mathrm{arith}} \cong C_{N_p}$ whenever $N_p \ge 3$.

For any $2$-regular cycle $C_N$ ($N \ge 3$), taking $S$ to be a contiguous arc of $\lfloor N/2 \rfloor$ vertices gives $|\partial S| = 2$, and every nonempty subset $S$ with $|S| \le N/2$ has $|\partial S| \ge 2$; hence $h(C_N) = \frac{2}{\lfloor N/2 \rfloor}$ and $\operatorname{diam}(C_N) = \lfloor N/2 \rfloor$.

To verify $N_p \ge c_E \sqrt{\log p}$ unconditionally, let $\hat h$ denote the Néron–Tate canonical height on $E(\mathbb Q)$ and $h(x(Q))$ the logarithmic Weil height of the $x$-coordinate. There is a constant $C_E > 0$ such that $\frac{1}{2} h(x(Q)) \le \hat h(Q) + C_E$ for all $Q \in E(\mathbb Q) \setminus \{O\}$. Since $\hat h(nP) = n^2 \hat h(P)$ with $\hat h(P) > 0$, the denominator $d_n \in \mathbb Z_{\ge 1}$ of $x(nP)$ satisfies $\log d_n \le h(x(nP)) \le 2 n^2 \hat h(P) + 2 C_E$. For a good prime $p$, $N_p P_p = O$ implies $p \mid d_{N_p}$, whence $\log p \le \log d_{N_p} \le 2 N_p^2 \hat h(P) + 2 C_E$. For all sufficiently large $p$, this yields $N_p \ge c_E \sqrt{\log p}$ (and adjusting $c_E > 0$ covers all good primes $p$ with $N_p \ge 3$). This proves Part 1.

**Step 2: Zariski density of $F_r$ in $\mathrm{SL}_2$ and of $H$ in $\mathrm{SL}_2 \times \mathrm{SL}_2$.**
In the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, $F_r$ ($r \ge 2$) is embedded in $\mathrm{SL}_2(\mathbb Z)$ via the free generators $g_i = V_1^i U V_1^{-i}$ ($1 \le i \le r$), where $U = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ and $V_1 = \begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix}$. Direct matrix multiplication gives
\[
  g_i \;=\; \begin{pmatrix} 1 & 0 \\ 2i & 1 \end{pmatrix} \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix} \begin{pmatrix} 1 & 0 \\ -2i & 1 \end{pmatrix} \;=\; \begin{pmatrix} 1 - 4i & 2 \\ -8i^2 & 1 + 4i \end{pmatrix}.
\]
Each $g_i$ is unipotent of infinite order, so the Zariski closure $\overline{F_r}^Z \subseteq \mathrm{SL}_2$ contains the $1$-parameter unipotent subgroup $\exp(t X_i)$ where $X_i = g_i - I \in \mathfrak{sl}_2(\mathbb Q)$. In particular, the Lie algebra $\mathfrak g := \operatorname{Lie}(\overline{F_r}^Z) \subseteq \mathfrak{sl}_2(\mathbb C)$ contains
\[
  X_1 = \begin{pmatrix} -4 & 2 \\ -8 & 4 \end{pmatrix}, \qquad
  X_2 = \begin{pmatrix} -8 & 2 \\ -32 & 8 \end{pmatrix}, \qquad
  [X_1, X_2] = X_1 X_2 - X_2 X_1 = \begin{pmatrix} -48 & 16 \\ -128 & 48 \end{pmatrix}.
\]
In the basis $\left\{\begin{pmatrix} 1 & 0 \\ 0 & -1 \end{pmatrix}, \begin{pmatrix} 0 & 1 \\ 0 & 0 \end{pmatrix}, \begin{pmatrix} 0 & 0 \\ 1 & 0 \end{pmatrix}\right\}$ of $\mathfrak{sl}_2(\mathbb C)$, the coordinate matrix of $(X_1, X_2, [X_1, X_2])$ is
\[
  \begin{pmatrix} -4 & 2 & -8 \\ -8 & 2 & -32 \\ -48 & 16 & -128 \end{pmatrix},
\]
whose determinant is $256 \neq 0$. Thus $\mathfrak g = \mathfrak{sl}_2(\mathbb C)$. Since $\mathrm{SL}_2$ is connected, $\overline{F_r}^Z = \mathrm{SL}_2$.

Next, let $N := \ker(q \colon F_r \to G) \triangleleft F_r$. Since $G$ is a Higman universal finitely presented group, $G$ contains finite nontrivial groups (hence is not free), so $N \neq \{1\}$. Because $F_r$ is Zariski-dense in $\mathrm{SL}_2$, the Zariski closure $\overline{N}^Z$ is a normal algebraic subgroup of $\mathrm{SL}_2$. The only proper normal algebraic subgroups of $\mathrm{SL}_2$ are $\{I\}$ and $\{\pm I\}$. Because $F_r$ is torsion-free, $-I \notin F_r$, so $N \cap \{\pm I\} = \{I\}$; since $N \neq \{1\}$, $\overline{N}^Z$ cannot be finite, forcing $\overline{N}^Z = \mathrm{SL}_2$.

Now $H = \{(u,v) \in F_r \times F_r : u v^{-1} \in N\} = (N \times \{1\}) \cdot \Delta(F_r)$, where $\Delta(F_r) = \{(u,u) : u \in F_r\}$. Therefore $\overline{H}^Z$ contains both $\overline{N}^Z \times \{I\} = \mathrm{SL}_2 \times \{I\}$ and $\Delta(\overline{F_r}^Z) = \Delta(\mathrm{SL}_2)$, which generate $\mathrm{SL}_2 \times \mathrm{SL}_2$. Hence
\[
  \overline{H}^Z \;=\; \mathrm{SL}_2 \times \mathrm{SL}_2. \tag{2.1}
\]

**Step 3: Strong approximation modulo square-free integers $q$ coprime to $Q_0$.**
The algebraic group $\mathbf G := \mathrm{SL}_2 \times \mathrm{SL}_2$ is connected, semisimple, and simply connected over $\mathbb Q$, and $H \le \mathbf G(\mathbb Z)$ is finitely generated and Zariski-dense by (2.1). By Strong Approximation (Matthews–Vaserstein–Weisfeiler 1984), there exists a prime bound $\ell_0 \ge 5$ such that for every prime $\ell \ge \ell_0$, the reduction map $\pi_\ell \colon H \to \mathrm{SL}_2(\mathbb F_\ell) \times \mathrm{SL}_2(\mathbb F_\ell)$ is surjective.

Let $Q_1 := \prod_{\ell < \ell_0} \ell$ (so $6 \mid Q_1$). We claim that for every square-free integer $q = \ell_1 \cdots \ell_k$ with $\gcd(q, Q_1) = 1$ (so $\ell_1 < \dots < \ell_k$ are distinct primes $\ge 5$), the reduction map
\[
  \pi_q \colon H \longrightarrow \mathrm{SL}_2(\mathbb Z/q\mathbb Z)^2 \;\cong\; \prod_{j=1}^k \mathrm{SL}_2(\mathbb F_{\ell_j})^2
\]
is surjective. Indeed, let $\Gamma := \pi_q(H) \le P := \prod_{j=1}^k \mathrm{SL}_2(\mathbb F_{\ell_j})^2$, and let $\overline{\Gamma}$ be its image in $\overline{P} := P / Z(P) \cong \prod_{j=1}^k \mathrm{PSL}_2(\mathbb F_{\ell_j})^2$. For each $j$, $\overline{\Gamma}$ surjects onto $G_j := \mathrm{PSL}_2(\mathbb F_{\ell_j})^2$. Since $\ell_j \ge 5$, each $\mathrm{PSL}_2(\mathbb F_{\ell_j})$ is a non-abelian finite simple group of order $\frac{1}{2}\ell_j(\ell_j^2 - 1)$, which is strictly increasing in $\ell_j$; hence the simple factors $\mathrm{PSL}_2(\mathbb F_{\ell_j})$ are pairwise non-isomorphic for distinct $j$. By induction on $k$ using Goursat's Lemma: for $A = \prod_{j=1}^{k-1} G_j$ and $B = G_k$, every nontrivial quotient of $B$ has $\mathrm{PSL}_2(\mathbb F_{\ell_k})$ as a composition factor, whereas $A$ has no composition factor isomorphic to $\mathrm{PSL}_2(\mathbb F_{\ell_k})$, so $A$ and $B$ have no common nontrivial quotient; thus $\overline{\Gamma} = \overline{P}$.

Consequently $\Gamma \cdot Z(P) = P$. Because $Z(P)$ is central in $P$ and each $\mathrm{SL}_2(\mathbb F_{\ell_j})$ is perfect for $\ell_j \ge 5$, taking commutator subgroups yields
\[
  [\Gamma, \Gamma] \;=\; [\Gamma \cdot Z(P),\, \Gamma \cdot Z(P)] \;=\; [P, P] \;=\; P.
\]
Since $[\Gamma, \Gamma] \subseteq \Gamma \subseteq P$, we conclude $\Gamma = P$, i.e., $\pi_q(H) = \mathrm{SL}_2(\mathbb Z/q\mathbb Z)^2$.

**Step 4: Identification of $\mathcal G_p^{\mathrm{grp}}$ and uniform expansion.**
In $B_0(\mathbb F_p) = E(\mathbb F_p)^8$, the anchor component $b_p = (I_2 \cdot P_p, I_2 \cdot P_p)$ has entries in the cyclic subgroup $\langle P_p \rangle \cong \mathbb Z/N_p\mathbb Z$. For any $(u, v) \in H \le \mathrm{SL}_2(\mathbb Z)^2$, we have $(u, v) \cdot b_p = (u \cdot P_p, v \cdot P_p)$, which depends only on $\pi_{N_p}(u, v) \in \mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)^2$, and the orbit map
\[
  \iota_{N_p} \colon \mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)^2 \longrightarrow B_0(\mathbb F_p), \qquad (A, B) \longmapsto (A \cdot P_p, B \cdot P_p)
\]
is injective (since $a P_p = b P_p \iff a \equiv b \pmod{N_p}$ on each matrix entry) and $H$-equivariant. Therefore $\mathcal G_p^{\mathrm{grp}}$ is canonically isomorphic as a graph to $\operatorname{Cay}\bigl(\pi_{N_p}(H), \pi_{N_p}(S_H)\bigr)$.

Now apply Theorem 1 of Salehi Golsefidy–Varjú (2012): since $H = \langle S_H \rangle \le \mathrm{SL}_2(\mathbb Z)^2$ has connected **perfect** Zariski closure $\mathbf G = \mathrm{SL}_2 \times \mathrm{SL}_2 = [\mathbf G, \mathbf G]$ (by (2.1)), there exists an integer $Q_2 \ge 1$ and a constant $c_0 > 0$ such that the family of Cayley graphs
\[
  \bigl\{\operatorname{Cay}(\pi_q(H), \pi_q(S_H)) : q \text{ square-free},\ \gcd(q, Q_2) = 1\bigr\}
\]
is a uniform expander family with Cheeger constant $h \ge c_0 > 0$. Setting $Q_0 := \operatorname{lcm}(Q_1, Q_2)$, for every good prime $p \nmid M$ whose $N_p$ is square-free and coprime to $Q_0$, Step 3 gives $\pi_{N_p}(H) = \mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)^2$, of order
\[
  |\mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)|^2 \;=\; \prod_{\ell \mid N_p} \bigl(\ell(\ell^2 - 1)\bigr)^2 \;=\; N_p^6 \prod_{\ell \mid N_p} (1 - \ell^{-2})^2,
\]
and $h(\mathcal G_p^{\mathrm{grp}}) \ge c_0 > 0$.

For any $d$-regular connected finite graph $G = (V, E)$ with Cheeger constant $h \ge c_0$ (here $d = |S_H|$), every ball $B_r(v)$ with $|B_r(v)| \le |V|/2$ satisfies $|B_{r+1}(v)| \ge |B_r(v)| + \frac{1}{d}|\partial B_r(v)| \ge (1 + c_0/d)|B_r(v)|$. Hence for $r_0 := \left\lceil \frac{\log(|V|/2)}{\log(1 + c_0/d)} \right\rceil$ we have $|B_{r_0}(v)| > |V|/2$ for all $v \in V$, so every pair of vertices has intersecting $r_0$-balls and $\operatorname{diam}(G) \le 2 r_0 \le C_0 \log N_p$ (since $|V| \le N_p^6$). By Hasse's bound $N_p \le |E(\mathbb F_p)| \le p + 1 + 2\sqrt{p}$, we also have $\operatorname{diam}(\mathcal G_p^{\mathrm{grp}}) = O(\log p)$. This proves Part 2.

**Step 5: Realizing all sufficiently large square-free $q$ with $\gcd(q, Q_0) = 1$.**
By Silverman's primitive divisor theorem (Silverman 1988, Proposition 10), applied to the denominator of $x(qP)$ on a minimal Weierstrass model of $E$ exactly as in Section 8 of `EightManinClassTheorems/EightManinClassTheorems.md`, for every sufficiently large integer $q$ there exists a primitive prime divisor $p$ dividing the denominator of $x(qP)$ and dividing no denominator of $x(jP)$ for $1 \le j < q$. Each finitely many bad prime dividing $M$ can be primitive at most once, so for all sufficiently large $q$ (in particular, all sufficiently large square-free $q$ coprime to $Q_0$), the primitive prime $p$ is a good prime of $Y$ and satisfies $N_p = q$. This proves Part 3. $\blacksquare$

### Why New
This theorem uncovers a sharp **geometric-combinatorial spectral dichotomy** inside the single bounded-degree Manin $R$-equivalence fibre $Z(\mathbb F_p) \subset Y(\mathbb F_p)$: even though over $\mathbb Q$ the Mihailova subgroup $H \le \mathrm{SL}_2(\mathbb Z)^2$ has **infinite index** and an **undecidable membership problem**, its Zariski density in $\mathrm{SL}_2 \times \mathrm{SL}_2$ combines with Salehi Golsefidy–Varjú super-approximation and Silverman's primitive divisor theorem to produce a uniform expander family on $B_0(\mathbb F_p)$ of size $\Theta(N_p^6)$ and diameter $O(\log N_p)$, coexisting at the exact same primes $p$ alongside the zero-expansion arithmetic cycle $C_{N_p}$ of diameter $\Theta(N_p)$ on $E^2(\mathbb F_p)$.

### Weakest Step
Uniform expansion in Part 2 is proved over the infinite family of good primes $p$ for which $N_p$ is square-free and coprime to $Q_0$ (rather than all good primes $p$), because Salehi Golsefidy–Varjú (2012, Theorem 1) is stated for square-free moduli (and Salehi Golsefidy 2019 extends this to bounded powers of square-free moduli, not arbitrary unbounded prime-power divisors of $N_p$).

---

## Theorem 3: Exact Vietoris–Rips $H_0$ and Sub-Threshold $H_1$ Barcodes and Arithmetical Hierarchy for Real Manin Incidence Closures

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of Theorem 1 and Section 6 of `EightManinClassTheorems/EightManinClassTheorems.md`, realizing a standard effective enumeration $(W_e)_{e \ge 0}$ of all c.e. subsets of $\mathbb N$ via $W_e = \{n \in \mathbb N : L_{eP, nP}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\}$. For each $e \in \mathbb N$, let
\[
  K_e \;:=\; \overline{\{nP : n \in W_e\}}^{\,E(\mathbb R)} \;\subseteq\; E(\mathbb R) \;\cong\; S^1
\]
be the real closure of the Manin incidence readout in the circle $E(\mathbb R) \cong \mathbb R/\mathbb Z = S^1$ (equipped with the normalized geodesic arc-length metric $d_{S^1}$ of circumference $1$). For any compact subset $K \subseteq S^1$, let $\{g_j\}_{j \in J}$ be the lengths of the connected components (open arcs) of $S^1 \setminus K$, sorted in non-increasing order $g_{(1)} \ge g_{(2)} \ge \cdots$, and set $g_{\max}(K) := \sup_{j \in J} g_j \in [0, 1]$ (with $g_{\max}(S^1) := 0$ and $g_{\max}(\varnothing) := 1$). Fix any coefficient field $\mathbb F$.

1. **(Exact $H_0$ and sub-threshold $H_1$ Vietoris–Rips barcodes on $S^1$.)** For every nonempty compact subset $K \subseteq S^1$:
   - **(Degree $0$.)** The $H_0$ Vietoris–Rips persistence diagram is **exactly**
     \[
       \mathrm{Dgm}_0(\mathrm{VR}(K)) \;=\; \bigl\{(0, \infty)\bigr\} \;\cup\; \bigl\{(0, g_{(j)}) : j \ge 2\bigr\}.
     \]
     In particular, $\mathrm{Dgm}_0(\mathrm{VR}(K))$ has finitely many bars if and only if $b_0(K) < \infty$ (i.e., $K$ has finitely many connected components).
   - **(Degree $1$ below the Adamaszek–Adams threshold $1/3$.)** For every $0 < r \le 1/3$, the open Vietoris–Rips complex $\mathrm{VR}_r^<(K)$ is homotopy equivalent to the $r/2$-neighborhood $\bigcup_{x \in K} B_{S^1}(x, r/2) \subseteq S^1$. Consequently:
     \[
       H_1\bigl(\mathrm{VR}_{1/3}^<(K); \mathbb F\bigr) \neq 0
       \;\Longleftrightarrow\;
       \mathrm{Dgm}_1(\mathrm{VR}(K)) \text{ has a bar born strictly before } \tfrac{1}{3}
       \;\Longleftrightarrow\;
       g_{\max}(K) < \tfrac{1}{3}.
     \]
     Whenever $g_{\max}(K) < 1/3$, there is a **unique** bar $(b, d) \in \mathrm{Dgm}_1(\mathrm{VR}(K))$ with $b < 1/3$, and it has exact birth time $b = g_{\max}(K)$ and death time $d \ge 1/3$.
   - *(Sharpness.)* The birth restriction $b < 1/3$ is essential: there exist finite sets $K \subset S^1$ with $g_{\max}(K) > 1/3$ whose $\mathrm{Dgm}_1(\mathrm{VR}(K))$ nevertheless contains a positive-length bar born above $1/3$ (for example, $K = \{0, 0.15, 0.50, 0.65\}$ has $g_{\max}(K) = 0.35 > 1/3$ and $\mathrm{Dgm}_1(\mathrm{VR}(K)) = \{(0.35, 0.50)\}$).

2. **(Exact three-level arithmetical hierarchy of persistent-homology predicates on $\{K_e\}_{e \ge 0}$.)** Under computable many-one reductions on $e \in \mathbb N$:
   - $\mathcal P_1 := \bigl\{e \in \mathbb N : H_1(\mathrm{VR}_{1/3}^<(K_e); \mathbb F) \neq 0\bigr\} = \bigl\{e : g_{\max}(K_e) < 1/3\bigr\}$ is **$\Sigma^0_1$-complete**;
   - $\mathcal P_2 := \bigl\{e \in \mathbb N : g_{\max}(K_e) \le 1/3\bigr\} = \bigl\{e : d_H^{S^1}(K_e, S^1) \le 1/6\bigr\}$ is **$\Pi^0_2$-complete**;
   - $\mathcal P_3 := \bigl\{e \in \mathbb N : |\mathrm{Dgm}_0(\mathrm{VR}(K_e))| < \infty\bigr\} = \bigl\{e : b_0(K_e) < \infty\bigr\}$ is **$\Sigma^0_3$-complete**.

*(Together with Section 6 of `EightManinClassTheorems/EightManinClassTheorems.md`, where uncountability of the closure is $\Sigma^1_1$-complete, the single geometric family $L \subset Y^N \times E^2$ realizes four distinct strict levels $\Sigma^0_1 < \Pi^0_2 < \Sigma^0_3 < \Sigma^1_1$ via natural topological and persistent-homology invariants.)*

### Sources Combined
- `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1: smooth proper incidence family $L \subset Y^N \times E^2$; Section 6: real closure of Manin incidence readouts and effective density of $\{nP\}$ in $E(\mathbb R)$).
- M. Adamaszek and H. Adams, *The Vietoris–Rips complexes of a circle*, Pacific J. Math. **290** (2017), 1–40 (circle threshold $1/3$).
- A. Hatcher, *Algebraic Topology*, Corollary 4G.3 (Nerve Theorem for paracompact open covers).
- R. I. Soare, *Turing Computability: Theory and Applications* (2016), Ch. 4 ($\Sigma^0_1$-completeness of the halting set, $\Pi^0_2$-completeness of $\mathrm{Inf}$, $\Sigma^0_3$-completeness of $\mathrm{Cof}$).

### Proof

**Step 1: Exact $H_0$ Vietoris–Rips barcode of compact $K \subseteq S^1$.**
Let $K \subseteq S^1$ be nonempty and compact, and let $r > 0$. Two points $u, v \in K$ lie in the same connected component of $\mathrm{VR}_r^<(K)$ if and only if they can be joined by a finite chain in $K$ with consecutive geodesic steps $< r$.

Let $m(r) := |\{j \in J : g_j \ge r\}|$ be the number of complementary open arcs of $S^1 \setminus K$ of length at least $r$.
- If $m(r) \ge 2$, removing those $m(r)$ open arcs disconnects $S^1$ into $m(r)$ pairwise disjoint closed arcs $A_1, \dots, A_{m(r)}$ (some possibly single points). Any two points in distinct $A_a, A_b$ are separated in both directions along $S^1$ by at least one gap of length $\ge r$, so their geodesic distance is $\ge r$. Conversely, within each $A_a$, $K \cap A_a$ is compact and all complementary gaps of $K$ inside $A_a$ have length $< r$. If $K \cap A_a$ were not $r$-chain-connected, it would partition into two nonempty disjoint compact subsets at distance $\ge r$, producing an open arc in $A_a \setminus K$ of length $\ge r$, a contradiction. Thus $\dim H_0(\mathrm{VR}_r^<(K); \mathbb F) = m(r)$.
- If $m(r) \le 1$, then either $S^1 \setminus K$ has no gap of length $\ge r$ or a single gap $I_1$ of length $\ge r$; in either case $S^1 \setminus I_1$ (or $S^1$ itself) is a single closed arc (or circle) whose internal gaps all have length $< r$, so the same compactness argument shows $\mathrm{VR}_r^<(K)$ is connected: $\dim H_0(\mathrm{VR}_r^<(K); \mathbb F) = 1$.

Hence for every $r > 0$,
\[
  \dim H_0\bigl(\mathrm{VR}_r^<(K); \mathbb F\bigr) \;=\; \max\bigl(1,\, |\{j \in J : g_j \ge r\}|\bigr).
\]
As $r$ increases from $0$ to $\infty$, all homology classes in $H_0$ are born at $r = 0$, the rank drops by $1$ each time $r$ passes $g_{(j)}$ for $j \ge 2$ (counted with multiplicity), and one class survives to $\infty$. Therefore $\mathrm{Dgm}_0(\mathrm{VR}(K)) = \{(0, \infty)\} \cup \{(0, g_{(j)}) : j \ge 2\}$.

Furthermore, $|\mathrm{Dgm}_0(\mathrm{VR}(K))| < \infty \iff |J| < \infty$. If $|J| = 0$ then $K = S^1$ has $b_0(K) = 1$; if $1 \le |J| < \infty$ then removing $|J|$ pairwise disjoint open arcs from $S^1$ leaves exactly $|J|$ closed arcs (some possibly degenerate points), which are precisely the connected components of $K$, so $b_0(K) = |J|$. Conversely, if $b_0(K) < \infty$, each component is a closed arc (or point) in $S^1$, and their complement consists of $b_0(K)$ open arcs (or $0$ if $K = S^1$). Thus $|\mathrm{Dgm}_0(\mathrm{VR}(K))| < \infty \iff b_0(K) < \infty$.

**Step 2: Exact sub-threshold $H_1$ barcode on $(0, 1/3]$.**
We first prove an elementary geometric lemma: *if $\sigma = \{x_0, \dots, x_k\} \subset S^1$ satisfies $d_{S^1}(x_a, x_b) < r \le 1/3$ for all $a, b$, then $\sigma$ lies in a unique shortest closed arc of $S^1$ of length $< r$.*

Proof of lemma: For $k = 0$ this is trivial, and for $k = 1$ the shorter arc has length $d_{S^1}(x_0, x_1) < r \le 1/3$. For $k \ge 2$, order $x_0, \dots, x_k$ cyclically around $S^1$ with consecutive arc lengths $a_0, \dots, a_k > 0$ ($\sum_{i=0}^k a_i = 1$), and let $a_{i_0} = \max_i a_i$. Suppose for contradiction that $a_{i_0} \le 1 - r$. Let $A$ be the closed arc complementary to $a_{i_0}$, of length $1 - a_{i_0} \ge r$, with endpoints $u, v \in \sigma$. Since $d_{S^1}(u, v) < r$ and the arc $A$ has length $\ge r$, the complementary arc $a_{i_0}$ must have length $a_{i_0} < r \le 1/3$. Hence every $a_i < 1/3$. Walking clockwise from $x_0$, let $j$ be the first index with $\sum_{i=0}^{j-1} a_i \ge 1/3$; then $\sum_{i=0}^{j-1} a_i = \sum_{i=0}^{j-2} a_i + a_{j-1} < 1/3 + 1/3 = 2/3$, so $d_{S^1}(x_0, x_j) \ge 1/3 \ge r$, a contradiction. Thus $a_{i_0} > 1 - r$, so $\sigma$ lies in the complementary closed arc $A$ of length $1 - a_{i_0} < r$, which is unique since $1 - r \ge 2/3 > r$.

Now fix $0 < r \le 1/3$ and consider the open cover $\{U_x\}_{x \in K}$ of $V_r(K) := \bigcup_{x \in K} U_x \subseteq S^1$, where $U_x := B_{S^1}(x, r/2)$.
- If $\bigcap_{i=0}^k U_{x_i} \neq \varnothing$ with $z$ in the intersection, then $d_{S^1}(x_a, x_b) \le d_{S^1}(x_a, z) + d_{S^1}(z, x_b) < r$, so $\{x_0, \dots, x_k\} \in \mathrm{VR}_r^<(K)$.
- Conversely, if $\{x_0, \dots, x_k\} \in \mathrm{VR}_r^<(K)$, the lemma puts $\{x_0, \dots, x_k\}$ inside a closed arc $[a, b] \subset S^1$ of length $b - a < r$; its midpoint $z$ satisfies $d_{S^1}(x_i, z) \le \frac{b-a}{2} < r/2$, so $z \in \bigcap_{i=0}^k U_{x_i}$.

Thus $\mathrm{VR}_r^<(K)$ is **equal** to the nerve $\mathcal N(\{U_x\}_{x \in K})$. Every nonempty finite intersection $\bigcap_{i=0}^k U_{x_i}$ is an open arc of length $< r \le 1/3$, hence contractible. By the Nerve Theorem (and its functoriality under inclusion of covers for $0 < r \le r' \le 1/3$), $\mathrm{VR}_r^<(K) \simeq V_r(K)$ naturally in $r \in (0, 1/3]$.

Now compare $r$ with $g_{\max}(K)$:
- If $0 < r \le \min(g_{\max}(K), 1/3)$, there exists a complementary open arc $I \subset S^1 \setminus K$ of length $\ge r$ (note that since $\sum_j g_j \le 1$, the supremum $g_{\max}(K)$ is attained whenever $J \neq \varnothing$). The midpoint of $I$ has distance $\ge r/2$ from $K$, so $V_r(K) \subsetneq S^1$ is a proper open subset of $S^1$, i.e., a disjoint union of open intervals, hence $H_1(\mathrm{VR}_r^<(K); \mathbb F) \cong H_1(V_r(K); \mathbb F) = 0$.
- If $g_{\max}(K) < r \le 1/3$, every point $z \in S^1 \setminus K$ lies in an open gap of length $\le g_{\max}(K) < r$, so its distance to the nearer endpoint (in $K$) is $< r/2$; hence $V_r(K) = S^1$ and $\mathrm{VR}_r^<(K) \simeq S^1$. Moreover, for $g_{\max}(K) < r \le r' \le 1/3$, the inclusion $V_r(K) \hookrightarrow V_{r'}(K)$ is $\mathrm{id}_{S^1}$, so $\mathrm{VR}_r^<(K) \hookrightarrow \mathrm{VR}_{r'}^<(K)$ induces an isomorphism $H_1(\mathrm{VR}_r^<(K); \mathbb F) \xrightarrow{\sim} H_1(\mathrm{VR}_{r'}^<(K); \mathbb F) \cong \mathbb F$.

This proves all three equivalences and the uniqueness of the bar $(g_{\max}(K), d)$ ($d \ge 1/3$) when $g_{\max}(K) < 1/3$. For sharpness, take $K = \{0, 0.15, 0.50, 0.65\} \subset S^1$: the gaps have lengths $0.15, 0.35, 0.15, 0.35$, so $g_{\max}(K) = 0.35 > 1/3$, yet for $0.35 < r \le 0.50$ the edges of $\mathrm{VR}_r^<(K)$ form the $4$-cycle $C_4$ with no diagonals (since $d(0, 0.50) = d(0.15, 0.65) = 0.50 \ge r$), giving $\mathrm{Dgm}_1(\mathrm{VR}(K)) = \{(0.35, 0.50)\}$.

**Step 3: Effective testing of $\phi(nP) \in (a, b)$ and the three-level arithmetical hierarchy.**
Under $\phi \colon E(\mathbb R) \xrightarrow{\sim} \mathbb R/\mathbb Z$, $\phi(nP) = n\alpha \bmod 1$, where $\alpha = u/\omega \in (0,1) \setminus \mathbb Q$ is a computable real number (computed to arbitrary precision from the elliptic integrals $u = \int_3^\infty \frac{dx}{\sqrt{x^3-2}}$ and $\omega = \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3-2}}$). Since $\alpha$ is irrational, $n\alpha \bmod 1$ is irrational for all $n \ge 1$ and equals $0$ for $n = 0$. Therefore, for every $n \in \mathbb N$ and every open rational arc $I = (a, b) \subset \mathbb R/\mathbb Z$ ($a, b \in \mathbb Q$), the predicate $\phi(nP) \in I$ is **decidable** uniformly in $(n, a, b)$ (for $n \ge 1$, approximate $n\alpha \bmod 1$ to increasing precision until its strict inequalities against $a$ and $b$ are resolved). Consequently, for any open rational arc $I$:
- $I \cap K_e \neq \varnothing \iff \exists n, s \in \mathbb N\,(n \in W_{e,s} \land \phi(nP) \in I)$ is **$\Sigma^0_1$**;
- $I \cap K_e = \varnothing$ is **$\Pi^0_1$**.

*(i) $\mathcal P_1 = \{e : g_{\max}(K_e) < 1/3\}$ is $\Sigma^0_1$-complete.*
For each integer $M \ge 7$ and $k \in \{0, \dots, M-1\}$, let $B_{M,k} := \left(\frac{k}{M}, \frac{k}{M} + \frac{1}{3} - \frac{2}{M}\right) \subset \mathbb R/\mathbb Z$. We claim:
\[
  g_{\max}(K_e) < \tfrac{1}{3} \;\Longleftrightarrow\; \exists M \ge 7\;\forall k \in \{0, \dots, M-1\}\;\bigl(B_{M,k} \cap K_e \neq \varnothing\bigr). \tag{3.1}
\]
- ($\Rightarrow$): If $g_{\max}(K_e) < 1/3$, choose $M \ge 7$ with $\frac{1}{3} - \frac{2}{M} > g_{\max}(K_e)$; then every open arc of length $\frac{1}{3} - \frac{2}{M}$ meets $K_e$.
- ($\Leftarrow$): Suppose $B_{M,k} \cap K_e \neq \varnothing$ for all $0 \le k < M$. In particular $K_e \neq \varnothing$. Let $I = (a, b)$ be any complementary open arc of $S^1 \setminus K_e$ of length $g = b - a$, and let $k/M$ be the smallest grid point $\ge a$ (so $a \le k/M < a + 1/M$). If $g \ge \frac{1}{3} - \frac{1}{M}$, then $\frac{k}{M} + \frac{1}{3} - \frac{2}{M} < a + \frac{1}{3} - \frac{1}{M} \le b$, so $B_{M,k} \subseteq I$, contradicting $I \cap K_e = \varnothing$. Thus $g < \frac{1}{3} - \frac{1}{M}$ for every gap, whence $g_{\max}(K_e) \le \frac{1}{3} - \frac{1}{M} < \frac{1}{3}$.

Since $\forall k < M$ is a bounded quantifier and $B_{M,k} \cap K_e \neq \varnothing$ is $\Sigma^0_1$, (3.1) shows $\mathcal P_1 \in \Sigma^0_1$. For $\Sigma^0_1$-hardness, reduce from the halting set $K_{\mathrm{halt}}$: given $c \in \mathbb N$, define a c.e. set $W_{h_1(c)}$ that always enumerates $0$ and, if $c$ halts, enumerates all of $\mathbb N$. Then $c \in K_{\mathrm{halt}} \implies K_{h_1(c)} = S^1$ ($g_{\max} = 0 < 1/3$), while $c \notin K_{\mathrm{halt}} \implies K_{h_1(c)} = \{O\}$ ($g_{\max} = 1 \ge 1/3$). Thus $\mathcal P_1$ is $\Sigma^0_1$-complete.

*(ii) $\mathcal P_2 = \{e : g_{\max}(K_e) \le 1/3\}$ is $\Pi^0_2$-complete.*
Note first that for every compact $K \subseteq S^1$, $d_H^{S^1}(K, S^1) = \frac{1}{2} g_{\max}(K)$ (the farthest point from $K$ is the midpoint of a largest gap). Setting $B'_{M,k} := \left(\frac{k}{M}, \frac{k}{M} + \frac{1}{3} + \frac{2}{M}\right)$, the exact same grid argument as in (3.1) yields
\[
  g_{\max}(K_e) \le \tfrac{1}{3} \;\Longleftrightarrow\; \forall M \ge 7\;\forall k \in \{0, \dots, M-1\}\;\bigl(B'_{M,k} \cap K_e \neq \varnothing\bigr).
\]
(Indeed, if $g_{\max}(K_e) \le 1/3$, every open arc of length $> 1/3$ meets $K_e$; conversely, if there is a gap $I$ of length $g > 1/3$, choosing $M$ with $g \ge \frac{1}{3} + \frac{3}{M}$ places some $B'_{M,k} \subseteq I$, contradicting $B'_{M,k} \cap K_e \neq \varnothing$.) Since $B'_{M,k} \cap K_e \neq \varnothing$ is $\Sigma^0_1$, this puts $\mathcal P_2 \in \Pi^0_2$.

For $\Pi^0_2$-hardness, reduce from $\mathrm{Inf} = \{c \in \mathbb N : W_c \text{ is infinite}\}$. Given $c \in \mathbb N$, construct $W_{h_2(c)}$ effectively as follows: unconditionally enumerate a dense set of $n$ with $\phi(nP) \in [1/2, 1]$ (using the density of $\{n\alpha \bmod 1\}$), and whenever $W_c$ enumerates its $m$-th distinct element ($m \ge 1$), begin enumerating a dense set of $n$ with $\phi(nP) \in \left[\frac{1}{3} + \frac{1}{6m}, \frac{1}{2}\right]$. If $W_c$ is infinite, $K_{h_2(c)} = [1/3, 1]$, so $g_{\max}(K_{h_2(c)}) = 1/3 \le 1/3$. If $|W_c| = m_0 < \infty$, then $K_{h_2(c)} = [1/3 + \frac{1}{6m_0}, 1]$ (or $[1/2, 1]$ if $m_0 = 0$), so $g_{\max}(K_{h_2(c)}) > 1/3$. Thus $\mathcal P_2$ is $\Pi^0_2$-complete.

*(iii) $\mathcal P_3 = \{e : |\mathrm{Dgm}_0(\mathrm{VR}(K_e))| < \infty\}$ is $\Sigma^0_3$-complete.*
For any $m \ge 1$, the complement $S^1 \setminus K_e$ has at least $m + 1$ connected components if and only if there exist $m + 1$ pairwise disjoint nonempty open rational arcs $J_1, \dots, J_{m+1}$ and $m + 1$ nonempty open rational arcs $L_1, \dots, L_{m+1}$, alternating in cyclic order $(J_1, L_1, J_2, L_2, \dots, J_{m+1}, L_{m+1})$ around $S^1$, such that
\[
  \bigwedge_{i=1}^{m+1} \bigl(J_i \cap K_e = \varnothing \;\land\; L_i \cap K_e \neq \varnothing\bigr). \tag{3.2}
\]
(Necessity: pick $J_i$ inside $m+1$ distinct gap components; between any two consecutive gaps lies a point of $K_e$, hence a separating rational open arc $L_i$ meeting $K_e$. Sufficiency: the points of $K_e$ in $L_1, \dots, L_{m+1}$ separate $J_1, \dots, J_{m+1}$ into $m+1$ distinct components of $S^1 \setminus K_e$. Note also that if $K_e = \varnothing$, $|K_e| = 1$, or $K_e = S^1$, (3.2) is false for every $m \ge 1$, matching $|\mathrm{Dgm}_0(\mathrm{VR}(K_e))| \le 1 < \infty$.)

Since each $J_i \cap K_e = \varnothing$ is $\Pi^0_1$ and each $L_i \cap K_e \neq \varnothing$ is $\Sigma^0_1$, the existential quantification over the rational tuple $(J_1, \dots, J_{m+1}, L_1, \dots, L_{m+1})$ makes (3.2) a $\Sigma^0_2$ predicate (uniformly in $e, m$). Its negation ("$S^1 \setminus K_e$ has at most $m$ components") is $\Pi^0_2$, so
\[
  e \in \mathcal P_3 \;\Longleftrightarrow\; \exists m \ge 1\;\bigl(\text{negation of (3.2) holds for } (e, m)\bigr)
\]
places $\mathcal P_3 \in \Sigma^0_3$.

For $\Sigma^0_3$-hardness, reduce from $\mathrm{Cof} = \{c \in \mathbb N : W_c \text{ is cofinite}\}$. Partition $[0, 1/2]$ into consecutive closed intervals $C_k = [2^{-k-1}, 2^{-k}]$ ($k \ge 1$), each containing a middle open subinterval $I_k := (2^{-k-1} + 2^{-k-3},\, 2^{-k} - 2^{-k-3})$ flanked by two closed shoulders $C_k \setminus I_k$. Given $c \in \mathbb N$, construct $W_{h_3(c)}$ effectively as follows:
- unconditionally enumerate dense subsets of $[1/2, 1]$ and of every shoulder $C_k \setminus I_k$ ($k \ge 1$);
- whenever $k \ge 1$ is enumerated into $W_c$, begin enumerating a dense subset of $I_k$.

Then $[1/2, 1]$, every shoulder $C_k \setminus I_k$, and their accumulation point $0$ always lie in $K_{h_3(c)}$, while for each $k \ge 1$, $I_k \subset K_{h_3(c)}$ if $k \in W_c$ and $I_k \cap K_{h_3(c)} = \varnothing$ if $k \notin W_c$. Hence the connected components of $S^1 \setminus K_{h_3(c)}$ are precisely $\{I_k : k \ge 1,\ k \notin W_c\}$. Therefore $e = h_3(c) \in \mathcal P_3 \iff |\{k \ge 1 : k \notin W_c\}| < \infty \iff c \in \mathrm{Cof}$. This proves $\mathcal P_3$ is $\Sigma^0_3$-complete. $\blacksquare$

### Why New
While Adamaszek–Adams (2017) analyzed Vietoris–Rips complexes of $S^1$ and finite cyclic subsets, and Section 6 of `EightManinClassTheorems/EightManinClassTheorems.md` proved $\Sigma^1_1$-completeness of uncountability of real Manin incidence closures, Theorem 3 gives (a) an exact, completely general characterization of $\mathrm{Dgm}_0(\mathrm{VR}(K))$ and sub-threshold $\mathrm{Dgm}_1(\mathrm{VR}(K))$ for **arbitrary** compact subsets $K \subseteq S^1$ (identifying the exact role of the $1/3$ birth threshold and disproving the naive unrestricted equivalence), and (b) the first exact arithmetical-hierarchy classification ($\Sigma^0_1$-, $\Pi^0_2$-, and $\Sigma^0_3$-completeness) of persistent-homology invariants on a fixed smooth proper family of algebraic varieties.

### Weakest Step
In Part 1, the characterization of $\mathrm{Dgm}_1(\mathrm{VR}(K))$ is completely exact on the sub-threshold regime $b < 1/3$ (equivalently $H_1(\mathrm{VR}_{1/3}^<(K)) \neq 0$), whereas above $r = 1/3$ the Vietoris–Rips complex of an arbitrary compact $K \subset S^1$ can exhibit higher-scale cycles (as in the $4$-point example $K = \{0, 0.15, 0.50, 0.65\}$) whose birth and death depend on non-local metric geometry rather than solely on $g_{\max}(K)$.

---

## Candidates Examined and Killed

| Candidate Idea | Reason Killed / Exact Obstruction | Salvaged / Corrected Version |
| :--- | :--- | :--- |
| **Pure power-saving Gromov–Hausdorff rate** $d_{\mathrm{GH}}(\Sigma_\ell, M_2) = O(\ell^{-\delta})$ in Theorem 1 from unconditional elliptic-logarithm bounds | Best unconditional lower bounds for linear forms in elliptic logarithms (Hirata-Kohno 1991; David 1995; David–Hirata-Kohno 2009) give $\log\|q\alpha\| \ge -C(\log q)(\log\log q)^3$, whose $(\log\log q)^3$ factor prevents a pure power bound $\ell^{-\delta}$ via Weyl differencing. | Proved the unconditional effective sub-power rate $\varepsilon(\ell) = C \exp\!\left(-c \frac{\log\ell}{(\log\log\ell)^3}\right)$ in Theorem 1. |
| **Mod-$p$ Mihailova orbit isomorphic to $\mathrm{SL}_2(\mathbb F_p)^2$** in $B_0(\mathbb F_p) = E(\mathbb F_p)^8$ | **False.** The group $H \le \mathrm{SL}_2(\mathbb Z)^2$ acts on $b_p = (I_2 P_p, I_2 P_p) \in E(\mathbb F_p)^8$ by integer multiplication on $\langle P_p \rangle \cong \mathbb Z/N_p\mathbb Z$, so the orbit is $\pi_{N_p}(H) \le \mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)^2$ (modulus $N_p = \operatorname{ord}_{E(\mathbb F_p)}(P_p)$), **not** $\mathrm{SL}_2(\mathbb F_p)^2$. | Identified the exact orbit $\operatorname{Cay}(\mathrm{SL}_2(\mathbb Z/N_p\mathbb Z)^2, \pi_{N_p}(S_H))$ and used Silverman's primitive divisor theorem to realize all sufficiently large square-free $N_p$ coprime to $Q_0$ (Theorem 2). |
| **Uniform expansion on the full $B_0$-layer graph** (including the scalar isogeny blocks $[2]$ and $[M_0]$) in $Y_{\mathbb F_p}$ | **False.** For $\gcd(N_p, 2M_0) = 1$, $[2]$ and $[M_0]$ act as scalar matrices $2 I_2, M_0 I_2$; taking determinants maps the full $B_0$-orbit onto the abelian Cayley graph $\operatorname{Cay}(\langle 4, M_0^2 \rangle \le (\mathbb Z/N_p\mathbb Z)^\times)$, whose Cheeger constant tends to $0$ as the multiplicative order grows (since $2$-generated abelian groups have polynomial growth). | Restricted to the geometrically distinguished private $S_H$-blocks (the automorphism layer $\mathcal G_p^{\mathrm{grp}}$), which has Zariski closure $\mathrm{SL}_2 \times \mathrm{SL}_2$ (perfect) and forms a genuine uniform expander family (Theorem 2). |
| **Unconditional uniform expansion of $\mathcal G_p^{\mathrm{grp}}$ across ALL good primes $p$** (arbitrary composite $N_p$) via Salehi Golsefidy–Varjú (2012) | **Blocked.** Salehi Golsefidy–Varjú (2012, Theorem 1) establishes super-approximation for **square-free** moduli coprime to a finite bad set $Q_0$ (and Salehi Golsefidy 2019 extends to bounded powers of square-free moduli); it does not cover arbitrary unbounded prime-power divisors of $N_p$ for thin subgroups of $\mathrm{SL}_2^2$. | Stated Theorem 2 cleanly for all good primes $p$ with square-free $N_p$ coprime to $Q_0$, and proved via Silverman's primitive divisor theorem that infinitely many such primes exist (realizing every sufficiently large such $q$). |
| **Unrestricted $H_1$ threshold** "$\mathrm{Dgm}_1(\mathrm{VR}(K)) \neq \varnothing \iff g_{\max}(K) < 1/3$" for compact $K \subset S^1$ | **False.** Explicit counterexample: $K = \{0, 0.15, 0.50, 0.65\} \subset S^1$ has $g_{\max}(K) = 0.35 > 1/3$, yet for $r \in (0.35, 0.50]$ $\mathrm{VR}_r^<(K)$ is a $4$-cycle $C_4$ with no diagonals, so $\mathrm{Dgm}_1(\mathrm{VR}(K)) = \{(0.35, 0.50)\} \neq \varnothing$. | Proved the sharp sub-threshold equivalence $H_1(\mathrm{VR}_{1/3}^<(K)) \neq 0 \iff \mathrm{Dgm}_1(\mathrm{VR}(K))$ has a bar born strictly before $1/3 \iff g_{\max}(K) < 1/3$ (Theorem 3(1)). |
| **$\Sigma^0_2$- or $\Sigma^0_3$-completeness** of testing $H_1(\mathrm{VR}_{1/3}^<(K_e)) \neq 0$ | **False (complexity overestimate).** The strict inequality $g_{\max}(K_e) < 1/3$ is witnessed by a single finite rational grid scale $M$ whose $M$ shifted open arcs all meet $K_e$, making the predicate $\Sigma^0_1$-complete rather than $\Sigma^0_2$ or $\Sigma^0_3$. | Proved exact $\Sigma^0_1$-completeness of $g_{\max}(K_e) < 1/3$, exact $\Pi^0_2$-completeness of $g_{\max}(K_e) \le 1/3$, and exact $\Sigma^0_3$-completeness of $|\mathrm{Dgm}_0(\mathrm{VR}(K_e))| < \infty$ (Theorem 3(2)). |

# Crossover Chapter: Ergodic Theory, Koopman Spectral Decomposition, Measure Rigidity, and Entropy in Manin $R$-Equivalence

## Overview and Geometric Setup

Throughout this chapter we work with the fixed smooth projective, geometrically simply connected, canonically polarized variety $Y/\mathbb Q$ with rational anchor $a \in Y(\mathbb Q)$ constructed in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`. For any field extension $K/\mathbb Q$, write $U_K = [a]_{R, Y(K)}$ for the Manin $R$-equivalence class of $a$ in $Y(K)$. All $R$-chains starting at $a$ remain inside the special graph fibre $Z \subset Y$, whose vertex abelian variety is $B = B_0 \times E^2$ over $\mathbb Q$, where:

- $E : y^2 = x^3 - 2$ is an elliptic curve over $\mathbb Q$ with origin $O$ and rational point $P = (3, 5)$ of infinite order. Since the discriminant of $x^3 - 2$ is negative, $x^3 - 2 = 0$ has a single real root $2^{1/3}$, so the real locus $E(\mathbb R)$ is a compact connected one-dimensional real Lie group, hence isomorphic as a Lie group to the circle $\mathbb T = \mathbb R/\mathbb Z$. Fix a Lie group isomorphism $\phi : E(\mathbb R) \xrightarrow{\sim} \mathbb T$ (unique up to sign) and set $\alpha := \phi(P) \in \mathbb T$; because $P$ has infinite order, $\alpha \in (\mathbb R/\mathbb Z) \setminus (\mathbb Q/\mathbb Z)$ is irrational.
- On the **arithmetic layer** $i : E^2 \hookrightarrow Y$, $i(x,y) = (b, x, y)$, the unique non-trivial $R$-chain generator is the automorphism
  $$T : E^2 \longrightarrow E^2, \qquad T(x, y) = (x + P,\; y + 2x + P),$$
  so that $i(E^2(K)) \cap U_K = \{i(mP, m^2P) : m \in \mathbb Z\} = \{i(T^m(O, O)) : m \in \mathbb Z\}$ over every $K/\mathbb Q$.
- On the **word-problem layer** $j : B_0 = E^8 \hookrightarrow Y$, $j(z) = (z, O, O)$, a fixed finitely presented universal group $G$ with presentation $q : F_r \twoheadrightarrow G$ ($r \ge 2$) determines the finitely generated Mihailova subgroup
  $$H = \{(u, v) \in F_r \times F_r : q(u) = q(v)\} \le F_r \times F_r.$$
  Here $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ is generated freely by the $r$ conjugates $g_i = V_1^i U V_1^{-i}$ ($i = 1, \dots, r$) of $U = \begin{pmatrix}1 & 2\\ 0 & 1\end{pmatrix}$ by $V_1 = \begin{pmatrix}1 & 0\\ 2 & 1\end{pmatrix}$. Viewing $B_0 = (E^2 \times E^2) \times (E^2 \times E^2)$ as two pairs of two-component columns, $(u, v) \in H$ acts on $B_0$ by the automorphism
  $$\Phi_{u,v} := u \oplus u \oplus v \oplus v \in \mathrm{SL}_8(\mathbb Z).$$
  The rational anchor coordinate on $B_0$ is $b = ((P, O), (O, P), (P, O), (O, P)) \in B_0(\mathbb Q)$, and $A_w := \Phi_{w, 1}$ encodes the word problem of $G$: $j(A_w b) \in U_K \iff w \in \ker q$. The graph on $B_0$ also includes the two commuting scalar isogenies $[2]$ and $[M_0]$ ($M_0 = 8!\prod_{i=1}^8 (2^i - 1)$).
- Finally, Theorem 1 of `EightManinClassTheorems/EightManinClassTheorems.md` provides a fixed smooth proper family $L \subset Y^N \times E^2$ over $E^2$ such that for a standard effective enumeration $(W_e)_{e \ge 0}$ of all computably enumerable (c.e.) subsets of $\mathbb N$, the real $R$-incidence fibre at $eP$ is precisely
  $$S_e := \{s \in E(\mathbb R) : L_{eP, s}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \neq \varnothing\} = \{nP : n \in W_e\} \subset E(\mathbb R).$$

We denote by $\mu_E$, $\mu_{E^2}$, and $\mu_{B_0}$ the normalized Haar probability measures on the compact abelian Lie groups $E(\mathbb R) \cong \mathbb T$, $E^2(\mathbb R) \cong \mathbb T^2$, and $B_0(\mathbb R) \cong \mathbb T^8$, respectively, and write $e(t) := e^{2\pi i t}$.

---

## Theorem 1: Complete Ergodic, Entropy, and Koopman Spectral Classification of the Real $R$-Chain Generator on $E^2(\mathbb R)$

### Statement

Let $T(x, y) = (x + P, y + 2x + P)$ be the real $R$-chain generator on $E^2(\mathbb R)$, and let $U_T : L^2(E^2(\mathbb R), \mu_{E^2}) \to L^2(E^2(\mathbb R), \mu_{E^2})$, $(U_T f)(p) = f(T(p))$, be its unitary Koopman operator. Then:

1. **(Unique ergodicity and uniform equidistribution)** $T$ is uniquely ergodic on $E^2(\mathbb R)$ with unique $T$-invariant Borel probability measure $\mu_{E^2}$. For every $f \in C(E^2(\mathbb R))$, the Birkhoff averages converge uniformly:
   $$\lim_{N \to \infty} \sup_{p \in E^2(\mathbb R)} \left|\frac{1}{N}\sum_{k=0}^{N-1} f(T^k(p)) - \int_{E^2(\mathbb R)} f\, d\mu_{E^2}\right| = 0.$$
2. **(Distality and zero entropy)** $T$ is distal with respect to the flat translation-invariant metric on $E^2(\mathbb R) \cong \mathbb T^2$, and both its topological entropy and Kolmogorov–Sinai metric entropy vanish:
   $$h_{\mathrm{top}}(T) = h_{\mu_{E^2}}(T) = 0.$$
3. **(Mixed Koopman spectrum)** Decompose $L^2(E^2(\mathbb R), \mu_{E^2}) = \mathcal H_0 \oplus \mathcal H_0^\perp$, where $\mathcal H_0 = \{f \circ \pi_1 : f \in L^2(E(\mathbb R), \mu_E)\}$ consists of functions depending only on the first coordinate. Both $\mathcal H_0$ and $\mathcal H_0^\perp$ are $U_T$-invariant, and:
   - $U_T|_{\mathcal H_0}$ has **simple pure point spectrum** $\{e(m\alpha) : m \in \mathbb Z\}$ (dense in $S^1$); in particular, $T$ is **not weakly mixing** (hence not strongly mixing).
   - $U_T|_{\mathcal H_0^\perp}$ has **countably infinite homogeneous Lebesgue spectrum**, i.e., $U_T|_{\mathcal H_0^\perp}$ is unitarily equivalent to the direct sum of countably infinitely many copies of the multiplication operator $(M_z g)(z) = z g(z)$ on $L^2(S^1, \mathrm{Haar})$.
4. **(Manin-theoretic consequence on $Y(\mathbb R)$)** For every continuous observable $f \in C(Y(\mathbb R))$, the Cesàro averages along the real $R$-equivalence trace $i(E^2(\mathbb R)) \cap U_{\mathbb R} = \{i(kP, k^2P) : k \in \mathbb Z\}$ converge to the Haar integral:
   $$\lim_{N \to \infty} \frac{1}{N}\sum_{k=0}^{N-1} f\bigl(i(kP, k^2P)\bigr) = \int_{E^2(\mathbb R)} (f \circ i)\, d\mu_{E^2}.$$
   Moreover, if $f \in C(Y(\mathbb R))$ has vanishing fibrewise vertical averages $\int_{E(\mathbb R)} f(i(x, y))\, d\mu_E(y) = 0$ for all $x \in E(\mathbb R)$, then its correlations decay to zero along the $R$-chain: $\lim_{|k|\to\infty} \langle U_T^k(f\circ i), g\circ i\rangle_{L^2(\mu_{E^2})} = 0$ for all $g \in C(Y(\mathbb R))$; conversely, if $f \circ i$ has nonzero projection onto $\mathcal H_0 \ominus \mathbb C\mathbf 1$, its autocorrelation does not converge to $|\int (f\circ i)\,d\mu_{E^2}|^2$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix: the variety $Y$, the arithmetic embedding $i : E^2 \hookrightarrow Y$, and the $R$-chain generator $T(x,y) = (x+P, y+2x+P)$).
- Classical ergodic theory of affine skew-products on $\mathbb T^2$: H. Furstenberg, *Strict ergodicity and transformation of the torus*, Amer. J. Math. 83 (1961), 573–601; H. Weyl, *Über die Gleichverteilung von Zahlen mod. Eins*, Math. Ann. 77 (1916), 313–352; P. Walters, *An Introduction to Ergodic Theory* (Springer, 1982).

### Proof

Via the Lie group isomorphism $(\phi, \phi) : E^2(\mathbb R) \xrightarrow{\sim} \mathbb T^2$, $T$ is smoothly conjugate to the affine skew-product
$$\widetilde{T}(u, v) = (u + \alpha,\; v + 2u + \alpha) \pmod{\mathbb Z^2},$$
where $\alpha = \phi(P) \in \mathbb T$ is irrational. Since $\widetilde{T}(u, v) = \begin{pmatrix}1 & 0\\ 2 & 1\end{pmatrix}\begin{pmatrix}u\\ v\end{pmatrix} + \begin{pmatrix}\alpha\\ \alpha\end{pmatrix}$ has determinant $1$, $\widetilde{T}$ preserves the normalized Haar measure $\mu$ on $\mathbb T^2$. By induction on $k \in \mathbb Z$, the $k$-th iterate of $\widetilde{T}$ is
$$\widetilde{T}^k(u, v) = (u + k\alpha,\; v + 2ku + k^2\alpha) \pmod{\mathbb Z^2}.$$
Indeed, this holds for $k = 0$, and assuming it for $k$ gives
$$\widetilde{T}(\widetilde{T}^k(u,v)) = \bigl(u + (k+1)\alpha,\; v + 2ku + k^2\alpha + 2(u + k\alpha) + \alpha\bigr) = \bigl(u + (k+1)\alpha,\; v + 2(k+1)u + (k+1)^2\alpha\bigr),$$
and similarly for $k \mapsto k - 1$ by invertibility of $\widetilde{T}$.

**Proof of (1).** Let $\chi_{m,n}(u,v) := e(mu + nv)$ ($m, n \in \mathbb Z$) be the standard character basis of $L^2(\mathbb T^2, \mu)$. For any $(u, v) \in \mathbb T^2$ and $(m, n) \in \mathbb Z^2 \setminus \{(0,0)\}$,
$$\frac{1}{N}\sum_{k=0}^{N-1} \chi_{m,n}(\widetilde{T}^k(u, v)) = e(mu + nv) \cdot \frac{1}{N}\sum_{k=0}^{N-1} e\bigl(n\alpha k^2 + (m\alpha + 2nu)k\bigr).$$
- If $n = 0$ and $m \neq 0$, then $e(m\alpha) \neq 1$ (since $\alpha \notin \mathbb Q$), so
  $$\sup_{(u,v)\in \mathbb T^2} \left|\frac{1}{N}\sum_{k=0}^{N-1} \chi_{m,0}(\widetilde{T}^k(u,v))\right| = \frac{1}{N}\left|\frac{1 - e(Nm\alpha)}{1 - e(m\alpha)}\right| \le \frac{2}{N|1 - e(m\alpha)|} \xrightarrow{N \to \infty} 0.$$
- If $n \neq 0$, set $a_k := e(n\alpha k^2 + (m\alpha + 2nu)k)$ for $0 \le k < N$ and $a_k := 0$ otherwise. For any integer $1 \le H \le N$, every $a_j$ ($0 \le j < N$) appears exactly $H$ times in the double sum $\sum_{k=-(H-1)}^{N-1}\sum_{h=0}^{H-1} a_{k+h}$. By Cauchy–Schwarz,
  $$H^2\left|\sum_{k=0}^{N-1} a_k\right|^2 \le (N + H - 1)\sum_{k=-(H-1)}^{N-1}\left|\sum_{h=0}^{H-1} a_{k+h}\right|^2 = (N + H - 1)\left(NH + 2\operatorname{Re}\sum_{r=1}^{H-1}(H-r)\sum_{k=0}^{N-1-r} a_{k+r}\overline{a_k}\right).$$
  Dividing by $N^2 H^2$ yields van der Corput's inequality:
  $$\left|\frac{1}{N}\sum_{k=0}^{N-1} a_k\right|^2 \le \frac{N + H - 1}{NH} + \frac{2(N + H - 1)}{N^2 H^2}\sum_{r=1}^{H-1}(H - r)\left|\sum_{k=0}^{N-1-r} a_{k+r}\overline{a_k}\right|.$$
  Now compute
  $$a_{k+r}\overline{a_k} = e\bigl(n\alpha r^2 + (m\alpha + 2nu)r\bigr) \cdot e(2nr\alpha \cdot k).$$
  Since $n \neq 0$, $r \ge 1$, and $\alpha$ is irrational, $e(2nr\alpha) \neq 1$. Hence the inner geometric sum satisfies
  $$\left|\sum_{k=0}^{N-1-r} a_{k+r}\overline{a_k}\right| = \left|\frac{1 - e(2nr\alpha(N - r))}{1 - e(2nr\alpha)}\right| \le \frac{2}{|1 - e(2nr\alpha)|},$$
  which is completely independent of $u$, $v$, and $N$. Therefore, for every fixed $H \ge 1$,
  $$\limsup_{N \to \infty} \sup_{(u,v)\in \mathbb T^2} \left|\frac{1}{N}\sum_{k=0}^{N-1} \chi_{m,n}(\widetilde{T}^k(u,v))\right|^2 \le \frac{1}{H}.$$
  Letting $H \to \infty$, the Birkhoff averages of $\chi_{m,n}$ converge uniformly to $0 = \int_{\mathbb T^2} \chi_{m,n}\, d\mu$ on $\mathbb T^2$.

By linearity, uniform convergence of Birkhoff averages to $\int_{\mathbb T^2} f\, d\mu$ holds for all trigonometric polynomials $f$, and hence for all $f \in C(\mathbb T^2)$ by the Stone–Weierstrass theorem (using $\|\frac{1}{N}\sum_{k=0}^{N-1} g\circ \widetilde{T}^k\|_\infty \le \|g\|_\infty$). If $\nu$ is any $\widetilde{T}$-invariant Borel probability measure on $\mathbb T^2$, integrating the uniformly convergent averages against $\nu$ yields
$$\int_{\mathbb T^2} f\, d\nu = \int_{\mathbb T^2} \left(\frac{1}{N}\sum_{k=0}^{N-1} f \circ \widetilde{T}^k\right) d\nu \xrightarrow{N \to \infty} \int_{\mathbb T^2} f\, d\mu$$
for all $f \in C(\mathbb T^2)$. By the Riesz representation theorem, $\nu = \mu$. Thus $\widetilde{T}$ (and hence $T$) is uniquely ergodic.

**Proof of (2).** Equip $\mathbb T^2$ with the translation-invariant metric $d((u_1, v_1), (u_2, v_2)) = \max(\|u_1 - u_2\|_{\mathbb T}, \|v_1 - v_2\|_{\mathbb T})$, where $\|t\|_{\mathbb T} := \min_{j \in \mathbb Z}|t - j|$. Let $p_1 = (u_1, v_1) \neq (u_2, v_2) = p_2$.
- If $u_1 \neq u_2$, then for every $k \in \mathbb Z$, $d(\widetilde{T}^k(p_1), \widetilde{T}^k(p_2)) \ge \|(u_1 + k\alpha) - (u_2 + k\alpha)\|_{\mathbb T} = \|u_1 - u_2\|_{\mathbb T} > 0$.
- If $u_1 = u_2$ and $v_1 \neq v_2$, then for every $k \in \mathbb Z$,
  $$d(\widetilde{T}^k(p_1), \widetilde{T}^k(p_2)) = \|(v_1 + 2ku_1 + k^2\alpha) - (v_2 + 2ku_1 + k^2\alpha)\|_{\mathbb T} = \|v_1 - v_2\|_{\mathbb T} > 0.$$
Hence $\inf_{k \in \mathbb Z} d(\widetilde{T}^k(p_1), \widetilde{T}^k(p_2)) > 0$, proving that $\widetilde{T}$ is distal.

To compute $h_{\mathrm{top}}(\widetilde{T})$ directly, fix $\varepsilon \in (0, 1/2)$ and $N \ge 1$. If $\|u_1 - u_2\|_{\mathbb T} < \frac{\varepsilon}{4N}$ and $\|v_1 - v_2\|_{\mathbb T} < \frac{\varepsilon}{2}$, then for all $0 \le k < N$:
$$\|(u_1 + k\alpha) - (u_2 + k\alpha)\|_{\mathbb T} < \varepsilon,$$
$$\|(v_1 + 2ku_1 + k^2\alpha) - (v_2 + 2ku_2 + k^2\alpha)\|_{\mathbb T} \le \|v_1 - v_2\|_{\mathbb T} + 2k\|u_1 - u_2\|_{\mathbb T} < \frac{\varepsilon}{2} + 2N \cdot \frac{\varepsilon}{4N} = \varepsilon.$$
Taking a product of an $\frac{\varepsilon}{4N}$-net in the first circle and an $\frac{\varepsilon}{2}$-net in the second gives an $(N, \varepsilon)$-spanning set of cardinality $s_N(\varepsilon) \le (\frac{4N}{\varepsilon} + 1)(\frac{2}{\varepsilon} + 1)$. Hence
$$h_{\mathrm{top}}(\widetilde{T}) = \lim_{\varepsilon \to 0^+} \limsup_{N \to \infty} \frac{1}{N}\log s_N(\varepsilon) = 0.$$
By the variational principle, $0 \le h_\mu(\widetilde{T}) \le h_{\mathrm{top}}(\widetilde{T}) = 0$, so $h_{\mu_{E^2}}(T) = h_{\mathrm{top}}(T) = 0$.

**Proof of (3).** Compute the action of $U_{\widetilde{T}}$ on the orthonormal basis $\{\chi_{m,n} : m, n \in \mathbb Z\}$ of $L^2(\mathbb T^2, \mu)$:
$$(U_{\widetilde{T}}\chi_{m,n})(u, v) = e\bigl(m(u + \alpha) + n(v + 2u + \alpha)\bigr) = e\bigl((m + n)\alpha\bigr)\,\chi_{m + 2n,\, n}(u, v).$$
- On $\mathcal H_0 = \overline{\operatorname{span}}\{\chi_{m,0} : m \in \mathbb Z\}$, we have $U_{\widetilde{T}}\chi_{m,0} = e(m\alpha)\chi_{m,0}$. Since $\alpha$ is irrational, the eigenvalues $\{e(m\alpha) : m \in \mathbb Z\}$ are pairwise distinct, each of multiplicity $1$, and dense in $S^1$. Thus $U_{\widetilde{T}}|_{\mathcal H_0}$ has simple pure point spectrum. Since $U_{\widetilde{T}}$ admits nonconstant eigenfunctions $\chi_{m,0}$ ($m \neq 0$), $\widetilde{T}$ is not weakly mixing (and hence not strongly mixing).
- On $\mathcal H_0^\perp = \overline{\operatorname{span}}\{\chi_{m,n} : m \in \mathbb Z,\; n \in \mathbb Z \setminus \{0\}\}$, introduce the countably infinite index set
  $$I := \{(n, r) \in \mathbb Z^2 : n \neq 0,\; 0 \le r < 2|n|\},$$
  and for each $(n, r) \in I$ define the closed subspace
  $$\mathcal H_{n,r} := \overline{\operatorname{span}}\{\chi_{r + 2kn,\, n} : k \in \mathbb Z\}.$$
  As $(n, r)$ runs over $I$, the residue classes $\{r + 2kn : k \in \mathbb Z\}$ partition $\mathbb Z$ for each fixed $n \neq 0$, so $\mathcal H_0^\perp = \bigoplus_{(n,r)\in I} \mathcal H_{n,r}$ is an orthogonal decomposition into $U_{\widetilde{T}}$-invariant closed subspaces. For each $(n, r) \in I$ and $k \in \mathbb Z$, define the unimodular phase
  $$c_{n,r}(k) := e\bigl((kr + k^2 n)\alpha\bigr) \in S^1, \qquad e^{(n,r)}_k := c_{n,r}(k)\,\chi_{r + 2kn,\, n}.$$
  Then $\{e^{(n,r)}_k : k \in \mathbb Z\}$ is an orthonormal basis of $\mathcal H_{n,r}$, and
  $$U_{\widetilde{T}} e^{(n,r)}_k = e\bigl((kr + k^2 n)\alpha\bigr)\,e\bigl((r + (2k+1)n)\alpha\bigr)\,\chi_{r + 2(k+1)n,\, n} = e\bigl(((k+1)r + (k+1)^2 n)\alpha\bigr)\,\chi_{r + 2(k+1)n,\, n} = e^{(n,r)}_{k+1}.$$
  Thus $U_{\widetilde{T}}|_{\mathcal H_{n,r}}$ is unitarily equivalent to the bilateral shift on $\ell^2(\mathbb Z)$, which under the Fourier transform $\ell^2(\mathbb Z) \xrightarrow{\sim} L^2(S^1, \mathrm{Haar})$ is unitarily equivalent to multiplication by $z$ on $L^2(S^1, \mathrm{Haar})$. Since $I$ is countably infinite, $U_{\widetilde{T}}|_{\mathcal H_0^\perp}$ has countably infinite homogeneous Lebesgue spectrum.

**Proof of (4).** Since $i : E^2(\mathbb R) \hookrightarrow Y(\mathbb R)$ is continuous, $f \circ i \in C(E^2(\mathbb R))$ for every $f \in C(Y(\mathbb R))$. Evaluating (1) at $p = (O, O)$ gives $\lim_{N\to\infty} \frac{1}{N}\sum_{k=0}^{N-1} f(i(kP, k^2P)) = \int_{E^2(\mathbb R)} (f \circ i)\, d\mu_{E^2}$ since $T^k(O, O) = (kP, k^2P)$. Next, the orthogonal projection of $f \circ i \in L^2(\mu_{E^2})$ onto $\mathcal H_0$ is precisely the fibrewise vertical average $x \mapsto \int_{E(\mathbb R)} f(i(x, y))\, d\mu_E(y)$. Thus $f \circ i \in \mathcal H_0^\perp$ iff all fibrewise vertical averages vanish. For $f \circ i \in \mathcal H_0^\perp$, the spectral measure $\sigma_{f\circ i, g\circ i}$ of $U_T$ on $S^1$ is absolutely continuous with respect to Haar measure on $S^1$ by (3), so by the Riemann–Lebesgue lemma $\langle U_T^k(f\circ i), g\circ i\rangle = \int_{S^1} z^k\, d\sigma_{f\circ i, g\circ i}(z) \to 0$ as $|k| \to \infty$. Conversely, if $f \circ i$ has a nonzero Fourier coefficient $c_m = \langle f \circ i, \chi_{m,0}\rangle$ for some $m \neq 0$, then
$$\langle U_T^k(f\circ i), f\circ i\rangle = |c_0|^2 + \sum_{m \neq 0} |c_m|^2 e(mk\alpha) + o(1),$$
whose quasiperiodic part $\sum_{m \neq 0} |c_m|^2 e(mk\alpha)$ takes values arbitrarily close to $\sum_{m \neq 0} |c_m|^2 > 0$ along a syndetic sequence of $k$ (by Kronecker's theorem), so the autocorrelation does not converge to $|c_0|^2 = |\int (f \circ i)\, d\mu_{E^2}|^2$. $\blacksquare$

### Why New

While affine skew-products on $\mathbb T^2$ are classical in ergodic theory, Theorem 1 gives the first complete ergodic, entropy, and Koopman spectral classification of the *algebro-geometric Manin $R$-equivalence generator* on the arithmetic slice $i(E^2(\mathbb R)) \subset Y(\mathbb R)$ of `EightManinClassTheorems/EightManinClassTheorems.md`. It shows that the exact $R$-equivalence class of $a$ on $i(E^2(\mathbb R))$ is uniformly equidistributed with respect to Haar measure despite having zero entropy and failing to mix, and identifies the precise geometric condition (vanishing fibrewise vertical averages) governing correlation decay of continuous observables on $Y(\mathbb R)$ along $R$-chains.

### Weakest Step

The proof is completely self-contained and elementary; the only standard analytical inputs are Stone–Weierstrass, the Riesz representation theorem, the variational principle for entropy ($h_\mu \le h_{\mathrm{top}}$), and the Riemann–Lebesgue lemma. No black-box rigidity or structure theorems are needed.

---

## Theorem 2: Entropy, Mixing, and Algebraic Measure-Rigidity Dichotomy on the Word-Problem Layer $B_0(\mathbb R) = E^8(\mathbb R)$

### Statement

Consider the action of the Mihailova subgroup $H = \{(u, v) \in F_r \times F_r : q(u) = q(v)\} \le \mathrm{SL}_2(\mathbb Z)^2$ on the word-problem vertex torus $B_0(\mathbb R) = E^8(\mathbb R) \cong \mathbb T^8$ via $\Phi_{u,v} = u \oplus u \oplus v \oplus v$, together with the rational anchor $b = ((P, O), (O, P), (P, O), (O, P)) \in B_0(\mathbb Q)$. Then, in sharp contrast to Theorem 1 on the arithmetic layer $E^2(\mathbb R)$:

1. **(Hyperbolic $R$-chain elements: positive entropy, Bernoulli mixing, continuum of ergodic measures)** For every $(u, v) \in H$ with $|\operatorname{tr}(u)| > 2$ and $|\operatorname{tr}(v)| > 2$, letting $\lambda_u, \lambda_v$ denote the eigenvalues of $u, v$ of modulus $> 1$, the $R$-chain automorphism $\Phi_{u,v}$ of $B_0(\mathbb R)$ is a hyperbolic toral automorphism (Anosov diffeomorphism) with exact topological and metric entropy
   $$h_{\mathrm{top}}(\Phi_{u,v}) = h_{\mu_{B_0}}(\Phi_{u,v}) = 2\log|\lambda_u| + 2\log|\lambda_v| > 0.$$
   Such elements exist explicitly in $H$: for $h_0 := (g_1 g_2^{-1}, g_1 g_2^{-1}) \in H$, we have $\operatorname{tr}(g_1 g_2^{-1}) = 18$, $\lambda_u = \lambda_v = 9 + 4\sqrt{5}$, and
   $$h_{\mathrm{top}}(\Phi_{h_0}) = h_{\mu_{B_0}}(\Phi_{h_0}) = 4\log(9 + 4\sqrt{5}) > 0.$$
   Every such hyperbolic $\Phi_{u,v}$ is ergodic, strongly mixing, has countably infinite Lebesgue spectrum on $L^2(B_0(\mathbb R), \mu_{B_0}) \ominus \mathbb C\mathbf 1$, is measurably isomorphic to a Bernoulli shift, has dense periodic points, and admits uncountably many (continuum-many) ergodic invariant Borel probability measures. (Likewise, the scalar isogeny edges $[2]$ and $[M_0]$ on $B_0(\mathbb R)$ preserve $\mu_{B_0}$ with strictly positive entropies $8\log 2$ and $8\log M_0$.)
2. **(Zariski density and algebraic measure rigidity for the full $H$-action)** The Zariski closure of $H$ in $\mathrm{SL}_2 \times \mathrm{SL}_2$ is the full connected semisimple group $\mathrm{SL}_2 \times \mathrm{SL}_2$ (which has no compact factors). Consequently, every ergodic $H$-invariant Borel probability measure on $B_0(\mathbb R)$ (and, more generally, every ergodic $\nu$-stationary measure for a finitely supported generating probability measure $\nu$ on $H$) is the normalized Haar measure on a finite union of torsion translates of an $H$-invariant closed connected subtorus $S \subseteq B_0(\mathbb R)$. The $H$-invariant closed connected subtori $S \subseteq B_0(\mathbb R)$ are precisely the products $S = S_1 \times S_2$, where each $S_i \subseteq E^4(\mathbb R) = E^2(\mathbb R) \times E^2(\mathbb R)$ is one of:
   $$\{0\}, \qquad E^4(\mathbb R), \qquad \text{or} \qquad S_{p,q} := \{(px, qx) : x \in E^2(\mathbb R)\} \quad (\gcd(p, q) = 1,\; (p,q) \in \mathbb Z^2 \setminus \{(0,0)\}).$$
   In particular, $H$ admits only **countably many** ergodic invariant Borel probability measures on $B_0(\mathbb R)$.
3. **(Density of the anchor $R$-orbit and word-problem slice)** The $H$-orbit of the anchor $b$ is dense in the entire $8$-torus $B_0(\mathbb R)$:
   $$\overline{H \cdot b} = B_0(\mathbb R).$$
   Furthermore, the word-problem identity orbit $\{A_w b : w \in \ker q\} = (\ker q \times \{1\}) \cdot b$ is dense in the $4$-dimensional slice $E^4(\mathbb R) \times \{((P, O), (O, P))\}$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix: "The coupled group and arithmetic actions", Higman's universal group $G$, Mihailova's subgroup $H \le F_r \times F_r$, the embedding $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ via $U, V_1$, and the action on $B_0 = E^8$ with anchor $b$).
- Hyperbolic toral automorphisms and entropy: R. Bowen, *Entropy for group endomorphisms and homogeneous spaces*, Trans. Amer. Math. Soc. 153 (1971), 401–414; Y. Katznelson, *Ergodic automorphisms of $\mathbb T^n$ are Bernoulli shifts*, Israel J. Math. 10 (1971), 186–195.
- Measure and orbit-closure rigidity on tori: Y. Benoist and J.-F. Quint, *Stationary measures and invariant subsets of homogeneous spaces (III)*, Ann. of Math. 178 (2013), 1017–1059 (Theorems 1.1 and 1.3).

### Proof

**Proof of (1).** First verify the explicit hyperbolic element $h_0 = (g_1 g_2^{-1}, g_1 g_2^{-1}) \in H$. Since $h_0$ lies in the diagonal of $F_r \times F_r$, $q(g_1 g_2^{-1}) = q(g_1 g_2^{-1})$, so $h_0 \in H$. Because $g_i = V_1^i U V_1^{-i}$, the matrix $g_1 g_2^{-1} = V_1 U V_1 U^{-1} V_1^{-2}$ is conjugate in $\mathrm{SL}_2(\mathbb Z)$ to
$$M := U V_1 U^{-1} V_1^{-1} = \begin{pmatrix}1 & 2\\ 0 & 1\end{pmatrix}\begin{pmatrix}1 & 0\\ 2 & 1\end{pmatrix}\begin{pmatrix}1 & -2\\ 0 & 1\end{pmatrix}\begin{pmatrix}1 & 0\\ -2 & 1\end{pmatrix} = \begin{pmatrix}5 & 2\\ 2 & 1\end{pmatrix}\begin{pmatrix}5 & -2\\ -2 & 1\end{pmatrix} = \begin{pmatrix}21 & -8\\ 8 & -3\end{pmatrix}.$$
Thus $\det(g_1 g_2^{-1}) = \det(M) = 1$ and $\operatorname{tr}(g_1 g_2^{-1}) = \operatorname{tr}(M) = 18 > 2$. The characteristic polynomial of $M$ is $\lambda^2 - 18\lambda + 1 = 0$, whose roots are $\lambda_0 = 9 + 4\sqrt{5} > 1$ and $\lambda_0^{-1} = 9 - 4\sqrt{5} \in (0, 1)$.

Now let $(u, v) \in H$ be any element with $|\operatorname{tr}(u)| > 2$ and $|\operatorname{tr}(v)| > 2$. Then $u$ has eigenvalues $\lambda_u, \lambda_u^{-1}$ with $|\lambda_u| > 1$, and $v$ has eigenvalues $\lambda_v, \lambda_v^{-1}$ with $|\lambda_v| > 1$. On $B_0(\mathbb R) \cong \mathbb T^8$, the block-diagonal integer matrix $\Phi_{u,v} = u \oplus u \oplus v \oplus v \in \mathrm{SL}_8(\mathbb Z)$ has eigenvalues $\lambda_u, \lambda_u^{-1}$ each of multiplicity $2$ and $\lambda_v, \lambda_v^{-1}$ each of multiplicity $2$. None lies on the unit circle, so $\Phi_{u,v}$ is a hyperbolic toral automorphism (Anosov diffeomorphism) of $\mathbb T^8$. By Bowen's entropy formula for toral automorphisms (Bowen 1971, Theorem 15),
$$h_{\mathrm{top}}(\Phi_{u,v}) = h_{\mu_{B_0}}(\Phi_{u,v}) = \sum_{|\lambda_j| > 1} \log|\lambda_j| = 2\log|\lambda_u| + 2\log|\lambda_v| > 0,$$
giving $4\log(9 + 4\sqrt{5})$ for $h_0$. For any nonzero character $\chi_{\mathbf m}$ ($\mathbf m \in \mathbb Z^8 \setminus \{0\}$), the orbit $\{(\Phi_{u,v}^T)^k \mathbf m : k \in \mathbb Z\}$ is infinite because $\Phi_{u,v}^T$ has no eigenvalues that are roots of unity; hence the unitary Koopman operator $U_{\Phi_{u,v}}$ decomposes $L^2(\mathbb T^8, \mu_{B_0}) \ominus \mathbb C\mathbf 1$ into countably infinitely many orthogonal bilateral-shift subspaces, giving countably infinite Lebesgue spectrum (and hence ergodicity and strong mixing). By Katznelson's theorem (Katznelson 1971), $\Phi_{u,v}$ is measurably isomorphic to a Bernoulli shift.

For periodic points and ergodic measures: every torsion point $x \in (\mathbb Q/\mathbb Z)^8 \cong E^8(\mathbb R)_{\mathrm{tors}}$ of order $q \ge 1$ has its entire $\Phi_{u,v}$-orbit contained in the finite subgroup $(\frac{1}{q}\mathbb Z/\mathbb Z)^8$, hence is periodic; thus periodic points are dense in $\mathbb T^8$. Moreover, since $\Phi_{u,v}$ is a transitive Anosov diffeomorphism (hence admits a finite Markov partition coding it as a finite-to-one factor of a mixing subshift of finite type of positive entropy), it admits continuum-many distinct ergodic invariant Borel probability measures (e.g., images of Bernoulli measures on the symbolic coding). Finally, for any integer $k \ge 2$, the scalar endomorphism $[k] = k I_8$ on $\mathbb T^8$ preserves $\mu_{B_0}$ and has all $8$ eigenvalues equal to $k$, so by Bowen's formula $h_{\mathrm{top}}([k]) = h_{\mu_{B_0}}([k]) = 8\log k$.

**Proof of (2).** First we prove that the Zariski closure $\overline{H}^{\mathrm{Zar}}$ in $\mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$ equals $\mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$.

*Step 2a: $\overline{F_r}^{\mathrm{Zar}} = \mathrm{SL}_2(\mathbb C)$.* Let $Z_1 := \overline{F_r}^{\mathrm{Zar}} \subseteq \mathrm{SL}_2(\mathbb C)$ and let $Z_1^\circ$ be its identity component (a connected closed algebraic subgroup of finite index in $Z_1$). If $\dim Z_1^\circ = 0$, then $Z_1$ is finite, contradicting that $F_r$ is infinite. If $\dim Z_1^\circ = 1$, then $Z_1^\circ$ is abelian, so $F_r$ would be virtually abelian; if $\dim Z_1^\circ = 2$, then $Z_1^\circ$ is a Borel subgroup of $\mathrm{SL}_2(\mathbb C)$, hence solvable, so $F_r$ would be virtually solvable. Both are impossible since $r \ge 2$ and every finite-index subgroup of $F_r$ is a non-abelian free group. Hence $\dim Z_1^\circ = 3 = \dim \mathrm{SL}_2(\mathbb C)$, so $Z_1 = \mathrm{SL}_2(\mathbb C)$.

*Step 2b: $\overline{\ker q}^{\mathrm{Zar}} = \mathrm{SL}_2(\mathbb C)$.* Let $N := \ker q \trianglelefteq F_r$. Since $G = F_r / N$ has undecidable word problem, $G$ is neither free (free groups have decidable word problem) nor finite, so $N \neq \{1\}$. We claim $N$ is non-abelian. Indeed, if $N$ were abelian, then by the Nielsen–Schreier theorem $N = \langle w \rangle$ would be infinite cyclic ($w \neq 1$). Since $N \trianglelefteq F_r$, every $g \in F_r$ satisfies $g w g^{-1} = w^{\pm 1}$, hence $g^2$ commutes with $w$. Because centralizers of nontrivial elements in a free group are cyclic, $g_1^2$ and $g_2^2$ would lie in a single cyclic subgroup of $F_r$, contradicting that $g_1, g_2$ freely generate a rank-$2$ free subgroup. Thus $N$ is a non-abelian free group, and the same dimension argument as in Step 2a gives $\overline{N}^{\mathrm{Zar}} = \mathrm{SL}_2(\mathbb C)$.

*Step 2c: $\overline{H}^{\mathrm{Zar}} = \mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$.* Since $H$ contains both $N \times \{1\}$ and the diagonal $\Delta(F_r) = \{(u, u) : u \in F_r\}$, its Zariski closure $\overline{H}^{\mathrm{Zar}}$ contains both $\mathrm{SL}_2(\mathbb C) \times \{1\}$ and $\Delta(\mathrm{SL}_2(\mathbb C))$. Every $(A, B) \in \mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$ decomposes as $(A, B) = (AB^{-1}, 1)(B, B)$, so $\overline{H}^{\mathrm{Zar}} = \mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$. Over $\mathbb R$, the Zariski closure is $\mathrm{SL}_2(\mathbb R) \times \mathrm{SL}_2(\mathbb R)$, which is connected, semisimple, and has no compact factors.

Now apply Benoist–Quint's rigidity theorem (Benoist–Quint 2013, Theorems 1.1 and 1.3) to the finitely generated group $H \le \mathrm{SL}_8(\mathbb Z)$ acting on $\mathbb T^8$: every ergodic $H$-invariant (or ergodic $\nu$-stationary for a finitely supported generating probability measure $\nu$ on $H$) Borel probability measure on $\mathbb T^8$ is the normalized Haar measure on a finite union of torsion translates of an $H$-invariant closed connected subtorus $S \subseteq \mathbb T^8$, and every orbit closure $\overline{H \cdot x}$ is also a finite union of torsion translates of an $H$-invariant closed connected subtorus.

To classify all $H$-invariant closed connected subtori $S \subseteq \mathbb T^8 = \mathbb R^8/\mathbb Z^8$, note that closed connected subtori correspond bijectively to rational subspaces $W \subseteq \mathbb Q^8$ via $W \mapsto (W \otimes_{\mathbb Q} \mathbb R)/(W \cap \mathbb Z^8)$. Such $S$ is $H$-invariant iff $W$ is $H$-invariant, iff $W_{\mathbb C} = W \otimes_{\mathbb Q} \mathbb C$ is $(\mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C))$-invariant. As a representation of $\mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$,
$$\mathbb C^8 = (V_1 \oplus V_1) \oplus (V_2 \oplus V_2),$$
where $V_1 = \mathbb C^2 \boxtimes \mathbf 1$ and $V_2 = \mathbf 1 \boxtimes \mathbb C^2$ are non-isomorphic irreducible representations. By Schur's lemma, every invariant subspace splits as $W_{\mathbb C} = W_{1,\mathbb C} \oplus W_{2,\mathbb C}$ with $W_{i,\mathbb C} \subseteq V_i \oplus V_i$; intersecting with $\mathbb Q^8$ gives $W = W_1 \oplus W_2$ with $W_i \subseteq \mathbb Q^2 \oplus \mathbb Q^2$ invariant under the diagonal action of $\mathrm{SL}_2(\mathbb Q)$. Since $\operatorname{End}_{\mathrm{SL}_2(\mathbb Q)}(\mathbb Q^2) = \mathbb Q$, the proper nonzero $\mathrm{SL}_2(\mathbb Q)$-invariant subspaces of $\mathbb Q^2 \oplus \mathbb Q^2$ are precisely the lines $\{(pv, qv) : v \in \mathbb Q^2\}$ indexed by $[p : q] \in \mathbb P^1(\mathbb Q)$. Choosing coprime integers $(p, q) \in \mathbb Z^2 \setminus \{(0,0)\}$ (unique up to sign), the corresponding closed connected subtorus of $E^4(\mathbb R) = E^2(\mathbb R) \times E^2(\mathbb R)$ is $S_{p,q} = \{(px, qx) : x \in E^2(\mathbb R)\}$. Hence $S = S_1 \times S_2$ with each $S_i \in \{\{0\}, E^4(\mathbb R)\} \cup \{S_{p,q}\}$.

Since $\mathbb P^1(\mathbb Q)$ is countable, there are only countably many $H$-invariant closed connected subtori $S \subseteq B_0(\mathbb R)$; for each $S$, the torsion subgroup of $B_0(\mathbb R)/S$ is countable, so there are only countably many finite unions of torsion translates of $S$. Hence $H$ admits only countably many ergodic invariant Borel probability measures on $B_0(\mathbb R)$.

**Proof of (3).** By Benoist–Quint (2013, Theorem 1.1), the orbit closure $\overline{H \cdot b} \subset \mathbb T^8$ is a finite union $\bigcup_{j=1}^m (t_j + S)$ of torsion translates of an $H$-invariant closed connected subtorus $S \subseteq \mathbb T^8$, with $b \in t_1 + S$. Since $H$ permutes the $m$ connected components, the stabilizer $H' := \operatorname{Stab}_H(t_1 + S)$ has finite index in $H$. Because $\overline{H}^{\mathrm{Zar}} = \mathrm{SL}_2 \times \mathrm{SL}_2$ is Zariski-connected, we still have $\overline{H'}^{\mathrm{Zar}} = \mathrm{SL}_2 \times \mathrm{SL}_2$.

Suppose for contradiction that $S \neq \mathbb T^8$. Then there exists a nonzero character $\chi_{\mathbf m}$ ($\mathbf m = (m_1, \dots, m_8) \in \mathbb Z^8 \setminus \{0\}$) that is identically $1$ on $S$. Let $q \ge 1$ be the torsion order of $t_1 \in \mathbb T^8$. Then for every $(u, v) \in H'$, since $\Phi_{u,v}(b) \in t_1 + S$, we have $\chi_{q\mathbf m}(\Phi_{u,v}(b)) = \chi_{q\mathbf m}(t_1) = 1$. Writing $u = \begin{pmatrix}a_1 & b_1\\ c_1 & d_1\end{pmatrix}$ and $v = \begin{pmatrix}a_2 & b_2\\ c_2 & d_2\end{pmatrix}$, under $\phi^8 : B_0(\mathbb R) \xrightarrow{\sim} \mathbb T^8$ we have
$$\Phi_{u,v}(b) = (a_1\alpha,\; c_1\alpha,\; b_1\alpha,\; d_1\alpha,\; a_2\alpha,\; c_2\alpha,\; b_2\alpha,\; d_2\alpha) \pmod{\mathbb Z^8}.$$
Setting $M_1 := \begin{pmatrix}m_1 & m_2\\ m_3 & m_4\end{pmatrix}$ and $M_2 := \begin{pmatrix}m_5 & m_6\\ m_7 & m_8\end{pmatrix}$, the condition $\chi_{q\mathbf m}(\Phi_{u,v}(b)) = 1$ reads
$$q\bigl(\operatorname{tr}(M_1 u) + \operatorname{tr}(M_2 v)\bigr)\alpha \in \mathbb Z \qquad \text{for all } (u, v) \in H'.$$
Since $\alpha$ is irrational and $q(\operatorname{tr}(M_1 u) + \operatorname{tr}(M_2 v)) \in \mathbb Z$, we must have $\operatorname{tr}(M_1 u) + \operatorname{tr}(M_2 v) = 0$ for all $(u, v) \in H'$. By Zariski density of $H'$ in $\mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$, this linear equation holds for all $(u, v) \in \mathrm{SL}_2(\mathbb C) \times \mathrm{SL}_2(\mathbb C)$. Since $\mathrm{SL}_2(\mathbb C)$ linearly spans $M_2(\mathbb C)$ (for instance, $\begin{pmatrix}1&0\\0&1\end{pmatrix}, \begin{pmatrix}1&1\\0&1\end{pmatrix}, \begin{pmatrix}1&0\\1&1\end{pmatrix}, \begin{pmatrix}0&-1\\1&0\end{pmatrix} \in \mathrm{SL}_2(\mathbb C)$ are linearly independent), it follows that $M_1 = M_2 = 0$, contradicting $\mathbf m \neq 0$. Therefore $S = \mathbb T^8$ and $\overline{H \cdot b} = B_0(\mathbb R)$.

Finally, for the word-problem subgroup $N \times \{1\} = \ker q \times \{1\} \le H$, its action fixes the second $E^4(\mathbb R)$ factor at $((P, O), (O, P))$ and acts on the first $E^4(\mathbb R)$ factor via $u \mapsto u \oplus u$ with $\overline{N}^{\mathrm{Zar}} = \mathrm{SL}_2$ (Step 2b). Applying Benoist–Quint (2013, Theorem 1.1) and the exact same trace argument to $N$ on the first $E^4(\mathbb R)$ factor yields $\overline{(\ker q \times \{1\}) \cdot b} = E^4(\mathbb R) \times \{((P, O), (O, P))\}$. $\blacksquare$

### Why New

This theorem establishes a sharp dynamical and measure-rigidity dichotomy across the two coupled layers of the single Manin $R$-equivalence class $U_{\mathbb R} \subset Y(\mathbb R)$ from `EightManinClassTheorems/EightManinClassTheorems.md`: the arithmetic layer $E^2(\mathbb R)$ is distal, uniquely ergodic, non-mixing, and zero-entropy (Theorem 1), whereas the word-problem layer $B_0(\mathbb R) = E^8(\mathbb R)$ carries explicit hyperbolic Bernoulli $R$-chain elements of positive entropy $4\log(9 + 4\sqrt{5})$ with continuum-many ergodic measures, yet the full Mihailova group $H$ collapses the space of ergodic invariant measures back to a countable, explicitly classified algebraic family while forcing both the full $H$-orbit of the anchor $b$ and the word-problem identity orbit $\{A_w b : w \in \ker q\}$ to be topologically dense in their ambient tori.

### Weakest Step

Part (2) and Part (3) rely on the deep measure and orbit-closure classification of Benoist–Quint (2013, Theorems 1.1 and 1.3) for Zariski-dense actions of semisimple groups without compact factors on tori, and the Bernoulli assertion in Part (1) cites Katznelson (1971). All geometric, algebraic, Zariski-density, representation-theoretic, and trace-vanishing steps connecting the Manin construction to these theorems are proved completely from scratch.

---

## Theorem 3: Ergodic-Theoretic Complexity Hierarchy for Real $R$-Incidence Closures on $E(\mathbb R)$

### Statement

Let $L \subset Y^N \times E^2$ be the smooth proper family of Theorem 1 of `EightManinClassTheorems/EightManinClassTheorems.md`, so that for a standard effective enumeration $(W_e)_{e \ge 0}$ of all c.e. subsets of $\mathbb N$, the real $R$-incidence locus at $eP$ is $S_e = \{nP : n \in W_e\} \subset E(\mathbb R)$. Let $K_e := \overline{S_e} \subset E(\mathbb R)$ be its closure in $E(\mathbb R)$, let $R_P : E(\mathbb R) \to E(\mathbb R)$, $R_P(x) = x + P$, be the irrational rotation by $P$, and let $\mu = \mu_E$ be the normalized Haar measure on $E(\mathbb R)$. Recall that the upper Banach density of a subset $A \subseteq \mathbb N$ is $d^*(A) := \limsup_{N \to \infty} \sup_{M \ge 0} \frac{|A \cap [M, M+N)|}{N}$.

1. **(Full ergodic support — $\Pi^0_2$-complete)** For every $e \in \mathbb N$, the following four conditions are equivalent:
   - (a) $K_e = E(\mathbb R)$,
   - (b) $\mu(K_e) = 1$,
   - (c) $K_e$ is nonempty and $R_P$-invariant ($R_P(K_e) \subseteq K_e$),
   - (d) $K_e$ supports an $R_P$-invariant Borel probability measure.

   The index set $\{e \in \mathbb N : K_e = E(\mathbb R)\}$ is **$\Pi^0_2$-complete** under computable many-one reductions.

2. **(Positive Haar measure and positive ergodic return density — $\Sigma^0_3$-complete)** For every $e \in \mathbb N$, the following four conditions are equivalent:
   - (a) $\mu(K_e) > 0$,
   - (b) for $\mu$-almost every $x \in E(\mathbb R)$, the Birkhoff average $\lim_{N \to \infty} \frac{1}{N}\sum_{k=0}^{N-1} \mathbf 1_{K_e}(x + kP)$ is strictly positive,
   - (c) there exists $x \in E(\mathbb R)$ whose $R_P$-return set $\{k \in \mathbb N : x + kP \in K_e\}$ has strictly positive upper asymptotic density,
   - (d) there exists $x \in E(\mathbb R)$ whose $R_P$-return set $\{k \in \mathbb N : x + kP \in K_e\}$ has strictly positive upper Banach density.

   The index set $\{e \in \mathbb N : \mu(K_e) > 0\}$ is **$\Sigma^0_3$-complete** under computable many-one reductions. The same $\Sigma^0_3$-completeness holds for $\{e \in \mathbb N : \operatorname{int}(K_e) \neq \varnothing\}$.

3. **(Strict separation from uncountability)** Combined with Theorem 6 of `EightManinClassTheorems/EightManinClassTheorems.md`, the three ergodic and topological-size predicates on $K_e$ occupy three strictly separated levels of the arithmetical and analytical hierarchies:
   $$\{e : K_e = E(\mathbb R)\} \text{ is }\Pi^0_2\text{-complete}, \qquad \{e : \mu(K_e) > 0\} \text{ is }\Sigma^0_3\text{-complete}, \qquad \{e : K_e \text{ is uncountable}\} \text{ is }\Sigma^1_1\text{-complete}.$$

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1: the smooth proper family $L \subset Y^N \times E^2$ realizing all c.e. sets $W_e$ on the real fibre $S_e = W_e P$; Theorem 6: $\Sigma^1_1$-completeness of uncountability of $\overline{H_e}^{\mathbb R}$).
- Classical ergodic theory of irrational rotations (unique ergodicity, Birkhoff's ergodic theorem, uniform upper semicontinuous bounds via Portmanteau) and classical computability theory ($\Pi^0_2$-completeness of $\mathrm{Inf}$ and $\Sigma^0_3$-completeness of $\mathrm{Cof}$; R. I. Soare, *Turing Computability*, Springer, 2016).

### Proof

First, we fix an effective countable basis $\mathcal B = (B_j)_{j \ge 0}$ of open arcs of $E(\mathbb R)$ whose Haar measures are uniformly computable real numbers. Write $E(\mathbb R) = \{O\} \cup E^+(\mathbb R) \cup E^-(\mathbb R) \cup \{(2^{1/3}, 0)\}$, where $E^\pm(\mathbb R) = \{(x, \pm\sqrt{x^3 - 2}) : x > 2^{1/3}\}$. The invariant differential $\omega = \frac{dx}{2y}$ determines the normalized Haar measure $\mu$ on $E(\mathbb R)$ by
$$d\mu = \frac{1}{2\Omega}\frac{dx}{\sqrt{x^3 - 2}} \quad \text{on each of } E^+(\mathbb R) \text{ and } E^-(\mathbb R), \qquad \Omega := \int_{2^{1/3}}^\infty \frac{dx}{\sqrt{x^3 - 2}} \in (0, \infty).$$
Take $\mathcal B$ to consist of all open arcs of the following four types with rational parameters $a, b, c, B \in \mathbb Q$ satisfying $a, b, c > 0$, $a^3, b^3, c^3 > 2$, $a < b$, and $B > 2$:
1. $I^+(a, b) := \{(x, y) \in E^+(\mathbb R) : a < x < b\}$,
2. $I^-(a, b) := \{(x, y) \in E^-(\mathbb R) : a < x < b\}$,
3. $U^\infty(B) := \{O\} \cup \{(x, y) \in E(\mathbb R) : x > B\}$,
4. $U^0(c) := \{(x, y) \in E(\mathbb R) : x < c\}$.

Every $B_j \in \mathcal B$ is a nonempty open arc, and $\mathcal B$ is a basis for the topology of $E(\mathbb R)$. For any $n \in \mathbb N$, the exact rational coordinates of $nP \in E(\mathbb Q)$ (or $nP = O$ iff $n = 0$) are computable from $n$, and $nP \neq (2^{1/3}, 0)$ since $2^{1/3} \notin \mathbb Q$; hence the membership predicate $nP \in B_j$ is computable uniformly in $(n, j)$.

We verify that $\mu(V)$ is a computable real number uniformly in any finite union $V = B_{j_1} \cup \dots \cup B_{j_k}$ of basic arcs. First, for any rational $a < b$ with $a^3 > 2$, the integrand $g(x) = (x^3 - 2)^{-1/2}$ is smooth on $[a, b]$ with $|g'(x)| \le \frac{3b^2}{2(a^3 - 2)^{3/2}}$, so Riemann sums compute $\int_a^b g(x)\, dx$ to arbitrary rational precision uniformly in $(a, b)$. Second, $\Omega$ is a computable real number: for $B \ge 2$, $x^3 - 2 \ge \frac{1}{2}x^3$ gives $\int_B^\infty g(x)\, dx \le \frac{2\sqrt{2}}{\sqrt{B}}$; near $2^{1/3}$, $x^3 - 2 \ge 3(x - 2^{1/3})$ gives $\int_{2^{1/3}}^c g(x)\, dx \le \frac{2}{\sqrt{3}}\sqrt{c - 2^{1/3}}$; combining these explicit tail bounds with the computable integral on $[c, B]$ computes $\Omega$ to any prescribed precision. Since $\mu(I^\pm(a, b)) = \frac{1}{2\Omega}\int_a^b g(x)\,dx$, $\mu(U^\infty(B)) = \frac{1}{\Omega}\int_B^\infty g(x)\,dx$, and $\mu(U^0(c)) = \frac{1}{\Omega}\int_{2^{1/3}}^c g(x)\,dx$, and any finite union $V$ of arcs in $\mathcal B$ can be effectively decomposed into a finite disjoint union of arcs of these same four types (plus finitely many rational endpoints of measure $0$), $\mu(V)$ is a computable real number uniformly in the code of $V$. In particular, the strict inequality $\mu(V) < q$ (for $q \in \mathbb Q$) is $\Sigma^0_1$ uniformly in $(V, q)$.

**Proof of (1).** Since $\alpha = \phi(P)$ is irrational, the rotation $R_P$ on $E(\mathbb R) \cong \mathbb T$ is minimal and uniquely ergodic with unique invariant Borel probability measure $\mu$, whose support is all of $E(\mathbb R)$.
- (a) $\iff$ (b): $K_e$ is closed, so $E(\mathbb R) \setminus K_e$ is open; an open subset of $E(\mathbb R)$ has Haar measure $0$ iff it is empty.
- (a) $\iff$ (c): By minimality of $R_P$, the only nonempty closed $R_P$-invariant subset of $E(\mathbb R)$ is $E(\mathbb R)$.
- (a) $\iff$ (d): Since $\mu$ is the unique $R_P$-invariant Borel probability measure on $E(\mathbb R)$ and $\operatorname{supp}(\mu) = E(\mathbb R)$, $K_e$ supports an $R_P$-invariant probability measure iff $\mu(K_e) = 1$, iff $K_e = E(\mathbb R)$.

For $\Pi^0_2$-completeness of $\{e : K_e = E(\mathbb R)\}$:
- *Upper bound:* $K_e = E(\mathbb R)$ iff $S_e$ meets every basic open arc $B_j \in \mathcal B$, i.e.,
  $$\forall j \in \mathbb N\; \exists n \in \mathbb N\; \exists s \in \mathbb N\; \bigl(n \in W_{e, s} \land nP \in B_j\bigr),$$
  which is $\Pi^0_2$.
- *Lower bound:* Reduce from the $\Pi^0_2$-complete set $\mathrm{Inf} = \{i \in \mathbb N : W_i \text{ is infinite}\}$. Given $i$, enumerate a c.e. set $W_{f(i)}$ as follows: whenever a $k$-th distinct element enters $W_i$ ($k \ge 0$), search for the least $n \in \mathbb N$ with $nP \in B_k$ (which always terminates because $\{nP : n \in \mathbb N\}$ is dense in $E(\mathbb R)$) and enumerate $n$ into $W_{f(i)}$. By the $s$-$m$-$n$ theorem, $f$ is total computable. If $W_i$ is infinite, $S_{f(i)}$ meets every $B_k \in \mathcal B$, so $K_{f(i)} = E(\mathbb R)$. If $W_i$ is finite, then $S_{f(i)}$ is finite, so $K_{f(i)} = S_{f(i)} \neq E(\mathbb R)$.

**Proof of (2).** First establish the equivalence of (a)–(d) for any closed subset $K \subseteq E(\mathbb R)$:
- (a) $\implies$ (b): By Birkhoff's ergodic theorem applied to the ergodic system $(E(\mathbb R), \mu, R_P)$ and $\mathbf 1_K \in L^1(\mu)$, for $\mu$-a.e. $x \in E(\mathbb R)$ we have $\lim_{N\to\infty}\frac{1}{N}\sum_{k=0}^{N-1} \mathbf 1_K(x + kP) = \mu(K) > 0$.
- (b) $\implies$ (c) $\implies$ (d): Immediate, since for any set $A \subseteq \mathbb N$, $\liminf \le \limsup \le d^*(A)$.
- (d) $\implies$ (a): We show that for *every* $x \in E(\mathbb R)$, $d^*(\{k \in \mathbb N : x + kP \in K\}) \le \mu(K)$. Fix $\varepsilon > 0$. By outer regularity of $\mu$ and Urysohn's lemma, choose $f \in C(E(\mathbb R))$ with $\mathbf 1_K \le f \le 1$ and $\int_{E(\mathbb R)} f\, d\mu < \mu(K) + \varepsilon$. By unique ergodicity of $R_P$, the Birkhoff averages $\frac{1}{N}\sum_{k=0}^{N-1} f(y + kP)$ converge to $\int f\, d\mu$ *uniformly* in $y \in E(\mathbb R)$. Applying this to $y = x + MP$ gives
  $$\sup_{M \ge 0} \frac{1}{N}\sum_{k=M}^{M+N-1} \mathbf 1_K(x + kP) \le \sup_{y \in E(\mathbb R)} \frac{1}{N}\sum_{k=0}^{N-1} f(y + kP) \xrightarrow{N \to \infty} \int_{E(\mathbb R)} f\, d\mu < \mu(K) + \varepsilon.$$
  Taking $\limsup_{N\to\infty}$ and letting $\varepsilon \to 0^+$ yields $d^*(\{k \in \mathbb N : x + kP \in K\}) \le \mu(K)$. Thus (d) forces $\mu(K) > 0$.

Now prove $\Sigma^0_3$-completeness of $\{e : \mu(K_e) > 0\}$ and $\{e : \operatorname{int}(K_e) \neq \varnothing\}$:
- *Upper bound for $\mu(K_e) > 0$:* Since $E(\mathbb R) \setminus K_e$ is open, it is a countable union of basic arcs $B_j \in \mathcal B$ disjoint from $K_e$. By inner regularity (or upward continuity of $\mu$ along finite unions of these arcs),
  $$\mu(E(\mathbb R) \setminus K_e) = \sup\bigl\{\mu(V) : V \text{ is a finite union of arcs in } \mathcal B \text{ with } V \cap K_e = \varnothing\bigr\}.$$
  Note that since $V$ is open, $V \cap K_e = \varnothing \iff V \cap S_e = \varnothing$. Therefore,
  $$\mu(K_e) > 0 \iff \mu(E(\mathbb R) \setminus K_e) < 1 \iff \exists q \in \mathbb Q \cap (0, 1)\; \forall V\; \bigl(V \cap S_e = \varnothing \implies \mu(V) < q\bigr).$$
  Rewriting the implication as $\bigl(\exists n, s\, (n \in W_{e,s} \land nP \in V)\bigr) \lor (\mu(V) < q)$, the matrix is a disjunction of two $\Sigma^0_1$ predicates, hence $\Sigma^0_1$. Prefixing $\exists q\, \forall V$ places $\{e : \mu(K_e) > 0\}$ in $\Sigma^0_3$.
- *Upper bound for $\operatorname{int}(K_e) \neq \varnothing$:* We have
  $$\operatorname{int}(K_e) \neq \varnothing \iff \exists j \in \mathbb N\; (B_j \subseteq K_e) \iff \exists j \in \mathbb N\; \forall k \in \mathbb N\; \bigl(B_k \subseteq B_j \implies \exists n, s\, (n \in W_{e,s} \land nP \in B_k)\bigr).$$
  Containment $B_k \subseteq B_j$ is computable from the rational endpoints of $B_k, B_j$, so this predicate is also $\Sigma^0_3$.
- *Simultaneous $\Sigma^0_3$-hardness reduction:* Reduce from the $\Sigma^0_3$-complete set $\mathrm{Cof} = \{i \in \mathbb N : W_i \text{ is cofinite}\}$. For each $m \ge 0$, define the open arc
  $$A_m := I^+(2 + 2^{-m-1},\; 2 + 2^{-m}) \subset E^+(\mathbb R).$$
  The arcs $A_m$ ($m \ge 0$) are pairwise disjoint nonempty open subsets of $E(\mathbb R)$ (so $\mu(A_m) > 0$ for each $m$), and as $m \to \infty$ every point of $A_m$ converges to the single point $p_\infty := (2, \sqrt{6}) \in E^+(\mathbb R)$.

  Given $i \in \mathbb N$, define a c.e. set $W_{g(i)}$ effectively as follows. At stage $s \ge 0$, for each $m \le s$, compute
  $$\ell(i, m, s) := \max\bigl\{\ell \le s : \forall j < \ell,\; m + j \in W_{i, s}\bigr\}.$$
  If $\ell = \ell(i, m, s) \ge 1$, partition the rational interval $(2 + 2^{-m-1}, 2 + 2^{-m})$ into $2^\ell$ equal open subintervals $J_{m, \ell, r}$ ($0 \le r < 2^\ell$) of length $2^{-m-1-\ell}$. For each $r$, search for the least $n \in \mathbb N$ such that $nP \in E^+(\mathbb R)$ and $x(nP) \in J_{m, \ell, r}$ (which always terminates by density of $\{nP : n \in \mathbb N\}$ in $E(\mathbb R)$), and enumerate $n$ into $W_{g(i)}$. By the $s$-$m$-$n$ theorem, $g$ is total computable.

  - If $W_i$ is **cofinite**, choose $m_0 \in \mathbb N$ such that $\{m_0, m_0 + 1, \dots\} \subseteq W_i$. Then $\ell(i, m_0, s) \to \infty$ as $s \to \infty$, so $S_{g(i)}$ meets $I^+(J_{m_0, \ell, r})$ for every $\ell \ge 1$ and $0 \le r < 2^\ell$. Hence $S_{g(i)} \cap A_{m_0}$ is dense in $A_{m_0}$, so $A_{m_0} \subseteq K_{g(i)}$. Consequently, both $\operatorname{int}(K_{g(i)}) \supseteq A_{m_0} \neq \varnothing$ and $\mu(K_{g(i)}) \ge \mu(A_{m_0}) > 0$.
  - If $W_i$ is **not cofinite**, then for every $m \ge 0$ there exists $k_m \ge m$ with $k_m \notin W_i$, so $\ell(i, m, s) \le k_m - m$ for all $s$. Hence only finitely many subintervals in $A_m$ are ever processed, so $S_{g(i)} \cap A_m$ is finite for every $m \ge 0$. Moreover, $S_{g(i)} \subseteq \bigcup_{m=0}^\infty A_m$. Any limit point $z \in K_{g(i)} \setminus S_{g(i)}$ must be the limit of a sequence of points in $S_{g(i)}$ lying in arcs $A_{m_t}$ with $m_t \to \infty$, forcing $z = p_\infty$. Thus $K_{g(i)} \subseteq S_{g(i)} \cup \{p_\infty\}$ is countable, which implies both $\mu(K_{g(i)}) = 0$ and $\operatorname{int}(K_{g(i)}) = \varnothing$.

  This proves that both $\{e : \mu(K_e) > 0\}$ and $\{e : \operatorname{int}(K_e) \neq \varnothing\}$ are $\Sigma^0_3$-complete.

**Proof of (3).** The projection $x : E(\mathbb R) \to \mathbb P^1(\mathbb R)$ is continuous and at most $2$-to-$1$, and maps $S_e \setminus \{O\}$ onto $H_e = \{x(nP) : n \ge 1,\; n \in W_e\}$. Since $E(\mathbb R)$ is compact, $x(K_e) = \overline{x(S_e)}^{\mathbb P^1(\mathbb R)}$, which differs from $\overline{H_e}^{\mathbb R}$ by at most the point $\infty$. Because $x$ is at most $2$-to-$1$, $K_e$ is uncountable iff $\overline{H_e}^{\mathbb R}$ is uncountable. By Theorem 6 of `EightManinClassTheorems/EightManinClassTheorems.md`, $\{e : K_e \text{ is uncountable}\}$ is $\Sigma^1_1$-complete. Since $\Pi^0_2 \subsetneq \Sigma^0_3 \subsetneq \Sigma^1_1$ strictly, the three predicates occupy strictly separated complexity levels. $\blacksquare$

### Why New

Theorem 6 of `EightManinClassTheorems/EightManinClassTheorems.md` established that deciding uncountability of the real $R$-incidence closure $K_e$ is $\Sigma^1_1$-complete. Theorem 3 completes the ergodic-theoretic complexity picture for the exact same geometric family $L \subset Y^N \times E^2$: it proves that positive Haar measure $\mu(K_e) > 0$ — equivalently, positive upper Banach density or positive Birkhoff return frequency under the irrational rotation $R_P$ — drops from the analytical hierarchy into the exact third level of the arithmetical hierarchy ($\Sigma^0_3$-complete), while full ergodic support ($K_e$ supporting an $R_P$-invariant probability measure) sits one level lower at $\Pi^0_2$-complete.

### Weakest Step

Every step is completely elementary and self-contained, using only standard computable analysis for the elliptic integral $\Omega = \int_{2^{1/3}}^\infty (x^3 - 2)^{-1/2}\,dx$, Birkhoff's ergodic theorem, and unique ergodicity of irrational rotations. Care was required to ensure that the $\Sigma^0_3$ upper bound uses strict inequality $\mu(V) < q$ (which is $\Sigma^0_1$ for computable reals, whereas $\mu(V) \le q$ would be $\Pi^0_1$) and that all four types of basic arcs in $\mathcal B$ (including neighborhoods of $O$ and the branch point $(2^{1/3}, 0)$) have uniformly computable Haar measures.

---

## Candidates Examined and Killed

| Candidate | Verdict | Reason Killed |
|---|---|---|
| **K1:** Unique ergodicity of $T(x,y) = (x+P, y+2x+P)$ on $E^2(\mathbb R)$ implies $T$ is weakly (or strongly) mixing. | **KILLED (False)** | $T$ factors onto the irrational rotation $R_P(x) = x + P$ on $E(\mathbb R)$, yielding nontrivial Koopman eigenfunctions $\chi_{m,0}$ ($m \neq 0$) with eigenvalues $e(m\alpha) \neq 1$. Any system with a nontrivial measurable eigenfunction fails to be weakly mixing. |
| **K2:** The Mihailova subgroup $H \le F_r \times F_r \subset \mathrm{SL}_2(\mathbb Z)^2$ acts irreducibly on $B_0(\mathbb R) \cong \mathbb T^8$, so Haar measure $\mu_{B_0}$ is the unique non-atomic ergodic $H$-invariant probability measure on $B_0(\mathbb R)$. | **KILLED (False)** | The action $\Phi_{u,v} = u \oplus u \oplus v \oplus v$ on $\mathbb T^8$ is reducible: it preserves infinitely many proper closed connected subtori $S_1 \times S_2$ of dimensions $2, 4, 6$ (explicitly classified in Theorem 2), each carrying its own non-atomic ergodic $H$-invariant Haar probability measure. |
| **K3:** Prove unique ergodicity of $T$ directly from the Fourier-coefficient invariance $|\widehat{\nu}(m,n)| = |\widehat{\nu}(m+2kn, n)|$ ($k \in \mathbb Z$) by letting $k \to \infty$ to deduce $\widehat{\nu}(m,n) = 0$ for $n \neq 0$. | **KILLED (Flawed proof)** | The Riemann–Lebesgue lemma holds for $L^1(\mathbb T^2, \mu)$ functions, not for arbitrary Borel probability measures $\nu$ (singular measures need not be Rajchman). A valid proof requires uniform convergence of Birkhoff averages via van der Corput's inequality (as in Theorem 1). |
| **K4:** The positive Haar measure predicate $\{e \in \mathbb N : \mu(K_e) > 0\}$ is $\Sigma^1_1$-complete, matching the $\Sigma^1_1$-completeness of uncountability in Theorem 6 of `EightManinClassTheorems/EightManinClassTheorems.md`. | **KILLED (False)** | Regularity of Haar measure expresses $\mu(K_e) > 0$ using only number quantifiers over finite unions of basic rational open arcs, placing it in $\Sigma^0_3$ (proved $\Sigma^0_3$-complete in Theorem 3), strictly below $\Sigma^1_1$. |
| **K5:** The upper Banach density $d^*(W_e)$ of the index set $W_e \subset \mathbb N$ equals the Haar measure $\mu(K_e)$ of the closure $K_e = \overline{W_e P} \subset E(\mathbb R)$. | **KILLED (False)** | While $d^*(W_e) \le d^*(\{k \in \mathbb N : kP \in K_e\}) \le \mu(K_e)$ always holds by Theorem 3(2), the reverse inequality fails drastically: choosing a sparse computable sequence $n_k$ with $n_{k+1} > 2 n_k$ hitting every basic arc $B_k$ gives $d^*(W_e) = 0$ while $K_e = E(\mathbb R)$ has $\mu(K_e) = 1$. |

# Optimal Transport, Fractal Dimension, and Convex Geometry of Manin $R$-Equivalence Orbits

Throughout this chapter we work with the fixed smooth projective variety $Y/\mathbb Q$, rational anchor $a \in Y(\mathbb Q)$, Manin $R$-equivalence class $U_K = [a]_{R, Y(K)}$, elliptic curve $E : y^2 = x^3 - 2$ with infinite-order point $P = (3, 5) \in E(\mathbb Q)$, closed embedding $i : E^2 \hookrightarrow Y$ over $\mathbb Q$ satisfying
$$i(x, y) \in U_K \quad\Longleftrightarrow\quad (x, y) = (mP, m^2 P) \text{ for some } m \in \mathbb Z,$$
and smooth proper incidence family $L \subset Y^N \times E^2$ over $E^2$ constructed in `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction, §1, §6, and Appendix).

Since the cubic $x^3 - 2$ has discriminant $-108 < 0$, it has a unique real root $\sqrt[3]{2}$, so $E(\mathbb R)$ is a compact connected one-dimensional real Lie group. Let $\omega_{\mathbb R} := \int_{\sqrt[3]{2}}^{\infty} \frac{dx}{\sqrt{x^3 - 2}} > 0$ be the real period of the invariant differential $\frac{dx}{2y}$, and let $\varphi : \mathbb T = \mathbb R/\mathbb Z \xrightarrow{\sim} E(\mathbb R)$ be the unique real-analytic Lie group isomorphism normalized by $\varphi(0) = O$ and $\varphi^*(\frac{dx}{2y}) = \omega_{\mathbb R}\,dt$. Let $\theta \in (0, 1)$ be the unique representative of $\varphi^{-1}(P) \in \mathbb T$, so $\theta = u(P)/\omega_{\mathbb R}$ where $u(P)$ is the real elliptic logarithm of $P$. Write $\Phi := i \circ (\varphi \times \varphi) : \mathbb T^2 \xrightarrow{\sim} M_2 := i(E^2(\mathbb R)) \subset Y(\mathbb R)$.

---

## Theorem 1: Unconditional Power-Saving $p$-Wasserstein Convergence ($1 \le p \le \infty$) of Empirical Manin $R$-Orbit Measures

### Statement

Equip $Y(\mathbb R)$ with any smooth Riemannian metric $g$ (for instance, the metric induced by any projective embedding $Y \subset \mathbb P^M$), and let $d$ denote the induced geodesic (or ambient Euclidean) metric on the compact $2$-torus $M_2 = i(E^2(\mathbb R)) \subset Y(\mathbb R)$. For each integer $N \ge 2$, let
$$\nu_N := \frac{1}{N} \sum_{m=1}^N \delta_{i(mP, m^2P)}$$
be the empirical probability measure of the first $N$ positive Manin $R$-orbit points on $M_2$, and let $\mu := i_* \mu_{E^2}$ be the pushforward of the normalized Haar probability measure on $E^2(\mathbb R)$.

Then there exist an effective Diophantine exponent $\tau \ge 1$ (depending only on $E$ and $P$) and constants $c_0 > 0$, $C_1, C_\infty > 0$ (depending only on $E, P, i, g$) such that for every $N \ge 2$:
1. (**$1$-Wasserstein rate**)
   $$W_1(\nu_N, \mu) \le C_1 \, N^{-\frac{1}{3\tau}} (\log N)^{1/3}.$$
2. (**$\infty$-Wasserstein / optimal-matching rate**)
   $$W_\infty(\nu_N, \mu) \le C_\infty \, N^{-\frac{1}{9\tau}} (\log N)^{1/2}.$$
3. (**All $1 \le p \le \infty$ and universal lower bound**) For every $1 \le p \le \infty$, there exists $C_p > 0$ such that
   $$c_0 \, N^{-1/2} \;\le\; W_p(\nu_N, \mu) \;\le\; C_p \, N^{-\delta_p} (\log N)^{c_p},$$
   where $\delta_p := \max\!\bigl(\frac{1}{3\tau p},\ \frac{1}{9\tau}\bigr)$ and $c_p := \frac{1}{3p}$ for $1 \le p < 3$ and $c_p := \frac{1}{2}$ for $3 \le p \le \infty$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix: the parabolic $R$-orbit $i(mP, m^2P) \in U_{\mathbb R} \cap i(E^2(\mathbb R))$ for $E : y^2 = x^3 - 2$, $P = (3,5)$).
- S. David and N. Hirata-Kohno, *Linear forms in elliptic logarithms*, J. Reine Angew. Math. **628** (2009), 37–89, Theorem 1.2 (optimal $\log B$ dependence for linear forms in elliptic logarithms).
- Standard Kantorovich–Rubinstein duality (Villani, *Optimal Transport*, Theorem 5.10), the Erdős–Turán–Koksma inequality (Kuipers–Niederreiter, *Uniform Distribution of Sequences*, Ch. 2, Theorem 2.5), and the Ford–Fulkerson max-flow min-cut theorem.

### Proof

Since $\Phi : \mathbb T^2 \xrightarrow{\sim} M_2$ is a real-analytic diffeomorphism of compact manifolds, it is bi-Lipschitz with respect to the flat toroidal metric $d_{\mathbb T^2}$ on $\mathbb T^2$ and $d$ on $M_2$: there exist $0 < \alpha_1 \le \alpha_2 < \infty$ such that $\alpha_1 d_{\mathbb T^2}(u,v) \le d(\Phi(u), \Phi(v)) \le \alpha_2 d_{\mathbb T^2}(u,v)$ for all $u, v \in \mathbb T^2$. Pushing couplings forward along $\Phi \times \Phi$ shows that $W_p(\nu_N, \mu)$ is comparable up to the factors $\alpha_1, \alpha_2$ to $W_p(\tilde\nu_N, \lambda_2)$ on $(\mathbb T^2, d_{\mathbb T^2})$, where $\lambda_2$ is Lebesgue measure on $\mathbb T^2$ and
$$\tilde\nu_N := \frac{1}{N} \sum_{m=1}^N \delta_{x_m}, \qquad x_m := (m\theta, m^2\theta) \bmod \mathbb Z^2.$$
It therefore suffices to prove all bounds for $(\tilde\nu_N, \lambda_2)$ on $(\mathbb T^2, d_{\mathbb T^2})$.

**Step 1: Finite Diophantine type of $\theta = u(P)/\omega_{\mathbb R}$.**
For every integer $q \ge 1$ and $p \in \mathbb Z$, the linear form $\Lambda = q u(P) - p \omega_{\mathbb R}$ in two elliptic logarithms on $E/\mathbb Q$ is nonzero because $P$ has infinite order. Without loss of generality $|p| \le q$ when computing $\|q\theta\| := \operatorname{dist}(q\theta, \mathbb Z)$. By David–Hirata-Kohno (2009, Theorem 1.2), there exist effective constants $c_1 > 0$ and $\tau \ge 1$ depending only on $E$ and $P$ such that
$$\|q\theta\| = \frac{|q u(P) - p \omega_{\mathbb R}|}{\omega_{\mathbb R}} \ge c_1 \, q^{-\tau} \qquad (\forall q \in \mathbb Z_{\ge 1}). \tag{1}$$

**Step 2: Weyl exponential sums.**
For $h = (h_1, h_2) \in \mathbb Z^2 \setminus \{(0,0)\}$, set $S_N(h) := \sum_{m=1}^N e(h_1 m\theta + h_2 m^2\theta)$, where $e(t) := e^{2\pi i t}$.

*Case A ($h_2 = 0$, $h_1 \ne 0$):* Summing the geometric progression and applying (1) gives
$$|S_N(h_1, 0)| \le \min\!\left(N,\ \frac{1}{2\|h_1\theta\|}\right) \le \frac{1}{2c_1} |h_1|^\tau. \tag{2}$$

*Case B ($h_2 \ne 0$):* By Weyl differencing,
$$|S_N(h)|^2 = \sum_{m, n = 1}^N e\bigl(h_1(m-n)\theta + h_2(m^2 - n^2)\theta\bigr) = N + \sum_{1 \le |r| \le N-1} e(h_1 r\theta + h_2 r^2\theta) \sum_{n \in I_r} e(2 h_2 r n\theta),$$
where $I_r = \{n \in \{1,\dots,N\} : 1 \le n+r \le N\}$ is a discrete interval of length $N - |r|$. Summing the inner geometric series yields
$$|S_N(h)|^2 \le N + 2 \sum_{r=1}^{N-1} \min\!\left(N,\ \frac{1}{2\|r q\theta\|}\right), \qquad q := 2|h_2| \ge 2. \tag{3}$$

To bound $T(N, q) := \sum_{r=1}^{N-1} \min(N, (2\|rq\theta\|)^{-1})$, assume first that $q \le \frac{1}{2} N^{1/\tau}$ and set $M := \lfloor N^{1/\tau} q^{-1} \rfloor$. Since $\tau \ge 1$, we have $\frac{1}{2} N^{1/\tau} q^{-1} \le M \le N^{1/\tau} \le N$. Partition $\{1, \dots, N-1\}$ into at most $\lceil (N-1)/M \rceil \le 2N/M$ consecutive blocks $B$ of length at most $M$. On any such block $B$, distinct elements $r_1, r_2 \in B$ satisfy $1 \le |r_1 - r_2| < M$, so by (1) the toroidal distance between $r_1 q\theta$ and $r_2 q\theta$ is
$$\|(r_1 - r_2)q\theta\| \ge c_1 (Mq)^{-\tau} =: \eta_M.$$
Consequently, each half-open arc $[j\eta_M, (j+1)\eta_M)$ and $[-(j+1)\eta_M, -j\eta_M)$ ($j \ge 0$) in $[-1/2, 1/2)$ contains at most one point of $\{rq\theta \bmod 1 : r \in B\}$. The two $j=0$ arcs contribute at most $2N$ to the block sum; the remaining at most $M$ points of $B$ lie in arcs with $j \ge 1$, contributing at most $2 \sum_{j=1}^M (2 j \eta_M)^{-1} \le \eta_M^{-1}(1 + \log M)$. Summing over all blocks gives
$$T(N, q) \le \frac{2N}{M} \left(2N + \frac{1 + \log M}{c_1} (Mq)^\tau\right) = \frac{4N^2}{M} + \frac{2}{c_1} N q^\tau M^{\tau - 1}(1 + \log M).$$
Using $\frac{1}{2} N^{1/\tau} q^{-1} \le M \le N^{1/\tau} q^{-1}$ and $M \le N$, we obtain
$$T(N, q) \le \left(8 + \frac{2}{c_1}\right) N^{2 - 1/\tau} q (1 + \log N).$$
Substituting into (3) and taking square roots yields a constant $C_2 > 0$ depending only on $c_1$ such that
$$|S_N(h)| \le C_2 \, N^{1 - \frac{1}{2\tau}} |h_2|^{1/2} (\log(2N))^{1/2}. \tag{4}$$
If $q = 2|h_2| > \frac{1}{2} N^{1/\tau}$, then $N^{1 - \frac{1}{2\tau}} |h_2|^{1/2} > \frac{1}{2} N \ge \frac{1}{2} |S_N(h)|$, so (4) holds unconditionally for every $h \in \mathbb Z^2$ with $h_2 \ne 0$ and every $N \ge 2$ (increasing $C_2$ to $\ge 2$ if necessary).

**Step 3: Proof of (1) ($W_1$ bound via Kantorovich–Rubinstein duality and Fourier smoothing).**
Fix a nonnegative $C^\infty$ radially symmetric bump function $\phi \in C_c^\infty(\mathbb R^2)$ supported in the open ball $B(0, 1)$ with $\int_{\mathbb R^2} \phi = 1$. For $\varepsilon \in (0, 1/4)$, let $\phi_\varepsilon(x) := \varepsilon^{-2} \phi(x/\varepsilon)$ periodized to $\mathbb T^2$. Integration by parts shows that for $r := \lceil \tau \rceil + 3$, there is a constant $A_r > 0$ independent of $\varepsilon$ such that
$$|\widehat{\phi_\varepsilon}(h)| \le A_r (1 + \varepsilon |h|)^{-r} \qquad (\forall h \in \mathbb Z^2). \tag{5}$$
Let $f : \mathbb T^2 \to \mathbb R$ be any $1$-Lipschitz function with $\int_{\mathbb T^2} f \, d\lambda_2 = 0$. Since $\phi_\varepsilon \ge 0$, $\int \phi_\varepsilon = 1$, and $\operatorname{supp} \phi_\varepsilon \subset B(0, \varepsilon)$, we have $\|f - f * \phi_\varepsilon\|_\infty \le \varepsilon$. Moreover, by Rademacher's theorem $\|\nabla f\|_\infty \le 1$, so Parseval's identity gives $\sum_{h \ne 0} 4\pi^2 |h|^2 |\widehat{f}(h)|^2 = \|\nabla f\|_{L^2(\mathbb T^2)}^2 \le 1$. Applying Cauchy–Schwarz to the absolutely convergent Fourier series of $f * \phi_\varepsilon$:
$$\begin{aligned}
\left|\int_{\mathbb T^2} f \, d(\tilde\nu_N - \lambda_2)\right|
&\le 2\varepsilon + \left|\int_{\mathbb T^2} (f * \phi_\varepsilon) \, d(\tilde\nu_N - \lambda_2)\right| \\
&= 2\varepsilon + \left|\sum_{h \ne 0} \widehat{f}(h) \widehat{\phi_\varepsilon}(h) \frac{S_N(h)}{N}\right| \\
&\le 2\varepsilon + \frac{1}{2\pi} \left(\sum_{h \ne 0} \frac{|\widehat{\phi_\varepsilon}(h)|^2}{|h|^2} \frac{|S_N(h)|^2}{N^2}\right)^{1/2}.
\end{aligned}$$
Split the sum into $h_2 = 0$ and $h_2 \ne 0$:
- For $h_2 = 0$, $h_1 \ne 0$: by (2) and (5), since $2r > 2\tau - 1$,
  $$\sum_{h_1 \ne 0} \frac{|\widehat{\phi_\varepsilon}(h_1, 0)|^2}{h_1^2} \frac{|S_N(h_1, 0)|^2}{N^2} \le \frac{A_r^2}{4 c_1^2 N^2} \sum_{h_1 \ne 0} (1 + \varepsilon |h_1|)^{-2r} |h_1|^{2\tau - 2} \ll_{\tau} N^{-2} \varepsilon^{1 - 2\tau}.$$
- For $h_2 \ne 0$: by (4) and (5), using $\sum_{h_1 \in \mathbb Z} \frac{|h_2|}{h_1^2 + h_2^2} \le \pi + 1$ for every $h_2 \ne 0$ and $|\widehat{\phi_\varepsilon}(h_1, h_2)| \le A_r (1 + \varepsilon |h_2|)^{-r}$,
  $$\begin{aligned}
  \sum_{h_2 \ne 0} \sum_{h_1 \in \mathbb Z} \frac{|\widehat{\phi_\varepsilon}(h)|^2}{h_1^2 + h_2^2} \frac{|S_N(h)|^2}{N^2}
  &\le C_2^2 A_r^2 N^{-\frac{1}{\tau}} \log(2N) \sum_{h_2 \ne 0} (1 + \varepsilon |h_2|)^{-2r} \sum_{h_1 \in \mathbb Z} \frac{|h_2|}{h_1^2 + h_2^2} \\
  &\ll_{\tau} N^{-\frac{1}{\tau}} \log(2N) \cdot \varepsilon^{-1}.
  \end{aligned}$$
Taking square roots and taking the supremum over all $1$-Lipschitz $f$ (Kantorovich–Rubinstein duality) gives
$$W_1(\tilde\nu_N, \lambda_2) \ll_{\tau} \varepsilon + N^{-1} \varepsilon^{\frac{1}{2} - \tau} + \varepsilon^{-1/2} N^{-\frac{1}{2\tau}} (\log(2N))^{1/2}.$$
Setting $\varepsilon := \frac{1}{8} N^{-\frac{1}{3\tau}} (\log(2N))^{1/3}$ (valid for all $N \ge 2$ after absorbing small $N$ into the implied constant), the first and third terms both equal $O(N^{-\frac{1}{3\tau}}(\log(2N))^{1/3})$, while the second term is $O(N^{-\frac{2}{3} - \frac{1}{6\tau}}) = O(N^{-\frac{1}{3\tau}})$ since $\tau \ge 1$. This proves (1).

**Step 4: Star discrepancy $D_N^*$ on $\mathbb T^2$.**
By the two-dimensional Erdős–Turán–Koksma inequality, for every integer $H \ge 1$,
$$D_N^* := \sup_{0 \le a_1, a_2 \le 1} \bigl|\tilde\nu_N([0, a_1) \times [0, a_2)) - a_1 a_2\bigr| \le C_{\mathrm{ETK}} \left(\frac{1}{H} + \sum_{0 < \|h\|_\infty \le H} \frac{1}{r(h)} \frac{|S_N(h)|}{N}\right),$$
where $r(h) = \max(1, |h_1|) \max(1, |h_2|)$. Using (2) for $h_2 = 0$ and (4) for $h_2 \ne 0$:
$$\sum_{1 \le |h_1| \le H} \frac{|S_N(h_1, 0)|}{|h_1| N} \ll_{\tau} \frac{H^\tau}{N},$$
$$\sum_{|h_1| \le H} \frac{1}{\max(1, |h_1|)} \sum_{1 \le |h_2| \le H} \frac{|S_N(h)|}{|h_2| N} \ll_{\tau} (\log(2H)) \, N^{-\frac{1}{2\tau}} (\log(2N))^{1/2} \sum_{h_2 = 1}^H h_2^{-1/2} \ll_{\tau} H^{1/2} N^{-\frac{1}{2\tau}} (\log(2N))^{3/2}.$$
Choosing $H := \lfloor N^{\frac{1}{3\tau}} \rfloor \ge 1$ balances $1/H$ with $H^{1/2} N^{-\frac{1}{2\tau}}$ while $H^\tau / N \le N^{-2/3} \le N^{-\frac{1}{3\tau}}$, giving
$$D_N^* \le C_3 \, N^{-\frac{1}{3\tau}} (\log(2N))^{3/2}. \tag{6}$$

**Step 5: Discrete isoperimetric expansion and proof of (2) ($W_\infty$ bound).**
We first establish an elementary vertex-expansion lemma on the discrete $2$-torus $G_M := (\mathbb Z/M\mathbb Z)^2$ ($M \ge 2$) equipped with the $\ell_\infty$ neighborhood $B_1(A) := A + \{-1, 0, 1\}^2$.

*Lemma.* For every $A \subset G_M$ with $|A| \le \frac{3}{4} M^2$, we have $|B_1(A) \setminus A| \ge \frac{|A|}{6M}$.

*Proof of Lemma.* If $A = \varnothing$ the bound is trivial. Let $F, P, E$ be the numbers of rows $i \in \mathbb Z/M\mathbb Z$ whose slice $A_i = \{j : (i,j) \in A\}$ has size $M$ (full), $1 \le |A_i| \le M-1$ (partial), or $0$ (empty). Each partial row is a nonempty proper subset of the cycle $\mathbb Z/M\mathbb Z$, hence has at least one horizontal neighbor in $B_1(A) \setminus A$; thus $|B_1(A) \setminus A| \ge P$. If $P \ge \frac{|A|}{6M}$ we are done. Otherwise $P < \frac{|A|}{6M}$, so $F M \ge |A| - P(M-1) > \frac{5}{6}|A| > 0$, whence $F \ge 1$. On the other hand, $F \le \frac{|A|}{M} \le \frac{3}{4} M$ and $P < \frac{3M}{24} = \frac{M}{8}$, so $E = M - F - P > \frac{M}{8} > 0$, whence $E \ge 1$. Because there is at least one full row ($F \ge 1$) and at least one empty row ($E \ge 1$), every one of the $M$ columns of $A$ is partial, and each column contributes at least one vertical neighbor to $B_1(A) \setminus A$. Hence $|B_1(A) \setminus A| \ge M \ge \frac{|A|}{M} \ge \frac{|A|}{6M}$. $\square$

Now assume $D_N^* \le \frac{1}{512}$ (for the finitely many $N$ with $D_N^* > \frac{1}{512}$, the trivial bound $W_\infty(\tilde\nu_N, \lambda_2) \le \frac{\sqrt{2}}{2}$ is absorbed into $C_\infty$). Set $M := \lfloor (64 D_N^*)^{-1/3} \rfloor \ge 2$, and partition $\mathbb T^2$ into the $M^2$ axis-aligned squares $Q_v = [\frac{v_1}{M}, \frac{v_1+1}{M}) \times [\frac{v_2}{M}, \frac{v_2+1}{M})$ indexed by $v = (v_1, v_2) \in G_M$. Define discrete probability distributions $p(v) := \tilde\nu_N(Q_v)$ and $q(v) := \lambda_2(Q_v) = M^{-2}$. Since each square is a Boolean combination of four anchored rectangles $[0, a_1) \times [0, a_2)$, we have
$$|p(v) - M^{-2}| \le 4 D_N^* = \delta M^{-2}, \qquad \delta := 4 M^2 D_N^*. \tag{7}$$
By our choice of $M$, $\delta \le 4 (64 D_N^*)^{-2/3} D_N^* = \frac{1}{4} (D_N^*)^{1/3} \le \frac{1}{32} < \frac{1}{4}$. Set $R := \lceil 8 \delta M \rceil \ge 1$, and write $B_R(S) := \{u \in G_M : d_\infty(u, S) \le R\}$.

We claim that for every $S \subset G_M$,
$$\sum_{v \in S} p(v) \le \frac{|B_R(S)|}{M^2}. \tag{8}$$
First note that for any $A \subset G_M$ with $|A| \le M^2/2$, iterating the Lemma $R$ times shows that either $|B_R(A)| > \frac{3}{4} M^2$ or $|B_R(A)| \ge (1 + \frac{1}{6M})^R |A| \ge (1 + \frac{R}{6M}) |A| \ge (1 + \frac{4}{3}\delta)|A|$. Since $\delta < \frac{1}{4}$, we have $(1 + \frac{\delta}{1-\delta})|A| \le (1 + \frac{4}{3}\delta)|A| \le \frac{2}{3} M^2 < \frac{3}{4} M^2$, so in both cases
$$|B_R(A)| \ge \left(1 + \frac{\delta}{1-\delta}\right) |A| \ge (1 + \delta)|A| \qquad (\forall A \subset G_M \text{ with } |A| \le M^2/2). \tag{9}$$
Now verify (8) for any $S \subset G_M$:
- If $|S| \le M^2/2$, then by (7) and (9), $\sum_{v \in S} p(v) \le (1 + \delta) \frac{|S|}{M^2} \le \frac{|B_R(S)|}{M^2}$.
- If $|S| > M^2/2$, set $T := G_M \setminus B_R(S)$. Then $|T| < M^2/2$ and $B_R(T) \cap S = \varnothing$. By (7) and (9) applied to $A = T$,
  $$\sum_{v \in S} p(v) \le 1 - \sum_{v \in B_R(T)} p(v) \le 1 - (1 - \delta) \frac{|B_R(T)|}{M^2} \le 1 - \frac{|T|}{M^2} = \frac{|B_R(S)|}{M^2}.$$

By the max-flow min-cut theorem on the bipartite network $(G_M, G_M)$ with source capacities $p(u)$, sink capacities $q(v) = M^{-2}$, and infinite-capacity edges $\{(u, v) : d_\infty(u, v) \le R\}$, inequality (8) implies that the maximum flow equals $1$. The flow weights $\gamma(u, v) \ge 0$ define a coupling of $p$ and $q$ supported on $\{d_\infty(u, v) \le R\}$. Lift $\gamma$ to a coupling $\pi \in \Pi(\tilde\nu_N, \lambda_2)$ on $\mathbb T^2 \times \mathbb T^2$ by setting
$$\pi := \sum_{\substack{u, v \in G_M \\ p(u) > 0}} \gamma(u, v) \left(\frac{\tilde\nu_N|_{Q_u}}{p(u)} \otimes \frac{\lambda_2|_{Q_v}}{M^{-2}}\right).$$
Every $(x, y) \in \operatorname{supp}(\pi)$ lies in $Q_u \times Q_v$ with $d_\infty(u, v) \le R$, so $d_{\mathbb T^2}(x, y) \le \frac{\sqrt{2}(R + 1)}{M}$. Therefore
$$W_\infty(\tilde\nu_N, \lambda_2) \le \frac{\sqrt{2}(8\delta M + 2)}{M} = \sqrt{2}\left(32 M^2 D_N^* + \frac{2}{M}\right) \ll (D_N^*)^{1/3}.$$
Substituting (6) yields $W_\infty(\tilde\nu_N, \lambda_2) \ll_{\tau} N^{-\frac{1}{9\tau}} (\log(2N))^{1/2}$, proving (2).

**Step 6: Proof of (3) (All $1 \le p \le \infty$ and lower bound).**
For any $1 \le p < \infty$, evaluating the $L^p$ transport cost on an optimal $W_1$-coupling gives $W_p(\nu_N, \mu) \le \operatorname{diam}(M_2)^{1 - 1/p} W_1(\nu_N, \mu)^{1/p}$, while evaluating it on an optimal $W_\infty$-coupling gives $W_p(\nu_N, \mu) \le W_\infty(\nu_N, \mu)$. Taking the minimum of these two bounds and applying (1) and (2) yields the stated upper bound for all $1 \le p \le \infty$.

For the lower bound, since $\lambda_2$ is Lebesgue measure on $\mathbb T^2$, any ball of radius $r$ in $\mathbb T^2$ has $\lambda_2$-measure at most $\pi r^2$. Taking $r_0 := (2\pi N)^{-1/2}$, the union $U := \bigcup_{m=1}^N B(x_m, r_0)$ has $\lambda_2(U) \le N \cdot \pi r_0^2 = \frac{1}{2}$. For any coupling $\pi \in \Pi(\tilde\nu_N, \lambda_2)$, every point $(x, y) \in \operatorname{supp}(\pi)$ with $y \notin U$ satisfies $d_{\mathbb T^2}(x, y) \ge r_0$. Hence for every $1 \le p < \infty$,
$$W_p(\tilde\nu_N, \lambda_2) \ge \left(\int_{\mathbb T^2 \times (\mathbb T^2 \setminus U)} r_0^p \, d\pi\right)^{1/p} = \lambda_2(\mathbb T^2 \setminus U)^{1/p} r_0 \ge 2^{-1/p} (2\pi N)^{-1/2} \ge (8\pi N)^{-1/2},$$
and letting $p \to \infty$ gives the same lower bound for $W_\infty$. $\square$

### Why New

`EightManinClassTheorems/EightManinClassTheorems.md` uses the parabolic $R$-equivalence orbit $i(mP, m^2P) \in U_{\mathbb R} \cap i(E^2(\mathbb R))$ solely for logical definability and density. Theorem 1 upgrades that qualitative density into unconditional, quantitative optimal-transport convergence across the entire Wasserstein scale $1 \le p \le \infty$—including the delicate $W_\infty$ optimal-matching metric—by fusing elliptic-logarithm transcendence (David–Hirata-Kohno), Weyl differencing, Fourier–Sobolev duality, and a self-contained discrete isoperimetric flow argument on $(\mathbb Z/M\mathbb Z)^2$.

### Weakest Step

The effective Diophantine exponent $\tau \ge 1$ imported from David–Hirata-Kohno (2009) is very large compared to the conjectured optimal value $1 + \varepsilon$, so the exponents $\frac{1}{3\tau}$ and $\frac{1}{9\tau}$ are far from the $N^{-1/2}$ lower bound. In addition, the discrete isoperimetric step yields $W_\infty \ll (D_N^*)^{1/3}$ rather than $(D_N^*)^{1/2}$; improving the $W_\infty$ exponent to $(D_N^*)^{1/2}$ would require multiscale matching (e.g. Leighton–Shor / Ajtai–Komlós–Tusnády) rather than a single-scale grid.

---

## Theorem 2: Exact Fractal-Dimension Spectrum and $\Sigma^0_3$-Completeness of Positive Minkowski Dimension for Real Manin Incidence Closures

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of `EightManinClassTheorems/EightManinClassTheorems.md` §1, realizing a standard effective enumeration $(W_e)_{e \in \mathbb N}$ of all c.e. subsets of $\mathbb N$. For each $e \in \mathbb N$, define the real incidence locus and its closure in the compact metric space $(E(\mathbb R), d_{E(\mathbb R)})$ (equipped with the bi-Lipschitz pushforward metric from $\mathbb T$ via $\varphi$):
$$S_e := \bigl\{s \in E(\mathbb R) : L_{eP, s}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \ne \varnothing\bigr\} = \{nP : n \in W_e\}, \qquad K_e := \overline{S_e} \subset E(\mathbb R).$$
Let $\dim_H$, $\underline{\dim}_B$, and $\overline{\dim}_B$ denote Hausdorff, lower box-counting (Minkowski), and upper box-counting dimension, with the convention $\dim_H(\varnothing) = \underline{\dim}_B(\varnothing) = \overline{\dim}_B(\varnothing) = 0$.

1. (**Realizability of every computable dimension**) For every computable real number $\alpha \in [0, 1]$, there exists an index $e \in \mathbb N$ (computably obtained from a Cauchy name for $\alpha$) such that
   $$\dim_H(K_e) = \underline{\dim}_B(K_e) = \overline{\dim}_B(K_e) = \alpha.$$
2. (**Exact arithmetical complexity of positive Minkowski dimension**) Both decision sets
   $$\overline{\mathcal D}_+ := \bigl\{e \in \mathbb N : \overline{\dim}_B(K_e) > 0\bigr\} \qquad\text{and}\qquad \underline{\mathcal D}_+ := \bigl\{e \in \mathbb N : \underline{\dim}_B(K_e) > 0\bigr\}$$
   are $\Sigma^0_3$-complete under computable many-one reductions.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` §1 and §6 (the smooth proper incidence family $L \subset Y^N \times E^2$, exact fibrewise readout $S_e = \{nP : n \in W_e\}$, and $\Sigma^1_1$-completeness of uncountability of the closure).
- K. Falconer, *Fractal Geometry: Mathematical Foundations and Applications*, 3rd ed., Theorem 9.3 (exact Hausdorff and box-counting dimension of self-similar sets satisfying the Open Set Condition).
- R. I. Soare, *Recursively Enumerable Sets and Degrees*, Ch. IV, Theorem 3.2 ($\Sigma^0_3$-completeness of $\mathrm{Cof} = \{i \in \mathbb N : W_i \text{ is cofinite}\}$).

### Proof

Because $\varphi : \mathbb T \xrightarrow{\sim} E(\mathbb R)$ is a real-analytic diffeomorphism, it is bi-Lipschitz and preserves $\dim_H$, $\underline{\dim}_B$, and $\overline{\dim}_B$. Set $\widetilde S_e := \varphi^{-1}(S_e) = \{n\theta \bmod 1 : n \in W_e\}$ and $\widetilde K_e := \varphi^{-1}(K_e) = \overline{\widetilde S_e} \subset \mathbb T$. Note that $\theta = u(P)/\omega_{\mathbb R}$ is a **computable** real number: the improper integrals
$$\omega_{\mathbb R} = \int_{\sqrt[3]{2}}^{\infty} \frac{dx}{\sqrt{x^3 - 2}} = 2 \int_0^\infty \frac{dt}{\sqrt{t^4 + 3\cdot 2^{1/3} t^2 + 3\cdot 2^{2/3}}}, \qquad u(P) = \int_3^{\infty} \frac{dx}{2\sqrt{x^3 - 2}}$$
have computable smooth integrands with explicit $O(t^{-2})$ and $O(x^{-3/2})$ tail bounds, so both integrals (and their ratio $\theta$) can be approximated to any prescribed rational accuracy $2^{-j}$. Consequently, for any computable real $z \in \mathbb T$ and computable $\varepsilon > 0$, the strict inequality $d_{\mathbb T}(n\theta, z) < \varepsilon$ is semidecidable ($\Sigma^0_1$), and since $\theta$ is irrational, $\{n\theta \bmod 1 : n \ge 1\}$ is dense in $\mathbb T$, so searching for $n \ge 1$ with $d_{\mathbb T}(n\theta, z) < \varepsilon$ always terminates effectively.

**Proof of (1).**
For $\alpha = 0$, take $W_e = \{0\}$ (so $K_e = \{O\}$). For $\alpha = 1$, take $W_e = \mathbb N$ (so $K_e = E(\mathbb R)$). Now let $\alpha \in (0, 1)$ be computable, and put $\lambda := 2^{-1/\alpha} \in (0, 1/2)$, which is also computable. Consider the iterated function system on $[0, 1/2] \subset \mathbb T$ given by
$$f_0(t) = \lambda t, \qquad f_1(t) = \lambda t + \frac{1}{2}(1 - \lambda).$$
Since $\lambda < 1/2$, the images $f_0([0, 1/2]) = [0, \lambda/2]$ and $f_1([0, 1/2]) = [\frac{1}{2}(1 - \lambda), \frac{1}{2}]$ are disjoint closed subintervals of $[0, 1/2]$, so the Strong Separation Condition holds. Its unique compact attractor $C_\lambda \subset [0, 1/2]$ therefore satisfies $\dim_H(C_\lambda) = \underline{\dim}_B(C_\lambda) = \overline{\dim}_B(C_\lambda) = \frac{\log 2}{\log(1/\lambda)} = \alpha$ (Falconer, Theorem 9.3).

For each $k \ge 1$ and $w = (w_1, \dots, w_k) \in \{0, 1\}^k$, let $I_{k, w} := f_{w_1} \circ \cdots \circ f_{w_k}([0, 1/2])$ be the level-$k$ Cantor interval of length $\frac{1}{2}\lambda^k$, and let $z_{k, w} \in C_\lambda$ be its left endpoint (computable uniformly in $k, w$). Define a c.e. set $W_e$ effectively as follows: at stage $k \ge 1$, for each $w \in \{0, 1\}^k$, search for the least $n_{k, w} \ge 1$ satisfying
$$d_{\mathbb T}(n_{k, w}\theta, z_{k, w}) < \frac{1}{2}\lambda^k$$
and enumerate $n_{k, w}$ into $W_e$. Since $\{z_{k, w} : k \ge 1, w \in \{0, 1\}^k\}$ is dense in $C_\lambda$ and $\frac{1}{2}\lambda^k \to 0$, every point of $C_\lambda$ is a limit point of $\widetilde S_e$; conversely, any accumulation point of $\widetilde S_e$ is a limit of samples from stages $k \to \infty$, hence lies in $C_\lambda$. Thus $\widetilde K_e = C_\lambda \cup \widetilde S_e$.

For the lower bound, $C_\lambda \subset \widetilde K_e$ implies $\alpha = \dim_H(C_\lambda) \le \dim_H(\widetilde K_e) \le \underline{\dim}_B(\widetilde K_e) \le \overline{\dim}_B(\widetilde K_e)$. For the upper bound on $\overline{\dim}_B(\widetilde K_e)$, let $r \in (0, \frac{1}{2}\lambda)$ and choose the unique integer $m \ge 1$ such that $\frac{1}{2}\lambda^{m+1} \le r < \frac{1}{2}\lambda^m$.
- Every point of $C_\lambda$, as well as every sample $n_{k, w}\theta \bmod 1$ with $k \ge m$, lies within $\frac{1}{2}\lambda^m$ of $C_\lambda$, hence inside the $\frac{1}{2}\lambda^m$-neighborhood of the $2^m$ level-$m$ intervals $I_{m, w}$. Each such neighborhood has length $\frac{3}{2}\lambda^m \le 3\lambda^{-1} r$, so it is covered by at most $\lceil 3\lambda^{-1} \rceil$ closed intervals of length $r$.
- There are at most $\sum_{k=1}^{m-1} 2^k < 2^m$ samples from stages $k < m$, each covered by one interval of length $r$.

Hence the minimum number $N(\widetilde K_e, r)$ of closed arcs of length $r$ covering $\widetilde K_e$ satisfies
$$N(\widetilde K_e, r) \le \bigl(\lceil 3\lambda^{-1} \rceil + 1\bigr) 2^m \ll_\lambda r^{-\frac{\log 2}{\log(1/\lambda)}} = r^{-\alpha},$$
which gives $\overline{\dim}_B(\widetilde K_e) \le \alpha$. Thus $\dim_H(K_e) = \underline{\dim}_B(K_e) = \overline{\dim}_B(K_e) = \alpha$.

**Proof of (2): $\Sigma^0_3$ upper bounds.**
For each integer $k \ge 1$ and $j \in \{0, \dots, 2^k - 1\}$, let $U_{k, j} := ((j - \frac{1}{2})2^{-k},\ (j + \frac{3}{2})2^{-k}) \subset \mathbb T$ (taken modulo $1$) be the open arc of length $2 \cdot 2^{-k}$, and set
$$M_k(K_e) := \#\bigl\{j \in \{0, \dots, 2^k - 1\} : \widetilde K_e \cap U_{k, j} \ne \varnothing\bigr\}.$$
Because each $U_{k, j}$ is **open** in $\mathbb T$ and $\widetilde K_e = \overline{\widetilde S_e}$, we have the exact equivalence
$$\widetilde K_e \cap U_{k, j} \ne \varnothing \iff \widetilde S_e \cap U_{k, j} \ne \varnothing \iff \exists n \in W_e \text{ with } (n\theta \bmod 1) \in U_{k, j}.$$
Since $\theta$ is computable and $U_{k, j}$ has rational endpoints, $(n\theta \bmod 1) \in U_{k, j}$ is uniformly $\Sigma^0_1$. Therefore, for all $e, k, m \in \mathbb N$, the predicate
$$P(e, k, m) :\Longleftrightarrow M_k(K_e) \ge m \iff \exists \text{ distinct } j_1, \dots, j_m < 2^k\ \exists n_1, \dots, n_m \in W_e\ \bigwedge_{t=1}^m \bigl((n_t\theta \bmod 1) \in U_{k, j_t}\bigr)$$
is uniformly $\Sigma^0_1$.

Next, for any nonempty compact $A \subset \mathbb T$, the open arcs $U_{k, j}$ meeting $A$ cover $A$ by $M_k(A)$ arcs of length $2^{1-k}$, so $N(A, 2^{1-k}) \le M_k(A)$; conversely, every closed arc of length $2^{-k}$ meets at most $4$ of the arcs $U_{k, j}$, so $M_k(A) \le 4 N(A, 2^{-k})$. Thus for every nonempty $K_e$,
$$\overline{\dim}_B(K_e) = \limsup_{k \to \infty} \frac{\log_2 M_k(K_e)}{k}, \qquad \underline{\dim}_B(K_e) = \liminf_{k \to \infty} \frac{\log_2 M_k(K_e)}{k},$$
while for $K_e = \varnothing$ we have $M_k(\varnothing) = 0$ for all $k$. Consequently:
$$e \in \overline{\mathcal D}_+ \iff \exists r \in \mathbb Z_{\ge 1}\ \forall K_0 \in \mathbb Z_{\ge 1}\ \exists k \ge K_0\ P\bigl(e, k, \lceil 2^{k/r} \rceil\bigr),$$
$$e \in \underline{\mathcal D}_+ \iff \exists r \in \mathbb Z_{\ge 1}\ \exists K_0 \in \mathbb Z_{\ge 1}\ \forall k \ge K_0\ P\bigl(e, k, \lceil 2^{k/r} \rceil\bigr).$$
In the first formula, the existential block $\exists k \ge K_0$ merges with the $\Sigma^0_1$ predicate $P$, giving a $\Sigma^0_3$ definition of $\overline{\mathcal D}_+$. In the second formula, $\exists r, K_0\ \forall k \ge K_0$ precedes the $\Sigma^0_1$ predicate $P$, giving a $\Sigma^0_3$ definition of $\underline{\mathcal D}_+$.

**Proof of (2): $\Sigma^0_3$-hardness.**
We give a single computable many-one reduction $f : \mathbb N \to \mathbb N$ from the $\Sigma^0_3$-complete set $\mathrm{Cof} = \{i \in \mathbb N : W_i \text{ is cofinite}\}$ to both $\overline{\mathcal D}_+$ and $\underline{\mathcal D}_+$ simultaneously.

For each integer $m \ge 1$, consider the interval $J_m := [2^{-m-1}, 2^{-m}] \subset (0, 1/2] \subset \mathbb T$ of length $L_m := 2^{-m-1}$. Inside $J_m$, let $C_m \subset J_m$ be the self-similar Cantor set defined by the two contractions of ratio $\lambda_m := 2^{-(m+1)} \le \frac{1}{4}$ mapping $J_m$ onto its left and right subintervals of length $\lambda_m L_m$:
$$g_{m, 0}(t) = 2^{-m-1} + \lambda_m(t - 2^{-m-1}), \qquad g_{m, 1}(t) = 2^{-m} - \lambda_m(2^{-m} - t).$$
For every $m \ge 1$, $\lambda_m \le 1/4 < 1/2$ so the Strong Separation Condition holds, and $\dim_H(C_m) = \dim_B(C_m) = \frac{\log 2}{\log(2^{m+1})} = \frac{1}{m+1}$. For each $k \ge 1$ and $w \in \{0, 1\}^k$, let $z_{m, k, w} \in C_m$ be the left endpoint of the level-$k$ interval of $C_m$ (which has length $L_m \lambda_m^k = 2^{-m-1-(m+1)k}$).

Given $i \in \mathbb N$, define the c.e. set $W_{f(i)}$ (with $f$ total computable by the s-m-n theorem) by the following effective enumeration: monitor all pairs $(m, k) \in \mathbb Z_{\ge 1}^2$ in parallel; whenever $\{m, m+1, \dots, m+k-1\} \subseteq W_i$ is verified, for each $w \in \{0, 1\}^k$ search for the least $n_{m, k, w} \ge 1$ such that
$$d_{\mathbb T}(n_{m, k, w}\theta, z_{m, k, w}) < \varepsilon_{m, k} := \frac{1}{2} L_m \lambda_m^k = 2^{-m-2-(m+1)k}$$
and enumerate $n_{m, k, w}$ into $W_{f(i)}$.

*Case 1 ($i \in \mathrm{Cof}$):* There exists $m_0 \ge 1$ such that $\{m_0, m_0 + 1, \dots\} \subseteq W_i$. Then for $m = m_0$, every stage $k \ge 1$ is executed, so $\widetilde K_{f(i)} \supseteq C_{m_0}$. Hence
$$\overline{\dim}_B(K_{f(i)}) \ge \underline{\dim}_B(K_{f(i)}) \ge \dim_H(K_{f(i)}) \ge \dim_H(C_{m_0}) = \frac{1}{m_0 + 1} > 0,$$
so $f(i) \in \underline{\mathcal D}_+ \subseteq \overline{\mathcal D}_+$.

*Case 2 ($i \notin \mathrm{Cof}$):* For every $m \ge 1$, there exists $b_m \ge m$ with $b_m \notin W_i$, so only finitely many stages $1 \le k \le b_m - m$ are ever executed for $m$. Fix any integer $M_0 \ge 1$, and let $r \in (0, 1/4)$. Partition the enumerated points of $\widetilde S_{f(i)}$ into three parts:
1. *Indices $1 \le m \le M_0$:* Since each such $m$ executes only finitely many stages, these contribute a finite total number $C(M_0)$ of points, covered by at most $C(M_0)$ closed arcs of length $r$.
2. *Indices $m > M_0$ with $2^{-m} \le r$:* Every point enumerated for such an $m$ lies in $[2^{-m-1} - 2^{-m-2}, 2^{-m} + 2^{-m-2}] \subset [0, 2r]$, so all such points (and their limit point $0$) are covered by at most $3$ closed arcs of length $r$.
3. *Indices $m$ with $M_0 < m < \log_2(1/r)$:* If $r \ge L_m = 2^{-m-1}$, all points for $m$ lie in an interval of length $L_m + 2^{-m-1} = 2^{-m} \le 2r$, covered by at most $3$ arcs of length $r$. If $r < L_m$, let $k^* \ge 0$ be the unique integer with $L_m \lambda_m^{k^*+1} \le r < L_m \lambda_m^{k^*}$. Then $r < 2^{-m-1-(m+1)k^*} < 2^{-(m+1)k^*}$, so $2^{k^*} < r^{-\frac{1}{m+1}} \le r^{-\frac{1}{M_0+2}}$.
   - Stages $1 \le k \le k^*$ contribute at most $\sum_{k=1}^{k^*} 2^k < 2^{k^*+1} < 2 r^{-\frac{1}{M_0+2}}$ points, covered by at most $2 r^{-\frac{1}{M_0+2}}$ arcs of length $r$.
   - Stages $k \ge k^* + 1$ contribute points within $\varepsilon_{m, k} \le \frac{1}{2} L_m \lambda_m^{k^*+1} \le \frac{1}{2} r$ of $C_m$; since $C_m$ is covered by its $2^{k^*+1}$ level-$(k^*+1)$ intervals of length $\le r$, their $\frac{1}{2}r$-neighborhoods have length $\le 2r$ and are covered by at most $2 \cdot 2^{k^*+1} < 4 r^{-\frac{1}{M_0+2}}$ arcs of length $r$.

Since $\widetilde K_{f(i)}$ is covered by the union of these closed arcs (a finite union of closed arcs is closed and contains $\widetilde S_{f(i)}$), summing over the at most $\log_2(1/r)$ indices in (3) yields
$$N(\widetilde K_{f(i)}, r) \le C(M_0) + 3 + \log_2(1/r) \cdot \left(3 + 6 r^{-\frac{1}{M_0+2}}\right).$$
Therefore $\overline{\dim}_B(K_{f(i)}) \le \frac{1}{M_0 + 2}$. Since $M_0 \ge 1$ was arbitrary, $\underline{\dim}_B(K_{f(i)}) = \overline{\dim}_B(K_{f(i)}) = 0$, so $f(i) \notin \overline{\mathcal D}_+$ and $f(i) \notin \underline{\mathcal D}_+$. This completes the $\Sigma^0_3$-completeness proof. $\square$

### Why New

`EightManinClassTheorems/EightManinClassTheorems.md` §6 proved that uncountability of the real incidence closure $K_e$ is $\Sigma^1_1$-complete (analytical, non-arithmetical). Theorem 2 establishes a sharp complexity drop for geometric measure theory on the exact same algebraic family: positivity of both upper and lower Minkowski dimension is $\Sigma^0_3$-complete—strictly arithmetical—while every computable fractal dimension $\alpha \in [0, 1]$ is realized cleanly with $\dim_H = \underline{\dim}_B = \overline{\dim}_B = \alpha$.

### Weakest Step

Part (1) is stated for computable $\alpha \in [0, 1]$ rather than characterizing the full set of realizable Hausdorff/Minkowski dimensions of c.e. closures (e.g., left-c.e. reals for $\dim_H$). Moreover, Part (2) classifies positive Minkowski dimension ($\Sigma^0_3$-complete) and leaves the exact complexity of $\{e : \dim_H(K_e) > 0\}$ (expected to be $\Sigma^1_1$-complete by Mattila–Mauldin coding) open.

---

## Theorem 3: Exposed-Point Rigidity and Exact Quadratic Hausdorff Convergence of Convex Hulls in the Real Projection-Matrix Model

### Statement

Fix a projective embedding $Y \subset \mathbb P^M$ over $\mathbb Q$, and let $\psi : \mathbb P^M(\mathbb R) \hookrightarrow \mathrm{Sym}_{M+1}(\mathbb R) \cong \mathbb R^K$ ($K = \binom{M+2}{2}$) be the canonical affine real algebraic embedding
$$\psi([x_0 : \dots : x_M]) := \frac{x x^\top}{\|x\|_2^2}$$
into the space of symmetric $(M+1) \times (M+1)$ real matrices equipped with the Frobenius inner product $\langle A, B \rangle_F = \operatorname{tr}(AB)$ and norm $\|A\|_F = \sqrt{\operatorname{tr}(A^2)}$. Its image $V_M = \{A \in \mathrm{Sym}_{M+1}(\mathbb R) : A^2 = A,\ \operatorname{tr} A = 1\}$ lies on the unit sphere $S^{K-1} \subset \mathbb R^K$.

Set $T := \psi(i(E^2(\mathbb R))) \subset V_M \subset S^{K-1}$, let
$$\Sigma := \psi\bigl(U_{\mathbb R} \cap i(E^2(\mathbb R))\bigr) = \{\psi(i(mP, m^2P)) : m \in \mathbb Z\} \subset T, \qquad \Sigma_N := \{\psi(i(mP, m^2P)) : 1 \le m \le N\},$$
and let $\mathcal K := \operatorname{conv}(T)$ and $\mathcal P_N := \operatorname{conv}(\Sigma_N)$ be their convex hulls in $\mathbb R^K$. Then:
1. (**Closure and exposed-point rigidity**) $\overline{\operatorname{conv}}(\Sigma) = \mathcal K$, and every point of the $2$-torus $T$ is an exposed point of $\mathcal K$:
   $$\operatorname{exp}(\mathcal K) = \operatorname{ext}(\mathcal K) = T.$$
2. (**Non-polytopal finiteness**) Every finite polytope $P \subset \mathcal K$ satisfies $|P \cap T| \le |\operatorname{ext}(P)| < \infty$; in particular, no polytope contained in $\mathcal K$ can contain infinitely many points of the Manin $R$-class slice $\Sigma$.
3. (**Exact quadratic scaling and unconditional power-saving Hausdorff convergence**) Let $d_H$ denote Hausdorff distance with respect to $\|\cdot\|_F$, and let $\tau \ge 1$ be the effective Diophantine exponent of $\theta = u(P)/\omega_{\mathbb R}$ from Theorem 1. There exist constants $c_0, C_1, C_2 > 0$ (depending only on $E, P, i$, and the embedding $Y \subset \mathbb P^M$) such that for all sufficiently large $N$:
   $$c_0 \, N^{-1} \;\le\; \frac{1}{2} \, d_H(\Sigma_N, T)^2 \;\le\; d_H(\mathcal P_N, \mathcal K) \;\le\; C_1 \, d_H(\Sigma_N, T)^2 \;\le\; C_2 \, N^{-\frac{1}{3\tau}} (\log N)^{3/2}.$$

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Introduction and Appendix: the closed embedding $i : E^2 \hookrightarrow Y \subset \mathbb P^M$ and $U_{\mathbb R} \cap i(E^2(\mathbb R)) = \{i(mP, m^2P) : m \in \mathbb Z\}$).
- Theorem 1 above (the unconditional discrepancy bound $D_N^* \ll_\tau N^{-\frac{1}{3\tau}} (\log(2N))^{3/2}$ on $\mathbb T^2$).
- J. Bochnak, M. Coste, and M.-F. Roy, *Real Algebraic Geometry*, Theorem 3.4.4 (the affine real algebraic embedding $\psi : \mathbb P^M(\mathbb R) \xrightarrow{\sim} V_M \subset \mathrm{Sym}_{M+1}(\mathbb R)$).
- Standard convex geometry: Carathéodory's theorem and the Separating Hyperplane Theorem (Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, §1.1–1.3).

### Proof

Let $\Psi := \psi \circ \Phi : \mathbb T^2 \xrightarrow{\sim} T \subset S^{K-1} \subset \mathbb R^K$. Since $\psi$ and $\Phi$ are real-analytic embeddings of compact manifolds, $\Psi$ is a $C^\infty$ (in fact real-analytic) embedding, hence bi-Lipschitz with bounded second derivative $\|D^2 \Psi\|_\infty < \infty$. Because $T$ is compact, $\mathcal K = \operatorname{conv}(T)$ is compact by Carathéodory's theorem.

**Proof of (1).**
By Theorem 1 (Step 4), $\Sigma$ is dense in $T$. Since $\Sigma \subset T \subset \mathcal K$ and $\mathcal K$ is closed and convex, $\overline{\operatorname{conv}}(\Sigma) \subset \mathcal K$. Conversely, $T = \overline{\Sigma} \subset \overline{\operatorname{conv}}(\Sigma)$ and $\overline{\operatorname{conv}}(\Sigma)$ is convex, so $\mathcal K = \operatorname{conv}(T) \subset \overline{\operatorname{conv}}(\Sigma)$. Thus $\overline{\operatorname{conv}}(\Sigma) = \mathcal K$.

For the extreme and exposed points:
- *$\operatorname{ext}(\mathcal K) \subseteq T$:* By Carathéodory's theorem, every $z \in \mathcal K$ is a convex combination $z = \sum_{j=1}^r \lambda_j y_j$ with $y_j \in T$, $\lambda_j > 0$, $\sum_j \lambda_j = 1$. If $z \notin T$, then $r \ge 2$ with distinct $y_j$, so $z$ is not extreme.
- *$T \subseteq \operatorname{exp}(\mathcal K)$:* Fix $x \in T$ and define the linear functional $\ell_x(y) := \langle x, y \rangle_F$ on $\mathbb R^K$. For every $y \in T$, since $T \subset S^{K-1}$ we have $\|x\|_F = \|y\|_F = 1$, so by Cauchy–Schwarz $\ell_x(y) \le 1 = \ell_x(x)$, with equality if and only if $y = x$. For any convex combination $z = \sum_{j=1}^r \lambda_j y_j \in \mathcal K$ ($y_j \in T$, $\lambda_j > 0$, $\sum \lambda_j = 1$), we have $\ell_x(z) = \sum_{j=1}^r \lambda_j \ell_x(y_j) \le 1$, with equality if and only if $y_j = x$ for every $j$, i.e., $z = x$. Thus $\{z \in \mathcal K : \ell_x(z) = 1\} = \{x\}$, proving $x \in \operatorname{exp}(\mathcal K)$.

Since $\operatorname{exp}(\mathcal K) \subseteq \operatorname{ext}(\mathcal K)$, we conclude $\operatorname{exp}(\mathcal K) = \operatorname{ext}(\mathcal K) = T$.

**Proof of (2).**
Let $P = \operatorname{conv}(v_1, \dots, v_r) \subset \mathcal K$ be any polytope with vertex set $\operatorname{ext}(P) = \{v_1, \dots, v_r\}$. If $x \in P \cap T$, then $x = \sum_{j=1}^r \lambda_j v_j$ for some $\lambda_j \ge 0$ with $\sum_j \lambda_j = 1$. Because $v_j \in P \subset \mathcal K$ and $x \in T = \operatorname{ext}(\mathcal K)$ is an extreme point of $\mathcal K$, no nontrivial convex combination of points of $\mathcal K$ can equal $x$; hence $x = v_j$ for some $j$. Therefore $P \cap T \subseteq \operatorname{ext}(P)$, so $|P \cap T| \le |\operatorname{ext}(P)| < \infty$. Since $\Sigma \subset T$ is infinite, $P$ cannot contain infinitely many points of $\Sigma$.

**Proof of (3).**
Write $r_N := d_H(\Sigma_N, T) = \max_{x \in T} \min_{z \in \Sigma_N} \|x - z\|_F$ and $\rho_N^{\mathbb T} := \max_{u \in \mathbb T^2} \min_{1 \le m \le N} d_{\mathbb T^2}(u, x_m)$, where $x_m = (m\theta, m^2\theta) \bmod \mathbb Z^2$. Since $\Psi : \mathbb T^2 \to T$ is bi-Lipschitz, there exist $0 < \beta_1 \le \beta_2 < \infty$ such that $\beta_1 \rho_N^{\mathbb T} \le r_N \le \beta_2 \rho_N^{\mathbb T}$.

*Lower bounds:* Because $\mathbb T^2$ has area $1$ and each ball of radius $\rho_N^{\mathbb T}$ has area $\le \pi (\rho_N^{\mathbb T})^2$, covering $\mathbb T^2$ by $N$ such balls forces $N \pi (\rho_N^{\mathbb T})^2 \ge 1$, hence $r_N \ge \beta_1 (\pi N)^{-1/2}$. Now choose $x_* \in T$ attaining $\min_{z \in \Sigma_N} \|x_* - z\|_F = r_N$. Since $x_*, z \in S^{K-1}$, for every $z \in \Sigma_N$ we have
$$\langle x_*, x_* - z \rangle_F = 1 - \langle x_*, z \rangle_F = \frac{1}{2} \|x_* - z\|_F^2 \ge \frac{1}{2} r_N^2.$$
Taking convex combinations, every $y \in \mathcal P_N = \operatorname{conv}(\Sigma_N)$ satisfies $\langle x_*, x_* - y \rangle_F \ge \frac{1}{2} r_N^2$. By Cauchy–Schwarz (since $\|x_*\|_F = 1$), $\|x_* - y\|_F \ge \langle x_*, x_* - y \rangle_F \ge \frac{1}{2} r_N^2$ for all $y \in \mathcal P_N$. Hence
$$d_H(\mathcal P_N, \mathcal K) \ge \inf_{y \in \mathcal P_N} \|x_* - y\|_F \ge \frac{1}{2} r_N^2 \ge \frac{\beta_1^2}{2\pi} N^{-1}.$$

*Upper bounds:* Take $N$ large enough that $\rho_N^{\mathbb T} < \frac{1}{40}$, so that the ball of radius $5 \rho_N^{\mathbb T}$ around any $u_0 \in \mathbb T^2$ lifts isometrically to $\mathbb R^2$. Fix $u_0 \in \mathbb T^2$ and work in local Euclidean coordinates centered at $u_0 = 0$. Set $R := 4 \rho_N^{\mathbb T}$, and let $u_1, u_2, u_3 \in \mathbb R^2$ be the vertices of an equilateral triangle of circumradius $R$ centered at $0$. For each $j \in \{1, 2, 3\}$, choose a sample point $v_j \in \{x_1, \dots, x_N\}$ with $\|v_j - u_j\| \le \rho_N^{\mathbb T}$.

We claim that $0 \in \operatorname{conv}(v_1, v_2, v_3)$. Indeed, for any unit vector $w \in S^1$, the three vectors $u_1, u_2, u_3$ are separated by angles $2\pi/3$, so some $u_j$ makes angle at most $\pi/3$ with $w$ and thus satisfies $\langle u_j, w \rangle \ge R \cos(\pi/3) = R/2 = 2\rho_N^{\mathbb T}$. For that same $j$,
$$\langle v_j, w \rangle = \langle u_j, w \rangle + \langle v_j - u_j, w \rangle \ge 2\rho_N^{\mathbb T} - \rho_N^{\mathbb T} = \rho_N^{\mathbb T} > 0.$$
Hence no hyperplane through $0$ can separate $0$ from $\{v_1, v_2, v_3\}$; by the Separating Hyperplane Theorem, $0 \in \operatorname{conv}(v_1, v_2, v_3)$. Thus there exist $\lambda_1, \lambda_2, \lambda_3 \ge 0$ with $\sum_{j=1}^3 \lambda_j = 1$ and $\sum_{j=1}^3 \lambda_j v_j = 0$.

Notice that $\|v_j\| \le \|u_j\| + \|v_j - u_j\| \le 5 \rho_N^{\mathbb T}$ for each $j$. By Taylor's theorem applied to $\Psi \in C^2(\mathbb T^2, \mathbb R^K)$ at $u_0 = 0$,
$$\bigl\|\Psi(v_j) - \Psi(0) - D\Psi(0) v_j\bigr\|_F \le \frac{1}{2} \|D^2 \Psi\|_\infty \|v_j\|^2 \le \frac{25}{2} \|D^2 \Psi\|_\infty (\rho_N^{\mathbb T})^2.$$
Taking the convex combination with weights $\lambda_1, \lambda_2, \lambda_3$ cancels the linear term $D\Psi(0)(\sum_j \lambda_j v_j) = 0$ and gives a point $y := \sum_{j=1}^3 \lambda_j \Psi(v_j) \in \mathcal P_N$ satisfying
$$\operatorname{dist}(\Psi(u_0), \mathcal P_N) \le \|y - \Psi(0)\|_F \le \frac{25}{2} \|D^2 \Psi\|_\infty (\rho_N^{\mathbb T})^2 =: \eta_N.$$
Since $u_0 \in \mathbb T^2$ was arbitrary, $T \subset \mathcal P_N + \overline{B(0, \eta_N)}$. Because $\mathcal P_N + \overline{B(0, \eta_N)}$ is convex, we obtain $\mathcal K = \operatorname{conv}(T) \subset \mathcal P_N + \overline{B(0, \eta_N)}$. Together with $\mathcal P_N \subset \mathcal K$, this proves
$$d_H(\mathcal P_N, \mathcal K) \le \eta_N = \frac{25}{2} \|D^2 \Psi\|_\infty (\rho_N^{\mathbb T})^2 \le \frac{25 \|D^2 \Psi\|_\infty}{2 \beta_1^2} \, r_N^2.$$

Finally, to bound $(\rho_N^{\mathbb T})^2$ in terms of $D_N^*$, observe that any axis-aligned square $Q \subset \mathbb T^2$ of side length $s := (5 D_N^*)^{1/2}$ (with $N$ large enough that $s < 1$) satisfies $\tilde\nu_N(Q) \ge s^2 - 4 D_N^* = D_N^* > 0$, so $Q$ contains at least one point of $\{x_1, \dots, x_N\}$. Hence $\rho_N^{\mathbb T} \le \frac{\sqrt{2}}{2} s = \sqrt{\frac{5}{2}} (D_N^*)^{1/2}$, and substituting (6) from Theorem 1 gives
$$d_H(\mathcal P_N, \mathcal K) \ll (\rho_N^{\mathbb T})^2 \le \frac{5}{2} D_N^* \ll_\tau N^{-\frac{1}{3\tau}} (\log N)^{3/2}. \qquad \square$$

### Why New

This theorem brings convex geometry to the real locus of the Manin $R$-equivalence variety $Y(\mathbb R)$ in its canonical affine projection-matrix model $V_M \subset S^{K-1}$. It establishes both qualitative convex-geometric rigidity (the $2$-torus $T$ consists entirely of exposed points of $\operatorname{conv}(T)$, blocking any polytopal exhaustion of the $R$-class slice) and the exact quadratic scaling law $d_H(\operatorname{conv}(\Sigma_N), \operatorname{conv}(T)) \asymp d_H(\Sigma_N, T)^2$ for a codimension-$(K-2)$ algebraic submanifold, paired with an unconditional power-saving convergence rate via elliptic-logarithm discrepancy.

### Weakest Step

As in Theorem 1, the upper exponent $\frac{1}{3\tau}$ depends on the non-optimal effective Diophantine exponent $\tau$ from David–Hirata-Kohno (2009), leaving a gap to the $N^{-1}$ lower bound. The quadratic equivalence $d_H(\mathcal P_N, \mathcal K) \asymp d_H(\Sigma_N, T)^2$ itself, however, is completely unconditional and sharp up to constants.

---

## Candidates Examined and Killed

| Candidate Idea | Status | Reason Killed |
|---|---|---|
| Optimal $O(N^{-1/2}(\log N)^c)$ Wasserstein convergence for $W_p(\nu_N, \mu)$ ($1 \le p \le \infty$) | **Killed** | Requires $\theta = u(P)/\omega_{\mathbb R}$ for $E: y^2 = x^3 - 2$, $P = (3,5)$ to have bounded partial quotients or irrationality measure $1 + \varepsilon$, which is open in transcendence theory. Unconditionally, David–Hirata-Kohno (2009) yields only a finite effective $\tau \ge 1$. |
| Bounding $W_\infty(\nu_N, \mu) \ll (D_N^*)^{1/2}$ from a single-scale grid using one-sided upper bounds $p(v) \le (1 + \delta) M^{-2}$ | **Killed** | Two obstructions: (i) one-sided bounds fail Strassen's condition on complements of small balls $G_M \setminus B_R(\{x_0\})$, necessitating two-sided bounds $|p(v) - M^{-2}| \le \delta M^{-2}$ and complement duality; (ii) single-scale vertex expansion on $(\mathbb Z/M\mathbb Z)^2$ gives $\frac{R}{M} \asymp \delta = 4 M^2 D_N^*$, optimizing to $(D_N^*)^{1/3}$ rather than $(D_N^*)^{1/2}$. |
| $\Sigma^0_3$-hardness reduction from $\mathrm{Cof}$ to $\{e : \overline{\dim}_B(K_e) > 0\}$ by filling each dyadic interval $J_m = [2^{-m-1}, 2^{-m}]$ with a full dense grid | **Killed (bug caught & fixed)** | Fails for non-cofinite $W_i$ with rapidly growing gaps (e.g., $\mathbb N \setminus \{2^{2^j}\}$): for $m = 2^{2^j} + 1$, the gap $k_m \gg m$ packs $2^{k_m}$ grid points into $J_m$ at scale $r = 2^{-m-1-k_m}$, forcing $\overline{\dim}_B(K_{f(i)}) = 1 > 0$ despite $i \notin \mathrm{Cof}$. Fixed in Theorem 2 by replacing $J_m$ with a Cantor set $C_m \subset J_m$ of shrinking dimension $\frac{1}{m+1} \to 0$. |
| Proving $\{e \in \mathbb N : \dim_H(K_e) > 0\}$ is $\Sigma^0_3$-complete | **Killed** | False: unlike box-counting dimension (which only quantifies finite covers at fixed dyadic scales and is $\Sigma^0_3$), Hausdorff dimension quantifies arbitrary variable-radius covers, and by Mattila–Mauldin (1997) positivity of Hausdorff dimension on $\mathcal K([0,1])$ is $\mathbf{\Sigma}^1_1$-complete (non-Borel). |

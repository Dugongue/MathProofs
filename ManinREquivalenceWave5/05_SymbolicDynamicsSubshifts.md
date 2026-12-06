# Symbolic Dynamics, Factor Complexity, and Effective Subshifts from Manin $R$-Chains

This chapter develops a rigorous bridge between the arithmetic-geometric Manin $R$-equivalence construction of `EightManinClassTheorems/EightManinClassTheorems.md` (and `UniversalManinREquivalence/UniversalRChains.md`) and **symbolic dynamics** — specifically Sturmian and parabolic subshifts, exact polynomial versus exponential factor complexity, the SFT/sofic dichotomy, and the recursion-theoretic complexity of $[2]$-invariant binary subshifts arising from real Manin incidence closures.

Throughout, let $E/\mathbb Q$ be the elliptic curve $y^2 = x^3 - 2$ with origin $O$ and rational point $P = (3, 5)$ of infinite order (by Nagell–Lutz, since $5^2 = 25 \nmid 108$), and let $Y/\mathbb Q$ with rational anchor $a = (b, O, O) \in Y(\mathbb Q)$ be the smooth projective geometrically simply connected variety constructed in the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, containing the closed vertex subvariety $B = B_0 \times E^2$ ($B_0 = E^8$) with slices $i: E^2 \hookrightarrow Y$ and $j: B_0 \hookrightarrow Y$.

Because the discriminant of $x^3 - 2$ is $-108 < 0$, the cubic $x^3 - 2$ has a unique real root $\sqrt[3]{2}$, so the real locus $E(\mathbb R)$ is a compact connected $1$-dimensional real Lie group. There is a unique Lie group isomorphism
$$
\phi : E(\mathbb R) \xrightarrow{\;\sim\;} \mathbb T := \mathbb R / \mathbb Z
$$
normalized by $\phi(O) = 0$ and $\theta := \phi(P) \in (0, 1/2)$. Since $P$ has infinite order in $E(\mathbb Q)$, $\theta \in (0, 1/2) \setminus \mathbb Q$.

---

## Theorem 1: Sturmian Coding ($p_{X_1}(n) = n + 1$) and Exact Cubic Factor Complexity ($p_{X_2}(n) = \Theta(n^3)$) of the Arithmetic Manin $R$-Chain

### Statement

Under the Lie group isomorphism $\phi \times \phi : E^2(\mathbb R) \xrightarrow{\sim} \mathbb T^2$, the single arithmetic $R$-chain generator $T(x, y) = (x + P, y + 2x + P)$ on $E^2(\mathbb R)$ is topologically conjugate to the parabolic toral diffeomorphism
$$
T_\theta(u, v) = (u + \theta, \; v + 2u + \theta) \pmod 1 \qquad \text{on } \mathbb T^2,
$$
whose orbit of the anchor $(0, 0) = (\phi \times \phi)(O, O)$ is $T_\theta^m(0, 0) = (m\theta, m^2\theta) \pmod 1$ ($m \in \mathbb Z$), corresponding to the Manin $R$-chain trace $\{(mP, m^2P) : m \in \mathbb Z\} \subset E^2(\mathbb R)$.

1. **First-coordinate Sturmian subshift.** Partition $\mathbb T = [0, 1)$ into $\mathcal P_1 = \{I_0, I_1\}$ with $I_0 = [0, 1 - \theta)$ and $I_1 = [1 - \theta, 1)$. Let $x^{(1)} \in \{0, 1\}^{\mathbb Z}$ be the itinerary of $0$ under $R_\theta(u) = u + \theta \pmod 1$ (so $x^{(1)}_m = 1 \iff m\theta \bmod 1 \in [1-\theta, 1)$), and let $X_1 = \overline{\{\sigma^k(x^{(1)}) : k \in \mathbb Z\}} \subset \{0, 1\}^{\mathbb Z}$ be its orbit closure under the left shift $\sigma$. Then $(X_1, \sigma)$ is a **minimal, uniquely ergodic Sturmian subshift** with exact factor complexity
   $$
   p_{X_1}(n) = n + 1 \qquad \text{for all } n \ge 1.
   $$

2. **Full $2$-D parabolic Manin $R$-chain subshift.** Partition $\mathbb T^2$ into the four rectangles $\mathcal P_2 = \{R_{a, b} = I_a \times J_b : a, b \in \{0, 1\}\}$, where $J_0 = [0, 1/2)$ and $J_1 = [1/2, 1)$. Let $x^{(2)} \in (\{0, 1\}^2)^{\mathbb Z}$ be the itinerary of $(0, 0)$ under $T_\theta$ with respect to $\mathcal P_2$, and let $X_2 = \overline{\{\sigma^k(x^{(2)}) : k \in \mathbb Z\}} \subset (\{0, 1\}^2)^{\mathbb Z}$. Then $(X_2, \sigma)$ is a **minimal, uniquely ergodic, zero-entropy subshift** whose factor complexity satisfies exact cubic growth: there exist constants $0 < c_1 \le c_2$ (depending only on $\theta$) such that
   $$
   c_1 n^3 \le p_{X_2}(n) \le c_2 n^3 \qquad \text{for all } n \ge 1.
   $$
   No Diophantine hypothesis on $\theta = \phi(P)$ is required.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, "The coupled group and arithmetic actions" and "Interpreting arithmetic with one class"): the single arithmetic $R$-chain generator $T(x, y) = (x + P, y + 2x + P)$ on $E^2$ with orbit $T^m(O, O) = (mP, m^2P)$ and the circle structure of $E(\mathbb R)$.
- Morse–Hedlund (1940), *Symbolic dynamics II. Sturmian trajectories*, Amer. J. Math. 62, 1–42 (Sturmian sequences and $p(n) = n + 1$).
- Furstenberg (1961), *Strict ergodicity and transformation of the torus*, Amer. J. Math. 83, 573–601; Weyl (1916) / van der Corput's differencing inequality (uniform equidistribution and unique ergodicity of skew products $(u, v) \mapsto (u + \theta, v + 2u + \theta)$).

### Proof

By induction on $k \in \mathbb Z$, the iterates of $T_\theta(u, v) = (u + \theta, v + 2u + \theta) \pmod 1$ are
$$
T_\theta^k(u, v) = (u + k\theta, \; v + 2ku + k^2\theta) \pmod 1.
$$
Indeed, this holds for $k = 0$, and $T_\theta(u + k\theta, v + 2ku + k^2\theta) = (u + (k+1)\theta, v + 2(k+1)u + (k+1)^2\theta)$, while $T_\theta^{-1}(u, v) = (u - \theta, v - 2u + \theta)$ gives the negative iterates.

#### Proof of Part 1

For each $n \ge 1$ and $w = w_0 \cdots w_{n-1} \in \{0, 1\}^n$, define the half-open cylinder set
$$
C_1(w) := \bigcap_{k=0}^{n-1} R_\theta^{-k}(I_{w_k}) \subset \mathbb T,
$$
and let $B_n := \{0, -\theta, -2\theta, \ldots, -n\theta\} \pmod 1 \subset \mathbb T$. Since $\theta \notin \mathbb Q$, the $n + 1$ points of $B_n$ are pairwise distinct and divide $\mathbb T$ into $n + 1$ non-empty half-open intervals of the form $[a, b)$.

We prove by induction on $n \ge 1$ that the non-empty atoms $C_1(w)$ ($w \in \{0, 1\}^n$) are **precisely** these $n + 1$ half-open intervals of $\mathbb T \setminus B_n$. For $n = 1$, $C_1(0) = [0, 1-\theta)$ and $C_1(1) = [1-\theta, 1)$ are the two intervals cut by $B_1 = \{0, -\theta\}$. Assuming the claim for $n$, consider the refinement by $R_\theta^{-n}(\mathcal P_1)$, whose boundary points are $\{-n\theta, -(n+1)\theta\}$. The point $-n\theta$ already belongs to $B_n$ (so it is an endpoint of intervals of $\mathcal P_1^{(n)}$), while $-(n+1)\theta \notin B_n$ (as $\theta \notin \mathbb Q$) lies in the interior of a unique interval $C_1(w^*)$ of $\mathcal P_1^{(n)}$. Every other interval $C_1(w)$ ($w \ne w^*$) contains neither $-n\theta$ nor $-(n+1)\theta$ in its interior, so it lies wholly inside either $R_\theta^{-n}(I_0)$ or $R_\theta^{-n}(I_1)$ and extends uniquely. Meanwhile, $C_1(w^*)$ is split at $-(n+1)\theta$ into two non-empty half-open subintervals $C_1(w^* 0)$ and $C_1(w^* 1)$. This completes the induction.

Consequently, for every $n \ge 1$, there are exactly $n + 1$ words $w \in \{0, 1\}^n$ with $C_1(w) \ne \varnothing$, and each such $C_1(w)$ has non-empty interior $\operatorname{int}(C_1(w))$. Since $\theta \notin \mathbb Q$, the orbit $\{R_\theta^m(0) : m \in \mathbb Z\}$ is dense in $\mathbb T$ (Kronecker's theorem), so it visits every $\operatorname{int}(C_1(w))$. Conversely, any factor $w$ of $x^{(1)}$ has $R_\theta^m(0) \in C_1(w)$ for some $m$, so $C_1(w) \ne \varnothing$. Since taking the orbit closure $X_1 = \overline{\mathcal O_\sigma(x^{(1)})}$ does not alter the set of finite factors $\mathcal L(X_1)$, we obtain
$$
p_{X_1}(n) = |\mathcal L_n(X_1)| = n + 1 \qquad (\forall n \ge 1).
$$

For **minimality**, fix any $w \in \mathcal L_n(X_1)$. By minimality of $R_\theta$ and compactness of $\mathbb T$, finitely many preimages $R_\theta^{-k}(\operatorname{int}(C_1(w)))$ cover $\mathbb T$, so $x^{(1)}$ visits $w$ with uniformly bounded gaps; a uniformly recurrent sequence has minimal orbit closure. For **unique ergodicity**, since $\{-k\theta : k \ge 0\}$ is dense in $\mathbb T$, $\max_{w \in \mathcal L_n(X_1)} \operatorname{diam}(C_1(w)) \to 0$ as $n \to \infty$. Thus $\pi_1(y) := \bigcap_{n \ge 1} \overline{C_1(y_0 \cdots y_{n-1})}$ defines a continuous surjective factor map $\pi_1 : X_1 \to \mathbb T$ with $\pi_1 \circ \sigma = R_\theta \circ \pi_1$, which is injective off $\pi_1^{-1}(\mathbb Z\theta \bmod 1)$. Since $R_\theta$ is uniquely ergodic with non-atomic invariant measure $\mu_{\mathbb T}$ (giving measure $0$ to the countable set $\mathbb Z\theta \bmod 1$), every $\sigma$-invariant Borel probability measure $\nu$ on $X_1$ satisfies $(\pi_1)_*\nu = \mu_{\mathbb T}$ and hence is uniquely determined on the full-measure Borel isomorphism locus $X_1 \setminus \pi_1^{-1}(\mathbb Z\theta \bmod 1)$.

#### Proof of Part 2

**Step 1: Uniform equidistribution, minimality, and unique ergodicity of $T_\theta$ and $X_2$.**
We first recall the elementary van der Corput inequality: for any complex numbers $z_0, \ldots, z_{N-1}$ with $|z_k| \le 1$ and any integer $1 \le H \le N$,
$$
\left|\frac{1}{N} \sum_{k=0}^{N-1} z_k\right|^2 \le \frac{N + H}{N H} + \frac{2(N + H)}{N^2 H} \sum_{h=1}^{H-1} \left(1 - \frac{h}{H}\right) \left|\sum_{k=0}^{N-1-h} z_{k+h}\overline{z_k}\right|.
$$
For any $(r, s) \in \mathbb Z^2 \setminus \{(0, 0)\}$ and $(u, v) \in \mathbb T^2$, set $z_k = e^{2\pi i (r(u + k\theta) + s(v + 2ku + k^2\theta))}$.
- If $s = 0$ and $r \ne 0$, then $|\frac{1}{N}\sum_{k=0}^{N-1} z_k| \le \frac{1}{N |\sin(\pi r\theta)|} \to 0$ uniformly in $(u, v)$.
- If $s \ne 0$, then for every $h \ge 1$, $z_{k+h}\overline{z_k} = e^{2\pi i(rh\theta + 2shu + sh^2\theta)} e^{2\pi i (2sh\theta) k}$. Since $2sh\theta \notin \mathbb Z$, we have $|\sum_{k=0}^{N-1-h} z_{k+h}\overline{z_k}| \le \frac{1}{|\sin(2\pi s h \theta)|}$ independently of $(u, v)$. Letting $N \to \infty$ and then $H \to \infty$ in van der Corput's inequality yields
  $$
  \lim_{N \to \infty} \sup_{(u, v) \in \mathbb T^2} \left|\frac{1}{N} \sum_{k=0}^{N-1} e^{2\pi i (r(u+k\theta) + s(v+2ku+k^2\theta))}\right| = 0.
  $$
By density of trigonometric polynomials in $C(\mathbb T^2)$, $\frac{1}{N}\sum_{k=0}^{N-1} f(T_\theta^k(u, v)) \to \int_{\mathbb T^2} f \, d\mu_{\mathbb T^2}$ uniformly in $(u, v) \in \mathbb T^2$ for every $f \in C(\mathbb T^2)$. Thus $T_\theta$ is **uniquely ergodic** (with unique invariant measure $\mu_{\mathbb T^2}$) and **minimal** (every orbit is dense in $\mathbb T^2$).

**Step 2: Non-empty interior of every non-empty cylinder atom.**
For $w = ((a_0, b_0), \ldots, (a_{n-1}, b_{n-1})) \in (\{0, 1\}^2)^n$, define
$$
C_2(w) := \bigcap_{k=0}^{n-1} T_\theta^{-k}(R_{a_k, b_k}) \subset \mathbb T^2.
$$
We claim that **every non-empty atom $C_2(w)$ has non-empty interior**. Let $(u_0, v_0) \in C_2(w)$, and consider $(u_\epsilon, v_\epsilon) := (u_0 + \epsilon, v_0 + \epsilon)$ for $\epsilon > 0$. For every $0 \le k \le n - 1$:
- The first coordinate of $T_\theta^k(u_\epsilon, v_\epsilon)$ is $(u_0 + k\theta) + \epsilon$. Because $I_0 = [0, 1-\theta)$ and $I_1 = [1-\theta, 1)$ are closed on the left and open on the right, $(u_0 + k\theta) + \epsilon \in \operatorname{int}(I_{a_k})$ for all sufficiently small $\epsilon > 0$.
- The second coordinate of $T_\theta^k(u_\epsilon, v_\epsilon)$ is $(v_0 + 2ku_0 + k^2\theta) + (2k + 1)\epsilon$. Since $2k + 1 > 0$ for all $k \ge 0$ and $J_0 = [0, 1/2), J_1 = [1/2, 1)$ are closed on the left and open on the right, this lies in $\operatorname{int}(J_{b_k})$ for all sufficiently small $\epsilon > 0$.

Hence $(u_\epsilon, v_\epsilon) \in \bigcap_{k=0}^{n-1} T_\theta^{-k}(\operatorname{int}(R_{a_k, b_k})) \subseteq \operatorname{int}(C_2(w))$ for all sufficiently small $\epsilon > 0$. Because $T_\theta$ is minimal, the orbit $\{T_\theta^m(0, 0)\}$ visits every non-empty open set $\operatorname{int}(C_2(w))$ with uniformly bounded gaps. Therefore:
1. $\mathcal L_n(X_2) = \{w \in (\{0, 1\}^2)^n : C_2(w) \ne \varnothing\} = \{w : \operatorname{int}(C_2(w)) \ne \varnothing\}$ for all $n \ge 1$.
2. $x^{(2)}$ is uniformly recurrent, so $(X_2, \sigma)$ is **minimal**.

To see **unique ergodicity** of $X_2$, observe that for any $y \in X_2$, the set $\bigcap_{n \ge 1} \overline{C_2(y_0 \cdots y_{n-1})}$ is non-empty by compactness and is a singleton: its first coordinate $u$ is uniquely fixed by the $X_1$-component, and if $(u, v_1), (u, v_2)$ both lie in the intersection with $v_1 \ne v_2$ in $\mathbb T$, then since $\{2ku + k^2\theta \bmod 1 : k \ge 0\}$ is dense in $\mathbb T$ (by Step 1 with $r = 0, s \ne 0$), there exists $k \ge 0$ such that $v_1 + 2ku + k^2\theta \in (0, 1/2)$ and $v_2 + 2ku + k^2\theta \in (1/2, 1)$, contradicting that both lie in the same closed half-circle $\overline{J_{b_k}}$. Thus $\pi_2 : X_2 \to \mathbb T^2$ is a well-defined continuous surjective factor map with $\pi_2 \circ \sigma = T_\theta \circ \pi_2$, injective off the preimage of $\Gamma_\infty := \bigcup_{k \in \mathbb Z} T_\theta^{-k}(\partial \mathcal P_2)$. Since $\Gamma_\infty$ is a countable union of smooth circles, $\mu_{\mathbb T^2}(\Gamma_\infty) = 0$, so unique ergodicity of $T_\theta$ pulls back to unique ergodicity of $(X_2, \sigma)$.

**Step 3: The Vandermonde no-triple-intersection lemma and the cubic upper bound $p_{X_2}(n) \le c_2 n^3$.**
The boundary of $\mathcal P_2$ is $\partial \mathcal P_2 = V_0 \cup V_1 \cup H_0 \cup H_1$, where $V_0 = \{0\} \times \mathbb T$, $V_1 = \{-\theta\} \times \mathbb T$, $H_0 = \mathbb T \times \{0\}$, and $H_1 = \mathbb T \times \{1/2\}$. For $n \ge 2$, let
$$
\Gamma_n := \bigcup_{k=0}^{n-1} T_\theta^{-k}(\partial \mathcal P_2) = \left(\bigcup_{k=0}^{n} (\{-k\theta\} \times \mathbb T)\right) \cup \left(\bigcup_{k=0}^{n-1} \mathcal C_k\right),
$$
where $\mathcal C_k := T_\theta^{-k}(H_0 \cup H_1) = \{(u, v) \in \mathbb T^2 : 2v + 4ku + 2k^2\theta \equiv 0 \pmod 1\}$ consists of two parallel circles of slope $-2k$ winding $2k$ times around $u$.

*Lemma (No triple intersections among slanted curves).* For any three pairwise distinct integers $k_1, k_2, k_3 \in \mathbb Z$, $\mathcal C_{k_1} \cap \mathcal C_{k_2} \cap \mathcal C_{k_3} = \varnothing$.

*Proof of Lemma.* If $(u, v) \in \mathcal C_{k_1} \cap \mathcal C_{k_2} \cap \mathcal C_{k_3}$, then there exist $n_1, n_2, n_3 \in \mathbb Z$ with $2v + 4k_i u + 2k_i^2\theta = n_i$ ($i = 1, 2, 3$). Taking the Vandermonde linear combination eliminating $2v$ and $4u$ gives
$$
2(k_2 - k_1)(k_3 - k_1)(k_3 - k_2)\theta = (k_3 - k_2)n_1 - (k_3 - k_1)n_2 + (k_2 - k_1)n_3 \in \mathbb Z.
$$
Since $k_1, k_2, k_3$ are distinct, this forces $\theta \in \mathbb Q$, a contradiction. $\square$

For $n \ge 2$, the curve arrangement $\Gamma_n$ is a connected embedded $1$-complex on $\mathbb T^2$ whose complementary faces are convex open polygons (topological open disks, since $\Gamma_n$ already contains $\{0\} \times \mathbb T$ and $\mathbb T \times \{0\}$). By Euler's formula on $\mathbb T^2$ ($\chi(\mathbb T^2) = 0$), the number $F_n$ of faces of $\mathbb T^2 \setminus \Gamma_n$ satisfies
$$
F_n = E_n - V_n = \sum_{p \in \mathcal V_n} \left(\frac{d(p)}{2} - 1\right),
$$
where $\mathcal V_n$ is the vertex set (pairwise crossings of curves in $\Gamma_n$) and $d(p)$ is the degree of $p$ in $\Gamma_n$. Each pair of distinct curves meeting transversely at $p$ contributes $1$ to $\frac{d(p)}{2} - 1$ if no third curve passes through $p$, and at most $1$ in general (if $r \ge 2$ curves meet at $p$, then $\frac{d(p)}{2} - 1 = r - 1 \le \binom{r}{2}$). Hence $F_n$ is bounded above by the total number of pairwise intersection points of distinct circles in $\Gamma_n$:
- Vertical–vertical crossings: $0$ (the $n + 1$ circles $\{-k\theta\} \times \mathbb T$ are disjoint).
- Vertical–slanted crossings: each of the $n + 1$ vertical circles meets each of the $2n$ slanted circles in $1$ point, giving $2n(n + 1)$ crossings.
- Slanted–slanted crossings: for $0 \le j < k < n$, $\mathcal C_j \cap \mathcal C_k$ is given by $4(k - j)u + 2(k^2 - j^2)\theta \equiv 0 \pmod 1$ ($4(k-j)$ solutions for $u \in \mathbb T$) and $2v \equiv -4ju - 2j^2\theta \pmod 1$ ($2$ solutions for $v \in \mathbb T$), giving $8(k - j)$ crossings (and $0$ for $j = k$). Summing over $0 \le j < k < n$ yields $\sum_{0 \le j < k < n} 8(k - j) = 8 \binom{n + 1}{3} = \frac{4}{3} n(n^2 - 1)$.

Since every non-empty open atom $\operatorname{int}(C_2(w))$ is a union of at least one face of $\mathbb T^2 \setminus \Gamma_n$, we obtain for all $n \ge 2$:
$$
p_{X_2}(n) \le F_n \le \frac{4}{3} n(n^2 - 1) + 2n(n + 1) \le 4 n^3.
$$
(For $n = 1$, $p_{X_2}(1) = 4 = 4 \cdot 1^3$.) In particular, $h_{\mathrm{top}}(X_2) = \lim_{n \to \infty} \frac{\log p_{X_2}(n)}{n} = 0$.

**Step 4: Uniform Fourier separation lemma and the cubic lower bound $p_{X_2}(n) \ge c_1 n^3$.**
Projecting $\mathcal L_n(X_2)$ onto its second-coordinate binary word $b = (b_0, \ldots, b_{n-1}) \in \{0, 1\}^n$ and substituting $x = 2u \pmod 1$, we have
$$
p_{X_2}(n) \ge N(n) := \bigl|\bigl\{b(x, v) : (x, v) \in \mathbb T^2\bigr\}\bigr|,
$$
where $b_k(x, v) := \mathbf 1_{[1/2, 1)}(v + kx + k^2\theta \bmod 1)$ for $0 \le k \le n - 1$.

*Lemma (Uniform Fourier separation).* There exists $N_0 = N_0(\theta) \in \mathbb N$ such that for all $n \ge N_0$ and all $(x_1, v_1), (x_2, v_2) \in \mathbb T^2$,
$$
b(x_1, v_1) = b(x_2, v_2) \quad \Longrightarrow \quad \operatorname{dist}_{\mathbb T}(x_1, x_2) < \frac{10}{n}.
$$

*Proof of Lemma.* Let $f : \mathbb T \to \{-1, 1\}$ be $f(t) = 1$ on $[0, 1/2)$ and $f(t) = -1$ on $[1/2, 1)$, so $(-1)^{b_k(x, v)} = f(v + kx + k^2\theta)$. For any word $b \in \{0, 1\}^n$ and $\xi \in \mathbb T$, define the test sum
$$
S_n(b; \xi) := \frac{1}{n} \sum_{k=0}^{n-1} (-1)^{b_k} e^{-2\pi i (k\xi + k^2\theta)}.
$$
Set $\delta := 10^{-2}$ and $U_\delta := (-\delta, \delta) \cup (1/2 - \delta, 1/2 + \delta) \pmod 1$. Choose $g \in C^\infty(\mathbb T, [-1, 1])$ agreeing with $f$ outside $U_\delta$, and choose $h \in C(\mathbb T, [0, 1])$ with $h \ge \mathbf 1_{U_\delta}$ and $\int_{\mathbb T} h(t)\,dt \le 6\delta = 0.06$. Then $|f(t) - g(t)| \le 2h(t)$ for all $t \in \mathbb T$. Since $\hat f(1) = \int_0^{1/2} e^{-2\pi i t}\,dt - \int_{1/2}^1 e^{-2\pi i t}\,dt = \frac{2}{\pi i}$ has $|\hat f(1)| = \frac{2}{\pi} > 0.63$, we have
$$
|\hat g(1)| \ge |\hat f(1)| - \int_{\mathbb T} |g - f| \ge 0.63 - 8\delta = 0.55, \qquad \text{and} \qquad |\hat g(1)| \le 1.
$$
Because $g \in C^\infty(\mathbb T)$, its Fourier series converges absolutely; pick $R \ge 1$ such that $\sum_{|r| > R} |\hat g(r)| \le 0.02$. Now for every $(x, v, \xi) \in \mathbb T^3$:
$$
S_n(b(x, v); \xi) = \hat g(1) e^{2\pi i v} \left(\frac{1}{n} \sum_{k=0}^{n-1} e^{2\pi i k(x - \xi)}\right) + \sum_{\substack{|r| \le R \\ r \ne 1}} \hat g(r) e^{2\pi i r v} \left(\frac{1}{n} \sum_{k=0}^{n-1} e^{2\pi i ((rx - \xi)k + (r-1)k^2\theta)}\right) + E_1 + E_2,
$$
where $|E_1| \le \frac{2}{n}\sum_{k=0}^{n-1} h(v + kx + k^2\theta)$ and $|E_2| \le \sum_{|r| > R} |\hat g(r)| \le 0.02$.
- By uniform equidistribution of $v + kx + k^2\theta$ (Step 1, applied to $z_k = e^{2\pi i m(v + kx + k^2\theta)}$ for $m \in \mathbb Z \setminus \{0\}$, noting that van der Corput's bound depends only on $m\theta$ and is independent of $(x, v)$), there exists $N_1(\theta)$ such that for all $n \ge N_1(\theta)$ and all $(x, v) \in \mathbb T^2$, $|E_1| \le 2 \int_{\mathbb T} h + 0.01 \le 0.13$.
- For each fixed $r \in [-R, R] \setminus \{1\}$, we have $r - 1 \ne 0$ and $\theta \notin \mathbb Q$; applying van der Corput's inequality to $w_k = e^{2\pi i (\alpha k + (r-1)k^2\theta)}$ gives $w_{k+h}\overline{w_k} = e^{2\pi i(\alpha h + (r-1)h^2\theta)} e^{2\pi i (2(r-1)h\theta)k}$, whose average over $k$ vanishes as $n \to \infty$ **uniformly in $\alpha \in \mathbb T$**. Thus there exists $N_2(\theta)$ such that for all $n \ge N_2(\theta)$, the sum over $|r| \le R, r \ne 1$ has modulus $\le 0.01$ uniformly in $(x, v, \xi) \in \mathbb T^3$.

Hence for all $n \ge N_0(\theta) := \max(N_1(\theta), N_2(\theta))$ and all $(x, v) \in \mathbb T^2$:
- At $\xi = x$: $|S_n(b(x, v); x)| \ge |\hat g(1)| - (0.13 + 0.02 + 0.01) \ge 0.55 - 0.16 = 0.39$.
- At any $\xi \in \mathbb T$ with $\operatorname{dist}_{\mathbb T}(\xi, x) \ge \frac{10}{n}$: using $\bigl|\sum_{k=0}^{n-1} e^{2\pi i k(x-\xi)}\bigr| \le \frac{1}{|\sin(\pi(x-\xi))|} \le \frac{1}{2\operatorname{dist}_{\mathbb T}(x, \xi)} \le \frac{n}{20}$, we obtain
  $$
  |S_n(b(x, v); \xi)| \le |\hat g(1)| \cdot \frac{1}{20} + 0.16 \le 0.05 + 0.16 = 0.21 < 0.39.
  $$
Therefore, if $b(x_1, v_1) = b(x_2, v_2)$, then $\operatorname{dist}_{\mathbb T}(x_1, x_2) < \frac{10}{n}$. $\square$

Now fix $n \ge \max(N_0(\theta), 240)$, and set $m := \lfloor n / 80 \rfloor \ge 3$ and $M := \lfloor n / 20 \rfloor \ge 12$. Consider the $M$ open rectangles in $\mathbb T^2$:
$$
Q_r := \left(\frac{20r}{n}, \; \frac{20r + 1}{n}\right) \times \left(0, \; \frac{1}{4}\right) \subset \mathbb T^2 \qquad (r = 0, 1, \ldots, M - 1).
$$
For any shift $\tau = (x_0, v_0) \in \mathbb T^2$, consider the shifted rectangles $Q_r + \tau$:
1. **Mutual separation.** For $r \ne r'$, the $x$-projections of $Q_r + \tau$ and $Q_{r'} + \tau$ are at distance $\ge \frac{19}{n} > \frac{10}{n}$ in $\mathbb T$. By the Uniform Fourier Separation Lemma, **no word $b \in \{0, 1\}^n$ can occur in both $Q_r + \tau$ and $Q_{r'} + \tau$**.
2. **Injectivity of regions inside each $Q_r + \tau$.** On a single rectangle $Q_r + \tau$ of width $\frac{1}{n}$ and height $\frac{1}{4}$, for every $0 \le k < m = \lfloor n/80 \rfloor$, the linear function $f_k(x, v) := v + kx + k^2\theta$ has total range of length
   $$
   \frac{1}{4} + \frac{k}{n} < \frac{1}{4} + \frac{1}{80} < \frac{1}{2}.
   $$
   Since any interval of length $< \frac{1}{2}$ in $\mathbb R$ meets $\mathbb Z + [0, 1/2)$ and $\mathbb Z + [1/2, 1)$ each in at most one connected interval, each curve $\widetilde{\mathcal C}_k := \{(x, v) \in \mathbb T^2 : 2v + 2kx + 2k^2\theta \equiv 0 \pmod 1\}$ ($0 \le k < m$) intersects $Q_r + \tau$ in **at most one straight line segment**, and points on opposite sides of that segment receive **opposite** bits $b_k \in \{0, 1\}$. Consequently, every connected component of $(Q_r + \tau) \setminus \bigcup_{k=0}^{m-1} \widetilde{\mathcal C}_k$ is a convex open polygon receiving a **pairwise distinct** prefix $(b_0, \ldots, b_{m-1}) \in \{0, 1\}^m$, hence a pairwise distinct word $b \in \{0, 1\}^n$.
3. **Counting regions in $Q_r + \tau$.** Let $\mathcal W_m := \bigcup_{0 \le j < k < m} (\widetilde{\mathcal C}_j \cap \widetilde{\mathcal C}_k)$ be the set of all pairwise crossings of the curves $\widetilde{\mathcal C}_0, \ldots, \widetilde{\mathcal C}_{m-1}$ on $\mathbb T^2$. Exactly as in Step 3, $|\widetilde{\mathcal C}_j \cap \widetilde{\mathcal C}_k| = 4(k - j)$, and by the Vandermonde lemma (no three $\widetilde{\mathcal C}_k$ concur), all these crossings are pairwise distinct, so
   $$
   |\mathcal W_m| = \sum_{0 \le j < k < m} 4(k - j) = 4 \binom{m + 1}{3}.
   $$
   For Lebesgue-almost every shift $\tau \in \mathbb T^2$, no point of the finite set $\mathcal W_m$ lies on $\partial(Q_r + \tau)$. For any such $\tau$, adding the line segments $\widetilde{\mathcal C}_k \cap (Q_r + \tau)$ one by one inside the convex open rectangle $Q_r + \tau$ (with no three concurrent): if the $i$-th segment crosses $c_i$ previously added segments inside $Q_r + \tau$, it is cut into $c_i + 1$ subsegments, each splitting one existing region into two, thereby increasing the region count by $c_i + 1$. Summing over all segments yields
   $$
   \#\text{regions in } (Q_r + \tau) = 1 + (\#\text{segments}) + |\mathcal W_m \cap (Q_r + \tau)| \ge |\mathcal W_m \cap (Q_r + \tau)|.
   $$

Combining (1), (2), and (3), for Lebesgue-almost every $\tau \in \mathbb T^2$:
$$
p_{X_2}(n) \ge N(n) \ge \sum_{r=0}^{M-1} |\mathcal W_m \cap (Q_r + \tau)| = \left|\mathcal W_m \cap \left(\tau + \bigcup_{r=0}^{M-1} Q_r\right)\right|.
$$
Integrating both sides over $\tau \in \mathbb T^2$ with respect to $\mu_{\mathbb T^2}$ gives
$$
p_{X_2}(n) \ge \mu_{\mathbb T^2}\!\left(\bigcup_{r=0}^{M-1} Q_r\right) \cdot |\mathcal W_m| = \frac{M}{4n} \cdot 4\binom{m + 1}{3} = \frac{\lfloor n/20 \rfloor}{n} \binom{\lfloor n/80 \rfloor + 1}{3}.
$$
For $n \ge \max(N_0(\theta), 240)$, we have $\frac{\lfloor n/20 \rfloor}{n} \ge \frac{1}{25}$ and $\binom{\lfloor n/80 \rfloor + 1}{3} \ge \frac{1}{6}\left(\frac{n}{160}\right)^3$, giving $p_{X_2}(n) \ge c_1' n^3$ with $c_1' > 0$. Adjusting $c_1 \in (0, c_1']$ to cover the finitely many $1 \le n < \max(N_0(\theta), 240)$ (where $p_{X_2}(n) \ge 1$) completes the proof that $c_1 n^3 \le p_{X_2}(n) \le c_2 n^3$ for all $n \ge 1$. $\square$

### Why New

While Sturmian codings of irrational circle rotations ($p(n) = n + 1$) and cubic-complexity codings of parabolic skew products are individually classical themes in symbolic dynamics, this theorem realizes **both** exact complexity regimes ($n + 1$ and $\Theta(n^3)$) directly from the single arithmetic Manin $R$-chain generator $T(x, y) = (x + P, y + 2x + P)$ on $E^2(\mathbb R) \subset Y(\mathbb R)$ of `EightManinClassTheorems/EightManinClassTheorems.md`. Moreover, the lower-bound proof via **uniform Fourier separation + shifted well-separated rectangles** is completely self-contained and holds **unconditionally** for $\theta = \phi(P)$ without any Diophantine or bounded-partial-quotient assumption on the real elliptic logarithm of $P = (3, 5)$.

### Weakest Step

The constant $c_1$ in the cubic lower bound $p_{X_2}(n) \ge c_1 n^3$ is ineffective in $\theta$ solely through the threshold $N_0(\theta)$ in the Uniform Fourier Separation Lemma, which depends on the rate of van der Corput equidistribution for $2(r-1)h\theta \pmod 1$ (equivalently, on rational approximation lower bounds for $\theta = \phi(P)$, which could be made effective via Baker-type / David elliptic logarithm bounds, though not needed for the asymptotic theorem).

---

## Theorem 2: Exponential Factor Complexity, Markov SFT Coding, and the Sofic Dichotomy on the Word-Problem Layer $B_0(\mathbb R) = E^8(\mathbb R)$

### Statement

Inside the same smooth projective variety $Y/\mathbb Q$ of `EightManinClassTheorems/EightManinClassTheorems.md`, let $B_0 = E^8 \hookrightarrow Y$ be the word-problem vertex slice, and let $g_1, g_2 \in \mathrm{SL}_2(\mathbb Z)$ be two consecutive free generators $g_i = V_1^i U V_1^{-i}$ of $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$, where $U = \left(\begin{smallmatrix} 1 & 2 \\ 0 & 1 \end{smallmatrix}\right)$ and $V_1 = \left(\begin{smallmatrix} 1 & 0 \\ 2 & 1 \end{smallmatrix}\right)$. Consider the diagonal $R$-chain element $h_0 := (g_1 g_2^{-1}, g_1 g_2^{-1}) \in H$ (a length-$2$ word in the $R$-chain generators of $H$), acting on $B_0(\mathbb R) = E^8(\mathbb R) \cong (\mathbb T^2)^4$ as the automorphism $\Phi_{h_0}$.

1. **Hyperbolicity, entropy, and periodic points.** The map $\Phi_{h_0}$ is a hyperbolic toral automorphism (Anosov diffeomorphism) of $\mathbb T^8$ conjugate to $A^{\times 4}$, where $A = [U, V_1] = \left(\begin{smallmatrix} 21 & -8 \\ 8 & -3 \end{smallmatrix}\right) \in \mathrm{SL}_2(\mathbb Z)$ has eigenvalues $\lambda^{\pm 1} = 9 \pm 4\sqrt{5}$. Its topological entropy is
   $$
   h_{\mathrm{top}}(\Phi_{h_0}) = 4 \log(9 + 4\sqrt{5}) > 0,
   $$
   its periodic points are dense in $B_0(\mathbb R)$ (consisting of torsion points of $E^8(\mathbb R)$), and for every $n \ge 1$,
   $$
   |\mathrm{Fix}(\Phi_{h_0}^n)| = \bigl((9 + 4\sqrt{5})^n + (9 - 4\sqrt{5})^n - 2\bigr)^4.
   $$

2. **Markov SFT coding and exponential factor complexity.** There exists an explicit finite Markov partition $\mathcal M$ of $(B_0(\mathbb R), \Phi_{h_0})$ whose symbolic coding is a **mixing subshift of finite type (SFT)** $\Sigma_M \subset \mathcal B^{\mathbb Z}$ admitting a continuous, surjective, finite-to-one, almost everywhere $1$-to-$1$ semiconjugacy $\pi : \Sigma_M \to B_0(\mathbb R)$, with asymptotic exponential factor complexity
   $$
   \lim_{n \to \infty} \frac{1}{n} \log p_{\Sigma_M}(n) = 4 \log(9 + 4\sqrt{5}), \qquad p_{\Sigma_M}(n) = \Theta\!\left((9 + 4\sqrt{5})^{4n}\right).
   $$
   Furthermore, **every** symbolic extension $\Sigma$ of $(B_0(\mathbb R), \Phi_{h_0})$ (i.e., any subshift admitting a continuous surjection $\Sigma \to B_0(\mathbb R)$ intertwining $\sigma$ and $\Phi_{h_0}$) satisfies
   $$
   \lim_{n \to \infty} \frac{1}{n} \log p_\Sigma(n) \ge 4 \log(9 + 4\sqrt{5}) > 0.
   $$

3. **Sharp SFT/sofic dichotomy inside $Y(\mathbb R)$.** In contrast to $\Sigma_M$ on the word-problem slice $B_0(\mathbb R)$, **neither** the Sturmian subshift $X_1$ **nor** the cubic-complexity parabolic subshift $X_2$ on the arithmetic slice $E^2(\mathbb R)$ is **sofic** (and in particular, neither is an SFT).

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix, "The coupled group and arithmetic actions"): the embedding $F_r \hookrightarrow \mathrm{SL}_2(\mathbb Z)$ via $V_1^i U V_1^{-i}$, the Mihailova subgroup $H = \{(u, v) : q(u) = q(v)\}$ generated by diagonal pairs $(g_i, g_i)$ and $(r_j, 1)$, and its action on $B_0 = E^8$.
- Adler–Weiss (1970), *Similarity of Automorphisms of the Torus*, Mem. Amer. Math. Soc. 98 (explicit Markov partitions for hyperbolic automorphisms of $\mathbb T^2$); Sinai (1968) / Bowen (1970) (Markov partitions and entropy of Anosov diffeomorphisms).
- Lind–Marcus (1995), *An Introduction to Symbolic Dynamics and Coding*, Ch. 3–4 (sofic shifts, SFTs, Perron–Frobenius asymptotics of $p_{\Sigma_M}(n)$).

### Proof

#### Proof of Part 1

Since $g_i = V_1^i U V_1^{-i}$, we compute
$$
g_1 g_2^{-1} = V_1 U V_1^{-1} V_1^2 U^{-1} V_1^{-2} = V_1 (U V_1 U^{-1} V_1^{-1}) V_1^{-1} = V_1 [U, V_1] V_1^{-1}.
$$
Explicit matrix multiplication gives
$$
U V_1 = \begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}\begin{pmatrix} 1 & 0 \\ 2 & 1 \end{pmatrix} = \begin{pmatrix} 5 & 2 \\ 2 & 1 \end{pmatrix}, \qquad
U^{-1} V_1^{-1} = \begin{pmatrix} 1 & -2 \\ 0 & 1 \end{pmatrix}\begin{pmatrix} 1 & 0 \\ -2 & 1 \end{pmatrix} = \begin{pmatrix} 5 & -2 \\ -2 & 1 \end{pmatrix},
$$
and hence
$$
A := [U, V_1] = \begin{pmatrix} 5 & 2 \\ 2 & 1 \end{pmatrix}\begin{pmatrix} 5 & -2 \\ -2 & 1 \end{pmatrix} = \begin{pmatrix} 21 & -8 \\ 8 & -3 \end{pmatrix} \in \mathrm{SL}_2(\mathbb Z).
$$
Its characteristic polynomial is $\lambda^2 - \operatorname{tr}(A)\lambda + \det(A) = \lambda^2 - 18\lambda + 1$, with roots $\lambda = 9 + 4\sqrt{5} > 1$ and $\lambda^{-1} = 9 - 4\sqrt{5} \in (0, 1)$.

By the construction of `EightManinClassTheorems/EightManinClassTheorems.md`, $B_0 = E^8$ is decomposed into two pairs of two-component columns ($4$ copies of $E^2$), with each factor of $D_0 = F_r \times F_r$ acting by left multiplication on its pair of columns. Under $\phi^{\times 8} : B_0(\mathbb R) \xrightarrow{\sim} (\mathbb T^2)^4$, the automorphism $\Phi_{h_0}$ acts as $(V_1 A V_1^{-1})^{\times 4}$, which is topologically conjugate (via $(V_1^{-1})^{\times 4} \in \mathrm{GL}_8(\mathbb Z)$) to $A^{\times 4}$ on $(\mathbb T^2)^4 = \mathbb T^8$.

Its eigenvalues on $\mathbb R^8$ are $\lambda$ (multiplicity $4$) and $\lambda^{-1}$ (multiplicity $4$), none on the unit circle, so $\Phi_{h_0}$ is a hyperbolic toral automorphism. By the Bowen–Yuzvinskii formula for toral automorphisms,
$$
h_{\mathrm{top}}(\Phi_{h_0}) = \sum_{|\mu_j| > 1} \log |\mu_j| = 4 \log(9 + 4\sqrt{5}).
$$
For each $n \ge 1$, the map $A^n - I : \mathbb T^2 \to \mathbb T^2$ is a finite covering of degree $|\det(A^n - I)| = |(\lambda^n - 1)(\lambda^{-n} - 1)| = \lambda^n + \lambda^{-n} - 2$. Hence $|\mathrm{Fix}(A^n)| = \lambda^n + \lambda^{-n} - 2$, and taking the $4$-fold product gives
$$
|\mathrm{Fix}(\Phi_{h_0}^n)| = |\mathrm{Fix}(A^n)|^4 = \bigl((9 + 4\sqrt{5})^n + (9 - 4\sqrt{5})^n - 2\bigr)^4.
$$
Every point in $\mathbb Q^8/\mathbb Z^8 \subset \mathbb T^8$ has a finite orbit under $\mathrm{GL}_8(\mathbb Z)$ (preserving denominators) and corresponds to a torsion point of $E^8(\mathbb R)$; since $\mathbb Q^8/\mathbb Z^8$ is dense in $\mathbb T^8$, periodic points are dense in $B_0(\mathbb R)$.

#### Proof of Part 2

By Adler–Weiss (1970), the hyperbolic toral automorphism $A \in \mathrm{SL}_2(\mathbb Z)$ on $\mathbb T^2$ admits a finite Markov partition $\mathcal M_0 = \{R_1, \ldots, R_k\}$ (rectangles bounded by segments of the stable and unstable eigenlines of $A$ through the origin) whose coding is a mixing SFT $\Sigma_{M_0}$ (with primitive $0$-$1$ transition matrix $M_0$) and a continuous, surjective, finite-to-one, Lebesgue-a.e. $1$-to-$1$ semiconjugacy $\pi_0 : \Sigma_{M_0} \to \mathbb T^2$.

Taking the $4$-fold Cartesian product $\mathcal M := \mathcal M_0^{\times 4}$ on $(\mathbb T^2)^4 \cong B_0(\mathbb R)$ produces a finite Markov partition for $\Phi_{h_0} \cong A^{\times 4}$ with symbolic coding $\Sigma_M = \Sigma_{M_0}^{\times 4}$, whose transition matrix is the Kronecker power $M = M_0^{\otimes 4}$ (again primitive, so $\Sigma_M$ is a mixing SFT), and semiconjugacy $\pi = \pi_0^{\times 4} : \Sigma_M \to B_0(\mathbb R)$ (continuous, surjective, finite-to-one, and a.e. $1$-to-$1$).

By Bowen's theorem on finite-to-one factor maps, $h_{\mathrm{top}}(\Sigma_M) = h_{\mathrm{top}}(\Phi_{h_0}) = 4 \log(9 + 4\sqrt{5})$. For the mixing SFT $\Sigma_M$ with primitive $0$-$1$ matrix $M$, the spectral radius is $\rho(M) = e^{h_{\mathrm{top}}(\Sigma_M)} = (9 + 4\sqrt{5})^4$, and by the Perron–Frobenius theorem,
$$
p_{\Sigma_M}(n) = \mathbf 1^{\mathsf T} M^{n-1} \mathbf 1 = c \, \rho(M)^n + o(\rho(M)^n) = \Theta\!\left((9 + 4\sqrt{5})^{4n}\right)
$$
for an explicit constant $c > 0$. Finally, for **any** subshift $\Sigma$ admitting a continuous surjective factor map $\Sigma \to B_0(\mathbb R)$ intertwining $\sigma$ and $\Phi_{h_0}$, topological entropy does not increase under continuous surjections, and the limit $\lim_{n \to \infty} \frac{1}{n}\log p_\Sigma(n)$ exists (by subadditivity) and equals $h_{\mathrm{top}}(\Sigma)$, yielding
$$
\lim_{n \to \infty} \frac{1}{n} \log p_\Sigma(n) = h_{\mathrm{top}}(\Sigma) \ge h_{\mathrm{top}}(\Phi_{h_0}) = 4 \log(9 + 4\sqrt{5}) > 0.
$$

#### Proof of Part 3

We prove directly that **every non-empty minimal sofic subshift is finite**. Let $X \subset \mathcal A^{\mathbb Z}$ be a non-empty sofic subshift. By definition, there exist a subshift of finite type $\Sigma \subset \mathcal B^{\mathbb Z}$ (which may be presented as the edge shift of a finite directed graph $G$) and a continuous shift-commuting surjection $\varphi : \Sigma \to X$. Since $X \ne \varnothing$, $\Sigma \ne \varnothing$, so $G$ contains a bi-infinite directed path $\cdots \to v_0 \to v_1 \to v_2 \to \cdots$. Because $G$ has finitely many vertices, the pigeonhole principle yields $0 \le i < j$ with $v_i = v_j$, giving a directed cycle of length $q := j - i \ge 1$ and hence a periodic point $z \in \Sigma$ with $\sigma^q(z) = z$. Then $y := \varphi(z) \in X$ satisfies $\sigma^q(y) = \varphi(\sigma^q(z)) = y$, so $X$ contains a periodic point $y$. If $X$ is minimal, the finite orbit $\mathcal O_\sigma(y)$ is a non-empty closed $\sigma$-invariant subset of $X$, forcing $X = \mathcal O_\sigma(y)$ to be finite.

Now apply this to $X_1$ and $X_2$: by Theorem 1, both $X_1$ and $X_2$ are minimal and infinite (indeed $p_{X_1}(n) = n + 1 \to \infty$ and $p_{X_2}(n) \ge c_1 n^3 \to \infty$; equivalently, any periodic point $y$ of period $q \ge 1$ would project via $\pi_1$ to a point satisfying $R_\theta^q(u) = u$, forcing $q\theta \in \mathbb Z$, contradicting $\theta \notin \mathbb Q$). Therefore, neither $X_1$ nor $X_2$ is sofic, and in particular neither is an SFT. $\square$

### Why New

This establishes a sharp **symbolic-dynamical dichotomy** inside a **single** smooth projective variety $Y/\mathbb Q$ with a single Manin $R$-equivalence class: the arithmetic slice $E^2(\mathbb R)$ supports minimal, uniquely ergodic, **non-sofic** subshifts of polynomial complexity ($n + 1$ and $\Theta(n^3)$), whereas the coupled word-problem slice $B_0(\mathbb R) = E^8(\mathbb R)$ supports a mixing **SFT** Markov coding of **exponential** complexity $\Theta((9 + 4\sqrt{5})^{4n})$ with dense torsion periodic points — directly mirroring the dynamical contrast between unipotent/parabolic arithmetic encoding and hyperbolic free-group encoding inside $Y$.

### Weakest Step

Part 2 invokes the classical Adler–Weiss (1970) theorem for the existence of a Markov partition of $(\mathbb T^2, A)$ rather than writing out the explicit geometric boundary rectangles of $A = \left(\begin{smallmatrix} 21 & -8 \\ 8 & -3 \end{smallmatrix}\right)$ by hand; all other steps (including the explicit eigenvalues, periodic point count, entropy, and non-soficity of $X_1$ and $X_2$) are completely self-contained.

---

## Theorem 3: Exact Recursion-Theoretic Complexity of the $[2]$-Invariant Manin Incidence Subshifts $\Sigma(K_e)$

### Statement

Let $L \subset Y^N \times E^2$ be the fixed smooth proper family of `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1), realizing a standard effective enumeration $(W_e)_{e \ge 0}$ of all c.e. subsets of $\mathbb N$ via
$$
L_{(eP, nP)}(\mathbb R) \cap [a^N]_{R, Y^N(\mathbb R)} \ne \varnothing \quad \Longleftrightarrow \quad n \in W_e \qquad (e, n \in \mathbb N).
$$
For each $e \in \mathbb N$, define the real Manin incidence readout and its closure in $E(\mathbb R) \cong \mathbb T$ (under $\phi : E(\mathbb R) \xrightarrow{\sim} \mathbb T$):
$$
S_e := \{n\theta \bmod 1 : n \ge 1,\; n \in W_e\} \subset \mathbb T, \qquad K_e := \overline{S_e}^{\,\mathbb T} \subset \mathbb T.
$$
Using the scalar multiplication edge $[2]$ of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), which acts on $E(\mathbb R) \cong \mathbb T$ as the doubling map $D_2(u) = 2u \pmod 1$ and is semiconjugate to the one-sided full shift $\sigma$ on $\{0, 1\}^{\mathbb N}$ via the binary map $\pi_2(\omega) := \sum_{k=0}^\infty \omega_k 2^{-k-1} \pmod 1$ ($\pi_2 \circ \sigma = D_2 \circ \pi_2$), define the **maximal $[2]$-invariant binary subshift** contained in $K_e$:
$$
\Sigma(K_e) := \bigl\{\omega \in \{0, 1\}^{\mathbb N} : \pi_2(\sigma^k(\omega)) \in K_e \text{ for all } k \ge 0\bigr\} = \bigcap_{k=0}^\infty \sigma^{-k}\bigl(\pi_2^{-1}(K_e)\bigr).
$$
Then:

1. **Computability of $\theta$ and exact descriptive class.** The real elliptic logarithm $\theta = \phi(P)$ is a **computable real number**. For every $e \in \mathbb N$, $K_e$ is an **overt ($\Sigma^0_1$-hit / lower semicomputable)** closed subset of $\mathbb T$, and the language $\mathcal L(\Sigma(K_e)) := \{w \in \{0, 1\}^{<\mathbb N} : [w] \cap \Sigma(K_e) \ne \varnothing\}$ is **$\Pi^0_2$** uniformly in $e$. (In contrast, $K_e$ is not in general a $\Pi^0_1$ closed set, nor is $\Sigma(K_e)$ in general an effective $\Pi^0_1$ subshift.)

2. **$\Pi^0_2$-completeness of non-emptiness.** The index set of non-empty $[2]$-invariant Manin incidence subshifts
   $$
   \mathcal N := \{e \in \mathbb N : \Sigma(K_e) \ne \varnothing\}
   $$
   is **$\Pi^0_2$-complete** under computable many-one reductions.

3. **$\Sigma^0_3$-completeness of positive topological entropy.** The index set of $[2]$-invariant Manin incidence subshifts with positive topological entropy
   $$
   \mathcal H_+ := \{e \in \mathbb N : h_{\mathrm{top}}(\Sigma(K_e)) > 0\}
   $$
   is **$\Sigma^0_3$-complete** under computable many-one reductions.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1, Section 6, and Appendix): the smooth proper family $L \subset Y^N \times E^2$ realizing $(W_e)_{e \ge 0}$, the real incidence readout closures $K_e$, and the scalar isogeny edge $[2]$ on $E$.
- Brattka–Weihrauch (1999), *Computability on subsets of Euclidean space I: Closed and compact subsets*, Theoret. Comput. Sci. 219, 65–93 (overt vs. $\Pi^0_1$ closed sets).
- Soare (1987), *Recursively Enumerable Sets and Degrees* ($\Pi^0_2$-completeness of $\mathrm{Inf}$ and $\Sigma^0_3$-completeness of $\mathrm{Inf}_\exists$); Walters (1982), *An Introduction to Ergodic Theory* (Variational Principle for topological entropy).

### Proof

#### Proof of Part 1

**Computability of $\theta = \phi(P)$.** The normalized real elliptic logarithm of $P = (3, 5)$ on $E : y^2 = x^3 - 2$ is the ratio $\theta = \frac{\omega_P}{\Omega}$ (or $1 - \frac{\omega_P}{\Omega}$ to place $\theta \in (0, 1/2)$), where
$$
\Omega := 2 \int_{\sqrt[3]{2}}^{\infty} \frac{dx}{\sqrt{x^3 - 2}}, \qquad \omega_P := \int_{3}^{\infty} \frac{dx}{\sqrt{x^3 - 2}}.
$$
Substituting $x = \sqrt[3]{2} + t^2$ ($dx = 2t\,dt$) removes the integrable singularity at $\sqrt[3]{2}$ completely:
$$
\Omega = 4 \int_{0}^{\infty} \frac{dt}{\sqrt{3 \cdot 2^{2/3} + 3 \cdot 2^{1/3} t^2 + t^4}}, \qquad \omega_P = 2 \int_{\sqrt{3 - \sqrt[3]{2}}}^{\infty} \frac{dt}{\sqrt{3 \cdot 2^{2/3} + 3 \cdot 2^{1/3} t^2 + t^4}}.
$$
Here the integrand is smooth, positive, computable, and bounded above by $t^{-2}$ for $t \ge 1$ (so the tail $\int_M^\infty$ is at most $M^{-1}$), with computable derivative bound on $[0, M]$. Standard Riemann-sum truncation therefore computes $\Omega > 0$ and $\omega_P$ to any rational precision $2^{-k}$ effectively, proving that $\theta = \phi(P)$ is a computable real number.

**Overtness of $K_e$ and $\Pi^0_2$ language of $\Sigma(K_e)$.** For any open interval $U = (p, q) \subset \mathbb T$ with rational endpoints, $U \cap K_e \ne \varnothing \iff U \cap S_e \ne \varnothing \iff \exists n \ge 1\,(n \in W_e \land n\theta \bmod 1 \in (p, q))$. Since $\theta$ is computable and irrational, $n\theta \bmod 1 \in (p, q)$ is $\Sigma^0_1$, so $K_e$ is overt uniformly in $e$.

Now fix a finite word $w \in \{0, 1\}^N$ ($N \ge 0$), and let $I_w := \pi_2([w]) = [a_w, a_w + 2^{-N}] \subset \mathbb T$ (with $I_\varnothing = \mathbb T$). We claim:
$$
[w] \cap \Sigma(K_e) \ne \varnothing \quad \Longleftrightarrow \quad I_w \cap \bigcap_{k=0}^\infty D_2^{-k}(K_e) \ne \varnothing.
$$
The forward implication is immediate from $\pi_2 \circ \sigma = D_2 \circ \pi_2$. Conversely, for any $u \in I_w \cap \bigcap_{k=0}^\infty D_2^{-k}(K_e)$, there exists $\omega \in [w]$ with $\pi_2(\omega) = u$ (explicitly, $\omega = w 0^\infty$ if $u = a_w$, $\omega = w 1^\infty$ if $u = a_w + 2^{-N}$, and the unique binary expansion of $u$ if $u \in \operatorname{int}(I_w)$); then $\pi_2(\sigma^k(\omega)) = D_2^k(u) \in K_e$ for all $k \ge 0$, so $\omega \in [w] \cap \Sigma(K_e)$.

For each $m \ge 1$, let $\mathcal U_m$ be the finite open cover of $\mathbb T$ by the $2^{m+1}$ open intervals $U_{m, j} := \bigl(\frac{j}{2^{m+1}}, \frac{j+2}{2^{m+1}}\bigr) \pmod 1$ ($0 \le j < 2^{m+1}$), each of length $2^{-m}$. We claim:
$$
I_w \cap \bigcap_{k=0}^\infty D_2^{-k}(K_e) \ne \varnothing \quad \Longleftrightarrow \quad \forall L \ge 1\; \forall m \ge 1\; \exists U \in \mathcal U_m\; \Bigl(U \cap I_w \ne \varnothing \;\land\; \forall k < L\; \bigl(D_2^k(U) \cap S_e \ne \varnothing\bigr)\Bigr). \tag{$\star$}
$$
- $(\Rightarrow)$: If $u \in I_w \cap \bigcap_{k \ge 0} D_2^{-k}(K_e)$, pick $U \in \mathcal U_m$ containing $u$. Then $U \cap I_w \ne \varnothing$, and for every $k < L$, $D_2^k(u) \in D_2^k(U) \cap K_e$. Since $D_2$ is an open map on $\mathbb T$, $D_2^k(U)$ is open, so $D_2^k(U) \cap K_e \ne \varnothing \implies D_2^k(U) \cap S_e \ne \varnothing$.
- $(\Leftarrow)$: For each $L \ge 1$, apply the right-hand side with $m = L$ to obtain $U_L \in \mathcal U_L$ with $U_L \cap I_w \ne \varnothing$ and $D_2^k(U_L) \cap S_e \ne \varnothing$ for all $k < L$. Choose $u_L \in U_L \cap I_w$. By compactness of $I_w$, pass to a convergent subsequence $u_{L_r} \to u \in I_w$. For any fixed $k \ge 0$ and any $L_r > k$, pick $v_r \in U_{L_r}$ with $D_2^k(v_r) \in S_e \subset K_e$. Since $\operatorname{diam}(U_{L_r}) = 2^{-L_r} \to 0$, we have $v_r \to u$, so by continuity of $D_2^k$ and closedness of $K_e$, $D_2^k(u) = \lim_{r \to \infty} D_2^k(v_r) \in K_e$. Thus $u \in I_w \cap \bigcap_{k \ge 0} D_2^{-k}(K_e)$.

Because $U \cap I_w \ne \varnothing$ is decidable, $D_2^k(U) \cap S_e \ne \varnothing$ is $\Sigma^0_1$ (uniformly in $e, U, k$), and bounded quantifiers $\exists U \in \mathcal U_m$ and $\forall k < L$ preserve $\Sigma^0_1$, the right-hand side of ($\star$) is **$\Pi^0_2$** uniformly in $e$ and $w$. (Note also that $K_e$ is not in general $\Pi^0_1$-closed: $K_e = \varnothing \iff W_e \setminus \{0\} = \varnothing$ is $\Pi^0_1$-complete, whereas emptiness of a $\Pi^0_1$-closed subset of $\mathbb T$ is $\Sigma^0_1$ by compactness.)

#### Proof of Part 2

**Upper bound ($\mathcal N \in \Pi^0_2$).** Applying ($\star$) to the empty word $w = \varnothing$ ($I_\varnothing = \mathbb T$) expresses $\Sigma(K_e) \ne \varnothing$ directly as a $\Pi^0_2$ predicate of $e$.

**Lower bound ($\Pi^0_2$-hardness).** We reduce from the $\Pi^0_2$-complete set $\mathrm{Inf} := \{i \in \mathbb N : W_i \text{ is infinite}\}$. Given $i \in \mathbb N$, define a c.e. set $W_{g(i)}$ (with index $g(i)$ computable from $i$ by the $s$-$m$-$n$ theorem) as follows: whenever $W_i$ enumerates its $k$-th distinct element ($k \ge 1$), search for the least $n \ge 1$ satisfying
$$
\frac{1}{2^{k+2}} < n\theta \bmod 1 < \frac{1}{2^{k+1}}
$$
and enumerate $n$ into $W_{g(i)}$. Because $\theta$ is computable and irrational, $\{n\theta \bmod 1 : n \ge 1\}$ is dense in $\mathbb T$, so every search terminates.
- If $i \in \mathrm{Inf}$, then $S_{g(i)}$ contains a point in $(2^{-k-2}, 2^{-k-1})$ for every $k \ge 1$, so $0 \in \overline{S_{g(i)}} = K_{g(i)}$. Since $D_2(0) = 0$, the sequence $0^\infty$ lies in $\Sigma(K_{g(i)})$, hence $g(i) \in \mathcal N$.
- If $i \notin \mathrm{Inf}$, then $S_{g(i)}$ is finite, so $K_{g(i)} = S_{g(i)}$ is a finite subset of $\{n\theta \bmod 1 : n \ge 1\}$. Every point of $K_{g(i)}$ is irrational, whereas any forward $D_2$-orbit contained in a finite set must be eventually periodic ($2^a u \equiv 2^b u \pmod 1$ for some $a > b \ge 0$), forcing $(2^a - 2^b)u \in \mathbb Z$ and hence $u \in \mathbb Q$, a contradiction. Therefore $\Sigma(K_{g(i)}) = \varnothing$, so $g(i) \notin \mathcal N$.

Thus $\mathcal N$ is $\Pi^0_2$-complete.

#### Proof of Part 3

**Upper bound ($\mathcal H_+ \in \Sigma^0_3$).** For any subshift $\Sigma \subset \{0, 1\}^{\mathbb N}$, submultiplicativity of the factor complexity $p_\Sigma(N) = |\mathcal L_N(\Sigma)|$ implies (by Fekete's lemma) that $h_{\mathrm{top}}(\Sigma) = \lim_{N \to \infty} \frac{\log p_\Sigma(N)}{N} = \inf_{N \ge 1} \frac{\log p_\Sigma(N)}{N}$ (with $h_{\mathrm{top}}(\varnothing) = 0$ by convention). Therefore:
$$
h_{\mathrm{top}}(\Sigma(K_e)) > 0 \quad \Longleftrightarrow \quad \exists q \ge 1\; \forall N \ge 1\; \bigl(p_{\Sigma(K_e)}(N)^q \ge 2^N\bigr).
$$
Check both directions: if $h_{\mathrm{top}}(\Sigma(K_e)) > 0$, choose $q \ge 1$ with $\frac{\log 2}{q} \le h_{\mathrm{top}}(\Sigma(K_e)) \le \frac{\log p_{\Sigma(K_e)}(N)}{N}$ for all $N \ge 1$, giving $p_{\Sigma(K_e)}(N)^q \ge 2^N$; conversely, if $p_{\Sigma(K_e)}(N)^q \ge 2^N$ for all $N \ge 1$, then $h_{\mathrm{top}}(\Sigma(K_e)) \ge \frac{\log 2}{q} > 0$.

For fixed $N, q \ge 1$, the condition $p_{\Sigma(K_e)}(N)^q \ge 2^N$ is equivalent to the existence of a subset $F \subseteq \{0, 1\}^N$ of size $\lceil 2^{N/q} \rceil$ such that $[w] \cap \Sigma(K_e) \ne \varnothing$ for every $w \in F$. Since there are only finitely many such subsets $F$ of $\{0, 1\}^N$, this is a finite Boolean combination of the $\Pi^0_2$ predicates ($\star$), hence $\Pi^0_2$. Prefixing $\forall N \ge 1$ keeps the predicate $\Pi^0_2$, and prefixing $\exists q \ge 1$ places $\mathcal H_+$ in $\Sigma^0_3$.

**Lower bound ($\Sigma^0_3$-hardness).** We reduce from the standard $\Sigma^0_3$-complete set
$$
\mathrm{Inf}_\exists := \bigl\{i \in \mathbb N : \exists r \ge 1\; (W_i^{[r]} \text{ is infinite})\bigr\},
$$
where $W_i^{[r]} := \{x \in \mathbb N : \langle r, x \rangle \in W_i\}$ is the $r$-th column of $W_i$.

For each $r \ge 1$, define two finite binary blocks
$$
A_r := 1\,0^{2r}\,1\,0, \qquad B_r := 1\,0^{2r+1}\,1\,0,
$$
and let $\Lambda_r \subset \{0, 1\}^{\mathbb N}$ be the subshift consisting of all infinite concatenations of blocks from $\{A_r, B_r\}$ together with all their shifts. Note that:
1. $\Lambda_r$ is closed and $\sigma$-invariant, and $h_{\mathrm{top}}(\Lambda_r) \ge \frac{\log 2}{2r + 4} > 0$: since $A_r$ and $B_r$ are uniquely decodable (distinguished by the run of $2r$ versus $2r+1$ zeros between consecutive $1$'s) and have length $\le 2r + 4$, there are at least $2^k$ distinct prefixes of length $k(2r + 4)$ in $\mathcal L(\Lambda_r)$.
2. Every $\omega \in \Lambda_r$ has runs of $0$'s of length in $\{1, 2r, 2r+1\}$ and no adjacent $1$'s, so $\Lambda_r$ contains no eventually constant sequences; hence $\pi_2 : \Lambda_r \to C_r := \pi_2(\Lambda_r) \subset \mathbb T$ is a homeomorphism onto a compact $D_2$-invariant set $C_r \subset \mathbb T$.
3. The set of periodic sequences in $\Lambda_r$ (formed by repeating finite non-empty words over $\{A_r, B_r\}$ and taking their shifts) projects under $\pi_2$ to a uniformly computably enumerable dense subset $\{d_{r, 1}, d_{r, 2}, \ldots\} \subset C_r$ of computable rational points.
4. Crucially, in **any** $\omega \in \Lambda_r$, if $\omega$ has three $1$'s at indices $i_1 < i_2 < i_3$, then at least one of the two runs of $0$'s between them must have length $\ge 2r$ (since the runs of $0$'s alternate between length $1$ and length $\in \{2r, 2r+1\}$), so $i_3 - i_1 \ge 2r + 2$.

Given $i \in \mathbb N$, define a c.e. set $W_{g(i)}$ (with index $g(i)$ computable from $i$) as follows: in parallel over all $r \ge 1$ and $k \ge 1$, whenever $W_i^{[r]}$ has enumerated at least $k$ distinct elements, for each $j \in \{1, \ldots, k\}$ search for the least $n \ge 1$ such that
$$
|n\theta - d_{r, j}|_{\mathbb T} < 2^{-k - r},
$$
and enumerate $n$ into $W_{g(i)}$.

We verify that $i \in \mathrm{Inf}_\exists \iff g(i) \in \mathcal H_+$:
- **Case 1 ($i \in \mathrm{Inf}_\exists$).** Fix $r \ge 1$ such that $W_i^{[r]}$ is infinite. Then for every $j \ge 1$ and every $k \ge j$, $S_{g(i)}$ contains a point within $2^{-k-r}$ of $d_{r, j}$. Hence $d_{r, j} \in \overline{S_{g(i)}} = K_{g(i)}$ for all $j \ge 1$. By density of $\{d_{r, j}\}_{j \ge 1}$ in $C_r$ and closedness of $K_{g(i)}$, we have $C_r \subseteq K_{g(i)}$, whence $\Lambda_r \subseteq \Sigma(K_{g(i)})$ and
  $$
  h_{\mathrm{top}}(\Sigma(K_{g(i)})) \ge h_{\mathrm{top}}(\Lambda_r) \ge \frac{\log 2}{2r + 4} > 0,
  $$
  so $g(i) \in \mathcal H_+$.
- **Case 2 ($i \notin \mathrm{Inf}_\exists$).** Then $W_i^{[r]}$ is finite for every $r \ge 1$, so each fixed $r$ contributes only finitely many points to $S_{g(i)}$. Let $u \in K_{g(i)} \setminus S_{g(i)}$ be any accumulation point of $S_{g(i)}$. Then $u = \lim_{m \to \infty} s_m$ where $s_m \in S_{g(i)}$ was enumerated at some $(r_m, k_m, j_m)$ with $r_m \to \infty$ and $|s_m - d_{r_m, j_m}|_{\mathbb T} < 2^{-k_m - r_m} \le 2^{-r_m}$. Write $d_{r_m, j_m} = \pi_2(\omega^{(m)})$ with $\omega^{(m)} \in \Lambda_{r_m}$. By compactness of $\{0, 1\}^{\mathbb N}$, pass to a convergent subsequence $\omega^{(m)} \to \omega \in \{0, 1\}^{\mathbb N}$; by continuity of $\pi_2$, $u = \lim_{m \to \infty} d_{r_m, j_m} = \pi_2(\omega)$. If $\omega$ contained three $1$'s at indices $i_1 < i_2 < i_3$, then for all sufficiently large $m$, $\omega^{(m)}$ would agree with $\omega$ on $[0, i_3]$ and hence satisfy $i_3 - i_1 \ge 2r_m + 2$ by property (4), impossible as $r_m \to \infty$. Thus $\omega$ contains at most two $1$'s, so $u$ belongs to the countable set $\mathcal D_{\le 2} := \{\pi_2(\omega) : \sum_{j=0}^\infty \omega_j \le 2\}$.

  Consequently, $K_{g(i)} \subseteq S_{g(i)} \cup \mathcal D_{\le 2}$ is **countable**. Since $\pi_2$ is at most $2$-to-$1$, the subshift $\Sigma(K_{g(i)}) \subseteq \pi_2^{-1}(K_{g(i)})$ is also **countable**. By the Variational Principle, $h_{\mathrm{top}}(\Sigma(K_{g(i)})) = \sup_\mu h_\mu(\Sigma(K_{g(i)}))$ over all ergodic $\sigma$-invariant Borel probability measures $\mu$ on $\Sigma(K_{g(i)})$. Every Borel probability measure on a countable space is purely atomic, so an ergodic $\sigma$-invariant measure must be supported on a single finite periodic orbit, which has metric entropy $0$. Therefore $h_{\mathrm{top}}(\Sigma(K_{g(i)})) = 0$, so $g(i) \notin \mathcal H_+$.

This proves that $\mathcal H_+$ is $\Sigma^0_3$-complete. $\square$

### Why New

In `EightManinClassTheorems/EightManinClassTheorems.md` (Section 6), uncountability of the real Manin incidence closure $K_e$ is shown to be $\Sigma^1_1$-complete. Coupling $K_e$ with the **actual $[2]$-isogeny edge** of the same $R$-chain graph produces the canonical binary subshift $\Sigma(K_e)$ and reveals an exact **arithmetical** complexity hierarchy: overtness of $K_e$ yields a $\Pi^0_2$ subshift language (not $\Pi^0_1$), non-emptiness collapses by compactness from $\Sigma^1_1$ down to **$\Pi^0_2$-completeness**, and positive topological entropy jumps to **$\Sigma^0_3$-completeness**.

### Weakest Step

Case 2 of Part 3 invokes the Variational Principle to deduce $h_{\mathrm{top}}(\Sigma) = 0$ for every countable subshift $\Sigma$; this is completely standard and could also be proved elementarily via Cantor–Bendixson rank without ergodic theory, at the cost of a slightly longer argument.

---

## Candidates Examined and Killed

| Candidate | Verdict | Exact Mathematical Barrier / Reason Killed |
| :--- | :--- | :--- |
| **1. Claiming $K_e$ is an effective ($\Pi^0_1$) closed set and $\Sigma(K_e)$ is a $\Pi^0_1$ (effective) subshift.** | **KILLED** | Since $K_e = \overline{S_e}$ is the closure of a c.e. set, $K_e$ is *overt* ($\Sigma^0_1$-hit), **not** in general $\Pi^0_1$-closed. Indeed, $K_e = \varnothing \iff W_e \setminus \{0\} = \varnothing$ is $\Pi^0_1$-complete, whereas emptiness of a $\Pi^0_1$-closed subset of $\mathbb T$ is $\Sigma^0_1$ by compactness. Correspondingly, $\mathcal L(\Sigma(K_e))$ is $\Pi^0_2$, not co-c.e. ($\Pi^0_1$). |
| **2. Claiming $\{e : \Sigma(K_e) \ne \varnothing\}$ is $\Sigma^1_1$-complete (by analogy with uncountability of $K_e$ in Section 6 of `EightManinClassTheorems/EightManinClassTheorems.md`).** | **KILLED** | Blocked by compactness of $\mathbb T$: $\bigcap_{k=0}^\infty D_2^{-k}(K_e) \ne \varnothing$ is equivalent to the finite-intersection approximation condition ($\star$), which is $\Pi^0_2$. Thus non-emptiness of $\Sigma(K_e)$ is $\Pi^0_2$-complete (Theorem 3(2)), strictly below $\Sigma^1_1$. |
| **3. Proving the lower bound $p_{X_2}(n) = \Omega(n^3)$ by equating $p_{X_2}(n)$ with the number of faces $F_n$ of $\mathbb T^2 \setminus \Gamma_n$.** | **KILLED** | Unlike the $1$-D Sturmian case where every cylinder $C_1(w)$ is connected, in $2$-D the slanted strip $T_\theta^{-k}(\mathbb T \times J_0)$ winds $2k$ times around $\mathbb T^2$, so an atom $C_2(w)$ can be disconnected (multiple faces of $\mathbb T^2 \setminus \Gamma_n$ can share the same word $w$). A valid lower bound requires separating atoms, accomplished in Theorem 1 via the Uniform Fourier Separation Lemma and shifted well-separated rectangles. |
| **4. Proving $p_{X_2}(n) = \Omega(n^3)$ by assuming the Sturmian intervals $I(a)$ ($a \in \mathcal L_n(X_1)$) satisfy $\max_a |I(a)| = O(1/n)$.** | **KILLED** | The bound $\max_a |I(a)| = O(1/n)$ holds for all $n$ only when $\theta$ has bounded partial quotients (is badly approximable). Whether the real elliptic logarithm $\theta = \phi(P)$ of $P = (3, 5)$ on $E: y^2 = x^3 - 2$ has bounded partial quotients is a wide-open problem in transcendence theory. Theorem 1 completely avoids any Diophantine hypothesis on $\theta$. |

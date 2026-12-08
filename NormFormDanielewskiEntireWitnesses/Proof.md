# Norm-form Danielewski varieties and rigid entire witnesses: proofs

**Status: written proof, not independently audited.**

## 0. Setting and notation

Let $\mathcal{O} = \mathcal{O}(\mathbb{C})$ be the ring of entire functions of one complex variable, $M = \operatorname{Frac}(\mathcal{O})$ the field of meromorphic functions on $\mathbb{C}$, and $K = \mathbb{C}(z) \subset M$. We follow the framework of [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/) and [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/):

- For a polynomial system $S \subset \bar{\mathbb{Q}}[z][x_1, \dots, x_n]$ and an entire solution (*witness*) $p \in \mathcal{O}^n$, let $V = V_p \subset \mathbb{A}^n_K$ be the Zariski closure of $p$ over $K$. Since $M$ is a field, $V$ is irreducible over $K$ and evaluation $K[V] \to M$, $f \mapsto f(p)$, is injective.
- A witness $p$ with closure $V$ is *rigid at $(\Sigma, N)$ in a function $f \in K[V]$* (for a finite set $\Sigma \subset \mathbb{C}$ and an integer $N \ge 0$) if every witness $p' \in V(M) \cap \mathcal{O}^n$ having the same $N$-jet as $p$ at every point of $\Sigma$ satisfies $f(p') = f(p)$.
- Since $K$ is algebraically closed in $M$, $f(p)$ is transcendental over $K$ if and only if $f \notin \bar{K} \cap K[V] = K$.

In [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/), Theorem 5 showed that twisted Danielewski surfaces $u^2 - d(z)v^2 = p(z, w)$ admit no rigid witnesses in any transcendental function under two hypotheses: (i) $d$ is squarefree, and (ii) $|\Sigma \cap Z(d)| \le 1$, noting an apparent $\mathbb{Z}/2$ sign obstruction when $\Sigma$ contains two or more zeros of $d$.

Here we show that there is **no sign obstruction** at any number of ramified points, remove the squarefree hypothesis completely, and extend the non-rigidity theorem to arbitrary finite Galois norm-form Danielewski varieties $N_{L/K}(u_1, \dots, u_m) = p(z, w_1, \dots, w_r)$.

---

## 1. Norm-one holomorphic units on finite Galois branched covers of $\mathbb{C}$

Let $L/K$ be a finite Galois extension of $K = \mathbb{C}(z)$ of degree $m = [L : K] \ge 2$ with Galois group $G = \operatorname{Gal}(L/K)$. Let $\pi: C' \to \mathbb{C}$ be the normalization of $\mathbb{A}^1_{\mathbb{C}} = \mathbb{C}$ in $L$. Then $C'$ is a smooth connected non-compact Riemann surface (an affine algebraic curve over $\mathbb{C}$, hence a 1-dimensional Stein manifold) equipped with a faithful holomorphic $G$-action whose quotient is $C'/G \cong \mathbb{C}$.

Let $B = \{r_1, \dots, r_k\} \subset \mathbb{C}$ be the finite branch locus of $\pi$. Since $\mathbb{C}$ is simply connected and $m \ge 2$, we have $k \ge 1$. For each $s \in \mathbb{C}$, $G$ acts transitively on the fibre $\pi^{-1}(s)$, so all points $P \in \pi^{-1}(s)$ have the same ramification index $e_s \mid m$ and the fibre has cardinality $g_s = m / e_s$. For $r_j \in B$, write $e_j := e_{r_j}$, $g_j := g_{r_j}$, and $\pi^{-1}(r_j) = \{R_{j, 1}, \dots, R_{j, g_j}\}$.

For $H \in \mathcal{O}(C')$, define its norm $N(H) := \prod_{\sigma \in G} \sigma(H) \in \mathcal{O}(C')^G = \pi^*\mathcal{O}(\mathbb{C})$, where $(\sigma H)(P) := H(\sigma^{-1} P)$ (or equivalently $H(\sigma P)$; since $G$ is a group, the product over all $\sigma \in G$ is the same). Denote by
$$
\mathcal{O}(C')^*_{N=1} := \{B \in \mathcal{O}(C')^* : N(B) = 1\}
$$
the multiplicative group of nowhere-vanishing holomorphic functions on $C'$ of norm $1$. For any $B \in \mathcal{O}(C')^*_{N=1}$ and any $r_j \in B$, the norm identity at $r_j$ reads
$$
1 = N(B)(r_j) = \left(\prod_{\ell=1}^{g_j} B(R_{j, \ell})\right)^{e_j},
$$
because each point $R_{j, \ell}$ appears $e_j$ times as $\sigma(R_{j, 1})$ when $\sigma$ ranges over $G$. Hence $\prod_{\ell=1}^{g_j} B(R_{j, \ell}) \in \mu_{e_j}$, where $\mu_e := \{\zeta \in \mathbb{C}^* : \zeta^e = 1\}$.

**Lemma 1 (Constructing norm-one units with prescribed cohomology class).** For every cohomology class $\alpha \in H^1(C', \mathbb{Z})$, there exists $B_0 \in \mathcal{O}(C')^*_{N=1}$ whose class $[B_0] := \left[\frac{1}{2\pi i}\frac{dB_0}{B_0}\right] \in H^1(C', \mathbb{Z})$ equals $\alpha$.

*Proof.* Since $C'$ is a non-compact Riemann surface, $H^1(C', \mathcal{O}_{C'}) = 0$ (Behnke–Stein theorem; Forster, *Lectures on Riemann Surfaces*, Theorem 26.1). The exponential sheaf exact sequence $0 \to \mathbb{Z} \to \mathcal{O}_{C'} \xrightarrow{\exp(2\pi i \cdot)} \mathcal{O}_{C'}^* \to 0$ therefore yields a surjection
$$
\mathcal{O}(C')^* \longrightarrow H^1(C', \mathbb{Z}), \qquad F \longmapsto [F] = \left[\frac{1}{2\pi i}\frac{dF}{F}\right].
$$
Choose $F \in \mathcal{O}(C')^*$ with $[F] = \alpha$. Its norm $N(F) \in \mathcal{O}(C')^*$ is $G$-invariant, so it descends to a nowhere-vanishing entire function $\tilde{N} \in \mathcal{O}(\mathbb{C})^*$ with $N(F) = \pi^*\tilde{N}$. Since $\mathbb{C}$ is simply connected, there exists $\tilde{h} \in \mathcal{O}(\mathbb{C})$ with $\tilde{N} = \exp(\tilde{h})$. Set
$$
B_0 := F \cdot \pi^*\exp(-\tilde{h}/m) \in \mathcal{O}(C')^*.
$$
Then $N(B_0) = N(F) \cdot \pi^*\exp(-m \cdot \tilde{h}/m) = \pi^*\tilde{N} \cdot \pi^*\tilde{N}^{-1} = 1$, so $B_0 \in \mathcal{O}(C')^*_{N=1}$. Because $\pi^*\exp(-\tilde{h}/m)$ is a global exponential on $C'$, its cohomology class vanishes, whence $[B_0] = [F] = \alpha$. $\square$

**Theorem 1 (Surjectivity of norm-one units onto local roots of unity).** The group homomorphism
$$
\Psi: \mathcal{O}(C')^*_{N=1} \longrightarrow \bigoplus_{j=1}^k \mu_{e_j}, \qquad B \longmapsto \left(\prod_{\ell=1}^{g_j} B(R_{j, \ell})\right)_{j=1}^k,
$$
is surjective.

*Proof.* Write $\zeta_e := \exp(2\pi i / e)$. We must show that for any tuple of integers $(N_1, \dots, N_k) \in \mathbb{Z}^k$, there exists $B_1 \in \mathcal{O}(C')^*_{N=1}$ such that $\prod_{\ell=1}^{g_j} B_1(R_{j, \ell}) = \zeta_{e_j}^{N_j}$ for all $j = 1, \dots, k$.

If $k = 1$, then $C' \to \mathbb{C}$ is branched over a single point $r_1$. Since $\mathbb{C} \setminus \{r_1\}$ has cyclic fundamental group $\mathbb{Z}$, $G$ is cyclic of order $m$, $e_1 = m$, $g_1 = 1$, and the constant function $B_1 := \zeta_m^{N_1} \in \mathcal{O}(C')^*_{N=1}$ satisfies $B_1(R_{1,1}) = \zeta_m^{N_1}$.

Assume $k \ge 2$. Choose a piecewise-linear simple arc $T \subset \mathbb{C}$ passing through $r_1, r_2, \dots, r_k$ in order, consisting of $k-1$ open edges $I_j^\circ$ ($j = 1, \dots, k-1$) connecting $r_j$ to $r_{j+1}$. Consider the finite connected 1-complex (graph) $\Gamma := \pi^{-1}(T) \subset C'$. Its vertex set is $V(\Gamma) = \bigsqcup_{j=1}^k \pi^{-1}(r_j) = \{R_{j, \ell} : 1 \le j \le k,\; 1 \le \ell \le g_j\}$. Since each open edge $I_j^\circ$ lies in the unramified locus $\mathbb{C} \setminus B$, $\pi^{-1}(I_j)$ consists of $m$ edges on which $G$ acts freely and transitively; fix one lift $\gamma_j$ of $I_j$ (oriented from some vertex in $\pi^{-1}(r_j)$ to some vertex in $\pi^{-1}(r_{j+1})$), so the edge set of $\Gamma$ is $E(\Gamma) = \{\sigma(\gamma_j) : 1 \le j \le k-1,\; \sigma \in G\}$.

*Claim: the inclusion $\Gamma \hookrightarrow C'$ induces an isomorphism $H_1(\Gamma, \mathbb{Z}) \xrightarrow{\sim} H_1(C', \mathbb{Z})$.* Indeed, there is an ambient homeomorphism of $\mathbb{C}$ taking $T$ to the real interval $[1, k] \subset \mathbb{C}$ with $r_j \mapsto j$, and a strong deformation retraction $H_s: \mathbb{C} \to \mathbb{C}$ ($s \in [0, 1]$) onto $T$ such that $H_s|_{T} = \mathrm{id}_T$, $H_s(\mathbb{C} \setminus B) \subset \mathbb{C} \setminus B$ for all $s < 1$, and within a small disjoint disk $D_j$ around each $r_j$ the retraction is radial toward $T \cap D_j$. Since $\pi$ is an unbranched covering over $\mathbb{C} \setminus B$, $H_s$ lifts uniquely to a homotopy $\widetilde{H}_s$ on $C' \setminus \pi^{-1}(B)$ starting at $\mathrm{id}$, and because each component of $\pi^{-1}(D_j)$ is a topological disk around one $R_{j, \ell}$ on which $\pi$ is $w \mapsto w^{e_j}$, the radial lift extends continuously across every $R_{j, \ell}$ to a strong deformation retraction of $C'$ onto $\Gamma$.

Now define a vertex function $L: V(\Gamma) \to \mathbb{Q}$ and an integer edge function $n: E(\Gamma) \to \mathbb{Z}$ by
$$
L(R_{j, \ell}) := \frac{N_j}{m} \quad (1 \le j \le k,\; 1 \le \ell \le g_j),
$$
and for each $j = 1, \dots, k-1$,
$$
n(\gamma_j) := N_j - N_{j+1}, \qquad n(\sigma(\gamma_j)) := 0 \quad (\sigma \in G \setminus \{1\}).
$$
Define a real 1-cochain $\phi \in C^1(\Gamma, \mathbb{R})$ by
$$
\phi(e) := L(\operatorname{end}(e)) - L(\operatorname{start}(e)) + n(e) \qquad (e \in E(\Gamma)).
$$
We verify two properties of $\phi$:

1. *Integrality on cycles.* For any 1-cycle $c = \sum_{e \in E(\Gamma)} c_e e \in Z_1(\Gamma, \mathbb{Z}) = H_1(\Gamma, \mathbb{Z})$, the coboundary $\delta L$ vanishes on $c$, so $\phi(c) = \sum_e c_e n(e) \in \mathbb{Z}$. Thus $\phi|_{H_1(\Gamma, \mathbb{Z})}$ defines an integral cohomology class $\alpha \in H^1(\Gamma, \mathbb{Z}) \cong H^1(C', \mathbb{Z})$.
2. *Zero trace on each lifted edge.* For each $j = 1, \dots, k-1$, every edge $\sigma(\gamma_j)$ goes from $\pi^{-1}(r_j)$ to $\pi^{-1}(r_{j+1})$, so $L(\operatorname{end}(\sigma(\gamma_j))) - L(\operatorname{start}(\sigma(\gamma_j))) = (N_{j+1} - N_j)/m$. Summing over all $\sigma \in G$ gives
$$
\sum_{\sigma \in G} \phi(\sigma(\gamma_j)) = m \cdot \frac{N_{j+1} - N_j}{m} + (N_j - N_{j+1}) = 0.
$$

By Lemma 1, choose $B_0 \in \mathcal{O}(C')^*_{N=1}$ with $[B_0] = \alpha$, and set $\beta_0 := \frac{1}{2\pi i}\frac{dB_0}{B_0}$. Then $\beta_0$ is a closed holomorphic 1-form on $C'$ whose integral over every cycle $c \in H_1(\Gamma, \mathbb{Z})$ equals $\alpha(c) = \phi(c)$. Hence the $\mathbb{C}$-valued 1-cochain $e \mapsto \int_e \beta_0 - \phi(e)$ vanishes on $H_1(\Gamma, \mathbb{Z})$ and is therefore a coboundary: there exists $u: V(\Gamma) \to \mathbb{C}$ such that
$$
\int_e \beta_0 = \phi(e) + u(\operatorname{end}(e)) - u(\operatorname{start}(e)) \qquad \text{for all } e \in E(\Gamma).
$$
Since $N(B_0) = 1$, we have $\sum_{\sigma \in G} \sigma^*\beta_0 = 0$, and therefore $\sum_{\sigma \in G} \int_{\sigma(\gamma_j)} \beta_0 = 0$ for every $j = 1, \dots, k-1$. Using $\sum_{\sigma \in G} \phi(\sigma(\gamma_j)) = 0$, we obtain
$$
\sum_{\sigma \in G} u(\operatorname{end}(\sigma(\gamma_j))) = \sum_{\sigma \in G} u(\operatorname{start}(\sigma(\gamma_j))).
$$
Because $G$ acts transitively on $\pi^{-1}(r_j)$ with stabilizer of size $e_j$, the sum $\sum_{\sigma \in G} u(\sigma(R_{j, 1}))$ equals $e_j \sum_{\ell=1}^{g_j} u(R_{j, \ell})$. Consequently,
$$
C := e_j \sum_{\ell=1}^{g_j} u(R_{j, \ell}) \in \mathbb{C}
$$
is independent of $j \in \{1, \dots, k\}$.

On the other hand, for every edge $e = (v \to w)$ of $\Gamma$, substituting $\phi(e) = L(w) - L(v) + n(e)$ with $n(e) \in \mathbb{Z}$ gives
$$
\int_e \beta_0 = (L(w) + u(w)) - (L(v) + u(v)) + n(e).
$$
Exponentiating $2\pi i$ times both sides yields
$$
\frac{B_0(w)}{B_0(v)} = \exp\!\left(2\pi i \int_e \beta_0\right) = \frac{\exp(2\pi i (L(w) + u(w)))}{\exp(2\pi i (L(v) + u(v)))}.
$$
Since $\Gamma$ is connected, there exists a constant $\lambda \in \mathbb{C}^*$ such that $B_0(v) = \lambda \exp(2\pi i (L(v) + u(v)))$ for all $v \in V(\Gamma)$. Taking the product over $\ell = 1, \dots, g_j$ and using $g_j / m = 1 / e_j$ gives
$$
\prod_{\ell=1}^{g_j} B_0(R_{j, \ell}) = \lambda^{g_j} \exp\!\left(2\pi i \left(g_j \frac{N_j}{m} + \frac{C}{e_j}\right)\right) = \lambda^{g_j} \exp\!\left(2\pi i \frac{C}{e_j}\right) \zeta_{e_j}^{N_j}.
$$
Raising both sides to the $e_j$-th power, the left-hand side is $N(B_0)(r_j) = 1$, while the right-hand side is $\lambda^{g_j e_j} \exp(2\pi i C) = \lambda^m \exp(2\pi i C)$. Hence $\omega := \lambda \exp(2\pi i C / m)$ satisfies $\omega^m = 1$, i.e., $\omega \in \mu_m$, and $\lambda^{g_j} \exp(2\pi i C / e_j) = \omega^{g_j}$. Setting
$$
B_1 := \omega^{-1} B_0 \in \mathcal{O}(C')^*_{N=1},
$$
we have $N(B_1) = \omega^{-m} N(B_0) = 1$ and $\prod_{\ell=1}^{g_j} B_1(R_{j, \ell}) = \omega^{-g_j} \cdot \omega^{g_j} \zeta_{e_j}^{N_j} = \zeta_{e_j}^{N_j}$ for every $j = 1, \dots, k$. $\square$

---

## 2. Jet-preserving holomorphic norm splitting

**Theorem 2 (Holomorphic norm splitting with prescribed jets).** Let $\pi: C' \to \mathbb{C}$ be a connected finite Galois branched cover with Galois group $G$ of order $m \ge 2$, let $\Sigma_0 \subset \mathbb{C}$ be a finite set, and let $M \ge 1$. For every entire function $\Phi \in \mathcal{O}(\mathbb{C})$ such that $\Phi - 1$ vanishes to order $\ge M$ at every $s \in \Sigma_0$, there exists $A \in \mathcal{O}(C')$ such that
1. $N(A) = \pi^*\Phi$, and
2. at every $s \in \Sigma_0$ and every $P \in \pi^{-1}(s)$, $A - 1$ vanishes to order $\ge e_s M$ in a local coordinate $\tau_P$ at $P$.

*Proof.* Without loss of generality we may enlarge $\Sigma_0$ to contain the branch locus $B = \{r_1, \dots, r_k\}$ if desired, or simply note that $e_s = 1$ for $s \notin B$. Since $\Phi(s) = 1 \neq 0$ for all $s \in \Sigma_0$, the zero set of $\Phi$ is disjoint from $\Sigma_0$.

**Step 1 (Divisor splitting).** Construct an effective divisor $D$ on $C'$ as follows. For each zero $z_0 \in \mathbb{C}$ of $\Phi$ of multiplicity $k_0 \ge 1$, choose a single preimage $P_0 \in \pi^{-1}(z_0)$ and assign to $P_0$ the multiplicity $k_0$ in $D$. Then
$$
\sum_{\sigma \in G} \sigma^*(D) = \operatorname{div}(\pi^*\Phi),
$$
because each point $P \in \pi^{-1}(z_0)$ appears $e_{z_0}$ times in the orbit $\{\sigma(P_0) : \sigma \in G\}$, while $\operatorname{ord}_P(\pi^*\Phi) = e_{z_0} k_0$. Moreover, $\operatorname{supp}(D)$ is disjoint from $\pi^{-1}(\Sigma_0)$.

By the Weierstrass and interpolation theorems on open Riemann surfaces (Florack 1948; Forster, Theorem 26.5), there exists $A_0 \in \mathcal{O}(C')$ with $\operatorname{div}(A_0) = D$ and $A_0 \equiv 1 \pmod{\tau_P^{e_s M}}$ at every $P \in \pi^{-1}(s)$, $s \in \Sigma_0$ (take any $A_{00} \in \mathcal{O}(C')$ with $\operatorname{div}(A_{00}) = D$, choose local logarithms of $A_{00}$ on $\pi^{-1}(\Sigma_0)$, interpolate them to order $e_s M$ by $h_0 \in \mathcal{O}(C')$, and put $A_0 := A_{00} e^{-h_0}$).

**Step 2 (Unit descent and root-of-unity correction).** The quotient $U := N(A_0) / \pi^*\Phi \in \mathcal{O}(C')^*$ is holomorphic, nowhere vanishing, and $G$-invariant, so $U = \pi^*\tilde{U}$ for some $\tilde{U} \in \mathcal{O}(\mathbb{C})^*$. Since $\mathbb{C}$ is simply connected, $\tilde{U} = \exp(\tilde{k})$ for some $\tilde{k} \in \mathcal{O}(\mathbb{C})$. At each $s \in \Sigma_0$, $N(A_0) \equiv 1$ and $\pi^*\Phi \equiv 1$ to order $\ge e_s M$ at $\pi^{-1}(s)$, so $\tilde{U} - 1$ vanishes to order $\ge M$ at $s$; hence there is an integer $n_s \in \mathbb{Z}$ with $\tilde{k}(z) \equiv 2\pi i n_s \pmod{(z - s)^M}$.

Set $A_1 := A_0 \cdot \pi^*\exp(-\tilde{k}/m) \in \mathcal{O}(C')$. Then $N(A_1) = N(A_0) \cdot \pi^*\tilde{U}^{-1} = \pi^*\Phi$, and at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$) we have $A_1(P) = \zeta_m^{-n_s}$.

By Theorem 1, choose $B_1 \in \mathcal{O}(C')^*_{N=1}$ such that for every branch point $r_j \in B$,
$$
\prod_{\ell=1}^{g_j} B_1(R_{j, \ell}) = \begin{cases} \zeta_{e_j}^{n_{r_j}} & \text{if } r_j \in \Sigma_0 \cap B, \\ 1 & \text{if } r_j \in B \setminus \Sigma_0. \end{cases}
$$
Put $H := A_1 B_1 \in \mathcal{O}(C')$. Then $N(H) = \pi^*\Phi$. For every $s \in \Sigma_0$:
- if $s = r_j \in \Sigma_0 \cap B$, then $\prod_{P \in \pi^{-1}(s)} H(P) = (\zeta_m^{-n_s})^{g_j} \cdot \zeta_{e_j}^{n_s} = \zeta_{e_j}^{-n_s} \zeta_{e_j}^{n_s} = 1$;
- if $s \in \Sigma_0 \setminus B$ (unramified: $e_s = 1$, $g_s = m$), then $\prod_{P \in \pi^{-1}(s)} H(P) = (\zeta_m^{-n_s})^m \cdot N(B_1)(s) = 1 \cdot 1 = 1$.

Thus $\prod_{P \in \pi^{-1}(s)} H(P) = 1$ for every $s \in \Sigma_0$.

**Step 3 (Trace-zero jet interpolation).** For each $s \in \Sigma_0$, let $U_s \subset \mathbb{C}$ be a small disk around $s$ on which $\Phi$ has no zeros, so $\pi^{-1}(U_s) = \bigsqcup_{P \in \pi^{-1}(s)} V_P$ is a disjoint union of disks around the points $P \in \pi^{-1}(s)$ on which $H$ is nowhere vanishing. Since $\prod_{P \in \pi^{-1}(s)} H(P) = 1$, we can choose holomorphic logarithms $L_P \in \mathcal{O}(V_P)$ with $\exp(L_P) = H|_{V_P}$ such that $\sum_{P \in \pi^{-1}(s)} L_P(P) = 0$.

Define $L \in \mathcal{O}(\pi^{-1}(U_s))$ by $L|_{V_P} := L_P$. Then $\exp(\sum_{\sigma \in G} \sigma^* L) = N(H) = \pi^*\Phi$ on $\pi^{-1}(U_s)$. At each $P \in \pi^{-1}(s)$,
$$
\left(\sum_{\sigma \in G} \sigma^* L\right)(P) = e_s \sum_{Q \in \pi^{-1}(s)} L_Q(Q) = 0.
$$
Since $\pi^*\Phi - 1$ vanishes to order $\ge e_s M$ at $P$ and $\exp(w) - 1 = w \cdot (\text{unit})$ near $w = 0$, it follows that $\sum_{\sigma \in G} \sigma^* L$ vanishes to order $\ge e_s M$ at every $P \in \pi^{-1}(s)$.

By interpolation on the open Riemann surface $C'$ (Forster, Theorem 26.5), choose $g_0 \in \mathcal{O}(C')$ such that $g_0 \equiv -L_P \pmod{\tau_P^{e_s M}}$ at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$). Set
$$
g := g_0 - \frac{1}{m} \sum_{\sigma \in G} \sigma(g_0) \in \mathcal{O}(C').
$$
Then $\sum_{\tau \in G} \tau(g) = 0$ identically on $C'$. Moreover, at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$),
$$
\sum_{\sigma \in G} \sigma(g_0) \equiv -\sum_{\sigma \in G} \sigma^* L \equiv 0 \pmod{\tau_P^{e_s M}},
$$
so $g \equiv -L_P \pmod{\tau_P^{e_s M}}$. Finally, define
$$
A := H \cdot \exp(g) \in \mathcal{O}(C').
$$
Then $N(A) = N(H) \cdot \exp(\sum_{\sigma \in G} \sigma(g)) = \pi^*\Phi \cdot 1 = \pi^*\Phi$, and at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$), $A = \exp(L_P + g) \equiv 1 \pmod{\tau_P^{e_s M}}$. $\square$

---

## 3. Non-rigidity of Galois norm-form Danielewski varieties

Let $L/K$ be a finite Galois extension of $K = \mathbb{C}(z)$ of degree $m \ge 2$ with Galois group $G = \operatorname{Gal}(L/K)$. Fix a $K$-basis $\omega_1, \dots, \omega_m$ of $L$ (defined over $\bar{\mathbb{Q}}(z)$) such that the norm form
$$
N_{L/K}(u_1, \dots, u_m) := \prod_{\sigma \in G} \left(\sum_{i=1}^m u_i \sigma(\omega_i)\right)
$$
lies in $\bar{\mathbb{Q}}[z][u_1, \dots, u_m]$. Let $r \ge 1$ and $p \in \bar{\mathbb{Q}}[z][w_1, \dots, w_r]$ be a nonzero polynomial. Consider the affine $K$-variety
$$
V : N_{L/K}(u_1, \dots, u_m) = p(z, w_1, \dots, w_r) \subset \mathbb{A}^{m+r}_K.
$$
Over $\bar{K}$, $N_{L/K}(u)$ becomes $x_1 \cdots x_m$, and $x_1 \cdots x_m - p(z, w)$ is irreducible in $\bar{K}[x_1, \dots, x_m, w_1, \dots, w_r]$ because $p \neq 0$; hence $V$ is geometrically integral.

**Lemma 2 (Norm-one torus invariants).** Let $T_L := R^1_{L/K} \mathbb{G}_m$ be the norm-one torus of $L/K$, acting on $V$ by multiplication on the $u$-coordinates (via the basis $\omega_1, \dots, \omega_m$) and trivially on $w_1, \dots, w_r$. Then $K[V]^{T_L} = K[w_1, \dots, w_r]$.

*Proof.* Over $\bar{K}$, $T_{L, \bar{K}} = \{(\lambda_1, \dots, \lambda_m) \in \mathbb{G}_m^m : \lambda_1 \cdots \lambda_m = 1\}$ acts by $x_i \mapsto \lambda_i x_i$ and fixes $w_1, \dots, w_r$. A monomial $x_1^{a_1} \cdots x_m^{a_m}$ is $T_{L, \bar{K}}$-invariant if and only if $a_1 = \dots = a_m$, in which case $x_1^{a_1} \cdots x_m^{a_m} = (x_1 \cdots x_m)^{a_1} = p(z, w)^{a_1} \in \bar{K}[w_1, \dots, w_r]$. Hence $\bar{K}[V]^{T_{L, \bar{K}}} = \bar{K}[w_1, \dots, w_r]$. Intersecting with $K[V]$ gives $K[V]^{T_L} = K[w_1, \dots, w_r]$. $\square$

**Theorem 3 (Galois norm-form Danielewski varieties have no rigid transcendental witnesses).** Let $p_{\mathrm{wit}} = (u_1, \dots, u_m, w_1, \dots, w_r) \in \mathcal{O}^{m+r}$ be an entire witness with Zariski closure $V$ over $K$, let $\Sigma \subset \mathbb{C}$ be any finite set, and let $N \ge 0$. Then for every $f \in K[V]$ with $f(p_{\mathrm{wit}})$ transcendental over $K$, there exists an entire witness $p'_{\mathrm{wit}} \in V(M) \cap \mathcal{O}^{m+r}$ with the same $N$-jets as $p_{\mathrm{wit}}$ on $\Sigma$ such that $f(p'_{\mathrm{wit}}) \neq f(p_{\mathrm{wit}})$.

*Proof.* Since $T_L$ is a connected linear algebraic $K$-group acting on $V$, Theorem 1 of [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/) handles every $f \in K[V] \setminus K[V]^{T_L}$. By Lemma 2, it remains to treat $f \in K[w_1, \dots, w_r]$ with $f(p_{\mathrm{wit}})$ transcendental over $K$.

Since $f(p_{\mathrm{wit}}) \notin K$, we have $f \notin K$, so there is an index $j \in \{1, \dots, r\}$ such that $\partial_{w_j} f \neq 0$ in $K[w_1, \dots, w_r]$. Because evaluation $K[V] \to M$ is injective, $(\partial_{w_j} f)(z, w(z)) \not\equiv 0$. Put $F(z) := p(z, w(z)) \in \mathcal{O}$. We must have $F \not\equiv 0$: otherwise $N_{L/K}(u) = 0$ in $M$, which implies $u_1 = \dots = u_m = 0$ (since $K$ is algebraically closed in $M$, $L \otimes_K M$ is a field), contradicting that the Zariski closure of $p_{\mathrm{wit}}$ is $V$.

View $\omega_1, \dots, \omega_m \in L$ as meromorphic functions on the smooth normalization $\pi: C' \to \mathbb{C}$, and write the elements of $G$ as $\sigma_1, \dots, \sigma_m$. Let $\Omega := (\sigma_a(\omega_b))_{1 \le a, b \le m}$ be the $m \times m$ matrix of conjugates; its determinant satisfies $\det(\Omega)^2 = \Delta(\omega_1, \dots, \omega_m) \in K^*$ (the field discriminant of the basis). Let $\Sigma_0 \subset \mathbb{C}$ be the finite set consisting of:
- $\Sigma$,
- the branch locus $B$ of $\pi$,
- the images of all poles of $\omega_1, \dots, \omega_m$ on $C'$, and
- all zeros and poles of $\Delta(\omega_1, \dots, \omega_m)$ in $\mathbb{C}$.

Then $\Omega$ and $\Omega^{-1}$ are holomorphic on $C' \setminus \pi^{-1}(\Sigma_0)$. Let $G_p := \sum_{i=1}^m (\pi^* u_i) \omega_i \in \mathcal{M}(C')$; it is holomorphic on $C' \setminus \pi^{-1}(\Sigma_0)$ and satisfies $N(G_p) = \pi^* F$. Choose an integer $M \ge 1$ large enough that at every $s \in \Sigma_0$ and every $P \in \pi^{-1}(s)$,
$$
e_s M > e_s N + \max_{a, b} \operatorname{ord}_P^-(\Omega^{-1}_{a, b}) + \max_{\sigma \in G} \operatorname{ord}_P^-(\sigma(G_p)),
$$
where $\operatorname{ord}_P^-(h) := \max(0, -\operatorname{ord}_P(h))$ denotes the pole order at $P$.

Choose a nonzero polynomial $\ell \in \mathbb{C}[z]$ vanishing to order $\ge M$ at every point of $\Sigma_0$. For $\varepsilon \in \mathbb{C}$, define the perturbed $w$-coordinates by
$$
w_{j, \varepsilon} := w_j + \varepsilon \ell F, \qquad w_{i, \varepsilon} := w_i \quad (i \neq j).
$$
Expanding $p(z, w_\varepsilon)$ in powers of $w_{j, \varepsilon} - w_j = \varepsilon \ell F$ gives
$$
p(z, w_\varepsilon) = p(z, w) + \varepsilon \ell F \cdot Q(z, w, \varepsilon \ell F) = F \cdot \Phi_\varepsilon,
$$
where $\Phi_\varepsilon := 1 + \varepsilon \ell Q(z, w, \varepsilon \ell F) \in \mathcal{O}$ satisfies $\Phi_\varepsilon - 1 \equiv 0 \pmod{(z - s)^M}$ at every $s \in \Sigma_0$.

Pick $z_1 \in \mathbb{C} \setminus \Sigma_0$ off the poles of the coefficients of $f$ such that $\ell(z_1) F(z_1) (\partial_{w_j} f)(z_1, w(z_1)) \neq 0$. The holomorphic function $\varepsilon \mapsto f(z_1, w_\varepsilon(z_1))$ has nonzero derivative $\ell(z_1) F(z_1) (\partial_{w_j} f)(z_1, w(z_1))$ at $\varepsilon = 0$, so there exists $\varepsilon_0 \in \mathbb{C}$ with $f(z_1, w_{\varepsilon_0}(z_1)) \neq f(z_1, w(z_1))$. Fix this $\varepsilon_0$ and write $\Phi := \Phi_{\varepsilon_0}$ and $w' := w_{\varepsilon_0}$.

By Theorem 2, there exists $A \in \mathcal{O}(C')$ such that $N(A) = \pi^*\Phi$ and $A - 1$ vanishes to order $\ge e_s M$ at every $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$). Set $G_p' := G_p \cdot A \in \mathcal{M}(C')$, and define meromorphic functions $\Delta u_1, \dots, \Delta u_m \in \mathcal{M}(C')$ as the unique solution to the linear system
$$
\sum_{b=1}^m \sigma_a(\omega_b) \, \Delta u_b = \sigma_a(G_p (A - 1)) \qquad (a = 1, \dots, m).
$$
Applying any $\tau \in G$ permutes the rows of this system identically on both sides, so by uniqueness of the solution each $\Delta u_b$ is $G$-invariant and therefore descends to a meromorphic function $\Delta u_b \in M$.

We check holomorphicity and jets of $\Delta u_b$:
- Off $\pi^{-1}(\Sigma_0)$, $\Omega^{-1}$, $G_p$, and $A - 1$ are holomorphic, so $\Delta u_b$ has no poles off $\Sigma_0$.
- At any $P \in \pi^{-1}(s)$ ($s \in \Sigma_0$), since $\Delta u_b = \sum_{a=1}^m (\Omega^{-1})_{b, a} \sigma_a(G_p) (\sigma_a(A) - 1)$ and $\sigma_a(A) - 1$ vanishes to order $\ge e_s M$ at $P$ (as $\sigma_a$ permutes $\pi^{-1}(s)$), our choice of $M$ ensures that $\operatorname{ord}_P(\pi^*\Delta u_b) > e_s N$, hence $\operatorname{ord}_s(\Delta u_b) > N$.

Therefore $\Delta u_b \in \mathcal{O}$ is entire and vanishes to order $> N$ at every point of $\Sigma_0 \supset \Sigma$. Put $u'_b := u_b + \Delta u_b \in \mathcal{O}$. Then $\sum_{b=1}^m (\pi^* u'_b) \omega_b = G_p + G_p(A - 1) = G_p A = G_p'$, so
$$
N_{L/K}(u'_1, \dots, u'_m) = N(G_p') = N(G_p) N(A) = \pi^* F \cdot \pi^*\Phi = \pi^* p(z, w'),
$$
i.e., $p'_{\mathrm{wit}} := (u'_1, \dots, u'_m, w'_1, \dots, w'_r) \in V(M) \cap \mathcal{O}^{m+r}$ is an entire witness. It has the same $N$-jets as $p_{\mathrm{wit}}$ on $\Sigma$ (as $w'_j - w_j = \varepsilon_0 \ell F$ vanishes to order $\ge M > N$ on $\Sigma$), and $f(p'_{\mathrm{wit}})(z_1) = f(z_1, w'(z_1)) \neq f(z_1, w(z_1)) = f(p_{\mathrm{wit}})(z_1)$. $\square$

**Corollary 4 (All twisted Danielewski varieties).** Let $d \in \bar{\mathbb{Q}}[z]$ be any nonzero polynomial (squarefree, non-squarefree, or a square), let $p \in \bar{\mathbb{Q}}[z][w_1, \dots, w_r]$ ($r \ge 1$) be nonzero, and let
$$
V : u^2 - d(z) v^2 = p(z, w_1, \dots, w_r).
$$
Then for every finite $\Sigma \subset \mathbb{C}$ and every $N \ge 0$, no entire witness with closure $V$ is rigid at $(\Sigma, N)$ in any transcendental function. In particular, no such variety can carry witnesses for a Diophantine definition of $E = \{(c, e^{cz})\}$ over $\mathcal{O}(\mathbb{C})$.

*Proof.* If $d(z)$ is not a square in $K = \mathbb{C}(z)$, then $L = K(\sqrt{d})$ is a quadratic Galois extension of $K$ with $K$-basis $\omega_1 = 1$, $\omega_2 = \sqrt{d}$ whose norm form is $N_{L/K}(u, v) = u^2 - d(z) v^2$, so Theorem 3 applies directly. If $d(z) = q(z)^2$ is a square in $\mathbb{C}[z]$ ($q \neq 0$), then the $K$-isomorphism $x = u + qv$, $y = u - qv$ identifies $V$ over $K$ with the split Danielewski variety $xy = p(z, w_1, \dots, w_r)$, which is generically split-flexible by [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/), Proposition B2 and Corollary A1, so no witness with closure $V$ is rigid in any transcendental function at any $(\Sigma, N)$. The consequence for $E$ follows from Corollary D of [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/). $\square$

---

## 4. Audit of weakest steps

1. **Strong deformation retraction of $C'$ onto $\Gamma = \pi^{-1}(T)$ (Theorem 1).** Standard topology of branched covers of $\mathbb{C}$: $\mathbb{C}$ retracts strongly onto a simple arc $T$ through the branch points via a homotopy that is radial inside small disjoint disks around each branch point; the lift to $C'$ is unique off $\pi^{-1}(B)$ and extends continuously across each ramification point because $\pi$ is locally $w \mapsto w^{e_j}$.
2. **Cohomological surjectivity $\mathcal{O}(C')^* \to H^1(C', \mathbb{Z})$ (Lemma 1) and Weierstrass/interpolation (Theorem 2).** Standard theorems for non-compact Riemann surfaces (Behnke–Stein $H^1(C', \mathcal{O}_{C'}) = 0$ and Florack/Forster Theorem 26.5).
3. **No assumptions on integral bases (Theorem 3).** Using Cramer's rule on $\Omega = (\sigma_a(\omega_b))$ and absorbing the pole orders of $\Omega^{-1}$ and $G_p$ at $\pi^{-1}(\Sigma_0)$ into the jet order $M$ avoids any smoothness or integral-basis requirement on the equation $N_{L/K}(u) = p(z, w)$, which is why non-squarefree $d(z)$ (and arbitrary singular norm-form models) are handled uniformly.

## 5. References

- O. Forster, *Lectures on Riemann Surfaces*, GTM 81, Springer, 1981 (Theorems 26.1 and 26.5).
- H. Florack, *Reguläre und meromorphe Funktionen auf nicht geschlossenen Riemannschen Flächen*, Schr. Math. Inst. Univ. Münster 1 (1948).
- G. Freudenburg, *Algebraic Theory of Locally Nilpotent Derivations*, Springer, 2006.
- Earlier packages in this repository: [SplitGroupActionsAndRigidEntireWitnesses](../SplitGroupActionsAndRigidEntireWitnesses/), [TwistedFormsAndRigidEntireWitnesses](../TwistedFormsAndRigidEntireWitnesses/), [ExponentialsAndTorusFibresOverEntireFunctions](../ExponentialsAndTorusFibresOverEntireFunctions/).

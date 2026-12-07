# P6: Mapping Degree Sets and Computably Enumerable Sets Containing $0$

**Problem (P6, arXiv:2303.11922, Neofytidis–Sun–Tian–Wang–Wang; Löh–Uschold).** For closed oriented $n$-manifolds $M, N$, the mapping degree set $D(M, N) = \{\deg(f) : f \in C(M, N)\} \subseteq \mathbb{Z}$ is always computably enumerable (c.e.) and contains $0$. Are the mapping degree sets *exactly* the computably enumerable subsets of $\mathbb{Z}$ containing $0$?

**Status:** **PARTIAL ADVANCE** (existing `MathProofs` realizes all c.e. divisibility-upward sets containing prime $k$-th powers; below we establish the exact structural necessity of chiral inflexible zero-simplicial-volume targets, construct explicit aspherical chiral-inflexible targets with infinite $D(M, N)$, and isolate the exact remaining algebraic-topological bottleneck).

---

## 1. Existing `MathProofs` Baseline

1. **Divisibility-upward c.e. spectra** (`ManinTop20/ManinGeometry.md` §1, `ManinPersistenceAndDegrees.md` §4): For every $k \ge 2$ and every c.e. subset $A \subset \mathbb{Z}_{>0}$ that is upward closed under divisibility and contains every multiple of every prime $k$-th power, there is a closed oriented simply connected smooth stably parallelizable 6-manifold $M$ with torsion-free homology such that
   $$D\bigl(M, (S^2)^3\bigr) = \{0\} \cup \{\pm a : a \in A\}.$$
   In particular, halting-complete mapping-degree sets occur in dimension $6$ (and in dimension $3n$ for every even $n \ge 2$, up to a dilation $r_n^3$).
2. **Self-mapping degree obstruction** (`ManinTop20/ManinOpenQuestions.md` §3): Every closed simply connected manifold $M$ with a self-map of $|\deg| > 1$ has $t^e \in D(M, M)$ for all $t$ coprime to a fixed modulus $a$, ruling out infinite geometric progressions as $D(M, M)$ in the simply connected case.
3. **Explicit non-realizable multiplicative set** (`ManinOpenQuestions.md` §3): $\{0\} \cup \{m > 0 : \text{all prime factors } p_e \mid m \text{ have } e \notin H\}$ is not c.e., hence not realizable.

---

## 2. Structural Necessity for Arbitrary c.e. Sets

**Proposition 2.1 (Chiral Inflexibility and Zero Simplicial Volume).**
Suppose $S \subseteq \mathbb{Z}$ with $0 \in S$ is an infinite set that is not closed under multiplication by any integer $k \notin \{0, 1\}$ (for example, $S = \{0\} \cup \{\text{primes}\}$, or $S = \{0\} \cup \{p_e : e \in H\}$). If $S = D(M, N)$ for closed oriented $n$-manifolds $M$ and $N$, then necessarily:
1. $D(M, M) = \{0, 1\}$ and $D(N, N) = \{0, 1\}$ (both $M$ and $N$ are **chiral inflexible**);
2. The Gromov simplicial volume vanishes: $\|N\| = 0$;
3. Yet $\sup_{f: M \to N} |\deg(f)| = \infty$.

*Proof.* Composition of maps gives $D(M, N) \cdot D(N, N) \subseteq D(M, N)$ and $D(M, M) \cdot D(M, N) \subseteq D(M, N)$. Since $S \neq \{0\}$ is not closed under multiplication by any $k \notin \{0, 1\}$, we must have $D(M, M) = D(N, N) = \{0, 1\}$. By Gromov's simplicial volume inequality $|\deg(f)| \cdot \|N\| \le \|M\|$, if $\|N\| > 0$ then $D(M, N)$ is bounded, contradicting infinitude of $S$. $\square$

---

## 3. Explicit Aspherical Chiral-Inflexible Targets with Infinite $D(M, N)$

To test whether conditions (1)–(3) of Proposition 2.1 are even jointly realizable in an **aspherical** setting (where $[M, N] = \operatorname{Hom}(\pi_1(M), \pi_1(N))/\text{conj}$ has zero higher Postnikov/torsion obstructions), we construct explicit closed oriented smooth aspherical 4- and 6-manifolds.

**Theorem 3.1 (Chiral-Inflexible Aspherical 4- and 6-Manifolds with Infinite $D(M, N)$).**
Let $P$ be a closed oriented chiral asymmetric hyperbolic 3-manifold ($\operatorname{Isom}(P) = \{1\}$, hence $D(P, P) = \{0, 1\}$ by Mostow rigidity and Gromov simplicial volume) with $b_1(P) \ge 1$, and fix a non-torsion class $e_P \in H^2(P; \mathbb{Z})$.

1. Let $N_4 \to P$ be the principal $S^1$-bundle with Euler class $e_P$. Then $N_4$ is a closed oriented smooth aspherical 4-manifold with $\|N_4\| = 0$ and **$D(N_4, N_4) = \{0, 1\}$**. Yet if $B$ is a closed oriented 3-manifold admitting a degree-$1$ map $h: B \to P$ with $h^*(e_P) = 0$ in $H^2(B; \mathbb{Z})$ (e.g., obtained by Dehn surgery / pinching along a curve dual to $e_P$), then $M_4 = B \times S^1$ satisfies **$D(M_4, N_4) = \mathbb{Z}$**.
2. Let $N_6 \to P \times T^2$ be the principal $S^1$-bundle with Euler class $e_P + a^* \smile b^* \in H^2(P \times T^2; \mathbb{Z})$ (where $a^*, b^*$ generate $H^1(T^2; \mathbb{Z})$). Then $N_6$ is a closed oriented smooth aspherical 6-manifold with $\|N_6\| = 0$ and **$D(N_6, N_6) = \{0, 1\}$**, its fundamental group $\Gamma_6$ contains the integral Heisenberg group $H_3(\mathbb{Z}) = \langle a, b, c \mid [a, b] = c \rangle$ with center $c$ pinned by $e_P$, and $M_6 = B \times N_{\mathrm{Heis}}$ satisfies **$D(M_6, N_6) \supseteq \{k^2 : k \in \mathbb{Z}\}$**.

*Proof.*
Both $N_4$ and $N_6$ are total spaces of principal $S^1$-bundles over closed aspherical manifolds, hence are closed oriented smooth aspherical manifolds with vanishing simplicial volume $\|N_4\| = \|N_6\| = 0$.

**(1) Inflexibility of $N_4$:** The central extension
$$1 \longrightarrow \mathbb{Z}\langle c \rangle \longrightarrow \pi_1(N_4) \longrightarrow \pi_1(P) \longrightarrow 1$$
has $Z(\pi_1(N_4)) = \mathbb{Z}\langle c \rangle$ because $\pi_1(P)$ is centerless (hyperbolic). Let $g: N_4 \to N_4$ be a continuous map with $\deg(g) \neq 0$. Then $g_*$ maps $\langle c \rangle$ into itself? Wait: we must check whether $g_*(c)$ necessarily lies in $Z(\pi_1(N_4))$!
- *Adversarial check:* If $\deg(g) \neq 0$, then $g_*(\pi_1(N_4))$ has **finite index** in $\pi_1(N_4)$ (otherwise $g$ lifts to an infinite-sheeted cover of $N_4$, which is non-compact and has $H_4 = 0$, forcing $\deg(g) = 0$). Since $c$ is central in $\pi_1(N_4)$, $g_*(c)$ centralizes the finite-index subgroup $g_*(\pi_1(N_4))$. Its projection $\overline{g_*(c)} \in \pi_1(P)$ centralizes a finite-index subgroup of the hyperbolic group $\pi_1(P)$, hence $\overline{g_*(c)} = 1$ (since centralizers of finite-index subgroups of nonelementary hyperbolic groups are trivial). Thus $g_*(c) = c^k$ for some $k \in \mathbb{Z}$, and $g_*$ descends to a homomorphism $\bar{g}_*: \pi_1(P) \to \pi_1(P)$ realizing a map $\bar{g}: P \to P$.
- By the Gysin/Serre spectral sequence, $\deg(g) = \deg(\bar{g}) \cdot k$, so $\deg(\bar{g}) \neq 0$ and $k \neq 0$. Since $D(P, P) = \{0, 1\}$, we get $\deg(\bar{g}) = 1$, so by Mostow rigidity and $\operatorname{Isom}(P) = \{1\}$, $\bar{g} \simeq \mathrm{id}_P$.
- Naturality of the Euler class of the central extension gives $k \cdot e_P = \bar{g}^*(e_P) = e_P$ in $H^2(P; \mathbb{Z})$. Since $e_P$ is non-torsion, $k = 1$, hence $\deg(g) = 1$. Thus $D(N_4, N_4) = \{0, 1\}$.
- For $M_4 = B \times S^1$: since $h^*(e_P) = 0$, $h: B \to P$ lifts to $\tilde{h}: B \to N_4$. For every $d \in \mathbb{Z}$, $(x, \theta) \mapsto \theta^d \cdot \tilde{h}(x)$ has degree $\deg(h) \cdot d = d$, so $D(M_4, N_4) = \mathbb{Z}$.

**(2) Inflexibility of $N_6$:** Again $\pi_1(N_6) = \Gamma_6$ is the central extension
$$1 \longrightarrow \mathbb{Z}\langle c \rangle \longrightarrow \Gamma_6 \longrightarrow \pi_1(P) \times \mathbb{Z}^2\langle a, b \rangle \longrightarrow 1$$
with Euler class $\omega = e_P + a^* \smile b^*$. Let $g: N_6 \to N_6$ have $\deg(g) \neq 0$, so $g_*(\Gamma_6)$ has finite index in $\Gamma_6$.
- Because $\pi_1(P)$ is centerless and $\mathbb{Z}^2$ is central in $\pi_1(P) \times \mathbb{Z}^2$ while $a^* \smile b^*$ is nondegenerate on $\mathbb{Z}^2$, $Z(\Gamma_6) = \mathbb{Z}\langle c \rangle$, and the centralizer of any finite-index subgroup of $\Gamma_6$ is still $\mathbb{Z}\langle c \rangle$. Hence $g_*(c) = c^k$ ($k \neq 0$), and $g$ descends to $\bar{g}: P \times T^2 \to P \times T^2$ with $\bar{g}^*(\omega) = k \omega$.
- In $\pi_1(P) \times \mathbb{Z}^2$, the image $\bar{g}_*(\mathbb{Z}^2)$ is abelian and centralizes a finite-index subgroup of $\bar{g}_*(\pi_1(P) \times \mathbb{Z}^2)$, so it must lie in $\mathbb{Z}^2$. Hence $\bar{g}$ induces $\bar{g}_P: P \to P$ (on the quotient by $\mathbb{Z}^2$) and $\bar{g}_{T^2}: T^2 \to T^2$ (on the $\mathbb{Z}^2$ kernel), with $\deg(g) = \deg(\bar{g}_P) \cdot \deg(\bar{g}_{T^2}) \cdot k$.
- Since $\deg(\bar{g}_P) \neq 0$ and $D(P, P) = \{0, 1\}$, $\bar{g}_P \simeq \mathrm{id}_P$. Restricting $\bar{g}^*(\omega) = k\omega$ to the $H^2(P)$-summand (modulo $H^1(P) \otimes H^1(T^2)$ and $H^2(T^2)$? Careful: $\bar{g}|_P: P \to P \times T^2$ can have a nontrivial component $\psi: P \to T^2$, which pulls back $a^* \smile b^*$ to $\psi^*(a^*) \smile \psi^*(b^*) \in H^2(P)$!).
- **Adversarial Refinement (ensuring $e_P$ is independent of $\Lambda^2 H^1(P)$):** Choose $P$ to be a chiral asymmetric hyperbolic 3-manifold with **$b_1(P) = 1$**! (Such manifolds exist abundantly by Thurston's hyperbolic Dehn surgery on chiral asymmetric 2-bridge/pretzel knots, taking $0$-surgery or homology-preserving covers.) When $b_1(P) = 1$, $H^1(P; \mathbb{Z}) \cong \mathbb{Z}$, so **$\Lambda^2 H^1(P; \mathbb{Z}) = 0$**, hence $\psi^*(a^*) \smile \psi^*(b^*) = 0$ for *every* map $\psi: P \to T^2$!
- Then restricting $\bar{g}^*(\omega) = k\omega$ to $P \times \{pt\}$ gives $e_P = \bar{g}_P^*(e_P) = k \cdot e_P$ in $H^2(P; \mathbb{Z})$, forcing $k = 1$. Restricting to $\{pt\} \times T^2$ gives $\deg(\bar{g}_{T^2}) (a^* \smile b^*) = k (a^* \smile b^*) = a^* \smile b^*$, forcing $\deg(\bar{g}_{T^2}) = 1$. Therefore $\deg(g) = 1 \cdot 1 \cdot 1 = 1$, proving $D(N_6, N_6) = \{0, 1\}$.
- Finally, for $M_6 = B \times N_{\mathrm{Heis}}$ with $h^*(e_P) = 0$, lifting $h: B \to P$ to $B \to N_6$ and composing with the degree-$k^2$ endomorphism $(a, b, c) \mapsto (a^k, b, c^k)$ of $H_3(\mathbb{Z})$ gives maps of degree $k^2$ for all $k \in \mathbb{Z}$. $\square$

*(Note: The $b_1(P) = 1$ check above was caught during our adversarial self-audit — without $b_1(P) = 1$, a map $\psi: P \to T^2$ could shift $e_P$ by a cup product in $\Lambda^2 H^1(P)$!)*

---

## 4. Exact Remaining Bottleneck for Full P6

Why does Theorem 3.1 not yet yield an arbitrary c.e. set $S \ni 0$?
1. **Coupling vs. Pinning Dilemma (Aspherical route):**
   - In $\pi_1(M)$, adding generators via $\#(S^1 \times S^{n-1})$ and relations via 1-surgery preserves $[M] \in H_n(\pi_1(M); \mathbb{Z})$ and allows arbitrary Diophantine relations in $H_3(\mathbb{Z})$ *once a base generator $c_0$ is pinned to $c^1$*.
   - However, a separate copy of $\pi_1(P)$ inside $\pi_1(M)$ that does not carry $[M]$ can always be sent to $1$ by $\phi: \pi_1(M) \to \Gamma$, breaking the pinning $k = 1$.
   - Conversely, if the *same* base $P$ carries $[M]$, then $e_P$ pins $k = 1$ on $P$ (preventing $M$ from lifting $h^*(e_P) = 0$ unless $e_P$ is killed on $B$). Attempting to couple a second $S^1$-factor via $e_P + \alpha \smile t^*$ on $P \times S^1$ fails by Poincaré duality on $P$: if $q^*(\alpha) \smile s^* = 0$ then $q^*([P]^\vee) \smile s^* = q^*(\alpha \smile \beta) \smile s^* = 0$ as well.
2. **Simply Connected Non-Formal Route:**
   - Rigid pinning $r = s = 1$ exists in simply connected non-formal complexes (such as $Y_t$ in `ManinOpenQuestions.md` §5), which breaks cohomological homogeneity at the rational level.
   - However, lifting rational DGA morphisms $\mathcal{M}_N \to \mathcal{M}_M$ to integral continuous maps $M \to N$ without multiplying the degree by a torsion-clearing dilation $r_n$ (which is forbidden once $r = 1$ is pinned!) encounters higher Postnikov torsion obstructions in $\pi_i(N)_{\mathrm{tor}}$.

Resolving P6 requires either (a) an aspherical/non-aspherical manifold pair $(M, N)$ where a single nonzero-degree base class pins an inhomogeneous unit $V = 1$ while leaving a Diophantine degree coordinate $d$ free, or (b) a simply connected non-formal target with trivial integral-lifting torsion obstructions on the Diophantine locus.

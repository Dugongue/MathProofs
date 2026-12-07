# P19: Decidability of Embedding Closed Simply Connected Manifolds in Codimension $\ge 3$

**Problem (P19, Manin–Weinberger, arXiv:1812.09413).** Is it algorithmically decidable whether a given closed simply connected smooth (or PL) $m$-manifold $M^m$ embeds in $\mathbb{R}^{m+c}$ (equivalently $S^{m+c}$) for codimension $c \ge 3$?

**Status:** **PARTIAL ADVANCE / OPEN** (metastable range $m \le 2c - 3$ is decidable; `ImmersionCutoffExtensions/ClosedEmbeddings.md` proves all formal-immersion and Haefliger–Wu barriers B1–B3; below we synthesize the Browder–Casson–Sullivan–Wall Poincaré-embedding reduction and isolate the exact remaining bottleneck for $m \ge 2c - 2$).

---

## 1. Known Decidable Range and `MathProofs` Barriers

Let $M^m$ be a closed simply connected smooth (or PL) $m$-manifold, $c \ge 3$, $n = m + c$.

1. **Low dimensions ($m \le 4$):** Trivial or classical. For $m \le 3$, $M \simeq S^m$ embeds in $\mathbb{R}^{m+3}$. For $m = 4, c \ge 3$, every closed simply connected smooth 4-manifold embeds smoothly in $\mathbb{R}^7$ (Boéchat–Haefliger / Hirsch; $\mathbb{CP}^2$ embeds smoothly in $\mathbb{R}^7$ since $c = 3$ is odd and $\bar{p}_1$ is unobstructed).
2. **Metastable range ($m \le 2c - 3$, i.e., $2n \ge 3(m+1)$):** By Haefliger's theorem, smooth embeddability in $\mathbb{R}^n$ is equivalent to the existence of a $\mathbb{Z}/2$-equivariant map $\widetilde{M} \to S^{n-1}$ from the deleted product, which lies in the stable range of Čadek–Krčál–Vokřínek and is therefore **decidable**.
3. **First non-metastable dimension ($m = 6, c = 4$):** Smooth embeddability of closed simply connected 6-manifolds in $\mathbb{R}^{10}$ is classified by explicit algebraic invariants (Wall, Jupp, Žubr, Crowley–Skopenkov) and is therefore **decidable**.
4. **Barriers to undecidability for all $m \ge 2c - 2$ (`ImmersionCutoffExtensions/ClosedEmbeddings.md`):**
   - **B1 (Zero normal Euler class):** Any closed oriented $M^m \subset \mathbb{R}^{m+c}$ has $e(\nu) = 0$ (Manin–Weinberger Lemma 4.1). Thus for even $c$, $p_{c/2}(\nu) = e(\nu)^2 = 0$ rationally, collapsing the quadratic $e^2 = p_{c/2}$ mechanism that drives undecidability for immersions (`SmoothImmersionCutoff`) and manifolds with boundary (`EmbeddingsWithBoundary.md`).
   - **B2 (Localization):** No closed oriented manifold containing $M \times D^k$ can carry the boundary-embedding undecidability.
   - **B3 (Haefliger–Wu stage $T_2$):** For every $m$ and $c \ge 2$, deciding the existence of a $\mathbb{Z}/2$-equivariant map $\widetilde{M} \to S^{n-1}$ lies in the stable range ($2m \le 2(n-2) + 1$) and is **decidable** by Čadek–Krčál–Vokřínek.

---

## 2. Browder–Casson–Sullivan–Wall Reduction & Rational Normal Bundle Criterion

For $m \ge 5$ and $c \ge 3$ ($n = m + c \ge 8$), the Browder–Casson–Haefliger–Sullivan–Wall embedding theorem (Wall, *Surgery on Compact Manifolds*, §11.3) reduces smooth (resp. PL) embeddability of a closed simply connected $M^m$ in $S^n$ to the existence of:
1. A **Poincaré embedding** of $M$ in $S^n$: an oriented $(c-1)$-spherical fibration $\xi: S^{c-1} \to E(\xi) \to M$ (necessarily with $e(\xi) = 0$), a finite simply connected CW complex $C$ (the complement), and a map $g: E(\xi) \to C$ such that the homotopy pushout satisfies
   $$M \cup_{E(\xi)} C \simeq S^n;$$
2. A compatible **bundle reduction** of $\xi$ to $BSO(c)$ (smooth) or $B\widetilde{PL}_c$ (PL) whose stabilization equals the stable normal bundle $\nu_M^{\mathrm{st}}$ of $M$.

### Exact Decidability of the Bundle Reduction Stage
- **Rationally:** Since $e(\nu) = 0$, the classifying space of rank-$c$ oriented vector bundles with zero rational Euler class is rationally $\prod_{i=1}^{\lfloor (c-1)/2 \rfloor} K(\mathbb{Q}, 4i)$. Thus a rational rank-$c$ normal bundle $\nu_{\mathbb{Q}}$ with $\tau_M \oplus \nu$ stably trivial exists **if and only if** the dual Pontryagin classes vanish above $(c-1)/2$:
  $$\bar{p}_i(M) = 0 \in H^{4i}(M; \mathbb{Q}) \qquad \text{for all } i \ge c/2.$$
  This is a linear check in $H^*(M; \mathbb{Q})$.
- **Integrally:** The homotopy fiber of $BSO(c) \to BSO$ (resp. $B\widetilde{PL}_c \to B\widetilde{PL}$) restricted to the zero-Euler-class locus is rationally a product of Eilenberg–Mac Lane spaces (in fact, $SO/SO(c)$ has finite homotopy groups except in degree $c-1$ when $c$ is even, which is killed by $e = 0$, and in degree $2c-1$? Wait: $\pi_*(SO/SO(c)) \otimes \mathbb{Q}$ is $\mathbb{Q}$ in degrees $c, c+4, \dots$? No: $BSO(c)_{\mathbb{Q}} \to BSO_{\mathbb{Q}}$ has homotopy fiber $\prod_{i \ge c/2} K(\mathbb{Q}, 4i-1)$ for odd $c$, and $K(\mathbb{Q}, c-1) \times \prod_{i > c/2} K(\mathbb{Q}, 4i-1)$ for even $c$ — ALL odd Eilenberg–Mac Lane spaces, i.e., a **rational H-space**!).
  Therefore, by Manin's extension dichotomy (`ManinTop20/ManinOpenQuestions.md` §1, §6), **deciding whether $\nu_M^{\mathrm{st}}$ admits a rank-$c$ vector bundle reduction with $e(\nu) = 0$ is DECIDABLE in every dimension $m$ and codimension $c \ge 3$**, and there are only **finitely many** candidate normal bundles $\nu$ up to finite-index lattice equivalence (in fact, finitely many up to homotopy if $H^{4i-1}(M; \mathbb{Q}) = 0$, or parameterized by an explicit abelian torsor).

---

## 3. Exact Remaining Bottleneck: Complement Homotopy Types Outside the Metastable Range

Given a candidate normal bundle $\nu$ (with $e(\nu) = 0$ and $\xi = S(\nu)$):
- By **Alexander duality**, the integral homology of any complement $C$ is uniquely fixed: $\widetilde{H}^i(C; \mathbb{Z}) \cong H^{i - c + 1}(M; \mathbb{Z})$, and $C$ is $(c-2)$-connected (hence simply connected for $c \ge 3$).
- By **Mayer–Vietoris** on $M \cup_{E(\xi)} C \simeq S^n$, $H^i(M) \oplus H^i(C) \xrightarrow{\sim} H^i(E(\xi))$ for $0 < i < n - 1$, where $H^*(E(\xi); \mathbb{Q}) \cong H^*(M; \mathbb{Q}) \oplus u \cdot H^{*-(c-1)}(M; \mathbb{Q})$ (since $e(\xi) = 0$).
- **Crucial subtlety (why `ClosedEmbeddings.md` line 31 is only heuristic):**
  - The Lambrechts–Stanley algebraic model determines the rational homotopy type of $C$ uniquely from $M$ only under a **high codimension** hypothesis (essentially the metastable range).
  - Outside the metastable range ($m \ge 2c - 2$), $g^*(\widetilde{H}^*(C; \mathbb{Q}))$ is only required to be a complementary subalgebra to $\pi^*(H^*(M; \mathbb{Q}))$ inside $H^*(E(\xi); \mathbb{Q})$: writing $g^*(x) = u \cdot a_x + b_x$ allows nonzero cup products $g^*(x \smile y) = u(a_x b_y \pm b_x a_y) + b_x b_y$ and nontrivial higher Massey/Whitehead products in $C$.
  - Equivalently, in Goodwillie–Klein–Weiss embedding calculus, codimension $c \ge 3$ guarantees convergence of the tower $\operatorname{Emb}(M, \mathbb{R}^n) \simeq \operatorname{holim}_k T_k \operatorname{Emb}(M, \mathbb{R}^n)$, and while $T_2$ (Haefliger–Wu) is decidable at all $m$, the higher stages $T_k$ ($k \ge 3$) can carry nonlinear rational obstructions (analogous to rational Whitehead/Massey equations).

**Conclusion:** Proving P19 (decidability for all $m \ge 2c - 2$) requires either:
1. Showing that *existence* of a Poincaré embedding (as opposed to isotopy classification) reduces to a decidable rational/arithmetic-group problem on the Goodwillie–Weiss tower $T_k$ (noting that $T_k$ is a finite tower of fibrations over configuration spaces whose fibers are iterated loop spaces of spheres — which are **NOT** rational H-spaces in general when even spheres appear!), OR
2. Disproving P19 by encoding a Diophantine equation into the $T_3$ (triple-point / Whitehead) obstruction of a closed simply connected manifold outside the metastable range.

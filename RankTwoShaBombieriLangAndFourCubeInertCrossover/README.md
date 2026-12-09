# Rank-Two Sha, Weak Bombieri–Lang, and Four-Cube Inert Cores: Crossover with the Manin Programme

**Status:** Informal written proof, not independently audited; unconditional except where marked conditional on `hexagon:2612.00903`, `hexagon:2612.00896`, or named standard conjectures.

This package crosses three recent arithmetic results with the two open residues of the Manin programme under effective abc: the **genus-one layer** `G1` (`GenusOneLayerTuringEquivalencesAndHypothesisLadder` `afb184d`, `EuclideanSignaturesAndTheCMGenusOneLayer` `174198e`, `PerfectCuboidFaceQuotientsTwistPairsAndTorsion` `0d4c0fd`) and the **abc-inert cores** (`CoregularityOfLogCalabiYauDiophantineCores` `9c14cc7`, `InfMultiplicityInertnessOfAffineHypersurfaces` `4447df6`, `CircleMethodWindowForInertHypersurfaces` `e5f5238`).

The three external inputs are:
1. **`hexagon:2612.00903`** (unaudited AI-written work, sponsored by Manvir Jaswal): tame theta elements and $\Sha(E/\mathbb{Q})[p]$ for rank-two congruent number curves $E_n: y^2 = x^3 - n^2 x$, rank-two $j = 1728$ curves $y^2 = x^3 - Dx$, and rank-two elliptic curves over $\mathbb{Q}$ with CM by the maximal order of a class-number-one imaginary quadratic field.
2. **`arXiv:2612.13015`** (George C. Ţurcaş, *On Serre's uniformity question and the Bombieri-Lang conjecture*, refereed-track preprint): assuming the weak Bombieri–Lang conjecture, for every $d \ge 1$ there exists $P(d)$ such that for every number field $K$ of degree $\le d$ and every non-CM elliptic curve $E/K$, $\rho_{E,p}(G_K) \supseteq \mathrm{SL}_2(\mathbb{F}_p)$ for all $p > P(d)$, and the adelic Galois image index is bounded in terms of $d$ alone.
3. **`hexagon:2612.00896`** (unaudited AI-written work, sponsored by Mite Wang; companion `hexagon:2612.00824`): exact minimum free integer parameter counts for covering $V_0(\mathbb{Z}) = \{(x,y,z,w) \in \mathbb{Z}^4 : x^3 + y^3 + z^3 + w^3 = 0\}$ by finitely many integer-valued polynomial maps: $11$ for all integer solutions, and $10$ for primitive solutions (with nonprimitive outputs permitted).

On the genus-one layer, we prove an unconditional structural split: every elliptic quotient of every perfect-cuboid face curve is non-CM, placing cuboid faces strictly outside the CM stratum of `hexagon:2612.00903` and strictly inside the non-CM scope of `arXiv:2612.13015`. On the rank-two CM stratum, `hexagon:2612.00903` collapses the $p^\infty$-descent hypothesis to level $k = 1$ outside all-admissible-prime $\Sha$-support; on the non-CM bulk, weak Bombieri–Lang via `arXiv:2612.13015` yields uniform Sah's-lemma descent injectivity and eliminates big-image side-conditions across all bounded-degree number fields and all perfect-cuboid faces, while still not collapsing the Turing degree of `G1`. On the abc-inert side, we prove unconditionally that the singular four-cube cone $V_0$ (and every affine cone over a smooth projective hypersurface of degree $d \le 4$ in $\mathbb{P}^3$ or any degree in $\mathbb{P}^{N-1}$, $N \ge 5$) is inf-inert, and that $V_0$ is $\mathbb{Q}$-rational of dimension $3$. Conditional on `hexagon:2612.00896`, we deduce a parametric-dimension inflation of $+8$ on $V_0$, a uniform $m \ge 10$ free-parameter lower bound for polynomial parametrizations of the coregularity-one three-cubes core $x^3 + y^3 + z^3 = k$ (even restricted to $k = -w^3$), and a pullback barrier showing that polynomial elimination of $V_0$ inflates unknown counts from $4$ to at least $11$ (Sun's universality ceiling $\nu(\mathbb{Z}) \le 11$).

## Results

| # | Statement | Hypotheses | Status |
|---|---|---|---|
| Thm 1 | For every primitive Pythagorean face $(a,b,d)$, all five elliptic quotients of the genus-5 perfect-cuboid face curve $H$ are non-CM. Thus cuboid faces are completely disjoint from the CM stratum of `G1` | none | proved |
| Thm 2 | On the rank-two class-number-one CM stratum $\mathcal{M}_{\mathrm{CM},2}$ (including rank-2 congruent number, $j=1728$, and Mordell curves): (a) $C_{E,p} \ne 0$ at one admissible $p \ge 5$ collapses $\operatorname{rank} E(\mathbb{Q}) = 2$ and all torsors $C \in \mathrm{G1}, \mathrm{G1}^{\mathrm{loc}}, \Gamma, \mathrm{PRIM}_{\mathrm{Eucl}}$ with $\operatorname{Jac}(C) = E$ to level-1 $p$-descent; (b) the only curves in $\mathcal{M}_{\mathrm{CM},2}$ left undecided by level-1 descent have $\Sha(E/\mathbb{Q})[p] \ne 0$ for all admissible $p \ge 5$ (Dirichlet density $\ge 1/2$); (c) all torsors of $E_{34}$ are decided; (d) the genuine gain is on non-trivial torsors ($\mathrm{RANK}$, $\mathrm{PRIM}(2,4,4)$), not $\mathrm{POSRANK}$ | conditional on `hexagon:2612.00903` (unaudited) | proved conditionally |
| Thm 3 | (a) For every number field $K$ of degree $\le d$, every non-CM $E/K$, and every $p > \max(P(d), 2)$: $E[p]$ is irreducible, $E(K)[p] = 0$, $K(E[p] \setminus \{0\})$ is a single field of degree $p^2 - 1$, and $H^1(\operatorname{Gal}(K(E[p])/K), E[p]) = 0$, so restriction $H^1(K, E[p]) \hookrightarrow \operatorname{Hom}(G_{K(E[p])}, E[p])$ is injective. (b) This applies uniformly to all five quotients of every perfect-cuboid face for $p > P(1)$. (c) Weak Bombieri–Lang eliminates non-CM Galois-image side-conditions in the Manin hypothesis ladder, but does not decide `G1` or touch the CM locus | weak Bombieri–Lang (via `arXiv:2612.13015`, Ţurcaş) | proved conditionally |
| Thm 4 | (a) Every affine cone $V = \{F = 0\} \subset \mathbb{A}^N$ over a smooth projective hypersurface ($N = 4, d \le 4$; or $N \ge 5$, any $d$) is inf-inert; in particular, the singular four-cube cone $V_0: x^3 + y^3 + z^3 + w^3 = 0$ is inf-inert, and so is every fibre $V_n$ ($n \in \mathbb{Z}$) of the four-cube pencil. (b) $V_0$ is $\mathbb{Q}$-rational of dimension $3$ | none | proved |
| Thm 5 | (a) Parametric-dimension inflation on $V_0$: $\pi_{\mathbb{Z}}(V_0) = 11 > 3 = \dim V_0$ and $\pi_{\mathbb{Z}}^{\mathrm{prim}}(V_0) = 10$. (b) Any uniform integer-valued polynomial parametrization of the coregularity-one three-cubes family $X_k: x^3 + y^3 + z^3 = k$ (even restricted to the trivially soluble cube subfamily $k = -w^3$) requires at least $10$ free integer parameters ($9$ for primitive coverage). (c) Pullback barrier: polynomial elimination of $V_0$ in $(V_0 \cap W)(\mathbb{Z}) \ne \emptyset$ maps $4$-unknown systems into $11$-unknown systems (at Sun's ceiling $\nu(\mathbb{Z}) \le 11$) and cannot compress below $11$ free parameters ($10$ for primitive solutions) | conditional on `hexagon:2612.00896` (unaudited) | proved conditionally |

---

## 1. Unconditional Structural Split of the Genus-One Layer (Theorem 1)

Recall from `PerfectCuboidFaceQuotientsTwistPairsAndTorsion` (`0d4c0fd`) that a primitive Pythagorean face is a triple $(a, b, d)$ with $a^2 + b^2 = d^2$, $\gcd(a,b,d) = 1$, $a, d$ odd, and $4 \mid b$. The genus-5 face curve $H \subset \mathbb{P}^4$ has five genus-one quotients whose Jacobians decompose $J(H)$ up to isogeny:
- $EB(a, b): y^2 = x(x + a^2)(x + b^2)$ and its $-1$ twist $E_c = EB(a, b)^{(-1)}$,
- $EB(b, d): y^2 = x(x + b^2)(x + d^2)$ and its $-1$ twist $EB(a, d) \cong EB(b, d)^{(-1)}$,
- $F(a^4, b^4): y^2 = x(x + a^4)(x + b^4)$ (the universal $\mathbb{Z}/2 \times \mathbb{Z}/8$ family).

**Theorem 1 (unconditional).** For every primitive Pythagorean face $(a, b, d)$, none of the five elliptic quotients $EB(a, b)$, $E_c$, $EB(b, d)$, $EB(a, d)$, $F(a^4, b^4)$ has complex multiplication.

*Proof.* Every elliptic curve $E/\mathbb{Q}$ with complex multiplication has integral $j$-invariant $j(E) \in \mathbb{Z}$, because $j(\tau)$ is an algebraic integer for every quadratic imaginary $\tau$ and $j(E) \in \mathbb{Q}$. By the criterion of Néron–Ogg–Shafarevich and minimal models (Silverman, VII.5.5), an elliptic curve over $\mathbb{Q}_p$ with $v_p(j(E)) \ge 0$ has potentially good reduction at $p$, and therefore can never have multiplicative reduction at any prime $p$.

For any primitive Pythagorean triple $(a, b, d)$, we have $3 \mid ab$: if $3 \nmid a$ and $3 \nmid b$, then $a^2 \equiv b^2 \equiv 1 \pmod 3$, giving $d^2 = a^2 + b^2 \equiv 2 \pmod 3$, impossible. By Theorem 6(i) of `PerfectCuboidFaceQuotientsTwistPairsAndTorsion` (`0d4c0fd`), for any curve $y^2 = x(x + u^2)(x + v^2)$ with $\gcd(u, v) = 1$, every odd prime $p$ dividing $uv(u^2 - v^2)$ is a prime of multiplicative reduction (the model is minimal at $p$ since $c_4 = 16(u^4 - u^2 v^2 + v^4)$ is a $p$-unit, and the reduction mod $p$ has a node). Checking at the odd prime $p = 3$:
- For $EB(a, b)$: $3 \mid ab = uv$, so $EB(a, b)$ has multiplicative reduction at $3$.
- For $EB(b, d)$: either $3 \mid b$ (so $3 \mid bd = uv$) or $3 \mid a$ (so $3 \mid b^2 - d^2 = -a^2 = u^2 - v^2$ with $3 \nmid bd$); in either case $EB(b, d)$ has multiplicative reduction at $3$.
- For $F(a^4, b^4)$: $3 \mid a^2 b^2$, so $F(a^4, b^4)$ has multiplicative reduction at $3$.

Hence $EB(a, b)$, $EB(b, d)$, and $F(a^4, b^4)$ are non-CM. Finally, $E_c = EB(a, b)^{(-1)}$ and $EB(a, d) \cong EB(b, d)^{(-1)}$ are quadratic twists of $EB(a, b)$ and $EB(b, d)$, respectively, so they share the exact same $j$-invariants and are also non-CM. $\blacksquare$

*Structural consequence.* Within the genus-one layer `G1`, the CM stratum — which contains all Euclidean three-term power relations $\mathrm{PRIM}_{\mathrm{Eucl}}$, all congruent number curves, all Mordell curves (`EuclideanSignaturesAndTheCMGenusOneLayer` `174198e`), and the entire domain of `hexagon:2612.00903` — is completely disjoint from the perfect-cuboid face quotients. Conversely, the non-CM uniformity theorem of `arXiv:2612.13015` applies to 100% of perfect-cuboid face quotients.

---

## 2. Rank-Two CM Stratum under `hexagon:2612.00903` (Theorem 2)

Let $\mathcal{M}_{\mathrm{CM}, 2}$ denote the class of elliptic curves $E/\mathbb{Q}$ of algebraic rank $\operatorname{rank} E(\mathbb{Q}) = 2$ with complex multiplication by the maximal order $\mathcal{O}_K$ of an imaginary quadratic field $K$ of class number $1$. In particular, $\mathcal{M}_{\mathrm{CM}, 2}$ contains:
- all rank-2 congruent number curves $E_n: y^2 = x^3 - n^2 x$ ($n > 2$ squarefree, $K = \mathbb{Q}(i)$, $j = 1728$),
- all rank-2 quartic twists $E_D: y^2 = x^3 - Dx$ ($D$ fourth-power-free, $K = \mathbb{Q}(i)$, $j = 1728$),
- all rank-2 Mordell curves $y^2 = x^3 + k$ ($K = \mathbb{Q}(\sqrt{-3})$, $j = 0$).

**External claim (`hexagon:2612.00903`, unaudited).** For every $E \in \mathcal{M}_{\mathrm{CM}, 2}$ and every admissible good prime $p \ge 5$ (not dividing $2n$ for $E_n$; not dividing $D$ and excluding $p = 5$ when $D \equiv 2 \bmod 5$ for $E_D$; and for general $E \in \mathcal{M}_{\mathrm{CM}, 2}$, every good prime $p \ge 5$ except those that split in $K$ and divide $\#E(\mathbb{F}_p)$), there is a residue class $C_{E,p} \in \mathbb{F}_p$ extracted from the quadratic coefficient of the tame theta element of conductor $q$ (at suitable auxiliary primes $q$) such that, with no prior assumption on $\Sha(E/\mathbb{Q})$,
$$C_{E,p} = 0 \iff \Sha(E/\mathbb{Q})[p] \ne 0.$$
Additionally, for $n = 34$, `hexagon:2612.00903` reports $\Sha(E_{34}/\mathbb{Q})[p^\infty] = 0$ for every prime $p \le 840{,}000$.

**Theorem 2 (conditional on `hexagon:2612.00903`).** Assume the external claim above.
- **(a) Level-1 descent collapse.** If $E \in \mathcal{M}_{\mathrm{CM}, 2}$ satisfies $C_{E,p} \ne 0$ for at least one admissible prime $p \ge 5$, then $\Sha(E/\mathbb{Q})[p^\infty] = 0$, $E(\mathbb{Q})[p] = 0$, and $\dim_{\mathbb{F}_p} \operatorname{Sel}^{(p)}(E/\mathbb{Q}) = 2$. Consequently, a single first $p$-descent ($k = 1$) together with point search certifies $\operatorname{rank} E(\mathbb{Q}) = 2$, Hermite–Siksek saturation computes a generating set of $E(\mathbb{Q})$, and the uniform reduction of `GenusOneLayerTuringEquivalencesAndHypothesisLadder` (`afb184d`, Theorem 1) decides every `G1`, `G1^loc`, $\Gamma$-core, and $\mathrm{PRIM}_{\mathrm{Eucl}}$ instance whose Jacobian is $E$.
- **(b) All-admissible-prime $\Sha$-support dichotomy.** Let $\mathcal{A}_1$ be the uniform algorithm that dovetails point search (certified lower bound $\ell \le \operatorname{rank} E(\mathbb{Q})$ via canonical height regulator) with first $p$-descent over all primes $p \ge 5$ (upper bound $u_{p,1} = \dim_{\mathbb{F}_p} \operatorname{Sel}^{(p)}(E/\mathbb{Q}) - \dim_{\mathbb{F}_p} E(\mathbb{Q})[p]$), halting when $u_{p,1} = \ell$. On $\mathcal{M}_{\mathrm{CM}, 2}$, $\mathcal{A}_1$ halts and decides every torsor of $E$ **unless** $C_{E,p} = 0$ for every admissible prime $p \ge 5$, i.e., unless $\Sha(E/\mathbb{Q})[p] \ne 0$ for **every** good prime $p \ge 5$ inert in $K$ (a set of primes of Dirichlet density $1/2$) as well as every split good prime $p \ge 5$ not dividing $\#E(\mathbb{F}_p)$. In particular, on $\mathcal{M}_{\mathrm{CM}, 2}$ the hypothesis $\mathrm{Sha}_p$ of the Manin hypothesis ladder weakens to "$\Sha(E/\mathbb{Q})[p] = 0$ for at least one admissible prime $p \ge 5$".
- **(c) Explicit arithmetic witness ($n = 34$).** Conditional additionally on `hexagon:2612.00903`'s computation for $E_{34}: y^2 = x^3 - 34^2 x$, every genus-one curve $C/\mathbb{Q}$ with $\operatorname{Jac}(C) = E_{34}$ — including all congruence-filtered $\Gamma$-core quartics and all $\mathrm{PRIM}(2,4,4)$ descent quartics $N^2 = dM^4 - (34^2/d)e^4$ — is decided.
- **(d) Sharp boundary between $\mathrm{POSRANK}$ and $\mathrm{RANK}$.** For the congruent-number positivity problem (`POSRANK` on $E_n$) and the Euclidean positivity dictionaries of `EuclideanSignaturesAndTheCMGenusOneLayer` (`174198e`, Theorem 4), curves of algebraic rank $2$ are already semi-decided YES unconditionally by point search. The genuine decidability gain of (a)–(c) lies on **non-trivial torsors** (`G1`, `G1^loc`, $\Gamma$, and $\mathrm{PRIM}(2,4,4) \equiv_T \mathrm{RANK}_{1728}$), where answering NO on a locally soluble $m$-covering requires certifying the exact rank upper bound $2$ and computing full Mordell–Weil generators.

*Proof.*
(a) By `hexagon:2612.00903`, $C_{E,p} \ne 0$ implies $\Sha(E/\mathbb{Q})[p] = 0$. Since $\Sha(E/\mathbb{Q})[p^\infty]$ is a $p$-primary torsion abelian group, triviality of its $p$-torsion forces $\Sha(E/\mathbb{Q})[p^\infty] = 0$ (any nonzero element $x$ of order $p^m$, $m \ge 1$, yields a nonzero element $p^{m-1}x \in \Sha(E/\mathbb{Q})[p]$). For every CM elliptic curve $E/\mathbb{Q}$, the rational torsion subgroup $E(\mathbb{Q})_{\mathrm{tors}}$ is isomorphic to a subgroup of $\mathbb{Z}/4\mathbb{Z}$, $\mathbb{Z}/6\mathbb{Z}$, or $\mathbb{Z}/2\mathbb{Z} \times \mathbb{Z}/2\mathbb{Z}$ (Olson 1974), so $E(\mathbb{Q})[p] = 0$ for every prime $p \ge 5$. From the exact descent sequence
$$0 \longrightarrow E(\mathbb{Q})/pE(\mathbb{Q}) \longrightarrow \operatorname{Sel}^{(p)}(E/\mathbb{Q}) \longrightarrow \Sha(E/\mathbb{Q})[p] \longrightarrow 0,$$
we obtain $\dim_{\mathbb{F}_p} \operatorname{Sel}^{(p)}(E/\mathbb{Q}) = \operatorname{rank} E(\mathbb{Q}) + \dim_{\mathbb{F}_p} E(\mathbb{Q})[p] + \dim_{\mathbb{F}_p} \Sha(E/\mathbb{Q})[p] = 2 + 0 + 0 = 2$. Thus first $p$-descent yields $u_{p,1} = 2$, matching the lower bound $\ell = 2$ from point search. Saturation and `afb184d` Theorem 1(a),(c),(d) then compute $E(\mathbb{Q})$ and decide every `G1`, `G1^loc`, $\Gamma$, and $\mathrm{PRIM}_{\mathrm{Eucl}}$ instance with Jacobian $E$.

(b) For any $E \in \mathcal{M}_{\mathrm{CM}, 2}$, point search eventually reaches $\ell = 2$. Every good prime $p \ge 5$ that is inert in $K$ is admissible (the exclusion applies only to primes that split in $K$ and divide $\#E(\mathbb{F}_p)$), and by Chebotarev's density theorem the inert primes have Dirichlet density $1/2$. If $\mathcal{A}_1$ never halts on $E$, then $u_{p,1} > 2$ for every admissible $p \ge 5$, hence $\Sha(E/\mathbb{Q})[p] \ne 0$ and $C_{E,p} = 0$ for every admissible $p \ge 5$. Conversely, if $\Sha(E/\mathbb{Q})[p] = 0$ for one admissible $p \ge 5$, then $C_{E,p} \ne 0$ and (a) applies.

(c) Immediate from (a) applied to $E_{34}$ at any admissible prime $p \le 840{,}000$ (e.g., $p = 5$, since $5 \nmid 2 \cdot 34$).

(d) If $\operatorname{rank} E(\mathbb{Q}) = 2 \ge 1$, enumerating rational points on $E$ and checking non-torsion (via Mazur's bound or canonical height) terminates with a YES answer for `POSRANK`. By contrast, for a locally soluble $m$-covering $C \to E$ representing a nonzero class $[C] \in \Sha(E/\mathbb{Q})[m]$, point search on $C$ never terminates, and certifying $C(\mathbb{Q}) = \emptyset$ requires checking $[C] \notin \delta(E(\mathbb{Q})/mE(\mathbb{Q}))$, which requires the exact rank and Mordell–Weil generators from (a). $\blacksquare$

---

## 3. Weak Bombieri–Lang and Serre Uniformity in the Manin Hypothesis Ladder (Theorem 3)

**External theorem (`arXiv:2612.13015`, George C. Ţurcaş).** Assuming the weak Bombieri–Lang conjecture, for every $d \ge 1$ there exists a constant $P(d)$ such that if $K$ is a number field of degree $[K : \mathbb{Q}] \le d$ and $E/K$ is an elliptic curve without complex multiplication, then for every prime $p > P(d)$ the image of the mod-$p$ Galois representation $\rho_{E,p}: G_K \to \mathrm{GL}_2(\mathbb{F}_p)$ contains $\mathrm{SL}_2(\mathbb{F}_p)$. Moreover, the index of the adelic Galois image is bounded in terms of $d$ alone.

We first recall an elementary cohomological lemma, proved in full for self-containment.

**Lemma 3.1 (Sah's lemma).** Let $G$ be a finite group, $M$ a finite $G$-module, and $z \in Z(G)$ a central element such that $z - 1: M \to M$ is an automorphism. Then $H^1(G, M) = 0$.

*Proof.* Let $f: G \to M$ be a $1$-cocycle. For every $g \in G$, $zg = gz$ implies $f(z) + z f(g) = f(zg) = f(gz) = f(g) + g f(z)$, hence $(z - 1)f(g) = (g - 1)f(z)$. Since $z - 1$ commutes with the $G$-action and is invertible on $M$, setting $m = (z - 1)^{-1} f(z) \in M$ gives $f(g) = (g - 1)m$ for all $g \in G$, so $f$ is a $1$-coboundary. $\blacksquare$

**Theorem 3 (conditional on weak Bombieri–Lang, via `arXiv:2612.13015`).** Assume the weak Bombieri–Lang conjecture, and let $P(d)$ be the constant of `arXiv:2612.13015`.
- **(a) Uniform Galois-descent injectivity.** For every $d \ge 1$, every number field $K$ with $[K : \mathbb{Q}] \le d$, every non-CM elliptic curve $E/K$, and every prime $p > \max(P(d), 2)$:
  1. $E[p]$ is an irreducible $G_K$-module, $E(K)[p] = 0$, $E$ admits no $K$-rational $p$-isogeny, and the $p$-descent étale algebra $\mathrm{Map}_{G_K}(E[p] \setminus \{0\}, \overline{K})$ is a single field extension of $K$ of degree $p^2 - 1$.
  2. Writing $G = \operatorname{Gal}(K(E[p])/K) \cong \rho_{E,p}(G_K)$, we have $H^1(G, E[p]) = 0$, and therefore the restriction map
     $$H^1(K, E[p]) \hookrightarrow \operatorname{Hom}_G(G_{K(E[p])}, E[p])$$
     is injective.
- **(b) Uniform big image on all perfect-cuboid faces.** For every primitive Pythagorean face $(a, b, d)$ and every one of the five elliptic quotients $E \in \{EB(a,b), E_c, EB(b,d), EB(a,d), F(a^4, b^4)\}$ of the face curve $H$, we have $\rho_{E,p}(G_{\mathbb{Q}}) = \mathrm{GL}_2(\mathbb{F}_p)$ for all $p > P(1)$, and all conclusions of (a) hold uniformly for $p > \max(P(1), 2)$.
- **(c) Placement in the Manin hypothesis ladder.** Weak Bombieri–Lang reaches into `G1` via moduli (Siegel modular threefolds of general type) and uniformly removes the big-image hypothesis ($\rho_{E,p}(G_K) \supseteq \mathrm{SL}_2(\mathbb{F}_p)$) for all non-CM curves over bounded-degree number fields at $p > P(d)$ (including all five quotients of every perfect-cuboid face). However, weak Bombieri–Lang alone is not known to collapse the Turing degree of `G1` to $0$:
  1. `arXiv:2612.13015` yields an ineffective constant $P(d)$ and provides no upper bound on $\dim_{\mathbb{F}_p} \Sha(E/K)[p]$ or on $\operatorname{rank} E(K)$;
  2. `arXiv:2612.13015` is silent on the CM locus ($13$ rational $j$-invariants), which carries $\mathrm{PRIM}(2,4,4) \equiv_T \mathrm{RANK}_{1728}$ and all Euclidean three-term power relations.

*Proof.*
(a) By `arXiv:2612.13015`, $G = \rho_{E,p}(G_K)$ contains $\mathrm{SL}_2(\mathbb{F}_p)$. For any nonzero $v \in \mathbb{F}_p^2$, extending $v$ to a basis $(v, w)$ of $\mathbb{F}_p^2$ and rescaling $w$ so that $\det(v, w) = 1$ gives $g \in \mathrm{SL}_2(\mathbb{F}_p)$ sending $e_1$ to $v$. Thus $\mathrm{SL}_2(\mathbb{F}_p)$ acts transitively on $\mathbb{F}_p^2 \setminus \{0\}$ (of size $p^2 - 1$) and on $\mathbb{P}^1(\mathbb{F}_p)$. It follows that $E[p]$ has no proper nonzero $G_K$-invariant subspace (hence is irreducible, $E(K)[p] = 0$, and there is no $K$-rational $p$-isogeny) and that $E[p] \setminus \{0\}$ is a single $G_K$-orbit of size $p^2 - 1$, so the $p$-descent étale algebra is a single field of degree $p^2 - 1$.

For (2), since $\det(-I) = (-1)^2 = 1$, we have $-I \in \mathrm{SL}_2(\mathbb{F}_p) \subseteq G$. Clearly $-I \in Z(G)$, and $(-I) - I = -2I$ is invertible on $E[p] \cong \mathbb{F}_p^2$ because $p > 2$. Lemma 3.1 gives $H^1(G, E[p]) = 0$. The inflation-restriction exact sequence
$$0 \longrightarrow H^1(G, E[p]) \longrightarrow H^1(K, E[p]) \longrightarrow H^1(K(E[p]), E[p])^G = \operatorname{Hom}_G(G_{K(E[p])}, E[p])$$
then forces the restriction map to be injective.

(b) By Theorem 1, every one of the five quotients $E$ of $H$ is non-CM over $\mathbb{Q}$. For $K = \mathbb{Q}$, $\det \circ \rho_{E,p} = \chi_p: G_{\mathbb{Q}} \to \mathbb{F}_p^\times$ is surjective (since $\mathbb{Q}(\zeta_p)/\mathbb{Q}$ has degree $p - 1$), so $\mathrm{SL}_2(\mathbb{F}_p) \subseteq \rho_{E,p}(G_{\mathbb{Q}})$ implies $\rho_{E,p}(G_{\mathbb{Q}}) = \mathrm{GL}_2(\mathbb{F}_p)$ for all $p > P(1)$. Part (a) then applies uniformly.

(c) Immediate from (a), (b), and the structure of `HypothesisLatticeOfTheManinProgramme` (`57c2699`, §2): even when $\rho_{E,p}(G_{\mathbb{Q}}) = \mathrm{GL}_2(\mathbb{F}_p)$ is known unconditionally, finiteness of $\Sha(E/\mathbb{Q})[p^\infty]$ and computability of $\operatorname{rank} E(\mathbb{Q})$ remain open in analytic rank $\ge 2$, and CM curves never satisfy $\rho_{E,p}(G_{\mathbb{Q}}) \supseteq \mathrm{SL}_2(\mathbb{F}_p)$. $\blacksquare$

**Updated genus-one hypothesis ladder (combining `afb184d`, `57c2699`, `hexagon:2612.00903`, and `arXiv:2612.13015`):**

| Hypothesis | Effect on `G1` (= `RANK`) | CM locus ($j \in \{0, 1728, \dots\}$) | Non-CM bulk (incl. all cuboid faces) |
|---|---|---|---|
| none | c.e. degree in $[0, 0']$, decided on analytic rank $\le 1$ | decided on analytic rank $\le 1$ | decided on analytic rank $\le 1$ |
| `abc` (any form), `GRH` | degree unchanged | unchanged | unchanged |
| weak Bombieri–Lang (`arXiv:2612.13015`) | degree not known to drop | untouched | uniform big image $\supseteq \mathrm{SL}_2(\mathbb{F}_p)$ for $p > P(d)$; uniform Sah's-lemma descent injectivity |
| `hexagon:2612.00903` (unaudited) + $\exists$ admissible $p$ with $\Sha[p] = 0$ | — | decides rank-2 $\mathcal{M}_{\mathrm{CM},2}$ at descent level $k = 1$ | untouched (disjoint by Thm 1) |
| $\mathrm{Sha}_p$ or $\mathrm{BSD}_r$ | degree $0$ (`G1` decidable) | decidable | decidable |

---

## 4. Inf-Inertness and $\mathbb{Q}$-Rationality of the Four-Cube Cone and Pencil (Theorem 4)

Let $V_n = \{x^3 + y^3 + z^3 + w^3 = n\} \subset \mathbb{A}^4$ for $n \in \mathbb{Z}$. For $n \ne 0$, $V_n$ is a smooth affine cubic threefold transversal at infinity, with smooth projective closure $\overline{V}_n \subset \mathbb{P}^4$ and smooth boundary at infinity $S_0 = \{x^3 + y^3 + z^3 + w^3 = 0\} \subset \mathbb{P}^3$ (the Fermat cubic surface). For $n = 0$, $V_0$ is the affine cone over $S_0$, with an isolated singularity at the origin $0 \in \mathbb{A}^4$.

Recall from `InfMultiplicityInertnessOfAffineHypersurfaces` (`4447df6`) that an irreducible affine variety $V$ over $\mathbb{C}$ is **inf-inert** if it admits no dominant morphism $\varphi: V \to B^\circ$ to a smooth curve $B^\circ$ (with smooth completion $\overline{B}$) whose inf-orbifold base $(\overline{B}, \sum_{b \notin B^\circ} b + \sum_{b \in B^\circ} (1 - 1/m_b) b)$ is hyperbolic, where $m_b$ is the least multiplicity of an irreducible component of $\varphi^*(b)$ (on $V_{\mathrm{sm}}$), with $m_b = \infty$ if $\varphi^{-1}(b) = \emptyset$. Corollary 3(c) of `4447df6` proved inf-inertness for *smooth* hypersurfaces in $\mathbb{A}^N$ ($N \ge 4$) transversal at infinity, leaving singular cones unaddressed. We close this gap unconditionally.

**Theorem 4 (unconditional).**
- **(a) Affine-cone inf-inertness.** Let $V = \{F(x_1, \dots, x_N) = 0\} \subset \mathbb{A}^N$ be the affine cone over a smooth projective hypersurface $S = \{F = 0\} \subset \mathbb{P}^{N-1}$ of degree $d$. If either ($N = 4$ and $d \le 4$) or ($N \ge 5$ and $d \ge 1$), then $V$ is inf-inert. In particular, the singular four-cube cone $V_0$ is inf-inert, and **every** fibre $V_n$ ($n \in \mathbb{Z}$) of the four-cube pencil is inf-inert.
- **(b) Log-geometry and Birch-window placement.** For $n \ne 0$, $K_{\overline{V}_n} + S_0 = -2H + H = -H$ is anti-ample (so $V_n$ is log Fano, $\bar{\kappa}(V_n) = -\infty$, not log Calabi–Yau), yet $V_n$ is inf-inert and sits at $(d, N) = (3, 4)$ strictly inside the Birch window $W = \{(d, N) : d \ge 3,\ 3 \le N \le (d - 1) 2^d\}$ ($3 \le N \le 16$ for $d = 3$) of `CircleMethodWindowForInertHypersurfaces` (`e5f5238`).
- **(c) $\mathbb{Q}$-rationality of $V_0$.** The Fermat cubic surface $S_0 \subset \mathbb{P}^3$ is $\mathbb{Q}$-rational of dimension $2$, and the affine cone $V_0$ is $\mathbb{Q}$-rational of dimension $3$.

*Proof.*
(a) Since $S \subset \mathbb{P}^{N-1}$ is smooth, $V \subset \mathbb{A}^N$ has an isolated singularity at the origin $0$, and its projective closure $\overline{V} \subset \mathbb{P}^N$ meets the hyperplane at infinity $H_\infty \cong \mathbb{P}^{N-1}$ transversely in $S$. Suppose $\varphi: V \to B^\circ$ is a dominant morphism to a smooth curve $B^\circ$. Choose a general affine hyperplane $H \subset \mathbb{A}^N$ not passing through $0$, and set $Y = V \cap H \subset H \cong \mathbb{A}^{N-1}$. By Bertini's theorem:
1. $Y$ lies inside the smooth locus $V \setminus \{0\}$ and is a smooth affine hypersurface of degree $d$ in $\mathbb{A}^{N-1}$ transversal at infinity (its boundary $S \cap (\overline{H} \cap H_\infty)$ is smooth).
2. Since $\dim V = N - 1 \ge 3$, the general fibre of $\varphi$ has dimension $N - 2 \ge 2$, so $H$ meets the general fibre in dimension $N - 3 \ge 1$, and $\varphi|_Y: Y \to B^\circ$ is dominant.
3. For every $c \in B^\circ$ with $\varphi^{-1}(c) \ne \emptyset$, each irreducible component $C$ of $\varphi^*(c)$ has dimension $N - 2 \ge 2$, so $C \cap (V \setminus \{0\})$ is dense in $C$. A general hyperplane $H$ meets $C \cap (V \setminus \{0\})$ transversely at smooth points, so every component of $(\varphi|_Y)^*(c)$ appears with multiplicity $\ge \operatorname{mult}_C(\varphi^*(c)) \ge m_c(\varphi)$ (and if $H$ misses $\varphi^{-1}(c)$, then $m_c(\varphi|_Y) = \infty \ge m_c(\varphi)$).

Hence $m_c(\varphi|_Y) \ge m_c(\varphi)$ for every $c \in B^\circ$. If $N = 4$ and $d \le 4$, then $Y \subset \mathbb{A}^3$ is a smooth affine surface of degree $\le 4$ transversal at infinity, which is inf-inert by `InfMultiplicityInertnessOfAffineHypersurfaces` (`4447df6`, Corollary 3(a)). (For $d = 3$, this is also completely elementary: by `4447df6` Theorem 1 any hyperbolic inf-morphism extends to a base-point-free fibration $\psi: \overline{Y} \to \mathbb{P}^1$ on the smooth cubic surface $\overline{Y}$; adjunction $2g(F) - 2 = F \cdot K_{\overline{Y}} = -F \cdot H < 0$ forces $g(F) = 0$ and $F \cdot H = 2$, and a multiple fibre $\psi^*(c)$ with $m_c \ge 2$ would have to be $2L$ for a line $L \subset \overline{Y}$, contradicting $0 = F^2 = 4L^2 = -4$.) If $N \ge 5$, then $Y \subset \mathbb{A}^{N-1}$ ($N - 1 \ge 4$) is inf-inert by `4447df6` Corollary 3(c). In both cases, $(B^\circ, \Delta(\varphi|_Y))$ is not hyperbolic, so $(B^\circ, \Delta(\varphi))$ is not hyperbolic. Thus $V$ is inf-inert. Applying this to $V_0$ ($N = 4, d = 3$) and `4447df6` Corollary 3(c) to $V_n$ ($n \ne 0$) shows that every fibre $V_n$ ($n \in \mathbb{Z}$) is inf-inert.

(b) Immediate from adjunction on $\overline{V}_n \subset \mathbb{P}^4$ ($K_{\overline{V}_n} = (-5 + 3)H = -2H$) and `CircleMethodWindowForInertHypersurfaces` (`e5f5238`, Corollary 3).

(c) Let $\omega = e^{2\pi i/3}$. The smooth Fermat cubic surface $S_0 \subset \mathbb{P}^3$ contains the $\operatorname{Gal}(\mathbb{Q}(\omega)/\mathbb{Q})$-conjugate pair of lines
$$M_1 = \{x + \omega y = 0,\ z + \omega w = 0\}, \qquad M_2 = \{x + \omega^2 y = 0,\ z + \omega^2 w = 0\}.$$
They are skew: if $(x:y:z:w) \in M_1 \cap M_2$, then $x = -\omega y = -\omega^2 y \implies y = 0 \implies x = 0$, and similarly $z = w = 0$. For a general point $P \in S_0 \setminus (M_1 \cup M_2)$, there is a unique line $\ell_P \subset \mathbb{P}^3$ through $P$ meeting both $M_1$ and $M_2$ (the intersection of the planes $\operatorname{span}(P, M_1)$ and $\operatorname{span}(P, M_2)$); conversely, a general line meeting $M_1$ and $M_2$ meets the cubic $S_0$ in a unique third point $P$. Because $\{M_1, M_2\}$ is $\operatorname{Gal}(\mathbb{Q}(\omega)/\mathbb{Q})$-invariant, this defines a $\mathbb{Q}$-birational map $S_0 \dashrightarrow \operatorname{Res}_{\mathbb{Q}(\omega)/\mathbb{Q}}(\mathbb{P}^1) / \sim \cong \mathbb{P}^1 \times \mathbb{P}^1$ (more directly, projecting to a $\mathbb{Q}$-rational plane $H_0 \cong \mathbb{P}^2$ disjoint from $M_1 \cap M_2 = \emptyset$ sends $P \mapsto \ell_P \cap H_0$, giving a $\mathbb{Q}$-birational map $S_0 \dashrightarrow \mathbb{P}^2_{\mathbb{Q}}$). Thus $S_0$ is $\mathbb{Q}$-rational of dimension $2$. Since $V_0 \setminus \{0\} \to S_0$ is a $\mathbb{G}_m$-bundle, $V_0$ is $\mathbb{Q}$-birational to $S_0 \times \mathbb{A}^1 \dashrightarrow \mathbb{A}^3_{\mathbb{Q}}$, hence $\mathbb{Q}$-rational of dimension $3$. $\blacksquare$

---

## 5. Parametric Complexity vs. Inert Cores under `hexagon:2612.00896` (Theorem 5)

For an affine variety $V \subset \mathbb{A}^N$ defined over $\mathbb{Z}$, let $\mathrm{Int}(\mathbb{Z}^m) = \{f \in \mathbb{Q}[t_1, \dots, t_m] : f(\mathbb{Z}^m) \subseteq \mathbb{Z}\}$ be the ring of integer-valued polynomials in $m$ variables. Define the **integral polynomial parameter complexity** $\pi_{\mathbb{Z}}(V) \in \mathbb{N} \cup \{\infty\}$ to be the least $m$ such that there exist finitely many maps $F_1, \dots, F_r \in \mathrm{Int}(\mathbb{Z}^m)^N$ with $V(\mathbb{Z}) = \bigcup_{j=1}^r F_j(\mathbb{Z}^m)$, and let $\pi_{\mathbb{Z}}^{\mathrm{prim}}(V)$ be the least $m$ such that finitely many maps $F_1, \dots, F_r \in \mathrm{Int}(\mathbb{Z}^m)^N$ taking values in $V(\mathbb{Z})$ cover all primitive points $V(\mathbb{Z})_{\mathrm{prim}} = \{v \in V(\mathbb{Z}) : \gcd(v_1, \dots, v_N) = 1\}$.

**External claim (`hexagon:2612.00896`, unaudited; upper bound in companion `hexagon:2612.00824`).** For the four-cube cone $V_0 = \{x^3 + y^3 + z^3 + w^3 = 0\} \subset \mathbb{A}^4$,
$$\pi_{\mathbb{Z}}(V_0) = 11, \qquad \pi_{\mathbb{Z}}^{\mathrm{prim}}(V_0) = 10,$$
where both lower bounds hold over $\mathrm{Int}(\mathbb{Z}^m)$ and both upper bounds are achieved by explicit polynomial parametrizations over $\mathbb{Z}$.

**Theorem 5 (conditional on `hexagon:2612.00896`).** Assume the external claim above.
- **(a) Parametric-dimension inflation on a $\mathbb{Q}$-rational abc-inert variety.** Although $V_0$ is $\mathbb{Q}$-rational of dimension $3$ (Theorem 4(c)) and its integral existence problem $V_0(\mathbb{Z}) \ne \emptyset$ is trivially decided by a $1$-parameter line $(t, -t, 0, 0)$, exhaustive integral polynomial parametrization inflates the parameter count from $\dim V_0 = 3$ to $\pi_{\mathbb{Z}}(V_0) = 11$ (a gap of $+8$; and $+7$ for primitive coverage).
- **(b) Uniform parametric lower bound on the coregularity-one three-cubes core.** Let $X_k = \{x^3 + y^3 + z^3 = k\} \subset \mathbb{A}^3$ be the coregularity-one log Calabi–Yau three-cubes family of `CoregularityOfLogCalabiYauDiophantineCores` (`9c14cc7`). Suppose finitely many integer-valued polynomial maps $P_1, \dots, P_r \in \mathrm{Int}(\mathbb{Z}^{m+1})^3$ (in inputs $(w, t_1, \dots, t_m)$) uniformly cover the cube-target subfamily:
  $$X_{-w^3}(\mathbb{Z}) = \bigcup_{j=1}^r P_j(w, \mathbb{Z}^m) \qquad \text{for every } w \in \mathbb{Z}.$$
  Then **$m \ge 10$** (and **$m \ge 9$** even if only solutions with $\gcd(x, y, z, w) = 1$ are required to be covered, with nonprimitive outputs permitted). A fortiori, any uniform integer-valued polynomial parametrization $Q_1, \dots, Q_r \in \mathrm{Int}(\mathbb{Z}^{m+1})^3$ of the full three-cubes family $\{X_k\}_{k \in \mathbb{Z}}$ requires **$m \ge 10$** free integer parameters, despite $\dim X_k = 2$ and despite $X_{-w^3}(\mathbb{Z}) \ne \emptyset$ being trivially decidable for all $w \in \mathbb{Z}$.
- **(c) Pullback barrier and Sun's universality ceiling $\nu(\mathbb{Z}) \le 11$.** For any additional Diophantine system $W = \{g_1 = \dots = g_s = 0\} \subset \mathbb{A}^4$, eliminating $V_0$ via a finite polynomial cover $F_1, \dots, F_r : \mathbb{Z}^m \to V_0(\mathbb{Z})$ gives the truth-table reduction
  $$(V_0 \cap W)(\mathbb{Z}) \ne \emptyset \iff \bigvee_{j=1}^r \exists \mathbf{t} \in \mathbb{Z}^m : g_1(F_j(\mathbf{t})) = \dots = g_s(F_j(\mathbf{t})) = 0.$$
  By `hexagon:2612.00896`:
  1. $m = 11$ suffices, placing every polynomial elimination of $V_0$ into a finite disjunction of Diophantine systems in $11$ integer unknowns — right at Sun's universality ceiling $\nu(\mathbb{Z}) \le 11$ (`CircleMethodWindowForInertHypersurfaces` `e5f5238`, §4).
  2. No polynomial elimination of $V_0$ (even over $\mathrm{Int}(\mathbb{Z}^m)$) can compress $(V_0 \cap W)(\mathbb{Z}) \ne \emptyset$ below $11$ free integer parameters (or $10$ for primitive solutions), even though $V_0 \cap W \subset \mathbb{A}^4$ natively has only $4$ unknowns — and when $W$ is a single linear hyperplane, $V_0 \cap W$ is a $3$-unknown coregularity-one cubic surface in $\mathbb{A}^3$.

*Proof.*
(a) Direct combination of Theorem 4(a),(c) with `hexagon:2612.00896`.

(b) Given $P_1, \dots, P_r \in \mathrm{Int}(\mathbb{Z}^{m+1})^3$ with $P_j(w, \mathbf{t}) \in X_{-w^3}(\mathbb{Z})$ and $X_{-w^3}(\mathbb{Z}) = \bigcup_{j=1}^r P_j(w, \mathbb{Z}^m)$ for every $w \in \mathbb{Z}$, define $\widetilde{P}_j: \mathbb{Z}^{m+1} \to \mathbb{Z}^4$ by
$$\widetilde{P}_j(w, t_1, \dots, t_m) = (P_j(w, t_1, \dots, t_m),\, w).$$
Then each $\widetilde{P}_j$ belongs to $\mathrm{Int}(\mathbb{Z}^{m+1})^4$ and maps $\mathbb{Z}^{m+1}$ into $V_0(\mathbb{Z})$. Since $V_0(\mathbb{Z}) = \bigcup_{w \in \mathbb{Z}} \{(x, y, z, w) : (x, y, z) \in X_{-w^3}(\mathbb{Z})\}$, the finite family $\{\widetilde{P}_1, \dots, \widetilde{P}_r\}$ covers $V_0(\mathbb{Z})$ using $m + 1$ free integer parameters. By `hexagon:2612.00896`, $m + 1 \ge \pi_{\mathbb{Z}}(V_0) = 11$, so $m \ge 10$. If coverage is required only for solutions with $\gcd(x, y, z, w) = 1$, then $\{\widetilde{P}_j\}$ covers $V_0(\mathbb{Z})_{\mathrm{prim}}$, so $m + 1 \ge \pi_{\mathbb{Z}}^{\mathrm{prim}}(V_0) = 10$, giving $m \ge 9$. Finally, if $Q_1, \dots, Q_r \in \mathrm{Int}(\mathbb{Z}^{m+1})^3$ uniformly cover $X_k(\mathbb{Z})$ for all $k \in \mathbb{Z}$, then setting $P_j(w, \mathbf{t}) := Q_j(-w^3, \mathbf{t}) \in \mathrm{Int}(\mathbb{Z}^{m+1})^3$ uniformly covers $X_{-w^3}(\mathbb{Z})$, forcing $m \ge 10$.

(c) The equivalence is immediate from $V_0(\mathbb{Z}) = \bigcup_{j=1}^r F_j(\mathbb{Z}^m)$, and the upper and lower bounds on $m$ are immediate from $\pi_{\mathbb{Z}}(V_0) = 11$ and $\pi_{\mathbb{Z}}^{\mathrm{prim}}(V_0) = 10$. $\blacksquare$

**Parametric vs. non-parametric decidability landscape on abc-inert cores:**

| Inert variety / core | $\dim$ | Coregularity / log type | Existence decidability | Integral polynomial parametrization |
|---|---|---|---|---|
| Markoff-type surfaces (`9c14cc7` Thm 2) | $2$ | log CY, coregularity $0$ | **decidable** (Vieta descent, non-parametric) | not required for decision |
| Four-cube cone $V_0$ (Thm 4–5) | $3$ | singular cone, $\mathbb{Q}$-rational | **trivially decidable** ($1$-param line) | $\pi_{\mathbb{Z}} = 11$, $\pi_{\mathbb{Z}}^{\mathrm{prim}} = 10$ (cond. `2612.00896`) |
| Four-cube pencil $V_n$, $n \ne 0$ (Thm 4) | $3$ | log Fano, Birch window $(3,4)$ | **decidable** for $n \not\equiv \pm 4 \bmod 9$ (Demjanenko); open for $n \equiv \pm 4 \bmod 9$ | $1$-param witness suffices for $n \not\equiv \pm 4 \bmod 9$ |
| Three-cubes cube slice $X_{-w^3}$ (Thm 5(b)) | $2$ | log CY, coregularity $1$ | **trivially decidable** ($1$-param line) | uniform $m \ge 10$ (cond. `2612.00896`) |
| General three cubes $X_k$ / $\Delta$ (`9c14cc7`) | $2$ | log CY, coregularity $1$ | **open** unconditionally (Heath-Brown $\Rightarrow$ P for $X_k$) | uniform $m \ge 10$ for $X_k$ (cond. `2612.00896`) |

This sharpens the picture of `CoregularityOfLogCalabiYauDiophantineCores` and `CircleMethodWindowForInertHypersurfaces`: unlike smooth conics or rational quadrics (where $\pi_{\mathbb{Z}}^{\mathrm{prim}} = \dim$, e.g. Pythagorean triples), on cubic abc-inert varieties $\mathbb{Q}$-rationality and trivial existence decidability coexist with severe integral parametric inflation ($\pi_{\mathbb{Z}} \gg \dim$), blocking polynomial elimination as a tool for compressing inert cores toward the $d(\mathbb{Z}) \in [2, 10]$ frontier.

---

## 6. Open Questions

1. **Rank-two CM all-prime $\Sha$-support:** Can one prove unconditionally (or under `hexagon:2612.00903` plus $p$-adic $L$-function nonvanishing) that no $E \in \mathcal{M}_{\mathrm{CM}, 2}$ has $\Sha(E/\mathbb{Q})[p] \ne 0$ for all inert good primes $p \ge 5$? That would close $\mathcal{M}_{\mathrm{CM}, 2}$ completely at descent level $k = 1$.
2. **Effective $P(d)$ from effective Bombieri–Lang:** Does an effective version of weak Bombieri–Lang for Siegel modular threefolds make $P(d)$ in `arXiv:2612.13015` computable, yielding an explicit threshold above which every perfect-cuboid face quotient has surjective mod-$p$ Galois representation?
3. **Parametric inflation for inhomogeneous four cubes $V_n$ ($n \ne 0$) and $\Delta$:** For fixed $n \ne 0$ (e.g. $n = 1$), is $\pi_{\mathbb{Z}}(V_n)$ finite, and if so, does $\pi_{\mathbb{Z}}(V_n) \ge 10$? Similarly, for $\mathbb{Q}$-rational subfamilies of the quartic del Pezzo core $\Delta$ (`f05dea0`), does $\pi_{\mathbb{Z}}(\Delta)$ exhibit the same inflation above $\dim = 2$?
4. **Degree-3 vs. degree-4 inert threshold:** Theorem 4(a) shows that affine cones over smooth cubic and quartic surfaces in $\mathbb{P}^3$ are inf-inert. Does every smooth affine hypersurface in $\mathbb{A}^3$ of degree $d = 3$ with smooth boundary have $\pi_{\mathbb{Z}} = \infty$ (no finite polynomial cover of its integral points) when its integral points are Zariski dense?

---

## 7. References and Credits

- **Primary external sources:**
  - `arXiv:2612.13015` — George C. Ţurcaş, *On Serre's uniformity question and the Bombieri-Lang conjecture* (2026-12-08, refereed-track preprint).
  - `hexagon:2612.00903` — *Tame theta elements and the Tate–Shafarevich group of congruent number curves of rank two* (unaudited AI-written work, sponsored by Manvir Jaswal, 2026-12-09).
  - `hexagon:2612.00896` — *The Minimum Number of Free Integer Parameters for the Four-Cube Equation* (unaudited AI-written work, sponsored by Mite Wang, 2026-12-09; companion `hexagon:2612.00824`).
- **Classical results cited:** Silverman (*The Arithmetic of Elliptic Curves*, VII.5.5, integrality of CM $j$-invariants and potentially good reduction); Olson (1974, torsion of CM elliptic curves over $\mathbb{Q}$); Sah's lemma; Segre–Manin ($\mathbb{Q}$-rationality of cubic surfaces with a conjugate pair of skew lines); Demjanenko (1966, sums of four cubes for $n \not\equiv \pm 4 \bmod 9$); Z.-W. Sun (2021, $\nu(\mathbb{Z}) \le 11$); Chebotarev density theorem; Bertini's theorem.
- **Prior informal, unaudited repository packages cited:** `GenusOneLayerTuringEquivalencesAndHypothesisLadder` (`afb184d`), `EuclideanSignaturesAndTheCMGenusOneLayer` (`174198e`), `PerfectCuboidFaceQuotientsTwistPairsAndTorsion` (`0d4c0fd`), `CoregularityOfLogCalabiYauDiophantineCores` (`9c14cc7`), `InfMultiplicityInertnessOfAffineHypersurfaces` (`4447df6`), `CircleMethodWindowForInertHypersurfaces` (`e5f5238`), `HypothesisLatticeOfTheManinProgramme` (`57c2699`).

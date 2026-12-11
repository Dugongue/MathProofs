# Ghost transport equals provable soundness

**Status: informal, not independently audited.**

The ghost hierarchy (definitions D1–D6 and theorems T1–T5 of the 2026-12-10 draft; corrected definitions in the package GhostFramesFoundations) ranks a problem by the existence of *ghosts*: normalised functionals on filtered observables that are non-negative on a sound cone. Its morphisms (D5) are meant to carry ghosts from one problem to another, so that a refutation of the target pulls back to a refutation of the source (T5). This package answers the question "which maps transport ghosts?" exactly, and derives from the answer the negative side of the transport question: which standard reductions cannot be ghost morphisms, and why.

## Main theorem

**Theorem A (transport criterion).** Let $\varphi: A'\to A$ be linear and unital with $\varphi(A'_\alpha)\subseteq A_\beta$. Assume the order-unit hypothesis (OU) at level β of the source frame. Then the following are equivalent:

1. $E\mapsto E\circ\varphi$ maps $G_\beta(I)$ into $G_\alpha(I')$;
2. $\varphi(K'_\alpha)\subseteq K_\beta^{\rm arch}$, where $K^{\rm arch}_\beta=\{a\in A_\beta : a+\varepsilon\mathbf 1\in K_\beta\ \text{for all}\ \varepsilon>0\}$.

Moreover $K_\beta^{\rm arch}$ is exactly the set of $a$ with $E(a)\ge 0$ for every level-β ghost when $G_\beta(I)\ne\emptyset$, and is all of $A_\beta$ when $G_\beta(I)=\emptyset$. No topology and no finite-dimensionality are used.

In words: **a map transports ghosts from level β to level α exactly when every target cone element pulls back to something the source observer can prove non-negative at level β, up to an arbitrarily small multiple of the unit.** For a reduction between problem classes, being a uniform ghost morphism with level shift h is the same as having a correctness proof on cone generators at level h in the source calculus.

## Results

| # | Statement | Status |
|---|---|---|
| A | Transport criterion (above), with the Archimedean separation lemma that proves it. | proved |
| A1 | The witness clause $f(C)\subseteq C'$ of D5 plays no role in moving ghosts; on unsolvable instances it is vacuous. The whole content of a ghost morphism is the cone condition, i.e. provable soundness. | proved |
| N1 | (Shift lower bound) If a reduction is a uniform ghost morphism with shift h, then $\rho(I)\le h(\rho(R(I)))$ for every instance. Hence if $\rho(I_n)\ge\varphi(n)$ and $\rho(R(I_n))\le\psi(n)$ then $h(\psi(n))\ge\varphi(n)$. | proved |
| N2 | (Degree barrier) If evaluations separate observables, the pullback is forced to be $a'\mapsto a'\circ f$. In support-filtered frames on $\{0,1\}^V$ (Sherali–Adams, sum of squares), $h(1)\ge\max_{v'}\deg f_{v'}$, and every output bit of the candidate map is a junta on at most $h(1)\,2^{h(1)-1}$ input bits. An output bit equal to the parity of N input bits forces $h(1)\ge N$. | proved (junta bound by the Nisan–Szegedy influence argument, reproved) |
| N3 | (Same solution set, no transport) For an unsatisfiable 3-XOR system Φ with sum-of-squares rank $\rho(\Phi)$, the identity map from Φ to its Gauss–Jordan form (same variables, same empty solution set) is a ghost morphism only with $h(0)\ge\rho(\Phi)$. For random 3-XOR this forces $h(0)=\Omega(n)$. | proved; the Ω(n) clause modulo the linear degree lower bound of Grigoriev (2001) and Schoenebeck (2008), not reopened here |
| N4 | (Complexity imposes nothing) Every decidable class has a computable (polynomial-time if the class is in P) many-one reduction to a two-instance class of rank ≤ 0. On any class where ρ is unbounded, no reduction into a class of bounded rank is a uniform ghost morphism, whatever its complexity. | proved |
| N5 | (T4 corrected) If a target frame has ghosts at every level on every image instance, then no reduction into it yields refutations, whether or not it is a ghost morphism. T4 should be restated: a reduction transports rank exactly when its correctness is provable at bounded level (Theorem A); the Σ¹₁ compiler fails because its image is all-phantom in every local frame. | proved |
| N6 | (Truth-table reductions) A non-adaptive conjunctive reduction ("I solvable iff every query solvable") with candidate maps is a family of ghost morphisms, one per query, and $\rho(I)\le h(\min_j\rho(R_j I))$. A disjunctive one is a ghost morphism into the coproduct frame, whose rank is the maximum, so $\rho(I)\le h(\max_j\rho(R_j I))$. Adaptive Turing reductions have no candidate map, and N4 shows nothing can be said about them. | proved |

## Relation to the ghost hierarchy

* **Repairs D5.** The cone condition should read $\varphi(K'_\alpha)\subseteq K^{\rm arch}_{h(\alpha)}$, which is necessary and sufficient. The map on candidates is needed only for statements about realization (see RealizationRankIsNotFunctorial), never for obstruction rank.
* **Repairs T4.** "Computable reductions do not transport rank" is true but misplaced. The exact statement is Theorem A plus N4–N5: computability is irrelevant, and what matters is whether correctness is provable at bounded level.
* **Confirms T5 and sharpens it to an equivalence.**
* **Reduces to known theory.** Theorem A is the separation theorem for order-unit spaces (Kadison duality) applied level by level. GhostFramesFoundations, Theorem 5, already identifies ghost transfers with morphisms of state spaces in the finite-dimensional Archimedean case. Theorem A removes those hypotheses and reads the result as a statement about reductions. In proof complexity, "a reduction transports lower bounds iff its correctness has low-degree proofs" is the working principle behind every reduction-based lower bound (Tulsiani; Atserias–Ochremiak). The framework adds the general form and the converse, not the principle.

## Prior art

* R. V. Kadison, order-unit spaces and their state spaces; E. M. Alfsen, *Compact convex sets and boundary integrals*. Riesz–Kantorovich extension and Hahn–Banach with a sublinear functional.
* N. Nisan and M. Szegedy, *On the degree of Boolean functions as real polynomials* (1994): a degree-t Boolean function depends on at most $t2^{t-1}$ variables. The proof is reproduced in Proof.md.
* D. Grigoriev (2001) and G. Schoenebeck (2008): linear sum-of-squares degree lower bounds for random 3-XOR. These are the same inputs T3 of the draft uses.
* A. Atserias and J. Ochremiak, *Proof complexity meets algebra* (arXiv 1711.07320), §4: transport of PC, SA, SoS and LS refutations along pp-interpretations. See the companion package LocalReductionsAreGhostMorphisms.

## Open questions

1. Is there a natural class of reductions that is closed under composition, contains all local reductions, and is characterised by a *bounded* level shift in every calculus frame at once? Theorem A says such a class is cut out by calculus-independent provability of correctness, and N3 suggests it is just the local reductions.
2. Without (OU), Theorem A needs a topology. Which frames in use (non-compact moment problems, PDE frames) violate (OU), and does transport then depend on the topology chosen?

## Credits

Definitions from the ghost hierarchy draft and the corrected foundations package GhostFramesFoundations. Theorem A, A1 and N1–N6 are stated and proved here. Standard results are credited above.

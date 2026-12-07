# Transfer rigidity: degrees onto connected sums of aspherical manifolds

Status: written proofs, self-checked, not refereed. The standard tubing lemma (Lemma 1, direction ⇐) is quoted, not reproved.

Throughout, n ≥ 3. A and B are closed oriented aspherical n-manifolds, and X, X_A, X_B are closed oriented n-manifolds. D_surj(X, A) is the set of degrees of maps X → A that are surjective on π₁, together with 0.

## Lemma 1 (single-ball maps are exactly the π₁-surjective ones)

For a map f: X → A of degree m ≠ 0, the following are equivalent:
1. f is homotopic to a map with f⁻¹(D) = U for a ball D ⊂ A and a single ball U ⊂ X, with f: (U, ∂U) → (D, ∂D) of degree m;
2. f is surjective on π₁.

Proof.
- (2 ⇒ 1) is the standard tubing argument. Make f⁻¹(D) a disjoint union of balls, each mapped homeomorphically. Join them by tubes along arcs whose image loops are null-homotopic, which is possible by π₁-surjectivity. Push the tubes into D. A union of balls joined by tubes along a tree is a ball.
- (1 ⇒ 2). The image H of π₁ has finite index k, since m ≠ 0. Suppose k > 1. Lift f to f̂: X → Â, where p: Â → A is the k-sheeted cover belonging to H. Then p⁻¹(D) is k disjoint balls, and f̂(U) is connected, so it lies in one of them. Every other ball has empty preimage under f̂, so deg f̂ = 0. But deg f = k·deg f̂ = m ≠ 0, a contradiction. ∎

Aspherical targets are needed only through the cover; Lemma 1 holds for any closed target with that lifting property.

## Lemma 2 (sandwich)

  D_surj(X_A, A) ∩ D_surj(X_B, B) ⊆ D(X_A # X_B, A # B) ⊆ [D(X_A, A) + D(X_B, A)] ∩ [D(X_A, B) + D(X_B, B)].

Proof.
- Left inclusion. For m in both sets, Lemma 1 gives single-ball maps f_A, f_B of degree m. Remove the preimage balls and the target balls. The boundary maps S^{n−1} → S^{n−1} both have degree m, so they are homotopic. Glue in a collar. The result is a map X_A # X_B → A # B of degree m.
- Right inclusion. The pinch maps A # B → A and A # B → B have degree 1, so D(M, A # B) ⊆ D(M, A) ∩ D(M, B). A map X_A # X_B → A is null on the neck sphere, since π_{n−1}(A) = 0 for an aspherical A and n − 1 ≥ 2. So it factors through X_A ∨ X_B, and its degree is the sum of the degrees on the two summands. ∎

## Proposition 3 (split maps)

Call f: X_A # X_B → A # B *split* if f⁻¹(neck) = neck, with X_A∖ball mapped into A∖ball and X_B∖ball into B∖ball. Then the degrees of split maps are exactly D_surj(X_A, A) ∩ D_surj(X_B, B).

Proof. Coning off the neck on each side turns a split map of degree m into single-ball maps X_A → A and X_B → B of degree m, which are π₁-surjective by Lemma 1. The converse is the left inclusion of Lemma 2. ∎

**Example (rigidity of T³ # T³ recovered).** A split self-map of T³ # T³ is π₁-surjective on each torus factor. A surjective endomorphism of Z³ is an isomorphism, so the degree is ±1. This is the mechanism behind Wang's theorem that D(T³ # T³) is finite. A degree-k self-map of T³ has image of index |k| in π₁, and Lemma 1 shows exactly why it cannot be glued.

## Why this escapes the earlier obstructions

D(X, A) is closed under multiplication by D(A, A). D_surj(X, A) is not: composing with a self-map of A of degree k, |k| > 1, destroys π₁-surjectivity. So D_surj ∩ D_surj is not forced to be closed under any multiplication. This is the first mechanism here with no built-in multiplicative closure. Infinite primitive degree sets are not excluded by it.

## Torus pieces

Maps X → Tⁿ correspond to n-tuples (a_1, …, a_n) in H¹(X; Z). Such a map is π₁-surjective exactly when the induced map H₁(X)/torsion → Zⁿ is onto, that is, when the a_i span a saturated rank-n sublattice. Its degree is ⟨a_1 ∪ … ∪ a_n, [X]⟩. So

  D_surj(X, Tⁿ) = V(μ_X) ∪ {0},

where V(μ) is the set of values of the alternating n-form μ = μ_X on saturated n-tuples. In dimension 3, every alternating trilinear form on Z^r is the cup form of some closed 3-manifold (Sullivan).

So split degree sets onto Tⁿ # Tⁿ are intersections V(μ) ∩ V(μ′) of value sets of integral alternating forms on saturated tuples. Scaling a tuple is not allowed, so these value sets need not be cones.

## Correction to the earlier framing

Lemma AP of [Notes.md](Notes.md), §4, rules out sets that are not AP-rich, such as {0} ∪ {primes}. It does not rule out primitive sets. An AP-rich set can be primitive: a union of progressions c_i + L_iZ with unbounded moduli need not be invariant under any single multiplication. So the question "does an infinite primitive degree set exist?" stays open through both the connected-sum route and the transfer route.

## Open steps

1. Find closed manifolds X, X′ and aspherical A, B with D_surj(X, A) ∩ D_surj(X′, B) infinite and primitive. Candidates are value sets V(μ) ∩ V(μ′) of alternating forms; Nil and Sol pieces give quadratic-type value sets.
2. Show that non-split maps add nothing for such a pair, so that the left inclusion of Lemma 2 is an equality. In dimension 3, Kneser-type splitting along spheres is the expected tool.

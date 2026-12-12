# Proofs

Status: PROVED (unaudited) for Results A–E. Results F and G are OPEN.

Notation. V is a 5-dimensional K-vector space and P⁴ = P(V). Gr(2,V) ⊂ P(∧²V) = P⁹ is the Plücker embedding. A point P ∈ Gr(2,V) is a 2-plane in V, or a line ℓ = P(P) ⊂ P⁴. S is the tautological rank-2 subbundle, with det S* = O(1). Take U ⊂ ∧²V of dimension 5 such that C = Gr(2,V) ∩ P(U) is a smooth curve. The section is then proper, and C is an elliptic normal quintic: degree 5, arithmetic genus 1, spanning P(U).

## Result A

**Theorem A.** Let T ⊂ V be a K-rational 3-dimensional subspace such that every line of C meets the plane Π = P(T), that is, P ∩ T ≠ 0 for all P ∈ C. Then C carries K-rational line bundles of degrees 5 and d for some d with 1 ≤ d ≤ 4. Hence the index of C is 1 and C(K) ≠ ∅.

*Proof.* Consider the composite S → V ⊗ O_C → (V/T) ⊗ O_C. Its kernel L = S ∩ (T ⊗ O_C) is a saturated subsheaf of S, since the quotient S/L injects into a locally free sheaf. By hypothesis L ≠ 0 at every point, so L is a line subbundle of S, and S/L ⊂ (V/T) ⊗ O_C is a line subbundle. Everything is defined over K because T is. Put d = deg L*. The three K-rational line bundles det S* (degree 5), L* (degree d) and (S/L)* (degree 5 − d) live on C.

- **d ≥ 0, with equality only if all lines of C pass through one point.** L ⊂ T ⊗ O_C gives T* ⊗ O_C → L*, which is generically surjective, so L* has a nonzero section and d ≥ 0. If d = 0, then L* ≅ O_C is a quotient of the trivial bundle T* ⊗ O_C, so L is a constant line T₀ ⊂ T. Then every line of C passes through the point P(T₀). The lines through a fixed point form a linear P³ ⊂ P⁹, so C ⊂ P³. This contradicts the fact that C spans P(U) ≅ P⁴.
- **d ≤ 5, with equality only if all lines of C lie in one hyperplane.** S/L ⊂ (V/T) ⊗ O_C with V/T of dimension 2, so deg(S/L) = d − 5 ≤ 0. If d = 5, a degree-0 line subbundle of a trivial bundle on a projective curve is constant. Then P + T is a fixed hyperplane H for all P ∈ C, so C ⊂ Gr(2,H), which is the Klein quadric in a P⁵ ⊂ P⁹. Since C spans P(U), we get P(U) ⊂ P⁵. Then Gr(2,V) ∩ P(U) contains Gr(2,H) ∩ P(U), a quadric of dimension 3. This contradicts the fact that C = Gr(2,V) ∩ P(U) is a curve.

So 1 ≤ d ≤ 4 and gcd(5, d) = 1. Take a, b with 5a + db = 1. The K-rational line bundle M = O(1)^a ⊗ (L*)^b has degree 1. Every line bundle on the integral K-curve C is O(D) for a K-rational divisor D. By Riemann–Roch on a genus-one curve, h⁰(M) = 1, so M = O(p) for an effective K-rational divisor p of degree 1, which is a K-point. ∎

**The general value of d.** Let Π_1, …, Π_5 be general planes and Π = Π_j. The map C → P(V/T) ≅ P¹ sends P ↦ (P + T)/T. The fibre over a hyperplane H ⊃ T consists of the lines of C contained in H. Inside H ≅ P³, such a line meets Π_j ⊂ H automatically and must meet the four lines Π_i ∩ H for i ≠ j. Four general lines in P³ have exactly two common transversals (σ₁⁴ = 2 on Gr(2,4)). So deg(S/L)* = 2 and d = 3. The plane curve f_j(C) ⊂ Π_j is a plane cubic, the classical cubic on the elliptic quintic scroll. The fibres of C → P¹ over K-points of P¹ are K-rational divisors of degree 2. Together with the hyperplane class of degree 5, they already give index 1.

## Result B (duality)

Let Ω = U^⊥ ⊂ ∧²V*, and suppose C′ = Gr(2,V*) ∩ P(Ω) is also a smooth curve.

A point ω ∈ C′(K) is a decomposable form α ∧ β with α, β ∈ V*. Let T = ker α ∩ ker β, a K-rational subspace of dimension 3. For P ∈ C we have ω(P) = 0, since ω ∈ U^⊥. Now (α ∧ β)|_P = 0 iff (α, β): P → K² is not injective, iff P ∩ T ≠ 0. So every line of C meets P(T), and Theorem A gives C(K) ≠ ∅.

Conversely, a point P ∈ C(K) gives the 3-dimensional subspace ann(P) ⊂ V*. For ω = α ∧ β ∈ C′ we have P ∩ ker α ∩ ker β ≠ 0. Since 2 + 3 = 5, this is equivalent to ann(P) ∩ ⟨α, β⟩ ≠ 0. So every 2-plane of C′ meets ann(P), and Theorem A applied to (V*, Ω) gives C′(K) ≠ ∅. ∎

**Remark.** Shinder–Zhang (arXiv 1907.01335), using Kuznetsov's homological projective duality for Gr(2,5), identify the dual section of a genus-one quintic X with Jac₂(X), which has class 2[X] in H¹(K, Jac X). Since the period of X divides 5, 2[X] = 0 iff [X] = 0. This gives B, and the special case of A where Π comes from a point of the dual curve, by a different route. Our proof uses only Riemann–Roch and needs no HPD.

## Result C (the general stratum is controlled by rank)

Let A be a five-row instance and X its solution set in Gr(2,5). By §1 of the parent package, X is the locally closed set of lines ℓ meeting Λ_j at a point outside Δ_j, over the columns j with a nonzero prescribed entry. Suppose X is in the general stratum: the columns with |J_j| = 3 give five planes Λ_j whose decomposable forms span Ω, and C = closure(X) = Gr ∩ P(Ω^⊥) is smooth. Then X = C ∖ T, where T is the finite set of points of C excluded by the Δ_j and by the open conditions of the other columns. T is computable.

The algorithm:
1. By Theorem A applied with Π = Λ_1, C(K) ≠ ∅. Search for a K-point O; the search terminates.
2. Put E = (C, O). Compute E(K)_tors (reduction modulo two good primes bounds it; Alpöge 32 bounds it uniformly). Compute T ∩ C(K), which is finite.
3. If some torsion point lies outside T, answer yes. Otherwise, X(K) ≠ ∅ iff E(K) is infinite, iff rank E(K) > 0. In that case E(K) is infinite and T is finite. Conversely, if the rank is 0, then E(K) = E(K)_tors ⊆ T.

So the general stratum of ROWS₅(K) ≤_T RANK₊(K) = {E/K : rank E(K) > 0}, with one oracle query. Neither step asks whether a genus-one curve without a known point has a K-point. In the reduction of the parent package (Result 7), that question was the source of GO(K). ∎

## Result D (over ℂ(t))

The argument of C runs over K = ℂ(t), with coefficients in ℚ̄(t) for computability. If E is constant, E(K) ⊇ E(ℂ) is infinite and the answer is yes. Otherwise E(K) is finitely generated (Lang–Néron). Its rank is ρ(𝓔) − 2 − Σ_v (m_v − 1) by Shioda–Tate, where 𝓔 → P¹ is the Kodaira–Néron model and the fibre data m_v are computable by Tate's algorithm. So the general stratum over ℂ(t) is ≤_T the Picard-number problem. This matches the Picard-number layer of Top-20 item 17. ∎

## Result E (density)

For Ω ⊂ ∧²V* general of dimension 5, Bertini makes C′ = P(Ω) ∩ Gr(2,V*) a smooth elliptic quintic spanning P(Ω). It therefore contains five points spanning P(Ω), so a general Ω is spanned by decomposable forms. By §6 of the parent package, five general decomposable forms can be put in the cyclic coordinate shape of a five-row matrix with |J_j| = 3. Bertini also makes C smooth for general U = Ω^⊥. So the general stratum is a nonempty Zariski-open set in the space of five-row configurations. ∎

## Why F and G stay open

- **F.** Linear sections L ∩ Gr(2,5) with dim L = 3 can contain genus-one quartics, which are complete intersections of two quadrics in P³. Theorem A then gives only degrees 4, d and 4 − d. When d = 2 the index can be 2. Higher-dimensional solution components that are birational to D × Pᵏ with D of genus one carry no a priori degree-5 class. We have not shown that either case occurs for coordinate instances, nor that it cannot.
- **G.** Realising a given E needs a Pfaffian presentation E = Gr ∩ P(U) over K (Buchsbaum–Eisenbud, over K) whose dual curve has five K-points spanning P(U^⊥). The dual is Jac₂(E) ≅ E, so these must be five points of E(K) in general linear position. If E(K) is finite, that is only possible when |E(K)_tors| ≥ 5. Even then, the excluded set T must contain every torsion point. We did not complete this.

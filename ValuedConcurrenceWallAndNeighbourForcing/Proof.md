# Valued concurrence wall and neighbour forcing — proofs

Status: informal, not independently audited. (K, v) is a valued field with valuation ring O, maximal ideal 𝔪 and residue field k. "Nontrivial" means O ≠ K; then K and 𝔪 are infinite (the powers of any x ∈ 𝔪 ∖ 0 are distinct).

## 0. Definitions and inputs

**Reduction.** Every x̂ ∈ K³ ∖ 0 has a *primitive* multiple: divide by a coordinate of least valuation. A primitive vector lies in O³ ∖ 𝔪O³. The class of its image in k³ is red(x) ∈ P²(k), and it does not depend on the multiple chosen. The same applies to lines (dual vectors). Points or lines x, y are **neighbours**, x ∼ y, if red x = red y.

For primitive x̂, ŷ: x ∼ y ⟺ x̂ × ŷ ∈ 𝔪³.

The standard duality P² ↔ P²* is the identity on coordinates, so it maps primitive vectors to primitive vectors and commutes with red. **The neighbour relation is self-dual.**

**Neighbour schemes.** A neighbour scheme is a line-scheme (𝒫, ℒ, I) with two sets N⁺, N⁻ of unordered pairs of points, or pairs of lines. A faithful realisation over (K, v) is a faithful realisation of the line-scheme in P²(K) in which pairs in N⁺ are neighbours and pairs in N⁻ are not. Point-degree counts lines only.

**Th_∃⁰(K, O)** is the set of parameter-free existential sentences true in (K, O), in the language of rings with a unary predicate O. Atoms and negated atoms are allowed: f = 0, f ≠ 0, O(f) and ¬O(f). Anscombe–Fehm's one-sorted language {+, −, ·, ⁻¹, 0, 1, O} has the same existential theory up to a polynomial translation, since ⁻¹ is eliminated existentially.

**Inputs and re-check.** These are as in OrientedConcurrenceWallsAtZeroAndThree §0. The completeness proofs of BoundedDegreeConcurrenceUniversality ("BDCU") and DesarguesForcingAndTheConcurrenceWallAtThree ("DF") are sequential and generic. So at each step the new element may be restricted to any Zariski-dense subset of its parameter space. Here we use:
- O^m × K^{m′}, a product of infinite sets;
- the set GL₃(O) ⊇ I + M₃(𝔪), which contains a translate of 𝔪⁹ and is therefore Zariski dense in M₃(K).

## 1. Frame values read the valuation

**Lemma 1.** Let A, B, U, V be distinct points on a line λ, with A, B, U pairwise non-neighbours, and let s = fv(A,B,U;V) (A ↦ 0, B ↦ ∞, U ↦ 1). Then:
- V ≁ B ⟺ s ∈ O;
- V ∼ A ⟺ s ∈ 𝔪.

*Proof.*
1. Take primitive representatives a, b, u, v. Then ā and b̄ are linearly independent in k³.
2. **Claim:** if αa + βb ∈ O³, then α, β ∈ O. Otherwise let c ∈ {1/α, 1/β} have the larger valuation, so that (cα, cβ) ∈ O² is primitive and v(c) > 0. Then cαa + cβb ∈ 𝔪O³, so cα·ā + cβ·b̄ = 0 in k³ with (cα, cβ) ≠ 0 mod 𝔪, which contradicts independence.
3. So u = αa + βb with α, β ∈ O. Since ū is not proportional to ā or b̄, both ᾱ and β̄ are nonzero, so α and β are units.
4. Every point of λ is represented by x·αa + y·βb, with frame value s = y/x. Indeed, (x, y) = (1, 0), (0, 1) and (1, 1) give A, B and U, and the frame map is projective in (x : y).
5. Write v = x·αa + y·βb. By the Claim, x, y ∈ O. Since v ∉ 𝔪O³, min(v(x), v(y)) = 0. Then v̄ = x̄ᾱā + ȳβ̄b̄.
6. So V ∼ B ⟺ x̄ = 0 ⟺ x ∈ 𝔪 (with y a unit) ⟺ s ∉ O. And V ∼ A ⟺ ȳ = 0 ⟺ s ∈ 𝔪. ∎

**Lemma 1′ (reduction of meets).** If lines ℓ, ℓ′ have distinct reductions, then red(ℓ ∩ ℓ′) = red ℓ ∩ red ℓ′.

*Proof.* The cross product of primitive vectors with independent reductions has nonzero reduction, equal to the cross product of the reductions. ∎

## 2. Normal form

**Lemma 2.** From an existential sentence θ of (K, O) one computes in polynomial time a finite F ⊂ ℤ[x̄, ȳ, w̄] such that, uniformly for nontrivially valued (K, v):

  (K, O) ⊨ θ ⟺ ∃ ξ, η, ω: F(ξ, η, ω) = 0, every η_j ∈ O, and every ω_k ∉ O.

Here the η-variables are the arguments of O-atoms and the ω-variables those of ¬O-atoms.

*Proof.*
1. Use the negation normal form and 0/1 selectors as in OrientedConcurrenceWallsAtZeroAndThree, Lemma 3, adding one fresh variable c with ¬O(c). This is satisfiable because v is nontrivial. For a selector b ∈ {0, 1}:
   - b = 1 → O(f) becomes O(b·f);
   - b = 1 → ¬O(f) becomes ¬O(b·f + (1 − b)·c);
   - b = 1 → f = 0 becomes b·f = 0;
   - b = 1 → f ≠ 0 becomes (b·f + 1 − b)·z = 1.
   Conjunction and disjunction are handled with selectors, as there.
2. Finally, replace each O(f) by O(η) together with η − f = 0, and each ¬O(f) by ¬O(ω) together with ω − f = 0. ∎

## 3. Point-degree 3

**Program Φ″_F.** Use BDCU's program in which:
- every polynomial variable z (an x, an η or an ω) is encoded as a_z − b_z, except the ω's;
- each ω_k is itself a primitive port variable.

Soundness (BDCU Lemma 2.1) is unchanged.

*Completeness.* Given a solution (ξ, η, ω), fix ω and set b_z = a_z − ζ_z, where ζ is the solution value. For z = η_j, choose a_z ∈ O generic. Then b_z = a_z − η_j ∈ O as well. For the remaining variables, choose a_z ∈ K and τ ∈ K generic.

No program variable is identically 0 or 1:
- monomials containing an a or a b are nonconstant;
- pure-ω monomials μ have v(μ) < 0, so μ ≠ 0, 1;
- likewise −μ ≠ 0, 1; 1 − μ has v < 0; and μ/(μ − 1) has valuation 0 but is ≠ 1 and ≠ 0;
- running sums are nonconstant in τ.

The parameter set (O^{#η} × K^{rest}) is Zariski dense, so a generic choice works.

**The scheme T^val_F (primal).** Build DF's T_F from Φ″_F: every declared line has exactly 3 points, and points lie on ≤ 8 lines. For each primitive z ∈ {a_η, b_η} (η ranging over O-variables) and each ω_k, fix one port (A, B, U, V) of value z on a wire of its copy path. Add the decorations:
- N⁻ on {A,B}, {A,U}, {B,U} in every case;
- N⁻ on {V,B} for the a_η and b_η ports;
- N⁺ on {V,B} for the ω ports.

*Soundness.* Forgetting decorations gives a realisation of T_F, so DF Lemma 2.1 gives a zero (ξ, η, ω) with η = a_η − b_η, as port values. By Lemma 1, a_η, b_η ∈ O, so η ∈ O. Also ω_k ∉ O. Then Lemma 2 gives θ.

*Completeness.*
1. Run DF's sequential construction. At the node step of each designated wire, choose γ ∈ GL₃(O), generic. The standard model has points (1,0,0), (0,1,0), (1,1,0) and (1,z,0), which reduce to three distinct points of the line z = 0 over k. Since γ ∈ GL₃(O) commutes with reduction, A, B, U stay pairwise non-neighbours.
2. By Lemma 1, the V-decoration holds automatically: z ∈ O for the η-ports, z ∉ O for the ω-ports.
3. All other conditions hold by DF Lemma 2.2. ∎

**Dual form.** Dualise. By self-duality of the neighbour relation, the decorations become N^± on pairs of the lines A*, B*, U*, V*. Every point then lies on exactly 3 lines, and lines have ≤ 8 points.

*Variant with decorations on points only.*
1. For each designated pencil, add a transversal line λ and points Q_X = λ ∩ X* (degree 2), and put the decorations on the Q's.
2. Soundness: exactly as in the oriented package. λ misses the concurrence point c, so fv(Q) equals the pencil value, and Lemma 1 applies on λ.
3. Completeness: the reductions of A*, B*, U* are three distinct lines through red c. Choose λ with red λ ∌ red c; such λ form a valuation-open, hence Zariski-dense, set of lines. Then by Lemma 1′, red Q_X = red λ ∩ red X* for X = A, B, U, and these are pairwise distinct.

**Theorem 1.** For every nontrivially valued field (K, v), neighbour realisability with every point on ≤ 3 lines (and, equivalently, the primal class) is polynomial-time many-one equivalent to Th_∃⁰(K, O), by reductions that do not depend on (K, v).

*Proof.*
- *Lower bound:* Lemma 2 and the constructions above.
- *Upper bound:* a realisation is an existential (K, O)-sentence. Normalisation: ∃λ with λx̂ ∈ O³ and some coordinate a unit, where "u is a unit" is u·u′ = 1 ∧ O(u) ∧ O(u′). Then "z ∈ 𝔪" is O(z) ∧ (z = 0 ∨ ∃z′ (zz′ = 1 ∧ ¬O(z′))), and "z ∉ 𝔪" is ∃z′ (zz′ = 1 ∧ O(z′)). Neighbour and non-neighbour conditions are conditions on x̂ × ŷ. ∎

## 4. Point-degree ≤ 2: dense invariance

**Theorem 2.** Let (K, v) ⊆ (L, w) be valued fields with w|_K = v and K dense in L. Then a neighbour scheme of point-degree ≤ 2 is realisable over K iff it is realisable over L.

*Proof.*
1. Use the free parametrisation of OrientedConcurrenceWallsAtZeroAndThree, Lemma 2: lines y_ℓ; degree-2 points y_ℓ × y_ℓ′; degree-1 points y_ℓ × μ_p; free points z_p. The realisations over a field M are the images of D_M := {ū ∈ M^N : conditions}.
2. The conditions are:
   - polynomial inequations g(ū) ≠ 0, which are open in the valuation topology;
   - neighbour and non-neighbour conditions on vectors x̂(ū) that depend polynomially on ū.
   Since red : P²(M) → P²(Mw) is locally constant on M³ ∖ 0, each such set is open in M^N, within the open set where the vectors are nonzero.
3. The conditions are the same over K and over L. A K-vector primitive over O_v is primitive over O_w, and x̂ × ŷ ∈ 𝔪_v³ ⟺ x̂ × ŷ ∈ 𝔪_w³ for K-vectors. So D_K = D_L ∩ K^N.
4. If D_L ≠ ∅, it is a nonempty open set, so it contains a point of K^N by density. Conversely D_K ⊆ D_L. ∎

## 5. Corollaries

1. **(ℚ, v_p).** ℚ is dense in ℚ_p. By Theorem 2, Real^val_{Δ≤2}(ℚ, v_p) = Real^val_{Δ≤2}(ℚ_p). By Lemma 2 of the oriented package, realisability there is one existential sentence of (ℚ_p, O). Th(ℚ_p) is decidable by Ax–Kochen and Ershov (as recounted in Anscombe–Fehm's introduction, opened), so Δ ≤ 2 is decidable.
   At Δ = 3, Theorem 1 gives Th_∃⁰(ℚ, O_p). This contains Th_∃⁰(ℚ), which is Σ⁰₁-complete by Bhargava–Burungale. It is c.e., since O_p is decidable on ℚ. So it is Σ⁰₁-complete.
2. **(F_q(t), v_t) and F_q((t)).** F_q(t) is dense in F_q((t)). Th_∃(F_q((t)), O) is decidable (Anscombe–Fehm, Cor. 7.5, in the language {+, −, ·, ⁻¹, 0, 1, O}, opened). So Δ ≤ 2 over F_q(t) is decidable, and over F_q((t)) every degree is decidable by Theorem 1.
3. **Equicharacteristic henselian fields.** By Anscombe–Fehm, Cor. 1.2 and 7.4 (opened), for equicharacteristic henselian nontrivially valued (K, v), Th_∃(K, v) is determined by Th_∃ of the residue field, and is decidable iff that is. By Theorem 1, the same holds for point-degree-3 neighbour realisability.
   We use that their "existential theory" coincides with ours up to polynomial translation. Their Th_∃ is with parameters from no field (L_vf without constants), as in Cor. 7.4.

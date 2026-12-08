# Selmer's cubic, capitulation in cyclic cubic fields and the third-point cover: proofs

**Status: written proof, not independently audited.**

C: 3x³ + 4y³ + 5z³ = 0, E = Jac(C): X³ + Y³ = 60Z³, c = [C] ∈ Ш(E/ℚ)[3], c ≠ 0. Used as cited (Selmer; Cassels): C is everywhere locally soluble, C(ℚ) = ∅, E(ℚ) = {O}. The earlier package *SelmersCubicOverCyclicCubicFields* shows that every cubic point of C is cut out by a rational line. It also shows that C has a point over a cyclic cubic field iff the K3 double plane X: s² = −3D(u³/3, v³/4, w³/5) has a rational point with s ≠ 0. Here h is the hyperplane class of C, and for P₁, P₂ ∈ C the third point of the line P₁P₂ is P₃, with P₁ + P₂ + P₃ ~ h.

## 1. The third-point model

**Proposition 1.** Let τ(P₁, P₂) = (P₂, P₃) on C × C. Then τ is a birational automorphism of order 3 defined over ℚ, and X is birational over ℚ to (C × C)/⟨τ⟩. The map sends (P₁, P₂) to the line P₁P₂ together with the cyclic orientation (P₁, P₂, P₃). The fixed points of τ are the 9 pairs (P, P) with P a flex. They lie over the 9 cusps of the dual sextic, which is the branch curve.

*Proof.* A point of X off the branch curve is a line ℓ together with a square root of disc(ℓ ∩ C). Equivalently, it is one of the two cyclic orderings of the three points of ℓ ∩ C, since the square root of the discriminant is the product of differences taken in a cyclic order. An ordered pair (P₁, P₂) determines ℓ and an ordering, and the three pairs in one τ-orbit give the same cyclic ordering. Both constructions are defined over ℚ. τ(P₁, P₂) = (P₁, P₂) forces P₁ = P₂ = P₃, i.e. P is a flex. ∎

A ℚ-point of X off the branch curve is a Galois-stable τ-orbit. C(ℚ) = ∅ rules out fixed orbits, so Galois permutes the orbit cyclically through a cyclic cubic field K, and the first coordinate gives P ∈ C(K). This agrees with the earlier criterion.

## 2. The E[3]-cover over the corresponding surface for E

Let A = {(a, b, c) ∈ E³ : a + b + c = 0}, let ρ be the cyclic shift, and let Y = A/⟨ρ⟩. Define

Ψ: C × C → A, (P₁, P₂) ↦ ([P₁ − P₂], [P₂ − P₃], [P₃ − P₁]).

**Proposition 2.** Ψ is defined over ℚ, satisfies Ψ ∘ τ = ρ ∘ Ψ, and is a Galois cover whose group is E[3], acting by diagonal translation. Hence X → Y is a cover of degree 9, Galois with group E[3] over ℚ̄.

*Proof.* Ψ(P₁′, P₂′) = Ψ(P₁, P₂) iff P_i′ = P_i + t for one t ∈ E. Then P₃′ = P₃ + t, and the relation P₁′ + P₂′ + P₃′ ~ h forces 3t = 0. Translation by E[3] commutes with τ. ∎

**Proposition 3 (points of Y).** Points of Y(ℚ) off the branch locus correspond to pairs (K, R): K a cyclic cubic field with generator σ, R ∈ E(K) with R + σR + σ²R = 0, and (K, R) ~ (K, σR). The fibre of X → Y over (K, R) has a ℚ-point iff c = −∂_K(R), where ∂_K(R) is the inflation of the class of the cocycle σ ↦ R in H¹(Gal(K/ℚ), E(K)).

*Proof.* A Galois-stable ρ-orbit not fixed pointwise is {x, ρx, ρ²x} with g(x) = ρ^{χ(g)}x for a cyclic cubic character χ. Writing x = (R, σR, σ²R) gives the description. If P ∈ C(K) lies over it, then σP − P = −R in E(K), and the class of g ↦ gP − P is c. Conversely, if c = −∂_K(R), then res_K c = 0 gives a point P ∈ C(K). Adjusting P by an element of E(K) we may assume σP − P = −R. Then (P, σP) lies over x. ∎

## 3. The capitulation group

Let G = Gal(K/ℚ) and Cap_K = ker(H¹(ℚ, E) → H¹(K, E)) = H¹(G, E(K)) (inflation–restriction).

**Proposition 4.** E(K)[3] = 0, E(K)/E(K)_tors ≅ ℤ[ζ₃]^r with 2r = rank E(K), and Cap_K ≅ 𝔽₃^r, spanned by the ∂_K(R_i) for a ℤ[ζ₃]-basis R_i. So C(K) ≠ ∅ iff c ∈ ∂_K(E(K)^{N=0}). In particular r ≥ 1, which is the earlier rank ≥ 2 condition.

*Proof.* A nonzero G-stable finite 3-group has nonzero fixed points, which would lie in E(ℚ)[3] = 0. The norm sends E(K) into E(ℚ), which is finite, so 1 + σ + σ² kills E(K)/tors. That makes it a torsion-free module over ℤ[G]/(N) ≅ ℤ[ζ₃], a PID, hence free. The torsion has order prime to 3, so its H¹ vanishes, and H¹(G, ℤ[ζ₃]) = ℤ[ζ₃]/(1 − ζ₃) = 𝔽₃. ∎

**Proposition 5 (local conditions).** ∂_K(R) ∈ Ш(E/ℚ) iff its restriction vanishes in H¹(G_w, E(K_w)) at every prime p that ramifies in K and at 2, 3, 5 when they do not split. At good inert primes there is no condition. At a ramified prime p ≡ 1 (mod 3) of good reduction, H¹(G_w, E(K_w)) has order |Ẽ(𝔽_p)/3Ẽ(𝔽_p)| ≥ 3.

*Proof.* Inflation H¹(G_w, E(K_w)) → H¹(ℚ_p, E) is injective. For an unramified extension and good reduction, H¹ vanishes (Lang; used as cited). In the tame, totally ramified case the formal group is cohomologically trivial, and G acts trivially on Ẽ(𝔽_p), with the norm acting as multiplication by 3. So Ĥ⁰ = Ẽ(𝔽_p)/3, and the Herbrand quotient of the compact group E(K_w) is 1. The subgroup {O, (1 : −ω : 0), (1 : −ω² : 0)} is 𝔽_p-rational when p ≡ 1 (mod 3). ∎

So Cap_K ∩ Ш(E/ℚ) has dimension at least r − Σ_p dim H¹(G_w, E(K_w)), and every ramified prime p ∤ 30 costs at least one condition.

**Proposition 6 (Cassels–Tate form; conditional on Ш(E/K)[3^∞] finite).** Cap_K ∩ Ш(E/ℚ)[3^∞] is the annihilator of cor_{K/ℚ}(Ш(E/K)[3^∞]) under the Cassels–Tate pairing on Ш(E/ℚ)[3^∞]. So C(K) ≠ ∅ iff ⟨c, cor d⟩ = 0 for every d ∈ Ш(E/K).

*Proof.* res_K c = 0 iff ⟨res_K c, d⟩_K = 0 for all d, because the pairing is nondegenerate on finite Ш. By the projection formula ⟨res x, d⟩_K = ⟨x, cor d⟩_ℚ (standard functoriality of the pairing; used as cited). ∎

## 4. Genus-one curves on X (route notes)

- For P ∈ C, the pencil of lines through P is a line in the dual plane, tangent to the dual sextic at T_P. Its preimage in X has genus 1. It is defined over ℚ only if P ∈ C(ℚ) = ∅.
- Pencils through a cusp of the dual sextic (a flex tangent) have genus-one members. The cusps form Galois orbits defined over ℚ(∛(4/5), ω) and are not rational.
- Over F = ℚ(√−3) the map (P₁, P₂, P₃) ↦ P₁ + [ω]P₂ + [ω²]P₃ modulo [ω] gives a genus-one fibration X_F → ℙ¹. The Galois conjugate is the fibration for the opposite orientation, so neither is defined over ℚ. They are the pull-backs of the two rulings of the quadric base.
- In the chart v = 1, the condition reads 3600u′³ − (180u′³ + 5 − 4w³)² = 3t² with u = 3u′. This forces w ≡ 2 (mod 3) and even valuation of u at the primes ≡ 2 (mod 3). For integer u′ ≤ 16 no solution exists. Hand search is not viable.

## 5. Status

Propositions 1–5 PROVED; Proposition 6 CONDITIONAL on finiteness of Ш(E/K)[3^∞]. Existence of a point of C over a cyclic cubic field: OPEN.

## References

E. S. Selmer, The Diophantine equation ax³ + by³ + cz³ = 0, Acta Math. 85 (1951). J. W. S. Cassels, Arithmetic on curves of genus 1 (I–VIII); Cassels–Tate pairing. S. Lang, Algebraic groups over finite fields (1956). J. S. Milne, Arithmetic Duality Theorems.

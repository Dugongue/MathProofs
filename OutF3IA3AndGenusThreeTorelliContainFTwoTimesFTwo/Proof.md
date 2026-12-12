# Proofs

Status: informal, not independently audited.

## 1. Proposition 1

Let F₃ = F(a, b, c) and L = F(a, b) ≤ F₃. For u, v ∈ L define φ_{u,v} by a ↦ a, b ↦ b, c ↦ u c v.

*Automorphism.* The endomorphism ψ with c ↦ u⁻¹ c v⁻¹ satisfies φ_{u,v}ψ(c) = φ_{u,v}(u⁻¹ c v⁻¹) = u⁻¹ (u c v) v⁻¹ = c, using that φ_{u,v} fixes L pointwise; similarly ψφ_{u,v}(c) = c. So φ_{u,v} ∈ Aut(F₃).

*Composition.* φ_{u,v} ∘ φ_{u′,v′}(c) = φ_{u,v}(u′ c v′) = u′ u c v v′. So (u, v) ↦ φ_{u,v} is an isomorphism from L^{op} × L onto Φ = {φ_{u,v}}, and it is injective because φ_{u,v} = id forces u c v = c in F₃, hence u = v = 1 (reduced words: u, v contain no c). L^{op} ≅ L ≅ F₂, so Φ ≅ F₂ × F₂.

*Injection into Out(F₃).* If φ_{u,v} equals conjugation by w, then w commutes with a and b, so w = 1 (the centraliser of a non-cyclic subgroup of a free group is trivial), and φ_{u,v} = id. Hence Φ ∩ Inn(F₃) = 1 and Φ embeds in Out(F₃).

*Torelli part.* On F₃^{ab} = ℤ³, φ_{u,v} sends c to c + ū + v̄ and fixes a, b. So φ_{u,v} ∈ IA₃ iff ū + v̄ = 0, and this holds when u, v ∈ L′ = [L, L]. L′ is free of infinite rank, so it contains F₂ (for instance ⟨[a, b], [a², b]⟩, a free basis subset of L′ by Nielsen–Schreier), and {φ_{u,v} : u, v ∈ ⟨[a, b], [a², b]⟩} ≅ F₂ × F₂ lies in IA₃. Its image in Out(F₃) lies in IO₃ = ker(Out(F₃) → GL₃(ℤ)) and is still isomorphic to F₂ × F₂. ∎

## 2. Corollary 2

For n ≥ 3 extend φ_{u,v} by x_j ↦ x_j (j ≥ 4). This is injective into Aut(F_n), lands in IA_n when u, v ∈ L′, and meets Inn(F_n) trivially by the same centraliser argument. So F₂ × F₂ ≤ IA_n, IO_n and Out(F_n). Mikhailova's theorem gives a fixed finitely generated subgroup of F₂ × F₂ with undecidable membership, and it transfers to every overgroup along an injective computable homomorphism. For the overgroups IA_n and IO_n we use Magnus's finite generating set of IA_n; elements of the transported subgroup are found as words in it by enumeration, since IA_n has solvable word problem (as a subgroup of Aut(F_n)).

Decidable side: IA₂ = Inn(F₂) ≅ F₂ (Nielsen), and membership in a free group is decidable by Stallings folding; the isomorphism Inn(F₂) → F₂ is computable (read off the conjugator from the images of the generators). IO₂ = 1 because Out(F₂) → GL₂(ℤ) is an isomorphism (Nielsen). ∎

## 3. Proposition 3 (Johnson kernel, genus ≥ 3)

Let g ≥ 3. Choose disjoint non-separating curves c, c′ on S_g that together separate S_g into P ≅ Σ_{1,2} and Q ≅ Σ_{g−2,2} (a bounding pair). In P choose two curves δ, δ′, each bounding a one-holed torus inside P, with i(δ, δ′) ≥ 2. (Take δ = ∂N(α ∪ β) and δ′ = ∂N(α ∪ β′), where α, β and α, β′ are pairs of curves in P meeting once, with δ, δ′ not isotopic; β′ = T_γ(β) for a curve γ separating c from c′ works. Two non-isotopic curves in P that each bound a one-holed torus must intersect, since P has genus 1, so the two tori can be neither disjoint nor nested; separating curves meet an even number of times, so i(δ, δ′) ≥ 2.) In Q choose ε, ε′ the same way; this is possible since Q has genus g − 2 ≥ 1.

Each of δ, δ′, ε, ε′ bounds a one-holed torus in S_g, so it is separating, and the twist about it lies in the Johnson kernel K(S_g) ≤ I(S_g). By Ishida (or Koberda, arXiv 1007.1118), there is N with ⟨T_δ^N, T_{δ′}^N⟩ ≅ F₂ and ⟨T_ε^N, T_{ε′}^N⟩ ≅ F₂. The two groups commute (disjoint supports). Let x ∈ ⟨T_δ^N, T_{δ′}^N⟩ and y ∈ ⟨T_ε^N, T_{ε′}^N⟩ with xy = 1. Cap P by gluing punctured discs to c and c′, giving P̂ ≅ S_{1,0,2} (two punctures). The capping homomorphism Mod(P) → Mod(P̂) kills twists about c and c′, and δ, δ′ remain essential in P̂ and still meet at least twice, so the same N works there too after enlarging it, and capping is injective on ⟨T_δ^N, T_{δ′}^N⟩. Now x = y⁻¹ is supported both in P and in Q, so it is a product T_c^p T_{c′}^q; its capped image is trivial, hence x = 1, and then y = 1. So ⟨T_δ^N, T_{δ′}^N, T_ε^N, T_{ε′}^N⟩ ≅ F₂ × F₂ inside K(S_g). ∎

## 4. Corollary 4

g ≥ 3: by Proposition 3 and Mikhailova, a fixed finitely generated subgroup of K(S_g) ≤ I(S_g) ≤ Mod(S_g) has undecidable membership, for elements given as mapping classes. I(S_g) is finitely generated for g ≥ 3 (Johnson), so the problem is also undecidable for the group I(S_g) with its own generators.

g ≤ 1: I(S_g) = 1. g = 2: by Mess, I(S₂) = K(S₂) is free, with a free basis consisting of one separating twist for each symplectic splitting of H₁(S₂; ℤ). Given h_1, …, h_k, x ∈ I(S₂) as words in Mod(S₂), enumerate words in the basis until each is matched (equality is checked with the word problem of Mod(S₂)), and then decide membership by Stallings folding in the finitely generated free factor spanned by the basis letters used. ∎

## 5. Effect on earlier packages

- SubgroupMembershipIsUndecidableInAutF2AndOutF3 (9a88048): the Out(F_n), n ≥ 3, part is not new. The new content is Aut(F₂), the fixed free subgroup form and free generation (Theorem B there). Free generation is not affected: free subgroups of F₂ × F₂ project injectively to a factor, so Mikhailova's route gives nothing for Kourovka 19.60.
- FreeGenerationOfBraidsAndTheFourStrandWall is not affected: F₂ × F₂ does not embed in B₄ (Akimenkov).

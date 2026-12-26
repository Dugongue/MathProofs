# Partial notes: proofs

F is a nonempty union-closed family of m subsets of V, |V| = n. For S ∈ F put E(S) = {j ∈ V∖S : S∪j ∉ F}, and U = Σ_{S∈F} |E(S)|. The inequality

  U ≤ m·log₂(2ⁿ/m)  (∗)

is a conjecture. Nothing below proves it.

## Lemma 1 (missing directions decrease)

*If S ⊆ T are members of F, then E(T) ⊆ E(S). Moreover every set X with S ⊆ X ⊆ V∖E(S) is in F.*

*Proof.* Let j ∈ E(T). Then j ∉ T, so j ∉ S. If S∪j were in F, then T∪(S∪j) = T∪j would be in F, a contradiction. So j ∈ E(S). For the second part, X is the union of S and the sets S∪j with j ∈ X∖S, all of which are in F. ∎

In particular E(S∪T) ⊆ E(S)∩E(T) for all S, T ∈ F.

## Proposition 2 (reformulation)

*(∗) holds for F if and only if the average over S ∈ F of N(S) = #{j ∈ V : S∪j ∈ F} is at least log₂ m.*

*Proof.* For j ∈ S we have S∪j = S ∈ F, so N(S) = n − |E(S)|. Sum over S. ∎

This is stronger than Reimer's theorem. We have Σ N(S) = Σ|S| + e, where e is the number of pairs {S, S∪j} with j ∉ S and both sets in F. By the edge-isoperimetric inequality e ≤ ½m log₂ m. So (∗) gives Σ|S| ≥ ½m log₂ m.

## Proposition 3 (a stronger form that fails)

*The inequality Σ_{S∈F} 2^{|E(S)|} ≤ 2ⁿ, which would imply (∗) by Jensen's inequality, is false in general.*

*Proof.* Let n = 3 and let F consist of ∅ and all sets with at least two elements. Then m = 5, E(∅) = V, and E(S) = ∅ for the other four members. The sum is 8 + 4 = 12 > 8. ∎

Here (∗) itself holds: U = 3, and 5·log₂(8/5) = 3.39… .

## Proposition 4 (one compression step)

Fix v ∈ V and let F₀ = {S ∈ F : v ∉ S} and F₁ = {S∖v : v ∈ S ∈ F}, two families on V∖v. Let G be the family on V with G₀ = F₀∩F₁ and G₁ = F₀∪F₁. This is the up-compression of F in direction v, and |G| = |F|.

*G is union-closed, and*

  U(F) − U(G) = |F₀∖F₁| + L,

*where L is the number of pairs (S, j) with S ∈ F₀∖F₁, j ∈ V∖v, j ∉ S and S∪j ∈ F₁∖F₀.*

*Proof.* F₀ and F₁ are union-closed, and the union of a member of F₀ and a member of F₁ is in F₁. This gives G₀∨G₀ ⊆ G₀ and G₀∨G₁, G₁∨G₁ ⊆ G₁, where A∨B = {A∪B : A ∈ A, B ∈ B} for families A, B. So G is union-closed.

In direction v the family F contributes |F₀∖F₁| to U, and G contributes 0. Now fix S ⊆ V∖v and j ∉ S, j ≠ v. Let a be the set of indices b ∈ {0,1} with S ∈ F_b, and let c be the set of indices b with S∪j ∈ F_b. The pair contributes |a∖c| to U(F). To U(G) it contributes max(|a| − |c|, 0), because the sets G₀ ⊆ G₁ are nested and S lies in |a| of them. The two numbers agree if a and c are comparable under inclusion. The remaining cases are a = {0}, c = {1} and a = {1}, c = {0}, where they are 1 and 0. The second case does not occur: S ∈ F₁ and S∪j ∈ F₀ give S∪j ∈ F₁. The first case is counted by L. ∎

After finitely many such steps the family is an up-set, and then U = 0. So U(F) is the sum of the terms |F₀∖F₁| + L over the steps. The terms |F₀∖F₁| add up to the total number of elements added to members, which is what Reimer's method bounds. To prove (∗) this way one would also have to control the terms L, and we did not find a way to do that. For the family in Proposition 3 the first step has |F₀∖F₁| = 1 and L = 2.

## Check 5 (Bai's Theorem 1.5)

The statement: *let n ≥ 2 and let F be a union-closed family on [n] with ∅ ∈ F. If for all i ≠ j at least (35/768)2ⁿ members contain i and not j, then the average member size is at least n/2.*

We went through the proof in Section 5 of the preprint and found it correct. It uses his criterion, Theorem 2.1(a), which we did not check again. For a down-set Q in a cube on a nonempty set, let q be its density, let t_j be the density of its boundary in direction j, I = Σt_j, and let t be the largest t_j. The steps are as follows.

1. *A function g with values 0, 1 and mean u has degree-one Fourier weight σ² ≤ (3/2)^{1/2}u^{3/2}.* With ℓ = Σĝ({j})χ_j one has E[ℓ⁴] ≤ 3σ⁴ and, by symmetry, E[ℓ₊⁴] ≤ (3/2)σ⁴. Hölder's inequality gives σ² = E[gℓ] ≤ u^{3/4}(3/2)^{1/4}σ.
2. *(2 + 8t + √(3t))·I ≥ 12q(1−q).* Let w_k be four times the Fourier weight of the indicator of Q at level k. Then Σ_{k≥1} w_k = 4q(1−q), Σ k·w_k = 2I and w₁ = 4Σt_j² ≤ 4tI. Step 1 for the derivative in direction j, which has mean 2t_j, bounds the part of w₂ at pairs containing j by 2√3·t_j^{3/2}. Summing over j counts each pair twice, so w₂ ≤ √(3t)·I. Finally 2I ≥ w₁ + 2w₂ + 3(4q(1−q) − w₁ − w₂) = 12q(1−q) − 2w₁ − w₂.
3. *If q + t_j ≤ 157/192 for all j, then I ≥ q.* For q ≤ ½ this is the edge-isoperimetric inequality I ≥ q·log₂(1/q). Let q > ½. Then 1−q ≥ t + 35/192, and
  12(1−q) − (2 + 8t + √(3t)) ≥ 4t − √(3t) + 3/16 = (2√t − √3/4)² ≥ 0.
 Now divide the inequality of step 2 by 2 + 8t + √(3t).
4. *Conclusion.* The hypothesis on pairs says that, in each half {Z : j ∉ Z} of the cube on [n]∖i, the up-set attached to i in the criterion has density at least (35/768)2ⁿ/2^{n−2} = 35/192. A down-set Q disjoint from it has density q + t_j ≤ 157/192 in that half. By step 3 the criterion applies with equal weights, and it gives Σ_i(2deg(i) − |F|) ≥ 0.

We also checked the short deduction of his Theorem 1.1 (density 83/384) from Theorems 1.3 and 1.5. Theorem 1.3, the local theorem with constant 1/4, was not verified, so Theorem 1.1 is not verified here.

# Frankl's conjecture in the dense regime: a master identity, explicit bounds, and the equality cases at density 1/2

**Status:** informal, for review. Frankl's conjecture itself remains **open**. **The density range is not the best known:** C. D. Long (Hexagon 2612.01185v1, December 2026) claims Frankl's conjecture for every union-closed family of cube density at least 17/48, and X. Bai (Zenodo 25519906, 22 December 2026) claims it at density 83/384 ≈ 0.216, the lowest threshold we found. Either claim implies the bounds in rows 4 and 6 (see "Comparison with Long" below). Everything below is proved by hand from two cited inputs: Karpas's upper-shadow theorem, which rests on Kotlov's theorem, and, for Theorem 5 and Corollary 6 only, the Kindler–Safra level-2 theorem.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | **Master identity.** Every union-closed U satisfies 2(1−α) + Σᵢ f̂ᵢ(1−f̂ᵢ) + Σ_{k≥3}(k−2)W_k = 2 f̂(∅)². | proved (exact identity) |
| 2 | **Near-1/2 counterexamples are rigid.** Suppose \|U\| = (1/2−δ)2ⁿ with 0 < δ ≤ 1/8 and every element is rare. Then Σᵢ(\|U\|/2 − \|Uᵢ\|) ≤ 2ⁿ⁺¹δ²/(1−4δ), W₂ ≥ 1−12δ², Pr[A∈U ⊕ Aᶜ∈U] ≤ 8δ², and \|∂⁺U∖U\| ≥ (1−4δ²)2ⁿ⁻¹. | proved |
| 3 | Karpas's FKN branch (the "W¹ ≈ 1" case) is **vacuous**. Only the level-2 case is real. | proved |
| 4 | **Explicit, unconditional.** For n ≥ 6, Frankl holds for every union-closed U ⊆ 2^[n] with 2ⁿ⁻¹ − \|U\| < √(n·2ⁿ⁻³). | proved; weaker than Long's 17/48 |
| 5 | **Equality cases at density 1/2.** If U is union-closed, \|U\| = 2ⁿ⁻¹, and no element lies in more than half the members, then U = {A : i ∉ A} or U = {A : \|A∩{i,j}\| ≠ 1}. | proved, using exact (ε = 0) Kindler–Safra |
| 6 | **Explicit Karpas constant.** Theorem 1.4 of Karpas holds with c = min(1/8, 1/(12·C_KS)), where C_KS is the level-2 Kindler–Safra constant. FKN is not needed. Only stability around the template χ_{ij} matters. | proved, conditional on the value of C_KS; weaker than Long's 17/48 |
| 7 | **Rigidity of exact symmetry.** A nonempty union-closed, complement-closed family is a Boolean subalgebra, and every element lies in exactly half of its members. An approximate version would give an explicit c without Kindler–Safra (Conjecture 8). | Prop. 7 proved; Conj. 8 open |

## Comparison with Long (Hexagon 2612.01185v1) and related work

Long's Theorem 1 says: if a finite union-closed family with nonempty union [n] has at least (17/48)2ⁿ members, then some element lies in at least half of them. It is a preprint claim, and we have not audited it. We learned of it after writing this note. If it is correct:

- **Theorem 4 and Corollary 6 are implied by it.** Both concern δ ≤ 1/8, i.e. density at least 3/8 = 18/48. (If the union is smaller than [n], the density in the smaller cube is only larger.)
- **Theorem 2 is about families that do not exist.** Its hypotheses describe a counterexample of density at least 3/8. It remains a correct conditional statement and a step in the proofs here. The same applies to Theorem 3.
- **A later preprint goes further.** Theorem 1.1 of X. Bai, *The union-closed sets conjecture for dense families*, claims: if F ⊆ 2^[n] is union-closed with a nonempty member and \|F\| ≥ (83/384)2ⁿ, then some element lies in at least half of the members. The paper reports a Lean 4 verification. We have read its statements but have not checked its proofs or the formalization. Like Long's theorem it gives "at least half", so it does not imply Theorem 5 here.
- **The Fourier step overlaps.** Long's inequality (1) is the same Parseval computation as Theorem 1 here, as an inequality rather than an identity. Long's (2) is the bound 8δ² of Theorem 2(4). We claim no priority for either.
- **Explicit constants existed.** Long cites two 2026 working notes with explicit thresholds 127/256 and 1/2 − 1/200000. We have not seen those notes.
- **Theorem 5 is not implied by Long's Theorem 1,** which does not treat equality. It overlaps with another paper of Long (Hexagon 2612.06645v1, Theorem 1): *if Frankl's conjecture holds*, then every separating union-closed family with maximum frequency exactly 1/2 is a power set. Under Frankl's conjecture that gives Theorem 5. Theorem 5 itself does not assume the conjecture, but covers density 1/2 only. The package [FranklDenseRegimeNumericalConstant](../FranklDenseRegimeNumericalConstant/README.md) treats the same equality cases without Kindler–Safra.

We found no overlap for the Template Lemma or for Conjecture 8 in the papers we compared.

## Setting and notation

Identify A ⊆ [n] with its indicator vector. Let U be union-closed, S = 2^[n] ∖ U, and u = \|U\|/2ⁿ = 1/2 − δ. Let f = 1_U − 1_S, a ±1-valued function, and χ_T(A) = (−1)^{\|A∩T\|}. Write f̂(T) = 2⁻ⁿ Σ_A f(A)χ_T(A), W_k = Σ_{\|T\|=k} f̂(T)², f̂ᵢ = f̂({i}) and L = Σᵢ f̂ᵢ. Element i is *rare* if \|Uᵢ\| < \|U\|/2, where Uᵢ = {A ∈ U : i ∈ A}.

Elementary facts:

- f̂(∅) = 2u − 1 = −2δ.
- f̂ᵢ = 2¹⁻ⁿ(\|U\| − 2\|Uᵢ\|). So i is rare ⇔ f̂ᵢ > 0. Also f̂ᵢ ≤ 2¹⁻ⁿ·\|{A∈U : i∉A}\| ≤ min(1, 2u).

Edge counts:

- a = #{(B,i) : B ∈ U, i ∉ B, B∪{i} ∈ S}.
- b = #{(B,i) : B ∈ S, i ∉ B, B∪{i} ∈ U}.
- α = 2¹⁻ⁿa and β = 2¹⁻ⁿb.

Pairing each A with A⊕{i} gives f̂ᵢ = 2¹⁻ⁿ(aᵢ − bᵢ), and the total influence is I(f) = Σᵢ Pr[f(A) ≠ f(A⊕{i})] = α + β. Hence

  L = α − β,  I = 2α − L.  (0)

**Input 1 (Karpas).** α ≤ 1.

*Why.* If A ∈ S and A∖{i}, A∖{j} ∈ U with i ≠ j, then their union A lies in U, a contradiction. So each A ∈ S has at most one lower neighbour in U, and a = \|∂⁺U ∖ U\|. Karpas (arXiv:1708.01434, Thm 1.3, via Kotlov's theorem on bulky subgraphs of the cube) proves \|∂⁺U ∖ U\| ≤ 2ⁿ⁻¹. Trivially also a ≤ \|S\|, so α ≤ 1 + 2δ.

## Theorem 1 (master identity)

For every union-closed U:

  2(1 − α) + Σᵢ f̂ᵢ(1 − f̂ᵢ) + Σ_{k≥3} (k − 2) W_k = 2 f̂(∅)² = 8δ².

*Proof.* For ±1-valued f we have I = Σ_k k W_k and Σ_k W_k = 1. Hence

  Σ_k k W_k = W₁ + 2(1 − W₀ − W₁) + Σ_{k≥3}(k−2)W_k.

By (0) the left side equals 2α − L. Since L − W₁ = Σᵢ f̂ᵢ(1 − f̂ᵢ), rearranging gives the identity. ∎

By Input 1 the first term is ≥ 0. If every element is rare, then f̂ᵢ ∈ (0,1] and the second term is ≥ 0. The third term is always ≥ 0. Karpas's Theorem 1.2 (\|U\| ≥ 2ⁿ⁻¹) follows at once:

- If δ < 0, then α ≤ 1 + 2δ gives 2(1−α) ≥ 4\|δ\| > 8δ², which is impossible.
- If δ = 0, see Theorem 5.

## Theorem 2 (structure of near-1/2 counterexamples)

Let 0 < δ ≤ 1/8, \|U\| = (1/2 − δ)2ⁿ, and suppose every element is rare. Then:

1. L ≤ 8δ²/(1 − 4δ) ≤ 16δ². Equivalently, Σᵢ (\|U\|/2 − \|Uᵢ\|) ≤ 2ⁿ⁺¹δ²/(1−4δ). Every element is within O(δ²2ⁿ) of exactly half.
2. W₁ ≤ L² = O(δ⁴), and 1 − α ≤ 4δ², i.e. \|∂⁺U∖U\| ≥ (1−4δ²)2ⁿ⁻¹.
3. Σ_{k≥3}(k−2)W_k ≤ 8δ², and W₂ ≥ 1 − 12δ².
4. Pr_A[1_U(A) ≠ 1_U(Aᶜ)] ≤ 8δ². So U is almost closed under complementation.

*Proof.*

- **Item 1.** We have f̂ᵢ ≤ 2u = 1 − 2δ, so 1 − f̂ᵢ ≥ 2δ. Theorem 1 then gives 2δL ≤ 8δ², so L ≤ 4δ. Hence every f̂ᵢ ≤ 4δ and 1 − f̂ᵢ ≥ 1 − 4δ. Theorem 1 again gives (1−4δ)L ≤ 8δ².
- **Item 2.** W₁ ≤ (maxᵢ f̂ᵢ)·L ≤ L². The bound on 1 − α is the first term of Theorem 1.
- **Item 3.** The first bound is the third term of Theorem 1. For the second, write 1 − W₂ = W₀ + W₁ + W_{≥3}. Then 1 − W₂ ≤ 4δ² + W₁ + (8δ² − (L − W₁)) = 12δ² + (2W₁ − L). Finally 2W₁ − L ≤ L(2 maxᵢ f̂ᵢ − 1) ≤ 0, because maxᵢ f̂ᵢ ≤ 4δ ≤ 1/2.
- **Item 4.** Complementation is x ↦ −x in ±1 coordinates. So Pr[f(A) ≠ f(Aᶜ)] = ‖f_odd‖² = W₁ + W₃ + W₅ + ⋯. This is at most W₁ + Σ_{k≥3}(k−2)W_k ≤ W₁ + 8δ² − (L − W₁) ≤ 8δ², as in item 3. ∎

**Theorem 3 (Karpas's FKN branch is vacuous).** Karpas's proof of Theorem 1.4 splits into "W₁ > 1 − 18δ²" (handled by FKN) and "W₁ < 9δ²" (handled by Kindler–Safra). Item 2 gives W₁ ≤ 256δ⁴ outright. So only the level-2 case occurs. ∎

## Theorem 4 (explicit, unconditional improvement of Karpas's 2ⁿ⁻¹)

Let n ≥ 6 and let U ⊆ 2^[n] be union-closed with 0 < 2ⁿ⁻¹ − \|U\| < √(n·2ⁿ⁻³). Then some element lies in at least half the members of U.

*Proof.* Suppose every element is rare. Then \|U\| − 2\|Uᵢ\| ≥ 1 for each i, so L ≥ n·2¹⁻ⁿ.

Set δ = (2ⁿ⁻¹ − \|U\|)/2ⁿ. Then δ < √(n·2^{−n−3}) ≤ 1/8 for n ≥ 6, because n ≤ 2ⁿ⁻³. Theorem 2 gives L ≤ 16δ² < 2n·2⁻ⁿ = n·2¹⁻ⁿ, a contradiction. ∎

(If \|U\| is even, then \|U\| − 2\|Uᵢ\| ≥ 2 and the bound improves by a factor √2.) This is weaker than Karpas's (1/2 − c)2ⁿ for large n. Its constant is explicit, but it is also weaker than the explicit densities 17/48 claimed by Long (Hexagon 2612.01185v1) and 83/384 claimed by Bai (Zenodo 25519906).

## Theorem 5 (equality cases at density exactly 1/2)

Let U ⊆ 2^[n] be union-closed with \|U\| = 2ⁿ⁻¹, and suppose \|Uᵢ\| ≤ \|U\|/2 for every i. Then, up to relabelling, either

- U = {A : 1 ∉ A}, where element 1 lies in no member and every other element in exactly half; or
- U = {A : \|A ∩ {1,2}\| ∈ {0,2}}, where every element lies in exactly half.

Conversely, both families are union-closed and have these properties.

*Proof.* Here δ = 0 and f̂ᵢ ∈ [0,1], so all three terms of Theorem 1 are ≥ 0 and sum to 0. Hence α = 1, every f̂ᵢ ∈ {0,1}, and W_k = 0 for all k ≥ 3.

- **Some f̂ᵢ = 1.** Then 1 = 2¹⁻ⁿ(2ⁿ⁻¹ − 2\|Uᵢ\|), so \|Uᵢ\| = 0. Thus U ⊆ {A : i ∉ A}, and the two have equal size.
- **All f̂ᵢ = 0.** Then W₀ = W₁ = W_{≥3} = 0 and W₂ = 1. By Kindler–Safra with ε → 0 (as stated in Karpas, Thm 2.5), f is exactly one of the templates:
  - ±χ_{ij};
  - ±½(χ_{ij} + χ_{jk} + χ_{kl} − χ_{il}), for distinct i, j, k, l.

  The Template Lemma below with η = 0 leaves only +χ_{ij}, which is the second family. ∎

**Template Lemma.** Let h be a ±1-valued junta on a set J of coordinates, and let P ⊆ 2^J be the set of patterns on which h = +1. Suppose U is union-closed and Pr[f ≠ h] = η < 1/(3·2^{\|J\|}). Then P is union-closed.

*Proof.* Suppose p₁, p₂ ∈ P but p₁ ∪ p₂ ∉ P. Choose R ⊆ [n]∖J uniformly at random. Each of p₁∪R, p₂∪R and (p₁∪p₂)∪R is uniform given its pattern. So each disagrees with h with probability at most 2^{\|J\|}η. By the union bound, some R has p₁∪R and p₂∪R in U but their union outside U, a contradiction. ∎

**Checking the templates.** Use the convention χ = +1 when an element is absent.

- +χ_{ij} gives P = {∅, {i,j}}, which is union-closed.
- −χ_{ij} gives P = {{i},{j}}, which is not.
- For h = ½(χ_{ij} + χ_{jk} + χ_{kl} − χ_{il}), the members of P are ∅, {l}, {i}, {i,j}, {k,l}, {j,k,l}, {i,j,k}, {i,j,k,l}. Here {i} ∪ {k,l} = {i,k,l} ∉ P.
- For −h, P is the complement of that list. It contains {j} and {i,k}, but not their union {i,j,k}.

The other 4-cycle templates are relabellings of these two, and union-closedness is invariant under relabelling.

## Corollary 6 (explicit Karpas constant, conditional on C_KS)

Let C_KS be the constant in the level-2 Kindler–Safra theorem: if W₂(f) ≥ 1 − ε, then f is within distance C_KS·ε of some template. Then Frankl holds for every union-closed U with \|U\| ≥ (1/2 − c)2ⁿ, where c = min(1/8, 1/(12·C_KS)).

*Proof.* By Theorem 2, W₂ ≥ 1 − 12δ², so Pr[f ≠ h] < 12·C_KS·δ² for some template h. All templates are balanced, so 2δ = \|E f − E h\| ≤ 2 Pr[f ≠ h] < 24·C_KS·δ². This forces δ > 1/(12·C_KS). ∎

Remarks:

- Karpas needed both FKN (constant 18C₁) and Kindler–Safra (constant 14C₂). Theorem 3 removes FKN.
- By the Template Lemma, once 12·C_KS·δ² < 1/48, the closest template must be +χ_{ij}. So the only stability statement needed is: *a ±1-valued function with W₂ ≥ 1 − ε that is locally union-closed is O(ε)-close to some χ_{ij}*. Any explicit proof of this for union-closed families gives an explicit c.

## Proposition 7 and Conjecture 8 (complement symmetry)

**Proposition 7.** Let U ≠ ∅ be union-closed and closed under complementation. Then U is closed under intersection, because A∩B = (Aᶜ ∪ Bᶜ)ᶜ. So U is a Boolean subalgebra of 2^[n]. Its atoms partition [n] into b blocks, \|U\| = 2^b, and every element lies in exactly half of the members. ∎

**Conjecture 8 (approximate rigidity).** Suppose U is union-closed and Pr_A[1_U(A) ≠ 1_U(Aᶜ)] ≤ η. Then U is within distance Kη of a Boolean subalgebra, for an absolute constant K.

By Theorem 2(4), Conjecture 8 would give Frankl for \|U\| ≥ (1/2 − c)2ⁿ with c = min(1/8, 1/(8K)). The only ingredients would be Kotlov's theorem and elementary Fourier analysis, with no Kindler–Safra. Since Theorem 2 needs δ ≤ 1/8, this route would not go beyond the densities claimed by Long (17/48) and Bai (83/384). Its interest is now the rigidity statement itself.

A warning for anyone trying to prove it: the natural approach of showing approximate closure under symmetric difference (BLR-style) fails. Sets such as A ∪ Bᶜ are not uniformly distributed for independent uniform A and B, and the asymmetric points may concentrate there. Only constraints along single edges and squares of the cube keep uniform marginals.

## Open questions

1. Prove the χ_{ij}-stability statement in Corollary 6, or Conjecture 8, with an explicit constant. (An explicit density threshold for Frankl no longer depends on this; see the comparison with Long.)
2. Find a bound α ≤ 1 − κ·g(U) on the upper shadow that sees the deficit δ. The obvious bound α ≤ 1 − κδ is false: U = {A : A ∩ {1,2} = ∅} has δ = 1/4 and α = 1. Karpas's Conjecture 6.1 is the natural candidate.
3. Use the master identity in the p-biased setting (Gendler, arXiv:2504.13347), where Karpas's argument already extends.

## Credits and sources

- I. Karpas, *Two results on union-closed families*, arXiv:1708.01434 (Theorems 1.2–1.4, Lemma 2.8, Remark 3.1).
- A. Kotlov, *Bulky subgraphs of the hypercube*, European J. Combin. 21 (2000).
- G. Kindler, S. Safra, *Noise-resistant Boolean functions are juntas*. E. Friedgut, G. Kalai, A. Naor (FKN).
- X. Bai, *The union-closed sets conjecture for dense families*, preprint, 22 December 2026, doi:10.5281/zenodo.25519906.
- C. D. Long, *Frankl's conjecture at cube density 17/48*, Hexagon 2612.01185v1 (preprint, December 2026).
- C. D. Long, *Frankl's conjecture and the equality case for union-closed families*, Hexagon 2612.06645v1 (preprint, December 2026).
- I. Balla, B. Bollobás, T. Eccles (2013); T. Eccles (2016); G. Czédli (2009): the earlier dense-regime thresholds.
- G. Gendler, arXiv:2504.13347 (the weighted-cube Karpas theorem).
- I. Dinur, Y. Filmus, P. Harsha, arXiv:1711.09428 (sharp Kindler–Safra constants), a possible source for C_KS.

The proofs here were written without knowledge of Long's papers. Novelty is not claimed for the master identity, Theorem 2(4) or the density bounds, which overlap with or are weaker than Long's. For the rest of Theorem 2, Theorem 3, Theorem 5 and the Template Lemma we found no earlier unconditional statement in the papers compared above, but the search was not exhaustive. Nothing here was checked by an independent reviewer.

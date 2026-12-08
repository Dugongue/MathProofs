# Random 6-manifolds and degrees of maps to CP³: proofs

## 0. Set-up

Wall classified closed smooth simply connected spin 6-manifolds with torsion-free homology by the invariants (H = H²(M) ≅ Z^b, b₃, μ, p₁), cited from Invent. Math. 1 (1966). Here μ is the symmetric trilinear cup form and p₁ ∈ Hom(H, Z). The conditions are:
- (Wall-1) μ(x, x, y) ≡ μ(x, y, y) (mod 2);
- (Wall-2) p₁(x) ≡ 4μ(x, x, x) (mod 24).

Maps M → CP³ correspond to H²(M), and the class x has degree G(x) = μ(x, x, x) (companion package on maps to CP^n). So D(M, CP³) = G(Z^b).

**Lemma 0.** For every μ satisfying (Wall-1) there is a p₁ satisfying (Wall-2).

*Proof.* The map x ↦ 4G(x) mod 24 is additive: 4G(x+y) − 4G(x) − 4G(y) = 12(μ(x,x,y) + μ(x,y,y)), and this is ≡ 0 mod 24 by (Wall-1). So p₁(x) = Σ 4G(e_i)x_i works. ∎

Since D depends only on μ, a random Wall manifold is determined, for our purposes, by a random μ.

**Random model.** Write μ_iii, μ_iij (i ≠ j) and μ_ijk (i < j < k) for the coordinates of μ. Mod 2, μ(x, x, y) is bilinear in (x, y), so (Wall-1) is equivalent to μ_iij ≡ μ_ijj (mod 2) for all i ≠ j. Let μ be uniform on the admissible tensors with all coordinates in {−H, …, H}. The coordinates fall into groups: the diagonal coordinates, the pairs (μ_iij, μ_ijj) for i < j, and the triples μ_ijk. The constraints act within groups, so the groups are independent.

## 1. Fixed height, many classes

**Theorem 1.** For a random Wall manifold with b₂ = b and fixed H ≥ 1:

P( D(M, CP³) ≠ Z ) ≤ (1 − (2H+1)^{−35})^{⌊b/5⌋}.

On the complementary event a certificate is found in time linear in the input, and for every d an explicit x with G(x) = d is produced in time polynomial in log |d|.

*Proof.*
- *Event.* Split {1, …, b} into ⌊b/5⌋ disjoint 5-sets S. The restriction μ|_S consists of whole groups (5 diagonal coordinates, 10 pairs, 10 triples), so the restrictions to different S are independent. The pattern "μ_iii = 1 for i ∈ S, every other coordinate inside S equal to 0" is admissible. It has probability ≥ (2H+1)^{−5}·(2H+1)^{−20}·(2H+1)^{−10}.
- *Consequence.* On that event, G restricted to the span of e_S is x₁³ + ⋯ + x₅³.
- *Five cubes.* Every integer d is a sum of five cubes, constructively. Choose m ≡ d (mod 6); then m³ ≡ m (mod 6), so 6 | d − m³ = 6k. Then 6k = (k+1)³ + (k−1)³ − k³ − k³. ∎

**Corollary 1.**
- Under this model, "is there a map M → CP³ of degree d?" (Wall invariants and d in binary) is generically decidable, and generically solvable, in polynomial time, with abstention exponentially small in b₂.
- The worst case is NP-hard already for d = 12, through the manifolds M_F with μ = polarisation of 12F (companion package). Those instances have every coordinate of μ even, an event of probability ≤ (2/3)^{#coordinates} in this model.

## 2. Fixed b₂ ≥ 17, height → ∞

**Theorem 2.** Fix b ≥ 17 and d ≠ 0. As H → ∞,

P( d ∈ D(M, CP³) ) → ∏_p ρ_p(b, d),

where ρ_p(b, d) is the Haar probability that G(x) = d is solvable in Z_p^b. Here G = μ(x, x, x), and μ is Haar-random on the admissible Z_p-tensors; (Wall-1) matters only at p = 2. The product converges, and each factor is positive.

*Proof (sketch at the sieve step).*
1. *Nonsingularity.* The singular cubic forms in b variables lie on a proper hypersurface (the discriminant) of the coefficient space. So P(G is singular over Q) → 0 as H → ∞.
2. *Local–global for nonsingular G.* Birch's theorem (1962) applies when b − dim V*(G) > (3−1)2³ = 16, where V* = {∇G = 0}. For nonsingular G, V* = {0}. Birch then gives #{x ∈ PB ∩ Z^b : G(x) = d} = 𝔖(d) J P^{b−3} + o(P^{b−3}). Here J > 0, because a nonsingular real cubic form has nonsingular real zeros, and 𝔖(d) = ∏ σ_p(d) converges absolutely. For d ≠ 0, every Z_p-solution of G = d is nonsingular in Q_p^b: ∇G(x) = 0 would put x in V*(Q_p) = {0}. By Hensel, σ_p(d) > 0 iff G = d is solvable in Z_p. Conversely an integer solution is a Z_p-solution. So, for nonsingular G and d ≠ 0: d ∈ G(Z^b) iff G = d is solvable in every Z_p.
3. *Sieve.* The coordinates of μ, uniform in a box of side 2H+1 and restricted to the admissible lattice, equidistribute mod p^k to Haar measure on the admissible Z_p-tensors. Solvability at p is an open-closed condition. To pass from finitely many primes to all of them (Ekedahl; Poonen–Stoll; Bhargava–Cremona–Fisher–Jones–Keating) we need a tail bound.
   - Let p ∤ 3d. By Euler's identity 3G = x·∇G, the affine hypersurface G = d is smooth over F_p, so any F_p-point lifts.
   - If G mod p is not of the form c·L³ (c ∈ F_p, L linear) and not 0, it restricts to a 2-plane as a binary cubic g that is not c·L³.
   - Over F_p, g(s, t) = d then has a point for p ≥ p₀: if g has three distinct linear factors over F̄_p, it defines a smooth affine genus-1 curve, with ≥ p + 1 − 2√p − 3 points; if g = L₁²L₂ with L₁, L₂ independent, take L₁ = 1 and L₂ = d. If g has an irreducible quadratic factor, g = L·q, take a point where L = 1 and solve q = d on that line, a quadratic in one variable with a solution for half the d; or use the 2-plane on which a third variable enters. This is the step only indicated here.
   - So failure at p ≥ p₀, p ∤ 3d, forces G ≡ cL³ mod p, an event of probability ≤ p^{b+1−C(b+2,3)}. This is summable, and the tail tends to 0. ∎

**Status of Theorem 2.** PROVED modulo two cited or sketched steps: the inhomogeneous form of Birch's theorem, and the sieve tail. The degenerate binary cubics are handled only in outline above; if a rare degenerate class failed at infinitely many p with non-summable probability, the conclusion would need a finer tail estimate.

## 3. Fixed manifolds #_k CP³, random degree

For M = #_k CP³ the cup form is G = x₁³ + ⋯ + x_k³, so D(#_k CP³, CP³) = S_k, the set of sums of k integer cubes (companion package). Take d uniform in [−X, X], X → ∞.

| k | D = S_k | density | average-case status |
|---|---|---|---|
| 1 | cubes | 0 | in P (integer cube root) |
| 2 | sums of two cubes | 0 (≪ X^{2/3} elements) | "always no" coarsely decides; errorless generic decision OPEN (in P given the factorisation) |
| 3 | sums of three cubes | ≤ 7/9 (local obstruction ±4 mod 9) | "yes iff d ≢ ±4 mod 9" coarsely decides **iff** almost all d ≢ ±4 mod 9 are sums of three cubes. That is CONDITIONAL on the hypotheses of V. Wang (arXiv 2108.03398: automorphy and GRH for certain Hasse–Weil L-functions, Ratios and Square-free Sieve conjectures). Unconditional coarse or generic decidability: OPEN |
| 4 | sums of four cubes | 1 | contains all d ≢ ±4 mod 9 (Demjanenko); density 1 (Davenport 1939: almost all n are sums of four positive cubes). "Always yes" coarsely decides, unconditionally. Errorless generic decision OPEN |
| ≥ 5 | Z | 1 | in P, constructive (Theorem 1's identity) |

*Proof of the k = 3 equivalence.* The algorithm answers "no" on d ≡ ±4 (mod 9), which is always correct because cubes are 0, ±1 mod 9. It answers "yes" on the rest. Its error set is exactly {d ≢ ±4 mod 9 : d ∉ S₃}, and the algorithm is coarse iff this set has density 0. ∎

*Proof of k = 4.* Davenport's theorem gives density 1 for positive n. S₄ = −S₄, which gives negative n. ∎

So D(#3 CP³, CP³), the first case where decidability itself is open, is coarsely decidable by a congruence test under Wang's hypotheses. D(#4 CP³, CP³), whose decidability is also open on the class ±4 mod 9, is unconditionally coarsely decidable.

## 4. Adversarial self-check

- *Theorem 1* depends on the admissible pattern having positive probability, which needs 0 and 1 in {−H, …, H}: true for H ≥ 1. The constant (2H+1)^{−35} is poor; the statement is about rate in b, not constants.
- *Independence across blocks:* the constraint groups never straddle two blocks, because each group is indexed by a set of at most 3 indices, all inside one block.
- *Theorem 2:* Birch's theorem is stated for forms. The inhomogeneous equation G = d with fixed d is handled by the same method under the same rank condition; this is standard but we cite it rather than re-derive it. The real density uses the scaling d/P³ → 0, so J is the singular integral at 0, positive for nonsingular real G.
- *k = 3:* we do not claim Wang's results unconditionally, and we found no unconditional positive-density theorem for S₃.
- **Weakest step:** the sieve tail in Theorem 2, sketched. Theorem 1 and Section 3 rely only on elementary identities and the cited theorems of Davenport and Demjanenko.

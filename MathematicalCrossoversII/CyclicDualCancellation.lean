import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Ring.Parity

namespace CyclicDualCancellation

/-- A character value of exponent dividing m depends only on the multiplicity modulo m. -/
theorem character_power_residue {G : Type*} [Monoid G] (x : G)
    (m n : ℕ) (hx : x ^ m = 1) : x ^ n = x ^ (n % m) := by
  calc
    x ^ n = x ^ (m * (n / m) + n % m) :=
      congrArg (fun k : ℕ => x ^ k) (Nat.div_add_mod n m).symm
    _ = x ^ (n % m) := by rw [pow_add, pow_mul, hx, one_pow, one_mul]

/-- The unmatched exponents in a pair depend only on residues, even when
the character is not a sign. -/
theorem dual_pair_character_residue {G : Type*} [CommGroup G]
    (x : G) (m r s : ℕ) (hx : x ^ m = 1) :
    x ^ r * x⁻¹ ^ s = x ^ (r % m) * x⁻¹ ^ (s % m) := by
  have hi : x⁻¹ ^ m = 1 := by simp only [inv_pow, hx, inv_one]
  rw [character_power_residue x m r hx, character_power_residue x⁻¹ m s hi]

/-- A first-coordinate character trivial on the corrected strict automorphism
calibrates the product determinant of a self-dual comparison. -/
theorem self_dual_character_calibration {G C : Type*} [CommGroup G] [CommGroup C]
    (f : G →* C) (a b x y : G) (h : f (a⁻¹ * y * b * x) = 1) :
    f (x * y) = f (a * b⁻¹) := by
  calc
    f (x * y) = f (a * (a⁻¹ * y * b * x) * b⁻¹) := by
      congr 1
      calc
        x * y = ((a * a⁻¹) * (b * b⁻¹)) * (x * y) := by simp
        _ = _ := by ac_rfl
    _ = f (a * b⁻¹) := by rw [map_mul, map_mul, h, mul_one, map_mul]

/-- Exchanging blocks is neutral on the product of vertex determinants when
the two vertex dimensions of each block have the same parity. -/
theorem block_exchange_even (p r s t : ℕ) (hpr : Even (p + r)) (hst : Even (s + t)) :
    Even (p * s + r * t) := by
  rw [Nat.even_iff] at *
  rw [Nat.add_mod p r 2] at hpr
  rw [Nat.add_mod s t 2] at hst
  have h₁ : p % 2 = r % 2 := by omega
  have h₂ : s % 2 = t % 2 := by omega
  rw [Nat.add_mod (p * s) (r * t) 2, Nat.mul_mod p s 2, Nat.mul_mod r t 2, h₁, h₂]
  omega

#print axioms character_power_residue
#print axioms dual_pair_character_residue
#print axioms self_dual_character_calibration
#print axioms block_exchange_even

end CyclicDualCancellation

/-!
# Canceling determinant characters across dual matrix tuples

Fix a finite field F of order q. Compare tensors as ordered linear pencils M:Z→Hom(X,Y), with transport convention M'(f z)=hM(z)g⁻¹. A strict isomorphism fixes the slice labels. Let a primitive character of order m, for m dividing q−1, mean χ_m(x)=x^{(q−1)/m} on F*. The orientation imposed here is χ_m(det g det h)=η, where η∈μ_m. The inverse-dual convention on matrix-mode isomorphisms sends (g,h) to (h⁻ᵀ,g⁻ᵀ), so their determinant product is inverted.

## Theorem 1. Exact quotient and residual-width reduction

For each strict indecomposable type I in M, write p_I=dim X_I, r_I=dim Y_I, n_I for its multiplicity, and e_I for the degree of its endomorphism residue field over F. Set

    b_I = (p_I+r_I)/e_I,    m₀ = gcd(m,(b_I)_I).

The empty list gives m₀=m. Replace the target η by η₀=η^{m/m₀} and use χ=χ_{m₀}. The following prescription gives a residual strict direct summand R:

1. Keep n_I mod m₀ copies of each indecomposable type.
2. For each distinct inverse-dual pair I,I∨, remove matched copies of the two types.
3. For each self-dual type, remove pairs of copies. If one remains and m₀ divides p_I/e_I, remove it too, retaining its frame-calibration factor.

If dim X_R+dim Y_R=O(log L), where L is the dense input length and the implicit constant is fixed, there is a deterministic polynomial-time many-one reduction to one ordinary three-tensor isomorphism instance over F. An input whose first tensor meets this width promise may be compared to any second tensor. In particular, for odd m₀ every remaining self-dual type can be removed, with no bound on the dimensions or counts of the removed pieces.

*Exact strict correction.* Take B to be the endomorphism algebra of the tuple. Its radical J is nilpotent and B/J is a product of matrix algebras over the residue fields E_I. The natural simple from E_I occurs on X with multiplicity p_I/e_I and on Y with multiplicity r_I/e_I. For clarity, a primitive idempotent of this factor lifts to the projection onto one copy of I. Applying the idempotent to any composition series is exact as a sequence of vector spaces (project an arbitrary preimage to lift through each surjection). Its rank on the full space is p_I or r_I, and its rank on that simple is e_I. The determinant of the corresponding residue matrix on each natural simple is its field-determinant norm. Hence units give exactly the determinant pairs

    ∏_I (a_I^{p_I/e_I}, a_I^{r_I/e_I}),     a_I∈F*.

All choices occur independently because quotient units lift through J and norms of finite fields are onto. The product character χ_m on the strict stabilizer thus has image μ_{m/m₀}. In a comparison the label map of any transporter stays the same when multiplied by a strict source automorphism. Lifting η is possible exactly when the χ_{m₀} value equals η₀. In particular χ(det g det h) is trivial on every strict automorphism, and also on each strict automorphism of a direct summand extended by the identity. Ordinary equivalence forces the same types, residue degrees and multiplicities on the target after pullback by the actual label map. Fixed-field finite-dimensional algebra algorithms and linear equations compute these data and decompositions from the raw slices. [Ivanyos–Qiao, Theorem 18](https://arxiv.org/html/1708.03495#Thmtheorem18)

*Cancel the copies.* Choose decomposed frames at each endpoint, recording χ of the product of the two basis determinants for translation to raw frames. For any actual label transporter, use Krull–Schmidt to match copies and choose the same strict isomorphism on identical framed copies of one type. This changes no χ value because both witnesses differ by a strict stabilizer. The order of the matched summands contributes no χ factor. If m₀ is odd the character kills -1. If m₀ is even, simultaneous scalar multiplication on an individual indecomposable implies m₀ divides p_I+r_I, so p_I and r_I have equal parity. An exchange of two summands contributes (-1)^{p_I p_J+r_I r_J} to the product of the two determinants, which is one. Every reordering is a product of such exchanges.

A collection of m₀ identical local determinant factors has χ product one, proving the first deletion rule. For matched inverse-dual summands, choose dual-compatible bases. A local map on one summand and its inverse dual on the other have opposite χ values, so their product is one. If the matching interchanges which type is the dual, the same statement holds using the double-dual identification and the order computation above. For two copies of the same self-dual type choose one of them as the identified dual of the other at each endpoint. The identical argument removes pairs of self-dual copies. Choose the copies discarded in groups of m₀ in identical frames at each endpoint. On the other copies, choose paired frames by transporting the dual of the first summand’s frames into the second; include all resulting basis changes in the recorded raw frame determinant. These choices require only strict isomorphisms to the relevant duals, all computable by module isomorphism.

*Calibrate one self-dual copy.* Suppose I is self-dual and m₀ divides p_I/e_I. Choose a strict isomorphism a_U:I_U→I_U∨ at each endpoint U. For a local transporter u=(g,h), the strict source automorphism a_S⁻¹(u∨)⁻¹a_T u has first determinant

    (det a_S,X)⁻¹ (det h) (det a_T,X) (det g).

Its χ value is one, since the formula for strict units on this indecomposable has first exponent p_I/e_I. Thus χ(det g det h)=χ(det a_S,X / det a_T,X), a ratio computable at the endpoints. For multiple good self-dual types just multiply these ratios; any type permutation matches their contributions bijectively. If m₀ is odd, self-duality gives p_I=r_I, so m₀|2p_I/e_I implies m₀|p_I/e_I. This proves the automatic odd-order assertion.

*Enforce the residual determinant on the original witness.* The retained multiplicities, including the side of each unmatched dual excess, are intrinsic and respected under label pullback. At each endpoint choose an idempotent of the strict endomorphism algebra with the desired residual image. Include that algebra with its two actions on the matrix spaces and name the idempotent in an ordinary tensor system. The slice equation forces the induced algebra map to be conjugation by the two actual matrix changes. Conversely every ordinary transporter can be made to carry the chosen idempotents by composing with a strict automorphism, because the selected summands and their complements can be matched separately by Krull–Schmidt. This preserves χ, and a marked transporter can likewise be replaced on either part separately without changing the χ computed on that part. Thus the raw χ constraint is exactly a calibrated χ constraint on the direct sum of the two residual spaces.

For a residual space W of dimension d attach its exterior algebra with its multiplication and degree-one inclusion. These maps force the action on its volume line to be the induced determinant, since the algebra is generated by degree one and its unit. Attach the volume line and the sequence of tensor powers of this line through exponent (q−1)/m₀ by bilinear multiplication of lines. Pin a vector in the final line on one side to its desired calibrated scalar multiple on the other. Thus the determinant is tested through χ on the very same witness. All sizes are polynomial since exterior dimension is 2^d, and the number of roles and tensors is bounded at fixed F. The ordinary tensor-system compiler gives one ordinary three-tensor comparison. An empty residual space uses the constant verdict for its calibrated scalar and otherwise keeps the original ordinary equation. Computations may reject if the two inputs have incompatible dimensions or residue formats. On a true ordinary comparison the promise is preserved, so these rejections preserve the orientation verdict. [Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) ∎

## Corollary 2. A full special-linear reduction

Suppose the strict determinant image contains every pair (a,a⁻¹) with a∈F*, the residual width above is logarithmic at m=q−1, and dim Z=O(log L). Then the full special-linear comparison reduces to one ordinary comparison.

*Proof.* On a witness whose label determinant is one, strict correction makes both matrix determinants one exactly when their product can be adjusted to one. In one direction a determinant-one transporter supplies the necessary adjustment. In the other, first make the product one by the correction in Theorem 1, then multiply by a strict automorphism whose pair is (a,a⁻¹) with a the inverse of the current first determinant. The label map stays fixed. In the same ordinary tensor system attach the full label exterior algebra and its named volume. Together the two marks enforce the desired conditions on one witness. ∎

## Example 3. Vanishing residual at every width

Take F=F_7 and m=3. For any number k of groups choose disjoint pairs of label variables. In each pair form a right Kronecker block of index i and its dual, for any positive i congruent to 1 modulo 3. Use direct sums, with each group depending only on its own two labels. The indecomposables have residue field F, and each contributes total dimension 2i+1 divisible by three. Thus m₀=3, and every residual summand cancels against its dual. All three dimension parameters can grow. The character on ordinary transporters is still meaningful: a row-frame change with primitive determinant shifts the order-three character away from one, while preserving ordinary equivalence. The reduction detects this shift using endpoint calibration without searching for label isomorphisms. ∎

## Corollary 4. One query for arbitrary-rank systems of independent orientations

Take a list of independent tensor comparisons satisfying Theorem 1 for the cyclic product character of each comparison. Let the desired orientation tuple satisfy any given affine linear system on those cyclic groups, including arbitrary ranks and mixed divisors of q−1. One deterministic polynomial-size ordinary tensor comparison tests whether there are actual transporters with such an orientation tuple.

*Proof.* Each single attainable-value test is an ordinary query by Theorem 1. The attainable set on a comparison is empty or a coset in its cyclic character group, since the transporter set is a coset of the source stabilizer. For each possible value v in the ith cyclic group attach a coefficient z_{iv} in Z/(q−1), forced to zero when the value test fails. The sampled linear-switch construction implements all these constraints. Enforce Σ_v z_{iv}=1 for every i, and substitute Σ_v z_{iv}v for the ith character in the supplied affine equations, using additive notation on the character groups. A nonempty coset c+H is closed under such combinations, since the result is c+Σ_v z_{iv}(v−c). A value in the coset is represented using exactly its own coefficient one. Empty local sets fail the sum-to-one equation. Hence the construction preserves feasibility in both directions. All groups for a single local slot have bounded cardinality at fixed F, and the number of equations is unrestricted. ∎

Here is the switch construction used in this proof. Encode a tensor as the unital three-vertex triangular algebra with diagonal scalar corners and with off-diagonal corners X,Y,Z in positions 01,12,02, whose only possible product of two off-diagonal corners is the tensor bimap. Its off-diagonal ideal is the radical. An isomorphism aligns primitive vertex idempotents after inner conjugation, since two lifts of an ordered system of orthogonal idempotents agree modulo the radical and are conjugate by the unit obtained by summing their paired products. The directed corner graph then fixes the three vertex positions. Thus algebra isomorphisms give exactly ordinary bimap transporters after alignment, and transporters extend. Its center is the base field because commuting with the idempotents forces an element to be diagonal, and the adjacent nonzero corners equate the three diagonal scalars.

For a cyclic group D=Z/(q−1), use the space with basis e_x for x∈D, its coordinatewise product, and the fixed generator translation. Maps preserving these data are exactly shifts of the basis. For one candidate tensor comparison, form the product of |D| triangular algebras with its first tensor algebra in slot zero and its second in all other slots. Tie e_x to the corresponding factor identity. The factor identities are the primitive central idempotents. A nonzero shift is possible exactly when the two tensor algebras are isomorphic, and if so every shift works. Impose sums with the bilinear maps e_x⊗e_y↦e_(x+y), homomorphisms with e_x↦e_(h(x)), and a prescribed sum by marking e_0 in one endpoint and e_b in the other. Separate spaces for the group coordinates implement mixed divisors without enumerating their whole direct product. For the system compiler, give each slot of each tensor a separate occurrence space linked to its named space, pad smaller tensors by marked lines, and tag occurrence spaces and slots by coordinatewise multiplication and an ordered successor on the tag basis. These stabilizers fix the tags. Tag-indexed projections enforce the summands, identity links enforce repeated occurrences, and evaluation pairings enforce dual occurrences. The sum of the components on their distinct ordered triples and these fixed tagging/linking tensors form a constant-size list of tensors on two spaces. Apply the fixed-component tensor-system compiler cited above.

## Example 5. The even-order self-dual condition is sharp

Let m be an even divisor of q−1 and use the single regular block M(a,b)=aI+bJ of size e=m/2, with J a nilpotent Jordan block. Its strict endomorphism residue field is F, and the block is self-dual because J is similar to its transpose. The strict product exponent is 2e=m, so m₀=m, but the single-role exponent e is not divisible by m. The identity transporter has χ_m determinant product one. Another automorphism has label f=cI₂, column g=I and row h=cI_e for a primitive c∈F*. It has χ_m determinant product χ_m(c)^e=-1. Thus even on a self-pair there is no endpoint-only calibration for the product on this unmatched copy. This accounts for the actual order-two ambiguity excluded by the odd-order clause. ∎
-/

# Proofs

## 1. Theorem 1

Let W/ℚ be projective. 2612.00619, Theorem 2.1 over ℚ, gives a smooth hypersurface X/ℚ with F(X) ≅ W as ℚ-schemes. Fano schemes commute with base change, since they represent a functor. So for every number field K we have F(X_K) ≅ W_K, and X has a K-line iff W(K) ≠ ∅. Conversely, Λ_X = A_{F(X)} by definition. ∎

## 2. Theorem 2

Given K, compute W_K = F(X)_K. The algorithm uses only the geometry of W over ℚ̄, which does not depend on K, together with effective statements whose constants are computable from K.

**Finite W.** W(K) ≠ ∅ iff some residue field ℚ(θ) of a closed point embeds into K. This is decided by factoring the minimal polynomial of θ over K.

**dim W ≤ 1, no geometric component of genus 1.** As in row (b) of TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass, carried out over K:
- the special points are handled through their residue fields;
- components that are not geometrically irreducible over K contribute finitely many computable points;
- genus-0 components are decided by Hasse–Minkowski over K;
- for genus ≥ 2, statement 16 (uniform-in-field form) bounds the height of every K-point by an explicit function of the curve, [K:ℚ] and log|D_K|, so C(K) is computable.

No genus-one component occurs, so no oracle is needed.

**Hereditarily of general type.** RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, Theorem 2.2, computes W(K) for each K, uniformly in K (its reduction is uniform in K). ∎

## 3. Theorem 3

Let S ⊆ ℕ be c.e.-complete and p_n the n-th odd prime. Put K_p := ℚ(√p). Let φ(x; ȳ) be the formula of (UQ): for every odd prime p and x ∈ K_p, φ(x; ȳ) has a solution ȳ ∈ K_p iff x ∈ ℤ.

**The c.e. set.** T := {z ∈ ℤ_{≥1} : the squarefree part of z is p_n for some n ∈ S}. It is c.e. By DPRM there is R ∈ ℤ[z, w_1, …, w_k] with z ∈ T ⇔ ∃ w ∈ ℕ^k : R(z, w) = 0. Write natural numbers as sums of four integer squares.

**The affine ℚ-variety V.** Its unknowns are y, z, w_i, the square-root witnesses, and the auxiliary variables of φ for each integer-constrained unknown. Its equations are:
- y² = z;
- φ applied to z and to every integer witness;
- z − 1 = sum of four squares of integer-constrained unknowns;
- R(z, w) = 0, with each w_i a sum of four squares.

By (UQ), V(K_p) ≠ ∅ iff there is z ∈ T that is a square in K_p. For z ∈ ℚ^×, z is a square in K_p iff z ∈ ℚ^{×2} ∪ pℚ^{×2}. Squares have squarefree part 1, which is not prime. So V(K_p) ≠ ∅ ⇔ p = p_n with n ∈ S.

**One equation.** K_p is real, so a system g_1 = … = g_s = 0 has the same K_p-points as g = Σ g_i² = 0.

**Compactification (3′).** Apply the construction of 2612.00619, Theorem 16.1, with the base a point:
- substitute w = t/(1 − 2z²) into the equation g of V, and clear denominators;
- add the equation Σt_i² + z² + Σ_{j≤4} c_j² = 1;
- homogenize with a new coordinate b_0.

The result W is projective over ℚ. For K = K_p:
- At b_0 = 0 the sum of the squares of all the other coordinates vanishes. Under either real embedding of K this forces all of them to vanish, which is not a projective point. So W(K) has no points at infinity.
- In the chart b_0 = 1, 1 − 2z² ≠ 0 because √2 ∉ K_p for p odd. So every K-point decodes to a point of V(K).
- Conversely, let w ∈ V(K). Choose a dyadic rational z close enough to 1/√2 that t = (1 − 2z²)w is small at both real embeddings of K, as in the proof of Theorem 16.1. Then R := 1 − z² − Σt_i² is totally positive. By Siegel's theorem every totally positive element of a number field is a sum of four squares in that field, so R = Σ c_j² with c_j ∈ K. This lifts w to a point of W.

Hence W(K_p) ≠ ∅ ⇔ V(K_p) ≠ ∅ ⇔ p ∈ {p_n : n ∈ S}.

**The hypersurface.** By Theorem 1 there is a smooth hypersurface X/ℚ with Λ_X ∩ {K_p} = {K_p : p = p_n, n ∈ S}. This set is c.e.-complete. ∎

## 4. Remarks

- Without (UQ) the argument breaks at one point: forcing z ∈ ℤ, or even z ∈ ℚ, by polynomial conditions that hold uniformly in the varying field.
- The rest of the argument is unconditional and uniform over the family: the encoding of S by squarefree parts, the reduction of square classes, the compactification, and the realisation by lines.

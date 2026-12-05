import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith

namespace ProtectedMatrixRepair

open scoped InnerProductSpace

/-- An orthogonal error component vanishes when the other component uses the whole budget. -/
theorem saturated_orthogonal_error {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] (a b : V) (hperp : ⟪a, b⟫_ℝ = 0)
    (hbudget : ‖a + b‖ ≤ ‖a‖) : b = 0 := by
  have hsq := norm_add_sq_eq_norm_sq_add_norm_sq_real hperp
  have hle : ‖a + b‖ ^ 2 ≤ ‖a‖ ^ 2 := by
    nlinarith [norm_nonneg (a + b), norm_nonneg a]
  have hz : ‖b‖ = 0 := by
    nlinarith [norm_nonneg b, sq_nonneg ‖b‖]
  exact norm_eq_zero.mp hz

end ProtectedMatrixRepair

#print axioms ProtectedMatrixRepair.saturated_orthogonal_error

/-!
# Exact repair of matrix fields across a protected singular band

Let X be a compact connected CW complex, and measure fields F:X→M_n(R) in the supremum of the Euclidean operator norm. Fix 0<k<n. Suppose the k largest singular directions are separated from the others, and write E and I for the resulting rank-k right and left bundles. Put K=E⊥ and L=I⊥, and let U:E→I be the isometry in the polar decomposition of the protected block F_E. Orient each repaired field by the sign of its determinant on the ambient trivial spaces.

## An inclusive spectral-band criterion

Suppose

```
sup_X σ_(k+1)(F) < ε ≤ inf_X σ_k(F).
```

For either sign ζ, a continuous invertible G of sign ζ with ||G−F||∞≤ε exists exactly when there is a bundle isomorphism V:K→L for which U⊕V has sign ζ. The same statement holds after replacing V by its fiberwise polar isometry.

**Necessity.** In the split frames let T=P_I G|_E denote the protected block. Suppose T v=0 for a nonzero v∈E. Then Gv∈L and Fv∈I. Orthogonality and the error bound give

```
||Fv||²+||Gv||² = ||(G−F)v||² ≤ ε²||v||² ≤ ||Fv||².
```

It follows that Gv=0, impossible. Thus T is invertible, including at equality in the right inequality of the band condition. The Schur complement of T in G is a continuous bundle isomorphism S:K→L. Triangular block elimination homotopes G through invertibles to T⊕S. For 0≤t<1, the block F_E+t(T−F_E) is invertible since its perturbation has operator norm strictly below the least singular value of F_E. Its endpoint T is invertible by the inclusive argument. Polar deformation of F_E to U therefore gives sign ζ to U⊕S, and replacing S by its polar keeps the sign.

**Sufficiency.** Take V to be isometric, keep F_E, and replace the low block F_K by δV for a sufficiently small δ>0. The new field is invertible with the specified sign and its error is at most sup σ_(k+1)+δ<ε. The two off-diagonal blocks of F vanish because the right and left bundles arise from its singular directions.

## Exact criterion for variable multiples of a partial isometry

Now suppose F(x)=t(x)U(x)P_E(x), where t≥0 and E,I,U are continuous across all of X, with U still an isometry from E to I. For ε>0 put A={x:t(x)≥ε}. Assume (X,A) has the homotopy extension property, as it does for a compact semialgebraic pair. There is an invertible repair with error at most ε and determinant sign ζ if and only if there is a map Q:X→O(n) of sign ζ whose restriction to A is homotopic, within O(n), to some U⊕V_A with V_A an isometry K|_A→L|_A.

**Necessity.** On A the inclusive protected-block argument applies just as above. Block elimination, the protected homotopy and the polar map send the restriction of G to an orthogonal map U⊕V_A up to homotopy. The polar map of the global G is the required Q.

**Sufficiency.** Use homotopy extension to arrange equality Q|_A=U⊕V_A. On a neighborhood N of A the compressed block P_L Q|_K is invertible. On N let V be its polar and put Q₀=U⊕V. By continuity, shrink N so that ||Q−Q₀||<1 throughout N. The compact complement X∖N has t bounded strictly below ε. Choose δ>0 with δ<ε and t≤ε−δ on that complement, and put t'=(t−ε+δ)_+, G=t'U P_E+δQ. Outside N, t'=0 and G=δQ. Inside N, its difference from t'U P_E+δQ₀ has operator norm less than δ, while the latter has least singular value at least δ. Thus G is invertible and has the same determinant sign as Q at every point, using straight interpolation inside N. Finally 0≤t−t'≤ε−δ everywhere, hence ||G−F||∞≤ε. If A is empty one can use a constant Q and t'=0 throughout, choosing δ smaller than the uniform slack. If A is all of X, the complement constraint is vacuous.

## Exact gap examples and consequences

1. For a rank-k partial isometry (t=1), if K and L are not isomorphic, the distance to invertible fields is exactly 1 and every field at distance at most 1 is singular somewhere. The lower statement is the inclusive criterion. For each ε>1 use a sufficiently small constant invertible matrix, with error at most 1 plus its norm. When K and L are isomorphic the distance is zero. This dichotomy includes the field F(x)=x e₁ᵀ on S^m in ambient rank m+1. Here K is trivial and L=TS^m, so the gap is zero precisely on the parallelizable spheres and is otherwise 1 with nonattainment. [Bott and Milnor](https://doi.org/10.1090/S0002-9904-1958-10166-4)
2. For every even sphere S^{2a}, a≥1, take instead F(x)=xxᵀ. It is arbitrarily close to positive-determinant fields, by adding a small positive scalar times the identity. Its distance to negative-determinant fields is exactly 1, again with no negative repair at error at most 1. Indeed here K=L=TS^{2a}, U is the identity on the radial line, and an orientation-reversing automorphism of the tangent bundle would give e(TS^{2a})=−e(TS^{2a}), impossible as the Euler class integrates to 2. A sufficiently small constant negative matrix gives every error tolerance above 1. Thus arbitrarily good pointwise repair of both signs does not imply even one global negative repair at the sharp tolerance. The same argument works for any pulled-back radial projector with tangent Euler class of infinite order.
3. Every continuous real constant-corank-one matrix field on a compact base is arbitrarily close to invertible fields of either sign on each connected component. Indeed its active bundle E is isomorphic to I, so the kernel and cokernel lines have the same first Stiefel–Whitney class by the Whitney formula in the trivial ambient bundles. Real line bundles are classified by that class. Make an isometric identification, use the spectral-band criterion at every sufficiently small ε, and change one sign by negating the line identification.

The precise equality step comes from the Euclidean operator norm and uses the full field error bound, including the off-diagonal blocks. Polar deformation and bundle extension supply the global step. The theorem is a written proof. The companion Lean file checks the norm-saturation argument at the inclusive endpoint.
-/

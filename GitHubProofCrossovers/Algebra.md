# High-degree vertices in the majority levels of cubic bent functions

This note builds on [bent-function codes and designs](../BentFunctionCodesAndDesigns/README.md). Combining the exact Walsh formula there for the cubic Maiorana–McFarland family with Huang's hypercube theorem gives a quantitative statement about the geometry of every affine tilt.

Let the cube have dimension 2r with r = 3t + s ≥ 1. Let f be that explicit cubic family, let l be any linear functional on its input, and identify the input set with the cube by any bijection. The larger level of f + l contains at least 2^(r − 1) distinct vertices that each have at least ceil(sqrt(2r)) neighbors in that level. The statement includes every choice of a linear basis. A constant tilt only renames the levels.

## Proof

For a subset H of the d-cube, let B contain the vertices of H having degree at least sqrt(d) within H. If H minus B had more than half the cube, Huang's theorem applied there would give a vertex with degree at least sqrt(d) even after its deleted neighbors were removed. The vertex would belong to B. Hence |B| ≥ |H| − 2^(d − 1).

For this f, the Walsh coefficient at l is 2^r times the sign of the dual bent function at l. Adding the dual value as a constant selects the dense zero level. Its size is exactly 2^(2r − 1) + 2^(r − 1), since the difference of the two level sizes is 2^r. Inserting this size into the first inequality proves the claim. After deletion of u vertices, the same argument still gives at least 2^(r − 1) − u such vertices with their degrees measured after deletion.

The multiplicity argument applies to any Boolean function once its imbalance is known. For genuine linear cube coordinates, bent-function autocorrelation can give stronger degree information. This statement also permits arbitrary bijections and arbitrary deletions. No originality claim is made.

## Sources and formal scope

The original independent formalization of Huang's degree theorem was developed by Reid Barton, Johan Commelin, Jesse Michael Han, Chris Hughes, Robert Y. Lewis and Patrick Massot. Its repository is archived at commit 295adaf3f496166bbf97869c49de5373dd6b6d85. The Lean 4 version used here is Archive/Sensitivity.lean at mathlib4 commit db584cd6d46c92f209a44c0f1c829460d327499d, Git blob eb881605a2132f8a2d0f5dadc82dca3a168bc871. The file carries an Apache 2.0 header and defines Sensitivity.huang_degree_theorem at line 409. Inspection found no sorry, admit, axiom declaration or native_decide in that file. [Original proof repository](https://github.com/leanprover-community/lean-sensitivity/tree/295adaf3f496166bbf97869c49de5373dd6b6d85) · [Pinned Lean 4 declaration](https://github.com/leanprover-community/mathlib4/blob/db584cd6d46c92f209a44c0f1c829460d327499d/Archive/Sensitivity.lean#L409)

The local dependency is CompleteBentSupportDesignAutomorphismGroups.walsh_bentFamily in Mathproof/BentWalshTheory.lean. The crossover file imports both source modules. It states and proves huang_multiplicity and bent_majority_many in namespace BentHuangCrossover. The deletion variant follows from the displayed cardinal bound. The staged Lean file passed independent replay with the standard axioms. [Portfolio project](https://github.com/Dugongue/MathProofs/tree/0b06963d7327763d8f9e40bfe9bf0b2761188441/BentFunctionCodesAndDesigns)

## Cap sets in a rank-one tensor chart

Let k ≥ 1, let n₁,…,nₖ be nonnegative integers, put M = max nᵢ, and let a(M) be the maximum size of a progression-free subset of the vector space F₃^M. In the tensor product of the spaces F₃ ⊕ F₃^(nᵢ), consider the normalized rank-one patch

P = { (1,x₁) ⊗ ⋯ ⊗ (1,xₖ) }.

The maximum size of a progression-free subset of P is **exactly 3^(Σ nᵢ − M) a(M)**. This connects the lowest bond-dimension case of [explicit equations for tensor network varieties](../UnsolvedScienceProofTargets/01-tensor-network-unrestricted.md) with the independently formalized ternary cap-set bound.

To see why, suppose three points of P sum to zero. Read a tensor coordinate involving a single unnormalized factor. The three parameters in mode i have the form xᵢ, xᵢ + dᵢ, xᵢ − dᵢ. Reading coordinates involving modes i and j gives 2 dᵢ ⊗ dⱼ = 0. A tensor product of two nonzero vectors over a field is nonzero, so at most one dᵢ is nonzero. Conversely, a progression confined to one mode maps to a progression by multilinearity. The parametrization is injective by its single-mode coordinates.

Choose a mode of dimension M. Each fixing of the other coordinates leaves a copy of F₃^M, so at most a(M) points can be used on each such fiber. For the matching construction, independently embed each F₃^(nᵢ) linearly into F₃^M via Lᵢ, taking the identity on a largest mode. Fix a cap C of size a(M), and select exactly the parameters with Σ Lᵢ xᵢ in C. A progression in P would vary in one factor and would map to a nonconstant progression in C by injectivity of that Lᵢ. On each largest-mode fiber the sum ranges bijectively over F₃^M and hits C exactly a(M) times.

In particular this maximum is at most 3 · 3^(Σ nᵢ − M) θ^M with θ = ((3/8)^3 (207 + 33√33))^(1/3). Sander Dahmen, Johannes Hölzl and Robert Y. Lewis formalized the bound on a(M) at line 786 of src/section_13b.lean. At the pinned commit each of the six Lean source files carries an Apache 2.0 header. The only occurrence of a proof placeholder found in those sources is in a line comment in section_13a.lean. The historical Lean 3 cap-set package has a separate toolchain. The extremal formula above is a written proof. It concerns the normalized patch over F₃ and makes no claim to settle a new asymptotic cap-set exponent or the determinant partition-rank problem. [Pinned cap-set theorem](https://github.com/lean-forward/cap_set_problem/blob/095a2f18f81c551a0053f2e65806de751e438fc4/src/section_13b.lean#L786)

## Exact cap number of the full rank-one cone

For every finite field F_q with q > 2 and positive dimensions d₁,…,dₖ, let R be the set of all decomposable tensors, together with zero. Let M = max dᵢ, choose h with dₕ = M, and write

N = ∏_{i ≠ h} ((q^(dᵢ) − 1)/(q − 1)).

Write A_q(M) for the largest number of points in F_q^M with no three distinct collinear points. Then **the largest affine cap contained in R has exactly N A_q(M) points**. For q = 3 these are precisely the subsets free of nonconstant three-term progressions. This concerns the full affine cone of bond-dimension-one tensor networks.

The nonzero part of the cone splits into N disjoint punctured M-dimensional vector spaces. Index them by a choice of one projective point in every mode except h, then fix representatives in those modes and vary the h-th vector. This partition is unique since the factor lines of a nonzero pure tensor are recovered from its one-mode flattenings. Each vector space contains at most A_q(M) points of any cap. If the cap contains zero, the sum of these bounds overcounts zero N − 1 times.

For attainment take E = F_(q^M) as an M-dimensional space over F_q. Choose injections Lᵢ from every factor into E, using a vector space isomorphism in mode h. Multiplication in E gives a linear map on the tensor product

Φ(v₁ ⊗ ⋯ ⊗ vₖ) = L₁(v₁) ⋯ Lₖ(vₖ).

On each ruling, formed by fixing nonzero representatives in all but one factor, this map is injective. It is bijective on each largest-mode ruling. Choose a maximum affine cap C in E avoiding zero, which is possible by translation since q > 2 and M ≥ 1 imply a cap is a proper subset of E.

Every collinear triple of distinct points of R lies in one ruling. For a triple containing zero all three points lie on a vector line. Otherwise, take two distinct points representing different factor lines in at least two modes. In a flattening at one of those modes, both left vectors are independent and both right vectors are independent. Every linear combination with both coefficients nonzero has matrix rank two. Thus the line through them has no third point in R. When the chosen points differ projectively in at most one mode they lie in a common ruling. Consequently the preimage of C in R contains no collinear triple, since any such triple would inject into C. It meets each of the N disjoint punctured largest-mode rulings in exactly A_q(M) points.

For q = 3, the pinned cap-set theorem therefore gives the explicit upper bound 3 N θ^M. The bound concerns the maximum size in the full cone. It makes no assumption about a particular tensor parametrization or a generic chart.

## Rank-one parity-check columns

The same linear map gives an exact projective version, valid for every prime power q. Write P_q(M) for the cap number of PG(M − 1,q). The projective Segre variety of the factors contains a maximum projective cap of size **N P_q(M)**. Each largest-mode projective ruling is a disjoint copy of PG(M − 1,q), giving the upper bound. The map induced by Φ is defined everywhere on the Segre variety, maps each ruling injectively, and maps each largest-mode ruling bijectively onto PG(M − 1,q). Pulling back a maximum projective cap attains the bound because three collinear Segre points belong to a single ruling.

Equivalently, N P_q(M) is the maximum number of projectively distinct nonzero rank-one columns in a parity-check matrix such that any three or fewer columns are independent. For a nonzero associated linear code this means minimum distance at least four. No full row-rank assumption on the ambient tensor coordinates is needed. This supplies the connection to the coding results in [bent-function codes and designs](../BentFunctionCodesAndDesigns/README.md). The exact affine and projective formulas are written proofs. Their priority has not been established. Prior finite-geometry papers study caps on Segre varieties. [Classical Varieties and Caps](https://combinatorialpress.com/article/ars/Volume%20063/volume-63-paper-9.pdf)

## Bounded occupancy on affine lines

More generally, choose an integer s with 2 ≤ s < q. Replace A_q(M) by A_q(M,s), the maximum size of a subset of F_q^M meeting every affine line in at most s points. The exact maximum on the rank-one cone is N A_q(M,s). A line with more than s selected points has at least three cone points, so the entire line lies in a ruling by the flattening argument. The same Φ is injective on that ruling. Since s < q, a maximum admissible set is a proper subset of E and can be translated away from zero. The largest-mode count and the attaining pullback then apply verbatim.

The exact maximum **subject to containing zero** is 1 + N(A_q(M,s) − 1). Translate an extremal set in E to contain zero and pull it back. Zero is then the sole shared point of the N largest-mode rulings. Thus the precise cost of prescribing zero is N − 1.

The same map also preserves colorings. Take affine collinear triples as hyperedges. Every such triple in the cone maps injectively to a triple in E. The inverse of Φ restricted to a largest ruling gives a section from E into the cone. Therefore the least number of colors partitioning the cone into caps equals the least number partitioning F_q^M into caps. The projective case follows identically by projectivizing the two maps.

## Maximum dimension avoiding rational rank-one tensors

Let D = ∏ dᵢ. Over F_q, the largest dimension of a linear subspace of the ambient tensor product containing no nonzero F_q-rational pure tensor is **D − M**. Such a subspace meets a largest-mode ruling only at zero, so its dimension is at most D − M. Conversely, Φ is onto by its restriction to a largest-mode ruling. No nonzero pure tensor belongs to ker Φ, because each nonzero input factor maps to a nonzero field element and their product is nonzero. Thus ker Φ attains dimension D − M. The construction includes rank-metric spaces of matrices of minimum nonzero rank at least two in the two-factor case. The avoidance assertion is over the base field and may fail after extension to its algebraic closure.

## Lean component

The declarations below passed an independent Lean 4.33.0 kernel and transitive axiom check. The check covers the Huang multiplicity theorem and the cubic bent specialization.

- BentHuangCrossover.huang_multiplicity
- BentHuangCrossover.bent_majority_many

```lean
import Archive.Sensitivity
import Mathproof.BentWalshTheory

/-! Huang's signed-cube theorem gives high-degree vertices in the majority levels
of every linear tilt of the cubic bent family. -/

noncomputable section
open scoped BigOperators Classical
open Sensitivity BinaryQuadraticAffineLift CompleteBentSupportDesignAutomorphismGroups

namespace BentHuangCrossover

def heavy {m : ℕ} (H : Finset (Q (m+1))) : Finset (Q (m+1)) :=
  H.filter (fun x =>
    Real.sqrt (m+1) ≤ (((H : Set (Q (m+1))) ∩ x.adjacent).toFinset.card : ℝ))

private theorem card_coe_finset {α : Type*} (R : Finset α) [Fintype (R : Set α)] :
    (R : Set α).toFinset.card = R.card := by
  apply congrArg Finset.card
  ext y
  exact Set.mem_toFinset

/-- Every vertex in excess of the half-cube threshold forces a distinct
high-degree vertex in the original induced subgraph. -/
theorem huang_multiplicity {m : ℕ} (H : Finset (Q (m+1))) :
    H.card - 2^m ≤ (heavy H).card := by
  classical
  by_contra! bad
  let R := H \ heavy H
  have hsub : heavy H ⊆ H := Finset.filter_subset _ _
  have hcard : R.card + (heavy H).card = H.card :=
    Finset.card_sdiff_add_card_eq_card hsub
  obtain ⟨x, hx, hd⟩ := huang_degree_theorem (R : Set (Q (m+1))) (by
    rw [card_coe_finset]
    omega)
  have hx' : x ∈ H ∧ x ∉ heavy H := Finset.mem_sdiff.mp hx
  apply hx'.2
  apply Finset.mem_filter.mpr
  refine ⟨hx'.1, hd.trans ?_⟩
  apply Nat.cast_le.mpr
  apply Finset.card_le_card
  intro y hy
  simp only [Set.mem_toFinset] at hy ⊢
  exact ⟨(Finset.mem_sdiff.mp hy.1).1, hy.2⟩

def zeroLayer {m : ℕ} (g : Q (m+1) → F₂) : Finset (Q (m+1)) :=
  Finset.univ.filter (fun x => g x = 0)

private theorem sign_count {m : ℕ} (g : Q (m+1) → F₂) :
    (∑ x, sign (g x)) =
      2 * ((zeroLayer g).card : ℤ) - (2 : ℤ) ^ (m+1) := by
  classical
  have point (x : Q (m+1)) :
      sign (g x) = 2 * (if g x = 0 then (1:ℤ) else 0) - 1 := by
    by_cases hx : g x = 0 <;> simp [sign, hx]
  simp_rw [point]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
  simp [zeroLayer]

/-- In dimension 2(k+1), every linear tilt of the cubic Maiorana--McFarland
family has at least 2^k majority-level vertices of induced degree at least
sqrt(2(k+1)). The coordinate identification may be any bijection. -/
theorem bent_majority_many {t s k : ℕ} (hr : 3*t+s = k+1)
    (e : Q ((2*k+1)+1) ≃ V t s) (l : Module.Dual F₂ (V t s)) :
    2^k ≤ (heavy (zeroLayer (fun x =>
      bentFamily t s (e x) + l (e x) + dualFunction t s l))).card := by
  classical
  let g : Q ((2*k+1)+1) → F₂ := fun x =>
    bentFamily t s (e x) + l (e x) + dualFunction t s l
  have hs : (∑ x, sign (g x)) = (2:ℤ)^(k+1) := by
    calc
      (∑ x, sign (g x)) = ∑ v : V t s,
          sign (bentFamily t s v + l v + dualFunction t s l) :=
        e.sum_comp (fun v => sign (bentFamily t s v + l v + dualFunction t s l))
      _ = walshDual (bentFamily t s) l * sign (dualFunction t s l) := by
        simp only [sign_add (bentFamily t s _ + l _) (dualFunction t s l),
          walshDual, Finset.sum_mul]
      _ = _ := by rw [walsh_bentFamily, mul_assoc, sign_sq, mul_one, hr]
  have hc := sign_count g
  rw [hs, pow_succ (2:ℤ) k, pow_succ (2:ℤ) (2*k+1)] at hc
  have hN : 2^k + 2^(2*k+1) ≤ (zeroLayer g).card := by
    exact_mod_cast (show (2:ℤ)^k + (2:ℤ)^(2*k+1) ≤ ((zeroLayer g).card:ℤ) by omega)
  have hdeg := huang_multiplicity (zeroLayer g)
  change 2^k ≤ (heavy (zeroLayer g)).card
  omega

end BentHuangCrossover
```

## Lean component

The declarations below passed an independent Lean 4.33.0 kernel and transitive axiom check. The check covers the matrix secant criterion used in the tensor flattening argument.

- SegreLines.secant_minor
- SegreLines.secant_ruling
- SegreLines.secant_iff_ruling

```lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Push

/-! Secant lines of the rank-one matrix cone, over an arbitrary field. -/

namespace SegreLines

variable {K I J : Type*} [Field K]

/-- A rank-one matrix in coordinates, including the zero matrix. -/
def outer (u : I → K) (v : J → K) (i : I) (j : J) : K := u i * v j

/-- The Plücker coordinate of a pair of vectors at two positions. -/
def minor (u x : I → K) (i j : I) : K := u i * x j - u j * x i

private theorem zero_minors_proportional {u x : I → K} (hu : ∃ i, u i ≠ 0)
    (hm : ∀ i j, minor u x i j = 0) :
    ∃ c : K, ∀ j, x j = c * u j := by
  obtain ⟨i, hi⟩ := hu
  refine ⟨x i / u i, ?_⟩
  intro j
  have hh : u i * x j = u j * x i := sub_eq_zero.mp (hm i j)
  field_simp [hi]
  linear_combination hh

/-- Every 2-by-2 minor of a secant combination factors into the two
Plücker coordinates and its scalar coefficients. -/
theorem secant_minor (u x : I → K) (v y : J → K) (a b : K)
    (i j : I) (k l : J) :
    (a * outer u v i k + b * outer x y i k) *
        (a * outer u v j l + b * outer x y j l) -
      (a * outer u v i l + b * outer x y i l) *
        (a * outer u v j k + b * outer x y j k) =
      a * b * minor u x i j * minor v y k l := by
  unfold outer minor
  ring

/-- A secant through two nonzero rank-one matrices has a third rank-one
point with both coefficients nonzero only when the two matrices lie in
a common row or column ruling. -/
theorem secant_ruling {u x : I → K} {v y : J → K} {a b : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hu : ∃ i, u i ≠ 0) (hv : ∃ j, v j ≠ 0)
    (hr : ∃ z : I → K, ∃ w : J → K, ∀ i j,
      a * outer u v i j + b * outer x y i j = outer z w i j) :
    (∃ c : K, ∀ i, x i = c * u i) ∨ (∃ c : K, ∀ j, y j = c * v j) := by
  classical
  obtain ⟨z, w, hw⟩ := hr
  by_cases hleft : ∀ i j, minor u x i j = 0
  · exact Or.inl (zero_minors_proportional hu hleft)
  · push_neg at hleft
    obtain ⟨i, j, hij⟩ := hleft
    right
    apply zero_minors_proportional hv
    intro k l
    have h := secant_minor u x v y a b i j k l
    simp only [hw] at h
    unfold outer at h
    have hz : a * b * minor u x i j * minor v y k l = 0 := by
      rw [← h]
      ring
    exact (mul_eq_zero.mp hz).resolve_left (mul_ne_zero (mul_ne_zero ha hb) hij)

/-- The compatibility with a ruling is sufficient as well. -/
theorem secant_iff_ruling {u x : I → K} {v y : J → K} {a b : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hu : ∃ i, u i ≠ 0) (hv : ∃ j, v j ≠ 0) :
    (∃ z : I → K, ∃ w : J → K, ∀ i j,
      a * outer u v i j + b * outer x y i j = outer z w i j) ↔
    (∃ c : K, ∀ i, x i = c * u i) ∨ (∃ c : K, ∀ j, y j = c * v j) := by
  constructor
  · exact secant_ruling ha hb hu hv
  · rintro (⟨c, hc⟩ | ⟨c, hc⟩)
    · refine ⟨u, fun j => a * v j + (b*c) * y j, ?_⟩
      intro i j
      simp only [outer, hc i]
      ring
    · refine ⟨fun i => a * u i + (b*c) * x i, v, ?_⟩
      intro i j
      simp only [outer, hc j]
      ring

end SegreLines
```

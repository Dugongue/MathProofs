import Mathproof.H10NumberFields.R7DProp314
import Mathlib.Order.Partition.Finpartition

/-!
# `Gap_TYZ` split into a refereed analytic statement and Smith's identity

`Gap_TYZ` (bordered Monsky determinant `≠ 0` ⇒ `ord_{s=1} L(E_l, s) ≤ 1`) is v1 Theorem 3.7 minus the
root number. It is the composite of two different kinds of statement:

* `Gap_TYZ5a` — **Tian–Yuan–Zhang, first genus sum**: for squarefree `l ≡ 5 (mod 8)`, if the genus
  sum `T_5a(l) = Σ_π Π_{B∈π} g(d_B)` (set partitions `π` of the primes of `l` into one block with
  `d_B ≡ 5` and blocks with `d_B ≡ 1 (mod 8)`; `g(d) = #2Cl(ℚ(√−d)) mod 2`) is odd, then
  `ord_{s=1} L(E_l, s) ≤ 1`. Source: Y. Tian, X. Yuan, S.-W. Zhang, Asian J. Math. 21 (2017)
  721–774, Theorem 1.4 (arXiv 1411.4728v1 Theorem 1.2), **first sum** ("`2^{−ρ(n)}𝓛(n)` is even
  only if the first sum is ≡ 0"), with `𝓛(n) ≠ 0 ⇔ ord ≤ 1` (TYZ §1). Peer-reviewed. The known
  defect of that theorem (Deicyde/diophantine-z-q, `docs/research/nt-tyz.md` §1.2–1.4: the
  sentence "all `d_i > 1`" makes the *second* sum false for `n = 26565, 33117`) does not touch the
  first sum: for `n ≡ 5` the first sum always contains the partition `{n}` with `d₀ = n > 1`, so the
  literal reading and the correct reading A agree. Caveat: TYZ's printed proof of Thm 3.5(2) passes
  through Proposition 3.4, whose proof is a sketch; a complete proof of both brackets for
  `n ≡ 5 (mod 8)`, bypassing Prop 3.4, is Deicyde's Proposition N (nt-tyz §4; unrefereed, two
  reviews). Here `g` is written by Rédei's formulas in the Legendre bits (`redeiG`, copied from
  Deicyde, Apache-2.0); the identification with `#2Cl(ℚ(√−d)) mod 2` is Rédei, J. reine angew.
  Math. 171 (1934) (peer-reviewed; proved in Lean v4.35 by Deicyde, `RouteK.Redei.redeiFormula`).
* `Gap_Smith5a` — **Smith's determinant identity, row 5(a)**: `det [[M₁, w], [wᵀ, 0]] = T_5a(l)` in
  `𝔽₂`. Source: A. Smith, arXiv 1603.08479, Theorem 2.2, Table 2 row 5(a) (**unrefereed**); proved
  directly in arXiv 2611.16130v1 Appendix A (**unrefereed**). A purely combinatorial identity over
  `𝔽₂` (matrix-tree type); Deicyde proved the analogous row 5(b) identity in Lean
  (`det_M5b_eq_T5b`, ~7k lines).

`gap_TYZ_of_5a : Gap_TYZ5a → Gap_Smith5a → Gap_TYZ`. Hand check at Example 3.13 (`l = 21`):
`T_5a(21) = g(21) = 1` (`Cl(ℚ(√−21)) ≅ (ℤ/2)²`; Rédei: `y(B) = 0`, `κ_3 = A_{7,3} = 1`) and the
bordered determinant is `1` (`bord_det_ne_zero`, `N(21)` spanned by `((1,0),(1,0))`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R7D

open Matrix Finset

section Redei

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The Laplacian of the bits `a` on `U` (copied from Deicyde, `RouteK/Rank5b/Sec3/Defs.lean`,
Apache-2.0): `L_ij = a_ij` (`i ≠ j`), `L_ii = Σ_{k ∈ U, k ≠ i} a_ik`. -/
def lapl (a : ι → ι → ZMod 2) (U : Finset ι) : Matrix ι ι (ZMod 2) := fun i j =>
  if i = j then ∑ k ∈ U.erase i, a i k else a i j

/-- `κ_ρ(B) = det L_B[B∖ρ, B∖ρ]` (Deicyde, Apache-2.0). -/
noncomputable def kappa (a : ι → ι → ZMod 2) (B : Finset ι) (ρ : ι) : ZMod 2 :=
  ((lapl a B).submatrix (fun x : ↥(B.erase ρ) => (x : ι)) (fun x : ↥(B.erase ρ) => (x : ι))).det

/-- **Rédei's `g(B) = #2Cl(ℚ(√−d_B)) mod 2`** in the bits (Deicyde, Apache-2.0; Rédei 1934). -/
noncomputable def redeiG (a : ι → ι → ZMod 2) (y z : ι → ZMod 2) (B : Finset ι) : ZMod 2 :=
  if ∑ i ∈ B, y i = 1 then ∑ ρ ∈ B, y ρ * kappa a B ρ else ∑ ρ ∈ B, z ρ * kappa a B ρ

/-- Row 5(a): exactly one block of class 5 (`(y(B), z(B)) = (0, 1)`), all other blocks of class 1. -/
def Admissible5a (y z : ι → ZMod 2) (P : Finpartition (Finset.univ : Finset ι)) : Prop :=
  (P.parts.filter fun B => ∑ i ∈ B, z i = 1).card = 1 ∧ ∀ B ∈ P.parts, ∑ i ∈ B, y i = 0

instance (y z : ι → ZMod 2) (P : Finpartition (Finset.univ : Finset ι)) :
    Decidable (Admissible5a y z P) := by
  unfold Admissible5a; infer_instance

end Redei

/-- **The first genus sum of TYZ for `n ≡ 5 (mod 8)`**: `T_5a(l) = Σ_π Π_{B∈π} g(d_B)`. -/
noncomputable def T5a (l : ℕ) : ZMod 2 :=
  ∑ P : Finpartition (Finset.univ : Finset l.primeFactors),
    if Admissible5a (yv l.primeFactors) (zv l.primeFactors) P then
      ∏ B ∈ P.parts, redeiG (fun q r : l.primeFactors => lbit q r) (yv l.primeFactors)
        (zv l.primeFactors) B
    else 0

/-- **Gap (Tian–Yuan–Zhang, first genus sum; peer-reviewed).** See the module docstring. -/
def Gap_TYZ5a : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → T5a l = 1 → AnalyticOrderLeOne (curveE l)

/-- **Gap (Smith's identity, row 5(a); unrefereed: arXiv 1603.08479 Thm 2.2, arXiv 2611.16130v1
App. A).** Elementary combinatorics over `𝔽₂`. -/
def Gap_Smith5a : Prop :=
  ∀ l : ℕ, l % 8 = 5 → Squarefree l → (bord l.primeFactors).det = T5a l

theorem zmod2_eq_one_of_ne_zero {x : ZMod 2} (h : x ≠ 0) : x = 1 := by
  revert x h; decide

/-- `Gap_TYZ` from TYZ (first sum) and Smith's identity. -/
theorem gap_TYZ_of_5a (gT : Gap_TYZ5a) (gS : Gap_Smith5a) : Gap_TYZ := by
  intro l h5 hsq hdet
  apply gT l h5 hsq
  rw [← gS l h5 hsq]
  exact zmod2_eq_one_of_ne_zero hdet

end R7D
end H10NumberFields

#print axioms H10NumberFields.R7D.gap_TYZ_of_5a

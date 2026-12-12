import Mathproof.ManinKPFinal
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# One potentially missing multiple of a primitive quadratic target

The degree spectra in the Manin marked sphere construction motivate the
question for integral quadratic images. The inversion problem of Bullo,
Cortés, Lewis and Martínez also appears in the Open Math repository
kolinhuang0427/open-math-results at 313fcff443d5470f67193aefae7e4f8baecf1ca0,
target bullo-math0204068-quadratic-surjectivity.

Take the diagonal Q of an integral bilinear map. Its symmetrization has
diagonal 2Q. At first coordinate one the slack is forced to vanish.
At each first coordinate at least two, four squares allow slack one,
so the entire remaining output space is covered. This is an arithmetic
statement about polynomial images.
-/

namespace ManinBilinear.Ray

abbrev Rows (S : RawSystem) (p : ℕ) := Fin S.length → Fin p → ℤ

abbrev Space (S : RawSystem) (m n p : ℕ) :=
  (ℤ × ℤ × ℤ × ℤ) × ℤ × (Fin (variableBound S) → Fin m → ℤ) ×
    (Fin (variableBound S) → Fin n → ℤ) × Rows S p

variable {m n p : ℕ}
  (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
  (S : RawSystem)

private theorem extend_add {d k : ℕ} (x y : Fin k → Fin d → ℤ) (i : ℕ) :
    extendAssignment (x + y) i = extendAssignment x i + extendAssignment y i := by
  by_cases h : i < k <;> simp [extendAssignment, h]

def cross (x y : Space S m n p) : ℤ × Rows S p :=
  (x.1.1 * y.1.1 + x.1.2.1 * y.1.2.1 + x.1.2.2.1 * y.1.2.2.1 +
    x.1.2.2.2 * y.1.2.2.2 + 2 * x.2.1 * y.2.1, fun i =>
    evalTerms B (extendAssignment x.2.2.1) (extendAssignment y.2.2.2.1) (S.get i).1 +
      x.2.1 • y.2.2.2.2 i)

private theorem cross_left (x y z : Space S m n p) :
    cross B S (x + y) z = cross B S x z + cross B S y z := by
  apply Prod.ext
  · simp only [cross, Prod.fst_add, Prod.snd_add]
    ring
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, LinearMap.add_apply, smul_add, List.sum_map_add,
      add_smul]
    exact add_add_add_comm _ _ _ _

private theorem cross_right (x y z : Space S m n p) :
    cross B S x (y + z) = cross B S x y + cross B S x z := by
  apply Prod.ext
  · simp only [cross, Prod.fst_add, Prod.snd_add]
    ring
  · funext i
    simp only [cross, Prod.fst_add, Prod.snd_add, Pi.add_apply, evalTerms,
      extend_add, map_add, smul_add, List.sum_map_add]
    exact add_add_add_comm _ _ _ _

private def paired : Space S m n p →ₗ[ℤ] Space S m n p →ₗ[ℤ] (ℤ × Rows S p) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (cross B S x) (cross_right B S x)).toIntLinearMap)
    (fun x y => LinearMap.ext fun z => cross_left B S x y z)).toIntLinearMap

def form : Space S m n p →ₗ[ℤ] Space S m n p →ₗ[ℤ] (ℤ × Rows S p) :=
  paired B S + (paired B S).flip

theorem symmetric (x y : Space S m n p) : form B S x y = form B S y x := by
  change cross B S x y + cross B S y x = cross B S y x + cross B S x y
  exact add_comm _ _

theorem diagonal (x : Space S m n p) :
    form B S x x = cross B S x x + cross B S x x := rfl

def Q (x : Space S m n p) := cross B S x x

def goalVector (S : RawSystem) (p : ℕ) : ℤ × Rows S p :=
  (1, fun i => rhsVector (S.get i).2)

private theorem anchor (x : Space S m n p) :
    (Q B S x).1 = x.1.1^2 + x.1.2.1^2 + x.1.2.2.1^2 + x.1.2.2.2^2 + 2 * x.2.1^2 := by
  simp only [Q, cross]
  ring

theorem first_layer :
    (∃ x, Q B S x = goalVector S p) ↔ rawSat B S := by
  rw [rawSat_iff_finiteAssignment]
  constructor
  · rintro ⟨x, hx⟩
    have ha : (Q B S x).1 = 1 := congrArg Prod.fst hx
    rw [anchor] at ha
    have he : x.2.1 = 0 := by
      by_contra h
      have hp : 0 < x.2.1 ^ 2 := sq_pos_of_ne_zero h
      have ht : 1 ≤ x.2.1 ^ 2 := by omega
      linarith [sq_nonneg x.1.1, sq_nonneg x.1.2.1, sq_nonneg x.1.2.2.1, sq_nonneg x.1.2.2.2]
    refine ⟨x.2.2.1, x.2.2.2.1, ?_⟩
    intro e h
    obtain ⟨i, rfl⟩ := List.mem_iff_get.mp h
    have hi := congrFun (congrArg Prod.snd hx) i
    simpa only [Q, cross, goalVector, he, zero_smul, add_zero] using hi
  · rintro ⟨u,v,h⟩
    refine ⟨((1,0,0,0),0,u,v,0), ?_⟩
    apply Prod.ext
    · rfl
    · funext i
      simpa only [Q, cross, goalVector, zero_smul, add_zero] using h _ (List.get_mem S i)

theorem full_layer (k : ℤ) (hk : 2 ≤ k) (y : Rows S p) :
    ∃ x, Q B S x = (k,y) := by
  obtain ⟨a,b,c,d,he⟩ := Nat.sum_four_squares (k-2).toNat
  have hh : (a : ℤ)^2 + (b : ℤ)^2 + (c : ℤ)^2 + (d : ℤ)^2 = k - 2 := by
    rw [← Int.toNat_of_nonneg (show 0 ≤ k - 2 by omega)]
    exact_mod_cast he
  refine ⟨((a,b,c,d),1,0,0,y), ?_⟩
  apply Prod.ext
  · rw [anchor]
    simp only
    linarith
  · have hz (i : ℕ) :
        extendAssignment (0 : Fin (variableBound S) → Fin m → ℤ) i = 0 := by
      simp [extendAssignment]
    funext i
    simp [Q, cross, evalTerms, hz]

theorem spectrum (k : ℤ) :
    (∃ x, Q B S x = k • goalVector S p) ↔ 0 ≤ k ∧ (k = 1 → rawSat B S) := by
  constructor
  · rintro ⟨x, hx⟩
    constructor
    · have e : (Q B S x).1 = k := by
        rw [hx]
        simp [goalVector]
      rw [anchor] at e
      linarith [sq_nonneg x.1.1, sq_nonneg x.1.2.1, sq_nonneg x.1.2.2.1,
        sq_nonneg x.1.2.2.2, sq_nonneg x.2.1]
    · rintro rfl
      exact (first_layer B S).mp ⟨x, by simpa using hx⟩
  · rintro ⟨hk,h⟩
    by_cases h0 : k = 0
    · subst k
      exact ⟨0, by change paired B S 0 0 = _; simp⟩
    by_cases h1 : k = 1
    · subst k
      simpa using (first_layer B S).mpr (h rfl)
    · simpa [goalVector] using full_layer B S k (by omega) (k • (goalVector S p).2)

/-- The homogeneous system Q(x) = d²v has precisely the two possible
degree sets occurring in the marked sphere problem. -/
theorem degree_spectrum (d : ℤ) :
    (∃ x, Q B S x = d ^ 2 • goalVector S p) ↔
      (d ≠ 1 ∧ d ≠ -1) ∨ rawSat B S := by
  rw [spectrum]
  have hu : d ^ 2 = 1 ↔ d = 1 ∨ d = -1 := sq_eq_one_iff
  have h := sq_nonneg d
  tauto

theorem every_modulus (q : ℤ) (hq : 0 < q) :
    ∃ x, q ∣ (Q B S x).1 - 1 ∧ (Q B S x).2 = (goalVector S p).2 := by
  obtain ⟨x,hx⟩ := full_layer B S (q+1) (by omega) (goalVector S p).2
  exact ⟨x, by simp [hx], by rw [hx]⟩

theorem all_multiples_iff :
    (∀ k : ℤ, 0 ≤ k → ∃ x, Q B S x = k • goalVector S p) ↔ rawSat B S := by
  exact ⟨fun h => ((spectrum B S 1).mp (h 1 (by decide))).2 rfl,
    fun h k hk => (spectrum B S k).mpr ⟨hk, fun _ => h⟩⟩

theorem ray_undecidable (φ : Center (reduced B) →+* ℤ) :
    ¬ ComputablePred (fun A : RawSystem =>
      ∀ k : ℤ, 0 ≤ k → ∃ x, Q B A x = k • goalVector A p) := by
  intro hd
  exact manin_bilinear_of_center_integer_quotient B φ
    (hd.of_eq fun A => all_multiples_iff B A)

end ManinBilinear.Ray

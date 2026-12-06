import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.Tactic.Abel
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Data.Fintype.BigOperators

/-!
# Vertex-cover compilation of quadratic systems

Orient each product toward a vertex of a cover. Only the selected variables
require left copies, while the right side carries all source variables.

The graph optimization in this construction is due to Hansen–Jaumard,
*Reduction of indefinite quadratic programs to bilinear programs* (1992),
https://doi.org/10.1007/BF00121301. The unit and copy rows below give
homogeneous bilinear equations and preserve source assignments over every
commutative ring.
-/

namespace VertexCoverCompilation

abbrev LinearTerm (n : ℕ) := ℤ × Fin n
abbrev QuadraticTerm (n : ℕ) := ℤ × Fin n × Fin n

structure Equation (n : ℕ) where
  linear : List (LinearTerm n)
  quadratic : List (QuadraticTerm n)
  rhs : ℤ

abbrev System (n : ℕ) := List (Equation n)

def Covered {n : ℕ} (C : Finset (Fin n)) (e : Equation n) : Prop :=
  ∀ t ∈ e.quadratic, t.2.1 ∈ C ∨ t.2.2 ∈ C

instance {n : ℕ} (C : Finset (Fin n)) (e : Equation n) : Decidable (Covered C e) := by
  unfold Covered
  infer_instance

def Covers {n : ℕ} (C : Finset (Fin n)) (S : System n) : Prop :=
  ∀ e ∈ S, Covered C e

instance {n : ℕ} (C : Finset (Fin n)) (S : System n) : Decidable (Covers C S) := by
  unfold Covers
  infer_instance

abbrev Left {n : ℕ} (C : Finset (Fin n)) := Option {i : Fin n // i ∈ C}
abbrev Right (n : ℕ) := Option (Fin n)

/-- Coefficient, left coordinate, and right coordinate. -/
abbrev BilinearTerm (L K : Type*) := ℤ × L × K

structure BilinearRow (L K : Type*) where
  terms : List (BilinearTerm L K)
  rhs : ℤ

def orient {n : ℕ} {C : Finset (Fin n)} (t : QuadraticTerm n)
    (h : t.2.1 ∈ C ∨ t.2.2 ∈ C) : BilinearTerm (Left C) (Right n) :=
  if h₁ : t.2.1 ∈ C then
    (t.1, some ⟨t.2.1, h₁⟩, some t.2.2)
  else
    (t.1, some ⟨t.2.2, h.resolve_left h₁⟩, some t.2.1)

def BilinearRow.unit {n : ℕ} (C : Finset (Fin n)) : BilinearRow (Left C) (Right n) :=
  ⟨[(1, none, none)], 1⟩

def BilinearRow.copy {n : ℕ} {C : Finset (Fin n)} (i : {i : Fin n // i ∈ C}) :
    BilinearRow (Left C) (Right n) :=
  ⟨[(1, some i, none), (-1, none, some i.val)], 0⟩

def compileEquation {n : ℕ} {C : Finset (Fin n)} (e : Equation n) (h : Covered C e) :
    BilinearRow (Left C) (Right n) :=
  ⟨(e.linear.map fun t => (t.1, none, some t.2)) ++
    (e.quadratic.attach.map fun t => orient t.val (h _ t.property)), e.rhs⟩

private def selected {n : ℕ} (C : Finset (Fin n)) : List {i : Fin n // i ∈ C} :=
  ((List.finRange n).filter (fun i => decide (i ∈ C))).pmap
    (fun i hi => ⟨i, hi⟩) (fun _ hi => of_decide_eq_true (List.mem_filter.mp hi).2)

private theorem mem_selected {n : ℕ} {C : Finset (Fin n)} (i : {i : Fin n // i ∈ C}) :
    i ∈ selected C := by
  unfold selected
  have hi : i.val ∈ (List.finRange n).filter (fun j => decide (j ∈ C)) := by simp [i.property]
  exact List.mem_pmap.mpr ⟨i.val, hi, Subtype.ext rfl⟩

private theorem selected_length {n : ℕ} (C : Finset (Fin n)) : (selected C).length = C.card := by
  unfold selected
  rw [List.length_pmap, ← List.toFinset_card_of_nodup ((List.nodup_finRange n).filter _)]
  congr 1
  ext i
  simp

def compile {n : ℕ} {C : Finset (Fin n)} (S : System n) (h : Covers C S) :
    List (BilinearRow (Left C) (Right n)) :=
  BilinearRow.unit C ::
    (((selected C).map BilinearRow.copy) ++
    (S.attach.map fun e => compileEquation e.val (h _ e.property)))

section Semantics

variable {R : Type*} [CommRing R]

def Equation.Holds {n : ℕ} (e : Equation n) (x : Fin n → R) : Prop :=
  (e.linear.map fun t => (t.1 : R) * x t.2).sum +
    (e.quadratic.map fun t => (t.1 : R) * (x t.2.1 * x t.2.2)).sum = (e.rhs : R)

def BilinearRow.Holds {L K : Type*} (e : BilinearRow L K) (u : L → R) (v : K → R) : Prop :=
  (e.terms.map fun t => (t.1 : R) * (u t.2.1 * v t.2.2)).sum = (e.rhs : R)

theorem unit_iff {n : ℕ} {C : Finset (Fin n)} (u : Left C → R) (v : Right n → R) :
    (BilinearRow.unit C).Holds u v ↔ u none * v none = 1 := by
  simp [BilinearRow.unit, BilinearRow.Holds]

theorem copy_iff {n : ℕ} {C : Finset (Fin n)} (u : Left C → R) (v : Right n → R)
    (i : {i : Fin n // i ∈ C}) :
    (BilinearRow.copy i).Holds u v ↔ u (some i) * v none = u none * v (some i.val) := by
  simp [BilinearRow.copy, BilinearRow.Holds, ← sub_eq_add_neg, sub_eq_zero]

def decode {n : ℕ} {C : Finset (Fin n)} (u : Left C → R) (v : Right n → R) :
    Fin n → R :=
  fun i => u none * v (some i)

private theorem transported_mul {n : ℕ} {C : Finset (Fin n)}
    (u : Left C → R) (v : Right n → R) (hu : u none * v none = 1)
    (hc : ∀ i : {i : Fin n // i ∈ C}, u (some i) * v none = decode u v i.val)
    (i : {i : Fin n // i ∈ C}) (j : Fin n) :
    u (some i) * v (some j) = decode u v i.val * decode u v j := by
  rw [← hc i]
  unfold decode
  calc
    _ = (u none * v none) * (u (some i) * v (some j)) := by rw [hu, one_mul]
    _ = _ := by ring

private theorem eval_orient {n : ℕ} {C : Finset (Fin n)}
    (u : Left C → R) (v : Right n → R) (hu : u none * v none = 1)
    (hc : ∀ i : {i : Fin n // i ∈ C}, u (some i) * v none = decode u v i.val)
    (t : QuadraticTerm n) (h : t.2.1 ∈ C ∨ t.2.2 ∈ C) :
    let b := orient t h
    (b.1 : R) * (u b.2.1 * v b.2.2) =
      (t.1 : R) * (decode u v t.2.1 * decode u v t.2.2) := by
  by_cases h₁ : t.2.1 ∈ C
  · simp only [orient, dif_pos h₁]
    rw [transported_mul _ _ hu hc ⟨t.2.1, h₁⟩]
  · simp only [orient, dif_neg h₁]
    rw [transported_mul _ _ hu hc ⟨t.2.2, h.resolve_left h₁⟩, mul_comm (decode u v t.2.2)]

theorem compileEquation_iff {n : ℕ} {C : Finset (Fin n)}
    (u : Left C → R) (v : Right n → R) (hu : u none * v none = 1)
    (hc : ∀ i : {i : Fin n // i ∈ C}, u (some i) * v none = decode u v i.val)
    (e : Equation n) (h : Covered C e) :
    (compileEquation e h).Holds u v ↔ e.Holds (decode u v) := by
  unfold BilinearRow.Holds compileEquation Equation.Holds
  simp only [List.map_append, List.sum_append, List.map_map]
  have hterm :
      (e.quadratic.attach.map ((fun t : BilinearTerm (Left C) (Right n) =>
        (t.1 : R) * (u t.2.1 * v t.2.2)) ∘ (fun t => orient t.val (h _ t.property)))) =
      e.quadratic.map (fun t => (t.1 : R) * (decode u v t.2.1 * decode u v t.2.2)) := by
    calc
      _ = e.quadratic.attach.map (fun t =>
          (t.val.1 : R) * (decode u v t.val.2.1 * decode u v t.val.2.2)) := by
        apply List.map_congr_left
        intro t _
        exact eval_orient u v hu hc t.val (h _ t.property)
      _ = _ := List.attach_map_val (f := fun t : QuadraticTerm n =>
        (t.1 : R) * (decode u v t.2.1 * decode u v t.2.2))
  rw [hterm]
  rfl

/-- The compiled rows lift each source assignment and recover it exactly by
anchor normalization. The proof works over every commutative ring. -/
theorem compile_fibre {n : ℕ} {C : Finset (Fin n)} (S : System n) (h : Covers C S)
    (x : Fin n → R) :
    (∀ e ∈ S, e.Holds x) ↔
      ∃ (u : Left C → R) (v : Right n → R),
        decode u v = x ∧ ∀ e ∈ compile S h, e.Holds u v := by
  constructor
  · intro hx
    let u : Left C → R := fun i => i.elim 1 (fun j => x j.val)
    let v : Right n → R := fun i => i.elim 1 x
    have hu : u none * v none = 1 := by simp [u, v]
    have he : decode u v = x := by funext i; simp [decode, u, v]
    have hc (i : {i : Fin n // i ∈ C}) : u (some i) * v none = decode u v i.val := by
      simp [he, u, v]
    refine ⟨u, v, he, ?_⟩
    intro e hm
    simp only [compile, List.mem_cons, List.mem_append, List.mem_map] at hm
    rcases hm with rfl | ⟨i, _, rfl⟩ | ⟨e, _, rfl⟩
    · exact (unit_iff _ _).2 hu
    · exact (copy_iff _ _ _).2 (hc i)
    · apply (compileEquation_iff u v hu hc e.val (h _ e.property)).2
      rw [he]
      exact hx e.val e.property
  · rintro ⟨u, v, he, hy⟩
    have hu : u none * v none = 1 := (unit_iff _ _).1
      (hy _ (by simp [compile]))
    have hc (i : {i : Fin n // i ∈ C}) : u (some i) * v none = decode u v i.val := by
      apply (copy_iff _ _ _).1
      apply hy
      exact List.mem_cons_of_mem _ (List.mem_append_left _
        (List.mem_map.mpr ⟨i, mem_selected i, rfl⟩))
    intro e hm
    have hc' := (compileEquation_iff u v hu hc e (h e hm)).1
      (hy _ (List.mem_cons_of_mem _ (List.mem_append_right _
        (List.mem_map.mpr ⟨⟨e, hm⟩, List.mem_attach _ _, rfl⟩))))
    simpa only [he] using hc'

end Semantics

theorem left_card {n : ℕ} (C : Finset (Fin n)) :
    Fintype.card (Left C) = C.card + 1 := by
  rw [Fintype.card_option, Fintype.card_coe]

theorem compile_size {n : ℕ} {C : Finset (Fin n)} (S : System n) (h : Covers C S) :
    Fintype.card (Left C) = C.card + 1 ∧ Fintype.card (Right n) = n + 1 ∧
      (compile S h).length = S.length + C.card + 1 := by
  simp [compile, selected_length, Fintype.card_coe, Nat.add_comm]

private def subsets {α : Type*} [DecidableEq α] : List α → List (Finset α)
  | [] => [∅]
  | a :: l => subsets l ++ (subsets l).map (insert a)

private theorem mem_subsets {α : Type*} [DecidableEq α] {l : List α} {C : Finset α}
    (h : C ⊆ l.toFinset) : C ∈ subsets l := by
  induction l generalizing C with
  | nil =>
    have h₀ : C = ∅ := Finset.eq_empty_of_forall_notMem fun i hi => by simpa using h hi
    simp [h₀, subsets]
  | cons a l ih =>
    rw [subsets, List.mem_append]
    by_cases ha : a ∈ C
    · right
      exact List.mem_map.mpr ⟨C.erase a, ih (by
        intro i hi
        have hi' := h (Finset.mem_of_mem_erase hi)
        simpa [Finset.notMem_erase a, (Finset.mem_erase.mp hi).1] using hi'),
        Finset.insert_erase ha⟩
    · left
      apply ih
      intro i hi
      have hi' := h hi
      have hia : i ≠ a := fun he => ha (he ▸ hi)
      simpa [hia] using hi'

private def better {n : ℕ} (S : System n) (C D : Finset (Fin n)) : Finset (Fin n) :=
  if Covers C S ∧ C.card ≤ D.card then C else D

private theorem better_covers {n : ℕ} {S : System n} {C D : Finset (Fin n)}
    (hD : Covers D S) : Covers (better S C D) S := by
  unfold better
  split
  next h => exact h.1
  next => exact hD

private theorem better_le_right {n : ℕ} (S : System n) (C D : Finset (Fin n)) :
    (better S C D).card ≤ D.card := by
  unfold better
  split
  next h => exact h.2
  next => exact le_rfl

private theorem better_le_left {n : ℕ} {S : System n} {C D : Finset (Fin n)}
    (hC : Covers C S) : (better S C D).card ≤ C.card := by
  unfold better
  split
  next => exact le_rfl
  next h => exact le_of_lt (Nat.lt_of_not_ge (fun h' => h ⟨hC, h'⟩))

private theorem fold_covers {n : ℕ} {S : System n} {D : Finset (Fin n)}
    (l : List (Finset (Fin n))) (hD : Covers D S) :
    Covers (l.foldr (better S) D) S := by
  induction l with
  | nil => exact hD
  | cons C l ih => exact better_covers ih

private theorem fold_le {n : ℕ} {S : System n} {C D : Finset (Fin n)}
    {l : List (Finset (Fin n))} (hm : C ∈ l) (hC : Covers C S) :
    (l.foldr (better S) D).card ≤ C.card := by
  induction l with
  | nil => simp at hm
  | cons E l ih =>
    rcases List.mem_cons.mp hm with rfl | hm
    · exact better_le_left hC
    · exact (better_le_right S E _).trans (ih hm)

/-- Exhaustively select a smallest vertex cover of the product support graph. -/
def minimumCover {n : ℕ} (S : System n) : Finset (Fin n) :=
  (subsets (List.finRange n)).foldr (better S) Finset.univ

theorem minimumCover_covers {n : ℕ} (S : System n) : Covers (minimumCover S) S :=
  fold_covers _ (fun _ _ _ _ => Or.inl (Finset.mem_univ _))

theorem minimumCover_minimal {n : ℕ} (S : System n) (C : Finset (Fin n)) (hC : Covers C S) :
    (minimumCover S).card ≤ C.card :=
  fold_le (mem_subsets fun i _ => List.mem_toFinset.mpr (List.mem_finRange i)) hC

def synthesize {n : ℕ} (S : System n) :
    (C : Finset (Fin n)) × List (BilinearRow (Left C) (Right n)) :=
  ⟨minimumCover S, compile S (minimumCover_covers S)⟩

/-- The executable synthesis result is correct on every source fibre and
minimizes the number of left slots among the vertex-cover compilers. -/
theorem synthesize_spec {n : ℕ} {R : Type*} [CommRing R] (S : System n) :
    let T := synthesize S
    (∀ x : Fin n → R, (∀ e ∈ S, e.Holds x) ↔
      ∃ (u : Left T.1 → R) (v : Right n → R),
        decode u v = x ∧ ∀ e ∈ T.2, e.Holds u v) ∧
    Fintype.card (Right n) = n + 1 ∧
    T.2.length = S.length + Fintype.card (Left T.1) ∧
    ∀ C, Covers C S → Fintype.card (Left T.1) ≤ Fintype.card (Left C) := by
  have hz := compile_size S (minimumCover_covers S)
  refine ⟨compile_fibre S (minimumCover_covers S), hz.2.1, ?_, ?_⟩
  · change (compile S (minimumCover_covers S)).length = S.length + Fintype.card (Left (minimumCover S))
    rw [hz.1, hz.2.2, Nat.add_assoc]
  · intro C hC
    change Fintype.card (Left (minimumCover S)) ≤ Fintype.card (Left C)
    rw [left_card, left_card]
    exact Nat.add_le_add_right (minimumCover_minimal S C hC) 1

theorem synthesize_solvable {n : ℕ} {R : Type*} [CommRing R] (S : System n) :
    (∃ x : Fin n → R, ∀ e ∈ S, e.Holds x) ↔
    ∃ (u : Left (synthesize S).1 → R) (v : Right n → R),
      ∀ e ∈ (synthesize S).2, e.Holds u v := by
  have hf (x : Fin n → R) := compile_fibre S (minimumCover_covers S) x
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨u, v, _, huv⟩ := (hf x).1 hx
    exact ⟨u, v, huv⟩
  · rintro ⟨u, v, huv⟩
    exact ⟨decode u v, (hf (decode u v)).2 ⟨u, v, rfl, huv⟩⟩

/-- A family where the optimized left dimension is two for every nonempty star. -/
def star (n : ℕ) : System (n + 1) :=
  (List.finRange n).map fun j => ⟨[], [(1, 0, j.succ)], 0⟩

theorem star_cover {n : ℕ} (hn : 0 < n) : (minimumCover (star n)).card = 1 := by
  apply le_antisymm
  · simpa using minimumCover_minimal (star n) {0} (by
      intro e he t ht
      obtain ⟨j, _, rfl⟩ := List.mem_map.mp he
      obtain rfl := List.mem_singleton.mp ht
      exact Or.inl (by simp))
  · let j : Fin n := ⟨0, hn⟩
    have hx := minimumCover_covers (star n) ⟨[], [(1, 0, j.succ)], 0⟩
      (List.mem_map.mpr ⟨j, List.mem_finRange _, rfl⟩)
      (1, 0, j.succ) (List.mem_singleton.mpr rfl)
    rcases hx with h | h
    · exact Finset.card_pos.mpr ⟨0, h⟩
    · exact Finset.card_pos.mpr ⟨j.succ, h⟩

theorem star_left_width {n : ℕ} (hn : 0 < n) :
    Fintype.card (Left (synthesize (star n)).1) = 2 := by
  change Fintype.card (Left (minimumCover (star n))) = 2
  rw [left_card, star_cover hn]

end VertexCoverCompilation

/-!
# Removing linearly dependent differentials in a two-stage exterior algebra

Over an even polynomial coefficient algebra, a two-stage Sullivan presentation
with odd generators of a common degree has the form of an exterior algebra
with differential given by contraction. A relation between differential rows
gives a triangular change of odd generators and a split inclusion of the
algebra on the retained generators.
-/

namespace TwoStageSullivan

variable {R M N : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]

/-- The Koszul differential as contraction on an exterior algebra. -/
def differential (d : Module.Dual R M) : ExteriorAlgebra R M →ₗ[R] ExteriorAlgebra R M :=
  CliffordAlgebra.contractLeft (Q := (0 : QuadraticForm R M)) d

@[simp] theorem differential_squared (d : Module.Dual R M) (x : ExteriorAlgebra R M) :
    differential d (differential d x) = 0 :=
  CliffordAlgebra.contractLeft_contractLeft _ _

@[simp] theorem differential_algebraMap (d : Module.Dual R M) (r : R) :
    differential d (algebraMap R (ExteriorAlgebra R M) r) = 0 :=
  CliffordAlgebra.contractLeft_algebraMap _ _ _

@[simp] theorem differential_generator (d : Module.Dual R M) (m : M) :
    differential d (ExteriorAlgebra.ι R m) = algebraMap R (ExteriorAlgebra R M) (d m) :=
  CliffordAlgebra.contractLeft_ι _ _ _

theorem differential_generator_mul (d : Module.Dual R M) (m : M) (x : ExteriorAlgebra R M) :
    differential d (ExteriorAlgebra.ι R m * x) =
      d m • x - ExteriorAlgebra.ι R m * differential d x :=
  CliffordAlgebra.contractLeft_ι_mul _ _ _

/-- The signed product rule for arbitrary elements, with the grade involution
supplying the sign on the left factor. -/
theorem differential_mul (d : Module.Dual R M) (x y : ExteriorAlgebra R M) :
    differential d (x * y) = differential d x * y +
      CliffordAlgebra.involute (Q := (0 : QuadraticForm R M)) x * differential d y := by
  induction x using CliffordAlgebra.left_induction with
  | algebraMap r =>
      rw [← Algebra.smul_def, map_smul, differential_algebraMap, zero_mul, zero_add,
        AlgHom.commutes, Algebra.smul_def]
  | add x z hx hz =>
      simp only [add_mul, map_add, hx, hz]
      abel
  | ι_mul x m hx =>
      change differential d ((ExteriorAlgebra.ι R m * x) * y) = _
      rw [mul_assoc, differential_generator_mul, hx, differential_generator_mul,
        map_mul, CliffordAlgebra.involute_ι, neg_mul, sub_mul, Algebra.smul_mul_assoc]
      rw [mul_add, ← mul_assoc, ← mul_assoc, neg_mul]
      abel

/-- A linear map on odd generators extends to a map commuting with their differentials. -/
theorem differential_natural (f : M →ₗ[R] N) (d : Module.Dual R N)
    (x : ExteriorAlgebra R M) :
    differential d (ExteriorAlgebra.map f x) =
      ExteriorAlgebra.map f (differential (d.comp f) x) := by
  induction x using CliffordAlgebra.left_induction with
  | algebraMap r => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | ι_mul x m hx =>
      change differential d (ExteriorAlgebra.map f (ExteriorAlgebra.ι R m * x)) = _
      simp only [map_mul, ExteriorAlgebra.map_apply_ι, differential_generator_mul,
        map_sub, map_smul, LinearMap.comp_apply, hx]

/-- The change of variables `(m,n) ↦ (m + f n,n)`, with inverse given by subtraction. -/
def shear (f : N →ₗ[R] M) : (M × N) ≃ₗ[R] (M × N) where
  toFun p := (p.1 + f p.2, p.2)
  invFun p := (p.1 - f p.2, p.2)
  left_inv p := by simp
  right_inv p := by simp
  map_add' p q := by
    apply Prod.ext
    · simp only [Prod.fst_add, Prod.snd_add, map_add]
      abel
    · rfl
  map_smul' c p := by simp [smul_add]

/-- Differential after eliminating dependence between odd-generator rows. -/
def splitDifferential (d : Module.Dual R M) : Module.Dual R (M × N) :=
  d.comp (LinearMap.fst R M N)

/-- Input differential with extra rows obtained from the kept rows by `f`. -/
def originalDifferential (d : Module.Dual R M) (f : N →ₗ[R] M) : Module.Dual R (M × N) :=
  (splitDifferential d).comp (shear f).toLinearMap

/-- Extend an invertible linear generator substitution to the full exterior algebra. -/
def exteriorEquiv (f : M ≃ₗ[R] N) : ExteriorAlgebra R M ≃ₐ[R] ExteriorAlgebra R N :=
  AlgEquiv.ofAlgHom (ExteriorAlgebra.map f.toLinearMap)
    (ExteriorAlgebra.map f.symm.toLinearMap)
    (by
      rw [ExteriorAlgebra.map_comp_map, ← ExteriorAlgebra.map_id]
      congr 1
      exact LinearMap.ext fun m => f.apply_symm_apply m)
    (by
      rw [ExteriorAlgebra.map_comp_map, ← ExteriorAlgebra.map_id]
      congr 1
      exact LinearMap.ext fun m => f.symm_apply_apply m)

@[simp] theorem exteriorEquiv_apply (f : M ≃ₗ[R] N) (x : ExteriorAlgebra R M) :
    exteriorEquiv f x = ExteriorAlgebra.map f.toLinearMap x := rfl

/-- Subtracting the row dependencies turns all discarded differentials into zero,
via an isomorphism of the full differential algebras. -/
theorem shear_commutes_differential (d : Module.Dual R M) (f : N →ₗ[R] M)
    (x : ExteriorAlgebra R (M × N)) :
    differential (splitDifferential d) (exteriorEquiv (shear f) x) =
      exteriorEquiv (shear f) (differential (originalDifferential d f) x) :=
  differential_natural (shear f).toLinearMap (splitDifferential d) x

@[simp] theorem splitDifferential_closed (d : Module.Dual R M) (n : N) :
    differential (splitDifferential d) (ExteriorAlgebra.ι R ((0 : M), n)) = 0 := by
  simp [splitDifferential]

/-- The split model maps to the algebra on the kept generators by zeroing the closed ones. -/
def discard : ExteriorAlgebra R (M × N) →ₐ[R] ExteriorAlgebra R M :=
  ExteriorAlgebra.map (LinearMap.fst R M N)

/-- Include the kept generators in the split model. -/
def keep : ExteriorAlgebra R M →ₐ[R] ExteriorAlgebra R (M × N) :=
  ExteriorAlgebra.map (LinearMap.inl R M N)

@[simp] theorem discard_keep (x : ExteriorAlgebra R M) :
    discard (keep (N := N) x) = x := by
  have hc : (LinearMap.fst R M N).comp (LinearMap.inl R M N) = LinearMap.id := by
    ext m
    rfl
  change ((ExteriorAlgebra.map _).comp (ExteriorAlgebra.map _)) x = x
  rw [ExteriorAlgebra.map_comp_map, hc, ExteriorAlgebra.map_id, AlgHom.id_apply]

theorem discard_commutes_differential (d : Module.Dual R M) (x : ExteriorAlgebra R (M × N)) :
    differential d (discard x) = discard (differential (splitDifferential d) x) :=
  differential_natural (LinearMap.fst R M N) d x

theorem keep_commutes_differential (d : Module.Dual R M) (x : ExteriorAlgebra R M) :
    differential (splitDifferential (N := N) d) (keep x) = keep (differential d x) := by
  have hc : (splitDifferential (N := N) d).comp (LinearMap.inl R M N) = d := by
    ext m
    rfl
  simpa only [keep, hc] using
    differential_natural (LinearMap.inl R M N) (splitDifferential d) x

variable {A : Type*} [Ring A] [Algebra R A]

/-- A point over the chosen coefficient homomorphism with zero target differential. -/
def HasPoint (d : Module.Dual R M) : Prop :=
  ∃ g : ExteriorAlgebra R M →ₐ[R] A, ∀ x, g (differential d x) = 0

/-- A point exists precisely when the specialized differential vanishes on every
odd-generator row. The point in the reverse direction sends all odd generators to zero. -/
theorem hasPoint_iff_rows (d : Module.Dual R M) :
    HasPoint (A := A) d ↔ ∀ m, algebraMap R A (d m) = 0 := by
  constructor
  · rintro ⟨g, hg⟩ m
    simpa only [differential_generator, AlgHom.commutes] using hg (ExteriorAlgebra.ι R m)
  · intro h
    let g : ExteriorAlgebra R M →ₐ[R] A :=
      ExteriorAlgebra.lift R ⟨(0 : M →ₗ[R] A), fun _ => by simp⟩
    refine ⟨g, fun x => ?_⟩
    induction x using CliffordAlgebra.left_induction with
    | algebraMap r => simp
    | add x y hx hy => simp only [map_add, hx, hy, add_zero]
    | ι_mul x m hx =>
        change g (differential d (ExteriorAlgebra.ι R m * x)) = 0
        rw [differential_generator_mul]
        simp only [map_sub, map_mul, hx, mul_zero, sub_zero,
          Algebra.smul_def, AlgHom.commutes, h m, zero_mul]

/-- The retained equations have exactly the same existence semantics after every
coefficient specialization into a zero-differential algebra. -/
theorem hasPoint_original_iff (d : Module.Dual R M) (f : N →ₗ[R] M) :
    HasPoint (A := A) (originalDifferential d f) ↔ HasPoint (A := A) d := by
  let e := exteriorEquiv (shear f)
  have he (x : ExteriorAlgebra R (M × N)) :
      differential (splitDifferential d) (e x) = e (differential (originalDifferential d f) x) :=
    shear_commutes_differential d f x
  have hei (x : ExteriorAlgebra R (M × N)) :
      differential (originalDifferential d f) (e.symm x) =
        e.symm (differential (splitDifferential d) x) := by
    apply e.injective
    simpa only [AlgEquiv.apply_symm_apply] using (he (e.symm x)).symm
  constructor
  · rintro ⟨g, hg⟩
    refine ⟨g.comp (e.symm.toAlgHom.comp keep), fun x => ?_⟩
    change g (e.symm (keep (differential d x))) = 0
    rw [← keep_commutes_differential, ← hei]
    exact hg _
  · rintro ⟨g, hg⟩
    refine ⟨g.comp (discard.comp e.toAlgHom), fun x => ?_⟩
    change g (discard (e (differential (originalDifferential d f) x))) = 0
    rw [← he, ← discard_commutes_differential]
    exact hg _

/-- Changes of odd generators preserve each exterior word length. -/
theorem exteriorMap_mem_exteriorPower (f : M →ₗ[R] N) {k : ℕ}
    {x : ExteriorAlgebra R M} (hx : x ∈ ⋀[R]^k M) :
    ExteriorAlgebra.map f x ∈ ⋀[R]^k N := by
  rw [← ExteriorAlgebra.ιMulti_span_fixedDegree] at hx
  induction hx using Submodule.span_induction with
  | mem x h =>
      obtain ⟨v, rfl⟩ := h
      rw [ExteriorAlgebra.map_apply_ιMulti]
      exact ExteriorAlgebra.ιMulti_range R k ⟨_, rfl⟩
  | zero => simp
  | add x y _ _ hx hy =>
      simpa only [map_add] using Submodule.add_mem _ hx hy
  | smul c x _ hx =>
      simpa only [map_smul] using Submodule.smul_mem _ c hx

namespace Bilinear

open scoped BigOperators

variable {S I J O : Type*} [CommRing S]

abbrev Coeff (S I J : Type*) [CommRing S] := MvPolynomial (Option (I ⊕ J)) S

/-- A quadratic monomial with both of its factors recorded. -/
structure Term (S I J : Type*) where
  coefficient : S
  left : Option (I ⊕ J)
  right : Option (I ⊕ J)

/-- Homogenize the right-hand side with a separate even variable, evaluated at one. -/
def compileRow (b : I → J → S) (rhs : S) : ((I × J) ⊕ Unit) → Term S I J
  | .inl (i, j) => ⟨b i j, some (.inl i), some (.inr j)⟩
  | .inr _ => ⟨-rhs, none, none⟩

/-- Coordinates of the specialization, including the homogenizing variable. -/
def coordinates (x : I → S) (y : J → S) : Option (I ⊕ J) → S
  | none => 1
  | some (.inl i) => x i
  | some (.inr j) => y j

def Term.evaluate (t : Term S I J) (x : I → S) (y : J → S) : S :=
  t.coefficient * coordinates x y t.left * coordinates x y t.right

noncomputable def Term.interpret (t : Term S I J) : Coeff S I J :=
  MvPolynomial.C t.coefficient * MvPolynomial.X t.left * MvPolynomial.X t.right

variable [Fintype I] [Fintype J]

/-- Compute the residual of the compiled monomial table. -/
def executeRow (code : ((I × J) ⊕ Unit) → Term S I J) (x : I → S) (y : J → S) : S :=
  ∑ k, (code k).evaluate x y

theorem executeRow_eq (b : I → J → S) (rhs : S) (x : I → S) (y : J → S) :
    executeRow (compileRow b rhs) x y = (∑ i, ∑ j, b i j * x i * y j) - rhs := by
  rw [executeRow, Fintype.sum_sum_type, Fintype.sum_prod_type]
  simp [compileRow, Term.evaluate, coordinates, sub_eq_add_neg]

noncomputable def row (b : O → I → J → S) (rhs : O → S) (o : O) : Coeff S I J :=
  ∑ k, (compileRow (b o) (rhs o) k).interpret

/-- These are decomposable differentials of cohomological degree four when
polynomial variables have degree two. -/
theorem row_homogeneous (b : O → I → J → S) (rhs : O → S) (o : O) :
    (row b rhs o).IsHomogeneous 2 := by
  unfold row
  apply MvPolynomial.IsHomogeneous.sum
  intro k _
  exact (MvPolynomial.isHomogeneous_C_mul_X _ _).mul (MvPolynomial.isHomogeneous_X _ _)

theorem eval_row (b : O → I → J → S) (rhs : O → S) (o : O) (x : I → S) (y : J → S) :
    MvPolynomial.eval (coordinates x y) (row b rhs o) =
      (∑ i, ∑ j, b o i j * x i * y j) - rhs o := by
  rw [← executeRow_eq]
  simp [row, executeRow, Term.evaluate, Term.interpret, map_sum]

variable [Fintype O]

/-- Extend the compiled rows to the free module of odd generators. -/
noncomputable def rowDifferential (b : O → I → J → S) (rhs : O → S) :
    Module.Dual (Coeff S I J) (O → Coeff S I J) where
  toFun z := ∑ o, z o * row b rhs o
  map_add' z w := by
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
  map_smul' c z := by
    change (∑ o, (c * z o) * row b rhs o) = c * ∑ o, z o * row b rhs o
    simp only [Finset.mul_sum, mul_assoc]

/-- A specialization extends to a point of the compiled differential algebra
exactly when its coordinates solve the original bilinear system. -/
theorem hasPoint_iff_bilinear [DecidableEq O] (b : O → I → J → S) (rhs : O → S)
    (x : I → S) (y : J → S) :
    letI := (MvPolynomial.eval (coordinates x y)).toAlgebra
    HasPoint (A := S) (rowDifferential b rhs) ↔
      ∀ o, (∑ i, ∑ j, b o i j * x i * y j) = rhs o := by
  let _ : Algebra (Coeff S I J) S := (MvPolynomial.eval (coordinates x y)).toAlgebra
  rw [hasPoint_iff_rows]
  change (∀ z, MvPolynomial.eval (coordinates x y) (rowDifferential b rhs z) = 0) ↔ _
  constructor
  · intro h o
    specialize h (fun a => if a = o then 1 else 0)
    have hr : rowDifferential b rhs (fun a => if a = o then 1 else 0) = row b rhs o := by
      simp [rowDifferential, ite_mul]
    rw [hr, eval_row, sub_eq_zero] at h
    exact h
  · intro h z
    simp [rowDifferential, map_sum, eval_row, h]

/-- Boolean verification of a proposed assignment to the compiled table. -/
def checkAssignment [DecidableEq S] (b : O → I → J → S) (rhs : O → S)
    (x : I → S) (y : J → S) : Bool :=
  decide (∀ o, executeRow (compileRow (b o) (rhs o)) x y = 0)

/-- A passing finite check is equivalent to the existence of the associated
algebra point over this specialization. -/
theorem checkAssignment_correct [DecidableEq S] [DecidableEq O]
    (b : O → I → J → S) (rhs : O → S) (x : I → S) (y : J → S) :
    letI := (MvPolynomial.eval (coordinates x y)).toAlgebra
    checkAssignment b rhs x y = true ↔ HasPoint (A := S) (rowDifferential b rhs) := by
  rw [hasPoint_iff_bilinear]
  simp [checkAssignment, executeRow_eq, sub_eq_zero]

example : checkAssignment (I := Unit) (J := Unit) (O := Unit)
    (fun _ _ _ => (3 : ℤ)) (fun _ => -24) (fun _ => -2) (fun _ => 4) = true := by
  decide

end Bilinear

end TwoStageSullivan
namespace QuadraticToKoszul

open VertexCoverCompilation
open scoped BigOperators

variable {R L K : Type*} [CommRing R] [Fintype L] [Fintype K]
  [DecidableEq L] [DecidableEq K]

/-- Collect the coefficients of all terms with the same ordered pair of indices. -/
def table (ts : List (BilinearTerm L K)) (i : L) (j : K) : R :=
  (ts.map fun t => if t.2.1 = i ∧ t.2.2 = j then (t.1 : R) else 0).sum

theorem sum_table (ts : List (BilinearTerm L K)) (u : L → R) (v : K → R) :
    (∑ i, ∑ j, table ts i j * u i * v j) =
      (ts.map fun t => (t.1 : R) * (u t.2.1 * v t.2.2)).sum := by
  induction ts with
  | nil => simp [table]
  | cons t ts ih =>
    have hs : (∑ i, ∑ j, (if t.2.1 = i ∧ t.2.2 = j then (t.1 : R) else 0) *
          u i * v j) = (t.1 : R) * (u t.2.1 * v t.2.2) := by
      simp [ite_and, ite_mul, mul_assoc, eq_comm]
    simp only [table, List.map_cons, List.sum_cons, add_mul, Finset.sum_add_distrib] at ih ⊢
    rw [hs, ih]

abbrev Rows {n : ℕ} (S : System n) := Fin (synthesize S).2.length

/-- The homogeneous Koszul presentation's points over the chosen two lists of
coordinate values, with the extra homogenizing coordinate evaluated at one. -/
def CompiledPoint {n : ℕ} (S : System n)
    (u : Left (synthesize S).1 → R) (v : Right n → R) : Prop :=
  let b := fun (o : Rows S) => table ((synthesize S).2.get o).terms
  let rhs := fun (o : Rows S) => (((synthesize S).2.get o).rhs : R)
  letI := (MvPolynomial.eval (TwoStageSullivan.Bilinear.coordinates u v)).toAlgebra
  TwoStageSullivan.HasPoint (A := R) (TwoStageSullivan.Bilinear.rowDifferential b rhs)

/-- The chosen minimum-cover bilinear compiler and the homogeneous Koszul
compiler compose, preserving every source fibre over every commutative ring. -/
theorem compiled_point_fibre {n : ℕ} (S : System n) (x : Fin n → R) :
    (∀ e ∈ S, e.Holds x) ↔
      ∃ (u : Left (synthesize S).1 → R) (v : Right n → R),
        decode u v = x ∧ CompiledPoint S u v := by
  rw [(synthesize_spec S (R := R)).1 x]
  have hpoint (u : Left (synthesize S).1 → R) (v : Right n → R) :
      CompiledPoint S u v ↔ ∀ e ∈ (synthesize S).2, e.Holds u v := by
    unfold CompiledPoint
    rw [TwoStageSullivan.Bilinear.hasPoint_iff_bilinear]
    simp only [sum_table, BilinearRow.Holds, List.mem_iff_get]
    constructor
    · intro h e he
      obtain ⟨o, rfl⟩ := he
      exact h o
    · intro h o
      exact h _ ⟨o, rfl⟩
  simp only [hpoint]

/-- Executable data for the degree-two even and degree-three odd presentation.
Integer entries are the coefficients of the homogeneous differential rows. -/
structure DifferentialTable (n : ℕ) where
  cover : Finset (Fin n)
  numRows : ℕ
  coeff : Fin numRows → Left cover → Right n → ℤ
  rhs : Fin numRows → ℤ

def emit {n : ℕ} (S : System n) : DifferentialTable n :=
  ⟨(synthesize S).1, (synthesize S).2.length,
    fun o => table ((synthesize S).2.get o).terms,
    fun o => ((synthesize S).2.get o).rhs⟩

def DifferentialTable.Point {n : ℕ} (T : DifferentialTable n)
    (u : Left T.cover → ℤ) (v : Right n → ℤ) : Prop :=
  letI := (MvPolynomial.eval (TwoStageSullivan.Bilinear.coordinates u v)).toAlgebra
  TwoStageSullivan.HasPoint (A := ℤ) (TwoStageSullivan.Bilinear.rowDifferential T.coeff T.rhs)

def Correct {n : ℕ} (S : System n) (T : DifferentialTable n) : Prop :=
  ∀ x : Fin n → ℤ, (∀ e ∈ S, e.Holds x) ↔
    ∃ (u : Left T.cover → ℤ) (v : Right n → ℤ), decode u v = x ∧ T.Point u v

theorem emit_correct {n : ℕ} (S : System n) : Correct S (emit S) :=
  fun x => compiled_point_fibre S x

/-- The compiler returns its finite data and the proof of its fibre semantics. -/
def certifiedEmit {n : ℕ} (S : System n) : {T : DifferentialTable n // Correct S T} :=
  ⟨emit S, emit_correct S⟩

theorem emitted_count_star (n : ℕ) (hn : 0 < n) :
    Fintype.card (Left (certifiedEmit (star n)).val.cover) = 2 ∧
    (certifiedEmit (star n)).val.numRows = n + 2 := by
  have hw := star_left_width hn
  refine ⟨hw, ?_⟩
  change (synthesize (star n)).2.length = n + 2
  rw [(synthesize_spec (R := ℤ) (star n)).2.2.1, hw]
  simp [VertexCoverCompilation.star]

theorem reflected_star_example :
    (certifiedEmit (star 4)).val.numRows = 6 := by decide +kernel

end QuadraticToKoszul

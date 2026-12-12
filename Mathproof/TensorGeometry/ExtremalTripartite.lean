import Mathlib.LinearAlgebra.Matrix.Rank

/-!
# Diagonal extraction from a tripartite support

A three-site filter can preserve the joint label even when matrix
flattenings give no saving. We use the diagonal slice rank argument of
Tao. The field need not be infinite. A vector of maximal support in a
kernel suffices, since any nonzero kernel vector vanishing there would
increase its support.
-/

namespace TripartiteFilter

open Finset Matrix Module

variable {U A B C K : Type} [Fintype U] [Fintype A] [Fintype B] [Fintype C] [Field K]

private theorem support_witness (M : Matrix A U K) :
    ∃ w : U → K, M *ᵥ w = 0 ∧ Fintype.card U ≤
      Fintype.card A + Nat.card {i // w i ≠ 0} := by
  classical
  let V := LinearMap.ker M.mulVecLin
  let supp (w : V) : Finset U := univ.filter fun i => w.val i ≠ 0
  let S := (Set.toFinite (Set.range supp)).toFinset
  have mem (w : V) : supp w ∈ S := by
    simp only [S, Set.Finite.mem_toFinset]
    exact ⟨w, rfl⟩
  obtain ⟨s, hs, hmax⟩ := S.exists_max_image Finset.card ⟨_, mem 0⟩
  simp only [S, Set.Finite.mem_toFinset] at hs
  obtain ⟨w, rfl⟩ := hs
  let res : V →ₗ[K] (↥(supp w) → K) :=
    (LinearMap.funLeft K K Subtype.val).comp V.subtype
  have inj : Function.Injective res := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro v hv
    have zero (i : U) (hi : i ∈ supp w) : v.val i = 0 :=
      congrFun hv ⟨i, hi⟩
    have sub : supp w ⊆ supp (w + v) := by
      intro i hi
      have hw := (mem_filter.mp hi).2
      exact mem_filter.mpr ⟨mem_univ _, show w.val i + v.val i ≠ 0 by rwa [zero i hi, add_zero]⟩
    have eq := Finset.eq_of_subset_of_card_le sub (hmax _ (mem (w + v)))
    apply Subtype.ext
    funext i
    by_cases hi : i ∈ supp w
    · exact zero i hi
    · have hn : i ∉ supp (w + v) := by rwa [← eq]
      simp [supp] at hi hn
      simpa [hi] using hn
  refine ⟨w.val, w.property, ?_⟩
  have h := LinearMap.finrank_le_finrank_of_injective inj
  rw [finrank_pi, Fintype.card_coe] at h
  have hn := M.mulVecLin.finrank_range_add_finrank_ker
  rw [finrank_pi] at hn
  rw [← hn, Nat.card_eq_fintype_card, Fintype.card_subtype]
  exact Nat.add_le_add M.rank_le_card_height h

/-- An equality label of size N shared across three sites needs at least
N slices in total, even if different slices split off different sites. -/
theorem diagonal_slices [DecidableEq U] (a : A → U → K) (r : A → U → U → K)
    (b : B → U → K) (s : B → U → U → K) (c : C → U → K) (t : C → U → U → K)
    (eq : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      (∑ l, a l i * r l j k) + (∑ l, b l j * s l i k) + ∑ l, c l k * t l i j) :
    Fintype.card U ≤ Fintype.card A + (Fintype.card B + Fintype.card C) := by
  classical
  obtain ⟨w, hw, size⟩ := support_witness (Matrix.of a)
  let L : Matrix U (B ⊕ C) K := Matrix.of fun j z =>
    Sum.elim (fun l => b l j) (fun l => ∑ i, w i * t l i j) z
  let R : Matrix (B ⊕ C) U K := Matrix.of fun z k =>
    Sum.elim (fun l => ∑ i, w i * s l i k) (fun l => c l k) z
  have fact : Matrix.diagonal w = L * R := by
    ext j k
    have kill : (∑ i, w i * ∑ l, a l i * r l j k) = 0 := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_eq_zero fun l _ => ?_
      have ha : ∑ i, a l i * w i = 0 := congrFun hw l
      simp_rw [← mul_assoc, mul_comm (w _) (a l _), ← Finset.sum_mul, ha, zero_mul]
    have left : (∑ i, w i * (if i = j ∧ j = k then (1 : K) else 0)) =
        Matrix.diagonal w j k := by
      by_cases h : j = k
      · subst k
        simp
      · simp [h]
    rw [← left]
    simp only [eq, mul_add, Finset.sum_add_distrib, kill, zero_add, Matrix.mul_apply,
      Fintype.sum_sum_type, L, R, Matrix.of_apply, Sum.elim_inl, Sum.elim_inr]
    congr 1
    · simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun l _ =>
        Finset.sum_congr rfl fun i _ => mul_left_comm _ _ _
    · simp only [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun i _ => ?_
      rw [mul_assoc, mul_comm (c l k) (t l i j)]
  have h := (Matrix.rank_mul_le_left L R).trans L.rank_le_card_width
  rw [← fact, Matrix.rank_diagonal, Fintype.card_sum] at h
  rw [Nat.card_eq_fintype_card] at size
  exact size.trans (Nat.add_le_add_left h _)

variable {T X Y Z : Type} [Fintype T]

private lemma regroup [DecidableEq X] (p : T → X) (S : Finset X) (f : X → K) (g : T → K) :
    (∑ a : S, f a.val * ∑ l, if p l = a.val then g l else 0) =
      ∑ l, if p l ∈ S then f (p l) * g l else 0 := by
  rw [Finset.sum_coe_sort S (fun a => f a * ∑ l, if p l = a then g l else 0)]
  simp only [Finset.mul_sum, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun l _ => Finset.sum_ite_eq S (p l) (fun a => f a * g l)

/-- A tripartite tensor support is a list of triples (p, q, r). If a
local linear filter extracts an equality label, every vertex cover of
the support has size at least the number of labels. Repeated triples
are allowed. Weights can be absorbed into the local vectors whenever
one label determines the weight. -/
theorem support_cover [DecidableEq U] (p : T → X) (q : T → Y) (r : T → Z)
    (P : Finset X) (Q : Finset Y) (R : Finset Z)
    (cover : ∀ l, p l ∈ P ∨ q l ∈ Q ∨ r l ∈ R)
    (f : X → U → K) (g : Y → U → K) (h : Z → U → K)
    (diag : ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
      ∑ l, f (p l) i * (g (q l) j * h (r l) k)) :
    Fintype.card U ≤ P.card + (Q.card + R.card) := by
  classical
  let A (a : P) (j k : U) :=
    ∑ l, if p l = a.val then g (q l) j * h (r l) k else 0
  let B (a : Q) (i k : U) :=
    ∑ l, if q l = a.val then
      (if p l ∈ P then 0 else f (p l) i * h (r l) k) else 0
  let C (a : R) (i j : U) :=
    ∑ l, if r l = a.val then
      (if p l ∈ P ∨ q l ∈ Q then 0 else f (p l) i * g (q l) j) else 0
  rw [← Fintype.card_coe P, ← Fintype.card_coe Q, ← Fintype.card_coe R]
  refine diagonal_slices (fun a : P => f a.val) A (fun a : Q => g a.val) B
    (fun a : R => h a.val) C ?_
  intro i j k
  dsimp only [A, B, C]
  rw [diag, regroup p P (fun a => f a i) (fun l => g (q l) j * h (r l) k),
    regroup q Q (fun a => g a j) (fun l => if p l ∈ P then 0 else f (p l) i * h (r l) k),
    regroup r R (fun a => h a k)
      (fun l => if p l ∈ P ∨ q l ∈ Q then 0 else f (p l) i * g (q l) j),
    ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun l _ => ?_
  by_cases hp : p l ∈ P
  · simp [hp]
  by_cases hq : q l ∈ Q
  · simp [hp, hq, mul_left_comm]
  have hr := ((cover l).resolve_left hp).resolve_left hq
  simp [hp, hq, hr, mul_comm, mul_left_comm]

end TripartiteFilter

#print axioms TripartiteFilter.diagonal_slices
#print axioms TripartiteFilter.support_cover

import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Lean.Elab.Tactic.Omega

/-!
# Divisor classes of a cyclic graph

The full integral divisor class is determined by total degree and by the
sum of the vertex labels weighted by their divisor coefficients, modulo the
cycle length. This includes the two-edge cycle on two vertices.
-/

open scoped BigOperators

namespace ManinWave5

variable (N : ℕ) [NeZero N]

abbrev Divisor (N : ℕ) := ZMod N → ℤ

def vertex (j : ZMod N) : Divisor N := fun i => if i = j then 1 else 0

def firing (j : ZMod N) : Divisor N :=
  vertex N j + vertex N j - vertex N (j - 1) - vertex N (j + 1)

def principal : AddSubgroup (Divisor N) :=
  AddSubgroup.closure (Set.range (firing N))

abbrev Picard := Divisor N ⧸ principal N

def cls : Divisor N →+ Picard N := QuotientAddGroup.mk' (principal N)

def degree : Divisor N →+ ℤ where
  toFun D := ∑ i, D i
  map_zero' := by simp
  map_add' D E := by simp [Finset.sum_add_distrib]

def moment : Divisor N →+ ZMod N where
  toFun D := ∑ i, (D i : ZMod N) * i
  map_zero' := by simp
  map_add' D E := by simp [add_mul, Finset.sum_add_distrib]

@[simp] theorem degree_vertex (j : ZMod N) : degree N (vertex N j) = 1 := by
  simp [degree, vertex]

@[simp] theorem moment_vertex (j : ZMod N) : moment N (vertex N j) = j := by
  simp [moment, vertex, apply_ite, one_mul, zero_mul]

def invariant : Divisor N →+ ℤ × ZMod N := (degree N).prod (moment N)

theorem principal_le_ker : principal N ≤ (invariant N).ker := by
  rw [principal, AddSubgroup.closure_le]
  rintro _ ⟨j, rfl⟩
  change (degree N (firing N j), moment N (firing N j)) = (0, 0)
  simp [firing]

omit [NeZero N] in
theorem class_firing (j : ZMod N) : cls N (firing N j) = 0 := by
  exact (QuotientAddGroup.eq_zero_iff (firing N j)).mpr (AddSubgroup.subset_closure ⟨j, rfl⟩)

def atVertex (j : ZMod N) : Picard N := cls N (vertex N j)
def step : Picard N := atVertex N 1 - atVertex N 0

omit [NeZero N] in
theorem atVertex_succ_succ (k : ℕ) :
    atVertex N (↑(k + 2) : ZMod N) =
      atVertex N (↑(k + 1) : ZMod N) + atVertex N (↑(k + 1) : ZMod N) -
        atVertex N (k : ZMod N) := by
  have h := class_firing N (↑(k + 1) : ZMod N)
  rw [firing, map_sub, map_sub, map_add] at h
  change atVertex N _ + atVertex N _ - atVertex N _ - atVertex N _ = 0 at h
  simp only [Nat.cast_add, Nat.cast_one, add_sub_cancel_right] at h ⊢
  have hk : (k : ZMod N) + (2 : ℕ) = (k : ZMod N) + 1 + 1 := by ring
  rw [hk]
  exact (sub_eq_zero.mp h).symm

omit [NeZero N] in
theorem atVertex_cast (k : ℕ) :
    atVertex N (k : ZMod N) = atVertex N 0 + k • step N := by
  induction k using Nat.twoStepInduction with
  | zero => simp
  | one => simp [step]
  | more k ih₀ ih₁ =>
    rw [atVertex_succ_succ N k, ih₁, ih₀]
    simp only [show k + 2 = (k + 1) + 1 by omega, add_nsmul, one_nsmul]
    abel

omit [NeZero N] in
theorem cycle_step_torsion : N • step N = 0 := by
  have h := atVertex_cast N N
  rw [ZMod.natCast_self] at h
  exact add_left_cancel (show atVertex N 0 + N • step N = atVertex N 0 + 0 by simpa using h.symm)

theorem sum_vertices (D : Divisor N) :
    (∑ i, D i • vertex N i) = D := by
  classical
  ext i
  rw [Finset.sum_apply]
  change (∑ j, D j • (if i = j then (1 : ℤ) else 0)) = D i
  simp


/-- The integral Laplacian, expressed by its firing columns. -/
def laplacian : Divisor N →+ Divisor N where
  toFun D := ∑ j, D j • firing N j
  map_zero' := by simp
  map_add' D E := by
    change (∑ j, (D j + E j) • firing N j) = _
    simp only [add_zsmul, Finset.sum_add_distrib]

@[simp] theorem laplacian_vertex (i : ZMod N) :
    laplacian N (vertex N i) = firing N i := by
  change (∑ j, (if j = i then (1 : ℤ) else 0) • firing N j) = _
  simp [ite_smul]

/-- The cyclic column presentation equals the image of the integral
Laplacian, as in the divisor description of the graph Jacobian. -/
theorem principal_eq_range_laplacian : principal N = (laplacian N).range := by
  apply le_antisymm
  · rw [principal, AddSubgroup.closure_le]
    rintro _ ⟨j, rfl⟩
    exact ⟨vertex N j, laplacian_vertex N j⟩
  · rintro _ ⟨D, rfl⟩
    change (∑ j, D j • firing N j) ∈ principal N
    apply AddSubgroup.sum_mem
    intro j _
    have hj : firing N j ∈ principal N :=
      AddSubgroup.subset_closure (Set.mem_range_self j)
    exact (principal N).zsmul_mem hj (D j)

theorem class_expand (D : Divisor N) :
    cls N D = degree N D • atVertex N 0 +
      (∑ i : ZMod N, D i * (i.val : ℤ)) • step N := by
  have h (i : ZMod N) : atVertex N i = atVertex N 0 + i.val • step N := by
    simpa only [ZMod.natCast_zmod_val] using atVertex_cast N i.val
  calc
    cls N D = ∑ i, D i • atVertex N i := by
      nth_rw 1 [← sum_vertices N D]
      simp only [map_sum, map_zsmul, atVertex]
    _ = ∑ i : ZMod N, D i • (atVertex N 0 + i.val • step N) :=
      Finset.sum_congr rfl (fun i _ => congrArg (fun x => D i • x) (h i))
    _ = _ := by
      simp only [← natCast_zsmul, zsmul_add, smul_smul, Finset.sum_add_distrib,
        ← Finset.sum_smul]
      rfl

theorem invariant_eq_zero_iff_principal (D : Divisor N) :
    invariant N D = 0 ↔ D ∈ principal N := by
  constructor
  · intro h
    have hd : degree N D = 0 := congrArg Prod.fst h
    have hm : moment N D = 0 := congrArg Prod.snd h
    let t : ℤ := ∑ i : ZMod N, D i * (i.val : ℤ)
    have ht : (t : ZMod N) = 0 := by
      simpa [t, moment, Int.cast_sum, ZMod.natCast_zmod_val] using hm
    obtain ⟨a, ha⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd t N).mp ht
    apply (QuotientAddGroup.eq_zero_iff D).mp
    change cls N D = 0
    rw [class_expand, hd, zero_zsmul, zero_add]
    change t • step N = 0
    rw [ha, mul_comm, mul_smul, natCast_zsmul, cycle_step_torsion, smul_zero]
  · exact fun h => principal_le_ker N h

/-- Two integral cyclic divisors are chip-firing equivalent exactly when
they have equal degree and equal weighted residue. -/
theorem class_eq_iff (D E : Divisor N) :
    cls N D = cls N E ↔ degree N D = degree N E ∧ moment N D = moment N E := by
  have hv : cls N (D - E) = 0 ↔ D - E ∈ principal N :=
    QuotientAddGroup.eq_zero_iff (D - E)
  rw [← sub_eq_zero, ← map_sub, hv, ← invariant_eq_zero_iff_principal, map_sub, sub_eq_zero]
  exact Prod.ext_iff

/-- The cyclic Picard group splits as degree and the full sandpile residue. -/
noncomputable def picardEquiv : Picard N ≃+ ℤ × ZMod N := by
  let f := QuotientAddGroup.lift (principal N) (invariant N) (principal_le_ker N)
  refine AddEquiv.ofBijective f ⟨?_, ?_⟩
  · intro a b hab
    obtain ⟨D, rfl⟩ := QuotientAddGroup.mk'_surjective (principal N) a
    obtain ⟨E, rfl⟩ := QuotientAddGroup.mk'_surjective (principal N) b
    change invariant N D = invariant N E at hab
    exact (class_eq_iff N D E).mpr (Prod.ext_iff.mp hab)
  · rintro ⟨d, z⟩
    refine ⟨cls N ((d - 1) • vertex N 0 + vertex N z), ?_⟩
    change invariant N _ = _
    ext
    · change degree N ((d - 1) • vertex N 0 + vertex N z) = d
      rw [map_add, map_zsmul, degree_vertex, degree_vertex]
      simp
    · change moment N ((d - 1) • vertex N 0 + vertex N z) = z
      rw [map_add, map_zsmul, moment_vertex, moment_vertex, smul_zero, zero_add]


/-- The degree-zero subgroup of the Picard group is the sandpile group. -/
noncomputable def jacobian : AddSubgroup (Picard N) :=
  (AddMonoidHom.fst ℤ (ZMod N) |>.comp (picardEquiv N).toAddMonoidHom).ker

/-- The degree-zero divisor classes recover the cyclic residue group. -/
noncomputable def jacobianEquiv : jacobian N ≃+ ZMod N := by
  let f := ((AddMonoidHom.snd ℤ (ZMod N)).comp
    (picardEquiv N).toAddMonoidHom).comp (jacobian N).subtype
  refine AddEquiv.ofBijective f ⟨?_, ?_⟩
  · intro a b hab
    apply Subtype.ext
    apply (picardEquiv N).injective
    have ha : (picardEquiv N a.1).1 = 0 := a.property
    have hb : (picardEquiv N b.1).1 = 0 := b.property
    exact Prod.ext (ha.trans hb.symm) hab
  · intro r
    refine ⟨⟨(picardEquiv N).symm (0, r), ?_⟩, ?_⟩
    · change ((picardEquiv N) ((picardEquiv N).symm (0, r))).1 = 0
      simp
    · change ((picardEquiv N) ((picardEquiv N).symm (0, r))).2 = r
      simp

def hasPositiveRank (D : Divisor N) : Prop :=
  ∀ i : ZMod N, ∃ E : Divisor N, cls N E = cls N D ∧
    (∀ j, 0 ≤ E j) ∧ 1 ≤ E i

omit [NeZero N] in
private theorem vertex_nonneg (i j : ZMod N) : 0 ≤ vertex N i j := by
  unfold vertex
  split <;> decide

omit [NeZero N] in
private theorem vertex_at (i : ZMod N) : vertex N i i = 1 := by simp [vertex]

private theorem effective_with_one (E : Divisor N) (i : ZMod N)
    (hE : ∀ j, 0 ≤ E j) (hi : 1 ≤ E i) (hd : degree N E = 1) :
    E = vertex N i := by
  let F := E - vertex N i
  have hF : ∀ j, 0 ≤ F j := by
    intro j
    change 0 ≤ E j - vertex N i j
    by_cases hji : j = i
    · subst j
      simpa [vertex] using hi
    · simpa [vertex, hji] using hE j
  have hs : ∑ j, F j = 0 := by
    change degree N (E - vertex N i) = 0
    rw [map_sub, hd, degree_vertex, sub_self]
  ext j
  have hj : F j ≤ ∑ k, F k :=
    Finset.single_le_sum (fun k _ => hF k) (Finset.mem_univ j)
  rw [hs] at hj
  have hz := le_antisymm hj (hF j)
  change E j - vertex N i j = 0 at hz
  exact sub_eq_zero.mp hz

/-- On a cycle with at least two vertices, each divisor class of degree at least
two has positive rank, and no class of smaller degree has positive rank. -/
theorem hasPositiveRank_iff (hN : 1 < N) (D : Divisor N) :
    hasPositiveRank N D ↔ 2 ≤ degree N D := by
  constructor
  · intro h
    obtain ⟨E, hED, he, h0⟩ := h 0
    obtain ⟨F, hFD, hf, h1⟩ := h 1
    have eclass := (class_eq_iff N E D).mp hED
    have fclass := (class_eq_iff N F D).mp hFD
    have de : 1 ≤ degree N E :=
      h0.trans (Finset.single_le_sum (fun j _ => he j) (Finset.mem_univ 0))
    by_contra! hl
    have hd : degree N D = 1 := by omega
    rw [effective_with_one N E 0 he h0 (eclass.1.trans hd)] at hED
    rw [effective_with_one N F 1 hf h1 (fclass.1.trans hd)] at hFD
    have hw := ((class_eq_iff N (vertex N 0) (vertex N 1)).mp
      (hED.trans hFD.symm)).2
    rw [moment_vertex, moment_vertex] at hw
    have : Fact (1 < N) := ⟨hN⟩
    exact zero_ne_one hw
  · intro h i
    let d := degree N D - 2
    let j := moment N D - i
    let E := vertex N i + vertex N j + d • vertex N 0
    have hd : 0 ≤ d := sub_nonneg.mpr h
    have htail (k : ZMod N) : 0 ≤ (d • vertex N 0) k := by
      change 0 ≤ d • (vertex N 0 k)
      rw [zsmul_eq_mul]
      exact mul_nonneg hd (vertex_nonneg N 0 k)
    refine ⟨E, (class_eq_iff N E D).mpr ⟨?_, ?_⟩, ?_, ?_⟩
    · change degree N (vertex N i + vertex N j + d • vertex N 0) = _
      rw [map_add, map_add, map_zsmul, degree_vertex, degree_vertex, degree_vertex,
        zsmul_eq_mul, mul_one]
      dsimp [d]
      omega
    · change moment N (vertex N i + vertex N j + d • vertex N 0) = _
      rw [map_add, map_add, map_zsmul, moment_vertex, moment_vertex, moment_vertex, smul_zero,
        add_zero]
      dsimp [j]
      abel
    · intro k
      exact add_nonneg (add_nonneg (vertex_nonneg N i k) (vertex_nonneg N j k)) (htail k)
    · change 1 ≤ vertex N i i + vertex N j i + (d • vertex N 0) i
      rw [vertex_at]
      have hj := vertex_nonneg N j i
      have ht := htail i
      omega

/-- Divisorial gonality of the cyclic graph, including the parallel-edge
two-cycle, is exactly two. -/
theorem gonality_eq_two (hN : 1 < N) :
    IsLeast {d : ℤ | ∃ D : Divisor N, hasPositiveRank N D ∧ degree N D = d} 2 := by
  constructor
  · refine ⟨vertex N 0 + vertex N 0, ?_, by simp⟩
    apply (hasPositiveRank_iff N hN _).mpr
    simp
  · rintro d ⟨D, hD, rfl⟩
    exact (hasPositiveRank_iff N hN D).mp hD

end ManinWave5

import ReplayInput
import HardLift

namespace EightBridge

open CoreTileLean (Context Lit fixedLit TrueLit labeling P Q D U V low core outside distance xor
  true_cp true_cn true_hn cp cn hn)

local infixl:65 " +^ " => xor

structure FixedInput (C H : BitVec 8 → Bool) (c : Context) : Prop where
  corePositive : ∀ x, x.toNat < 16 → core.contains x = true → C x = true
  coreNegative : ∀ x, x.toNat < 16 → core.contains x = false → C x = false
  radialExcluded : ∀ x, outside c x = true → C x = false
  singleton : ∀ g ∈ ([16,32,64] : List (BitVec 8)), C (P +^ g) = true ∧ C (Q +^ g) = true
  poles : C (P +^ D) = true ∧ C (Q +^ D) = true ∧ C (P +^ D +^ c.e) = true ∧
    C (Q +^ D +^ c.f) = true ∧ C (P +^ D +^ c.e +^ c.f) = true ∧ C (Q +^ D +^ c.e +^ c.f) = true
  shiftedPorts : ∀ a ∈ low, C (U a +^ D +^ c.e) = true ∧ C (V a +^ D +^ c.f) = true
  extraLeft : c.type = 3 → ∀ g ∈ ([16,32,64] : List (BitVec 8)), g ≠ c.e → C (P +^ D +^ c.e +^ g) = true
  extraRight : c.type = 3 → ∀ g ∈ ([16,32,64] : List (BitVec 8)), g ≠ c.f → C (Q +^ D +^ c.f +^ g) = true
  vacantPorts : ∀ a ∈ low, C (U a +^ D) = false ∧ C (V a +^ D) = false
  vacantE : ∀ x, (x +^ D +^ c.e).toNat < 16 → distance (x +^ D +^ c.e) P = 2 → C x = false
  vacantF : ∀ x, (x +^ D +^ c.f).toNat < 16 → distance (x +^ D +^ c.f) P = 2 → C x = false
  noHoleEF : ∀ x, (x +^ D +^ c.e +^ c.f).toNat < 16 →
    distance (x +^ D +^ c.e +^ c.f) P = 2 → H x = false

theorem FixedInput.check {C H : BitVec 8 → Bool} {c : Context} (geom : FixedInput C H c)
    (p : Lit) (h : fixedLit c p = true) : TrueLit (labeling C H) p := by
  simp only [fixedLit, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq,
    List.any_eq_true, or_assoc, and_assoc] at h
  rcases h with ⟨eq, facts⟩ | ⟨eq, facts⟩ | ⟨eq,fm,fd⟩
  · rw [eq]
    apply true_cp.mpr
    rcases facts with ⟨low, m⟩ | ⟨g,gm,eq'⟩ | poles | ⟨a,am,eq'⟩ | ⟨t,g,gm,gl⟩
    · exact geom.corePositive _ low m
    · exact eq'.elim (fun e => e.symm ▸ (geom.singleton g gm).1) (fun e => e.symm ▸ (geom.singleton g gm).2)
    · simp only [List.contains_iff_mem,List.mem_cons,List.mem_nil_iff,or_false] at poles
      rcases poles with e | e | e | e | e | e <;> rw [e]
      all_goals first | exact geom.poles.1 | exact geom.poles.2.1 | exact geom.poles.2.2.1 |
        exact geom.poles.2.2.2.1 | exact geom.poles.2.2.2.2.1 | exact geom.poles.2.2.2.2.2
    · exact eq'.elim (fun e => e.symm ▸ (geom.shiftedPorts a am).1) (fun e => e.symm ▸ (geom.shiftedPorts a am).2)
    · rcases gl with ⟨ne,eq'⟩ | ⟨ne,eq'⟩
      · exact eq'.symm ▸ geom.extraLeft t g gm (by simpa using ne)
      · exact eq'.symm ▸ geom.extraRight t g gm (by simpa using ne)
  · rw [eq]
    apply true_cn.mpr
    rcases facts with ⟨low,m⟩ | rad | ⟨a,am,eq'⟩ | ⟨fm,fd⟩ | ⟨fm,fd⟩
    · exact geom.coreNegative _ low (by simpa using m)
    · exact geom.radialExcluded _ rad
    · exact eq'.elim (fun e => e.symm ▸ (geom.vacantPorts a am).1) (fun e => e.symm ▸ (geom.vacantPorts a am).2)
    · exact geom.vacantE _ fm fd
    · exact geom.vacantF _ fm fd
  · rw [eq]
    exact true_hn.mpr (geom.noHoleEF _ fm fd)

end EightBridge

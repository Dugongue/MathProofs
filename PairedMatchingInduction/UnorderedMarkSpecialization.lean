import MixedMarkSpecialization
import VariableAvoidance

/-!
# Specializing marks independently of their list order
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

@[instance_reducible] private def edgeVarsFintype : (es : List (n × n)) → Fintype (EdgeVariables es)
  | [] => inferInstanceAs (Fintype PEmpty)
  | _ :: es => by
    letI := edgeVarsFintype es
    exact inferInstanceAs (Fintype (Option (EdgeVariables es)))

attribute [local instance] edgeVarsFintype

omit [DecidableEq n] in
private theorem edgeAt_mem (es : List (n × n)) (v : EdgeVariables es) : edgeAt es v ∈ es := by
  induction es with
  | nil => exact v.elim
  | cons p ps ih =>
    cases v with
    | none => exact List.mem_cons_self
    | some u => exact List.mem_cons_of_mem _ (ih u)

omit [DecidableEq n] in
private theorem exists_edgeAt_of_mem (es : List (n × n)) {p : n × n} (hp : p ∈ es) :
    ∃ v : EdgeVariables es, edgeAt es v = p := by
  induction es with
  | nil => simp at hp
  | cons q qs ih =>
    rcases List.mem_cons.mp hp with rfl | hp
    · exact ⟨none,rfl⟩
    · obtain ⟨u,hu⟩ := ih hp
      exact ⟨some u,hu⟩

omit [DecidableEq n] in
private theorem edgeAt_injective (es : List (n × n)) (h : es.Nodup) :
    Function.Injective (edgeAt es) := by
  induction es with
  | nil =>
    intro v
    exact v.elim
  | cons p ps ih =>
    obtain ⟨hp, hs⟩ := List.nodup_cons.mp h
    intro v w eq
    cases v with
    | none =>
      cases w with
      | none => rfl
      | some w =>
        change p = edgeAt ps w at eq
        exact (hp (eq.symm ▸ edgeAt_mem ps w)).elim
    | some v =>
      cases w with
      | none =>
        change edgeAt ps v = p at eq
        exact (hp (eq ▸ edgeAt_mem ps v)).elim
      | some w => exact congrArg some (ih hs eq)

private theorem map_marked_entry {R S : Type*} [Ring R] [Ring S] (f : R →+* S)
    (a b i j : n) : f (markedEdge R a b i j) = markedEdge S a b i j := by
  simp only [markedEdge, of_apply, map_sub]
  split <;> split <;> simp

private theorem mixedEdgeMatrix_entry_sum (A : Matrix n n F) (es : List (n × n)) (i j : n) :
    mixedEdgeMatrix A es i j = C (A i j) +
      ∑ v : EdgeVariables es, X v * markedEdge _ (edgeAt es v).1 (edgeAt es v).2 i j := by
  induction es with
  | nil => simp [mixedEdgeMatrix]
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    let ρ := rename (Option.some : EdgeVariables ps → Option (EdgeVariables ps)) (R := F)
    change ρ (mixedEdgeMatrix A ps i j) + X none * markedEdge _ a b i j = _
    have hsum (k : EdgeVariables ((a,b)::ps) → MvPolynomial (Option (EdgeVariables ps)) F) :
        (∑ v, k v) = k none + ∑ v : EdgeVariables ps, k (some v) :=
      Fintype.sum_option k
    rw [ih, map_add, rename_C, map_sum, hsum]
    have hρX (v : EdgeVariables ps) : ρ (X v) = X (some v) := rename_X _ _
    have hρM (v : EdgeVariables ps) :
        ρ (markedEdge _ (edgeAt ps v).1 (edgeAt ps v).2 i j) =
          markedEdge _ (edgeAt ps v).1 (edgeAt ps v).2 i j :=
      map_marked_entry ρ.toRingHom _ _ _ _
    simp only [edgeAt, map_mul, hρX, hρM]
    abel

/-- Erase any extra mark variables, with no hypothesis on the order of the
two lists. Each requested mark must occur in the source, and the requested
list uses distinct labels. -/
theorem exists_mixedMarkSpecialization_of_mem {es fs : List (n × n)}
    (hd : es.Nodup) (h : ∀ e ∈ es, e ∈ fs) :
    ∃ φ : MvPolynomial (EdgeVariables fs) F →ₐ[F] MvPolynomial (EdgeVariables es) F,
      ∀ A : Matrix n n F, (mixedEdgeMatrix A fs).map φ = mixedEdgeMatrix A es := by
  classical
  have hv (v : EdgeVariables es) : ∃ w : EdgeVariables fs, edgeAt fs w = edgeAt es v :=
    exists_edgeAt_of_mem fs (h _ (edgeAt_mem es v))
  let f (v : EdgeVariables es) := (hv v).choose
  have hf (v : EdgeVariables es) : edgeAt fs (f v) = edgeAt es v := (hv v).choose_spec
  have hinj : Function.Injective f := by
    intro v w he
    apply edgeAt_injective es hd
    rw [← hf v, ← hf w, he]
  let t := (univ : Finset (EdgeVariables es)).image f
  have hpre (w : EdgeVariables fs) (hw : w ∈ t) : ∃ v, f v = w := by
    obtain ⟨v, _, e⟩ := Finset.mem_image.mp hw
    exact ⟨v,e⟩
  let g (w : EdgeVariables fs) : MvPolynomial (EdgeVariables es) F :=
    if hw : w ∈ t then X (hpre w hw).choose else 0
  have hgf (v : EdgeVariables es) : g (f v) = X v := by
    have ht : f v ∈ t := Finset.mem_image.mpr ⟨v,Finset.mem_univ _,rfl⟩
    change (if hw : f v ∈ t then X (hpre (f v) hw).choose else 0) = X v
    rw [dif_pos ht]
    exact congrArg X (hinj (hpre (f v) ht).choose_spec)
  let φ := bind₁ g
  refine ⟨φ,?_⟩
  intro A
  apply Matrix.ext
  intro i j
  change φ (mixedEdgeMatrix A fs i j) = mixedEdgeMatrix A es i j
  rw [mixedEdgeMatrix_entry_sum, mixedEdgeMatrix_entry_sum, map_add, bind₁_C_right, map_sum]
  congr 1
  have hφX (w : EdgeVariables fs) : φ (X w) = g w := bind₁_X_right g w
  have hφMark (w : EdgeVariables fs) :
      φ (markedEdge _ (edgeAt fs w).1 (edgeAt fs w).2 i j) =
        markedEdge _ (edgeAt fs w).1 (edgeAt fs w).2 i j :=
    map_marked_entry φ.toRingHom _ _ _ _
  simp only [map_mul, hφX, hφMark]
  let p (w : EdgeVariables fs) :=
    g w * markedEdge (MvPolynomial (EdgeVariables es) F) (edgeAt fs w).1 (edgeAt fs w).2 i j
  change (∑ w, p w) = _
  have hzero (w : EdgeVariables fs) (_ : w ∈ Finset.univ) (hw : w ∉ t) : p w = 0 := by
    simp [p,g,hw]
  rw [← Finset.sum_subset (Finset.subset_univ t) hzero]
  change (∑ w ∈ (Finset.univ.image f), p w) = _
  rw [Finset.sum_image (fun _ _ _ _ eq => hinj eq)]
  exact Finset.sum_congr rfl (fun v _ => by simp [p,hgf,hf])

end MatchingRank

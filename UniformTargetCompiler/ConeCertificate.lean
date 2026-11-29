import Spec

namespace UniformTarget

private theorem eraseDups_nodup (xs : List Nat) : xs.eraseDups.Nodup := by
  cases xs with
  | nil => simp
  | cons x xs =>
      rw [List.eraseDups_cons, List.nodup_cons]
      refine ⟨?_, eraseDups_nodup _⟩
      simp
termination_by xs.length
decreasing_by
  simpa using Nat.lt_succ_of_le (List.length_filter_le (fun b : Nat => !(b == x)) xs)

private theorem eraseDups_eq_self {α : Type} [BEq α] [LawfulBEq α] {xs : List α} (h : xs.Nodup) :
    xs.eraseDups = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      rw [List.nodup_cons] at h
      rw [List.eraseDups_cons, List.filter_eq_self.mpr, ih h.2]
      intro y hy
      simp [ne_of_mem_of_not_mem hy h.1]

private theorem subsetB_iff {xs ys : List Nat} :
    subsetB xs ys = true ↔ ∀ x ∈ xs, x ∈ ys := by
  simp [subsetB]

private theorem vertices_subset {A X : Complex} (h : subcomplexB A X = true) :
    ∀ x ∈ vertices A, x ∈ vertices X := by
  intro x hx
  simp only [vertices, List.mem_eraseDups, List.mem_flatten] at hx ⊢
  obtain ⟨face, hface, hx⟩ := hx
  have hs : simplexB X face = true := List.all_eq_true.mp h face hface
  rw [simplexB, Bool.or_eq_true] at hs
  rcases hs with he | hm
  · have hz : face = [] := List.isEmpty_iff.mp he
    simp [hz] at hx
  · obtain ⟨other, hother, hsub⟩ := List.any_eq_true.mp hm
    exact ⟨other, hother, subsetB_iff.mp hsub x hx⟩

private theorem image_single_value {f : VertexMap} {v : Nat}
    (hr : ∀ xy ∈ f, xy.2 = v) {face : List Nat} {y : Nat}
    (hy : y ∈ image f face) : y = v := by
  obtain ⟨x, _, hx⟩ := List.mem_filterMap.mp hy
  unfold lookup at hx
  obtain ⟨xy, hxy, he⟩ := Option.map_eq_some_iff.mp hx
  exact he.symm.trans (hr xy (List.mem_of_find?_eq_some hxy))

private theorem singleton_simplex {v : Nat} {face : List Nat}
    (h : ∀ y ∈ face, y = v) : simplexB [[v]] face = true := by
  have hs : subsetB face [v] = true := subsetB_iff.mpr (by
    intro y hy
    simpa using h y hy)
  simp [simplexB, hs]

private theorem valid_singleton_map {X : Complex} {f : VertexMap} {v : Nat}
    (hn : (f.map Prod.fst).Nodup)
    (hd : ∀ x, x ∈ f.map Prod.fst ↔ x ∈ vertices X)
    (hr : ∀ xy ∈ f, xy.2 = v) : ValidMap X [[v]] f := by
  unfold ValidMap validMapB
  simp only [eraseDups_eq_self hn, beq_self_eq_true, Bool.and_eq_true, true_and]
  refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · exact subsetB_iff.mpr (fun x hx => (hd x).mp hx)
  · exact subsetB_iff.mpr (fun x hx => (hd x).mpr hx)
  · apply List.all_eq_true.mpr
    intro xy hxy
    simp [vertices, hr xy hxy]
  · exact List.all_eq_true.mpr (fun _ _ => singleton_simplex (fun _ => image_single_value hr))

private theorem lookup_singleton {A : Complex} {f : VertexMap} {v : Nat}
    (hf : ValidMap A [[v]] f) : ∀ x ∈ vertices A, lookup f x = some v := by
  unfold ValidMap validMapB at hf
  simp only [Bool.and_eq_true] at hf
  intro x hx
  have hd := subsetB_iff.mp hf.1.1.2 x hx
  obtain ⟨xy, hxy, he⟩ := List.mem_map.mp hd
  have hs : (f.find? (fun uv => uv.1 == x)).isSome :=
    List.find?_isSome.mpr ⟨xy, hxy, by simpa using he⟩
  generalize hfind : f.find? (fun uv => uv.1 == x) = found at hs
  cases found with
  | none => simp at hs
  | some uv =>
      have hr := List.all_eq_true.mp hf.1.2 uv (List.mem_of_find?_eq_some hfind)
      simp [vertices] at hr
      simp [lookup, hfind, hr]

private def constMap (xs : List Nat) (v : Nat) : VertexMap :=
  xs.map (fun x => (x, v))

private theorem constMap_fst (xs : List Nat) (v : Nat) :
    (constMap xs v).map Prod.fst = xs := by simp [constMap, List.map_map, Function.comp_def]

private theorem constMap_value {xs : List Nat} {v : Nat} {xy : Nat × Nat}
    (h : xy ∈ constMap xs v) : xy.2 = v := by
  obtain ⟨x, _, rfl⟩ := List.mem_map.mp h
  rfl

private theorem ext_singleton (v : Nat) (i : Instance) (hi : ValidInstance [[v]] i) :
    Ext [[v]] i := by
  obtain ⟨X, A, f⟩ := i
  have h := hi
  simp only [ValidInstance, validInstanceB, Bool.and_eq_true] at h
  let g := constMap (vertices X) v
  refine ⟨hi, 0, g, ?_, ?_⟩
  · apply valid_singleton_map (hr := fun _ => constMap_value)
    · rw [constMap_fst]
      exact eraseDups_nodup _
    · simp [sdIter, constMap_fst]
  · change Contiguous A [[v]] (restrictMap A g) (composeMap (identityMap A) f)
    have hc : composeMap (identityMap A) f = constMap (vertices A) v := by
      rw [composeMap, identityMap, List.filterMap_map]
      apply List.filterMap_eq_map_iff_forall_eq_some.mpr
      intro x hx
      simp [lookup_singleton h.2 x hx]
    have hr : restrictMap A g = constMap ((vertices X).filter (fun x => (vertices A).contains x)) v := by
      simp [restrictMap, g, constMap, List.filter_map, Function.comp_def]
    rw [hc, hr]
    apply Contiguous.step (g := constMap (vertices A) v)
    · unfold Adjacent adjacentB
      simp only [Bool.and_eq_true]
      refine ⟨⟨?_, ?_⟩, ?_⟩
      · apply valid_singleton_map (hr := fun _ => constMap_value)
        · rw [constMap_fst]
          exact (eraseDups_nodup _).filter _
        · intro x
          rw [constMap_fst]
          simp only [List.mem_filter, List.contains_iff_mem]
          exact ⟨And.right, fun hx => ⟨vertices_subset h.1.2 x hx, hx⟩⟩
      · apply valid_singleton_map (hr := fun _ => constMap_value)
        · rw [constMap_fst]
          exact eraseDups_nodup _
        · simp [constMap_fst]
      · exact List.all_eq_true.mpr (fun _ _ => singleton_simplex (by
          intro y hy
          rcases List.mem_append.mp hy with hy | hy
          · exact image_single_value (fun _ => constMap_value) hy
          · exact image_single_value (fun _ => constMap_value) hy))
    · apply Contiguous.refl
      apply valid_singleton_map (hr := fun _ => constMap_value)
      · rw [constMap_fst]
        exact eraseDups_nodup _
      · simp [constMap_fst]

/-- Machine 14 decides extension to any singleton simplicial complex. -/
theorem goodSolver_singleton (v : Nat) : GoodSolver [[v]] 14 := by
  refine ⟨?_, ?_⟩
  · have hd : ([[v]] : Complex).eraseDups = [[v]] := eraseDups_eq_self (by simp)
    simp [ValidComplex, validComplexB, increasing, hd]
  · intro n i _ hi
    have hcode : Nat.Partrec.Code.ofNatCode 14 = Nat.Partrec.Code.const 1 := by
      apply Encodable.encode_injective
      rw [← Nat.Partrec.Code.ofNatCode_eq, Denumerable.encode_ofNat, Nat.Partrec.Code.encodeCode_eq]
      decide
    have he : 1 ∈ Nat.Partrec.Code.eval (Nat.Partrec.Code.ofNatCode 14) n := by
      rw [hcode, Nat.Partrec.Code.eval_const]
      exact Part.mem_some 1
    obtain ⟨fuel, h⟩ := Nat.Partrec.Code.evaln_complete.mp he
    exact ⟨fuel, 1, h, Or.inl ⟨rfl, ext_singleton v i hi⟩⟩

theorem goodSolver_singleton_zero : GoodSolver [[0]] 14 := goodSolver_singleton 0

#print axioms goodSolver_singleton_zero

end UniformTarget
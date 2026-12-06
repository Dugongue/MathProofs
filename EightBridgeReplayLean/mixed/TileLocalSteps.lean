import TileEnumerationCatalog

namespace CoreTileLean
namespace Enumeration

def KnownRoute (c : Context) (p : List Vertex) : Prop :=
  ∃ g, g ∈ allGroups ∧ g.ctx = c ∧ p.toArray ∈ g.routes

noncomputable def knownBool (c : Context) (p : List Vertex) : Bool :=
  @decide (KnownRoute c p) (Classical.propDecidable _)

theorem knownBool_sound {c p} (valid : knownBool c p = true) : KnownRoute c p := by
  classical
  unfold knownBool at valid
  exact of_decide_eq_true valid

theorem knownBool_of_entry {c p e} (valid : validEntry c e = true)
    (code : encode p = e.code) : knownBool c p = true := by
  obtain ⟨g,gm,gc,a,av,ac⟩ := validEntry_sound valid
  have ap : a.toList = p := encode_injective (ac.trans code.symm)
  have covered : KnownRoute c p := ⟨g,gm,gc,by simpa [← ap] using av⟩
  classical
  unfold knownBool
  exact decide_eq_true covered

inductive ChildProof (F : Vertex → Prop) : List Vertex → Prop
  | nil : ChildProof F []
  | cons {x xs} : F x → ChildProof F xs → ChildProof F (x :: xs)

theorem ChildProof.get {F xs} (proof : ChildProof F xs) {x} (mem : x ∈ xs) : F x := by
  induction proof with
  | nil => simp at mem
  | cons first rest ih =>
    rcases List.mem_cons.mp mem with h | h
    · rwa [h]
    · exact ih h

theorem rejectNode {c covered fuel s} (h : terminal s = some none) :
    check c covered fuel s = true := by
  cases fuel <;> simp [check,h]

theorem acceptNode {c covered fuel s p} (h : terminal s = some (some p))
    (yes : covered p = true) : check c covered fuel s = true := by
  cases fuel <;> simp [check,h,yes]

theorem branchNode {c covered fuel s xs} (ht : terminal s = none)
    (hm : moves c s = xs)
    (children : ChildProof (fun x => check c covered fuel (push s x (fromLeft s)) = true) xs) :
    check c covered (fuel+1) s = true := by
  simp only [check,ht,hm]
  exact List.all_eq_true.mpr (fun _ mem => children.get mem)

theorem no_admissible_by_steps {c p} {C H : Vertex → Bool}
    (verified : check c (knownBool c) 52 (firstState c) = true)
    (laws : PathLaws c p)
    (geometry : Geometry C H c) (route : RouteHypotheses C p.toArray) : False := by
  obtain ⟨g,gm,ctx,hp⟩ := knownBool_sound (search_complete laws verified)
  exact no_retained_route gm hp (ctx ▸ geometry) route

end Enumeration
end CoreTileLean

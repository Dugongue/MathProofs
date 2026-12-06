import CoreRadial
import TileConstraints

namespace EightGeometry

open CoreTileLean (adj chain NoShort RouteHypotheses)

private theorem axis_of_mask {a : Vertex} (ha : a ∈ CoreTileLean.axes) :
    ∃ i : Axis, a = BitVec.ofNat 8 (2 ^ i.val) := by
  change a ∈ ([1, 2, 4, 8, 16, 32, 64, 128] : List Vertex) at ha
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at ha
  rcases ha with h | h | h | h | h | h | h | h <;> subst a
  · exact ⟨0, by decide⟩
  · exact ⟨1, by decide⟩
  · exact ⟨2, by decide⟩
  · exact ⟨3, by decide⟩
  · exact ⟨4, by decide⟩
  · exact ⟨5, by decide⟩
  · exact ⟨6, by decide⟩
  · exact ⟨7, by decide⟩

theorem unit_of_adj {x y : Vertex} (h : adj x y = true) : Unit x y := by
  have mm : (x ^^^ y) ∈ CoreTileLean.axes := List.contains_iff_mem.mp h
  obtain ⟨i, hi⟩ := axis_of_mask mm
  refine ⟨i, ?_⟩
  change y = x ^^^ BitVec.ofNat 8 (2 ^ i.val)
  rw [← hi, ← BitVec.xor_assoc]
  simp

/-- The replay's Boolean path test implies an exact-length phase walk. -/
theorem trail_of_chain {G : Vertex → Prop} {x y : Vertex} {middle : List Vertex}
    (gx : G x) (gy : G y) (all : ∀ v ∈ middle, G v)
    (h : chain x middle y = true) : Trail (Edge G) x y (middle.length + 1) := by
  induction middle generalizing x with
  | nil =>
    have e : Edge G x y := ⟨unit_of_adj h, gx, gy⟩
    exact Trail.single e
  | cons u rest ih =>
    have pair : adj x u = true ∧ chain u rest y = true := by
      simpa only [chain, Bool.and_eq_true] using h
    have hu := all u (by simp)
    have e : Edge G x u := ⟨unit_of_adj pair.1, gx, hu⟩
    have tail := ih hu (fun v hv => all v (by simp [hv])) pair.2
    simpa only [List.length_cons, Nat.add_left_comm, Nat.add_comm, Nat.add_assoc] using
      (Trail.single e).append tail

theorem noShort_of_trail_lower {G : Vertex → Prop} {C : Vertex → Bool} {x y : Vertex}
    {lower : Nat} (lift : ∀ z, C z = true → G z) (gx : G x) (gy : G y)
    (minimal : ∀ k, Trail (Edge G) x y k → lower ≤ k) :
    NoShort C x y lower := by
  intro middle adjacent tooFast all
  have t := trail_of_chain gx gy (fun v hv => lift v (List.all_eq_true.mp all v hv)) adjacent
  exact (Nat.not_lt_of_ge (minimal _ t)) tooFast

theorem low_mask_index {a : Vertex} (ha : CoreTileLean.low.contains a = true) :
    ∃ i : Fin 4, a = BitVec.ofNat 8 (2 ^ (lowAxis i).val) := by
  have hm : a ∈ ([1, 2, 4, 8] : List Vertex) := List.contains_iff_mem.mp ha
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hm
  rcases hm with h | h | h | h <;> subst a
  · exact ⟨0, by decide⟩
  · exact ⟨1, by decide⟩
  · exact ⟨2, by decide⟩
  · exact ⟨3, by decide⟩

theorem trail_of_array_segment {G : Vertex → Prop} {route : Array Vertex}
    (member : ∀ (i : Nat) x, route[i]? = some x → G x)
    (edges : ∀ (i : Nat) x y, route[i]? = some x → route[i + 1]? = some y → adj x y = true)
    {i j : Nat} {x y : Vertex} (hi : route[i]? = some x)
    (hj : route[j]? = some y) (order : i ≤ j) : Trail (Edge G) x y (j - i) := by
  have build (k : Nat) : ∀ z, route[i + k]? = some z → Trail (Edge G) x z k := by
    induction k with
    | zero =>
      intro z hz
      simp only [Nat.add_zero, hi, Option.some.injEq] at hz
      subst z
      exact .refl
    | succ k ih =>
      intro z hz
      have index := (Array.getElem?_eq_some_iff.mp hz).1
      have prev : i + k < route.size := by omega
      let u := route[i + k]
      have hu : route[i + k]? = some u :=
        (Array.getElem?_eq_some_getElem_iff _ _ prev).mpr True.intro
      have hz' : route[(i + k) + 1]? = some z := hz
      exact (ih u hu).step ⟨unit_of_adj (edges _ u z hu hz'), member _ u hu, member _ z hz'⟩
  have eq : i + (j - i) = j := by omega
  exact build (j - i) y (eq.symm ▸ hj)

/-- Shortest-bad-pair minimality discharges all path hypotheses in the
reflected tile checker for any indexed center route. -/
theorem checked_route_hypotheses {G : Vertex → Prop} {C : Vertex → Bool}
    {short : Vertex → Vertex → Prop} {route : Array Vertex}
    (lift : ∀ x, C x = true → G x)
    (member : ∀ (i : Nat) (x : Vertex), route[i]? = some x → C x = true)
    (edges : ∀ (i : Nat) x y, route[i]? = some x → route[i + 1]? = some y → adj x y = true)
    (start : route[0]? = some (4 : Vertex))
    (finish : route[route.size - 1]? = some (11 : Vertex))
    (core : CoreLabel G)
    (off : ∀ i j, i ≠ j → Bad G short (leftPort i) (rightPort j))
    (minimum : GloballyMinimal G short (route.size - 1 + 2)) :
    RouteHypotheses C route := by
  have allG : ∀ (i : Nat) x, route[i]? = some x → G x := fun i x hx => lift x (member i x hx)
  have before {i : Nat} {x : Vertex} (h : route[i]? = some x) : i ≤ route.size - 1 := by
    have index := (Array.getElem?_eq_some_iff.mp h).1
    omega
  have front {i : Nat} {x : Vertex} (h : route[i]? = some x) : Trail (Edge G) 4 x i := by
    simpa using trail_of_array_segment allG edges start h (Nat.zero_le i)
  have back {i : Nat} {x : Vertex} (h : route[i]? = some x) :
      Trail (Edge G) x 11 (route.size - 1 - i) :=
    trail_of_array_segment allG edges h finish (before h)
  have radial {i : Nat} {x : Vertex} (h : route[i]? = some x) :
      (∀ a, ExactDistance G (leftPort a) x (i + 1)) ∧
      (∀ a, ExactDistance G (rightPort a) x (route.size - i)) := by
    have el : i + (route.size - 1 - i) + 2 = route.size - 1 + 2 := by
      have bound := before h
      omega
    have er : route.size - 1 - i + 1 = route.size - i := by
      have bound := before h
      have index := (Array.getElem?_eq_some_iff.mp h).1
      omega
    have bounds := radial_distances core (front h) (back h) off (el.symm ▸ minimum)
    exact ⟨bounds.1, fun a => er ▸ bounds.2 a⟩
  refine ⟨member, ?_, ?_, ?_⟩
  · intro i j x y hx hy
    apply noShort_of_trail_lower lift (allG _ _ hx) (allG _ _ hy)
    intro k faster
    by_cases hij : i ≤ j
    · have mate : (0 : Fin 4) ≠ 1 := by decide
      have tooFast := ((((Trail.single (core.left_edge 0)).append (front hx)).append
          faster).append (back hy)).step (core.right_edge 1)
      have min := minimum _ _ _ (off 0 1 mate) tooFast
      have jbound := before hy
      omega
    · omega
  · intro a i x ha hx
    obtain ⟨j, rfl⟩ := low_mask_index ha
    exact noShort_of_trail_lower lift (core.left j).1 (allG _ _ hx) ((radial hx).1 j).lower
  · intro a i x ha hx
    obtain ⟨j, rfl⟩ := low_mask_index ha
    exact noShort_of_trail_lower lift (core.right j).1 (allG _ _ hx) ((radial hx).2 j).lower

end EightGeometry

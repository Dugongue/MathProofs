import RouteTransfer

namespace EightGeometry

open CoreTileLean (adj)

theorem adj_of_unit {x y : Vertex} (h : Unit x y) : adj x y = true := by
  obtain ⟨i, rfl⟩ := h
  change CoreTileLean.axes.contains (x ^^^ (x ^^^ BitVec.ofNat 8 (2 ^ i.val))) = true
  rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
  have all : ∀ i : Axis, CoreTileLean.axes.contains (BitVec.ofNat 8 (2 ^ i.val)) = true := by decide
  exact all i

structure ArrayRoute (G : Vertex → Prop) (root x y : Vertex)
    (n : Nat) (route : Array Vertex) : Prop where
  size : route.size = n + 1
  first : route[0]? = some x
  last : route[n]? = some y
  selected : ∀ (i : Nat) u, route[i]? = some u → Chosen G root u
  edges : ∀ (i : Nat) u v, route[i]? = some u → route[i + 1]? = some v → adj u v = true

/-- An exact-length walk starting in the chosen component produces the
array representation consumed by the tile checker. -/
theorem array_of_trail {G : Vertex → Prop} {root x y : Vertex} {n : Nat}
    (start : Chosen G root x) (trail : Trail (Edge G) x y n) :
    ∃ route : Array Vertex, ArrayRoute G root x y n route := by
  induction trail with
  | refl =>
    refine ⟨#[x], rfl, rfl, rfl, ?_, ?_⟩
    · intro i u hit
      have bound := (Array.getElem?_eq_some_iff.mp hit).1
      have hzero : i = 0 := by simpa using bound
      subst i
      have ux : u = x := by
        have equal : (some x : Option Vertex) = some u := hit
        exact (Option.some.inj equal).symm
      exact ux.symm ▸ start
    · intro i u v _ hv
      have bound := (Array.getElem?_eq_some_iff.mp hv).1
      simp at bound
  | @step u v k _ e ih =>
    obtain ⟨route, old⟩ := ih
    have cv := chosen_extend (old.selected _ _ old.last) e.1 e.2.2
    have pos : 0 ≠ route.size := by have h := old.size; omega
    refine ⟨route.push v, by rw [Array.size_push, old.size],
      by rw [Array.getElem?_push, if_neg pos, old.first], ?last, ?selected, ?edges⟩
    · rw [Array.getElem?_push, if_pos old.size.symm]
    · intro i z hz
      rw [Array.getElem?_push] at hz
      by_cases eq : i = route.size
      · simp only [eq, if_true, Option.some.injEq] at hz
        exact hz ▸ cv
      · rw [if_neg eq] at hz
        exact old.selected _ _ hz
    · intro i a b ha hb
      have lt := (Array.getElem?_eq_some_iff.mp hb).1
      rw [Array.size_push] at lt
      have ia : i ≠ route.size := by omega
      rw [Array.getElem?_push, if_neg ia] at ha
      rw [Array.getElem?_push] at hb
      by_cases atLast : i + 1 = route.size
      · rw [if_pos atLast] at hb
        have iu : i = k := by have h := old.size; omega
        have hu : route[i]? = some u := iu.symm ▸ old.last
        have au : a = u := Option.some.inj (ha.symm.trans hu)
        have bv : b = v := (Option.some.inj hb).symm
        rw [au, bv]
        exact adj_of_unit e.1
      · rw [if_neg atLast] at hb
        exact old.edges _ _ _ ha hb

end EightGeometry

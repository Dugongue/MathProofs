import TileLow
import TileEnumerationSound

namespace EightGeometry

open CoreTileLean (Context adj distance)
open CoreTileLean.Enumeration (good options neighbors front)
open EightBridge (CenterObstruction)

set_option maxRecDepth 20000

def SharedClear (ctx : Context) (x : Vertex) : Prop :=
  ¬ (ctx.type = 3 ∧ HighWord x = (128 ||| ctx.e ||| ctx.f) ∧ distance (LowWord x) 4 = 2)

private theorem slot_is_good (ctx : Context) {x : Vertex} (dx : DOne x)
    (hx : 3 ≤ HighCount x) (lx : 2 ≤ FromT x)
    (out : CoreTileLean.outside ctx x = false) (ex : SharedClear ctx x) :
    good ctx x = true := by
  have bit : x &&& (128 : Vertex) ≠ 0 := by
    have tab : ∀ j : Fin 256, let x := (BitVec.ofFin j : Vertex)
      x.getLsbD 7 = true → x &&& (128 : Vertex) ≠ 0 := by decide
    exact tab x.toFin dx
  change 3 ≤ CoreTileLean.Enumeration.width (CoreTileLean.Enumeration.highWord x) at hx
  change 2 ≤ CoreTileLean.Enumeration.distanceT x at lx
  have bx : ((x &&& (128 : Vertex)) != 0) = true := bne_iff_ne.mpr bit
  have hi : decide (3 ≤ CoreTileLean.Enumeration.width (CoreTileLean.Enumeration.highWord x)) = true :=
    decide_eq_true_eq.mpr hx
  have lo : decide (2 ≤ CoreTileLean.Enumeration.distanceT x) = true := decide_eq_true_eq.mpr lx
  have no : (ctx.type == 3 && CoreTileLean.Enumeration.highWord x == (128 ||| ctx.e ||| ctx.f) &&
      distance (CoreTileLean.Enumeration.lowWord x) CoreTileLean.P == 2) = false := by
    cases atAll : (ctx.type == 3 && CoreTileLean.Enumeration.highWord x == (128 ||| ctx.e ||| ctx.f) &&
        distance (CoreTileLean.Enumeration.lowWord x) CoreTileLean.P == 2) with
    | false => rfl
    | true =>
      simp only [Bool.and_eq_true_iff, beq_iff_eq] at atAll
      exact (ex ⟨atAll.1.1,atAll.1.2,atAll.2⟩).elim
  simp only [good, CoreTileLean.D, bx, hi, lo, out, no, Bool.not_false, Bool.and_self]

private theorem candidate_neighbor (ctx : Context) {x y : Vertex}
    (e : Unit x y) (gy : good ctx y = true)
    (top : HighWord x = 240 → HighWord y = 240 → LowWord x = 14 ∨ LowWord y = 14) :
    y ∈ neighbors ctx x := by
  obtain ⟨a,rfl⟩ := e
  have mask : ∀ a : Axis, (BitVec.ofNat 8 (2 ^ a.val)) ∈ CoreTileLean.axes := by decide
  refine List.mem_filter.mpr ⟨List.mem_map.mpr ⟨_,mask a,rfl⟩,?_⟩
  simp only [gy, Bool.true_and, Bool.or_eq_true_iff, bne_iff_ne, beq_iff_eq]
  by_cases hx : HighWord x = 240
  · by_cases hy : HighWord (flip x a) = 240
    · exact (top hx hy).elim (fun u => Or.inl (Or.inr u)) Or.inr
    · exact .inl (.inl (.inr hy))
  · exact .inl (.inl (.inl hx))

private theorem low_move {x y : Vertex} (e : Unit x y) (same : HighWord x = HighWord y) :
    y ∈ CoreTileLean.low.map (fun k => CoreTileLean.xor x k) := by
  obtain ⟨a,rfl⟩ := e
  have tab : ∀ v : Fin 256, ∀ a : Axis, let x := (BitVec.ofFin v : Vertex)
      HighWord x = HighWord (flip x a) → (BitVec.ofNat 8 (2 ^ a.val)) ∈ CoreTileLean.low := by decide
  exact List.mem_map.mpr ⟨_,tab x.toFin a same,rfl⟩

private theorem entry_low_or_high {p y : Vertex} (pole : p = 4 ∨ p = 11) {e : Axis}
    (eH : 4 ≤ e.val) (eN : e ≠ 7) (dy : DOne y) (away : y ≠ atD p)
    (step : Unit (atDE p e) y) : HighWord (atDE p e) = HighWord y ∨ 3 ≤ HighCount y := by
  obtain ⟨a,rfl⟩ := step
  rcases pole with rfl | rfl
  · have tab : ∀ e a : Axis, 4 ≤ e.val → e ≠ 7 →
      (flip (atDE 4 e) a).getLsbD 7 = true → flip (atDE 4 e) a ≠ atD 4 →
        HighWord (atDE 4 e) = HighWord (flip (atDE 4 e) a) ∨ 3 ≤ HighCount (flip (atDE 4 e) a) := by decide
    exact tab e a eH eN dy away
  · have tab : ∀ e a : Axis, 4 ≤ e.val → e ≠ 7 →
      (flip (atDE 11 e) a).getLsbD 7 = true → flip (atDE 11 e) a ≠ atD 11 →
        HighWord (atDE 11 e) = HighWord (flip (atDE 11 e) a) ∨ 3 ≤ HighCount (flip (atDE 11 e) a) := by decide
    exact tab e a eH eN dy away

theorem options_at_entry (ctx : Context) {rows : List Vertex} {p y : Vertex} {e : Axis}
    (plen : rows.length = 3) (frontEq : front rows = atDE p e)
    (pole : p = 4 ∨ p = 11) (eH : 4 ≤ e.val) (eN : e ≠ 7)
    (dy : DOne y) (away : y ≠ atD p)
    (step : Unit (atDE p e) y) (lowY : 2 ≤ FromT y)
    (out : CoreTileLean.outside ctx y = false) (clear : SharedClear ctx y)
    (top : HighWord (atDE p e) = 240 → HighWord y = 240 →
      LowWord (atDE p e) = 14 ∨ LowWord y = 14) :
    y ∈ options ctx rows := by
  rw [CoreTileLean.Enumeration.options, frontEq, plen]
  change y ∈ neighbors ctx (atDE p e) ++ ((CoreTileLean.low.map _).filter _)
  apply List.mem_append.mpr
  rcases entry_low_or_high pole eH eN dy away step with same | hi
  · change 2 ≤ CoreTileLean.Enumeration.distanceT y at lowY
    exact .inr (List.mem_filter.mpr ⟨low_move step same, by simp [lowY,out]⟩)
  · exact .inl (candidate_neighbor ctx step (slot_is_good ctx dy hi lowY out clear) top)

theorem options_after_entry (ctx : Context) {rows : List Vertex} {x y : Vertex}
    (plen : rows.length ≠ 3) (frontEq : front rows = x)
    (step : Unit x y) (dx : DOne x) (dy : DOne y) (hy : 3 ≤ HighCount y)
    (lowX : 2 ≤ FromT x) (lowY : 2 ≤ FromT y)
    (outX : CoreTileLean.outside ctx x = false) (outY : CoreTileLean.outside ctx y = false)
    (clearX : SharedClear ctx x) (clearY : SharedClear ctx y)
    (top : HighWord x = 240 → HighWord y = 240 → LowWord x = 14 ∨ LowWord y = 14) :
    y ∈ options ctx rows := by
  unfold options
  simp only [frontEq, beq_iff_eq, plen, if_false]
  refine List.mem_filter.mpr ⟨candidate_neighbor ctx step (slot_is_good ctx dy hy lowY outY clearY) top, ?_⟩
  by_cases hx : 3 ≤ HighCount x
  · simp [slot_is_good ctx dx hx lowX outX clearX]
  · have different : HighWord x ≠ HighWord y := fun eq => by
      have hh : HighCount x = HighCount y := congrArg (distance 0) eq
      omega
    change CoreTileLean.Enumeration.highWord x ≠ CoreTileLean.Enumeration.highWord y at different
    simp [different]

end EightGeometry

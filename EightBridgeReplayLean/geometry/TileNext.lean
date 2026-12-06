import TileShared

namespace EightGeometry

open CoreTileLean (Context distance)
open CoreTileLean.Enumeration (Prefix Reached Fits firstState front fromLeft push options)
open EightBridge (CenterObstruction)

private abbrev mask' (a : Axis) : Vertex := BitVec.ofNat 8 (2^a.val)

structure ReachedEnds (ctx : Context) (s : Prefix) : Prop where
  leftMin : 3 ≤ s.left.length
  rightMin : 3 ≤ s.right.length
  leftInitial : s.left.length = 3 → s.left = (firstState ctx).left
  rightInitial : s.right.length = 3 → s.right = (firstState ctx).right

theorem reached_ends {ctx : Context} {s : Prefix} (hs : Reached ctx s) : ReachedEnds ctx s := by
  induction hs with
  | start => exact ⟨by simp [firstState], by simp [firstState], fun _ => rfl, fun _ => rfl⟩
  | @next s x _ _ ih =>
    cases side : fromLeft s with
    | true =>
      have prev := ih.leftMin
      refine ⟨?_,?_,?_,?_⟩
      · simp [push,side]; omega
      · simpa [push,side] using ih.rightMin
      · intro eq
        simp [push,side] at eq
        omega
      · simpa [push,side] using ih.rightInitial
    | false =>
      have prev := ih.rightMin
      refine ⟨?_,?_,?_,?_⟩
      · simpa [push,side] using ih.leftMin
      · simp [push,side]; omega
      · simpa [push,side] using ih.leftInitial
      · intro eq
        simp [push,side] at eq
        omega

private theorem at_front {xs : List Vertex} (pos : 0 < xs.length) : xs[0]? = some (front xs) := by
  cases xs with
  | nil => simp at pos
  | cons a d => rfl

private theorem separated_rows {G : Vertex → Prop} {M : Nat} {p : Array Vertex}
    (v : RouteView G M p) {i j : Nat} {x y : Vertex} (ij : i < j)
    (xi : p[i]? = some x) (yj : p[j]? = some y) : x ≠ y := by
  intro same
  have t : Trail (Edge G) x y 0 := same ▸ .refl
  have lower := v.sep _ _ _ _ _ (by omega) xi yj t
  omega

structure IndexedNext (r : Array Vertex) (i j : Nat) (previous candidate : Vertex) : Prop where
  previousAt : r[i]? = some previous
  candidateAt : r[j]? = some candidate
  edge : Unit previous candidate

theorem next_left_indices {G : Vertex → Prop} {M : Nat} {r : Array Vertex}
    (p : ArrayRoute G 0 4 11 M r) {s : Prefix} {x : Vertex} {m : List Vertex}
    (l : 3 ≤ s.left.length) (fit : Fits s (x :: m) r.toList) :
    IndexedNext r (s.left.length - 1) s.left.length (front s.left) x := by
  have eq : r.toList = s.left.reverse ++ x :: (m ++ s.right) := by
    simpa [Fits,List.append_assoc] using fit
  have ppos : r[s.left.length-1]? = some (front s.left) := by
    rw [← Array.getElem?_toList,eq,List.getElem?_append_left (by rw [List.length_reverse]; omega)]
    rw [List.getElem?_reverse' (j := 0) (by omega)]
    exact at_front (by omega)
  have xpos : r[s.left.length]? = some x := by
    rw [← Array.getElem?_toList,eq,List.getElem?_append_right (by rw [List.length_reverse])]
    simp
  refine ⟨ppos,xpos,unit_of_adj (p.edges _ _ _ ppos ?_)⟩
  exact (show s.left.length = s.left.length - 1 + 1 by omega) ▸ xpos

theorem next_right_indices {G : Vertex → Prop} {M : Nat} {r : Array Vertex}
    (p : ArrayRoute G 0 4 11 M r) {s : Prefix} {x : Vertex} {m : List Vertex}
    (rmin : 3 ≤ s.right.length) (fit : Fits s (m ++ [x]) r.toList) :
    IndexedNext r (M + 1 - s.right.length) (M - s.right.length) (front s.right) x := by
  let head := s.left.reverse ++ m
  have eq : r.toList = head ++ x :: s.right := by
    simpa [Fits,List.append_assoc,head] using fit
  have lens := congrArg List.length eq
  simp only [Array.length_toList,p.size,List.length_append,List.length_cons] at lens
  have hlen : head.length = M - s.right.length := by omega
  have xpos : r[M - s.right.length]? = some x := by
    rw [← Array.getElem?_toList,eq,← hlen,List.getElem?_append_right (by omega)]
    simp
  have ppos : r[M + 1 - s.right.length]? = some (front s.right) := by
    rw [← Array.getElem?_toList,eq,show M + 1 - s.right.length = head.length + 1 by omega,
      List.getElem?_append_right (by omega)]
    simp only [Nat.add_sub_cancel_left,List.getElem?_cons_succ]
    exact at_front (by omega)
  refine ⟨ppos,xpos,unit_reverse (unit_of_adj (p.edges _ _ _ xpos ?_))⟩
  exact (show M + 1 - s.right.length = M - s.right.length + 1 by omega) ▸ ppos

theorem next_left_option {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = mask' e) (ctxF : ctx.f = mask' f)
    (out : ∀ x, Chosen G 0 x → CoreTileLean.outside ctx x = false)
    (r113 : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {s : Prefix} {x : Vertex} {m : List Vertex} (reached : Reached ctx s)
    (fit : Fits s (x :: m) r.toList) (pick : fromLeft s = true) :
    x ∈ options ctx s.left := by
  have long := h.length
  have ends := reached_ends reached
  have indices := next_left_indices P.route ends.leftMin fit
  have left_le : s.left.length ≤ s.right.length := by simpa [fromLeft] using pick
  have len := congrArg List.length fit
  simp only [Array.length_toList,P.route.size,List.length_append,List.length_reverse,List.length_cons] at len
  have l := ends.leftMin
  have rr := ends.rightMin
  by_cases atEntry : s.left.length = 3
  · have hx : r[3]? = some x := by simpa only [atEntry] using indices.candidateAt
    have eq : front s.left = atDE 4 e := by
      rw [ends.leftInitial atEntry]
      simp [front,firstState,ctxE,CoreTileLean.P,CoreTileLean.D,CoreTileLean.xor]
      rfl
    have away : x ≠ atD 4 := (separated_rows (P.view h) (by decide) P.leftD hx).symm
    exact route_options_entry h tower good lift P ctx ctxE ctxF out r113 r241 (.inl rfl)
      lift.hiE lift.notDE (by decide) (by omega) hx away lift.entry
      (eq ▸ indices.edge) _ atEntry eq
  · exact route_options_bulk h tower good lift P ctx ctxE ctxF out r113 r241
      (by omega) (by omega) (by omega) (by omega) indices.previousAt indices.candidateAt
      indices.edge _ atEntry rfl

theorem next_right_option {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = mask' e) (ctxF : ctx.f = mask' f)
    (out : ∀ x, Chosen G 0 x → CoreTileLean.outside ctx x = false)
    (r113 : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {s : Prefix} {x : Vertex} {m : List Vertex} (reached : Reached ctx s)
    (fit : Fits s (m ++ [x]) r.toList) (pick : fromLeft s = false) :
    x ∈ options ctx s.right := by
  have long := h.length
  have ends := reached_ends reached
  have indices := next_right_indices P.route ends.rightMin fit
  have right_lt : s.right.length < s.left.length := by simpa [fromLeft, Nat.not_le] using pick
  have len := congrArg List.length fit
  simp only [Array.length_toList,P.route.size,List.length_append,List.length_reverse,
    List.length_cons,List.length_nil,Nat.zero_add] at len
  have l := ends.leftMin
  have rr := ends.rightMin
  by_cases atEntry : s.right.length = 3
  · have hx : r[M - 3]? = some x := by simpa only [atEntry] using indices.candidateAt
    have eq : front s.right = atDE 11 f := by
      rw [ends.rightInitial atEntry]
      simp [front,firstState,ctxF,CoreTileLean.Q,CoreTileLean.D,CoreTileLean.xor] <;> rfl
    have away : x ≠ atD 11 := separated_rows (P.view h) (by omega) hx P.rightD
    exact route_options_entry h tower good lift P ctx ctxE ctxF out r113 r241 (.inr rfl)
      lift.hiF lift.notDF (by omega) (by omega) hx away lift.exit
      (eq ▸ indices.edge) _ atEntry eq
  · exact route_options_bulk h tower good lift P ctx ctxE ctxF out r113 r241
      (by omega) (by omega) (by omega) (by omega) indices.previousAt indices.candidateAt
      indices.edge _ atEntry rfl

end EightGeometry

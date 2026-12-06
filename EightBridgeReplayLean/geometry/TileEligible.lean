import TileNext
import TileTimeGuard

open scoped symmDiff

namespace EightGeometry

open EightBridge (CenterObstruction)
open CoreTileLean (Context adj distance)
open CoreTileLean.Enumeration (Prefix Reached Fits eligible lengthBound push spread)

set_option maxRecDepth 20000

private theorem row_xor (x y : Vertex) :
    CubeModel.row (x ^^^ y) = CubeModel.row x ∆ CubeModel.row y := by
  ext i
  simp only [CubeModel.mem_row, BitVec.getLsbD_xor, Finset.mem_symmDiff]
  cases x.getLsbD i.val <;> cases y.getLsbD i.val <;> decide

private theorem dist_eq (x y : Vertex) : distance x y = CubeModel.dist x y := by
  have tab : ∀ v : Fin 256, distance 0 (BitVec.ofFin v) =
    (CubeModel.row (BitVec.ofFin v : Vertex)).card := by decide
  have eq := tab (x ^^^ y).toFin
  have hxy : distance x y = distance 0 (x ^^^ y) := by
    simp [distance, CoreTileLean.xor]
  exact hxy.trans (eq.trans (congrArg Finset.card (row_xor x y)))

private theorem distance_symm (x y : Vertex) : distance x y = distance y x := by
  simp only [dist_eq, CubeModel.dist, symmDiff_comm]

private theorem adj_one {x y : Vertex} (one : distance x y = 1) : adj x y = true := by
  have tab : ∀ v : Fin 256, distance 0 (BitVec.ofFin v) = 1 →
      CoreTileLean.axes.contains (BitVec.ofFin v) = true := by decide
  have hxy : distance x y = distance 0 (x ^^^ y) := by
    simp [distance, CoreTileLean.xor]
  exact tab (x ^^^ y).toFin (hxy.symm ▸ one)

private theorem spread_mono {a b : Vertex} {r s : Nat} (ok : spread a b s = true)
    (le : r ≤ s) : spread a b r = true := by
  have h : (distance a b ≠ 1 ∨ s ≤ 1) ∧ (distance a b ≠ 2 ∨ s ≤ 4) := by
    simpa [spread] using ok
  have v : (distance a b ≠ 1 ∨ r ≤ 1) ∧ (distance a b ≠ 2 ∨ r ≤ 4) :=
    ⟨h.1.elim Or.inl (fun x => .inr (le.trans x)), h.2.elim Or.inl (fun x => .inr (le.trans x))⟩
  simpa [spread] using v

private theorem spread_swap {a b : Vertex} {r : Nat} (ok : spread a b r = true) :
    spread b a r = true := by
  unfold spread at ok ⊢
  rw [distance_symm b a]
  exact ok

private theorem route_spread {G : Vertex → Prop} {M : Nat} {r : Array Vertex}
    (h : CenterObstruction G M) (p : ArrayRoute G 0 4 11 M r) (v : RouteView G M r)
    {i j : Nat} {a b : Vertex} (ha : r[i]? = some a) (hb : r[j]? = some b) (ij : i ≤ j) :
    spread a b (j-i) = true := by
  have jl : j ≤ M := by
    have jt := (Array.getElem?_eq_some_iff.mp hb).1
    rw [p.size] at jt
    omega
  have one : distance a b ≠ 1 ∨ j - i ≤ 1 := by
    by_cases d : distance a b = 1
    · have e : Edge G a b := ⟨unit_of_adj (adj_one d),(v.base _ _ ha).1,(v.base _ _ hb).1⟩
      exact .inr (v.sep _ _ _ _ _ ij ha hb (Trail.single e))
    · exact .inl d
  have two : distance a b ≠ 2 ∨ j - i ≤ 4 := by
    by_cases d : distance a b = 2
    · right
      by_contra! large
      have dx : CubeModel.dist a b = 2 := (dist_eq a b).symm.trans d
      have blocked : ¬ CubeModel.Short G a b := by
        intro fast
        obtain ⟨n,n4,t⟩ := tooShort_of_short dx fast
        have lower := v.sep _ _ _ _ _ ij ha hb t
        omega
      have t := trail_of_array_segment (fun i x hx => (v.base i x hx).1) p.edges ha hb ij
      have lower := h.minimum _ _ _ (EightBridge.bad_iff.mpr ⟨dx,t.reach,blocked⟩) t
      omega
    · exact .inl d
  simpa [spread] using And.intro one two

private theorem prefix_occurrences {M : Nat} {r : Array Vertex} {s : Prefix}
    (size : r.size = M + 1) {m : List Vertex} (fit : Fits s m r.toList) :
    (∀ (j : Nat) (y : Vertex), s.left.reverse[j]? = some y → j < s.left.length ∧ r[j]? = some y) ∧
      (∀ (j : Nat) (y : Vertex), s.right.reverse[j]? = some y → j < s.right.length ∧ r[M-j]? = some y) := by
  have eq : r.toList = s.left.reverse ++ m ++ s.right := fit
  have eqR : r.toList = (s.left.reverse ++ m) ++ s.right := by simpa [List.append_assoc] using eq
  have len := congrArg List.length eqR
  simp only [Array.length_toList,size,List.length_append,List.length_reverse] at len
  constructor
  · intro j y hj
    have lt := (List.getElem?_eq_some_iff.mp hj).1
    rw [List.length_reverse] at lt
    refine ⟨lt,?_⟩
    rw [← Array.getElem?_toList,eqR,List.getElem?_append_left (by simp; omega),
      List.getElem?_append_left (by simpa using lt)]
    exact hj
  · intro j y hj
    have lt := (List.getElem?_eq_some_iff.mp hj).1
    rw [List.length_reverse] at lt
    refine ⟨lt,?_⟩
    rw [← Array.getElem?_toList,eqR,List.getElem?_append_right (by simp; omega)]
    rw [List.getElem?_reverse' (j := s.right.length - 1 - j) (by omega)] at hj
    simp only [List.length_append,List.length_reverse]
    rw [show M - j - (s.left.length + m.length) = s.right.length - 1 - j by omega]
    exact hj

private theorem get_of_mem {xs : List Vertex} {x : Vertex} (p : x ∈ xs) :
    ∃ j : Nat, xs[j]? = some x := by
  obtain ⟨j,hj,e⟩ := List.mem_iff_getElem.mp p
  exact ⟨j, by rw [List.getElem?_eq_getElem hj,e]⟩

private theorem no_repeat {G : Vertex → Prop} {M : Nat} {r : Array Vertex}
    (v : RouteView G M r) {i j : Nat} {x : Vertex} (hi : r[i]? = some x) (hj : r[j]? = some x) :
    i = j := by
  by_cases e : i ≤ j
  · have lo := v.sep _ _ _ _ 0 e hi hj Trail.refl
    omega
  · have lo := v.sep _ _ _ _ 0 (by omega) hj hi Trail.refl
    omega

private abbrev bit (a : Axis) : Vertex := BitVec.ofNat 8 (2^a.val)

private theorem eligible_indexed {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = bit e) (ctxF : ctx.f = bit f)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    (s : Prefix) (side : Bool) (x : Vertex)
    (bound : lengthBound (push s x side) ≤ M) :
    let fwd := if side then s.left else s.right
    let rev := if side then s.right else s.left
    let t := fwd.length
    1 ≤ t → t + rev.length ≤ M → t < M →
      r[if side then t else M-t]? = some x →
      (∀ (j : Nat) (a : Vertex), fwd.reverse[j]? = some a → j < t ∧
        r[if side then j else M-j]? = some a) →
      (∀ (j : Nat) (a : Vertex), rev.reverse[j]? = some a → j < rev.length ∧
        r[if side then M-j else j]? = some a) →
      eligible ctx s x side = true := by
  dsimp only
  intro lo fitsT hi hx before after
  let fwd := if side then s.left else s.right
  let rev := if side then s.right else s.left
  let t := fwd.length
  change 1 ≤ t at lo
  change t < M at hi
  have v := P.view h
  have noF : x ∉ fwd := by
    intro chosen
    obtain ⟨j,hj⟩ := get_of_mem (List.mem_reverse.mpr chosen)
    have ⟨lt,atJ⟩ := before j x hj
    have eq := no_repeat v hx atJ
    cases side <;> simp_all <;> omega
  have noR : x ∉ rev := by
    intro chosen
    obtain ⟨j,hj⟩ := get_of_mem (List.mem_reverse.mpr chosen)
    have ⟨lt,atJ⟩ := after j x hj
    have eq := no_repeat v hx atJ
    cases side <;> simp_all <;> omega
  have spreadF : fwd.reverse.zipIdx.all (fun p => spread x p.1 (t-p.2)) = true := by
    apply List.all_eq_true.mpr
    rintro ⟨a,j⟩ hj
    have ⟨lt,atJ⟩ := before j a (List.mk_mem_zipIdx_iff_getElem?.mp hj)
    dsimp only
    cases side with
    | true =>
      have q := route_spread h P.route v atJ hx (by simp_all; omega)
      exact spread_swap q
    | false =>
      have q := route_spread h P.route v hx atJ (by simp_all; omega)
      change spread x a (t-j) = true
      exact spread_mono q (by simp_all [t,fwd]; omega)
  have spreadR : rev.reverse.zipIdx.all
      (fun p => spread x p.1 (lengthBound (push s x side)-t-p.2)) = true := by
    apply List.all_eq_true.mpr
    rintro ⟨a,j⟩ hj
    have ⟨lt,atJ⟩ := after j a (List.mk_mem_zipIdx_iff_getElem?.mp hj)
    dsimp only
    cases side with
    | true =>
      have q := route_spread h P.route v hx atJ (by simp_all; omega)
      exact spread_mono q (by simp_all [t,fwd]; omega)
    | false =>
      have q := route_spread h P.route v atJ hx (by simp_all; omega)
      exact spread_mono (spread_swap q) (by simp_all [t,fwd]; omega)
  cases side with
  | true =>
    have clear : (ctx.type != 3 || CoreTileLean.Enumeration.width (CoreTileLean.Enumeration.highWord x) != 3 ||
        (((x &&& ctx.e) == 0 || CoreTileLean.Enumeration.timeOK (distance (LowWord x) 4) t) &&
         ((x &&& ctx.f) == 0 || CoreTileLean.Enumeration.timeOK (distance (LowWord x) 11)
           (lengthBound (push s x true)-t)))) = true := by
      by_cases typ : ctx.type = 3
      · by_cases rank : HighCount x = 3
        · have result := case_three_row_time_ok h good lift P (r241 typ)
            (i := t) (j := t) (k := lengthBound (push s x true)-t) lo hi hx (Nat.le_refl _) (by omega)
          have result := result.resolve_left (by exact not_not.mpr rank)
          simp only [typ, beq_self_eq_true, Bool.not_true, Bool.false_or]
          change (HighCount x != 3 || _) = true
          simpa [rank,ctxE,ctxF] using result
        · change (ctx.type != 3 || HighCount x != 3 || _) = true
          simp [rank]
      · simp [typ]
    have unvisited : (!(s.left.contains x || s.right.contains x)) = true := by
      simpa [fwd,rev,List.contains_iff_mem] using (show x ∉ fwd ∧ x ∉ rev from ⟨noF,noR⟩)
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨unvisited,clear⟩,spreadF⟩,spreadR⟩
  | false =>
    have clear : (ctx.type != 3 || CoreTileLean.Enumeration.width (CoreTileLean.Enumeration.highWord x) != 3 ||
        (((x &&& ctx.f) == 0 || CoreTileLean.Enumeration.timeOK (distance (LowWord x) 11) t) &&
         ((x &&& ctx.e) == 0 || CoreTileLean.Enumeration.timeOK (distance (LowWord x) 4)
           (lengthBound (push s x false)-t)))) = true := by
      by_cases typ : ctx.type = 3
      · by_cases rank : HighCount x = 3
        · have result := case_three_row_time_ok h good lift P (r241 typ)
            (i := M-t) (j := lengthBound (push s x false)-t) (k := t)
            (by omega) (by omega) hx (by omega) (by omega)
          have result := result.resolve_left (by exact not_not.mpr rank)
          simp only [typ, beq_self_eq_true, Bool.not_true, Bool.false_or]
          change (HighCount x != 3 || _) = true
          rw [Bool.and_comm] at result
          simpa [rank,ctxE,ctxF] using result
        · change (ctx.type != 3 || HighCount x != 3 || _) = true
          simp [rank]
      · simp [typ]
    have unvisited : (!(s.right.contains x || s.left.contains x)) = true := by
      simpa [fwd,rev,List.contains_iff_mem] using (show x ∉ fwd ∧ x ∉ rev from ⟨noF,noR⟩)
    exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
      ⟨Bool.and_eq_true_iff.mpr ⟨unvisited,clear⟩,spreadF⟩,spreadR⟩

theorem next_left_eligible {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = bit e) (ctxF : ctx.f = bit f)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {s : Prefix} {x : Vertex} {m : List Vertex} (reached : Reached ctx s)
    (fit : Fits s (x :: m) r.toList) (bound : lengthBound (push s x true) ≤ M) :
    eligible ctx s x true = true := by
  have ends := reached_ends reached
  have I := next_left_indices P.route ends.leftMin fit
  have pos := prefix_occurrences P.route.size fit
  have len := congrArg List.length fit
  simp only [Array.length_toList,P.route.size,List.length_append,List.length_reverse,List.length_cons] at len
  have lh := ends.leftMin
  have rh := ends.rightMin
  exact eligible_indexed h good lift P ctx ctxE ctxF r241 s true x bound
    (by simp; omega) (by simp; omega) (by simp; omega) I.candidateAt pos.1 pos.2

theorem next_right_eligible {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = bit e) (ctxF : ctx.f = bit f)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {s : Prefix} {x : Vertex} {m : List Vertex} (reached : Reached ctx s)
    (fit : Fits s (m ++ [x]) r.toList) (bound : lengthBound (push s x false) ≤ M) :
    eligible ctx s x false = true := by
  have ends := reached_ends reached
  have I := next_right_indices P.route ends.rightMin fit
  have pos := prefix_occurrences P.route.size fit
  have len := congrArg List.length fit
  simp only [Array.length_toList,P.route.size,List.length_append,List.length_reverse,
    List.length_cons,List.length_nil,Nat.zero_add] at len
  have lh := ends.leftMin
  have rh := ends.rightMin
  exact eligible_indexed h good lift P ctx ctxE ctxF r241 s false x bound
    (by simp; omega) (by simp; omega) (by simp; omega) I.candidateAt pos.2 pos.1

theorem route_prefix_join {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (P : TileCenterPath G M e f r)
    {ctx : Context} {s : Prefix} {m : List Vertex} (reached : Reached ctx s) (fit : Fits s m r.toList) :
    adj (CoreTileLean.Enumeration.front s.left) (CoreTileLean.Enumeration.front s.right) = true ↔ m = [] := by
  have ends := reached_ends reached
  have l := ends.leftMin
  have rr := ends.rightMin
  have len := congrArg List.length fit
  simp only [Array.length_toList,P.route.size,List.length_append,List.length_reverse] at len
  have pos := prefix_occurrences P.route.size fit
  have head {xs : List Vertex} (bound : 1 ≤ xs.length) :
      xs.reverse[xs.length - 1]? = some (CoreTileLean.Enumeration.front xs) := by
    rw [List.getElem?_reverse' (j := 0) (by omega)]
    cases xs with
    | nil => simp at bound
    | cons a tl => rfl
  have atL := (pos.1 (s.left.length-1) _ (head (by omega))).2
  have atR := (pos.2 (s.right.length-1) _ (head (by omega))).2
  constructor
  · intro edge
    have V := P.view h
    have one : Edge G (CoreTileLean.Enumeration.front s.left) (CoreTileLean.Enumeration.front s.right) :=
      ⟨unit_of_adj edge,(V.base _ _ atL).1,(V.base _ _ atR).1⟩
    have d := V.sep _ _ _ _ _ (by omega) atL atR (Trail.single one)
    exact List.length_eq_zero_iff.mp (by omega)
  · rintro rfl
    have same : s.left.length - 1 + 1 = M - (s.right.length - 1) := by simp at len; omega
    exact P.route.edges _ _ _ atL (same.symm ▸ atR)

theorem route_prefix_init {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (P : TileCenterPath G M e f r) (long : 12 ≤ M) (cap : M ≤ 52)
    (ctx : Context) (ctxE : ctx.e = bit e) (ctxF : ctx.f = bit f) :
    ∃ m : List Vertex, m.length ≤ 52 ∧ Fits (CoreTileLean.Enumeration.firstState ctx) m r.toList := by
  let xs := r.toList
  have dim : xs.length = M + 1 := P.route.size
  have front : xs.take 3 = [4,atD 4,atDE 4 e] := by
    apply List.ext_getElem?
    intro i
    rw [List.getElem?_take]
    by_cases small : i < 3
    · have parts : i = 0 ∨ i = 1 ∨ i = 2 := by omega
      rcases parts with rfl | rfl | rfl
      · simpa [xs] using P.route.first
      · simpa [xs] using P.leftD
      · simpa [xs] using P.leftEntry
    · rw [if_neg small]
      exact (List.getElem?_eq_none_iff.mpr (by simp; omega)).symm
  have back : xs.drop (M-2) = [atDE 11 f,atD 11,11] := by
    apply List.ext_getElem?
    intro i
    rw [List.getElem?_drop]
    by_cases small : i < 3
    · have parts : i = 0 ∨ i = 1 ∨ i = 2 := by omega
      rcases parts with rfl | rfl | rfl
      · simpa [xs] using P.rightEntry
      · have ar : M - 2 + 1 = M - 1 := by omega
        simpa [xs,ar] using P.rightD
      · have ar : M - 2 + 2 = M := by omega
        simpa [xs,ar] using P.route.last
    · rw [List.getElem?_eq_none_iff.mpr (by rw [dim]; omega),
        List.getElem?_eq_none_iff.mpr (by simp; omega)]
  let m := (xs.drop 3).take (M-5)
  have ml : m.length ≤ 52 := by simp [m]; omega
  have eq : xs = xs.take 3 ++ m ++ xs.drop (M-2) := by
    have d : (xs.drop 3).drop (M - 5) = xs.drop (M - 2) := by
      rw [List.drop_drop,show 3 + (M - 5) = M - 2 by omega]
    rw [List.append_assoc,← d,show m = (xs.drop 3).take (M-5) from rfl,List.take_append_drop,
      List.take_append_drop]
  refine ⟨m,ml,?_⟩
  unfold Fits
  rw [front,back] at eq
  have lf : (CoreTileLean.Enumeration.firstState ctx).left.reverse = [4,atD 4,atDE 4 e] := by
    simp [CoreTileLean.Enumeration.firstState,ctxE,CoreTileLean.P,CoreTileLean.D,CoreTileLean.xor] <;> rfl
  have rf : (CoreTileLean.Enumeration.firstState ctx).right = [atDE 11 f,atD 11,11] := by
    simp [CoreTileLean.Enumeration.firstState,ctxF,CoreTileLean.Q,CoreTileLean.D,CoreTileLean.xor] <;> rfl
  simpa only [lf,rf] using eq

theorem path_laws_of_bounds {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = bit e) (ctxF : ctx.f = bit f)
    (out : ∀ x, Chosen G 0 x → CoreTileLean.outside ctx x = false)
    (r113 : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    (cap : M ≤ 52)
    (atBound : ∀ s m, Reached ctx s → Fits s m r.toList → lengthBound s ≤ M)
    (leftBound : ∀ s x m, Reached ctx s → Fits s (x :: m) r.toList → lengthBound (push s x true) ≤ M)
    (rightBound : ∀ s x m, Reached ctx s → Fits s (m ++ [x]) r.toList → lengthBound (push s x false) ≤ M) :
    CoreTileLean.Enumeration.PathLaws ctx r.toList := by
  have len : r.toList.length - 1 = M := by rw [Array.length_toList,P.route.size]; omega
  refine ⟨route_prefix_init P h.length cap ctx ctxE ctxF, by rwa [len], ?_, ?_, ?_, ?_⟩
  · intro s m reached fit
    rw [len]
    exact atBound s m reached fit
  · intro s m reached fit
    exact route_prefix_join h P reached fit
  · intro s x m reached fit pick
    exact ⟨next_left_option h tower good lift P ctx ctxE ctxF out r113 r241 reached fit pick,
      next_left_eligible h good lift P ctx ctxE ctxF r241 reached fit (leftBound s x m reached fit)⟩
  · intro s x m reached fit pick
    exact ⟨next_right_option h tower good lift P ctx ctxE ctxF out r113 r241 reached fit pick,
      next_right_eligible h good lift P ctx ctxE ctxF r241 reached fit (rightBound s x m reached fit)⟩

end EightGeometry

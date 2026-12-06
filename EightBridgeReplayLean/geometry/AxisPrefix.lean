import IndexedAxes
import Spread

namespace EightBridge

open EightGeometry
open CoreTileLean (Context xor D P Q)
open CoreTileLean.Enumeration (Prefix Reached Fits fromLeft push front)

theorem axisMask_succ_start (p : Array (BitVec 8)) (i k : Nat) :
    axisMask p i (k+1) = (p[i]?.getD 0 ^^^ p[i+1]?.getD 0) ||| axisMask p (i+1) k := by
  induction k with
  | zero => simp [axisMask]
  | succ k ih =>
    rw [axisMask, ih, axisMask]
    simp [Nat.add_assoc,Nat.add_comm 1 k,BitVec.or_assoc]

inductive Built (c : Context) : Prefix → Prop where
  | start : Built c (CoreTileLean.Enumeration.firstState c)
  | step {s : Prefix} (old : Built c s) (x : BitVec 8) (side : Bool) : Built c (push s x side)

theorem Built.of_reached {c : Context} {s : Prefix} (h : Reached c s) : Built c s := by
  induction h with
  | start => exact .start
  | next _ _ ih => exact .step ih _ _

private theorem nonempty_built {c : Context} {s : Prefix} (h : Built c s) :
    s.left ≠ [] ∧ s.right ≠ [] := by
  induction h with
  | start => simp [CoreTileLean.Enumeration.firstState]
  | @step s old x side ih => cases side <;> simp [push,ih]

theorem fits_left_front {s : Prefix} {m p : List (BitVec 8)} (h : Fits s m p) (hs : s.left ≠ []) :
    p.toArray[s.left.length - 1]? = some (front s.left) := by
  cases l : s.left with
  | nil => exact (hs l).elim
  | cons x tail =>
    unfold Fits at h
    rw [h,l,List.reverse_cons,List.getElem?_toArray]
    simp only [List.append_assoc]
    rw [List.getElem?_append_right (by simp)]
    simp [front,List.length_reverse]

theorem fits_right_front {s : Prefix} {m p : List (BitVec 8)} (h : Fits s m p) (hs : s.right ≠ []) :
    p.toArray[s.left.length + m.length]? = some (front s.right) := by
  cases r : s.right with
  | nil => exact (hs r).elim
  | cons x tail =>
    unfold Fits at h
    rw [h, r, List.getElem?_toArray, List.getElem?_append_right (by simp [List.length_reverse])]
    simp [front,List.length_reverse]

private theorem used_first_state (c : Context) (p m : List (BitVec 8))
    (h : Fits (CoreTileLean.Enumeration.firstState c) m p) :
    (CoreTileLean.Enumeration.firstState c).used = axisMask p.toArray 0 2 |||
      axisMask p.toArray (3 + m.length) 2 := by
  have eq : p = [P, xor P D, xor (xor P D) c.e] ++
      m ++ [xor (xor Q D) c.f, xor Q D, Q] := h
  have getLeft (i : Nat) (hi : i < 3) :
      p.toArray[i]? = ([P,xor P D,xor (xor P D) c.e] : List (BitVec 8))[i]? := by
    rw [eq,List.getElem?_toArray]
    simp only [List.append_assoc]
    rw [List.getElem?_append_left (by simpa using hi)]
  have getRight (i : Nat) : p.toArray[3 + m.length + i]? =
      ([xor (xor Q D) c.f,xor Q D,Q] : List (BitVec 8))[i]? := by
    rw [eq,List.getElem?_toArray,List.getElem?_append_right (by simp; omega)]
    have num : 3 + m.length + i - (([P,xor P D,xor (xor P D) c.e] : List (BitVec 8)) ++ m).length = i := by
      simp; omega
    rw [num]
  simp only [CoreTileLean.Enumeration.firstState,axisMask,Nat.zero_add,
    getLeft 0 (by decide),getLeft 1 (by decide),getLeft 2 (by decide),getRight 0,getRight 1,getRight 2]
  have cancel (a b : BitVec 8) : a ^^^ xor a b = b := by
    change a ^^^ (a ^^^ b) = b
    rw [← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]
  have cancel' (a b : BitVec 8) : xor a b ^^^ a = b := by
    change (a ^^^ b) ^^^ a = b
    rw [BitVec.xor_comm (a ^^^ b),← BitVec.xor_assoc,BitVec.xor_self,BitVec.zero_xor]
  simp only [Option.getD_some,List.getElem?_cons_zero,List.getElem?_cons_succ,cancel,cancel']
  change D ||| c.e ||| c.f = ((0 : BitVec 8) ||| D ||| c.e) ||| ((0 : BitVec 8) ||| c.f ||| D)
  have zero (x : BitVec 8) : (0 : BitVec 8) ||| x = x := BitVec.zero_or
  rw [zero,zero]
  ext i
  simp only [BitVec.getElem_or]
  cases D[i] <;> cases c.e[i] <;> cases c.f[i] <;> decide

theorem used_of_fits {c : Context} {s : Prefix} {p m : List (BitVec 8)}
    (reach : Built c s) (fit : Fits s m p) :
    s.used = axisMask p.toArray 0 (s.left.length - 1) |||
      axisMask p.toArray (s.left.length + m.length) (s.right.length - 1) := by
  induction reach generalizing m with
  | start => exact used_first_state c p m fit
  | @step s old x side ih =>
    have ⟨ls,rs⟩ := nonempty_built old
    have ll : 0 < s.left.length := List.length_pos_iff.mpr ls
    have rr : 0 < s.right.length := List.length_pos_iff.mpr rs
    cases side
    · have prev : Fits s (m ++ [x]) p := by simpa [Fits,push,List.append_assoc] using fit
      have atOld := fits_right_front prev rs
      have atNew := fits_right_front fit (by simp [push])
      have ind : s.left.length + (m ++ [x]).length = (s.left.length + m.length) + 1 := by
        simp [Nat.add_assoc]
      have count : (x :: s.right).length - 1 = (s.right.length - 1) + 1 := by simp; omega
      change s.used ||| (front s.right ^^^ x) = axisMask p.toArray 0 (s.left.length - 1) |||
        axisMask p.toArray (s.left.length + m.length) ((x :: s.right).length - 1)
      rw [ih prev,ind,count,axisMask_succ_start]
      rw [ind] at atOld
      change p.toArray[s.left.length + m.length]? = some x at atNew
      simp only [atOld,atNew,Option.getD_some]
      rw [BitVec.xor_comm (front s.right) x]
      ac_rfl
    · have prev : Fits s (x :: m) p := by
        simpa [Fits,push,List.reverse_cons,List.append_assoc] using fit
      have atOld := fits_left_front prev ls
      have atNew := fits_left_front fit (by simp [push])
      have ind : (x :: s.left).length - 1 = s.left.length := by simp
      have nIndex : 0+(s.left.length-1)+1 = s.left.length := by omega
      have rIndex : (x :: s.left).length + m.length = s.left.length + (x :: m).length := by simp; omega
      have lCount : (x :: s.left).length - 1 = (s.left.length - 1)+1 := by simp; omega
      change p.toArray[(x :: s.left).length - 1]? = some x at atNew
      rw [ind] at atNew
      change s.used ||| (front s.left ^^^ x) = axisMask p.toArray 0 ((x :: s.left).length - 1) |||
        axisMask p.toArray ((x :: s.left).length + m.length) (s.right.length - 1)
      rw [ih prev,rIndex,lCount,axisMask]
      simp only [Nat.zero_add] at nIndex ⊢
      simp only [nIndex,atOld,atNew,Option.getD_some]
      ac_rfl

theorem fitted_prefix_bound {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {r : Array (BitVec 8)} (route : ArrayRoute G 0 4 11 n r)
    {c : Context} {s : Prefix} {m : List (BitVec 8)} (seen : Built c s) (fit : Fits s m r.toList) :
    CoreTileLean.Enumeration.lengthBound s ≤ n := by
  obtain ⟨ls,rs⟩ := nonempty_built seen
  have ll := List.length_pos_iff.mpr ls
  have rr := List.length_pos_iff.mpr rs
  have size := congrArg List.length fit
  simp only [Array.length_toList,route.size,List.length_append,List.length_reverse] at size
  let i := s.left.length - 1
  let j := s.left.length + m.length
  let k := s.right.length - 1
  have ai : r[i]? = some (front s.left) := by simpa [i] using fits_left_front fit ls
  have aj : r[j]? = some (front s.right) := by simpa [j] using fits_right_front fit rs
  have inext : i + (m.length+1) = j := by dsimp [i,j]; omega
  have last : j+k = n := by dsimp [j,k]; omega
  have member : ∀ (a : Nat) z, r[a]? = some z → G z := fun a z eq => (route.selected a z eq).1
  have fore := used_trail_of_array_segment member route.edges route.first
    (show r[0+i]? = some (front s.left) by simpa using ai)
  have mid := used_trail_of_array_segment member route.edges ai (show r[i + (m.length+1)]? = _ by rwa [inext])
  have aft := used_trail_of_array_segment member route.edges aj (show r[j+k]? = _ by rw [last]; exact route.last)
  have used := used_of_fits seen fit
  have g : CubeModel.row s.used = CubeModel.row (axisMask r 0 i) ∪ CubeModel.row (axisMask r j k) := by
    rw [← row_union]
    simpa [i,j,k] using congrArg CubeModel.row used
  exact h.prefix_length_bound s fore mid aft g (by dsimp [i,k]; omega)
    (by dsimp [i,k]; omega)

theorem fitted_prefix_join {G : BitVec 8 → Prop} {n : Nat} (h : CenterObstruction G n)
    {r : Array (BitVec 8)} (route : ArrayRoute G 0 4 11 n r)
    {c : Context} {s : Prefix} {m : List (BitVec 8)} (seen : Built c s) (fit : Fits s m r.toList) :
    (CoreTileLean.adj (front s.left) (front s.right) = true ↔ m = []) := by
  obtain ⟨ls,rs⟩ := nonempty_built seen
  have ll := List.length_pos_iff.mpr ls
  have ai : r[s.left.length-1]? = some (front s.left) := by simpa using fits_left_front fit ls
  have aj : r[s.left.length+m.length]? = some (front s.right) := by simpa using fits_right_front fit rs
  constructor
  · intro adj
    have ord : s.left.length-1 ≤ s.left.length+m.length := by omega
    have small := (h.index_bounds route ai aj ord).2.1 adj
    exact List.length_eq_zero_iff.mp (by omega)
  · rintro rfl
    have eq : s.left.length - 1 + 1 = s.left.length + ([ ] : List (BitVec 8)).length := by simp; omega
    exact route.edges _ _ _ ai (by rw [eq]; exact aj)

end EightBridge

import TileConstraints

namespace CoreTileLean
namespace Enumeration

local infixl:65 " +^ " => CoreTileLean.xor

structure Prefix where
  left : List Vertex
  right : List Vertex
  used : Vertex
  deriving Inhabited

def firstState (c : Context) : Prefix :=
  ⟨[P +^ D +^ c.e,P +^ D,P],[Q +^ D +^ c.f,Q +^ D,Q],D ||| c.e ||| c.f⟩

def front (p : List Vertex) : Vertex := p.headD 0

def lengthBound (s : Prefix) : Nat :=
  let diff := front s.left +^ front s.right
  let unused := 255 &&& ~~~(s.used ||| diff)
  max 12 (s.left.length + s.right.length - 2 + distance 0 diff + 2*distance 0 unused)

def width (x : Vertex) : Nat := distance 0 x

def highWord (x : Vertex) : Vertex := x &&& 240

def lowWord (x : Vertex) : Vertex := x &&& 15

def distanceT (x : Vertex) : Nat := distance (lowWord x) 1

def good (c : Context) (x : Vertex) : Bool :=
  ((x &&& D) != 0) && (3 ≤ width (highWord x)) && (2 ≤ distanceT x) &&
    !(outside c x) &&
    !(c.type == 3 && highWord x == (D ||| c.e ||| c.f) && distance (lowWord x) P == 2)

def neighbors (c : Context) (x : Vertex) : List Vertex :=
  (axes.map (fun k => x +^ k)).filter (fun y =>
    good c y && (highWord x != 240 || highWord y != 240 || lowWord x == 14 || lowWord y == 14))

def options (c : Context) (p : List Vertex) : List Vertex :=
  let x := front p
  if p.length == 3 then
    neighbors c x ++ (low.map (fun k => x +^ k)).filter
      (fun y => 2 ≤ distanceT y && !(outside c y))
  else
    (neighbors c x).filter (fun y => good c x || highWord x != highWord y)

def push (s : Prefix) (x : Vertex) (fromLeft : Bool) : Prefix :=
  if fromLeft then ⟨x :: s.left,s.right,s.used ||| (front s.left +^ x)⟩
  else ⟨s.left,x :: s.right,s.used ||| (front s.right +^ x)⟩

def timeOK (d t : Nat) : Bool :=
  if d == 0 then t ≤ 3 else if d == 1 then t ≤ 4 else if d == 2 then t ≤ 7 else true

def spread (x v : Vertex) (gap : Nat) : Bool :=
  let d := distance x v
  (d != 1 || gap ≤ 1) && (d != 2 || gap ≤ 4)

def eligible (c : Context) (s : Prefix) (x : Vertex) (fromLeft : Bool) : Bool :=
  let fwd := if fromLeft then s.left else s.right
  let rev := if fromLeft then s.right else s.left
  let entry := if fromLeft then c.e else c.f
  let exit := if fromLeft then c.f else c.e
  let pole := if fromLeft then P else Q
  let other := if fromLeft then Q else P
  let t := fwd.length
  let bound := lengthBound (push s x fromLeft)
  !(fwd.contains x || rev.contains x) &&
  (c.type != 3 || width (highWord x) != 3 ||
    (((x &&& entry) == 0 || timeOK (distance (lowWord x) pole) t) &&
     ((x &&& exit) == 0 || timeOK (distance (lowWord x) other) (bound-t)))) &&
  (fwd.reverse.zipIdx.all (fun (v,j) => spread x v (t-j))) &&
  (rev.reverse.zipIdx.all (fun (v,j) => spread x v (bound-t-j)))

def fromLeft (s : Prefix) : Bool := s.left.length ≤ s.right.length

def moves (c : Context) (s : Prefix) : List Vertex :=
  (options c (if fromLeft s then s.left else s.right)).filter
    (fun x => eligible c s x (fromLeft s))

/-- Optional result of processing a state before following any further moves.
The inner option distinguishes a pruned state from a complete candidate. -/
def terminal (s : Prefix) : Option (Option (List Vertex)) :=
  let bound := lengthBound s
  if 52 < bound then some none else
  if adj (front s.left) (front s.right) then
    if s.left.length + s.right.length - 1 < bound then some none
    else some (some (s.left.reverse ++ s.right))
  else none

def check (c : Context) (covered : List Vertex → Bool) : Nat → Prefix → Bool
  | fuel,s => match terminal s with
    | some none => true
    | some (some p) => covered p
    | none => match fuel with
      | 0 => false
      | fuel + 1 => (moves c s).all (fun x => check c covered fuel (push s x (fromLeft s)))

inductive Reached (c : Context) : Prefix → Prop
  | start : Reached c (firstState c)
  | next {s x} : Reached c s → x ∈ moves c s → Reached c (push s x (fromLeft s))

def Fits (s : Prefix) (m p : List Vertex) : Prop := p = s.left.reverse ++ m ++ s.right

/-- Exact finite-path conditions used by the geometric search. The prefix
bounds and move guards are evaluated independently of the route corpus. -/
structure PathLaws (c : Context) (p : List Vertex) where
  init : ∃ m, m.length ≤ 52 ∧ Fits (firstState c) m p
  cap : p.length - 1 ≤ 52
  bound : ∀ s m, Reached c s → Fits s m p → lengthBound s ≤ p.length - 1
  join : ∀ s m, Reached c s → Fits s m p →
    (adj (front s.left) (front s.right) = true ↔ m = [])
  nextLeft : ∀ s x m, Reached c s → Fits s (x :: m) p → fromLeft s = true →
    x ∈ options c s.left ∧ eligible c s x true = true
  nextRight : ∀ s x m, Reached c s → Fits s (m ++ [x]) p → fromLeft s = false →
    x ∈ options c s.right ∧ eligible c s x false = true

private theorem memMovesLeft {c s x} (side : fromLeft s = true)
    (o : x ∈ options c s.left) (e : eligible c s x true = true) : x ∈ moves c s := by
  exact List.mem_filter.mpr (by simpa [moves,side] using And.intro o e)

private theorem memMovesRight {c s x} (side : fromLeft s = false)
    (o : x ∈ options c s.right) (e : eligible c s x false = true) : x ∈ moves c s := by
  exact List.mem_filter.mpr (by simpa [moves,side] using And.intro o e)

private theorem soundState {c p seen m covered fuel}
    (L : PathLaws c p) (hs : Reached c seen) (fit : Fits seen m p)
    (small : m.length ≤ fuel) (verified : check c covered fuel seen = true) :
    covered p = true := by
  induction fuel generalizing seen m with
  | zero =>
    have empty : m = [] := List.length_eq_zero_iff.mp (by omega)
    have edge := (L.join seen m hs fit).mpr empty
    have b := L.bound seen m hs fit
    have bc := Nat.le_trans b L.cap
    subst m
    unfold Fits at fit
    have eq : p = seen.left.reverse ++ seen.right := by simpa using fit
    have len : seen.left.length + seen.right.length - 1 = p.length - 1 := by simp [eq]
    simpa [check,terminal,show ¬52 < lengthBound seen by omega,edge,
      show ¬seen.left.length + seen.right.length - 1 < lengthBound seen by omega,← eq] using verified
  | succ fuel ih =>
    have b := L.bound seen m hs fit
    have bc := Nat.le_trans b L.cap
    by_cases edge : adj (front seen.left) (front seen.right) = true
    · have empty := (L.join seen m hs fit).mp edge
      subst m
      unfold Fits at fit
      have eq : p = seen.left.reverse ++ seen.right := by simpa using fit
      have len : seen.left.length + seen.right.length - 1 = p.length - 1 := by simp [eq]
      simpa [check,terminal,show ¬52 < lengthBound seen by omega,edge,
        show ¬seen.left.length + seen.right.length - 1 < lengthBound seen by omega,← eq] using verified
    · have vv : (moves c seen).all
          (fun x => check c covered fuel (push seen x (fromLeft seen))) = true := by
        simpa [check,terminal,show ¬52 < lengthBound seen by omega,edge] using verified
      have nonempty : m ≠ [] := fun e => edge ((L.join seen m hs fit).mpr e)
      cases side : fromLeft seen with
      | true =>
        cases m with
        | nil => exact (nonempty rfl).elim
        | cons x t =>
          have goodMove := L.nextLeft seen x t hs fit side
          have hm := memMovesLeft side goodMove.1 goodMove.2
          have ht : t.length ≤ fuel := by simpa using small
          have decomposition : Fits (push seen x (fromLeft seen)) t p := by
            simpa [Fits,push,side,List.reverse_cons,List.append_assoc] using fit
          exact ih (.next hs hm) decomposition ht (List.all_eq_true.mp vv x hm)
      | false =>
        have split : ∃ t x, m = t ++ [x] := by
          cases hm : m.reverse with
          | nil =>
            have : m = [] := by simpa using hm
            exact (nonempty this).elim
          | cons x t =>
            refine ⟨t.reverse,x,?_⟩
            simpa using congrArg List.reverse hm
        obtain ⟨t,x,eq⟩ := split
        subst m
        have goodMove := L.nextRight seen x t hs fit side
        have hm := memMovesRight side goodMove.1 goodMove.2
        have ht : t.length ≤ fuel := by simpa using small
        have decomposition : Fits (push seen x (fromLeft seen)) t p := by
          simpa [Fits,push,side,List.append_assoc] using fit
        exact ih (.next hs hm) decomposition ht (List.all_eq_true.mp vv x hm)

theorem search_complete {c p covered} (L : PathLaws c p)
    (verified : check c covered 52 (firstState c) = true) : covered p = true := by
  obtain ⟨m,small,fit⟩ := L.init
  exact soundState L .start fit small verified

end Enumeration
end CoreTileLean

import TileReplaySound

namespace CoreTileLean

def xor (x y : Vertex) : Vertex := x ^^^ y
local infixl:65 " +^ " => xor

def axes : List Vertex := [1,2,4,8,16,32,64,128]
def low : List Vertex := [1,2,4,8]
def high : List Vertex := [16,32,64,128]
def P : Vertex := 4
def Q : Vertex := 11
def D : Vertex := 128

def U (a : Vertex) : Vertex := P +^ a
def V (a : Vertex) : Vertex := Q +^ a

def distance (x y : Vertex) : Nat :=
  (axes.filter (fun a => ((x +^ y) &&& a) != 0)).length

def adj (a b : Vertex) : Bool := axes.contains (a +^ b)

def chain (a : Vertex) (middle : List Vertex) (b : Vertex) : Bool :=
  match middle with
  | [] => adj a b
  | u :: rest => adj a u && chain u rest b

structure Context where
  type : Nat
  e : Vertex
  f : Vertex
  deriving Inhabited

def edge (type : Nat) : Vertex × Vertex :=
  if type == 0 then (49,113) else if type == 3 then (113,241) else (112,113)

def outside (c : Context) (x : Vertex) : Bool :=
  let (u,v) := edge c.type
  distance x u ≤ 2 || distance x v ≤ 2

def core : List Vertex := P :: Q :: low.map U ++ low.map V

def fixedLit (c : Context) (p : Lit) : Bool :=
  let x : Vertex := BitVec.ofNat 8 ((p/2)-1)
  let b : Vertex := x +^ D +^ c.e
  let d : Vertex := x +^ D +^ c.f
  let ex : List Vertex := [P +^ D,Q +^ D,P +^ D +^ c.e,Q +^ D +^ c.f,
    P +^ D +^ c.e +^ c.f,Q +^ D +^ c.e +^ c.f]
  let extra := c.type == 3 && [16,32,64].any (fun g =>
    (g != c.e && x == P +^ D +^ c.e +^ g) ||
    (g != c.f && x == Q +^ D +^ c.f +^ g))
  (p == cp x &&
    ((x.toNat < 16 && core.contains x) ||
    [16,32,64].any (fun g => x == P +^ g || x == Q +^ g) || ex.contains x ||
    low.any (fun a => x == U a +^ D +^ c.e || x == V a +^ D +^ c.f) || extra)) ||
  (p == cn x &&
    ((x.toNat < 16 && !(core.contains x)) || outside c x ||
    low.any (fun a => x == U a +^ D || x == V a +^ D) ||
    (b.toNat < 16 && distance b P == 2) ||
    (d.toNat < 16 && distance d P == 2))) ||
  (let x : Vertex := BitVec.ofNat 8 ((p/2)-257)
   let b := x +^ D +^ c.e +^ c.f
   p == hn x && b.toNat < 16 && distance b P == 2)

def fourClause (x a b e f : Vertex) (side : Bool) : List Lit :=
  let y := x +^ a +^ b
  [cn x,cn y,cn (x +^ e),cn (y +^ f),cn (x +^ (if side then a else b) +^ e +^ f),
    cp (x +^ a),cp (x +^ b),cp (y +^ e),cp (x +^ f)]

def goodAxes (a b e f : Vertex) : Bool :=
  [a,b,e,f].all axes.contains && [a,b,e,f].length == ([a,b,e,f].eraseDups).length

structure Geometry (C H : Vertex → Bool) (c : Context) where
  fixedFact : ∀ p, fixedLit c p = true → TrueLit (labeling C H) p
  disjoint : ∀ x, C x = true → H x = false
  outer : ∀ x y, adj x y = true → C x = false → C y = true → H x = true
  independent : ∀ x y, adj x y = true → H x = true → H y = false
  noShift : ∀ a b k, low.contains a = true → low.contains b = true →
    a ≠ b → high.contains k = true → C (U a +^ k) = true → C (V b +^ k) = false
  four : ∀ x a b e f side, goodAxes a b e f = true →
    TrueClause (labeling C H) (fourClause x a b e f side)

def NoShort (C : Vertex → Bool) (x y : Vertex) (lower : Nat) : Prop :=
  ∀ middle, chain x middle y = true → middle.length + 1 < lower →
    ¬ (middle.all C = true)

structure RouteHypotheses (C : Vertex → Bool) (route : Array Vertex) where
  member : ∀ (i : Nat) (x : Vertex), route[i]? = some x → C x = true
  shortest : ∀ (i j : Nat) (x y : Vertex), route[i]? = some x → route[j]? = some y →
    NoShort C x y (j - i)
  radialU : ∀ (a : Vertex) (i : Nat) (x : Vertex), low.contains a = true → route[i]? = some x →
    NoShort C (U a) x (i + 1)
  radialV : ∀ (a : Vertex) (i : Nat) (x : Vertex), low.contains a = true → route[i]? = some x →
    NoShort C (V a) x (route.size - i)

inductive Rule where
  | fixed (p : Lit)
  | disjoint (x : Vertex)
  | outer (x y : Vertex)
  | independent (x y : Vertex)
  | noShift (a b k : Vertex)
  | four (x a b e f : Vertex) (side : Bool)
  | member (i : Nat)
  | shortest (i j : Nat) (middle : List Vertex)
  | radialU (a : Vertex) (i : Nat) (middle : List Vertex)
  | radialV (a : Vertex) (i : Nat) (middle : List Vertex)
  deriving Inhabited

def shortRule (x y : Vertex) (lower : Nat) (middle : List Vertex) : Option (List Lit) :=
  if chain x middle y && decide (middle.length + 1 < lower) then some (middle.map cn) else none

def Rule.eval (c : Context) (route : Array Vertex) : Rule → Option (List Lit)
  | .fixed p => if fixedLit c p then some [p] else none
  | .disjoint x => some [cn x,hn x]
  | .outer x y => if adj x y then some [cn y,cp x,hp x] else none
  | .independent x y => if adj x y then some [hn x,hn y] else none
  | .noShift a b k =>
    if low.contains a && low.contains b && (a != b) && high.contains k
      then some [cn (U a +^ k),cn (V b +^ k)] else none
  | .four x a b e f side =>
    if goodAxes a b e f then some (fourClause x a b e f side) else none
  | .member i => (route[i]?).map (fun x => [cp x])
  | .shortest i j middle => do
    let x ← route[i]?
    let y ← route[j]?
    shortRule x y (j-i) middle
  | .radialU a i middle => do
    if low.contains a = true then
      let x ← route[i]?
      shortRule (U a) x (i+1) middle
    else none
  | .radialV a i middle => do
    if low.contains a = true then
      let x ← route[i]?
      shortRule (V a) x (route.size-i) middle
    else none

theorem shortRule_sound {C H : Vertex → Bool} {x y : Vertex} {d : Nat}
    (no : NoShort C x y d) {middle : List Vertex} {c : List Lit}
    (h : shortRule x y d middle = some c) : TrueClause (labeling C H) c := by
  unfold shortRule at h
  split at h
  · rename_i test
    simp only [Bool.and_eq_true,decide_eq_true_eq] at test
    cases h
    have bad : ¬ middle.all C = true := no middle test.1 test.2
    by_contra none
    apply bad
    apply List.all_eq_true.mpr
    intro x hx
    cases hx' : C x with
    | true => rfl
    | false =>
      exact (none ⟨cn x,List.mem_map.mpr ⟨x,hx,rfl⟩,true_cn.mpr hx'⟩).elim
  · simp at h

theorem Rule.sound {C H : Vertex → Bool} {ctx : Context} {route : Array Vertex}
    (G : Geometry C H ctx) (R : RouteHypotheses C route)
    (r : Rule) {clause : List Lit} (eq : r.eval ctx route = some clause) :
    TrueClause (labeling C H) clause := by
  cases r with
  | fixed p =>
    simp only [Rule.eval] at eq
    split at eq
    · rename_i valid
      cases eq
      exact ⟨p,by simp,G.fixedFact p valid⟩
    · simp at eq
  | disjoint x =>
    simp only [Rule.eval] at eq
    cases eq
    cases hc : C x with
    | false => exact ⟨cn x,by simp,true_cn.mpr hc⟩
    | true => exact ⟨hn x,by simp,true_hn.mpr (G.disjoint x hc)⟩
  | outer x y =>
    simp only [Rule.eval] at eq
    split at eq
    · rename_i ha
      cases eq
      cases hy : C y with
      | false => exact ⟨cn y,by simp,true_cn.mpr hy⟩
      | true =>
        cases hx : C x with
        | true => exact ⟨cp x,by simp,true_cp.mpr hx⟩
        | false => exact ⟨hp x,by simp,true_hp.mpr (G.outer x y ha hx hy)⟩
    · simp at eq
  | independent x y =>
    simp only [Rule.eval] at eq
    split at eq
    · rename_i ha
      cases eq
      cases hx : H x with
      | false => exact ⟨hn x,by simp,true_hn.mpr hx⟩
      | true => exact ⟨hn y,by simp,true_hn.mpr (G.independent x y ha hx)⟩
    · simp at eq
  | noShift a b k =>
    simp only [Rule.eval] at eq
    split at eq
    · rename_i valid
      simp only [Bool.and_eq_true,bne_iff_ne] at valid
      cases eq
      cases hx : C (U a +^ k) with
      | false => exact ⟨_,by simp,true_cn.mpr hx⟩
      | true => exact ⟨_,by simp,true_cn.mpr (G.noShift a b k valid.1.1.1 valid.1.1.2 valid.1.2 valid.2 hx)⟩
    · simp at eq
  | four x a b e f side =>
    simp only [Rule.eval] at eq
    split at eq
    · rename_i valid
      cases eq
      exact G.four x a b e f side valid
    · simp at eq
  | member i =>
    cases h : route[i]? with
    | none => simp [Rule.eval,h] at eq
    | some x =>
      simp [Rule.eval,h] at eq
      subst clause
      exact ⟨cp x,by simp,true_cp.mpr (R.member i x h)⟩
  | shortest i j m =>
    cases hi : route[i]? with
    | none => simp [Rule.eval,hi] at eq
    | some x =>
      cases hj : route[j]? with
      | none => simp [Rule.eval,hi,hj] at eq
      | some y =>
        simp only [Rule.eval,hi,hj] at eq
        exact shortRule_sound (R.shortest i j x y hi hj) eq
  | radialU a i m =>
    cases ha : low.contains a with
    | false =>
      simp only [Rule.eval,ha,Bool.false_eq_true,if_false] at eq
      cases eq
    | true =>
      cases hi : route[i]? with
      | none =>
        simp only [Rule.eval,ha,if_true,hi] at eq
        cases eq
      | some x =>
        simp only [Rule.eval,ha,if_true,hi] at eq
        exact shortRule_sound (R.radialU a i x ha hi) eq
  | radialV a i m =>
    cases ha : low.contains a with
    | false =>
      simp only [Rule.eval,ha,Bool.false_eq_true,if_false] at eq
      cases eq
    | true =>
      cases hi : route[i]? with
      | none =>
        simp only [Rule.eval,ha,if_true,hi] at eq
        cases eq
      | some x =>
        simp only [Rule.eval,ha,if_true,hi] at eq
        exact shortRule_sound (R.radialV a i x ha hi) eq

def getRules (c : Context) (p : Array Vertex) (rules : Array Rule)
    (i : Nat) : Option (List Lit) :=
  rules[i]?.bind (Rule.eval c p)

theorem verified_conflict {C H : Vertex → Bool} {c : Context} {p : Array Vertex}
    (geom : Geometry C H c) (route : RouteHypotheses C p)
    {rules : Array Rule} {steps : List Step}
    (pass : replay (getRules c p rules) [] steps = true) : False := by
  apply replay_sound (assignment := labeling C H) (get := getRules c p rules) _ (by simp) pass
  intro i clause eq
  cases h : rules[i]? with
  | none => simp [getRules,h] at eq
  | some rule =>
    simp only [getRules,h,Option.bind_some] at eq
    exact Rule.sound geom route rule eq

end CoreTileLean


namespace CoreTileLean

inductive Template where
  | constant (r : Rule)
  | memberVertex (x : Vertex)
  | shortestVertices (x y : Vertex) (middle : List Vertex)
  | radialUVertex (a x : Vertex) (middle : List Vertex)
  | radialVVertex (a x : Vertex) (middle : List Vertex)
  deriving Inhabited

def Template.rule (p : Array Vertex) : Template → Rule
  | .constant r => r
  | .memberVertex x => .member (p.toList.idxOf x)
  | .shortestVertices x y m => .shortest (p.toList.idxOf x) (p.toList.idxOf y) m
  | .radialUVertex a x m => .radialU a (p.toList.idxOf x) m
  | .radialVVertex a x m => .radialV a (p.toList.idxOf x) m

structure TemplateStep where
  rule : Template
  goal : Option Lit
  supports : List Lit

structure ConflictGroup where
  ctx : Context
  script : List TemplateStep
  routes : List (Array Vertex)

def ConflictGroup.reasons (g : ConflictGroup) (p : Array Vertex) : Array Rule :=
  (g.script.map (fun step => step.rule.rule p)).toArray

def ConflictGroup.steps (g : ConflictGroup) : List Step :=
  g.script.zipIdx.map (fun (step,i) => ⟨i,step.goal,step.supports⟩)

def ConflictGroup.check (g : ConflictGroup) : Bool :=
  g.routes.all (fun p => replay (getRules g.ctx p (g.reasons p)) [] g.steps)

theorem ConflictGroup.sound {C H : Vertex → Bool} {g : ConflictGroup}
    (check : g.check = true) {p : Array Vertex} (hp : p ∈ g.routes)
    (geom : Geometry C H g.ctx) (route : RouteHypotheses C p) : False :=
  verified_conflict geom route (List.all_eq_true.mp check p hp)

theorem no_route_in_checked_group {C H : Vertex → Bool} {groups : List ConflictGroup}
    (check : groups.all ConflictGroup.check = true) {g : ConflictGroup} (hg : g ∈ groups)
    {p : Array Vertex} (hp : p ∈ g.routes) (geom : Geometry C H g.ctx)
    (route : RouteHypotheses C p) : False :=
  ConflictGroup.sound (List.all_eq_true.mp check g hg) hp geom route

end CoreTileLean

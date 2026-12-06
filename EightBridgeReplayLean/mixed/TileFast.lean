import TileConstraints

namespace CoreTileLean

def Rule.isStatic : Rule → Bool
  | .member _ | .shortest _ _ _ | .radialU _ _ _ | .radialV _ _ _ => false
  | _ => true

theorem Rule.eval_static {r : Rule} (h : r.isStatic = true) (c : Context)
    (p : Array Vertex) : r.eval c p = r.eval c #[] := by
  cases r <;> simp_all [Rule.isStatic,Rule.eval]

def Template.shared (c : Context) : Template → Option (List Lit)
  | .constant r => r.eval c #[]
  | .memberVertex x => some [cp x]
  | .shortestVertices x y m => if chain x m y then some (m.map cn) else none
  | .radialUVertex a x m => if chain (U a) m x then some (m.map cn) else none
  | .radialVVertex a x m => if chain (V a) m x then some (m.map cn) else none

def Template.available (p : Array Vertex) : Template → Bool
  | .constant r => r.isStatic
  | .memberVertex x => p[p.toList.idxOf x]? == some x
  | .shortestVertices x y m =>
    let i := p.toList.idxOf x
    let j := p.toList.idxOf y
    p[i]? == some x && p[j]? == some y && decide (m.length + 1 < j-i)
  | .radialUVertex a x m =>
    let i := p.toList.idxOf x
    p[i]? == some x && low.contains a && decide (m.length + 1 < i+1)
  | .radialVVertex a x m =>
    let i := p.toList.idxOf x
    p[i]? == some x && low.contains a && decide (m.length + 1 < p.size-i)

theorem Template.eval_shared {t : Template} {c : Context} {p : Array Vertex}
    (h : t.available p = true) : (t.rule p).eval c p = t.shared c := by
  cases t with
  | constant r =>
    exact Rule.eval_static h c p
  | memberVertex x =>
    simp only [Template.available,beq_iff_eq] at h
    simp [Template.rule,Rule.eval,Template.shared,h]
  | shortestVertices x y m =>
    simp only [Template.available,Bool.and_eq_true_iff,beq_iff_eq,decide_eq_true_eq] at h
    have i := h.1.1
    have j := h.1.2
    have lower := h.2
    simp [Template.rule,Rule.eval,i,j,Template.shared,shortRule,lower]
  | radialUVertex a x m =>
    simp only [Template.available,Bool.and_eq_true_iff,beq_iff_eq,decide_eq_true_eq] at h
    have i := h.1.1
    have lowAxis := h.1.2
    have lower := h.2
    simp only [Template.rule,Rule.eval,i,lowAxis,if_true,Template.shared,shortRule,
      lower,decide_true,Bool.and_true]
    rfl
  | radialVVertex a x m =>
    simp only [Template.available,Bool.and_eq_true_iff,beq_iff_eq,decide_eq_true_eq] at h
    have i := h.1.1
    have lowAxis := h.1.2
    have lower := h.2
    simp only [Template.rule,Rule.eval,i,lowAxis,if_true,Template.shared,shortRule,
      lower,decide_true,Bool.and_true]
    rfl

def ConflictGroup.shared (g : ConflictGroup) (i : Nat) : Option (List Lit) :=
  g.script[i]?.bind (fun s => s.rule.shared g.ctx)

def ConflictGroup.fast (g : ConflictGroup) : Bool :=
  replay g.shared [] g.steps &&
  g.routes.all (fun p => g.script.all (fun s => s.rule.available p))

theorem ConflictGroup.fast_sound {C H : Vertex → Bool} {g : ConflictGroup}
    (check : g.fast = true) {p : Array Vertex} (mem : p ∈ g.routes)
    (geom : Geometry C H g.ctx) (route : RouteHypotheses C p) : False := by
  obtain ⟨trace,h⟩ := Bool.and_eq_true_iff.mp check
  have all := List.all_eq_true.mp h p mem
  apply replay_sound (assignment := labeling C H) (get := g.shared) _ (by simp) trace
  intro i clause eq
  cases step : g.script[i]? with
  | none => simp [ConflictGroup.shared,step] at eq
  | some s =>
    have hm : s ∈ g.script := List.mem_of_getElem? step
    have available := List.all_eq_true.mp all s hm
    have ee := (Template.eval_shared (c := g.ctx) (p := p) available)
    simp only [ConflictGroup.shared,step,Option.bind_some] at eq
    exact Rule.sound geom route (s.rule.rule p) (ee.trans eq)

end CoreTileLean

import CoreGuard

open scoped symmDiff

namespace EightGeometry

set_option maxRecDepth 20000

open CoreTileLean (distance)

abbrev atD (x : Vertex) : Vertex := flip x 7
abbrev atDE (x : Vertex) (e : Axis) : Vertex := flip (atD x) e
abbrev atDEF (x : Vertex) (e f : Axis) : Vertex := flip (atDE x e) f

def DOne (x : Vertex) : Prop := x.getLsbD 7 = true
def DSide (G : Vertex → Prop) (x : Vertex) : Prop := G x ∧ DOne x

def Balanced (x : Vertex) : Prop := x.toNat < 16 ∧ distance x 4 = 2

theorem d_of_base {x : Vertex} (low : x.toNat < 16) : DOne (atD x) := by
  have h : ∀ i : Fin 256, (BitVec.ofFin i : Vertex).toNat < 16 →
      (atD (BitVec.ofFin i)).getLsbD 7 = true := by decide
  exact h x.toFin low

theorem d_keep {x : Vertex} {e : Axis} (he : e ≠ 7) (xD : DOne x) :
    DOne (flip x e) := by
  have h : ∀ e : Axis, e ≠ 7 → (BitVec.ofNat 8 (2 ^ e.val)).getLsbD 7 = false := by decide
  change (x ^^^ BitVec.ofNat 8 (2 ^ e.val)).getLsbD 7 = true
  rw [BitVec.getLsbD_xor, h e he]
  change x.getLsbD 7 = true at xD
  simp [xD]

theorem both_shift {x y : Vertex} (d : Axis) (e : Unit x y) :
    Unit (flip x d) (flip y d) := by
  obtain ⟨k, rfl⟩ := e
  exact ⟨k, flip_comm _ _ _⟩

theorem side_extend {G : Vertex → Prop} {x y : Vertex}
    (gx : G x) (gy : G y) (dx : DOne x) (dy : DOne y) (e : Unit x y) :
    Edge (DSide G) x y := ⟨e, ⟨gx, dx⟩, ⟨gy, dy⟩⟩

theorem side_reverse {G : Vertex → Prop} {x y : Vertex} (e : Edge (DSide G) x y) :
    Edge (DSide G) y x := ⟨unit_reverse e.1, e.2.2, e.2.1⟩

theorem trail_from_side {G : Vertex → Prop} {x y : Vertex} {n : Nat}
    (t : Trail (Edge (DSide G)) x y n) : Trail (Edge G) x y n := by
  induction t with
  | refl => exact .refl
  | step _ e ih => exact ih.step ⟨e.1, e.2.1.1, e.2.2.1⟩

theorem short_in_D {G : Vertex → Prop} (good : CubeModel.Good (DSide G))
    {x y : Vertex} (dist : CubeModel.dist x y = 2) (reach : Reach (DSide G) x y) :
    TooShort G x y := by
  obtain ⟨n, le, path⟩ := tooShort_of_short dist (good _ _ dist reach)
  exact ⟨n, le, trail_from_side path⟩

private theorem balanced_case {b : Vertex} (h : Balanced b) :
    b ∈ ([1, 2, 7, 8, 13, 14] : List Vertex) := by
  have all : ∀ i : Fin 256, let b := (BitVec.ofFin i : Vertex)
      b.toNat < 16 → distance b 4 = 2 → b ∈ ([1, 2, 7, 8, 13, 14] : List Vertex) := by decide
  exact all b.toFin h.1 h.2

theorem balanced_hole {G : Vertex → Prop} (core : CoreLabel G)
    {b : Vertex} (h : Balanced b) : Hole G 0 b := by
  have all := balanced_case h
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at all
  rcases all with h | h | h | h | h | h <;> subst b <;>
    first | exact core.h1 | exact core.h2 | exact core.h7 | exact core.h8 |
      exact core.h13 | exact core.h14

theorem balanced_distances {b : Vertex} (h : Balanced b) :
    CubeModel.dist (atD 4) (atD b) = 2 ∧ CubeModel.dist (atD b) (atD 11) = 2 := by
  have all := balanced_case h
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at all
  rcases all with h | h | h | h | h | h <;> subst b <;> decide

private theorem balanced_neighbors {b : Vertex} (h : Balanced b) :
    (∃ i : Fin 4, ∃ a : Axis, b = flip (leftPort i) a) ∧
      (∃ i : Fin 4, ∃ a : Axis, b = flip (rightPort i) a) := by
  have all := balanced_case h
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at all
  rcases all with h | h | h | h | h | h <;> subst b <;> decide

theorem flip_dist (x y : Vertex) (e : Axis) :
    CubeModel.dist (flip x e) (flip y e) = CubeModel.dist x y := by
  unfold CubeModel.dist
  change (CubeModel.row (CubeModel.flip x e) ∆ CubeModel.row (CubeModel.flip y e)).card = _
  rw [CubeModel.row_flip, CubeModel.row_flip, symmDiff_comm (CubeModel.row y) {e},
    CoverFaces.difference_chain]

/- If the two poles are connected in the upper facet, its proper-face bridge
property prohibits a balanced core-hole shift from joining their component. -/
private theorem no_balanced_D_reach {G : Vertex → Prop} (good : CubeModel.Good (DSide G))
    (core : CoreLabel G) (gp : G (atD 4)) (gq : G (atD 11))
    (connected : Reach (DSide G) (atD 4) (atD 11))
    (minimum : ∀ k, Trail (Edge G) 4 11 k → 12 ≤ k) {b : Vertex}
    (hb : Balanced b) : ¬ Reach (DSide G) (atD 4) (atD b) := by
  intro toB
  obtain ⟨dl, dr⟩ := balanced_distances hb
  obtain ⟨m, ml, l⟩ := short_in_D good dl toB
  obtain ⟨n, nl, r⟩ := short_in_D good dr ((reach_reverse toB).trans connected)
  have enter : Edge G 4 (atD 4) := ⟨⟨7, rfl⟩, core.p.1, gp⟩
  have exit : Edge G (atD 11) 11 := ⟨⟨7, (flip_cancel _ _).symm⟩, gq, core.q.1⟩
  have all := (((Trail.single enter).append l).append r).step exit
  have bad := minimum _ all
  omega

private theorem lift_ports {G : Vertex → Prop} (sq : SquareRule G) (active : AllActive G 0)
    {p : Vertex} (hbase : ∀ i, Chosen G 0 (flip p (lowAxis i)))
    (none : ∀ i, ¬ Chosen G 0 (atD (flip p (lowAxis i))))
    {h : Axis} (entry : Chosen G 0 (atDE p h)) :
    ∀ i, Chosen G 0 (atDE (flip p (lowAxis i)) h) := by
  intro i
  have boundary : Hole G 0 (atD (flip p (lowAxis i))) :=
    ⟨none i, flip p (lowAxis i), hbase i, ⟨7, rfl⟩⟩
  have good := hole_is_isolated sq active boundary h
  have fromEntry := both_shift h (both_shift 7 (show Unit p (flip p (lowAxis i)) from ⟨_, rfl⟩))
  exact chosen_extend entry fromEntry good

theorem lifts_pole {G : Vertex → Prop} (sq : SquareRule G) (active : AllActive G 0)
    {p : Vertex} (known : Chosen G 0 p) {i : Fin 4} (port : Chosen G 0 (flip p (lowAxis i)))
    (missing : ¬ Chosen G 0 (atD (flip p (lowAxis i)))) : Chosen G 0 (atD p) := by
  classical
  by_contra absence
  have left : Hole G 0 (atD p) := ⟨absence, p, known, ⟨7, rfl⟩⟩
  have right : Hole G 0 (atD (flip p (lowAxis i))) :=
    ⟨missing, flip p (lowAxis i), port, ⟨7, rfl⟩⟩
  exact hole_independent sq active left right (both_shift 7 ⟨lowAxis i, rfl⟩)

structure ShiftPins (G : Vertex → Prop) (e f : Axis) : Prop where
  pD : Chosen G 0 (atD 4)
  qD : Chosen G 0 (atD 11)
  left : ∀ i, Chosen G 0 (atDE (leftPort i) e)
  right : ∀ i, Chosen G 0 (atDE (rightPort i) f)
  leftBalanced : ∀ b, Balanced b → Hole G 0 (atDE b e)
  rightBalanced : ∀ b, Balanced b → Hole G 0 (atDE b f)
  e_ne_f : e ≠ f
  crossLeft : ¬ Chosen G 0 (atDE 11 e)
  crossRight : ¬ Chosen G 0 (atDE 4 f)
  pDef : Chosen G 0 (atDEF 4 e f)
  qDef : Chosen G 0 (atDEF 11 e f)
  balancedDef : ∀ b, Balanced b → ¬ Hole G 0 (atDEF b e f)

/-- Once the upper route is lifted and both pole port sets are empty, the
remaining forced shifted-pole and balanced-row pins follow structurally. -/
theorem shifted_pins {G : Vertex → Prop} (sq : SquareRule G) (active : AllActive G 0)
    (core : CoreLabel G) (good : CubeModel.Good (DSide G))
    (minimum : ∀ k, Trail (Edge G) 4 11 k → 12 ≤ k)
    {e f : Axis} (he : e ≠ 7) (hf : f ≠ 7)
    (leftEmpty : ∀ i, ¬ Chosen G 0 (atD (leftPort i)))
    (rightEmpty : ∀ i, ¬ Chosen G 0 (atD (rightPort i)))
    (pDe : Chosen G 0 (atDE 4 e)) (qDf : Chosen G 0 (atDE 11 f))
    (between : Reach (DSide G) (atDE 4 e) (atDE 11 f)) : ShiftPins G e f := by
  have pD := lifts_pole sq active core.p (core.left 0) (leftEmpty 0)
  have qD := lifts_pole sq active core.q (core.right 0) (rightEmpty 0)
  have lPorts := lift_ports sq active core.left leftEmpty pDe
  have rPorts := lift_ports sq active core.right rightEmpty qDf
  have pBit := d_of_base (x := 4) (by decide)
  have qBit := d_of_base (x := 11) (by decide)
  have pLink := side_extend pD.1 pDe.1 pBit (d_keep he pBit) ⟨e, rfl⟩
  have qLink := side_extend qD.1 qDf.1 qBit (d_keep hf qBit) ⟨f, rfl⟩
  have connect : Reach (DSide G) (atD 4) (atD 11) :=
    (between.head pLink).tail (side_reverse qLink)
  have portBit (a : Axis) (outside : a ≠ 7) (b : Vertex) (base : b.toNat < 16) :
      DOne (atDE b a) := d_keep outside (d_of_base base)
  have leftLow : ∀ i, (leftPort i).toNat < 16 := by decide
  have rightLow : ∀ i, (rightPort i).toNat < 16 := by decide
  have leftBalance (b) (balanced : Balanced b) : Hole G 0 (atDE b e) := by
    obtain ⟨⟨i, a, eq⟩, _⟩ := balanced_neighbors balanced
    have edge : Unit (atDE (leftPort i) e) (atDE b e) := both_shift e (both_shift 7 ⟨a, eq⟩)
    refine ⟨?_, atDE (leftPort i) e, lPorts i, edge⟩
    intro prohibited
    have bGood := hole_is_isolated sq active (balanced_hole core balanced) 7
    have lp : Edge (DSide G) (atDE 4 e) (atDE (leftPort i) e) :=
      side_extend pDe.1 (lPorts i).1 (d_keep he pBit) (portBit e he _ (leftLow i))
        (both_shift e (both_shift 7 ⟨lowAxis i, rfl⟩))
    have bl := side_extend (lPorts i).1 prohibited.1 (portBit e he _ (leftLow i))
      (portBit e he _ balanced.1) edge
    have down := side_extend prohibited.1 bGood (portBit e he _ balanced.1) (d_of_base balanced.1)
      (unit_reverse ⟨e, rfl⟩)
    exact no_balanced_D_reach good core pD.1 qD.1 connect minimum balanced
      ((((Relation.ReflTransGen.single pLink).tail lp).tail bl).tail down)
  have rightBalance (b) (balanced : Balanced b) : Hole G 0 (atDE b f) := by
    obtain ⟨_, ⟨i, a, eq⟩⟩ := balanced_neighbors balanced
    have edge : Unit (atDE (rightPort i) f) (atDE b f) := both_shift f (both_shift 7 ⟨a, eq⟩)
    refine ⟨?_, atDE (rightPort i) f, rPorts i, edge⟩
    intro prohibited
    have bGood := hole_is_isolated sq active (balanced_hole core balanced) 7
    have rp : Edge (DSide G) (atDE 11 f) (atDE (rightPort i) f) :=
      side_extend qDf.1 (rPorts i).1 (d_keep hf qBit) (portBit f hf _ (rightLow i))
        (both_shift f (both_shift 7 ⟨lowAxis i, rfl⟩))
    have bl := side_extend (rPorts i).1 prohibited.1 (portBit f hf _ (rightLow i))
      (portBit f hf _ balanced.1) edge
    have down := side_extend prohibited.1 bGood (portBit f hf _ balanced.1) (d_of_base balanced.1)
      (unit_reverse ⟨f, rfl⟩)
    exact no_balanced_D_reach good core pD.1 qD.1 connect minimum balanced
      ((((connect.tail qLink).tail rp).tail bl).tail down)
  have noSame (a : Axis) (ha : a ≠ 7)
      (px : Chosen G 0 (atDE 4 a)) (qx : Chosen G 0 (atDE 11 a)) : False := by
    have u := lift_ports sq active core.left leftEmpty px 0
    have v := lift_ports sq active core.right rightEmpty qx 1
    have pl : Edge (DSide G) (atD 4) (atDE 4 a) :=
      side_extend pD.1 px.1 pBit (d_keep ha pBit) ⟨a, rfl⟩
    have ql : Edge (DSide G) (atD 11) (atDE 11 a) :=
      side_extend qD.1 qx.1 qBit (d_keep ha qBit) ⟨a, rfl⟩
    have pu : Edge (DSide G) (atDE 4 a) (atDE (leftPort 0) a) :=
      side_extend px.1 u.1 (d_keep ha pBit) (portBit a ha _ (leftLow 0))
        (both_shift a (both_shift 7 ⟨lowAxis 0, rfl⟩))
    have qv : Edge (DSide G) (atDE 11 a) (atDE (rightPort 1) a) :=
      side_extend qx.1 v.1 (d_keep ha qBit) (portBit a ha _ (rightLow 1))
        (both_shift a (both_shift 7 ⟨lowAxis 1, rfl⟩))
    have links := (((connect.head (side_reverse pl)).head (side_reverse pu)).tail ql).tail qv
    have dist : CubeModel.dist (atDE (leftPort 0) a) (atDE (rightPort 1) a) = 2 := by
      rw [flip_dist, flip_dist]
      decide
    obtain ⟨n, bound, bridge⟩ := short_in_D good dist links
    have enter : Edge G 4 (atD 4) := ⟨⟨7, rfl⟩, core.p.1, pD.1⟩
    have exit : Edge G (atD 11) 11 := ⟨⟨7, (flip_cancel _ _).symm⟩, qD.1, core.q.1⟩
    have start := (((Trail.single enter).append (trail_from_side (Trail.single pl))).append
      (trail_from_side (Trail.single pu)))
    have stop := (((trail_from_side (Trail.single (side_reverse qv))).append
      (trail_from_side (Trail.single (side_reverse ql)))).step exit)
    have lower := minimum _ ((start.append bridge).append stop)
    omega
  have crossLeft : ¬ Chosen G 0 (atDE 11 e) := noSame e he pDe
  have crossRight : ¬ Chosen G 0 (atDE 4 f) := fun h => noSame f hf h qDf
  have neq : e ≠ f := fun eq => crossLeft (eq ▸ qDf)
  have hp : Hole G 0 (atDE 4 f) := ⟨crossRight, atD 4, pD, ⟨f, rfl⟩⟩
  have hq : Hole G 0 (atDE 11 e) := ⟨crossLeft, atD 11, qD, ⟨e, rfl⟩⟩
  have pDefG : G (atDEF 4 e f) := by
    change G (flip (flip (atD 4) e) f)
    rw [flip_comm]
    exact hole_is_isolated sq active hp e
  have qDefG := hole_is_isolated sq active hq f
  have pDef : Chosen G 0 (atDEF 4 e f) := chosen_extend pDe ⟨f, rfl⟩ pDefG
  have qDef : Chosen G 0 (atDEF 11 e f) :=
    chosen_extend qDf ⟨e, flip_comm _ _ _⟩ qDefG
  have noH (b : Vertex) (hb : Balanced b) : ¬ Hole G 0 (atDEF b e f) := by
    intro found
    exact hole_independent sq active (leftBalance b hb) found ⟨f, rfl⟩
  exact ⟨pD, qD, lPorts, rPorts, leftBalance, rightBalance, neq, crossLeft,
    crossRight, pDef, qDef, noH⟩

end EightGeometry

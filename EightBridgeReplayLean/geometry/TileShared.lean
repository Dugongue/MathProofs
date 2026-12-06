import TileCaseThree
import TileOptions

open scoped symmDiff

namespace EightGeometry

open CoreTileLean (distance adj Context)
open EightBridge (CenterObstruction)

set_option maxRecDepth 30000
set_option maxHeartbeats 1800000

def Omit (G : Vertex → Prop) (k : Axis) (x : Vertex) : Prop :=
  G x ∧ x.getLsbD k.val = false

private theorem keep_bit {x : Vertex} {a k : Axis} (ne : a ≠ k)
    (hx : x.getLsbD k.val = false) : (flip x a).getLsbD k.val = false := by
  have tab : ∀ a k : Axis, a ≠ k →
    (BitVec.ofNat 8 (2^a.val)).getLsbD k.val = false := by decide
  change (x ^^^ BitVec.ofNat 8 (2^a.val)).getLsbD k.val = false
  rw [BitVec.getLsbD_xor, hx, tab a k ne]
  rfl

private theorem omit_short {G : Vertex → Prop} {x y : Vertex} {k : Axis}
    (gx : G x) (gy : G y) (bx : x.getLsbD k.val = false) (by' : y.getLsbD k.val = false)
    (d : CubeModel.dist x y = 2) (trail : CubeModel.Short G x y)
    (blocked : ¬ G (flip y k)) : Reach (Omit G k) x y := by
  obtain ⟨a,b,ab,eq⟩ := Finset.card_eq_two.mp d
  have nk : k ∉ CubeModel.row x ∆ CubeModel.row y := by
    intro mem
    rcases Finset.mem_symmDiff.mp mem with ⟨memX,_⟩ | ⟨memY,_⟩
    · have tx := (CubeModel.mem_row x k).mp memX
      rw [bx] at tx
      contradiction
    · have ty := (CubeModel.mem_row y k).mp memY
      rw [by'] at ty
      contradiction
  have an : a ≠ k := by
    rintro rfl
    exact nk (by simp [eq])
  have bn : b ≠ k := by
    rintro rfl
    exact nk (by simp [eq])
  have shape : ShortShape (Omit G k) x y a b := by
    rcases shape_of_short ab eq trail with l | r | ⟨g,ga,gb,xg,yg,side⟩
    · exact .inl ⟨l,keep_bit an bx⟩
    · exact .inr (.inl ⟨r,keep_bit bn bx⟩)
    · have gn : g ≠ k := fun p => blocked (p ▸ yg)
      have xu := keep_bit gn bx
      have yu := keep_bit gn by'
      refine .inr (.inr ⟨g,ga,gb,⟨xg,xu⟩,⟨yg,yu⟩,?_⟩)
      exact side.elim (fun l => .inl ⟨l,keep_bit an xu⟩) (fun r => .inr ⟨r,keep_bit bn xu⟩)
  obtain ⟨_,_,path⟩ := tooShort_of_shape ab eq ⟨gx,bx⟩ ⟨gy,by'⟩ shape
  exact path.reach

private theorem omit_no_center {G : Vertex → Prop} {M : Nat} (h : CenterObstruction G M)
    {k : Axis} (kh : 4 ≤ k.val) : ¬ Reach (Omit G k) 4 11 := by
  have bridge {x : Vertex} (p : Omit G k x) :
      CubeModel.Slice G 0 ((Finset.univ : Finset Axis).erase k) x := by
    refine ⟨p.1,?_⟩
    change CubeModel.row x ∆ CubeModel.row 0 ⊆ Finset.univ.erase k
    intro a ha
    apply Finset.mem_erase.mpr
    refine ⟨?_,Finset.mem_univ _⟩
    intro eq
    subst a
    rcases Finset.mem_symmDiff.mp ha with ⟨pos,_⟩ | ⟨pos,_⟩
    · have v := (CubeModel.mem_row x k).mp pos
      rw [p.2] at v
      contradiction
    · have v := (CubeModel.mem_row (0 : Vertex) k).mp pos
      have no : ∀ k : Axis, (0 : Vertex).getLsbD k.val = false := by decide
      rw [no k] at v
      contradiction
  have bit : ∀ k : Axis, 4 ≤ k.val →
      (leftPort 0).getLsbD k.val = false ∧ (rightPort 1).getLsbD k.val = false ∧
      (4 : Vertex).getLsbD k.val = false ∧ (11 : Vertex).getLsbD k.val = false := by decide
  obtain ⟨l,r,p,q⟩ := bit k kh
  have proper : (Finset.univ : Finset Axis).erase k ≠ Finset.univ :=
    fun eq => Finset.notMem_erase k _ (eq.symm ▸ Finset.mem_univ k)
  intro path
  have framed : Reach (CubeModel.Slice G 0 ((Finset.univ : Finset Axis).erase k)) 4 11 :=
    Relation.ReflTransGen.mono (fun _ _ e => ⟨e.1,bridge e.2.1,bridge e.2.2⟩) _ _ path
  apply h.ports_no_proper (i := 0) (j := 1) (by decide) _ _ proper
  exact (framed.head ⟨(h.core.left_edge 0).1,bridge ⟨(h.core.left 0).1,l⟩,bridge ⟨h.core.p.1,p⟩⟩).tail
    ⟨(h.core.right_edge 1).1,bridge ⟨h.core.q.1,q⟩,bridge ⟨(h.core.right 1).1,r⟩⟩

private theorem omitted_prefix {G : Vertex → Prop} {p : Vertex} {e f k : Axis}
    (pg : G p) (bp : p.getLsbD k.val = false) (kN : k ≠ 7) (ke : k ≠ e) (kf : k ≠ f)
    (pD : Chosen G 0 (atD p)) (pDe : Chosen G 0 (atDE p e))
    (pDef : Chosen G 0 (atDEF p e f)) : Reach (Omit G k) p (atDEF p e f) := by
  have bd := keep_bit kN.symm bp
  have be := keep_bit ke.symm bd
  have bf := keep_bit kf.symm be
  exact ((Relation.ReflTransGen.single
    ⟨⟨7,rfl⟩,⟨pg,bp⟩,⟨pD.1,bd⟩⟩).tail ⟨⟨e,rfl⟩,⟨pD.1,bd⟩,⟨pDe.1,be⟩⟩).tail
      ⟨⟨f,rfl⟩,⟨pDe.1,be⟩,⟨pDef.1,bf⟩⟩

private abbrev mask (e : Axis) : Vertex := BitVec.ofNat 8 (2^e.val)
private abbrev shared (e f : Axis) : Vertex := 128 ||| mask e ||| mask f

private theorem omitted_axis {e f : Axis} (eH : 4 ≤ e.val) (fH : 4 ≤ f.val)
    (en : e ≠ 7) (fn : f ≠ 7) (ef : e ≠ f) :
    ∃ k : Axis, 4 ≤ k.val ∧ k ≠ 7 ∧ k ≠ e ∧ k ≠ f ∧
      (shared e f).getLsbD k.val = false ∧ HighWord (atDEF 4 e f) = shared e f ∧
      HighWord (atDEF 11 e f) = shared e f ∧
      LowWord (atDEF 4 e f) = 4 ∧ LowWord (atDEF 11 e f) = 11 ∧
      distance (flip (atDEF 4 e f) k) 241 ≤ 2 ∧ distance (flip (atDEF 11 e f) k) 241 ≤ 2 := by
  have tab : ∀ e f : Axis, 4 ≤ e.val → 4 ≤ f.val → e ≠ 7 → f ≠ 7 → e ≠ f →
    ∃ k : Axis, 4 ≤ k.val ∧ k ≠ 7 ∧ k ≠ e ∧ k ≠ f ∧
      (shared e f).getLsbD k.val = false ∧ HighWord (atDEF 4 e f) = shared e f ∧
      HighWord (atDEF 11 e f) = shared e f ∧
      LowWord (atDEF 4 e f) = 4 ∧ LowWord (atDEF 11 e f) = 11 ∧
      distance (flip (atDEF 4 e f) k) 241 ≤ 2 ∧ distance (flip (atDEF 11 e f) k) 241 ≤ 2 := by decide
  exact tab e f eH fH en fn ef

private theorem high_bit_of_tile {x y : Vertex} {k : Axis} (kh : 4 ≤ k.val)
    (eq : HighWord x = y) : x.getLsbD k.val = y.getLsbD k.val := by
  have setbit : ∀ k : Axis, 4 ≤ k.val → (240 : Vertex).getLsbD k.val = true := by decide
  rw [← eq]
  change x.getLsbD k.val = (x &&& (240 : Vertex)).getLsbD k.val
  rw [BitVec.getLsbD_and, setbit k kh, Bool.and_true]

private theorem low_base_bit {k : Axis} (hk : 4 ≤ k.val) :
    (4 : Vertex).getLsbD k.val = false ∧ (11 : Vertex).getLsbD k.val = false :=
  (show ∀ k : Axis, 4 ≤ k.val → (4 : Vertex).getLsbD k.val = false ∧
      (11 : Vertex).getLsbD k.val = false by decide) k hk

private theorem simplifySide {G : Vertex → Prop} {k : Axis} {x y : Vertex}
    (t : Reach (Omit (DSide G) k) x y) : Reach (Omit G k) x y :=
  Relation.ReflTransGen.mono (fun _ _ e => ⟨e.1,⟨e.2.1.1.1,e.2.1.2⟩,
    ⟨e.2.2.1.1,e.2.2.2⟩⟩) _ _ t

theorem no_shared_balanced_neighbor {G : Vertex → Prop} {M : Nat} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G)) (lift : LiftedCenter G M e f)
    (radius : ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {x y : Vertex} (xG : G x) (yG : G y) (xD : DOne x)
    (xside : Reach (DSide G) (atD 4) x) (xy : Unit y x)
    (xHigh : HighWord x = shared e f) (yHigh : HighWord y = HighWord x)
    (balanced : Balanced (LowWord x))
    (port : distance (LowWord y) 4 = 1 ∨ distance (LowWord y) 11 = 1) : False := by
  obtain ⟨k,kh,kn,ke,kf,kb,ph,qh,pl,ql,pfar,qfar⟩ :=
    omitted_axis lift.hiE lift.hiF lift.notDE lift.notDF lift.pins.e_ne_f
  have comm (p : Vertex) : atDEF p f e = atDEF p e f := flip_comm _ _ _
  have rightDef := (comm 11).symm ▸ lift.pins.qDef
  obtain ⟨lSide,_⟩ := center_to_tile h.core.p.1 (by decide) lift.notDE lift.notDF
    lift.pins.pD lift.entry lift.pins.pDef
  obtain ⟨rSide,_⟩ := center_to_tile h.core.q.1 (by decide) lift.notDF lift.notDE
    lift.pins.qD lift.exit rightDef
  rw [comm] at rSide
  have ⟨p0,q0⟩ := low_base_bit kh
  have l := omitted_prefix h.core.p.1 p0 kn ke kf lift.pins.pD lift.entry lift.pins.pDef
  have r := omitted_prefix h.core.q.1 q0 kn kf ke lift.pins.qD lift.exit rightDef
  rw [comm] at r
  have x0 := (high_bit_of_tile kh xHigh).trans kb
  have y0 := (high_bit_of_tile kh (yHigh.trans xHigh)).trans kb
  have pDef0 := (high_bit_of_tile kh ph).trans kb
  have qDef0 := (high_bit_of_tile kh qh).trans kb
  have pD := d_keep lift.notDF (d_keep lift.notDE (d_of_base (x := 4) (by decide)))
  have qD := d_keep lift.notDF (d_keep lift.notDE (d_of_base (x := 11) (by decide)))
  have pg : DSide G (atDEF 4 e f) := ⟨lift.pins.pDef.1,pD⟩
  have qg : DSide G (atDEF 11 e f) := ⟨lift.pins.qDef.1,qD⟩
  have xg : DSide G x := ⟨xG,xD⟩
  have xdP : distance (LowWord x) (LowWord (atDEF 4 e f)) = 2 := by rw [pl]; exact balanced.2
  have xdQ : distance (LowWord x) (LowWord (atDEF 11 e f)) = 2 := by
    have tab : ∀ w : Fin 16, let x := (BitVec.ofNat 8 w.val : Vertex)
        distance x 4 = 2 → distance x 11 = 2 := by decide
    rw [ql]
    have test := tab ⟨(LowWord x).toNat,balanced.1⟩
    simp only [BitVec.ofNat_toNat] at test
    exact test balanced.2
  have hopFrom (u : Vertex) (ug : DSide G u) (u0 : u.getLsbD k.val = false)
      (high : HighWord x = HighWord u) (dl : distance (LowWord x) (LowWord u) = 2)
      (far : distance (flip u k) 241 ≤ 2) (reach : Reach (DSide G) (atD 4) u) :
      Reach (Omit G k) x u := by
    have dist := (relative_distance high).2.2 dl
    have reverseDist : CubeModel.dist x u = 2 := by
      unfold CubeModel.dist at dist ⊢
      rw [symmDiff_comm]
      exact dist
    have short := good _ _ reverseDist ((reach_reverse xside).trans reach)
    have forbidden : ¬ DSide G (flip u k) := by
      intro c
      have ux : Chosen G 0 u := ⟨ug.1, lift.pins.pD.2.trans
        (Relation.ReflTransGen.mono (fun _ _ p => ⟨p.1,p.2.1.1,p.2.2.1⟩) _ _ reach)⟩
      exact radius _ far (chosen_extend ux ⟨k,rfl⟩ c.1)
    exact simplifySide (omit_short xg ug x0 u0 reverseDist short forbidden)
  rcases port with d | d
  · have yz : Unit (atDEF 4 e f) y :=
      (relative_distance (yHigh.trans (xHigh.trans ph.symm))).2.1 (by rwa [pl])
    have bridge := hopFrom _ qg qDef0 (xHigh.trans qh.symm) xdQ qfar
      (lift.upstairs.reach.trans rSide)
    have cont := (l.tail ⟨yz,⟨pg.1,pDef0⟩,⟨yG,y0⟩⟩).tail ⟨xy,⟨yG,y0⟩,⟨xG,x0⟩⟩
    exact omit_no_center h kh ((cont.trans bridge).trans (reach_reverse r))
  · have yz : Unit (atDEF 11 e f) y :=
      (relative_distance (yHigh.trans (xHigh.trans qh.symm))).2.1 (by rwa [ql])
    have bridge := hopFrom _ pg pDef0 (xHigh.trans ph.symm) xdP pfar lSide
    have cont := (r.tail ⟨yz,⟨qg.1,qDef0⟩,⟨yG,y0⟩⟩).tail ⟨xy,⟨yG,y0⟩,⟨xG,x0⟩⟩
    exact omit_no_center h kh (reach_reverse ((cont.trans bridge).trans (reach_reverse l)))

private theorem shared_neighbor_table {x y : Vertex} (dx : DOne x) (dy : DOne y)
    (rx : HighCount x = 3) (bx : Balanced (LowWord x)) (e : Unit x y) :
    (HighWord y = HighWord x ∧
      (distance (LowWord y) 4 = 1 ∨ distance (LowWord y) 11 = 1)) ∨
    (y = LowWord x ||| 240) ∨
    (Balanced (LowWord y) ∧ (y = atD (LowWord y) ∨ adj (atD (LowWord y)) y = true)) := by
  obtain ⟨a,rfl⟩ := e
  have tab : ∀ v : Fin 256, ∀ a : Axis, let x := (BitVec.ofFin v : Vertex); let y := flip x a
      x.getLsbD 7 = true → y.getLsbD 7 = true → HighCount x = 3 →
      (LowWord x).toNat < 16 → distance (LowWord x) 4 = 2 →
      (HighWord y = HighWord x ∧
        (distance (LowWord y) 4 = 1 ∨ distance (LowWord y) 11 = 1)) ∨
      (y = LowWord x ||| 240) ∨
      (((LowWord y).toNat < 16 ∧ distance (LowWord y) 4 = 2) ∧
        (y = atD (LowWord y) ∨ adj (atD (LowWord y)) y = true)) := by decide
  exact tab x.toFin a dx dy rx bx.1 bx.2

/-- A route in orbit 3 cannot contain a balanced row of its shared upper tile. -/
theorem case_three_shared_clear {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (p : TileCenterPath G M e f r)
    (radius : ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i : Nat} {x : Vertex} (lo : 3 ≤ i) (hi : i ≤ M - 3)
    (hx : r[i]? = some x) (xt : HighWord x = shared e f)
    (bx : distance (LowWord x) 4 = 2) : False := by
  have long := h.length
  have v := p.view h
  have hcount : HighCount x = 3 := by
    rw [show HighCount x = distance 0 (HighWord x) from rfl, xt]
    have tab : ∀ e f : Axis, 4 ≤ e.val → 4 ≤ f.val → e ≠ 7 → f ≠ 7 → e ≠ f →
        distance 0 (shared e f) = 3 := by decide
    exact tab e f lift.hiE lift.hiF lift.notDE lift.notDF lift.pins.e_ne_f
  have xg := (v.base _ _ hx).1
  have xd := p.upstairs _ _ (by omega) (by omega) hx
  have side := v.side _ _ (by omega) (by omega) hx
  have base : (LowWord x).toNat < 16 :=
    (show ∀ i : Fin 256, (LowWord (BitVec.ofFin i)).toNat < 16 by decide) x.toFin
  have read (j : Nat) (hj : j ≤ M) : ∃ y, r[j]? = some y := by
    cases t : r[j]? with
    | none =>
      have lt := Array.getElem?_eq_none_iff.mp t
      rw [p.route.size] at lt
      omega
    | some y => exact ⟨y,rfl⟩
  obtain ⟨y,hy⟩ := read (i - 1) (by omega)
  obtain ⟨z,hz⟩ := read (i + 1) (by omega)
  have classify {j : Nat} {z : Vertex} (zlo : 1 ≤ j) (zhi : j < M)
      (hz : r[j]? = some z) (ux : Unit z x) : z = LowWord x ||| 240 := by
    have zg := (v.base _ _ hz).1
    have zd := p.upstairs _ _ zlo zhi hz
    have zs := v.side _ _ zlo zhi hz
    rcases shared_neighbor_table xd zd hcount ⟨base,bx⟩ (unit_reverse ux) with ⟨same,port⟩ | top | ⟨b,l⟩
    · exact (no_shared_balanced_neighbor h good lift radius xg zg xd side ux xt same ⟨base,bx⟩ port).elim
    · exact top
    · exact (below_count h h.core good lift b zs zg zd l).elim
  have hyx := unit_of_adj (p.route.edges _ _ _ hy (show r[i - 1 + 1]? = some x from
    (show i = i - 1 + 1 by omega) ▸ hx))
  have hxz := unit_of_adj (p.route.edges _ _ _ hx hz)
  have eq := (classify (by omega) (by omega) hy hyx).trans
    (classify (by omega) (by omega) hz (unit_reverse hxz)).symm
  have zero : Trail (Edge G) y z 0 := eq ▸ .refl
  have lower := v.sep _ _ _ _ _ (by omega) hy hz zero
  omega

private theorem route_shared_clear {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (good : CubeModel.Good (DSide G)) (lift : LiftedCenter G M e f)
    (P : TileCenterPath G M e f r) (ctx : Context) (ctxE : ctx.e = mask e) (ctxF : ctx.f = mask f)
    (radius : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i : Nat} {x : Vertex} (lo : 3 ≤ i) (hi : i ≤ M - 3)
    (hx : r[i]? = some x) : SharedClear ctx x := by
  rintro ⟨typ,word,bal⟩
  rw [ctxE,ctxF] at word
  exact case_three_shared_clear h good lift P (radius typ) lo hi hx word bal

theorem route_options_bulk {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = mask e) (ctxF : ctx.f = mask f)
    (out : ∀ x, Chosen G 0 x → CoreTileLean.outside ctx x = false)
    (r113 : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i j : Nat} {x y : Vertex} (ilo : 3 ≤ i) (ihi : i ≤ M - 3)
    (jlo : 4 ≤ j) (jhi : j ≤ M - 4) (hx : r[i]? = some x) (hy : r[j]? = some y)
    (step : Unit x y) (rows : List Vertex) (len : rows.length ≠ 3)
    (frontEq : CoreTileLean.Enumeration.front rows = x) :
    y ∈ CoreTileLean.Enumeration.options ctx rows := by
  have v := P.view h
  have long := h.length
  have xD := P.upstairs _ _ (by omega) (by omega) hx
  have yD := P.upstairs _ _ (by omega) (by omega) hy
  have cx := v.base _ _ hx
  have cy := v.base _ _ hy
  have yh := bulk_high h tower good lift jlo jhi yD cy (v.side _ _ (by omega) (by omega) hy)
    (v.front _ _ hy) (v.back _ _ hy)
  exact options_after_entry ctx len frontEq step xD yD yh
    (P.bulk_low h tower good lift r113 ilo ihi hx)
    (P.bulk_low h tower good lift r113 (by omega) (by omega) hy) (out _ cx) (out _ cy)
    (route_shared_clear h good lift P ctx ctxE ctxF r241 ilo ihi hx)
    (route_shared_clear h good lift P ctx ctxE ctxF r241 (by omega) (by omega) hy)
    (top_edge h.original.square h.original.active tower cx cy xD yD step)

theorem route_options_entry {G : Vertex → Prop} {M : Nat} {r : Array Vertex} {e f : Axis}
    (h : CenterObstruction G M) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (lift : LiftedCenter G M e f) (P : TileCenterPath G M e f r)
    (ctx : Context) (ctxE : ctx.e = mask e) (ctxF : ctx.f = mask f)
    (out : ∀ x, Chosen G 0 x → CoreTileLean.outside ctx x = false)
    (r113 : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x)
    (r241 : ctx.type = 3 → ∀ x, distance x 241 ≤ 2 → ¬ Chosen G 0 x)
    {i : Nat} {p y : Vertex} {a : Axis} (ph : p = 4 ∨ p = 11)
    (ah : 4 ≤ a.val) (an : a ≠ 7) (ilo : 3 ≤ i) (ihi : i ≤ M - 3)
    (hy : r[i]? = some y) (away : y ≠ atD p) (startC : Chosen G 0 (atDE p a))
    (step : Unit (atDE p a) y) (rows : List Vertex) (len : rows.length = 3)
    (frontEq : CoreTileLean.Enumeration.front rows = atDE p a) :
    y ∈ CoreTileLean.Enumeration.options ctx rows := by
  have long := h.length
  have yD := P.upstairs _ _ (by omega) (by omega) hy
  have cy := P.route.selected _ _ hy
  have pD : DOne (atDE p a) := d_keep an (d_of_base (by rcases ph with rfl | rfl <;> decide))
  exact options_at_entry ctx len frontEq ph ah an yD away step
    (P.bulk_low h tower good lift r113 ilo ihi hy) (out _ cy)
    (route_shared_clear h good lift P ctx ctxE ctxF r241 ilo ihi hy)
    (top_edge h.original.square h.original.active tower startC cy pD yD step)

end EightGeometry

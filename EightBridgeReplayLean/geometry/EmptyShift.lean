import ShiftPins
import Tower

namespace EightGeometry

set_option maxRecDepth 20000

private def Poles (p q : Vertex) : Prop := (p = 4 ∧ q = 11) ∨ (p = 11 ∧ q = 4)

private theorem pole_low {p q : Vertex} (pq : Poles p q) : p.toNat < 16 ∧ q.toNat < 16 := by
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide

private theorem port_low {p q : Vertex} (pq : Poles p q) (i : Fin 4) :
    (flip p (lowAxis i)).toNat < 16 := by
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact (show ∀ j : Fin 4, (leftPort j).toNat < 16 by decide) i
  · exact (show ∀ j : Fin 4, (rightPort j).toNat < 16 by decide) i

private theorem balanced_at_port {p q : Vertex} (pq : Poles p q) (i : Fin 4) :
    ∃ j : Fin 4, Balanced (flip (flip p (lowAxis i)) (lowAxis j)) := by
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact (show ∀ i : Fin 4, ∃ j : Fin 4, let b := flip (leftPort i) (lowAxis j)
      b.toNat < 16 ∧ CoreTileLean.distance b 4 = 2 by decide) i
  · exact (show ∀ i : Fin 4, ∃ j : Fin 4, let b := flip (rightPort i) (lowAxis j)
      b.toNat < 16 ∧ CoreTileLean.distance b 4 = 2 by decide) i

private theorem oriented_distances {p q b : Vertex} (pq : Poles p q) (hb : Balanced b) :
    CubeModel.dist (atD p) (atD b) = 2 ∧ CubeModel.dist (atD b) (atD q) = 2 := by
  obtain ⟨l, r⟩ := balanced_distances hb
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact ⟨l, r⟩
  · constructor
    · unfold CubeModel.dist at r ⊢
      rw [symmDiff_comm]
      exact r
    · unfold CubeModel.dist at l ⊢
      rw [symmDiff_comm]
      exact l

private theorem low_tower_port {p q : Vertex} (pq : Poles p q) {e : Axis}
    (he : 4 ≤ e.val) (ne : e ≠ 7) :
    ∃ i : Fin 4, let u := flip (flip p (lowAxis i)) e
      DZero u ∧ Rank u = FromT u := by
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · refine ⟨0, ?_⟩
    exact (show ∀ e : Axis, 4 ≤ e.val → e ≠ 7 →
      DZero (flip (leftPort 0) e) ∧ Rank (flip (leftPort 0) e) = FromT (flip (leftPort 0) e)
      by decide) e he ne
  · refine ⟨1, ?_⟩
    exact (show ∀ e : Axis, 4 ≤ e.val → e ≠ 7 →
      DZero (flip (rightPort 1) e) ∧ Rank (flip (rightPort 1) e) = FromT (flip (rightPort 1) e)
      by decide) e he ne

private theorem pole_tower {G : Vertex → Prop} (tower : TowerFacts G)
    {p q : Vertex} (pq : Poles p q) {e : Axis} (he : 4 ≤ e.val) (ne : e ≠ 7) :
    Chosen G 0 (flip p e) := by
  have tab : ∀ e : Axis, 4 ≤ e.val → e ≠ 7 →
      BitVec.ofNat 8 (2 ^ e.val) ∈ ([16, 32, 64] : List Vertex) := by decide
  obtain ⟨l, r⟩ := tower.poles _ (tab e he ne)
  rcases pq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact l
  · exact r

private theorem exclude_port {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (core : CoreLabel G) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    {p q : Vertex} (pq : Poles p q) (cp : Chosen G 0 p) (cq : Chosen G 0 q)
    (portsP : ∀ i, Chosen G 0 (flip p (lowAxis i)))
    (portsQ : ∀ i, Chosen G 0 (flip q (lowAxis i)))
    (opp : ∀ i j : Fin 4, i ≠ j → Chosen G 0 (atD (flip p (lowAxis i))) →
      ¬ Chosen G 0 (atD (flip q (lowAxis j))))
    (minimum : ∀ k, Trail (Edge G) p q k → 12 ≤ k)
    {e f : Axis} (he : 4 ≤ e.val) (en : e ≠ 7) (fn : f ≠ 7)
    (pDe : Chosen G 0 (atDE p e)) (qDf : Chosen G 0 (atDE q f))
    (between : Reach (DSide G) (atDE p e) (atDE q f)) :
    ∀ i, ¬ Chosen G 0 (atD (flip p (lowAxis i))) := by
  classical
  intro i goodI
  let j : Fin 4 := if i = 0 then 1 else 0
  have ne : i ≠ j := by
    unfold j
    split <;> simp_all
  have qD := lifts_pole sq act cq (portsQ j) (opp i j ne goodI)
  obtain ⟨hp, hq⟩ := pole_low pq
  have pbit := d_of_base hp
  have qbit := d_of_base hq
  have toQ : Reach (DSide G) (atDE p e) (atD q) := between.tail
    (side_reverse (side_extend qD.1 qDf.1 qbit (d_keep fn qbit) ⟨f, rfl⟩))
  have exit : Edge G (atD q) q := ⟨unit_reverse ⟨7, rfl⟩, qD.1, cq.1⟩
  have enterB (k : Fin 4) (ck : Chosen G 0 (atD (flip p (lowAxis k)))) :
      ∃ b, Balanced b ∧ Edge (DSide G) (atD (flip p (lowAxis k))) (atD b) := by
    obtain ⟨l, hb⟩ := balanced_at_port pq k
    exact ⟨_, hb, side_extend ck.1 (hole_is_isolated sq act (balanced_hole core hb) 7)
      (d_of_base (port_low pq k)) (d_of_base hb.1) (both_shift 7 ⟨lowAxis l, rfl⟩)⟩
  by_cases pD : Chosen G 0 (atD p)
  · obtain ⟨b, hb, toB⟩ := enterB i goodI
    obtain ⟨dp, dq⟩ := oriented_distances pq hb
    have pu : Edge (DSide G) (atD p) (atD (flip p (lowAxis i))) :=
      side_extend pD.1 goodI.1 pbit (d_of_base (port_low pq i))
        (both_shift 7 ⟨lowAxis i, rfl⟩)
    have pb : Reach (DSide G) (atD p) (atD b) := (Relation.ReflTransGen.single pu).tail toB
    have pe : Edge (DSide G) (atD p) (atDE p e) :=
      side_extend pD.1 pDe.1 pbit (d_keep en pbit) ⟨e, rfl⟩
    obtain ⟨m, ml, pB⟩ := short_in_D good dp pb
    obtain ⟨n, nl, bQ⟩ := short_in_D good dq ((reach_reverse pb).trans (toQ.head pe))
    have enter : Edge G p (atD p) := ⟨⟨7, rfl⟩, cp.1, pD.1⟩
    have lower := minimum _ ((((Trail.single enter).append pB).append bQ).step exit)
    omega
  · obtain ⟨k, out, eq⟩ := low_tower_port pq he en
    let u := flip p (lowAxis k)
    have uk : Chosen G 0 u := portsP k
    have ub := d_of_base (port_low pq k)
    have ph : Hole G 0 (atD p) := ⟨pD, p, cp, ⟨7, rfl⟩⟩
    have uDg : G (atD u) := by
      change G (flip (flip p (lowAxis k)) 7)
      rw [flip_comm p (lowAxis k) 7]
      exact hole_is_isolated sq act ph _
    have uD := chosen_extend uk (show Unit u (atD u) from ⟨7, rfl⟩) uDg
    have ueOff : ¬ Chosen G 0 (flip u e) := fun c => (Nat.lt_irrefl _)
      (eq ▸ tower.distance _ out c)
    have uh : Hole G 0 (flip u e) := ⟨ueOff, u, uk, ⟨e, rfl⟩⟩
    have uDeg : G (atDE u e) := by
      change G (flip (flip u 7) e)
      rw [flip_comm u 7 e]
      exact hole_is_isolated sq act uh 7
    have intoU : Edge (DSide G) (atDE p e) (atDE u e) :=
      side_extend pDe.1 uDeg (d_keep en pbit) (d_keep en ub)
        (both_shift e (both_shift 7 ⟨lowAxis k, rfl⟩))
    have downU : Edge (DSide G) (atDE u e) (atD u) :=
      side_extend uDeg uDg (d_keep en ub) ub (unit_reverse ⟨e, rfl⟩)
    obtain ⟨b, hb, toB⟩ := enterB k uD
    obtain ⟨_, dq⟩ := oriented_distances pq hb
    have fromB := ((toQ.head (side_reverse intoU)).head (side_reverse downU)).head (side_reverse toB)
    obtain ⟨n, nl, bQ⟩ := short_in_D good dq fromB
    have pE := pole_tower tower pq he en
    have up : Edge G p (flip p e) := ⟨⟨e, rfl⟩, cp.1, pE.1⟩
    have across : Edge G (flip p e) (atDE p e) := ⟨⟨7, flip_comm p 7 e⟩, pE.1, pDe.1⟩
    have start := (Trail.single up).step across
    have continuation := (((Trail.single intoU).step downU).step toB)
    have lower := minimum _ (((start.append (trail_from_side continuation)).append bQ).step exit)
    omega

/-- A lifted upper-facet connection forces both lower shifted-port sets to be empty. -/
theorem empty_shifted_ports {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (core : CoreLabel G) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (bad : ∀ i j, i ≠ j → Bad G (CubeModel.Short G) (leftPort i) (rightPort j))
    (minimum : ∀ k, Trail (Edge G) 4 11 k → 12 ≤ k)
    {e f : Axis} (he : 4 ≤ e.val) (hf : 4 ≤ f.val) (en : e ≠ 7) (fn : f ≠ 7)
    (pDe : Chosen G 0 (atDE 4 e)) (qDf : Chosen G 0 (atDE 11 f))
    (between : Reach (DSide G) (atDE 4 e) (atDE 11 f)) :
    (∀ i, ¬ Chosen G 0 (atD (leftPort i))) ∧ (∀ i, ¬ Chosen G 0 (atD (rightPort i))) := by
  have conflict (i j : Fin 4) (ne : i ≠ j) (cl : Chosen G 0 (atD (leftPort i)))
      (cr : Chosen G 0 (atD (rightPort j))) : False :=
    offmatching_no_helper sq act core ne (bad i j ne) (e := 7) (by decide) cl.1 cr.1
  have rev (k : Nat) (t : Trail (Edge G) 11 4 k) : 12 ≤ k :=
    minimum k (t.reverse (fun l => ⟨unit_reverse l.1, l.2.2, l.2.1⟩))
  exact ⟨exclude_port sq act core tower good (.inl ⟨rfl, rfl⟩) core.p core.q core.left core.right
    conflict minimum he en fn pDe qDf between,
    exclude_port sq act core tower good (.inr ⟨rfl, rfl⟩) core.q core.p core.right core.left
      (fun i j ne a b => conflict j i ne.symm b a) rev hf fn en qDf pDe (reach_reverse between)⟩

theorem shifted_pins_of_lift {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (core : CoreLabel G) (tower : TowerFacts G) (good : CubeModel.Good (DSide G))
    (bad : ∀ i j, i ≠ j → Bad G (CubeModel.Short G) (leftPort i) (rightPort j))
    (minimum : ∀ k, Trail (Edge G) 4 11 k → 12 ≤ k)
    {e f : Axis} (he : 4 ≤ e.val) (hf : 4 ≤ f.val) (en : e ≠ 7) (fn : f ≠ 7)
    (pDe : Chosen G 0 (atDE 4 e)) (qDf : Chosen G 0 (atDE 11 f))
    (between : Reach (DSide G) (atDE 4 e) (atDE 11 f)) : ShiftPins G e f := by
  obtain ⟨l, r⟩ := empty_shifted_ports sq act core tower good bad minimum he hf en fn pDe qDf between
  exact shifted_pins sq act core good minimum en fn l r pDe qDf between

end EightGeometry

import RouteTransfer

namespace EightGeometry

set_option maxRecDepth 20000

open CoreTileLean (adj distance)

private abbrev lowWord (x : Vertex) : Vertex := x &&& 15
private abbrev highWord (x : Vertex) : Vertex := x &&& 112
abbrev DZero (x : Vertex) : Prop := x &&& 128 = 0
abbrev Rank (x : Vertex) : Nat := distance (highWord x) 0
abbrev FromT (x : Vertex) : Nat := distance (lowWord x) 1

private abbrev center1 (x : Vertex) : Vertex := highWord x ||| 1
private abbrev nearerLow (x : Vertex) : Vertex :=
  let d := lowWord x ^^^ 1
  x ^^^ (if d &&& 1 != 0 then 1 else if d &&& 2 != 0 then 2 else if d &&& 4 != 0 then 4 else 8)
private abbrev nearerHigh (x : Vertex) : Vertex :=
  x ^^^ (if x &&& 16 != 0 then 16 else if x &&& 32 != 0 then 32 else 64)
private abbrev poleOf (x : Vertex) : Vertex :=
  if distance (lowWord x) 4 = 1 then 4 else 11
private abbrev pole3 (x : Vertex) : Vertex := highWord x ||| poleOf x
private abbrev pole2 (x : Vertex) : Vertex := pole3 x ^^^ 16
private abbrev pole1 (x : Vertex) : Vertex := pole2 x ^^^ 32

private theorem base_eq (x : Vertex) :
    DZero x → Rank x = 0 → FromT x = 0 → x = 1 := by
  have tab : ∀ z : Fin 256, let x := (BitVec.ofFin z : Vertex)
      DZero x → Rank x = 0 → FromT x = 0 → x = 1 := by decide
  exact tab x.toFin

private theorem radius_by_rank (x : Vertex) :
    DZero x → FromT x < Rank x → distance x 113 ≤ 2 := by
  have tab : ∀ z : Fin 256, let x := (BitVec.ofFin z : Vertex)
      DZero x → FromT x < Rank x → distance x 113 ≤ 2 := by decide
  exact tab x.toFin

private theorem rank_bound (x : Vertex) : Rank x ≤ 3 := by
  have tab : ∀ z : Fin 256, Rank (BitVec.ofFin z) ≤ 3 := by decide
  exact tab x.toFin

private theorem geometry1 (x : Vertex) (hd : DZero x) (r : Rank x = 1) (d : FromT x = 1) :
    distance (center1 x) 113 ≤ 2 ∧ adj 1 (center1 x) = true ∧ adj (center1 x) x = true := by
  have tab : ∀ z : Fin 256, let x := (BitVec.ofFin z : Vertex)
      DZero x → Rank x = 1 → FromT x = 1 →
        distance (center1 x) 113 ≤ 2 ∧ adj 1 (center1 x) = true ∧ adj (center1 x) x = true := by decide
  exact tab x.toFin hd r d

private theorem geometry2 (x : Vertex) (hd : DZero x) (r : Rank x = 2) (d : FromT x = 2) :
    let y := nearerLow x
    let z := nearerHigh y
    DZero z ∧ Rank z = 1 ∧ FromT z = 1 ∧
      lowWord z ∈ ([0, 3, 5, 9] : List Vertex) ∧ adj (lowWord z) z = true ∧
      distance y 113 ≤ 2 ∧ adj z y = true ∧ adj y x = true := by
  have tab : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      DZero x → Rank x = 2 → FromT x = 2 →
        let y := nearerLow x
        let z := nearerHigh y
        DZero z ∧ Rank z = 1 ∧ FromT z = 1 ∧
          lowWord z ∈ ([0, 3, 5, 9] : List Vertex) ∧ adj (lowWord z) z = true ∧
          distance y 113 ≤ 2 ∧ adj z y = true ∧ adj y x = true := by decide
  exact tab x.toFin hd r d

private theorem geometry3 (x : Vertex) (hd : DZero x) (r : Rank x = 3) (d : FromT x = 3) :
    distance (pole3 x) 113 ≤ 2 ∧ DZero (pole2 x) ∧ Rank (pole2 x) = 2 ∧
      FromT (pole2 x) = 2 ∧ (pole1 x = 4 ^^^ 64 ∨ pole1 x = 11 ^^^ 64) ∧
      adj (pole1 x) (pole2 x) = true ∧ adj (pole2 x) (pole3 x) = true ∧ adj (pole3 x) x = true := by
  have tab : ∀ r : Fin 256, let x := (BitVec.ofFin r : Vertex)
      DZero x → Rank x = 3 → FromT x = 3 →
        distance (pole3 x) 113 ≤ 2 ∧ DZero (pole2 x) ∧ Rank (pole2 x) = 2 ∧
          FromT (pole2 x) = 2 ∧ (pole1 x = 4 ^^^ 64 ∨ pole1 x = 11 ^^^ 64) ∧
          adj (pole1 x) (pole2 x) = true ∧ adj (pole2 x) (pole3 x) = true ∧ adj (pole3 x) x = true := by decide
  exact tab x.toFin hd r d

private theorem port_choice {G : Vertex → Prop} (core : CoreLabel G) {x : Vertex}
    (h : x ∈ ([0, 3, 5, 9] : List Vertex)) : Chosen G 0 x := by
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at h
  rcases h with eq | eq | eq | eq <;> subst x
  · exact core.left 2
  · exact core.right 3
  · exact core.left 0
  · exact core.right 1

private theorem outer_of_adj {G : Vertex → Prop} {h x : Vertex}
    (cx : Chosen G 0 x) (off : ¬ Chosen G 0 h) (step : adj x h = true) :
    Hole G 0 h := ⟨off, x, cx, unit_of_adj step⟩

private theorem veto {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    {h y x : Vertex} (hole : Hole G 0 h) (out : ¬ Chosen G 0 y)
    (a : adj h y = true) (b : adj y x = true) : ¬ Chosen G 0 x := by
  intro cx
  obtain ⟨i, eq⟩ := unit_of_adj a
  have gy : G y := by rw [eq]; exact hole_is_isolated sq act hole i
  exact out (chosen_extend cx (unit_reverse (unit_of_adj b)) gy)

structure TowerFacts (G : Vertex → Prop) : Prop where
  distance : ∀ x, DZero x → Chosen G 0 x → Rank x < FromT x
  poles : ∀ a ∈ ([16, 32, 64] : List Vertex),
    Chosen G 0 (4 ^^^ a) ∧ Chosen G 0 (11 ^^^ a)

/-- In every hard orbit the endpoint 113 is an opposite-phase edge endpoint.
Its radius and boundary isolation force the whole strict tower inequality. -/
theorem tower_facts {G : Vertex → Prop} (sq : SquareRule G) (act : AllActive G 0)
    (core : CoreLabel G)
    (radius : ∀ x, distance x 113 ≤ 2 → ¬ Chosen G 0 x) : TowerFacts G := by
  have clear1 (x : Vertex) (hd : DZero x) (r : Rank x = 1) (d : FromT x = 1) :
      ¬ Chosen G 0 x := by
    obtain ⟨out, a, b⟩ := geometry1 x hd r d
    exact veto sq act core.h1 (radius _ out) a b
  have clear2 (x : Vertex) (hd : DZero x) (r : Rank x = 2) (d : FromT x = 2) :
      ¬ Chosen G 0 x := by
    obtain ⟨hz, rz, dz, base, touch, out, yz, xy⟩ := geometry2 x hd r d
    have hole := outer_of_adj (port_choice core base) (clear1 _ hz rz dz) touch
    exact veto sq act hole (radius _ out) yz xy
  have poles : ∀ a ∈ ([16, 32, 64] : List Vertex),
      Chosen G 0 (4 ^^^ a) ∧ Chosen G 0 (11 ^^^ a) := by
    intro a ha
    have cert : ∀ a ∈ ([16, 32, 64] : List Vertex),
        DZero (5 ^^^ a) ∧ Rank (5 ^^^ a) = 1 ∧ FromT (5 ^^^ a) = 1 ∧
        DZero (9 ^^^ a) ∧ Rank (9 ^^^ a) = 1 ∧ FromT (9 ^^^ a) = 1 ∧
        adj 4 (4 ^^^ a) = true ∧ adj 11 (11 ^^^ a) = true ∧
        adj 5 (5 ^^^ a) = true ∧ adj 9 (9 ^^^ a) = true ∧
        adj (4 ^^^ a) (5 ^^^ a) = true ∧ adj (11 ^^^ a) (9 ^^^ a) = true := by
      intro b hb
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at hb
      rcases hb with h | h | h <;> subst b <;> decide
    obtain ⟨dp, rp, lp, dq, rq, lq, ap, aq, wp, wq, sidep, sideq⟩ := cert a ha
    have hp := outer_of_adj (core.left 0) (clear1 _ dp rp lp) wp
    have hq := outer_of_adj (core.right 1) (clear1 _ dq rq lq) wq
    constructor
    · by_contra out
      exact hole_independent sq act (outer_of_adj core.p out ap) hp (unit_of_adj sidep)
    · by_contra out
      exact hole_independent sq act (outer_of_adj core.q out aq) hq (unit_of_adj sideq)
  refine ⟨?_, poles⟩
  intro x hd cx
  by_contra! denied
  by_cases small : FromT x < Rank x
  · exact radius x (radius_by_rank x hd small) cx
  have same : FromT x = Rank x := by omega
  have bound := rank_bound x
  have ranks : Rank x = 0 ∨ Rank x = 1 ∨ Rank x = 2 ∨ Rank x = 3 := by omega
  rcases ranks with r | r | r | r
  · have eq := base_eq x hd r (same.trans r)
    exact core.h1.1 (eq ▸ cx)
  · exact clear1 x hd r (same.trans r) cx
  · exact clear2 x hd r (same.trans r) cx
  · obtain ⟨out, h2, r2, d2, lowPole, touch, forward, endEdge⟩ :=
      geometry3 x hd r (same.trans r)
    have both := poles 64 (by simp)
    have p1 : Chosen G 0 (pole1 x) := by
      rcases lowPole with hp | hq
      · exact hp.symm ▸ both.1
      · exact hq.symm ▸ both.2
    have hole := outer_of_adj p1 (clear2 _ h2 r2 d2) touch
    exact veto sq act hole (radius _ out) forward endEdge cx

end EightGeometry

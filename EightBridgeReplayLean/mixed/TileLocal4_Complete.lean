import TileLocal4_19

namespace CoreTileLean.Enumeration

theorem case4DirectExhausted : check case4 (knownBool case4) 52 (firstState case4) = true := by
  change check case4 (knownBool case4) 52 node4S2584 = true
  exact node4P2584

theorem case4DirectNoRoute {p} {C H : Vertex → Bool}
    (laws : PathLaws case4 p) (geometry : Geometry C H case4)
    (route : RouteHypotheses C p.toArray) : False :=
  no_admissible_by_steps case4DirectExhausted laws geometry route

#print axioms case4DirectNoRoute

end CoreTileLean.Enumeration

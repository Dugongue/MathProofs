import TileLocal4_18

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S2570 : Prefix := ⟨[246,254,252,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2570 : check case4 (knownBool case4) 43 node4S2570 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fefcdc9c948404,34,4,7⟩) (by decide +kernel) rfl)

def node4S2571 : Prefix := ⟨[254,252,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2571 : check case4 (knownBool case4) 44 node4S2571 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2569 (.cons node4P2570 (.nil)))

def node4S2572 : Prefix := ⟨[254,252,220,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2572 : check case4 (knownBool case4) 45 node4S2572 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2571 (.nil))

def node4S2573 : Prefix := ⟨[236,252,220,156,148,132,4],[230,231,239,175,171,139,11],253⟩
theorem node4P2573 : check case4 (knownBool case4) 44 node4S2573 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2574 : Prefix := ⟨[236,252,220,156,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P2574 : check case4 (knownBool case4) 45 node4S2574 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2573 (.nil))

def node4S2575 : Prefix := ⟨[252,220,156,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P2575 : check case4 (knownBool case4) 46 node4S2575 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2572 (.cons node4P2574 (.nil)))

def node4S2576 : Prefix := ⟨[254,252,220,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2576 : check case4 (knownBool case4) 45 node4S2576 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefcdc9c948404,36,6,11⟩) (by decide +kernel) rfl)

def node4S2577 : Prefix := ⟨[236,252,220,156,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P2577 : check case4 (knownBool case4) 45 node4S2577 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2578 : Prefix := ⟨[252,220,156,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P2578 : check case4 (knownBool case4) 46 node4S2578 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2576 (.cons node4P2577 (.nil)))

def node4S2579 : Prefix := ⟨[252,220,156,148,132,4],[239,175,171,139,11],252⟩
theorem node4P2579 : check case4 (knownBool case4) 47 node4S2579 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2563 (.cons node4P2566 (.cons node4P2575 (.cons node4P2578 (.nil)))))

def node4S2580 : Prefix := ⟨[220,156,148,132,4],[239,175,171,139,11],252⟩
theorem node4P2580 : check case4 (knownBool case4) 48 node4S2580 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2477 (.cons node4P2525 (.cons node4P2560 (.cons node4P2579 (.nil)))))

def node4S2581 : Prefix := ⟨[220,156,148,132,4],[175,171,139,11],252⟩
theorem node4P2581 : check case4 (knownBool case4) 49 node4S2581 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P2456 (.cons node4P2580 (.nil)))

def node4S2582 : Prefix := ⟨[156,148,132,4],[175,171,139,11],188⟩
theorem node4P2582 : check case4 (knownBool case4) 50 node4S2582 = true :=
  branchNode (fuel := 49) (xs := [188,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P2432 (.cons node4P2581 (.nil)))

def node4S2583 : Prefix := ⟨[156,148,132,4],[171,139,11],184⟩
theorem node4P2583 : check case4 (knownBool case4) 51 node4S2583 = true :=
  branchNode (fuel := 50) (xs := [187,235,170,175])
    (by decide +kernel) (by decide +kernel) (.cons node4P1969 (.cons node4P2220 (.cons node4P2401 (.cons node4P2582 (.nil)))))

def node4S2584 : Prefix := ⟨[148,132,4],[171,139,11],176⟩
theorem node4P2584 : check case4 (knownBool case4) 52 node4S2584 = true :=
  branchNode (fuel := 51) (xs := [180,212,150,156])
    (by decide +kernel) (by decide +kernel) (.cons node4P240 (.cons node4P1233 (.cons node4P1908 (.cons node4P2583 (.nil)))))

end CoreTileLean.Enumeration

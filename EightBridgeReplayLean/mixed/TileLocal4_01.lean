import TileLocalSteps
import TileCatalog4

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S0 : Prefix := ⟨[254,246,182,180,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P0 : check case4 (knownBool case4) 45 node4S0 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafef6b6b4948404,33,7,0⟩) (by decide +kernel) rfl)

def node4S1 : Prefix := ⟨[230,246,182,180,148,132,4],[218,250,186,187,171,139,11],243⟩
theorem node4P1 : check case4 (knownBool case4) 44 node4S1 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2 : Prefix := ⟨[230,246,182,180,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P2 : check case4 (knownBool case4) 45 node4S2 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1 (.nil))

def node4S3 : Prefix := ⟨[246,182,180,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P3 : check case4 (knownBool case4) 46 node4S3 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P0 (.cons node4P2 (.nil)))

def node4S4 : Prefix := ⟨[246,182,180,148,132,4],[186,187,171,139,11],243⟩
theorem node4P4 : check case4 (knownBool case4) 47 node4S4 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P3 (.nil))

def node4S5 : Prefix := ⟨[182,180,148,132,4],[186,187,171,139,11],179⟩
theorem node4P5 : check case4 (knownBool case4) 48 node4S5 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P4 (.nil))

def node4S6 : Prefix := ⟨[254,246,182,180,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P6 : check case4 (knownBool case4) 45 node4S6 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffef6b6b4948404,33,8,0⟩) (by decide +kernel) rfl)

def node4S7 : Prefix := ⟨[230,246,182,180,148,132,4],[223,255,191,187,171,139,11],246⟩
theorem node4P7 : check case4 (knownBool case4) 44 node4S7 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S8 : Prefix := ⟨[230,246,182,180,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P8 : check case4 (knownBool case4) 45 node4S8 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P7 (.nil))

def node4S9 : Prefix := ⟨[246,182,180,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P9 : check case4 (knownBool case4) 46 node4S9 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P6 (.cons node4P8 (.nil)))

def node4S10 : Prefix := ⟨[246,182,180,148,132,4],[191,187,171,139,11],246⟩
theorem node4P10 : check case4 (knownBool case4) 47 node4S10 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P9 (.nil))

def node4S11 : Prefix := ⟨[182,180,148,132,4],[191,187,171,139,11],182⟩
theorem node4P11 : check case4 (knownBool case4) 48 node4S11 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P10 (.nil))

def node4S12 : Prefix := ⟨[182,180,148,132,4],[187,171,139,11],178⟩
theorem node4P12 : check case4 (knownBool case4) 49 node4S12 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P5 (.cons node4P11 (.nil)))

def node4S13 : Prefix := ⟨[254,252,188,180,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P13 : check case4 (knownBool case4) 45 node4S13 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafefcbcb4948404,33,9,0⟩) (by decide +kernel) rfl)

def node4S14 : Prefix := ⟨[236,252,188,180,148,132,4],[218,250,186,187,171,139,11],249⟩
theorem node4P14 : check case4 (knownBool case4) 44 node4S14 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S15 : Prefix := ⟨[236,252,188,180,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P15 : check case4 (knownBool case4) 45 node4S15 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P14 (.nil))

def node4S16 : Prefix := ⟨[252,188,180,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P16 : check case4 (knownBool case4) 46 node4S16 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P13 (.cons node4P15 (.nil)))

def node4S17 : Prefix := ⟨[252,188,180,148,132,4],[186,187,171,139,11],249⟩
theorem node4P17 : check case4 (knownBool case4) 47 node4S17 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P16 (.nil))

def node4S18 : Prefix := ⟨[188,180,148,132,4],[186,187,171,139,11],185⟩
theorem node4P18 : check case4 (knownBool case4) 48 node4S18 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P17 (.nil))

def node4S19 : Prefix := ⟨[254,252,188,180,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P19 : check case4 (knownBool case4) 45 node4S19 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefcbcb4948404,33,10,0⟩) (by decide +kernel) rfl)

end CoreTileLean.Enumeration

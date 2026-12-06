import TileLocal4_01

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S20 : Prefix := ⟨[236,252,188,180,148,132,4],[223,255,191,187,171,139,11],252⟩
theorem node4P20 : check case4 (knownBool case4) 44 node4S20 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S21 : Prefix := ⟨[236,252,188,180,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P21 : check case4 (knownBool case4) 45 node4S21 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P20 (.nil))

def node4S22 : Prefix := ⟨[252,188,180,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P22 : check case4 (knownBool case4) 46 node4S22 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P19 (.cons node4P21 (.nil)))

def node4S23 : Prefix := ⟨[252,188,180,148,132,4],[191,187,171,139,11],252⟩
theorem node4P23 : check case4 (knownBool case4) 47 node4S23 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P22 (.nil))

def node4S24 : Prefix := ⟨[188,180,148,132,4],[191,187,171,139,11],188⟩
theorem node4P24 : check case4 (knownBool case4) 48 node4S24 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P23 (.nil))

def node4S25 : Prefix := ⟨[188,180,148,132,4],[187,171,139,11],184⟩
theorem node4P25 : check case4 (knownBool case4) 49 node4S25 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P18 (.cons node4P24 (.nil)))

def node4S26 : Prefix := ⟨[180,148,132,4],[187,171,139,11],176⟩
theorem node4P26 : check case4 (knownBool case4) 50 node4S26 = true :=
  branchNode (fuel := 49) (xs := [182,188])
    (by decide +kernel) (by decide +kernel) (.cons node4P12 (.cons node4P25 (.nil)))

def node4S27 : Prefix := ⟨[252,254,246,182,180,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P27 : check case4 (knownBool case4) 43 node4S27 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfef6b6b4948404,33,11,0⟩) (by decide +kernel) rfl)

def node4S28 : Prefix := ⟨[223,222,254,246,182,180,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P28 : check case4 (knownBool case4) 41 node4S28 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S29 : Prefix := ⟨[222,254,246,182,180,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P29 : check case4 (knownBool case4) 42 node4S29 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P28 (.nil))

def node4S30 : Prefix := ⟨[222,254,246,182,180,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P30 : check case4 (knownBool case4) 43 node4S30 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P29 (.nil))

def node4S31 : Prefix := ⟨[254,246,182,180,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P31 : check case4 (knownBool case4) 44 node4S31 = true :=
  branchNode (fuel := 43) (xs := [252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P27 (.cons node4P30 (.nil)))

def node4S32 : Prefix := ⟨[254,246,182,180,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P32 : check case4 (knownBool case4) 45 node4S32 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P31 (.nil))

def node4S33 : Prefix := ⟨[230,246,182,180,148,132,4],[236,232,234,235,171,139,11],247⟩
theorem node4P33 : check case4 (knownBool case4) 44 node4S33 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S34 : Prefix := ⟨[230,246,182,180,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P34 : check case4 (knownBool case4) 45 node4S34 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P33 (.nil))

def node4S35 : Prefix := ⟨[246,182,180,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P35 : check case4 (knownBool case4) 46 node4S35 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P32 (.cons node4P34 (.nil)))

def node4S36 : Prefix := ⟨[254,246,182,180,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P36 : check case4 (knownBool case4) 45 node4S36 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefef6b6b4948404,33,12,0⟩) (by decide +kernel) rfl)

def node4S37 : Prefix := ⟨[230,246,182,180,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P37 : check case4 (knownBool case4) 45 node4S37 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeee6f6b6b4948404,33,13,0⟩) (by decide +kernel) rfl)

def node4S38 : Prefix := ⟨[246,182,180,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P38 : check case4 (knownBool case4) 46 node4S38 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P36 (.cons node4P37 (.nil)))

def node4S39 : Prefix := ⟨[254,246,182,180,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P39 : check case4 (knownBool case4) 45 node4S39 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S40 : Prefix := ⟨[230,246,182,180,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P40 : check case4 (knownBool case4) 45 node4S40 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6b6b4948404,33,13,1⟩) (by decide +kernel) rfl)

def node4S41 : Prefix := ⟨[246,182,180,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P41 : check case4 (knownBool case4) 46 node4S41 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P39 (.cons node4P40 (.nil)))

def node4S42 : Prefix := ⟨[254,246,182,180,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P42 : check case4 (knownBool case4) 45 node4S42 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafef6b6b4948404,33,12,1⟩) (by decide +kernel) rfl)

def node4S43 : Prefix := ⟨[230,246,182,180,148,132,4],[218,250,234,235,171,139,11],243⟩
theorem node4P43 : check case4 (knownBool case4) 44 node4S43 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S44 : Prefix := ⟨[230,246,182,180,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P44 : check case4 (knownBool case4) 45 node4S44 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P43 (.nil))

def node4S45 : Prefix := ⟨[246,182,180,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P45 : check case4 (knownBool case4) 46 node4S45 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P42 (.cons node4P44 (.nil)))

def node4S46 : Prefix := ⟨[246,182,180,148,132,4],[234,235,171,139,11],243⟩
theorem node4P46 : check case4 (knownBool case4) 47 node4S46 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P35 (.cons node4P38 (.cons node4P41 (.cons node4P45 (.nil)))))

def node4S47 : Prefix := ⟨[182,180,148,132,4],[234,235,171,139,11],243⟩
theorem node4P47 : check case4 (knownBool case4) 48 node4S47 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P46 (.nil))

def node4S48 : Prefix := ⟨[254,246,182,180,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P48 : check case4 (knownBool case4) 45 node4S48 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefef6b6b4948404,33,12,2⟩) (by decide +kernel) rfl)

def node4S49 : Prefix := ⟨[230,246,182,180,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P49 : check case4 (knownBool case4) 45 node4S49 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeee6f6b6b4948404,33,13,2⟩) (by decide +kernel) rfl)

def node4S50 : Prefix := ⟨[246,182,180,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P50 : check case4 (knownBool case4) 46 node4S50 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P48 (.cons node4P49 (.nil)))

def node4S51 : Prefix := ⟨[252,254,246,182,180,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P51 : check case4 (knownBool case4) 43 node4S51 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfef6b6b4948404,34,0,0⟩) (by decide +kernel) rfl)

def node4S52 : Prefix := ⟨[218,222,254,246,182,180,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P52 : check case4 (knownBool case4) 41 node4S52 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S53 : Prefix := ⟨[222,254,246,182,180,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P53 : check case4 (knownBool case4) 42 node4S53 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P52 (.nil))

def node4S54 : Prefix := ⟨[222,254,246,182,180,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P54 : check case4 (knownBool case4) 43 node4S54 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P53 (.nil))

def node4S55 : Prefix := ⟨[254,246,182,180,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P55 : check case4 (knownBool case4) 44 node4S55 = true :=
  branchNode (fuel := 43) (xs := [252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P51 (.cons node4P54 (.nil)))

def node4S56 : Prefix := ⟨[254,246,182,180,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P56 : check case4 (knownBool case4) 45 node4S56 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P55 (.nil))

def node4S57 : Prefix := ⟨[230,246,182,180,148,132,4],[236,237,239,235,171,139,11],247⟩
theorem node4P57 : check case4 (knownBool case4) 44 node4S57 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S58 : Prefix := ⟨[230,246,182,180,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P58 : check case4 (knownBool case4) 45 node4S58 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P57 (.nil))

def node4S59 : Prefix := ⟨[246,182,180,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P59 : check case4 (knownBool case4) 46 node4S59 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P56 (.cons node4P58 (.nil)))

def node4S60 : Prefix := ⟨[254,246,182,180,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P60 : check case4 (knownBool case4) 45 node4S60 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S61 : Prefix := ⟨[230,246,182,180,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P61 : check case4 (knownBool case4) 45 node4S61 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6b6b4948404,33,13,3⟩) (by decide +kernel) rfl)

def node4S62 : Prefix := ⟨[246,182,180,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P62 : check case4 (knownBool case4) 46 node4S62 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P60 (.cons node4P61 (.nil)))

def node4S63 : Prefix := ⟨[254,246,182,180,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P63 : check case4 (knownBool case4) 45 node4S63 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffef6b6b4948404,33,12,3⟩) (by decide +kernel) rfl)

def node4S64 : Prefix := ⟨[230,246,182,180,148,132,4],[223,255,239,235,171,139,11],246⟩
theorem node4P64 : check case4 (knownBool case4) 44 node4S64 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S65 : Prefix := ⟨[230,246,182,180,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P65 : check case4 (knownBool case4) 45 node4S65 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P64 (.nil))

def node4S66 : Prefix := ⟨[246,182,180,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P66 : check case4 (knownBool case4) 46 node4S66 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P63 (.cons node4P65 (.nil)))

def node4S67 : Prefix := ⟨[246,182,180,148,132,4],[239,235,171,139,11],246⟩
theorem node4P67 : check case4 (knownBool case4) 47 node4S67 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P50 (.cons node4P59 (.cons node4P62 (.cons node4P66 (.nil)))))

def node4S68 : Prefix := ⟨[182,180,148,132,4],[239,235,171,139,11],246⟩
theorem node4P68 : check case4 (knownBool case4) 48 node4S68 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P67 (.nil))

def node4S69 : Prefix := ⟨[182,180,148,132,4],[235,171,139,11],242⟩
theorem node4P69 : check case4 (knownBool case4) 49 node4S69 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P47 (.cons node4P68 (.nil)))

def node4S70 : Prefix := ⟨[254,252,188,180,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P70 : check case4 (knownBool case4) 45 node4S70 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S71 : Prefix := ⟨[236,252,188,180,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P71 : check case4 (knownBool case4) 45 node4S71 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcbcb4948404,34,1,0⟩) (by decide +kernel) rfl)

def node4S72 : Prefix := ⟨[252,188,180,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P72 : check case4 (knownBool case4) 46 node4S72 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P70 (.cons node4P71 (.nil)))

def node4S73 : Prefix := ⟨[254,252,188,180,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P73 : check case4 (knownBool case4) 45 node4S73 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefefcbcb4948404,34,2,0⟩) (by decide +kernel) rfl)

def node4S74 : Prefix := ⟨[236,252,188,180,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P74 : check case4 (knownBool case4) 45 node4S74 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeeecfcbcb4948404,34,1,1⟩) (by decide +kernel) rfl)

def node4S75 : Prefix := ⟨[252,188,180,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P75 : check case4 (knownBool case4) 46 node4S75 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P73 (.cons node4P74 (.nil)))

def node4S76 : Prefix := ⟨[246,254,252,188,180,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P76 : check case4 (knownBool case4) 43 node4S76 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fefcbcb4948404,34,3,0⟩) (by decide +kernel) rfl)

def node4S77 : Prefix := ⟨[223,222,254,252,188,180,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P77 : check case4 (knownBool case4) 41 node4S77 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S78 : Prefix := ⟨[222,254,252,188,180,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P78 : check case4 (knownBool case4) 42 node4S78 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P77 (.nil))

def node4S79 : Prefix := ⟨[222,254,252,188,180,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P79 : check case4 (knownBool case4) 43 node4S79 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P78 (.nil))

def node4S80 : Prefix := ⟨[254,252,188,180,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P80 : check case4 (knownBool case4) 44 node4S80 = true :=
  branchNode (fuel := 43) (xs := [246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P76 (.cons node4P79 (.nil)))

def node4S81 : Prefix := ⟨[254,252,188,180,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P81 : check case4 (knownBool case4) 45 node4S81 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P80 (.nil))

def node4S82 : Prefix := ⟨[236,252,188,180,148,132,4],[230,226,234,235,171,139,11],253⟩
theorem node4P82 : check case4 (knownBool case4) 44 node4S82 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S83 : Prefix := ⟨[236,252,188,180,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P83 : check case4 (knownBool case4) 45 node4S83 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P82 (.nil))

def node4S84 : Prefix := ⟨[252,188,180,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P84 : check case4 (knownBool case4) 46 node4S84 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P81 (.cons node4P83 (.nil)))

def node4S85 : Prefix := ⟨[254,252,188,180,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P85 : check case4 (knownBool case4) 45 node4S85 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafefcbcb4948404,34,2,1⟩) (by decide +kernel) rfl)

def node4S86 : Prefix := ⟨[236,252,188,180,148,132,4],[218,250,234,235,171,139,11],249⟩
theorem node4P86 : check case4 (knownBool case4) 44 node4S86 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S87 : Prefix := ⟨[236,252,188,180,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P87 : check case4 (knownBool case4) 45 node4S87 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P86 (.nil))

def node4S88 : Prefix := ⟨[252,188,180,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P88 : check case4 (knownBool case4) 46 node4S88 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P85 (.cons node4P87 (.nil)))

def node4S89 : Prefix := ⟨[252,188,180,148,132,4],[234,235,171,139,11],249⟩
theorem node4P89 : check case4 (knownBool case4) 47 node4S89 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P72 (.cons node4P75 (.cons node4P84 (.cons node4P88 (.nil)))))

def node4S90 : Prefix := ⟨[188,180,148,132,4],[234,235,171,139,11],249⟩
theorem node4P90 : check case4 (knownBool case4) 48 node4S90 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P89 (.nil))

def node4S91 : Prefix := ⟨[254,252,188,180,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P91 : check case4 (knownBool case4) 45 node4S91 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefcbcb4948404,34,2,2⟩) (by decide +kernel) rfl)

def node4S92 : Prefix := ⟨[236,252,188,180,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P92 : check case4 (knownBool case4) 45 node4S92 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeeecfcbcb4948404,34,1,2⟩) (by decide +kernel) rfl)

def node4S93 : Prefix := ⟨[252,188,180,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P93 : check case4 (knownBool case4) 46 node4S93 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P91 (.cons node4P92 (.nil)))

def node4S94 : Prefix := ⟨[254,252,188,180,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P94 : check case4 (knownBool case4) 45 node4S94 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S95 : Prefix := ⟨[236,252,188,180,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P95 : check case4 (knownBool case4) 45 node4S95 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcbcb4948404,34,1,3⟩) (by decide +kernel) rfl)

def node4S96 : Prefix := ⟨[252,188,180,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P96 : check case4 (knownBool case4) 46 node4S96 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P94 (.cons node4P95 (.nil)))

def node4S97 : Prefix := ⟨[246,254,252,188,180,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P97 : check case4 (knownBool case4) 43 node4S97 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fefcbcb4948404,34,4,0⟩) (by decide +kernel) rfl)

def node4S98 : Prefix := ⟨[218,222,254,252,188,180,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P98 : check case4 (knownBool case4) 41 node4S98 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S99 : Prefix := ⟨[222,254,252,188,180,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P99 : check case4 (knownBool case4) 42 node4S99 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P98 (.nil))

def node4S100 : Prefix := ⟨[222,254,252,188,180,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P100 : check case4 (knownBool case4) 43 node4S100 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P99 (.nil))

def node4S101 : Prefix := ⟨[254,252,188,180,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P101 : check case4 (knownBool case4) 44 node4S101 = true :=
  branchNode (fuel := 43) (xs := [246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P97 (.cons node4P100 (.nil)))

def node4S102 : Prefix := ⟨[254,252,188,180,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P102 : check case4 (knownBool case4) 45 node4S102 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P101 (.nil))

def node4S103 : Prefix := ⟨[236,252,188,180,148,132,4],[230,231,239,235,171,139,11],253⟩
theorem node4P103 : check case4 (knownBool case4) 44 node4S103 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S104 : Prefix := ⟨[236,252,188,180,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P104 : check case4 (knownBool case4) 45 node4S104 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P103 (.nil))

def node4S105 : Prefix := ⟨[252,188,180,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P105 : check case4 (knownBool case4) 46 node4S105 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P102 (.cons node4P104 (.nil)))

def node4S106 : Prefix := ⟨[254,252,188,180,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P106 : check case4 (knownBool case4) 45 node4S106 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefcbcb4948404,34,2,3⟩) (by decide +kernel) rfl)

def node4S107 : Prefix := ⟨[236,252,188,180,148,132,4],[223,255,239,235,171,139,11],252⟩
theorem node4P107 : check case4 (knownBool case4) 44 node4S107 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S108 : Prefix := ⟨[236,252,188,180,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P108 : check case4 (knownBool case4) 45 node4S108 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P107 (.nil))

def node4S109 : Prefix := ⟨[252,188,180,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P109 : check case4 (knownBool case4) 46 node4S109 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P106 (.cons node4P108 (.nil)))

def node4S110 : Prefix := ⟨[252,188,180,148,132,4],[239,235,171,139,11],252⟩
theorem node4P110 : check case4 (knownBool case4) 47 node4S110 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P93 (.cons node4P96 (.cons node4P105 (.cons node4P109 (.nil)))))

def node4S111 : Prefix := ⟨[188,180,148,132,4],[239,235,171,139,11],252⟩
theorem node4P111 : check case4 (knownBool case4) 48 node4S111 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P110 (.nil))

def node4S112 : Prefix := ⟨[188,180,148,132,4],[235,171,139,11],248⟩
theorem node4P112 : check case4 (knownBool case4) 49 node4S112 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P90 (.cons node4P111 (.nil)))

def node4S113 : Prefix := ⟨[180,148,132,4],[235,171,139,11],240⟩
theorem node4P113 : check case4 (knownBool case4) 50 node4S113 = true :=
  branchNode (fuel := 49) (xs := [182,188])
    (by decide +kernel) (by decide +kernel) (.cons node4P69 (.cons node4P112 (.nil)))

def node4S114 : Prefix := ⟨[254,246,182,180,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P114 : check case4 (knownBool case4) 45 node4S114 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafef6b6b4948404,33,7,1⟩) (by decide +kernel) rfl)

def node4S115 : Prefix := ⟨[230,246,182,180,148,132,4],[218,250,186,170,171,139,11],243⟩
theorem node4P115 : check case4 (knownBool case4) 44 node4S115 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S116 : Prefix := ⟨[230,246,182,180,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P116 : check case4 (knownBool case4) 45 node4S116 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P115 (.nil))

def node4S117 : Prefix := ⟨[246,182,180,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P117 : check case4 (knownBool case4) 46 node4S117 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P114 (.cons node4P116 (.nil)))

def node4S118 : Prefix := ⟨[246,182,180,148,132,4],[186,170,171,139,11],243⟩
theorem node4P118 : check case4 (knownBool case4) 47 node4S118 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P117 (.nil))

def node4S119 : Prefix := ⟨[182,180,148,132,4],[186,170,171,139,11],179⟩
theorem node4P119 : check case4 (knownBool case4) 48 node4S119 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P118 (.nil))

def node4S120 : Prefix := ⟨[223,255,254,246,182,180,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P120 : check case4 (knownBool case4) 41 node4S120 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S121 : Prefix := ⟨[255,254,246,182,180,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P121 : check case4 (knownBool case4) 42 node4S121 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P120 (.nil))

def node4S122 : Prefix := ⟨[255,254,246,182,180,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P122 : check case4 (knownBool case4) 43 node4S122 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P121 (.nil))

def node4S123 : Prefix := ⟨[252,254,246,182,180,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P123 : check case4 (knownBool case4) 43 node4S123 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfef6b6b4948404,33,11,1⟩) (by decide +kernel) rfl)

def node4S124 : Prefix := ⟨[223,222,254,246,182,180,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P124 : check case4 (knownBool case4) 41 node4S124 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S125 : Prefix := ⟨[222,254,246,182,180,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P125 : check case4 (knownBool case4) 42 node4S125 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P124 (.nil))

def node4S126 : Prefix := ⟨[222,254,246,182,180,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P126 : check case4 (knownBool case4) 43 node4S126 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P125 (.nil))

def node4S127 : Prefix := ⟨[254,246,182,180,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P127 : check case4 (knownBool case4) 44 node4S127 = true :=
  branchNode (fuel := 43) (xs := [255,252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P122 (.cons node4P123 (.cons node4P126 (.nil))))

def node4S128 : Prefix := ⟨[254,246,182,180,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P128 : check case4 (knownBool case4) 45 node4S128 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P127 (.nil))

def node4S129 : Prefix := ⟨[230,246,182,180,148,132,4],[236,232,234,170,171,139,11],247⟩
theorem node4P129 : check case4 (knownBool case4) 44 node4S129 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S130 : Prefix := ⟨[230,246,182,180,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P130 : check case4 (knownBool case4) 45 node4S130 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P129 (.nil))

def node4S131 : Prefix := ⟨[246,182,180,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P131 : check case4 (knownBool case4) 46 node4S131 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P128 (.cons node4P130 (.nil)))

def node4S132 : Prefix := ⟨[254,246,182,180,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P132 : check case4 (knownBool case4) 45 node4S132 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefef6b6b4948404,33,12,4⟩) (by decide +kernel) rfl)

def node4S133 : Prefix := ⟨[230,246,182,180,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P133 : check case4 (knownBool case4) 45 node4S133 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeee6f6b6b4948404,33,13,4⟩) (by decide +kernel) rfl)

def node4S134 : Prefix := ⟨[246,182,180,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P134 : check case4 (knownBool case4) 46 node4S134 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P132 (.cons node4P133 (.nil)))

def node4S135 : Prefix := ⟨[254,246,182,180,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P135 : check case4 (knownBool case4) 45 node4S135 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S136 : Prefix := ⟨[230,246,182,180,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P136 : check case4 (knownBool case4) 45 node4S136 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6b6b4948404,33,13,5⟩) (by decide +kernel) rfl)

def node4S137 : Prefix := ⟨[246,182,180,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P137 : check case4 (knownBool case4) 46 node4S137 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P135 (.cons node4P136 (.nil)))

def node4S138 : Prefix := ⟨[254,246,182,180,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P138 : check case4 (knownBool case4) 45 node4S138 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafef6b6b4948404,33,12,5⟩) (by decide +kernel) rfl)

def node4S139 : Prefix := ⟨[230,246,182,180,148,132,4],[218,250,234,170,171,139,11],243⟩
theorem node4P139 : check case4 (knownBool case4) 44 node4S139 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S140 : Prefix := ⟨[230,246,182,180,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P140 : check case4 (knownBool case4) 45 node4S140 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P139 (.nil))

def node4S141 : Prefix := ⟨[246,182,180,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P141 : check case4 (knownBool case4) 46 node4S141 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P138 (.cons node4P140 (.nil)))

def node4S142 : Prefix := ⟨[246,182,180,148,132,4],[234,170,171,139,11],243⟩
theorem node4P142 : check case4 (knownBool case4) 47 node4S142 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P131 (.cons node4P134 (.cons node4P137 (.cons node4P141 (.nil)))))

def node4S143 : Prefix := ⟨[182,180,148,132,4],[234,170,171,139,11],243⟩
theorem node4P143 : check case4 (knownBool case4) 48 node4S143 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P142 (.nil))

def node4S144 : Prefix := ⟨[182,180,148,132,4],[170,171,139,11],179⟩
theorem node4P144 : check case4 (knownBool case4) 49 node4S144 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P119 (.cons node4P143 (.nil)))

def node4S145 : Prefix := ⟨[254,252,188,180,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P145 : check case4 (knownBool case4) 45 node4S145 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafefcbcb4948404,33,9,1⟩) (by decide +kernel) rfl)

def node4S146 : Prefix := ⟨[236,252,188,180,148,132,4],[218,250,186,170,171,139,11],249⟩
theorem node4P146 : check case4 (knownBool case4) 44 node4S146 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S147 : Prefix := ⟨[236,252,188,180,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P147 : check case4 (knownBool case4) 45 node4S147 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P146 (.nil))

def node4S148 : Prefix := ⟨[252,188,180,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P148 : check case4 (knownBool case4) 46 node4S148 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P145 (.cons node4P147 (.nil)))

def node4S149 : Prefix := ⟨[252,188,180,148,132,4],[186,170,171,139,11],249⟩
theorem node4P149 : check case4 (knownBool case4) 47 node4S149 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P148 (.nil))

def node4S150 : Prefix := ⟨[188,180,148,132,4],[186,170,171,139,11],185⟩
theorem node4P150 : check case4 (knownBool case4) 48 node4S150 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P149 (.nil))

def node4S151 : Prefix := ⟨[254,252,188,180,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P151 : check case4 (knownBool case4) 45 node4S151 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S152 : Prefix := ⟨[236,252,188,180,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P152 : check case4 (knownBool case4) 45 node4S152 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcbcb4948404,34,1,4⟩) (by decide +kernel) rfl)

def node4S153 : Prefix := ⟨[252,188,180,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P153 : check case4 (knownBool case4) 46 node4S153 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P151 (.cons node4P152 (.nil)))

def node4S154 : Prefix := ⟨[254,252,188,180,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P154 : check case4 (knownBool case4) 45 node4S154 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefefcbcb4948404,34,2,4⟩) (by decide +kernel) rfl)

def node4S155 : Prefix := ⟨[236,252,188,180,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P155 : check case4 (knownBool case4) 45 node4S155 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeeecfcbcb4948404,34,1,5⟩) (by decide +kernel) rfl)

def node4S156 : Prefix := ⟨[252,188,180,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P156 : check case4 (knownBool case4) 46 node4S156 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P154 (.cons node4P155 (.nil)))

def node4S157 : Prefix := ⟨[223,255,254,252,188,180,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P157 : check case4 (knownBool case4) 41 node4S157 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S158 : Prefix := ⟨[255,254,252,188,180,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P158 : check case4 (knownBool case4) 42 node4S158 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P157 (.nil))

def node4S159 : Prefix := ⟨[255,254,252,188,180,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P159 : check case4 (knownBool case4) 43 node4S159 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P158 (.nil))

def node4S160 : Prefix := ⟨[246,254,252,188,180,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P160 : check case4 (knownBool case4) 43 node4S160 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fefcbcb4948404,34,3,1⟩) (by decide +kernel) rfl)

def node4S161 : Prefix := ⟨[223,222,254,252,188,180,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P161 : check case4 (knownBool case4) 41 node4S161 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S162 : Prefix := ⟨[222,254,252,188,180,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P162 : check case4 (knownBool case4) 42 node4S162 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P161 (.nil))

def node4S163 : Prefix := ⟨[222,254,252,188,180,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P163 : check case4 (knownBool case4) 43 node4S163 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P162 (.nil))

def node4S164 : Prefix := ⟨[254,252,188,180,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P164 : check case4 (knownBool case4) 44 node4S164 = true :=
  branchNode (fuel := 43) (xs := [255,246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P159 (.cons node4P160 (.cons node4P163 (.nil))))

def node4S165 : Prefix := ⟨[254,252,188,180,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P165 : check case4 (knownBool case4) 45 node4S165 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P164 (.nil))

def node4S166 : Prefix := ⟨[236,252,188,180,148,132,4],[230,226,234,170,171,139,11],253⟩
theorem node4P166 : check case4 (knownBool case4) 44 node4S166 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S167 : Prefix := ⟨[236,252,188,180,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P167 : check case4 (knownBool case4) 45 node4S167 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P166 (.nil))

def node4S168 : Prefix := ⟨[252,188,180,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P168 : check case4 (knownBool case4) 46 node4S168 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P165 (.cons node4P167 (.nil)))

def node4S169 : Prefix := ⟨[254,252,188,180,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P169 : check case4 (knownBool case4) 45 node4S169 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafefcbcb4948404,34,2,5⟩) (by decide +kernel) rfl)

end CoreTileLean.Enumeration

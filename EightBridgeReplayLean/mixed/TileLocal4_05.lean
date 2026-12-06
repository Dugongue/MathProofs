import TileLocal4_04

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S470 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P470 : check case4 (knownBool case4) 43 node4S470 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P469 (.nil))

def node4S471 : Prefix := ⟨[218,222,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P471 : check case4 (knownBool case4) 44 node4S471 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P470 (.nil))

def node4S472 : Prefix := ⟨[218,222,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P472 : check case4 (knownBool case4) 45 node4S472 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P471 (.nil))

def node4S473 : Prefix := ⟨[254,222,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P473 : check case4 (knownBool case4) 45 node4S473 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefeded6d4948404,34,7,15⟩) (by decide +kernel) rfl)

def node4S474 : Prefix := ⟨[222,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P474 : check case4 (knownBool case4) 46 node4S474 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P468 (.cons node4P472 (.cons node4P473 (.nil))))

def node4S475 : Prefix := ⟨[221,223,222,214,212,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P475 : check case4 (knownBool case4) 42 node4S475 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S476 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P476 : check case4 (knownBool case4) 43 node4S476 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P475 (.nil))

def node4S477 : Prefix := ⟨[223,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P477 : check case4 (knownBool case4) 44 node4S477 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P476 (.nil))

def node4S478 : Prefix := ⟨[223,222,214,212,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P478 : check case4 (knownBool case4) 45 node4S478 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P477 (.nil))

def node4S479 : Prefix := ⟨[216,218,222,214,212,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P479 : check case4 (knownBool case4) 42 node4S479 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S480 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P480 : check case4 (knownBool case4) 43 node4S480 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P479 (.nil))

def node4S481 : Prefix := ⟨[218,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P481 : check case4 (knownBool case4) 44 node4S481 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P480 (.nil))

def node4S482 : Prefix := ⟨[218,222,214,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P482 : check case4 (knownBool case4) 45 node4S482 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P481 (.nil))

def node4S483 : Prefix := ⟨[252,254,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P483 : check case4 (knownBool case4) 43 node4S483 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfeded6d4948404,34,13,0⟩) (by decide +kernel) rfl)

def node4S484 : Prefix := ⟨[254,222,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P484 : check case4 (knownBool case4) 44 node4S484 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P483 (.nil))

def node4S485 : Prefix := ⟨[254,222,214,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P485 : check case4 (knownBool case4) 45 node4S485 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P484 (.nil))

def node4S486 : Prefix := ⟨[222,214,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P486 : check case4 (knownBool case4) 46 node4S486 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P478 (.cons node4P482 (.cons node4P485 (.nil))))

def node4S487 : Prefix := ⟨[223,222,214,212,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P487 : check case4 (knownBool case4) 45 node4S487 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S488 : Prefix := ⟨[218,222,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P488 : check case4 (knownBool case4) 45 node4S488 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S489 : Prefix := ⟨[252,254,222,214,212,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P489 : check case4 (knownBool case4) 42 node4S489 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S490 : Prefix := ⟨[252,254,222,214,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P490 : check case4 (knownBool case4) 43 node4S490 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P489 (.nil))

def node4S491 : Prefix := ⟨[254,222,214,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P491 : check case4 (knownBool case4) 44 node4S491 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P490 (.nil))

def node4S492 : Prefix := ⟨[254,222,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P492 : check case4 (knownBool case4) 45 node4S492 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P491 (.nil))

def node4S493 : Prefix := ⟨[222,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P493 : check case4 (knownBool case4) 46 node4S493 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P487 (.cons node4P488 (.cons node4P492 (.nil))))

def node4S494 : Prefix := ⟨[223,222,214,212,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P494 : check case4 (knownBool case4) 45 node4S494 = true :=
  acceptNode (p := [4,132,148,212,214,222,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfded6d4948404,34,7,16⟩) (by decide +kernel) rfl)

def node4S495 : Prefix := ⟨[218,222,214,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P495 : check case4 (knownBool case4) 45 node4S495 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S496 : Prefix := ⟨[254,222,214,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P496 : check case4 (knownBool case4) 45 node4S496 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffeded6d4948404,34,7,17⟩) (by decide +kernel) rfl)

def node4S497 : Prefix := ⟨[222,214,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P497 : check case4 (knownBool case4) 46 node4S497 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P494 (.cons node4P495 (.cons node4P496 (.nil))))

def node4S498 : Prefix := ⟨[222,214,212,148,132,4],[239,235,171,139,11],254⟩
theorem node4P498 : check case4 (knownBool case4) 47 node4S498 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P474 (.cons node4P486 (.cons node4P493 (.cons node4P497 (.nil)))))

def node4S499 : Prefix := ⟨[254,246,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P499 : check case4 (knownBool case4) 45 node4S499 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefef6d6d4948404,34,7,18⟩) (by decide +kernel) rfl)

def node4S500 : Prefix := ⟨[230,246,214,212,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P500 : check case4 (knownBool case4) 45 node4S500 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeee6f6d6d4948404,34,7,19⟩) (by decide +kernel) rfl)

def node4S501 : Prefix := ⟨[246,214,212,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P501 : check case4 (knownBool case4) 46 node4S501 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P499 (.cons node4P500 (.nil)))

def node4S502 : Prefix := ⟨[252,254,246,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P502 : check case4 (knownBool case4) 43 node4S502 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfef6d6d4948404,34,0,2⟩) (by decide +kernel) rfl)

def node4S503 : Prefix := ⟨[254,246,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P503 : check case4 (knownBool case4) 44 node4S503 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P502 (.nil))

def node4S504 : Prefix := ⟨[254,246,214,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P504 : check case4 (knownBool case4) 45 node4S504 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P503 (.nil))

def node4S505 : Prefix := ⟨[230,246,214,212,148,132,4],[236,237,239,235,171,139,11],247⟩
theorem node4P505 : check case4 (knownBool case4) 44 node4S505 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S506 : Prefix := ⟨[230,246,214,212,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P506 : check case4 (knownBool case4) 45 node4S506 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P505 (.nil))

def node4S507 : Prefix := ⟨[246,214,212,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P507 : check case4 (knownBool case4) 46 node4S507 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P504 (.cons node4P506 (.nil)))

def node4S508 : Prefix := ⟨[254,246,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P508 : check case4 (knownBool case4) 45 node4S508 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S509 : Prefix := ⟨[230,246,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P509 : check case4 (knownBool case4) 45 node4S509 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6d6d4948404,34,7,20⟩) (by decide +kernel) rfl)

def node4S510 : Prefix := ⟨[246,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P510 : check case4 (knownBool case4) 46 node4S510 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P508 (.cons node4P509 (.nil)))

def node4S511 : Prefix := ⟨[254,246,214,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P511 : check case4 (knownBool case4) 45 node4S511 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffef6d6d4948404,34,7,21⟩) (by decide +kernel) rfl)

def node4S512 : Prefix := ⟨[230,246,214,212,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P512 : check case4 (knownBool case4) 45 node4S512 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S513 : Prefix := ⟨[246,214,212,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P513 : check case4 (knownBool case4) 46 node4S513 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P511 (.cons node4P512 (.nil)))

def node4S514 : Prefix := ⟨[246,214,212,148,132,4],[239,235,171,139,11],246⟩
theorem node4P514 : check case4 (knownBool case4) 47 node4S514 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P501 (.cons node4P507 (.cons node4P510 (.cons node4P513 (.nil)))))

def node4S515 : Prefix := ⟨[214,212,148,132,4],[239,235,171,139,11],246⟩
theorem node4P515 : check case4 (knownBool case4) 48 node4S515 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P441 (.cons node4P464 (.cons node4P498 (.cons node4P514 (.nil)))))

def node4S516 : Prefix := ⟨[214,212,148,132,4],[235,171,139,11],242⟩
theorem node4P516 : check case4 (knownBool case4) 49 node4S516 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P423 (.cons node4P515 (.nil)))

def node4S517 : Prefix := ⟨[223,221,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P517 : check case4 (knownBool case4) 45 node4S517 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S518 : Prefix := ⟨[221,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P518 : check case4 (knownBool case4) 46 node4S518 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P517 (.nil))

def node4S519 : Prefix := ⟨[215,223,221,220,212,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P519 : check case4 (knownBool case4) 42 node4S519 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S520 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P520 : check case4 (knownBool case4) 43 node4S520 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P519 (.nil))

def node4S521 : Prefix := ⟨[223,221,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P521 : check case4 (knownBool case4) 44 node4S521 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P520 (.nil))

def node4S522 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P522 : check case4 (knownBool case4) 43 node4S522 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S523 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P523 : check case4 (knownBool case4) 43 node4S523 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeffdfdddcd4948404,34,9,1⟩) (by decide +kernel) rfl)

def node4S524 : Prefix := ⟨[223,221,220,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P524 : check case4 (knownBool case4) 44 node4S524 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P522 (.cons node4P523 (.nil)))

def node4S525 : Prefix := ⟨[223,221,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P525 : check case4 (knownBool case4) 45 node4S525 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P521 (.cons node4P524 (.nil)))

def node4S526 : Prefix := ⟨[221,220,212,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P526 : check case4 (knownBool case4) 46 node4S526 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P525 (.nil))

def node4S527 : Prefix := ⟨[215,223,221,220,212,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P527 : check case4 (knownBool case4) 42 node4S527 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S528 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P528 : check case4 (knownBool case4) 43 node4S528 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P527 (.nil))

def node4S529 : Prefix := ⟨[223,221,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P529 : check case4 (knownBool case4) 44 node4S529 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P528 (.nil))

def node4S530 : Prefix := ⟨[223,221,220,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P530 : check case4 (knownBool case4) 45 node4S530 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P529 (.nil))

def node4S531 : Prefix := ⟨[221,220,212,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P531 : check case4 (knownBool case4) 46 node4S531 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P530 (.nil))

def node4S532 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P532 : check case4 (knownBool case4) 43 node4S532 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S533 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P533 : check case4 (knownBool case4) 43 node4S533 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeffdfdddcd4948404,34,9,2⟩) (by decide +kernel) rfl)

def node4S534 : Prefix := ⟨[223,221,220,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P534 : check case4 (knownBool case4) 44 node4S534 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P532 (.cons node4P533 (.nil)))

def node4S535 : Prefix := ⟨[215,223,221,220,212,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P535 : check case4 (knownBool case4) 43 node4S535 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S536 : Prefix := ⟨[223,221,220,212,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P536 : check case4 (knownBool case4) 44 node4S536 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P535 (.nil))

def node4S537 : Prefix := ⟨[223,221,220,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P537 : check case4 (knownBool case4) 45 node4S537 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P534 (.cons node4P536 (.nil)))

def node4S538 : Prefix := ⟨[221,220,212,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P538 : check case4 (knownBool case4) 46 node4S538 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P537 (.nil))

def node4S539 : Prefix := ⟨[221,220,212,148,132,4],[234,235,171,139,11],249⟩
theorem node4P539 : check case4 (knownBool case4) 47 node4S539 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P518 (.cons node4P526 (.cons node4P531 (.cons node4P538 (.nil)))))

def node4S540 : Prefix := ⟨[223,222,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P540 : check case4 (knownBool case4) 45 node4S540 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S541 : Prefix := ⟨[218,222,220,212,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P541 : check case4 (knownBool case4) 45 node4S541 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S542 : Prefix := ⟨[246,254,222,220,212,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P542 : check case4 (knownBool case4) 42 node4S542 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S543 : Prefix := ⟨[246,254,222,220,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P543 : check case4 (knownBool case4) 43 node4S543 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P542 (.nil))

def node4S544 : Prefix := ⟨[254,222,220,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P544 : check case4 (knownBool case4) 44 node4S544 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P543 (.nil))

def node4S545 : Prefix := ⟨[254,222,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P545 : check case4 (knownBool case4) 45 node4S545 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P544 (.nil))

def node4S546 : Prefix := ⟨[222,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P546 : check case4 (knownBool case4) 46 node4S546 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P540 (.cons node4P541 (.cons node4P545 (.nil))))

def node4S547 : Prefix := ⟨[215,223,222,220,212,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P547 : check case4 (knownBool case4) 42 node4S547 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S548 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P548 : check case4 (knownBool case4) 43 node4S548 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P547 (.nil))

def node4S549 : Prefix := ⟨[223,222,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P549 : check case4 (knownBool case4) 44 node4S549 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P548 (.nil))

def node4S550 : Prefix := ⟨[223,222,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P550 : check case4 (knownBool case4) 45 node4S550 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P549 (.nil))

def node4S551 : Prefix := ⟨[210,218,222,220,212,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P551 : check case4 (knownBool case4) 42 node4S551 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S552 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P552 : check case4 (knownBool case4) 43 node4S552 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P551 (.nil))

def node4S553 : Prefix := ⟨[218,222,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P553 : check case4 (knownBool case4) 44 node4S553 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P552 (.nil))

def node4S554 : Prefix := ⟨[218,222,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P554 : check case4 (knownBool case4) 45 node4S554 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P553 (.nil))

def node4S555 : Prefix := ⟨[254,222,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P555 : check case4 (knownBool case4) 45 node4S555 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefededcd4948404,34,10,8⟩) (by decide +kernel) rfl)

def node4S556 : Prefix := ⟨[222,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P556 : check case4 (knownBool case4) 46 node4S556 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P550 (.cons node4P554 (.cons node4P555 (.nil))))

def node4S557 : Prefix := ⟨[215,223,222,220,212,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P557 : check case4 (knownBool case4) 42 node4S557 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S558 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P558 : check case4 (knownBool case4) 43 node4S558 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P557 (.nil))

def node4S559 : Prefix := ⟨[223,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P559 : check case4 (knownBool case4) 44 node4S559 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P558 (.nil))

def node4S560 : Prefix := ⟨[223,222,220,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P560 : check case4 (knownBool case4) 45 node4S560 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P559 (.nil))

def node4S561 : Prefix := ⟨[210,218,222,220,212,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P561 : check case4 (knownBool case4) 42 node4S561 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S562 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P562 : check case4 (knownBool case4) 43 node4S562 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P561 (.nil))

def node4S563 : Prefix := ⟨[218,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P563 : check case4 (knownBool case4) 44 node4S563 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P562 (.nil))

def node4S564 : Prefix := ⟨[218,222,220,212,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P564 : check case4 (knownBool case4) 45 node4S564 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P563 (.nil))

def node4S565 : Prefix := ⟨[246,254,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P565 : check case4 (knownBool case4) 43 node4S565 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fededcd4948404,35,0,0⟩) (by decide +kernel) rfl)

def node4S566 : Prefix := ⟨[254,222,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P566 : check case4 (knownBool case4) 44 node4S566 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P565 (.nil))

def node4S567 : Prefix := ⟨[254,222,220,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P567 : check case4 (knownBool case4) 45 node4S567 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P566 (.nil))

def node4S568 : Prefix := ⟨[222,220,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P568 : check case4 (knownBool case4) 46 node4S568 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P560 (.cons node4P564 (.cons node4P567 (.nil))))

def node4S569 : Prefix := ⟨[223,222,220,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P569 : check case4 (knownBool case4) 45 node4S569 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S570 : Prefix := ⟨[218,222,220,212,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P570 : check case4 (knownBool case4) 45 node4S570 = true :=
  acceptNode (p := [4,132,148,212,220,222,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadadedcd4948404,34,10,9⟩) (by decide +kernel) rfl)

def node4S571 : Prefix := ⟨[254,222,220,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P571 : check case4 (knownBool case4) 45 node4S571 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafededcd4948404,34,10,10⟩) (by decide +kernel) rfl)

def node4S572 : Prefix := ⟨[222,220,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P572 : check case4 (knownBool case4) 46 node4S572 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P569 (.cons node4P570 (.cons node4P571 (.nil))))

def node4S573 : Prefix := ⟨[222,220,212,148,132,4],[234,235,171,139,11],251⟩
theorem node4P573 : check case4 (knownBool case4) 47 node4S573 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P546 (.cons node4P556 (.cons node4P568 (.cons node4P572 (.nil)))))

def node4S574 : Prefix := ⟨[218,216,220,212,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P574 : check case4 (knownBool case4) 45 node4S574 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S575 : Prefix := ⟨[216,220,212,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P575 : check case4 (knownBool case4) 46 node4S575 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P574 (.nil))

def node4S576 : Prefix := ⟨[210,218,216,220,212,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P576 : check case4 (knownBool case4) 42 node4S576 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S577 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P577 : check case4 (knownBool case4) 43 node4S577 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P576 (.nil))

def node4S578 : Prefix := ⟨[218,216,220,212,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P578 : check case4 (knownBool case4) 44 node4S578 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P577 (.nil))

def node4S579 : Prefix := ⟨[210,218,216,220,212,148,132,4],[255,254,238,234,235,171,139,11],255⟩
theorem node4P579 : check case4 (knownBool case4) 42 node4S579 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S580 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P580 : check case4 (knownBool case4) 43 node4S580 = true :=
  branchNode (fuel := 42) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P579 (.nil))

def node4S581 : Prefix := ⟨[218,216,220,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P581 : check case4 (knownBool case4) 44 node4S581 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P580 (.nil))

def node4S582 : Prefix := ⟨[218,216,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P582 : check case4 (knownBool case4) 45 node4S582 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P578 (.cons node4P581 (.nil)))

def node4S583 : Prefix := ⟨[216,220,212,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P583 : check case4 (knownBool case4) 46 node4S583 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P582 (.nil))

def node4S584 : Prefix := ⟨[210,218,216,220,212,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P584 : check case4 (knownBool case4) 42 node4S584 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S585 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P585 : check case4 (knownBool case4) 43 node4S585 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P584 (.nil))

def node4S586 : Prefix := ⟨[218,216,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P586 : check case4 (knownBool case4) 44 node4S586 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P585 (.nil))

def node4S587 : Prefix := ⟨[218,216,220,212,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P587 : check case4 (knownBool case4) 45 node4S587 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P586 (.nil))

def node4S588 : Prefix := ⟨[216,220,212,148,132,4],[226,234,235,171,139,11],253⟩
theorem node4P588 : check case4 (knownBool case4) 46 node4S588 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P587 (.nil))

def node4S589 : Prefix := ⟨[218,216,220,212,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P589 : check case4 (knownBool case4) 45 node4S589 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadad8dcd4948404,34,10,11⟩) (by decide +kernel) rfl)

def node4S590 : Prefix := ⟨[216,220,212,148,132,4],[250,234,235,171,139,11],253⟩
theorem node4P590 : check case4 (knownBool case4) 46 node4S590 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P589 (.nil))

def node4S591 : Prefix := ⟨[216,220,212,148,132,4],[234,235,171,139,11],253⟩
theorem node4P591 : check case4 (knownBool case4) 47 node4S591 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P575 (.cons node4P583 (.cons node4P588 (.cons node4P590 (.nil)))))

def node4S592 : Prefix := ⟨[254,252,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P592 : check case4 (knownBool case4) 45 node4S592 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S593 : Prefix := ⟨[236,252,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P593 : check case4 (knownBool case4) 45 node4S593 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcdcd4948404,35,1,0⟩) (by decide +kernel) rfl)

def node4S594 : Prefix := ⟨[252,220,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P594 : check case4 (knownBool case4) 46 node4S594 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P592 (.cons node4P593 (.nil)))

def node4S595 : Prefix := ⟨[254,252,220,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P595 : check case4 (knownBool case4) 45 node4S595 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefefcdcd4948404,34,10,12⟩) (by decide +kernel) rfl)

def node4S596 : Prefix := ⟨[236,252,220,212,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P596 : check case4 (knownBool case4) 45 node4S596 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeeecfcdcd4948404,35,1,1⟩) (by decide +kernel) rfl)

def node4S597 : Prefix := ⟨[252,220,212,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P597 : check case4 (knownBool case4) 46 node4S597 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P595 (.cons node4P596 (.nil)))

def node4S598 : Prefix := ⟨[246,254,252,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P598 : check case4 (knownBool case4) 43 node4S598 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fefcdcd4948404,34,3,2⟩) (by decide +kernel) rfl)

def node4S599 : Prefix := ⟨[254,252,220,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P599 : check case4 (knownBool case4) 44 node4S599 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P598 (.nil))

def node4S600 : Prefix := ⟨[254,252,220,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P600 : check case4 (knownBool case4) 45 node4S600 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P599 (.nil))

def node4S601 : Prefix := ⟨[236,252,220,212,148,132,4],[230,226,234,235,171,139,11],253⟩
theorem node4P601 : check case4 (knownBool case4) 44 node4S601 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S602 : Prefix := ⟨[236,252,220,212,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P602 : check case4 (knownBool case4) 45 node4S602 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P601 (.nil))

def node4S603 : Prefix := ⟨[252,220,212,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P603 : check case4 (knownBool case4) 46 node4S603 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P600 (.cons node4P602 (.nil)))

def node4S604 : Prefix := ⟨[254,252,220,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P604 : check case4 (knownBool case4) 45 node4S604 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafefcdcd4948404,34,10,13⟩) (by decide +kernel) rfl)

def node4S605 : Prefix := ⟨[236,252,220,212,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P605 : check case4 (knownBool case4) 45 node4S605 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S606 : Prefix := ⟨[252,220,212,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P606 : check case4 (knownBool case4) 46 node4S606 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P604 (.cons node4P605 (.nil)))

def node4S607 : Prefix := ⟨[252,220,212,148,132,4],[234,235,171,139,11],249⟩
theorem node4P607 : check case4 (knownBool case4) 47 node4S607 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P594 (.cons node4P597 (.cons node4P603 (.cons node4P606 (.nil)))))

def node4S608 : Prefix := ⟨[220,212,148,132,4],[234,235,171,139,11],249⟩
theorem node4P608 : check case4 (knownBool case4) 48 node4S608 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P539 (.cons node4P573 (.cons node4P591 (.cons node4P607 (.nil)))))

def node4S609 : Prefix := ⟨[215,223,221,220,212,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P609 : check case4 (knownBool case4) 42 node4S609 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S610 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P610 : check case4 (knownBool case4) 43 node4S610 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P609 (.nil))

def node4S611 : Prefix := ⟨[223,221,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P611 : check case4 (knownBool case4) 44 node4S611 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P610 (.nil))

def node4S612 : Prefix := ⟨[215,223,221,220,212,148,132,4],[250,254,238,239,235,171,139,11],255⟩
theorem node4P612 : check case4 (knownBool case4) 42 node4S612 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S613 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P613 : check case4 (knownBool case4) 43 node4S613 = true :=
  branchNode (fuel := 42) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P612 (.nil))

def node4S614 : Prefix := ⟨[223,221,220,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P614 : check case4 (knownBool case4) 44 node4S614 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P613 (.nil))

def node4S615 : Prefix := ⟨[223,221,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P615 : check case4 (knownBool case4) 45 node4S615 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P611 (.cons node4P614 (.nil)))

def node4S616 : Prefix := ⟨[221,220,212,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P616 : check case4 (knownBool case4) 46 node4S616 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P615 (.nil))

def node4S617 : Prefix := ⟨[223,221,220,212,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P617 : check case4 (knownBool case4) 45 node4S617 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S618 : Prefix := ⟨[221,220,212,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P618 : check case4 (knownBool case4) 46 node4S618 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P617 (.nil))

def node4S619 : Prefix := ⟨[215,223,221,220,212,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P619 : check case4 (knownBool case4) 42 node4S619 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

end CoreTileLean.Enumeration

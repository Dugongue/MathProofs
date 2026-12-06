import TileLocal4_05

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S620 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P620 : check case4 (knownBool case4) 43 node4S620 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P619 (.nil))

def node4S621 : Prefix := ⟨[223,221,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P621 : check case4 (knownBool case4) 44 node4S621 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P620 (.nil))

def node4S622 : Prefix := ⟨[223,221,220,212,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P622 : check case4 (knownBool case4) 45 node4S622 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P621 (.nil))

def node4S623 : Prefix := ⟨[221,220,212,148,132,4],[231,239,235,171,139,11],253⟩
theorem node4P623 : check case4 (knownBool case4) 46 node4S623 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P622 (.nil))

def node4S624 : Prefix := ⟨[223,221,220,212,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P624 : check case4 (knownBool case4) 45 node4S624 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfdddcd4948404,34,10,14⟩) (by decide +kernel) rfl)

def node4S625 : Prefix := ⟨[221,220,212,148,132,4],[255,239,235,171,139,11],253⟩
theorem node4P625 : check case4 (knownBool case4) 46 node4S625 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P624 (.nil))

def node4S626 : Prefix := ⟨[221,220,212,148,132,4],[239,235,171,139,11],253⟩
theorem node4P626 : check case4 (knownBool case4) 47 node4S626 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P616 (.cons node4P618 (.cons node4P623 (.cons node4P625 (.nil)))))

def node4S627 : Prefix := ⟨[215,223,222,220,212,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P627 : check case4 (knownBool case4) 42 node4S627 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S628 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P628 : check case4 (knownBool case4) 43 node4S628 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P627 (.nil))

def node4S629 : Prefix := ⟨[223,222,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P629 : check case4 (knownBool case4) 44 node4S629 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P628 (.nil))

def node4S630 : Prefix := ⟨[223,222,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P630 : check case4 (knownBool case4) 45 node4S630 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P629 (.nil))

def node4S631 : Prefix := ⟨[210,218,222,220,212,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P631 : check case4 (knownBool case4) 42 node4S631 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S632 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P632 : check case4 (knownBool case4) 43 node4S632 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P631 (.nil))

def node4S633 : Prefix := ⟨[218,222,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P633 : check case4 (knownBool case4) 44 node4S633 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P632 (.nil))

def node4S634 : Prefix := ⟨[218,222,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P634 : check case4 (knownBool case4) 45 node4S634 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P633 (.nil))

def node4S635 : Prefix := ⟨[254,222,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P635 : check case4 (knownBool case4) 45 node4S635 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefededcd4948404,34,10,15⟩) (by decide +kernel) rfl)

def node4S636 : Prefix := ⟨[222,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P636 : check case4 (knownBool case4) 46 node4S636 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P630 (.cons node4P634 (.cons node4P635 (.nil))))

def node4S637 : Prefix := ⟨[223,222,220,212,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P637 : check case4 (knownBool case4) 45 node4S637 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S638 : Prefix := ⟨[218,222,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P638 : check case4 (knownBool case4) 45 node4S638 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S639 : Prefix := ⟨[246,254,222,220,212,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P639 : check case4 (knownBool case4) 42 node4S639 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S640 : Prefix := ⟨[246,254,222,220,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P640 : check case4 (knownBool case4) 43 node4S640 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P639 (.nil))

def node4S641 : Prefix := ⟨[254,222,220,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P641 : check case4 (knownBool case4) 44 node4S641 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P640 (.nil))

def node4S642 : Prefix := ⟨[254,222,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P642 : check case4 (knownBool case4) 45 node4S642 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P641 (.nil))

def node4S643 : Prefix := ⟨[222,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P643 : check case4 (knownBool case4) 46 node4S643 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P637 (.cons node4P638 (.cons node4P642 (.nil))))

def node4S644 : Prefix := ⟨[215,223,222,220,212,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P644 : check case4 (knownBool case4) 42 node4S644 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S645 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P645 : check case4 (knownBool case4) 43 node4S645 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P644 (.nil))

def node4S646 : Prefix := ⟨[223,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P646 : check case4 (knownBool case4) 44 node4S646 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P645 (.nil))

def node4S647 : Prefix := ⟨[223,222,220,212,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P647 : check case4 (knownBool case4) 45 node4S647 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P646 (.nil))

def node4S648 : Prefix := ⟨[210,218,222,220,212,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P648 : check case4 (knownBool case4) 42 node4S648 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S649 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P649 : check case4 (knownBool case4) 43 node4S649 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P648 (.nil))

def node4S650 : Prefix := ⟨[218,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P650 : check case4 (knownBool case4) 44 node4S650 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P649 (.nil))

def node4S651 : Prefix := ⟨[218,222,220,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P651 : check case4 (knownBool case4) 45 node4S651 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P650 (.nil))

def node4S652 : Prefix := ⟨[246,254,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P652 : check case4 (knownBool case4) 43 node4S652 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fededcd4948404,35,2,0⟩) (by decide +kernel) rfl)

def node4S653 : Prefix := ⟨[254,222,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P653 : check case4 (knownBool case4) 44 node4S653 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P652 (.nil))

def node4S654 : Prefix := ⟨[254,222,220,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P654 : check case4 (knownBool case4) 45 node4S654 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P653 (.nil))

def node4S655 : Prefix := ⟨[222,220,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P655 : check case4 (knownBool case4) 46 node4S655 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P647 (.cons node4P651 (.cons node4P654 (.nil))))

def node4S656 : Prefix := ⟨[223,222,220,212,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P656 : check case4 (knownBool case4) 45 node4S656 = true :=
  acceptNode (p := [4,132,148,212,220,222,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfdedcd4948404,34,10,16⟩) (by decide +kernel) rfl)

def node4S657 : Prefix := ⟨[218,222,220,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P657 : check case4 (knownBool case4) 45 node4S657 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S658 : Prefix := ⟨[254,222,220,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P658 : check case4 (knownBool case4) 45 node4S658 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffededcd4948404,34,10,17⟩) (by decide +kernel) rfl)

def node4S659 : Prefix := ⟨[222,220,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P659 : check case4 (knownBool case4) 46 node4S659 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P656 (.cons node4P657 (.cons node4P658 (.nil))))

def node4S660 : Prefix := ⟨[222,220,212,148,132,4],[239,235,171,139,11],254⟩
theorem node4P660 : check case4 (knownBool case4) 47 node4S660 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P636 (.cons node4P643 (.cons node4P655 (.cons node4P659 (.nil)))))

def node4S661 : Prefix := ⟨[210,218,216,220,212,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P661 : check case4 (knownBool case4) 42 node4S661 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S662 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P662 : check case4 (knownBool case4) 43 node4S662 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P661 (.nil))

def node4S663 : Prefix := ⟨[218,216,220,212,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P663 : check case4 (knownBool case4) 44 node4S663 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P662 (.nil))

def node4S664 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P664 : check case4 (knownBool case4) 43 node4S664 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S665 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P665 : check case4 (knownBool case4) 43 node4S665 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefadad8dcd4948404,34,11,1⟩) (by decide +kernel) rfl)

def node4S666 : Prefix := ⟨[218,216,220,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P666 : check case4 (knownBool case4) 44 node4S666 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P664 (.cons node4P665 (.nil)))

def node4S667 : Prefix := ⟨[218,216,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P667 : check case4 (knownBool case4) 45 node4S667 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P663 (.cons node4P666 (.nil)))

def node4S668 : Prefix := ⟨[216,220,212,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P668 : check case4 (knownBool case4) 46 node4S668 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P667 (.nil))

def node4S669 : Prefix := ⟨[218,216,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P669 : check case4 (knownBool case4) 45 node4S669 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S670 : Prefix := ⟨[216,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P670 : check case4 (knownBool case4) 46 node4S670 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P669 (.nil))

def node4S671 : Prefix := ⟨[210,218,216,220,212,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P671 : check case4 (knownBool case4) 42 node4S671 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S672 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P672 : check case4 (knownBool case4) 43 node4S672 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P671 (.nil))

def node4S673 : Prefix := ⟨[218,216,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P673 : check case4 (knownBool case4) 44 node4S673 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P672 (.nil))

def node4S674 : Prefix := ⟨[218,216,220,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P674 : check case4 (knownBool case4) 45 node4S674 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P673 (.nil))

def node4S675 : Prefix := ⟨[216,220,212,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P675 : check case4 (knownBool case4) 46 node4S675 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P674 (.nil))

def node4S676 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P676 : check case4 (knownBool case4) 43 node4S676 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S677 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P677 : check case4 (knownBool case4) 43 node4S677 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefadad8dcd4948404,34,11,2⟩) (by decide +kernel) rfl)

def node4S678 : Prefix := ⟨[218,216,220,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P678 : check case4 (knownBool case4) 44 node4S678 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P676 (.cons node4P677 (.nil)))

def node4S679 : Prefix := ⟨[210,218,216,220,212,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P679 : check case4 (knownBool case4) 43 node4S679 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S680 : Prefix := ⟨[218,216,220,212,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P680 : check case4 (knownBool case4) 44 node4S680 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P679 (.nil))

def node4S681 : Prefix := ⟨[218,216,220,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P681 : check case4 (knownBool case4) 45 node4S681 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P678 (.cons node4P680 (.nil)))

def node4S682 : Prefix := ⟨[216,220,212,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P682 : check case4 (knownBool case4) 46 node4S682 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P681 (.nil))

def node4S683 : Prefix := ⟨[216,220,212,148,132,4],[239,235,171,139,11],252⟩
theorem node4P683 : check case4 (knownBool case4) 47 node4S683 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P668 (.cons node4P670 (.cons node4P675 (.cons node4P682 (.nil)))))

def node4S684 : Prefix := ⟨[254,252,220,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P684 : check case4 (knownBool case4) 45 node4S684 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefcdcd4948404,34,10,18⟩) (by decide +kernel) rfl)

def node4S685 : Prefix := ⟨[236,252,220,212,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P685 : check case4 (knownBool case4) 45 node4S685 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeeecfcdcd4948404,35,1,2⟩) (by decide +kernel) rfl)

def node4S686 : Prefix := ⟨[252,220,212,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P686 : check case4 (knownBool case4) 46 node4S686 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P684 (.cons node4P685 (.nil)))

def node4S687 : Prefix := ⟨[254,252,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P687 : check case4 (knownBool case4) 45 node4S687 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S688 : Prefix := ⟨[236,252,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P688 : check case4 (knownBool case4) 45 node4S688 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcdcd4948404,35,1,3⟩) (by decide +kernel) rfl)

def node4S689 : Prefix := ⟨[252,220,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P689 : check case4 (knownBool case4) 46 node4S689 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P687 (.cons node4P688 (.nil)))

def node4S690 : Prefix := ⟨[246,254,252,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P690 : check case4 (knownBool case4) 43 node4S690 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fefcdcd4948404,34,4,2⟩) (by decide +kernel) rfl)

def node4S691 : Prefix := ⟨[254,252,220,212,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P691 : check case4 (knownBool case4) 44 node4S691 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P690 (.nil))

def node4S692 : Prefix := ⟨[254,252,220,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P692 : check case4 (knownBool case4) 45 node4S692 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P691 (.nil))

def node4S693 : Prefix := ⟨[236,252,220,212,148,132,4],[230,231,239,235,171,139,11],253⟩
theorem node4P693 : check case4 (knownBool case4) 44 node4S693 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S694 : Prefix := ⟨[236,252,220,212,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P694 : check case4 (knownBool case4) 45 node4S694 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P693 (.nil))

def node4S695 : Prefix := ⟨[252,220,212,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P695 : check case4 (knownBool case4) 46 node4S695 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P692 (.cons node4P694 (.nil)))

def node4S696 : Prefix := ⟨[254,252,220,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P696 : check case4 (knownBool case4) 45 node4S696 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefcdcd4948404,34,10,19⟩) (by decide +kernel) rfl)

def node4S697 : Prefix := ⟨[236,252,220,212,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P697 : check case4 (knownBool case4) 45 node4S697 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S698 : Prefix := ⟨[252,220,212,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P698 : check case4 (knownBool case4) 46 node4S698 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P696 (.cons node4P697 (.nil)))

def node4S699 : Prefix := ⟨[252,220,212,148,132,4],[239,235,171,139,11],252⟩
theorem node4P699 : check case4 (knownBool case4) 47 node4S699 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P686 (.cons node4P689 (.cons node4P695 (.cons node4P698 (.nil)))))

def node4S700 : Prefix := ⟨[220,212,148,132,4],[239,235,171,139,11],252⟩
theorem node4P700 : check case4 (knownBool case4) 48 node4S700 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P626 (.cons node4P660 (.cons node4P683 (.cons node4P699 (.nil)))))

def node4S701 : Prefix := ⟨[220,212,148,132,4],[235,171,139,11],248⟩
theorem node4P701 : check case4 (knownBool case4) 49 node4S701 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P608 (.cons node4P700 (.nil)))

def node4S702 : Prefix := ⟨[212,148,132,4],[235,171,139,11],240⟩
theorem node4P702 : check case4 (knownBool case4) 50 node4S702 = true :=
  branchNode (fuel := 49) (xs := [214,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P516 (.cons node4P701 (.nil)))

def node4S703 : Prefix := ⟨[221,223,215,214,212,148,132,4],[238,254,250,186,170,171,139,11],255⟩
theorem node4P703 : check case4 (knownBool case4) 42 node4S703 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S704 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P704 : check case4 (knownBool case4) 43 node4S704 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P703 (.nil))

def node4S705 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P705 : check case4 (knownBool case4) 43 node4S705 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeffdfd7d6d4948404,34,5,3⟩) (by decide +kernel) rfl)

def node4S706 : Prefix := ⟨[223,215,214,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P706 : check case4 (knownBool case4) 44 node4S706 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P704 (.cons node4P705 (.nil)))

def node4S707 : Prefix := ⟨[221,223,215,214,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P707 : check case4 (knownBool case4) 43 node4S707 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S708 : Prefix := ⟨[255,223,215,214,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P708 : check case4 (knownBool case4) 43 node4S708 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S709 : Prefix := ⟨[223,215,214,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P709 : check case4 (knownBool case4) 44 node4S709 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P707 (.cons node4P708 (.nil)))

def node4S710 : Prefix := ⟨[223,215,214,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P710 : check case4 (knownBool case4) 45 node4S710 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P706 (.cons node4P709 (.nil)))

def node4S711 : Prefix := ⟨[215,214,212,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P711 : check case4 (knownBool case4) 46 node4S711 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P710 (.nil))

def node4S712 : Prefix := ⟨[215,214,212,148,132,4],[186,170,171,139,11],243⟩
theorem node4P712 : check case4 (knownBool case4) 47 node4S712 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P711 (.nil))

def node4S713 : Prefix := ⟨[218,210,214,212,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P713 : check case4 (knownBool case4) 45 node4S713 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadad2d6d4948404,34,6,2⟩) (by decide +kernel) rfl)

def node4S714 : Prefix := ⟨[210,214,212,148,132,4],[250,186,170,171,139,11],247⟩
theorem node4P714 : check case4 (knownBool case4) 46 node4S714 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P713 (.nil))

def node4S715 : Prefix := ⟨[210,214,212,148,132,4],[186,170,171,139,11],247⟩
theorem node4P715 : check case4 (knownBool case4) 47 node4S715 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P714 (.nil))

def node4S716 : Prefix := ⟨[223,222,214,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P716 : check case4 (knownBool case4) 45 node4S716 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S717 : Prefix := ⟨[218,222,214,212,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P717 : check case4 (knownBool case4) 45 node4S717 = true :=
  acceptNode (p := [4,132,148,212,214,222,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadaded6d4948404,34,7,22⟩) (by decide +kernel) rfl)

def node4S718 : Prefix := ⟨[254,222,214,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P718 : check case4 (knownBool case4) 45 node4S718 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeded6d4948404,34,7,23⟩) (by decide +kernel) rfl)

def node4S719 : Prefix := ⟨[222,214,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P719 : check case4 (knownBool case4) 46 node4S719 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P716 (.cons node4P717 (.cons node4P718 (.nil))))

def node4S720 : Prefix := ⟨[222,214,212,148,132,4],[186,170,171,139,11],251⟩
theorem node4P720 : check case4 (knownBool case4) 47 node4S720 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P719 (.nil))

def node4S721 : Prefix := ⟨[254,246,214,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P721 : check case4 (knownBool case4) 45 node4S721 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafef6d6d4948404,34,7,24⟩) (by decide +kernel) rfl)

def node4S722 : Prefix := ⟨[230,246,214,212,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P722 : check case4 (knownBool case4) 45 node4S722 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S723 : Prefix := ⟨[246,214,212,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P723 : check case4 (knownBool case4) 46 node4S723 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P721 (.cons node4P722 (.nil)))

def node4S724 : Prefix := ⟨[246,214,212,148,132,4],[186,170,171,139,11],243⟩
theorem node4P724 : check case4 (knownBool case4) 47 node4S724 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P723 (.nil))

def node4S725 : Prefix := ⟨[214,212,148,132,4],[186,170,171,139,11],243⟩
theorem node4P725 : check case4 (knownBool case4) 48 node4S725 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P712 (.cons node4P715 (.cons node4P720 (.cons node4P724 (.nil)))))

def node4S726 : Prefix := ⟨[221,223,215,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P726 : check case4 (knownBool case4) 42 node4S726 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S727 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P727 : check case4 (knownBool case4) 43 node4S727 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P726 (.nil))

def node4S728 : Prefix := ⟨[255,223,215,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P728 : check case4 (knownBool case4) 42 node4S728 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S729 : Prefix := ⟨[255,223,215,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P729 : check case4 (knownBool case4) 43 node4S729 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P728 (.nil))

def node4S730 : Prefix := ⟨[223,215,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P730 : check case4 (knownBool case4) 44 node4S730 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P727 (.cons node4P729 (.nil)))

def node4S731 : Prefix := ⟨[223,215,214,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P731 : check case4 (knownBool case4) 45 node4S731 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P730 (.nil))

def node4S732 : Prefix := ⟨[215,214,212,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P732 : check case4 (knownBool case4) 46 node4S732 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P731 (.nil))

def node4S733 : Prefix := ⟨[221,223,215,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P733 : check case4 (knownBool case4) 42 node4S733 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S734 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P734 : check case4 (knownBool case4) 43 node4S734 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P733 (.nil))

def node4S735 : Prefix := ⟨[255,223,215,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P735 : check case4 (knownBool case4) 42 node4S735 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S736 : Prefix := ⟨[255,223,215,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P736 : check case4 (knownBool case4) 43 node4S736 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P735 (.nil))

def node4S737 : Prefix := ⟨[223,215,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P737 : check case4 (knownBool case4) 44 node4S737 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P734 (.cons node4P736 (.nil)))

def node4S738 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P738 : check case4 (knownBool case4) 43 node4S738 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S739 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P739 : check case4 (knownBool case4) 43 node4S739 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeffdfd7d6d4948404,34,5,4⟩) (by decide +kernel) rfl)

def node4S740 : Prefix := ⟨[223,215,214,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P740 : check case4 (knownBool case4) 44 node4S740 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P738 (.cons node4P739 (.nil)))

def node4S741 : Prefix := ⟨[223,215,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P741 : check case4 (knownBool case4) 45 node4S741 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P737 (.cons node4P740 (.nil)))

def node4S742 : Prefix := ⟨[215,214,212,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P742 : check case4 (knownBool case4) 46 node4S742 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P741 (.nil))

def node4S743 : Prefix := ⟨[223,215,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P743 : check case4 (knownBool case4) 45 node4S743 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S744 : Prefix := ⟨[215,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P744 : check case4 (knownBool case4) 46 node4S744 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P743 (.nil))

def node4S745 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P745 : check case4 (knownBool case4) 43 node4S745 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S746 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P746 : check case4 (knownBool case4) 43 node4S746 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeffdfd7d6d4948404,34,5,5⟩) (by decide +kernel) rfl)

def node4S747 : Prefix := ⟨[223,215,214,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P747 : check case4 (knownBool case4) 44 node4S747 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P745 (.cons node4P746 (.nil)))

def node4S748 : Prefix := ⟨[221,223,215,214,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P748 : check case4 (knownBool case4) 43 node4S748 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S749 : Prefix := ⟨[255,223,215,214,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P749 : check case4 (knownBool case4) 43 node4S749 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S750 : Prefix := ⟨[223,215,214,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P750 : check case4 (knownBool case4) 44 node4S750 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P748 (.cons node4P749 (.nil)))

def node4S751 : Prefix := ⟨[223,215,214,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P751 : check case4 (knownBool case4) 45 node4S751 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P747 (.cons node4P750 (.nil)))

def node4S752 : Prefix := ⟨[215,214,212,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P752 : check case4 (knownBool case4) 46 node4S752 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P751 (.nil))

def node4S753 : Prefix := ⟨[215,214,212,148,132,4],[234,170,171,139,11],243⟩
theorem node4P753 : check case4 (knownBool case4) 47 node4S753 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P732 (.cons node4P742 (.cons node4P744 (.cons node4P752 (.nil)))))

def node4S754 : Prefix := ⟨[216,218,210,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P754 : check case4 (knownBool case4) 42 node4S754 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S755 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P755 : check case4 (knownBool case4) 43 node4S755 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P754 (.nil))

def node4S756 : Prefix := ⟨[218,210,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P756 : check case4 (knownBool case4) 44 node4S756 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P755 (.nil))

def node4S757 : Prefix := ⟨[218,210,214,212,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P757 : check case4 (knownBool case4) 45 node4S757 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P756 (.nil))

def node4S758 : Prefix := ⟨[210,214,212,148,132,4],[232,234,170,171,139,11],247⟩
theorem node4P758 : check case4 (knownBool case4) 46 node4S758 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P757 (.nil))

def node4S759 : Prefix := ⟨[216,218,210,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P759 : check case4 (knownBool case4) 42 node4S759 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S760 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P760 : check case4 (knownBool case4) 43 node4S760 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P759 (.nil))

def node4S761 : Prefix := ⟨[218,210,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P761 : check case4 (knownBool case4) 44 node4S761 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P760 (.nil))

def node4S762 : Prefix := ⟨[216,218,210,214,212,148,132,4],[255,254,238,234,170,171,139,11],255⟩
theorem node4P762 : check case4 (knownBool case4) 42 node4S762 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S763 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P763 : check case4 (knownBool case4) 43 node4S763 = true :=
  branchNode (fuel := 42) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P762 (.nil))

def node4S764 : Prefix := ⟨[218,210,214,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P764 : check case4 (knownBool case4) 44 node4S764 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P763 (.nil))

def node4S765 : Prefix := ⟨[218,210,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P765 : check case4 (knownBool case4) 45 node4S765 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P761 (.cons node4P764 (.nil)))

def node4S766 : Prefix := ⟨[210,214,212,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P766 : check case4 (knownBool case4) 46 node4S766 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P765 (.nil))

def node4S767 : Prefix := ⟨[218,210,214,212,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P767 : check case4 (knownBool case4) 45 node4S767 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S768 : Prefix := ⟨[210,214,212,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P768 : check case4 (knownBool case4) 46 node4S768 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P767 (.nil))

def node4S769 : Prefix := ⟨[218,210,214,212,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P769 : check case4 (knownBool case4) 45 node4S769 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadad2d6d4948404,34,6,3⟩) (by decide +kernel) rfl)

end CoreTileLean.Enumeration

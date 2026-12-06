import TileLocal4_06

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S770 : Prefix := ⟨[210,214,212,148,132,4],[250,234,170,171,139,11],247⟩
theorem node4P770 : check case4 (knownBool case4) 46 node4S770 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P769 (.nil))

def node4S771 : Prefix := ⟨[210,214,212,148,132,4],[234,170,171,139,11],247⟩
theorem node4P771 : check case4 (knownBool case4) 47 node4S771 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P758 (.cons node4P766 (.cons node4P768 (.cons node4P770 (.nil)))))

def node4S772 : Prefix := ⟨[221,223,222,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P772 : check case4 (knownBool case4) 42 node4S772 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S773 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P773 : check case4 (knownBool case4) 43 node4S773 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P772 (.nil))

def node4S774 : Prefix := ⟨[255,223,222,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P774 : check case4 (knownBool case4) 42 node4S774 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S775 : Prefix := ⟨[255,223,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P775 : check case4 (knownBool case4) 43 node4S775 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P774 (.nil))

def node4S776 : Prefix := ⟨[223,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P776 : check case4 (knownBool case4) 44 node4S776 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P773 (.cons node4P775 (.nil)))

def node4S777 : Prefix := ⟨[223,222,214,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P777 : check case4 (knownBool case4) 45 node4S777 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P776 (.nil))

def node4S778 : Prefix := ⟨[216,218,222,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P778 : check case4 (knownBool case4) 42 node4S778 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S779 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P779 : check case4 (knownBool case4) 43 node4S779 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P778 (.nil))

def node4S780 : Prefix := ⟨[218,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P780 : check case4 (knownBool case4) 44 node4S780 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P779 (.nil))

def node4S781 : Prefix := ⟨[218,222,214,212,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P781 : check case4 (knownBool case4) 45 node4S781 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P780 (.nil))

def node4S782 : Prefix := ⟨[255,254,222,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P782 : check case4 (knownBool case4) 42 node4S782 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S783 : Prefix := ⟨[255,254,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P783 : check case4 (knownBool case4) 43 node4S783 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P782 (.nil))

def node4S784 : Prefix := ⟨[252,254,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P784 : check case4 (knownBool case4) 43 node4S784 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfeded6d4948404,34,12,1⟩) (by decide +kernel) rfl)

def node4S785 : Prefix := ⟨[254,222,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P785 : check case4 (knownBool case4) 44 node4S785 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P783 (.cons node4P784 (.nil)))

def node4S786 : Prefix := ⟨[254,222,214,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P786 : check case4 (knownBool case4) 45 node4S786 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P785 (.nil))

def node4S787 : Prefix := ⟨[222,214,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P787 : check case4 (knownBool case4) 46 node4S787 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P777 (.cons node4P781 (.cons node4P786 (.nil))))

def node4S788 : Prefix := ⟨[221,223,222,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P788 : check case4 (knownBool case4) 42 node4S788 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S789 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P789 : check case4 (knownBool case4) 43 node4S789 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P788 (.nil))

def node4S790 : Prefix := ⟨[255,223,222,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P790 : check case4 (knownBool case4) 42 node4S790 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S791 : Prefix := ⟨[255,223,222,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P791 : check case4 (knownBool case4) 43 node4S791 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P790 (.nil))

def node4S792 : Prefix := ⟨[223,222,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P792 : check case4 (knownBool case4) 44 node4S792 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P789 (.cons node4P791 (.nil)))

def node4S793 : Prefix := ⟨[223,222,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P793 : check case4 (knownBool case4) 45 node4S793 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P792 (.nil))

def node4S794 : Prefix := ⟨[216,218,222,214,212,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P794 : check case4 (knownBool case4) 42 node4S794 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S795 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P795 : check case4 (knownBool case4) 43 node4S795 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P794 (.nil))

def node4S796 : Prefix := ⟨[218,222,214,212,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P796 : check case4 (knownBool case4) 44 node4S796 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P795 (.nil))

def node4S797 : Prefix := ⟨[218,222,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P797 : check case4 (knownBool case4) 45 node4S797 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P796 (.nil))

def node4S798 : Prefix := ⟨[254,222,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P798 : check case4 (knownBool case4) 45 node4S798 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeded6d4948404,34,7,25⟩) (by decide +kernel) rfl)

def node4S799 : Prefix := ⟨[222,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P799 : check case4 (knownBool case4) 46 node4S799 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P793 (.cons node4P797 (.cons node4P798 (.nil))))

def node4S800 : Prefix := ⟨[223,222,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P800 : check case4 (knownBool case4) 45 node4S800 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S801 : Prefix := ⟨[218,222,214,212,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P801 : check case4 (knownBool case4) 45 node4S801 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S802 : Prefix := ⟨[255,254,222,214,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P802 : check case4 (knownBool case4) 42 node4S802 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S803 : Prefix := ⟨[255,254,222,214,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P803 : check case4 (knownBool case4) 43 node4S803 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P802 (.nil))

def node4S804 : Prefix := ⟨[252,254,222,214,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P804 : check case4 (knownBool case4) 42 node4S804 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S805 : Prefix := ⟨[252,254,222,214,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P805 : check case4 (knownBool case4) 43 node4S805 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P804 (.nil))

def node4S806 : Prefix := ⟨[254,222,214,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P806 : check case4 (knownBool case4) 44 node4S806 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P803 (.cons node4P805 (.nil)))

def node4S807 : Prefix := ⟨[254,222,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P807 : check case4 (knownBool case4) 45 node4S807 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P806 (.nil))

def node4S808 : Prefix := ⟨[222,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P808 : check case4 (knownBool case4) 46 node4S808 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P800 (.cons node4P801 (.cons node4P807 (.nil))))

def node4S809 : Prefix := ⟨[223,222,214,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P809 : check case4 (knownBool case4) 45 node4S809 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S810 : Prefix := ⟨[218,222,214,212,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P810 : check case4 (knownBool case4) 45 node4S810 = true :=
  acceptNode (p := [4,132,148,212,214,222,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadaded6d4948404,34,7,26⟩) (by decide +kernel) rfl)

def node4S811 : Prefix := ⟨[254,222,214,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P811 : check case4 (knownBool case4) 45 node4S811 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeded6d4948404,34,7,27⟩) (by decide +kernel) rfl)

def node4S812 : Prefix := ⟨[222,214,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P812 : check case4 (knownBool case4) 46 node4S812 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P809 (.cons node4P810 (.cons node4P811 (.nil))))

def node4S813 : Prefix := ⟨[222,214,212,148,132,4],[234,170,171,139,11],251⟩
theorem node4P813 : check case4 (knownBool case4) 47 node4S813 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P787 (.cons node4P799 (.cons node4P808 (.cons node4P812 (.nil)))))

def node4S814 : Prefix := ⟨[223,255,254,246,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P814 : check case4 (knownBool case4) 41 node4S814 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S815 : Prefix := ⟨[255,254,246,214,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P815 : check case4 (knownBool case4) 42 node4S815 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P814 (.nil))

def node4S816 : Prefix := ⟨[255,254,246,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P816 : check case4 (knownBool case4) 43 node4S816 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P815 (.nil))

def node4S817 : Prefix := ⟨[252,254,246,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P817 : check case4 (knownBool case4) 43 node4S817 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfef6d6d4948404,33,11,3⟩) (by decide +kernel) rfl)

def node4S818 : Prefix := ⟨[254,246,214,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P818 : check case4 (knownBool case4) 44 node4S818 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P816 (.cons node4P817 (.nil)))

def node4S819 : Prefix := ⟨[254,246,214,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P819 : check case4 (knownBool case4) 45 node4S819 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P818 (.nil))

def node4S820 : Prefix := ⟨[230,246,214,212,148,132,4],[236,232,234,170,171,139,11],247⟩
theorem node4P820 : check case4 (knownBool case4) 44 node4S820 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S821 : Prefix := ⟨[230,246,214,212,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P821 : check case4 (knownBool case4) 45 node4S821 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P820 (.nil))

def node4S822 : Prefix := ⟨[246,214,212,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P822 : check case4 (knownBool case4) 46 node4S822 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P819 (.cons node4P821 (.nil)))

def node4S823 : Prefix := ⟨[254,246,214,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P823 : check case4 (knownBool case4) 45 node4S823 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefef6d6d4948404,34,7,28⟩) (by decide +kernel) rfl)

def node4S824 : Prefix := ⟨[230,246,214,212,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P824 : check case4 (knownBool case4) 45 node4S824 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeee6f6d6d4948404,34,7,29⟩) (by decide +kernel) rfl)

def node4S825 : Prefix := ⟨[246,214,212,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P825 : check case4 (knownBool case4) 46 node4S825 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P823 (.cons node4P824 (.nil)))

def node4S826 : Prefix := ⟨[254,246,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P826 : check case4 (knownBool case4) 45 node4S826 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S827 : Prefix := ⟨[230,246,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P827 : check case4 (knownBool case4) 45 node4S827 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6d6d4948404,34,7,30⟩) (by decide +kernel) rfl)

def node4S828 : Prefix := ⟨[246,214,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P828 : check case4 (knownBool case4) 46 node4S828 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P826 (.cons node4P827 (.nil)))

def node4S829 : Prefix := ⟨[254,246,214,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P829 : check case4 (knownBool case4) 45 node4S829 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafef6d6d4948404,34,7,31⟩) (by decide +kernel) rfl)

def node4S830 : Prefix := ⟨[230,246,214,212,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P830 : check case4 (knownBool case4) 45 node4S830 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S831 : Prefix := ⟨[246,214,212,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P831 : check case4 (knownBool case4) 46 node4S831 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P829 (.cons node4P830 (.nil)))

def node4S832 : Prefix := ⟨[246,214,212,148,132,4],[234,170,171,139,11],243⟩
theorem node4P832 : check case4 (knownBool case4) 47 node4S832 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P822 (.cons node4P825 (.cons node4P828 (.cons node4P831 (.nil)))))

def node4S833 : Prefix := ⟨[214,212,148,132,4],[234,170,171,139,11],243⟩
theorem node4P833 : check case4 (knownBool case4) 48 node4S833 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P753 (.cons node4P771 (.cons node4P813 (.cons node4P832 (.nil)))))

def node4S834 : Prefix := ⟨[214,212,148,132,4],[170,171,139,11],243⟩
theorem node4P834 : check case4 (knownBool case4) 49 node4S834 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P725 (.cons node4P833 (.nil)))

def node4S835 : Prefix := ⟨[215,223,221,220,212,148,132,4],[238,254,250,186,170,171,139,11],255⟩
theorem node4P835 : check case4 (knownBool case4) 42 node4S835 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S836 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P836 : check case4 (knownBool case4) 43 node4S836 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P835 (.nil))

def node4S837 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P837 : check case4 (knownBool case4) 43 node4S837 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeffdfdddcd4948404,34,9,3⟩) (by decide +kernel) rfl)

def node4S838 : Prefix := ⟨[223,221,220,212,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P838 : check case4 (knownBool case4) 44 node4S838 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P836 (.cons node4P837 (.nil)))

def node4S839 : Prefix := ⟨[215,223,221,220,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P839 : check case4 (knownBool case4) 43 node4S839 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S840 : Prefix := ⟨[255,223,221,220,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P840 : check case4 (knownBool case4) 43 node4S840 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S841 : Prefix := ⟨[223,221,220,212,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P841 : check case4 (knownBool case4) 44 node4S841 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P839 (.cons node4P840 (.nil)))

def node4S842 : Prefix := ⟨[223,221,220,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P842 : check case4 (knownBool case4) 45 node4S842 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P838 (.cons node4P841 (.nil)))

def node4S843 : Prefix := ⟨[221,220,212,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P843 : check case4 (knownBool case4) 46 node4S843 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P842 (.nil))

def node4S844 : Prefix := ⟨[221,220,212,148,132,4],[186,170,171,139,11],249⟩
theorem node4P844 : check case4 (knownBool case4) 47 node4S844 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P843 (.nil))

def node4S845 : Prefix := ⟨[223,222,220,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P845 : check case4 (knownBool case4) 45 node4S845 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S846 : Prefix := ⟨[218,222,220,212,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P846 : check case4 (knownBool case4) 45 node4S846 = true :=
  acceptNode (p := [4,132,148,212,220,222,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadadedcd4948404,34,10,20⟩) (by decide +kernel) rfl)

def node4S847 : Prefix := ⟨[254,222,220,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P847 : check case4 (knownBool case4) 45 node4S847 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafededcd4948404,34,10,21⟩) (by decide +kernel) rfl)

def node4S848 : Prefix := ⟨[222,220,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P848 : check case4 (knownBool case4) 46 node4S848 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P845 (.cons node4P846 (.cons node4P847 (.nil))))

def node4S849 : Prefix := ⟨[222,220,212,148,132,4],[186,170,171,139,11],251⟩
theorem node4P849 : check case4 (knownBool case4) 47 node4S849 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P848 (.nil))

def node4S850 : Prefix := ⟨[218,216,220,212,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P850 : check case4 (knownBool case4) 45 node4S850 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadad8dcd4948404,34,10,22⟩) (by decide +kernel) rfl)

def node4S851 : Prefix := ⟨[216,220,212,148,132,4],[250,186,170,171,139,11],253⟩
theorem node4P851 : check case4 (knownBool case4) 46 node4S851 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P850 (.nil))

def node4S852 : Prefix := ⟨[216,220,212,148,132,4],[186,170,171,139,11],253⟩
theorem node4P852 : check case4 (knownBool case4) 47 node4S852 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P851 (.nil))

def node4S853 : Prefix := ⟨[254,252,220,212,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P853 : check case4 (knownBool case4) 45 node4S853 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafefcdcd4948404,34,10,23⟩) (by decide +kernel) rfl)

def node4S854 : Prefix := ⟨[236,252,220,212,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P854 : check case4 (knownBool case4) 45 node4S854 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S855 : Prefix := ⟨[252,220,212,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P855 : check case4 (knownBool case4) 46 node4S855 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P853 (.cons node4P854 (.nil)))

def node4S856 : Prefix := ⟨[252,220,212,148,132,4],[186,170,171,139,11],249⟩
theorem node4P856 : check case4 (knownBool case4) 47 node4S856 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P855 (.nil))

def node4S857 : Prefix := ⟨[220,212,148,132,4],[186,170,171,139,11],249⟩
theorem node4P857 : check case4 (knownBool case4) 48 node4S857 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P844 (.cons node4P849 (.cons node4P852 (.cons node4P856 (.nil)))))

def node4S858 : Prefix := ⟨[223,221,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P858 : check case4 (knownBool case4) 45 node4S858 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S859 : Prefix := ⟨[221,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P859 : check case4 (knownBool case4) 46 node4S859 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P858 (.nil))

def node4S860 : Prefix := ⟨[215,223,221,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P860 : check case4 (knownBool case4) 42 node4S860 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S861 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P861 : check case4 (knownBool case4) 43 node4S861 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P860 (.nil))

def node4S862 : Prefix := ⟨[255,223,221,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P862 : check case4 (knownBool case4) 42 node4S862 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S863 : Prefix := ⟨[255,223,221,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P863 : check case4 (knownBool case4) 43 node4S863 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P862 (.nil))

def node4S864 : Prefix := ⟨[223,221,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P864 : check case4 (knownBool case4) 44 node4S864 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P861 (.cons node4P863 (.nil)))

def node4S865 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P865 : check case4 (knownBool case4) 43 node4S865 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S866 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P866 : check case4 (knownBool case4) 43 node4S866 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeffdfdddcd4948404,34,9,4⟩) (by decide +kernel) rfl)

def node4S867 : Prefix := ⟨[223,221,220,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P867 : check case4 (knownBool case4) 44 node4S867 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P865 (.cons node4P866 (.nil)))

def node4S868 : Prefix := ⟨[223,221,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P868 : check case4 (knownBool case4) 45 node4S868 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P864 (.cons node4P867 (.nil)))

def node4S869 : Prefix := ⟨[221,220,212,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P869 : check case4 (knownBool case4) 46 node4S869 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P868 (.nil))

def node4S870 : Prefix := ⟨[215,223,221,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P870 : check case4 (knownBool case4) 42 node4S870 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S871 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P871 : check case4 (knownBool case4) 43 node4S871 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P870 (.nil))

def node4S872 : Prefix := ⟨[255,223,221,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P872 : check case4 (knownBool case4) 42 node4S872 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S873 : Prefix := ⟨[255,223,221,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P873 : check case4 (knownBool case4) 43 node4S873 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P872 (.nil))

def node4S874 : Prefix := ⟨[223,221,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P874 : check case4 (knownBool case4) 44 node4S874 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P871 (.cons node4P873 (.nil)))

def node4S875 : Prefix := ⟨[223,221,220,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P875 : check case4 (knownBool case4) 45 node4S875 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P874 (.nil))

def node4S876 : Prefix := ⟨[221,220,212,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P876 : check case4 (knownBool case4) 46 node4S876 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P875 (.nil))

def node4S877 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P877 : check case4 (knownBool case4) 43 node4S877 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S878 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P878 : check case4 (knownBool case4) 43 node4S878 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeffdfdddcd4948404,34,9,5⟩) (by decide +kernel) rfl)

def node4S879 : Prefix := ⟨[223,221,220,212,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P879 : check case4 (knownBool case4) 44 node4S879 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P877 (.cons node4P878 (.nil)))

def node4S880 : Prefix := ⟨[215,223,221,220,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P880 : check case4 (knownBool case4) 43 node4S880 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S881 : Prefix := ⟨[255,223,221,220,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P881 : check case4 (knownBool case4) 43 node4S881 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S882 : Prefix := ⟨[223,221,220,212,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P882 : check case4 (knownBool case4) 44 node4S882 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P880 (.cons node4P881 (.nil)))

def node4S883 : Prefix := ⟨[223,221,220,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P883 : check case4 (knownBool case4) 45 node4S883 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P879 (.cons node4P882 (.nil)))

def node4S884 : Prefix := ⟨[221,220,212,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P884 : check case4 (knownBool case4) 46 node4S884 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P883 (.nil))

def node4S885 : Prefix := ⟨[221,220,212,148,132,4],[234,170,171,139,11],249⟩
theorem node4P885 : check case4 (knownBool case4) 47 node4S885 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P859 (.cons node4P869 (.cons node4P876 (.cons node4P884 (.nil)))))

def node4S886 : Prefix := ⟨[223,222,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P886 : check case4 (knownBool case4) 45 node4S886 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S887 : Prefix := ⟨[218,222,220,212,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P887 : check case4 (knownBool case4) 45 node4S887 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S888 : Prefix := ⟨[255,254,222,220,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P888 : check case4 (knownBool case4) 42 node4S888 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S889 : Prefix := ⟨[255,254,222,220,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P889 : check case4 (knownBool case4) 43 node4S889 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P888 (.nil))

def node4S890 : Prefix := ⟨[246,254,222,220,212,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P890 : check case4 (knownBool case4) 42 node4S890 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S891 : Prefix := ⟨[246,254,222,220,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P891 : check case4 (knownBool case4) 43 node4S891 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P890 (.nil))

def node4S892 : Prefix := ⟨[254,222,220,212,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P892 : check case4 (knownBool case4) 44 node4S892 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P889 (.cons node4P891 (.nil)))

def node4S893 : Prefix := ⟨[254,222,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P893 : check case4 (knownBool case4) 45 node4S893 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P892 (.nil))

def node4S894 : Prefix := ⟨[222,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P894 : check case4 (knownBool case4) 46 node4S894 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P886 (.cons node4P887 (.cons node4P893 (.nil))))

def node4S895 : Prefix := ⟨[215,223,222,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P895 : check case4 (knownBool case4) 42 node4S895 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S896 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P896 : check case4 (knownBool case4) 43 node4S896 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P895 (.nil))

def node4S897 : Prefix := ⟨[255,223,222,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P897 : check case4 (knownBool case4) 42 node4S897 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S898 : Prefix := ⟨[255,223,222,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P898 : check case4 (knownBool case4) 43 node4S898 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P897 (.nil))

def node4S899 : Prefix := ⟨[223,222,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P899 : check case4 (knownBool case4) 44 node4S899 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P896 (.cons node4P898 (.nil)))

def node4S900 : Prefix := ⟨[223,222,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P900 : check case4 (knownBool case4) 45 node4S900 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P899 (.nil))

def node4S901 : Prefix := ⟨[210,218,222,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P901 : check case4 (knownBool case4) 42 node4S901 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S902 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P902 : check case4 (knownBool case4) 43 node4S902 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P901 (.nil))

def node4S903 : Prefix := ⟨[218,222,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P903 : check case4 (knownBool case4) 44 node4S903 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P902 (.nil))

def node4S904 : Prefix := ⟨[218,222,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P904 : check case4 (knownBool case4) 45 node4S904 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P903 (.nil))

def node4S905 : Prefix := ⟨[254,222,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P905 : check case4 (knownBool case4) 45 node4S905 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefededcd4948404,34,10,24⟩) (by decide +kernel) rfl)

def node4S906 : Prefix := ⟨[222,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P906 : check case4 (knownBool case4) 46 node4S906 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P900 (.cons node4P904 (.cons node4P905 (.nil))))

def node4S907 : Prefix := ⟨[215,223,222,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P907 : check case4 (knownBool case4) 42 node4S907 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S908 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P908 : check case4 (knownBool case4) 43 node4S908 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P907 (.nil))

def node4S909 : Prefix := ⟨[255,223,222,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P909 : check case4 (knownBool case4) 42 node4S909 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S910 : Prefix := ⟨[255,223,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P910 : check case4 (knownBool case4) 43 node4S910 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P909 (.nil))

def node4S911 : Prefix := ⟨[223,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P911 : check case4 (knownBool case4) 44 node4S911 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P908 (.cons node4P910 (.nil)))

def node4S912 : Prefix := ⟨[223,222,220,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P912 : check case4 (knownBool case4) 45 node4S912 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P911 (.nil))

def node4S913 : Prefix := ⟨[210,218,222,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P913 : check case4 (knownBool case4) 42 node4S913 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S914 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P914 : check case4 (knownBool case4) 43 node4S914 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P913 (.nil))

def node4S915 : Prefix := ⟨[218,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P915 : check case4 (knownBool case4) 44 node4S915 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P914 (.nil))

def node4S916 : Prefix := ⟨[218,222,220,212,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P916 : check case4 (knownBool case4) 45 node4S916 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P915 (.nil))

def node4S917 : Prefix := ⟨[255,254,222,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P917 : check case4 (knownBool case4) 42 node4S917 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S918 : Prefix := ⟨[255,254,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P918 : check case4 (knownBool case4) 43 node4S918 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P917 (.nil))

def node4S919 : Prefix := ⟨[246,254,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P919 : check case4 (knownBool case4) 43 node4S919 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fededcd4948404,35,0,1⟩) (by decide +kernel) rfl)

end CoreTileLean.Enumeration

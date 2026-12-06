import TileLocal4_12

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1670 : Prefix := ⟨[255,254,222,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1670 : check case4 (knownBool case4) 42 node4S1670 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1671 : Prefix := ⟨[255,254,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1671 : check case4 (knownBool case4) 43 node4S1671 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P1670 (.nil))

def node4S1672 : Prefix := ⟨[252,254,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1672 : check case4 (knownBool case4) 43 node4S1672 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfeded696948404,34,12,3⟩) (by decide +kernel) rfl)

def node4S1673 : Prefix := ⟨[254,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1673 : check case4 (knownBool case4) 44 node4S1673 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1671 (.cons node4P1672 (.nil)))

def node4S1674 : Prefix := ⟨[254,222,214,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1674 : check case4 (knownBool case4) 45 node4S1674 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1673 (.nil))

def node4S1675 : Prefix := ⟨[222,214,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1675 : check case4 (knownBool case4) 46 node4S1675 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1664 (.cons node4P1669 (.cons node4P1674 (.nil))))

def node4S1676 : Prefix := ⟨[221,223,222,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1676 : check case4 (knownBool case4) 42 node4S1676 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1677 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1677 : check case4 (knownBool case4) 42 node4S1677 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1678 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1678 : check case4 (knownBool case4) 43 node4S1678 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1676 (.cons node4P1677 (.nil)))

def node4S1679 : Prefix := ⟨[255,223,222,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1679 : check case4 (knownBool case4) 42 node4S1679 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1680 : Prefix := ⟨[255,223,222,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1680 : check case4 (knownBool case4) 42 node4S1680 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1681 : Prefix := ⟨[255,223,222,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1681 : check case4 (knownBool case4) 43 node4S1681 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1679 (.cons node4P1680 (.nil)))

def node4S1682 : Prefix := ⟨[223,222,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1682 : check case4 (knownBool case4) 44 node4S1682 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1678 (.cons node4P1681 (.nil)))

def node4S1683 : Prefix := ⟨[223,222,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1683 : check case4 (knownBool case4) 45 node4S1683 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1682 (.nil))

def node4S1684 : Prefix := ⟨[216,218,222,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1684 : check case4 (knownBool case4) 42 node4S1684 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1685 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1685 : check case4 (knownBool case4) 42 node4S1685 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1686 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1686 : check case4 (knownBool case4) 43 node4S1686 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1684 (.cons node4P1685 (.nil)))

def node4S1687 : Prefix := ⟨[218,222,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1687 : check case4 (knownBool case4) 44 node4S1687 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1686 (.nil))

def node4S1688 : Prefix := ⟨[218,222,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1688 : check case4 (knownBool case4) 45 node4S1688 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1687 (.nil))

def node4S1689 : Prefix := ⟨[254,222,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1689 : check case4 (knownBool case4) 45 node4S1689 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeded696948404,35,11,6⟩) (by decide +kernel) rfl)

def node4S1690 : Prefix := ⟨[222,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1690 : check case4 (knownBool case4) 46 node4S1690 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1683 (.cons node4P1688 (.cons node4P1689 (.nil))))

def node4S1691 : Prefix := ⟨[223,222,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1691 : check case4 (knownBool case4) 45 node4S1691 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1692 : Prefix := ⟨[218,222,214,150,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P1692 : check case4 (knownBool case4) 45 node4S1692 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1693 : Prefix := ⟨[255,254,222,214,150,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P1693 : check case4 (knownBool case4) 42 node4S1693 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1694 : Prefix := ⟨[255,254,222,214,150,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P1694 : check case4 (knownBool case4) 43 node4S1694 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P1693 (.nil))

def node4S1695 : Prefix := ⟨[252,254,222,214,150,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P1695 : check case4 (knownBool case4) 42 node4S1695 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1696 : Prefix := ⟨[252,254,222,214,150,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P1696 : check case4 (knownBool case4) 43 node4S1696 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P1695 (.nil))

def node4S1697 : Prefix := ⟨[254,222,214,150,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P1697 : check case4 (knownBool case4) 44 node4S1697 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1694 (.cons node4P1696 (.nil)))

def node4S1698 : Prefix := ⟨[254,222,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1698 : check case4 (knownBool case4) 45 node4S1698 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1697 (.nil))

def node4S1699 : Prefix := ⟨[222,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1699 : check case4 (knownBool case4) 46 node4S1699 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1691 (.cons node4P1692 (.cons node4P1698 (.nil))))

def node4S1700 : Prefix := ⟨[223,222,214,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1700 : check case4 (knownBool case4) 45 node4S1700 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1701 : Prefix := ⟨[218,222,214,150,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P1701 : check case4 (knownBool case4) 45 node4S1701 = true :=
  acceptNode (p := [4,132,148,150,214,222,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadaded696948404,35,7,6⟩) (by decide +kernel) rfl)

def node4S1702 : Prefix := ⟨[254,222,214,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1702 : check case4 (knownBool case4) 45 node4S1702 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeded696948404,35,7,7⟩) (by decide +kernel) rfl)

def node4S1703 : Prefix := ⟨[222,214,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1703 : check case4 (knownBool case4) 46 node4S1703 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1700 (.cons node4P1701 (.cons node4P1702 (.nil))))

def node4S1704 : Prefix := ⟨[222,214,150,148,132,4],[234,170,171,139,11],251⟩
theorem node4P1704 : check case4 (knownBool case4) 47 node4S1704 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1675 (.cons node4P1690 (.cons node4P1699 (.cons node4P1703 (.nil)))))

def node4S1705 : Prefix := ⟨[223,255,254,246,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1705 : check case4 (knownBool case4) 41 node4S1705 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1706 : Prefix := ⟨[255,254,246,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1706 : check case4 (knownBool case4) 42 node4S1706 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1705 (.nil))

def node4S1707 : Prefix := ⟨[255,254,246,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1707 : check case4 (knownBool case4) 43 node4S1707 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P1706 (.nil))

def node4S1708 : Prefix := ⟨[252,254,246,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1708 : check case4 (knownBool case4) 43 node4S1708 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfef6d696948404,33,11,7⟩) (by decide +kernel) rfl)

def node4S1709 : Prefix := ⟨[254,246,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1709 : check case4 (knownBool case4) 44 node4S1709 = true :=
  branchNode (fuel := 43) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1707 (.cons node4P1708 (.nil)))

def node4S1710 : Prefix := ⟨[254,246,214,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1710 : check case4 (knownBool case4) 45 node4S1710 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1709 (.nil))

def node4S1711 : Prefix := ⟨[230,246,214,150,148,132,4],[236,232,234,170,171,139,11],247⟩
theorem node4P1711 : check case4 (knownBool case4) 44 node4S1711 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1712 : Prefix := ⟨[230,246,214,150,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P1712 : check case4 (knownBool case4) 45 node4S1712 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1711 (.nil))

def node4S1713 : Prefix := ⟨[246,214,150,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P1713 : check case4 (knownBool case4) 46 node4S1713 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1710 (.cons node4P1712 (.nil)))

def node4S1714 : Prefix := ⟨[254,246,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1714 : check case4 (knownBool case4) 45 node4S1714 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefef6d696948404,35,8,11⟩) (by decide +kernel) rfl)

def node4S1715 : Prefix := ⟨[230,246,214,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1715 : check case4 (knownBool case4) 45 node4S1715 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeee6f6d696948404,35,8,12⟩) (by decide +kernel) rfl)

def node4S1716 : Prefix := ⟨[246,214,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1716 : check case4 (knownBool case4) 46 node4S1716 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1714 (.cons node4P1715 (.nil)))

def node4S1717 : Prefix := ⟨[254,246,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1717 : check case4 (knownBool case4) 45 node4S1717 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1718 : Prefix := ⟨[230,246,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1718 : check case4 (knownBool case4) 45 node4S1718 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6d696948404,35,8,13⟩) (by decide +kernel) rfl)

def node4S1719 : Prefix := ⟨[246,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1719 : check case4 (knownBool case4) 46 node4S1719 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1717 (.cons node4P1718 (.nil)))

def node4S1720 : Prefix := ⟨[254,246,214,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1720 : check case4 (knownBool case4) 45 node4S1720 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafef6d696948404,35,8,14⟩) (by decide +kernel) rfl)

def node4S1721 : Prefix := ⟨[230,246,214,150,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P1721 : check case4 (knownBool case4) 45 node4S1721 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1722 : Prefix := ⟨[246,214,150,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P1722 : check case4 (knownBool case4) 46 node4S1722 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1720 (.cons node4P1721 (.nil)))

def node4S1723 : Prefix := ⟨[246,214,150,148,132,4],[234,170,171,139,11],243⟩
theorem node4P1723 : check case4 (knownBool case4) 47 node4S1723 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1713 (.cons node4P1716 (.cons node4P1719 (.cons node4P1722 (.nil)))))

def node4S1724 : Prefix := ⟨[214,150,148,132,4],[234,170,171,139,11],243⟩
theorem node4P1724 : check case4 (knownBool case4) 48 node4S1724 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1635 (.cons node4P1656 (.cons node4P1704 (.cons node4P1723 (.nil)))))

def node4S1725 : Prefix := ⟨[214,150,148,132,4],[170,171,139,11],243⟩
theorem node4P1725 : check case4 (knownBool case4) 49 node4S1725 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P1600 (.cons node4P1724 (.nil)))

def node4S1726 : Prefix := ⟨[150,148,132,4],[170,171,139,11],179⟩
theorem node4P1726 : check case4 (knownBool case4) 50 node4S1726 = true :=
  branchNode (fuel := 49) (xs := [182,214])
    (by decide +kernel) (by decide +kernel) (.cons node4P1576 (.cons node4P1725 (.nil)))

def node4S1727 : Prefix := ⟨[254,246,182,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1727 : check case4 (knownBool case4) 45 node4S1727 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffef6b696948404,35,4,1⟩) (by decide +kernel) rfl)

def node4S1728 : Prefix := ⟨[230,246,182,150,148,132,4],[223,255,191,175,171,139,11],246⟩
theorem node4P1728 : check case4 (knownBool case4) 44 node4S1728 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1729 : Prefix := ⟨[230,246,182,150,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P1729 : check case4 (knownBool case4) 45 node4S1729 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1728 (.nil))

def node4S1730 : Prefix := ⟨[246,182,150,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P1730 : check case4 (knownBool case4) 46 node4S1730 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1727 (.cons node4P1729 (.nil)))

def node4S1731 : Prefix := ⟨[246,182,150,148,132,4],[191,175,171,139,11],246⟩
theorem node4P1731 : check case4 (knownBool case4) 47 node4S1731 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1730 (.nil))

def node4S1732 : Prefix := ⟨[182,150,148,132,4],[191,175,171,139,11],182⟩
theorem node4P1732 : check case4 (knownBool case4) 48 node4S1732 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1731 (.nil))

def node4S1733 : Prefix := ⟨[254,246,182,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1733 : check case4 (knownBool case4) 45 node4S1733 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefef6b696948404,35,12,6⟩) (by decide +kernel) rfl)

def node4S1734 : Prefix := ⟨[230,246,182,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1734 : check case4 (knownBool case4) 45 node4S1734 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeee6f6b696948404,35,13,6⟩) (by decide +kernel) rfl)

def node4S1735 : Prefix := ⟨[246,182,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1735 : check case4 (knownBool case4) 46 node4S1735 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1733 (.cons node4P1734 (.nil)))

def node4S1736 : Prefix := ⟨[252,254,246,182,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1736 : check case4 (knownBool case4) 43 node4S1736 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfef6b696948404,34,0,6⟩) (by decide +kernel) rfl)

def node4S1737 : Prefix := ⟨[218,250,254,246,182,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1737 : check case4 (knownBool case4) 41 node4S1737 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1738 : Prefix := ⟨[250,254,246,182,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1738 : check case4 (knownBool case4) 42 node4S1738 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1737 (.nil))

def node4S1739 : Prefix := ⟨[250,254,246,182,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1739 : check case4 (knownBool case4) 43 node4S1739 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1738 (.nil))

def node4S1740 : Prefix := ⟨[218,222,254,246,182,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1740 : check case4 (knownBool case4) 41 node4S1740 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1741 : Prefix := ⟨[222,254,246,182,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1741 : check case4 (knownBool case4) 42 node4S1741 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1740 (.nil))

def node4S1742 : Prefix := ⟨[222,254,246,182,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1742 : check case4 (knownBool case4) 43 node4S1742 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1741 (.nil))

def node4S1743 : Prefix := ⟨[254,246,182,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1743 : check case4 (knownBool case4) 44 node4S1743 = true :=
  branchNode (fuel := 43) (xs := [252,250,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1736 (.cons node4P1739 (.cons node4P1742 (.nil))))

def node4S1744 : Prefix := ⟨[254,246,182,150,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1744 : check case4 (knownBool case4) 45 node4S1744 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1743 (.nil))

def node4S1745 : Prefix := ⟨[230,246,182,150,148,132,4],[236,237,239,175,171,139,11],247⟩
theorem node4P1745 : check case4 (knownBool case4) 44 node4S1745 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1746 : Prefix := ⟨[230,246,182,150,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1746 : check case4 (knownBool case4) 45 node4S1746 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1745 (.nil))

def node4S1747 : Prefix := ⟨[246,182,150,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1747 : check case4 (knownBool case4) 46 node4S1747 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1744 (.cons node4P1746 (.nil)))

def node4S1748 : Prefix := ⟨[254,246,182,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1748 : check case4 (knownBool case4) 45 node4S1748 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1749 : Prefix := ⟨[230,246,182,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1749 : check case4 (knownBool case4) 45 node4S1749 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6b696948404,35,13,7⟩) (by decide +kernel) rfl)

def node4S1750 : Prefix := ⟨[246,182,150,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1750 : check case4 (knownBool case4) 46 node4S1750 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1748 (.cons node4P1749 (.nil)))

def node4S1751 : Prefix := ⟨[254,246,182,150,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1751 : check case4 (knownBool case4) 45 node4S1751 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffef6b696948404,35,12,7⟩) (by decide +kernel) rfl)

def node4S1752 : Prefix := ⟨[230,246,182,150,148,132,4],[223,255,239,175,171,139,11],246⟩
theorem node4P1752 : check case4 (knownBool case4) 44 node4S1752 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1753 : Prefix := ⟨[230,246,182,150,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1753 : check case4 (knownBool case4) 45 node4S1753 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1752 (.nil))

def node4S1754 : Prefix := ⟨[246,182,150,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1754 : check case4 (knownBool case4) 46 node4S1754 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1751 (.cons node4P1753 (.nil)))

def node4S1755 : Prefix := ⟨[246,182,150,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1755 : check case4 (knownBool case4) 47 node4S1755 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1735 (.cons node4P1747 (.cons node4P1750 (.cons node4P1754 (.nil)))))

def node4S1756 : Prefix := ⟨[182,150,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1756 : check case4 (knownBool case4) 48 node4S1756 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1755 (.nil))

def node4S1757 : Prefix := ⟨[182,150,148,132,4],[175,171,139,11],182⟩
theorem node4P1757 : check case4 (knownBool case4) 49 node4S1757 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1732 (.cons node4P1756 (.nil)))

def node4S1758 : Prefix := ⟨[223,215,214,150,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P1758 : check case4 (knownBool case4) 45 node4S1758 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfd7d696948404,35,9,2⟩) (by decide +kernel) rfl)

def node4S1759 : Prefix := ⟨[215,214,150,148,132,4],[255,191,175,171,139,11],247⟩
theorem node4P1759 : check case4 (knownBool case4) 46 node4S1759 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1758 (.nil))

def node4S1760 : Prefix := ⟨[215,214,150,148,132,4],[191,175,171,139,11],247⟩
theorem node4P1760 : check case4 (knownBool case4) 47 node4S1760 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1759 (.nil))

def node4S1761 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,255,191,175,171,139,11],255⟩
theorem node4P1761 : check case4 (knownBool case4) 42 node4S1761 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1762 : Prefix := ⟨[216,218,210,214,150,148,132,4],[238,254,255,191,175,171,139,11],255⟩
theorem node4P1762 : check case4 (knownBool case4) 42 node4S1762 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1763 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1763 : check case4 (knownBool case4) 43 node4S1763 = true :=
  branchNode (fuel := 42) (xs := [252,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1761 (.cons node4P1762 (.nil)))

def node4S1764 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1764 : check case4 (knownBool case4) 43 node4S1764 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefadad2d696948404,35,10,3⟩) (by decide +kernel) rfl)

def node4S1765 : Prefix := ⟨[218,210,214,150,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1765 : check case4 (knownBool case4) 44 node4S1765 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1763 (.cons node4P1764 (.nil)))

def node4S1766 : Prefix := ⟨[216,218,210,214,150,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1766 : check case4 (knownBool case4) 43 node4S1766 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1767 : Prefix := ⟨[250,218,210,214,150,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1767 : check case4 (knownBool case4) 43 node4S1767 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1768 : Prefix := ⟨[218,210,214,150,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1768 : check case4 (knownBool case4) 44 node4S1768 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1766 (.cons node4P1767 (.nil)))

def node4S1769 : Prefix := ⟨[218,210,214,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1769 : check case4 (knownBool case4) 45 node4S1769 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1765 (.cons node4P1768 (.nil)))

def node4S1770 : Prefix := ⟨[210,214,150,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P1770 : check case4 (knownBool case4) 46 node4S1770 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1769 (.nil))

def node4S1771 : Prefix := ⟨[210,214,150,148,132,4],[191,175,171,139,11],246⟩
theorem node4P1771 : check case4 (knownBool case4) 47 node4S1771 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1770 (.nil))

def node4S1772 : Prefix := ⟨[223,222,214,150,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P1772 : check case4 (knownBool case4) 45 node4S1772 = true :=
  acceptNode (p := [4,132,148,150,214,222,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfded696948404,35,11,7⟩) (by decide +kernel) rfl)

def node4S1773 : Prefix := ⟨[218,222,214,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1773 : check case4 (knownBool case4) 45 node4S1773 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1774 : Prefix := ⟨[254,222,214,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1774 : check case4 (knownBool case4) 45 node4S1774 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffeded696948404,35,11,8⟩) (by decide +kernel) rfl)

def node4S1775 : Prefix := ⟨[222,214,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1775 : check case4 (knownBool case4) 46 node4S1775 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1772 (.cons node4P1773 (.cons node4P1774 (.nil))))

def node4S1776 : Prefix := ⟨[222,214,150,148,132,4],[191,175,171,139,11],254⟩
theorem node4P1776 : check case4 (knownBool case4) 47 node4S1776 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1775 (.nil))

def node4S1777 : Prefix := ⟨[254,246,214,150,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1777 : check case4 (knownBool case4) 45 node4S1777 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffef6d696948404,35,8,15⟩) (by decide +kernel) rfl)

def node4S1778 : Prefix := ⟨[230,246,214,150,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P1778 : check case4 (knownBool case4) 45 node4S1778 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1779 : Prefix := ⟨[246,214,150,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P1779 : check case4 (knownBool case4) 46 node4S1779 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1777 (.cons node4P1778 (.nil)))

def node4S1780 : Prefix := ⟨[246,214,150,148,132,4],[191,175,171,139,11],246⟩
theorem node4P1780 : check case4 (knownBool case4) 47 node4S1780 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1779 (.nil))

def node4S1781 : Prefix := ⟨[214,150,148,132,4],[191,175,171,139,11],246⟩
theorem node4P1781 : check case4 (knownBool case4) 48 node4S1781 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1760 (.cons node4P1771 (.cons node4P1776 (.cons node4P1780 (.nil)))))

def node4S1782 : Prefix := ⟨[221,223,215,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1782 : check case4 (knownBool case4) 42 node4S1782 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1783 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1783 : check case4 (knownBool case4) 42 node4S1783 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1784 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1784 : check case4 (knownBool case4) 43 node4S1784 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1782 (.cons node4P1783 (.nil)))

def node4S1785 : Prefix := ⟨[223,215,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1785 : check case4 (knownBool case4) 44 node4S1785 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1784 (.nil))

def node4S1786 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,238,239,175,171,139,11],255⟩
theorem node4P1786 : check case4 (knownBool case4) 42 node4S1786 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1787 : Prefix := ⟨[221,223,215,214,150,148,132,4],[250,254,238,239,175,171,139,11],255⟩
theorem node4P1787 : check case4 (knownBool case4) 42 node4S1787 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1788 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1788 : check case4 (knownBool case4) 43 node4S1788 = true :=
  branchNode (fuel := 42) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1786 (.cons node4P1787 (.nil)))

def node4S1789 : Prefix := ⟨[223,215,214,150,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1789 : check case4 (knownBool case4) 44 node4S1789 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1788 (.nil))

def node4S1790 : Prefix := ⟨[223,215,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1790 : check case4 (knownBool case4) 45 node4S1790 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1785 (.cons node4P1789 (.nil)))

def node4S1791 : Prefix := ⟨[215,214,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1791 : check case4 (knownBool case4) 46 node4S1791 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1790 (.nil))

def node4S1792 : Prefix := ⟨[221,223,215,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1792 : check case4 (knownBool case4) 42 node4S1792 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1793 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1793 : check case4 (knownBool case4) 42 node4S1793 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1794 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1794 : check case4 (knownBool case4) 43 node4S1794 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1792 (.cons node4P1793 (.nil)))

def node4S1795 : Prefix := ⟨[223,215,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1795 : check case4 (knownBool case4) 44 node4S1795 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1794 (.nil))

def node4S1796 : Prefix := ⟨[223,215,214,150,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1796 : check case4 (knownBool case4) 45 node4S1796 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1795 (.nil))

def node4S1797 : Prefix := ⟨[215,214,150,148,132,4],[237,239,175,171,139,11],247⟩
theorem node4P1797 : check case4 (knownBool case4) 46 node4S1797 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1796 (.nil))

def node4S1798 : Prefix := ⟨[223,215,214,150,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1798 : check case4 (knownBool case4) 45 node4S1798 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1799 : Prefix := ⟨[215,214,150,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1799 : check case4 (knownBool case4) 46 node4S1799 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1798 (.nil))

def node4S1800 : Prefix := ⟨[223,215,214,150,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1800 : check case4 (knownBool case4) 45 node4S1800 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfd7d696948404,35,9,3⟩) (by decide +kernel) rfl)

def node4S1801 : Prefix := ⟨[215,214,150,148,132,4],[255,239,175,171,139,11],247⟩
theorem node4P1801 : check case4 (knownBool case4) 46 node4S1801 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1800 (.nil))

def node4S1802 : Prefix := ⟨[215,214,150,148,132,4],[239,175,171,139,11],247⟩
theorem node4P1802 : check case4 (knownBool case4) 47 node4S1802 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1791 (.cons node4P1797 (.cons node4P1799 (.cons node4P1801 (.nil)))))

def node4S1803 : Prefix := ⟨[216,218,210,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1803 : check case4 (knownBool case4) 42 node4S1803 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1804 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1804 : check case4 (knownBool case4) 42 node4S1804 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1805 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1805 : check case4 (knownBool case4) 43 node4S1805 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1803 (.cons node4P1804 (.nil)))

def node4S1806 : Prefix := ⟨[250,218,210,214,150,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1806 : check case4 (knownBool case4) 42 node4S1806 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1807 : Prefix := ⟨[250,218,210,214,150,148,132,4],[252,236,238,239,175,171,139,11],255⟩
theorem node4P1807 : check case4 (knownBool case4) 42 node4S1807 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1808 : Prefix := ⟨[250,218,210,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1808 : check case4 (knownBool case4) 43 node4S1808 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1806 (.cons node4P1807 (.nil)))

def node4S1809 : Prefix := ⟨[218,210,214,150,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1809 : check case4 (knownBool case4) 44 node4S1809 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1805 (.cons node4P1808 (.nil)))

def node4S1810 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,238,239,175,171,139,11],255⟩
theorem node4P1810 : check case4 (knownBool case4) 42 node4S1810 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1811 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1811 : check case4 (knownBool case4) 43 node4S1811 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1810 (.nil))

def node4S1812 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1812 : check case4 (knownBool case4) 43 node4S1812 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefadad2d696948404,35,10,4⟩) (by decide +kernel) rfl)

def node4S1813 : Prefix := ⟨[218,210,214,150,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1813 : check case4 (knownBool case4) 44 node4S1813 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1811 (.cons node4P1812 (.nil)))

def node4S1814 : Prefix := ⟨[218,210,214,150,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1814 : check case4 (knownBool case4) 45 node4S1814 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1809 (.cons node4P1813 (.nil)))

def node4S1815 : Prefix := ⟨[210,214,150,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1815 : check case4 (knownBool case4) 46 node4S1815 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1814 (.nil))

def node4S1816 : Prefix := ⟨[216,218,210,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1816 : check case4 (knownBool case4) 42 node4S1816 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1817 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,237,239,175,171,139,11],255⟩
theorem node4P1817 : check case4 (knownBool case4) 42 node4S1817 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1818 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1818 : check case4 (knownBool case4) 43 node4S1818 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1816 (.cons node4P1817 (.nil)))

def node4S1819 : Prefix := ⟨[250,218,210,214,150,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1819 : check case4 (knownBool case4) 42 node4S1819 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

end CoreTileLean.Enumeration

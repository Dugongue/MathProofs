import TileLocal4_11

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1520 : Prefix := ⟨[254,222,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1520 : check case4 (knownBool case4) 45 node4S1520 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1519 (.nil))

def node4S1521 : Prefix := ⟨[222,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1521 : check case4 (knownBool case4) 46 node4S1521 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1515 (.cons node4P1516 (.cons node4P1520 (.nil))))

def node4S1522 : Prefix := ⟨[223,222,214,150,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P1522 : check case4 (knownBool case4) 45 node4S1522 = true :=
  acceptNode (p := [4,132,148,150,214,222,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfded696948404,35,11,4⟩) (by decide +kernel) rfl)

def node4S1523 : Prefix := ⟨[218,222,214,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1523 : check case4 (knownBool case4) 45 node4S1523 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1524 : Prefix := ⟨[254,222,214,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1524 : check case4 (knownBool case4) 45 node4S1524 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffeded696948404,35,11,5⟩) (by decide +kernel) rfl)

def node4S1525 : Prefix := ⟨[222,214,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1525 : check case4 (knownBool case4) 46 node4S1525 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1522 (.cons node4P1523 (.cons node4P1524 (.nil))))

def node4S1526 : Prefix := ⟨[222,214,150,148,132,4],[239,235,171,139,11],254⟩
theorem node4P1526 : check case4 (knownBool case4) 47 node4S1526 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1500 (.cons node4P1514 (.cons node4P1521 (.cons node4P1525 (.nil)))))

def node4S1527 : Prefix := ⟨[254,246,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1527 : check case4 (knownBool case4) 45 node4S1527 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefef6d696948404,35,8,6⟩) (by decide +kernel) rfl)

def node4S1528 : Prefix := ⟨[230,246,214,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1528 : check case4 (knownBool case4) 45 node4S1528 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeee6f6d696948404,35,8,7⟩) (by decide +kernel) rfl)

def node4S1529 : Prefix := ⟨[246,214,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1529 : check case4 (knownBool case4) 46 node4S1529 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1527 (.cons node4P1528 (.nil)))

def node4S1530 : Prefix := ⟨[252,254,246,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1530 : check case4 (knownBool case4) 43 node4S1530 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfef6d696948404,34,0,5⟩) (by decide +kernel) rfl)

def node4S1531 : Prefix := ⟨[254,246,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1531 : check case4 (knownBool case4) 44 node4S1531 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1530 (.nil))

def node4S1532 : Prefix := ⟨[254,246,214,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1532 : check case4 (knownBool case4) 45 node4S1532 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1531 (.nil))

def node4S1533 : Prefix := ⟨[230,246,214,150,148,132,4],[236,237,239,235,171,139,11],247⟩
theorem node4P1533 : check case4 (knownBool case4) 44 node4S1533 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1534 : Prefix := ⟨[230,246,214,150,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P1534 : check case4 (knownBool case4) 45 node4S1534 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1533 (.nil))

def node4S1535 : Prefix := ⟨[246,214,150,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P1535 : check case4 (knownBool case4) 46 node4S1535 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1532 (.cons node4P1534 (.nil)))

def node4S1536 : Prefix := ⟨[254,246,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1536 : check case4 (knownBool case4) 45 node4S1536 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1537 : Prefix := ⟨[230,246,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1537 : check case4 (knownBool case4) 45 node4S1537 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6d696948404,35,8,8⟩) (by decide +kernel) rfl)

def node4S1538 : Prefix := ⟨[246,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1538 : check case4 (knownBool case4) 46 node4S1538 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1536 (.cons node4P1537 (.nil)))

def node4S1539 : Prefix := ⟨[254,246,214,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1539 : check case4 (knownBool case4) 45 node4S1539 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffef6d696948404,35,8,9⟩) (by decide +kernel) rfl)

def node4S1540 : Prefix := ⟨[230,246,214,150,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P1540 : check case4 (knownBool case4) 45 node4S1540 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1541 : Prefix := ⟨[246,214,150,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P1541 : check case4 (knownBool case4) 46 node4S1541 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1539 (.cons node4P1540 (.nil)))

def node4S1542 : Prefix := ⟨[246,214,150,148,132,4],[239,235,171,139,11],246⟩
theorem node4P1542 : check case4 (knownBool case4) 47 node4S1542 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1529 (.cons node4P1535 (.cons node4P1538 (.cons node4P1541 (.nil)))))

def node4S1543 : Prefix := ⟨[214,150,148,132,4],[239,235,171,139,11],246⟩
theorem node4P1543 : check case4 (knownBool case4) 48 node4S1543 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1461 (.cons node4P1488 (.cons node4P1526 (.cons node4P1542 (.nil)))))

def node4S1544 : Prefix := ⟨[214,150,148,132,4],[235,171,139,11],242⟩
theorem node4P1544 : check case4 (knownBool case4) 49 node4S1544 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1440 (.cons node4P1543 (.nil)))

def node4S1545 : Prefix := ⟨[150,148,132,4],[235,171,139,11],242⟩
theorem node4P1545 : check case4 (knownBool case4) 50 node4S1545 = true :=
  branchNode (fuel := 49) (xs := [182,214])
    (by decide +kernel) (by decide +kernel) (.cons node4P1337 (.cons node4P1544 (.nil)))

def node4S1546 : Prefix := ⟨[254,246,182,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1546 : check case4 (knownBool case4) 45 node4S1546 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafef6b696948404,35,3,1⟩) (by decide +kernel) rfl)

def node4S1547 : Prefix := ⟨[230,246,182,150,148,132,4],[218,250,186,170,171,139,11],243⟩
theorem node4P1547 : check case4 (knownBool case4) 44 node4S1547 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1548 : Prefix := ⟨[230,246,182,150,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P1548 : check case4 (knownBool case4) 45 node4S1548 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1547 (.nil))

def node4S1549 : Prefix := ⟨[246,182,150,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P1549 : check case4 (knownBool case4) 46 node4S1549 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1546 (.cons node4P1548 (.nil)))

def node4S1550 : Prefix := ⟨[246,182,150,148,132,4],[186,170,171,139,11],243⟩
theorem node4P1550 : check case4 (knownBool case4) 47 node4S1550 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1549 (.nil))

def node4S1551 : Prefix := ⟨[182,150,148,132,4],[186,170,171,139,11],179⟩
theorem node4P1551 : check case4 (knownBool case4) 48 node4S1551 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1550 (.nil))

def node4S1552 : Prefix := ⟨[223,255,254,246,182,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1552 : check case4 (knownBool case4) 41 node4S1552 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1553 : Prefix := ⟨[255,254,246,182,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1553 : check case4 (knownBool case4) 42 node4S1553 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1552 (.nil))

def node4S1554 : Prefix := ⟨[255,254,246,182,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1554 : check case4 (knownBool case4) 43 node4S1554 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P1553 (.nil))

def node4S1555 : Prefix := ⟨[252,254,246,182,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1555 : check case4 (knownBool case4) 43 node4S1555 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfef6b696948404,33,11,6⟩) (by decide +kernel) rfl)

def node4S1556 : Prefix := ⟨[223,222,254,246,182,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1556 : check case4 (knownBool case4) 41 node4S1556 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1557 : Prefix := ⟨[222,254,246,182,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1557 : check case4 (knownBool case4) 42 node4S1557 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1556 (.nil))

def node4S1558 : Prefix := ⟨[222,254,246,182,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1558 : check case4 (knownBool case4) 43 node4S1558 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P1557 (.nil))

def node4S1559 : Prefix := ⟨[254,246,182,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1559 : check case4 (knownBool case4) 44 node4S1559 = true :=
  branchNode (fuel := 43) (xs := [255,252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1554 (.cons node4P1555 (.cons node4P1558 (.nil))))

def node4S1560 : Prefix := ⟨[254,246,182,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1560 : check case4 (knownBool case4) 45 node4S1560 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1559 (.nil))

def node4S1561 : Prefix := ⟨[230,246,182,150,148,132,4],[236,232,234,170,171,139,11],247⟩
theorem node4P1561 : check case4 (knownBool case4) 44 node4S1561 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1562 : Prefix := ⟨[230,246,182,150,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P1562 : check case4 (knownBool case4) 45 node4S1562 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1561 (.nil))

def node4S1563 : Prefix := ⟨[246,182,150,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P1563 : check case4 (knownBool case4) 46 node4S1563 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1560 (.cons node4P1562 (.nil)))

def node4S1564 : Prefix := ⟨[254,246,182,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1564 : check case4 (knownBool case4) 45 node4S1564 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefef6b696948404,35,12,4⟩) (by decide +kernel) rfl)

def node4S1565 : Prefix := ⟨[230,246,182,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1565 : check case4 (knownBool case4) 45 node4S1565 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeee6f6b696948404,35,13,4⟩) (by decide +kernel) rfl)

def node4S1566 : Prefix := ⟨[246,182,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1566 : check case4 (knownBool case4) 46 node4S1566 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1564 (.cons node4P1565 (.nil)))

def node4S1567 : Prefix := ⟨[254,246,182,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1567 : check case4 (knownBool case4) 45 node4S1567 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1568 : Prefix := ⟨[230,246,182,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1568 : check case4 (knownBool case4) 45 node4S1568 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6b696948404,35,13,5⟩) (by decide +kernel) rfl)

def node4S1569 : Prefix := ⟨[246,182,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1569 : check case4 (knownBool case4) 46 node4S1569 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1567 (.cons node4P1568 (.nil)))

def node4S1570 : Prefix := ⟨[254,246,182,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1570 : check case4 (knownBool case4) 45 node4S1570 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafef6b696948404,35,12,5⟩) (by decide +kernel) rfl)

def node4S1571 : Prefix := ⟨[230,246,182,150,148,132,4],[218,250,234,170,171,139,11],243⟩
theorem node4P1571 : check case4 (knownBool case4) 44 node4S1571 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1572 : Prefix := ⟨[230,246,182,150,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P1572 : check case4 (knownBool case4) 45 node4S1572 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1571 (.nil))

def node4S1573 : Prefix := ⟨[246,182,150,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P1573 : check case4 (knownBool case4) 46 node4S1573 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1570 (.cons node4P1572 (.nil)))

def node4S1574 : Prefix := ⟨[246,182,150,148,132,4],[234,170,171,139,11],243⟩
theorem node4P1574 : check case4 (knownBool case4) 47 node4S1574 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1563 (.cons node4P1566 (.cons node4P1569 (.cons node4P1573 (.nil)))))

def node4S1575 : Prefix := ⟨[182,150,148,132,4],[234,170,171,139,11],243⟩
theorem node4P1575 : check case4 (knownBool case4) 48 node4S1575 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1574 (.nil))

def node4S1576 : Prefix := ⟨[182,150,148,132,4],[170,171,139,11],179⟩
theorem node4P1576 : check case4 (knownBool case4) 49 node4S1576 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P1551 (.cons node4P1575 (.nil)))

def node4S1577 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,250,186,170,171,139,11],255⟩
theorem node4P1577 : check case4 (knownBool case4) 42 node4S1577 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1578 : Prefix := ⟨[221,223,215,214,150,148,132,4],[238,254,250,186,170,171,139,11],255⟩
theorem node4P1578 : check case4 (knownBool case4) 42 node4S1578 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1579 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P1579 : check case4 (knownBool case4) 43 node4S1579 = true :=
  branchNode (fuel := 42) (xs := [252,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1577 (.cons node4P1578 (.nil)))

def node4S1580 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P1580 : check case4 (knownBool case4) 43 node4S1580 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeffdfd7d696948404,35,5,3⟩) (by decide +kernel) rfl)

def node4S1581 : Prefix := ⟨[223,215,214,150,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P1581 : check case4 (knownBool case4) 44 node4S1581 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1579 (.cons node4P1580 (.nil)))

def node4S1582 : Prefix := ⟨[221,223,215,214,150,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P1582 : check case4 (knownBool case4) 43 node4S1582 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1583 : Prefix := ⟨[255,223,215,214,150,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P1583 : check case4 (knownBool case4) 43 node4S1583 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1584 : Prefix := ⟨[223,215,214,150,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P1584 : check case4 (knownBool case4) 44 node4S1584 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1582 (.cons node4P1583 (.nil)))

def node4S1585 : Prefix := ⟨[223,215,214,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1585 : check case4 (knownBool case4) 45 node4S1585 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1581 (.cons node4P1584 (.nil)))

def node4S1586 : Prefix := ⟨[215,214,150,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P1586 : check case4 (knownBool case4) 46 node4S1586 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1585 (.nil))

def node4S1587 : Prefix := ⟨[215,214,150,148,132,4],[186,170,171,139,11],243⟩
theorem node4P1587 : check case4 (knownBool case4) 47 node4S1587 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1586 (.nil))

def node4S1588 : Prefix := ⟨[218,210,214,150,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P1588 : check case4 (knownBool case4) 45 node4S1588 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadad2d696948404,35,6,2⟩) (by decide +kernel) rfl)

def node4S1589 : Prefix := ⟨[210,214,150,148,132,4],[250,186,170,171,139,11],247⟩
theorem node4P1589 : check case4 (knownBool case4) 46 node4S1589 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1588 (.nil))

def node4S1590 : Prefix := ⟨[210,214,150,148,132,4],[186,170,171,139,11],247⟩
theorem node4P1590 : check case4 (knownBool case4) 47 node4S1590 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1589 (.nil))

def node4S1591 : Prefix := ⟨[223,222,214,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1591 : check case4 (knownBool case4) 45 node4S1591 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1592 : Prefix := ⟨[218,222,214,150,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P1592 : check case4 (knownBool case4) 45 node4S1592 = true :=
  acceptNode (p := [4,132,148,150,214,222,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadaded696948404,35,7,4⟩) (by decide +kernel) rfl)

def node4S1593 : Prefix := ⟨[254,222,214,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1593 : check case4 (knownBool case4) 45 node4S1593 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeded696948404,35,7,5⟩) (by decide +kernel) rfl)

def node4S1594 : Prefix := ⟨[222,214,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1594 : check case4 (knownBool case4) 46 node4S1594 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1591 (.cons node4P1592 (.cons node4P1593 (.nil))))

def node4S1595 : Prefix := ⟨[222,214,150,148,132,4],[186,170,171,139,11],251⟩
theorem node4P1595 : check case4 (knownBool case4) 47 node4S1595 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1594 (.nil))

def node4S1596 : Prefix := ⟨[254,246,214,150,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P1596 : check case4 (knownBool case4) 45 node4S1596 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafef6d696948404,35,8,10⟩) (by decide +kernel) rfl)

def node4S1597 : Prefix := ⟨[230,246,214,150,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P1597 : check case4 (knownBool case4) 45 node4S1597 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1598 : Prefix := ⟨[246,214,150,148,132,4],[250,186,170,171,139,11],243⟩
theorem node4P1598 : check case4 (knownBool case4) 46 node4S1598 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1596 (.cons node4P1597 (.nil)))

def node4S1599 : Prefix := ⟨[246,214,150,148,132,4],[186,170,171,139,11],243⟩
theorem node4P1599 : check case4 (knownBool case4) 47 node4S1599 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1598 (.nil))

def node4S1600 : Prefix := ⟨[214,150,148,132,4],[186,170,171,139,11],243⟩
theorem node4P1600 : check case4 (knownBool case4) 48 node4S1600 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1587 (.cons node4P1590 (.cons node4P1595 (.cons node4P1599 (.nil)))))

def node4S1601 : Prefix := ⟨[221,223,215,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1601 : check case4 (knownBool case4) 42 node4S1601 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1602 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1602 : check case4 (knownBool case4) 42 node4S1602 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1603 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1603 : check case4 (knownBool case4) 43 node4S1603 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1601 (.cons node4P1602 (.nil)))

def node4S1604 : Prefix := ⟨[255,223,215,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1604 : check case4 (knownBool case4) 42 node4S1604 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1605 : Prefix := ⟨[254,255,223,215,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1605 : check case4 (knownBool case4) 41 node4S1605 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcfeffdfd7d696948404,35,5,4⟩) (by decide +kernel) rfl)

def node4S1606 : Prefix := ⟨[255,223,215,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1606 : check case4 (knownBool case4) 42 node4S1606 = true :=
  branchNode (fuel := 41) (xs := [254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1605 (.nil))

def node4S1607 : Prefix := ⟨[255,223,215,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1607 : check case4 (knownBool case4) 43 node4S1607 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1604 (.cons node4P1606 (.nil)))

def node4S1608 : Prefix := ⟨[223,215,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1608 : check case4 (knownBool case4) 44 node4S1608 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1603 (.cons node4P1607 (.nil)))

def node4S1609 : Prefix := ⟨[223,215,214,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1609 : check case4 (knownBool case4) 45 node4S1609 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1608 (.nil))

def node4S1610 : Prefix := ⟨[215,214,150,148,132,4],[232,234,170,171,139,11],243⟩
theorem node4P1610 : check case4 (knownBool case4) 46 node4S1610 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1609 (.nil))

def node4S1611 : Prefix := ⟨[221,223,215,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1611 : check case4 (knownBool case4) 42 node4S1611 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1612 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1612 : check case4 (knownBool case4) 42 node4S1612 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1613 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1613 : check case4 (knownBool case4) 43 node4S1613 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1611 (.cons node4P1612 (.nil)))

def node4S1614 : Prefix := ⟨[255,223,215,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1614 : check case4 (knownBool case4) 42 node4S1614 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1615 : Prefix := ⟨[255,223,215,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1615 : check case4 (knownBool case4) 42 node4S1615 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1616 : Prefix := ⟨[255,223,215,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1616 : check case4 (knownBool case4) 43 node4S1616 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1614 (.cons node4P1615 (.nil)))

def node4S1617 : Prefix := ⟨[223,215,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1617 : check case4 (knownBool case4) 44 node4S1617 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1613 (.cons node4P1616 (.nil)))

def node4S1618 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,238,234,170,171,139,11],255⟩
theorem node4P1618 : check case4 (knownBool case4) 42 node4S1618 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1619 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P1619 : check case4 (knownBool case4) 43 node4S1619 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1618 (.nil))

def node4S1620 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P1620 : check case4 (knownBool case4) 43 node4S1620 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeffdfd7d696948404,35,5,5⟩) (by decide +kernel) rfl)

def node4S1621 : Prefix := ⟨[223,215,214,150,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P1621 : check case4 (knownBool case4) 44 node4S1621 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1619 (.cons node4P1620 (.nil)))

def node4S1622 : Prefix := ⟨[223,215,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1622 : check case4 (knownBool case4) 45 node4S1622 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1617 (.cons node4P1621 (.nil)))

def node4S1623 : Prefix := ⟨[215,214,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1623 : check case4 (knownBool case4) 46 node4S1623 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1622 (.nil))

def node4S1624 : Prefix := ⟨[223,215,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1624 : check case4 (knownBool case4) 45 node4S1624 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1625 : Prefix := ⟨[215,214,150,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P1625 : check case4 (knownBool case4) 46 node4S1625 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1624 (.nil))

def node4S1626 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,250,234,170,171,139,11],255⟩
theorem node4P1626 : check case4 (knownBool case4) 42 node4S1626 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1627 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P1627 : check case4 (knownBool case4) 43 node4S1627 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1626 (.nil))

def node4S1628 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P1628 : check case4 (knownBool case4) 43 node4S1628 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeffdfd7d696948404,35,5,6⟩) (by decide +kernel) rfl)

def node4S1629 : Prefix := ⟨[223,215,214,150,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P1629 : check case4 (knownBool case4) 44 node4S1629 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1627 (.cons node4P1628 (.nil)))

def node4S1630 : Prefix := ⟨[221,223,215,214,150,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P1630 : check case4 (knownBool case4) 43 node4S1630 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1631 : Prefix := ⟨[255,223,215,214,150,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P1631 : check case4 (knownBool case4) 43 node4S1631 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1632 : Prefix := ⟨[223,215,214,150,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P1632 : check case4 (knownBool case4) 44 node4S1632 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1630 (.cons node4P1631 (.nil)))

def node4S1633 : Prefix := ⟨[223,215,214,150,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P1633 : check case4 (knownBool case4) 45 node4S1633 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1629 (.cons node4P1632 (.nil)))

def node4S1634 : Prefix := ⟨[215,214,150,148,132,4],[250,234,170,171,139,11],243⟩
theorem node4P1634 : check case4 (knownBool case4) 46 node4S1634 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1633 (.nil))

def node4S1635 : Prefix := ⟨[215,214,150,148,132,4],[234,170,171,139,11],243⟩
theorem node4P1635 : check case4 (knownBool case4) 47 node4S1635 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1610 (.cons node4P1623 (.cons node4P1625 (.cons node4P1634 (.nil)))))

def node4S1636 : Prefix := ⟨[216,218,210,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1636 : check case4 (knownBool case4) 42 node4S1636 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1637 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1637 : check case4 (knownBool case4) 42 node4S1637 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1638 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1638 : check case4 (knownBool case4) 43 node4S1638 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1636 (.cons node4P1637 (.nil)))

def node4S1639 : Prefix := ⟨[218,210,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1639 : check case4 (knownBool case4) 44 node4S1639 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1638 (.nil))

def node4S1640 : Prefix := ⟨[218,210,214,150,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P1640 : check case4 (knownBool case4) 45 node4S1640 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1639 (.nil))

def node4S1641 : Prefix := ⟨[210,214,150,148,132,4],[232,234,170,171,139,11],247⟩
theorem node4P1641 : check case4 (knownBool case4) 46 node4S1641 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1640 (.nil))

def node4S1642 : Prefix := ⟨[216,218,210,214,150,148,132,4],[237,236,238,234,170,171,139,11],255⟩
theorem node4P1642 : check case4 (knownBool case4) 42 node4S1642 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1643 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,238,234,170,171,139,11],255⟩
theorem node4P1643 : check case4 (knownBool case4) 42 node4S1643 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1644 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1644 : check case4 (knownBool case4) 43 node4S1644 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1642 (.cons node4P1643 (.nil)))

def node4S1645 : Prefix := ⟨[218,210,214,150,148,132,4],[236,238,234,170,171,139,11],255⟩
theorem node4P1645 : check case4 (knownBool case4) 44 node4S1645 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1644 (.nil))

def node4S1646 : Prefix := ⟨[216,218,210,214,150,148,132,4],[255,254,238,234,170,171,139,11],255⟩
theorem node4P1646 : check case4 (knownBool case4) 42 node4S1646 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1647 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,238,234,170,171,139,11],255⟩
theorem node4P1647 : check case4 (knownBool case4) 42 node4S1647 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1648 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P1648 : check case4 (knownBool case4) 43 node4S1648 = true :=
  branchNode (fuel := 42) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1646 (.cons node4P1647 (.nil)))

def node4S1649 : Prefix := ⟨[218,210,214,150,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P1649 : check case4 (knownBool case4) 44 node4S1649 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1648 (.nil))

def node4S1650 : Prefix := ⟨[218,210,214,150,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P1650 : check case4 (knownBool case4) 45 node4S1650 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1645 (.cons node4P1649 (.nil)))

def node4S1651 : Prefix := ⟨[210,214,150,148,132,4],[238,234,170,171,139,11],247⟩
theorem node4P1651 : check case4 (knownBool case4) 46 node4S1651 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1650 (.nil))

def node4S1652 : Prefix := ⟨[218,210,214,150,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P1652 : check case4 (knownBool case4) 45 node4S1652 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1653 : Prefix := ⟨[210,214,150,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P1653 : check case4 (knownBool case4) 46 node4S1653 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1652 (.nil))

def node4S1654 : Prefix := ⟨[218,210,214,150,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P1654 : check case4 (knownBool case4) 45 node4S1654 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadad2d696948404,35,6,3⟩) (by decide +kernel) rfl)

def node4S1655 : Prefix := ⟨[210,214,150,148,132,4],[250,234,170,171,139,11],247⟩
theorem node4P1655 : check case4 (knownBool case4) 46 node4S1655 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1654 (.nil))

def node4S1656 : Prefix := ⟨[210,214,150,148,132,4],[234,170,171,139,11],247⟩
theorem node4P1656 : check case4 (knownBool case4) 47 node4S1656 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1641 (.cons node4P1651 (.cons node4P1653 (.cons node4P1655 (.nil)))))

def node4S1657 : Prefix := ⟨[221,223,222,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1657 : check case4 (knownBool case4) 42 node4S1657 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1658 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1658 : check case4 (knownBool case4) 42 node4S1658 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1659 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1659 : check case4 (knownBool case4) 43 node4S1659 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1657 (.cons node4P1658 (.nil)))

def node4S1660 : Prefix := ⟨[255,223,222,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1660 : check case4 (knownBool case4) 42 node4S1660 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1661 : Prefix := ⟨[255,223,222,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1661 : check case4 (knownBool case4) 42 node4S1661 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1662 : Prefix := ⟨[255,223,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1662 : check case4 (knownBool case4) 43 node4S1662 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1660 (.cons node4P1661 (.nil)))

def node4S1663 : Prefix := ⟨[223,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1663 : check case4 (knownBool case4) 44 node4S1663 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1659 (.cons node4P1662 (.nil)))

def node4S1664 : Prefix := ⟨[223,222,214,150,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P1664 : check case4 (knownBool case4) 45 node4S1664 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1663 (.nil))

def node4S1665 : Prefix := ⟨[216,218,222,214,150,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P1665 : check case4 (knownBool case4) 42 node4S1665 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1666 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,232,234,170,171,139,11],255⟩
theorem node4P1666 : check case4 (knownBool case4) 42 node4S1666 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1667 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1667 : check case4 (knownBool case4) 43 node4S1667 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1665 (.cons node4P1666 (.nil)))

def node4S1668 : Prefix := ⟨[218,222,214,150,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P1668 : check case4 (knownBool case4) 44 node4S1668 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1667 (.nil))

def node4S1669 : Prefix := ⟨[218,222,214,150,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P1669 : check case4 (knownBool case4) 45 node4S1669 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1668 (.nil))

end CoreTileLean.Enumeration

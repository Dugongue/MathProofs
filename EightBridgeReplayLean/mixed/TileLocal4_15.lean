import TileLocal4_14

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1970 : Prefix := ⟨[254,252,188,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1970 : check case4 (knownBool case4) 45 node4S1970 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1971 : Prefix := ⟨[236,252,188,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1971 : check case4 (knownBool case4) 45 node4S1971 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcbc9c948404,36,10,0⟩) (by decide +kernel) rfl)

def node4S1972 : Prefix := ⟨[252,188,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1972 : check case4 (knownBool case4) 46 node4S1972 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1970 (.cons node4P1971 (.nil)))

def node4S1973 : Prefix := ⟨[254,252,188,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1973 : check case4 (knownBool case4) 45 node4S1973 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefefcbc9c948404,36,11,0⟩) (by decide +kernel) rfl)

def node4S1974 : Prefix := ⟨[236,252,188,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P1974 : check case4 (knownBool case4) 45 node4S1974 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeeecfcbc9c948404,36,10,1⟩) (by decide +kernel) rfl)

def node4S1975 : Prefix := ⟨[252,188,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P1975 : check case4 (knownBool case4) 46 node4S1975 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1973 (.cons node4P1974 (.nil)))

def node4S1976 : Prefix := ⟨[246,254,252,188,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P1976 : check case4 (knownBool case4) 43 node4S1976 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fefcbc9c948404,34,3,4⟩) (by decide +kernel) rfl)

def node4S1977 : Prefix := ⟨[223,222,254,252,188,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P1977 : check case4 (knownBool case4) 41 node4S1977 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1978 : Prefix := ⟨[222,254,252,188,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P1978 : check case4 (knownBool case4) 42 node4S1978 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1977 (.nil))

def node4S1979 : Prefix := ⟨[222,254,252,188,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P1979 : check case4 (knownBool case4) 43 node4S1979 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P1978 (.nil))

def node4S1980 : Prefix := ⟨[254,252,188,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P1980 : check case4 (knownBool case4) 44 node4S1980 = true :=
  branchNode (fuel := 43) (xs := [246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1976 (.cons node4P1979 (.nil)))

def node4S1981 : Prefix := ⟨[254,252,188,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1981 : check case4 (knownBool case4) 45 node4S1981 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1980 (.nil))

def node4S1982 : Prefix := ⟨[236,252,188,156,148,132,4],[230,226,234,235,171,139,11],253⟩
theorem node4P1982 : check case4 (knownBool case4) 44 node4S1982 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1983 : Prefix := ⟨[236,252,188,156,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P1983 : check case4 (knownBool case4) 45 node4S1983 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1982 (.nil))

def node4S1984 : Prefix := ⟨[252,188,156,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P1984 : check case4 (knownBool case4) 46 node4S1984 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1981 (.cons node4P1983 (.nil)))

def node4S1985 : Prefix := ⟨[254,252,188,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1985 : check case4 (knownBool case4) 45 node4S1985 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafefcbc9c948404,36,11,1⟩) (by decide +kernel) rfl)

def node4S1986 : Prefix := ⟨[236,252,188,156,148,132,4],[218,250,234,235,171,139,11],249⟩
theorem node4P1986 : check case4 (knownBool case4) 44 node4S1986 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1987 : Prefix := ⟨[236,252,188,156,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P1987 : check case4 (knownBool case4) 45 node4S1987 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1986 (.nil))

def node4S1988 : Prefix := ⟨[252,188,156,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P1988 : check case4 (knownBool case4) 46 node4S1988 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1985 (.cons node4P1987 (.nil)))

def node4S1989 : Prefix := ⟨[252,188,156,148,132,4],[234,235,171,139,11],249⟩
theorem node4P1989 : check case4 (knownBool case4) 47 node4S1989 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1972 (.cons node4P1975 (.cons node4P1984 (.cons node4P1988 (.nil)))))

def node4S1990 : Prefix := ⟨[188,156,148,132,4],[234,235,171,139,11],249⟩
theorem node4P1990 : check case4 (knownBool case4) 48 node4S1990 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1989 (.nil))

def node4S1991 : Prefix := ⟨[254,252,188,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1991 : check case4 (knownBool case4) 45 node4S1991 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefcbc9c948404,36,11,2⟩) (by decide +kernel) rfl)

def node4S1992 : Prefix := ⟨[236,252,188,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P1992 : check case4 (knownBool case4) 45 node4S1992 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeeecfcbc9c948404,36,10,2⟩) (by decide +kernel) rfl)

def node4S1993 : Prefix := ⟨[252,188,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P1993 : check case4 (knownBool case4) 46 node4S1993 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1991 (.cons node4P1992 (.nil)))

def node4S1994 : Prefix := ⟨[254,252,188,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1994 : check case4 (knownBool case4) 45 node4S1994 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1995 : Prefix := ⟨[236,252,188,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1995 : check case4 (knownBool case4) 45 node4S1995 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcbc9c948404,36,10,3⟩) (by decide +kernel) rfl)

def node4S1996 : Prefix := ⟨[252,188,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1996 : check case4 (knownBool case4) 46 node4S1996 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1994 (.cons node4P1995 (.nil)))

def node4S1997 : Prefix := ⟨[246,254,252,188,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P1997 : check case4 (knownBool case4) 43 node4S1997 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fefcbc9c948404,34,4,4⟩) (by decide +kernel) rfl)

def node4S1998 : Prefix := ⟨[218,222,254,252,188,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P1998 : check case4 (knownBool case4) 41 node4S1998 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1999 : Prefix := ⟨[222,254,252,188,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P1999 : check case4 (knownBool case4) 42 node4S1999 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1998 (.nil))

def node4S2000 : Prefix := ⟨[222,254,252,188,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2000 : check case4 (knownBool case4) 43 node4S2000 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1999 (.nil))

def node4S2001 : Prefix := ⟨[254,252,188,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2001 : check case4 (knownBool case4) 44 node4S2001 = true :=
  branchNode (fuel := 43) (xs := [246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1997 (.cons node4P2000 (.nil)))

def node4S2002 : Prefix := ⟨[254,252,188,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2002 : check case4 (knownBool case4) 45 node4S2002 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2001 (.nil))

def node4S2003 : Prefix := ⟨[236,252,188,156,148,132,4],[230,231,239,235,171,139,11],253⟩
theorem node4P2003 : check case4 (knownBool case4) 44 node4S2003 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2004 : Prefix := ⟨[236,252,188,156,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P2004 : check case4 (knownBool case4) 45 node4S2004 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2003 (.nil))

def node4S2005 : Prefix := ⟨[252,188,156,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P2005 : check case4 (knownBool case4) 46 node4S2005 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2002 (.cons node4P2004 (.nil)))

def node4S2006 : Prefix := ⟨[254,252,188,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2006 : check case4 (knownBool case4) 45 node4S2006 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefcbc9c948404,36,11,3⟩) (by decide +kernel) rfl)

def node4S2007 : Prefix := ⟨[236,252,188,156,148,132,4],[223,255,239,235,171,139,11],252⟩
theorem node4P2007 : check case4 (knownBool case4) 44 node4S2007 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2008 : Prefix := ⟨[236,252,188,156,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P2008 : check case4 (knownBool case4) 45 node4S2008 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2007 (.nil))

def node4S2009 : Prefix := ⟨[252,188,156,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P2009 : check case4 (knownBool case4) 46 node4S2009 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2006 (.cons node4P2008 (.nil)))

def node4S2010 : Prefix := ⟨[252,188,156,148,132,4],[239,235,171,139,11],252⟩
theorem node4P2010 : check case4 (knownBool case4) 47 node4S2010 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1993 (.cons node4P1996 (.cons node4P2005 (.cons node4P2009 (.nil)))))

def node4S2011 : Prefix := ⟨[188,156,148,132,4],[239,235,171,139,11],252⟩
theorem node4P2011 : check case4 (knownBool case4) 48 node4S2011 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2010 (.nil))

def node4S2012 : Prefix := ⟨[188,156,148,132,4],[235,171,139,11],248⟩
theorem node4P2012 : check case4 (knownBool case4) 49 node4S2012 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1990 (.cons node4P2011 (.nil)))

def node4S2013 : Prefix := ⟨[223,221,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2013 : check case4 (knownBool case4) 45 node4S2013 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2014 : Prefix := ⟨[221,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2014 : check case4 (knownBool case4) 46 node4S2014 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2013 (.nil))

def node4S2015 : Prefix := ⟨[215,223,221,220,156,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P2015 : check case4 (knownBool case4) 42 node4S2015 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2016 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,238,234,235,171,139,11],255⟩
theorem node4P2016 : check case4 (knownBool case4) 42 node4S2016 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2017 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2017 : check case4 (knownBool case4) 43 node4S2017 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2015 (.cons node4P2016 (.nil)))

def node4S2018 : Prefix := ⟨[223,221,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2018 : check case4 (knownBool case4) 44 node4S2018 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2017 (.nil))

def node4S2019 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,238,234,235,171,139,11],255⟩
theorem node4P2019 : check case4 (knownBool case4) 42 node4S2019 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2020 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P2020 : check case4 (knownBool case4) 43 node4S2020 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2019 (.nil))

def node4S2021 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P2021 : check case4 (knownBool case4) 43 node4S2021 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeffdfdddc9c948404,36,2,1⟩) (by decide +kernel) rfl)

def node4S2022 : Prefix := ⟨[223,221,220,156,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P2022 : check case4 (knownBool case4) 44 node4S2022 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2020 (.cons node4P2021 (.nil)))

def node4S2023 : Prefix := ⟨[223,221,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2023 : check case4 (knownBool case4) 45 node4S2023 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2018 (.cons node4P2022 (.nil)))

def node4S2024 : Prefix := ⟨[221,220,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P2024 : check case4 (knownBool case4) 46 node4S2024 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2023 (.nil))

def node4S2025 : Prefix := ⟨[215,223,221,220,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P2025 : check case4 (knownBool case4) 42 node4S2025 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2026 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,226,234,235,171,139,11],255⟩
theorem node4P2026 : check case4 (knownBool case4) 42 node4S2026 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2027 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2027 : check case4 (knownBool case4) 43 node4S2027 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2025 (.cons node4P2026 (.nil)))

def node4S2028 : Prefix := ⟨[223,221,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2028 : check case4 (knownBool case4) 44 node4S2028 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2027 (.nil))

def node4S2029 : Prefix := ⟨[223,221,220,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P2029 : check case4 (knownBool case4) 45 node4S2029 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2028 (.nil))

def node4S2030 : Prefix := ⟨[221,220,156,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P2030 : check case4 (knownBool case4) 46 node4S2030 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2029 (.nil))

def node4S2031 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,250,234,235,171,139,11],255⟩
theorem node4P2031 : check case4 (knownBool case4) 42 node4S2031 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2032 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P2032 : check case4 (knownBool case4) 43 node4S2032 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2031 (.nil))

def node4S2033 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P2033 : check case4 (knownBool case4) 43 node4S2033 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeffdfdddc9c948404,36,2,2⟩) (by decide +kernel) rfl)

def node4S2034 : Prefix := ⟨[223,221,220,156,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P2034 : check case4 (knownBool case4) 44 node4S2034 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2032 (.cons node4P2033 (.nil)))

def node4S2035 : Prefix := ⟨[215,223,221,220,156,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P2035 : check case4 (knownBool case4) 43 node4S2035 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2036 : Prefix := ⟨[223,221,220,156,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P2036 : check case4 (knownBool case4) 44 node4S2036 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2035 (.nil))

def node4S2037 : Prefix := ⟨[223,221,220,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P2037 : check case4 (knownBool case4) 45 node4S2037 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2034 (.cons node4P2036 (.nil)))

def node4S2038 : Prefix := ⟨[221,220,156,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P2038 : check case4 (knownBool case4) 46 node4S2038 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2037 (.nil))

def node4S2039 : Prefix := ⟨[221,220,156,148,132,4],[234,235,171,139,11],249⟩
theorem node4P2039 : check case4 (knownBool case4) 47 node4S2039 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2014 (.cons node4P2024 (.cons node4P2030 (.cons node4P2038 (.nil)))))

def node4S2040 : Prefix := ⟨[223,222,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2040 : check case4 (knownBool case4) 45 node4S2040 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2041 : Prefix := ⟨[218,222,220,156,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P2041 : check case4 (knownBool case4) 45 node4S2041 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2042 : Prefix := ⟨[246,254,222,220,156,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P2042 : check case4 (knownBool case4) 42 node4S2042 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2043 : Prefix := ⟨[246,254,222,220,156,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P2043 : check case4 (knownBool case4) 43 node4S2043 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P2042 (.nil))

def node4S2044 : Prefix := ⟨[254,222,220,156,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P2044 : check case4 (knownBool case4) 44 node4S2044 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2043 (.nil))

def node4S2045 : Prefix := ⟨[254,222,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2045 : check case4 (knownBool case4) 45 node4S2045 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2044 (.nil))

def node4S2046 : Prefix := ⟨[222,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2046 : check case4 (knownBool case4) 46 node4S2046 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2040 (.cons node4P2041 (.cons node4P2045 (.nil))))

def node4S2047 : Prefix := ⟨[215,223,222,220,156,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P2047 : check case4 (knownBool case4) 42 node4S2047 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2048 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,238,234,235,171,139,11],255⟩
theorem node4P2048 : check case4 (knownBool case4) 42 node4S2048 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2049 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2049 : check case4 (knownBool case4) 43 node4S2049 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2047 (.cons node4P2048 (.nil)))

def node4S2050 : Prefix := ⟨[223,222,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2050 : check case4 (knownBool case4) 44 node4S2050 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2049 (.nil))

def node4S2051 : Prefix := ⟨[223,222,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2051 : check case4 (knownBool case4) 45 node4S2051 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2050 (.nil))

def node4S2052 : Prefix := ⟨[210,218,222,220,156,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P2052 : check case4 (knownBool case4) 42 node4S2052 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2053 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,238,234,235,171,139,11],255⟩
theorem node4P2053 : check case4 (knownBool case4) 42 node4S2053 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2054 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2054 : check case4 (knownBool case4) 43 node4S2054 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2052 (.cons node4P2053 (.nil)))

def node4S2055 : Prefix := ⟨[218,222,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2055 : check case4 (knownBool case4) 44 node4S2055 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2054 (.nil))

def node4S2056 : Prefix := ⟨[218,222,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2056 : check case4 (knownBool case4) 45 node4S2056 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2055 (.nil))

def node4S2057 : Prefix := ⟨[254,222,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2057 : check case4 (knownBool case4) 45 node4S2057 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefededc9c948404,36,8,2⟩) (by decide +kernel) rfl)

def node4S2058 : Prefix := ⟨[222,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2058 : check case4 (knownBool case4) 46 node4S2058 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2051 (.cons node4P2056 (.cons node4P2057 (.nil))))

def node4S2059 : Prefix := ⟨[215,223,222,220,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P2059 : check case4 (knownBool case4) 42 node4S2059 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2060 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,226,234,235,171,139,11],255⟩
theorem node4P2060 : check case4 (knownBool case4) 42 node4S2060 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2061 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2061 : check case4 (knownBool case4) 43 node4S2061 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2059 (.cons node4P2060 (.nil)))

def node4S2062 : Prefix := ⟨[223,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2062 : check case4 (knownBool case4) 44 node4S2062 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2061 (.nil))

def node4S2063 : Prefix := ⟨[223,222,220,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P2063 : check case4 (knownBool case4) 45 node4S2063 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2062 (.nil))

def node4S2064 : Prefix := ⟨[210,218,222,220,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P2064 : check case4 (knownBool case4) 42 node4S2064 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2065 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,226,234,235,171,139,11],255⟩
theorem node4P2065 : check case4 (knownBool case4) 42 node4S2065 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2066 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2066 : check case4 (knownBool case4) 43 node4S2066 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2064 (.cons node4P2065 (.nil)))

def node4S2067 : Prefix := ⟨[218,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2067 : check case4 (knownBool case4) 44 node4S2067 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2066 (.nil))

def node4S2068 : Prefix := ⟨[218,222,220,156,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P2068 : check case4 (knownBool case4) 45 node4S2068 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2067 (.nil))

def node4S2069 : Prefix := ⟨[246,254,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2069 : check case4 (knownBool case4) 43 node4S2069 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fededc9c948404,35,0,2⟩) (by decide +kernel) rfl)

def node4S2070 : Prefix := ⟨[254,222,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2070 : check case4 (knownBool case4) 44 node4S2070 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2069 (.nil))

def node4S2071 : Prefix := ⟨[254,222,220,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P2071 : check case4 (knownBool case4) 45 node4S2071 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2070 (.nil))

def node4S2072 : Prefix := ⟨[222,220,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P2072 : check case4 (knownBool case4) 46 node4S2072 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2063 (.cons node4P2068 (.cons node4P2071 (.nil))))

def node4S2073 : Prefix := ⟨[223,222,220,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P2073 : check case4 (knownBool case4) 45 node4S2073 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2074 : Prefix := ⟨[218,222,220,156,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P2074 : check case4 (knownBool case4) 45 node4S2074 = true :=
  acceptNode (p := [4,132,148,156,220,222,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadadedc9c948404,36,3,1⟩) (by decide +kernel) rfl)

def node4S2075 : Prefix := ⟨[254,222,220,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P2075 : check case4 (knownBool case4) 45 node4S2075 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafededc9c948404,36,4,1⟩) (by decide +kernel) rfl)

def node4S2076 : Prefix := ⟨[222,220,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P2076 : check case4 (knownBool case4) 46 node4S2076 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2073 (.cons node4P2074 (.cons node4P2075 (.nil))))

def node4S2077 : Prefix := ⟨[222,220,156,148,132,4],[234,235,171,139,11],251⟩
theorem node4P2077 : check case4 (knownBool case4) 47 node4S2077 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2046 (.cons node4P2058 (.cons node4P2072 (.cons node4P2076 (.nil)))))

def node4S2078 : Prefix := ⟨[218,216,220,156,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P2078 : check case4 (knownBool case4) 45 node4S2078 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2079 : Prefix := ⟨[216,220,156,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P2079 : check case4 (knownBool case4) 46 node4S2079 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2078 (.nil))

def node4S2080 : Prefix := ⟨[210,218,216,220,156,148,132,4],[231,230,238,234,235,171,139,11],255⟩
theorem node4P2080 : check case4 (knownBool case4) 42 node4S2080 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2081 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,238,234,235,171,139,11],255⟩
theorem node4P2081 : check case4 (knownBool case4) 42 node4S2081 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2082 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2082 : check case4 (knownBool case4) 43 node4S2082 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2080 (.cons node4P2081 (.nil)))

def node4S2083 : Prefix := ⟨[218,216,220,156,148,132,4],[230,238,234,235,171,139,11],255⟩
theorem node4P2083 : check case4 (knownBool case4) 44 node4S2083 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2082 (.nil))

def node4S2084 : Prefix := ⟨[210,218,216,220,156,148,132,4],[255,254,238,234,235,171,139,11],255⟩
theorem node4P2084 : check case4 (knownBool case4) 42 node4S2084 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2085 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,238,234,235,171,139,11],255⟩
theorem node4P2085 : check case4 (knownBool case4) 42 node4S2085 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2086 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P2086 : check case4 (knownBool case4) 43 node4S2086 = true :=
  branchNode (fuel := 42) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2084 (.cons node4P2085 (.nil)))

def node4S2087 : Prefix := ⟨[218,216,220,156,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P2087 : check case4 (knownBool case4) 44 node4S2087 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2086 (.nil))

def node4S2088 : Prefix := ⟨[218,216,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2088 : check case4 (knownBool case4) 45 node4S2088 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2083 (.cons node4P2087 (.nil)))

def node4S2089 : Prefix := ⟨[216,220,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P2089 : check case4 (knownBool case4) 46 node4S2089 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2088 (.nil))

def node4S2090 : Prefix := ⟨[210,218,216,220,156,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P2090 : check case4 (knownBool case4) 42 node4S2090 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2091 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,226,234,235,171,139,11],255⟩
theorem node4P2091 : check case4 (knownBool case4) 42 node4S2091 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2092 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2092 : check case4 (knownBool case4) 43 node4S2092 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2090 (.cons node4P2091 (.nil)))

def node4S2093 : Prefix := ⟨[218,216,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2093 : check case4 (knownBool case4) 44 node4S2093 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2092 (.nil))

def node4S2094 : Prefix := ⟨[218,216,220,156,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P2094 : check case4 (knownBool case4) 45 node4S2094 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2093 (.nil))

def node4S2095 : Prefix := ⟨[216,220,156,148,132,4],[226,234,235,171,139,11],253⟩
theorem node4P2095 : check case4 (knownBool case4) 46 node4S2095 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2094 (.nil))

def node4S2096 : Prefix := ⟨[218,216,220,156,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P2096 : check case4 (knownBool case4) 45 node4S2096 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadad8dc9c948404,36,5,1⟩) (by decide +kernel) rfl)

def node4S2097 : Prefix := ⟨[216,220,156,148,132,4],[250,234,235,171,139,11],253⟩
theorem node4P2097 : check case4 (knownBool case4) 46 node4S2097 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2096 (.nil))

def node4S2098 : Prefix := ⟨[216,220,156,148,132,4],[234,235,171,139,11],253⟩
theorem node4P2098 : check case4 (knownBool case4) 47 node4S2098 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2079 (.cons node4P2089 (.cons node4P2095 (.cons node4P2097 (.nil)))))

def node4S2099 : Prefix := ⟨[254,252,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2099 : check case4 (knownBool case4) 45 node4S2099 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2100 : Prefix := ⟨[236,252,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2100 : check case4 (knownBool case4) 45 node4S2100 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcdc9c948404,36,12,0⟩) (by decide +kernel) rfl)

def node4S2101 : Prefix := ⟨[252,220,156,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P2101 : check case4 (knownBool case4) 46 node4S2101 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2099 (.cons node4P2100 (.nil)))

def node4S2102 : Prefix := ⟨[254,252,220,156,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P2102 : check case4 (knownBool case4) 45 node4S2102 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefefcdc9c948404,36,6,2⟩) (by decide +kernel) rfl)

def node4S2103 : Prefix := ⟨[236,252,220,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P2103 : check case4 (knownBool case4) 45 node4S2103 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeeecfcdc9c948404,36,12,1⟩) (by decide +kernel) rfl)

def node4S2104 : Prefix := ⟨[252,220,156,148,132,4],[238,234,235,171,139,11],253⟩
theorem node4P2104 : check case4 (knownBool case4) 46 node4S2104 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2102 (.cons node4P2103 (.nil)))

def node4S2105 : Prefix := ⟨[246,254,252,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2105 : check case4 (knownBool case4) 43 node4S2105 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6fefcdc9c948404,34,3,5⟩) (by decide +kernel) rfl)

def node4S2106 : Prefix := ⟨[254,252,220,156,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P2106 : check case4 (knownBool case4) 44 node4S2106 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2105 (.nil))

def node4S2107 : Prefix := ⟨[254,252,220,156,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P2107 : check case4 (knownBool case4) 45 node4S2107 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2106 (.nil))

def node4S2108 : Prefix := ⟨[236,252,220,156,148,132,4],[230,226,234,235,171,139,11],253⟩
theorem node4P2108 : check case4 (knownBool case4) 44 node4S2108 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2109 : Prefix := ⟨[236,252,220,156,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P2109 : check case4 (knownBool case4) 45 node4S2109 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2108 (.nil))

def node4S2110 : Prefix := ⟨[252,220,156,148,132,4],[226,234,235,171,139,11],249⟩
theorem node4P2110 : check case4 (knownBool case4) 46 node4S2110 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2107 (.cons node4P2109 (.nil)))

def node4S2111 : Prefix := ⟨[254,252,220,156,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P2111 : check case4 (knownBool case4) 45 node4S2111 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafefcdc9c948404,36,6,3⟩) (by decide +kernel) rfl)

def node4S2112 : Prefix := ⟨[236,252,220,156,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P2112 : check case4 (knownBool case4) 45 node4S2112 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2113 : Prefix := ⟨[252,220,156,148,132,4],[250,234,235,171,139,11],249⟩
theorem node4P2113 : check case4 (knownBool case4) 46 node4S2113 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2111 (.cons node4P2112 (.nil)))

def node4S2114 : Prefix := ⟨[252,220,156,148,132,4],[234,235,171,139,11],249⟩
theorem node4P2114 : check case4 (knownBool case4) 47 node4S2114 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2101 (.cons node4P2104 (.cons node4P2110 (.cons node4P2113 (.nil)))))

def node4S2115 : Prefix := ⟨[220,156,148,132,4],[234,235,171,139,11],249⟩
theorem node4P2115 : check case4 (knownBool case4) 48 node4S2115 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2039 (.cons node4P2077 (.cons node4P2098 (.cons node4P2114 (.nil)))))

def node4S2116 : Prefix := ⟨[215,223,221,220,156,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P2116 : check case4 (knownBool case4) 42 node4S2116 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2117 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,238,239,235,171,139,11],255⟩
theorem node4P2117 : check case4 (knownBool case4) 42 node4S2117 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2118 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2118 : check case4 (knownBool case4) 43 node4S2118 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2116 (.cons node4P2117 (.nil)))

def node4S2119 : Prefix := ⟨[223,221,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2119 : check case4 (knownBool case4) 44 node4S2119 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2118 (.nil))

end CoreTileLean.Enumeration

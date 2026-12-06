import TileLocal4_15

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S2120 : Prefix := ⟨[215,223,221,220,156,148,132,4],[250,254,238,239,235,171,139,11],255⟩
theorem node4P2120 : check case4 (knownBool case4) 42 node4S2120 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2121 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,238,239,235,171,139,11],255⟩
theorem node4P2121 : check case4 (knownBool case4) 42 node4S2121 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2122 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P2122 : check case4 (knownBool case4) 43 node4S2122 = true :=
  branchNode (fuel := 42) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2120 (.cons node4P2121 (.nil)))

def node4S2123 : Prefix := ⟨[223,221,220,156,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P2123 : check case4 (knownBool case4) 44 node4S2123 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2122 (.nil))

def node4S2124 : Prefix := ⟨[223,221,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2124 : check case4 (knownBool case4) 45 node4S2124 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2119 (.cons node4P2123 (.nil)))

def node4S2125 : Prefix := ⟨[221,220,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P2125 : check case4 (knownBool case4) 46 node4S2125 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2124 (.nil))

def node4S2126 : Prefix := ⟨[223,221,220,156,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P2126 : check case4 (knownBool case4) 45 node4S2126 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2127 : Prefix := ⟨[221,220,156,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P2127 : check case4 (knownBool case4) 46 node4S2127 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2126 (.nil))

def node4S2128 : Prefix := ⟨[215,223,221,220,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P2128 : check case4 (knownBool case4) 42 node4S2128 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2129 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,231,239,235,171,139,11],255⟩
theorem node4P2129 : check case4 (knownBool case4) 42 node4S2129 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2130 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2130 : check case4 (knownBool case4) 43 node4S2130 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2128 (.cons node4P2129 (.nil)))

def node4S2131 : Prefix := ⟨[223,221,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2131 : check case4 (knownBool case4) 44 node4S2131 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2130 (.nil))

def node4S2132 : Prefix := ⟨[223,221,220,156,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P2132 : check case4 (knownBool case4) 45 node4S2132 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2131 (.nil))

def node4S2133 : Prefix := ⟨[221,220,156,148,132,4],[231,239,235,171,139,11],253⟩
theorem node4P2133 : check case4 (knownBool case4) 46 node4S2133 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2132 (.nil))

def node4S2134 : Prefix := ⟨[223,221,220,156,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P2134 : check case4 (knownBool case4) 45 node4S2134 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfdddc9c948404,36,7,1⟩) (by decide +kernel) rfl)

def node4S2135 : Prefix := ⟨[221,220,156,148,132,4],[255,239,235,171,139,11],253⟩
theorem node4P2135 : check case4 (knownBool case4) 46 node4S2135 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2134 (.nil))

def node4S2136 : Prefix := ⟨[221,220,156,148,132,4],[239,235,171,139,11],253⟩
theorem node4P2136 : check case4 (knownBool case4) 47 node4S2136 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2125 (.cons node4P2127 (.cons node4P2133 (.cons node4P2135 (.nil)))))

def node4S2137 : Prefix := ⟨[215,223,222,220,156,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P2137 : check case4 (knownBool case4) 42 node4S2137 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2138 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,238,239,235,171,139,11],255⟩
theorem node4P2138 : check case4 (knownBool case4) 42 node4S2138 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2139 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2139 : check case4 (knownBool case4) 43 node4S2139 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2137 (.cons node4P2138 (.nil)))

def node4S2140 : Prefix := ⟨[223,222,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2140 : check case4 (knownBool case4) 44 node4S2140 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2139 (.nil))

def node4S2141 : Prefix := ⟨[223,222,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2141 : check case4 (knownBool case4) 45 node4S2141 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2140 (.nil))

def node4S2142 : Prefix := ⟨[210,218,222,220,156,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P2142 : check case4 (knownBool case4) 42 node4S2142 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2143 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,238,239,235,171,139,11],255⟩
theorem node4P2143 : check case4 (knownBool case4) 42 node4S2143 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2144 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2144 : check case4 (knownBool case4) 43 node4S2144 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2142 (.cons node4P2143 (.nil)))

def node4S2145 : Prefix := ⟨[218,222,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2145 : check case4 (knownBool case4) 44 node4S2145 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2144 (.nil))

def node4S2146 : Prefix := ⟨[218,222,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2146 : check case4 (knownBool case4) 45 node4S2146 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2145 (.nil))

def node4S2147 : Prefix := ⟨[254,222,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2147 : check case4 (knownBool case4) 45 node4S2147 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefededc9c948404,36,8,3⟩) (by decide +kernel) rfl)

def node4S2148 : Prefix := ⟨[222,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2148 : check case4 (knownBool case4) 46 node4S2148 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2141 (.cons node4P2146 (.cons node4P2147 (.nil))))

def node4S2149 : Prefix := ⟨[223,222,220,156,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P2149 : check case4 (knownBool case4) 45 node4S2149 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2150 : Prefix := ⟨[218,222,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2150 : check case4 (knownBool case4) 45 node4S2150 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2151 : Prefix := ⟨[246,254,222,220,156,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P2151 : check case4 (knownBool case4) 42 node4S2151 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2152 : Prefix := ⟨[246,254,222,220,156,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P2152 : check case4 (knownBool case4) 43 node4S2152 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P2151 (.nil))

def node4S2153 : Prefix := ⟨[254,222,220,156,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P2153 : check case4 (knownBool case4) 44 node4S2153 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2152 (.nil))

def node4S2154 : Prefix := ⟨[254,222,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2154 : check case4 (knownBool case4) 45 node4S2154 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2153 (.nil))

def node4S2155 : Prefix := ⟨[222,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2155 : check case4 (knownBool case4) 46 node4S2155 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2149 (.cons node4P2150 (.cons node4P2154 (.nil))))

def node4S2156 : Prefix := ⟨[215,223,222,220,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P2156 : check case4 (knownBool case4) 42 node4S2156 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2157 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,231,239,235,171,139,11],255⟩
theorem node4P2157 : check case4 (knownBool case4) 42 node4S2157 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2158 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2158 : check case4 (knownBool case4) 43 node4S2158 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2156 (.cons node4P2157 (.nil)))

def node4S2159 : Prefix := ⟨[223,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2159 : check case4 (knownBool case4) 44 node4S2159 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2158 (.nil))

def node4S2160 : Prefix := ⟨[223,222,220,156,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P2160 : check case4 (knownBool case4) 45 node4S2160 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2159 (.nil))

def node4S2161 : Prefix := ⟨[210,218,222,220,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P2161 : check case4 (knownBool case4) 42 node4S2161 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2162 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,231,239,235,171,139,11],255⟩
theorem node4P2162 : check case4 (knownBool case4) 42 node4S2162 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2163 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2163 : check case4 (knownBool case4) 43 node4S2163 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2161 (.cons node4P2162 (.nil)))

def node4S2164 : Prefix := ⟨[218,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2164 : check case4 (knownBool case4) 44 node4S2164 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2163 (.nil))

def node4S2165 : Prefix := ⟨[218,222,220,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2165 : check case4 (knownBool case4) 45 node4S2165 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2164 (.nil))

def node4S2166 : Prefix := ⟨[246,254,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2166 : check case4 (knownBool case4) 43 node4S2166 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fededc9c948404,35,2,2⟩) (by decide +kernel) rfl)

def node4S2167 : Prefix := ⟨[254,222,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2167 : check case4 (knownBool case4) 44 node4S2167 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2166 (.nil))

def node4S2168 : Prefix := ⟨[254,222,220,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2168 : check case4 (knownBool case4) 45 node4S2168 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2167 (.nil))

def node4S2169 : Prefix := ⟨[222,220,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2169 : check case4 (knownBool case4) 46 node4S2169 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2160 (.cons node4P2165 (.cons node4P2168 (.nil))))

def node4S2170 : Prefix := ⟨[223,222,220,156,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P2170 : check case4 (knownBool case4) 45 node4S2170 = true :=
  acceptNode (p := [4,132,148,156,220,222,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfdedc9c948404,36,8,4⟩) (by decide +kernel) rfl)

def node4S2171 : Prefix := ⟨[218,222,220,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2171 : check case4 (knownBool case4) 45 node4S2171 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2172 : Prefix := ⟨[254,222,220,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2172 : check case4 (knownBool case4) 45 node4S2172 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffededc9c948404,36,8,5⟩) (by decide +kernel) rfl)

def node4S2173 : Prefix := ⟨[222,220,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2173 : check case4 (knownBool case4) 46 node4S2173 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2170 (.cons node4P2171 (.cons node4P2172 (.nil))))

def node4S2174 : Prefix := ⟨[222,220,156,148,132,4],[239,235,171,139,11],254⟩
theorem node4P2174 : check case4 (knownBool case4) 47 node4S2174 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2148 (.cons node4P2155 (.cons node4P2169 (.cons node4P2173 (.nil)))))

def node4S2175 : Prefix := ⟨[210,218,216,220,156,148,132,4],[226,230,238,239,235,171,139,11],255⟩
theorem node4P2175 : check case4 (knownBool case4) 42 node4S2175 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2176 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,238,239,235,171,139,11],255⟩
theorem node4P2176 : check case4 (knownBool case4) 42 node4S2176 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2177 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2177 : check case4 (knownBool case4) 43 node4S2177 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2175 (.cons node4P2176 (.nil)))

def node4S2178 : Prefix := ⟨[218,216,220,156,148,132,4],[230,238,239,235,171,139,11],255⟩
theorem node4P2178 : check case4 (knownBool case4) 44 node4S2178 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2177 (.nil))

def node4S2179 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,238,239,235,171,139,11],255⟩
theorem node4P2179 : check case4 (knownBool case4) 42 node4S2179 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2180 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P2180 : check case4 (knownBool case4) 43 node4S2180 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2179 (.nil))

def node4S2181 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P2181 : check case4 (knownBool case4) 43 node4S2181 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefadad8dc9c948404,36,9,1⟩) (by decide +kernel) rfl)

def node4S2182 : Prefix := ⟨[218,216,220,156,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P2182 : check case4 (knownBool case4) 44 node4S2182 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2180 (.cons node4P2181 (.nil)))

def node4S2183 : Prefix := ⟨[218,216,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2183 : check case4 (knownBool case4) 45 node4S2183 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2178 (.cons node4P2182 (.nil)))

def node4S2184 : Prefix := ⟨[216,220,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P2184 : check case4 (knownBool case4) 46 node4S2184 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2183 (.nil))

def node4S2185 : Prefix := ⟨[218,216,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2185 : check case4 (knownBool case4) 45 node4S2185 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2186 : Prefix := ⟨[216,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2186 : check case4 (knownBool case4) 46 node4S2186 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2185 (.nil))

def node4S2187 : Prefix := ⟨[210,218,216,220,156,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P2187 : check case4 (knownBool case4) 42 node4S2187 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2188 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,231,239,235,171,139,11],255⟩
theorem node4P2188 : check case4 (knownBool case4) 42 node4S2188 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2189 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2189 : check case4 (knownBool case4) 43 node4S2189 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2187 (.cons node4P2188 (.nil)))

def node4S2190 : Prefix := ⟨[218,216,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2190 : check case4 (knownBool case4) 44 node4S2190 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2189 (.nil))

def node4S2191 : Prefix := ⟨[218,216,220,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2191 : check case4 (knownBool case4) 45 node4S2191 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2190 (.nil))

def node4S2192 : Prefix := ⟨[216,220,156,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P2192 : check case4 (knownBool case4) 46 node4S2192 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2191 (.nil))

def node4S2193 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,255,239,235,171,139,11],255⟩
theorem node4P2193 : check case4 (knownBool case4) 42 node4S2193 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2194 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P2194 : check case4 (knownBool case4) 43 node4S2194 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2193 (.nil))

def node4S2195 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P2195 : check case4 (knownBool case4) 43 node4S2195 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefadad8dc9c948404,36,9,2⟩) (by decide +kernel) rfl)

def node4S2196 : Prefix := ⟨[218,216,220,156,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P2196 : check case4 (knownBool case4) 44 node4S2196 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2194 (.cons node4P2195 (.nil)))

def node4S2197 : Prefix := ⟨[210,218,216,220,156,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P2197 : check case4 (knownBool case4) 43 node4S2197 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2198 : Prefix := ⟨[218,216,220,156,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P2198 : check case4 (knownBool case4) 44 node4S2198 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2197 (.nil))

def node4S2199 : Prefix := ⟨[218,216,220,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2199 : check case4 (knownBool case4) 45 node4S2199 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2196 (.cons node4P2198 (.nil)))

def node4S2200 : Prefix := ⟨[216,220,156,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P2200 : check case4 (knownBool case4) 46 node4S2200 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2199 (.nil))

def node4S2201 : Prefix := ⟨[216,220,156,148,132,4],[239,235,171,139,11],252⟩
theorem node4P2201 : check case4 (knownBool case4) 47 node4S2201 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2184 (.cons node4P2186 (.cons node4P2192 (.cons node4P2200 (.nil)))))

def node4S2202 : Prefix := ⟨[254,252,220,156,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P2202 : check case4 (knownBool case4) 45 node4S2202 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefcdc9c948404,36,6,4⟩) (by decide +kernel) rfl)

def node4S2203 : Prefix := ⟨[236,252,220,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P2203 : check case4 (knownBool case4) 45 node4S2203 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeeecfcdc9c948404,36,12,2⟩) (by decide +kernel) rfl)

def node4S2204 : Prefix := ⟨[252,220,156,148,132,4],[238,239,235,171,139,11],253⟩
theorem node4P2204 : check case4 (knownBool case4) 46 node4S2204 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2202 (.cons node4P2203 (.nil)))

def node4S2205 : Prefix := ⟨[254,252,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2205 : check case4 (knownBool case4) 45 node4S2205 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2206 : Prefix := ⟨[236,252,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2206 : check case4 (knownBool case4) 45 node4S2206 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcdc9c948404,36,12,3⟩) (by decide +kernel) rfl)

def node4S2207 : Prefix := ⟨[252,220,156,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P2207 : check case4 (knownBool case4) 46 node4S2207 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2205 (.cons node4P2206 (.nil)))

def node4S2208 : Prefix := ⟨[246,254,252,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2208 : check case4 (knownBool case4) 43 node4S2208 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6fefcdc9c948404,34,4,5⟩) (by decide +kernel) rfl)

def node4S2209 : Prefix := ⟨[254,252,220,156,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P2209 : check case4 (knownBool case4) 44 node4S2209 = true :=
  branchNode (fuel := 43) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2208 (.nil))

def node4S2210 : Prefix := ⟨[254,252,220,156,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P2210 : check case4 (knownBool case4) 45 node4S2210 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2209 (.nil))

def node4S2211 : Prefix := ⟨[236,252,220,156,148,132,4],[230,231,239,235,171,139,11],253⟩
theorem node4P2211 : check case4 (knownBool case4) 44 node4S2211 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2212 : Prefix := ⟨[236,252,220,156,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P2212 : check case4 (knownBool case4) 45 node4S2212 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2211 (.nil))

def node4S2213 : Prefix := ⟨[252,220,156,148,132,4],[231,239,235,171,139,11],252⟩
theorem node4P2213 : check case4 (knownBool case4) 46 node4S2213 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2210 (.cons node4P2212 (.nil)))

def node4S2214 : Prefix := ⟨[254,252,220,156,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P2214 : check case4 (knownBool case4) 45 node4S2214 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefcdc9c948404,36,6,5⟩) (by decide +kernel) rfl)

def node4S2215 : Prefix := ⟨[236,252,220,156,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P2215 : check case4 (knownBool case4) 45 node4S2215 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2216 : Prefix := ⟨[252,220,156,148,132,4],[255,239,235,171,139,11],252⟩
theorem node4P2216 : check case4 (knownBool case4) 46 node4S2216 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2214 (.cons node4P2215 (.nil)))

def node4S2217 : Prefix := ⟨[252,220,156,148,132,4],[239,235,171,139,11],252⟩
theorem node4P2217 : check case4 (knownBool case4) 47 node4S2217 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2204 (.cons node4P2207 (.cons node4P2213 (.cons node4P2216 (.nil)))))

def node4S2218 : Prefix := ⟨[220,156,148,132,4],[239,235,171,139,11],252⟩
theorem node4P2218 : check case4 (knownBool case4) 48 node4S2218 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2136 (.cons node4P2174 (.cons node4P2201 (.cons node4P2217 (.nil)))))

def node4S2219 : Prefix := ⟨[220,156,148,132,4],[235,171,139,11],248⟩
theorem node4P2219 : check case4 (knownBool case4) 49 node4S2219 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P2115 (.cons node4P2218 (.nil)))

def node4S2220 : Prefix := ⟨[156,148,132,4],[235,171,139,11],248⟩
theorem node4P2220 : check case4 (knownBool case4) 50 node4S2220 = true :=
  branchNode (fuel := 49) (xs := [188,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P2012 (.cons node4P2219 (.nil)))

def node4S2221 : Prefix := ⟨[254,252,188,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2221 : check case4 (knownBool case4) 45 node4S2221 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafefcbc9c948404,36,0,1⟩) (by decide +kernel) rfl)

def node4S2222 : Prefix := ⟨[236,252,188,156,148,132,4],[218,250,186,170,171,139,11],249⟩
theorem node4P2222 : check case4 (knownBool case4) 44 node4S2222 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2223 : Prefix := ⟨[236,252,188,156,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P2223 : check case4 (knownBool case4) 45 node4S2223 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2222 (.nil))

def node4S2224 : Prefix := ⟨[252,188,156,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P2224 : check case4 (knownBool case4) 46 node4S2224 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2221 (.cons node4P2223 (.nil)))

def node4S2225 : Prefix := ⟨[252,188,156,148,132,4],[186,170,171,139,11],249⟩
theorem node4P2225 : check case4 (knownBool case4) 47 node4S2225 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2224 (.nil))

def node4S2226 : Prefix := ⟨[188,156,148,132,4],[186,170,171,139,11],185⟩
theorem node4P2226 : check case4 (knownBool case4) 48 node4S2226 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2225 (.nil))

def node4S2227 : Prefix := ⟨[254,252,188,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2227 : check case4 (knownBool case4) 45 node4S2227 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2228 : Prefix := ⟨[236,252,188,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2228 : check case4 (knownBool case4) 45 node4S2228 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcbc9c948404,36,10,4⟩) (by decide +kernel) rfl)

def node4S2229 : Prefix := ⟨[252,188,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2229 : check case4 (knownBool case4) 46 node4S2229 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2227 (.cons node4P2228 (.nil)))

def node4S2230 : Prefix := ⟨[254,252,188,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2230 : check case4 (knownBool case4) 45 node4S2230 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefefcbc9c948404,36,11,4⟩) (by decide +kernel) rfl)

def node4S2231 : Prefix := ⟨[236,252,188,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2231 : check case4 (knownBool case4) 45 node4S2231 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeeecfcbc9c948404,36,10,5⟩) (by decide +kernel) rfl)

def node4S2232 : Prefix := ⟨[252,188,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2232 : check case4 (knownBool case4) 46 node4S2232 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2230 (.cons node4P2231 (.nil)))

def node4S2233 : Prefix := ⟨[223,255,254,252,188,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2233 : check case4 (knownBool case4) 41 node4S2233 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2234 : Prefix := ⟨[255,254,252,188,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2234 : check case4 (knownBool case4) 42 node4S2234 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2233 (.nil))

def node4S2235 : Prefix := ⟨[255,254,252,188,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2235 : check case4 (knownBool case4) 43 node4S2235 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P2234 (.nil))

def node4S2236 : Prefix := ⟨[246,254,252,188,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2236 : check case4 (knownBool case4) 43 node4S2236 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fefcbc9c948404,34,3,6⟩) (by decide +kernel) rfl)

def node4S2237 : Prefix := ⟨[223,222,254,252,188,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2237 : check case4 (knownBool case4) 41 node4S2237 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2238 : Prefix := ⟨[222,254,252,188,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2238 : check case4 (knownBool case4) 42 node4S2238 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2237 (.nil))

def node4S2239 : Prefix := ⟨[222,254,252,188,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2239 : check case4 (knownBool case4) 43 node4S2239 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P2238 (.nil))

def node4S2240 : Prefix := ⟨[254,252,188,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2240 : check case4 (knownBool case4) 44 node4S2240 = true :=
  branchNode (fuel := 43) (xs := [255,246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P2235 (.cons node4P2236 (.cons node4P2239 (.nil))))

def node4S2241 : Prefix := ⟨[254,252,188,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2241 : check case4 (knownBool case4) 45 node4S2241 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2240 (.nil))

def node4S2242 : Prefix := ⟨[236,252,188,156,148,132,4],[230,226,234,170,171,139,11],253⟩
theorem node4P2242 : check case4 (knownBool case4) 44 node4S2242 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2243 : Prefix := ⟨[236,252,188,156,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P2243 : check case4 (knownBool case4) 45 node4S2243 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2242 (.nil))

def node4S2244 : Prefix := ⟨[252,188,156,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P2244 : check case4 (knownBool case4) 46 node4S2244 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2241 (.cons node4P2243 (.nil)))

def node4S2245 : Prefix := ⟨[254,252,188,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2245 : check case4 (knownBool case4) 45 node4S2245 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafefcbc9c948404,36,11,5⟩) (by decide +kernel) rfl)

def node4S2246 : Prefix := ⟨[236,252,188,156,148,132,4],[218,250,234,170,171,139,11],249⟩
theorem node4P2246 : check case4 (knownBool case4) 44 node4S2246 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2247 : Prefix := ⟨[236,252,188,156,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P2247 : check case4 (knownBool case4) 45 node4S2247 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2246 (.nil))

def node4S2248 : Prefix := ⟨[252,188,156,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P2248 : check case4 (knownBool case4) 46 node4S2248 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2245 (.cons node4P2247 (.nil)))

def node4S2249 : Prefix := ⟨[252,188,156,148,132,4],[234,170,171,139,11],249⟩
theorem node4P2249 : check case4 (knownBool case4) 47 node4S2249 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2229 (.cons node4P2232 (.cons node4P2244 (.cons node4P2248 (.nil)))))

def node4S2250 : Prefix := ⟨[188,156,148,132,4],[234,170,171,139,11],249⟩
theorem node4P2250 : check case4 (knownBool case4) 48 node4S2250 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2249 (.nil))

def node4S2251 : Prefix := ⟨[188,156,148,132,4],[170,171,139,11],185⟩
theorem node4P2251 : check case4 (knownBool case4) 49 node4S2251 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P2226 (.cons node4P2250 (.nil)))

def node4S2252 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,250,186,170,171,139,11],255⟩
theorem node4P2252 : check case4 (knownBool case4) 42 node4S2252 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2253 : Prefix := ⟨[215,223,221,220,156,148,132,4],[238,254,250,186,170,171,139,11],255⟩
theorem node4P2253 : check case4 (knownBool case4) 42 node4S2253 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2254 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P2254 : check case4 (knownBool case4) 43 node4S2254 = true :=
  branchNode (fuel := 42) (xs := [246,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P2252 (.cons node4P2253 (.nil)))

def node4S2255 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P2255 : check case4 (knownBool case4) 43 node4S2255 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafeffdfdddc9c948404,36,2,3⟩) (by decide +kernel) rfl)

def node4S2256 : Prefix := ⟨[223,221,220,156,148,132,4],[254,250,186,170,171,139,11],255⟩
theorem node4P2256 : check case4 (knownBool case4) 44 node4S2256 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2254 (.cons node4P2255 (.nil)))

def node4S2257 : Prefix := ⟨[215,223,221,220,156,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P2257 : check case4 (knownBool case4) 43 node4S2257 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2258 : Prefix := ⟨[255,223,221,220,156,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P2258 : check case4 (knownBool case4) 43 node4S2258 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2259 : Prefix := ⟨[223,221,220,156,148,132,4],[218,250,186,170,171,139,11],251⟩
theorem node4P2259 : check case4 (knownBool case4) 44 node4S2259 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2257 (.cons node4P2258 (.nil)))

def node4S2260 : Prefix := ⟨[223,221,220,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2260 : check case4 (knownBool case4) 45 node4S2260 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2256 (.cons node4P2259 (.nil)))

def node4S2261 : Prefix := ⟨[221,220,156,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P2261 : check case4 (knownBool case4) 46 node4S2261 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2260 (.nil))

def node4S2262 : Prefix := ⟨[221,220,156,148,132,4],[186,170,171,139,11],249⟩
theorem node4P2262 : check case4 (knownBool case4) 47 node4S2262 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2261 (.nil))

def node4S2263 : Prefix := ⟨[223,222,220,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2263 : check case4 (knownBool case4) 45 node4S2263 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2264 : Prefix := ⟨[218,222,220,156,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P2264 : check case4 (knownBool case4) 45 node4S2264 = true :=
  acceptNode (p := [4,132,148,156,220,222,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadadedc9c948404,36,3,2⟩) (by decide +kernel) rfl)

def node4S2265 : Prefix := ⟨[254,222,220,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2265 : check case4 (knownBool case4) 45 node4S2265 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafededc9c948404,36,4,2⟩) (by decide +kernel) rfl)

def node4S2266 : Prefix := ⟨[222,220,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2266 : check case4 (knownBool case4) 46 node4S2266 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2263 (.cons node4P2264 (.cons node4P2265 (.nil))))

def node4S2267 : Prefix := ⟨[222,220,156,148,132,4],[186,170,171,139,11],251⟩
theorem node4P2267 : check case4 (knownBool case4) 47 node4S2267 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2266 (.nil))

def node4S2268 : Prefix := ⟨[218,216,220,156,148,132,4],[250,186,170,171,139,11],255⟩
theorem node4P2268 : check case4 (knownBool case4) 45 node4S2268 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafadad8dc9c948404,36,5,2⟩) (by decide +kernel) rfl)

def node4S2269 : Prefix := ⟨[216,220,156,148,132,4],[250,186,170,171,139,11],253⟩
theorem node4P2269 : check case4 (knownBool case4) 46 node4S2269 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2268 (.nil))

end CoreTileLean.Enumeration

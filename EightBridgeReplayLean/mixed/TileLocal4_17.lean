import TileLocal4_16

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S2270 : Prefix := ⟨[216,220,156,148,132,4],[186,170,171,139,11],253⟩
theorem node4P2270 : check case4 (knownBool case4) 47 node4S2270 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2269 (.nil))

def node4S2271 : Prefix := ⟨[254,252,220,156,148,132,4],[250,186,170,171,139,11],251⟩
theorem node4P2271 : check case4 (knownBool case4) 45 node4S2271 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,250,186,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaabafafefcdc9c948404,36,6,6⟩) (by decide +kernel) rfl)

def node4S2272 : Prefix := ⟨[236,252,220,156,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P2272 : check case4 (knownBool case4) 45 node4S2272 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2273 : Prefix := ⟨[252,220,156,148,132,4],[250,186,170,171,139,11],249⟩
theorem node4P2273 : check case4 (knownBool case4) 46 node4S2273 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2271 (.cons node4P2272 (.nil)))

def node4S2274 : Prefix := ⟨[252,220,156,148,132,4],[186,170,171,139,11],249⟩
theorem node4P2274 : check case4 (knownBool case4) 47 node4S2274 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2273 (.nil))

def node4S2275 : Prefix := ⟨[220,156,148,132,4],[186,170,171,139,11],249⟩
theorem node4P2275 : check case4 (knownBool case4) 48 node4S2275 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2262 (.cons node4P2267 (.cons node4P2270 (.cons node4P2274 (.nil)))))

def node4S2276 : Prefix := ⟨[223,221,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2276 : check case4 (knownBool case4) 45 node4S2276 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2277 : Prefix := ⟨[221,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2277 : check case4 (knownBool case4) 46 node4S2277 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2276 (.nil))

def node4S2278 : Prefix := ⟨[215,223,221,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2278 : check case4 (knownBool case4) 42 node4S2278 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2279 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2279 : check case4 (knownBool case4) 42 node4S2279 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2280 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2280 : check case4 (knownBool case4) 43 node4S2280 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2278 (.cons node4P2279 (.nil)))

def node4S2281 : Prefix := ⟨[255,223,221,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2281 : check case4 (knownBool case4) 42 node4S2281 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2282 : Prefix := ⟨[255,223,221,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2282 : check case4 (knownBool case4) 42 node4S2282 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2283 : Prefix := ⟨[255,223,221,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2283 : check case4 (knownBool case4) 43 node4S2283 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2281 (.cons node4P2282 (.nil)))

def node4S2284 : Prefix := ⟨[223,221,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2284 : check case4 (knownBool case4) 44 node4S2284 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2280 (.cons node4P2283 (.nil)))

def node4S2285 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,238,234,170,171,139,11],255⟩
theorem node4P2285 : check case4 (knownBool case4) 42 node4S2285 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2286 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P2286 : check case4 (knownBool case4) 43 node4S2286 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2285 (.nil))

def node4S2287 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P2287 : check case4 (knownBool case4) 43 node4S2287 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefeffdfdddc9c948404,36,2,4⟩) (by decide +kernel) rfl)

def node4S2288 : Prefix := ⟨[223,221,220,156,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P2288 : check case4 (knownBool case4) 44 node4S2288 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2286 (.cons node4P2287 (.nil)))

def node4S2289 : Prefix := ⟨[223,221,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2289 : check case4 (knownBool case4) 45 node4S2289 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2284 (.cons node4P2288 (.nil)))

def node4S2290 : Prefix := ⟨[221,220,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2290 : check case4 (knownBool case4) 46 node4S2290 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2289 (.nil))

def node4S2291 : Prefix := ⟨[215,223,221,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2291 : check case4 (knownBool case4) 42 node4S2291 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2292 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2292 : check case4 (knownBool case4) 42 node4S2292 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2293 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2293 : check case4 (knownBool case4) 43 node4S2293 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2291 (.cons node4P2292 (.nil)))

def node4S2294 : Prefix := ⟨[255,223,221,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2294 : check case4 (knownBool case4) 42 node4S2294 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2295 : Prefix := ⟨[254,255,223,221,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2295 : check case4 (knownBool case4) 41 node4S2295 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6feffdfdddc9c948404,36,2,5⟩) (by decide +kernel) rfl)

def node4S2296 : Prefix := ⟨[255,223,221,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2296 : check case4 (knownBool case4) 42 node4S2296 = true :=
  branchNode (fuel := 41) (xs := [254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2295 (.nil))

def node4S2297 : Prefix := ⟨[255,223,221,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2297 : check case4 (knownBool case4) 43 node4S2297 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2294 (.cons node4P2296 (.nil)))

def node4S2298 : Prefix := ⟨[223,221,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2298 : check case4 (knownBool case4) 44 node4S2298 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2293 (.cons node4P2297 (.nil)))

def node4S2299 : Prefix := ⟨[223,221,220,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2299 : check case4 (knownBool case4) 45 node4S2299 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2298 (.nil))

def node4S2300 : Prefix := ⟨[221,220,156,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P2300 : check case4 (knownBool case4) 46 node4S2300 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2299 (.nil))

def node4S2301 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,250,234,170,171,139,11],255⟩
theorem node4P2301 : check case4 (knownBool case4) 42 node4S2301 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2302 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P2302 : check case4 (knownBool case4) 43 node4S2302 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2301 (.nil))

def node4S2303 : Prefix := ⟨[255,223,221,220,156,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P2303 : check case4 (knownBool case4) 43 node4S2303 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafeffdfdddc9c948404,36,2,6⟩) (by decide +kernel) rfl)

def node4S2304 : Prefix := ⟨[223,221,220,156,148,132,4],[254,250,234,170,171,139,11],255⟩
theorem node4P2304 : check case4 (knownBool case4) 44 node4S2304 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2302 (.cons node4P2303 (.nil)))

def node4S2305 : Prefix := ⟨[215,223,221,220,156,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P2305 : check case4 (knownBool case4) 43 node4S2305 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2306 : Prefix := ⟨[255,223,221,220,156,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P2306 : check case4 (knownBool case4) 43 node4S2306 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2307 : Prefix := ⟨[223,221,220,156,148,132,4],[218,250,234,170,171,139,11],251⟩
theorem node4P2307 : check case4 (knownBool case4) 44 node4S2307 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2305 (.cons node4P2306 (.nil)))

def node4S2308 : Prefix := ⟨[223,221,220,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2308 : check case4 (knownBool case4) 45 node4S2308 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2304 (.cons node4P2307 (.nil)))

def node4S2309 : Prefix := ⟨[221,220,156,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P2309 : check case4 (knownBool case4) 46 node4S2309 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2308 (.nil))

def node4S2310 : Prefix := ⟨[221,220,156,148,132,4],[234,170,171,139,11],249⟩
theorem node4P2310 : check case4 (knownBool case4) 47 node4S2310 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2277 (.cons node4P2290 (.cons node4P2300 (.cons node4P2309 (.nil)))))

def node4S2311 : Prefix := ⟨[223,222,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2311 : check case4 (knownBool case4) 45 node4S2311 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2312 : Prefix := ⟨[218,222,220,156,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P2312 : check case4 (knownBool case4) 45 node4S2312 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2313 : Prefix := ⟨[255,254,222,220,156,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P2313 : check case4 (knownBool case4) 42 node4S2313 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2314 : Prefix := ⟨[255,254,222,220,156,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P2314 : check case4 (knownBool case4) 43 node4S2314 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P2313 (.nil))

def node4S2315 : Prefix := ⟨[246,254,222,220,156,148,132,4],[237,236,232,234,170,171,139,11],255⟩
theorem node4P2315 : check case4 (knownBool case4) 42 node4S2315 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2316 : Prefix := ⟨[246,254,222,220,156,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P2316 : check case4 (knownBool case4) 43 node4S2316 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P2315 (.nil))

def node4S2317 : Prefix := ⟨[254,222,220,156,148,132,4],[236,232,234,170,171,139,11],255⟩
theorem node4P2317 : check case4 (knownBool case4) 44 node4S2317 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2314 (.cons node4P2316 (.nil)))

def node4S2318 : Prefix := ⟨[254,222,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2318 : check case4 (knownBool case4) 45 node4S2318 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2317 (.nil))

def node4S2319 : Prefix := ⟨[222,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2319 : check case4 (knownBool case4) 46 node4S2319 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2311 (.cons node4P2312 (.cons node4P2318 (.nil))))

def node4S2320 : Prefix := ⟨[215,223,222,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2320 : check case4 (knownBool case4) 42 node4S2320 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2321 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2321 : check case4 (knownBool case4) 42 node4S2321 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2322 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2322 : check case4 (knownBool case4) 43 node4S2322 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2320 (.cons node4P2321 (.nil)))

def node4S2323 : Prefix := ⟨[255,223,222,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2323 : check case4 (knownBool case4) 42 node4S2323 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2324 : Prefix := ⟨[255,223,222,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2324 : check case4 (knownBool case4) 42 node4S2324 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2325 : Prefix := ⟨[255,223,222,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2325 : check case4 (knownBool case4) 43 node4S2325 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2323 (.cons node4P2324 (.nil)))

def node4S2326 : Prefix := ⟨[223,222,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2326 : check case4 (knownBool case4) 44 node4S2326 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2322 (.cons node4P2325 (.nil)))

def node4S2327 : Prefix := ⟨[223,222,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2327 : check case4 (knownBool case4) 45 node4S2327 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2326 (.nil))

def node4S2328 : Prefix := ⟨[210,218,222,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2328 : check case4 (knownBool case4) 42 node4S2328 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2329 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2329 : check case4 (knownBool case4) 42 node4S2329 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2330 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2330 : check case4 (knownBool case4) 43 node4S2330 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2328 (.cons node4P2329 (.nil)))

def node4S2331 : Prefix := ⟨[218,222,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2331 : check case4 (knownBool case4) 44 node4S2331 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2330 (.nil))

def node4S2332 : Prefix := ⟨[218,222,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2332 : check case4 (knownBool case4) 45 node4S2332 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2331 (.nil))

def node4S2333 : Prefix := ⟨[254,222,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2333 : check case4 (knownBool case4) 45 node4S2333 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefededc9c948404,36,8,6⟩) (by decide +kernel) rfl)

def node4S2334 : Prefix := ⟨[222,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2334 : check case4 (knownBool case4) 46 node4S2334 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2327 (.cons node4P2332 (.cons node4P2333 (.nil))))

def node4S2335 : Prefix := ⟨[215,223,222,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2335 : check case4 (knownBool case4) 42 node4S2335 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2336 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2336 : check case4 (knownBool case4) 42 node4S2336 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2337 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2337 : check case4 (knownBool case4) 43 node4S2337 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2335 (.cons node4P2336 (.nil)))

def node4S2338 : Prefix := ⟨[255,223,222,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2338 : check case4 (knownBool case4) 42 node4S2338 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2339 : Prefix := ⟨[255,223,222,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2339 : check case4 (knownBool case4) 42 node4S2339 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2340 : Prefix := ⟨[255,223,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2340 : check case4 (knownBool case4) 43 node4S2340 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2338 (.cons node4P2339 (.nil)))

def node4S2341 : Prefix := ⟨[223,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2341 : check case4 (knownBool case4) 44 node4S2341 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2337 (.cons node4P2340 (.nil)))

def node4S2342 : Prefix := ⟨[223,222,220,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2342 : check case4 (knownBool case4) 45 node4S2342 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2341 (.nil))

def node4S2343 : Prefix := ⟨[210,218,222,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2343 : check case4 (knownBool case4) 42 node4S2343 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2344 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2344 : check case4 (knownBool case4) 42 node4S2344 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2345 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2345 : check case4 (knownBool case4) 43 node4S2345 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2343 (.cons node4P2344 (.nil)))

def node4S2346 : Prefix := ⟨[218,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2346 : check case4 (knownBool case4) 44 node4S2346 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2345 (.nil))

def node4S2347 : Prefix := ⟨[218,222,220,156,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P2347 : check case4 (knownBool case4) 45 node4S2347 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2346 (.nil))

def node4S2348 : Prefix := ⟨[255,254,222,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2348 : check case4 (knownBool case4) 42 node4S2348 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2349 : Prefix := ⟨[255,254,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2349 : check case4 (knownBool case4) 43 node4S2349 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P2348 (.nil))

def node4S2350 : Prefix := ⟨[246,254,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2350 : check case4 (knownBool case4) 43 node4S2350 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fededc9c948404,35,0,3⟩) (by decide +kernel) rfl)

def node4S2351 : Prefix := ⟨[254,222,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2351 : check case4 (knownBool case4) 44 node4S2351 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2349 (.cons node4P2350 (.nil)))

def node4S2352 : Prefix := ⟨[254,222,220,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2352 : check case4 (knownBool case4) 45 node4S2352 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2351 (.nil))

def node4S2353 : Prefix := ⟨[222,220,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2353 : check case4 (knownBool case4) 46 node4S2353 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2342 (.cons node4P2347 (.cons node4P2352 (.nil))))

def node4S2354 : Prefix := ⟨[223,222,220,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2354 : check case4 (knownBool case4) 45 node4S2354 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2355 : Prefix := ⟨[218,222,220,156,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P2355 : check case4 (knownBool case4) 45 node4S2355 = true :=
  acceptNode (p := [4,132,148,156,220,222,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadadedc9c948404,36,3,3⟩) (by decide +kernel) rfl)

def node4S2356 : Prefix := ⟨[254,222,220,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2356 : check case4 (knownBool case4) 45 node4S2356 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafededc9c948404,36,4,3⟩) (by decide +kernel) rfl)

def node4S2357 : Prefix := ⟨[222,220,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2357 : check case4 (knownBool case4) 46 node4S2357 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2354 (.cons node4P2355 (.cons node4P2356 (.nil))))

def node4S2358 : Prefix := ⟨[222,220,156,148,132,4],[234,170,171,139,11],251⟩
theorem node4P2358 : check case4 (knownBool case4) 47 node4S2358 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2319 (.cons node4P2334 (.cons node4P2353 (.cons node4P2357 (.nil)))))

def node4S2359 : Prefix := ⟨[218,216,220,156,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P2359 : check case4 (knownBool case4) 45 node4S2359 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2360 : Prefix := ⟨[216,220,156,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P2360 : check case4 (knownBool case4) 46 node4S2360 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2359 (.nil))

def node4S2361 : Prefix := ⟨[210,218,216,220,156,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P2361 : check case4 (knownBool case4) 42 node4S2361 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2362 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,238,234,170,171,139,11],255⟩
theorem node4P2362 : check case4 (knownBool case4) 42 node4S2362 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2363 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2363 : check case4 (knownBool case4) 43 node4S2363 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2361 (.cons node4P2362 (.nil)))

def node4S2364 : Prefix := ⟨[218,216,220,156,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P2364 : check case4 (knownBool case4) 44 node4S2364 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2363 (.nil))

def node4S2365 : Prefix := ⟨[210,218,216,220,156,148,132,4],[255,254,238,234,170,171,139,11],255⟩
theorem node4P2365 : check case4 (knownBool case4) 42 node4S2365 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2366 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,238,234,170,171,139,11],255⟩
theorem node4P2366 : check case4 (knownBool case4) 42 node4S2366 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2367 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P2367 : check case4 (knownBool case4) 43 node4S2367 = true :=
  branchNode (fuel := 42) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2365 (.cons node4P2366 (.nil)))

def node4S2368 : Prefix := ⟨[218,216,220,156,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P2368 : check case4 (knownBool case4) 44 node4S2368 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2367 (.nil))

def node4S2369 : Prefix := ⟨[218,216,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2369 : check case4 (knownBool case4) 45 node4S2369 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2364 (.cons node4P2368 (.nil)))

def node4S2370 : Prefix := ⟨[216,220,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2370 : check case4 (knownBool case4) 46 node4S2370 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2369 (.nil))

def node4S2371 : Prefix := ⟨[210,218,216,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2371 : check case4 (knownBool case4) 42 node4S2371 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2372 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,226,234,170,171,139,11],255⟩
theorem node4P2372 : check case4 (knownBool case4) 42 node4S2372 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2373 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2373 : check case4 (knownBool case4) 43 node4S2373 = true :=
  branchNode (fuel := 42) (xs := [231,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2371 (.cons node4P2372 (.nil)))

def node4S2374 : Prefix := ⟨[218,216,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2374 : check case4 (knownBool case4) 44 node4S2374 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P2373 (.nil))

def node4S2375 : Prefix := ⟨[218,216,220,156,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P2375 : check case4 (knownBool case4) 45 node4S2375 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2374 (.nil))

def node4S2376 : Prefix := ⟨[216,220,156,148,132,4],[226,234,170,171,139,11],253⟩
theorem node4P2376 : check case4 (knownBool case4) 46 node4S2376 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2375 (.nil))

def node4S2377 : Prefix := ⟨[218,216,220,156,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P2377 : check case4 (knownBool case4) 45 node4S2377 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadad8dc9c948404,36,5,3⟩) (by decide +kernel) rfl)

def node4S2378 : Prefix := ⟨[216,220,156,148,132,4],[250,234,170,171,139,11],253⟩
theorem node4P2378 : check case4 (knownBool case4) 46 node4S2378 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2377 (.nil))

def node4S2379 : Prefix := ⟨[216,220,156,148,132,4],[234,170,171,139,11],253⟩
theorem node4P2379 : check case4 (knownBool case4) 47 node4S2379 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2360 (.cons node4P2370 (.cons node4P2376 (.cons node4P2378 (.nil)))))

def node4S2380 : Prefix := ⟨[254,252,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2380 : check case4 (knownBool case4) 45 node4S2380 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2381 : Prefix := ⟨[236,252,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2381 : check case4 (knownBool case4) 45 node4S2381 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcdc9c948404,36,12,4⟩) (by decide +kernel) rfl)

def node4S2382 : Prefix := ⟨[252,220,156,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P2382 : check case4 (knownBool case4) 46 node4S2382 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2380 (.cons node4P2381 (.nil)))

def node4S2383 : Prefix := ⟨[254,252,220,156,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P2383 : check case4 (knownBool case4) 45 node4S2383 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefefcdc9c948404,36,6,7⟩) (by decide +kernel) rfl)

def node4S2384 : Prefix := ⟨[236,252,220,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2384 : check case4 (knownBool case4) 45 node4S2384 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeeecfcdc9c948404,36,12,5⟩) (by decide +kernel) rfl)

def node4S2385 : Prefix := ⟨[252,220,156,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P2385 : check case4 (knownBool case4) 46 node4S2385 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2383 (.cons node4P2384 (.nil)))

def node4S2386 : Prefix := ⟨[223,255,254,252,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2386 : check case4 (knownBool case4) 41 node4S2386 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2387 : Prefix := ⟨[255,254,252,220,156,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P2387 : check case4 (knownBool case4) 42 node4S2387 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2386 (.nil))

def node4S2388 : Prefix := ⟨[255,254,252,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2388 : check case4 (knownBool case4) 43 node4S2388 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P2387 (.nil))

def node4S2389 : Prefix := ⟨[246,254,252,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2389 : check case4 (knownBool case4) 43 node4S2389 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fefcdc9c948404,34,3,7⟩) (by decide +kernel) rfl)

def node4S2390 : Prefix := ⟨[254,252,220,156,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P2390 : check case4 (knownBool case4) 44 node4S2390 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2388 (.cons node4P2389 (.nil)))

def node4S2391 : Prefix := ⟨[254,252,220,156,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P2391 : check case4 (knownBool case4) 45 node4S2391 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2390 (.nil))

def node4S2392 : Prefix := ⟨[236,252,220,156,148,132,4],[230,226,234,170,171,139,11],253⟩
theorem node4P2392 : check case4 (knownBool case4) 44 node4S2392 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2393 : Prefix := ⟨[236,252,220,156,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P2393 : check case4 (knownBool case4) 45 node4S2393 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2392 (.nil))

def node4S2394 : Prefix := ⟨[252,220,156,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P2394 : check case4 (knownBool case4) 46 node4S2394 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2391 (.cons node4P2393 (.nil)))

def node4S2395 : Prefix := ⟨[254,252,220,156,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P2395 : check case4 (knownBool case4) 45 node4S2395 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafefcdc9c948404,36,6,8⟩) (by decide +kernel) rfl)

def node4S2396 : Prefix := ⟨[236,252,220,156,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P2396 : check case4 (knownBool case4) 45 node4S2396 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2397 : Prefix := ⟨[252,220,156,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P2397 : check case4 (knownBool case4) 46 node4S2397 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2395 (.cons node4P2396 (.nil)))

def node4S2398 : Prefix := ⟨[252,220,156,148,132,4],[234,170,171,139,11],249⟩
theorem node4P2398 : check case4 (knownBool case4) 47 node4S2398 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2382 (.cons node4P2385 (.cons node4P2394 (.cons node4P2397 (.nil)))))

def node4S2399 : Prefix := ⟨[220,156,148,132,4],[234,170,171,139,11],249⟩
theorem node4P2399 : check case4 (knownBool case4) 48 node4S2399 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2310 (.cons node4P2358 (.cons node4P2379 (.cons node4P2398 (.nil)))))

def node4S2400 : Prefix := ⟨[220,156,148,132,4],[170,171,139,11],249⟩
theorem node4P2400 : check case4 (knownBool case4) 49 node4S2400 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P2275 (.cons node4P2399 (.nil)))

def node4S2401 : Prefix := ⟨[156,148,132,4],[170,171,139,11],185⟩
theorem node4P2401 : check case4 (knownBool case4) 50 node4S2401 = true :=
  branchNode (fuel := 49) (xs := [188,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P2251 (.cons node4P2400 (.nil)))

def node4S2402 : Prefix := ⟨[254,252,188,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2402 : check case4 (knownBool case4) 45 node4S2402 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefcbc9c948404,36,1,1⟩) (by decide +kernel) rfl)

def node4S2403 : Prefix := ⟨[236,252,188,156,148,132,4],[223,255,191,175,171,139,11],252⟩
theorem node4P2403 : check case4 (knownBool case4) 44 node4S2403 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2404 : Prefix := ⟨[236,252,188,156,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P2404 : check case4 (knownBool case4) 45 node4S2404 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2403 (.nil))

def node4S2405 : Prefix := ⟨[252,188,156,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P2405 : check case4 (knownBool case4) 46 node4S2405 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2402 (.cons node4P2404 (.nil)))

def node4S2406 : Prefix := ⟨[252,188,156,148,132,4],[191,175,171,139,11],252⟩
theorem node4P2406 : check case4 (knownBool case4) 47 node4S2406 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2405 (.nil))

def node4S2407 : Prefix := ⟨[188,156,148,132,4],[191,175,171,139,11],188⟩
theorem node4P2407 : check case4 (knownBool case4) 48 node4S2407 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2406 (.nil))

def node4S2408 : Prefix := ⟨[254,252,188,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2408 : check case4 (knownBool case4) 45 node4S2408 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefcbc9c948404,36,11,6⟩) (by decide +kernel) rfl)

def node4S2409 : Prefix := ⟨[236,252,188,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2409 : check case4 (knownBool case4) 45 node4S2409 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeeecfcbc9c948404,36,10,6⟩) (by decide +kernel) rfl)

def node4S2410 : Prefix := ⟨[252,188,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2410 : check case4 (knownBool case4) 46 node4S2410 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2408 (.cons node4P2409 (.nil)))

def node4S2411 : Prefix := ⟨[254,252,188,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2411 : check case4 (knownBool case4) 45 node4S2411 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2412 : Prefix := ⟨[236,252,188,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2412 : check case4 (knownBool case4) 45 node4S2412 = true :=
  acceptNode (p := [4,132,148,156,188,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcbc9c948404,36,10,7⟩) (by decide +kernel) rfl)

def node4S2413 : Prefix := ⟨[252,188,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2413 : check case4 (knownBool case4) 46 node4S2413 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2411 (.cons node4P2412 (.nil)))

def node4S2414 : Prefix := ⟨[218,250,254,252,188,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2414 : check case4 (knownBool case4) 41 node4S2414 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2415 : Prefix := ⟨[250,254,252,188,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2415 : check case4 (knownBool case4) 42 node4S2415 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2414 (.nil))

def node4S2416 : Prefix := ⟨[250,254,252,188,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2416 : check case4 (knownBool case4) 43 node4S2416 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P2415 (.nil))

def node4S2417 : Prefix := ⟨[246,254,252,188,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2417 : check case4 (knownBool case4) 43 node4S2417 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fefcbc9c948404,34,4,6⟩) (by decide +kernel) rfl)

def node4S2418 : Prefix := ⟨[218,222,254,252,188,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2418 : check case4 (knownBool case4) 41 node4S2418 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2419 : Prefix := ⟨[222,254,252,188,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2419 : check case4 (knownBool case4) 42 node4S2419 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2418 (.nil))

end CoreTileLean.Enumeration

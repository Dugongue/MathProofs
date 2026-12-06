import TileLocal4_17

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S2420 : Prefix := ⟨[222,254,252,188,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2420 : check case4 (knownBool case4) 43 node4S2420 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P2419 (.nil))

def node4S2421 : Prefix := ⟨[254,252,188,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2421 : check case4 (knownBool case4) 44 node4S2421 = true :=
  branchNode (fuel := 43) (xs := [250,246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P2416 (.cons node4P2417 (.cons node4P2420 (.nil))))

def node4S2422 : Prefix := ⟨[254,252,188,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2422 : check case4 (knownBool case4) 45 node4S2422 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2421 (.nil))

def node4S2423 : Prefix := ⟨[236,252,188,156,148,132,4],[230,231,239,175,171,139,11],253⟩
theorem node4P2423 : check case4 (knownBool case4) 44 node4S2423 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2424 : Prefix := ⟨[236,252,188,156,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P2424 : check case4 (knownBool case4) 45 node4S2424 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2423 (.nil))

def node4S2425 : Prefix := ⟨[252,188,156,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P2425 : check case4 (knownBool case4) 46 node4S2425 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2422 (.cons node4P2424 (.nil)))

def node4S2426 : Prefix := ⟨[254,252,188,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2426 : check case4 (knownBool case4) 45 node4S2426 = true :=
  acceptNode (p := [4,132,148,156,188,252,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefcbc9c948404,36,11,7⟩) (by decide +kernel) rfl)

def node4S2427 : Prefix := ⟨[236,252,188,156,148,132,4],[223,255,239,175,171,139,11],252⟩
theorem node4P2427 : check case4 (knownBool case4) 44 node4S2427 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2428 : Prefix := ⟨[236,252,188,156,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P2428 : check case4 (knownBool case4) 45 node4S2428 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2427 (.nil))

def node4S2429 : Prefix := ⟨[252,188,156,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P2429 : check case4 (knownBool case4) 46 node4S2429 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2426 (.cons node4P2428 (.nil)))

def node4S2430 : Prefix := ⟨[252,188,156,148,132,4],[239,175,171,139,11],252⟩
theorem node4P2430 : check case4 (knownBool case4) 47 node4S2430 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2410 (.cons node4P2413 (.cons node4P2425 (.cons node4P2429 (.nil)))))

def node4S2431 : Prefix := ⟨[188,156,148,132,4],[239,175,171,139,11],252⟩
theorem node4P2431 : check case4 (knownBool case4) 48 node4S2431 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2430 (.nil))

def node4S2432 : Prefix := ⟨[188,156,148,132,4],[175,171,139,11],188⟩
theorem node4P2432 : check case4 (knownBool case4) 49 node4S2432 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P2407 (.cons node4P2431 (.nil)))

def node4S2433 : Prefix := ⟨[223,221,220,156,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P2433 : check case4 (knownBool case4) 45 node4S2433 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfdddc9c948404,36,7,2⟩) (by decide +kernel) rfl)

def node4S2434 : Prefix := ⟨[221,220,156,148,132,4],[255,191,175,171,139,11],253⟩
theorem node4P2434 : check case4 (knownBool case4) 46 node4S2434 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2433 (.nil))

def node4S2435 : Prefix := ⟨[221,220,156,148,132,4],[191,175,171,139,11],253⟩
theorem node4P2435 : check case4 (knownBool case4) 47 node4S2435 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2434 (.nil))

def node4S2436 : Prefix := ⟨[223,222,220,156,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P2436 : check case4 (knownBool case4) 45 node4S2436 = true :=
  acceptNode (p := [4,132,148,156,220,222,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfdedc9c948404,36,8,7⟩) (by decide +kernel) rfl)

def node4S2437 : Prefix := ⟨[218,222,220,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2437 : check case4 (knownBool case4) 45 node4S2437 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2438 : Prefix := ⟨[254,222,220,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2438 : check case4 (knownBool case4) 45 node4S2438 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffededc9c948404,36,8,8⟩) (by decide +kernel) rfl)

def node4S2439 : Prefix := ⟨[222,220,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2439 : check case4 (knownBool case4) 46 node4S2439 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2436 (.cons node4P2437 (.cons node4P2438 (.nil))))

def node4S2440 : Prefix := ⟨[222,220,156,148,132,4],[191,175,171,139,11],254⟩
theorem node4P2440 : check case4 (knownBool case4) 47 node4S2440 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2439 (.nil))

def node4S2441 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,255,191,175,171,139,11],255⟩
theorem node4P2441 : check case4 (knownBool case4) 42 node4S2441 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2442 : Prefix := ⟨[210,218,216,220,156,148,132,4],[238,254,255,191,175,171,139,11],255⟩
theorem node4P2442 : check case4 (knownBool case4) 42 node4S2442 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2443 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P2443 : check case4 (knownBool case4) 43 node4S2443 = true :=
  branchNode (fuel := 42) (xs := [246,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P2441 (.cons node4P2442 (.nil)))

def node4S2444 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P2444 : check case4 (knownBool case4) 43 node4S2444 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefadad8dc9c948404,36,9,3⟩) (by decide +kernel) rfl)

def node4S2445 : Prefix := ⟨[218,216,220,156,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P2445 : check case4 (knownBool case4) 44 node4S2445 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2443 (.cons node4P2444 (.nil)))

def node4S2446 : Prefix := ⟨[210,218,216,220,156,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P2446 : check case4 (knownBool case4) 43 node4S2446 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2447 : Prefix := ⟨[250,218,216,220,156,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P2447 : check case4 (knownBool case4) 43 node4S2447 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2448 : Prefix := ⟨[218,216,220,156,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P2448 : check case4 (knownBool case4) 44 node4S2448 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2446 (.cons node4P2447 (.nil)))

def node4S2449 : Prefix := ⟨[218,216,220,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2449 : check case4 (knownBool case4) 45 node4S2449 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2445 (.cons node4P2448 (.nil)))

def node4S2450 : Prefix := ⟨[216,220,156,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P2450 : check case4 (knownBool case4) 46 node4S2450 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2449 (.nil))

def node4S2451 : Prefix := ⟨[216,220,156,148,132,4],[191,175,171,139,11],252⟩
theorem node4P2451 : check case4 (knownBool case4) 47 node4S2451 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2450 (.nil))

def node4S2452 : Prefix := ⟨[254,252,220,156,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P2452 : check case4 (knownBool case4) 45 node4S2452 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefcdc9c948404,36,6,9⟩) (by decide +kernel) rfl)

def node4S2453 : Prefix := ⟨[236,252,220,156,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P2453 : check case4 (knownBool case4) 45 node4S2453 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2454 : Prefix := ⟨[252,220,156,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P2454 : check case4 (knownBool case4) 46 node4S2454 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2452 (.cons node4P2453 (.nil)))

def node4S2455 : Prefix := ⟨[252,220,156,148,132,4],[191,175,171,139,11],252⟩
theorem node4P2455 : check case4 (knownBool case4) 47 node4S2455 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2454 (.nil))

def node4S2456 : Prefix := ⟨[220,156,148,132,4],[191,175,171,139,11],252⟩
theorem node4P2456 : check case4 (knownBool case4) 48 node4S2456 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P2435 (.cons node4P2440 (.cons node4P2451 (.cons node4P2455 (.nil)))))

def node4S2457 : Prefix := ⟨[215,223,221,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2457 : check case4 (knownBool case4) 42 node4S2457 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2458 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2458 : check case4 (knownBool case4) 42 node4S2458 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2459 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2459 : check case4 (knownBool case4) 43 node4S2459 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2457 (.cons node4P2458 (.nil)))

def node4S2460 : Prefix := ⟨[223,221,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2460 : check case4 (knownBool case4) 44 node4S2460 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2459 (.nil))

def node4S2461 : Prefix := ⟨[215,223,221,220,156,148,132,4],[250,254,238,239,175,171,139,11],255⟩
theorem node4P2461 : check case4 (knownBool case4) 42 node4S2461 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2462 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,254,238,239,175,171,139,11],255⟩
theorem node4P2462 : check case4 (knownBool case4) 42 node4S2462 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2463 : Prefix := ⟨[215,223,221,220,156,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P2463 : check case4 (knownBool case4) 43 node4S2463 = true :=
  branchNode (fuel := 42) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2461 (.cons node4P2462 (.nil)))

def node4S2464 : Prefix := ⟨[223,221,220,156,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P2464 : check case4 (knownBool case4) 44 node4S2464 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2463 (.nil))

def node4S2465 : Prefix := ⟨[223,221,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2465 : check case4 (knownBool case4) 45 node4S2465 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2460 (.cons node4P2464 (.nil)))

def node4S2466 : Prefix := ⟨[221,220,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2466 : check case4 (knownBool case4) 46 node4S2466 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2465 (.nil))

def node4S2467 : Prefix := ⟨[223,221,220,156,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P2467 : check case4 (knownBool case4) 45 node4S2467 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2468 : Prefix := ⟨[221,220,156,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P2468 : check case4 (knownBool case4) 46 node4S2468 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2467 (.nil))

def node4S2469 : Prefix := ⟨[215,223,221,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2469 : check case4 (knownBool case4) 42 node4S2469 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2470 : Prefix := ⟨[215,223,221,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2470 : check case4 (knownBool case4) 42 node4S2470 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2471 : Prefix := ⟨[215,223,221,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2471 : check case4 (knownBool case4) 43 node4S2471 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2469 (.cons node4P2470 (.nil)))

def node4S2472 : Prefix := ⟨[223,221,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2472 : check case4 (knownBool case4) 44 node4S2472 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2471 (.nil))

def node4S2473 : Prefix := ⟨[223,221,220,156,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P2473 : check case4 (knownBool case4) 45 node4S2473 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2472 (.nil))

def node4S2474 : Prefix := ⟨[221,220,156,148,132,4],[231,239,175,171,139,11],253⟩
theorem node4P2474 : check case4 (knownBool case4) 46 node4S2474 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2473 (.nil))

def node4S2475 : Prefix := ⟨[223,221,220,156,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P2475 : check case4 (knownBool case4) 45 node4S2475 = true :=
  acceptNode (p := [4,132,148,156,220,221,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfdddc9c948404,36,7,3⟩) (by decide +kernel) rfl)

def node4S2476 : Prefix := ⟨[221,220,156,148,132,4],[255,239,175,171,139,11],253⟩
theorem node4P2476 : check case4 (knownBool case4) 46 node4S2476 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2475 (.nil))

def node4S2477 : Prefix := ⟨[221,220,156,148,132,4],[239,175,171,139,11],253⟩
theorem node4P2477 : check case4 (knownBool case4) 47 node4S2477 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2466 (.cons node4P2468 (.cons node4P2474 (.cons node4P2476 (.nil)))))

def node4S2478 : Prefix := ⟨[215,223,222,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2478 : check case4 (knownBool case4) 42 node4S2478 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2479 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2479 : check case4 (knownBool case4) 42 node4S2479 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2480 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2480 : check case4 (knownBool case4) 43 node4S2480 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2478 (.cons node4P2479 (.nil)))

def node4S2481 : Prefix := ⟨[223,222,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2481 : check case4 (knownBool case4) 44 node4S2481 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2480 (.nil))

def node4S2482 : Prefix := ⟨[223,222,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2482 : check case4 (knownBool case4) 45 node4S2482 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2481 (.nil))

def node4S2483 : Prefix := ⟨[210,218,222,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2483 : check case4 (knownBool case4) 42 node4S2483 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2484 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2484 : check case4 (knownBool case4) 42 node4S2484 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2485 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2485 : check case4 (knownBool case4) 43 node4S2485 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2483 (.cons node4P2484 (.nil)))

def node4S2486 : Prefix := ⟨[250,218,222,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2486 : check case4 (knownBool case4) 42 node4S2486 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2487 : Prefix := ⟨[250,218,222,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2487 : check case4 (knownBool case4) 42 node4S2487 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2488 : Prefix := ⟨[250,218,222,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2488 : check case4 (knownBool case4) 43 node4S2488 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2486 (.cons node4P2487 (.nil)))

def node4S2489 : Prefix := ⟨[218,222,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2489 : check case4 (knownBool case4) 44 node4S2489 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2485 (.cons node4P2488 (.nil)))

def node4S2490 : Prefix := ⟨[218,222,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2490 : check case4 (knownBool case4) 45 node4S2490 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2489 (.nil))

def node4S2491 : Prefix := ⟨[254,222,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2491 : check case4 (knownBool case4) 45 node4S2491 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefededc9c948404,36,8,9⟩) (by decide +kernel) rfl)

def node4S2492 : Prefix := ⟨[222,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2492 : check case4 (knownBool case4) 46 node4S2492 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2482 (.cons node4P2490 (.cons node4P2491 (.nil))))

def node4S2493 : Prefix := ⟨[223,222,220,156,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P2493 : check case4 (knownBool case4) 45 node4S2493 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2494 : Prefix := ⟨[218,222,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2494 : check case4 (knownBool case4) 45 node4S2494 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2495 : Prefix := ⟨[250,254,222,220,156,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P2495 : check case4 (knownBool case4) 42 node4S2495 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2496 : Prefix := ⟨[250,254,222,220,156,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P2496 : check case4 (knownBool case4) 43 node4S2496 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P2495 (.nil))

def node4S2497 : Prefix := ⟨[246,254,222,220,156,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P2497 : check case4 (knownBool case4) 42 node4S2497 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2498 : Prefix := ⟨[246,254,222,220,156,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P2498 : check case4 (knownBool case4) 43 node4S2498 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P2497 (.nil))

def node4S2499 : Prefix := ⟨[254,222,220,156,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P2499 : check case4 (knownBool case4) 44 node4S2499 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2496 (.cons node4P2498 (.nil)))

def node4S2500 : Prefix := ⟨[254,222,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2500 : check case4 (knownBool case4) 45 node4S2500 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2499 (.nil))

def node4S2501 : Prefix := ⟨[222,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2501 : check case4 (knownBool case4) 46 node4S2501 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2493 (.cons node4P2494 (.cons node4P2500 (.nil))))

def node4S2502 : Prefix := ⟨[215,223,222,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2502 : check case4 (knownBool case4) 42 node4S2502 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2503 : Prefix := ⟨[215,223,222,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2503 : check case4 (knownBool case4) 42 node4S2503 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2504 : Prefix := ⟨[215,223,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2504 : check case4 (knownBool case4) 43 node4S2504 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2502 (.cons node4P2503 (.nil)))

def node4S2505 : Prefix := ⟨[223,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2505 : check case4 (knownBool case4) 44 node4S2505 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P2504 (.nil))

def node4S2506 : Prefix := ⟨[223,222,220,156,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P2506 : check case4 (knownBool case4) 45 node4S2506 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2505 (.nil))

def node4S2507 : Prefix := ⟨[210,218,222,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2507 : check case4 (knownBool case4) 42 node4S2507 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2508 : Prefix := ⟨[210,218,222,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2508 : check case4 (knownBool case4) 42 node4S2508 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2509 : Prefix := ⟨[210,218,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2509 : check case4 (knownBool case4) 43 node4S2509 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2507 (.cons node4P2508 (.nil)))

def node4S2510 : Prefix := ⟨[250,218,222,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2510 : check case4 (knownBool case4) 42 node4S2510 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2511 : Prefix := ⟨[250,218,222,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2511 : check case4 (knownBool case4) 42 node4S2511 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2512 : Prefix := ⟨[250,218,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2512 : check case4 (knownBool case4) 43 node4S2512 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2510 (.cons node4P2511 (.nil)))

def node4S2513 : Prefix := ⟨[218,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2513 : check case4 (knownBool case4) 44 node4S2513 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2509 (.cons node4P2512 (.nil)))

def node4S2514 : Prefix := ⟨[218,222,220,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2514 : check case4 (knownBool case4) 45 node4S2514 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2513 (.nil))

def node4S2515 : Prefix := ⟨[250,254,222,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2515 : check case4 (knownBool case4) 42 node4S2515 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2516 : Prefix := ⟨[250,254,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2516 : check case4 (knownBool case4) 43 node4S2516 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P2515 (.nil))

def node4S2517 : Prefix := ⟨[246,254,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2517 : check case4 (knownBool case4) 43 node4S2517 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fededc9c948404,35,2,3⟩) (by decide +kernel) rfl)

def node4S2518 : Prefix := ⟨[254,222,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2518 : check case4 (knownBool case4) 44 node4S2518 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2516 (.cons node4P2517 (.nil)))

def node4S2519 : Prefix := ⟨[254,222,220,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2519 : check case4 (knownBool case4) 45 node4S2519 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2518 (.nil))

def node4S2520 : Prefix := ⟨[222,220,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2520 : check case4 (knownBool case4) 46 node4S2520 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2506 (.cons node4P2514 (.cons node4P2519 (.nil))))

def node4S2521 : Prefix := ⟨[223,222,220,156,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P2521 : check case4 (knownBool case4) 45 node4S2521 = true :=
  acceptNode (p := [4,132,148,156,220,222,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfdedc9c948404,36,8,10⟩) (by decide +kernel) rfl)

def node4S2522 : Prefix := ⟨[218,222,220,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2522 : check case4 (knownBool case4) 45 node4S2522 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2523 : Prefix := ⟨[254,222,220,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2523 : check case4 (knownBool case4) 45 node4S2523 = true :=
  acceptNode (p := [4,132,148,156,220,222,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffededc9c948404,36,8,11⟩) (by decide +kernel) rfl)

def node4S2524 : Prefix := ⟨[222,220,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2524 : check case4 (knownBool case4) 46 node4S2524 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2521 (.cons node4P2522 (.cons node4P2523 (.nil))))

def node4S2525 : Prefix := ⟨[222,220,156,148,132,4],[239,175,171,139,11],254⟩
theorem node4P2525 : check case4 (knownBool case4) 47 node4S2525 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2492 (.cons node4P2501 (.cons node4P2520 (.cons node4P2524 (.nil)))))

def node4S2526 : Prefix := ⟨[210,218,216,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2526 : check case4 (knownBool case4) 42 node4S2526 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2527 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2527 : check case4 (knownBool case4) 42 node4S2527 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2528 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2528 : check case4 (knownBool case4) 43 node4S2528 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2526 (.cons node4P2527 (.nil)))

def node4S2529 : Prefix := ⟨[250,218,216,220,156,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P2529 : check case4 (knownBool case4) 42 node4S2529 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2530 : Prefix := ⟨[250,218,216,220,156,148,132,4],[246,230,238,239,175,171,139,11],255⟩
theorem node4P2530 : check case4 (knownBool case4) 42 node4S2530 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2531 : Prefix := ⟨[250,218,216,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2531 : check case4 (knownBool case4) 43 node4S2531 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2529 (.cons node4P2530 (.nil)))

def node4S2532 : Prefix := ⟨[218,216,220,156,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P2532 : check case4 (knownBool case4) 44 node4S2532 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2528 (.cons node4P2531 (.nil)))

def node4S2533 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,238,239,175,171,139,11],255⟩
theorem node4P2533 : check case4 (knownBool case4) 42 node4S2533 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2534 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P2534 : check case4 (knownBool case4) 43 node4S2534 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2533 (.nil))

def node4S2535 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P2535 : check case4 (knownBool case4) 43 node4S2535 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefadad8dc9c948404,36,9,4⟩) (by decide +kernel) rfl)

def node4S2536 : Prefix := ⟨[218,216,220,156,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P2536 : check case4 (knownBool case4) 44 node4S2536 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2534 (.cons node4P2535 (.nil)))

def node4S2537 : Prefix := ⟨[218,216,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2537 : check case4 (knownBool case4) 45 node4S2537 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2532 (.cons node4P2536 (.nil)))

def node4S2538 : Prefix := ⟨[216,220,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2538 : check case4 (knownBool case4) 46 node4S2538 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2537 (.nil))

def node4S2539 : Prefix := ⟨[218,216,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2539 : check case4 (knownBool case4) 45 node4S2539 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2540 : Prefix := ⟨[216,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2540 : check case4 (knownBool case4) 46 node4S2540 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2539 (.nil))

def node4S2541 : Prefix := ⟨[210,218,216,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2541 : check case4 (knownBool case4) 42 node4S2541 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2542 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2542 : check case4 (knownBool case4) 42 node4S2542 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2543 : Prefix := ⟨[210,218,216,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2543 : check case4 (knownBool case4) 43 node4S2543 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2541 (.cons node4P2542 (.nil)))

def node4S2544 : Prefix := ⟨[250,218,216,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2544 : check case4 (knownBool case4) 42 node4S2544 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2545 : Prefix := ⟨[254,250,218,216,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2545 : check case4 (knownBool case4) 41 node4S2545 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fefadad8dc9c948404,36,9,5⟩) (by decide +kernel) rfl)

def node4S2546 : Prefix := ⟨[250,218,216,220,156,148,132,4],[246,230,231,239,175,171,139,11],255⟩
theorem node4P2546 : check case4 (knownBool case4) 42 node4S2546 = true :=
  branchNode (fuel := 41) (xs := [254])
    (by decide +kernel) (by decide +kernel) (.cons node4P2545 (.nil))

def node4S2547 : Prefix := ⟨[250,218,216,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2547 : check case4 (knownBool case4) 43 node4S2547 = true :=
  branchNode (fuel := 42) (xs := [226,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2544 (.cons node4P2546 (.nil)))

def node4S2548 : Prefix := ⟨[218,216,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2548 : check case4 (knownBool case4) 44 node4S2548 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2543 (.cons node4P2547 (.nil)))

def node4S2549 : Prefix := ⟨[218,216,220,156,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P2549 : check case4 (knownBool case4) 45 node4S2549 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P2548 (.nil))

def node4S2550 : Prefix := ⟨[216,220,156,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P2550 : check case4 (knownBool case4) 46 node4S2550 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2549 (.nil))

def node4S2551 : Prefix := ⟨[210,218,216,220,156,148,132,4],[246,254,255,239,175,171,139,11],255⟩
theorem node4P2551 : check case4 (knownBool case4) 42 node4S2551 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2552 : Prefix := ⟨[210,218,216,220,156,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P2552 : check case4 (knownBool case4) 43 node4S2552 = true :=
  branchNode (fuel := 42) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P2551 (.nil))

def node4S2553 : Prefix := ⟨[250,218,216,220,156,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P2553 : check case4 (knownBool case4) 43 node4S2553 = true :=
  acceptNode (p := [4,132,148,156,220,216,218,250,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefadad8dc9c948404,36,9,6⟩) (by decide +kernel) rfl)

def node4S2554 : Prefix := ⟨[218,216,220,156,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P2554 : check case4 (knownBool case4) 44 node4S2554 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2552 (.cons node4P2553 (.nil)))

def node4S2555 : Prefix := ⟨[210,218,216,220,156,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P2555 : check case4 (knownBool case4) 43 node4S2555 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2556 : Prefix := ⟨[250,218,216,220,156,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P2556 : check case4 (knownBool case4) 43 node4S2556 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2557 : Prefix := ⟨[218,216,220,156,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P2557 : check case4 (knownBool case4) 44 node4S2557 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P2555 (.cons node4P2556 (.nil)))

def node4S2558 : Prefix := ⟨[218,216,220,156,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P2558 : check case4 (knownBool case4) 45 node4S2558 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P2554 (.cons node4P2557 (.nil)))

def node4S2559 : Prefix := ⟨[216,220,156,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P2559 : check case4 (knownBool case4) 46 node4S2559 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2558 (.nil))

def node4S2560 : Prefix := ⟨[216,220,156,148,132,4],[239,175,171,139,11],252⟩
theorem node4P2560 : check case4 (knownBool case4) 47 node4S2560 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P2538 (.cons node4P2540 (.cons node4P2550 (.cons node4P2559 (.nil)))))

def node4S2561 : Prefix := ⟨[254,252,220,156,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P2561 : check case4 (knownBool case4) 45 node4S2561 = true :=
  acceptNode (p := [4,132,148,156,220,252,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefcdc9c948404,36,6,10⟩) (by decide +kernel) rfl)

def node4S2562 : Prefix := ⟨[236,252,220,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2562 : check case4 (knownBool case4) 45 node4S2562 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeeecfcdc9c948404,36,12,6⟩) (by decide +kernel) rfl)

def node4S2563 : Prefix := ⟨[252,220,156,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P2563 : check case4 (knownBool case4) 46 node4S2563 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2561 (.cons node4P2562 (.nil)))

def node4S2564 : Prefix := ⟨[254,252,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2564 : check case4 (knownBool case4) 45 node4S2564 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2565 : Prefix := ⟨[236,252,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2565 : check case4 (knownBool case4) 45 node4S2565 = true :=
  acceptNode (p := [4,132,148,156,220,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcdc9c948404,36,12,7⟩) (by decide +kernel) rfl)

def node4S2566 : Prefix := ⟨[252,220,156,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P2566 : check case4 (knownBool case4) 46 node4S2566 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P2564 (.cons node4P2565 (.nil)))

def node4S2567 : Prefix := ⟨[218,250,254,252,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2567 : check case4 (knownBool case4) 41 node4S2567 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S2568 : Prefix := ⟨[250,254,252,220,156,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P2568 : check case4 (knownBool case4) 42 node4S2568 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P2567 (.nil))

def node4S2569 : Prefix := ⟨[250,254,252,220,156,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P2569 : check case4 (knownBool case4) 43 node4S2569 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P2568 (.nil))

end CoreTileLean.Enumeration

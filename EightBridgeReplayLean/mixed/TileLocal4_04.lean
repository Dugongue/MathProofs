import TileLocal4_03

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S320 : Prefix := ⟨[210,218,216,220,212,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P320 : check case4 (knownBool case4) 43 node4S320 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S321 : Prefix := ⟨[218,216,220,212,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P321 : check case4 (knownBool case4) 44 node4S321 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P320 (.nil))

def node4S322 : Prefix := ⟨[218,216,220,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P322 : check case4 (knownBool case4) 45 node4S322 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P319 (.cons node4P321 (.nil)))

def node4S323 : Prefix := ⟨[216,220,212,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P323 : check case4 (knownBool case4) 46 node4S323 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P322 (.nil))

def node4S324 : Prefix := ⟨[216,220,212,148,132,4],[191,187,171,139,11],252⟩
theorem node4P324 : check case4 (knownBool case4) 47 node4S324 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P323 (.nil))

def node4S325 : Prefix := ⟨[254,252,220,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P325 : check case4 (knownBool case4) 45 node4S325 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefcdcd4948404,34,10,7⟩) (by decide +kernel) rfl)

def node4S326 : Prefix := ⟨[236,252,220,212,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P326 : check case4 (knownBool case4) 45 node4S326 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S327 : Prefix := ⟨[252,220,212,148,132,4],[255,191,187,171,139,11],252⟩
theorem node4P327 : check case4 (knownBool case4) 46 node4S327 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P325 (.cons node4P326 (.nil)))

def node4S328 : Prefix := ⟨[252,220,212,148,132,4],[191,187,171,139,11],252⟩
theorem node4P328 : check case4 (knownBool case4) 47 node4S328 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P327 (.nil))

def node4S329 : Prefix := ⟨[220,212,148,132,4],[191,187,171,139,11],252⟩
theorem node4P329 : check case4 (knownBool case4) 48 node4S329 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P310 (.cons node4P315 (.cons node4P324 (.cons node4P328 (.nil)))))

def node4S330 : Prefix := ⟨[220,212,148,132,4],[187,171,139,11],248⟩
theorem node4P330 : check case4 (knownBool case4) 49 node4S330 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P307 (.cons node4P329 (.nil)))

def node4S331 : Prefix := ⟨[212,148,132,4],[187,171,139,11],240⟩
theorem node4P331 : check case4 (knownBool case4) 50 node4S331 = true :=
  branchNode (fuel := 49) (xs := [214,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P285 (.cons node4P330 (.nil)))

def node4S332 : Prefix := ⟨[221,223,215,214,212,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P332 : check case4 (knownBool case4) 42 node4S332 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S333 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P333 : check case4 (knownBool case4) 43 node4S333 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P332 (.nil))

def node4S334 : Prefix := ⟨[223,215,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P334 : check case4 (knownBool case4) 44 node4S334 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P333 (.nil))

def node4S335 : Prefix := ⟨[223,215,214,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P335 : check case4 (knownBool case4) 45 node4S335 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P334 (.nil))

def node4S336 : Prefix := ⟨[215,214,212,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P336 : check case4 (knownBool case4) 46 node4S336 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P335 (.nil))

def node4S337 : Prefix := ⟨[221,223,215,214,212,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P337 : check case4 (knownBool case4) 42 node4S337 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S338 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P338 : check case4 (knownBool case4) 43 node4S338 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P337 (.nil))

def node4S339 : Prefix := ⟨[223,215,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P339 : check case4 (knownBool case4) 44 node4S339 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P338 (.nil))

def node4S340 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P340 : check case4 (knownBool case4) 43 node4S340 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S341 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P341 : check case4 (knownBool case4) 43 node4S341 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeffdfd7d6d4948404,34,5,1⟩) (by decide +kernel) rfl)

def node4S342 : Prefix := ⟨[223,215,214,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P342 : check case4 (knownBool case4) 44 node4S342 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P340 (.cons node4P341 (.nil)))

def node4S343 : Prefix := ⟨[223,215,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P343 : check case4 (knownBool case4) 45 node4S343 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P339 (.cons node4P342 (.nil)))

def node4S344 : Prefix := ⟨[215,214,212,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P344 : check case4 (knownBool case4) 46 node4S344 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P343 (.nil))

def node4S345 : Prefix := ⟨[223,215,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P345 : check case4 (knownBool case4) 45 node4S345 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S346 : Prefix := ⟨[215,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P346 : check case4 (knownBool case4) 46 node4S346 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P345 (.nil))

def node4S347 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P347 : check case4 (knownBool case4) 43 node4S347 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S348 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P348 : check case4 (knownBool case4) 43 node4S348 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeffdfd7d6d4948404,34,5,2⟩) (by decide +kernel) rfl)

def node4S349 : Prefix := ⟨[223,215,214,212,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P349 : check case4 (knownBool case4) 44 node4S349 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P347 (.cons node4P348 (.nil)))

def node4S350 : Prefix := ⟨[221,223,215,214,212,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P350 : check case4 (knownBool case4) 43 node4S350 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S351 : Prefix := ⟨[223,215,214,212,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P351 : check case4 (knownBool case4) 44 node4S351 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P350 (.nil))

def node4S352 : Prefix := ⟨[223,215,214,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P352 : check case4 (knownBool case4) 45 node4S352 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P349 (.cons node4P351 (.nil)))

def node4S353 : Prefix := ⟨[215,214,212,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P353 : check case4 (knownBool case4) 46 node4S353 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P352 (.nil))

def node4S354 : Prefix := ⟨[215,214,212,148,132,4],[234,235,171,139,11],243⟩
theorem node4P354 : check case4 (knownBool case4) 47 node4S354 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P336 (.cons node4P344 (.cons node4P346 (.cons node4P353 (.nil)))))

def node4S355 : Prefix := ⟨[216,218,210,214,212,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P355 : check case4 (knownBool case4) 42 node4S355 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S356 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P356 : check case4 (knownBool case4) 43 node4S356 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P355 (.nil))

def node4S357 : Prefix := ⟨[218,210,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P357 : check case4 (knownBool case4) 44 node4S357 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P356 (.nil))

def node4S358 : Prefix := ⟨[218,210,214,212,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P358 : check case4 (knownBool case4) 45 node4S358 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P357 (.nil))

def node4S359 : Prefix := ⟨[210,214,212,148,132,4],[232,234,235,171,139,11],247⟩
theorem node4P359 : check case4 (knownBool case4) 46 node4S359 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P358 (.nil))

def node4S360 : Prefix := ⟨[216,218,210,214,212,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P360 : check case4 (knownBool case4) 42 node4S360 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S361 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P361 : check case4 (knownBool case4) 43 node4S361 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P360 (.nil))

def node4S362 : Prefix := ⟨[218,210,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P362 : check case4 (knownBool case4) 44 node4S362 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P361 (.nil))

def node4S363 : Prefix := ⟨[216,218,210,214,212,148,132,4],[255,254,238,234,235,171,139,11],255⟩
theorem node4P363 : check case4 (knownBool case4) 42 node4S363 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S364 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P364 : check case4 (knownBool case4) 43 node4S364 = true :=
  branchNode (fuel := 42) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P363 (.nil))

def node4S365 : Prefix := ⟨[218,210,214,212,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P365 : check case4 (knownBool case4) 44 node4S365 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P364 (.nil))

def node4S366 : Prefix := ⟨[218,210,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P366 : check case4 (knownBool case4) 45 node4S366 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P362 (.cons node4P365 (.nil)))

def node4S367 : Prefix := ⟨[210,214,212,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P367 : check case4 (knownBool case4) 46 node4S367 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P366 (.nil))

def node4S368 : Prefix := ⟨[218,210,214,212,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P368 : check case4 (knownBool case4) 45 node4S368 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S369 : Prefix := ⟨[210,214,212,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P369 : check case4 (knownBool case4) 46 node4S369 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P368 (.nil))

def node4S370 : Prefix := ⟨[218,210,214,212,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P370 : check case4 (knownBool case4) 45 node4S370 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadad2d6d4948404,34,6,1⟩) (by decide +kernel) rfl)

def node4S371 : Prefix := ⟨[210,214,212,148,132,4],[250,234,235,171,139,11],247⟩
theorem node4P371 : check case4 (knownBool case4) 46 node4S371 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P370 (.nil))

def node4S372 : Prefix := ⟨[210,214,212,148,132,4],[234,235,171,139,11],247⟩
theorem node4P372 : check case4 (knownBool case4) 47 node4S372 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P359 (.cons node4P367 (.cons node4P369 (.cons node4P371 (.nil)))))

def node4S373 : Prefix := ⟨[221,223,222,214,212,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P373 : check case4 (knownBool case4) 42 node4S373 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S374 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P374 : check case4 (knownBool case4) 43 node4S374 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P373 (.nil))

def node4S375 : Prefix := ⟨[223,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P375 : check case4 (knownBool case4) 44 node4S375 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P374 (.nil))

def node4S376 : Prefix := ⟨[223,222,214,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P376 : check case4 (knownBool case4) 45 node4S376 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P375 (.nil))

def node4S377 : Prefix := ⟨[216,218,222,214,212,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P377 : check case4 (knownBool case4) 42 node4S377 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S378 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P378 : check case4 (knownBool case4) 43 node4S378 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P377 (.nil))

def node4S379 : Prefix := ⟨[218,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P379 : check case4 (knownBool case4) 44 node4S379 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P378 (.nil))

def node4S380 : Prefix := ⟨[218,222,214,212,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P380 : check case4 (knownBool case4) 45 node4S380 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P379 (.nil))

def node4S381 : Prefix := ⟨[252,254,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P381 : check case4 (knownBool case4) 43 node4S381 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfeded6d4948404,34,12,0⟩) (by decide +kernel) rfl)

def node4S382 : Prefix := ⟨[254,222,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P382 : check case4 (knownBool case4) 44 node4S382 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P381 (.nil))

def node4S383 : Prefix := ⟨[254,222,214,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P383 : check case4 (knownBool case4) 45 node4S383 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P382 (.nil))

def node4S384 : Prefix := ⟨[222,214,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P384 : check case4 (knownBool case4) 46 node4S384 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P376 (.cons node4P380 (.cons node4P383 (.nil))))

def node4S385 : Prefix := ⟨[221,223,222,214,212,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P385 : check case4 (knownBool case4) 42 node4S385 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S386 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P386 : check case4 (knownBool case4) 43 node4S386 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P385 (.nil))

def node4S387 : Prefix := ⟨[223,222,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P387 : check case4 (knownBool case4) 44 node4S387 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P386 (.nil))

def node4S388 : Prefix := ⟨[223,222,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P388 : check case4 (knownBool case4) 45 node4S388 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P387 (.nil))

def node4S389 : Prefix := ⟨[216,218,222,214,212,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P389 : check case4 (knownBool case4) 42 node4S389 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S390 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P390 : check case4 (knownBool case4) 43 node4S390 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P389 (.nil))

def node4S391 : Prefix := ⟨[218,222,214,212,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P391 : check case4 (knownBool case4) 44 node4S391 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P390 (.nil))

def node4S392 : Prefix := ⟨[218,222,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P392 : check case4 (knownBool case4) 45 node4S392 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P391 (.nil))

def node4S393 : Prefix := ⟨[254,222,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P393 : check case4 (knownBool case4) 45 node4S393 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeded6d4948404,34,7,7⟩) (by decide +kernel) rfl)

def node4S394 : Prefix := ⟨[222,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P394 : check case4 (knownBool case4) 46 node4S394 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P388 (.cons node4P392 (.cons node4P393 (.nil))))

def node4S395 : Prefix := ⟨[223,222,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P395 : check case4 (knownBool case4) 45 node4S395 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S396 : Prefix := ⟨[218,222,214,212,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P396 : check case4 (knownBool case4) 45 node4S396 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S397 : Prefix := ⟨[252,254,222,214,212,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P397 : check case4 (knownBool case4) 42 node4S397 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S398 : Prefix := ⟨[252,254,222,214,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P398 : check case4 (knownBool case4) 43 node4S398 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P397 (.nil))

def node4S399 : Prefix := ⟨[254,222,214,212,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P399 : check case4 (knownBool case4) 44 node4S399 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P398 (.nil))

def node4S400 : Prefix := ⟨[254,222,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P400 : check case4 (knownBool case4) 45 node4S400 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P399 (.nil))

def node4S401 : Prefix := ⟨[222,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P401 : check case4 (knownBool case4) 46 node4S401 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P395 (.cons node4P396 (.cons node4P400 (.nil))))

def node4S402 : Prefix := ⟨[223,222,214,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P402 : check case4 (knownBool case4) 45 node4S402 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S403 : Prefix := ⟨[218,222,214,212,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P403 : check case4 (knownBool case4) 45 node4S403 = true :=
  acceptNode (p := [4,132,148,212,214,222,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadaded6d4948404,34,7,8⟩) (by decide +kernel) rfl)

def node4S404 : Prefix := ⟨[254,222,214,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P404 : check case4 (knownBool case4) 45 node4S404 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeded6d4948404,34,7,9⟩) (by decide +kernel) rfl)

def node4S405 : Prefix := ⟨[222,214,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P405 : check case4 (knownBool case4) 46 node4S405 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P402 (.cons node4P403 (.cons node4P404 (.nil))))

def node4S406 : Prefix := ⟨[222,214,212,148,132,4],[234,235,171,139,11],251⟩
theorem node4P406 : check case4 (knownBool case4) 47 node4S406 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P384 (.cons node4P394 (.cons node4P401 (.cons node4P405 (.nil)))))

def node4S407 : Prefix := ⟨[252,254,246,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P407 : check case4 (knownBool case4) 43 node4S407 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfef6d6d4948404,33,11,2⟩) (by decide +kernel) rfl)

def node4S408 : Prefix := ⟨[254,246,214,212,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P408 : check case4 (knownBool case4) 44 node4S408 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P407 (.nil))

def node4S409 : Prefix := ⟨[254,246,214,212,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P409 : check case4 (knownBool case4) 45 node4S409 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P408 (.nil))

def node4S410 : Prefix := ⟨[230,246,214,212,148,132,4],[236,232,234,235,171,139,11],247⟩
theorem node4P410 : check case4 (knownBool case4) 44 node4S410 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S411 : Prefix := ⟨[230,246,214,212,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P411 : check case4 (knownBool case4) 45 node4S411 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P410 (.nil))

def node4S412 : Prefix := ⟨[246,214,212,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P412 : check case4 (knownBool case4) 46 node4S412 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P409 (.cons node4P411 (.nil)))

def node4S413 : Prefix := ⟨[254,246,214,212,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P413 : check case4 (knownBool case4) 45 node4S413 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefef6d6d4948404,34,7,10⟩) (by decide +kernel) rfl)

def node4S414 : Prefix := ⟨[230,246,214,212,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P414 : check case4 (knownBool case4) 45 node4S414 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeee6f6d6d4948404,34,7,11⟩) (by decide +kernel) rfl)

def node4S415 : Prefix := ⟨[246,214,212,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P415 : check case4 (knownBool case4) 46 node4S415 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P413 (.cons node4P414 (.nil)))

def node4S416 : Prefix := ⟨[254,246,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P416 : check case4 (knownBool case4) 45 node4S416 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S417 : Prefix := ⟨[230,246,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P417 : check case4 (knownBool case4) 45 node4S417 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6d6d4948404,34,7,12⟩) (by decide +kernel) rfl)

def node4S418 : Prefix := ⟨[246,214,212,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P418 : check case4 (knownBool case4) 46 node4S418 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P416 (.cons node4P417 (.nil)))

def node4S419 : Prefix := ⟨[254,246,214,212,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P419 : check case4 (knownBool case4) 45 node4S419 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafef6d6d4948404,34,7,13⟩) (by decide +kernel) rfl)

def node4S420 : Prefix := ⟨[230,246,214,212,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P420 : check case4 (knownBool case4) 45 node4S420 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S421 : Prefix := ⟨[246,214,212,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P421 : check case4 (knownBool case4) 46 node4S421 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P419 (.cons node4P420 (.nil)))

def node4S422 : Prefix := ⟨[246,214,212,148,132,4],[234,235,171,139,11],243⟩
theorem node4P422 : check case4 (knownBool case4) 47 node4S422 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P412 (.cons node4P415 (.cons node4P418 (.cons node4P421 (.nil)))))

def node4S423 : Prefix := ⟨[214,212,148,132,4],[234,235,171,139,11],243⟩
theorem node4P423 : check case4 (knownBool case4) 48 node4S423 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P354 (.cons node4P372 (.cons node4P406 (.cons node4P422 (.nil)))))

def node4S424 : Prefix := ⟨[221,223,215,214,212,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P424 : check case4 (knownBool case4) 42 node4S424 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S425 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P425 : check case4 (knownBool case4) 43 node4S425 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P424 (.nil))

def node4S426 : Prefix := ⟨[223,215,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P426 : check case4 (knownBool case4) 44 node4S426 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P425 (.nil))

def node4S427 : Prefix := ⟨[221,223,215,214,212,148,132,4],[250,254,238,239,235,171,139,11],255⟩
theorem node4P427 : check case4 (knownBool case4) 42 node4S427 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S428 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P428 : check case4 (knownBool case4) 43 node4S428 = true :=
  branchNode (fuel := 42) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P427 (.nil))

def node4S429 : Prefix := ⟨[223,215,214,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P429 : check case4 (knownBool case4) 44 node4S429 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P428 (.nil))

def node4S430 : Prefix := ⟨[223,215,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P430 : check case4 (knownBool case4) 45 node4S430 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P426 (.cons node4P429 (.nil)))

def node4S431 : Prefix := ⟨[215,214,212,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P431 : check case4 (knownBool case4) 46 node4S431 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P430 (.nil))

def node4S432 : Prefix := ⟨[221,223,215,214,212,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P432 : check case4 (knownBool case4) 42 node4S432 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S433 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P433 : check case4 (knownBool case4) 43 node4S433 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P432 (.nil))

def node4S434 : Prefix := ⟨[223,215,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P434 : check case4 (knownBool case4) 44 node4S434 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P433 (.nil))

def node4S435 : Prefix := ⟨[223,215,214,212,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P435 : check case4 (knownBool case4) 45 node4S435 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P434 (.nil))

def node4S436 : Prefix := ⟨[215,214,212,148,132,4],[237,239,235,171,139,11],247⟩
theorem node4P436 : check case4 (knownBool case4) 46 node4S436 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P435 (.nil))

def node4S437 : Prefix := ⟨[223,215,214,212,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P437 : check case4 (knownBool case4) 45 node4S437 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S438 : Prefix := ⟨[215,214,212,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P438 : check case4 (knownBool case4) 46 node4S438 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P437 (.nil))

def node4S439 : Prefix := ⟨[223,215,214,212,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P439 : check case4 (knownBool case4) 45 node4S439 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfd7d6d4948404,34,7,14⟩) (by decide +kernel) rfl)

def node4S440 : Prefix := ⟨[215,214,212,148,132,4],[255,239,235,171,139,11],247⟩
theorem node4P440 : check case4 (knownBool case4) 46 node4S440 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P439 (.nil))

def node4S441 : Prefix := ⟨[215,214,212,148,132,4],[239,235,171,139,11],247⟩
theorem node4P441 : check case4 (knownBool case4) 47 node4S441 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P431 (.cons node4P436 (.cons node4P438 (.cons node4P440 (.nil)))))

def node4S442 : Prefix := ⟨[216,218,210,214,212,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P442 : check case4 (knownBool case4) 42 node4S442 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S443 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P443 : check case4 (knownBool case4) 43 node4S443 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P442 (.nil))

def node4S444 : Prefix := ⟨[218,210,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P444 : check case4 (knownBool case4) 44 node4S444 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P443 (.nil))

def node4S445 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P445 : check case4 (knownBool case4) 43 node4S445 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S446 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P446 : check case4 (knownBool case4) 43 node4S446 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefadad2d6d4948404,34,8,1⟩) (by decide +kernel) rfl)

def node4S447 : Prefix := ⟨[218,210,214,212,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P447 : check case4 (knownBool case4) 44 node4S447 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P445 (.cons node4P446 (.nil)))

def node4S448 : Prefix := ⟨[218,210,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P448 : check case4 (knownBool case4) 45 node4S448 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P444 (.cons node4P447 (.nil)))

def node4S449 : Prefix := ⟨[210,214,212,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P449 : check case4 (knownBool case4) 46 node4S449 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P448 (.nil))

def node4S450 : Prefix := ⟨[216,218,210,214,212,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P450 : check case4 (knownBool case4) 42 node4S450 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S451 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P451 : check case4 (knownBool case4) 43 node4S451 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P450 (.nil))

def node4S452 : Prefix := ⟨[218,210,214,212,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P452 : check case4 (knownBool case4) 44 node4S452 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P451 (.nil))

def node4S453 : Prefix := ⟨[218,210,214,212,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P453 : check case4 (knownBool case4) 45 node4S453 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P452 (.nil))

def node4S454 : Prefix := ⟨[210,214,212,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P454 : check case4 (knownBool case4) 46 node4S454 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P453 (.nil))

def node4S455 : Prefix := ⟨[218,210,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P455 : check case4 (knownBool case4) 45 node4S455 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S456 : Prefix := ⟨[210,214,212,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P456 : check case4 (knownBool case4) 46 node4S456 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P455 (.nil))

def node4S457 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P457 : check case4 (knownBool case4) 43 node4S457 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S458 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P458 : check case4 (knownBool case4) 43 node4S458 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefadad2d6d4948404,34,8,2⟩) (by decide +kernel) rfl)

def node4S459 : Prefix := ⟨[218,210,214,212,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P459 : check case4 (knownBool case4) 44 node4S459 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P457 (.cons node4P458 (.nil)))

def node4S460 : Prefix := ⟨[216,218,210,214,212,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P460 : check case4 (knownBool case4) 43 node4S460 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S461 : Prefix := ⟨[218,210,214,212,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P461 : check case4 (knownBool case4) 44 node4S461 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P460 (.nil))

def node4S462 : Prefix := ⟨[218,210,214,212,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P462 : check case4 (knownBool case4) 45 node4S462 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P459 (.cons node4P461 (.nil)))

def node4S463 : Prefix := ⟨[210,214,212,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P463 : check case4 (knownBool case4) 46 node4S463 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P462 (.nil))

def node4S464 : Prefix := ⟨[210,214,212,148,132,4],[239,235,171,139,11],246⟩
theorem node4P464 : check case4 (knownBool case4) 47 node4S464 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P449 (.cons node4P454 (.cons node4P456 (.cons node4P463 (.nil)))))

def node4S465 : Prefix := ⟨[221,223,222,214,212,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P465 : check case4 (knownBool case4) 42 node4S465 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S466 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P466 : check case4 (knownBool case4) 43 node4S466 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P465 (.nil))

def node4S467 : Prefix := ⟨[223,222,214,212,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P467 : check case4 (knownBool case4) 44 node4S467 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P466 (.nil))

def node4S468 : Prefix := ⟨[223,222,214,212,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P468 : check case4 (knownBool case4) 45 node4S468 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P467 (.nil))

def node4S469 : Prefix := ⟨[216,218,222,214,212,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P469 : check case4 (knownBool case4) 42 node4S469 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

end CoreTileLean.Enumeration

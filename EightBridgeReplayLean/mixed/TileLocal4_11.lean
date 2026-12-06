import TileLocal4_10

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1370 : Prefix := ⟨[210,214,150,148,132,4],[232,234,235,171,139,11],247⟩
theorem node4P1370 : check case4 (knownBool case4) 46 node4S1370 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1369 (.nil))

def node4S1371 : Prefix := ⟨[216,218,210,214,150,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P1371 : check case4 (knownBool case4) 42 node4S1371 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1372 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,238,234,235,171,139,11],255⟩
theorem node4P1372 : check case4 (knownBool case4) 42 node4S1372 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1373 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1373 : check case4 (knownBool case4) 43 node4S1373 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1371 (.cons node4P1372 (.nil)))

def node4S1374 : Prefix := ⟨[218,210,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1374 : check case4 (knownBool case4) 44 node4S1374 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1373 (.nil))

def node4S1375 : Prefix := ⟨[216,218,210,214,150,148,132,4],[255,254,238,234,235,171,139,11],255⟩
theorem node4P1375 : check case4 (knownBool case4) 42 node4S1375 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1376 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,238,234,235,171,139,11],255⟩
theorem node4P1376 : check case4 (knownBool case4) 42 node4S1376 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1377 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P1377 : check case4 (knownBool case4) 43 node4S1377 = true :=
  branchNode (fuel := 42) (xs := [255,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1375 (.cons node4P1376 (.nil)))

def node4S1378 : Prefix := ⟨[218,210,214,150,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P1378 : check case4 (knownBool case4) 44 node4S1378 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1377 (.nil))

def node4S1379 : Prefix := ⟨[218,210,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1379 : check case4 (knownBool case4) 45 node4S1379 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1374 (.cons node4P1378 (.nil)))

def node4S1380 : Prefix := ⟨[210,214,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1380 : check case4 (knownBool case4) 46 node4S1380 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1379 (.nil))

def node4S1381 : Prefix := ⟨[218,210,214,150,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P1381 : check case4 (knownBool case4) 45 node4S1381 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1382 : Prefix := ⟨[210,214,150,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P1382 : check case4 (knownBool case4) 46 node4S1382 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1381 (.nil))

def node4S1383 : Prefix := ⟨[218,210,214,150,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P1383 : check case4 (knownBool case4) 45 node4S1383 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadad2d696948404,35,6,1⟩) (by decide +kernel) rfl)

def node4S1384 : Prefix := ⟨[210,214,150,148,132,4],[250,234,235,171,139,11],247⟩
theorem node4P1384 : check case4 (knownBool case4) 46 node4S1384 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1383 (.nil))

def node4S1385 : Prefix := ⟨[210,214,150,148,132,4],[234,235,171,139,11],247⟩
theorem node4P1385 : check case4 (knownBool case4) 47 node4S1385 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1370 (.cons node4P1380 (.cons node4P1382 (.cons node4P1384 (.nil)))))

def node4S1386 : Prefix := ⟨[221,223,222,214,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1386 : check case4 (knownBool case4) 42 node4S1386 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1387 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,232,234,235,171,139,11],255⟩
theorem node4P1387 : check case4 (knownBool case4) 42 node4S1387 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1388 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1388 : check case4 (knownBool case4) 43 node4S1388 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1386 (.cons node4P1387 (.nil)))

def node4S1389 : Prefix := ⟨[223,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1389 : check case4 (knownBool case4) 44 node4S1389 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1388 (.nil))

def node4S1390 : Prefix := ⟨[223,222,214,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1390 : check case4 (knownBool case4) 45 node4S1390 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1389 (.nil))

def node4S1391 : Prefix := ⟨[216,218,222,214,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1391 : check case4 (knownBool case4) 42 node4S1391 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1392 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,232,234,235,171,139,11],255⟩
theorem node4P1392 : check case4 (knownBool case4) 42 node4S1392 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1393 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1393 : check case4 (knownBool case4) 43 node4S1393 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1391 (.cons node4P1392 (.nil)))

def node4S1394 : Prefix := ⟨[218,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1394 : check case4 (knownBool case4) 44 node4S1394 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1393 (.nil))

def node4S1395 : Prefix := ⟨[218,222,214,150,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P1395 : check case4 (knownBool case4) 45 node4S1395 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1394 (.nil))

def node4S1396 : Prefix := ⟨[252,254,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1396 : check case4 (knownBool case4) 43 node4S1396 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfeded696948404,34,12,2⟩) (by decide +kernel) rfl)

def node4S1397 : Prefix := ⟨[254,222,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1397 : check case4 (knownBool case4) 44 node4S1397 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1396 (.nil))

def node4S1398 : Prefix := ⟨[254,222,214,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1398 : check case4 (knownBool case4) 45 node4S1398 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1397 (.nil))

def node4S1399 : Prefix := ⟨[222,214,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1399 : check case4 (knownBool case4) 46 node4S1399 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1390 (.cons node4P1395 (.cons node4P1398 (.nil))))

def node4S1400 : Prefix := ⟨[221,223,222,214,150,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P1400 : check case4 (knownBool case4) 42 node4S1400 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1401 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,238,234,235,171,139,11],255⟩
theorem node4P1401 : check case4 (knownBool case4) 42 node4S1401 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1402 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1402 : check case4 (knownBool case4) 43 node4S1402 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1400 (.cons node4P1401 (.nil)))

def node4S1403 : Prefix := ⟨[223,222,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1403 : check case4 (knownBool case4) 44 node4S1403 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1402 (.nil))

def node4S1404 : Prefix := ⟨[223,222,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1404 : check case4 (knownBool case4) 45 node4S1404 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1403 (.nil))

def node4S1405 : Prefix := ⟨[216,218,222,214,150,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P1405 : check case4 (knownBool case4) 42 node4S1405 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1406 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,238,234,235,171,139,11],255⟩
theorem node4P1406 : check case4 (knownBool case4) 42 node4S1406 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1407 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1407 : check case4 (knownBool case4) 43 node4S1407 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1405 (.cons node4P1406 (.nil)))

def node4S1408 : Prefix := ⟨[218,222,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1408 : check case4 (knownBool case4) 44 node4S1408 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1407 (.nil))

def node4S1409 : Prefix := ⟨[218,222,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1409 : check case4 (knownBool case4) 45 node4S1409 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1408 (.nil))

def node4S1410 : Prefix := ⟨[254,222,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1410 : check case4 (knownBool case4) 45 node4S1410 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeded696948404,35,11,2⟩) (by decide +kernel) rfl)

def node4S1411 : Prefix := ⟨[222,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1411 : check case4 (knownBool case4) 46 node4S1411 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1404 (.cons node4P1409 (.cons node4P1410 (.nil))))

def node4S1412 : Prefix := ⟨[223,222,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1412 : check case4 (knownBool case4) 45 node4S1412 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1413 : Prefix := ⟨[218,222,214,150,148,132,4],[226,234,235,171,139,11],255⟩
theorem node4P1413 : check case4 (knownBool case4) 45 node4S1413 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1414 : Prefix := ⟨[252,254,222,214,150,148,132,4],[231,230,226,234,235,171,139,11],255⟩
theorem node4P1414 : check case4 (knownBool case4) 42 node4S1414 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1415 : Prefix := ⟨[252,254,222,214,150,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P1415 : check case4 (knownBool case4) 43 node4S1415 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P1414 (.nil))

def node4S1416 : Prefix := ⟨[254,222,214,150,148,132,4],[230,226,234,235,171,139,11],255⟩
theorem node4P1416 : check case4 (knownBool case4) 44 node4S1416 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1415 (.nil))

def node4S1417 : Prefix := ⟨[254,222,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1417 : check case4 (knownBool case4) 45 node4S1417 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1416 (.nil))

def node4S1418 : Prefix := ⟨[222,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1418 : check case4 (knownBool case4) 46 node4S1418 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1412 (.cons node4P1413 (.cons node4P1417 (.nil))))

def node4S1419 : Prefix := ⟨[223,222,214,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1419 : check case4 (knownBool case4) 45 node4S1419 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1420 : Prefix := ⟨[218,222,214,150,148,132,4],[250,234,235,171,139,11],255⟩
theorem node4P1420 : check case4 (knownBool case4) 45 node4S1420 = true :=
  acceptNode (p := [4,132,148,150,214,222,218,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafadaded696948404,35,7,2⟩) (by decide +kernel) rfl)

def node4S1421 : Prefix := ⟨[254,222,214,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1421 : check case4 (knownBool case4) 45 node4S1421 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeded696948404,35,7,3⟩) (by decide +kernel) rfl)

def node4S1422 : Prefix := ⟨[222,214,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1422 : check case4 (knownBool case4) 46 node4S1422 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1419 (.cons node4P1420 (.cons node4P1421 (.nil))))

def node4S1423 : Prefix := ⟨[222,214,150,148,132,4],[234,235,171,139,11],251⟩
theorem node4P1423 : check case4 (knownBool case4) 47 node4S1423 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1399 (.cons node4P1411 (.cons node4P1418 (.cons node4P1422 (.nil)))))

def node4S1424 : Prefix := ⟨[252,254,246,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1424 : check case4 (knownBool case4) 43 node4S1424 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfef6d696948404,33,11,5⟩) (by decide +kernel) rfl)

def node4S1425 : Prefix := ⟨[254,246,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1425 : check case4 (knownBool case4) 44 node4S1425 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1424 (.nil))

def node4S1426 : Prefix := ⟨[254,246,214,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1426 : check case4 (knownBool case4) 45 node4S1426 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1425 (.nil))

def node4S1427 : Prefix := ⟨[230,246,214,150,148,132,4],[236,232,234,235,171,139,11],247⟩
theorem node4P1427 : check case4 (knownBool case4) 44 node4S1427 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1428 : Prefix := ⟨[230,246,214,150,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P1428 : check case4 (knownBool case4) 45 node4S1428 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1427 (.nil))

def node4S1429 : Prefix := ⟨[246,214,150,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P1429 : check case4 (knownBool case4) 46 node4S1429 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1426 (.cons node4P1428 (.nil)))

def node4S1430 : Prefix := ⟨[254,246,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1430 : check case4 (knownBool case4) 45 node4S1430 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefef6d696948404,35,8,2⟩) (by decide +kernel) rfl)

def node4S1431 : Prefix := ⟨[230,246,214,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1431 : check case4 (knownBool case4) 45 node4S1431 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeee6f6d696948404,35,8,3⟩) (by decide +kernel) rfl)

def node4S1432 : Prefix := ⟨[246,214,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1432 : check case4 (knownBool case4) 46 node4S1432 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1430 (.cons node4P1431 (.nil)))

def node4S1433 : Prefix := ⟨[254,246,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1433 : check case4 (knownBool case4) 45 node4S1433 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1434 : Prefix := ⟨[230,246,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1434 : check case4 (knownBool case4) 45 node4S1434 = true :=
  acceptNode (p := [4,132,148,150,214,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6d696948404,35,8,4⟩) (by decide +kernel) rfl)

def node4S1435 : Prefix := ⟨[246,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1435 : check case4 (knownBool case4) 46 node4S1435 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1433 (.cons node4P1434 (.nil)))

def node4S1436 : Prefix := ⟨[254,246,214,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1436 : check case4 (knownBool case4) 45 node4S1436 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafef6d696948404,35,8,5⟩) (by decide +kernel) rfl)

def node4S1437 : Prefix := ⟨[230,246,214,150,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P1437 : check case4 (knownBool case4) 45 node4S1437 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1438 : Prefix := ⟨[246,214,150,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P1438 : check case4 (knownBool case4) 46 node4S1438 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1436 (.cons node4P1437 (.nil)))

def node4S1439 : Prefix := ⟨[246,214,150,148,132,4],[234,235,171,139,11],243⟩
theorem node4P1439 : check case4 (knownBool case4) 47 node4S1439 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1429 (.cons node4P1432 (.cons node4P1435 (.cons node4P1438 (.nil)))))

def node4S1440 : Prefix := ⟨[214,150,148,132,4],[234,235,171,139,11],243⟩
theorem node4P1440 : check case4 (knownBool case4) 48 node4S1440 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1364 (.cons node4P1385 (.cons node4P1423 (.cons node4P1439 (.nil)))))

def node4S1441 : Prefix := ⟨[221,223,215,214,150,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P1441 : check case4 (knownBool case4) 42 node4S1441 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1442 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,238,239,235,171,139,11],255⟩
theorem node4P1442 : check case4 (knownBool case4) 42 node4S1442 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1443 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1443 : check case4 (knownBool case4) 43 node4S1443 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1441 (.cons node4P1442 (.nil)))

def node4S1444 : Prefix := ⟨[223,215,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1444 : check case4 (knownBool case4) 44 node4S1444 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1443 (.nil))

def node4S1445 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,238,239,235,171,139,11],255⟩
theorem node4P1445 : check case4 (knownBool case4) 42 node4S1445 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1446 : Prefix := ⟨[221,223,215,214,150,148,132,4],[250,254,238,239,235,171,139,11],255⟩
theorem node4P1446 : check case4 (knownBool case4) 42 node4S1446 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1447 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P1447 : check case4 (knownBool case4) 43 node4S1447 = true :=
  branchNode (fuel := 42) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1445 (.cons node4P1446 (.nil)))

def node4S1448 : Prefix := ⟨[223,215,214,150,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P1448 : check case4 (knownBool case4) 44 node4S1448 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1447 (.nil))

def node4S1449 : Prefix := ⟨[223,215,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1449 : check case4 (knownBool case4) 45 node4S1449 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1444 (.cons node4P1448 (.nil)))

def node4S1450 : Prefix := ⟨[215,214,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1450 : check case4 (knownBool case4) 46 node4S1450 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1449 (.nil))

def node4S1451 : Prefix := ⟨[221,223,215,214,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1451 : check case4 (knownBool case4) 42 node4S1451 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1452 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,237,239,235,171,139,11],255⟩
theorem node4P1452 : check case4 (knownBool case4) 42 node4S1452 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1453 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1453 : check case4 (knownBool case4) 43 node4S1453 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1451 (.cons node4P1452 (.nil)))

def node4S1454 : Prefix := ⟨[223,215,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1454 : check case4 (knownBool case4) 44 node4S1454 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1453 (.nil))

def node4S1455 : Prefix := ⟨[223,215,214,150,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P1455 : check case4 (knownBool case4) 45 node4S1455 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1454 (.nil))

def node4S1456 : Prefix := ⟨[215,214,150,148,132,4],[237,239,235,171,139,11],247⟩
theorem node4P1456 : check case4 (knownBool case4) 46 node4S1456 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1455 (.nil))

def node4S1457 : Prefix := ⟨[223,215,214,150,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P1457 : check case4 (knownBool case4) 45 node4S1457 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1458 : Prefix := ⟨[215,214,150,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P1458 : check case4 (knownBool case4) 46 node4S1458 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1457 (.nil))

def node4S1459 : Prefix := ⟨[223,215,214,150,148,132,4],[255,239,235,171,139,11],255⟩
theorem node4P1459 : check case4 (knownBool case4) 45 node4S1459 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefffdfd7d696948404,35,9,1⟩) (by decide +kernel) rfl)

def node4S1460 : Prefix := ⟨[215,214,150,148,132,4],[255,239,235,171,139,11],247⟩
theorem node4P1460 : check case4 (knownBool case4) 46 node4S1460 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1459 (.nil))

def node4S1461 : Prefix := ⟨[215,214,150,148,132,4],[239,235,171,139,11],247⟩
theorem node4P1461 : check case4 (knownBool case4) 47 node4S1461 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1450 (.cons node4P1456 (.cons node4P1458 (.cons node4P1460 (.nil)))))

def node4S1462 : Prefix := ⟨[216,218,210,214,150,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P1462 : check case4 (knownBool case4) 42 node4S1462 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1463 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,238,239,235,171,139,11],255⟩
theorem node4P1463 : check case4 (knownBool case4) 42 node4S1463 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1464 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1464 : check case4 (knownBool case4) 43 node4S1464 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1462 (.cons node4P1463 (.nil)))

def node4S1465 : Prefix := ⟨[218,210,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1465 : check case4 (knownBool case4) 44 node4S1465 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1464 (.nil))

def node4S1466 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,238,239,235,171,139,11],255⟩
theorem node4P1466 : check case4 (knownBool case4) 42 node4S1466 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1467 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P1467 : check case4 (knownBool case4) 43 node4S1467 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1466 (.nil))

def node4S1468 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P1468 : check case4 (knownBool case4) 43 node4S1468 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefefadad2d696948404,35,10,1⟩) (by decide +kernel) rfl)

def node4S1469 : Prefix := ⟨[218,210,214,150,148,132,4],[254,238,239,235,171,139,11],255⟩
theorem node4P1469 : check case4 (knownBool case4) 44 node4S1469 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1467 (.cons node4P1468 (.nil)))

def node4S1470 : Prefix := ⟨[218,210,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1470 : check case4 (knownBool case4) 45 node4S1470 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1465 (.cons node4P1469 (.nil)))

def node4S1471 : Prefix := ⟨[210,214,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1471 : check case4 (knownBool case4) 46 node4S1471 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1470 (.nil))

def node4S1472 : Prefix := ⟨[216,218,210,214,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1472 : check case4 (knownBool case4) 42 node4S1472 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1473 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,237,239,235,171,139,11],255⟩
theorem node4P1473 : check case4 (knownBool case4) 42 node4S1473 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1474 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1474 : check case4 (knownBool case4) 43 node4S1474 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1472 (.cons node4P1473 (.nil)))

def node4S1475 : Prefix := ⟨[218,210,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1475 : check case4 (knownBool case4) 44 node4S1475 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1474 (.nil))

def node4S1476 : Prefix := ⟨[218,210,214,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1476 : check case4 (knownBool case4) 45 node4S1476 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1475 (.nil))

def node4S1477 : Prefix := ⟨[210,214,150,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P1477 : check case4 (knownBool case4) 46 node4S1477 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1476 (.nil))

def node4S1478 : Prefix := ⟨[218,210,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1478 : check case4 (knownBool case4) 45 node4S1478 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1479 : Prefix := ⟨[210,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1479 : check case4 (knownBool case4) 46 node4S1479 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1478 (.nil))

def node4S1480 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,255,239,235,171,139,11],255⟩
theorem node4P1480 : check case4 (knownBool case4) 42 node4S1480 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1481 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P1481 : check case4 (knownBool case4) 43 node4S1481 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1480 (.nil))

def node4S1482 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P1482 : check case4 (knownBool case4) 43 node4S1482 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffefadad2d696948404,35,10,2⟩) (by decide +kernel) rfl)

def node4S1483 : Prefix := ⟨[218,210,214,150,148,132,4],[254,255,239,235,171,139,11],255⟩
theorem node4P1483 : check case4 (knownBool case4) 44 node4S1483 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1481 (.cons node4P1482 (.nil)))

def node4S1484 : Prefix := ⟨[216,218,210,214,150,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P1484 : check case4 (knownBool case4) 43 node4S1484 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1485 : Prefix := ⟨[218,210,214,150,148,132,4],[223,255,239,235,171,139,11],254⟩
theorem node4P1485 : check case4 (knownBool case4) 44 node4S1485 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1484 (.nil))

def node4S1486 : Prefix := ⟨[218,210,214,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1486 : check case4 (knownBool case4) 45 node4S1486 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1483 (.cons node4P1485 (.nil)))

def node4S1487 : Prefix := ⟨[210,214,150,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P1487 : check case4 (knownBool case4) 46 node4S1487 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1486 (.nil))

def node4S1488 : Prefix := ⟨[210,214,150,148,132,4],[239,235,171,139,11],246⟩
theorem node4P1488 : check case4 (knownBool case4) 47 node4S1488 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1471 (.cons node4P1477 (.cons node4P1479 (.cons node4P1487 (.nil)))))

def node4S1489 : Prefix := ⟨[221,223,222,214,150,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P1489 : check case4 (knownBool case4) 42 node4S1489 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1490 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,238,239,235,171,139,11],255⟩
theorem node4P1490 : check case4 (knownBool case4) 42 node4S1490 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1491 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1491 : check case4 (knownBool case4) 43 node4S1491 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1489 (.cons node4P1490 (.nil)))

def node4S1492 : Prefix := ⟨[223,222,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1492 : check case4 (knownBool case4) 44 node4S1492 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1491 (.nil))

def node4S1493 : Prefix := ⟨[223,222,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1493 : check case4 (knownBool case4) 45 node4S1493 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1492 (.nil))

def node4S1494 : Prefix := ⟨[216,218,222,214,150,148,132,4],[232,236,238,239,235,171,139,11],255⟩
theorem node4P1494 : check case4 (knownBool case4) 42 node4S1494 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1495 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,238,239,235,171,139,11],255⟩
theorem node4P1495 : check case4 (knownBool case4) 42 node4S1495 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1496 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1496 : check case4 (knownBool case4) 43 node4S1496 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1494 (.cons node4P1495 (.nil)))

def node4S1497 : Prefix := ⟨[218,222,214,150,148,132,4],[236,238,239,235,171,139,11],255⟩
theorem node4P1497 : check case4 (knownBool case4) 44 node4S1497 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1496 (.nil))

def node4S1498 : Prefix := ⟨[218,222,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1498 : check case4 (knownBool case4) 45 node4S1498 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1497 (.nil))

def node4S1499 : Prefix := ⟨[254,222,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1499 : check case4 (knownBool case4) 45 node4S1499 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefeded696948404,35,11,3⟩) (by decide +kernel) rfl)

def node4S1500 : Prefix := ⟨[222,214,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1500 : check case4 (knownBool case4) 46 node4S1500 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1493 (.cons node4P1498 (.cons node4P1499 (.nil))))

def node4S1501 : Prefix := ⟨[221,223,222,214,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1501 : check case4 (knownBool case4) 42 node4S1501 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1502 : Prefix := ⟨[221,223,222,214,150,148,132,4],[252,236,237,239,235,171,139,11],255⟩
theorem node4P1502 : check case4 (knownBool case4) 42 node4S1502 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1503 : Prefix := ⟨[221,223,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1503 : check case4 (knownBool case4) 43 node4S1503 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1501 (.cons node4P1502 (.nil)))

def node4S1504 : Prefix := ⟨[223,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1504 : check case4 (knownBool case4) 44 node4S1504 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1503 (.nil))

def node4S1505 : Prefix := ⟨[223,222,214,150,148,132,4],[237,239,235,171,139,11],255⟩
theorem node4P1505 : check case4 (knownBool case4) 45 node4S1505 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1504 (.nil))

def node4S1506 : Prefix := ⟨[216,218,222,214,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1506 : check case4 (knownBool case4) 42 node4S1506 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1507 : Prefix := ⟨[216,218,222,214,150,148,132,4],[252,236,237,239,235,171,139,11],255⟩
theorem node4P1507 : check case4 (knownBool case4) 42 node4S1507 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1508 : Prefix := ⟨[216,218,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1508 : check case4 (knownBool case4) 43 node4S1508 = true :=
  branchNode (fuel := 42) (xs := [232,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1506 (.cons node4P1507 (.nil)))

def node4S1509 : Prefix := ⟨[218,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1509 : check case4 (knownBool case4) 44 node4S1509 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1508 (.nil))

def node4S1510 : Prefix := ⟨[218,222,214,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1510 : check case4 (knownBool case4) 45 node4S1510 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1509 (.nil))

def node4S1511 : Prefix := ⟨[252,254,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1511 : check case4 (knownBool case4) 43 node4S1511 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfeded696948404,34,13,2⟩) (by decide +kernel) rfl)

def node4S1512 : Prefix := ⟨[254,222,214,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1512 : check case4 (knownBool case4) 44 node4S1512 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1511 (.nil))

def node4S1513 : Prefix := ⟨[254,222,214,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1513 : check case4 (knownBool case4) 45 node4S1513 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1512 (.nil))

def node4S1514 : Prefix := ⟨[222,214,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1514 : check case4 (knownBool case4) 46 node4S1514 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1505 (.cons node4P1510 (.cons node4P1513 (.nil))))

def node4S1515 : Prefix := ⟨[223,222,214,150,148,132,4],[231,239,235,171,139,11],255⟩
theorem node4P1515 : check case4 (knownBool case4) 45 node4S1515 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1516 : Prefix := ⟨[218,222,214,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1516 : check case4 (knownBool case4) 45 node4S1516 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1517 : Prefix := ⟨[252,254,222,214,150,148,132,4],[226,230,231,239,235,171,139,11],255⟩
theorem node4P1517 : check case4 (knownBool case4) 42 node4S1517 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1518 : Prefix := ⟨[252,254,222,214,150,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P1518 : check case4 (knownBool case4) 43 node4S1518 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1517 (.nil))

def node4S1519 : Prefix := ⟨[254,222,214,150,148,132,4],[230,231,239,235,171,139,11],255⟩
theorem node4P1519 : check case4 (knownBool case4) 44 node4S1519 = true :=
  branchNode (fuel := 43) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1518 (.nil))

end CoreTileLean.Enumeration

import TileLocal4_09

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1220 : Prefix := ⟨[246,254,252,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1220 : check case4 (knownBool case4) 43 node4S1220 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fefcdcd4948404,34,4,3⟩) (by decide +kernel) rfl)

def node4S1221 : Prefix := ⟨[254,252,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1221 : check case4 (knownBool case4) 44 node4S1221 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1219 (.cons node4P1220 (.nil)))

def node4S1222 : Prefix := ⟨[254,252,220,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1222 : check case4 (knownBool case4) 45 node4S1222 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1221 (.nil))

def node4S1223 : Prefix := ⟨[236,252,220,212,148,132,4],[230,231,239,175,171,139,11],253⟩
theorem node4P1223 : check case4 (knownBool case4) 44 node4S1223 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1224 : Prefix := ⟨[236,252,220,212,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P1224 : check case4 (knownBool case4) 45 node4S1224 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1223 (.nil))

def node4S1225 : Prefix := ⟨[252,220,212,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P1225 : check case4 (knownBool case4) 46 node4S1225 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1222 (.cons node4P1224 (.nil)))

def node4S1226 : Prefix := ⟨[254,252,220,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1226 : check case4 (knownBool case4) 45 node4S1226 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefcdcd4948404,34,10,39⟩) (by decide +kernel) rfl)

def node4S1227 : Prefix := ⟨[236,252,220,212,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P1227 : check case4 (knownBool case4) 45 node4S1227 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1228 : Prefix := ⟨[252,220,212,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P1228 : check case4 (knownBool case4) 46 node4S1228 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1226 (.cons node4P1227 (.nil)))

def node4S1229 : Prefix := ⟨[252,220,212,148,132,4],[239,175,171,139,11],252⟩
theorem node4P1229 : check case4 (knownBool case4) 47 node4S1229 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1213 (.cons node4P1216 (.cons node4P1225 (.cons node4P1228 (.nil)))))

def node4S1230 : Prefix := ⟨[220,212,148,132,4],[239,175,171,139,11],252⟩
theorem node4P1230 : check case4 (knownBool case4) 48 node4S1230 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1140 (.cons node4P1182 (.cons node4P1210 (.cons node4P1229 (.nil)))))

def node4S1231 : Prefix := ⟨[220,212,148,132,4],[175,171,139,11],252⟩
theorem node4P1231 : check case4 (knownBool case4) 49 node4S1231 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1122 (.cons node4P1230 (.nil)))

def node4S1232 : Prefix := ⟨[212,148,132,4],[175,171,139,11],244⟩
theorem node4P1232 : check case4 (knownBool case4) 50 node4S1232 = true :=
  branchNode (fuel := 49) (xs := [214,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P1099 (.cons node4P1231 (.nil)))

def node4S1233 : Prefix := ⟨[212,148,132,4],[171,139,11],240⟩
theorem node4P1233 : check case4 (knownBool case4) 51 node4S1233 = true :=
  branchNode (fuel := 50) (xs := [187,235,170,175])
    (by decide +kernel) (by decide +kernel) (.cons node4P331 (.cons node4P702 (.cons node4P967 (.cons node4P1232 (.nil)))))

def node4S1234 : Prefix := ⟨[254,246,182,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1234 : check case4 (knownBool case4) 45 node4S1234 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafef6b696948404,35,3,0⟩) (by decide +kernel) rfl)

def node4S1235 : Prefix := ⟨[230,246,182,150,148,132,4],[218,250,186,187,171,139,11],243⟩
theorem node4P1235 : check case4 (knownBool case4) 44 node4S1235 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1236 : Prefix := ⟨[230,246,182,150,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P1236 : check case4 (knownBool case4) 45 node4S1236 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1235 (.nil))

def node4S1237 : Prefix := ⟨[246,182,150,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P1237 : check case4 (knownBool case4) 46 node4S1237 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1234 (.cons node4P1236 (.nil)))

def node4S1238 : Prefix := ⟨[246,182,150,148,132,4],[186,187,171,139,11],243⟩
theorem node4P1238 : check case4 (knownBool case4) 47 node4S1238 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1237 (.nil))

def node4S1239 : Prefix := ⟨[182,150,148,132,4],[186,187,171,139,11],179⟩
theorem node4P1239 : check case4 (knownBool case4) 48 node4S1239 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1238 (.nil))

def node4S1240 : Prefix := ⟨[254,246,182,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1240 : check case4 (knownBool case4) 45 node4S1240 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffef6b696948404,35,4,0⟩) (by decide +kernel) rfl)

def node4S1241 : Prefix := ⟨[230,246,182,150,148,132,4],[223,255,191,187,171,139,11],246⟩
theorem node4P1241 : check case4 (knownBool case4) 44 node4S1241 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1242 : Prefix := ⟨[230,246,182,150,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P1242 : check case4 (knownBool case4) 45 node4S1242 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1241 (.nil))

def node4S1243 : Prefix := ⟨[246,182,150,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P1243 : check case4 (knownBool case4) 46 node4S1243 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1240 (.cons node4P1242 (.nil)))

def node4S1244 : Prefix := ⟨[246,182,150,148,132,4],[191,187,171,139,11],246⟩
theorem node4P1244 : check case4 (knownBool case4) 47 node4S1244 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1243 (.nil))

def node4S1245 : Prefix := ⟨[182,150,148,132,4],[191,187,171,139,11],182⟩
theorem node4P1245 : check case4 (knownBool case4) 48 node4S1245 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1244 (.nil))

def node4S1246 : Prefix := ⟨[182,150,148,132,4],[187,171,139,11],178⟩
theorem node4P1246 : check case4 (knownBool case4) 49 node4S1246 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P1239 (.cons node4P1245 (.nil)))

def node4S1247 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,250,186,187,171,139,11],255⟩
theorem node4P1247 : check case4 (knownBool case4) 42 node4S1247 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1248 : Prefix := ⟨[221,223,215,214,150,148,132,4],[238,254,250,186,187,171,139,11],255⟩
theorem node4P1248 : check case4 (knownBool case4) 42 node4S1248 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1249 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1249 : check case4 (knownBool case4) 43 node4S1249 = true :=
  branchNode (fuel := 42) (xs := [252,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1247 (.cons node4P1248 (.nil)))

def node4S1250 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1250 : check case4 (knownBool case4) 43 node4S1250 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeffdfd7d696948404,35,5,0⟩) (by decide +kernel) rfl)

def node4S1251 : Prefix := ⟨[223,215,214,150,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P1251 : check case4 (knownBool case4) 44 node4S1251 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1249 (.cons node4P1250 (.nil)))

def node4S1252 : Prefix := ⟨[221,223,215,214,150,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P1252 : check case4 (knownBool case4) 43 node4S1252 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1253 : Prefix := ⟨[223,215,214,150,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P1253 : check case4 (knownBool case4) 44 node4S1253 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1252 (.nil))

def node4S1254 : Prefix := ⟨[223,215,214,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1254 : check case4 (knownBool case4) 45 node4S1254 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1251 (.cons node4P1253 (.nil)))

def node4S1255 : Prefix := ⟨[215,214,150,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P1255 : check case4 (knownBool case4) 46 node4S1255 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1254 (.nil))

def node4S1256 : Prefix := ⟨[215,214,150,148,132,4],[186,187,171,139,11],243⟩
theorem node4P1256 : check case4 (knownBool case4) 47 node4S1256 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1255 (.nil))

def node4S1257 : Prefix := ⟨[218,210,214,150,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P1257 : check case4 (knownBool case4) 45 node4S1257 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadad2d696948404,35,6,0⟩) (by decide +kernel) rfl)

def node4S1258 : Prefix := ⟨[210,214,150,148,132,4],[250,186,187,171,139,11],247⟩
theorem node4P1258 : check case4 (knownBool case4) 46 node4S1258 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1257 (.nil))

def node4S1259 : Prefix := ⟨[210,214,150,148,132,4],[186,187,171,139,11],247⟩
theorem node4P1259 : check case4 (knownBool case4) 47 node4S1259 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1258 (.nil))

def node4S1260 : Prefix := ⟨[223,222,214,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1260 : check case4 (knownBool case4) 45 node4S1260 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1261 : Prefix := ⟨[218,222,214,150,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P1261 : check case4 (knownBool case4) 45 node4S1261 = true :=
  acceptNode (p := [4,132,148,150,214,222,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadaded696948404,35,7,0⟩) (by decide +kernel) rfl)

def node4S1262 : Prefix := ⟨[254,222,214,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1262 : check case4 (knownBool case4) 45 node4S1262 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeded696948404,35,7,1⟩) (by decide +kernel) rfl)

def node4S1263 : Prefix := ⟨[222,214,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1263 : check case4 (knownBool case4) 46 node4S1263 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1260 (.cons node4P1261 (.cons node4P1262 (.nil))))

def node4S1264 : Prefix := ⟨[222,214,150,148,132,4],[186,187,171,139,11],251⟩
theorem node4P1264 : check case4 (knownBool case4) 47 node4S1264 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1263 (.nil))

def node4S1265 : Prefix := ⟨[254,246,214,150,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P1265 : check case4 (knownBool case4) 45 node4S1265 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafef6d696948404,35,8,0⟩) (by decide +kernel) rfl)

def node4S1266 : Prefix := ⟨[230,246,214,150,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P1266 : check case4 (knownBool case4) 45 node4S1266 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1267 : Prefix := ⟨[246,214,150,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P1267 : check case4 (knownBool case4) 46 node4S1267 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1265 (.cons node4P1266 (.nil)))

def node4S1268 : Prefix := ⟨[246,214,150,148,132,4],[186,187,171,139,11],243⟩
theorem node4P1268 : check case4 (knownBool case4) 47 node4S1268 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1267 (.nil))

def node4S1269 : Prefix := ⟨[214,150,148,132,4],[186,187,171,139,11],243⟩
theorem node4P1269 : check case4 (knownBool case4) 48 node4S1269 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1256 (.cons node4P1259 (.cons node4P1264 (.cons node4P1268 (.nil)))))

def node4S1270 : Prefix := ⟨[223,215,214,150,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P1270 : check case4 (knownBool case4) 45 node4S1270 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfd7d696948404,35,9,0⟩) (by decide +kernel) rfl)

def node4S1271 : Prefix := ⟨[215,214,150,148,132,4],[255,191,187,171,139,11],247⟩
theorem node4P1271 : check case4 (knownBool case4) 46 node4S1271 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1270 (.nil))

def node4S1272 : Prefix := ⟨[215,214,150,148,132,4],[191,187,171,139,11],247⟩
theorem node4P1272 : check case4 (knownBool case4) 47 node4S1272 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1271 (.nil))

def node4S1273 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,254,255,191,187,171,139,11],255⟩
theorem node4P1273 : check case4 (knownBool case4) 42 node4S1273 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1274 : Prefix := ⟨[216,218,210,214,150,148,132,4],[238,254,255,191,187,171,139,11],255⟩
theorem node4P1274 : check case4 (knownBool case4) 42 node4S1274 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1275 : Prefix := ⟨[216,218,210,214,150,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1275 : check case4 (knownBool case4) 43 node4S1275 = true :=
  branchNode (fuel := 42) (xs := [252,238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1273 (.cons node4P1274 (.nil)))

def node4S1276 : Prefix := ⟨[250,218,210,214,150,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1276 : check case4 (knownBool case4) 43 node4S1276 = true :=
  acceptNode (p := [4,132,148,150,214,210,218,250,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefadad2d696948404,35,10,0⟩) (by decide +kernel) rfl)

def node4S1277 : Prefix := ⟨[218,210,214,150,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P1277 : check case4 (knownBool case4) 44 node4S1277 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1275 (.cons node4P1276 (.nil)))

def node4S1278 : Prefix := ⟨[216,218,210,214,150,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P1278 : check case4 (knownBool case4) 43 node4S1278 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1279 : Prefix := ⟨[218,210,214,150,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P1279 : check case4 (knownBool case4) 44 node4S1279 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1278 (.nil))

def node4S1280 : Prefix := ⟨[218,210,214,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1280 : check case4 (knownBool case4) 45 node4S1280 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1277 (.cons node4P1279 (.nil)))

def node4S1281 : Prefix := ⟨[210,214,150,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P1281 : check case4 (knownBool case4) 46 node4S1281 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1280 (.nil))

def node4S1282 : Prefix := ⟨[210,214,150,148,132,4],[191,187,171,139,11],246⟩
theorem node4P1282 : check case4 (knownBool case4) 47 node4S1282 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1281 (.nil))

def node4S1283 : Prefix := ⟨[223,222,214,150,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P1283 : check case4 (knownBool case4) 45 node4S1283 = true :=
  acceptNode (p := [4,132,148,150,214,222,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfded696948404,35,11,0⟩) (by decide +kernel) rfl)

def node4S1284 : Prefix := ⟨[218,222,214,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1284 : check case4 (knownBool case4) 45 node4S1284 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1285 : Prefix := ⟨[254,222,214,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1285 : check case4 (knownBool case4) 45 node4S1285 = true :=
  acceptNode (p := [4,132,148,150,214,222,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffeded696948404,35,11,1⟩) (by decide +kernel) rfl)

def node4S1286 : Prefix := ⟨[222,214,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1286 : check case4 (knownBool case4) 46 node4S1286 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1283 (.cons node4P1284 (.cons node4P1285 (.nil))))

def node4S1287 : Prefix := ⟨[222,214,150,148,132,4],[191,187,171,139,11],254⟩
theorem node4P1287 : check case4 (knownBool case4) 47 node4S1287 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1286 (.nil))

def node4S1288 : Prefix := ⟨[254,246,214,150,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P1288 : check case4 (knownBool case4) 45 node4S1288 = true :=
  acceptNode (p := [4,132,148,150,214,246,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffef6d696948404,35,8,1⟩) (by decide +kernel) rfl)

def node4S1289 : Prefix := ⟨[230,246,214,150,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P1289 : check case4 (knownBool case4) 45 node4S1289 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1290 : Prefix := ⟨[246,214,150,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P1290 : check case4 (knownBool case4) 46 node4S1290 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1288 (.cons node4P1289 (.nil)))

def node4S1291 : Prefix := ⟨[246,214,150,148,132,4],[191,187,171,139,11],246⟩
theorem node4P1291 : check case4 (knownBool case4) 47 node4S1291 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1290 (.nil))

def node4S1292 : Prefix := ⟨[214,150,148,132,4],[191,187,171,139,11],246⟩
theorem node4P1292 : check case4 (knownBool case4) 48 node4S1292 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1272 (.cons node4P1282 (.cons node4P1287 (.cons node4P1291 (.nil)))))

def node4S1293 : Prefix := ⟨[214,150,148,132,4],[187,171,139,11],242⟩
theorem node4P1293 : check case4 (knownBool case4) 49 node4S1293 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P1269 (.cons node4P1292 (.nil)))

def node4S1294 : Prefix := ⟨[150,148,132,4],[187,171,139,11],178⟩
theorem node4P1294 : check case4 (knownBool case4) 50 node4S1294 = true :=
  branchNode (fuel := 49) (xs := [182,214])
    (by decide +kernel) (by decide +kernel) (.cons node4P1246 (.cons node4P1293 (.nil)))

def node4S1295 : Prefix := ⟨[252,254,246,182,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1295 : check case4 (knownBool case4) 43 node4S1295 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,252,236,232,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae8ecfcfef6b696948404,33,11,4⟩) (by decide +kernel) rfl)

def node4S1296 : Prefix := ⟨[223,222,254,246,182,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1296 : check case4 (knownBool case4) 41 node4S1296 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1297 : Prefix := ⟨[222,254,246,182,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1297 : check case4 (knownBool case4) 42 node4S1297 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1296 (.nil))

def node4S1298 : Prefix := ⟨[222,254,246,182,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1298 : check case4 (knownBool case4) 43 node4S1298 = true :=
  branchNode (fuel := 42) (xs := [237])
    (by decide +kernel) (by decide +kernel) (.cons node4P1297 (.nil))

def node4S1299 : Prefix := ⟨[254,246,182,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1299 : check case4 (knownBool case4) 44 node4S1299 = true :=
  branchNode (fuel := 43) (xs := [252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1295 (.cons node4P1298 (.nil)))

def node4S1300 : Prefix := ⟨[254,246,182,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1300 : check case4 (knownBool case4) 45 node4S1300 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1299 (.nil))

def node4S1301 : Prefix := ⟨[230,246,182,150,148,132,4],[236,232,234,235,171,139,11],247⟩
theorem node4P1301 : check case4 (knownBool case4) 44 node4S1301 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1302 : Prefix := ⟨[230,246,182,150,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P1302 : check case4 (knownBool case4) 45 node4S1302 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1301 (.nil))

def node4S1303 : Prefix := ⟨[246,182,150,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P1303 : check case4 (knownBool case4) 46 node4S1303 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1300 (.cons node4P1302 (.nil)))

def node4S1304 : Prefix := ⟨[254,246,182,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1304 : check case4 (knownBool case4) 45 node4S1304 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefef6b696948404,35,12,0⟩) (by decide +kernel) rfl)

def node4S1305 : Prefix := ⟨[230,246,182,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1305 : check case4 (knownBool case4) 45 node4S1305 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeee6f6b696948404,35,13,0⟩) (by decide +kernel) rfl)

def node4S1306 : Prefix := ⟨[246,182,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1306 : check case4 (knownBool case4) 46 node4S1306 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1304 (.cons node4P1305 (.nil)))

def node4S1307 : Prefix := ⟨[254,246,182,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1307 : check case4 (knownBool case4) 45 node4S1307 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1308 : Prefix := ⟨[230,246,182,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1308 : check case4 (knownBool case4) 45 node4S1308 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,226,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeae2e6f6b696948404,35,13,1⟩) (by decide +kernel) rfl)

def node4S1309 : Prefix := ⟨[246,182,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1309 : check case4 (knownBool case4) 46 node4S1309 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1307 (.cons node4P1308 (.nil)))

def node4S1310 : Prefix := ⟨[254,246,182,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1310 : check case4 (knownBool case4) 45 node4S1310 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafef6b696948404,35,12,1⟩) (by decide +kernel) rfl)

def node4S1311 : Prefix := ⟨[230,246,182,150,148,132,4],[218,250,234,235,171,139,11],243⟩
theorem node4P1311 : check case4 (knownBool case4) 44 node4S1311 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1312 : Prefix := ⟨[230,246,182,150,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P1312 : check case4 (knownBool case4) 45 node4S1312 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1311 (.nil))

def node4S1313 : Prefix := ⟨[246,182,150,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P1313 : check case4 (knownBool case4) 46 node4S1313 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1310 (.cons node4P1312 (.nil)))

def node4S1314 : Prefix := ⟨[246,182,150,148,132,4],[234,235,171,139,11],243⟩
theorem node4P1314 : check case4 (knownBool case4) 47 node4S1314 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1303 (.cons node4P1306 (.cons node4P1309 (.cons node4P1313 (.nil)))))

def node4S1315 : Prefix := ⟨[182,150,148,132,4],[234,235,171,139,11],243⟩
theorem node4P1315 : check case4 (knownBool case4) 48 node4S1315 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1314 (.nil))

def node4S1316 : Prefix := ⟨[254,246,182,150,148,132,4],[238,239,235,171,139,11],255⟩
theorem node4P1316 : check case4 (knownBool case4) 45 node4S1316 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeefef6b696948404,35,12,2⟩) (by decide +kernel) rfl)

def node4S1317 : Prefix := ⟨[230,246,182,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1317 : check case4 (knownBool case4) 45 node4S1317 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,238,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefeee6f6b696948404,35,13,2⟩) (by decide +kernel) rfl)

def node4S1318 : Prefix := ⟨[246,182,150,148,132,4],[238,239,235,171,139,11],247⟩
theorem node4P1318 : check case4 (knownBool case4) 46 node4S1318 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1316 (.cons node4P1317 (.nil)))

def node4S1319 : Prefix := ⟨[252,254,246,182,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1319 : check case4 (knownBool case4) 43 node4S1319 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,252,236,237,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefedecfcfef6b696948404,34,0,4⟩) (by decide +kernel) rfl)

def node4S1320 : Prefix := ⟨[218,222,254,246,182,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1320 : check case4 (knownBool case4) 41 node4S1320 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1321 : Prefix := ⟨[222,254,246,182,150,148,132,4],[232,236,237,239,235,171,139,11],255⟩
theorem node4P1321 : check case4 (knownBool case4) 42 node4S1321 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1320 (.nil))

def node4S1322 : Prefix := ⟨[222,254,246,182,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1322 : check case4 (knownBool case4) 43 node4S1322 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1321 (.nil))

def node4S1323 : Prefix := ⟨[254,246,182,150,148,132,4],[236,237,239,235,171,139,11],255⟩
theorem node4P1323 : check case4 (knownBool case4) 44 node4S1323 = true :=
  branchNode (fuel := 43) (xs := [252,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P1319 (.cons node4P1322 (.nil)))

def node4S1324 : Prefix := ⟨[254,246,182,150,148,132,4],[237,239,235,171,139,11],254⟩
theorem node4P1324 : check case4 (knownBool case4) 45 node4S1324 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1323 (.nil))

def node4S1325 : Prefix := ⟨[230,246,182,150,148,132,4],[236,237,239,235,171,139,11],247⟩
theorem node4P1325 : check case4 (knownBool case4) 44 node4S1325 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1326 : Prefix := ⟨[230,246,182,150,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P1326 : check case4 (knownBool case4) 45 node4S1326 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1325 (.nil))

def node4S1327 : Prefix := ⟨[246,182,150,148,132,4],[237,239,235,171,139,11],246⟩
theorem node4P1327 : check case4 (knownBool case4) 46 node4S1327 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1324 (.cons node4P1326 (.nil)))

def node4S1328 : Prefix := ⟨[254,246,182,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1328 : check case4 (knownBool case4) 45 node4S1328 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1329 : Prefix := ⟨[230,246,182,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1329 : check case4 (knownBool case4) 45 node4S1329 = true :=
  acceptNode (p := [4,132,148,150,182,246,230,231,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebefe7e6f6b696948404,35,13,3⟩) (by decide +kernel) rfl)

def node4S1330 : Prefix := ⟨[246,182,150,148,132,4],[231,239,235,171,139,11],254⟩
theorem node4P1330 : check case4 (knownBool case4) 46 node4S1330 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1328 (.cons node4P1329 (.nil)))

def node4S1331 : Prefix := ⟨[254,246,182,150,148,132,4],[255,239,235,171,139,11],254⟩
theorem node4P1331 : check case4 (knownBool case4) 45 node4S1331 = true :=
  acceptNode (p := [4,132,148,150,182,246,254,255,239,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeffffef6b696948404,35,12,3⟩) (by decide +kernel) rfl)

def node4S1332 : Prefix := ⟨[230,246,182,150,148,132,4],[223,255,239,235,171,139,11],246⟩
theorem node4P1332 : check case4 (knownBool case4) 44 node4S1332 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1333 : Prefix := ⟨[230,246,182,150,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P1333 : check case4 (knownBool case4) 45 node4S1333 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1332 (.nil))

def node4S1334 : Prefix := ⟨[246,182,150,148,132,4],[255,239,235,171,139,11],246⟩
theorem node4P1334 : check case4 (knownBool case4) 46 node4S1334 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1331 (.cons node4P1333 (.nil)))

def node4S1335 : Prefix := ⟨[246,182,150,148,132,4],[239,235,171,139,11],246⟩
theorem node4P1335 : check case4 (knownBool case4) 47 node4S1335 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1318 (.cons node4P1327 (.cons node4P1330 (.cons node4P1334 (.nil)))))

def node4S1336 : Prefix := ⟨[182,150,148,132,4],[239,235,171,139,11],246⟩
theorem node4P1336 : check case4 (knownBool case4) 48 node4S1336 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1335 (.nil))

def node4S1337 : Prefix := ⟨[182,150,148,132,4],[235,171,139,11],242⟩
theorem node4P1337 : check case4 (knownBool case4) 49 node4S1337 = true :=
  branchNode (fuel := 48) (xs := [234,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P1315 (.cons node4P1336 (.nil)))

def node4S1338 : Prefix := ⟨[221,223,215,214,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1338 : check case4 (knownBool case4) 42 node4S1338 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1339 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,232,234,235,171,139,11],255⟩
theorem node4P1339 : check case4 (knownBool case4) 42 node4S1339 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1340 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1340 : check case4 (knownBool case4) 43 node4S1340 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1338 (.cons node4P1339 (.nil)))

def node4S1341 : Prefix := ⟨[223,215,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1341 : check case4 (knownBool case4) 44 node4S1341 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1340 (.nil))

def node4S1342 : Prefix := ⟨[223,215,214,150,148,132,4],[232,234,235,171,139,11],251⟩
theorem node4P1342 : check case4 (knownBool case4) 45 node4S1342 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1341 (.nil))

def node4S1343 : Prefix := ⟨[215,214,150,148,132,4],[232,234,235,171,139,11],243⟩
theorem node4P1343 : check case4 (knownBool case4) 46 node4S1343 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1342 (.nil))

def node4S1344 : Prefix := ⟨[221,223,215,214,150,148,132,4],[237,236,238,234,235,171,139,11],255⟩
theorem node4P1344 : check case4 (knownBool case4) 42 node4S1344 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1345 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,236,238,234,235,171,139,11],255⟩
theorem node4P1345 : check case4 (knownBool case4) 42 node4S1345 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1346 : Prefix := ⟨[221,223,215,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1346 : check case4 (knownBool case4) 43 node4S1346 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1344 (.cons node4P1345 (.nil)))

def node4S1347 : Prefix := ⟨[223,215,214,150,148,132,4],[236,238,234,235,171,139,11],255⟩
theorem node4P1347 : check case4 (knownBool case4) 44 node4S1347 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1346 (.nil))

def node4S1348 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,238,234,235,171,139,11],255⟩
theorem node4P1348 : check case4 (knownBool case4) 42 node4S1348 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1349 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P1349 : check case4 (knownBool case4) 43 node4S1349 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1348 (.nil))

def node4S1350 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P1350 : check case4 (knownBool case4) 43 node4S1350 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,238,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeaeefeffdfd7d696948404,35,5,1⟩) (by decide +kernel) rfl)

def node4S1351 : Prefix := ⟨[223,215,214,150,148,132,4],[254,238,234,235,171,139,11],255⟩
theorem node4P1351 : check case4 (knownBool case4) 44 node4S1351 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1349 (.cons node4P1350 (.nil)))

def node4S1352 : Prefix := ⟨[223,215,214,150,148,132,4],[238,234,235,171,139,11],255⟩
theorem node4P1352 : check case4 (knownBool case4) 45 node4S1352 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1347 (.cons node4P1351 (.nil)))

def node4S1353 : Prefix := ⟨[215,214,150,148,132,4],[238,234,235,171,139,11],247⟩
theorem node4P1353 : check case4 (knownBool case4) 46 node4S1353 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1352 (.nil))

def node4S1354 : Prefix := ⟨[223,215,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1354 : check case4 (knownBool case4) 45 node4S1354 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1355 : Prefix := ⟨[215,214,150,148,132,4],[226,234,235,171,139,11],251⟩
theorem node4P1355 : check case4 (knownBool case4) 46 node4S1355 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1354 (.nil))

def node4S1356 : Prefix := ⟨[221,223,215,214,150,148,132,4],[252,254,250,234,235,171,139,11],255⟩
theorem node4P1356 : check case4 (knownBool case4) 42 node4S1356 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1357 : Prefix := ⟨[221,223,215,214,150,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P1357 : check case4 (knownBool case4) 43 node4S1357 = true :=
  branchNode (fuel := 42) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1356 (.nil))

def node4S1358 : Prefix := ⟨[255,223,215,214,150,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P1358 : check case4 (knownBool case4) 43 node4S1358 = true :=
  acceptNode (p := [4,132,148,150,214,215,223,255,254,250,234,235,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babebeafafeffdfd7d696948404,35,5,2⟩) (by decide +kernel) rfl)

def node4S1359 : Prefix := ⟨[223,215,214,150,148,132,4],[254,250,234,235,171,139,11],255⟩
theorem node4P1359 : check case4 (knownBool case4) 44 node4S1359 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1357 (.cons node4P1358 (.nil)))

def node4S1360 : Prefix := ⟨[221,223,215,214,150,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P1360 : check case4 (knownBool case4) 43 node4S1360 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1361 : Prefix := ⟨[223,215,214,150,148,132,4],[218,250,234,235,171,139,11],251⟩
theorem node4P1361 : check case4 (knownBool case4) 44 node4S1361 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1360 (.nil))

def node4S1362 : Prefix := ⟨[223,215,214,150,148,132,4],[250,234,235,171,139,11],251⟩
theorem node4P1362 : check case4 (knownBool case4) 45 node4S1362 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1359 (.cons node4P1361 (.nil)))

def node4S1363 : Prefix := ⟨[215,214,150,148,132,4],[250,234,235,171,139,11],243⟩
theorem node4P1363 : check case4 (knownBool case4) 46 node4S1363 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1362 (.nil))

def node4S1364 : Prefix := ⟨[215,214,150,148,132,4],[234,235,171,139,11],243⟩
theorem node4P1364 : check case4 (knownBool case4) 47 node4S1364 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1343 (.cons node4P1353 (.cons node4P1355 (.cons node4P1363 (.nil)))))

def node4S1365 : Prefix := ⟨[216,218,210,214,150,148,132,4],[237,236,232,234,235,171,139,11],255⟩
theorem node4P1365 : check case4 (knownBool case4) 42 node4S1365 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1366 : Prefix := ⟨[216,218,210,214,150,148,132,4],[252,236,232,234,235,171,139,11],255⟩
theorem node4P1366 : check case4 (knownBool case4) 42 node4S1366 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1367 : Prefix := ⟨[216,218,210,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1367 : check case4 (knownBool case4) 43 node4S1367 = true :=
  branchNode (fuel := 42) (xs := [237,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1365 (.cons node4P1366 (.nil)))

def node4S1368 : Prefix := ⟨[218,210,214,150,148,132,4],[236,232,234,235,171,139,11],255⟩
theorem node4P1368 : check case4 (knownBool case4) 44 node4S1368 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P1367 (.nil))

def node4S1369 : Prefix := ⟨[218,210,214,150,148,132,4],[232,234,235,171,139,11],255⟩
theorem node4P1369 : check case4 (knownBool case4) 45 node4S1369 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1368 (.nil))

end CoreTileLean.Enumeration

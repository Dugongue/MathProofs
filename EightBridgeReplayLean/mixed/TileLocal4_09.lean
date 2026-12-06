import TileLocal4_08

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S1070 : Prefix := ⟨[250,254,222,214,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1070 : check case4 (knownBool case4) 43 node4S1070 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1069 (.nil))

def node4S1071 : Prefix := ⟨[254,222,214,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1071 : check case4 (knownBool case4) 44 node4S1071 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1068 (.cons node4P1070 (.nil)))

def node4S1072 : Prefix := ⟨[254,222,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1072 : check case4 (knownBool case4) 45 node4S1072 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1071 (.nil))

def node4S1073 : Prefix := ⟨[222,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1073 : check case4 (knownBool case4) 46 node4S1073 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1065 (.cons node4P1066 (.cons node4P1072 (.nil))))

def node4S1074 : Prefix := ⟨[223,222,214,212,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1074 : check case4 (knownBool case4) 45 node4S1074 = true :=
  acceptNode (p := [4,132,148,212,214,222,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfded6d4948404,34,7,38⟩) (by decide +kernel) rfl)

def node4S1075 : Prefix := ⟨[218,222,214,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1075 : check case4 (knownBool case4) 45 node4S1075 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1076 : Prefix := ⟨[254,222,214,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1076 : check case4 (knownBool case4) 45 node4S1076 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffeded6d4948404,34,7,39⟩) (by decide +kernel) rfl)

def node4S1077 : Prefix := ⟨[222,214,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1077 : check case4 (knownBool case4) 46 node4S1077 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1074 (.cons node4P1075 (.cons node4P1076 (.nil))))

def node4S1078 : Prefix := ⟨[222,214,212,148,132,4],[239,175,171,139,11],254⟩
theorem node4P1078 : check case4 (knownBool case4) 47 node4S1078 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1048 (.cons node4P1064 (.cons node4P1073 (.cons node4P1077 (.nil)))))

def node4S1079 : Prefix := ⟨[254,246,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1079 : check case4 (knownBool case4) 45 node4S1079 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefef6d6d4948404,34,7,40⟩) (by decide +kernel) rfl)

def node4S1080 : Prefix := ⟨[230,246,214,212,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1080 : check case4 (knownBool case4) 45 node4S1080 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeee6f6d6d4948404,34,7,41⟩) (by decide +kernel) rfl)

def node4S1081 : Prefix := ⟨[246,214,212,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1081 : check case4 (knownBool case4) 46 node4S1081 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1079 (.cons node4P1080 (.nil)))

def node4S1082 : Prefix := ⟨[252,254,246,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1082 : check case4 (knownBool case4) 43 node4S1082 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfef6d6d4948404,34,0,3⟩) (by decide +kernel) rfl)

def node4S1083 : Prefix := ⟨[218,250,254,246,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1083 : check case4 (knownBool case4) 41 node4S1083 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1084 : Prefix := ⟨[250,254,246,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1084 : check case4 (knownBool case4) 42 node4S1084 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1083 (.nil))

def node4S1085 : Prefix := ⟨[250,254,246,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1085 : check case4 (knownBool case4) 43 node4S1085 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1084 (.nil))

def node4S1086 : Prefix := ⟨[254,246,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1086 : check case4 (knownBool case4) 44 node4S1086 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1082 (.cons node4P1085 (.nil)))

def node4S1087 : Prefix := ⟨[254,246,214,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1087 : check case4 (knownBool case4) 45 node4S1087 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1086 (.nil))

def node4S1088 : Prefix := ⟨[230,246,214,212,148,132,4],[236,237,239,175,171,139,11],247⟩
theorem node4P1088 : check case4 (knownBool case4) 44 node4S1088 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1089 : Prefix := ⟨[230,246,214,212,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1089 : check case4 (knownBool case4) 45 node4S1089 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1088 (.nil))

def node4S1090 : Prefix := ⟨[246,214,212,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1090 : check case4 (knownBool case4) 46 node4S1090 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1087 (.cons node4P1089 (.nil)))

def node4S1091 : Prefix := ⟨[254,246,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1091 : check case4 (knownBool case4) 45 node4S1091 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1092 : Prefix := ⟨[230,246,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1092 : check case4 (knownBool case4) 45 node4S1092 = true :=
  acceptNode (p := [4,132,148,212,214,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6d6d4948404,34,7,42⟩) (by decide +kernel) rfl)

def node4S1093 : Prefix := ⟨[246,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1093 : check case4 (knownBool case4) 46 node4S1093 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1091 (.cons node4P1092 (.nil)))

def node4S1094 : Prefix := ⟨[254,246,214,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1094 : check case4 (knownBool case4) 45 node4S1094 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffef6d6d4948404,34,7,43⟩) (by decide +kernel) rfl)

def node4S1095 : Prefix := ⟨[230,246,214,212,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1095 : check case4 (knownBool case4) 45 node4S1095 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1096 : Prefix := ⟨[246,214,212,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1096 : check case4 (knownBool case4) 46 node4S1096 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1094 (.cons node4P1095 (.nil)))

def node4S1097 : Prefix := ⟨[246,214,212,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1097 : check case4 (knownBool case4) 47 node4S1097 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1081 (.cons node4P1090 (.cons node4P1093 (.cons node4P1096 (.nil)))))

def node4S1098 : Prefix := ⟨[214,212,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1098 : check case4 (knownBool case4) 48 node4S1098 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1008 (.cons node4P1036 (.cons node4P1078 (.cons node4P1097 (.nil)))))

def node4S1099 : Prefix := ⟨[214,212,148,132,4],[175,171,139,11],246⟩
theorem node4P1099 : check case4 (knownBool case4) 49 node4S1099 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P990 (.cons node4P1098 (.nil)))

def node4S1100 : Prefix := ⟨[223,221,220,212,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P1100 : check case4 (knownBool case4) 45 node4S1100 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfdddcd4948404,34,10,30⟩) (by decide +kernel) rfl)

def node4S1101 : Prefix := ⟨[221,220,212,148,132,4],[255,191,175,171,139,11],253⟩
theorem node4P1101 : check case4 (knownBool case4) 46 node4S1101 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1100 (.nil))

def node4S1102 : Prefix := ⟨[221,220,212,148,132,4],[191,175,171,139,11],253⟩
theorem node4P1102 : check case4 (knownBool case4) 47 node4S1102 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1101 (.nil))

def node4S1103 : Prefix := ⟨[223,222,220,212,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P1103 : check case4 (knownBool case4) 45 node4S1103 = true :=
  acceptNode (p := [4,132,148,212,220,222,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfdedcd4948404,34,10,31⟩) (by decide +kernel) rfl)

def node4S1104 : Prefix := ⟨[218,222,220,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1104 : check case4 (knownBool case4) 45 node4S1104 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1105 : Prefix := ⟨[254,222,220,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1105 : check case4 (knownBool case4) 45 node4S1105 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffededcd4948404,34,10,32⟩) (by decide +kernel) rfl)

def node4S1106 : Prefix := ⟨[222,220,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1106 : check case4 (knownBool case4) 46 node4S1106 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1103 (.cons node4P1104 (.cons node4P1105 (.nil))))

def node4S1107 : Prefix := ⟨[222,220,212,148,132,4],[191,175,171,139,11],254⟩
theorem node4P1107 : check case4 (knownBool case4) 47 node4S1107 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1106 (.nil))

def node4S1108 : Prefix := ⟨[210,218,216,220,212,148,132,4],[238,254,255,191,175,171,139,11],255⟩
theorem node4P1108 : check case4 (knownBool case4) 42 node4S1108 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1109 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1109 : check case4 (knownBool case4) 43 node4S1109 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P1108 (.nil))

def node4S1110 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1110 : check case4 (knownBool case4) 43 node4S1110 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefadad8dcd4948404,34,11,3⟩) (by decide +kernel) rfl)

def node4S1111 : Prefix := ⟨[218,216,220,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P1111 : check case4 (knownBool case4) 44 node4S1111 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1109 (.cons node4P1110 (.nil)))

def node4S1112 : Prefix := ⟨[210,218,216,220,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1112 : check case4 (knownBool case4) 43 node4S1112 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1113 : Prefix := ⟨[250,218,216,220,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1113 : check case4 (knownBool case4) 43 node4S1113 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1114 : Prefix := ⟨[218,216,220,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P1114 : check case4 (knownBool case4) 44 node4S1114 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1112 (.cons node4P1113 (.nil)))

def node4S1115 : Prefix := ⟨[218,216,220,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1115 : check case4 (knownBool case4) 45 node4S1115 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1111 (.cons node4P1114 (.nil)))

def node4S1116 : Prefix := ⟨[216,220,212,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P1116 : check case4 (knownBool case4) 46 node4S1116 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1115 (.nil))

def node4S1117 : Prefix := ⟨[216,220,212,148,132,4],[191,175,171,139,11],252⟩
theorem node4P1117 : check case4 (knownBool case4) 47 node4S1117 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1116 (.nil))

def node4S1118 : Prefix := ⟨[254,252,220,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P1118 : check case4 (knownBool case4) 45 node4S1118 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefcdcd4948404,34,10,33⟩) (by decide +kernel) rfl)

def node4S1119 : Prefix := ⟨[236,252,220,212,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P1119 : check case4 (knownBool case4) 45 node4S1119 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1120 : Prefix := ⟨[252,220,212,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P1120 : check case4 (knownBool case4) 46 node4S1120 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1118 (.cons node4P1119 (.nil)))

def node4S1121 : Prefix := ⟨[252,220,212,148,132,4],[191,175,171,139,11],252⟩
theorem node4P1121 : check case4 (knownBool case4) 47 node4S1121 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1120 (.nil))

def node4S1122 : Prefix := ⟨[220,212,148,132,4],[191,175,171,139,11],252⟩
theorem node4P1122 : check case4 (knownBool case4) 48 node4S1122 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P1102 (.cons node4P1107 (.cons node4P1117 (.cons node4P1121 (.nil)))))

def node4S1123 : Prefix := ⟨[215,223,221,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1123 : check case4 (knownBool case4) 42 node4S1123 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1124 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1124 : check case4 (knownBool case4) 43 node4S1124 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1123 (.nil))

def node4S1125 : Prefix := ⟨[223,221,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1125 : check case4 (knownBool case4) 44 node4S1125 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1124 (.nil))

def node4S1126 : Prefix := ⟨[215,223,221,220,212,148,132,4],[250,254,238,239,175,171,139,11],255⟩
theorem node4P1126 : check case4 (knownBool case4) 42 node4S1126 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1127 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1127 : check case4 (knownBool case4) 43 node4S1127 = true :=
  branchNode (fuel := 42) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1126 (.nil))

def node4S1128 : Prefix := ⟨[223,221,220,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1128 : check case4 (knownBool case4) 44 node4S1128 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1127 (.nil))

def node4S1129 : Prefix := ⟨[223,221,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1129 : check case4 (knownBool case4) 45 node4S1129 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1125 (.cons node4P1128 (.nil)))

def node4S1130 : Prefix := ⟨[221,220,212,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P1130 : check case4 (knownBool case4) 46 node4S1130 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1129 (.nil))

def node4S1131 : Prefix := ⟨[223,221,220,212,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1131 : check case4 (knownBool case4) 45 node4S1131 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1132 : Prefix := ⟨[221,220,212,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1132 : check case4 (knownBool case4) 46 node4S1132 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1131 (.nil))

def node4S1133 : Prefix := ⟨[215,223,221,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1133 : check case4 (knownBool case4) 42 node4S1133 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1134 : Prefix := ⟨[215,223,221,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1134 : check case4 (knownBool case4) 43 node4S1134 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1133 (.nil))

def node4S1135 : Prefix := ⟨[223,221,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1135 : check case4 (knownBool case4) 44 node4S1135 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1134 (.nil))

def node4S1136 : Prefix := ⟨[223,221,220,212,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1136 : check case4 (knownBool case4) 45 node4S1136 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1135 (.nil))

def node4S1137 : Prefix := ⟨[221,220,212,148,132,4],[231,239,175,171,139,11],253⟩
theorem node4P1137 : check case4 (knownBool case4) 46 node4S1137 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1136 (.nil))

def node4S1138 : Prefix := ⟨[223,221,220,212,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1138 : check case4 (knownBool case4) 45 node4S1138 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfdddcd4948404,34,10,34⟩) (by decide +kernel) rfl)

def node4S1139 : Prefix := ⟨[221,220,212,148,132,4],[255,239,175,171,139,11],253⟩
theorem node4P1139 : check case4 (knownBool case4) 46 node4S1139 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1138 (.nil))

def node4S1140 : Prefix := ⟨[221,220,212,148,132,4],[239,175,171,139,11],253⟩
theorem node4P1140 : check case4 (knownBool case4) 47 node4S1140 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1130 (.cons node4P1132 (.cons node4P1137 (.cons node4P1139 (.nil)))))

def node4S1141 : Prefix := ⟨[215,223,222,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1141 : check case4 (knownBool case4) 42 node4S1141 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1142 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1142 : check case4 (knownBool case4) 43 node4S1142 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1141 (.nil))

def node4S1143 : Prefix := ⟨[223,222,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1143 : check case4 (knownBool case4) 44 node4S1143 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1142 (.nil))

def node4S1144 : Prefix := ⟨[223,222,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1144 : check case4 (knownBool case4) 45 node4S1144 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1143 (.nil))

def node4S1145 : Prefix := ⟨[210,218,222,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1145 : check case4 (knownBool case4) 42 node4S1145 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1146 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1146 : check case4 (knownBool case4) 43 node4S1146 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1145 (.nil))

def node4S1147 : Prefix := ⟨[250,218,222,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1147 : check case4 (knownBool case4) 42 node4S1147 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1148 : Prefix := ⟨[250,218,222,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1148 : check case4 (knownBool case4) 43 node4S1148 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1147 (.nil))

def node4S1149 : Prefix := ⟨[218,222,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1149 : check case4 (knownBool case4) 44 node4S1149 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1146 (.cons node4P1148 (.nil)))

def node4S1150 : Prefix := ⟨[218,222,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1150 : check case4 (knownBool case4) 45 node4S1150 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1149 (.nil))

def node4S1151 : Prefix := ⟨[254,222,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1151 : check case4 (knownBool case4) 45 node4S1151 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefededcd4948404,34,10,35⟩) (by decide +kernel) rfl)

def node4S1152 : Prefix := ⟨[222,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1152 : check case4 (knownBool case4) 46 node4S1152 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1144 (.cons node4P1150 (.cons node4P1151 (.nil))))

def node4S1153 : Prefix := ⟨[223,222,220,212,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1153 : check case4 (knownBool case4) 45 node4S1153 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1154 : Prefix := ⟨[218,222,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1154 : check case4 (knownBool case4) 45 node4S1154 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1155 : Prefix := ⟨[250,254,222,220,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1155 : check case4 (knownBool case4) 42 node4S1155 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1156 : Prefix := ⟨[250,254,222,220,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1156 : check case4 (knownBool case4) 43 node4S1156 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1155 (.nil))

def node4S1157 : Prefix := ⟨[246,254,222,220,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1157 : check case4 (knownBool case4) 42 node4S1157 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1158 : Prefix := ⟨[246,254,222,220,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1158 : check case4 (knownBool case4) 43 node4S1158 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1157 (.nil))

def node4S1159 : Prefix := ⟨[254,222,220,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1159 : check case4 (knownBool case4) 44 node4S1159 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1156 (.cons node4P1158 (.nil)))

def node4S1160 : Prefix := ⟨[254,222,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1160 : check case4 (knownBool case4) 45 node4S1160 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1159 (.nil))

def node4S1161 : Prefix := ⟨[222,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1161 : check case4 (knownBool case4) 46 node4S1161 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1153 (.cons node4P1154 (.cons node4P1160 (.nil))))

def node4S1162 : Prefix := ⟨[215,223,222,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1162 : check case4 (knownBool case4) 42 node4S1162 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1163 : Prefix := ⟨[215,223,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1163 : check case4 (knownBool case4) 43 node4S1163 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1162 (.nil))

def node4S1164 : Prefix := ⟨[223,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1164 : check case4 (knownBool case4) 44 node4S1164 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P1163 (.nil))

def node4S1165 : Prefix := ⟨[223,222,220,212,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1165 : check case4 (knownBool case4) 45 node4S1165 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1164 (.nil))

def node4S1166 : Prefix := ⟨[210,218,222,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1166 : check case4 (knownBool case4) 42 node4S1166 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1167 : Prefix := ⟨[210,218,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1167 : check case4 (knownBool case4) 43 node4S1167 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1166 (.nil))

def node4S1168 : Prefix := ⟨[250,218,222,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1168 : check case4 (knownBool case4) 42 node4S1168 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1169 : Prefix := ⟨[250,218,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1169 : check case4 (knownBool case4) 43 node4S1169 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1168 (.nil))

def node4S1170 : Prefix := ⟨[218,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1170 : check case4 (knownBool case4) 44 node4S1170 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1167 (.cons node4P1169 (.nil)))

def node4S1171 : Prefix := ⟨[218,222,220,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1171 : check case4 (knownBool case4) 45 node4S1171 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1170 (.nil))

def node4S1172 : Prefix := ⟨[250,254,222,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1172 : check case4 (knownBool case4) 42 node4S1172 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1173 : Prefix := ⟨[250,254,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1173 : check case4 (knownBool case4) 43 node4S1173 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1172 (.nil))

def node4S1174 : Prefix := ⟨[246,254,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1174 : check case4 (knownBool case4) 43 node4S1174 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fededcd4948404,35,2,1⟩) (by decide +kernel) rfl)

def node4S1175 : Prefix := ⟨[254,222,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1175 : check case4 (knownBool case4) 44 node4S1175 = true :=
  branchNode (fuel := 43) (xs := [250,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P1173 (.cons node4P1174 (.nil)))

def node4S1176 : Prefix := ⟨[254,222,220,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1176 : check case4 (knownBool case4) 45 node4S1176 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1175 (.nil))

def node4S1177 : Prefix := ⟨[222,220,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1177 : check case4 (knownBool case4) 46 node4S1177 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1165 (.cons node4P1171 (.cons node4P1176 (.nil))))

def node4S1178 : Prefix := ⟨[223,222,220,212,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1178 : check case4 (knownBool case4) 45 node4S1178 = true :=
  acceptNode (p := [4,132,148,212,220,222,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfdedcd4948404,34,10,36⟩) (by decide +kernel) rfl)

def node4S1179 : Prefix := ⟨[218,222,220,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1179 : check case4 (knownBool case4) 45 node4S1179 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1180 : Prefix := ⟨[254,222,220,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1180 : check case4 (knownBool case4) 45 node4S1180 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffededcd4948404,34,10,37⟩) (by decide +kernel) rfl)

def node4S1181 : Prefix := ⟨[222,220,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1181 : check case4 (knownBool case4) 46 node4S1181 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1178 (.cons node4P1179 (.cons node4P1180 (.nil))))

def node4S1182 : Prefix := ⟨[222,220,212,148,132,4],[239,175,171,139,11],254⟩
theorem node4P1182 : check case4 (knownBool case4) 47 node4S1182 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1152 (.cons node4P1161 (.cons node4P1177 (.cons node4P1181 (.nil)))))

def node4S1183 : Prefix := ⟨[210,218,216,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1183 : check case4 (knownBool case4) 42 node4S1183 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1184 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1184 : check case4 (knownBool case4) 43 node4S1184 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1183 (.nil))

def node4S1185 : Prefix := ⟨[250,218,216,220,212,148,132,4],[226,230,238,239,175,171,139,11],255⟩
theorem node4P1185 : check case4 (knownBool case4) 42 node4S1185 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1186 : Prefix := ⟨[250,218,216,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1186 : check case4 (knownBool case4) 43 node4S1186 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1185 (.nil))

def node4S1187 : Prefix := ⟨[218,216,220,212,148,132,4],[230,238,239,175,171,139,11],255⟩
theorem node4P1187 : check case4 (knownBool case4) 44 node4S1187 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1184 (.cons node4P1186 (.nil)))

def node4S1188 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1188 : check case4 (knownBool case4) 43 node4S1188 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1189 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1189 : check case4 (knownBool case4) 43 node4S1189 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefadad8dcd4948404,34,11,4⟩) (by decide +kernel) rfl)

def node4S1190 : Prefix := ⟨[218,216,220,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1190 : check case4 (knownBool case4) 44 node4S1190 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1188 (.cons node4P1189 (.nil)))

def node4S1191 : Prefix := ⟨[218,216,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1191 : check case4 (knownBool case4) 45 node4S1191 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1187 (.cons node4P1190 (.nil)))

def node4S1192 : Prefix := ⟨[216,220,212,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P1192 : check case4 (knownBool case4) 46 node4S1192 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1191 (.nil))

def node4S1193 : Prefix := ⟨[218,216,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1193 : check case4 (knownBool case4) 45 node4S1193 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1194 : Prefix := ⟨[216,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1194 : check case4 (knownBool case4) 46 node4S1194 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1193 (.nil))

def node4S1195 : Prefix := ⟨[210,218,216,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1195 : check case4 (knownBool case4) 42 node4S1195 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1196 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1196 : check case4 (knownBool case4) 43 node4S1196 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1195 (.nil))

def node4S1197 : Prefix := ⟨[250,218,216,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1197 : check case4 (knownBool case4) 42 node4S1197 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1198 : Prefix := ⟨[250,218,216,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1198 : check case4 (knownBool case4) 43 node4S1198 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1197 (.nil))

def node4S1199 : Prefix := ⟨[218,216,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1199 : check case4 (knownBool case4) 44 node4S1199 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1196 (.cons node4P1198 (.nil)))

def node4S1200 : Prefix := ⟨[218,216,220,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1200 : check case4 (knownBool case4) 45 node4S1200 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P1199 (.nil))

def node4S1201 : Prefix := ⟨[216,220,212,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P1201 : check case4 (knownBool case4) 46 node4S1201 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1200 (.nil))

def node4S1202 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1202 : check case4 (knownBool case4) 43 node4S1202 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1203 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1203 : check case4 (knownBool case4) 43 node4S1203 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefadad8dcd4948404,34,11,5⟩) (by decide +kernel) rfl)

def node4S1204 : Prefix := ⟨[218,216,220,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1204 : check case4 (knownBool case4) 44 node4S1204 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1202 (.cons node4P1203 (.nil)))

def node4S1205 : Prefix := ⟨[210,218,216,220,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1205 : check case4 (knownBool case4) 43 node4S1205 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1206 : Prefix := ⟨[250,218,216,220,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1206 : check case4 (knownBool case4) 43 node4S1206 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1207 : Prefix := ⟨[218,216,220,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1207 : check case4 (knownBool case4) 44 node4S1207 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1205 (.cons node4P1206 (.nil)))

def node4S1208 : Prefix := ⟨[218,216,220,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1208 : check case4 (knownBool case4) 45 node4S1208 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1204 (.cons node4P1207 (.nil)))

def node4S1209 : Prefix := ⟨[216,220,212,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P1209 : check case4 (knownBool case4) 46 node4S1209 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1208 (.nil))

def node4S1210 : Prefix := ⟨[216,220,212,148,132,4],[239,175,171,139,11],252⟩
theorem node4P1210 : check case4 (knownBool case4) 47 node4S1210 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1192 (.cons node4P1194 (.cons node4P1201 (.cons node4P1209 (.nil)))))

def node4S1211 : Prefix := ⟨[254,252,220,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1211 : check case4 (knownBool case4) 45 node4S1211 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefcdcd4948404,34,10,38⟩) (by decide +kernel) rfl)

def node4S1212 : Prefix := ⟨[236,252,220,212,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P1212 : check case4 (knownBool case4) 45 node4S1212 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeeecfcdcd4948404,35,1,6⟩) (by decide +kernel) rfl)

def node4S1213 : Prefix := ⟨[252,220,212,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P1213 : check case4 (knownBool case4) 46 node4S1213 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1211 (.cons node4P1212 (.nil)))

def node4S1214 : Prefix := ⟨[254,252,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1214 : check case4 (knownBool case4) 45 node4S1214 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1215 : Prefix := ⟨[236,252,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1215 : check case4 (knownBool case4) 45 node4S1215 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcdcd4948404,35,1,7⟩) (by decide +kernel) rfl)

def node4S1216 : Prefix := ⟨[252,220,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1216 : check case4 (knownBool case4) 46 node4S1216 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1214 (.cons node4P1215 (.nil)))

def node4S1217 : Prefix := ⟨[218,250,254,252,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1217 : check case4 (knownBool case4) 41 node4S1217 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1218 : Prefix := ⟨[250,254,252,220,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1218 : check case4 (knownBool case4) 42 node4S1218 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1217 (.nil))

def node4S1219 : Prefix := ⟨[250,254,252,220,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1219 : check case4 (knownBool case4) 43 node4S1219 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1218 (.nil))

end CoreTileLean.Enumeration

import TileLocal4_07

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S920 : Prefix := ⟨[254,222,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P920 : check case4 (knownBool case4) 44 node4S920 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P918 (.cons node4P919 (.nil)))

def node4S921 : Prefix := ⟨[254,222,220,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P921 : check case4 (knownBool case4) 45 node4S921 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P920 (.nil))

def node4S922 : Prefix := ⟨[222,220,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P922 : check case4 (knownBool case4) 46 node4S922 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P912 (.cons node4P916 (.cons node4P921 (.nil))))

def node4S923 : Prefix := ⟨[223,222,220,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P923 : check case4 (knownBool case4) 45 node4S923 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S924 : Prefix := ⟨[218,222,220,212,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P924 : check case4 (knownBool case4) 45 node4S924 = true :=
  acceptNode (p := [4,132,148,212,220,222,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadadedcd4948404,34,10,25⟩) (by decide +kernel) rfl)

def node4S925 : Prefix := ⟨[254,222,220,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P925 : check case4 (knownBool case4) 45 node4S925 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafededcd4948404,34,10,26⟩) (by decide +kernel) rfl)

def node4S926 : Prefix := ⟨[222,220,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P926 : check case4 (knownBool case4) 46 node4S926 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P923 (.cons node4P924 (.cons node4P925 (.nil))))

def node4S927 : Prefix := ⟨[222,220,212,148,132,4],[234,170,171,139,11],251⟩
theorem node4P927 : check case4 (knownBool case4) 47 node4S927 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P894 (.cons node4P906 (.cons node4P922 (.cons node4P926 (.nil)))))

def node4S928 : Prefix := ⟨[218,216,220,212,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P928 : check case4 (knownBool case4) 45 node4S928 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S929 : Prefix := ⟨[216,220,212,148,132,4],[232,234,170,171,139,11],255⟩
theorem node4P929 : check case4 (knownBool case4) 46 node4S929 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P928 (.nil))

def node4S930 : Prefix := ⟨[210,218,216,220,212,148,132,4],[231,230,238,234,170,171,139,11],255⟩
theorem node4P930 : check case4 (knownBool case4) 42 node4S930 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S931 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P931 : check case4 (knownBool case4) 43 node4S931 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P930 (.nil))

def node4S932 : Prefix := ⟨[218,216,220,212,148,132,4],[230,238,234,170,171,139,11],255⟩
theorem node4P932 : check case4 (knownBool case4) 44 node4S932 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P931 (.nil))

def node4S933 : Prefix := ⟨[210,218,216,220,212,148,132,4],[255,254,238,234,170,171,139,11],255⟩
theorem node4P933 : check case4 (knownBool case4) 42 node4S933 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S934 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P934 : check case4 (knownBool case4) 43 node4S934 = true :=
  branchNode (fuel := 42) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P933 (.nil))

def node4S935 : Prefix := ⟨[218,216,220,212,148,132,4],[254,238,234,170,171,139,11],255⟩
theorem node4P935 : check case4 (knownBool case4) 44 node4S935 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P934 (.nil))

def node4S936 : Prefix := ⟨[218,216,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P936 : check case4 (knownBool case4) 45 node4S936 = true :=
  branchNode (fuel := 44) (xs := [230,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P932 (.cons node4P935 (.nil)))

def node4S937 : Prefix := ⟨[216,220,212,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P937 : check case4 (knownBool case4) 46 node4S937 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P936 (.nil))

def node4S938 : Prefix := ⟨[210,218,216,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P938 : check case4 (knownBool case4) 42 node4S938 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S939 : Prefix := ⟨[210,218,216,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P939 : check case4 (knownBool case4) 43 node4S939 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P938 (.nil))

def node4S940 : Prefix := ⟨[218,216,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P940 : check case4 (knownBool case4) 44 node4S940 = true :=
  branchNode (fuel := 43) (xs := [210])
    (by decide +kernel) (by decide +kernel) (.cons node4P939 (.nil))

def node4S941 : Prefix := ⟨[218,216,220,212,148,132,4],[226,234,170,171,139,11],255⟩
theorem node4P941 : check case4 (knownBool case4) 45 node4S941 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P940 (.nil))

def node4S942 : Prefix := ⟨[216,220,212,148,132,4],[226,234,170,171,139,11],253⟩
theorem node4P942 : check case4 (knownBool case4) 46 node4S942 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P941 (.nil))

def node4S943 : Prefix := ⟨[218,216,220,212,148,132,4],[250,234,170,171,139,11],255⟩
theorem node4P943 : check case4 (knownBool case4) 45 node4S943 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafadad8dcd4948404,34,10,27⟩) (by decide +kernel) rfl)

def node4S944 : Prefix := ⟨[216,220,212,148,132,4],[250,234,170,171,139,11],253⟩
theorem node4P944 : check case4 (knownBool case4) 46 node4S944 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P943 (.nil))

def node4S945 : Prefix := ⟨[216,220,212,148,132,4],[234,170,171,139,11],253⟩
theorem node4P945 : check case4 (knownBool case4) 47 node4S945 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P929 (.cons node4P937 (.cons node4P942 (.cons node4P944 (.nil)))))

def node4S946 : Prefix := ⟨[254,252,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P946 : check case4 (knownBool case4) 45 node4S946 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S947 : Prefix := ⟨[236,252,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P947 : check case4 (knownBool case4) 45 node4S947 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,232,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae8ecfcdcd4948404,35,1,4⟩) (by decide +kernel) rfl)

def node4S948 : Prefix := ⟨[252,220,212,148,132,4],[232,234,170,171,139,11],251⟩
theorem node4P948 : check case4 (knownBool case4) 46 node4S948 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P946 (.cons node4P947 (.nil)))

def node4S949 : Prefix := ⟨[254,252,220,212,148,132,4],[238,234,170,171,139,11],255⟩
theorem node4P949 : check case4 (knownBool case4) 45 node4S949 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeefefcdcd4948404,34,10,28⟩) (by decide +kernel) rfl)

def node4S950 : Prefix := ⟨[236,252,220,212,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P950 : check case4 (knownBool case4) 45 node4S950 = true :=
  acceptNode (p := [4,132,148,212,220,252,236,238,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeaeeecfcdcd4948404,35,1,5⟩) (by decide +kernel) rfl)

def node4S951 : Prefix := ⟨[252,220,212,148,132,4],[238,234,170,171,139,11],253⟩
theorem node4P951 : check case4 (knownBool case4) 46 node4S951 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P949 (.cons node4P950 (.nil)))

def node4S952 : Prefix := ⟨[223,255,254,252,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P952 : check case4 (knownBool case4) 41 node4S952 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S953 : Prefix := ⟨[255,254,252,220,212,148,132,4],[231,230,226,234,170,171,139,11],255⟩
theorem node4P953 : check case4 (knownBool case4) 42 node4S953 = true :=
  branchNode (fuel := 41) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P952 (.nil))

def node4S954 : Prefix := ⟨[255,254,252,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P954 : check case4 (knownBool case4) 43 node4S954 = true :=
  branchNode (fuel := 42) (xs := [231])
    (by decide +kernel) (by decide +kernel) (.cons node4P953 (.nil))

def node4S955 : Prefix := ⟨[246,254,252,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P955 : check case4 (knownBool case4) 43 node4S955 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,246,230,226,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeae2e6f6fefcdcd4948404,34,3,3⟩) (by decide +kernel) rfl)

def node4S956 : Prefix := ⟨[254,252,220,212,148,132,4],[230,226,234,170,171,139,11],255⟩
theorem node4P956 : check case4 (knownBool case4) 44 node4S956 = true :=
  branchNode (fuel := 43) (xs := [255,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P954 (.cons node4P955 (.nil)))

def node4S957 : Prefix := ⟨[254,252,220,212,148,132,4],[226,234,170,171,139,11],251⟩
theorem node4P957 : check case4 (knownBool case4) 45 node4S957 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P956 (.nil))

def node4S958 : Prefix := ⟨[236,252,220,212,148,132,4],[230,226,234,170,171,139,11],253⟩
theorem node4P958 : check case4 (knownBool case4) 44 node4S958 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S959 : Prefix := ⟨[236,252,220,212,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P959 : check case4 (knownBool case4) 45 node4S959 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P958 (.nil))

def node4S960 : Prefix := ⟨[252,220,212,148,132,4],[226,234,170,171,139,11],249⟩
theorem node4P960 : check case4 (knownBool case4) 46 node4S960 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P957 (.cons node4P959 (.nil)))

def node4S961 : Prefix := ⟨[254,252,220,212,148,132,4],[250,234,170,171,139,11],251⟩
theorem node4P961 : check case4 (knownBool case4) 45 node4S961 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,250,234,170,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babaaeafafefcdcd4948404,34,10,29⟩) (by decide +kernel) rfl)

def node4S962 : Prefix := ⟨[236,252,220,212,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P962 : check case4 (knownBool case4) 45 node4S962 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S963 : Prefix := ⟨[252,220,212,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P963 : check case4 (knownBool case4) 46 node4S963 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P961 (.cons node4P962 (.nil)))

def node4S964 : Prefix := ⟨[252,220,212,148,132,4],[234,170,171,139,11],249⟩
theorem node4P964 : check case4 (knownBool case4) 47 node4S964 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P948 (.cons node4P951 (.cons node4P960 (.cons node4P963 (.nil)))))

def node4S965 : Prefix := ⟨[220,212,148,132,4],[234,170,171,139,11],249⟩
theorem node4P965 : check case4 (knownBool case4) 48 node4S965 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P885 (.cons node4P927 (.cons node4P945 (.cons node4P964 (.nil)))))

def node4S966 : Prefix := ⟨[220,212,148,132,4],[170,171,139,11],249⟩
theorem node4P966 : check case4 (knownBool case4) 49 node4S966 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P857 (.cons node4P965 (.nil)))

def node4S967 : Prefix := ⟨[212,148,132,4],[170,171,139,11],241⟩
theorem node4P967 : check case4 (knownBool case4) 50 node4S967 = true :=
  branchNode (fuel := 49) (xs := [214,220])
    (by decide +kernel) (by decide +kernel) (.cons node4P834 (.cons node4P966 (.nil)))

def node4S968 : Prefix := ⟨[223,215,214,212,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P968 : check case4 (knownBool case4) 45 node4S968 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfd7d6d4948404,34,7,32⟩) (by decide +kernel) rfl)

def node4S969 : Prefix := ⟨[215,214,212,148,132,4],[255,191,175,171,139,11],247⟩
theorem node4P969 : check case4 (knownBool case4) 46 node4S969 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P968 (.nil))

def node4S970 : Prefix := ⟨[215,214,212,148,132,4],[191,175,171,139,11],247⟩
theorem node4P970 : check case4 (knownBool case4) 47 node4S970 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P969 (.nil))

def node4S971 : Prefix := ⟨[216,218,210,214,212,148,132,4],[238,254,255,191,175,171,139,11],255⟩
theorem node4P971 : check case4 (knownBool case4) 42 node4S971 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S972 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P972 : check case4 (knownBool case4) 43 node4S972 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P971 (.nil))

def node4S973 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P973 : check case4 (knownBool case4) 43 node4S973 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefadad2d6d4948404,34,8,3⟩) (by decide +kernel) rfl)

def node4S974 : Prefix := ⟨[218,210,214,212,148,132,4],[254,255,191,175,171,139,11],255⟩
theorem node4P974 : check case4 (knownBool case4) 44 node4S974 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P972 (.cons node4P973 (.nil)))

def node4S975 : Prefix := ⟨[216,218,210,214,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P975 : check case4 (knownBool case4) 43 node4S975 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S976 : Prefix := ⟨[250,218,210,214,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P976 : check case4 (knownBool case4) 43 node4S976 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S977 : Prefix := ⟨[218,210,214,212,148,132,4],[223,255,191,175,171,139,11],254⟩
theorem node4P977 : check case4 (knownBool case4) 44 node4S977 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P975 (.cons node4P976 (.nil)))

def node4S978 : Prefix := ⟨[218,210,214,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P978 : check case4 (knownBool case4) 45 node4S978 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P974 (.cons node4P977 (.nil)))

def node4S979 : Prefix := ⟨[210,214,212,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P979 : check case4 (knownBool case4) 46 node4S979 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P978 (.nil))

def node4S980 : Prefix := ⟨[210,214,212,148,132,4],[191,175,171,139,11],246⟩
theorem node4P980 : check case4 (knownBool case4) 47 node4S980 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P979 (.nil))

def node4S981 : Prefix := ⟨[223,222,214,212,148,132,4],[255,191,175,171,139,11],255⟩
theorem node4P981 : check case4 (knownBool case4) 45 node4S981 = true :=
  acceptNode (p := [4,132,148,212,214,222,223,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbfffdfded6d4948404,34,7,33⟩) (by decide +kernel) rfl)

def node4S982 : Prefix := ⟨[218,222,214,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P982 : check case4 (knownBool case4) 45 node4S982 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S983 : Prefix := ⟨[254,222,214,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P983 : check case4 (knownBool case4) 45 node4S983 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffeded6d4948404,34,7,34⟩) (by decide +kernel) rfl)

def node4S984 : Prefix := ⟨[222,214,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P984 : check case4 (knownBool case4) 46 node4S984 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P981 (.cons node4P982 (.cons node4P983 (.nil))))

def node4S985 : Prefix := ⟨[222,214,212,148,132,4],[191,175,171,139,11],254⟩
theorem node4P985 : check case4 (knownBool case4) 47 node4S985 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P984 (.nil))

def node4S986 : Prefix := ⟨[254,246,214,212,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P986 : check case4 (knownBool case4) 45 node4S986 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffef6d6d4948404,34,7,35⟩) (by decide +kernel) rfl)

def node4S987 : Prefix := ⟨[230,246,214,212,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P987 : check case4 (knownBool case4) 45 node4S987 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S988 : Prefix := ⟨[246,214,212,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P988 : check case4 (knownBool case4) 46 node4S988 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P986 (.cons node4P987 (.nil)))

def node4S989 : Prefix := ⟨[246,214,212,148,132,4],[191,175,171,139,11],246⟩
theorem node4P989 : check case4 (knownBool case4) 47 node4S989 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P988 (.nil))

def node4S990 : Prefix := ⟨[214,212,148,132,4],[191,175,171,139,11],246⟩
theorem node4P990 : check case4 (knownBool case4) 48 node4S990 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P970 (.cons node4P980 (.cons node4P985 (.cons node4P989 (.nil)))))

def node4S991 : Prefix := ⟨[221,223,215,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P991 : check case4 (knownBool case4) 42 node4S991 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S992 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P992 : check case4 (knownBool case4) 43 node4S992 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P991 (.nil))

def node4S993 : Prefix := ⟨[223,215,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P993 : check case4 (knownBool case4) 44 node4S993 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P992 (.nil))

def node4S994 : Prefix := ⟨[221,223,215,214,212,148,132,4],[250,254,238,239,175,171,139,11],255⟩
theorem node4P994 : check case4 (knownBool case4) 42 node4S994 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S995 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P995 : check case4 (knownBool case4) 43 node4S995 = true :=
  branchNode (fuel := 42) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P994 (.nil))

def node4S996 : Prefix := ⟨[223,215,214,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P996 : check case4 (knownBool case4) 44 node4S996 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P995 (.nil))

def node4S997 : Prefix := ⟨[223,215,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P997 : check case4 (knownBool case4) 45 node4S997 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P993 (.cons node4P996 (.nil)))

def node4S998 : Prefix := ⟨[215,214,212,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P998 : check case4 (knownBool case4) 46 node4S998 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P997 (.nil))

def node4S999 : Prefix := ⟨[221,223,215,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P999 : check case4 (knownBool case4) 42 node4S999 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1000 : Prefix := ⟨[221,223,215,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1000 : check case4 (knownBool case4) 43 node4S1000 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P999 (.nil))

def node4S1001 : Prefix := ⟨[223,215,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1001 : check case4 (knownBool case4) 44 node4S1001 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1000 (.nil))

def node4S1002 : Prefix := ⟨[223,215,214,212,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1002 : check case4 (knownBool case4) 45 node4S1002 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1001 (.nil))

def node4S1003 : Prefix := ⟨[215,214,212,148,132,4],[237,239,175,171,139,11],247⟩
theorem node4P1003 : check case4 (knownBool case4) 46 node4S1003 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1002 (.nil))

def node4S1004 : Prefix := ⟨[223,215,214,212,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1004 : check case4 (knownBool case4) 45 node4S1004 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1005 : Prefix := ⟨[215,214,212,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1005 : check case4 (knownBool case4) 46 node4S1005 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1004 (.nil))

def node4S1006 : Prefix := ⟨[223,215,214,212,148,132,4],[255,239,175,171,139,11],255⟩
theorem node4P1006 : check case4 (knownBool case4) 45 node4S1006 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefffdfd7d6d4948404,34,7,36⟩) (by decide +kernel) rfl)

def node4S1007 : Prefix := ⟨[215,214,212,148,132,4],[255,239,175,171,139,11],247⟩
theorem node4P1007 : check case4 (knownBool case4) 46 node4S1007 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1006 (.nil))

def node4S1008 : Prefix := ⟨[215,214,212,148,132,4],[239,175,171,139,11],247⟩
theorem node4P1008 : check case4 (knownBool case4) 47 node4S1008 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P998 (.cons node4P1003 (.cons node4P1005 (.cons node4P1007 (.nil)))))

def node4S1009 : Prefix := ⟨[216,218,210,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1009 : check case4 (knownBool case4) 42 node4S1009 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1010 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1010 : check case4 (knownBool case4) 43 node4S1010 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1009 (.nil))

def node4S1011 : Prefix := ⟨[250,218,210,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1011 : check case4 (knownBool case4) 42 node4S1011 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1012 : Prefix := ⟨[250,218,210,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1012 : check case4 (knownBool case4) 43 node4S1012 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1011 (.nil))

def node4S1013 : Prefix := ⟨[218,210,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1013 : check case4 (knownBool case4) 44 node4S1013 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1010 (.cons node4P1012 (.nil)))

def node4S1014 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1014 : check case4 (knownBool case4) 43 node4S1014 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1015 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1015 : check case4 (knownBool case4) 43 node4S1015 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefadad2d6d4948404,34,8,4⟩) (by decide +kernel) rfl)

def node4S1016 : Prefix := ⟨[218,210,214,212,148,132,4],[254,238,239,175,171,139,11],255⟩
theorem node4P1016 : check case4 (knownBool case4) 44 node4S1016 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1014 (.cons node4P1015 (.nil)))

def node4S1017 : Prefix := ⟨[218,210,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1017 : check case4 (knownBool case4) 45 node4S1017 = true :=
  branchNode (fuel := 44) (xs := [236,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1013 (.cons node4P1016 (.nil)))

def node4S1018 : Prefix := ⟨[210,214,212,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P1018 : check case4 (knownBool case4) 46 node4S1018 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1017 (.nil))

def node4S1019 : Prefix := ⟨[216,218,210,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1019 : check case4 (knownBool case4) 42 node4S1019 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1020 : Prefix := ⟨[216,218,210,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1020 : check case4 (knownBool case4) 43 node4S1020 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1019 (.nil))

def node4S1021 : Prefix := ⟨[250,218,210,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1021 : check case4 (knownBool case4) 42 node4S1021 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1022 : Prefix := ⟨[250,218,210,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1022 : check case4 (knownBool case4) 43 node4S1022 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1021 (.nil))

def node4S1023 : Prefix := ⟨[218,210,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1023 : check case4 (knownBool case4) 44 node4S1023 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1020 (.cons node4P1022 (.nil)))

def node4S1024 : Prefix := ⟨[218,210,214,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1024 : check case4 (knownBool case4) 45 node4S1024 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1023 (.nil))

def node4S1025 : Prefix := ⟨[210,214,212,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P1025 : check case4 (knownBool case4) 46 node4S1025 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1024 (.nil))

def node4S1026 : Prefix := ⟨[218,210,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1026 : check case4 (knownBool case4) 45 node4S1026 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1027 : Prefix := ⟨[210,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1027 : check case4 (knownBool case4) 46 node4S1027 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1026 (.nil))

def node4S1028 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1028 : check case4 (knownBool case4) 43 node4S1028 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1029 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1029 : check case4 (knownBool case4) 43 node4S1029 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefadad2d6d4948404,34,8,5⟩) (by decide +kernel) rfl)

def node4S1030 : Prefix := ⟨[218,210,214,212,148,132,4],[254,255,239,175,171,139,11],255⟩
theorem node4P1030 : check case4 (knownBool case4) 44 node4S1030 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1028 (.cons node4P1029 (.nil)))

def node4S1031 : Prefix := ⟨[216,218,210,214,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1031 : check case4 (knownBool case4) 43 node4S1031 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1032 : Prefix := ⟨[250,218,210,214,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1032 : check case4 (knownBool case4) 43 node4S1032 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1033 : Prefix := ⟨[218,210,214,212,148,132,4],[223,255,239,175,171,139,11],254⟩
theorem node4P1033 : check case4 (knownBool case4) 44 node4S1033 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1031 (.cons node4P1032 (.nil)))

def node4S1034 : Prefix := ⟨[218,210,214,212,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P1034 : check case4 (knownBool case4) 45 node4S1034 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P1030 (.cons node4P1033 (.nil)))

def node4S1035 : Prefix := ⟨[210,214,212,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P1035 : check case4 (knownBool case4) 46 node4S1035 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P1034 (.nil))

def node4S1036 : Prefix := ⟨[210,214,212,148,132,4],[239,175,171,139,11],246⟩
theorem node4P1036 : check case4 (knownBool case4) 47 node4S1036 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P1018 (.cons node4P1025 (.cons node4P1027 (.cons node4P1035 (.nil)))))

def node4S1037 : Prefix := ⟨[221,223,222,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1037 : check case4 (knownBool case4) 42 node4S1037 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1038 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1038 : check case4 (knownBool case4) 43 node4S1038 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1037 (.nil))

def node4S1039 : Prefix := ⟨[223,222,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1039 : check case4 (knownBool case4) 44 node4S1039 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1038 (.nil))

def node4S1040 : Prefix := ⟨[223,222,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1040 : check case4 (knownBool case4) 45 node4S1040 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1039 (.nil))

def node4S1041 : Prefix := ⟨[216,218,222,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1041 : check case4 (knownBool case4) 42 node4S1041 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1042 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1042 : check case4 (knownBool case4) 43 node4S1042 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1041 (.nil))

def node4S1043 : Prefix := ⟨[250,218,222,214,212,148,132,4],[232,236,238,239,175,171,139,11],255⟩
theorem node4P1043 : check case4 (knownBool case4) 42 node4S1043 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1044 : Prefix := ⟨[250,218,222,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1044 : check case4 (knownBool case4) 43 node4S1044 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1043 (.nil))

def node4S1045 : Prefix := ⟨[218,222,214,212,148,132,4],[236,238,239,175,171,139,11],255⟩
theorem node4P1045 : check case4 (knownBool case4) 44 node4S1045 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1042 (.cons node4P1044 (.nil)))

def node4S1046 : Prefix := ⟨[218,222,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1046 : check case4 (knownBool case4) 45 node4S1046 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1045 (.nil))

def node4S1047 : Prefix := ⟨[254,222,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1047 : check case4 (knownBool case4) 45 node4S1047 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefeded6d4948404,34,7,37⟩) (by decide +kernel) rfl)

def node4S1048 : Prefix := ⟨[222,214,212,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P1048 : check case4 (knownBool case4) 46 node4S1048 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1040 (.cons node4P1046 (.cons node4P1047 (.nil))))

def node4S1049 : Prefix := ⟨[221,223,222,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1049 : check case4 (knownBool case4) 42 node4S1049 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1050 : Prefix := ⟨[221,223,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1050 : check case4 (knownBool case4) 43 node4S1050 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1049 (.nil))

def node4S1051 : Prefix := ⟨[223,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1051 : check case4 (knownBool case4) 44 node4S1051 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P1050 (.nil))

def node4S1052 : Prefix := ⟨[223,222,214,212,148,132,4],[237,239,175,171,139,11],255⟩
theorem node4P1052 : check case4 (knownBool case4) 45 node4S1052 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1051 (.nil))

def node4S1053 : Prefix := ⟨[216,218,222,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1053 : check case4 (knownBool case4) 42 node4S1053 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1054 : Prefix := ⟨[216,218,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1054 : check case4 (knownBool case4) 43 node4S1054 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1053 (.nil))

def node4S1055 : Prefix := ⟨[250,218,222,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1055 : check case4 (knownBool case4) 42 node4S1055 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1056 : Prefix := ⟨[250,218,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1056 : check case4 (knownBool case4) 43 node4S1056 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1055 (.nil))

def node4S1057 : Prefix := ⟨[218,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1057 : check case4 (knownBool case4) 44 node4S1057 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1054 (.cons node4P1056 (.nil)))

def node4S1058 : Prefix := ⟨[218,222,214,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1058 : check case4 (knownBool case4) 45 node4S1058 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1057 (.nil))

def node4S1059 : Prefix := ⟨[252,254,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1059 : check case4 (knownBool case4) 43 node4S1059 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfeded6d4948404,34,13,1⟩) (by decide +kernel) rfl)

def node4S1060 : Prefix := ⟨[250,254,222,214,212,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P1060 : check case4 (knownBool case4) 42 node4S1060 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1061 : Prefix := ⟨[250,254,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1061 : check case4 (knownBool case4) 43 node4S1061 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P1060 (.nil))

def node4S1062 : Prefix := ⟨[254,222,214,212,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P1062 : check case4 (knownBool case4) 44 node4S1062 = true :=
  branchNode (fuel := 43) (xs := [252,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P1059 (.cons node4P1061 (.nil)))

def node4S1063 : Prefix := ⟨[254,222,214,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1063 : check case4 (knownBool case4) 45 node4S1063 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P1062 (.nil))

def node4S1064 : Prefix := ⟨[222,214,212,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P1064 : check case4 (knownBool case4) 46 node4S1064 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P1052 (.cons node4P1058 (.cons node4P1063 (.nil))))

def node4S1065 : Prefix := ⟨[223,222,214,212,148,132,4],[231,239,175,171,139,11],255⟩
theorem node4P1065 : check case4 (knownBool case4) 45 node4S1065 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1066 : Prefix := ⟨[218,222,214,212,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P1066 : check case4 (knownBool case4) 45 node4S1066 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1067 : Prefix := ⟨[252,254,222,214,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1067 : check case4 (knownBool case4) 42 node4S1067 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S1068 : Prefix := ⟨[252,254,222,214,212,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P1068 : check case4 (knownBool case4) 43 node4S1068 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P1067 (.nil))

def node4S1069 : Prefix := ⟨[250,254,222,214,212,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P1069 : check case4 (knownBool case4) 42 node4S1069 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

end CoreTileLean.Enumeration

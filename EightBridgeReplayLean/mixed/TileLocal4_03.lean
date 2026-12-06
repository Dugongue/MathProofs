import TileLocal4_02

namespace CoreTileLean.Enumeration

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def node4S170 : Prefix := ⟨[236,252,188,180,148,132,4],[218,250,234,170,171,139,11],249⟩
theorem node4P170 : check case4 (knownBool case4) 44 node4S170 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S171 : Prefix := ⟨[236,252,188,180,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P171 : check case4 (knownBool case4) 45 node4S171 = true :=
  branchNode (fuel := 44) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P170 (.nil))

def node4S172 : Prefix := ⟨[252,188,180,148,132,4],[250,234,170,171,139,11],249⟩
theorem node4P172 : check case4 (knownBool case4) 46 node4S172 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P169 (.cons node4P171 (.nil)))

def node4S173 : Prefix := ⟨[252,188,180,148,132,4],[234,170,171,139,11],249⟩
theorem node4P173 : check case4 (knownBool case4) 47 node4S173 = true :=
  branchNode (fuel := 46) (xs := [232,238,226,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P153 (.cons node4P156 (.cons node4P168 (.cons node4P172 (.nil)))))

def node4S174 : Prefix := ⟨[188,180,148,132,4],[234,170,171,139,11],249⟩
theorem node4P174 : check case4 (knownBool case4) 48 node4S174 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P173 (.nil))

def node4S175 : Prefix := ⟨[188,180,148,132,4],[170,171,139,11],185⟩
theorem node4P175 : check case4 (knownBool case4) 49 node4S175 = true :=
  branchNode (fuel := 48) (xs := [186,234])
    (by decide +kernel) (by decide +kernel) (.cons node4P150 (.cons node4P174 (.nil)))

def node4S176 : Prefix := ⟨[180,148,132,4],[170,171,139,11],177⟩
theorem node4P176 : check case4 (knownBool case4) 50 node4S176 = true :=
  branchNode (fuel := 49) (xs := [182,188])
    (by decide +kernel) (by decide +kernel) (.cons node4P144 (.cons node4P175 (.nil)))

def node4S177 : Prefix := ⟨[254,246,182,180,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P177 : check case4 (knownBool case4) 45 node4S177 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffef6b6b4948404,33,8,1⟩) (by decide +kernel) rfl)

def node4S178 : Prefix := ⟨[230,246,182,180,148,132,4],[223,255,191,175,171,139,11],246⟩
theorem node4P178 : check case4 (knownBool case4) 44 node4S178 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S179 : Prefix := ⟨[230,246,182,180,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P179 : check case4 (knownBool case4) 45 node4S179 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P178 (.nil))

def node4S180 : Prefix := ⟨[246,182,180,148,132,4],[255,191,175,171,139,11],246⟩
theorem node4P180 : check case4 (knownBool case4) 46 node4S180 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P177 (.cons node4P179 (.nil)))

def node4S181 : Prefix := ⟨[246,182,180,148,132,4],[191,175,171,139,11],246⟩
theorem node4P181 : check case4 (knownBool case4) 47 node4S181 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P180 (.nil))

def node4S182 : Prefix := ⟨[182,180,148,132,4],[191,175,171,139,11],182⟩
theorem node4P182 : check case4 (knownBool case4) 48 node4S182 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P181 (.nil))

def node4S183 : Prefix := ⟨[254,246,182,180,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P183 : check case4 (knownBool case4) 45 node4S183 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefef6b6b4948404,33,12,6⟩) (by decide +kernel) rfl)

def node4S184 : Prefix := ⟨[230,246,182,180,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P184 : check case4 (knownBool case4) 45 node4S184 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeee6f6b6b4948404,33,13,6⟩) (by decide +kernel) rfl)

def node4S185 : Prefix := ⟨[246,182,180,148,132,4],[238,239,175,171,139,11],247⟩
theorem node4P185 : check case4 (knownBool case4) 46 node4S185 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P183 (.cons node4P184 (.nil)))

def node4S186 : Prefix := ⟨[252,254,246,182,180,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P186 : check case4 (knownBool case4) 43 node4S186 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcfef6b6b4948404,34,0,1⟩) (by decide +kernel) rfl)

def node4S187 : Prefix := ⟨[218,250,254,246,182,180,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P187 : check case4 (knownBool case4) 41 node4S187 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S188 : Prefix := ⟨[250,254,246,182,180,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P188 : check case4 (knownBool case4) 42 node4S188 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P187 (.nil))

def node4S189 : Prefix := ⟨[250,254,246,182,180,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P189 : check case4 (knownBool case4) 43 node4S189 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P188 (.nil))

def node4S190 : Prefix := ⟨[218,222,254,246,182,180,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P190 : check case4 (knownBool case4) 41 node4S190 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S191 : Prefix := ⟨[222,254,246,182,180,148,132,4],[232,236,237,239,175,171,139,11],255⟩
theorem node4P191 : check case4 (knownBool case4) 42 node4S191 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P190 (.nil))

def node4S192 : Prefix := ⟨[222,254,246,182,180,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P192 : check case4 (knownBool case4) 43 node4S192 = true :=
  branchNode (fuel := 42) (xs := [232])
    (by decide +kernel) (by decide +kernel) (.cons node4P191 (.nil))

def node4S193 : Prefix := ⟨[254,246,182,180,148,132,4],[236,237,239,175,171,139,11],255⟩
theorem node4P193 : check case4 (knownBool case4) 44 node4S193 = true :=
  branchNode (fuel := 43) (xs := [252,250,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P186 (.cons node4P189 (.cons node4P192 (.nil))))

def node4S194 : Prefix := ⟨[254,246,182,180,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P194 : check case4 (knownBool case4) 45 node4S194 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P193 (.nil))

def node4S195 : Prefix := ⟨[230,246,182,180,148,132,4],[236,237,239,175,171,139,11],247⟩
theorem node4P195 : check case4 (knownBool case4) 44 node4S195 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S196 : Prefix := ⟨[230,246,182,180,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P196 : check case4 (knownBool case4) 45 node4S196 = true :=
  branchNode (fuel := 44) (xs := [236])
    (by decide +kernel) (by decide +kernel) (.cons node4P195 (.nil))

def node4S197 : Prefix := ⟨[246,182,180,148,132,4],[237,239,175,171,139,11],246⟩
theorem node4P197 : check case4 (knownBool case4) 46 node4S197 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P194 (.cons node4P196 (.nil)))

def node4S198 : Prefix := ⟨[254,246,182,180,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P198 : check case4 (knownBool case4) 45 node4S198 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S199 : Prefix := ⟨[230,246,182,180,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P199 : check case4 (knownBool case4) 45 node4S199 = true :=
  acceptNode (p := [4,132,148,180,182,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6b6b4948404,33,13,7⟩) (by decide +kernel) rfl)

def node4S200 : Prefix := ⟨[246,182,180,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P200 : check case4 (knownBool case4) 46 node4S200 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P198 (.cons node4P199 (.nil)))

def node4S201 : Prefix := ⟨[254,246,182,180,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P201 : check case4 (knownBool case4) 45 node4S201 = true :=
  acceptNode (p := [4,132,148,180,182,246,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffef6b6b4948404,33,12,7⟩) (by decide +kernel) rfl)

def node4S202 : Prefix := ⟨[230,246,182,180,148,132,4],[223,255,239,175,171,139,11],246⟩
theorem node4P202 : check case4 (knownBool case4) 44 node4S202 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S203 : Prefix := ⟨[230,246,182,180,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P203 : check case4 (knownBool case4) 45 node4S203 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P202 (.nil))

def node4S204 : Prefix := ⟨[246,182,180,148,132,4],[255,239,175,171,139,11],246⟩
theorem node4P204 : check case4 (knownBool case4) 46 node4S204 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P201 (.cons node4P203 (.nil)))

def node4S205 : Prefix := ⟨[246,182,180,148,132,4],[239,175,171,139,11],246⟩
theorem node4P205 : check case4 (knownBool case4) 47 node4S205 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P185 (.cons node4P197 (.cons node4P200 (.cons node4P204 (.nil)))))

def node4S206 : Prefix := ⟨[182,180,148,132,4],[239,175,171,139,11],246⟩
theorem node4P206 : check case4 (knownBool case4) 48 node4S206 = true :=
  branchNode (fuel := 47) (xs := [246])
    (by decide +kernel) (by decide +kernel) (.cons node4P205 (.nil))

def node4S207 : Prefix := ⟨[182,180,148,132,4],[175,171,139,11],182⟩
theorem node4P207 : check case4 (knownBool case4) 49 node4S207 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P182 (.cons node4P206 (.nil)))

def node4S208 : Prefix := ⟨[254,252,188,180,148,132,4],[255,191,175,171,139,11],254⟩
theorem node4P208 : check case4 (knownBool case4) 45 node4S208 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,255,191,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafbffffefcbcb4948404,33,10,1⟩) (by decide +kernel) rfl)

def node4S209 : Prefix := ⟨[236,252,188,180,148,132,4],[223,255,191,175,171,139,11],252⟩
theorem node4P209 : check case4 (knownBool case4) 44 node4S209 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S210 : Prefix := ⟨[236,252,188,180,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P210 : check case4 (knownBool case4) 45 node4S210 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P209 (.nil))

def node4S211 : Prefix := ⟨[252,188,180,148,132,4],[255,191,175,171,139,11],252⟩
theorem node4P211 : check case4 (knownBool case4) 46 node4S211 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P208 (.cons node4P210 (.nil)))

def node4S212 : Prefix := ⟨[252,188,180,148,132,4],[191,175,171,139,11],252⟩
theorem node4P212 : check case4 (knownBool case4) 47 node4S212 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P211 (.nil))

def node4S213 : Prefix := ⟨[188,180,148,132,4],[191,175,171,139,11],188⟩
theorem node4P213 : check case4 (knownBool case4) 48 node4S213 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P212 (.nil))

def node4S214 : Prefix := ⟨[254,252,188,180,148,132,4],[238,239,175,171,139,11],255⟩
theorem node4P214 : check case4 (knownBool case4) 45 node4S214 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeefefcbcb4948404,34,2,6⟩) (by decide +kernel) rfl)

def node4S215 : Prefix := ⟨[236,252,188,180,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P215 : check case4 (knownBool case4) 45 node4S215 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,238,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefeeecfcbcb4948404,34,1,6⟩) (by decide +kernel) rfl)

def node4S216 : Prefix := ⟨[252,188,180,148,132,4],[238,239,175,171,139,11],253⟩
theorem node4P216 : check case4 (knownBool case4) 46 node4S216 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P214 (.cons node4P215 (.nil)))

def node4S217 : Prefix := ⟨[254,252,188,180,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P217 : check case4 (knownBool case4) 45 node4S217 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S218 : Prefix := ⟨[236,252,188,180,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P218 : check case4 (knownBool case4) 45 node4S218 = true :=
  acceptNode (p := [4,132,148,180,188,252,236,237,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefedecfcbcb4948404,34,1,7⟩) (by decide +kernel) rfl)

def node4S219 : Prefix := ⟨[252,188,180,148,132,4],[237,239,175,171,139,11],254⟩
theorem node4P219 : check case4 (knownBool case4) 46 node4S219 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P217 (.cons node4P218 (.nil)))

def node4S220 : Prefix := ⟨[218,250,254,252,188,180,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P220 : check case4 (knownBool case4) 41 node4S220 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S221 : Prefix := ⟨[250,254,252,188,180,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P221 : check case4 (knownBool case4) 42 node4S221 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P220 (.nil))

def node4S222 : Prefix := ⟨[250,254,252,188,180,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P222 : check case4 (knownBool case4) 43 node4S222 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P221 (.nil))

def node4S223 : Prefix := ⟨[246,254,252,188,180,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P223 : check case4 (knownBool case4) 43 node4S223 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,246,230,231,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafefe7e6f6fefcbcb4948404,34,4,1⟩) (by decide +kernel) rfl)

def node4S224 : Prefix := ⟨[218,222,254,252,188,180,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P224 : check case4 (knownBool case4) 41 node4S224 = true :=
  branchNode (fuel := 40) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S225 : Prefix := ⟨[222,254,252,188,180,148,132,4],[226,230,231,239,175,171,139,11],255⟩
theorem node4P225 : check case4 (knownBool case4) 42 node4S225 = true :=
  branchNode (fuel := 41) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P224 (.nil))

def node4S226 : Prefix := ⟨[222,254,252,188,180,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P226 : check case4 (knownBool case4) 43 node4S226 = true :=
  branchNode (fuel := 42) (xs := [226])
    (by decide +kernel) (by decide +kernel) (.cons node4P225 (.nil))

def node4S227 : Prefix := ⟨[254,252,188,180,148,132,4],[230,231,239,175,171,139,11],255⟩
theorem node4P227 : check case4 (knownBool case4) 44 node4S227 = true :=
  branchNode (fuel := 43) (xs := [250,246,222])
    (by decide +kernel) (by decide +kernel) (.cons node4P222 (.cons node4P223 (.cons node4P226 (.nil))))

def node4S228 : Prefix := ⟨[254,252,188,180,148,132,4],[231,239,175,171,139,11],254⟩
theorem node4P228 : check case4 (knownBool case4) 45 node4S228 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P227 (.nil))

def node4S229 : Prefix := ⟨[236,252,188,180,148,132,4],[230,231,239,175,171,139,11],253⟩
theorem node4P229 : check case4 (knownBool case4) 44 node4S229 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S230 : Prefix := ⟨[236,252,188,180,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P230 : check case4 (knownBool case4) 45 node4S230 = true :=
  branchNode (fuel := 44) (xs := [230])
    (by decide +kernel) (by decide +kernel) (.cons node4P229 (.nil))

def node4S231 : Prefix := ⟨[252,188,180,148,132,4],[231,239,175,171,139,11],252⟩
theorem node4P231 : check case4 (knownBool case4) 46 node4S231 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P228 (.cons node4P230 (.nil)))

def node4S232 : Prefix := ⟨[254,252,188,180,148,132,4],[255,239,175,171,139,11],254⟩
theorem node4P232 : check case4 (knownBool case4) 45 node4S232 = true :=
  acceptNode (p := [4,132,148,180,188,252,254,255,239,175,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babafeffffefcbcb4948404,34,2,7⟩) (by decide +kernel) rfl)

def node4S233 : Prefix := ⟨[236,252,188,180,148,132,4],[223,255,239,175,171,139,11],252⟩
theorem node4P233 : check case4 (knownBool case4) 44 node4S233 = true :=
  branchNode (fuel := 43) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S234 : Prefix := ⟨[236,252,188,180,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P234 : check case4 (knownBool case4) 45 node4S234 = true :=
  branchNode (fuel := 44) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P233 (.nil))

def node4S235 : Prefix := ⟨[252,188,180,148,132,4],[255,239,175,171,139,11],252⟩
theorem node4P235 : check case4 (knownBool case4) 46 node4S235 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P232 (.cons node4P234 (.nil)))

def node4S236 : Prefix := ⟨[252,188,180,148,132,4],[239,175,171,139,11],252⟩
theorem node4P236 : check case4 (knownBool case4) 47 node4S236 = true :=
  branchNode (fuel := 46) (xs := [238,237,231,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P216 (.cons node4P219 (.cons node4P231 (.cons node4P235 (.nil)))))

def node4S237 : Prefix := ⟨[188,180,148,132,4],[239,175,171,139,11],252⟩
theorem node4P237 : check case4 (knownBool case4) 48 node4S237 = true :=
  branchNode (fuel := 47) (xs := [252])
    (by decide +kernel) (by decide +kernel) (.cons node4P236 (.nil))

def node4S238 : Prefix := ⟨[188,180,148,132,4],[175,171,139,11],188⟩
theorem node4P238 : check case4 (knownBool case4) 49 node4S238 = true :=
  branchNode (fuel := 48) (xs := [191,239])
    (by decide +kernel) (by decide +kernel) (.cons node4P213 (.cons node4P237 (.nil)))

def node4S239 : Prefix := ⟨[180,148,132,4],[175,171,139,11],180⟩
theorem node4P239 : check case4 (knownBool case4) 50 node4S239 = true :=
  branchNode (fuel := 49) (xs := [182,188])
    (by decide +kernel) (by decide +kernel) (.cons node4P207 (.cons node4P238 (.nil)))

def node4S240 : Prefix := ⟨[180,148,132,4],[171,139,11],176⟩
theorem node4P240 : check case4 (knownBool case4) 51 node4S240 = true :=
  branchNode (fuel := 50) (xs := [187,235,170,175])
    (by decide +kernel) (by decide +kernel) (.cons node4P26 (.cons node4P113 (.cons node4P176 (.cons node4P239 (.nil)))))

def node4S241 : Prefix := ⟨[221,223,215,214,212,148,132,4],[238,254,250,186,187,171,139,11],255⟩
theorem node4P241 : check case4 (knownBool case4) 42 node4S241 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S242 : Prefix := ⟨[221,223,215,214,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P242 : check case4 (knownBool case4) 43 node4S242 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P241 (.nil))

def node4S243 : Prefix := ⟨[255,223,215,214,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P243 : check case4 (knownBool case4) 43 node4S243 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeffdfd7d6d4948404,34,5,0⟩) (by decide +kernel) rfl)

def node4S244 : Prefix := ⟨[223,215,214,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P244 : check case4 (knownBool case4) 44 node4S244 = true :=
  branchNode (fuel := 43) (xs := [221,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P242 (.cons node4P243 (.nil)))

def node4S245 : Prefix := ⟨[221,223,215,214,212,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P245 : check case4 (knownBool case4) 43 node4S245 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S246 : Prefix := ⟨[223,215,214,212,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P246 : check case4 (knownBool case4) 44 node4S246 = true :=
  branchNode (fuel := 43) (xs := [221])
    (by decide +kernel) (by decide +kernel) (.cons node4P245 (.nil))

def node4S247 : Prefix := ⟨[223,215,214,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P247 : check case4 (knownBool case4) 45 node4S247 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P244 (.cons node4P246 (.nil)))

def node4S248 : Prefix := ⟨[215,214,212,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P248 : check case4 (knownBool case4) 46 node4S248 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P247 (.nil))

def node4S249 : Prefix := ⟨[215,214,212,148,132,4],[186,187,171,139,11],243⟩
theorem node4P249 : check case4 (knownBool case4) 47 node4S249 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P248 (.nil))

def node4S250 : Prefix := ⟨[218,210,214,212,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P250 : check case4 (knownBool case4) 45 node4S250 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadad2d6d4948404,34,6,0⟩) (by decide +kernel) rfl)

def node4S251 : Prefix := ⟨[210,214,212,148,132,4],[250,186,187,171,139,11],247⟩
theorem node4P251 : check case4 (knownBool case4) 46 node4S251 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P250 (.nil))

def node4S252 : Prefix := ⟨[210,214,212,148,132,4],[186,187,171,139,11],247⟩
theorem node4P252 : check case4 (knownBool case4) 47 node4S252 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P251 (.nil))

def node4S253 : Prefix := ⟨[223,222,214,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P253 : check case4 (knownBool case4) 45 node4S253 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S254 : Prefix := ⟨[218,222,214,212,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P254 : check case4 (knownBool case4) 45 node4S254 = true :=
  acceptNode (p := [4,132,148,212,214,222,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadaded6d4948404,34,7,0⟩) (by decide +kernel) rfl)

def node4S255 : Prefix := ⟨[254,222,214,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P255 : check case4 (knownBool case4) 45 node4S255 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeded6d4948404,34,7,1⟩) (by decide +kernel) rfl)

def node4S256 : Prefix := ⟨[222,214,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P256 : check case4 (knownBool case4) 46 node4S256 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P253 (.cons node4P254 (.cons node4P255 (.nil))))

def node4S257 : Prefix := ⟨[222,214,212,148,132,4],[186,187,171,139,11],251⟩
theorem node4P257 : check case4 (knownBool case4) 47 node4S257 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P256 (.nil))

def node4S258 : Prefix := ⟨[254,246,214,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P258 : check case4 (knownBool case4) 45 node4S258 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafef6d6d4948404,34,7,2⟩) (by decide +kernel) rfl)

def node4S259 : Prefix := ⟨[230,246,214,212,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P259 : check case4 (knownBool case4) 45 node4S259 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S260 : Prefix := ⟨[246,214,212,148,132,4],[250,186,187,171,139,11],243⟩
theorem node4P260 : check case4 (knownBool case4) 46 node4S260 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P258 (.cons node4P259 (.nil)))

def node4S261 : Prefix := ⟨[246,214,212,148,132,4],[186,187,171,139,11],243⟩
theorem node4P261 : check case4 (knownBool case4) 47 node4S261 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P260 (.nil))

def node4S262 : Prefix := ⟨[214,212,148,132,4],[186,187,171,139,11],243⟩
theorem node4P262 : check case4 (knownBool case4) 48 node4S262 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P249 (.cons node4P252 (.cons node4P257 (.cons node4P261 (.nil)))))

def node4S263 : Prefix := ⟨[223,215,214,212,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P263 : check case4 (knownBool case4) 45 node4S263 = true :=
  acceptNode (p := [4,132,148,212,214,215,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfd7d6d4948404,34,7,3⟩) (by decide +kernel) rfl)

def node4S264 : Prefix := ⟨[215,214,212,148,132,4],[255,191,187,171,139,11],247⟩
theorem node4P264 : check case4 (knownBool case4) 46 node4S264 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P263 (.nil))

def node4S265 : Prefix := ⟨[215,214,212,148,132,4],[191,187,171,139,11],247⟩
theorem node4P265 : check case4 (knownBool case4) 47 node4S265 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P264 (.nil))

def node4S266 : Prefix := ⟨[216,218,210,214,212,148,132,4],[238,254,255,191,187,171,139,11],255⟩
theorem node4P266 : check case4 (knownBool case4) 42 node4S266 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S267 : Prefix := ⟨[216,218,210,214,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P267 : check case4 (knownBool case4) 43 node4S267 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P266 (.nil))

def node4S268 : Prefix := ⟨[250,218,210,214,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P268 : check case4 (knownBool case4) 43 node4S268 = true :=
  acceptNode (p := [4,132,148,212,214,210,218,250,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefadad2d6d4948404,34,8,0⟩) (by decide +kernel) rfl)

def node4S269 : Prefix := ⟨[218,210,214,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P269 : check case4 (knownBool case4) 44 node4S269 = true :=
  branchNode (fuel := 43) (xs := [216,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P267 (.cons node4P268 (.nil)))

def node4S270 : Prefix := ⟨[216,218,210,214,212,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P270 : check case4 (knownBool case4) 43 node4S270 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S271 : Prefix := ⟨[218,210,214,212,148,132,4],[223,255,191,187,171,139,11],254⟩
theorem node4P271 : check case4 (knownBool case4) 44 node4S271 = true :=
  branchNode (fuel := 43) (xs := [216])
    (by decide +kernel) (by decide +kernel) (.cons node4P270 (.nil))

def node4S272 : Prefix := ⟨[218,210,214,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P272 : check case4 (knownBool case4) 45 node4S272 = true :=
  branchNode (fuel := 44) (xs := [254,223])
    (by decide +kernel) (by decide +kernel) (.cons node4P269 (.cons node4P271 (.nil)))

def node4S273 : Prefix := ⟨[210,214,212,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P273 : check case4 (knownBool case4) 46 node4S273 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P272 (.nil))

def node4S274 : Prefix := ⟨[210,214,212,148,132,4],[191,187,171,139,11],246⟩
theorem node4P274 : check case4 (knownBool case4) 47 node4S274 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P273 (.nil))

def node4S275 : Prefix := ⟨[223,222,214,212,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P275 : check case4 (knownBool case4) 45 node4S275 = true :=
  acceptNode (p := [4,132,148,212,214,222,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfded6d4948404,34,7,4⟩) (by decide +kernel) rfl)

def node4S276 : Prefix := ⟨[218,222,214,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P276 : check case4 (knownBool case4) 45 node4S276 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S277 : Prefix := ⟨[254,222,214,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P277 : check case4 (knownBool case4) 45 node4S277 = true :=
  acceptNode (p := [4,132,148,212,214,222,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffeded6d4948404,34,7,5⟩) (by decide +kernel) rfl)

def node4S278 : Prefix := ⟨[222,214,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P278 : check case4 (knownBool case4) 46 node4S278 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P275 (.cons node4P276 (.cons node4P277 (.nil))))

def node4S279 : Prefix := ⟨[222,214,212,148,132,4],[191,187,171,139,11],254⟩
theorem node4P279 : check case4 (knownBool case4) 47 node4S279 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P278 (.nil))

def node4S280 : Prefix := ⟨[254,246,214,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P280 : check case4 (knownBool case4) 45 node4S280 = true :=
  acceptNode (p := [4,132,148,212,214,246,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffef6d6d4948404,34,7,6⟩) (by decide +kernel) rfl)

def node4S281 : Prefix := ⟨[230,246,214,212,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P281 : check case4 (knownBool case4) 45 node4S281 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S282 : Prefix := ⟨[246,214,212,148,132,4],[255,191,187,171,139,11],246⟩
theorem node4P282 : check case4 (knownBool case4) 46 node4S282 = true :=
  branchNode (fuel := 45) (xs := [254,230])
    (by decide +kernel) (by decide +kernel) (.cons node4P280 (.cons node4P281 (.nil)))

def node4S283 : Prefix := ⟨[246,214,212,148,132,4],[191,187,171,139,11],246⟩
theorem node4P283 : check case4 (knownBool case4) 47 node4S283 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P282 (.nil))

def node4S284 : Prefix := ⟨[214,212,148,132,4],[191,187,171,139,11],246⟩
theorem node4P284 : check case4 (knownBool case4) 48 node4S284 = true :=
  branchNode (fuel := 47) (xs := [215,210,222,246])
    (by decide +kernel) (by decide +kernel) (.cons node4P265 (.cons node4P274 (.cons node4P279 (.cons node4P283 (.nil)))))

def node4S285 : Prefix := ⟨[214,212,148,132,4],[187,171,139,11],242⟩
theorem node4P285 : check case4 (knownBool case4) 49 node4S285 = true :=
  branchNode (fuel := 48) (xs := [186,191])
    (by decide +kernel) (by decide +kernel) (.cons node4P262 (.cons node4P284 (.nil)))

def node4S286 : Prefix := ⟨[215,223,221,220,212,148,132,4],[238,254,250,186,187,171,139,11],255⟩
theorem node4P286 : check case4 (knownBool case4) 42 node4S286 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S287 : Prefix := ⟨[215,223,221,220,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P287 : check case4 (knownBool case4) 43 node4S287 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P286 (.nil))

def node4S288 : Prefix := ⟨[255,223,221,220,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P288 : check case4 (knownBool case4) 43 node4S288 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafeffdfdddcd4948404,34,9,0⟩) (by decide +kernel) rfl)

def node4S289 : Prefix := ⟨[223,221,220,212,148,132,4],[254,250,186,187,171,139,11],255⟩
theorem node4P289 : check case4 (knownBool case4) 44 node4S289 = true :=
  branchNode (fuel := 43) (xs := [215,255])
    (by decide +kernel) (by decide +kernel) (.cons node4P287 (.cons node4P288 (.nil)))

def node4S290 : Prefix := ⟨[215,223,221,220,212,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P290 : check case4 (knownBool case4) 43 node4S290 = true :=
  branchNode (fuel := 42) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S291 : Prefix := ⟨[223,221,220,212,148,132,4],[218,250,186,187,171,139,11],251⟩
theorem node4P291 : check case4 (knownBool case4) 44 node4S291 = true :=
  branchNode (fuel := 43) (xs := [215])
    (by decide +kernel) (by decide +kernel) (.cons node4P290 (.nil))

def node4S292 : Prefix := ⟨[223,221,220,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P292 : check case4 (knownBool case4) 45 node4S292 = true :=
  branchNode (fuel := 44) (xs := [254,218])
    (by decide +kernel) (by decide +kernel) (.cons node4P289 (.cons node4P291 (.nil)))

def node4S293 : Prefix := ⟨[221,220,212,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P293 : check case4 (knownBool case4) 46 node4S293 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P292 (.nil))

def node4S294 : Prefix := ⟨[221,220,212,148,132,4],[186,187,171,139,11],249⟩
theorem node4P294 : check case4 (knownBool case4) 47 node4S294 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P293 (.nil))

def node4S295 : Prefix := ⟨[223,222,220,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P295 : check case4 (knownBool case4) 45 node4S295 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S296 : Prefix := ⟨[218,222,220,212,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P296 : check case4 (knownBool case4) 45 node4S296 = true :=
  acceptNode (p := [4,132,148,212,220,222,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadadedcd4948404,34,10,0⟩) (by decide +kernel) rfl)

def node4S297 : Prefix := ⟨[254,222,220,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P297 : check case4 (knownBool case4) 45 node4S297 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafededcd4948404,34,10,1⟩) (by decide +kernel) rfl)

def node4S298 : Prefix := ⟨[222,220,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P298 : check case4 (knownBool case4) 46 node4S298 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P295 (.cons node4P296 (.cons node4P297 (.nil))))

def node4S299 : Prefix := ⟨[222,220,212,148,132,4],[186,187,171,139,11],251⟩
theorem node4P299 : check case4 (knownBool case4) 47 node4S299 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P298 (.nil))

def node4S300 : Prefix := ⟨[218,216,220,212,148,132,4],[250,186,187,171,139,11],255⟩
theorem node4P300 : check case4 (knownBool case4) 45 node4S300 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafadad8dcd4948404,34,10,2⟩) (by decide +kernel) rfl)

def node4S301 : Prefix := ⟨[216,220,212,148,132,4],[250,186,187,171,139,11],253⟩
theorem node4P301 : check case4 (knownBool case4) 46 node4S301 = true :=
  branchNode (fuel := 45) (xs := [218])
    (by decide +kernel) (by decide +kernel) (.cons node4P300 (.nil))

def node4S302 : Prefix := ⟨[216,220,212,148,132,4],[186,187,171,139,11],253⟩
theorem node4P302 : check case4 (knownBool case4) 47 node4S302 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P301 (.nil))

def node4S303 : Prefix := ⟨[254,252,220,212,148,132,4],[250,186,187,171,139,11],251⟩
theorem node4P303 : check case4 (knownBool case4) 45 node4S303 = true :=
  acceptNode (p := [4,132,148,212,220,252,254,250,186,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbafafefcdcd4948404,34,10,3⟩) (by decide +kernel) rfl)

def node4S304 : Prefix := ⟨[236,252,220,212,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P304 : check case4 (knownBool case4) 45 node4S304 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S305 : Prefix := ⟨[252,220,212,148,132,4],[250,186,187,171,139,11],249⟩
theorem node4P305 : check case4 (knownBool case4) 46 node4S305 = true :=
  branchNode (fuel := 45) (xs := [254,236])
    (by decide +kernel) (by decide +kernel) (.cons node4P303 (.cons node4P304 (.nil)))

def node4S306 : Prefix := ⟨[252,220,212,148,132,4],[186,187,171,139,11],249⟩
theorem node4P306 : check case4 (knownBool case4) 47 node4S306 = true :=
  branchNode (fuel := 46) (xs := [250])
    (by decide +kernel) (by decide +kernel) (.cons node4P305 (.nil))

def node4S307 : Prefix := ⟨[220,212,148,132,4],[186,187,171,139,11],249⟩
theorem node4P307 : check case4 (knownBool case4) 48 node4S307 = true :=
  branchNode (fuel := 47) (xs := [221,222,216,252])
    (by decide +kernel) (by decide +kernel) (.cons node4P294 (.cons node4P299 (.cons node4P302 (.cons node4P306 (.nil)))))

def node4S308 : Prefix := ⟨[223,221,220,212,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P308 : check case4 (knownBool case4) 45 node4S308 = true :=
  acceptNode (p := [4,132,148,212,220,221,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfdddcd4948404,34,10,4⟩) (by decide +kernel) rfl)

def node4S309 : Prefix := ⟨[221,220,212,148,132,4],[255,191,187,171,139,11],253⟩
theorem node4P309 : check case4 (knownBool case4) 46 node4S309 = true :=
  branchNode (fuel := 45) (xs := [223])
    (by decide +kernel) (by decide +kernel) (.cons node4P308 (.nil))

def node4S310 : Prefix := ⟨[221,220,212,148,132,4],[191,187,171,139,11],253⟩
theorem node4P310 : check case4 (knownBool case4) 47 node4S310 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P309 (.nil))

def node4S311 : Prefix := ⟨[223,222,220,212,148,132,4],[255,191,187,171,139,11],255⟩
theorem node4P311 : check case4 (knownBool case4) 45 node4S311 = true :=
  acceptNode (p := [4,132,148,212,220,222,223,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbfffdfdedcd4948404,34,10,5⟩) (by decide +kernel) rfl)

def node4S312 : Prefix := ⟨[218,222,220,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P312 : check case4 (knownBool case4) 45 node4S312 = true :=
  branchNode (fuel := 44) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S313 : Prefix := ⟨[254,222,220,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P313 : check case4 (knownBool case4) 45 node4S313 = true :=
  acceptNode (p := [4,132,148,212,220,222,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffededcd4948404,34,10,6⟩) (by decide +kernel) rfl)

def node4S314 : Prefix := ⟨[222,220,212,148,132,4],[255,191,187,171,139,11],254⟩
theorem node4P314 : check case4 (knownBool case4) 46 node4S314 = true :=
  branchNode (fuel := 45) (xs := [223,218,254])
    (by decide +kernel) (by decide +kernel) (.cons node4P311 (.cons node4P312 (.cons node4P313 (.nil))))

def node4S315 : Prefix := ⟨[222,220,212,148,132,4],[191,187,171,139,11],254⟩
theorem node4P315 : check case4 (knownBool case4) 47 node4S315 = true :=
  branchNode (fuel := 46) (xs := [255])
    (by decide +kernel) (by decide +kernel) (.cons node4P314 (.nil))

def node4S316 : Prefix := ⟨[210,218,216,220,212,148,132,4],[238,254,255,191,187,171,139,11],255⟩
theorem node4P316 : check case4 (knownBool case4) 42 node4S316 = true :=
  branchNode (fuel := 41) (xs := [])
    (by decide +kernel) (by decide +kernel) (.nil)

def node4S317 : Prefix := ⟨[210,218,216,220,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P317 : check case4 (knownBool case4) 43 node4S317 = true :=
  branchNode (fuel := 42) (xs := [238])
    (by decide +kernel) (by decide +kernel) (.cons node4P316 (.nil))

def node4S318 : Prefix := ⟨[250,218,216,220,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P318 : check case4 (knownBool case4) 43 node4S318 = true :=
  acceptNode (p := [4,132,148,212,220,216,218,250,254,255,191,187,171,139,11]) (by decide +kernel)
    (knownBool_of_entry (e := ⟨0x010b8babbbbffffefadad8dcd4948404,34,11,0⟩) (by decide +kernel) rfl)

def node4S319 : Prefix := ⟨[218,216,220,212,148,132,4],[254,255,191,187,171,139,11],255⟩
theorem node4P319 : check case4 (knownBool case4) 44 node4S319 = true :=
  branchNode (fuel := 43) (xs := [210,250])
    (by decide +kernel) (by decide +kernel) (.cons node4P317 (.cons node4P318 (.nil)))

end CoreTileLean.Enumeration

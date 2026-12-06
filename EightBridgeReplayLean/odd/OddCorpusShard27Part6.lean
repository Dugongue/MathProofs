import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case632Context : Context := [yes 4, yes 11, yes 26, yes 42, yes 52, yes 74, yes 117, yes 122, yes 138, yes 186, yes 218, yes 234, yes 247, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 59, no 64, no 70, no 76, no 91, no 107, no 155, no 171, no 203]

def case632Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 26, 11]) [
])
(.infer (no 22) (.use (.shorter [4, 22, 26, 11]) [
])
(.infer (no 28) (.use (.shorter [4, 28, 26, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 42, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 42, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 42, 11]) [
])
(.infer (no 50) (.use (.shorter [4, 52, 50, 26, 11]) [
])
(.infer (no 56) (.use (.shorter [4, 52, 56, 26, 11]) [
])
(.infer (no 62) (.use (.shorter [4, 52, 62, 26, 11]) [
])
(.infer (no 112) (.use (.shorter [4, 52, 112, 122, 26, 11]) [
])
(.infer (no 115) (.use (.shorter [4, 52, 117, 115, 122, 26, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 52, 118, 122, 26, 11]) [
])
(.infer (no 121) (.use (.shorter [4, 52, 117, 121, 122, 26, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 52, 124, 122, 26, 11]) [
])
(.infer (no 127) (.use (.shorter [4, 52, 117, 127, 122, 26, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 138, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 138, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 138, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 52, 176, 186, 26, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 52, 182, 186, 26, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 52, 188, 186, 26, 11]) [
])
(.localStep [35, 42, 50, 59, 98, 107, 115, 122] [(.bridge ⟨89, 51, 123, 35, 122, [35, 42, 122]⟩)] [no 35]
(.localStep [35, 42, 50, 59, 162, 171, 179, 186] [(.bridge ⟨153, 43, 163, 42, 179, [42, 186, 179]⟩), (.bridge ⟨153, 43, 51, 42, 179, [42, 162, 179]⟩)] [no 179]
(.localStep [19, 26, 50, 59, 82, 91, 115, 122] [(.bridge ⟨105, 51, 123, 19, 122, [19, 26, 122]⟩)] [no 19]
(.localStep [41, 42, 56, 59, 104, 107, 121, 122] [(.bridge ⟨83, 57, 123, 41, 122, [41, 42, 122]⟩)] [no 41]
(.localStep [41, 42, 56, 59, 168, 171, 185, 186] [(.bridge ⟨147, 43, 169, 42, 185, [42, 186, 185]⟩), (.bridge ⟨147, 43, 57, 42, 185, [42, 168, 185]⟩)] [no 185]
(.localStep [25, 26, 56, 59, 88, 91, 121, 122] [(.bridge ⟨99, 57, 123, 25, 122, [25, 26, 122]⟩)] [no 25]
(.localStep [42, 47, 59, 62, 107, 110, 122, 127] [(.bridge ⟨85, 63, 123, 47, 122, [47, 42, 122]⟩)] [no 47]
(.localStep [42, 47, 59, 62, 171, 174, 186, 191] [(.bridge ⟨149, 43, 175, 42, 191, [42, 186, 191]⟩), (.bridge ⟨149, 43, 63, 42, 191, [42, 174, 191]⟩)] [no 191]
(.localStep [26, 31, 59, 62, 91, 94, 122, 127] [(.bridge ⟨101, 63, 123, 31, 122, [31, 26, 122]⟩)] [no 31]
(.localStep [115, 118, 122, 127, 242, 247, 251, 254] [(.bridge ⟨141, 126, 246, 122, 247, [122, 251, 247]⟩), (.bridge ⟨141, 126, 119, 122, 247, [122, 242, 247]⟩), (.bridge ⟨141, 114, 119, 122, 247, [122, 251, 247]⟩)] [yes 242, yes 254]
(.localStep [115, 117, 121, 127, 241, 247, 251, 253] [(.bridge ⟨142, 113, 249, 117, 251, [117, 247, 251]⟩), (.bridge ⟨142, 125, 123, 117, 251, [117, 241, 251]⟩), (.bridge ⟨142, 113, 123, 117, 251, [117, 247, 251]⟩)] [yes 241, yes 253]
(.localStep [49, 59, 115, 121, 179, 185, 241, 251] [(.bridge ⟨202, 51, 187, 49, 251, [49, 241, 251]⟩)] [no 49]
(.localStep [55, 59, 115, 127, 179, 191, 247, 251] [(.bridge ⟨204, 51, 187, 55, 251, [55, 247, 251]⟩)] [no 55]
(.localStep [117, 118, 124, 127, 244, 247, 253, 254] [(.bridge ⟨139, 116, 126, 117, 254, [117, 247, 254]⟩)] [yes 244]
(.localStep [52, 55, 117, 118, 181, 182, 244, 247] [(.bridge ⟨195, 54, 183, 52, 247, [52, 117, 247]⟩)] [yes 181]
(.localStep [121, 122, 124, 127, 248, 251, 253, 254] [(.bridge ⟨135, 120, 125, 122, 253, [122, 251, 253]⟩)] [yes 248]
(.localStep [59, 61, 121, 127, 185, 191, 251, 253] [(.bridge ⟨198, 63, 187, 61, 251, [61, 253, 251]⟩)] [no 61]
(.localStep [50, 52, 112, 118, 176, 182, 242, 244] [(.bridge ⟨198, 54, 178, 52, 242, [52, 244, 242]⟩)] [yes 50, no 50]
(.clash (yes 50)))))))))))))))))))))))))))))))))))))))))
theorem case632Checked : Packed.check 7 40 (Packed.pack case632Context) case632Proof = true := by decide +kernel
theorem case632Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case632Context := Packed.check_sound H case632Checked



def case636Context : Context := [yes 4, yes 11, yes 52, yes 55, yes 61, yes 74, yes 117, yes 127, yes 181, yes 191, yes 218, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 62, no 64, no 70, no 76, no 118, no 124, no 182, no 188, no 244]

def case636Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 52, 55, 19, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 61, 25, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 55, 31, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 55, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 61, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 55, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 55, 59, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 52, 55, 127, 79, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 55, 127, 91, 11]) [
])
(.infer (no 94) (.use (.shorter [4, 52, 55, 127, 94, 74, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 55, 127, 107, 11]) [
])
(.infer (no 110) (.use (.shorter [4, 52, 55, 127, 110, 74, 11]) [
])
(.infer (no 122) (.use (.shorter [4, 52, 55, 127, 122, 74, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 52, 55, 191, 143, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 55, 191, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 55, 191, 171, 11]) [
])
(.localStep [28, 31, 61, 62, 93, 94, 124, 127] [(.bridge ⟨99, 30, 126, 28, 127, [28, 61, 127]⟩)] [no 28]
(.localStep [28, 31, 61, 62, 157, 158, 188, 191] [(.bridge ⟨163, 60, 156, 61, 158, [61, 191, 158]⟩), (.bridge ⟨163, 60, 30, 61, 158, [61, 157, 158]⟩)] [no 158]
(.localStep [22, 31, 55, 62, 87, 94, 118, 127] [(.bridge ⟨105, 30, 126, 22, 127, [22, 55, 127]⟩)] [no 22]
(.localStep [44, 47, 61, 62, 109, 110, 124, 127] [(.bridge ⟨83, 46, 126, 44, 127, [44, 61, 127]⟩)] [no 44]
(.localStep [44, 47, 61, 62, 173, 174, 188, 191] [(.bridge ⟨147, 60, 172, 61, 174, [61, 191, 174]⟩), (.bridge ⟨147, 60, 46, 61, 174, [61, 173, 174]⟩)] [no 174]
(.localStep [38, 47, 55, 62, 103, 110, 118, 127] [(.bridge ⟨89, 46, 126, 38, 127, [38, 55, 127]⟩)] [no 38]
(.localStep [56, 59, 61, 62, 121, 122, 124, 127] [(.bridge ⟨71, 58, 126, 56, 127, [56, 61, 127]⟩)] [no 56]
(.localStep [56, 59, 61, 62, 185, 186, 188, 191] [(.bridge ⟨135, 60, 184, 61, 186, [61, 191, 186]⟩), (.bridge ⟨135, 60, 58, 61, 186, [61, 185, 186]⟩)] [no 186]
(.localStep [50, 55, 59, 62, 115, 118, 122, 127] [(.bridge ⟨77, 58, 126, 50, 127, [50, 55, 127]⟩)] [no 50]
(.localStep [91, 94, 122, 127, 218, 223, 251, 254] [(.bridge ⟨165, 123, 219, 127, 218, [127, 254, 218]⟩), (.bridge ⟨165, 123, 90, 127, 218, [127, 223, 218]⟩), (.bridge ⟨165, 95, 90, 127, 218, [127, 251, 218]⟩)] [yes 223, yes 251]
(.localStep [74, 91, 107, 122, 203, 218, 234, 251] [(.bridge ⟨177, 75, 235, 74, 251, [74, 218, 251]⟩), (.bridge ⟨177, 106, 123, 74, 251, [74, 203, 251]⟩), (.bridge ⟨177, 75, 123, 74, 251, [74, 218, 251]⟩)] [yes 203, yes 234]
(.localStep [74, 94, 110, 122, 206, 218, 234, 254] [(.bridge ⟨180, 78, 126, 74, 254, [74, 218, 254]⟩)] [yes 206]
(.localStep [26, 62, 94, 122, 158, 186, 218, 254] [(.bridge ⟨228, 30, 190, 26, 254, [26, 218, 254]⟩)] [no 26]
(.localStep [107, 110, 122, 127, 234, 239, 251, 254] [(.bridge ⟨149, 111, 106, 127, 234, [127, 251, 234]⟩)] [yes 239]
(.localStep [42, 62, 110, 122, 174, 186, 234, 254] [(.bridge ⟨212, 46, 190, 42, 254, [42, 234, 254]⟩)] [no 42]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 45, 4, 61, [4, 52, 61]⟩), (.bridge ⟨57, 12, 45, 4, 61, [4, 21, 61]⟩), (.bridge ⟨57, 12, 29, 4, 61, [4, 37, 61]⟩)] [yes 21, yes 37]
(.localStep [11, 31, 79, 91, 143, 155, 203, 223] [(.bridge ⟨212, 15, 159, 11, 223, [11, 203, 223]⟩)] [yes 11, no 11]
(.clash (yes 11)))))))))))))))))))))))))))))))))))
theorem case636Checked : Packed.check 7 34 (Packed.pack case636Context) case636Proof = true := by decide +kernel
theorem case636Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case636Context := Packed.check_sound H case636Checked



def case750Context : Context := [yes 4, yes 11, yes 52, yes 56, yes 61, yes 121, yes 124, yes 185, yes 188, yes 193, yes 199, yes 203, yes 211, yes 213, yes 227, yes 229, yes 241, yes 247, yes 248, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 49, no 112, no 117, no 176, no 181, no 205, no 217, no 223, no 233, no 239, no 244, no 251]

def case750Proof : Certificate :=
(.infer (no 21) (.use (.shorter [4, 21, 213, 193, 203, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 56, 25, 11]) [
])
(.infer (no 26) (.use (.shorter [4, 52, 56, 26, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 61, 31, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 229, 193, 203, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 56, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 52, 56, 42, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 61, 47, 11]) [
])
(.infer (no 55) (.use (.shorter [4, 52, 55, 247, 199, 203, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 56, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 193, 203, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 193, 203, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 199, 203, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 52, 56, 121, 73, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 213, 193, 203, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 56, 121, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 229, 193, 203, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 56, 121, 107, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 52, 118, 247, 199, 203, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 193, 203, 11]) [
])
(.infer (no 133) (.use (.shorter [4, 133, 193, 203, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 199, 203, 11]) [
])
(.infer (no 137) (.use (.shorter [4, 52, 56, 185, 137, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 213, 193, 203, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 56, 185, 155, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 229, 193, 203, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 56, 185, 171, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 52, 182, 247, 199, 203, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 193, 203, 11]) [
])
(.infer (no 200) (.use (.shorter [4, 52, 56, 248, 200, 203, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 52, 56, 248, 218, 203, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 52, 56, 248, 234, 203, 11]) [
])
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 45, 4, 61, [4, 52, 61]⟩), (.bridge ⟨57, 5, 45, 4, 61, [4, 28, 61]⟩), (.bridge ⟨57, 5, 29, 4, 61, [4, 44, 61]⟩)] [yes 28, yes 44]
(.localStep [4, 13, 21, 28, 69, 76, 84, 93] [(.bridge ⟨89, 5, 85, 4, 93, [4, 28, 93]⟩)] [no 93]
(.localStep [4, 13, 21, 28, 133, 140, 148, 157] [(.bridge ⟨153, 5, 149, 4, 157, [4, 28, 157]⟩)] [no 157]
(.localStep [21, 28, 84, 93, 148, 157, 213, 220] [(.bridge ⟨201, 29, 149, 28, 213, [28, 220, 213]⟩)] [no 220]
(.localStep [21, 25, 49, 61, 81, 93, 117, 121] [(.bridge ⟨108, 53, 85, 61, 81, [61, 121, 81]⟩)] [no 81]
(.localStep [21, 25, 49, 61, 145, 157, 181, 185] [(.bridge ⟨172, 53, 149, 61, 145, [61, 185, 145]⟩)] [no 145]
(.localStep [21, 61, 93, 117, 157, 181, 213, 253] [(.bridge ⟨232, 53, 149, 61, 213, [61, 253, 213]⟩)] [yes 21, no 21]
(.clash (yes 21)))))))))))))))))))))))))))))))))))))))))
theorem case750Checked : Packed.check 7 40 (Packed.pack case750Context) case750Proof = true := by decide +kernel
theorem case750Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case750Context := Packed.check_sound H case750Checked



def case17Context : Context := [yes 4, yes 11, yes 16, yes 56, yes 131, yes 167, yes 247, yes 248, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 26, no 37, no 38, no 41, no 42, no 59, no 128, no 133, no 134, no 145, no 146, no 164]

def case17Proof : Certificate :=
(.use (.bridge ⟨60, 12, 40, 4, 56, [4, 16, 56]⟩) [
([yes 8], (.clash (yes 8))),
([yes 44], (.localStep [4, 7, 13, 14, 37, 38, 44, 47] [(.bridge ⟨43, 5, 39, 4, 47, [4, 44, 47]⟩)] [no 47]
(.localStep [4, 13, 37, 44, 133, 140, 164, 173] [(.bridge ⟨169, 5, 165, 4, 173, [4, 44, 173]⟩)] [no 173]
(.localStep [4, 14, 38, 44, 134, 140, 164, 174] [(.bridge ⟨170, 6, 166, 4, 174, [4, 44, 174]⟩)] [no 174]
(.infer (no 61) (.use (.shorter [4, 44, 61, 253, 247, 167, 131, 11]) [
])
(.infer (no 109) (.use (.shorter [4, 44, 109, 253, 247, 167, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 44, 124, 253, 247, 167, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 44, 188, 253, 247, 167, 131, 11]) [
])
(.infer (no 236) (.use (.shorter [4, 44, 236, 253, 247, 167, 131, 11]) [
])
(.localStep [41, 44, 56, 61, 104, 109, 121, 124] [(.bridge ⟨85, 45, 125, 44, 121, [44, 56, 121]⟩)] [no 121]
(.localStep [41, 44, 56, 61, 168, 173, 185, 188] [(.bridge ⟨149, 45, 189, 44, 185, [44, 56, 185]⟩)] [no 185]
(.localStep [56, 61, 121, 124, 185, 188, 248, 253] [(.bridge ⟨197, 57, 189, 56, 253, [56, 248, 253]⟩)] [yes 56, no 56]
(.clash (yes 56)))))))))))))),
([yes 4, yes 32], (.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 5, 39, 4, 35, [4, 32, 35]⟩)] [no 35]
(.localStep [1, 2, 32, 35, 128, 131, 161, 162] [(.bridge ⟨163, 34, 130, 32, 131, [32, 161, 131]⟩), (.bridge ⟨163, 33, 129, 32, 131, [32, 162, 131]⟩), (.bridge ⟨163, 0, 3, 32, 131, [32, 161, 131]⟩)] [no 161, no 162]
(.use (.bridge ⟨223, 33, 165, 32, 167, [32, 56, 248, 253, 247, 167]⟩) [
([yes 37], (.clash (yes 37))),
([yes 161], (.clash (yes 161))),
([yes 32, yes 164], (.clash (yes 164))),
([yes 35, yes 167], (.clash (yes 35))),
([yes 41, yes 173], (.clash (yes 41))),
([yes 49, yes 181], (.use (.shorter [4, 16, 49, 181, 167, 131, 11]) [
])),
([yes 97, yes 229], (.use (.shorter [4, 32, 97, 229, 167, 131, 11]) [
]))])))),
([yes 28, yes 56], (.localStep [8, 11, 13, 14, 25, 26, 28, 31] [(.bridge ⟨23, 10, 24, 11, 28, [11, 31, 28]⟩)] [no 31]
(.infer (no 61) (.use (.shorter [4, 28, 61, 253, 247, 167, 131, 11]) [
])
(.infer (no 93) (.use (.shorter [4, 28, 93, 253, 247, 167, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 28, 124, 253, 247, 167, 131, 11]) [
])
(.infer (no 157) (.use (.shorter [4, 28, 157, 253, 247, 167, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 28, 188, 253, 247, 167, 131, 11]) [
])
(.infer (no 220) (.use (.shorter [4, 28, 220, 253, 247, 167, 131, 11]) [
])
(.localStep [25, 28, 56, 61, 88, 93, 121, 124] [(.bridge ⟨101, 29, 125, 28, 121, [28, 56, 121]⟩)] [no 121]
(.localStep [25, 28, 56, 61, 152, 157, 185, 188] [(.bridge ⟨165, 29, 189, 28, 185, [28, 56, 185]⟩)] [no 185]
(.localStep [56, 61, 121, 124, 185, 188, 248, 253] [(.bridge ⟨197, 57, 189, 56, 253, [56, 248, 253]⟩)] [yes 56, no 56]
(.clash (yes 56)))))))))))))])
theorem case17Checked : Packed.check 8 13 (Packed.pack case17Context) case17Proof = true := by decide +kernel
theorem case17Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case17Context := Packed.check_sound H case17Checked



def case332Context : Context := [yes 4, yes 11, yes 28, yes 61, yes 74, yes 224, yes 227, yes 229, yes 230, yes 234, yes 241, yes 242, yes 244, yes 247, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 41, no 47, no 59, no 64, no 70, no 76, no 88, no 94, no 233, no 236, no 239, no 248, no 251, no 254]

def case332Proof : Certificate :=
(.infer (no 32) (.use (.shorter [4, 32, 224, 234, 74, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 28, 61, 253, 229, 227, 35, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 229, 224, 234, 74, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 230, 234, 74, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 244, 224, 234, 74, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 28, 61, 253, 229, 227, 67, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 229, 224, 234, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 244, 224, 234, 74, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 224, 234, 74, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 28, 61, 253, 229, 227, 107, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 28, 124, 244, 224, 234, 74, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 224, 234, 74, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 28, 61, 253, 229, 227, 131, 11]) [
])
(.infer (no 133) (.use (.shorter [4, 133, 229, 224, 234, 74, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 230, 234, 74, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 244, 224, 234, 74, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 224, 234, 74, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 28, 61, 253, 229, 227, 171, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 28, 188, 244, 224, 234, 74, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 224, 234, 74, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 28, 61, 253, 229, 227, 203, 11]) [
])
(.infer (no 220) (.use (.shorter [4, 28, 220, 244, 224, 234, 74, 11]) [
])
(.localStep [2, 11, 35, 42, 67, 74, 98, 107] [(.bridge ⟨105, 3, 99, 11, 98, [11, 74, 98]⟩), (.bridge ⟨105, 3, 99, 11, 98, [11, 42, 98]⟩)] [no 98]
(.localStep [35, 42, 98, 107, 162, 171, 227, 234] [(.bridge ⟨201, 43, 163, 42, 227, [42, 234, 227]⟩), (.bridge ⟨201, 43, 99, 42, 227, [42, 162, 227]⟩)] [no 42]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 53, 4, 61, [4, 28, 61]⟩), (.bridge ⟨57, 36, 45, 4, 61, [4, 21, 61]⟩)] [yes 21, yes 44]
(.localStep [37, 44, 52, 61, 100, 109, 117, 124] [(.bridge ⟨89, 36, 116, 44, 117, [44, 61, 117]⟩)] [no 117]
(.localStep [37, 44, 52, 61, 164, 173, 181, 188] [(.bridge ⟨153, 36, 180, 44, 181, [44, 61, 181]⟩)] [no 181]
(.localStep [4, 13, 37, 44, 69, 76, 100, 109] [(.bridge ⟨105, 5, 101, 4, 109, [4, 44, 109]⟩)] [no 109]
(.localStep [4, 13, 37, 44, 133, 140, 164, 173] [(.bridge ⟨169, 5, 165, 4, 173, [4, 44, 173]⟩)] [no 173]
(.localStep [37, 61, 109, 117, 173, 181, 229, 253] [(.bridge ⟨216, 53, 165, 61, 229, [61, 253, 229]⟩)] [yes 37, no 37]
(.clash (yes 37))))))))))))))))))))))))))))))))
theorem case332Checked : Packed.check 8 31 (Packed.pack case332Context) case332Proof = true := by decide +kernel
theorem case332Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case332Context := Packed.check_sound H case332Checked



def case459Context : Context := [yes 4, yes 11, yes 16, yes 52, yes 84, yes 112, yes 148, yes 176, yes 203, yes 208, yes 224, yes 227, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 32, no 64, no 100, no 128, no 164, no 196]

def case459Proof : Certificate :=
(.localStep [1, 2, 8, 11, 16, 19, 25, 26] [(.bridge ⟨27, 10, 18, 11, 16, [11, 25, 16]⟩), (.bridge ⟨27, 9, 17, 11, 16, [11, 26, 16]⟩), (.bridge ⟨27, 3, 0, 11, 16, [11, 25, 16]⟩)] [no 25, no 26]
(.infer (no 193) (.use (.shorter [4, 16, 208, 193, 203, 11]) [
])
(.infer (no 194) (.use (.shorter [4, 16, 208, 194, 203, 11]) [
])
(.infer (no 200) (.use (.shorter [4, 16, 208, 200, 203, 11]) [
])
(.infer (no 211) (.use (.shorter [4, 16, 208, 211, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 16, 208, 217, 203, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 16, 208, 218, 203, 11]) [
])
(.localStep [193, 194, 200, 203, 224, 227, 233, 234] [(.bridge ⟨43, 202, 232, 203, 224, [203, 227, 224]⟩), (.bridge ⟨43, 202, 192, 203, 224, [203, 227, 224]⟩), (.bridge ⟨43, 201, 192, 203, 224, [203, 227, 224]⟩)] [yes 233, yes 234]
(.localStep [193, 194, 208, 211, 224, 227, 241, 242] [(.bridge ⟨51, 209, 243, 208, 227, [208, 224, 227]⟩), (.bridge ⟨51, 210, 195, 208, 227, [208, 224, 227]⟩), (.bridge ⟨51, 209, 195, 208, 227, [208, 224, 227]⟩)] [yes 241, yes 242]
(.localStep [193, 200, 208, 217, 224, 233, 241, 248] [(.bridge ⟨57, 216, 201, 208, 233, [208, 224, 233]⟩)] [yes 248]
(.localStep [193, 203, 211, 217, 227, 233, 241, 251] [(.bridge ⟨58, 219, 209, 203, 241, [203, 227, 241]⟩)] [yes 251]
(.use (.bridge ⟨251, 10, 18, 11, 16, [11, 203, 227, 224, 112, 16]⟩) [
([yes 2], (.clash (yes 2))),
([yes 26], (.clash (yes 26))),
([yes 11, yes 19], (.clash (yes 19))),
([yes 8, yes 16], (.clash (yes 8))),
([yes 42, yes 50], (.use (.shorter [4, 16, 50, 42, 11]) [
])),
([yes 74, yes 82], (.use (.shorter [4, 16, 82, 74, 11]) [
])),
([yes 138, yes 146], (.use (.shorter [4, 16, 146, 138, 11]) [
]))]))))))))))))
theorem case459Checked : Packed.check 6 13 (Packed.pack case459Context) case459Proof = true := by decide +kernel
theorem case459Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case459Context := Packed.check_sound H case459Checked



def case608Context : Context := [yes 4, yes 11, yes 52, yes 117, yes 118, yes 124, yes 127, yes 171, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 181, no 182, no 188]

def case608Proof : Certificate :=
(.infer (no 31) (.use (.shorter [4, 52, 117, 127, 31, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 117, 127, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 117, 127, 59, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 52, 117, 127, 79, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 117, 127, 91, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 117, 127, 107, 11]) [
])
(.localStep [11, 31, 47, 59, 143, 155, 171, 191] [(.bridge ⟨180, 15, 159, 11, 191, [11, 171, 191]⟩), (.bridge ⟨180, 27, 63, 11, 191, [11, 143, 191]⟩), (.bridge ⟨180, 15, 63, 11, 191, [11, 155, 191]⟩)] [yes 143, yes 155]
(.localStep [31, 59, 91, 127, 155, 191, 223, 251] [(.bridge ⟨228, 123, 219, 127, 155, [127, 191, 155]⟩), (.bridge ⟨228, 123, 27, 127, 155, [127, 191, 155]⟩), (.bridge ⟨228, 95, 27, 127, 155, [127, 191, 155]⟩)] [yes 223, yes 251]
(.localStep [31, 47, 79, 127, 143, 191, 223, 239] [(.bridge ⟨240, 111, 15, 127, 143, [127, 191, 143]⟩)] [yes 239]
(.localStep [11, 47, 79, 107, 143, 171, 203, 239] [(.bridge ⟨228, 75, 111, 11, 239, [11, 143, 239]⟩)] [yes 203]
(.infer (no 133) (.use (.shorter [4, 133, 143, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 143, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 143, 11]) [
])
(.use (.bridge ⟨251, 5, 141, 4, 143, [4, 52, 117, 127, 191, 143]⟩) [
([yes 13], (.clash (yes 13))),
([yes 133], (.clash (yes 133))),
([yes 4, yes 140], (.clash (yes 140))),
([yes 7, yes 143], (.clash (yes 7))),
([yes 21, yes 157], (.use (.shorter [4, 21, 157, 143, 11]) [
])),
([yes 37, yes 173], (.use (.shorter [4, 37, 173, 143, 11]) [
])),
([yes 69, yes 205], (.use (.shorter [4, 69, 205, 143, 11]) [
]))]))))))))))))))
theorem case608Checked : Packed.check 6 15 (Packed.pack case608Context) case608Proof = true := by decide +kernel
theorem case608Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case608Context := Packed.check_sound H case608Checked



def case846Context : Context := [yes 4, yes 11, yes 52, yes 91, yes 127, yes 181, yes 182, yes 188, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 117, no 118, no 124]

def case846Proof : Certificate :=
(.infer (no 31) (.use (.shorter [4, 52, 181, 191, 31, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 181, 191, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 181, 191, 59, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 52, 181, 191, 143, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 181, 191, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 181, 191, 171, 11]) [
])
(.localStep [11, 31, 47, 59, 79, 91, 107, 127] [(.bridge ⟨116, 15, 111, 11, 127, [11, 91, 127]⟩), (.bridge ⟨116, 43, 63, 11, 127, [11, 79, 127]⟩), (.bridge ⟨116, 15, 63, 11, 127, [11, 91, 127]⟩)] [yes 79, yes 107]
(.localStep [31, 59, 91, 127, 155, 191, 223, 251] [(.bridge ⟨228, 27, 187, 91, 191, [91, 127, 191]⟩), (.bridge ⟨228, 27, 159, 91, 191, [91, 127, 191]⟩)] [yes 223, yes 251]
(.localStep [31, 47, 79, 127, 143, 191, 223, 239] [(.bridge ⟨240, 15, 175, 79, 191, [79, 127, 191]⟩)] [yes 239]
(.localStep [11, 47, 79, 107, 143, 171, 203, 239] [(.bridge ⟨228, 139, 175, 11, 239, [11, 79, 239]⟩)] [yes 203]
(.infer (no 69) (.use (.shorter [4, 69, 79, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 79, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 79, 11]) [
])
(.use (.bridge ⟨251, 5, 77, 4, 79, [4, 52, 181, 191, 127, 79]⟩) [
([yes 13], (.clash (yes 13))),
([yes 69], (.clash (yes 69))),
([yes 4, yes 76], (.clash (yes 76))),
([yes 7, yes 79], (.clash (yes 7))),
([yes 21, yes 93], (.use (.shorter [4, 21, 93, 79, 11]) [
])),
([yes 37, yes 109], (.use (.shorter [4, 37, 109, 79, 11]) [
])),
([yes 133, yes 205], (.use (.shorter [4, 133, 205, 79, 11]) [
]))]))))))))))))))
theorem case846Checked : Packed.check 6 15 (Packed.pack case846Context) case846Proof = true := by decide +kernel
theorem case846Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case846Context := Packed.check_sound H case846Checked




end OddCert

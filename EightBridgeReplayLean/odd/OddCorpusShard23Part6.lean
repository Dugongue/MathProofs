import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case218Context : Context := [yes 4, yes 11, yes 21, yes 37, yes 69, yes 117, yes 133, yes 181, yes 203, yes 213, yes 218, yes 229, yes 244, yes 248, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 52, no 84, no 100, no 148, no 164, no 196]

def case218Proof : Certificate :=
(.infer (no 35) (.use (.shorter [4, 37, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 37, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 37, 47, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 69, 67, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 69, 73, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 69, 79, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 133, 131, 11]) [
])
(.infer (no 137) (.use (.shorter [4, 133, 137, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 133, 143, 11]) [
])
(.infer (no 193) (.use (.shorter [4, 69, 193, 203, 11]) [
])
(.infer (no 199) (.use (.shorter [4, 69, 199, 203, 11]) [
])
(.infer (no 205) (.use (.shorter [4, 69, 205, 203, 11]) [
])
(.infer (no 208) (.use (.shorter [4, 21, 213, 208, 218, 203, 11]) [
])
(.infer (no 211) (.use (.shorter [4, 21, 213, 211, 203, 11]) [
])
(.infer (no 214) (.use (.shorter [4, 21, 213, 214, 218, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 21, 213, 217, 203, 11]) [
])
(.infer (no 220) (.use (.shorter [4, 21, 213, 220, 218, 203, 11]) [
])
(.infer (no 223) (.use (.shorter [4, 21, 213, 223, 203, 11]) [
])
(.infer (no 227) (.use (.shorter [4, 37, 229, 227, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 37, 229, 233, 203, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 37, 229, 239, 203, 11]) [
])
(.localStep [128, 133, 145, 148, 193, 196, 208, 213] [(.bridge ⟨85, 144, 212, 128, 213, [128, 133, 213]⟩), (.bridge ⟨85, 192, 212, 128, 213, [128, 133, 213]⟩)] [no 128]
(.localStep [64, 69, 81, 84, 193, 196, 208, 213] [(.bridge ⟨149, 80, 212, 64, 213, [64, 69, 213]⟩), (.bridge ⟨149, 192, 212, 64, 213, [64, 69, 213]⟩)] [no 64]
(.localStep [128, 133, 161, 164, 193, 196, 224, 229] [(.bridge ⟨101, 132, 192, 133, 224, [133, 229, 224]⟩), (.bridge ⟨101, 132, 192, 133, 224, [133, 161, 224]⟩)] [no 224]
(.localStep [133, 134, 148, 151, 196, 199, 213, 214] [(.bridge ⟨83, 150, 212, 134, 213, [134, 133, 213]⟩), (.bridge ⟨83, 198, 212, 134, 213, [134, 133, 213]⟩)] [no 134]
(.localStep [69, 70, 84, 87, 196, 199, 213, 214] [(.bridge ⟨147, 86, 212, 70, 213, [70, 69, 213]⟩), (.bridge ⟨147, 198, 212, 70, 213, [70, 69, 213]⟩)] [no 70]
(.localStep [133, 134, 164, 167, 196, 199, 229, 230] [(.bridge ⟨99, 132, 198, 133, 230, [133, 229, 230]⟩), (.bridge ⟨99, 132, 198, 133, 230, [133, 167, 230]⟩)] [no 230]
(.localStep [133, 140, 148, 157, 196, 205, 213, 220] [(.bridge ⟨89, 156, 212, 140, 213, [140, 133, 213]⟩), (.bridge ⟨89, 204, 212, 140, 213, [140, 133, 213]⟩)] [no 140]
(.localStep [69, 76, 84, 93, 196, 205, 213, 220] [(.bridge ⟨153, 92, 212, 76, 213, [76, 69, 213]⟩), (.bridge ⟨153, 204, 212, 76, 213, [76, 69, 213]⟩)] [no 76]
(.localStep [133, 140, 164, 173, 196, 205, 229, 236] [(.bridge ⟨105, 132, 204, 133, 236, [133, 229, 236]⟩), (.bridge ⟨105, 132, 204, 133, 236, [133, 173, 236]⟩)] [no 236]
(.localStep [208, 213, 217, 220, 241, 244, 248, 253] [(.bridge ⟨45, 209, 249, 213, 248, [213, 244, 248]⟩), (.bridge ⟨45, 221, 216, 213, 248, [213, 241, 248]⟩), (.bridge ⟨45, 209, 216, 213, 248, [213, 244, 248]⟩)] [yes 241, yes 253]
(.localStep [208, 214, 218, 220, 242, 244, 248, 254] [(.bridge ⟨46, 222, 246, 218, 244, [218, 248, 244]⟩), (.bridge ⟨46, 222, 212, 218, 244, [218, 242, 244]⟩), (.bridge ⟨46, 210, 212, 218, 244, [218, 248, 244]⟩)] [yes 242, yes 254]
(.localStep [194, 196, 208, 214, 224, 230, 242, 244] [(.bridge ⟨54, 192, 228, 194, 244, [194, 242, 244]⟩)] [no 194]
(.localStep [196, 200, 208, 220, 224, 236, 244, 248] [(.bridge ⟨60, 204, 228, 200, 244, [200, 248, 244]⟩)] [no 200]
(.localStep [194, 203, 211, 218, 227, 234, 242, 251] [(.bridge ⟨57, 195, 243, 203, 242, [203, 218, 242]⟩), (.bridge ⟨57, 195, 226, 203, 242, [203, 218, 242]⟩)] [yes 234, yes 251]
(.localStep [211, 213, 217, 223, 241, 247, 251, 253] [(.bridge ⟨46, 215, 219, 213, 251, [213, 241, 251]⟩)] [yes 247]
(.localStep [196, 206, 214, 220, 230, 236, 244, 254] [(.bridge ⟨58, 204, 228, 206, 244, [206, 254, 244]⟩)] [no 206]
(.localStep [193, 203, 211, 217, 227, 233, 241, 251] [(.bridge ⟨58, 201, 225, 203, 241, [203, 251, 241]⟩)] [yes 193, no 193]
(.clash (yes 193))))))))))))))))))))))))))))))))))))))))
theorem case218Checked : Packed.check 7 39 (Packed.pack case218Context) case218Proof = true := by decide +kernel
theorem case218Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case218Context := Packed.check_sound H case218Checked



def case640Context : Context := [yes 4, yes 11, yes 52, yes 55, yes 61, yes 117, yes 127, yes 138, yes 181, yes 191, yes 234, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 62, no 118, no 124, no 128, no 134, no 140, no 182, no 188, no 244]

def case640Proof : Certificate :=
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
(.infer (no 107) (.use (.shorter [4, 52, 55, 127, 107, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 52, 55, 191, 143, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 55, 191, 155, 11]) [
])
(.infer (no 158) (.use (.shorter [4, 52, 55, 191, 158, 138, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 55, 191, 171, 11]) [
])
(.infer (no 174) (.use (.shorter [4, 52, 55, 191, 174, 138, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 52, 55, 191, 186, 138, 11]) [
])
(.localStep [28, 31, 61, 62, 157, 158, 188, 191] [(.bridge ⟨163, 30, 190, 28, 191, [28, 61, 191]⟩)] [no 28]
(.localStep [22, 31, 55, 62, 151, 158, 182, 191] [(.bridge ⟨169, 30, 190, 22, 191, [22, 55, 191]⟩)] [no 22]
(.localStep [44, 47, 61, 62, 173, 174, 188, 191] [(.bridge ⟨147, 46, 190, 44, 191, [44, 61, 191]⟩)] [no 44]
(.localStep [38, 47, 55, 62, 167, 174, 182, 191] [(.bridge ⟨153, 46, 190, 38, 191, [38, 55, 191]⟩)] [no 38]
(.localStep [56, 59, 61, 62, 185, 186, 188, 191] [(.bridge ⟨135, 58, 190, 56, 191, [56, 61, 191]⟩)] [no 56]
(.localStep [50, 55, 59, 62, 179, 182, 186, 191] [(.bridge ⟨141, 58, 190, 50, 191, [50, 55, 191]⟩)] [no 50]
(.localStep [138, 158, 174, 186, 206, 218, 234, 254] [(.bridge ⟨116, 142, 222, 138, 254, [138, 234, 254]⟩), (.bridge ⟨116, 154, 190, 138, 254, [138, 206, 254]⟩), (.bridge ⟨116, 142, 190, 138, 254, [138, 218, 254]⟩)] [yes 206, yes 218]
(.localStep [171, 174, 186, 191, 234, 239, 251, 254] [(.bridge ⟨85, 187, 235, 191, 234, [191, 254, 234]⟩), (.bridge ⟨85, 187, 170, 191, 234, [191, 239, 234]⟩), (.bridge ⟨85, 175, 170, 191, 234, [191, 251, 234]⟩)] [yes 239, yes 251]
(.localStep [28, 31, 61, 62, 93, 94, 124, 127] [(.bridge ⟨99, 60, 92, 61, 94, [61, 127, 94]⟩), (.bridge ⟨99, 60, 30, 61, 94, [61, 93, 94]⟩)] [no 94]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 45, 4, 61, [4, 52, 61]⟩), (.bridge ⟨57, 12, 45, 4, 61, [4, 21, 61]⟩), (.bridge ⟨57, 12, 29, 4, 61, [4, 37, 61]⟩)] [yes 21, yes 37]
(.localStep [44, 47, 61, 62, 109, 110, 124, 127] [(.bridge ⟨83, 60, 108, 61, 110, [61, 127, 110]⟩), (.bridge ⟨83, 60, 46, 61, 110, [61, 109, 110]⟩)] [no 110]
(.localStep [56, 59, 61, 62, 121, 122, 124, 127] [(.bridge ⟨71, 60, 120, 61, 122, [61, 127, 122]⟩), (.bridge ⟨71, 60, 58, 61, 122, [61, 121, 122]⟩)] [no 122]
(.localStep [138, 143, 171, 174, 203, 206, 234, 239] [(.bridge ⟨101, 139, 175, 138, 239, [138, 206, 239]⟩)] [yes 203]
(.localStep [11, 14, 74, 79, 138, 143, 203, 206] [(.bridge ⟨197, 15, 78, 11, 206, [11, 138, 206]⟩)] [yes 74]
(.localStep [143, 158, 174, 191, 206, 223, 239, 254] [(.bridge ⟨113, 159, 142, 191, 206, [191, 239, 206]⟩)] [yes 223]
(.localStep [26, 31, 91, 94, 155, 158, 218, 223] [(.bridge ⟨197, 27, 159, 26, 223, [26, 218, 223]⟩)] [no 26]
(.localStep [42, 47, 107, 110, 171, 174, 234, 239] [(.bridge ⟨197, 43, 175, 42, 239, [42, 234, 239]⟩)] [no 42]
(.localStep [11, 47, 79, 107, 143, 171, 203, 239] [(.bridge ⟨228, 15, 175, 11, 239, [11, 203, 239]⟩)] [yes 11, no 11]
(.clash (yes 11))))))))))))))))))))))))))))))))))))
theorem case640Checked : Packed.check 7 35 (Packed.pack case640Context) case640Proof = true := by decide +kernel
theorem case640Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case640Context := Packed.check_sound H case640Checked



def case675Context : Context := [yes 4, yes 11, yes 52, yes 55, yes 61, yes 117, yes 127, yes 181, yes 191, yes 200, yes 203, yes 206, yes 218, yes 220, yes 234, yes 236, yes 247, yes 248, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 62, no 118, no 124, no 182, no 188, no 205, no 217, no 223, no 233, no 239, no 244, no 251]

def case675Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 52, 55, 19, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 61, 25, 11]) [
])
(.infer (no 28) (.use (.shorter [4, 28, 220, 200, 203, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 55, 31, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 55, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 61, 41, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 236, 200, 203, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 55, 47, 11]) [
])
(.infer (no 56) (.use (.shorter [4, 52, 56, 248, 200, 203, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 55, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 200, 203, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 206, 203, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 200, 203, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 52, 55, 127, 79, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 220, 200, 203, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 55, 127, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 236, 200, 203, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 55, 127, 107, 11]) [
])
(.infer (no 112) (.use (.shorter [4, 52, 112, 248, 200, 203, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 200, 203, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 206, 203, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 200, 203, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 52, 55, 191, 143, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 220, 200, 203, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 55, 191, 155, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 236, 200, 203, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 55, 191, 171, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 52, 176, 248, 200, 203, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 200, 203, 11]) [
])
(.infer (no 199) (.use (.shorter [4, 52, 55, 247, 199, 203, 11]) [
])
(.infer (no 211) (.use (.shorter [4, 52, 55, 247, 211, 203, 11]) [
])
(.infer (no 227) (.use (.shorter [4, 52, 55, 247, 227, 203, 11]) [
])
(.localStep [28, 31, 61, 62, 93, 94, 124, 127] [(.bridge ⟨99, 60, 92, 61, 94, [61, 127, 94]⟩), (.bridge ⟨99, 60, 30, 61, 94, [61, 93, 94]⟩)] [no 94]
(.localStep [28, 31, 61, 62, 157, 158, 188, 191] [(.bridge ⟨163, 60, 156, 61, 158, [61, 191, 158]⟩), (.bridge ⟨163, 60, 30, 61, 158, [61, 157, 158]⟩)] [no 158]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 45, 4, 61, [4, 52, 61]⟩), (.bridge ⟨57, 12, 45, 4, 61, [4, 21, 61]⟩), (.bridge ⟨57, 12, 29, 4, 61, [4, 37, 61]⟩)] [yes 21, yes 37]
(.localStep [4, 13, 21, 28, 69, 76, 84, 93] [(.bridge ⟨89, 12, 92, 4, 93, [4, 21, 93]⟩)] [no 93]
(.localStep [4, 13, 21, 28, 133, 140, 148, 157] [(.bridge ⟨153, 12, 156, 4, 157, [4, 21, 157]⟩)] [no 157]
(.localStep [21, 28, 84, 93, 148, 157, 213, 220] [(.bridge ⟨201, 20, 156, 21, 220, [21, 213, 220]⟩)] [no 213]
(.localStep [28, 61, 93, 124, 157, 188, 220, 253] [(.bridge ⟨225, 60, 156, 61, 220, [61, 253, 220]⟩)] [yes 28, no 28]
(.clash (yes 28)))))))))))))))))))))))))))))))))))))))))
theorem case675Checked : Packed.check 7 40 (Packed.pack case675Context) case675Proof = true := by decide +kernel
theorem case675Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case675Context := Packed.check_sound H case675Checked



def case132Context : Context := [yes 4, yes 11, yes 21, yes 55, yes 137, yes 168, yes 242, yes 247, yes 248, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 32, no 35, no 44, no 47, no 59, no 128, no 133, no 140, no 145, no 157, no 164]

def case132Proof : Certificate :=
(.use (.bridge ⟨51, 6, 39, 4, 55, [4, 21, 55]⟩) [
([yes 7], (.clash (yes 7))),
([yes 38], (.localStep [2, 7, 11, 14, 35, 38, 42, 47] [(.bridge ⟨45, 15, 39, 11, 38, [11, 42, 38]⟩)] [no 42]
(.localStep [2, 4, 32, 38, 128, 134, 162, 164] [(.bridge ⟨166, 0, 160, 4, 162, [4, 38, 162]⟩)] [no 162]
(.localStep [4, 14, 38, 44, 134, 140, 164, 174] [(.bridge ⟨170, 12, 172, 4, 174, [4, 38, 174]⟩)] [no 174]
(.infer (no 50) (.use (.shorter [4, 38, 50, 242, 248, 168, 137, 11]) [
])
(.infer (no 98) (.use (.shorter [4, 38, 98, 242, 248, 168, 137, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 38, 118, 242, 248, 168, 137, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 38, 182, 242, 248, 168, 137, 11]) [
])
(.infer (no 230) (.use (.shorter [4, 38, 230, 242, 248, 168, 137, 11]) [
])
(.localStep [35, 38, 50, 55, 98, 103, 115, 118] [(.bridge ⟨85, 34, 114, 38, 115, [38, 55, 115]⟩)] [no 115]
(.localStep [35, 38, 50, 55, 162, 167, 179, 182] [(.bridge ⟨149, 34, 178, 38, 179, [38, 55, 179]⟩)] [no 179]
(.localStep [50, 55, 115, 118, 179, 182, 242, 247] [(.bridge ⟨197, 54, 178, 55, 242, [55, 247, 242]⟩)] [yes 50, no 50]
(.clash (yes 50)))))))))))))),
([yes 4, yes 37], (.localStep [1, 4, 8, 13, 32, 37, 41, 44] [(.bridge ⟨45, 0, 40, 4, 41, [4, 37, 41]⟩)] [no 41]
(.localStep [1, 4, 32, 37, 128, 133, 161, 164] [(.bridge ⟨165, 0, 160, 4, 161, [4, 37, 161]⟩)] [no 161]
(.localStep [1, 13, 37, 41, 133, 137, 161, 173] [(.bridge ⟨172, 33, 129, 37, 137, [37, 173, 137]⟩)] [no 173]
(.use (.bridge ⟨223, 36, 172, 37, 168, [37, 55, 247, 242, 248, 168]⟩) [
([yes 44], (.clash (yes 44))),
([yes 164], (.clash (yes 164))),
([yes 37, yes 173], (.clash (yes 173))),
([yes 38, yes 174], (.use (.shorter [4, 38, 174, 168, 137, 11]) [
])),
([yes 32, yes 168], (.clash (yes 32))),
([yes 52, yes 188], (.use (.shorter [4, 52, 188, 168, 137, 11]) [
])),
([yes 100, yes 236], (.use (.shorter [4, 100, 236, 168, 137, 11]) [
]))]))))),
([yes 22, yes 55], (.localStep [2, 7, 11, 14, 19, 22, 26, 31] [(.bridge ⟨29, 15, 23, 11, 22, [11, 26, 22]⟩)] [no 26]
(.infer (no 50) (.use (.shorter [4, 22, 50, 242, 248, 168, 137, 11]) [
])
(.infer (no 82) (.use (.shorter [4, 22, 82, 242, 248, 168, 137, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 22, 118, 242, 248, 168, 137, 11]) [
])
(.infer (no 146) (.use (.shorter [4, 22, 146, 242, 248, 168, 137, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 22, 182, 242, 248, 168, 137, 11]) [
])
(.infer (no 214) (.use (.shorter [4, 22, 214, 242, 248, 168, 137, 11]) [
])
(.localStep [19, 22, 50, 55, 82, 87, 115, 118] [(.bridge ⟨101, 18, 114, 22, 115, [22, 55, 115]⟩)] [no 115]
(.localStep [19, 22, 50, 55, 146, 151, 179, 182] [(.bridge ⟨165, 18, 178, 22, 179, [22, 55, 179]⟩)] [no 179]
(.localStep [50, 55, 115, 118, 179, 182, 242, 247] [(.bridge ⟨197, 54, 178, 55, 242, [55, 247, 242]⟩)] [yes 50, no 50]
(.clash (yes 50)))))))))))))])
theorem case132Checked : Packed.check 8 13 (Packed.pack case132Context) case132Proof = true := by decide +kernel
theorem case132Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case132Context := Packed.check_sound H case132Checked



def case135Context : Context := [yes 4, yes 11, yes 21, yes 55, yes 73, yes 224, yes 230, yes 233, yes 234, yes 236, yes 242, yes 244, yes 247, yes 248, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 35, no 47, no 59, no 64, no 69, no 76, no 81, no 93, no 227, no 229, no 239, no 241, no 251, no 253]

def case135Proof : Certificate :=
(.infer (no 32) (.use (.shorter [4, 32, 224, 233, 73, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 230, 224, 233, 73, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 21, 55, 247, 230, 234, 42, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 236, 233, 73, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 244, 224, 233, 73, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 230, 224, 233, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 21, 55, 247, 230, 234, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 244, 224, 233, 73, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 224, 233, 73, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 21, 55, 247, 230, 234, 107, 11]) [
])
(.infer (no 117) (.use (.shorter [4, 21, 117, 244, 224, 233, 73, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 224, 233, 73, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 230, 224, 233, 73, 11]) [
])
(.infer (no 138) (.use (.shorter [4, 21, 55, 247, 230, 234, 138, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 236, 233, 73, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 244, 224, 233, 73, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 224, 233, 73, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 21, 55, 247, 230, 234, 171, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 21, 181, 244, 224, 233, 73, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 224, 233, 73, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 21, 55, 247, 230, 234, 203, 11]) [
])
(.infer (no 213) (.use (.shorter [4, 21, 213, 244, 224, 233, 73, 11]) [
])
(.localStep [4, 7, 21, 22, 37, 38, 52, 55] [(.bridge ⟨51, 6, 54, 4, 55, [4, 21, 55]⟩), (.bridge ⟨51, 36, 39, 4, 55, [4, 21, 55]⟩)] [yes 22, yes 37]
(.localStep [37, 38, 52, 55, 100, 103, 117, 118] [(.bridge ⟨83, 36, 116, 37, 118, [37, 55, 118]⟩)] [no 118]
(.localStep [37, 38, 52, 55, 164, 167, 181, 182] [(.bridge ⟨147, 36, 180, 37, 182, [37, 55, 182]⟩)] [no 182]
(.localStep [4, 7, 37, 38, 69, 70, 100, 103] [(.bridge ⟨99, 6, 102, 4, 103, [4, 37, 103]⟩)] [no 103]
(.localStep [4, 7, 37, 38, 133, 134, 164, 167] [(.bridge ⟨163, 6, 166, 4, 167, [4, 37, 167]⟩)] [no 167]
(.localStep [38, 55, 103, 118, 167, 182, 230, 247] [(.bridge ⟨209, 54, 166, 55, 230, [55, 247, 230]⟩)] [yes 38, no 38]
(.clash (yes 38))))))))))))))))))))))))))))))
theorem case135Checked : Packed.check 8 29 (Packed.pack case135Context) case135Proof = true := by decide +kernel
theorem case135Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case135Context := Packed.check_sound H case135Checked



def case398Context : Context := [yes 4, yes 11, yes 28, yes 124, yes 161, yes 167, yes 171, yes 179, yes 181, yes 227, yes 229, yes 241, yes 247, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 173, no 185, no 191, no 233, no 239, no 251]

def case398Proof : Certificate :=
(.infer (no 21) (.use (.shorter [4, 21, 181, 161, 171, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 161, 171, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 161, 171, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 167, 171, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 181, 161, 171, 11]) [
])
(.infer (no 61) (.use (.shorter [4, 28, 61, 181, 161, 171, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 229, 161, 171, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 229, 161, 171, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 161, 171, 11]) [
])
(.infer (no 133) (.use (.shorter [4, 133, 161, 171, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 167, 171, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 181, 161, 171, 11]) [
])
(.infer (no 157) (.use (.shorter [4, 28, 157, 181, 161, 171, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 161, 171, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 28, 188, 181, 161, 171, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 229, 161, 171, 11]) [
])
(.localStep [37, 47, 55, 61, 167, 173, 181, 191] [(.bridge ⟨154, 45, 189, 47, 181, [47, 167, 181]⟩), (.bridge ⟨154, 45, 189, 47, 181, [47, 55, 181]⟩)] [no 47]
(.localStep [37, 47, 103, 109, 167, 173, 229, 239] [(.bridge ⟨202, 111, 175, 109, 167, [109, 229, 167]⟩), (.bridge ⟨202, 45, 175, 109, 167, [109, 103, 167]⟩)] [no 109]
(.localStep [37, 41, 49, 61, 161, 173, 181, 185] [(.bridge ⟨156, 45, 189, 41, 181, [41, 161, 181]⟩), (.bridge ⟨156, 45, 189, 41, 181, [41, 49, 181]⟩)] [no 41]
(.localStep [52, 61, 117, 124, 181, 188, 244, 253] [(.bridge ⟨201, 116, 180, 124, 181, [124, 253, 181]⟩), (.bridge ⟨201, 60, 180, 124, 181, [124, 117, 181]⟩), (.bridge ⟨201, 60, 53, 124, 181, [124, 244, 181]⟩)] [yes 117, yes 244]
(.localStep [44, 52, 100, 124, 164, 188, 236, 244] [(.bridge ⟨216, 36, 228, 44, 244, [44, 124, 244]⟩), (.bridge ⟨216, 36, 180, 44, 244, [44, 124, 244]⟩)] [no 44]
(.localStep [28, 52, 84, 124, 148, 188, 220, 244] [(.bridge ⟨232, 20, 212, 28, 244, [28, 124, 244]⟩), (.bridge ⟨232, 156, 180, 28, 244, [28, 84, 244]⟩), (.bridge ⟨232, 20, 180, 28, 244, [28, 124, 244]⟩)] [yes 84, yes 220]
(.localStep [4, 52, 84, 100, 148, 164, 196, 244] [(.bridge ⟨240, 36, 228, 4, 244, [4, 84, 244]⟩)] [yes 4, no 4]
(.clash (yes 4)))))))))))))))))))))))))
theorem case398Checked : Packed.check 7 24 (Packed.pack case398Context) case398Proof = true := by decide +kernel
theorem case398Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case398Context := Packed.check_sound H case398Checked



def case171Context : Context := [yes 4, yes 11, yes 21, yes 112, yes 115, yes 117, yes 121, yes 122, yes 143, yes 206, yes 241, yes 242, yes 248, yes 251, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 70, no 76, no 118, no 124, no 127, no 133, no 134, no 140, no 151, no 157, no 196, no 244, no 247, no 253]

def case171Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 26) (.use (.shorter [4, 21, 117, 112, 122, 26, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 21, 117, 115, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 21, 117, 121, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 21, 117, 112, 122, 42, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 21, 117, 115, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 21, 117, 115, 67, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 21, 117, 121, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 21, 117, 112, 122, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 21, 117, 115, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 112, 122, 254, 206, 143, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 21, 117, 115, 107, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 21, 117, 115, 251, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 21, 117, 115, 251, 171, 11]) [
])
(.infer (no 191) (.use (.shorter [4, 21, 117, 115, 251, 191, 143, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 21, 117, 115, 251, 203, 11]) [
])
(.infer (no 223) (.use (.shorter [4, 21, 117, 115, 251, 223, 143, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 21, 117, 115, 251, 239, 143, 11]) [
])
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 0, 48, 4, 49, [4, 21, 49]⟩)] [no 49]
(.localStep [1, 4, 16, 21, 64, 69, 81, 84] [(.bridge ⟨85, 0, 80, 4, 81, [4, 21, 81]⟩)] [no 81]
(.localStep [16, 21, 49, 52, 81, 84, 112, 117] [(.bridge ⟨101, 20, 80, 21, 112, [21, 117, 112]⟩)] [yes 16, no 16]
(.clash (yes 16)))))))))))))))))))))))))))
theorem case171Checked : Packed.check 8 26 (Packed.pack case171Context) case171Proof = true := by decide +kernel
theorem case171Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case171Context := Packed.check_sound H case171Checked



def case563Context : Context := [yes 4, yes 11, yes 21, yes 52, yes 84, yes 117, yes 148, yes 171, yes 181, yes 213, yes 229, yes 233, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 37, no 69, no 100, no 133, no 164, no 196]

def case563Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 21, 19, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 21, 25, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 21, 31, 11]) [
])
(.infer (no 161) (.use (.shorter [4, 21, 181, 161, 171, 11]) [
])
(.infer (no 167) (.use (.shorter [4, 21, 181, 167, 171, 11]) [
])
(.infer (no 173) (.use (.shorter [4, 21, 181, 173, 171, 11]) [
])
(.infer (no 179) (.use (.shorter [4, 21, 181, 179, 171, 11]) [
])
(.infer (no 185) (.use (.shorter [4, 21, 181, 185, 171, 11]) [
])
(.infer (no 191) (.use (.shorter [4, 21, 181, 191, 171, 11]) [
])
(.localStep [161, 167, 171, 173, 227, 229, 233, 239] [(.bridge ⟨78, 175, 231, 171, 229, [171, 233, 229]⟩), (.bridge ⟨78, 175, 165, 171, 229, [171, 227, 229]⟩), (.bridge ⟨78, 163, 165, 171, 229, [171, 233, 229]⟩)] [yes 227, yes 239]
(.localStep [161, 167, 179, 181, 227, 229, 241, 247] [(.bridge ⟨86, 183, 243, 181, 227, [181, 229, 227]⟩), (.bridge ⟨86, 183, 163, 181, 227, [181, 229, 227]⟩), (.bridge ⟨86, 177, 163, 181, 227, [181, 229, 227]⟩)] [yes 241, yes 247]
(.localStep [161, 171, 179, 185, 227, 233, 241, 251] [(.bridge ⟨90, 187, 177, 171, 241, [171, 227, 241]⟩)] [yes 251]
(.localStep [161, 173, 181, 185, 229, 233, 241, 253] [(.bridge ⟨92, 189, 169, 181, 233, [181, 229, 233]⟩)] [yes 253]
(.use (.bridge ⟨254, 9, 17, 11, 21, [11, 171, 227, 229, 117, 21]⟩) [
([yes 1], (.clash (yes 1))),
([yes 25], (.clash (yes 25))),
([yes 11, yes 19], (.clash (yes 19))),
([yes 13, yes 21], (.clash (yes 13))),
([yes 41, yes 49], (.use (.shorter [4, 21, 49, 41, 11]) [
])),
([yes 73, yes 81], (.use (.shorter [4, 21, 81, 73, 11]) [
])),
([yes 137, yes 145], (.use (.shorter [4, 21, 145, 137, 11]) [
]))]))))))))))))))
theorem case563Checked : Packed.check 6 15 (Packed.pack case563Context) case563Proof = true := by decide +kernel
theorem case563Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case563Context := Packed.check_sound H case563Checked



def case781Context : Context := [yes 4, yes 11, yes 37, yes 52, yes 91, yes 100, yes 117, yes 164, yes 181, yes 213, yes 223, yes 229, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 21, no 69, no 84, no 133, no 148, no 196]

def case781Proof : Certificate :=
(.infer (no 35) (.use (.shorter [4, 37, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 37, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 37, 47, 11]) [
])
(.infer (no 81) (.use (.shorter [4, 37, 117, 81, 91, 11]) [
])
(.infer (no 87) (.use (.shorter [4, 37, 117, 87, 91, 11]) [
])
(.infer (no 93) (.use (.shorter [4, 37, 117, 93, 91, 11]) [
])
(.infer (no 115) (.use (.shorter [4, 37, 117, 115, 91, 11]) [
])
(.infer (no 121) (.use (.shorter [4, 37, 117, 121, 91, 11]) [
])
(.infer (no 127) (.use (.shorter [4, 37, 117, 127, 91, 11]) [
])
(.localStep [81, 87, 91, 93, 211, 213, 217, 223] [(.bridge ⟨142, 89, 209, 91, 213, [91, 223, 213]⟩), (.bridge ⟨142, 89, 85, 91, 213, [91, 211, 213]⟩), (.bridge ⟨142, 83, 85, 91, 213, [91, 217, 213]⟩)] [yes 211, yes 217]
(.localStep [81, 87, 115, 117, 211, 213, 241, 247] [(.bridge ⟨166, 119, 243, 117, 211, [117, 213, 211]⟩), (.bridge ⟨166, 119, 83, 117, 211, [117, 213, 211]⟩), (.bridge ⟨166, 113, 83, 117, 211, [117, 213, 211]⟩)] [yes 241, yes 247]
(.localStep [81, 91, 115, 121, 211, 217, 241, 251] [(.bridge ⟨170, 123, 113, 91, 241, [91, 211, 241]⟩)] [yes 251]
(.localStep [81, 93, 117, 121, 213, 217, 241, 253] [(.bridge ⟨172, 125, 89, 117, 217, [117, 213, 217]⟩)] [yes 253]
(.use (.bridge ⟨254, 9, 33, 11, 37, [11, 91, 211, 213, 117, 37]⟩) [
([yes 1], (.clash (yes 1))),
([yes 41], (.clash (yes 41))),
([yes 11, yes 35], (.clash (yes 35))),
([yes 13, yes 37], (.clash (yes 13))),
([yes 25, yes 49], (.use (.shorter [4, 37, 49, 25, 11]) [
])),
([yes 73, yes 97], (.use (.shorter [4, 37, 97, 73, 11]) [
])),
([yes 137, yes 161], (.use (.shorter [4, 37, 161, 137, 11]) [
]))]))))))))))))))
theorem case781Checked : Packed.check 6 15 (Packed.pack case781Context) case781Proof = true := by decide +kernel
theorem case781Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case781Context := Packed.check_sound H case781Checked




end OddCert

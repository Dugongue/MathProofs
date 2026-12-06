import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case584Context : Context := [yes 4, yes 11, yes 49, yes 52, yes 55, yes 74, yes 115, yes 117, yes 179, yes 181, yes 218, yes 241, yes 242, yes 247, no 1, no 2, no 7, no 8, no 13, no 14, no 50, no 64, no 70, no 76, no 112, no 118, no 176, no 182, no 244]

def case584Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 52, 49, 19, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 49, 25, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 55, 31, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 49, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 49, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 55, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 49, 59, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 52, 49, 115, 67, 11]) [
])
(.infer (no 82) (.use (.shorter [4, 52, 49, 115, 82, 74, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 49, 115, 91, 11]) [
])
(.infer (no 98) (.use (.shorter [4, 52, 49, 115, 98, 74, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 49, 115, 107, 11]) [
])
(.infer (no 122) (.use (.shorter [4, 52, 49, 115, 122, 74, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 52, 49, 179, 131, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 49, 179, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 49, 179, 171, 11]) [
])
(.localStep [16, 19, 49, 50, 81, 82, 112, 115] [(.bridge ⟨99, 18, 114, 16, 115, [16, 49, 115]⟩)] [no 16]
(.localStep [16, 19, 49, 50, 145, 146, 176, 179] [(.bridge ⟨163, 48, 144, 49, 146, [49, 179, 146]⟩), (.bridge ⟨163, 48, 18, 49, 146, [49, 145, 146]⟩)] [no 146]
(.localStep [19, 22, 50, 55, 82, 87, 115, 118] [(.bridge ⟨101, 18, 114, 22, 115, [22, 55, 115]⟩)] [no 22]
(.localStep [32, 35, 49, 50, 97, 98, 112, 115] [(.bridge ⟨83, 34, 114, 32, 115, [32, 49, 115]⟩)] [no 32]
(.localStep [32, 35, 49, 50, 161, 162, 176, 179] [(.bridge ⟨147, 48, 160, 49, 162, [49, 179, 162]⟩), (.bridge ⟨147, 48, 34, 49, 162, [49, 161, 162]⟩)] [no 162]
(.localStep [35, 38, 50, 55, 98, 103, 115, 118] [(.bridge ⟨85, 34, 114, 38, 115, [38, 55, 115]⟩)] [no 38]
(.localStep [49, 50, 56, 59, 112, 115, 121, 122] [(.bridge ⟨75, 58, 114, 56, 115, [56, 49, 115]⟩)] [no 56]
(.localStep [49, 50, 56, 59, 176, 179, 185, 186] [(.bridge ⟨139, 48, 184, 49, 186, [49, 179, 186]⟩), (.bridge ⟨139, 48, 58, 49, 186, [49, 179, 186]⟩)] [no 186]
(.localStep [50, 55, 59, 62, 115, 118, 122, 127] [(.bridge ⟨77, 58, 114, 62, 115, [62, 55, 115]⟩)] [no 62]
(.localStep [82, 91, 115, 122, 211, 218, 242, 251] [(.bridge ⟨169, 123, 219, 115, 218, [115, 242, 218]⟩), (.bridge ⟨169, 123, 90, 115, 218, [115, 211, 218]⟩), (.bridge ⟨169, 83, 90, 115, 218, [115, 242, 218]⟩)] [yes 211, yes 251]
(.localStep [74, 82, 98, 122, 194, 218, 234, 242] [(.bridge ⟨184, 66, 226, 74, 242, [74, 218, 242]⟩), (.bridge ⟨184, 106, 114, 74, 242, [74, 194, 242]⟩), (.bridge ⟨184, 66, 114, 74, 242, [74, 218, 242]⟩)] [yes 194, yes 234]
(.localStep [26, 50, 82, 122, 146, 186, 218, 242] [(.bridge ⟨232, 18, 178, 26, 242, [26, 218, 242]⟩)] [no 26]
(.localStep [74, 91, 107, 122, 203, 218, 234, 251] [(.bridge ⟨177, 75, 123, 74, 251, [74, 218, 251]⟩)] [yes 203]
(.localStep [11, 26, 74, 91, 138, 155, 203, 218] [(.bridge ⟨209, 27, 154, 11, 218, [11, 74, 218]⟩)] [yes 138]
(.localStep [98, 107, 115, 122, 227, 234, 242, 251] [(.bridge ⟨153, 99, 106, 115, 234, [115, 242, 234]⟩)] [yes 227]
(.localStep [42, 50, 98, 122, 162, 186, 234, 242] [(.bridge ⟨216, 34, 178, 42, 242, [42, 234, 242]⟩)] [no 42]
(.localStep [1, 2, 8, 11, 128, 131, 137, 138] [(.bridge ⟨139, 9, 129, 11, 128, [11, 138, 128]⟩), (.bridge ⟨139, 3, 0, 11, 128, [11, 137, 128]⟩)] [no 128]
(.localStep [2, 7, 11, 14, 131, 134, 138, 143] [(.bridge ⟨141, 15, 135, 11, 134, [11, 138, 134]⟩), (.bridge ⟨141, 3, 6, 11, 134, [11, 138, 134]⟩)] [no 134]
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 33, 4, 49, [4, 52, 49]⟩), (.bridge ⟨53, 0, 33, 4, 49, [4, 21, 49]⟩), (.bridge ⟨53, 0, 17, 4, 49, [4, 37, 49]⟩)] [yes 21, yes 37]
(.localStep [11, 19, 67, 91, 131, 155, 203, 211] [(.bridge ⟨216, 3, 147, 11, 211, [11, 203, 211]⟩)] [yes 11, no 11]
(.clash (yes 11))))))))))))))))))))))))))))))))))))))
theorem case584Checked : Packed.check 7 37 (Packed.pack case584Context) case584Proof = true := by decide +kernel
theorem case584Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case584Context := Packed.check_sound H case584Checked



def case892Context : Context := [yes 4, yes 11, yes 19, yes 35, yes 52, yes 67, yes 115, yes 131, yes 179, yes 211, yes 217, yes 218, yes 220, yes 223, yes 227, yes 244, yes 248, yes 251, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 16, no 32, no 59, no 64, no 69, no 70, no 91, no 107, no 128, no 155, no 171, no 203, no 208, no 213, no 214, no 241, no 242, no 247]

def case892Proof : Certificate :=
(.localStep [1, 2, 4, 7, 16, 19, 21, 22] [(.bridge ⟨23, 6, 18, 4, 19, [4, 21, 19]⟩), (.bridge ⟨23, 5, 17, 4, 19, [4, 22, 19]⟩), (.bridge ⟨23, 0, 3, 4, 19, [4, 21, 19]⟩)] [no 21, no 22]
(.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 6, 34, 4, 35, [4, 37, 35]⟩), (.bridge ⟨39, 5, 33, 4, 35, [4, 38, 35]⟩), (.bridge ⟨39, 0, 3, 4, 35, [4, 37, 35]⟩)] [no 37, no 38]
(.localStep [1, 2, 4, 7, 128, 131, 133, 134] [(.bridge ⟨135, 6, 130, 4, 131, [4, 133, 131]⟩), (.bridge ⟨135, 5, 129, 4, 131, [4, 134, 131]⟩), (.bridge ⟨135, 0, 3, 4, 131, [4, 133, 131]⟩)] [no 133, no 134]
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 33, 4, 49, [4, 52, 49]⟩)] [no 49]
(.localStep [2, 4, 16, 22, 32, 38, 50, 52] [(.bridge ⟨54, 6, 34, 4, 50, [4, 52, 50]⟩)] [no 50]
(.localStep [4, 7, 21, 22, 37, 38, 52, 55] [(.bridge ⟨51, 5, 39, 4, 55, [4, 52, 55]⟩)] [no 55]
(.infer (no 25) (.use (.shorter [4, 52, 244, 220, 217, 25, 11]) [
])
(.infer (no 26) (.use (.shorter [4, 52, 244, 220, 218, 26, 11]) [
])
(.infer (no 28) (.use (.shorter [4, 28, 220, 217, 211, 19, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 244, 220, 223, 31, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 52, 244, 220, 217, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 52, 244, 220, 218, 74, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 220, 217, 211, 19, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 52, 244, 220, 223, 79, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 220, 217, 211, 19, 11]) [
])
(.infer (no 112) (.use (.shorter [4, 52, 112, 115, 19, 11]) [
])
(.infer (no 117) (.use (.shorter [4, 52, 117, 115, 19, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 52, 118, 115, 19, 11]) [
])
(.infer (no 137) (.use (.shorter [4, 52, 244, 220, 217, 137, 11]) [
])
(.infer (no 138) (.use (.shorter [4, 52, 244, 220, 218, 138, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 220, 217, 211, 19, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 52, 244, 220, 223, 143, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 220, 217, 211, 19, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 52, 176, 179, 19, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 52, 181, 179, 19, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 52, 182, 179, 19, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 220, 217, 211, 19, 11]) [
])
(.infer (no 224) (.use (.shorter [4, 52, 244, 224, 227, 35, 11]) [
])
(.infer (no 229) (.use (.shorter [4, 52, 244, 229, 227, 35, 11]) [
])
(.infer (no 230) (.use (.shorter [4, 52, 244, 230, 227, 35, 11]) [
])
(.localStep [1, 11, 19, 25, 35, 41, 49, 59] [(.bridge ⟨58, 17, 57, 19, 41, [19, 11, 41]⟩)] [no 41]
(.localStep [1, 11, 19, 25, 67, 73, 81, 91] [(.bridge ⟨90, 9, 89, 11, 81, [11, 19, 81]⟩)] [no 81]
(.localStep [1, 11, 19, 25, 131, 137, 145, 155] [(.bridge ⟨154, 9, 153, 11, 145, [11, 19, 145]⟩)] [no 145]
(.localStep [19, 25, 49, 59, 81, 91, 115, 121] [(.bridge ⟨106, 17, 89, 19, 121, [19, 115, 121]⟩)] [no 121]
(.localStep [19, 25, 49, 59, 145, 155, 179, 185] [(.bridge ⟨170, 17, 153, 19, 185, [19, 179, 185]⟩)] [no 185]
(.localStep [19, 25, 81, 91, 145, 155, 211, 217] [(.bridge ⟨202, 17, 153, 19, 217, [19, 211, 217]⟩)] [yes 19, no 19]
(.clash (yes 19))))))))))))))))))))))))))))))))))))))
theorem case892Checked : Packed.check 7 37 (Packed.pack case892Context) case892Proof = true := by decide +kernel
theorem case892Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case892Context := Packed.check_sound H case892Checked



def case75Context : Context := [yes 4, yes 11, yes 16, yes 32, yes 64, yes 112, yes 117, yes 118, yes 124, yes 127, yes 128, yes 176, yes 203, yes 208, yes 224, yes 244, yes 247, yes 251, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 26, no 35, no 52, no 67, no 84, no 100, no 115, no 121, no 122, no 131, no 148, no 164, no 196, no 241, no 242, no 248]

def case75Proof : Certificate :=
(.localStep [1, 2, 8, 11, 32, 35, 41, 42] [(.bridge ⟨43, 10, 34, 11, 32, [11, 41, 32]⟩), (.bridge ⟨43, 9, 33, 11, 32, [11, 42, 32]⟩), (.bridge ⟨43, 3, 0, 11, 32, [11, 41, 32]⟩)] [no 41, no 42]
(.localStep [1, 2, 8, 11, 64, 67, 73, 74] [(.bridge ⟨75, 10, 66, 11, 64, [11, 73, 64]⟩), (.bridge ⟨75, 9, 65, 11, 64, [11, 74, 64]⟩), (.bridge ⟨75, 3, 0, 11, 64, [11, 73, 64]⟩)] [no 73, no 74]
(.localStep [1, 2, 8, 11, 128, 131, 137, 138] [(.bridge ⟨139, 10, 130, 11, 128, [11, 137, 128]⟩), (.bridge ⟨139, 9, 129, 11, 128, [11, 138, 128]⟩), (.bridge ⟨139, 3, 0, 11, 128, [11, 137, 128]⟩)] [no 137, no 138]
(.localStep [1, 11, 67, 73, 131, 137, 193, 203] [(.bridge ⟨202, 9, 129, 11, 193, [11, 203, 193]⟩)] [no 193]
(.localStep [2, 11, 67, 74, 131, 138, 194, 203] [(.bridge ⟨201, 10, 130, 11, 194, [11, 203, 194]⟩)] [no 194]
(.localStep [8, 11, 73, 74, 137, 138, 200, 203] [(.bridge ⟨195, 10, 136, 11, 200, [11, 203, 200]⟩)] [no 200]
(.infer (no 21) (.use (.shorter [4, 21, 117, 127, 251, 203, 11]) [
])
(.infer (no 22) (.use (.shorter [4, 22, 118, 127, 251, 203, 11]) [
])
(.infer (no 28) (.use (.shorter [4, 28, 124, 127, 251, 203, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 16, 112, 117, 127, 31, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 117, 127, 251, 203, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 118, 127, 251, 203, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 124, 127, 251, 203, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 16, 112, 117, 127, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 16, 112, 117, 127, 59, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 117, 127, 251, 203, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 118, 127, 251, 203, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 124, 127, 251, 203, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 16, 112, 117, 127, 79, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 16, 112, 117, 127, 91, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 16, 112, 117, 127, 107, 11]) [
])
(.infer (no 179) (.use (.shorter [4, 16, 176, 179, 251, 203, 11]) [
])
(.infer (no 185) (.use (.shorter [4, 16, 176, 185, 251, 203, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 16, 176, 186, 251, 203, 11]) [
])
(.infer (no 211) (.use (.shorter [4, 16, 208, 211, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 16, 208, 217, 203, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 16, 208, 218, 203, 11]) [
])
(.infer (no 227) (.use (.shorter [4, 32, 224, 227, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 32, 224, 233, 203, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 32, 224, 234, 203, 11]) [
])
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 53, 4, 49, [4, 16, 49]⟩)] [no 49]
(.localStep [1, 4, 16, 21, 64, 69, 81, 84] [(.bridge ⟨85, 5, 85, 4, 81, [4, 16, 81]⟩)] [no 81]
(.localStep [16, 21, 49, 52, 81, 84, 112, 117] [(.bridge ⟨101, 17, 85, 16, 117, [16, 112, 117]⟩)] [yes 16, no 16]
(.clash (yes 16)))))))))))))))))))))))))))))))))))
theorem case75Checked : Packed.check 7 34 (Packed.pack case75Context) case75Proof = true := by decide +kernel
theorem case75Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case75Context := Packed.check_sound H case75Checked



def case152Context : Context := [yes 4, yes 11, yes 21, yes 61, yes 131, yes 162, yes 242, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 32, no 38, no 41, no 47, no 59, no 128, no 133, no 134, no 145, no 151, no 164]

def case152Proof : Certificate :=
(.use (.bridge ⟨57, 12, 45, 4, 61, [4, 21, 61]⟩) [
([yes 13], (.clash (yes 13))),
([yes 44], (.localStep [2, 4, 8, 14, 32, 38, 42, 44] [(.bridge ⟨46, 6, 34, 4, 42, [4, 44, 42]⟩)] [no 42]
(.localStep [4, 14, 38, 44, 134, 140, 164, 174] [(.bridge ⟨170, 6, 166, 4, 174, [4, 44, 174]⟩)] [no 174]
(.localStep [4, 8, 32, 44, 128, 140, 164, 168] [(.bridge ⟨172, 0, 160, 4, 168, [4, 44, 168]⟩)] [no 168]
(.infer (no 62) (.use (.shorter [4, 44, 62, 254, 242, 162, 131, 11]) [
])
(.infer (no 110) (.use (.shorter [4, 44, 110, 254, 242, 162, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 44, 124, 254, 242, 162, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 44, 188, 254, 242, 162, 131, 11]) [
])
(.infer (no 236) (.use (.shorter [4, 44, 236, 254, 242, 162, 131, 11]) [
])
(.localStep [44, 47, 61, 62, 109, 110, 124, 127] [(.bridge ⟨83, 46, 126, 44, 127, [44, 61, 127]⟩)] [no 127]
(.localStep [44, 47, 61, 62, 173, 174, 188, 191] [(.bridge ⟨147, 46, 190, 44, 191, [44, 61, 191]⟩)] [no 191]
(.localStep [61, 62, 124, 127, 188, 191, 253, 254] [(.bridge ⟨195, 60, 190, 61, 254, [61, 253, 254]⟩)] [yes 61, no 61]
(.clash (yes 61)))))))))))))),
([yes 4, yes 37], (.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 6, 34, 4, 35, [4, 37, 35]⟩)] [no 35]
(.localStep [1, 4, 32, 37, 128, 133, 161, 164] [(.bridge ⟨165, 0, 160, 4, 161, [4, 37, 161]⟩)] [no 161]
(.localStep [1, 7, 35, 37, 131, 133, 161, 167] [(.bridge ⟨166, 33, 129, 37, 131, [37, 167, 131]⟩)] [no 167]
(.use (.bridge ⟨223, 36, 160, 37, 162, [37, 61, 253, 254, 242, 162]⟩) [
([yes 32], (.clash (yes 32))),
([yes 164], (.clash (yes 164))),
([yes 37, yes 161], (.clash (yes 161))),
([yes 38, yes 162], (.clash (yes 38))),
([yes 44, yes 168], (.use (.shorter [4, 44, 168, 162, 131, 11]) [
])),
([yes 52, yes 176], (.use (.shorter [4, 52, 176, 162, 131, 11]) [
])),
([yes 100, yes 224], (.use (.shorter [4, 100, 224, 162, 131, 11]) [
]))]))))),
([yes 28, yes 61], (.localStep [8, 11, 13, 14, 25, 26, 28, 31] [(.bridge ⟨23, 9, 29, 11, 28, [11, 26, 28]⟩)] [no 26]
(.infer (no 62) (.use (.shorter [4, 28, 62, 254, 242, 162, 131, 11]) [
])
(.infer (no 94) (.use (.shorter [4, 28, 94, 254, 242, 162, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 28, 124, 254, 242, 162, 131, 11]) [
])
(.infer (no 158) (.use (.shorter [4, 28, 158, 254, 242, 162, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 28, 188, 254, 242, 162, 131, 11]) [
])
(.infer (no 220) (.use (.shorter [4, 28, 220, 254, 242, 162, 131, 11]) [
])
(.localStep [28, 31, 61, 62, 93, 94, 124, 127] [(.bridge ⟨99, 30, 126, 28, 127, [28, 61, 127]⟩)] [no 127]
(.localStep [28, 31, 61, 62, 157, 158, 188, 191] [(.bridge ⟨163, 30, 190, 28, 191, [28, 61, 191]⟩)] [no 191]
(.localStep [61, 62, 124, 127, 188, 191, 253, 254] [(.bridge ⟨195, 60, 190, 61, 254, [61, 253, 254]⟩)] [yes 61, no 61]
(.clash (yes 61)))))))))))))])
theorem case152Checked : Packed.check 8 13 (Packed.pack case152Context) case152Proof = true := by decide +kernel
theorem case152Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case152Context := Packed.check_sound H case152Checked



def case150Context : Context := [yes 4, yes 11, yes 21, yes 61, yes 131, yes 224, yes 227, yes 230, yes 234, yes 236, yes 242, yes 244, yes 248, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 41, no 47, no 59, no 128, no 133, no 134, no 145, no 151, no 229, no 233, no 239, no 241, no 247, no 251]

def case150Proof : Certificate :=
(.infer (no 32) (.use (.shorter [4, 32, 224, 227, 131, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 230, 227, 131, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 21, 61, 253, 236, 234, 42, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 236, 224, 227, 131, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 244, 224, 227, 131, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 224, 227, 131, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 230, 227, 131, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 21, 61, 253, 236, 234, 74, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 236, 224, 227, 131, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 244, 224, 227, 131, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 224, 227, 131, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 21, 61, 253, 236, 234, 107, 11]) [
])
(.infer (no 117) (.use (.shorter [4, 21, 117, 244, 224, 227, 131, 11]) [
])
(.infer (no 138) (.use (.shorter [4, 21, 61, 253, 236, 234, 138, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 236, 224, 227, 131, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 244, 224, 227, 131, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 224, 227, 131, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 21, 61, 253, 236, 234, 171, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 21, 181, 244, 224, 227, 131, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 224, 227, 131, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 21, 61, 253, 236, 234, 203, 11]) [
])
(.infer (no 213) (.use (.shorter [4, 21, 213, 244, 224, 227, 131, 11]) [
])
(.localStep [2, 11, 35, 42, 131, 138, 162, 171] [(.bridge ⟨169, 10, 170, 11, 162, [11, 131, 162]⟩), (.bridge ⟨169, 10, 170, 11, 162, [11, 35, 162]⟩)] [no 162]
(.localStep [35, 42, 98, 107, 162, 171, 227, 234] [(.bridge ⟨201, 34, 170, 35, 234, [35, 227, 234]⟩), (.bridge ⟨201, 43, 170, 35, 234, [35, 98, 234]⟩)] [no 35]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 12, 60, 4, 61, [4, 21, 61]⟩), (.bridge ⟨57, 36, 45, 4, 61, [4, 21, 61]⟩)] [yes 28, yes 37]
(.localStep [37, 44, 52, 61, 100, 109, 117, 124] [(.bridge ⟨89, 36, 116, 37, 124, [37, 61, 124]⟩)] [no 124]
(.localStep [37, 44, 52, 61, 164, 173, 181, 188] [(.bridge ⟨153, 36, 180, 37, 188, [37, 61, 188]⟩)] [no 188]
(.localStep [4, 13, 37, 44, 69, 76, 100, 109] [(.bridge ⟨105, 12, 108, 4, 109, [4, 37, 109]⟩)] [no 109]
(.localStep [4, 13, 37, 44, 133, 140, 164, 173] [(.bridge ⟨169, 12, 172, 4, 173, [4, 37, 173]⟩)] [no 173]
(.localStep [44, 61, 109, 124, 173, 188, 236, 253] [(.bridge ⟨209, 60, 172, 61, 236, [61, 253, 236]⟩)] [yes 44, no 44]
(.clash (yes 44))))))))))))))))))))))))))))))))
theorem case150Checked : Packed.check 8 31 (Packed.pack case150Context) case150Proof = true := by decide +kernel
theorem case150Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case150Context := Packed.check_sound H case150Checked



def case383Context : Context := [yes 4, yes 11, yes 28, yes 112, yes 115, yes 121, yes 122, yes 124, yes 143, yes 167, yes 241, yes 242, yes 247, yes 248, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 37, no 38, no 117, no 118, no 127, no 133, no 134, no 140, no 157, no 158, no 164, no 244, no 253, no 254]

def case383Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 19) (.use (.shorter [4, 28, 124, 112, 115, 19, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 28, 124, 112, 115, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 28, 124, 121, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 28, 124, 122, 42, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 28, 124, 121, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 28, 124, 112, 115, 67, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 28, 124, 121, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 28, 124, 122, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 28, 124, 121, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 112, 115, 247, 167, 143, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 28, 124, 121, 107, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 28, 124, 121, 251, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 28, 124, 121, 251, 171, 11]) [
])
(.infer (no 191) (.use (.shorter [4, 28, 124, 121, 251, 191, 143, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 28, 124, 121, 251, 203, 11]) [
])
(.infer (no 223) (.use (.shorter [4, 28, 124, 121, 251, 223, 143, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 28, 124, 121, 251, 239, 143, 11]) [
])
(.localStep [4, 8, 16, 28, 32, 44, 52, 56] [(.bridge ⟨60, 0, 48, 4, 56, [4, 28, 56]⟩)] [no 56]
(.localStep [4, 8, 16, 28, 64, 76, 84, 88] [(.bridge ⟨92, 0, 80, 4, 88, [4, 28, 88]⟩)] [no 88]
(.localStep [16, 28, 52, 56, 84, 88, 112, 124] [(.bridge ⟨108, 24, 80, 28, 112, [28, 124, 112]⟩)] [yes 16, no 16]
(.clash (yes 16)))))))))))))))))))))))))))
theorem case383Checked : Packed.check 8 26 (Packed.pack case383Context) case383Proof = true := by decide +kernel
theorem case383Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case383Context := Packed.check_sound H case383Checked



def case463Context : Context := [yes 4, yes 11, yes 52, yes 112, yes 115, yes 117, yes 118, yes 155, yes 179, yes 241, yes 242, yes 244, yes 247, no 1, no 2, no 7, no 8, no 13, no 14, no 49, no 50, no 55, no 176, no 181, no 182]

def case463Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 52, 112, 115, 19, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 112, 115, 35, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 112, 115, 59, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 52, 112, 115, 67, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 112, 115, 91, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 112, 115, 107, 11]) [
])
(.localStep [11, 19, 35, 59, 131, 155, 171, 179] [(.bridge ⟨184, 3, 163, 11, 179, [11, 155, 179]⟩), (.bridge ⟨184, 43, 51, 11, 179, [11, 131, 179]⟩), (.bridge ⟨184, 3, 51, 11, 179, [11, 155, 179]⟩)] [yes 131, yes 171]
(.localStep [19, 59, 91, 115, 155, 179, 211, 251] [(.bridge ⟨232, 123, 219, 115, 155, [115, 179, 155]⟩), (.bridge ⟨232, 123, 27, 115, 155, [115, 179, 155]⟩), (.bridge ⟨232, 83, 27, 115, 155, [115, 179, 155]⟩)] [yes 211, yes 251]
(.localStep [19, 35, 67, 115, 131, 179, 211, 227] [(.bridge ⟨240, 99, 3, 115, 131, [115, 179, 131]⟩)] [yes 227]
(.localStep [11, 35, 67, 107, 131, 171, 203, 227] [(.bridge ⟨232, 75, 99, 11, 227, [11, 131, 227]⟩)] [yes 203]
(.infer (no 128) (.use (.full [yes 128, yes 131]) [
])
(.localStep [1, 2, 4, 7, 128, 131, 133, 134] [(.bridge ⟨135, 6, 130, 4, 131, [4, 133, 131]⟩), (.bridge ⟨135, 5, 129, 4, 131, [4, 134, 131]⟩), (.bridge ⟨135, 0, 3, 4, 131, [4, 133, 131]⟩)] [no 133, no 134]
(.use (.bridge ⟨247, 5, 129, 4, 131, [4, 52, 112, 115, 179, 131]⟩) [
([yes 1], (.clash (yes 1))),
([yes 133], (.clash (yes 133))),
([yes 4, yes 128], (.clash (yes 128))),
([yes 7, yes 131], (.clash (yes 7))),
([yes 21, yes 145], (.use (.shorter [4, 21, 145, 131, 11]) [
])),
([yes 37, yes 161], (.use (.shorter [4, 37, 161, 131, 11]) [
])),
([yes 69, yes 193], (.use (.shorter [4, 69, 193, 131, 11]) [
]))])))))))))))))
theorem case463Checked : Packed.check 6 14 (Packed.pack case463Context) case463Proof = true := by decide +kernel
theorem case463Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case463Context := Packed.check_sound H case463Checked



def case699Context : Context := [yes 4, yes 11, yes 44, yes 52, yes 100, yes 124, yes 164, yes 188, yes 203, yes 217, yes 220, yes 236, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 28, no 76, no 84, no 140, no 148, no 196]

def case699Proof : Certificate :=
(.infer (no 41) (.use (.shorter [4, 44, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 44, 42, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 44, 47, 11]) [
])
(.infer (no 200) (.use (.shorter [4, 44, 236, 200, 203, 11]) [
])
(.infer (no 205) (.use (.shorter [4, 44, 236, 205, 203, 11]) [
])
(.infer (no 206) (.use (.shorter [4, 44, 236, 206, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 44, 236, 233, 203, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 44, 236, 234, 203, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 44, 236, 239, 203, 11]) [
])
(.localStep [200, 203, 205, 206, 217, 218, 220, 223] [(.bridge ⟨23, 202, 222, 203, 220, [203, 217, 220]⟩), (.bridge ⟨23, 207, 204, 203, 220, [203, 217, 220]⟩), (.bridge ⟨23, 202, 204, 203, 220, [203, 217, 220]⟩)] [yes 218, yes 223]
(.localStep [200, 205, 217, 220, 233, 236, 248, 253] [(.bridge ⟨53, 201, 237, 217, 236, [217, 220, 236]⟩), (.bridge ⟨53, 201, 232, 217, 236, [217, 220, 236]⟩)] [yes 248, yes 253]
(.localStep [200, 206, 218, 220, 234, 236, 248, 254] [(.bridge ⟨54, 202, 238, 218, 236, [218, 220, 236]⟩)] [yes 254]
(.localStep [203, 205, 217, 223, 233, 239, 251, 253] [(.bridge ⟨54, 235, 237, 203, 253, [203, 217, 253]⟩)] [yes 251]
(.use (.bridge ⟨247, 10, 46, 11, 44, [11, 203, 217, 220, 124, 44]⟩) [
([yes 14], (.clash (yes 14))),
([yes 42], (.clash (yes 42))),
([yes 11, yes 47], (.clash (yes 47))),
([yes 8, yes 44], (.clash (yes 8))),
([yes 26, yes 62], (.use (.shorter [4, 44, 62, 26, 11]) [
])),
([yes 74, yes 110], (.use (.shorter [4, 44, 110, 74, 11]) [
])),
([yes 138, yes 174], (.use (.shorter [4, 44, 174, 138, 11]) [
]))]))))))))))))))
theorem case699Checked : Packed.check 6 15 (Packed.pack case699Context) case699Proof = true := by decide +kernel
theorem case699Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case699Context := Packed.check_sound H case699Checked




end OddCert

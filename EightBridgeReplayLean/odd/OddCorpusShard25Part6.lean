import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case367Context : Context := [yes 4, yes 11, yes 28, yes 44, yes 76, yes 124, yes 140, yes 188, yes 203, yes 220, yes 227, yes 236, yes 244, yes 247, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 52, no 84, no 100, no 148, no 164, no 196]

def case367Proof : Certificate :=
(.infer (no 41) (.use (.shorter [4, 44, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 44, 42, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 44, 47, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 76, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 76, 74, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 76, 79, 11]) [
])
(.infer (no 137) (.use (.shorter [4, 140, 137, 11]) [
])
(.infer (no 138) (.use (.shorter [4, 140, 138, 11]) [
])
(.infer (no 143) (.use (.shorter [4, 140, 143, 11]) [
])
(.infer (no 200) (.use (.shorter [4, 76, 200, 203, 11]) [
])
(.infer (no 205) (.use (.shorter [4, 76, 205, 203, 11]) [
])
(.infer (no 206) (.use (.shorter [4, 76, 206, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 28, 220, 217, 203, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 28, 220, 218, 203, 11]) [
])
(.infer (no 223) (.use (.shorter [4, 28, 220, 223, 203, 11]) [
])
(.infer (no 224) (.use (.shorter [4, 44, 236, 224, 227, 203, 11]) [
])
(.infer (no 229) (.use (.shorter [4, 44, 236, 229, 227, 203, 11]) [
])
(.infer (no 230) (.use (.shorter [4, 44, 236, 230, 227, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 44, 236, 233, 203, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 44, 236, 234, 203, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 44, 236, 239, 203, 11]) [
])
(.localStep [128, 140, 164, 168, 196, 200, 224, 236] [(.bridge ⟨108, 160, 232, 128, 236, [128, 140, 236]⟩), (.bridge ⟨108, 192, 228, 128, 236, [128, 140, 236]⟩)] [no 128]
(.localStep [64, 76, 100, 104, 196, 200, 224, 236] [(.bridge ⟨172, 96, 232, 64, 236, [64, 76, 236]⟩), (.bridge ⟨172, 192, 228, 64, 236, [64, 76, 236]⟩)] [no 64]
(.localStep [133, 140, 164, 173, 196, 205, 229, 236] [(.bridge ⟨105, 165, 237, 133, 236, [133, 140, 236]⟩), (.bridge ⟨105, 197, 228, 133, 236, [133, 140, 236]⟩)] [no 133]
(.localStep [69, 76, 100, 109, 196, 205, 229, 236] [(.bridge ⟨169, 101, 237, 69, 236, [69, 76, 236]⟩), (.bridge ⟨169, 197, 228, 69, 236, [69, 76, 236]⟩)] [no 69]
(.localStep [134, 140, 164, 174, 196, 206, 230, 236] [(.bridge ⟨106, 166, 238, 134, 236, [134, 140, 236]⟩), (.bridge ⟨106, 198, 228, 134, 236, [134, 140, 236]⟩)] [no 134]
(.localStep [70, 76, 100, 110, 196, 206, 230, 236] [(.bridge ⟨170, 102, 238, 70, 236, [70, 76, 236]⟩), (.bridge ⟨170, 198, 228, 70, 236, [70, 76, 236]⟩)] [no 70]
(.localStep [224, 227, 229, 230, 241, 242, 244, 247] [(.bridge ⟨23, 226, 240, 227, 244, [227, 247, 244]⟩), (.bridge ⟨23, 226, 228, 227, 244, [227, 241, 244]⟩), (.bridge ⟨23, 225, 228, 227, 244, [227, 242, 244]⟩)] [yes 241, yes 242]
(.localStep [224, 229, 233, 236, 241, 244, 248, 253] [(.bridge ⟨29, 237, 249, 236, 241, [236, 244, 241]⟩), (.bridge ⟨29, 237, 225, 236, 241, [236, 244, 241]⟩), (.bridge ⟨29, 232, 225, 236, 241, [236, 244, 241]⟩)] [yes 248, yes 253]
(.localStep [224, 230, 234, 236, 242, 244, 248, 254] [(.bridge ⟨30, 238, 226, 236, 242, [236, 244, 242]⟩)] [yes 254]
(.localStep [227, 229, 233, 239, 241, 247, 251, 253] [(.bridge ⟨30, 235, 237, 227, 253, [227, 241, 253]⟩)] [yes 251]
(.localStep [128, 140, 148, 152, 196, 200, 208, 220] [(.bridge ⟨92, 136, 192, 140, 208, [140, 220, 208]⟩), (.bridge ⟨92, 132, 192, 140, 208, [140, 152, 208]⟩)] [no 208]
(.localStep [133, 140, 148, 157, 196, 205, 213, 220] [(.bridge ⟨89, 141, 197, 140, 213, [140, 220, 213]⟩), (.bridge ⟨89, 132, 197, 140, 213, [140, 157, 213]⟩)] [no 213]
(.localStep [134, 140, 148, 158, 196, 206, 214, 220] [(.bridge ⟨90, 142, 198, 140, 214, [140, 220, 214]⟩), (.bridge ⟨90, 132, 198, 140, 214, [140, 158, 214]⟩)] [no 214]
(.localStep [193, 200, 208, 217, 224, 233, 241, 248] [(.bridge ⟨57, 192, 232, 193, 248, [193, 241, 248]⟩)] [no 193]
(.localStep [193, 203, 211, 217, 227, 233, 241, 251] [(.bridge ⟨58, 201, 209, 203, 241, [203, 227, 241]⟩)] [yes 211]
(.localStep [194, 200, 208, 218, 224, 234, 242, 248] [(.bridge ⟨58, 192, 232, 194, 248, [194, 242, 248]⟩)] [no 194]
(.localStep [200, 203, 217, 218, 233, 234, 248, 251] [(.bridge ⟨51, 202, 232, 203, 248, [203, 251, 248]⟩)] [yes 200, no 200]
(.clash (yes 200))))))))))))))))))))))))))))))))))))))))
theorem case367Checked : Packed.check 7 39 (Packed.pack case367Context) case367Proof = true := by decide +kernel
theorem case367Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case367Context := Packed.check_sound H case367Checked



def case766Context : Context := [yes 4, yes 11, yes 19, yes 35, yes 52, yes 67, yes 115, yes 124, yes 131, yes 179, yes 211, yes 227, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 16, no 32, no 59, no 64, no 91, no 107, no 128, no 133, no 134, no 155, no 171, no 203]

def case766Proof : Certificate :=
(.localStep [1, 2, 4, 7, 16, 19, 21, 22] [(.bridge ⟨23, 6, 18, 4, 19, [4, 21, 19]⟩), (.bridge ⟨23, 5, 17, 4, 19, [4, 22, 19]⟩), (.bridge ⟨23, 0, 3, 4, 19, [4, 21, 19]⟩)] [no 21, no 22]
(.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 6, 34, 4, 35, [4, 37, 35]⟩), (.bridge ⟨39, 5, 33, 4, 35, [4, 38, 35]⟩), (.bridge ⟨39, 0, 3, 4, 35, [4, 37, 35]⟩)] [no 37, no 38]
(.localStep [1, 2, 4, 7, 64, 67, 69, 70] [(.bridge ⟨71, 6, 66, 4, 67, [4, 69, 67]⟩), (.bridge ⟨71, 5, 65, 4, 67, [4, 70, 67]⟩), (.bridge ⟨71, 0, 3, 4, 67, [4, 69, 67]⟩)] [no 69, no 70]
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 33, 4, 49, [4, 52, 49]⟩)] [no 49]
(.localStep [2, 4, 16, 22, 32, 38, 50, 52] [(.bridge ⟨54, 6, 34, 4, 50, [4, 52, 50]⟩)] [no 50]
(.localStep [4, 7, 21, 22, 37, 38, 52, 55] [(.bridge ⟨51, 5, 39, 4, 55, [4, 52, 55]⟩)] [no 55]
(.infer (no 112) (.use (.shorter [4, 52, 112, 115, 19, 11]) [
])
(.infer (no 117) (.use (.shorter [4, 52, 117, 115, 19, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 52, 118, 115, 19, 11]) [
])
(.infer (no 121) (.use (.shorter [4, 52, 124, 121, 115, 19, 11]) [
])
(.infer (no 122) (.use (.shorter [4, 52, 124, 122, 115, 19, 11]) [
])
(.infer (no 127) (.use (.shorter [4, 52, 124, 127, 115, 19, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 52, 176, 179, 19, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 52, 181, 179, 19, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 52, 182, 179, 19, 11]) [
])
(.localStep [115, 117, 121, 127, 241, 247, 251, 253] [(.bridge ⟨142, 113, 245, 115, 253, [115, 251, 253]⟩), (.bridge ⟨142, 119, 125, 115, 253, [115, 241, 253]⟩), (.bridge ⟨142, 113, 125, 115, 253, [115, 247, 253]⟩)] [yes 241, yes 247]
(.localStep [55, 61, 117, 127, 181, 191, 247, 253] [(.bridge ⟨202, 63, 183, 61, 247, [61, 253, 247]⟩), (.bridge ⟨202, 53, 119, 61, 247, [61, 191, 247]⟩)] [no 61]
(.localStep [121, 122, 124, 127, 248, 251, 253, 254] [(.bridge ⟨135, 126, 250, 124, 251, [124, 253, 251]⟩), (.bridge ⟨135, 126, 123, 124, 251, [124, 248, 251]⟩), (.bridge ⟨135, 120, 123, 124, 251, [124, 253, 251]⟩)] [yes 248, yes 254]
(.localStep [35, 41, 49, 59, 97, 107, 115, 121] [(.bridge ⟨90, 57, 113, 41, 115, [41, 35, 115]⟩), (.bridge ⟨90, 57, 123, 41, 115, [41, 35, 115]⟩)] [no 41]
(.localStep [19, 25, 49, 59, 81, 91, 115, 121] [(.bridge ⟨106, 57, 113, 25, 115, [25, 19, 115]⟩), (.bridge ⟨106, 57, 123, 25, 115, [25, 19, 115]⟩)] [no 25]
(.localStep [35, 42, 50, 59, 98, 107, 115, 122] [(.bridge ⟨89, 58, 114, 42, 115, [42, 35, 115]⟩), (.bridge ⟨89, 58, 123, 42, 115, [42, 35, 115]⟩)] [no 42]
(.localStep [19, 26, 50, 59, 82, 91, 115, 122] [(.bridge ⟨105, 58, 114, 26, 115, [26, 19, 115]⟩), (.bridge ⟨105, 58, 123, 26, 115, [26, 19, 115]⟩)] [no 26]
(.localStep [35, 47, 55, 59, 103, 107, 115, 127] [(.bridge ⟨92, 63, 119, 47, 115, [47, 35, 115]⟩), (.bridge ⟨92, 63, 123, 47, 115, [47, 35, 115]⟩)] [no 47]
(.localStep [19, 31, 55, 59, 87, 91, 115, 127] [(.bridge ⟨108, 63, 119, 31, 115, [31, 19, 115]⟩), (.bridge ⟨108, 63, 123, 31, 115, [31, 19, 115]⟩)] [no 31]
(.localStep [112, 115, 121, 122, 241, 242, 248, 251] [(.bridge ⟨139, 114, 120, 115, 248, [115, 241, 248]⟩)] [yes 242]
(.localStep [112, 117, 121, 124, 241, 244, 248, 253] [(.bridge ⟨141, 116, 113, 124, 241, [124, 248, 241]⟩)] [yes 244]
(.localStep [49, 52, 112, 117, 176, 181, 241, 244] [(.bridge ⟨197, 53, 177, 52, 241, [52, 244, 241]⟩)] [yes 49, no 49]
(.clash (yes 49)))))))))))))))))))))))))))))
theorem case766Checked : Packed.check 7 28 (Packed.pack case766Context) case766Proof = true := by decide +kernel
theorem case766Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case766Context := Packed.check_sound H case766Checked



def case74Context : Context := [yes 4, yes 11, yes 16, yes 32, yes 64, yes 112, yes 117, yes 118, yes 124, yes 127, yes 128, yes 171, yes 176, yes 208, yes 224, yes 244, yes 247, yes 251, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 26, no 35, no 52, no 67, no 84, no 100, no 115, no 121, no 122, no 131, no 148, no 164, no 196, no 241, no 242, no 248]

def case74Proof : Certificate :=
(.localStep [1, 2, 8, 11, 32, 35, 41, 42] [(.bridge ⟨43, 10, 34, 11, 32, [11, 41, 32]⟩), (.bridge ⟨43, 9, 33, 11, 32, [11, 42, 32]⟩), (.bridge ⟨43, 3, 0, 11, 32, [11, 41, 32]⟩)] [no 41, no 42]
(.localStep [1, 2, 8, 11, 64, 67, 73, 74] [(.bridge ⟨75, 10, 66, 11, 64, [11, 73, 64]⟩), (.bridge ⟨75, 9, 65, 11, 64, [11, 74, 64]⟩), (.bridge ⟨75, 3, 0, 11, 64, [11, 73, 64]⟩)] [no 73, no 74]
(.localStep [1, 2, 8, 11, 128, 131, 137, 138] [(.bridge ⟨139, 10, 130, 11, 128, [11, 137, 128]⟩), (.bridge ⟨139, 9, 129, 11, 128, [11, 138, 128]⟩), (.bridge ⟨139, 3, 0, 11, 128, [11, 137, 128]⟩)] [no 137, no 138]
(.localStep [1, 11, 35, 41, 131, 137, 161, 171] [(.bridge ⟨170, 9, 129, 11, 161, [11, 171, 161]⟩)] [no 161]
(.localStep [2, 11, 35, 42, 131, 138, 162, 171] [(.bridge ⟨169, 10, 130, 11, 162, [11, 171, 162]⟩)] [no 162]
(.localStep [8, 11, 41, 42, 137, 138, 168, 171] [(.bridge ⟨163, 10, 136, 11, 168, [11, 171, 168]⟩)] [no 168]
(.infer (no 21) (.use (.shorter [4, 21, 117, 127, 251, 171, 11]) [
])
(.infer (no 22) (.use (.shorter [4, 22, 118, 127, 251, 171, 11]) [
])
(.infer (no 28) (.use (.shorter [4, 28, 124, 127, 251, 171, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 16, 112, 117, 127, 31, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 117, 127, 251, 171, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 118, 127, 251, 171, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 124, 127, 251, 171, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 16, 112, 117, 127, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 16, 112, 117, 127, 59, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 117, 127, 251, 171, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 118, 127, 251, 171, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 124, 127, 251, 171, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 16, 112, 117, 127, 79, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 16, 112, 117, 127, 91, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 16, 112, 117, 127, 107, 11]) [
])
(.infer (no 179) (.use (.shorter [4, 16, 176, 179, 171, 11]) [
])
(.infer (no 185) (.use (.shorter [4, 16, 176, 185, 171, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 16, 176, 186, 171, 11]) [
])
(.infer (no 211) (.use (.shorter [4, 16, 208, 211, 251, 171, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 16, 208, 217, 251, 171, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 16, 208, 218, 251, 171, 11]) [
])
(.infer (no 227) (.use (.shorter [4, 32, 224, 227, 171, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 32, 224, 233, 171, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 32, 224, 234, 171, 11]) [
])
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 53, 4, 49, [4, 16, 49]⟩)] [no 49]
(.localStep [1, 4, 16, 21, 64, 69, 81, 84] [(.bridge ⟨85, 5, 85, 4, 81, [4, 16, 81]⟩)] [no 81]
(.localStep [16, 21, 49, 52, 81, 84, 112, 117] [(.bridge ⟨101, 17, 85, 16, 117, [16, 112, 117]⟩)] [yes 16, no 16]
(.clash (yes 16)))))))))))))))))))))))))))))))))))
theorem case74Checked : Packed.check 7 34 (Packed.pack case74Context) case74Proof = true := by decide +kernel
theorem case74Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case74Context := Packed.check_sound H case74Checked



def case321Context : Context := [yes 4, yes 11, yes 28, yes 56, yes 143, yes 167, yes 241, yes 247, yes 248, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 37, no 38, no 41, no 42, no 59, no 133, no 134, no 140, no 157, no 158, no 164]

def case321Proof : Certificate :=
(.use (.bridge ⟨60, 0, 40, 4, 56, [4, 28, 56]⟩) [
([yes 8], (.clash (yes 8))),
([yes 32], (.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 5, 39, 4, 35, [4, 32, 35]⟩)] [no 35]
(.localStep [1, 4, 32, 37, 128, 133, 161, 164] [(.bridge ⟨165, 5, 165, 4, 161, [4, 32, 161]⟩)] [no 161]
(.localStep [2, 4, 32, 38, 128, 134, 162, 164] [(.bridge ⟨166, 6, 166, 4, 162, [4, 32, 162]⟩)] [no 162]
(.infer (no 49) (.use (.shorter [4, 32, 49, 241, 247, 167, 143, 11]) [
])
(.infer (no 97) (.use (.shorter [4, 32, 97, 241, 247, 167, 143, 11]) [
])
(.infer (no 112) (.use (.shorter [4, 32, 112, 241, 247, 167, 143, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 32, 176, 241, 247, 167, 143, 11]) [
])
(.infer (no 224) (.use (.shorter [4, 32, 224, 241, 247, 167, 143, 11]) [
])
(.localStep [32, 41, 49, 56, 97, 104, 112, 121] [(.bridge ⟨89, 33, 113, 32, 121, [32, 56, 121]⟩)] [no 121]
(.localStep [32, 41, 49, 56, 161, 168, 176, 185] [(.bridge ⟨153, 33, 177, 32, 185, [32, 56, 185]⟩)] [no 185]
(.localStep [49, 56, 112, 121, 176, 185, 241, 248] [(.bridge ⟨201, 57, 177, 56, 241, [56, 248, 241]⟩)] [yes 49, no 49]
(.clash (yes 49)))))))))))))),
([yes 4, yes 44], (.localStep [4, 7, 13, 14, 37, 38, 44, 47] [(.bridge ⟨43, 5, 39, 4, 47, [4, 44, 47]⟩)] [no 47]
(.localStep [4, 13, 37, 44, 133, 140, 164, 173] [(.bridge ⟨169, 5, 165, 4, 173, [4, 44, 173]⟩)] [no 173]
(.localStep [4, 14, 38, 44, 134, 140, 164, 174] [(.bridge ⟨170, 6, 166, 4, 174, [4, 44, 174]⟩)] [no 174]
(.use (.bridge ⟨223, 45, 165, 44, 167, [44, 56, 248, 241, 247, 167]⟩) [
([yes 37], (.clash (yes 37))),
([yes 173], (.clash (yes 173))),
([yes 44, yes 164], (.clash (yes 164))),
([yes 47, yes 167], (.clash (yes 47))),
([yes 41, yes 161], (.clash (yes 41))),
([yes 61, yes 181], (.use (.shorter [4, 28, 61, 181, 167, 143, 11]) [
])),
([yes 109, yes 229], (.use (.shorter [4, 44, 109, 229, 167, 143, 11]) [
]))]))))),
([yes 16, yes 56], (.localStep [1, 2, 8, 11, 16, 19, 25, 26] [(.bridge ⟨27, 10, 24, 11, 16, [11, 19, 16]⟩)] [no 19]
(.infer (no 49) (.use (.shorter [4, 16, 49, 241, 247, 167, 143, 11]) [
])
(.infer (no 81) (.use (.shorter [4, 16, 81, 241, 247, 167, 143, 11]) [
])
(.infer (no 112) (.use (.shorter [4, 16, 112, 241, 247, 167, 143, 11]) [
])
(.infer (no 145) (.use (.shorter [4, 16, 145, 241, 247, 167, 143, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 16, 176, 241, 247, 167, 143, 11]) [
])
(.infer (no 208) (.use (.shorter [4, 16, 208, 241, 247, 167, 143, 11]) [
])
(.localStep [16, 25, 49, 56, 81, 88, 112, 121] [(.bridge ⟨105, 17, 113, 16, 121, [16, 56, 121]⟩)] [no 121]
(.localStep [16, 25, 49, 56, 145, 152, 176, 185] [(.bridge ⟨169, 17, 177, 16, 185, [16, 56, 185]⟩)] [no 185]
(.localStep [49, 56, 112, 121, 176, 185, 241, 248] [(.bridge ⟨201, 57, 177, 56, 241, [56, 248, 241]⟩)] [yes 49, no 49]
(.clash (yes 49)))))))))))))])
theorem case321Checked : Packed.check 8 13 (Packed.pack case321Context) case321Proof = true := by decide +kernel
theorem case321Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case321Context := Packed.check_sound H case321Checked



def case287Context : Context := [yes 4, yes 11, yes 21, yes 117, yes 200, yes 203, yes 206, yes 218, yes 220, yes 234, yes 236, yes 248, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 205, no 217, no 223, no 233, no 239, no 251]

def case287Proof : Certificate :=
(.infer (no 28) (.use (.shorter [4, 28, 220, 200, 203, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 236, 200, 203, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 200, 203, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 206, 203, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 200, 203, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 220, 200, 203, 11]) [
])
(.infer (no 93) (.use (.shorter [4, 21, 93, 220, 200, 203, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 236, 200, 203, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 200, 203, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 206, 203, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 200, 203, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 220, 200, 203, 11]) [
])
(.infer (no 157) (.use (.shorter [4, 21, 157, 220, 200, 203, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 236, 200, 203, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 200, 203, 11]) [
])
(.infer (no 213) (.use (.shorter [4, 21, 213, 220, 200, 203, 11]) [
])
(.localStep [76, 79, 93, 94, 205, 206, 220, 223] [(.bridge ⟨147, 77, 221, 79, 220, [79, 206, 220]⟩), (.bridge ⟨147, 77, 221, 79, 220, [79, 94, 220]⟩)] [no 79]
(.localStep [76, 79, 109, 110, 205, 206, 236, 239] [(.bridge ⟨163, 111, 207, 109, 206, [109, 236, 206]⟩), (.bridge ⟨163, 77, 207, 109, 206, [109, 110, 206]⟩)] [no 109]
(.localStep [73, 76, 88, 93, 200, 205, 217, 220] [(.bridge ⟨149, 77, 221, 73, 220, [73, 200, 220]⟩), (.bridge ⟨149, 77, 221, 73, 220, [73, 88, 220]⟩)] [no 73]
(.localStep [84, 93, 117, 124, 213, 220, 244, 253] [(.bridge ⟨169, 116, 212, 117, 220, [117, 253, 220]⟩), (.bridge ⟨169, 85, 212, 117, 220, [117, 124, 220]⟩), (.bridge ⟨169, 85, 92, 117, 220, [117, 244, 220]⟩)] [yes 124, yes 244]
(.localStep [69, 84, 100, 117, 196, 213, 229, 244] [(.bridge ⟨177, 68, 228, 69, 244, [69, 117, 244]⟩), (.bridge ⟨177, 68, 212, 69, 244, [69, 117, 244]⟩)] [no 69]
(.localStep [21, 52, 84, 117, 148, 181, 213, 244] [(.bridge ⟨225, 20, 212, 21, 244, [21, 117, 244]⟩), (.bridge ⟨225, 149, 212, 21, 244, [21, 52, 244]⟩)] [yes 52, yes 181]
(.localStep [4, 52, 84, 100, 148, 164, 196, 244] [(.bridge ⟨240, 68, 228, 4, 244, [4, 52, 244]⟩)] [yes 4, no 4]
(.clash (yes 4)))))))))))))))))))))))))
theorem case287Checked : Packed.check 7 24 (Packed.pack case287Context) case287Proof = true := by decide +kernel
theorem case287Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case287Context := Packed.check_sound H case287Checked



def case458Context : Context := [yes 4, yes 11, yes 16, yes 52, yes 84, yes 112, yes 148, yes 171, yes 176, yes 208, yes 224, yes 227, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 32, no 64, no 100, no 128, no 164, no 196]

def case458Proof : Certificate :=
(.localStep [1, 2, 8, 11, 16, 19, 25, 26] [(.bridge ⟨27, 10, 18, 11, 16, [11, 25, 16]⟩), (.bridge ⟨27, 9, 17, 11, 16, [11, 26, 16]⟩), (.bridge ⟨27, 3, 0, 11, 16, [11, 25, 16]⟩)] [no 25, no 26]
(.infer (no 161) (.use (.shorter [4, 16, 176, 161, 171, 11]) [
])
(.infer (no 162) (.use (.shorter [4, 16, 176, 162, 171, 11]) [
])
(.infer (no 168) (.use (.shorter [4, 16, 176, 168, 171, 11]) [
])
(.infer (no 179) (.use (.shorter [4, 16, 176, 179, 171, 11]) [
])
(.infer (no 185) (.use (.shorter [4, 16, 176, 185, 171, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 16, 176, 186, 171, 11]) [
])
(.localStep [161, 162, 168, 171, 224, 227, 233, 234] [(.bridge ⟨75, 170, 232, 171, 224, [171, 227, 224]⟩), (.bridge ⟨75, 170, 160, 171, 224, [171, 227, 224]⟩), (.bridge ⟨75, 169, 160, 171, 224, [171, 227, 224]⟩)] [yes 233, yes 234]
(.localStep [161, 162, 176, 179, 224, 227, 241, 242] [(.bridge ⟨83, 177, 243, 176, 227, [176, 224, 227]⟩), (.bridge ⟨83, 178, 163, 176, 227, [176, 224, 227]⟩), (.bridge ⟨83, 177, 163, 176, 227, [176, 224, 227]⟩)] [yes 241, yes 242]
(.localStep [161, 168, 176, 185, 224, 233, 241, 248] [(.bridge ⟨89, 184, 169, 176, 233, [176, 224, 233]⟩)] [yes 248]
(.localStep [161, 171, 179, 185, 227, 233, 241, 251] [(.bridge ⟨90, 187, 177, 171, 241, [171, 227, 241]⟩)] [yes 251]
(.use (.bridge ⟨251, 10, 18, 11, 16, [11, 171, 227, 224, 112, 16]⟩) [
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
theorem case458Checked : Packed.check 6 13 (Packed.pack case458Context) case458Proof = true := by decide +kernel
theorem case458Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case458Context := Packed.check_sound H case458Checked



def case467Context : Context := [yes 4, yes 11, yes 52, yes 91, yes 112, yes 208, yes 211, yes 217, yes 218, yes 241, yes 242, yes 248, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 81, no 82, no 88, no 115, no 121, no 122]

def case467Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 208, 211, 91, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 208, 211, 91, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 208, 211, 91, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 208, 211, 91, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 208, 211, 91, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 208, 211, 91, 11]) [
])
(.localStep [4, 16, 32, 52, 64, 84, 100, 112] [(.bridge ⟨116, 0, 96, 4, 112, [4, 52, 112]⟩), (.bridge ⟨116, 68, 80, 4, 112, [4, 32, 112]⟩), (.bridge ⟨116, 0, 80, 4, 112, [4, 52, 112]⟩)] [yes 32, yes 100]
(.localStep [16, 52, 84, 112, 148, 176, 208, 244] [(.bridge ⟨228, 20, 212, 52, 208, [52, 112, 208]⟩), (.bridge ⟨228, 20, 144, 52, 208, [52, 112, 208]⟩)] [yes 176, yes 244]
(.localStep [16, 32, 64, 112, 128, 176, 208, 224] [(.bridge ⟨240, 0, 192, 32, 208, [32, 112, 208]⟩)] [yes 224]
(.localStep [4, 32, 64, 100, 128, 164, 196, 224] [(.bridge ⟨228, 132, 192, 4, 224, [4, 32, 224]⟩)] [yes 164]
(.infer (no 35) (.use (.full [yes 32, yes 35]) [
])
(.localStep [1, 2, 8, 11, 32, 35, 41, 42] [(.bridge ⟨43, 10, 34, 11, 32, [11, 41, 32]⟩), (.bridge ⟨43, 9, 33, 11, 32, [11, 42, 32]⟩), (.bridge ⟨43, 3, 0, 11, 32, [11, 41, 32]⟩)] [no 41, no 42]
(.use (.bridge ⟨251, 10, 34, 11, 32, [11, 91, 211, 208, 112, 32]⟩) [
([yes 2], (.clash (yes 2))),
([yes 42], (.clash (yes 42))),
([yes 11, yes 35], (.clash (yes 35))),
([yes 8, yes 32], (.clash (yes 8))),
([yes 26, yes 50], (.use (.shorter [4, 32, 50, 26, 11]) [
])),
([yes 74, yes 98], (.use (.shorter [4, 32, 98, 74, 11]) [
])),
([yes 138, yes 162], (.use (.shorter [4, 32, 162, 138, 11]) [
]))])))))))))))))
theorem case467Checked : Packed.check 6 14 (Packed.pack case467Context) case467Proof = true := by decide +kernel
theorem case467Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case467Context := Packed.check_sound H case467Checked



def case847Context : Context := [yes 4, yes 11, yes 52, yes 107, yes 127, yes 181, yes 182, yes 188, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 117, no 118, no 124]

def case847Proof : Certificate :=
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
(.localStep [11, 31, 47, 59, 79, 91, 107, 127] [(.bridge ⟨116, 15, 95, 11, 127, [11, 107, 127]⟩), (.bridge ⟨116, 27, 63, 11, 127, [11, 79, 127]⟩), (.bridge ⟨116, 15, 63, 11, 127, [11, 91, 127]⟩)] [yes 79, yes 91]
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
theorem case847Checked : Packed.check 6 15 (Packed.pack case847Context) case847Proof = true := by decide +kernel
theorem case847Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case847Context := Packed.check_sound H case847Checked




end OddCert

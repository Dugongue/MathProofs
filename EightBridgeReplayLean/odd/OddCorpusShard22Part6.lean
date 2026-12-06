import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case352Context : Context := [yes 4, yes 11, yes 28, yes 44, yes 76, yes 124, yes 140, yes 188, yes 203, yes 220, yes 227, yes 236, yes 241, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 52, no 84, no 100, no 148, no 164, no 196]

def case352Proof : Certificate :=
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
(.localStep [224, 227, 229, 230, 241, 242, 244, 247] [(.bridge ⟨23, 226, 246, 227, 244, [227, 241, 244]⟩), (.bridge ⟨23, 231, 228, 227, 244, [227, 241, 244]⟩), (.bridge ⟨23, 226, 228, 227, 244, [227, 241, 244]⟩)] [yes 242, yes 247]
(.localStep [224, 229, 233, 236, 241, 244, 248, 253] [(.bridge ⟨29, 237, 249, 236, 241, [236, 244, 241]⟩), (.bridge ⟨29, 237, 225, 236, 241, [236, 244, 241]⟩), (.bridge ⟨29, 232, 225, 236, 241, [236, 244, 241]⟩)] [yes 248, yes 253]
(.localStep [224, 230, 234, 236, 242, 244, 248, 254] [(.bridge ⟨30, 238, 226, 236, 242, [236, 244, 242]⟩)] [yes 254]
(.localStep [227, 229, 233, 239, 241, 247, 251, 253] [(.bridge ⟨30, 235, 237, 227, 253, [227, 241, 253]⟩)] [yes 251]
(.localStep [128, 140, 148, 152, 196, 200, 208, 220] [(.bridge ⟨92, 136, 192, 140, 208, [140, 220, 208]⟩), (.bridge ⟨92, 132, 192, 140, 208, [140, 152, 208]⟩)] [no 208]
(.localStep [133, 140, 148, 157, 196, 205, 213, 220] [(.bridge ⟨89, 141, 197, 140, 213, [140, 220, 213]⟩), (.bridge ⟨89, 132, 197, 140, 213, [140, 157, 213]⟩)] [no 213]
(.localStep [134, 140, 148, 158, 196, 206, 214, 220] [(.bridge ⟨90, 142, 198, 140, 214, [140, 220, 214]⟩), (.bridge ⟨90, 132, 198, 140, 214, [140, 158, 214]⟩)] [no 214]
(.localStep [194, 200, 208, 218, 224, 234, 242, 248] [(.bridge ⟨58, 192, 232, 194, 248, [194, 242, 248]⟩)] [no 194]
(.localStep [199, 206, 214, 223, 230, 239, 247, 254] [(.bridge ⟨57, 198, 238, 199, 254, [199, 247, 254]⟩)] [no 199]
(.localStep [199, 203, 211, 223, 227, 239, 247, 251] [(.bridge ⟨60, 207, 215, 203, 247, [203, 227, 247]⟩)] [yes 211]
(.localStep [200, 203, 217, 218, 233, 234, 248, 251] [(.bridge ⟨51, 202, 232, 203, 248, [203, 251, 248]⟩)] [yes 200, no 200]
(.clash (yes 200))))))))))))))))))))))))))))))))))))))))
theorem case352Checked : Packed.check 7 39 (Packed.pack case352Context) case352Proof = true := by decide +kernel
theorem case352Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case352Context := Packed.check_sound H case352Checked



def case765Context : Context := [yes 4, yes 11, yes 19, yes 35, yes 52, yes 67, yes 115, yes 124, yes 131, yes 179, yes 211, yes 227, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 16, no 32, no 59, no 64, no 69, no 70, no 91, no 107, no 128, no 155, no 171, no 203]

def case765Proof : Certificate :=
(.localStep [1, 2, 4, 7, 16, 19, 21, 22] [(.bridge ⟨23, 6, 18, 4, 19, [4, 21, 19]⟩), (.bridge ⟨23, 5, 17, 4, 19, [4, 22, 19]⟩), (.bridge ⟨23, 0, 3, 4, 19, [4, 21, 19]⟩)] [no 21, no 22]
(.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 6, 34, 4, 35, [4, 37, 35]⟩), (.bridge ⟨39, 5, 33, 4, 35, [4, 38, 35]⟩), (.bridge ⟨39, 0, 3, 4, 35, [4, 37, 35]⟩)] [no 37, no 38]
(.localStep [1, 2, 4, 7, 128, 131, 133, 134] [(.bridge ⟨135, 6, 130, 4, 131, [4, 133, 131]⟩), (.bridge ⟨135, 5, 129, 4, 131, [4, 134, 131]⟩), (.bridge ⟨135, 0, 3, 4, 131, [4, 133, 131]⟩)] [no 133, no 134]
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
theorem case765Checked : Packed.check 7 28 (Packed.pack case765Context) case765Proof = true := by decide +kernel
theorem case765Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case765Context := Packed.check_sound H case765Checked



def case586Context : Context := [yes 4, yes 11, yes 49, yes 52, yes 55, yes 115, yes 117, yes 179, yes 181, yes 194, yes 200, yes 203, yes 208, yes 218, yes 224, yes 234, yes 241, yes 242, yes 247, yes 248, no 1, no 2, no 7, no 8, no 13, no 14, no 50, no 112, no 118, no 176, no 182, no 193, no 211, no 217, no 227, no 233, no 244, no 251]

def case586Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 208, 194, 203, 11]) [
])
(.infer (no 19) (.use (.shorter [4, 52, 49, 19, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 49, 25, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 55, 31, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 224, 194, 203, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 49, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 49, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 55, 47, 11]) [
])
(.infer (no 56) (.use (.shorter [4, 52, 56, 248, 200, 203, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 49, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 194, 203, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 52, 49, 115, 67, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 194, 203, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 200, 203, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 208, 194, 203, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 49, 115, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 224, 194, 203, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 49, 115, 107, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 52, 124, 248, 200, 203, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 194, 203, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 52, 49, 179, 131, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 194, 203, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 200, 203, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 208, 194, 203, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 49, 179, 155, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 224, 194, 203, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 49, 179, 171, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 52, 188, 248, 200, 203, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 194, 203, 11]) [
])
(.infer (no 199) (.use (.shorter [4, 52, 55, 247, 199, 203, 11]) [
])
(.infer (no 223) (.use (.shorter [4, 52, 55, 247, 223, 203, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 52, 55, 247, 239, 203, 11]) [
])
(.localStep [16, 19, 49, 50, 81, 82, 112, 115] [(.bridge ⟨99, 48, 80, 49, 82, [49, 115, 82]⟩), (.bridge ⟨99, 48, 18, 49, 82, [49, 81, 82]⟩)] [no 82]
(.localStep [16, 19, 49, 50, 145, 146, 176, 179] [(.bridge ⟨163, 48, 144, 49, 146, [49, 179, 146]⟩), (.bridge ⟨163, 48, 18, 49, 146, [49, 145, 146]⟩)] [no 146]
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 33, 4, 49, [4, 52, 49]⟩), (.bridge ⟨53, 0, 33, 4, 49, [4, 21, 49]⟩), (.bridge ⟨53, 0, 17, 4, 49, [4, 37, 49]⟩)] [yes 21, yes 37]
(.localStep [1, 4, 16, 21, 64, 69, 81, 84] [(.bridge ⟨85, 0, 80, 4, 81, [4, 21, 81]⟩)] [no 81]
(.localStep [1, 4, 16, 21, 128, 133, 145, 148] [(.bridge ⟨149, 0, 144, 4, 145, [4, 21, 145]⟩)] [no 145]
(.localStep [16, 21, 81, 84, 145, 148, 208, 213] [(.bridge ⟨197, 20, 144, 21, 208, [21, 213, 208]⟩)] [no 213]
(.localStep [16, 49, 81, 112, 145, 176, 208, 241] [(.bridge ⟨225, 48, 144, 49, 208, [49, 241, 208]⟩)] [yes 16, no 16]
(.clash (yes 16)))))))))))))))))))))))))))))))))))))))))
theorem case586Checked : Packed.check 7 40 (Packed.pack case586Context) case586Proof = true := by decide +kernel
theorem case586Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case586Context := Packed.check_sound H case586Checked



def case137Context : Context := [yes 4, yes 11, yes 21, yes 55, yes 73, yes 104, yes 247, yes 248, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 32, no 35, no 44, no 47, no 59, no 64, no 69, no 76, no 81, no 93, no 100]

def case137Proof : Certificate :=
(.use (.bridge ⟨51, 6, 39, 4, 55, [4, 21, 55]⟩) [
([yes 7], (.clash (yes 7))),
([yes 38], (.localStep [2, 7, 11, 14, 35, 38, 42, 47] [(.bridge ⟨45, 15, 39, 11, 38, [11, 42, 38]⟩)] [no 42]
(.localStep [2, 4, 32, 38, 64, 70, 98, 100] [(.bridge ⟨102, 0, 96, 4, 98, [4, 38, 98]⟩)] [no 98]
(.localStep [4, 14, 38, 44, 70, 76, 100, 110] [(.bridge ⟨106, 12, 108, 4, 110, [4, 38, 110]⟩)] [no 110]
(.infer (no 62) (.use (.shorter [4, 38, 62, 254, 248, 104, 73, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 38, 118, 254, 248, 104, 73, 11]) [
])
(.infer (no 174) (.use (.shorter [4, 38, 174, 254, 248, 104, 73, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 38, 182, 254, 248, 104, 73, 11]) [
])
(.infer (no 230) (.use (.shorter [4, 38, 230, 254, 248, 104, 73, 11]) [
])
(.localStep [38, 47, 55, 62, 103, 110, 118, 127] [(.bridge ⟨89, 46, 126, 38, 127, [38, 55, 127]⟩)] [no 127]
(.localStep [38, 47, 55, 62, 167, 174, 182, 191] [(.bridge ⟨153, 46, 190, 38, 191, [38, 55, 191]⟩)] [no 191]
(.localStep [55, 62, 118, 127, 182, 191, 247, 254] [(.bridge ⟨201, 54, 190, 55, 254, [55, 247, 254]⟩)] [yes 55, no 55]
(.clash (yes 55)))))))))))))),
([yes 4, yes 37], (.localStep [1, 4, 8, 13, 32, 37, 41, 44] [(.bridge ⟨45, 0, 40, 4, 41, [4, 37, 41]⟩)] [no 41]
(.localStep [1, 4, 32, 37, 64, 69, 97, 100] [(.bridge ⟨101, 0, 96, 4, 97, [4, 37, 97]⟩)] [no 97]
(.localStep [1, 13, 37, 41, 69, 73, 97, 109] [(.bridge ⟨108, 33, 65, 37, 73, [37, 109, 73]⟩)] [no 109]
(.use (.bridge ⟨223, 36, 108, 37, 104, [37, 55, 247, 254, 248, 104]⟩) [
([yes 44], (.clash (yes 44))),
([yes 100], (.clash (yes 100))),
([yes 37, yes 109], (.clash (yes 109))),
([yes 38, yes 110], (.use (.shorter [4, 38, 110, 104, 73, 11]) [
])),
([yes 32, yes 104], (.clash (yes 32))),
([yes 52, yes 124], (.use (.shorter [4, 52, 124, 104, 73, 11]) [
])),
([yes 164, yes 236], (.use (.shorter [4, 164, 236, 104, 73, 11]) [
]))]))))),
([yes 22, yes 55], (.localStep [2, 7, 11, 14, 19, 22, 26, 31] [(.bridge ⟨29, 15, 23, 11, 22, [11, 26, 22]⟩)] [no 26]
(.infer (no 62) (.use (.shorter [4, 22, 62, 254, 248, 104, 73, 11]) [
])
(.infer (no 94) (.use (.shorter [4, 22, 94, 254, 248, 104, 73, 11]) [
])
(.infer (no 118) (.use (.shorter [4, 22, 118, 254, 248, 104, 73, 11]) [
])
(.infer (no 158) (.use (.shorter [4, 22, 158, 254, 248, 104, 73, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 22, 182, 254, 248, 104, 73, 11]) [
])
(.infer (no 214) (.use (.shorter [4, 22, 214, 254, 248, 104, 73, 11]) [
])
(.localStep [22, 31, 55, 62, 87, 94, 118, 127] [(.bridge ⟨105, 30, 126, 22, 127, [22, 55, 127]⟩)] [no 127]
(.localStep [22, 31, 55, 62, 151, 158, 182, 191] [(.bridge ⟨169, 30, 190, 22, 191, [22, 55, 191]⟩)] [no 191]
(.localStep [55, 62, 118, 127, 182, 191, 247, 254] [(.bridge ⟨201, 54, 190, 55, 254, [55, 247, 254]⟩)] [yes 55, no 55]
(.clash (yes 55)))))))))))))])
theorem case137Checked : Packed.check 8 13 (Packed.pack case137Context) case137Proof = true := by decide +kernel
theorem case137Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case137Context := Packed.check_sound H case137Checked



def case407Context : Context := [yes 4, yes 11, yes 28, yes 115, yes 117, yes 121, yes 124, yes 127, yes 138, yes 162, yes 241, yes 242, yes 247, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 32, no 38, no 112, no 118, no 122, no 128, no 134, no 140, no 152, no 158, no 164, no 244, no 248, no 254]

def case407Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 28, 124, 117, 115, 19, 11]) [
])
(.infer (no 21) (.use (.shorter [4, 21, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 28, 124, 117, 115, 35, 11]) [
])
(.infer (no 37) (.use (.shorter [4, 37, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 28, 124, 121, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 28, 124, 127, 47, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 28, 124, 121, 59, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 28, 124, 117, 115, 67, 11]) [
])
(.infer (no 69) (.use (.shorter [4, 69, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 28, 124, 121, 73, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 28, 124, 127, 79, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 28, 124, 121, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 117, 115, 242, 162, 138, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 28, 124, 121, 107, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 28, 124, 121, 251, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 28, 124, 121, 251, 171, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 28, 124, 121, 251, 186, 138, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 28, 124, 121, 251, 203, 11]) [
])
(.infer (no 218) (.use (.shorter [4, 28, 124, 121, 251, 218, 138, 11]) [
])
(.infer (no 234) (.use (.shorter [4, 28, 124, 121, 251, 234, 138, 11]) [
])
(.localStep [2, 11, 19, 26, 131, 138, 146, 155] [(.bridge ⟨153, 3, 147, 11, 146, [11, 138, 146]⟩), (.bridge ⟨153, 27, 18, 11, 146, [11, 131, 146]⟩)] [no 146]
(.localStep [4, 13, 21, 28, 37, 44, 52, 61] [(.bridge ⟨57, 5, 53, 4, 61, [4, 28, 61]⟩)] [no 61]
(.localStep [4, 13, 21, 28, 69, 76, 84, 93] [(.bridge ⟨89, 5, 85, 4, 93, [4, 28, 93]⟩)] [no 93]
(.localStep [21, 28, 52, 61, 84, 93, 117, 124] [(.bridge ⟨105, 29, 85, 28, 117, [28, 124, 117]⟩)] [yes 21, no 21]
(.clash (yes 21))))))))))))))))))))))))))))
theorem case407Checked : Packed.check 8 27 (Packed.pack case407Context) case407Proof = true := by decide +kernel
theorem case407Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case407Context := Packed.check_sound H case407Checked



def case384Context : Context := [yes 4, yes 11, yes 28, yes 112, yes 115, yes 121, yes 122, yes 124, yes 143, yes 199, yes 241, yes 242, yes 247, yes 248, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 69, no 70, no 117, no 118, no 127, no 133, no 134, no 140, no 157, no 158, no 196, no 244, no 253, no 254]

def case384Proof : Certificate :=
(.infer (no 16) (.use (.shorter [4, 16, 112, 115, 247, 199, 143, 11]) [
])
(.infer (no 19) (.use (.shorter [4, 28, 124, 112, 115, 19, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 112, 115, 247, 199, 143, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 28, 124, 112, 115, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 28, 124, 121, 41, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 28, 124, 122, 42, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 112, 115, 247, 199, 143, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 28, 124, 121, 59, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 112, 115, 247, 199, 143, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 28, 124, 112, 115, 67, 11]) [
])
(.infer (no 73) (.use (.shorter [4, 28, 124, 121, 73, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 28, 124, 122, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 112, 115, 247, 199, 143, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 28, 124, 121, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 112, 115, 247, 199, 143, 11]) [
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
theorem case384Checked : Packed.check 8 26 (Packed.pack case384Context) case384Proof = true := by decide +kernel
theorem case384Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case384Context := Packed.check_sound H case384Checked



def case525Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]

def case525Proof : Certificate :=
(.localStep [1, 2, 4, 7, 128, 131, 133, 134] [(.bridge ⟨135, 6, 130, 4, 131, [4, 133, 131]⟩), (.bridge ⟨135, 5, 129, 4, 131, [4, 134, 131]⟩), (.bridge ⟨135, 0, 3, 4, 131, [4, 133, 131]⟩)] [no 133, no 134]
(.infer (no 49) (.use (.shorter [4, 52, 49, 179, 131, 11]) [
])
(.infer (no 50) (.use (.shorter [4, 52, 50, 179, 131, 11]) [
])
(.infer (no 55) (.use (.shorter [4, 52, 55, 179, 131, 11]) [
])
(.infer (no 176) (.use (.shorter [4, 52, 176, 179, 131, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 52, 181, 179, 131, 11]) [
])
(.infer (no 182) (.use (.shorter [4, 52, 182, 179, 131, 11]) [
])
(.localStep [49, 50, 52, 55, 112, 115, 117, 118] [(.bridge ⟨71, 54, 114, 52, 115, [52, 117, 115]⟩), (.bridge ⟨71, 54, 51, 52, 115, [52, 112, 115]⟩), (.bridge ⟨71, 48, 51, 52, 115, [52, 117, 115]⟩)] [yes 112, yes 118]
(.localStep [49, 50, 112, 115, 176, 179, 241, 242] [(.bridge ⟨195, 48, 178, 112, 179, [112, 115, 179]⟩), (.bridge ⟨195, 48, 177, 112, 179, [112, 115, 179]⟩)] [yes 241, yes 242]
(.localStep [49, 52, 112, 117, 176, 181, 241, 244] [(.bridge ⟨197, 180, 177, 52, 241, [52, 112, 241]⟩)] [yes 244]
(.localStep [49, 55, 115, 117, 179, 181, 241, 247] [(.bridge ⟨198, 53, 183, 117, 179, [117, 115, 179]⟩)] [yes 247]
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
]))]))))))))))))
theorem case525Checked : Packed.check 6 13 (Packed.pack case525Context) case525Proof = true := by decide +kernel
theorem case525Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case525Context := Packed.check_sound H case525Checked



def case552Context : Context := [yes 4, yes 11, yes 37, yes 52, yes 100, yes 117, yes 164, yes 181, yes 203, yes 211, yes 213, yes 229, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 21, no 69, no 84, no 133, no 148, no 196]

def case552Proof : Certificate :=
(.infer (no 35) (.use (.shorter [4, 37, 35, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 37, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 37, 47, 11]) [
])
(.infer (no 193) (.use (.shorter [4, 37, 229, 193, 203, 11]) [
])
(.infer (no 199) (.use (.shorter [4, 37, 229, 199, 203, 11]) [
])
(.infer (no 205) (.use (.shorter [4, 37, 229, 205, 203, 11]) [
])
(.infer (no 227) (.use (.shorter [4, 37, 229, 227, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 37, 229, 233, 203, 11]) [
])
(.infer (no 239) (.use (.shorter [4, 37, 229, 239, 203, 11]) [
])
(.localStep [193, 199, 203, 205, 211, 213, 217, 223] [(.bridge ⟨30, 201, 221, 203, 213, [203, 211, 213]⟩), (.bridge ⟨30, 207, 197, 203, 213, [203, 211, 213]⟩), (.bridge ⟨30, 201, 197, 203, 213, [203, 211, 213]⟩)] [yes 217, yes 223]
(.localStep [193, 199, 211, 213, 227, 229, 241, 247] [(.bridge ⟨54, 195, 231, 211, 229, [211, 213, 229]⟩), (.bridge ⟨54, 195, 225, 211, 229, [211, 213, 229]⟩)] [yes 241, yes 247]
(.localStep [193, 203, 211, 217, 227, 233, 241, 251] [(.bridge ⟨58, 235, 225, 203, 241, [203, 211, 241]⟩)] [yes 251]
(.localStep [193, 205, 213, 217, 229, 233, 241, 253] [(.bridge ⟨60, 201, 237, 217, 229, [217, 213, 229]⟩)] [yes 253]
(.use (.bridge ⟨254, 9, 33, 11, 37, [11, 203, 211, 213, 117, 37]⟩) [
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
theorem case552Checked : Packed.check 6 15 (Packed.pack case552Context) case552Proof = true := by decide +kernel
theorem case552Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case552Context := Packed.check_sound H case552Checked




end OddCert

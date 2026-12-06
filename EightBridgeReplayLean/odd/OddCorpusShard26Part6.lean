import OddCorpusPacked

namespace OddCert

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
def case233Context : Context := [yes 4, yes 11, yes 21, yes 37, yes 69, yes 117, yes 133, yes 181, yes 203, yes 213, yes 218, yes 229, yes 244, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 52, no 84, no 100, no 148, no 164, no 196]

def case233Proof : Certificate :=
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
(.localStep [208, 214, 218, 220, 242, 244, 248, 254] [(.bridge ⟨46, 216, 240, 218, 244, [218, 254, 244]⟩), (.bridge ⟨46, 216, 212, 218, 244, [218, 242, 244]⟩), (.bridge ⟨46, 210, 212, 218, 244, [218, 248, 244]⟩)] [yes 242, yes 248]
(.localStep [194, 196, 208, 214, 224, 230, 242, 244] [(.bridge ⟨54, 192, 228, 194, 244, [194, 242, 244]⟩)] [no 194]
(.localStep [196, 200, 208, 220, 224, 236, 244, 248] [(.bridge ⟨60, 204, 228, 200, 244, [200, 248, 244]⟩)] [no 200]
(.localStep [194, 203, 211, 218, 227, 234, 242, 251] [(.bridge ⟨57, 195, 243, 203, 242, [203, 218, 242]⟩), (.bridge ⟨57, 195, 226, 203, 242, [203, 218, 242]⟩)] [yes 234, yes 251]
(.localStep [213, 214, 220, 223, 244, 247, 253, 254] [(.bridge ⟨43, 215, 255, 213, 254, [213, 244, 254]⟩), (.bridge ⟨43, 221, 222, 213, 254, [213, 244, 254]⟩), (.bridge ⟨43, 215, 222, 213, 254, [213, 244, 254]⟩)] [yes 247, yes 253]
(.localStep [196, 206, 214, 220, 230, 236, 244, 254] [(.bridge ⟨58, 204, 228, 206, 244, [206, 254, 244]⟩)] [no 206]
(.localStep [224, 227, 229, 230, 241, 242, 244, 247] [(.bridge ⟨23, 225, 226, 229, 242, [229, 244, 242]⟩)] [yes 241]
(.localStep [203, 205, 217, 223, 233, 239, 251, 253] [(.bridge ⟨54, 201, 237, 203, 253, [203, 251, 253]⟩)] [yes 203, no 203]
(.clash (yes 203))))))))))))))))))))))))))))))))))))))))
theorem case233Checked : Packed.check 7 39 (Packed.pack case233Context) case233Proof = true := by decide +kernel
theorem case233Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case233Context := Packed.check_sound H case233Checked



def case588Context : Context := [yes 4, yes 11, yes 49, yes 52, yes 55, yes 115, yes 117, yes 138, yes 179, yes 181, yes 234, yes 241, yes 242, yes 247, no 1, no 2, no 7, no 8, no 13, no 14, no 50, no 112, no 118, no 128, no 134, no 140, no 176, no 182, no 244]

def case588Proof : Certificate :=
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
(.infer (no 91) (.use (.shorter [4, 52, 49, 115, 91, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 49, 115, 107, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 52, 49, 179, 131, 11]) [
])
(.infer (no 146) (.use (.shorter [4, 52, 49, 179, 146, 138, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 49, 179, 155, 11]) [
])
(.infer (no 162) (.use (.shorter [4, 52, 49, 179, 162, 138, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 49, 179, 171, 11]) [
])
(.infer (no 186) (.use (.shorter [4, 52, 49, 179, 186, 138, 11]) [
])
(.localStep [16, 19, 49, 50, 145, 146, 176, 179] [(.bridge ⟨163, 18, 178, 16, 179, [16, 49, 179]⟩)] [no 16]
(.localStep [19, 22, 50, 55, 146, 151, 179, 182] [(.bridge ⟨165, 18, 178, 22, 179, [22, 55, 179]⟩)] [no 22]
(.localStep [32, 35, 49, 50, 161, 162, 176, 179] [(.bridge ⟨147, 34, 178, 32, 179, [32, 49, 179]⟩)] [no 32]
(.localStep [35, 38, 50, 55, 162, 167, 179, 182] [(.bridge ⟨149, 34, 178, 38, 179, [38, 55, 179]⟩)] [no 38]
(.localStep [49, 50, 56, 59, 176, 179, 185, 186] [(.bridge ⟨139, 58, 178, 56, 179, [56, 49, 179]⟩)] [no 56]
(.localStep [50, 55, 59, 62, 179, 182, 186, 191] [(.bridge ⟨141, 58, 178, 62, 179, [62, 55, 179]⟩)] [no 62]
(.localStep [138, 146, 162, 186, 194, 218, 234, 242] [(.bridge ⟨120, 130, 210, 138, 242, [138, 234, 242]⟩), (.bridge ⟨120, 154, 178, 138, 242, [138, 194, 242]⟩), (.bridge ⟨120, 130, 178, 138, 242, [138, 218, 242]⟩)] [yes 194, yes 218]
(.localStep [162, 171, 179, 186, 227, 234, 242, 251] [(.bridge ⟨89, 187, 235, 179, 234, [179, 242, 234]⟩), (.bridge ⟨89, 187, 170, 179, 234, [179, 227, 234]⟩), (.bridge ⟨89, 163, 170, 179, 234, [179, 242, 234]⟩)] [yes 227, yes 251]
(.localStep [16, 19, 49, 50, 81, 82, 112, 115] [(.bridge ⟨99, 48, 80, 49, 82, [49, 115, 82]⟩), (.bridge ⟨99, 48, 18, 49, 82, [49, 81, 82]⟩)] [no 82]
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 5, 33, 4, 49, [4, 52, 49]⟩), (.bridge ⟨53, 0, 33, 4, 49, [4, 21, 49]⟩), (.bridge ⟨53, 0, 17, 4, 49, [4, 37, 49]⟩)] [yes 21, yes 37]
(.localStep [32, 35, 49, 50, 97, 98, 112, 115] [(.bridge ⟨83, 48, 96, 49, 98, [49, 115, 98]⟩), (.bridge ⟨83, 48, 34, 49, 98, [49, 97, 98]⟩)] [no 98]
(.localStep [49, 50, 56, 59, 112, 115, 121, 122] [(.bridge ⟨75, 48, 120, 49, 122, [49, 115, 122]⟩), (.bridge ⟨75, 48, 58, 49, 122, [49, 115, 122]⟩)] [no 122]
(.localStep [131, 138, 162, 171, 194, 203, 227, 234] [(.bridge ⟨105, 139, 163, 138, 227, [138, 194, 227]⟩)] [yes 203]
(.localStep [2, 11, 67, 74, 131, 138, 194, 203] [(.bridge ⟨201, 3, 66, 11, 194, [11, 138, 194]⟩)] [yes 74]
(.localStep [131, 146, 162, 179, 194, 211, 227, 242] [(.bridge ⟨113, 147, 130, 179, 194, [179, 227, 194]⟩)] [yes 211]
(.localStep [19, 26, 82, 91, 146, 155, 211, 218] [(.bridge ⟨201, 27, 147, 26, 211, [26, 218, 211]⟩)] [no 26]
(.localStep [35, 42, 98, 107, 162, 171, 227, 234] [(.bridge ⟨201, 43, 163, 42, 227, [42, 234, 227]⟩)] [no 42]
(.localStep [11, 35, 67, 107, 131, 171, 203, 227] [(.bridge ⟨232, 3, 163, 11, 227, [11, 203, 227]⟩)] [yes 11, no 11]
(.clash (yes 11))))))))))))))))))))))))))))))))))))
theorem case588Checked : Packed.check 7 35 (Packed.pack case588Context) case588Proof = true := by decide +kernel
theorem case588Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case588Context := Packed.check_sound H case588Checked



def case623Context : Context := [yes 4, yes 11, yes 49, yes 52, yes 55, yes 115, yes 117, yes 179, yes 181, yes 194, yes 203, yes 206, yes 214, yes 218, yes 230, yes 234, yes 241, yes 242, yes 247, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 50, no 112, no 118, no 176, no 182, no 199, no 211, no 223, no 227, no 239, no 244, no 251]

def case623Proof : Certificate :=
(.infer (no 19) (.use (.shorter [4, 52, 49, 19, 11]) [
])
(.infer (no 22) (.use (.shorter [4, 22, 214, 194, 203, 11]) [
])
(.infer (no 25) (.use (.shorter [4, 52, 49, 25, 11]) [
])
(.infer (no 31) (.use (.shorter [4, 52, 55, 31, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 52, 49, 35, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 230, 194, 203, 11]) [
])
(.infer (no 41) (.use (.shorter [4, 52, 49, 41, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 52, 55, 47, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 52, 49, 59, 11]) [
])
(.infer (no 62) (.use (.shorter [4, 52, 62, 254, 206, 203, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 194, 203, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 52, 49, 115, 67, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 194, 203, 11]) [
])
(.infer (no 76) (.use (.shorter [4, 76, 206, 203, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 214, 194, 203, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 52, 49, 115, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 230, 194, 203, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 52, 49, 115, 107, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 52, 124, 254, 206, 203, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 194, 203, 11]) [
])
(.infer (no 131) (.use (.shorter [4, 52, 49, 179, 131, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 194, 203, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 206, 203, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 214, 194, 203, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 52, 49, 179, 155, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 230, 194, 203, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 52, 49, 179, 171, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 52, 188, 254, 206, 203, 11]) [
])
(.infer (no 193) (.use (.shorter [4, 52, 49, 241, 193, 203, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 194, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 52, 49, 241, 217, 203, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 52, 49, 241, 233, 203, 11]) [
])
(.localStep [19, 22, 50, 55, 82, 87, 115, 118] [(.bridge ⟨101, 54, 86, 55, 82, [55, 115, 82]⟩), (.bridge ⟨101, 54, 18, 55, 82, [55, 87, 82]⟩)] [no 82]
(.localStep [19, 22, 50, 55, 146, 151, 179, 182] [(.bridge ⟨165, 54, 150, 55, 146, [55, 179, 146]⟩), (.bridge ⟨165, 54, 18, 55, 146, [55, 151, 146]⟩)] [no 146]
(.localStep [4, 7, 21, 22, 37, 38, 52, 55] [(.bridge ⟨51, 5, 39, 4, 55, [4, 52, 55]⟩), (.bridge ⟨51, 6, 39, 4, 55, [4, 21, 55]⟩), (.bridge ⟨51, 6, 23, 4, 55, [4, 37, 55]⟩)] [yes 21, yes 37]
(.localStep [4, 7, 21, 22, 69, 70, 84, 87] [(.bridge ⟨83, 6, 86, 4, 87, [4, 21, 87]⟩)] [no 87]
(.localStep [4, 7, 21, 22, 133, 134, 148, 151] [(.bridge ⟨147, 6, 150, 4, 151, [4, 21, 151]⟩)] [no 151]
(.localStep [21, 22, 84, 87, 148, 151, 213, 214] [(.bridge ⟨195, 20, 150, 21, 214, [21, 213, 214]⟩)] [no 213]
(.localStep [22, 55, 87, 118, 151, 182, 214, 247] [(.bridge ⟨225, 54, 150, 55, 214, [55, 247, 214]⟩)] [yes 22, no 22]
(.clash (yes 22)))))))))))))))))))))))))))))))))))))))))
theorem case623Checked : Packed.check 7 40 (Packed.pack case623Context) case623Proof = true := by decide +kernel
theorem case623Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case623Context := Packed.check_sound H case623Checked



def case146Context : Context := [yes 4, yes 11, yes 21, yes 61, yes 131, yes 162, yes 242, yes 248, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 32, no 38, no 41, no 47, no 59, no 128, no 133, no 134, no 145, no 151, no 164]

def case146Proof : Certificate :=
(.use (.bridge ⟨57, 12, 45, 4, 61, [4, 21, 61]⟩) [
([yes 13], (.clash (yes 13))),
([yes 44], (.localStep [2, 4, 8, 14, 32, 38, 42, 44] [(.bridge ⟨46, 6, 34, 4, 42, [4, 44, 42]⟩)] [no 42]
(.localStep [4, 14, 38, 44, 134, 140, 164, 174] [(.bridge ⟨170, 6, 166, 4, 174, [4, 44, 174]⟩)] [no 174]
(.localStep [4, 8, 32, 44, 128, 140, 164, 168] [(.bridge ⟨172, 0, 160, 4, 168, [4, 44, 168]⟩)] [no 168]
(.infer (no 56) (.use (.shorter [4, 44, 56, 248, 242, 162, 131, 11]) [
])
(.infer (no 104) (.use (.shorter [4, 44, 104, 248, 242, 162, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 44, 124, 248, 242, 162, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 44, 188, 248, 242, 162, 131, 11]) [
])
(.infer (no 236) (.use (.shorter [4, 44, 236, 248, 242, 162, 131, 11]) [
])
(.localStep [41, 44, 56, 61, 104, 109, 121, 124] [(.bridge ⟨85, 40, 120, 44, 121, [44, 61, 121]⟩)] [no 121]
(.localStep [41, 44, 56, 61, 168, 173, 185, 188] [(.bridge ⟨149, 40, 184, 44, 185, [44, 61, 185]⟩)] [no 185]
(.localStep [56, 61, 121, 124, 185, 188, 248, 253] [(.bridge ⟨197, 60, 184, 61, 248, [61, 253, 248]⟩)] [yes 56, no 56]
(.clash (yes 56)))))))))))))),
([yes 4, yes 37], (.localStep [1, 2, 4, 7, 32, 35, 37, 38] [(.bridge ⟨39, 6, 34, 4, 35, [4, 37, 35]⟩)] [no 35]
(.localStep [1, 4, 32, 37, 128, 133, 161, 164] [(.bridge ⟨165, 0, 160, 4, 161, [4, 37, 161]⟩)] [no 161]
(.localStep [1, 7, 35, 37, 131, 133, 161, 167] [(.bridge ⟨166, 33, 129, 37, 131, [37, 167, 131]⟩)] [no 167]
(.use (.bridge ⟨223, 36, 160, 37, 162, [37, 61, 253, 248, 242, 162]⟩) [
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
(.infer (no 56) (.use (.shorter [4, 28, 56, 248, 242, 162, 131, 11]) [
])
(.infer (no 88) (.use (.shorter [4, 28, 88, 248, 242, 162, 131, 11]) [
])
(.infer (no 124) (.use (.shorter [4, 28, 124, 248, 242, 162, 131, 11]) [
])
(.infer (no 152) (.use (.shorter [4, 28, 152, 248, 242, 162, 131, 11]) [
])
(.infer (no 188) (.use (.shorter [4, 28, 188, 248, 242, 162, 131, 11]) [
])
(.infer (no 220) (.use (.shorter [4, 28, 220, 248, 242, 162, 131, 11]) [
])
(.localStep [25, 28, 56, 61, 88, 93, 121, 124] [(.bridge ⟨101, 24, 120, 28, 121, [28, 61, 121]⟩)] [no 121]
(.localStep [25, 28, 56, 61, 152, 157, 185, 188] [(.bridge ⟨165, 24, 184, 28, 185, [28, 61, 185]⟩)] [no 185]
(.localStep [56, 61, 121, 124, 185, 188, 248, 253] [(.bridge ⟨197, 60, 184, 61, 248, [61, 253, 248]⟩)] [yes 56, no 56]
(.clash (yes 56)))))))))))))])
theorem case146Checked : Packed.check 8 13 (Packed.pack case146Context) case146Proof = true := by decide +kernel
theorem case146Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case146Context := Packed.check_sound H case146Checked



def case121Context : Context := [yes 4, yes 11, yes 21, yes 49, yes 79, yes 224, yes 230, yes 234, yes 236, yes 239, yes 241, yes 242, yes 244, yes 248, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 35, no 41, no 59, no 69, no 70, no 76, no 87, no 93, no 227, no 229, no 233, no 247, no 251, no 253]

def case121Proof : Certificate :=
(.infer (no 32) (.use (.shorter [4, 32, 224, 230, 239, 79, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 230, 239, 79, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 21, 49, 241, 224, 234, 42, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 236, 239, 79, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 244, 230, 239, 79, 11]) [
])
(.infer (no 64) (.use (.shorter [4, 64, 224, 230, 239, 79, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 21, 49, 241, 224, 234, 74, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 244, 230, 239, 79, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 230, 239, 79, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 21, 49, 241, 224, 234, 107, 11]) [
])
(.infer (no 117) (.use (.shorter [4, 21, 117, 244, 230, 239, 79, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 224, 230, 239, 79, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 230, 239, 79, 11]) [
])
(.infer (no 138) (.use (.shorter [4, 21, 49, 241, 224, 234, 138, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 236, 239, 79, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 244, 230, 239, 79, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 230, 239, 79, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 21, 49, 241, 224, 234, 171, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 21, 181, 244, 230, 239, 79, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 230, 239, 79, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 21, 49, 241, 224, 234, 203, 11]) [
])
(.infer (no 213) (.use (.shorter [4, 21, 213, 244, 230, 239, 79, 11]) [
])
(.localStep [1, 4, 16, 21, 32, 37, 49, 52] [(.bridge ⟨53, 0, 48, 4, 49, [4, 21, 49]⟩), (.bridge ⟨53, 36, 33, 4, 49, [4, 16, 49]⟩)] [yes 16, yes 37]
(.localStep [32, 37, 49, 52, 97, 100, 112, 117] [(.bridge ⟨85, 36, 116, 37, 112, [37, 49, 112]⟩)] [no 112]
(.localStep [32, 37, 49, 52, 161, 164, 176, 181] [(.bridge ⟨149, 36, 180, 37, 176, [37, 49, 176]⟩)] [no 176]
(.localStep [1, 4, 32, 37, 64, 69, 97, 100] [(.bridge ⟨101, 0, 96, 4, 97, [4, 37, 97]⟩)] [no 97]
(.localStep [1, 4, 32, 37, 128, 133, 161, 164] [(.bridge ⟨165, 0, 160, 4, 161, [4, 37, 161]⟩)] [no 161]
(.localStep [32, 49, 97, 112, 161, 176, 224, 241] [(.bridge ⟨209, 48, 160, 49, 224, [49, 241, 224]⟩)] [yes 32, no 32]
(.clash (yes 32))))))))))))))))))))))))))))))
theorem case121Checked : Packed.check 8 29 (Packed.pack case121Context) case121Proof = true := by decide +kernel
theorem case121Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case121Context := Packed.check_sound H case121Checked



def case245Context : Context := [yes 4, yes 11, yes 21, yes 117, yes 162, yes 171, yes 174, yes 182, yes 186, yes 230, yes 234, yes 242, yes 247, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 167, no 179, no 191, no 227, no 239, no 251]

def case245Proof : Certificate :=
(.infer (no 22) (.use (.shorter [4, 22, 182, 162, 171, 11]) [
])
(.infer (no 32) (.use (.shorter [4, 32, 162, 171, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 162, 171, 11]) [
])
(.infer (no 44) (.use (.shorter [4, 44, 174, 171, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 182, 162, 171, 11]) [
])
(.infer (no 55) (.use (.shorter [4, 21, 55, 182, 162, 171, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 230, 162, 171, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 230, 162, 171, 11]) [
])
(.infer (no 128) (.use (.shorter [4, 128, 162, 171, 11]) [
])
(.infer (no 134) (.use (.shorter [4, 134, 162, 171, 11]) [
])
(.infer (no 140) (.use (.shorter [4, 140, 174, 171, 11]) [
])
(.infer (no 148) (.use (.shorter [4, 148, 182, 162, 171, 11]) [
])
(.infer (no 151) (.use (.shorter [4, 21, 151, 182, 162, 171, 11]) [
])
(.infer (no 164) (.use (.shorter [4, 164, 162, 171, 11]) [
])
(.infer (no 181) (.use (.shorter [4, 21, 181, 182, 162, 171, 11]) [
])
(.infer (no 196) (.use (.shorter [4, 196, 230, 162, 171, 11]) [
])
(.localStep [35, 38, 50, 55, 162, 167, 179, 182] [(.bridge ⟨149, 39, 183, 35, 182, [35, 162, 182]⟩), (.bridge ⟨149, 39, 183, 35, 182, [35, 50, 182]⟩)] [no 35]
(.localStep [35, 38, 98, 103, 162, 167, 227, 230] [(.bridge ⟨197, 99, 163, 103, 162, [103, 230, 162]⟩), (.bridge ⟨197, 39, 163, 103, 162, [103, 98, 162]⟩)] [no 103]
(.localStep [38, 47, 55, 62, 167, 174, 182, 191] [(.bridge ⟨153, 39, 183, 47, 182, [47, 174, 182]⟩), (.bridge ⟨153, 39, 183, 47, 182, [47, 62, 182]⟩)] [no 47]
(.localStep [52, 55, 117, 118, 181, 182, 244, 247] [(.bridge ⟨195, 116, 180, 117, 182, [117, 247, 182]⟩), (.bridge ⟨195, 53, 180, 117, 182, [117, 118, 182]⟩), (.bridge ⟨195, 53, 54, 117, 182, [117, 244, 182]⟩)] [yes 118, yes 244]
(.localStep [37, 52, 100, 117, 164, 181, 229, 244] [(.bridge ⟨209, 36, 228, 37, 244, [37, 117, 244]⟩), (.bridge ⟨209, 36, 180, 37, 244, [37, 117, 244]⟩)] [no 37]
(.localStep [21, 52, 84, 117, 148, 181, 213, 244] [(.bridge ⟨225, 20, 212, 21, 244, [21, 117, 244]⟩), (.bridge ⟨225, 149, 180, 21, 244, [21, 84, 244]⟩), (.bridge ⟨225, 20, 180, 21, 244, [21, 117, 244]⟩)] [yes 84, yes 213]
(.localStep [4, 52, 84, 100, 148, 164, 196, 244] [(.bridge ⟨240, 36, 228, 4, 244, [4, 84, 244]⟩)] [yes 4, no 4]
(.clash (yes 4)))))))))))))))))))))))))
theorem case245Checked : Packed.check 7 24 (Packed.pack case245Context) case245Proof = true := by decide +kernel
theorem case245Sound {R : Red} (H : Hypotheses R 7) : ¬ Models R case245Context := Packed.check_sound H case245Checked



def case255Context : Context := [yes 4, yes 11, yes 21, yes 115, yes 117, yes 118, yes 122, yes 127, yes 137, yes 200, yes 242, yes 247, yes 248, yes 251, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 64, no 76, no 112, no 121, no 124, no 128, no 133, no 140, no 145, no 157, no 196, no 241, no 244, no 253]

def case255Proof : Certificate :=
(.infer (no 22) (.use (.shorter [4, 22, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 26) (.use (.shorter [4, 21, 117, 115, 122, 26, 11]) [
])
(.infer (no 35) (.use (.shorter [4, 21, 117, 115, 35, 11]) [
])
(.infer (no 38) (.use (.shorter [4, 38, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 42) (.use (.shorter [4, 21, 117, 115, 122, 42, 11]) [
])
(.infer (no 47) (.use (.shorter [4, 21, 117, 127, 47, 11]) [
])
(.infer (no 52) (.use (.shorter [4, 52, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 59) (.use (.shorter [4, 21, 117, 115, 59, 11]) [
])
(.infer (no 67) (.use (.shorter [4, 21, 117, 115, 67, 11]) [
])
(.infer (no 70) (.use (.shorter [4, 70, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 74) (.use (.shorter [4, 21, 117, 115, 122, 74, 11]) [
])
(.infer (no 79) (.use (.shorter [4, 21, 117, 127, 79, 11]) [
])
(.infer (no 84) (.use (.shorter [4, 84, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 91) (.use (.shorter [4, 21, 117, 115, 91, 11]) [
])
(.infer (no 100) (.use (.shorter [4, 100, 118, 122, 248, 200, 137, 11]) [
])
(.infer (no 107) (.use (.shorter [4, 21, 117, 115, 107, 11]) [
])
(.infer (no 155) (.use (.shorter [4, 21, 117, 115, 251, 155, 11]) [
])
(.infer (no 171) (.use (.shorter [4, 21, 117, 115, 251, 171, 11]) [
])
(.infer (no 185) (.use (.shorter [4, 21, 117, 115, 251, 185, 137, 11]) [
])
(.infer (no 203) (.use (.shorter [4, 21, 117, 115, 251, 203, 11]) [
])
(.infer (no 217) (.use (.shorter [4, 21, 117, 115, 251, 217, 137, 11]) [
])
(.infer (no 233) (.use (.shorter [4, 21, 117, 115, 251, 233, 137, 11]) [
])
(.localStep [4, 7, 21, 22, 37, 38, 52, 55] [(.bridge ⟨51, 6, 54, 4, 55, [4, 21, 55]⟩)] [no 55]
(.localStep [4, 7, 21, 22, 69, 70, 84, 87] [(.bridge ⟨83, 6, 86, 4, 87, [4, 21, 87]⟩)] [no 87]
(.localStep [21, 22, 52, 55, 84, 87, 117, 118] [(.bridge ⟨99, 20, 86, 21, 118, [21, 117, 118]⟩)] [yes 21, no 21]
(.clash (yes 21)))))))))))))))))))))))))))
theorem case255Checked : Packed.check 8 26 (Packed.pack case255Context) case255Proof = true := by decide +kernel
theorem case255Sound {R : Red} (H : Hypotheses R 8) : ¬ Models R case255Context := Packed.check_sound H case255Checked



def case566Context : Context := [yes 4, yes 11, yes 21, yes 52, yes 84, yes 117, yes 148, yes 171, yes 181, yes 213, yes 229, yes 239, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 37, no 69, no 100, no 133, no 164, no 196]

def case566Proof : Certificate :=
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
(.localStep [161, 167, 171, 173, 227, 229, 233, 239] [(.bridge ⟨78, 169, 225, 171, 229, [171, 239, 229]⟩), (.bridge ⟨78, 169, 165, 171, 229, [171, 227, 229]⟩), (.bridge ⟨78, 163, 165, 171, 229, [171, 233, 229]⟩)] [yes 227, yes 233]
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
theorem case566Checked : Packed.check 6 15 (Packed.pack case566Context) case566Proof = true := by decide +kernel
theorem case566Sound {R : Red} (H : Hypotheses R 6) : ¬ Models R case566Context := Packed.check_sound H case566Checked




end OddCert

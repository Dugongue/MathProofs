import OddCorpusShard22Part0
import OddCorpusShard22Part1
import OddCorpusShard22Part2
import OddCorpusShard22Part3
import OddCorpusShard22Part4
import OddCorpusShard22Part5
import OddCorpusShard22Part6

namespace OddCert

def case300Context : Context := [yes 4, yes 11, yes 21, yes 26, yes 42, yes 74, yes 117, yes 122, yes 138, yes 186, yes 218, yes 234, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 59, no 91, no 107, no 128, no 134, no 140, no 155, no 171, no 203]


def case303Context : Context := [yes 4, yes 11, yes 21, yes 26, yes 42, yes 74, yes 117, yes 122, yes 138, yes 186, yes 218, yes 234, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 31, no 59, no 91, no 107, no 128, no 134, no 140, no 155, no 171, no 203]


def case422Context : Context := [yes 4, yes 11, yes 28, yes 115, yes 117, yes 121, yes 124, yes 127, yes 138, yes 162, yes 241, yes 242, yes 247, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 32, no 38, no 112, no 118, no 122, no 128, no 134, no 140, no 152, no 158, no 164, no 244, no 248, no 254]


def case526Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case527Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case528Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case529Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case530Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case531Context : Context := [yes 4, yes 11, yes 52, yes 115, yes 117, yes 131, yes 155, yes 171, yes 179, yes 203, yes 211, yes 227, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 35, no 59, no 67, no 91, no 107, no 128]


def case589Context : Context := [yes 4, yes 11, yes 49, yes 52, yes 55, yes 115, yes 117, yes 179, yes 181, yes 194, yes 200, yes 203, yes 208, yes 218, yes 224, yes 234, yes 241, yes 242, yes 247, yes 248, no 1, no 2, no 7, no 8, no 13, no 14, no 50, no 112, no 118, no 176, no 182, no 193, no 211, no 217, no 227, no 233, no 244, no 251]


def case767Context : Context := [yes 4, yes 11, yes 19, yes 35, yes 52, yes 67, yes 115, yes 124, yes 131, yes 179, yes 211, yes 227, yes 251, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 16, no 32, no 59, no 64, no 69, no 70, no 91, no 107, no 128, no 155, no 171, no 203]


def case777Context : Context := [yes 4, yes 11, yes 37, yes 52, yes 100, yes 117, yes 164, yes 181, yes 203, yes 211, yes 213, yes 229, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 21, no 69, no 84, no 133, no 148, no 196]


def case19Root : RootCase := ⟨8,case19Context⟩

theorem case19RootSound : case19Root.Sound := fun _ h => case19Sound h


def case137Root : RootCase := ⟨8,case137Context⟩

theorem case137RootSound : case137Root.Sound := fun _ h => case137Sound h


def case165Root : RootCase := ⟨7,case165Context⟩

theorem case165RootSound : case165Root.Sound := fun _ h => case165Sound h


def case214Root : RootCase := ⟨7,case214Context⟩

theorem case214RootSound : case214Root.Sound := fun _ h => case214Sound h


def case283Root : RootCase := ⟨7,case283Context⟩

theorem case283RootSound : case283Root.Sound := fun _ h => case283Sound h


def case285Root : RootCase := ⟨7,case285Context⟩

theorem case285RootSound : case285Root.Sound := fun _ h => case285Sound h


def case298Root : RootCase := ⟨7,case298Context⟩

theorem case298RootSound : case298Root.Sound := fun _ h => case298Sound h


def case300Root : RootCase := ⟨7,case300Context⟩

theorem case300RootSound : case300Root.Sound := by
  intro R h hm
  apply case298Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case303Root : RootCase := ⟨7,case303Context⟩

theorem case303RootSound : case303Root.Sound := by
  intro R h hm
  apply case298Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case307Root : RootCase := ⟨7,case307Context⟩

theorem case307RootSound : case307Root.Sound := fun _ h => case307Sound h


def case323Root : RootCase := ⟨8,case323Context⟩

theorem case323RootSound : case323Root.Sound := fun _ h => case323Sound h


def case350Root : RootCase := ⟨7,case350Context⟩

theorem case350RootSound : case350Root.Sound := fun _ h => case350Sound h


def case352Root : RootCase := ⟨7,case352Context⟩

theorem case352RootSound : case352Root.Sound := fun _ h => case352Sound h


def case384Root : RootCase := ⟨8,case384Context⟩

theorem case384RootSound : case384Root.Sound := fun _ h => case384Sound h


def case404Root : RootCase := ⟨7,case404Context⟩

theorem case404RootSound : case404Root.Sound := fun _ h => case404Sound h


def case407Root : RootCase := ⟨8,case407Context⟩

theorem case407RootSound : case407Root.Sound := fun _ h => case407Sound h


def case422Root : RootCase := ⟨8,case422Context⟩

theorem case422RootSound : case422Root.Sound := by
  intro R h hm
  apply case407Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case489Root : RootCase := ⟨6,case489Context⟩

theorem case489RootSound : case489Root.Sound := fun _ h => case489Sound h


def case525Root : RootCase := ⟨6,case525Context⟩

theorem case525RootSound : case525Root.Sound := fun _ h => case525Sound h


def case526Root : RootCase := ⟨6,case526Context⟩

theorem case526RootSound : case526Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case527Root : RootCase := ⟨6,case527Context⟩

theorem case527RootSound : case527Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case528Root : RootCase := ⟨6,case528Context⟩

theorem case528RootSound : case528Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case529Root : RootCase := ⟨6,case529Context⟩

theorem case529RootSound : case529Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case530Root : RootCase := ⟨6,case530Context⟩

theorem case530RootSound : case530Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case531Root : RootCase := ⟨6,case531Context⟩

theorem case531RootSound : case531Root.Sound := by
  intro R h hm
  apply case525Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case552Root : RootCase := ⟨6,case552Context⟩

theorem case552RootSound : case552Root.Sound := fun _ h => case552Sound h


def case580Root : RootCase := ⟨6,case580Context⟩

theorem case580RootSound : case580Root.Sound := fun _ h => case580Sound h


def case586Root : RootCase := ⟨7,case586Context⟩

theorem case586RootSound : case586Root.Sound := fun _ h => case586Sound h


def case589Root : RootCase := ⟨7,case589Context⟩

theorem case589RootSound : case589Root.Sound := by
  intro R h hm
  apply case586Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case765Root : RootCase := ⟨7,case765Context⟩

theorem case765RootSound : case765Root.Sound := fun _ h => case765Sound h


def case767Root : RootCase := ⟨7,case767Context⟩

theorem case767RootSound : case767Root.Sound := by
  intro R h hm
  apply case765Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case777Root : RootCase := ⟨6,case777Context⟩

theorem case777RootSound : case777Root.Sound := by
  intro R h hm
  apply case552Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case885Root : RootCase := ⟨6,case885Context⟩

theorem case885RootSound : case885Root.Sound := fun _ h => case885Sound h


end OddCert

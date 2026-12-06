import OddCorpusShard27Part0
import OddCorpusShard27Part1
import OddCorpusShard27Part2
import OddCorpusShard27Part3
import OddCorpusShard27Part4
import OddCorpusShard27Part5
import OddCorpusShard27Part6

namespace OddCert

def case98Context : Context := [yes 4, yes 11, yes 16, yes 31, yes 47, yes 79, yes 112, yes 127, yes 143, yes 191, yes 223, yes 239, yes 248, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 25, no 26, no 59, no 69, no 70, no 76, no 91, no 107, no 155, no 171, no 203]


def case338Context : Context := [yes 4, yes 11, yes 28, yes 61, yes 74, yes 224, yes 227, yes 229, yes 230, yes 234, yes 241, yes 242, yes 244, yes 247, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 25, no 26, no 31, no 41, no 47, no 59, no 64, no 70, no 76, no 88, no 94, no 233, no 236, no 239, no 248, no 251, no 254]


def case634Context : Context := [yes 4, yes 11, yes 26, yes 42, yes 52, yes 74, yes 117, yes 122, yes 138, yes 186, yes 218, yes 234, yes 247, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 59, no 64, no 70, no 76, no 91, no 107, no 155, no 171, no 203]


def case645Context : Context := [yes 4, yes 11, yes 52, yes 117, yes 118, yes 124, yes 127, yes 171, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 181, no 182, no 188]


def case673Context : Context := [yes 4, yes 11, yes 52, yes 55, yes 61, yes 74, yes 117, yes 127, yes 181, yes 191, yes 218, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 62, no 64, no 70, no 76, no 118, no 124, no 182, no 188, no 244]


def case735Context : Context := [yes 4, yes 11, yes 52, yes 117, yes 118, yes 124, yes 127, yes 171, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 181, no 182, no 188]


def case753Context : Context := [yes 4, yes 11, yes 52, yes 56, yes 61, yes 121, yes 124, yes 185, yes 188, yes 193, yes 199, yes 203, yes 211, yes 213, yes 227, yes 229, yes 241, yes 247, yes 248, yes 253, no 1, no 2, no 7, no 8, no 13, no 14, no 49, no 112, no 117, no 176, no 181, no 205, no 217, no 223, no 233, no 239, no 244, no 251]


def case792Context : Context := [yes 4, yes 11, yes 16, yes 52, yes 84, yes 112, yes 148, yes 176, yes 203, yes 208, yes 224, yes 227, yes 244, no 1, no 2, no 7, no 8, no 13, no 14, no 19, no 32, no 64, no 100, no 128, no 164, no 196]


def case851Context : Context := [yes 4, yes 11, yes 52, yes 117, yes 118, yes 124, yes 127, yes 171, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 181, no 182, no 188]


def case899Context : Context := [yes 4, yes 11, yes 31, yes 47, yes 52, yes 79, yes 127, yes 143, yes 191, yes 223, yes 224, yes 227, yes 233, yes 234, yes 239, yes 241, yes 242, yes 244, yes 248, yes 251, no 1, no 2, no 7, no 8, no 13, no 14, no 59, no 91, no 107, no 133, no 134, no 140, no 155, no 171, no 203, no 229, no 230, no 236, no 247, no 253, no 254]


def case902Context : Context := [yes 4, yes 11, yes 52, yes 91, yes 127, yes 181, yes 182, yes 188, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 117, no 118, no 124]


def case907Context : Context := [yes 4, yes 11, yes 52, yes 117, yes 118, yes 124, yes 127, yes 171, yes 191, yes 244, yes 247, yes 253, yes 254, no 1, no 2, no 7, no 8, no 13, no 14, no 55, no 61, no 62, no 181, no 182, no 188]


def case17Root : RootCase := ⟨8,case17Context⟩

theorem case17RootSound : case17Root.Sound := fun _ h => case17Sound h


def case25Root : RootCase := ⟨7,case25Context⟩

theorem case25RootSound : case25Root.Sound := fun _ h => case25Sound h


def case54Root : RootCase := ⟨7,case54Context⟩

theorem case54RootSound : case54Root.Sound := fun _ h => case54Sound h


def case67Root : RootCase := ⟨7,case67Context⟩

theorem case67RootSound : case67Root.Sound := fun _ h => case67Sound h


def case95Root : RootCase := ⟨7,case95Context⟩

theorem case95RootSound : case95Root.Sound := fun _ h => case95Sound h


def case98Root : RootCase := ⟨7,case98Context⟩

theorem case98RootSound : case98Root.Sound := by
  intro R h hm
  apply case95Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case105Root : RootCase := ⟨7,case105Context⟩

theorem case105RootSound : case105Root.Sound := fun _ h => case105Sound h


def case234Root : RootCase := ⟨7,case234Context⟩

theorem case234RootSound : case234Root.Sound := fun _ h => case234Sound h


def case286Root : RootCase := ⟨7,case286Context⟩

theorem case286RootSound : case286Root.Sound := fun _ h => case286Sound h


def case332Root : RootCase := ⟨8,case332Context⟩

theorem case332RootSound : case332Root.Sound := fun _ h => case332Sound h


def case338Root : RootCase := ⟨8,case338Context⟩

theorem case338RootSound : case338Root.Sound := by
  intro R h hm
  apply case332Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case380Root : RootCase := ⟨7,case380Context⟩

theorem case380RootSound : case380Root.Sound := fun _ h => case380Sound h


def case411Root : RootCase := ⟨7,case411Context⟩

theorem case411RootSound : case411Root.Sound := fun _ h => case411Sound h


def case459Root : RootCase := ⟨6,case459Context⟩

theorem case459RootSound : case459Root.Sound := fun _ h => case459Sound h


def case608Root : RootCase := ⟨6,case608Context⟩

theorem case608RootSound : case608Root.Sound := fun _ h => case608Sound h


def case632Root : RootCase := ⟨7,case632Context⟩

theorem case632RootSound : case632Root.Sound := fun _ h => case632Sound h


def case634Root : RootCase := ⟨7,case634Context⟩

theorem case634RootSound : case634Root.Sound := by
  intro R h hm
  apply case632Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case636Root : RootCase := ⟨7,case636Context⟩

theorem case636RootSound : case636Root.Sound := fun _ h => case636Sound h


def case645Root : RootCase := ⟨6,case645Context⟩

theorem case645RootSound : case645Root.Sound := by
  intro R h hm
  apply case608Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case650Root : RootCase := ⟨6,case650Context⟩

theorem case650RootSound : case650Root.Sound := fun _ h => case650Sound h


def case673Root : RootCase := ⟨7,case673Context⟩

theorem case673RootSound : case673Root.Sound := by
  intro R h hm
  apply case636Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case725Root : RootCase := ⟨6,case725Context⟩

theorem case725RootSound : case725Root.Sound := fun _ h => case725Sound h


def case735Root : RootCase := ⟨6,case735Context⟩

theorem case735RootSound : case735Root.Sound := by
  intro R h hm
  apply case608Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case750Root : RootCase := ⟨7,case750Context⟩

theorem case750RootSound : case750Root.Sound := fun _ h => case750Sound h


def case753Root : RootCase := ⟨7,case753Context⟩

theorem case753RootSound : case753Root.Sound := by
  intro R h hm
  apply case750Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case792Root : RootCase := ⟨6,case792Context⟩

theorem case792RootSound : case792Root.Sound := by
  intro R h hm
  apply case459Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case843Root : RootCase := ⟨7,case843Context⟩

theorem case843RootSound : case843Root.Sound := fun _ h => case843Sound h


def case846Root : RootCase := ⟨6,case846Context⟩

theorem case846RootSound : case846Root.Sound := fun _ h => case846Sound h


def case851Root : RootCase := ⟨6,case851Context⟩

theorem case851RootSound : case851Root.Sound := by
  intro R h hm
  apply case608Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case882Root : RootCase := ⟨6,case882Context⟩

theorem case882RootSound : case882Root.Sound := fun _ h => case882Sound h


def case899Root : RootCase := ⟨7,case899Context⟩

theorem case899RootSound : case899Root.Sound := by
  intro R h hm
  apply case843Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case902Root : RootCase := ⟨6,case902Context⟩

theorem case902RootSound : case902Root.Sound := by
  intro R h hm
  apply case846Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


def case907Root : RootCase := ⟨6,case907Context⟩

theorem case907RootSound : case907Root.Sound := by
  intro R h hm
  apply case608Sound (h.weaken (by decide))
  exact includes_sound (by decide +kernel) hm


end OddCert

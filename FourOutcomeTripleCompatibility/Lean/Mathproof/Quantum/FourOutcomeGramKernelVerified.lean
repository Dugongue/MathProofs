import Mathproof.Quantum.FourOutcomeGramKernelCheck

/-! Kernel-only positivity checks for the parent and marginal Gram matrices. -/

namespace FourOutcomeTriple

set_option maxRecDepth 20000
set_option maxHeartbeats 0

private theorem parent_gram_check : gramCheckAll 9 zDen zData zChol = true := by
  decide +kernel

theorem parentGram_posSemidef_kernel :
    (realGram 9 zDen zData (Real.cos (Real.pi / 9))).PosSemidef :=
  realGram_psd_of_check parent_gram_check (by decide) (by decide) _
    gramCos_interval.1 gramCos_interval.2

theorem marginalPrincipal_posSemidef_kernel :
    (realGram 106 wDen wData (Real.cos (Real.pi / 9))).PosSemidef :=
  realGram_psd_of_check kernel_marginal_gram_check (by decide) (by decide) _
    gramCos_interval.1 gramCos_interval.2

#print axioms parentGram_posSemidef_kernel
#print axioms marginalPrincipal_posSemidef_kernel

end FourOutcomeTriple


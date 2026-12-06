import ElementaryGap
import PaddedAnchor
import TM2BitOracle

namespace FortnowGrochow

open Anchor

/-- A canonizer certified by a real bit-oracle transducer supplies the output
    bound at the chosen exponent. This holds for an arbitrary language oracle. -/
theorem oracle_canonizer_decides_anchor_verifier
    (V : Verifier) (A : Oracle) (e : ℕ) (he : 0 < e)
    (c : Bits → Bits) (hc : Canonical V A e c) (ht : OracleTM2.FP A c) :
    ∃ d : ℕ, 0 < d ∧ ∀ x, decideFromCanonical c d x = true ↔
      ∃ w, accept V A e x w = true := by
  obtain ⟨machine⟩ := ht
  obtain ⟨p, hp⟩ := machine.output_length
  obtain ⟨C, k, _, _, hk⟩ := TM2Length.exists_monomial_bound p
  obtain ⟨d, hd, hg⟩ := exists_padding_gap C e k 10
  refine ⟨d, hd, fun x => ?_⟩
  exact decideFromCanonical_correct V A e d C k c hc
    (fun z => (hp z).trans (hk z.length)) he hd x (hg x.length)

end FortnowGrochow

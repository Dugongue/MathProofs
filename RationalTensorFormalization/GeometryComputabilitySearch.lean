import GeometryComputability
import Search

namespace RationalTensorGeometry.Raw
open Primrec

abbrev NegativeInput := RawSystem × List RawPolynomial

def packNegative (x : NegativeInput) : SystemInput :=
  (x.1.1, x.1.2, x.2)

private theorem prim_packNegative : Primrec packNegative :=
  (fst.comp fst).pair ((snd.comp fst).pair snd)

def packProducts (x : SystemInput) : PolynomialInput :=
  (x.1, sumProducts x.1 x.2.1 x.2.2, [([], RationalTensorComputability.RationalCode.one)])

private theorem prim_packProducts : Primrec packProducts :=
  fst.pair (prim_sumProducts.pair (const ([([], RationalTensorComputability.RationalCode.one)] : RawPolynomial)))

set_option maxHeartbeats 2000000 in
/-- Proposed negative certificates have a primitive-recursive verifier over natural-number codes. -/
theorem prim_checkNegative :
    Primrec (fun x : NegativeInput ↦ checkNegative x.1 x.2) := by
  have hp : Primrec (packProducts ∘ packNegative) := prim_packProducts.comp prim_packNegative
  exact prim_equal.comp hp

/-- A single partial recursive algorithm halts precisely on geometrically impossible systems. -/
theorem re_not_geometricSolvable : REPred (fun P : RawSystem ↦ ¬ geometricSolvable P) :=
  (RationalTensorComputability.re_exists_witness prim_checkNegative.to_comp).of_eq
    (fun P ↦ (not_geometricSolvable_iff_exists_checkNegative P).symm)

end RationalTensorGeometry.Raw

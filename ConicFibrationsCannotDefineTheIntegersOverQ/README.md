# ConicFibrationsCannotDefineTheIntegersOverQ

**ℤ is not covered by a thin set together with finitely many conic-bundle solvability sets inside ℤ. So every Diophantine definition of ℤ over ℚ with two unknowns needs a genus ≥ 1 fibration, and degree ≥ 3 in its unknowns.**

## Summary

The record tables of the ℤℚ Diophantine Project give upper bounds: 20 total variables at unrestricted degree, and 129/138 for quartics. They state that no general lower bound is known. Our earlier package HasseBarrierAndUniformityForFewUnknownDefinitions gave the trivial floor of 3 total variables (one unknown never suffices). Its barrier for few-unknown definitions applies to ℚ ∖ ℤ, not to ℤ, and its Open Question 2 asked whether ℤ could be defined through finitely many conic families.

This package answers that question negatively for ℤ itself. The proof is a Chinese-remainder construction. One congruence avoids each thin piece (Jordan + Chebotarev). One congruence mod p² puts an integer at a residue of odd valuation at a ramification point of each nonconstant conic class, where the tame Hilbert symbol is −1. Constant classes either accept everything, which is impossible, or nothing. No arithmetic input beyond classical theorems is used. No preprint and no conjecture enters.

## Main theorems

* **Theorem B.** There are no finite set E, thin set T and conic bundles 𝒞_j over opens of the input line with ℤ ∖ E ⊆ T ∪ ⋃ B(𝒞_j) and every B(𝒞_j) ⊆ ℤ ∪ E. (B(𝒞) is the set of x whose fibre has a rational point.)
* **Theorem A.** ℤ is not Diophantine over ℚ with one unknown. This was already known; it is reproved here as a special case.
* **Theorem C.** If F(x, y, z) defines ℤ over ℚ, some components of {F = 0} dominating the x-line have a generic fibre that is a geometrically integral curve of geometric genus ≥ 1 with no ℚ(x)-point on the affine fibre. These components cover a non-thin set of integers.
* **Corollary D.** No F ∈ ℤ[x, y, z] of degree ≤ 2 in (y, z) defines ℤ over ℚ.
* **Corollary E.** For any number of unknowns: no dominating component has a rational section (an affine ℚ(x)-point on its generic fibre). A definition whose non-thin contributions are all conic bundles does not exist.

## Comparison with the record tables

| Regime | Their best | Ours | Status |
|:--|:--|:--|:--|
| Literal definition of ℤ in ℚ, total variables, unrestricted degree | upper bound 20 (Sun–Li 19 unknowns + input; Carbon's direct duplication) | no upper-bound change; lower-bound side: 3 total variables is possible only via a genus ≥ 1 fibration, degree ≥ 3 in the unknowns | new obstruction, written proof |
| Same, lower bound | none stated ("not a general variable lower bound") | 3 (one unknown impossible; already known) | matches, not new |
| Quartic regime | 129 / 138 | none | not attempted beyond K0 checks |
| Interpretation width | 19 | none | not improved |

No record row is beaten. This is an obstruction result.

Status: **written proof, not independently audited.**

## Open questions

1. Is ℤ Diophantine over ℚ with two unknowns? By Theorem C this needs an elliptic or genus ≥ 2 fibration whose fibres have rational points exactly over the integers, up to a thin set.
2. Extend Theorem B to quadric-surface fibres and to del Pezzo fibres of degree ≥ 5. This would show that three-unknown definitions also need genus ≥ 1 or non-rational fibres.
3. Is there a version for interpretations or models (code dimension d ≥ 2), where the codes need not be the integers themselves?

## Credits

* ℤℚ Diophantine Project contributors (S. Baranczuk, J. Brox, G. Conant, S. Farhangi, J. Freitag, E. Glazer, J. Park, C. Terry), github.com/elliotglazer/diophantine-z-q; J. Brox, github.com/JoseBrox/diophantine-z-q_improvements (record tables, 20/21-variable direct-duplication package credited there to Carbon, 16-variable partial detectors).
* Z.-W. Sun and Y. Li, "ℤ is Diophantine over ℚ with 19 unknowns", Hexagon 2612.00115. Z.-W. Sun, Hexagon 2612.00791 (ℚ ∖ ℤ with 4 unknowns).
* M. Bhargava and A. Burungale, arXiv:2611.16130.
* bbchallenge wiki, "Logical independence" (context for the record campaign).
* Classical: J.-P. Serre (thin sets, Jordan–Chebotarev avoidance; Hilbert symbols), D. K. Faddeev (residue sequence), Hasse–Minkowski.
* Our package HasseBarrierAndUniformityForFewUnknownDefinitions (one-unknown bound and the barrier for ℚ ∖ ℤ).

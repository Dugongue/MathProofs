# Obstructions for an absolute Frobenius-plus-derivation structure on Spec O_F

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN unless this
package states a complete proof. This package proves no main conjecture. It proves obstruction statements that any
construction of the reconstructed "absolute shtuka" structure (Frobenius maps φ_m and a log-derivation N with
N φ_m = m φ_m N on a self-product of Spec O_F, Hodge metric at infinity) must evade.

Context: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz
(announced, statements only; no proof released). The reconstruction being tested is in the index package
[AlpogeCommonProofReconstruction](../AlpogeCommonProofReconstruction/).

## Results

| id | statement | status |
|---|---|---|
| K1 | Ring endomorphisms of O_F lifting Frobenius at every prime exist only for F = Q; none exists at a ramified prime even locally | PROVED (Minkowski) |
| K2 | O_F has no nonzero additive derivation into a torsion-free module | PROVED (elementary) |
| K3 | θ^k F_m^* = m^k F_m^* θ^k gains k log m p-adically and loses exactly k log m at infinity; projective height unchanged. The reading "Cartier relation = global size saving" is false for standard metrics | PROVED; KILLED reading |
| K4 | No Stepanov/Weil-type bound with a scale-independent genus: ψ(x) − x = Ω_±(x^{1/2} log log log x) | PROVED from Littlewood |
| K5 | Upper bounds ψ_C(x) ≤ (|C|/|G|)x + B x^{1/2} log² x for every conjugacy class C of Gal(K/Q) imply RH for ζ, ERH for ζ_K and its subfields, and no zeros or poles of Artin L-functions of K off the critical line in the strip | PROVED (standard Landau / Bombieri twist logic) |
| K6 | An arithmetic Kodaira–Spencer inequality cannot have bounded error in the abc slope; the verbatim Nevanlinna log-derivative error does not transport | KNOWN (Stewart–Tijdeman, Masser); KILLED reading |
| K7 | With an exact trace formula, RH is equivalent to a Hodge-index inequality for the pairing; a Stepanov proof would prove it | KNOWN-IMPLICATION (Weil criterion) |
| K8 | Degree-uniform abc constants imply no Siegel zeros; the discriminant term cannot be dropped | KNOWN (Granville–Stark; Masser) |
| K9 | Buium's arithmetic Kodaira–Spencer class vanishes for CM curves at split ordinary primes | KNOWN (Buium, Serre–Tate, Deuring) |

## Known versus new

K2, K6–K9 are known facts collected as tests. K1 is an elementary consequence of Minkowski's theorem (close to
remarks of Borger on Λ-structures on rings of integers). K3, K4 (as a constraint on Riemann–Roch input) and the
use of K5 to show that the lower-bound ("twist") step of a Stepanov route needs no separate interface are, as far as
we know, new in this form, though each proof is short.

## Weakest step

The kill in K3 applies to metrics satisfying the product formula with the standard sup norm at infinity; a
construction with a genuinely different archimedean component is not excluded, and that is the precise loophole a
construction must use. Citations marked "from memory" in Proof.md (Masser 1990 exact shape; the discriminant
inversion in the Habiro ring of a number field) have not been rechecked against the sources.

## Open questions

1. Is there any metrised object over Spec Z on which the relation N φ_m = m φ_m N gives a net global saving?
2. What is the minimal growth of the effective genus forced by Littlewood-type Ω-results for Chebotarev counts
   with uniformity in d_K?
3. Can a Stepanov upper bound for non-identity classes be produced without an exact trace formula (avoiding K7)?

## Credits

L. Alpöge and coauthor (announcement and statements). Classical: Minkowski, Littlewood, Landau, Weil, Bombieri,
Stepanov, Stewart–Tijdeman, van Frankenhuysen, Masser, Granville–Stark, Buium, Serre–Tate, Deuring, Borger,
Garoufalidis–Scholze–Wheeler–Zagier, Deninger, Connes–Consani.

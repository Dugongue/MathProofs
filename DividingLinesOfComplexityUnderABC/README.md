# Dividing lines of complexity under abc: what moves and what cannot

Status: **conditional on effective abc (computable C(ε)) wherever a class drops; the rows marked "unchanged under every form of abc" are unconditional statements about why no form of abc (ineffective, effective, explicit, uniform over number fields, or the n-term generalisation) can move them. Informal, not independently audited.**

> **Correction (2026-12-08).** The rows "THUE_d, cubic Thue branch" and "BLIN_2 overall", and line 1's listing of the Pell-in-residue-class branch as unchanged-open, need updating. The Pell branch has succinct certificates unconditionally (TwoLeftUnknownBilinearSystemsAreNPComplete, `c7a092c`, Result 3; Lagarias), so it is in NP. Line 1 is a barrier to *height bounds* at signature (2, 2), not to NP-membership. The cubic branch is in NP under effective abc over Q alone (Hessian syzygy plus the Hall-type bound). BLIN_2 is NP-complete under polynomial height bounds for Thue equations of unbounded degree, a hypothesis no standard form of abc is known to supply. See CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses and ManinLawsAndAbcCorrectionsLedger.

This package crosses the abc hypothesis with three complexity laws of this repository: CompactnessIsCertificateLength (1949efd), ArchimedeanCompactnessLaw (0732197) and BooleanGadgetTransferLaw (5671756). It then draws the complete map of the Manin-programme complexity rows under abc. The class drops themselves are proved in the companion package EffectiveABCPutsHyperbolicThreeTermFamiliesInNP (ec1326f).

## Results

| # | Statement | Status |
|---|---|---|
| A | **Lacunarity law.** Under effective abc, a three-term family of hyperbolic signature has all solutions of height e^{O(n)}. It is in NP, and it is in P whenever its witness set has polynomially many members, enumerable in polynomial time, below that height. Lacunary witness sets (factorials, powers of given bases, S-units with fixed S) give P; dense ones (all integers, all perfect powers, S-units with S as input) give NP. | PROVED (from the companion's Theorem 1) |
| B | **Certificate-length law, abc instance.** Effective abc is exactly the "effective height" route of 1949efd. Every NP-membership abc gives arises from witness length; abc supplies none of the other three routes (polyhedral vertices, succinct certificates, real-size bounds) | PROVED for the rows listed; the "none of the other three" part is a statement about the mechanism |
| C | **Archimedean law under abc.** abc creates NP-membership on non-compact real loci (y² = x³ + k), so clause 1 of 0732197 acquires an arithmetic twin: either a compact real locus or a hyperbolic three-term shape gives NP. For polynomial families abc creates no drop below NP; every below-NP case it touches either is exponential-Diophantine (lacunary) or was already below NP unconditionally | PROVED (twin); OBSERVATION over the repository rows (no drop for polynomial families) |
| D | **Gadget law under abc.** A hyperbolic family is self-boxed: it is p-equivalent to its restriction to the box of radius exp(c·n). So the bounded/unbounded diagnostic of 5671756 degenerates for these families, and a type-(L) hardness (box on an easy unbounded problem) cannot occur for them at that radius | PROVED |
| E | Six lines that no form of abc crosses: signature (2, 2); four or more terms; Mordell–Weil (infinite rational points); surfaces; boxes; Σ⁰₁-completeness. A seventh line, Belyi-mediated curves, is crossed for decidability but, by the known route, only to NEXP-type witness bounds | PROVED for the six (each by an explicit infinite family or by a degree argument); ESTIMATE for the Belyi line |
| F | The complete map of repository rows under abc (table below) | summary |

## A. The lacunarity law

**Theorem A.** Assume effective abc. Let F be a family whose solutions s yield, after removal of a gcd dividing the input, a relation A + B = C to which the compression inequality applies, that is a x^p + b y^q = c with 1/p + 1/q < 1, or the multiplicative shape αu + βv = γ. Then every solution has log-height ≤ c₁ n + c₂. Let W be the witness set and N_W(T) = #{w ∈ W : h(w) ≤ T}.
1. If verification is polynomial, F ∈ NP.
2. If moreover N_W(c₁ n + c₂) ≤ poly(n) and the members of W up to that height can be listed in polynomial time, F ∈ P.

*Proof.* (1) is the companion's Theorem 1. For (2), list the candidates and verify each. ∎

| Witness set W | N_W(T) | Class under effective abc | Example |
|---|---|---|---|
| factorials n! | O(T / log T) | P | n! + A = y^m (companion Thm 3; contains Brocard) |
| powers a^x of given bases | O(T) | P (already unconditional by Laurent) | Pillai a^x − b^y = c |
| S-units, s fixed | O(T^s) | P | SUNIT with fixed S |
| S-units, S part of the input | binomial(T + s, s), superpolynomial when s ≍ n | NP | SUNIT (companion Thm 7) |
| perfect powers | ≍ e^{T/2} | NP | PPD (companion Thm 2) |
| all integers | e^T | NP | MORD, THUE_d, ELLCOND |

The law is trivial once the height bound is in hand. Its content is the dividing line it draws: **under abc the boundary between P and NP in three-term families is the lacunarity of the witness set, not anything archimedean.** It is the multiplicative analogue of the polyhedral-vertex route: few candidates, each checkable.

## B. abc is the effective-height route, and only that

CompactnessIsCertificateLength (1949efd) showed that NP-membership in this repository arises only from four certificate mechanisms: witness length, polyhedral vertices, succinct certificates (Pell's compact representations), and effective height bounds. Every NP or P result in the companion comes from the fourth. abc supplies:
- no polyhedral structure: the solution sets in question are finite subsets of curves;
- no succinct certificates: at signature (2, 2), where succinct certificates are needed (Pell), abc is vacuous (line 1 below);
- no real-size bounds: abc constrains the radical, which is a non-archimedean quantity.

So the answer to "which drops does abc cause" is exactly "the drops that a linear-in-n height bound causes". This is why every abc row lands in NP (dense witness sets) or P (lacunary ones), and why none lands in coNP: an upper bound on witness height certifies existence, never absence, unless the candidate set is polynomial.

## C. The archimedean law under abc

ArchimedeanCompactnessLaw (0732197), clause 1: a compact real locus with polynomial log-radius gives NP. Under effective abc, **Theorem C1:** the Mordell family y² = x³ + k, whose real locus is non-compact for every k, is in NP (companion Thm 4). The same holds for every family a x^p + b y^q = c of hyperbolic signature. So clause 1 has an arithmetic twin: *bounded height can come from the archimedean place (compact locus) or from the radical (abc, hyperbolic three-term shape)*. The two are independent. The ball-constrained B-systems of 0732197 are NP by the first; MORD is NP by the second; neither mechanism applies to Pell.

Clause 2 says that a uniform drop below NP needs a non-compact real locus plus a local–global mechanism (strong approximation, circle method, fibration). **Observation C2:** in every polynomial family of the repository, abc adds no drop below NP. The P results it does produce (factorials, given bases, fixed S) are exponential-Diophantine, and their mechanism is lacunarity (Theorem A), which is neither archimedean nor local–global. Pillai with given bases was already in P unconditionally. So abc does not collapse the "non-compact + local–global" requirement for polynomial problems; it opens a separate door that only exponential problems can use. Whether MORD or PPD is in P under abc is open. A positive answer would need an idea beyond height bounds, because the candidate set below the abc bound is exponential.

## D. The gadget law under abc

**Theorem D.** Under effective abc, for each hyperbolic family E (fixed (p, q), coefficients in the input) there is a computable c with E ≡_p E ∩ {solutions of height ≤ c·n}, by the identity map.

*Proof.* Every solution already lies in the box (companion Thm 1). ∎

BooleanGadgetTransferLaw splits bounded NP-hardness into (G) self-bounding gadgets transferred along retractions, where the unbounded problem is already hard, and (L) ℓ∞ boxes on a lattice coset, where the unbounded problem is in P. Theorem D says that for hyperbolic families under abc the bounded and unbounded problems coincide at radius exp(c·n). Hence any NP-hardness of such a family at that radius is automatically of type (G), and its unbounded version is equally hard. Contrast the repository's boxed problems (FeasibleManinBilinearSystems, BLIN_1 and H_0 in boxes): their boxes are imposed, the unbounded problems are Σ⁰₁-complete or in P, and abc changes neither side.

## E. Lines no form of abc crosses

**Line 1: signature (2, 2) and genus 0.** Pell x² − d y² = 1, conics and quadrics have infinitely many integer solutions whenever they have one non-trivial solution of the right type. A bound on the height of all solutions is therefore impossible, whatever is assumed. Rows unchanged: H₂ ∈ NP (TwoProductSystemsAreInNP, b2ee67a, unconditional); the Pell-in-residue-class branch of BLIN_2 (FewLeftUnknownsFeasibilityTable); quadric representation over O_K (QuadricRepresentationOverNumberRingsRealPlacesDecide, 32973d9); exponential Pell witnesses (TwoUnknownEquationsWitnessSizeByGenus, 6a25002). In the compression inequality this is σ = 1, where the exponent 1 − ησ is ≤ 0 for every η ≥ 1.

**Line 2: four or more terms.** For x³ + y³ + z³ = k (the degree-set row MapsToComplexProjectiveSpaceSumsOfPowersAndCubicForms, 40ba796) the identities (1 + 6t³)³ + (1 − 6t³)³ + (−6t²)³ = 2 and Mahler's family for k = 1 give infinitely many solutions. So no height bound exists for k = 1, 2, and no hypothesis can supply one. The Browkin–Brzeziński n-term conjecture, max ≤ C rad^{2n−5+ε} with n = 4, is consistent with these families: the k = 2 family has terms of size ≍ t⁹ and radical ≪ t⁸, and t⁹ ≤ C·t^{24+…}. Decidability of sums of three cubes stays open under every form of abc.

**Line 3: Mordell–Weil.** Rational points on genus-one curves (the QS(4) core Γ: points on a genus-one quartic in prescribed residue classes) form finitely generated groups of possibly positive rank, so they are infinite and unbounded. No implication from abc to finiteness of Sha or to computability of the rank is known, so the decidability of Γ still rests on Sha[2^∞] finite, and its complexity is unchanged.

**Line 4: surfaces.** Integral points on affine quartic del Pezzo surfaces (QS(4) core Δ) can be infinite (for instance whenever the surface contains a line defined over Z), and height bounds on surfaces would need Vojta's conjecture in dimension 2, of which abc is only the curve case P¹ ∖ {0, 1, ∞}. Unchanged.

**Line 5: imposed boxes.** FeasibleManinBilinearSystems (0eaa0f3: NP-complete in a box for every fixed B ≠ 0), BLIN_1 and H_0 in boxes, Manders–Adleman: hardness is unconditional and membership is trivial, so abc can move neither.

**Line 6: Σ⁰₁-completeness.** If a set is Σ⁰₁-complete it is undecidable in the actual world. Each form of abc is a single arithmetic statement, so assuming it cannot make the set decidable: if the statement is true the set is unchanged, and if it is false the conditional is vacuous. Rows unchanged: unbounded Manin bilinear problems (p-isomorphic to the halting set, PolynomialIsomorphismOfManinBilinearProblems, ec53b35), BLIN_r for large r, H10(Z). (The sharp barrier theorem is treated in the companion work on hierarchy and transfer.)

**Line 7 (crossed for decidability, not for NP): Belyi-mediated curves.** For a general curve of genus ≥ 2 given by a dense equation (the QS(4) core Σ, effective Siegel in genus 2–5), effective abc gives decidability via Elkies' Belyi argument. The known route, however, passes through a Belyi map whose degree is polynomial in the height of the branch points for fixed degree (Khadjavi's effective Belyi theorem), that is exponential in n. The resulting witness bound is exponential in n bits, which is NEXP-type, not NP. *Estimate; the constants of Elkies' argument have not been tracked here.* Only curves whose points feed a three-term relation directly (superelliptic in two monomials, Thue) reach NP. The announced effective Mordell theorem for dense input (row 6a25002; announced, full proof not public) would give polynomial witnesses without abc. If it holds, abc is not the bottleneck on this line.

## F. The map

| Row (repository package) | Unconditional | Under effective abc | Which line |
|---|---|---|---|
| perfect-power differences | c.e., decidability open | NP | hyperbolic, dense |
| n! + A = y^m (Brocard) | open for square A | **P** | hyperbolic, lacunary |
| Mordell curves | NEXP | NP | hyperbolic, dense |
| elliptic conductors | EXP | NP | hyperbolic (modified Szpiro) |
| THUE_d, cubic Thue branch of BLIN_2 | decidable; NP-membership open (form in the input) | NP (uniform abc over number fields) | hyperbolic over L |
| S-units, S in the input / fixed | decidable / decidable | NP / P | multiplicative, dense / lacunary |
| Pillai with given bases | P | P | lacunary (already) |
| BLIN_2 overall | NP on 6 of 8 branches | NP on 7 of 8; NP-complete iff the Pell branch has short certificates | line 1 |
| H₂ | NP, NP-hard (Las Vegas) | unchanged | line 1 |
| quadrics over O_K | NP ∩ coNP / NP-complete | unchanged | line 1 |
| three cubes, CP³ degree sets | decidability open | unchanged | line 2 |
| QS(4) Γ | decidable if Sha finite | unchanged | line 3 |
| QS(4) Δ | open | unchanged | line 4 |
| QS(4) Σ | open | decidable; NEXP-type witnesses by the known route | line 7 |
| boxed Manin, BLIN_1/H_0 in boxes | NP-complete | unchanged | line 5 |
| unbounded Manin, BLIN_r large r | Σ⁰₁-complete | unchanged | line 6 |

## Open questions

1. Is there a polynomial Diophantine family that effective abc places in P but that is not known to be in P unconditionally? (Observation C2 says the repository has none.)
2. Can the Belyi line be brought to NP, for instance from uniform abc over number fields with a linear discriminant term applied to a cover of degree polynomial in n instead of a Belyi map?
3. Under effective abc, is any dense hyperbolic family NP-hard? A positive answer would make the NP bounds of the companion package tight.
4. Is there an abc-type hypothesis on four-term relations that excludes parametric families and yields height bounds for x³ + y³ + z³ = k outside the known parametric values?

## Credits

The abc conjecture: Masser and Oesterlé; the n-term conjecture: J. Browkin and J. Brzeziński. abc ⇒ Mordell via Belyi: N. Elkies; effective Belyi: L. Khadjavi; Belyi's theorem: G. Belyi. Vojta's conjecture: P. Vojta. Parametric solutions for sums of three cubes: K. Mahler and the classical k = 2 identity. Linear forms in logarithms: A. Baker, M. Laurent. Laws crossed: CompactnessIsCertificateLength, ArchimedeanCompactnessLaw, BooleanGadgetTransferLaw (this repository); rows from FeasibleManinBilinearSystems, PolynomialIsomorphismOfManinBilinearProblems, FewLeftUnknownsFeasibilityTable, TwoProductSystemsAreInNP, QuadricRepresentationOverNumberRingsRealPlacesDecide, TwoUnknownEquationsWitnessSizeByGenus, MapsToComplexProjectiveSpaceSumsOfPowersAndCubicForms, QuadraticSystemsInFourUnknownsThreeHardCores (this repository). Announced effective Mordell: L. Alpöge (announced; full proof not public).

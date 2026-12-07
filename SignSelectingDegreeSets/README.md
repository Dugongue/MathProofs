# SignSelectingDegreeSets

**Status: written proof, not independently audited.** Informal proofs, checked by hand once. They depend on the symmetric and one-signed theorems of the folders SymmetricComputablyEnumerableDegreeSets and OneSignedComputablyEnumerableDegreeSets, which have the same status, and on the classical results cited there. The general realisation conjecture and the set Z_{≤1} remain open.

D(M,N) is the set of degrees of maps M → N between closed oriented connected manifolds of equal dimension.

## Results

| Result | Statement | Status |
|---|---|---|
| Theorem 1 | An 8-dimensional version of the residue-class square theorem: {0} ∪ {(m/n_2)d² : n_2 ∣ d − n_1, n_2 ∣ md} = D(M,N) for aspherical torus bundles over P × T² with P hyperbolic and asymmetric. | Proved (informal) |
| Corollary 2 | For m ≥ 1 and r > 0, the sets (r + mZ) ∪ (−mZ_{≥0}), (−r + mZ) ∪ mZ_{≥0} and (r + mZ) ∪ mZ are degree sets over one fixed target. The first two are *sign-selecting* (E ∩ −E = {0}) when m ∤ 2r. | Proved (informal) |
| Theorem 5 | **Sign-selection principle.** If E is one of these sets, every computably enumerable A with 0 ∈ A ⊆ E and E ∩ (−A) ⊆ A is a degree set of 8-manifolds. | Proved (informal), conditional as above |
| **Theorem A** | Let m ≥ 3 and 2ρ ≢ 0 (mod m). **Every computably enumerable A with 0 ∈ A ⊆ (ρ + mZ) ∪ mZ, whose part in mZ is symmetric or one-signed, is a mapping degree set of closed oriented 8-manifolds.** | Proved (informal), conditional as above |
| Examples | {0} ∪ (1 + 3Z); {0} ∪ {n ≡ 1 (mod 4) : \|n\| prime}; undecidable mixed-sign sets such as {0} ∪ {3k+1 : k ∈ K} ∪ {−3k−2 : k ∈ K} for K the halting set. These are not symmetric, not one-signed, not of the form R·F (R one-signed, F finite), and contain no infinite progression through 0, so they lie outside the class of Costoya–Muñoz–Valverde-Morales–Viruel. | Proved (informal) |
| Proposition 8 | Intersecting with symmetric sets cannot produce Z_{≤1}, any half-cofinite set {0} ∪ T ∪ Z_{<0}, or any A with A ∪ (−A) = Z. | Proved (informal) |
| Proposition 9 | Sums of the sets of Theorem 1 over one target never give Z_{≤1}. | Proved (informal) |
| Remark 10 | Z_{≤1} = {0,1} + Z_{≤0}: a target N with π_{n−1}(N) = 0 carrying sources with degree sets {0,1} and Z_{≤0} would realise it. | Reduction; open |
| Z_{≤1}; half-cofinite sets; union lemma | | Open |

## Method

The symmetric theorem realises S = A ∪ (−A) for every computably enumerable A ∋ 0. The intersection principle for connected sums of targets gives D = S ∩ E whenever E is realised on a second, independent summand. If E contains A and meets −A only inside A, then S ∩ E = A. So a single chiral set E selects signs for every computably enumerable subset.

The selectors come from the residue-class square theorem. Over one fixed target, sources give {rx² : x ≡ 1 (mod m)} and {−md²}. Their sum with four copies of the second is (r + mZ) ∪ (−mZ_{≥0}), by Lagrange's four-square theorem. For 2r ≢ 0 (mod m) no nonzero n has both n and −n in this set. A pinned extra circle raises the dimension from 7 to 8 to match the symmetric construction.

Two side conditions of the intersection principle need new arguments:

* Cross terms vanish. Maps from the selector's sources to the symmetric target have degree 0 because their fibre rank (3) exceeds the target's centre rank (2). In the other direction the selector's target has larger first Betti number, using an asymmetric hyperbolic 3-manifold with large b_1.
* π_1-surjective realisation follows from adding S¹ × S⁷ summands to the source.

## What it rests on

* The folders SymmetricComputablyEnumerableDegreeSets (Corollary H), OneSignedComputablyEnumerableDegreeSets (intersection principle, π_1-surjectivity lemma), UnconditionalAndChiralDegreeSets (Theorem D, asymmetric hyperbolic manifolds), PolynomialMappingDegreeSets (fibre-preservation lemma), and MappingDegreeSetObstructions (Lemma P).
* Sullivan's realisation theorem for 3-manifold cup forms (cited from memory in the earlier folders); Davis–Putnam–Robinson–Matiyasevich.
* M. Belolipetsky, A. Lubotzky, *Finite groups and hyperbolic manifolds*, Invent. Math. 162 (2005). A hyperbolic 3-manifold with trivial isometry group and arbitrarily large b_1 is read off their proof. **This is the weakest step.**
* The gluing lemma of Rong–Wang (1992) and Sun–Wang–Wu–Zheng (2012), read as stated in C. Neofytidis, arXiv 2607.26926, Lemma 3.11.
* C. Costoya, V. Muñoz, A. Viruel, arXiv 2301.13719, Lemma 3.1.
* Löh–Uschold (degree sets are computably enumerable), for the converse direction only.

## Relation to the literature

We checked arXiv 2109.13790, 2301.13719, 2303.11922, 2607.26926 and 2607.27993. Asymmetric mixed-sign infinite degree sets were already known in two forms: unions of full residue classes for spherical space-form targets (2607.26926, Example 2.11), and sums of residue-class squares (UnconditionalAndChiralDegreeSets, Corollary D2). None of the checked sources realises {0} ∪ (1 + 3Z) or any undecidable mixed-sign asymmetric set. 2607.27993 lists progressions containing 0 with only finitely many positive terms, such as Z_{≤1}, as open; they remain open here. We claim no novelty beyond this comparison.

## Credits

The intersection and sum lemmas for connected sums are due to Costoya, Muñoz and Viruel. The gluing lemma is due to Rong–Wang and Sun–Wang–Wu–Zheng. The realisation problem is due to Neofytidis–Wang–Wang. The computability bound is due to Löh–Uschold. The asymmetric hyperbolic manifolds are due to Belolipetsky–Lubotzky.

## Open questions

1. Z_{≤1}, and the half-cofinite sets {0} ∪ T ∪ Z_{<0}. Realising these with the side conditions of the intersection principle would give every computably enumerable set containing 0.
2. A union lemma, even D ∪ {0, 1} for a degree set D.
3. Sets with A ∪ (−A) = Z, e.g. {0} ∪ {odd n > 0} ∪ {even n < 0}. By Proposition 8, sign selection cannot reach them.
4. Dimensions below 8.

Files: [Proof.md](Proof.md).

# Genus-zero fibrations cannot replace Poonen's Châtelet bundle over any number field

**Status: written proof, not independently audited.** This is a negative result, a no-go theorem for one route to dimension n_K + 1. Its case "points over every K-rational value" is close to folklore. The integral-value case and the model lemma at infinity are proved in full.

## Summary

Every smooth projective undecidability result over number fields so far (Poonen 2009; the n_K + 3 and n_K + 2 packages) compactifies the H10 encoding by pulling back a fibration W → ℙ^1 along a norm pencil. That fibration has two properties:
- (P1) every fibre over the values of the pencil has a K-point;
- (P2) the fibre at ∞ has no K-point.

Poonen's fibres are Châtelet surfaces, so they cost two dimensions. Curves would cost one, and would give dimension n_K + 1. This package shows that curves of genus zero can never be used.

## Main theorem

**Theorem.** Let W → ℙ^1 be a nice surface over a number field K whose generic fibre has genus 0, and let E ⊆ 𝔸^1(K) be a set over which every fibre has a K-point.
- (a) If E contains O_{K,S} for some finite S (for ℚ: if E contains ℤ), then W → ℙ^1 has a section. In particular W_∞(K) ≠ ∅.
- (b) If E accumulates at ∞ simultaneously at every finite set of places, as the value set of every norm pencil does, then W_∞(K) ≠ ∅.

**Corollary.** No conic bundle, and for integral value sets no Severi–Brauer fibration, has properties (P1) and (P2). A Poonen-type reduction with one-dimensional fibres needs fibres of genus ≥ 1. Genus one is a question about Ш and ranks in families, which none of the 41 confirmed statements covers. Genus ≥ 2 is blocked heuristically by Bombieri–Lang plus Hilbert irreducibility.

## Proof ideas

- (a) An integral form of Harari's formal lemma. Chebotarev gives places v at which a ramification point of the conic class has a degree-one prime that is inert in the residue extension. An S-integer congruent to r + π_v modulo v² then has a fibre with no K_v-point. So the class is unramified on 𝔸^1, hence constant, hence zero.
- (b) If the class is unramified at ∞, continuity of local invariants near ∞ forces β(∞) = 0, and Hensel plus properness gives a point. If it is ramified at ∞, a relatively minimal regular model has special fibre equal to two conjugate lines, whose intersection point is rational. Blow-ups of rational points keep rational points.

## What changed

- Answers "why not conics?" for open question 1 of SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (0f7a24d) and of BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount. Dimension n_K + 1 now needs genus-one fibres or a method that does not use fibrations.
- Shows that restricting the unknowns to integers, through the sandwich form of (★) in NumberFieldCoresCharacteriseDiophantineIntegersInCharacteristicZeroFields (93d54a5), does not help.

## Open questions

1. A genus-one fibration with (P1) and (P2). This would give smooth projective K-points and the Hasse principle in dimension n_K + 1.
2. Whether norm-value sets are thin. If they are not, then Bombieri–Lang for the total space rules out genus ≥ 2 fibres of general type.

## Credits

B. Poonen (JEMS 2009); D. Harari (formal lemma, Duke 1994); J.-L. Colliot-Thélène and A. N. Skorobogatov; Q. Liu (regular fibred surfaces); Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) for (★), which defines n_K. Files: [Proof.md](Proof.md).

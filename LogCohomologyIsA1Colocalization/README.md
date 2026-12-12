# Logarithmic cohomology is A¹-colocalization

**Status: written proof, not independently audited.**

## Summary

D. Park proved that ω^♯ : MS(S) → logSH(S) is a symmetric monoidal equivalence (arXiv 2612.15717). Combined with Park's earlier comparison of logSH(k) with SH(k) (HHA 2025), this identifies, inside the non-A¹-invariant category MS(k), the motive of a proper log smooth pair with the A¹-local motive of its interior. As a consequence the logarithmic cohomology of a proper SNC pair, for *any* motivic spectrum E, is the Annala–Hoyois–Iwasa A¹-colocalization of E evaluated on the open part. This turns the remark of Annala–Hoyois–Iwasa ("Atiyah duality for motivic spectra", Remark 6.26), that the colocalization "may be interpreted as" log cohomology, into a theorem about the genuine log theory ω^♯E in logSH.

## Main theorems

Let k be a perfect field admitting resolution of singularities, E ∈ MS(k), (X, ∂X) a log smooth pair with X smooth proper and ∂X SNC, U = X − ∂X, and M(X, ∂X) ∈ MS(k) the object corresponding to Σ^∞(X, ∂X)₊ under Park's equivalence.

1. **(Any qcqs base.)** For every log smooth pair, U₊ → M(X, ∂X) is an A¹-equivalence.
2. **Log motives of proper pairs are A¹-local:** M(X, ∂X) ≅ ι(Σ^∞U₊), the A¹-localization of U₊.
3. **A¹-local spectra form a symmetric monoidal subcategory:** the inclusion ι : SH(k) → MS(k) is colimit-preserving and symmetric monoidal; the sphere of MS(k) is A¹-local, and tensor products of A¹-local spectra are A¹-local.
4. **Log cohomology = A¹-colocalization:** map_{logSH(k)}(Σ^∞(X, ∂X)₊, ω^♯E) ≅ E^♭(U), naturally in proper pairs. Hence the log E-cohomology of a proper SNC compactification is independent of the compactification, for every E ∈ MS(k), and E^♭(X) = E(X) for every smooth proper X.
5. **Residue cube:** for X projective, M(X, ∂X) ≅ tfib_I Th_{∂_I X}(N_I), so the log E-cohomology is the total cofiber of the E-cohomology of the Thom spaces of the normal bundles of the strata, and Σ^∞(X, ∂X)₊ is dualizable in logSH(k).
6. **Crystalline corollary:** the unique log extension of crystalline cohomology in logSH(k) computes Kato's log-crystalline cohomology RΓ_crys((X, ∂X)/W(k)) on projective SNC pairs (k of characteristic p admitting resolution).

## What is new, and what is not

* Not new: the identity L_{A¹} ≅ ω_♯ω^♯ and the A¹-locality of the sphere over k are in Hexagon 2612.00199v2 ((5.2) and Cor 1.2); the case ∂X = ∅ of Theorem 2 is Park's Corollary 1.2; the tcofib formula for E^♭ on 1_{A¹}-modules and the crystalline comparison for E^♭ are Annala–Hoyois–Iwasa (Prop 6.25, 6.27).
* New here: Theorem 1 over every qcqs base; the A¹-locality of M(X, ∂X) for proper log smooth pairs as an MS statement; symmetric monoidality of ι : SH(k) → MS(k); the identification of the logSH cohomology of ω^♯E with E^♭ for all E (Theorems 4 and 6), which also extends AHI's Prop 6.21 from smooth projective to smooth proper schemes under resolution; dualizability of projective SNC log motives in logSH(k) via the residue cube.
* All proofs are short given the cited inputs; the content is the identification, not new geometry.

## Open questions

* Remove resolution of singularities in characteristic p, e.g. with ℤ[1/p] coefficients, using Burghardt's A¹-locality of 1_k[1/p] (arXiv 2610.11802) and alterations.
* Describe M(X, ∂X) for non-proper pairs: it is never A¹-local when E^log distinguishes (X, ∂X) from its interior (e.g. Hodge cohomology of A¹), but it is always A¹-equivalent to U₊ (Theorem 1). Is it determined by a finite cube of Thom spectra of strata of a compactification relative to the extra boundary?
* Over a general base S: is M(X, ∂X) A¹-local for X proper smooth over S?

## Credits

D. Park (Motivic spectra are logarithmic, arXiv 2612.15717; On the log motivic stable homotopy groups, HHA 2025); T. Annala, M. Hoyois, R. Iwasa (MS, algebraic cobordism; Atiyah duality and A¹-colocalization); F. Binda, D. Park, P. A. Østvær (logarithmic motivic homotopy theory); X. Chen (arXiv 2611.39983, full faithfulness of restriction); Hexagon 2612.00199v2 (record of the AI-found proof of Park's theorem).

Files: [Proof.md](Proof.md).

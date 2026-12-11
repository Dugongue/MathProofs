# CMFieldAbelianResidueIsLocalSigns

**For a CM field K with maximal totally real subfield F, complex multiplication together with F^ab reaches all of K^ab except an explicit elementary abelian 2-group of local signs at the finite places of F. That group is infinite exactly when [F:Q] ≥ 2.**

Status: written proof, not independently audited.

## Summary

Let K be a CM field of degree 2g, F = K^+, and K^CM the field generated over K by the moduli and torsion points of all CM abelian varieties whose reflex field lies in K. This is the part of Hilbert's twelfth problem for K that Shimura–Taniyama theory answers. We compute the two Galois groups that measure the gap.

**Theorem A (Wei's theorem, new short proof via the Serre group).** Gal(K^ab/K^CM) = art_K(V), where V = { t ∈ A_{F,f}^× : N_{F/Q}(t) ∈ Q^× }. Equivalently, K^CM is the largest abelian extension of K whose Artin map factors through S^K(A_f)/S^K(Q), where S^K = T^K/T^{F,1} is the Serre group.

**Theorem B (the residue after adding F^ab).** Let M = K^CM · F^ab. Then

  Gal(K^ab/M) ≅ E/{±1},  E = { (ε_v) ∈ ∏_{v finite} {±1} : ∏_{v|p} ε_v^{[F_v:Q_p]} = η for all p, for one fixed η = ±1 }.

So K^ab is a Kummer 2-extension of K^CM · F^ab. The extension is trivial for imaginary quadratic K and infinite whenever g ≥ 2.

**Corollary C (finite level).** For a modulus 𝔪 of K, 2^{#S_F^odd − #S_Q − g} ≤ [K_𝔪 : K_𝔪 ∩ M] ≤ 2^{#S_F}. Here S_F is the set of places of F under 𝔪, S_F^odd are those of odd residue characteristic, and S_Q are the rational primes under them. The 2-defect grows linearly in the number of split primes dividing 𝔪.

## Table

| Regime | Known before | This package | Status |
|---|---|---|---|
| Imaginary quadratic K | K^CM = K^ab (classical CM) | recovered: E = {±1} | known |
| CM K, CM values only | K^CM ≠ K^ab for g ≥ 2 (Shimura 1962). Gal(K^ab/K^CM) is the transfer of a subgroup of Gal(F^ab/F) (Wei, preprint 1994) | self-contained proof of Wei's description via S^K = T^K/T^{F,1} and Hilbert 90 | reproof |
| CM K, CM values plus F^ab | the finite-level index has exponent 1 or 2 (Shimura 1962); the gap to the whole of K^ab was left open there | **exact group: Gal(K^ab/K^CM F^ab) ≅ E/{±1}**, infinite iff g ≥ 2; ray-class-level bounds | written proof |
| CM K with Dasgupta–Kakde for F | F^ab explicit p-adically (arXiv 2103.02516, arXiv 2010.00657) | K^ab = CM values · p-adic Brumer–Stark values · a 2-elementary Kummer step with group E/{±1} | named input for F^ab |

## Open questions

1. Give explicit Kummer generators in K^CM · F^ab for the quadratic subextensions of K^ab cut out by finitely supported sign characters of E.
2. Is there an archimedean analytic family (for example, values of theta functions with characteristics of level 4) whose values at CM points supply exactly the 2-residue E/{±1}?

## Credits

Shimura–Taniyama main theorem of complex multiplication (Shimura, *Abelian varieties with complex multiplication and modular functions*, 1998). G. Shimura, *On the class-fields obtained by complex multiplication of abelian varieties*, Osaka Math. J. 14 (1962), 33–44. W. Wei, *Moduli fields of CM-motives applied to Hilbert's 12th problem* (preprint, 1994). J.-P. Serre, *Abelian l-adic representations* (Serre group). C. Chevalley, *Deux théorèmes d'arithmétique* (1951). S. Dasgupta and M. Kakde, arXiv 2010.00657 and arXiv 2103.02516.

Score (self-assessed against our ranking bar): 3/10. Theorem A is known. Theorem B is a clean, explicit closing of the gap Shimura left open in 1962, but its proof is routine idelic computation.

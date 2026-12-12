# Residue sequences, Atiyah duality and cobordism across MS ≃ logSH

**Status: written proof, not independently audited.**

## Summary

Park's theorem (arXiv 2612.15717) makes ω^♯ : MS(S) → logSH(S) a symmetric monoidal equivalence for every qcqs S. This package records what that transports in each direction, with proofs: logarithmic residue (Gysin) sequences for every non-A¹-invariant motivic spectrum, Atiyah duality and ambidexterity in logSH, and the Annala–Hoyois–Iwasa cobordism package (universality, Grassmannian model, homological Conner–Floyd, Landweber exactness) in logSH. It also lists which earlier questions of Binda–Park–Østvær are now settled and by whom.

## Main theorems

1. **Residue sequences for every E ∈ MS(S).** For X ∈ SmlSm_S and a smooth center Z with SNC to ∂X there is a cofiber sequence E^log(Th(N_ZX)) → E^log(X) → E^log(Bl_ZX, ∂̃X + E_Z), functorial, where E^log is the log cohomology of the unique log extension ω^♯E. For X ∈ Sm_S the first term is E of the Annala–Hoyois–Iwasa Thom spectrum.
2. **Oriented case.** If E is oriented in the Annala–Hoyois–Iwasa sense then ω^♯E is oriented in the Binda–Park–Østvær sense, giving long exact sequences E^{p−2c,q−c}(Z) → E^{p,q}(X) → E^{log,p,q}(Bl_ZX, E_Z) → ⋯, and the projective bundle, Thom, Whitney, excess intersection and Grassmannian formulas for E^log on all log smooth pairs.
3. **Six-functor fragments in logSH.** ω^♯ commutes with f^*, with f_♯ for smooth f and with f_*. For f : X → S smooth projective, f_♯ ≅ f_*Σ^{T_f} on logSH(X), and Th_X(ξ) is dualizable in logSH(S) with dual Th_X(−ξ − T_f).
4. **Cobordism in logSH.** logMGL (≅ ω^♯MGL by BPØ) is initial among oriented homotopy commutative ring spectra, is lisse with a Grassmannian model, satisfies the homological Conner–Floyd isomorphism logMGL_{**}(F) ⊗_L ℤ[β^{±1}] ≅ KGL^log_{**}(F) for every F ∈ logSH(S), and admits Landweber-exact quotients.

## What is new versus Park / AIH / BPØ / Chen

Every theorem here is a transport of a cited theorem through Park's equivalence, and the proofs are short. What the package adds: the precise matching of Thom spaces, orientations and base change needed to transport, and statements that were not available on the receiving side before Park's theorem: residue sequences for MS theories with no separately constructed log extension, Atiyah duality and ambidexterity in logSH, and Conner–Floyd and Landweber exactness in logSH. BPØ already had ω^♯MGL ≅ logMGL and the universality of logMGL. Score is modest for this reason.

## Open questions

* Does BPØ's logKGL agree with ω^♯KGL as P¹-spectra (Bott maps included) over every regular base?
* An unstable version: describe the image of logH(S) in Nisnevich sheaves on Sm_S without log structures (BPØ, Rem. 4.0.20).
* A localization (gluing) property for MS, i.e. a non-A¹ substitute for Morel–Voevodsky localization, using the residue sequences above.

## Credits

D. Park (Motivic spectra are logarithmic; HHA 2025); T. Annala, M. Hoyois, R. Iwasa (MS, algebraic cobordism and Conner–Floyd; Atiyah duality); F. Binda, D. Park, P. A. Østvær (logarithmic motivic homotopy theory); X. Chen (arXiv 2611.39983); Hexagon 2612.00199v2.

Files: [Proof.md](Proof.md).

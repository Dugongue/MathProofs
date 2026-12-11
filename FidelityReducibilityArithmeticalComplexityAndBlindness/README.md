# Fidelity reducibility: arithmetical complexity, degree lattices, uniformity, blindness

Status: informal, not independently audited.

Companion to FidelityHierarchyOfReductionsFoundations (definitions there, §1). A fidelity-n reduction between enriched problems (X, S) → (Y, T) is a computable f with τ≤n S(x) ≃ τ≤n T(fx); pointwise, effective or natural.

## Main theorems
1. **n-equivalence of finite simplicial sets is Σ⁰₁** for every n (via an explicit decidable model of the (n+2)-skeleton of τ≤n), decidable for n ≤ 0, undecidable for every n ≥ 1 (Adian–Rabin).
2. **Spectrum characterisation.** For finite-type problems: pointwise fidelity-n reducibility ⟺ inclusion of n-spectra ⟺ effective fidelity-n reducibility. Uniformity is free at the computability level; the reduction hierarchy on finite-type problems collapses to inclusion of sets of n-types.
3. **Π⁰₂-completeness** of fidelity-n reducibility between finite-type problems, for every n ≥ 0 (Δ⁰₂ for n = −1).
4. **Degree lattices.** The fidelity-n degrees of finite-type problems form the distributive lattice L(E_n) of E_n-closed c.e. sets; level 0 is the lattice ℰ of c.e. sets; level 1 is *not* isomorphic to ℰ (the atom "simply connected" has no complement).
5. **Pointwise ≠ effective for c.e. presentations:** a problem T with S ≤^∞_pw T and S ≤^{−1}_eff T but no effective fidelity-0 reduction (recursion-theorem diagonalisation; components of c.e. graphs are not uniformly locatable).
6. **Diophantine compilation and fidelity:** MRDP is fidelity −1; Matiyasevich's single-fold conjecture is exactly what would make it fidelity 0; exponential-Diophantine compilation is fidelity 0. The Σ¹₁ compiler of D. Ganz, Hexagon 2612.00734 is fidelity −1, and a fidelity-0 upgrade must realise every cardinal in {0, 1, …, ℵ₀, 2^{ℵ₀}}.
7. **Blindness (certification–discrimination trade-off):** if membership in A is certified by a tier-n condition on a construction Φ, every tier-≤n invariant of Φ is constant on A; when the certificate forces contractibility (Andrews–Curtis: balanced presentations of the trivial group) all tiers are blind. The "true ∀x P(x) makes {x : P(x)} decidable" barrier is the n = −1 case, and generalises to every tier.

## Results table
| # | Statement | Status |
|---|---|---|
| 1.1 | E_n Σ⁰₁; decidable n ≤ 0; undecidable n ≥ 1 | PROVED |
| 2.1 | Finite type: ≤ⁿ_pw ⟺ Spec_n ⊆ ⟺ ≤ⁿ_eff | PROVED |
| 2.3 | Fidelity-n reducibility Π⁰₂-complete (n ≥ 0), Δ⁰₂ (n = −1) | PROVED |
| 2.4 | Degrees ≅ L(E_n), distributive lattice, atoms = single n-types | PROVED |
| 2.5 | Level 0 ≅ ℰ; level −1 four-element | PROVED |
| 2.6 | Level 1 ≇ level 0 | PROVED |
| 2.7 | Level n ≇ level 0 for n ≥ 2 | PROVED MODULO fixed-shape feature of the Adian–Rabin construction |
| 3.1 | Pointwise fid ∞ + effective fid −1, but not effective fid 0 | PROVED |
| 3.3 | Upper bounds Σ⁰₃ / Σ⁰₅ for c.e. presentations | PROVED (sharpness open for n ≥ 0) |
| 4.1 | Single-fold conjecture ⇒ fidelity-0 Diophantine compilation (PROVED); unconditional fid-0 compilation of the halting set (OPEN) | PROVED / OPEN |
| 4.1(c) | Exponential Diophantine compilation is fid 0 | PROVED MODULO Matiyasevich's single-fold exponential Diophantine theorem |
| 4.2 | Σ¹₁ compiler fid −1; constraints on a fid-0 upgrade | PROVED / upgrade OPEN |
| 5.1 | Tier-n refutation barrier | PROVED |
| 6.1–6.3 | Blindness; Andrews–Curtis all-tier blindness | PROVED |

## Prior art
Adian–Rabin (triviality of finitely presented groups); Whitehead and Hurewicz theorems; Matiyasevich (MRDP; single-fold exponential Diophantine representations; single-fold conjecture); Soare (c.e. sets, ℰ); ceers (computably enumerable equivalence relations); Andrews–Curtis; Whitehead group Wh(1) = 0; D. Ganz, Hexagon 2612.00734. Package AndrewsCurtisConjectureLogicalFormAndStatusOfAkThree (tier-blindness of presentation complexes, here generalised).

## Open questions
- Exact complexity of fidelity-n reducibility for c.e.-presented problems (n ≥ 0).
- Is 𝔇_1 ≅ 𝔇_∞? More generally, which levels have isomorphic degree lattices?
- A fidelity-0 version of MRDP for the halting set with an arbitrary computable instance map (weaker than single-fold).
- A fidelity-0 (branch-preserving) Σ¹₁ compiler.

## Credits
Questions arose from the analysis of the Σ¹₁ compiler of D. Ganz, Hexagon 2612.00734. Proofs here written with AI assistance.

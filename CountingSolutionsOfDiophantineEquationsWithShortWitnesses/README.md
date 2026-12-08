# Counting solutions of Diophantine equations with short witnesses

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

NP = D (Yu, hexagon 2612.00279; second proof, Lean-verified, in [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) says that every NP set is the set of x for which one fixed polynomial F(x, w) has a zero w ∈ ℕ^k with polynomially many bits. This package asks the counting question: how many such zeros are there? For a polynomial F and a polynomial p put

#D_F(x) = #{ w ∈ ℕ^k : every w_i < 2^{p(ℓ(x))}, F(x, w) = 0 },

the solution count with the witness bound of the Lean definition `InD`. Every #D_F is a #P function. We show that, conversely, every #P function is a **quotient of two such counts sharing the same "frame" factor**, and that, given the announced uniform Mordell count of L. Alpöge and coauthor, no family of curves of genus ≥ 2 can carry this counting hardness unless the polynomial hierarchy collapses to its second level.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Frame factorisation.** For every #P function f (accepting paths of a polynomial-time nondeterministic machine) there are integer polynomials F, F_1 and a polynomial p such that, for all x ≥ 1, #D_F(x) = μ(x)·f(x) and #D_{F_1}(x) = μ(x) with μ(x) ≥ 1. So f = #D_F / #D_{F_1} | PROVED from the construction of ShortProofNPEqualsD (frame/payload separation, Proof §2–4) |
| 2 | #P ⊆ FP^{#D[2]} (two queries to counts of fixed Diophantine equations), hence PH ⊆ P^{#D} (Toda). Every PP set has the form {x : #D_F(x) > 2^{q(ℓ(x))−1}·#D_{F_1}(x)}. Relative approximation of all #D functions within a factor 1+ε gives relative approximation of all #P functions within (1+ε)² | PROVED from 1 |
| 3 | In Result 1, when the machine is unambiguous on x (f(x) ∈ {0, 1}), the count #D_F(x) is 0 or the frame count μ(x): NP = D holds in a uniform-fold form, with a multiplicity that does not depend on the computation | PROVED from 1 |
| 4 | **Curves of genus ≥ 2 carry no counting hardness.** Let F(x, y, z) have two unknowns, and suppose that for every x the plane curve F(x, ·, ·) = 0 has degree ≤ δ in (y, z) and all its absolutely irreducible components have geometric genus ≥ 2. Then #D_F(x) ≤ C(δ) := δ·ack(11, δ²+6) + 2δ² for all x, and #D_F ∈ FP^{NP[⌈log₂(C(δ)+1)⌉]}, a constant number of NP queries. If such an #D_F were #P-hard under polynomial-time Turing reductions, then PH ⊆ P^{NP} | PROVED using announced `Count` (UniformMordellCountSharp.lean) + Toda. Without a uniform count only finiteness per fibre (Faltings) is known, which bounds nothing uniformly |
| 5 | Sharpness of 4 in the genus: genus-0 families have unbounded counts (Pell fibres y² − (x²−1)z² = 1 have ≍ p(ℓ(x))/log x short solutions; lines have 2^{p(ℓ(x))}). Counting hardness via Result 1 uses fibres of large dimension | PROVED (elementary) |

## Known versus new

KNOWN: Toda's theorem; Valiant's #P; that the exact solution count of a single Diophantine equation is not controlled by MRDP (single-fold representations are Matiyasevich's open problem; single-fold exponential Diophantine representations exist); NP = D (Yu). #P-completeness of counting solutions of particular bounded quadratic equations appears in the literature for non-fixed equations (coefficients in the input). A search found no counting form of NP = D for one fixed polynomial with only x as input. New here: Results 1–4.

## Weakest step

Result 1 needs every auxiliary unknown of the NP = D construction that depends on the computation ("payload") to be uniquely determined once the input-independent part ("frame") is fixed. Proof §3 checks this gadget by gadget for the construction of ShortProofNPEqualsD (§§2, 5, 6 of its README) after three modifications: work over ℕ with reduced residues, one shared frame for all inclusions, and a frame "dominator" unknown that keeps all payload unknowns inside the witness bound. The tableau-to-path bijection (§3.5) follows the README's device of writing the chosen transition into the head cell. The check is by hand against the published informal construction, not against the Lean code.

## Open questions

1. Can the frame count be made 1 (exact parsimony, #P = #D)? Or odd, giving ⊕P = ⊕D? Or polynomial-time computable?
2. Counting for two-unknown families of genus 0 and 1: is #D_F always in FP^{NP} for two unknowns (genus 0 with one place at infinity gives polynomial parametrisations, Pell type gives O(p(n)) points, genus 1 needs integral-point counts on elliptic curves of growing rank)?
3. Surfaces: does the announced uniform Bombieri–Lang count give an analogue of Result 4 off the exceptional locus?

## Credits

J. Yu (NP = D, hexagon 2612.00279). [ShortProofNPEqualsD](../ShortProofNPEqualsD/) (construction used; Lean-verified NP = D). L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (UniformMordellCountSharp.lean, clause `Count`; full proofs not yet public). S. Toda; L. Valiant; Y. Matiyasevich; G. Faltings.

Proofs: [Proof.md](Proof.md).

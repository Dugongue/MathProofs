# First Whitehead pairings of homogeneous spaces: torus quotients see exactly the positive pencils, totally real number rings

**Status.** Informal, not independently audited. Full proofs are in [Proof.md](Proof.md).

## Which problem of Manin's paper this addresses

F. Manin, *Rational homotopy type and computability*, arXiv:2007.10632v3, §8. Its examples of targets include Grassmannians, which are homogeneous spaces, and CP²#CP², which realises ℤ[i]. The paper says similar examples exist "for other number rings". The realisation question asks which bilinear maps B arise as the first obstruction pairing of homogeneous spaces G/H.

This package answers that question completely in bidegree (2,2), and gives explicit homogeneous targets for number rings. A target exists among torus quotients exactly for totally real fields. For every field it exists among quotients by T × SU(2)^δ.

Notation follows [WhiteheadPairingRealisation](../WhiteheadPairingRealisation/README.md). A symmetric B : ℤ^r × ℤ^r → ℤ^p determines its **span** S_B ⊂ Sym²((ℚ^r)*), the ℚ-span of its component quadratic forms. By Lemma 0 of that package, the ∼-class of B (with P = Q allowed independently, target in GL(ℚ)) is determined by S_B together with the lattice ℤ^r.

## Results

Throughout, G is a compact connected Lie group, H ⊂ G is a closed connected subgroup, and Y = G/H is simply connected.

**Theorem A (shape).** The minimal model of G/H is pure. So every first Whitehead pairing of G/H lives in a bidegree (a, b) with a and b even, and d = a + b − 1 is odd. In bidegree (a, a) the pairing is symmetric. Skew pairings, and pairings with an odd slot, never occur.

**Theorem B (torus quotients).** Let T ⊂ G be a torus with π₂(G/T) ⊗ ℚ ≠ 0. Then d = 3, κ = 2, and the (2,2) span S ⊂ Sym²(π₂ ⊗ ℚ)* is spanned by positive semidefinite forms and contains a positive definite form.

Conversely, let S ⊂ Sym²((ℚ^r)*) be a nonzero subspace spanned by positive semidefinite forms and containing a positive definite form. Then there are a product G = ∏_s SU(2M_s) and a torus T ⊂ G with π₂(G/T) = ℤ^r whose (2,2) first pairing has span S. So it is ∼ every symmetric B on ℤ^r with S_B = S.

**Theorem C (all symmetric pairings).** Let S ⊂ Sym²((ℚ^r)*) be any nonzero subspace, of dimension p. Then there is a compact simply connected homogeneous space G/H, with G a product of special unitary groups and H = T^r × SU(2)^p, such that:
- π₂(G/H) = ℤ^r;
- d = 3;
- the (2,2) first pairing has span S.

Together with Theorem A, this classifies the (2,2) first pairings of homogeneous spaces: they are exactly the nonzero symmetric ones, up to ∼.

**Corollary D (number rings).** Let 𝒪 be an order in a number field K of degree δ, and let μ_𝒪 be its multiplication, a symmetric map on ℤ^δ.
1. μ_𝒪 is ∼ the first pairing of some torus quotient G/T if and only if K is totally real.
   - If K is totally real, G/T can be built from SU(2M)-factors explicitly.
   - If K has a complex place, no form Tr(a x²) with a ≠ 0 is semidefinite. So no torus quotient works, whatever the lattice.
2. For every K, μ_𝒪 is ∼ the first pairing of some G/(T^δ × SU(2)^δ).
3. Explicitly:
   - **ℤ[√2]:** G/T = (SU(4) × SU(4))/T². Here T² acts by (θ₁, θ₂) ↦ (diag(e^{i(θ₁+θ₂)}, e^{iθ₂}, e^{−i(θ₁+θ₂)}, e^{−iθ₂}), diag(e^{i(θ₁−θ₂)}, e^{iθ₂}, e^{−i(θ₁−θ₂)}, e^{−iθ₂})). It is a closed, simply connected, homogeneous 28-manifold, and its extension problem in dimension ≤ 4 is equivalent to H10(ℤ[√2]).
   - **ℤ[i]:** G/H = (SU(4)³ × SU(6))/(T² × SU(2)²). It is a homogeneous 72-manifold.

**Corollary E.** Flag manifolds G/T_max of a simple G have a one-dimensional span: the Killing form, so p = 1. This is the case of Manin's Theorem 7.9. Generalised flag manifolds G/T_max of a semisimple G = ∏ G_s have span equal to the Killing forms of the factors restricted to the Cartan. That pairing is block diagonal, one block per factor, and each block has a one-dimensional span. Restricting the unknowns to one block reduces Theorem 7.9 to it.

For each target in Corollary D, the instances of Manin's Theorem 8.1 are literally systems of Hilbert's tenth problem over 𝒪, so extension into these homogeneous manifolds is undecidable, as Koymans–Pagano (arXiv:2412.01768, cited by name, not opened) and Conjecture 7.2 ([../TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md)) predict.

## Prior art and credits

- Pure Sullivan models of homogeneous spaces come from Cartan's theorem. We use it in the form of Félix–Halperin–Thomas, *Rational Homotopy Theory* (cited by name, not opened).
- Manin's §8 treats oriented Grassmannians using the minimal models of his reference [MS00]. We use none of that computation.
- The positivity dichotomy (Theorem B) and the totally real criterion (Corollary D) may be new. We know of no prior statement, but we did not do a systematic literature search.
- The general realisation by finite complexes and manifolds is in [WhiteheadPairingRealisation](../WhiteheadPairingRealisation/README.md).

## Open questions

1. Classify the first pairings of homogeneous spaces in bidegrees (a, b) with a ≠ b. These need generators coming from the semisimple part of H.
2. Determine the minimal dimension of a homogeneous space realising μ_{𝒪_K}, as a function of K.
3. Theorem B is stated up to ∼, which ignores the target lattice π₃/T. Which exact integral maps ℤ^r × ℤ^r → π₃(G/T)/T occur?

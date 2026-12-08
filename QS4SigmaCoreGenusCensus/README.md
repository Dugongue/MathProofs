# QS4SigmaCoreGenusCensus

**Status: written proof, not independently audited.** Informal mathematics. No AI-produced
input relied on. Sharpens the residual core (Σ) of `QuadraticSystemsInFourUnknownsThreeHardCores`
(Dugongue/MathProofs, commit `3fac23e`). No priority claimed over the classical inputs.

## Question

The package `QuadraticSystemsInFourUnknownsThreeHardCores` reduced QS(4) (common integer
zero of finitely many degree-≤2 integer polynomials in 4 unknowns) to three geometric
cores. The core **(Σ)** is: *does a geometrically irreducible affine curve `C ⊂ A^4` of
geometric genus `2 ≤ g ≤ 5` arising as a QS(4) component have an integer point?* — effective
Siegel in genus ≤ 5. Before attacking decidability one must know **which curves actually
occur**: their degree, genus, and gonality. This package is that census.

## Results

| Claim | Status |
|---|---|
| **Prop 1.** A (Σ)-curve has degree `d ∈ {6,7,8}`; `g ≤ π(d,4)` with maxima `π(6,4)=2, π(7,4)=3, π(8,4)=5` | PROVED (Castelnuovo + [3C] Lemma 1) |
| **Lem 2.** At least `N = h^0(I_{C̄}(2)) ≥ 3` quadrics pass through a (Σ)-curve; three in complete intersection link `C̄` to a residual of degree `8−d` | PROVED |
| **Lem 3 / Prop 4.** Liaison by `CI(2,2,2)` (adjunction twist `s=1`) pins the **arithmetic** genus: `d=6⟹p_a=2`, `d=7⟹p_a=3`, `d=8⟹p_a=5` — the Castelnuovo maxima | PROVED |
| **Thm 5 (census).** Geometric genus `g = p_a − δ` (δ = total delta-invariant). Realised `(d,g,γ)`: `(6,2,2); (7,3,{2,3}); (7,2,2); (8,5,4); (8,4,{2,3}); (8,3,{2,3}); (8,2,2)` | PROVED (containment + diagonal realised) |
| **Thm 5 / Cor 6.** The smooth degree-8 (Σ)-curve is forced to be the **canonical genus-5 complete intersection of 3 quadrics, gonality exactly 4** — no trigonal/hyperelliptic genus-5 occurs in (Σ) | PROVED (Petri) |
| **Cor 6.** Gonality stratification: `γ=2` hyperelliptic (⟹ Baker, uncond.); `γ=3` trigonal (⟹ elliptic/Chabauty); `γ=4` only the `(8,5)` canonical CI (the hard kernel) | PROVED |
| Every one of the 7 rows realised by a geometrically irreducible QS(4) component under all constraints at once | OPEN (Remark 8; diagonal is realised) |

## Method

Castelnuovo bounds the arithmetic genus of the nondegenerate curve; the Bézout/liaison
argument (three quadrics through the curve form a `(2,2,2)` complete intersection of degree
8) links the curve to a residual of complementary degree and pins the arithmetic genus to
`2,3,5`; the geometric genus then equals that minus the total delta-invariant of the
singularities. Petri's analysis of canonical genus-5 curves forces the smooth top stratum
to be the gonality-4 complete intersection.

## Consequence (why this matters for decidability)

The hard kernel of (Σ) is a **single stratum**: the smooth canonical genus-5 complete
intersection of three quadrics (`d=8, g=5, γ=4`). Every other stratum is either
hyperelliptic (`γ=2`, decided unconditionally by Baker), or has a degree-≤3 map
(`γ=3`, opening Chabauty/elliptic Chabauty under rank conditions), or has its boundary
divisor splitting into ≥2 Galois orbits (Runge). This localises exactly where an
abc / effective-Mordell input is indispensable — carried out in the companions.

## Open questions

1. Realisability of each off-diagonal row by a geometrically irreducible QS(4) component
   under all constraints simultaneously (Remark 8).
2. Finer sub-extremal strata when the liaison residual has positive arithmetic genus
   (Remark 7).

## Credits

- Castelnuovo's genus bound; Bézout/refined-Bézout (Fulton); liaison theory (Peskine–Szpiro);
  Petri's theorem on canonical curves; delta-invariant of plane/space-curve singularities.
- `QuadraticSystemsInFourUnknownsThreeHardCores` (commit `3fac23e`) and its predecessor
  `QuadraticSystemsInThreeUnknownsAreDecidable`.

See [Proof.md](Proof.md). Companion packages: `QS4SigmaCoreDecidabilityByMethod` (the
method-by-method decidable map) and `QS4SigmaCoreAbcEffectiveMordellSiegel` (the
abc ⇒ effective Mordell ⇒ (Σ) conditional theorem).

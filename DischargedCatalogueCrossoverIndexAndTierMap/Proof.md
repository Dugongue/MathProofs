# Justifications for the tier-map entries

Each item argues one changed entry of the table in README §3. Unchanged entries need no argument beyond the reason given in the table.

## 1. Two-unknown fragments over Z

A fragment HZ(d, 2) consists of the equations f(x, y) = 0 with f ∈ Z[x, y] of degree ≤ d. Decompose f into absolutely irreducible factors; this is computable. For each factor, compute the geometric genus and the number of places at infinity of its curve. The cases are:

- genus 0 with ≤ 2 places at infinity: decidable by Poulakis–Voskos and Alvanos–Bilu–Poulakis;
- every other affine curve is hyperbolic, and its integral points are bounded by the announced effective Siegel theorem (EffectiveMordellSharp, `AllDegrees.Siegel`; catalogue III.47).

So every two-unknown fragment is decidable. A decidable fragment is neither undecidable nor 1-complete, so in the two-unknown column the fragment dichotomy holds trivially, on the decidable side. The lower bound 3 ≤ ν(Z) follows. The equivalence "ν(Z) ≥ 4 iff integral points on log-special surfaces in A³ are decidable" is Result 4.1 of ThreeUnknownEquationsDecidableOutsideDegreeThree.

## 2. The Σ₃ sentence "integer points on plane curves are decidable"

Its truth is item 1 restricted to single equations. Its logical form (Σ₃: there is an index e such that φ_e is total and correct) is computed in LogicalFormOfDecidabilityQuestions. Item 1 exhibits the index explicitly.

## 3. RH as an explicit no-instance

Davis, Matiyasevich and Robinson (1976) construct a polynomial P_RH ∈ Z[x_1, …, x_n] that has no zero in N^n if and only if RH holds. The construction runs through a Π₁ form of Robin-type or Lagarias-type inequalities and MRDP. ExtendedRiemannHypothesis at F = Q is literally RH for ζ: the Dedekind zeta of Q is ζ (catalogue Part II §0). Hence P_RH = 0 has no solution, conditionally. In the instance-profile language of InstanceProfilesOfUndecidableProblems, P_RH is a no-instance of H10(N). Its unsolvability is provable in any theory that proves the announced statement and the Davis–Matiyasevich–Robinson equivalence.

## 4. Density thresholds for rational and integral distances

See RationalDistanceProblemsAndCuboidsModuloRanks, Results 1–3, 9 and 10. The geometric half is unconditional: the surface is log Calabi–Yau for two centres, of log general type from three, and of general type from four. The proof is a local computation at the circular points, where all branch lines concur; it gives an A₁ singularity for three centres and a simple elliptic singularity for four. The non-density and decision halves are conditional on the announced Bombieri–Lang and logarithmic height statements.

## 5. Why no undecidability threshold can drop (README §4)

Let P be a fragment family whose undecidability is known; it comes from an encoding of Z or of N. By Result 8 of PointsOffSpecialSubvarietiesDecidable, every such encoding needs, inside some fibre, a subvariety of dimension ≥ 2 that is not of log general type (over Z), or a subvariety that is not of general type together with positive-rank genus-one curves (over Q). The catalogue entries used in this crossover are of three kinds:

- height bounds: effective Mordell, Siegel, abc, Vojta, logarithmic heights;
- uniform counts: uniform Mordell, uniform Bombieri–Lang;
- analytic certificates: ERH, ℓ-torsion, Chebotarev bounds.

Each yields an upper bound on solution heights or counts on hyperbolic or general-type loci, or a short certificate for a Frobenius-type condition. None asserts undecidability or produces a Diophantine model of N. An undecidability threshold can drop only through a new encoding, that is, a new lower-bound statement, and the catalogue contains none. The check over the 286 entries is by inspection of their conclusion types (catalogue README, classes MATCH / MATCH VIA CHAIN). Only Büchi's problem (III.15) has an undecidability conclusion, and it concerns a different language, not a threshold of H10(Z). ∎

## Self-check

The only claim here not proved in a cited package is item 3's appeal to the Davis–Matiyasevich–Robinson polynomial. That polynomial is classical (Proc. Sympos. Pure Math. 28, 1976, §2), and its correctness does not depend on the announcement.

# Two-unknown Diophantine equations are NP-complete

**Status: written proof, not independently audited. Results marked "using announced" rest on statements announced by L. Alpöge and coauthor in December 2026 (alpo.ge/statements_only.tar.gz), whose full proofs are not yet public.**

## Question

D_2(N) is the problem: given G ∈ Z[x, y] (dense encoding, degree in unary, coefficients in binary), does G(x, y) = 0 have a solution in natural numbers? D_2(Z) asks the same for integers. Manders and Adleman (1978) proved D_2(N) NP-hard already for αx² + βy = γ. Earlier packages in this series put D_2(N) and D_2(Z) in NP on every component type except one: genus-0 components with two conjugate real places at infinity ("Pell type"), whose smallest solutions can have exponentially many digits. This package closes that gap and settles the exact complexity of D_2(N). It also records randomized NP-hardness of D_2(Z).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Pell-type components are in NP, unconditionally.** Let C be a Q-component of {G = 0} of genus 0 with two conjugate real places at infinity. Existence of a point of C in N² (or Z²) has a certificate of polynomial length: a parametrisation of C by the conic u² − Dv² = m, a residue class modulo an explicit modulus M, a choice of end of the conic, and a Lagarias certificate for one derived binary quadratic equation. Congruence conditions are absorbed by a linear substitution, sign conditions by an analysis of the four ends | PROVED (uses Lagarias 1979/2006; parametrisation heights: Lemma P, sketch) |
| 2 | Genus-0 components with one place at infinity, or with two rational or two imaginary places, have a solution of polynomial bit length whenever they have one | PROVED (Lemma P, sketch) |
| 3 | **D_2(Z) ∈ NP and D_2(N) ∈ NP.** Every remaining component type has 2g + n > 2 and is handled by the announced effective Siegel theorem, h(P) ≤ δ^(2^420)(H + 1) over Q | PROVED using announced `AllDegrees.Siegel` (EffectiveMordellSharp.lean) |
| 4 | **D_2(N) is NP-complete** | membership: Result 3; hardness KNOWN (Manders–Adleman 1978) |
| 5 | **D_2(Z) is NP-hard under zero-error randomized (Las Vegas) many-one reductions**, already for the family (2^k x + r)·y = M: subset sum maps to "M has a divisor ≡ r mod 2^k" with M a product of random primes in prescribed classes of (Z/2^k)^*. Hence D_2(Z) is NP-complete under such reductions, and D_2(Z) ∈ BPP would give NP ⊆ BPP | hardness PROVED from primes in progressions to 2-power moduli (Gallagher 1972), alternatively from the announced `ExtendedRiemannHypothesis`; the ERH-conditional random-reduction form for (px + 1)y = c is KNOWN (Adleman–Manders 1978); completeness uses Result 3 |
| 6 | **Smale's 5th problem, decision form:** whether f(x, y) = 0 has an integer solution is decidable in time 2^(s^c) with c absolute (s = degree plus coefficient length). Every hyperbolic component that has an integral point has one of polynomial height | PROVED using announced `AllDegrees.Siegel` |
| 7 | Over Z, a component of genus 0 with one place at infinity is solvable iff a system of polynomial congruences modulo one explicit modulus is solvable. So this component type alone is in NP ∩ coNP: over Z, deterministic NP-hardness cannot come from parabola-type components unless NP = coNP | PROVED (sketch) |

## Known versus new

KNOWN: Manders–Adleman (αx² + βy = γ over N is NP-complete); Adleman–Manders (1978 report: (px + 1)y = c and x² − 9k²y² = c over Z are complete under randomized reductions, assuming ERH); Lagarias (binary quadratic equations have succinct certificates for integer and for positive solutions); Siegel; Baker; the rational parametrisation of genus-0 curves.

NEW here, to our knowledge:
- the reduction of every Pell-type genus-0 component, of any degree, to one binary quadratic equation, with congruences and signs handled exactly (Result 1);
- with the announced Siegel bound, D_2(N) is NP-complete and D_2(Z) is in NP;
- the ERH-free randomized hardness via 2-power moduli;
- the observation in Result 7.

Lagarias asked whether binary quadratic equations are NP-complete. Over N they are, by Manders–Adleman. Over Z, deterministic NP-hardness remains open, for binary quadratics and for D_2(Z).

## Weakest step

Lemma P: the parametrisation data (conic, polynomial maps, denominator c) of a genus-0 component have bit length polynomial in the degree and the coefficient length. We give the standard adjoint-curve argument (all data solve linear systems with polynomial-height algebraic coefficients), but do not write out the height bookkeeping. Result 5 also cites, without re-deriving it, a lower bound for primes in progressions modulo 2^k for x ≥ 2^(Ck); the announced ERH gives the same bound.

## Open questions

1. Is D_2(Z) NP-hard under deterministic reductions? By Result 7, hardness would have to come from ellipses, Pell-type, split-hyperbola or hyperbolic components.
2. Is D_2(N) NP-hard on hyperbolic components alone (2g + n > 2)? The Manders–Adleman instances are parabolas.
3. Number fields and S-integers: D_2(O_K), D_2(Z[1/N]) with N in the input. Siegel's announced bound covers the hyperbolic part uniformly. The Pell-type part needs compact certificates for relative norm equations.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: EffectiveMordellSharp.lean (`AllDegrees.Siegel`), ExtendedRiemannHypothesis.lean.
- K. Manders and L. Adleman (NP-completeness of αx² + βy = γ; randomized completeness of (ax + 1)y = c and x² − a²y² = c).
- J. C. Lagarias (succinct certificates for binary quadratic Diophantine equations).
- P. X. Gallagher; M. B. Barban, Yu. V. Linnik and N. G. Tshudakov (primes in progressions to prime-power modulus).
- C. L. Siegel, A. Baker, S. Smale (5th problem), M. Agrawal, N. Kayal and N. Saxena (primality), A. O. Gelfond (factor heights), J. R. Sendra and F. Winkler (parametrisation of rational curves).
- Related packages in this repository: IntegralPointsThueMahlerAndTwoUnknownComplexity, NPCertificatesForAbcDecidableEquations, RationalPointsOnHigherGenusCurvesInNP, ShortProofNPEqualsD.

Full proofs: [Proof.md](Proof.md).

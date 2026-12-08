# Binary quadratic Diophantine equations are NP-hard for every discriminant type

**Status: written proof, not independently audited; conditional results depend on statements announced without proof (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz).**

## Question

A binary quadratic Diophantine equation (BQDE) is AX² + BXY + CY² + DX + EY + F = 0. Lagarias proved that solvability in integers, and in nonnegative integers, is in NP (succinct certificates), and asked whether it is NP-complete. Over N the answer is yes, by the Manders–Adleman parabolas αx² + βy = γ. Over Z, Adleman and Manders (1978 report) proved completeness under randomized reductions, assuming ERH, for two split families ((px + 1)y = c and x² − 9k²y² = c). Here the geometry is sorted by the discriminant Δ = B² − 4AC: ellipse (Δ < 0), Pell hyperbola (Δ > 0 non-square), split hyperbola (Δ a nonzero square), parabola (Δ = 0). We ask which types carry NP-hardness over Z. The answer: every type except the parabola. The parabola type over Z is in NP ∩ coNP.

## Results

"Las Vegas hard" means: NP reduces to the problem by a many-one reduction that is always correct and runs in expected polynomial time.

| # | Statement | Status |
|---|---|---|
| 1 | **Ellipse.** SUM OF TWO SQUARES WITH RESIDUES: given n, k and r_1, r_2, is n = x² + y² with x ≡ r_1, y ≡ r_2 (mod 2^k)? Equivalently, (2^k X + r_1)² + (2^k Y + r_2)² = n, a positive-definite BQDE. It is in NP and Las Vegas NP-hard. Hence BQDE restricted to Δ < 0 is Las Vegas NP-complete | PROVED using announced `ExtendedRiemannHypothesis` (Gaussian primes in residue classes mod 2^k, through Hecke L-functions of ray class characters of Q(i)) |
| 2 | **Split hyperbola.** (2^k x + r)y = M is Las Vegas NP-hard over Z | PROVED in TwoUnknownDiophantineEquationsAreNPComplete (Gallagher, or the announced ERH); ERH-conditional random form KNOWN (Adleman–Manders) |
| 3 | **Pell hyperbola.** x² − Dy² = n with (x, y) ≡ (r_1, r_2) mod 2^k, where D = (2^k m)² + 1, is Las Vegas NP-hard. The unit group of Z[√D] is ±(2^k m + √D)^Z, and it acts on residues mod 2^k only through ±1 and ±√D. That is what lets residues carry a subset sum | sketch, using announced `ExtendedRiemannHypothesis` |
| 4 | **Parabola.** Over Z, a parabola-type BQDE is solvable iff one quadratic congruence is solvable modulo an explicit modulus. This is in NP ∩ coNP (certificate: factorisation of the modulus plus local solvability data), so it is not NP-hard unless NP = coNP. Over N it is NP-complete (Manders–Adleman) | PROVED (classical reduction, assembled) |
| 5 | Consequently BQDE over Z is NP-complete under Las Vegas reductions, already inside each of the three non-parabolic discriminant types. If BQDE over Z (or the sum of two squares with residues) is in BPP, then NP ⊆ BPP | PROVED from 1–3 and Lagarias |

## Known versus new

KNOWN: Lagarias (BQDE ∈ NP); Manders–Adleman (parabolas over N NP-complete); Adleman–Manders 1978 (split families random-complete under ERH); Cornacchia-type algorithms (sums of two squares are easy when the factorisation of n is known *and* no residue condition is imposed); Chebotarev with GRH error terms (Lagarias–Odlyzko).

NEW, to our knowledge:
- randomized NP-hardness for the ellipse type, with the natural instance "n = x² + y² with prescribed residues of x, y modulo 2^k";
- the Pell-type construction with D = (2^k m)² + 1 (sketch);
- the type-by-type picture, with the parabola isolated in NP ∩ coNP over Z.

The mechanism is the same throughout: random primes of the relevant quadratic order, chosen in prescribed residue classes modulo 2^k so that their residues are powers η^(w_i) of one element of a cyclic 2-adic group. A solution must pick, for each i, a prime or its conjugate. Its residue then reads off the subset sum Σ_{i∈I} w_i.

## Weakest step

Result 3 is a sketch: finding random elements s + t√D of prime norm in a prescribed class needs an equidistribution statement for elements (not only ideals) of a real quadratic order with a small unit. We indicate the Chebotarev/ERH argument but do not write out the box counting. In Result 1, the effective Chebotarev bound is quoted (Lagarias–Odlyzko, under GRH, which the announced ERH supplies for the ray class field).

## Open questions

1. Deterministic NP-hardness of any non-parabolic type (Lagarias' question for Z remains open in the deterministic sense).
2. Remove ERH from Result 1: a prime-power-conductor zero-free region for Hecke characters of Q(i), analogous to Gallagher's theorem for Dirichlet characters, would suffice.
3. Is sum of two squares *without* residue conditions, but with a size window (n = x² + y², a ≤ x ≤ b), NP-hard? It is the Gaussian analogue of "divisor in an interval".

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: ExtendedRiemannHypothesis.lean.
- J. C. Lagarias (succinct certificates; the NP-completeness question); K. Manders and L. Adleman; J. C. Lagarias and A. M. Odlyzko (effective Chebotarev); E. Hecke; P. X. Gallagher; M. Agrawal, N. Kayal and N. Saxena.
- Related packages: TwoUnknownDiophantineEquationsAreNPComplete, SUnitEquationsWithPrimesInTheInputComplexityWindow.

Full proofs: [Proof.md](Proof.md).

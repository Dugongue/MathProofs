# Random Pell-type equations on average

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

The family x² − b y² = a, with parameters (a, b) in binary, is NP-hard in the worst case (Las Vegas reductions, from the announced ExtendedRiemannHypothesis) and in NP (Lagarias). This package asks what happens for random (a, b): the density of solvable instances, generic and coarse decidability, average polynomial time, and the negative-Pell slice a = −1. Distribution: (a, b) uniform in a box {1 ≤ |a| ≤ A} × {1 ≤ b ≤ B}, M = min(A, B) → ∞. This includes the uniform n-bit encoding.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Pr[x² − by² = a solvable] ≪ (log log M)^{−1/2}: almost every instance is killed by a single small prime p with p ‖ a, p ∤ b, (b/p) = −1 | PROVED |
| 2 | Generic decidability in polynomial time: a never-wrong algorithm answers on all but a (log log M)^{−1/2} fraction, with certified "no" answers; "always no" is a coarse procedure with the same error | PROVED |
| 2.2 | Without factoring, the Jacobi symbol (b/\|a\|) = −1 certifies "no" for about half of coprime pairs | PROVED |
| 3a | Split family (bv + c)w = a: expected polynomial time given the factorisation of a, although it stays NP-hard (Las Vegas) with the factorisation given | PROVED |
| 3b | Pell family: average polynomial time given factorisations reduces to principal-ideal testing in real quadratic orders | OPEN |
| 3c | Levin average polynomial time without factorisations; strongly generic decidability | OPEN |
| 4 | Slice a = −1: Pr_b[x² − by² = −1 solvable] ≍ (log B)^{−1/2}; relative density 1 − α ≈ 0.581 among squarefree b with no prime factor ≡ 3 mod 4 | PROVED from KNOWN (Koymans–Pagano) |
| 5 | Slice a = −1 is generically decidable in polynomial time, with error measure ≪ (log log B)^{−1/2} | PROVED |
| 6 | Given the factorisation, narrow 4-rank 0 forces solvability, and Rédei's matrix computes the 4-rank in polynomial time; this decides "yes" on a set of positive relative density | PROVED from KNOWN (Rédei, Fouvry–Klüners) |
| – | Seed "the Pell family is easy on average" | confirmed for generic and coarse decidability; OPEN for Levin average-case |

Main point: worst-case hardness of the Pell family sits entirely on a set of density → 0, the locally unobstructed instances, whose density decays only like a power of log log M. Polynomial time can certify unsolvability on everything else.

## Known versus new

KNOWN and cited: Bernays and Landau densities for a fixed form; Lagarias's NP certificates; Stevenhagen's conjecture (Koymans–Pagano); Fouvry–Klüners; Rédei's 4-rank; generic-case framework (Kapovich–Myasnikov–Schupp–Shpilrain, Jockusch–Schupp); Rybalov's results on generic complexity of Diophantine problems (none of them treats this family). Not found in the literature: the uniform density bound of row 1 for the two-parameter family, the generic and coarse decidability statements (rows 2, 5), and the average-case statement for the split family.

## Weakest step

Row 6 quotes two inputs without re-deriving them: Rédei's 4-rank formula and Fouvry–Klüners's positive density of narrow 4-rank 0. Rows 1, 2 and 5 are elementary (CRT plus Mertens).

## Open questions

1. Is the density of solvable (a, b) ≍ (log M)^{−1/2} uniformly in the box?
2. Is there a strongly generic polynomial-time algorithm, or a Rybalov-type obstruction to one?
3. Average polynomial time given factorisations, i.e. average-case principal-ideal testing in real quadratic orders.
4. All 2^k-ranks in polynomial time given the factorisation, which would decide the slice a = −1 on density 1.

## Credits

E. Landau; P. Bernays; J. C. Lagarias; L. Rédei; É. Fouvry and J. Klüners; P. Koymans and C. Pagano; P. Stevenhagen; I. Kapovich, A. Myasnikov, P. Schupp and V. Shpilrain; C. Jockusch and P. Schupp; A. N. Rybalov; A. Kalai; L. Levin. Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.

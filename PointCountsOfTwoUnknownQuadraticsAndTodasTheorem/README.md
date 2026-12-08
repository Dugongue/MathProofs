# Point counts of two-unknown quadratics, and Toda's theorem in Diophantine form

Status: **written proof, not independently audited.** Informal mathematics only; nothing here is formalised.

Manders and Adleman (1978) showed that deciding whether αx² + βy = γ has a solution in natural numbers is NP-complete. This package shows that *counting* those solutions is #P-complete under parsimonious, deterministic reductions. One query to this count therefore decides the whole polynomial hierarchy. It also locates the exact (unknowns, degree) threshold for #P-hard fixed shapes, and tabulates counts by fibre type for two-unknown families.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | N(β, ν) = #{(x, z) ∈ N² : x² + βz = ν} is #P-complete under parsimonious reductions (deterministic, polynomial-time bijection with satisfying assignments) | PROVED |
| Cor 2 | PH ⊆ P^{N[1]}: every PH language is decided by a polynomial-time machine making one query to N(β, ν) | PROVED (Thm 1 + Toda 1991) |
| Cor 3 | Parity / residues mod k / thresholds / differences of N are ⊕P- / Mod_kP- / PP- / GapP-complete; counting zeros of the fixed polynomial x² + uz − v in boxes (degenerate sides allowed) is #P-complete | PROVED |
| Thm 4 | Fixed shapes: one unknown → FP; degree 1 in any fixed number of unknowns → FP (Barvinok); (2 unknowns, degree 2) → #P-complete. The threshold is sharp in both coordinates | PROVED |
| Thm 5 | #{(u, v) ∈ N² : (α − u)v = μ} = #{d \| μ : d ≤ α} is #P-hard under Las Vegas Turing reductions, even with the factorisation of μ given | PROVED (uses Baker–Harman–Pintz) |
| Table 6 | Two unknowns over N: genus 0 with one place at infinity → #P-complete; genus 0 with two places → #P-hard (Las Vegas); genus ≥ 2 → bounded counts (from announced uniform Mordell statements, earlier package); genus 1 → OPEN | as listed |
| Remark | A fixed plane curve (no parameters) has box counts in FP | sketched (classical structure of integral points) |
| — | Three-variable fixed polynomials (one-parameter families such as x² + 1 = py in a window) | OPEN |

## Known versus new

- KNOWN: NP-completeness of αx² + βy = γ over N (Manders–Adleman 1978); Toda's theorem PH ⊆ P^{#P[1]}; the 3-SAT → subset sum construction (Garey–Johnson style); Barvinok's polynomial-time lattice-point counting in fixed dimension; primes in short intervals (Baker–Harman–Pintz 2001); AKS primality.
- Not found in the literature: #P-completeness (parsimonious) of counting natural solutions of x² + βz = ν, the one-query Diophantine form of Toda's theorem, the sharp (2, 2) shape threshold, and #P-hardness of counting divisors in an interval with the factorisation given. A search found the decision results and parsimonious reductions for other problems (e.g. 3-dimensional matching), but no counting version of the Manders–Adleman problem.

## Weakest step

The sign bookkeeping in the window argument (Theorem 1, step iv), which needs s ≢ 0 mod 3; and, for Theorem 5, the use of the Baker–Harman–Pintz lower bound for the number of primes (not just existence) in short intervals.

## Open questions

1. A deterministic reduction for Theorem 5, which needs deterministic primes in short intervals.
2. Is there a #P-hard family with one parameter and two unknowns, e.g. #{x ≤ H : x² ≡ −1 mod p}?
3. Genus-1 two-unknown families over N: can their counts be #P-hard? Rank bounds give at most subexponential counts only under strong hypotheses.
4. Counts on definite binary quadratic families (ellipses), which reduce to subset sums in class groups.

## Credits

K. Manders and L. Adleman; S. Toda; L. Valiant; C. Papadimitriou and S. Zachos; S. Fenner, L. Fortnow and S. Kurtz; M. Garey and D. Johnson; A. Barvinok; R. Baker, G. Harman and J. Pintz; M. Agrawal, N. Kayal and N. Saxena; A. Lenstra, H. Lenstra and L. Lovász; C. L. Siegel. The genus ≥ 2 row relies on statements announced by L. Alpöge (December 2026, full proof not yet public).

See [Proof.md](Proof.md).

# TwoProductSystemsDecidable

**Status: informal written proofs, self-checked, not independently audited.** The main theorem (H_2 is decidable) uses an elementary new step together with classical decidability results that we quote and did not re-read: Grunewald–Segal for a single quadratic equation, and Baker–Coates for curves of genus 1. These are the same inputs as in folder MultiplicativeComplexityThresholds.

## Question

H_n asks whether a linear system over Z, together with n product constraints l·l' = l'' between integer affine forms, has an integer solution. H_1 is decidable. H_n is undecidable for large n (n ≥ 107, conditional on a preprint universal system). Folder MultiplicativeComplexityThresholds reduced H_2 to a residual cubic-surface family (★), PQT = γT² + δT + uP + vQ + d with congruence conditions, and left it OPEN.

## Results

| # | statement | status |
|---|---|---|
| Lemma 1 | A "full" H_n instance (independent arguments, all products exactly determined) reduces computably to finitely many H_{n−1} instances (shift away own-variable terms; the largest product has a bounded factor) | PROVED-informal |
| Thm 2 | **H_2 is decidable.** So the least undecidable level satisfies 3 ≤ m*(H) ≤ 107 | PROVED-informal given quoted classical results |
| Cor 3 | Full H_3 instances are decidable; hardness in H_3 needs dependent arguments or fewer exact combinations | PROVED-informal |
| Thm 4 | For (★): every solution has T = 0, or W := PQ − γT − δ = 0, or min(\|P\|,\|Q\|) ≤ (\|γ\|+1)(\|u\|+\|v\|) + √((\|γ\|+1)\|d\| + \|δ\|). This gives an explicit algorithm | PROVED-informal |
| Thm 5 | Integral points on (★) lie on explicit A¹-curves (T = 0, W = 0, P = 0, Q = 0, and lines over rational roots of the cubic E) plus a finite computable set: they are not Zariski dense | PROVED-informal |
| Kill | The random-divisor heuristic ((log N)² solutions, "like sums of three cubes") is false for (★). The analogy is withdrawn | KILLED |
| Cor 6 | The test family F_n: PQT = T² + P + Q + n, P ≡ Q ≡ T ≡ 2 (mod 5), is locally solvable iff 5 \| n, but has no solution for n ∈ {−10, −5, 5, 25, 35}. So the integral Hasse principle fails | PROVED-informal (hand table) |
| — | Whether these failures are Brauer–Manin obstructions | OPEN (partial algebraic computation, conditional) |
| Prop 7 | Q_2 strata with two binary forms in disjoint variable pairs, each split or definite: decidable. The "product × Pell" residual stays open | PROVED-informal / OPEN |
| Thm 8 | Q_2 is decidable on a generic stratum (Birch's condition N − 1 − dim W > 12, smooth V, a real condition). H_2 lies in the most degenerate stratum (dim W = 1, N = 4) | CONDITIONAL on Birch's theorem (inhomogeneous form, quoted) |
| Prop 9 | Sums of three cubes ∈ H_4 (was H_5) and ∈ Q_3; the congruent number problem ∈ H_4 and ∈ Q_3; Markoff-type equations and Mordell curves ∈ H_3 (both decidable) | PROVED-informal (reductions) |

New frontier: **H_1 and H_2 decidable; H_3 OPEN with no recognised open problem known inside it; H_4 contains sums of three cubes and the congruent number problem.**

## Method

The cubic form of (★) hides a second product. Restoring W = PQ − γT − δ turns (★) into the pair PQ = γT + W + δ, TW = uP + vQ + d. Here each product equals an affine form in the factors of the other product. If T and W are nonzero, both are at most |uP + vQ + d|, so |PQ| is bounded linearly in |P| + |Q| and one of P, Q is small. Fixing it gives a hyperbola with finitely many points. The same shift-and-bound step works for any instance whose arguments are independent (Lemma 1).

## What it rests on

- Lemma 1.6 of folder BilinearUsesAndIsotopes (reduction to bounded dimension), and the case split of folder MultiplicativeComplexityThresholds, Theorem 4(a)(b).
- Grunewald–Segal (single quadratic equation), Baker–Coates (genus 1 integral points): QUOTED.
- For Theorem 8 only: Birch's circle-method theorem (homogeneous statement re-read via Myerson, arXiv:1512.06003; inhomogeneous extension quoted).

## Credits

The residual family (★) and the test family F_n were posed in folder MultiplicativeComplexityThresholds. The map of H_2 by exact rank is from folders BilinearUsesAndIsotopes and MultiplicativeComplexityThresholds. The size argument is elementary and may well be known. We claim no priority beyond what is stated.

## Open questions

1. H_3: decide it, or find a recognised open problem inside it. Candidates are "product × Pell" systems (pq = λ(r, t), r² − 2t² = λ'(p, q)) and instances with exact rank 2.
2. Do sums of three cubes or congruent numbers fit into H_3 or Q_2?
3. Are the failures in Corollary 6 explained by a Brauer–Manin obstruction (including the transcendental part)?
4. Q_2 for four unknowns with a general pencil (affine quartic del Pezzo minus boundary): decidable?
5. The exact cost of a positivity condition (2 or 3 products), from folder MultiplicativeComplexityThresholds, still OPEN.

# MyhillCollapseForDiophantineProblems

**Status: written proof, not independently audited.**

Do the undecidable Diophantine-type problems of this series fall into different degree tiers? Mostly not. Every one of them that has a proved Σ1 upper bound is creative and computably isomorphic to the halting set (Myhill). That covers H10 over Z, O_K, Q (assuming Bhargava–Burungale, arXiv 2611.16130), Z[S⁻¹], C[z], C(t1,t2), R(t), Q((t)) and every computably presentable field between Q and Q((t)) (assuming BB), the product fragments H_n (n ≥ 99, conditional on Sun's system), degree-set membership, PL recognition, and C^ω rings on compact Nash manifolds. The real exceptions are the C⁰ and C^k function-ring problems (global, dimension ≥ 2; germs, n ≥ 3) and H10 over O(C). For these no Σ1 upper bound is known. The a priori bound is Σ¹₁.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Myhill: ≡_1 = computable isomorphism; 1-complete = creative | KNOWN |
| 1.2 | Padding lemma: a c.e. m-hard problem with a padding function is computably isomorphic to K. All our problems, fragments included, have padding (fresh unknowns with y = 0 add no products) | PROVED (elementary) |
| 1.3 | Collapse: every "1-complete" row of the table is computably isomorphic to K | PROVED |
| 2 | Placement table: 18 problems with hardness reduction, upper bound and exact level | PROVED / KNOWN / CONDITIONAL as marked |
| 3.2 | H10(C[z]) = H10(Q̄[z]); C(t1..tn) ↔ Q̄(t1..tn); R(t1..tn) ↔ R_alg(t1..tn): all c.e. | PROVED (Lefschetz/Tarski transfer) |
| 3.3 | Q((t)), Puiseux, Hahn series over Q: H10 = H10 of the henselisation, c.e. | PROVED (Ax–Kochen–Ershov) |
| 3.4 | Germs: formal = convergent = algebraic power series over Q̄ / R_alg; c.e.; also C^∞, C^ω germs | PROVED (Artin approximation + transfer) |
| 3.5 | C^ω(M), M a compact Nash manifold (S^n, T^n), and Nash rings: c.e., hence 1-complete for n ≥ 2 | PROVED, relying on Coste–Ruiz–Shiota approximation being C¹-close |
| 4.1 | Every function-ring problem is Σ¹₁ | PROVED (trivial) |
| 4.2 | Under the semialgebraic section principle SSP_k, C^k rings and C^k germs are Σ1, hence 1-complete where undecidable | CONDITIONAL on SSP_k |
| 4.3 | C⁰ germs at 0 ∈ R³: Σ1 or not? | OPEN (first problem in the stock with undetermined isomorphism type) |
| 4.4 | O(C): c.e.? Σ1-hard? No countable algebraic witness ring can work (uv = 1, u − 1 − z = z²w) | OPEN |
| 4.5 | SSP_k for all finite k | CONJECTURE (evidence: linear case, Fefferman–Kollár; bases of dimension ≤ 2 in earlier packages) |

## Update (later packages)

- The section principle is false for k = ∞: the system y² = x g², y(1) = 1 has a C^∞ solution on [−1, 1] and no Nash solution, and semialgebraic C^∞ functions are Nash (SemialgebraicSectionPrincipleScopeAndSmoothFailure). So row 4.2 and Proposition 4.2 hold for finite k only, and the entry "1-complete under (SSP)" for C^∞ global rings is withdrawn; the level of H10 over C^∞ rings is undetermined. Germs (3.4) are not affected.
- A Σ¹₁-complete problem of this kind now exists: H10 over entire functions of two variables with z₁, z₂, e^{2πiz₁}, e^{2πiz₂} in the language (AnalyticCompletenessOfDiophantineProblemsInTwoVariables). The one-variable ring O(C) of 4.4 remains open.

## Known vs new

The collapse theorems are classical (Myhill 1955; Rogers). New here: the check that each problem in the stock is c.e. and m-hard by a reduction that pads, including the fragments; the transfer propositions 3.2–3.5 stated for these rings (each is a routine combination of classical theorems); and the identification of the C⁰/C^k and O(C) problems as the places where the degree is not determined.

## Weakest step

Proposition 3.5 cites Coste–Ruiz–Shiota and needs their approximation in a C¹ topology to reparametrise. Proposition 3.4 states the degree and height bound for P(x, Y(x)) via elimination without writing it out. The function-ring hardness rows cite earlier packages, which are themselves unaudited.

## Open questions

See 4.3–4.5. The most concrete: does a semialgebraic family over a germ of R³ that has a continuous section have a semialgebraic continuous section?

## Credits

Myhill, Rogers, Soare; Artin; Ax, Kochen, Ershov; Coste, Ruiz, Shiota; Bochnak, Coste, Roy; Fefferman, Kollár; Kim, Roush; Denef; Pheidas, Videla, Shlapentokh, Eisenträger; Koymans, Pagano; Alpöge, Bhargava, Ho, Shnidman; Novikov, Boone; Löh, Uschold; Sun; Bhargava, Burungale. Earlier repository packages are named in Proof.md.

Files: Proof.md.

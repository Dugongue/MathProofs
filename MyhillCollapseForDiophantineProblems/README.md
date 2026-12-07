# MyhillCollapseForDiophantineProblems

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** See "Audit (2026-12-07)" below.

Do the undecidable Diophantine-type problems of this series fall into different degree tiers? Mostly not. Every one of them that has a proved Σ1 upper bound is creative and computably isomorphic to the halting set (Myhill). That covers H10 over Z, O_K, Q (assuming Bhargava–Burungale, arXiv 2611.16130), Z[S⁻¹], C[z], C(t1,t2), R(t), Q((t)) and every computably presentable field between Q and Q((t)) (assuming BB), the product fragments H_n (n ≥ 99, conditional on Sun's system), degree-set membership, PL recognition, and C^ω rings on compact Nash manifolds. The real exceptions are the C⁰ and C^k function-ring problems (global, dimension ≥ 2; germs, n ≥ 3) and H10 over O(C). For these no Σ1 upper bound is known. The a priori bound is Σ¹₁.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Myhill: ≡_1 = computable isomorphism; 1-complete = creative | KNOWN |
| 1.2 | Padding lemma: a c.e. m-hard problem with a padding function is computably isomorphic to K. All our problems, fragments included, have padding (fresh unknowns with y = 0 add no products). Corrected: for c.e. problems padding is redundant (m-complete c.e. ⇒ creative ⇒ 1-complete, Myhill 1955) | PROVED (elementary; CLASSICAL) |
| 1.3 | Collapse: every "1-complete" row of the table is computably isomorphic to K | PROVED |
| 2 | Placement table: 18 problems with hardness reduction, upper bound and exact level | PROVED / KNOWN / CONDITIONAL as marked |
| 3.2 | H10(C[z]) = H10(Q̄[z]); C(t1..tn) ↔ Q̄(t1..tn); R(t1..tn) ↔ R_alg(t1..tn): all c.e. | PROVED (Lefschetz/Tarski transfer) |
| 3.3 | Q((t)), Puiseux, Hahn series over Q: H10 = H10 of the henselisation, c.e. | PROVED (Ax–Kochen–Ershov) |
| 3.4 | Germs: formal = convergent = algebraic power series over Q̄ / R_alg; c.e.; also C^∞, C^ω germs | PROVED (Artin approximation + transfer) |
| 3.5 | C^ω(M), M a compact Nash manifold (S^n, T^n), and Nash rings: c.e., hence 1-complete for n ≥ 2 | VERIFIED-MODULO the Coste–Ruiz–Shiota approximation theorem in solution form (the C¹ reliance is withdrawn) |
| 4.1 | Every function-ring problem is Σ¹₁ | PROVED (trivial) |
| 4.2 | Under the semialgebraic section principle SSP_k, C^k rings and C^k germs are Σ1, hence 1-complete where undecidable | CONDITIONAL on SSP_k |
| 4.3 | C⁰ germs at 0 ∈ R³: Σ1 or not? | OPEN (first problem in the stock with undetermined isomorphism type) |
| 4.4 | O(C): c.e.? Σ1-hard? No countable algebraic witness ring can work (uv = 1, u − 1 − z = z²w) | OPEN |
| 4.5 | SSP_k for all finite k | CONJECTURE (evidence: linear case, Fefferman–Kollár; bases of dimension ≤ 2 in earlier packages) |

## Update (later packages)

- The section principle is false for k = ∞: the system y² = x g², y(1) = 1 has a C^∞ solution on [−1, 1] and no Nash solution, and semialgebraic C^∞ functions are Nash (SemialgebraicSectionPrincipleScopeAndSmoothFailure). So row 4.2 and Proposition 4.2 hold for finite k only, and the entry "1-complete under (SSP)" for C^∞ global rings is withdrawn; the level of H10 over C^∞ rings is undetermined. Germs (3.4) are not affected.
- A Σ¹₁-complete problem of this kind now exists: H10 over entire functions of two variables with z₁, z₂, e^{2πiz₁}, e^{2πiz₂} in the language (AnalyticCompletenessOfDiophantineProblemsInTwoVariables). The one-variable ring O(C) of 4.4 remains open.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. The function-ring propositions were audited jointly with a second reviewer (notes incorporated).

Problem-by-problem collapse. For every row the collapse needs only (i) a proved Σ₁ upper bound and (ii) an m-reduction from K; padding/cylinder structure is automatic for c.e. sets (Myhill 1955). So each row is exactly as strong as its two cited inputs.

| Statement | Verdict | Literature |
|---|---|---|
| 1.1 | VERIFIED-MODULO [Myhill 1955] | CLASSICAL |
| 1.2 padding lemma | VERIFIED; hypothesis redundant for c.e. P | CLASSICAL |
| 1.3 collapse | VERIFIED given the rows | CLASSICAL mechanism |
| Rows H10(Z), O_K, global function fields, PL/S^n recognition (n ≥ 5) | VERIFIED-MODULO-UNREAD [MRDP; Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman; Pheidas, Videla, Shlapentokh, Eisenträger; Novikov + Pachner moves] | KNOWN |
| Row C[z] with z | GAP-REPAIRED: hardness is Denef 1978 (unconditional); the old entry cited only the Sun-conditional fibre-dimension-11 refinement | KNOWN |
| Rows C(t1,t2), R(t1..tn) | VERIFIED-MODULO-UNREAD [Kim–Roush; Denef] + Prop 3.2 | KNOWN |
| Rows Q, Z[S⁻¹], Q((t)), fields between Q and Q((t)), H_n, Q_k | conditional as labelled (Bhargava–Burungale; Sun); hardness for non-henselian intermediate fields is a sandwich of sentences, not an interpretation | — |
| Row degree sets | VERIFIED-MODULO-UNREAD [cited realisation package; Löh–Uschold] | — |
| 3.2 | VERIFIED (re-derived: degree-bounded solutions are points of constructible sets over Q; model completeness of ACF, Tarski) | FOLKLORE-LIKELY |
| 3.3 | VERIFIED-MODULO-UNREAD [Ax–Kochen–Ershov, equicharacteristic 0] | FOLKLORE-LIKELY |
| 3.4 | VERIFIED-MODULO-UNREAD [Artin 1969]; zero test re-derived | FOLKLORE-LIKELY |
| 3.5 | VERIFIED-MODULO [Coste–Ruiz–Shiota approximation theorem, solution form, as stated in their 2004 survey; 1995 original not read]; proof step replaced, "Reliance" withdrawn | — |
| 4.1 | GAP-REPAIRED (X over R_alg; C^k(X) on singular X coded via ambient functions) | — |
| 4.2 | VERIFIED as an implication for finite k; for germs also k = ∞ (SSP_∞ true for germs by Artin); global SSP_∞ false | — |
| 4.3–4.5 | OPEN, unchanged | — |

## Known vs new

The collapse theorems are classical (Myhill 1955; Rogers). New here: the check that each problem in the stock is c.e. and m-hard by a reduction that pads, including the fragments; the transfer propositions 3.2–3.5 stated for these rings (each is a routine combination of classical theorems); and the identification of the C⁰/C^k and O(C) problems as the places where the degree is not determined.

## Weakest step

Proposition 3.5 cites Coste–Ruiz–Shiota and needs their approximation in a C¹ topology to reparametrise. Proposition 3.4 states the degree and height bound for P(x, Y(x)) via elimination without writing it out. The function-ring hardness rows cite earlier packages, which are themselves unaudited.

## Open questions

See 4.3–4.5. The most concrete: does a semialgebraic family over a germ of R³ that has a continuous section have a semialgebraic continuous section?

## Credits

Myhill, Rogers, Soare; Artin; Ax, Kochen, Ershov; Coste, Ruiz, Shiota; Bochnak, Coste, Roy; Fefferman, Kollár; Kim, Roush; Denef; Pheidas, Videla, Shlapentokh, Eisenträger; Koymans, Pagano; Alpöge, Bhargava, Ho, Shnidman; Novikov, Boone; Löh, Uschold; Sun; Bhargava, Burungale. Earlier repository packages are named in Proof.md.

Files: Proof.md.

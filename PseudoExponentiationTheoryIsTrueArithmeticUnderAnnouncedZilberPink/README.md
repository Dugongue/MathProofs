# The theory of Zilber's pseudo-exponentiation is Turing equivalent to true arithmetic, under the announced Zilber–Pink statement

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

The announced Zilber–Pink statement (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz, `ZilberPinkConjecture.lean`; full proof not yet public) contains Zilber's Conjecture on Intersections with Tori (CIT). This is entry #27 of the catalogue of conditional literature discharged by the announced statements, obtained via Gu–Huang or directly from the torus datum. Kirby and Zilber (Ann. Pure Appl. Logic 165 (2014), arXiv 1108.1075) showed the following under CIT: the class ECF of exponentially closed fields is elementary, and its first-order theory is complete and equal to T_B = Th(B_exp), the theory of Zilber's pseudo-exponential field. We ask what this gives about the decision problems of B_exp.

## Results

| # | Statement | Status |
|---|---|---|
| Prop 1 | In every exponential field F with standard kernel (kernel = ωZ, ω ≠ 0) whose exponential map is onto F^×, both Q and Z are definable by parameter-free existential formulas: x ∈ Q ⇔ ∃w,v (e^w = 1 ∧ wv = 1 ∧ e^{xw} = 1); x ∈ Z ⇔ x ∈ Q ∧ ∃t,y (e^t = 2 ∧ y = e^{xt} ∧ y ∈ Q). Hence H10(Z) ≤_m ∃Th(F), and Th(N,+,·) ≤_m Th(F). This holds for B_exp and for C_exp | KNOWN (the Q-formula is in Kirby, arXiv 1407.1068; the Z-formula is Laczkovich's for C_exp, PAMS 2003; the transfer to F is checked here) |
| Lemma 2 | For a single subvariety W, the property "depth bound N works for CIT at W" is Π₁: for each algebraic subgroup H it is a sentence of ACF₀. The same holds for the finite matrix sets in Zilber's first-order definitions of rotundity and multiplicative freeness. So 0'' computes a correct choice whenever one exists | PROVED |
| **Thm 3** | **T_B = Th(B_exp) ≡_T Th(N,+,·) = 0^(ω)** | PROVED from the announced ZilberPinkConjecture (CIT) + Kirby–Zilber Thm 1.3/Prop 5.2 + Lemma 2 |
| Thm 4 | ∃Th(B_exp) is Σ₁-hard and lies in Σ₂. An existential sentence holds in B_exp iff some rotund irreducible variety W over the algebraic closure of Q(t) maps into the solution variety and avoids the excluded set. Only the rotundity clause is not decidable | Σ₁-hard: KNOWN (Prop 1). Σ₂ upper bound: PROVED from the announced CIT + Kirby–Zilber Thm 1.5 (exponential-algebraic closedness) |
| Cor 5 | If Zilber's conjecture C_exp ≅ B_exp holds, then Th(C_exp) ≡_T 0^(ω). Equivalently, if Th(C_exp) computes 0^(ω+1), then C_exp is not isomorphic to B_exp | PROVED from Thm 3 (Zilber's conjecture itself needs Schanuel + strong exponential closedness, and is NOT discharged) |
| Rem 6 | Kirby–Zilber note that, given recursive bounds for CIT, any kernel ring R with decidable theory would yield a decidable complete theory of exponential fields. The announced statement supplies explicit Ackermann bounds on optimal subvarieties of tori. What remains is the existence of such an R, and computable first-order definitions of rotundity (Lemma 2 only gives 0'') | KNOWN-IMPLICATION (Kirby–Zilber §7 remark, not re-proved); existence of R OPEN |
| Q | Is ∃Th(B_exp) Σ₁-complete, that is, is rotundity of a variety over the algebraic closure of Q(t) decidable? What is the degree of Th(C_exp) unconditionally? | OPEN |

## Known versus new

- KNOWN: Th(B_exp) contains true arithmetic, so it is undecidable (Kirby–Zilber). Q and Z are existentially definable (Kirby; Laczkovich). Under CIT, ECF is elementary and complete with theory T_B (Kirby–Zilber). The equivalence "ECF elementary ⇔ CIT" (Kirby–Zilber Thms 1.3, 1.4).
- NEW, using the announced statement: the exact Turing degree of T_B (no upper bound was available unconditionally; without CIT, ECF is not elementary). Lemma 2, the Π₁-verification trick, which removes any need for effective CIT bounds in Thm 3. The Σ₂ upper bound for the existential theory.
- A search found no statement of the Turing degree of T_B in the literature.

## Weakest step

Thm 3 uses Kirby–Zilber's first-order expressions of the axioms (their Prop 2.2, Lemma 5.1, Prop 5.2). It needs the claim that these expressions depend only on (a) the CIT depth bound for each W and (b) the finite matrix sets in Zilber's rotundity and multiplicative-freeness definitions (Zilber 2005, Thm 3.2). We read Kirby–Zilber's text and their §7 remark ("recursive bounds for all the cases of CIT … would give a decidable complete theory"). We did not re-derive their uniform-in-parameters form of CIT. Thm 4 also relies on our check that adjoining one variable to encode an inequation preserves rotundity (Proof §4).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (`ZilberPinkConjecture.lean`); full proof not yet public. J. Kirby and B. Zilber (exponentially closed fields and CIT); B. Zilber (pseudo-exponentiation, CIT, rotundity); J. Kirby (existential definability of Q, arXiv 1407.1068); M. Laczkovich (removal of π, PAMS 131 (2003)); K. Gu and C. Huang (arXiv 2410.17755, Zilber–Pink for semiabelian varieties from mixed Shimura varieties); R. Pink; P. Habegger and J. Pila (optimal subvarieties).

Proofs: [Proof.md](Proof.md).

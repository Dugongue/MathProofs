# What the announced Zilber–Pink statement can and cannot give for Schanuel's Conjecture

**Status: NO-GO (Thms 1, 2: PROVED, unconditional) and CONDITIONAL on the announced Zilber–Pink statement (Thm 3: L. Alpöge and coauthor, December 2026, statements only, no proof public). Schanuel's Conjecture remains open; nothing here makes progress on it.** Written proof, not independently audited.

## Question

The announced Zilber–Pink statement (ZP) contains Zilber's conjecture on intersections with tori (CIT). CIT was introduced by Zilber in the model theory of complex exponentiation, and Kirby–Zilber showed that CIT is exactly what makes the axioms of pseudo-exponentiation first-order. Does ZP bring Schanuel's Conjecture (SC) any closer, and if not, what precisely is left?

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For λ > 0 let E_λ(x + iy) = exp(λx + iy). Then (C, +, ·, E_λ) is an exponential field with E_λ onto C^×, kernel exactly 2πiZ, E_λ = exp on iR, E_λ real-analytic, and E_λ(R) = R_{>0}. Every statement about the field (C, +, ·) holds in it, in particular ZP and all its consequences for algebraic varieties. For λ = log a with a > 0 algebraic, a ≠ 1, SC fails for E_λ already at n = 1 (E_λ(1) = a), and so does real SC | PROVED |
| Cor 1 | No argument that uses only (i) properties of the field C (ZP, CIT, Zilber–Pink for semiabelian or Shimura varieties, height bounds, o-minimal point counting on algebraic data), (ii) the homomorphism, surjectivity and kernel properties of exp, and (iii) continuity or real-analyticity of exp, can prove SC, or even the transcendence of e | PROVED (from Thm 1) |
| Thm 2 | The continuous homomorphisms E: C → C^× with kernel 2πiZ are exactly E = exp∘L with L an R-linear bijection of C mapping 2πi to ±2πi; the holomorphic ones are exactly exp(z) and exp(−z), and SC for exp(−z) is SC. So complex-analytic rigidity (holomorphy) is the minimal analytic input any proof of SC must use, beyond algebraic geometry | PROVED |
| Thm 3 | Under ZP (through CIT): (a) Zilber's conjecture C_exp ≅ B_exp ⇔ SC ∧ EAC; (b) assuming also SC, strong exponential-algebraic closedness ⇔ exponential-algebraic closedness for C_exp; (c) SC ⇔ ∃Th(C_exp) ⊆ ∃Th(B_exp); (d) Th(B_exp) is axiomatised by Kirby–Zilber's ECF axioms and is Turing equivalent to true arithmetic | CONDITIONAL on the announced statement. (a), (b): from Kirby–Zilber Thm 1.5 (KNOWN implication, applied). (c): ExistentialTheoriesOfComplexAndPseudoExponentiation (b9bedd9). (d): PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink (e28eb63) |
| Rem 4 | Zilber (2002): SC + CIT ⇒ uniform SC; so under ZP, SC and uniform SC are equivalent. ZP removes exactly the uniformity gap and nothing of SC itself | KNOWN implication (cited, not re-proved) |

## The gap, in one line

Under the announced statement, every model-theoretic question about complex exponentiation reduces to two analytic conjectures about the specific holomorphic function exp: SC (no unexpected solutions) and EAC (all expected solutions exist). Thm 1 shows that the first cannot follow from ZP plus any property shared by the real-analytic maps E_λ. Progress on EAC is analytic too: the known cases (Brownawell–Masser; Aslanyan–Kirby–Mantova; Mantova–Masser; Gallinaro) use Newton–Kantorovich, Rouché, or complex-geometric arguments, not unlikely intersections.

## Honesty checks

- Thm 1 shows a limit on methods, not a statement about exp. It is consistent with Lindemann–Weierstrass, Gelfond–Schneider, Baker and Nesterenko, all of which use holomorphy (auxiliary functions, Schwarz lemma, zero estimates), a property that E_λ for λ ≠ 1 lacks.
- Thm 3 contains no unconditional transcendence claim; (c) turns SC into a comparison of existential theories, which is as hard as SC.

## Open questions

1. Is there an exponential field on C with standard kernel that satisfies EAC (or even SEAC) and fails SC? This would show that ZP + EAC + algebraic properties cannot give SC. Kirby's free constructions suggest yes; we do not prove it.
2. Is (C, E_λ) exponentially-algebraically closed for generic λ? This is a real-analytic (not holomorphic) analogue of EAC.
3. Can the announced effective bounds give an effective form of weak (functional) CIT for G_a^n × G_m^n with diagonal subgroups, and so decide rotundity?

## Credits

B. Zilber (pseudo-exponentiation, CIT, uniform SC; J. London Math. Soc. 65 (2002); Ann. Pure Appl. Logic 132 (2005)). J. Kirby and B. Zilber, arXiv 1108.1075 (Thms 1.3–1.5). M. Bays and J. Kirby, arXiv 1512.04262. V. Aslanyan, survey arXiv 2403.09304. S. Eterović, arXiv 2209.12192. W. D. Brownawell and D. Masser (2017). V. Aslanyan, J. Kirby, V. Mantova, arXiv 2105.12679. V. Mantova and D. Masser, arXiv 2303.05592. F. Gallinaro, arXiv 2103.15675. J. Ax (1971). K. Gu and C. Huang, arXiv 2410.17755. L. Alpöge and coauthor, announced statements, December 2026 (statements only). Earlier packages in github.com/Dugongue/MathProofs: PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink (e28eb63), AnnouncedZilberPinkForTori (823bc41), ExistentialTheoriesOfComplexAndPseudoExponentiation (b9bedd9).

Proofs: [Proof.md](Proof.md).

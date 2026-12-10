# Existential theories of complex exponentiation and pseudo-exponentiation

**Status: PROVED (Thms 1, 2, 3(a)–(c)) and CONDITIONAL on the announced Zilber–Pink statement (Thm 3(d), Thm 4). Schanuel's Conjecture remains open. Nothing here proves or disproves any transcendence statement.** Written proof, not independently audited.

Notation: L = {+, ·, 0, 1, exp}. C_exp = (C, +, ·, exp). B = Zilber's pseudo-exponential field of cardinality continuum (exists unconditionally: Zilber 2005, with the correction of Bays–Kirby, arXiv 1512.04262). ∃Th(F) = set of existential L-sentences (no parameters) true in F. SC = Schanuel's Conjecture. EAC = Zilber's exponential-algebraic closedness conjecture for C_exp (every rotund subvariety of C^n × (C^×)^n has a point (z, e^z)). CIT = Zilber's conjecture on intersections with tori, the torus case of Zilber–Pink.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | ∃Th(C_exp) is Σ⁰₁-hard and lies in Σ⁰₂ | Σ⁰₁-hard: KNOWN (Laczkovich; Kirby). Σ⁰₂: PROVED here, unconditional |
| Thm 2 | ∃Th(B) is Σ⁰₁-hard and lies in Σ⁰₂ | PROVED, **unconditional**. This corrects the earlier package PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink (e28eb63), which listed the Σ⁰₂ bound as conditional on the announced CIT; CIT is not used |
| Thm 3(a) | SC ⇒ ∃Th(C_exp) ⊆ ∃Th(B) | PROVED (implication; SC itself open) |
| Thm 3(b) | EAC ⇒ ∃Th(B) ⊆ ∃Th(C_exp) | PROVED (implication; EAC itself open) |
| Thm 3(c) | Every existential sentence true in B that has a certificate with dominant additive projection is true in C_exp | PROVED, unconditional, from Brownawell–Masser (Prop. 2 of their 2017 paper) / Aslanyan–Kirby–Mantova (arXiv 2105.12679) |
| **Thm 3(d)** | **Under CIT: SC ⇔ ∃Th(C_exp) ⊆ ∃Th(B).** A counterexample to SC is equivalent to one existential sentence that is true in C_exp and false in B | CONDITIONAL on CIT, which is contained in the announced Zilber–Pink statement (L. Alpöge and coauthor, December 2026; statements only, no proof public) |
| Thm 4 | Under CIT: SC ∧ EAC ⇔ C_exp ≅ B, and then ∃Th(C_exp) = ∃Th(B) | CONDITIONAL on CIT (Kirby–Zilber Thm 1.5 + Zilber; see the companion package ZilberPinkCannotReachSchanuelExactGap) |

So, under the announced statement, Schanuel's Conjecture is exactly the statement that complex exponentiation solves no existential system that pseudo-exponentiation cannot solve. Both existential theories have the same arithmetical upper bound Σ⁰₂ unconditionally; Thm 3(d) does not decide which inclusion holds.

## Honesty checks

- Thm 1 and Thm 2 are bounds on the complexity of decision problems; they assert no algebraic independence. Thm 1 uses only computability of exp and standard several-complex-variables facts.
- Thm 3(c) asserts existence of solutions, consistent with the cited Brownawell–Masser theorem; it says nothing about e + π, eπ, e^e, π^e or log 2 · log 3.
- Thm 3(d) does not prove SC: it converts SC into a comparison of existential theories that is as hard as SC. For example the algebraic independence of e and π corresponds (with no CIT needed) to the falsity in C_exp of the sentences ∃w∃v (e^w = 1 ∧ wv = 1 ∧ p(w, e^1) = 0) for nonzero p ∈ Q[X, Y] (here w = 2πik, and adjoining i does not change transcendence degree); these are false in B and their truth value in C_exp is open.

## Open questions

1. Is ∃Th(C_exp) in Σ⁰₁ (equivalently, by Σ⁰₁-hardness, Σ⁰₁-complete)? The Π⁰₁ part of our certificate comes from exact vanishing at zeros that may be singular.
2. Is rotundity of a single variety over the algebraic closure of Q(t) decidable? If so, ∃Th(B) is Σ⁰₁-complete. This seems to need an effective form of weak (functional) CIT for G_a^n × G_m^n with diagonal subgroups. The announced statement concerns special (torsion) cosets, not weakly special ones, so it does not obviously give this (Mantova–Masser, arXiv 2303.05592, also note that deciding normality involves CIT-type questions).
3. Unconditionally, does ∃Th(C_exp) ⊆ ∃Th(B) or the reverse inclusion hold for any natural infinite class of sentences beyond Thm 3(c)?

## Credits

B. Zilber (pseudo-exponentiation, CIT, EAC; J. London Math. Soc. 65 (2002); Ann. Pure Appl. Logic 132 (2005)). J. Kirby and B. Zilber, Exponentially closed fields and the conjecture on intersections with tori, arXiv 1108.1075 (Prop 2.2, Lemma 2.1, Lemma 5.5, Thm 1.5 used). M. Bays and J. Kirby, arXiv 1512.04262. J. Kirby, existential definition of Q, arXiv 1407.1068. M. Laczkovich, PAMS 131 (2003). W. D. Brownawell and D. Masser, Zero estimates with moving targets, J. London Math. Soc. 95 (2017). V. Aslanyan, J. Kirby, V. Mantova, arXiv 2105.12679. V. Mantova and D. Masser, arXiv 2303.05592. V. Aslanyan, survey arXiv 2403.09304. L. A. Aizenberg and A. P. Yuzhakov (logarithmic residues in C^m). D. G. Northcott, D. Rees / Krull (dimension theory used in Lemma 1.2). L. Alpöge and coauthor, announced statements, December 2026 (statements only). Earlier packages in github.com/Dugongue/MathProofs: PseudoExponentiationTheoryIsTrueArithmeticUnderAnnouncedZilberPink (e28eb63), AnnouncedZilberPinkForTori (823bc41).

Proofs: [Proof.md](Proof.md).

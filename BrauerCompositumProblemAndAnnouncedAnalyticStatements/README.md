# BrauerCompositumProblemAndAnnouncedAnalyticStatements

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and coauthor announced (December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public) three
analytic statements: ExtendedRiemannHypothesis.lean (the Riemann hypothesis for every Dedekind zeta function),
ArtinHolomorphy.lean (Artin's conjecture: L(s, ρ) is entire for every nontrivial irreducible Galois representation of
every Galois extension of number fields), and DedekindConjecture.lean, whose second clause `Compositum` asserts that

  ζ_{K⊔M}(s) ζ_{K⊓M}(s) / (ζ_K(s) ζ_M(s)) is entire for all number fields K, M ⊂ Q̄.

This clause is R. Brauer's compositum problem (named so by K. Sato, 1985): Brauer proved it when K and M are normal
over K ⊓ M, and only special non-normal cases were known. This package works out the exact logical relations between
the three statements and proves a representation-theoretic lemma that settles Brauer's problem in new cases
unconditionally.

## Results

| # | Statement | Status |
|---|---|---|
| Lem 1 | For subgroups H₁, H₂ of a finite group G, J = H₁ ∩ H₂, H = ⟨H₁, H₂⟩, the virtual character θ = Ind_J 1 + Ind_H 1 − Ind_{H₁} 1 − Ind_{H₂} 1 is a genuine character: the multiplicity of an irreducible V is dim V^J − dim(V^{H₁} + V^{H₂}) ≥ 0; the trivial character has multiplicity 0 | PROVED (elementary) |
| Thm 2 | ArtinHolomorphy ⇒ DedekindConjecture (both clauses). So the announced Dedekind statement is redundant given the announced Artin statement | PROVED (Quotient clause: KNOWN; Compositum clause: via Lem 1, not found stated) |
| Thm 3 | Brauer's problem holds unconditionally whenever the Galois group of the Galois closure of KM over K ⊓ M is an M-group (every irreducible character monomial), in particular whenever it is supersolvable or nilpotent; more generally whenever every irreducible constituent of θ satisfies Artin's conjecture | PROVED (unconditional) |
| Thm 4 | ExtendedRiemannHypothesis ⇒ every Artin L-function L(s, ρ, L/K) is holomorphic and nonzero on {Re s > 0, Re s ≠ 1/2}, apart from the pole at s = 1 of the trivial constituent (Heilbronn-character argument) | PROVED from ExtendedRiemannHypothesis.lean (KNOWN argument: Heilbronn, Foote–Murty) |
| Cor 5 | Given ERH: Artin's conjecture, Dedekind's quotient conjecture and Brauer's problem are each equivalent to holomorphy on the critical line Re s = 1/2 alone; and ERH alone already gives the Riemann hypothesis for every Artin L-function in the sense "no zeros and no poles off the critical line in Re s > 0" | PROVED from ExtendedRiemannHypothesis.lean |
| Cor 6 | ERH + ArtinHolomorphy ⇒ every nontrivial irreducible Artin L-function is entire with all zeros in Re s > 0 on Re s = 1/2 (full GRH for Artin L-functions) | PROVED from the two announced statements |
| Tab 7 | Coverage audit of classical GRH-conditional theorems: covered by ERH alone (Hooley–Artin, Weinberger: Euclidean ⟺ PID for unit rank ≥ 1 and completeness of Euler's idoneal numbers, Lenstra's S-Euclidean rings, Bach's bounds, Miller's test, Lagarias–Odlyzko, Serre's cyclicity), needing ERH + Artin (Murty–Murty–Saradha Chebotarev error with \|C\|^(1/2), Lang–Trotter x^(4/5)), not covered (Ono–Soundararajan's Ramanujan form, Mestre's rank bound, anything about L(E, s) or modular forms) | KNOWN-IMPLICATION / audit |

## Known versus new

Known: Dedekind ⇐ Artin for the quotient clause (classical: Ind_H 1 − Ind_{H'} 1 is a character for H ⊂ H');
Aramata–Brauer (Galois case); Uchida and van der Waall (solvable closure, quotient clause); Brauer's theorem and
Sato's special cases of the compositum problem; the Heilbronn-character method (Heilbronn 1973; Foote–Murty 1989),
including the consequence that GRH for Dedekind zeta functions controls zeros and poles of Artin L-functions off the
critical line. New here: Lemma 1 and its consequences for the compositum clause (Theorem 2, second half, and
Theorem 3, which covers all supersolvable and nilpotent closures at once), the exact
equivalences of Corollary 5 for the three announced statements, and the coverage audit.

## Weakest step

Theorem 3 identifies the absolute zeta functions with Artin L-functions over the base k = K ⊓ M (induction
invariance of Artin L-functions; standard) and uses that L(s, Ind ψ) = L(s, ψ) is entire for a nontrivial Hecke
character ψ of finite order. Both are textbook facts; nothing else is used. Table 7 is an audit of cited hypotheses,
checked against the original statements where accessible, and could miss a hidden use of a non-Dedekind L-function.

## Open questions

1. Brauer's problem when the Galois closure has solvable but non-M group (e.g. containing SL₂(F₃)): can the
   Uchida–van der Waall method be adapted to θ?
2. Does ERH + DedekindConjecture imply ArtinHolomorphy? (Given ERH, both are statements about the critical line; no
   implication is known in either direction beyond Theorem 2.)

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (alpo.ge/statements_only.tar.gz): ExtendedRiemannHypothesis,
ArtinHolomorphy, DedekindConjecture. R. Brauer; K. Sato; H. Aramata; K. Uchida; R. W. van der Waall; H. Heilbronn;
R. Foote, V. K. Murty; E. Artin; C. Hooley; P. J. Weinberger; H. W. Lenstra Jr.; E. Bach; J. C. Lagarias,
A. M. Odlyzko; M. R. Murty, V. K. Murty, N. Saradha; J.-P. Serre; K. Ono, K. Soundararajan; J.-F. Mestre; B. Huppert.

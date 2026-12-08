# UniformBombieriLangCountSpectraBeyondCurves

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

In December 2026 L. Alpöge and a coauthor released Lean statements, without proofs, of a uniform Bombieri–Lang theorem (UniformBombieriLang.lean). It has three clauses with a single explicit bound ack(23, σ + 1). `Uniform` is weak Bombieri–Lang with a bounded-degree hypersurface. `Lang` covers the K-points of *any* variety by at most that many subvarieties that dominate no variety of general type. `Count` bounds the number of points when every subvariety is of general type. Curve families were treated in the companion package BoundedFoldVersusFiniteFoldOnCurveFamilies. This package works in dimension ≥ 2, where the `Lang` clause, not the curve count, does the work. It also records what the statement implies about the other announced statements.

## Results

Notation: B = B(σ) = ack(23, σ + 1). T(σ) is an explicit uniform bound for the torsion of elliptic curves over number fields of degree ≤ σ (Merel; Oesterlé; Parent). The class 𝓛₁ consists of affine varieties X ⊂ A^N in which every irreducible closed subvariety of dimension ≥ 2 admits a dominant rational map to a positive-dimensional variety of general type. 𝓛₁ contains all curves, all surfaces of general type, all surfaces fibred over a curve of genus ≥ 2, and every Mordellic variety.

| # | Statement | Status |
|---|---|---|
| 1 | Exact reading. `Count` needs every positive-dimensional subvariety to be of general type (points pass vacuously). `Lang` has no hypothesis on X. Both quantify over all K of degree ≤ σ over Q(t), with t an arbitrary (possibly infinite) algebraically independent set, and over X with arbitrary coefficients in an algebraically closed field. The transcendental case follows from the number-field case by specialisation, so the statement is not stronger than its number-field core | PROVED (reading) |
| 2 | UniformBombieriLang `Count` ⇒ UniformMordellCount.Statement: #C(F) ≤ (5g − 5)·ack(23, max(d, 5g − 6) + 1) ≤ degreeBound(g + d). So the announced UniformMordellCount is redundant given UniformBombieriLang. The same route does not give UniformMordellCountSharp `Count` (ack(11, ·)) | PROVED (implication between announced statements) |
| 3 | Count spectrum on 𝓛₁. If X ∈ 𝓛₁ has weight ≤ σ in N ≤ σ unknowns, [K:Q] ≤ σ, and X(K) is finite, then #X(K) ≤ M(σ) := B·(T(σ) + B^{2σ}) | CONDITIONAL on UniformBombieriLang.lean (`Lang`) |
| 4 | Levels. On 𝓛₁ over a number field: "X(K) infinite" is Σ₁ (it holds iff there are M(σ) + 1 points), "X(K) finite" is Π₁, uniformly in X. In general, Inf over Q is only known to be Π₂, and its exact level is open | CONDITIONAL on `Lang` |
| 5 | Families with 𝓛₁ fibres (integer or rational parameters): finite-fold ⟺ bounded-fold ⟺ fold ≤ M(σ). It is Π₁, and Π₁-complete, with hardness inherited from curve families. "Some fibre infinite" is Σ₁. This is the curve-family collapse extended to all fibre dimensions on 𝓛₁ | CONDITIONAL on `Lang` (upper bounds); hardness as in the companion package |
| 6 | Three unknowns: if f ∈ Q[x, y, z] has degree d ≥ 5 and a smooth projective closure, then f = 0 has either infinitely many or ≤ M(max(d, 3)) rational solutions | CONDITIONAL on `Lang` |
| 7 | Exact gap. Under `Lang`, the finite-count spectrum of *all* varieties of weight ≤ σ is bounded iff it is bounded for irreducible varieties of weight ≤ B that dominate no variety of general type. That residual class contains rank-zero abelian varieties (torsion), K3 and Enriques surfaces, and elliptic surfaces over P¹ or genus-one bases | CONDITIONAL (reduction); residual OPEN |
| 8 | Structural form for H10(Q): the rational solutions of any equation system of weight ≤ σ lie on ≤ B irreducible subvarieties of degree ≤ B^σ, none dominating a positive-dimensional variety of general type. Every component of their Zariski closure also dominates no such variety | CONDITIONAL on `Lang`, `Uniform` |
| 9 | Not reached: a bounded-fold Diophantine definition of Z in Q, and finite witness counts in Pasten–Vidaux definitions. UniformBombieriLang gives no handle on either, and the obstruction is real-topological (Mazur-type) | KILLED as a route; problems OPEN |

## Known versus new

**Known (Caporaso–Harris–Mazur and successors):**
- Lang's conjecture implies uniform bounds for curves (CHM 1997; Pacelli and Abramovich over fields of bounded degree).
- For surfaces of general type, Lang's conjecture bounds the degree of the Zariski closure of K-points uniformly (Hassett 1996, the correlation theorem); Abramovich extended this to higher-dimensional fibres.
- Torsion bounds: Merel, Oesterlé, Parent.

So the *finiteness* of the count spectrum in 3 and 6 is a KNOWN-IMPLICATION from Lang's conjecture.

**New here (elementary given the inputs):**
- the explicit bound read off the announced statement;
- the redundancy UniformBombieriLang ⇒ UniformMordellCount;
- the Σ₁ / Π₁ levels of Inf and Fin on 𝓛₁, and the identity finite-fold = bounded-fold on 𝓛₁ families (extending the curve-family collapse);
- the reduction of the global count spectrum to the special residual class.

**Reverse direction:**
- The `Lang` clause is literally stronger than classical weak Lang: it bounds the *number* of special components carrying points. Its geometric shadow (≤ B rational curves with a K-point on a general-type surface of weight σ) is consistent with Bogomolov-type and Lang-type finiteness.
- Known lower bounds (Mestre's and Elkies' many-point curves; Stoll's 642-point genus-two curve) lie far below ack(23, ·).
- No conflict with any project completeness theorem, because all of them live on varieties with special subvarieties of dimension ≥ 2, outside 𝓛₁.

## Weakest step

- The bound T(σ): its explicit form is cited from Parent's prime-power bounds, not re-derived.
- The singular-point count on space curves via generic projection.
- Fidelity of the Lean `GeneralType` predicate to bigness of the canonical class. It encodes regular pluricanonical forms g·(dz)^m and z_i·g·(dz)^m at all divisorial valuations, which is what we read, but every clause was not checked against the classical notion.

## Open questions

1. Is the finite rational-count spectrum of K3 surfaces (or of smooth quartic surfaces in P³ over Q) bounded?
2. Is Inf(Q) Σ₁-hard on 𝓛₁ single equations? This is open even for curves, where it is a rank-positivity question.
3. Does Z admit a bounded-fold Diophantine definition over Q (assuming Bhargava–Burungale's existential definition)?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (UniformBombieriLang.lean, UniformMordellCount.lean, UniformMordellCountSharp.lean, TorsionConjecture.lean).

Classical authors: L. Caporaso, J. Harris and B. Mazur; P. Pacelli; D. Abramovich and J. F. Voloch; B. Hassett; S. Lang; E. Bombieri; G. Faltings; L. Merel; J. Oesterlé; P. Parent; J.-F. Mestre; N. Elkies; M. Stoll; B. Saint-Donat; T. Fujita; B. Mazur; H. Pasten and X. Vidaux.

Builds on the repository packages BoundedFoldVersusFiniteFoldOnCurveFamilies, SolutionCountLadderOnCurveFibres, PointsOffSpecialSubvarietiesDecidable and SolutionCountLevelsUnderSingleFoldRepresentations.

Proofs: [Proof.md](Proof.md).

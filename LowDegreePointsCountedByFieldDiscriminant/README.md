# Low-degree points on curves counted by field discriminant

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 23 (`UniformMordellCountSharp.lean`, `Count`) and 34 (`ClassGroupsAndFields.lean`, `CountsFiveExponentials`). Theorem 2 adds 18 (through an earlier package). Theorem 3(c) uses 4. Theorem 3(a) and Proposition 4 are unconditional. The derivations are proved.

## Question

For a curve C over ℚ of genus g ≥ 2, the algebraic points of degree d whose residue field has discriminant ≤ X form a finite set (Hermite plus Faltings). How large is it, uniformly in C? Unconditionally there is no polynomial bound with a uniform exponent: per field one only has rank-dependent bounds, and the number of fields of degree d is only known to be ≤ X^{c(log d)²}. The announcement contains a uniform bound on #C(K) depending on g and [K:Q] (statement 23), and Linnik–Malle-type field counts with exponent 1 + ε (statement 34). Neither alone controls the points. Together they do.

## Results

Notation: κ(P) is the residue field of P, N_C(d; X) = #{P : deg P = d, |D_{κ(P)}| ≤ X}, G(g, d) = ack(11, g + d + 5), and C_34(d, k) = tower(5, 2^{7(d+4)⁴}(k+1)⁶).

| # | Statement | Status |
|---|---|---|
| 1 | **Uniform discriminant count.** N_C(d; X) ≤ G(g, d)·C_34(d, k)·X^{1+1/(k+1)} for every k. The same holds with X^{1/a+1/(k+1)} under a Malle index condition, with D^{1/(k+1)} for exactly discriminant D, and with m^{1/(k+1)} for points whose field is unramified outside the primes dividing m | proved given 23 + 34 jointly |
| 2 | **Pointed Shafarevich sets.** The number of pairs (C, P), with C of genus g over ℚ with good reduction outside S and P of degree ≤ d with κ(P) unramified outside S, is polynomial in N_S = ∏_{p∈S} p. On hyperelliptic C it is ≤ C(g, d, ε)N_S^ε, and ≥ N_S^{c/log log N_S} for S = {p ≤ y} | (a) given 18 + 23 + 34; (b) given 23 + 34; lower bound unconditional |
| 3 | **Quadratic points on y² = F(x).** Points with x ∈ ℚ: ≥ c X^{1/(g+1)} unconditionally; ≤ X^{1/(g−1)+ε} for g ≥ 3 given abc (4). All quadratic points: ≤ 2X·G(g, 2) given 23 | (a) proved; (b) given 23; (c) given 4, modulo Langevin's theorem (cited by name) |
| 4 | The exponent 1 + ε in Theorem 1 comes from the field count. Every hyperelliptic curve has ≥ X^c points of each even degree, so the true exponent lies in (0, 1 + ε] | proved, unconditional (Hilbert irreducibility) |

## Why the statements are needed jointly

- 23 alone, with the best unconditional field counts (Schmidt X^{(d+2)/4}; Lemke Oliver–Thorne X^{c(log d)²}), gives an exponent that grows with d.
- 34 alone leaves #C(K) unbounded in K except through rank-dependent bounds. With the uniform Mordell–Lang bound c(g, d)^{1+rank} of Dimitrov–Gao–Habegger and Kühne, and ranks only known to be O(log|D_K|), this gives X^{1+ε+c'(g,d)} with inexplicit c'.
- Jointly: exponent 1 + ε, with constants depending only on (g, d, ε), uniform in the curve.
- Theorem 2 needs, in addition, a count of curves (18, or for hyperelliptic curves 34 again through the earlier package).

## Corollaries

- On average over fields K of degree d ordered by discriminant, a fixed curve of genus g ≥ 2 has at most G(g, d) points. This is immediate from 23. What 34 adds is the total.
- For fixed g and d, the set of pairs (curve with good reduction outside S, point of degree ≤ d unramified outside S) is a "Shafarevich set of pointed curves". Its size is polynomial in N_S given 18 + 23 + 34, and N_S^{o(1)} on the hyperelliptic locus given 23 + 34.

## Prior art

Hermite; Faltings; Caporaso–Harris–Mazur (uniformity from Bombieri–Lang); Dimitrov–Gao–Habegger, Kühne (uniform Mordell–Lang); Schmidt and Lemke Oliver–Thorne (counting number fields); Linnik and Malle (conjectural field counts); Ellenberg–Venkatesh; Mahler (lattice points in {|Φ| ≤ Y}); Langevin and Granville (abc and radicals or squarefree parts of binary forms); Harris–Silverman and Abramovich–Harris (quadratic points). Earlier packages: ShafarevichSetsOfCurvesCountsAndListingComplexity (Theorems 1–3 used here), FieldUniformTwoUnknownEquationsAndRankDegrees (heights of points versus discriminants), UniformMordellCountClausesVacuityAndHierarchyPlacement.

## Open questions

1. The true exponent of N_C(d; X). Is it < 1 for every C and d? For y² = F(x), d = 2, the x-points are conjecturally ≍ X^{1/(g+1)}. Granville's sharper squarefree bound would give ≤ X^{1/g+ε}.
2. A lower bound tending to 1 as d → ∞, for some curve: are low-degree points ever as dense as the fields themselves?
3. Pointed Shafarevich sets for non-hyperelliptic curves: N_S^ε? It would follow from an N_S^ε count of Sh_ℚ(g, S), which is open even given the 41 statements (cited package, open question 1).

## Credits

L. Alpöge and coauthor (announced statements, December 2026). C. Hermite; G. Faltings; L. Caporaso, J. Harris and B. Mazur; V. Dimitrov, Z. Gao and P. Habegger; L. Kühne; W. Schmidt; R. Lemke Oliver and F. Thorne; Yu. Linnik; G. Malle; J. Ellenberg and A. Venkatesh; K. Mahler; M. Langevin; A. Granville; J. Harris and J. Silverman; D. Abramovich and J. Harris; F. Beukers and H. P. Schlickewei; G. Robin.

Proofs: [Proof.md](Proof.md).

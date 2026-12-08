# EffectiveOrbifoldMordellAndNonSpecialSurfaces

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026 L. Alpöge and a coauthor released Lean statements, without proofs, of abc over number fields with explicit constants (AbcInequalityFields.lean), effective Mordell (EffectiveMordell.lean) and effective Lang–Vojta statements (BombieriLangHeights.lean, VojtaConjecture.lean). Earlier work along this line decided integral points on surfaces of log general type and stopped at log Kodaira dimension ≤ 1. This package pushes past that boundary. It uses Campana's orbifold bases and the announced abc, and shows that, conditionally, the only surfaces left undecided are the Campana-special ones.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Effective Orbifold Mordell: for a smooth projective curve B̄/K and Δ = Σ(1 − 1/m_b)b with 2g − 2 + deg Δ > 0, the (Δ, S)-Campana points are finite, with an explicit height bound, hence computable | CONDITIONAL on AbcInequalityFields.lean (`SharpInequalityAt`). The qualitative form "abc ⇒ Orbifold Mordell" is KNOWN-IMPLICATION (Smeets 2017, after Elkies and Campana); the effectivity check is new here |
| 2 | Fibration reduction: if U → B̄ (U of any dimension) has an orbifold base of general type (inf-multiplicities), then U(O_{K,S}) lies over a finite computable set of base points; Δ_f is computable from the equations | CONDITIONAL on AbcInequalityFields |
| 3 | Affine surfaces with such a fibration: integral points decidable, with **no rank oracle** (affine surfaces contain no complete genus-one curves) | CONDITIONAL on AbcInequalityFields, plus EffectiveMordell `Plane` when a fibre has genus ≥ 2 |
| 4 | Projective surfaces with such a fibration: rational points ≤_T RANK(K); the same holds for mixed rational/integral (LOGRAT-type) problems | CONDITIONAL as 3 |
| 5 | The class of surfaces admitting a GT-orbifold fibration is computably enumerable, so no promise is needed on it | CONDITIONAL as 3 (the enumeration itself is unconditional) |
| 4.1 | A² ∖ {x²y³ = 1} (weakly special, not special; Bartsch–Javanpeykar): its O_{K,S}-points are the two lines x = 0, y = 0 plus finitely many explicit fibres, with h(u) ≤ 6(s + log\|disc K\|/d) + 4C(d,1) | CONDITIONAL on AbcInequalityFields |
| 4.2–4.4 | Generalised Fermat equations (KNOWN-IMPLICATION); elliptic surfaces with multiple fibres Σ(1 − 1/m_i) > 2 (≤_T RANK); isotrivial (E × B')/G with g(B') ≥ 2 (≤_T RANK, `Plane` alone suffices) | CONDITIONAL |
| 5.1 | Every non-special affine surface has decidable integral points. **Conditionally, every undecided affine surface is Campana-special** (under Campana's conjecture: has potentially dense integral points). This refines the earlier boundary κ̄ ≤ 1 | CONDITIONAL on AbcInequalityFields + `Plane` + BombieriLangHeights `LogarithmicHeights.Special`; uses Campana's characterisation of special surfaces (cited) |
| 5.2 | Three unknowns over Z: H10 restricted to non-special surfaces in A³ is decidable; x³ + y³ + z³ = k and Markoff-type surfaces are special | CONDITIONAL as 5.1 |
| 6.1 | Reverse direction: the announced abc implies that the Weakly Special Conjecture is false already for surfaces (via Smeets + Bartsch–Javanpeykar Thm A/C; threefold version BCJW) | KNOWN-IMPLICATION chain, recorded as consistency datum: no theorem is contradicted |
| 6.2 | No conflict with the project's undecidability results: universal one-parameter families cannot have a GT orbifold base; the project's Pell / product families have base A¹ or G_m without multiple fibres | PROVED (comparison) |

## Known versus new

KNOWN and cited:
- Orbifold Mordell from abc (Smeets 2017; Elkies 1991; Campana 2005);
- Faltings for divisible multiplicities and Darmon–Granville;
- the Bartsch–Javanpeykar surface and the equivalence of its non-density with Orbifold Mordell for (P¹, [0] + [∞] + ½[1]);
- the BCJW incompatibility of the Weakly Special Conjecture with abc;
- Baker's method; Belyi's theorem.

New here, as far as we found:
- the effectivity of Orbifold Mordell from the announced explicit constants, with every step checked;
- the fibration reduction stated with inf-multiplicities and computable Δ_f;
- the c.e. search that removes the promise;
- the explicit integral points of the Bartsch–Javanpeykar surface;
- the identification of the conditional decidability boundary for surfaces with Campana specialness.

## Weakest step

1. The explicit O(√H) comparison of heights on base curves of genus ≥ 1 (standard, constants not written out; genus-0 bases, which cover all examples, need only O(1)).
2. Campana's characterisation of special surfaces (non-special ⟺ log general type or GT-orbifold fibration; κ̄ = 0 ⇒ special) in the log setting: cited, not traced.

## Open questions

1. Special surfaces of κ̄ = 1 (e.g. elliptic surfaces with multiple fibres (2, 3), C*-fibrations over non-GT orbifold bases) and all κ̄ = 0 surfaces: no announced statement applies. Are any of these classes decidable by descent / strong approximation instead?
2. Is Campana-specialness of an explicit log surface decidable? The non-special side is c.e. by Theorem 5; the log-general-type side needs computing κ̄.
3. Higher dimension: the announced truncated Vojta inequality gives orbifold Lang on GT orbifold bases of any dimension outside an explicit closed set; turning this into a decision procedure needs a recursion on that set, which stops at special subvarieties.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. F. Campana; A. Smeets; N. Elkies; F. Bartsch and A. Javanpeykar (arXiv:2603.28745); F. Bartsch, F. Campana, A. Javanpeykar, O. Wittenberg (arXiv:2410.06643); G. V. Belyi; H. Darmon and A. Granville; A. Baker and J. Coates; Yu. Bilu; E. Bombieri and W. Gubler.

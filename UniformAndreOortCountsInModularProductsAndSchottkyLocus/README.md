# Uniform André–Oort and Habegger–Pila counts in products of modular curves and on the Schottky locus

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

L. Alpöge and a coauthor announced, December 2026 (alpo.ge/statements_only.tar.gz; full proof not yet public), Lean statements of the Zilber–Pink conjecture for pure Shimura data, with an effective clause (`ZilberPinkConjecture.lean`, `PureShimuraBounds.EffectiveBound`). If V is cut out by forms of weight ≤ δ, it has at most ack(22, δ + s + 1) optimal subvarieties. We specialise the datum to Y(1)^n = C^n and to A_4, check that the Lean notions match the classical ones, and read off counts that depend only on the degree: not on the coefficients, their height, or the field of definition.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | sl_2(Z)^n with Γ = PSL_2(Z)^n is a valid datum of size s_n = max(3n, n!) (index n! from permuting factors). Its special sets are the classical special subvarieties of Y(1)^n. A variety in C^n of degree ≤ e in each variable is cut out in Lean weight 6(e + 1), via P(j)·∏Δ(τ_i)^{e+1} | PROVED (definition check) |
| Thm A | For every Zariski-closed V ⊂ C^n of degree ≤ e in each variable, with arbitrary complex coefficients, the CM points of V that lie on no positive-dimensional special subvariety inside V number **at most ack(22, 6(e+1) + max(3n, n!) + 1)** | PROVED from the announced EffectiveBound |
| Cor A1 | Every non-special line in C² contains at most ack(22, 19) CM points | PROVED from the same |
| Thm B | Uniform Habegger–Pila: on an irreducible curve V of degree ≤ e, the points lying in a special subvariety of dimension ≤ dim⟨V⟩ − 2 (for Hodge-generic V in Y(1)^3: all three j's isogenous, or one CM and two isogenous, …) number at most the same bound | PROVED from the same |
| Cor C | Schottky locus: all but at most **ack(22, 45)** CM points of the closure of the Jacobian locus T̄_4 ⊂ A_4 lie on positive-dimensional special subvarieties contained in T̄_4. Inputs: Igusa's weight-8 Schottky form and the sp_8(Z) datum, of size 36 and index 1 | PROVED from the same |
| Check | Consistency: a line with three CM points exists (1331x = 8y, Bilu–Luca–Masser); there are infinitely many CM Jacobians in genus 4 (Shimura curves in T_4), so Coleman–Oort must fail there, and Cor C has the right shape | consistency, no tension |

## Known versus new

Known:
- André–Oort for C^n (Pila), and for A_g (Tsimerman; Pila–Shankar–Tsimerman), ineffective.
- Effective results for plane curves (Kühne; Bilu–Masser–Zannier) and for linear subvarieties (Bilu–Kühne), with bounds that depend on the height of V.
- Effective results for generic hypersurfaces (Binyamini).
- Finiteness of collinear CM triples (Bilu–Luca–Masser).
- Zilber–Pink for curves in Y(1)^n (Habegger–Pila).
- The Schottky–Igusa form (Igusa); Shimura curves in T_4 (de Jong–Noot, Moonen).

New here, conditional on the announcement:
- counts independent of the field of definition and of the height, depending only on degree and n;
- the explicit genus-4 Schottky-locus count;
- the check that the Lean datum reproduces Y(1)^n and A_4 with explicit size parameters.

We found no earlier field-uniform count of this kind.

## Weakest step

The dictionary between Lean forms (frame normalisation, bounded Petersson norm) and classical cusp forms, and Baily–Borel for closed sets. Only the direction "V is Lean-closed in weight 6(e + 1)" is used, and the bound is monotone in the weight. For Cor C, add the size and index computation for sp_8(Z).

## Open questions

1. Listing the isolated CM points effectively also needs a height bound, i.e. an effective class-number input. The announced bound controls weights and counts, not heights.
2. The true uniform count for lines. Bilu–Luca–Masser suggests 2 for all but finitely many lines.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J. Pila; J. Tsimerman; J. Pila, A. Shankar, J. Tsimerman; L. Kühne; Yu. Bilu, D. Masser, U. Zannier; Yu. Bilu, F. Luca, D. Masser; G. Binyamini; P. Habegger, J. Pila; J.-I. Igusa; A. J. de Jong, R. Noot; B. Moonen; W. Baily, A. Borel.

Proofs: [Proof.md](Proof.md).

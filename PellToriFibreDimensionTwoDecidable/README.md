# Pell-torus systems of fibre dimension two over polynomial rings are decidable

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

Over k[z] (k = Q̄ or C), products of r scaled Pell tori a² − z(z − β)b² = 1, tied together by divisibility conditions at
the ramified points 0, β_j and at split points, express an r-unknown "Pell-exponential" language: polynomial equations
in the indices n_j (base equations), polynomial relations between one index n_j and the Pell values X_{n_i}(m), Y_{n_i}(m)
of another (links), and fixed-base relations between Pell values (split equations) (repository package
PellExponentialLinksOverPolynomialRings, Theorem B). Undecidable for r = 11; the companion package
FixedBaseExponentialEquationsAndPellToriDecidability showed split equations alone are harmless and left fibre
dimension r = 2 as a conjecture. This package settles r = 2.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma A | Each single condition in two indices has a solution set that is a computable finite union of "elementary sets": points, congruence classes of Z², and one-parameter families of three kinds (polynomial curves, Pell-conic orbits, exponential graphs n_i = E(n_j) with E a Laurent polynomial in γ^{n_j}) | split equations and links of graph type: PROVED (unconditional); base equations and general links: CONDITIONAL on `EffectiveMordellSharp.lean` (AllDegrees.Siegel) for hyperbolic components |
| Lemma B | Residues of every family modulo M, and the parameters where an exponential graph is integral, form computable finite unions of points and half-progressions | PROVED |
| Lemma C | Growth: an integer-valued exponential graph satisfies \|E(s)\| ≥ cΛ^{\|s\|} (Λ > 1, effective) on every infinite direction of its parameter set | PROVED |
| Lemma D | Pairwise intersections of elementary sets are computable finite unions of elementary sets (curve–curve by resultants or reparametrisation; graph–curve and graph–graph by one-variable exponential equations of base rank ≤ 2; crossed graphs by double-exponential growth) | PROVED |
| Thm 1 | Every finite system in fibre dimension 2 (base equations, links, split equations) is decidable, and its solution set in Z² is computable | CONDITIONAL on `EffectiveMordellSharp.lean` (Siegel part); this proves the round-one conjecture |
| Thm 2 | Unconditional: decidable if (a) every component of every base curve and link curve that is hyperbolic has genus ≤ 1, or (b) the system contains a link of graph type c·n_j = R₀(Pell values of n_i), i ≠ j, with γ(m_ij) not a root of unity and R₀ non-constant | PROVED |
| Cor 3 | The least number of unknowns in which the Pell-exponential language of Theorem B is undecidable satisfies ν_exp ≥ 3 | CONDITIONAL, as Thm 1 |

## Known versus new

The ingredients are known: integral points on genus-0 curves with at most two places at infinity (Poulakis–Voskos),
Baker-type bounds for genus 0 and 1, the rank ≤ 2 effective torus theorem (Bombieri–Gubler 5.4.5), and the announced
effective Siegel theorem. New: the classification of solution sets into the three family types, the closure of that
class under intersection, the double-exponential argument for crossed graphs, the plane-model trick that makes the Lean
Siegel statement applicable to curves in A¹ × G_m, and the resulting decision procedure for fibre dimension 2. Theorem
2(b) shows that graph-type links make the whole system decidable without any Diophantine input.

## Weakest step

Lemma A for non-graph links uses the plane model (x, u + c/u) of a curve W ⊂ A¹ × G_m; birationality for all but finitely
many c and the matching of places at infinity are argued in Proof.md §2 but not checked in every degenerate
configuration (components invariant under u ↦ λu with λ a root of unity are treated separately). Proper polynomial
parametrisations (needed for same-curve intersections) are taken from Poulakis–Voskos.

## Open questions

- Fibre dimension 3. It contains divisibility between Pell values (x·Y_{n₁}(m) = Y_{n₂}(m′) needs a third index), the
  first open exponential cell of the companion package; see DivisibilityBetweenRecurrenceTermsUnderAnnouncedSubspace.
- The upper-side language (products of one-dimensional tori with polynomial coefficients in all indices, products
  Π γ_j^{n_j}) in two unknowns: not covered by the case analysis here.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J. Denef (Pell equations
over polynomial rings); D. Poulakis and E. Voskos; A. Baker, J. Coates; E. Bombieri and W. Gubler; K. Győry; C. L. Siegel.
Builds on repository packages PellExponentialLinksOverPolynomialRings, ProductsOfPellToriOverPolynomialRings,
FixedBaseExponentialEquationsAndPellToriDecidability.

Proofs: [Proof.md](Proof.md).

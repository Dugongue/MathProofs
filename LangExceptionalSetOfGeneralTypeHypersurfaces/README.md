# LangExceptionalSetOfGeneralTypeHypersurfaces

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026 L. Alpöge and a coauthor released Lean statements, without proofs, of effective Bombieri–Lang inequalities. One file, `BombieriLangHypersurface.lean`, has a component `FromEquations`. Its first clause, `ProjectiveHeights.GeneralOver`, says the following. Let V be a projective variety of general type over a number field k. Every point of V over every number field F ⊇ k satisfies one of two conditions:

- it lies in an explicit exceptional set E, cut out by all integer polynomials of bounded size in a fixed transcendence basis;
- its logarithmic height is at most G(g + [F:Q])·(1 + log|disc F|), where G(g) = ack(19, g+6).

This package works out what that exceptional set is. It compares E with Lang's exceptional locus and extracts the decidability consequences for rational points on hypersurfaces and for one-equation fragments of H10 over Q.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | No hypersurface of degree d ≤ n+1 in P^n is of general type, whatever its singularities (reduced, irreducible, normal or not). Hence a single polynomial equation in n unknowns defines a variety of general type only if its degree is at least n+2 | KNOWN (adjunction with the conductor; proof written out) |
| 2 | The exceptional set of `GeneralOver` is E = {x_b = 0} ∪ ⋃_{H ∈ 𝓗} {H(x_T/x_b) = 0}. Here 𝓗 is the finite, explicit set of nonzero integer polynomials of degree ≤ G(g) and coefficient sum ≤ 2^{G(g)}. E is a proper Zariski-closed subset, computable from the equations of V, and independent of the field F. It is much coarser than Lang's locus | PROVED (reading of the Lean statement) |
| 3 | Every subvariety W ⊆ V_Q̄ whose rational points are potentially dense lies in E. So do Lang's exceptional set Exc(V) and every curve of geometric genus ≤ 1 on V_Q̄ | CONDITIONAL on BombieriLangHypersurface.lean / `FromEquations` (`GeneralOver`); KNOWN-IMPLICATION pattern (strong Lang ⇒ geometric Lang) |
| 4 | A surface of general type contains only finitely many curves of geometric genus ≤ 1, each of degree ≤ deg V·G(g), and at most deg V·(1 + G(g)·#𝓗) of them. For smooth surfaces of degree d ≥ 5 in P^3 this is an open conjecture; Bogomolov's theorem does not apply there, because c₁² − c₂ = −2d(2d−5) < 0 | CONDITIONAL, same; the unconditional statement is OPEN |
| 5 | Lang's exceptional set Exc(V) is computable, as an explicit closed set, for every V of general type of dimension ≤ 3. In dimension 4 it is computable from one more input: whether a given non-general-type threefold equals its own exceptional set, which is the geometric converse of Lang's conjecture in dimension 3 and is open | CONDITIONAL, same + classical classification inputs |
| 6 | V(F) ≠ ∅ for V of general type is decidable relative to an oracle for rational points on the non-general-type components produced by a recursion of depth ≤ dim V. For surfaces the oracle is two-variable H10 over F, D₂(F) | CONDITIONAL, same (surface case agrees with PointsOffSpecialSubvarietiesDecidable, here from the hypersurface file alone) |
| 7 | Smooth forms over Q: for N = 4 variables and d ≥ 5, solvability ≤_T D₂(Q). For N = 5 and d ≥ 6, solvability ≤_T D₂(Q) ⊕ SURF, where SURF is rational points on the non-general-type surfaces S ⊂ X. By Grothendieck–Lefschetz each such S is X ∩ Y_a for a hypersurface Y_a of degree a, with deg S = ad and ω_S = O_S(d+a−5) ample; so S has non-canonical singularities or is non-normal. Cones occur only over smooth plane curves of degree d, and they reduce to curves | CONDITIONAL (reduction); structure of S PROVED |
| 8 | Reverse direction: any undecidable one-equation family over Q must live in degree ≤ n+1 (Result 1) or on the special strata of Results 6–7. This is consistent with every project undecidability result, all of which are over Z or N or use log-special/special strata | PROVED (comparison) |

## Known versus new

KNOWN: adjunction for hypersurfaces; the folklore that a field-independent exceptional set forces every potentially dense subvariety into it; Grothendieck–Lefschetz; Bogomolov's finiteness for c₁² > c₂; very general surfaces in P^3 (Clemens, Xu: no rational or elliptic curves for d ≥ 5); infinitely many rational curves on every K3 surface (Bogomolov–Hassett–Tschinkel, Li–Liedtke, Chen–Gounelas–Liedtke); effective birationality of pluricanonical maps (Bombieri for surfaces, J. A. Chen–M. Chen for threefolds).

New here: the literal reading of the announced exceptional set, and the explicit degree bound in Result 4. Also new: the computability of Lang's locus in dimension ≤ 3 (Result 5), with the exact dimension-4 gap. Finally, the exact oracles for smooth forms in 4 and 5 variables together with the Lefschetz structure of the surfaces left over (Result 7). We did not find these statements in the literature. Results 3–5 are direct consequences once an effective Lang statement with a field-independent exceptional set is assumed.

## Weakest step

The identification of the Lean predicate `IsGeneralType k V.functionField n` with general type of V. It is defined through pluriforms with independent ratios that are regular at all divisorial valuations, and we read that as bigness of the pluricanonical system on a smooth model. Second, the use of `Height.logHeight` of a representative vector as a Weil height that satisfies Northcott. Result 5 also relies on the cited theorem that every projective K3 surface has infinitely many rational curves.

## Open questions

1. Which non-general-type surfaces actually occur on smooth threefold hypersurfaces of degree ≥ 6 in P^4 (non-normal surfaces with K3, Enriques or rational normalisation)? This is the exact remaining gap for quinary forms.
2. In dimension 4, the geometric converse of Lang (a non-general-type threefold is covered, up to closure, by images of group varieties) is the only obstacle to computing Exc(V).
3. Degree ≤ n+1: the announcement says nothing for one equation in n unknowns of degree ≤ n+1, for example cubic surfaces and quartic K3 surfaces in P^3.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (file BombieriLangHypersurface.lean). S. Lang; E. Bombieri; P. Vojta; F. Bogomolov; H. Clemens; G. Xu; C. Voisin; A. Grothendieck; S. Lefschetz; F. Bogomolov, B. Hassett, Yu. Tschinkel; J. Li, C. Liedtke; X. Chen, F. Gounelas, C. Liedtke; J. A. Chen, M. Chen; D. Northcott; G. Frey, M. Jarden.

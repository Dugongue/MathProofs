# Mazur finiteness on varieties of general type

**Status: informal, not independently audited.**

Label: Theorem A is unconditional (it uses Bhargava–Burungale, arXiv 2611.16130, through the earlier package MazurFinitenessIsSigmaThreeComplete). Theorems B and C are proved given the 41 announced statements (Alpöge, Dec 2026; proofs not public); they use only statement 26, BombieriLangHypersurface.lean, conjunct `FromEquations`, clause `GeneralOver` with G(g) = ack(19, g + 6).

## Question

Mazur's Conjecture 3 predicts that for every variety X over Q the closure cl X(Q) of X(Q) in X(R) has finitely many connected components; write c(X) for their number. The earlier package MazurFinitenessIsSigmaThreeComplete showed that "c(X) < ∞" is Σ⁰₃-complete on projective varieties. Bombieri–Lang (now announced with explicit constants) makes rational points of varieties of general type sparse. Does Mazur finiteness become easier on varieties of general type, and does the Σ⁰₃ bound drop?

## Results

| # | Statement | Status |
|---|---|---|
| A | There is a computable map X ↦ V(X) from geometrically integral projective n-folds to projective (n+1)-folds of general type with c(V(X)) = 4·c(X): V is the double cover of X × C, C the Fermat quartic x⁴ + y⁴ = z⁴, branched along X × C(Q) plus a general divisor. Hence **Mazur finiteness is Σ⁰₃-complete already on varieties of general type**, and "c ≤ 8j" is Π⁰₂-complete there. Same over every totally real field | PROVED, unconditional |
| B | Given 26: for V of general type there is a computable lower-dimensional closed E_V ⊂ V and a computable finite F_V with V(Q) = E_V(Q) ∪ F_V and c(V) = c(E_V) + #(F_V \ cl E_V(Q)). Hence MF^(n) ≤_m MF_GT^(n+1) ≤_m MF^(≤n): general-type (n+1)-folds are exactly as hard as projective schemes of dimension ≤ n. The reduction is in Grzegorczyk class E^19 | PROVED given statement 26 |
| C | Given 26: every projective surface of general type over Q, and more generally every X whose subvarieties of dimension ≥ 2 are all of general type, is Mazur-finite, and c(X) is computable relative to G1EX ⊕ MW (non-oracle part in E^19); with no curves of geometric genus ≤ 1, c(X) = #X(Q) is computable outright | PROVED given statement 26 (finiteness part folklore given Bombieri–Lang) |
| Cor 1 | Let d* (resp. d*_GT) be the least dimension at which Mazur finiteness is Σ⁰₃-hard on all (resp. general-type) varieties. Unconditionally d*_GT ≤ d* + 1; given 26, d*_GT = d* + 1 | PROVED |
| Cor 3 | The Σ⁰₃-completeness of Mazur finiteness cannot drop under any hypothesis, the 41 statements included: the lower bound is unconditional, and by A it persists on general type | PROVED |

Here MF^(n) is Mazur finiteness on geometrically integral projective n-folds, MF^(≤n) on projective schemes of dimension ≤ n, MF_GT^(n) on n-folds of general type; G1EX is "does a genus one curve over Q have a rational point", MW gives generators of E(Q).

## The idea in two lines

Theorem A: rational points of a variety of general type can be made to equal four disjoint copies of X(Q), by putting all four rational points of the Fermat quartic in the branch locus of a double cover of X × C. Above a branch point the fibre is a single point, so rational points and their real closure are copied exactly, while the canonical class (K_X + δH) ⊠ (K_C + …) is big. Theorem B: `GeneralOver` puts every rational point of large height on one of finitely many explicit hypersurfaces in a transcendence basis, so V(Q) is a finite set plus the rational points of an explicit lower-dimensional E_V, and finite sets do not affect finiteness of c.

## Sharpens

- MazurFinitenessIsSigmaThreeComplete (Σ⁰₃-complete on projective varieties): now on general type, unconditionally. Its open question on smooth projective varieties is untouched (our V has A_1 singularities in codimension 2).
- RationalPointsOnGeneralTypeVarietiesDimensionShift (RAT_GT^(k+1) ≡_tt RAT^(k)): the same dimension shift for the Σ⁰₃ property c < ∞, with a many-one reduction; its lift (double cover of W × P¹) does not copy the real closure, ours does.

## Open questions

1. Is Mazur finiteness Σ⁰₃-hard on surfaces? Given 26, this is equivalent to Σ⁰₃-hardness on general-type threefolds.
2. Remove the factor 4: is there a curve of genus ≥ 2 over Q with exactly one rational point that is fixed by an explicit argument as elementary as Fermat's?
3. Is the E^19 placement of Theorem B sharp? The only lower bound we know for the height of points off E_V is single exponential (zero-dimensional examples).
4. The same questions for the Zariski analogue (is Zariski density of rational points Π⁰₂-complete, many-one?), open.

## Credits

B. Mazur (Conjecture 3, 1992/1995); M. Bhargava, A. Burungale (arXiv 2611.16130); P. Fermat (exponent 4); G. Faltings (finiteness of C(K)); Bertini's theorem; cylindrical algebraic decomposition (Collins). L. Alpöge and coauthor, announced statements (December 2026, statement files only). Earlier packages of this collection: MazurFinitenessIsSigmaThreeComplete, RationalPointsOnGeneralTypeVarietiesDimensionShift, AnnouncedHeightLowerBoundsTorsionAndRanks, LangExceptionalSetOfGeneralTypeHypersurfaces; Hexagon works of D. Ganz on the decidability frontier (2612.00860).

Proofs: [Proof.md](Proof.md).

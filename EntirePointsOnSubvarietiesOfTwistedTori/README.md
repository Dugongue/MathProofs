# EntirePointsOnSubvarietiesOfTwistedTori

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem over the ring O(C) of entire functions is open. Earlier packages proved that every entire point of a subvariety V of an algebraic torus T over C(z) lies on a C(z)-coset inside V (coset theorem), and that a single coset has an entire point iff it has local points at finitely many bad points (local–global principle). The remaining step was a Mordell–Lang problem for S-unit points of quotient tori over the function field, combined with jet conditions. Is H10 over O(C) decidable for systems whose witnesses lie in a torus?

## Results

| Statement | Status |
|---|---|
| **Lemma 1.1.** Every C(z)-coset in V lies in one whose torus belongs to a finite computable list (partition argument on supports, Galois intersection) | Proved |
| **Proposition 3.1.** For a maximal coset q^{-1}(ȳ) ⊂ V, the quotient point ȳ = u_D·h·ε^{(k)} (bounded divisor D at the bad points, constant h, global units ε^{(k)}) has k in a finite computable set: a family moving along global units would give a larger coset | Proved (uses Brownawell–Masser) |
| **Proposition 4.1.** Local–global principle for a coset with prescribed quotient point; the local condition is constructible in the constant parameter h | Proved |
| **Theorem 5.1.** For every C(z)-torus of any rank and twist and every closed subvariety V (input over Q̄[z]), existence of an entire point of V is decidable. Hence H10 over O(C) is decidable for all systems whose witnesses lie in a torus | Proved |

## Method

Reduce to maximal cosets, which come from finitely many subtori. The integral points of the quotient have bounded divisor over the bad points, so they are constants times powers of finitely many global units. Brownawell–Masser bounds the unit exponents inside each minimal vanishing subsum up to a lattice K. If K ≠ 0, moving along K (after absorbing a finite-index constant part into h) keeps the point in the solution set. The coset would then not be maximal. So the exponents are bounded, and what remains is elimination over Q̄ in the constants plus the local–global principle. The jets of unit powers depend polynomially on the exponent, which could have looked like an integer-polynomial (Hilbert tenth) problem. That problem never arises.

## Open questions

- Semi-abelian and non-isotrivial fibres, where no coset theorem is available.
- Witnesses not in a torus: the set E = {(c, e^{cz})} is still not known to be Diophantine over O(C). Torus witnesses are now excluded both as a route to undecidability and as a source of rigidity.
- Complexity bounds for the procedure.

## Credits

W. D. Brownawell and D. W. Masser, J. F. Voloch, R. C. Mason (function-field S-unit equations); D. W. Masser (effective relations on algebraic groups); H. Cartan; É. Borel, J. Noguchi and J. Winkelmann; R. Steinberg and C. Tsen. The reduction from maximal cosets to bounded exponents is a standard pattern in function-field Mordell–Lang arguments, and no priority is claimed for it. Builds on the repository packages EntireSectionsOfTwistedToriAreCosets, EntirePointsOnTwistedToriLocalGlobal and PellEquationsOverEntireFunctions.

Files: [Proof.md](Proof.md).

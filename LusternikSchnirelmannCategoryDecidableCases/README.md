# Decidable cases of Lusternik–Schnirelmann category

**Status: written proof, not independently audited. Prior art checked by one web search only. The main question is open.**

## Summary

Question: for simply connected finite complexes, is "cat X ≤ n" decidable?

A natural guess was that it is not, already for n = 1 (co-H-space recognition), by the bilinear encoding that makes extension problems undecidable and proves Manin's Conjecture 7.2. This package tests that guess and finds the opposite on every family worked out: the problem is decidable there, for four different reasons, and no bilinear system survives.

The structural reason: in an extension problem the unknown is a map, and h[x, y] = [hx, hy] is bilinear in it. For category the unknown is a lift of the diagonal to the fat wedge. Its deviation E is a crossed homomorphism,

  E[x, y] = [x̄, E y] + [E x, ȳ] + [E x, E y],

and the two linear terms are a torsion-free action. A free direction of E has to be a syzygy of that action, and each syzygy found leaves nothing at second order.

## Results

| Statement | Status |
|---|---|
| Lemma 1: for X = Y ∪ m-cells, dim Y ≤ m − 2: cat X ≤ n iff some lift λ of the diagonal of Y to the fat wedge has λ_*(g) = Σ_t (i_t)_*(g) on the attaching classes | PROVED (this is the Berstein–Hilton / Iwase / Stanley criterion in this range; statements not compared) |
| Lemma 1′: for n ≥ 2 the deviation E_λ is a crossed homomorphism | PROVED |
| Theorem 2: co-H-space recognition is decidable for a wedge of spheres plus top cells; attaching maps must be torsion and the comultiplication matters only modulo a computable N | PROVED modulo standard effective homotopy theory |
| Proposition 4: the direct transplant of the bilinear encoding to cat ≤ 2 dies; the linear constraint annihilates the bilinear term | PROVED rationally, modulo Claim A (holonomy of the fat-wedge fibration) |
| Theorem C: if dim Y ≤ (n + 1)c − 2 for (c − 1)-connected Y, the lift is unique, and cat(Y ∪ top cells) ≤ n iff one fixed homomorphism kills the attaching classes | PROVED |
| Corollary: unions of pairwise products of S^c with top cells: no unknown at all | PROVED |
| Theorem D: cat X ≤ n is decidable for dim X ≤ 2(n + 1)c − 3 | PROVED modulo the exact hypotheses of Čadek–Krčál–Vokřínek (read at abstract level) |
| Theorem F: base W ∨ Y′ with cells linear in the free spheres: cat ≤ 2 iff an explicit linear system over Z is solvable | PROVED |
| Example 7.2: the solution set of that system can be an infinite lattice | PROVED (distinctness modulo Claim A) |
| Proposition G: trivial right kernel of the Fox matrix forces a unique rational solution | PROVED modulo Claim A; algorithm not written out |
| Proposition E: the cone-structure version is a single-orbit problem for the self-equivalence group | Proposition trivial; application to spaces is a SKETCH |
| cat ≤ 2 decidable for all simply connected finite complexes | OPEN |
| LS category of simply connected finite complexes is computable | CONJECTURE |

## Open questions

1. The algebraic crux. With A = T(V) ∐ U(L′) and g_1, …, g_r in L(V) ∐ L′: can the Fox matrix (∂_i g_q) have a right kernel along which the second-order term of E(g_q) is not absorbed? If never, cat ≤ 2 is decidable over wedge-type bases. If ever, the system has the shape (Σ x_i A_i) y = c and the bilinear encoding applies.
2. Bases whose high-dimensional cells are not wedge summands. There the unknowns on product cells interact through Massey-type operations, and the domain argument does not apply directly.
3. Co-H-space recognition for all simply connected finite complexes (Moore-type cells).
4. Claim A, and a comparison of Lemma 1 with the published Hopf-invariant criteria.
5. A priority search. Only one search was made; it found no result either way on decidability of cat for simply connected complexes.

## Credits

- I. Berstein, P. Hilton (Category and generalized Hopf invariants, 1960); N. Iwase (arXiv math/0202119); D. Stanley (On the Lusternik–Schnirelmann category of maps, 2002).
- P. Hilton (homotopy groups of a union of spheres; the distributive law).
- K. Hess (rational category equals module category, 1991); Y. Félix, S. Halperin, J.-C. Thomas.
- M. Čadek, M. Krčál, L. Vokřínek (Algorithmic solvability of the lifting-extension problem, arXiv 1307.6444); M. Filakovský, L. Vokřínek (Are two given maps homotopic?); E. H. Brown.
- M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek, U. Wagner (extendability of continuous maps is undecidable); Yu. Manin (arXiv 2007.10632).
- F. Grunewald, D. Segal (orbit problems for arithmetic groups, 1980).
- L. Lechuga, A. Murillo; M. Amann (complexity of rational category).

Related packages: BilinearDiophantineUndecidability, ManinRationalHomotopyOpenProblemsIndex.

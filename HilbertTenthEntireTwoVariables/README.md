# Hilbert's tenth problem for entire functions of two variables

**Status.** This is an informal written proof, checked once by hand and not independently audited. Its claim: there is no algorithm that decides whether a system of polynomial equations with coefficients in Z[z₁, …, zₙ] has a solution in the ring of entire functions of n ≥ 2 complex variables. The same holds on the unit ball and the unit polydisc. The language is plain {0, 1, +, ·, z₁, …, zₙ}, with no evaluation predicate. The proof rests on a cited Oka principle and on standard facts about abelian surfaces, some cited from memory. Priority is not established: only a light literature search was made. One variable is untouched, and the note proves that the method cannot reach it.

This extends the folder `EntireFunctionsHilbertTenth` of this repository, which covered n ≥ 4 with a singular source. The new construction uses a smooth affine surface as the source, so it also settles that folder's open "smooth source" question.

**Update.** The folder `HilbertTenthSandwichFunctionRings` renormalises this construction so that a solvable integer system yields a regular (polynomial) extension. With that change the Oka principle with interpolation, Cartan's Theorem B and the Galois-conjugate step are no longer needed, the open items "finite order" and "arbitrary Stein manifold of dimension ≥ 2" below are settled (the latter given two independent constants), and the theorem extends to every ring between Q[z₁, z₂] and the continuous functions. This folder is kept as the first version; its statements stand.

## Results

| Statement | Status |
|---|---|
| H10 for O(Cⁿ), n ≥ 2, plain language: undecidable | Proved (informal), given the cited Oka principle |
| Same for the open unit ball and the open unit polydisc, n ≥ 2 | Proved (informal), also uses semialgebraic triviality |
| Same for O(X) when X has a polynomial map to C² with a holomorphic section (e.g. C² × Z) | Proved (informal) |
| Extension problem for holomorphic maps from a *smooth* affine surface into an Oka manifold: undecidable | Proved (informal) |
| One variable: every instance the method produces is solvable, for every Oka target | Proved (informal); no-go |
| Two variables with homogeneous algebraic targets G/H: the method only gives decidable instances | Proved (informal); explains the choice of target |
| Germs; meromorphic function fields: the method gives only solvable instances | Proved (informal); no-go |
| Entire functions of finite order; arbitrary fixed Stein manifolds; one variable | Open |
| Positive-existential definability of Z or of evaluation | No consequence |

## Method

The target is Ĉ, the affine cone over a plane cubic E without complex multiplication, with the vertex removed. It is an Oka manifold (a C^*-bundle over a torus), quasi-affine, and aspherical with Heisenberg-type fundamental group. A holomorphic map into Ĉ is a triple of functions satisfying one cubic equation, together with a unimodularity condition.

For maps into Ĉ, extension is governed by one cohomological condition: the cup product a ∪ b of two degree-one classes must vanish. An integer quadratic system G without square terms is encoded as follows:
- the system cuts out a saturated sublattice Λ of the Néron–Severi lattice of E^m, and this sublattice contains an ample class;
- W_G is a smooth complete intersection surface in E^m, with curves in a Z-basis of Λ removed;
- two elliptic curves carry the boundary data.

The transcendental part of the cup product forces every unknown class to be an integer multiple of the identity. The algebraic part then says exactly that the integer vector satisfies G.

From there:
- the Oka principle with interpolation turns topological extensions into holomorphic ones;
- Noether normalisation W_G → C² and Cartan's Theorem B convert the problem into polynomial equations over entire functions of two variables.

The only source of undecidability is the Davis–Putnam–Robinson–Matiyasevich theorem.

## What it rests on

- The Oka principle with interpolation for maps from Stein manifolds to Oka manifolds. It is stated in Forstnerič–Lárusson, *Survey of Oka theory* (arXiv 1009.1934), and in Forstnerič, arXiv 1211.6383, Theorem 2.2, with reference to Forstnerič's book, Theorem 5.4.4. The book was not read.
- For E without complex multiplication, the Néron–Severi group of E^m is rationally the symmetric-square summand of H². Standard, cited from memory.
- Lefschetz and Bertini theorems for complete intersections in abelian varieties. Effectivity is obtained by search over generic choices.
- The ball and polydisc case also uses Hardt's semialgebraic triviality theorem.

## Credits

- Oka theory: Oka, Grauert, Gromov, Forstnerič.
- Pheidas and Vidaux (arXiv 1711.09412) proved undecidability in several variables with an added evaluation predicate. Their Question 1 (definability of evaluation) is not answered here.
- Pasten (arXiv 2406.12791) treats one variable with bounded growth order.
- Undecidability of systems of equations in non-abelian free nilpotent groups, including the Heisenberg group: Duchin–Liang–Shapiro (arXiv 1401.2471), building on Roman'kov, Durnev and Truss. This motivated the target, but is not used.
- Decidability and undecidability of extension problems: Čadek, Krčál, Matoušek, Vokřínek, Wagner (arXiv 1302.2370); equivariant and lifting versions: Čadek, Krčál, Vokřínek (arXiv 1307.6444).

## Open questions

- One variable: the topological route is provably empty there.
- Entire functions of finite order in two or more variables. This needs an Oka principle with growth control.
- O(X) for an arbitrary fixed Stein manifold X of dimension at least 2.
- Whether evaluation is positive-existentially definable in two variables (Pheidas–Vidaux, Question 1).

## Files

- [Proof.md](Proof.md): statements, construction, proofs, no-go results, weakest steps.

# Hilbert's tenth problem for entire functions of four or more variables

**Status.** Informal written proof, checked once by hand, not independently audited. Priority is not established: only light literature searches were made.

## Results

| Statement | Status |
|---|---|
| **Theorem A.** No algorithm decides, given a reduced affine variety S over Q of dimension at most 4, a closed subvariety A and a regular map f : A → Q = {z² + uv = 1}, whether f extends to a holomorphic map S → Q. | Proved (informal), given the cited Oka principle |
| **Theorem B.** For every n ≥ 4, no algorithm decides whether a finite system of polynomial equations with coefficients in Z[z₁, …, zₙ] has a solution in the ring of entire functions of n complex variables. The language is {0, 1, +, ·, z₁, …, zₙ}, with no evaluation or order predicate. | Proved (informal), follows from Theorem A |
| One variable: every instance this method can produce is solvable. | Proved (informal); a no-go for the method |
| Two and three variables, simply connected targets: the method yields only decidable instances. | Proved (informal), modulo cited decidability results |
| The same with S smooth. | Open |
| The same for regular (algebraic) maps. | Does not follow; the algebraic Oka principle fails |

## Method

The affine quadric Q = SL₂/T is an Oka manifold homotopy equivalent to the 2-sphere, and a holomorphic map into it is a triple of functions satisfying one equation. Integer quadratic systems are encoded in the cup-square condition for extending a degree-one map to Q over a 4-dimensional complex. That complex is realised as an explicit singular affine variety, glued from planes, an annulus, products and tubes along closed subvarieties. The Oka principle with interpolation turns a continuous extension into a holomorphic one. Noether normalisation and Cartan's Theorem B transfer the problem to the ring of entire functions on C⁴.

The only hardness input is the Davis–Putnam–Robinson–Matiyasevich theorem.

## What the proof rests on

- The Oka principle with interpolation on a closed subvariety of a reduced, possibly singular, Stein space, for a complex homogeneous target. It is stated in Forstnerič–Lárusson, *Survey of Oka theory* (arXiv 1009.1934, after Theorem 3.3) and in Forstnerič, arXiv 1211.6383, Theorem 2.2, which refer to Forstnerič's book, Theorem 5.4.4. The book was not read.
- The homotopy identifications of the glued pieces are standard but written briefly.

## Relation to earlier work

Pheidas and Vidaux (arXiv 1711.09412) prove undecidability for holomorphic functions of at least two variables in a language with an added evaluation predicate, and ask whether that predicate is positive-existentially definable (their Question 1). Theorem B does not answer that question; it reaches undecidability in the plain language for n ≥ 4 by a topological route that defines no integers. The one-variable problem (see Pasten, arXiv 2406.12791) is untouched. The encoding of quadratic systems into maps to the 2-sphere in dimension 4 goes back to Čadek, Krčál, Matoušek, Vokřínek and Wagner (arXiv 1302.2370). Oka theory is due to Oka, Grauert, Gromov and Forstnerič.

## Open questions

- Smooth affine S.
- n = 2 and n = 3.
- Whether the regular-map version of Theorem A is decidable on the constructed family.

## Files

- [Proof.md](Proof.md): statements, construction, proofs, routes set aside, prior-art notes.

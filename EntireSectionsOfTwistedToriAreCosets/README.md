# EntireSectionsOfTwistedToriAreCosets

**Status: written proof, not independently audited.**

## Question

Hilbert's tenth problem over the ring O(C) of entire functions is open. One way to attack it is to define a finitely determined set with a transcendental member, for example E = {(c, e^{cz})}. Earlier folders show this cannot be done with witnesses on split tori or on rank-one twisted tori (Pell equations). The remaining torus case was twisted tori of rank ≥ 2: norm-one tori of non-split extensions of C(z), products of Pell tori, and so on.

The questions:
- Is the Zariski closure of an entire section of such a torus a coset? This would be a Borel theorem for algebroid functions.
- Are systems on such tori rigid?
- Are they decidable?

## Results

| Statement | Status |
|---|---|
| **Coset theorem.** For every algebraic torus T over C(z), of any rank, split or not, the Zariski closure over C(z) of an entire section of T is t·T′, with T′ a C(z)-subtorus and t a C(z)-rational point. Hence every entire solution of a system on a torus lies on such a coset contained in the solution variety. | Proved (cites Borel's theorem on finite ramified coverings of C) |
| **Non-rigidity.** Let a Diophantine set be defined with witnesses on a subvariety of any C(z)-torus. If it contains an element with a transcendental coordinate, then it contains other elements with the same jets of any order at any finite set of points. So such witnesses never define a finitely determined set with a transcendental member, and in particular never define E. | Proved (same) |
| **Reduction.** A system on a torus has an entire solution iff some C(z)-coset of a subtorus inside its solution variety has an entire point. This is decided by jets in rank ≤ 1. | Proved |
| Decidability of the entire-point problem on cosets of rank ≥ 2 twisted tori. A cohomological route through the exponential sequence of the torus sheaf is outlined, not proved. | Open |

## Method

- Pull the section back to the Galois closure curve. Characters become nowhere-vanishing holomorphic functions on a finite ramified covering of C.
- Borel's theorem there, with coefficients in the function field of the cover, gives a lattice Λ of algebraic monomials. It is saturated because single-valued algebraic functions on the cover are rational.
- The closure over the splitting field is the coset cut out by Λ. Galois stability descends it to C(z).
- Steinberg's theorem (H¹ = 0 for tori over fields of cohomological dimension 1, here by Tsen) gives a rational base point.
- Non-rigidity: multiply by exp(ℓ·ξ), with ξ in the Lie algebra of the subtorus and ℓ a polynomial vanishing to high order at the given points. The exponential map of each fibre torus is surjective, which rules out constancy.

## Open questions

- Decidability of entire points on cosets of twisted tori of rank ≥ 2. What is needed: the local integral structure at ramified points (component groups) and a global parity law generalising the sign law for Pell equations.
- The remaining candidate witness geometries for defining E: A¹-ruled non-product surfaces (Danielewski-type), fibres of log Kodaira dimension 0 or 1 that are not tori, and semi-abelian families.

## Credits

- É. Borel (1897); M. Green (Amer. J. Math. 1975): closures of entire curves in tori.
- J. Noguchi (Hiroshima Math. J. 1976) and J. Noguchi and J. Winkelmann (2014): Nevanlinna theory on finite ramified coverings, whose second main theorem gives the Borel theorem used.
- R. Steinberg (Publ. IHÉS 1965); J.-P. Serre, *Galois Cohomology*; C. Tsen.
- A light search found no earlier statement of the coset theorem for non-split tori over C(z).
- Extends `ExponentialsAndTorusFibresOverEntireFunctions`, `PellEquationsOverEntireFunctions` and `WindingNumbersOfEntirePellSolutions`.

Files: [Proof.md](Proof.md).

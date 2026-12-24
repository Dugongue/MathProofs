# Universal observation in constant-rank matrix spaces and individual forms

**Main result.** Fix any $`h\ge3`$ and any finite quiver with a dimension vector. There is a split affine embedding of its entire representation space into $`h`$-tuples of rectangular matrices with the following properties.

* Every nonzero linear combination is onto, throughout the parameter space.
* For each $`l<h`$, every restriction to $`l`$ independent coefficient directions is equivalent to the same evaluation tuple with extra zero columns. This holds for arbitrary directions, including directions chosen after seeing the parameters.
* The full tuple, even after an unknown invertible mixing of all $`h`$ directions, recovers the representation up to isomorphism. Its orbit closure recovers the degeneration order, defining ideals and pointed orbit closure singularities up to smooth factors.

In particular **every affine scheme of finite type over an algebraically closed field is an affine-linear section of one orbit in such a constant-rank family**. The orbit closure has exactly the same inverse image, even for nonreduced schemes. A different consequence gives one fixed integral family representing every computably enumerable set with one varying program parameter.

## Simultaneous observations

Assign each observer one additional coefficient direction beside two common directions. Prescribe an increasing family of polynomial ideals $`J_C`$ indexed by coalitions, with $`J_\varnothing=0`$. One affine family and one reference realize all the ideals by restricting to the observed directions. The observation is isomorphic to the reference over a commutative algebra precisely when all the equations of $`J_C`$ vanish there. Even infinitesimal multiplicities are detected. Separate variants remove the public directions for diagrams trivial through size two, or allow arbitrary linear observation spaces with three public directions.

These statements extend to symmetric and alternating systems, one ordinary homogeneous form or one exterior form of each degree at least three, two-step Lie brackets and commutative local algebras. The observation is made before allowing the full change of variables of the resulting object. The constant-rank strengthening above concerns the single fully observed construction. The multi-observer construction can have exceptional coefficient directions.

## Proof guide

| Result | Main argument |
|---|---|
| [1. Reflection](Reflection.md) | Two exact-sequence changes of presentation hide $`2h-4`$ arbitrary endomorphisms from every proper restriction |
| [2–3. Simultaneous observation](Observations.md) | Label recovery by target quotients and column annihilators, including arbitrary observed mixing |
| [4. Congruence](Congruence.md) | Two radicals recover the rectangular system, with a local product for one full block |
| [5. Single forms](Forms.md) | An intrinsic subspace and a translation calculation give ordinary and exterior forms in all degrees at least three |
| [6. Uniform bundles](Bundles.md) | Identical proper restrictions and cohomology tables coexist with full recovery of morphisms and Artin deformations |
| [7. Algebra laws](Algebras.md) | Central quotients implement the observations, including after unitization |
| [8–10. Exact equations](Ideals.md) | Universal isomorphisms over solution rings, integral profiles and finite ideal arithmetic |
| [11–12. Two powers](TwoPowers.md) | A sharp degeneration criterion for pairs of powers in the square-zero range, with simultaneous rank increases |
| [13. Constant rank](ConstantRank.md) | Marking the initial presentation removes all exceptional directions in the final tuple |
| [14. No public coefficients](NoPublic.md) | One direction per observer suffices when the prescribed conditions vanish through size two |
| [15–16. Fixed families](Fixed.md) | Uniform arithmetic, localization and affine schemes inside constant-rank families |

For the shortest route to the main result read Theorem 1, the projective incidence argument of Theorem 2, and Theorem 13. The last section of Theorem 16 gives the scheme consequence. The two-power classification and the vector bundle deformation argument can be read independently.

The geometric proofs work in arbitrary characteristic. The arithmetic claims distinguish integral witnesses, the field used for isomorphism and localization at finitely many primes. The statements concern existence of explicit finite constructions without a complexity bound on their size. These are written mathematical proofs.

# Simultaneous isomorphism costs, computable fields and adaptive observation

Five informal proofs for independent review. No formal verification or priority claim is made. The central question is what information is needed to recover all simultaneous comparisons or to predict the effect of adding another task.

## Degree of a common field of isomorphism

**[Exactly which degrees can simultaneous isomorphism cost?](Prices.md)** Given finitely many objects, ask that the objects in each specified block become isomorphic over one common extension. The minimum degree is monotone in the requested equalities, costs one for no requirements, and is submultiplicative under combining requests. These laws suffice. With a fixed bound they suffice even for every uniformly upper semicomputable sequence of tables in a fixed smooth projective family. All members in the same row agree over every completion.

For $r$ labels, if every pair has minimum degree $a$, the least degree for simultaneous agreement can be any integer from $a$ to $a^{r-1}$. Section 6 classifies entire degree spectra when one fixed finite abelian field controls comparisons. A pair can have constant minimum degree two while the test in degree five is computably enumerable complete.

**[Isomorphism over every intermediate field](Fields.md)** gives the geometric construction behind the uniform result. It realizes every enumerable system of equivalence relations satisfying conjugacy invariance, monotonicity and splitting at the top of a fixed finite Galois extension. Everywhere local agreement imposes exactly the conditions from decomposition groups. The construction uses the included proofs of universal geometric isomorphism and product rigidity. The finite version in [Prices, §5](Prices.md) has an independent proof for rational varieties, étale algebras and integral multiplication tensors.

## Polynomial factorization on a diagram of fields

**[Composita with identical completions](Composita.md)** realizes arbitrary computably enumerable Turing degrees of polynomial factorization at the vertices of a finite Boolean lattice of composita. With a splitting algorithm at the base and joint linear disjointness the exact criterion becomes order preservation with computable bottom. The fields share local completions of degree at most two at every rational prime. Theorem C gives a single diagram realizing all uniformly enumerable increasing equivalence relations through rational quadric surfaces and elliptic twists. These constructions use the included [arithmetic proof](Arithmetic.md).

## Finite tasks with hard budgets

**[Adaptive lists with several resources and losses](Rates.md)** gives a one-copy variational formula for the logarithm of the guaranteed list length up to $O(\log(n+1))$ on $n$ tasks. The estimate is uniform in all caps. For unique correct answers with zero loss the error is bounded by a constant. The proof controls every path with a bounded remainder.

**[Replacement in independent applications](Replacement.md)** characterizes when one finite observation task can replace another at every asymptotic list budget, in the zero-error and error-count models. Independent bit tasks suffice to separate every inequivalent pair. Even identical standalone rate curves can conceal an exponential difference after adding the same two bits.

## Earlier proofs included for dependencies

The following supporting texts are reproduced unchanged. They are separate from the five contributions above.

* [Fields with prescribed everywhere split extensions](Arithmetic.md) and [counting companions](Companions.md)
* [Product rigidity and forms](Symmetries.md), [congruences](Congruence.md) and [sections](Sections.md)
* [Simply connected fibres](SimplyConnected.md), [Hilbert property](Hilbert.md) and [transfer](Transfer.md)
* [Lattices](OrbitLattice.md), [surfaces](OrbitSurfaces.md), [groups](OrbitGroups.md) and [ordinary isomorphism](Ordinary.md)

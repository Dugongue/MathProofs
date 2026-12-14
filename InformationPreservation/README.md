# Information preservation under mathematical translations

A translation of a search problem can preserve the number of answers, the answers themselves, or the way answers to different questions fit together. These are different promises. We study which observations suffice to move a result back to the original problem.

**Main example.** Fix any finite list of congruence tests. One can build a repeating rank-three matrix completion problem in which every finite prefix has integer completions. For any desired finite horizon you can computably match all those completions across inputs, respecting truncation and the listed reductions. The entire towers even agree naturally on all finite rings. Yet the existence of one consistent infinite integer completion is as hard as finding a branch through an arbitrary recursive tree. If the horizon matches have to agree with a single fixed comparison on an **unbounded** set of moduli, they necessarily fit together. The order of the quantifiers changes the result.

## Main results

| Information retained | What follows | Boundary |
|---|---|---|
| Answers to every compatible query | One coherent choice of encodings, tested on the universal answer | Separate lifts may fail to be compatible even for two labels. [Universal criterion](Universal.md) |
| Literal row and column reindexings | Exact finite representation of affine diagrams precisely when there are finitely many realized arrows per pair, for finitely many objects | Linear congruences instead correspond to finite stable generating spaces over a field. Arbitrary countable diagrams admit countable reindexing models. [Theorem A](Matrix.md) |
| All counts on finite local rings | The entire point functor of a finite-type scheme on finite rings, up to natural isomorphism | At a fixed size every local ring may be the first numerical distinction. With full smaller diagrams only Gorenstein rings can still be indispensable. [Finite observations](Observations/Observations.md) |
| Local witnesses and selected comparisons | A necessary and sufficient graph condition on a locally Noetherian source | For separated targets check closures of associated points. For all finite-type targets check every point. [Descent, §1](Descent/Descent.md) |
| All local homomorphisms over a number ring | One further comparison per prime from that centre to the generic centre suffices for transport of global points | A single omitted prime can conceal any computably enumerable set in a smooth affine family. [Descent, §2](Descent/Descent.md) |
| Computably isomorphic integral diagrams at every finite horizon | A simultaneous isomorphism follows under finite branching | Without that finiteness even abstract tower isomorphism can be $\Sigma^1_1$-complete. [Effective theory](Effective/Effective.md) |
| Fixed modular comparisons tied to finite-horizon integral matches | The exact universal threshold is separation of integers by the reductions | A sharp counterexample for every bounded set of moduli already works on repeated matrix blocks. [Theorem B](Coherence.md) |
| A prescribed finite test, one missing arithmetic comparison and finite search horizons | These distinctions coexist in the same pair of matrix families | The numerical comparison is across the pair. The computational obstruction is within either family. [Theorem C](Joint.md) |

## How to use the tests

1. **Specify what has to come back.** For existence over one field, a witness in either direction suffices. For a family, check compatibility with parameter changes. For counts, account for every extra fibre. For an infinite construction, track truncation as part of the problem.
2. **Specify the measurements.** Knowing the count at one field is different from knowing it at every finite local ring, including rings with nilpotents. A natural isomorphism on these finite probes can still miss integral points.
3. **Identify the comparison that carries the missing information.** To glue arithmetic answers, ask whether the local answers give the same generic answer. To glue horizons, ask whether the value assigned to a fixed finite witness can change when the requested horizon grows.
4. **Check effectiveness separately.** An abstract compatible family, an algorithm producing its values, a bound on witness heights and a polynomial-time translation require different proofs.

For example, a real solution of a system of equations over the integers need not supply an integer point. Even checking all finite rings and all local rings with local homomorphisms can fail. In our example it is enough to restore comparisons with the generic point at each prime, provided the translation really is natural for those maps. The theorem does not give an algorithm for testing such naturality.

## Connections and scope

The affine matrix constructions use the circuit method in GeometricConstraintSolvers/Projective.md and include its gate proof here. The three-unit arithmetic construction from ArithmeticSpectra/Periodic/Periodic.md is recalled with the new parameter choices. These results connect the [bilinear decidability project](https://hexagonmath.org/pdf/2612.00484v2) to geometric realization by retaining exact integer witnesses. They work directly from Diophantine representations as well. Applications to the separate tensor model use the product theorem in GeometricConstraintSolvers/Arithmetic.md. No matrix result here depends on that tensor theorem or on a conjecture about zeta zeros.

The categorical lifting principles, finite homomorphism-count methods, idealization, Diophantine representation and classical recursion theory have substantial precedents. References and dependency statements are in the individual notes. The proposed advances concern the exact observation thresholds, strict representations and simultaneous counterexamples. These are informal arguments with internal reviews by workers from the same model family. They have no external verification or claim of priority.

## Reproduction

Run with Python 3.10 or later, standard library only, with assertions enabled.

~~~sh
python -B CheckMatrix.py
python -B Observations/Check.py
python -B Descent/Check.py
python -B Effective/Check.py
~~~

[Recorded outputs](Results.txt) and [audit notes](Audit.md) describe what was tested. The tests cover finite examples and construction details. They cannot verify the infinite or undecidability statements.

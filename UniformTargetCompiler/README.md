# Uniform target compiler for the extension problem

**Credit.** For each fixed target, the extension dichotomy and the solver are due to F. Manin ([*Rational homotopy type and computability*](https://arxiv.org/abs/2007.10632)). This folder repackages that dichotomy as a single compiler that is uniform in the target.

Given a finite simply connected target $Y$, which maps $f:A\to Y$ on a subcomplex $A\subseteq X$ extend to all of $X$? The input promise concerns $Y$ alone. The pair $(X,A)$ is arbitrary and finite.

The [written theorem and construction](Compiler.md) specializes one algorithm to $Y$. Free rational cohomology on its indecomposable generators gives a terminating integral extension solver. A first relation in degree $r$ gives a computable many-one reduction from diagonal halting with output dimension at most $r$. Integral extension below $r$ is decidable. The [arithmetic construction](Arithmetic.md) extracts an integer interpretation uniformly from the bilinear tensor's coefficient order. The [geometric construction](Geometry.md) converts the resulting equations to finite simplicial instances. The full composition has a written proof. It has no end-to-end Lean certificate.

## Running the software

Use Python 3.10 or newer. In PowerShell, from this package directory, the following compiles a target and asks its specialized solver about a boundary map.

```powershell
'{"vertices":["a","b"],"maximal_simplices":[["a","b"]]}' | Set-Content -Encoding ascii target.json
py -3 compiler.py target.json interval.pyz
'{"X":[[0,1]],"A":[[0],[1]],"f":[[0,"b"],[1,"a"]]}' | py -3 interval.pyz
```

The answer is `{"extends": true}`. Target vertices may be strings or integers. Give an explicit vertex order for mixed labels. Instance facets use strictly increasing nonnegative integers, with each maximal facet listed once. The map gives one source-target pair per vertex of $A$. An empty complex has no facets. The target recognizer rejects disconnected targets and nonzero rational first cohomology. The caller supplies the promise of simple connectivity.

Run `py -3 recognize.py target.json --cup-table` for Betti numbers, rational cup products and the critical dimension. Run `py -3 interval.pyz --describe` to inspect a compiled target. Backend `constant` is a total solver on every contractible target under the promise. Integral acyclicity is equivalent to contractibility there by Hurewicz and Whitehead, and every subcomplex map into a contractible space extends by homotopy extension.

Backend `finite_probes` decides integral extension on all remaining rationally acyclic simply connected targets by positive witnesses and finite Kan tests. A mod-2 chain obstruction can settle a negative instance before enumeration. The [certificate proof](FiniteProbes.md) includes a pair of opposite answers on the suspension of the real projective plane. These exhaustive finite searches can be prohibitively slow.

Backend `sphere_retract` emits a direct reduction for any target with a detected simplicial retraction onto a tetrahedral sphere. Backend `spherical_class` does the same for any promised target of dimension at most three with positive second Betti number. Together with the solver, this gives an end-to-end software dichotomy on **every finite simply connected target of dimension at most two**. The [machine translation, facet construction and target transport](SphereReduction.md) prove the result. Neither direct backend invokes a proof search.

For example, run the following from the package directory. Program 63 searches indefinitely for a zero of the constant-one function. Its output here is a cone whose prescribed boundary cannot extend. Program 0 halts. The final command gives its full arithmetic circuit without the bounded-execution shortcut.

~~~powershell
'[[0,1,2],[0,1,3],[0,2,3],[1,2,3]]' | Set-Content -Encoding ascii sphere.json
py -3 compiler.py sphere.json sphere.pyz
'63' | py -3 sphere.pyz
'0' | py -3 sphere.pyz --circuit > circuit.json
~~~

The standalone circuit-to-facets command is `py -3 sphere_facets.py circuit.json` for a JSON circuit file. It accepts UTF-8 and UTF-16, including native output redirected by Windows PowerShell 5.1. Run the archive with `--full` to bypass both small-instance optimizations. A full run for machine 0 emitted 15,105,442 maximal simplices in 524,813,457 bytes of JSON. The stream was hashed and discarded. The smaller circuits for $2x=1$ and $2x=2$ produced 7,908 and 8,270 facets respectively, both checked for facet validity. Reading those cases as Whitehead products proves that the first cannot extend and the second extends at $x=1$.

Backend `kernel_search` is experimental. In solver mode it first checks mod-2 obstructions and extension at subdivision level zero. The archive can search for a Mathlib partial-recursive machine numeral with a kernel-checkable proof of `GoodSolver` or `GoodReduction`. Give `--lean` the Lean 4.33.0 executable and `--project` a compatible, built Mathlib project. For a reduction, the input is a JSON natural number, the diagonal program index, and the output is a finite extension instance. `--materialize` requests the numeric code, which initiates a kernel search whenever a literal numeric code is absent. Every successful search checks the proof against the target and the allowed axioms. General termination of this particular proof search would require a proof for a concrete numeral on each target in its fixed environment and sufficient kernel resources. No such theorem has been established here. Producing an archive with a reduction tag consequently does not demonstrate a working halting reduction for that target. The direct Postnikov and number-field algorithms in the written construction remain to be implemented as a general backend.

## Checks

Run `py -3 -m unittest discover -p 'test_*.py'`. The recognizer tests include the 9-vertex triangulation of the complex projective plane and the wedge of the 2- and 4-spheres. They have the same Betti numbers. Their critical source dimensions are 6 and 4 respectively, as detected by the cup square. The Python and Lean machine evaluators use the same Mathlib input, output and machine encodings. The Lean specification describes finite extension witnesses, including a boundary contiguity chain. The geometric interpretation uses simplicial approximation and homotopy extension.

The Lean theorem `UniformTarget.goodSolver_singleton` certifies machine numeral 14 for every one-vertex target. Its independent axiom audit reports `propext`, `Classical.choice` and `Quot.sound`. The numerical optimizations for other contractible targets use the written topological argument.

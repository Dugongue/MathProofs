# Uniform target compiler for the extension problem

**Credit.** For each fixed target, the extension dichotomy and the solver are due to F. Manin ([*Rational homotopy type and computability*](https://arxiv.org/abs/2007.10632)). This folder repackages that dichotomy as a single compiler that is uniform in the target.

Given a finite simply connected target $Y$, which maps $f:A\to Y$ on a subcomplex $A\subseteq X$ extend to all of $X$? The input promise concerns $Y$ alone. The pair $(X,A)$ is arbitrary and finite.

The [written theorem and construction](Compiler.md) specializes one algorithm to $Y$. Free rational cohomology on its indecomposable generators gives a terminating integral extension solver. A first relation in degree $r$ gives a computable many-one reduction from diagonal halting with output dimension at most $r$. Integral extension below $r$ is decidable. The [arithmetic construction](Arithmetic.md) extracts an integer interpretation uniformly from the bilinear tensor's coefficient order. The [geometric construction](Geometry.md) converts the resulting equations to finite simplicial instances. The full composition has a written proof and received independent source audits. The end-to-end theorem has not been formalized in Lean.

## Running the software

Use Python 3.10 or newer. In PowerShell, from this package directory, the following compiles a target and asks its specialized solver about a boundary map.

```powershell
'{"vertices":["a","b"],"maximal_simplices":[["a","b"]]}' | Set-Content -Encoding ascii target.json
py -3 compiler.py target.json interval.pyz
'{"X":[[0,1]],"A":[[0],[1]],"f":[[0,"b"],[1,"a"]]}' | py -3 interval.pyz
```

The answer is `{"extends": true}`. Target vertices may be strings or integers. Give an explicit vertex order for mixed labels. Instance facets use strictly increasing nonnegative integers, with each maximal facet listed once. The map gives one source-target pair per vertex of $A$. An empty complex has no facets. The target recognizer rejects disconnected targets and nonzero rational first cohomology. The caller supplies the promise of simple connectivity.

Run `py -3 recognize.py target.json --cup-table` for Betti numbers, rational cup products and the critical dimension. Run `py -3 interval.pyz --describe` to inspect a compiled target. Backend `constant` is a total solver on every contractible target under the promise. Integral acyclicity is equivalent to contractibility there by Hurewicz and Whitehead, and every subcomplex map into a contractible space extends by homotopy extension.

Backend `finite_probes` is a direct solver for every rational H-space target. It searches for a positive subdivision witness and a negative finite Kan probe. The completeness proof uses Sullivan completion and Manin's action on a finite Postnikov stage. The same proof decides extension below the computed critical source dimension on hard targets. The rationally acyclic torsion example in the earlier certificate proof is included in this range. [Completion proof](PositiveCompletion.md) · [Finite probes and mod-2 certificates](FiniteProbes.md)

Backend `cp2` reduces diagonal halting to integral extension over either the 9-vertex or 10-vertex triangulation of the complex projective plane, in arbitrary vertex labels. It emits genuine simplicial pairs in dimension at most six. Use the standalone program to generate the 10-vertex input or pass a JSON facet list for the 9-vertex triangulation.

~~~powershell
py -3 cp2_facets.py --target > cp2.json
py -3 compiler.py cp2.json cp2.pyz
'7' | py -3 cp2.pyz --packed > halts.json
'11' | py -3 cp2.pyz --packed > diverges.json
~~~

The packed representation gives an exact expandable instance, using less space than its full facet list. Run `py -3 cp2.pyz --expand-packed halts.json` to expand it. The resulting facet stream can be very large. Code 7 halts and code 11 diverges. These two tests used the full arithmetic translation. The `--from-circuit` option also accepts an integral circuit directly and so can demonstrate the triangulation on a smaller instance. [CP² construction and proof](CP2Reduction.md)

The two-sphere backends handle tetrahedral retracts and simply connected targets of dimension at most three with positive second Betti number. Backend `higher_whitehead` computes the first cup-relation tensors, spherical lattices, shared fat-wedge maps and input and output torsion corrections. Run `--prepare` for the geometric data and `--arithmetic-prepare` for the arithmetic receipt. The general branch has a native PARI/GP adapter for certified square classes and exact local arithmetic. Pass `--pari` or set `MATHPROOF_PARI`. Rational and imaginary quadratic shortcuts remain available.

The cubic benchmark target has residue field \(\mathbb Q(\sqrt[3]{2})\). Its rank certificate and arithmetic conversion were replayed, and the compiler generated explicit four-dimensional extension instances for a halting and a diverging case. To reproduce the packed full-machine and explicit small-circuit runs, use `py -3 cubic_benchmark.py benchmark --pari $env:MATHPROOF_PARI --expanded`. [General number-field proof, benchmark and verification status](GeneralNumberFields.md) · [Finite extraction](FiniteExtraction.md)

The `--materialize` option retains experimental search for a Mathlib machine numeral from a kernel proof. The direct solvers and reducers run without Lean.

## Checks

Run `py -3 -m unittest discover -p 'test_*.py'`. The recognizer tests include the 9-vertex triangulation of the complex projective plane and the wedge of the 2- and 4-spheres. They have the same Betti numbers. Their critical source dimensions are 6 and 4 respectively, as detected by the cup square. The Python and Lean machine evaluators use the same Mathlib input, output and machine encodings. The Lean specification describes finite extension witnesses, including a boundary contiguity chain. The geometric interpretation uses simplicial approximation and homotopy extension.

The Lean theorem `UniformTarget.goodSolver_singleton` certifies machine numeral 14 for every one-vertex target. Its independent axiom audit reports `propext`, `Classical.choice` and `Quot.sound`. The numerical optimizations for other contractible targets use the written topological argument.

# When geometric completion admits a solver or an arithmetic compiler

[Theorem 1](Templates.md) classifies a family of finite-layer geometric problems. The input template prescribes homogeneous integral cup polynomials of a common degree in first Chern classes of measured and unknown lines. Individual unknown lines may have prescribed restrictions. If every term is affine in the unknowns, the procedure gives an integral linear solver with checkable positive and negative answers. A term containing two unknown factors yields an explicit halting reduction. Even \(b^2x\) and \(bx^2\) fall on different sides with one measured line \(b\) and one unknown line \(x\).

[Theorem 2](SixManifold.md) gives the sharp qualification on the input family. On one closed simply connected smooth spin six-manifold the prescribed first Pontryagin classes of oriented plane bundles realize every computably enumerable set on parallel affine rays. All the target classes can be primitive and admit square roots locally at every prime. Six is the least possible dimension for undecidability on closed simply connected manifolds. The proof combines a fixed universal Diophantine circuit with a symmetric trilinear cup form and Wall's realization theorem.

[Two additional recognition results](Recognition.md) give the first rational obstruction degree directly from the rational cup algebra of a finite simply connected target, and solve genuine extension to the two-sphere on four-dimensional pairs with at most one free top obstruction coordinate.

**Verification.** The topological and computability theorems have written proofs. Lean 4.33.0 independently checked [the symmetric tensor contraction equivalence](CupSquareCompiler.lean), with transitive axioms limited to propositional extensionality, classical choice and quotient soundness. The finite-dimensional topology, DPRM and Wall realization are outside this formalization. The broad conjecture for arbitrary relative Postnikov towers remains open in that generality, with Theorem 2 ruling out formulations that demand a solver-or-halting classification after arbitrary affine restrictions on the inputs.

**Executable template test.** The [extractor](template.py) accepts JSON. Variable indices start at zero, with the measured variables first. Each term supplies a list of exponents and a vector of coefficients. For example, the following template describes \(bx^2\).

```json
{"degree":3,"measured":1,"unknown":1,"outputs":1,"terms":[[[1,2],[1]]]}
```

With this JSON in `example.json`, run `python template.py example.json`. The output designates variable 1 for both free slots, labels the auxiliary sphere by variable 0, and gives multiplier 2 in dimension 6. Exponents \([2,1]\) instead give the linear branch with coefficient \(b^2\). The executable returns the polynomial data for the construction or the linear equations. The simplicial and Smith-normal-form algorithms are specified in the proof. Running [check_examples.py](check_examples.py) checks 811 templates and 3,125 small tensor evaluations with exact integer arithmetic.

# One-row canonization and ordinary AND rank

## One-row NAE

[Exact algorithms with a reference face cover](OneRowCofacialAlgorithms.md) gives an exact cut reduction for \(T(a,b,c)=(a\lor b\lor c)\land\neg(b\land c)\), the table obtained by changing one row of NAE. With a reference-face cover of size \(f\) on an incidence embedding of orientable genus \(g\), target counting and finding a word take \(2^{O(g+f)}\operatorname{poly}(N)\) time. The parameter allows arbitrarily many asymmetric tests. A cover of the pinned positions also gives exact conditional counts, shortlex search and exact uniform sampling. For read-two inputs, a small cover can be found in fixed-parameter time from the embedding. The two local signed-cut formulas were independently verified in Lean. [Formal components](FormalComponents.md)

## Ordinary generic rank

[Bounds from partial compatibility pivots](PartialPivotCapacity.md) proves the unrestricted ordinary bound \(R\ge 2m\) for \(m\le3\), with arbitrary auxiliary coordinates. In particular, a rank-four combined pencil can produce at most \(7\cdot 2^m\) points of the \(m\)-gate graph. For \(m=3\), this is 56 of the required 64 points. For \(m=4\), a hyperplane of restricted rank at most four gives at most 224 of 256. A codimension-two subspace of restricted rank at most two gives at most 128 of 256. The same work gives an all-\(m\) rank inequality based on the densities of feasible slices after a partial pivot, including the full \(2m\) bound for several graph-defined compatibility families.

[Two-equation normal forms and affine fibers](TwoEquationNormalForms.md) shows that a rank deficit with exactly two effective compatibility equations reduces to \((ab,uv)\) or \((ab,uv+aw)\), up to affine coordinates and a basis change. Tight divisibility in the mixed form makes every effective visible fiber an affine flat. The full rank bound holds in both forms if the visible map separates additively across the compatibility coordinates and their complement. [An independent normal-form analysis](TwoCompatibilityNormalForms.md) gives the full exclusion for a compatibility rank pattern of \(2,4,4\) on four-dimensional polar support.

[Mixed form](MixedTwoEquationRank.md) and [disjoint form](DisjointTwoEquationRank.md) prove rank bounds using the common radical of the restricted pencil. Both exclude a deficit when that common radical equals the ordinary generic radical after scalar extension. The bounds allow arbitrary effective dimension and arbitrary auxiliary coordinates. [Explicit constructions](SharpControlsAndRankDrops.md) attain the ordinary bound in both normal forms.

The general theorems are written mathematical proofs. The unrestricted rank-six case for four AND gates, the all-\(m\) ordinary rank bound, and P versus NP remain open.

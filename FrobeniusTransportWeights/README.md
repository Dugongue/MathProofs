# Frobenius weights of determinant-constrained transporters

A tensor isomorphism problem has a geometric space of transporters. Attach a finite cover to that space by pulling back the Lang isogeny of the determinant torus. Over each transporter component, the components of the cover form a torsor for a finite abelian group. Frobenius returning to that component translates the torsor by a well-defined determinant weight. Recording the length and weight of each cycle gives a measurement that applies before selecting any particular isomorphism. [Construction and main proof](FrobeniusWeights.md)

## What the measurement determines

- In extension degree \(e\), a cycle of length \(d\) and weight \(a\) contributes nothing when \(d\nmid e\), and contributes \(d\) copies of \(a^{e/d}\) when \(d\mid e\). The counts reconstruct the weighted cycles by Möbius inversion. Composable comparisons give an exact convolution, and independent products give a greatest-common-divisor and least-common-multiple rule for combining cycles.
- An explicit family of square tensors over \(\mathbb F_3\) has ordinary transporters in every extension, norm-one transporters precisely in even extensions, and absolute determinant-one transporters precisely in the extensions of degrees divisible by \(2^{t-1}\) at side \(2^t\). The same distinction occurs for determinant-constrained conjugacy of one Jordan block, whose geometric stabilizer is connected.
- One explicitly selectable prime-degree extension preserves the entire determinant profile of an arbitrary fixed-field tensor comparison, including prescribed norm values after the known power correction. The allowed degrees can be chosen above any polynomial threshold. The composite safe-degree theorem and the relative-base rule extend this result. [Arithmetic companion](ArithmeticWorld.md)
- For connected geometric stabilizers, a nonempty absolute determinant-one extension profile is a single divisibility cone. Its generator and the norm-one profile generator have exactly the same prime divisors, and their prime powers can differ. [Prime support proof](ArithmeticWorld.md#2-exact-prime-support-when-the-ordinary-stabilizer-is-connected)

The Lang torsor and its use for multiplicative characters are classical. The contribution here is the determinant measurement on transporter components, its composition laws and its application to the difference between norm and absolute orientation. The approach applies to other algebraic group actions, including quiver-representation isomorphism and matrix conjugacy.


An independent counting construction proves that ordinary and determinant-constrained TI over any fixed finite field are in every fixed modular counting class. Bounded-block decompositions handle primes other than the characteristic. In the characteristic, complete flags give an exact local algorithm through upper triangular actions on tensor coordinates. For \(\mathbb F_3\), a specific flag count modulo three is exactly the determinant-one decision bit. [Modular counting proof](OracleWorld.md)


A structural companion computes the connected determinant subgroup from the support lattice once rational maximal-torus weight algebras are supplied. It gives an ordinary-TI reduction when their relative multiplicities are logarithmic, including nonsplit tori. The resulting conditions can be checked directly on a class of graph tensors with scalar centroid. [Weight-algebra proof](StructuralWorld.md)

## The original TI question

For fixed \(\mathbb F_3\), take the open target to be a deterministic polynomial-time Turing reduction from determinant-one 3-TI on arbitrary inputs to ordinary 3-TI over the same field. An ordinary tensor realization of the determinant Lang cover would give this reduction. The safe-extension equivalence also permits any uniform norm-one algorithm using ordinary TI over the chosen extensions. The present work supplies exact reduction and descent laws for the signed predicate and isolates the cover realization as a separate mathematical step. The unrestricted collapse remains open.

[Verification, exact finite controls, and Lean scope](Verification.md)

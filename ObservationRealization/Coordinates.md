# Literal separation of inputs in coefficient coordinates

This construction gives an exact solution-space interpretation of the orbit test. An observer can receive its own input block in exactly one coefficient. No other variable is copied into that coefficient. A common pair of constant coefficients is available. Other constant coefficient directions may serve as selectors.

**Lemma 7.** Let $`I`$ be a finite set of private or selector directions and assign variables $`x_i`$ to direction $`i`$, allowing empty blocks. Give finitely many nonempty subsets $`D\subseteq I`$ finite lists of polynomials in $`(x_i)_{i\in D}`$. There is a split affine family with fixed reference such that

* coefficient $`i`$ depends only on $`x_i`$, affinely with a left inverse when $`x_i`$ is nonempty, and the two common coefficients are constant,
* on seeing the common pair and directions $`C`$ the inverse ideal of the reference orbit closure is exactly the sum of the listed ideals for $`D\subseteq C`$, extended to the observed variables,
* the same equations characterize actual strict and full equivalence over every commutative $`k`$-algebra,
* all stacks are maximal, including on oblique spaces, and all independent pencils are equivalent.

### A one-loop test

For a polynomial column $`p`$ make an operator $`N`$ on a chain of vector spaces with only adjacent forward arrows. The first space is $`k`$, the last the column space of outputs. Each interior space is the direct sum of a source copy, scratch positions and the output space. Start by source inclusion and finish by output projection. On a monomial use successive elementary additions into fresh scratch positions, each adding the preceding value times one variable. Then add the result times the coefficient into its output. A constant uses the source directly. Each addition is one separate arrow. Add unused elementary additions on private scratch pairs displaying each required variable. Thus each column of $`N`$ involves at most one variable and the parameter embedding has a coordinate left inverse.

The power at the length of the chain has just the column $`p`$. Transport the interiors to the last interior space by the remaining products of elementary matrices. The interior arrows become identities, the first becomes $`(1,c,p)^{\mathsf t}`$. A common shear subtracts the scratch part $`c`$ using the source. All changes have polynomial inverses. Use the resulting normal model with $`p=0`$ as reference, regardless of whether a solution exists. The terminal-power equations on its conjugacy closure generate the required ideal after substitution. Conversely modulo the generated ideal the displayed changes give an actual isomorphism, so every orbit equation vanishes. This is equality of ideals, not just on field points.

### Assigning each entry to its own direction

Use one label for each listed subset, the span of its directions and the common pair. We can use the fixed-coefficient part of [Theorem 4](Subspaces.md) with a simpler inner system. For each label take the first two inclusions on $`S\oplus S`$ as before, $`S`$ the space of the operator $`N`$. Use $`A_3=(N,0)^{\mathsf t}`$ in block column notation, meaning $`A_3(v)=(Nv,0)`$. Higher arrows vanish. Order the basis of the label with the common directions first and some private or selector direction third. The first two arrows still reduce the classification exactly to conjugation of the loop. The recovery of ideals by fixed supports and intersections uses neither distinct spectra nor common third coordinates. Those hypotheses of Theorem 4 were used for smooth product comparisons, which we do not assert for this simplification.

Recall that in quotient coordinates a column is a tuple $`w_i`$ satisfying
```math
 \sum_i N_i^* w_i=0
```
where $`N_i`$ now denotes the quotient inclusion from slot $`i`$, not the loop operator. Eliminating the first half of slot one makes every $`N_j`$ for $`j\ge2`$ an ordinary coordinate inclusion. Only $`N_1`$ depends on the parameters. Each scalar row of $`N_1^*w_1`$ uses at most one variable, since its variable coefficients come from just one column of the original $`N`$.

For each such scalar equation solve for the corresponding coordinate of the slot-$`j`$ part of $`w_j`$, **choosing $`j`$ separately for that equation**. If the equation involves a variable in block $`x_i`$, choose the private direction of $`i`$. Otherwise choose the second common direction. These pivots are distinct unit entries, and no selected coordinate appears in any other equation. The vector $`w_1`$ remains entirely free. A variable now occurs only in its own coefficient matrix. Its unused elementary addition makes it readable there. These pivot choices differ from the fixed slot-two choice only by a polynomial change of column frame with polynomial inverse, since both freely parametrize the same kernel. Use the same pivot list for the reference.

Add free columns in the directions outside the label as in Theorem 4. The hidden-block trivialization works over the polynomial ring by the same hyperplane splitting, since the first two inclusions are unchanged. In particular if some variables are omitted one may set them to zero in that trivialization: the observed entries are literally independent of them. For variables not already displayed, add a redundant singleton label with zero polynomial and unused elementary additions. Repeated labels can be combined in one longer column. The direct sum and the construction of [Theorem 3](Envelope.md) preserve the exclusive use of each variable in its own coefficient, since the only varying block at $`z`$ is $`B\otimes Q(z)`$. Transposition does as well.

The one-loop argument and the fixed-support recovery prove the stated ideal formula. Visible conjugations lift through the two inclusions and quotient frames. Hidden systems are polynomially equivalent to constants. Both changes lift strictly through the outer construction. This proves the universal solution-ring assertion. The converse follows from the generic group identities. If there are no private directions the unrestricted point is realized by a constant pencil. Extra unused constant directions may always be added to work in dimension at least three.

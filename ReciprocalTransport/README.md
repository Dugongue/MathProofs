# Reciprocal transport and symbolic exclusion

AI-assisted informal proofs. The bounds depend on ranks of explicit mathematical tables. No polynomial rank bound for general graph isomorphism is claimed.

## Transport theorem

Let a permutation group $G$ on $n$ points be given by generators. Fix a deterministic stabilizer chain and ordered transversals with consistent product convention, so every element occurs exactly once as a product of $m\le n$ letters, one from each level. Use a singleton level for a trivial group. Ordinary permutation group algorithms supply these lists in polynomial time. Allow a fixed coset multiplier.

For graphs $A,B$ let $C(g)$ count mismatches between $gA$ and $B$ on ordered pairs. One may include vertex colors and polynomially many additional Boolean tests on images of one or two specified points. Each failed test adds one. Define

$$
H(g)=\begin{cases}1/C(g)&C(g)>0,\\0&C(g)=0.\end{cases}
$$

At each cut form a matrix with rows indexed by prefixes, columns by suffixes and entries $H(g)$. Write $r$ for the maximum rational rank. Then the exact number of solutions and a first solution in product order, if present, are computable deterministically in polynomial time in the input size and $r$.

Indeed $C$ has a polynomial width matrix product representation. Each test reads the action on ordered pairs by multiplying permutation matrices between a vector of outcomes and a coordinate vector. Sum by direct sums. The [learning lemma](Learning.md) applies because the two pointwise equations

$$
C^2H=C,\qquad CH^2=H
$$

have exactly the specified solution everywhere, including at cost zero. The table $1-CH$ is the solution indicator. Summing the letter matrices at each level contracts this table to the count. Fix successive letters by selecting the first with positive completion count.

For decision a known polynomial bound **only on negative instances** suffices. Stop if the lemma certifies that this rank bound has been exceeded, in which case the input must be positive. This implication needs a bound valid for every negative input in the class under consideration.

## Removing multiplicity

For $G=S_n$ and a given subgroup $U\le\operatorname{Aut}(A)$ add the tests

$$
g(i)\le g(j)\quad (j\in U_{<i}i),
$$

where $U_{<i}$ fixes earlier points. These select exactly the least permutation among the elements of each $gU$. Indeed the first changed coordinate of a smaller tuple witnesses a failed inequality, and a failed inequality provides a smaller tuple by right multiplication. The new count is $|\operatorname{Iso}(A,B)|/|U|$. For $B=A$ it equals one exactly when $U$ is full.

This gives a total unambiguous verification rule for any fixed polynomial rank cutoff and deterministic chain convention. Guess a subgroup of the graph automorphism group in a unique encoding. For each $i$ and each possible image of $i$ under its earlier-point stabilizer record the lexicographically least element of that stabilizer realizing the image, with fixed blanks elsewhere. Check the generators as automorphisms and recompute this whole table from the generated group by successive orbit minimization. Stabilizer decomposition proves generation and hence uniqueness of the encoding. Run the normalized self-count within the cutoff and accept only on count one and the desired order predicate, for example square order. A cutoff failure rejects. Soundness holds for every guessed subgroup. Completeness needs the rank bound only at the true full group.

For a phase-shift test one can instead enumerate all bijections between the specified successive phase classes as a coset of a direct product of symmetric groups. The same inequalities for a known phase-preserving kernel retain exactly one solution when a shift exists. See the [rank limitations and alternative tests](Limits.md).

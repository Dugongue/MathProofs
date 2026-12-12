# Local tests, group products and effective dynamics

The notes below extend the [first applications](Crossovers.md). Several arguments first suggested by the December results admit proofs independent of them. The sections distinguish these from implications that require the [released manuscripts](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/history.md). All proofs here are informal. Priority, practical complexity and independent verification of the manuscripts are outside the claims.

## Three subgroups and commutator length

**Start with [three abelian retracts](Triple.md).** In a fixed power of the integral Heisenberg group, membership in the product of three fixed abelian subgroups can encode an arbitrary computation. The targets can be powers of one central generator and all finite quotients can pass. This addresses the three-factor question recorded by [König, Lohrey and Zetzsche](https://arxiv.org/pdf/1507.05145#page=12) and [Roman’kov](https://doi.org/10.1515/jgth-2023-0119).

* [The smooth rational family](RationalFibers.md) supplies the quadratic equations. The sections over the two localizations work for every parameter. The family is smooth over the entire integral parameter line, even at two.
* [Primitive central directions](Directions.md) encode every computably enumerable set in a single fixed product by varying a slope. Testing whether a whole cyclic subgroup lies in a related fixed product is complete at the second universal level of the arithmetical hierarchy.
* [Commutator length](Length.md) distinguishes length $g$ from $g+1$ for each prescribed $g\ge1$ in a fixed group depending on $g$. The profinite answer is always $g$. The construction normalizes a symplectic frame, generalizing the determinant normalization in [Manin’s Q-SKEW](https://arxiv.org/pdf/2007.10632#page=17).

These reductions use ordinary Diophantine representation. They do not eliminate the square-test input to the more restrictive [diagonal construction](SmoothDiagonal.md).

## When local counts recover global answers

In the normalized skew problem the rank is that of the finite coordinate algebra over the integers, with reduced rational fiber.

| Rank or input | What can be recovered |
|---|---|
| [Through four](SkewCount.md) | The minimum normalized count at good primes equals the integral orbit count. |
| [Through five](SkewMoments.md) | Two weighted prime averages using the first and third powers of the counts suffice. There is an explicit finite cutoff allowing a prescribed number of errors. |
| [Six and higher](SkewMoments.md) | Identical normalized schemes at every completion can hide a discrepancy of two integral orbits. Mixed moments can still test equality of permutation characters. |
| [Complete matrix data over number rings](InnerRank.md) | Prescribing all ordinary products can cost one more summand globally than locally. Alternating determinant sums always attain the field rank bound. |

The explicit prime ranges and small representative bounds use the December Dedekind zeta hypothesis. The rank-six counterexample and the algebraic factorization criteria are unconditional.

## Removing a dimension restriction

[Exponential zero tests](AllExponents.md) is the update to read alongside the earlier algorithms. The effective Vojta manuscript supplies a route to arbitrary finite numbers of bases, summands and index variables for sums of algebraic exponential monomials. The proof there uses logarithmic differentials. An independent argument uses [high powers and jets](SparsePowers.md), then passes to units by a finite coset decomposition in [integral curve domains](CurveDomains.md).

This removes the old fixed torus restrictions from the algebraic zero tests in [weighted automata](WordTests.md), [switching times](Schedules.md), [quantum thresholds](Quantum.md), [Pell congruences](PellJets.md), [tensor isomorphism](TensorLists.md) and [block quotients](BlockQuotients.md). It leaves the other hypotheses in those notes intact. In particular, arbitrary factors polynomial in the free indices are outside this deduction.

## What changes under iteration

[Pell rigidity](PellRigidity.md) shows that when the Zariski closure of the integral graph is irreducible, the total deterministic update on copies of the specified Pell group is monomial up to translation. A disconnected correspondence on just two copies can make hitting one fixed point undecidable. The classification and the obstruction have elementary proofs. The diagonalizable algorithm for more general polynomial targets uses effective unit equations.

There is a different rigidity phenomenon for [cellular automata](BlockQuotients.md). For sixteen elementary rules there is no proper nonconstant quotient by disjoint blocks at any positive time stride. This is an elementary statement, restricted to the specified block model. The exponential algorithm is useful when the rule itself varies with parameters.

## Reproducible small checks

For the three-subgroup construction use $L(u,v)=(u,v,u+v)$,
$$
 D(s)=(s_3-s_1-s_2,2s_1-2s_2),\qquad
 \lambda(u,v)=(u+2v,u-v).
$$
This gives eleven Heisenberg factors and the target $(uv+u+2v,u^2-v^2)$. Direct multiplication verified the homomorphism identities on every ordered pair from $\{-1,0,1\}^5$ for each of the three maps, 177,147 comparisons in total. The corresponding left inverses passed all 729 evaluations. With $s=-Q(L(u,v))$, the products matched the indicated targets for all 10,201 pairs $-50\le u,v\le50$. These computations check conventions and signs in an example. The reductions in the notes establish the general statements.

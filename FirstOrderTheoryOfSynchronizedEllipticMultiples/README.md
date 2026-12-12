# The full first-order theory of synchronized real and p-adic elliptic multiples

**Status.** Conditional written proof under [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). The arithmetic input is [effective Mordell–Lang for finite maps](../EffectiveMordellLangForRationalLiftsThroughFiniteMaps/). No logarithm independence conjecture or p-adic exponential decision theorem is needed.

## 1. The theorem

Take finitely many distinct rational places v, including the real place if desired. At each choose an elliptic curve E_v over the local field K_v=ℝ or ℚ_p and a point P_v with algebraic data in that field. The curves and points may vary with the places. Use separate field sorts with their field operations, algebraic parameters and real order where applicable. Add one copy of the additive group ℤ with constants and the maps

    n ↦ [n]P_v

in projective coordinates. The integer sort has no order.

The full first-order theory is decidable. In particular, naming a single relation consisting of all simultaneous tuples ([n]P_v)_v on the local fields gives a decidable expansion. One can take an arbitrary finite set of completions of a rational elliptic curve with the same rational point. Quantifiers over different local fields and the shared integer indices can alternate freely.

One can further name predicates on index tuples for rational lifts of algebraic group expressions through finite morphisms over number fields, including on other semiabelian varieties. These become Boolean combinations of lattice cosets by the cited finite-map theorem and so require no order on ℤ.

## 2. Local closure on a progression

We first record what is special about one elliptic direction per place. For every integer progression n=s+Mt with M>0 we can effectively refine it into finitely many progressions such that the closure of each simultaneous orbit is a **product of semialgebraic sets**, unchanged on deleting finitely many t.

For torsion points fix the images by residues. Torsion tests use the point-relation algorithm in [§4 of the finite-map proof](../EffectiveMordellLangForRationalLiftsThroughFiniteMaps/). For a real point of infinite order refine to put the step in the identity component. This component is a circle by compact connected one-dimensional Lie group theory. Every nonzero multiple of the step generates a dense subgroup of this circle. The components are effectively semialgebraic.

At a finite place use an integral Weierstrass equation. With local parameter z=−x/y at the identity, the subgroups E_j of formal depth j correspond to p^jℤ_p under the [Weierstrass formal group](https://www.rnta.eu/Algiers2026/Notes_on_elliptic_curves.pdf). Use j≥2, also at p=2. The formal logarithm there is an additive isometry. Indeed integrating the invariant differential with integral coefficients gives Z plus terms a_i Z^i/i with a_i integral for i≥2. On p^jℤ_p the nonlinear part is a strict contraction, giving both isometry and surjectivity. These E_j are effectively semialgebraic, using the branch at infinity where both −x/y and −1/y have positive valuation, and imposing the indicated depth on z. Include the identity itself.

A nonzero multiple of the step lies in E₂ by compactness and openness. Find it by search. Refine simultaneously for all primes. For the resulting step Q at a nontorsion prime let d=ord_p z(Q). Its closure is exactly E_d since its logarithm generates a dense subgroup of p^dℤ_p. Every nonempty relative open subset of the local translate is visited along a full further p-power progression of t, by continuity of the logarithmic parametrization. For several primes, combine these progressions by the Chinese remainder theorem. On the combined progression the real direction still visits every nonempty relative open subset infinitely often. This proves the product assertion.

## 3. Bounded formulas and exact zero tests

Call a formula bounded when all its quantifiers are over the integer sort and its atoms are integer linear equations and congruences, or semialgebraic tests on local field parameters and the points at integer indices. These tests can be expressed in finitely many affine charts. For bookkeeping allow point arguments at rational affine forms of the indices on branches where they are integers. This convention adds no expressive power.

With only algebraic local parameters a polynomial zero test on these points is an effective Boolean combination of integer lattice cosets. Indeed use the closed-subset case of the finite-map theorem on powers of the elliptic curve, with each affine chart condition expressed constructibly. Rational affine arguments can be handled on residue classes. This also applies to determinants of vectors of monomials evaluated at several tuples of points.

For arbitrary local parameters w one can describe the zero set of P(w,X) on index tuples by finitely many **sample tuples**. Here X denotes coordinates of the points. Choose a finite monomial list V(X) so P is linear in V. Among tuples giving zero, choose a basis for the span of the corresponding V-vectors. The length is bounded by the list size, with the empty basis allowed. Validity of the samples is a bounded formula in w and the sampled indices. Require vanishing there, independence, and inclusion of the vector at every zero in the span. Once valid samples are fixed, the zero test is exactly the span test by minors, hence an arithmetic coset condition by the preceding paragraph. Simultaneous zeros are treated by the same construction with a common monomial list. Chart domains are imposed on the samples and the original arguments.

For a single local variable Z to be projected, treat the remaining local parameters as w. Outside the countable exceptional set

    P(Z,w,X)=0 for some tuple of indices with P(·,w,X) not identically zero,

vanishing is equivalent to simultaneous vanishing of the coefficients in Z. This last test is handled by samples independent of Z. In all other local fields use the sample procedure directly. There are only finitely many polynomial schemes in any one step, and their exceptional sets can include all integer arguments and sample choices.

## 4. Eliminating the index quantifiers off the exceptional sets

Let θ(Z,w,n) be bounded. We compute finitely many branches with extra sample indices and bounded validity conditions independent of Z. At least one valid choice always exists. On any valid choice, away from a countable union of the specified exceptional schemes, θ is equivalent to a matrix with no quantified indices. The equivalence holds for all assignments to its free indices.

Process an innermost integer quantifier, reducing to an existential by negation. Use real or p-adic elimination locally to write atoms by polynomial zeros and signs or power classes. Split the zero tests using §3 and set aside the validity conditions outside the entire process. The samples range over all assignments of the original varying indices so they have no hidden dependence on an inner bound variable. Use locally closed algebraic charts with open chart domains on the projective curves, allowing overlaps. Rational denominators on these domains are nonzero. Chart exclusions, if needed for a disjoint presentation, are themselves algebraic tests treated by §3.

On each resulting branch the integer restrictions are Boolean combinations of linear equations and congruences. All remaining local tests are open in the varying point coordinates, since signs and nonzero power classes and their complements among nonzero elements are open. A forced equality has already been replaced by the arithmetic tests on actual indices, so it places no closed condition on the nearby local variables used to test openness. Distribute the Boolean operations into conjunctions.

To project one integer t, first split remaining variables and t into residues clearing the denominators of all rational affine point arguments. Equivalently use new variables for their integer quotients on each residue and substitute back after projection. A nontrivial equation in t fixes it by a rational affine form subject to a divisibility condition. Otherwise split into the allowed residues modulo all congruence moduli. Disequalities remove only finitely many t after treating parameter-only cases.

On a remaining progression each local point argument is a fixed translate of a fixed integer multiple of the orbit point in the progression parameter, by the group law. These operations are continuous. By §2 the simultaneous open conditions can therefore be satisfied exactly when their inverse images meet the appropriate local closure factors. This is a finite disjunction of separate semialgebraic projections in the respective fields, computable by field elimination. Finitely many removed times have no effect.

The result again has integer linear tests and semialgebraic atoms on the remaining point arguments. Repeat, taking new samples and exceptional schemes for newly produced polynomials. The set-aside validity tests are retained and never reprocessed in this loop. This proves the reduction. If no field variable is being projected and all parameters are algebraic, no exceptions or samples are needed.

## 5. Eliminating the field variable exactly

In the reduced matrix, with parameters and samples fixed, the condition on Z is semialgebraic in its own field. Having nonempty interior is a bounded test by local elimination, branching on the finitely many atoms in the other fields. If it has interior then some point avoids the countable exceptional union because all local open balls are uncountable. The original formula holds there.

Include also the zero schemes of the final local polynomials among the exceptions. Outside them the final matrix is locally constant as a function of Z, since identically zero polynomials remain zero and other tested values are nonzero. Thus any solution outside the exceptional union gives the interior case.

For exceptions, existentially choose the indices in one of the polynomial schemes and require the polynomial in Z to be nonidentically zero. Its roots are selectable by finitely many partial semialgebraic functions. Use real ordering or [p-adic definable choice for finite fibers](https://homepages.math.uic.edu/~marker/math512-f18/vf-7.pdf). These selections can be found by searching for graphs and verifying the selection conditions by field elimination. Substitute each selection in the **original** bounded formula, requiring that it be defined. This is again a bounded formula, since the selection is a semialgebraic function of field parameters and the new indices, fixed before the original index quantifiers run.

Take the disjunction of the interior case and all root cases, with valid sample choices. This removes one field quantifier. Iteration from the inside out gives a bounded sentence with only algebraic parameters. Finally the exact version of §4 decides that sentence. This proves the theorem.

The restriction to one orbit direction per local field is used in §2. An arbitrary analytic subtorus of a higher-dimensional p-adic group need not have a semialgebraic description, so the same projection step is not asserted in that generality.

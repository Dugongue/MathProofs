# Deciding the p-adic field with arbitrarily many independent power predicates

**Status.** Conditional written proof using [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex) for the arithmetic equalities. For one discrete coordinate we use [Mariaule's discrete quantifier elimination, Theorem 2.2](https://arxiv.org/abs/1803.10564). The dense coordinates are handled directly below. The result addresses the general single-group question in *IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable* and goes beyond the [two cyclic groups](https://arxiv.org/abs/1905.11146) in the independent case.

## 1. The result

Fix an odd prime p. Let u₁,…,u_r be multiplicatively independent algebraic p-adic units in ℚ_p. Optionally let δ in ℚ_p be algebraic with positive valuation. With separate predicates for the indicated groups, the full first-order theory of

    (ℚ_p,+,·,0,1, u₁^ℤ,…,u_r^ℤ, δ^ℤ)

is decidable, uniformly in the finite list. Algebraic parameters in ℚ_p may be named, specified by polynomials and isolating balls. There is no bound on r.

Consequently a single predicate for **any finitely generated multiplicative subgroup of algebraic elements of ℚ_p** gives a decidable expansion. Indeed compute a generator of its valuation image and a lift δ if that image is nonzero. Compute a basis modulo torsion for the unit kernel by algebraic multiplicative relations. The original subgroup is a finite union of translates of products of the resulting cyclic groups. The same decision result holds if one names any additional subgroups commensurable with coordinate subproducts in a common basis. A finite-index subgroup of a product contains a fixed power of that product, and the needed cosets are computed by integer linear algebra.

The separation of the bases matters. We do not assert decidability for arbitrary families of overlapping subgroups or for two independent discrete bases.

## 2. The base language and integer indices

After splitting into finitely many cosets, take each u_i in 1+pℤ_p by powering it by p−1. Write D=δ^ℤ if a discrete coordinate is present and k=ord_p(δ). Use as base structure the p-adic field with Macintyre power predicates, and, when present, D and the section

    λ(x)=δ^(ord_p(x)/k)

on nonzero x of valuation divisible by k. Set λ=0 elsewhere. This totalization is definitional. D membership itself is x≠0 and λ(x)=x. The base admits effective quantifier elimination by the discrete theorem cited above, or ordinary p-adic elimination when D is absent. For effectiveness in the former case, its axiom scheme with trivial torsion is recursive using the p-adic type of the algebraic δ. This type is decidable by isolation and p-adic elimination. Search for proofs of equivalent quantifier-free formulas. Ground terms are evaluated on algebraic numbers since λ of such a number is zero or a known integral power of δ. Other algebraic constants can be treated as free parameters until evaluation.

Use one auxiliary copy of the additive group ℤ per base, with congruences, integer constants and the map n↦u_i^n or h↦δ^h. These index sorts have **no relations between different sorts** except by way of their images in the field. On the discrete sort we may also use order. Call a formula bounded if all quantifiers are over these integer sorts, using as atoms same-sort integer linear tests and arbitrary base-definable field tests on field parameters and images of indices. The latter tests can always be put through base quantifier elimination. The requested predicates already have bounded definitions.

We will eliminate a single field quantifier from any bounded formula. The other field variables will be arbitrary parameters, which is necessary for iterating the argument. The key is to recognize zero tests separately from open tests, including the zero inputs of λ.

## 3. Algebraic equalities split across the independent bases

For any polynomial in a tuple of powers with algebraic coefficients, its integer zero set is a computable finite union of products of lattice cosets, with one factor per index sort. Initially the [effective torus lemma, §2](../PadicMultipleReachabilityAtArbitraryLogRank/) gives arbitrary lattice cosets. Enlarge each coset to the product of its projections onto the separate sorts. To justify this, translate the polynomial to the subgroup of the coset and collect its monomials by coincident characters there. Each group sums to zero by linear independence of distinct group characters. If a ratio of two characters is one on that subgroup, multiplicative independence of the bases implies its exponent in each individual base vanishes on the corresponding projected subgroup. This uses the nonzero valuation of δ as well. Thus the same cancellations hold on the enlarged product. Such products are described by same-sort linear equations and congruences.

The following device handles arbitrary field parameters w, with no effectiveness assumptions on their values. For a polynomial P(w,X) let V(X) be the vector of its finitely many monomials in X. Here X ranges over tuples of powers in the indicated sorts. Choose a list of at most dim V sample tuples of indices a whose V-vectors form a basis of the span of the vectors at all zeros of P(w,X). A list of length zero is allowed. Its validity is a bounded formula in w,a. Require each sample to give a zero, require independence, and require every tuple giving a zero to have its vector in that span. These are polynomial tests and integer-sort quantifiers. Valid samples always exist.

Once valid samples are fixed, the condition P(w,X)=0 is equivalent to membership in their span. By minors this last test involves **only powers including the sampled powers**, with rational coefficients. It is therefore covered by the preceding product-of-cosets procedure. The same device works for simultaneous coefficient equations by using the union of all monomial lists and sampling the common zeros.

## 4. Removing index quantifiers for a generic field variable

Let z be the single field variable to be projected and w the other field parameters. We describe a reduction of a bounded formula θ(z,w,n), where n are any free indices. The output uses finitely many branches with auxiliary index samples a, validity conditions on w,a independent of z, and a quantifier-free matrix in the base and the index sorts. On each valid branch it agrees with θ outside an exceptional set of z of the following kind:

    z is a root of P(Z,w,X), nonzero as a polynomial in Z,
    for some tuple X of powers.

There are finitely many polynomial schemes, with arbitrary index tuples, so the union is countable for fixed w. The exceptional union can include all choices of auxiliary samples. This allows the reductions to work simultaneously for every index assignment. For each w at least one branch has valid samples.

Process an innermost index quantifier, using negation to treat universals. Before doing so rewrite every occurrence of D by λ and flatten nested λ terms in order from the inside out. At a λ node the argument is a polynomial expression in ordinary field parameters, the index powers and previously evaluated λ values. Branch on each value being zero or nonzero. For the purpose of testing polynomial identities treat every earlier nonzero λ output as a **raw power δ^h** with its own discrete index h. Products, inverses on nonzero inputs and other rational expressions may be cleared of denominators with separate zero branches.

For each resulting polynomial P(z,w,X) whose vanishing is tested, including each λ input, outside the indicated exceptional scheme vanishing means that all coefficients in z vanish. Use §3 for these coefficients. The resulting decisions are Boolean combinations of same-sort linear equations and congruences, using the samples as additional parameters. Their validity tests stay outside the entire index elimination and are independent of z. All currently bound indices are included among the arguments of the sampled zero sets, so the samples do not depend on a hidden bound variable.

### The open conditions

Here is the precise handling of λ when projecting a unit index. At an input forced to be zero use the value zero, with the corresponding linear tests from §3. At a nonzero input keep the actual polynomial and impose nonvanishing. Its valuation class modulo k and its λ value are locally constant there. A zero output for a nonzero input is the case of the wrong valuation class. At a nonzero output, tests on its raw exponent h in the discrete sort are definable in the base on that output. Indeed δ^h encodes h by its valuation, and linear relations, inequalities and congruences of these valuations are definable. Substitute those tests on the computed λ outputs. They are locally constant on this branch.

At a final polynomial atom, if its value is forced to be zero use the appropriate constant truth value. Otherwise require its actual nonvanishing and use the indicated power-class test or its complement on the nonzero field. These tests are open there. After distributing the finitely many branches and the product-of-cosets conditions, the result is a disjunction of conjunctions of linear index tests and base-definable tests open in the varying unit-power coordinate. This follows successively at each node. In a forced-zero branch the polynomial equality itself is replaced by the linear tests, so it does not impose a closed constraint on nearby field points. The replacement is required to be exact only on actual powers. The continuous extension of that branch is used for testing whether it meets a dense progression of powers.

### One index at a time

For a quantified unit index t the linear tests involving it all lie in its own sort. A nontrivial equation fixes t by dt=L in the other indices of that sort, with d positive. Test divisibility and substitute the unique d-th root of u_i^L in 1+pℤ_p for its image. This root exists on the congruence branch, is unique by torsion-freeness there, and is semialgebraically specified. Base elimination removes the auxiliary root. If there is no such equation, split t into residues modulo a common modulus M for the congruences. Disequalities delete at most finitely many t after separating the parameter-only tests. The remaining powers on t≡s modulo M are dense in

    u_i^s (1+p^b ℤ_p),      b=ord_p(u_i^M−1).

This follows by the principal-unit logarithm and density of ℤ in ℤ_p. The open tests have a solution precisely when they meet that ball, a base question. Eliminate the corresponding field quantifier in the base language.

For a quantified discrete index there is an even simpler step. Quantify its image in D in the base and express all discrete linear tests on the corresponding valuations. No continuity is needed for this projection. In either case the result again consists of base tests and same-sort linear tests. Repeat for the next index, adding samples and exceptional schemes as needed. The number of original index quantifiers decreases. Newly introduced validity conditions are retained separately and never processed in this loop. This proves the reduction of §4.

## 5. Projecting the field variable exactly

Choose valid samples in one of the finitely many branches. For fixed w,n,a the remaining matrix defines a subset of the field in z. Its having interior is a base-definable test with the index tests as Boolean parameters. If it has interior, the open set cannot be covered by the countable exceptional union, so some z satisfies the original formula.

For the converse mechanism enlarge the exceptional list by the polynomial schemes from the final quantifier-free base tests. Away from this list their truth is locally constant in z. Indeed each flattened polynomial input which vanishes is then identically zero in z with the earlier discrete outputs fixed. Nonzero inputs and the earlier outputs retain their branches on a neighborhood, by induction on λ depth. All final power tests on nonzero values are locally constant. Hence any successful z outside the enlarged list gives interior.

Inside the list choose the auxiliary indices witnessing a nonidentically-zero polynomial in z and take each of its finitely many roots in ℚ_p. These roots are uniformly selectable by semialgebraic functions using [p-adic definable Skolem functions for finite fibers](https://homepages.math.uic.edu/~marker/math512-f18/vf-7.pdf). They are effective by searching for graph formulas verified by ordinary p-adic elimination, removing previously selected roots and iterating up to the degree bound. Substitute each partial function in the **original** bounded formula and require that it be defined. This branch is bounded, since the selections depend only on field parameters and the chosen indices, and their use inside base tests can be eliminated in the base. There is no need to redo the generic procedure on this branch for the same field quantifier.

Thus the disjunction of the interior test and these exact root cases, with existential sample choices and their validity tests, is bounded and equivalent to ∃z θ. Negation handles universal field quantifiers.

## 6. Closing the decision algorithm

Eliminate innermost field quantifiers by §5 until only a bounded sentence is left. Now every field parameter is algebraic. Repeat the index elimination in §4, using §3 directly on the actual algebraic coefficients, without any generic variable, samples or exceptional sets. Each step is exact. Evaluate the remaining ground base sentences. This proves the claimed decision result.

The algorithm uses one discrete section throughout. The reason multiple independent unit coordinates are allowed is that every zero condition on raw powers separates by base before the open tests are projected. A relation synchronizing the integer exponents of two independent bases is outside this argument.

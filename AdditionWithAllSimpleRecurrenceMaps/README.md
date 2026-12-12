# Addition with all simple recurrence maps, and failure after one repeated root

**Status.** Conditional written proof for the decision and sparsity results, assuming [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). The undecidability result is unconditional. This extends the power predicates in *IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable*. For background see [Hieronymi–Reitmeir–Wang on powers](https://arxiv.org/abs/2602.19602) and [Conant on multiplicative sets in additive groups](https://arxiv.org/abs/1704.00105).

## 1. Two sorts

Give the **index sort** ℕ its addition and order, or any effective first-order expansion of that structure. Give the **value sort** ℤ addition, additive inverse and integer constants, without order. Allow the following maps from finite powers of the index sort to the value sort, without an arity bound:

    E(n₁,…,n_r) = Σ_j c_j ∏_i α_ij^n_i,

where the c_j are algebraic, the α_ij are algebraic integers, and E is integer-valued. Zero bases can be used with 0^0=1. Piecewise definitions on Presburger sets are allowed.

**Theorem.** The first-order theory of this structure is effectively reducible to the first-order theory of the index sort alone. Every definable relation on index tuples is effectively definable on that sort alone. In particular the full two-sorted theory with Presburger indices is decidable, including alternating quantification over indices and values.

Consequently the one-sorted theory of additive integers with predicates for the ranges of all simple integer linear recurrences is decidable. One may simultaneously name images of tuples of such maps on Presburger sets, with shared indices and linear relations among the indices. For example one can name

    {(F_n, 2^n 3^m, 5^(n+m)) | 0≤m≤n}

where F_n is the Fibonacci sequence, and ask arbitrary first-order questions using this relation and other recurrence images. The bases need not be independent.

Every unary definable set of values with fixed parameters differs from a periodic subset of ℤ in at most O_eff((1+log N)^C) elements of [−N,N]. Its natural density on either ray is a computable rational when the index theory is decidable.

**Boundary.** Even with ordinary Presburger indices, just the simple map (n,k)↦2^n 3^k and one additional recurrence n↦n2^n make the theory undecidable. The extra recurrence has a single characteristic root of multiplicity two.

## 2. Sparse sets of sums

Let Γ be a finitely generated subgroup of K* in a number field, and let b be fixed. Among the rational integers z with |z|≤N, at most

    O_eff((1+log N)^C)

are sums of at most b members of Γ. We give the height argument because the elimination below needs simultaneous avoidance of several such sets, even in prescribed residue classes.

Enlarge a finite S to make Γ a subgroup of the S-units. For z≠0 delete all vanishing subsums from a representation z=x₁+⋯+x_d, repeatedly if needed, until no nonempty subsum vanishes. In the torus of coordinates (x₁,…,x_d,z) this means the defining signed sum vanishes but no nonempty proper subsum of it does. Indeed a subsum involving −z has complement a sum of x_i.

For every such point,

    Σ h(x_i) ≤ C₁ (1+log |z|)

with computable C₁. To prove this, on an irreducible closed subvariety Y of the signed-sum hypersurface take the connected translation stabilizer B. The coordinate characters restricted to B must all agree if Y contains a point with no vanishing proper subsum. Translate that point by B and use independence of distinct characters as functions. Each group of coincident characters gives a vanishing subsum, so there can be just one group. Hence B is either trivial or the diagonal torus. The other stabilizer cases contribute no points.

Pass to Y modulo B. With diagonal B the quotient coordinates are the ratios x_i/z. With trivial B keep all coordinates. The quotient has finite stabilizer. For positive dimension its logarithmic canonical bundle L is big by [Abramovich's theorem](https://www.numdam.org/item/CM_1994__90_1_37_0/), using a resolution and only the boundary above toric infinity. Write H for the sum of the coordinate heights on a product of projective lines. With m sufficiently large use the big bundle mL−H, exact tensor height m h_L−h_H and tolerance 1/m in Theorem A. Cancellation gives

    h_H ≤ m (d(K) + N^(1)(D) + C₂)

off a computable proper closed subset, after enlarging K for the fixed geometric data as needed. At good places boundary contacts occur only above prime divisors of z, so their normalized total is at most log |z|. Fixed bad places can be excluded. The ratios recover x_i using z, costing at most its height again. A zero-dimensional quotient has bounded height directly. Pull back exceptional subsets and recurse in strictly lower dimension, as in [the effective escape argument](../MonadicTheoryOfPadicLinearOrbitWords/). This proves the bound.

The free part of the S-unit group is a lattice in its logarithmic coordinates, with norm bounded by a fixed multiple of height. Thus only polynomially many in 1+log N choices for each x_i are possible, with effective constants by computing an S-unit basis and bounding the inverse of a nonsingular logarithm minor. Sum over d≤b and include zero. This proves the sparse-set assertion.

In particular for a fixed nonzero integer a and a fixed finite list of exponential maps and integer constants, the set of x with

    a x = c + Σ_j b_j E_j(n_j)

for some indices has zero density in every arithmetic progression. Include all nonzero coefficients, constants, signs and bases in Γ. The number of summands is bounded even when the indices range freely. The same conclusion holds after a finite union.

## 3. Eliminating a value quantifier

Add ordinary fixed-modulus congruences on the value sort as definitional abbreviations. Work from the inside out. When eliminating ∃x on the value sort, the remaining quantified variables in its matrix can all be index variables, with arbitrary alternation. Its value atoms are linear equalities or congruences in x, the other value parameters and values of the named maps. Rename bound variables to avoid capture.

Choose a common multiple M of all moduli. Consider first each residue of x modulo M. Substitute the residue in all congruences and replace every equality with nonzero x-coefficient by false. Leave the rest of the formula, including all negations and index quantifiers, intact. The resulting formula tests the generic case on that residue. For any fixed values of the external parameters, §2 gives some x in the residue avoiding **all** those equalities for **every** assignment to the internal index variables. Therefore a true generic test really does supply a witness.

The remaining cases are finite in number as formulas. For each equality with nonzero x-coefficient take fresh existential index variables for its internally bound indices, writing the resulting equation as

    a x = B,      a>0.

Require a to divide B and substitute B/a into the **whole** original matrix, leaving its old bound indices distinct from the fresh ones. Clear the denominator in equalities and multiply congruence moduli by a as well as clearing their numerators. The result uses no x. Any matching witness is recovered by one of these cases, even when the equality appeared under negations or universal quantifiers. Conversely each successful case specifies an integer witness. Take the disjunction with the generic tests. Universal value quantifiers follow by negation.

This procedure never puts value terms into index arguments. In particular no unbounded products of value variables or variable moduli are introduced.

## 4. Returning to index arithmetic

With all value variables gone, equality atoms are exponential identities. Split zero-base cases and the pieces of the maps. The [effective torus lemma](../PadicMultipleReachabilityAtArbitraryLogRank/) computes each remaining zero set as a finite union of lattice cosets restricted to the nonnegative orthant, hence Presburger definable.

For congruence modulo m choose a number field containing the data and a positive integer D clearing all coefficient denominators. A rational integer value is divisible by m precisely when its scaled value is zero modulo Dm in the ring of integers. Each base has effectively ultimately periodic powers in this finite ring, giving a Presburger formula even with shared variables. The procedure is uniform in the maps. The integer-valued promise for an input expression can itself be tested by requiring equality with every Galois conjugate and then checking the cleared expression modulo D.

All remaining quantifiers and relations are on the index sort. This proves the reduction. A simple integer recurrence has a simple exponential representation after a finite prefix with algebraic integer bases. For example the shift on the subgroup of ℤ^d generated by its consecutive length-d states preserves that finitely generated group. Each active root is an eigenvalue on the span by the Vandermonde determinant, hence integral. The range predicate is an existential index quantifier with an equality of values.

For a unary formula leave its free value x unquantified. Off the finite union of exceptional images in §3, its answer depends only on x modulo M. The tests in §4 decide this periodic part, and §2 bounds the exceptional count. This also proves the density assertion.

## 5. One repeated root

Write A(n,k)=2^n 3^k and B(n)=n2^n. The two predicates on the index sort

    ∃k  B(n)=A(n+k,0),       ∃k  B(n)=A(n,k)

define exactly the powers of two and the powers of three respectively, by cancelling 2^n. By [Hieronymi–Schulz](https://arxiv.org/abs/2110.11858), Presburger arithmetic with these two predicates is undecidable. This argument requires neither order nor multiplication on the value sort. It concerns the two-sorted map language. It makes no undecidability claim for the isolated unary range of n2^n.

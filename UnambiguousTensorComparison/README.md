# Unambiguous tensor comparison and the stabilizer order

**Status.** Proposed research proofs. Unrestricted membership of finite-field tensor isomorphism in UP remains open, for both the general and special linear actions. Independent review of the group-theoretic selectors and the earlier arithmetic and representation inputs is particularly important.

Write $X$ for the set of comparisons of two explicit finite-field tensor systems and $h$ for the order of the homogeneous source stabilizer. The model includes dual slots and simultaneous determinant characters. On a positive instance $|X|=h$. A UP verifier has exactly one accepting binary word on each positive input and none on each negative input. It may use a certificate other than an isomorphism matrix.

## Main results

1. **One optimal word.** The [order theorem](counting.md) gives a polynomial verifier whose accepted words report divisors $M$ of $h$. No word passes for empty $X$. For nonempty $X$ exactly one word reports $h$. Thus the binary length of $h$, or an interval containing $h$ of upper-to-lower ratio strictly below two, suffices for unambiguous comparison. The order theorem is stated with an explicit component hypothesis so that each dependency is visible. The two frame arguments below together supply it for all types.
2. **A family requiring no supplied order.** For smooth geometrically connected algebraic source stabilizers, [Section 7](counting.md) obtains UP over **all** explicit finite fields. Linearization supplies the dimension. Over a suitable extension the point count must lie in an interval separating it from every proper divisor. Lang's theorem handles descent under a two-sided promise. Prime-degree extensions and congruences give a version whose guarantees are needed only on positives. The solvable case is independent of the large defining-characteristic frame selectors. The argument also treats specified information about rational components.
3. **A separate flag method.** [Sylow subgroups determined by flags](structure.md) gives an exact unsigned count using the Sylow subgroups containing separately chosen subgroups on each side. Unique containment and narrow flags suffice for UP. For bounded fields there is a deterministic polynomial-time comparison procedure for specified flags of bounded quotient dimension. The last section builds Sylow subgroups by successive extensions whenever the width tests continue to hold.
4. **A limitation and two more sufficient conditions.** [Hidden affine cosets](circuits.md) proves a sharp query threshold for a family of positive power counts. Even points and lines obstruct a general unambiguous test by membership probes. For explicit tensors, certified indices in a chain can instead select one comparison, including cases with exponentially many terminal cosets.

## How the order proof fits together

* [Short classes](matrix.md) constructs an intrinsic union of conjugacy classes by a local graph test. Its proof uses bounded-support commutators and the normal subset diameter theorem inside a bounded-rank subgroup.
* [Classical groups](algebra.md) recovers a projective basis from a nonzero representation differential. In characteristic two a diagonal projection deals with the symplectic differential kernel.
* [Bounded rank](lang.md) chooses an algebraic orbit point and solves a norm-bounded Lang equation using uniquely verified arithmetic. This supplies the remaining exceptional, triality and special twists. The Lang procedure is a choice with unique arithmetic certificates. No deterministic polynomial-time integer factorization assumption is made.
* [The order argument](counting.md) checks the small-prime cores of the permutation action on characteristic labels. Equality of a single order now forces the intrinsic subgroups. Simultaneous normalization removes the remaining lift multiplicity. The proof uses the local procedures of the [earlier EP audit](../FiniteFieldTensorEPAudit/README.md) and does not invoke its final conversion to power-of-two counts.

These are pure mathematical arguments. No experimental search or proof-assistant checks are used.

## What remains

The full-order word is locally verifiable when its required order range is known. In general, further words at smaller divisors survive. The zero tensor example in the order proof shows this for the proposed verifier. The smooth connected argument isolates geometric dimension from a second issue, the number of rational components. A graph encoded by coordinatewise multiplication and adjacency already has a smooth stabilizer of dimension zero with this component count equal to its automorphism order.

Membership-only lower bounds apply to the stated oracle model. They do not separate UP from EP for explicit tensors. Count-preserving transformations such as the [Universal Engine reductions](../UniversalEngineReductions/README.md) preserve multiplicity up to their stated factors. They would need additional information about the explicit input to select a single surviving word by this route.

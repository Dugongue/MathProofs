# Prime-density decisions along recurrences at every unramified degree and precision

**Status.** Conditional written proof. The time algorithms use [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). The small-prime estimate uses [Dedekind ERH, family 384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/build/main.tex). Neither manuscript is certified here. The existence and finite range of the prime laws require neither hypothesis.

## 1. What is computed

Take a finite list of first-order ring formulas with integer parameters a. Quantifier alternations are allowed. For each prime p form the entire table of truth values in

    R(p,e,m) = O_(p,e) / p^m O_(p,e),       e,m ≥ 1,

where O_(p,e) is the integer ring of the unramified extension of ℚ_p of degree e. The case m=1 gives all finite fields of characteristic p. The case e=1 gives all prime-power residue rings. One can also include the untruncated valuation rings and fields in additional rows.

There is an effectively computable finite list of possible tables outside finitely many bad primes for each a. Every listed table is periodic in e and ultimately periodic in m, with common effective periods and threshold independent of a. The vector Δ(a) of natural densities among primes of these **whole tables** is rational, belongs to an effective finite set and sums to one. Every unlisted table occurs at most finitely often for fixed a.

Now let a=a(n) be an integer tuple of arbitrary linear recurrences.

* Under Theorem A, for any prescribed selection of density vectors we can decide whether Δ(a(n)) enters that selection, whether it does so infinitely often, and compute every such n if finite. Its time density is a computable rational. In the simple recurrence case the density-vector sequence itself is effectively ultimately periodic.
* Under Dedekind ERH alone, for fixed formulas and a of total bit length k≥1 the entire vector Δ(a) is recovered exactly from observations at primes up to Ck², using only a fixed finite rectangle in e,m and the additional rows if requested. A sufficiently small fixed fraction of arbitrary erroneous prime records is tolerable.
* Under both inputs the average of the table laws for n<N converges to a computable rational vector with error O_eff(N^(−1/2)). Using smoothed prime observations up to X instead adds error O((N+log X)/√X + N/X).

For example a formula may ask for a completion of an integer partial matrix of rank at most r in the sense of vanishing minors. Another may ask whether every such completion admits specified additional entries satisfying polynomial constraints. The result computes joint densities for the outcomes at every e and m on the same prime, and the time behavior of these densities for recurrences in the entries.

## 2. Reducing every precision at once

Interpret each ring variable by a valued-field variable of order at least zero, with equality modulo p^m replaced by order at least m or exact equality. This works through negation and universal quantification because the interpretation is invariant on residue classes. The parameter m is in the integer value group.

Use [Denef–Pas elimination in the valued-field sort, Cluckers–Loeser Theorem 2.1.1](https://arxiv.org/pdf/math/0410203). It gives Boolean combinations of residue-field formulas on angular components of fixed integral polynomials in a, and Presburger formulas on their orders and m, treating zero separately. The theorem in residue characteristic zero suffices. Its theory is recursively axiomatized, so proof search finds an equivalent formula of the indicated form. Only finitely many residue characteristic exclusions occur in the proof. Thus the same equivalence holds for all sufficiently large p, uniformly in the extension degree, precision and parameters. The angular component can be defined using p as uniformizer.

For a fixed integer tuple a exclude also primes dividing the nonzero values of these finitely many polynomials. Their total log weight is O(k). At every other prime the orders are zero or the exact-zero case, and the angular components are just reductions of the integers. The finitely many Presburger formulas in m give a uniform computable threshold and period.

By [Kiefe's elimination, Corollary 4.7 in Chatzidakis](https://www.math.ens.psl.eu/~zchatzid/papiers/Helsinki.pdf), each residue-field formula is a Boolean combination of univariate polynomial root tests with polynomial coefficients in the parameters, modulo the theory of pseudofinite fields. This gives equivalence over all sufficiently large finite fields, uniformly in the parameters, since otherwise an ultraproduct of growing counterexamples contradicts it. One can find the combination and a bound by enumerating candidates and using [Ax's decision theorem for all finite fields](https://people.maths.ox.ac.uk/bays/mtpsf/Ax68.pdf) on the universally closed implication for fields above the proposed size. This excludes only a fixed further set of primes.

## 3. One permutation action controls the entire table

At fixed a handle constant and identically zero polynomials by degree tests. Form the finite Galois set of distinct roots in characteristic zero, labeled by the polynomials vanishing on each root and their multiplicities. Its size is bounded by a fixed integer M. All but primes of total log weight O(k) preserve the required degrees, distinctness and root labels. To see this, take the product of the nonconstant polynomials, compute its squarefree part and the labeled factors by gcds, clear denominators and exclude the leading coefficients, discriminants and denominators of the factorizations. Degrees are bounded, so all resulting bit lengths are O(k) by the Euclidean algorithm.

At a remaining prime with Frobenius permutation g, a root test succeeds over the field of order p^e exactly when g^e fixes some root with the required label. This proves periodicity in e with period dividing M! and gives a fixed finite observation rectangle distinguishing all candidate tables, including a separate finite range in e for any additional rows. The candidate list is obtained by enumerating zero and degree patterns, admissible labeled sets and permutations.

Chebotarev now gives the density of a table as the fraction of elements of the actual labeled Galois group producing it. The denominator divides M!. In particular the full vector depends only on the finite degree and zero patterns and the labeled permutation group. Bad primes were excluded **once for all** e and m. This uniformity is needed for a statement about whole infinite tables.

## 4. Computing the times

Substitution of the integer recurrences in every parameter polynomial still gives a recurrence. Use [computing Galois groups along arbitrary recurrences](../ComputingGaloisGroupsAlongArbitraryRecurrenceSequences/) for each labeled group. Its ordered-root construction works simultaneously for all polynomials by imposing their monic factorizations on one ordered list of distinct roots with the specified multiplicities, allowing multiplicity zero in an individual polynomial. To preserve overlaps, on a fixed degree stratum scale all roots by the **same** product of nonzero leading coefficients. Each resulting monic polynomial has polynomial coefficients in the input coefficients. Quotient by subgroups of permutations preserving all labels, exactly as for a single polynomial.

Thus each vector test is a finite Boolean combination of computable group and degree tests. Besides deciding existence and infinitude, the cited result gives a Boolean description using progressions, finite sets, polynomial images of rays and quadratic unit families. After the constant and linear cases are absorbed into the periodic description, the remaining sets contribute O_eff(√N) indices below N by polynomial or exponential growth. Replacing every vector indicator by its periodic part proves the time estimate. For simple inputs the exceptional part is finite since products of simple recurrences are simple on the tail.

## 5. Small primes and averaging

For each candidate table read just the fixed rectangle and additional rows. On good primes its indicator is a function of g constant on conjugate cyclic subgroups and independent of the chosen generator. For each cyclic subgroup H of the actual group take the permutation character on cosets of H. Ordered by subgroup size, their values at chosen generators of the cyclic subgroup classes form a triangular matrix. A nonzero entry requires containment up to conjugacy and the diagonal entries are positive. Thus the indicator is a rational linear combination of such characters with uniformly bounded coefficients, since the ambient degree is bounded.

All the corresponding fixed fields have bounded degree and log discriminant O(k). Indeed the splitting field is unramified away from the excluded primes, and the local different bound e₀−1+e₀ ord_p(e₀) for ramification index e₀ gives the estimate by summation. Applying the smoothed prime ideal estimate as in [Exact prime densities from a quadratic cutoff, §3](../JointPrimeDensities/), for the observed rectangle indicator A_p we obtain

    (2/X) Σ_{p≤X} A_p (1−p/X) log p
        = Δ_table(a) + O((k+log X)/√X + k/X).

The bad primes contribute O(k/X), regardless of their answers outside the rectangle. With X=Ck² and C sufficiently large, rounding to the grid of denominator M! recovers the exact entry. Changing a small fixed fraction of the prime records changes the sum by at most a fixed multiple of that fraction, leaving room for rounding. The rectangle and formula lengths are fixed, so brute force in these finite quotient rings for its finite rows has polynomial cost in k. No complexity assertion is needed for the optional infinite rows.

Finally k(a(n))=O(n+1) by the recurrence growth bound. Averaging the displayed estimate over n<N proves the last assertion. The table laws deliberately ignore finitely many exceptional primes at each fixed time. They need not decide solvability at every single prime.

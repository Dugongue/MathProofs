# Monadic decision for mixed real and p-adic signals sampled at polynomial times

**Status.** Conditional written proof. We use the OpenAI [effective truncated Vojta statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex), [full p-adic Schanuel](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex) when finite places occur, and the period-orbit and 1-motive inputs of [Abelian logarithms and real orbit closures](../AbelianLogarithmsAndRealOrbitClosures/) only when abelian translations occur. The last inputs go beyond the listed Lean targets.

## 1. Statement

Take any finite list of signals, each producing a finite letter at nonnegative integer time t:

1. A semialgebraic test on real simple linear recurrence sequences at t, with real algebraic data. This includes semialgebraic observations of real algebraic diagonalizable matrices. Complex eigenvalues are allowed.
2. A semialgebraic test on Q+tP on a real abelian variety, with real algebraic variety, points and test.
3. At any fixed odd prime p, a semialgebraic test on arbitrary p-adic linear recurrence sequences at t with algebraic data in ℚ_p. Nonsplit characteristic polynomials, repeated roots and nonunit eigenvalues are allowed.

For each signal independently choose a polynomial f∈ℤ[X] mapping ℕ to ℕ and read the signal at t=f(n). Combine the resulting letters into one word indexed by n. Its **full monadic second-order theory over order is decidable**, including finite-prefix questions. In particular one can test acceptance by any given ω-automaton.

The polynomial samples may be different, but every test within one signal uses its own single common time. The statement does not allow arbitrary polynomial relations comparing the magnitudes of values sampled at different clocks. It concerns predicates on indices, not membership in the unordered value set of a recurrence.

## 2. Effective local descriptions before sampling

**Real recurrences.** Eliminate semialgebraic quantifiers. Polynomial combinations of simple recurrences are again simple after combining equal bases and removing any finite transient at zero. For each tested expression and on suitable progressions write it as a sum of distinct positive magnitudes to the running index times Laurent polynomials in powers of algebraic phases on the unit circle. To do this, take a basis γ₁,…,γ_h of the jointly generated phase group modulo torsion, and choose a period killing the torsion. All operations are effective by multiplicative relations over number fields. Drop zero Laurent polynomials. Each block is real on the phase torus since it is real on a dense cyclic orbit by conjugation.

On an effective tail a nonzero leading Laurent polynomial evaluated at the phase powers dominates all lower magnitudes. We detail the input. For multiplicatively independent algebraic phases w_i, and a nonzero Laurent polynomial F, one has effectively

    |F(w₁^t,…,w_h^t)| ≥ exp(−ηt)

for all sufficiently large t and any positive rational η. Resolve the torus boundary together with the zeros of F. Use the section s given by the wedge of logarithmic differentials of the coordinates, in the log canonical bundle. It vanishes above the zero set inside the torus. As in §§2–3 of [the p-adic monadic argument](../MonadicTheoryOfPadicLinearOrbitWords/), use height presentations with the products by s included among the generating sections of the numerator. All truncated contacts outside the fixed exclusions are paid by nonnegative local terms, since the powers are S-units. Theorem A therefore bounds the local logarithmic norm ratio at the chosen archimedean place by an arbitrarily small multiple of t plus a computable constant, outside a proper closed subset. Here the lifted ample height is O(t+1) on a fixed dense chart by substitution. On the compact inverse image of the unit torus, a high power of s is locally divisible by F. Thus log⁺(1/|F|) is bounded by a fixed multiple of the local logarithmic norm ratio plus a constant. This comparison can be found by enumerating integral powers and testing the exponentiated norm inequality by real elimination with squared complex moduli. All proper algebraic exceptions are effectively avoided by the torus-intersection lemma of [the multiple-visit proof](../PadicMultipleReachabilityAtArbitraryLogRank/), since every progression is Zariski dense. Choose η smaller than the log gap to the next magnitude. Hence on each branch, after a computable prefix, the tested signs are open tests on the phase torus, with all nontrivial leading forms nonzero.

**Real translations.** Take a product of all abelian varieties and the tuple of steps P. Compute the identity component B of its cyclic Zariski closure. Choose a positive multiple mP lying in B(ℝ)⁰ as in [the real orbit argument](../AbelianLogarithmsAndRealOrbitClosures/). On each progression, tests may be pulled back to this compact connected group by translation, projection and the group law. Remove their relative boundaries. Each boundary is semialgebraic of smaller dimension and lies in a proper algebraic subset of the translate of B, found by elimination or search. Its actual visits on the progression are effectively finite by the abelian algebraic inverse-image argument of [Mixed-place schedules](../MixedPlaceScheduleGrowth/): they form an effective finite union of lattice cosets, and any infinite coset contradicts Zariski density of every positive multiple of mP. Thus these tests too have open descriptions on the actual tail.

**Finite places.** Use [the p-adic monadic argument](../MonadicTheoryOfPadicLinearOrbitWords/), §§2–4. On each branch the tail is given by a locally constant letter map on an open subset of ℤ_p definable in Mariaule's exponential structure, and every sufficiently late integer argument lies in that domain. Local first-order tests on these maps are decidable.

## 3. The common compact rotation

Take a common multiple L of all periods. Passing to finer progressions changes only translations and integer multiples of the steps. On the real side take

    H = (unit circle)^h × B(ℝ)⁰,      R=(γ₁^L,…,γ_h^L, LP),

using additive notation for the group law below. Components absent from the input are omitted. This is an effectively presented compact semialgebraic group with algebraic R. Every nonzero integer multiple of R generates a dense subgroup.

For the last assertion, normalized arguments of the phases together with 1 are rationally independent by multiplicative independence modulo torsion. By the [relative-period input](../AbelianLogarithmsAndRealOrbitClosures/), real lattice coordinates of a logarithm of LP are algebraically independent over the field generated by abelian periods, 2πi and logarithms of algebraic numbers. This includes the normalized phase arguments. Thus no nonzero character of H takes a torsion value at R. Without abelian translations only the elementary phase argument is needed.

On a progression t=b+Lj, the real part of each original signal is read from jR by an open test after its own fixed translation. Although a single signal only uses its own coordinates, using the common H preserves every dependence between them.

## 4. Deciding occurrence of a finite factor

Constant sampling polynomials give constant letters. Choose a common prefix cutoff after which every other polynomial is past its signal's threshold. Fix a queried factor and split its start n=a+Lk. For each signal and offset i the index f(n+i) lies in a fixed residue b modulo L and

    (f(a+Lk+i)−b)/L = Q(k) ∈ ℤ[k].

Choose D≥1 at least the maximum degree of these polynomials. All the corresponding real tests become one open condition O on H^D evaluated at

    Φ(k) = (kR,k²R,…,k^D R).

Indeed Q(k)R is its constant term times R plus an integer linear combination of these coordinates. Thus O is semialgebraic and nonemptiness is decidable by real elimination. At each finite place substitute the same integer polynomials into the appropriate local maps. This gives an open condition on ℤ_p decidable by the local exponential theory. The use of different offsets imposes no independence assumption.

If any required condition is empty this branch fails. Otherwise choose by search an integer residue ball inside each nonempty finite-place open set, verifying inclusion in the local structure. CRT gives k=c+hu with h>0. Along this progression Φ(k) is dense in H^D by Weyl's criterion. In fact any nonzero character tuple has a highest nonzero index j, and the resulting phase polynomial has leading coefficient h^j times an irrational normalized argument of that character at R. Thus all sufficiently late tails meet O. The test is exact because actual tail occurrences already avoid the excluded boundaries.

## 5. Computing a recurrence bound

Density alone would not yet give a computable bound on gaps. For arbitrary x₁,…,x_D∈H put x₀=0 and consider the polynomial translate whose j-th coordinate at integer u is

    Σ_{i=1}^j binom(j,i) (hu)^{j−i} x_i + (hu)^j R,      1≤j≤D.

For x_i=k^i R this equals the j-th coordinate of Φ(k+hu). For **every** initial tuple x the leading character coefficient from §4 is unchanged, so each such polynomial sequence meets O for some u≥0. Consequently the inverse images of O at all u cover the compact space H^D. Search increasing integers M until the first M+1 inverse images cover. This is an exact semialgebraic sentence, and compactness guarantees termination.

Every sufficiently large k in the CRT class therefore has a successful shift among k,k+h,…,k+Mh. This yields a computable gap bound in the original n coordinate. If no branch succeeds, the finite prefix supplies a bound on the last possible factor start. All individual letters are computable. We have effective almost periodicity, so [Semenov's theorem as quoted in Theorem 2.5 of Almagor et al.](https://shaull.github.io/pub/AKKOW21.pdf) gives the claimed decision of monadic second-order logic.

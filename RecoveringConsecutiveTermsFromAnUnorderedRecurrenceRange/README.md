# Recovering consecutive terms from an unordered recurrence range by addition alone

**Status.** Unconditional written proof for recovery. The consequence on decidability of the simple-range language uses [effective truncated Vojta, OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex) through [the simple-map theorem](../AdditionWithAllSimpleRecurrenceMaps/). The negative results are unconditional. This generalizes [the explicit order-four example](../OneOrderFourRecurrenceMakesAdditionUndecidable/) to arbitrarily many bases.

## 1. Statement

Let S be the range over n≥0 of the integer-valued recurrence

    f(n) = a n + c + Σ_{i=1}^r P_i(n) b_i^n,

with rational a,c and rational polynomials P_i, distinct integers 1<b₁<⋯<b_r, r≥1 and all exponential amplitudes nonzero.

In (ℤ,+,0,1,S) one can effectively give an existential definition of the **ordered consecutive blocks** of f of any fixed length. It uses membership in S, linear equations and disequalities. The structure has no order predicate and no enumeration of S. Consequently it recovers the simultaneous range of all the coordinates n^j b_i^n with j≤deg P_i. If a≠0, it also recovers n itself and hence the graphs of all these functions on the nonnegative integers.

Some consequences follow immediately.

* When all P_i are constant and a=0 the theory is decidable under Theorem A by the simple-map result. Nevertheless the range existentially defines the sequence of simultaneous power tuples in the sense of the relation {(b₁^n,…,b_r^n) | n≥0}.
* If a≠0 and two bases are multiplicatively independent, the full first-order theory is undecidable by [Hieronymi–Schulz](https://arxiv.org/abs/2110.11858). Indeed one obtains the nonnegative cone and both power predicates, with order given by nonnegative differences. Thus for any fixed sum of at least two independent integer powers with constant nonzero integer weights, adding a nonzero integral linear drift to the sequence changes the decision answer under Theorem A.
* If a≠0, every P_i is constant and all bases are powers of two, the theory is decidable by [Semënov arithmetic](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2023.112). Interpret signed integers by differences and define the sequence in that theory.

## 2. A finite recognition test

Use the monic recurrence with characteristic polynomial

    p(X) = ∏_i (X−b_i)^(deg P_i+1),

including b₀=1 and P₀(n)=an+c when this is nonzero. Write d=deg p and B=b_r. Both end coefficients are nonzero. Hence d consecutive values determine every overlapping recurrence block in both directions.

After a computable finite prefix f has constant nonzero sign and strictly increasing absolute value, and its tail is disjoint from earlier values. This follows from the nonzero leading term of P_r(n) B^n. For each fixed e≥0,

    f(M−e)/f(M) → B^(−e)

effectively as M tends to infinity.

For K≥d try blocks of length 2K+1. Label each position by a distinct integer among 0,…,K, or by a star which may repeat. Require the label 0 exactly once. At numerical label e allow the real entry to vary in the closed interval of radius B^(−K) about B^(−e), intersected with [0,1]. At label 0 require exactly 1. At a star allow [0,2B^(−K)]. Test by rational linear feasibility whether entries in these intervals can obey p at every available position.

Stop when every feasible labeling contains d consecutive positions with numerical labels descending by one at each step. For d=1 a single numerical label suffices.

## 3. Termination

Suppose there are failures for arbitrarily large K, and choose feasible blocks without the required run. Center at the position labeled 0. At least one side has length tending to infinity along a subsequence. On that side take a diagonal limit starting at the center, reading outward.

The limit sequence y_j has y₀=1, values in

    {0} ∪ {B^(−e) | e≥0},

and no repeated positive value. Indeed convergence to a positive limit forces the same numerical label eventually, since the displayed positive values are isolated and the interval widths tend to zero. Each fixed recurrence identity persists under limits.

If the long side is forward, the bounded sequence is a polynomial-exponential with positive real roots among 1,b₁,…,b_r. Boundedness forces every growing exponential coefficient to vanish and the polynomial term to be constant. The value 1 at the center would repeat, impossible.

On the backward side the roots are inverted. Again the polynomial part must be constant, and the other terms decay. A positive limiting constant would force eventual repetition. Hence the polynomial part is zero and the sequence tends to zero. Its slowest decaying term has form Q(j) b_i^(−j) for a nonzero polynomial Q. Thus y_j is eventually positive and y_(j+1)/y_j tends to 1/b_i.

These ratios are integral powers of B. Since their limit is positive they are eventually constant. The only possible limit among 1/b_i is 1/B, because 1<b_i≤B. So on a tail y_j=C B^(−j). By backward uniqueness for the inverted recurrence this holds throughout, and y₀=1 gives C=1.

In particular the first d positions on the backward side including the center eventually have labels 0,1,…,d−1 in that reading direction. In the original direction these are precisely the forbidden descending run. This contradiction proves termination.

## 4. From the test to a formula

Fix the successful K. Choose a computable tail threshold N so the sign and strict growth properties hold and all ratios with 0≤e≤K are within B^(−K) of their limits for M≥N. Take N larger than the initial growth threshold plus K. Require f(N−1) and all earlier values to be absent from the tail. Tail membership is defined by S with finitely many integer constants removed.

Take pairwise distinct tail elements x₀,…,x_(2K) satisfying the linear recurrence identities. Write x_j=f(n_j) and M=max n_j. Label by M−n_j for differences at most K and by a star otherwise. Dividing every entry by f(M) gives a feasible block. For stars use increasing absolute value and the bound at gap K.

The test gives d consecutive entries with actual consecutive increasing indices. The recurrence propagates this identification to the entire block. In propagating left one cannot cross below N since this would force the forbidden value f(N−1). Conversely every consecutive tail block passes the test of pairwise distinctness, membership and recurrence identities.

Thus an existential formula for an ordered block requests a sufficiently long block of distinct tail elements satisfying the recurrence and keeps the requested initial segment. For lengths larger than 2K+1 use the conditions on the longer block, propagating from the first 2K+1 entries. Add back the finitely many requested blocks starting before N.

## 5. Extracting the functions

From f(n),…,f(n+d−1) recover all coefficients of the polynomial-exponential in j

    f(n+j) = Σ_i b_i^j Σ_h C_ih(n) j^h.

Its d basis sequences satisfy p and are linearly independent, so their first d evaluations form an invertible rational matrix. These are fixed rational linear combinations, expressible with denominators cleared.

For each i the recovered coefficients are those of b_i^n P_i(n+j). Reading down from the highest degree in j gives b_i^n, then n b_i^n and so on by a triangular rational linear system with nonzero diagonal. At b₀=1 this recovers n when a≠0. All claimed relations therefore have existential definitions. The absence of a linear term leaves the common index implicit, as in the first assertion.

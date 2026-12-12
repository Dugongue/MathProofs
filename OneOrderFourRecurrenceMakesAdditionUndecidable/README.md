# The range of n + 2ⁿ + 3ⁿ makes additive integers undecidable

**Status.** Unconditional written proof. The interpretation is explicit and the finite verification is included. The undecidability input is [Hieronymi–Schulz, A strong version of Cobham's theorem](https://arxiv.org/abs/2110.11858). This strengthens the negative side of [the two-matrix example](../OneUnaryOrbitPredicateWithJordanBlocksOfSizeTwo/) to a single ordinary recurrence.

## 1. The result

Put f(n)=n+2ⁿ+3ⁿ for n≥0 and S={f(n) | n≥0}. Then

    Th(ℤ,+,0,1,S) is undecidable.

Indeed the nonnegative cone and both graphs n↦2ⁿ and n↦3ⁿ on it are existentially definable. Only the unary set S is named. The structure has no order symbol, no successor on S and no map enumerating S.

The characteristic polynomial is (X−1)²(X−2)(X−3), so this is an order-four linear recurrence with three positive roots, just one repeated. The set has O(log N) elements in [−N,N]. The drift n is important. The range of 2ⁿ+3ⁿ alone belongs to the simple-recurrence language decided under [effective truncated Vojta](../AdditionWithAllSimpleRecurrenceMaps/). The interpretation below uses no such hypothesis.

## 2. A rigid four-term relation

We prove the exact equivalence for nonnegative a,b,c,d

    f(a) − 6f(b) + 11f(c) − 6f(d) = 2

if and only if

    c≥1,     a=c+2,     {b,d}={c−1,c+1}.

The indicated indices work by the polynomial identity

    X³−6X²+11X−6 = (X−1)(X−2)(X−3).

In the other direction write M=max(a,b,c,d) and

    T = 3^a − 6·3^b + 11·3^c − 6·3^d.

The displayed equation forces |T|≤24·2^M+24M+2.

No nonempty proper subsum of T can vanish. A zero subsum must include both positive terms by parity, and would have just one negative term. But 3^a+11·3^c cannot equal 6·3^b. For a=c the unit part after removing powers of three is 4, and for a≠c it is at least 12 since factoring out the smaller power leaves an integer prime to three. On the right the unit part is 2.

Order the four exponents decreasingly. If an adjacent gap is at least four, take the first such gap and let m be the smallest exponent above it. Then m≥M−6 because at most two preceding gaps each have size at most three. The upper cluster is a nonzero multiple of 3^m, while all lower terms together have absolute value at most 24·3^(m−4). Hence |T|>3^(M−9). If no such gap occurs, every exponent is at least M−9 and a nonzero T again has |T|≥3^(M−9).

For M≥40 this lower bound exceeds 24·2^M+24M+2, by direct comparison at 40 and the growth factors thereafter. Thus T=0 for any solution with M≥40.

## 3. Solving the leading relation

Subtract the minimum exponent from all four indices, keeping the letters a,b,c,d for the normalized tuple. The equation is now

    3^a + 11·3^c = 6(3^b+3^d).

If a or c is zero, reduction modulo three forces both to be zero, and then b=d=0. All four original indices equal would give left side zero in the initial f-relation, impossible.

By symmetry assume d=0. Both a and c are positive, and b must be positive since the left side is at least 36. Divide by three and reduce modulo three. The right side is 2 modulo three, so c=1 and a≥2. Rearrangement gives

    3^(a−1) + 9 = 2·3^b.

Two distinct powers of three cannot average to another power of three, by removing the smaller power and reducing modulo three. Thus a=3 and b=2, exactly as required upon restoring the common shift.

For M<40 the following exact finite check finds 74 ordered solutions, all of the prescribed form. It uses the strict increase of f to look up the remaining index a.

    from itertools import product
    F = [i + 2**i + 3**i for i in range(40)]
    index = {x: i for i, x in enumerate(F)}
    count = 0
    for b, c, d in product(range(40), repeat=3):
        w = 2 + 6*F[b] - 11*F[c] + 6*F[d]
        if w in index:
            a = index[w]
            assert a == c+2 and sorted([b,d]) == [c-1,c+1]
            count += 1
    assert count == 74

## 4. Defining the index and the powers

Define J(x,y) by x,y∈S and the existence of u,v∈S with

    y + 11x = 2 + 6u + 6v.

The proved equivalence says precisely that J(x,y) holds for x=f(n), y=f(n+2), n≥1. It does not require choosing which of the two intermediate witnesses comes first.

Take J(x,y) and J(y,z). Then

    z − 13y + 36x = 24n − 22,

since the step-two bases of the exponential terms are 4 and 9. Conversely these conditions recover exactly the positive integers n with their values x=f(n), y=f(n+2). Adjoin n=0 separately. For n≥1 solve the additive equations

    r+s = x−n,          4r+9s = y−n−2.

They uniquely give r=2ⁿ, s=3ⁿ. At zero both powers are 1. These are existential definitions using only addition, constants and S.

The recovered nonnegative integers have their usual order by nonnegative differences. Their two power predicates are obtained by projection. The cited theorem makes this interpreted first-order theory undecidable. This argument concerns the full first-order theory and makes no assertion of existential undecidability.

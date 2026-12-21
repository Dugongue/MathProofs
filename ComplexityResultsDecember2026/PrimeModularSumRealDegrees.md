# Exact real degrees of two-word modular sums at five primes

**Status:** symbolic all-length propagation plus exact finite base certificates; no Lean kernel certificate. For p in {5,11,13,19,29}, let S_{p,n}(x,y)=[x+y=0 (mod p)] on two separate n-bit words. Put r=p-1 and let n mod r be represented in {1,...,r}. Then

    deg_R(S_{p,n})=2n-1  iff the representative belongs to Z_p,
    deg_R(S_{p,n})=2n    otherwise,

where the checked zero-residue sets are

    p    r    Z_p
     5    4    {3}
    11   10    {6,7}
    13   12    {7,8}
    19   18    {10,11,12}
    29   28    {15,16,17}.

The [exact base certificate](PrimeModularSumRealDegreeCertificate.md) verifies every full top coefficient for n=1,...,r, the zeros in this table, the following explicit degree-(2n-1) witnesses at every zero, and the block identity used below:

    p    base n    omitted x bit    signed identity coefficient
     5       3            1                     5
    11       6            1                   -11
    11       7            2                   -22
    13       7            1                    13
    13       8            2                   -26
    19      10            1                   -19
    19      11            2                   -38
    19      12            3                  -152
    29      15            1                    29
    29      16            2                   -58
    29      17            3                  -116.

The statement is restricted to these five checked primes. It does not assert that the zero sets follow a formula for other primes.

## Signed coefficients and the prime block

Work in Z[z]/(z^p-1). For a support T, the coefficient of its monomial in the real multilinear polynomial is (-1)^|T| times the identity-residue coefficient of

    P_T=product_{selected x_i}(1-z^(2^i))
        product_{selected y_i}(1-z^(2^i)).

This follows by expanding the alternating sum over support subassignments. For each listed p, 2 is a primitive root modulo p, as checked by the script, so a block of r=p-1 consecutive bit weights contains every nonzero residue exactly once. Set J=sum_{a in Z/pZ}z^a. The signed block product is

    A=product_{a=1}^{p-1}(1-z^a)=p-J.

At z=1 both sides vanish. At a nontrivial p-th root ζ, the product is the cyclotomic value product_{a=1}^{p-1}(1-ζ^a)=p, while J(ζ)=0. Evaluation at all p-th roots is injective on the rational group ring, proving the identity over integers.

Every nonempty signed product P contains a factor 1-z^a, hence JP=0. Therefore AP=pP. Appending a fully selected r-position block to each word multiplies P by A^2 and its signed identity coefficient by p^2, while increasing the support degree by 2r.

## All-length deduction

For every base n in {1,...,r} outside Z_p, the script checks a nonzero full-support signed coefficient. Appending complete blocks propagates a nonzero top coefficient for every length in that residue class, proving real degree 2n. For a base n in Z_p, the full coefficient is zero and remains zero under appending, proving degree at most 2n-1. The table gives a nonzero codimension-one signed coefficient at that base; appending blocks propagates a nonzero coefficient of degree 2n-1. This proves the displayed all-length formulas. The finite calculations use exact integer arithmetic, with no approximation or random search.

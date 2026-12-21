# Eventual periodicity of zero-certificate complexity for fixed odd divisors

**Status:** Complete universal theorem. Let m>=3 be odd, and let DIV_{m,n}(x)=[m divides x] on n bits. There is an exactly computable bounded integer sequence w_m(n), eventually periodic in n, such that

    C_0(DIV_{m,n})=n-w_m(n) for every n>=1,                 (1)
    0<=w_m(n)<=m-2.

More explicitly, with r=ord_m(2), the offset satisfies w_m(n+mr)=w_m(n) for all n>=r(3m-5). An exact finite-state algorithm computes the initial values. No efficient algorithm when m varies is claimed. The exact modulus-5, -7 and -9 formulas are concrete instances of this theorem.

## Safe free bits

Fix a nondivisible input x and let u=x mod m!=0. If bit i is free, its flip changes x modulo m by g_i=2^i when x_i=0 and g_i=-2^i when x_i=1. A set F of free bits gives a zero-certificate subcube exactly when

    u+sum_{i in T}g_i !=0 modulo m for every nonempty T subset F. (2)

All g_i are units modulo m because m is odd. The subset sums of any m-1 units cover Z/mZ. Indeed, start with {0}; adding the choice {0,g} strictly enlarges a proper subset-sum set A, since A=A+g would make A invariant under the additive generator g and hence equal to all of Z/mZ. After m-1 additions the set has at least m elements and is full. Thus every safe F has at most m-2 bits.

Let r=ord_m(2), let U={2^i,-2^i mod m:0<=i<r}, and set M=m-2. For g in U define c_g=min(M, number of positions with signed flip g). Since safe sets have size at most M, their maximum size h_m(u,c) depends exactly on u and the capped count vector c. It is computed by enumerating multisets of at most M elements from U allowed by c and testing (2). The minimum certificate size at x is n-h_m(u,c).

## Finite-state recurrence

Start with the single state (u,c)=(0,0). At position i let a=2^i mod m. From each state, bit zero leaves u unchanged and increments c_a, capped at M; bit one changes u to u+a and increments c_{-a}, capped at M. Let S_n be the set of states reachable after n bits. The recurrence is exact, so

    w_m(n)=min {h_m(u,c):(u,c) in S_n, u!=0}.              (3)

This minimum exists for every n>=1 because x=1 is nondivisible. Equation (1) follows from the definition of C_0 and (3).

## Explicit period and threshold

Set Q=3m-5 and take n>=rQ. Positions in the same index class modulo r have identical weight modulo m. Every class contains at least Q positions. In each class, one of its two bit values occurs at least ceil(Q/2)>=M=m-2 times. Starting with any n-bit assignment, append mr bits, consisting of m new positions in each index class, and give those m positions that already frequent bit value. Its signed-residue count was already capped at M, so every capped count stays unchanged. The added contribution to x modulo m is m times a sum of class weights, hence zero. Thus every state in S_n also lies in S_{n+mr}.

Conversely, an assignment of length n+mr has at least Q+m=4m-5 positions in each index class. One bit value in each class occurs at least ceil((4m-5)/2)=2m-2=M+m times. Remove m positions of that value from every class. The chosen signed-residue counts remain at least M and therefore have the same caps; all other counts stay unchanged. The removed contribution to x is a multiple of m, so u is unchanged. Reassign the remaining bits within each index class to the positions of that class at length n. This preserves all weights modulo m and yields an n-bit assignment with the same state. Thus S_{n+mr} is contained in S_n.

We have proved the exact state-set identity S_{n+mr}=S_n for every n>=r(3m-5). Equation (3) gives

    w_m(n+mr)=w_m(n) for n>=r(3m-5).

Computing S_n and h_m for the finite range 1<=n<r(3m-5)+mr gives an exact formula for every n. The number of states is finite (at most m(m-1)^{|U|}), but may be large; this is a computability theorem, not a uniform polynomial-time bound.

## One-sided comparison

At x=0 the predicate is one, and flipping any bit gives a power of two, which no odd m>=3 divides. Therefore its one-sensitivity, one-certificate complexity, and deterministic decision-tree depth are all exactly n. The eventual-period theorem concerns the nontrivial zero side.

## Scope

For m=7 and m=9, much smaller exact state-set recurrences yield explicit residue-class formulas. This theorem establishes computability and eventual periodicity for every fixed odd m, but does not provide a uniform polynomial-time algorithm in log m. No literature-priority claim is made.

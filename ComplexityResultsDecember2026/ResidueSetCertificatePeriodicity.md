# Certificate complexity of every odd-modulus residue-set predicate

**Status:** Complete universal theorem. Let m>=3 be odd, r=ord_m(2), and let R be a nonempty proper subset of Z/mZ. On n-bit integers define f_{R,n}(x)=[x mod m belongs to R]. For b in {0,1} and n>=r, there is an exactly computable integer w_{R,b}(n) with 0<=w_{R,b}(n)<=m-2 such that

    C_b(f_{R,n})=n-w_{R,b}(n).                              (1)

Moreover, for every n>=r(3m-5),

    w_{R,b}(n+mr)=w_{R,b}(n).                                (2)

Thus both certificate complexities are eventually linear with an explicit period m·ord_m(2) and preperiod bound r(3m-5). The finite table and its size depend on m and R; no uniform polynomial-time claim is made. At n<r, exact values are obtained by direct finite enumeration.

## Safe free sets and finite states

Fix an input x with residue u modulo m and output b. If bit i is free, flipping it changes the residue by g_i=2^i when x_i=0 and g_i=-2^i when x_i=1. A free set F is a b-certificate subcube exactly when

    1_R(u+sum_{i in T}g_i)=b for every T subset F.             (3)

All g_i are additive generators of Z/mZ. The subset sums of any m-1 such units cover the whole group: starting from {0}, adding the choice {0,g} strictly enlarges every proper subset-sum set, because a proper set cannot be invariant under translation by a generator. Hence a subcube of dimension m-1 contains both outputs, since R is nonempty and proper. Every safe F has at most M=m-2 bits.

Let U={±2^i mod m:0<=i<r}. For g in U set c_g=min(M, number of positions whose signed flip is g). The maximum size h_b(u,c) of a safe F is determined exactly by u and this capped vector: enumerate multisets of at most M signed residues permitted by c and test (3). The smallest certificate at x fixes n-h_b(u,c) bits.

Start with the state (u,c)=(0,0). At position i let a=2^i mod m. A zero bit leaves u unchanged and increments c_a up to M; a one bit changes u to u+a and increments c_{-a} up to M. Let S_n be all states reachable after n positions. Since 2^r=1 mod m, these transitions repeat every r positions. For n>=r, the input range includes every residue, so both output sides occur and

    w_{R,b}(n)=min {h_b(u,c):(u,c) in S_n, 1_R(u)=b}.           (4)

This proves (1) and the exact finite-state algorithm.

## Explicit state-set period

Take n>=r(3m-5). Each index class modulo r has at least 3m-5 positions. One of its two bit values occurs at least M=m-2 times. Append m positions in that class with the already frequent bit value, for each of the r classes. Capped signed counts stay unchanged, and the residue contribution is a multiple of m. Thus every state in S_n occurs in S_{n+mr}.

Conversely, at length n+mr each class has at least 4m-5 positions. One bit value occurs at least 2m-2=M+m times. Remove m positions of that value from each class; its signed count remains capped at M and the removed residue contribution is a multiple of m. Redistribute the remaining bit values among the positions of the same class at length n. Their weights modulo m agree, so the state is unchanged. Hence S_{n+mr} is contained in S_n.

Therefore S_{n+mr}=S_n from the stated threshold, and (4) gives (2) simultaneously for b=0 and b=1.

## Decision-tree consequence

Every deterministic decision tree must read at least as many bits in the worst case as any minimum certificate required on an input. Since both certificate complexities in (1) are at least n-(m-2), for every n>=r we obtain the universal near-evasiveness bound

    n-m+2 <= D(f_{R,n}) <= n.

This bound does not determine whether equality D=n holds for a given residue set.

## Scope

For the singleton residue set R={0}, the zero side recovers divisibility certificate complexity. This theorem computes both sides for any fixed R, but does not determine the deterministic decision-tree depth; a function can have depth n even when both certificate sizes are below n. No literature-priority claim is made.

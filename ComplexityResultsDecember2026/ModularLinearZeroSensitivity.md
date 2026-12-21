# Exact zero sensitivity of modular linear sums with unit coefficients

**Status:** self-contained symbolic theorem; no Lean kernel certificate. Fix an odd m>=5, h>=1 and coefficients a_1,...,a_h all coprime to m. On h separate n-bit words define

    F_{m,a,n}(x_1,...,x_h)
      =[sum_{j=1}^h a_j x_j=0 (mod m)].

For u in Z/mZ with u!=0, set

    T_j(u)={i:0<=i<n and a_j 2^i=+u or -u (mod m)}.

Then, for every n>=2m,

    s_0(F_{m,a,n})=max_{u!=0} sum_{j=1}^h |T_j(u)|.       (1)

At the all-zero input the predicate is one, and flipping any of its hn bits changes the residue by a_j 2^i, a unit and therefore nonzero. Hence s_1=bs_1=C_1=D=hn for every n>=1.

This is an explicit exact formula: each T_j(u) is computed from powers of two modulo m. If every a_j is +1 or -1, let h_m be the least positive t with 2^t=±1 modulo m. Then all T_j(1) are the index class 0 modulo h_m, and (1) simplifies to

    s_0(F_{m,a,n})=h ceil(n/h_m).

The latter includes divisibility, modular equality, and signed or unsigned sums of any fixed number of words.

## Upper bound

At a zero-input let u=sum_j a_j x_j mod m, with u!=0. Flipping coordinate (j,i) changes u by either +a_j2^i or -a_j2^i. It can make u zero only when i lies in T_j(u). Thus the number of sensitive coordinates is at most sum_j |T_j(u)|, proving the upper bound in (1).

The classes {2^i,-2^i} for 0<=i<h_m are distinct and repeat with exact period h_m. For fixed j,u, T_j(u) therefore occupies at most one index class modulo h_m and has at most ceil(n/h_m) members. Since m>=5, h_m>=2.

## Matching zero-input

Choose a nonzero u that attains the maximum in (1). At every position i in T_j(u), choose bit x_{j,i} so its signed flip (1-2x_{j,i})a_j2^i equals -u. This is possible because a_j2^i is ±u. All these target bits will be sensitive once the total residue is u.

Start every other bit at zero; let v be the current residue. The first word has at least

    n-|T_1(u)| >= n-ceil(n/h_m) >= floor(n/2) >= m

non-target positions. Their weights a_1 2^i are units modulo m. Subset sums of any m-1 units fill Z/mZ: starting from {0}, adjoining a unit strictly enlarges any proper subset-sum set, since a proper subset cannot be invariant under translation by an additive generator. Select non-target positions of the first word whose weights sum to u-v and set their bits to one. The completed input has residue u, so it is a zero-input. Its target bits are all sensitive; no other bit can be sensitive because its weight is not ±u. This attains (1).

For signed coefficients ±1, the target sets are the same for every word, and u=1 attains h ceil(n/h_m), while the upper bound gives no larger value. This proves the simplified formula.

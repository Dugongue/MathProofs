# A correction about consecutive signed divisibility sums

**Status:** Exact informal counterexample for review; no priority claim.

For odd m, let W_m(n)=sum_{0<=x<2^n, m|x}(-1)^{popcount(x)}. The top real multilinear coefficient of DIV_{m,n} is (-1)^n W_m(n). Thus W_m(n)=0 is necessary for degree below n. However, simultaneous vanishing of W_m(n-1) and W_m(n) does not by itself force degree at most n-2, because a codimension-one coefficient can be nonzero at a bit position other than the newly added one.

An explicit example is m=19,n=6. Multiples below 32 are 0 and 19, of popcounts 0 and 3, so W_19(5)=1-1=0. Multiples below 64 are 0,19,38,57, of popcounts 0,3,3,4, so W_19(6)=1-1-1+1=0. But for the monomial supported on all six bit positions except position 2, the supported multiples are 0,19,57. Its coefficient is

    (-1)^(5-0)+(-1)^(5-3)+(-1)^(5-4)=-1+1-1=-1.

Therefore deg_R(DIV_19,6)=5, not at most four. The correct condition for a drop by at least two is vanishing of the top coefficient AND every codimension-one coefficient. This note corrects a logical equivalence, not the existence result: a separate infinite family gives genuine drops by arbitrarily large amounts.

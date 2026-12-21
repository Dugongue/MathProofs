# Eventual periodicity of zero certificates for modular equality

**Status:** self-contained informal theorem; no Lean kernel certificate. Fix an odd m>=3 and let E_{m,n}(x,y)=[x=y (mod m)] on two separate n-bit words. Put r=ord_m(2). There is an exactly computable integer w_m(n), 0<=w_m(n)<=m-2, such that

    C_0(E_{m,n})=2n-w_m(n)  for every n>=1,
    w_m(n+mr)=w_m(n)       for every n>=r(3m-5).

A zero-certificate fixes coordinates of a zero-input so that every completion remains a zero-input. C_0 is the maximum of the minimum certificate cost over zero-inputs. No uniform polynomial-time bound as m varies is asserted.

## Signed flips and exact states

At a zero-input write u=x-y mod m, with u!=0. Flipping x_i changes u by (1-2x_i)2^i; flipping y_i changes u by -(1-2y_i)2^i. A free face is safe exactly when -u is absent from all subset sums of its signed flips.

Every signed flip is a unit modulo m. The subset sums of any m-1 units fill Z/mZ: adjoining a unit strictly grows any proper subset-sum set, because a proper subset cannot be invariant under translation by an additive generator. Hence no safe face has more than M=m-2 free bits.

Track the residue u and the count c_g of signed flips g, capped at M, for each possible g in U={±2^i mod m:0<=i<r}. Let H(u,c) be the largest available multiset of at most M flips whose subset sums avoid -u; finite enumeration computes it exactly. The minimum certificate cost at the input is 2n-H(u,c).

Start S_0={(0,0)}. At position i=n, set a=2^i mod m, choose bits b=x_i,d=y_i independently, and advance (u,c) to

    u'=u+(b-d)a mod m,
    c'=cap_M(c+unit_{(1-2b)a}+unit_{-(1-2d)a}).

This gives the exact reachable state set S_{n+1}. Therefore

    w_m(n)=min{H(u,c):(u,c) in S_n, u!=0}.

The minimum exists for all n>=1, since (x,y)=(1,0) is a zero-input.

## Explicit state period

Set Q=3m-5. For n>=rQ, each position class modulo r has at least Q positions in each word. In each word and class, one bit value occurs at least ceil(Q/2)>=M times. Append mr positions to each word, giving all m new positions of a class that frequent value. Its signed count was already capped at M, so c stays fixed; its contribution to u is a multiple of m, so u stays fixed. This embeds S_n in S_{n+mr}.

Conversely, at length n+mr each word/class has at least Q+m=4m-5 positions. One bit value occurs at least ceil((4m-5)/2)=M+m times. Remove m positions of that value from each word/class. The capped signed counts stay fixed, and the removed contribution to u is a multiple of m. Reassign each word/class's remaining bits to its length-n positions, which have the same weights modulo m. This embeds S_{n+mr} in S_n.

Thus S_{n+mr}=S_n for n>=r(3m-5), and the claimed offset period follows. The state space has at most m(m-1)^{|U|} states. The exact moduli 3, 5 and 7 examples are smaller finite or structural corollaries.

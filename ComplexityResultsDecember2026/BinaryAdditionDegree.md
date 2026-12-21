# Exact F₂ degree of binary addition

**Status:** Complete all-n proof. On 3n input bits, let

    ADD_n(x,y,z) = [x+y is congruent to z modulo 2^n],

where x,y,z are n-bit integers and n>=1. Then

    deg_{F_2}(ADD_n)=2n-1.                                      (1)

This determines the previously open F₂ algebraic degree of the modular addition relation. It concerns degree of its unique multilinear polynomial over F₂, not the degree of an arithmetic circuit for addition.

## An exact coefficient formula

For bit-position supports S_x,S_y,S_z, put X=sum_{i in S_x}2^i, Y=sum_{i in S_y}2^i, Z=sum_{i in S_z}2^i. The algebraic-normal-form coefficient on their union is the parity of triples supported inside those sets and satisfying x+y=z modulo 2^n.

Let t generate the cyclic group of order N=2^n in the group algebra F₂[t]/(t^N-1). The generating functions for supported x and y are (1+t)^X and (1+t)^Y. The function for the negative of a supported z is

    product_{i in S_z}(1+t^{-2^i}) = t^{-Z}(1+t)^Z.

Thus the coefficient in question is

    [t^0] t^{-Z}(1+t)^{E} = [t^Z] (1+t)^E,
    where E=X+Y+Z.                                           (2)

Since (1+t)^N=1+t^N=0 in this group algebra, (2) is zero when E>=N. When E<N, it is binomial(E,Z) modulo two. Lucas's binary criterion says this is one precisely when no binary carry occurs in Z+(X+Y), equivalently Z bitwise-AND (X+Y)=0. Hence every nonzero coefficient satisfies

    E<N and Z&(X+Y)=0.                                         (3)

Conversely (3) makes the coefficient one.

## Degree bound and witness

For a nonzero coefficient, the disjointness in (3) gives

    popcount(Z)+popcount(X+Y)=popcount(E)<=n.                   (4)

There is no overflow in X+Y, because X+Y<=E<N. Let C count the carries from binary positions 0,...,n-2 when adding X and Y. Summing the bit addition equations gives

    popcount(X)+popcount(Y)=popcount(X+Y)+C,

and C<=n-1. Combining this with (4), the size of the monomial support is

    popcount(X)+popcount(Y)+popcount(Z)
      = popcount(E)+C <= n+(n-1)=2n-1.

For equality, choose X=Y=2^{n-1}-1 and Z=1. Then X+Y=2^n-2, E=2^n-1<N, and Z&(X+Y)=0. Equation (2) makes its coefficient one. The corresponding monomial uses all low n-1 bits of x, all low n-1 bits of y, and bit zero of z, a total of 2n-1 variables. For n=1 the low-bit sets are empty and the same calculation applies. This proves (1).

## Verification and scope

An independent truth-table Möbius transform for n=1,...,6 returned degrees 1,3,5,7,9,11. The proof above establishes every n and does not rely on those finite checks. The coefficient calculation also characterizes every monomial of ADD_n exactly. No literature-priority claim is made.

# Binary algebraic degree of Fermat-type modular equality for every k

**Status:** self-contained symbolic proof for all k>=1 and n>=1; no Lean kernel certificate. Let m=2^k+1 and E_{m,n}(x,y)=[x=y (mod m)] on two separate n-bit words. Set s=1+((n-1) mod k), so 1<=s<=k. Then

    deg_F2(E_{m,n})=2n-s.

The finite checks for k<=9 are corroboration, not premises of the theorem.

## Group-algebra coefficient

Work in A=F2[z]/(z^m-1), and write F=1+z. For an ANF monomial support X among the x bits and Y among the y bits, its coefficient is the identity-residue coefficient of

    P(X,Y)=product_{i in X}(1+z^(2^i))
           product_{i in Y}(1+z^(-2^i)).

Indeed, expansion counts modulo two the subassignments with x-y divisible by m. Since 2^k=-1 modulo m and the Frobenius identity gives F^(2^j)=1+z^(2^j),

    P(X,Y)=F^E, where E=sum_{i in X}2^i+sum_{i in Y}2^(i+k).     (1)

All exponents E considered for positive-degree coefficients are positive.

Put M=2^(2k)-1=m(2^k-1) and J=sum_{a in Z/mZ}z^a. Expanding F^M counts the integers 0,...,M by residue modulo m. Since M/m=2^k-1 is odd, residue zero occurs an even number of times and each other residue an odd number of times. Thus

    F^M=1+J.                                                   (2)

For every E>0, JF^E=0, because J(1+z)=J+J=0. Therefore F^(E+M)=F^E. Let rho(E) be the unique member of {1,...,M} congruent to E modulo M. Equations (1)-(2) show that the coefficient depends only on rho(E).

## Exact coefficient criterion at 2k bits

Interpret y=rho(E) as a 2k-bit mask. The coefficient of z^0 in F^y is the ANF coefficient of the monomial indexed by y for the 2k-bit divisibility predicate [m divides t]. Write t=a+2^k b with 0<=a,b<2^k. Since t mod m=a-b and |a-b|<m, divisibility is exactly a=b. Over F2 its Boolean polynomial is

    product_{i=0}^{k-1}(1+t_i+t_{i+k}).

Consequently

    [z^0]F^E=1 iff rho(E) has no pair of 1 bits at positions i and i+k. (3)

The criterion includes rho(E)=M: all k pairs collide, so its coefficient is zero.

## Cyclic subtraction lemma

For a nonzero 2k-bit mask y in {1,...,M}, let q(y) count indices i<k at which both positions i and i+k are 1. For every j in {0,...,2k-1}, let y' be the canonical representative in {1,...,M} of y-2^j modulo M. Then

    q(y') >= q(y)-1.                                          (4)

To see this, subtract 2^j in circular binary arithmetic on 2k positions. If bit j is 1 and y!=2^j, it changes to 0. If bit j is 0, borrow from the first 1 encountered while scanning upward cyclically from j: that one 1 changes to 0, and every intervening 0 changes to 1. This gives y-2^j modulo 2^(2k)-1, including wraparound past the top bit. The operation can destroy a colliding pair only through the one 1 changed to 0; the newly set bits can only create pairs. In the exceptional case y=2^j, the residue after subtraction is zero, represented canonically by M; then q(y')=k>=q(y)-1. This proves (4).

## Degree upper and lower bounds

For the full support of all 2n variables, equation (1) gives

    E_full=(1+2^k)(2^n-1)=m(2^n-1).

Since n is congruent to s modulo k, reduction modulo M=m(2^k-1) gives

    rho(E_full)=m(2^s-1)
               =(2^s-1)+2^k(2^s-1).                         (5)

For s=k the right-hand side is M, the chosen canonical representative. In every case it has exactly s colliding opposite pairs.

Omitting any one x or y coordinate subtracts from E a power 2^j modulo M, with j reduced modulo 2k. By (4), each omission lowers q by at most one. If fewer than s coordinates are omitted, q remains positive; (3) makes that ANF coefficient zero. Thus deg_F2(E_{m,n})<=2n-s.

For the matching coefficient, omit the s low x bits at positions 0,...,s-1 and select every other variable. This is possible because s<=n. Subtracting their total 2^s-1 from (5) leaves

    rho(E)=2^k(2^s-1),

a nonzero mask with 1 bits only in the high half and therefore no colliding pair. Its coefficient is one by (3). The selected monomial has degree 2n-s, proving equality.

This argument proves the stated degree for every k and n. It makes no claim about other query measures or literature priority.

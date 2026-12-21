# Binary algebraic degree of Fermat-type modular sum for every k

**Status:** self-contained symbolic theorem for all k>=1,n>=1; no Lean kernel certificate. Put m=2^k+1 and define S_{m,n}(x,y)=[x+y=0 (mod m)] on two separate n-bit words. Let s=1+((n-1) mod 2k), with 1<=s<=2k, and q=max(0,s-k). Then

    deg_F2(S_{m,n})=2n-q.

At (x,y)=(0,0), every bit flip changes the answer, so s_1=C_1=D=2n.

## Exact group-algebra criterion

In A=F2[z]/(z^m-1), set F=1+z. For a monomial selecting x positions X and y positions Y, its ANF coefficient is the coefficient of z^0 in

    product_{i in X}(1+z^(2^i)) product_{i in Y}(1+z^(2^i))
      =F^E, E=sum_{i in X}2^i+sum_{i in Y}2^i.              (1)

Expansion counts modulo two the subassignments whose sum is divisible by m.

Let M=2^(2k)-1=m(2^k-1), and J=sum_{a in Z/mZ}z^a. Expanding F^M counts each nonzero residue modulo m an odd number of times and residue zero an even number of times. Thus F^M=1+J. Since JF^E=0 for E>0, the coefficient in (1) depends only on the canonical representative rho(E) in {1,...,M} of E modulo M.

For y in that range, [z^0]F^y is the ANF coefficient indexed by the 2k-bit mask y for [m divides t]. Write t=a+2^k b with 0<=a,b<2^k. Then t modm=a-b, so the predicate is exactly bitwise equality a=b, with F2 polynomial product_{i<k}(1+t_i+t_{i+k}). Therefore

    [z^0]F^E=1 iff rho(E) has no opposite pair of 1 bits
                     at positions i and i+k.                 (2)

The representative M has all pairs colliding and coefficient zero.

## Cyclic subtraction lemma

Let c(y) count opposite pairs of 1 bits in a nonzero 2k-bit mask y. Subtracting one power 2^j modulo M, with zero represented by M, lowers c by at most one. If bit j is 1, subtraction turns it off, except when y=2^j: then the canonical result is M and c increases. If bit j is 0, circular binary borrow turns off the first 1 encountered scanning upward cyclically from j and turns on the intervening 0 bits. This represents subtraction modulo 2^(2k)-1 even across the top-bit wrap. Only one 1 is removed, and each bit belongs to one opposite pair, so at most one collision is destroyed.

## Degree bounds

For full support, E=2(2^n-1)=2^(n+1)-2. If 1<=s<=2k-1, its canonical representative is 2^(s+1)-2, with consecutive 1 bits at positions 1,...,s. If s=2k, the residue is zero and its representative is M, with all 2k bits 1. Its collision count is exactly q=max(0,s-k). Omitting e variables subtracts e powers of two modulo M and leaves at least q-e collisions by the lemma. Every coefficient with e<q vanishes by (2), so deg_F2<=2n-q.

If q=0, the full coefficient is already one. If q=t>0, then s=k+t with 1<=t<=k. Omit the t x bits at positions 1,...,t, whose weights sum to 2^(t+1)-2; n>=s ensures these positions exist. The resulting exponent is congruent modulo M to

    (2^(n+1)-2)-(2^(t+1)-2)=2^(t+1)(2^k-1).

Its canonical mask is a cyclic run of exactly k consecutive 1 bits, so no opposite pair collides. By (2) the coefficient is one, at degree 2n-t. This proves the formula for every k and n.

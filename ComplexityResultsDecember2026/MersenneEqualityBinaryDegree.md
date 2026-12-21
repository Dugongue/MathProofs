# Binary algebraic degree of modular equality for every Mersenne modulus

**Status:** self-contained symbolic theorem for all k>=2 and n>=1; no Lean kernel certificate. Put m=2^k-1 and E_{m,n}(x,y)=[x=y (mod m)] on two separate n-bit words. Let s=n mod k, represented in {0,...,k-1}. Then

    deg_F2(E_{m,n}) =
      2n-s   if 1<=s<=k-1;
      2n-1   if s=0.

The proof below gives an exact ANF coefficient criterion valid for every support, not just degree-maximizing supports.

## Group-algebra coefficient

Work in A=F2[z]/(z^m-1), set F=1+z, and let X and Y be the sums of powers 2^i over the selected x and y bit positions of a monomial. Expansion of the group-ring product gives its ANF coefficient as

    [z^0] product_{selected x_i}(1+z^(2^i))
           product_{selected y_i}(1+z^(-2^i))
      =[z^Y]F^(X+Y).                                         (1)

All exponents in (1) are understood modulo m for powers of z. For a nonempty support, X+Y>0.

Let J=sum_{a in Z/mZ}z^a. Since m=2^k-1, F^m is the expansion over the integers 0,...,m: zero occurs twice modulo m and each nonzero residue once. Thus F^m=1+J. Also JF^E=0 for E>0, so F^(E+m)=F^E. For positive E let rho(E) be its representative in {1,...,m} modulo m.

For 1<=e<=m, [z^t]F^e counts modulo two the subset masks of the k-bit mask e that are congruent to t modulo m. If e<m, its expansion contains each subset mask of e exactly once, and all are less than m. If e=m, F^m=1+J has coefficient zero at t=0 and one at every nonzero t.

Represent a=X mod m and b=Y mod m by their k-bit masks in {0,...,m-1}. The preceding cases yield the exact criterion

    coefficient in (1) is 1
      iff (a bitwise-AND b)=0 and (a,b)!=(0,0).             (2)

Here is a direct check of the edge cases. If a and b are disjoint and not both zero, their ordinary sum is their bitwise union, at most m. If the sum is less than m, b is a subset mask of rho(X+Y)=a+b; if it equals m, then b!=0 and the e=m rule applies. Conversely, if e=rho(X+Y)<m and b is a subset mask of e, then e-b is bitwise disjoint from b and is congruent to a modulo m. Both e-b and a lie in {0,...,m-1}, so e-b=a. If e=m and the coefficient is one, then b!=0 and a+b=m; since m has all k bits equal to one, a and b are bitwise complements. The remaining e=m,t=0 case has coefficient zero and corresponds to a=b=0.

## Circular subtraction lemma

For residues a,b in {0,...,m-1}, let q(a,b) be the number of bit positions where both masks have a 1. Subtract a single power 2^j modulo m from either residue. The overlap q falls by at most one.

If the affected residue is nonzero, circular binary subtraction on k positions turns off at most one 1 bit and may turn on some intervening 0 bits while borrowing upward, including wraparound across the top bit. Each removed 1 can destroy at most one overlapping position. If that residue is zero, subtracting 2^j gives the mask m-2^j, which only adds 1 bits and cannot lower the overlap. This proves the lemma for every j, reduced modulo k.

## Upper and lower degree bounds

For full support, X=Y=2^n-1. If 1<=s<=k-1, both residues a,b equal 2^s-1, so q(a,b)=s. Omitting one input coordinate subtracts a single power of two modulo m from exactly one residue. By the subtraction lemma, omitting fewer than s coordinates leaves q>0, so (2) makes every such coefficient zero. Therefore deg_F2<=2n-s. Omit the s low x bits, whose weights sum to 2^s-1. The remaining residues are a=0,b=2^s-1, which satisfy (2); the coefficient at degree 2n-s is one.

If s=0, the full residues are a=b=0, so the top coefficient vanishes by (2). Omit x bit zero. The remaining residues are a=m-1,b=0, disjoint and not both zero, giving a nonzero coefficient at degree 2n-1. This proves the formula in every case.

No finite search or literature-priority claim is required for the theorem.

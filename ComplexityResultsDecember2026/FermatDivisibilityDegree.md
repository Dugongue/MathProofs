# Exact binary algebraic degree for every modulus 2^k+1

**Status:** Complete all-parameter proof. For integers k>=2 and n>=1, let f_{k,n} on n bits indicate divisibility of the represented integer by m=2^k+1. Let e_k(n) be the length of the run of 1s ending at digit n in 1/m=0.(0^k 1^k)_2. Then

    deg_{F_2}(f_{k,n})=n-e_k(n).                                  (1)

Equivalently, the degree is n for n mod 2k in {1,...,k}, and n-j for n mod 2k=k+j, 1<=j<=k, with residue zero representing j=k.

## Coefficient reduction to equality

For nonempty bit-position support S put X_S=sum_{i in S}2^i. Its squarefree algebraic-normal-form coefficient is the parity of multiples of m supported on S. In R=F_2[z]/(z^m-1),

    c(S)=[z^0] product_{i in S}(1+z^{2^i})=[z^0] (1+z)^{X_S}.     (2)

Set r=2k and M=2^r-1. The product B=(1+z)^M enumerates 0,...,M. Since 2^r=m(m-2)+1, residue zero occurs m-1 times and every other residue m-2 times, so B=1+J, J=sum_{a=0}^{m-1}z^a. Every positive power (1+z)^X has coefficient sum zero. Hence J(1+z)^X=0 and

    (1+z)^{X+M}=(1+z)^X for every X>0.                          (3)

Choose y in {1,...,M} congruent to X_S modulo M; when X_S is divisible by M, choose y=M, not zero. By (3), c(S) is the coefficient of the r-bit predicate f_{k,r} on support given by the binary digits of y.

At r=2k write x=a+2^k b with 0<=a,b<2^k. As x is congruent to a-b modulo m and |a-b|<m, f_{k,r}(x)=[a=b]. Its algebraic normal form is product_{i=0}^{k-1}(1+x_i+x_{k+i}), of degree k. Therefore

    popcount(y)>k implies c(S)=0.                               (4)

In particular y=M has weight 2k and coefficient zero.

## Cyclic subtraction lemma

For y in {1,...,M}, choose y' in the same range with y' congruent to y-2^a modulo M, where 0<=a<r. Then

    popcount(y')>=popcount(y)-1.                                 (5)

Indeed either y=y'+2^a or y+M=y'+2^a. In the first case, binary subadditivity popcount(u+v)<=popcount(u)+popcount(v) gives (5). In the second, y+M=2^r+(y-1), so popcount(y+M)=1+popcount(y-1)>=popcount(y). Subadditivity applied to y'+2^a then gives (5). The middle inequality follows by applying subadditivity to (y-1)+1. This covers wraparound, including y=2^a: then y'=M and the weight increases from one to r.

## Upper and lower bounds

If e=e_k(n)=0, the upper bound degree<=n is automatic. Suppose e>0. If n mod r=k+e with 1<=e<k, full support X_full=2^n-1 reduces modulo M to A=2^{k+e}-1, of weight k+e. If n mod r=0, e=k and X_full is divisible by M; choose A=M, of weight 2k. Thus popcount(A)>=k+e in either case.

A monomial of degree greater than n-e omits j<e positions from full support. Modulo M, each omission subtracts a power 2^{i mod r}. Apply (5) j times, beginning at A. The final representative y has popcount(y)>=k+e-j>k, so its coefficient is zero by (4). Thus deg(f_{k,n})<=n-e.

The coefficient of the full monomial at length s is the parity of floor(2^s/m)+1, hence is one exactly when the sth binary digit of 1/m is zero. Take s=n-e; that digit is zero by definition of the trailing run. Restricting the later n-s variables to zero gives f_{k,s}, so deg(f_{k,n})>=deg(f_{k,s})=s. This proves (1).

## Verification and scope

Exact finite certificates for k=3,...,8 agree with (1); they are corroboration, not assumptions. General algebraic-normal-form definitions are standard; see [Joly et al., *Probabilistic estimation of the algebraic degree of Boolean functions*](https://link.springer.com/article/10.1007/s12095-023-00660-4). A limited literature search found no earlier all-k formula for this weighted binary divisibility predicate; no priority claim is made.

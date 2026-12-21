# Exact binary algebraic degree of divisibility by seventeen

**Status:** Complete proof with a small exact finite certificate, checked in Python. Let f_n(x) indicate that the n-bit integer x is divisible by 17. Let ell(n) be the length of the trailing run of 1s ending at digit n in 1/17 = 0.(00001111)_2. Then, for every n >= 1,

    deg_{F_2}(f_n) = n - ell(n).

Thus the degree is n for n mod 8 in {1,2,3,4}, and n-j for n mod 8 equal to 4+j, j=1,2,3,4 (with residue 0 denoting j=4).

## Proof

For a bit-position set S, the coefficient c(S) of its squarefree monomial in the algebraic normal form is the parity of the multiples of 17 supported on S. In R=F_2[z]/(z^17-1),

    c(S) = [z^0] product_{i in S} (1+z^{2^i}).                       (1)

Since 2^8=1 mod 17, the eight weights form a period. Put B=product_{i=0}^7(1+z^{2^i}) and J=sum_{r=0}^{16}z^r. The integers 0,...,255 contain residue zero sixteen times and each other residue fifteen times modulo 17. Therefore B=1+J. Every nonempty product P of factors (1+z^a) has total coefficient sum zero. Hence JP=0 and BP=P. In (1), a complete eight-position block can be removed whenever at least one other selected bit remains.

The kth digit d_k of 1/17 is floor(2^k/17) mod 2. Its period is 00001111. The top coefficient of f_k is (floor(2^k/17)+1) mod 2, hence is one exactly when d_k=0. Restriction from n bits to the first k bits cannot increase degree, so with k=n-ell(n) this gives deg(f_n)>=n-ell(n).

For the reverse inequality, only coefficients with fewer than ell(n) omitted positions need to vanish. There are at most three omitted positions. If n>32, at least four complete eight-position blocks occur; one remains untouched by the omissions. Erase it. Repeating this operation reduces to a case 1<=n<=32 with the same number of omissions and the same ell, because ell is eight-periodic and the residual product is nonempty. The finite certificate below checks every such coefficient for these thirty-two lengths, exactly, with no random sampling. This proves the desired upper bound for all n.

## Exact finite certificate

The companion [exact certificate](Divisibility17Certificate.md) enumerates every omitted set of size below ell(n), for 1<=n<=32. It computes (1) in the 17-dimensional group algebra using a 17-bit integer: multiplication by z^a rotates the bit mask, and multiplication by (1+z^a) XORs the original and rotated masks. It asserts that the zero-residue bit is zero. The run completed with `PASS: 9608 exact upper-coefficient identities for n = 1,...,32`. This finite exhaustion is part of the proof; the period-erasure argument supplies the unbounded step. The certificate uses only integer arithmetic and has no external packages.

## Context

The DIV_17 case extends the DIV_5 and DIV_9 formulas. The general question for moduli 2^k+1 was open in *Query complexity of arithmetic predicates on binary integers*, item 14. This settles k=4, not every k. A limited search did not identify an earlier exact DIV_17 formula; no priority claim is made.

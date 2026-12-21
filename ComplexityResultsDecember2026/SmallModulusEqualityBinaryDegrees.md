# Exact binary algebraic degrees for congruence modulo 3, 5, 7, and 9

**Status:** self-contained group-algebra proof plus exact finite-state certificate; no Lean kernel certificate. Let E_{m,n}(x,y)=[x=y (mod m)] on two separate n-bit words, n>=1. Write d_m(n)=2n-deg_F2(E_{m,n}). Then, for every n>=1,

    d_3(n)=1;
    d_5(n)=1 if n is odd, and 2 if n is even;
    d_7(n)=2 if n mod 3=2, and 1 otherwise;
    d_9(n)=1+((n-1) mod 3).

The accompanying [exact certificate](SmallModulusEqualityDegreeCertificate.md) checks the finite cases needed by the period proof and independently compares its recurrence with truth-table Möbius inversion for n<=5.

## Coefficients and block identity

Work in A=F2[z]/(z^m-1). For a monomial containing x positions X and y positions Y, its ANF coefficient is the identity-residue coefficient of

    P(X,Y)=product_{i in X}(1+z^(2^i))
           product_{i in Y}(1+z^(-2^i)).

This expansion counts, modulo two, subassignments satisfying x-y=0 modulo m. Put r=ord_m(2) and J=sum_{a in Z/mZ}z^a. Since 2^r-1 is an odd multiple of m, the product over any consecutive r positions in either word is B=1+J: all r-bit subset sums run through 0,...,2^r-1, and multiplication of their weights by any unit only permutes the residue classes. For any nonempty product P, JP=0 because J(1+z^g)=0. Hence BP=P; also B^2=B.

## Explicit finite period lemma

The predicate is nonconstant for every n>=1, so d_m(n) is finite. Adding r selected bits in each word multiplies a nonempty coefficient product by B^2, leaving it unchanged. Thus d_m(n+r)<=d_m(n). Set D=max_{1<=j<=r}d_m(j); the preceding inequality gives d_m(n)<=D for all n>=1.

For n>=r(D+1), a support witnessing degree 2(n+r)-d_m(n+r) omits at most D bits. Each word of length n+r has at least D+2 disjoint consecutive r-blocks, so each contains a completely selected block. Erase one such block from each word. The original product is B^2Q=Q because the remaining product Q is nonempty and BQ=Q. Reindex later positions by r, preserving weights modulo m. The resulting n-bit-per-word support witnesses degree 2n-d_m(n+r), so d_m(n)<=d_m(n+r). Therefore

    d_m(n+r)=d_m(n) for n>=r(D+1).

## Finite certificate

The script keeps, after each processed bit, the set P_k of all group-algebra products obtained by omitting exactly k processed coordinates. For a new bit of weight g, the exact update is

    P_k(new)={(1+z^g)P:P in P_k(old)} union P_{k-1}(old).

The first k for which some product has nonzero identity coefficient is precisely the degree deficit. Products are bit masks of the m residue coefficients, and equal products may be merged without changing this existence test. The script confirms the formulas through each full initial range and one whole eventual period:

    m=3: r=2, D=1, threshold 4, n=1..5;
    m=5: r=4, D=2, threshold 12, n=1..15;
    m=7: r=3, D=2, threshold 9, n=1..11;
    m=9: r=6, D=3, threshold 24, n=1..29.

Since each displayed formula has period dividing r, the lemma and these finite checks establish it for all n. This is a runtime-independent finite certificate for the exact statements, not a novelty or uniform-efficiency claim.

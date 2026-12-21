# Eventual periodicity of F2 degree for modular equality

**Status:** self-contained informal universal theorem; no Lean kernel certificate. Fix odd m>=3, put r=ord_m(2), and let E_{m,n}(x,y)=[x=y (mod m)] on two separate n-bit words. Define d_m(n)=2n-deg_F2(E_{m,n}). Then

    0 <= d_m(n) <= 2r-1  for n>=1,
    d_m(n+r)=d_m(n)      for n>=2r^2.

More sharply, let D_m=max{d_m(j):1<=j<=r}, computed by finite ANF expansion. The same proof gives d_m(n)<=D_m for every n>=1 and d_m(n+r)=d_m(n) for n>=r(D_m+1). Since D_m<=2r-1, the displayed uniform bounds follow. No uniform efficient algorithm when m varies is asserted.

## Group-algebra coefficient

Work in A=F2[z]/(z^m-1), and let [z^0] select the identity-residue coefficient. For a monomial support with x-bit positions X and y-bit positions Y, its ANF coefficient is

    [z^0] P(X,Y),
    P(X,Y)=product_{i in X}(1+z^(2^i))
           product_{i in Y}(1+z^(-2^i)).

Expansion counts modulo two the support subassignments with x-y=0 modulo m.

Put J=sum_{a in Z/mZ}z^a. Since 2^r-1=qm and q is odd, expansion of all r positive-weight factors counts the interval 0,...,2^r-1 and gives

    B=product_{i=0}^{r-1}(1+z^(2^i))=1+J.

Multiplying all exponents by any unit permutes J, so any consecutive r-bit block in either word, including the negative-weight y word, has product B. Also J(1+z^g)=0 for every g, so BP=P for every product P containing at least one selected bit. Finally J^2=mJ=J in characteristic two, and B^2=B.

## Bounded deficit and forward period inequality

E_{m,n} is nonconstant: (0,0) is a one-input and (1,0) a zero-input. Its F2 degree is at least one. For 1<=n<=r, d_m(n)<=2n-1<=2r-1.

Take a nonzero coefficient at degree deg_F2(E_{m,n}), with nonempty product P. Append r fresh x bits and r fresh y bits, all selected. Their factor is B^2=B, and BP=P, so the coefficient stays nonzero. Hence deg_F2(E_{m,n+r})>=deg_F2(E_{m,n})+2r and d_m(n+r)<=d_m(n). Reducing any n>=1 to [1,r] proves the sharper bound D_m<=2r-1.

## Reverse inequality and exact eventual period

Fix n>=r(D_m+1). The threshold r(D_m+1) is at most 2r^2. Take a nonzero coefficient of degree 2(n+r)-d_m(n+r). At most D_m coordinates are omitted from its support. In each word, partition the first r*floor((n+r)/r) positions into disjoint consecutive r-blocks. There are at least D_m+2 blocks per word, so at least one is fully selected in each word.

Erase one selected block in each word. If Q is the product of the remaining factors, the original product is B^2 Q=BQ. The remaining support is nonempty, since it has at least 2n-D_m>0 selected bits. Therefore BQ=Q and its coefficient remains nonzero. Reindex positions after each removed block downward by r; 2^(i+r)=2^i mod m ensures Q corresponds to a monomial support for E_{m,n}. Its degree is 2n-d_m(n+r), proving d_m(n)<=d_m(n+r). Both inequalities give the claimed period.

The companion [finite check](OddModulusEqualityDegreeCertificate.md) checks the block identity and small exact degrees for m=3,5,7,9. It corroborates, but is not assumed by, the proof.

# Ordinary AND rank with high-rank quadratic compatibility equations

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A projected quadratic presentation of \(A^m\) is a finite system of Boolean quadratic equations on a binary vector space \(V\), with a linear projection \(\pi\) whose image on the solution set is exactly \(A^m\). Write \(\mathcal B\) for the span of the alternating polar forms of its equations and \(R\) for the rank of their generic combination over a rational function field.

To define the compatibility equations, let \(W\) be the common radical of \(\mathcal B\), and split \(V=U\oplus W\). For the vector of all equations, the value at \(u+w\) is \(q(u)+Lw\) for a fixed linear map \(L\). Let \(C\) be the vector space of quadratic functions on \(U\) obtained by composing \(q\) with the linear functionals that annihilate \(\operatorname{im} L\). The feasible effective set is
\[
 S=\{u:c(u)=0\ \text{for all }c\in C\}.
\]
The dimension \(k=\dim C\) counts independent compatibility equations as Boolean functions. A nonzero constant would make \(S\) empty.

**Theorem.** Suppose \(k=0\), or suppose \(k\ge1\) and every nonzero \(c\in C\) has polar rank at least \(4k+6\). Then \(R\ge2m\). The number of auxiliary coordinates and the dimension of \(U\) are unrestricted. In the second case, every Boolean quadratic on \(U\) vanishing on \(S\) belongs to \(C\).

The rank hypothesis is imposed only on the compatibility equations after elimination of the common radical. It does not require high rank of every original equation, an affine feasible set, or affine formulas for the visible inputs after elimination.

## From solutions to a quadratic visible map

The projected image of \(\ker L\) is a translation stabilizer of \(A^m\). Indeed, a shift in this kernel preserves all the original equations. Each nonzero difference between points in \(A\) identifies a unique unordered pair, because the four points are affinely independent. Thus \(A\), and consequently \(A^m\), have trivial translation stabilizer. This makes the feasible visible point a well-defined function of \(u\). Choose a linear right inverse to \(L\) on its image, extended linearly to the entire equation-value space. Using it to solve \(Lw=q(u)\) gives a quadratic map \(\Phi\) defined on all of \(U\), whose image on \(S\) is exactly \(A^m\). The polar of every coordinate of \(\Phi\) lies in the restriction of \(\mathcal B\) to \(U\).

On each visible block choose the four affine functions that act as its individual point indicators on \(A\). These exist because \(A\) is an affine basis of \(\mathbb F_2^3\). Composing with \(\Phi\) gives four quadratic functions \(g_1,g_2,g_3,g_4\) on \(U\) for that block. On \(S\) they are the four genuine indicators. Every one is nonconstant on \(S\), by the exact projection hypothesis, and their polars lie in the original span after restriction.

## Bias estimates for a compatibility coset

For a quadratic \(f\) write \(\beta(f)=\mathbb E_u(-1)^{f(u)}\). If its polar rank is \(a\), then \(\beta(f)^2\) is either zero or \(2^{-a}\). This follows by squaring the mean, substituting \(u+h\) for one summation variable, and summing the character in \(u\). Only \(h\) in the polar radical remain, and \(f(h)+f(0)\) is linear on that radical. In particular, a quadratic of rank two and bias \(+1/2\) is constant on radical cosets, and equals one on exactly one of the four cosets. It is the indicator of an affine flat of codimension two. A nonconstant affine function has zero bias.

Assume \(k\ge1\), and put \(b=\min_{0\ne c\in C}\operatorname{rank} B_c\) and
\[
 \epsilon=(2^k-1)2^{-b/2},\qquad
 \Delta=\sum_{0\ne c\in C}\beta(c).
\]
Then \(|\Delta|\le\epsilon\le1/32\). The last bound follows from \(b\ge4k+6\) and \(2^k-1\le 2^{2k-2}\).

For any coset \(g+C\) containing no constant, choose a member with minimum polar rank \(a\). For every other member, its rank is at least \(b-a\), since the two polars sum to a nonzero compatibility polar. Define
\[
 H(g)=\sum_{c\in C}\beta(g+c).
\]
If the coset contains a rank-two member of bias \(+1/2\), then \(H(g)\le 1/2+2\epsilon\), by taking that member as the reference and bounding the remaining biases by \(2^{-(b-2)/2}\). If there is no such member, then \(H(g)\le3/8\). Here are the possibilities for the minimum rank.

- If \(a=0\), the chosen member is nonconstant affine, so \(H(g)\le\epsilon\).
- If \(a=2\), the chosen member has nonpositive bias and \(H(g)\le2\epsilon\).
- If \(4\le a\le2k\), the chosen bias is at most \(1/4\) and the other ranks are at least \(2k+6\). The sum is at most \(1/4+(2^k-1)2^{-k-3}<3/8\).
- If \(a=2k+2\), the other ranks are at least \(2k+4\). The sum is at most \(2^{-k-1}+(2^k-1)2^{-k-2}=1/4+2^{-k-2}\le3/8\).
- If \(a\ge2k+4\), every bias is at most \(2^{-k-2}\), giving sum at most \(1/4\).

For a polynomial \(h\) vanishing on \(S\), character orthogonality gives \(H(h)=2^k\Pr[S]=1+\Delta\ge1-\epsilon\). This exceeds \(1/2+2\epsilon\), so \(h+C\) must contain a constant. That constant must be zero on \(S\), and therefore \(h\in C\). This proves the assertion about the quadratic vanishing space.

## The four indicators and the rank conclusion

For the four block indicators, none of their cosets contains a constant because the indicators are nonconstant on \(S\). The identity \(\sum_{i=1}^4(-1)^{g_i}=2\) on \(S\) gives
\[
 \sum_{i=1}^4 H(g_i)=2(1+\Delta)\ge2-2\epsilon.
\]
If two or more cosets lacked a rank-two member of bias \(+1/2\), the sum would be at most \(2(3/8)+2(1/2+2\epsilon)=7/4+4\epsilon\). This is strictly less than \(2-2\epsilon\), since \(\epsilon\le1/32\). Hence at least three indicators have codimension-two affine-flat representatives.

These representatives are globally disjoint within this block. If two intersected, their intersection would have codimension at most four. Restriction to this intersection lowers any polar rank by at most eight: cutting down by codimension \(d\) deletes at most \(d\) rows and then at most \(d\) columns of a matrix in adapted coordinates. Thus every nonzero compatibility combination still has rank at least \(b-8\ge2k\) there. Whenever \(k\) binary quadratics have minimum combination rank at least \(2k\), their map attains every target. Indeed the count for any target after multiplying by \(2^k\) is at least \(1-(2^k-1)2^{-k}>0\) as a fraction of the domain. Apply this fact to the intersection to get a point of \(S\), where the two indicators cannot both be one.

If just three representatives were obtained, their disjoint union has density \(3/4\) on \(U\). Its complement indicator, equal to one plus their sum over the binary field, is quadratic of weight \(1/4\) and agrees with the fourth indicator on \(S\). It is therefore a codimension-two affine-flat indicator with polar in the original span. The vanishing-space result also implies it lies in the fourth indicator's compatibility coset. For a block with four initial representatives, global disjointness already makes its four quarter flats a partition. In either case, every block induces a partition of \(U\) into four codimension-two affine flats, with the correct labels on \(S\).

Choosing one flat from each block gives \(4^m\) mutually disjoint intersections. Every one meets \(S\), because \(\Phi(S)=A^m\). Each intersection, being cut out by \(2m\) affine conditions, has density at least \(2^{-2m}\). The densities sum to one, so each has codimension exactly \(2m\). In one such intersection the \(2m\) normal covectors are therefore independent. The polar of each flat indicator is the alternating product of its two normals, as can be seen by writing it as a product of two affine bit tests. The sum of the \(m\) selected polars consequently has rank \(2m\). This sum belongs to the original pencil restricted to \(U\), so \(R\ge2m\).

When \(k=0\), all of \(U\) is feasible. The four nonzero indicator polynomials in each block partition \(U\), and each has density at least \(1/4\) by the same bias identity, including the affine case. Thus all four are quarter-flat indicators, and the intersection argument yields the same rank conclusion.

For \(k=1\), the theorem applies to a single compatibility quadric of polar rank at least ten, even when its zero set is nonlinear and the effective dimension is arbitrarily large. The usual independent AND equations show sharpness of the ordinary bound in the class allowing \(k=0\).

## A lower threshold for recovering the quadratic vanishing space

The last conclusion about vanishing quadratics has a weaker sufficient hypothesis. For \(k\ge1\), rank at least \(4k+2\) for every nonzero compatibility polynomial already implies that every quadratic vanishing on \(S\) belongs to \(C\). To see this, again put \(\epsilon=(2^k-1)2^{-b/2}\). Now \(\epsilon\le1/8\) follows from \(b\ge4k+2\) and \(2^k-1\le 2^{2k-2}\). For a coset with no constant, use the minimum-rank member of rank \(a\). If \(a=0\), the sum is at most \(\epsilon\), because the affine member is nonconstant. If \(2\le a\le2k-2\), the selected member contributes at most \(1/2\), and all others have rank at least \(2k+4\), so the sum is at most \(3/4\). If \(a=2k\), the bound is
\[
 2^{-k}+(2^k-1)2^{-k-1}=\tfrac12+2^{-k-1}\le\tfrac34.
\]
If \(a\ge2k+2\), the sum is at most \(1/2\). Thus a coset with no constant cannot attain \(H(h)=1+\Delta\ge7/8\) for a quadratic \(h\) vanishing on the feasible set.

For a single compatibility equation, rank six is the least universal even threshold for this conclusion. In four variables take \(q=1+x_1y_1+x_2y_2\). It has rank four, and \(h=(1+x_1)(1+x_2)\) vanishes wherever \(q=0\), because any point where \(h=1\) has \(x_1=x_2=0\) and therefore \(q=1\). Yet \(h\) belongs neither to \(\{0,q\}\).

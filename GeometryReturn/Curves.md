# Integral zeros of random plane curves via linear systems, lattices and asymptotes

This is a research proof for independent review. No claim of priority is made.

## 1. Statement and scope

Fix \(d\ge3\), write \(N=\binom{d+2}{2}\), and draw all \(N\) coefficients of \(f\in\mathbb Z[X,Y]\) of total degree at most \(d\) independently and uniformly from the integers in \([-H,H]\). For \(P=(x,y)\in\mathbb Z^2\) put \(b(P)=\max(1,|x|,|y|)\).

**Strongest bound (Section 11).** Write \(\Delta=(d-1)(d-2)/2\). For every cutoff satisfying \(\log Y=o(H^\Delta\log H)\), the probability of an integral zero of height at most \(Y\) tends to zero. Section 10 gives a conditional result for all heights. The proof starts with a smaller range, used to reach the stronger bound.

**First theorem.** For any \(Y=Y(H)\ge1\) with
\[
 \log Y=o(\log H\log\log H),
\]
the probability that \(f\) has an integral zero with \(b(P)\le Y\) tends to zero. In particular this holds for **every fixed power** \(Y=H^A\).

In fact the same holds for \(Y=\exp(c_d\log H\log\log H)\) for some \(c_d>0\). Outside an exceptional set of probability \(o(1)\), every integral zero, regardless of height, determines the equation up to rational scaling among polynomials of degree at most \(d\) and height at most \(H\).

These conclusions leave open the unrestricted probability of an integral zero. A separate almost-all bound of polynomial size for the least integral zero of a soluble curve would suffice to settle it. No such input is assumed here.

Here and below height of a polynomial means coefficient sup norm. Constants in \(\ll,\asymp\) may depend on \(d\). We assume \(H\ge2\) integral. Homogenize in \(Z\) to degree \(d\). Singular projective curves have probability \(O(H^{-1})\), by the nonzero discriminant polynomial and the elementary grid zero bound. The Fermat form shows the discriminant does not vanish identically. A smooth projective plane curve is geometrically irreducible, since any two positive-degree components intersect, and a repeated component is singular. Henceforth count only curves with smooth closure. They have exact degree \(d\).

## 2. Restricting a linear system to a line

Write \(S_e\) for the space of homogeneous forms of degree \(e\) in three variables over \(\mathbb Q\). We first recall an elementary fact for binary forms over any characteristic zero field. For a nonzero \(u\)-dimensional space \(A\) of forms of a fixed degree in \(U,V\), put \(A^+=UA+VA\). Then
\[
 \dim A^+\ge u+1,
\]
with equality only if \(A\) consists of a fixed factor times all binary forms of degree \(u-1\). Indeed dehomogenize by \(V=1\), write \(t=U/V\), and note that multiplication by \(t\) increases the maximal degree. If growth is one and \(u>1\), then \(A'=\{a\in A:ta\in A\}\) has dimension \(u-1\) and \(A'+tA'=A\). Induction, followed by homogenization, proves the assertion. In particular a system with no common geometric zero grows by at least two at each step until it is the full space in its degree. Multiplication preserves absence of common zeros.

**Restriction lemma.** Suppose \(W\subset S_d\) has dimension \(r\ge2\) with no common curve component over the algebraic closure. Let \(k\) be the dimension of its restrictions to a generic projective line. Then \(2\le k\le d+1\), and
\[
 k\le d \quad\Longrightarrow\quad r\le 1+\frac{k(k-1)}2. \tag{1}
\]

*Proof.* A generic line misses the finite base locus, so the restrictions have no common zero and cannot have dimension one. Work over the field of rational functions in \(s,t\) and take \(\ell=X+sY-tZ\). Filter \(W\) after scalar extension by divisibility by \(\ell^j\). Let \(A_j\) be the image on that line of the elements divisible by \(\ell^j\), after dividing by \(\ell^j\). These are binary forms in \(Y,Z\) of degree \(d-j\), and
\[
 r=\sum_{j=0}^d\dim A_j,\qquad \dim A_0=k.
\]
If \(\ell^j G\in W\) over the function field, differentiation with respect to \(s,t\) keeps the result in the extended space since \(W\) has a constant basis. Dividing the derivatives by \(\ell^{j-1}\) and restricting gives \(jYG\) and \(-jZG\) on the line. Thus \(A_j^+\subset A_{j-1}\) for \(j\ge1\). For \(k\le d\), equality \(\dim A_1=k-1\) would force \(A_0=A_1^+\) to have a common factor of degree \(d-k+1>0\), impossible. Consequently \(\dim A_1\le k-2\). Subsequent positive dimensions decrease by at least one, and a zero forces all later terms to vanish. Summing gives (1). \(\square\)

**Elimination lemma.** Suppose \(W\) as above has an integral basis over \(\mathbb Q\) in the sense of linearly independent integer forms \(G_1,\ldots,G_r\) spanning \(W\), with heights \(1\le h_1\le\cdots\le h_r\le H\). Suppose all vanish at \([x:y:1]\). Set \(n=2d+2-k\), \(D=\prod_{i=1}^r h_i\). Then
\[
 b(P)\ll H^n,\qquad b(P)\ll D H^{n-k},\qquad b(P)\ll h_1 H^{n-1}. \tag{2}
\]

*Proof.* Choose an integer \(s\) bounded in terms of \(d\) alone so that on \(X=tZ-sY\) the restriction has dimension \(k\) over \(\mathbb Q(t)\), has no common zero, and \(|x+sy|\gg b(P)\) when \(P\ne (0,0)\). To see uniformity, a nonzero \(k\)-minor of the generic coefficient matrix is a polynomial of bounded degree in \(s,t\). It vanishes identically in \(t\) at only boundedly many slopes. The moving line for a fixed slope can contain a constant base point for generic \(t\) only at \([-s:1:0]\). The finite base locus has at most \(d^2\) points by intersecting one nonzero member with a generic combination avoiding its factors. Thus two distinct good slopes can be chosen in a bounded integer interval. The larger of their two absolute projections controls \(\max(|x|,|y|)\) by inversion of the two linear equations.

Multiply the restricted binary forms by all monomials in \(Y,Z\) of degree \(a=d+1-k\). By the growth assertion the span is full in degree \(d+a\), of dimension \(n=d+a+1\). Indeed each step before fullness decreases codimension by at least one. First take \(k\) independent rows multiplied by \(Z^a\), including \(G_1\), whose generic restriction is nonzero since substitution with variable \(t\) is injective on homogeneous forms of degree \(d\). Complete to \(n\) independent rows among all the products.

Their determinant is a nonzero integer polynomial in \(t\). Its height is bounded by a constant times the product of the \(n\) row heights before substitution, counting repeats, by direct expansion in bounded degree. At \(t=x+sy\) all rows vanish on \([Y:Z]=[y:1]\), so this determinant vanishes. Cauchy's root bound gives all three estimates, since the first \(k\) original rows are distinct and all heights are at least one. The origin satisfies the estimates trivially. \(\square\)

We will also use the two-form variant. Coprime integer forms of degrees \(e,l\ge1\) and heights \(A,C\) through \([x:y:1]\) give
\[
 b(P)\ll A^l C^e. \tag{3}
\]
Use the same projection avoiding the common points at infinity and the binary Sylvester determinant with \(l\) rows from the first form and \(e\) from the second. The determinant is nonzero over the function field because the moving line misses the finite intersection, and it vanishes at the required specialization.

## 3. The incidence lattice

For fixed \(P\), let \(\Lambda_P\subset\mathbb Z^N\) be the coefficient lattice of degree-\(d\) forms vanishing at \([x:y:1]\). It is the kernel of dot product with the degree-\(d\) Veronese vector, primitive because one entry is \(1\). Hence it has rank \(N-1\) and Euclidean covolume \(\asymp b(P)^d\). Indeed a kernel basis completed by a vector pairing to one has volume one, with normal height reciprocal to the length of the Veronese vector.

Let \(W\) be the rational span of \(\Lambda_P\cap[-H,H]^N\), of dimension \(r\). Choose successive independent forms \(G_i\) realizing the first \(r\) successive minima \(h_i\) in sup norm, and put \(D=\prod h_i\). Then
\[
 \#(\Lambda_P\cap[-H,H]^N)\ll H^r/D. \tag{4}
\]
For example the lattice \(\Lambda_P\cap W\) in its real span has covolume \(\asymp D\) by Minkowski's second theorem and norm equivalence. Its covering radius is \(O(H)\) by rounding in the basis of the sublattice generated by the \(G_i\). Disjoint translates, up to boundary, of its Voronoi region around all counted points fit in a ball of radius \(O(H)\), proving (4).

We need only \(P\) for which \(W\) includes an actual smooth form from the box. If \(r\ge2\), irreducibility of that form and independence of a second member give the no-common-component hypothesis of Section 2.

Partition by \(B\le b(P)<2B\) for dyadic \(B\ge1\). At fixed \(r,k\), the probability contribution of incidences on a shell is bounded by
\[
 \ll H^{-(N-r)} B^2 / D_{\min}, \tag{5}
\]
where \(D_{\min}\) is any uniform lower bound for \(D\) on that class. We use the union bound, so repeated counting of a curve at several points causes no problem. For \(r\ge2\) there are only \(O(\log(2H))\) possible shells by (2).

## 4. Full restrictions

Assume \(k=d+1\). Write \(m=N-1-r\). Then \(B\ll H^{d+1}\), \(D\gg B\) by (2). If \(m\ge d+1\), (5) is \(O(B/H^{m+1})=O(H^{-1})\).

For the other cases use the lattice of integral linear forms vanishing at \([x:y:1]\), of rank two and covolume \(\asymp B\). Write \(L\) for its first minimum in sup norm. Its second is \(\ll B/L\) by Minkowski, so \(L\ll\sqrt B\). Two independent such linear forms multiplied by degree-\((d-1)\) monomials span \(\Lambda_P\) rationally, since the ideal of the point is generated by the two forms. Thus we can complete \(G_1,\ldots,G_r\) by \(m\) such products of height \(\ll B/L\). Their combined volume is at least the covolume of \(\Lambda_P\). Hadamard's bound gives
\[
 D\gg B^{d-m}L^m. \tag{6}
\]
If \(m\le d-2\), (5) is now \(O(H^{-m-1}B^{2-d+m})=O(H^{-1})\).

For \(m=d-1,d\) partition further by dyadic \(M\le L<2M\). There are \(O(BM^2)\) points on the shell in this class. In fact a shortest linear form \(aX+bY+cZ\) is primitive, and since \(ax+by=-c\), necessarily \(\gcd(a,b)=1\). For \(q=\max(|a|,|b|)\ge1\) there are \(O(q)\) choices of the pair, \(O(M)\) choices of \(c\), and \(O(1+B/q)\) solutions on each line by the step vector \((b,-a)\). Summing over \(q\le2M\) gives the claim using \(M\ll\sqrt B\). Replacing \(B^2\) in (5) by \(BM^2\) gives
\[
 \ll H^{-m-1}B^{1-d+m}M^{2-m}.
\]
For \(m=d-1\) this is at most a constant times \(H^{-d}\). For \(m=d\) apply (3) to the shortest line and a smooth form from the box to obtain \(B\ll HM^d\). Thus the bound becomes
\[
 \ll H^{-d-1}B(B/H)^{(2-d)/d}
 \ll H^{2-d},
\]
using \(B\ll H^{d+1}\). All full-restriction cases together contribute \(O(H^{-1}\log^2(2H))\), with no cutoff on point height.

## 5. Directions at infinity

Write \(f_i\) for the homogeneous part of degree \(i\). Fix \(\eta>0\). Apart from a set of probability at most \(\eta\) for all large \(H\), the normalized leading part \(A=f_d/H\) lies in a fixed compact set \(K_\eta\) of binary forms of nonzero discriminant in the unit coefficient cube. Indeed the zero set of the nonzero binary discriminant has volume zero. Take \(K_\eta\) where its absolute value is at least a sufficiently small positive constant. The boundary has volume zero and normalized box counts converge by Riemann sums.

Also discard equations such that \(f(X,0)\) or \(f(0,Y)\) has a rational root, at probability cost \(O(H^{-1})\). To see this, homogenize either restriction as a binary form of degree \(d\). The zero form is negligible. A nonzero form with a rational projective root has a primitive integer linear factor of height \(L\), and by Gauss's lemma its complementary integral factor has height \(\ll H/L\). This follows by compactness since products of forms of sup norm one have their norms bounded away from zero in fixed degrees. Thus \(L\ll H\) and the number of such binary forms is
\[
 \ll \sum_{1\le L\ll H} L(H/L)^d \ll H^d
\]
by counting the \(O(L)\) linear factors of exact height \(L\). We discard all exceptions **once**, before summing shells.

Fix retained \(f_d,f_{d-1}\), with all lower coefficients still free. On the chart \(|x|\ge|y|\), \(x\ne0\), writing \(t=y/x\), \(a(t)=A(1,t)\) and \(c(t)=f_{d-1}(1,t)/H\), the equation divided by \(Hx^d\) gives
\[
 a(t)+c(t)/x=O(B^{-2}).
\]
For sufficiently large \(B\) this implies \(t=\alpha+O_\eta(1/B)\) for a real root \(\alpha\) of \(a\) with \(|\alpha|\le2\). Indeed the maximum of \(|a|\) and \(|a'|\) is bounded below uniformly on \(K_\eta\times[-2,2]\) since all roots are simple. Where \(|a(t)|\ll 1/B\) with \(|t|\le1\), the derivative is bounded away from zero on a uniform neighborhood by bounded second derivatives, so a real root lies within \(O_\eta(1/B)\). Taylor expansion now gives
\[
 |y-\alpha x-\beta|\le C_\eta/B,\qquad
 \beta=-c(\alpha)/a'(\alpha),\qquad |x|\le 2B. \tag{8}
\]
The other chart is symmetric. There are at most \(2d\) strips of this kind per fixed pair of leading parts.

Already \(t=\alpha+O_\eta(1/B)\) gives \(|y-\alpha x|\ll_\eta1\). For a fixed leading form alone there are therefore \(O_\eta(B)\) candidate points, with only boundedly many choices for the smaller coordinate given the larger. This holds trivially on bounded shells as well. Since there are \(O(H^{d+1})\) possible leading forms, the number of distinct candidate points for retained curves is
\[
 \ll_\eta \min(B^2,H^{d+1} B). \tag{9}
\]
Any shell estimate obtained with the factor \(B^2\) in (5) can therefore be multiplied by \(\min(1,H^{d+1}/B)\) with a constant depending on \(\eta\). This counts a union of candidate points. At each of them (4) still bounds **all** equations in the box.

## 6. Deficient restrictions at moderate heights

In this section and the next, work with \(B\le C_d H^{2d-1}\), for a sufficiently large fixed constant specified in Section 8.

Assume \(2\le k\le d\), so \(r\le 1+k(k-1)/2\). Equations (2) and (5) give the shell bound
\[
 \ll H^{-(N-r)}B H^{n-k}
 \ll H^{-(N-r)+2n-k},\qquad n=2d+2-k. \tag{7}
\]
For \(d\ge5\), the saving exponent
\[
 N-1-k(k-1)/2-(4d+4-3k)
\]
is concave in \(k\), with endpoint values \(N-4d\) and \(d-4\), both at least one. This proves the unrestricted assertion for \(r\ge2\) in these degrees.

For \(d=4\), \(k=3,4\), the respective maximal ranks are \(4,7\) and \(n=7,6\). In each case (7) saves at least \(H^{1/8}\) as a factor when \(B\le H^{n-1/8}\), by retaining \(B\) in the first bound. Otherwise (2) gives \(h_1\gg H^{7/8}\), so (5) is
\[
 \ll H^{2n-N+r/8}\ll H^{-1/2}.
\]
This already proves that almost surely no quartic zero has \(r\ge3\), since \(k=2\) forces \(r=2\).

For \(d=3,\ k=3\), one has \(n=5\), \(r=3,4\). At \(r=3\) equation (7) bounds the shell by \(O(B/H^5)\). Suppose \(r=4\). If \(G_1,G_2,G_3\) have no common component, their generic restriction has dimension at least three by (1) and at most three by dimension. Applying (2) to that subsystem gives \(h_1h_2h_3\gg B/H^2\), hence \(D\gg(B/H^2)^{4/3}\) by monotonicity of the minima. The shell contributes
\[
 \ll H^{-6} B^2(H^2/B)^{4/3}=(B/H^5)^{2/3}.
\]
If the first three have a common component, \(G_1\) is reducible over \(\mathbb Q\). Indeed a common geometric factor gives a nonconstant rational gcd by taking its conjugates, which cannot have degree three by independence. Take a primitive irreducible factor \(Q\) of \(G_1\) over \(\mathbb Q\) vanishing at \([x:y:1]\). It has degree at most two and height \(\ll h_1\). The latter follows from Gauss's lemma and compactness, since products of forms of sup norm one have their norms bounded away from zero in fixed degrees. Some \(G_i\) is coprime to \(Q\) because the full system has no common component. By (3),
\[
 B\ll h_1^3 h_4^2\le DH .
\]
The shell therefore contributes \(O(B/H^5)\). By (9) both \(B/H^5\) and \((B/H^5)^{2/3}\) can be multiplied by \(\min(1,H^4/B)\) for retained curves, giving \(O_\eta(H^{-2/3})\) per shell by splitting at \(B=H^4\).

Finally, for \(k=2\) we have \(r=2\), and the two spanning forms are coprime. By (3), \(D\gg B^{1/d}\). Combining (5) with (9) gives a contribution
\[
 \ll_\eta B^{1-1/d}H^{d+1-(N-2)} .
\]
For \(d=4\) this is \(O_\eta(H^{-2})\) even for \(B\ll H^8\). For \(d=3\) the bound is \(O_\eta(B^{2/3}H^{-4})=O_\eta(H^{-2/3})\) since here \(B\ll H^5\). Summing the \(O(\log(2H))\) shells gives \(o(1)\) at fixed \(\eta\).

## 7. Rank one and content at moderate heights

When \(r=1\) the primitive integer equation through \(P\) is determined up to sign within the box. Summing (9) to \(C_dH^{2d-1}\), there are \(O_\eta(H^{3d})\) possible signed primitive equations arising from retained curves this way. For each content \(1\le j\le H\), there are also \(O((H/j)^N)\) possible primitive equations of height at most \(H/j\). Writing \(\Delta=N-3d=(d-1)(d-2)/2>0\), the probability contribution is
\[
 \ll_\eta H^{-N}\sum_{j\le H}\min(H^{3d},(H/j)^N)
 \ll_\eta H^{-\Delta(1-1/N)},
\]
by splitting at \(H^{\Delta/N}\). This accounts also for nonprimitive equations.

## 8. Far points by collinearity and divisibility

Now let \(C_d H^{2d-1}<B\le Y\). For fixed \(f_d\) and fixed \(P\) on this shell, at most one smooth equation in the box is possible. In fact, if two distinct equations have the same leading part, their difference has degree at most \(d-1\), height at most \(2H\), and vanishes at \(P\). It is nonconstant and coprime to either irreducible equation, so (3) gives \(B\ll H^{2d-1}\), a contradiction if \(C_d\) is chosen larger than this implied constant.

Fix both \(f_d,f_{d-1}\). Consider all integer candidates in one strip (8), before choosing any lower coefficients. Divide \([-2B,2B]\) into \(O_\eta(1)\) intervals of length at most \(\delta B\), with \(4\delta C_\eta<1\). In each interval all candidate points are collinear. Indeed the twice-area determinant of any three of them is an integer, and subtracting \(\alpha x+\beta\) from the second coordinate leaves the determinant unchanged. Taking differences from the first point bounds its absolute value by \(4\delta C_\eta<1\).

An interval with at most one candidate gives at most one equation by the uniqueness just proved. Otherwise choose two distinct candidates. Their first coordinates differ, since for large \(B\) the strip has vertical width less than one. Thus every candidate in this interval satisfies one common equation
\[
 q y=p x+c_0,\qquad q\ne0,\qquad
 |p|,|q|\ll B,\quad |c_0|\ll B^2,
\]
with integer coefficients obtained by taking coordinate differences and a two-by-two determinant. This line is fixed by the candidates of the strip, independently of the lower coefficients of the curve.

For an actual zero on the line, substitute \(y=(p x+c_0)/q\) into \(f\) and multiply by \(q^d\). The resulting polynomial in \(x\) is integral, whence
\[
 x\ \bigm|\ q^d f(0,c_0/q)=:M.
\]
Here \(x\ne0\) on this chart. The integer \(M\) is nonzero by the rational-root exclusion in Section 5, and \(|M|\ll H B^{2d}\). Once the leading pair has been fixed, it depends on only the \(d-1\) coefficients of \(1,Y,\dots,Y^{d-2}\). For each of their \(O(H^{d-1})\) choices, the first coordinate has at most \(2\tau(|M|)\) possibilities, where \(\tau\) counts positive divisors. The line determines the second coordinate. Each resulting point determines at most one entire equation by the initial uniqueness argument. The opposite chart uses \(f(c_0/q,0)\) instead and the same count.

There are \(O(H^{2d+1})\) leading pairs. Therefore the number of retained equations with a zero on this shell is at most
\[
 \ll_\eta H^{3d} \max_{1\le m\le C'_d H Y^{2d}} \tau(m). \tag{10}
\]
For \(X\) sufficiently large the elementary bound
\[
 \log\max_{m\le X}\tau(m)\le 3\,\frac{\log X}{\log\log X}
\]
suffices. Indeed primes at most \(\sqrt{\log X}\) contribute \(O(\sqrt{\log X}\log\log X)\) to the logarithm by bounding each exponent by \(\log X/\log 2\). Larger primes occur with total multiplicity at most \(2\log X/\log\log X\), and \(a+1\le2^a\) for each exponent \(a\).

Take \(Y=\exp(c_d\log H\log\log H)\) with \(c_d=\Delta/(24d)\). For \(X=C'_d H Y^{2d}\) the divisor bound gives \(\max_{m\le X}\tau(m)\le H^{\Delta/4+o(1)}\). There are \(O(\log(2Y))=H^{o(1)}\) shells. Dividing (10) by the box size and summing gives \(O_\eta(H^{-3\Delta/4+o(1)})\). The moderate ranges were already \(o(1)\) for fixed \(\eta\). Taking the upper limit and then letting \(\eta\) tend to zero proves the height assertion, including all smaller cutoffs. Finally by (3) any zero admitting a second independent short equation would have \(b(P)\ll H^{2d}\), already in the excluded range for large \(H\). This proves the assertion without a height cutoff as well. \(\square\)

## 9. What the argument uses and where it stops

The first geometric step identifies the arithmetic equations through a point with a slice of the integer lattice perpendicular to its Veronese image. The second analyzes the short vectors as a linear system on the projective plane. Restriction to a moving line gives two controls simultaneously. Restricted systems of small dimension limit the original rank by (1), and taking products on the line gives the elimination estimates (2). For full restrictions, the point ideal furnishes lattice completions in (6). These bounds return to the original coefficient box by (4), without assuming a height distribution for the integral points on an individual curve.

The Veronese lattice method has substantial antecedents. See P. Le Boudec, [Height of rational points on random Fano hypersurfaces](https://arxiv.org/abs/2006.02288), and T. Browning, P. Le Boudec and W. Sawin, [The Hasse principle for random Fano hypersurfaces](https://annals.math.princeton.edu/2023/197-3/p03), *Annals of Mathematics* 197 (2023), 1115–1203, especially [Section 3 of the preprint](https://arxiv.org/pdf/2006.02356). Their random rational-point problems differ from the integral plane-curve question here. The estimates needed in this argument have been derived above from classical lattice and algebraic facts.

In the far range the top two homogeneous parts specify thin strips, and the integral area determinant confines the candidates to a bounded number of lines per shell. The resulting divisibility condition uses only a small part of the free coefficient set. The remaining limitation is the growth of the worst-case divisor bound and the number of shells at unrestricted heights. The proof neither assumes a conjectural upper bound on point heights nor establishes one.

## 10. Conditional resolution of the unrestricted problem

**Conditional corollary.** Assume the rational-point case of the truncated Vojta inequality on the single projective pair described below. Then the probability that \(f\) has any integral zero, with no restriction on height, tends to zero for every fixed \(d\ge3\).

The external input is the inequality in Theorem A of OpenAI, [*Vojta's conjecture and strong Bombieri–Lang*](https://github.com/openai/math/blob/main/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf), December 11, 2026. We treat this preprint as a hypothesis. No effectivity or extension-field uniformity is needed.

*Proof under the hypothesis.* Work over \(\mathbb Q\) on the universal incidence variety
\[
 U=\{(P,[F])\in\mathbb P^2\times\mathbb P^{N-1}:F(P)=0\},
 \qquad D=U\cap\{Z=0\},
\]
where \(P=[X:Y:Z]\) and \([F]\) is the projective vector of degree-\(d\) coefficients. Evaluation by all monomials gives a surjection \(\mathcal O^N\to\mathcal O(d)\) on the plane. Thus \(U\) is the projective bundle of lines in its kernel and \(D\) is the restriction to the line at infinity. In particular \(U\) is smooth, projective and geometrically integral, and \(D\) is a smooth reduced divisor. These descriptions hold over \(\mathbb Z\) as well. By adjunction for the incidence hypersurface of bidegree \((d,1)\),
\[
 K_U+D=\mathcal O_U(d-2,1-N).
\]

Apply the hypothesized inequality with degree bound one, \(A=\mathcal O_U(1,1)\) ample, and \(\varepsilon=1/2\). At \(P=[x:y:1]\) with integral coordinates and rational \([F]\), the field discriminant term vanishes. In the displayed integral model the point avoids \(D\) at every finite prime, as the last coordinate remains one, and \([F]\) is represented by a primitive coefficient vector. Hence the truncated count vanishes. Outside a fixed proper closed subset \(E\subset U\), additivity of logarithmic heights yields
\[
 (d-2-1/2)\log b(P)
 \le (N-1+1/2)h([F])+O_d(1).
\]
Since \(h([F])\le\log H\), this is a polynomial bound, including for cubics.

We must still control points inside \(E\), which may dominate the coefficient space. Choose a bihomogeneous integer polynomial \(G(P,F)\) of bidegree \((e,l)\) vanishing on \(E\) but not identically on \(U\), for instance using the Segre embedding. The condition that \(G(\cdot,F)\) is divisible by \(F\), allowing zero, is closed on coefficient space. Indeed multiplication by nonzero \(F\) from degree \(e-d\) to degree \(e\) is injective, using the zero space for negative degrees. Membership in its image is expressed by vanishing of the augmented minors of size one more than this constant rank. The condition is proper because otherwise \(G\) would vanish everywhere on \(U\). Therefore it costs \(O_d(H^{-1})\) in probability by a nonzero minor and the grid bound.

Outside this further exceptional set and the singular curves, \(G(\cdot,F)\) is coprime to the geometrically irreducible \(F\). It has coefficient height \(O_d(H^l)\) when evaluated on the given coefficient vector. If \(e=0\) it has no zero. Otherwise a point in \(E\) is a common zero, so the two-form resultant estimate (3), with constants for the fixed degrees \(d,e\), gives \(b(P)\ll_d H^{e+dl}\). All constants here may depend on the fixed data supplied by the hypothesis.

Thus apart from \(O_d(H^{-1})\) of the equations, all integral zeros have height bounded by a single fixed power of \(H\). Applying the unconditional theorem to this power proves the conditional corollary. \(\square\)

## 11. A stronger bound from the next two terms at infinity

**Stronger theorem.** Let \(\Delta=N-3d=(d-1)(d-2)/2\). For every function \(R_*(H)\ge1\) with \(\log R_*(H)=o(H^\Delta)\), the probability of any integral zero of height at most \(R_*(H)\) tends to zero. For instance one may use
\[
 R_*(H)=\exp\big(H^\Delta/\log H\big).
\]
This proof uses Sections 5 and 8 for the asymptotes and lines, then refines the estimate for the number of points on each line. The earlier divisor argument covers every fixed polynomial range needed at the lower end.

### 11.1. Generic hypotheses

For this section use \(F_j=f_j\) and take the chart \(|y|\ge |x|\) first, interchanging the coordinates in Sections 5 and 8. Write \(A(t)=F_d(t,1)/H,\ G(t)=F_{d-1}(t,1)/H\). We use roots \(\alpha\) in \([-2,2]\) and \(\beta=-G(\alpha)/A'(\alpha)\). For two or more lattice points on one of the resulting line segments, write \(qx=py+a\) with \(q>0\) and \(\gcd(p,q)=1\), taking the primitive direction vector. Subtracting the strip inequalities gives \(|q\alpha-p|\ll1/B\). Here \(\eta\) below denotes a Taylor coefficient, separate from the earlier exceptional probability.

In addition to the earlier exclusions, discard reducible leading binary forms over \(\mathbb Q\). This costs \(o(1)\). Indeed a factorization in degrees \(e,d-e\) with \(1\le e\le d/2\) can be taken integral. For first factor of height \(m\) there are \(O_d(m^e)\) choices, and the other has height at most \(O_d(H/m)\) by the same norm argument as before. The total is
\[
 \ll_d \sum_{1\le e\le d/2}
 H^{d-e+1}\sum_{m\ll_d H}m^{2e-d-1}
 \ll_d H^d\log(2H).
\]
We can also suppose that the coefficients of \(X^d,Y^d\) have absolute value at least \(\epsilon H\), by excluding an additional probability \(O_d(\epsilon+1/H)\). Thus all complex roots of the normalized leading polynomials in both charts are bounded by a constant depending on \(\epsilon,d\).

In the first chart write \(J(t)=F_{d-2}(t,1)/H\), \(U(t)=F_{d-3}(t,1)/H\), keeping \(A,G,\alpha,\beta\) as before. Taylor expansion gives
\[
 x=\alpha y+\beta+\frac{\gamma}{y}+\frac{\eta}{y^2}+O(|y|^{-3}),
\]
where the following expressions on the right are evaluated at \(\alpha\):
\[
 \gamma=-\frac{A''\beta^2/2+G'\beta+J}{A'},\qquad
 \eta=-\frac{A''\beta\gamma+A'''\beta^3/6+
                 G'\gamma+G''\beta^2/2+J'\beta+U}{A'}.
\]
Indeed substituting the proposed approximation for \(x/y\) in the normalized curve equation cancels the terms through \(y^{-3}\). The derivative with respect to \(t\) stays bounded away from zero near the root, so the error in \(x/y\) is \(O(|y|^{-4})\) by the mean value theorem. The coefficients and errors are uniformly bounded under the fixed compact restrictions. The calculation works also for \(d=3\), when \(U\) is constant.

Fix a small number \(\delta>0\). Discard forms with \(|\gamma|<\delta\) at any relevant real root in either chart. For fixed \(F_d,F_{d-1}\) and fixed other coefficients of \(F_{d-2}\), varying the coefficient of \(Y^{d-2}\) in the first chart gives an arithmetic progression for \(\gamma\) with step \(1/(H|A'(\alpha)|)\gg_d 1/H\) in magnitude. Thus the cost is \(O_d(\delta+1/H)\), summed over boundedly many roots and the two charts. This is a single global exclusion, independent of the shell.

### 11.2. Separation in slope and in the next coefficient

We only need shells with \(B\ge H^{d^2+2}\), since any fixed polynomial cutoff is already covered. Use the same strips and interval subdivision as in Section 8, determined solely by \(F_d,F_{d-1}\). For each line containing at least two points, \(p/q\) is bounded, \(|q\alpha-p|\ll B^{-1}\), and \(F_d(p,q)\) is a nonzero integer by irreducibility. Hence
\[
 1\le |F_d(p,q)|\ll H q^{d-1}|p-q\alpha|,
 \qquad
 q\gg (B/H)^{1/(d-1)}.
\]
In particular \(q/H^d\) tends to infinity uniformly here. The \(y\)-coordinates of points on this line all lie in a single residue class modulo \(q\).

For each fixed pair of leading pieces and root, different lists \(F_{d-2}\) give \(\gamma\)'s separated by \(\gg H^{-(2d-2)}\). Indeed let \(V(t)\) be the unnormalized difference of two such pieces evaluated at \((t,1)\). The degree-\(d\) polynomial \(F_d(t,1)\) is irreducible, so its resultant with the nonzero polynomial \(V\) is a nonzero integer. Its magnitude is the absolute leading coefficient of \(F_d(t,1)\) raised to \(\deg V\), times the product of \(|V|\) over the \(d\) complex roots. Each factor at the other \(d-1\) roots is \(O(H)\), so
\[
 |V(\alpha)|\gg H^{-(d-2)-(d-1)} .
\]
The difference in \(\gamma\)'s is \(|V(\alpha)|/(H|A'(\alpha)|)\) in magnitude, proving the separation.

### 11.3. Counting the intersections, including tangency

Put \(s=y/B\), so \(1\le |s|\le2\). For a fixed line of Section 8 set
\[
 L(s)=a_2 s^2+a_1s,\quad
 a_2=(p/q-\alpha)B^2,\qquad a_1=(a/q-\beta)B .
\]
Multiplying the expansion by \(y\) shows that a candidate point must satisfy
\[
 L(s)=\gamma+\frac{\eta}{Bs}+O(B^{-2}).
\]
For now retain only \(|L(s)-\gamma|\le C/B\).

If \(|a_2|<\delta/16\), this band has \(|L(s)|\ge\delta/2\) for large \(H\), so
\[
 |L'(s)|=|L(s)/s+a_2s|\ge\delta/8.
\]
Thus there are boundedly many intervals of \(y\)-length \(O_\delta(1)\), by splitting at the turning point. Otherwise let \(v=-a_1^2/(4a_2)\) be the vertex value. For \(|\gamma-v|\ge H^{-2d}\),
\[
 |L'(s)|^2=4|a_2||L(s)-v|\gg_\delta H^{-2d}
\]
throughout the band, because \(C/B=o(H^{-2d})\). Each interval on a monotone branch now has \(y\)-length \(O_\delta(H^d)\), strictly less than \(q\) for large \(H\). The residue constraint gives at most one point per interval. This covers all but at most one list \(F_{d-2}\), by the separation just proved.

For that possible exceptional list, fix \(F_{d-3}\) as well and use the full band
\[
 \left|L(s)-\gamma-\eta/(Bs)\right|\le C/B^2.
\]
On either chart interval \([1,2]\) or \([-2,-1]\) the second derivative of the expression inside the absolute value has magnitude at least \(\delta/16\) for sufficiently large \(H\), since it equals \(2a_2-2\eta/(Bs^3)\) and \(|a_2|\ge\delta/16\). The band therefore lies in at most two intervals of \(s\)-length \(O_\delta(B^{-1})\) on each side. To see this, change sign for convexity if necessary, split into monotone branches, and compare the midpoint of each interval to the average of its endpoints. Their difference is at least the lower curvature bound times the squared interval length divided by eight, while the band has total width \(2C/B^2\). This yields only \(O_\delta(1)\) integer \(y\)'s for each choice of \(F_{d-3}\).

### 11.4. Summation

For each pair of leading pieces, root and line, we have shown that at most
\[
 O(H^{d-1}+H^{d-2})
\]
integer points can occur. The first term counts the choices for \(F_{d-2}\), the second the choices for \(F_{d-3}\) in the sole possible exceptional case. Singletons are covered by this bound as well. All constants here may depend on the fixed exclusions. Each candidate point determines at most one equation with the specified leading part by Section 8. There are \(O(H^{2d+1})\) pairs of leading pieces and boundedly many strips and lines per pair per shell. The per-shell probability after exclusions is consequently \(O(H^{3d-N})=O(H^{-\Delta})\).

There are \(O(1+\log R_*(H))=o(H^\Delta)\) shells. Sum this bound and use the earlier polynomial-range result for the lower end, including any shell straddling its boundary. The excluded probability has arbitrarily small limit superior by the initial choices of the leading-form neighborhood, \(\epsilon\), and \(\delta\). This proves the stronger theorem. \(\square\)

### 11.5. Separating the slopes of crowded strips

Under the same global exclusions as above, the probability in the large shells up to \(R_*(H)\) is bounded by a constant times
\[
 H^{2d+1-N}\left(H^{1/2}(1+\log R_*)+
 H^{d-1}\left(1+\frac{\log R_*}{\log H}\right)\right).
 \tag{11}
\]
Consequently **the density-zero conclusion holds whenever**
\[
 \log R_*(H)=o(H^\Delta\log H).
\]
In particular \(R_*(H)=\exp(H^\Delta)\) is admissible. The constants in (11) may depend on the fixed exclusions, which are removed after taking the limit superior as before.

Fix the top two homogeneous parts, a chart and a root. Use the same subdivision of each strip into boundedly many collinear pieces. Count distinct points that arise from at least one retained equation, allowing the other coefficients to vary. There is at most one such equation per point for these fixed data. Pieces with at most \(H^{1/2}\) points give the first term in (11) after summing and normalizing.

On each remaining piece take the primitive slope \(p/q\), with \(q>0\). The extreme points differ by \(k(p,q)\) with \(|k|\ge H^{1/2}-1\). Subtracting their strip inequalities gives
\[
 q\ll B/H^{1/2},\qquad |q\alpha-p|\ll 1/(BH^{1/2}),
 \qquad |q\alpha-p|\ll 1/(Hq).
\]
If \(p'/q'\) is a different such slope with \(q'\ge q\), then
\[
 1\le |pq'-p'q|\ll H^{-1}(q'/q+q/q').
\]
Thus successive denominators grow by a factor \(\gg H\). Since they are \(O(R_*)\), at most \(O(1+\log R_*/\log H)\) slopes occur.

A single slope cannot contribute crowded pieces in unboundedly many shells. First, on the line \(qx=py+a\),
\[
 |a-q\beta|\le |q\alpha-p|\,|y|+O(q/B)\ll H^{-1/2}.
\]
Hence the integer \(a\) is unique for that slope across the crowded pieces. Second, put \(u=p/q-\alpha\) and \(w=a/q-\beta\). The expansion and the exclusion of small \(\gamma\) imply
\[
 \delta/2\le |u y^2+w y|\le C
\]
at every retained point for sufficiently large \(H\). When the magnitudes of the two terms are within a factor two, \(|y|\) is within a factor two of \(|w/u|\). Otherwise the dominant term is bounded above and below by positive constants depending only on the exclusions. This also handles a zero coefficient. Either way only boundedly many dyadic shells can occur, uniformly in \(u,w\).

The bound of Section 11.4 per line and shell therefore gives the second term in (11), after multiplying by the number of leading pairs and dividing by the box size. This proves the improvement. \(\square\)

For cubics this permits height \(\exp(H)\), for quartics \(\exp(H^3)\), and for quintics \(\exp(H^6)\). No finite truncation by itself rules out zeros beyond it. Section 10 explains exactly what additional arithmetic hypothesis gives the unrestricted conclusion.

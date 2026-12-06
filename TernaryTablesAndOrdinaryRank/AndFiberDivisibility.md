# Fiber divisibility and ordinary rank for independent AND graphs

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let a system of Boolean quadratic equations on \(V\) have solution set projecting linearly onto exactly \(A^m\), with arbitrary auxiliary coordinates. Its polar span is the linear span of the alternating forms of the equations. Write \(2r\) for its ordinary generic rank, taken over the rational function field in the combination coefficients.

We prove the ordinary rank bound \(2r\ge 2m\) in several regimes beyond affine feasible domains. These include a single independent compatibility equation, a positively biased rank-two compatibility equation with a specified restriction property, and rank-six constant-rank pencils of effective support at most ten for four AND gates.

## Reduction to effective coordinates

Let \(W\) be the common radical of the original polar span, and fix a complement \(T\) of dimension \(n\). On \(u+w\), with \(u\in T,w\in W\), the equations have vector form
\[
 q(u)+Lw=0
\]
for a fixed linear map \(L\). Thus the feasible set \(S\subseteq T\) is defined by the annihilator of \(\operatorname{im}L\) applied to \(q\). Call the span of these polynomials \(C\), and write \(c=\dim C\). These are Boolean polynomials viewed as functions, so identically zero linear combinations may be dropped. Since \(S\) is nonempty, the constant-one function does not belong to \(C\).

The visible image of \(\ker L\) stabilizes \(A^m\) by translation. This image is zero. Indeed, in one block the four points of \(A\) are affinely independent, so a nonzero difference is realized by at most one unordered pair and cannot preserve the whole set. Thus every feasible \(u\) has a unique visible value. Extend a linear right inverse to \(L\) on \(\operatorname{im}L\) to the whole equation-value space. Applying it to \(q(u)\) and projecting yields a quadratic map \(\Phi\) defined on \(T\), with \(\Phi(S)=A^m\). The polars of the coordinates of \(\Phi\) and of the elements of \(C\) belong to the original span restricted to \(T\). In particular, \(n\ge 2m\).

## A divisor for every fiber

For any \(y\in A^m\), there is one quadratic equation on \(T\) per block that tests equality to that block of \(y\) on \(S\). Indeed, every function on the four affinely independent points in one \(A\) is the evaluation of an affine-linear function of the three visible coordinates, so the indicator of \(y_i\) becomes quadratic after substitution. Therefore
\[
 \#\{u\in S\mid\Phi(u)=y\}
\]
is the number of simultaneous zeros of \(c+m\) quadratic equations with polar forms in the restricted span.

For a Boolean quadratic polynomial \(f\) on \(n\) variables whose polar rank is \(2s\), its integer sign sum is either zero or \(\pm 2^{n-s}\). To see this, squaring its mean sign and substituting a difference \(h\) for one input leaves only \(h\) in the polar radical by character cancellation. The normalized restriction \(f(h)+f(0)\) is linear on that radical, so the squared mean is zero if it is nonconstant and \(2^{-2s}\) otherwise. This includes constants and affine polynomials. Every sum in the preceding paragraph therefore has its possible nonzero sign sums divisible by \(2^{n-r}\).

Expand the simultaneous zero test as the average of signs of all \(2^{c+m}\) combinations. It follows that each output fiber size is divisible by \(2^{n-r-c-m}\) when that exponent is nonnegative. In all cases a positive fiber has size at least that number, since a negative exponent only weakens the integer bound. As all \(4^m\) fibers are nonempty,
\[
 |S| \ \ge\ 2^{n+m-r-c}.
\]

There are two immediate consequences.

1. If \(c>0\) and \(r<m\), then \(c\ge m-r+1\). Otherwise the displayed bound would give \(|S|\ge 2^n\), whereas a nonzero constraint excludes a point. In particular a single independent compatibility equation forces \(r\ge m\).
2. If a quadratic map on an entire \(n\)-dimensional affine binary domain has image contained in \(A^m\) and its coordinate polar span has generic rank at most \(2r\), its image contains at most \(2^{m+r}\) points. This applies the same fiber divisor with \(c=0\), but without assuming surjectivity.

Quantitatively, suppose every nonzero \(q\in C\) has mean sign at most \(2^{-h}\) for \(h\ge1\). This holds, for example, if every nonaffine nonzero \(q\) has polar rank at least \(2h\), allowing nonconstant affine \(q\) of mean zero. The same expansion of the \(c\) constraints gives
\[
 |S|/2^n\le 2^{-c}\bigl(1+(2^c-1)2^{-h}\bigr).
\]
Combining with the fiber lower bound and assuming \(r<m\) yields
\[
 2^c\ge 1+2^h(2^{m-r}-1),\qquad c\ge m-r+h .
\]
For the last step, \(2^{m-r}-1\ge 2^{m-r-1}\), and the extra one makes the lower bound strictly exceed \(2^{m-r+h-1}\).

## An effective support bound from the two binary ranks

Assume the minimum positive rank among binary elements of the restricted polar span is \(2b\). This minimum exists for \(m>0\): a system with only affine polynomials, after effective reduction, could project only to an affine space. Write \(\delta=|S|/2^n\).

Fix any one visible block. Its four point indicators \(f_a\) on \(S\) have conditional mean signs averaging \(1/2\): the four indicator values sum to one as integers at every feasible point. For every \(a\) and \(q\in C\), the polynomial \(f_a+q\) is nonconstant on \(S\) and thus nonconstant on \(T\). Its mean sign is at most \(2^{-b}\), since its positive polar rank is at least \(2b\) if nonaffine and its mean is zero if affine. By expansion of the \(c\) feasibility constraints,
\[
 \mathbb E[(-1)^{f_a}\mid S]
   =\frac{1}{2^c\delta}\sum_{q\in C}\mathbb E[(-1)^{f_a+q}]
   \le \frac{2^{-b}}{\delta}.
\]
Consequently \(\delta\le 2^{1-b}\), and \(n\ge 2m+b-1\).

If \(r<m\) this last inequality is strict. Suppose \(n=2m+b-1\). The lower bound \(|S|\ge 2^{2m}\) and the upper bound \(\delta\le 2^{1-b}\) then make \(\Phi:S\to A^m\) bijective, with \(\delta=2^{1-b}\). Apply the constraint density upper bound with \(h=b\). It gives \(c\le b-1\), because \(c=b\) gives an upper bound strictly less than \(2^{1-b}\), and the upper bound decreases with \(c\). Now let \(f=\sum_i z_i\), where \(z_i\) is the product coordinate of the \(i\)-th visible block pulled back by \(\Phi\). The sum of its signs over \(S\) is exactly \(2^m\). Each block contributes three positive signs and one negative sign, and \(\Phi\) is bijective. But that sum, by the same sign expansion over \(C\), is divisible by \(2^{n-r-c}\). The exponent satisfies
\[
 n-r-c=2m+b-1-r-c\ge 2m-r>m.
\]
This contradicts the exact value \(2^m\). Thus \(r<m\) implies \(n\ge 2m+b\).

For four gates, an upper-rank-six pencil with every nonzero binary member of rank six would have \(r=b=3\). It therefore needs effective support at least eleven. This rules out the natural ten-dimensional exterior-power pencil on \(\bigwedge^2\mathbb F_2^5\), even with arbitrary auxiliary variables of common-radical type. The rank hypothesis for that pencil follows directly: a nonzero vector of \(\mathbb F_2^5\) may be taken to the first basis vector, and the bilinear top-wedge product pairs the six 2-subsets of the remaining four basis vectors in three nondegenerate pairs, with all 2-subsets using the first vector in its radical.

## A positively biased rank-two compatibility constraint

Suppose \(C\) contains a quadratic \(q_0\) with polar rank two and mean sign \(+1/2\). Let \(H\) be its polar radical. Assume every compatibility polar vanishes on \(H\times H\). Then the ordinary rank bound \(r\ge m\) holds.

The sign computation above implies that \(q_0\) is constant on every \(H\)-coset. The set where \(q_0=1\) occupies exactly one of the four cosets, so at most three can meet \(S\). Within each of the other cosets every constraint from \(C\) is affine on the slice, by the assumed vanishing. Hence its intersection with \(S\) is an affine domain, or is empty.

The generic rank of the polar pencil restricted to \(H\) is at most \(2r-2\). To prove the drop, let \(M\) be the matrix of the polar of \(q_0\), and let \(B\) be a generic combination of the original polars on \(T\). In \(M+tB\), with an independent indeterminate \(t\), take a principal pivot on a two-dimensional complement of \(H\). Its constant term is invertible. The Schur complement on \(H\) has the form \(tB_{HH}+O(t^2)\). Any nonzero \(b\times b\) minor of \(B_{HH}\) gives a nonzero leading coefficient for the corresponding minor of that Schur complement. Therefore the full generic rank is at least \(2+\operatorname{rank}(B_{HH})\), as asserted.

Each nonempty affine slice now has image at most \(2^{m+r-1}\) by the fiber-divisibility bound. If \(r\le m-1\), the union of the three images has size at most \(3\cdot 2^{2m-2}<4^m\), a contradiction.

Here is one sufficient condition for finding such a constraint. Suppose the feasible density in \(T\) is at least \(1/2\), there is a nonzero compatibility equation, and the binary upper rank of compatibility polars is at most two. If an affine equation is present, eliminate it by restricting \(T\) to its zero hyperplane. Repeat until there are no nonzero affine constraints or no constraints. This process preserves the image, does not increase generic rank, keeps the feasibility density at least \(1/2\), and does not increase the binary upper rank. If no constraints remain, the affine-domain capacity bound gives \(r\ge m\).

Otherwise, each nonzero compatibility polar has rank two. Some compatibility equation has positive sign mean, since if all nonzero means were nonpositive then the density is at most \(2^{-c}\). For \(c=1\) the bound \(r\ge m\) already follows from the single-compatibility result. For \(c\ge2\) the density would be less than \(1/2\). Thus there is a rank-two equation of mean sign \(+1/2\). Every other compatibility polar vanishes on its radical: the two-dimensional covector supports of any two nonzero rank-two forms intersect, since disjoint supports would make their binary sum have rank four. A common covector from the intersection vanishes on the radical of the chosen form, so the other form restricts to zero there. The previous argument therefore applies.

In particular these arguments give \(r\ge m\) for support at most \(2m+1\) with compatibility polars of binary upper rank two. All rank bounds in this note concern ordinary generic rank. The unrestricted \(2m\) bound is not implied by the additional hypotheses proved here.

## Compatibility classification at support at most \(2m+1\)

Assume \(n\le2m+1\). The ordinary rank bound \(r\ge m\) holds unless \(c=2\) and the compatibility span has a binary polar of rank four. In particular it holds if there are three or more independent compatibility constraints, with no restrictions on the other equation polars or auxiliary coordinates.

Suppose toward a contradiction that \(r<m\). If \(C\) contains a nonconstant affine constraint, restrict \(T\) to its zero hyperplane. Its new dimension is at most \(2m\). Since it still supplies \(2^{2m}\) visible points and each input supplies at most one, the dimension is \(2m\) and its entire hyperplane must be feasible. The affine-domain capacity bound then gives \(r\ge m\). Hence the polar map on \(C\) is injective. The divisor bound gives \(c\ge2\).

The feasible density is at least \(1/2\). If \(\beta(q)\) is the mean sign of a compatibility polynomial, Fourier expansion gives
\[
 \sum_{0\ne q\in C}\bigl(1/2-\beta(q)\bigr)\le 1/2 .
\]
Each summand is nonnegative. A rank at least six would contribute at least \(3/8\), leaving at most \(1/8\) for all other summands. Every other nonzero constraint would then have mean sign at least \(3/8\), hence have rank two and mean sign exactly \(1/2\). Since \(c\ge2\), the high-rank row is the sum of two other nonzero rows and would have polar rank at most four, a contradiction. Thus all nonzero polars have rank two or four, and there are at most two of rank four. If there are none, the previously proved rank-two criterion applies. It remains to exclude \(c\ge3\) when there is a rank-four polar.

Work in the polar image of \(C\), continuing to use \(C\) for that isomorphic binary space. Fix a rank-four element \(P\). For any pair \(B,B+P\) both of rank two, the sum of their two two-dimensional covector supports contains the support of \(P\). The latter has dimension four, so both supports lie in this same four-dimensional space \(U\). Aside from the pair \(\{0,P\}\), at most one pair is exceptional, since there is at most one other rank-four row \(Q\). If there is such a \(Q\), choose \(B\) outside \(\operatorname{span}(P,Q)\), which is possible since \(c\ge3\). Both \(B\) and \(B+Q\) belong to nonexceptional pairs and hence are supported in \(U\). So their sum \(Q\) is also supported in \(U\), as is \(P+Q\). This proves that the whole polar image is supported in \(U\).

The four-dimensional Pfaffian is a nonzero degree-at-most-two Boolean polynomial on the \(c\) coefficients of the polar image. It is one exactly at the rank-four members. By the quadratic sign bound, a nonzero Boolean quadratic has density at least \(1/4\), so there are at least \(2^{c-2}\) such members. We already know there are at most two. Thus \(c=3\) and there are exactly two, \(P,Q\). Their two deficits account for the entire allowed \(1/2\), and every other nonzero compatibility row has mean sign \(+1/2\).

Take the compatibility equation with polar \(D=P+Q\). It has rank two and mean sign \(+1/2\). Translation by \(D\) swaps the two rank-four elements, so the Pfaffians of \(B+D\) and \(B\) agree for every row \(B\). In a covector basis of \(U\) in which \(D=e_1\wedge e_2\), the difference of these two Pfaffians is the coefficient \(B_{34}\), by the formula
\[
 \operatorname{Pf}(B)=B_{12}B_{34}+B_{13}B_{24}+B_{14}B_{23}.
\]
Thus \(B_{34}=0\) for every row. Because all rows are supported in \(U\), this says exactly that they vanish on the radical of \(D\). The positively biased rank-two criterion now gives \(r\ge m\), a contradiction.

The same criterion can weaken the support requirement in the separate rank-two case. If \(c>0\), the compatibility polar map is injective, its binary upper rank is two, and \(n<2m+c\), then the feasible density exceeds \(2^{-c}\). This forces one nonzero equation to have positive mean sign, which is then \(+1/2\). Again any two nonzero rank-two supports intersect, so the positively biased rank-two criterion gives \(r\ge m\). In this last assertion there is no assumption \(n\le 2m+1\).

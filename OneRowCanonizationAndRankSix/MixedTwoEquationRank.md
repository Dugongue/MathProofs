# Ordinary rank in the mixed two-equation form

Let a Boolean quadratic system project linearly onto \(A^m\), where \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Eliminate the common radical of the original polar pencil. Suppose the effective coordinates include independent binary coordinates \(a,b,u,v,w\) and the compatibility equations are
\[
 ab=0,\qquad uv+aw=0.
\]
The effective quadratic map to visible coordinates is denoted by \(\Phi\). Let \(K=\ker a\cap\ker u\cap\ker v\), and let \(H\) be the common radical of the restriction of the full pencil to \(K\).

**Theorem.** The ordinary generic rank is at least \(2m\) if \(\dim H\ge 2\), if the restricted generic radical on \(K\) is the scalar extension of \(H\), or if \(m\le 3\). The result permits arbitrary auxiliary coordinates. The proof also shows that in any rank-deficient presentation, the fixed binary coordinates \(b,w\), restricted to \(K\), lie in the rowspace of its generic matrix and are constant on each visible fiber contained in \(a=0\).

## Reductions and saturated slices

Choose a complement to the common radical of the original polars. On the direct sum, the equation vector is of the form \(q(z)+Lh\), with \(L\) linear on the common radical. The effective feasible set \(S\) consists of \(z\) for which \(q(z)\) belongs to the image of \(L\). The visible projection of \(\ker L\) must stabilize \(A^m\) by translations and is zero. Indeed no nonzero translation stabilizes the four affinely independent points of \(A\). Choosing a linear right inverse on the image of \(L\) and extending it linearly gives \(\Phi\), a quadratic map with \(\Phi(S)=A^m\) and coordinate polars in the effective pencil. The full effective pencil has zero common radical.

On an affine \(N\)-space, a binary quadratic of polar rank \(2s\) has sign sum zero or \(\pm2^{N-s}\). Squaring its sign mean and writing the second argument as a translate of the first reduces the sum to its polar radical, where the normalized quadratic is linear. This proves the sign-sum formula by cancellation of linear characters. Expansion of the indicators of \(d\) quadratic conditions shows that their joint fiber size is divisible by \(2^{N-d-s}\) when all binary combinations have rank at most \(2s\) and the exponent is nonnegative. With a negative exponent the same power of two remains a lower bound for any nonempty fiber. A visible fiber needs just one condition per block on a feasible domain: on the four affinely independent points in one block, the indicator of one point is an affine function. Thus on a feasible affine set whose direction has generic pencil rank at most \(2s\), the visible image has size at most \(2^{m+s}\).

Write the full generic rank as \(2r\), and assume \(r<m\). The two original compatibility conditions and the \(m\) visible conditions bound each effective fiber below by \(2^{n-2-m-r}\), where \(n\) is the effective dimension. The density of \(S\) is \(1/2\), by counting separately \(a=0\) and \(a=1\). Summing over exactly \(4^m\) nonempty fibers gives \(r=m-1\). Also \(n\ge 2m+1\) by \(|S|\ge 4^m\). Consequently every visible fiber has exactly
\[
 E=2^{n-2m-1}
\]
effective points.

The restriction of the full generic pencil to \(\ker a\) has rank at most \(2r\). It contains the form \(u\wedge v\) from the second compatibility equation. Pivot on this form and perturb by an independent generic matrix on \(\ker a\). The Schur complement has first-order term equal to the restriction to the radical \(K\) of \(u\wedge v\), so the generic rank on \(K\) is at most \(2r-2\).

The branch \(a=0\) consists of the three feasible affine slices with \((u,v)\) equal to \(00,10,01\). Each is a coset of \(K\), has \(2^{n-3}\) points, and must meet at least \(2^{n-3}/E=4^{m-1}\) visible fibers. Its image has at most \(2^{m+r-1}=4^{m-1}\) points by the rank bound on \(K\). Thus each meets precisely \(4^{m-1}\) fibers, and each of these entire fibers lies in that slice. The three images are disjoint. The rank on \(K\) must therefore be exactly \(2r-2\). The union of any two of those three slices is also feasible and affine. Its visible image has \(2\cdot4^{m-1}\) points, which forces its restricted generic rank to be \(2r\).

## The common radical bound

Work over the rational function field in the coefficients of the full generic matrix \(B\). Put \(D=\operatorname{rad}(B|_K)\). Split off a nonsingular block of \(B|_K\), leaving a Schur complement on the three selectors \(a,u,v\) and \(D\). The cross rows into \(D^*\) are the evaluations on \(D\) of the original cross rows, since \(D\) pairs trivially with all of \(K\). Write them as \(c,d,e\) in selector order. The residual alternating matrix has rank at most two. Therefore its cross block has rank at most one, because a rank-two cross submatrix into the zero block on \(D\) would supply a nonsingular alternating principal block of size four.

The residual after restriction to a union of two of the three \(a=0\) slices has just one selector direction outside \(K\) and a zero block on \(D\). The union directions are \(u\), \(v\), and \(u+v\), referring to the corresponding coordinate vectors in the chosen complement of \(K\) in \(\ker a\). Full rank on each union means that \(d,e,d+e\) are all nonzero. These three facts imply \(d=\rho e\) for a rational function \(\rho\) different from both binary scalars.

The restrictions \(d|_H,e|_H\) are rows of linear forms in the generic coefficients of \(B\); in particular, their binary coefficient matrices span a space of matrices of rank at most one. In a binary linear space of matrices of rank at most one, either all nonzero matrices have their column spaces in a common line or all have their row spaces in a common line. To prove this, express each nonzero matrix as an outer product. Two matrices with independent columns must have the same row line, since otherwise their sum has rank two. Every third nonzero matrix has a column independent of at least one of that pair, so has the same row line.

Apply this to the two-row matrices with entries in \(H^*\). A fixed column line in the two-dimensional selector space gives a fixed binary relation between \(d|_H\) and \(e|_H\). Since \(\rho\) differs from both binary scalars, that relation requires both to vanish. In that case \(c|_H\) also vanishes by proportionality over the rational function field. Otherwise the common row line in \(H^*\) contains \(d|_H,e|_H\), and then \(c|_H\) also belongs to its scalar extension by proportionality. In either case, if \(\dim H\ge 2\), a nonzero binary vector in \(H\) annihilates all three cross rows as polynomials in the coefficients of \(B\). It pairs trivially with all of \(K\) by definition of \(H\). It is then in the common radical of the full effective pencil, a contradiction. Hence \(\dim H\le 1\) under rank deficiency.

If the restricted generic radical on \(K\) is the scalar extension of its common radical, then
\[
 \dim H=\dim K-(2r-2)
       =(n-3)-(2m-4)
       \ge 2.
\]
This proves that case of the rank bound.

## Binary coordinates in the generic rowspace

Add \(t(ab)+s(uv+aw)\) to \(B\) in the polar pencil, with independent scalar parameters \(t,s\). The chosen nonsingular block on \(K\) is unchanged. The Schur complement has cross rows
\[
 c+t\,b|_D+s\,w|_D,\quad d,\quad e.
\]
It follows from the rank-two bound that \(b|_D,w|_D\) both lie on the line spanned by \(e\). Write the three cross rows as \(\theta_a e,\theta_u e,\theta_v e\); then \(\theta_a=\theta_0+t\beta+s\gamma\), with \(\beta e=b|_D\) and \(\gamma e=w|_D\). The selector block \(P\) on \(a,u,v\) is alternating. Its \(uv\) entry increases by \(s\), while its \(av,au\) entries are affine linear in \(s,t\), since only the \(a\)-row into the nonsingular \(K\) block changes. For any vector of \(D\) on which \(e\) evaluates to one, the rank-two bound makes the Pfaffian of the principal block on that vector and the three selectors zero. Explicitly,
\[
 \theta_a P_{uv}+\theta_u P_{av}+\theta_v P_{au}=0.
\]
The \(ts\) and \(s^2\) coefficients give \(\beta=\gamma=0\). Thus \(b|_D=w|_D=0\), which means \(b,w\) belong to the generic rowspace of \(B|_K\).

Restricting an alternating form to the kernel of a nonzero covector in its rowspace lowers its rank by two: the hyperplane contains the radical and induces a hyperplane in the symplectic quotient whose restriction has one-dimensional radical. Consequently, inside any of the three saturated \(K\)-slices, a further cut by \(b\) or \(w\) has dimension one lower and restricted generic rank two lower. The divisibility unit of its visible fibers stays equal to \(E\). Since every visible fiber in that slice has exactly \(E\) points, neither cut can partition a fiber into two nonempty parts. This proves constancy of both coordinates on these fibers.

Finally, for \(m\le 2\), \(r=m-1\) is impossible because \(uv+aw\) has polar rank four. For \(m=3\), \(B|_K\) has rank two. Its rowspace then equals the scalar extension of the span of the two independent binary covectors \(b,w\). Its radical is the scalar extension of its common radical, and the preceding bound applies.


## A second restriction for four gates

Put \(L=K\cap\ker b\cap\ker w\). If the ordinary generic rank on \(L\) is \(2m-6\) and its common radical has dimension at least two, then the full rank is at least \(2m\). Indeed, under rank deficiency the rank on \(K\) is \(2m-4\) and its generic radical lies in \(L\), since \(b,w\) belong to its rowspace. The generic radical on \(L\) contains that on \(K\) and has the same dimension, because both the ambient dimension and the rank drop by two. The two radicals therefore agree over the rational function field. Each binary vector in the common radical on \(L\) then lies in the common radical on \(K\), by independence of the generic coefficients. The preceding theorem applies.

For \(m=4\), the sufficient condition applies if the restriction on \(L\) has generic rank two and acts on a fixed quotient of dimension at most three when \(n\ge 10\), or at most two when \(n=9\). Indeed, \(\dim L=n-5\), and subtracting the indicated quotient dimension leaves a common radical of dimension at least two.


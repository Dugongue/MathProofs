# Certifying unavoidable singularities of measured real two-by-two matrix fields

Let \(K\) be a finite simplicial complex, \(f\) a real rational piecewise-linear matrix field, and \(e>0\) rational. The distance between fields is the supremum of their Euclidean operator-norm distances. Perturbations are arbitrary continuous real matrix fields on the same domain. Work separately on each connected component \(X\).

## The decision theorem

Write the action of each matrix on the complex plane as \(z\mapsto a z+b\bar z\). For entries \(h_{ij}\), the coefficients are
\[
a=(h_{11}+h_{22}+i(h_{21}-h_{12}))/2,\qquad
b=(h_{11}-h_{22}+i(h_{21}+h_{12}))/2.
\]
Put \(s=|a|+|b|\) and \(A=\{x:s(x)\ge e\}\). An everywhere positive-determinant field at distance at most \(e\) exists if and only if both conditions hold:

1. \(|b|-|a|<e\) everywhere on \(X\).
2. The winding class of \(a/|a|\) on \(A\) belongs to the image of \(H^1(X;\mathbb Z)\to H^1(A;\mathbb Z)\).

The first condition implies that \(a\ne0\) on \(A\). Interchanging \(a,b\) gives the negative-determinant test. Every allowed perturbation is singular somewhere exactly when at least one component fails **both** tests. There is no restriction on parameter dimension, spectral gap, or multiplicity of the measured singular values.

## Proof and repair

The determinant is \(|a|^2-|b|^2\), and the operator norm is \(|a|+|b|\). For the norm, the triangle inequality gives the upper bound and a choice of input phase aligns the two summands. Consequently the distance to a field \((u,v)\) is the supremum of \(|u-a|+|v-b|\).

Suppose \(|u|>|v|\) everywhere and the distance is at most \(e\). Define \(q=u/|u|\) and \(t=|u|+|b-v|\). Then \(t>|b|\) and \(|tq-a|\le e\). Thus \(|b|<|a|+e\). On \(A\), the directions \(q\) and \(a/|a|\) cannot be opposite, since this would give distance \(t+|a|>|b|+|a|\ge e\). Normalizing their straight-line interpolation gives a homotopy on \(A\). This proves the class condition.

Conversely, \(S^1\) is a \(K(\mathbb Z,1)\). The class condition gives a circle map on \(X\) restricting to the prescribed phase up to homotopy. The compact semialgebraic pair \((X,A)\) admits a compatible triangulation, hence has the homotopy extension property. Choose \(q:X\to S^1\) agreeing *exactly* with the prescribed phase on \(A\). Put
\[
t_0=\max\{|b|,\operatorname{Re}(\bar q a)\}.
\]
This is the radial coordinate of the nearest point to \(a\) on the ray \(q[|b|,\infty)\). On \(A\), \(|t_0q-a|=\max(0,|b|-|a|)<e\). Away from \(A\), the candidate \(|b|q\) bounds the minimum by \(|b|+|a|<e\). Compactness gives a uniform positive slack. Choose any constant \(\delta>0\) smaller than that slack. The field \(((t_0+\delta)q,b)\) is everywhere positive with error strictly below \(e\). Interchanging the coefficients proves the second orientation. An invertible field has constant orientation on a connected component. This proves the decision theorem including equality at the tolerance.

## Finite certificates

The strict pointwise condition is decidable by real quantifier elimination on the finitely many simplices. Its failure has a real algebraic sample point. Triangulate the superlevel pair compatibly and subdivide \(A\) until the image of each simplex under the nonvanishing coefficient lies inside an open half-plane through the origin. Compactness and effective semialgebraic tests make the subdivision terminate. Local arguments then define an integral winding cocycle \(w\), for example by counting signed crossings of a generic ray on an edge with consecutive endpoints joined in that half-plane. The straight chord and the actual coefficient have homotopic normalized paths there. An integral 1-cocycle \(z\) on \(X\) extending the class is exactly a solution of
\[
d z=0,\qquad z|_A-w=d h
\]
for a 0-cochain \(h\) on \(A\). Smith normal form gives checkable integer equations, a solution, or a divisibility obstruction with the basis transformations. This is a terminating decision algorithm with an exact arithmetic certificate. No efficiency bound is asserted for the semialgebraic triangulation.

## A sharp measured example with two winding numbers

Triangulate a disk as a cone on a polygon. Let \(p\) traverse the boundary of the square \([-1,1]^2\subset\mathbb C\) counterclockwise, based at \(1\), with the corners as vertices. On the boundary of the parameter disk prescribe the following three successive circuits of coefficient pairs, extended linearly on each edge:

\[
(p,p),\qquad(p,p),\qquad(p,\bar p).
\]

Send the cone vertex to \((0,0)\) and extend linearly on each triangle. Every entry is rational at the vertices. Every measured matrix has rank at most one since \(|a|=|b|\). At every individual parameter both orientations of invertible matrix are arbitrarily close. The image direction rotates on the first two circuits and the kernel direction rotates on the last one.

At \(e=2\), the entire boundary is protected because \(s=2|p|\ge2\). The winding numbers of \(a,b\) on that boundary are \(3,1\), respectively. Neither extends across the disk, so every continuous field within distance **2 inclusive** loses rank somewhere. For \(e>2\), each component of \(A\) retracts radially to a proper closed arc or a point on the boundary, or \(A\) is empty. Indeed \(s(r,\theta)=2r|p(\theta)|\), and each circuit contains a side midpoint with \(|p|=1\). Hence \(H^1(A)=0\) and both orientations admit repairs. The infimum of the distance to invertible fields is exactly 2. This is a certificate at the threshold even though pointwise distance to invertibility is zero everywhere.

A calibration engineer with two input and two output channels can apply the same test to measured sensitivity matrices over a parameter mesh. A positive finding certifies that some parameter has linearly dependent responses in every continuous system consistent with the error budget. It neither locates that parameter nor assumes that perturbations preserve rank, symmetry, or the measured singular vectors.

The closest robust-root extension method for a single vector field is due to [Franek and Krčál](https://arxiv.org/html/1402.0858v1). Passing to two complex coefficients, keeping the full operator-norm budget and testing both orientations gives the matrix criterion above. This is a written proof. A priority claim would require further literature review.

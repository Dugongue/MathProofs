# A length independent interval below exponent three

For all finite lengths the reversed Hanner inequality holds without
magnitude restrictions for \(p\ge3-4^{-248}\). It suffices to consider
\(3-4^{-248}\le p\le3\), by the convex mixed difference argument
for \(p\ge3\). A uniform gap for the signed Hessian at \(p=3\)
will control the perturbation of \(p\).
[Hanner inequality and notation](README.md)

## The quadratic form in normalized coordinates

Write \(q=p-2\). Normalize \(\sum_i a_i^2=1\), let
\(b_i=a_i z_i\), and suppose \(b\perp a\) and \(\|b\|_2=1\).
With \(R_i\) the signed sum omitting term \(i\), and \(U\) independent
uniform on \([-1,1]\), the form in (2) of the main note becomes
$$
\mathcal Q_q(b)
=\sum_i b_i^2(q+1)\mathbb E|R_i+a_i U|^q
-\mathbb E[B^2|S|^q], \qquad B=\sum_i\varepsilon_i b_i .
\tag{1}
$$
Indeed \(a_i^{-1}\mathbb E[\varepsilon_i S|S|^q]\) is the averaged
derivative of \(s|s|^q\) on the \(i\)-th coordinate interval.
For \(q>0\), (1) extends continuously to zero amplitudes,
with zero cross entries involving an inactive index and diagonal
\(q\mathbb E|S|^q\) at that index. The symmetric matrix annihilates
\(a\), by invariance of (2) under shifting \(z\) by a constant and
then continuity. It is therefore enough to bound (1) on the
unit sphere perpendicular to \(a\).

## Diffuse amplitudes at exponent three

Let \(A=\max_i a_i\). For a smoothing parameter \(\eta>0\) let
\(Z\) have the symmetric triangular density
\((1-|u|/\eta)_+/\eta\) and set \(h(s)=\mathbb E|s+Z|\).
Jensen and the triangle inequality give
\(0\le h(s)-|s|\le\mathbb E|Z|=\eta/3\).
The second derivative \(h''(s)\) is twice the triangular density
and is nonnegative and \(2/\eta^2\)-Lipschitz.

For distinct \(i,j\), the mixed difference identity gives
$$
\mathbb E[\varepsilon_i\varepsilon_j h(S)]
 =a_i a_j\mathbb E h''(R_{ij}+a_i U_i+a_j U_j)
$$
with \(R_{ij}\) the other signed sum and \(U_i,U_j\) independent
uniform on \([-1,1]\). For comparison with \(S\), couple each
\(U_i\) as \(\varepsilon_i V_i\) for independent uniform \(V_i\)
on \([0,1]\). The expected displacement is at most
\((a_i+a_j)/2\le A\). Thus each edge differs from
\(a_i a_j\mathbb E h''(S)\) by at most
\(a_i a_j(2A/\eta^2)\).
In \(\mathbb E B^2 h(S)\), the common second derivative contributes
$$
\mathbb E h''(S)\big[(a\cdot b)^2-\sum_i a_i^2 b_i^2\big]\le0
$$
to the off-diagonal sum. The total error there is at most
\(2A/\eta^2\), by \(\sum_i a_i|b_i|\le1\). Consequently
$$
\mathbb E B^2|S|\le\mathbb E|S|+\eta/3+2A/\eta^2 .
$$
The same coupling gives
\(\mathbb E|R_i+a_i U|\ge\mathbb E|S|-a_i/2\).
Using these two bounds in (1) at \(q=1\) shows
$$
\mathcal Q_1(b)\ge\mathbb E|S|-\eta/3-A(1+2/\eta^2).
\tag{2}
$$
By the sharp \(L^1\) Khintchine inequality, \(\mathbb E|S|\ge1/\sqrt2\).
Use \(\eta=9/8\) and \(A\le16/125\) in (2).
The right-hand side is larger than \(1/1000\), since
\(707/1000<1/\sqrt2\) and
\(707/1000-3/8-(16/125)(209/81)>1/1000\).
[Szarek, On the best constants in the Khinchin inequality](https://www.impan.pl/en/publishing-house/journals-and-series/studia-mathematica/all/58/2/101277/on-the-best-constants-in-the-khinchin-inequality)

## A star gap for concentrated amplitudes

Assume \(A\ge16/125\), choose \(i\) with \(a_i=A\), and fix
another active \(j\) with amplitude \(d=a_j\). Given the remaining
sum \(R\), the unweighted edge for \(g(s)=s\) is
$$
\frac{\max(|R|,A+d)-\max(|R|,A-d)}2.
$$
It is nonnegative, and at least \(d/2\) when \(|R|\le A\).

To bound this event, partition the residual coefficients into
independent blocks. Make every coefficient larger than \(A/2\)
a singleton. Accumulate the other coefficients in blocks of
squared mass at most \(A^2/2\), closing a block before the next
coefficient would exceed that budget. Each closed block other
than the final one has squared mass greater than \(A^2/4\),
as do the large singletons. The total squared mass is at most
1, so there are at most \(4/A^2+1<246\) blocks.

From a singleton of amplitude at most \(A\), one can choose the
sign opposing the current partial sum with probability at least
\(1/2\). For a small-coefficient block, Chebyshev's inequality
gives probability at least \(1/2\) of falling in \([-A,A]\).
Symmetry gives probability at least \(1/4\) of falling in the
half interval opposing the partial sum. From a partial sum
in \([-A,A]\), either event keeps the new sum in that interval.
Iterating from zero shows \(\mathbb P(|R|\le A)\ge4^{-245}\),
uniformly in the choice of \(j\).

The star contribution in (1) is thus at least
\((A/2)4^{-245}\sum_{j\ne i}(b_j-(a_j/A)b_i)^2\) on active indices.
Inactive diagonals satisfy \(\mathbb E|S|\ge A\), by conditioning
on the largest sign, so the same lower bound applies with all
indices included. Since \(b\perp a\),
\(\|b-(b_i/A)a\|_2^2\ge1\). Therefore
\(\mathcal Q_1(b)\ge(8/125)4^{-245}\ge4^{-247}\).
Together with (2), this is a gap of at least \(4^{-247}\) for every
amplitude vector, independent of the length.

## Perturbing the exponent

Put \(q=1-\Delta\in[1/2,1]\). For every \(s\ge0\),
$$
(q+1)s^q-2s\ge-2\Delta s^2,\qquad s^q-s\le\Delta.
\tag{3}
$$
On \(0<s\le1\), use
\(s^{-\Delta}\ge1-\Delta\log s\) and \(-\log s\ge1-s\).
This gives the stronger first bound \(-\Delta s^2\).
The second follows by integrating the derivative in the exponent
and using \(s^q|\log s|\le1/(e q)\le1\).
For \(s\ge1\), use \(1-s^{-\Delta}\le\Delta\log s\) and
\(1+2\log s\le2s\) for the first bound. The other difference is
nonpositive there. Continuity covers \(s=0\).

Now \(\mathbb E(R_i+a_iU)^2=1-(2/3)a_i^2\le1\) and
\(\mathbb E B^2=1\). Applying (3) in (1) gives
\(\mathcal Q_q(b)\ge\mathcal Q_1(b)-3\Delta\).
For \(\Delta\le4^{-248}\) this is positive. Since the only
discarded direction is the kernel \(a\), the Hessian has the
required sign everywhere. The Jensen transfer in the main note
proves (1) for real functions.

For a finite-dimensional Hilbert space, apply the real comparison
on the product with a standard Gaussian probability space to the
Gaussian pairings with the input vectors. Each pairing has
\(p\)-th absolute moment equal to a common constant times the
\(p\)-th power of the vector norm. These factors cancel.
Finite-dimensional projections in the common separable essential
range of strongly measurable functions extend the comparison to
any Hilbert space by \(L^p\) convergence. Complex Hilbert spaces
use their underlying real Hilbert structure.

The companion Lean file checks the small integer inequalities obtained
by clearing positive denominators in the rational margins. The analytic
argument above establishes the quantitative interval.
[Lean checks](BandConstants.lean)

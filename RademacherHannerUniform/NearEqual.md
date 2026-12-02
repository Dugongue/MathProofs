# An explicit comparison cone at every finite length

Let \(n\ge2\), and put \(c=2^{-n}\binom{n}{\lfloor n/2\rfloor}\).
The Hanner comparison holds for real inputs at every finite
\(p\ge1\) if their pointwise magnitudes obey
$$
\max_i |f_i|\le\left(1+\frac{c}{20\sqrt n}\right)\min_i |f_i|.
$$
A larger sufficient cone is given by the bound
\(\|a/\min_i a_i-\boldsymbol1\|_2\le c/20\) on nonzero amplitude
vectors with all amplitudes positive. Both statements use the same
constant for both exponent ranges.
[Comparison and notation](README.md)

Normalize \(\min_i a_i=1\), and set \(e=\|a-\boldsymbol1\|_2\le c/20\)
and \(Z=\sum_i\varepsilon_i\). The central binomial bound in the
comparable-sum proof gives \(\|a-\boldsymbol1\|_1\le1/20\).
In (2) of that proof, use \(b_i=a_i z_i\) and shift \(z\)
by a constant so that \(\sum_i b_i=0\). Normalize \(\|b\|_2=1\).
This choice of mean zero applies to both the actual and the
equal-amplitude comparisons.
[Shifted reciprocal form and binomial estimate](ComparableSums.md#shifted-reciprocals)

## Equal-amplitude gaps

At \(\boldsymbol1\), each unweighted edge is
\(\mathbb E[(Z^2-n)g_t(|Z|)]/[n(n-1)]\), by exchangeability.
Its contribution to the form totals \(n\) times that edge.
Write the kernel as a constant plus nonnegative increments of
upper-level indicators on the finite support of \(|Z|\). Each
increment contributes a nonnegative term since the indicator
and \(Z^2\) are both increasing functions of \(|Z|\).
Keeping the first increment gives the lower bounds
$$
\mathcal Q_t(\boldsymbol1;b)\ge
\begin{cases}
2c/[t(t+2)], &n\ {\rm even},\\
4c/[(t+1)(t+3)], &n\ {\rm odd}.
\end{cases}
$$
Indeed the mass at the lowest atom is \(c\) at 0 in the even case
and \(2c\) at 1 in the odd case. The corresponding signed upper
increment of \(Z^2-n\) follows by subtracting the contribution of
the lowest atom from the zero mean.

## Stability for nonzero shifts

For the rank term \(\mathbb E B^2/(|S|+t)\), comparison with the
equal-amplitude term costs at most \(\sqrt{3}e/t^2\), by the
Lipschitz bound \(1/t^2\), Cauchy–Schwarz and
\(\mathbb E B^4\le3\).
The diagonal uses
\(s\mapsto t/(|s|+t)^2\) at \(R_i+a_iU\).
Its Lipschitz constant is \(2/t^2\). Under the same signs and
uniform \(U\), changing the amplitudes to 1 displaces this
argument by at most \(e\) in \(L^2\), so the diagonal cost is at
most \(2e/t^2\). The total cost is at most \(c/(5t^2)\).
For even \(n\) and \(t\ge1/3\), the equal-amplitude margin is at
least \(2c/(7t^2)\). For odd \(n\) and \(t\ge1\), it is at least
\(c/(2t^2)\). This proves positivity for those shifts.

For odd \(n\) and \(0<t\le1\), both \(|Z|\) and \(|S|\) are at
least \(1/2\) and \(Z,S\) have the same sign in each sign pattern.
The rank difference is at most \(4\sqrt3 e\). In the diagonal
use \(h_t(s)=s/(|s|+t)\), so the \(i\)-th expectation before
multiplication by \(b_i^2\) is
\(a_i^{-1}\mathbb E[\varepsilon_i h_t(S)]\).
On \(|s|\ge1/2\), \(h_t'\le1/2\). The argument change costs at
most \(e/2\), and the coefficient change to \(1/a_i\) costs
at most \(e\) since \(|h_t|\le1\) and \(a_i\ge1\).
The total difference is at most
\((4\sqrt3+3/2)e<c/2\), the equal-amplitude margin in this range.

## Small shifts at even length

For even \(n\) and \(0<t\le1/3\), the balanced event \(Z=0\) has
probability \(c\) and conditional correlation
\(\mathbb E[\varepsilon_i\varepsilon_j\mid Z=0]=-1/(n-1)\)
for \(i\ne j\). Thus
\(\mathbb E[B^2\mathbf1_{\{Z=0\}}]=cn/(n-1)\).
On this event \(|S|\le1/20\), so the rank term is at least
\(c/(t+1/20)>2c\).

Conditioning the \(i\)-th sign shows that
\(\mathbb E[\varepsilon_i h_t(S)]\) is one half the mean increment
of \(h_t\) on \([R_i-a_i,R_i+a_i]\).
If \(R_i^0\) is the residual at equal amplitudes, this interval
is contained in
\([R_i^0-1-1/20,R_i^0+1+1/20]\).
The centers \(R_i^0\) are odd integers spaced by 2, and their
enlarged intervals overlap with multiplicity at most 2.
Each center has mass at most \(c\), because \(n\) is even and
\(c_{n-1}=c_n\). Since \(h_t'\ge0\) and its integral over
\(\mathbb R\) is 2, the mean increment bound gives
\(\mathbb E[\varepsilon_i h_t(S)]\le2c\).
As \(a_i\ge1\), the diagonal term totals at most \(2c\).
The rank term therefore gives positivity for these remaining
shifts.

## Convexity of the amplitude condition in power coordinates

The ratio bound gives \(e\le c/20\) immediately, and is linear
in the powers \(x_i=a_i^p\). To use the larger spread condition,
consider \(1<p<3\), since the comparison is already known at
the other exponents. With \(r=1/p\), the function
\(\Phi(u)=((u^r-1)_+)^2\) is convex for \(u^r\le5/4\).
On \(u^r>1\), the sign of its second derivative is the sign of
\((2r-1)u^r+1-r\), which is positive in the indicated interval
for \(r>1/3\). Extend \(\Phi\) past that interval by its tangent
line. The extension \(\widetilde\Phi\) is convex and increasing
on \(u\ge1\).

The spread bound is equivalent, on positive coordinates, to
\(\sum_i\widetilde\Phi(x_i/x_k)\le(c/20)^2\) for every \(k\).
It is enough to check a minimizing coordinate \(k\) since the
function is nondecreasing. The constraint itself keeps each
ratio within \(u^r\le5/4\), since \((c/20)^2<1/16\).
Multiplying by \(x_k\) expresses each inequality as a convex
perspective sublevel condition, so their intersection is a convex
cone. Its only point with a zero coordinate is the zero vector,
by comparability. Jensen on its closure and the shifted positivity
proved above yield the stated comparison.

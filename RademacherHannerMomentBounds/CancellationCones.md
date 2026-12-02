# Cones near coefficient vectors with signed cancellations

Let \(A\) be a positive amplitude vector, scaled so
\(\sum_i A_i=1/2\). Call a sign row cancelling if
\(\sum_i A_i\varepsilon_i=0\), and let \(Z\) be the set of
such rows. Each cancelling row gives the vector
\((A_i\varepsilon_i)_i\) in \(\boldsymbol1^\perp\).

If these vectors span \(\boldsymbol1^\perp\), then a single
neighborhood of coefficient ratios satisfies the Hanner
comparison for every \(1<p<2\). The same neighborhood works for
\(2<p\le2+\lambda/16\), where
$$
\lambda=\min_{\substack{z\perp\boldsymbol1\\\|z\|_2=1}}
     \mathbb E[(\textstyle\sum_i\varepsilon_i A_i z_i)^2
                       \mathbf1_{\{\varepsilon\in Z\}}]>0.
\tag{1}
$$
This condition is finite and can be tested by the rank of the
matrix of cancelling rows. The length-one comparison is an equality.
[Comparison and notation](README.md)

## A common open power-coordinate cone

Choose
$$
0<\rho\le
\min\left(\frac12,\frac{\sqrt\lambda}{2},
            \frac12\min_i A_i,e^{-16/\lambda}\right).
\tag{2}
$$
For amplitudes \(a\) with \(\|a-A\|_1\le\rho\),
all signed magnitudes are at most 1, and those on \(Z\)
are at most \(\rho\). Normalize the test direction so
\(z\perp\boldsymbol1\) and \(\|z\|_2=1\).
Then the \(L^2\) norm of \(B=\sum_i a_i\varepsilon_i z_i\)
restricted to \(Z\) is at least \(\sqrt\lambda-\rho\ge\sqrt\lambda/2\).

For \(0<s\le1\), the kernel giving the desired positive form can
be written \(g(s)=-h(s)\), up to a constant and a positive factor.
Below exponent 2 use
\(h(s)=(s^{-r}-1)/r\) with \(r=2-p\in(0,1)\).
Above exponent 2 use \(h(s)=(1-s^q)/q\) with \(q=p-2>0\).
In the first case \(h(s)\ge\log(1/s)\), by \(e^u\ge1+u\),
and \(s h(s)\le1\), by the concave upper tangent
\(s^{1-r}\le r+(1-r)s\).
In the second case \(h(s)=\int_0^{\log(1/s)}e^{-q u}du\),
so \(s h(s)\le s\log(1/s)\le1\).
When \(s\le\rho\) and \(q\le\lambda/16\),
restrict that integral to \(0\le u\le16/\lambda\)
to obtain \(h(s)\ge(16/\lambda)(1-e^{-1})\ge8/\lambda\).
The first case gives at least the same lower bound when \(s\le\rho\).

Thus the positive \(B^2\) term from \(Z\) in
\(Q_a(-h;z)=\mathbb E[h(|S|)(B^2-SC)]\)
is at least \((\lambda/4)(8/\lambda)=2\).
The entire negative term has absolute value at most
\(\max_i a_i\le1\), since \(s h(s)\le1\) and
\(|C|\le\max_i a_i\) for the normalized direction.
This proves the Hessian sign at regular points. On a segment,
atoms with identically zero signed sum also have \(B=0\)
and can be omitted, so the same estimate applies on its
regular pieces.

For a concrete function condition fix coordinate 1 and require
$$
\frac{A_i-\rho/n}{A_1}|f_1|
 \ \le\ |f_i|\ \le\
\frac{A_i+\rho/n}{A_1}|f_1|\qquad(i>1)
$$
almost everywhere. Scale each nonzero amplitude vector by
its first coordinate to put it in the ball (2).
The sign of the Hessian is unchanged by simultaneous scaling.
The inequalities are linear in the power coordinates, where
they define a convex cone. Jensen therefore proves the
comparison for the stated exponents.

## An unbounded-ratio family

For each integer \(m\ge1\), take four copies of each of
\(1,2,\ldots,2^{m-1}\), using the powers of 2 only, and
rescale their total to \(1/2\). Within each four-element group,
the rows with two positive and two negative signs give
cancelling rows. Differences of those rows span the
individual within-group zero-sum spaces.

For each pair of successive groups of amplitudes \(2^{j-1},2^j\),
choose signed counts \(-4\) and \(+2\) there, and balanced
signs in all other groups. This is again a cancelling row,
since \(-4\cdot2^{j-1}+2\cdot2^j=0\).
The resulting group totals span the zero-sum space of group
totals. Together these rows span \(\boldsymbol1^\perp\), as
required in (1). This gives cones at lengths \(4m\) with
reference ratio \(2^{m-1}\).

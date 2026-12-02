# Unrestricted exponent bounds for finite Rademacher sums

For every fixed \(n\ge2\), the reversed Hanner inequality (1) holds
for all real, complex, or Hilbert-valued \(L^p\) inputs when
$$
p\ \ge\ 3-\frac{1}{n\,2^n}.
$$
For five signs the bound improves to \(p\ge23/8\). The proof below
concerns \(p\le3\). For \(p\ge3\), the general mixed convex difference
argument is given in the main note.
[Hanner comparison and notation](README.md#the-signed-laplacian)

## A gap at exponent three

Normalize \(\sum_i a_i=1\), write \(q=p-2\), and use the coordinates
\(b_i=a_i z_i\). Put \(B=\sum_i\varepsilon_i b_i\) and let \(R_i\) be the
sum with the \(i\)-th amplitude omitted. Let \(U\) be uniform on
\([-1,1]\) and independent of the signs. The quadratic form associated
with \(Q_a(s\mapsto s^q;z)\) in the \(b\) variables is
$$
\mathcal Q_q(b)
=\sum_i b_i^2(q+1)\mathbb E|R_i+a_i U|^q
 -\mathbb E[B^2 |S|^q].
\tag{1}
$$
For \(a_i>0\), the conditional divided difference of \(s|s|^q\) gives
\(a_i^{-1}\mathbb E[\varepsilon_i S|S|^q]
=(q+1)\mathbb E|R_i+a_iU|^q\), which proves (1) by (2) of the main note.
Formula (1) extends continuously to the boundary in \(a\) for \(q>0\).
For all such \(a\) its symmetric matrix annihilates \(a\), by invariance
under adding a constant to \(z\) in the positive interior and then
continuity. At an inactive index \(a_j=0\), its cross entries vanish
by sign independence and its diagonal is \(q\mathbb E|S|^q\).

Let \(a_i=A=\max_k a_k\). For another active amplitude \(a_j=d\), the
conditional edge for \(g(s)=s\), given the remaining signed sum \(R\),
is
$$
\frac{\max(|R|,A+d)-\max(|R|,A-d)}{2}\ge0.
\tag{2}
$$
There is an assignment of the remaining signs with \(|R|\le A\).
Indeed each sign can be chosen to oppose the current partial sum.
That assignment has probability at least \(2^{-(n-2)}\), and on its
event (2) is at least \(d/2\). Consequently the weighted star edge
contributes at least
\(A\,2^{-(n-1)}(b_j-a_j b_i/A)^2\).
For an inactive \(j\), the diagonal term at \(q=1\) is
\(\mathbb E|S|b_j^2\ge A b_j^2\), since averaging the sign of
the largest amplitude gives \(\max(|R_i|,A)\).
Adding these bounds gives
$$
\mathcal Q_1(b)\ge \frac{2^{-(n-1)}}{n}
   \|b-(b_i/A)a\|_2^2 .
\tag{3}
$$
Here \(A\ge1/n\), and the squared norm is at least \(\|b\|_2^2\)
when \(b\perp a\).

## Perturbing the exponent

Let \(\Delta=1-q\) with \(1/2\le q\le1\). For \(0\le s\le1\),
$$
0\le s^q-s\le\frac{\Delta}{e q}\le\Delta .
$$
This follows by integrating the derivative in the exponent and using
\(\sup_{0<s\le1}s^q|\log s|=1/(e q)\). Also
\((q+1)s^q-2s\ge-\Delta s\). By convexity of the absolute value,
\(\mathbb E|R_i+a_i U|\le \mathbb E|S|\le1\). Every argument of a power
in (1) lies in \([0,1]\), and \(\mathbb E B^2=\|b\|_2^2\). These facts
give
$$
\mathcal Q_q(b)\ge \mathcal Q_1(b)-2\Delta\|b\|_2^2 .
$$
Thus (3) proves positive semidefiniteness on \(a^\perp\) when
\(\Delta\le1/(n2^n)\). The common kernel direction \(a\) gives it on
all directions.

## Sharper bound for five signs

For five signs, the residual after removing \(i,j\) has three
amplitudes \(x\ge y\ge z\). Its four absolute values, with multiplicity,
are \(x+y+z\), \(r_1=x+y-z\), \(r_2=x-y+z\), and
\(r_3=|x-y-z|\). We have \(r_2,r_3\le A\) and
\(r_1+r_2+r_3\le 3A\). The latter follows from
\(3x-y-z\le3A\) if \(x\ge y+z\), and
\(x+y+z\le3A\) otherwise.

Twice the expression (2) is \(\min(2d,\max(0,A+d-|R|))\).
On \(r_2,r_3\) this exceeds or equals \(d\).
If \(r_1>A\), its loss below \(d\) is \(\min(d,r_1-A)\), which
is at most
\(\min(d,A-r_2)+\min(d,A-r_3)\) by the bound on their sum.
These two added terms are exactly the gains above \(d\) on
\(r_2,r_3\). If \(r_1\le A\) it gives at least \(d\) on its own.
Thus the three mixed residual values contribute at least \(3d\)
to the sum of twice the conditional edges, and every fourth
contribution is nonnegative. Averaging gives an unweighted edge
at least \(3d/8\). The star proof now gives the gap
\(3A/8\) on unit \(b\perp a\).

To bound the perturbation more closely, for \(s\in[0,1]\) use
\(s^{-\Delta}\ge1+\Delta(-\log s)\) and \(-\log s\ge1-s\),
with the endpoint \(s=0\) taken by continuity. This yields
$$
(q+1)s^q-2s
\ \ge\ \Delta(qs-(q+1)s^2)
\ \ge\ -\Delta s^2.
$$
Independence and \(\mathbb E U^2=1/3\) give
$$
\mathbb E(R_i+a_iU)^2=\sum_k a_k^2-\tfrac23 a_i^2
\le A-\tfrac23 m^2,\qquad m=\max(0,1-4A).
$$
For \(q\ge7/8\), the other loss in (1) is at most
\((192/455)\Delta\|b\|_2^2\), since \(e\ge65/24\).
On \(1/5\le A\le1/4\) the function
\(2A+(2/3)(1-4A)^2\) is increasing, with minimum \(32/75\).
For \(A\ge1/4\), \(2A+(2/3)m^2\ge1/2\).
Both bounds exceed \(192/455\), so the total loss is at most
\(3A\Delta\|b\|_2^2\). For \(\Delta\le1/8\) this is at most the
gap \(3A/8\) obtained above. Hence \(\mathcal Q_q\ge0\) for
all \(q\in[7/8,1]\).

The Hessian and Jensen argument in the main note proves the real
function comparison from these quadratic forms. For Hilbert-valued
inputs in finite dimension, apply the real comparison on the product
of the measure space and a standard Gaussian probability space to
the scalar Gaussian pairings. The \(p\)-th absolute moment of each
pairing with \(v\) equals a common constant times \(\|v\|^p\).
That constant cancels. For strongly measurable Hilbert-valued
inputs in infinite dimension, apply the same argument to finite-dimensional
projections onto a common separable essential range and pass to
the limit in \(L^p\). Complex inputs use their real Hilbert structure.

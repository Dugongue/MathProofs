# An unrestricted interval from the sharp Khintchine inequality

Let \(q_*\) be the unique positive solution of
$$
(1+q_*)\,2^{q_*/2-1}=1 .
$$
It lies between \(8/13\) and \(77/125\), and is approximately
\(0.61569329\). For every finite length the Rademacher Hanner
comparison holds for \(p\ge2+q_*\), with no restriction on the
magnitudes. The proof below covers \(p\le3\), and the usual
convex mixed-difference argument covers \(p\ge3\).
[Comparison and Hessian](README.md)

## Diagonal and weighted moments

Set \(q=p-2\), normalize \(\sum_i a_i^2=1\), and write
\(b_i=a_i z_i\). Since shifting \(z\) by a constant leaves
\(Q_a\) invariant, it suffices to use \(b\perp a\) and
\(\sum_i b_i^2=1\). The all-zero amplitude vector and the
zero test direction give no constraint. On positive support
the form in (2) of the main note is
$$
\mathcal Q_q(b)
=(q+1)\sum_i b_i^2\,\mathbb E|R_i+a_i U|^q
-\mathbb E[B^2 |S|^q],
\tag{1}
$$
where \(R_i=\sum_{j\ne i}a_j\varepsilon_j\) and \(U\) is
independent uniform on \([-1,1]\). The diagonal identity follows
by conditioning the \(i\)-th sign and integrating the derivative
of \(s|s|^q\) from \(R_i-a_i\) to \(R_i+a_i\). Formula (1)
also extends continuously to a zero amplitude.

For \(0<q\le1\), condition on \(|U|\) and view its sign as
another independent Rademacher sign. The sharp Khintchine
moment inequality gives
$$
\mathbb E|R_i+a_i U|^q
\ \ge\ K_q\,\mathbb E(1-a_i^2+a_i^2 U^2)^{q/2},
\qquad K_q=2^{q/2-1}.
$$
Since \(s^{q/2}\) is concave,
\((1-a_i^2+a_i^2 U^2)^{q/2}\ge1-a_i^2+a_i^2 |U|^q\).
Averaging \(U\) gives
$$
(q+1)\mathbb E|R_i+a_i U|^q
\ \ge\ K_q(q+1-q a_i^2).
\tag{2}
$$
[Haagerup, sharp constants in the Khintchine inequality](https://doi.org/10.4064/sm-70-3-231-283)

For the other term, use \(B^2\) as a probability density on
the signs, since \(\mathbb E B^2=\|b\|_2^2=1\).
Write \(Y=\sum_i a_i^2 b_i^2\). Expanding fourth moments gives
$$
\mathbb E B^2 S^2=\|a\|_2^2\|b\|_2^2
                     +2(a\cdot b)^2-2Y=1-2Y.
$$
Indeed terms with a sign appearing an odd number of times
vanish, and the squared products with a single index are
counted only once. Jensen under the \(B^2\)-weighted probability,
followed by the tangent inequality for \(s^{q/2}\) at 1, gives
$$
\mathbb E B^2 |S|^q\ \le\ (1-2Y)^{q/2}\ \le\ 1-qY .
\tag{3}
$$
Combining (1)–(3),
$$
\mathcal Q_q(b)\ge (q+1)K_q-1+q(1-K_q)Y .
$$
This is nonnegative for \(q\ge q_*\), since \((1+q)K_q\)
is increasing and \(K_q\le1\) in the range under consideration.
If \(Y=0\), \(S\) and \(B\) use disjoint sets of signs.
Every \(i\) with \(b_i\ne0\) has \(a_i=0\), so the exact form is
\(q\mathbb E|S|^q>0\). For \(Y>0\), the lower bound is already
strict. Thus the Hessian is strictly signed modulo the
homogeneity direction on every positive support.

For \(p=3\), convex mixed differences are nonnegative on every
edge. A largest amplitude has strictly positive edges to each
other active amplitude, by choosing the remaining signs greedily
to keep their sum within the largest amplitude. The mixed
difference of absolute value is strictly positive for this
choice. For \(p>3\), strict convexity of \(|s|^{p-2}\) gives
strict edges directly. The moment is consequently strictly
concave on each simplex of active power coordinates throughout
the proved upper range. For real inputs, Jensen gives equality
exactly when the magnitudes divided by their \(L^p\) norms agree
almost everywhere for all nonzero inputs.

Apply the real comparison to the Gaussian pairings of
Hilbert-valued functions on the product with a Gaussian
probability space. The moment of the pairing with \(v\) is a
common constant times \(\|v\|^p\), so the same constant cancels
on both sides. Finite-dimensional projections converge in
\(L^p\) for strongly measurable inputs, giving the general
Hilbert statement. Complex functions use their real Hilbert
structure.

The rational bounds on \(q_*\) follow by raising the defining
comparison to powers 13 and 250, respectively
$$
21^{13}<13^{13}2^9,\qquad
202^{250}>125^{250}2^{173}.
$$
The Lean source verifies both integer inequalities.
[Threshold checks](ThresholdCheck.lean)

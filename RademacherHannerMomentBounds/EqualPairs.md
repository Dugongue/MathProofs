# Equal pairs and dyadic amplitude families

For every finite vector of amplitudes \(a_i=A\,2^{k_i}\), with
\(A>0\) and integer \(k_i\), the shifted reciprocal form
\(Q_a(g_t;z)\) is positive semidefinite for all \(t>0\), with
kernel consisting of the constant directions. Thus the required
Hessian sign holds at all regular dyadic reference vectors in
both missing exponent ranges. At regular references the conclusion
also holds on an open convex cone of nearby coefficient ratios.
[Shifted form and Jensen transfer](README.md)

## Merging an equal pair

Suppose two amplitudes both equal \(a>0\), with direction entries
\(u,v\) and residual signed sum \(T\). When the two signs agree,
replace them by one sign with amplitude \(2a\) and direction
\((u+v)/2\). When they disagree, delete the pair. Half the sum of
these two merged forms, plus the following correction, equals
the original form:
$$
\frac{a^2(u-v)^2}{2}\left[
\mathbb E\frac{1}{|T|+t}
-\frac{\mathbb E\psi(2a+T)}{2a}\right],
\qquad \psi(s)=\frac{s}{|s|+t}.
\tag{1}
$$
Indeed, on agreement, \(B\) is represented exactly and the
discarded part of \(C\) is the common sign times \(a(u-v)^2/2\).
On disagreement the pair adds zero to \(S\), and its extra
signed term \(a(u-v)\) in \(B\) gives its square upon averaging
over the common remaining pair sign. The extra term in \(C\)
averages to zero.

The bracket in (1) is strictly positive. To see this, condition
on \(w=|T|\) and write \(s=2a>0\). We compare
\([\psi(s+w)+\psi(s-w)]/(2s)\) with \(\psi(w)/w\), where at
\(w=0\) the latter means \(\psi'(0)=1/t\).
If \(0<s\le w\), the first expression is the average of
\(\psi'\) on \([w-s,w+s]\). This interval has both endpoints
at least those of \([0,w]\). Since \(\psi'\) is strictly
decreasing on the positive half-line, its average is strictly
smaller than \(\psi(w)/w\). The interval comparison follows
by coupling uniform points via the same affine parameter.
If \(s\ge w>0\), concavity gives an upper bound \(\psi(s)/s\),
which is at most \(\psi(w)/w\). Strictness follows from strict
concavity if \(s=w\), and from the strict decrease of
\(\psi(s)/s\) if \(s>w\). For \(w=0\) strictness is immediate
from \(\psi(s)/s=1/(s+t)<1/t\).
The companion Lean file checks strictness of both rational
formulas for the conditional bracket.
[Lean equal pair inequalities](EqualPairCheck.lean)

## Carrying powers of two

Repeatedly merge any equal pair or delete it in the two branches
of (1). Each branch has fewer amplitudes. When the remaining
powers of two are distinct, their largest strictly exceeds
the sum of the others, since every smaller dyadic scale occurs
at most once. The empty and single-coordinate forms are zero.

For completeness, if the largest amplitude \(a_1\) dominates
the other amplitudes, put \(\eta_i=\varepsilon_1\varepsilon_i\)
for \(i>1\). Then \(|S|=a_1+\sum_{i>1}a_i\eta_i\), with
independent uniform signs \(\eta_i\). The star unweighted edges
\(c_i=\mathbb E\eta_i g_t(|S|)\) are strictly positive by
monotonicity. Conditioning on \(\eta_i\) gives
\(|\mathbb E\eta_i\eta_j g_t(|S|)|\le\min(c_i,c_j)\).
The total negative contribution among leaves is bounded by
\[
\Big(\sum_{i>1}a_i\Big)\sum_{i>1}a_i c_i(z_i-z_1)^2 .
\]
Indeed, express \(\min(c_i,c_j)\) as an integral of the indicators
that both endpoints exceed each level and use the weighted
variance identity on each such level set. The star contributes
\(a_1\sum_{i>1}a_i c_i(z_i-z_1)^2\).
This proves semidefiniteness even under weak dominance.
For strictness, the conditional increment defining \(c_i\)
is positive for each assignment of the other signs.
Consequently the conditional comparison with \(\eta_j\) has
strict absolute-value inequality for distinct leaves. If any
negative leaf edge contributes, this gives a strict bound.
Otherwise the positive star gives strictness directly in every
nonconstant direction.

Induction using (1) now proves the dyadic claim.
If \(u\ne v\), the correction gives strictness. If \(u=v\)
and the original direction is nonconstant, the agreement branch
still has a nonconstant direction. This proves strictness for
each positive shift.

A more general finite family uses ordered groups. In group \(j\)
all amplitudes are distinct or repeated dyadic multiples
\(u_j2^k\) of a base \(u_j>0\), with \(k\ge0\).
Assume \(u_j\) is at least the sum of all original amplitudes
in earlier groups. Carry and delete only within each group.
At each terminal branch the highest nonempty group has distinct
powers, and its largest exceeds the rest of that group by at
least \(u_j\). This covers all earlier groups, so the same
induction proves the shifted-sign theorem. The bases themselves
can have arbitrary ratios subject to the stated separation.

## Binary and ternary ladders

The same theorem holds when the amplitudes belong to a positive
ladder \(u_j\) with ratios \(u_{j+1}/u_j=r_j\in\{2,3\}\).
At a level of radix 3, merge three equal amplitudes into one
conditional amplitude \(u_j\) or \(3u_j\). To justify this,
split the direction on the three equal coordinates into its
mean and its mean-zero part. Permutation invariance makes the
mixed terms vanish and the internal restriction a scalar times
the squared norm. Test its sign on the difference of two unit
coordinate directions. The two merged forms in (1) vanish
for this test, so the correction proves strict positivity.
On the block mean, the contributions to \(S,B,C\) combine
exactly. The block sign sum has an independent uniform sign
conditional on its magnitude, which takes values 1 and 3.

At a level of radix 2 use the equal-pair merge. Each branch
shortens the vector. Once all level counts are less than
their radix, the total below the highest occupied level \(h\)
is at most
\[
\sum_{j<h}(r_j-1)u_j=u_h-u_0.
\]
A single copy at level \(h\) therefore dominates. If there are
two copies, use the equal-pair merge once more. In the agreement
branch the doubled term dominates, and the disagreement branch
deletes the two copies. This proves the sign and strictness by
induction as before.

Six copies at each of finitely many adjacent levels give
examples where zero signed rows have full rank. In each
six-copy group, individually balanced rows span the internal
mean-zero directions by differences. At two neighboring levels
use signed counts \(+2\) at level \(j+1\) and \(-2r_j\) at level
\(j\), balanced elsewhere. These are cancelling rows, and
their weighted group totals give independent adjacent differences.
Thus the zero rows span \(\boldsymbol1^\perp\).

## From reference vectors to function cones

If a reference in any of these families has no zero signed sum, then
every merge branch likewise has none, since its signed sums
are signed sums of the original. At \(t=0\), the limiting
bracket in (1) is still strict: for each \(w>0\) with \(w\ne2a\),
the second term conditional on \(w\) is either 0 or \(1/(2a)\),
and is less than \(1/w\). The dominant-star argument also gives
strictness at the limiting kernel \(-1/s\), whenever all
signed magnitudes are positive. At the other endpoint,
\(t^2 Q_a(g_t;z)\) converges to \(Q_a(s\mapsto s;z)\), by
cancellation of the constant kernel. Its largest-amplitude
star is positive since a residual assignment of magnitude at
most the largest amplitude gives a positive mixed difference
of absolute value.

Thus at a regular reference the normalized form
\((1+t)^2Q_a(g_t;z)\) is positive on unit directions orthogonal
to constants throughout the compactified interval \(0\le t\le\infty\).
By continuity on this compact set, the strict gap persists in
an open amplitude neighborhood. At a singular reference whose
zero rows have the full rank in the cancellation theorem, the
same argument applies away from \(t=0\). Near \(t=0\), the
positive squared term from the zero rows is at least
\(\lambda/[4(\rho+t)]\) in a ball of radius \(\rho\), and the
subtracted term is bounded by the maximum amplitude.
First take \(t\) small, then \(\rho\) small. This gives the
uniform inequality for every shift in that case as well.

Fixing ratio intervals about the reference after normalization
of one amplitude gives a convex cone in the power coordinates.
The shifted kernel transfer and Jensen prove the Hanner
comparison for all real functions with magnitudes in that cone,
uniformly in both exponent ranges.
[Full rank cancellation condition](CancellationCones.md)

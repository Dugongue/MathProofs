# Five-sign widening by two arithmetic-geometric mean certificates

For sorted amplitudes \(a\ge b\ge c\ge d\ge e\ge0\), the
five-sign shifted reciprocal form is nonnegative whenever
$$
a\ge b+c-\frac45(d-e).
$$
This conclusion uses the prior four-sign theorem and the established
five-sign region \(a\ge b+c\). The scalar pair-merge reduction is
given in the linked prior five-sign proof.

In the new part \(a<b+c\), write
\(m=e,\ w=c-d,\ v=b-c,\ z=d-e,\ u=a-b,\ \delta=u-m-w\).
The hypothesis says \(z/5\le\delta<z\). With
\(r=(z-\delta)/4\) and \(q=\delta-r\), the parameters
\(m,w,q,r,v,t\) are nonnegative and
$$
z=q+5r,\qquad u=m+w+q+r,\qquad
e=m,\quad d=e+z,\quad c=d+w,\quad b=c+v,\quad a=b+u.
$$
Set \(A=a+b,\ B=a-b,\ R=c\varepsilon_c+d\varepsilon_d+
e\varepsilon_e\). After multiplication by \(8ABD\), where \(D\)
is the product of all sixteen positive shifted residual denominators,
the merge remainder in this chart is the degree-17 polynomial
$$
 A\sum_R(B+R)\frac{D}{t+|B+R|}
 -B\sum_R(A+R)\frac{D}{t+|A+R|}.
$$
The exact expansions have 24,708 nonzero coefficients. Among them
there are only two negative coefficients. Each belongs to a
nonnegative group with its two displayed positive terms. The groups are
$$
\begin{aligned}
 m^{13}vt\bigl(9830400r^2-3932160rt+393216t^2\bigr),\\
 w^{13}rt\bigl(18874368r^2-524288rt+2097152t^2\bigr).
\end{aligned}
$$
Both quadratic forms have nonpositive discriminant and positive
diagonal entries. The checkers verify this without floating point
by comparing \(4ac\) with \(b^2\) for each quadratic
\(ar^2-brt+ct^2\). They also verify strict positivity of the 24,702
remaining coefficients and the fixed sign orientations of the
denominators. Hence the merge remainder is nonnegative throughout
this chart. Continuity treats coefficient boundaries.

For a functional consequence, keep the pointwise ordering of
five magnitudes \(f_a,\ldots,f_e\). Choose nonnegative
\(r_b,r_c,r_e,\ell_d\) with
$$
r_b+r_c+\tfrac45r_e\le 1+\tfrac45\ell_d .
$$
Impose the relative upper quotas \(r_b,r_c,r_e\) for \(f_b,f_c,f_e\)
and the lower quota \(\ell_d\) for \(f_d\), all relative to
\(|f_a|\). The inequalities are linear in the power coordinates
and imply the new amplitude condition pointwise. The shifted
integral transfer and Jensen give the Hanner inequalities on this
cone in both missing exponent ranges.

[Python checker](low_five_four_fifths.py) · [Node checker](low_five_four_fifths.js)

[Four-sign theorem](../RademacherHannerFour/README.md) · [Prior five-sign cone](../RademacherHannerExtensions/README.md#largest-magnitude-dominating-the-next-two)

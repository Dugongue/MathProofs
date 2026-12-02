# Diffuse amplitudes above exponent two

Fix \(0<q_0\le1\), and define
$$
\eta=(q_0/60)^{1/q_0},\qquad
\alpha(q_0)=q_0\eta^3/1000 .
$$
For every finite length and every \(p\ge2+q_0\), the reversed
Hanner inequality holds for real functions satisfying
$$
\max_i |f_i|\le\alpha(q_0)\Big(\sum_i |f_i|^2\Big)^{1/2}
\quad\text{almost everywhere}.
$$
The hypothesis imposes no lower bound on the nonzero magnitudes.
[Hanner comparison and notation](README.md)

For \(p\ge3\) the comparison holds in general. Take
\(q=p-2\in[q_0,1]\), normalize \(\|a\|_2=\|b\|_2=1\) with \(b\perp a\),
and put \(A=\max_i a_i\). Use the divided difference form
\(\mathcal Q_q(b)\) in (1) of the uniform band proof.
The Khintchine lower estimate needed here follows from the fourth
moment. Indeed, \(\mathbb E S^2=1\) and \(\mathbb E S^4\le3\), and
Hölder gives
$$
1\le (\mathbb E |S|^q)^{2/(4-q)}(\mathbb E S^4)^{(2-q)/(4-q)} .
$$
Thus \(\mathbb E|S|^q\ge3^{-(2-q)/2}\ge1/3\).
[Normalized quadratic form](UniformBand.md#the-quadratic-form-in-normalized-coordinates)

For the diagonal term, couple \(R_i+a_i U\) with \(S\), so their
distance is at most \(2A\). Since \(s\mapsto |s|^q\) is \(q\)-Hölder
with constant 1, the diagonal in the form is at least
\((q+1)\mathbb E|S|^q-2(2A)^q\).

For the other term set \(h(s)=(s^2+\eta^2)^{q/2}\).
Since \(0<\eta\le1\) and \(0<q\le1\), differentiation gives
\[
0\le h(s)-|s|^q\le\eta^q,\qquad
\|h''\|_\infty\le3\eta^{-2},\qquad
\|h'''\|_\infty\le14\eta^{-3}.
\]
For example the two terms in the third derivative are
\(3q(q-2)s(s^2+\eta^2)^{q/2-2}\) and
\(q(q-2)(q-4)s^3(s^2+\eta^2)^{q/2-3}\).
Bounding \(|s|\) by \((s^2+\eta^2)^{1/2}\) gives the claimed estimate.

For each \(i\ne j\), the mixed difference formula in the uniform
band proof compares \(\mathbb E[\varepsilon_i\varepsilon_j h(S)]\)
with \(a_i a_j\mathbb E h''(S)\). Their difference in absolute value
is at most \(4 A a_i a_j\|h'''\|_\infty\), since the changed signs are
replaced by uniforms on their respective intervals. Summing this
error weighted by \(|b_i b_j|\) costs at most \(56 A\eta^{-3}\), by
\((\sum_i a_i|b_i|)^2\le1\).
The common term contributes
\(-\mathbb E h''(S)\sum_i a_i^2b_i^2\) by orthogonality,
and hence it is bounded above by \(3A^2\eta^{-2}\).
The two estimates give
$$
\begin{split}
\mathbb E B^2|S|^q
 &\le \mathbb E|S|^q+\eta^q+3A^2\eta^{-2}+56 A\eta^{-3},\\
\mathcal Q_q(b)
 &\ge q/3-2(2A)^q-\eta^q-3A^2\eta^{-2}-56 A\eta^{-3}.
\end{split}
$$
Under \(A\le\alpha(q_0)\), we have \(2A\le\eta\) and
\(\eta^q\le q_0/60\). The first two error terms together are at most
\(q_0/20\). The other errors are at most
\(3q_0/10^6+56q_0/1000\). Thus
\(\mathcal Q_q(b)\ge q_0/5>0\).

To apply Jensen, in power coordinates the magnitude condition reads
$$
x_i\le\left(
  \frac{\alpha(q_0)^2}{1-\alpha(q_0)^2}\sum_{j\ne i}x_j^{2/p}
\right)^{p/2}
$$
for every \(i\). The right-hand side is concave on the nonnegative
orthant. In fact for \(0<r\le1\) the homogeneous function
\(T(x)=(\sum_i x_i^r)^{1/r}\) is superadditive on the orthant.
When neither \(T(x)\) nor \(T(y)\) vanishes, write \(x+y\) as
\(T(x)+T(y)\) times the corresponding convex combination of
\(x/T(x)\) and \(y/T(y)\), and apply the concavity of each \(r\)-th
power. The zero cases follow by continuity. Homogeneity then
gives concavity. The condition is therefore an intersection of
convex hypographs, and the Hessian bound yields (1) on that cone.

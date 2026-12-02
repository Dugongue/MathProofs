# A larger high-exponent interval for finite Rademacher sums

For every \(n\ge6\), the reversed Rademacher–Hanner inequality holds for real, complex and Hilbert-valued inputs for
\[
 p\ \ge\ 3-\frac{2\gamma_{n-2}}{9\sqrt n},
 \qquad \gamma_m=2^{-m}\binom{m}{\lfloor m/2\rfloor}.
\]
In this interval,
\[
 \mathbb E_\varepsilon \left\|\sum_{i=1}^n \varepsilon_i f_i\right\|_{L^p}^p
 \ \le\
 \mathbb E_\varepsilon\left|\sum_{i=1}^n\varepsilon_i\|f_i\|_{L^p}\right|^p .
\]
The interval below \(3\) has width of order \(n^{-1}\). The previous general argument gave width \(1/(n2^n)\). The specialized five-sign result has a wider interval than the argument here gives at \(n=5\). [Earlier exponent bounds](https://github.com/Dugongue/MathProofs/blob/9e73e76/RademacherHannerExtensions/Exponents.md)

## A uniform small-ball bound

Let \(m\ge1\), \(0\le c_i\le A\), and let \(R=\sum_{i=1}^m c_i\varepsilon_i\) for independent uniform signs. Then
\[
 \Pr(|R|\le A)\ge\gamma_m.
\]
Partition the sign cube into the sets \(P=\{R>A\}\), \(N=\{R<-A\}\), and the strip \(B=\{|R|\le A\}\). Antipodal symmetry gives \(|P|=|N|\). No cube edge joins \(P\) to \(N\) because flipping a sign changes \(R\) by at most \(2A\). Thus the external vertex boundary of \(P\) lies in \(B\).

Harper's theorem minimizes the closed vertex neighborhood at any given cardinality by a simplicial initial segment, ordered first by Hamming weight. If \(m\) is even and \(|B|<\binom m{m/2}\), then \(|P|\) exceeds the size of the ball through level \(m/2-1\), so its closed neighborhood has at least as many vertices as the ball through level \(m/2\). That size is \((2^m+\binom m{m/2})/2\), larger than \(|P|+|B|\), a contradiction.

For odd \(m\), append a zero coefficient and apply the even bound, using \(\gamma_{m+1}=\gamma_m\). [Harper's theorem](https://doi.org/10.1016/S0021-9800(66)80059-5)

## A spectral gap at \(p=3\)

Use the signed Laplacian of the [earlier comparison proof](https://github.com/Dugongue/MathProofs/blob/9e73e76/RademacherHannerExtensions/README.md#the-signed-laplacian). For positive amplitudes \(a_i\), put \(S=\sum_i\varepsilon_i a_i\), \(q=p-2\), \(b_i=a_i z_i\), and \(B=\sum_i\varepsilon_i b_i\). Normalize \(\sum_i a_i^2=1\), which preserves the sign of the form. With \(R_i=S-\varepsilon_i a_i\) and an independent uniform \(U\) on \([-1,1]\), the quadratic form is
\[
 \mathcal Q_q(b)=
 (q+1)\sum_i b_i^2\,\mathbb E|R_i+a_iU|^q
 -\mathbb E[B^2 |S|^q].
\]
Indeed the edge form is \(\sum_{i<j} a_i a_j\mathbb E[\varepsilon_i\varepsilon_j|S|^q](z_i-z_j)^2\). Expanding the squares and integrating the derivative of \(s|s|^q\) in the \(i\)-th divided difference gives the displayed formula. The edge form is unchanged by adding a constant to every \(z_i\), so its matrix annihilates \(a\).

Let \(A=a_i=\max_j a_j\) and write \(d=a_j\) for another amplitude. Conditional on the sum \(R\) with those two indices removed, the edge expectation at \(q=1\) is
\[
 \frac{\max(|R|,A+d)-\max(|R|,A-d)}{2}.
\]
It is always nonnegative and is at least \(d/2\) when \(|R|\le A\). Apply the small-ball bound with \(m=n-2\). Keeping only the edges from a largest amplitude yields
\[
 \mathcal Q_1(b)\ \ge\
 \frac{A\gamma_{n-2}}{2}\big\|b-(b_i/A)a\big\|_2^2
 \ \ge\ \frac{\gamma_{n-2}\|b\|_2^2}{2\sqrt n}
 \qquad(b\perp a).
\]

## Varying the exponent

Write \(\Delta=1-q\), with \(3/4\le q\le1\). For \(s\ge0\),
\[
 (q+1)s^q-2s \ \ge\ -\Delta s-2\Delta s\log^+s.
\]
For \(s\le1\) this uses \(s^q\ge s\). For \(s>1\) it follows from \(1-e^{-\Delta\log s}\le\Delta\log s\). For \(V=|R_i+a_i U|\) the normalization gives \(\mathbb E V^2\le1\), hence \(\mathbb EV\le1\) and \(\mathbb E[V\log^+ V]\le1/e\) by \(\log s\le s/e\) for \(s\ge1\). The diagonal part therefore loses at most \((1+2/e)\Delta\|b\|_2^2\).

In the second term only \(0\le s\le1\) can give a loss. There \(s^q-s\le\Delta/(eq)\) by the exponent derivative and \(\sup_{0<s\le1}s^q|\log s|=1/(eq)\). Since \(\mathbb E B^2=\|b\|_2^2\) the total loss is at most
\[
 (1+2/e+4/(3e))\Delta\|b\|_2^2
 \ \le\ (9/4)\Delta\|b\|_2^2 .
\]
Thus \(\mathcal Q_q\ge0\) on \(a^\perp\) for \(\Delta\le 2\gamma_{n-2}/(9\sqrt n)\), and it is then positive semidefinite since it annihilates \(a\).

For scalar inputs this implies concavity of \(F_p(x)=\mathbb E|\sum_i\varepsilon_i x_i^{1/p}|^p\) on the positive orthant by the signed-Laplacian Hessian identity, and on the closed orthant by continuity. Here \(p>2\), so the signed-sum zero loci cause no differentiability problem for the Hessian in the interior. For \(p\ge3\) the Laplacian edge weights are nonnegative by the mixed difference of the convex even function \(s\mapsto|s|^{p-2}\). Jensen's inequality and homogeneity give the \(L^p\) comparison. For Hilbert vectors, apply the scalar result for \(F_p\) to Gaussian projections on their finite-dimensional real span and use Jensen in the Gaussian variable. The moment \(\mathbb E|\langle \gamma,v\rangle|^p\) is the same constant times \(\|v\|^p\) for every \(v\). This proves the pointwise Hilbert comparison, and Jensen in the \(L^p\) variable finishes. Complex Hilbert spaces are treated on their underlying real spaces.

The proof establishes the stated high-exponent interval. The general exponents near \(2\) remain open.
## An unrestricted five-sign result

For five signs the same comparison holds for every finite \(p\ge8/3\), improving the previous endpoint \(23/8\). Use the same Laplacian \(Q_q\), \(q=p-2\), and the [four-sign theorem](https://github.com/Dugongue/MathProofs/tree/9e73e76/RademacherHannerFour). The convex edge argument covers \(q\ge1\), so assume \(2/3\le q<1\).

Order the amplitudes \(a>b\ge c\ge d\ge e\ge0\), define \(A=a+b\), \(B=a-b\) and let \(R\) be the signed sum of the last three. Write \(H_s(r)=(q+1)\mathbb E_U|r+sU|^q\), with uniform \(U\in[-1,1]\) and continuous interpretation at \(s=0\). Condition on agreement or disagreement of the first two signs, replacing the two amplitudes by \(A\) or \(B\) and their direction by \((az_a\pm bz_b)/(a\pm b)\). The signed linear term in the form stays unchanged. The change in its squared-coordinate term is
\[
 az_a^2\pm bz_b^2-\frac{(az_a\pm bz_b)^2}{a\pm b}
 =\frac{\pm ab(z_a-z_b)^2}{a\pm b}.
\]
Averaging the divided difference of \(s|s|^q\) gives
\[
 Q_q=\tfrac12(Q_q^++Q_q^-)
     +\tfrac{ab}{2}(z_a-z_b)^2\mathbb E_R[H_A(|R|)-H_B(|R|)].
\]
The four-sign theorem gives \(Q_q^\pm\ge0\).

If \(a\ge b+c+d+e\), write \(|S|=a+\sum_{j>1}a_j\eta_j\) with independent signs \(\eta_j\). Put \(w_j=\mathbb E\eta_j|S|^q\). Monotonicity gives \(w_j\ge0\) and, on conditioning on either sign, \(|\mathbb E\eta_i\eta_j|S|^q|\le\min(w_i,w_j)\). Ground \(z_1=0\). For \(I=\{j>1:w_j>t\}\) the weighted variance identity gives
\[
 \sum_{i<j\in I}a_i a_j(z_i-z_j)^2\le
 \left(\sum_{i\in I}a_i\right)\sum_{i\in I}a_i z_i^2 .
\]
Integrate over \(t\ge0\). Negative edges contribute at most \((b+c+d+e)\sum_{j>1}a_jw_j z_j^2\) in absolute value, and the edges from \(a\) cover this.

Otherwise \(B<c+d+e\le 3b\), so \(t=B/A<3/5\). Among the four equiprobable values of \(|R|/A\), at least two are at most \(b/A=(1-t)/2\): these are \((c-d+e)/A\) and \(|c-d-e|/A\). By homogeneity and the merge identity it suffices to prove the two inequalities
\[
 H_1(r)-H_t(r)\ge-9/100 \quad(r\ge0),
 \qquad H_1(r)-H_t(r)\ge9/100 \quad(0\le r\le(1-t)/2).
\]

Put \(\delta=1-q\), \(k=q(q+1)/2\), \(\ell=k\delta(1+\delta)/12\), and \(m=\ell(2+\delta)(3+\delta)/30\). For \(r\le1\) the even binomial terms give \(H_1(r)\ge1+kr^2+\ell r^4+mr^6\). If \(r\ge t\), Jensen gives \(H_t(r)\le(q+1)r^q\). On \(0<r\le1\), the function \(P(r)=1+kr^2-(q+1)r^q\) satisfies \(P'(1)=0\) and \(P''(r)\ge2k(1+\delta)\). Put \(v=1-r\) and use \(r^4\ge1-4v\), \(r^6\ge1-6v\). Completing the square gives
\[
 H_1(r)-(q+1)r^q
 \ \ge\ -q\delta/2+\ell+m-\frac{(4\ell+6m)^2}{4k(1+\delta)}.
\]
Writing \(h=m/\ell\), the last three terms are \(\ell[1+h-\delta(4+6h)^2/48]\). Since \(1/5+\delta/6\le h\le7/27\), the bracket is at least \(31/30\). Also \(q\delta/2-(31/30)\ell\) increases on \([0,1/3]\) as a function of \(\delta\): it equals \((\delta-\delta^2)/2-(31/720)(1-\delta^2)(2-\delta)\delta\), whose derivative is at least \(1/6-31/360\). Its endpoint is \(131/1458<9/100\). For \(r>1\), the series of \(H_1(r)-(q+1)r^q\) has terms \((q+1)\binom q{2j}r^{q-2j}/(2j+1)\) for \(j\ge1\). They are negative and increase with \(r\). Continuity gives the same lower bound at all \(r>1\).

If \(t\le r\le(1-t)/2\), then \(r\le1/2\). The lower bound \(P(r)+\ell r^4\) decreases up to \(1/2\) since its derivative is \(2k(r-r^{q-1})+4\ell r^3<0\) there. At \(1/2\) its value \(1+k/4+\ell/16-(q+1)2^{-q}\) increases in \(q\), using \(k'/4\ge7/24,\ \ell'\ge-5/36,\ \log 2\ge2/3\). Its value at \(q=2/3\) exceeds \(1+5/36+5/3888-21/20>9/100\).

If \(r<t\), the difference \(H_1(r)-H_t(r)\) decreases up to \(t\) since all its nonconstant even coefficients have the negative factor \(1-t^{q-2j}\). At \(t\) it is at least \(J(t)=1+kt^2-(2t)^q\). This decreases up to \(3/5\) by \((q+1)t^{2-q}\le6/5<2^q\), and \(J(3/5)\ge 1+(5/9)(9/25)-6/5=0\). For the stronger bound when \(t\le1/2\), \(J(1/2)=k/4\ge5/36\). When \(t>1/2\) and \(r\le(1-t)/2\), one has \(r/t\le1/2\). By positivity of the even coefficients,
\[
 H_t(r)\le t^q[1+(2^q-1)(r/t)^2]
 \le\tfrac54(3/5)^{2/3}<9/10 ,
\]
and \(H_1(r)\ge1\). This finishes the two inequalities. The correction in the merge is therefore nonnegative. Continuity covers ties and zero amplitudes. The same concavity, Gaussian projection and Jensen arguments above now give the five-sign statement. The scalar estimates and the merge were also separately checked on finite numerical controls. [Comparison with the sphere-valued randomizer theorem](https://arxiv.org/pdf/2207.09122)

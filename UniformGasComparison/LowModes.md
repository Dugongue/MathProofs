# Necessary low frequencies of a stationary periodic intensity

Take the periodic intensity setting of [Periodic intensity](PeriodicIntensity.md) at mean density one, including the hypothesis that $v-\alpha u$ is constant. Here $u$ is the cube root of the intensity, $C=C_{\rm LO}$, $U=-e_{\rm UEG}$ and $\alpha=4C/3$. No periodicity of the conditional particle configurations is needed.

**Theorem.** For a nonconstant profile in this setting let $d=1-\langle u\rangle>0$ and write $u_q$ for its Fourier coefficients in cycles per length. Then

$$
\boxed{\sum_{0<|q|<.75}|u_q|^2>.01d.} \tag{1}
$$

For $j=1,2,3$ let $\lambda_j$ be the least radius at which the nonzero frequencies with $u_q\ne0$ in the closed ball span at least $j$ dimensions. All three exist. We also have

$$
\boxed{\lambda_1\ge .5\quad\Longrightarrow\quad
d<.18,\qquad \lambda_1^{-2}+\lambda_2^{-2}+\lambda_3^{-2}>5.12.} \tag{2}
$$

Thus absence of frequencies below $.75$ implies $C=U$. Another sufficient condition is that all nonzero frequencies have length at least $.5$ and those below $1.34$ lie on one line. Indeed $4+2/(1.34)^2<5.12$. These criteria leave lower frequencies in several independent directions unresolved.

## Moment bounds

Write $m=1-d$, $t=\langle u^2\rangle$, $F=\langle u^4\rangle$ and $V=t-m^2$. By [Periodic intensity](PeriodicIntensity.md) and [Bravais rigidity](BravaisRigidity.md),

$$
\langle u^3\rangle=1,\quad F+2m\le3,\quad
E=\sum_{q\ne0}|q|^2 |u_q|^2=\frac{F-m}{\pi\alpha}<.498d,
\quad \sum_{q\ne0}q\otimes q\, |u_q|^2=\frac E3 I_3.
$$

Indeed $C\ge U>1.44$. The isotropic matrix identity implies the spanning assertion since $E>0$. By Cauchy–Schwarz, $1/F\le t\le\sqrt m$. Thus $m>1/8$, since $(3-2m)\sqrt m<1$ up to and including $1/8$.

The covariance bound $(1-mt)^2\le(t-m^2)(F-t^2)$ gives $P(t)\le0$ where

$$
P(s)=s^3-3s+1+(3-2m)m^2.
$$

Since $P(m)=d^3$ and $P$ decreases strictly on $(0,1)$, we have $t>m$. The tangent bound from strict convexity gives $t-m>d^3/[3(1-m^2)]>d^2/6$. In particular

$$
V>d(1-5d/6). \tag{3}
$$

## A cutoff estimate

Set $s=|q|^2$. The heat estimate of [Periodic intensity](PeriodicIntensity.md) at $a=2.3$ and the relation $(u^3)_q=\pi\alpha s u_q$ give

$$
\pi\alpha^2\sum_{q\ne0} s e^{-2.3s}|u_q|^2
\le 2\sqrt{\pi/2.3}+2.3/\pi-2U<.19 .
$$

Split the weights in $V$ as $s/1.82$ and $1-s/1.82$. The former cost $E/1.82<.274d$. For $s\le1.82$ write $h(s)=(1-s/1.82)e^{2.3s}/s$. On $[.25,1.82]$ it is below $6.14$, and on $[.5625,1.82]$ it is below $4.53$. Indeed check the left endpoints and the larger root of $s(1.82-s)=1.82/2.3$, in $(1.1018,1.1019)$. The smaller root is a local minimum. These bounds follow, for instance, by summing the exponential series through order 30 and bounding the tail by twice the first omitted term, with $3.14159<\pi<3.14160$.

Discard negative weights in the latter part. Since $\alpha>1.92$, the two cutoff choices give

$$
V<.274d+.101+\sum_{0<|q|<.5}|u_q|^2,\qquad
V<.274d+.075+\sum_{0<|q|<.75}|u_q|^2. \tag{4}
$$

## Quantitative exclusion

If (1) fails, then $V<.284d+.075$ by (4), and also $V\le.01d+E/.5625<.896d$. The latter and (3) imply $d>.1248$. If $1/8<m\le .28$, then $t<m^2+.284(1-m)+.075<.359$ by checking the endpoints, whereas $t\ge1/(3-2m)\ge4/11$. Otherwise $.1248<d<.72$, and $d(.716-5d/6)>.075$ by concavity and the two endpoints. This contradicts the first bound on $V$ by (3), proving (1).

Suppose now $\lambda_1\ge .5$. Then $t<m^2+.274(1-m)+.101$ by (4). For $m$ in each of the intervals $[.125,.2]$, $[.2,.3]$ and $[.3,.35]$ the maximum of this quadratic is smaller than the minimum of $1/(3-2m)$ there. Thus $m>.35$. On $.18\le d\le .65$ one has $d(.726-5d/6)>.101$ by concavity, contradicting (3) and (4). We conclude $d<.18$, hence $V>.85d$.

Choose orthonormal axes adapted to the nested spans of the frequencies in order of increasing length, completing an orthonormal basis of each span before passing to the next. This also handles ties. If the $j$th coordinate of a frequency is nonzero then $|q|\ge\lambda_j$. Isotropy now gives

$$
V=\sum_{j=1}^3\sum_{q\ne0}
\frac{|q_j|^2}{|q|^2}|u_q|^2
\le \frac E3\sum_{j=1}^3\lambda_j^{-2}.
$$

Since $3\cdot .85/.498>5.12$, this proves (2). In the constant case normalization gives $u=1$ and $C=U$ as in the companion note.

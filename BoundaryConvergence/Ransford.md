# Power series with uniformly bounded partial sums on their singular set

## Statement

T. J. Ransford's question, Problem 5.72 in W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory* (2018 edition, arXiv:1809.07200), asks whether the measure-zero assumption in the scalar boundary convergence result of G. R. Allan, A. G. O'Farrell and T. J. Ransford can be dropped. The answer is yes.

**Theorem.** Let $f(z)=\sum_{j\ge0}a_jz^j$ have radius of convergence one. Write $E\subset\mathbb R/(2\pi\mathbb Z)$ for the closed set of angles at which $f$ does not continue analytically through the circle. Suppose

$$
\sup_{t\in E,\ N\ge0}\left|\sum_{j=0}^N a_j e^{ijt}\right|=M<\infty .
$$

Then $a_j\to0$, and the power series converges to $f(e^{it})$ at every $t\notin E$. No condition on the measure of $E$ is needed. The last section also removes uniformity of the bound across points.

The idea is to separate the boundary distribution into smooth pieces in the gaps and a bounded density on $E$. The smooth pieces need only be summable in the supremum norm of their Fourier coefficients. The uniform partial sum hypothesis controls that norm on every piece, including after an arbitrary frequency shift.

## A local estimate uniform in frequency

Use normalized measure $dt/(2\pi)$ on the circle and the convention $\widehat g(j)=\int g(t)e^{-ijt}\,dt/(2\pi)$. We use linear distribution pairings. There is a singular point by the hypothesis on the radius. Thus $|a_j|\le2M$ by subtraction, and the series defines a distribution $T$ by

$$
\langle T,\phi\rangle=\sum_{j\ge0} a_j\widehat\phi(-j).
$$

The sum converges absolutely for smooth $\phi$. By dominated convergence this is the distributional limit of $f(re^{it})$ as $r\uparrow1$. On every open arc outside $E$ it agrees with the smooth boundary function, by locally uniform convergence there.

Fix a constant $A\ge1$. Suppose a smooth test function $\phi$ is supported in a lifted interval of length at most $Ah$ within distance $Ah$ of a point $t_0\in E$, where $0<h\le1$. More precisely, suppose it is the periodization of $\psi((t-t_0)/h)$ with $\psi$ supported in $[-A,A]$ and $\|\psi\|_{C^2}\le A$. Then

$$
\sup_{n\in\mathbb Z}\left|\langle T,e^{-int}\phi(t)\rangle\right|\le C_A Mh. \tag{1}
$$

Indeed, put $F(s)=\int_{\mathbb R}\psi(x)e^{-isx}\,dx$. The left pairing equals

$$
\frac{h e^{-int_0}}{2\pi}\sum_{j\ge0}a_j e^{ijt_0} F((n-j)h).
$$

The factors $a_je^{ijt_0}$ have partial sums bounded by $M$. The sampled weights tend to zero and have total variation at most $\int_{\mathbb R}|F'(s)|\,ds\le C_A$. The integral bound follows by integrating the transform of $-ix\psi(x)$ by parts twice for $|s|\ge1$. Summation by parts proves (1). The estimate also applies to bumps of width $h$ in an arc at distance $O(h)$ from $E$, when their first two derivatives have bounds $O(h^{-1})$ and $O(h^{-2})$ and the bumps themselves are uniformly bounded. One uses the nearby point of $E$ as origin and increases $A$ by a fixed amount.

## Removing the gaps

Write the complement of $E$ as a countable disjoint union of open arcs $J$. On each arc choose a smooth nonnegative partition of unity by functions $\chi_\nu$ supported compactly in that arc, with scales $h_\nu\le1$ satisfying

$$
\operatorname{dist}(t,E)\asymp h_\nu\quad(t\in\operatorname{supp}\chi_\nu),
\qquad |\chi_\nu^{(j)}|\le C h_\nu^{-j}\quad(0\le j\le2).
$$

Here each support lies in an interval of length $O(h_\nu)$ within $O(h_\nu)$ of a single endpoint, and
$\sum_\nu h_\nu<\infty$. We also require the local bound

$$
\sum_{\nu\, : \operatorname{supp}\chi_\nu\cap B(t_0,Lh)\ne\emptyset} h_\nu\le C_L h
\qquad(t_0\in E,\ 0<h\le1) . \tag{2}
$$

For clarity, in an arc lifted to $(0,l)$ use the intervals $[l2^{-j-1},l2^{-j}]$ for $j\ge1$ and their reflections about $l/2$. Subdivide each into four equal subintervals and take their lengths as the scales. These lengths are less than one. Place a smooth bump equal to one on each subinterval and vanishing outside its concentric enlargement by a factor $3/2$, using a common rescaled profile. Divide each bump by the sum on the arc. Neighboring scales are comparable, overlap is bounded, and the derivative estimates follow by differentiation. The original subintervals have disjoint interiors and total length at most $2\pi$. Each enlarged interval meeting $B(t_0,Lh)$ has scale $O_L(h)$ by the distance estimate, so its original subinterval lies inside $B(t_0,C'_L h)$. This proves (2).

Each $T_\nu=\chi_\nu T$ is a smooth function on the circle. By (1),

$$
\sup_{n\in\mathbb Z}|\widehat T_\nu(n)|\le CMh_\nu .
$$

Thus $U=\sum_\nu T_\nu$ exists as a distribution, since the pairings against any smooth test function are absolutely summable by the absolute summability of its Fourier coefficients. Its Fourier coefficients vanish at infinity by uniform convergence of the sum of coefficient sequences. On the complement of $E$ this is a locally finite partition of unity, so $S=T-U$ is supported on $E$.

## The remainder is a bounded density

Let $\phi$ be a test bump as in (1) centered at $t_0\in E$. Its Fourier coefficients have absolutely summable norm bounded independently of $h$, since

$$
|\widehat\phi(j)|\le C_A h(1+|j|h)^{-2}.
$$

Consequently $|\langle T_\nu,\phi\rangle|\le C_A M h_\nu$, and only supports meeting $B(t_0,Ah)$ contribute. By (2), $|\langle U,\phi\rangle|\le C_A Mh$. Subtraction using (1) at $n=0$ gives the same estimate for $S$.

Convolve $S$ with a smooth approximate identity supported in the arc of radius $h$ about zero, obtained by scaling a fixed compactly supported smooth function of integral $2\pi$ on $[-1,1]$ by $h^{-1}$ in height and $h$ in width. At distances greater than $h$ from $E$ this convolution vanishes. At every other center the translated, reflected kernel is $h^{-1}$ times a bump of the preceding type, with its origin moved at most $h$ to a point of $E$. Thus the convolutions have uniformly bounded supremum norm. Passing to distributional limits gives $|\langle S,\phi\rangle|\le CM\|\phi\|_1$ for all smooth $\phi$. By $L^1$ duality, $S$ has a bounded density.

The Fourier coefficients of $S$ therefore vanish at infinity by the Riemann–Lebesgue lemma. The same holds for $U$, hence for $T=S+U$. In particular $a_j\to0$.

## Boundary convergence

Fix $t\notin E$. Choose a smooth cutoff $\chi$ supported off $E$ and equal to one near $t$. The symmetric Fourier sums of $\chi T$ converge to $f(e^{it})$ by smoothness. The symmetric sum of $(1-\chi)T$ at $t$ is the pairing with $T$ against

$$
\frac{1-\chi(s)}{1-e^{i(t-s)}}
\big(e^{-iN(t-s)}-e^{i(N+1)(t-s)}\big).
$$

The quotient extends smoothly by zero near $t$. Multiplication by a fixed smooth function preserves decay of Fourier coefficients, by convolution with an absolutely summable sequence. Thus this pairing tends to zero. Since $T$ has no negative frequencies, its symmetric sums are the required Taylor sums.


## Pointwise boundedness suffices

In fact, the theorem still holds if $\sup_N|\sum_{j=0}^N a_j e^{ijt}|$ is finite separately for each $t\in E$. We give the localization details.

Call a distribution a pseudofunction if its Fourier coefficients vanish at both ends of the integer line. Products with smooth functions preserve this property, as noted above. The preceding gap argument proved the following more general fact. If a distribution $V$ has bounded Fourier coefficients, is locally a pseudofunction off a closed set $F$, and satisfies

$$
\sup_{t\in F,\ a\le b}\left|\sum_{j=a}^b \widehat V(j)e^{ijt}\right|<\infty
$$

over all finite integer intervals, then it is a pseudofunction. Here local means that each point has a neighborhood on which multiplication by any smooth cutoff supported there gives a pseudofunction. By a finite smooth partition of unity the same holds for cutoffs compactly supported anywhere in the open complement. For (1) one sums over all integers and applies summation by parts on finite intervals before passing to the limit. Each $\chi_\nu V$ in the gap argument is a pseudofunction by locality, which suffices everywhere smoothness of the gap pieces was used. If $F$ is empty the conclusion follows directly by compactness.

The original distribution $T$ still has bounded Fourier coefficients by using any single point of $E$. Let $F$ be the closed set of points where $T$ is not locally a pseudofunction. Then $F\subseteq E$. If nonempty, it is a countable union of closed subsets on which the partial sums are bounded by a common positive integer, one subset for each integer. By Baire's theorem some open arc $O$ meets $F$ and the partial sums are uniformly bounded on $O\cap F$. Thus all interval sums are uniformly bounded there by subtraction.

Choose a smooth $\eta$ supported compactly in $O$ and equal to one near some point of $O\cap F$. Put $V=\eta T$. On $O\cap F$ the interval bounds carry over to $V$ by convolving with the absolutely summable sequence $\widehat\eta$. Indeed each shift of the coefficients of $T$ merely shifts the interval and contributes a factor of modulus one. Outside $O$, the interval sum of $V$ at $t$ is the pairing of $T$ with

$$
\frac{\eta(s)}{1-e^{i(t-s)}}
\big(e^{ia(t-s)}-e^{i(b+1)(t-s)}\big).
$$

The quotient has uniformly bounded $C^2$ norm by the positive distance between the support of $\eta$ and the complement of $O$. Its Fourier coefficients therefore have uniformly bounded absolute sum, unchanged under integer frequency shifts. The bounded coefficients of $T$ now give the required uniform estimate. The general fact applied to $V$ and $F$ shows that $V$ is a pseudofunction, contradicting the choice of a point of $F$ where $\eta$ is identically one nearby. Thus $F$ is empty, and the same boundary convergence argument applies.

## Sources

* W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory*, arXiv:1809.07200, Problem 5.72, proposed by T. J. Ransford.
* G. R. Allan, A. G. O'Farrell and T. J. Ransford, *A Tauberian theorem arising in operator theory*, Bulletin of the London Mathematical Society 19 (1987), 537–545, DOI 10.1112/blms/19.6.537.
* The problem was identified through *Solved conjectures*, issue 3306, “Ransford’s question on power series bounded on their singular set”. The proof uses the frequency-uniform estimate (1) on the original boundary distribution.

This is a written argument without formal verification or a claim of priority.

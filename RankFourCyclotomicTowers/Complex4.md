# Four zeros in a disk for the conductor-234446 elliptic curve

For $E: y^2+xy=x^3-x^2-79x+289$, the completed complex function $\Lambda(1+z)$ has exactly four zeros counted with multiplicity in $|z|<10^{-110}$, and exactly four in $|z|<0.6$. Both circles are zero-free and there are no zeros between them. Either the order at the center is four, or it is two and the remaining two zeros are simple and form an opposite pair on the real or imaginary $z$-axis. The latter alternative is a mathematical possibility left open by the certificate. The exact status of the conductor-234446 example and the lack of a general method for this second derivative are discussed by Kezuka and Zagier. [Kezuka and Zagier, §4](https://people.mpim-bonn.mpg.de/zagier/files/preprints/BSD_Dichotomy.pdf#page=10).

## A sufficient zero-count test

Put $A(z)=\Lambda(1+z)$ and suppose the root number is positive and two independent rational points are known. Gross–Zagier–Kolyvagin and the functional equation give $A(0)=A'(0)=0$. The Taylor series has real even coefficients $a_j$. If $|A(z)|\le M$ on $|z|=2$, then for any positive radius $\rho<2$ it suffices to check
$$
a_4>\frac{|a_2|}{\rho^2}+
\sum_{j=6,8,\ldots,48}|a_j|\rho^{j-4}+
\frac{M\rho^{46}}{2^{50}(1-(\rho/2)^2)}.
$$
The last term majorizes the even Taylor tail by Cauchy's inequality. On the circle $a_4z^4$ then strictly dominates the rest, so Rouché's theorem gives exactly four zeros inside, with multiplicities. Two successful nested radii enclose the same zeros. Evenness and complex conjugation force every nonreal, non-purely-imaginary zero into a quartet. Once the central double zero is accounted for, only an opposite pair on one of the axes can remain. This criterion works for any elliptic curve meeting its stated hypotheses.

## Analytic enclosures

For the conductor $N$, set $c=2\pi/\sqrt N$, $f(q)=\sum_{n\ge1}b_nq^n$ and $g(u)=e^u f(\exp(-ce^u))$. Then $A(z)=\int_{\mathbb R}g(u)e^{zu}du$. Fricke gives $g(-u)=g(u)$ also on $|\Im u|\le1/2$. The Euler recurrence and Hasse give $|b_n|\le2n$. Let $b=c/2$, $t=e^x$ and take $|z|\le2$. On $u=x\pm i/2$, $x\ge0$, we have $|e^{zu}|\le3t^2$ and $|f(\exp(-ce^u))|\le 2e^{-bt}/(1-e^{-b})^2$. Reflection bounds the other half-line similarly. Using $dx=dt/t$ and $\int_0^\infty t^2e^{-bt}dt=2/b^3$ bounds both contour integrals by $M=100/[b^3(1-e^{-b})^2]$. The same bound applies to $|A(z)|$ on $|z|=2$ by integration on the real line.

Use the bilateral trapezoid sum at step $h=1/200$. Contour shift in Poisson summation bounds its error by $2M/(e^{\pi/h}-1)$. Cut at $U=20$, $T=e^U$. On the real tails $t^3e^{-ct}\le48c^{-3}e^{-ct/2}$. At $t\ge T$ the exponent increases by more than one per step. With the coefficient majorant this gives total omitted trapezoid weight below $1000 c^{-3}e^{-cT/2}$. On the retained nodes truncate the Fourier series after $J\ge\lceil640/(ct)\rceil$ terms, with $J\le J_{\max}=\lceil640/c\rceil+1$. Summing $2n e^{-cnt}$ gives total error at most
$$
2 e^{-640}\left(\frac{J_{\max}+1}{1-e^{-c}}+\frac1{(1-e^{-c})^2}\right)T^3(2U+1).
$$
For the negative nodes use the reflected positive-node Fourier approximation. The program verifies that these three bounds sum to less than $10^{-230}$. Because the approximation error is analytic on $|z|\le2$, its $j$-th Taylor coefficient has absolute value below $10^{-230}/2^j$. The node at zero contributes only to the constant coefficient. Using 940-bit outward arithmetic gives $|a_2|<2.51\cdot10^{-231}$ (or the weaker $10^{-230}$ used in the comparisons) and $689<a_4<690$. The point certificates give the exact constant term. The script verifies the dominance inequality separately at both radii; no hypothesis about the Riemann zeros is used. [Buhler, Gross and Zagier, Mellin normalization](https://people.mpim-bonn.mpg.de/zagier/files/doi/10.2307/2007967/fulltext.pdf), [FLINT interval arithmetic](https://flintlib.org/doc/arb.html).

The two Fourier sign changes on the Fricke half-line have an independent integer certificate. The sign interpolation theorem yields an exact decomposition involving one scalar multiplication by $\Lambda''(1)$. Positive and zero second moments both occur in the transform model with the same stipulated changes of sign and vanishing zeroth moment. This distinguishes an exact test of the number of complex zeros in a neighborhood from an exact test of their multiplicity at the center. The numerical work here consists of a verified Taylor enclosure and two strict complex-analytic comparisons. No priority for the precision or zero count is asserted.


[Replay the certificates](Verification.md).

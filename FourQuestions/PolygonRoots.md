# Positive real roots for polygon face-lattice order polytopes

Let $E_n(t)$ be the ordinary Ehrhart polynomial of the order polytope of the full face lattice of a convex $n$-gon, including its empty and whole faces. Put $\alpha=1/(\pi e)$.

**Theorem.** The largest positive real zero is $(\alpha+o(1))n$. The number of positive real zeros is $(2\alpha+o(1))n$, whether counted with multiplicity or without. In particular positive roots exist for all sufficiently large $n$.

**Context.** [Lundström and Saud Maia Leite, Question 6.5](https://arxiv.org/pdf/2504.05123#page=33) asked about coefficient nonnegativity. That question has already been answered negatively. The 13-gon appears in the Open Problems Catalog, Q3499 (9 October 2026), and M. Patel, *A negative Ehrhart coefficient for the order polytope of a polygon face lattice* (10 October 2026). See also [Bowen Zuo's classification of the coefficient signs](https://doi.org/10.5281/zenodo.24554683). We study the roots. For related results on a different family see [Beck et al., *Coefficients and Roots of Ehrhart Polynomials*](https://arxiv.org/abs/math/0402148).

## A trace and a finite expansion

For integer $t\ge0$, count weakly increasing face labels in $\{0,\ldots,t\}$. If the extreme labels differ by $q-1$, shift to labels from 1 to $q$ and reverse the numbering of vertex labels. The common edge of adjacent vertices numbered $i,j$ has $\min(i,j)$ choices. With $K_q=(\min(i,j))_{1\le i,j\le q}$ the cycle therefore gives the familiar trace formula

$$
C_n(q)=\operatorname{tr}(K_q^n),\qquad
E_n(t)=\sum_{q=1}^{t+1}(t+2-q)C_n(q).
$$

Write $\theta=\arcsin(\sqrt z/2)$ and $c_k=[u^{2k}](-\log\cos u)$. We have

$$
\det(I-zK_q)=\frac{\cos((2q+1)\theta)}{\cos\theta}.
$$

Indeed $K_q=LL^\top$ for the unit lower triangular matrix of ones on and below the diagonal. Thus its determinant is 1 and its inverse is tridiagonal with diagonal $2,\ldots,2,1$ and adjacent entries $-1$. Expansion of $\det(K_q^{-1}-zI)$ gives initial values $1,1-z$ and recurrence $D_q=(2-z)D_{q-1}-D_{q-2}$, as does the cosine quotient.

Taking the negative logarithm and extracting $z^n$ gives the polynomial continuation

$$
C_n(q)=n\sum_{k=1}^n c_k ((2q+1)^{2k}-1)[z^n]\theta^{2k}.
$$

Summing in $q$ gives

$$
E_n(t)=\sum_{k=1}^n w_{nk}[x^{2k}]H_t(x),\qquad
w_{nk}=n c_k(2k)![z^n]\theta^{2k},
$$

$$
H_t(x)=\frac{\cosh((2t+5)x)-\cosh x}{4\sinh^2x}
-\frac{(t+2)(t+3)}2\cosh x.
$$

Indeed for integer $t\ge0$ this is the weighted sum with weights $t+2-q$ of $\cosh((2q+1)x)-\cosh x$ over $0\le q\le t+1$. This follows by taking the second difference in $t$ and using the zero values at $-1,-2$. Each Taylor coefficient is polynomial in $t$, giving the identity for complex $t$. In particular

$$
E_n(t)-2E_n(t-1)+E_n(t-2)=C_n(t+1).
$$

## Concentration of the weights

Put $A_n=(2n)!/\pi^{4n}$ and $b_{nk}=w_{nk}\pi^{-2k}/A_n$. For an absolute constant $B$ and $d=n-k$,

$$
b_{nn}=1+O(9^{-n}),\qquad 0\le b_{nk}\le B\frac{(B/n)^d}{d!}.
$$

To see this, Euler's product for cosine gives $c_k=(4/\pi^2)^k s_k/k$ where $s_k=\sum_{j\ge0}(2j+1)^{-2k}=1+O(9^{-k})$. Lagrange inversion applied to $\sqrt z/2=\sin\theta$ yields

$$
[z^n]\theta^{2k}=4^{-n}\frac{k}{n}[u^{2d}](u/\sin u)^{2n}.
$$

By analyticity at zero the absolute coefficients of $u/\sin u$ are majorized by those of $(1-Cu^2)^{-1}$ for some $C$. The last extraction is at most $C^d\binom{2n+d-1}{d}\le(3Cn)^d/d!$ in absolute value. Also $(2k)!/(2n)!\le(e/(2n))^{2d}$ since the last $2d$ factors have geometric mean at least that of all $2n$. Combining these estimates gives the stated bounds, with positivity from the arcsine series.

## The oscillation in the interior

Write $P_n(t)=(-1)^n E_n(t)/(n A_n)$. Uniformly for integers $0\le m\le(\alpha-\eta)n$ with any fixed $0<\eta<\alpha$, and for $z$ in a fixed compact subset of $\mathbb C$, we claim

$$
P_n(m+z)=F_{m/n}(z)+o(1),\qquad
F_s(z)=-\frac{1-\cos(2\pi z)}{\pi^2}+\frac{s}{\pi}\sin(2\pi z).
$$

Here are details including the estimates near the ends of this range. The apparent singularity of $H_t$ at zero is removable. Within $|x|<e\pi$ its poles can only be at $a=\pm i\pi,\pm2i\pi$. At $a=i\pi$ the principal part is

$$
\frac{1-\cos(2\pi t)}{4(x-a)^2}
-\frac{i(2t+5)\sin(2\pi t)}{4(x-a)}.
$$

At $-i\pi$ the simple coefficient changes sign. The contribution of this pair to $\pi^{2k}[x^{2k}]H_t$ is exactly

$$
(-1)^k\left(-\frac{(2k+1)(1-\cos(2\pi t))}{2\pi^2}
+\frac{(2t+5)\sin(2\pi t)}{2\pi}\right).
$$

At either pair of poles the double and simple coefficients are bounded by $O(e^{4\pi|\Im t|})$ and $O((1+|t|)e^{4\pi|\Im t|})$, respectively, by expanding the numerator. Thus the second pair contributes at most $O((k+1+|t|)4^{-k}e^{4\pi|\Im t|})$. After subtracting all four principal parts, Cauchy's estimate on $|x|=e\pi$ bounds the remaining scaled coefficient by

$$
O\left((1+|t|)^2\exp(2e\pi|t|-2k)\right).
$$

This uses the fixed positive minimum of $|\sinh x|$ on that circle and $4\pi<2e\pi$.

For each fixed $a>1$ we have $\sum_k b_{nk}a^{-k}=O(a^{-n})$ by the factorial bound. Thus in the claimed range the second pair and the remainder are exponentially small after summation. In the first pair the terms $k<n$ contribute $O(1/n)$ after the division by $n$, since $\sum_{k<n} b_{nk}=O(1/n)$. The term $k=n$ proves the claim.

## Two real roots per interior period

Fix $0<\eta<\alpha/10$. For $\eta n\le m\le(\alpha-\eta)n$ consider the rectangle $|\Re z|\le1/2$, $|\Im z|\le1$. Factoring $F_s$ gives

$$
F_s(z)=\frac2{\pi^2}\sin(\pi z)
\left(\pi s\cos(\pi z)-\sin(\pi z)\right).
$$

Its only zeros there are 0 and $\arctan(\pi s)/\pi$, both simple. For $s\in[\eta,\alpha-\eta]$ these stay uniformly separated from each other and the boundary. By compactness and Rouché's theorem on the rectangle and on disjoint small circles around the two zeros, $P_n(m+z)$ has exactly one zero near each and none else inside, with no boundary zeros. Both are real by conjugation. Thus the interior intervals supply $2(\alpha-2\eta)n+O(1)$ distinct positive roots.

## The far tail and the two end regions

For real $q\ge1$, keeping $k=n$ in the positive expansion of $C_n$ gives

$$
C_n(q)\ge\pi^{-2n}((2q+1)^{2n}-1)\ge(2q/\pi)^{2n}.
$$

Write $t=m+\tau$ with integer $m\ge2$ and $0\le\tau<1$. Summing the second difference gives

$$
E_n(t)=E_n(\tau)+m(E_n(\tau+1)-E_n(\tau))
+\sum_{j=2}^m(m+1-j)C_n(\tau+j+1).
$$

The first two terms together are $O((1+m)nA_n)$ by the compact estimate at $m=0$. The last summand alone is at least $(2m/\pi)^{2n}$. By Stirling's formula this dominates uniformly for $m\ge(\alpha+\eta/2)n$, since $m^{2n}/(1+m)$ increases and $\pi e(\alpha+\eta/2)>1$. Hence no real zeros occur for $t\ge(\alpha+\eta)n$ for large $n$.

It remains to bound the zeros in $[0,\eta n+1]$ and $[(\alpha-\eta)n-1,(\alpha+\eta)n]$. Take the half-integers nearest $2\eta n$ and $(\alpha-2\eta)n$ as centers, respectively. The discs of radius $4\eta n$ cover the corresponding intervals for large $n$. At both centers $|P_n|$ is bounded below by a positive constant since $F_s(1/2)=-2/\pi^2$. On the enlarged discs of radius $8\eta n$ we have

$$
|t|\le(\alpha+6\eta)n+1,\qquad |\Im t|\le8\eta n.
$$

The same principal-part and Cauchy bounds, summed with the weights as above, give $|P_n(t)|\le C n^2\exp(C\eta n)$ there with absolute $C$, using $2e\pi\alpha=2$. Jensen's formula therefore bounds the zero count in each smaller disc by $O(\eta n+\log n)$ with an absolute implied constant, since each such zero contributes at least $\ln 2$ at the larger radius.

Dividing by $n$ and then letting $\eta$ tend to zero proves both counting assertions. The rightmost interior interval and the far-tail estimate give the asserted largest root.

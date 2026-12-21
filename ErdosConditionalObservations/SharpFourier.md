# Sharp Fourier decay for translation sets at variable dimension

Consider independent starts $Z_j$ uniform on $[0,1]$, deterministic lengths $0<\ell_j<1$ with $\sum_j\ell_j<1$, and
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j).
$$
For a nonempty compact $K\subset[-1,1]$ of upper box dimension zero put
$$
 \begin{aligned}
 X(K)&=\{x\in[0,1]:x+K\subset E\},\\
 W(K,r)&=|K+[0,r]|,\qquad d_j=\log_2(1/\ell_j),\\
 L_K(n)&=(\log 2)^{-1}\sum_{d_j\le n}W(K,\ell_j),\\
 h_K(D)&=\inf_{n\ge D}\{n-L_K(n)\},\qquad
 \lambda(K)=\limsup_n L_K(n)/n.
 \end{aligned}
$$
Use integer $n,D$, and let $N(K,r)$ be the least number of length-$r$ intervals covering $K$. The following strengthens [Exact dimensions of translation sets](TranslationDimensions.md) by constructing measures with a sharp Fourier bound. The key addition to [Uniform Salem sets](UniformSalem.md) is a conditional variance estimate using total surviving mass together with oscillation on a single new deletion.

**Theorem.** Almost surely the following holds simultaneously for all nonempty compact $A\subset[-1,1]$ of upper box dimension zero, including those selected after the random starts. Suppose some $0<u\le1$ satisfies
$$
 \frac{n-L_{uA}(n)}{\log n+\log N(uA,2^{-n})}\longrightarrow+\infty. \tag{1}
$$
Then there exists $t_0>0$ such that for every $0<|t|\le t_0$, writing $K=tA$, the set $X(K)$ supports a probability $\mu$ with
$$
 \sup_{|\xi|\ge2^D}|\widehat\mu(\xi)|
       \le 2^{-(1/2-o(1))h_K(D)}\qquad(D\to\infty). \tag{2}
$$
Here $\widehat\mu(\xi)=\int e^{-2\pi i\xi x}\,d\mu(x)$. Consequently $X(K)$ is a Salem set of dimension $1-\lambda(K)$. Even at dimension zero it carries a probability with Fourier transform tending to zero, with a rate specified by (2).

When $\lambda(K)>0$, the exponent in (2) is sharp in the sense that no probability on $X(K)$ can satisfy the same inequality with $1/2+\varepsilon$ for any fixed $\varepsilon>0$ and all sufficiently large $D$.

## 1. Review of the construction

We use the lower construction and concentration conclusions in Sections 2 and 4 of [Exact dimensions of translation sets](TranslationDimensions.md), keeping all rounded sets finite. For each integer $n\ge N\ge10$ put $\delta_n=2^{-n}/n^2$. Approximate $K$ by grid sets $K_n\subset[-1,1]$ at Hausdorff distance at most $\delta_n$, with $\#K_n\le C n^2 N(K,2^{-n})$. For the simultaneous estimates consider all strings of nonempty such grid sets satisfying $\#K_n\le2^{n/4}$, recording $m_n=\max_{N\le l\le n}\#K_l$. The number of strings through level $n$ with $m_n=m$ is at most $\exp(Cn^2m)$ for each $N$. Level $n$ comprises the holes with $n-1<d_j\le n$. Within each level use a fixed deterministic order.

At each step of level $n$ require $x+K_n$ to avoid the open interval $(Z_j-\delta_n,Z_j+\ell_j+\delta_n)$. Let
$$
 w_j=W(K_n,\ell_j+2\delta_n),\qquad
 A_n=(\log2)^{-1}\sum_{N-1<d_j\le n} w_j .
$$
At this step the failure probability $p_j(x)$ is at most $w_j$, as is the length of the failed set for any fixed start. We have
$$
 w_j\le3m_n2^{-n}<1/2,\qquad
 \sum_{j\text{ in level }n}w_j^2\le9m_n^2 2^{-n}.
$$

Start with length on the closed set $I_N$ remaining after the finitely many earlier holes and endpoints are given common margins $\sigma_N>0$ small enough to leave mass at least $(1-\sum_j\ell_j)/2$. At each step multiply the current density by the passing indicator divided by $1-p_j(x)$. Within level $n$, the inverse survival product, the product of all these normalizing factors through the current step, is at most $C 2^{A_n}$ from the square sum bound. The measures after completed levels are denoted by $\mu_n$.

By the cited construction, almost surely for every $A,u$ as in (1) one can take $N$ sufficiently large and set $t_0=\min(u,\sigma_N)$. At every $0<|t|\le t_0$ the corresponding string then has the following properties.
* All completed masses are bounded above by a fixed constant less than ten and bounded below by a positive constant. Every weak limit is supported on $X(K)$.
* We have $A_n=L_K(n)+O(1)$, $m_n\le Cn^2 N(K,2^{-n})$, and $K$ satisfies (1) with $u=1$ in place of $uA$.

The mass upper bound follows also directly from estimate (8) there with $B_n\le1$ by increasing $N$.

## 2. Two estimates for a single Fourier difference

Almost surely at all large levels $n$, every interval of length $10\cdot 2^{-n}$ in $[-10,10]$ contains at most $n^2$ starts through that level and at most $n^2$ right endpoints. Indeed there are at most $2^n$ holes through level $n$. Cover the possible intervals by $O(2^n)$ grid intervals of length $12\cdot2^{-n}$. For each, the expected exponential of either count is bounded by an absolute constant by independence and uniformity. The union bound gives summable tails.

Fix a past satisfying the two count bounds at level $n$. For a Fourier frequency $\xi$, write
$$
 R=|\xi|,\qquad \tau_n(R)=\min(1,2^n/R)
$$
with $\tau_n(0)=1$. Consider the martingale increment $\Delta$ for the Fourier transform at one step of level $n$. Then
$$
        |\Delta|\le C n^4 m_n^3 2^{A_n-n}\tau_n(R). \tag{3}
$$
To see this, first note that $p_j$ is Lipschitz with constant at most $2m_n$, by translating a union of at most $m_n$ intervals against uniform length on $[0,1]$. Hence the logarithm of the inverse survival product through this step is Lipschitz with constant at most $C m_n2^n$, by summing over all steps and using $p_j<1/2$. The product itself therefore has Lipschitz constant at most $C m_n2^{A_n+n}$.

For any proposed next start the deleted set is a union of at most $m_n$ intervals of length at most $3\cdot2^{-n}$. In one such interval meeting $[0,1]$ the number of previous boundaries is $O(n^3m_n)$. Indeed at each previous level, and the current one so far, each rounded pattern point and side has a fixed offset from a start or right endpoint, giving at most $n^2$ boundaries by the count bounds. The initial margins obey the same argument.

Integrate the Fourier phase against the inverse survival product on the deleted set intersected with the previous passing set. Its length at most $3m_n 2^{-n}$ gives the first bound in (3). For $R>0$, integration by parts on $O(n^3m_n^2)$ intervals gives the second from the product supremum times the interval count plus its Lipschitz bound times the length, all divided by $2\pi R$ up to an absolute factor. The normalizing factor is determined by the past, so the increment is a difference between the negative of this integral and its conditional average. This proves (3).

For a second estimate let $M$ be the current mass just before the step. Then
$$
             \mathbb E(|\Delta|\mid\text{past})\le 2w_j M. \tag{4}
$$
Indeed at each $x$ the expected absolute change of the normalized Bernoulli multiplier from one is $2p_j(x)$. Integrate against the previous measure. Thus in the conditional variance one can save a factor comparable to the current density bound by combining (3) with (4).

## 3. Simultaneous concentration

For a string through $n$ put
$$
   T_n=n^{10}m_n^4\,2^{(A_n-n)/2}.
$$
Consider all strings with $T_n\le1$. Within the level, stop before taking a step if either count condition on the revealed past fails or if current mass exceeds $12$. Then by (3), (4) and $\sum_{j\text{ in level }n}w_j\le3m_n$, the maximum increment and the sum of conditional variances are both bounded by
$$
                  C n^4 m_n^4 2^{A_n-n}\tau_n(R).
$$
The exponential martingale estimate used in Section 2 of [Exact dimensions](TranslationDimensions.md), applied to real and imaginary parts, bounds the probability of exceeding $T_n\sqrt{\tau_n(R)}$ at any specified partial sum by $4\exp(-c n^{16}m_n^4)$. Indeed for an increment bound $L$ and summed variance bound $V$ the exponent can be taken $-c r^2/(V+Lr)$ at threshold $r\le1$.

Take a union bound over all starting levels $10\le N\le n$, all such strings by the count above, all partial sums within the level, and all frequencies on a mesh of spacing $2^{-6n}$ through $|\xi|\le2^{5n}$, including zero. The bound is summable. Consequently almost surely for all sufficiently large $n$, every considered string beginning the level with mass less than ten actually avoids stopping, since count conditions hold and the bound at zero controls all partial masses. The Fourier estimates then extend off the mesh since masses at most twelve on $[0,1]$ give a uniform Lipschitz bound, whereas $T_n\sqrt{\tau_n(R)}\ge2^{-5n/2}$. Hence
$$
       |\widehat{\mu_n}(\xi)-\widehat{\mu_{n-1}}(\xi)|
        \le C T_n\sqrt{\tau_n(R)}
            \qquad(R\le2^{5n}). \tag{5}
$$

## 4. Summing across scales

Work on the common probability-one event. For a string from Section 1 associated to $K=tA$, write $g_n=n-L_K(n)$. By (1) and the estimates there,
$$
      g_n\to\infty,\qquad
      \log(nm_n)=o(g_n),\qquad
      T_n=2^{-g_n/2+o(g_n)} .
$$
Thus (5) applies at all sufficiently large levels. The bound
$$
 \sum_{n\ge D} T_n\le2^{-(1/2-o(1))h_K(D)}
 \tag{6}
$$
follows by reserving a factor $n^{-2}$ from each term, using $\log n=o(g_n)$, then bounding the rest by the supremum.

For large $R=|\xi|$ let $D=\lfloor\log_2 R\rfloor$ and $l=\lceil (D+1)/5\rceil$. The global variation bound for $\mu_l$ gives
$$
 |\widehat{\mu_l}(\xi)|
 \le C m_l2^{A_l+l}/R\le 2^{-3D/5+o(D)} .
$$
Indeed there are $O(m_l 2^l)$ endpoints through level $l$ and the Lipschitz bound for the product is as in Section 2. We used $A_l\le l+O(1)$ and $\log m_l=o(l)$. For $l<n\le D$, monotonicity of $A_n$ and $m_n$ gives
$$
 T_n\sqrt{\tau_n(R)}
 \le D^{10}m_D^4\,2^{(A_D-D)/2}=T_D.
$$
Summing these terms costs at most $D T_D$, again at most $2^{-(1/2-o(1))h_K(D)}$. Combining with (6), passing to a weak limit and normalizing proves (2) since $h_K$ is nondecreasing with $h_K(D)\le D$. By the cited dimension theorem $\dim_H X(K)=1-\lambda(K)=\liminf_D h_K(D)/D$, giving the Salem assertion.

## 5. Sharpness

When $0<\lambda(K)<1$, any improvement by a fixed positive amount in the exponent of (2) would make the Fourier dimension strictly greater than the Hausdorff dimension, impossible by the Fourier energy formula. Suppose $\lambda(K)=1$. Then there are arbitrarily large $D$ at which $h_K(D)/D$ takes a running minimum starting at a fixed sufficiently late index. Along a sequence of these records $h_K(D)=o(D)$ and $h_K(D)\to\infty$. In particular
$$
                 h_K(k)\ge h_K(D)/2
                 \quad(D/2\le k\le D).
$$

Suppose a probability $\nu$ on $X(K)$ had the improved exponent $1/2+\varepsilon$. It is useful here that $h_K$ increases by at most one in a step. Indeed the future infimum can rise only when the current value is minimal, and $g_{k+1}\le g_k+1$. Hence $k-h_K(k)\le D-h_K(D)$ for $k\le D$. Integrating the proposed Fourier bound on dyadic shells gives
$$
 \int_{-2^D}^{2^D}|\widehat\nu(\xi)|^2\,d\xi
 \le C 2^{D/2}+C D\,2^{D-(1+\varepsilon)h_K(D)} .
$$
The first term covers frequencies below $2^{\lceil D/2\rceil}$ in magnitude.

On the other hand weighting the integral by $(1-2^{-D}|\xi|)_+$ gives the double integral of the nonnegative kernel
$$
          2^D\left(\frac{\sin(\pi 2^D(x-y))}
           {\pi 2^D(x-y)}\right)^2
$$
against $\nu$ twice. This is bounded below by $c\,2^D/N(X(K),2^{-D})$, by splitting each covering interval in half, assigning overlaps disjointly, and summing the squares of the resulting masses. By the cover count (3) in [Exact dimensions](TranslationDimensions.md), the lower bound is $2^{D-(1+o(1))h_K(D)}$. This contradicts the preceding upper bound since $\log D=o(h_K(D))$ by (1).

In particular, for the critical family in Section 5 there with $n_{j+1}=n_j^4$, the translation sets at every sufficiently small nonzero dilation have dimension zero but support a probability with
$$
            \sup_{|\xi|\ge2^{n_j}}|\widehat\mu(\xi)|
               \le 2^{-(1/2-o(1))\sqrt{n_j}} .
$$
For this example the contradiction to a uniform profile improvement can be witnessed by the integrals at those levels. Indeed $h_K(k)\sim\sqrt{n_j}$ for $n_j/2\le k\le n_j$, since the cumulative cost before $n_j$ is $O(n_j^{1/4})$ and the future minima after $n_j$ are larger. Thus the same shell comparison, using $h_K(k)\sim h_K(n_j)$ on this entire range and the proposed improved bound on all these shells, proves sharpness of the profile (2). $\square$

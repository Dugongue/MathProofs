# From graded approximation to weak Schatten bounds

Ábel Czupor proves the scalar homogeneous Arveson–Douglas conjecture for proper homogeneous ideals of a complex polynomial ring, including nonradical ideals. The compressed-coordinate commutators on the orthogonal complement of the closure of the original ideal have $p$-summable singular values for $p>\dim_{\mathbb C}Z(I)$. Czupor's Lean development gives a commutator block norm of order $1/(n+1)$ in grade $n$ and polynomial growth of the cumulative ranks. The following approximation-number argument is a prose consequence of those estimates. [Czupor, Gaussian polynomial division and essential normality of homogeneous Drury–Arveson quotients](https://czupor.me/research/arveson-douglas/)

**Lemma.** Let $T$ be a bounded operator between Hilbert spaces and suppose that for each integer $N\ge0$ there is an operator $T_N$ of rank at most $B(N+1)^r$ with $\|T-T_N\|\le D/(N+1)$, where $B>0,\ D\ge0,\ r>0$. Then $T$ is compact, its singular values are $O(m^{-1/r})$, and $T$ belongs to every Schatten class $S_p$ for $p>r$.

The norm limit of the $T_N$ is compact. With the convention $a_m(T)=\inf_{\operatorname{rank}F\le m}\|T-F\|$, the singular value with index $m+1$ is $a_m(T)$. For integral $m\ge B$, choose $N+1=\lfloor(m/B)^{1/r}\rfloor$. Then $\operatorname{rank}T_N\le m$ and $\lfloor(m/B)^{1/r}\rfloor\ge (m/B)^{1/r}/2$, so
$$
a_m(T)\le \|T-T_N\|\le 2D(B/m)^{1/r}.
$$
Summing the $p$-th powers is then a convergent $p/r$-series for $p>r$.

For the homogeneous quotient, $T_N$ is the truncation of the commutator to the first $N$ degrees. Its rank is bounded by the sum of their dimensions, and the operator norm of the tail is the supremum of the remaining block norms. Czupor's growth estimate supplies exponent $r=\dim_{\mathbb C}Z(I)$. When $r=0$, bounded cumulative dimensions imply that the graded quotient is finite-dimensional. When $r>0$, the lemma gives membership in the weak Schatten class $S_{r,\infty}$. This endpoint is also stated for finite multiplicity in the two companion preprints. [Czupor’s truncation bound](https://github.com/AbelCz/arveson-douglas/blob/ed7257273b9ce9a30eddda1c9d6fe812cccde6bc/AD470/FinalEndpoint.lean#L588-L602) · [Czupor’s rank bound](https://github.com/AbelCz/arveson-douglas/blob/ed7257273b9ce9a30eddda1c9d6fe812cccde6bc/AD470/FinalEndpoint.lean#L1140-L1147) · [Bruce–Dor-On](https://arxiv.org/abs/2611.37464v1) · [Ding–Fang–Tang](https://arxiv.org/abs/2611.41335v1)

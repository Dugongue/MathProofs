# A critical covering bound from short power sums

Fix $0<a<1$. There is a compact $K\subset[0,1]$ of measure arbitrarily close to one such that
$$
 |K\triangle(K+y)|=O(|y|^a)
$$
and for every bounded nonempty real set $T$,
$$
 |\{x:x+T\subset K\}|>0\quad\Longrightarrow\quad
 \lim_{r\downarrow0}r^a N(T,r)=0,
$$
where $N(T,r)$ is the minimum number of intervals of length $r$ covering $T$.

Thus a positive limsup at the critical exponent suffices for zero translation measure at **every** nonzero dilation, simultaneously for all patterns. In the opposite direction **every** compact host of positive measure satisfying the displayed modulus admits positive translation measure for all sufficiently small dilations when
$$
 \sum_{j\ge1}2^{-aj} N(T,2^{-j})<\infty.
$$
In particular the power threshold is sharp. The [covering series theorem](CoveringSeries.md) gives an exact summability threshold for specially constructed hosts when $a<1/2$. The method here covers the entire exponent range and uses [Andersson, Lemma 1](https://arxiv.org/pdf/0706.4131#page=3), based on Katz's character sum estimate.

## The universal inclusion

Translate $T$ to include zero. Build nested finite nets by retaining the previous points and extending to maximal $2^{-j}$-separated subsets of $T$. They have size at most $2N(T,2^{-j})$. Start with zero alone at a sufficiently coarse scale. Each newly added point has a parent within the previous mesh. To impose $x+tu\in K$ at a new point $u$, when already imposed at its parent, costs at most $C|t|^a2^{-a(j-1)}$ by the modulus. Sum these bounds. The union of the nets is dense in $T$, so closedness gives all tests and the total loss tends to zero.

## The construction

Use dyadic radii $r=2^{-j}$ for all sufficiently large $j$. Take a power of two $q$ in $[r^{a-1},2r^{a-1}]$. Fix an integer $h\ge2$ with $h(1-a)>3$. By the cited lemma there is a probability $\mu_j$ equally distributed on a list of $q$ points of the unit circle $\mathbb R/\mathbb Z$ with
$$
 |\widehat\mu_j(k)|\le(h-1)/\sqrt q,\qquad 1\le |k|\le q^h-2.
$$
Delete open radius-$2r$ arcs around these points, periodically restricted to the unit interval. The total length is bounded by a constant times the tail sum of $2^{-aj}$, giving the measure requirement. The symmetric difference at shift $y$ is at most
$$
 2|y|+C\sum_j 2^{(1-a)j}\min(2^{-j},|y|)=O(|y|^a)
$$
near zero, by splitting at $2^{-j}\approx |y|$.

Take a smooth probability density supported in $(-1,1)$ and convolve $\mu_j$ with its periodic rescaling to radius $r$, obtaining $f_j$. Then
$$
 \widehat f_j(0)=1,\qquad \sup_{k\ne0}|\widehat f_j(k)|\le C_h/\sqrt q.
$$
Above the stated range this follows by integration by parts giving $O(1/(r |k|))$. The density vanishes within distance $r/2$ of every point of $K$.

Suppose the translations have positive measure. Modulo one, take their image $F$ of positive length and let $b=1_F$. Put $H_j(s)=\int b(x) f_j(x+s)\,dx$ on the circle. On the radius-$r/2$ neighborhood of $T$ modulo one this function is zero. By Parseval, removing the frequencies $|k|\le M$ leaves squared norm at most
$$
 C_h^2 q^{-1}\sum_{|k|>M}|\widehat b(k)|^2.
$$
For fixed $M$ the removed part converges uniformly to $|F|$. Thus the neighborhood has length $o(1/q)$, by first taking the upper limit of $q$ times its length and then sending $M$ to infinity. The diameter of $T$ is at most one, so this neighborhood has length at least $c r N(T,r)$ by a separated net and bounded multiplicity under reduction modulo one. This proves the claimed limit along dyadic radii and hence all radii by monotonicity.

No conclusion about the absence of a single exceptional translate follows.

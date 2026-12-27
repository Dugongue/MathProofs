# Three-term progressions among frozen bands

The band-side question in [2, Proposition 4] asks whether one can choose a set of keys meeting all the required slow progressions while avoiding a three-term arithmetic progression of bands in each box. We prove that this is impossible, even if hitting is required only on constant-label blocks of the simplest step. We do not assume flatness of the band weights. The proof combines the shifted squares of [1] with a second moment over two free digits.

## Setting and result

Let $k$ tend to infinity, $D\ge3$, $q\ge2$ and $\lambda\ge1$ be integers with $\gcd(q,\lambda)=1$. Suppose $D\le k^{O(1)}$, $k^\epsilon\le\log q\le k^{O(1)}$ for a fixed $\epsilon>0$, and $\log\lambda=o(\log q)$. For $n$ modulo $N=q^D$ take coordinates

$$
x_i(n)=n/q^i\bmod 1,\qquad
y_i(n)=\lambda n/q^i\bmod 1,\qquad 1\le i\le D.
$$

Use the centered representatives $\widetilde y_i\in[-1/2,1/2)$. The full label records the interval of each $x_i$ in a partition $U$ and each $y_i$ in a partition $V$. The key consists of the $V$-box $B(n)$ and the band

$$
F(n)=\left\lfloor \sum_{i=1}^D (q\widetilde y_i(n))^2\right\rfloor .
$$

Allow coordinate-dependent partitions into half-open intervals, with at most $M\le k^{O(1)}$ intervals per $V$ coordinate and at most $q^{o(1)}$ per $U$ coordinate. Write $X_B$ for the set of integers $t$ with $(B,t)$ selected.

**Theorem.** Suppose every constant-label block of the form

$$
r+q^{D-1}(m+j),\qquad 0\le j<k,\qquad
0\le r<q^{D-1},\quad 0\le m\le q-k
$$

has a selected key. Then, for all sufficiently large $k$, some $X_B$ contains a nonconstant three-term arithmetic progression. In fact the bands in this progression are all realized in $B$ with $\widetilde y_D\in[1/5,3/10]$.

The hypotheses include the meshes of [1,2]. There are $k^2\lambda$ intervals in $U$ and $2\lceil k^2\log(1+q^{D+1}/2)\rceil$ in $V$. For the parameters $D=\lceil k^a\rceil$ with fixed $0<a<1/2$, $\log q\asymp k^{1-a}\log k$, the bound $\log\lambda=O(D\log^2 k)$ suffices. The hitting half of condition (I) in [2] covers every such block since it uses a single full label. Thus a per-box progression-free band rule cannot meet (I). The separate problem of improving the van der Waerden exponent remains open here.

## Two independent digits

Let $I$ consist of the integers in $[q/5,q/4]$. For each $u\in I$ choose the unique $0\le r<q^{D-1}$ such that $\lambda r\equiv u\bmod q^{D-1}$. As $m$ runs from $0$ to $q-1$, define $v$ by

$$
\lambda(r+q^{D-1}m)\equiv u+q^{D-1}v\pmod {q^D},\qquad 0\le v<q .
$$

The map from $m$ to $v$ is a permutation with step $\lambda$ modulo $q$. Keep only $v\in I$. All the resulting $y$ coordinates already lie in $[0,1/2)$, with

$$
q\widetilde y_i=u/q^{i-1}\quad (i<D),\qquad
q\widetilde y_D=v+u/q^{D-1}.
$$

Thus $F=u^2+v^2$ exactly, as in [1, Lemma 2]. Indeed the error before flooring is

$$
u^2\sum_{h=1}^{D-1}q^{-2h}+2uv/q^{D-1}
\le \frac{q^2}{16(q^2-1)}+\frac18<1.
$$

For fixed $u$ the coordinates with $i<D$ are constant. The last $x$ coordinate increases without wrapping on $0\le m<q$. The sequence of $v$ splits into at most $\lambda+1$ increasing runs for large $k$, so restricting to $v\in I$ and a constant last $V$ interval costs at most $(\lambda+1)M$ runs in total. Refining by the last $U$ interval gives at most $q^{o(1)}$ runs. Split each into disjoint consecutive blocks of length $k$, losing at most $k q^{o(1)}=o(q)$ points. The hitting hypothesis selects at least a constant times $q/k$ points per $u$. Thus at least a constant times $q^2/k$ pairs $(u,v)$ are selected.

The number of $V$-boxes on all these pairs is at most $(1+(D-1)M)M$. Indeed, as $u$ increases, the first $D-1$ coordinates move monotonically through their partitions, and the last coordinate has at most $M$ choices. Consequently there is one box $B$ containing at least $q^2/k^{O(1)}$ selected pairs.

## Collisions of bands

Write $r(s)$ for the number of pairs in $I^2$ with $u^2+v^2=s$. We have

$$
\sum_s r(s)^2\ll q^2\log q .
$$

To see this, compare $(u,v)$ with $(u',v')$ of the same norm. There are $O(q^2)$ identical pairs. Otherwise interchange the pairs if necessary so that $u>u'$ and $v'>v$. Then

$$
(u-u')(u+u')=(v'-v)(v'+v).
$$

Write $u-u'=ga$ and $v'-v=gb$ with $a,b$ coprime and positive. The sums are $u+u'=hb$ and $v'+v=ha$ for an integer $h>0$. For fixed $a,b$, both $g,h$ are at most $2q/\max(a,b)$, and the four parameters determine the original pairs. Summing over $a,b$ with $\max(a,b)=m\le q$ gives $O(q^2/m)$ for each $m$, proving the estimate.

Cauchy–Schwarz now gives at least $q^2/k^{O(1)}$ distinct selected bands in $B$, since $\log q$ is polynomially bounded in $k$. All lie in $[1,q^2]$. By the Bloom–Sisask form of the Kelley–Meka theorem [3], a subset of this interval with no nonconstant three-term arithmetic progression has size at most

$$
q^2\exp(-c(\log(q^2))^{1/9})
$$

for an absolute $c>0$ and large $q$. As $\log q\ge k^\epsilon$, this is smaller than $q^2/k^C$ for every fixed $C$ and sufficiently large $k$. This contradiction proves the theorem.

## References

The first two notes are contributions to Rohan Arun's *van-der-waerden-refinement*, using the construction of OpenAI, *Quantitative Superexponential Bounds for van der Waerden Numbers*.

1. ChaloupeMusic, *Structured flips on single-label progressions: what a frozen key set must hit*, contribution 16, revision 86e44227898e6ec02119fa331f386db431129386, Lemma 2.
2. ChaloupeMusic, *AP-free frozen key sets cannot carry door 1*, contribution 20, revision 00375ff2fa7fe84dbae4afb37244d5d55374e157, Proposition 4.
3. T. F. Bloom and O. Sisask, *An improvement to the Kelley-Meka bounds on three-term arithmetic progressions*, arXiv:2309.02353.

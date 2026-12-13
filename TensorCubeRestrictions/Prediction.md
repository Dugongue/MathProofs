# From one incidence prediction to unmarked tensor comparison

**Research draft for review.** This reduction over every fixed finite field gives a weak prediction target for [Li et al., Problem 1.5](https://arxiv.org/pdf/2604.00591#page=14). It does not construct a predictor with the required advantage.

Let $k=\mathbb F_q$, $G=\mathrm{GL}_n(k)^3$ and let $G$ act on trilinear forms by inverse substitution. Thus $B=gA$ means $B(g_1x,g_2y,g_3z)=A(x,y,z)$. Define
$$
 b(g)={\bf1}[(g_1)_{11}=0],\qquad
 p_0=\frac{q^{n-1}-1}{q^n-1}.
$$
A test $P$ sees only two presented cubes and returns a bit, in worst-case time $T$. Random coins are allowed. For independent uniform $h,k'\in G$ define
$$
 \Delta(A)=\mathbb E\big[P(hA,k'A)(b(k'h^{-1})-p_0)\big].
$$
Average also over coins. This number depends only on the orbit. It is meaningful even when many maps relate the inputs. Its normalization avoids the trivial advantage of the majority bit. On a uniform source the mean correlation is exactly the correlation in the experiment presenting $A,gA$ with uniform $g$ hidden.

## 1. Consequences

Fix a known $\delta=\delta(n)>0$ with $1/\delta=q^{o(n)}$. Use [Cubes](../TensorMeanTime/Cubes.md), abbreviated C.

**Uniform decoding.** Outside an invariant set of source probability at most $O_q(q^{-3n})$, every source with $|\Delta(A)|\ge\delta$ admits randomized comparison against every target in time
$$
                 \operatorname{poly}_q(n,1/\delta)\,(T+q^{O(\sqrt n)}).
                 \tag{1}
$$
Every yes answer includes a checked isomorphism. The error probability on the indicated sources is at most $q^{-10n^3}$ for each pair, even for full listing. No advice is used.

In particular $|\mathbb E_A\Delta(A)|\ge2\delta$ guarantees a source fraction at least $\delta$ above threshold. This is a constant fraction for constant $\delta$. For shrinking $\delta$ one may instead assume that $|\Delta|\ge\delta$ on a constant fraction of sources. Either form with constant coverage and $T=q^{o(n)}$ suffices for the randomized source-fraction objective.

**Exact comparison with advice.** Set $\eta=\Pr_A(|\Delta(A)|<\delta)$. There is a deterministic algorithm with $\operatorname{poly}_q(n,1/\delta,T)$ bits of advice depending only on dimension and the test, correct on every pair. Its mean time for listing, maximizing over presentations and targets before expectation, is at most
$$
 \operatorname{poly}_q(n,1/\delta)(T+q^{O(\sqrt n)})
       + q^{n/2+O_q(\sqrt n)}
           \big(\eta+O_q(q^{-3n})\big)^{1-1/\lfloor c\sqrt n\rfloor}.
                 \tag{2}
$$
Here $c>0$ is a sufficiently small absolute constant. In particular, $\eta\le q^{-n/2+o(n)}$ and $T=q^{o(n)}$ give subexponential exact mean time with subexponential advice. No efficient uniform construction of these advice strings is asserted.

**Converse for search.** If a bounded-time procedure recovers a witness with probability $\alpha$ on a uniform planted pair, it gives a test of correlation at least
$$
                  p_0(1-p_0)\alpha-q^{-n^2+O(n)} .
$$
Randomize each input independently by group elements, run the procedure, verify the answer and undo the two changes. Return the incidence bit of the recovered map on success and zero otherwise. For a source with only scalar automorphisms all witnesses give the same bit. Given the source orbit, success is independent of the planted map, since the randomized presentations are independent uniform on that orbit. C §4 bounds the nonscalar exception. This direction uses witness recovery and makes no general decision-to-search assertion.

## 2. Decoding a single point

Suppose $B=gA$ and fix any such $g$. Draw $h\in G$ uniformly and set $x=h_1^{-1}e_1$. For each nonzero row vector $u$ let
$$
 f_h(u)=\mathbb E[P(hA,k'B)\mid e_1^T k'_1=u],\qquad f_h(0)=0 .
$$
Sample this bounded score by completing $u$ uniformly to a basis and drawing the other two changes freely. For the proof, replacing $k'$ by $k'g$ in the orbit average gives
$$
 \Delta(A)=\mathbb E_h d_h,\qquad
 d_h=\mathbb E_{u\ne0} f_h(u)\big({\bf1}[u g_1 x=0]-p_0\big).
$$
For $|\Delta|\ge \delta/2$, at least a $\delta/4$ fraction of $h$ have $|d_h|\ge\delta/4$ by boundedness. This applies for each transporter individually.

Use a fixed nontrivial additive character $\chi$ of $k$, and write $\widehat f(y)=\mathbb E_u f(u)\chi(uy)$ including zero. For $y=g_1x$,
$$
 (1-q^{-n})d_h=q^{-1}\sum_{\lambda\ne0}\widehat f_h(\lambda y)
                      +(1/q-p_0)\widehat f_h(0).
$$
The correction has magnitude $O(q^{-n})$. Hence some frequency on this nonzero line has magnitude at least $\tau=\delta/8$ for large $n$ when $h$ passes the preceding bound.

Here is a direct heavy coefficient algorithm. For a prefix $v$ of length $j$, its total squared Fourier mass is
$$
 W_v=\sum_w |\widehat f_h(v,w)|^2
     =\mathbb E_{a,a',b}
              f_h(a,b)f_h(a',b)\chi((a-a')v),
$$
where $a,a'$ are independent uniform rows of length $j$ and $b$ a uniform common tail. This is orthogonality on the tail. Use two independent oracle samples and take the real part. Approximate the finitely many character values to error below $\tau^2/16$. Starting at the empty prefix, expand by all $q$ symbols and retain estimates at least $\tau^2/2$. Use enough independent draws for error at most $\tau^2/4$ on all attempted nodes with probability $9/10$. Explicitly $O_q(\tau^{-4}\log(n/\tau))$ draws per node suffice by the bounded-variable exponential tail bound and a union bound. Abort a trial if more than $4/\tau^2$ prefixes survive at any level. Parseval gives total mass at most one, so on the good estimates there is no abort, and every coefficient of magnitude at least $\tau$ survives. The cap bounds the number of adaptive calls also on failure.

## 3. Filtering and exactness

At the source point $[x]$ use the deterministic record lists of C §§1–3 with $D=1$. Denote by $s_A(x)$ the indicator that the source map to slices is injective and this list is nonempty. A successful source occurrence transports under every isomorphism. For each decoded line compare that occurrence with all its target occurrences as in C and verify all maps. A wrong line cannot lead to an incorrect output. Processing each line costs $q^{O(\sqrt n)}$ times a polynomial, including on incompatible targets, by the caps in C. Remove duplicates by sorting verified maps. The test $s$ is invariant under transport of the tensor and the point.

Write $\beta(A)=\Pr_{x\ne0}(s_A(x)=0)$. The global estimates behind C §5 give
$$
        \Pr_A\{\beta(A)>\delta/64\}\le O_q(q^{-3n}).
$$
In detail, the failed singular points number at most $q^{O(\sqrt n)}$ except with probability at most $O_q(q^{-4n})$ by the joint path count. For invertible roots the small-list failure estimate in C §2, summed over the points, suffices except for identity in the trace radical. For this last cause take eight independent labels. Their invertible slices have independent inverses as vectors except with probability at most $8q^{8-n^2}$ at fixed labels, by exposing them sequentially. Union bound over at most $q^{8n}$ tuples. If the inverses are independent, all $n-8$ other basis slices must satisfy eight independent linear trace tests each, leaving an expected count at most $q^{64}$ of such eight-tuples. More than $q^{n/2}$ exceptional lines gives at least $(q^{n/2}/2)^8$ independent tuples for large $n$, proving the stated bound by Markov. Noninjectivity costs $q^{n-n^2}$. These estimates make the exceptional fraction of points $q^{-\Omega(n)}$ on the remaining sources.

If $|\Delta|\ge\delta/2$ and $\beta\le\delta/16$, a fresh trial recovers each particular transporter with probability at least $\delta/8$. Indeed $x$ is uniform nonzero before any tests. Subtract the exceptional point probability from $\delta/4$ and use the decoder success probability $9/10$. With $O_q(n^3/\delta)$ independent repetitions a union bound over at most $q^{3n^2}$ transporters makes the failure probability at most $q^{-12n^3}$. Uniform sampling from finite sets can be truncated at $O_q(n^3+\log(1/\delta))$ rejection attempts per draw, increasing the error by at most $q^{-12n^3}$ with sufficient constants. A failed draw aborts the attempt. Basis completion uses sequential rejection outside the current span. This proves (1).

For exact advice, first estimate $\Delta$ from independent random presentations of the **source against itself**, and $\beta$ on independent random points. With $O_q(n^3/\delta^2)$ trials obtain errors at most $\delta/128$ with failure probability below $q^{-10n^3}$. Fix random tapes for these tests and for the decoder. By a union bound over at most $q^{2n^3}$ input pairs there are tapes for which every estimate is accurate and every eligible positive pair is decoded completely. Include these tapes as advice. All random bits are used for sampling and running $P$. The record procedure is deterministic.

Use the decoder only when the estimates satisfy $|\widehat\Delta|\ge3\delta/4$ and $\widehat\beta\le\delta/32$. Every approved source satisfies the decoder hypotheses, and on all others invoke C's total square-root algorithm. There are no false positives. Inputs with $|\Delta|\ge\delta$ and $\beta\le\delta/64$ pass in every presentation. Apply Hölder's inequality with C's running-time norm of order $\lfloor c\sqrt n\rfloor$ to the complementary invariant event to obtain (2). Bounded dimensions can use brute force. $\square$

## What remains

The predictor receives only the two cubes. It cannot inspect the hidden group elements. The [incidence bound](Incidence.md) excludes certain scores built separately on each cube. The [linear sketch bound](Sketch.md) handles a different restriction on how the source is read. Constructing a fast score using both full tensors with the required correlation remains open.

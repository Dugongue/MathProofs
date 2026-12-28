# Short periodic grids for exceptional dilations in the Erdős similarity problem

For a bounded infinite set $A\subset\mathbb R$ and compact $K\subset[0,1]$ put
$$
 D_K(A)=\{t\ne0:\exists x,\ x+tA\subset K\}.
$$
We bound this projection by hitting all translations simultaneously at most dilations. The only finite pattern data needed are cardinality, minimum spacing and diameter. In particular the pattern need not lie on a lacunary chain.

## 1. Finite estimate

**Theorem 1.** Let $P$ have $N$ distinct real points, minimum spacing $\delta$, diameter $D$ and $R=D/\delta$. Given $0<\alpha<1$, for all sufficiently large $N$ depending only on $\alpha$ there is a relatively open $U\subset[0,1]$ of measure at most $\alpha$ with the following property. Outside a union of at most
$$
                  C R \exp(-c\alpha N)
                  \tag{1}
$$
intervals of length $1/(100R)$, every $t\in[1,2]$ and every $x$ satisfy
$$
         |\{a\in P:x+ta\notin[0,1]\setminus U\}|
                    \ge c\alpha N .
$$
Here $C,c>0$ are absolute. The same conclusion holds on any fixed nonzero dilation band obtained by scaling or reflecting $[1,2]$, with the interval lengths scaled accordingly.

**Proof.** Subtract the minimum of $P$, absorbing it in the free translation. Put $p=\alpha/16$ and $m=\lceil\exp(pN/32)\rceil$. Choose $\theta$ uniformly in $[1/\delta,2/\delta]$. In the coordinate $y=\theta z$ use a periodic grid of period $m$ with unit cells. Mark each of the $m$ residues independently with probability $p$. For a marked residue $j$ delete the open interval $(j-1/4,j+5/4)$ and all its period translates. Let $U$ be the pullback of the deleted set restricted to $[0,1]$. Every point has probability at most $2p$ of deletion, so $\mathbb E|U|\le2p$.

Partition the dilation band into at most $101R$ intervals of length at most $1/(100R)$, and choose a representative $t_0$ in each. Consider one such representative. With probability at least $1-C_0N^2/m$, all $\theta t_0 a$ for $a\in P$ are pairwise at circular distance at least one modulo $m$. Indeed for two different points the absolute difference in these coordinates is uniform on $[v,2v]$ with $v=t_0|a-a'|/\delta\ge1$. Distance less than one to the zero multiple is impossible. If a positive multiple of $m$ is within one of this interval then $v\ge(m-1)/2$, and the fraction within one of any multiple is at most $2(v/m+2)/v=O(1/m)$. Take a union bound.

Condition on a good $\theta$ for this representative. For any translation phase $s$ the $N$ numbers $s+\theta t_0 a$ occupy distinct half-open cells modulo $m$. As $s$ traverses one period there are at most $Nm+1$ configurations, since each point crosses $m$ integer boundaries and the configuration at a boundary is the one immediately to its right. For each configuration the number of marked cells read has distribution $\mathrm{Bin}(N,p)$. The probability that some configuration gives fewer than $pN/2$ hits is at most
$$
                      (Nm+1)e^{-pN/8}
$$
by the binomial lower-tail bound. For any other dilation in the same interval, using the same phase, each point moves at most $2D/(100R\delta)=1/50$ in grid coordinates. Every marked-cell hit therefore survives in the open enlargement. The phase is free and can be chosen independently for every translation and dilation.

Declare a dilation interval bad on either failure. Its probability is bounded by
$$
                 C_0N^2/m+(Nm+1)e^{-pN/8}
                        \le e^{-pN/64}
$$
for sufficiently large $N$. The expected number of bad intervals is at most $101R e^{-pN/64}$. By Markov's inequality there is a choice with at most four times this number and $|U|\le\alpha$, since the two exceptional probabilities sum to less than one. Outside the bad intervals every configuration has at least $pN/2$ hits, counting points outside $[0,1]$ as excluded. This proves the assertion, with for example $c=1/1024$. Replacing $P$ by a nonzero scalar multiple gives the band statement. $\square$

The point of the period is to keep the number of translation tests exponentially small in $pN$ even if $R$ is much larger. Randomizing the grid width makes collisions rare for each fixed dilation. The proof imposes no independence between distinct dilation intervals.

## 2. A gauge bound and a uniform deletion margin

Let $h$ be a nondecreasing Hausdorff gauge tending to zero at zero. Suppose there are finite patterns $P_j\subset A$ of cardinalities $N_j\to\infty$ and diameter-to-spacing ratios $R_j$ such that, for every fixed $B>0$,
$$
                    \log^+\!\big(R_j h(B/R_j)\big)=o(N_j).
                    \tag{2}
$$
The same compact set below works for countably many such gauges with different witnessing sequences.

**Theorem 2.** For every $\eta>0$ there is a compact nowhere dense $K\subset[0,1]$ of measure greater than $1-\eta$ with $\mathcal H^h(D_K(A))=0$. In fact for any prescribed $e_j=o(N_j)$, $e_j\ge0$, the same null conclusion holds for the larger set of dilations $t\ne0$ for which for all sufficiently large $j$ there exists $x_j$ with
$$
                   |(x_j+tP_j)\setminus K|\le e_j .
$$
The translations here may change completely between tests.

**Proof.** List all gauge and dyadic band pairs, including negative bands, with infinite repetitions. Assign positive costs $\alpha_\ell<1$ summing to less than $\eta/2$. At stage $\ell$ take the corresponding sequence sufficiently far out that Theorem 1 applies, $e_j<c\alpha_\ell N_j$, and the bad intervals have lengths below $2^{-\ell}$ and total $h$-cost below $2^{-\ell}$. This is possible by (1) and (2), since $R_j\ge N_j-1$ and the dilation scaling is fixed at this stage. Choose $j\ge\ell$. Delete the relatively open sets obtained and an additional dense relatively open set of measure less than $\eta/2$. Their complement $K$ has the required properties. For each pair every dilation in the stated exceptional set lies in the bad intervals at all sufficiently late stages for that pair. The limsup of those covers has zero $h$-measure by summability and vanishing diameters. Take the countable union over bands. $\square$

Ordinary nonuniversality when $\log R_j=o(N_j)$ follows directly from the integer count (1), with the same freedom to omit $o(N_j)$ pattern points. The classical spacing criterion for exact avoidance is discussed in [Iosevich and Yavicoli, Section 10](https://arxiv.org/pdf/2611.02454#page=30). Our main application is when this spacing criterion fails.

## 3. A sparse family of restricted sumsets

For integers $a>b\ge2$ let
$$
    A_{a,b}=\left\{\sum_{i\in I}8^{-i^a}:
                          I\subset\mathbb N_{\ge1},\ |I|=b\right\}.
$$
Use the patterns with $I\subseteq[1,L]$. There are $\binom Lb$ points and their minimum spacing is at least $8^{-L^a}$ by the integer grid. Thus (2) holds for every
$$
                  h_\gamma(u)=u\exp((\log(1/u))^\gamma),
                   \qquad 0<\gamma<b/a,
$$
near zero. One $K$ works for the entire range by using a countable cofinal sequence of exponents. In particular for sums of two distinct terms of $8^{-i^3}$ the gauge with $\gamma=1/2$ is allowed. The bound uses all pairs, rather than just the underlying cubic sequence.

Here no choice of finite patterns can give $\log R=o(N)$. Indeed for any pattern of size $N\ge2$ let $q_-$ and $q_+$ be the least and greatest indices occurring as first differing digits of pairs. The geometric tail estimate below gives $(q_+^a-q_-^a)\log 8\le\log R+\log(4/3)$. All points are distinguished by their digits on this interval, whose length is $O(1+(\log R)^{1/a})$. At most $b$ digits are nonzero, so $N=O_{a,b}(1+(\log R)^{b/a})$.

For comparison, the hypothesis of [Exceptional parameters in the Erdős similarity problem, Theorem 1.3](https://arxiv.org/pdf/2611.15734#page=3) on lacunary chains cannot give these exponents when $1/a<\gamma<b/a$. Indeed suppose $x+\sigma u_i$ are in $A_{a,b}$, with $u_i>0$, $u_{i+1}\le u_i/4$ and $\sigma=\pm1$. Each consecutive gap $v_i=u_i-u_{i+1}$ is between $(6/7)8^{-q_i^a}$ and $(8/7)8^{-q_i^a}$ for the first differing digit $q_i$. This follows by bounding the remaining geometric tail. Since $v_{i+1}/v_i\le1/3$, the $q_i$ increase strictly. For a chain of length $N$ this gives
$$
        \log(u_1/u_N)\ \ge\ \log(v_1/v_{N-1})
                \ \ge\ ((N-1)^a-1)\log 8-\log(4/3).
$$
The overhead of $h_\gamma$ at this logarithmic scale grows faster than $N$, contradicting the cited hypothesis already at ratio $1/4$. This comparison concerns that sufficient condition and makes no claim that the exceptional sets are nonempty.

The construction gives no guarantee that the count in (1) tends to zero for extremely sparse sequences. In particular a null exceptional set for the indicated gauges need not be empty. The general Erdős similarity conjecture remains open in this argument.

### A Sidon variant without additive rectangles

For exact avoidance the full example contains a sum of two infinite sets, by fixing $b-2$ digits and varying the other two on disjoint infinite index sets. Thus [Ganz's two-summand theorem](https://hexagonmath.org/pdf/2612.05234v1) already applies there. One can retain a gain in the gauge exponent while excluding even a single nontrivial additive rectangle.

Take $a\ge2$ and a sequence of strictly increasing primes $q_j$ growing so fast that the total number of vertices at earlier steps is at most $q_j^2$. At step $j$ use the incidence graph of points and nonvertical lines over $\mathbb F_{q_j}$ in the affine plane. There are $2q_j^2$ vertices and $q_j^3$ edges, and there is no four-cycle because two distinct points lie on at most one such line. Label the vertices of successive disjoint graphs by consecutive positive integers. Put
$$
             A=\{8^{-i^a}+8^{-k^a}:ik\text{ is an edge}\}.
$$
This set is Sidon. Equality of two sums of two elements forces identical multisets of four vertex labels by the base-eight digits, since no digit carries. Two distinct decompositions of the same multiset into two graph edges would form a four-cycle. In particular $A$ cannot contain a sum of two sets each of size at least two.

For the pattern at step $j$ we have $N_j=q_j^3$, with every label at most $3q_j^2$. Consequently $\log R_j=O_a(q_j^{2a})$. Theorem 2 applies to every $\gamma<3/(2a)$ simultaneously, with any prescribed $o(q_j^3)$ omissions and translations allowed to vary from graph to graph. This exceeds the lacunary-chain range $1/a$ above. The same first-difference argument rules out $\log R=o(N)$ when $a>2$. Even when $a=2$ one can improve that count. On an interval of $L$ digit positions the number of possible two-digit restrictions is at most $O(L^{3/2})$, since the induced graph has no four-cycle. Indeed $\sum_v\binom{\deg(v)}2\le\binom L2$ and Cauchy–Schwarz gives the bound. Single-digit and empty restrictions add at most $L+1$. Hence $N=O_a(1+(\log R)^{3/(2a)})$ throughout this variant.

This conclusion bounds exceptional dilations in Hausdorff gauges. It does not prove their absence for the Sidon example.

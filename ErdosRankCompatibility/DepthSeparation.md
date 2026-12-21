# Summable collisions for arbitrary holes at the same effective scale

Let
$$
             k_i=2^i,\qquad a_i=2^{-k_i},\qquad Y_i=x+a_i t
             \qquad(i\ge1).
$$
Let $H$ be a measurable set of finite length with **any** disjoint measurable decomposition $H=\bigsqcup_{n\ge1}H_n$. Use ordinary Lebesgue measure $dx\,dt$ on $\mathbb R\times[-1,1]$. Write $\mathcal M$ for the uncentered Hardy–Littlewood maximal operator on the line, taking averages of absolute values on bounded intervals containing the point.

**Theorem.** With an absolute constant,
$$
 \int\sum_{i<j}\ 
  \sum_{\substack{n,m\ge1\\ |(n-k_i)-(m-k_j)|\le k_i/4}}
    (\mathcal M1_{H_n}(Y_i))^2
    (\mathcal M1_{H_m}(Y_j))^2
                      \,dx\,dt\le C|H|.
                      \tag{1}
$$
In particular (1) holds with the two squared maximal functions replaced by the indicators themselves. There is no restriction on how many labels occur, how deep they are, or how the deleted regions are distributed.

For an open set one can use the partition into maximal dyadic intervals it contains, grouped by length $2^{-n}$ when $|H|<1$. Use half-open intervals. Every point is in a sufficiently short such interval, so the maximal ones cover $H$. A hit on row $i$ at depth $n$ then occurs inside an interval of dilations of length $2^{-(n-k_i)}$ at that base. The estimate controls all pairs of rows even when the effective depths $n-k_i,m-k_j$ differ by as much as $2^{i-2}$.

**Simultaneous separation.** For $0<\delta\le1$, outside a set of parameter area at most $C\delta^{-4}|H|$, there is no pair from the indicated ranges for which $Y_i$ belongs to an interval having relative $H_n$-density at least $\delta$ and $Y_j$ belongs to an interval having relative $H_m$-density at least $\delta$. The two intervals can be chosen independently after fixing $(x,t)$. This is immediate from (1). In particular it controls encounters after moving either point by up to a fixed multiple of its own hole length, by taking the interval containing both the original point and that entire hole. The theorem does not exclude single hits at isolated depths and does not give a full copy avoiding $H$.

## 1. Positive kernels for differences of two depths

The argument refines the two-partition estimate of [Adaptive labels](AdaptiveLabels.md). The allowed offsets are now $k_j-k_i$ with many possible $j$ for one $i$, and all pairs must be charged. Use a terminal index $N$, and put
$$
    b_l(s)=\frac{3+\cos(\pi s/2^l)}4,\qquad
    F_i(s)=\prod_{i<l\le N}b_l(s)
                     \quad(0\le i\le N).
$$
Every matrix $(F_i(m-n))_{m,n}$ on a finite label set is positive semidefinite, since each $F_i$ is a sum of exponential characters with nonnegative weights. Also $0\le F_{i-1}\le F_i\le1$ pointwise.

If $i<j\le N$ and $|s-(2^j-2^i)|\le 2^i/4$, then
$$
                         F_i(s)-F_{i-1}(s)\ge c_0>0
                         \tag{2}
$$
uniformly. Indeed $s/2^i$ is within $1/4$ of an odd integer, so $1-b_i(s)\ge1/4$.
 For $i<l<j$, the ratio $s/2^l$ is within $(5/4)2^{i-l}$ of an even integer. For $l\ge j$, $|s|/2^l\le2^{j-l}$. Hence $\sum_{l>i}(1-b_l(s))$ is bounded by absolute geometric sums, using $1-\cos u\le u^2/2$. As $b_l\ge1/2$, this gives a uniform positive lower bound on $F_i(s)$. This proves (2). For fixed $i,s$ at most one $j>i$ can obey the condition, by spacing of the powers of two.

## 2. Summing the pair integrals

Let $f_n\ge0$ with $\|\sum_n f_n\|_2<\infty$. We first show that replacing the squared maximal functions in (1) by $f_n,f_m$ gives an upper bound of $C\|\sum f_n\|_2^2$. Restrict both rows and labels to finite initial segments. For $i<j$ change variables to $u=Y_i,v=Y_j$. We have $|u-v|\le a_i$ and inverse Jacobian at most $2/a_i$. Thus
$$
  \int f_n(Y_i)f_m(Y_j)\,dx\,dt
        \le \frac{2}{a_i}\int_{|u-v|\le a_i} f_n(u)f_m(v)\,du\,dv.
$$

Use three grids translated by $0,8a_1/3,16a_1/3$, taking cell lengths $8a_i$ for row $i$. Each grid is nested because the successive ratios are powers of two, and the three boundaries at each scale are spaced by a third of the cell length. Each pair in the integral therefore lies in one cell of at least one grid. Write $E_i$ for averaging on these cells in one grid.
 The bound is at most sixteen times the sum over grids of $\int (E_i f_n)(E_i f_m)$.

Consequently the total contribution in one grid, apart from an absolute factor, is bounded using (2) by
$$
 \sum_{i=1}^{N}\int\sum_{n,m}
      (F_i-F_{i-1})(m-n)\,(E_i f_n)(E_i f_m).
$$
This telescopes to an upper bound of $\|\sum f_n\|_2^2$. In detail, changing $E_i$ to $E_{i+1}$ can only increase the integrated quadratic form for the fixed kernel $F_i$, by positive semidefiniteness and Jensen on each spatial cell. The initial quadratic form is nonnegative and $F_N=1$. This proves the estimate. Pass to arbitrary lists by monotone convergence.

## 3. Maximal averages

For clarity we prove the special weighted maximal inequality needed here. For a dyadic maximal operator $M$ on one grid and $f,h\ge0$, with $f$ integrable,
$$
                     \int (Mf)^2 h\le 8 \int f^2 M h.
$$
At height $s>0$ the maximal dyadic intervals of average $f>s$ cover $\{Mf>s\}$. On each such interval $I$ we have $\int_{I\cap\{f>s/2\}}f>s|I|/2$, and $Mh$ dominates the average of $h$ there. It follows that
$$
          \int_{\{Mf>s\}}h\le (2/s)\int_{\{f>s/2\}} f M h.
$$
Integrating against $2s\,ds$ gives the assertion.
 The same disjoint interval argument gives $\|Mh\|_2\le2\|h\|_2$: integrate
$s|\{Mh>s\}|\le\int_{\{Mh>s\}}h$ against $2\,ds$ and use Cauchy–Schwarz. One may first take bounded compactly supported $h$ and truncate maximal averages to finitely many depths, then pass by monotone convergence.

For $f_n=(M1_{H_n})^2$, summation and disjointness now give
$$
            \int\sum_n f_n h\le8\int_H Mh\le16 |H|^{1/2}\|h\|_2.
$$
The same estimate up to an absolute constant holds with $\mathcal M$ instead of $M$. Indeed one can restrict to averaging intervals of length at most $2^b$ and use three grids translated by thirds at length $2^{b+3}$, as in Section 2. Each averaging interval lies in a cell of one grid of length at most eight times its own, by choosing a dyadic cell length between four and eight times its length. Sum the three estimates and let $b\to\infty$. Thus $\|\sum_n(\mathcal M1_{H_n})^2\|_2^2\le C|H|$. Section 2 proves (1). $\square$

## 4. No arithmetic assumption on very sparse scales

The same estimate holds for $a_i=2^{-k_i}$ with positive real exponents satisfying
$$
                     k_1\ge1,\qquad k_{i+1}\ge64\sqrt i\,k_i .
                     \tag{3}
$$
It also holds for positive integer $k_i$ with every ratio $k_{i+1}/k_i$ an even integer. In particular every sequence of positive distances tending to zero has a subsequence for which (1) holds. The estimates remain uniform upon replacing $t\in[-1,1]$ by $t$ uniform in $[-r,r]$ for any $r>0$, using spacings $r a_i$ in the spatial averaging.

To verify the real exponent case for a finite list through $N$, start at $\theta_{l,l}=1/(2k_l)$ and for $j=l+1,\ldots,N$ round $\theta_{l,j-1}$ to the nearest multiple of $1/k_j$ to get $\theta_{l,j}$. Set $\theta_l=\theta_{l,N}$. The total error after stage $j$ is at most
$$
           \tfrac12\sum_{u>j}1/k_u\le1/(64\sqrt j\,k_j).
$$
Consequently $|k_l\theta_l-1/2|\le1/64$, while $\operatorname{dist}(k_j\theta_l,\mathbb Z)\le1/(64\sqrt j)$ for $j>l$. In the even-ratio case take $\theta_l=1/(2k_l)$ with zero errors.

Use $b_l(s)=(3+\cos(2\pi\theta_l s))/4$. When $|s-(k_j-k_i)|\le k_i/4$, $i<j$, we have
$$
 \operatorname{dist}(\theta_i s,\mathbb Z+1/2)
 \le 2/64+(1/2+1/64)/4<1/4.
$$
For $i<l<j$ we have $\operatorname{dist}(\theta_l s,\mathbb Z)\le1/(64\sqrt j)+k_i/k_l$, and for $l\ge j$ we have $|\theta_l s|\le k_j/k_l$. The squared errors again have bounded sum, proving (2) for the new offsets. The spacing still makes $j$ unique for fixed $i,s$. For the spatial comparison take dyadic lengths in $[8r a_i,16r a_i)$ and translate the grids by thirds of the largest length, increasing the absolute constant at most. The rest of the proof is unchanged.

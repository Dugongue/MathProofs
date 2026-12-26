# Affine avoidance from sparse incidence graphs with few column ratios

We give a deterministic sufficient condition in the Erdős similarity problem. It uses incomplete sum arrays in which the proportion of entries can tend to zero and no two rows need even share two columns. Every nonzero dilation is excluded. Column scales can drop as rapidly as desired between successive entries. The theorem applies in particular to arrays whose incidence graphs have girth tending to infinity and arbitrarily slowly growing minimum row degree.

The arrays must recur in a specified order of scales. No assertion is made for an arbitrary single sparse sequence. The method uses the reverse ordering of scales in [Ganz's two-summand argument](https://hexagonmath.org/pdf/2612.05234v1) and simultaneous phase estimates as in *Uniform logarithmic bounds for all sets of translating centers* and *Independent compact choices in rows of the Erdős similarity problem*. The new ingredients are a thinning on the logarithms of the column scales and a phase count indexed by the surviving ratios. We give the details.

## 1. A test with missing entries

For an unbounded sequence of positive integers $n$ put
$$
 H=\lceil\exp(n^2)\rceil,\qquad \epsilon=\exp(-n^3).
$$
The following data are given separately at each $n$.

* There are $H$ groups with $n$ rows each. Row scales $U_{hi}>0$ start at most at one and decrease by a factor at most $\epsilon$ at each step in the order of increasing $h$ and then increasing $i$.
* Each group has $n$ positive column scales $V_{hj}$. Their list starts at most at $\epsilon U_{Hn}$ and decreases by a factor at most $\epsilon$ at each step, now in order of **decreasing** $h$ and increasing $j$. Let $V_*$ be the least column scale.
* A bipartite graph $G_h$ on the $n$ rows and $n$ columns specifies the entries to be used. Write $d_h$ for its minimum row degree, and $S_h$ for its set of column scales. Require
$$
 \max_{1\le h\le H}\frac{|S_h/S_h|}{n d_h}\longrightarrow0 ,
\tag{1}
$$
where $S/S=\{v/w:v,w\in S\}$ and all $d_h>0$.

Geometric columns in each group give $|S_h/S_h|=2n-1$ independently of the common ratio. Then (1) requires only that the minimum row degrees tend to infinity uniformly.

**Theorem.** For any prescribed positive sequence $c_n\to0$ and any $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ with the following property. Fix any $C\ge2$. On an infinite subsequence of the given sizes, for every $x\in E$, any real row displacements $w_{hi}$ and column multipliers $t_h$ with
$$
 U_{hi}/C\le |w_{hi}|\le C U_{hi},
 \qquad 1/C\le |t_h|\le C ,
$$
some group has at least $c_n n$ distinct rows $i$ for which some incident column $j$ satisfies
$$
 \operatorname{dist}(x+w_{hi}+t_h V_{hj}, E)
 \ \ge\ \epsilon V_*.
\tag{2}
$$
In fact at any fixed deletion budget $0<p<1/10$, every sufficiently large size admits this conclusion with $c_n$ replaced by a constant $c(C,p)>0$ by deleting less than $4p$ from the unit interval.

**Affine consequence.** Suppose $0\in\overline A$ and for each of the given sizes $A$ contains a point within $\epsilon^2 V_*$ of $U_{hi}+V_{hj}$ at every incident pair. Then no $x+tA$ with $t\ne0$ lies in $E$. Indeed $x$ would belong to $E$ by compactness. Choose $C$ containing $|t|$ in $[1/C,C]$, take $w_{hi}=tU_{hi}$ and $t_h=t$. For all sufficiently large selected sizes the errors after dilation are less than $\epsilon V_*$. The same argument allows fixed signed distortions of the row scales and groupwise column scales bounded above and away from zero in absolute value.

## 2. Thinning the ratios

Fix a positive integer $k$. Uniformly in the groups at large $n$, we may choose at least $n/2$ rows and $k$ incident columns on each of them such that the union $S'$ of their chosen column scales satisfies
$$
 |S'/S'|=o(n).
\tag{3}
$$

To see this, suppress $h$, write $d=d_h$, $S=S_h$, and put
$$
 \theta=\sqrt{\frac{n}{d|S/S|}} .
$$
By (1) and $|S/S|\ge n$ we have $\theta d\to\infty$, $\theta\to0$ and $\theta |S/S|=o(n)$. Retain $v\in S$ if $\{a\log v+b\}\in[0,\theta)$, with $b$ uniform on $[0,1]$ and $a$ independently uniform on $[0,T]$. Each scale survives with probability $\theta$. For two distinct scales the joint survival probability tends to $\theta^2$ as $T\to\infty$, by averaging the overlap of the arc with its translate by $a\log(v/w)$ modulo one. For each row of degree $d_i$ the retained count has mean $\theta d_i$ and limiting variance at most $\theta d_i$. Thus the expected fraction retaining fewer than $k$ is $o(1)$ by Chebyshev, taking $T$ sufficiently large after the finite data are fixed.

Any ratio $u\ne1$ of retained scales must satisfy $\|a\log u\|_{\mathbb T}\le\theta$, where the norm is distance to the nearest integer. Its chance of passing this necessary test tends to $2\theta$. The expected number of retained ratios is therefore $o(n)$. Markov's inequality gives a choice satisfying both requirements, and dropping surplus columns preserves the ratio bound. This proves (3). Also $|S'|\le|S'/S'|$.

## 3. Frequencies within a group

Fix $0<p<1/10$, $C\ge2$, and set
$$
 k=\lceil100/p\rceil,\qquad L=\lceil4 C^2 k\rceil.
$$
For each retained row list its chosen scales in decreasing order as $v_{i1},\ldots,v_{ik}$. We claim there are digits $b_{il}\in\{0,\ldots,L-1\}$ such that with
$$
 F_i=\sum_{l=1}^k\frac{b_{il}}{Ck v_{il}},
$$
for **all** real $A$ and $1/C\le|t|\le C$, at least $L^{-k}n/4$ retained rows satisfy
$$
 \|(A+F_i)t v_{ij}-j/k\|_{\mathbb T}<3/k
 \qquad (1\le j\le k).
\tag{4}
$$
The subscript $j$ here denotes position in a row's list, which need not equal its column index in the graph.

For fixed $A,t$ and one row choose the digits in decreasing order from $k$ to 1. At the $j$th choice the absolute step of the current phase is $|t|/(Ck)\in[1/(C^2 k),1/k]$, so some digit brings it within $1/k$ of its target on the circle. Subsequent digits disturb that coordinate by at most $L\epsilon$ in total. Thus independent uniform digits achieve all targets within $2/k$ with probability at least $L^{-k}$, independently across rows.

Record only the circle coordinates
$$
 A t v\pmod 1 \quad(v\in S'),\qquad
 \frac{t u}{Ck}\pmod1\quad(u\in S'/S').
$$
Partition each circle into arcs of diameter below $1/(2k(1+kL))$. By (3) the number of joint records of arcs is $\exp(o(n))$. Take an actual parameter pair from each occupied record. By the Chernoff bound the chance that fewer than $L^{-k}n/4$ rows work at one representative with margin $2/k$ is at most $\exp(-L^{-k}n/16)$. Hence some digit choice works for all representatives. Moving within a record changes each phase by less than $1/k$, by the integer digit bounds. This proves (4).

Make these choices separately in every group and write $F_{hi}$ for the resulting numbers. Use zero for unretained rows and set $F_{h0}=0$. All estimates for one group are uniform, and the choices impose no compatibility constraint between different groups. In particular there is no union bound over $H$.

## 4. A single deletion for all the rows

At every row of scale $U$, independently translate the periodic set of half-open intervals of length $U/(2C)$ and period $4CU$ by a uniform phase. Let $I_h(y)$ be the first row in group $h$ whose translated set does not contain $y$, or zero if all contain it. The expected measure in $[0,1]$ of points with no zero label is
$$
 (1-(8C^2)^{-n})^H<p
$$
for large $n$. Fix translations making this measure less than $p$ and discard these points. Also discard closed collars of radius $4C\epsilon U$ around each boundary, at cost $O_C(Hn\epsilon)<p$ by counting periods.

Set
$$
 F(y)=\sum_{h=1}^H F_{h,I_h(y)} .
$$
Discard all $y$ in the unit interval with $\|F(y)y+\gamma\|_{\mathbb T}<p$, where the common phase $\gamma$ is chosen by averaging for cost at most $2p$. Denote the remainder by $E_0$.

Let $x\in E_0$ and choose a group $h$ with $I_h(x)=0$. For each row $i$ put $w=x+w_{hi}$. Its earlier tests, in all preceding groups and in the present group before $i$, agree with those of $x$ by scale separation and the collars at $x$. The current test changes, since the displacement is greater than the interval length and less than the gap between intervals. Thus
$$
 I_g(w)=I_g(x)\ (g<h),\qquad I_h(w)=i .
$$
This does not require that $w$ survive or even belong to the unit interval.

Use (4) at $t=t_h$ and $A=\sum_{g<h}F_{g,I_g(x)}$. Take any of its successful rows. For each of its $k$ chosen column scales $v=v_{ij}$, the terms from $g>h$ change the phase by at most $HL\epsilon<1/k$, since their column scales are larger by at least $1/\epsilon$. Select $j$ so that $j/k$ is within $1/(2k)$ of $-(F(w)w+\gamma)$ on the circle. If $z\in E_0$ were within $\epsilon V_*$ of $w+t_h v_{ij}$, its distance from $w$ would be at most $2C\epsilon U_{Hn}$, so by the collars at $z$ all its labels agree with those of $w$. Since $|F(w)|\le HL/(C V_*)$, we would have
$$
 \|F(z)z+\gamma\|_{\mathbb T}
 \le 3/k+1/k+1/(2k)+HL\epsilon/C<p ,
$$
a contradiction. This proves (2) with the fixed fraction $L^{-k}/4$.

Allocate positive budgets $4p$ totaling less than $\eta$ to countably many steps visiting each integer $C\ge2$ infinitely often. At each step choose a larger available size with $c_n<L^{-k}/4$ for that step and perform the finite deletion. Inner regularity gives a compact subset of the common remainder of measure greater than $1-\eta$. This proves the theorem. $\square$

## 5. High girth and large logarithmic gaps

We construct examples for which the sparsity is visible directly in the set of real numbers, even allowing approximate sums. Compare the dense approximate grids in [Ganz, Appendix A](https://hexagonmath.org/pdf/2612.05234v1) and the designed examples of *Sparse patterns with forced omissions*. The criterion above takes **any** incidence graphs and scales meeting its hypotheses. No selection of favorable real coefficients is needed.

For each fixed $g\ge2$ and integer $d\ge2$ one can take arbitrarily large $n$ and a bipartite graph on two parts of size $n$ with every row of degree $d$ and no cycles of length at most $2g$. Indeed begin with $2n$ rows choosing independent uniform $d$-subsets of the columns. For a cycle of length $2l$ the probability of its required pairs is at most $(d/n)^{2l}$ by independence between rows. The expected number of such cycles is at most $(2d^2)^l$. For sufficiently large $n$ the total through $2g$ can be made less than $n$. Delete one row per offending cycle and keep any $n$ remaining rows. Let $g,d$ grow on a subsequence of sizes with $d/n\to0$. Use these graphs in every group of the corresponding sizes.

Take every scale to be $2^{-e_j}$ for a strictly increasing global sequence of positive integer exponents, listing the sizes successively and at each size listing the row scales followed by the column scales in their specified orders. Require
$$
 e_{j+1}-e_j\ge 100+j^4 .
$$
Take the gap constant throughout the list of columns of each size. All requirements, including the scale inequalities, are possible by taking the gaps large enough at each finite stage. The columns of each group are geometric, so (1) holds. Let $A$ consist exactly of the sums of row and column scales at edges. It has zero as its sole accumulation point and satisfies the affine consequence.

**No approximate triple grid.** For two increasing triples of reals $p_i,q_j$, let $\Delta$ be the smaller of their minimum gaps. The nine numbers $p_i+q_j$ cannot all be within $\Delta/100$ of $A$.

Indeed choose witnesses, and retain only their digits $2^{-e_l}\ge\Delta/10$. In each rectangle the sum of one diagonal minus the other for the witnesses has magnitude at most $4\Delta/100$. Hence the retained coefficient vectors obey the rectangle equalities exactly. Otherwise the first nonzero coefficient has magnitude at least one and the total contribution of all later digits, even including those discarded, is at most $4/(2^{100}-1)$ times its scale. Also the retained vectors are distinct along every row and column, since the full witnesses differ there by at least $0.98\Delta$ and the discarded sums are each at most $0.2\Delta$.

Split the vectors into the row-scale and column-scale coordinates. Each component takes values among zero and standard unit vectors. A rectangle-additive table in this alphabet depends on at most one index. In fact a nonzero difference of two such letters determines the ordered pair uniquely. If a difference between two rows is nonzero in one column, those two rows are constant across columns, and then so is every row by the rectangle equalities. Otherwise the component depends only on the column. Distinctness along each direction now forces one component to depend on each index, with three distinct values. In each component at least two are nonzero, producing four actual graph edges of a four-cycle. This is impossible.

**Spacing of all finite subsets.** For every sufficiently large $m$ and every $m$-point $B\subset A$,
$$
 \log_2\frac{\operatorname{diam}B}{\operatorname{sep}B}\ge c\,m^2
$$
for an absolute $c>0$, where $\operatorname{sep}$ is the minimum distance of distinct points. To see this take the first digit position $j$ where the points differ. The diameter is at least $2^{-e_j-1}$. On the next string of $l=\lfloor\sqrt m/2\rfloor$ digits beginning at $j$ there are at most $(l+1)^2<m$ possible signatures since each number has just two digits. Two points agree throughout that string, so their distance is at most $2^{1-e_{j+l}}$. The claimed estimate follows from the imposed growth of the gaps.

In particular no large samples here can satisfy the logarithmic span and relative spacing condition in [Kovač's Theorem 1](https://hexagonmath.org/pdf/2610.00176v1). For $m$ positive offsets of span $L$ in logarithmic coordinates with minimum relative spacing at least $\exp(-b)$, the logarithm of diameter divided by separation is at most $L+b$. The cited hypotheses would give $b=o(m)$ up to an additive constant and $L=o(m\log\log m)$. The incidence condition provides a different way to exclude all slopes. It leaves the general Erdős similarity problem open.

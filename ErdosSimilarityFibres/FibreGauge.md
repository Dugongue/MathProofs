# Null translation sections at every scale and large scale sections at almost every base

Let $A=\{a_i:i\ge1\}$, where $0<|a_i|\le1$, $a_i\to0$ and each integer occurs at most $D<\infty$ times among $k_i=\lfloor\log_2(1/|a_i|)\rfloor$. The sequences may have either sign and arbitrarily large gaps between their scales. For a compact $E\subset[0,1]$ write
$$
 S_x=\{t:x+tA\subset E\},\qquad T_t=\{x:x+tA\subset E\}.
$$

**Theorem.** Let $g$ be any Hausdorff gauge with $g(r)/r\to\infty$ as $r\downarrow0$. Given $\epsilon>0$, there exists a compact $E\subset[0,1]$ of measure above $1-\epsilon$ such that

* $|T_t|=0$ at every fixed $t\ne0$.
* For almost every $x\in E$ and every $\eta>0$, $\mathcal H^g(S_x\cap(0,\eta))=\infty$.

One may require the surviving scales to have Hausdorff dimension one there as well. Indeed run the proof for the smaller gauge $\min(g(r),r\log(1/r))$ near zero. Fubini implies $S_x$ is Lebesgue null for almost every $x$. The theorem illustrates why nullity at fixed dilations alone cannot settle the similarity problem.

For the doubly exponential sequence, Coglizer [Left to Solve, Erdős 120, note 2866627](https://lefttosolve.com/p/Erdos120.erdos_120) gives a construction with very frequent misses at fixed scales compatible with dimension one for the scales at typical bases. The arbitrary gauge here uses widely separated groups of scale digits and uniform conditional density bounds. For fixed-scale concentration compare lings520 [R2.H2, note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). See also [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on upper bounds for measures of the set of all exceptional scales in other hosts.

## A single group

Reorder by nondecreasing $k_i$. Fix $h\ge2$ and an integer $b\ge1$. Choose $n$ sufficiently large depending on $h,b,D,A$. Put
$$
 d=k_n+2h+10,\qquad \delta=2^{-d},\qquad
 p=20Dh/n,\qquad s=\lceil 3\log_2 n\rceil .
$$
Work on the unit circle with its usual dyadic grid. In each aligned block of $2^s$ consecutive depth-$d$ cells, independently choose a uniform subset of $\lceil p2^s\rceil$ cells. Remove the open $2\delta$-neighborhoods of the marked cells, calling this union $H_h$. Each block has marked fraction between $p$ and $2p$, so $|H_h|\le10p$.

There is a choice such that uniformly in $1/h\le|t|\le h$, the measure of $x$ for which $x+t a_i$ lies outside $H_h$ for all $i\le n$ is at most $2e^{-h}$.

Indeed among the first $n$ points keep at least $n/(4D)$ with $|a_i|<1/(4h)$ and distinct $k_i$ differing by at least two. This is possible for large $n$ by discarding a fixed initial segment and selecting one representative from each occupied level of the more frequent parity. Each pair has absolute separation at least $2^{-k_n-2}$. For any fixed scale in this range and every $x$, the corresponding probes are in distinct cells, since $2^{-k_n-2}/h>\delta$ and all displacements have magnitude below $1/4$. The probability of missing every marked cell is at most $(1-p)^{n/(4D)}\le e^{-5h}$ by sampling without replacement in each block and independence between blocks.

For fixed $t$, changing one whole block changes the measure of bases missing all marks on these retained probes by at most $n2^s\delta$. The bounded differences inequality bounds the probability of exceeding $2e^{-h}$ by
$$
 \exp\left(-\frac{2e^{-2h}}{n^2 2^s\delta}\right).
$$
A union bound over a $\delta$-net of $O(h/\delta)$ scales tends to zero, since $d\ge n/D-1$ and $2^s\le2n^3$. A hit on the net remains in $H_h$ at a scale within $\delta$. Fix a successful choice.

## Uniform branching over all starting words

Set $C_D=10^5D$. For any prescribed $\xi>0$ we show that, by taking $n$ sufficiently large, outside a set of bases of measure at most $\xi$ we have the following for every integer $0\le j\le b$. Write $t=2^{-j}u$, $1\le u\le2$. After **any** initial $b$ binary digits of $u-1$, at least a fraction $\exp(-C_D h)$ of extensions to depth $d$ guarantee avoidance of $H_h$ by every $x+t a_i$, regardless of the remaining bits.

First discard the closed $5\delta$-neighborhoods of the marked cells, of total measure at most $22p$. If $m_i=d-j-k_i\le0$ then the displacement has size at most $2\delta$, so those positions automatically avoid $H_h$.

For $m_i>0$ let $u_{m_i}$ be the truncation after that many fractional bits, allowing either expansion at dyadic points. The forbidden event is that $x+2^{-j}a_i u_{m_i}$ lies in a marked cell or a cell at cyclic distance at most four from one. Avoiding this event suffices, since truncation changes the point by at most $\delta$.

If $m_i\ge b+s$, condition on any prefix of $m_i-s$ bits. The $2^s$ equally likely positions are spaced more than half a cell apart over at most $2^s$ cells in unwrapped coordinates. All relevant marks are in at most four aligned blocks, containing at most $8p2^s$ marked cells in total. Each together with its four neighbors on each side accounts for at most 18 positions, giving conditional probability at most $144p$.

For any prefix of length $b$ the fraction of its depth-$d$ extensions avoiding all these long events is at least $\exp(-C_D h/2)$ for large $n$. Order them by increasing $m_i$ with ties broken arbitrarily. Given avoidance of every predecessor, the conditional probability of each event is at most $288p$, by induction. Indeed all predecessors ending by $m_i-s$ give only a prefix condition and leave the $144p$ bound valid. There are at most $Ds$ other predecessors, whose avoidance given the earlier ones has probability at least $(1-288p)^{Ds}>1/2$ by induction for large $n$. Since at most $n+D(2h+12)\le 2n$ rows are active, the chain rule gives the claimed fraction from $(1-288p)^{2n}\ge\exp(-C_D h/2)$. This is the finite conditional argument of [the digit estimate](ConditionalDigits.md).

For $0<m_i<b+s$ there are at most $D(b+s)$ rows per $j$. Given a fixed starting word, the mean over $x$ of the fraction of extensions violating any one such event is at most $18p$ by translation invariance. By Markov's inequality we may discard a set of bases of measure at most
$$
 (b+1)2^b\cdot 36 p D(b+s)\exp(C_D h/2)
$$
and ensure that for every starting word and every $j$ the short events together lose at most half the previous lower bound. This exceptional measure tends to zero as $n$ grows with $b,h$ fixed. The result follows.

## Assembly and the gauge

For $h=2,3,\ldots$ first choose $b_h$ larger than $2d_{h-1}+4$ (omit this constraint at the first stage), with
$$
 \inf_{0<r\le 2^{-b_h}}\frac{g(r)}r
 \ge h\exp\left(C_D\sum_{k=2}^h k\right).
$$
This is possible by the gauge hypothesis. Next choose $n=n_h$ large enough for the preceding construction with $b=b_h$ and $\xi=2^{-h}$, writing $d_h,\delta_h,p_h$ for the resulting quantities. Require $10p_h<2^{-h}\epsilon$ and $d_h>b_h$. Take $E$ to be the complement in $[0,1]$ of the union of the open $H_h$, using their periodic lifts. Its measure and nullity of $T_t$ follow from the construction by letting $h$ tend to infinity.

By Borel–Cantelli almost every $x\in E$ satisfies the uniform branching conclusion for every sufficiently large $h$. We may also suppose $0<x<1$ and that for all sufficiently large $H$,
$$
 \operatorname{dist}\left(x,\bigcup_{h<H} H_h\right)>2^{-2d_{H-1}}.
$$
Indeed $x$ is already outside the removed open sets. The exceptional measure for $H$ is at most $2\cdot 2^{-2d_{H-1}}\sum_{h<H}2^{d_h}$ by counting interval endpoints, and these bounds are summable. Both assertions use Borel–Cantelli.

Choose $H$ large with the preceding properties and set $j=2d_{H-1}+2$. Then $j\le b_h$ for all $h\ge H$. Throughout the band $2^{-j}[1,2]$ all positions lie in $[0,1]$ and avoid every earlier hole, increasing $H$ if needed. At every stage $h\ge H$, append fair bits up to depth $b_h$ and then choose uniformly among the allowed continuations to depth $d_h$. This defines a probability on words, all of whose images under $u\mapsto 2^{-j}u$ belong to $S_x$.

Relative to the fair-bit probability, the cost in cylinder mass of the choice at stage $h$ is at most $e^{C_D h}$, also for prefixes lying partway through the chosen continuation. Indeed the number of allowed extensions of a partial word is bounded by its total number of extensions. Thus at any depth $b_h\le l<b_{h+1}$ the mass of every cylinder is at most
$$
 2^{-l}\exp\left(C_D\sum_{k=2}^h k\right).
$$
An interval of length $r$ in the $u$ coordinate with $2^{-l-1}<r\le2^{-l}$ meets at most three closed cylinders of depth $l$. Its mass is therefore at most $6r\exp(C_D\sum_{k=2}^h k)$. In the scale coordinate its length is $r'=2^{-j}r\le 2^{-b_h}$, so its mass is bounded by $(6\cdot 2^j/h)g(r')$. Since $j$ is fixed and $h$ tends to infinity with resolution, the mass is uniformly $o(g(r'))$. Summing over covers shows infinite Hausdorff $g$-measure in this band. Arbitrarily large $H$ give the conclusion near zero.

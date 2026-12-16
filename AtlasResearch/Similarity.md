# Geometric blocks with varying ratios in the Erdős similarity problem

## Result

Let $X,Y\subset\mathbb R$ be infinite. Suppose $Y$ contains arbitrarily long finite sets of the form

$$
\{b+cq^j:0\le j<N\},\qquad c\ne0,\quad 0<q<1.
$$

All three parameters may change with $N$. For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ containing no set

$$
a+sX+tY,\qquad a\in\mathbb R,\quad st\ne0.
$$

In particular, the same set works for all nonconstant affine images of $X+Y$ and $X-Y$. There is no lower bound on the ratios. Both sets can be sequences tending to zero faster than any prescribed rate.

The argument also gives a criterion for a single set containing approximate rectangular arrays. It applies even to some rationally independent null sequences whose finite subsets all have extremely large diameter relative to minimum separation. The general Erdős similarity conjecture remains open here.

## Relation to earlier work

The two-summand theorem of [Mora Cuellar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2607.03584) allows one arbitrary infinite set when the other contains a lacunary sequence of at most exponential decay. Their paper also gives criteria using both counting functions. The fixed geometric case for a single summand follows from the OpenAI theorem explained by [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454).

The [two-summand argument by OpenAI Codex for Cinna Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/) uses a random sum of reciprocal offsets in each spatial interval. It permits one unrestricted summand if the other has finite subsets of cardinality $m\to\infty$ with diameter to minimum separation ratio $R$ satisfying $\log R=o(m^2/\log m)$. We use that random frequency idea. Two changes allow very large gaps in both sets. A vector of periodic labels separates the rows using a number of labels depending only on the number of rows. The number of phase parameters for the small offsets is controlled by their distinct quotients. For geometric offsets it grows linearly in the number of offsets, even at arbitrarily small ratios.

## A finite estimate

Write $\|w\|$ for distance to the nearest integer. Fix $0<p<1/4$ and put

$$
C=\lceil100/p\rceil,\quad B=2C,\quad
L=\lceil100kB/p\rceil .
$$

Consider two finite sequences of positive numbers satisfying

$$
1\ge u_1,\qquad u_{i+1}\le u_i/32\quad(i<m),
\qquad v_1\le u_m/100,\qquad
v_{j+1}\le v_j/(10C)\quad(j<k).
$$

Let $d$ count the distinct quotients $v_j/v_l$ for $1\le j\le l\le k$. Assume

$$
16^{m^2} L^d \big(C e^{-pk/8}\big)^m<1. \tag{1}
$$

Then some open $H\subset\mathbb R$ satisfies

$$
|H\cap[0,1]|\le p+128v_1/u_m
$$

and meets every array

$$
z_{ij}=a+s u_i+t v_j+e_{ij},\qquad
1\le |s|,|t|\le2,\qquad |e_{ij}|\le p v_k/100.
\tag{2}
$$

The errors can be chosen separately at every entry.

### Separating the rows

Give $w$ the label

$$
Q(w)=\big(\lfloor16\{w/(8u_h)\}\rfloor\big)_{h=1}^m.
$$

Here braces mean fractional part. The centers $w_i=a+s u_i$ have distinct labels. For $i<j$ their phases in coordinate $i$ have circular distance between $31/256$ and $1/4$, exceeding the cell width $1/16$. Consequently at most $16^{m^2}$ ordered tuples of labels have to be considered.

Include in $H$ the open $3v_1$ neighborhoods of every boundary in $(u_h/2)\mathbb Z$ for all $h$. At most $6/u_h$ boundaries in coordinate $h$ have neighborhoods meeting $[0,1]$. Hence their union there has measure at most

$$
36v_1\sum_h u_h^{-1}\le128v_1/u_m.
$$

If $Q(z_{ij})\ne Q(w_i)$, a boundary lies between the two points, whose distance is less than $3v_1$. Such an entry is already covered.

### Choosing a frequency for each label

Independently for each label $Q$ choose

$$
\lambda_Q=\sum_{l=1}^k \frac{b_{Q,l}}{Cv_l},
$$

where all coefficients are independent uniform integers from $0$ through $B-1$. In particular $0\le\lambda_Q<3/v_k$.

Fix one label and $t\in[1,2]$. First use the truncated phases

$$
F_j(t)=\sum_{l=j}^k b_{Q,l}\frac{t v_j}{C v_l}\pmod1.
$$

For any fixed target on the circle, the probability that all these phases miss its open $p/4$ neighborhood is at most $e^{-pk/8}$. Indeed, reveal the coefficients from $k$ down to $1$. At step $j$ the new phase is a fixed translate of $b_{Q,j}t/C$. The first $C$ choices traverse a full turn up to a final gap of at most $2/C$, since the step is between $1/C$ and $2/C$. More explicitly, the first $\lceil C/t\rceil$ choices have maximal circular gap at most $2/C$. Thus the target arc of length $p/2$ contains at least $pC/4-1$ choices. For the bound $p/8$ on probability one can use two disjoint runs of $\lceil C/t\rceil$ choices each, giving at least $pC/2-2\ge pB/8$ choices. Earlier revelations already determine all phases with index greater than $j$. Multiplying the conditional failure bounds proves the claim.

Use the $C$ equally spaced targets $h/C$ for $0\le h<C$. For a fixed $t$, a label fails to hit at least one of the target neighborhoods with probability at most $Ce^{-pk/8}$.

Partition the phase vector

$$
\left(\left\{\frac{t r}{C}\right\}\right)_{r\in\{v_j/v_l:j\le l\}}
$$

into boxes of side $1/L$. Choose one actual $t\in[1,2]$ from each occupied box. For a fixed ordered tuple of $m$ distinct labels and one representative, independence bounds the probability that every label fails by $(Ce^{-pk/8})^m$. Condition (1) gives a deterministic selection of frequencies for which every tuple and every representative has a successful label.

For another $t$ in the same box the circular change of each truncated phase is at most $kB/L\le p/100$. The omitted terms in $t v_j\lambda_Q$ have total size at most

$$
4\sum_{l<j} v_j/v_l \le 4/(10C-1)<p/100.
$$

Rounding an arbitrary target to the nearest grid target costs at most $1/C\le p/100$. Thus for every tuple and every $t\in[1,2]$, one label has phases $t v_j\lambda_Q$ within $p/3$ of every circle point. Reflection gives the same assertion for $-2\le t\le-1$.

### Completing the open set

For each label choose a phase $\gamma_Q$ and include in $H$ the points off the boundaries with

$$
\|\lambda_{Q(w)} w+\gamma_{Q(w)}\|<p/2 .
$$

This is open off the closed union of the boundary grids. Taking the phases uniform modulo one gives expected added measure in $[0,1]$ at most $p$, so some choice satisfies the asserted budget. All choices work for hitting. For the tuple of center labels choose a successful row $i$. Aim its phases at $-\lambda_{Q(w_i)}w_i-\gamma_{Q(w_i)}$. For the resulting index $j$ the perturbation costs less than $3p/100$ in phase. Since $p/3+3p/100<p/2$, that point is covered if its label stayed fixed, and a changed label was already covered. This proves the estimate.

## Approximate arrays

Suppose a set $A$ contains a sequence of finite arrays

$$
b+\sigma u_i+\tau v_j+e_{ij},\qquad
\sigma,\tau\in\{-1,1\},
$$

where $u_i,v_j$ are positive, $u_{i+1}\le u_i/32$, $v_{j+1}\le v_j/2$ and

$$
u_1\to0,\quad v_1/u_m\to0,\quad
\max_{i,j}|e_{ij}|/v_k\to0,\quad
m\to\infty,\quad m=o(k),\quad d\log k=o(mk).
\tag{3}
$$

Then for every $\eta>0$ a compact subset of $[0,1]$ of measure greater than $1-\eta$ avoids all nonconstant affine copies of $A$.

Indeed, fix a dyadic band $2^n\le |s|\le 2^{n+1}$ and any small budget $2p$. Keep every $h$th offset starting at $1$, with $2^h\ge10C$. The new count is comparable to $k$ for fixed $p$, its last offset is at least $v_k$ and the quotient count cannot increase. Absorb $2^n$ into the two sequences. Conditions (3) imply the finite estimate applies eventually, since the logarithm of the left side of (1) is at most

$$
m^2\log16 + O_p(d\log k)+m\log C-pmk/8
$$

with the thinned counts. The scaled errors in this band are bounded by $2^{n+1}\max|e_{ij}|$. The resulting open set has measure at most $2p$ in the unit interval. Choose budgets summing to less than $\eta$ over the countably many bands and remove all these open sets from $[0,1]$.

Exactly the same proof covers $a+sX+tY$ with $st\ne0$ if $X$ contains the translated signed rows and $Y$ the translated signed offsets of the arrays in (3), without errors. Use pairs of dyadic bands and absorb the two powers of two separately. For each fixed pair the hypotheses persist.

## Varying geometric blocks

We now prove the opening result. Unbounded summands are immediate. Any bounded infinite $X$ has an accumulation point approached from one side, hence translated signed rows of any length $m$ with $u_1\le1/m$ and $u_{i+1}\le u_i/32$.

If arbitrarily long blocks in $Y$ have ratios bounded above by a constant less than one, pass to a fixed stride so their ratios are at most $1/2$. For each chosen row set take $k=m^2$ consecutive terms from sufficiently far down such a block. Since $Y$ is bounded, $|c|$ after striding is at most twice its diameter, by comparing the first two terms. Thus we can ensure $v_1\le u_m/m$ by taking a sufficiently long block. Here $d=k$ exactly. This gives (3).

In the remaining case there are blocks with lengths tending to infinity and ratios tending to one. Retain the first

$$
r=\min\big(N,\lfloor1/(2(1-q))\rfloor\big)
$$

terms. Their consecutive distances are between $|c|(1-q)/2$ and $|c|(1-q)$ by Bernoulli's inequality. To see directly why such blocks suffice, fix a dyadic band for $t$ and absorb the lower endpoint in the points. Subtract the first point and divide by the minimum separation. The resulting points $P$ have mutual distances at least one and lie in $[-2r,2r]$. Work periodically with period $16r$ and independently mark each interval of length $1/4$ with probability $p$ in one period. For any translate of $t'P$ with $1\le |t'|\le2$, all points use distinct cells modulo the period. Over translation in one period and dilation in these two intervals, cell labels change only on $O(r^2)$ straight lines, since each point crosses $O(r)$ boundaries. The arrangement has $O(r^4)$ faces of all dimensions, by adding one line at a time. Half-open cell labels are constant on each relative interior. Thus the probability of missing any copy is $O(r^4)(1-p)^r$, tending to zero. Expected marked fraction is $p$, so some hitting choice has fraction at most $2p$ for large $r$. Enlarge slightly to an open periodic set of fraction at most $3p$, restore the scale and translate this set to have measure at most $3p$ in $[0,1]$ by averaging over one period. Translations preserve hitting. Summing small budgets over bands excludes every image of $Y$ alone and hence the asserted sums.

## An example without exact sums

Here is a single null sequence satisfying (3) that has no nontrivial rational linear relation between distinct terms. In particular it cannot contain a sum of two infinite sets, since such a sum contains a parallelogram of four distinct points.

For $m=2,3,\ldots$ append $m+m^2$ successive terms of a decreasing list $w_l=2^{-D_l}$, where the $D_l$ are increasing positive integers. Within each appended block use a constant exponent increment, including the increment from the preceding block. Choose this increment so large that $D_{l+1}-D_l\ge 10+l^7$ for every gap so assigned. Use its first $m$ terms as the $u_i$ and the next $k=m^2$ as the $v_j$. Take all sums $u_i+v_j$ and increase each by less than $v_k/m^2$ so that all resulting numbers are rationally independent. This is possible successively since a finite rational span is countable. The perturbed terms form a null sequence and satisfy (3) with $d=k$.

For clarity, every finite subset $P$ of these terms of cardinality $M$ sufficiently large satisfies

$$
\log\frac{\operatorname{diam} P}{\min_{x\ne y\in P}|x-y|}\ \gg\ M^4 .
$$

Indeed each term has a support of two list indices before perturbation. For a pair let $l$ be the first differing support index. Its distance is between $w_l/2$ and $2w_l$, by the gap bound and the perturbation sizes. In the same block the perturbation difference is at most $v_k/4\le w_l/4$. In different blocks the leading index belongs to the earlier block and both perturbations are smaller than $w_l/4$. All later support terms together contribute at most $4w_l/1024$.

If the least and greatest first differing indices among pairs in $P$ are $a,b$, restriction to $[a,b]$ separates the supports. Thus $M\le(1+b-a+1)^2$ by counting subsets of size at most two. The aspect ratio is at least $2^{D_b-D_a}/4$, and $D_b-D_a\gg(b-a)^8$. This proves the bound. The increments can be increased further to force any prescribed lower growth rate for the aspect ratio.

For unperturbed two-summand examples use the union of the row blocks as $X$ and the union of the offset blocks as $Y$. Each summand has successive ratios tending to zero, and the same support count with one index gives a superquadratic logarithmic aspect ratio in each. This separates the hypotheses here from the preceding finite separation condition on one summand. The argument does not settle the case of two unrestricted summands or the universality of a sequence of isolated scales without the array structure.

[Back to overview](README.md)

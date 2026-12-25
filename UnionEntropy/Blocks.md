# Substitution by blocks of arbitrary cardinality

This extends [the increasing-family theorem](Increasing.md) to arbitrary finite blocks, without requiring their sizes to be powers of two.

**Theorem.** Let $\mathcal B_i$ on disjoint ground sets be finite union-closed families containing the empty set, each of size $N_i\ge2$. Suppose each satisfies the sharp law, meaning $H(X)\le h(p)\log_2 N_i$ at every marginal cap $p\le1/2$. Here $h$ is binary entropy in nats. Choose any nonempty increasing collection $U$ of nonempty subsets of the block indices. Form the family $S$ consisting of the empty set and every tuple of block choices whose set of nonempty indices belongs to $U$. Identify tuples with their unions. Then $S$ satisfies the sharp law. The empty set may also be removed.

Union closure follows by taking unions of active index sets. No independence of the random block choices is required. One may iterate the theorem, for example alternating it with the [activation rule](Serial.md) or taking blocks from the [order ideal theorem](Certificates.md). The proof uses real numbers $a_i=\log_2 N_i$ as dimensions.

## A partition sum on the indices

Write $N=\prod_i N_i$, $n=\sum_i a_i$, $m=|S|$, $a=\log_2 m$. It suffices to find nonnegative $w_i$ with $\sum_i a_i w_i=a$ such that

$$
Z(q)=1+\sum_{J\in U}\prod_{i\in J}\big((1+q^{w_i})^{a_i}-1\big)\le(1+q)^a
\quad(0<q\le1). \tag{1}
$$

Indeed let $J$ be the random active set, possibly empty. For each block condition on being active, with probability $s_i>0$. Its maximum conditional frequency is at most $p/s_i$. The [nonempty-row tangent bound](Synchronization.md) with $t=-w_i\ln q$ bounds its conditional entropy times $s_i$ by

$$
s_i\ln((1+q^{w_i})^{a_i}-1)-a_i w_i p\ln q .
$$

The bound remains true at $s_i=0$ with zero left side. Conditional subadditivity and forgetting the other indicators bound total entropy by $H(J)$ plus the sum of these expressions. Relative entropy on the index sets gives the bound $\ln Z(q)-ap\ln q$. Set $q=p/(1-p)$, with the zero case immediate. Empty deletion follows from [the same nonempty-row comparison](Synchronization.md).

## Product estimates with real dimensions

At bit parameters $r_i\in(0,1)$ take independent indicators with probabilities $\theta_i=1-(1-r_i)^{a_i}$. For any increasing event in these indicators let $f$ be its probability. Then

$$
\sum_i r_i\ln(1/r_i)\partial_{r_i} f\ge f\ln(1/f). \tag{2}
$$

Apply the indicator entropy estimate proved in [Increasing](Increasing.md) to the $\theta_i$. All partial derivatives in these parameters are nonnegative. It suffices that $\theta\ln(1/\theta)\le r\ln(1/r)\theta'(r)$ when $\theta=1-(1-r)^d$ and $d\ge1$. On dividing by $(1-r)^d$ and setting $y=-\ln(1-r)$ this is $G(dy)\le dG(y)$, where

$$
G(y)=(e^y-1)\ln(1/(1-e^{-y})).
$$

Indeed $G(0)=0$ by continuity and $G'(y)=e^y\ln(1/(1-e^{-y}))-1$ decreases, by the convergent series $\sum_{j\ge2}e^{-(j-1)y}/j$. As before, at common bias $r\le1/2$ we get $f(r)\le r^{-\log_2 f(1/2)}$.

Set $e=n-\log_2(m-1)$. When $ae\ge n$, use common weights $a/n$. At $x=q^{a/n}$ and $r=x/(1+x)$ the sum $Z-1$ is $(1+x)^n$ times the probability of $U$. Its probability at fair bit parameters is $(m-1)/N$. Thus $Z-1\le x^e(1+x)^{n-e}$, and exactly the sparse logarithmic derivative comparison in [Increasing](Increasing.md) proves (1). That calculation uses only $1\le a\le n$ and $ae\ge n$.

## The dense comparison

Suppose there are at least two blocks. Let $d_i$ be the probability of $U$ when indicator $i$ is forced on and all others are sampled at fair bit parameters. Write $\delta_i=-\log_2 d_i$. We claim that (1) follows if

$$
1/2\le w_i\le1,\qquad 1-w_i\le(\min_j w_j)\delta_i,\qquad\sum_i a_i w_i=a. \tag{3}
$$

Put $p_0=q/(1+q)$ and $r_j=q^{w_j}/(1+q^{w_j})$. Write $f_i$ for the probability with indicator $i$ forced on at these parameters. Differentiating (1)'s left side, the contribution to $qZ'$ from block $i$ is

$$
a_iw_i q^{w_i}(1+q^{w_i})^{a_i-1}\prod_{j\ne i}(1+q^{w_j})^{a_j}f_i .
$$

Set $c=\min_{j\ne i}w_j$ and $R=q^c/(1+q^c)=\max_{j\ne i}r_j$. By (2) and common-bias comparison, $f_i\le R^{\delta_i}$ and

$$
\frac{d\ln f_i}{d\ln q}\ge
\frac{c(1-R)}{\ln(1/R)}\ln(1/f_i)\ge c(1-R)\delta_i.
$$

Here $dr_j/d\ln q=w_jr_j(1-r_j)$ and $w/\ln(1+q^{-w})$ increases in $w$. Divide the contribution by $q(1+q)^{a-1}$. Its logarithmic derivative is at least

$$
-(1-w_i)(1-p_0)+(a_i-1)w_i(r_i-p_0)+
\sum_{j\ne i}a_j w_j(r_j-p_0)+c(1-R)\delta_i.
$$

The sum alone is at least $c(R-p_0)\ge(1-w_i)(R-p_0)$, so (3) makes this nonnegative. Thus $Z$ is convex as a function of $(1+q)^a$ and agrees with it at zero and one. This proves (1).

## Existence of weights

We may exclude the full product, for which subadditivity suffices. When every $N_i$ is a power of two, use the increasing family of bit strings on $n$ bits accepting exactly the prescribed nonempty patterns, together with the empty row. Its certificate from [Increasing](Increasing.md) can be averaged over permutations within each block by convexity of the exponential. The resulting equal weights within blocks give exactly (1).

With one or two blocks the theorem follows from products, [synchronization](Synchronization.md) or [serial activation](Serial.md). Indeed the only nonconstant possibilities on two bits with nonempty acceptance are AND, OR and a single designated bit. Assume at least three blocks, some $N_i$ not a power of two, and $ae<n$. Then $N\ge12$. If $m\le3$ the top belongs to $S$ and all nonempty rows share a point, so [the fractional cover bound](Certificates.md) applies. Assume $a\ge2$.

Put $M=N-m$, $\epsilon=M/N$, $k=-\log_2(1-\epsilon)=n-a$, $z_i=1-d_i$, $z=\max_i z_i$. For a uniform missing tuple (one outside $S$) let $D$ be the mean of the cost

$$
\sum_{i\text{ active}}\frac{a_i}{2(1-1/N_i)} .
$$

Each term is at least one by $1-2^{-x}\le x/2$ for $x\ge1$ (compare derivatives there). Conditioning on activity in a uniform product tuple gives

$$
\sum_i a_i z_i=2\epsilon D,\quad z\le\epsilon+1/N,\quad
D\ge\max(1,2-9n/(8M)). \tag{4}
$$

The middle inequality holds since forcing activity can only reduce the probability of failing $U$, which includes the empty tuple. For the last inequality only patterns with a single active block can cost less than two. Their total deficit below two for a given block of size $l$ is at most the positive part of $2(l-1)-(l/2)\log_2 l$, bounded by $(9/8)\log_2 l$. For $l=2,3$ this follows directly (use $3^{21}>2^{32}$). For $l\ge4$, $4(l-1)\le(l+2)\log_2 l$ by equality at four and comparison of derivatives, since the derivative of the right side is increasing there.

Set $\lambda=k/(2\epsilon D)$ and $w_i=1-\lambda z_i$. The sum condition follows from (4). Since $\delta_i\ge z_i/\ln2$, it suffices to prove

$$
\lambda z\le1/2,\qquad\lambda(\ln2+z)\le1. \tag{5}
$$

The ratio $k/(2\epsilon)$ increases by convexity and is at most one for $\epsilon\le1/2$. For $n\ge9/2$ we have $a>3$, since $2\le a\le3$ would give $a(n-a)\ge n$ by concavity, contradicting $ae<n$. Hence $k<a/(a-1)<3/2$ in this range. In particular $\epsilon<1-2^{-3/2}<13/20$ and $k/(2\epsilon)\le3/(4-\sqrt2)<7/6$.

* For $N\ge32$ and $\epsilon\le1/4$, $z\le9/32$ and $\lambda\le1$. For $1/4<\epsilon\le1/2$, $z\le17/32$ and $D\ge2-45/64$. For $\epsilon>1/2$, $z<13/20+1/32$ and $D\ge2-45/128$. Here $n/2^n$ decreases for $n\ge5$. All three bounds imply (5) using $\ln2<7/10$.
* For $N<32$ and four or more blocks, the only remaining sizes are $2,2,2,3$. Thus $N=24$, $n>9/2$. The total deficit in the proof of (4) is at most $3+4-(3/2)\log_2 3<37/8$ (use $3^{12}>2^{19}$). For $\epsilon\le1/4$, $z\le7/24$. For $1/4<\epsilon\le1/2$, $z\le13/24$ and $D\ge2-37/56$. For $\epsilon>1/2$, $z<13/20+1/24$ and $D\ge2-37/104$. These give (5) as well.
* With three blocks, if all pairs are accepted, only singleton patterns can be missing. Thus $\epsilon\le(\sum_i(N_i-1))/N\le1/3$, since the fraction decreases in each size and the smallest remaining sizes are $2,2,3$. Then $z\le5/12$ and $\lambda\le(3/2)\log_2(3/2)<8/9$ (use $3^{27}<2^{43}$), giving (5).
* With three blocks and a missing pair, if a singleton is accepted it must be the remaining block. The whole rule is then that this block be active, which is [serial activation](Serial.md) with the other two as a product output. If no singleton is accepted, there are zero, one or two accepted pairs. Zero is synchronization of all blocks. One is synchronization of the required pair followed by serial activation of the remaining block. Two is synchronization of their common block with the product of the other two, required to be nonempty.

This completes the proof. Only the block sizes and the individual sharp laws enter the construction. An arbitrary union-closed collection of active patterns need not be increasing, and that hypothesis was essential in (2) and the link comparisons.

# Fröberg's conjecture up to every fixed proportion below twice the least degree

**Theorem.** Fix the number $n\ge5$ of variables and any $0<\epsilon<1$. Over any infinite field, if the least generating degree $d$ is sufficiently large in terms of $n,\epsilon$, the Fröberg prediction for a general list of forms of arbitrary prescribed degrees $d_i\ge d$ holds simultaneously for all
$$
                        t\le (2-\epsilon)d .
$$
The number of generators is unrestricted. In particular if at least $2^{n-1}+1$ generators have the least degree, the **entire Hilbert series** is as predicted for all sufficiently large $d$ depending only on $n$. The threshold in this argument is ineffective.

Indeed put $m=n-1$, $N_j=\binom{j+m}{m}$ for $j\ge0$ and zero otherwise. Up to the indicated bound the prediction is $\max(0,N_t-\sum_i N_{t-d_i})$. For the last assertion choose $\epsilon>0$ so small that $((2-\epsilon)/(1-\epsilon))^m<2^m+1$. Then at $t=\lfloor(2-\epsilon)d\rfloor$ we have $N_t/N_{t-d}<2^m+1$ for large $d$, forcing vanishing from this degree onward.

This fixes the number of variables and lets generator degrees grow. Compare the asymptotic regime of [Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872) where the number of variables grows. We use the rank-stratum reduction of [the uniform interval theorem](GeoFroberg.md). Its key inequality concerns products of two spaces missing the same number of dimensions. Large deficits are controlled by ordinary volume. Small deficits may concentrate on faces of different dimensions, so they require a separate argument.

## Product bound

For fixed $m$ and $\delta>0$, let $e,D$ be positive integers with
$$
             (1+\delta)e\le D\le6e,\qquad T=e+D .
$$
For all sufficiently large $e$, subspaces $U,V$ in degrees $e,D$ of common codimension $k$ satisfy
$$
              \operatorname{codim}(UV)\le k N_T/N_e.            \tag{1}
$$
Together with the uniform interval theorem for $D\ge6e$, this suffices. Indeed for each contributing generator set $D=d_i$, $e=t-d_i$. If $e>0$ then $D/e\ge 1/(1-\epsilon)$, and when $D<6e$ we have $e>d/6$. Degree zero is trivial. The incidence argument there applies verbatim since it uses only (1) at each pair.

By leading monomials and omitting the last coordinate it suffices to prove the sumset assertion for
$$
 A\subseteq\Delta_e,\qquad B\subseteq\Delta_D,\qquad
 \Delta_j=\{u\in\mathbb N^m: |u|=\sum_i u_i\le j\},
$$
where $\mathbb N$ contains zero. Each set misses $k$ points of its simplex. Write $C=A+B$ in $\Delta_T$. We need $|\Delta_T\setminus C|\le k N_T/N_e$. Assume $0<k<N_e$.

We may arrange that all three complements are downsets within their simplices for coordinatewise order. To justify this, compress each fiber of $A,B$ parallel to one coordinate toward its highest possible value in its own simplex. For each resulting sum fiber, all contributing interval sums end at the same highest value in $\Delta_T$. The longest of their lengths is a lower bound for the original fiber size by the one-dimensional sumset inequality. Thus no sumset size increases. Iterate until stable, which happens since any change increases the sum of the coordinate totals in $A,B$. The resulting $C$ is itself upward closed inside $\Delta_T$, since for a sum below total degree $T$ at least one summand may be increased in any coordinate.

Suppose the bound fails along a sequence $e\to\infty$. Pass to a subsequence with $D/e\to c\in[1+\delta,6]$ and $k/N_e\to q$.

## Deficits of positive density

If $q>0$, apply Brunn–Minkowski in $\mathbb R^m$ to the unions of unit cubes based at $A,B$. Their sum is contained in the union of cubes based at $C+\{0,1\}^m$. Enlarging $C$ successively by each binary segment adds only $O_m(T^{m-1})$ points. Indeed every fiber in the next direction is a union of at most $2^m$ intervals, since the original fibers are intervals. Thus
$$
          |C|\ge \big(|A|^{1/m}+|B|^{1/m}\big)^m-O_m(T^{m-1}).
$$
On division by $N_T$ the lower limit is at least
$$
          \left(\frac{(1-q)^{1/m}+c(1-q/c^m)^{1/m}}{1+c}\right)^m>1-q .
$$
This contradicts the assumed failure, even for $q=1$.

## A bound in the nonnegative orthant

We recall a volume inequality for finite downsets $K,L\subset\mathbb N^j$ with $j>0$. Let $M$ consist of the points of $\mathbb N^j$ that are not sums of an element outside $K$ and an element outside $L$. Then
$$
                         |M|^{1/j}\le |K|^{1/j}+|L|^{1/j}.       \tag{2}
$$
Indeed fill each downset with half-open unit cubes. If a point in the filled $M$ were a sum of two nonnegative real points outside the filled $K,L$, its integer part would dominate the sum of their integer parts, an impossibility since the two complements are upward closed. Along each ray in the orthant the radial length of the filled $M$ is therefore at most the sum of the other two lengths. Integrating in polar coordinates and applying the triangle inequality in $L^j$ gives (2). Finiteness follows also by splitting a sufficiently large coordinate in two.

## Deficits of zero density

Suppose $q=0$. Place point masses $1/k$ at each missed point of $A,B,C$ divided coordinatewise by $e,D,T$ respectively. The first two measures are probabilities, while the third has bounded mass. Indeed for a uniform count vector of total $T$ in $m+1$ coordinates (restoring slack), splitting the counts by a uniform submultiset of size $e$ gives uniform counts in each of the two smaller simplices. This follows by first sampling a uniform probability vector and then drawing $T$ labels, as in the uniform interval proof. If a point is missed, at least one summand must be missed. The third mass is at most $N_T(1/N_e+1/N_D)$. Pass to simultaneous weak limits $\mu_A,\mu_B,\mu_C$ on the closed real unit simplex.

Each limit is supported on the union of coordinate hyperplanes and gives zero mass to the top face $\sum z_i=1$. For the first statement a missed point with all coordinates at least a fixed positive fraction of the scale forces the entire box below it to be missed, contradicting the vanishing density. For the second, in a strip of width $\rho<1/2$ in coordinate sum near the top, some coordinate is at least $1/(2m)$. Fix the other coordinates and work at scale $l$ equal to $e,D$ or $T$. If there is such a missed point, the fiber has at least $l/(2m)$ missed points and at most $\rho l+2$ in the strip. Summing over coordinates bounds the strip mass by $O_m(\rho+1/l)$ times the total mass. This yields the assertion by using relatively open strips and passing to the limit.

Partition the remaining boundary by the set of coordinates that vanish. For a fixed part $F$, write $j\ge1$ for their number and $h=m-j$. We claim
$$
 \mu_C(F)^{1/j}
 \le \big((1+c)^h\mu_A(F)\big)^{1/j}
       +\big((1+1/c)^h\mu_B(F)\big)^{1/j}.                    \tag{3}
$$

First keep the $h$ positive coordinates in an open region $O$ whose closure is compactly contained in the positive orthant with coordinate sum strictly below one. For $h=0$ use the singleton in dimension zero with volume one. Restrict the $j$ other coordinates at output scale to integers between zero and $\lfloor\rho T\rfloor$. Choose $\rho>0$ sufficiently small that this entire box fits at either input scale over a small neighborhood of $\overline O$, possible because both scale ratios are bounded and there is fixed slack.

For each vector $v$ of positive integer coordinates with $v/T\in O$, consider the half-open cell
$$
            \prod_{i=1}^h[(v_i-1)/T,v_i/T).
$$
At each $z$ in it set $a=\lfloor e z\rfloor$, $b=\lfloor D z\rfloor$. Then $a+b\le v$. Use (2) in the $j$ remaining coordinates with the missed input fibers over $a,b$ intersected with the same box $[0,\lfloor\rho T\rfloor]^j$. These intersections are finite downsets. Every missed output point in the box over $v$ belongs in its remaining coordinates to $M$ of (2). Indeed any decomposition of those coordinates uses summands in the box, and if both input points were good their sum could be increased in the positive coordinates from $a+b$ to $v$ while staying in the simplex, contradicting that the output is missed.

Apply the $L^j$ triangle inequality to (2) on the union of these cells, with integration measure $T^h\,dz/k$. The left side bounds from above the $j$th root of the output mass being counted. The first term on the right is at most the $j$th root of $(T/e)^h$ times the input mass in a neighborhood of $\overline O$ with the remaining coordinates at most $\rho T/e$, where the factor and the mass are both inside the root. This follows since each possible $a$ is used on a region of volume at most $e^{-h}$. The second term has the corresponding bound for $B$.

Use the open output region with the small coordinates strictly below $\rho$ and the input regions with closed neighborhoods of $\overline O$ and small coordinates at most $7\rho$. The latter contain the needed input sets for large scales. Weak convergence bounds the open output mass by the lower limit and the upper limits on the inputs by the closed masses. Shrink the neighborhoods and let $\rho$ decrease to zero. This bounds the mass over $O$ by the expression in (3) using input masses over $\overline O$. Exhaust the positive open simplex by such $O$ to obtain (3).

Finally use convexity with weights $1/(1+c)$ and $c/(1+c)$ on the two terms of (3). Since $h+j=m$, this gives
$$
            \mu_C(F)\le (1+c)^{m-1}\mu_A(F)
                         +(1+1/c)^{m-1}\mu_B(F).
$$
Summing over the finitely many parts yields
$$
       \mu_C(\Delta)\le(1+c)^{m-1}+(1+1/c)^{m-1}
                         <(1+c)^m,
$$
where $\Delta$ denotes the closed real unit simplex. The strict inequality uses $c>1$. But failure of (1) gives total output mass greater than $N_T/N_e$ along the sequence, with limit at least $(1+c)^m$. This contradiction proves the product bound and the theorem.

## Independence all the way to the first Koszul degree

**Further theorem.** Fix $n\ge5$. Over any infinite field, for all sufficiently large $d$, any general list of at most $2^{n-1}-1$ forms of degree $d$ has no nontrivial homogeneous relation of total degree below $2d$.

It suffices to prove independence at $T=2d-1$ since multiplying a relation preserves it. In the incidence argument of [the uniform interval theorem](GeoFroberg.md) with $e=d-1$ we now need only
$$
                  \dim UV\ge (2^m-1)\dim U ,                    \tag{4}
$$
where $m=n-1$ and $U\subset R_{d-1},V\subset R_d$ have equal codimension $k$. Indeed for $r\le 2^m-1$ the dimension of the rank stratum minus $r k$ is then bounded above by $N_T-r N_e-1$, which suffices since $N_T/N_e\to 2^m$.

Use leading exponent sets $A,B$ as before, now compressing toward **smaller** coordinates. In the homogeneous representation in $m+1$ coordinates compress in each pair of coordinates toward the later variable, preserving their sum and fixing the other coordinates. On a sum fiber the compressed interval sums have the same favored endpoint, so the previous argument applies. Iterating terminates by the sum of the variable indices weighted by exponents. Omit the last variable. The sets are now downsets. Moreover, if a vector in $B$ has first coordinate $b$, every vector in $\Delta_b$ belongs to $B$ by distributing the $b$ units to later variables and transferring excess to slack. Thus $N_b\le |B|$.

Put $A_0=|A|$, $B_0=|B|$ and $M_d=N_d-N_{d-1}=\binom{d+m-1}{m-1}$. We have $B_0=A_0+M_d$. The empty $A$ is trivial. For $0<A_0\le M_d/2^m$ even a single translate of $B$ proves (4).

Let $B^\circ$ be the elements with every coordinate positive. Then
$$
            |A+B|\ge \left(A_0^{1/m}+|B^\circ|^{1/m}\right)^m
$$
when $B^\circ$ is nonempty. Indeed sum the unit cubes based at $A$ with those based at $B^\circ-\mathbf 1$. Integer parts of their sums belong to $A+B$ because each coordinate of the $B$ summand can be lowered by one independently. Brunn–Minkowski gives the inequality.

If (4) failed along arbitrarily large $d$, pass to a subsequence on which $A_0/M_d$ either tends to infinity or stays bounded above, and is at least $2^{-m}$. In the first case deleting coordinate faces costs at most $m M_d=o(A_0)$. In the second, $B_0=O(d^{m-1})$ so the bound $N_b\le B_0$ makes the first coordinate uniformly $o(d)$. The first coordinate face costs at most $M_d$. Every other coordinate face then has only $o(d^{m-1})$ elements by counting the possible first coordinates and the remaining $m-2$ free coordinates. In either case $|B^\circ|\ge (1-o(1)) A_0$. The displayed inequality contradicts failure of (4).

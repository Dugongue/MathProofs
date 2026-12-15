# Superpolynomially many exact powers before any improvement

All graphs are finite, simple and nonempty. Write $F^j$ for the strong power and $\alpha_j(F)$ for its independence number. A code consists of words any two of which have distinct nonadjacent letters in some position. The maximum code size is $\alpha_j(F)$, and the Shannon capacity is $\Theta(F)=\sup_j\alpha_j(F)^{1/j}$. The limit exists by supermultiplicativity.

## Theorem 1

There is an absolute $c>0$ with the following property for every sufficiently large $N$. Put $L=\lfloor N^{c\log N}\rfloor$. On a common labeled set of $N$ vertices there are connected graphs of diameter two with a common independent set $I$ of size $R\ge2$ such that

* for every $1\le n\le L$, **the unique maximum code is $I^n$** in every graph,
* at least $L$ distinct capacities occur, all rational with the same reduced denominator at least $L$, all strictly between $R$ and $R+1/L$,
* one additional graph has capacity exactly $R$ and the same unique maximum codes through length $L$.

Thus even seeing every optimal word for this many lengths does not decide whether there will ever be an improvement over the one-letter rate. The gaps here are small. The assertion concerns exact determination.

The [symplectic construction](Capacities.md) without a join admits determination of the whole sequence from $O(\log^2 N)$ initial powers. We add just one join with an independent set. The resulting class has worst-case prefix length $N^{\Theta(\log N)}$ for determining rational capacities under a rationality promise, as proved below.

For background see [Alon and Lubetzky](https://arxiv.org/abs/cs/0608021) on irregular initial powers and the [initial powers note](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/) on forcing all maximum codes to be pure. We will use a different estimate for nearly equal capacities. It relies on a correlated choice of components of a disjoint union.

## 1. Joins and partially specified words

Write $E_R$ for $R$ isolated letters, and $E_R\vee X$ for the graph adding all edges between these and $X$. An $X$-letter can never distinguish itself from an $E_R$-letter.

A partial word has some specified letters and wildcards elsewhere. Two partial words must be distinguished on a position specified in both. For any code of partial words over $X$, writing $r(w)$ for the number specified, we have

$$
\sum_w\Theta(X)^{-r(w)}\le1.
$$

Indeed for every $0<t<\Theta(X)$ there is a constant $b>0$ with $\alpha_j(X)\ge b t^j$ for every $j\ge0$, using $\alpha_0=1$. Concatenate $h$ arbitrary members of the partial code of length $n$. Fill the remaining wildcards in each concatenation with an optimal ordinary code on those positions. Distinct concatenations retain a distinguishing position. The resulting code has size at least $b(t^n\sum_w t^{-r(w)})^h$ and at most $\Theta(X)^{nh}$. Take $h$th roots, pass to the limit and then let $t$ increase to capacity.

In any code of length $n$ on the join, fix $y\in I^n$ where $I=V(E_R)$. Keep the words agreeing with $y$ at their $I$-positions, then erase these positions to wildcards. This gives an injective projection onto an $X$ partial code. Each original word appears for exactly $R^{r(w)}$ choices of $y$. When $R\ge\Theta(X)$ the inequality proves $\alpha_n\le R^n$. More generally replace $R$ by the weight $M=\max(R,\Theta(X))$ in the partial code inequality. Summing gives $\sum_w(R/M)^{r(w)}\le R^n$, so the code has size at most $M^n$. Both subgraphs are present, proving

$$
\Theta(E_R\vee X)=\max(R,\Theta(X)).
$$

For a particular $n$, to prove uniqueness of $I^n$ it suffices to give a **strict** bound $\sum_w R^{-r(w)}<1$ for every nonempty partial code with all $r(w)>0$. A partial code containing the all-wildcard word must consist of that word alone. Any use of $X$ makes the total inequality strict for at least one $y$.

## 2. Two bounds on the same partial code

Use the 63-letter pair $G,H$ of the [mixed-power proof](Capacities.md). We need three elementary properties proved there.

* $\alpha(G^i)=\alpha(H^i)=7^i$.
* Both graphs admit random cliques covering each vertex with probability $1/9$.
* $\alpha(G^i H^j)=\min(7^i9^j,9^i7^j)$, with multiplication denoting strong product.

Let $X$ be a disjoint union of labeled components $C$ of the form $G^{i_C}H^{j_C}$, including repetitions. Write $d_C=i_C-j_C$. For now assume $1\le |d_C|\le m$. Put

$$
f(x)=\sum_C x^{i_C}(63/x)^{j_C}.
$$

Suppose $f'(t)=0$ at $t=7+1/a$ for an integer $a\ge2$. Then $T=f(t)=\Theta(X)$ by the mixed-power proof. Under the law

$$
p_C=t^{i_C}(63/t)^{j_C}/T
$$

the random variable $d_C$ has mean zero.

Fix a string of component labels $C_1,\dots,C_n$. Keep the partial words whose specified letters belong to the indicated components at their positions. For a retained word let $g,h$ be the total numbers of elementary $G,H$ positions in its specified letters. Then

$$
\sum_{\rm retained}7^{-g}9^{-h}\le1,\qquad
\sum_{\rm retained}9^{-g}7^{-h}\le1.
$$

To see the first bound, independently choose a random clique on each elementary $H$ position and keep words passing these tests wherever specified. Each survives with probability $9^{-h}$. Surviving words must be distinguished on their $G$ positions. Fill unspecified $G$ positions with any letters from a fixed seven-letter independent set. If there are $g_0$ available $G$ positions across the full string, a word now gives $7^{g_0-g}$ words in a code of size at most $7^{g_0}$. Take expectations. The other inequality follows by swapping the graphs.

Under independent component choices with law $p$, the expected contribution of a partial word to a convex combination of the two left sides is

$$
T^{-r} B(D),\qquad D=g-h,\qquad
B(D)=\lambda e^{uD}+(1-\lambda)e^{-vD},
$$

where $r=r(w)$, $u=\ln(t/7)$, $v=\ln(9/t)$ and $\lambda=v/(u+v)$. Thus $B(0)=1$ and $B'(0)=0$. For nonzero integers $D$ we have

$$
B(D)\ge 1+1/(200a).
$$

Indeed convexity reduces the check to $\pm1$. On $[-1,1]$ the second derivative is at least $e^{-(u+v)}uv=(7/9)uv$, with $u\ge1/(8a)$ and $v\ge1/6$. The remaining difficulty is the balanced case $D=0$.

## 3. Correlating the component labels

Tilt the product law of the $n$ component labels by the following real density, where $\mathrm i^2=-1$.

$$
1+\beta\left(\operatorname{Re}\prod_{\nu=1}^n(1+\mathrm i z d_{C_\nu})-1\right),
\qquad z=\frac{1}{10m\sqrt n},\qquad \beta=\frac{1}{10000a}.
$$

Its expectation is one by independence and mean zero. The modulus of the product is at most $\exp(nz^2m^2/2)<2$, so the density is positive. For a partial word the probability of matching its labels is multiplied by the same expression with the product restricted to the specified positions. All other factors integrate to one.

For $D\ne0$ this correction is at least $1-3\beta$, so the corrected $B(D)$ exceeds $1+1/(400a)$. For $D=0$ write $S=\sum_{\rm specified} z^2 d_C^2$. Then $rz^2\le S\le1/100$. The restricted product has modulus at least $1+S/4$ by the bound $\ln(1+x)\ge x/2$ on $[0,1]$. Its argument can be chosen of magnitude at most $S/30$, since the linear terms sum to zero and $|\arctan x-x|\le |x|^3/3$ with $|x|\le1/10$. Consequently its real part is at least $1+S/5$ by the cosine bound. Here the correction itself is at least $1+\beta rz^2/5$.

Averaging the same two partial code bounds under this law therefore gives

$$
\boxed{\ \sum_w T^{-r(w)}
 \left(1+\frac{r(w)}{5\,000\,000\,a m^2 n}\right)\le1.\ }
$$

This is a finite-length improvement over the capacity bound. All specified components must have nonzero imbalance for the lower bound on $S$.

**Delay criterion.** If $R<T$ and

$$
n(T/R-1)\le\frac{1}{20\,000\,000\,a m^2},
$$

then $I^n$ is the unique maximum code in the join. Indeed $(T/R)^r\le1+2r(T/R-1)$ for $1\le r\le n$ by the exponential bound. This is strictly below the factor in parentheses. Section 1 applies.

## 4. A common interval of invisible improvements

Set $a=2^s$, $k=2^{s^2}=a^s$ and $m=s+1$. For each odd $1\le h<2^{s^2/2}$ apply the [residue interpolation](Capacities.md) with digit length $s$ and residue $h/k$. Stop **before** adding isolated vertices. The resulting $X_h$ has only pure powers $G^i$ for $1\le i\le m$ and copies of $H$. It has a stationary point at $7+1/a$, and its capacity $T_h$ has fractional part $h/k$. Both its order and its capacity are at most $2^{Cs}$ for an absolute constant $C$, by the bounds there.

There are at most $2^{Cs}$ integer parts. A single integer $R$ therefore occurs for at least $2^{s^2/2-O(s)}$ choices of $h$. It is at least two since every $X_h$ contains $H$. For all those choices

$$
0<T_h-R<2^{-s^2/2}.
$$

For every $n\le2^{s^2/3}$ the delay criterion holds for large $s$, since $2^{-s^2/6}2^s(s+1)^2$ tends to zero. Joining each $X_h$ to $E_R$ preserves $T_h$ and forces precisely the same unique maximum codes through these lengths.

Take $s=\lfloor(\log_2 N)/(C+2)\rfloor$. Pad the joins to order $N$ with universal vertices. They cannot distinguish letters, and any maximum code using one could replace that occurrence by two different old letters in two separate versions of the code, preserving cardinality and giving two different maximum codes on the old alphabet after replacing all other new letters. Thus uniqueness persists whenever the old maximum is unique. Capacity is unchanged. The comparison graph uses just $E_R$ with universal padding. All graphs have diameter two and may use the same labels on $I$. Decreasing the absolute constant $c$ if necessary proves Theorem 1.

In particular, the least improving power of a graph with $\Theta>\alpha$ has **no polynomial upper bound** in graph order. This remains true with rational capacity, a unique maximum independent set and diameter two.

## 5. Matching order of the prefix bound under a rationality promise

Let $\mathcal J$ consist of joins $E_R\vee P(G,H)$ with arbitrary nonzero nonnegative integer polynomials, also permitting an empty independent side and universal padding. For graphs of this class on at most $N$ vertices and of rational capacity, $N^{O(\log N)}$ initial independence numbers determine the capacity uniquely. In view of Theorem 1 this is the correct order in the exponent.

Indeed write $d=\lfloor\log_{63} N\rfloor$. In the [mixed-power minimization formula](Capacities.md), each draw has difference bounded by $d$. At a minimum in $(7,9)$ its mean is zero. At seven it is nonnegative, and at nine nonpositive. Chebyshev's inequality puts at least half the mass within $2d\sqrt n$ of the mean sum, including the trivial constant case. In the direction of a nonzero mean at an endpoint the true mixed-power contribution equals its interpolated value. In the unfavorable direction the ratio is at least $(7/9)^{2d\sqrt n}$ on the indicated event. Thus, using also the independent side when it dominates,

$$
\alpha_n^{1/n}\ge\Theta\exp\left(-\frac{\ln 2}{n}
-\frac{2d\ln(9/7)}{\sqrt n}\right).
$$

The denominator bound in that same proof and the maximum formula of Section 1 give a common denominator *bound* $B=N^{O(\log N)}$ for rational capacities in this class. Distinct rationals of denominators at most $B$ differ by at least $B^{-2}$. Since $\Theta\le N$, taking $n$ larger than a sufficiently large absolute multiple of $N^2(d+1)^2 B^4$ makes the interval of possible capacities from the displayed estimate shorter than $B^{-2}$. In fact that one power then suffices.

These conclusions leave arbitrary graphs outside the class unrestricted. A finite cutoff for fixed order exists abstractly because there are only finitely many graphs and distinct capacities force some different term. This observation alone supplies no effective general bound.

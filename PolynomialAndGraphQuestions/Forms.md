# Two-variable level hit numbers and weighted file placements

We give the following results on the questions in [Barrese, Loehr, Remmel and Sagan, §§9.2–9.3](https://arxiv.org/pdf/1308.4081#page=29) and [Barrese, §5](https://math.colgate.edu/~integers/y58/y58.pdf#page=12).

* The original two-variable level hit numbers are all coefficientwise nonnegative exactly on singleton boards. Every nonsingleton board already has a negative coefficient after identifying the two variables.
* There is a signed two-variable file placement factorization for all Ferrers boards. We characterize when all its coefficients in the falling factorial basis have nonnegative Laurent coefficients. This holds exactly when the shifted column heights can be rearranged to give a singleton board.
* On singleton boards, a sign-reversing involution explains the cancellation in Barrese’s file placement classes, preserving the two exponents. For the original weights, every class with $r$ rooks in the specified level can be partitioned into strictly smaller zero-sum parts if and only if $m\ge3$ and $r\ge3$.

Fix a positive integer $m$. A Ferrers board $B=(b_1,\ldots,b_n)$ has weakly increasing column heights from left to right, with rows numbered from the bottom. Levels are successive blocks of $m$ rows, starting with rows $1,\ldots,m$. A singleton board has at most one column meeting any given level in strictly between zero and $m$ cells. A file placement uses distinct columns. An $m$-level rook placement also uses distinct levels.

For integer $u$ put

$$
[u]=[u]_{p,q}=\frac{p^u-q^u}{p-q},
\qquad
[x]_{\downarrow j,m}=\prod_{i=0}^{j-1}[x-im],
\qquad D_j=\prod_{a=1}^j[ma].
$$

These are Laurent polynomials for integer arguments, since $[-u]=-(pq)^{-u}[u]$ for $u>0$.

## 1. The hit classification

Here assume $b_n\le mn$. In a level rook placement $P$, strike out in each rook’s level all cells of $B$ in columns strictly to its right. Of the unstruck unoccupied cells let $\beta$ count those below a rook in their own column, and let $v$ count all others. The [Briggs–Remmel weights as given in equation (4)](https://arxiv.org/pdf/1308.4081#page=9) are

$$
R_k(B)=\sum_{|P|=k} p^{\beta(P)-m\sum_{u\in P} c(u)}q^{v(P)},
$$

where $c(u)$ is the column of rook $u$. Use the normalization of [equation (18) and the question immediately after it](https://arxiv.org/pdf/1308.4081#page=30),

$$
\sum_{i=0}^n h_i(p,q)X^i
=\sum_{k=0}^n
 R_k(B) D_{n-k}\,
 p^{m(kn-\binom k2)}
 \prod_{\ell=n-k+1}^{n}(X-q^{m\ell}p^{m(n-\ell)}).
\tag{1}
$$

All $h_i$ are polynomials since the sum of $k$ distinct column indices is at most $kn-\binom k2$. Nonnegativity in the singleton case is the Briggs–Remmel theorem recalled at the same reference.

For a cell $u$ of $B$ let $\delta(u)$ count the missing cells in its level in columns strictly to its right, out of $m(n-c(u))$ possible cells. Put $\delta(P)=\sum_{u\in P}\delta(u)$. Since the struck portions are disjoint and contain no rooks,

$$
\beta(P)+v(P)-m\sum_{u\in P}c(u)
=|B|-k-mnk+\delta(P).
\tag{2}
$$

Set $p=q=t$ and $X=t^{mn}z$. For $H=|B|+m\binom{n+1}2-n$, equations (1) and (2) give

$$
t^{-H}\sum_i h_i(t,t)t^{mni}z^i
=\sum_{k=0}^n m^{n-k}(n-k)!
   \sum_{|P|=k}t^{\delta(P)}(z-1)^k .
\tag{3}
$$

Indeed $D_{n-k}$ contributes degree $m\binom{n-k+1}2-(n-k)$ in $t$, and every factor in the last product of (1) contributes degree $mn$. Equivalently the right side of (3) sums over full placements in the rectangle the product of $1+t^{\delta(u)}(z-1)$ over their hits. Every $k$-rook placement has exactly $m^{n-k}(n-k)!$ completions.

For **each** attained positive deficit $d$, the coefficient of $t^d$ on the right of (3) is a nonzero polynomial in $z$, since it is a positive sum of powers of $z-1$. Its value at one is zero because the exponents $k$ in this sum are positive. Thus it has a negative coefficient of some $z^i$. The corresponding $h_i(t,t)$ has a negative coefficient, which forces one in $h_i(p,q)$. If a level contains two partial columns, a single rook in the earlier partial column has positive deficit. Conversely a singleton board has only zero deficits. This proves the classification.

There is a normalization difference in the later [equation (6.1) of *Bijections on m-level rook placements*](https://arxiv.org/pdf/1508.05944#page=21). It prints $k(m-k)$ in place of $k(n-k)$ in the exponent $m(\binom{k+1}2+k(n-k))$. If read literally with the same rook weights, this changes $\delta(P)$ in (3) to $\delta(P)+mk(m-n)$. The argument works for any **nonzero** attained exponent, even negative ones. For $m\ne n$ a nonempty board has a rook in its last column, giving exponent $m(m-n)\ne0$. Under that literal convention simultaneous positivity holds only for the empty board or for a singleton board with $m=n$.

## 2. A two-variable file weight

We now allow arbitrary Ferrers heights. The ordinary file weight in [Theorem 6.1](https://arxiv.org/pdf/1308.4081#page=16) is the product over rows of

$$
\prod_{i=0}^{y-1}(1-mi)
$$

for a row with $y$ rooks. The obstacle raised in [§9.2](https://arxiv.org/pdf/1308.4081#page=29) concerns summing deformed row contributions independently of row occupancies. We allow each contribution to use the cumulative occupancies above and below its row, so the sum telescopes.

Read a file placement $F$ from left to right. In column $j$, let $y_r$ be the number of earlier rooks in row $r$ and write

$$
d_r=1-my_r,\qquad S_j=\sum_{r=1}^{b_j}d_r.
$$

If $a$ rooks have occurred before this column, then $S_j=b_j-ma$ by the Ferrers property. Give this column weight

$$
w_j(F)=
\begin{cases}
q^{S_j},&\text{empty},\\
p^{-mj}p^{\sum_{r<u}d_r}q^{\sum_{u<r\le b_j}d_r}[d_u],
   &\text{rook in row }u.
\end{cases}
\tag{4}
$$

All row sums here are within the current column. Define $F_k(B;p,q)=\sum_{|F|=k}\prod_j w_j(F)$. At $p=q=1$ each bracket specializes to its integer argument, giving the ordinary file weight term by term.

**Factorization.** For all integers $x$,

$$
\boxed{
\sum_{k=0}^n
p^{xk+m\binom{k+1}2}F_k(B;p,q)[x]_{\downarrow n-k,m}
=\prod_{j=1}^n[x+b_j-m(j-1)].
}
\tag{5}
$$

Indeed, the identity $[A+C]=p^A[C]+q^C[A]$ holds for integers of either sign. Its iteration gives

$$
[S_j]=\sum_{u=1}^{b_j}
p^{\sum_{r<u}d_r}q^{\sum_{u<r\le b_j}d_r}[d_u].
$$

At column $j$ let $e=j-1-a$ be the number of earlier empty columns. Expand its factor on the right of (5) as

$$
[x-me+S_j]=p^{x-me}[S_j]+q^{S_j}[x-me].
$$

Use the first term for a rook, with the iterated expansion choosing its row, and the second for an empty column. Each empty column contributes (4) times the next factor in the falling factorial. At the $i$th occupied column we have $e=j-i$, so its contribution is (4) times $p^{x+mi}$. The factor being expanded is independent of the preceding choices. Multiplication proves (5).


## 3. A signed interpretation and a bijection for the canceled terms

Suppose $B$ is singleton. On a level rook placement, (4) gives exactly the Briggs–Remmel term in $R_k$. In fact, each earlier rook strikes a full level of every later column. That level has total $d_r$ sum zero in the current column. If the current column has a rook, these earlier levels lie wholly above or wholly below it, and its own level has no earlier rook. Thus the sums of the $d_r$ count exactly the unstruck cells above and below, or all unstruck cells for an empty column.

For file placements failing the level condition we use [Barrese’s classes](https://arxiv.org/pdf/2312.10855#page=5). Fix a level with the fewest rooks among levels with at least two, breaking ties by taking the lowest. Fix all cells of rooks outside this level, all its rook columns, and the row of its leftmost rook. Let $r\ge2$ be its number of rooks. All $r-1$ other rooks can move freely within that level, because their columns contain it fully. The choices form a class of size $m^{r-1}$. For $m=1$ all these placements have weight zero. Below take $m\ge2$.

We construct a weight-preserving matching of the positive and negative copies in the Laurent expansion of (4) on this class, where weight refers to the unsigned monomial. Use the signed unit steps below to distinguish the copies. This also gives a common combinatorial interpretation of the positive and negative contributions in the [last question of Barrese, §5](https://math.colgate.edu/~integers/y58/y58.pdf#page=12).

The factors from columns outside the moving rook columns are fixed. Indeed before the first moving rook there is no change, and afterwards the chosen level occurs in full. Only the total of its $d_r$ values can affect a column with a rook in another level or no rook at all. In each moving column the factors from outside the chosen level are fixed as well. Thus we may work just with the within-level part of (4), holding fixed all choices of signed terms from the other factors.

Consider the $i$th rook of this level in left-to-right order, $2\le i\le r$. With earlier rows specified, write $d_1,\ldots,d_m$ for the current values in this level, indexed locally from the bottom. Form a walk on the integer line starting at zero. For row $j$ take $d_j$ upward unit steps if positive, or $-d_j$ downward steps if negative. Its endpoint is

$$
S=m-m(i-1)=m(2-i),
$$

independently of the earlier choices. A decorated choice of row is precisely one unit step in its portion of the walk. A step across the edge $[a,a+1]$ has weight

$$
\pm p^a q^{S-1-a},
$$

positive going up and negative going down. To see this, if the portion starts at $b$ then its row contributes $p^b q^{S-b-d_j}[d_j]$. Expand the bracket using $[-u]=-(pq)^{-u}[u]$ for negative arguments. The resulting signed terms are exactly the steps just described.

For each integer edge, pair its upward and downward crossings in order of occurrence within each direction. The net crossing counts are determined by the endpoints. Thus there is just one unpaired downward step for each $a=S,\ldots,-1$, and no other unpaired steps. For $i=2$ all steps pair.

Start at the last decorated rook. If its chosen step is paired, replace it by its partner. Otherwise record its edge and proceed to the previous decorated rook, stopping at the first paired choice, which exists by $i=2$. Replace that choice by its partner. Now rebuild all subsequent choices in forward order, using the unique unpaired crossing at each recorded edge in the new walk. The permitted edges depend only on the step index $i$, so rebuilding is always possible. Each step specifies both the rook row and its decoration. The resulting operation is an involution, since the same suffix is unpaired and the changed pair is read against the unchanged earlier prefix. It preserves both exponents and reverses precisely one sign.

At $p=q=1$ the decorated copies of any placement all have its sign, with cardinality the absolute value of the ordinary file weight. Hence the unsigned decorated pairs themselves form a set counted once from either sign. At general $p,q$ this proves

$$
F_k(B;p,q)=R_k(B)\qquad\text{for every singleton board}.
\tag{6}
$$

## 4. Exact positivity criterion for the file coefficients

Set $\alpha_j=b_j-m(j-1)$. Let $t$ be the largest integer such that the multiset of the $\alpha_j$ contains all $-mi$ for $0\le i<t$, allowing $t=0$. The following are equivalent.

1. Every $F_k(B;p,q)$ has nonnegative Laurent coefficients.
2. Every $F_k(B;1,q)$ has nonnegative Laurent coefficients.
3. Every $\alpha_j$ is at least $-mt$.
4. Some singleton Ferrers board of the same width has the same multiset of shifted heights $\alpha_j$.

The first assertion implies the second. To see that the second implies the third, set $p=1$ in (5) and compare $x=mt$ and $x=m(t+1)$. At $x=mt$ the product is nonzero since $-mt$ is absent. On the sum side, a nonvanishing falling factorial at $mt$ has all its arguments positive, and still has lowest $q$-exponent zero at $m(t+1)$. With nonnegative coefficients the sum must remain nonzero and its lowest exponent cannot increase. Yet the lowest exponent of the product at either evaluation, if nonzero, is

$$
\sum_{j=1}^n \min(0,x+\alpha_j),
$$

since a negative bracket at $p=1$ starts with $-q^{x+\alpha_j}$. This expression strictly increases if any $\alpha_j<-mt$. This proves the necessity.

For the third implication arrange the shifted heights by first taking $0,-m,\ldots,-m(t-1)$ and then the remaining multiset in weakly increasing order. Add $m(j-1)$ at position $j$. The first $t$ heights are zero. If any remain, the next height is positive by the bound and absence of $-mt$, and each subsequent height increases by at least $m$. This gives the singleton board in assertion 4.

Finally the product in (5) determines every $F_k$ for fixed width. Evaluate successively at $x=ms$ for $s=0,\ldots,n$. Terms with $n-k>s$ vanish and the coefficient of $F_{n-s}$ is a nonzero monomial times $D_s$. Thus the coefficients for the rearranged board agree with those of $B$. Equation (6) gives assertion 1.

## 5. Smaller parts without decorations

We return to the original integer weights on the singleton board and answer the partition-size question of [Barrese, §5](https://math.colgate.edu/~integers/y58/y58.pdf#page=12). We partition the file placements that violate the level condition, leaving actual level rook placements out as in the original classes. In a class of size $m^{r-1}$ write the rows in the chosen level as a word of length $r$ with fixed first letter. All weights from other levels are constant and nonzero for $m\ge2$.

Suppose $m,r\ge3$. Reserve $a$ letters other than the first, where $a$ is the least positive integer with $a(a-1)\ge m-1$. This is possible since $(m-1)(m-2)\ge m-1$. Choose two of the last $r-1$ positions, and fill the remaining positions using only unreserved letters. In the two positions use one fixed equal pair of reserved letters, and also $m-1$ distinct ordered pairs of unequal reserved letters. These $m$ words sum to zero. Relative to the weight of the fixed positions the equal pair contributes $1-m$ and each unequal pair contributes one.

The two reserved positions are recoverable from any of these words, so the groups are disjoint. This gives

$$
\binom{r-1}2(m-a)^{r-3}
$$

groups of size $m$. Put any remaining words into one more part. Its weight sum is zero by §3, and it is strictly smaller than the original class. So are all the size-$m$ parts. In particular for $m\ge3$ this decreases the largest part on any fixed board and rook count whose original maximum exceeds $m$.

For $m=1$ each class is a single placement, so cannot split further. Assume $m\ge2$. If $r=2$, every weight is congruent to one modulo $m$, so any nonempty zero-sum part must have at least $m$ members. If $m=2$, every word except the constant word uses both letters. Its sign is then the opposite of that of the constant word, since the sign from a row of occupancy $j>0$ is $(-1)^{j-1}$. Any zero-sum part must contain the unique constant word. This proves the claimed exact refinement criterion.

Even if parts are allowed to cross the original classes, the obstructions are sharp in the worst case. The congruence for $r=2$ applies globally. For $m=2$ take a single full level of $r$ columns and place $r$ rooks. All $2^r$ placements violate the level condition. Only the two constant words have one of the signs, so there can be at most two parts, forcing a largest part of size at least $2^{r-1}$. The original partition attains this bound.

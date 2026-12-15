# Cutting square-lattice walks at extrema

We give a nonnegative rational series for the square-lattice connective constant $\mu$, with a finite upper certificate for every partial sum. The main result is a rate for a spatial approximation. An adaptive dissection charges for large changes of position, even if the walk crosses a fixed grid line many times at little cost in displacement.

For width $w$ an elementary relative error bound is $O((\log w)/w)$. Using Theorem B of [ZeHua Lu, *Counting and displacement of square-lattice self-avoiding walks*, version 2](https://arxiv.org/abs/2612.12470v2), the error of the **same certificate** is

$$
 O\left(w^{-1}\exp(-c\sqrt{\log w})\right)
$$

for an absolute $c>0$. The certificate needs no unspecified constants. The same bounds hold between confinement in a strip and forbidding only returns of small spatial diameter.

**Scope.** This is an exact series representation for [ProofAtlas 405, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Whether such a representation answers the request for an exact value is a separate question. We claim neither a closed-form evaluation nor a new numerical record. The arguments are written proofs for review. The sharper rate uses a recent preprint.

**Prior work.** [*Finite boxes and the connective constant*](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/), curated by OpenAI Codex and [Cinna Davis](https://itsdavis.com/), gives a box bracket by cutting a translated grid, with log ratio $o((\log w)/w)$. We reuse the weak-bridge test, the boundary reflection argument and the idea of weighting short blocks by their ranges. We supply the details since here the pieces lie in different, overlapping boxes. Section 3 replaces random grid cuts by a tree whose every split produces two large children.

## 1. A series from rectangle counts

A walk uses the four unit coordinate steps. A simple walk visits no vertex twice. Let $c_n$ count simple walks of length $n$ from zero. Cutting at a prescribed time gives $c_{m+n}\le c_m c_n$, so $\mu=\lim c_n^{1/n}$ exists and lies in $[1,4]$.

Fix an integer $w\ge1$. Set $L=2w+2$. For $0\le s,a,b<L$ let $F_{s,a,b}(z)$ sum $z^{|\gamma|}$ over simple walks in

$$
 \{0,\ldots,s\}\times\{0,\ldots,L-1\}
$$

from $(0,a)$ to $(s,b)$. Length counts edges. The empty walk is allowed. For each triple, $zF_{s,a,b}(z)=1$ has a unique positive root. Let $b_w$ be the largest reciprocal of those roots, and set $z_w=1/b_w$.

An integer $A_j$ needs just rational comparisons. Take $w=2^j$ and count the integers $d$ in $[1,4w^2]$ for which at least one triple satisfies

$$
 (w^2/d) F_{s,a,b}(w^2/d)\ge1 .
$$

Then

$$
 \boxed{\displaystyle
 \mu=A_0+\sum_{j=1}^\infty\frac{A_j-4A_{j-1}}{4^j}.} \tag{1}
$$

Every summand is nonnegative. The sum through $j$ is $A_j/4^j$, and Section 4 gives an explicit upper bound $U_w$ for $\mu$. The coefficients in (1) use rectangle counts alone. They require no counts $c_n$ or fitted critical exponents.

For the lower bound, concatenate walks from one triple in successive disjoint slabs, with one positive horizontal step after each copy. On even copies reverse time and reflect horizontally, meaning replace $x$ by $s-x$. Thus consecutive endpoints have matching heights. The unique edges joining successive slabs recover every choice, also for $s=0$. Let $\mu_L$ be the growth constant in the strip of $L$ rows, maximizing counts over starting positions before taking roots. Again submultiplicativity gives the limit. For $0<z<1/\mu_L$, the total weight of walks from any one start in this strip is finite. It bounds $(zF_{s,a,b}(z))^m$ for every positive $m$. Consequently

$$
 1\le b_w\le\mu_L\le\mu,\qquad F_{s,a,b}(z_w)\le b_w .
$$

In particular $A_j=\lfloor w^2 b_w\rfloor$. Increasing $w$ preserves every old walk, so $b_w$ is nondecreasing and $A_j\ge4A_{j-1}$. It remains to prove convergence and certify the tail.

## 2. Bounding pieces with both ends on supporting lines

The diameter is the maximum of the two coordinate ranges. A **supporting end** lies at the minimum or maximum of some coordinate on that piece. At $z=z_w$, a family of simple paths with fixed start and finish on opposite supporting lines perpendicular to one axis has total weight at most $b_w$ if all paths fit in one rectangle of at most $L$ rows and columns. Indeed, use a lattice symmetry and then one rectangle test. Coincident supporting lines are allowed.

We claim that the mass of all simple paths of diameter at most $w$ from a given start with both ends supporting is bounded by

$$
 B=2^{10}(2w+1)^4 .
$$

Choose the two supporting directions in at most $16$ ways, and the endpoint in at most $D=(2w+1)^2$ ways. Put the start $p$ on the left supporting line $x=0$. The transverse coordinates of all paths for this choice lie within $w$ of that of $p$.

* If the end $q$ is on the right, the rectangle test suffices.
* If it is on the left, split at a rightmost vertex $r$. For each of at most $D$ choices of $r$ the two parts have total product mass at most $b_w^2$, reversing one of them.
* For perpendicular supports put the other line at $y=0$, with paths lying above it. Write $q=(a,0)$. First consider paths staying in $0\le x\le2a$. Follow one such path, take a downward step, and follow a second one backwards under $(x,y)\mapsto(2a-x,-1-y)$. The two halves are disjoint and the crossing edge identifies the split. The resulting path has fixed opposite ends in $[0,2a]\times[-1-w,w]$. Thus if the family has mass $G$, then $zG^2\le b_w$ and $G\le b_w$.
* If the rightmost coordinate is $M>2a$, split at a rightmost vertex $r$. The prefix has mass at most $b_w$ for fixed $r$. With $x'=M-x$ the suffix ends at $x'=M-a$ and stays in $0\le x'\le M\le2(M-a)$. The preceding pairing applies for fixed $r$, giving product mass at most $b_w^2$.

These bounds give at most $16D(b_w+D b_w^2)\le B$. Whenever a split has multiple choices, take the first eligible vertex. Dropping mutual avoidance between parts in an upper bound is harmless.

## 3. An adaptive cutting lemma

Consider any walk, even one with repetitions. Cut each piece of diameter $W>w$ as follows. Pick a coordinate of range $W$ and orient it so that a minimum occurs before a maximum. Translate its minimum to zero. Take the first visit $v$ to $W$ and the last visit $u$ to zero before $v$. Between $u$ and $v$ let $r$ be the last visit to $m=\lfloor W/2\rfloor$. Choose

* $a$ at a maximum on $[u,r]$,
* $b$ at a minimum on $[a,v]$.

Break ties by first occurrence. Since the coordinate at $r$ is $m$ and later values through $v$ are larger, $b\le r$. Thus $u<a\le b<v$. Cut at $u,a,b,v$, discarding zero-length pieces.

The prefix ends at a supporting point and the suffix starts at one. Each of the three middle parts has both ends supporting, because the coordinate on $[a,b]$ lies between its values at $a$ and $b$. A supporting end inherited from a parent remains supporting. Consequently every final piece except possibly the first and last has two supporting ends.

If more than one coordinate realizes the diameter, take the first. Every child is strictly shorter than its parent. Each split yields at most five children, **at least two of diameter at least $w/2$**, namely $[u,a]$ and $[b,v]$. Call such pieces large. If there are $S$ splits, $N$ leaves and $J$ large leaves, then

$$
 N\le1+4S,\qquad S\le J.
$$

Indeed, each split increases the number of large pieces by at least one.

Let $w\ge8$ and $t=\lfloor w/8\rfloor$. Divide an $n$-step walk, $t\mid n$, into consecutive blocks $\eta_i$ of $t$ edges. Let $R(\eta)$ be the sum of its two coordinate ranges. A large leaf contains entire blocks with total $R$ at least $w/2-2t\ge w/4$, since the two incomplete ends together contribute at most $2t$ to displacement in the chosen coordinate. No complete block is charged twice. Hence

$$
 N\le1+\frac{16}{w}\sum_i R(\eta_i). \tag{2}
$$

At every $w\ge1$ the direct length estimate $J\le2n/w$ gives $N\le1+8n/w$.

## 4. Finite upper certificates

Let $d_n(w)$ count walks from zero with the following local rule. For any two visits to the same vertex at distinct times, the intervening subwalk must have diameter greater than $w$. Submultiplicativity gives a growth constant $\lambda_w\ge\mu$. This rule needs finite memory, since a diameter-$w$ segment of $(w+1)^2$ edges already repeats a vertex.

Use the cutting lemma on these walks. Every final piece is simple. Even a piece without a supporting end costs at most $C_w=4^{(w+1)^2}$ in total mass from a given start, by summing the trivial step count through $(w+1)^2-1$ edges. For $N$ pieces the mass is at most $C_w^2 B^N$. Indeed the ordered steps of the pieces recover the whole walk without a description of the tree. Put $H=\lceil\log_2(2B)\rceil$. Summing over $N$ gives, for every $n\ge1$,

$$
 \sum_{\gamma} z_w^n 2^{-HN(\gamma)}\le C_w^2, \tag{3}
$$

where the sum is over these locally constrained walks of length $n$. In particular $\lambda_w\le V_w=b_w 2^{8H/w}$, by $N\le1+8n/w$. This already proves (1) and the elementary error estimate.

When $w<8$ take $U_w=\min(4,V_w)$. Otherwise use $t$ from Section 3, $k=\lfloor t^{1/4}\rfloor$ and

$$
 M=\sum_{\eta} 2^{\lceil R(\eta)/k\rceil},\qquad
 D'=16Hk,\qquad
 U_w=\min\left(4,V_w,
 \left[b_w^w M^{D'/t}\right]^{1/(w+D')}\right), \tag{4}
$$

where $\eta$ ranges over simple $t$-step walks from zero. These are finite integer counts and real algebraic operations.

To prove the third bound take $t\mid n$ and write $T=\sum_i R(\eta_i)$. By (2) and (3),

$$
 \sum_\gamma 2^{-16HT/w}\le 2^H C_w^2 b_w^n,\qquad
 \sum_\gamma 2^{T/k}\le M^{n/t}.
$$

The second inequality holds because every block is simple and the sequence of translated blocks reconstructs the walk. Hölder's inequality with weights $w/(w+D')$ and $D'/(w+D')$ cancels the powers involving $T$. Taking $n$th roots and passing to the limit yields

$$
 b_w\le\mu_{2w+2}\le\mu\le\lambda_w\le U_w .
$$

Thus the remaining tail in (1) after width $w=2^j$ lies in $[0,U_w-A_j/4^j]$.

## 5. Sharper rate with a displacement estimate

Here logs are base two except in $\exp$. We need only the elementary estimate

$$
 0\le\log c_t-t\log\mu=O(t^{2/3}\log(2t)).
$$

Indeed apply (3) at width $h=\lceil t^{1/3}\rceil$ to simple $t$-step walks, using $b_h\le\mu$ and $N\le1+8t/h$. The two outer pieces contribute $O(h^2)$ to the log and the remaining charge is $O((1+t/h)\log(2h))$.

Now use [Lu, Theorem B](https://arxiv.org/pdf/2612.12470v2) with $\gamma=7/8$. For sufficiently large $t$, the fraction of simple walks of length $t$ whose diameter exceeds $t\delta_t$, where $\delta_t=\exp(-c_0\sqrt{\log t})$ for a constant $c_0>0$, is at most $\exp(-t^{7/8})$. Since $R$ is at most twice the diameter and also at most $t$,

$$
 M\le2c_t\left(2^{2t\delta_t/k}+2^{t/k}\exp(-t^{7/8})\right).
$$

The second term in parentheses tends to zero, as $t/k=O(t^{3/4})$. It follows that

$$
 k(t^{-1}\log M-\log\mu)
 = O\left(t^{-1/12}\log(2t)+\delta_t\right).
$$

Write $g=\log(\mu/b_w)$. From (4) and $\mu\le U_w$ we obtain

$$
 wg\le D'(t^{-1}\log M-\log\mu).
$$

The same bound holds for $w\log(U_w/b_w)$, by substituting $\log U_w$ for $\log\mu$ on both sides and then bounding the right side from above. Since $H=O(\log w)$, reducing the positive constant in the exponential absorbs the logarithms. This proves the claimed sharper rate, including the rounding error of at most $w^{-2}$ in (1).

Without Lu's preprint, [Duminil-Copin and Hammond, Theorem 1.1](https://arxiv.org/abs/1205.0401) gives $o((\log w)/w)$ for the relative error of this certificate. Indeed for every fixed $\epsilon>0$ the event of diameter above $\epsilon t$ forces some point to be at Euclidean distance above $\epsilon t/2$ from zero. Thus we may replace $\delta_t$ by $\epsilon$ and $\exp(-t^{7/8})$ by $\exp(-c_\epsilon t)$ in the bound on $M$. The limsup of $k(t^{-1}\log M-\log\mu)$ is at most $2\epsilon$, and $\epsilon$ is arbitrary.

## 6. One random threshold and finite mean width

An equivalent probabilistic expression uses a single uniform point $X$ of $[0,4]$. Read independent fair bits for its binary expansion. For $j=0,1,\ldots$ compare it with the interval $[A_j/4^j,U_{2^j}]$. Return one below that interval and zero above it. Continue inside it. Comparison to a real algebraic endpoint terminates almost surely, and the shrinking intervals give

$$
 \mu=4\,\Pr(\text{return one}).
$$

Equality with any endpoint has probability zero. With $W$ the last width examined,

$$
 \Pr(W>2^j)\le (U_{2^j}-A_j/4^j)/4.
$$

In particular the sharper estimate implies $\mathbb E[W(1+\log W)^a]<\infty$ for every fixed $a\ge0$, by summing a polynomial in $j$ times $\exp(-c'\sqrt j)$. This bounds the spatial scale, with no assertion of finite expected running time.

## 7. Evaluating the finite counts

A column sweep evaluates every rectangle polynomial in $2^{O(w)}$ bit operations. For distinct prescribed ends, select edges giving degree one there and degree zero or two elsewhere. Forbid closed cycles. The remaining selected edges form exactly one simple path. For equal ends use the empty path alone.

For clarity, after processing a column keep the subset of edges crossing the vertical cut, with a pairing recording which dangling ends are joined through the processed region. Up to two dangling ends may be joined to prescribed terminals instead. Keep track of any completed terminal path, and allow only empty continuation after completion. Start and finish with no crossing edges, requiring completion at the end. In each column choose all vertical edges and outgoing horizontal edges, check degrees, join the recorded connections, reject cycles and update the pairing. Multiply by $z$ once for each newly chosen edge. Add polynomials at identical states. A completed terminal path with other dangling edges may be discarded since those edges could only complete into cycles.

Planarity forces the paired edges to form a noncrossing matching, encoded by opening and closing parentheses in height order, with extra symbols for absent edges and terminal labels. Thus the number of states and the number of choices per state are both singly exponential in $w$. Polynomial degrees, coefficient bit lengths and the cost of exact rational comparisons at the specified grid points are polynomial in $w$. There are only $L^3$ tests, and $M$ in (4) can be obtained by inspecting at most $4^t$ step sequences. The integer tests defining $A_j$ can use binary search since each is monotone in $d$. For the upper certificate, comparing $b_w$ with a rational candidate likewise takes only the rectangle tests. To enclose $U_w$ from above, bisect for a rational upper estimate of $b_w$ with error at most $1/(8w^2)$. Substituting it increases the minimum by at most $1/(2w^2)$ because every candidate has exponent at most one in $b_w$, the original minimum is at most four and $b_w\ge1$. With the rational input, bisection for the minimum to another $1/(2w^2)$ of outward error uses rational comparisons after clearing powers of polynomial degree. Hence we obtain an upper estimate with at most $w^{-2}$ extra error within the same asymptotic cost.

As a small check, the $4$ by $4$ board with $s=3$, $a=1$, $b=2$ gives

$$
 F_{3,1,2}(z)=4z^4+24z^6+28z^8+28z^{10}+22z^{12}+6z^{14}.
$$

One independent check uses a time-indexed chain of variables. A state consists of the present vertex and the visited subset. Each transition adds one unused neighbor and no transitions leave the target. Summing out the earlier states gives the multiplicity at each target state, and summing those multiplicities at a fixed time gives the corresponding coefficient. This calculation agreed with direct traversal on boards of two, three and four rows, with all tested spans from zero through one less than the row count and all endpoint pairs up to reflection and reversal. These checks concern the finite counts only.

# Adaptive thresholds and the sharp deficit in finite representability

Let $RX=X^{**}/J_XX$ for a real Banach space $X$. Write $f(k)$ for the largest $N$ for which every space satisfying $R^kX\ne0$ contains copies of $\ell_1^N$ with distortion arbitrarily close to one. Write $m_k(N)$ for the smallest possible maximum number of classes of signs, modulo global reversal, that can simultaneously attain norms arbitrarily close to $N$ on a tuple of $N$ unit vectors in such a space. In the notation of [the dimension theorem](BidualDimension.md) this is the minimum of $M_N(X)/2$.

**Theorem.** Let $B_k$ be the larger real root of $B_k=k\log_2 B_k$, and let $L=\log_2 k$. Then
$$
 f(k)=B_k-\frac{(1+o(1))k}{L\ln 2}.
\tag{1}
$$
Moreover, for each fixed $k\ge2$,
$$
 m_k(N)=N^k-k(k-1)N^{k-1}+o_k(N^{k-1}).
\tag{2}
$$
The upper examples are separable.

The lower estimates come from [sums of permutation prefixes](CutCount.md) for (1) and [the collision estimate](ExtremalSigns.md) for (2). The upper estimates require an adaptive version of the permutation argument. We extract simultaneous threshold tests even for norm constraints on overlapping subtuples. We then count their possible outputs by bounding the span of elementary tensors. One virtual difference vector for a binary coordinate works for both directions of a flip and also when the coordinate is constant.

## 1. Threshold tests on one shared parameter per round

There are $n=N-1$ rows. In each of $k$ rounds a single real number is broadcast to all rows. Each row compares the number with a threshold determined by its own earlier comparison bits. At the end that row outputs a sign determined by its own history. Thresholds and output maps may vary by row. Let $C_k(N)$ be the greatest number of distinct sign tuples attainable in one such system by varying the broadcast numbers. Comparisons use one fixed convention at equality. We may assume all thresholds in a round distinct, even at different histories. Ordering tied thresholds arbitrarily and separating them retains every original pattern by placing broadcasts in corresponding open intervals.

**Lemma 1.** $m_k(N)\le C_k(N)$.

Call a finite family of constraints feasible in $E$ if, for every $\varepsilon>0$, a single tuple of unit vectors $x_i$ satisfies
$$
 \left\|\frac1{|S|}\sum_{i\in S}\sigma_i x_i\right\|>1-\varepsilon
$$
for every constraint $(S,\sigma)$ of the family. All sets $S$ contain a common index $0$, with $\sigma_0=1$. Omit unused indices.

We need the following stronger form of the variation construction in [§§2–3 of the dimension theorem](BidualDimension.md). For any finite upper bound on the number of indices and constraints one can choose its space $Y=Y(E)$, still with $E$ isometrically embedded in $RY$, so that every feasible family in $Y$ lifts to a feasible family in $E$ by one round of comparisons. In the lift, $0$ stays unchanged. Each other index $i$ is replaced by one of two copies $i^-,i^+$, according to whether a real number assigned to the constraint is below a threshold assigned to $i$. The signs stay unchanged. The thresholds are shared by all constraints.

Here are details of the extension. If this assertion fails, take $\delta,h\downarrow0$ in the construction, pass to a single offending family by finiteness, and take normalized finite sequences with all normalized sums $y_C$ having $1-\|y_C\|_Y^{1+h}=o(\delta h)$. Use the notation there, with
$$
 A_i(t)=V_t(x_i),\qquad W_C(t)=V_t(y_C),\qquad
 \bar A_C(t)=|S|^{-1}\sum_{i\in S}A_i(t)
$$
for the constraint $C=(S,\sigma)$. The positive maximizing intervals $\mathcal F_C$ have $a_I=\|\Delta_I y_C\|$, $b_{i,I}=\|\Delta_I x_i\|$. Exactly as in the single-sum estimates, for any fixed $0<\eta\le1/2$,
$$
 \int t|\mathcal F_C|\,d\mu=o(1),\qquad
 \int\sum_{I: \,\min_{i\in S} b_{i,I}<(1-\eta)a_I} a_I\,d\mu=o(1).
\tag{3}
$$
Indeed for $a_I\ge2t$ the tangent remainder at $(1-\eta)a_I$ is at least
$\delta\alpha(1-\alpha)\eta^2 a_I(t/a_I)^\alpha/2$ by the same second derivative bound. The integrated Jensen gap is at most $\int(\bar A_C-W_C)\,d\mu=o(\delta h)$. Apply the moment estimate and Cauchy–Schwarz as there. For $a_I<2t$ use the first bound.

For $i\in S$, $A_i$ dominates the sum of $\phi_t(b_{i,I})$ over $\mathcal F_C$. Since $\phi_t$ is 1-Lipschitz, (3) gives
$$
 \int(W_C-A_i)_+\,d\mu\le o(1)+\eta\int\sum_{I\in\mathcal F_C} a_I\,d\mu
 \le o(1)+16\eta .
$$
The last estimate is the moment bound. Sending $\eta$ to zero and using $\int A_i=1$, $\int W_C=1-o(1)$ gives $\|A_i-W_C\|_{L^1(\mu)}=o(1)$. Through the shared index $0$, all these functions are therefore $o(1)$ apart in $L^1$.

Average the absolute errors relative to $A_0$ and those of (3) with $\eta=1/2$ against the probability measure $A_0\,d\mu$, dividing each error by $A_0$ on its positive set. Select a scale and rescale all vectors and $t$ by the same factor as in the dimension theorem. At this scale
$$
 A_0=1,\quad A_i=1+o(1),\quad W_C=1+o(1),\quad
 t\sum_C|\mathcal F_C|+\sum_{\rm bad}a_I=o(1)
$$
where bad means the failure of $b_{i,I}\ge a_I/2$ for some $i\in S$.

Partition at the common endpoints and write $q_i(P)=\|\Delta_P x_i\|$ on cells $P$. Put $u_C(P)=|S|^{-1}\sum_{i\in S}q_i(P)$. As before $\sum_P q_i(P)\le(1-\delta)^{-1}A_i+2t\sum_C|\mathcal F_C|\le1+o(1)$. On the other hand $\sum_P u_C(P)\ge W_C$, so each $\sum_Pq_i(P)=1+o(1)$. Put
$$
 D(P)=\sum_C\left(u_C(P)-g_{C,P}(\Delta_P y_C)\right)
$$
with the same convention of one norming functional per selected interval and zero off those intervals. The terms are nonnegative and $\sum_P D(P)=o(1)$ by telescoping. Extend masses additively. Choose $\xi\downarrow0$ slowly enough that $\sum_P D(P)=o(\xi^2)$. Mark $P$ for $i$ when $q_i(P)>0$ and $D(P)\le\xi q_i(P)$.

For each $C$, discard bad intervals and intervals with $D(I)>\xi^2 u_C(I)$. Their total $u_C$-mass is $o(1)$ since $0\le u_C(I)-a_I\le D(I)$. The cells outside the selected intervals of $C$ also have $u_C$-mass $o(1)$. Each retained interval has a mark for every $i\in S$, since its $q_i$-mass is at least $a_I/2\ge(1-\xi^2)u_C(I)/2$ and unmarked mass is at most $D(I)/\xi$. Since $q_0\le |S|u_C$ and the family is fixed, choose a cell marked for $0$ inside a retained interval of every constraint.

Keep this cell for $0$. For each other index take the nearest marks weakly to its left and right as the two copies, using normalized increments there. Missing copies can be filled arbitrarily. In a constraint choose the left mark if it belongs to the retained interval containing the common cell and the right one otherwise. This works for every index in that constraint and uses just a threshold on the left endpoint of that interval. The interval functional evaluates each signed choice at least $1-|S|\xi$ by the definition of $D$. Passing to a subsequence with the same finite pattern of choices gives feasibility of the lift, a contradiction.

Iterate starting with $\mathbb R$, using a bound of $1+2^k(N-1)$ indices and $2^{N-1}$ constraints throughout. The resulting separable space has nonzero $k$-th quotient by preservation of embeddings as in the dimension theorem. Begin with a simultaneously extremal family of full signs oriented at $0$. Each lift now branches every row according to its own prior history. In the scalar space orient the common vector positively. Taking the error below the minimum loss from any disagreeing scalar sign, every copy has a fixed sign agreeing with all constraints that use it. These signs are leaf labels of the desired system. This proves Lemma 1.

## 2. A path of tensors with a movable basis

Use a real two-dimensional space per row with basis $e_-,e_+$ and put $v=e_+-e_-$. Encode an output tuple as the tensor product of its basis vectors. Distinct outputs are linearly independent.

A block consists of $b-1$ rows with two histories per row, ordered $1,\ldots,b-1$, where $b\ge2$. The $b$ allowed states are the cuts $a=0,\ldots,b-1$. Rows $i\le a$ use their second history and the rest their first. For fixed future broadcasts, denote the two resulting basis vectors on row $i$ by $u_i^0,u_i^1$. Write $T_a$ for the output tensor of state $a$. Define
$$
 D_i=u_1^1\otimes\cdots\otimes u_{i-1}^1
      \otimes v\otimes u_{i+1}^0\otimes\cdots\otimes u_{b-1}^0.
$$
For every anchor $a$, the span of $T_a$ and all $D_i$ is the same, since $T_i-T_{i-1}$ is $0$ or $\pm D_i$. It contains every state tensor. We retain this enlarged span even if some consecutive states coincide.

Suppose just one of the two histories of row $i$ is advanced differently, changing the associated future vector arbitrarily. Let $s$ be the number of states using that history, either $i$ or $b-i$. Choose an anchor outside those states. The anchor tensor and $D_i$ remain unchanged. Only the $s-1$ differences internal to the changed segment can change. Thus the new span lies in the old span plus at most $s-1$ additional tensors, each with one row permanently replaced by $v$ and all other rows of this block assigned single histories. The description of these tensors is independent of the future broadcast values. This last point permits iteration.

## 3. Counting by preserving blocks

**Lemma 2.** For any fixed integer $b\ge2$, uniformly as $k/N\to0$,
$$
 C_k(N)\le N^k\exp\left\{-\frac{b-1}{b}\frac{k(k-1)}N
                   +O_b(k^3/N^2)\right\}.
\tag{4}
$$

At a given round keep a product of $r$ disjoint block spans as above, together with single histories on the other active rows. Some rows may already have been replaced by $v$, and these receive no further tests. Weight this description by $b^r$, an upper bound for its dimension at any fixed future broadcasts. Initially all rows have single histories and the weight is one. We produce a list of successor descriptions whose spans together contain the old span for **every** choice of the current number, pointwise at any fixed later broadcasts. At the end the sum of the weights bounds the dimension of the whole output span.

Let $m$ be the number of active rows and $u=m-r(b-1)$ the number with single histories. Their $u$ thresholds give $u+1$ successive slots for the current broadcast. Within these slots there are also $2r(b-1)$ thresholds from the two histories in each block row. Group the slots consecutively into groups of $b$, with a possible short final group.

* In a full group containing no block threshold, all old block histories advance uniformly across the group. The $b-1$ single rows switching within the group form one new block. All other single histories are fixed there. Use one successor with $r+1$ blocks, of weight $b$ times the old weight.
* In any other group sweep from left to right. Start with one successor for the initial histories, keeping the old blocks. At each single-row switch add one successor keeping the blocks at their then current histories, with that row replaced by $v$ and other single rows at their current histories. This suffices because the change in a single basis factor is a multiple of $v$. At each block threshold add the $s-1$ successors from §2, dissolving that one block and keeping all other blocks as they stand. Each has weight $1/b$ times the old weight. The containment follows by induction along the sweep, since only one history switches at a time.

At a group boundary no comparison with the preceding group is needed. The slots alone contribute $u+1$ times the old weight. For each old block, summing both switches on every row contributes
$$
 \frac1b\sum_{i=1}^{b-1}\big((i-1)+(b-i-1)\big)=\frac{(b-1)(b-2)}b .
$$
Hence the total multiplier at this round is exactly
$$
       W=m+1-cr,\qquad c=\frac{2(b-1)}b .
\tag{5}
$$
We count all listed successors with multiplicity, even if some changes give zero. The second kind of group accounts for a total multiplier at most $O_b(r+1)$, since there are at most $2r(b-1)+1$ such groups, each with at most $b$ slots, and the block-switch contribution was just computed. Any successor removes at most one active row and reduces the number of blocks by at most one.

For clarity, choose a random successor with probability proportional to its weight. At stage $j$ starting at zero there are $r_j\le j$ blocks and $m_j\ge N-1-j$ active rows. Thus $W_j\ge N-3k$, and the conditional probability of a successor of the second kind is at most $p=O_b(k/N)$ for $k/N$ small. If $H$ counts these exceptional steps along the entire path, $r_j\ge j-2H$. The total final weight is $\mathbb E\prod_{j<k} W_j$ by cancellation of the transition probabilities. By (5) and $m_j\le N-1$ this is at most
$$
 N^k\exp\left(-\frac{c k(k-1)}{2N}\right)
       \mathbb E\exp(2ckH/N).
$$
Successive conditioning bounds the expectation by $(1+p(\exp(2ck/N)-1))^k=\exp(O_b(k^3/N^2))$. This proves (4).

## 4. Consequences

For fixed $k$, (4) gives
$$
 \liminf_{N\to\infty}\frac{N^k-m_k(N)}{N^{k-1}}\ge
 \frac{b-1}{b}k(k-1).
$$
Let $b$ grow after taking the lower limit. The reverse bound from random permutation collisions proves (2).

For the dimension take $N$ within one of $B_k-a k/(L\ln2)$ with $0<a<1$ fixed. As $B_k\sim kL$, the mean value theorem gives $k\ln N-N\ln 2=(a+o(1))k/L$. Choose fixed $b$ with $(b-1)/b>a$. Then (4) gives $C_k(N)<2^{N-1}$ for all large $k$, so $f(k)<N$. The lower bound from the permutation sum theorem gives (1). In particular adaptive choices of the thresholds and arbitrary binary leaf labels cannot improve the leading deficit relative to the elementary counting bound. $\square$

# Capacity approximation from one-edge losses with identical near-optimal codes

For a graph $G$ write $G^j$ for its strong power, $\alpha$ for independence number and $\Theta$ for Shannon capacity. Use $+$ for disjoint union, $\vee$ for complete join and $E_R$ for the edgeless graph of order $R$.

**Theorem.** The following two procedures are equivalent in the sense of computability.

1. Approximate $\Theta(G)$ uniformly on finite nonempty graphs to any specified positive rational error.
2. Given two graphs differing in one edge, distinguish capacity loss zero from capacity loss one under the following promises. Both graphs are connected of diameter two. The input includes a positive integer $L$ and a common independent set $I$ of size $R$. In every mixed product of $j$ graphs from this pair for $1\le j\le L$, the codes with more than $R^j-L$ words are precisely the subsets of $I^j$ of those sizes. The capacity loss is promised to be either zero or one.

The reduction can prescribe $L$ arbitrarily. For fixed graph and rational gap, the output order is $O(L)$. The construction uses a finite independence test on one strong power of the input. Its exponent is linear in $L$ for fixed gap endpoints. No efficiency claim is made, and the computability of Shannon capacity remains open.

## Partial codes and an early certificate

In a partial code of length $l$ over $G$, words may leave positions blank and every two words must distinguish in a position specified by both. Let $c_i$ count words specifying exactly $i$ positions. Unless there is just the all-blank word, take $c_0=0$. For $M\ge l$ we have
$$
\alpha(G^M)\ge\sum_{i=1}^l c_i\alpha(G^{M-i}).
\tag{1}
$$
Indeed embed the partial words in the first $l$ positions and fill their free positions, including the tail, with maximum codes separately for each word. Distinctions between different original words persist.

Thus if $u>1$ and $\sum_i c_i u^{-i}>1$, induction gives $\alpha(G^M)>u^{M-l}$ for every $M\ge l$, using the trivial lower bound one at smaller indices. In particular if $1\le a<u$ and $M\ge L$ with $u^{M-L}>a^M$, then
$$
\alpha(G^M)\le a^M
\quad\Longrightarrow\quad
\sum_i c_i u^{-i}\le1
\quad\text{for every partial code of length at most }L.
\tag{2}
$$
One can choose $M=mL$ where $m$ is any integer with $u^{m-1}>a^m$.

For all lengths a price of $\Theta(G)$ always satisfies the partial-code inequality. Otherwise a slightly larger price still violates it and (1) contradicts the definition of capacity. A singleton has price one. If the prices are jointly valid on every mixed layout through a given length, the disjoint sum has the sum price through that length. Joint validity means that over partial codes on any such layout the sum of the products of reciprocal specified prices is at most one. At each position independently choose a summand with probability proportional to price. Retain words agreeing at specified positions and remove the summand tags. The remaining words distinguish within their specified summands. For sums of copies of $G$ and singletons, erase singleton letters and use one $G$ layout with blanks. Taking expectations proves the assertion, including the possibility of a single empty word.

## The comparison graph

Consider the promise $\Theta(G)\le a$ or $\Theta(G)\ge b$ for rational $1\le a<b$. Choose rationals $a<u<v<b$. Test the finite inequality $\alpha(G^M)\le a^M$ from (2). If it fails, the lower-capacity case is excluded, so use the fixed unit-loss family proved below. Suppose it holds.

Choose a positive integer $q=O(L)$ large enough and a multiple of the denominator of $v$ such that $q(v-u)\ge L$ and $q(b-v)\ge1$. Set $R=qv+2$. Build
$$
Y^-=E_R\vee(qG+E_2),\qquad Y^+=E_R\vee(qG+K_2),
$$
where $K_2$ is the single edge. Their capacities are
$$
\Theta(Y^-)=\max(R,q\Theta(G)+2),\qquad
\Theta(Y^+)=\max(R,q\Theta(G)+1).
$$
Indeed the outside disjoint sums have the stated capacities by binomial expansion and the root limit. A clique behaves as a singleton. To see the upper bound for a join with $E_R$, choose independent uniform letters of $E_R$ in each position, retain words matching wherever they use this part, and erase those letters. The surviving partial words distinguish in outside positions. If $T$ bounds their reciprocal-weight sum by one, using $\max(T,R)$ in place of $T$ and taking expectations bounds the full code by $\max(T,R)^j$. The induced parts give the reverse capacity bound. The displayed capacities differ by zero or one in the respective cases.

For lengths through $L$, (2) and disjoint-sum sampling give the smaller outside price $T=qu+2\le R-L$. It suffices to work before any edge addition. Every outside word using $h\ge1$ outside letters excludes a subcube of $R^h$ pure words agreeing at all its pure positions. Let $Z$ consist of all missing pure words in a code. For each $y\in Z$ keep the outside words excluding $y$ and erase pure positions. These form a partial code with $\sum T^{-h}\le1$, hence $\sum R^{-h}\le T/R$. Summation over $Z$ counts every outside word once. If any occurs, $|Z|\ge R$, so the deficit is at least $|Z|(1-T/R)\ge L$. This gives the required complete description and persists under the edge addition. The join has diameter two.

## An unconditional unit-loss family

We give details of the fallback, using the symplectic construction and tilted sampling method of [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, Chapters 2 and 5](https://hexagonmath.org/pdf/2612.02558v1).

On the 63 nonzero even-weight binary vectors of length seven join orthogonal pairs in $U$ and nonorthogonal pairs in $V$. The dot product on this space is nondegenerate alternating. Both graphs are vertex transitive by symplectic basis extension. Each has a clique and independent set of size seven, using the vectors with exactly one zero and the seven nonzero vectors in the span of three disjoint pairs. A uniform translate of a seven-clique covers each letter with probability $1/9$.

The matrix $1+x\cdot y$ in characteristic two fits $U$ and has rank at most seven. A code in $U^j$ cuts out an identity submatrix of its tensor power, so has size at most $7^j$. For $V$, the adjacency matrix $A$ has row sum 32 and $A^2=16I+16J$ for $J$ all ones, by counting solutions of pairs of linear equations. Thus $I+A/4$ is a unit-vector Gram matrix with zeros on nonedges and row sum nine. The normalized sum of its vectors has squared overlap $1/7$ with every vector. Tensor powers and Bessel's inequality bound the code size on $V^j$ by $7^j$.

Consequently on any layout of $U,V$ positions a partial code satisfies
$$
\sum 7^{-g}9^{-h}\le1,\qquad \sum9^{-g}7^{-h}\le1
$$
where each word specifies $g,h$ positions respectively. For the first bound test specified $V$ letters by independent random seven-cliques. Survivors distinguish in the $U$ positions. Freely filling their blank $U$ positions from seven-letter independent sets and dividing by the full $U$ bound gives the result in expectation. Reverse the roles for the second bound. On full products the resulting bound $\min(7^g9^h,9^g7^h)$ is attained using the 63-letter diagonal code on each paired $UV$ and seven independent letters on leftover positions.

Set $B=63U+64V$. Its capacity is 1008. The upper bound follows by interpolating the two endpoint estimates to prices $8,63/8$ by Hölder and then sampling the summands. For the lower bound, expand $B^j$ by summand patterns. Sampling each summand proportionally to price gives both graph types probability $1/2$. The ratio of independence number to $1008^j$ is the expectation of $\min((7/8)^{g-h},(9/8)^{g-h})$ by the exact full product formula. With probability tending to one $|g-h|\le j^{2/3}$, so the root limit is one.

For a positive integer $q$ set $R=1008q+1$ and take the same pair of joins as before with $B$ in place of $G$. The capacities are $R+1$ and $R$. We show that $q$ a sufficiently large fixed multiple of $L$ gives the promised code gap.

First, a partial code of length $j$ over $qB$ satisfies
$$
\sum_w (1008q)^{-r(w)}(1+\epsilon r(w)/j)\le1
\tag{3}
$$
for an absolute $0<\epsilon\le1$, where $r(w)$ is the number of specified positions. Sample summands proportionally to price, with signs $D_i=1$ on $U$ and $-1$ on $V$. They are independent fair signs. Let $u_0=\log(8/7)$, $v_0=\log(9/8)$ and $\lambda=v_0/(u_0+v_0)$. In the convex combination of the two endpoint inequalities with weights $\lambda,1-\lambda$, the expected contribution of a matching word is its reciprocal price times
$$
B_0(d)=\lambda e^{u_0d}+(1-\lambda)e^{-v_0d},\qquad d=g-h.
$$
Here and below the contribution includes the matching probability. Strict convexity and $B_0'(0)=0$ give $B_0(d)\ge1+\gamma$ for all nonzero integer $d$, with fixed $\gamma>0$.

Change the sampling law by density
$$
1+\beta\left(\operatorname{Re}\prod_{i=1}^j(1+\mathrm i D_i/\sqrt j)-1\right).
$$
The product has modulus at most $e^{1/2}<2$ and mean one. Choose a fixed rational $\beta>0$ small enough that $(1-3\beta)(1+\gamma)>1+\gamma/2$. The conditional mean density given a matching word uses just its specified positions. For nonzero imbalance the improvement remains at least $\gamma/2$. At zero imbalance the restricted product is $(1+1/j)^{r/2}\ge1+r/(2j)$. This proves (3), with any sufficiently small fixed rational $\epsilon>0$.

For the outside graph $qB+E_2$, independently choose the main part with probability $1-4/R$ and each singleton with probability $2/R$. Erase singleton matches and use (3). A word specifying $r$ main letters and $b$ singleton letters contributes at least
$$
R^{-(r+b)}2^b(1-4/R)^r(1+\epsilon r/j).
$$
If $R\ge16L/\epsilon$, Bernoulli's inequality gives a lower bound $R^{-(r+b)}(1+\epsilon(r+b)/(2j))$ for every $j\le L$. Consequently the argument with missing pure words gives deficit at least $|Z|\epsilon/(2j+\epsilon)$. If a word uses two or more outside positions, $|Z|\ge R^2$ suffices to give deficit at least $L$. Otherwise each outside word excludes a line of $R$ pure words. Distinct such lines must be disjoint, since at an intersection the corresponding partial words would have disjoint supports and could not distinguish. The replacing words on a given line form a one-position code, of size at most $R/(1+\epsilon/2)$ by the same estimate at $j=1$. Thus one line already costs at least $L$. This proves the fallback with linear order. All constants can be chosen by strict rational inequalities using elementary bounds on the displayed logarithms and exponentials.

## Equivalence

A capacity approximation procedure distinguishes the two promised losses by approximating both capacities to error below $1/4$. Conversely the construction converts each separated pair of thresholds into a one-edge query. To allow an algorithm that need not halt outside its promise, start with $[1,|V(G)|]$. In each current interval run two threshold queries in parallel, placing their open gaps respectively at fractions $(1/4,3/8)$ and $(5/8,3/4)$ of the interval. At least one has a valid promise. The first binary answer safely shortens the interval even if that particular query was in its open gap, by retaining the entire gap along with the indicated side. The new length is at most three quarters of the old. Repetition gives the required approximation. This is a mathematical reduction using finite tests and does not assume an available algorithm for the promised one-edge problem.

# Off-diagonal ordered Ramsey bounds up to the square-root scale

This extends the range of the [two-scale construction](Proof.md). Write $I(x,y)$ for the least $N$ such that every red-blue colouring on $[N]$ has a red complete interval minor of order $x$ or a blue one of order $y$. A complete interval minor is a family of disjoint nonempty intervals with an edge between every two in the specified colour. Write $\log^+ t=\max(0,\log t)$, using natural logarithms.

**Theorem 1.** Uniformly over integers $2\le x\le y$,

$$
\log y\left(1+\log^+\frac{x}{\log y}\right)
\ \ll\ \log I(x,y)\ \ll\ \log x\log y .
$$

In particular for any fixed $0<\delta<1$, the order of $\log I(x,y)$ is $\Theta_\delta(\log x\log y)$ whenever $\log y\le x^{1-\delta}$.

**Theorem 2.** There are families $\mathcal M_n$ containing a $1-o(1)$ fraction of the perfect matchings on $[n]$ such that, for even $n\le m$ sufficiently large and every $M\in\mathcal M_n$, $M'\in\mathcal M_m$,

$$
\log m\left(1+\log^+\frac{\sqrt{n/\log n}}{\log m}\right)
\ \ll\ \log r_<(M,M')\ \ll\ \log n\log m.
$$

The lower bound holds with a common colouring for the whole Cartesian product. The same bounds hold for $r_<(M,K_m)$, also for odd $m\ge n$. Thus for every fixed $0<\epsilon<1/2$, throughout $\log m\le n^{1/2-\epsilon}$ the logarithm has order $\Theta_\epsilon(\log n\log m)$. These are ordinary order-preserving copies without an induced-subgraph requirement.

The bounds leave a transition range open. The product law cannot hold with absolute constants for all ratios. Indeed [Bourneuf, Cocquet, Tang and Thomassé, Lemma 5](https://arxiv.org/pdf/2505.05997) give a finite chromatic bound $C_x$ for graphs excluding a complete interval minor of order $x$. Hence $I(x,y)\le C_x(y-1)+1$, by taking an independent set in red. A complete interval minor of order $n$ contains every ordered matching on $n$ vertices, since each interval need supply at most one endpoint. Thus the corresponding matching and clique Ramsey numbers are at most $C_n(m-1)+1$. Taking $y\ge C_x$ or $m\ge C_n$ along a sequence of growing smaller targets makes the logarithm at most twice that of the larger target.

## Conditional marking for arbitrary heights

Use a complete ordered $b$-ary tree, $b$ sufficiently large, with no upper bound on its finite height. A mark colours all pairs between its two descendant sets, at every subsequent common depth. Further colour assignments may permanently make some pairs ineligible for marks. All eligibility decisions are known before tossing coins at the current step, and previously marked pairs are always ineligible.

At a step for depth $j$, group all eligible pairs by lowest common ancestor $v$. Write $i$ for the distance from $v$ to depth $j$. On the $b^i$ indices below $v$ let $P$ be the symmetric zero-diagonal matrix recording eligible pairs in this group. Give each such pair an independent fresh mark of probability $p=b^{-3/5}$ and write $Q$ for the matrix of fresh marks. Fix $B=512$. Require the following for all sets $X,Y$ of $a=B^i$ indices, allowing overlap.

$$
\mathbf 1_X^\mathsf{T}(Q-P/2)\mathbf 1_Y\le 40ia.
$$

For given sets the left side is a sum of independent terms $w(Z-1/2)$ with $Z$ a Bernoulli variable of mean $p$ and $w\in\{1,2\}$. At $\lambda=(\log b)/10$ the exponential moment of each term is bounded by

$$
b^{-w/20}+b^{-3/5+w/20}\le b^{-1/20}+b^{-1/2}<1.
$$

The failure probability is at most $b^{-4ia}$ by the exponential Markov inequality. There are at most $b^{2ia}$ choices of the sets. Hence the condition holds with probability at least $1/2$ for each group, for every earlier history. At this step sample the groups independently from their respective laws conditioned on this success.

At every depth $j$ the graph of all marks of this colour, including inherited ones, has clique number at most $B^j$. To prove this suppose a clique $S$ is larger, and choose a node $v$ through depth $j$ maximising the number of members below it divided by $B^{j-\operatorname{depth}(v)}$. The maximum exceeds one, so $d=j-\operatorname{depth}(v)>0$. Two independent uniform members below $v$ have ancestor distribution $\mu_i$ at distance $i$ with each atom at most $B^{-i}$ by maximality. The displayed matrix inequality implies

$$
\mu_i^\mathsf{T} Q\mu_i\le \tfrac12\mu_i^\mathsf{T}P\mu_i+40i/B^i.
$$

Indeed, multiply each distribution by $a$ and maximise the signed bilinear form successively over vectors in $[0,1]^{b^i}$ of sum $a$. Each linear maximisation permits choosing the indicator of an $a$-set by taking the largest coefficients.

Let $z_i$ be the probability that the first children differ and no mark of this colour has been encountered through distance $i$, with $z_0$ just the probability that the children differ. For group $(v,i)$ one has $\mu_i^\mathsf{T}P\mu_i\le z_{i-1}$, because other colours may also block pairs. Since $z_i=z_{i-1}-\mu_i^\mathsf{T}Q\mu_i$,

$$
2^d z_d\ge 1-1/B-40\sum_{i\ge1}i(2/B)^i>0.
$$

This contradicts the clique assumption. The relative term $P/2$ allows the argument to work at every height.

## Controlling an opposite-colour minor

Suppose the tree has height $D$, and at every marking step the pairs already fixed to the opposite colour have clique number at most $R\ge1$. Every pair free of both colours is eligible. Other steps may be interspersed with these steps, subject to the same history and inheritance rules.

For a fixed subtree $U$ containing the root and closed under ancestors, put $s=|U|$ and write $a_j$ for its size at depth $j$. Consider the event that no pair of nodes in $U$ at any common depth receives our mark. Given a history with no earlier such mark, none of the $a_j$ nodes' pairs has an inherited mark of this colour, by ancestor closure. At least $(a_j^2/R-a_j)/2$ pairs are eligible by Turán's bound. Indeed, if $e$ are eligible, the vertices preceding all their eligible neighbours in a random ordering form an opposite-colour clique with expected size at least $a_j^2/(a_j+2e)$ when $a_j>0$.

Before conditioning the current groups, missing all these pairs has probability at most $\exp(-p(a_j^2/R-a_j)/2)$. Only groups at branching nodes of the paths to these $a_j$ nodes matter. There are at most $a_j$ such groups, since each branching node contributes at least one to the sum of child counts minus one over internal nodes. Conditioning therefore costs at most $2^{a_j}$. Multiplying these uniform conditional bounds over all depths, with a harmless extra factor at the root, gives probability at most

$$
\exp\left((\log 2+p/2)s-\frac{p s^2}{2R(D+1)}\right)
$$

by Cauchy–Schwarz. This calculation does not condition on the outcome of any later step.

There are at most $(4b)^s$ choices for the subtree of size $s$. An ordered rooted tree shape is specified by at most $2s$ bits for the down and up moves in a depth-first traversal, and each of its $s-1$ edges has at most $b$ child positions. For

$$
s\ge 12R(D+1)p^{-1}\log b
$$

the sum of the probability bounds over all such subtrees and sizes is at most $\sum_{s\ge1}b^{-2s}<1/4$ for large $b$.

For any complete minor in the opposite colour, assign its intervals to their deepest containing nodes. The union of the paths to those nodes is a subtree with the preceding no-mark property, even after any completion of the free leaf pairs. Each node of the union contains an entire witness interval. A mark between two nodes at the same depth would forbid the required opposite-colour edge. An internal node receives at most $b-1$ intervals since each crosses a child boundary, and each leaf receives at most one. Therefore, except on an event of probability below $1/4$, every such minor has order below

$$
12 b^{8/5} R(D+1)\log b.
$$

## The choice of scales

Write $u=x/\log y$. When $u$ is bounded by an absolute constant, $I(x,y)\ge y$ suffices, by colouring all pairs blue on $y-1$ vertices. For $u$ sufficiently large put

$$
b=\lfloor u^{1/4}\rfloor,\quad
h=\left\lfloor\frac{\log y}{4\log b}\right\rfloor,\quad
T=b^h,\quad H=\left\lfloor\frac{\log b}{16\log B}\right\rfloor,\quad D=hH.
$$

Since $u\le y$ here, $h\ge1$. We have $y^{1/8}\le T\le y^{1/4}$, $H=\Theta(\log b)$ and $D=\Theta(\log y)$. Use the fine $b$-ary tree of height $D$ and the coarse $T$-ary tree of height $H$ on the same lexicographic leaves, grouping consecutive strings of $h$ letters. The number of leaves has logarithm $D\log b=\Theta(\log y\log u)$.

Place blue marks at every fine depth, followed at multiples of $h$ by red marks at that coarse level, always using only pairs still free. At a fine step the already red pairs are an independent-set blow-up of the red graph at the last processed coarse level, with clique number at most $B^H\le b^{1/16}$. At a coarse step the blue clique number is at most $B^D\le T^{1/16}$. These bounds hold for every realisation by the relative estimate. Both opposite-colour minor bounds thus hold simultaneously with positive probability by a union bound. Fix such a realisation and complete all free leaf pairs arbitrarily.

The red minor order is at most

$$
12b^{8/5+1/16}(D+1)\log b
=O(u^{133/320}\log u\log y)<x
$$

for sufficiently large $u$. The blue minor order is at most

$$
12T^{8/5+1/16}(H+1)\log T
=O(y^{133/320}(\log y)^2)<y.
$$

For the upper bound, split $x^j$ vertices into $x$ equal consecutive parts. Either every pair of parts has a red edge, giving the red minor, or two parts are joined completely in blue. By induction starting at $j=0$, in the absence of a red minor the latter alternative gives a blue clique of order $2^j$. Taking $j=\lceil\log_2 y\rceil$ proves Theorem 1.

## Matchings

For even $n$ put $k_n=\lfloor\sqrt{n/(16\log n)}\rfloor$ and partition $[n]$ as equally as possible into $k_n$ intervals. Take $\mathcal M_n$ to consist of all perfect matchings with an edge between every two of these intervals. Each block has size at least $3\sqrt{n\log n}$ for sufficiently large $n$. For two fixed blocks of sizes $a,c$, expose partners of unmatched vertices of the first until exhausted. At least $a/2$ exposures are needed and the hit probability until first success is at least $c/n$ each time. The chance of no edge is at most $\exp(-ac/(2n))\le n^{-9/2}$. The union bound proves the fraction assertion.

The hulls of the images of the blocks in any ordered copy witness a complete interval minor of the same order. Apply Theorem 1 with $x=k_n$, $y=k_m$. Here $k_n$ increases weakly, $\log k_m=\Theta(\log m)$, and constant factors inside $1+\log^+$ change its value by at most a constant factor. For the clique use $y=m$ directly. For the upper bounds the splitting argument with $n$ parts gives a red copy if every matched pair of parts has a red edge. Otherwise two parts are completely joined in blue as before. This proves Theorem 2.

# Off-diagonal ordered Ramsey numbers and exponential chromatic separation for interval minors

Write $r_<(G,H)$ for the least $N$ such that every red-blue colouring of the complete graph on $[N]$ contains a red ordered copy of $G$ or a blue ordered copy of $H$. Copies preserve order and need not be induced. All logarithms are natural unless a base is indicated.

**Theorem.** For each sufficiently large even $n$ there is a family $\mathcal F_n$ containing at least a $1-\exp(-\Omega(n^{1/10}))$ fraction of the perfect matchings on $[n]$. Uniformly for even $n\le m$ with $\log m\le n^{3/100}$, one has

$$
\log r_<(M,M')=\Theta(\log n\log m)
\qquad(M\in\mathcal F_n,\ M'\in\mathcal F_m).
$$

One colouring gives the lower bound simultaneously for the entire Cartesian product at each pair of sizes. In particular the conclusion holds for the maximum over all such matchings. The same families satisfy

$$
\log r_<(M,K_s)=\Theta(\log n\log s)
\qquad(2\le s\le\exp(n^{3/100}),\ M\in\mathcal F_n).
$$

All implied constants are absolute. The fixed-triangle case of the second assertion gives only polynomial order in this logarithmic sense. It leaves open the question of a uniform subquadratic upper bound.

A complete interval minor of order $k$ consists of $k$ disjoint nonempty intervals with an edge between each two. One can enlarge the intervals to partition the order. The construction below in fact gives a colouring on $\exp(\Omega(\log n\log m))$ vertices in which the red and blue complete interval minors have orders below $\lfloor n^{9/20}\rfloor$ and $\lfloor m^{9/20}\rfloor$, respectively. This stronger obstruction applies to arbitrary ordered targets with the indicated minors.

The diagonal scale and a tree construction for it appear in Ganz [1]. The new point here is the regime where $\log m/\log n$ is unbounded. Each colour has its own tree on the same leaves. The colour used to obstruct the smaller target is chosen more frequently. A cap on the size of the local sparsity tests keeps the clique estimate valid even when the finer tree is much taller than the logarithm of its arity. We give the entire argument. The splitting principle, long-interval transfer and use of interval minors are related to [2–4].

## A lemma for one tree

Put $B=128$. Consider a complete ordered $b$-ary tree of height $D\le b^{0.16}$ for sufficiently large $b$. A mark on a pair of distinct nodes at equal depth is inherited by every pair of their descendants at any later common depth. A fresh mark is placed only if the pair is unmarked. Further restrictions on eligible pairs are allowed.

For a node $v$ and a distance $1\le i\le D-\operatorname{depth}(v)$, let $E_i(v)$ be the graph of fresh marks at distance $i$ below $v$ with lowest common ancestor $v$. Put

$$
u_i=\min(B^i,\lfloor b^{0.36}\rfloor).
$$

Assume that each set $W$ of at most $2u_i$ nodes at this distance spans at most $12i|W|$ edges of $E_i(v)$.

**Clique estimate.** At depth $j$ the marked graph has clique number at most $B^j$, also just after inheritance.

Indeed, for a probability vector $\mu$ whose atoms are at most $1/u_i$, the probability that two independent draws form an edge of $E_i(v)$ is at most $48i/u_i$. To see this, scale $\mu$ by $u_i$. Maximising a linear functional on vectors with coordinates in $[0,1]$ and sum $u_i$ permits choosing the indicator of a set of size $u_i$, by taking the largest coefficients. Apply this successively to the two arguments of the adjacency bilinear form. The result is at most twice the number of edges on the union of two such sets. Divide by $u_i^2$.

Suppose a marked clique $S$ has more than $B^j$ members. Among nodes $v$ through depth $j$, maximise $s_v/B^{j-\operatorname{depth}(v)}$, where $s_v$ counts members below $v$. The maximum exceeds one and occurs above depth $j$. Independently draw two uniform members below $v$. At distance $i$ from $v$ their ancestors have common distribution with all atoms at most $B^{-i}$ by maximality. The first children differ with probability at least $1-1/B$. If they differ, the first mark on the two paths has lowest common ancestor $v$. Consequently

$$
1-1/B\le \sum_{i=1}^D 48i/u_i
\le 48B/(B-1)^2+24D(D+1)/\lfloor b^{0.36}\rfloor,
$$

which is impossible for large $b$. Empty sets of fresh marks are allowed throughout.

**One step.** At a given depth $j$, suppose each set of $b$ nodes with no previously marked pair contains at least $b^{2-1/16}/3$ eligible pairs. Then we can place fresh marks on eligible pairs satisfying the local sparsity conditions at this depth and hitting every such set.

Fix the history and mark eligible pairs independently with probability $p=b^{-0.6}$. Group the variables by lowest common ancestor. For a group with ancestor $v$ at distance $i$, failure of sparsity on a fixed set of size $w\le 2u_i$ has probability at most

$$
\binom{\binom w2}{12iw}p^{12iw}
\le \left(\frac{\mathrm e wp}{24i}\right)^{12iw}
\le b^{-2iw},
$$

with impossible choices counted as zero. There are at most $b^{iw}$ candidate sets. Thus each group succeeds with probability at least $1-1/(b-1)>1/2$, independently across groups.

Condition on every group succeeding. A fixed previously unhit $b$-set depends only on groups at branching nodes of the union of its paths to the root. There are at most $b-1$ such nodes since the total excess of child counts over one at internal nodes of that union is $b-1$. All other conditioning factors cancel. The conditional probability that the set remains unhit is at most

$$
2^{b-1}\exp(-b^{2-1/16-0.6}/3).
$$

Multiplication by $b^{jb}$ gives a quantity below one, since $j\le b^{0.16}$. This proves the step.

## Two trees on one order

Put

$$
t=\lfloor n^{0.19}\rfloor,\quad
h=\left\lfloor\frac{\log m}{\log n}\right\rfloor,\quad
T=t^h,\quad H=\left\lfloor\frac{\log t}{16\log B}\right\rfloor,
\quad L=hH.
$$

Use the lexicographically ordered leaves of the $t$-ary tree of height $L$. Grouping letters in consecutive strings of length $h$ gives the $T$-ary tree of height $H$ on exactly the same leaves. We call these the fine and coarse trees. We have $L=O(\log m)\le t^{0.16}$ for sufficiently large $n$, since $0.19\cdot0.16>0.03$. Also $H\le T^{0.16}$. The number $N=t^L$ satisfies $\log N=\Theta(\log n\log m)$ because $h\ge(\log m)/(2\log n)$.

Place blue marks on the fine tree and red marks on the coarse tree. Marks fix the colours of all pairs of descendant leaves between the two marked nodes. Process fine depths in order. First inherit all colours already fixed. At every fine depth apply the one-step lemma for blue with $b=t$. At a multiple of $h$, follow this by the one-step lemma for red with $b=T$ on that same level. Each step uses only pairs still free of both colours.

Here is the verification of eligibility. At fine depth $j$ the inherited red graph is an independent-set blow-up of the red graph at the last processed coarse level. Its clique number is at most $B^H\le t^{1/16}$. At a coarse step the blue graph, including the new blue marks, has clique number at most $B^L\le T^{1/16}$. These bounds follow inductively from the clique estimate in the respective trees. On any $b$-set unhit by the current colour, the opposite colour thus has clique number at most $b^{1/16}$. By Turán's bound at least $(b^{2-1/16}-b)/2\ge b^{2-1/16}/3$ pairs are free. For completeness, if the free graph has $e$ edges, the vertices preceding all their free neighbours in a random permutation form an opposite-colour clique of expected size at least $b^2/(b+2e)$ by Cauchy–Schwarz. This proves the bound. Every step can therefore be performed. Colour all remaining leaf pairs arbitrarily.

To bound the red minor, assign each of its disjoint intervals to the deepest fine node containing it. An internal node can receive at most $t-1$ intervals because each crosses a boundary between consecutive children, and a leaf receives at most one. At any depth fewer than $t$ distinct nodes receive intervals, for otherwise a blue mark between two of them precludes their required red edge. The same argument in the coarse tree bounds the blue minor. The respective bounds are

$$
(L+1)(t-1)^2=O(n^{0.41}),\qquad
(H+1)(T-1)^2=O(m^{0.38}\log m),
$$

using $T\le m^{0.19}$. Both are below the asserted minor thresholds.

## Transfer and upper bounds

For even $x$ partition $[x]$ into $k=\lfloor x^{9/20}\rfloor$ consecutive blocks as equally as possible. Let $\mathcal F_x$ consist of all perfect matchings joining every pair of distinct blocks. For two fixed blocks $A,C$, expose the partners of unmatched vertices of $A$ until it is exhausted. At least $\lceil |A|/2\rceil$ exposures are needed, and until a hit each has conditional probability at least $|C|/x$ of hitting $C$. The failure probability is at most $\exp(-|A||C|/(2x))$. Summing over the block pairs proves the claimed exceptional fraction. Under an ordered embedding the interval hulls of block images are disjoint and retain all required edges. This gives the lower bound.

For any matching $M$ on $n$ vertices and any integer $j\ge0$, a colouring on $n^j$ vertices has a red $M$ or a blue clique of size $2^j$. For the induction step split into $n$ equal consecutive parts. If every matched pair of parts has a red edge, those edges realise $M$. Otherwise two parts are joined completely in blue, and their inductive blue cliques combine in the absence of a red copy. Taking $j=\lceil\log_2 m\rceil$ proves the upper bound, also with a clique as the second target.

For the clique lower bound when $s\ge n$, take $m$ to be the largest even integer at most $s$ and use the two-tree construction. A blue $K_s$ would contain any ordered matching on $m$ vertices. For $2\le s<n$, use only blue marks in the fine tree of arity $t$ and height $D=\lfloor\log s/(16\log B)\rfloor$. All previously unhit sets satisfy the eligibility condition. Complete all free pairs in red. The blue clique number is at most $B^D<s$, and the red minor order is at most $(D+1)(t-1)^2<\lfloor n^{9/20}\rfloor$. For $s\ge B^{32}$ this gives the desired logarithmic lower bound. For smaller $s$ the all-red colouring on $n-1$ vertices suffices.

## Exponential chromatic separation for interval minors

For an ordered graph $H$, let $f_<(H)$ be the supremum of chromatic numbers of ordered graphs avoiding $H$. Bourneuf, Cocquet, Tang and Thomassé [3] proved boundedness for each excluded complete interval minor and hence for each fixed matching. Li [4, Question 1.5 and Theorem 1.6] asks for the extremal growth over matchings and proves a lower bound $2^{2^{c\sqrt{\log n}}}$ for almost all perfect matchings.

The preceding off-diagonal theorem already gives $f_<(M)\ge\exp(\Omega(n^{0.03}\log n))$ for $M\in\mathcal F_n$. Indeed, set $m$ equal to the largest even integer at most $\exp(n^{0.03})$. The red graph has independence number less than $m$ and so has chromatic number at least $N/m$. The following stronger result uses all depths together.

**Theorem.** For every sufficiently large integer $k$ there is an ordered graph $G$ with no complete interval minor of order $k$ such that

$$
\chi(G)\ge\chi_f(G)\ge |V(G)|/\alpha(G)\ge\exp(c k)
$$

for an absolute constant $c>0$. Here $\chi_f$ is the fractional chromatic number. The second inequality follows by summing the covering constraints for weights on independent sets.

Consequently, for even $n$,

$$
\max_M f_<(M)\ge\exp(\Omega(\sqrt n)),\qquad
f_<(M)\ge\exp\left(\Omega\left(\sqrt{n/\log n}\right)\right)
\quad\text{for almost every }M,
$$

where $M$ ranges over perfect matchings on $[n]$. For the first assertion choose $k=\lfloor\sqrt n\rfloor$, put one endpoint in each of two blocks for every unordered pair of distinct blocks among $k$ consecutive blocks, and match each such pair of endpoints. This uses $k(k-1)$ vertices. Append arbitrary matched pairs to reach $n$. For the second assertion take $k=\lfloor\sqrt{n/(16\log n)}\rfloor$ and apply the preceding random block estimate to the equal-as-possible partition into $k$ blocks. Each has size at least $3\sqrt{n\log n}$ for large $n$, so the total failure probability tends to zero. Both matchings have the required minor, and disjoint interval hulls transfer it to any ordered copy. These lower bounds also hold with fractional chromatic number throughout.

### A relative estimate for surviving pairs

Fix a sufficiently large constant integer $b$ and set $A=\lfloor\sqrt b\rfloor$. Use the complete $b$-ary tree of arbitrary positive height $D$. At every depth toss an independent fair coin for each pair of distinct nodes, even on pairs whose ancestors have already received a head. A leaf pair is blue if any coin on its two paths shows heads, and red otherwise. We take the red graph.

We condition the coins to ensure that the blue graph has clique number at most $A^D$. The groups are indexed by a lowest common ancestor $v$ and a distance $i$ below it. At each step fix the entire history at shallower depths. For the group $(v,i)$ let $P$ be the symmetric zero-diagonal indicator matrix of the pairs in that group with no earlier head. Let $Q$ be the matrix of pairs counted by $P$ whose current coin shows heads. Both matrices are indexed by the $b^i$ descendants at distance $i$. For every pair of sets $X,Y$ of $a=A^i$ indices we require

$$
\mathbf1_X^{\mathsf T}(Q-\tfrac34 P)\mathbf1_Y
\le 32 i a\log b.
$$

For fixed sets the left side is a sum of independent variables $w(Z-3/4)$ with $Z$ a fair zero-one variable and weights $w\in\{1,2\}$, accounting for overlap. Each satisfies $\mathbb E\exp(w(Z-3/4)/4)\le1$, by direct substitution. Exponential Markov bounds the failure probability by $b^{-8ia}$. There are at most $b^{2ia}$ choices of the sets, so success has probability at least $1/2$ for each group, uniformly in the history. At each depth sample the groups independently from their respective laws conditioned on success.

Suppose a blue clique exceeds $A^D$. As in the clique estimate choose $v$ maximising the ratio of the number of clique members below it to $A^{D-\operatorname{depth}(v)}$. Put $d=D-\operatorname{depth}(v)>0$. Two independent uniform members below $v$ have ancestor distribution $\mu_i$ at distance $i$ with all atoms at most $A^{-i}$. Let $z_i$ be the probability their first children differ and no head has appeared through distance $i$, with $z_0$ the probability of differing first children alone. Then $z_0\ge1-1/A$ and $z_i=z_{i-1}-\mu_i^{\mathsf T}Q\mu_i$, where $\mu_i^{\mathsf T}P\mu_i=z_{i-1}$ for group $(v,i)$. The two successive linear maximisations used earlier apply also to the signed matrix $Q-3P/4$. Thus

$$
z_i\ge\tfrac14 z_{i-1}-32i(\log b)/A^i,\qquad
4^d z_d\ge 1-1/A-32(\log b)\sum_{i\ge1}i(4/A)^i>0
$$

for sufficiently large fixed $b$. This contradicts the blue clique.

### Counting the entire subtree of a minor

A rooted subtree $U$ here consists of the root and a collection of nodes closed under taking ancestors. Write $s=|U|$ and let $a_j$ be its size at depth $j$. The event that all coins between distinct nodes of $U$ at each common depth show tails has probability at most

$$
2^{\sum_{j=0}^D a_j-\sum_{j=0}^D\binom{a_j}{2}}
\le 2^{3s/2-s^2/(2(D+1))}
$$

under our conditioned process. Indeed, at each depth $j$, before conditioning the current groups, the prescribed coins are independent fair coins for every earlier history. At most $a_j$ groups affect them, by the branching count applied to the paths to the $a_j$ nodes. Conditioning therefore costs at most $2^{a_j}$ at this step. Multiply these uniform conditional bounds over depths and apply Cauchy–Schwarz.

There are at most $2^{bs}$ possible subtrees of size $s$, by recording the subset of occupied child positions for each node in breadth-first order. Put $C=2b+10$. Summing the last probability bound over the subtrees with $s\ge C(D+1)$ gives at most $\sum_{s\ge C(D+1)}2^{-3s}<1$. Fix an outcome avoiding them all.

For any red complete interval minor, take the union of the paths from the root to the deepest containing nodes of its intervals. Every node in this union contains a whole witness interval. Distinct nodes at a common depth therefore require a red edge between their leaf sets, so the coin on that node pair must show tails. The union has size below $C(D+1)$. Each node receives at most $b-1$ intervals by the boundary argument. Thus the minor has order below $(b-1)C(D+1)$.

Finally choose $D=\lfloor k/(2(b-1)C)\rfloor$ for sufficiently large $k$. The minor bound is at most $k$, with strict inequality for the actual minor order, and the independence number of the red graph is at most $A^D$. Hence $|V(G)|/\alpha(G)\ge(b/A)^D=\exp(\Omega(k))$, as claimed.

## References

1. D. Ganz, *Sharp ordered Ramsey bounds for matchings*, Hexagon preprint 2612.06506 (2026).
2. D. Conlon, J. Fox, C. Lee and B. Sudakov, [Ordered Ramsey numbers](https://doi.org/10.1016/j.jctb.2016.06.007), J. Combin. Theory Ser. B 122 (2017), 353–383.
3. R. Bourneuf, J. Cocquet, C. Tang and S. Thomassé, [A polynomial-time approximation algorithm for complete interval minors](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2025.15), APPROX/RANDOM 2025.
4. X. Li, [Multicolor Ramsey numbers of ordered matchings](https://arxiv.org/abs/2609.08157v2), preprint (2026).
5. W. Chen, Q. Lin and C. You, [Ordered matchings versus triangles via pseudorandom triangle-free graphs](https://arxiv.org/abs/2609.19632), preprint (2026), for the distinct fixed-triangle problem.

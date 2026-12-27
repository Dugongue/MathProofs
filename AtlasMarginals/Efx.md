# A joint deletion criterion for completing approximate EFX allocations

For nonnegative additive values $v_i$ and $q\ge1$, a partial allocation $X$ is $1/q$-EFX if
$$
 v_i(X_j\setminus\{h\})\le q\,v_i(X_i)
$$
for every $i,j$ and every $h\in X_j$, including goods worth zero. The [December revision of Afshinmehr et al., Theorem 1.1](https://arxiv.org/abs/2611.41829v2) proves a strongly polynomial $1/\sqrt2$ guarantee for complete allocations with rational inputs. Thus the unrestricted $2/3$ benchmark is already exceeded. The optimal polynomial-time constant is still undetermined here.

We give a sufficient condition that can be used above this threshold, including at $q=4/3$ and $q=1$. The procedure uses ordinary envy cycles and a graph that records both the observer and the good deleted to witness a violation. Counting observers alone can discard a useful case in which all violations require deleting the same good.

## The certificate

Start with any partial $1/q$-EFX allocation $X^0$. Put $b_i=v_i(X^0_i)$ and assume that each unassigned good $g$ satisfies $v_i(g)\le b_i$ for all $i$. Such an initialization always exists. In any fixed order let each agent pick a favorite remaining good if possible, leaving each bundle of size at most one. If all goods have been assigned we are done.

For every good $g$ form a bipartite graph $D_g$ on agents and goods $h\ne g$. Include the edge $(i,h)$ if
$$
 v_i(g)-v_i(h)>(q-1)b_i .
 \tag{1}
$$
One may discard the edge if $v_i(M\setminus\{h\})\le q b_i$, where $M$ is the whole set of goods. One may also use the stronger optional deletion test below.

Mark every initially unassigned good. For each marked $g$ require $D_g$ to have matching number at most one. In a bipartite graph this means all edges share a vertex unless there are no edges. If at least two different agents occur, their edges all end at a single $h$. Draw the directed arc $g\to h$ and mark $h$ as well. Iterate until closed. No condition is imposed on unmarked goods.

**Theorem.** If this test passes, there is a complete $1/q$-EFX allocation with every agent receiving value at least $b_i$. For fixed rational $q>1$ and rational values, the construction is polynomial time, even with cycles among the directed arcs. At $q=1$ it gives exact EFX and is polynomial time if the directed arcs are acyclic. In the latter acyclic case the same polynomial bound works uniformly for all rational $q\ge1$.

## Proof

Maintain the starting conditions with current own values $u_i\ge b_i$ in place of $b_i$ and only marked goods unassigned. Form the strict envy graph with $i\to j$ if $v_i(X_j)>u_i$. Remove directed cycles by giving each participant the next bundle. Utilities increase for participants, the bundles as sets stay the same, and all invariants persist. With the bundles fixed each agent can strictly improve at most $n-1$ times, where $n$ is the number of agents.

Choose any unassigned good $g$. For every source of the acyclic envy graph, its bundle $S$ satisfies $v_i(S)\le u_i$ for every $i$. Try appending $g$ at any source. If all comparisons against $q u_i$ hold after any single deletion from $S+g$, make this assignment. Here $+$ denotes adjoining a good. Otherwise consider the witnesses to failure, computed with the old $u_i$. Deleting $g$ cannot witness failure. Deleting $h\in S$ can witness failure for $i$ only if
$$
 v_i(S)+v_i(g)-v_i(h)>q u_i .
$$
This implies (1) and passes the total-value test. Thus every witness gives an edge of $D_g$.

Suppose all edges involve just one observer $i$. Choose a directed path from some source to $i$, allowing length zero. Give each agent before $i$ on this path the next bundle, and give $i$ the source bundle $S$ with $g$ added. Everyone on the path improves since $i$ had a witness at this source. Only $i$ could have failed a comparison against the new bundle, and she now owns it. This assigns $g$ without any return.

In the other case every source has a witness deleting the very same good $h$. Disjointness implies a unique source, so every agent is reachable from it. For its bundle $S$ take a witnessing agent $i$ and use a path to $i$ as above, this time giving $i$ the bundle
$$
 T=(S\setminus\{h\})+g .
$$
Return $h$ to the unassigned goods. This follows the marked arc $g\to h$. The source bound gives $v_j(h)\le u_j$ for all $j$. Agent $i$ gets value strictly above $q u_i$. For every $e\in T$, deletion of $e$ from $S+g$ could not witness failure for anyone because $e\ne h$. Its remainder contains $T\setminus\{e\}$, proving all required comparisons by nonnegativity. All other bundles were already safe. This proves preservation.

Only return steps leave the number of unassigned goods unchanged, and each improves some agent strictly. Finiteness therefore gives termination even at $q=1$. In an acyclic return graph label the initially pending goods with distinct tokens. On a return, move the token along the corresponding arc. On an assignment without return, retire it. This gives at most $m^2$ steps for $m$ goods.

For $q>1$ each return gives an agent a multiplicative jump. For a positive bundle value $w$ the largest individual value $a$ in that bundle satisfies $a\le w\le ma$. For each agent count her post-jump values according to this largest value. Two consecutive values in any such group differ by a factor greater than $q$ since utilities never decrease. There are at most $m$ groups per agent and at most $1+\lfloor\log_q m\rfloor$ jumps per group. The other steps retire a token. The bound uses no ratio between the largest and smallest input values. Comparisons use sums of input values and products with $q$, of polynomial bit length. $\square$

## Optional deletion test

For an edge $(i,h)$ try all $n$ possible source holders $s$. For each, use variables $x_{ja}\in[0,1]$ for fractional assignment of good $a$ to agent $j$. Require column sums at most one, the column of $g$ zero and $x_{sh}=1$. Put $W_{rj}=\sum_a v_r(a)x_{ja}$. Require
$$
 W_{rr}\ge b_r,\qquad W_{rs}\le W_{rr},\qquad
 W_{rr}\ge v_r(g)\qquad\text{for every }r .
$$
Maximize $W_{is}+v_i(g)-v_i(h)-q W_{ii}$. If every program is infeasible or has nonpositive optimum, discard the edge. An actual witness would give an integral feasible solution with positive objective at its source, so the proof is unchanged. This refinement uses polynomially many rational linear programs. It retains simultaneous utility and source constraints from the same allocation.

## Range and limitation

For example let each agent value her own designated good at six, all other designated goods and all ordinary extra goods arbitrarily in $[3,5]$, and one exceptional good $h$ in $[0,1)$ for every agent. Start with the designated singletons. At $q=4/3$ every ordinary extra good can have arbitrarily many observers satisfying (1), but only deletion of $h$ can witness failure. The graph for $h$ is empty. This gives $3/4$-EFX without a common ranking of the ordinary goods. More generally the construction accommodates different deletion centers at different stages and even directed cycles when $q>1$.

The test can fail even when completion is easy. Give two agents private designated goods of value one to the owner and zero to the other, two further goods of value zero to both, and an extra good of value one to both. At $q=4/3$, starting from the designated singletons, the common extra good has disjoint observer-deletion edges even with the optional test. For either agent, put a different zero good with her own singleton to witness the positive objective. An exact allocation simply puts the common good with one agent and the zero goods with the other. A general argument must manage simultaneous failures with different deletion witnesses or choose better starting bundles.

## A stronger simultaneous test with several returns

One may replace the star condition at a marked good by the following test. For every pair of edges $(i,h),(j,l)$ of $D_g$ with different observers and different deleted goods, try all ordered **distinct** source holders $s,t$ with $s\ne i$ and $t\ne j$. Use the optional linear program above with $s,h$, adding
$$
 x_{tl}=1,\qquad W_{rt}\le W_{rr}\quad\text{for all }r.
$$
Maximize the minimum of the two margins
$$
 W_{is}+v_i(g)-v_i(h)-qW_{ii},\qquad
 W_{jt}+v_j(g)-v_j(l)-qW_{jj}
$$
by a common auxiliary lower bound. Require every such program to be infeasible or have optimum at most zero. For a good treated this way mark **every** deletion neighbor as a possible return, iterating the tests on newly marked goods. One can keep the original rules at stars. For fixed rational $q>1$ the resulting condition still gives polynomial completion. At $q=1$ it gives existence with finite termination.

Indeed if direct assignment fails everywhere, at each source start from a violating single deletion and keep deleting individual goods while the remaining set has value above $q u_i$ for some agent $i$, allowing the agent to change. This finishes with a set $T$ that violates for at least one observer but whose every single deletion is safe. It contains $g$ by the source bound. For **every** omitted good $h$ of that source and every final witnessing agent $i$, the full bundle with $g$ minus $h$ contains $T$, so $(i,h)$ survives the tests. Each source omits at least one good.

First take any source reaching its chosen final witness if available. If none does, no witness is its own source holder. With multiple sources, the chosen final witnesses must then all be the same agent. Otherwise two sources with different witnesses and their necessarily distinct omissions give a positive feasible joint test from the actual allocation. Some source reaches this common agent. With one source every witness is reachable. Rotate along such a path as before, giving the last agent its corresponding $T$ and returning all omitted goods. Each is individually bounded for everyone by the old own values. The new bundle is safe and the final agent improves by a factor strictly greater than $q$ when her previous utility was positive, and strictly from zero otherwise. Thus the earlier jump count still bounds the number of return operations for $q>1$. Each adds at most $m$ pending goods, bounding all intervening direct assignments. At $q=1$ strict improvement and finiteness suffice.

For a strict example use the private singleton example in the preceding section, with the optional individual programs. The extra good has matching number two. But in any feasible fractional allocation with this good pending both private goods must go entirely to their owners to reach the initial utilities. A different source holder therefore has zero bundle value to the observer. The joint programs with the stated holder exclusions cannot have positive margin. Only zero goods can be returned, as deleting a private good would require that good at a holder other than its owner or an edge for its owner, both impossible. The zero goods have no edges. Thus the stronger test accepts the instance.

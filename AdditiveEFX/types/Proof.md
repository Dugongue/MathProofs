# Complete EFX with a common favorite type and a single exceptional good

**Result.** Take any number $n\ge 1$ of agents, any numbers of copies of $A$ and $B$, and one $C$. Assume nonnegative additive valuations with

$$v_i(A)\ge \max\{v_i(B),v_i(C)\}\quad\text{for every }i.$$

A complete EFX0 allocation exists. Preferences between $B$ and $C$ may disagree. EFX0 means $v_i(X_i)\ge v_i(X_j\setminus\{z\})$ for **every** agent pair and every $z\in X_j$, including goods of value zero.

The proof uses an extension theorem for intact bundles. Its hypothesis concerns a maximum weight assignment made **before** inserting the exceptional good.

## Extension theorem

Start with $n$ core bundles, possibly empty, and $H$ copies of $h$. One exceptional good $g$ remains outside. Every individual core item is worth at least both $h$ and $g$ to each observer. Assume $v_i(h),v_i(g)>0$, normalize each row by $v_i(h)$, write $c_i$ for the resulting value of $g$, and use these units throughout.

Suppose a complete EFX0 allocation $X$ of the cores and copies of $h$ gives each agent one intact core. Suppose also that its assignment of cores maximizes total normalized core value over all permutations. Group cores by identical value vectors. Call a bundle unenvied when nobody strictly prefers it to their own. Assume either

* there are at most two core classes, or
* each class has an unenvied bundle in $X$.

Then all goods including $g$ admit a complete EFX0 allocation retaining intact cores, one per agent, with every agent weakly better off than in $X$.

### Inserting the exceptional good

Draw a directed edge from an agent to each agent whose bundle they strictly prefer. The graph has no cycle since rotation would improve the core assignment in total, the sum of the unit payments being fixed. Its sources are the unenvied bundles. Within each class $a$, write $m_a$ for the smallest number of copies of $h$ attached to a core in that class, and $w_i(a)$ for the normalized core value. Any source has this minimum count, and if one minimum bundle is a source then so are all identical-valued copies in the class.

For a source of class $a$ form a candidate $Y_a$ by adjoining $g$ and taking back the **largest** number $k_a\in[0,m_a]\cap\mathbb Z$ of copies of $h$ such that some agent still strictly prefers the candidate to their current bundle. Zero is feasible by positivity for the source owner. Call such a strictly preferring agent a witness. No observer prefers the candidate after any one deletion. Indeed deleting $g$ leaves at most the old source value. Deleting a remaining $h$ is covered by maximality, as is deleting a core item if any $h$ remains. If none remains, removing a core item costs at least the value of $g$.

We need a source whose witness can be reached from that source by a path of weak preferences for the next bundle. A path of length zero is allowed. If only one class contains sources, every witness is reachable. In fact every vertex of the acyclic graph is reached from some source, and all sources then have identical values to each observer.

Otherwise every class has a source by hypothesis. We claim some candidate has a witness in its own class. Suppose otherwise. For an agent $i$ holding class $b$ and $m_b+e_i$ unit goods, failure to witness $Y_b$ gives

$$ c_i-e_i\le k_b. $$

Choose for each class $a$ a witness $i$ to $Y_a$, say in class $b$. Then

$$
 w_i(a)+m_a-k_a+c_i>w_i(b)+m_b+e_i,
 \qquad
 w_i(a)+m_a-k_a>w_i(b)+m_b-k_b .
$$

Draw $b\to a$ for this witness. Every class has an incoming edge, so there is a simple directed cycle. Its chosen witnesses are distinct. Give each the next witness's core on this cycle. Summing the strict inequalities cancels all class offsets $m_a-k_a$, contradicting maximum total core value. This proves the claim. The owner of a minimum bundle in that class weakly prefers the witness's bundle to their own, giving the required path.

Use a simple such path. Give each nonterminal agent along it the next old bundle, and give the witness the candidate made from the first bundle. Each agent weakly improves and the witness improves strictly. All surviving old bundles retain their deletion bounds, and we checked the new one. The only unassigned goods are $k_a$ copies of $h$.

### Returning the unit goods

At every stage total normalized utility strictly exceeds that of $X$. Thus no weak improvement of the current allocation can discard $g$ while preserving one intact core per agent and using at most $H$ unit goods. Such an outcome could have total at most that of $X$.

Rotate strict envy cycles until none remains. These rotations preserve EFX0 and terminate by strict improvement in a finite space. If any unit goods remain, add one to a source free of $g$ whenever possible. Every deletion leaves at most the source's former value to each observer. Otherwise the bundle containing $g$ is the unique source, say $S$. Try the same addition there. The only possible problematic deletion is $g$. If some agent strictly prefers $S-\{g\}+\{h\}$ to their present bundle, take a strict envy path from the unique source to this agent, give each predecessor the next old bundle and give the terminal agent that replacement. This would be an improvement discarding $g$, which is impossible by the total bound. Hence the addition is safe. Repeating exhausts the stock and proves the extension theorem.

## Applying the theorem

First take positive values. Normalize $B$ to one, put $a_i=v_i(A)/v_i(B)$ using the original values, and write the number of $A$ copies as $qn+r$ with $0\le r<n$. Make cores of $q+1$ copies for the $r$ largest $a_i$ and $q$ copies for the others. This assignment plainly maximizes normalized core value among permutations of these cores.

Choose $p\ge1$ separating the two groups so that recipients of larger cores have $a_i\ge p$ and the others have $a_i\le p$. If $r=0$, use the largest $a_i$. With common auxiliary prices $p$ for $A$ and one for $B$, give each successive $B$ to a bundle of minimum total price. Initially deletion from any nonempty core leaves at most the price of every own core. Each step preserves this property for bundles with the new prices summed over their contents, since every item costs at least one. Thus the assignment is EFX0 at these prices.

For deletion of $B$ the comparison persists at the true $a_i$ because the coefficient of $a_i$ in own minus rival value is nonnegative for large-core observers and nonpositive for the others. This also handles deletion from any bundle containing $B$, since $A$ costs at least one. For a pure $A$ bundle the remaining count after deletion is at most $q$. Thus the extension theorem applies with $h=B,g=C$.

For zeros, add $\epsilon>0$ to each value, take a sequence tending to zero, and pass to a constant allocation subsequence in the finite set of allocations. Every deletion inequality is closed.

## Scope and checks

The [two-type result of Davidiuk et al.](https://arxiv.org/abs/2601.03438) treats arbitrary stocks of two types. [Finite certificates for three types](https://hexagonmath.org/2612.00537v1) cover specific ranges without the common favorite restriction. The [two-small-good extension](https://rainwangphy.github.io/aftd-platform/blog/2026-11-01-op-7/) allows an arbitrary EFX core with two additional small goods. Here one small type can have arbitrarily many copies under the assignment hypotheses. [Peng's abundance results](https://hexagonmath.org/2612.00534v1) treat sufficiently large stocks. The common favorite corollary has no stock threshold. We claim no literature priority.

The proof does not settle three unrestricted types or general additive EFX. A second exceptional item could leave multiple obstructed sources in the return step. With many core classes and only some represented among sources, the class cycle argument can also fail to apply.

Run `python Check.py` for exact tests. These include all 495 four-row multisets from $(2,b,c)$ with $b,c\in\{0,1,2\}$ at 28 stock pairs, 1,200 seeded larger or varied cases, and 800 assignment tests with distinct labeled singleton cores. In the last tests the unit counts are longest-path weights from each vertex in the graph weighted by the gain of switching cores. Maximum assignment weight rules out positive cycles, so these counts give exact envy-freeness before insertion. The tests check deletion inequalities directly and do not substitute for the proof.

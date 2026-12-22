# Width and symmetry on binary trees

Work over $\mathsf{RCA}_0$. Trees are prefix closed subsets of the finite binary words. A path is a set coding a binary sequence whose every prefix belongs to the tree. In particular, uniqueness quantifies over paths in the model. All width comparisons below are integer comparisons after clearing powers of two.

## Two measurements beside a named path

Suppose $p$ is supplied and is the unique path of $T$. At the $i$th turn away from it write
$$
u_i=(p\upharpoonright i)^{\frown}(1-p(i)),\qquad
w_i(n)=|\{v\in 2^n:u_i^{\frown}v\in T\}|.
$$
Let $d(0)=0$, with each increment of $d$ either zero or one. The measurement principle $M(d)$ supplies, for every such pair $(T,p)$, a single function $N$ such that
$$
n\ge N(i,k)\quad\Longrightarrow\quad
2^{k+d(n)}w_i(n)<2^n
\qquad(i,k\in\mathbb N).
$$
The use of side cones matters. Even a single path contributes a word at every depth of the whole tree.

### 1. Bounded savings give weak weak König's lemma

For every bounded $d$, $M(d)$ is equivalent to $\mathsf{WWKL}_0$.

**Proof.** Fix any upper bound $b$ for $d$. The tree above each $u_i$ has no path, since concatenation would contradict uniqueness. By weak weak König's lemma its density falls below $2^{-k-b}$ at some level. Indeed, a positive lower bound on all level densities would give a path. The count of words at the next level is at most twice the current count, so the density stays below that threshold. The least successful level is obtained by total search with a bounded test, simultaneously for all $i,k$. It gives the required function. No sequence of paths is chosen.

Conversely, given a binary tree $S$ of density at least $2^{-k}$ at every level, put the words $1^{\frown}v$ for $v\in S$ beside the all-zero spine. If $S$ had no path, the spine would be the unique path. At $i=0$ the asserted strict inequality would fail at every level for this $k$, since $d(n)\ge 0$. This proves weak weak König's lemma. $\square$

### 2. Every unbounded saving gives weak König's lemma

For every unbounded $d$ as above, $M(d)$ is equivalent to $\mathsf{WKL}_0$. In the reverse implication even a single successful level for $i=k=0$ suffices.

**Proof.** Weak König's lemma makes each pathless side tree empty at some level. Searching for the first such level gives a bound independent of $k$.

For the converse let $S$ be any binary tree meeting every level. For a word $v$ of length $n$ retain just the positions $j<n$ where $d(j+1)>d(j)$, in order. Call the resulting word $r(v)$. There are exactly $d(n)$ retained positions. Define $U$ by $v\in U$ iff $r(v)\in S$. Retention commutes with taking prefixes, so $U$ is a tree. Every word of $S$ at depth $d(n)$ has exactly $2^{n-d(n)}$ preimages at depth $n$, by assigning the remaining bits freely. Consequently
$$
|U\cap 2^n|\ge 2^{n-d(n)}
$$
at every level. Any path in $U$ yields one in $S$ by reading the bits at successive increases. The position of the $m$th increase exists by unboundedness and the unit increment condition, so this extraction is available by recursive comprehension.

Place $U$ at the first side cone of the zero spine as in the preceding proof. If $S$ has no path, uniqueness holds and the displayed bound contradicts $M(d)$ at $i=k=0$. $\square$

The schedule can have arbitrarily long plateaus. A lower bound on its rate of growth plays no role.

## Matching and counting on the same family

Use the following pruned trees. Along the spine $0^\infty$ attach a tooth at each $a_i=0^i1$. Its two arms start at $a_i0$ and $a_i1$, and each continues by zeros forever. A tooth may have one additional ray. For one arm $b$ and one delay $s\ge 0$ it then contains
$$
a_i b 0^s 1 0^\infty
$$
and all its prefixes. The input is the set of finite nodes. The optional pair $(b,s)$ is not furnished as a table. Every node extends along an explicit ray, and there are two or three paths in each tooth. Membership of the finite word ending in the last displayed one witnesses the extra split.

### 3. Simultaneous pointed isometry is equivalent to weak König's lemma

Given two such trees, suppose their truncations at every common finite depth admit a rooted tree isomorphism fixing the visible spine pointwise. The principle asks for one such isomorphism of the entire trees. A rooted isomorphism preserves the prefix metric on paths, and the spine condition preserves the distinguished path. Children are unordered.

**Proof.** For the upper bound, at each level list all bijections of the finite truncations preserving the root, the parent relation and the indicated points. Restriction of a deeper bijection is a bijection of shallower truncations, since distance from the root is preserved. Form the tree of compatible lists of these bijections, one per successive depth. The indices at depth $n$ have a fixed finite bound, for instance the factorial of the number of all binary words of length at most $n$, plus one. Code each index by a positive fixed block length determined by that bound. Accept a partial final block exactly when it can be completed to a legal next index. This test is bounded and the binary tree has arbitrary depth by restriction. Weak König's lemma gives compatible bijections. Reading each node's image at its own depth gives the desired map, onto by the levelwise bijections.

For the reversal let $S$ meet every level. Index the teeth by all finite binary words $\sigma$ using length order and then lexicographic order. For the tooth of $\sigma$, look for the first $s$ such that some child $\sigma b$ has no extension in $S$ by $s$ further bits. If this occurs, choose the smaller failing bit in a tie and write $c$ for the opposite bit. Place the extra ray at delay $s$ on arm zero in the first tree and on arm $c$ in the second. To decide a candidate extra node one only checks stages through its indicated delay. No set of eventual failures is needed.

At any truncation the visible extra splits match in depth. Swap the arms at exactly the teeth where a visible extra split changes sides, keeping the suffix fixed. This gives a finite isomorphism. In a full isomorphism every tooth root is fixed, being the child off the fixed spine. If an extra split occurs, the arm containing it must map to the arm containing it, since only that arm branches. Thus the image of arm zero gives a bit $g(\sigma)$ which chooses an infinite child whenever $\sigma$ has arbitrarily long extensions. Indeed, if one child dies the other must survive, and the finite failure event forces the surviving bit.

Iterate $g$ from the empty word. To justify the iteration argument in the base theory, if any chosen prefix had bounded extension height, take the least such index by $\Sigma^0_1$ least number, since failure at a level is a bounded test. It cannot be zero, and the preceding prefix contradicts the choice rule. Every prefix therefore lies in $S$. $\square$

### 4. Even an eventual count report gives arithmetical comprehension

For a single tree of the same family, ask for a set $A$ which answers correctly, except at finitely many teeth, whether the tooth has three paths. This principle is equivalent to $\mathsf{ACA}_0$, even with all extra rays restricted to arm zero and with the two default rays explicitly supplied at every tooth.

**Proof.** Arithmetical comprehension forms the exact report by testing for the existence of an extra split. The ray description verifies the test. Any path through a fixed arm either stays on the zero tail or has a first further one, after which only zeros are allowed.

Conversely let $f$ be an injection of the natural numbers. Fix a primitive recursive bijection $\langle n,j\rangle$ of pairs with numbers, increasing in $j$ and at least $j$. At tooth $\langle n,j\rangle$ permit the extra ray on arm zero at delay $s$ exactly if $f(s)=n$. Injectivity gives at most one such delay. A finite candidate with an extra one reveals the only delay to check. Hence the tree and the two default rays exist in the base theory.

Let $B$ bound all errors of the report, so that every index at least $B$ is correct. No rule for finding $B$ from the report is required. With this number as a parameter form
$$
R=\{n : \langle n,B\rangle\in A\}.
$$
Each queried tooth lies beyond the errors. Thus $R$ is the range of $f$, giving arithmetical comprehension by the range characterization. $\square$

The distinction in the last two results is visible at a tooth with no extra ray. Either orientation is then an acceptable match. A correct count at that tooth must certify that no future split occurs.

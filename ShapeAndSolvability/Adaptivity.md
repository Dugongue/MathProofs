# What a fixed family of sufficient observations predicts

Let $J$ be a finite set of bits. A hidden state specifies their values and has a nonempty set of acceptable responses from a finite menu. A static view $S\subseteq J$ is sufficient if there is a rule reading just $S$ which is acceptable at every state. The family $\mathcal F$ of sufficient views is upward closed. Assume it is nonempty and put

$$
t=\min_{S\in\mathcal F}|S|.
$$

A decision tree may instead ask the next bit according to previous answers. Its depth is the maximum number asked on any state. Let $D$ be the minimum depth of a correct tree.

## Theorem. Exact range at every static shape

For **each** such $\mathcal F$, the attainable depths are exactly the integers

$$
\lceil\log_2(t+1)\rceil\ \le D\le t.
$$

Every depth can be attained on the entire binary cube with no hidden state beyond the bits. Acceptable responses at each input are faces of a Boolean cube, specified by fixing some response coordinates. The examples can agree on all of the following measures simultaneously.

* In a static view, the least worst list length giving every state at least one acceptable response is one for a sufficient view and two otherwise.
* The reciprocal of the best guaranteed success probability of a randomized response has exactly the same values.
* Under any finite list of views on separate copies, requiring success on all copies, both costs are $2^b$ where $b$ is the number of insufficient views. Joint response rules are allowed.

Thus even these entire cost tables do not shrink the interval.

### Bounds

A tree of depth $D$ has at most $2^D-1$ internal nodes. The union of bits it asks is a sufficient static view by following its branches using those bits. Conversely one may simply ask a minimum sufficient set. If $t=0$ a constant response suffices, so assume $t>0$.

### Construction

Take a minimum sufficient set $A$ of size $t$. Let $\mathcal E$ be the complements in $J$ of maximal insufficient sets. They form an antichain of nonempty sets, and a view is sufficient exactly when it meets every member of $\mathcal E$.

Fix a desired depth $d$ in the interval. Use a binary decision tree with exactly $t$ internal nodes and a leftmost path of $d$ internal nodes, where left means zero. Such a tree exists by starting with that path and expanding leaves short of depth $d$ until there are $t$ questions. Label the internal nodes bijectively by $A$. Write $P$ for the set of labels on the leftmost path.

Visit a node before its children and the entire left subtree before the right. For each $E\in\mathcal E$ let $v_E$ be the first node in this order whose label belongs to $E$. Define a word $x_E$ with ones just at the ancestors where the path to $v_E$ goes right. Let $y_E$ be obtained by flipping all bits of $E$. No ancestor label belongs to $E$, so both words reach $v_E$ and then separate. In particular, the one-set of $y_E$ is the disjoint union of $E$ and the one-set of $x_E$.

Put an edge from $x_E$ to $y_E$ for each $E$. This graph is a forest. Along every edge the number of ones increases. For a fixed terminal word $y_E$, the set $E$ is exactly its one-set after deleting all labels visited strictly before $v_E$. As the cutoff moves these sets are nested, so the antichain property allows at most one incoming edge. An undirected cycle would have a vertex of maximum weight with two incoming edges.

Color the forest with two colors zero and one. Use one response bit per $E$. At the two endpoints of edge $E$ require this coordinate to equal the color of the endpoint. Leave the coordinate free at all other words. These conditions are consistent even if several edges meet, and the two constant response vectors cover the entire input cube.

A static view works precisely when it separates every edge. Necessity follows from the two opposite requirements. For sufficiency, in each observed fiber at most one endpoint of each edge appears, and the corresponding coordinates can be set independently. The differing bits of each pair are exactly $E$, so the static family is $\mathcal F$. The same reasoning applies at a leaf of the chosen tree, proving $D\le d$.

### The forced branch

Every edge with $E\cap P\ne\varnothing$ has $x_E=0$, since the whole leftmost path is visited first. A correct tree on the zero input must query a set meeting every such $E$. Any set $B$ meeting them can be enlarged by $A\setminus P$ to meet all of $\mathcal E$, because $A$ already does. Hence $|B|+t-d\ge t$, so $|B|\ge d$. This gives the matching lower bound.

### Repetition

An insufficient view hides both endpoints of one edge in a single fiber, and their sets of acceptable responses are disjoint. In a product of views make this choice on each of the $b$ insufficient coordinates and fix any input on the others. There are $2^b$ indistinguishable tuples with pairwise disjoint acceptable response sets. Any covering list has at least that length, and any distribution has success probability at most $2^{-b}$ on some tuple. Taking the two constant response vectors on each insufficient coordinate and a certain rule elsewhere attains both bounds.

### An example with a unique Boolean answer

If the static family requires every one of $t$ bits, even ordinary Boolean functions on the full cube attain the entire interval. In the same tree output the parity of the answers on the selected path. Every node label matters. Reach that node, vary its answer and set all later labels to zero. The two outputs differ. Flipping any one of the $d$ labels on the zero path changes the answer at the zero input, forcing all those queries there. Thus the optimal adaptive depth is exactly $d$. For $t=31$ this gives every depth from 5 to 31 with the same static requirement.

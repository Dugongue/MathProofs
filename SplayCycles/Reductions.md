# From arbitrary offline steps to local moves

Let $S$ and $B$ be the Splay and offline trees on the same keys. Use the [costs in the main note](README.md). Everything in this section allows arbitrary request support.

## A sparse equivalent problem

Allow silent rotations of $B$ at its root or its right child, with either available rotation direction. Leave $S$ fixed on silent steps. The only other move requests the root of $B$, splays it in $S$, and leaves $B$ fixed. Give every move unit offline cost. Splay pays zero on silent moves. This graph has at most five outgoing edges at each pair of trees.

Every service of cost $k$ is simulated by at most $4(k-1)$ silent rotations and one request. Work on the touched hull, treating its fringe as indivisible. First rotate right at the root until the minimum is root. With the processed prefix forming a descending left chain, rotate right at the right child until that child has no left child, then rotate left at the root to promote the next key. Continue until all keys are on a descending left chain. Each right rotation increases the whole tree's right spine length by one. Each left rotation decreases it by one and there are $k-1$ left rotations. The final spine has length one. Thus the sweep takes at most $2(k-1)$ rotations. Pause when the requested key is root to serve it. Reverse the corresponding sweep for the desired final hull to finish. All selected pivots are available in the full tree because the hull contains the root and is ancestor closed.

Conversely, group silent rotations with the following request, discarding a final silent tail. Their union with the requested root is an admissible hull of the starting tree. Indeed each step adds an ancestor-closed set in the current tree. In each untouched fringe it can only add an ancestor-closed prefix, so the growing union stays ancestor closed in the original tree. Outside it nothing changes. The cost is at most three per move.

Consequently a bound $q$ per sparse move plus linear initialization gives coefficient $4q$ in the original problem, and an original bound $C$ gives $3C$ in the sparse model for equal starts. For arbitrary starts the initial offline shape can be installed at the first service at additional cost at most $n$.

For fixed $n$ one can also use just cycles of the sparse graph. From any state to any other, bring the Splay shape to its target by the linear-cost sequence of [Levy and Tarjan, Theorem 3.4](https://arxiv.org/pdf/1907.06310) for $n\ge4$. Offline first takes the current Splay shape by silent moves, then mimics those Splay services using the simulation above, then takes its own target shape by silent moves. The return path uses $O(n)$ moves. Closing an arbitrary walk therefore shows that a uniform bound on sparse cycle means suffices with linear initialization. Conversely a cycle can be repeated from a common start by first silently setting the offline shape. The finitely many smaller sizes have trivial constant bounds.

## A potential with an explicit residual

For any ancestor-closed subset $H$ of $B$, let $D(S,H)$ be its ancestor closure in $S$. Include the empty set as an option. In a rooted subtree $D$ let $t(D)$ count edges whose direction differs from the direction of the edge entering their parent. Edges from the root contribute zero. For fixed $K\ge0$ put
$$
 P(S,B)=\max_H\{2|D(S,H)|+t(D(S,H))-K|H|\}.
$$
This potential lies between zero and $3n$. For a single original service of offline cost $b$, take a maximizing set $H$ **after** the step. Let $c$ count the untouched subtrees hanging off the old Splay search path that meet $H$. In each same-direction double step call the old grandparent the outer node. Let $p$ count those outer nodes in the new closure. Then the Splay cost $s$ obeys
$$
 s\le 2(P_{\rm before}-P_{\rm after})+(2K+6)b+4p+6c.
$$

To prove this, augment $H$ by the offline touched hull. This gives a valid old set by the fringe argument, adds at most $b$ keys and includes the request. The old closure therefore contains the entire old search path and every off-path part of the new closure. One may lower bound its size and turns by retaining just the path and those parts. Restricting to this smaller ancestor-closed tree cannot create turns.

Write $z,w$ for the numbers of same-direction and opposite-direction double steps. Each opposite pair contributes an old turn. In the new tree on path keys alone there are two chains starting at the request, the left one continuing right and the right one continuing left, with one extra leaf for each same-direction pair. This follows directly by processing the pairs upwards. An opposite pair prepends one key on each side, a same-direction pair prepends one key on one side with the grandparent as its outward leaf, and a final single rotation prepends just one key. Thus at least $z-p$ path vertices disappear from the closure. At most $z+2$ turns occur among post-step path edges. For each retained hanging component only its attachment edge and the two edges from its root can change turn status. Hence the potential drop is at least
$$
 2(z-p)+w-(z+2)-3c-Kb.
$$
Now use $s\le2(z+w)+2$ and $b\ge1$.

In particular on any family of offline optima where one can choose the maximizing sets with $\sum(4p+6c)\le L\sum b+Dn$, this gives competitive coefficient $2K+6+L$ and initialization $(6+D)n$. The terms count occupied subtrees, so long alternating paths without many such subtrees are covered. We have no all-input estimate of this residual. The sparse simulation alone does not supply one.

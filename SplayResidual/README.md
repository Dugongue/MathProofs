# Splay on four requested keys and a smaller residual

**On every tree, bottom-up Splay costs at most $5/2$ times the optimal offline cost plus $820n$ when at most four distinct keys are requested. The coefficient $5/2$ is sharp.** More generally, for each fixed support size the sharp coefficient with linear initialization is a computable rational number.

For arbitrary support we remove one of the two error terms in the [earlier estimate](../SplayCycles/Reductions.md) and reduce the coefficient of the other from six to four. We also bound how often disjoint time intervals can involve many more vertices than the entire request support. We have no constant competitive ratio independent of support size. The general dynamic optimality conjecture remains open in this analysis.

* [Potential and residual](Potential.md) proves the one-step estimate for arbitrary pairs of trees.
* [Finite reduction](Compression.md) proves exact projection of the offline execution, an interval bound for Splay and a finite formula for the sharp coefficient at each support size.
* [Integer certificates](Checks.md) gives executable verification code for the four-key theorem and small tests of the potential.

These are written arguments with finite computations. They have not been checked in a proof assistant. We make no claim of priority.

## Conventions

Use the rooted hull model described by [Levy and Tarjan](https://arxiv.org/abs/1907.06310). Each offline service selects an ancestor-closed set containing the requested key and reshapes it arbitrarily as a binary search tree. Hanging subtrees reattach in order. Its cost is the number of selected keys. Splay costs the number of vertices on its search path. Each ratio in this note uses these costs. We compare with any offline execution, allowing different initial shapes.

## Four keys

Assume the requested keys are $A<B<C<D$. For fewer keys use the [three-key theorem](../SplayCycles/README.md). Keep the ancestor closure of the four keys in the current Splay tree, discarding all other subtrees. A search never enters a discarded subtree. A rotation along the path moves it intact. Thus the retained set can only shrink. Write $N$ for its current size. The four targets are kept even after their last requests.

A **cover** is a shortest initial block of the remaining word containing all four keys. A final incomplete block is allowed. The cost of any such block, starting at size $N$, is at most $5/2$ times its offline cost plus $14N$. Indeed, project offline onto the retained set as in [the projection lemma](Compression.md). Before the final new key occurs there are at most three requested keys, so the earlier theorem gives coefficient $16/7$ and additive $12N+4$. The final singleton costs at most $N$, and $N\ge4$. The same argument covers an incomplete block.

### The outer gaps

Process three covers, stopping if the word ends. After the first, keys below $A$ and above $D$ have been discarded. For example, once $A$ reaches the root every smaller key belongs to its left subtree, which has no target.

After the third cover there is at most one retained key in each of $(A,B)$ and $(C,D)$. To see the first claim, take a request for $B$ during the second cover and the first subsequent $A$. Use the last $B$ before that $A$. In between, only larger keys are requested. The left subtree of $B$ stays unchanged and all its ancestors are greater than $B$. This follows inductively since a search passing through $B$ goes right and touches no smaller key.

The path from $B$ down to $A$ is entirely leftward. When splaying $A$, if $B$ is the grandparent in its pair, only the intervening parent remains between $A$ and $B$ on the path. If $B$ is the parent, a single rotation or a left-left pair with a larger grandparent puts $B$ immediately under $A$. Higher pairs use keys larger than $B$ and insert no further gap keys on that path. Subtrees in the open gap off the path now have no target. Reflection proves the other claim.

### The middle gap

Let $g$ count retained keys in $(B,C)$. Process two more covers whenever $g>6$. We claim the new count is at most $g/2+3$.

At a request for $B$ in the first of the two covers, immediately after the splay, every retained middle key is on the path from $B$ to $C$. Any off-path middle key would be trapped in a target-free interval between these endpoints. There are at most two intervening keys larger than $C$, namely $D$ and possibly one key of the right outer gap. The middle keys therefore form at most three uninterrupted runs. Each is a rightward chain with empty left children in the retained tree.

By the next cover each run has been hit, since $C$ occurs. Until first hit it remains intact as a hanging subtree. The first search entering a run traverses it all. Among $l$ consecutive ancestors at least $l/2-1$ bottom-up pairs lie wholly in the run. In every such right-right pair the demoted grandparent has no retained child after the step. Its old left subtree and the old parent's left subtree were empty. It is discarded. This proves the claim by summing over the runs, including any decrease before the chosen $B$.

For $h=g-6>0$ we have $N\le h+12\le13h$. The next positive excess is at most $h/2$. The sum of the starting sizes over pairs of covers is consequently at most $26n$, including a possibly incomplete final pair.

### Finishing the comparison

After these reductions $N\le12$. The sorted gaps in label indices between successive targets are $a,b,c$ with $1\le a,c\le2$ and $1\le b\le7$. Split at services that decrease the retained size. Across any intervening piece the root is a target and every leaf is a target. Project offline to the four targets. The [finite check](Checks.md) assigns labels from 0 through 9 to the pairs of shapes and verifies
$$
 2s-5b_{\rm off}\le h_{\rm next}-h_{\rm current}
$$
on every transition preserving the retained set. Thus each piece has excess at most $9/2$. There are at most eight decreasing services of cost at most 12 and at most nine pieces. The total additive allowance is bounded by
$$
 42n+28\cdot26n+8\cdot12+9\cdot9/2\le820n
$$
for $n\ge4$. No estimate of the hidden future sequence was used by Splay.

### Sharpness

On keys 0 through 6 start Splay at a tree rooted at 4 with a descending left chain $3,2,1,0$ and an ascending right chain $5,6$. Repeat the word $0,6,2,4$. Each request costs five and the shape returns. Hold the offline root at 2 with left child 0, right child 6 and 4 as the left child of 6. Insert the remaining labels in their ordered gaps. The four costs are $2,2,1,3$. If equal starts are required the first service can install this offline tree for seven touches. Repetition proves the lower bound. The [earlier certificate](../SplayCycles/Checks.md) also checks this word.

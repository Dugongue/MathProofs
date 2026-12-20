# Splay with three requested keys

**Theorem.** In the rooted hull model, bottom-up Splay on any initial tree of size $n$ satisfies
$$
 S(X) \le (16/7)\,\mathrm{OPT}(X)+12n+4
$$
whenever at most three distinct keys are requested. The coefficient cannot be decreased even with an arbitrary additive function of $n$. With four distinct requested keys a coefficient of at least $5/2$ is necessary.

These are partial results on dynamic optimality. The upper bound is uniform in tree size for the indicated request class. No bound independent of both tree size and request support is established here. The proofs use [finite integer checks](Checks.md). They have not been formally verified. We make no priority claim.

## Costs and a two-key estimate

Use the [transition tree model of Levy and Tarjan](https://arxiv.org/abs/1907.06310). An offline step selects an ancestor-closed set containing the request, replaces its tree by any BST on those keys and reattaches untouched components in order. Its cost is the number selected. Splay pays the number of nodes on the search path. Precise numerical ratios depend on this convention.

On a block with at most two keys, let $m$ be the length and $d$ the number of changes between consecutive letters. After a switch, the previous root lies at depth at most two by the final single or double rotation. Repeats cost one. Apart from the first access and first switch, every switch therefore costs at most three. The block costs at most $m+2d+2n$. Two consecutive unit offline steps must request the same root. Every change consequently has a nonunit endpoint and the offline block cost $B$ satisfies $2B\ge 2m+d\ge m+2d$. This comparison holds from arbitrary, possibly different, starting trees.

## Compressing the Splay state

Write the keys as $A<M<C$. Partition the initial segment ending when all three have appeared into at most two blocks, one before the last new key and one singleton. Next wait through the next occurrence of $M$, using at most two more such blocks. Finally wait until both extremes have occurred after that middle request, again splitting just before the last missing extreme. If any wait fails the rest uses at most two keys and the argument ends there. These at most six blocks cost at most twice their offline cost plus $12n$.

Here are the details of why the remaining suffix has a bounded state space.

* Once $A$ has been splayed, all smaller keys are in its left subtree. This subtree remains intact. Subsequent requests are at least $A$, so a rotation involving $A$ can never involve a smaller key. The same holds at $C$ on the other side.
* Take the first $A$ after the designated middle request and the last $M$ preceding that $A$. Only $C$ can occur in between. From the time $M$ becomes root until this $A$, its left subtree is unchanged and its ancestors are larger than $M$. Indeed the only possible intervening change is a splay of $C$ from root $M$, after which repeats do nothing.
* In the search for $A$ the portion from $M$ to $A$ goes exclusively left, since all keys smaller than $A$ are below $A$. In bottom-up splaying each left-left pair strictly below $M$ moves both processed vertices into the right subtree of $A$. If $M$ is the grandparent in a double rotation, the path from $A$ to $M$ then contains just the intervening parent. If $M$ is the parent, the last single rotation or a left-left step with a larger grandparent makes $M$ a child of $A$. Any subsequent pairs have both ancestors above $M$ in key order. They place no new keys of $(A,M)$ on the path to $M$.
* At that instant $A$ is root. All other keys strictly between $A$ and $M$ lie in subtrees entirely within that open gap, hanging off the path to $M$. They can never be touched again. A search for a requested key never enters such a component, and rotations on a search path preserve every hanging component as an intact subtree. Reflect the argument for the first $C$ after the designated middle request.

Discard these permanently unused subtrees. Rotations commute with replacing them by empty links. In sorted order the surviving keys can be labeled $0$ through $a+b$, with requests at $0,a,a+b$ and $a,b\in\{1,2\}$. This compression is only applied to Splay. The offline tree can still have an arbitrary number of keys.

## Six observations of the offline tree

Index the active keys by 0, 1, 2. Record the root index $r$, using 3 for any other root. For an extreme root record also its child on the side of the other two keys if that child is active. If inactive, substitute any one fixed choice of the two possible active indices. This gives six states
$$
 (0,1),(0,2),(1,*),(2,0),(2,1),(3,*).
$$
Write $(r,y)$ and $(u,v)$ for consecutive states and $p$ for the requested index. Charge three except in these cases, in order.

1. For an unchanged state requesting its root, charge one.
2. For an unchanged state with $r\in\{1,3\}$ or $p=y$, charge two.
3. For different root indices with $p\in\{r,u\}$ charge two if either index is 3, or if both $(r=1\text{ or } y=u)$ and $(u=1\text{ or }v=r)$ hold.

These charges lower-bound every actual step. A unit step leaves the tree unchanged. A two-key step either leaves it unchanged and accesses the root or a child, or rotates the root with a child. A rotation serving an active key cannot have both endpoints inactive. When both endpoints are active the old and new child tests are necessary at extreme roots. No consistency of the hidden tree beyond these observations is needed.

For every reduced Splay tree and observation pair, enumerate each request and every possible next observation. With Splay cost $s$ and abstract charge $b$, the [checker](Checks.md) constructs an integer function $h$ between 0 and 23 satisfying
$$
 7s-16b\le h(\text{next})-h(\text{current}).
$$
The four products have 30, 84, 84 and 252 states. Summing gives suffix cost at most $16/7$ times the actual offline cost plus $23/7$. Adding the prefix proves the theorem.

## Periodic witnesses

Use the recursive tree enumeration in [Checks](Checks.md) with zero-based indices, increasing root, then left index, then right index. The following rows each return Splay to its initial tree. Offline keeps its tree fixed and pays search path lengths.

| Tree size | Initial Splay index | Offline index | Word | Splay costs | Offline costs |
|---:|---:|---:|---|---|---|
| 5 | 7 | 20 | 4, 2, 4, 0 | 3, 5, 3, 5 | 2, 1, 2, 2 |
| 7 | 253 | 185 | 0, 6, 2, 4 | 5, 5, 5, 5 | 2, 2, 1, 3 |

Start both trees in the indicated Splay shape. Offline can install the displayed shape at the first request for at most $n$ touches. Repetition absorbs this one-time difference. Unused larger keys can be hung from the maximum in either example. Thus any universal coefficient in this model is at least $5/2$.

## Beyond three requests

[All-size reductions](Reductions.md) give an equivalent sparse graph and a potential estimate for arbitrary support. [Finite checks](Checks.md) also compute the exact unrestricted ratios through seven keys.

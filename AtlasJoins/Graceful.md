# Four residue classes in graceful tree transfers

ProofAtlas 434 asks for graceful labelings of all finite trees. The [explicit order bound of Long](https://hexagonmath.org/pdf/2612.09063v3#page=1) addresses sufficiently large trees. Our partial result has no order threshold. We use [Superdock's interval transfers](https://arxiv.org/abs/1402.6570), keeping track of a joint parity invariant of the two alternating index classes. We first give an exact test for a specified kind of transfer above a local threshold, then use it to label trees of arbitrary height.

## A class of trees

Let every leaf have depth $h\ge2$ from a root. Assume the following.

* Every internal vertex has at least five children.
* Levels $1,\ldots,h-1$ each have odd size.
* There is a path $v_0,\ldots,v_{h-1}$ starting at the root, with each $v_{i+1}$ a child of $v_i$. For every $0\le i\le h-2$, the vertex $v_i$ has at least seven children. Among its children other than $v_{i+1}$ there are two whose numbers of children have opposite parities.

**Theorem.** The tree has a graceful labeling with root zero. There is no parity requirement on the total number of leaves. Children off this path may themselves branch irregularly subject to the displayed conditions.

We use labels $0,\ldots,N$ for a tree with $N$ edges, equivalent by translation to the Atlas convention.

## Transfer rule

Start with a star centered at zero. If an interval of pendant labels has endpoint sum equal to the sum of the labels of its current parent and another vertex outside the interval, it may be reattached to that vertex. Reflection in the midpoint permutes the interval and preserves the multiset of absolute differences under the change of parent. Reattaching pendant vertices preserves the tree.

Order the labels by

$$
f(1),f(2),f(3),\ldots=0,N,1,N-1,2,N-2,\ldots
$$

with virtual predecessor $f(0)=N+1$. A block of $m$ consecutive targets uses local indices $1,\ldots,m$, and local index zero denotes the preceding position. The labels on either parity of indices have absolute step one. At arrival the moving interval has endpoint sum equal to the previous and current target labels added together. In a move with previous, current and next indices $p,i,q$, consecutive indices of the walk must have opposite parity. Trimming the interval at its ends to leave $\ell$ children at $i$ is possible precisely when

$$
\ell\ge |p-q|/2,\qquad \ell\equiv |p-q|/2\pmod 2
$$

provided a nonempty remainder is available and the receiving vertex lies outside that remainder. Indeed the sum of the two trim amounts is $\ell$, while their signed difference must equal the change of endpoint sum. An index can be visited repeatedly, with contributions added. All moves use subintervals of the preceding moving interval.

## The signature test

Consider first the integer walk problem, with sufficient transferable supply and the targets available. Start with indices $0,1$ and prescribe positive total leaves retained $d_1,\ldots,d_m$. A clean exit has final arrow $m\to m+1$, the first use of $m+1$. A terminal walk stops within the block and assigns the whole remaining supply to the final target. All other visits follow the trim rule. In both cases intermediate targets are in $1,\ldots,m$.

Write $\sigma$ for the four bits counting, modulo two, the even $d_i$ in each index class modulo four, taken up to simultaneous complementation. For $0\le r\le3$ let $\sigma_r$ be the signature with even entries exactly at the last $r$ indices.

**Proposition.** For $m\ge4$ and all $d_i\ge5$, a clean exit exists exactly for $\sigma=0$, and a terminal walk exists exactly for $\sigma$ among $\sigma_0,\ldots,\sigma_3$. The necessary conditions hold even without the lower bound on $d_i$.

**Necessity.** Work over the binary field. Put $u_i=\lfloor i/2\rfloor\bmod 2$ and let

$$
X=\sum_{i\ {\rm odd}} d_i,\qquad
Y=\sum_{i\ {\rm even}} d_i,\qquad
Z=\sum_i u_i d_i .
$$

After any number of departures use the same sums with only contributions already left. The current ordered pair of indices consists of an even and an odd index. Their $u$ values, in that parity order, are $X,Y$, and $Z=XY$. Initially both values vanish. A departure at an odd index replaces the even index $p$ by $q$, changing $X$ by $u_p+u_q$, exactly the parity of the leave count. The change of $Z$ is $Y$ times this change. Even departures are symmetric. The final untrimmed contribution also preserves $Z=XY$, since the multiplier $u_i$ is the other coordinate.

The four residue counts of the $d_i$ modulo two map to $(X,Y,Z)$ with kernel spanned by $(1,1,1,1)$, since each index parity has one residue of each $u$ value. Counting even entries instead gives the same map up to a fixed translation. A clean exit fixes the final pair to $m,m+1$, so its signature equals that of the all-odd forward walk. For a terminal walk the identity $Z=XY$ permits at most four signatures. The four suffix signatures are distinct and realized by the following walks. For $r=0,1$ go straight to $m$ and finish there. For $r=2,3$ go to $m$, turn back and finish at $m-r+1$. At the turn the minimum leave is zero, at the other nonterminal visits it is one. Choosing the final remainder parity appropriately gives the indicated signature.

**Sufficiency.** Choose the indicated forward or turning walk as the base. On the first forward arrival at any $j\ge4$ we may insert

$$
j\longrightarrow j-3\longrightarrow j-2\longrightarrow j-1\longrightarrow j .
$$

The preceding and following indices of each new departure differ by two in absolute value, including the departure at $j$ toward $j-3$. Returning to $j$ restores the previous index $j-1$. The insertion contributes exactly one extra minimum leave at each of the four positions. Its parity vector is the indicator of four consecutive indices.

The $m-3$ such indicators are independent by their successive leftmost positions. They span the kernel of the three residue tests since each has zero image. The prescribed parities therefore differ from the base parities by a sum of distinct insertions. For a terminal walk count a nominal even or odd remainder at its final index according to the base pattern. Insertions adjust prior contributions and leave that required remainder parity unchanged.

Each position receives at most four extra unit contributions. For a clean exit all minimum totals are at most five. In a terminal walk the only possible nonterminal position crossed twice in the base is $m-1$, which belongs to at most two insertions. The final position is among the last three, so its prior minimum contributions total at most four. Thus a positive remainder is available there. Increase one departure at each other position by the required even surplus and give the final position its remaining amount at the end. This proves the proposition. The single-target clean exit for an odd count also follows directly.

## Realizing the tree

Process internal vertices one level at a time as consecutive blocks in the displayed label order. Use a clean exit on each level except the last internal level, where the terminal test applies. The root can use a clean exit because it has an odd number of children.

For precision, suppose all targets through a level are already fixed outside the moving interval, and the interval consists of all later positions in label order. This holds initially for the root. After a clean block the total number of children retained has the same parity as the block length. Indeed the clean signature is zero, so the number of even entries is even. Cumulatively, if the last global index processed is $k$, the number $t$ of positions retained from the initial star leaves satisfies $t\equiv k\bmod2$. The residual endpoint sum is $f(k)+f(k+1)$, equal to $N+1$ for even $k$ and $N$ for odd $k$. Together with the size $N-t$ this determines the residual interval as the suffix after the first $t$ star leaves in the alternating order. In particular the receiving target $k+1$ has already been left outside the transferred interval. The positions retained during the block constitute exactly the next level. There is always transferable supply for a clean exit because a further level of children is still needed. At earlier moves the receiver is already fixed, and the sum of contributions yet to be assigned provides sufficient supply.

It remains to order siblings so that the required signatures are available. Arrange for $v_i$ to be first on its level. For the clean walk at that level, assign all surplus at the first position to its first departure. Only one four-position insertion can revisit that position. Consequently at least six of the children of $v_i$ are left on the first departure, which goes straight to local index two. The interval at the start is an alternating suffix, and the first departure retains an odd number of its initial positions. Indeed for global first index $j$ the initial endpoint sum $f(j-1)+f(j)$ changes to $f(j)+f(j+1)$, precisely the change obtained by deleting the first position of that suffix, with further pairs removed symmetrically.

Give the first retained position to $v_{i+1}$. The next five positions are available for siblings of mixed child-count parity. Permuting these five while leaving all other assignments fixed realizes every signature of the prescribed total parity. To see this, the five consecutive positions represent all four residues with one repeated. For one even entry every singleton residue is possible. For two even entries all pairs of distinct residues and a repeated residue are possible, giving all four classes modulo complementation. Three and four follow by taking complements within the five positions. The remaining positions outside these five add a fixed translation.

On each nonterminal child level the number of even entries is even since its own size and the following size are odd. Select the zero signature. On the last internal level select $\sigma_0$ or $\sigma_1$ according to the total parity. The proposition now applies every time. The actual children are placed only among positions retained by their own parent, so the final labeled tree has the required sibling structure. The root stays zero throughout.

The obstruction is exact for the stated walk rules. A failed signature does not exclude other graceful labelings. The proof leaves arbitrary branching, early leaves and the unrestricted conjecture unresolved.

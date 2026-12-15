# Boolean observation budgets and Turán density

A world assigns bits to a finite set of question coordinates and has a unique required Boolean output. We allow promises on the worlds. An adaptive strategy may request each coordinate at most once per branch, at unit cost. For output $c\in\{0,1\}$ an adversary can flip up to $t_c$ replies and visibly erase up to $s$ others. The strategy knows both allowances but has no advance knowledge of the output. A fixed strategy selects all its questions before observing any replies. Both types must return the required bit for every admissible world and every allowed corruption.

Write $B_{s,t_0,t_1}(d)$ for the largest possible minimum fixed price of a Boolean problem admitting adaptive depth at most $d$. For all $s\ge0$ put $k=s+t_0+t_1$ and $T=\max(t_0,t_1)$. For $s\ge1$ define $\pi_{s,k}$ as the limiting maximum density of an $s$-uniform hypergraph containing no complete $s$-uniform hypergraph on $k$ vertices. This limit exists because restricting to a uniformly random smaller vertex set preserves the expected edge density, so the maxima are nonincreasing from order $k$ onward. Set $\pi_{0,k}=0$ by convention.

**Theorem.** For all fixed nonnegative integers $s,t_0,t_1$, as $d\to\infty$,
$$
 B_{s,t_0,t_1}(d)=\big(1-\pi_{s,s+t_0+t_1}+o(1)\big)2^{d-s}\binom ds .
$$

In particular the leading coefficient is one when there are only flips, only erasures, or at most one erasure. For $s=1$ the forbidden configuration bounds the number of singleton edges by $k-1$. For $s=k$ it forbids every edge. For $s\ge1$ the coefficient is always positive, since every $k$-set must contain a missing $s$-edge, so the missing density is at least $1/\binom ks$. The formula does not assume an explicit value of any unresolved hypergraph Turán density.

A fixed question set suffices exactly when every pair of oppositely labeled worlds disagrees on at least $k+1$ selected coordinates. Otherwise one can erase up to $s$ disagreements and split the remaining disagreements between the two flip budgets, producing an ambiguous transcript. Conversely every ambiguous transcript yields such a pair.

## 1. The upper bound

If $s\ge1$, take an $s$-uniform hypergraph without a complete $k$-set on the coordinate labels, padded with dummy labels to at least $k$ vertices. Choose a hypergraph of maximum density, and randomly permute its labels. Retain every question at a tree node reached with fewer than $s$ erasures. At nodes reached with exactly $s$ erasures retain the question unless the set of erased labels is a hyperedge. Use the union of retained questions, regardless of other occurrences. When $s=0$ retain all questions.

Suppose two opposite worlds disagree on at most $k$ retained coordinates. Extend these disagreements to a $k$-set of labels, using dummy labels if necessary even for $s=0$. For $s\ge1$ choose an $s$-subset of it which is not a hyperedge. For $s=0$ choose the empty subset. On a joint traversal, erase every requested coordinate of this subset. Return common truthful replies elsewhere when possible. Split the remaining disagreements between the two flip budgets. Inductively every node encountered is retained, since after all $s$ erasures the erased set is exactly the chosen subset. Thus at most $k-s=t_0+t_1$ disagreements outside the chosen subset require handling. The two worlds reach the same leaf, a contradiction.

Each reachable prefix of length $i$ has at most $s$ erased positions. For fixed $s\ge1$ the total number of internal nodes with fewer than $s$ erasures is at most
$$
 \sum_{i<d}\sum_{j<s}\binom ij2^{i-j}=O_s(2^d d^{s-1}).
$$
There are at most $\sum_{i<d}\binom is 2^{i-s}\le 2^{d-s}\binom ds$ internal nodes with exactly $s$. By the no-repetition rule each such node has $s$ distinct erased labels. Its probability of retention is at most $1-\pi_{s,k}$. Taking expectations proves the upper bound. For $s=0$ the full tree has at most $2^d-1$ internal nodes.

In the noiseless case the full bound is attained by a complete binary tree asking one fresh coordinate per internal node and returning the parity of the path bits. To see that each coordinate is essential, fix the replies leading to its node. Assign zero on both descendant subtrees. Changing the node bit alone changes the output. For the remainder assume $k>0$.

## 2. The address and the final decision

For large $d$ use $m=\lfloor\sqrt d\rfloor$ successive blocks of length $r=\lfloor(d-\sqrt d)/m\rfloor$. Reserve $h=d-mr$ questions for the final decision. Thus $m,r,h$ all tend to infinity and $mr/d\to1$. Set $b=\lfloor\sqrt r\rfloor$. Erasures are denoted by stars. The **address** is the exact sequence of the first $mr$ replies, including stars.

Each block starts as a complete binary tree of height $r$ with distinct question coordinates at its internal nodes. Each block begins at its own root regardless of earlier blocks. If there is a first erasure in that block, at an ordinary node of depth position $j$ counting from one, use the next $b$ requests, if available, for a string of fresh bits specific to that node. If they are all zero or all one, enter the corresponding child of the erased node in the original tree, using just the remaining requests of the block. If the string is nonconstant, continue instead in a fresh binary tree specific to the erased node and the string. If fewer than $b$ requests remain use only fresh bits until the end of the block. After any second erasure in the block use fresh bits to finish it. All extra coordinates are separate from the ordinary trees and from other blocks. Returning to a child of the erased node never repeats a coordinate along a branch.

For each possible address provide a separate full binary tree of depth $h$, with all internal coordinates fresh. In this final tree treat erasures as zero. Given the resulting path bits, return zero if their weight is at most $s+T$, one if their number of zeros is at most $s+T$, and otherwise the parity of the path. Take $h>2(s+T)$.

Two features of each final tree will be used.

* When all coordinates in it are set equal to a bit $c$, it returns $c$ despite any allowed remaining corruptions.
* At $(1-o(1))2^h$ of its internal nodes there are two assignments differing only at that node and giving opposite outputs without corruption. Indeed keep those nodes whose path prefix already has more than $s+T$ copies of each bit. Fix that prefix and take zero throughout both descendant subtrees. The node bit then changes parity and neither constant rule applies. At each level at most $2\sum_{j=0}^{s+T}\binom hj$ prefixes were excluded, giving only polynomial loss in $h$.

Call the nodes kept in the second statement pivotal. Define the admissible worlds to consist of **all** bit assignments whose honest output $c$ remains unchanged under all corruptions with at most $t_c$ flips and $s$ erasures. The required output is $c$. Thus each world has an unambiguous label even when the flip allowances differ. This defines a Boolean promise problem with adaptive depth at most $d$. Its content will follow from explicit pairs of admissible worlds. The definition imposes no requirement that different worlds have the same address or agree about which coordinates are pivotal.

## 3. Finding compatible addresses inside a dense set

Call an address regular if exactly $s$ different blocks each contain one erasure, all other blocks contain no erasure, each erased position lies among the first $r-b$ positions of its block, and each string of $b$ replies immediately following an erasure is nonconstant. There are
$$
 N=\binom ms (r-b)^s 2^{mr-s}(1-2^{1-b})^s
   =(1+o(1))2^{mr-s}\binom ds
$$
regular addresses.

**Claim.** Fix $\varepsilon>0$. In any family of regular addresses of density at least $\pi_{s,k}+\varepsilon$ among the regular ones, for sufficiently large $d$, the following pattern occurs.

Choose $k$ marked blocks. In each marked block $i$ choose one erased string $E_i$ and two ordinary strings $L_i^0,L_i^1$. All three share a prefix preceding the star of $E_i$, and at that star position the ordinary strings have bits zero and one respectively. In every other block fix one ordinary string. The family contains every address taking $E_i$ on any $s$ of the marked blocks and either ordinary choice on each of the other marked blocks.

*Proof.* Independently in every block choose a uniform position $j$ from $1$ to $r-b$ and a uniform binary prefix $u$ of length $j-1$. Draw $E_i$ with that prefix and a star at $j$, with uniform remaining bits subject to the nonconstant condition. Independently given $j,u$, draw a uniform ordinary continuation to form $L_i$. Marginally $L_i$ is uniform on all binary strings of length $r$ and $E_i$ is uniform over its allowed strings.

Form a random $s$-uniform hypergraph on the $m$ blocks, declaring $S$ an edge if using $E_i$ on $S$ and $L_i$ elsewhere gives a member of the family. Its expected density is at least $\pi_{s,k}+\varepsilon$. For $s\ge1$, choose a fixed $q\ge k$ such that the maximum density on $q$ vertices without a complete $k$-set is at most $\pi_{s,k}+\varepsilon/2$. A uniform $q$-subset of blocks has the same expected density, so it contains a complete $k$-set with probability at least $\varepsilon/2$. By averaging over its $\binom qk$ subsets, some fixed $k$-set of blocks is complete with probability at least $\varepsilon/(2\binom qk)$. For $s=0$ the sole condition is that the all-ordinary address belongs to the family, an event of probability at least $\varepsilon$ for any fixed choice of marked blocks.

Now replace the ordinary choice in one marked block at a time by two ordinary choices, one for each bit at the star position and with independent uniform suffixes. Require every new choice in every previously required address. If the old success probability is $p$, we show that the new one is at least
$$
 p^2-\frac{1}{r-b}.
$$
Condition on all samples outside the block under consideration. The old event is the product of indicators $f(L_i)g(E_i)$, grouping together the conditions that use the ordinary and the erased strings respectively. In particular $f$ is a function of an ordinary string alone, independent of the chosen position $j$ and prefix $u$. Let $F_c$ be its conditional mean on ordinary strings starting with $uc$, for $c=0,1$, and $G$ the conditional mean of $g$ given $j,u$. The old probability is $\mathbb E[G(F_0+F_1)/2]$ and the new probability is $\mathbb E[G F_0F_1]$, with expectations including the outside samples. Since $0\le G\le1$, the new probability is at least
$$
 p^2-\mathbb E[(F_0-F_1)^2/4]
$$
by the identity for a product and the mean-square inequality.

For fixed outside samples reveal the bits of a uniform ordinary string successively. The mean of $f$ conditional on its first $j$ bits has a mean square exceeding that at $j-1$ by exactly the prefix average of $(F_0-F_1)^2/4$. This follows by averaging the two possible next bits. Summing over the first $r-b$ positions telescopes to at most one. Averaging over the chosen position proves the asserted loss. There are only $k$ replacements, with $k$ fixed, so an initial probability bounded below by a positive constant stays positive for large $r$. This proves the claim. $\square$

## 4. Opposite worlds that agree on almost every question

Take any fixed sufficient set of questions. Call a regular address incomplete if some pivotal coordinate in its final tree is missing from the set. Suppose that the incomplete addresses contain the pattern from Section 3.

Construct two worlds, intended to have outputs zero and one. In each unmarked block assign identical coordinates in both worlds so the honest path is the prescribed ordinary string. In a marked block make the two worlds differ at exactly one ordinary node, namely the node after the chosen prefix. Call it the split. Give it bit zero in world zero and bit one in world one. Prescribe the common prefix bits and then the two desired ordinary suffixes identically for both worlds. The suffixes use disjoint subtrees, so in the absence of errors the resulting paths are $L_i^0$ and $L_i^1$.

For erasure at the split, prescribe identically in both worlds the nonconstant string and fresh continuation of $E_i$. For erasure earlier on the common prefix, set the corresponding $b$ extra coordinates in both worlds all equal to the true common bit at that erased node. Thus an isolated premature erasure rejoins the correct child and the split still occurs within the block, since its position was at most $r-b$. All remaining block coordinates can be set identically in both worlds.

Consider any address accessible from **both** worlds, allowing different corruption patterns. Each marked block must contribute at least one unit to the sum of the two flip counts plus the number of shared erasures, since otherwise its honest paths would differ. The total available is at most $t_0+t_1+s=k$. Hence every marked block contributes exactly one, unmarked blocks have no corruption, and all budgets are exhausted. A single flip before the split cannot yield a common reply at a node where the worlds agree. A single erasure before it rejoins the correct branch and leaves a disagreement at the split. Thus the sole corruption in a marked block occurs at its split, giving one of $E_i,L_i^0,L_i^1$. Exactly $s$ blocks use the erased option. Every common address is consequently incomplete, and no errors can remain for a final tree at any common address.

Assign the final trees independently of each other. For a common address choose one missing pivotal coordinate. Use assignments differing only there and yielding the intended honest outputs, in the correct order. At an address reachable from exactly one world, set **both** worlds' entire final tree constantly equal to that world's bit. This works for every corruption still possible after that address. At unreachable addresses use identical arbitrary bits. Reachability of an address depends only on the block coordinates, so these choices are simultaneous and create no new reachable address.

Both worlds therefore satisfy the promise, and their fixed replies differ on at most the $k$ split coordinates because every difference in a final tree was omitted. This contradicts sufficiency. The pattern is impossible among incomplete addresses.

Section 3 now bounds their density by $\pi_{s,k}+o(1)$. Every remaining regular address requires all its pivotal coordinates. The final trees use disjoint questions, giving a fixed price at least
$$
 (1-\pi_{s,k}-o(1))N(1-o(1))2^h
   =(1-\pi_{s,k}-o(1))2^{d-s}\binom ds.
$$
This matches the upper bound and proves the theorem. $\square$

## 5. What the formula determines

For fixed $s\ge1$ and $k=s+t_0+t_1$, the limiting ratio of the largest fixed Boolean price to $2^{d-s}\binom ds$ determines the Turán density of the complete $s$-uniform hypergraph on $k$ vertices, and conversely. Thus even a binary output can encode an extremal hypergraph constant. Equal flip budgets $t_0=t_1=t$ recover $k=s+2t$. Asymmetry allows every integer $k\ge s$ by taking $t_0=0$ and $t_1=k-s$. In particular three erasures with one flip permitted only for output one give coefficient $1-\pi_{3,4}$, while permitting one flip for both outputs gives $1-\pi_{3,5}$. This equivalence concerns a worst case over promised problems. It gives no automatic decision method for a particular promise presented in prose.

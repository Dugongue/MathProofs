# How many answers are needed for the largest observation gap?

Keep the unit-cost binary questions, no repetitions on a branch, $s$ visible erasures and $t$ flips. Each admissible world now accepts a nonempty subset of $a$ possible answers, with $a\ge2$. Let $M_{a,s,t}(d)$ be the maximum, over problems admitting adaptive depth at most $d$, of the minimum number of questions fixed in advance. We allow arbitrary promises on the worlds. Write
$$
 V_s(d)=2^{d-s}\binom ds.
$$

**Alphabet theorem.** The least fixed number $a$ for which $M_{a,s,t}(d)/V_s(d)$ tends to one is
$$
 \begin{cases}
 2 & t=0\text{ or }s\le1,\\
 3 & t>0\text{ and }2\le s\le3,\\
 4 & t>0\text{ and }s\ge4.
 \end{cases}
$$
With one answer every solvable problem has fixed price zero. The theorem concerns the leading constant, with $s,t$ fixed and $d$ tending to infinity.

We first give a finite hypergraph description of the constant at **every** alphabet size. The case $s=0$ already follows from the Boolean theorem at equal flip budgets for the lower bound and the count of all internal nodes for the upper bound. Hence assume $s\ge1$.

## 1. Failure patterns on the answer rows

A fixed set fails precisely when there is a transcript and, for each answer $i$, a compatible world rejecting $i$. These worlds can be chosen independently and need not be distinct. Each queried coordinate gives a binary column across these $a$ rows. Drop constant columns and regard each other column up to bitwise complementation. Thus the column types are the unordered nontrivial bipartitions of the rows. Distinguish different occurrences of the same type.

Call a multiset of such columns feasible if one can erase at most $s$ occurrences and assign a common reply bit to every other occurrence, disagreeing with each row at most $t$ times. Either orientation of each column works by complementing the reply as well. Feasibility is downward closed, and at most $s+at$ occurrences are possible because each unerased column uses at least one flip. Thus there are finitely many maximal feasible multisets. Every realization of any maximal multiset exhausts all $s$ erasures and every row's $t$ flips. Otherwise append a new erased column or a column disagreeing only with a row that has a spare flip.

For each maximal multiset $N$ form the $s$-uniform hypergraph $H_N$ on its occurrences whose edges are the erasure sets of feasible realizations. Write $\mathcal J$ for this finite family and $\pi(\mathcal J)$ for the limiting maximum density of an $s$-uniform hypergraph containing no member as a subhypergraph. Copies need not be induced. Existence of the limit follows by averaging over restrictions to smaller vertex sets.

**General law.**
$$
 M_{a,s,t}(d)=\big(1-\pi(\mathcal J)+o(1)\big)V_s(d).
$$

### Upper bound

Pad the question labels by dummy labels as needed to allow disjoint additions of up to $s+at$ labels. On this ground set take a maximum-density hypergraph avoiding $\mathcal J$, randomly permuted. Retain a node's question unless the prefix already has $s$ erasures and the set of their labels is a hyperedge. Request the union of the retained questions in advance.

If this fails, take one rejecting world per answer as above. The multiset of nonconstant columns on the retained set is feasible. Extend it to a maximal one on extra dummy labels. Some feasible erasure set is absent from the chosen hypergraph, since otherwise these labels give a copy of $H_N$. Traverse the tree on the corresponding common transcript, replying honestly on constant columns. Every encountered question is retained. Before $s$ erasures this is automatic and after $s$ the erased labels form the chosen nonedge. Restrictions of the common transcript remain within the allowances of each world, so the final answer fails on one of them. This contradicts correctness.

At most $\sum_{i<d}\sum_{j<s}\binom ij2^{i-j}=O_s(2^d d^{s-1})$ nodes occur with fewer erasures. At most $V_s(d)$ occur with exactly $s$, each retained with probability at most $1-\pi(\mathcal J)$. Taking expectations proves the bound.

### Lower bound

Use the address construction of *Boolean observation budgets and Turán density*, Sections 2 and 3, with equal flip allowances. We recall the ingredients needed here.

* The address consists of $m$ independent blocks, each of length $r$, followed by a final tree of depth $h=d-mr$. Here $m,r,h$ tend to infinity, $mr/d\to1$, and the recovery string length $b$ tends to infinity with $b=o(r)$. Distinct blocks use disjoint coordinates. An ordinary block is a binary tree with fresh questions. After the first erasure, $b$ fresh replies all equal to one bit rejoin the ordinary subtree at the child indicated by that bit. A nonconstant recovery string leads to a fresh continuation.
* A regular address erases one position in each of $s$ distinct blocks, with no other erasures. Each erased position is at most $r-b$ and followed by a nonconstant recovery string. There are $(1+o(1))2^{mr-s}\binom ds$ such addresses.

In each private final tree choose $a$ binary codewords of length $h$ with pairwise distances greater than $2(s+t)$. For example cycle through the $a$ positions of the distinct unit vectors in $\{0,1\}^a$, repeating each vector to length $h$ and truncating the last copy. Erasures are treated as zero. Return the index of a codeword within distance $s+t$ of the path string, if any. Otherwise return answer one or two according to parity. Setting every coordinate at each depth to the corresponding bit of one codeword forces its answer under any remaining allowed errors. This remains true even if earlier errors change which nodes are reached.

Call a node pivotal if its path prefix is already farther than $s+t$ from each corresponding codeword prefix. Only $O_{a,s,t}(h^{s+t+1})$ nodes are excluded by counting the small Hamming balls on each level. At a pivotal node two honest assignments differing only there can return one and two, by fixing the incoming path and taking zero throughout both descendant subtrees.

The admissible worlds are pairs of a bit assignment and an index $i$ such that the strategy never returns $i$ on that assignment under the allowed corruptions. The world accepts all answers except $i$. Thus the strategy is correct by definition. We construct the needed worlds explicitly.

Given a fixed sufficient query set, call a regular address incomplete if it lacks some pivotal question of its final tree. Suppose these have density at least $\pi(\mathcal J)+\varepsilon$ along arbitrarily large depths, with $\varepsilon>0$. The pattern argument in Section 3 of the Boolean proof applies with the following modification.

In each block independently sample an ordinary string $L$ and an erased string $E$ sharing a prefix up to the chosen erasure position. As in that proof choose the position uniformly in $1,\ldots,r-b$, the prefix uniformly and the two continuations independently, imposing the nonconstant recovery condition for $E$. The random $s$-uniform hypergraph on the blocks declares a set an edge if the corresponding choice of $E$ there and $L$ elsewhere gives an incomplete address. Its expected density is at least $\pi(\mathcal J)+\varepsilon$. For some fixed $q$ a random $q$-subset therefore contains a member of $\mathcal J$ with probability at least $\varepsilon/2$, by taking $q$ so the maximum avoiding density is at most $\pi(\mathcal J)+\varepsilon/2$. Since there are boundedly many possible copies on $q$ points, some fixed injection of the occurrences of some maximal $N$ into blocks succeeds with probability bounded below independently of depth.

In each marked block replace $L$ by both possible ordinary continuations $L^0,L^1$ splitting at the star of $E$. Require the pattern to work for either choice on every edge where that block is ordinary. The replacement estimate of Section 3 applies unchanged, since after conditioning on the other blocks the event factors as $f(L)g(E)$ for any fixed list of required edges. It sends probability $p$ to at least $p^2-1/(r-b)$. At most $s+at$ replacements are needed, so a simultaneous pattern exists. We have obtained an incomplete address for every edge of $H_N$ and every choice of ordinary branches on its complement.

Construct one world per row. In each marked block, at the split node immediately after the prescribed common prefix, assign the bits of the corresponding column across worlds in any chosen orientation. On all other coordinates of this block use identical bits in all worlds. Set the two ordinary suffixes on their respective disjoint subtrees and arrange the erased continuation $E$ on its fresh coordinates. For any earlier erasure on the common prefix, arrange the constant recovery string selecting the true child. The split then still occurs before the end of the block since its original position is at most $r-b$. Unmarked blocks have the same bits in every world and give the prescribed ordinary strings when honest.

**Checking arbitrary corruptions.** A full address reachable from all $a$ worlds determines a feasible realization of $N$ using at most the actual number of erasures and no more than the actual flips of any individual row. To see this, examine each marked block.

1. If a common bit before the split is flipped in every row before any erasure or divergence, choose any ordinary reply for the abstract column. This uses at most those flips and saves a flip on at least one row, since the column is nonconstant.
2. If an erasure occurs before the split on the true prefix, consider its recovery string. Another erasure anywhere in the block permits charging just one erased column with an erasure spared. A common flip during recovery permits charging an ordinary column using at most those flips, with an erasure spared. Otherwise the block returns to the true path. If there is a subsequent common flip before the split, again charge an ordinary column using at most those flips. If the split is reached, charge precisely the reply there, sparing the premature erasure.
3. In the absence of premature errors, charge precisely the reply at the split, either one erasure or the flips of the rows disagreeing with the common reply.

All uncharged errors, including any in unmarked blocks or after a split, would leave some allowance unused in this realization. That contradicts maximality. Thus every common address comes from an edge of $H_N$ and ordinary choices in the pattern, and all budgets are exhausted. Both ordinary branches were included, so the argument does not prescribe a majority reply or exclude a feasible minority reply.

At such an address use the missing pivotal coordinate to obtain honest output two for row one and one for every other row. Assignments coincide away from the missing bit and no errors can remain. At any address attainable by only a proper subset of rows, choose an answer whose index lies outside that subset and force its codeword in every row's final tree. This protects all remaining error budgets simultaneously. The address questions are separate from the final trees, so these assignments do not change reachability. All worlds satisfy their promises.

On the fixed question set the only nonconstant columns are now a submultiset of $N$, since all differences outside the splits were hidden. A feasible realization restricted to these columns gives a common corrupted transcript after adding the common truthful replies. Every output is rejected by one of the constructed worlds. This contradiction bounds the incomplete density by $\pi(\mathcal J)+o(1)$. Counting the disjoint pivotal questions on all other regular addresses proves the general law. $\square$

## 2. Evaluating the alphabet threshold

**Two answers.** A nonconstant column is a single disagreement. The maximal feasible multiset has $s+2t$ occurrences and every $s$-subset is an erasure set. Thus the forbidden hypergraph is the complete one. Its limiting avoiding density is zero when $s=1$ or $t=0$. When $s\ge2$ and $t>0$, a balanced complete $s$-partite $s$-uniform hypergraph avoids it and has limiting density $s!/s^s>0$. Here edges choose one vertex from each part.

**Three answers.** Every nonconstant binary column has a unique minority row. Complement columns independently to give the minority bit one. Write $u_i$ for the counts by minority row after erasures. These counts can be handled with $t$ flips per row exactly when
$$
 u_i+u_j\le2t\quad(i\ne j).
$$
Necessity follows from pairwise Hamming distances. If all counts are at most $t$, take the majority replies. Otherwise exactly one count, say $u_1$, exceeds $t$. Give minority replies on $u_1-t$ columns of that type and majority replies elsewhere. Row one uses $t$ flips and the other rows use $u_j+u_1-t\le t$. This also proves the assertion for arbitrary orientations by complementing the prescribed replies back.

In any maximal feasible multiset with erasures the residual counts must be maximal among these triples, since an enlargement of the residual counts could be appended before erasing the same occurrences. Thus up to permutation the residual counts equal
$$
 (t+z,t-z,t-z),\qquad 0\le z\le t.
$$
Indeed if none exceeds $t$ one can increase each to $t$. If one exceeds $t$, both others can simultaneously increase to its complement in $2t$.

If $z>0$, every erasure must be of the first type. Otherwise restore one erased occurrence of the second or third type and erase instead one more of the first type. Append a new column of the other small type. The enlarged residual triple now has parameter $z-1$ and is feasible, contradicting maximality. Hence in this case the erasure hypergraph contains the complete $s$-uniform hypergraph on the $s+t+z$ occurrences of type one.

When $z=0$, let $r_1+r_2+r_3=s$ be the counts of the erased types. Every choice of nonnegative $r_i$ occurs in a maximal multiset with counts $(t+r_1,t+r_2,t+r_3)$. Erase $r_i$ from each type and use majority replies. Maximality follows from the total size $s+3t$. Conversely that size forces every unerased occurrence to use just one flip and each row to use exactly $t$. Thus every erasure edge chooses exactly $r_i$ elements from part $i$ of size $t+r_i$.

These balanced residual patterns suffice as the forbidden family. For $(r_1,r_2,r_3)=(s,0,0)$ the pattern is the complete $s$-uniform hypergraph on $s+t$ points with $2t$ isolated vertices. In a sufficiently large host, a larger complete hypergraph from the $z>0$ case already supplies this pattern, using arbitrary extra vertices for the isolates.

For $s\le3$ choose $s$ of the $r_i$ equal to one and the rest zero. This gives a complete $s$-partite $s$-uniform hypergraph with each active part of size $t+1$, possibly with isolated vertices. Its avoiding density is zero. For completeness, in a family of positive density randomly assign vertices to $s$ parts. Some partition retains a positive proportion of edges across the parts since each edge crosses with probability $s!/s^s$. The resulting product has positive density and all part sizes tend to infinity. A positive-density subset of a product of $s$ growing sets contains a product of $s$ subsets of any prescribed fixed size. To prove this inductively, view the last coordinate as a fiber. A positive proportion of the base points have at least half the original density in their fibers. Averaging over fixed-size subsets of the last coordinate gives one subset contained in the fibers of a positive proportion of base points. Apply induction to those base points. This proves the zero-density assertion.

For $s\ge4$ and $t>0$ every triple $(r_1,r_2,r_3)$ has some $r_i\ge2$. Within this part all pairs occur together in some erasure edge. Moreover all $r_i+t$ vertices there occur together in pairs with every member of a fixed choice of $s-r_i$ vertices from the other parts. The latter vertices also occur pairwise together. Thus at least $s+t$ vertices have every pair contained in some common edge, impossible in an $s$-partite host. The balanced complete $s$-partite host again proves positive avoiding density.

**Four answers.** Use $s$ columns with a two-against-two split and $t$ singleton-minority columns of each of the four types. The total is $s+4t$, attaining the maximum possible size by erasing the balanced splits and choosing majority replies on the rest. Every balanced split requires two flips if kept. Since all unerased columns together must use at most $4t$ flips, the only possible erasure set is exactly the set of balanced splits. The forbidden family contains a single edge with isolated vertices, so its avoiding density is zero.

Larger alphabets can repeat an existing answer with identical validity. This cannot change the required prices. Combining the cases proves the alphabet theorem. $\square$

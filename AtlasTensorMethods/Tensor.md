# Trifferent codes of bounded tree tensor rank

For [ProofAtlas 378, edition 36, correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), a code $C\subseteq\{0,1,2\}^n$ is trifferent when each triple of distinct words has a coordinate displaying three different symbols. We determine the growth of the maximum size under a tensor width bound in terms of a classical length-three hash problem. This gives a necessary width for constructions of positive rate. The unrestricted optimum rate remains open.

## 1. Statement

Put a nonzero field element at each word of $C$ and zero elsewhere in the order-$n$ tensor. Use an unrooted tree with the $n\ge2$ coordinates as its leaves and all internal degrees three. Each edge cuts the coordinates into two sets. Write $r_e$ for the ordinary matrix rank across this cut, and call the maximum of the edge ranks the width on this tree. A tree tensor network on this tree with bond sizes at most $r$ has width at most $r$, by factoring across each bond. The same holds for limits over the real or complex field by vanishing of minors.

Let $M(n,r)$ be the largest size of a trifferent code achieving width at most $r$ on some such tree. Let $P(r)$ denote the largest size of a subset of $[r]^3$ in which every three distinct points have a coordinate taking three distinct values.

**Theorem.** The ranks for each fixed tree are independent of the nonzero weights and the field. We have $M(n,2)=4$. For $r\ge3$ and $n\ge A\log r$ with $A$ an absolute constant,

$$
 M(n,r)\asymp \frac{n}{\log r}P(r)
$$

with absolute comparison constants. [Shangguan and Ge](https://arxiv.org/abs/1601.04807) prove $P(r)=r^{2-o(1)}$ and $P(r)=o(r^2)$. Thus the width exponent two is sharp and the upper bound is strictly $o(nr^2/\log r)$ as $r$ grows in this range. In particular, if a family has size at least $2^{Rn}$ for fixed $R>0$, then on **every** tree the width divided by $2^{Rn/2}$ tends to infinity.

The methods use the arithmetic tensor and graph modules of the Universal Engine. The key step is an exact additive count from the supports of local projections. Section 5 turns this into a rejection test for proposed coloring constructions, using the Engine's computed coloring count.

## 2. An additive law

Take $C$ nonempty. At any cut view each word as an edge between its two partial strings. The bipartite graph cannot contain a path of three edges on four different vertices. Indeed the corresponding three words would use at most two partial strings on each side. Each nontrivial connected component is therefore a star, allowing a single edge. Each star contributes rank one over any field, without cancellation between components. This proves field and weight independence.

Label the tree edge $e$ in each word by its star at that cut. There are $r_e$ labels and **either** side of the word determines the label. At an internal vertex $v$ let $S_v$ be the set of incident label triples occurring in the code. At a leaf let $S_v$ consist of the occurring pairs of letter and incident label. In particular $|S_v|\le3$ at a leaf. Then

$$
 |C|=\sum_v |S_v|-\sum_e r_e . \tag{1}
$$

For a connected subtree count the distinct restrictions of words to its local tuples. Join two adjacent disjoint subtrees across one edge. For any given label there, the restrictions on at least one side are fixed, since the star fixes that side of the word and every local tuple there is determined by it. If $a,b$ distinct restrictions occur on the two sides with this label, exactly $a+b-1$ occur jointly, since $\min(a,b)=1$. Sum over labels, which are visible in both restrictions. Induction gives (1), since all leaf letters recover the word.

At an internal vertex the triples of $S_v$ form a length-three perfect hash code. To see this, take representatives for three distinct tuples. If two have the same label at an incident edge, they must agree throughout the corresponding branch. Otherwise the star fixes the complementary string, also fixing both other labels and contradicting distinctness of the tuples. A coordinate separating the three representatives must therefore lie in a branch with three distinct labels. In particular $|S_v|\le P(r)$ at width $r$.

For width at most two consider all coordinates displaying three letters. Each has two words that coincide off that coordinate, since its singleton cut has at most two stars. Assuming at least three words, all other words must have the third letter there by trifference. The special pairs of different coordinates are disjoint. Indeed if they share a word, changing it along the second coordinate leaves its first letter unchanged, although the new word is outside the first pair. Partition into these pairs and the remaining individual words. A triple from three different parts has no separating coordinate. Thus there are at most two parts and at most four words. The code $02,12,20,21$ attains four, with zero padding and a tree grouping the first two coordinates when necessary.

## 3. The logarithmic saving

The upper bound from (1) can be improved by distinguishing the sizes of the three incident branches at internal vertices. Take $L=\max(1,\lfloor(\log_3 r)/3\rfloor)$. Call a vertex large if each of its three branches contains at least $L$ leaves. There are at most $n/L$ large vertices. Indeed take the subtree of edges having at least $L$ leaves on both sides. It is connected when nonempty by nesting along paths. Its degree-three vertices are exactly the large vertices. Its terminal vertices each have at least $L$ original leaves on their outer side, and these sets are disjoint.

At any other internal vertex, one label alphabet has size $s\le r^{1/3}$, since fewer than $L$ leaves determine its label. Then $|S_v|\le sr+r$. Project to the small alphabet and one other. Retain one tuple per occupied cell. Every additional tuple uses a private third symbol, since a second tuple in its cell and a third tuple sharing its third symbol could not be separated. Thus

$$
 |C|\le 3n+(n/L)P(r)+n(r^{4/3}+r).
$$

The length-three lower bound cited in Section 1 absorbs the last and first terms into $O(nP(r)/\log r)$, adjusting constants for small $r$. This upper bound works for all $n$. For positive rate, the bound first implies $\log r=\Omega(n)$, then $|C|=o(r^2)$.

## 4. Matching construction

Take $q=r-1$ and a length-three perfect hash code on $q$ symbols of size $P(q)$. We have $P(q)\ge(q/r)^3P(r)$ by deleting a uniformly random symbol independently at each of the three positions. Choose a ternary trifferent encoding of $r$ symbols including a distinguished neutral symbol, in $\ell=O(\log r)$ coordinates. Such an injection exists by picking independent uniform words. The failure probability is bounded by $\binom r2 3^{-\ell}+\binom r3(7/9)^\ell$, less than one for sufficiently large constant in the length.

Use $b=\lfloor n/(3\ell+1)\rfloor$ blocks. A word chooses one active block and one outer tuple. In the active block place the three encoded entries from the $q$ ordinary symbols. In every other block place three neutral encodings. The extra letter in each block is 0 before the active block, 1 there, and 2 afterwards. Pad any unused coordinates with constants.

Three different active blocks are separated by the middle marker. For two words active in one block and the third elsewhere, any outer entry where the first two differ gives three distinct inner symbols. Inside a common active block use the outer perfect hash property. Every case therefore separates.

Join trees for the three inner strings in a block at one vertex, attaching its marker and the rest of the tree by subdividing an edge as necessary. More precisely, group the first two inner strings under one binary node, join this to the third under the next node, then join the marker. Use the resulting rooted block trees as leaves of a binary tree arranged along a path with the blocks in order. Suppress the final degree-two root. A cut inside an inner string, including its attachment, has at most $r$ distinct restrictions on that side. At the cut grouping two strings there are at most $q$ distinct complementary strings for words active in that block and only one restriction on the grouped side for all other words. Hence its rank is at most $q+1$. A cut grouping all three inner strings or the block has rank at most two by the same reasoning. The marker has at most three letters. Between consecutive groups of whole blocks a prefix cut has rank at most two by distinguishing the side containing the active block. Constant padding preserves this bound by attaching one leaf at a time on subdivided edges. This proves the lower bound $bP(q)$.

## 5. A rejection test from local constraints

Let $C$ be all joint solutions of ternary constraints on a tree of bags, each constraint contained in a bag and the bags of each variable forming a connected subtree. Denote their actual projections by $C_B$. If $C$ is trifferent then

$$
 |C|=\sum_B |C_B|-\sum_{BD\text{ a tree edge}}|C_{B\cap D}|. \tag{2}
$$

For each assignment on the intersection of neighboring bags, the two sides combine freely because constraints cannot cross the separator. If both had choices, three corners of the resulting rectangle would violate trifference. The same gluing count as in (1) gives (2). Thus width-$w$ decompositions with $N$ bags allow at most $N3^{w+1}$ words.

For all proper labelled three-colorings of a graph $G$, write $c(H)$ for the number of such colorings of $H$. Suppose $G$ is colorable. For a separator $S$ let $m(S)$ equal 1 if empty, 6 if it contains an edge and 3 otherwise. A single global coloring and its color permutations give at least this many projected strings. Consequently

$$
 c(G)>\sum_B c(G[B])-\sum_{BD}m(B\cap D)
$$

certifies a violating triple. For example two triangles meeting at a single vertex have $12>6+6-3$. The accompanying test uses the arithmetic tensor adapter to extract each count from its base-two valuation score, then independently enumerates triples. These counts and the asymptotic theorem address restricted representations. No assumption on tree rank is part of the Atlas question.

## 6. An exact part of the rate curve

Write $T(n)$ for the unrestricted ternary maximum and $R_3=\limsup_n n^{-1}\log_2 T(n)$. Let

$$
 F(\alpha)=\limsup_{n\to\infty}\frac{\log_2 M(n,\lfloor 2^{\alpha n}\rfloor)}{n},\qquad \alpha\ge0.
$$

Then

$$
 2\min(\alpha,R_3/3)\le F(\alpha)\le\min(2\alpha,R_3).
$$

In particular the rate is exactly $2\alpha$ throughout $0\le\alpha\le R_3/3$, and exactly $R_3$ for $\alpha\ge R_3$.

For the upper estimate use Section 3 and the unrestricted bound. At width one the singleton cuts force a Cartesian product support by repeated rank-one factorization. Two varying coordinates would contain three corners of a rectangle, so size is at most three. For the lower estimate take lengths $m$ approaching the unrestricted limsup, and choose $q=\min(T(m),\lfloor2^{3\alpha m}\rfloor)$ distinct words of a trifferent code. Encode every entry of a length-three perfect hash code of size $P(q)$ by these words. Any separating outer position contains a separating inner position. Join the three block trees at one vertex. Each cut has one side contained in a single block, with at most $q$ different restrictions. Thus the length-$3m$ code has width at most $q$. The stated lower rate follows from the growth of $P(q)$, with the zero endpoint immediate. Finally truncating an arbitrary optimum to at most $\lfloor2^{\alpha n}\rfloor$ words always gives width within budget since rank is at most support size. This proves the assertion for $\alpha\ge R_3$.

**Explicit interval.** In particular $F(\alpha)=2\alpha$ for $0\le\alpha\le\frac16\log_2(9/7)$. To avoid relying on a numerical estimate of $R_3$, take $N=\lfloor(9/7)^{m/2}\rfloor$ independent uniform ternary words of length $m$. The expected number of equal pairs plus unseparated triples is at most

$$
 \binom N2 3^{-m}+\binom N3(7/9)^m\le o(N)+N/6.
$$

Delete one word from each such obstruction, ignoring obstructions already removed. Some realization retains at least $N/2$ distinct words for large $m$. This elementary lower bound on $R_3$ gives the claimed interval.

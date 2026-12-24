# Total observation tests and a fixed linear model

A finite collection of successful observations can have two different requirements. One asks for a unique transcript on every hidden input. The other asks for an adaptive sequence of queries that determines the transcript. We first give a model in which the former requirement yields exactly ordinary Shannon capacity, while the latter can lose an arbitrarily large factor in the exponential base. We then show how a shared linear state, with no adaptivity or choice of strategy, allows halting degree. The latter system couples letters and does not give a memoryless confusability graph.

## Binary tables

One slot holds an arbitrary function $`h : \{0,1\}\to\{0,1\}`$. The two entries are freely chosen bits. A one-read instruction $`ab`$ specifies $`h(a)=b`$. A row on $`d`$ slots is a list of $`d`$ instructions. Its event is a cylinder in the set of all $`2^{2d}`$ hidden inputs, of relative size $`2^{-d}`$. Two rows have disjoint cylinders exactly when some slot asks the same question with different answers.

Fix a nonempty set $`V`$ of successful rows. In $`n`$ blocks the successful transcripts are words of $`V^n`$, with each instruction read twice identically in its own slot. The other permitted transcripts are failures. A failure reads both entries at every slot and records their answers in entry order, hence describes a singleton. A **total test** is a collection of permitted transcripts for which every hidden input agrees with exactly one transcript. The collection is fixed before the hidden input is chosen. It need not be a decision tree. The one-read variant, discussed below, allows failures only a single read as well.

**Theorem 1.** For every finite nonempty simple graph $`G`$ one can choose $`V`$ so that at every length $`n`$ the maximum number of successful transcripts in a total test equals

```math
\alpha(G^{\boxtimes n}).
```

With uniform hidden inputs, the maximum probability of success is $`2^{-dn}\alpha(G^{\boxtimes n})`$. Any finite collection of graphs can be represented with the same slot count $`d`$ and these statements hold simultaneously in arbitrary mixed products, counting the number of blocks actually used. In the reverse direction every fixed successful row set gives an ordinary finite graph with these same formulas.

**Proof.** Given $`V`$, put an edge between two different rows if their cylinders meet. The cylinders of words meet exactly when the rows are equal or adjacent in every block. Thus the successful words in any total test form an independent set in the strong power. Every independent set gives a total test, by adding the unique failure transcript for each input outside the union of the chosen cylinders. These operations are inverse. Equal volumes give the probability formula. The same proof permits different row sets in different blocks.

For the converse build a row for each vertex. For each unordered pair of distinct nonadjacent vertices choose an order $`(u,v)`$ and introduce one slot. Give $`u`$ instruction $`10`$, give $`v`$ instruction $`11`$, and give all other vertices instruction $`00`$. This slot distinguishes exactly the chosen pair. Add one private slot per vertex with instruction $`10`$ for that vertex and $`00`$ for every other vertex, making the rows distinct without changing disjointness. The resulting graph is precisely $`G`$. Pad shorter lists of slots by common instructions $`00`$ when needed. $`\square`$

Consequently the root limit for the successful transcript count in this model has exactly the possible values of ordinary Shannon capacity. The totality condition is essential to the model but requires no extension assumption in the proof.

### Adaptive queries

For this row construction suppose a deterministic decision tree must actually make the prescribed reads on every input declared successful. Reads can be ordered adaptively, even across blocks, with no other access to the input. Failure may now be declared freely, even without completing the failure reads. Count distinct successful transcript words reached on at least one input. Their number is at most $`2^n`$. If $`G`$ has a nonedge, the bound is attained even with the original failure convention.

Indeed, retain only the paths leading to success. A binary branching in a block requires that both answers to a common query be possible on successful rows. The only such query is the first read of entry one in a nonedge slot. Its answer determines which endpoint row is used in that block. This fixes all subsequent successful reads there. Each root-to-leaf path therefore branches at most once per block. For attainment choose the same nonedge slot and ask entry one there first in each block. The answers select an endpoint per block. Check the other prescribed entries. Upon any mismatch complete all missing table entries and output their canonical failure record. Here the failure record lists the two entries in the canonical order, irrespective of the order used to collect them. On success duplicate each selected read. This achieves every word over the two endpoint rows. If no nonedge exists there is no successful branching.

Thus the separation in the count base from adaptive reading is unbounded already for edgeless graphs of increasing order. Allowing extra queries whose results are erased on success would change this comparison.

## Requiring one read even on failure

The preceding completion cannot in general be carried out with only one read on failure, even at the level of exponential rates. For related background on total one-read consistency see [Dourdent et al.](https://arxiv.org/abs/2512.23599). Use four instructions

```math
A=00,\quad B=01,\quad C=10,\quad D=11
```

and three slots with successful rows

```math
AAA,\quad BCD,\quad DBC,\quad CDB.
```

This is the pattern of the three-qubit example of [Bennett et al.](https://arxiv.org/abs/quant-ph/9808030), with opposite outcomes in one basis represented by opposite answers to the same question. We give a direct counting proof.

These four cylinders are pairwise disjoint. Every one-read cylinder on three slots intersects at least one of them. Indeed each slot sees each instruction once across the four rows, so at most one row is excluded by each read. A nonempty intersection of two such cylinders fixes at most six bits.

Let $`\nu`$ be uniform on all six bits and $`\mu`$ the equal mixture of uniform distributions on the four successful cylinders. For any one-read cylinder $`U`$ we have $`\nu(U)=1/8`$ and $`\mu(U)\ge1/32`$, the latter since at most three additional bits need be fixed within at least one successful cylinder. The signed measure

```math
h=\frac{\mu-\nu/4}{3/4}
```

has total mass one and is nonnegative on every one-read cylinder. On each success cylinder it assigns mass $`(1/4-1/32)/(3/4)=7/24`$.

In a total one-read test, every transcript is a product of one-read cylinders. Hence $`h^{\otimes n}`$ assigns it nonnegative mass. Summing over the partition gives at most $`(24/7)^n`$ successful words, whereas two reads on failure give all $`4^n`$. The argument only uses additivity of signed measures and the indicated nonnegativity on permitted cells.

More generally, fix $`r`$ blocks in advance in which failures may read both entries, still requiring one specified entry per successful slot. Allow arbitrary failure transcripts combining one and two reads subject to this rule. Use $`\mu`$ on the $`r`$ blocks and $`h`$ elsewhere. Every permitted cell again has nonnegative mass. The bound becomes

```math
4^r(24/7)^{n-r}.
```

Consequently matching base four along a sequence of lengths requires $`n-r=o(n)`$ there. This assertion concerns fixed sets of blocks eligible for extra reads.

## A uniformly contracting linear system

Here is a separate realization in which the observations share a hidden vector. The observations at the end of a word are ordinary subsets of fixed-dimensional Euclidean space. Choosing a message means choosing just a word. Successful decoding means that the possible observed outputs for distinct messages are disjoint.

Let $`A`$ be a nonempty finite alphabet. Give each letter $`a`$ a pair of labels $`P_i(a),Q_i(a)`$ for every $`1\le i\le m`$, with $`m\ge1`$. Choose injective nonnegative integer encodings of each label alphabet. Let $`X(a)`$ be a nonnegative integer encoding of the whole letter, injective on $`A`$. For a word $`u`$, write $`P_i(u)`$ and $`Q_i(u)`$ for the corresponding label strings. Let $`M_n`$ be the largest size of a family in $`A^n`$ satisfying

```math
P_i(u)=P_i(v)\ \Longrightarrow\ Q_i(u)=Q_i(v)
\qquad\text{for every pair and every }i.
\tag{1}
```

**Theorem 2.** There is a fixed system of invertible, strictly contracting rational linear maps, one per letter, a fixed compact initial set and a fixed linear output map to $`\mathbb R^4`$ with the following properties.

* The maximum number of messages with disjoint output sets at length $`n`$ is exactly $`M_n`$.
* Conditional on the discrete initial choice described below, each output set is a full three-dimensional parallelepiped in a parallel slice. The initial set can be given a fixed probability law such that any two intersecting output sets overlap on a set of positive probability for both messages.
* There is a fixed system for which $`\lim_n M_n^{1/n}`$ has Turing degree $`\mathbf 0'`$, using [Goel's fixed game theorem](https://hexagonmath.org/pdf/2612.03670v1#page=2).

### The maps

Let $`D\ge1`$ bound all the digits $`P_i(a),Q_i(a),X(a)`$. Choose an integer $`b>16(m+1)(D+1)`$ and put $`\eta=1/8`$. Use vector coordinates $`w,v\in\mathbb R^m`$ and scalar coordinates $`p,h,x,y`$. Start with

```math
w=e_i,\qquad v=z e_i,\qquad
p=\xi,\qquad h=1,\qquad x=y=\zeta,
```

where $`i`$ is uniform on $`[m]`$, $`z`$ is uniform on $`[-1,1]`$, and $`\xi,\zeta`$ are uniform on $`[-\eta,\eta]`$, all independent. The initial set is the union of these $`m`$ closed boxes in their respective affine subspaces. Write $`P(a),Q(a)`$ for the vectors of label digits. For each input letter $`a`$ apply

```math
\begin{aligned}
w'&=w/b,& v'&=v/b,& h'&=h/b^2,\\
p'&=(p+P(a)\cdot w)/b^2,\\
x'&=(x+X(a)h)/b^3,\\
y'&=(y+Q(a)\cdot v)/b^2-(b-1)x/b^3+X(a)h/b^3 .
\end{aligned}
```

In the order $`w,v,h,p,x,y`$ these maps are triangular with nonzero diagonal. Their maximum absolute row sums are less than $`1/2`$ by choice of $`b`$. Thus all maps are invertible on the ambient vector space and strictly contractive in a common norm. After all letters, report

```math
\left(\sum_i i w_i,\ \sum_i v_i,\ p,\ y\right).
```

### Output sets

For a digit map $`L`$ and a word $`u=a_1\cdots a_n`$ put

```math
[L](u)=\sum_{j=1}^n L(a_j)b^{j-1-n}.
```

For a fixed $`n`$, different digit strings give values separated by at least $`b^{-n}`$. All these values lie in $`[0,D/(b-1)]`$. Write $`\pi=[P_i](u)`$, $`\sigma=[Q_i](u)`$ and $`\tau=[X](u)`$. Successive substitution, using $`y'-x'=(y-x+Q(a)\cdot v)/b^2`$, gives

```math
\left(i b^{-n},\ z b^{-n},\
 b^{-n}\pi+b^{-2n}\xi,\
 b^{-n}\sigma z+b^{-2n}\tau+b^{-3n}\zeta\right).
\tag{2}
```

In particular the intercept digit string uses one smaller length scale than the slope. The three continuous coordinates at fixed $`i`$ are an invertible affine image of the three independent noise coordinates. The volume in this slice is $`2(2\eta)^2 b^{-6n}`$.

Distinct slices do not meet. Within a slice, intersecting outputs require the same $`z`$. If the two $`\pi`$ values differ, the center separation in the third coordinate is at least $`b^{-2n}`$, greater than the sum $`2\eta b^{-2n}`$ of half widths. For equal $`\pi`$ and equal $`\sigma`$ but distinct words, the unequal $`\tau`$ values give separation at least $`b^{-3n}`$ in the last coordinate at any common $`z`$, again more than the sum of half widths.

For equal $`\pi`$ and unequal $`\sigma`$, take

```math
z=-b^{-n}\frac{\tau(u)-\tau(v)}{\sigma(u)-\sigma(v)}.
```

Here the arguments of $`\tau,\sigma`$ indicate the two words in the same slice. We have $`|z|\le D/(b-1)<1/2`$. The two outputs at this $`z`$ and at zero noises agree at a relative interior point of both parallelepipeds. Their intersection therefore has positive slice volume. It has positive probability under both induced laws. This proves that for two distinct words their output sets meet precisely when they violate (1). The same maximum results whether one requires disjoint closed supports or decoding with probability one for each message.

The construction also has a total observation interpretation. Give the disjoint union of the $`m`$ unit-scale three-dimensional slice boxes a uniform law, identifying each slice by its discrete index and taking continuous coordinate ranges $`[-1,1]^3`$. All possible outputs lie in these boxes. Any selected disjoint events can be completed by a failure event on the complement. The optimal success probability for this reference law is $`2(2\eta)^2 b^{-6n}M_n/(8m)`$. Here the reference law differs from the output laws conditional on a message.

### Fixed noncomputable rate

Take $`A`$ to consist of all accepted single-round question-answer records of the finite classical game in Goel's theorem. For player $`i`$ take the question and answer bits as $`P_i,Q_i`$. A family satisfying (1) prescribes a partial deterministic answer function on question strings for each player. It extends arbitrarily to a strategy. No two records of the family have the same joint questions. Conversely, all winning records of a deterministic strategy form such a family. Thus $`M_n`$ is exactly the maximum winning count. Concatenation gives supermultiplicativity.

The joint question strings in the game are uniform independent bits, so the optimal success probability is $`M_n/2^{mn}`$. By [Goel, Section 4](https://hexagonmath.org/pdf/2612.03670v1#page=10), the negative logarithmic repetition exponent $`E`$ in bits has halting degree. Therefore $`\lim_n M_n^{1/n}=2^{m-E}`$ has that degree by computable changes of variable in both directions. The same is true for the root limit of the reference-law success probabilities because their additional exponential factor is known and positive.

The system uses only finitely many fixed linear contractions and one terminal projection. Its unambiguous message sets require no closure or choice of a separate strategy. The dependence of the observed sets on the common hidden state and on the whole word is essential to the formula. In Theorem 1 the observations instead factor as independent slot blocks, which makes the confusability graph a strong power. Theorem 2 does not settle whether one ordinary graph has capacity of halting degree.

## Positive doubly stochastic dynamics with finite output precision

The shared linear state can be replaced by a probability vector evolving under uniformly positive doubly stochastic matrices. Only a finite-precision report of four terminal probabilities is needed. The report describes the law itself. Sampling a single terminal state would give a different problem.

Denote the state dimension of Theorem 2 by $`d_0`$, its linear maps by $`L_a`$ and the four-row observation matrix by $`U`$. Let $`N=d_0+5`$. Form the $`N`$ by $`d_0`$ matrix $`J`$ by stacking $`U`$, the identity of order $`d_0`$, and one final row chosen so each column sums to zero. Let $`\mathbf 1`$ denote the all-ones column of length $`N`$ and $`\Pi=\mathbf 1\mathbf 1^\top/N`$. If $`R`$ selects the $`d_0`$ middle rows, put $`F=R(I-\Pi)`$. Then $`FJ=I`$, $`F\mathbf 1=0`$, and $`\Pi J=0`$.

For a sufficiently small fixed positive rational $`\epsilon<1`$, set

```math
T_a=\Pi+\epsilon J L_a F.
```

All entries are rational and at least $`1/(2N)`$ since only finitely many corrections must be controlled. Every row and column sums to one. Choose a small fixed positive rational $`\delta`$ so that $`p(u)=\mathbf 1/N+\delta Ju`$ has all entries at least $`1/(2N)`$ on the compact initial set of vectors $`u`$. These are probability columns. The initial set of laws is a finite union of rational polytopes. For a word $`a_1\cdots a_n`$ we have

```math
T_{a_n}\cdots T_{a_1}p(u)
=\mathbf 1/N+\delta\epsilon^n J L_{a_n}\cdots L_{a_1}u.
```

Thus the first four terminal probabilities recover the former observations up to a known translation and scale.

Distinct disjoint output sets in (2) are separated in the maximum norm by at least $`b^{-3n}/4`$. Indeed different slices have a first-coordinate gap at least $`b^{-n}`$. Different question strings within a slice yield a third-coordinate gap at least $`(1-2\eta)b^{-2n}`$. For equal questions and common slope $`\sigma`$, take the fourth coordinate minus $`\sigma`$ times the second. Its gap is at least $`(1-2\eta)b^{-3n}`$, and the linear functional has Lipschitz constant at most two. These exhaust the disjoint cases, uniformly over the noise parameters.

Fix an integer $`C`$ so large that $`2^{-Cn}<\delta\epsilon^n b^{-3n}/4`$ for all $`n\ge1`$. It suffices to report the dyadic intervals of length $`2^{-Cn}`$ containing the first four terminal probabilities, using a consistent convention at endpoints. Disjoint sets cannot yield identical reports by the separation estimate. For intersecting sets the common relative interior from (2) contains a positive-volume subset with one report, since the report range is finite. Therefore the finite-output system preserves all message maxima exactly, including the halting example. No finite-sample interpretation of these probability reports is required.

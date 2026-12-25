# Arithmetic forced in every maximum code

There is a finite connected graph $`G`$ of diameter two such that in **every** maximum code of $`G^n`$ the following structures are uniformly first-order interpretable for all sufficiently large $`n`$.

* The coordinates, their subsets and the letters of every word.
* The cardinalities $`0,\ldots,n`$, with equality, order, addition and multiplication wherever the result is at most $`n`$.

The language has only adjacency and one unary predicate naming the code. No parameters, ordering, marked words or preferred maximum codes are given. The interpretation allows quantifiers over the ambient graph power. Its formulas are fixed as $`n`$ varies.

Two consequences concern independence numbers and counts of small patterns. Logs are binary.

1. For **every** lower semicomputable $`r\in[0,1]`$, a unary formula selects a subset of the code with normalized log size tending to $`r`$. Its size is exactly the same for all maximum codes at each sufficiently large length. The selected rows are independent, so the same statement holds for the independence number of the induced graph.
2. **One fixed binary formula** realizes all these rates by counting stars and using explicit rational changes of scale. Already its edge count has normalized logarithm tending to a real of halting degree. Every maximum code gives the same exponential rates. No second optimization over codes or choices of witnesses is made.

The graph's own ordinary Shannon capacity is an explicit quadratic number. The unbounded information is in what can be read from all unrestricted optimizers. We prove the independence of the reading from the optimizer, keeping the reading separate from the original numerical optimum.

## 1. A choice of complementary graphs

Use the 63-vertex pair from [Chen, Chen, Liang, Mao and Zuoning, Appendix B](https://arxiv.org/pdf/2612.24294#page=49). We give the details, including the incidence property needed for decoding. On the nonzero vectors of the binary six-dimensional space put

```math
B(x,y)=x\cdot y+\left(\sum_j x_j\right)\left(\sum_j y_j\right).
```

This alternating form is nonsingular, since the matrix $`I+J`$ with $`J`$ all ones squares to $`I`$. On distinct vectors declare adjacency in $`P`$ for $`B=0`$ and in $`Q`$ for $`B=1`$. Both graphs have a seven-clique and a seven-code, meaning an independent seven-set. Use the six basis vectors together with their sum for pairwise value one, and the seven nonzero sums in the span of three disjoint basis pairs $`e_1+e_2,e_3+e_4,e_5+e_6`$ for pairwise value zero.

Both graphs are transitive, and $`Q`$ is edge-transitive. Indeed any pair with pairing one can be extended to a symplectic basis by taking its orthogonal complement and iterating. Every nonzero vector belongs to such a pair.

Each graph has independence number at most $`7^k`$ on its $`k`$th strong power. For $`P`$ the binary matrix $`1+B(x,y)`$ has rank at most seven and for $`Q`$ we give a real matrix of rank at most seven. Both have diagonal one and vanish on distinct nonadjacent pairs, so their tensor powers restrict to identity on codes. For $`Q`$ use the even subsets of eight positions given by $`(x,\sum_j x_j,0)`$ and replace size-six sets by their complements. Intersection parity agrees with $`B`$. The resulting sets are distinct and no two size-four sets are complementary. For a two-set use $`2(e_i-e_j)`$ with the two indices in increasing order, and for a four-set $`S`$ use $`2\mathbf1_S-\mathbf1`$. All vectors lie in a seven-dimensional hyperplane and have squared length eight. Even intersection of distinct representatives implies orthogonality, as is seen by considering the possible sizes two and four. Their Gram matrix divided by eight works.

On $`P^a\boxtimes Q^b`$ the exact maximum is

```math
7^{\max(a,b)}9^{\min(a,b)}.
\tag{1}
```

Pair opposite factors by the diagonal code of size 63 and use seven-codes elsewhere. Conversely, restricting a minority factor to a uniform translate of its seven-clique retains one ninth of the code in expectation. That factor can then be deleted injectively on the retained code, since it never distinguishes. Repeating the argument and applying the rank bound proves (1).

**Projection lemma.** In every maximum code of this product, the projection onto the $`Q`$ positions is surjective exactly when $`b\le a`$. In this case each such word occurs $`7^{a-b}`$ times.

If $`b>a`$, (1) gives fewer than $`63^b`$ rows. If $`b\le a`$, restrict each $`Q`$ factor to an arbitrary seven-clique. The count is at most $`7^a`$ and its average over independently uniform seven-cliques equals $`7^a`$. Every such restriction therefore gives equality.

Let $`M`$ be the incidence matrix with rows all seven-cliques of $`Q`$ and columns its vertices. By transitivity and edge transitivity its Gram matrix $`M^\top M`$, divided by the common positive diagonal entry, is $`I+(6/32)A`$ for $`A`$ the adjacency matrix of $`Q`$. Indeed each vertex has degree 32, and each incident clique uses six of its neighbors. We have $`A^2=16I+16J`$ because distinct nonzero vectors give independent linear forms. Thus the least eigenvalue is at least $`-4`$, and $`M`$ has full column rank. The fiber counts of the code on $`Q`$ words solve the system with matrix $`M^{\otimes b}`$ and constant right side $`7^a`$. The constant vector $`7^{a-b}`$ solves it and uniqueness proves the assertion.

## 2. Coordinates and labels from the graph alone

Let $`F=P\sqcup Q\sqcup E_l`$, where $`E_l`$ is an edgeless set of neutral labels. Take $`l\ge6`$, large enough for a fixed finite alphabet specified later. Denote its entire vertex set by $`V=V(F)`$. Use a rigid family of triples in $`V`$. For example distinguish one vertex and take it with each edge of a tree on the others consisting of three paths of distinct positive lengths attached to one common endpoint. The singled-out vertex is the unique common member of all triples and the tree has no nonidentity automorphism.

Construct $`G`$ by adding a clique of new vertices to $`F`$. Each new vertex is specified by its omissions among original vertices, and is adjacent to every original vertex except those omitted. Use the empty set, all singletons and all the rigid triples as omission sets, once each. The vertex of empty omission is universal. Each new vertex has closed neighborhood containing the closed neighborhoods of two different nonomitted neutral labels, since the added vertices form a clique. Consequently **no** maximum code uses a new letter. Any row using one can be replaced by two rows differing there in those two neutral labels, keeping every distinction from other rows.

The original graph is a disjoint union. Distinct strings of component choices distinguish, counting each neutral label as its own component. Thus a maximum code fills **every** product in (1) to its maximum, also when any remaining sites have prescribed neutral labels. Its ordinary capacity is

```math
\Theta(G)=l+2\sqrt{63}.
```

Indeed the bound in (1) is at most $`(\sqrt{63})^{a+b}`$ and is exact on balanced strings. For the lower exponential bound take even total length $`2m`$. Among strings weighted by $`1`$ per neutral choice and $`\sqrt{63}`$ per $`P,Q`$ site, the balanced fraction is at least $`1/(2m+1)`$ by splitting into two halves. Under normalized weights the signed counts in the halves are independent, symmetric and take at most $`2m+1`$ values, so the probability of opposite counts is at least that bound.

We describe first-order definitions on $`G^n`$. Inclusion of closed neighborhoods defines a partial order. It is coordinatewise because closed neighborhoods are nonempty Cartesian products. In $`G`$ all neighborhoods are distinct. Original letters are minimal, since their original closed neighborhoods are incomparable by regularity within each component and disjointness across components, and each misses some added letter. Every added letter lies above two neutral labels. The top is the universal vertex and its immediate predecessors are precisely the singleton omissions. Call immediate predecessors of the top coatoms. A triple omission has exactly the three corresponding coatoms above it. Every original has at least four coatoms above it, since each original nonneighbor supplies one.

Consequently in $`G^n`$ a coatom has just one non-top position, bearing a singleton omission. Two **distinct** coatoms belong to the same position precisely when no element has exactly those two coatoms above it. In different positions the vector with just those two singleton omissions works. In one position the preceding description excludes it. This defines positions by a quotient. Within a position the triples are recovered as those triples of coatoms forming exactly the set above some element. Rigidity labels each coatom there by its omitted vertex via a fixed finite relational diagram. A minimal word has letter $`v`$ at a given position precisely when it is not confusable with the corresponding coatom. Here confusable means adjacent or equal. Hence the test reads every original word. To read an added letter in an arbitrary word, compare the word with the vectors supported at that one position in the neighborhood order, using top elsewhere. Those vectors are characterized by having all coatoms above them in that position, and their single-site neighborhood orders distinguish the omission types. More explicitly, each position's copy of this order is rigid. Its coatoms are already labeled, its triples are determined, and the original letters are distinguished by their sets of upper coatoms, the complements of their original closed neighborhoods.

Quantification over subsets of positions is now available by quantifying over words using only two neutral letters. Quantification over interpreted objects employs representatives, with equality tested on the interpreted objects. All tests use fixed finite formulas.

## 3. Arithmetic from any maximum code

For disjoint sets of positions $`A,B`$, prescribe $`P`$ on $`A`$, $`Q`$ on $`B`$ and one fixed neutral elsewhere. Test whether every labeling of $`B`$ by $`Q`$ occurs in the code with these component choices. This uses only word quantifiers and the code predicate. By the projection lemma it says exactly $`|A|\ge |B|`$. Cancelling intersections makes arbitrary cardinal comparisons available. Addition is given by disjoint union of representatives of the desired sizes.

Choose two distinct positions as ordered anchors. On the other positions define a tournament as follows. For different $`i,j`$ prescribe $`P`$ at both anchors, $`Q`$ at $`i,j`$ and the fixed neutral elsewhere. Fix two adjacent letters of $`Q`$. Put them in one order at $`i,j`$, then in reverse order. For each assignment there is exactly one code row by the projection lemma. Their ordered pairs of anchor letters differ since the $`Q`$ parts are confusable. Compare the two ordered pairs lexicographically using a fixed order on the finite alphabet. Reversing $`i,j`$ reverses the comparison, giving a definable tournament, with no need to know which tournament occurs.

**Ordering lemma.** There is an absolute positive integer $`h`$ such that in any tournament on $`N`$ vertices, for at least half the choices of $`h`$ subsets $`W_1,\ldots,W_h`$, at least $`3N/4`$ vertices have unique signatures

```math
\left(|N^+(i)\cap W_j|\right)_{1\le j\le h}
```

where $`N^+(i)`$ denotes the out-neighbors. Here unique means shared by no other vertex.

For two vertices let $`t`$ be the size of the symmetric difference of their out-neighborhoods. It is at least one. For a uniform random subset, equality of the two restricted counts has probability at most

```math
p_t=2^{-t}\binom{t}{\lfloor t/2\rfloor}.
```

Indeed replacing bits on the negative side of the difference by their complements reduces equality to a prescribed sum of $`t`$ independent fair bits. For fixed $`i`$ there are at most $`6t+2`$ vertices at distance at most $`t`$ in this metric. Any two such vertices have distance at most $`2t`$. In the subtournament on these vertices each triple contributes at least one difference across the three pairs, since some vertex has one incoming and one outgoing edge in that triple. If there are $`k`$ vertices, this gives $`\binom{k}{3}\le 2t\binom{k}{2}`$, yielding $`k\le6t+2`$.

The expected fraction with a collision is thus at most $`\sum_{t\ge1}(6t+2)p_t^h`$. This tends to zero by dominated convergence, since $`p_t<1`$ and $`p_t=O(t^{-1/2})`$ by the central binomial bound. Choose $`h`$ making the sum less than $`1/8`$ and apply Markov's inequality. This proves the lemma.

Under such a choice the uniquely signed vertices have a definable linear order by their signatures. For $`n\ge6`$ at least $`n/2`$ positions can therefore be ordered. To define arithmetic existentially choose anchors and subsets yielding an ordered set of at least $`\lceil n/2\rceil`$ positions. The definitions below work identically for any successful choice.

On a linearly ordered subset of size $`m`$ we can test $`uv=w`$ for positive $`u,v`$ and $`w\le m`$. Take an initial segment of length $`w`$ and mark $`u`$ beginnings of consecutive intervals, including the first position. Require that the interval at every beginning have cardinality $`v`$, using the next beginning or the end of the segment. This is first-order with the subset and comparison operations already given. Handle zero factors separately. To test arbitrary products bounded by $`n`$, split $`u,v`$ each into halves differing by at most one. If $`uv\le n`$ then every product of the four pairs of halves is at most $`\lceil n/2\rceil`$. More directly the largest is $`\lceil u/2\rceil\lceil v/2\rceil`$. If one factor is one the claim follows, and if both are at least two this is at most $`4uv/9`$. Sum the four products using the available addition relation. Conversely a successful test implies the exact product by distribution. This establishes the arithmetic assertion.

### A common eventual theory

The set of sentences true at all sufficiently large lengths in every maximum code of this graph is $`\Sigma^0_2`$-complete. The same holds with some maximum code at each sufficiently large length. For the upper bounds the finite test at a length is decidable, by considering all vertex sets of the finite graph power.

For hardness let $`W_e`$ be a standard enumeration of the computably enumerable sets. Represent $`a\in W_e`$ by a fixed existential polynomial relation in $`e,a`$ and nonnegative integer witnesses, by the Diophantine representation theorem cited below. Write the relation using only additions, multiplications and equalities with intermediate variables. In the interpreted arithmetic let $`D_e(t)`$ consist of numbers $`a`$ with a certificate in which every number including $`a`$ is at most $`t`$. These sets increase to $`W_e`$. Use the sentence saying $`D_e(n)=D_e(n-1)`$, where $`n`$ is the largest interpreted cardinality and the numeral $`e`$ is fixed in the sentence. At all sufficiently large lengths this has exactly the same truth in every optimizer. It is eventually true precisely when $`W_e`$ is finite. For completeness, any condition $`\exists i\,\forall j\,R(x,i,j)`$ with decidable $`R`$ reduces to finiteness by enumerating at each stage $`s`$ the least $`i\le s`$ passing the tests $`j\le s`$, or $`s+1`$ if none passes. The range is finite precisely when there is a permanent witness.

## 4. A unary reading independent of every optimizer choice

Take a lower semicomputable $`r\in[0,1]`$, meaning a supremum of an enumerable sequence of rationals. Let $`p\in[0,1/2]`$ satisfy $`h_2(p)=r`$, where $`h_2`$ is binary entropy. There is an enumerable set of fractions $`a/b\le p`$ with supremum $`p`$, using zero and the rational points in $`[0,1/2]`$ where binary entropy is strictly below $`r`$. Indeed entropy is computable on rationals and strictly increasing on this interval.

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001005) the chosen enumerable pairs have a fixed existential polynomial definition over nonnegative integers. Express this as finitely many additions, multiplications and equalities after moving negative terms across. The arithmetic interpretation verifies such a certificate whenever all inputs, witnesses and intermediate values are at most $`n`$. Every accepted certificate is correct over the natural numbers and every true fixed pair eventually has a certificate.

Select the rows of the code formed of two fixed neutral labels, one of them called one. Select the all-zero row, and otherwise require that their number $`w`$ of ones admit a certified pair and $`t\ge1`$ with

```math
w=ta,\qquad tb\le n.
```

For $`n<6`$ take just the all-zero row. The count is identical for every maximum code because every neutral word occurs and the arithmetic has its intended meaning. Every selected row has $`w\le pn`$. The count is at most $`(n+1)2^{n h_2(p)}`$ by the binomial estimate. For each fixed pair all sufficiently large lengths permit $`t=\lfloor n/b\rfloor`$, giving at least $`\binom{n}{ta}`$ words. The normalized log of this lower bound tends to $`h_2(a/b)`$ by Stirling's formula. Taking the supremum proves the first rate assertion.

## 5. One formula with a universal sequence of star counts

We describe the stronger fixed reading. Choose a uniform sequence $`(r_j)_{j\ge1}`$ of lower semicomputable numbers in $`[0,1]`$ containing every such number. For instance enumerate all rational enumerations with outputs clipped to the interval and take running maxima including zero. Prescribe the first term to be $`\sum_{e\in K}4^{-e-1}`$ for the halting set $`K`$ indexed from zero. The tail after a term is at most one third its weight, so the first term has exactly halting degree.

Use the enumerable list of pairs of rational proportions

```math
(x,y)=\left(\frac{s_j}4,\frac12-\frac{s_j^2}8+\delta_j a\right),\qquad
s_j=1/j,\qquad \delta_j=(s_j-s_{j+1})^2/16,
```

for rational stages $`a`$ increasing to $`r_j`$. These are in $`[0,1]^2`$. For every positive integer $`k`$ the supremum of $`x+ky`$ on the list is

```math
B_k=\frac k2+\frac1{8k}+k\delta_k r_k .
```

Indeed $`y+x/k=1/2+s_k^2/8-(s_j-s_k)^2/8+\delta_j a`$, and for $`j\ne k`$ the loss dominates the perturbation by the nearest-neighbor spacing of reciprocals.

Fix a single existential polynomial certificate for the enumerable triples $`(a_1,a_2,b)`$ with $`b>0`$ and $`(a_1/b,a_2/b)`$ on this list. As before it is tested with arithmetic bounded by $`n`$. Put $`m=\lfloor n/2\rfloor`$. Call two counts $`u,v\le m`$ allowable if for some certified triple and $`t\ge1`$,

```math
u=t a_1,\qquad v=t a_2,\qquad tb\le m .
```

Let $`B_{k,n}`$ be the maximum $`(u+kv)/m`$ over these pairs when they exist. They exist for all large $`n`$ and $`B_{k,n}\to B_k`$, since every fixed triple is eventually available with $`t=\lfloor m/b\rfloor`$ and no scaled pair exceeds the supremum.

Take the neutral alphabet large enough to contain disjoint alphabets for the next two types of words. A first word $`X`$ carries the following tracks in its neutral letters.

* Two ordered anchors marked by distinct flags, once each.
* $`h`$ binary subset tracks on the remaining sites, set to zero on the anchors. Require at least $`m`$ uniquely signed tournament sites. Use the first $`m`$ of these in their signature order.
* Two unary initial-segment tracks on that ordered set of size $`m`$, marking lengths $`u,v`$. Require the pair allowable.
* A free binary track on the first $`u`$ of those sites.

Set all unused bits to zero. A second word $`Y`$ is a neutral binary word of the second type, free on the first $`v`$ sites of that same order and zero elsewhere. Let $`T(X,Y)`$ require both words to be code rows meeting these tests. The definitions already proved give one parameter-free first-order formula. Require $`n\ge6`$. The alphabet size is independent of $`n,k`$, with $`h`$ the absolute constant of the ordering lemma. All words used here occur in every maximum code.

For each code $`C`$ of maximum size define the star count

```math
S_k(C)=\sum_{X\in C} |\{Y\in C:T(X,Y)\}|^k.
```

For each ordered anchor pair, between half and all of the $`2^{h(n-2)}`$ choices of subset tracks succeed, regardless of the tournament in that code. Each allowable pair then supplies exactly $`2^u`$ first words with $`2^v`$ second words apiece. The unary tracks distinguish the count pairs. Witness multiplicities have no effect. Thus uniformly in all maximum codes, for all sufficiently large $`n`$,

```math
\tfrac12 n(n-1)2^{h(n-2)}2^{m B_{k,n}}
\le S_k(C)\le
n(n-1)2^{h(n-2)}(m+1)^2 2^{m B_{k,n}} .
```

It follows that

```math
\lim_n \frac{\log S_k(C)}n
=h+\frac k4+\frac1{16k}+\frac{k\delta_k}2 r_k .
```

The fixed formula therefore realizes every lower semicomputable rate after the stated rational rescaling, simultaneously and uniformly over all first optimizers for each fixed moment. The rate for $`k=1`$ has halting degree.

This argument never optimizes a reading over maximum codes. The quantity counted still uses a formula on the graph power with a code predicate. Removing that operation and asking only for the exponential rate of the size of the original maximum code gives $`l+2\sqrt{63}`$ as its growth base.

# How overlap counts change the certificate problem

Below, **decision equivalence** means that unique evaluation is equivalent to $\mathrm{NP}=\mathrm{UP}=\mathrm{coUP}$, and **counting equivalence** means equivalence to $\mathrm{PP}=\mathrm{UP}$. See [the counting argument](Counting.md). All inputs are explicit. Optima have NP threshold tests by guessing the map, and the counts are sums over polynomial-length choices with polynomial-bit integer weights. Thus it suffices to prove the lower bounds. Write $(s)_k$ for a falling factorial.

## Rectangles, comparisons and binary vectors

On two equal-size binary arrays with equally many ones, maximize the number of ones in common under independent row and column permutations. This has decision equivalence. For clique of size $k$ on $n>k\ge2$ vertices, use the nonincidence matrix of vertices against edges. An all-one rectangle of dimensions $a=n-k$, $b=\binom k2$ exists precisely for a clique. Let $s$ be the number of ones. Handle insufficient dimensions or $s<ab$ directly.

Blow up both axes by a factor $t$ larger than the sum of the two original dimensions. In the other array put a full $at$ by $bt$ rectangle and $(s-ab)t^2$ further ones in a fresh row and fresh columns. Pad by empty rows and columns. The best overlap on the rectangle alone equals $t^2$ times the initial rectangle optimum. Empty rows and columns can be replaced without loss. The selected multiplicities in each original class lie between zero and $t$ with fixed sums $at,bt$. The objective is bilinear, so maximize on one side at an extreme point, then on the other. Those points have only entries zero and $t$. The spare row contributes less than $t^2$, so the threshold $abt^2$ detects a clique.

The full overlap histogram has counting equivalence, as does its evaluation in base one larger than the number of permutation pairs. Take an $n$ by $n$ binary permanent instance with $s\ge n$ ones, pad to $s$ by $s$, and compare with a perfect matching of size $s$. Overlap $n$ occurs in exactly

$$
\operatorname{per}(A)\,s!\,(s-n)!
$$

pairs of permutations. The selected edges on the original vertices give a perfect matching and the rest match isolates. Every full matching has $s!$ preimages.

Two variants also have counting equivalence.

* For height-two posets count permutations by the number of lost strict comparisons. On $2s$ elements use $s$ disjoint comparisons against the same bipartite instance padded with isolates. Exactly $n$ preserved comparisons gives $\operatorname{per}(A)(s)_n(2s-2n)!$ choices, by assigning the matching edges to source comparisons. Evaluation at binary integer arguments suffices by interpolation.
* For two sets of distinct binary vectors, count coordinate permutations by the size of the overlap. Use the same undirected edges represented by endpoint vectors. There is an extra factor $2^n$ from orientations relative to the poset formula. All positive moments through the number of vectors suffice since the total is known.

## Squared distances

For two lists of $N$ distinct integer points use squared distance matrices $A,C$ and minimize $\sum_{i<j}(A_{ij}-C_{f(i)f(j)})^2$ over all maps. Use graph incidence vectors with private extra unit coordinates to make every squared norm $L=10N^2$, padding to common dimension. Off-diagonal squared distances are $2L-2$ on edges and $2L$ otherwise. A repeated image costs at least $(2L-2)^2$ while a permutation costs at most $4\binom N2$. Its cost is four times the sum of the edge counts minus eight times overlap. A padded clique against an arbitrary graph gives decision equivalence. For the inventory use a perfect matching on $2n$ points against the bipartite input. Overlap $n$ gives $2^n n!\operatorname{per}(A_{\rm input})$ permutations. Hence the inventory has counting equivalence, also when encoded by complementary energy digits in base $N^N+1$.

## Three direct permanent tests

* For tables whose every product is the absorbing zero, isomorphisms fix zero and freely permute the other elements. Weight by the product of chosen matrix entries. Take the ordinary block $A+u\mathbf1$ for binary $A$ and all other entries one. Interpolate from positive $u$ to zero.
* For rank-three matroids specified by forbidden triples meeting pairwise in at most one point, count isomorphisms respecting a binary matrix of allowed point images. Take both triple sets empty. Pad small dimensions to at least four by forced images.
* For a map $f$ on $n$ points minimize the sum over $i<j$ of $[f(i)=f(j)]+(X_{ij}-Y_{f(i)f(j)})^2$ and give the weighted count of minimizers. At $X=Y=0$ the minimizers are exactly permutations. Use the first interpolation again. Evaluating the weighted cost polynomial on a full interpolation grid also suffices.

All three have counting equivalence.

## Cut histograms and cyclic words

Counting labeled cuts by size in simple graphs has counting equivalence. To count independent sets of $J$, take an apex and a triangle for each edge using that apex and the two endpoints. Keep multiplicities. With $e$ original edges, size $2e$ means every triangle is nonmonochromatic, precisely when the vertices sharing the apex color form an independent set. There are two apex colors. Replace each edge occurrence by a private three-edge path. Oppositely colored endpoints allow three cut edges uniquely, equally colored ones allow two in three ways. A cut of size $8e$ therefore comes from a cut of size $2e$ and has $3^e$ extensions per initial coloring. Isolated vertices are included throughout.

Use two letters $i_0,i_1$ for each vertex of a simple graph, plus a distinguished fixed unused letter. In identical lists put two constant cyclic words for each $i$, one per letter, at a length $L_i>2$ unique to $i$. This leaves exactly the independent swaps. For each edge $i<j$ put all four cyclic words of length two on $i_a,j_b$, displayed with $i_a$ first exactly for $a=b$. Under swaps $x_i$ the required matching shift on each of the four words is $x_i\oplus x_j$. We count compatible renamings and shifts with weight $t$ to the sum of shifts, measured from these representatives. Divide by $\prod_i(1+\cdots+t^{L_i-1})^2$ for the constant words, where each sum starts at power zero. The result is $\sum_x t^{4\operatorname{cut}(x)}$. Take $t>2^{|V|}$ to read the histogram. Thus the weighted cyclic comparison has counting equivalence.

## Sign switching

For symmetric sign matrices with diagonal one take the maximum or inventory of $h=\sum_{i<j}A_{ij}C_{\pi(i)\pi(j)}s_i s_j$ with permutation $\pi$ and spins $s_i=\pm1$. Take $C$ all positive. For a nonnegatively weighted graph on $n$ vertices with polynomially bounded integer weights, add a private partner to each vertex joined with weight $W$ exceeding the sum of original weights. A balanced cut separating all partners has weight $nW$ plus its original cut weight. All other cuts have weight below $nW$.

Replace each of the $2n$ vertices by a cluster of $L>Wn^2+2$ points. In $A$ use positive signs within clusters and on $W-w_{ij}$ distinct pairs between each pair of clusters, taking absent weights as zero. Use negative signs on other off-diagonal pairs. For $R$ positive unordered pairs and $M=2nL$,

$$
h=M/2+2R-(\sum s_i)^2/2-4\,(\text{positive pairs cut}).
$$

A split cluster costs at least $4(L-1)$ and unbalanced whole clusters cost at least $2L^2$. Both exceed $4Wn^2$. Balanced whole clusters cost $4(Wn^2-\text{cut weight})$. Thus the optimal value recovers Max Cut and the histogram, after dividing by $M!$, recovers all original cut sizes in the specified range. Max Cut is NP-hard even with polynomial weights. For a direct reduction, use not-all-equal triples, giving a triangle per triple and force opposite literals apart by heavier edges. A clause $a\vee b\vee c$ becomes two such triples $(a,b,z),(\neg z,c,F)$ with fresh $z$ and one common false reference $F$. If both $a,b$ are false then $z$ is true and $c$ must be true. Otherwise a choice of $z$ works. Repeated edges add weights and loops contribute zero. This proves decision equivalence for the maximum and counting equivalence for the histogram or its radix encoding by $(\binom M2+h)/2$.

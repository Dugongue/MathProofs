# Rank stability of pairs and classification of joint ergodicity

## Almost commuting matrices

[Stability of commuting pairs in normalized rank](RankRepair.md) gives a same-dimension repair theorem. For every $\varepsilon>0$ a single $\delta>0$ works over every field and in every dimension. If $\operatorname{rank}(AB-BA)<\delta n$, both matrices can be changed by rank less than $\varepsilon n$ to make them commute, preserving invertibility of either input that is invertible.

The key step is to select independent bottom vectors across all chain lengths before lifting them to a basis of a large subspace. The upper modulus is qualitative. Explicit permutation matrices over every field require changes of normalized rank at least $\sqrt{\delta_m}/8$ along a sequence of defects $\delta_m\to0$, even when arbitrary commuting matrices are allowed as replacements. The theorem concerns pairs.

## Which tuples pass the joint ergodicity classification test?

Fix a tuple of integer sequences. On each commuting system ask whether joint ergodicity $J$ is equivalent to the conjunction $B$ of product ergodicity and strong ergodicity of every pairwise difference. This is [Kuca's Problem 17](https://arxiv.org/pdf/2603.18974#page=34). We seek the tuples for which this equivalence holds on every system, including systems on which both statements fail.

1. [A tree criterion](Ergodicity.md) characterizes the tuples by well-foundedness of a tree. Membership of each individual node can be tested using finitely many values of the tuple and colorings of a torus of specified size.
2. [A single-transformation criterion](Diagonal.md) handles empirical laws asymptotically invariant under translation by $e_1+e_2$ and by each $e_i$ for $i\ge3$. Here $B$ always implies $J$. The reverse implication on all systems is equivalent to a weak-to-strong convergence property for the single sequence $a_2-a_1$.
3. [Descriptive complexity](Hardness.md) proves that for every length $\ell\ge2$ the class is complete coanalytic. It remains so for positive sequences tending to infinity under any prescribed positive integer envelope tending to infinity. For length one every sequence qualifies.

### A compact family on which no countable list of systems suffices

**Corollary 1.** Fix $\ell\ge2$ and an envelope as above. There is a compact family $K$ of tuples satisfying the envelope and divergence requirements with the following properties.

* Every tuple in $K$ satisfies $B\Rightarrow J$ on every system.
* Every failure of the equivalence in $K$ has a witness using a single stationary Gaussian shift in all slots.
* No countable list of standard probability systems detects all these failures, even allowing different commuting transformations in different slots of each listed system.
* Among the tuples in $K$ satisfying the universal equivalence, the ranks of the well-founded test trees are unbounded in the countable ordinals.

**Proof.** Take the image of the space of trees in the continuous reduction of [the complexity proof](Hardness.md). The space of trees is a closed subspace of a countable product of two-point spaces, hence compact. The resulting $K$ is compact. Its subset satisfying the universal equivalence is non-Borel relative to $K$, since its continuous preimage is exactly the set of well-founded trees.

At stage $j$ the ideal distribution of the first two coordinates is $(m,m+d)$ with $m$ uniform on an interval of length $j$ independently of $d$. Simultaneous translation by one therefore changes it in sum of absolute masses by at most $2/j$. The same bound holds for each extra coordinate separately. The rational approximation adds at most $2/j$ to each translation error. Mixtures of completed lists preserve convergence of these errors to zero, since the proportion of any fixed initial segment vanishes. An unfinished final list has relative mass at most $1/j$ for $j\ge2$. Thus every member satisfies the hypotheses of [the diagonal theorem](Diagonal.md). This proves the first assertion. The branch construction gives the second.

On any one fixed standard system, each property is Borel in the tuple. For the joint tests take indicators from a countable algebra generating the sigma field modulo null sets. Bounded approximation and telescoping suffice, as in [the tree criterion](Ergodicity.md). Use rectangles in the product and the same algebra for each difference. Each finite error depends only on a finite prefix, and convergence to zero uses only countable unions and intersections. A countable list would therefore give a Borel test on $K$, contradicting the reduction. Finally a countable bound on the ranks would give a single Borel stage of the tree deletion process on $K$, also impossible. $\square$

### Complexity for a single sequence

**Corollary 2.** The set of integer sequences $d$ for which

$$
A_N\xrightarrow{\rm weak}P_{\rm const}\quad\Longrightarrow\quad A_N\xrightarrow{\rm strong}P_{\rm const},\qquad A_N=\frac1N\sum_{n=1}^N R^{d(n)}
$$

for every ergodic invertible probability-preserving transformation $R$ is complete coanalytic. Here $P_{\rm const}$ denotes projection onto the constants. This holds even on the space of nonnegative integer sequences.

**Proof.** Compose the preceding continuous reduction with subtraction of the first coordinate from the second. This gives a nonnegative sequence, and the diagonal theorem gives exactly the required equivalence with well-foundedness. For the upper bound, failure of strong convergence is witnessed by some indicator, by density and uniform contractivity. Its orbit names give a factor on the binary shift, preserving ergodicity, weak convergence and that failure. Shift-invariant laws form a compact metrizable space. Ergodicity of a law is Borel by the mean ergodic theorem applied to cylinder indicators at ordinary integer times. Weak convergence along $d$ is Borel by testing pairs of cylinder indicators, and failure of strong convergence on the origin bit is Borel by its squared norm formula. The complement is therefore the projection of a Borel set. $\square$

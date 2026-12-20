# Evasiveness when signed counts cancel

The graph evasiveness conjecture asks whether every nonconstant monotone property of simple graphs invariant under relabelling requires all edge queries in the deterministic worst case. Reverse the output if needed to make the property increasing. This is rank 362 in [ProofAtlas v36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-6.json).

We give a sufficient test using independent translations and small tables of adjacent orbit counts. The test allows arbitrarily many repeated block sizes, interactions between blocks, and either answer on complete bipartite graphs. In one infinite family the alternating count on the translation orbits is zero, yet the test forces exponentially many inputs of each sign to require all queries. This is a written proof for a class of properties. The unrestricted conjecture remains open.

## The test

Choose a prime $p$. Partition the vertices into blocks of orders $p^{a_i}$, allowing $a_i=0$. Label each block by the additive vector space of dimension $a_i$ over $\mathbb F_p$. Translate the blocks independently. The orbits on edges are as follows.

* Between any two blocks the entire complete bipartite graph is one orbit.
* Within a block of order $b$, each nonzero difference up to sign gives one orbit. It is a perfect matching for $p=2$ and a spanning graph of degree two otherwise. The number of such orbits is $b-1$ for $p=2$ and $(b-1)/2$ otherwise.

These statements follow by translating one endpoint to zero inside a block, or translating the two endpoints independently across blocks.

Group the edge orbits into classes of sizes $m_1,\ldots,m_s\ge1$. On unions of orbits suppose rejection depends only on the numbers selected from each class. One may always leave an orbit in a class by itself. Write $B$ for the downset of rejected count vectors.

For each $j$ with $0\le j_i<m_i$ define the following family of subsets of $[s]$:

$$
L_j=\{S\subseteq[s]:j+\mathbf1_S\in B\}.
$$

For a downward closed family $L$, let $\beta(L)$ be the total dimension of its augmented homology over $\mathbb F_p$. Use chains indexed by faces, graded by cardinality, with boundary the alternating sum deleting one element. Thus the void family has $\beta=0$, the family consisting only of the empty face has $\beta=1$, and a nonempty simplex on at least one vertex has $\beta=0$. For the simplex, adjoining a fixed vertex when absent, ordered first, and giving zero otherwise is a contracting homotopy.

**Theorem.** Every deciding tree has at least the following number of distinct inputs of each sign requiring all edge queries:

$$
H=\sum_{0\le j_i<m_i}\left(\prod_i\binom{m_i-1}{j_i}\right)\beta(L_j).
$$

In particular $H>0$ proves evasiveness and optimal worst-case price equal to the sum of all nonnegative edge costs. Scanning every edge attains that price. In the terminology of the [Universal Engine](../UniversalEngineDiscovery/README.md), this rules out every cheaper adaptive strategy.

A version needing no homology calculation replaces $\beta(L_j)$ by

$$
\left|\sum_{S\in L_j}(-1)^{|S|}\right|.
$$

This is a lower bound since alternating chain and homology dimensions agree by rank-nullity. In particular **any maximal rejected count vector strictly below every class capacity** contributes its entire binomial product. Other maximal vectors and all other terms can only add to the bound. The important feature is taking absolute values separately, before adding over $j$.

## Why homology counts full queries

Let $K$ be the downward closed family of all rejected labelled graphs, viewed as sets of edges. We first prove that $\beta(K)$ bounds from below the number of negative inputs requiring every edge. Prune repeated questions and stop at determination. This can only reduce the set of full-query inputs.

At any node take the negative family on the remaining bits under the replies already received. For the next queried bit the zero branch is the subcomplex omitting that bit. The quotient chain complex is the one branch shifted in degree by one, with reversed differential, by ordering that bit first and removing it. The homology exact sequence bounds the total dimension by the sum of the child dimensions. Equivalently, classes mapping to zero in the quotient can be represented in the subcomplex by subtracting a lifted boundary. At a constant leaf with unused edges the complex is void or a simplex. With no unused edges only a negative leaf contributes one. Induction proves the bound. Every full negative input is paired at the last question with a distinct positive input, since a redundant last question was pruned. These pairs collide on every earlier answer.

## Passing to translation orbits

We include the Smith inequality argument for this setting. For background on the topological method see [Miller, *Evasiveness of Graph Properties and Topological Fixed-Point Theorems*](https://arxiv.org/abs/1306.0110).

Replace $K$ by its barycentric subdivision, whose nonempty faces are chains of nonempty faces of $K$ under inclusion. This preserves augmented homology by simplicial subdivision invariance. Geometrically one triangulates each simplex by coning the already subdivided boundary to its barycenter. The case of only the empty face is unchanged. Order every chain by inclusion, so any translation preserving it fixes every member.

Consider a single order-$p$ generator $g$ acting on those chains. Write $C$ for the augmented chains of the subdivision and $D$ for the subcomplex spanned by fixed chains. Over $\mathbb F_p$ let $T=1-g$. Then $T^p=0$. Each nonfixed orbit of basis chains is a cyclic permutation of length $p$, giving a copy of $\mathbb F_p[t]/(t^p)$ with $T$ acting by $t$ since $1,g,\ldots,g^{p-1}$ on a chosen chain give a basis and $g=1-T$. For $1\le h<p$ this gives

$$
\ker T^h=D\oplus\operatorname{im}T^{p-h}.
$$

Both summands are subcomplexes because faces of fixed chains are fixed and $T$ commutes with the boundary. The exact sequence from the kernel to $C$ to $\operatorname{im}T^h$ gives

$$
\beta(D)+\beta(\operatorname{im}T^{p-h})
\le \beta(C)+\beta(\operatorname{im}T^h),
$$

where $\beta$ on a chain complex denotes total homology dimension. Indeed the kernel of the induced map from kernel homology to $C$ homology is an image of the connecting map from image homology. Adding the inequality with $h$ and $p-h$ interchanged proves $\beta(D)\le\beta(C)$.

All translation generators commute. Repeating on successive fixed subcomplexes leaves chains of nonempty rejected graphs invariant under every translation. These are precisely chains of nonempty rejected unions of edge orbits. Thus the final complex is the subdivision of the family $A$ of rejected subsets of the orbit set. We have proved $\beta(K)\ge\beta(A)$.

## Splitting the count table into small cubes

We now compute $\beta(A)$ exactly. In class $i$ use a vector space with basis the $m_i$ orbit symbols. Oriented subsets of size $k$ represent the usual basis of its $k$th exterior power. Boundary is contraction by the functional sending every symbol to one, since contraction deletes each symbol in turn with alternating sign. On all classes use the tensor product differential with the sign from the preceding degrees. This just orders the symbols class by class.

In each class choose one symbol $e_i$ and replace every other symbol $v$ by $v-e_i$. These $m_i-1$ differences form a basis of the kernel of the functional. This change preserves every local degree, so it restricts to the rejected chains because whole count layers are either present or absent.

Fix a wedge of $j_i$ distinct differences from the new basis in each class. Each class can now include or omit its extra symbol $e_i$. The choices that occur are exactly $S\in L_j$. Boundary deletes only extra symbols. Order these first in increasing class order, followed by the fixed wedges, so deletion has precisely the ordinary signs of the augmented chains of $L_j$. This summand is shifted in degree by $\sum_i j_i$ and contributes $\beta(L_j)$. All choices of fixed wedges exhaust a basis and the differential does not mix them. Counting the choices gives exactly $H=\beta(A)$, as required.

## Two applications

**Repeated blocks.** On $n=rb$ vertices with $b=p^a\ge2$ and $r\ge1$, consider the property $\Delta(G)\ge u$, where $1\le u\le b-1$. Group internal orbits by block and leave each interblock orbit alone. Every interblock orbit forces acceptance. Write $c=1$ in characteristic two and $c=2$ otherwise. Each block has $m=(b-1)/c$ internal orbits. Rejection requires at most $d=\lfloor(u-1)/c\rfloor<m$ in each block. The maximal rejected vector gives at least

$$
\binom{m-1}{d}^{r}
$$

full inputs per sign. This integer bound applies even when the binomial coefficient vanishes modulo $p$.

**A zero alternating count with exponential growth.** Let $b=2^a\ge8$, $n=b+1$, $m=b-1$, $l=(m-5)/2$ and $d=(m+3)/2=l+4$. Accept exactly when both

$$
\Delta(G)>d,\qquad |E(G)|>b+lb/2.
$$

Use one block of size $b$ and one singleton. There are $m$ internal matchings and one outside star. Without the star, $k$ matchings give degree maximum $k$ and $kb/2$ edges, hence rejection exactly for $k\le d$ since $d>l+2$. With the star, the degree maximum is $b$ and rejection means $k\le l$.

By Pascal's identity the signed count over rejected orbit subsets is

$$
(-1)^d\binom{m-1}{d}-(-1)^l\binom{m-1}{l}=0
$$

because $d+l=m-1$ and $d-l=4$. Yet $j=(d,0)$ gives just the empty face and $j=(l,0)$ gives two isolated vertices with the empty face, of total augmented homology dimension one. The theorem therefore forces at least

$$
2\binom{m-1}{l}
$$

full inputs of each sign. This is exponential in $n$ since $l$ is two below the central index. Explicitly, with $h=(m-1)/2\ge3$, the ratio to the central binomial coefficient is $h(h-1)/((h+1)(h+2))\ge3/10$, and the central coefficient is at least $2^{2h}/(2h+1)$.

The signed products in [the earlier orbit test](../AtlasTensorReturns/Evasion.md) count cancellation globally. Here the decomposition separates contributions in different degrees before cancellation. The comparison concerns the displayed translation-orbit count only. Other group actions may supply independent tests.
# How many cycles does it take to see a problem?

A graph cover assigns a set of sheets to each vertex. An oriented edge transports sheets by a bijection, and reversal uses its inverse. A section chooses one sheet per vertex consistently along all edges. Transport along a tree determines all choices from one. Each remaining edge imposes a fixed point condition on the initial sheet.

All graphs below are finite. For a connected graph $F$ its cycle rank is $\beta(F)=|E(F)|-|V(F)|+1$. Write $\operatorname{hom}(F,C)$ for the number of graph homomorphisms, with no labels or injectivity requirement.

## Theorem 2. Exact detection by cycle rank

For every $n\ge 1$ there is a single connected simple bridgeless bipartite cubic graph $B$ with connected covers $C_K$ of equal degree, one for every downset $K\subseteq 2^{[n]}$ containing the empty set. Labels may be absent as singleton faces. There are connected subgraphs $F_S$ of $B$ nested under inclusion of $S\subseteq[n]$, each of maximum degree three and cycle rank $|S|$, with pairwise vertex-disjoint simple cycles.

* The cover has a section over $F_S$ exactly when $S\in K$.
* If $K\ne L$ and $d$ is the least size of a set in their symmetric difference, the pullbacks of $C_K,C_L$ along **every** map $F\to B$ from a connected graph of cycle rank less than $d$ are isomorphic over $F$.
* Even after forgetting the projection to $B$,

$$
\min\{\beta(F): F\text{ connected},\ \operatorname{hom}(F,C_K)\ne\operatorname{hom}(F,C_L)\}=d.
$$

A witness can always be taken from the $F_S$. In fact their unlabelled homomorphism counts recover the entire downset by a triangular system.

### 1. Simultaneous fixed points

Work over $\mathbb F_2$. Write $X=\mathbb F_2^n$ with basis $e_i$, and let $Y$ have a coordinate $(N,i)$ for each nonempty $N\subseteq[n]$ and $i\in N$. For a linear map $M:X\to Y$ put

$$
\tau_N(M)=\sum_{i\in N}(Me_i)_{N,i},\qquad H=\ker\tau.
$$

The coordinates of $\tau$ are independent since they use disjoint rows. On triples $x\in X,y\in Y,A\in H$ use the group law

$$
(x,y,A)(u,v,D)=(x+u,y+v+Au,A+D).
$$

This is a semidirect product by additive shears. Let $p$ be projection to $X$. Choose $M_K$ with $\tau_N(M_K)=\mathbf1_{N\notin K}$. Act by left translation on the cosets $G/T_K$ of the subgroup

$$
T_K=\{(x,M_K x,0):x\in X\}.
$$

The action is transitive. The stabilizer of $(x,y,A)T_K$ is the graph of $M_K+A$. Each such matrix occurs for $|Y|$ cosets, by counting representatives with fixed last coordinate.

For $W\le X$, write $I(W)=\{i:e_i\in W\}$. Regard $W$ also as the translations $(w,0,0)$. A common fixed coset requires a matrix $M$ of the prescribed traces vanishing on $W$. For $N\subseteq I(W)$ the trace is forced to zero. For every other $N$ pick $i\in N$ with $e_i\notin W$ and a linear functional vanishing on $W$ and taking value one on $e_i$. Placing it in row $(N,i)$ changes just that trace. Consequently

$$
|\operatorname{Fix}_K(W)|=b(W)\,\mathbf1_{I(W)\in K}
$$

for a strictly positive integer $b(W)$ independent of $K$. Indeed the nonempty fibers of a linear map all have the same size.

Suppose $K,L$ agree on the subsets of $I(W)$. The same row construction supplies $D$ vanishing on $W$ with $\tau(D)=\tau(M_L)-\tau(M_K)$. The automorphism $\phi(x,y,A)=(x,y+Dx,A)$ fixes $p^{-1}(W)$ pointwise. It carries $T_K$ to $hT_Lh^{-1}$ for $h=(0,0,M_K+D-M_L)$. Thus $gT_K\mapsto\phi(g)hT_L$ is an isomorphism on restriction to $p^{-1}(W)$. Conversely these restrictions detect each subset of $I(W)$ by its coordinate translations. This is an exact restriction criterion.

### 2. A cubic graph with selected cycle lengths

Take a cycle on vertices $0,\ldots,4m-1$ and add the matching joining $4j$ to $4j+3$ and $4j+1$ to $4(j+1)+2$ modulo $4m$, for $0\le j<m$. Choose $m\ge 2$ large enough for the assignments below. The path obtained by dropping the closing cycle edge is our tree of length $t=4m-1$. Call every other edge a chord. Mark $n$ chords of the first matching type and assign them the translations $(e_i,0,0)$. Assign a generating list for $G$ to the remaining chords, padding by identities.

Replace each chord by a chain of $k$ copies of $K_{3,3}$ with one edge removed in each copy. The endpoints of the removed edge are its terminals. Link successive copies in series by single edges, with single links also to the two original endpoints. The shortest passage between original endpoints now has length $4k+1$, since the two terminals in a copy are at distance three. The graph $B$ is simple, cubic and bipartite. Each original edge was on a cycle, so all links are on cycles, and every internal edge belongs to a cycle within its copy. Thus $B$ is bridgeless.

For marked chords choose $k_i=M2^i$ with $M>t+n$, and denote their lengths by $w_i=4k_i+1$. All subset sums $w(S)$ differ from one another by more than $t$. For each auxiliary chord choose its length greater than $t+w([n])$. Put a chord's assigned transport on its first link in a chosen orientation and use identity transports everywhere else. Let $F_S$ be the tree together with one fixed shortest passage for each $i\in S$. Its cycles use disjoint four-vertex intervals of the tree. This proves the assertions about the test graphs.

Use the coset actions for the sheet permutations. The lifts $C_K$ are connected since closed walks along each chord chain and back along the tree realize the assigned generators, acting transitively. The lifts remain simple, cubic, bipartite and bridgeless, since the inverse image of any cycle is a union of cycles. Section existence on $F_S$ follows from part 1 with $W$ spanned by the indicated basis vectors.

### 3. Why no smaller test can work

Fix a map from a connected $F$ to $B$. Trivialize the pullback on a spanning tree by transport from a root. Its remaining permutations come from $\beta(F)$ group elements, whose projections span a space $W$ of dimension at most $\beta(F)$. If $\beta(F)<d$, the downsets agree on every subset of $I(W)$. Part 1 gives a single bijection conjugating all the remaining permutations. Transporting that bijection along the tree identifies the pullbacks. In particular the numbers of lifts agree. Summing over base maps gives equality of homomorphism counts.

### 4. Why forgetting the labels costs no additional cycles

Order the subsets by the pair $(|S|,w(S))$, smaller first. We prove

$$
\operatorname{hom}(F_S,C_K)=\sum_{T\preceq S} a_{S,T}\mathbf1_{T\in K},
\qquad a_{S,T}\in\mathbb Z_{\ge 0},\quad a_{S,S}>0
$$

with coefficients independent of $K$.

For any map $F_S\to B$, call a chain crossed if the image edges within that chain contain a path between the original endpoints. The image has at most $t+w(S)$ edges, so no auxiliary chain is crossed. On every uncrossed chain we may trivialize transport on all image edges by renaming sheets at interior vertices. Indeed if the charged first link occurs, remove that link and consider the component of its internal terminal within the remaining image in the chain. It cannot reach the far endpoint and cannot reach the initial endpoint. A constant change of names throughout this component removes the charge. This argument also covers a map starting inside a chain.

The remaining transports are translations. The transports of the images of closed walks in $F_S$ span some $W$ of dimension at most $|S|$, supported on crossed marked indices. Put $T=I(W)$. The number of lifts is exactly $b(W)\mathbf1_{T\in K}$. Since distinct chains cost disjoint edges, $w(T)\le t+w(S)$. The gap in subset sums gives $w(T)\le w(S)$, and $|T|\le |S|$. The inclusion map itself gives $T=S$, proving strict positivity on the diagonal. Summing proves the formula.

The first set where the downsets differ now supplies a distinguishing graph, completing the proof. In particular, whenever $d>1$ the graphs have equal counts of all closed walks by testing cycles of length at least three and using their common size and degree for shorter walks. They are cospectral by the power sums of the adjacency eigenvalues.

## Realizing the entire diagram

Use the flag complexes $K^a_p$ of [Theorem 1](README.md), with disjoint vertex labels across the list and a common ground set $V$ of all such labels. Add $r$ new labels forming a set $R$. For each $a$ allow all subsets missing some element of $R$ and allow $R\cup T$ precisely for $T\in K^a$, where $K^a$ is the whole order complex in Step 1. These downsets agree on sets of size at most $r$.

Require the cycles in $R$ and make available just the extra labels with stage $t\le p$ across the list. The feasible sets of extra cycles are precisely $K^a_p$, with the same inclusions. All pullbacks through cycle rank $r$ agree. If two diagrams have at least one vertex between them, their disjoint labels make the first distinguishing rank exactly $r+1$. This last distinction depends on the labelling used to construct the covers, while the distinguishing homomorphism count itself is unlabelled.

## Background

The trace construction builds on F. Szechtman's *n-inner automorphisms of finite groups*, Proc. Amer. Math. Soc. 131 (2003), 3657–3664, described also in [Davydov, Section 3.2](https://arxiv.org/abs/1312.7466). The independent traces here prescribe all coordinate subfamilies at once. The passage to unlabelled graphs uses the positive triangular system above.

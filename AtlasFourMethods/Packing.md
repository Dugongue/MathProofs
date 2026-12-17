# Packing graphs by eliminating blocks with a spectral test

[ProofAtlas 442](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether two simple graphs on $n$ vertices pack whenever $(\Delta_R+1)(\Delta_B+1)\le n$. A packing is a bijection from red vertices to blue vertices taking every red edge to a blue nonedge.

We prove an exact reduction to a smaller instance when prescribed blocks have regular interfaces. In a family at equality, the reduction gives order $\sqrt n$ packings that disagree at every vertex. The hypothesis on the blocks is additional. No argument here gives suitable blocks for all graphs.

For context, see [the asymptotic packing theorem](https://arxiv.org/abs/2612.10346) and the [research chronology on structured cases](https://itsdavis.com/solved-conjectures/results/bec-matched-triangle-factors/research-chronology/), which also lists spectral approaches. The proof below is self-contained apart from Hall's theorem and elementary linear algebra. No priority claim is intended.

## A reduction valid for every placement of the surviving blocks

Partition both graphs into $k$ corresponding blocks of size $m$. Only bijections respecting the blocks will be used. Inside each block at least one graph must have no edges. Between distinct blocks $i,j$, if either color has no edges, let $w_{ij}=0$ and allow the other color to be arbitrary. Otherwise require the two bipartite graphs across these blocks to be regular on both sides, with degrees $a,b$ and incidence matrices $A,B$ with rows in $i$.

Write $J$ for the all-ones matrix and take Euclidean operator norms. Set

$$
\sigma_A=\|A-aJ/m\|,\quad \sigma_B=\|B-bJ/m\|,\qquad
w_{ij}=ab+\frac{m-1}{m+1}\sigma_A\sigma_B.
$$

These weights are symmetric. Nonnegative upper bounds may replace them. In each block also allow a bipartite graph of forbidden assignments of maximum degree $t$ on both sides.

**Elimination theorem.** Repeatedly remove any block $i$ satisfying

$$
\sum_{j\text{ remaining},\ j\ne i} w_{ij}+\frac{2m}{m+1}t<m.
$$

Every legal block-preserving packing of the remaining core extends to the original instance. Thus feasibility with the prescribed blocks and forbidden assignments is equivalent to core feasibility. If the core is empty, a packing can be constructed just with bipartite matchings. If the initial forbidden graphs are empty and elimination succeeds with parameter $t$, one can construct $t+1$ packings whose images at each vertex are all distinct.

**Proof.** Restore blocks in reverse order. For a block $i$, each already placed block $j$ has some permutation matrix $P_j$ taking its red indices to its blue indices, with a one in row $x$, column $f(x)$. The matrix

$$
A P_j B^{\mathsf T}
$$

counts witnesses in $j$ that forbid each assignment in $i$. Sum over the previously placed blocks with both interfaces nonempty. Pairs with at least one witness and the given forbidden pairs must all be avoided.

If the allowed assignments have no perfect matching, Hall's theorem supplies a completely forbidden rectangle $X\times Y$ of sizes $x,y$ with $x+y=m+1$, by taking a deficient set of rows and trimming its nonneighbors. The witness count in this rectangle from one interface is at most

$$
\frac{abxy}{m}+\frac{\sigma_A\sigma_B}{m}\sqrt{xy(m-x)(m-y)}.
$$

Indeed split both indicator vectors into their constant and zero-sum parts. All the operators preserve these subspaces and the permutation preserves norms. The two zero-sum norms are $\sqrt{x(m-x)/m}$ and $\sqrt{y(m-y)/m}$. Since $(m-x)(m-y)=xy-m$ and $xy\le(m+1)^2/4$, the displayed bound is at most $xyw_{ij}/m$.

The extra forbidden graph covers at most $t\min(x,y)\le 2txy/(m+1)$ pairs. The elimination inequality now gives strictly fewer than $xy$ covered pairs, a contradiction. The resulting perfect matching introduces no conflict inside the restored block. This proves extension. Restriction proves the converse. For the multiple packing assertion forbid every previously used assignment at each step. Each previous bijection contributes degree one on both sides. ∎

For fixed weights and $t$, the terminal core is independent of the elimination order. Any subset with all internal weighted degrees at least the threshold must survive, since none of its members can be removed first. The terminal core is itself such a subset. This also gives an explicit obstruction to using this particular test.

## A family with nearly full interface products

For each prime $q\ge11$ set $m=q^2$, $k=16$ and $n=16q^2$. Number blocks by four-bit words, written as integers. Write $\oplus$ for bitwise exclusive or. Both colors have the following interface between every pair $r,r\oplus1$. Identify positions in a block with $(x,y)\in\mathbb F_q^2$. From the lower numbered block to the higher use all translations

$$
(x,y)\longmapsto(x+u,y+u^2),\qquad u\in\mathbb F_q\setminus\{0\}.
$$

These are the only block pairs carrying both colors. To specify the other edges number positions by $qx+y$ using ordinary representatives.

* Red has internal edges at cyclic distances one and two in blocks $0$ through $7$. Blue has these edges in blocks $8$ through $15$.
* Red additionally joins pairs of blocks differing by masks $2,4,8$. Blue uses $3,5,9$. For each such pair join each position $z$ in the lower block to positions $z+h\pmod m$ in the higher block for $0\le h<d$. Normally $d=q$. For the first mask of each color, when its two blocks have internal edges of that color, take $d=q-4$.

In each color the degree is $(q-1)+3q=4q-1$, since the loss of four cross edges is exactly compensated. Both graphs contain triangles. They are connected because their masks span all four bits, and on each extra block pair translations by zero and one give paths connecting consecutive positions in a block. Hence the degree product with ones added is exactly $n$.

**Claim.** These graphs admit at least

$$
1+\left\lfloor\frac{q-3-\lfloor2\sqrt q\rfloor}{2}\right\rfloor
$$

pointwise distinct packings.

For the common interface first allow $u=0$ and call its matrix $C$. Two distinct rows with equal first coordinate have disjoint supports. For different first coordinates there is exactly one common neighbor, since equating the second coordinates after fixing the first gives a linear equation with nonzero slope in odd characteristic. Thus

$$
CC^{\mathsf T}=qI+J-\operatorname{diag}(J_q,\ldots,J_q).
$$

On zero-sum vectors its quadratic form is bounded by $q$ times the squared norm. Removing the identity matching raises the zero-sum operator norm by at most one. Therefore the product of centered norms is at most $(\sqrt q+1)^2<q+\lfloor2\sqrt q\rfloor+2$. Each block sees just one positive weight and its degree product is $(q-1)^2$. With $t$ the floor in the claim,

$$
(q-1)^2+q+\lfloor2\sqrt q\rfloor+2+2t\le q^2.
$$

The factors in the elimination theorem give strict inequality. This proves the claim. Here $(q-1)^2/m\to1$, whereas merely bounding forbidden degrees by $(q-1)^2$ and requiring at most half a block does not certify this family.

## Solver and checks

Call `packing.solve` with the following data. Vertex $x$ belongs to block $\lfloor x/m\rfloor$ and indices start at zero.

```json
{"kind":"packing","width":2,"blocks":3,
 "red":[[0,2],[1,3],[2,4],[3,5]],
 "blue":[[0,2],[1,3],[2,4],[3,5]]}
```

This returns a packing. The two end blocks can be removed first. For each regular matrix the code bounds $m\sigma_A^2$ by the maximum absolute row sum of $mAA^{\mathsf T}-a^2J$ and by $ma^2$. The latter follows from the row and column sums of $A$. Optional positive integer `trial` tries a sharper bound $\sigma_A^2<\text{trial}$ by testing positive definiteness of the difference after scaling by $m$, using exact leading principal minors. Integer square roots round the resulting product bound upward. Costs and threshold are scaled by $m(m+1)$.

* `copies` requests pointwise distinct packings and defaults to one. A false answer in ordinary mode means the sufficient test stalled. The surviving core and its costs are returned.
* With `exact=true` and one requested packing, the engine uses finite-domain elimination on a nonempty core. A variable is a vertex's destination index inside its block. Pairwise rules enforce injectivity within each block and nonadjacency for images of red edges. The engine verifies the finite tables before extension. The reported core count, when present, counts only core assignments. A false exact result excludes block-preserving packings only. Core search can be exponential.

Run `python test_packing.py` with the engine modules available. The tests include direct permutation enumeration in two small blocks, invalid input, a surviving core, and the construction at $q=11$ with two packings of two 43-regular graphs on 1,936 vertices. Each returned permutation is checked against every red edge.

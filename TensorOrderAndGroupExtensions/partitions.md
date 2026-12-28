# Removing all three partitions with linear total dimension

## Statement

A partition means a specified direct sum into **named** nonzero blocks. Isomorphisms act independently by an invertible map on each block. Use covariant tensor actions throughout. Assume positive mode ranks. All modules have specified bases and are finite free over a nonzero commutative ring $R$ with identity. Comparisons are within a fixed format.

**Theorem 1.** A partitioned tensor in $A\otimes B\otimes C$ reduces to one ordinary three-tensor with sum of side lengths at most a universal constant times $a+b+c$, where $a,b,c$ are the respective ranks. The constant is independent of all three block counts. Each input entry is copied once. Every other entry is zero or one. The output is concise over every residue field, including for zero input.

For some format-dependent $h$ the set of isomorphisms between two outputs is naturally

$$
\operatorname{Iso}_{\rm part}(T,T')\times (R^\times)^h.
$$

Composition is componentwise. In particular, finite-field comparison counts and automorphism orders acquire exactly the factor $(q-1)^h$. The reduction and the splitting commute with change of scalars.

[Grochow and Qiao, Theorem 5.1 and the discussion in Section 3](https://arxiv.org/pdf/2306.16317) give a linear bound with exponential dependence on the number of parts. [Ganz, Theorem 7.2](https://hexagonmath.org/pdf/2612.04214v1#page=72) gives a different tradeoff. We use two private copies of each first-mode block and a bipartite graph. Only the graph contributes decomposable matrices to the slice space over a field. The graph also rules out changes of basis mixing the blocks over rings with nilpotents.

## The graph

Suppose $r$ left and $s$ right vertices are to carry specified modules, called the original vertices for this construction. All other vertices carry a free module of rank one. We need a bipartite graph of bounded degree, with no edge between original vertices, no nonidentity automorphism preserving the two sides, and no containment between the neighborhoods of distinct vertices on the same side.

Take a cycle of length $2(r+s+8)$, with vertices numbered from zero, and add the chord from 0 to 5. Even vertices are on the left. Put the left originals at $6,8,\ldots, 2r+4$ and right originals at $2r+9,2r+11,\ldots,2r+2s+7$, using the empty list if necessary. The two vertices of degree three are fixed individually by a side-preserving automorphism. The three paths between them have distinct lengths $1,5,2(r+s+8)-5$, so every vertex is fixed. Minimum degree two and the absence of four-cycles give the required incomparability.

Write $U=\bigoplus_i U_i$ on the left and $V=\bigoplus_j V_j$ on the right. Write $U_0',V_0'$ for the sums over the respective original vertices, and set

$$
E=\bigoplus_{ij\text{ an edge}} U_i\otimes V_j .
$$

This space has rank at most three times the sum of the vertex ranks, since every edge touches a rank-one vertex and every degree is at most three.

## Encoding

Write $A=\bigoplus_i A_i$. For each $i$ take **two** disjoint private pairs $(P_{it},Q_{it})$, $t=1,2$, with specified coordinate identifications

$$
\phi_{it}:A_i^* \longrightarrow P_{it}\otimes Q_{it}.
$$

For Theorem 1 use $P_{it}=A_i^*$ in a fresh copy, $Q_{it}=R$. We record the proof for arbitrary factorizations by coordinate reshaping, since the [order reduction](order.md) needs them. The original vertices on the left carry the blocks of $B$ and the $P_{it}$. On the right they carry the blocks of $C$ and the $Q_{it}$.

Flatten $T$ as $T:A^*\to B\otimes C$. Define

$$
D_T(x)=T(x)+\sum_{i,t}\phi_{it}(x_i),
\qquad
L_T(x,e)=D_T(x)+e\quad(x\in A^*,\ e\in E).
$$

The output is the tensor with first flattening $L_T$, in $(A\oplus E^*)\otimes U\otimes V$. The map $L_T$ is split injective by projection to one private copy per block and to the edge rectangles. Its image is $S_T=D_T(A^*)\oplus E$. All vertices are incident to edges, giving conciseness in the other two modes. The construction uses only coordinate copies, zeros and ones. For the default pairs the vertex ranks sum to $O(a+b+c)$, including the extra vertices. The edge bound gives the same estimate for the first mode.

An ordinary comparison amounts precisely to a pair $(P,Q)\in\mathrm{GL}(U)\times\mathrm{GL}(V)$ carrying $S_T$ onto $S_{T'}$. Indeed the first-mode map is uniquely determined by the inverse transpose of $L_{T'}^{-1}(P\otimes Q)L_T$, where the inverse is on the image.

## Recovering every vertex

First work over a field. Projection onto $U_0'\otimes V_0'$ kills $E$. Every nonzero $D_T(x)$ has matrix rank at least two, by restriction to the two private pairs of a block with $x_i\ne0$. The restricted matrix is block diagonal with two nonzero diagonal blocks. Projection of a decomposable matrix has rank at most one. Thus the decomposable matrices of $S_T$ are exactly those of $E$, and they span $E$.

For a nonzero vector $u\in U$ form the subspace

$$
F(u)=\{v:u\otimes v\in E\}
=\bigoplus_{j\in\bigcap_{i:u_i\ne0}N(i)}V_j .
$$

The maximal such spaces under inclusion are exactly the distinct neighborhood sums. For each one the set of vectors giving it, with zero adjoined, is precisely the corresponding $U_i$, by incomparability. The analogous statement holds on the right. A comparison must therefore permute the vertex spaces and preserve incidence, since $U_i\otimes V_j\subseteq E$ detects an edge. Graph rigidity forces each block to be preserved. This argument also works over the field of two elements.

For general $R$, localize at any maximal ideal and reduce modulo it. By the field proof, the diagonal blocks of $P,Q$ are invertible over the local ring. We now eliminate all off-diagonal blocks exactly. Fix $i'\ne i$ on the left and take $j\in N(i)\setminus N(i')$. For all $u\in U_i,v\in V_j$ the matrix $Pu\otimes Qv$ lies in $S_{T'}$.

* If $i'$ or $j$ is auxiliary, the $(i',j)$ rectangle of this space is zero. Choose $v$ so the $j$-component of $Qv$ is a basis vector. This forces the $i'$-component of $Pu$ to vanish.
* If both are original, make the same choice of $v$. Projection onto the original rectangle gives $y\otimes z=D_{T'}(x)$ with $z$ having a unit coordinate in block $j$. Each private left block whose partner is different from $j$ has zero component in $y$, by looking at the column of that unit. At least one private pair for each $A_i$ has this property. Consequently all $x_i=0$ and $y=0$.

The symmetric row argument applies to $Q$. Vanishing in every maximal localization implies vanishing over $R$. This step avoids any inference that a matrix vanishing over the residue fields must vanish over the ring.

## Extracting and counting comparisons

Now $P,Q$ preserve $E$ and the original rectangle. Hence they carry $D_T(A^*)$ onto $D_{T'}(A^*)$. The induced map $H$ on $A^*$ preserves every $A_i^*$ by projection onto private pairs. In fact

$$
H_i=\phi_{it}^{-1}(P_{it}\otimes Q_{it})\phi_{it}\quad(t=1,2),
\qquad
(P_B\otimes Q_C)T=T'H .
$$

Thus $(H^{-{\rm t}},P_B,Q_C)$ is the desired comparison. Conversely, given such a comparison, assign $P_{it}=H_i$, $Q_{it}=1$ for the default pairs, with the coordinate identifications understood. Act identically on all auxiliary vertices. This is a multiplicative lift. For each private pair there is exactly one extra free unit, acting by inverse scalings on the two factors. Each auxiliary vertex allows one independent unit. These scalings commute with the lift, and the first-mode action is forced. This proves the theorem with $h=2\cdot\#\{A_i\}+\#\{\text{auxiliary vertices}\}$.

For a reshaped private pair the same conclusion holds whenever a multiplicative choice of the two factors of $H_i$ is already supplied by the original comparison. Indeed $X\otimes Y=I$ with both factors invertible implies $X\otimes I=I\otimes Y^{-1}$. Comparing entries gives $X=uI$, $Y=u^{-1}I$ for a unique unit. No extraction of roots is needed.

All maps on comparisons use block restriction, tensor products and inverse transposes. In particular, the induced actions on edge coordinates depend only on the comparison matrices. Over fields these give algebraic group homomorphisms on the source group and a left inverse on the relevant block-preserving comparisons, as in [Grochow and Qiao, Section 6.2](https://arxiv.org/pdf/1907.00309#page=23). The projection concerns individual input arrays with their given format. No preliminary computation of a concise subarray is required.

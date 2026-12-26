# Uniform finite tests for optimal graph representations, with no computable test size

In this note a representation of a graph $H$ assigns to each vertex an orthogonal projection of rank $m$ in $\mathbb F^{3m}$, with $\mathbb F=\mathbb R$ or $\mathbb C$. Adjacent projections have product zero. A pin at $a,b$ requires $P_aP_bP_a=tP_a$. Work throughout with
$$
 \|T\|_2=(m^{-1}\operatorname{Tr}T^*T)^{1/2}
$$
even for rectangular matrices. Using the ambient dimension in place of $m$ changes constants only.

**Theorem.** There is a computable bounded-degree graph $H$ with two induced self-embeddings, a pin location and a computable exhaustion by finite induced subgraphs containing the pin vertices, with the following properties.

1. For any countable diagram of compact metrizable spaces $X_i$ and continuous maps, one can choose pins $t_i$ so that the full pinned representation spaces modulo simultaneous orthogonal or unitary conjugacy are homeomorphic to $\operatorname{Sym}^m X_i$ for every $m\ge1$. Restriction along words in the two embeddings realizes the maps on unordered multisets, and direct sum realizes multiset union.
2. For any such pin, any finite vertex set $D$ and $\epsilon>0$, there are a finite stage containing $D$ and $\delta>0$ working for **every multiplicity at once**. Assign rank-$m$ projections at that stage with
$$
 \|P_vP_w\|_2\le\delta \quad(vw\text{ an edge}),\qquad
 \|P_aP_bP_a-t_iP_a\|_2\le\delta .
$$
Then some genuine representation on the **whole** graph with the same pin and multiplicity differs by less than $\epsilon$ on every vertex of $D$ in this norm. This conclusion is before quotienting.
3. A fixed rational pin with nonempty space also has property 2 but admits no computable bound on the required stage as a function of $D$, even with $\epsilon=1/4$, $m=1$, and exact tests on the finite stage.

We develop the compact diagram construction of *Optimal graph representations at ratio three realize groups, compact diagrams and probability measures*, including the details needed here. The finite-dimensional rounding argument uses the idea of binning spectra for [almost commuting matrices](https://arxiv.org/abs/1002.3082). The approximation claim concerns the compact diagram construction alone. No stability of arbitrary group relations is assumed.

## 1. Reading approximate frames

It suffices to prove the following sequential statement. Suppose assignments are given on increasing finite stages exhausting the graph, with errors tending to zero on each fixed edge and on the pin. Multiplicities $m$ may vary. Then on every fixed finite set their distance to restrictions of global exact assignments at those same multiplicities tends to zero. Indeed a failure of property 2 would give a contrary sequence with errors at most $1/n$ at stage $n$, starting sufficiently late.

Write $\simeq$ for difference tending to zero in $\|\cdot\|_2$. We can multiply either side by uniformly operator-bounded matrices and retain this relation. Subspaces are compared by their projections. For projections $P,Q$ of equal rank,
$$
 \|P-Q\|_2^2=2\|(1-Q)P\|_2^2.
$$
If a matrix of $m$ columns has Gram matrix $\simeq I_m$ and at least $m$ rows, it is close to an isometry by replacing its singular values by one, since $|x-1|\le|x^2-1|$ for $x\ge0$. The same holds with $m$ replaced by any fixed multiple.

Take a triangle of axes $E_1,E_2,E_3$. The concatenated isometries onto them are close to a unitary by this observation, so we may replace the axes by actual orthogonal axes. For each pair $i,j$ put an orthogonal pair $D_{ij}^\pm$ in those axes, using edges to each other and to the remaining axis. Project their isometries onto the indicated coordinate pair, then correct the concatenation there to a unitary as before. For each sign triple $s$ of product one put $B_s$ adjacent to all $D_{ij}^{-s_is_j}$. This frame uses the directions of [Yu and Oh](https://arxiv.org/abs/1109.4396).

Choose isometries $b_s$ onto the $B_s$. The horizontal concatenation of these four matrices has kernel of dimension at least $m$. Choose an isometry of $m$ columns into that kernel, in block rows $c_s$, so
$$
 \sum_s b_sc_s=0,\qquad \sum_s c_s^*c_s=I_m.
$$
Let $W_i=\sum_s s_i b_s c_s$. For $i,j,k$ distinct write $R_{ij}$ for the reflection with eigenspaces $D_{ij}^\pm$ in the pair and $\pi_{ij}$ for projection to that pair. The edges give
$$
 R_{ij}\pi_{ij}b_s\simeq s_k\pi_{ij}b_s.
$$
Summing after multiplication by $s_k c_s$ shows $\pi_{ij}W_k\simeq0$. Hence $W_k$ lies approximately on axis $k$. Multiplying instead by $s_i c_s$ and summing gives $R_{ij}\pi_{ij}W_i\simeq W_j$. All these matrices are uniformly bounded in operator norm, so the three Gram matrices of $W_i$ agree up to vanishing error. By orthogonality of the four sign characters,
$$
 \sum_i W_i^* W_i=4I_m,\qquad
 b_s c_s=\frac14\sum_i s_i W_i .
$$
Choose isometries onto the axes close to $\sqrt3 W_i/2$, by first projecting to the axes. In these coordinates the reflections are close to swaps. The second identity shows that the columns $(s_1u,s_2u,s_3u)/\sqrt3$ for basis vectors $u$ are close in aggregate norm to columns in $B_s$, by multiplying the identity by two. Thus all frame projections are close to the standard axes, diagonals $(u,\pm u)$ and sign triples. With zero errors the argument is exact. Frame changes preserving this labeling act by a single common unitary on the three axes.

## 2. Reading scalar variables from projections

We record a useful rule for introducing new vertices. A vertex perpendicular to two disjoint $m$-planes is forced to be the perpendicular of their sum. If the concatenated isometries onto the ideal inputs have least singular value bounded below by a fixed positive constant, this rule is stable under $\simeq$. Indeed projection onto their sum is $A(A^*A)^{-1}A^*$ for the concatenation $A$. Its product with the actual output projection is $\simeq0$ by the edges and input closeness. Use the equal-rank identity in Section 1.

Represent a variable by a plane in the first two axes, imposing an edge to the third. Projecting its columns there and correcting singular values realizes this condition up to $\simeq$. The following operations are shorthand for applications of the rule.

* Transfer $(u,v,0)$ to $(u,0,\pm v)$ by adding the diagonal $(0,h,\mp h)$ and intersecting with the first and third axes together. To intersect, take a vertex perpendicular to the normal just constructed and the omitted axis. Permutations and signs follow by moving through the spare coordinate. The two applications have uniform lower singular bounds. The first follows since a unit on the diagonal has component $1/\sqrt2$ outside the initial coordinate pair. For the second the omitted axis projects onto the diagonal with norm $1/\sqrt2$ on each unit vector, hence projects onto the normal with norm at most $1/\sqrt2$.
* Equality in a coordinate pair uses a shared perpendicular within that pair. Each plane determines its perpendicular stably by adjoining the unused axis.
* Denote the graph of a matrix $X$ by $[X]=(u,Xu,0)$. Add $(u,Xu,0)$ and $(0,v,Yv)$ as subspaces and intersect with the first and third axes together. The result represents $-YX$. For addition, sum $(u,Xu,0)$ and $(0,Yv,v)$ and intersect with the perpendicular of $(h,0,-h)$. This gives $(u,(X+Y)u,u)$. Adding the third axis and intersecting with the first pair gives $[X+Y]$. Zero and identity are in the frame. Comparing two bounded graph planes also compares the matrices up to $\simeq$, by applying $(-Y,I,0)$ to the graph columns of $X$.

Here all arithmetic steps are stable when the inputs are bounded in operator norm. In forming each sum, the summand parameters can be recovered by bounded maps. In the product read $u$ from the first coordinate and subtract $Xu$ from the second to get $v$. For addition read the two outer coordinates. When adding the last axis read $u$ and subtract it from the last coordinate. For the intersection steps the constraint map on the sum has a bounded right inverse. In the product the constraint is $Xu+v$, for addition it is $u-v$, and for the last step it is the last coordinate. In each case the free parameter alone can supply any required value. Consequently the constraint normal projects onto the sum with least singular value bounded below, by taking adjoints, so its concatenation with the perpendicular of the sum is uniformly conditioned. This verifies the rule at every step.

### Bounded self-adjoint inputs

Require a variable plane $P$ in a pair to be perpendicular to its transformed copy by $J(u,v)=(-v,u)$. Even approximately, this allows replacement by an exact such plane up to $\simeq$. Indeed the two projections $P,JPJ^*$ of rank $m$ in dimension $2m$ have product $\simeq0$ and hence sum $\simeq I$. For $T=2P-I$ set
$$
 T'=(T-JTJ^*)/2\simeq T.
$$
This self-adjoint matrix anticommutes with $J$. Replace it off the kernel by its sign, still anticommuting and close since $(T')^2\simeq I$. On its kernel take an anticommuting self-adjoint involution. Over the reals split into orthonormal pairs $u,Ju$ and apply opposite signs. Over the complex numbers the two eigenspaces of $J$ have equal dimensions on the whole pair and on the complement of the kernel, since $T'$ exchanges them invertibly there. Swap the two kernel eigenspaces. The positive projection of this corrected involution is the required plane.

An exact plane of this kind is an orthogonal sum of scalar directions $(a,b)$ with real $a^2+b^2=1$ in a common basis. Indeed its vertical part $(0,V)$ leaves a self-adjoint graph on $V^\perp$ by the perpendicularity equation and dimension.
Copy the plane onto the last two axes. On each scalar component $(a,b,0)$ and $(0,a,b)$ have common perpendicular $(b^2,-ab,a^2)$. Add $(h,0,-h)$ to this perpendicular and intersect with the first pair. The result is $(1,-ab,0)$. Doubling and negation therefore give the graph of a self-adjoint contraction $F(P)$ with eigenvalues $2ab$. All needed singular bounds here follow by compactness of the unit circle since the indicated pairs are independent even at $a=0$ or $b=0$.

Impose an infinite chain of planes as above with $P_j=[F(P_{j+1})]$ for $j\ge0$. At zero error the initial plane is the graph of any self-adjoint contraction with a unique continuation, since
$$
 f(x)=2x/(1+x^2)
$$
is a strictly increasing bijection of $[-1,1]$ and $F([X])=f(X)$. In a sequence with vanishing errors, replace each plane by the graph of the contraction $X_j$ read from the next corrected plane. The rule gives $P_j\simeq[X_j]$ and $X_j\simeq f(X_{j+1})$ for each fixed $j$. For the latter apply the same stable construction of $F$ to inputs close to $[X_{j+1}]$. Thus $X_{j+1}\simeq f^{-1}(X_j)$ by uniform polynomial approximation on the interval. At every fixed depth the continuation is close to the exact one.

For $0\le X\le I$ impose such chains for $X$ and $2X-I$. In approximate data the two contractions satisfy the required linear equation up to $\simeq$, so using the second contraction plus identity divided by two gives an actual positive contraction close to the first. All its auxiliary planes are close to the corresponding exact constructions. We may now impose integer polynomial equalities on positive contractions by the arithmetic above, including commutation $XY=YX$. For approximate graph data each fixed polynomial residual tends to zero in $\|\cdot\|_2$. Every intermediate matrix in a fixed expression has bounded operator norm.

## 3. A rounding lemma for commuting lists

Consider countably many positive contraction variables required to commute, with countably many polynomial equations, each involving finitely many variables. The scalar solution set $K$ is compact in a countable cube. If in a sequence of matrix tuples all commutators and residuals tend separately to zero in $\|\cdot\|_2$, then $K$ is nonempty and on each fixed finite set of variables one can approximate these matrices up to $\simeq$ by diagonal lists in a common orthonormal basis whose every diagonal position gives a point of $K$.

First a fixed finite tuple with vanishing commutators can be approximated by commuting positive contractions. Diagonalize one matrix and bin its eigenvalues in intervals of width $s$ with uniformly random offset modulo $s$. Replace this matrix by a scalar in each bin within $s$ of the original values. For each remaining $B$ discard entries between bins. The expected squared error is at most
$$
 \frac1{ms}\sum_{i,j}|\lambda_i-\lambda_j||B_{ij}|^2
 \le s^{-1}\|[A,B]\|_2\|B\|_2
$$
where $A$ is the matrix just diagonalized. Let $s$ decrease sufficiently slowly and take an offset giving vanishing sum of squared errors. Compression to diagonal blocks preserves positive contraction bounds and all remaining commutators still tend to zero. Repeat inside the blocks, using the same estimate summed over all blocks and refining the partition. This gives the assertion over either field.

For the full list, fix a tolerance and the desired finite coordinates. By compactness, sufficiently small scalar residuals on some finite set of equations imply proximity within that tolerance to $K$ on the desired coordinates. Otherwise a convergent subsequence produces a contrary solution. Apply the finite tuple argument including these equations' variables. In the resulting basis all but a vanishing fraction of positions satisfy those finite scalar tolerances by the squared norm bound. In particular $K$ cannot be empty. Replace good positions by nearby solutions and bad positions by arbitrary solutions. Letting the tolerance go to zero sufficiently slowly proves the lemma. In particular every polynomial uniformly small on $K$ has asymptotic $\|\cdot\|_2$ bounded by the same supremum.

## 4. Local commutation on a tree

At every binary tree node put a label $(\alpha,x)$ consisting of a sequence of bits and a sequence in $[0,1]$, and a separate binary code $c$. The code must agree with both child codes. Enumerate rational open boxes in the space of triples of labels. If $c_j=1$, exclude box $j$ for the ordered triple of node and child labels. Even positions alone enumerate a basis, and odd positions will be specified later. A code thus selects any closed triple relation.

These are countably many polynomial constraints with unique scalar auxiliaries. Use binary idempotents and strict coordinate tests such as $x>r$ with rational endpoints in $[0,1]$. For each such test write $x-r=u-v$, $uv=0$ with $u,v$ in $[0,1]$, so $u$ is the positive part. Use $r-x$ for the opposite test. Exclude a box by setting the product of its positive parts and its activating bit equal to zero. Clear denominators. For interleaved bits $b_{2j}=c_j$, $b_{2j+1}=\alpha_j$ starting at zero add
$$
 4p_j=b_j+p_{j+1},\qquad 0\le p_j\le1.
$$
The unique scalar solution has $p_0=\sum_{j\ge0} b_j4^{-j-1}$, determining all bits. Pin the first axis and the graph of the root $p_0$ at $t=(1+p^2)^{-1}$ for the desired scalar $p$. On the first axis the compression is $(I+p_0^2)^{-1}$, so the pin amounts to $p_0=pI$ even up to $\simeq$, using continuous functional calculus on the bounded interval.

At each node impose commutation on all local positive contractions including its immediate child labels and codes. Use the graph operations of Sections 1 and 2. To bound degrees, give each instruction its own frame, synchronizing successive frames along a chain by joining each axis to the other two axes of the next frame and each diagonal to its opposite there. Match initial frames across each tree edge as well. This forces the same frame, also up to $\simeq$ at every fixed node and instruction by finite propagation.
Carry each signal through a chain of copies in an axis pair linked by equality, allocating one position per potential instruction. Each child supplies a designated copy for the parent, with the equality comparison vertex at the parent. No new edge lies inside the child subtree. This gives induced embeddings by prefixing either letter. These fixed finite instructions, chains and address lists can use computable indexing, with idle positions for unused copies. In particular tests for adjacency and an exhaustion by finite induced subgraphs are computable. An equality chain and the matching of any finite list of frames are stable by the rule of Section 2.

For a prescribed diagram embed each space in the countable cube using scaled distances to a countable dense set. Encode arrow $l$ by the binary expansion of $l+1$ of length $d$ preceded by $d$ ones and a zero. These are prefix free. Tag each object and proper prefix by a bit sequence $\alpha$ with a single one at a distinct position. Entering another proper prefix by a letter keeps the point, changing only the prefix. Completing an assigned word from its source applies that arrow and enters the target with empty prefix. Any other move resets to the empty prefix of the same object without changing its point.

Use the closure of these triples of labels as the closed relation. At each specified parent tag there are no new triples in the closure because the single one isolates that tag and its triples form a compact set. Thus child tags depend only on the parent tag, and child points are continuous functions of the parent point. Pin to the code and the appropriate empty-prefix tag. Scalar assignments correspond exactly to root points, including all auxiliaries. For a commuting local matrix tuple, simultaneous diagonalization applies this statement to each component. On a common parent eigenspace both child labels act by scalars prescribed by the updates, by diagonalizing further with the children. Iteration shows that all data split into the same root components. Only their order and the common orthonormal basis are immaterial. This gives the full symmetric powers, homeomorphically by continuity of the constructions and compactness. Restrictions apply the arrows and sums concatenate the lists.

### Propagating approximate commutation

Consider now approximate assignments along an exhaustion, with all errors vanishing. Missing terms early in the sequence may be filled arbitrarily with the right ranks. Work in the coordinates of Section 1.
By Section 2 these yield positive contractions with every required polynomial and local commutator vanishing asymptotically. We claim that all the encoded positive contraction variables asymptotically commute, including distant nodes.

Apply Section 3 to the root list. It enforces the prescribed tags and codes at both children up to $\simeq$ in every fixed bit, since those bits are constant on the scalar solution set. Thus we may include these bit values as equations in the child lists. Induction gives the prescribed bits at every fixed depth. Empty local solution sets on this recursion would preclude the assumed sequence.

At each node any fixed child label coordinate is uniformly approximable on the local scalar solution set by real polynomials in finitely many parent point coordinates. Indeed it is a continuous function of the parent point on its compact space, so this follows by Stone–Weierstrass. By Section 3 the same approximation holds in limit superior in $\|\cdot\|_2$. This also applies to local encoding auxiliaries since they are continuous functions of the label and child data. Consequently each such variable asymptotically commutes with any bounded matrix sequence asymptotically commuting with all parent point coordinates. To see this, fix the polynomial first, take the limit superior of the commutator norm, then let the approximation error decrease to zero. Induction on the sum of the depths now gives pairwise asymptotic commutation of all point coordinates, starting with the root. The other variables follow by the same argument.

Apply Section 3 again to the entire list of encoded variables. It supplies global exact scalar solutions on a common diagonal, approximating any prescribed finite set of inputs. These lift to global graph assignments by direct sums. At any fixed finite list of vertices the lifted projections approximate the original ones. Indeed each operation has the stability proved in Section 2, and even a vertex far down a contraction chain is recovered continuously up to $\simeq$ from its initial bounded input by finitely many inverse steps. The same holds for copies at any fixed positions on their chains. Undo the initial coordinate change. This proves property 2, including finite obstruction when the pinned space is empty.

## 5. A rational pin without a computable inspection bound

Use an effective list of programs indexed by $e\ge0$ tested on blank input. Put
$$
 X=\{x\in\{0,1\}^{\mathbb N}\mid x_e=0\text{ whenever program }e\text{ halts}\}.
$$
At the odd positions of the box list enumerate the complement of the closed relation of three identical labels with zero tag and point in $X$. This is a computable enumeration. Unequal coordinates are witnessed by separated rational intervals, nonbinary values by membership in $(0,1)$, nonzero tag bits by a strict test, and forbidden positive bits by a finite halting computation and $x_e>1/2$. Enumerate these boxes by dovetailing, repeating a fixed forbidden box if necessary.

Activate all odd boxes and no even boxes, with root tag all zero. The interleaved digits are periodic so the pin is rational. The deterministic update is the identity and the preceding proofs apply. The all-zero point supplies a genuine assignment.

At multiplicity one, observe the pair consisting of the first axis and the graph vertex of root $x_e$. Their projections are equal at $x_e=0$ and have distance one at $x_e=1$. Suppose a computable stage bound worked for these pairs in property 3. At the given bound test whether an exact finite assignment exists with distance one on this pair. Larger stages inherit the approximation guarantee by restriction. The test is decidable by real closed field quantifier elimination on the projection entries, splitting complex entries into real and imaginary parts if necessary. If program $e$ never halts there is such a global point. If it halts the two global projections always coincide, so by the triangle inequality an assignment with distance one cannot lie within $1/4$ on both. This would decide halting, proving property 3.

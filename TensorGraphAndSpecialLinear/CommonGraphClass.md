# Graph isomorphism, ordinary tensors and determinant-one tensors on a common class

*Research note with informal proofs*

Fix **any finite field**, including characteristic two. We define a polynomial-time recognizable class of concise three-tensors in arbitrary independent bases. On this class ordinary tensor isomorphism, special-linear tensor isomorphism and graph isomorphism are polynomial-time many-one equivalent. The graph-to-tensor map on graphs of order $m\ge3$ has side length $8m+4$ and works simultaneously for both tensor actions. Every output has scalar centroid, even after field extension.

The reverse map accepts arbitrary hidden bases, an arbitrary quotient tensor and even three prescribed nonzero determinants. It produces **one pair of graphs**, with no isomorphism oracle. The class is closed under arbitrary changes of basis. Invalid presentations may be rejected to define total languages.

[Chen, Grochow, Qiao, Tang and Zhang, §1.5](https://arxiv.org/pdf/2306.03135#page=10) ask about special-linear tensor isomorphism and conjecture graph hardness. General tensor reductions are developed by [Grochow and Qiao](https://arxiv.org/abs/1907.00309). We use derivation algebras as in the approach of [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/2005.04046). The result here concerns a common class. It does not establish unrestricted special-linear to ordinary containment.

## 1. The class

Let $G$ be a connected simple graph on $a\ge3$ vertices with $e$ edges. On $Q=k^a$ take the following list of functionals $f$ and multiplicities $b_f$.

* Each vertex coordinate has multiplicity three.
* Each sum of the coordinates of an edge has multiplicity four.

Write $L=\bigoplus_f k^{b_f}$ and $B(x)=\bigoplus_f f(x) I_{b_f}$. Each of three distinguished modes is $X=Q\oplus L$ of dimension $n=4a+4e$. For an arbitrary trilinear form $C$ on the three quotients put
$$
 T_{G,C}((x_i,y_i)_{i=1}^3)=C(x_1,x_2,x_3)+\sum_{i=1}^3 y_j^{\mathsf T}B(x_i)y_l ,
$$
where $j,l$ are the two remaining indices. Allow all changes of basis in the three modes. Comparison means $T=T'(F_1,F_2,F_3)$.

These forms are concise because $B$ is injective and has zero common radical. Their centroid consists of triples of endomorphisms whose application in any one slot gives the same trilinear form. Each preserves $L$: evaluate on three large-space vectors with the last two equal to a common vertex coordinate vector, varying the first through basis vectors with zero entry there. This kills application in the last two slots and detects the corresponding quotient coordinate of the first image. At each vertex one can choose a testing position avoiding the chosen basis vector. The same reasoning applies in every mode.

With one quotient argument and two matching large-space coordinates, the induced quotient endomorphism makes each label a left eigenvector. Connectedness forces it to be scalar. The centroid identities on one quotient and two arbitrary large-space arguments then force the restrictions in the other modes to be the same scalar, using the zero common radical. Varying the slot makes all scalars equal. After subtracting this scalar the remaining maps go from $Q$ to $L$. On two quotient arguments and one large-space argument application in the latter slot gives zero, so the other applications vanish too, forcing every remaining map zero. This proof persists over extensions. A nontrivial simultaneous direct sum would give a nonscalar projection in the centroid.

## 2. Recovering the hidden blocks without a graph oracle

Compute by linear equations the space of derivations, triples satisfying
$$
 T(D_1x,y,z)+T(x,D_2y,z)+T(x,y,D_3z)=0.
$$
Take their componentwise commutators and in each mode span all their images. This gives exactly $L$ in the displayed models. Indeed the three-large-argument test from §1 again proves preservation of $L$. On one quotient and two matching large-space vectors each functional is a left eigenvector of the quotient derivative, so all quotient derivatives are scalar. Commutators therefore have image in $L$. Conversely on each block take simultaneous elementary skew matrices $E_{rs}-E_{sr}$ acting in all three modes and zero elsewhere. They are derivations in every characteristic. Their commutators through a third index produce each elementary skew matrix, and images span the block.

Check vanishing on the product of the recovered spaces $L_i$. The pencils on $L_j\times L_l$ then depend only on the quotient $Q_i=X_i/L_i$. For each pencil solve the adjoint equations
$$
 P^{\mathsf T} B(x)=B(x) R\qquad(x\in Q_i).
$$
In the model the projections of the solution algebra on the two spaces are the full block diagonal algebras, since distinct functionals are nonproportional. Each projection's center consists of the independent block scalars. Compute centers by commutation equations and recover blocks by taking simultaneous eigenspaces of a basis, scanning the fixed field. Check they span and that the two pencils involving each space give identical decompositions. The blocks of a pair match precisely when their contraction gives a nonzero covector line. Require consistent perfect matchings across all three pairs. Thus the three label sets are aligned, with vertices and edges distinguished by dimension.

In each quotient dual choose representatives of the vertex lines. Require a basis. Each edge line must have support on two vertices in these coordinates, yielding the same simple connected graph in each mode. Rescale the vertex representatives along a spanning tree to make each edge line the sum line, then check the remaining edges. In a genuine presentation this succeeds and leaves a single common rescaling per mode. Use the dual bases for the quotient spaces.

All tests are intrinsic up to these stated choices. Failure rejects membership. To certify sufficiency, first seek sections of the three quotient maps making every block with two section arguments and one large-space argument vanish. Changes to preliminary sections give linear equations since the product of the three large spaces vanishes. Keep any solution and use its core. Enumerate the three quotient scalars for the aligned vertex bases. For each choice solve for large-space identifications with standard coordinates independently on every matched block, trying all triples of invertible matrices of its dimension. Each dimension is at most four. Require the three pencil identities on that block, including all quotient coordinates, and check zero cross blocks. Combining the successful block maps and the sections gives maps $U_i$ from model to input. Pull back the core through the chosen quotient identifications and verify the entire tensor. This certifies membership. Completeness follows since actual model coordinates have the recovered blocks and normalized quotient bases up to the enumerated scalars. Changing successful sections leaves the pencils unchanged and the model accepts every core.

If $U_i,U'_i$ are the resulting maps for the two inputs, the required determinants in model coordinates are $\delta_i\det U_i/\det U'_i$ for original demands $\delta_i$. A difference in graph size or number of blocks precludes comparison.

## 3. The exact transport equations

Write
$$
 \mathcal D_G=
 \begin{cases}
  0 & \operatorname{char}k\ne2,\\
  \operatorname{span}\{f^{\otimes3}:f\text{ a label}\}&\operatorname{char}k=2 .
 \end{cases}
$$

The following test is necessary and sufficient. There must exist a graph bijection $\pi:G\to G'$, scalars $d_i\ne0$ with $D=d_1d_2d_3$, and a sign $\eta\in\{1,-1\}\subset k$ satisfying
$$
 C'(\pi,\pi,\pi)-D^2 C\in\mathcal D_G,\qquad
 \delta_i=\eta D^{-a}d_i^n .
 \tag{1}
$$
For ordinary comparison omit the determinant equations.

To prove the test, §2 forces one common graph bijection and quotient maps $c_i\pi$ by the edge normalizations. Remove the matching block permutations. On a block the remaining maps $P_i$ satisfy $c_i P_j^{\mathsf T}P_l=I$. Any vertex block has dimension three, so multiplying determinants over the three equations shows $\prod c_i$ is square. Choose $D^2=(\prod c_i)^{-1}$ and $d_i=Dc_i$. Then $\prod d_i=D$. Dividing by $d_i$ makes every pair equation $R_j^{\mathsf T}R_l=I$, so one common orthogonal matrix acts on each block across all three modes. Their combined determinant is $\eta$, with both signs achievable in odd characteristic by a reflection. The permutation sign from the vertices on the quotient occurs three more times on the large space, and the edge permutation sign occurs four times. Thus the total permutation sign is always one. This gives the determinant equations since $c_i^a d_i^{n-a}=D^{-a}d_i^n$.

Factor out these invertible diagonal blocks. The residual maps are shears $y_i\mapsto y_i+b_i(x_i)$. The two-quotient one-large terms demand, on each label block,
$$
 f(v)b_i(x)_f+f(x)b_j(v)_f=0 .
$$
Thus the three maps there are $f$ times three vectors whose pair sums vanish. In odd characteristic all are zero. In characteristic two the vectors coincide, say with $w_f$. The shift of the core is then $\sum_f(w_f^{\mathsf T}w_f)f^{\otimes3}$ since $3=1$ in the field. Every coefficient is attainable since squaring is bijective. These shears have determinant one. The core before shearing is $D^{-2} C'(\pi,\pi,\pi)$, so precisely (1) remains. Each step reverses, proving sufficiency.

## 4. One ordinary graph pair as output

For each scalar choice passing the finite tests reduce the core condition to a colored graph comparison. In odd characteristic take the entire ordered array. In characteristic two discard all diagonal entries $(v,v,v)$. Keep all remaining entries except those with exactly two distinct indices forming an edge. For each edge keep all ordered pairwise differences among its six such entries. This linear encoding has kernel exactly $\mathcal D_G$. Indeed a constant offset on those six entries is removed by the cube of the edge sum, after which arbitrary diagonal entries are removed by the vertex cubes. It commutes with relabeling because it records all ordered differences. Thus compare the encoding of $D^2 C$ against that of $C'$ under a single vertex bijection.

Add to the graph, for each ordered record, a vertex colored by type and value, with paths through position-colored intermediate vertices to its ordered indices. This works with repeated indices and records of length up to six. Reserve a color for original vertices and keep original edges. Every color-preserving comparison restricts to an allowed bijection and vice versa.

A finite disjunction can itself be encoded by one pair. Let $[A,C]$ denote a rooted ordered pair of colored graphs, using a new root, two distinctly colored child hubs and edges from each hub to every vertex of its child. Use identical hub colors for an unordered pair instead. With fresh colors at each level these constructions implement ordered and unordered pairing even for disconnected children. Given comparisons $(A,B)$ and $(C,D)$ compare
$$
 \{[A,C],[B,D]\}\quad\text{and}\quad\{[A,D],[B,C]\}.
$$
The parallel matching means $C\simeq D$ and the crossed matching means $A\simeq B$. Iterate in a balanced tree, padding with false instances as needed. The size is polynomial even for polynomially many choices. Use a fixed false pair if no choices survive. Finally remove colors by adding at least two pendant leaves per vertex with counts determined injectively by color, using the same palette on the pair. Original vertices are precisely the nonleaves. This completes a many-one reduction.

## 5. Linear-size hardness in all characteristics

Given a simple graph on $m\ge3$ vertices use a star on those vertices and a new hub $h$ as the model graph. Its only role is to synchronize the three actions. Take $C(h,v,w)=1$ for every ordered adjacent pair of original vertices and zero elsewhere. The side dimension is $4(m+1)+4m=8m+4$. Each informative entry has three distinct indices and survives even the characteristic-two quotient. A comparison fixes the hub and therefore gives a graph isomorphism by the support condition in (1). Conversely a graph bijection gives a comparison with $d_i=1$ and $\eta=1$. Handle unequal sizes and smaller inputs directly. This is a single construction for ordinary and determinant-one actions.

The reverse algorithm also counts comparisons with a graph decision oracle. For each scalar choice let $g(D)$ count compatible vertex bijections by successively individualizing vertices and multiplying the numbers of extendible next images along one successful branch. Equal branch cardinalities follow by composition. Put $M=|O(I_3,k)|^a |O(I_4,k)|^e$, computable by constant-size enumeration at fixed field. In odd characteristic sum $g(D)M/4$ over scalar triples and signs passing (1), with the determinant conditions omitted for ordinary counting. The two factors of two account for equal orthogonal sign fibers and the two descriptions from simultaneously negating all $d_i$ and all orthogonal factors. In characteristic two the description is unique and the sign is one. Sum $g(D)M q^{2a+3e}$ instead. The cubes of the labels are independent by the six-entry and diagonal test, and $w\mapsto w^{\mathsf T}w$ on a block of dimension $b$ has $q^{b-1}$ preimages of each value. This proves the count, including the residual shears.

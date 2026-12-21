# The first kernel moment that sees a short cycle

Let $H$ be a finite simple graph on $n$ vertices. Write $G$ for its complement, $e$ for the number of **ordered** edges of $G$, and $N_H[i]$ for a closed neighborhood. Over a field $K$ take the bilinear map

$$
B_H((\lambda,\Gamma),(u,v))=(\lambda v,\lambda u+\Gamma v).
$$

Products with $\lambda$ are coordinatewise. The $e$ entries of $\Gamma$ on ordered edges of $G$ are independent parameters. All its other entries vanish. Thus the format is $(n+e,2n,2n)$. This is a graph restriction of Tejasvi Singh Tomar's split étale construction [1, §4, equation (5)]. The empty graph $H$ gives the unrestricted off-diagonal construction. David Ganz's questions on geometric and analytic rank [2, §17] motivate studying how much information survives counting over field extensions.

For $x=(\lambda,\Gamma)$ put $M_x=B_H(x,-)$. Over $\mathbb F_q$ define

$$
L_j(H)=q^{-e}\sum_x |\ker M_x|^j .
$$

Thus $q^{-n} L_j$ is the mean of the $j$th powers. Write $c_g$ for the number of unoriented simple cycles of length $g$, counted without a starting vertex.

## Sharp threshold

Let $b\ge 2$, $g=2b+2$. Suppose $H,H'$ are $d$-regular on the same $n\ge g$ vertices and have girth at least $g$. Forests have infinite girth. For every finite field,

$$
L_j(H)=L_j(H')\qquad (0\le j<b),
$$

$$
L_b(H)-L_b(H')
=2q^{n-g}(q-1)^{g-1}|\mathrm{GL}_b(\mathbb F_q)|
\big(c_g(H)-c_g(H')\big).
$$

For instance $C_{2g}$ and $C_g\sqcup C_g$ have identical lower moments over every extension and different $b$th moments over every extension. This gives an arbitrarily long strict hierarchy. The zeroth moment is $q^n$. Equality of the first moment gives equality of the zero counts and hence of analytic ranks.

## 1. A labeling formula

A label consists of two vectors $w_i,v_i$ in $\mathbb F_q^j$. Give the zero pair weight $q$ and every other pair weight one. Then $L_j$ is the sum of products of these weights over labelings satisfying

$$
w_i\cdot v_h=0 \qquad(h\notin N_H[i]).
$$

Indeed take $j$ vectors in the kernel and collect their coordinates at each vertex into vectors $u_i,v_i$. In row $i$ a nonzero $\lambda_i$ forces $v_i=0$ and determines $u_i$ uniquely, contributing $q-1$ choices when allowed. For $\lambda_i=0$ there are $q^j$ choices for $u_i$. Averaging the remaining equation over the independent row of $\Gamma$ contributes $q^{-r_i}$ where $r_i$ is the dimension spanned by the $v_h$ outside $N_H[i]$. The product $q^{j-r_i}$ counts orthogonal vectors $w_i$. Absorb the nonzero $\lambda_i$ term into the weight of $w_i=v_i=0$. Row independence proves the formula.

For an ordered list of $m$ nonzero pairs define $A_{ih}=w_i\cdot v_h$. Its support graph $F$ has an edge between distinct $i,h$ if either corresponding entry is nonzero. The rank of $A$ is at most $j$. The list contributes

$$
\frac{q^{n-m}}{m!}\operatorname{inj}(F,H)
$$

to the sum over all ordered lists of all lengths $0\le m\le n$, where $\operatorname{inj}$ counts injective graph homomorphisms. The factorial removes the ordering of occupied vertices. Diagonal entries impose no edge requirement.

## 2. A low-rank support lemma

Suppose an arbitrary matrix $A$ of rank at most $b$ has support graph $F$, and a graph homomorphism $f:F\to H$ has an image containing a cycle. The image here uses just the edges traversed. Then the rank is $b$, and $F$ cannot be a forest. If $f$ is injective and $A$ comes from the nonzero labels above with $j\le b$, then $F$ is exactly a $g$-cycle, with nonzero entries going from one parity class to the other in a single direction.

**Proof.** Collapse rows and columns along $f$, using independent indeterminates $s_i,t_i$ over the field. The resulting matrix has entries

$$
D_{ab}=\sum_{f(i)=a,\ f(h)=b}s_i A_{ih} t_h.
$$

The row and column operations cannot increase rank. Distinct monomials preserve the entire directed support. Work over the rational function field throughout this argument, including in characteristic two.

Choose a shortest cycle in the image, of length $\ell\ge g$. On its vertices the principal submatrix $P$ of $D$ has only cyclic nearest-neighbor and diagonal entries. Every cycle edge occurs in at least one direction. The symmetric matrix $S=P+P^{\mathsf T}$ has every cycle edge nonzero by independence of the monomials. A vector in its kernel is determined by two consecutive coordinates, since each row solves for the next coordinate. Hence

$$
2b\le \ell-2\le\operatorname{rank} S
\le 2\operatorname{rank} P\le 2\operatorname{rank} A\le 2b.
$$

In particular $\ell=g$, and restriction to any consecutive pair identifies $\ker S$ with the full two-coordinate space. The row space of $S$ equals the sum of the row spaces of $P$ and $P^{\mathsf T}$ by equality of dimensions. Thus every row and column of $P$ annihilates $\ker S$. No nonzero such vector is supported on two consecutive positions. Every nonzero row or column must therefore use both its off-diagonal neighbors.

Starting with any directed edge, this forces all edges directed from its parity class to the opposite one. If a reverse edge also occurs, the other orientation propagates around the cycle too. A nonzero diagonal would likewise force both orientations, since its row and column would both be active. With both orientations the same recurrence applied to $P$ gives rank at least $g-2=2b$, impossible. This proves the orientation assertion on the compressed cycle.

To see why a forest cannot map onto this cycle, keep the columns compressed to the cycle but temporarily leave the rows uncompressed. The resulting matrix has row space equal to that of $P$, since it has rank at most $b$ and further row compression gives $P$. Each original row over a source vertex that meets the cycle thus meets both neighboring fibers. The transpose argument gives the same assertion at the sinks. The original edges over the cycle form a nonempty finite subgraph of minimum degree at least two after omitting unused vertices. It contains a cycle.

Finally suppose $f$ is injective. The rows and columns on the cycle already exhaust the rank. Any outside row restricted to the cycle lies in the row space of $P$. If nonzero it must have at least two nonzero positions. But two neighbors on the cycle give a cycle of length at most $2+g/2<g$ through that outside vertex. The transpose argument applies to outside columns. Thus the matrix is block diagonal with the cycle block already of full rank $b$, and all remaining entries zero. For labels with $j\le b$ the two vector families each span the whole $b$-space, so a zero row and column imply a zero label. Outside vertices are excluded. This proves the lemma.

## 3. Counting embeddings

For a forest $F$ from a label list, every homomorphism into $H$ has acyclic image by the lemma. The number of injective homomorphisms is independent of $H$ under the hypotheses. Here are details to handle identifications of distant vertices.

By inclusion-exclusion on equalities of vertex images, it suffices to count homomorphisms of quotients of $F$ obtained by identifying vertices. A loop gives zero. Every homomorphism of a quotient still has acyclic image, since it pulls back to $F$ with the same image. For each connected component of the quotient choose a root. After choosing its image in $n$ ways, all maps lift uniquely to the rooted covering tree of the $d$-regular graph at that image. Indeed the image is a tree, and the unique paths from its root lift one edge at a time. Conversely every rooted map to the covering tree projects to such a map, and uniqueness follows from the bijection on neighbors. The covering tree consists of nonbacktracking walks from the chosen vertex, joined to their one-step extensions. Its rooted shape depends only on $d$, including the cases $d=0,1$. Components are counted independently. This establishes the required invariance.

A nonforest can contribute through an injection only when $j=b$ and its support graph is a $g$-cycle. Fix one unoriented cycle in $H$. There are two choices for the source class. The nonzero block is a $(b+1)$-square matrix with two cyclic perfect matchings as its only determinant terms. After choosing $g-1$ nonzero entries freely, exactly one nonzero last entry makes the determinant zero. Its rank is then $b$ by deleting a row and column to leave a triangular minor with nonzero diagonal. Each rank-$b$ matrix has $|\mathrm{GL}_b(\mathbb F_q)|$ full rank factorizations into the two label matrices, by choice of a basis of its column space. All its cycle labels are nonzero. The other $n-g$ labels have weight $q$ each. This gives the displayed coefficient and completes the proof.

## References

1. Tejasvi Singh Tomar, [Analytic, Geometric, and Slice Rank of 3-Tensors](https://hexagonmath.org/2612.04554v1), §4.
2. David Ganz, [Analytic rank of bilinear maps along finite-field extensions](https://hexagonmath.org/2612.04006v1), §17.

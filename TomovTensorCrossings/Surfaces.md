# Recovering a triangulation from a tensor power and realizing torsion by diagonal restrictions

We use the simplicial flag tensors of [Tomov, §§5–7](https://hexagonmath.org/pdf/2612.06018v1) and the restriction questions studied by Ganz in [The complexity of tensor subrank and border subrank](https://hexagonmath.org/pdf/2612.02495v1) and [Universal Computation in Tensor Rank and Subrank over Subrings of the Rationals](https://hexagonmath.org/pdf/2612.03148v1). The first question asks how much of a triangulation survives arbitrary changes of basis in a tensor power. The second asks which multiples of a diagonal tensor are attainable over the integers.

All powers $T^{\boxtimes n}$ group the copies of each of the three slots together, with $n\ge 1$. Isomorphisms respect slot order and act by independent linear isomorphisms on the three spaces. A restriction allows arbitrary linear maps in their place.

## Theorem 1. Reconstruction from rank-one slices

Let $K$ be a finite simplicial triangulation of a connected closed surface over a field $k$, with vertex, edge and triangle sets $V,E,F$. Assume the surface is orientable or $k$ has characteristic two. Choose orientations, coherent on the triangles when possible. Write $a_e$ for column $e$ of the boundary $\partial_1$ and $b_e$ for row $e$ of $\partial_2$, viewed as a vector. Put

$$
T(K)=\sum_{e\in E} a_e\otimes u_e\otimes b_e,\qquad
W(K)=\operatorname{span}_k\{s_e=a_e\otimes b_e:e\in E\},
$$

where $u_e$ is the edge basis. The space $W(K)$ is the image of contraction against the middle dual. Its projective rank-one locus consists of exactly the $|E|$ lines $k s_e$. These lines, viewed in the two outer spaces up to independent changes of basis, determine $K$ up to simplicial isomorphism.

**Proof.** For scalars $c_e$, the matrix of $\sum_e c_e s_e$ is $\partial_1\operatorname{diag}(c_e)\partial_2$. Its column for a triangle is supported on its three vertices and has coordinate sum zero. It vanishes precisely when the three edge coefficients agree, since the only cycle on a triangle is a scalar multiple of its boundary. The dual graph of faces joined along edges is connected by paths transverse to edges and avoiding vertices. Thus the sole relation up to scaling is $\sum_e s_e=0$.

For a matrix of rank one, all nonzero columns have the same support, containing at least two vertices. Choose two of these vertices. They span an edge $e$, and all nonzero columns lie among its two incident faces. The union of these closed faces is a disk. Its complement is connected, so paths through the complement show that the remaining faces are connected by edge adjacencies. Their vanishing columns force constant coefficients on all edges other than $e$, since every such edge belongs to at least one remaining face. Subtracting a multiple of the sole relation leaves just $s_e$ up to scale. Conversely each $s_e$ has rank one. Distinct edges have distinct endpoint pairs and distinct incident face pairs, so neither outer factor line is shared.

The first and last factor lines represent the cycle matroids of the primal and dual graphs with a common edge labeling. Indeed both configurations are signed incidence columns up to signs by coherence or characteristic two. A cycle gives a dependence, and the columns on a forest are independent by successively removing leaves.

Both graphs are simple and remain connected after deleting any two or fewer vertices. For the primal graph, remove the full subcomplex on the deleted vertices, either points or a closed edge. Its complement is connected and retracts onto the induced complex on the remaining vertices by renormalizing the surviving barycentric coordinates. For the dual graph, remove the corresponding closed triangles. One triangle, two edge-adjacent triangles, or two triangles meeting only in a vertex admit arbitrarily small closed disk neighborhoods. In the vertex case one can thicken the common vertex to a disk and attach the two outer parts along disjoint boundary arcs. Disjoint triangles admit disjoint disk neighborhoods. Removing the interiors of such neighborhoods leaves a connected surface, as paths can detour along the boundary circles. The neighborhoods can avoid any prescribed interior points in the remaining faces. Joining such points and perturbing paths to miss vertices gives the required dual paths. Both graphs have at least four vertices.

For either graph one can now recognize vertex stars from linear independence alone. A minimal edge set whose deletion lowers the incidence rank is a bond, because the rank is the number of vertices minus the number of graph components by the forest argument. A bond separates the graph into two connected sides. If both contain edges, the remaining matroid is disconnected, meaning that its edges split into two nonempty classes with no cycle meeting both. If one side is a single vertex, the remaining graph on the other vertices stays connected after any one vertex deletion. Every two edges sharing a vertex therefore belong to a common cycle, by connecting their other endpoints while avoiding that vertex. Consecutive edges of paths then show matroid connectivity. Conversely every star is a bond with this property. This recovers the two sets of stars. Each dual star lists the three primal edges of one triangle, and the primal stars identify their endpoints. These data reconstruct the complex. $\square$

Tomov's Theorem 5.2 concerns recovery of the homeomorphism type from numerical invariants. Here the data include the geometry of the contraction image, and the conclusion identifies individual simplices.

## Theorem 2. Uniqueness of roots with unknown exponent

For two triangulations $K,L$ over the same field satisfying Theorem 1 and positive integers $n,r$,

$$
T(K)^{\boxtimes n}\cong T(L)^{\boxtimes r}
\quad\Longleftrightarrow\quad
n=r\ \text{ and }\ K\cong L \text{ simplicially}.
$$

Even the grouped middle contraction image up to independent outer isomorphisms suffices for the forward implication.

**Proof.** Write $W=W(K)$ and $m=|E|$. The grouped image is $W^{\otimes n}$ by contraction on basis words. Its rank-one lines are exactly the products of the $m$ lines in Theorem 1. To see this for $n>1$, take a nonzero grouped rank-one tensor $x\otimes y$ in the image. Contract the last $n-1$ factors of $x$ and of $y$ independently by arbitrary functionals. Their respective images $X,Y$ in the first copy are nonzero, and $X\otimes Y\subset W$. Two different lines in $X$ paired with one fixed line in $Y$ would contradict the absence of shared factors. Hence both spaces have dimension one. It follows that $x$ and $y$ each split off their first factor. Contracting those first factors by functionals taking value one leaves a grouped rank-one element of $W^{\otimes(n-1)}$. Induction proves the claim, and distinct words give distinct lines by uniqueness of the factors of a nonzero pure tensor.

Among these $m^n$ lines, the smallest dependent sets have size $m$ and consist precisely of words with all but one coordinate fixed and every value in the free coordinate. Such sets are dependent by the relation of Theorem 1. Whenever fewer than $m$ values occur in each coordinate, the lines are independent because they are part of a tensor product of independent lists. Thus a dependent set of size $m$ must use all $m$ values in some coordinate. Splitting off this coordinate gives a relation $\sum_e s_e\otimes z_e=0$ where the $z_e$ are the remaining products including their nonzero coefficients. Substitution of $s_{e_0}=-\sum_{e\ne e_0}s_e$ forces every $z_e=z_{e_0}$. This proves the characterization.

The smallest dependence size recovers $m$, and the number of lines recovers $n$. On any smallest dependent set, the two outer configurations are obtained from those of Theorem 1 by tensoring with fixed nonzero vectors in the other coordinates. These injections preserve all linear dependencies. Thus Theorem 1 reconstructs $K$ from the power. A simplicial isomorphism conversely induces the required basis changes, allowing signs for orientations. $\square$

## Theorem 3. Arbitrary finite torsion and exact integral powers

For an integral tensor $T$, let $Q_\lambda(T)$ be the largest $j$ for which integral restriction gives $\lambda\Delta_j$, where $\lambda$ is a nonzero integer and $\Delta_j=\sum_{i=1}^j u_i\otimes u_i\otimes u_i$. In particular $Q_1$ is integral subrank.

Given any finite abelian group $H$ with nontrivial invariant factors $1<d_1\mid\cdots\mid d_s$, there is a finite connected simplicial complex $L$ of dimension two with $H_1(L;\mathbb Z)=H$ and $H_2(L;\mathbb Z)=0$ having the following property. Write $m$ for its number of triangles. In the cone $o*L$ take the flag tensor at triangles with weight one on base triangles and zero elsewhere. Denote it by $T$. For every $n\ge1$,

$$
Q_1(T^{\boxtimes n})=(m-s)^n,\qquad
Q_\lambda(T^{\boxtimes n})=m^n
\quad\Longleftrightarrow\quad
\exp(H)^n\mid\lambda.
$$

For $H=0$ take $s=0$ and $\exp(H)=1$.

**Proof.** For each $d_i$ take the mapping cylinder of a degree $d_i$ connected covering of one circle by another. Cap the domain circle with a disk. This can be done simplicially by taking a target polygon of at least three edges, lifting its subdivision to the domain, and triangulating the cylinder rectangles with diagonals from the initial domain endpoint to the terminal target endpoint in the circular orientation. Distinct sheets have distinct domain vertices. Use a disk triangulation with an interior triangle disjoint from the boundary, obtainable by subdivision. Wedge the resulting complexes at one vertex each. For the trivial group use one triangulated disk alone.

The cylinder retracts to the target, and the disk attaches by degree $d_i$ under that retraction. The relative homology sequence for the attached disk thus has boundary map $\mathbb Z\xrightarrow{d_i}\mathbb Z$, giving $H_2=0$ and $H_1=\mathbb Z/d_i$ on that summand. Wedges add reduced homology. Deleting the open interior triangle chosen in each disk leaves an annulus retracting onto the domain circle. Consequently the remaining complex has zero second homology and free first homology.

Let $A=\partial_2(L)$, with columns $A_f$. It is injective. Its cokernel has torsion exactly $H$, because the quotient of the cokernel by first homology is the free group $\operatorname{im}\partial_1$. Each base triangle belongs to just one tetrahedron in the cone. Choosing tetrahedron orientations and dropping unused coordinates gives

$$
T=\sum_f A_f\otimes u_f\otimes u_f .
$$

Dropping or reinserting zero coordinates leaves all restriction questions unchanged. For the $n$th power the same form holds with $A^{\otimes n}$ and words of triangles. The flattening to the first slot is this matrix with extra zero columns. Thus $m^n$ is an upper bound at every multiplier by rational rank.

Call the $m-s$ retained columns good. The preceding homology argument for the punctured complexes shows that they are independent with torsion-free cokernel, hence have an integral left inverse by Smith normal form. Projecting both coordinate slots to good words and applying the tensor power of the left inverse gives the unit lower bound. If $s>0$, reduction modulo any prime dividing $d_1$ gives rank $m-s$ for $A$ by Smith form. The reduced flattening of the power has rank $(m-s)^n$, which bounds the unit diagonal size from above. For $s=0$ rational rank suffices.

We record a multiplier bound. If an integer flattening has nonzero Smith entries $h_i$, a restriction to $\lambda\Delta_j$ implies, for every prime $p$,

$$
j\le \#\{i:v_p(h_i)\le v_p(\lambda)\}.
$$

Indeed reduce modulo $p^{v_p(\lambda)+1}$. The flattening image is a direct sum of exactly the indicated number of nonzero cyclic $p$-groups. Any subgroup needs at most this many generators, since its subgroup killed by $p$ embeds in that of the ambient group and the dimension of this subgroup counts cyclic factors. A quotient cannot increase the generator count. The restricted flattening image is a quotient of a subgroup and is isomorphic to $(\mathbb Z/p)^j$.

Tensoring Smith bases for $A$ gives diagonal entries consisting of all products of $n$ entries from $1$ repeated $m-s$ times and the $d_i$. Each divides $\exp(H)^n$, which occurs among them. The multiplier bound applies to this diagonal presentation as well, forcing divisibility by $\exp(H)^n$ at full size prime by prime. Conversely the same bases yield an integral matrix $B$ with $BA=\exp(H)I_m$ by scaling the inverse on each nonzero diagonal entry. Applying $B^{\otimes n}$ on the first slot and multiplying by the remaining integer factor proves sufficiency. $\square$

## Theorem 4. Every multiplier for primary torsion

For the construction in Theorem 3 with $H=\bigoplus_{i=1}^s\mathbb Z/p^{a_i}$ and $a_i\ge 1$, let $P(z)=m-s+\sum_i z^{a_i}$. For every nonzero integer $\lambda$ and every $n\ge1$,

$$
Q_\lambda(T^{\boxtimes n})
=\sum_{h=0}^{v_p(\lambda)}[z^h]P(z)^n .
$$

**Proof.** The multiplier bound in Theorem 3 applied to the products of Smith entries gives the upper bound. Attaining it requires controlling actual triangle columns because a Smith column operation need not preserve the paired coordinate factors.

Within summand $i$ extend the good columns to an integral basis of its edge lattice. The one remaining column, called bad, is a linear combination of good columns plus a vector in the complementary lattice whose coordinate gcd equals $p^{a_i}$. Indeed quotienting first by the good columns and then by the remaining vector gives cokernel torsion of that order. Thus this vector is $p^{a_i}$ times a primitive vector, which extends to a basis of the complement. The wedge shares no edges, so the bases can be combined. In the resulting basis every good column is a distinct basis vector, and each bad column is $p^{a_i}$ times a distinct additional basis vector plus a combination of good columns.

Assign cost zero to good letters and $a_i$ to the bad letter of summand $i$. Select all words of total cost at most $v_p(\lambda)$. Replace each bad column by its additional basis term by subtracting its good combination. On products of selected columns this replacement is a unitriangular integral change within the selection, since every nontrivial substitution lowers total cost. Write $M$ for the matrix of selected original columns and $U$ for this change. The columns of $MU$ are distinct basis words scaled by powers of $p$ dividing $\lambda$. There is therefore an integral map $D$ with $DMU=\lambda I$. It follows that $(UD)M=\lambda I$. Projecting the other slots onto the selected words and applying $UD$ in the first slot gives the claimed restriction. Counting the words by total cost proves the formula. $\square$

Thus the cone construction realizes arbitrary finite torsion at the two endpoints and gives the complete multiplier profile for a primary group. At a single prime the nested selections of actual tensor columns are what allow the flattening bound to be attained.

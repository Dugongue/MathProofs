# A balanced cubic family of hidden degree three

The [degree-three graph reduction](DegreeThree.md) also works on **concise cubes** $n\times n\times n$, with at most three nonzero entries through each index in each mode in suitable bases. Over every fixed finite field ordinary and special-linear TI on this promise are each polynomial-time Turing equivalent to graph isomorphism. The graph-to-tensor maps are many-one. The lower bound itself uses only one copy in each cyclic orientation, independent of the field, and also works over arbitrary fields.

## 1. A connected building block

For precision, handle input graphs with no vertices directly. If both are empty substitute two copies of the same one-vertex graph as a yes pair. For unequal sizes use the fixed no pair of [DegreeThree, Section 4](DegreeThree.md). This also covers the empty-graph boundary in that note, where the assertion about minimum degree four after joining a four-clique presupposes at least one original vertex.

Apply the join to a nonempty graph and let $v,e$ denote its resulting numbers of vertices and edges. It is connected, with $e\ge2v$. Subdivide once and form the tensor $T$ in DegreeThree. The numbers of vertices, edges and incidences after subdivision are $v+e,2e,4e$, respectively. Thus the concise dimensions are
$$
             (\dim X,\dim Y,\dim Z)=(3e-v,2e,4e).
$$
They are pairwise distinct. The graph can be reconstructed up to isomorphism from any ordinary comparison as proved there.

The centroid consists of triples of endomorphisms $a,b,c$ satisfying
$$
  T(ax,y,z)=T(x,by,z)=T(x,y,cz).
$$
It consists of common scalars on this building block. Indeed evaluating at a coordinate vector of $Z$ corresponding to an incidence $(u,i)$ gives
$$
  a^*x_{u,i}\otimes y_i=x_{u,i}\otimes b^*y_i ,
$$
where the symbols on the right denote coordinate functionals and $*$ is the dual map. Both functionals are nonzero. Thus the two functionals are eigenvectors with the same scalar, allowing zero, and that scalar is common to both ends of an edge. The unique relation at a vertex is the sum of its incidence functionals. Applying $a^*$ shows that the scalars are equal on that entire star. Connectedness now makes them all equal, and concision determines the last map. This calculation works over any field.

## 2. Cyclic sum

Take the direct sum of $T$ and the two cyclic permutations of its modes. This is a concise cube of side $9e-v$ with the same degree bound three. Its centroid is $k^3$ acting by the three summand scalars. Indeed testing the first argument on one summand and the second and third on another shows that every cross block of $a$ vanishes by concision. The same test with permuted arguments works for $b,c$. The preceding computation gives the diagonal blocks.

Any tensor comparison conjugates the centroid algebras in the three modes simultaneously. Thus it permutes the three primitive idempotents and preserves their ordered triples of image dimensions. These triples are distinct and determine the orientation because the smallest and largest mode positions identify it. Consequently an ordinary comparison of the cubes yields an ordinary comparison on the original building blocks. This proves the negative direction.

For the positive direction an original graph isomorphism gives a comparison with all determinants in $\{1,-1\}$. On $Y,Z$ these maps are permutations. On $X$ the successive differences on each star form an integral basis of its zero-sum lattice since the expansion coefficients are partial sums. The induced lattice map has an integral inverse, hence determinant $\pm1$, and remains invertible over any field. The cyclic sum gives the same sign property on each mode of the cube.

There is an independent sign correction in each mode. On the unpermuted block negate **one** edge coordinate on $Y$ and negate the two corresponding incidence coordinates on $Z$. The tensor is unchanged. Only the determinant on $Y$ changes sign, since the other nontrivial block has determinant $(-1)^2=1$. The cyclic copies give both other sign corrections. In characteristic two all signs are already one. Hence a single cyclic sum suffices for the special-linear lower bound.

If divisibility of the side by $q-1$ is desired for fixed $q$, repeat the cube $q-1$ times. The centroid argument still distinguishes the orientations and permits only permutations among copies of the same orientation. The upper bound follows from [Sparse](Sparse.md). This leaves unrestricted TI versus special-linear TI open.


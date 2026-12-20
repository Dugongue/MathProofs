# Exact Boolean tensor transformations and topological cost

Use two-site Boolean support tensors, i.e. finite relations. An allowed local transformation replaces each output row and column by an arbitrary subset of the corresponding input indices. An output entry is one if some chosen pair is supported. Equivalently $S=XRY^\top$ over the Boolean semiring. Empty subsets are permitted. These maps compose by Boolean matrix multiplication and multiply under grouped tensor products. They describe OR on each side, with no cancellation.

## A finite comparison test

For each supported edge $e$ of the target $S$, pick a supported source pair $(a_e,b_e)$ of $R$. The transformation exists exactly when
$$
R(a_e,b_f)=0\quad\text{whenever }S(\operatorname{row}(e),\operatorname{col}(f))=0.
$$
Necessity follows by picking witnesses. Conversely take the union of the corresponding first indices at each row and second indices at each column. Every desired edge has its witness and every forbidden entry stays absent. Thus a search for one label per edge is sufficient, and composing successful maps gives actual transformation certificates.

For the triangle $T$ representing $0\le1$ on bits, its grouped $n$th power is inclusion on the subsets of $[n]$. The criterion becomes the assignment of a subset $z_e$ per target edge with $z_e\not\subseteq z_f$ whenever the indicated cross entry is forbidden. Indeed if $a_e\subseteq b_e$, choose $z_e=a_e$, and conversely use the same label on both sides. Each coordinate is a directed cut from edges carrying 1 to edges carrying 0. The least power is the minimum number of such cuts covering all directed forbidden pairs. This is a finite covering problem, with value zero if there are no required cuts. The zeroth power is a supported singleton.

## Two distinct capacities

Let $\mu(R)$ be the largest induced matching, a square restriction equal to an identity after permutations. Let $L(R)$ be the inclusion poset of all unions of row neighborhoods, including the empty union. Let $W(R)$ be its width, the size of a largest antichain.

**Universal rank capacity.** The largest $r$ such that every target of Boolean rank at most $r$ is attainable is $\mu(R)$. Boolean rank is the minimum rectangle cover size of the ones. An induced matching supplies one independent label for each rectangle. Conversely an identity of size $r$ needs an induced matching by the comparison test. Both capacities here refer to finite relations of arbitrary output size.

**Universal topology capacity.** The same $\mu(R)$ is the largest $r$ such that every simplicial complex on $r$ vertices can occur as the row Dowker complex of an output, even if only the homotopy type is prescribed. The complex consists of all nonempty row families sharing some column, with the empty face added. For sufficiency use the vertex-facet incidence matrix, of Boolean rank at most its row count. For necessity take $r$ isolated points. From any output with $r$ components pick one nonisolated matrix row in each component and any incident column. These pairs form an induced matching in the output, hence in the source by composition. The zero relation realizes no nonempty vertex set.

**Cost of an individual complex.** A prescribed vertex complex occurs exactly when one can assign $U_i\in L(R)$ to each vertex so that for every facet $F$ and $i\in F$,
$$
U_i\not\subseteq\bigcup_{j\notin F} U_j.
$$
The chosen row unions must meet some column subset exactly on each facet, giving necessity. Conversely choose as column subset the complement of the displayed union for each facet. This proves sufficiency.

## Highest observable homology

If $W(R)\ge2$, the largest degree of nonzero reduced homology attainable by any output is precisely $W(R)-2$. Every degree between zero and that value occurs. If the width is one no nonnegative reduced degree occurs.

Indeed attach to each output row its union $U_i$ of input neighborhoods. If $U_i\subseteq U_j$ with $i\ne j$, every face containing $i$ stays a face after adding $j$. Sending $i$ to $j$ is therefore a simplicial retraction whose composite with inclusion is contiguous to the identity. Ignore rows with no neighbors and remove dominated rows, retaining one representative per maximal union. This leaves at most $W(R)$ vertices without changing homotopy type. A complex on $w$ vertices has zero reduced homology in degrees above $w-2$, since a face of size $w$ would give the full simplex.

Conversely choose an antichain $U_1,\ldots,U_w$ and column subsets complementary to $U_1,\ldots,U_w$. The output has all off-diagonal entries and no diagonal entries. Its row complex is the boundary of a $(w-1)$-simplex, a sphere of dimension $w-2$. This proves the formula, including intermediate degrees by subfamilies. In particular $W$ is monotone under local transformations: a crown of size $w\ge2$ forces at least $w$ incomparable source unions. The rank capacity and maximum homology degree can differ drastically.

For the triangle power, an induced matching is exactly limited by the subset lattice width
$$
h_n=\binom{n}{\lfloor n/2\rfloor}
$$
by [Sperner's theorem](https://mathworld.wolfram.com/SpernersTheorem.html) and the comparison test. Matching equal middle-layer labels attains it. The row unions are all upsets of the subset lattice. Any collection of half the middle-layer elements generates an upset, and two distinct equal-size collections generate incomparable upsets. Consequently
$$
W(T^{\otimes n})\ge\binom{h_n}{\lfloor h_n/2\rfloor}.
$$
Already at $n=4$, every complex on six vertices is attainable and some output has nonzero reduced homology in degree at least 18. OR transformations can produce many output vertices. A restriction to pre-existing rows and columns would have different bounds.

## Asymptotic conversion

For nonzero $R$, the sequence $\mu(R^{\otimes n})$ is supermultiplicative by multiplying matchings. Its logarithmic rate exists by Fekete's lemma and the row-count bound. It is exactly the exponential rate of the largest universally attainable Boolean rank. For the bit triangle, $2^n/(n+1)\le h_n\le 2^n$ gives rate one bit per copy.

For a target $S$ of Boolean rank $b\ge1$, the least number of triangles sufficient to produce it is at most the least $n$ with $h_n\ge b$, and this worst case is attained by the identity of size $b$. Stirling's formula gives $\log_2 b+\tfrac12\log_2\log_2 b+O(1)$ as $b$ grows. The edge-label test measures the cost for a specific target without this worst-case relaxation.

For several available matrices, take the grouped product at the proposed inventory and run the comparison test. For nonzero factors unused copies can be pinned to a supported pair. Therefore success is upward closed. These statements concern transformations of supports. They do not imply preservation of every equation language on a tensor's entries.
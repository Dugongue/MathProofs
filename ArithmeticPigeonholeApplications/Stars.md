# Six simple matrices and a minimum local failure

Consider the format and powers questions of [Undecidable integral tensor rank with one variable entry, Section 12.3](https://hexagonmath.org/pdf/2612.02756v1#page=30). A simple matrix is an outer product. The lattice below is a direct summand of the integer three-by-three matrices. It has rank five, has a simple basis over every localization at a prime, and admits four simple basis elements and one rank-two element over the integers. It has no integral simple basis.

## Construction

Put $p=(2,5,7)$, $q=(3,11,13)$ and let $C$ be all ones off the diagonal with diagonal $17,19,23$. Set $A_{ij}=p_i q_j C_{ij}$. Let $R_i$ be row $i$ of $A$ divided by $p_i$, supported just on row $i$. Let $S_j$ be column $j$ divided by $q_j$, supported just on column $j$. The six matrices are primitive. Let $W$ be their integral span. Their only rational relation up to scaling is
$$
 \sum_i p_i R_i-\sum_j q_j S_j=0,
$$
since a relation requires the row and column coefficients divided by their corresponding primes to sum to zero at every cell. The displayed relation is primitive, hence generates the integral kernel.

Even after deleting cell $(1,1)$ the column array of the six vectorized matrices has rank five modulo every prime. Outside the $p_i,q_j$, scale the relation coefficients as above. The remaining nonzero cells form a connected bipartite graph since at most one further edge is deleted. This gives a one-dimensional kernel. At $p_i$ the row-$i$ star is the only surviving contributor on its row and is detected there. The other two rows and three columns give the same connected graph calculation on $K_{2,3}$ with at most one edge missing. At $q_j$ transpose. By Smith normal form the deleted-coordinate image of $W$ is saturated and the projection is injective on $W$. Hence $W$ and $W+\mathbb Z E_{11}$ are direct summands.

Each prime leaves a unit among the six relation coefficients. Eliminate that generator to get a local simple basis. Globally the lattice index of the five remaining generators upon omitting one is the absolute value of its relation coefficient, by the presentation above. None is one.

## Exhaustion of simple directions

A rational matrix in the span has entries $A_{ij}(u_i+v_j)$. Suppose it equals $x_i y_j$. If every coordinate of both vectors is nonzero the entrywise quotient by $A$ has rank three, since the matrix $(1/C_{ij})$ has determinant
$$
 2-1/17-1/19-1/23+1/(17\cdot19\cdot23)>0 .
$$
But $(u_i+v_j)$ has rank at most two. If a row vanishes, all $v_j$ are equal, so every remaining row is a multiple of the corresponding row of $A$. No two of those rows are proportional. Thus just one row can survive. The column case is identical. This proves that the six stars exhaust the nonzero simple directions. Integral points on each line are integer multiples of the indicated primitive star. Therefore no simple basis exists. This argument also excludes five external spanning matrices, since at equality they must lie in the rational span and saturation puts them in $W$.

## A uniformly split exceptional pencil

Keep $R_2,R_3,S_2,S_3$ and take the fifth slice to be
$$
 D(t)=t(R_1+E_{11})-(S_1+E_{11}).
$$
At $t=1$ these five give a basis of $W$ since the remaining presentation has relation $(2,-3)$ and $(1,-1)$ completes it unimodularly. The four fixed stars together with $R_1+E_{11}$ and $S_1+E_{11}$ form a basis of $W+\mathbb Z E_{11}$. Indeed the original relation on these modified stars yields $(2-3)E_{11}$, recovering that unit and hence all the stars. The coordinate functionals for the first four members and the negative of the last give a constant integral left inverse for the five-slice pencil.

The left factors of the two modified stars extend to an integral basis, since one is the first unit and the other has last coordinates 5 and 7. For the right factors the corresponding coordinates are 11 and 13. Fixed unimodular row and column operations therefore turn $D(t)$ into a matrix with just the two entries $1,t$ on separate rows and columns, with signs adjusted. This proves the required one-variable two-entry form. At $t=1$ the integral tensor rank is six and every prime-local rank is five. The first two flattening ranks are both three.

The [format comparison](Format.md) proves optimality for the equal-deficit case and gives a smaller asymmetric example. The constant left inverse asserted here concerns the slice flattening. The transformed fixed slices need not be binary.

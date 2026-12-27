# One symmetric trilinear form for special orthogonal comparison

Work over $k=\mathbb F_3$. Write $O_0$ for ordinary diagram comparison with one designated based vertex $X$ carrying a named nonsingular symmetric form $B$ that must be preserved, and with positive determinant required on $X$. Other vertices can be unrestricted. Include linear and bilinear maps and vector pins as usual. A negative request on a positive-dimensional vertex is converted by a reflected target frame.

**Theorem.** The following are polynomial-time equivalent under deterministic Turing reductions.

1. $O_0$ on diagrams.
2. Single-map special orthogonal isometry of symmetric trilinear forms on even-dimensional dot-product spaces.
3. Three-tensor comparison with a special orthogonal map in the first slot and general linear maps in the other two.
4. Three-tensor comparison with three independent special orthogonal maps.

For the forward direction from 1, the very same symmetric trilinear pair works in 2, 3 and 4, by a single many-one transformation. All ordered slots have the same even dimension and the tensor is concise. The independent ordinary general linear actions on the other slots cannot change the answer relative to the first orthogonal action. The construction preserves both sign possibilities individually, including emptiness. This is about symmetric trilinear tables, not their evaluated cubic polynomials in characteristic three.

Conversely 2 and 3 are diagrams by duality and evaluation. For 4 impose the three metrics in the diagram. The nonempty attainable sign set is an affine binary subspace of dimension at most three. Zero belongs to it exactly when every nonempty product can take sign $+1$, by affine separation. An empty set fails every test. Ask the seven questions on orthogonal direct sums of the selected vertices, with inclusions marked. Forms in these reductions can be the standard ones. The computation does not simply replace three simultaneous constraints by the three separate coordinate tests.

## A metric data space

Test dimensions and the determinant classes of the two designated forms, rejecting mismatches. A fixed negative instance can be a zero table against a nonzero table. Use named vertices, adding a fixed scalar vertex to represent scalar-valued arrows. Replace the designated pairing by the metric construction below. Replace other constraints by trilinear forms on named spaces using dual spaces with evaluation, and filling unused arguments with a fixed scalar. More explicitly one can store a linear arrow by $\lambda(Ax)$, a bilinear one by $\lambda(B(x,y))$, and a pin by $\lambda(v)$. Arguments of a shorter expression are supplemented by one or two scalar arguments multiplying the expression.

Use a metric direct sum $D$ of the following blocks.

* For each vertex $Y$, including $X$, take an even number of copies of the hyperbolic space $Y\oplus Y^*$ with pairing $\lambda(y')+\lambda'(y)$. Use at least four copies and enough for a separate copy per argument occurrence in the data.
* Take three additional copies of $(X,B)$. They will be linked to the first half of its hyperbolic space.
* Use a family of at least three copies of a unit scalar line for filler arguments. One may add another family of three copies of a scalar line of metric $-1$ if needed. Each scalar family has a dedicated triple of distinct copies on which the product of the three arguments is specified. Use fresh copies for all other occurrences. These scalar blocks can also realize the fixed scalar vertex, with no hyperbolic copies needed for it.

Choose the negative scalar family exactly when necessary to give $D$ square determinant. The hyperbolic contributions are squares by even repetition. Add unit scalar copies to make $\dim D$ even and prime to three. These choices are the same on both sides.

We want to impose a list of self-adjoint operators on $D$. They will be encoded inside one trilinear form. Include the following:

* The orthogonal projection to each individual block, and the operators interchanging any two copies in one family and zero elsewhere.
* For each hyperbolic family, between two copies use the projection to $Y$ in the forward direction and its metric adjoint in the reverse, zero on other blocks. This forces preservation of both halves.
* From one copy of $(X,B)$ to its hyperbolic family include the injection onto the first half with its adjoint in the reverse direction.

The operators and their target partners are defined using the indicated frames and metrics. An isometry intertwining the list acts by a common map on each family. On hyperbolic families it must therefore act by $g_Y\oplus g_Y^{-t}$, and on the additional copies of $X$ by the prescribed isometric $g_X$. Intertwining the reverse adjoints is automatic from isometry and the forward equation. Scalar family maps are fixed to one by their product triples. The trilinear data on separate triples of blocks then give exactly the original comparisons. Inserting arguments from prescribed halves uses the canonical projections. Encode each expression on its three distinct blocks and extend by symmetry to every ordering, zero on other block triples. Denote the resulting symmetric trilinear table on $D$ by $T_D$. It has zero metric contraction since no term repeats a block. The determinant of a permitted map on $D$ is $\det(g_X)^3=\det g_X$.

## Encoding the operators and recovering them by contraction

Adjoin a dot-product space $M$ with basis $e_1,\ldots,e_s$, where $s\ge8$ is even and large enough. On $D$ put $L_1=I$ and assign the listed operators to the other indices, padding by zeros. Add a multiple of the identity to each $L_i$, $i\ge2$, so that
$$
d_i=-\operatorname{tr} L_i-[i=2]\ne0 .
$$
This is possible since $\dim D$ is prime to three. The traces agree on corresponding blocks by construction, so use the same shifts on both sides. Intertwining and all commutators are unchanged.

On $M\perp D$ define a symmetric trilinear form $T$. On $D$ use $T_D$. Put
$$
T(e_i,u,v)=\langle L_i u,v\rangle\quad(u,v\in D),
\qquad T(M,M,D)=0 .
$$
On $M$ the nonzero rules up to permutations are
$$
T(e_1,e_i,e_{i+1})=1\ (1\le i<s),\qquad
T(e_j,e_j,e_j)=d_j ,
$$
where $d_1=1-\dim D$ is interpreted in $k$ and may vanish. Unspecified entries vanish. There is no symmetrization by averaging.

Use the metric to define multiplication by $\langle xy,z\rangle=T(x,y,z)$. The metric trace vector, the dual of $x\mapsto\operatorname{tr}(y\mapsto xy)$, is exactly $e_1$. On $D$ the trace vanishes by the block rule. On $e_i$ one gets $\operatorname{tr}L_i+d_i+[i=2]$. Hence any simultaneous isometry must carry $e_1$ to its counterpart. Multiplication by $e_1$ on $M$ is the path adjacency matrix plus $d_1$ in the first diagonal position. Successive multiplication starting from $e_1$ thus recovers every $e_i$ by subtracting earlier terms. The isometry fixes the marker frames, carries $D$ onto its partner and intertwines the list. Conversely all original comparisons extend in this manner, with the same sign.

The first slice $T(e_1,-,-)$ is nonsingular. Its data block is the metric of $D$ and its marker block has determinant $(-1)^{s/2}$ by the path recurrence. This gives conciseness. The ambient metric has even dimension and square determinant. To return to dot product, diagonalize and convert pairs of negative entries by the sum and difference basis. Choose the two changes of frame to have determinant one by a final coordinate reflection if necessary. This preserves the requested sign.

## Why independent slots do not add solutions

We prove that the centroid of $T$ is scalar. Let $C$ satisfy
$$
T(Cx,y,z)=T(x,Cy,z)=T(x,y,Cz).
$$
For inputs in $M$ write $Cx=Ax+Px$ in $M\oplus D$. With two marker inputs and one data input the first two equalities give
$$
L_j P e_i=L_i P e_j .
$$
Thus $P e_i=L_i P e_1$. Every commutator of listed operators kills $P e_1$. The common kernel is zero: the commutator of the projection to one block with an interchange of that block and a copy is invertible on their sum and zero elsewhere. Every block has a copy. Therefore $P=0$.

The restriction $A$ is in the centroid of the marker table. For $i\ge2$ choose a consecutive pair $j,j+1$ in $\{2,\ldots,s\}$ with $j+1$ at distance greater than one from $i$ and both different from $i$. Comparing $T(Ae_i,e_j,e_{j+1})$ with $T(e_i,Ae_j,e_{j+1})$ shows that the first coordinate of $Ae_i$ vanishes. Within the span of $e_2,\ldots,e_s$ the table is diagonal with all $d_i$ nonzero. Using the repeated arguments $e_j,e_j$ gives that $Ae_i$ is a multiple of $e_i$ there. Write $Ae_1=a e_1+v$ with $v$ in that span. Comparing on $(e_1,e_i,e_{i+1})$ for $2\le i<s$ shows that all these multiples are $a$. Comparing on $(e_1,e_i,e_i)$ for $i\ge2$ now gives $d_i v_i=0$. Thus $Ce_1=a e_1$, and nonsingularity of the first slice implies $C=aI$ on the entire space.

If $T'(f x,g y,h z)=T(x,y,z)$, swapping the first two slots shows that $f^{-1}g$ has equal actions in those two slots. By symmetry it has equal actions in all three, hence is scalar. The same holds for $f^{-1}h$. Therefore $T'(f x,f y,f z)=cT(x,y,z)$ for $c=\pm1$. Replacing $f$ by $cf$ removes the multiplier, keeps the isometry condition when present and leaves the determinant unchanged in even dimension. Conversely a simultaneous special orthogonal isometry always gives a positive triple. This proves the equivalence.

The argument identifies several formulations of the orthogonal intermediate problem. It leaves open whether they reduce to ordinary TI or already suffice for unrestricted special-linear tensor isomorphism.

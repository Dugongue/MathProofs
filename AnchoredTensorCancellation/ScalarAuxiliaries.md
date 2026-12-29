# Reducing arbitrary auxiliary tensors to matrices

Let $A,B$ be finite rectangular matrices over an arbitrary field $K$, with positive sizes and no zero row or column. Write
$$
 T(M)=\sum_{i,j} M_{ij}\, e_i\otimes e_i\otimes f_j\otimes f_j .
$$
The four legs are labelled, products $\boxtimes$ group corresponding legs, and tensor equivalence allows independent invertible changes on the four legs. Matrix equivalence allows independent permutations and nonzero scalings on rows and columns. Use $a(U),b(U)$ for row and column counts.

**Theorem 1.** Suppose that for nonzero four-leg tensors $C,D$ we have
$$
 T(A)\boxtimes C\simeq T(B)\boxtimes D.
$$
Then there exist nonempty matrices $U,V$ without zero rows or columns such that
$$
 A\otimes U \simeq_{\rm mon} B\otimes V,
$$
and
$$
 a(U)\le\min(c_1,c_2),\quad b(U)\le\min(c_3,c_4),\qquad
 a(V)\le\min(d_1,d_2),\quad b(V)\le\min(d_3,d_4).
$$
Here $c_i,d_i$ are the minimal supporting dimensions of $C,D$ in leg $i$. Conversely such a matrix comparison is implemented by $T(U),T(V)$.

Thus all eight dimensions can be weakly decreased simultaneously when replacing arbitrary auxiliaries by duplicated matrices. Disconnected supports are allowed. For connected matrices this gives the [exact residual dimensions](ExactDimensions.md) by unique factorization. In Section 5 we give an exact polynomial replacement for the disconnected case, where removing common factors can involve negative coefficients.

## 1. Paired arrays

We use the intrinsic paired arrays and expanded labels of [All matrices](AllMatrices.md), Section 3, and the [selection lemma](ExactDimensions.md), Section 2. We recall precisely the properties needed.

An array $E$ has two spaces per row label, two per column label and a four-leg tensor in the corresponding spaces at each entry. A comparison permutes rows and columns and applies invertible maps shared at each label. For a scalar matrix $M$ the array $M[E]$ pairs the two row sets and the two column sets with entries $M_{ij}E_{uv}$.

On minimal tensor spaces, decompose each pair of legs using the primitive central idempotents of the algebra of operators on one leg matching operators on the other throughout the contraction image of that pair. Use opposite multiplication on the second operator. This gives an intrinsic array on each side, with no isolated labels and with comparisons induced by tensor equivalence. Choose one leg of each pair to count, in the same order on both sides. For a common multiple $L$ of the dimensions encountered, a label having dimension $d$ in its counted leg is expanded to $d$ labels, each taking paired identity factor of size $L/d$ on that pair. The operation preserves comparisons. On $T(M)\boxtimes C$ it gives $M[E]$ up to comparison, with $E$ the expanded array of $C$. This holds even when proportional matrix rows have collapsed, since $s$ proportional rows produce a paired identity factor of size $s$ and the expansion of a dimension $sd$ restores all individual copies. The proof for columns is identical.

The leg dimensions of the original comparison imply $a(A)c_i=a(B)d_i$ for $i=1,2$, by flattening ranks. Thus a smaller one of $c_1,c_2$ occurs in the same leg as a smaller one of $d_1,d_2$. The same applies to the last pair. Use these smaller legs as the counted dimensions. We obtain
$$
 A[E]\simeq B[F]
$$
where $E,F$ have precisely the desired upper bounds as their respective row and column counts. It remains to extract scalar matrices compatibly with all connected components.

## 2. Canonical slices of the support

Collapse labels having identical neighborhoods in the bipartite support. The **quotient support** is thin, meaning that no two vertices on one side have the same neighborhood. Every quotient edge represents a full rectangle of nonzero entries. Quotient supports multiply by pairing rows and pairing columns and requiring edges in both coordinates. This follows by projection of nonempty product neighborhoods. Products of connected bipartite supports are connected in this convention, as rows can be connected through common columns by moving one coordinate at a time.

For a connected thin support choose a decomposition into nontrivial prime supports under this product, discarding singleton edge factors. We need the following precise property. For each base edge and each subset of prime coordinates, vary the row vertices in those coordinates through their entire sets while keeping all remaining coordinates at the base row. Do the same for columns at the base column. Every support isomorphism takes these two slices to the corresponding two slices for a permutation of the prime coordinates.

Here is a proof to include the assertion about isomorphisms. All factors are connected and thin by projection. Prime decompositions exist by descent on sizes. On rows define
$$
 w(x,y)=\frac{|N(x)\cap N(y)|}{\sqrt{|N(x)|\,|N(y)|}} .
$$
Join distinct vertices of positive weight if no third vertex $z$ satisfies $w(x,z)w(z,y)\ge w(x,y)$. The resulting graph is connected since any deleted positive pair has a replacement by two pairs of strictly higher weight. Products become Cartesian graph products because weights multiply, a pair changing multiple coordinates has an intermediate witness and witnesses on single-coordinate pairs lift and project. Do the same for columns.

Each coordinate slice is convex for shortest paths. Its image in any other presentation is a product of projections because shortest paths can change coordinates in any order. If one coordinate varies in a projected slice, its slice through the common base varies back in the first coordinate. Indeed start a shortest path in the first slice by changing the second coordinate.

Now take the row and column slices of one source prime. The restricted support is the whole prime, and its image is a product of the corresponding target restrictions. Those restrictions have no isolated labels, and every coordinate varying on either side contributes a nonunit. Thus just one target coordinate varies. By reciprocity and the reverse argument the whole prime slices coincide. Every source prime has a different matched target prime, and conversely. For slices varying several coordinates, the same result follows by repeated convex hull. Indeed the slice varying several coordinates is exactly the smallest convex set containing their individual slices through the given base, by the product-of-projections property. This proves the required assertion in both row and column graphs.

For arrays, a restriction to a slice always retains all individual labels over a selected quotient vertex. The quotient support of such a restriction is exactly the product of the varying prime supports, as the frozen coordinates all lie on base edges.

## 3. Scalar matrices selected from a connected array

Fix a connected array $E$ and a base edge of its quotient support. Fix also a nonzero reference tensor $Z$ at one individual entry of that base rectangle. Use the following test on any slice of Section 2.

Select nonempty subsets of the individual labels at each retained quotient vertex. Require shared invertible maps at the chosen labels to take every selected nonzero entry to a nonzero multiple of $Z$. Further require the selection to attain on **every** quotient edge the largest possible area of a rectangle that can be so identified on that edge alone. Call the selection optimal. For a single quotient edge an optimal selection always exists with the chosen reference. Enlarging a slice adds constraints, so simultaneous attainment on all its edges must be checked as a single condition.

On an optimal selection record the scalar matrix of multiples with zeros in the original zero positions. Its support is connected and its class is intrinsic. Indeed two choices of maps give changes $(R_i\otimes H_j)Z=c_{ij}Z$ on all nonzero positions. Two rows sharing a column yield
$$
 (R_iR_{i'}^{-1}\otimes 1)Z=(c_{ij}/c_{i'j}) Z.
$$
The ratios telescope along paths. From a base row one obtains row scalars $u_i$ for which $c_{ij}/u_i$ depends only on $j$. Thus the matrix changes by row and column scalings. An invertible local change of reference, including replacing the reference by a nonzero multiple, gives exactly the same possibilities.

For fixed base edge and reference entry use all inclusion-maximal subsets of the prime coordinates admitting an optimal selection, and all optimal selections there. Take the union of the recorded scalar classes over all base edges and reference entries. Denote the resulting finite nonempty set by $\mathcal R(E)$. Finiteness uses independence from the identifying maps. Section 2 makes this an invariant under array comparison. Every member has at most as many rows and columns as $E$.

For every connected scalar matrix $M$ we claim the exact identity
$$
 \mathcal R(M[E])=\{[M\otimes Q]:[Q]\in\mathcal R(E)\}.
$$
Use the product of the two prime presentations for the quotient support, and fix a base edge and reference entry on each factor. The resulting reference is the auxiliary reference times a nonzero scalar. A slice of the product is $M'[E']$ for the corresponding two slices. The scalar matrix $M'$ is connected.

The selection lemma gives that $M'[E']$ admits an optimal selection exactly when $E'$ does, and every such selection consists of all scalar labels times an optimal selection of $E'$. To recall the proof, on any quotient edge the maximum area is multiplied by the product of the corresponding scalar class sizes, by projecting an admissible rectangle onto the auxiliary labels and conversely including all scalar copies. At equality all copies are necessarily present. If two scalar quotient rows share a column, the two projected sets chosen at a fixed auxiliary row can be united while retaining the common maps at a neighboring column. Maximal area forces the two row sets to be identical. Connectedness propagates this across all scalar rows, and likewise for columns. Taking one fixed nonzero scalar entry now recovers a simultaneous solution in $E'$. Copying that solution throughout gives precisely the scalar product $M'\otimes Q$ up to matrix equivalence.

Consequently maximality of the subset of coordinates includes **all** scalar prime coordinates and exactly a maximal subset on the auxiliary side. The scalar slice is then the whole $M$, even if its quotient has no prime coordinates. This proves the claimed identity.

## 4. Simultaneous choices and proof of Theorem 1

Let $A_i,B_j$ be the connected scalar components and $E_k,F_l$ the connected array components of Section 1. The comparison matches the components $A_i[E_k]$ with the components $B_j[F_l]$, with repetitions. On connected scalar matrices use their prime multiplicity vectors from [unique Kronecker factorization](ConnectedFactorization.md). These determine their classes and add under products.

Take any fixed lexicographic order on the finitely many coordinates occurring in the vectors of these scalar components and the finite sets $\mathcal R(E_k),\mathcal R(F_l)$. For every $k$ let $U_k$ have least vector in $\mathcal R(E_k)$ and similarly choose $V_l$ for $F_l$. Translation by a fixed vector preserves this order. Thus whenever components are matched, equality of their sets in Section 3 gives
$$
 A_i\otimes U_k\simeq_{\rm mon} B_j\otimes V_l .
$$
These choices are independent of the matched partner. This is essential since one auxiliary component may participate in many different comparisons.

Take the block diagonal rectangular sums $U=\bigoplus_k U_k$, $V=\bigoplus_l V_l$. The component match gives $A\otimes U\simeq_{\rm mon} B\otimes V$, and summing the bounds on the label counts proves the dimension assertions of Theorem 1.

## 5. The exact disconnected criterion

Use one variable $x_P$ per connected matrix prime appearing in the components of $A,B$. Write $F_A$ for the sum of the monomials of those components, with exponents given by their prime multiplicities and with repetitions. Use $F_B$ likewise. Thus a singleton edge contributes the constant monomial and repeated components contribute integer coefficients. The polynomials are complete invariants of these matrix classes and products multiply.

Let $g$ be the greatest common divisor of $F_A,F_B$ in the integer polynomial ring including their integer contents. Choose its sign positive on the positive orthant, which is possible because the two polynomials have no zero there. Set
$$
 f=F_A/g,\qquad h=F_B/g,
 \qquad \mathbf a=(a(P))_P,\quad \mathbf b=(b(P))_P .
$$
For a polynomial $Z$ write
$$
 d(Z)=(Z(\mathbf a),Z(\mathbf a),Z(\mathbf b),Z(\mathbf b)).
$$

**Theorem 2.** Given eight upper bounds on the dimensions of two auxiliary tensors, an exact comparison as in Theorem 1 is possible within the bounds if and only if there exists a nonzero integer polynomial $W$ in the indicated variables such that

* $hW$ and $fW$ have nonnegative coefficients,
* $d(hW)$ fits the four bounds on the left and $d(fW)$ fits those on the right.

Indeed Theorem 1 produces scalar auxiliaries. Any additional prime variables in their polynomials may be set to one, preserving the product identity and only decreasing the dimensions. This replaces the corresponding prime factors by scalar units. We now have $fF_U=hF_V$, so unique factorization over the integers gives $F_U=hW$, $F_V=fW$. Conversely any nonzero polynomial with nonnegative integer coefficients is realized by the indicated block diagonal sum of Kronecker products. Its dimensions are given by the two evaluations, proving the criterion.

If $f,h$ already have nonnegative coefficients, $W=1$ attains all eight minima simultaneously. Indeed $W(\mathbf a),W(\mathbf b)$ must be positive integers. This includes the connected case. With signed coefficients, this lower estimate can be far from attainable.

**Example.** Let $P$ be the two-by-two matrix with ones except for one zero. It is connected and prime, since a nontrivial factorization would require a full column times a full row. For $m\ge1$ take
$$
 F_A=1+x^{3m},\qquad F_B=1+x^m,\qquad x=x_P .
$$
Then $f=1-x^m+x^{2m}$ and $h=1$. A feasible $W$ has nonnegative coefficients. If its least exponent is $j$, the coefficient of $x^{j+m}$ in $fW$ forces $W_{j+m}\ge W_j\ge1$. Thus $W(2)\ge 1+2^m$, attained by $W=1+x^m$. Both auxiliary tensors must therefore have legs at least as large as the full opposite matrix dimensions, namely $1+2^m$ on the left and $1+2^{3m}$ on the right. This is an exponential loss over the numerical estimate obtained by cancelling the polynomial greatest common divisor alone.

## Context

This informal argument uses the product viewpoint of the anonymous [weighted sample classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean) and the earlier paired array comparison. The reduction retains upper bounds on all auxiliary dimensions. It does not identify a given auxiliary tensor up to local equivalence with its selected scalar matrix.

# Exact auxiliary dimensions for connected duplicated matrices

Let $A,B$ be nonempty rectangular matrices over any field $K$, each with connected bipartite graph of nonzero entries. Matrix equivalence permits row and column permutations and independent nonzero scalings on each row and column. By [unique Kronecker factorization](ConnectedFactorization.md) we may write, up to this equivalence,
$$
 A=L\otimes A_0,\qquad B=L\otimes B_0,
$$
where $L$ consists of all common prime factors with their minimum multiplicities. A product without factors is the one-by-one unit. Write $a(M),b(M)$ for the numbers of rows and columns.

For a matrix $M$ put
$$
 T(M)=\sum M_{ij}\,e_i\otimes e_i\otimes f_j\otimes f_j .
$$
Products $\boxtimes$ group corresponding legs. Tensor equivalence allows arbitrary independent invertible changes on the four labelled legs.

**Theorem.** Suppose for nonzero four-leg tensors $C,D$ we have
$$
 T(A)\boxtimes C\simeq T(B)\boxtimes D .
$$
Then the four leg dimensions of $C$ are componentwise at least
$$
 \big(a(B_0),a(B_0),b(B_0),b(B_0)\big),
$$
and the four of $D$ are at least
$$
 \big(a(A_0),a(A_0),b(A_0),b(A_0)\big).
$$
The bounds also hold for minimal supporting dimensions. All eight minima are attained at once by $C=T(B_0)$ and $D=T(A_0)$.

The lower bounds allow different, arbitrary auxiliary tensors. In particular a comparison between powers costs exactly the dimensions given by subtraction of the common prime multiplicities at those powers. The proof must account for the possibility that part of a scalar factor is identified with part of a second scalar factor while the rest is mixed into an auxiliary tensor.

## 1. Quotient supports and arrays

Identify row labels with identical support, and similarly for columns. The resulting bipartite graph is the **quotient support**. Each edge represents a full rectangle, where full means without zero entries. Products pair rows with rows and columns with columns, with edges required in both coordinates. Quotient supports multiply because neighborhoods are products of nonempty sets.

An array below has two vector spaces at each row and two at each column and a four-leg tensor at each entry in those spaces. Its support records the nonzero tensors. Array comparisons permute rows and columns and use invertible maps on the spaces at each label, shared at all its incident edges. For a scalar matrix $M$ and an array $E$ write $M[E]$ for the array with individual labels $(i,u),(j,v)$ and entries $M_{ij}E_{uv}$.

We recall the reduction in [All matrices](AllMatrices.md), Section 3. Pass to minimal leg spaces by taking flattening images. This commutes with grouped products. On a pair of legs $U,V$ let $W$ be the image of contraction on the other two. The primitive central idempotents in
$$
 \{(P,Q)\in\operatorname{End}(U)\times\operatorname{End}(V)^{\rm op}:
    (P\otimes1)w=(1\otimes Q)w\text{ for all }w\in W\}
$$
decompose $U,V$ into matched spaces. Applying this to both pairs gives an intrinsic array. Tensor equivalence induces array comparison. To expand its labels choose the same positive multiple $d$ of all first-space dimensions for the pairs on both sides. A pair of first dimension $e$ gives $e$ labels each enlarged by tensoring with the paired identity of size $d/e$. Array comparisons extend to expanded arrays.

As proved in the cited section, this gives a comparison of $A[E]$ with $B[F]$, where $E,F$ are the expanded arrays of $C,D$. Briefly, the intrinsic row labels before expansion are pairs of a proportionality class of matrix rows and an intrinsic auxiliary row. If the class has size $s$, its repeated labels give an identity factor of size $s$ after normalizing proportionality. This follows by testing the paired equation on each matrix column. Blocks between independent rows vanish and within one class the paired algebra becomes a matrix algebra with the same center. Expansion replaces first dimension $se$ by $se$ copies and enlarges by $d/(se)$. Combining with the identity factor of size $s$ thus restores the individual matrix labels times the expanded auxiliary labels. Columns behave identically.

Consequently the numbers of rows and columns of $E$ are the first and third minimal leg dimensions of $C$, and similarly for $F,D$. By reversing the choices within the two pairs the same argument uses the second and fourth dimensions. It suffices to bound the label counts for any such array comparison.

We can work on any matched pair of connected components. Each is the corresponding connected scalar support times one component of the auxiliary support. Indeed products of connected supports are connected, by moving through rows with a shared column one coordinate at a time. This replacement can only reduce the available auxiliary label counts. We continue to write $E,F$ for these components and $X,Y$ for their quotient supports.

## 2. Selecting scalar entries coherently

Fix a nonzero reference tensor $Z$. Choose subsets of the individual labels at every quotient vertex of an array. Call the selection admissible if the entries on the chosen labels over every quotient edge can be taken to nonzero multiples of $Z$ by invertible maps shared at each chosen label. Require nonempty choices at every quotient vertex.

Consider also each quotient edge separately. Its maximum is the largest area, measured by the product of the two label counts, of a rectangle admissible on that edge alone. If no such rectangle exists take zero. Call a selection optimal if it is admissible globally and attains the individual maximum at every quotient edge. For a full array there is just one edge, so an optimal selection exists whenever any entry can be identified with $Z$.

The scalar matrix of an admissible selection is well defined up to row and column scalings. In fact comparing two identifications gives transformations $(R_i\otimes H_j) Z=c_{ij} Z$ on all selected nonzero entries. For two rows meeting at $j$,
$$
 (R_iR_{i'}^{-1}\otimes1)Z=(c_{ij}/c_{i'j}) Z .
$$
Composing along a path gives a ratio depending only on the endpoints, since the operators telescope and $Z$ is nonzero. Relative to a base row in each component this gives scalars $u_i$ with $c_{ij}/u_i$ depending only on $j$.

**Selection lemma.** Let $M$ be a connected scalar matrix and $E$ an array with no isolated labels. The optimal selections of $M[E]$ are exactly all labels of $M$ times an optimal selection of $E$. The resulting scalar matrices are equivalent to $M\otimes Q$, where $Q$ is the corresponding selected scalar matrix of $E$. Such a $Q$ has the quotient support of $E$, and at most as many rows and columns as $E$.

Indeed take quotient edges $xy$ in $M$ and $uv$ in $E$. The maximum area over their product equals the maximum over $uv$ times the two class sizes at $x,y$. Projection of any admissible rectangle to auxiliary labels preserves admissibility, by taking one occurrence of each projected label and ignoring the scalar coefficients. Conversely all scalar copies can be included by repeating maps. In an optimal selection every label over $x,u$ is therefore chosen as all scalar copies of some subset $S_{x,u}$ of the labels over $u$. Likewise one has subsets $T_{y,v}$ on columns.

Fix $u$ and a neighbor $v$. If $x,x'$ share a neighbor $y$, the rectangle
$$
 (S_{x,u}\cup S_{x',u})\times T_{y,v}
$$
is admissible in $E$. Indeed choose one occurrence for the column labels at $y,v$, and maps for each row label from either occurrence at $x,u$ or $x',u$. All these choices apply to the same entries of $E$, up to nonzero scalars. As both original rectangles already maximize the area, the two sets of rows must coincide. Connectedness of $M$ gives independence of $x$, and reversing roles gives independence of $y$. Take one fixed nonzero matrix entry of $M$ and restrict to those two scalar labels throughout. This gives a global admissible identification of the selected auxiliary array, optimal by the area formula. Conversely copying such an identification works everywhere. The scalar assertion follows from independence up to row and column scalings. Taking nonempty subsets over every vertex preserves the entire quotient support.

In particular if $M[E]$ compares to $N[F]$ with $F$ full, choose $Z$ to be an entry of $F$. An optimal selection exists on the right and transports to the left. We obtain
$$
 M\otimes Q\simeq_{\rm mon} N\otimes R,
$$
where $R$ is full. The isomorphism on quotient supports is the original one since no quotient vertex has been discarded. The same conclusion holds if $F$ merely has an optimal selection for the chosen reference.

## 3. Comparing nonfull prime coordinates

Write
$$
 A=U\otimes\bigotimes_i A_i,\qquad B=V\otimes\bigotimes_j B_j
$$
up to monomial equivalence, where $U,V$ collect the full prime factors and $A_i,B_j$ are the nonfull primes. Their quotient supports are nontrivial. We use their Cartesian row and column graphs from [Thin supports](ThinSupports.md), Section 1, on the quotient supports only. These graphs use no weights from the matrix entries. On either side of a quotient support put
$$
 w(x,y)=|N(x)\cap N(y)|/\sqrt{|N(x)|\,|N(y)|}.
$$
Join distinct vertices of positive weight when there is no third vertex $z$ with $w(x,z)w(z,y)\ge w(x,y)$. Connectedness follows by replacing a deleted positive pair by two pairs of strictly higher weights. Products become Cartesian since a pair changing at least two coordinates admits an intermediate witness and a single-coordinate witness lifts and projects.

The array comparison gives Cartesian presentations with coordinates $A_i,X$ on one side and $B_j,Y$ on the other. Choose a base edge and its image. Take all slices through these bases. A coordinate slice is convex, containing every shortest path between its vertices. Its image is therefore a product of projections, since shortest paths can change coordinates in any order. Call two opposite coordinates incident if the row slice of one varies in the other row coordinate, or the analogous column variation holds. This is reciprocal. Starting a shortest path within a slice by changing the opposite coordinate first gives an edge common to both slices.

**Claim.** Every incidence between $A_i$ and $B_j$ gives a match of these primes, with no other incidence for either coordinate. Moreover their full rectangles at the corresponding base edges are monomially equivalent.

Take the row and column slices of $B_j$ simultaneously, retaining all individual labels in each quotient vertex. This restriction on the target is $B_j$ paired with a full auxiliary array, since the frozen scalar and auxiliary coordinates lie on base edges. On the source both slices are products of projections. Thus the source restriction consists of a product of restricted scalar matrices paired with a restricted auxiliary array. Each restricted factor has connected support and no isolated labels by projection of paths. Every varying scalar coordinate contributes a nonfull scalar factor. In fact the restriction on the target has distinct neighborhoods at the level of its retained quotient vertices, since $B_j$ varies over its entire quotient. If a varying source projection became full, at least two retained quotient vertices on one side would have identical neighborhoods in that restriction, a contradiction.

Use the selection lemma. The scalar product on the source, times the selected auxiliary matrix, equals $B_j$ times a full matrix up to monomial equivalence. By unique factorization there is room for just one nonfull prime on the source. Because of the incidence, the restricted $A_i$ already contributes one. No other scalar coordinate varies. Nor can the auxiliary coordinate vary, since that would make the selected auxiliary matrix nonfull by the same neighborhood argument and preservation of all quotient vertices.

Reverse the reasoning with $A_i$. Each prime slice is now carried entirely into the other, and they coincide. Applying the selection lemma to these whole slices gives $A_i\otimes P\simeq_{\rm mon}B_j\otimes Q$ with $P,Q$ full. Unique factorization gives $A_i\simeq_{\rm mon}B_j$ and $P\simeq_{\rm mon}Q$. Since the selected comparison respects the original quotient map, restricting it to the base edge gives the same comparison between the two full base rectangles times $P,Q$. Cancelling these full factors proves the last assertion.

## 4. Taking the two remaining slices together

Freeze the matched coordinates at their base edges. Denote by $A_*,B_*$ the products of the remaining nonfull scalar primes on their respective sides. Denote by $K_A,K_B$ the products of the full base rectangles of the matched primes. Thus $K_A\simeq_{\rm mon}K_B$.

We describe a single restriction of the comparison in which the varying quotient coordinates of $A_*$ go to $Y$ and those of $B_*$ come from $X$. The point is that both sets of variations can be retained simultaneously.

Work first in the row graph. Vary all $A_*$ coordinates and keep every other coordinate at its base. The image lies in the $Y$ slice. To verify this for a whole product slice, note that opposite edges in a simple four-cycle of a Cartesian graph always change the same coordinate. Either all changes are in one coordinate or the two varying coordinates alternate. Thus a fixed edge of a coordinate graph placed at any values of the other coordinates has images changing the same target coordinate, by moving along paths in the other coordinates one edge at a time. The incidence assertion through the base therefore holds throughout the product. The image of the $A_*$ slice gives a subset $Y'$ of the $Y$ vertices. Conversely varying all $B_*$ coordinates at base gives a subset $X'$ in the source $X$ slice.

The subproduct of all $A_*$ row coordinates with $X'$ now maps exactly onto all $B_*$ row coordinates with $Y'$, with the two roles interchanged. To see the precise map, hold $X$ at any vertex of $X'$ and vary the $A_*$ coordinates. Only $Y$ can change, so the $B_*$ coordinates are the ones given by that vertex of $X'$ at base. Holding $A_*$ fixed and varying within $X'$ changes only $B_*$, by the same opposite-edge argument applied to paths in $X'$. This subset is connected because it is the image of a connected slice. Hence the $Y$ coordinate is exactly the one given by $A_*$ at base. The two bijections on the base slices prove the assertion. Singleton slices cause no change.

Apply the identical argument to columns. Restrict to these subsets, restoring all labels over each selected quotient vertex. Denote the resulting auxiliary restrictions by $E',F'$. Their quotient supports identify with those of $B_*,A_*$ respectively, as one sees by restricting to the corresponding base slices. In particular they are connected. With full factors included the comparison takes the form
$$
 (U\otimes K_A\otimes A_*)[E']
 \ \simeq\
 (V\otimes K_B\otimes B_*)[F'] .
$$
Its map on quotient vertices swaps the two varying roles just described. We have made no assumption that the bijections within each individual vertex split into products.

## 5. Completing the dimension bound

In the last comparison restrict only $A_*$ to its base edge on quotient vertices. This restricts $F'$ to the corresponding base edge, a full auxiliary array. Choose a nonzero tensor in that auxiliary rectangle as $Z$. There is an optimal selection on this restricted target, since a maximum rectangle there can be copied across all scalar labels. Its transport to the restricted source is optimal. By the selection lemma, $E'$ itself therefore has an optimal selection for $Z$.

Restore the entire comparison of Section 4. Copy the optimal selection of $E'$ across all scalar labels, obtaining an optimal selection of the entire source. Transport it to the target and use the selection lemma again. With $Q,R$ the selected scalar matrices of $E',F'$, respectively, this gives
$$
 U\otimes K_A\otimes A_*\otimes Q
 \simeq_{\rm mon}
 V\otimes K_B\otimes B_*\otimes R.
$$
All matrices here are connected. The two $K$ factors are equivalent, and the matched prime lists removed on the two sides were equal. Consequently unique factorization shows $B_0$ divides $Q$ and $A_0$ divides $R$ up to matrix equivalence. This also handles any common primes left unmatched in the particular comparison. Equivalently one can cancel the $K$ factors and restore the original matched primes to obtain $A\otimes Q\simeq_{\rm mon}B\otimes R$.

The row and column counts of $Q$ are bounded above by the original counts of $E$, and those of $R$ by the counts of $F$. They are bounded below by the corresponding dimensions of $B_0,A_0$, respectively. Section 1 now gives the theorem, since all choices of which leg to count within each pair were available. For attainment, adjoining the opposite residual matrices gives identical factor lists.

## Scope

This is an informal proof. The multiplicity comparison extends [the subexponential auxiliary result](Subexponential.md) in the connected case. The use of joint selections and independent products is also related to the anonymous [weighted sample comparison framework](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). Here the lower bounds concern invertible tensor equivalences. We do not claim the same bounds for unrestricted local linear maps or one-way degeneration.

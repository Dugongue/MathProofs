# Removing all support conditions in catalytic cancellation of duplicated matrices

Let $K$ be any field and write
$$
 T(A)=\sum_{i,j} A_{ij}\, e_i\otimes e_i\otimes f_j\otimes f_j .
$$
All four legs are labelled. Tensor equivalence uses arbitrary independent invertible linear maps on them, and $\boxtimes$ groups corresponding legs. Monomial equivalence of matrices uses row and column permutations and independent nonzero scalar multipliers on rows and columns.

**Theorem.** For any finite rectangular matrices $A,B$ of positive sizes, any nonzero finite-dimensional four-leg tensor $C$, and any integer $s\ge1$,
$$
 T(A)^{\boxtimes s}\boxtimes C \simeq T(B)^{\boxtimes s}\boxtimes C
 \quad\Longleftrightarrow\quad
 A\text{ and }B\text{ are monomially equivalent}.
$$

Thus support repetitions, disconnected supports and torsion weights can occur together. We prove the theorem by first separating the information in full submatrices from that in the pattern of their incidence.

Equivalence requires equal dimensions in each leg and hence equal matrix sizes. Zero matrices are immediate. The smallest leg spaces supporting a tensor are its individual flattening images, which multiply under $\boxtimes$. For $T(A)$ the first pair uses precisely the nonzero rows and the second the nonzero columns. Thus the numbers of zero rows and columns on the two sides match. Remove them and pass also to minimal leg spaces for $C$. Throughout the proof all matrices now have no zero row or column. The converse follows by permuting both copies of each label and scaling one copy.

## 1. Cancelling a full scalar factor

Call a matrix **full** if it has no zero entry. The *quotient support* of a matrix is its bipartite support graph with rows having identical neighborhoods identified, and likewise for columns. Each quotient edge represents a full rectangle. Products of matrices use the Kronecker convention, so quotient supports multiply by pairing rows, pairing columns and requiring edges in both factors. This follows by projecting product neighborhoods. For a full matrix the quotient support is one edge.

**Lemma 1.** If $P$ is full and $A\otimes P$ and $B\otimes P$ are monomially equivalent, then $A$ and $B$ are monomially equivalent.

The given comparison induces an isomorphism of quotient supports. Identify them by this isomorphism, with vertex sets $X,Y$ and edges $R$. Write $I_x,J_y$ for the row and column label sets over each vertex. The corresponding cardinalities for $A,B$ agree by cancelling the sizes of $P$.

Fix positive lengths $r_x$. Choose ordered lists of $r_x$ rows in each $I_x$, repetitions allowed. For $y\in Y$ put
$$
 U_y=\{(x,a):xy\in R,\ 1\le a\le r_x\},\qquad
 G_y=(K^\times)^{U_y}/K^\times .
$$
The quotient removes a common scalar. Record the empirical probability $p_y$ on $G_y$ of the columns $j\in J_y$, restricted to the indicated row lists. The entire tuple of laws is taken modulo **coherent translations**. These are the restrictions to every $U_y$ of a single choice of nonzero multipliers on the row positions $(x,a)$, acting by multiplication in $G_y$. Summing the record classes over the row lists gives a finite formal sum $S(A)$ invariant under monomial equivalence preserving the named quotient vertices.

Multiply record classes by coordinatewise convolution of the laws. This is well defined because coherent translations form a subgroup. For the matrix $R[P]$ putting the same $P$ on every edge of the quotient, independent row choices and independent uniform column labels give
$$
 S(A\otimes P)=S(A)\,S(R[P]).
$$
Here the product of formal sums is distributive. Each record of $R[P]$ has a representative $q$ with the identity in the support of every $q_y$. In fact choose the same column of $P$ over every $y$ and divide all row positions by their entries in this column. Moreover $S(R[P])$ contains the identity record, by choosing the same row of $P$ at all positions.

For a record $p$ put $E(p)=\sum_y\sum_{g\in G_y}p_y(g)^2$. Convolution averages translates and cannot increase $E$. If $E(p*q)=E(p)$ for the above representative $q$, strict convexity forces every translate used at each $y$ to coincide. Since the identity is used, the resulting class is $p$. Thus multiplication by $S(R[P])$ is injective on finite signed sums. Indeed a nonzero coefficient of maximal energy in the input contributes to its own output coefficient with a positive multiplier, and every other nonzero input coefficient is excluded from contributing there.

Consequently $S(A)=S(B)$ for all lengths. By inclusion-exclusion on equalities of positions within each row list, the sums for injective lists agree. Imposing equalities uses the record for the shorter lists, repeating coordinates in each projective vector. Repeated coherent multipliers remain coherent, so this operation is well defined. Taking all rows once in each class, matching a record supplies a permutation of the rows and a single family of row scalings under which the projective column multisets agree in each $J_y$. Their sizes were already equal. Column permutations and scalings give the lemma.

For later use we also need uniqueness of equal positive roots for full matrices under monomial equivalence. This follows from [the full-column theorem](AnchoredColumns.md) with the one-dimensional catalyst.

## 2. A full array of auxiliary tensors

In this section a *full array* $E$ has a finite nonempty set of row labels $u$ with pairs of row spaces, similarly column labels $v$, and a nonzero four-leg tensor $E_{uv}$ in the spaces at each pair of labels. Write $A[E]$ for the array with rows $(i,u)$, columns $(j,v)$ and entries $A_{ij}E_{uv}$. Its quotient support is that of $A$. A comparison of arrays permutes rows and columns and acts by a pair of invertible maps shared over each row, and likewise over each column.

Call connected matrices $A,B$ *stably equivalent* here when there are full scalar matrices $P,Q$ such that $A\otimes P$ and $B\otimes Q$ are monomially equivalent. Connectedness means connectedness of the bipartite support. This is an equivalence relation compatible with Kronecker products. For transitivity, multiply the comparisons by the opposite full factors at their shared middle matrix.

**Lemma 2.** Suppose $A,B$ are connected and $A[E]$ and $B[F]$ compare as arrays for full arrays $E,F$, which may differ. Then $A,B$ are stably equivalent.

Fix a reference tensor $D$ equal to any entry of $E$. On the labels of a full array call a nonempty rectangle admissible if shared invertible maps at its row and column labels carry each entry to a nonzero scalar multiple of $D$. Choose one in $E$ maximizing the number $m$ of entries. Over any quotient edge $xy$ of $A$, the largest admissible rectangle in $A[E]$ has size
$$
 |I_x|\, |J_y|\, m .
$$
In fact any admissible rectangle projects to an admissible rectangle of $E$, by choosing one occurrence of each projected label and ignoring nonzero scalar factors. Conversely all copies of a maximizing rectangle work. At equality the rectangle must include every copy of each projected label over that edge.

Choose the same maximizing rectangle of $E$ over every edge, with the same maps copied at every occurrence. This gives subsets of labels at each quotient vertex and one global family of maps. Its transport to $B[F]$ maximizes the rectangle size on every quotient edge, since these maxima are intrinsic. In particular $F$ admits at least one rectangle. By the preceding argument the selected labels over each vertex of $B$ consist of all copies of a subset of the labels of $F$. Denote those subsets by $U_x,V_y$.

These subsets are constant on each side. Indeed pick one occurrence for every selected label at each quotient vertex, with its maps. If $x,x'$ share $y$, the union $(U_x\cup U_{x'})\times V_y$ is admissible in $F$. Use the common maps at $y$ and for each label in the union use a row map from one of its occurrences. Both individual rectangles have maximum size in $F$, forcing $U_x=U_{x'}$. The column assertion follows in the same way, and connectedness propagates both.

We can therefore also choose fresh identifications on the target, copying one solution for that common rectangle in $F$. Changing the maps in any such simultaneous identification changes the resulting scalar matrix only by row and column scalings. Indeed if the changes on the reference spaces satisfy
$$
 (R_i\otimes H_j) D=c_{ij}D
$$
on the nonzero entries, rows $i,i'$ sharing $j$ satisfy
$$
 (R_iR_{i'}^{-1}\otimes 1)D=(c_{ij}/c_{i'j})D .
$$
The operators telescope on paths, so fixing a base row defines path-independent row scalars $u_i$ with $u_i/u_{i'}=c_{ij}/c_{i'j}$. Thus $c_{ij}/u_i$ depends only on $j$. The same reasoning works component by component. The two scalar matrices obtained by the copied identifications are $A\otimes P$ and $B\otimes Q$, for the full scalar matrices of the two rectangles. They are monomially equivalent, proving Lemma 2.

## 3. Intrinsic arrays of tensors

We recall the [paired algebra](AnchoredColumns.md) to specify exactly how arbitrary catalysts enter. For the first two leg spaces $U,V$ of a tensor on minimal spaces, let $W\subset U\otimes V$ be the image of contraction on the last two. Use the algebra
$$
 \{(L,H)\in\operatorname{End}(U)\times\operatorname{End}(V)^{\rm op}:
 (L\otimes1)w=(1\otimes H)w\text{ for all }w\in W\}.
$$
Its projections are faithful by minimality. The primitive central idempotents split both legs into matched spaces. Mismatched blocks vanish by the displayed equation. Use the same construction on the last pair. The tensor is thus an array, possibly sparse, with paired spaces at the row and column labels. Equivalence induces an array comparison since the paired algebras are conjugated. There are no isolated labels.

For the tensor $T(A)\boxtimes C$, normalize proportional rows of $A$ to agree and do likewise for columns. On the first pair, testing the matching equation between row labels $i,k$ gives
$$
 A_{kj}(L_{ik}\otimes1)w=A_{ij}(1\otimes H_{ki})w
$$
for all $j$ and all $w$ in the first contraction image of $C$. Distinct proportionality classes force both maps to vanish by independence and minimality. Within a class the equations give a matrix algebra over the paired algebra of $C$, with the transpose on the opposite factor. The center is unchanged within this class. Similarly for columns.

Thus rows of the intrinsic array are pairs of a proportionality class of size $a$ and a catalyst row $u$. Their spaces are the catalyst row spaces enlarged on both legs by a factor $a$. The array entry includes the paired identity $I_a=\sum_{l=1}^a e_l\otimes e_l$ on those factors, and similarly $I_b$ for a column class of size $b$. The remaining tensor is the catalyst entry times the normalized scalar. In particular the quotient support is the product of the quotient support of $A$ with the quotient support of the catalyst array.

For use in Lemma 2 we expand the labels of an intrinsic array as follows. Choose a common positive multiple $L$ of the first-leg dimensions of all row and column pairs on both sides. Replace each row of first-leg dimension $d$ by $d$ identical labels, each carrying its two spaces enlarged by $L/d$ with the paired identity $I_{L/d}$. Do likewise for columns. An array comparison induces a comparison of these arrays by repetition and tensoring maps with identities.

On $T(A)\boxtimes C$ this operation produces exactly the individual labels of $A$ paired with the expanded catalyst labels, up to scalar normalizations and reordering. Indeed $ad$ copies are $a$ sets of $d$ copies, and $I_a$ with $I_{L/(ad)}$ gives $I_{L/d}$ under lexicographic identifications. Here $d$ is the original catalyst pair's first-leg dimension. Every such $d$ divides $L$. The column proof is the same. This expansion only supplies invariants in the forward direction. We do not infer equivalence of unexpanded tensors from an expanded comparison.

## 4. Stable factorization

The following elementary facts about quotient supports were proved in [Thin supports and subexponential auxiliary dimensions](ThinSupports.md), Section 1. On either side of a connected quotient support, join two distinct vertices if their weight
$$
 w(x,y)=\frac{|N(x)\cap N(y)|}{\sqrt{|N(x)|\,|N(y)|}}
$$
is positive and no third vertex $z$ has $w(x,z)w(z,y)\ge w(x,y)$. The resulting graph is connected. Indeed replacing a deleted positive pair gives two strictly larger weights. This construction converts products of quotient supports to Cartesian products. Weights multiply and changing two coordinates at once admits an intermediate witness. On a single changing coordinate a witness projects to a witness since the other factors are at most one and are strictly smaller away from the diagonal.

For two Cartesian presentations of the same connected graph fix a base vertex. A coordinate slice through it is convex, meaning it contains every shortest path between its points. Hence in the other presentation the slice is a product of its projections, since shortest paths can change coordinates in any order. A source slice varies in a target coordinate exactly when that target slice varies in the source coordinate. To see this, start a shortest path in the source slice by changing that target coordinate first. Its first edge lies in both slices.

On connected matrices up to stable equivalence the unit class consists of the full matrices, since the quotient support is invariant. Products remain connected by moving among rows with common neighbors one coordinate at a time. Define a prime class to be a nonunit with no decomposition into two nonunits. Every class factors into primes by descent on the product of the two quotient vertex counts, which is multiplicative and exceeds one on nonunits.

**Lemma 3.** These prime multiplicities are unique.

We give the argument for a slightly more general comparison. On either side take a product of scalar matrices representing prime classes, paired with an auxiliary array of connected support, with scalar entries multiplying the array entries as in Lemma 2 but allowing the auxiliary array to have zeros. Suppose the resulting arrays compare. Take a base edge in the quotient support and its image. Regard the auxiliary quotient on each side as one additional coordinate.

Say a source coordinate touches a target coordinate if either its row slice or its column slice through this base edge varies in that target coordinate. Touching is reciprocal by the graph facts above. A coordinate with $a$ quotient rows and $b$ quotient columns touches at most $\log_2(ab)$ coordinates on the other side, because its slices are products of projections and every varying projection has at least two elements.

Take a source prime avoiding the target auxiliary coordinate. Vary its row and column coordinates separately and take the subarray on these two slices, retaining **all** labels in each quotient vertex. On the source this gives the prime matrix paired with a full array. All frozen scalar coordinates contribute full rectangles over their base edges, and the frozen auxiliary quotient edge also represents a full rectangle. On the target the two slices are products of projections and the auxiliary quotient coordinate is fixed. Thus we get the product of the restricted target scalar matrices on the varying coordinates, paired with another full array. These restricted matrices have no isolated labels. Moreover their quotient supports are exactly the corresponding restricted graphs. Indeed any two quotient labels made indistinguishable by the restriction would give equal neighborhoods on the whole target slice, contrary to thinness of the source quotient slice, whose varying coordinate is unrestricted. This argument concerns the quotient vertices before restoring their internal labels.

Lemma 2 now identifies the two scalar matrices up to stable equivalence. Each varying coordinate contributes a nonunit. By primality there is exactly one such coordinate. If the target prime reached this way also avoids the source auxiliary coordinate, the same argument in reverse shows its slices vary in the source prime alone. The corresponding slices then contain each other, so the entire prime classes match.

For two factorizations of the same stable class, take the auxiliary arrays to be the full scalar factors in the definition of stable equivalence. A monomial equivalence gives an array comparison using one-dimensional spaces. Neither auxiliary quotient has varying coordinates, so the preceding matching is exhaustive. This proves uniqueness.

## 5. Connected cancellation

Assume first $A,B$ and the intrinsic array of $C$ are connected. Suppose the tensor equivalence holds at exponent $s$. Applying the same comparison to successive groups of $s$ copies with the same catalyst gives it at all positive multiples $n$ of $s$.

Choose scalar representatives of prime factorizations of the stable classes of $A$ and $B$, and call their respective products $A',B'$, using the scalar unit for an empty product. There are full matrices $P,Q,R,S$ with
$$
 A\otimes P\simeq_{\rm mon} A'\otimes Q,\qquad
 B\otimes R\simeq_{\rm mon} B'\otimes S .
$$
At exponent $n$ adjoin the common duplicated full matrix $(P\otimes R)^{\otimes n}$ to the comparison. Implement the monomial equivalences. The left side now consists of the primes of $(A')^{\otimes n}$ with auxiliary tensor $T((Q\otimes R)^{\otimes n})\boxtimes C$, and likewise on the right with $B'$ and $T((P\otimes S)^{\otimes n})\boxtimes C$. Crucially, each auxiliary **quotient support** is still precisely that of $C$.

Section 3 gives a comparison of expanded arrays of the form used in Lemma 3. Their auxiliary quotient sizes are bounded independently of $n$. Thus only boundedly many scalar prime coordinates on each side touch the opposite auxiliary coordinate. Each of those touches boundedly many coordinates in turn, since the list of prime representatives is fixed. All other primes pair by the argument of Lemma 3. As every multiplicity is $n$ times a fixed integer, the two stable factorizations agree. In particular $A,B$ are stably equivalent.

We recover the missing full scalar factor separately. Write $k(A)$ for the number of quotient edges, and
$$
 J(A)=\bigotimes_{e} A_e
$$
for the Kronecker product of the full rectangles over them. A monomial equivalence respects these data up to monomial equivalence of $J$. In particular
$$
 k(A\otimes B)=k(A)k(B),\qquad
 J(A\otimes B)\simeq_{\rm mon}
 J(A)^{\otimes k(B)}\otimes J(B)^{\otimes k(A)} .
$$
For the unexpanded intrinsic array of $C$ write $h$ for its number of quotient edges and $D$ for the grouped tensor product over those edges of the projected tensors, retaining the entire direct sums of spaces at each quotient vertex. This is a nonzero tensor.

Stable equivalence gives $k(A)=k(B)=k$. Go back to the original comparison at $s$ and take the grouped tensor product over all quotient edges of the intrinsic arrays on the two sides. These edge tensors correspond under local maps, since the quotient vertex spaces are carried along by the comparison. On each side the row and column spaces over a given quotient vertex contain every original label in that vertex. The class description in Section 3 thus gives on a quotient edge exactly the duplicated scalar rectangle times the appropriate catalyst projection. Consequently
$$
 T(J(A))^{\boxtimes hs k^{s-1}}\boxtimes D^{\boxtimes k^s}
 \simeq
 T(J(B))^{\boxtimes hs k^{s-1}}\boxtimes D^{\boxtimes k^s}.
$$
The [full-column theorem](AnchoredColumns.md) proves $J(A)\simeq_{\rm mon}J(B)$.

Finally write the stable equivalence as $A\otimes U\simeq_{\rm mon} B\otimes V$ for full $U,V$. Applying $J$ gives
$$
 J(A)\otimes U^{\otimes k}\simeq_{\rm mon}J(B)\otimes V^{\otimes k}.
$$
Cancel the common full matrix by Lemma 1 and use uniqueness of equal positive roots for full matrices. Thus $U\simeq_{\rm mon}V$, and Lemma 1 again gives $A\simeq_{\rm mon}B$. This proves connected cancellation.

## 6. Disconnected supports

Let $\mathcal M$ be the commutative monoid of connected matrices modulo monomial equivalence with product given by Kronecker multiplication. Connected cancellation proves that it is cancellative, by taking $C=T(H)$ for a connected matrix $H$. It also proves equality of equal positive roots, by taking the one-dimensional catalyst. Thus $\mathcal M$ embeds in its torsion-free abelian group of fractions $\Gamma$. Explicitly a fraction of finite order would give two elements with equal positive powers.

The monoid acts by $A\cdot C=T(A)\boxtimes C$ on equivalence classes of nonzero tensors on minimal spaces with connected intrinsic array. The support product rule proves that this action stays in the indicated set. Connected cancellation gives
$$
 A\cdot C=B\cdot C \quad\Longrightarrow\quad A=B
 \quad\text{in }\mathcal M .
$$
Partition the tensor classes by the relation $X\sim Y$ when $P\cdot X=Q\cdot Y$ for some $P,Q\in\mathcal M$. Commutativity gives transitivity. Fix a base class $O$ in one part. For $X$ in that part define
$$
 d(X)=Q/P\in\Gamma\qquad\text{if } P\cdot X=Q\cdot O .
$$
This is independent of the choices by cross multiplication and cancellation at $O$. Moreover $d(A\cdot X)=A\,d(X)$.

The connected components of the intrinsic array give a direct sum decomposition of a tensor on minimal spaces, carried to the corresponding decomposition by equivalence. Each component has its indicated intrinsic array even when taken alone. Indeed the paired contraction images of a direct sum on disjoint leg spaces are direct sums, since one can contract on a single summand. Testing on that summand forces off-summand paired operators to vanish by minimality. The paired algebra is a product of the individual algebras. This also shows that the intrinsic components of $T(A)$ correspond to the ordinary support components of $A$, using Section 3 with the one-dimensional catalyst.

Write $A_i,B_j$ for the connected matrix components and $C_l$ for the connected tensor components of the catalyst, with repetitions. Choose a part as above containing at least one $C_l$. The products of components give the connected components on each side of the original comparison, since products of connected supports in our convention are connected. Taking degrees in this part therefore gives in the integral group ring $\mathbb Z[\Gamma]$
$$
 \left(\sum_i [A_i]\right)^s
 \sum_{l : \,C_l\sim O}[d(C_l)]
 =
 \left(\sum_j [B_j]\right)^s
 \sum_{l : \,C_l\sim O}[d(C_l)] .
$$
Here brackets denote basis elements. The group ring is a domain because any finite calculation uses only a finitely generated torsion-free abelian subgroup, giving a Laurent polynomial ring. The common sum is nonzero. Cancel it, then factor the difference of powers. The complementary factor is nonzero by nonnegativity and nonempty supports. Thus the component multisets agree, proving the theorem.

## Consequences and scope

* Taking a common catalyst and equal positive powers does not identify any additional duplicated matrices, even if their entries have finite multiplicative order.
* The same conclusion holds for one-way complex degeneration under the matching zero-pattern and proportionality-partition hypotheses of [the infinitesimal stabilizer argument](AnchoredColumns.md), Section 6. That dimension computation uses no full column.
* The proof for general supports uses the same catalyst on both sides. The [subexponential auxiliary theorem](ThinSupports.md) still gives a stronger conclusion for thin supports in allowing different auxiliary tensors.

This is an informal proof. The comparison of multiplicities after multiplication is motivated in part by the anonymous [multiset separation argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/RecurrencesAndSeparation/Separation/Part04.lean). The injectivity proofs here are elementary and use no automorphic result.

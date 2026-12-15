# From a rank-one circuit to a concise tensor

Work over an algebraically closed field. By a circuit of $q$ matrices we mean $q$ nonzero matrices spanning dimension $q-1$ whose unique linear dependence up to scale has all coefficients nonzero. We use no assumption on the characteristic. The corner argument and Lemma 1 also work over the reals with Euclidean closure and diagonalization over the reals. The density step there uses perturbations inside real linear spaces.

## Corner lemma

Let $W$ have a basis of $q-1$ matrices in format $b\times c$, where $b+c\le q$ and $q\ge3$. Write $J$ for insertion into the first $b$ rows and last $c$ columns of a square of order $q$. Form a tensor with slices

$$
I_q,\quad J(W_1),\ldots,J(W_{q-1}).
$$

It is concise since its slices are independent and one is invertible. The nonidentity slices multiply pairwise to zero, even with themselves. The projective rank-one section of the slice span is exactly that of $W$, scheme-theoretically. Indeed on a point with nonzero identity coefficient the matrix would be invertible. Near any point with a corner pivot, take an index outside the rows and columns of the corner when $b+c<q$. A minor on the pivot and this diagonal slot forces the identity coefficient to vanish locally. When $b+c=q$, use a diagonal slot whose index differs from both pivot indices. One of the two cross-entries is zero, so the same argument works. It holds in families as long as the given bases stay independent.

**Lemma 1.** If $W$ is spanned by a circuit of $q$ rank-one matrices, the tensor has border rank $q$. Equivalently the corner tuple lies in the closure of simultaneously diagonalizable tuples.

**Proof.** Absorb the dependence coefficients into the left factors. Write $X,Y$ for the $b\times q,c\times q$ arrays of left and right columns, so $XY^{\mathsf T}=0$. We may first suppose they have full row ranks. Indeed their row spaces lie in orthogonal subspaces of dimensions $b,c$, obtained by first extending the row space of $X$ within the annihilator of the rows of $Y$, then extending the latter inside the new annihilator. Vary both arrays within these spaces. Full row ranks hold on a dense open, and the first $q-1$ products stay independent near the original pair. Use fixed linear combinations of these products giving the desired basis at the original point. A closed membership statement on this open passes to the original pair.

Choose an invertible $g$ whose first $b$ rows are $X$ and whose inverse has last $c$ columns $Y^{\mathsf T}$. Extend these last columns to a basis of the kernel of $X$, and precede them by lifts of the standard basis under $X$ to obtain $g^{-1}$. The corner projections of $gE_{ii}g^{-1}$ are precisely the products in the circuit. Take the prescribed linear combinations of the projectors. Conjugate by the diagonal matrix with entries $t^{-1}$ on the first $b$ slots, $t$ on the last $c$ and one elsewhere. Multiply the resulting matrices by $t^2$. Their limits are exactly the embedded corner matrices. Keep the identity unchanged. The tuple is simultaneously diagonalizable for $t\ne0$, giving border rank at most $q$. Conciseness gives equality.

Conversely, on the open set of tensors with invertible first slice, right normalization by its inverse sends the diagonal unit tensor orbit to simultaneously diagonalizable tuples after discarding the first slice. Indeed orbit slices are $U D_i V$ for common invertible $U,V$ and diagonal $D_i$. This proves the converse by continuity. $\square$

For a tuple with identity adjoined, the same equivalence holds for inverse-image ideals in parameter families. The normalization above is a regular map on the open set carrying the reduced border locus into the reduced principal component, the closure of simultaneously diagonalizable tuples. Conversely adjoining the identity carries that component into the border locus. Their composite on tuples is the identity. Both inclusions of pulled-back ideals follow by substitution.

## Isolated points and ideal detection

The projective rank-one section of a space is cut out in its projectivization by the two-rowed minors. Border cactus rank at most $q$ means the closure of tensors in spans of schemes of length at most $q$ on the three-factor Segre. This includes ordinary border rank at most $q$. All border loci are reduced.

**Lemma 2.** Let an affine family have $q$ independent slices. Suppose its relative projective rank-one section is the disjoint union of $q-h$ copies of the base and $h\ge1$ copies of the closed subscheme defined by $I$. Assume the ordinary threshold-$q$ border ideal pulls back into $I$. Then the full inverse-image ideals for both border and border cactus rank are $I$, also after every grouped power $a\ge1$ with threshold $q^a$.

**Proof.** First consider any tensor with $q$ independent slices spanning $W'$. On the border cactus locus of threshold $q$, the homogeneous coordinate ring of the rank-one section, using the linear equations of $W'$ and the two-rowed minors before saturation, has dimension at least $q$ in every positive degree. Indeed for a spanning scheme of length at most $q$ on the three-factor Segre, any matrix linear form vanishing on its first two factors kills every slice by multiplication with the third-factor coordinates. Thus restrictions of matrix linear forms already have dimension at least $q$. Equality with the length follows, and their kernel equals the annihilator of $W'$. Multiply by powers of a form nonvanishing at every support point to obtain the same bound in higher degrees. In each fixed degree these dimension inequalities are closed by minors on the independent-slice charts, so they persist on the closure. For a finite projective section its eventual Hilbert function equals its length. In particular fewer than $q$ reduced points cannot suffice.

Finite reduced sections multiply under grouped products. For two such slice spaces a rank-one array $x_{ik}y_{jl}$ has every fixed-$(k,l)$ block in the first space. With one nonzero column of $y$ fixed, varying a linear combination of columns of $x$ would describe a whole projective line of rank-one points if those columns were not proportional. The same applies to $y$. Contraction now gives a product of points from the two sections. For reducedness normalize both arrays at pivot entries to one over the dual numbers. The first-space pivot block fixes the two pivot columns by reducedness, and the second fixes the pivot rows. Every first-order change of another column against the fixed opposite pivot column lies in the first space. The same no-line argument forces proportionality to the pivot column, and the fixed pivot row makes the change zero. This proves the assertion by induction. In particular away from $V(I)$ the section has length $(q-h)^a<q^a$ at the power.

Powering sends the ordinary border locus into the corresponding ordinary border locus at the power by expansion of simple tensors and closedness of the inverse image. Thus both power ideals pull back into $I$. Let $J_a$ denote the pullback for border cactus rank, the smaller ideal.

At a closed parameter on $V(I)$ the power section has exactly $q^a$ reduced points. In a neighborhood of the corresponding ambient tensor the universal section is finite. A hyperplane missing the fiber still misses nearby fibers by projective closedness, making the projective morphism affine as well. Shrink to an affine neighborhood and choose $q^a$ module generators of the finite algebra lifting a fiber basis. In a presentation by these generators every relation coefficient vanishes at all border cactus points of that neighborhood, because the preceding Hilbert bound forces fiber length at least $q^a$. The coefficients thus belong to the localized ideal of that reduced locus. After pullback over the local parameter ring modulo $J_a$, the section algebra is therefore free of rank $q^a$.

Localize this algebra at the closed point formed using one chosen point over $V(I)$ from the $h$ special copies in every factor. This gives a faithfully flat local extension of the base, since the map is flat and local. Fix all but the first pair of indices at a nonzero pivot of that product. The corresponding block lies in the original one-copy slice space, has a unit pivot and satisfies the rank-one minors. It maps into the chosen special component of the one-copy section, since the closed point does and that component is open and closed. Thus $I$ vanishes in the extension, hence in the base modulo $J_a$. Away from $V(I)$ the pulled-back ideal is locally the unit ideal. This proves $J_a=I$ everywhere. The ordinary border ideal lies between $J_a$ and $I$, proving equality for it too. $\square$

The hypothesis about the special copies also has a local version. The proof uses only the fiber cardinality off the zero locus and the indicated splitting in a neighborhood of each accepted parameter.

## A binary configuration over every field

Use three groups of five coordinates indexed by $\mathbb Z/5$. For each pair $i,j$ take triples

$$
P_{ij}=(i,j,i+j),\qquad N_{ij}=(i,j,i+j+1).
$$

Let $Y$ have the fifty indicator columns $y_f$ of these triples. Let $J$ be diagonal with signs $+1$ on $P$ and $-1$ on $N$. The index sums are modulo five independently of the field.

**The relation.** $YJY^{\mathsf T}=0$ and this is the unique relation up to scalar among the fifty squares. Indeed every pair of coordinates in distinct groups occurs with opposite signs and the diagonal counts balance. A relation forces opposite coefficients at adjacent triples sharing two coordinates. The neighbors of $P_{ij}$ are $N_{ij},N_{i-1,j},N_{i,j-1}$. Contracting the first type of edge gives a connected toroidal grid, proving uniqueness even in characteristic two.

**The section.** The span of the squares has precisely the fifty displayed projective rank-one points, all reduced. A nonzero symmetric rank-one matrix is proportional to a square. Off-diagonal entries within each group vanish, and the sums over the three groups of rows agree. The vector therefore has one nonzero coordinate per group, all equal after scaling. If a missing triple $(a,b,c)$ occurred, delete the three adjacency edges corresponding to its pairs. The remaining graph is connected. Indeed contract the matched pairs except at $(a,b)$. The other deletions are one grid edge in row $a$ and one in column $b$. The intact rows different from $a$ and columns different from $b$ connect all other cells. Neither of those two deletions touches either vertex at $(a,b)$, since the triple is missing. Thus both remaining vertices attach to that grid. Coefficients would still have to alternate everywhere, giving the zero matrix, a contradiction. In a diagonal pivot chart normalized to one, the minors and symmetry express the matrix as a square. In each group the used coordinate is a unit locally, forcing all unused ones zero. The group sums fix the remaining coordinates. This proves reducedness.

**Two dual rows.** For slopes $a,b\in\{1,2,3\}$ write $D(a,b;c)$ for the binary row supported on $P_{i,ai+c}$ and $N_{i,bi+c}$ for all $i$. On each side every coordinate in each group occurs once. Thus $DJY^{\mathsf T}=0$. Take two-row matrices

$$
U=\binom{D(1,1;0)}{D(1,2;0)},\qquad
V=\binom{D(2,1;1)}{D(3,2;1)} .
$$

Against different offsets, equal slopes give no intersection and different slopes give exactly one intersection. Subtracting the negative-side intersection count from the positive one gives $UJV^{\mathsf T}=I_2$ over the integers.


## Lifting a matrix

**Lemma 3.** Let $M$ be a basis element of an original matrix space $A$. Write $M=L R^{\mathsf T}$ with two columns in each factor. Replace this generator by fifty outer products of corresponding columns of

$$
\begin{pmatrix}LU\\Y\end{pmatrix},
\qquad
\begin{pmatrix}RV\\Y\end{pmatrix},
$$

allocating a private block of fifteen rows and fifteen columns. One may lift any subset of the basis this way using different blocks. The resulting generators are independent. The new rank-one section is the old one together with fifty disjoint reduced points per lifted generator. This holds relatively over parameter rings when the generators form a subbundle.

**Proof.** The signed sum gives $M$ in the original block and zeros elsewhere. Conversely the vanishing of a private diagonal block forces the coefficients in it to be proportional to the unique signed relation, killing both mixed blocks. This proves independence and recovers precisely $A$ in the original coordinates. Both mixed blocks are linear functions of their diagonal block since its unique relation kills the mixed blocks. At a rank-one point with a nonzero private diagonal block a diagonal pivot fixes that square by the configuration proof. The other private factors vanish by the zeros between private blocks. The mixed entries fix both original factors. All these identities hold in the local ring. At a point with private diagonal blocks zero the mixed blocks vanish too. Normalize an original pivot to one. The ideal generated by private coordinates in its row and column lies in its square because private diagonal entries are products of those coordinates. Nakayama's lemma gives zero. The remaining equations are exactly the original section. $\square$

## A binary lift for bounded support

For matrices with at most $H$ ones and otherwise zero, take $\ell=5p$ for any prime $p>2H$ different from five. Repeat the configuration with indices modulo $\ell$ in place of five, so there are $2\ell^2$ columns and $3\ell$ private coordinates on each side. The same grid and pivot proofs apply. We give a dual pair with $H$ rows on each side, in which the rows on each side have disjoint supports. This ensures that neither mixing nor repeated row or column indices can produce entries larger than one.

Identify the index group with $\mathbb Z/p\times\mathbb Z/5$ by the Chinese remainder theorem. A choice $j=\pi(i)$ on either sign of triple meets each coordinate exactly once when $\pi$ and $i\mapsto i+\pi(i)$ are permutations. The extra shift by one on the negative side preserves that property. For $0\le h<H$ take row $U_h$ to use on both sides

$$
\pi_h(a,b)=(a+h,b).
$$

Take row $V_h$ on the negative side to use $\pi_{h+H}$ and on the positive side to use

$$
\theta_h(a,b)=(a+h,\ 2b)\ \text{if }a=0,\qquad
\theta_h(a,b)=(a+h,\ b+1)\ \text{otherwise}.
$$

All permutations and their sums with the identity are invertible, first by the first coordinate, then by the second. Each row is therefore orthogonal to $Y$ for the signed pairing. The first coordinates give disjointness between different rows of the same matrix. Between $U_i$ and $V_j$ there is no negative intersection. A positive intersection requires $i=j$ and then exactly $(a,b)=(0,0)$ works. Thus $UJV^{\mathsf T}=I_H$.

Use one column pair of coordinate vectors for each nonzero entry in a binary generator, padding to $H$ pairs with zeros. Every row of $LU$ or $RV$ is a sum of disjoint binary rows. The entire lift is binary, and Lemma 3 applies unchanged with $2\ell^2$ points per block.

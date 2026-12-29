# Exact auxiliary dimensions for flat-spectrum four-party tensors

For every composite $q=ab$ with $a,b\ge 2$ we construct a continuum of complex four-leg tensors of local dimension $q$. Products with the same number of factors have identical singular spectra, flat on their nonzero parts, across every cut. Yet when two products are made equivalent by adjoining auxiliary tensors, **each unmatched factor costs its entire local dimension on every auxiliary leg on the opposite side**. The auxiliaries can be unrelated and need have no imposed structure.

All legs are labelled. Products $\boxtimes$ group corresponding legs. Equivalence $\simeq$ uses separate invertible linear maps on the four legs.

For a phase $\lambda$ define a $q$-by-$q$ matrix with row and column labels in $\{0,\ldots,a-1\}\times\{0,\ldots,b-1\}$ by
$$
 H_\lambda((u,v),(s,t))
 =\zeta_a^{us}\zeta_b^{vt}\lambda^{ut},
 \qquad \zeta_j=\exp(2\pi\mathrm i/j).
$$
For any matrix $M$ put
$$
 \Delta M=\sum_{i,j} M_{ij}\,e_i\otimes e_i\otimes e_j\otimes e_j,
 \qquad T_\lambda=q^{-1}\Delta H_\lambda.
$$

Take either of these parameter sets $\Lambda$.

* Choose a continuum of numbers $\alpha$ linearly independent together with $1$ over $\mathbb Q$ and use $\lambda=\exp(2\pi\mathrm i\alpha)$. Such a family exists by extending $1$ to a basis of $\mathbb R$ over $\mathbb Q$, whose cardinality must be the continuum by counting finite linear combinations.
* For an explicit infinite algebraic family take $\lambda=\zeta_p$ for all primes $p>q$.

For a finitely supported multiplicity vector $m$ on $\Lambda$ with nonnegative integer entries write $T(m)=\boxtimes_\lambda T_\lambda^{\boxtimes m_\lambda}$. The empty product is the scalar unit. Let
$$
 r=\sum_\lambda(m_\lambda-n_\lambda)_+,\qquad
 s=\sum_\lambda(n_\lambda-m_\lambda)_+ .
$$

**Theorem.** For arbitrary nonzero four-leg tensors $C,D$ of finite dimensions, the comparison
$$
 T(m)\boxtimes C \simeq T(n)\boxtimes D
$$
requires every leg of $D$ to have dimension at least $q^r$ and every leg of $C$ to have dimension at least $q^s$. All eight minima are attained simultaneously. The same bounds hold for the dimensions of the minimal supporting spaces on the auxiliary legs.

The theorem holds also before duplication, for the tables $q^{-1}H_\lambda$, with mutual box simulation of the products in place of linear equivalence and arbitrary nonzero complex tables as auxiliaries. In that case the bounds apply to both alphabet sizes of each auxiliary.

## 1. Spectra

Every entry of $H_\lambda$ has modulus one and distinct rows are orthogonal. When $u$ differs, sum over $s$ first. When $u$ agrees and $v$ differs, sum over $t$. Consequently the columns are orthogonal too. Each $T_\lambda$ has unit norm. A single-leg flattening has $q$ nonzero singular values $1/\sqrt q$, by the duplicated indices. The same is true of the cut between the two duplicate pairs, by orthogonality. Each cut splitting both pairs has $q^2$ nonzero singular values $1/q$, since the flattening is diagonal after permutations. Spectra multiply under products.

The smallest possible composite size is sharp for this type of construction. For $q=2,3$, a square matrix with unit-modulus entries and orthogonal rows has only finitely many possibilities up to row and column scalings. Normalize the first row and column to ones. Each remaining row is a list of two or three unit complex numbers starting with one and summing to zero. These are respectively an antipodal pair or the vertices of an equilateral triangle. Thus no infinite family of inequivalent such duplications exists at these smaller sizes.

## 2. Counting rows seen through a quotient

Let $M$ be any finite rectangular complex matrix without zero entries. We identify rows differing by a common scalar as one projective row, and likewise for columns. Fix a subgroup $H\le\mathbb C^\times$. Passing entries to $\mathbb C^\times/H$ gives coarser projective classes of rows and columns, called the projected classes.

Within a projected row class $X$, partition the original projective rows further by declaring two to be related when their entrywise ratio is constant on each projected column class. Constancy here is equality in $\mathbb C^\times$. It is independent of representatives. This is an equivalence relation by multiplication of ratios. Let $b_X$ be the size of its largest part, counting distinct original projective rows. Put
$$
 R_H(M)=\sum_X b_X,\qquad S_H(M)=R_H(M^{\mathsf T}).
$$
Both are at least one and bounded by the number of rows and columns respectively. Row and column permutations and nonzero row and column scalings preserve them.

These counts multiply under Kronecker products. Both the original and the projected row classes of a product are pairs of classes, since a ratio of two product rows is constant exactly when both factor ratios are constant. The same holds for columns. Constancy on a product of projected column classes likewise holds exactly when the individual ratios are constant on their classes, by fixing one coordinate at a time. Hence the parts in the definition are products of parts, so their maximum sizes multiply and the sum factors.

For any subset $P\subseteq\Lambda$ let $H$ be generated by $\zeta_a,\zeta_b$ and the phases outside $P$. Every $\lambda\in P$ has order greater than $q$ in $\mathbb C^\times/H$, by rational independence in the first family and by the prime orders in the second.

For $\lambda\notin P$ there is just one projected class on either side and only proportional rows have constant ratio on the entire column set. Thus $R_H=S_H=1$. For $\lambda\in P$ the projected row classes are exactly the levels of $u$ and the projected column classes the levels of $t$. Indeed the projected table is $[\lambda]^{ut}$ and one can compare at $t=0,1$ or $u=0,1$. Within a level of $u$ the row ratios are $\zeta_b^{(v-v')t}$, constant on every projected column class. All $b$ rows are projectively different, so $R_H=ab=q$. Transposition gives $S_H=q$ as well.

It is important to keep the rows inside a projected class. Counting only the projected classes would give $a$ on the row side and $b$ on the column side, losing the sharp bounds.

Let $M(m)$ be the grouped matrix product of the normalized matrices at multiplicities $m$. Suppose
$$
 M(m)\boxtimes U\quad\text{and}\quad M(n)\boxtimes V
$$
are equal up to row and column permutations and scalings, with $U,V$ arbitrary nowhere zero matrices. Taking $P=\{\lambda:m_\lambda>n_\lambda\}$ gives
$$
 R_H(V)=q^r R_H(U),\qquad S_H(V)=q^r S_H(U).
$$
Thus $V$ has at least $q^r$ rows and as many columns. Reversing sides with the opposite choice of $P$ gives the lower bounds $q^s$ for $U$.

## 3. Extracting a matrix comparison from arbitrary auxiliaries

Each auxiliary leg can first be reduced to its minimal supporting space, the image obtained by contracting the other legs. This is intrinsic and commutes with grouped products by the tensor product rule for flattenings. The matrices $M(m)$ are invertible and their duplications have full single-leg supports.

For the first two legs $X,Y$ of an auxiliary, take the contraction image $W\subseteq X\otimes Y$ from the other pair. Use the algebra
$$
 \mathcal E(W)=\{(P,Q)\in\operatorname{End}(X)\times\operatorname{End}(Y)^{\rm op}
 \mid (P\otimes1)w=(1\otimes Q)w\ \text{for every }w\in W\}.
$$
Both projections are faithful by minimal support. Primitive central idempotents decompose the two spaces into matched pairs. All mismatched components vanish by the defining equality. Do the same on the other pair. The auxiliary is now an array of tensors $C_{xy}$ on row and column blocks, with at most the smaller of the first two leg dimensions many row blocks and similarly for column blocks. Local equivalence conjugates the algebras, hence matches the labels by permutations and applies invertible maps shared across each row and column.

For $\Delta M\boxtimes C$ with $M=M(m)$ the intrinsic labels are exactly $(i,x),(j,y)$ and the entries are $M_{ij}C_{xy}$. In fact the first paired image is the diagonal span tensored with $W$, since the columns of $M$ span. Testing the matching equation on a single diagonal copy forces the off-diagonal blocks of both operators to vanish. They would otherwise give nonzero outputs at disjoint mismatch positions, using full supports of $W$. On each diagonal copy we recover $\mathcal E(W)$ separately. The product of these algebras has the asserted central idempotents. The other pair uses the rows of $M$.

Choose any nonzero block $R$ of $C$ as a reference tensor in its block spaces. Call a rectangle of labels admissible if shared invertible maps on the two legs at each row and on the two legs at each column carry every entry in the rectangle to a nonzero multiple of $R$. The scalar matrix on this rectangle is intrinsic up to row and column scalings. Indeed comparing two identifications gives transformations $(L_i\otimes H_j)R=c_{ij}R$. Changing $i$ to $i'$ acts on the common line by $L_{i'}L_i^{-1}$ in the first pair, with eigenvalue $c_{i'j}/c_{ij}$ independent of $j$. Thus the matrix of ratios $c_{ij}$ factors by rows and columns.

Take one inclusion-maximal admissible rectangle in the product array. Such a rectangle exists because of the reference entry. It consists of **all** matrix letters times an admissible rectangle of the auxiliary array. Indeed projecting onto auxiliary labels preserves admissibility, by taking one representative row and column for each projected label and ignoring nonzero scalars. Conversely all matrix letters can then be included using the same maps, proving the assertion by maximality.

Under the given equivalence this rectangle maps to a maximal admissible rectangle on the other side, for the very same reference $R$. Applying the assertion to both sides gives the comparison in Section 2 with $U,V$ scalar matrices from the two auxiliary rectangles. Their row and column counts are bounded by the corresponding auxiliary block counts. This proves all four leg bounds on each side.

## 4. Box experiments

In a box experiment each site receives a question, selects a subset of its alphabet depending only on that question, and the joint reading is the sum over the selected box. One resource simulates another when it can realize every table of joint readings of the other for the same question sets. The assertion continues to hold if arbitrary merging of sites is allowed.

We recall the reduction to scalar matrices. For a complex matrix take the real coordinate space at each site modulo the kernel of contraction in that slot. These quotient spaces may be identified with the real spans of rows and of columns. The matrix pairing descends to a complex-valued real bilinear form with zero kernels. Record in each space the set of all subset sums of the coordinate images. Under mutual simulation there are real linear isomorphisms taking these sets to one another and preserving the forms. Indeed ask for every subset simultaneously, choosing representatives of the distinct sums. Simulating answers yield maps on these sets preserving joint evaluations. They are injective since the other set spans and the form has zero kernels. The reverse comparison gives bijectivity by cardinality. A real linear relation among the points now transfers by testing against every point on the opposite side, proving linearity.

The convex hull of a subset sum set is the sum of the segments from zero to the generators. Its edge displacements up to sign are obtained by collecting the nonzero generators on each real line, writing them as $a_xv$ in terms of a chosen generator $v$ and taking $(\sum_x |a_x|)v$. This follows since maximizing a linear functional leaves free exactly the segments in its kernel, and one can annihilate a chosen generator line and no other. In dimension one take the entire segment.

Evaluating the form on all pairs of edge displacements gives a nonzero matrix $Z$ since they span. Mutual simulation identifies the resulting matrices up to permutations and local signs. As $M(m)$ has no proportional rows or columns even over the complexes, the matrix for $M(m)\boxtimes C$ is $M(m)\boxtimes Z(C)$ up to those choices. Indeed each nonzero real line of product rows comes from one row of $M(m)$ and one real line of rows of $C$, with the coefficients $a_x$ unchanged. The column argument is the same.

Take one maximal rectangle of nonzero entries and its image under the permutations. Because the main matrices have no zeros, these rectangles consist of all main letters times rectangles of the two auxiliary matrices $Z(C),Z(D)$. Section 2 applies. Each auxiliary has at least as many letters in either site as the number of generator lines there. This proves the alphabet bounds.

## 5. Sharpness and a common catalyst

On the left adjoin the factors in excess on the right, and conversely. The resulting products agree by permutation of factors, which gives local equivalence and preserves all box tests. This attains the bounds simultaneously in both settings.

If the same nonzero tensor is returned, one may reuse it successively on $k$ fresh copies. For box experiments the reuse is valid because simulation persists under products. Give each site the letter of the additional factor along with its question, simulate all the resulting slices jointly, and sum the readings against the fixed entries of that factor. A nonzero surplus would then require unbounded auxiliary dimensions as $k$ grows, so the multiplicity vectors must be identical. For the duplicated tensors at equal total length this also rules out one-way degeneration with any common catalyst, where degeneration means membership in the Zariski closure of the local orbit.

Indeed the orbit dimensions are equal. After reducing to minimal auxiliary supports, the infinitesimal stabilizer equation is that the sum of the four single-leg actions on the tensor vanish. At mismatched row labels $i\ne i'$ and matched column $j$ it gives the sum of two off-diagonal blocks acting on the auxiliary, multiplied respectively by $M_{ij}$ and $M_{i'j}$. Independence of the two rows forces both actions to vanish, hence the blocks vanish by minimality. The same applies at a column mismatch. At matched labels the sum of the four diagonal blocks acting on the auxiliary is multiplied by a nonzero entry of $M$, so the system depends only on the sizes and the auxiliary. In unused spaces maps from used to unused must vanish by full supports and maps out of unused spaces are free. These dimensions agree too. In characteristic zero stabilizer dimensions equal Lie algebra dimensions and proper orbit boundaries have smaller dimension.

## Context and scope

The phase construction at size four and the paired algebra are related to [Weighted cancellation](../StableTensorComparisons/Phases.md), which treats a common catalyst. The row count here retains two equivalence relations at the same time and gives sharp costs for different auxiliaries. The box model uses the anonymous project *gln*, [Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [Classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). This is an informal proof about exact comparisons. No dimension lower bound for degeneration with two different auxiliaries is asserted.

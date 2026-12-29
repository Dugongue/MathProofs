# Catalytic cancellation for duplicated matrices with a full column

Let $K$ be any field. For a nonempty rectangular matrix $M$ put
$$
T(M)=\sum_{i,j} M_{ij}\,e_i\otimes e_i\otimes f_j\otimes f_j.
$$
All four legs are labelled. Products $\boxtimes$ group corresponding legs, and equivalence allows arbitrary invertible linear changes on each leg separately. Monomial equivalence of matrices allows row and column permutations and multiplication of individual rows and columns by nonzero scalars.

**Theorem.** Suppose $M,N$ have no zero rows or columns and $M$ has a column without zeros. For every positive integer $s$ and every nonzero finite-dimensional four-leg tensor $C$ over $K$,
$$
T(M)^{\boxtimes s}\boxtimes C \simeq T(N)^{\boxtimes s}\boxtimes C
\quad\Longleftrightarrow\quad
M,N \text{ are monomially equivalent}.
$$
Transposition gives the same result with a full row. The matrices may be singular, entries may be roots of unity, and proportional rows and columns are allowed.

Over $\mathbb C$, suppose additionally that, after permutations, the two matrices have the same zero pattern, the same partition into proportional rows and the same partition into proportional columns. Then one-way degeneration between these products in either direction already gives the same conclusion. Here degeneration means membership in the Zariski closure of the local group orbit.

## 1. An injective multiplication

For finitely many abelian groups $G_U$ consider records consisting of positive integers $n_U$ and finitely supported probability distributions $p_U$ on $G_U$ with positive mass at the identity. Multiply the integers coordinatewise and convolve the distributions coordinatewise. Extend this multiplication distributively to finite formal sums of records with integer coefficients. Use $[p,n]$ for a basis element.

**Lemma.** Multiplication by any sum with nonnegative coefficients having at least one term with every $p_U=\delta_1$ is injective.

Indeed, define $E(p)=\sum_U\sum_g p_U(g)^2$. Convolution averages translates, so $E(p*q)\le E(p)$. Equality forces all translates used on each coordinate to coincide by strict convexity of the squared Euclidean norm. Since every $q_U$ charges the identity, this implies $p*q=p$.

Take a nonzero signed sum and choose a distribution tuple $p$ occurring at maximal energy. The coefficient of that tuple in the product, keeping integer labels as monomials, is exactly its original coefficient polynomial times the sum of the monomials of the multiplier fixing $p$, with their multiplicities. The latter polynomial is nonzero by hypothesis. These polynomials lie in the integral domain with one variable per coordinate and prime, writing an integer by its prime factorization. Thus their product is nonzero.

In particular sums of the stated kind have unique positive integral roots among sums of the same kind, by factoring the difference of powers. Ordinary convolution of measures on groups with torsion need not have either property.

## 2. Records of a matrix

For $r\ge1$ choose an ordered list of rows $i_1,\ldots,i_r$, allowing repetitions, and an anchor column $h$ nonzero on all those rows. For every nonempty subset $U$ of the positions, take all columns $j$ nonzero on those positions. Record their count $n_U$ and the uniform empirical law $p_U$ of
$$
 \left[\big(M_{i_a j}/M_{i_a h}\big)_{a\in U}\right]
 \quad\text{in }G_U=(K^\times)^U/K^\times
$$
where the quotient removes a common scalar. The anchor supplies the identity. Sum the records over every ordered list and anchor, with multiplicity, to obtain $A_r(M)$. It contains a term with every law concentrated at the identity by repeating a single row. Choices for a Kronecker product split into choices for the factors, so
$$
 A_r(M\otimes N)=A_r(M) A_r(N).
$$

If matrices of the same size have identical $A_r$ for all $r$, and the first has a full column, they are monomially equivalent. First recover the sums restricted to distinct rows by inclusion-exclusion on position equalities. Imposing equalities gives a shorter list with the same anchor. For each subset take its image in the shorter list, repeating coordinates when pulling back the law. This determines the entire record, including all counts.

Now take a list of all rows without repetition and a full anchor in the first matrix. A matching record gives such a list and anchor in the second. Divide rows by their anchor entries. For each $U$ we know the multiset of projective column restrictions from columns whose support contains $U$, by multiplying $p_U$ by $n_U$. In descending order of inclusion subtract restrictions from all already recovered larger supports. This recovers the projective columns on their exact supports. There are no zero columns, so a column permutation and column scalings finish the comparison.

## 3. Intrinsic paired blocks

Restrict a nonzero tensor to its four minimal leg spaces. This operation commutes with grouped products since the individual flattening images tensor. On the first pair of legs $A,B$, let $V\subset A\otimes B$ be the contraction image from the other legs. Form the finite-dimensional algebra
$$
 \mathcal E(V)=\{(P,Q)\in\operatorname{End}(A)\times\operatorname{End}(B)^{\mathrm{op}}
 : (P\otimes1)v=(1\otimes Q)v\ \text{for every }v\in V\}.
$$
The projections are faithful by minimality. Its primitive central idempotents decompose $A$ and $B$ into matched pairs, with zero components on mismatched blocks by the defining equality. Do the same for the last pair. The tensor is now an array $C_{xy}$ of four-leg tensors in paired row and column spaces. Local equivalence permutes the row and column blocks and acts by maps shared at each row or column, since the defining algebras are conjugated. Write $d_x,e_y$ for dimensions of the first leg of row $x$ and the first leg of column $y$.

Normalize proportional rows of $M$ to be equal and likewise proportional columns by monomial equivalence. Write $m_{ij}$ for the reduced matrix on the two sets of classes and $a_i,b_j$ for class sizes. Let $I_t=\sum_{l=1}^t e_l\otimes e_l$ denote a paired identity tensor. For $T(M)\boxtimes C$, the intrinsic rows and columns are exactly $(i,x)$ and $(j,y)$, with dimensions $a_i d_x,b_j e_y$ and array entries
$$
 m_{ij}\,(I_{a_i}\otimes I_{b_j})\boxtimes C_{xy}.
$$

To check this on rows, work first with individual matrix row labels $u,v$. The paired contraction image is the tensor product of the diagonal span of the columns of $M$ with $V$. At output position $(u,v)$ the matching equation reads
$$
 M_{vj}(P_{uv}\otimes1)w=M_{uj}(1\otimes Q_{vu})w
 \qquad(j\ \text{arbitrary},\ w\in V).
$$
For different row classes the coefficient lists are independent, so both operators vanish by full leg supports. Within one class the equation gives an arbitrary pair in $\mathcal E(V)$. With the indicated transpose and opposite multiplication the algebra is therefore $\prod_i\operatorname{Mat}_{a_i}(\mathcal E(V))$. Its center is the product of the original centers, embedded as scalar matrices over those centers. This proves the assertion on rows and the column proof is identical.

## 4. Anchored records of a tensor

Fix one nonzero projected block $D$ of the catalyst in its ambient paired spaces. This same reference tensor will be used on both sides. We describe a test on any paired array as above.

For a row list $x_1,\ldots,x_r$ and anchor column $h$, test whether all anchor entries can be identified with nonzero scalar multiples of $D$ as follows. Choose a common positive integer $L$ divisible by the first-leg dimensions of the involved row and column pairs and the reference pairs. Enlarge every pair of first-leg dimension $d$ by tensoring it with $I_{L/d}$, including the corresponding pairs of $D$. Thus first-leg dimensions are all $L$. Require invertible maps on the two legs of each enlarged row position and on the two legs of the enlarged anchor column to the corresponding enlarged reference spaces. Row maps may differ at repeated positions. The anchor column maps are shared across positions. Require that the resulting anchor entries are $\alpha_a D_L$ with all $\alpha_a\ne0$, where $D_L$ is the enlarged reference block. Existence for some $L$ suffices. A solution extends to any multiple of $L$ by tensoring with identities and regrouping.

For a successful anchor and each nonempty $U$, admit a column $y$ if the anchor test has a solution that simultaneously takes entries of $y$ on $U$ to $\beta_a D_L$ with nonzero scalars using the same row maps and one pair of maps for $y$. The second column position may use its own maps even when $y=h$. Record the class
$$
 [(\beta_a/\alpha_a)_{a\in U}]\in G_U .
$$
It is independent of choices. Pass two solutions to a common multiple of their sizes. Their differences on target spaces give row transformations $R_a$ and column transformations $H,Y$ such that $(R_a\otimes H)D_L$ and $(R_a\otimes Y)D_L$ equal $D_L$ times the respective scalar changes on anchor and second column. Hence $1\otimes YH^{-1}$ acts on $D_L$ by their ratio, the same for every $a\in U$. This proves independence, including when the two solutions started with different enlargements. Taking identical maps for the anchor itself supplies the identity class.

Count each admitted column with multiplicity $e_y$, take the resulting total $n_U$ and empirical probability $p_U$, and sum the records over successful lists and anchors with multiplicity $e_h\prod_a d_{x_a}$. Call the result $B_r(C;D)$ when applied to the catalyst. This construction uses only intrinsic data up to the permitted equivalences. Moreover this sum contains a term with every distribution concentrated at the identity. Repeat the row of $D$ and choose its column as anchor. For any admitted column a solution can use identical row maps throughout by copying the maps at one position in $U$. Its ratios are then constant on $U$.

## 5. Factorization and conclusion

The construction gives the exact identity
$$
 B_r(T(M)\boxtimes C;D)= A_r(M)\, B_r(C;D).
$$
Indeed in the paired array from Section 3, enlargement of a row with first dimension $a_i d_x$ multiplies the original identity factor $I_{a_i}$ by $I_{L/(a_i d_x)}$, giving $I_{L/d_x}$ up to the fixed regrouping. The column assertion is identical. One can always pass to a multiple satisfying the additional divisibilities. Thus testing a product entry amounts to testing its catalyst entry together with nonvanishing of the matrix scalar. An admitted column has the product of the two ratio classes. Multiplicities split since $a_i d_x$ counts $a_i$ individual row choices with weight $d_x$, and similarly for every column, including the anchor. All column choices used for a distribution are counted individually, without simultaneous choices of maps for different second columns.

Equivalence in the theorem therefore yields
$$
 A_r(M)^s B_r(C;D)=A_r(N)^s B_r(C;D).
$$
Section 1 cancels the last factor and the equal powers. Leg dimensions imply equal matrix sizes. Section 2 now gives monomial equivalence. Conversely row and column permutations on both copies and scalings on one copy of each pair implement monomial equivalence, proving both directions.

## 6. Degeneration

Under the extra assumptions the orbit dimensions agree. To see this first compress unused catalyst leg dimensions. Normalize equal row and column classes as in Section 3. For the infinitesimal stabilizer, a mismatch of row labels $u\ne v$ gives precisely the off-diagonal equation displayed in Section 3 with a minus sign on the right, using the two relevant infinitesimal maps. It is obtained by projecting the full infinitesimal equation onto those labels and a matched column $j,j$, then contracting the catalyst on its column pair. The system on this mismatch is independent of all nonzero entries after normalization, since the two lists are either equal or independent. Column mismatches work in the same way. Double mismatches receive no first-order term. On matched labels $u,u,j,j$ the equation is the sum of the four diagonal block actions on the catalyst, multiplied by $M_{uj}$. Hence it depends only on support.

These arguments persist at every equal power because two nonzero pure tensors are proportional precisely when their corresponding factors are proportional. Unused dimensions contribute equally on both sides, since blocks from used to unused spaces vanish by full supports and columns on unused spaces are free. In characteristic zero the Lie algebra dimension equals the stabilizer dimension. Proper orbit boundaries have strictly smaller dimension. This establishes the degeneration assertion.

## Sources and scope

This is an informal proof. The paired blocks and four-entry tests are related to the earlier [order-four Hadamard comparison](../TensorProductRigidity/AllPhases.md). Here the common anchor allows every subset of an ordered row list to be tested, and amplification retains proportional labels. The injective multiplier viewpoint is inspired by the anonymous [multiset separation argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/RecurrencesAndSeparation/Separation/Part04.lean) and its [precise hypotheses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/RecurrencesAndSeparation/LinearIndependence.lean). The energy proof here supplies injectivity directly and uses no automorphic assertion. The theorem makes no claim about unrestricted tensor cancellation or arbitrary one-way restrictions.

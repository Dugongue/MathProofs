# Real Hadamard decomposition from projective incidence

## 1. The decision problem

Given a rational matrix $M$ and positive integers $k,l$, are there real matrices $A,B$ of respective ranks $k,l$ with $M=A\odot B$, where $\odot$ denotes entrywise product?

**Theorem.** This problem is $\exists\mathbf R$-complete under deterministic polynomial many-one reductions. The same holds for upper bounds on the ranks. Hardness holds simultaneously with the following restrictions.

* $k=3$, with $l$ variable.
* The input has $3l$ rows, has full row rank, and contains the identity as a column submatrix.
* Every column has at most three ones and all remaining entries are zero.

The same result holds for every fixed $k\ge3$ with $kl$ rows and for equal variable ranks $k=l$ with $k^2$ rows in place of $3l$.

This addresses [Schaefer, Cardinal and Miltzow, A-Open9](https://arxiv.org/pdf/2407.18006#page=85) on the problem of [Ciaperoni, Gionis and Mannila](https://doi.org/10.1007/s10618-024-01033-y). The [Reduction Research entry](https://codingthrust.github.io/problem-reductions/open-questions/hadamard-decomposition.html) records a separate candidate 3-SAT reduction. The full-rank identity block and the simple-sum criterion in §§2–3 below are also used in that construction. Its proof describes hardness with one width two and explicitly leaves real existential completeness outside its conclusion. The result here uses one width three or two equal widths. For the source theorem see [Kim, de Mesmay and Miltzow](https://arxiv.org/abs/2301.03221) on real matroid realizability.

For membership, upper bounds can be imposed by factor matrices of the indicated inner dimension after capping ranks by the matrix dimensions. Exact ranks require also full column and row ranks of those factors, imposed by one-sided inverse equations. Impossible exact ranks are rejected. These systems and the entrywise product equations have polynomial size.

## 2. What full row rank forces

Let $V=\mathbf R^{kl}$ and regard the columns of $M$ as vectors in $V$. Suppose they span $V$ and contain all its standard basis vectors. Call a vector of $\mathbf R^k\otimes\mathbf R^l$ simple if it is a product of two vectors, including possibly zero.

The required decomposition exists if and only if there is a linear isomorphism
$$
 F:V\longrightarrow \mathbf R^k\otimes\mathbf R^l
$$
taking the columns of $M$ to simple vectors and taking the standard coordinate covectors of $V$ by precomposition with $F^{-1}$ to simple covectors.

Indeed factor matrices of ranks at most $k,l$ into row covectors and column vectors in the respective spaces. Tensor the two row covectors at each row and the two column vectors at each column. This gives a factorization $M=CD$ with $C$ square of size $kl$. Since $M$ has full row rank, $C$ is invertible. Taking $F=C^{-1}$ proves necessity. Conversely split the simple vectors and simple covectors into their two factors and pair those factors separately to produce $A$ and $B$. Their ranks attain both bounds because
$$
 kl=\operatorname{rank} M\le\operatorname{rank} A\cdot\operatorname{rank} B\le kl.
$$
The middle inequality follows from the same tensoring argument with minimal factorizations.

## 3. Enforcing blocks in the first factor

Write $V=\bigoplus_{i=1}^l V_i$ with standard coordinate blocks of dimension $k$. Include all standard basis vectors and the sum of every distinct pair of basis vectors inside each block as columns of $M$. Their images force each block into one of two forms:
$$
 \text{I}\quad F_i(x)=W_i x\otimes a_i,\qquad
 \text{II}\quad F_i(x)=b_i\otimes Z_i x.
$$
Here $F_i$ is the restriction of $F$ to block $i$, $W_i$ is invertible, $Z_i$ injective, and $a_i,b_i$ nonzero. To see this, two independent simple vectors have simple sum exactly when they have proportional factors on one side. Otherwise bases beginning with the two respective pairs of factors display a rank-two matrix. Fix the first two basis images. If they have independent first factors and a common second line, every further image must share that second line, since its first factor cannot be parallel to both. The reverse case interchanges the roles. Injectivity supplies the stated ranks.

The rest of the construction forces type I throughout, allowing a global swap in the equal-width case. For an all-type-I isomorphism, the $a_i$ form a basis by directness. Consequently for different blocks and nonzero $x,y$,
$$
 F_i(x)+F_j(y)\ \text{is simple}
 \quad\Longleftrightarrow\quad W_i x,\ W_j y\ \text{are proportional}. \tag{1}
$$
Conversely for any invertible $W_i$ we may choose the $a_i$ to be the standard basis. Then the inverse-dual condition of §2 is automatic. Indeed the coordinate covector at position $s$ in block $i$ becomes $e_s^* W_i^{-1}\otimes e_i^*$.

## 4. Encoding a matroid

Use the $\exists\mathbf R$-complete problem of realizability of an explicitly presented rank-three matroid over the reals. Delete loops and retain one representative of each parallel class. This preserves realizability by restoring zero vectors and repeated vectors, respectively. The resulting matroid is simple of rank three, so any pair is independent. Write its points as $1,\ldots,n$. All independent sets are specified by the pair condition and the list of independent triples, with no set of size more than three independent.

Allocate one block for every unordered pair and every unordered triple of points. Call their total $D$. In addition allocate $M_0=D+n+4$ marker blocks, one distinguished for each point and the rest dummy. Put $l=M_0+D$. Use $k=3$ for the first result and $k=l$ for the second. In a block write $e_s$ for the $s$th local standard vector. To **link** two vectors in different blocks means to append their sum as a column, requiring its image to be simple. In addition to the columns in §3, use the following.

1. In all pairs of marker blocks link corresponding $e_2$ and corresponding $e_3$. The register of point $i$ is $e_1$ in its distinguished marker block.
2. In each pair block link $e_1,e_2$ to the registers of the two points in a fixed order. Link $e_3$ to $e_3$ of a fixed marker.
3. Order each triple and link its first two registers to $e_1,e_2$ of its triple block. Link the third register to $e_3$ if the triple is independent and to $e_1+e_2$ if dependent.
4. In the equal-width case link each $e_s$, $4\le s\le k$, across every two blocks at corresponding positions.

These are binary columns with at most three ones. The construction has polynomial size, including in dense encoding.

### Orienting the blocks

First let $k=3$. Two distinct blocks of opposite types cannot have links aligning two independent vectors on the type I side with two nonzero vectors on the type II side. Indeed, if the type I block is $i$ and the type II block is $j$, we have $a_i\notin\operatorname{im}Z_j$ by directness. Every such link forces the type I image in the first factor to be parallel to the single line of $b_j$, impossible for two independent vectors.

The marker blocks therefore all have the same type. If they were all II and the $b_i$ lay on one line, their independent images would require $3M_0$ dimensions inside a space of dimension $l$, impossible. Otherwise, partition markers by the line of $b_i$. Between different classes the $e_2$ links force parallel second factors. Comparison with a marker outside a class shows that this holds also within each class. All $M_0$ images of $e_2$ then lie in a space of dimension three, contrary to injectivity. Thus all markers have type I.

The $e_3$ marker lines in the first factor now agree by (1). Every point register gives a first-factor line different from this common line by invertibility within its own block. A pair block of type II would force both a point register and this common line to be parallel to its own first factor, again impossible by directness against each marker block. All pair blocks are therefore of type I and force all point lines pairwise distinct. A triple block of type II would force its first two point lines to coincide, proving that all triple blocks are also of type I.

When $k=l$ the orientation argument is shorter. A type I and a type II block would intersect in the line of $b_j\otimes a_i$ because both maps onto their variable factors are surjective. Directness rules this out. A global factor swap converts the all-type-II case into type I. Swapping preserves both simplicity conditions of §2.

### Recovering the points

For $k=3$ take the point lines in the first factor. The pair and triple constraints, by (1), ensure independence of pairs and exactly the prescribed triple dependences. For $k=l$ the lines of $W_i e_s$, $s\ge4$, are individually shared across all blocks by (1). Quotient the first factor by their common span. This gives dimension three, and the images of $W_i e_1,W_i e_2,W_i e_3$ in each block still form a basis. The same point, pair and triple conclusions hold there. This quotient rules out extraneous independent sets of size four.

### Constructing the factors

Conversely suppose the matroid is realized in $\mathbf R^3$. Choose a line $c_3$ outside every plane spanned by a pair of point lines, then a line $c_2$ outside every plane spanned by $c_3$ and a point line. A finite union of proper subspaces over the reals cannot cover the ambient space. Choose the first three columns of the $W_i$ as follows.

* For markers use a representative of the point, then representatives of $c_2,c_3$. Dummy markers may repeat any one marker.
* For pairs use the two point representatives followed by a representative of $c_3$.
* For independent triples use the three point representatives. For a dependent triple write a representative of its third point as a combination of the first two. Both coefficients are nonzero since all points are distinct. Scale the first two columns by these coefficients and complete to a basis with a third column.

All these choices give bases and all prescribed projective equalities hold. If $k=l$, place them on the first three standard coordinates and extend by the same standard tail in every block. The block isomorphism of §3 now satisfies both conditions of §2. This proves the theorem.

## 5. Extensions

**Every fixed first rank at least three.** Fix $k\ge3$. Use $M_0=D+n+k+4$ markers, $l=M_0+D$, and the tail links of step 4 also for this rectangular format. In the orientation proof a type I block fills $\mathbf R^k\otimes a_i$ so the mixed-type exclusion on markers is unchanged. In the all-II case a single first line would require $kM_0>l$ independent vectors inside a space of dimension $l$. Multiple first lines would place the $M_0>k$ images of marker $e_2$ in dimension $k$. These contradictions establish type I for all markers. The same pair and triple argument establishes type I throughout. Quotient by the shared tail to recover three dimensions as before. The forward construction uses the same extension of each basis. This proves the fixed-rank claim.

**Other fields.** The reduction from realizability of a rank-three matroid works over every infinite ground field with the ranks and entries above. Directness, the rank argument and the simple-sum criterion require only linear algebra. Avoiding finitely many proper subspaces uses infinitude. For a dependent triple the two nonzero coefficients used to scale its first two points exist in the field of realization. Thus the construction also preserves and reflects existence of realizations over each infinite extension, with no extraction of roots. This is a relative hardness statement. The real complexity classification used the real source theorem.

The proof uses exact algebraic feasibility. It supplies no approximate reconstruction guarantee.

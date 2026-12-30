# An affine scheme as the entire space of minimum decompositions up to a fixed factor

All schemes are over a field $k$ of characteristic zero. Use nonzero pure tensors as summands, absorbing scales into the tensors. A list scheme is the scheme-theoretic fibre of addition. Unordered lists are quotients by the symmetric group. At a minimum length the summands are independent at geometric points, so forgetting the order is a finite étale cover. The statements below concern the actual schemes, including infinitesimals.

**Theorem.** Given a geometrically nonempty affine scheme $X$ of finite type, there is a three-way tensor $T\in A\otimes B\otimes C$ of geometric rank $r$ whose **entire unordered** length-$r$ scheme is isomorphic to
$$
                 X\times \big(\mathrm{GL}_R/(\mathbb G_m^R\rtimes S_R)\big)
$$
for some $R$. The second factor is smooth, rational and has a specified rational point. Ordered lists give disjoint copies of $X$ times the ordered projective basis variety $\mathrm{GL}_R/\mathbb G_m^R$. Over every extension $K/k$, rank $r$ is attained exactly when $X(K)\ne\varnothing$.

There is a rigidity property used in [the symmetric construction](Powers44.md). In **every** geometric shortest decomposition the span of the $B\otimes C$ products contains no nonzero pure matrices except the multiples of those products.

For the relation of tensor rank, matrix completion and polynomial systems see [Shitov](https://arxiv.org/abs/1611.01559). The proof builds on the slice method in [the rank pencil construction](../ArithmeticRankAndLocalDimension/Pencil38.md) and the distinction between optimizer spaces and witnesses in [Alter's work on approximation](https://hexagonmath.org/2612.12537v1) and [ill-posedness](https://hexagonmath.org/2612.12331v3). A retraction to $X$ alone would not give the theorem. The key point is to make all possible pivot exchanges rigid.

## 1. A partial matrix with a fixed invertible minor

There is a matrix with fixed and missing entries such that rank at most $q$ completions form exactly $X$ scheme-theoretically, and such that a fixed identity block of size $q$ is present. We give the construction to specify the scheme structure.

Introduce intermediate variables to write the input with equations of degree at most two. Use a bipartite network of vector variables. Each edge prescribes one scalar equation, affine separately in the two incident vectors. To obtain such a network with no parallel edges, give each equation its own row and column copies of the unknown tuple and polarize its quadratic terms across that edge, for instance $x_i x_j$ becomes $x_i^{\rm row}x_j^{\rm col}$. For each scalar unknown use a central row and column scalar joined by an equality edge. Join each equation row to the corresponding central columns by coordinate equalities and likewise each equation column to the central rows. Thus all copies agree. The construction preserves the scheme by elimination of copies.

Realize each row vector variable as a row of length $q$ varying in an affine linear subspace and each column variable as a column of that length, so the equations are ordinary dot products set to zero. Indeed take a separate block per edge. On it the incident row is its variable tuple augmented by one, the incident column is the vector of affine coefficient functions of the column tuple, and all other rows and columns vanish on that block. Add private blocks for the individual tuples to make each encoding injective, with the opposite side identically zero there. Enlarge $q$ if needed.

Use a partial matrix
$$
                   \begin{pmatrix} I_q & D\\ E & G\end{pmatrix}.
$$
The remaining rows and columns have coordinates in $E,D$ respectively. Include fixed probe rows and columns there for all linear constraints specifying the affine subspaces. Prescribe the corresponding entries of $G$ to be the required constants, and prescribe the network entries to be zero. Leave other entries free. On the rank locus $G=ED$ by the invertible minor, also over rings, and these are all the equations from minors of size $q+1$. Thus the rank locus is $X$.

Include two additional copies of each standard basis row and column among the probes, so that on the completion the first $q$ columns contain three disjoint identity blocks in the row direction, and the first $q$ rows likewise in the column direction. These added probe intersections may be left free. Write the resulting partial matrix as $M_0$ with missing entries filled by zero and denote the missing positions by $(i_l,j_l)$, $1\le l\le s$.

## 2. Separating all missing positions

Add $2s$ rows and columns, with two disjoint families of coordinate vectors $a_l,b_l$ of length $2s$. With original coordinate vectors denoted by $e_i$, put
$$
 U_l=\binom{e_{i_l}}{a_l},\qquad V_l=\binom{e_{j_l}}{b_l},\qquad
 N(z)=\operatorname{diag}(M_0,I_{2s})+\sum_l z_l U_l V_l^t.
$$
The bottom right block $D'=I+\sum z_l a_l b_l^t$ is invertible with inverse obtained by negating the sum. Since $b_l^t(D')^{-1}a_m=0$, its Schur complement is exactly the original completion. Hence $N(z)$ has a fixed invertible minor of size $R=q+2s$ (use the old anchor and all the new coordinates), and its rank-$R$ scheme is $X$.

On this scheme let $P,Q$ be the column and row spaces of $N(z)$, viewed in the enlarged left and right spaces $B,C$. They are locally free direct summands of rank $R$. Modulo $P$ the image of $U_l$ corresponds to that of $e_{i_l}$ modulo the column space of the original completion: eliminating the new coordinates contributes zero by the same orthogonality. Likewise $V_l$ modulo $Q$ corresponds to $e_{j_l}$. No combination supported on just one or two original rows is in the old column space except zero, since the first $q$ columns are a basis and one whole anchor copy misses the support. The analogous statement holds for the row space. Thus
* both families $U_l,V_l$ are individually independent by the added coordinates,
* each vector remains nonzero in its quotient,
* for any two distinct indices the corresponding pair of quotient vectors is independent on at least one side.

These are split independence statements over local rings, by reduction to the residue field.

**Separation lemma.** In the space
$$
                 \sum_l k U_l V_l^t + P\otimes Q
$$
over a field, any pure matrix outside $P\otimes Q$ is proportional to a single $U_lV_l^t$. Over a local ring the same conclusion holds when one coefficient of a displayed matrix is a unit.

Indeed project on the left modulo $P$ and use the independent $V_l$ to read off the projected columns of the summands. For a pure matrix these lie on one line, which is generated by the image of $U_i$ when coefficient $i$ is a unit. Projection on the right similarly gives the image of $V_i$. For $l\ne i$ the split independence on one of the two sides forces coefficient $l$ to vanish. Projecting on the left now forces the original right factor proportional to $V_i$ and projecting on the right forces the left one proportional to $U_i$. These arguments use only unit pivots. Also the two spaces in the sum intersect trivially by the first projection.

## 3. All shortest lists

Take $A$ with basis $f_0,\ldots,f_s$ and set
$$
              T=f_0\otimes N(0)+\sum_{l=1}^s f_l\otimes U_lV_l^t,
                   \qquad r=s+R .
$$
Select $s$ pivot summands of a list whose first factors are a basis modulo $f_0$. They exist by the independence of the last $s$ slices. There is a unique functional taking value one on $f_0$ and killing the pivots. Its values on $f_l$ give $z_l$. Applying it leaves $N(z)$ expressed by the remaining summands, so the bound $r$ follows. Conversely any point of $X$ gives
$$
          T=\sum_l(f_l-z_l f_0)\otimes U_lV_l^t+f_0\otimes N(z).
$$
A minimum matrix decomposition of $N(z)$ proves attainment.

At length $r$ the same pivot operations work on determinant opens over local rings. The fixed invertible minor forces the functional values on all remaining first factors to be units and their left and right matrix factors to form bases of $P,Q$. Indeed on the minor the expression is a product of two square matrices and a diagonal of these values. The larger minors vanish by factorization, so $z$ is a scheme point of $X$.

The pivot products lie in the space of the separation lemma. To see this, read the last $s$ slices in the list and solve for the pivot products using the invertible pivot matrix. The resulting coefficients of the $U_lV_l^t$ form an invertible matrix. Thus each pivot product has a unit coefficient and is proportional to one of these matrices. They use all indices once. Since the remaining products are independent in $P\otimes Q$, comparison now forces precisely the displayed decomposition with no mixing of first factors. In particular the pivots are intrinsically marked by their first directions modulo $f_0$.

This proves the rigidity assertion too. Over a field, in the span of all the products, the separation lemma handles matrices with a nonzero pivot coefficient. The remaining products are diagonal units in bases of $P,Q$, whose span contains no other rank-one directions.

The inverse operations are regular on the indicated opens. The pivot labels for each index are locally constant since the first factors are either $f_0$ in projective coordinates or project to a specified nonzero basis direction modulo $f_0$, and locally the chosen pivot minor stays invertible. For a fixed marking the residual order gives exactly the ordered projective bases of $P$: choosing the left lines determines the right factors with their scales uniquely by inversion. The first $q$ columns together with the new columns trivialize $P$ globally. This proves the entire scheme description by forgetting the pivot labels and then the order of the residual basis. The unordered projective basis space is rational since it is open in a symmetric power of projective space. On affine charts distinguish one coordinate with pairwise distinct values, record its monic root polynomial and interpolate the remaining coordinates in that coordinate. This gives rational coordinates over $k$, with the one-dimensional vector space case a point.

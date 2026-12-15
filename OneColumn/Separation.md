# Quantitative separation and decoding at minimum border rank

We work over $\mathbb C$ with the maximum absolute entry norm. The tensors have one identity slice. Every remaining slice is a binary rank-one matrix with at most sixteen ones, and every product of two such slices is zero. The perturbations below are unrestricted.

**Theorem.** There is a deterministic polynomial-size construction from a graph to a binary concise tensor $T$ of format $q\times q\times q$ with the preceding properties and $O(q)$ nonzero entries. Let $a\ge1$, $Q=q^a$ and $T_a=T^{\otimes a}$ with like factors grouped.

* If the graph is three-colorable then $T_a$ has border rank $Q$.
* Otherwise the entire closed ball of radius $Q^{-200}$ around $T_a$ misses the border cactus locus of threshold $Q$. At one copy both border ranks in the negative case are exactly $q+1$.
* From any $Q$ simple tensors whose sum is in this ball one can recover a three-coloring. The recovery uses polynomially many arithmetic operations and comparisons in the displayed format. It requires no bound on the individual summands.

The estimates are deliberately loose. The proof uses a quantitative local test at each supplied rank-one matrix. That same test controls arbitrary grouped powers without iterating a loss of precision at every tensor factor.

## 1. The binary family

Use a variable $t$, variables $x_{vi}$ for each vertex and each of the three colors, and one extra variable $y$. Impose

$$
x_{vi}^2+t x_{vi}=0,\qquad x_{vi}x_{vj}=0\quad(i\ne j),
\qquad t^2+\sum_i t x_{vi}=0,\qquad
x_{vi}x_{wi}=0\quad(vw\text{ an edge}),\qquad y^2=0.
$$

At a nonzero solution $t\ne0$, and the chosen color at $v$ has $x_{vi}/t=-1$. These equations use only distinct positive monomials within each sum.

Use the space $A=\{\operatorname{diag}(S,L_1(S),\ldots,L_f(S))\}$, with $S$ symmetric and $L_j$ reading the entries for the monomials of equation $j$. Write $b$ for its matrix order. A nonzero matrix in $A$ has rank one exactly when $S$ is a nonzero scalar multiple of $xx^{\mathsf T}$ for a solution $x$. Use the standard basis of symmetric coordinates.

**The lift and its two upper bounds.** Write $s=\dim A$ and denote the basis by $M_1,\dots,M_s$. Use the [bounded-support lift](Corner.md) with $H=b$ and $p>2b$ a prime different from five of order $O(b)$, available by Bertrand's postulate. Here we use the factorization $M_j=M_j I_b^{\mathsf T}$ with $b$ columns, even for a basis element of small rank. Let $\ell=5p$, $m=2\ell^2 s$ and $q=m+1$. Lift **every** basis element and put the resulting $m$ independent rank-one matrices in an upper corner. There is space since $2(b+3\ell s)<q$. Adjoin $I_q$.

If $A$ contains a nonzero rank-one matrix, the tensor reaches border rank $q$. Indeed for a generic basis of $A$ all coordinates of that rank-one matrix are nonzero. The signed sums of the lifts therefore express it using every lifted point, giving a circuit. [Lemma 1](Corner.md) applies. Now specialize to the specified basis. The lift factors are polynomial in the basis entries because the right factor was fixed to be $I_b$. Generic bases are dense both in the real Euclidean case and over an algebraically closed field in its Zariski topology. Thus the same conclusion holds for every basis. This argument does not require a generic choice in the reduction itself.

If $A$ contains a matrix of rank exactly two, the same argument gives border rank at most $q+1$. When no rank-one matrix exists, split the rank-two matrix into two nonzero rank-one summands. Neither is in $A$ and hence neither is in the lifted span, by the original-block intersection property. For a generic basis their sum has a full-support expansion. The $m$ lifts and both pieces thus form a circuit in dimension $m+1$. Apply Lemma 1 in order $q+1$ and project away the extra generator and the extra middle coordinate of the identity. Specialize as above.

**Coordinates of the construction.** Denote by $W$ the resulting $q$-dimensional slice space. Write $G$ for any of the $q-1$ binary private generators. Each is an outer product $u v^{\mathsf T}$ whose two factors share a private triple of ones. Call a position $(p,p)$ in that private triple a pivot, in the local coordinates of the rectangular corner. There are at least two unused indices outside the corner row and column sets. We have $q\ge100$.

The diagonal basis element for $y$ has rank two because of the last equation. This proves the required upper bounds including after powering in the positive case, by taking grouped products of degenerations. Each original basis matrix has at most one nonzero per column. The dual rows on each side have disjoint supports, so in the lift each factor has at most one original entry equal to one besides its three private ones. This proves the sixteen-entry bound. The construction has polynomial size, including the choice of prime by trial division.

## 2. Linear estimates

All private blocks and their signed pairings are those of [the binary lift](Corner.md). A private diagonal block of a linear combination is

$$
D=\sum_f c_f y_f y_f^{\mathsf T}.
$$

At an edge of the triple adjacency graph the corresponding entry of $D$ equals $c_f+c_{f'}$. The graph is connected and bipartite, and has fewer than $q$ vertices. Propagating along paths gives a scalar $\lambda$ such that

$$
|c_f-\lambda J_{ff}|\le q\|D\|
$$

for every $f$. The signed combination vanishes in the mixed blocks. Consequently each mixed block has norm at most $q^2\|D\|$. If all private diagonal blocks have norm at most $\eta$, then, after removing the identity coefficient, the entire corner is within $q^2\eta$ of the embedded original space $A$. Indeed there are fewer than $q$ generators in total.

Let $B$ be the map from slice coefficients to a matrix in $W$. Its inverse on its image has norm at most $q^4$. The identity coefficient is read at an unused diagonal. Each signed coefficient $\lambda$ above is read in the symmetric block of the recovered element of $A$, up to the error just bounded. This gives the asserted bound on individual coefficients. There is also a linear left inverse on the whole ambient space of norm at most $q^4$. To see this, choose the sign coefficient by fixing one vertex per private graph and recover deviations along fixed paths. Read each remaining coefficient by subtracting these deviations in the symmetric block as above. These formulas use only the displayed bounds on the entries.

The tensor product of these left inverses has maximum-row-sum norm at most $Q^4$. Hence if $\widetilde W$ is the slice space of any tensor within $Q^{-200}$ of $T_a$, its $Q$ slices remain independent and

$$
\operatorname{dist}(Z,W^{\otimes a})\le Q^{-190}\|Z\|
\quad(Z\in\widetilde W).
$$

Indeed the perturbation of the map from coefficients has norm at most $Q^{1-200}$. Applying the left inverse bounds the coefficient norm by $2Q^4\|Z\|$. Every one-copy block obtained by fixing all other paired indices inherits this absolute approximation bound.

## 3. The one-copy tests

Put $\epsilon=Q^{-190}$. First let $Z$ have rank one, norm one and distance at most $\epsilon$ from $W$. Pick an approximant in $W$. Its identity coefficient has modulus at most $2\epsilon$, by the minor on two unused diagonal positions, where both off-diagonal entries of $Z$ have modulus at most $\epsilon$. Discard that coefficient at cost at most $2\epsilon$.

**Small private blocks give a coloring.** If every private diagonal block of $Z$ has norm less than $Q^{-12}$, Section 2 places $Z$ within $\delta=Q^{-9}$ of an embedded element $\operatorname{diag}(S,L_1(S),\ldots,L_f(S))$. Since each $L_j$ uses at most four entries, $\|S\|\ge1/5$. A pivot of modulus at least $1/6$ in the corresponding block of $Z$ and the zero cross blocks give $|L_j(S)|\le\delta+6\delta^2$ by the minors.

Factor that block of $Z$ as $x w^{\mathsf T}$ with $\|x\|=1$, choosing a column of maximal norm and scaling so that $x_i=1$ at one of its largest entries. Approximate symmetry gives $\|w-w_i x\|\le2\delta$, so $|w_i|\ge1/7$ and $\|S-w_i xx^{\mathsf T}\|\le3\delta$. Every quadratic equation on $x$ now has residual at most $100\delta$. Write $t$ for its homogenizing coordinate. If $|t|<1/2$, a coordinate of modulus one violates either $y^2=0$ or a constraint $x_{vi}(x_{vi}+t)=0$. Divide by $t$ to make $t=1$. Each color coordinate is within $1/10$ of $0$ or $-1$, by its product constraint. The sum equation forces exactly one near $-1$ at each vertex, and each edge equation excludes a common such color. This describes the decoding rule.

**A large private block determines a generator.** Otherwise some private diagonal block has norm $e\ge Q^{-12}$. Divide that block of $Z$ by $e$. It is rank one of norm one and within $\eta=\epsilon/e$ of the private square span. We give details of the quantitative version of its triple test.

Factor this normalized block as $x w^{\mathsf T}$ with $x_i=1$ and both norms one. Symmetry up to $2\eta$ gives $\|w-w_i x\|\le2\eta$ and $|w_i|\ge1-2\eta$. Distinct entries of $x$ in the same group have product of modulus at most $6\eta$, by the within-group zeros. The sums of $x$ over the three groups differ by at most $4Q\eta$, by taking the column indexed by $i$. In the group containing $i$ every other entry has modulus at most $6\eta$. Thus each other group has an entry of modulus at least $1/(2Q)$, all its remaining entries have modulus at most $12Q\eta$, and the selected entry is within $30Q^2\eta$ of one. It follows that the block is within $Q^4\eta$ of $w_i yy^{\mathsf T}$ for a triple indicator $y$.

This triple must be present. For a missing triple the adjacency graph remains connected after removing the three edges for its pairs, by the grid argument in [the lift](Corner.md). On every remaining edge the coefficient sum in the approximating private block has modulus at most $2Q^4\eta$. Propagation along the remaining graph bounds every deviation from a signed relation by $2Q^5\eta$, forcing the approximant to have norm at most $2Q^6\eta$, impossible.

Subtract $\beta G$ for the corresponding generator with $\beta=e w_i$. The approximating private diagonal block now has norm at most $2Q^4\epsilon$. Section 2 controls its mixed blocks. Zeros between different private blocks and the original error show that the entire pivot row and column of $Z$ differ from those of $\beta G$ by at most $Q^7\epsilon$. Since $|\beta|\ge Q^{-12}/2$, expressing the rank-one matrix through this pivot gives

$$
\|Z-\beta G\|\le Q^{-150}.
$$

In particular if a chosen entry of $Z$ equals one, that entry of $G$ equals one and $\|Z-G\|\le 2Q^{-150}$.

**Linear test at a generator.** Suppose $D$ is within $\rho$ of $W$ and within $\rho$ of the tangent vector space

$$
\{u w^{\mathsf T}+z v^{\mathsf T}:w,z\text{ arbitrary}\}
$$

at $G=u v^{\mathsf T}$. At any position $(i,j)$ with $G_{ij}=1$ one has

$$
\|D-D_{ij}G\|\le Q^{10}\rho.
$$

Indeed choose a private pivot $(p,p)$ of $G$. In the tangent approximant subtract its pivot value times $G$, so that $w_p=z_p=0$ after redistributing a scalar between the two summands. The remaining matrix is within $2\rho$ of $W$ and its approximating identity coefficient has modulus at most $2\rho$ by an unused diagonal. In the private triple block, for an unselected index, pairing it with the selected index of its group bounds the corresponding $z$ or $w$ entry by $2\rho$ by the within-group zeros. Group sums in the pivot column and row then bound the selected entries by $10Q\rho$. The private diagonal block therefore has norm at most $20Q\rho$. By Section 2, both mixed blocks of its approximant are bounded by $22Q^3\rho$. Between distinct private blocks the corner entries vanish. Thus the entire pivot column and row, which give $z$ and $w$, have norm at most $24Q^3\rho$. Restoring the scalar and replacing it by $D_{ij}$ gives the claimed bound.

## 4. Products and the count of points

Let $Z=X Y^{\mathsf T}$ be a rank-one matrix in $\widetilde W$. Choose multi-indices $I,J$ at an entry of maximum modulus, scaling so $X_I=Y_J=1$ with both norms one. For each $\nu=1,\ldots,a$, fix every other row and column coordinate at the indices of $I,J$. The resulting block has rank one, norm one and entry one at $(I_\nu,J_\nu)$. If any of these blocks has only small private blocks, Section 3 decodes a coloring. Otherwise choose the indicated generator $G_\nu=u_\nu v_\nu^{\mathsf T}$ for each block. In particular the two pivot vectors obtained by varying just the $\nu$th coordinate of $X$ or $Y$ are within $2Q^{-150}$ of $u_\nu,v_\nu$ respectively.

Now vary the other row indices arbitrarily, still keeping the other column indices at $J$. The resulting block is within $2Q^{-150}$ of a matrix of the form $z v_\nu^{\mathsf T}$. Its distance to $W$ is at most $\epsilon$. The linear test at $(I_\nu,J_\nu)$ implies

$$
|X_R-(u_\nu)_{R_\nu} X_{R[\nu\gets I_\nu]}|\le Q^{-139},
$$

where the subscript on the right resets the indicated index. Apply this successively, using the fact that entries of $u_\nu$ have modulus at most one. The analogous column estimate follows by fixing the other row indices. Since $a\le Q$ we obtain

$$
\|X-U\|,\ \|Y-V\|\le Q^{-138},\qquad
U=\bigotimes_\nu u_\nu,\quad V=\bigotimes_\nu v_\nu .
$$

**At most one point per product, with zero projective tangent.** A product $UV^{\mathsf T}$ has a fixed pivot at any of its ones. Renormalizing a nearby point at this common pivot keeps both factor vectors within $Q^{-135}$ of $U,V$, by dividing the respective pivot column and row by their pivot values. Denote the common pivot again by $(I,J)$.

If there were two distinct such points, subtract their matrices in this chart and divide by the norm of the difference. For a nonzero projective tangent take the tangent in this same chart and normalize it to norm one. In either case we get a matrix $D\in\widetilde W$ of norm one with $D_{IJ}=0$ and

$$
\|D-(A V^{\mathsf T}+U B^{\mathsf T})\|\le Q^{-130},
\qquad A_I=B_J=0,\qquad \|A\|,\|B\|\le1.
$$

Indeed $A,B$ are the pivot column and row of $D$. For a difference expand the first factor difference times one second factor plus the other first factor times the second factor difference. For a tangent differentiate the same chart.

In the block at $I,J$ varying coordinate $\nu$, the displayed approximation belongs to the tangent space at $G_\nu$. The linear test and $D_{IJ}=0$ bound the block by $Q^{-120}$. This bounds all entries of $B$ obtained by varying coordinate $\nu$ alone from $J$, and similarly for $A$ at $I$. Next fix arbitrary other row coordinates, keeping the other column coordinates at $J$. The block of $D$ is within $2Q^{-120}$ of $z v_\nu^{\mathsf T}$, since its second term involves only the just bounded entries of $B$. Applying the test again gives

$$
|A_R-(u_\nu)_{R_\nu} A_{R[\nu\gets I_\nu]}|\le Q^{-109}.
$$

Resetting all coordinates gives $\|A\|\le Q^{-108}$ because $A_I=0$. Interchanging rows and columns gives the same estimate for $B$. This contradicts $\|D\|=1$.

On a noncolorable graph, therefore, the projective rank-one section of $\widetilde W$ has at most $(q-1)^a<Q$ points and each has zero tangent. Over $\mathbb C$ it is finite reduced. The Hilbert-function obstruction of [Corner, Lemma 2](Corner.md) requires length at least $Q$ for any tensor of border cactus rank at most $Q$ with $Q$ independent slices. This proves separation.

Finally, a sum of $Q$ simple tensors in the ball must supply $Q$ independent rank-one matrices spanning its slice space, by independence of the slices. Even on a colorable graph the preceding uniqueness proof bounds the number of projective points passing only the large-private-block tests by $(q-1)^a$. Thus at least one pivot block of a supplied matrix gives a coloring. Testing the blocks and checking the recovered assignments proves the decoding assertion.

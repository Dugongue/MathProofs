# Search with one independent and one nearly independent family

Fix a finite field $k=\mathbf F_q$ and let $n$ be the largest dimension in $T\in X\otimes Y\otimes Z$. Assume there exists a presentation over $k$

$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i+E,\qquad E\in X\otimes Y\otimes Z_E,
$$

where $\dim Z_E\le a$, the $y_i$ are independent and the $z_i$ have rank at least $h-a$. There is **no** requirement on the $x_i$, nor on the three ambient dimensions relative to $h$.

**Theorem.** Without a presentation one can recover every attainable determinant triple and a transporter for each by a deterministic Turing reduction to ordinary three-tensor isomorphism in $q^{O_q(a)}(n+1)^{O_q(1)}$ time.

First discard at most $a$ terms to make the $z_i$ independent, putting the discarded terms into the error. Its last support now has dimension at most $b=2a$. Replace $X$ by the intrinsic support $X_0$ given by the image of the flattening from $(Y\otimes Z)^*$. This is a projection fixing $T$, so the promise is preserved. The target support has matching dimension if ordinary equivalence holds. Maps between the supports lift arbitrarily on complements. In particular if $X_0$ is proper and ordinary equivalence holds, all first determinants are possible independently of the other two. If the tensor vanishes use the three full general linear groups.

In any quotient $U$ of $X_0$, the projected tensor has full support in $U$. Its contraction pencil from $Z^*$ contains a subspace of codimension at most $b$ spanned collectively by contractions annihilating the error support. Each matrix in that subspace has image in the span of the surviving first vectors. This observation alone gives no dimension bound on $U$, since even one error matrix can have full rank.

## Marking two subspaces

Determine the map on $X_0$ incrementally by the quotient procedure in [one-mode search](OneModeSearch.md). At a stage let $P\subseteq X_0$ be the already marked space and take $U=X_0/P$. Let $N$ be the dimension of the image of the contraction pencil from $Z^*$ in this quotient. Stop this part when $N\le 2b$.

Indeed if $N>2b$, the number $m$ of surviving nonzero first vectors satisfies $N\le m+b$ and $m\le N+b$, so $m>b$. The code, the rank-one test and the minimum-rank list proof apply with $m$ surviving indices and error parameter $b$. The only uses of near-spanning and independence of the original first vectors in those estimates were to bound the dimension for the wedge computation and to ensure enough surviving indices. To handle a large row dimension in that computation, compress as follows.

Use an extension $K/k$ of polynomial size greater than $(n+1)^3$ and an element $\gamma$ of multiplicative order greater than $n$, obtainable by exhaustive search. Identify coordinate vectors of $U$ with coefficient polynomials of degree less than $\dim U$. Put $D=\min(\dim U,N+b)$. For each $\alpha\in K$ use the projection

$$
 u\longmapsto \big(u(\alpha),u(\gamma\alpha),\ldots,u(\gamma^{D-1}\alpha)\big).
$$

Some projection is injective after scalar extension on the span of the surviving first vectors. Indeed take a basis with distinct leading degrees. If its size is $l\le D$, the determinant using the first $l$ evaluations is a polynomial in $\alpha$ of degree at most $n^2$ with nonzero leading coefficient by the Vandermonde determinant on the corresponding powers of $\gamma$.

Impose the minors from **all** projections together over $K$, keeping the original field equations for $k$-valued labels. For $t<D$ these tests are exact since the same argument preserves any $t+1$ independent columns in some projection. If $t\ge D$ and $D<\dim U$, then $D=N+b\ge m$, so the minimum positive rank is already at most $D$ by the nonzero code. At $t=D$ in this case filter the resulting labels by their true ranks. The Hilbert bound still follows from the good projection alone, as independence relations among the surviving columns are preserved and all code coordinate changes are defined over $k$. At $t=D$ all their columns lie in a space of dimension at most $t$. Rational-point extraction works over $K$ with eigenvalues tested in $k$ since the field equations use $q$. The wedge costs satisfy the original binomial estimate with row dimension at most $m+2b$ in place of $m+b$, costing at most a further $2^b$ factor in the binomial bound. We therefore get precisely the intrinsic lists needed to mark a new vector in $X_0$.

At termination let $Q\subseteq Z$ be the last support of the tensor projected modulo $P$. Its dimension is $N\le 2b$. Its image on the target is known, since it depends only on the matched subspace $P$. Prescribe the map on $Q$ by trying its vectors one by one with ordinary decision, using at most $q^{2b}$ choices per basis vector. With $P,Q$ fixed pointwise in source stabilizer searches, the remaining tensor satisfies

$$
 T\in P\otimes Y\otimes Z+X_0\otimes Y\otimes Q .
$$

This last condition admits a direct completion procedure.

## Completing two partially marked positions

More generally let $P\subseteq X_0$ and $Q\subseteq Z$ be marked subspaces with prescribed maps to the corresponding target subspaces. Use the marked maps to identify the copies of $P$ and similarly of $Q$ across the two inputs. Associate to each input $i$ the flattening

$$
 F_i:Y_i^*\longrightarrow D_i=(P\otimes Z_i)+(X_{0,i}\otimes Q).
$$

A morphism $i\to j$ consists of linear maps $g:X_{0,i}\to X_{0,j}$, $h:Z_i\to Z_j$, $l:Y_i^*\to Y_j^*$ and a scalar $s$. Require $g|_P=sI_P$, $h|_Q=sI_Q$ and

$$
 F_j l=\rho(g,h)F_i ,
$$

where $\rho$ acts by $I_P\otimes h$ on the first summand and $g\otimes I_Q$ on the second. The maps agree on $P\otimes Q$. All conditions are linear. These morphisms compose componentwise, multiplying the scalars, since $\rho$ respects composition. Invertibility of all four entries gives an inverse morphism. Dividing all four by the nonzero scalar normalizes it to one. For normalized morphisms $\rho$ is precisely the restriction of $g\otimes h$, so invertible ones give exactly the required comparisons by taking the middle map to be the inverse dual of $l$.

Use the four spaces of morphisms as the blocks of an algebra, with ordinary block multiplication. This is a concrete matrix algebra represented on the direct sum of the two sets of spaces including their scalar lines. It has the two object idempotents and all its entries are obtained by linear algebra. The two idempotents are unit-conjugate whenever the marked comparison exists. The quotient conjugation and radical lifting argument of [Finding a large special linear block](HiddenBlock.md) therefore gives an invertible morphism, which we normalize as above.

For the source endomorphism algebra, use the same radical-layer determinant calculation on the three spaces and the scalar line. The scalar $s$ of a unit is its determinant on the line. Consequently the determinant triple after normalization is

$$
 \left(\det(g)s^{-\dim X_0},\ s^{\dim Y}/\det(l),\ \det(h)s^{-\dim Z}\right).
$$

This is a homomorphism on the unit group. On each simple quotient factor the four determinants before normalization are powers of one field norm, with exponents the multiplicities in the respective radical layers. Thus the procedure for obtaining norm generators and their lifts in the cited paper supplies actual normalized witnesses generating this determinant image.

As in one-mode search, compare the source to itself, fixing each preceding mark and completing a witness for every possible next mark. Canceling representatives leaves the subgroup fixing $P,Q$ pointwise, whose determinant image was just computed. Restoring any complement to $X_0$ gives all first determinants when that complement is nonzero. Translating the resulting determinant subgroup by one completed transporter proves the theorem. $\square$

**Consequence.** Suppose the two flattenings in $Y,Z$ are injective and the tensor rank is at most $\min(\dim Y,\dim Z)+r$. In a shortest expansion choose indices for a basis of $Y$ and for a basis of $Z$. Each choice misses at most $r$ terms, so putting the at most $2r$ terms outside the intersection into the error proves the hypothesis with $a=2r$. The first dimension and the rank of its flattening are unrestricted.

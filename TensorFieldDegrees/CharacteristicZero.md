# A sharp side-length threshold for ordinary tensor isomorphism

Use the three independent general linear groups, with no marked slices, weights, or restrictions on the change of basis. All decisions here concern finite strings in the ordinary Turing model.

**Theorem.** There is one computable ordered field $F$ of characteristic zero with effective univariate polynomial factorization and with $\mathbb Q$ relatively algebraically closed in $F$, for which the following hold.

* Tensor isomorphism over $F$ is decidable if at least one side has length at most two. Entries can be arbitrary elements of $F$.
* At format $3\times3\times4$ the decision is computably enumerable complete, even for integer inputs against a single fixed target. The varying tensor has just one varying entry. Every instance in the reduction becomes a yes instance over the same quadratic extension $F(i)$.
* With growing dimensions, the same completeness holds for **binary** tensors with shortest side three. The two arrays differ at exactly one position. Every matrix slice in the displayed third direction has at most three ones. The decisions use the very same field $F$.

Thus [the two-edge graph construction](Schedules.md), which works over every field, reduces GI to ordinary TI on binary inputs in polynomial time. Even an unrestricted Turing reduction from TI to GI is impossible since GI is decidable. This field is infinite. The theorem does not address decidability over the rationals or polynomial-time comparison over a fixed finite field.

## The field

In fact let $A$ be any computably enumerable subset of the natural numbers. Write $p_e$ for the primes congruent to three modulo four in increasing order, starting at index zero. For each enumerated index take a fresh generic point of

$$
C_e\colon\quad X_e^2+Y_e^2=p_e.
$$

Let $F_A$ be the union of the function fields over $\mathbb Q$ of these finite products of conics, with the inclusions from projections. Empty products are allowed. Each conic is geometrically integral, as is every finite product. More explicitly, upon adjoining $i=\sqrt{-1}$, put $z_e=X_e+iY_e$. The field at each finite stage after this extension is the rational function field in the independent $z_e$ over $\mathbb Q(i)$, with conjugation given by

$$
i\mapsto-i,\qquad z_e\mapsto p_e/z_e.
$$

Indeed $X_e-iY_e=p_e/z_e$ recovers both original coordinates. The conjugation fixes the original field, which has index two by this description and is exactly its fixed field. In particular any element algebraic over $\mathbb Q$ is in $\mathbb Q(i)$ after extending scalars and, being fixed, lies in $\mathbb Q$.

Here are details of effectiveness, so that the difficulty cannot be attributed to an oracle for the field operations.

1. Enumerate rational expressions with a stage of entry for every coordinate used. Test denominators and equality by rational function arithmetic in the $z_e$. Taking first representatives in this effective enumeration gives a computable presentation. All operations are effective.
2. An order can be fixed by choosing the real branches $Y_e=\sqrt{p_e-X_e^2}$ near $X_e=0$. Expand into formal series with real algebraic coefficients. This map is injective since the $X_e$ are independent parameters and the chosen algebraic branches give the generic point of the integral product. Equivalently, in the complexified description the series $z_e=X_e+i\sqrt{p_e-X_e^2}$ have independent variables and invertible linear terms, so substitution is injective. For a nonzero polynomial expression take the sign of the first nonzero coefficient in total degree, breaking ties lexicographically in a fixed variable order. The monomial order respects addition of exponents, so signs multiply and sums of positives are positive. Use quotients for rational expressions. Equality is already decidable, so searching for this coefficient terminates on every nonzero input. The orders agree on inclusions.
3. Factor a monic polynomial first over the rational function field over $\mathbb Q(i)$ at its input stage. This is effective by clearing denominators and ordinary multivariate factorization. For an elementary implementation, clear to Gaussian integer coefficients and substitute distinct successive powers of one variable with exponents $1,B,B^2,\ldots$ for all variables, including the polynomial variable. Choose $B$ greater than every individual degree. This is injective on the possible factors, since individual degrees add in products. All Gaussian integer polynomial divisors of the resulting nonzero univariate polynomial are effectively enumerable in a finite list. Evaluate at more distinct integers than its degree, avoiding zeros, enumerate the finitely many Gaussian divisors of each nonzero value, and interpolate. Decode exponents and test exact divisibility before using a candidate. Gauss's lemma now gives the required factorization. No new factors arise on adjoining more independent variables. Conjugation permutes the monic irreducible factors. Multiply along each orbit and retain the common multiplicity. These products are irreducible over the fixed field because a further factor would select a proper invariant subcollection. This works in the whole union since the larger complexified fields are purely transcendental extensions. The fixed coefficients can be converted back by enumeration and equality.


## Which conics acquire points?

For every positive integer $m$,

$$
m\in\{x^2+y^2:x,y\in F_A\}
\quad\Longleftrightarrow\quad
\{e:v_{p_e}(m)\text{ is odd}\}\subseteq A.
$$

For sufficiency use the defining generic points, the classical two-square theorem for primes congruent to one modulo four, $2=1^2+1^2$, squares and multiplication of sums of two squares.

For necessity fix an omitted index $e$ and put $p=p_e$. Every conic used in the field has a point over $\mathbb Q_p$. Its right side is a unit, and modulo $p$ the two sets of squares and of that unit minus squares have cardinalities $(p+1)/2$, so they intersect. Some coordinate is nonzero modulo $p$, and Hensel lifting in it gives a point. Projection from this point rationally parametrizes the conic over $\mathbb Q_p$. Thus the field of any finite product embeds in a purely transcendental extension of $\mathbb Q_p$. If $m=x^2+y^2$ there, specialize the parameters away from the finitely many denominators over the infinite field $\mathbb Q_p$. A nonzero sum of two squares in $\mathbb Q_p$ has even valuation, by dividing out the common power of $p$ and using that $-1$ is a nonsquare modulo $p$. This proves necessity.

## One varying entry

For a nonsingular symmetric three-by-three matrix $Q$, let the tensor $T(Q)$ have as its four slices the three standard skew matrices $E_{ij}-E_{ji}$ for $i<j$ and the matrix $Q$. Two lists of independent slices are tensor isomorphic exactly when their spans are equivalent by left and right invertible maps. The remaining factor implements any change of slice basis.

We claim that the spans $S(Q)=\operatorname{Alt}_3+F_A Q$ classify $Q$ up to congruence and a nonzero scalar. In fact with

$$
K(v)=\begin{pmatrix}
0&-v_3&v_2\\
v_3&0&-v_1\\
-v_2&v_1&0
\end{pmatrix}
$$

direct expansion gives

$$
\det(K(v)+sQ)=s\big(v^\top Qv+s^2\det Q\big).
$$

The quadratic factor has rank four, so cannot be a product of linear forms even geometrically. The unique linear factor thus recovers the alternating hyperplane under any equivalence. Suppose $M\mapsto P M R^\top$ preserves that hyperplane. For each nonzero $v$ the two kernel lines of $K(v)$ are both spanned by $v$. Its transformed kernel lines are spanned by $P^{-\top}v$ and $R^{-\top}v$ and must agree. A linear transformation fixing every line is scalar, so $R$ is proportional to $P$. Taking symmetric parts now proves the claim. The converse follows by congruence.

Set $Q_m=\operatorname{diag}(1,1,-m)$. This form is isotropic exactly when $m$ is a sum of two squares since the field is ordered. Every nonsingular isotropic ternary form is similar to $Q_1$. Indeed one can complete an isotropic vector to a hyperbolic pair, split off its plane and normalize the remaining line by overall rescaling, which preserves the hyperbolic plane up to isometry. Therefore

$$
T(Q_m)\cong T(Q_1)
\quad\Longleftrightarrow\quad
\{e:v_{p_e}(m)\text{ is odd}\}\subseteq A.
$$

Over $F_A(i)$ the vector $(1,i,0)$ always gives isotropy. The displayed integer family has exactly the many-one degree of testing whether a finite set is contained in $A$, by taking products of the corresponding primes in the reverse direction. For $A$ the halting set, already $m=p_e$ gives completeness. The upper bound for all tensor inputs follows by enumerating triples of field matrices and checking the tensor equation and invertibility.

## A single binary entry suffices

Here is a choice of coordinates that keeps the total number of changed bits at one. In this argument $m>1$. Replace the ternary form by

$$
R_m=\begin{pmatrix}1&0&1\\0&1&0\\1&0&1-m\end{pmatrix}.
$$

The substitution $x\mapsto x+z$ carries the polynomial $x^2+y^2-mz^2$ to this form. A fourth generator of $S(R_m)$ alongside the three skew matrices is $R_m+E_{13}-E_{31}$. Its rows are $e_1+2e_3$, $e_2$ and $(1-m)e_3$. For the comparison form $R_1$ the last row is zero. This is why changing just one bit will suffice.

Choose a surjection $\pi:W\to F_A^3$ with the following images of standard basis vectors. Begin with both signs of $e_1,e_2,e_3$. Provide also both signs of $e_1+2e_3$ and $(m-1)e_3$ by a sequence of additions, adjoining both signs of every intermediate result. Use binary doubling and addition, hence $O(1+\log m)$ coordinates in total.

The kernel has a basis of zero-one vectors of weight at most three. Initially use the three opposite-pair sums. For each new sum $a+b$ take the vector with ones in the positive summand positions and the new negative position. Then take the new opposite-pair sum. If an addition uses the same position twice, first adjoin a duplicate with the same image, pairing it by a kernel relation with the old opposite. All relations are independent because each introduces one new position. Their number is the dimension of the kernel.

Use as matrix space the full inverse image of $S(R_m)$ under $1\otimes\pi$ on $F_A^3\otimes W$. For both inputs use the same $W$ and $\pi$. Include as slices the products of each row basis vector with each kernel basis vector. Lift the three skew generators using the indicated signed basis images, one bit in each of two rows. For the last generator put one bit in each of the first two rows at the indicated images. Put a third bit at the image $-(m-1)e_3$ in row three only on the $m$ side. This gives bases of the two inverse images. If $w=\dim W$, the resulting tensors have format $3\times w\times(3w-5)$. They differ in one entry and every displayed matrix slice has at most three ones.

To verify that the construction uses ordinary TI, note that $S(R_m)$ contains no nonzero rank-one matrix. Nonzero skew matrices have rank two and the symmetric part of any other member has rank three. A rank-one matrix has symmetric part of rank at most two. Hence the subspace of $v\in W$ for which $F_A^3\otimes v$ lies in the inverse image is exactly $\ker\pi$. It is recovered intrinsically, so every equivalence descends. Conversely every right change of basis on the quotient lifts by choosing a complement of the kernel, and the resulting equivalence carries the full inverse images to one another. The argument also holds over $F_A(i)$. Taking $m=p_e$ proves the binary claim.

## Deciding every pencil over this field

A one-dimensional side gives matrix rank. For a side of length two form the homogeneous pencil $xM+yN$. Invertible row and column changes give strict equivalence, while the remaining basis change substitutes the two variables. By [Kronecker's classification, Friedland, Theorem 2.1.7](https://homepages.math.uic.edu/~friedlan/bookmaDec14.pdf#page=76), strict equivalence is decided by the homogeneous invariant factors up to constants, together with the left and right minimal indices.

Compute these factors by dividing successive gcds of minors, starting at one and stopping at the normal rank. For each degree $j$ solve the linear system for homogeneous polynomial vectors annihilated on the right. The dimension is $\sum_\nu\max(0,j-\nu+1)$ over the right minimal indices, since a singular block contributes the multiples of its degree-$\nu$ generator. First differences starting from dimension zero in degree minus one count the indices up to $j$. Stop once their number equals the right nullity over the rational function field. Transpose for the other side. Substitution preserves these dimensions and acts on the invariant factors by the same substitution.

It remains to compare configurations of projective roots, colored by their multiplicity vectors in the ordered list of factors. Keep degrees and include infinity. Work in a common finite splitting field. It can be found effectively by removing repeated roots from the combined affine product, then searching simple extensions for all its distinct roots. The search enumerates irreducible polynomials and root tuples together. Factorization decides irreducibility and the primitive element theorem ensures termination in characteristic zero.

For at least three distinct points try each color-preserving bijection. Three images specify a unique projectivity. Verify the other images and normalize a nonzero matrix entry to one, after which descent is coordinate membership in the ground field in the chosen extension basis. A singleton is rational and an empty configuration needs no test beyond the invariant data. Two rational points can be sent to two rational points in either order. For a nonrational pair, conjugacy forces a quadratic extension. Its field must coincide with the one generated by the other pair inside the common splitting field. Test this by linear algebra. It suffices since a desired image $\beta$ of a root $\alpha$ then has the form $a+b\alpha$ with $b\ne0$ over the ground field, and this affine map respects conjugation. This proves the claimed decidability with no time bound.

The threshold persists on adjoining any computable list of fresh independent variables with the usual rational function representation. The factorization proof is unchanged, and an isomorphism of old tensors over a purely transcendental extension specializes by avoiding the finitely many denominators and determinant zeros over the infinite ground field.

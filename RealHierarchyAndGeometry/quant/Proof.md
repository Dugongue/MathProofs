# Four questions on faces of separable states

Let $S_1$ be the convex hull of unit pure product projectors on a finite tensor product of complex Hilbert spaces. Dimensions of faces are real affine dimensions. A maximal face means a maximal proper face. An exposed face is the zero set of a nonnegative affine functional. We call such a nonzero functional with a zero a supporting functional.

The questions come from Chen and Đoković, [Boundary of the set of separable states, Open problems 1, 3 and 5](https://arxiv.org/pdf/1404.0738) and [Dimension formula for induced maximal faces of separable states and genuine entanglement, Conjecture 3](https://arxiv.org/pdf/1501.00745#page=3).

* Five qubits have a maximal face of dimension **967**, exceeding the conjectured maximum **960**.
* Three qubits have a maximal face that is a **27-simplex**. This gives states of length 28. Perturbations give maximal simplices of every dimension from 8 to 27.
* We classify the systems in which every face is exposed. Already in $2\times4$, $3\times3$ and $2\times2\times2$ there are nonexposed 8-simplices.
* We determine the dimension of the generic section polytope in all formats.

The first result refutes the proposed formula. The exact general extrema in Open problem 4 of the first paper remain undetermined here. For the separate question of full boundary states in three qubits see [Kye](https://arxiv.org/abs/1501.00768).

## The qubit coordinates

In the identity and Pauli basis a qubit pure state has coordinates proportional to $(1,x)$ with $x\in S^2\subset\mathbb R^3$, since its density matrix is $(I+x\cdot\sigma)/2$. Use the tensor products of these coordinates, with common scaling removed. They linearly span all $4^n$ coordinates because each local family spans. The constant coordinate is one, so affine dimension is linear rank minus one. Affine tests on trace-one matrices correspond bijectively to real polynomials affine in each vector separately.

Every face consists of mixtures of the pure products it contains, by the defining segment property. Every such product is extreme, by rank one. Every proper face lies in an exposed proper face by supporting at a relative interior point of the given face. Indeed the point can be written as a strict mixture involving any other point of that face. In particular an exposed face is maximal if its supporting functional is unique up to scale. We test uniqueness by imposing zero values and zero tangential derivatives at pure products, necessary conditions for a nonnegative test to vanish.

## 1. Quaternion products violate the maximal dimension conjecture

Identify each $x_i$ with a unit imaginary quaternion and use the test

$$
 W=1-\operatorname{Re}(x_1x_2x_3x_4x_5).
$$

It is affine in each variable, nonnegative by multiplicativity of the norm, and nonconstant. Its pure zeros are exactly the tuples with product one. We show that their coordinate vectors have rank 968, increasing to 1023 upon adjoining the derivatives of the coordinate map in all tangent directions at these same points. Thus the face has dimension 967 and its supporting functional is unique. The proposed bound in dimension $d=32$ is $d(d-2)=960$.

### Splitting the ranks

Index the tensor coordinates by subsets $S$ of the five positions, using $x_i$ at members and the constant at all other positions. Simultaneously changing an even number of signs preserves the zeros. The resulting sign characters on these coordinates agree exactly for $S$ and $S^c$, because a subset meeting every pair evenly is empty or full. Averaging against each character projects the span onto that pair of blocks. This works for the augmented span too, since the sign changes transport tangent spaces. Cyclic permutations preserve product one and identify equivalent blocks. Here are the ranks, using positions numbered from zero.

| Representative $S$ | Multiplicity | Columns | Values | Values and derivatives |
|---|---:|---:|---:|---:|
| $\varnothing$ | 1 | 244 | 228 | 243 |
| $\{0\}$ | 5 | 84 | 80 | 84 |
| $\{0,1\}$ | 5 | 36 | 32 | 36 |
| $\{0,2\}$ | 5 | 36 | 36 | 36 |

For upper bounds, each nonempty proper consecutive block has product equal to the quaternion conjugate of the complementary product in cyclic order. These are four independent linear equations on the paired coordinates. Indeed products of two or more imaginary factors span the quaternions, and one of the two blocks has at least two factors. In the empty-set pair we have $W=0$ and the three imaginary components of each of the five cyclic products vanish. The independence of these 16 equations is checked below. For the augmented ranks $W$ alone provides the required upper bound.

### Reproducible exact lower bounds

The accompanying **Check.py** is part of the proof. Run with Python 3.9 or newer without optimization. It computes the table using elementary row operations over the prime field of order 10009. Nonzero minors certify lower bounds in characteristic zero. The following details justify the real lifts, including the treatment of square roots.

Choose three rational unit vectors by stereographic projection
$(2a,2b,1-a^2-b^2)/(1+a^2+b^2)$ with integral $a,b$. Let their ordered product be $s+v$ (scalar and vector parts). Set $u=v\times b'$ for an integral vector $b'$, $t=u\cdot u$, $w=u\times v-su$. The last two factors are $u/\sqrt t,w/\sqrt t$. Indeed $u\perp v$ gives $w=-u(s-v)$ in quaternion multiplication. The tuple has product one and both added factors are unit. The code skips parameters with zero denominators or $t=0$ modulo the prime. This guarantees defined rational operations and $t>0$ over the reals.

If both added factors occur in the same half of a paired row, that half receives a factor $1/t$. If they occur in different halves multiply the entire row by $\sqrt t$, so neither half needs a denominator from them. A tangent row replaces one vector by its cross product with a coordinate axis and sets the half that omits this vector to zero. These directions span the tangent plane. The same clearing applies since this replacement is linear in the original vector. Thus every computed row is the reduction of a rational row obtained from an actual real tuple. Seeded parameter selection only chooses the minors. The check of the 16 upper-bound equations separately tests their coefficient matrix on the constant coordinate and the $3^5$ full tensor basis entries.

### A general upper bound and the facet question

The specific facet question within [Open problem 4](https://arxiv.org/pdf/1404.0738#page=11) has a short negative answer. Write $D=\prod_i d_i$ and $a=\sum_i(d_i-1)$. Every proper face satisfies

$$
                    \dim F\le D^2-2a-2 .
$$

Indeed take any support $L$ vanishing on the face, absorbing the constant into the trace. On unnormalized product projectors it is a polynomial linear in each of the $2n$ slots $x_i,\bar x_i$ separately. Choose local bases with the all-zero-index coefficient nonzero, possible since some pure product has positive value. All local first variations of $L$ vanish on the product rays of the face by nonnegativity. In the complex span of these variations we may vary each of the $2n$ slots independently. The changes $x_i\mapsto x_i+tBx_i$ and $x_i\mapsto x_i+itBx_i$ with real $t$ separate variations of the original and conjugate slots by taking complex combinations. These polynomial coefficient arrays represent complex linear tests on matrix entries, which on Hermitian matrices are the complexification of the real dual.

For any slot and nonzero index $j$ in it, take the variation replacing that vector by its $j$th coordinate times the zeroth basis vector. In the coefficient array of the variation, that slot has index $j$ throughout and the coefficient with all other indices zero is the chosen nonzero coefficient. Hence these $2a$ arrays and $L$ itself are independent, by inspection of entries with at most one nonzero index. They annihilate the entire face, giving the bound after trace normalization. Since $a>0$ for a nontrivial system, a face of dimension $D^2-2$ is impossible. The estimate need not be sharp.

## 2. A maximal polytope on three qubits

Put $h=\sqrt3-1$. With cyclic indices $1,2,3$, let

$$
 T(x,y,z)=\sum_i x_i y_i z_i + h\sum_i x_i y_{i+1} z_{i+2}.
$$

We use $1-T$. Write $x=(a,b,c)$ and $T=y^\top Mz$, where

$$
 M=\begin{pmatrix}a&hc&0\\0&b&ha\\hb&0&c\end{pmatrix}.
$$

Expanding and using $h^2+2h=2$ gives

$$
 \det(\|x\|^2 I-MM^\top)=(1-h^2)^2
 \left(\sum_{i\ne j}x_i^4x_j^2-6a^2b^2c^2\right).
$$

The six-term arithmetic-geometric mean inequality makes this positive except on axes or at equal absolute coordinates. The unit sphere minus these finitely many points is connected. At $(1,1,0)/\sqrt2$ the largest singular value is $\sqrt{(1+h^2)/2}<1$ by direct inspection. Continuity and the determinant test therefore give $\|M\|_{\rm op}\le1$ everywhere on the sphere.

On an axis equality $T=1$ occurs precisely when all three vectors are on that axis with signs of product one. This gives 12 triples. At equal absolute coordinates the absolute values of $y,z$ must also be uniform. Indeed replacing all coordinates by absolute values can only increase $T$, and the positive uniform $x$ gives a matrix $(I+hP)/\sqrt3$ with $P$ a cyclic permutation. Its top singular space is the constant line by equality in the triangle inequality. Thus the sign vectors $X,Y,Z$ of $x,y,z$ must satisfy

$$
 Z_i=X_iY_i,\qquad X_i Y_{i+1} Z_{i+2}=1.
$$

Each $X$ gives two choices of $Y$, since the three prescribed pair products of its signs multiply to one. All 16 solutions attain equality. These 28 points are linearly independent in tensor coordinates by the exact rank check in **Check.py**, reducing $\sqrt3$ to a root of $r^2=3$ in the same prime field. Thus the face is a simplex. Every strictly positive mixture of the 28 vertices requires all of them, since a decomposition must stay on this face.

### Maximality

Let $L$ be a supporting functional vanishing there and let $c_0$ be its constant coefficient. At an axis $i$ the derivative with respect to $x_j$, $j\ne i$, is zero for all four choices of the signs of $y_i,z_i$. Its four coefficients vanish separately. These are the coefficients of $x_j,x_jy_i,x_jz_i,x_jy_i z_i$. Permuting the differentiated variable proves the analogous statements for the other slots. Hence all linear terms, all off-diagonal pair terms and all triple terms with exactly two equal indices vanish. Values on the axis sign triples then force the three diagonal pair coefficients to be zero and the diagonal triple coefficient to be $-c_0$ for each axis.

Consequently $L-c_0(1-T)$ is a trilinear form supported on the six permutations of $(1,2,3)$. Its value and tangent derivatives vanish at the uniform positive triple. By homogeneity the three full gradients vanish there, so for each fixed index in any slot the remaining two coefficients add to zero. This makes the form a multiple of $\det[x,y,z]$. At the allowed signs

$$
 X=(-1,1,1),\qquad Y=(1,1,-1),\qquad Z=(-1,1,-1)
$$

its full gradient in the last slot must again vanish. The first two vectors are nonparallel, forcing that multiple to be zero. This proves maximality.

### Every simplex dimension from 8 to 27 occurs for maximal faces

The 28 contacts are nondegenerate minima on $(S^2)^3$. To see this write $A_i=x_i^2$. The parenthesis in the determinant formula equals

$$
 \sum_{\rm cyclic} A_1(A_2-A_3)^2 .
$$

It has positive definite Hessian on the sphere at every zero. At an axis the other two squared coordinates supply the quadratic part. At equal absolute coordinates the differentials of the $A_i$ separate tangent vectors and have sum zero. For unit $x$ the determinant is at most $1-\|M\|_{\rm op}^2$, so $1-T$ dominates half this determinant. This proves positivity of the Hessian along any direction with nonzero $x$ component. The test is cyclically invariant, so it covers all nonzero tangent directions by rotation of the slots.

In the 64-dimensional space of tests, all sufficiently small perturbations have a unique nearby critical point in a small neighborhood of each contact, depending smoothly on the test by the implicit function theorem. Choose these neighborhoods disjoint and small enough that these are strict local minima and that the test stays positive on their complement by compactness. The derivative of the map to the 28 critical values is evaluation at the original contacts, since the point derivatives contribute zero. This map thus has surjective derivative by the 28-point independence. By the submersion theorem we may prescribe all 28 values sufficiently close to zero. In particular we can keep any chosen sublist at zero and raise every other minimum slightly. This gives a nonnegative test with precisely those surviving contacts, moved slightly. Independence persists.

The certificate **Check.py** also finds nine of the original contacts whose value and tangent rows together have rank 63. Here the upper bound follows from $1-T$ itself. This rank lower bound persists under small motions of the nine. Keep these nine and any desired number of the remaining contacts at zero. Every support at the resulting face is unique up to scale by the derivative test, so each resulting simplex is maximal. Inside the original simplex every proper subface containing those same nine contacts is nonexposed, since the only possible support would vanish at all 28. This gives $2^{19}-1$ nonexposed faces there.

## 3. Classification of facial exposure

Discard one-dimensional factors. Every face of $S_1$ is exposed exactly when there is at most one remaining party, or the remaining format is $2\times2$ or $2\times3$ up to order.

For the positive direction, [the Horodecki criterion](https://arxiv.org/abs/quant-ph/9605038) describes the two small bipartite sets by simultaneous positivity of the matrix and its partial transpose. For one party just use the matrix itself. In such a set the minimal face at a point is given by retaining all its kernel inclusions, meaning each matrix must kill the corresponding kernel at the point. These conditions are exposed by summing the traces against the kernel projections. To see minimality, a short extension of the segment from any other such point past the chosen point still satisfies positivity, by positive definiteness on each kernel complement. Apply this at relative interior points of faces.

For the converse, we adapt the ten-point construction of [Ha and Kye, equations (4)–(7)](https://arxiv.org/pdf/1307.1362#page=4). The crucial issue is whether a facet of this simplex can be cut out by a single global support. We give the same obstruction in all three minimal formats.

### A common curve

Write $v_j(z)=(1,z,\ldots,z^j)$, with projective value the last coordinate line at infinity. Use these product curves $b(z)$.

| Format | Product vector | Linear conditions on product coordinates |
|---|---|---|
| $2\times4$ | $v_1(z)\otimes v_3(z)$ | $x_0y_{i+1}=x_1y_i$ for $0\le i<3$ |
| $3\times3$ | $v_2(z)\otimes v_2(z)$ | $x_i y_j=x_j y_i$ for all $i,j$ and $x_0 y_2=x_1 y_1$ |
| $2\times2\times2$ | $v_1(z)\otimes v_1(z)\otimes(1,z^2)$ | $(x_0y_1-x_1y_0)u_j=0$ for both $j$, and $x_0 y_0 u_1=x_1 y_1 u_0$ |

Here $x,y,u$ denote local nonzero vectors. In the last two rows the first conditions force $x,y$ proportional. Solving the remaining equations yields exactly the displayed curve in each case, with $x_0=0$ giving just the last coordinate lines. The sum of the squared moduli of these linear equations exposes the convex hull of the curve projectors. Write $P(z)=b(z)b(z)^*$ before normalization. Its entries include every $z^i\bar z^j$ for $0\le i,j\le4$, and no other monomials. Thus the real-valued polynomials of this bidegree bound are exactly the restrictions of real linear tests to $P(z)$. At infinity take the coefficient of $z^4\bar z^4$. Normalizing the projectors changes values by a strictly positive factor.

Set $A=120/343$. On this curve use the test

$$
 \left|\bar z(z^3-A)-z^2\right|^2.
$$

It equals one at infinity in the indicated convention. The zero set consists of the origin and

$$
 z=\omega^j r,\qquad j=0,1,2,\quad
 r\in\{-3/7,-5/7,8/7\},\qquad \omega=e^{2\pi i/3}.
$$

Indeed nonzero zeros have real $z^3$ and the signed radii satisfy $r^3-r-A=0$. Under $z=-1/w$ the zero equation becomes $1+Aw^3-|w|^2=0$, the Ha–Kye form with the additional projective point accounted for. Since a face of a face is a face, these ten atoms generate a face of $S_1$. They are linearly independent as projectors. Polynomials in $|z|^2$ of degree at most three interpolate the four orbit means. The functions $z|z|^{2k}$ and their conjugates for $0\le k\le2$ interpolate the two nonconstant Fourier modes on the three nonzero orbits by Vandermonde inversion. This argument complexifies the real linear tests, which preserves rank.

### A nonexposed facet

Drop the origin. The remaining nine atoms span an 8-simplex face. If a global supporting functional vanished there, absorb its constant into the trace to obtain a real polynomial $p(z,\bar z)$ on unnormalized projectors, nonnegative everywhere and of bidegree at most $(4,4)$. For real $x$ put

$$
 q(x)=\tfrac13\sum_{j=0}^2 p(\omega^j x,\omega^{-j}x).
$$

Only terms with $i-j$ divisible by three survive the rotation average, with $i,j$ here denoting monomial exponents. In particular the coefficients of $x^1,x^7$ vanish. At each of the three signed radii $q$ has a double zero or higher by nonnegativity. Its degree is at most eight, so

$$
 q(x)=(x^3-x-A)^2(Bx^2+Cx+D).
$$

The missing seventh power gives $C=0$, and the missing first power gives $2AD=0$. Therefore $p(0,0)=0$ too. Every such support contains the omitted vertex. This proves nonexposure, even within the curve face.

Larger formats contain one of the three small systems as a face by local subspace restrictions and fixing any unused parties to pure states. A support exposing the smaller simplex in the larger set would restrict to one exposing it in the smaller set. This proves the classification.

## 4. The dimension of the generic polytope

For local dimensions $d_i$ set

$$
 D=\prod_i d_i,\quad a=\sum_i(d_i-1),\quad r=D-a,
 \qquad M=\frac{a!}{\prod_i (d_i-1)!}.
$$

For a generic complex $r$-plane $U$ in the tensor space the polytope $\Pi$ generated by the normalized product projectors supported on $U$ satisfies

$$
                    \dim_{\mathbb R}\Pi=\min(M,r^2)-1.
$$

In fact every sublist of at most $r^2$ projectors is independent. Generic here means on a Euclidean open dense set of full measure. The conjugation in forming projectors makes this distinction relevant. In particular the simplex criterion is $M\le r^2$. The informal nonsimplicity assertion for $M\ge D$ in [Example 1](https://arxiv.org/pdf/1404.0738#page=5) fails, for example at $4\times4$, where $M=20,D=16,r=10$.

### A permutation lemma

Let $m\le r^2$ and let $(x_i)$ and $(y_i)$ be two lists of $m$ vectors in complex $r$-spaces, each with every sublist of size at most $r$ independent. Some permutation $\pi$ makes the $m$ tensors $x_i\otimes y_{\pi(i)}$ independent.

Choose any Young diagram $\lambda$ of size $m$ in the $r$ by $r$ square. By [Gamas's theorem, as stated by Berget](https://arxiv.org/pdf/0906.4769#page=2), the span of the permutations of $\bigotimes_i x_i$ contains the irreducible symmetric-group representation indexed by $\lambda$. Indeed one can partition the vectors into independent sets of its column lengths. The corresponding permutation span for the second list contains the representation of the transposed diagram by the same argument. These irreducibles are self-dual and transpose corresponds to twisting by sign. Their tensor product therefore contains the sign representation for the diagonal action. The alternating projector is nonzero on the product of the two spans. It must be nonzero on some pair of permuted generating tensors. Regroup the factors in pairs and undo the first permutation simultaneously. The resulting nonzero exterior product proves the lemma.

### From independent labelings to complex conjugate points

We give the geometric argument for any irreducible nondegenerate complex projective variety $X\subset\mathbf P^{D-1}$ of dimension $a>0$ and degree $M$ with $r=D-a\ge2$. In the application $X$ is the Segre variety, whose degree above follows by expanding the $a$th power of the sum of the hyperplane classes of its factors. The linear case $r=1$ is immediate.

By successive general hyperplanes and Bertini irreducibility reduce to an integral curve followed by one more general hyperplane. Nondegeneracy persists in the successive spans. Indeed another linear form vanishing on the reduced general section is a multiple on the variety of its defining form, since their quotient extends to a global regular function by the effective Cartier divisor property and is constant by projectivity. This also shows the final $M$ reduced points span their plane. By [Kadets, sectional monodromy in characteristic zero](https://arxiv.org/abs/1809.07293), hyperplane sections of this curve have full symmetric monodromy. These are a subfamily of the complementary sections of $X$, so the latter have full symmetric monodromy as well.

Over the open subset of the Grassmannian of transverse sections, the cover $B$ ordering all $M$ points is consequently connected. Being finite étale over a smooth base, it is smooth and irreducible. A general ordered section has every $r$ points independent. Indeed at least one such sublist exists since the section spans, and relabeling gives a nonempty open condition for each prescribed sublist. Intersect the finitely many open sets.

Put $m=\min(M,r^2)$. On $B\times\bar B$, pair identically labeled points from the section of $X$ and the independent section of its conjugate variety. For any specified $m$ labels the rank-$m$ condition on their paired tensors is open and nonempty by the permutation lemma, since we may reorder the second section. All these conditions hold simultaneously on a nonempty open set by irreducibility.

Finally the graph $(b,\bar b)$ is Zariski dense in this product. In local holomorphic coordinates a holomorphic function vanishing on $(z,\bar z)$ on an open patch has zero power series by independence of $z^\alpha\bar z^\beta$ as real-analytic monomials. Thus failure of the rank conditions on this graph lies in a proper real-analytic subset of measure zero, with empty interior. The conclusion descends through the finite ordering cover. On the graph the tensors are exactly vectorized projectors up to scale. For Hermitian matrices complex linear rank equals real linear rank, and trace normalization subtracts one for affine dimension. This proves the formula.

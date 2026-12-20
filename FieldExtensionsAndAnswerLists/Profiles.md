# Programming when locally identical objects become isomorphic

Informal proof for review. No priority claim.

Fix $r\ge2$ labels. For each subset $S$ of $m$ possible purchases let $\pi_S$ be a partition of the labels. At the empty set require the discrete partition. Require blocks only to merge as $S$ grows. No other compatibility is imposed.

**Theorem.** For each $r$ there are fixed objects over $\mathbb Q$, one per label, in each of the following three categories. Put $n=12r+2$.

* Finite étale algebras of dimension $n$.
* Smooth projective rational varieties geometrically isomorphic to $(\mathbb P^1)^n$.
* Integral multiplication tensors of format $n\times n\times n$, with comparisons over fields in either three independent general linear groups or three independent special linear groups.

Within each category all the objects are isomorphic over every completion of $\mathbb Q$. The tensors are even special-linearly isomorphic modulo every positive integer. Yet for **every** $m$ and every system of partitions as above, one can choose totally real multiquadratic fields $E_1,\ldots,E_m$ so that, over their compositum $F_S$ for $i\in S$, the isomorphism partition in all categories is exactly $\pi_S$. Here $F_\varnothing=\mathbb Q$.

For fixed $m,r$, even the entire table of degrees $[F_S: \mathbb Q]$ can be made identical across all prescriptions. The fields themselves can change. They supply coefficients for base change. A purchase does not report a bit about an unknown input.

## 1. Two six-point actions

Write $L=\mathbb Q(\sqrt{13},\sqrt{17})$ and $V=\operatorname{Gal}(L/\mathbb Q)$. Use the classical Klein four relation from [Lin, Shinder and Zimmermann, §2](https://arxiv.org/abs/2012.04806):
$$
 P=V\sqcup 2\cdot 1,\qquad Q=\coprod_{|H|=2} V/H .
$$
The first summand of $P$ is regular. Both sets have six points and every nonidentity element fixes two. Hence they are isomorphic on each cyclic subgroup, since the only nontrivial cyclic subgroups have order two. On all of $V$ their fixed sets have sizes two and zero.

Every decomposition group of $L$ is cyclic. This holds at unramified primes. At $13$ the other radicand is $4$ modulo $13$, at $17$ the other is $8^2$ modulo $17$, and at $2$ the number $17$ is a square. Both radicands are positive.

## 2. The fixed objects

Use additive notation for rational square classes. Fix a countably infinite list of distinct positive primes other than $13,17$. Let $U$ be their binary span and choose independent basis elements $e_2,\ldots,e_r$ from the list. Put $e_1=0$ and $W=\langle e_2,\ldots,e_r\rangle$. For $x\in U$, write $B_x$ for the two-point Galois set of square roots of a representative, with $B_0$ split. All choices below use only finitely many primes at a time.

Form the finite Galois set
$$
 D_i=2\cdot 1\ \sqcup\ (B_{e_i}\times P)
       \sqcup\ \coprod_{j\ne i}(B_{e_j}\times Q).
$$
Its size is $12r+2$. Over any completion we may replace $P$ by $Q$ equivariantly. The resulting set is independent of $i$.

For a finite-dimensional $A\le U$ let $F(A)$ adjoin the square roots of a basis of $A$. Then
$$
 D_i|_{F(A)}\simeq D_j|_{F(A)}
 \quad\Longleftrightarrow\quad e_i+e_j\in A.                 \tag{1}
$$
Indeed in a finite multiquadratic extension the sign characters are dual to the span of the defining square classes. For completeness, independence doubles the degree at each step. In the previous extension any element with rational nonzero square is a simultaneous eigenvector for the sign changes, hence proportional over $\mathbb Q$ to one of the square-root monomials, which have distinct characters. This proves induction and also the claim that exactly the classes in $A$ become squares.

The two signs for $13,17$ remain independent of all the other signs over $F(A)$. Take the subgroup $V$ acting just on those two roots in the common finite splitting field enlarged by $F(A)$. The $V$-fixed part of $D_i$ as a set with the remaining action is
$$
                         2\cdot 1\ \sqcup\ 2B_{e_i}.
$$
An isomorphism preserves this part. Cancellation of transitive orbit multiplicities recovers $B_{e_i}$, hence its character. Equality of the characters gives the right side of (1). Conversely, if $B_{e_i}$ and $B_{e_j}$ agree over $F(A)$, exchange their roles in the two displayed summands. This proves (1). The independent Klein group both makes the local tests agree and provides a global test that reads the label.

## 3. Realizing the partitions

For each unordered pair $i,j$ and each minimal nonempty set $T$ on which the two labels merge, create one block. Order its members $t_1,\ldots,t_k$. Take fresh independent prime classes $z_1,\ldots,z_{k-1}$ for this block outside $W$ and all other blocks. Give one vector to each purchase in $T$:
$$
       z_1,\ldots,z_{k-1},\qquad e_i+e_j+z_1+\cdots+z_{k-1}.
$$
For $k=1$ give just $e_i+e_j$. Let $A_a$ span all vectors given to purchase $a$ and use $E_a=F(A_a)$. A purchase with no vectors can use $\mathbb Q$.

The intersection of $\sum_{a\in S}A_a$ with $W$ is exactly the span of the pair differences of blocks contained in $S$. To eliminate the private coordinates of a block either all its vectors or none must occur. Conversely their full sum gives its difference. For any partition, the span of its within-block differences contains $e_i+e_j$ exactly for pairs in a common block. For instance map the $e_i$ to distinct basis vectors indexed by their blocks, sending the block of label 1 to zero. This kills all within-block differences and separates distinct blocks. Thus (1) gives precisely the requested partitions.

The same argument realizes **every increasing family of subspaces** $W_S\le W$ with $W_\varnothing=0$ as $W\cap\sum_{a\in S}A_a$. For each nonempty $T$ use a block for each basis element of $W_T$ in place of a pair difference. This stronger version explains why no extra compatibility restrictions occurred.

To keep all joint degrees fixed, make independent copies of the preceding vector constructions for **all** possible prescriptions for these fixed $m,r$. Include a copy of $W$ in each block of this direct sum. Each purchase takes the direct sum of its spaces in all prescriptions. Identify the desired copy of $W$ with the original $W$ and all other basis vectors with fresh independent primes. This selection changes no sum dimension, so it changes no joint degree. The objects from §2 stay fixed. This padding can be very large.

## 4. Why the three comparisons agree

Let $C_i$ be the finite étale algebra of $D_i$, the product of the fixed fields of its orbit stabilizers in a common splitting field. After scalar extension its geometric primitive idempotents give precisely the restricted set. Isomorphisms correspond to equivariant bijections by splitting and descent.

For the variety take the restriction of scalars of the projective line over $C_i$. Over a splitting field it is the product of projective lines permuted by $D_i$, and the exterior product of their degree-one bundles descends by permutation of the factors. This gives smoothness and projectivity. The product of the standard affine charts descends to the underlying affine space of $C_i$, proving rationality. A geometric isomorphism must permute the primitive rays of the nef cone: the Picard group is freely generated by the hyperplane classes of the individual factors, and intersecting with the coordinate lines shows that nefness is exactly nonnegativity of all coordinates. Conversely permutations give isomorphisms. For an isomorphism over the field in question the permutation of rays is equivariant. This proves the exact criterion for varieties.

Choose for each $C_i$ an integral basis of its product of rings of integers, using the two displayed singleton components as separate coordinates. Its multiplication tensor is integral. For a field, a triple of invertible maps satisfying $R(xy)=P'(x)Q'(y)$ gives an algebra isomorphism. Indeed $u=P'(1), v=Q'(1)$ are units since multiplication by either is invertible, and $x\mapsto u^{-1}R(x)v^{-1}$ is unital and multiplicative. Conversely an algebra isomorphism works in all three positions.

Every local algebra isomorphism at a finite prime preserves the maximal orders, by integrality over $\mathbb Z_p$. Thus all the integral discriminants have the same valuation at every prime, and they are positive since all factors are totally real. They are equal. Over any characteristic-zero field of comparison the matrix of an algebra isomorphism therefore has determinant $\pm1$, by the trace pairing. If necessary compose with the transposition of the two extra singleton components in the target. The resulting algebra map gives determinant one in all three modes. This correction also preserves the orders locally. Reduction at each prime power followed by the Chinese remainder theorem proves the simultaneous modulus assertion. This argument concerns this explicit class of tensors only.

## 5. An exact resource question

For the two fixed objects with $r=2$, let a monotone Boolean function $f$ with $f(\varnothing)=0$ specify when they become isomorphic. Restrict to the menus in §2, namely multiquadratic fields from $U$. Charge a menu the sum of $\log_2[E_a: \mathbb Q]$ over all purchases.

**Corollary.** The minimum charge is exactly the minimum number of rows of a binary monotone span program computing $f$, with nonzero target and rows labelled by purchases.

A span program accepts $S$ if its target lies in the span of all rows labelled in $S$. See the [standard definition in Pitassi and Robere, §2](https://www.cs.toronto.edu/~toni/Papers/pr-stoc18.pdf). Bases of $A_a$ give the rows and $e_2$ is the target by (1). Their total number is precisely the stated price. Conversely embed the finite vector space of any such program into $U$ with its nonzero target mapped to $e_2$, and take the field generated by each label's row span. The charge is at most the row count. This proves both inequalities. The claim is about the declared field menu and price, with no bound on the bit lengths of primes or on general isomorphism algorithms.

**The smallest comparison of two menus.** Take $e_2=[2]$ and suppose the two purchased fields are $\mathbb Q(\sqrt3)$ and $\mathbb Q(\sqrt6)$. Neither alone identifies the pair. Together they do, since $\sqrt6/\sqrt3=\sqrt2$. Replace the second by $\mathbb Q(\sqrt5)$. The two individual degrees remain two and the joint degree remains four. Neither purchase alone identifies the pair, but now even both together fail by independence of $[2],[3],[5]$.

A merger requiring purchase 1 or both 2 and 3 uses $e_2$, $z$, $e_2+z$ respectively. Each purchase is quadratic. The second and third give no merger individually and do give one jointly. If all three purchases must instead be jointly linearly disjoint, this example is impossible because the target cannot lie in two disjoint summands.

**Scope.** The constructions use classical finite Galois sets, the Klein four relation and span programs. The point of combining them here is the order of quantifiers. The rational objects are fixed before even the number of purchases is known. Every monotone partition system then occurs under actual composita, with local agreement built in and with an exact cost comparison in the binary case. The assertion gives no efficient size bound for realizing arbitrary menus.

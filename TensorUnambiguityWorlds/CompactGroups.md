# Table groups, compact groups and other isomorphism problems

## 1. What representation changes

For multiplication tables, group isomorphism reduces to GI by encoding the ternary multiplication relation as a colored incidence graph. Allowing individual constants or named subsets still permits the same construction. This extends to quasigroups, finite rings given by both operation tables, and arbitrary explicitly listed relations of bounded arity. A relation tuple has a vertex of its own color and one separately colored position vertex for each argument, linked to the tuple and the element. Use the [rigid path color encoding](EvenGraphs.md) so each comparison extends uniquely. Latin square isotopy uses three separate sorts for rows, columns and symbols. Thus either graph polarity gives the same polarity for these decisions. Both give search, exact counts and generators by pins. For the problem with arbitrary ordered pins as part of the input, coUP alone suffices by prefix completion.

There is also a much stronger reported result for **unexpanded groups given by multiplication tables**. [Qiao and Zhang, Theorem 9.1](https://arxiv.org/pdf/2612.33273#page=97) state a polynomial-in-group-order computation of the entire isomorphism coset. Taking that preprint theorem as given, ordinary table group isomorphism, existence of an odd automorphism and even table group isomorphism are in P in all the profiles. The sign tests require just a representative and the signs of generators. A generator list also detects nonidentity automorphisms. This invokes a separate preprint whose full proof is not audited here. The other results below are independent of it. A polynomial in group order can be exponential in the length of a compact presentation.

## 2. A compact group language with precisely the ordinary tensor polarities

Use a prime $p$ given in binary, finite-dimensional $\mathbb F_p$-spaces $E,F$ and a bilinear map $c:E\times E\to F$. On $E\oplus F$ put
$$
      (x,z)(y,w)=(x+y,z+w+c(x,y)).
$$
Bilinearity gives associativity by expanding the two sides. The identity is zero and the inverse has coordinates $-x,-z+c(x,x)$. Require that the alternating part $c(x,y)-c(y,x)$ have zero radical and span $F$ in its values, with $F\ne0$. Thus $F$ is both center and derived group. The exponent is $p$ for odd $p$ and four for $p=2$, by the power formula with central term $\binom j2 c(x,x)$ and polarization in the binary case. A basis and structure constants specify the group. All validity conditions are polynomial-time tests.

**Theorem.** Isomorphism in this model and $G$ are polynomial-time many-one equivalent. Both exact comparison counts are also intercomputable with known multiplicative corrections by polynomial-time transformations and exact division. This includes characteristic two. For context see [Grochow and Qiao](https://arxiv.org/abs/1907.00309) on tensor and group isomorphism.

### From compact groups to tensors

An isomorphism induces invertible $f,g$ on quotient and center. For odd $p$ it preserves the alternating part. For $p=2$ it preserves the square map $x\mapsto c(x,x)$. Conversely these requirements suffice. The discrepancy
$$
              d(x,y)=c'(fx,fy)-g c(x,y)
$$
is symmetric and in the binary case alternating as well. A lift $(x,z)\mapsto(fx,gz+h(x))$ needs $h(x+y)-h(x)-h(y)=d(x,y)$. Take $h(x)=d(x,x)/2$ in odd characteristic. In characteristic two take $\sum_{i<j}d(e_i,e_j)x_ix_j$. All other lifts add an arbitrary linear map $E\to F$, giving exactly $p^{\dim E\dim F}$ lifts per comparison.

The odd test is a named bilinear diagram. In characteristic two include the canonical tensor product map $E\times E\to E\otimes E$, the inclusion of the span of $x\otimes x$ and the restriction of the linearization of $c$ to that span. All auxiliary maps are forced. Use the basis of diagonal tensors and the symmetric off-diagonal sums for this span. This encodes square comparison exactly. [Components, Sections 2–6](../PrimeFieldsAndTensorStabilizerOrders/Components.md) turn either diagram into one ordinary comparison with count multiplier $(p-1)^2$. Incompatible primes or dimensions are immediate negative instances.

### From tensors to compact groups

Over general fields first reduce to prime-field ordinary comparison by [Components, Section 9](../PrimeFieldsAndTensorStabilizerOrders/Components.md), using restriction of scalars and loops and keeping the known ordinary count multiplier. Now take the bilinear tensor $T:U\times V\to W$ over the prime field, writing $m=\dim U,n=\dim V$. Replace $W$ by the span of the image after comparing image dimensions, and use the same convention on the target. If originally the dimension was $b_0$ and the span has dimension $r$, each restricted output map extends in $|\mathrm{GL}_{b_0-r}(p)|p^{r(b_0-r)}$ ways. Zero maps are allowed.

Choose spaces $A,B$ of dimensions $a>m+n$, $b>a+m+n$, for example using the smallest such integers. Put
$$
 \begin{aligned}
 E&=U\oplus V\oplus A\oplus B,\\
 F&=W\oplus(U\otimes A)\oplus(V\otimes B),\\
 c(x,y)&=(T(u,v'),u\otimes a',v\otimes b'),
 \end{aligned}
$$
with primes denoting coordinates of $y$. The commutator spans $F$. A vector commuting with everything has zero $U,V$ components by varying $a',b'$, then zero $A,B$ components by varying $u',v'$. This uses positive input dimensions.

The rank of the commutator with a fixed $x$ lies in four disjoint ranges.
$$
\begin{array}{c|c}
 (u,v) & \text{rank}\\ \hline
 (0,0) & [0,m+n]\\
 (\ne0,0)&[a,a+m+n]\\
 (0,\ne0)&[b,b+m+n]\\
 (\ne0,\ne0)&[a+b,\infty)
\end{array}
$$
Varying the two auxiliary components gives the lower bounds directly, and the remaining domain directions have dimension $m+n$. Hence $D=A\oplus B$, $U\oplus D$ and $V\oplus D$ are intrinsic. Modulo $[D,E]=(U\otimes A)\oplus(V\otimes B)$ their pairing recovers precisely $T$. Conversely any tensor comparison lifts blockwise with identity on the auxiliary spaces, preserving the cocycle itself. This proves decision equivalence.

For the count over a fixed tensor comparison compose off this blockwise lift. The residual map on $E/D$ and on $F/[D,E]$ is identity. In $D$, $A$ is the centralizer of $V\oplus D$ within $D$, and $B$ is the corresponding centralizer of $U\oplus D$. Their arbitrary invertible maps contribute $|\mathrm{GL}_a(p)|\,|\mathrm{GL}_b(p)|$, since they too lift blockwise with induced actions on the tensor products. Compose them off. What remains on $E$ is a shear $s:U\oplus V\to D$. The central action fixes $[D,E]$ pointwise by the commutator formula, leaving just a shear $t:W\to[D,E]$. Preservation of the alternating part or of the square map is linear in $s,t$ since $c(D,D)=0$. The nullity $k$ is obtained by equating coefficients, or for squares by testing basis vectors and their pairwise sums. The residual comparison multiplier is therefore
$$
       |\mathrm{GL}_a(p)|\,|\mathrm{GL}_b(p)|\,p^{k+\dim E\dim F}.
$$
All integers have polynomial bit length. This proves the count assertions and provides explicit maps in both directions.

## 3. Other exact transfers

* A tensor is an ordered triple of radical corners of a unital associative algebra, as in [Queries](Queries.md) with the second triple fixed. Conversely multiplication tensors recover unital algebra isomorphisms by the unit argument there. Thus these unrestricted ordinary algebra isomorphisms have exactly the $G$ profile.
* An explicitly listed diagram of vector spaces with named linear and bilinear maps has the same two ordinary polarities by [Components](../PrimeFieldsAndTensorStabilizerOrders/Components.md). Consequently ordinary linear code equivalence under a coordinate permutation reduces to $G$. Use the split coordinate algebra with its multiplication and the inclusion of the code subspace in it. An algebra automorphism is precisely a coordinate permutation. Replacing that multiplication by a named diagonal action on a separate coordinate module of rank one over the split algebra gives monomial equivalence on that module by permuting its lines and scaling independently. Attach the code inclusion there.
* For fixed odd prime fields an additional comparison concerns determinant one on the additive space of a special class-two group. The [oriented group reduction](../SLClassicalEquivalences/OrientedGroups.md) gives a many-one map into fixed-field special tensor comparison and a reverse fixed conjunction. Hence their **UP memberships are equivalent**, by concatenating the positive proofs, and their two-sided memberships are equivalent by full transcript simulation. A fixed conjunction alone would not justify the reverse coUP-only implication. At $p=3$ the additive determinant is also the permutation sign on elements. In fact elementary transvections act in cycles of length three or fix points, and negating one coordinate swaps $3^{n-1}$ pairs, an odd number. These generate the linear group. These fixed-field assertions should not be extrapolated from a failure of a uniform placement to a particular prime.

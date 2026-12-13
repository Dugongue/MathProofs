# From general to special linear isomorphism of three-tensors

Antoine Joux and Anand Kumar Narayanan ask in [Question 5.4 of ECCC TR24-122, revision 1](https://eccc.weizmann.ac.il/report/2024/122/revision/1/download/#page=15) whether general linear tensor isomorphism reduces in polynomial time to special linear tensor isomorphism. For the ordinary worst-case decision problems with variable dimension, **one extra coordinate per mode suffices** over every finite field. A second construction gives outputs of full flattening rank. We treat same-dimension queries and the separate issue of random pairs below.

Let $k=\mathbf F_q$ and let $A,B$ be trilinear forms on three distinguished copies of $k^n$, with $n\ge 1$. Write $A=B\circ f$ when $A(x,y,z)=B(f_1x,f_2y,f_3z)$. The groups $G_n=\mathrm{GL}_n(k)^3$ and $H_n=\mathrm{SL}_n(k)^3$ allow independent maps in the three positions. Write $\det f$ for the triple of determinants.

## One extra coordinate

**Theorem 1.** Let $\widehat A$ ignore the last coordinate in each copy of $k^{n+1}$, and likewise for $\widehat B$. Then

$$
 A\cong_{G_n}B \quad\Longleftrightarrow\quad
 \widehat A\cong_{H_{n+1}}\widehat B .
$$

The construction and the conversion of witnesses in either direction take polynomial time in $n$ and $\log q$ in the usual explicit field model.

**Proof.** Extend each $f_i$ by a one-dimensional block $(\det f_i)^{-1}$. This gives the forward implication.

For the converse, write $R_i(A)$ for the kernel of the $i$th flattening. These are precisely the vectors on which the form vanishes for all choices in the other two positions. The form descends to a form $A_0$ on the three quotient spaces. The padded radicals are $R_i(A)\oplus k$, so the quotient form is still $A_0$. Any padded isomorphism carries the three radicals onto their counterparts and gives an isomorphism $A_0\to B_0$. The original radical dimensions therefore agree mode by mode. Lift the quotient maps using complements and combine them with arbitrary linear isomorphisms on the radicals. These invertible maps give the required witness. Gaussian elimination suffices throughout, including for the zero form. $\square$

For a related use of zero padding over the integers, see Thomas Huffstutler, [Integral Tensor Isomorphism via Cubic Rings and Lattice Methods](https://arxiv.org/abs/2611.23186), on the passage from $2\times2\times2$ to $2\times3\times3$.

## Full flattening ranks

A form is *concise* if its three flattenings are injective. Direct sums split each of the three spaces simultaneously, with all mixed terms zero.

**Theorem 2.** There is a polynomial-time many-one reduction to special linear isomorphism of concise cubes of side $O(n)$. For concise inputs the output side is $n+3$.

**Proof.** First compare the three flattening ranks. If they disagree, output the fixed concise pair

$$
 x_1y_1z_1+x_2y_2z_2,\qquad
 (x_1y_1+x_2y_2)z_1+x_1y_2z_2 .
$$

The determinants of their $z$-slice pencils have two and one distinct projective zeros, respectively. This number is invariant under general linear changes of the three variables.

Otherwise take the quotient forms from Theorem 1 with common dimensions $r_i$. Set $a=\min_i r_i$ and $b_i=r_i-a$. To each form add $b_i$ copies of the block of shape $(1,2,2)$ with the singleton in position $i$, given in that order by $x_1(y_1z_1+y_2z_2)$. All sides now equal $a+2\sum_i b_i$. Finally add a scalar block $xyz$ and the block

$$
 W=x_1y_1z_2+x_1y_2z_1+x_2y_1z_1 .
$$

Every block is concise. On $W$ the diagonal maps with diagonals $(t,1),(1,t^{-1}),(1,t^{-1})$ preserve the form and have determinant product $t^{-1}$. The scalar block admits every determinant triple of product one. Together they realize every determinant triple in $(k^\times)^3$. Thus any general linear isomorphism of quotient forms extends, after correction on the added blocks, to a special linear isomorphism.

For the converse we recall the direct-sum argument using the centroid. For background on centers and decompositions see Huang, Lu, Ye and Zhang, [Centers of Multilinear Forms and Applications](https://arxiv.org/abs/2110.07915). For a concise form $T$, the centroid consists of tuples of endomorphisms $u$ satisfying

$$
 T(u_1x,y,z)=T(x,u_2y,z)=T(x,y,u_3z).
$$

Two such tuples commute. Indeed, applying $u_1v_1$ or $v_1u_1$ in the first position gives $T(x,u_2y,v_3z)$ in both cases, so injectivity gives equality of the operators. The other positions are identical. Moving both operators between slots now shows that the centroid is closed under composition.

The projections of a direct sum belong to the centroid. Conversely, pairwise orthogonal centroid idempotents summing to the identity give a direct sum by taking their images, since moving one projection to a different block kills each mixed term. Two decompositions therefore have a common refinement given by products of projections. Splitting until indecomposable terminates by dimension, and any two such final decompositions coincide up to reordering, since neither admits further refinement. An isomorphism consequently preserves the multiset of isomorphism types of indecomposable summands. Cancel the added multisets to obtain isomorphic quotient forms and lift as in Theorem 1. The reduction itself never needs to compute indecomposable summands. $\square$

## The smallest concise correction block

Call a concise cube a universal correction block if its automorphisms realize every determinant triple. This permits correction of **each specified witness** by an independent automorphism on the added summand. The minimum side, allowing the empty block, is as follows.

| Field | Minimum side |
| --- | ---: |
| $q=2$ | $0$ |
| $q=3$ or even $q>2$ | $2$ |
| odd $q>3$ | $3$ |

The lower bound concerns this type of block. It imposes no restriction on other reductions.

**Proof.** Over the binary field there is nothing to adjust. For $q>2$ a concise scalar block requires determinant product one, so side one fails. Over $\mathbf F_3$ the diagonal form $x_1y_1z_1+x_2y_2z_2$ admits every triple of product one by scaling the first coordinate in each space. Simultaneously swapping the coordinates in all three spaces changes the product to $-1$, giving all triples.

In even characteristic the block $W$ alone suffices. Given $(d_1,d_2,d_3)$, put $r=d_1d_2d_3$ and choose $a_i$ with $a_i^2=d_i/r$. Squaring is bijective, so $a_1a_2a_3=1/r$. The maps $\operatorname{diag}(a_i,ra_i)$ preserve $W$ and have the desired determinants.

Now suppose $q>3$ is odd. For any concise cube of side two, write $M(z)$ for its matrix of slices in the third mode. The binary quadratic $Q(z)=\det M(z)$ is nonzero as a polynomial. Otherwise the two basis slices have rank one, and the determinant of their sum being zero forces either their left or their right factors to be proportional. This contradicts conciseness. Every automorphism satisfies
$$
                  Q(g_3z)=(\det g_1\det g_2)^{-1}Q(z).
$$
If the symmetric matrix of $Q$ is nonsingular, taking determinants of this congruence gives $(\det g_1\det g_2\det g_3)^2=1$. If it is singular, $Q$ is a nonzero multiple of the square of a linear form over $k$, forcing $\det g_1\det g_2$ to be a square. Each condition misses some triple. The side-three construction in Theorem 2 proves the matching upper bound. $\square$

## Keeping the dimension fixed

For $\delta\in(k^\times)^3$ let $(D_\delta)_i=\operatorname{diag}(\delta_i,1,\ldots,1)$. Only the second input changes in the following exact decision reduction.

$$
 A\cong_{G_n}B \quad\Longleftrightarrow\quad
 \bigvee_{\delta\in(k^\times)^3} A\cong_{H_n}(B\circ D_\delta).
$$

Indeed, given $A=B\circ f$, take $\delta=\det f$ and $h=D_\delta^{-1}f$. Conversely any witness $h$ gives $f=D_\delta h$. These $(q-1)^3$ nonadaptive queries cost polynomial overhead for fixed or polynomially bounded $q$. The first input retains its original distribution. A running-time guarantee averaged over uniform first inputs with the worst case over second inputs therefore transfers by summing the costs.

**Planted search.** Let $A$ be uniform and $B=A\circ f^{-1}$ for an independent uniform $f\in G_n$. Choose $\delta$ independently and uniformly. With probability $(q-1)^{-3}$ we have $\delta=\det f$. Conditional on this event and on $\delta$, the element $h=D_\delta^{-1}f$ is uniform in $H_n$, independent of $A$, and $B\circ D_\delta=A\circ h^{-1}$. An algorithm returning a witness within a given time budget on a fraction $\alpha$ of planted special linear pairs, including its internal randomness, therefore gives success at least $\alpha/(q-1)^3$ in one trial. Use the same time limit on all classes and check every returned map for invertibility and the original tensor equality.

For a fixed isomorphic pair, one can also compose the adjusted target with fresh uniform $s\in H_n$. When $\delta$ matches the determinants of a fixed witness $f$, the hidden map $s^{-1}D_\delta^{-1}f$ is uniform in $H_n$, and a returned witness $h'$ lifts to $D_\delta s h'$. Thus independent trials amplify the conditional success for that source. The mean $\alpha$ alone gives no per-source lower bound.

**Scope.** The hyperdeterminant application in [Section 5](https://eccc.weizmann.ac.il/report/2024/122/revision/1/download/#page=13) concerns distinguishing random pairs. Padding produces highly structured tensors. In Theorem 1 the three new axes even give a common zero of all first partial derivatives of the trilinear form. In the target-only experiment the other determinant classes can cancel a two-sided distinguishing advantage, and a failed search cannot certify nonisomorphism. These reductions by themselves establish neither average-case hardness of evaluating the hyperdeterminant nor a faster algorithm for ordinary tensor isomorphism.

# Determinant information inside large simple factors

Let $k=\mathbb F_q$ be fixed and $m=q-1$. Consider a comparison of finite systems of based spaces, vectors, linear maps and bilinear maps over $k$. One distinguished role is $V=K^t$ over a specified finite extension $K/k$, with all comparisons on this role $K$-linear. Mark the field and its action to enforce this convention. We give a deterministic polynomial-time test and construction on such a pair. Our main use is on the **simple constituents of a linearized transporter**, where the comparison on $V$ can span the entire matrix algebra.

The test detects commuting full matrix algebras that jointly generate $\operatorname{End}_K(V)$ after scalar extension. Their number can grow, they can be permuted, and individual algebras need not descend to $K$. Recovering the effect of their permutation is essential even when all their individual determinant exponents vanish modulo $m$.

## Theorem

Write $N$ for explicit input length and fix a constant $C$. The test below produces on each side an unordered decomposition into tensor factors of dimensions $d_i\ge2$ with $\prod_i d_i=t$, or reports that the test does not apply. Define

$$
 e=\mathop{\mathrm{lcm}}_{i: \ d_i>C\log_2(N+2)}
       \frac{m}{\gcd(m,t/d_i)}
$$

with empty lcm one. On success there is a polynomial-size system of additional marks forcing a distinguished $k$-line to have multiplier

$$
                  (\det_k g)^e
$$

for the actual comparison $g$ on $V$. **Every original comparison extends.** The construction gives all of $\det_k g$ when $e=1$. The marks can be used on many simple constituents at once without choosing any of the comparisons independently.

For a raw bilinear tensor take $K=k$ and apply the test directly to each of the three modes. If $e=1$ on all three, pin the three resulting lines to the requested multipliers and pack the system into one ordinary same-field tensor comparison. Dualized modes use inverse multipliers. If the source passes and the target fails an invariant structure test, ordinary comparison is already impossible. The [nonsplit example](Nonsplit.md) gives an infinite family with this property of the source, against arbitrary targets of the same format.

## Finding the factors

In each original system compute the infinitesimal automorphisms. These are the linear equations obtained by substituting identity plus $\epsilon$ times an unknown map in each role and working modulo $\epsilon^2$. For example a bilinear operation $B$ gives $Z B(x,y)=B(Xx,y)+B(x,Yy)$. Project to $V$, take the $K$-span and form the span $\mathfrak d$ of commutators there. This is a Lie algebra. Indeed derivations are closed under commutators, projection preserves brackets and brackets are bilinear. All these operations commute with conjugation by any system comparison. Pinned field elements ensure $K$-linearity on $V$.

Compute the centroid of $\mathfrak d$ by linear equations, requiring $c[x,y]=[cx,y]=[x,cy]$. Test that it is a product of finite extension fields of $K$. Require its dimension $h$ to satisfy $1\le h\le\log_2 t$. These and subsequent explicit finite algebra calculations use the standard polynomial-time algorithms in fixed characteristic, for instance the [finite algebra algorithms cited by Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). One may view the algebras over the fixed ground field, retaining the given scalar embeddings. For constructing finite fields in fixed characteristic see [Shoup](https://www.shoup.net/papers/detirred.pdf).

Over a common finite extension $L/K$ split these centroids on both sides. Take the degree to be the lcm of the component degrees over $K$ from both systems. It is at most the product of these degrees, hence at most $2^{2h}$ after rejecting unequal $h$. Write $F$ for the $|K|$-power Frobenius. Over $L$ take the images in $\mathfrak d_L$ of the primitive centroid idempotents. They are ideals with zero mutual brackets by the centroid identities. Form their unital associative envelopes $A_i\subseteq\operatorname{End}_L(V_L)$ by linear span and multiplication.

Require each $A_i$ to be a full matrix algebra $M_{d_i}(L)$ with $d_i\ge2$, and require the multiplication map $\bigotimes_i A_i\to\operatorname{End}_L(V_L)$ to be an isomorphism. One first checks the product of dimensions to avoid large allocations. The factors commute, so ordinary basis products and rank tests suffice. Conjugation by an actual comparison permutes the factors, preserving dimensions and commuting with the Frobenius permutations on their indices. Reject mismatched orbit lengths with dimensions. The case $t=1$ is handled directly by a norm.

## Coordinates compatible with Frobenius

On an orbit of length $l$, choose matrix units in a representative $A_i$ over the fixed field of $F^l$. This is possible and effective. Row reduction of the subspace of matrices gives an $F^l$-fixed basis by uniqueness of reduced row echelon form. The descended algebra becomes a full matrix algebra on extension, so has zero radical and center the fixed field by scalar extension and the centralizer equations. Over a finite field it is split by the finite division ring theorem. Use the same explicit algebra algorithms to find matrix units. Use their successive Frobenius images on the other factors in the orbit.

Put $D_i=L^{d_i}$ with standard coordinates. Choose any order of the factors on each side. There is an intertwining isomorphism

$$
 B: \bigotimes_i D_i\longrightarrow V_L
$$

for the product of the matrix unit actions. It can be taken Frobenius compatible, where the source action is entrywise Frobenius followed by the Frobenius permutation of the tensor slots. Indeed the simultaneous image of all first diagonal matrix units is a line fixed as a subspace by $F$. Its normalized echelon vector is fixed. Applying the products of the matrix units $E_{a_i1}$ to this vector gives the columns of $B$ with the asserted property. Make the analogous choice $B'$ on the target. The ratio $b=\det B'/\det B$ lies in $K^\times$. Frobenius changes each determinant by the sign of the corresponding tensor-slot permutation on product bases. The signs agree because the dimension-labelled cycles agree, and a relabeling conjugates the basis permutations.

Given an original comparison, let $\sigma$ be its factor matching. There are invertible $f_i:D_i\to D'_{\sigma i}$ with

$$
 B'^{-1}g_L B=P_\sigma\bigotimes_i f_i,\qquad f_{Fi}=F(f_i).
 \tag{1}
$$

Here $P_\sigma$ puts the tensor slots in target order. To prove the assertion first implement the conjugation on one representative per orbit by a matrix intertwiner, using the corresponding two chosen matrix unit coordinate systems. The induced isomorphism of full matrix algebras intertwines $F^l$ and is therefore defined over its fixed field. The intertwiner equations have a one-dimensional solution space spanned by an invertible matrix, by uniqueness of the natural simple module and its scalar commutant. They give such a matrix over the fixed field. Propagate by Frobenius around the orbit. The product implements the same conjugation on the full algebra as the left side, so differs by one scalar. That scalar belongs to $K^\times$ by Frobenius compatibility. Absorb it into an orbit by multiplying one representative by a scalar whose norm from the degree $l$ field to $K$ equals the required adjustment and propagating it. The finite field norm is onto. Only existence is needed here.

## The actual line construction

We describe marks with permutable indices. All spaces and maps over $L$ are used over $k$ with the field $L$ pinned pointwise and scalar actions marked. The comparison on $V_L$ is forced by $V\to V_L$ and scalar multiplication. Include a set of factor indices with dimensions as colors, the permutation $F$ on that set, and every subset of the set with its membership relation. Maps on the $D_i$ are constrained by the $k$-linear Frobenius maps $D_i\to D_{Fi}$. Include the tensor products for all subsets with the usual merge maps for disjoint subsets, reordering to the chosen slot order. Use a pinned unit for the empty subset. Identify the full product with $V_L$ by $B$ and $B'$ on the two sides. These marks force (1) in every comparison, since pure tensors span. Conversely (1) extends to all these maps. The total dimension over $L$ is $\prod_i(1+d_i)\le t^2$ and the number of ordered disjoint subset pairs is $3^h$. In particular no list of $h!$ matchings is constructed.

For each small $d_i$ read $\det_L f_i$ on the top exterior line. Use all exterior grades and multiplication by degree one, whose images span. The total dimension cost per factor is $2^{d_i}$. Raise the multiplier to the power $et/d_i$ by ordinary line multiplication. For each large factor use a pinned line with multiplier one instead. The omitted factors together satisfy

$$
 \prod_{i\text{ large}}(\det_L f_i)^{et/d_i}
   =\prod_{\mathcal O\text{ large}}
       \left(\prod_{i\in\mathcal O}\det_L f_i\right)^{et/d_{\mathcal O}}.
$$

The inner product on each Frobenius orbit belongs to $K^\times$. After the norm to $k$ its indicated power is one by the choice of $e$. The entire product may thus be omitted **after taking the norm**. Individual extension-field determinants need not have exponent dividing $m$.

For the sign calculation assign to each distinct pair the integer

$$
 \alpha_{ij}=e\,\frac{t}{d_i d_j}\binom{d_i}{2}\binom{d_j}{2}.
$$

Take another family of lines indexed by subsets, using the just constructed lines at singletons. Give the multiplication from disjoint subsets $U,W$ to their union the constant

$$
 (-1)^{\sum_{i\in U,\ j\in W,\ i>j}\alpha_{ij}}
$$

in the chosen bases on each side. The empty line is pinned. Thus the multiplier on any subset equals the product of its singleton multipliers times the sign from all inversions of $\sigma$ within that subset weighted by $\alpha_{ij}$. Indeed the ratio of the two structure constants contributes precisely the inversions across the split, and the other inversions are internal. This formula satisfies every split simultaneously. An adjacent swap of slots of dimensions $a,b$ has $\binom a2\binom b2$ inversions on the two-factor product basis, repeated $t/(ab)$ times. Sorting by adjacent swaps therefore proves that the full line has exactly the required factor $(\det P_\sigma)^e$.

Multiply by the constant $b^e$ using a link of coefficient one on the source and $b^e$ on the target. The full multiplier is in $K^\times$ by (1) and the orbit products. Raise it to $(|K|-1)/(q-1)$ with repeated squaring on lines and mark the inclusion of a $k$-line by $1\mapsto1$. The exponent has polynomial bit length. The resulting multiplier equals $(\det_k g)^e$ by the determinant of a Kronecker product and the norm formula. This proves the theorem in every characteristic.

For implementation, each index set uses the coordinate algebra over $k$ with primitive idempotents permuted, and each relation uses its zero-one matrix. An ordered pair of argument indices is represented by a separate occurrence index with its two projections. Take direct sums of the indexed spaces, with the idempotents acting as projections. At each map occurrence take copies of the argument and output spaces, linked by linear inclusions into their underlying sums. Use the maps in direct sum, setting cross terms to zero. This forces precisely the indicated compatible maps on the summands. Named linear and bilinear data can then be [packed into one ordinary TI comparison](../TensorVolumeReduction/Branch.md#packing-the-named-data).

## Incorporation in determinant projection

In [the projection construction](../TensorVolumeReduction/Projection.md) attach the actual simple roles for **all** constituents before computing infinitesimal automorphisms here. In its notation these roles are the first columns of the simple components of $E/J$, forced by the embeddings of $E$ and $PE$ and their quotient maps. The actual comparison on each such role is $r_j$, linear over $K_j$. Use the same original system with all these role links on both sides when forming the infinitesimal equations. For a successful factor calculation take $e_j$ as above, retain $e_j=1$ on the original small factors, and use $e_j=m$ if there is no information. The trivial power $m$ requires no marks.

For clarity write the original log determinants as $c+Dz$ and the necessary equations as $Az=b_0$, over $\mathbb Z/m$. The following enlarged sufficient test gives a **single ordinary TI comparison** for a requested log triple $\tau$ with the same realized source subgroup $H$ (denoted by $L$ there) used for correction.

$$
 D\{u:Au=0,\quad e_j u_j=0\ \text{for every }j\}\ \subseteq\ H.
$$

Use free lines for the guessed $z_j$ and equate their $e_j$ powers to the actual lines constructed above. Retain $Az=b_0$ and $c+Dz=\tau$. A desired genuine comparison extends by its true values. In the other direction the difference from the actual vector lies in the displayed kernel, so a source self-comparison corrects the discrepancy on the original tensor. In particular this is a polynomial test on the raw pair. It permits large absolutely simple factors with no small invariant subspaces. Its success on every input is not asserted.


## An absolutely simple role with two genuine signs

Over $\mathbb F_3$ take $d\ge 6$ congruent to two modulo four and prime to three. In the following tensor system let $V=U\otimes U$, $U=k^d$. Mark the subspace of bilinear forms on $V$ spanned by products of one alternating form on each $U$. This is a system of the specified kind. One may include the tensor square of $V^\vee$ with its product map, and the inclusion of the space of forms, without naming either factor $U$.

The role $V$ spans a full matrix algebra under actual self-comparisons because all $a\otimes b$ for invertible $a,b$ occur. Indeed transvections minus identity give the off-diagonal matrix units and their products give the diagonal units. Consequently $V$ remains simple over the algebraic closure. Every linearization algebra containing those self-comparisons has full matrix image on this role.

The projected infinitesimal algebra on $V$ is precisely the set of $P\otimes 1+1\otimes Q$. Inclusion of these elements follows from the two independent general linear actions. For the converse let $X$ be an infinitesimal map. Each marked bilinear form vanishes on $(v,v)$ for decomposable $v$. The derivative forces its value on $(v,Xv)$ to be zero, since the forms are symmetric and two is invertible. Taking $v=u\otimes w$, the alternating evaluations span the annihilators of $u$ and $w$ separately for nonzero vectors. Hence

$$
 X(u\otimes w)\in U\otimes w+u\otimes U .
$$

For a basis vector $e_i\otimes e_j$ only entries retaining $i$ or $j$ can occur. Replacing $e_j$ by $e_j+e_l$ shows that the coefficient changing $i$ to a different first index is independent of $j$, and likewise for changes in the second slot. Subtract these off-diagonal actions. For the remaining diagonal entries $x_{ij}$ testing $(e_i+e_k)\otimes(e_j+e_l)$ gives $x_{ij}+x_{kl}=x_{il}+x_{kj}$. Thus they are row plus column constants, as required.

The derived algebra is the direct sum of two copies of $\mathfrak{sl}_d$, since the characteristic does not divide $d$. Each is perfect with scalar centroid. Indeed a centroid element commutes with the adjoint action of the traceless diagonal matrices, whose nonzero root spaces are distinct and one-dimensional here. The bracket of $E_{ij}$ and $E_{jk}$ for distinct indices makes their centroid scalars equal to that of $E_{ik}$. Varying the indices gives a common scalar, and brackets with $E_{ji}$ cover the traceless diagonals. Perfection kills off-diagonal centroid maps between the two ideals. The test therefore finds exactly the two factors and $e=1$ at arbitrarily large $d$. Each individual determinant contribution is trivial because $d$ is even. Yet interchanging the factors is an allowed self-comparison with determinant $(-1)^{\binom d2}=-1$. The subset signs retain precisely this distinction.

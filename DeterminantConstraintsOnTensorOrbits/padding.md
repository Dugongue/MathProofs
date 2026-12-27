# A smallest concise summand for prescribing three determinants

Use ordered modes, with the ordinary tensor product action. Call a tensor concise if every one-mode flattening has full rank. We seek a **fixed concise summand** whose stabilizer can realize every determinant triple over every field. This requirement keeps padded inputs concise and allows exact control even when the input already contains copies of the summand.

## The optimal format

Take the integral tensor
$$
P=e_1 f_1 z_1+e_1 f_2 z_2+e_2 f_1 z_3
$$
of format $(2,2,3)$, suppressing tensor product symbols. Over every field its stabilizer maps onto the determinant triples with a group section. No nonzero concise three-tensor of smaller total mode dimension does so uniformly over fields. In fact over the reals no smaller format even gives surjectivity on points.

Indeed its third slice space is the hyperplane of matrices with bottom right entry zero. Its annihilator is the line of the product of the two last coordinate functionals. Preserving that line requires and suffices that both mode matrices be upper triangular. The third map is uniquely the inverse transpose of the induced action on the slice space. If the diagonal entries of the first two maps are $(a,b),(c,d)$, the determinants are
$$
(x,y,z)=(ab,cd,(a^2b c^2d)^{-1}).
$$
Set $a=1$, $b=x$, $c=(xyz)^{-1}$ and $d=y/c$ with zero off-diagonal entries. This gives the section. Over the field of $q$ elements each prescribed fiber has size $q^2(q-1)$.

For minimality, a mode of dimension one forces a square invertible matrix in the other modes by conciseness, imposing $x^n yz=1$ with the scalar in the first mode. The only remaining smaller case is $(2,2,2)$. Its binary determinant pencil is nonzero, since two independent rank-one matrices spanning a singular pencil must share a left or right factor, contradicting conciseness. If the discriminant is nonzero it transforms by $(xyz)^2$, excluding surjectivity over the reals. In the repeated-root case choose an invertible slice and normalize it to the identity. Subtracting a scalar multiple of it from the other slice gives a nonzero nilpotent matrix up to similarity, since the characteristic polynomial has a repeated real root. Thus the pencil is equivalent to the span of $I,E_{12}$. Interchanging columns gives the tensor
$$
e_{211}+e_{121}+e_{112}
$$
up to choice of third basis. In each mode the unique singular contraction line forces the mode map to preserve the first basis line. With diagonal entries $(a_i,b_i)$, preservation of the three displayed words implies $b_iprod_{j
e i}a_j=1$. Hence all determinants $a_i^2/prod_j a_j$ have the same sign. This completes the lower bound.

## Cancellation and exact multiplicity

For any two concise three-tensors $T,T'$ of the same format over a field, the following are equivalent.

* They are ordinarily isomorphic.
* $Toplus P$ and $T'oplus P$ are special-linearly isomorphic.
* The padded tensors admit an isomorphism of every prescribed determinant triple.

Over a finite field, write $r$ for the number of indecomposable summands of $T$ isomorphic to $P$. For **each** triple $delta$ one has
$$
|operatorname{Iso}_{delta}(Toplus P,T'oplus P)|
=(r+1)q^2(q-1)|operatorname{Iso}_{m GL}(T,T')|.
$$
In particular the multiplicity correction depends only on the source. One can instead append $s$ copies, for any positive integer $s$, replacing the factor by
$$
rac{(r+s)!}{r!}rac{[q^2(q-1)^4]^s}{(q-1)^3}.
$$

Here are the decomposition details. Use the centroid of triples of endomorphisms acting identically on the tensor when applied one mode at a time. It is a commutative algebra. Indeed for two triples $A,B$ and distinct modes $i,j,k$,
$$
A_i B_i T=A_i B_j T=B_j A_k T=A_k B_i T=B_i A_i T.
$$
Conciseness gives commutation, and moving the two operators to another mode in succession gives closure under products. An idempotent splits each mode into image and kernel and the defining equalities kill all mixed components. Conversely any direct splitting gives these idempotents. Repeatedly split the identity into orthogonal nonzero idempotents until primitive. This terminates by dimension, and multiplying any two such decompositions together gives a common refinement, proving uniqueness. Thus every isomorphism permutes indecomposable blocks and restricts to an isomorphism on each. The tensor $P$ is indecomposable since a split would require two concise blocks of first and second dimensions one, forcing third dimension two in total.

This proves cancellation. The section adjusts any lifted isomorphism on the added block to the desired determinants. For isomorphic inputs the ordinary count increases by the factorial ratio for matching the copies and the order of the stabilizer of $P$ for each added copy. All determinant fibers are equipotent by the section. For nonisomorphic inputs both counts vanish.

## Consequence for arithmetic

A single summand of total dimension seven erases every special-linear distinction inside any ordinary concise orbit, simultaneously over all extension fields. In particular the multiplication tensors in the companion note on norm obstructions are concise by the unit identities. Their entire local-global kernel, including its arbitrarily large elementary abelian factors, becomes one rational special-linear orbit after adding this same summand. Ordinary inequivalence always survives. The minimality statement concerns surjectivity for the summand itself and makes no claim about unrestricted reductions.

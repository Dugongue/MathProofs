# Subexponential auxiliary tensors cannot hide a duplicated matrix

Let $A,B$ be finite rectangular matrices over any field $K$, with positive sizes. Define
$$
 T(A)=\sum_{i,j} A_{ij}e_i\otimes e_i\otimes f_j\otimes f_j.
$$
Tensor equivalence means independent invertible changes on each of the four labelled legs. Products $\boxtimes$ group corresponding legs. Matrices are monomially equivalent if they agree after row and column permutations and nonzero independent row and column scalings.

**Theorem.** Along any unbounded sequence of positive integers $n$, suppose
$$
 T(A)^{\boxtimes n}\boxtimes C_n
 \simeq
 T(B)^{\boxtimes n}\boxtimes D_n
$$
where $C_n,D_n$ are nonzero four-leg tensors, each leg of dimension $\exp(o(n))$. Then $A,B$ are monomially equivalent.

Neither equality of the auxiliaries nor restrictions on the two supports are needed. In particular if the matrices are inequivalent, there are constants $\epsilon>0$ and $n_0$ such that every comparison at any $n\ge n_0$ has at least one auxiliary leg of dimension at least $\exp(\epsilon n)$. Otherwise choose a sequence with logarithmic rate tending to zero.

This proof develops complete additive invariants on connected matrices using two different partitions of the labels. On a full matrix, meaning one with no zero entries, the relevant partitions come from translation symmetries of the projective rows and columns. On an arbitrary matrix they come from identical neighborhoods in the support. In both steps it matters that a partition can have large classes.

As in [the equal-catalyst result](AllMatrices.md), equality of ambient dimensions and of individual minimal leg dimensions gives, after taking $n$th roots, equality of sizes and of the numbers of nonzero rows and columns. This uses multiplicativity of flattening ranks and the fact that auxiliary ranks are between one and the corresponding ambient dimensions. Zero matrices are immediate. Remove zero rows and columns and pass to minimal leg spaces. No matrix in the remainder has a zero row or column. All logarithms in the proof are to base two.

## 1. Translation symmetries of a full matrix

Let $F$ be full, with row set $I$ and column set $J$. Its projective row multiset lies in
$$
 G_J=(K^\times)^J/K^\times ,
$$
the quotient by common scaling. Equip it with the empirical probability $\mu$, counting all repetitions. Let $H$ be the subgroup of translations preserving $\mu$. It is finite because translation acts freely on the finite nonempty support. Partition the row labels by the $H$-orbits of their projective points. Each class $X$ consists of one freely transitive orbit with some common multiplicity $a_X$ at each point. Likewise use the column probability and its subgroup $L$ for the column classes $Y$, with multiplicities $b_Y$. These partitions are intrinsic under monomial equivalence. Common column scalings translate the row multiset and permutations simply reorder coordinates.

Under Kronecker products both probability laws multiply and the period groups $H,L$ become direct products. Indeed the projective product map taking two row classes of vectors to the class of their Kronecker product is an injective group homomorphism, by fixing each coordinate in turn. Any period in the ambient group is a ratio of two support points and hence is in the image. Projecting the laws proves the assertion. Thus the classes, with their full label multiplicities, multiply.

There is a canonical pairing $H\times L\to K^\times$. Write $h\in H$ as the projective ratio of rows $i',i$, and $l\in L$ as the projective ratio of columns $j',j$. Put
$$
 \beta(h,l)=\frac{F_{i'j'}F_{ij}}{F_{i'j}F_{ij'}}.
$$
For fixed column representatives it is the ratio of two coordinates of $h$, and for fixed row representatives it is a ratio of two coordinates of $l$. Hence it is independent of representatives and multiplicative in each argument. Write $U,V$ for the quotients of $H,L$ by the left and right radicals of this pairing. The resulting pairing of $U,V$ is perfect with values in $K^\times$. Indeed each group embeds in the character group of the other, and a finite abelian group has at most its order many such characters by cyclic decomposition. Equality follows on both sides. Under products the paired groups split into the two factors, by the cross-ratio formula.

The rectangle over any pair of classes $X,Y$ is monomially equivalent to the table $(\beta(u,v))_{u\in U,v\in V}$ with every row repeated $|X|/|U|$ times and every column repeated $|Y|/|V|$ times. To see this, normalize one row and one column of the rectangle to ones and use the cross-ratio formula with those bases. A matrix having just one class on each side will be called **transitive**. Each such rectangle is transitive, by translation in the displayed character table. Two transitive matrices are monomially equivalent exactly when their two sizes and their groups $U$ up to isomorphism agree. Indeed their columns are the full character groups of $U$ with uniform multiplicity. This includes a constant matrix, where $U$ is trivial.

## 2. An intrinsic Cartesian graph for full matrices

On the row classes set
$$
 w(X,X')=\sum_{g\in G_J}\sqrt{\mu(g)\mu(tg)},
$$
where $t$ is the ratio of a projective point in $X'$ to one in $X$. Changes of representatives multiply $t$ by a period, so the weight is well defined. It is symmetric, strictly positive and at most one by Cauchy-Schwarz. Equality holds only on the diagonal because it requires $t$ to preserve $\mu$. The weight is unchanged by monomial equivalence and multiplies under products by Section 1.

Join distinct vertices $X,X'$ if there is no third vertex $Z$ such that
$$
 w(X,Z)w(Z,X')\ge w(X,X').
$$
Use the same construction on columns. By the elementary argument in [Thin supports](ThinSupports.md), Section 1, these are connected graphs taking Kronecker products to Cartesian graph products. Indeed a deleted pair has a replacement by two strictly larger weights. A pair changing two or more coordinates in a product has a witness by making just one of the changes. For a single changing coordinate, witnesses lift and project because all other weights are at most one and equality is restricted to the diagonal.

We recall the two facts on coordinate slices used below. Fix a base vertex in a connected graph presented as a Cartesian product in two ways. A slice varying just one source coordinate is convex, in the sense of containing every shortest path between its points. Thus it is a product of its target projections since coordinate changes on shortest paths can be made in any order. Moreover if that slice varies in a target coordinate, the target slice through the base vertex varies in the source coordinate. Start a shortest path in the source slice by moving in that target coordinate. Its first edge is common to both slices.

## 3. Full matrices modulo transitive factors

Identify full $F,G$ if $F\otimes P$ and $G\otimes Q$ are monomially equivalent for some transitive $P,Q$. Transitive matrices are closed under products and contain the unit, so this is an equivalence compatible with products. Its unit class is precisely the transitive matrices by multiplicativity of the numbers of row and column classes. A prime class is a nonunit that has no decomposition into two nonunits. Factoring terminates by descent on the product of these two class counts.

**Claim.** The resulting multiset of prime classes is unique.

Consider two products of prime representatives with a transitive matrix on each side and a monomial equivalence between them. It gives two Cartesian presentations of the row graph of Section 2, and similarly on columns. Choose base classes on both sides via this equivalence. Fix a source prime. Take its two coordinate slices through the base classes, retaining all row and column labels over these slices. The source restriction is the prime matrix multiplied by a transitive factor, because every frozen class rectangle is transitive.

On the target the images of the slices are products of projections. Hence the target restriction is a product of matrices obtained by keeping the corresponding sets of row and column classes in each target factor. The issue is whether the restriction changes the class partition.

In any restriction keeping whole classes on each side, old classes can merge but cannot split. In fact each old row period still acts on every retained row class by a permutation of its projective multiset. Projecting to the retained columns gives a period of the restricted row multiset. Thus two labels in one old class still lie together. The same holds for columns. On the source slice no classes merge, by the product rule and the transitivity of the frozen rectangles. The monomial equivalence maps whole old classes bijectively, including on the restricted sets, so no classes can merge on the target either.

Each varying target coordinate therefore contributes a nonunit, and every constant coordinate a transitive factor. By primality exactly one coordinate varies between the two target slices taken together. Reversing the argument and using reciprocity of slice variation shows that the corresponding target prime varies in the source prime alone. Thus the row slices contain one another under the isomorphism, and so do the column slices. This identifies the two prime classes. Every prime is matched, proving the claim.

## 4. A complete additive invariant for full matrices

Form a vector $v(F)$ with the following families of coordinates, using separate index sets for them.

1. For each prime class in Section 3, take its multiplicity.
2. For each prime number $p$ and $a\ge1$, count the cyclic factors of order $p^a$ in the elementary divisor decomposition of $U$ in Section 1.
3. For each prime number $p$, take the average of the valuations $\nu_p(|X|)$ over row classes $X$, and separately the average of $\nu_p(|Y|)$ over column classes $Y$. Use uniform averages over classes.

These vectors are nonnegative, finitely supported and additive under Kronecker products by Sections 1 and 3. For an $a$-by-$b$ matrix,
$$
 \|v(F)\|_1\le 3\log(ab).
$$
Indeed the first family sums to at most the logarithm of the product of the two class counts. The second sums to at most $\log|U|\le\log a$. The third sums to at most $\log(ab)$ by prime factorization.

Equal vectors give monomial equivalence. The first family gives $F\otimes P\simeq_{\rm mon}G\otimes Q$ for transitive $P,Q$. By additivity the other two families agree on $P,Q$, identifying their paired groups $U$ and both sizes. Section 1 identifies $P,Q$ up to monomial equivalence. Finally the common full matrix cancels by [the full-column theorem](AnchoredColumns.md) or [Lemma 1 of the general cancellation proof](AllMatrices.md).

## 5. Connected matrices with arbitrary support

For this step the classes are the sets of labels with identical neighborhoods in the bipartite support. The quotient support has these classes as vertices, with each edge representing a full scalar rectangle $A_e$. Connectedness refers to the bipartite support. For a connected $A$ use the vector
$$
 w(A)=\left(m(A),\ \frac1{k(A)}\sum_e v(A_e)\right),
$$
where $k(A)$ is the number of quotient edges, and $m(A)$ is the prime multiplicity vector of $A$ up to full factors as in [All matrices](AllMatrices.md), Lemma 3. More explicitly, here $A,B$ are identified if $A\otimes P$ and $B\otimes Q$ are monomially equivalent for full matrices $P,Q$. The unit class consists of full matrices. Prime classes are the nonunits which are not products of two nonunits.

We use two conclusions of [All matrices](AllMatrices.md).

* Lemma 3 gives uniqueness of $m$ by applying the Cartesian slice argument to the quotient support. Its graph weight on either side is the intersection size of two neighborhoods divided by the geometric mean of their sizes. The scalar factors obtained by freezing vertices in the other coordinates are full rectangles.
* Lemma 1 cancels a common full matrix even when the other factors have zeros.

The vector $w$ is additive because quotient edges multiply in pairs, and the rectangles on them are Kronecker products. Equal vectors imply monomial equivalence. Indeed equality of $m$ supplies full $P,Q$ as above. Applying the second coordinate of $w$ to this equivalence gives $v(P)=v(Q)$, whence $P,Q$ are monomially equivalent and cancel.

## 6. The loss across one matched component

Let $H_n$ be the maximum of two and all eight auxiliary leg dimensions. Recall from [All matrices](AllMatrices.md), Section 3, that the primitive central idempotents of the two paired algebras produce an intrinsic array for a tensor on minimal spaces. Its vertices carry pairs of leg spaces and its edges carry the projected tensors. It has no isolated vertices. Equivalence gives permutations of the vertices and invertible maps shared over each vertex. The quotient support of the array for $T(A)\boxtimes C$ is the product of the quotient supports of $A$ and the intrinsic array of $C$.

We use the expanded form from that section. A vertex with first space of dimension $d$ gives $d$ identical labels, with spaces enlarged by a paired identity of size $L/d$ for a common multiple $L$ on both sides. This expansion leaves the quotient support unchanged. For $T(A)\boxtimes C$, the result has **individual** labels of $A$ paired with expanded catalyst labels, and entries $A_{ij}E_{uv}$ up to monomial changes. Each side of the expanded array of the auxiliary tensor alone has at most $H_n$ labels, since the number is the sum of the first-space dimensions at its vertices. This bound is independent of $L$.

Match connected components via the given comparison. For a matched pair let $P$ be the product of the $n$ chosen connected components of $A$ and $Q$ the corresponding product for $B$. Each side also has one connected component from the respective auxiliary array. Products of connected bipartite supports in this convention are connected, as one can move between rows with common neighbors one coordinate at a time. Write $X,Y$ for the two connected auxiliary quotient components. We show uniformly that
$$
 \|w(P)-w(Q)\|_1=O_{A,B}(\log H_n).
$$

**First coordinate.** Use fixed prime decompositions modulo full factors for the finitely many connected components of $A,B$. The comparison of arrays may be multiplied on both sides by any common full scalar matrix, scaling the array entries on the new labels. Thus one can adjoin the product of the full factors needed on the two sides to exhibit the chosen prime decompositions. Apply the monomial identifications and absorb the remaining full factors into the auxiliary arrays. Their quotient supports remain $X,Y$.

The matching argument of [All matrices](AllMatrices.md), Lemma 3, applies directly. Through a base edge, a prime coordinate can vary on the other side in at most the logarithm of the product of its two quotient vertex counts, by convexity of the two slices. The same bound holds for the auxiliary coordinate, and variation is reciprocal. Every source prime avoiding $Y$ varies in just one target prime. If that prime also avoids $X$, the entire prime classes match. There are at most $2\log H_n$ source primes meeting $Y$ and at most $2\log H_n$ target primes meeting $X$. Every one of these primes meets at most a fixed number of opposite coordinates since only a fixed list of prime representatives is involved. Hence the unmatched multiplicities have total $O_{A,B}(\log H_n)$.

**Second coordinate.** Return to the original expanded comparison before adjoining any full factors. On a matched pair of quotient edges restrict the two arrays, retaining every label in the four vertices. This compares $P_e[E]$ with $Q_f[F]$ in the notation of [All matrices](AllMatrices.md), Lemma 2. Here $P_e,Q_f$ are full scalar rectangles, and $E,F$ are full auxiliary arrays on at most $H_n$ labels per side.

In this full case Lemma 2 gives full scalar matrices $R,S$, each with at most $H_n$ rows and columns, with
$$
 P_e\otimes R\simeq_{\rm mon} Q_f\otimes S .
$$
To see the size control, use a fixed nonzero entry of $E$ as a reference tensor. Look for the largest rectangle on which shared invertible maps carry the entries to multiples of that tensor. Since $P_e$ is full, a maximizing rectangle consists of all its labels times a maximizing rectangle of $E$. Projection to the auxiliary labels preserves admissibility by choosing one occurrence of each label, and all copies can then be restored. The image maximizes on the other side as well. The scalar tables on the two auxiliary rectangles are $R,S$. The freedom of changing simultaneous identifications only scales rows and columns, by the ratio argument in Lemma 2.

Section 4 now gives
$$
 \|v(P_e)-v(Q_f)\|_1\le\|v(R)\|_1+\|v(S)\|_1\le 12\log H_n.
$$
Average over the matched quotient edges of the component. Each scalar quotient edge is repeated equally often on its side, once per auxiliary quotient edge. Thus these averages are the second coordinates of $w(P),w(Q)$. This proves the asserted uniform estimate.

## 7. Recovering disconnected components

Use the finite coordinate set obtained by taking the union of supports of all $w(A_i),w(B_j)$ for the connected components of $A,B$. Additivity means these coordinates suffice for all their products. For any real vector $t$ on this set put
$$
 Z_A(t)=\sum_i 2^{\langle t,w(A_i)\rangle},
 \qquad
 Z_B(t)=\sum_j 2^{\langle t,w(B_j)\rangle}.
$$
Write $c_n,d_n$ for the numbers of connected components of the two auxiliary quotient supports. Both are between one and $H_n$. Summing the matched terms in Section 6 gives
$$
 \left|\log\frac{c_n Z_A(t)^n}{d_n Z_B(t)^n}\right|
 \le O_{A,B}(1)\,\|t\|_\infty\log H_n .
$$
Divide by $n$ to obtain $Z_A(t)=Z_B(t)$ for every $t$. These sums determine the multisets of vectors. Choose a linear functional separating the finitely many distinct vectors, evaluate along its positive multiples and remove the largest exponential with its multiplicity successively. In dimension zero the counts alone suffice. Section 5 identifies the matched components up to monomial equivalence, completing the proof.

## Context

This is an informal proof. The final isolation of multiplicities is related in method to the anonymous [maximal exponent comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/Proofs/IsobaricUniqueness/MaximalExponentMatching.lean). Here the new estimates use projective row distributions, the pairing of their translation groups with the column periods, and two successive Cartesian decompositions. The result concerns exact invertible local maps at the indicated powers. It does not assert cancellation for arbitrary restrictions or orbit closures.

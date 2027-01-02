# Full subrank witnesses realize affine schemes and their maps exactly

Let $A$ be any commutative ring. For a tensor $T$ of format $n\times n\times r$ over $A$, view its third slices as a linear map $T:A^r\to M_n(A)$. A full subrank certificate consists of two invertible matrices $P,Q$ of order $n$ and an $r\times n$ matrix $H$ satisfying
$$
 P\,T(H e_j)\,Q^{\mathsf T}=e_j e_j^{\mathsf T}\qquad(1\le j\le n).
$$
These equations define a scheme $C(T)$ over $A$. The invertibility follows even if omitted, since the displayed matrices give right inverses to $P,Q$ by collecting appropriate columns. The map $H$ is a split injection, as seen by reading the diagonal. Thus this is the ordinary restriction problem for the unit diagonal.

Write $a_j=P^{-1}e_j$, $b_j=Q^{-1}e_j$. We quotient only by the elementary target symmetries, simultaneous permutation of the $n$ columns and independent rescalings of $a_j,b_j$, scaling $He_j$ by their product. Denote this group by $G_n=\mathbb G_m^{2n}\rtimes S_n$, using the constant permutation group scheme.

**Theorem 1.** For every finitely presented affine $A$-scheme $X$ there is an explicit tensor $T_X$ with all flattenings split injective and
$$
 C(T_X)\simeq G_n\times X
$$
equivariantly, with translation on the first factor. The quotient by the indicated symmetries is exactly $X$, without further smooth factors. The construction and isomorphisms commute with arbitrary scalar extension. Over any nonzero commutative $A$-algebra $B$, subrank is $n$ if $X(B)$ is nonempty and $n-1$ otherwise, using linear restriction over $B$.

Two operations retain the **whole** certificate space. Write $\mathcal D$ for the displayed quotient, and use $\boxtimes$ for tensor product grouping like modes. For any nonempty finite list of these tensors, of widths $n_i$ and $N=\prod_i n_i$,
$$
 \mathcal D\left(\bigoplus_i T_{X_i}\right)\simeq\prod_i X_i,\qquad
 \mathcal D\left(\boxtimes_i T_{X_i}\right)\simeq\prod_i X_i^{\,N/n_i}. \tag{1}
$$
Powers on the right are Cartesian powers over the base. In both formulas the unquotiented scheme is again the product with its full target symmetry group.

**Theorem 2.** For a diagram of finitely presented affine schemes indexed by any finite poset, one can simultaneously choose presentations and tensors so that each arrow comes from deletion of coordinates in the three modes. The maps on normalized certificates are literal deletions of rows and columns and compose strictly. Fiber products can be realized by amalgamating presentations. Over an infinite field all members of the diagram occur simultaneously as mixed trilinear parts of smooth coordinate sections of a single smooth cubic hypersurface.

The method develops the private rows and columns of [Ganz, *Universal computation in tensor rank and subrank over subrings of the rationals*, §§5–7](https://hexagonmath.org/2612.03148v1) and the product questions in [Bounded tensor errors](../RankConeClosednessAndUniversality/BoundedTensorErrors.md). For (1) we need rigidity even on infinitesimal points, and must exclude certificates that mix the slots of a product. The key steps are a square equation for each slack coordinate and simultaneous saturation of two determinant expansions.

## 1. The slice space

Write $X$ using variables $x_1,\ldots,x_d$ and equations $f_e(x)=0$ of degree at most two, $1\le e\le s$. This entails no restriction. Add one variable for each internal operation of an arithmetic circuit, with its defining equation. Eliminating the added variables recovers the original algebra over $A$ exactly.

Make a set $I$ of $m=2d+s$ indices named $x_i,y_i,z_e$. Use $n=1+2m$ rows and columns indexed by $0$, the set $I$, and one new position $h_i$ for every $i\in I$. Call $0$ and $I$ the central positions. For a symmetric matrix $M$ on the central positions let $f_e[M]$ be the linear expression obtained by replacing $1,x_i,x_i x_j$ by $M_{00},M_{0x_i},M_{x_i x_j}$.

Take the space $W$ of matrices with arbitrary entries at $(h_i,i)$ and $(i,h_i)$, zero in all other positions involving an $h_i$, and symmetric central block $M$ subject to
$$
\begin{aligned}
 M_{0y_i}&=-M_{0x_i},&
 M_{y_i y_i}&=-M_{x_i x_i}-2M_{x_i y_i},\\
 M_{0z_e}&=0,&
 M_{z_e z_e}&=-f_e[M].
\end{aligned} \tag{2}
$$
This is split free. Use as parameters the individual allowed outer entries and the upper triangular central entries except the displayed left sides. Write $T_X$ for this parametrization, with the parameter coordinates as third mode. Its number of slices is
$$
 r=2m+\binom{m+2}{2}-2d-2s .
$$
The constraints have distinct pivots and no pivot is used on a right side. Restricting to the free coordinates gives a left inverse. The other flattenings also split. The single-entry outer slices read all row and column positions except zero, and the parameter $M_{00}$ reads the zero position via column or row zero. The outer slices alone give a restriction of size $n-1$.

For $x\in X(B)$ let $v(x)$ have entries $1,x_i,-x_i,0,0$ in the groups $0,x,y,z,h$. In particular $v(x)v(x)^{\mathsf T}$ belongs to $W_B$. Using this pair of vectors together with all the ordered pairs
$$
 (e_{h_i},e_i),\qquad(e_i,e_{h_i})\qquad (i\in I)
 \tag{3}
$$
gives bases on both sides. The third vectors are recovered uniquely by reading the free coordinates of the resulting matrices.

## 2. Rigidity in one slot

Work over a local $A$-algebra $B$. In a rank-one matrix $ab^{\mathsf T}\in W_B$ suppose a specified coordinate of $a$ and one of $b$ are units. Give the indices $h_i,0,i$ weights $2,1,0$, respectively. The sum of the selected weights is at most two by the support condition. In case of equality we have the following complete description.

* For selected positions $0,0$, normalize both entries to one. The support eliminates all $h$ entries. Symmetry makes the remaining vectors equal. The first column and the $z$ squares in (2) force the vector to be $v(x)$ for a unique $x\in X(B)$.
* For selected positions $h_i,j$ with $i,j\in I$, support forces $i=j$. Normalization and support then give $b=e_i$. Central symmetry kills every central coordinate of $a$ except possibly $i$, and only $h_i$ is possible outside the central block. A central block supported at $(i,i)$ must vanish by the square equation for its own variable pair or its own $z$ coordinate in (2). Thus $a=e_{h_i}$. Transposition gives the other case.

We will need a slightly stronger observation. After normalization of one such pair $(a,b)$, every $a'$ with $a'b^{\mathsf T}\in W_B$ is a scalar multiple of $a$. The same holds with the two sides exchanged. For $b=v(x)$ use column zero, the support condition and symmetry. For $b=e_i$ use the same vanishing of the possible $(i,i)$ entry. For $b=e_{h_i}$ use support alone. The scalar is read in the selected position. This does not require the other entries to be units.

Now take a full certificate. In each of the two basis matrices of columns $a_j$ and $b_j$ choose a determinant term which is a unit. This is possible over a local ring. The two selected weights, summed over all columns, total $2(2m+1)=2n$, as each position occurs once on each side. Therefore every column gives equality. There is exactly one column selected at $0,0$ and all ordered pairs (3) occur exactly once. In the canonical order the normalized bases are exactly those of §1, with one free point of $X$. This proves the claimed subrank test locally and describes every full solution.

## 3. No extra certificates in products

For the grouped product the new slice space is the tensor product of the old spaces under the usual identification with matrices on multi-indices. It is again split. Fix one column pair $a,b$ of a full certificate. For any slot $i$ and any fixed values of the other row and column indices, the resulting pair of one-slot fibers has outer product in $W_i$. Indeed slicing the grouped matrix at those other indices is application of a linear functional on every other matrix space.

As before choose two unit determinant terms, now in order $N$. For each column let $p,q$ be its two selected multi-indices. In slot $i$ the two fibers through these selections have selected units. The weight sum in that slot is at most two. Summing over all columns gives $2N$ in that slot alone because each local position occurs $N/n_i$ times in each determinant. Thus every slot of every column is an equality case.

Normalize the two selected multi-index entries to one. With the opposite fiber fixed through the selected entry, the last observation of §2 shows that **every** parallel fiber on the first side is a scalar multiple of the normalized fiber. The scalar is the entry at the selected local index with the other indices unchanged. Applying this rule successively in all slots proves that the entire first vector is the pure tensor of its normalized fibers. The same proof applies to the second vector. In particular a slot selected at $0,0$ reads a single $X_i$-point in this column, independent of the remaining indices within the column.

The first determinant assigns every word $p$ once. The second word is forced from it by exchanging $i,h_i$ within each alphabet and fixing zero. Thus in the column named by $p$, each zero slot gives a free point of its own scheme. There are $N/n_i$ such occurrences in slot $i$. All choices work independently. Indeed, ordered by decreasing total weight, each normalized column has its named entry one and all other nonzero entries at strictly smaller weight, since only a zero slot can vary. This is triangular on the first side, and on the second after the forced permutation. These arguments also establish uniqueness of the word of each column regardless of determinant choices. It has a unique highest-weight nonzero position on each side.

For a direct sum, any selected pair must use a common block because all off-block entries vanish. The two unit entries force **all** coordinates outside that block to vanish on both sides. The selected permutations use each block exactly its width many times. Apply §2 inside each block. This proves the direct sum formula. Distributing products over sums also treats iterated expressions built out of both operations.

## 4. The isomorphisms of schemes

For each determinant choice the nonvanishing of the two selected determinant terms defines an open subscheme. These opens cover, as can be checked on residue fields. Within each open the equations just proved hold over its coordinate ring. One may either work directly with the specified units or localize at every prime. Columns are matched to their names by the selections, and the highest-weight description makes the matching independent of choices on overlaps. In the direct sum case one reads the block first. The matching is locally constant, as required for the permutation group scheme.

The inverse to the construction now reads the permutation, the two selected units per column and the remaining $x$ coordinates after normalization. These operations are regular on the specified opens. Conversely write the normalized vectors, permute and scale, take inverse basis matrices and read the third vectors by split coordinate projection. The two constructions are mutually inverse by §§1–3. The elementary group acts simply transitively on the choices of ordering and scales. These are also the full linear target symmetries of the unit tensor under separate mode changes. For that assertion apply the column description to the space of diagonal matrices, where a pair with selected units must be supported on a single common coordinate.

This proves the equivariant statements and (1), including all nilpotents. In particular there is a global normalized section. Over an arbitrary nonzero ring, existence of a full certificate implies an actual point of $X$ by the inverse morphism. The lower restriction of §1 then proves the exact two-valued subrank assertion, since a larger restriction than the width is impossible over any residue field.

## 5. Maps by coordinate deletion

Call one presentation contained in another if it keeps a subset of the variables and of the equation labels, and every retained equation is unchanged and uses only retained variables. Delete the complementary central positions, their $h$ positions and every slice parameter outside the retained square. Formula (2) shows that the resulting subarray is exactly the tensor of the smaller presentation. In particular each omitted slice projects to zero in the smaller square. The free coordinates there are literally a subset of the larger free coordinates.

In the certificate keep the special column and precisely the retained pairs (3). Delete the unused coordinates on both sides and project the third vectors onto the retained parameter coordinates. The result is the normalized certificate for the image under the forgetful map. Here we describe the first two matrices by their inverse columns as in §1. Even in the original convention the normalized inverse change is a fixed permutation and a shear adding entries from the zero column, whose inverse subtracts those same entries. Thus the deletions work in either convention with the corresponding indexing. There is no claim that arbitrary tensor restrictions induce maps on certificates.

To represent an arbitrary finite poset diagram, process targets before sources. At object $a$, take a fresh quadratic presentation of its affine scheme. Also include the union of the presentations already assigned to all strict targets of arrows from $a$. Keep a single copy of any label inherited along several paths. Each inherited variable pulls back to an element of the algebra at $a$, independent of the path. Express it by a polynomial in the fresh variables, impose the defining equality, and use fresh circuit variables to make it quadratic. Retain all inherited equations. Eliminating the new circuit variables and inherited variables gives the original algebra, since the inherited equations are true in it. All labels created at different objects are distinct. This proves Theorem 2 for maps, including strict compatibility of deletions even for diamonds in the diagram.

For a span $X\to Z\leftarrow Y$ use only shared labels from $Z$. The union of the two presentations is a presentation of the fiber product by the tensor product of coordinate algebras over $\mathcal O(Z)$. Its slice space need not be a direct sum. The new free cross entries are exactly the extra central pairs in (2), and the full certificate forces them all to be the indicated products of coordinates. Equality of two prescribed maps can likewise be imposed by adjoining equations equating the pullbacks of generators. This takes the scheme-theoretic equalizer. The assertion concerns normalized whole witness schemes, with no choice of local solution branches.

## 6. Smooth cubic sections with simultaneous readings

Use all labels together in one presentation. This union makes sense regardless of consistency, since the slice parametrization of (2) does not use a solution. Let $T$ be the resulting trilinear polynomial in three disjoint sets of variables $u,v,w$. On the coordinate section belonging to each object, the mixed part is the prescribed tensor. We can achieve smoothness of all these sections while preserving every mixed coefficient.

We need an allowed cubic with no tridegree $(1,1,1)$ terms. Outside characteristic three the Fermat cubic gives a smooth example on any individual section. In characteristic three arrange that the total number $a=2n+r$ of variables of each section is prime to three. One can do this already in §5 by adding at most two fresh redundant equations $0=0$ at each step, processing targets first and the total space last. Indeed $a=2+4m+\binom{m+2}{2}+2d$, and changing $m$ through three successive values while holding $d$ fixed gives at least two different residues modulo three. Such equations change the tensor size but preserve the entire normalized certificate. On each individual section order its variables as $t_1,\ldots,t_a$ and take a single cycle
$$
 \sum_{j=1}^a t_j^2t_{j+1},\qquad t_{a+1}=t_1 .
$$
It only involves at most two variables in each term. In characteristic three vanishing of the gradient implies $t_{j-1}^2=t_jt_{j+1}$. A zero coordinate forces all to vanish. With no zero coordinate all monomials $t_j^2t_{j+1}$ coincide, so their sum is nonzero. Thus the projective hypersurface is smooth.

In the affine space of all cubics without $(1,1,1)$ terms, restriction to any section surjects onto its corresponding space. Consequently smoothness on that section is a nonempty open condition by the projective singular incidence. Intersect the finitely many opens, including the total space, and choose a form $F$ there over the infinite ground field. The same openness applied to $F+\lambda T$ gives a nonzero scalar $\lambda$ for which every section stays smooth. Dividing by $\lambda$ gives precisely the desired mixed terms.

This proves the cubic assertion with marked coordinate groups. Intrinsically for those groups the mixed coefficients can be read by taking the coefficient of $abc$ in the cubic evaluated at $au+bv+cw$. This formula works also in characteristics two and three. The marking is part of the statement. No reconstruction from the unmarked isomorphism class is required.

In characteristic two, even over finite fields, one has a padded alternative. Add a private variable $s_i$ for each variable $t_i$ of the three original groups. Take
$$
 T(t)+\sum_i(t_i^2 s_i+t_i s_i^2)
$$
and retain helpers exactly when their variables are retained. A vanishing gradient first forces every $t_i=0$ by the helper derivatives, and then every $s_i=0$. Thus all sections are smooth over the algebraic closure. The marked mixed coefficients on the original groups are unchanged.

## 7. Frobenius, incidences and arithmetic

The scheme statement supplies several more readings.

**Incidences.** For a separated finite-type scheme over a field use a finite affine cover and its nonempty finite intersections, which are affine by the closed diagonal. Represent this diagram as in §5. Gluing the normalized certificate schemes along the deletion maps recovers the original scheme. A prescribed closed relation between two affine pieces is just another affine scheme with two arrows. Thus the charts of the maximal-plane schemes and meeting relations of [Arbitrary incidence relations on one smooth cubic](../OrbitsAndIncidence/Schemes.md) have a common representation by full subrank tests. For nonaffine inputs this assertion uses gluing.

**Frobenius.** Over $\mathbb F_q$ take finite-type affine schemes $Z,X$ with maps $a,b:Z\to X$. The locus $b=F_q^h a$, where $F_q$ raises coordinates to the $q$th power, is obtained by adjoining the equations $b_i=a_i^{q^h}$ on any list of generators. This can use repeated squaring and multiplication with $O(h\log q)$ added variables and equations per generator. Thus the entire Frobenius incidence, including its infinitesimal structure, is the normalized certificate of an additional tensor containing the tensor of $Z$ as a coordinate subarray. For example $a=\mathrm{id}, b=0$ on the affine line produces the length $q^h$ local algebra $\mathbb F_q[u]/(u^{q^h})$, despite having a single geometric certificate modulo the target group. With $a=b=\mathrm{id}$ on an arbitrary finite-type affine $X$ and $h>0$, the resulting scheme is finite étale. Indeed it is closed in the solution scheme of $t_i^{q^h}=t_i$ on the ambient affine space, hence a union of factors of a finite product of finite separable fields.

Over $\mathbb F_{q^3}$ the $q$-power coordinate construction uses a Frobenius twist on the target when the defining coefficients need it. In particular for the [simultaneous fixed loci of local shtuka modifications](Shtuka.md), one can take affine opens of the fixed locus, their overlaps and any given affine incidence charts. Presenting the defining equations on those opens retains the fixed-locus scheme, including nonreduced directions. The passage to tensors needs only finite presentation, so it does not invoke any comparison between geometric fixed points and descent data.

**Point counts and infinitesimal tests.** Over $\mathbb F_q$ the unquotiented count at every extension is
$$
 |C(T_X)(\mathbb F_{q^h})|
 =n!\,(q^h-1)^{2n}\,|X(\mathbb F_{q^h})|.
$$
In particular the Hasse–Weil zeta function of every affine scheme is recoverable from the counts for one tensor. In (1) one multiplies the counts of the indicated factors before restoring the group factor. The same group-count identity holds over a finite local algebra, replacing $q^h-1$ by its number of units. Over any local Artin algebra the normalized solutions and all their reduction maps are the original scheme's functor of points. More generally an $A$-algebra $B$ with an endomorphism acting also on the data allows one to transport commuting equations on certificates through the explicit normalization, by functoriality of all coordinate formulas.

**Ground fields.** For a finite list of integer polynomial equations, take its integral affine scheme. The tensor test works in every characteristic and over every ring in which a point is sought. Over fields of characteristic different from two it can be paired with [the field test in a fixed cubic graph](../FieldProfilesAndQuantumLists/Universal.md). Give the graph the same equations as an ordinary circuit-indexed list, including all auxiliary variable definitions. At the prescribed dimension its deficit is one or two. The tensor's subrank plus that deficit is always $n+1$. In this comparison the graph stays fixed while its order of evaluation changes. The tensor varies and retains the whole solution scheme. The graph assertion uses the idempotent model.

## 8. Tensor induction detects the precise étale target

There is an arithmetic distinction between the quotient and an ordered certificate. It gives a stronger form of (1) under finite descent.

Let $L/k$ be finite Galois with group $\Gamma$ of order $h$. Take a finitely presented affine $L$-scheme $X$, and form the grouped product of the tensors of the $h$ conjugate presentations. Permuting slots and acting on scalars gives its natural semilinear $\Gamma$-action. Descend the three vector spaces and tensor to $k$, calling the resulting tensor $U$. Put $N=n^h$. The words
$$
 \Omega=\{1,\ldots,n\}^{\Gamma}
$$
carry the permutation action by translation of the positions. Let $E$ be the degree-$N$ finite étale $k$-algebra whose geometric idempotents are labelled by $\Omega$ with this action. Explicitly it is the invariants of $L^\Omega$ under semilinear permutation.

For a degree-$N$ finite étale $k$-algebra $D$, let $\Delta_D$ be the tensor which in the three geometric idempotent bases is the unit diagonal. This is defined over $k$ by permutation invariance. Write $U\to\Delta_D$ for a restriction by $k$-linear maps on the three modes.

**Theorem 3.** We have
$$
 U\to\Delta_D
 \quad\Longleftrightarrow\quad
 D\simeq_k E\quad\text{and}\quad X(L)\ne\varnothing .
$$
For the matching target $\Delta_E$ the normalized restriction scheme over $k$ is
$$
 \big(\operatorname{Res}_{L/k}X\big)^{\,n^{h-1}} . \tag{4}
$$
Here normalization uses the canonical word ordering over $L$, equivariantly matched to the idempotents of $E$, and unit entries at both selected positions. All other certificates for that target differ by its target symmetries. In particular if $n,h>1$ the ordinary split subrank of $U$ is strictly less than $N$ even when $X$ has an $L$-point.

**Proof.** Over a separable closure, each full certificate defines a bijection between the geometric idempotents of $D$ and the words. This is the matching in §3 recovered by the unique highest-weight positions. The matching is natural for slot permutations and conjugation of coefficients. Hence a rational certificate gives an equivariant bijection, forcing $D\simeq E$ by finite étale descent. For that target identify the idempotents with the words and use the normalized section of (1). This is equivariant because all the coordinate rules act separately in each slot. A different equivariant matching is absorbed by an automorphism of $E$ and the two families of invertible scalars by two elements of $E^\times$. The same description over test algebras follows by descent of the product decomposition of §4.

The factors of the normalized space over $L$ are indexed by pairs consisting of a word and one marked slot where the word has its zero symbol, using the zero position of §1 as one of the $n$ symbols. The action on pairs is free since translation acts freely on the marked slot. Each orbit has one representative marked at the identity of $\Gamma$. There are $n^{h-1}$ such representatives. Along each orbit the factors are the conjugates of $X$, permuted with their semilinear action. Their product descends to the Weil restriction, since for a $k$-algebra $B$ an equivariant tuple of $B\otimes_k L$-points is uniquely specified by a point of $X(B\otimes_k L)$ in the identity slot. This proves (4) and the restriction criterion. For $n,h>1$ a word with a unique distinguished letter has nontrivial orbit, so $E$ is not split.

For $k=\mathbb F_q$, $L=\mathbb F_{q^h}$ and $X$ obtained by base change from $X_0/k$, the number of normalized rational certificates for the matching target is therefore
$$
 |X_0(\mathbb F_{q^h})|^{\,n^{h-1}} .
$$
The orbit condition on unordered certificates is exactly the cyclic shift of the tensor positions together with Frobenius on the coefficients. Descending as though all the target lines were individually fixed would instead rule out every rational full certificate as soon as $n,h>1$.

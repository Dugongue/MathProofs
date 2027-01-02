# Exactly one excess term in a joint universal tensor pencil

## Result

There is a fixed format $n\times n\times r$ and an integral tensor pencil $T(e)$ with a single variable entry and every other entry zero or one, with the following property. Use the effective encoding of [Ganz, *Universal computation in tensor rank and subrank over subrings of the rationals*, §§5–7](https://hexagonmath.org/2612.03148v1) (denoted G). In particular over the integers the two predicates may be **any two independently specified computably enumerable sets**, with their programs and input encoded in $e$. More generally one may use G's monotone programs on a finite set of primes, with the same success convention outside the set.

Take any nonempty finite list of encoded inputs, with arbitrary repetitions, even from different programs and prime lists. Write $L=\boxtimes_{i=1}^k T(e_i)$ with like modes grouped. Over $D=\mathbb Z[1/p:p\in U]$ for any set $U$ of primes,
$$
 R_D(L)=r^k+\mathbf 1\{\text{at least one first predicate fails over }D\},\qquad
 Q_D(L)=n^k\ \Longleftrightarrow\ \text{every second predicate passes over }D .
$$
Here $R$ is tensor rank and $Q$ is the largest unit diagonal obtainable by linear restriction. All products pass both equality tests over every nonzero local ring.

This answers the polynomial-excess question of [G, §18.4](https://hexagonmath.org/pdf/2612.03148v1#page=78) with the smallest possible positive excess. The [direct sum inequalities](../GraphRanksAndUniversality/TensorGaps.md) force exponential excess on failed powers for the original pencil. We remove the isolated unit and add rows and columns that permit changes of simple basis throughout the first pivot kernel. One additional simple matrix then completes a lattice of arbitrarily large index.

## 1. A one-column completion lemma

Let $W_i$ be split integral matrix lattices with onto integral linear forms $\alpha_i$ and integral simple bases $\mathcal B_i$ of their kernels. A simple matrix is an outer product. Suppose for each $i$ there are infinitely many distinct primes $p$ with a rational simple point $X_i(p)\in W_i\otimes\mathbb Q$, normalized by $\alpha_i=1$, integral away from $p$. Select one such point per prime, using a separate list in each slot even when inputs repeat. Thin each prime list so that the Zariski closure of its points is minimal among closures of infinite sublists. This is possible by the descending chain condition. Any cofinite sublist then has the same closure.

Suppose we can choose two points $X_i,Y_i$ from each thinned list and the simple kernel basis so that **every** coordinate of $Y_i-X_i$ in $\mathcal B_i$ is nonzero. Then $\bigotimes W_i$ is spanned integrally by at most $1+\prod_i\operatorname{rank} W_i$ simple matrices, using the grouped matrix convention.

**Proof.** Index columns by words choosing either a basis element or a pivot symbol in each slot. In a pivot position of slot $i$ initially use $X_i$. Take the Kronecker product within each column. These columns form a rational basis. The expansion of $Y=\bigotimes_i Y_i$ in them has all coefficients nonzero by hypothesis.

Order the words by decreasing number of pivots. Keep the nonpivot factors fixed, but allow the pivot points to vary independently **between words**. In integral coordinates using any lift of one and the kernel basis in each slot, the matrix of columns is unit triangular, because all changes to a pivot add only kernel terms. Thus the expansion coefficients of $Y$ are polynomial in these choices. The coefficient at a word depends only on earlier columns, by forward substitution.

Visit the words in order, maintaining that all coefficients are nonzero with the choices made so far and the initial values in the remaining columns. At a word with pivots, replace each of its pivot factors by a point on the corresponding thinned list. Use distinct new primes for each replacement, avoiding the primes in denominators of $Y$ and the numerator and denominator of the current word's coefficient. These choices can keep all coefficients nonzero. Indeed, vary one factor at a time. The product of the coefficients is a polynomial nonzero at the initial point, so it cannot vanish on the cofinite list of allowed choices. The current word's coefficient stays fixed through this and all later steps.

Scale each column by a positive integer clearing its denominators using just the primes chosen for it. The scaled integral columns lie in the product lattice by splitness. They are integral outer products since an integral matrix of rational rank one factors integrally by taking a primitive generator of its column line. The determinant is the product of the scaling integers. Adjoin $Y$ cleared by its own denominator. For any prime dividing the determinant, precisely one scaled column accounts for it. Replacing that column by the extra column gives determinant up to sign equal to the product of the other scalings, the clearing denominator of $Y$, and the final unscaled coefficient at this word. All these are units at this prime. Hence the maximal minors have gcd one, proving the claim. $\square$

## 2. The changed pencil

Work in G's basis presentation, before the two final unimodular changes of §6.3. Delete the isolated unit and its row and column. Call the remaining lattice $W$, of square side $m$, with first pivot $\alpha=M_{a0}$. We use the following facts of G.

* The slices are split and $\alpha$ is onto. By [G, §8](https://hexagonmath.org/pdf/2612.03148v1#page=35), $\ker\alpha$ has an integral simple basis $K_j=x_j y_j^{\mathsf T}$, $1\le j\le l$. This is the common kernel basis completed at the second pivot by two cleared points and a simple combination of two terminal units. Each factor is primitive because the basis is split. Either $(x_j)_a=0$ or $(y_j)_0=0$.
* The common kernel basis of [G, §6.3](https://hexagonmath.org/pdf/2612.03148v1#page=31) has one element for each ordered ordinary pair, including the unit index $u$, with that matrix unit as its ordinary block. A vector in the first kernel with zero second pivot and zero at both reserved positions has zero coefficients on the completing triple, by its unimodular three-row minor. Its other ordinary entries therefore read the corresponding basis coefficients.
* By [G, §§5.5–5.7 and 7](https://hexagonmath.org/pdf/2612.03148v1#page=25), for every sufficiently large prime $p$ use the first system's second main clause over $\mathbb Z[1/p]$. One of its eight witnesses equals $1/p$ by the prescribed four-square construction. Thus a fixed ordinary wire $s$ storing this witness scaled by the fixed nonzero input parameter varies injectively with $p$. The normalized matrices have ordinary coordinates equal to products of wire values, with $u=1$ and input wire $\iota=e\ne0$. The reserved second-system terminal products vanish by inactivity.

Add $l$ columns $z_j$ and $l$ rows $h_j$. Column $z_j$ is free on all old rows except $a$, and at $h_j$. Add also $l$ rows $w_j$ and $l$ columns $t_j$. Row $w_j$ is free on all old columns except $0$, and at $t_j$. All other new entries are zero. Each free entry contributes a separate unit slice. Write $W^+$ for this split lattice and $n=m+2l$, $r=l+1+2lm$. For the actual pencil take G's original slice list without the isolated unit, append the new units and apply G's two final changes. The row change sending $e_b$ to $e_b+e_a$ preserves binarity of the new units. The parameter thus still appears only once. The auxiliary basis $K_j$ is used for the proof, never to specify the pencil.

## 3. Making every kernel coordinate nonzero

Take two different primes on any thinned list of §1, and use the corresponding points $X,Y$ with zeros in all new places. In the simple basis of $\ker\alpha$ in $W$, the difference has nonzero coefficients at each of
$$
 (s,u),\quad(\iota,s),\qquad (u,s),\quad(s,\iota).
$$
Indeed the differences are the change in the stored wire or $e$ times that change. Call the first two basis elements the column donors and the last two the row donors. The former have independent left factors with coordinate $a$ zero and the latter independent right factors with coordinate $0$ zero, by their ordinary components and G's explicit basis.

For each $j$ other than the four donors, designate the new column $z_j$ for $K_j$ if $(x_j)_a=0$, and otherwise designate the row $w_j$ for it. The following changes are integral changes of basis inside the enlarged kernel.

1. In each designated column choose one of the two column donors whose left factor is not parallel to $x_j$. In each undesignated column choose either column donor. Extend each column donor's right factor by a one in all columns choosing it. Do the transposed operation with row donors and rows, using $y_j$ for designated rows. This adds combinations of new free units to old basis elements and preserves simplicity. No donor is changed on both sides. In the expansion of $Y-X$ the coefficients on old elements stay fixed. In each new column the residual vector is now a nonzero multiple of its donor's left factor with zero private component. The analogous assertion holds in each new row.
2. In each designated new column take an integral basis of its free space containing $x_j$ extended by zero, with the residual having every coefficient nonzero. Extend the primitive $x_j$ to an integral basis, select another basis vector having a nonzero residual coefficient by nonparallelism, and add integer multiples of the remaining vectors (including $x_j$) to that selected vector to make all coefficients nonzero. In an undesignated column omit the prescribed vector and use the same operation. These are simple matrices because each uses only one column. Treat the rows identically.
3. In each designated column add a multiple of $K_j$ to the new basis element $x_j e_{z_j}^{\mathsf T}$, preserving simplicity by the common left factor. Its nonzero coefficient permits making the coefficient at $K_j$ nonzero. Do the transposed operation for each designated row. These changes are independent and leave the donor coefficients untouched.

This gives the basis required in §1. Accordingly the product slices are spanned over the integers by at most $r^k+1$ simple matrices, which is exactly the needed upper bound on tensor rank. It persists over all localizations.

## 4. Exact rank, even for arbitrary multipliers

For every positive integer $d$, the equality $R_{\mathbb Z}(dL)=r^k$ holds exactly when the corresponding original product with multiplier $d$ attains its own flattening bound. Thus [yong Li's mixed scalar law, Theorems 1 and 2](https://hexagonmath.org/2701.00742v1), applies unchanged, and every failed scalar test costs exactly one term by §3 and scaling.

For sufficiency, expand the original product using its isolated units. At the flattening bound the simple matrices must be a rational basis of the slice space, each supported in just one diagonal block. Hence each block receives precisely its flattening count and the span of these terms contains its scaled slices integrally. In particular this works on the stripped lattices $W$ of any sublist. Expand the product of the $W^+$ as a direct sum of **lattices**, choosing in each slot either $W$ or one of the new free units. For each choice tensor the corresponding stripped certificate with the fixed units. The counts sum to $r^k$, proving sufficiency.

For necessity, every grouped rational simple matrix in a product of enlarged lattices with nonzero first pivot block $H$ in a slot factors as $X\otimes H$ there, with $X$ an original normalized first point padded by zeros. In fact, the forbidden positions in row $a$ and column $0$ kill all new coordinates in the two grouped factors since the pivot block is nonzero. Pad the old part with zeros at the isolated unit and use [G, §7.1](https://hexagonmath.org/pdf/2612.03148v1#page=34). Conversely every original normalized first point extends, since the isolated coordinates vanish. The denominators are unchanged. At the designated prime $q_i$ of slot $i$ all such points are integral and have identical reduction by G, §5.6.

We repeat the descent of [Tensor gaps, §3](../GraphRanksAndUniversality/TensorGaps.md) with $I=[k]$ and $W_E$ denoting the product of enlarged lattices on $E$. Write $B_i$ for multiples of denominators of these points, $B_G$ for products of one member per slot of a removed set $G$ and their multiples, with $B_\varnothing$ all positive integers. Pivot projection is onto by the integral lift of one.

Start with $E=I$, $G=\varnothing$. Equality on $dL$ gives a rational basis of integral outer products $K_j$ of $W_E\otimes\mathbb Q$ belonging to $W_E$ by splitness. For the least denominators $h_j$ of the dual rows on $W_E$, maintain
$$
 h_j\mid d,\qquad d/h_j\in B_G.
$$
Initially this holds because the integral span contains $dW_I$. If $p=q_i$ for some $i\in E$ divides no $h_j$, the basis is invertible over the local ring at $p$. Those columns with nonzero pivot block reduce into one line tensored with the residual lattice modulo $p$. Independence bounds their number by the rank of the residual lattice, and pivot surjectivity forces equality. Their pivot blocks $H_j$ therefore form a rational basis. Write $H_j=u_j K'_j$ for positive content $u_j$ and primitive integral $K'_j$. By splitness $K'_j$ lies in the residual lattice. It is an integral outer product by choosing a primitive generator of its column line. Since $K_j=X_j\otimes H_j$ is integral, primitivity gives $u_j X_j$ integral, so $u_j\in B_i$.

Lift any residual lattice vector to the pivot of an element of $W_E$. Its coefficient at $K'_j$ is $u_j$ times the old coefficient of this lift at $K_j$. In particular $u_j\mid h_j$ by applying this to $K'_j$ itself, and the new row denominator divides $h_j/u_j$. This proves the invariant on moving $i$ from $E$ to $G$. At termination every distinct prime $p=q_i$ remaining in $E$ divides some $h_j$. Hence $d\in B_G$ and $d/p\in B_G$ for each such $p$. These are exactly the sufficient conditions of Li's Theorem 2 for the **original** product. This proves necessity, using Li's separated-basis construction only on the full slots.

Over a localization, equality for an unscaled tensor is equivalent to integral equality for some scalar made invertible there, by clearing denominators and conversely dividing a certificate. Thus the scalar equivalence and [Ganz, Theorem 1.3](https://hexagonmath.org/pdf/2612.03148v1#page=6) imply that $L$ fails the rank test precisely when $I$ meets the failed slots.

## 5. Subrank and local certificates

Full subrank of a tensor with square first two sides of size $N$ over a commutative domain is equivalent to finding two bases $u_j,v_j$ of the free modules of size $N$ such that every paired product $u_jv_j^{\mathsf T}$ is in the slice span. Indeed the two restriction matrices have right inverses by the diagonal output, so are invertible by determinants. Pulling back the diagonal gives the paired bases, and conversely their inverses implement the restriction.

Consider one enlarged slot with auxiliary square side $M$, and suppose full subrank holds. Each block row $h_i$ has support only in column $z_i$. It requires $M$ paired columns with independent left components there, by invertibility over the fraction field. Their right vectors are supported entirely on the corresponding $z_i$ and exhaust it. Thus no further left vector has a component at $h_i$. Each column $t_i$ similarly requires $M$ choices exhausting row $w_i$. The choices are disjoint since the intersections $(h_i,t_j)$ are forbidden.

Delete both groups and project the remaining vectors to the old coordinates. Both resulting square matrices are invertible over the domain. In fact order left rows by $h$, old, $w$ and columns by the first group, remaining group, second group. The matrix is block lower triangular. On the right use $t$, old, $z$ and the reversed group order. Thus the middle determinants are units. The projected products are in the old slice lattice tensored with the remaining slots. This strips the enlarged slot. Iterating strips all slots.

Conversely a full pair of bases on one old slot extends by the new pairs $(h_i,z_i)$ and $(w_i,t_i)$. The [stripped product theorem in §3 of Tensor gaps](../GraphRanksAndUniversality/TensorGaps.md) says that a product of old slots has full subrank exactly when all second predicates pass. Apply this first to the stripped product for necessity and then to each passing slot for sufficiency, tensoring the extended certificates.

Over a nonzero local ring, G's explicit one-slot certificates use a normalized point for each system from an invertible extra choice. The first point completes the simple kernel basis and the second pairs with the original private units. Omit the isolated unit, append the free units to the rank certificate and the two new groups of pairs to the subrank certificate. Tensor these certificates and reduce to the residue field for the opposite bounds.

*Status.* Informal proof using the indicated results of G and Li. The size of the positive rank excess is exact. No estimate for the subrank deficit beyond strict failure is needed for this conclusion.

# Orthogonal determinants from nilpotent subgroups

Work over $k=\mathbb F_3$. An ordinary comparison of two diagrams consists of invertible maps on their named vector spaces carrying all specified tensors, maps and pins to their counterparts. The tensors have bounded arity and may use duals. Such comparisons are queried by ordinary tensor isomorphism (TI) using the [bilinear table construction, Sections 2–6](../DisconnectedStabilizersAndTensorComparison/matrix.md). The designated vertex $V$ carries a named nonsingular symmetric bilinear form. Write $O_0$ for the additional requirement of positive determinant there. This is equivalent to one special orthogonal mode of a three-tensor by [the single-mode theorem, Section 10](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md). All reductions are deterministic polynomial-time Turing reductions unless a larger cost is stated.

## 1. What remains after a Sylow subgroup is supplied

At each input let $G$ be the image on $V$ of the full ordinary self-comparison group. We do not assume generators or the order of $G$. Suppose we are given generators of a Sylow $\ell$-subgroup $D$ of this **image**, for the same prime on both sides. The subgroup need not lift isomorphically to the original self group.

**Theorem 1.** When $\ell\ne3$, define
$$
 V_\lambda=\{v:gv=\lambda(g)v\text{ for all }g\in D\},
 \qquad \lambda:D\longrightarrow\{1,-1\}.
$$
Let $b$ be the largest dimension of such a space on either input, or zero if there is none. Then all attainable determinant signs on $V$ can be found using ordinary TI decisions in time polynomial in $N+3^b$, where $N$ includes the supplied generators. The following consequences hold.

* For an odd prime other than three the only dimension that counts is $\dim V^D$.
* For the prime two, every irreducible of dimension greater than one is removed from the determinant question, with **no restriction on its multiplicity**. Each one-dimensional type may itself have logarithmic multiplicity for a polynomial-time TI reduction. There is no bound on their combined dimension besides the input size.

There is also a reduction with no enumeration of the vectors of large $V_\lambda$. For any threshold $b_0$, leave just the orthogonal sum
$$
                 R=\bigoplus_{\dim V_\lambda>b_0}V_\lambda
$$
as the new designated vertex, retaining the original data and extra markings. The queries are ordinary TI and $O_0$ on this remaining vertex, with cost polynomial in $N+3^{b_0}$. The hypotheses giving small $R$ or small $b$ are tests on the subgroup representations. No recognition of an unknown Sylow group is asserted.

The same conclusion holds with the following generalization. Use supplied nilpotent subgroups $D$ on the two sides if restricting to comparisons conjugating them retains every attainable determinant sign, including for self-comparisons. This holds, for example, for subgroups carried to one another by every ordinary comparison. First remove paired isotropic layers for the Sylow three-part of $D$ as in Section 2. Use the above rule for the prime-to-three part on the remaining space. This includes the case $\ell=3$, in which the whole remaining space is of trivial type. For the alignment hypothesis it suffices even to retain the signs on the particular comparison problem being answered.

**Theorem 2.** The corresponding spinor question can have full special-linear tensor isomorphism (SL) complexity even when $b=0$. More precisely there is a family of diagrams with a designated hyperbolic space, a specified preserved half and a supplied central cyclic Sylow subgroup of odd prime order other than three. Its action has no fixed vector other than zero. Every comparison has determinant one on the hyperbolic space, and asking for spinor norm one there is equivalent to SL. The prime may grow with the input and the supplied group has polynomial order.

Section 7 extends the orthogonal reduction to matched towers with nilpotent factors. On the unresolved pieces an odd number of equal maps contributes the determinant of just one multiplicity space.

The important step for Theorem 1 at two is to control the determinant without listing all elements of the subgroup, all its conjugates or all maps on multiplicity spaces. We construct polynomially many operators. For a prescribed matching of these operators the contribution from all higher-dimensional types is explicit. This works even if the commutant contains full matrix algebras of unbounded dimension.

## 2. Alignment and removal of the three-part

For a nonempty comparison and one of its maps $h$ on $V$, write $G'$ and $D'$ for the target groups. Then $hDh^{-1}$ and $D'$ are Sylow subgroups of $G'$ when $D,D'$ are corresponding Sylow subgroups. They can be aligned by an element of $G'$ of positive determinant, as in the [Sylow alignment proof, Sections 1 and 6](../ExteriorSquaresAndTensorOrientation/matrix.md). In detail, for $L=\ker(\det|_{G'})$ both subgroups have the same image in $G'/L$, since it has order at most two and a Sylow subgroup maps onto a Sylow subgroup of the quotient by comparing indices. Both are Sylow in $D'L$. A conjugator there can be written $d'x$ with $d'\in D'$ and $x\in L$. Then $x$ alone suffices. Left multiplication by a lift of $x$ preserves the sign. Hence any restriction containing all aligned comparisons suffices. The procedure below uses this implication and never asks for a comparison conjugating two unknown groups.

In the nilpotent version write $D=P\times Q$ with $P$ its Sylow three-subgroup and $Q$ its characteristic prime-to-three complement. Their generators can be obtained by powering the supplied generators, using exponents congruent to one on the desired part and zero on the other, based on the three-part and the complementary part of
$$
           |\mathrm{GL}_n(k)|=3^{n(n-1)/2}\prod_{i=1}^n(3^i-1).
$$
The bit lengths are polynomial. For a pure prime-to-three group we start with $P=1$.

On the current orthogonal space $W$ let $JW$ be the sum of the images of $p-1$ for generators of $P$. This equals the sum for all group elements by writing a product minus one as a telescoping sum with the differences on the left. The fixed space $W^P$ equals $(JW)^\perp$ by adjunction. If $JW\ne0$, its intersection $F$ with $W^P$ is nonzero. Indeed a nonzero module of a finite three-group has nonzero fixed vectors by counting orbits modulo three on its vectors. Then $F$ is totally isotropic. Mark
$$
               F\subseteq F^\perp\subseteq W,\qquad W_1=F^\perp/F
$$
by inclusions and projections, retaining the induced nonsingular form on $W_1$. All marks are functorial under aligned comparisons. Repeat on $W_1$ until $P$ acts trivially. The factor $Q$ preserves every step. In adapted bases choose the last quotient basis dual to the first via the form. The first and last determinant factors cancel. Thus each step costs only the ratio of the target and source adapted basis determinants, in addition to the determinant on the new space. This is the [isotropic quotient construction, Section 10](../ExteriorSquaresAndTensorOrientation/matrix.md). Mismatched dimensions at corresponding steps exclude an aligned comparison and hence exclude any comparison.

From here on $W$ is the remaining space, with the induced action of $Q$. If it is zero, the accumulated basis correction and ordinary feasibility suffice. Write $A=k[Q]\subseteq\operatorname{End}(W)$ for the **represented** algebra, obtained by linear closure under products with the generators and the identity. The adjoint involution $*$ preserves $A$, since $g^*=g^{-1}$ there for $g\in Q$.

## 3. Simple factors and the skew-adjoint test

We give the elementary algebra details to make the choice of operators and their cost explicit. The algebra $A$ is a direct sum of simple ideals. Indeed any ideal has a complementary ideal by averaging a linear projection onto it under left and right multiplication by $Q\times Q$ (with inverse on the right). This averaging proves existence only. Ideals giving such a decomposition annihilate one another, and the identity splits into their central identities. Induct to simple ideals. The center of each is a finite field, since every nonzero central element in a simple algebra is a unit. The central primitive idempotents split $W$ into nonzero spaces.

These idempotents can be found by linear equations. In the center compute the subspace satisfying $z^3=z$. It is a product of copies of $k$, one per field. Successively split by the three eigenvalues of each member of a basis of that subspace, using the three Lagrange projection polynomials for $0,1,-1$. This gives precisely the primitive central identities. We will also use the following elementary consequence. In any finite extension $E/k$ given by its multiplication, the roots of a separable polynomial $f$ over $E$ can be listed in polynomial time in the explicit dimensions and degree. Apply the same splitting to $E[t]/f$, a product of fields, and keep the factors of dimension one over $E$. In such a factor read the scalar value of $t$ by linear equations. This avoids enumerating the field.

Put all central primitive idempotents in a set of labels. Labels are endomorphisms of $W$, with separate colors allowed to distinguish lists. The involution permutes the central idempotents. The sums over its orbits are self-adjoint and give a nonsingular orthogonal decomposition. We say a nonsingular summand has a **skew-adjoint test** when we give a nonempty set of labels, each zero on its orthogonal complement and invertible and skew-adjoint on the summand.

Here is why such a test suffices. In source and target bases on matched summands choose one test $a$ and its specified image $a'$. With Gram matrices $B,B'$ the matrices $Ba,B'a'$ are nonsingular alternating. For the actual comparison matrix $h$ in these coordinates,
$$
       h^t B'a'h=Ba,\qquad
       \det h=\operatorname{Pf}(Ba)/\operatorname{Pf}(B'a').
       \tag{1}
$$
This congruence identity for the Pfaffian works in characteristic three. For example the alternating pairing sum defining the Pfaffian has integer coefficients. Its transformation follows over the rationals by taking the top exterior power and cancelling the factorial there, hence holds integrally as a polynomial identity and reduces to $k$. The Pfaffian can be evaluated by splitting off nonzero alternating pairs by congruence, tracking the basis determinants. No factorial is divided out in $k$.

* For two exchanged central idempotents $e,e^*$, the two signs of $e-e^*$ give the test on their sum.
* For a fixed idempotent $e$ on whose center field $E$ the involution acts nontrivially, use nonzero $z\in E$ with $z^*=-z$. Such a $z$ exists by subtraction. To make the choices compatible between inputs, choose one such $z$ by linear solving on each of these factors on **both** sides. Pool their minimal polynomials over $k$. In each such field label all nonzero skew roots of all the pooled polynomials. They are units on the corresponding summand. The polynomials are separable by finiteness of the fields. This rule is invariant under any isomorphism of the paired data, including self-maps, since the same pool is used everywhere.

It remains to treat a fixed central factor with involution acting trivially on its center. This is the case where a central skew test is unavailable.

## 4. The orthogonal blocks of a nilpotent group

Work on one such simple factor, with identity $e$, algebra $C=eAe$, field $E=Z(C)$ and image group $T$ of $Q$ on $eW$. Thus $T$ consists of isometries, spans $C$ and is nilpotent. The same notation will be used for smaller corners. The involution fixes $E$ pointwise.

**Lemma.** Unless $C=k e$, one can functorially obtain either a skew-adjoint test or a nontrivial orthogonal decomposition by self-adjoint idempotents in $C$ permuted transitively by $T$. On each new piece the image of its stabilizer in $T$ spans the corresponding corner, which is simple and again has pointwise fixed center.

**Proof.** Form the set
$$
 \mathcal S=\{a\in C:a^*a=e,\quad
                 gag^{-1}\in\{a,-a\}\text{ for every }g\in T\}.
$$
All equations involving conjugation here are on the summand, with $e$ its identity. For each generator successively intersect the surviving subspaces with its two conjugation eigenspaces for $1$ and $-1$, dropping zero spaces. The resulting spaces at each stage are in direct sum, since a split within any one of the previous subspaces is direct. They need not span $C$. This bounds their number by $\dim_k C$ even if the generators do not commute.

Every nonzero $a$ in a final eigenspace is a unit in $C$. Indeed $aC=Ca$ by the conjugation rule and spanning, and this nonzero ideal is all of $C$. For two such elements of the same sign pattern their quotient commutes with every generator and hence belongs to $E$. Thus each eigenspace is a line over $E$. Also $a^*a$ commutes with $T$, since conjugation by isometries preserves $*$ and each sign squares to one. For a chosen nonzero $a$ in the line take all solutions $u\in E$ to
$$
                     u^2=(a^*a)^{-1}.
$$
They give exactly the elements $ua$ in $\mathcal S$ on that line. This uses pointwise fixation of $E$ by $*$ and the root procedure above. There are at most two solutions. The resulting set is intrinsic and has size at most $2\dim_k C$.

The set $\mathcal S$ is a group. For $a\in\mathcal S$, $a^*$ has the same conjugation signs, so $a^*=\epsilon a$ for some $\epsilon\in E^\times$ with $\epsilon^2=1$ by involutivity. If any member is skew, use all the skew members for the test. Otherwise every member is a self-adjoint involution, and they commute because products are self-adjoint.

The center of $T$ consists of scalars in $E$ and thus lies in $\{\pm e\}$ by the isometry condition. If $T$ is abelian, this gives $C=k e$. In the other case the nontrivial nilpotent quotient $T/Z(T)$ has nontrivial center. Lift a nonidentity element of this center to $t\in T$. All commutators with $t$ lie in $\{\pm e\}$, so $t\in\mathcal S$ and $t$ is noncentral. Hence in the absence of skew members the simultaneous eigenspaces of $\mathcal S$ split the summand nontrivially. Their projectors are products of $(e\pm a)/2$ and belong to $C$. They are mutually orthogonal self-adjoint idempotents and their nonzero images are nonsingular. Obtain them by successive splitting, retaining only nonzero pieces.

Conjugation by $T$ preserves $\mathcal S$ and hence permutes these projectors. It is transitive since any orbit sum is a central idempotent of the simple algebra $C$. Let $f$ be one of the projectors. The corner $fCf$ is spanned by the $fgf$ with $g\in T$. Those terms are zero off the stabilizer of $f$ and give the corresponding restricted actions on the stabilizer. The corner is simple, since for a nonzero two-sided ideal $I$ in it one has $CIC=C$ and hence $I=fCf$. Its center is $fE$. To see surjectivity, transport a central element of $fCf$ to every other piece by the transitive group and sum the results. This is independent of the choices by centrality and the sum commutes with $T$. Thus it belongs to $E$. Since $f=f^*$, the involution fixes $fE$ pointwise. The new group is an image of a subgroup of a nilpotent group and is nilpotent. This proves the lemma. $\square$

Apply the lemma recursively. Include in the labels every projector used in the splitting and every skew test obtained, extending operators by zero on the other summands. One may use colors for the roles and depths. Every comparison conjugating the supplied subgroups sends these labels to the corresponding labels. At a split, stabilizer images can be generated by the orbit method. For each piece $j$ choose a word $t_j$ carrying a chosen piece to $j$. The words $t_{s j}^{-1}s t_j$ for generator letters $s$ give the stabilizer by telescoping. Compute one child this way and transport its data to its siblings.

We record a size detail about successive stabilizers. At a split into $q$ pieces, a generating list of length $h$ gives at most $qh$ generators by using just the forward letters in the displayed formula. Inverse-letter contributions are inverses of forward contributions for the reverse edge. The product of the branching numbers on a path is bounded by the original dimension, since equal-dimensional siblings divide the dimension at every split. Thus the lists stay polynomial, and the whole tree has at most twice the original dimension in nodes. The group is never enumerated.

### The terminal scalar pieces

First suppose an original simple factor already has $C=k e$. All of $Q$ acts on this entire summand by a single character $\lambda:Q\to\{\pm1\}$. Conversely every such nonzero common eigenspace is exactly one of these initial scalar summands. Indeed the action on a common eigenline gives an algebra map $A\to k$ because $Q$ spans $A$. This map factors through a unique simple summand, necessarily $k$. Its central idempotent is fixed by $*$ since $\lambda(g^{-1})=\lambda(g)$ on $Q$. The whole summand has the same character. Distinct scalar summands have distinct characters, again by spanning. In particular each is nonsingular. These are the spaces counted in Theorem 1.

Now suppose the original factor is nonscalar. Its terminal pieces are either all equipped with skew tests or all scalar corners. Indeed transitivity at each split and equivariance of the construction give identical outcomes on the children and on corresponding descendants. In the former case (1) handles every piece. In the latter case let $f_1,\ldots,f_s$ be its terminal projectors, so that
$$
              f_i C f_i=k f_i
$$
in the original factor $C$. All terminal projectors are conjugate under the original group $T$, by transitivity at every level. For each ordered pair of different terminal projectors label all the nonzero elements of $f_j C f_i$. This is a line over $k$. Indeed an element of $T$ taking $f_i$ to $f_j$ gives an invertible map between the pieces, and composing with its inverse reduces the corner to $k f_i$. There are only two labels per ordered pair.

The number $s$ is even. At the first split an element of $\mathcal S$ that is noncentral has a conjugate equal to its negative, since $T$ spans $C$. This exchanges its positive and negative eigenspaces and permutes the terminal pieces lying in them. Hence there are equally many terminal pieces in each. In particular the argument does not rely on the dimension of a multiplicity space being even.

Given a feasible matching of the labels, order the source terminal pieces and order the target by their matched images. On the first piece on each side choose any basis. For every other source piece choose a labeled isomorphism from the first and transfer the first basis by that map. Use the matched isomorphism to transfer the target basis. In these coordinates the unknown map on every piece is represented by the **same** matrix. Its determinant on the factor in these bases is therefore one. Changing back uses just the target basis determinant divided by the source basis determinant. This accounts for any permutation of the pieces. The argument uses the additional corner labels even when projectors alone would leave unrelated maps on the pieces.

These arguments finish the contribution from every nonscalar factor. The even repetition in the last paragraph is essential. Applying the same conclusion to an initial scalar summand of large dimension would incorrectly discard the problem on that summand.

## 5. Using ordinary decisions

For an initial scalar summand of dimension at most the chosen threshold, label every vector in it. This costs at most $\dim W$ times $3^{b_0}$ vectors. For larger scalar summands mark their sum $R$ by an inclusion, with the induced form. The separate initial central projectors already record the decomposition. Keep all original data, and all the inclusions and quotient maps used to reach $W$. Every aligned comparison satisfies these added conditions for some matching of the labels.

Here are details of the queries to avoid a search assumption. A finite set of operator labels on $W$ can be represented by the coordinate algebra $k^L$ with its coordinatewise multiplication and a bilinear map
$$
                   (x,w)\longmapsto\sum_{a\in L} x_a\,a(w).
$$
Its primitive coordinate idempotents are permuted, and the map enforces conjugation of the labels. Use a separate copy per color. For vectors replace the bilinear map by the linear map with those vectors as columns. Repeated labels may be removed within each color. Pinning images of coordinate idempotents tests partial matchings. The same convention handles sets of size one, and empty sets need no algebra. All these existence tests use ordinary TI.

First obtain a feasible cross matching or certify emptiness. After a positive test complete one label image at a time, keeping a feasible choice by ordinary queries. Similarly obtain generators for the image on the labels of the source self group with all added data. Order the labels, fix a prefix pointwise, and for every possible image of the next label complete one feasible permutation if it exists. The collected permutations generate by successive point stabilizers. The number of calls is polynomial in the label count. This is the permutation step of the [setwise stabilizer procedure, Section 3](../ExteriorSquaresAndTensorOrientation/matrix.md). We require no matrix lifts of those permutations.

For each of the resulting permutations, including the identity self permutation and the chosen cross matching, pin its whole matching. Its determinant contribution outside $R$ is now known. Use (1) on all tested pieces, the common-basis argument on terminal scalar corners of nonscalar factors and the explicit vector images on small initial scalar spaces. Concatenate bases in matching order. Multiply by the ratio of the target and source basis determinants and by the corrections in Section 2. In computing this ratio include the chosen bases of $R$ as well. Thus the total determinant is a known sign times the determinant of the map on $R$ in those bases. All formulas apply to any actual map inducing this permutation. In particular the independence of the remaining factor follows from the markings and does not assume that this map conjugates the groups.

If $R=0$, no further tests are needed. Otherwise ask the two signs on $R$ with that permutation pinned, as $O_0$ questions. For a negative request reflect the target coordinates on $R$, transporting all incident maps accordingly. A nonzero nonsingular symmetric space in odd characteristic contains a vector of nonzero norm by polarization, so a reflection is available. Even when the two supplied forms differ this change is an automorphism of the target form.

The source signs so obtained generate the entire sign image of the marked source group. Indeed lifts of the generating permutations together with the kernel generate that group, and the identity test includes every kernel sign. The marked cross set is a coset when nonempty. Multiplying its chosen sign by the source image gives all of its signs, exactly the original attainable signs by alignment. This final step keeps the correlation between permutations and the residual determinant. It would be incorrect in general to multiply the images obtained by two unrelated unpinned queries.

Choosing $b_0=b$ proves Theorem 1. The same reasoning decides reversal, or a promised fixed-sign question. For a product of orthogonal signs one may work on the orthogonal sum with the original inclusions retained, supplying a subgroup of the **joint** projected image. A list of individually realizable subgroups does not by itself give the required joint subgroup.

## 6. Spinor comparison with a central Sylow subgroup

We prove Theorem 2, keeping the prime order and the two endpoint questions explicit. For $k$ the square-class group is $\{1,-1\}$. We use the spinor norm with the bilinear norm of a reflecting vector as its value on a reflection. On a hyperbolic space $Y\oplus Y^*$ the map $(u,u^{-t})$ has spinor norm $\det u$. Indeed elementary additions have odd order and a diagonal scaling on one hyperbolic pair is a product of two reflections of combined norm class equal to the scale. The formula holds also for isometries preserving the first half, since the shear kernel has odd order. See [the reflection proof and conventions, Section 1](../SelfInjectiveAlgebrasAndSpinorComparison/matrix.md).

Start with an arbitrary diagram comparison with a designated linear vertex $X$, of dimension $n\ge1$, whose determinant is to be tested. This single sign problem is equivalent to SL under the specified reductions by the [single-product theorem](../IntermediateProblemsInTensorOrientation/fourteen-signs.md). In the direction from SL one tests the seven nonzero linear combinations of the three bits on direct sums. A nonempty affine subspace of $\mathbb F_2^3$ contains zero precisely when every such functional can attain zero, by linear separation of a translate from its direction. Zero-dimensional direct sums need only ordinary feasibility.

Let $N_0$ be the maximum of the original vertex dimensions, including $n$. Choose an odd prime $\ell\ne3$ with
$$
                 d=\operatorname{ord}_{\ell}(3)>N_0,\qquad d\text{ odd}.
$$
Here the size matters. Among primes congruent to $11$ modulo $12$, quadratic reciprocity gives $(3/\ell)=1$ and $(\ell-1)/2$ is odd. At most $O(N_0^2)$ primes divide $\prod_{i=1}^{N_0}(3^i-1)$ by its bit length. The [prime number theorem in arithmetic progressions, e.g. Theorem 1.3](https://personal.math.ubc.ca/~bennett/BeMaObRe-IJM-2018.pdf#page=5) therefore gives a suitable prime of polynomial size, for instance $O((N_0+1)^4)$. Trial division and successive powers up to $\ell-1$ give a deterministic polynomial procedure. This is an existence and cost argument, with no numerical search result assumed.

Take $E=k[\alpha]$ with $\alpha$ of order $\ell$. To construct it split the separable algebra
$$
                      k[t]/(1+t+\cdots+t^{\ell-1})
$$
by the fixed-algebra procedure of Section 3 and take one field factor. Every such factor has degree $d$, the Frobenius orbit length of a nonidentity $\ell$-th root of unity.

Adjoin to the diagram an independent block with exactly the comparisons $s\in\langle\alpha\rangle$ on a copy $E_1$ of $E$, by multiplication. Here is one implementation. Take copies $E_1,\ldots,E_\ell$, mark multiplication by $\alpha$ as an endomorphism on each, and fix the last space pointwise. Use the field multiplication arrows $E_i\times E_1\to E_{i+1}$ for $1\le i<\ell$. Commuting with multiplication by $\alpha$ forces multiplication by a nonzero element of $E$, since $k[\alpha]=E$. The arrows make these multipliers $s^i$, and the last condition gives $s^\ell=1$. Conversely each such $s$ works uniquely.

Adjoin $Y=X\otimes E_1$ by its universal bilinear map, its dual by evaluation and the designated space
$$
                V=Y\oplus Y^*
$$
by the two inclusions, with its standard hyperbolic form. Use identical auxiliary coordinates on both inputs. For a comparison $g$ on $X$ the induced map is $(u,u^{-t})$ for $u=g\otimes m_s$, where $m_s$ is multiplication by $s$. All these maps preserve the specified half $Y$. Their determinant on $V$ is one and
$$
                \theta_V=\det u=(\det g)^d(\det m_s)^n=\det g.
$$
Here $\det m_s=1$ by odd order and $d$ is odd. Every original comparison has exactly $\ell$ extensions and all give the same spinor sign. This preserves reversal and fixed-sign promises as well.

The projected self group is the direct product of the original image on $X$ and $\langle\alpha\rangle$. The factors intersect trivially because a tensor product acting as the identity forces reciprocal scalar maps, and the odd-order scalar group intersects $k^\times$ trivially. The order of $\mathrm{GL}_n(k)$ is prime to $\ell$ by the choice of $d$. Consequently the second factor is the unique Sylow $\ell$-subgroup, central and given by a single explicit generator. It has no nonzero fixed vector on either half. In fact since $d>N_0$, the entire original diagram group has order prime to $\ell$ by its embedding into the product of the original general linear groups. The independent cyclic factor is therefore a central Sylow subgroup of the full new self group too. For the converse reduction on diagrams with a specified preserved maximal half, the spinor norm is computed by the determinant on that half. Use common hyperbolic coordinates, as supplied in this family. This is a single designated determinant question, proving Theorem 2. $\square$

## 7. Extensions by nilpotent factors

The argument also works for a tower, allowing nonnilpotent groups. This gives a criterion involving odd-dimensional irreducible types of substantially larger degree than one.

**Theorem 3.** Suppose on the remaining orthogonal space we are given a group $D$ of order prime to three and a tower
$$
                1=N_0\le N_1\le\cdots\le N_h=D
$$
by generators. Require each $N_i$ normal in $D$ and the factors $N_{i+1}/N_i$ nilpotent. As in Theorem 1 require that simultaneous alignment of all these subgroups retains the sought signs. There is a reduction with ordinary TI decisions and residual $O_0$ questions on at most one multiplicity space per selected simple matrix factor $M_s(k)$ of $k[D]$ with **odd** $s$. No other factors need be retained. Logarithmic multiplicity on each such odd factor suffices for ordinary TI alone. In particular the group can be solvable of arbitrary derived length with a supplied matched derived series. For a metabelian group only the original group generators need be supplied, provided group alignment retains the signs.

**Proof.** We construct a tree of orthogonal subspaces. At depth $i$ each continuing node is a summand $U$ with the following properties.

* Its projector $f$ belongs to $k[D]$, and $D$ permutes the nodes of its depth.
* Its stabilizer $T\le D$ on the set of nodes satisfies that $T\cap N_i$ acts on $U$ by signs.

At the root these properties hold for the identity projector. The image on $U$ of $T\cap N_{i+1}$ is nilpotent. In fact modulo the image of $T\cap N_i$ it is a quotient of a subgroup of $N_{i+1}/N_i$, and the image divided out is central. A central extension of a nilpotent group is nilpotent by the lower central series. Apply Sections 3–4 to this image. All contributions except its initial scalar summands are finished by the tests there. Keep its initial scalar summands as the continuing children. Their projectors, extended by zero, belong to $f k[D] f$ since on $U$ they belong to the represented algebra of $T\cap N_{i+1}$. The children are permuted under $D$ by normality of $N_{i+1}$ and functoriality. A child stabilizer is contained in its parent stabilizer because different parents are orthogonal and nonzero. Thus the sign property holds at the next depth. A sole child equal to its parent may be recorded at successive levels.

For each step one can compute $T\cap N_{i+1}$ directly from the supplied generators of $N_{i+1}$ by the orbit construction on the already known nodes, since this is exactly the stabilizer there of $U$. Thus no repeated subgroup intersection algorithm is assumed. There are at most $\dim W$ nodes per level. The polynomial costs of Sections 3–4 apply separately at each node. Use distinct colors for the levels and roles. Parent incidences are determined by the projectors. The choices of labels for centers with nontrivial involution use the pooled polynomials across the relevant factors on both sides as before.

At depth $h$ the whole stabilizer of each remaining piece acts on it by signs. For each $D$-orbit of these pieces include, for each ordered pair, all maps induced between them by elements of $D$, extended by zero elsewhere. There are at most two per pair since any two differ by a stabilizer action. It suffices to label both signs of one such map, obtained by orbit traversal. This enlarged set is still intrinsic. A matched permutation of the labels sends each orbit of pieces to an orbit since the links specify the complete relation within each orbit. Include the terminal projectors themselves in a separate color.

For clarity, let the pieces of one orbit have projectors $f_1,\ldots,f_s$ and common dimension $m$. Their sum commutes with $D$, hence gives a central idempotent of $k[D]$. Each corner $f_j k[D] f_i$ is spanned by the transports just described and is one-dimensional, since $f_j g f_i$ vanishes unless $g$ carries the indicated piece to its partner. By choosing transports from one piece to the others and composing with their partial inverses, these lines give matrix units. Thus this central idempotent is simple with factor $M_s(k)$ of multiplicity $m$.

After a matching has been pinned, transfer bases from a chosen first piece by the labeled maps on the source and their images on the target. Exactly the same unknown matrix occurs $s$ times. For even $s$ this finishes the determinant, and for odd $s$ only the determinant on the chosen first piece remains, up to the basis corrections. Small pieces may be handled by labeling all their vectors. For larger odd orbits form the residual orthogonal sum using one source piece per orbit and its matched target piece. This choice is made **after** each matching is pinned. It imposes no earlier invariance requirement on an orbit representative. Apply the generator and kernel argument of Section 5. This proves the reduction and the multiplicity bound.

For the metabelian assertion use $N_1=[D,D]$, $N_2=D$. The algebra $k[N_1]$ is obtainable even without generators of $N_1$. Start from the identity and commutators of the supplied generator letters, then close their linear span under multiplication and conjugation by the generators and their inverses. The result equals $k[N_1]$ because the commutator group is the normal closure of these commutators and inverses of finite-order elements are positive powers. This algebra is commutative. Hence at the first level only Sections 3 and the initial scalar case of Section 4 are needed, using just the algebra. At the second level use the ordinary orbit procedure on the original generators. The tower in this case is preserved by any group alignment. $\square$

As a small example of the odd orbit, the signed permutation action with all diagonal signs and a transitive permutation group of odd degree $s$ and order prime to three gives the factor $M_s(k)$. For a concrete nonnilpotent choice take a cycle of length five acting on the five signs. On $m$ copies, supplied with this two-level tower, only one $m$-dimensional space remains from the $5m$-dimensional vertex. An even orbit of the same kind leaves none. The argument for general towers accounts also for all the other summands and their potential coupling through the original data.

## 8. Scope and examples

For an example where the two-group argument uses large multiplicities, take the two isometries of the dot product on $k^2$
$$
               Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
               X=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$
Use $a\ge1$ tensor factors and a further multiplicity space $k^t$, and let $D$ be generated by $Z_i,X_i$ on the respective factors. The relation $Z_iX_i=-X_iZ_i$ and commutation across factors show that $D$ is a two-group. Its algebra is $M_{2^a}(k)\otimes I_t$ by the matrix units on each factor. There is no one-dimensional constituent, and the commutant is $I\otimes M_t(k)$. In this example $Z_iX_i$ already gives a skew test. The multiplicity $t$ is arbitrary.

One can realize this $D$ as precisely the projected group with bounded-arity data. Mark $T\otimes T$ for each $T=Z_i,X_i$ as a tensor on two endomorphism slots, and also mark the matrix units on the multiplicity factor. Any self map conjugates each $T$ to a sign times itself, by equality of nonzero pure squares. All sign choices are induced by elements of $D$ by the anticommutation relations. After dividing out such an element the map commutes with both full matrix factors, hence is scalar, and $-I\in D$. The example separates the bound on multiplicities of linear characters from a bound on the whole commutant of the supplied group.

Theorem 1 does not require any order information on the rest of the diagram. Its hypothesis about supplied subgroups is substantive. For a rigid projected pair the only group available is trivial and the full measured vertex is a single scalar summand. Even a central involution acting as $-I$ can leave that entire summand. Theorem 2 also shows why fixed-point-free odd actions, successful for orthogonal determinants, cannot by themselves eliminate spinor comparison without resolving SL. The general reductions of special orthogonal or special-linear comparison to ordinary TI remain open here.

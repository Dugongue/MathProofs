# Binary multiplicities in every fixed tensor order

**Theorem.** Fix a positive integer $d$. Over an arbitrary finite field $F$, let the supporting spaces have given operators with every elementary divisor occurring at most twice. Under the product of their centralizer groups, transport between lists of dense tensors of orders at most $d$ can be decided and the transporters counted in Las Vegas expected polynomial bit time. This is deterministic polynomial time in fixed characteristic. The tensors can use natural or dual indices and repeated occurrences of a group. The same holds for isometries of nondegenerate bilinear forms whose asymmetries satisfy the elementary divisor hypothesis.

The isometry assertion follows by appending the forms as tensors and taking $S=B^{-1}B^{\mathsf T}$ on the support with form $B$. Every isometry commutes with this operator. Increase $d$ to at least two when needed.

This research draft extends the order-three result in [Binary multiplicities with arbitrary Jordan lengths](../IntegralSubrankAndTensorIsomorphism/Filtered.md), here called the filtered comparison. It addresses the form-preserving group question [of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135#page=10). Neither extension degrees nor Jordan lengths are bounded. The dependence on $d$ will be substantial. Four issues arise beyond order three.

* A displacement can involve any simple binary module of bounded tensor degree. We compute its first cocycles by a truncated polynomial algebra.
* No classification of the orbits of higher binary tensors is needed. We study the projections of a stabilizer over the algebraic closure, imposing all Frobenius identifications only after this step.
* The number of families of possible finite symmetry groups at later stages must remain bounded independently of how many earlier symmetries were found.
* Small projective groups over growing fields need not have small linear lifts. We give the scalar algorithm directly for extensions without a splitting.

## 1. The filtered comparison used here

We recall its algorithm, indicating the precise interfaces. Throughout this proof the fields in a parameter description are over the prime field, even if the original tensors use $F$. Put $Q_0=4d+10$. Groups on fields of cardinality at most $Q_0$ are put directly into the listed type below. A second constant bound on the sizes of lists is established in §5.

In the algebra commuting with each operator, let $J$ denote the radical. The unit group has kernel $1+J$ and a section consisting of general linear groups of sizes one and two over the elementary divisor fields. Reduction on equal lengths and lifting the residue field by separability give these maps, as in §1 of the filtered comparison. A binary position $i$ over $K_i$ has a scalar $\lambda_i\in K_i^\times$ and, up to known changes of source and target bases, matrix
$$
                  \lambda_i\iota_i(Z).
$$
Here $\iota_i$ embeds the field $k$ of its current cluster into $K_i$. The cluster matrix $Z$ is initially free in $\mathrm{GL}_2(k)$. A cluster may instead preserve a line, an unordered pair of lines, or lie projectively in an explicitly listed group of bounded order. The line and pair must be rational as sets over $k$. Changes of bases are implemented by the section. Initially there is one cluster per binary position. We retain all the original transport equations through every restart.

Include the shears of line stabilizers with $1+J$ in $U$. Filter by the powers of $J$ on natural modules, split by copies of residue modules, and refine on line-marked planes by their invariant line. Reverse on duals. The other parameters preserve these splittings and $U$ acts unitriangularly. Use total filtration degree, breaking ties by individual tensor words. Each successive layer $E$ involves at most $d$ positions. Marked pairs and listed planes remain whole at this step. Let $P$ be the product of $\mathrm{SL}_2(k)$ on the free clusters. The remaining parameters outside $U$ normalize $P$.

On each input $x$ separately, find the first layer on which some element of $P$ fails to lift through $U$ to a stabilizer of the prefix including the layer. One tests elementary transvections with coefficients from prime-field bases, by unitriangular transport on prefixes. The test suffices since the image of a stabilizer is a subgroup. Unitriangular transport and subgroup operations here are those of [the scalar transport lemma, §§2–4](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md). In particular translations on a layer under the unipotent prefix stabilizer are found by additive image and kernel computations. If there is a first failure, let $R_x$ be this prime-field translation space, using the preceding prefix. A lift of $a\in P$ fixing that prefix displaces the new coordinate by a well-defined
$$
              c_x(a)\in E/R_x,\qquad c_x(ab)=c_x(a)+a c_x(b).
$$
This follows by composing affine actions. A true transporter $u h$, with $u\in U$ and $h$ in the complementary parameters, gives the same first failure on both sides. It gives $h R_x=R_y$ on the layer and $c_y(hah^{-1})=h c_x(a)$ by conjugation. Reject discrepancies. The case of no failure is handled in §6.

Extend scalars on this layer from the prime field to a finite field $M$ containing the word fields and, where needed, their quadratic extensions. Its degree is polynomial for fixed $d$. Split by embeddings, which agree on $F$ within each original word. On dual indices identify the binary contragredient with the natural action up to a scalar. Split the marked pair planes into their two lines and the listed planes into arbitrarily chosen coordinate lines. As in §7 of the filtered comparison, use all translated ordered decompositions indexed by the product $A$ of swaps and listed projective groups occurring on the word. A translated decomposition is obtained by applying those matrices to the chosen bases, with any lifts of the listed projectivities. Different lifts only rescale blocks. A true transport with finite part $\delta$ carries the decomposition for $\gamma$ to that for $\delta\gamma$. After pulling bases back, all the nonfree actions in such a match are scalar on each block. The number of translated orders is bounded once the individual list bound is fixed.

## 2. Choosing a simple factor for arbitrary order

On every free group $G=\mathrm{SL}_2(\mathbb F_Q)$, $Q=p^e$, let $V_i$ denote the natural plane with the $p^i$-twist, indices read cyclically modulo $e$. Refine the ordered blocks by a filtration equivariant for all free general linear factors. Its successive factors on $G$, up to determinant characters, are
$$
                 L=\bigotimes_i \operatorname{Sym}^{a_i}V_i,
       \qquad 0\le a_i<p,\qquad \sum_i a_i\le d .
$$
The sum of the degrees across all groups is at most $d$.

Here are details for arbitrary $d$. Add one tensor factor at a time. Multiplication $\operatorname{Sym}^a V\otimes V\to\operatorname{Sym}^{a+1} V$ has kernel $\operatorname{Sym}^{a-1} V\otimes\det V$ for $a>0$ by the two-variable polynomial syzygy. At $a=p-1$ the pure powers in $\operatorname{Sym}^p V$ give the next twist. The quotient is $\operatorname{Sym}^{p-2} V\otimes\det V$. For example, the polynomial differential maps into $\operatorname{Sym}^{p-1} V\otimes V$ with kernel the pure-power span, and multiplication after it is zero by Euler's identity. Dimensions give the assertion. A carried twist can be added again, since each carry lowers the number of natural indices counted with multiplicity by $p-1$. All operations use fixed-size spaces per split block.

These factors are absolutely simple. Interpolating the upper transvection action isolates the first raising operator on each twist since distinct exponents $\sum b_i p^i$ with $0\le b_i\le a_i$ are below $Q$. Likewise for lower operators. On each twist the raising and lowering operators generate all matrix units by projecting onto the distinct commutator weights $a_i-2j$ and using adjacent entries, with the natural plane in characteristic two handled by the two matrix units directly. This argument proves simplicity and does not require interpolation in the algorithm.

In each translated order take the resulting descending chain $E=E_0\supset\cdots\supset E_b=0$ after extension. Write $R$ for the extension of $R_x$. Take the last $j$ such that all cocycle values lie in $(E_j+R)/R$. Testing generators suffices. The map
$$
                E_j/E_{j+1}\longrightarrow(E_j+R)/(E_{j+1}+R)
$$
is a nonzero surjection, hence an isomorphism. Projecting gives a nonzero cocycle in the indicated simple factor, computed by linear algebra. This procedure commutes with the transporter correspondence on translated orders. Trivial modules cannot occur, since all free special linear groups are perfect by the transvection commutator argument.

## 3. The possible displacements

An inner cocycle $c(a)=av-v$ gives a unique $v$, recovered by linear equations on generators. It is nonzero, and its projective class transforms by the tensor action of the embedded free matrices. If two different special linear groups act nontrivially, every cocycle is inner. Indeed on restricting to one such group the class modulo inner cocycles is fixed by the other, by the identity $(b-1)c(a)=(a-1)c(b)$ for commuting elements. This class space is the class space for the first module tensored with the other modules by linearity. It has no invariants under the second group. After subtracting an inner cocycle to kill that restriction, the other values are invariant under the first group, hence vanish.

It remains to consider a single $G$ as in §2. We prove that, up to twisting, a non-inner cocycle can occur only on
$$
                       \operatorname{Sym}^{p-2}V_0\otimes V_1.
$$
Trivially acting factors contribute zero by perfectness. Normalize the cocycle to vanish on the diagonal torus by averaging, for this proof only. Let $N$ denote the upper transvection group, with elements $u(t)$. In the group algebra over $M$ define $x_i$ as the coefficient of $t^{p^i}$ in the unique polynomial of degree below $Q$ representing the function $t\mapsto u(t)$. Then
$$
               M[N]=M[x_0,\ldots,x_{e-1}]/(x_0^p,\ldots,x_{e-1}^p)
$$
where the right side denotes the truncated polynomial presentation. Indeed the augmentation of each $x_i$ is zero, so its $p$-th power vanishes by commutativity and exponent $p$. On the test module with all $a_i=p-1$ the monomials in these operators carry the all-lower vector to independent multiples of the standard tensor basis, by the same coefficient argument as in §2. Dimension proves the presentation. On $L$ this identifies the module with the truncated polynomial space $0\le b_i\le a_i$, with cyclic vector the all-lower vector and multiplication killing overflow. The diagonal torus acts on $x_i$ by weight $2p^i$.

Represent the cocycle as the displacement of a torus-fixed extra vector $w$ in an extension of the trivial module by $L$. Put $y_i=x_i w\in L$. These vectors have weights $2p^i$ modulo $Q-1$ and satisfy
$$
                  x_j y_i=x_i y_j,\qquad x_i^{p-1}y_i=0 .
$$
Modulo replacing $w$ by $w-v$ with $v\in L$, the only possible remaining term of $y_i$ is a multiple of $\prod_{j\ne i} x_j^{a_j}$ with $a_i\le p-2$. To check this, first consider coefficients divisible by $x_i$ in $y_i$. For each possible preimage monomial $x^b$ the coefficients of $x^{b+e_i}$ in the $y_i$ for which $b_i<a_i$ all agree, by comparing the common product with two different variables. Subtract that multiple of $x^b$ from $w$. All such monomials used have weight zero. A remaining term of $y_i$ lacks $x_i$, so multiplication by each $x_j$ for $j\ne i$ kills it by the relations. The last relation rules it out when $a_i=p-1$.

A surviving term therefore requires
$$
                 \sum_j a_j p^j\equiv(2a_i+2)p^i\pmod{Q-1}.
$$
For $e=1$ this requires $a_i=p-3$, impossible since $Q>Q_0$. Otherwise rotate the digits so that $i$ is first. The right side becomes $2a_i+2$ between $2$ and $2p-2<Q-1$. Thus the rotated expansion equals this integer. Comparing its units digit gives $a_i=p-2$, with next digit one and all others zero. The position is unique, since $e=2,p=3$ was excluded by the field bound. The restriction to $N$ detects the cocycle class by averaging a fixed point over the cosets of index $Q^2-1$, an invertible index. We have proved that the possible class space has dimension at most one.

In the exceptional case, rotate notation back by the indicated twist. Use
$$
               L\subseteq W=\operatorname{Sym}^{2p-2} V_i
$$
by multiplying a degree $p-2$ form by a $p$-th power. The image omits just the middle monomial $X^{p-1}Y^{p-1}$. The quotient is trivial for $G$, by direct substitution of elementary matrices. The displacement of this middle monomial gives a non-inner cocycle in $L$. Indeed $W$ has no invariant vector. Torus weights allow only the middle monomial since $Q-1>2p-2$ in the exceptional case, and an upper transvection moves it. This proves that every non-inner cocycle is the displacement in $W$ of a unique vector. Solve for that vector by linear equations. The construction is equivariant under the general linear action up to scalar determinant characters, so the projective form again transforms as required. Its degree is bounded since $p-1\le d$. The group algebra and averages above are used only to prove the assertion.

## 4. A bounded array over the algebraic closure

Record for every translated order its selected factor label pulled back to the original ordering and its inner or exceptional type. Reject unless the two records align by a left translation in $A$. Use one such alignment for reindexing. The remaining translations belong to the subgroup $D$ preserving the source record. Keep just the positions indexed by $D$ on each aligned side. These positions have identical labels under the pullback. Thus the resulting projective tensors or exceptional forms have exactly the same embeddings on the free indices. Any genuine solution must match the resulting arrays up to left translation by some element of $D$. The ambiguity is retained. These are necessary tests, and all original equations stay in force.

Temporarily give each distinct pair (free cluster, embedding) of a selected simple tensor an **independent** copy of $\mathrm{PGL}_2$ acting projectively on its binary forms. One copy acts on each positive symmetric degree, including all its repeated indices. For an exceptional form take just one copy at the indicated twist. Let $G_*=\mathrm{PGL}_2(\overline{\mathbb F}_p)$ and let $m$ be the number of copies. All these actions on projective tensors are well defined. Form
$$
 \mathcal C=\{g\in G_*^m \mid \text{for some }\delta\in D,\quad
              g[X_\gamma]=[Y_{\delta\gamma}]\text{ for all }\gamma\in D\}.
$$
If empty reject. Otherwise this is a coset $g_0 H$ of the analogous source stabilizer $H$. The group of compatible pairs is a subgroup of $G_*^m\times D$, mapping onto $H$. Its kernel on projecting to $D$ consists of pointwise projective stabilizers of the array.

We explain the effective algebraic geometry used below. For fixed $d$, the number of matrix variables and the degrees in each such comparison are bounded in terms of $d$ alone. For any *fixed* translation the equations are simultaneous proportionalities and nonvanishing determinants. The equations of bounded degree can be compressed to a basis of their coefficient span. Thus the complexity of this one algebraic set, including that of every coordinate projection, is bounded independently of $|D|$. One may work in affine charts normalized by one nonzero entry per matrix. To eliminate one variable in a constructible formula, take disjunctive normal form, collect all inequations into a product, branch on vanishing leading coefficients and use the univariate Euclidean algorithm on the equations. With no nonzero equation one only needs a nonzero inequation polynomial. Otherwise a nonconstant gcd has a permissible root exactly when it does not divide the inequation product raised to the gcd degree. These are constructible tests on the remaining coefficients. This proves the required bounds by iteration, including for universal conditions by complementation.

Once the bound on $|D|$ in §5 is established, one may also use this procedure on the whole finite union. One can find a representative by successively choosing coordinates in the projections, factoring bounded-degree polynomials or avoiding a bounded set, in extensions of bounded relative degree. Finite projections can be completely listed the same way. A constructible subset of the affine line is finite or cofinite, with a uniform bound on the smaller side of this alternative. Hence for a finite coordinate projection of the pointwise stabilizer there is a bound $B_0(d)$ on its order independent of $|D|$, by applying this observation to each of the normalized matrix entries.

## 5. A restriction from the projected group

For each independent copy project $H$ onto that copy. All these groups and their projected cosets are constructible. We give the three alternatives.

### 5.1. A preserved point or pair

If a projected group preserves a point or an unordered pair of points on the projective line over the algebraic closure, choose such a set by the above constructible tests. Its image under the corresponding coordinate of $g_0$ is forced. This gives a mark for the original cluster by transporting across its embedding. We use the rationalization of [the binary projective descent proof, §2](../MatrixMultiplicationUnitTargetsAndTensorIsomorphism/Transport.md). In brief, a point of degree two gives a rational unordered pair by adjoining its conjugate. A longer orbit forces at most one projectivity by three points. A noninvariant pair and its conjugate together have at least three points, so testing the two possible assignments on each pair gives at most four rational projectivities. These constitute a coset if nonempty. A nontrivial group of this size is abelian and preserves the eigenlines of any nonidentity element. A singleton allows any rational point and its prescribed image. This gives rejection or a rational point or pair correspondence, hence retires a free cluster.

### 5.2. Proper projection without such a set

We give a uniform bound also covering repeated restarts. Let $B$ be at least $60$, $B_0(d)$ and all projective group orders for fields of size at most $Q_0$. Maintain listed groups of order at most $2B$ whose nonabelian simple composition factors have order at most $B$.

First every proper projected group without a preserved point or pair is finite. Here is a proof using only the finite subgroup classification. Every finitely generated subgroup is finite since all coordinates lie in finite fields. If the whole group has no invariant point or pair, some finite subgroup already has none, by the descending chain condition on the projective space of degree-two divisors, allowing double points. A proper constructible subgroup is not dense, since a dense constructible subset of the irreducible group contains an open subset whose translates all intersect it. If the group were infinite, the finite subgroups containing the chosen finite subgroup would have unbounded orders. By [Faber, Theorem D](https://arxiv.org/pdf/1112.1999#page=5) these would include conjugates of $\mathrm{PSL}_2(s)$ for unbounded field sizes $s$. Such groups cannot lie in any fixed proper closed set. Indeed a nonzero homogeneous equation on projective matrices remains nonzero on the dense chart given by a product of upper, lower and upper elementary transvections after any fixed conjugation. Its polynomial degree there is bounded independently of the conjugation. It cannot vanish on the full three-variable grid over a sufficiently large field. This is a contradiction.

For a finite projection, the image of the pointwise stabilizer has order at most $B_0(d)$. The quotient by this image is a quotient of a subgroup of $D$, hence its nonabelian simple composition factors have order at most $B$. For the latter assertion project a subgroup of a product successively to its factors and take kernels. A subgroup of a listed group of order at most $2B$ is either the whole group or has order at most $B$. The swap factors have order two. The classification just cited now bounds the projected group itself by $2B$. Indeed the only orders above 60 without a point or pair are of projective special or general linear subfield type, with a simple special linear projective subgroup of index at most two.

List the projected coset and retain only projectivities rational in the embedded cluster field. This is empty or a coset of a subgroup satisfying the same bounds. In the latter case absorb a representative and retire the cluster as listed. This proves the inductive bounds. In particular the earlier use of translated orders is polynomial, with $|A|\le(2B)^d$ independently of the number of restarts.

### 5.3. All projections full

In this case $H$ is a subdirect subgroup of a product of copies of a nonabelian simple group. Here $G_*=\mathrm{PSL}_2(\overline{\mathbb F}_p)$, simple for instance by taking the union of nested simple finite subfield groups. Such a subdirect subgroup is exactly a product of diagonals linked by automorphisms. To see this, project away the last coordinate. The kernel in the last copy is normal in that copy, hence either full, giving a direct factor, or trivial. In the latter case the last coordinate is a surjective homomorphism from the group on the preceding coordinates, already a product of simples by induction. Their commuting normal images give exactly one isomorphism and the others are trivial. The links can be detected by testing each pair projection for being a graph. In particular $H$ has no nontrivial finite quotient. Its normal subgroup fixing each array entry projectively has finite index, so equals $H$.

We give details of how to recover the graph automorphisms. An automorphism of $G_*$ permutes the root subgroups, which are exactly the centralizers of nonidentity elements of order $p$. Indeed such an element is conjugate to a translation, and direct calculation gives the translations as its centralizer. These subgroups are parametrized by their unique fixed points. Hence the automorphism acts on the projective line by a permutation $\pi$ conjugating each group element to its image. Compose on the target with a projectivity fixing the normalization so that $\pi$ fixes $\infty,0,1$. The three images before normalization are found by taking the fixed points of the images of one nonidentity translation at each of the three points. Conjugation on translations and on the subgroup fixing zero and infinity now gives
$$
           \pi(x+y)=\pi(x)+\pi(y),\qquad \pi(xy)=\pi(x)\pi(y).
$$
Thus the normalized automorphism is entrywise application of a field automorphism. Its graph on scalars is constructible by restriction to translations.

Such a field automorphism is a possibly inverse Frobenius power of bounded exponent in this situation. Indeed its scalar graph lies on a nonzero polynomial of bounded degree $D_1$ by constructibility. In a disjunctive presentation any nonempty clause must have a nonzero equation because the graph contains no open set. Multiply one such equation per nonempty clause. On $\mathbb F_{p^n}$ the automorphism is a power $p^r$, $0\le r<n$. If both $p^r$ and $p^{n-r}$ are greater than $2D_1+2$, substituting $(t,t^{p^r})$ gives a nonzero polynomial by distinct exponents, of degree below $p^n$, impossible. Along a nested cofinal sequence of finite subfields some single bounded positive or inverse power, including the identity, therefore works infinitely often and hence everywhere. Test these possibilities by constructible equality, expressing inverse powers by switching the sides. This bounds the graph computation also when $p$ grows.

It follows that the projected coset is specified by pair equations of the form
$$
                      [Y^{p^s}]=[C X^{p^t} D_1']
$$
with fixed outside matrices and bounded Frobenius powers. Here $X,Y$ are the already embedded occurrences of free cluster variables. Apply [binary projective descent, §§3–4](../MatrixMultiplicationUnitTargetsAndTensorIsomorphism/Transport.md) to each link, stopping on the first strict restriction. The new powers just change the embeddings. For distinct clusters the test yields rejection, a mark or a merger over the intersection field. For two occurrences of one cluster it gives rejection, a mark, descent to a proper fixed field or an automatic equation. Recall the argument. Rationality on the second field or comparison of the two embeddings gives $[X^\tau]=[C_1 X C_2]$. Comparing with its field conjugate and iterating around $\tau$ gives projective conjugacy constraints. Nonscalar constraints mark eigenlines. In the scalar case normalization and matrix Hilbert 90 give a free parameter over the fixed field up to two known changes of bases. These operations take place over fields of polynomial degree as proved in the cited argument.

It is impossible that all links are automatic, including the case of an empty link set. Otherwise the independent image of the original free parameters, with the prescribed twists now restored, lies entirely in the projected coset. It contains the identity, so the coset is $H$. The whole free special linear action would fix each selected projective line. By perfectness it fixes its vector. For an inner displacement this contradicts the nontrivial simple factor. For an exceptional displacement the vector in the larger module has nonzero displacement by construction. This proves strict progress in every case.

## 6. Arbitrary finite projectivities at the terminal step

Restart after each strict restriction with the updated cluster descriptions as in the filtered comparison. The sum of free field degrees over the prime field strictly decreases. A projective restriction suffices since the original scalars absorb all changes of lifts. The original tensor equations are retested on each pass.

When both sides pass every layer test, every element of $P$ has a lift through $U$ stabilizing the whole target. Restrict each free parameter to $\operatorname{diag}(t,1)$. For each special linear tuple, left multiplication by a target stabilizer lift gives a bijection from transporters under this restriction to those with that special linear part. This handles decision and restores a factor of $|P|$ to the count.

We justify the scalar algorithm at this step without assuming that listed projective groups lift to bounded linear groups. Parametrize a listed position by its **projectivity alone** and the separate original field scalars. Choose a normalized representative of each listed projectivity with identity represented by identity. Products of representatives differ from the chosen representatives of products by scalar factors in the cluster field. Push each factor to the original positions by their embeddings. This defines an actual group on the listed projectivities and their original scalars, equivalently the subgroup of the product of original linear groups described by those parameters. The separate scalars are unique once the projectivity and representative are fixed. Keep the ordinary redundant scalar parametrizations on the unlisted clusters.

The complement to $U$ now fits into an exact sequence
$$
                   1\longrightarrow D_0\longrightarrow L
                     \longrightarrow H_0\longrightarrow 1,
$$
where $D_0$ consists of the scalar parameters and $H_0$ is the product of listed groups and pair swaps. Write $s$ for the chosen section as sets. On any word $E$ let $K$ be the kernel in $H_0$ of the projection to the occurring factors. Its index is at most $(2B)^d$. For $a\in K$ the representative $s(a)$ acts identically on $E$. This is all the splitting needed by [the scalar transport algorithm, §§5–6](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md). We detail the adjustment since incorrectly treating the representatives as multiplicative would affect both the constraints and the count.

Use the same $D_0$-equivariant canonicalization of $U$-orbits. At a target prefix let $A$ be the projected stabilizer in $H_0$, $D'$ its scalar kernel, and take $A_0=A\cap K$. Enumerate prefix cosets using this bounded-index subgroup. Replace every application of a projected element $h$ to data by application of $s(h)$. A prefix lift $d s(h)$ is still described by a monomial system $\tau(d)=b(h)$, obtained by comparing the canonical prefix of $s(h)$ applied to the source with the target prefix. The character list depends only on the target support. For $a\in A_0$ use target as source. Its lifts act affinely on the canonical fiber with diagonal linear part $\rho(d)$, the scalar action on $E$. This follows by a fixed unipotent correction of the prefix and the equivariant projection of the translation coset. Their translations are fixed by $D'$ and independent of the lift, by conjugating $D'$ as in the scalar lemma.

In particular, for any selected coordinate set $I$ of the layer the map
$$
               a\longmapsto \rho_I(d)\pmod{\rho_I(D')}
$$
is a homomorphism on $A_0$. Indeed actual prefix lifts multiply, and $s(a)$ is identity on the whole ambient layer. Any factor-set error has trivial layer action. The scalar lemma implements this homomorphism test by the monomial feasibility test $\Psi$ for $(\tau,\rho_I)$, since
$$
                \Psi(b(a),1)=\Psi(1,\rho_I(d))^{-1}.
$$
This uses no multiplicativity of $b$. The kernel for the full layer admits lifts with identity linear part, so its translation map is additive. The extraction of translations and the fixed point modulo translations in §5 of that lemma therefore apply unchanged.

Finally composing a prefix match $d s(h)$ with a target stabilizer lift $d_a s(a)$ on the left gives the product of scalar linear parts on the layer, followed by the latter affine offset. Thus the joint scalar condition in §6 of that lemma still tests for a product of the **two chosen scalar parts**, with prefix right side $b(a)b(h)$. It does not need this product to be the scalar part relative to the representative $s(ah)$. The projected answer is $ah$, and further stages recompute prefix constraints from its own representative. All subgroup kernels, coset ratios and order computations are in $H_0$. This verifies the nonsplit version of the algorithm.

Consequently take the resulting parameter count, multiply by $|P|$, and divide by $|k|-1$ for each **unlisted** cluster. On those clusters a projective parameter has exactly that many lifts with the separate scalars forced. Listed clusters have already been counted uniquely. The word sizes, numbers of translated orders and degrees of all auxiliary extensions are polynomial for fixed $d$. Standard finite-field factorization gives the stated expected bound and is deterministic in fixed characteristic by prime-field Frobenius splitting. No stage enumerates a growing field or requires a simultaneous splitting field. This proves the theorem. $\square$

## 7. Consequences for other supplied actions

The same bounds hold if the acting group on a support is the unit group of a given unital matrix algebra $C$ over $F$ with supplied nilpotent ideal $J$ and complementary subalgebra
$$
                 C_0\simeq\prod_i \operatorname{Mat}_{m_i}(K_i),
                    \qquad m_i\le2 .
$$
Here the presentation includes the field coordinates and matrix units of the complement. There is no condition on the nilpotence length or the multiplicities of the natural $C_0$-modules in the support. In particular this applies to an algebra of simultaneous intertwiners of several operators on a single space, with this presentation. Its units are precisely the simultaneous centralizer. Any further forms or tensors of bounded order can again be imposed by adjoining them to both lists.

Indeed $C^\times=(1+J)\rtimes C_0^\times$ by inversion modulo the nilpotent ideal. Use the filtration by $J^i V$. To split adjacent subspaces as $C_0$-modules first project by the central idempotents, then on each factor use the first diagonal matrix unit, take a complement over the corresponding field and transport it with the other matrix units. This yields separate copies of the natural modules at every level. All occurrences of a particular residue factor use one matrix parameter, precisely the sharing allowed in §1. Any copy on which a triangular restriction is imposed later is refined along its invariant line. The unitriangular kernel, the bounded word analysis and the counting argument therefore apply unchanged.

In particular, transport for arbitrary supplied flags with successive dimensions one or two is polynomial in the bit length for each fixed tensor order, even with unbounded field size and arbitrarily many binary quotients. Take the flag-preserving algebra in adapted coordinates, with strictly triangular blocks as $J$ and the block diagonal algebra as $C_0$. This case requires no additional algebra decomposition data. It also includes comparisons between two flags of the same type by choosing adapted bases separately. No analogous conclusion for unrestricted ternary quotients or growing tensor order is asserted.

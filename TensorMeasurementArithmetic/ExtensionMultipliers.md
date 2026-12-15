# Realizing field extensions by tensor products at optimal dimension

Fix a field $K$. To observe a tensor $T$, multiply it mode by mode by a fixed nonzero tensor $M$ and return just the ordinary isomorphism class $[T\otimes M]_K$. Which multipliers simulate observing $T$ over one or more extension fields?

For **any finite list of finite separable extensions**, the sum of the degrees after removing redundant fields is the exact minimum in **each mode**, among all multipliers that simulate this list on all inputs. Equality in every mode determines the multiplier up to isomorphism. It is the multiplication tensor of the product of the remaining fields. Even when testing the lower bound, it suffices to use pairs of input tensors that become diagonal over a finite separable extension.

The same proof identifies exactly which extension observations suffice to predict the effect of any given multiplier. The invariant is the action of Galois on its direct summands after passing to a separable closure. It also yields a realization theorem for simultaneous adaptive observations indexed by subfields of an arbitrary finite Galois extension.

## 1. Statements

Fix an order $d\ge3$. Use finite-dimensional spaces and independent invertible changes in the $d$ modes. Input pairs have the same format, which may vary. We use the multilinear form convention, identifying output modes with dual spaces as needed. For a finite nonempty list $\mathcal E$ of finite separable fields over $K$ define

$$
\mathcal O_{\mathcal E}(T)=([T_E]_E)_{E\in\mathcal E},
\qquad
\mathcal O_M(T)=[T\otimes M]_K.
$$

An observation predicts another if equality of the first implies equality of the second for every input pair. This concerns information, with no efficiency requirement on decoding.

Discard duplicates up to $K$-isomorphism and every field into which some strictly smaller field on the list admits a $K$-embedding. Denote the resulting list by $\mathcal E_0$. Set

$$
D=\sum_{E\in\mathcal E_0}[E:K],\qquad
A=\prod_{E\in\mathcal E_0}E .
$$

For a finite étale algebra $B$ write

$$
\delta_B(b_1,\ldots,b_d)=\operatorname{Tr}_{B/K}(b_1\cdots b_d).
$$

Its trace pairing is perfect, as seen after splitting $B$. Thus for $d=3$ this is ordinary multiplication with the output identified with its dual. Over a splitting field it becomes a diagonal tensor, one summand per geometric point.

**Theorem 1.** The observations $\mathcal O_{\delta_A}$ and $\mathcal O_{\mathcal E}$ predict each other. For any nonzero multiplier $M$, even one outside this algebraic family, the following statements hold.

1. If the observations predict each other with $M$ in place of $\delta_A$, every mode of $M$ has dimension at least $D$.
2. Under the same hypothesis, if all dimensions equal $D$ then $M$ is isomorphic to $\delta_A$.
3. There is a canonical list of extension fields from $M$ whose observation predicts $\mathcal O_M$. Among all extension observations predicting $\mathcal O_M$, this list gives the least information.

In the first two assertions it suffices that the predictions hold on all input pairs of the form $\delta_B,\delta_{B'}$ of equal dimension.

For instance over $\mathbb F_q$ the degrees $6,10,12,30$ reduce to $6,10$, so the exact common side length is $16$. A single product with the resulting tensor over $\mathbb F_q$ implements the pair of observations at degrees $6$ and $10$.

## 2. Summands and cancellation

We include details of the center argument related to [Huang, Lu, Ye and Zhang, *Centers of Multilinear Forms and Applications*](https://arxiv.org/abs/2110.07915).

Quotient each mode of a multilinear form by the kernel of contraction in that mode. Call the resulting form concise. Original dimensions and the concise form determine the isomorphism class, by extending bases. These quotients commute with extension of the field. The concise part of a tensor product is the product of the concise parts, because the contraction maps in each mode are tensor products of linear maps. Direct sums also commute with this reduction.

For a concise nonzero form $T$, its center consists of tuples $(a_i)$ of endomorphisms, one per mode, such that inserting $a_i$ into its slot gives the same form for all $i$. Two such tuples $a,b$ commute componentwise. Indeed to exchange their order in a slot $i$, move the outer operator $a_i$ to a second slot, then $b_i$ to a third, then return $a$ followed by $b$ to slot $i$. Conciseness gives $a_ib_i=b_ia_i$. Moving both operators to another slot now proves closure under multiplication. Thus the center is a commutative unital finite-dimensional algebra. It commutes with field extension by its linear defining equations.

An idempotent splits each space into image and kernel, with all mixed terms zero by moving the idempotent between slots. Conversely a direct sum gives these projections. Splitting the identity into primitive orthogonal idempotents gives an intrinsic finest direct sum decomposition. Existence follows by repeated splitting in finite dimension, and uniqueness follows by multiplying two partitions of the identity to get a common refinement. Primitive summands are nonzero in every mode by conciseness. Isomorphisms preserve this unordered decomposition. For a direct sum the center is the product of the centers, since its elements commute with the summand projections and any tuple of block centers works.

It follows that concise tensor classes under direct sum form a free commutative monoid on indecomposable classes, including zero as the empty sum. In particular a common number of repeated copies cancels. We may take differences of classes and rational coefficients by working in the rational vector space on this basis.

Pass now to a separable closure of $K$. The primitive summands of a nonzero concise multiplier have projections already defined over some finite Galois extension $L/K$, since they use only finitely many coefficients. Write $G=\operatorname{Gal}(L/K)$ and $Z$ for the finite $G$-set of these summands. With nonconcise multipliers always take the concise part first. Enlarging $L$ just inflates this action.

## 3. Extension operators

Take $L$ large enough to contain the normal closures of all fields under discussion. For a finite $G$-set $X$ let $B_X$ be the algebra of equivariant functions $X\to L$, with coordinatewise operations. On an orbit $G/H$ evaluation at the initial coset gives $L^H$. Conversely the set $X$ associated with a list is the disjoint union of the sets of embeddings of its fields into $L$. On splitting, the coordinates of $B_X$ are indexed by $X$, with Galois permuting them. These descriptions follow from the distinct embeddings of each separable field and the resulting product decomposition over $L$.

Write $\delta_X=\delta_{B_X}$. Multiplication by $\delta_X$ gives a linear operator $F_X$ on the rational space of concise tensor classes over $K$. The relations

$$
F_{X\sqcup Y}=F_X+F_Y,\qquad F_{X\times Y}=F_X F_Y
$$

follow from direct sum and modewise product of the diagonal forms over $L$, with the indicated permutations of their coordinates. Equivariant identifications of these split spaces descend to $K$ because the linear maps in original $K$-bases have Galois-fixed entries.

**A single field.** For $X=G/H$ and $E=L^H$,

$$
F_X([T]-[U])=0\quad\Longleftrightarrow\quad T_E\simeq U_E .
$$

In the forward direction, first consider $E/K$ Galois. Over $E$, the multiplier splits as $[E:K]$ diagonal summands, so repeated-copy cancellation proves the claim. For general $E$, we will isolate a single copy over $E$ by the next calculation. In the reverse direction, an $E$-isomorphism identifies each pair of modes after extension to $E$. Regard the maps as $K$-linear and take the trace of the forms. This gives exactly an isomorphism after multiplication by $\delta_X$.

**A mark calculation.** For a subgroup $J\le G$ write $m_J(X)=|X^J|$. On formal rational combinations of finite $G$-sets, the map to these numbers, one for each conjugacy class of subgroups, is an isomorphism with a product of copies of $\mathbb Q$. It preserves sums and products by counting fixed points. In the transitive basis $G/H$, the matrix is triangular when ordered by subgroup size, since a nonzero entry requires $J$ conjugate into $H$. Its diagonal is $|N_G(H):H|>0$. This is the classical [Burnside mark homomorphism](https://www-users.cse.umn.edu/~webb/oldteaching/Year18-19/Math8246Notes.pdf).

Let $\mathcal S(X)=\{J\le G:m_J(X)>0\}$. If $\mathcal S(Y)\subseteq\mathcal S(X)$ then

$$
F_X v=0\quad\Longrightarrow\quad F_Y v=0 .
$$

Indeed $Y$ equals $X$ times a rational combination with coordinates $m_J(Y)/m_J(X)$ on the support of $X$ and zero elsewhere. Apply the operator identities. In particular, if $X$ has a fixed point then $F_X$ has zero kernel by taking $Y$ to be the one-point set.

Return to a general $E=L^H$. After base change to $E$, the splitting group is $H$ and the $H$-set $G/H$ has a fixed point. Apply the zero-kernel assertion over $E$ to the difference of the extended classes. This proves the missing direction for one field. Finally, each orbit of a disjoint union has support contained in that of the union. Thus vanishing for the union implies vanishing separately for each orbit, and the converse follows by addition. We have proved

$$
[T\otimes\delta_X]_K=[U\otimes\delta_X]_K
\quad\Longleftrightarrow\quad
[T_{L^H}]_{L^H}=[U_{L^H}]_{L^H}
\ \text{for each orbit }G/H\text{ of }X .
$$

The calculation uses rational combinations only as identities on a free vector space. Equality of two actual tensor classes there is isomorphism, in every characteristic. For arbitrary input tensors of the same format, equality after multiplication by a nonzero tensor forces equal original contraction ranks since each rank is multiplied by a fixed positive rank. Thus all the assertions extend from concise inputs.

## 4. Arbitrary multipliers and sharpness

Let $Z$ be the $G$-set of primitive summands of $M$ as in Section 2. The canonical list in Theorem 1 consists of one $L^H$ for each orbit $G/H$ in $Z$, with redundant fields removable.

**Prediction by the list.** Suppose $T$ and $U$ are isomorphic over each field on this list. Over $L$ the product with $M$ is the direct sum of the products with its primitive summands. On a representative summand with stabilizer $H$, tensor the given $L^H$-isomorphism with the identity of the summand. This map is $H$-equivariant under the semilinear action. Transport it by $G$ to all other summands in the orbit. Combining the maps gives a Galois-equivariant isomorphism, which descends. This argument takes place on the concise parts and the original dimensions restore the conclusion.

**Sharp tests.** For any finite $G$-sets $B,C$ of equal cardinality,

$$
\delta_B\otimes M\simeq\delta_C\otimes M
\quad\Longleftrightarrow\quad
m_J(B)=m_J(C)\quad\text{for every }J\in\mathcal S(Z).
$$

Necessity follows because the primitive summands after splitting are indexed by $B\times Z$ and $C\times Z$. A $K$-isomorphism identifies these $G$-sets, so their marks agree and we can cancel each nonzero mark of $Z$. For sufficiency take any stabilizer $H$ of a point in $Z$. Every subgroup of $H$ belongs to $\mathcal S(Z)$. The mark calculation for $H$ identifies $B$ and $C$ as $H$-sets, so their diagonal tensors are isomorphic over $L^H$. Use prediction by the list.

Each nontrivial subgroup conjugacy class can be tested in isolation. Take the rational combination of transitive sets with mark one on that class and zero elsewhere, clear denominators, and separate positive and negative terms as $B-C$. Since its mark at the trivial subgroup is zero, $B,C$ have equal cardinality. Thus, for the list associated to $X$,

$$
\mathcal O_{\mathcal E}\ \text{predicts }\mathcal O_M
\quad\Longleftrightarrow\quad \mathcal S(Z)\subseteq\mathcal S(X).
$$

For necessity use the isolated tests, noting that the trivial subgroup is in both supports. For sufficiency the calculation of Section 3 predicts the canonical list, which predicts the multiplier. This proves the least-information assertion, also for comparisons requiring a larger common Galois field.

**Minimum and uniqueness.** If the observations are equivalent even just on the diagonal tests, both supports coincide. The maximal subgroup classes in $\mathcal S(X)$ under inclusion up to conjugacy are exactly the stabilizers of the irredundant fields in $\mathcal E_0$, by Galois correspondence. Each such class must occur as a whole orbit in $Z$, since every point stabilizer belongs to the same support. Therefore

$$
\dim M_i\ \ge\ |Z|\ \ge\ \sum_{E\in\mathcal E_0}[E:K]=D
$$

in each mode $i$, since every summand uses at least one dimension per mode. The multiplier $\delta_A$ attains all bounds.

If all dimensions equal $D$, the multiplier is concise, these orbits exhaust $Z$, and every summand is one-dimensional in each mode. On an orbit representative the projections are defined over its stabilizer field. Choose bases of the projected lines there and rescale one so that the evaluated form is one. Transport the bases along the orbit. This identifies the split tensor equivariantly with the diagonal tensor for that orbit. Taking all orbits and descending gives $M\simeq\delta_A$, as asserted.

## 5. Consequences for observation systems

**Every finite Galois lattice.** Fix $L/K$ finite Galois with group $G$. Give each subgroup $H$ a partition $\pi_H$ of a finite nonempty set of worlds. We require all tensors to become isomorphic over $L$ and the isomorphism classes over $L^H$ to give exactly $\pi_H$. The following conditions are necessary and sufficient.

* The trivial subgroup gives a single cell.
* Conjugate subgroups have the same partition.
* If $J\le H$ then $\pi_H$ refines $\pi_J$.

Necessity follows by field extension and applying field automorphisms. For sufficiency, at each nontrivial subgroup class assign a distinct integer to each cell of its partition. For a world $x$ use these integers as marks of a formal rational $G$-set, with mark zero at the trivial subgroup. Clear denominators simultaneously and add a single common $G$-set large enough to remove all negative orbit coefficients. The resulting $B_x$ are actual $G$-sets of the same size. Their restrictions to $H$ are isomorphic exactly when the labels at all subgroups of $H$ agree, equivalently when the $\pi_H$ cells agree. The tensors $\delta_{B_x}$ give these partitions by the mark test, or by comparing their primitive summands over $L$. Thus the system is realized using only separably split diagonal tensors.

**Adaptive access.** Each subfield observation, or simultaneous list of them, can now be implemented by one multiplier over the base field. This implementation preserves the worst-case or expected price of any finite adaptive decision problem with given query prices and answer relation. On a finite family the replies determine each other, so one can translate at each node, retaining the same branch probabilities under randomization. This counts access alone. For lists the optimal universal dimension above can be smaller than the product of the individual degrees, and product of the individual multipliers has a different meaning.

**Finite fields.** A list of degrees predicts another exactly when each degree of the latter is divisible by some degree of the former. This follows by using a common cyclic splitting group and the support test. Consequently a simultaneous observation at several degrees is represented by the direct sum of their trace tensors, with redundant degrees removable. In contrast,

$$
\delta_{\mathbb F_{q^a}}\otimes\delta_{\mathbb F_{q^b}}
\simeq
\bigoplus_{j=1}^{\gcd(a,b)}\delta_{\mathbb F_{q^{\operatorname{lcm}(a,b)}}}
$$

over $\mathbb F_q$, since the product of cycles has these orbits. The product observation retains exactly the view at the least common multiple. In particular every positive tensor power of a single extension multiplier gives the same observation on all inputs.

Finally, over any field a multiplier $\delta_A$ cancels on all input pairs if and only if $A$ has a ground-field factor. This follows by taking the extension list for the identity observation to consist of $K$ alone. When there is no such factor, the isolated mark at the full splitting group gives an explicit pair of nonisomorphic inputs that become isomorphic after multiplication.

## 6. Tensor powers and a minimum family of test inputs

For a nonzero tensor $M$ denote its primitive summand set over the separable closure by $Z_M$. For arbitrary nonzero multipliers $M,N$ there are equivariant identifications

$$
Z_{M\oplus N}=Z_M\sqcup Z_N,\qquad
Z_{M\otimes N}=Z_M\times Z_N .
$$

The sum assertion follows from Section 2. To prove the product assertion, work over a separable closure on the concise parts. In the space of forms of the same format as $M$, let $U_i$ be the image of insertion of an arbitrary endomorphism into slot $i$ of $M$. Define $V_i$ for $N$ in the same way. The insertion maps are injective, so the center is identified with the intersection of these images. For the product the images are $U_i\otimes V_i$, since endomorphisms of a tensor product are spanned by products of endomorphisms. Their intersection equals $(\bigcap_i U_i)\otimes(\bigcap_i V_i)$, by first imposing the left and then the right subspace conditions using bases. Thus the natural homomorphism from the tensor product of the two centers to the center of the tensor product is an isomorphism.

Each pair of local factors of the two centers has local tensor product. Indeed each finite-dimensional commutative local algebra has nilpotent maximal ideal and residue field a finite purely inseparable extension of the separably closed base. After passing to an algebraic closure the residue algebra still has just one maximal ideal, because there is a unique embedding of the purely inseparable field. The nilpotent ideals do not affect maximal ideals. Over the algebraic closure the tensor product of the two local factors is local, since quotienting by the sum of the extended nilpotent ideals gives the ground field. Thus it could not have had a nontrivial idempotent before extension. This proves the product assertion, including in imperfect characteristic.

Consequently the supports of the primitive summand sets combine by union and intersection under direct sum and product, respectively. In particular the least extension information predicting the multiplier is unchanged under **all positive powers** of $M$. For split diagonal inputs the stronger statement holds that for every $a,b\ge1$,

$$
\delta_B^{\otimes a}\otimes M^{\otimes b}
\simeq\delta_C^{\otimes a}\otimes M^{\otimes b}
\quad\Longleftrightarrow\quad
\delta_B\otimes M\simeq\delta_C\otimes M .
$$

Here $B,C$ are $G$-sets and splitting is over $L$. By Section 4 the test compares $m_J(B)^a$ with $m_J(C)^a$ at exactly the same subgroups, and raising nonnegative integers to a positive power is injective. In particular the simultaneous systems constructed in Section 5 work unchanged for arbitrary positive powers of both inputs and multipliers. No power cancellation on arbitrary input tensors is needed.

**Minimum number of tests.** Fix $L/K$ as above and let $s$ be the number of conjugacy classes of subgroups of $G$, including the trivial subgroup. Restrict to multipliers whose primitive summands are defined over $L$. There is a common family of exactly $s$ equal-format inputs, each diagonal over $L$, such that the partition of this family by the returned isomorphism classes determines the least extension information for every such multiplier. No smaller family works, even if arbitrary tensor inputs are allowed. Only the equality partition of replies is used.

For sufficiency take one baseline $G$-set and one variant for each nontrivial subgroup class. The variant adds to the baseline the isolated integral mark difference of Section 4. Choose the baseline large enough in each orbit coefficient to keep every variant nonnegative and nonempty. All sizes agree. By the sharp tests a variant is separated from the baseline exactly when its subgroup lies in $\mathcal S(Z_M)$. This recovers the support and therefore the canonical observation up to mutual prediction. The same test family works at all positive powers.

For necessity order the subgroup classes by nondecreasing size. Each nonempty initial segment is the support of a $G$-set, for instance the disjoint union of its transitive orbits. The associated extension observations form a chain of $s$ strictly increasing information levels by the isolated tests. Any successful family must yield $s$ distinct nested partitions along this chain. Each strict refinement increases the number of cells, so at least $s$ inputs are necessary for a nonempty test family. We take test families to be nonempty, including for $L=K$.

## 7. How large must the diagonal tests be?

Now minimize the common side length of a family distinguishing all the supports in Section 6. Use diagonal forms $\delta_B$ for $G$-sets $B$. We allow the number of tests to vary.

**Cyclic case.** If $G$ is cyclic of order $n>1$ with $k$ distinct prime factors, the exact minimum is

$$
2^{k-1}n .
$$

For squarefree $n$ the same family attains both this minimum and the minimum number of tests. For instance over a finite field with splitting degree six this gives four tensors of format $12\times12\times12$.

Identify the subgroup of order $h$ with $h\mid n$. A generator acts on each test by a permutation with cycle lengths dividing $n$. The mark at $h$ counts letters fixed by the $(n/h)$-th power. Put $P=\prod_{p\mid n}p$. To distinguish the supports consisting of the divisors of $P$ and of its proper divisors, some pair of tests must have equal marks at every proper divisor and unequal marks at $P$.

After taking the $(n/P)$-th power, let $a_T$ be the difference in **letters** on cycles of length $\prod_{p\in T}p$, for subsets of the prime divisors. Let $R_h$ be the set of primes dividing $h$. The fixed counts for powers indexed by $h\mid P$ now differ by

$$
\sum_{T\cap R_h=\varnothing} a_T .
$$

Here the power of the new permutation is $P/h$. Thus every nonempty subset of primes has vanishing sum over its subsets, while $a_\varnothing\ne0$. Subset inversion gives $a_T=(-1)^{|T|}a_\varnothing$. The value on the full set is divisible by $n$, since only original cycles of length $n$ can retain all prime divisors after the powering. Summing the positive differences gives the lower bound.

For the upper bound let $C_j$ be one $j$-cycle. For each divisor $h>1$ form the signed permutation set

$$
D_h=\prod_{p\mid h}\big(pC_{p^{e_p-1}}-C_{p^{e_p}}\big),
\qquad e_p=v_p(n)-v_p(h)+1 ,
$$

using disjoint union for addition and Cartesian product with diagonal action for multiplication. Each factor has equal-sized terms. Its mark difference at $j\mid n$ is $p^{e_p}$ exactly when $v_p(n/j)=e_p-1$ and is zero otherwise. Hence the two parts of $D_h$ differ at $h$, and only at subgroups whose orders are multiples of $h$. Together they detect precisely whether a downward-closed support contains $h$. Each part has $2^{\omega(h)-1}\prod_{p\mid h}p^{e_p}$ letters, where $\omega(h)$ counts distinct prime divisors. Pad both with equal numbers of fixed letters to reach $2^{k-1}n$ and use all pairs.

When $n$ is squarefree, take a single baseline with $n$ letters on cycles of length $\prod_{p\in T}p$ for each odd-sized subset $T$ of its prime divisors. Add the signed difference $(n/h)D_h$ separately to this baseline for each $h>1$. Its negative terms consume exactly the available $n$ letters at each odd subset of the primes dividing $h$, since cycles of coprime lengths multiply to a single cycle of the product length. These are legal variants at the same size. Comparing each with the baseline detects membership of $h$, giving precisely one test per subgroup including the baseline.

**A noncyclic case.** For $G=S_3$ the two minima are attained together by four tests with eight letters. In increasing order of subgroup sizes $1,2,3,6$, the mark matrix has rows indexed by subgroups up to conjugacy and columns by transitive sets. Counting fixed cosets gives

$$
\begin{pmatrix}
6&3&2&1\\
0&1&0&1\\
0&0&2&1\\
0&0&0&1
\end{pmatrix}.
$$

Take orbit multiplicity vectors $(0,2,1,0)$, $(1,0,0,2)$, $(1,0,1,0)$ and $(0,0,3,2)$. The nontrivial marks of the four tests are

$$
(2,2,0),\quad(2,2,2),\quad(0,2,0),\quad(2,8,2).
$$

Comparing the first two detects the full group. The first and third detect order two, and the second and fourth detect order three. Conversely, distinguishing the support of every proper subgroup from the full support requires a nonzero difference vector in the kernel of the first three rows. Such integral vectors are multiples of $(1,-2,-1,2)$, whose positive and negative parts each contain eight letters. This proves optimality.

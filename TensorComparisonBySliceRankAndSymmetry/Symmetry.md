# Noncentral diagonal stabilizers and exact tensor comparison

## 1. Results

Consider dense finite-field tensors on a fixed number of named spaces, with ordered slots, repetitions and duals allowed. The number of tensors and their valencies may grow. Use either of the two line settings of [Nonabelian socles, Section 1](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). In particular a single three-tensor is allowed. In the geometric setting use the corrected Frobenius of [Compression, Sections 1–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). In the intrinsic setting require lines recovered with a unique polynomial-time transcript and preserved by every ordinary comparison. Use ordinary Frobenius there. All groups in the hypotheses refer to the ordinary comparison problem, before imposing any determinant equations.

Let $N$ denote input size, with the field explicitly presented. Let $\Omega_i$ be the line sets and $G$ the unknown full permutation group of one input, consisting of all permutations admitting ordinary scalar lifts. Let $G_i$ be its projection onto $\Omega_i$. Use the following local promise from [Nonabelian socles](../DeterminantsAndCountsForTensorIsomorphism/Socles.md).

* Each nonsingleton projection has a transitive normal subgroup $S_i=T_i^{r_i}$ for a nonabelian simple $T_i$, of polynomially bounded order prescribed by the format, with $C_{G_i}(S_i)=1$. Examples of prescribed orders are $|\Omega_i|$ and $|\Omega_i|^2$.
* Alternatively, on any sets specified by the format, $G_i=S_i$ is a regular direct product of nonabelian simple groups, even of different types. For singletons take $S_i=1$.

No permutation generators, simple types, factor numbers or coordinates are given. There is no bound on orbit sizes for the actions on the factors. Define
$$
              U=G\cap\prod_i S_i .
$$
The group $U$ has polynomial order. Let $K$ be the entire abelian scalar kernel at the identity permutation, including the Frobenius equations. This is a finite group with $U$ acting by permuting coordinates. We write $H^j$ for ordinary group cohomology.

**Theorem 1.** Suppose that $U$ has boundedly many orbits on the lines, and
$$
                 |H^1(U,K)|,\quad |H^2(U,K)|\le N^c                    \tag{1}
$$
for a fixed $c$. On these promises on both inputs the full ordinary permutation group and the exact rational comparison count, including zero and allowing simultaneous determinant prescriptions with signed binary exponents, belong to promise $\mathsf{FUP}$. In particular both ordinary and special-linear isomorphism belong to promise $\mathsf{UP}\cap\mathsf{coUP}$.

Section 2 gives weaker numerical tests that suffice in place of (1), using only integer matrices. Section 8 further allows unboundedly many line orbits. Section 9 gives a separate total result for tensor systems with arbitrary weights on multiplication tables. The bounded orbit hypothesis applies to $U$, not to the action of $G$ on rows of tensor data. Surjectivity of $U\to S_i$ is unnecessary. There is no splitting assumption on the monomial extension, and **the scalar kernel need not act by common scalars**. The theorem also allows every Frobenius cycle length and multiplicity.

Here are useful sufficient cases, proved in Section 7.

1. The order of $K$ is coprime to $|U|$. There is no bound on the size, rank or orbit structure of $K$ in this case.
2. The module $K$ is a product of modules of the form $\operatorname{Map}(U,D)$ with $U$ acting by translations and $D$ any finite abelian group. The primes may overlap arbitrarily.
3. More generally $K$ admits a filtration by invariant subgroups with these kinds of factors and a bounded number of additional factors induced from arbitrary modules of bounded abelian rank on subgroups that are direct products of nonabelian simple groups. The number of the first two kinds of factors is unrestricted. In particular this includes the original common-scalar case when $U$ projects onto the $S_i$.

The cases refer to the module structure alone. The filtration need not be supplied or discovered. We also give examples with a kernel of exponential order sharing primes with $U$.

## 2. Two finite groups control the ambiguity

Write $k=\mathbb F_q$, $p=\operatorname{char} k$ and $D=\bar k^\times$. Let $\Omega=\coprod_i\Omega_i$. The rows $\mathcal R$ are all nonzero ordered coefficients and all directed Frobenius arrows. Let $x\in R=D^{\mathcal R}$ be their labels. The monomial map
$$
                     A:V=D^\Omega\longrightarrow R
$$
has exponents $+1,-1$ on primal and dual occurrences respectively, and $-q,1$ on tail and head of arrows. Exponents add on repeated occurrences. This is the scalar equation of [Compression, Section 2](../TensorComparisonBeyondBoundedIncidence/Compression.md). Write $J=A(V)$, so $K=\ker A$. The arrow block has full column rank, giving finiteness of $K$. All groups here are groups of geometric points.

Use the left convention $(g x)_a=x_{g^{-1}a}$ for permuting rows. Given a match of the unweighted data (including names, slot positions and arrows), pull the target to the source. The remaining test for a support permutation $g$ is
$$
                       (g x)/y\in J ,                               \tag{2}
$$
where $y$ is the pulled-back target. The classes of both $x$ and $y$ in $R/J$ are fixed by $U$ when the initial match transports the two groups $U$.

Put $C=R^U$, the labels constant on each $U$-orbit of rows. For each row $a$ let its signature be the vector of sums of its exponents on the separate $U$-orbits in $\Omega$. Let $C_0$ consist of all labels constant on each signature class. Then
$$
                       A(V^U)\subseteq C_0\subseteq C .
$$
Define $\partial u$ by the entries $u_a/u_b$ for **all ordered pairs of rows of equal signature**. Thus $\ker\partial=C_0$ on $C$. The two groups used by the algorithm are
$$
    Q=(R/J)^U\big/\operatorname{im}(C\to R/J),
              \qquad F=\partial(C\cap J).                            \tag{3}
$$
The claim in Theorem 1 holds with (1) replaced by the two tests $|Q|,|F|\le N^{c'}$ for a fixed $c'$. We never enumerate a possibly large group $K$.

To see the bounds, the fixed-point and cohomology sequences of $1\to K\to V\to J\to1$ and $1\to J\to R\to R/J\to1$ give
$$
     |F|\le |J^U/A(V^U)|\le |H^1(U,K)|,\qquad
     |Q|\le |H^1(U,J)|\le |H^1(U,V)|\, |H^2(U,K)|.
$$
For instance the map out of $(R/J)^U$ takes a representative $v$ to the cocycle $u\mapsto (u v)/v$ in $J$. Its class is trivial exactly when the representative can be changed by a member of $J$ to a fixed vector. By Shapiro's lemma $H^1(U,V)$ is a product over line orbits of $\operatorname{Hom}(U_z,D)$ for their point stabilizers $U_z$. Each factor has order at most $|U_z|$ by cyclic decomposition of the abelianization. Thus it has polynomial order under the orbit bound. The same argument proves finiteness of both groups in (3) without (1), since cochains with values in $K$ are finite.

For these cohomology facts see [Milne, Class Field Theory, Chapter II, especially Proposition 1.11](https://www.jmilne.org/math/CourseNotes/CFT.pdf). No computation of a cohomology operation is required.

### Direct numerical tests

Images, kernels, intersections and inverse images of the groups in (3) can be handled by integer Smith operations. Here are details to make the tests explicit. A solution set of homogeneous monomial equations, after a unimodular change of variables, is a product of free copies of $D$ and groups $\mu_b$ of $b$th roots of unity. Replace $b$ by its prime-to-$p$ part. To describe an image under any monomial map, compute the lattice of target exponents trivial on that image. Their pullbacks must vanish on free coordinates and be divisible by the respective orders on the finite ones. The equations of this lattice describe exactly the image. Indeed the evaluation at any point satisfying them gives a character of the subgroup of the source character group generated by the target exponents, and extends to the entire character group by divisibility of $D$ (or by Smith reduction). Such a character is evaluation at a source point by the displayed product description. Intersections just concatenate equations.

In particular compute $J$, and impose $(u v)/v\in J$ on $v\in R$ for all $u\in U$ to obtain the preimage $P$ of $(R/J)^U$. Then $Q=P/(JC)$. The index of $JC$ in $P$ is the index of the annihilator of $P$ in the annihilator of $JC$, by the same character description. The order of $F$ follows by applying the image calculation to $\partial$. There are a constant number of stages with polynomially many rows, columns and bits, using [Kannan and Bachem](https://doi.org/10.1137/0208040). These tests do not need equations for the individual labels.


## 3. A transporter under permutations of logarithmically many positions

For the moment assume all unweighted constraints have been matched, with target pulled back to the source. Let $P_0$ be a group of remaining choices, **given faithfully** on $h=O(\log N)$ positions. It also acts on the lines and hence on the rows. Assume it normalizes $U$, fixes each individual $U$-orbit of lines setwise, and preserves the support and arrows. Thus it preserves $A$, normalizes $J,C$, and fixes every member of $C_0$ pointwise. In particular it acts on $Q$ and $F$.

We will use tables indexed by ordered pairs of rows of equal signature. Require an equivariant presentation of these indices as a union of images of invariant subsets of power sets on $O(\log N)$ positions, with positions permuted by $P_0$. In detail, each table has its own set of positions with a specified $P_0$-action. Some subsets are active. Each active subset is assigned a row pair, the assignment is equivariant, every required pair occurs, and repetition is allowed. The tables including all subsets are given explicitly, of polynomial total size. Section 6 constructs them from the local promises.

**Lemma 2.** Under these hypotheses and the bounds on (3), the full coset of choices satisfying (2) is computable in polynomial time with complete finite-field polynomial factorization.

First transport the class of $x$ to that of $y$ in $Q$. A group orbit search suffices since $|Q|$ is polynomial. A node is represented by the actual permuted vector and equality is checked modulo $JC$ by Section 2. Retain one matching element and its source stabilizer by the transversal construction. If there is none, stop with the empty answer. Pull back $y$ again and denote the new group by $P_1$. Thus
$$
                       y/x\in JC,\qquad (g x)/x\in JC
                                       \quad(g\in P_1).
$$

### A finite extension acting on pairs

Let $I$ be the set of required row pairs. Form the group
$$
    E=\{(g,\partial u):g\in P_1,\ u\in C,\ (g x)/x\in uJ\}.
$$
The multiplication is
$$
                     (g,d)(g',d')=(gg', d\cdot g d').
$$
Indeed $(gg'x)/x=((g x)/x)\cdot g((g'x)/x)$, and $\partial$ commutes with the action. Thus $E$ surjects onto $P_1$ and the kernel is exactly $F$. Choose $v\in C$ with $y/x\in vJ$ and put $d_*=\partial v$. No full choice of $u$ or $v$ will be necessary.

An element $(g,d)$ acts by
$$
                     (i,t)\longmapsto(gi,d_{gi}t)
                           \qquad (i\in I,\ t\in D).
$$
We seek those elements with $d=d_*$, by transporting color $1$ at every pair to the assigned color $(d_*)_i$. Their projection consists **exactly** of the $g$ with $(g x)/y\in C_0J$. In one direction divide the two witnessing vectors $u,v$. In the other direction, if $(g x)/y\in wJ$ with $w\in C_0$, use $u=wv$.

### Computing the shifts

For a specified $g$ over which $E$ is nonempty, the defining equations for $u$ and for an auxiliary element of $V$ realizing membership in $uJ$ are monomial equations, and $\partial u$ is a list of monomials in the unknowns. The same holds for $d_*$. All possible output lists form one coset of $F$. We explain how to obtain a representative and generators for this coset even when a solution to the full equations would demand extracting roots of very large degree.

Apply Smith form to the equations over $D$. Check zero rows for consistency. Free variables have zero exponents in the output since the output set is finite. For a transformed variable $z$ with $z^{p^a b}=w$, $p\nmid b$, let $c_1,\ldots,c_s$ be its exponents in the output. Put
$$
                 l=\gcd(b,c_1,\ldots,c_s),\qquad M=b/l .
$$
Varying this variable alone gives a subgroup of output changes of order exactly $M$. Hence $M\le |F|$. It suffices to take an $M$th root of $w^{p^{-a}}$ for $z^l$ and to use exponents $c_j/l$ on this root. Every such root is attainable. The other choices are generated by multiplying by the $M$th roots of unity.

Each $w$ is a product of powers of field elements of individual polynomial degree. Take the inverse Frobenius power on each factor and extract the indicated small-degree root of each factor separately. Each root occurs in an extension of relative degree at most $M$ by its minimal polynomial. Their product is a valid root. Obtain all the needed roots of unity by the same bounded-degree procedure on $X^M-1$. Use the compatible degree models of [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md), with fixed choices among sorted factors and roots. Product equalities, multiplication and inversion use the coprime parts of the least common multiple of the participating unit orders, each part assigned to a field that contains it, as in [Nonabelian socles, Section 4](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). This represents every product by a comparable tuple of field units with polynomial bit size. One can use a common polynomial upper bound on all individual degrees and include all degrees up to that bound. There are no successive large extensions in this step.

Applying this to generators of $P_1$ and the identity gives generators of $E$. The full kernel is included. Also compute $d_*$ this way.

### A polynomial permutation representation

Use the given faithful positions for $P_1$ along with the union of the orbits of $(i,1)$, $i\in I$, under these generators. This is a faithful representation of $E$, as any nonidentity shift moves some $(i,1)$. It has polynomial degree. In fact in the stabilizer of an index $i$ the multiplier at $i$ is an ordinary homomorphism to $D$, so its finite image is cyclic. Its order is at most $|F|2^h$. A preimage of a generator projects to a permutation of order at most $2^h$ (bound by the product of cycle lengths), and raising to that order lands in $F$. A given starting pair has at most $|I|$ possible index images, with at most $|F|2^h$ multipliers over any one image. Orbit traversal is therefore polynomial. If some target color is absent from the constructed fibers, the comparison fails.

## 4. Intersections and subset transport in the extension

We give details because general permutation coset intersection on the new polynomial-size action could cost too much. Use [Babai's coset intersection bound](https://arxiv.org/abs/1512.03547) on the **$h$ positions only**. It costs at most $2^{O(h)}$. Use ordinary polynomial [permutation group operations](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) on the full representation for membership, orbits, stabilizers, lifts and generator reduction. For lifting words from a projected group one may retain transversal words as straight-line programs during stabilizer-chain construction.

**Lemma 3.** Cosets of subgroups of $E$ can be intersected in polynomial time.

**Proof.** Write $\rho:E\to P_1$ for projection. For cosets $aA,bB$ intersect their projections, obtaining emptiness or $\alpha W$. A decision version of projected intersection suffices by repeatedly prescribing point images to recover one representative, then recovering transversal elements on a stabilizer chain for the intersection subgroup. Lift $\alpha$ to $a'\in aA,b'\in bB$. For $W\le\rho(A)\cap\rho(B)$ form the subgroup
$$
           Z=\{(s,t)\in A\times B\mid \rho(s)=\rho(t)\in W\}.
$$
Take paired lifts of the generators of $W$ and the two separate kernels. The kernels can even be listed by membership in the explicit small $F$. These generate $Z$ by projection. It acts on $F$ on the right by $z\mapsto s^{-1}zt$. Move $(a')^{-1}b'$ to the identity by orbit search. This is possible exactly when $a's=b't$ for a paired lift, giving a common member. The stabilizer of the identity consists of the pairs $(s,s)$ with $s\in A\cap B$ since $W=\rho(A)\cap\rho(B)$. Projection to the first factor gives generators for the required subgroup. $\square$

We can now impose the table colors in Section 3 on one table at a time. Pull the color fibers back to active subsets by their assignment to row pairs, and give every inactive subset a singleton fiber and the trivial color. On each table the group acts on positions through $\rho$, and there is a compatible permutation of these fibers, since the indexing map is equivariant. Repeated occurrences of a pair use the same action.

For completeness, let $j=O(\log N)$ be the number of positions in this table. For disjoint sets $A,R$ of positions and disjoint $B,T$ of positions record the elements $g$ in the current coset sending $A$ onto $B$, $R$ onto $T$, and carrying each prescribed source color over $A\cup D'$ to its target color over $B\cup gD'$ for every $D'\subseteq R$. Every nonempty state is a coset. Indeed after one match the remaining choices are stabilizers of the source sets and their assigned colored points, intersected with the current source subgroup.

Reject unequal respective sizes. At $R=\varnothing$ use set transport on $A$ and one color transport. A set or a single position can be transported in the full group by orbit search on at most $2^j$ images, then intersection by Lemma 3. For nonempty $R$ fix $r\in R$. For each $t\in T$ intersect the constraint $g r=t$ with the states
$$
  (A,R-\{r\};B,T-\{t\}),\qquad
  (A\cup\{r\},R-\{r\};B\cup\{t\},T-\{t\}).
$$
The two states test the subsets omitting and containing $r$. The union over $t$ is the desired state. Since it is a coset, keep one representative and generate its source subgroup by the successful source subgroups and the relative representatives. There are at most $9^j$ states. The state starting with empty $A,B$ and full $R,T$ imposes this entire table. This proves the asserted transport calculation even with the extra shifts.


## 5. Removing the constant shifts

Project the surviving coset to $P_1$ and pull the target back by a representative. Denote the new group by $P_2$ and the new target again by $y$. We have
$$
                    y/x\in C_0J,\qquad (g x)/x\in C_0J
                                     \quad(g\in P_2).
$$
For the second inclusion, divide the comparisons for two representatives and use invariance of $J$ and $C_0$. On $P_2$ the map
$$
                       g\longmapsto [(g x)/x]\in R/J
$$
is an ordinary homomorphism. Indeed its values are represented by members of $C_0$, which the entire group fixes pointwise. The residual test (2) is equality to $[y/x]$.

This homomorphism can be solved exactly in polynomial time. We include details for the potentially large field orders. Choose a basis of the integer annihilator of $J$ by Smith form, equivalently the integral left kernel of the exponent matrix of $A$. Evaluation of those monomials embeds $R/J$ in a product of copies of $D$, by Section 2. Thus on generators and on the target we have explicit tuples of power products. Every prime dividing the image order is at most $h$ because $P_2\le\operatorname{Sym}(h)$. Reject a target with nontrivial part away from those primes by powering off the small parts of the least common multiple of the field unit orders. This only uses division by primes up to $h$.

For each remaining prime $\ell$ put the full $\ell$-power in a field attaining it. If this order is $\ell^e$, obtain a primitive $\ell$th root by factoring its cyclotomic polynomial and successively take $\ell$th roots in that field until order $\ell^e$ is reached. Every step has degree at most $h$. Extract exponents on this part by canceling known lower digits and comparing successive powers in the group of order $\ell$ with its $\ell$ possible values. Thus for the homomorphism test we have a matrix in explicit cyclic groups. Solve the resulting linear congruences and compute the relation lattice for the generator images. A particular solution gives a word by taking the indicated powers in a fixed order. The kernel is generated normally by commutators of the generators and words from a lattice basis of the homogeneous relations, by abelianizing the free group on the generators. Close under conjugation by generators and their inverses using membership tests. Every strict enlargement at least doubles the order. These operations use polynomial time even for binary exponents. This is the same group calculation used for determinants in [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md).

The resulting coset, with all changes of representative restored, is exactly the one in Lemma 2. This proves the lemma. $\square$

## 6. Recovering the groups and comparison counts

### When the local subgroups are known

With the $S_i$ known, compute the **exact** group $U$ by enumerating $\prod_i S_i$ and testing ordinary feasibility (2) for a single permutation at a time. For each permutation compare support and arrows and apply Smith form, whose consistency tests only use equality of products. The enumeration is polynomial because the number of named spaces is fixed and their individual orders are polynomial. In particular we never replace $U$ by the intersection of a guessed proper subgroup with $\prod_i S_i$.

Require the input group tests and numerical tests of Section 2. Every comparison conjugates the full groups, hence transports the local socles and the two groups $U$. We describe the unweighted trials to which Lemma 2 applies. Use the method of [Nonabelian socles, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). The following details specify the additional constraints.

* Choose one origin on each source set. Try every image of these origins. A pointed map conjugating $S_i$ to $S_i'$ corresponds to a group isomorphism $\alpha_i$ identifying their point stabilizers, by $g o_i\mapsto \alpha_i(g)o_i'$. The condition on stabilizers is equality of two-color tables on group words.
* Identify isomorphic simple factors with common models from their explicit tables. By [Guralnick and Kantor](https://pages.uoregon.edu/kantor/PAPERS/gkfinal.pdf) a nonabelian finite simple group has a generating pair. Trying all images of one pair lists its isomorphisms to a given copy, at most the square of its order. Factor isomorphisms consist of internal maps and permutations of equal-type factors, since the simple factors are exactly the minimal normal subgroups of the products. Enumerate the internal choices, at most $\prod_i|S_i|^2$ trials. After relabeling the source by the internal choices, the remaining permutations simply shuffle equal-type coordinates. Their faithful action is on the factor positions, of total number $h\le\sum_i\log_2 |S_i|=O(\log N)$.
* Transport the membership table for $U$ in the product group, and try all assignments between the boundedly many $U$-orbits on the lines. Impose these orbit names, the point stabilizer tables, the unweighted support and arrow conditions. For points use all representatives $g o_i$. All genuine matches survive some trial. The actions on the named spaces induced by relative shuffles are group actions by the pointed-map formula.

For the table implementation encode elements of each simple factor $T$ in blocks of $\lceil\log_2|T|\rceil$ bits. A group word on $S_i$ uses at most $2\log_2|S_i|$ bits. A tuple of words is the subset of bit positions where its concatenation has ones. Permutations of like coordinates permute whole blocks in every occurrence. Unused encodings are inactive. The product membership table has $O(\log N)$ bit positions. The same bound holds for a table with one word per occurrence in any one tensor, since
$$
                 \sum_j\log_2 |S_{i(j)}|
                         \le c_1\sum_j\log_2 |\Omega_{i(j)}|
                         \le c_1\log_2 N
$$
for a fixed $c_1$ by density, with no cost for singleton occurrences. Arrows have two positions for line occurrences. Thus ordinary unweighted tests are polynomial by the subset recursion of Section 4 with trivial kernel and color action. Keep the faithful permutation coset on the factor positions between tables, changing the bit positions as needed.

After a successful unweighted match the residual group satisfies the hypotheses on $P_0$ in Section 3. For the pair tables there take every ordered pair of row types (tensor or arrow names). Concatenate the words for the two rows. Declare the subset active if it encodes a valid pair in $I$, namely that the rows are present and have the same signature. This at most doubles the bit bound and uses polynomially many tables. Every pair occurs and the assignment is equivariant, including when an index has many representatives. Lemma 2 now gives all ordinary feasible permutations in the trial. Project from the factor shuffles to line permutations by the pointed-map formula. Over all trials the union is the full ordinary comparison coset because all genuine comparisons transport the specified groups. Merge by source generators and relative representatives. Only the projected permutation coset is used for counting.

### Unambiguous recovery

To obtain the local subgroups use [Nonabelian socles, Lemma 3 and Section 7](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). We specify why that proof applies with the new scalar test. Guess a candidate $H\le G$ and its proposed local subgroups $A_i\le H_i$, using their unique ordered stabilizer-chain encodings. For each successive prefix stabilizer this encoding lists the least permutation attaining each image of the next point, or absence. The entries generate the group and the encoding is checked by recomputation using permutation group algorithms. Check every generator of $H$ directly as an ordinary automorphism, and require the same specified local group tests on $H_i,A_i$ as on $G_i,S_i$. These tests are polynomial by the explicit tables of $A_i$. For example their minimal normal subgroups are the minimal nontrivial normal closures of individual elements. The centralizer of a transitive group can be listed by trying every image of one point and propagating equivariantly.

Here we strengthen that lemma to remove its orbit-size restriction. On the promise $A_i=S_i$ by the following argument using only the local groups. Indeed, for $A=V_0^s$ of the same order as $S=T^r$, the kernel on $A$ of the action on the factors of $S$ lies inside $S$ by perfectness, the centralizer condition and solvability of the simple outer automorphism group. Its complementary product of factors acts faithfully on the $r$ positions. If this action has $o$ orbits, the kernel is determined by one coordinate per orbit since the complementary product centralizes it. Thus the complementary product has order at least $|T|^{r-o}$, and being a power of $|V_0|$ with $|V_0|^s=|T|^r$, its valuation at an odd prime dividing $|T|$ is at least $r-o$. The factorial valuation on the separate orbits is at most $(r-o)/2$, forcing $r=o$. The regular alternative follows already by transitivity and order.

Consequently the enumeration of $U$ and the entire self-comparison above use the true local subgroups, even if $H$ was too small. Require the full answer of that self-comparison to lie in $H$ by generator tests. This forces $H=G$. The genuine data always pass. Recover on both sides, then use the comparison procedure above. All polynomial enumerations have fixed orders. Complete monic irreducible factorizations with multiplicities are sorted and checked by irreducibility and product, giving one successful transcript per call. Thus the computation is unambiguous even for an empty comparison coset.

To impose determinant equations start with this ordinary permutation coset and apply [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md), which handles the frame determinants and signs by a homomorphism on the residual group. Each successful permutation contributes the product of the prime-to-$p$ parts of the Smith entries of the full **unsaturated** matrix with arrows and requested determinant rows. The arrow block guarantees full column rank. For intrinsic lines this is the rational scalar count. For corrected Frobenius use also the connected-group conversion of that section. Emptiness at either stage returns zero. This proves the count and both decision statements of Theorem 1. $\square$


## 7. Large modules passing the bounds

Cohomology in positive degrees of a finite group is annihilated by its order by restriction and corestriction through the trivial subgroup. Thus the coprime case of Theorem 1 has zero cohomology in the relevant degrees. The modules of functions on $U$ with translation action likewise have zero cohomology there by Shapiro's lemma from the trivial subgroup. Long exact sequences give the product of the order bounds of successive factors as an upper bound in each degree. This allows arbitrarily many factors of either kind. We prove the remaining assertion for arbitrary actions on the bounded-rank inducing modules.

**Lemma 4.** Let $S$ be a finite direct product of nonabelian simple groups and let $M$ be a finite abelian $S$-module generated by at most $d$ elements as an abelian group. Then for $i=1,2$,
$$
                            |H^i(S,M)|\le |S|^{b(d)}
$$
for a function of $d$ alone. The exponent of $M$ is unrestricted.

**Proof.** We use [Guralnick, Kantor, Kassabov and Lubotzky, Theorem A](https://arxiv.org/abs/0711.2817). Each nonabelian finite simple group has a profinite presentation with two generators and at most eighteen relators. We recall the rank consequence for finite coefficients. If a finite group $A$ has such a presentation with $g$ generators and $t$ relators, $H^1(A,M)$ is a quotient of a subgroup of $M^g$, by specifying the values of cocycles on generators. Likewise $H^2(A,M)$ is a quotient of a subgroup of $M^t$.

For the latter assertion realize a class by an extension with the specified action, and choose lifts of the $g$ generators. The values of all $t$ relators form a vector in $M^t$. Evaluation of profinite words is legitimate in these finite extensions. A zero vector gives a homomorphic section by the defining property of the presentation. Under addition of extension classes the vectors add for the induced choices of lifts. Indeed take the fiber product over $A$ and push its kernel $M\times M$ out by addition. Negating the identification of the kernel gives the negative class and negative vector. Consequently the possible records form a subgroup and a record determines its class, since subtracting two realizations with the same record gives a split extension. Every class occurs. This proves the rank consequence, using the standard description of $H^2$ by extensions.

It suffices to treat the $\ell$-primary component $M_\ell$ for each prime $\ell$. Separate the factors of $S$ into those acting nontrivially on $M_\ell$ and those acting trivially. Write their products as $A$ and $B$. A nontrivial simple action remains nontrivial on $M_\ell/\ell M_\ell$. Indeed the kernel on this quotient in the automorphism group is an $\ell$-group, since its elements have the form $1+f$ with $f(M_\ell)\subseteq\ell M_\ell$ and these endomorphisms form a nilpotent ring whose additive group is an $\ell$-group. In particular every $1+f$ is invertible by a finite geometric series and the count is an $\ell$-power.

There are at most $d^2$ factors in $A$. In the endomorphism algebra of the quotient, centralizing each successive factor strictly lowers the dimension of the common centralizer. Its nonabelian image commutes with all previous images but does not centralize itself. For $a\le d^2$ such factors, use the separate profinite presentations together with the four pairwise generator commutations for each pair of factors. This presents the direct product with $2a$ generators and at most $18a+4\binom a2$ relations. The rank consequence and annihilation by group order give
$$
          |H^i(A,M_\ell)|\le
             \ell^{d(2a+18a+4\binom a2)v_\ell(|A|)} .
$$

On $B$ the action is trivial and $H^1(B,M_\ell)=0$ by perfectness. Restriction of a central extension class to the separate simple factors is injective as a tuple. If every restriction splits, the chosen sections commute because their cross commutators are central and define homomorphisms in each argument, hence vanish. Their product gives a section. Thus
$$
                 |H^2(B,M_\ell)|\le \ell^{18d\,v_\ell(|B|)}
$$
by the simple-factor presentations applied separately.

Finally restriction to $A$ and $B$ together is injective also on $H^2(S,M_\ell)$. If both restrictions split, the section on $B$ is unique because $B$ acts trivially and $H^1(B,M_\ell)=0$. Any lift of an element of $A$ conjugates this section to another section, hence centralizes its image. The two sections combine. On $H^1$ the injectivity follows by restriction to $A$ and vanishing of every cocycle on $B$. Multiplying the bounds over primes proves the lemma. $\square$

If a filtration factor is induced from such an $S\le U$ and such a bounded-rank $M$, Shapiro's lemma gives the two required polynomial bounds because $|S|\le |U|$. The number of these factors can be any fixed constant. This proves the stated sufficient cases of Theorem 1. In the original common-scalar case, $K$ embeds in a fixed number of copies of $D$, hence has bounded rank. If $U$ projects onto the $S_i$ then it is itself a direct product of nonabelian simple groups by [Nonabelian socles, Section 3](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). Apply the lemma with $S=U$.

### Examples with large noncentral kernels

Take a nonabelian finite simple group $T$, put $L=T^a$ with arbitrary $a\ge1$, and use one space of dimension $n=|L|$ in a hidden basis indexed by $L$. Use two tensors, both endomorphisms written with dual slots.

* On the tensor square take the diagonal projector retaining the pairs of equal basis indices.
* On the fourth tensor power take the diagonal projector retaining $(x,y,w,z)$ exactly when $z=xy^{-1}w$.

The image $W$ of the first projector makes the line set intrinsic. The algebra of $A$ with $(A\otimes I)W\subseteq W$ is exactly the diagonal algebra, by applying the condition to each equal pair. Linear equations and successive eigenspace refinements with sorted factorizations recover the lines in arbitrary bases. All permutations preserving the displayed relation work, and every such permutation admits **every** rational diagonal scaling because both projectors are diagonal.

The permutation group is generated by left translations and automorphisms of $L$. Indeed translations preserve the relation and fixing the identity reduces it to the multiplication table by setting $y=1$. The product of left and right translations $S=L\times L$ is normal of order $n^2$, with trivial centralizer since the two regular groups centralize each other and $L$ is centerless. Here $U=S$ acts transitively, with point stabilizer a diagonal copy of $L$. The kernel
$$
                      K=(k^\times)^L
$$
is induced from the trivial module $k^\times$ on that stabilizer. Thus Lemma 4 and Theorem 1 apply. Over $\mathbb F_3$ with $T=A_5$ this kernel has order $2^n$ and shares a prime with $U$. Its elements need not be constant on any two specified distinct lines. For every $q>2$ the kernel has order $(q-1)^n$ and the inducing rank is still one.

The new tests concern the unknown permutation symmetries and the scalar comparison problem on recovered lines. They do not give those lines for an arbitrary tensor or remove the local group promises.


## 8. A stronger criterion using the actual permutation actions

There are three further relaxations. The group $U$ can have an unrestricted number of line orbits. Neither of the finite groups in (3) has to have polynomial order. In this version it is certain **actions** that must be small. In particular a large abelian group of shifts poses no size problem when the remaining permutations act trivially on it.

Define $\Gamma$ to be the unweighted support and arrow automorphism group normalizing the $S_i$ individually and normalizing $U$. All subsequent subgroups in the following display are defined on a single input.
$$
\begin{aligned}
     \Gamma_1&=\{g\in\Gamma:(g x)/x\in CJ\},\\
     \Gamma_2&=\{g\in\Gamma_1:(g x)/x\in C_0J\},\\
     T_0&=C_0J/J .
\end{aligned}
$$
These are groups, since every element of $\Gamma$ permutes the line orbits of $U$, hence sends equal signatures to equal signatures. It may permute the signatures themselves. On $F$ put $F_0=F$ and $F_{j+1}=[F_j,\Gamma_1]$, generated by $(g d)/d$ for $g\in\Gamma_1,d\in F_j$. Write $F_\infty$ for the stable term. All these definitions are invariant under comparison.

**Theorem 5.** Keep the line and local group hypotheses of Theorem 1. Replace the bounded line orbit hypothesis and (1) by the following polynomial bounds on both inputs, with fixed exponents.

1. The orbit of $[x]\in Q$ under $\Gamma$ has polynomial size.
2. The image of $\Gamma_1$ in $\operatorname{Aut}(F_\infty)$ has polynomial order.
3. The image of $\Gamma_2$ acting on $T_0$ has polynomial order.

Then the conclusions of Theorem 1 hold. In condition 2 it also suffices that $F_\infty$ itself have polynomial order.

**Proof.** Use the same trials for the known local groups and omit the guess of a matching of line orbits. Keep the entire membership table for $U$ and all the other unweighted data. After a successful initial match, the resulting $P_0$ is a subgroup of $\Gamma$. The active pairs for the subset tables are still preserved, because the signature equality relation is invariant. The first orbit search in Section 3 only visits the orbit of $[x]$ under $P_0$. This uses condition 1, and leaves $P_1\le\Gamma_1$.

If needed for defining the series one can compute $\Gamma_1$ itself by running just these unweighted and first-orbit steps on the self-comparison. Merge the answers from all trials by relative representatives. This computation is independent of any later steps. Every actual comparison transports $U$, and every member of $\Gamma_1$ is included by these self-trials.

### The exponent bound and the permutation representation

In all cases
$$
                           \exp F\mid |U|
$$
by the map into $H^1(U,K)$ in Section 2 followed by a quotient. Thus each $M$ in the calculation of the shifts in Section 3 is at most $|U|$, since varying a single transformed variable gives a **cyclic** subgroup of $F$. That calculation already gives generators, without listing $F$. The orbit bound on scalar fibers is now $|U|2^h$ because every element of $F$ has order dividing $|U|$. The same polynomial permutation representation therefore works. In particular, even when computing $\Gamma_1$-actions on the kernel, elements of $F$ can be compared and multiplied as explicit shift vectors. One can find $F_{j+1}$ by the differences for generators of both groups and closure under the group action. Indeed modulo this closure all generators act trivially on all of $F_j$. Use membership in the permutation representation. Strict decreases of the $F_j$ and strict increases during each closure take at most $\log_2 |F|$ steps, polynomial since $|F|\le |U|^{|I|}$.

Under condition 2 split $P_1$ into cosets of its kernel acting on $F_\infty$. Enumerate the action image by comparing the images of the generators of $F_\infty$. In each trial pull back the target by a representative as usual. If instead $F_\infty$ itself is small, skip this splitting. Build the extension $E$ of Section 3 for the remaining group.

### Intersections with a large kernel

We prove the required replacement for Lemma 3. In its notation the kernels needed to generate $Z$ are pointwise stabilizers of the $h$ faithful quotient positions, so no enumeration is required. The task is to find the transporter from $z_0=(a')^{-1}b'$ to $1$ in $F$ for the right action $z\mapsto s^{-1}zt$ of $Z$.

Pass successively modulo $F_j$. Initially all choices agree modulo $F_0$. At a later step keep one successful choice and the stabilizer of $1$ modulo $F_j$, writing $z\in F_j$ for the current image of $z_0$. For a pair in that stabilizer its action on $F_j$ is
$$
                         v\longmapsto (s^{-1}vs)(s^{-1}t).
$$
On $F_j/F_{j+1}$ the first factor is just $v$ modulo $F_{j+1}$. Thus the second factor modulo $F_{j+1}$ gives a homomorphism on the current stabilizer. Solve for the value $z^{-1}$ there and retain its kernel as the next stabilizer, or declare failure if the value is absent.

Here is an implementation entirely in permutation groups. For the current stabilizer with generators $(s_i,t_i)$, form the subgroup of its product with $F$ generated by
$$
                   ((s_i,t_i),s_i^{-1}t_i)
              \quad\text{and}\quad ((1,1),d)\quad(d\text{ generating }F_{j+1}).
$$
Its second-coordinate fibers are precisely the cosets prescribed by the homomorphism. Membership of $z^{-1}$ in the second projection and lifting give a solution. The pointwise stabilizer of the whole second permutation domain projects onto the required kernel in the first coordinate. This avoids an explicit permutation representation of a large quotient.

At $F_\infty$ either the remaining group centralizes it, so the same translation calculation with final subgroup $1$ applies, or it has polynomial size and the last step is plain orbit search. This computes both the representative and the stabilizer required for the intersection. The table procedure now proceeds without changes.

### The last action

After the tables the projected residual subgroup $P_2$ is contained in $\Gamma_2$. The action on $T_0$ may still be nontrivial. To compare two such actions it suffices to compare their values modulo $J$ on a generic member of $C_0$. Give each signature class one independent multiplicative indeterminate. Apply the two permutations and evaluate all annihilator rows of $J$. The resulting Laurent monomials agree identically exactly when their exponent vectors agree. The test uses integer arithmetic only.

By condition 3 enumerate the image of $P_2$ on $T_0$ by this equality test and split into cosets of its kernel. Pull back the target for each representative. The discrepancy remains in $T_0$, on which the kernel acts trivially. Thus Section 5 is applicable, even though the kernel might permute signatures. Merging these trials and using the fullness argument of Section 6 proves Theorem 5. $\square$

A simple sufficient bound for condition 3 is $\dim T_0=O(\sqrt{\log N})$. Indeed $T_0$ is an image of a torus, and hence a torus, say of dimension $r$. Its algebraic automorphisms as a group act faithfully on its integer character lattice. Any finite subgroup of $\mathrm{GL}_r(\mathbb Z)$ injects under reduction modulo three. For if the congruence kernel contained a nonidentity element of finite order, it would contain one of prime order $l$ of the form $I+3^a B$ with $a\ge1$ and some entry of $B$ prime to three. In the binomial expansion of its $l$th power the first nonconstant term has strictly smaller three-adic valuation than all subsequent terms, both for $l=3$ and for $l\ne3$, a contradiction. The image order is therefore at most $3^{r^2}$. This argument concerns the residual group of signature constants, whose dimension can be much smaller than the number of admissible line scalars.


## 9. A total result for arbitrary weights on multiplication tables

There is a different way to use the permutations of simple factors that requires **no promise about the actual automorphism group**. We give an explicit test domain for tensor systems. The input weights and the additional tensors below are arbitrary. In particular they need not respect translations, even up to rescaling.

Take three named spaces over $k$, each with a distinguished endomorphism of its tensor square, viewed as a tensor with dual slots. In some basis of the corresponding space over $k$ require this endomorphism to be the diagonal projector keeping precisely the equal pairs. A further distinguished tensor is covariant of order three with one occurrence of each space. In the three line bases require its nonzero support to be a multiplication table of a direct product of nonabelian simple groups, allowing independent bijections of the three index sets. No group description is included. Allow any additional dense tensors on the three spaces, including dual slots.

**Theorem 6.** With zero on failed tests, the exact comparison count for this domain belongs to total $\mathsf{FUP}$, with arbitrary simultaneous determinant prescriptions of signed binary powers. At polynomially bounded characteristic the procedure is deterministic polynomial time. The three projectors are one sufficient source of the lines. The same proof works on any domain with intrinsically recovered rational lines and the stated support, with the complexity of the recovery step added.

**Proof.** Test and recover the three sets of lines by the algebra of the image of each projector as in Section 7. Explicitly require simultaneous eigenlines over $k$ spanning the space, obtained by successive refinements by the eigenspaces of a basis of the algebra, with all final spaces one-dimensional. Check the specified projector in these bases. This is necessary in the model and sufficient by inspection. Order and normalize recovered lines by fixed rules. Every comparison is monomial.

Test that the support is a Latin square, writing $f(a,b)$ for its uniquely determined third index. Fix any two origins $a_0,b_0$, put $1=f(a_0,b_0)$ and identify the first and second sets with the third by
$$
                 a\mapsto f(a,b_0),\qquad b\mapsto f(a_0,b).
$$
In these coordinates $f$ gives a binary law with identity $1$. Test the group law and the simple product condition by the table procedures of Section 6. This test is exact. Indeed if in some coordinates the table was multiplication in a group, the new law on its third set is $x\star y=x(a_0 b_0)^{-1}y$, isomorphic to the old law by translation. The converse follows from the displayed identifications. Fix the source origins and try every pair of target origins. For a map taking the first two origins to the specified target origins, the three permutations in these identifications are a single group isomorphism by the table equation. Enumerate internal identifications of the factors as in Section 6 and keep the permutations of equal factors as shuffles.

Write $x(g,h)$ for the nonzero entry of the distinguished tensor at $(g,h,gh)$. Use the target values $y$ pulled back along a proposed group isomorphism. Necessary equations for the three scale functions $a,b,c$ are
$$
                   \frac{y(g,h)}{x(g,h)}=a(g)b(h)c(gh).
$$
In each input separately form
$$
               f_x(g,h)=\frac{x(g,h)x(1,1)}{x(g,1)x(1,h)} .
$$
Then $f_y/f_x$ must be the function $d(gh)/(d(g)d(h))$, where $d(g)=c(g)/c(1)$. For each pair $g,h$ define
$$
 P_x(g,h)=\frac{f_x(g,h) f_x(gh,g^{-1}) f_x(ghg^{-1},h^{-1})}
                 {f_x(g,g^{-1}) f_x(h,h^{-1})}.
$$
Direct cancellation shows that
$$
                     P_y(g,h)/P_x(g,h)=d([g,h]).
$$
The weights themselves need not satisfy a cocycle equation. Every group element $z$ is $[g,h]$ for some pair, by [Liebeck, O'Brien, Shalev and Tiep](https://ems.press/journals/jems/articles/3979) applied coordinatewise. For each pair giving $z$ define three labels
$$
   p_{x,3}(g,h)=P_x(g,h),\quad
   p_{x,1}(g,h)=\frac{x(z,1)}{x(1,1)P_x(g,h)},\quad
   p_{x,2}(g,h)=\frac{x(1,z)}{x(1,1)P_x(g,h)}.
$$
Thus the target-to-source ratios of the labels are precisely the required $a(z)/a(1),b(z)/b(1),c(z)/c(1)$ in the three spaces. This follows for the first two by dividing the distinguished entries at $(z,1)$ and $(1,z)$ by the entry at $(1,1)$.

For clarity we give the full verification of these necessary labels. Match colors on quadruples of group elements, recording the ratio of two labels in the same space for pairs having the same commutator, and a separate symbol for unequal commutators. This makes the target-to-source ratios functions $d_i(z)$ of the endpoint alone. Each equals one at the identity by the pair $(1,1)$. Check support for every tensor. Decorate every occurrence in each active row by **any** commutator pair reaching its point and use all such decorations as a table. For label $x_R$ in the original row use the normalized value
$$
                x_R\prod_{j\text{ in }R} p_{x,i(j)}(g_j,h_j)^{-e_j},
$$
where $e_j$ is the primal or dual exponent. Include also the rational arrow rows with exponents $-q,1$ at each point, label one. For each tensor or arrow type the normalized target-to-source ratio must be a constant $D_t$ of the form
$$
                   D_t=\prod_{i=1}^3\lambda_i^{w_{ti}},
              \qquad w_{ti}=\sum_{j\colon i(j)=i}e_j .
$$
Indeed the three unknown origin scales are $\lambda_i$. Conversely equality of these tables with such constants implies the original equations, by using scales $\lambda_i d_i(z)$. The arrows ensure rationality.

There are polynomially many trials for the entire vector of constants even with unboundedly many auxiliary tensors. Use [Nonabelian socles, Corollary 4](../DeterminantsAndCountsForTensorIsomorphism/Socles.md). In detail each list comes from dividing target entries by one fixed active source value of the type. Empty types must agree. Select at most three independent coefficient weight rows forming a rational basis, and enumerate their list choices. With $m$ the absolute value of a nonzero maximal-rank minor on those basis rows, or one in rank zero, the lattice of all coefficient rows lies between the basis lattice and its $1/m$ dilation by Cramer's rule. For fixed basis values there are at most $m^3$ feasible value vectors on any prefix containing the basis, since ratios define characters on the quotient lattice. Extend by the remaining lists one at a time and discard duplicates and infeasible choices immediately by Smith form over the closure. Here $m$ is polynomial because the coefficient exponents arise from explicit slots. Try the three arrow lists last.

All tables use a bounded number of group words per occurrence and thus $O(\log N)$ positions per table. The unshifted subset comparison in Section 4 gives all feasible permutations. Merge trials by projection to the three actual permutations and the coset rule. Restore determinant conditions and count by Section 6 for intrinsic lines. All tests are exact even on inputs outside the specified class, by returning zero on failure as stated. $\square$

Theorem 6 allows arbitrary extra tensors to destroy every nonidentity permutation symmetry. The restriction lies in the distinguished tensors themselves. This total statement concerns simultaneous comparison and does not assert a reduction from an arbitrary single three-tensor.


# Permuting arbitrarily many adjoint factors by looking at the common relations

## 1. Main result

Use a concise dense bilinear tensor $T:X\times Y\to Z$ over an explicitly given finite field $k=\mathbb F_q$. Dualize slots as necessary, inverting their determinant characters. Use the adjoint algebra $A$, radical $J$ and matrix units of [Matrix factors, Sections 1–3](../UnambiguousTensorComparisonBySliceAlgebras/Matrix.md). Keep **only the first multiplicity test** there. In the radical grades of each of the two inputs, every simple module occurs at most once. The field degrees, matrix sizes and radical lengths can all grow.

After aligning matrix units, there is one input pair $X_i,Y_i$ per factor, with restricted bilinear map $T_i$. Write $Z_i$ for the span of its values inside $Z$. Form the space of relations

$$
        R=\ker\left(\bigoplus_i Z_i\longrightarrow Z,\quad
                                 (z_i)\longmapsto\sum_i z_i\right),
                     \qquad \pi_i:R\longrightarrow Z_i .
$$

A factor comparison has to respect the radical flags on $X_i,Y_i$, with a field multiplier and a Frobenius twist on each nonzero grade as in Matrix factors. Use the full group of such maps at each factor, with independent grade parameters. Match only factors of equal profile, comprising the matrix size, field degree and both graded dimension lists. Include any additional comparison-invariant colors if desired.

Here is a test that puts **no bound on the number of permutations of the factors**, even those inside a single color. A complete flag on $R$ means any chain with all jumps one. When applying the test, choose such a flag by a fixed polynomial-time rule on the source. The choice affects applicability but cannot discard comparisons on success. One can try a polynomial list of flags.

Choose an ordered list $I$ of distinct factors, possibly empty. Its possible image lists preserving colors must be polynomially many, say at most $(2+N)^a$ for fixed $a$ and input length $N$. This is a bound on the images of the **selected list only**. Define $H_I\le\mathrm{GL}(R)$ by requiring for each $i\in I$ a local self-comparison with output $c_i$ such that
$$
                            c_i\pi_i=\pi_i h .
$$
Here $h\in H_I$ and the choices of local comparisons can be independent. Let $B$ be the triangular group preserving the chosen complete flag on $R$. Require
$$
                       [H_I:H_I\cap B]\le (2+N)^a .                \tag{1}
$$

**Theorem 1.** The tests and the exact GL and SL comparison counts including zero on the tested domain belong to total $\mathsf{FUP}$. Any simultaneous equations on products of the three determinants with signed binary exponents are allowed. The two comparison languages belong to $\mathsf{UP}\cap\mathsf{coUP}$. Use zero on test failure. One can use any fixed polynomial-time list of choices of $I$ and flags, accepting on success of any choice, and test both inputs for a two-sided domain. One passing input suffices for a true count against any target by using it as source, reversing prescribed values on swapping the inputs. No GI oracle is used.

In particular the entire condition beyond multiplicity is automatic when $R$ has dimension at most one, or when $q^{(\dim R)^2}$ is polynomially bounded. More generally it suffices that a short list of factors, or an arbitrarily long list of uniquely colored factors, force a complete flag on the relation space. The induced group need not have polynomial order, or even polynomial order modulo scalars. Section 7 gives geometrically indecomposable examples. Section 8 gives a second version on the span of the shared output subspaces, which can have dimension one even when the dimension of $R$ grows.

Our arithmetic is polynomial in the explicit bit length, including $\log q$. Even with a small characteristic, the method below uses unambiguous guesses of canonical subgroups. We make no deterministic polynomial-time claim for the general test. The key point is to represent a coset of triangular matrices by a unique description even when finding one of its matrices by extracting roots would be inconvenient.

## 2. The linear calculations used below

We recall and specify the extension of [Two filtrations, Sections 1–4](../UnambiguousTensorComparisonBySliceAlgebras/Weights.md) needed in this proof. It is an algorithm for counting maps on **ordered** data. There can be several simultaneous conditions on subspaces, and no permutations of the named spaces at this step.

Take a direct sum of field grades. The diagonal parameters multiply by elements of finite fields, with arbitrary monomial equations on those parameters. Independent Frobenius twists are allowed on the original input grades. An additional triangular matrix variable on a space with a complete flag has grades $k$, with no twists. Use direct sums, copies and pair tensor products, and let the same matrix act on repeated occurrences. A restricted triangular variable may have the form
$$
              v_t\, K_t\, d\, v_s^{-1},
             \qquad d\in D,\qquad dK_sd^{-1}=K_t\quad(d\in D),    \tag{2}
$$
where $v_s,v_t$ are fixed unitriangular matrices, $K_s,K_t$ are given unitriangular subgroups and $D$ is a nonempty monomial coset in the diagonal group. We also allow a joint group of this form on several matrix variables together. The diagonal parameters of the restricted variables can be tied together by monomial equations, independent of the input twists. We count parameter choices faithfully on the original variables, even when their induced action has a kernel.

The allowed tests carry specified subspaces to specified subspaces. In particular equality of two maps $g,h$ on the same based space is the requirement that $(g,h)$ preserve the graph of the identity. A known matrix $C$ can be tested as an intertwiner by its graph as well. Separate tests may be placed in disjoint copies of the underlying representations and summed. Since the group preserves each copy, the one direct sum subspace test is equivalent to all the tests. The cost is polynomial in the written degrees and number of copies.

For precision, here are the modifications to the argument of Two filtrations.

* Absorb $v_s,v_t$ in the two data sets. The remaining unipotent kernel is given separately at the two ends. The matching diagonals conjugate the source kernel to the target kernel by (2). The other input kernels are independent full triangular kernels within their named summands. All have explicit generators. The diagonal action on each graded layer of the representations is multiplication in a product of fields. The local subspace test by its multiplier algebra and the chosen complementary spaces therefore gives monomial equations at fixed twists. For an ordered sum of grades, present the remaining subspace by the strictly lower triangular graph of a map from the sum of its leading pieces into their complements.
* In increasing graph diagonals, and then in field coordinates within one block, the action on the next value is affine with scalar linear part. The preceding stabilizers in the two unitriangular groups act by translations with images $W_s,W_t$ over the prime field. After the previous prefix has been aligned by pure diagonal choices, every surviving diagonal with scalar $\lambda$ here gives $\lambda W_s=W_t$. For $x\in W_s$ require $y\in W_t$ and move both to zero. Otherwise require $y\notin W_t$ and solve $zW_s\subseteq W_t$, $zx-y\in W_t$ by prime-field linear equations. Two distinct solutions would have a difference carrying $W_s$ onto $W_t$ and $x$ into $W_t$, impossible. Impose $\lambda=z$ and correct the target by a translation. Retain the two translation kernels. These steps use conjugacy of the kernels under surviving diagonals, never equality of the two given kernels. Arbitrary dependencies among their actions on the copies cause no difficulty. The final number is the surviving monomial count times the source kernel order.
* For varying twists the restricted variables in (2) are on fixed untwisted spaces. After absorbing the end changes, a twist does not act on these variables. In the homogeneous version their diagonal subgroup is $D^{-1}D$ and normalizes the corresponding kernel. The proof of Two filtrations, Section 4, now applies directly. A graded test involves at most two original twist coordinates, and a graph block at most four. In each temporary branch fixing those twists, a scalar on a homogeneous lift is a character on the lifts. Its possible values at a specified twist are computed by the preceding monomial test. The small-primary image calculation and the two cases for the action on the next scalar modulo translations use exactly these properties. No bound on the order of the combined twist group is required.

This proves the stated counting procedure. We use [integer normal forms](https://doi.org/10.1137/0208040) and the finite-field and prime-field subgroup procedures explained in the cited proof. In particular working with a matrix coset in (2) never requires choosing a diagonal satisfying the system.

## 3. Unique descriptions and tests of triangular cosets

Write $U$ for the lower unitriangular group of $R$ in adapted coordinates and $T_0$ for the diagonal group. Thus $B=U\rtimes T_0$. A coset between based spaces is identified with a subset of $B$ by the chosen bases.

**Lemma 2.** Every nonempty coset $C$ of a subgroup of $B$ has a unique polynomial-size description of form (2) with the canonical conventions below. Suppose one can count $C$ and, for any proposed valid description $C'$, count $C\cap C'$ in total $\mathsf{FUP}$. Then one can recover the description, or report emptiness, in total $\mathsf{FUP}$. This also holds if $C$ is given as a disjoint union of polynomially many such pieces known to form a coset together.

**Proof.** Let $H_s=C^{-1}C$, $H_t=CC^{-1}$ and $P_s=H_s\cap U$, $P_t=H_t\cap U$. The diagonal projection of $C$ is a coset $D$ of a subgroup $D_0$ of $T_0$. The group $H_s$ has a complement to $P_s$ by [Schur–Zassenhaus](https://web.mat.bham.ac.uk/D.A.Craven/docs/lectures/finitegroups2012.pdf#page=25) and all these complements are conjugate by $P_s$. In $U\rtimes D_0$ the same theorem shows that the complement has the form $v_sD_0v_s^{-1}$ with $v_s\in U$. For any $g\in C$ with diagonal $d$, take $v_t=g v_s d^{-1}\in U$. Then with $K_i=v_i^{-1}P_i v_i$ for $i=s,t$, formula (2) describes $C$ and the displayed conjugacy holds. These arguments also cover the trivial groups.

Encode $D$ by the Hermite basis of its full lattice of constant monomials and their values. The lattice contains $(q-1)\mathbb Z^{\dim R}$. Conversely for any proposed basis check this inclusion, Hermite form and consistency of the value equations including the field orders. The lattice is then exactly the constant lattice, since characters into $k^\times$ separate the quotient of exponent dividing $q-1$. The index of the lattice is $|D|$. All entries have polynomial bit length.

Encode $P_s,P_t$ by canonical unitriangular generators. In increasing distance from the diagonal and then in fixed prime-field coordinates use the filtration by vanishing earlier coordinates. At each nonzero image record the lexicographically first member of the current subgroup with that coordinate one, using residues $0,\ldots,p-1$. These generate by stripping successive positions. They can be recomputed from generators by the unitriangular sifting and additive-kernel procedure of Two filtrations, Section 3. For a specified coordinate first take any lift and then minimize successively by the remaining tail. At a later coordinate the remaining changes form the zero group or the full prime field, so no enumeration up to $p$ is necessary.

All valid choices for $v_s$ form the double coset
$$
                           P_s v_s C_U(D_0).
$$
Indeed the complements are conjugate by $P_s$ and the normalizer in $U$ of $D_0$ centralizes it, by diagonal projection. The centralizer permits precisely the entries between equal diagonal characters, tested by the exponent lattice. Take the lexicographically first member of this double coset. It can be computed from any proposed $v_s$ by letting $P_s\times C_U(D_0)$ act on it by left and inverse right multiplication. With earlier entries fixed, each next entry changes by a translation, by triangular multiplication. Use the same additive-kernel calculation successively. With $v_s$ fixed, $v_t$ ranges over precisely $P_t v_t$, since $g v_s d^{-1}$ ranges over this set. Again minimize. Recompute these conventions to check a proposed description.

We explain why verification against $C$ need never assume that a guessed kernel is normalized by a guessed diagonal group. After counting $C$, stop on zero. Guess the canonical data above, checking the matrix formats, unitriangular entries and diagonal lattice as specified. Require
$$
                     |P_s||D|=|P_t||D|=|C|.
$$
Test that $C$ contains the pure set $C_* = v_t D v_s^{-1}$ and every $aC_*$ and $C_*b$ for the recorded generators $a$ of $P_t$, $b$ of $P_s$. For each test require intersection size $|D|$. These are valid descriptions with **trivial** unitriangular kernels, independently of the guess. Since $C$ is a coset the tests imply $P_t C_*\subseteq C$ and $C_* P_s\subseteq C$. The orders give equality in both cases, using the different diagonals to separate the fibers. This proves all the claimed kernel and conjugacy properties. Now the canonical checks give uniqueness. For a disjoint union add the counts of intersections. This proves Lemma 2. $\square$

In particular for two or more already certified descriptions we can compute their intersection and its description. On independent copies impose equality by identity graphs in Section 2. There is one tuple per common element. This also computes intersections against each pure test in the proof. For later use, the source and target groups of a certified coset have descriptions using $v_s$ or $v_t$ at both ends and the homogeneous diagonal group. They need not be canonical when serving just as input to Section 2.

## 4. Transporting finite multisets in very large triangular orbits

**Lemma 3.** Suppose $B$ acts on a set, only a finite list of whose points is given. Suppose for each pair of listed points we have the coset in $B$ taking one to the other, or know it is empty, in the representation of Lemma 2. For a given coset $C\subseteq B$ we can compute the subcoset carrying one listed multiset to another unambiguously in polynomial time, including emptiness. Here the input transporters are assumed to describe a genuine action. In Theorem 1 they are constructed from the data, so there is no such promise on tensor inputs. The time is polynomial in the descriptions, the list lengths and the bit sizes of the matrices. The full orbits need not be small. Multisets are given explicitly, including the occurrences contributing to their multiplicities.

For comparison, [Luks on solvable matrix groups](https://ix.cs.uoregon.edu/~luks/solmatgrp.pdf) gives group operations with a dependence on prime divisors away from the field characteristic. Here the matrix subgroups are triangular, the point actions can be implicit, and the algorithm need not output matrix generators. We prove the lemma by division into blocks, with a counting step that lets us work without a matrix representative of a nonempty coset. Equality of points is tested by membership of the identity in their transporter. Retain distinct points with positive multiplicities. Empty lists are immediate.

### Comparing blocks

Let $H_s,H_t$ be the source and target groups of $C$. Let $U_j$ denote any of the groups in the ordinary normal series of $B$ inside $U$, starting with $U$ and successively setting the entries to zero by increasing distance from the diagonal, one **whole field entry** at a time in fixed order. The last group is trivial. Every term is normal in $B$, since conjugation by unitriangular matrices affects only greater distances when the earlier ones vanish, and a diagonal scales individual entries. Put $N_s=H_s\cap U_j$, $N_t=H_t\cap U_j$. These are accessible by additive kernels inside $P_s,P_t$ of Lemma 2. Every member of $C$ transports the two subgroups by conjugation.

For a list of pairs $x_i,y_i$ of source and target points we need all $g\in C$ such that
$$
                              g x_i\in N_t y_i
                              \quad\text{for all }i.                 \tag{3}
$$
These constraints give a subcoset because they prescribe the images of specified $N_s$-orbits under the coset action. Write $C_i$ for the original point transporter from $x_i$ to $y_i$. Count
$$
                   g\in C,\qquad n_i\in N_t,\qquad n_i g\in C_i .
$$
To see this is an instance of Section 2, use the tuple of matrices $(g,(n_i g)_i)$. Its joint end changes are repeated copies of $v_s,v_t$ for $C$, and its diagonal is the repeated $d$. In target coordinates its unipotent group is generated by the diagonal copy of $K_t$ and independent copies of $v_t^{-1}N_t v_t$ in the extra positions. This is the desired group because $N_t$ is normal in $H_t$. Its source version uses $K_s$ and $v_s^{-1}N_s v_s$. Every allowed diagonal conjugates them by the preceding normality and the identity $gN_sg^{-1}=N_t$. Impose the $C_i$ tests by equating the extra matrices with independent members of their respective certified cosets. If desired also equate $g$ with an independent member of another coset, to give the intersection counts in Lemma 2. There is no unknown matrix product left in a test.

For each successful $g$ the multiplicity is
$$
                    \prod_i |N_t\cap\operatorname{Stab}_B(y_i)|.
$$
These orders are intersection counts of the same elementary kind. Divide by this number and apply Lemma 2. This computes (3), including emptiness. In particular all orbit partitions of the **listed** points used below can be obtained by intersecting point transporters with the appropriate subgroups.

### Dividing the lists

Partition by $H_s$-orbits and $H_t$-orbits. The pairing of the full orbits is forced because $C$ is a coset. A nonempty intersection of a point transporter with $C$ tests this pairing. If a represented orbit lacks a counterpart or their total multiplicities differ, reject. If several are represented, solve their problems sequentially with the full surviving coset, which may further split the remaining parts. An action on a singleton list needs only one transporter intersection.

Suppose therefore that all listed points on each side are in a single corresponding orbit. Begin with the partitions by $P_s=H_s\cap U$ and $P_t=H_t\cap U$. The induced source action on these blocks is transitive abelian, hence regular after taking its faithful image. Thus fixing one block image determines all block images. If the occupied blocks on each side consist of a single one, restrict $C$ by (3) to map the first block to the second and continue down the series. This restriction retains $P_s$ on the source and $P_t$ on the target. If the numbers of occupied blocks disagree, reject.

At any subsequent step suppose the occupied points lie in a single matched pair of blocks for the previous term. Use $M_s,M_t$ for the intersections with this term and $N_s,N_t$ for the next one. Restrict to the setwise match of the previous blocks, retaining $M_s,M_t$ as subgroups. On the $N_s$-blocks of the matched source block the image of $M_s$ is transitive abelian, hence regular. It is a quotient of $M_s/N_s$, an additive subgroup of $k$ from the next matrix entry. The stabilizer of one child acts on this regular group by conjugation through multiplication by field scalars. Indeed $H_s$ acts on the entry by a ratio of diagonal entries, and the kernel of the regular action is invariant because the action on the parent block is preserved.

In this affine action the image of a map is determined by the images of any two distinct children. To check this, any scalar $\lambda\ne1$ that acts preserves the additive subgroup and its invariant kernel. Multiplication by $\lambda-1$ is injective on each and hence surjective by finiteness. It induces an invertible map on their quotient. Thus a linear part fixing a nonzero difference acts trivially, proving the two-point claim. At the first, abelian step one point already suffices. Continue through single occupied children by (3) without branching. Earlier restrictions do not remove members of the subgroup of the last retained term because it preserves its own blocks. There are at most quadratically many levels in the triangular degree. With at least two distinct listed points, a split eventually occurs.

At a split into $b\ge 2$ occupied children on each side, list all possible bijections on the occupied children preserving their total multiplicities. More precisely, try the at most $b^2$ assignments of the indicated one or two children and use (3) to test each. All other images are forced, and can be recovered by testing one additional image at a time, from the occupied target children. Reject missing images. Each successful assignment yields a coset imposing the whole child bijection. The union of these disjoint cosets is again a coset, for it imposes transport of the weighted set of children. Obtain its description by Lemma 2.

If the induced permutations on the occupied children are intransitive on the source, group the children by their source orbits, matched by any successful bijection. Process these smaller lists sequentially with the union coset just obtained. Otherwise all children on one side have equal mass by transitivity. For each of the at most $b^2$ child bijections process its $b$ matched pairs sequentially, and take the disjoint union over the successful bijections. Again this is a coset because it gives exactly transport of the original multisets. All orbit calculations on the occupied children use only the list of induced bijections and their relative permutations.

For total mass $l$, the branching case has at most $b^3$ recursive calls of mass $l/b$. In the other splitting cases the positive masses sum to $l$ and each is smaller. Thus the sum of fourth powers at the next recursive level is at most $l^4$, and the depth is at most $l$, apart from polynomial work within a node. Matrix and coset descriptions are recompressed by Lemma 2 after every operation. The checks there use the immediate descriptions only, never a recursive reevaluation of a prior computation. This proves the polynomial bound and Lemma 3. $\square$

## 5. Recovering the factor permutations

By [Matrix factors, Sections 2–4](../UnambiguousTensorComparisonBySliceAlgebras/Matrix.md), any comparison induces a factor bijection. Composition with an automorphism from the target adjoint units can be used to align all the matrix units, without changing that bijection or the output map. In the resulting coordinates one has separate comparisons of the reduced inputs of each factor and one common output map. Conversely such maps lift by repetition. The output of each restricted map spans $Z_i$ by definition, so its induced map $c_i$ is forced. For a proposed bijection $\sigma$ the common output map exists precisely when the direct sum of the $c_i$, with the indicated permutation of summands, sends the relation space $R$ to $R'$. Indeed the full outputs identify with the quotients by these kernels. Equivalently there is an isomorphism $\theta:R\to R'$ with
$$
                  c_i\pi_i=\pi'_{\sigma i}\theta
                           \qquad\text{for every } i.               \tag{4}
$$
We handle determinants only **after** recovering the coset of all such bijections.

### The counting tests for selected pairs

For any specified list of pairs $(i,j)$ with independent local maps, first count the possible $\theta$ before putting restrictions on it. Allow repetitions of indices by taking separate copies whenever needed. Write $V_i=X_i\otimes Y_i$, $K_i=\ker T_i$ in the linearization and use the direct sums over the list. Match $\bigoplus K_i$ to the corresponding target. This gives local output maps. In addition match the inverse image, under $\bigoplus T_i$, of the image of
$$
                             R\longrightarrow\bigoplus_i Z_i,
                         \qquad z\longmapsto(\pi_i z)_i
$$
to its target counterpart. This is precisely compatibility of the local maps with **some** relation map, when relation dimensions and the two image dimensions agree. Both conditions are subspace tests of Section 2. For equal relation dimensions $r$ and common image dimension $d$, each successful list of local comparisons extends to
$$
                      q^{d(r-d)}|\mathrm{GL}_{r-d}(k)|
$$
choices of $\theta$, by the free choice on the kernel and the off-diagonal block of a lift, using order one in dimension zero. Unequal dimensions give zero.

For a specified restriction $\theta\in g B$ or any certified subcoset therein, absorb the known $g$ in the target projection maps. One can now use the relation variable itself. In $V_i\oplus R$ take the subspace
$$
                       \{(v,z)\mid T_i v=\pi_i z\}.
$$
Transport to the counterpart using the two local maps and the one relation variable, repeated for all pairs. Intersecting with $V_i$ gives the kernel test and the rest is exactly (4). Section 2 applies. It also applies when fixing the relation variable to the identity in a homogeneous comparison.

To pass from numbers of tuples to numbers of relation maps, divide by the homogeneous count at identity on the source. Indeed each nonempty fiber is a translate of this kernel. These computations test (1) by counting $H_I$ and $H_I\cap B$. For lists of matches inside $B$, they also recover the canonical coset of feasible relation maps by Lemma 2, since arbitrary additional pure tests use precisely the same restriction on the relation variable. For instance, after identifying two copies of $R$, the possible maps in $B$ for a single pair are point transporters in the following genuine action. A point is a local factor with its map $\pi_i$ from $R$, modulo local comparisons with identity on $R$, including its color. The group acts by precomposing the map by the inverse group element. The allowed local maps are closed under composition and inverse by using fixed field models and adapted flags of each profile. Thus the quotient and the action are well-defined, whether or not one has a canonical string for a point.

### Restricting to the triangular group

For each possible image list of $I$, test its comparisons by the first calculation. If there are any, the feasible relation maps form a left coset $gH_I$ of the source subgroup. This follows by composition of the local maps and (4) for the chosen list. This set is partitioned among precisely $[H_I:H_I\cap B]$ different sets $gB$.

To get a unique list without choosing relation transporters, guess the sorted distinct image flags of the source flag under these maps, encoded by reduced bases in target coordinates. Guess exactly the number in (1). For each image flag choose a deterministic adapted basis to give a reference map $g$ carrying the source flag onto it. Test for a comparison in $gB$ of the specified list by the second calculation. These flags determine the $gB$ uniquely, since $B$ is the entire stabilizer of the source flag. The count and the tests therefore verify exactly one list. This works also for the zero relation space.

In each such branch transport the target relation data back using $g$. Color the designated factors individually according to the selected pairs on both sides. Use the point transporters just proved computable for every pair among the two combined lists of local points. Lemma 3 applies to the multiset with one point per factor, with weight equal to the repetition count for identical points. A match is precisely the existence of a comparison by (4). No repetitions or permutations are dropped. In particular the construction includes the empty selected list and $B=\mathrm{GL}(R)$ for $\dim R\le1$.

To obtain **all** successful factor permutations, first use this decision test. It works also when any further partial bijection on the factors is prescribed, just by coloring those additional pairs individually and checking consistency of all pins. The same lists of selected images and relation flags still cover these more constrained comparisons. Find one permutation by prescribing successive images and testing the continuations. On the homogeneous source, use the same procedure for each attainable next image under successive point stabilizers. These representatives generate by stripping. This gives the whole factor coset, since the comparisons form a coset and induce permutations by composition. In particular no counting of repeated occurrences of an induced permutation in different triangular branches is involved. This procedure uses polynomially many tests.

## 6. Exact counts

For clarity we detail how the remaining determinant conditions and the multiplicities are restored. At a **fixed** factor bijection use the aligned comparison and the removal of alignment in [Matrix factors, Sections 3–4](../UnambiguousTensorComparisonBySliceAlgebras/Matrix.md). This part of that argument does not use the bound on the number of factor permutations. In the chosen repeated bases include the determinants of the permutation of the repeated summands. The input maps on a reduced factor are repeated $d_i$ times, so use the corresponding powers of their determinants. Alignment by a target algebra unit with matrix determinants $\delta_i\in E_i^\times$ contributes the two norm products
$$
            \prod_i N_{E_i/k}(\delta_i)^{\sum_j x_{ij}},
            \qquad
            \prod_i N_{E_i/k}(\delta_i)^{-\sum_j y_{ij}},
$$
where $x_{ij},y_{ij}$ are the original grade multiplicities on the target. The output map is unchanged. These are additional monomial variables in the fixed-bijection calculation, not chosen roots. Each list has
$$
                    q^{\dim J'}\prod_i |\mathrm{GL}_{d_i}(E_i)|/(|E_i|-1)
$$
lifts in the target algebra. Divide the count of composites by the order of the centralizer of the target matrix units in its unit group. As explained in that proof, for each full comparison the aligning unit runs over just one such coset, so the division is exact even for simultaneous determinant constraints imposed on the composite. In a comparison of differently ordered bases use all known source and target basis factors.

We now have a fixed-bijection test for every simultaneous determinant prescription, and one full ordinary factor permutation coset $fP$. Write $G$ for the full ordinary source group, $K$ for its kernel on factors, and $\chi$ for the list of determinant products in $(k^\times)^l$. The image of $P$ in $(k^\times)^l/\chi(K)$ by lifting has order at most $b^3$ **per prime part**, with $b$ the number of factors. Indeed it is a quotient of a subgroup of the product of three cyclic groups through the three determinant coordinates. The order of an individual permutation has prime parts at most $b$. This is the same argument as [Centroid fields, Lemma 2](../FrobeniusActionsAndTensorComparison/Centroid.md).

At each prime $s\le b$ dividing $q-1$, test equality of primary image values by using their difference permutation on the source with the determinant products raised to $(q-1)_{s'}$ and target one. The existence of a lift is precisely equality modulo the primary image of $K$, since primary components of a subgroup of an abelian group belong to that subgroup. List the at most $b^3$ image values by multiplying by generators and retaining one lift per new class. Test the actual requested values at this prime by using $f$ times each representative with both sides raised to the same power. Test all remaining primes at once on $f$ by raising to the part of $q-1$ supported on primes at most $b$. No such primes outside the list occur in the image. The primary tests give simultaneous feasibility by the product decomposition of an abelian group. On success divide $|P|$ by the product of the primary image sizes and multiply by the fixed identity-bijection count on the source with homogeneous determinants. This is the true count, since the latter is $|K\cap\ker\chi|$. On failure give zero. Explicit factor permutation operations use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

All counts have polynomial bit length, being counts of polynomially many matrices of polynomial total size. The guesses of descriptions, flags and field arithmetic have exactly one completed transcript also on failures. Adaptive use of these total computations preserves uniqueness by induction. This proves Theorem 1. $\square$

## 7. A large nonabelian relation action and unrestricted symmetric factors

Here is a domain using a single intrinsic flag rule. Select one uniquely colored factor $i$ for which $\pi_i$ identifies $R$ with $Z_i$. Use the flag pulled back from the output images of successive input flag terms paired with the whole other input, taking spans and omitting repetitions. Require this to be a complete flag. Then (1) holds with index one. This test is intrinsic when the chosen color is specified by invariant data. Indeed conjugating one lifted matrix unit system to another uses adjoint units, acting trivially on the output and transporting the input radical flags. Thus these output subspaces are unchanged after matching corresponding factors. One can try all uniquely colored choices.

Take $n\ge 3$, $R_0=k[t]/(t^n)$ and let $\ell_1,\ldots,\ell_n$ be the coefficient forms in the power basis of $R_0$. Make a list of functionals on $R_0$ containing at least three copies of every $\ell_j$ and of every $\ell_j+\ell_{j+1}$ for $j<n$. Write its entries as $\lambda_i$ for $i=1,\ldots,b$. Let $R_i=E_i[t]/(t^{n_i})$ for any finite extensions $E_i/k$ and $n_i\ge1$. They may all be $k$. In $\mathcal A=\prod_{i=0}^b R_i$ take the $k$-subspace
$$
                L=\{(z,(\lambda_i(z)1_{R_i})_{i=1}^b)\mid z\in R_0\}.
$$
Choose positive integers $d_i$ with $d_0$ different from all others. Use the single tensor
$$
       X=Y=\bigoplus_{i=0}^b R_i^{d_i},\qquad
       T(x,y)=\left(\sum_{a=1}^{d_i} x_{ia}y_{ia}\right)_{i=0}^b+L
                                  \quad\text{in }\mathcal A/L .
$$

No nonzero element of $L$ has support on just one or two factors. Testing one input coordinate at a time therefore proves conciseness. In the adjoint equation on arguments supported each on a single factor, the difference before passing to the quotient has support on at most two factors. It must vanish. Bilinearity gives the exact identity before quotienting. It prohibits mixing different factors, and within one factor the coordinate equations are $f(x)y=xg(y)$, forcing multiplication by a common ring element by setting either argument to one. Thus the adjoint algebra is $\prod_i M_{d_i}(R_i)$ with the corresponding transpose action on the other side. Its multiplicities are all zero or one on the grades.

The restricted outputs identify with the $R_i$, and the relation space is $L$. The projection to $R_0$ is an isomorphism. Its output flag is the full chain of powers of $t$, so the preceding intrinsic rule applies. The selected-factor group on $L$ contains all multiplications by units of $R_0$ and all $k$-algebra automorphisms of $R_0$. The former come from multiplication on one argument and the latter from simultaneous application to both arguments. These preserve the input flags. The substitutions
$$
                  t\longmapsto a_1t+\cdots+a_{n-1}t^{n-1},
                             \qquad a_1\ne0
$$
are invertible by triangularity. This group already contains noncommuting operations, since substitution by $t+t^2$ changes multiplication by $1+t$ under conjugation. Its order modulo scalars is at least $q^{n-1}$ from unit multiplication alone. Independently, equal factors with identical listed functionals can be permuted freely on the full tensor. Their numbers have no bound. For example one can use $n$ copies of each listed functional with $R_i=k$ and $d_i=1$ for $i>0$, and $d_0=2$. Even the group of actual factor permutations then has superpolynomial order in the dense size over a fixed field.

Finally the tensor is geometrically indecomposable. The two input parts of any centroid element define an adjoint commuting with all adjoints. Indeed sliding a centroid insertion through the output, then moving an adjoint between input positions, gives the same result as reversing the order, and conciseness identifies the operators. Thus the input parts are central ring multiplications by a tuple $u_i\in R_i$. Existence of an output insertion requires $uL\subseteq L$, forcing
$$
                \lambda_i(u_0z)1_{R_i}=u_i\lambda_i(z)
                                  \quad\text{for every }z .
$$
In particular each $u_i$ for $i>0$ belongs to $k$ since $\lambda_i$ is nonzero. The basis functionals show multiplication by $u_0$ is diagonal, and their adjacent sums force the eigenvalues all equal. Hence the centroid is $k$. Its dimension is unchanged by extension of scalars because it is defined by linear equations. A nontrivial geometric direct sum would supply a nontrivial centroid idempotent, which is impossible.

The test controls the action on relations after the chosen factors have been matched. It does not assume that an arbitrary relation space has a distinguished complete flag with polynomially many images. The multiplicity condition on the radical grades also remains in force.

## 8. Using the shared output instead of all relations

There is a second version of Theorem 1 that can succeed when the relation space itself is very large. Take
$$
           L_i= Z_i\cap \sum_{j\ne i} Z_j,\qquad
           W=\sum_i L_i \ \le Z.
$$
Use $W$ instead of $R$ for the flag and (1). In defining the local conditions use
$$
                 c_i L_i=L_j',\qquad
                 \theta|_{L_i}=c_i|_{L_i}
$$
where $\theta:W\to W'$ is the common map and $j$ is the proposed partner of $i$. Images in these equations use the inclusions into the ambient output.

**Theorem 4.** The same conclusions hold with these substitutions. In particular, keeping only the multiplicity test, if
$$
                             \min(\dim R,\dim W)\le1
$$
on the source, all permutations are allowed over arbitrary finite fields. More generally one can use $q^{\min(\dim R,\dim W)^2}\le(2+N)^a$. For the larger domains specified by flags, either test suffices independently.

**Proof.** Every relation $(z_i)_i\in R$ has $z_i\in L_i$. A common $\theta$ as displayed therefore carries all relations to relations by summing in $W'$. The inverse has the same property since the restrictions are onto. Thus all the $c_i$ induce a common output map. Conversely any output comparison restricts to such a $\theta$.

For a selected list and unrestricted $\theta$, require the local kernels to match, and match the individual subspaces $T_i^{-1}L_i\le V_i$. In their direct sum preserve the kernel of the sum of their values in $W$. These are subspace tests exactly as in Section 5. They give a well-defined isomorphism between the spans in $W,W'$ over the list. Extend it arbitrarily to the whole spaces, with multiplicity $q^{d(r-d)}|\mathrm{GL}_{r-d}(k)|$ for $d$ the dimension of the selected span and $r=\dim W=\dim W'$. Reject dimension mismatches.

For a triangularly restricted $\theta$ use the subspace
$$
                  \{(v,z)\in V_i\oplus W\mid T_i v\in L_i,\ z=T_i v\}.
$$
Matching this subspace gives simultaneously the kernel test, preservation of $L_i$ and equality of the restrictions, since $T_i$ spans $Z_i$. The same point interpretation now uses the inclusion of $L_i$ into $W$ with postcomposition by the group on $W$. Thus Sections 3–6 apply. The numerical corollaries follow by taking the selected list empty. $\square$

The following example keeps the adjoint factors distinct even with a one-dimensional shared output. Take $b\ge3$ copies of $k[t]/(t^n)$ with $n\ge 3$, and multiply coordinatewise. Identify the lines of constants in all output copies, by quotienting by the tuples of constants of sum zero. The individual images meet the sum of the others in exactly this shared line. For an adjoint equation in a single factor the output inclusion is injective and the diagonal maps must be multiplications by ring elements. For two different indices, a possible off-diagonal adjoint would have an image which, on multiplication by every element of the corresponding ring, lies in its line of constants. This forces zero since the line contains no nonzero ideal. Thus the adjoint algebra is the product of the original rings, the multiplicity test passes, and the whole symmetric group on the $b$ factors acts. Here $\dim W=1$ and $\dim R=b-1$. The centroid is $k$, since multiplication by a tuple preserving the identified constant lines must have equal constant values on all factors. As in Section 7 this precludes geometric direct sums.

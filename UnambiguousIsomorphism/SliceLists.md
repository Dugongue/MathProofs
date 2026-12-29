# Unambiguous tensor comparison from partial lists of slices

Work over a fixed finite field $k=\mathbb F_q$ of characteristic $p$. Use dense nonzero concise bilinear maps $T:X\times Y\to Z$ and invertible triples satisfying
$$
T'(ax,by)=cT(x,y).
$$
Conciseness means the two input radicals vanish and the values span $Z$. For ordinary comparison one can always first remove the two radicals and restrict the output to the span, checking the original and reduced dimensions. Comparisons of the reduced data lift by complements. We state the count and determinant results for concise inputs.

The main point is that **the selected slices need not span**. Their simultaneous endomorphism algebra supplies a deterministic completion test on a class defined below. Partial matches can then be counted on the selected slices alone. Both the codimension of their span in $X$ and the simple-factor multiplicities of the two adjoint algebras can grow without bound.

Here are the results.

1. Two deterministic tests and an orbit bound give a total language in UP for ordinary comparison. One can impose any determinant triple as well, and on ordinary positive pairs the unique computation gives the exact count for every determinant triple. The source alone needs to meet the tests and the bound.
2. With those requirements on both sides, nonisomorphism is also a total language in UP. The exact counts, including zero, have unique transcripts on this domain.
3. Independently, if the corners defined below have dimension $O(\log n)$ in all three modes, ordinary comparison is polynomial-time many-one equivalent to graph isomorphism. The reduction from graphs realizes their full automorphism groups as the tensor automorphism groups modulo the three mode kernels.

In particular the third assertion by itself gives no new UP upper bound for ordinary GI. None of the bounds here is asserted for every tensor.

## 1. Two systems of matrix units

Write $T_x=T(x,-)$ and $M=\{T_x:x\in X\}\subseteq\operatorname{Hom}(Y,Z)$. The two algebras on $X$ used first are
$$
A=\{u:T_{ux}=u_Z T_x\text{ for some }u_Z\text{ and all }x\},
\qquad
B=\{v:T_{vx}=T_x v_Y\text{ for some }v_Y\text{ and all }x\}.
$$
The partner maps are unique by conciseness. The first correspondence is multiplicative and the second reverses multiplication. The algebras commute since $T_{uvx}=u_Z T_x v_Y=T_{vux}$. Their units lift to $(u,1,u_Z)$ and $(v,v_Y^{-1},1)$, respectively. These are exactly the mode kernels fixing $Y$ and fixing $Z$. They commute and intersect trivially as groups of triples. Their product will be denoted by $J$. Every comparison conjugates both algebras and transports their partner actions.

In each algebra take a complete orthogonal family of primitive idempotents and group them by isomorphism of their generated right ideals. Within each type $i$ of multiplicity $m_i$ choose full matrix units $e^i_{rs}$ with these idempotents on the diagonal. Use $f^j_{rs}$ for $B$ with multiplicities $l_j$. This works with radicals. An isomorphism $eA\to e'A$ and its inverse are left multiplications by corner elements whose products are $e'$ and $e$. Choose them from the first copy to every copy and compose to give the matrix units. Use the same construction on $B$. Write
$$
X_{ij}=e^i_{11} f^j_{11} X.
$$
These are the corners on the first mode. Each occurs $m_i l_j$ times, with copy maps $e^i_{r1} f^j_{s1}$, and their copies form a direct sum decomposition of $X$.

Normalize a comparison by requiring it to take each system to the target system up to a permutation of types preserving multiplicities, with copy indices unchanged. Every comparison admits such normalization by composition with target elements of $J'$. Indeed the transported primitive projections split the right regular module into indecomposables. Krull–Schmidt matches their types. An isomorphism on the first copy of each type extends to all copies by the matrix units, and their direct sum is left multiplication by a unit. It conjugates all matrix units as required. The two corrections commute. Normalized comparisons compose and invert. This is the two-algebra version of the matrix-unit corrections in [cyclic tensor symmetry](CyclicTensors.md).

Let $H$ be the full source group and $H_0$ its normalized subgroup. Then $H=JH_0$. Inner conjugation preserves each right-ideal type. Therefore
$$
|H|=|H_0|\,\frac{|A^\times||B^\times|}{|A_0^\times||B_0^\times|},
$$
where $A_0$ centralizes the chosen matrix units inside $A$, and likewise for $B_0$. In fact the intersection consists exactly of the two centralizer unit groups acting in their indicated triples. We use deterministic finite algebra operations over $k$ as in [idealizer units](IdealizerOrbits.md), including [primitive idempotents at fixed characteristic](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14) and [module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). All lists, bases and splittings use fixed deterministic choices.

## 2. What to select and how to complete a match

Take as labels the two sets of types with their multiplicities, and selected nonzero vectors in each $X_{ij}$, tagged by $i,j$. Use any fixed polynomial-time rule with a success test such that on success the selected sets are invariant under $H_0$. For two-sided results require that between two successful inputs every normalized comparison carries the selected sets to one another. These requirements concern the fixed rule, with no additional guessed data. One explicit choice selects all nonzero vectors in corners of dimension at most $C\log_q(n+2)$, with $n$ the dense source length in a fixed encoding depending in length only on dimensions. Take no vectors in the other corners. A constant dimension cutoff is also allowed.

A full assignment matches the type labels and sends each selected vector $x$ to a specified vector in the matched target corner. For the source-only theorem these target vectors need not be selected by any test on the target. Check matching dimensions and bijections of the two type sets preserving multiplicities. We first impose the following simultaneous conditions on the pair $b,c$.

* Intertwine the partners of every matrix unit of each matched type with the specified target partners.
* For each specified $x\mapsto x'$ impose $cT_x=T'_{x'} b$.

These conditions are module isomorphism on $Y\oplus Z$ with the two summand projections, the indicated endomorphisms of individual summands and the slice maps as off-diagonal endomorphisms. If one invertible solution $(b_0,c_0)$ exists, all are $(b_0,c_0)R^\times$, where $R$ is the algebra of pairs satisfying the source self-equations with every label fixed. In particular $R$ depends solely on the first input.

The remaining test is subspace transport in the representation
$$
(b,c)\cdot D=cDb^{-1}\quad\text{on }W=\operatorname{Hom}(Y,Z).
$$
Find an element of $R^\times$ sending $M$ to $c_0^{-1} M' b_0$. Any successful pair of maps of the original spaces determines the unique invertible $a$ by $T'_{ax}=cT_x b^{-1}$. It matches all selected vectors by conciseness. It also conjugates the matrix units as prescribed since their partners intertwine and determine them. Conversely every normalized comparison realizing the assignment passes these tests.

### The second deterministic test

Let $I$ be the radical of $R$. Decompose $R/I$ into full matrix algebras over finite extensions. Fix a constant $d$. Call a simple factor small when its dimension over $k$ is at most $d$. Put
$$
G=R^\times,\qquad
L=\ker\big(G\to\prod_{\text{other factors }S} S^\times\big).
$$
This subgroup is normal and contains $1+I$. Fix a polynomial cutoff on
$$
\big|\{L\cdot(gM):g\in G\}\big|.
$$
This is the number of $L$-orbits inside the $G$-orbit, not the number of subspaces in that orbit. When every simple factor is small the cutoff need only be one.

The next section proves that transport and stabilization under $L$ are deterministic polynomial time. Given that operation, traverse the $L$-orbits starting at $M$ by generators of $G$, storing one actual subspace and a realizing element of $G$ for each. Equality of these states is exactly $L$-transport. Normality makes each generator step well-defined. Stop with failure at the first overflow. This decides the cutoff and, on success, gives transport to any target by one final $L$-test per stored state.

The stabilizer $G_M$ is obtained as well. For a transition from the state of $uM$ to that of $vM$ by $s$, find $t\in L$ sending $suM$ to $vM$. Then $v^{-1}tsu$ fixes $M$. These corrected transitions, together with $L_M$, generate $G_M$. Indeed the uncorrected transitions generate the stabilizer of the starting state by the Schreier argument, the corrections do not change them modulo $L$, and $G_M\cap L=L_M$. If there are $a$ states,
$$
|G_M|=\frac{|G|\,|L_M|}{a|L|}.
$$

### Generators for unit groups

For any explicit finite-dimensional algebra over $k$, take generators of each simple quotient group, lift to units and adjoin radical generators. In $1+I$, use $1+x$ for a prime-field basis of $I$ adapted to its powers. Successive quotients add, so stripping gives generation. For full matrix factors take elementary transvections on an additive basis and diagonal generators by elimination.

For clarity, a polynomial list generating the multiplicative group of an extension field $E$ of degree $f$ over $k$ is available even for unbounded $f$. For $f=1$ use the fixed field. Otherwise take the least positive $s$ with $q^s>f^2$. Form an extension $D/E$ of degree $s$ by [Shoup's irreducible polynomial construction](https://www.shoup.net/papers/detirred.pdf), and find $K=\mathbb F_{q^s}\subset D$ by Frobenius equations. Select $z$ generating $D$ over $K$ as a field. Avoid each maximal proper intermediate subfield in sequence by taking a line from the current point toward a vector outside the next subfield whenever needed. Each previously avoided subfield excludes at most one parameter, and $|K|$ exceeds the number of prime factors of $f$ plus one. The subfields themselves are given by Frobenius equations.

By [Katz, Theorem 1](https://web.math.princeton.edu/~nmk/old/estcharsums.pdf#page=2), the sum of a nontrivial multiplicative character of $D^\times$ over $z+K$ has absolute value at most $(f-1)\sqrt{|K|}<|K|$. Thus these nonzero elements generate $D^\times$, since a proper subgroup admits a nontrivial character trivial on it. Their norms to $E$ generate $E^\times$. The list has polynomial size and all fields used have polynomial degree. Unit orders follow by multiplying the radical size and the general linear orders.

## 3. Subspace transport under the smaller unit group

The quotient $P=L/(1+I)$ is faithfully represented by permutations on the disjoint union of the small factors' natural vector sets. These sets have bounded individual size. All subgroups encountered in this permutation action have nonabelian composition factors of bounded order. For them we use [Luks and Miyazaki, Theorem 1.4](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4) on vector and subspace stabilizers in explicit linear representations. It gives transport between two vectors or subspaces as well. In two copies, stabilize the vector pair or direct sum of the two subspaces under the wreath product with the swap of copies. A swapping element exists exactly for a successful transport, and its appropriate component is a transporter. Use ordinary stabilizers for the homogeneous answer.

The kernel $1+I$ has a strictly triangular action relative to the flags $I^jY,I^j Z$. Split the flags and filter $W$ by the minimum allowed difference of output and input degrees of its matrix blocks. The kernel acts trivially on the grades. Keep subgroups by their permutation image, with matrix lifts of its generators and generators for the triangular kernel. Initially these are known. Standard [permutation group operations](https://doi.org/10.1109/SFCS.1980.34) give lifts by retaining straight-line expressions in generators during sifting. Triangular sifting and kernels of additive maps are described in [GrowingCore](GrowingCore.md). The triangular basis on $Y\oplus Z$ stays fixed throughout.

First match the two subspaces on their associated graded spaces in $W$, keeping a representative and the full stabilizer. This is subspace transport on the permutation image since the triangular kernel acts trivially there. Pull the target back to the common graded subspace. In the splitting $W=\bigoplus W_j$ choose a complement $C_j$ of the common subspace $S_j$ of each grade. The actual subspaces are graphs of strictly degree-raising maps
$$
F: \bigoplus S_j\longrightarrow\bigoplus C_j.
$$
The projection to the first summand is an isomorphism because it induces one on each grade.

For a remaining group element with blocks $\left(\begin{smallmatrix}A&B\\ C&D\end{smallmatrix}\right)$ in these two sums, the graph map changes to
$$
(C+DF)(A+BF)^{-1}.
$$
Here $C$ strictly raises degree, all blocks preserve the filtration, and $A,D$ are invertible. Process the positive degree differences $h$ in increasing order. After all smaller differences have been matched, the stabilizer of the source prefix acts affinely on the entries of difference $h$. Indeed a change $\Delta$ at that difference contributes
$$
D_{j+h,j+h}\Delta_{j+h,j} A_{jj}^{-1}
$$
there. The variation of the inverse factor is multiplied by a strictly raising numerator and contributes only later. Translation is obtained by setting the new entries to zero. At each step use the current representative to pull back the target so the earlier entries agree.

For this affine action the current triangular kernel acts by translations. Its additive image is a prime-field subspace computed from generators, stable under the linear part by normality. Modulo this subspace the action factors through the current permutation image. Adjoin one scalar coordinate with value one and use vector transport over the prime field. Lift the representative and the stabilizer generators by words, then correct their displacements by triangular elements using the additive image. The next triangular kernel is precisely the kernel of that additive map. This keeps the full transporter because any two successful lifts of a given permutation differ by the new kernel. After polynomially many differences the graphs agree exactly. The final stabilizer order is its permutation image order times the triangular kernel order.

This proves the deterministic test of Section 2. In particular it allows nonzero radicals without imposing a bound on their nilpotence lengths or dimensions.

## 4. A unique table on the selected labels

Let $\Omega$ be the union of the two type sets and the selected vector labels. Let $P_T$ be the image of $H_0$ on $\Omega$. Its generators are unknown. The preceding tests give polynomial-time membership by checking a full assignment from the source to itself. The kernel has order $|G_M|$ and the procedure supplies its generators as maps on $Y,Z$, hence also on $X$.

Here is an explicit width condition that certifies the whole image. At level $j$ use bijections between $j$-element subsets of two label sets, taking all such supports. Require preservation of the sorts, multiplicities and all incidence and equality information on the two owner types of selected vectors. More precisely record, in tuple order, the first and second type references at every vector and the appropriate reference at each type label. Compare the equality patterns and multiplicities separately on both sides of this record. For each selected type impose its partner matrix-unit equations, and for each selected vector its slice equation. Require simultaneous module isomorphism. At the full level require the complete comparison test of Section 2 as well. The empty state is the root.

All restrictions by deleting matched pairs remain valid. The partial tests are equality of profiles on ordered tuples in the following sense. The discrete records must agree, and the named module data must be simultaneously isomorphic. This is an equivalence relation even though no canonical form for the module is computed. At full length normalized comparison respecting the tuple order is likewise an equivalence relation. In particular the full states on a source compared with itself are exactly $P_T$.

Write $w(T)$ for the largest number over the levels of orbits of self-comparison states under $P_T\times P_T$, acting by independent changes on the source and target. The third condition is $w(T)\le p_0(n)$ for any fixed polynomial cutoff $p_0$.

### The source test

Guess $P\le P_T$ in canonical permutation group encoding and test membership of every generator. Apply the [incidence table argument](PartialIsomorphismTables.md) to $P\times P$. Here are the details. For a subgroup use the point stabilizer chain in a fixed order, recording the lexicographically least realizing permutation for each possible next image. These generate by stripping and the data are recomputable from generators by orbit and stabilizer operations. To minimize a coset first minimize the image of the next point, then pass to the remaining stabilizer. Require the canonical encoding of every guessed subgroup, with fixed lengths and conventions and no spare choices.

The root has full stabilizer. At a verified level list all children of the representatives by trying the polynomially many additions of one pair. Concatenate in fixed order. Every child orbit occurs. Guess at most $p_0(n)$ child representatives with proposed stabilizers contained in their true stabilizers. Check containment on generators. Assign every child in the concatenation to a representative and supply a transporter from that representative, required to be least modulo its proposed stabilizer. Require first appearances to give the representatives themselves and determine their order. For $D=P\times P$, old representatives $u$, and new representatives $v$ with proposed stabilizers $L_v$, check
$$
\sum_u [D:D_u]\,\#\{\text{children of }u\}
=\sum_v [D:L_v](j+1).
$$
Every child has exactly $j+1$ parents. Coverage and the subgroup inclusions make the right side an upper bound. Equality forces every subgroup exact and all child orbits distinct, hence forces the entire new record. This proves uniqueness inductively.

Require one orbit at full size. The identity's orbit is $P$ itself, so $P=P_T$. Thus the selected-list success test, the cutoff of Section 2 and the width bound together define a source language in UP. The genuine table passes precisely when all three conditions hold.

### Comparison and counts

For a comparison with an arbitrary second input, require matching dimensions and type multiplicities up to the indicated bijections. Guess the images of the source labels, using arbitrary distinct nonzero target vectors in the required corners, and apply the full test. The possible ordered lists of images form exactly one orbit under the now known $P_T$ permuting the positions, because any two normalized comparisons differ by $H_0$. Require the lexicographically least list in this orbit. All entries are distinct, so greedily minimizing successive entries leaves a point stabilizer at each step. No lift is guessed. This proves the asserted positive comparison language is in UP.

We have $|H_0|=|P_T|\,|G_M|$. Lift its permutation generators by the deterministic full test, adjoin the kernel generators, and include the two unit groups generating $J$ as in Section 1. This gives generators of $H$ and its order by the formula there. The determinant triples of $H$ form the subgroup of $(k^\times)^3$ generated by their determinant images. Translate by one actual comparison, using the one found in the successful assignment test. The count for each resulting triple is $|H|$ divided by the order of this determinant subgroup. Thus requiring a positive count for a prescribed triple, including $(1,1,1)$, is another total language in UP on the stated source domain.

For a negative test require the source conditions on both inputs and the two-sided selection rule. Unequal dimensions or label counts certify failure after these checks. Otherwise use the cross table with $P_T\times P_{T'}$ and require an empty full level. The necessary cross widths are at most $\sqrt{w(T)w(T')}$. Indeed at a fixed level take ordered supports modulo the respective permutation images. The symmetric group on $j$ positions acts on these sets. Cross orbits of states are its simultaneous orbits on pairs with equal profile. For each position permutation count its fixed ordered-support orbits in each profile on the two sides. Burnside's formula sums the products of these two sets of counts and divides by $j!$. Self-comparisons give the corresponding sums of squares, proving the bound by Cauchy–Schwarz. This uses no enumeration of the position permutations. It also gives one exact counting transcript on the two-sided domain, by distinguishing zero ordinary comparisons from the successful case.

### A source-only variant using ordered histories

The symmetric width can be replaced in the source and positive comparison theorems by a different width. This matters when even the supports have too many orbits. Use the same test of partial assignments, but organize extensions by a deterministic rule selecting one unused source label at each node and allow every compatible unused target label. Use ordered histories as states. Require the rule to be invariant under changing the target labels by the candidate target action $P$. For example, at the current history, choose the source label minimizing the number of orbits of its possible images under the pointwise stabilizer of the already used target labels in $P$. Break ties in fixed source order. Permutation operations and child tests give this rule in polynomial time.

The new width is the largest number of $P_T$-orbits on one level of the source self-comparison tree using the true image group on the target. Verification uses the guessed $P$ on the target alone and the tree for this same $P$. Each nonroot node now has one parent, so replace $j+1$ by one in the incidence count. Each full normalized assignment determines a single path to full depth because the next source label is forced, and all its restrictions remain valid. The paths at full depth are therefore in equivariant bijection with the actual self-assignments. One orbit still forces $P=P_T$, so the rule and all histories refer to the true group after verification. Thus the new width bound is a separate sufficient condition. No cross-width inequality for these adaptive trees is needed.

## 5. A constant number of selected slices with unbounded missing dimension

Let $s>1$ and partition each of $Y,Z$ into eight blocks of size $s$, indexed modulo eight. Take a matrix space $M$ as follows, using row index first.

* In positions $(i,i)$ and $(i,i+1)$ include independent scalar multiples of $I_s$, except at $(0,0)$ where the generator is $I_s+N_s$ for a single nilpotent Jordan block $N_s$.
* Put the same arbitrary matrix $D$ in $(0,2)$ and $(4,6)$, with $D$ ranging over any fixed subspace of dimension greater than one. All unspecified entries vanish.

Use $X=M$ and $T(x,y)=xy$. The matching positions with invertible blocks ensure conciseness.

The left idealizer on $Z$ must carry each individual cycle matrix into $M$, hence into the cycle span since its product is supported in a single block column. The row neighborhoods of the two columns incident with a given row intersect in that row alone, so the left idealizer is block diagonal. Each diagonal block must be scalar by invertibility of the cycle generators. Rows $0,4$ must have equal scalars by the duplicated entry, and this suffices. The same argument on the right ties columns $2,6$. By injectivity of $x\mapsto T_x$, these are precisely the partner algebras of $A,B$. Consequently the selected primitive types group those two rows and those two columns, leaving every other block separate. The sixteen cycle entries occupy distinct one-dimensional corners. The duplicated subspace occupies a single further corner.

Select all nonzero vectors in one-dimensional corners only. Both the number of labels and the width are bounded in terms of $q$ alone. Intertwining the sixteen cycle matrices forces the maps on $Y,Z$ to be block diagonal, with equal blocks along the path of fifteen identity edges and with the common block commuting with $N_s$ by the last edge. These conditions also intertwine the type projections. Thus $R=k[N_s]$ has residue $k$ and an unbounded radical. With $d\ge1$ the second cutoff need only be one. The unselected corner can have dimension $s^2$.

## 6. A graph equivalence using all three modes

Regard the tensor as a trilinear form on $X,Y,Z^\vee$. On each of the three pairs take its adjoint algebra, moving an endomorphism of one slot to a partner on the other. The reversed partner action uses opposite multiplication. At every slot the two incident actions commute. Use primitive matrix systems on each pair as in Section 1, with partner indices transposed so both endpoint systems multiply as ordinary matrix units. Each slot splits into corners for its two incident types and their repeated copies. All three corrections by units commute as automorphisms, since by conciseness the mode kernels are normal with pairwise trivial intersections. Thus one can normalize the three systems simultaneously.

Suppose every corner has dimension at most $C\log_q(n+2)$ for fixed $C>0$. Use a relational structure with vertices for the three sets of types, with multiplicity colors, and for **all** vectors of the representative corners. Record their two incident types, addition and multiplication by each scalar within each corner, and the tensor value on each triple of representative vectors. All relations have bounded arity and the size is polynomial. Zero corners can be included with their single zero vector.

A normalized comparison gives a structure isomorphism. Conversely lift the maps of the representative corners to all copies using the matrix-unit identifications. The tensor vanishes unless the types and copy indices match at each common pair, and for matching copies its value equals the representative value. Indeed at a pair, moving the copy map $e_{r1}$ to the other slot gives the partner matrix unit with indices $1,r$, whose product with the other copy map of indices $s,1$ is zero for $r\ne s$ and the first projection for $r=s$. Different types are orthogonal. The incident actions commute, so the three checks apply together. This proves the lifted maps give a comparison. A bounded-arity structure goes to a colored graph with tuple vertices and separately colored coordinate ports. Colors are removed by adding to each vertex three pendant paths of distinct lengths $1,2,3+i$ for color $i$, since the old vertices then have degree at least three.

### Spanning lists in large corners

More generally one may use any polynomial-time list rule on the representative corners, with polynomially many selected vectors spanning each corner. Require that on the successful domain normalized comparisons carry these lists bijectively to one another. The same graph construction works even if addition is omitted. In fact, extend each list to all copies via its prescribed matrix units for the proof. Its union spans the entire slot. The matching rule on copy indices shows that the induced bijections preserve the tensor values on all three enlarged lists. Every linear relation on the first list then gives a relation on its image, since the image combination contracts to zero on the other two target lists and the form is concise. The inverse and the other two modes give actual linear isomorphisms. Thus no separate linear-dependence relations on a large list are needed.

Here is an instance where every corner is large. Take three copies of $k^m$ for $m\ge4$ and
$$
T(x,y,z)=\sum_i x_i y_i z_i+
\left(\sum_i x_i\right)\left(\sum_i y_i\right)\left(\sum_i z_i\right).
$$
The paired adjoint algebras are scalar. Indeed the slices $z=e_i-e_j$ force the partners on the first two modes to be diagonal with equal corresponding entries, by varying $i,j$. With $z=e_i$ the all-ones part forces all diagonal entries equal. The same argument applies in each pair. The form is concise since no nonzero $x$ gives a zero matrix $\operatorname{diag}(x)+(\sum_i x_i)\mathbf 1\mathbf 1^{\mathsf T}$.

In each mode use all nonzero vectors of slice rank at most two. If $x$ has support size $r<m$, the rank is $r$ plus one when the sum is nonzero, as follows by the minor on the support and one outside position. For full support the rank is at least $m-1$. The resulting lines are those of the $e_i$ and $e_i-e_j$, and span. They can also be recovered in scrambled coordinates by the following sufficient test, in the spirit of the [low-rank slice test](SmallMotion.md).

In every coordinate chart close the span of the chart equation and the three-row minors under multiplying its degree-at-most-two part by variables, staying in degree at most three. Require every cubic monomial to reduce to degree at most two. Use the reductions to define multiplication by each variable on the space of monomials of degree at most two. Evaluation at a solution is a nonzero simultaneous left eigenvector with eigenvalues its coordinates. Enumerate possible lists by intersecting successively with the left eigenspaces for all field values, keeping only nonzero intersections. At each step these surviving spaces form a direct sum, so their number stays polynomial. Test the final lists against the actual equations and take all nonzero scalar multiples, removing duplicates. This recovers the whole set on success. Check spanning as well.

For the displayed form the test passes in any coordinates. Write the chart equation in the displayed coordinates as $\lambda(x)=1$, with coefficients $\lambda_i$. The minor span is unchanged under invertible changes on the other two slots by the minor expansion formula, and linear substitution preserves the closure rule. For different $i,j$ use rows $i,j,a$ and columns $i,j,b$ with $a,b$ distinct and outside the pair. This gives $(\sum x_i)x_i x_j$. Principal minors now give all products of three distinct variables. Hence also $x_i x_j(x_i+x_j)$ vanishes in the closure. Multiplying the chart equation by $x_i x_j$ yields
$$
x_i x_j=(\lambda_i-\lambda_j)x_i^2 x_j
$$
modulo the closure. If the coefficient is zero, multiply the resulting quadratic equation once more. Either way all mixed cubics reduce. For a pure cube use $x_i^2=\lambda(x)x_i^2$. If $\lambda_i\ne0$ this reduces the cube. Otherwise the right side reduces to a combination of mixed quadratic monomials, and multiplying that relation by $x_i$ finishes. This verifies the polynomial list rule on the entire family.

### An alternative with lists on two modes

There is no need for a third spanning list if the following relation test succeeds. Use two spanning lists as above, extended to their copies, and make one coordinate for every ordered pair of their elements. Map the coordinate space to the dual of the third mode by sending each basis vector to its corresponding contraction. The map is onto by conciseness. Let $D$ be its kernel. Test whether $D$ is spanned by words of weight at most a fixed constant, or has logarithmic dimension. One may equally test $D^\perp$. In the first case list all words up to that weight which belong, and in the second list all words. Use the first passing option in fixed order. The conditions and the lists are invariant under the induced coordinate permutations.

Encode the expanded lists in the structure by their representative vectors and fixed copy indices. Pair coordinates link to their two entries in order. Word vertices carry incidences labeled by their coefficients. An isomorphism now transports $D$, since the listed words span the chosen space and coordinate permutations preserve orthogonality. It induces an invertible map on the quotient, which is the third dual space. Using its inverse dual on the third slot gives tensor equality on the first two lists against the entire third space. As before, conciseness now forces both list maps to extend linearly. Conversely a normalized comparison preserves every part of this description.

### From arbitrary graphs back to tensors

First turn any finite simple graph into a connected graph $D$ of minimum degree two while retaining its automorphism group. Adjoin one vertex adjacent to every old vertex. Attach four distinct gadgets to each old vertex, and five to the added one. The gadgets consist of two endpoints joined by three internally disjoint paths of lengths $2,3,j$ for successive $j$ starting at four. Attach each gadget by a single edge to an internal vertex of the length-three path. This rooted gadget has no symmetry, because the endpoints are distinguished by distances to the root and the paths have distinct lengths. The main vertices have degree at least four, all gadget vertices at most three, and the unique main vertex with five gadgets is distinguished. The construction therefore preserves and reflects isomorphisms with unique extensions.

On the two sides of the vertex-edge incidence graph of $D$ take variables $x_i,y_j$, and give each incidence its own variable $z_{ij}$. Use the concise form
$$
\sum_{i\in j}x_i y_j z_{ij}.
$$
On the first two slots together, the adjoint equation for each individual incidence forces diagonal matrices with equal entries on its endpoints. Connectedness gives the scalar algebra. On the first and third slots the projection to the first consists exactly of diagonal matrices. Indeed a nonzero off-diagonal entry would require inclusion of one vertex neighborhood in another by comparing coefficients of $x_{i'}y_jz_{ij}$. Distinct vertex neighborhoods are incomparable since every vertex has degree at least two and two vertices share at most one edge. Conversely every diagonal change moves to the corresponding diagonal action on incidences. The second and third slots have the same property since the edge neighborhoods are distinct two-element sets.

All nonzero corners have dimension one. Any comparison permutes the two diagonal systems, and incidence is recovered by nonvanishing of the corresponding corners on the third mode. Conversely incidence permutations lift. The kernel of this action is exactly the independent vertex and edge scalings, with the corresponding inverse products on the incidence variables. These are generated by the two diagonal mode kernels, and the remaining scalar mode kernel is contained in their product. Thus the quotient by the product of **all three** mode kernels is precisely $\operatorname{Aut}(D)$, hence the automorphism group of the original graph. Taking the logarithmic cutoff with a constant large enough to include dimension one proves the claimed equivalence. The quotient assertion in this construction does not assert that every automorphism of the forward relational structure survives modulo the mode kernels.

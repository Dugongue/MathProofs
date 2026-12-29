# Tensor comparison from generators of a basic algebra

Over a fixed finite field $k$ take ordinary three-tensor isomorphism, in the convention
$$
               T'(ax,by)=cT(x,y)
$$
for bilinear maps $T:X\times Y\to Z$. Assume for the main statements that the maps are concise and nonzero, meaning the two input radicals vanish and the values span $Z\ne0$. These conditions are easily tested. Use dense input length $n$ depending in length only on dimensions.

The three adjoint rings give a basic algebra $B$ with radical $J$. We work with its **arrows**, the spaces between individual vertices in $J/J^2$. The full corners of $B$ can have arbitrarily larger dimension than their arrow spaces. Even the dimensions of the arrows can be unbounded, as we use intrinsic flags on them.

Here are the results. All polynomial bounds and rules for forming labels are fixed in advance.

* Suppose the jumps in each arrow flag have bounded dimension. Given a permutation of the vertices, there is a deterministic polynomial test for lifting it to a tensor comparison, with generators and order for the homogeneous answer. The same holds if the permitted permutations form a given coset of a group with bounded nonabelian composition factors. There is no bound on the nilpotence length or on the residue field degrees.
* More generally allow large jumps spanned by polynomial lists of intrinsic subspaces of bounded dimension. Include these subspaces among the labels to be permuted. The same deterministic lifting theorem holds.
* This gives a deterministic polynomial algorithm under a reachability condition on the labels, including bounded valence from boundedly many roots. Independently we give total languages in UP for ordinary comparison under a condition on the projected group or a condition on orbit counts. The latter uses partial maps tested by **two** algebras, a quotient of $B$ and a subalgebra of a weighted associated graded algebra. These tests can use products of unbounded length.
* The deterministic and positive UP results also handle prescribed determinants. On ordinary positive inputs satisfying their conditions they give the exact number of comparisons for every determinant triple. Under the two-sided orbit condition nonisomorphism is in UP as well.
* For a class with sparse relations, a separate reduction gives equivalence with ordinary graph isomorphism. The radical can have unbounded length here too.

The upper bounds require no prior knowledge of the actual automorphism group. We also exhibit tensors for which bounded-dimensional subspaces cannot give polynomial-size labels by this method.

## 1. Normalized algebra comparisons

Use the triangular algebra in [Cyclic tensor symmetry](CyclicTensors.md), before its multiplicities are inflated. We recall the construction. Put
$$
C=\begin{pmatrix}
D_1&X&Z\\
0&D_2&Y\\
0&0&D_3
\end{pmatrix}.
$$
The diagonal rings act by the paired endomorphisms defined by
$$
\begin{aligned}
D_1 &: \quad T(ax,y)=cT(x,y),\\
D_2 &: \quad T(bx,y)=T(x,dy),\\
D_3 &: \quad T(x,ey)=fT(x,y).
\end{aligned}
$$
The first pair acts on $X,Z$ on the left. The second acts on $X$ on the right and $Y$ on the left. The last acts on $Y,Z$ on the right. Use opposite multiplication for all right actions. Two adjacent off-diagonal entries multiply by $T$. Each paired action is faithful on either of its slots by conciseness. The two actions on any slot commute, by moving the operators to the other slots with the displayed identities. These facts give associativity and identify tensor comparisons bijectively with algebra isomorphisms preserving the three diagonal idempotents. Indeed the off-diagonal maps determine the diagonal maps by conjugation on the faithful actions.

In $A=D_1\oplus D_2\oplus D_3$ choose complete matrix units $E^i_{ab}$, grouped by types of indecomposable summands in the right regular module. Thus the diagonal projections are primitive, their sum is one and the range of $a,b$ for type $i$ is $1,\ldots,m_i$. Write
$$
              e_i=E^i_{11},\qquad e=\sum_i e_i,\qquad B=eCe .
$$
The vertices $i$ have colors recording the diagonal ring, $m_i$ and the degree $f_i$ of the corresponding residue field. In fact
$$
                 B/J=\prod_i \mathbb F_{q^{f_i}},\qquad q=|k|.
$$
The off-diagonal blocks form a nilpotent ideal, and taking one primitive projection per matrix factor in the semisimple quotient of $A$ gives one field per vertex in the quotient of $B$.

Call a comparison normalized if it sends every $E^i_{ab}$ to $E'^{\pi i}_{ab}$ for a color-preserving bijection $\pi$. Every comparison admits normalization by composing with conjugation by a target unit of $A'$. To see this, match the summands in the two decompositions of the target right regular module by Krull–Schmidt, choose an isomorphism on the first copy of each type, and extend across the copies using matrix units. The direct sum is multiplication by a unit which intertwines the systems. Restriction to $B$ identifies normalized comparisons bijectively with isomorphisms of the basic algebras carrying $e_i$ to $e'_{\pi i}$. The inverse extension uses
$$
              E^i_{a1}(e_i B e_j)E^j_{1b}
$$
for the copies of the corners. The matrix unit identities verify multiplication.

For the full tensor automorphism group $H$ and the subgroup $H_0$ of normalized comparisons we have
$$
             H=N H_0,\qquad
             |H|=|H_0|\frac{|A^\times|}{|A_0^\times|}.
$$
Here $N$ is conjugation by $A^\times$, equivalently the product of the three pointwise mode kernels, and $A_0$ is the centralizer in $A$ of the matrix units. Indeed inner changes preserve each type, so the preimage of $N\cap H_0$ under conjugation by units is exactly $A_0^\times$. This argument allows a kernel in the conjugation action.

Use deterministic finite algebra operations at fixed characteristic, including [primitive idempotents and simple factors](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14), [module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), and unit group generators and orders as in [Partial lists of slices](SliceLists.md), Sections 1 and 2. Field identifications between equal-degree residue fields follow by finite-field factorization at fixed characteristic, all others differing by powers of $q$-Frobenius. All arbitrary bases, field identifications and orderings in the algorithms use fixed deterministic choices.

## 2. Flags and labels

Put $D=J/J^2$. For every ordered pair of vertices take a decreasing flag from $D_{ij}=e_iDe_j$ to zero. In each nonzero successive quotient choose a finite spanning collection of distinct nonzero subspaces of dimension at most a fixed $b$. Include as **labels** the vertices and the chosen subspaces, with incidences specifying the two endpoints in order and the flag step of each subspace. Give the vertices and subspaces separate colors. Record also the full flag dimension sequences on ordered pairs and the dimensions of the subspaces. The rules producing these data must run in polynomial time with an invariant success test, and every normalized comparison must transport the flags and collections. Thus no guessed decompositions enter the hypotheses. One can always use one subspace for a jump of dimension at most $b$, or all lines for a jump of dimension at most $c\log_q(n+2)$ for fixed $c$. With just one subspace per jump its permutation is determined by the vertex permutation.

Besides the one-step flag there are intrinsic choices using multiplication. For instance intersect each arrow space with the increasing sequence
$$
    \{x\in D : x(J^a/J^{a+1})=0 \text{ in }J^{a+1}/J^{a+2}\},
             \qquad a\ge 1,
$$
insert zero and reverse, dropping repetitions. This is increasing since the next grade is spanned by products of the current one with $D$. The last term for sufficiently large $a$ is all of $D$. Left multiplication in the opposite algebra works too.

We first solve the following deterministic task. Use permutation groups whose nonabelian composition factors have order at most a fixed $d$, allowing all solvable factors. Write $\mathcal P_d$ for this class. It is contained in the usual class $\Gamma_d$ by the regular actions of the factors. Use the standard closure under subgroups, quotients and extensions. The permitted label bijections form an explicitly given coset of a group in $\mathcal P_d$, with generators and a representative. Find the normalized comparisons inducing permitted bijections, as a representative with generators and order for the homogeneous subgroup, or report that there are none. If the coset does not already respect the colors and incidences just specified, restrict it to those that do, by bounded-factor string transport on labels and ordered pairs. Throughout, the bound on composition factors may be enlarged by a constant depending on $b,q,d$.

## 3. Lifting

### Filtered transport

We use [Luks and Miyazaki, Theorem 1.4](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4) on vector and subspace stabilizers in representations of bounded-factor permutation groups at fixed characteristic. Transport follows by the two-copy trick, adjoining a swap and stabilizing a pair of vectors or a direct sum of subspaces. A stabilizer element swapping the copies exists exactly on successful transport and supplies a transporter by restriction. We use ordinary [permutation group operations](https://doi.org/10.1109/SFCS.1980.34) with straight-line words retained for lifting.

For clarity the filtered version we need has a group $G$ represented by matrices, an explicit permutation quotient $P$ in $\mathcal P_d$, matrix lifts of generators, and generators of a kernel $U$ in a common unitriangular basis. The linear space being acted on has a $G$-stable filtration on whose graded pieces $U$ acts trivially. Vector and subspace transport take polynomial time with the same kind of output data for the resulting subgroup.

Here is the argument, also used for subspaces in [Partial lists of slices](SliceLists.md), Section 3. Split the filtration into degrees, with the action preserving the descending filtration and the kernel strictly raising degree after subtraction of the identity. For vectors proceed in order of increasing degree. After matching earlier entries the stabilizer of that prefix acts affinely on the next entry. Its triangular kernel acts by translations, whose image is a prime-field subspace determined by generator images. Modulo this subspace the affine action factors through the permutation quotient. Append a constant coordinate and solve vector transport over the prime field. Lift a solution and stabilizer generators by words, correcting by kernel translations to obtain the required entries. The new kernel is the kernel of the translation map. It is generated normally inside the old kernel by generator commutators, generator $p$th powers and words from a basis of dependencies among generator images, where $p$ is the characteristic. Unitriangular sifting and normal closure use polynomial time as detailed in [Growing core](GrowingCore.md). The quotient image and the triangular kernel give the group order by multiplication of orders.

For subspaces first transport the associated graded space using $P$. After pulling the target back to the common graded space $S$, choose a graded complement $C_0$. The two spaces are graphs of strictly raising maps $F:S\to C_0$. When the group matrix in this splitting has blocks $A_1,B_1,C_1,D_1$, the graph map transforms to
$$
             (C_1+D_1F)(A_1+B_1F)^{-1}.
$$
Here $C_1$ strictly raises degree. With all smaller differences fixed, the entries of degree difference $h>0$ transform affinely. Their linear part is multiplication by the degree-preserving parts of $D_1$ on the left and $A_1^{-1}$ on the right. Indeed variation of the inverse at difference $h$ is multiplied by a strictly raising numerator. Thus the same affine step applies. All kernels computed in this procedure are subgroups of the given triangular group.

Whenever a filtration is needed for another representation of $G$ with the same normal $p$-subgroup $U$, one can use the successive powers of its represented augmentation ideal on that space. Starting at the full space, take the span of $(u-1)$ applied to the preceding subspace for generators $u$ of $U$. This agrees with using all elements by the product identity, is $G$-stable by normality, and terminates by unitriangularity of finite $p$-groups in characteristic $p$. Thus the operation works also on tensor products, duals and invariant subquotients. Keep the faithful matrices for triangular sifting even if an auxiliary representation has kernel.

### From labelled subspaces to all graded products

Begin with the given label coset. On the residue fields allow all field maps compatible with the vertex permutation. For each labelled subspace allow all linear bijections onto its matched subspace. These choices are independent at this step. This enlarged coset has a polynomial-degree permutation model. Besides the labels, take a cycle of length $f_i$ at each vertex, with rotations representing the field maps in fixed coordinates, and a copy of all vectors of each labelled subspace. Generators come from the independent factors and coordinate-preserving lifts of the original generators. The nonabelian composition factors are still bounded, since each linear factor has bounded size.

In each flag jump take the direct sum of the labelled subspaces as formal copies, with the addition map onto the jump. Match the direct sum of the kernels of all these maps by subspace transport. This induces exactly the permitted linear actions on the jumps. The model remains faithful there together with the vertex and field actions, since each formal summand injects and subspaces within a jump are distinct.

Choose splittings of the arrow flags and allow arbitrary higher-filtration corrections inside each $D_{ij}$. These form the full strictly triangular kernel for the jump actions on $D$, generated by elementary shears. Together with the field actions on $B/J$ we now have a group and coset of the filtered form above.

Write $B_h=J^h/J^{h+1}$, with $B_0=B/J$. For $h\ge1$ multiplication gives a surjection
$$
                 B_h\otimes_k D\longrightarrow B_{h+1}.
$$
Iterate up to the last nonzero grade, first checking agreement of dimensions. At each step the existing coset on $B_0,D$ already acts on the earlier grades. Match the kernel of the displayed map by filtered subspace transport, and induce the maps on the quotient. This also applies when the two graded multiplications differ, using the current coset representative to pull the target kernel back. There are only polynomially many steps and the tensor products used have polynomial dimension. Every actual comparison with the prescribed labels is retained. We need no assumption that the transported data yet give algebra isomorphisms.

### Restoring the filtered multiplication

Choose splittings of the radical filtrations lifting the coordinate idempotents to the specified $e_i$. Lift all graded maps by these splittings. Allow every strict correction acting identically on the radical grades and fixing the $e_i$. This adds a triangular kernel generated by elementary shears from one grade into later grades, vanishing on the marked idempotents. The new kernel over the retained permutation image is an extension of the old triangular kernel by this one. It is a $p$-group, and a common triangular basis can also be obtained by the augmentation filtration above. Matrices are now on $B$. Lifted generator matrices and the elementary shears generate the indicated preimage.

Finally transport the multiplication vector in $\operatorname{Hom}_k(B\otimes_k B,B)$ by filtered vector transport. The resulting maps are precisely the wanted isomorphisms. Exact multiplication is tested and every possible correction was allowed. The same procedure gives generators and order of the homogeneous subgroup. This proves the lifting theorem, with no enumeration of paths in a presentation of the algebra.

Whenever we obtain the whole normalized group, Section 1 gives generators and order for $H$. The determinant image of its generators generates a subgroup of $(k^\times)^3$. Given one comparison, the possible determinant triples form the corresponding translate of this subgroup, each with multiplicity $|H|$ divided by the image order. Thus the counts and all determinant tests follow by deterministic postprocessing, including special linear comparison.

## 4. Reaching the labels from fewer points

Use any fixed polynomial-time construction of a directed graph on the labels with vertex and arc colors, invariant under normalized comparisons. Allow arbitrarily many colors but at most a fixed $d$ outgoing neighbors of each given color per label. Arbitrary incoming degree is permitted. For this section labels determined uniquely by the vertices and their jump positions can be omitted. To restore them for Section 3, first match the jump metadata on ordered vertex pairs and then lift each permutation to its forced action on the omitted labels. Choose an invariant subset $\Omega$ of labels. Suppose every label is reachable from $\Omega$ together with at most $s$ further labels, where $s$ is fixed and paths of length zero are allowed. Check the condition by trying the polynomial number of choices. One may omit arcs entirely. In particular $\Omega$ can always be the whole label set.

**Projection lemma.** Given the images of $\Omega$, one can find the entire coset of normalized comparisons with those images in deterministic polynomial time, or report emptiness.

Choose one shortest tuple of extra roots on the source, breaking ties deterministically. Try each possible image tuple on the target. For each trial all roots have prescribed images. We give the graph comparison procedure to see why the bounded-factor hypothesis of Section 2 suffices.

Starting with the roots, keep the coset of bijections between the reached sets preserving their induced graphs, colors and the prescribed images. The first coset is trivial if successful. Extend one distance layer at a time. For each reached point list the arcs going to unreached points, grouped by color. Restrict the existing coset to matching the row sizes, using string transport. Create one temporary point per such arc. Over each old bijection allow every matching of arc lists over the corresponding rows and colors. The new kernel is a product of symmetric groups on at most $d$ letters each. Thus we still have groups of bounded nonabelian composition factors. Test equality of the endpoints of temporary points as a binary relation and match the vertex colors at the endpoints. Descending to the resulting classes gives bijections of the new vertices. Test the entire induced colored graph on the enlarged sets by string transport on ordered pairs. This gives exactly the wanted extension coset because every genuine extension supplies all the temporary matchings. Distance layers are intrinsic relative to the prescribed roots. Stop with failure if the reached sets cannot cover both graphs together.

The resulting label coset is of the kind used in Section 2, so apply Section 3. All these tests retain every normalized comparison with the prescribed root images. For fixed images of $\Omega$ the successful trials have the same homogeneous subgroup fixing the extra source tuple as well. If there is at least one success, take one representative and adjoin its inverse times one representative of each successful trial to generators for this subgroup. This gives the full homogeneous group fixing $\Omega$ pointwise. Its order is the subgroup order times the number of successful trials by disjointness. This proves the lemma.

With $\Omega$ empty, both comparison and the complete group calculation are deterministic polynomial-time on the class. One can impose the structural conditions just on the source, since an isomorphic target must satisfy them.

For nonempty $\Omega$ put $G$ equal to the image of $H_0$ on $\Omega$. The lemma supplies a polynomial-time membership test for $G$, including a lift when successful. Apply any unambiguous criterion for recovering a hidden permutation group from membership. In particular [Transitive overgroups](TransitiveOvergroups.md), Section 7, supplies the following two alternatives, each giving a total UP condition.

* $G$ is transitive with $|\Omega|\le c\log(n+2)$ for fixed $c$.
* $G$ is primitive and some nonidentity element moves fewer than $|\Omega|/3$ points.

On the unique successful transcript for the criterion on the source, lift the generators of $G$ and use the projection lemma on the identity for the full kernel. These give $H_0$ and its order. Guess a bijection on $\Omega$ onto its target counterpart, test it by the projection lemma, and require it to be the lexicographically least member of its right coset by $G$. The latter is tested by minimizing successive images using point stabilizers. On positives the possible bijections form a single such coset, so the transcript is unique. No particular lift is guessed. All computations after this test are deterministic, including those for determinant constraints. This proves total UP for the source condition alone and its conjunction with comparison. We make no claim of a general nonisomorphism certificate by this projection argument alone.

## 5. Partial comparisons

Here we work on the entire label set, without a reachability hypothesis. We specify hereditary tests for a bijection of two subsets of the labels. Each test gives an equivalence relation on ordered partial lists, invariant under simultaneous reordering and preserved by simultaneous deletion. Require the induced colors and incidence tables on the two lists to match. One can additionally use any polynomial-time invariant profile with these properties.

### A quotient of the original algebra

The selected vertices are those in the subset. Call a pair of selected vertices complete when all subspace labels on that ordered pair have been selected. This is detected from the partial list and the numbers of labels per jump. Include these numbers in the ordered-pair table from the start.

Take the quotient of $B$ by the ideal generated by the omitted $e_i$ and by the spaces $e_iJe_j$ for incomplete pairs of selected vertices. At the semisimple level precisely the omitted factors disappear. In the arrow space the surviving pairs have exactly their original spaces. Indeed modulo $J^2$ any product passing through an omitted vertex contributes zero to an arrow with selected endpoints, since both sides then have positive radical degree. Multiplication of a removed radical corner by residue elements stays in the same corner. The image of $J$ is the radical of the quotient by nilpotence and semisimplicity of the indicated quotient modulo its image.

Require an isomorphism of these quotients matching the selected vertex idempotents, carrying the inherited flags on the complete pairs and inducing the specified matches on their subspace labels. Section 3 applies with these labels fixed, also to inherited data that have not been recomputed from the quotient. Use the zero algebra if no vertices remain. This is an equivalence test by composition. Further deletions give further canonical quotients by the corresponding idempotents and radical corners, so the test is hereditary. At full selection this test alone, with the incidence conditions, is exact.

### A subalgebra using partially selected jumps

A second test can already use chosen subspaces in incomplete pairs. It takes place in a weighted associated graded algebra. In this construction only, replace $B$ by
$$
                   B^\flat=\bigoplus_i k e_i+J ,
$$
so the flags need only be stable under the coordinate idempotents. Take an invariant integer $m\ge1$ at least as large as the longest flag, using the same value on both sides by requiring this number to agree at every nonempty level. Take the maximum of one and the actual longest length, for example. Give successive jumps in each decreasing flag weights $m,m+1,\dots$ less than $2m$, in order. For $m\le t<2m$ let $F_t\subseteq J$ be the preimage of the sum of the tails of weights at least $t$ in the arrow spaces. In particular $F_m=J$.

Put $W_0=B^\flat$. For $u>0$ let $W_u$ be the span of the products $F_{t_1}\cdots F_{t_a}$ with $\sum t_i\ge u$. Each $F_t$ is an ideal of $B^\flat$ because it contains $J^2$ and is stable under the coordinate idempotents. Thus this defines a multiplicative descending filtration. The spaces can be found by successive subspace products and sums, without listing words. For example the span of products of exact weight $u$ is obtained by appending each possible final weight $t$ to the span of weight $u-t$, starting at weight zero with $B^\flat$. Stop at twice $m$ times the nilpotence index of $J$, then take tail sums. Since all weights are at least $m$,
$$
       W_t=F_t\quad(m\le t<2m),\qquad W_{2m}=J^2 .
$$
The last equality uses $F_mF_m=J^2$. Consequently the jump spaces occur canonically, with their endpoint projections, in the indicated grades of $\operatorname{gr}_W(B^\flat)$.

In that graded algebra take the possibly nonunital subalgebra generated by the selected $e_i$ and the selected labelled subspaces. Require an algebra isomorphism carrying the selected idempotents and subspaces as prescribed. This test is hereditary by restriction to the subalgebra generated by fewer entries. It is necessary at full size because normalized comparisons preserve the original flags and yield graded maps.

The test is polynomial. Start with the formal direct sum of the selected generators, meaning one line with specified vector for each idempotent and one copy of each selected subspace. Allow all invertible linear matches on the subspaces. The group is a product of bounded groups with an explicit permutation representation. Match the kernel of the addition map as in Section 3 to induce a map on the span $V_1$. With $V_a$ already matched, match the kernel of
$$
         V_a\oplus(V_a\otimes V_1)\longrightarrow V_{a+1}=V_a+V_a V_1,
        \qquad (v,w)\longmapsto v+\operatorname{mult}(w).
$$
Keep the stabilizer on the original formal generators and use its induced action on every later space. The dimensions increase until stabilization in polynomially many steps. Process also the first step with $V_{a+1}=V_a$. The resulting maps then respect right multiplication by each generator. This implies multiplicativity by induction on word length and linearity. Conversely all desired maps survive every step. At no stage is there a need to enumerate the nonzero elements of a large jump.

### Width and unambiguity

Use the [incidence theorem for partial comparisons](PartialIsomorphismTables.md), with any fixed ordered grouping of colors into stages determined by the common color sizes. The root is the empty match. At level $j>0$ take all partial bijections of size $j$ passing the tests and having on each side all labels of earlier stages and any subset of the current stage. Write $G_T$ for the true permutation image of $H_0$ on the entire label set. Let $w_j(T,T')$ count the orbits of these partial maps under independent source and target groups $G_T,G_{T'}$. Use
$$
                       w(T)=\max_j w_j(T,T).
$$
For each fixed polynomial $p$ the source condition of successful label construction and $w(T)\le p(n)$ lies in UP. Its conjunction with tensor comparison, including determinant tests, also lies in UP. With the condition on both sides, nonisomorphism is in UP.

Here are details of the application. A child adds one matched pair, with polynomially many choices to check. The number of parents of a nonroot state is the number of matched pairs in its last occupied stage by heredity. Guess a canonically encoded permutation subgroup $G_*\le G_T$, testing each generator by Section 3 with the labels prescribed. Use the incidence theorem with $G_*\times G_*$ and require one orbit at the final level of the self-comparison. This forces $G_*=G_T$, since the orbit of the full identity there is $G_*$ and the full states are exactly $G_T$. The genuine group has a unique table precisely under the bound. The incidence theorem uses forced subgroup encodings and transporters with no choices of algebra lifts. The kernel and generator lifts then come from Section 3. Guessing a least label bijection for the input pair and testing by Section 3 gives the positive assertion just as in Section 4.

For negatives certify both self-tables. After checking dimensions and basic colors, apply the incidence theorem also to the cross table and require no final states. The width fits by
$$
       w_j(T,T')^2\le w_j(T,T) w_j(T',T').
$$
Indeed take the ordered lists for the permitted supports on each side modulo their own groups. Classify lists by the equivalence from our partial tests. For each permutation of the $j$ positions and each equivalence class, count the fixed lists of that class on each side. By orbit counting $w_j(T,T')$ is the inner product of these counts divided by $j!$, since simultaneous reordering of matched lists precisely forgets their ordering. Cauchy–Schwarz gives the inequality. The equivalence classes are used only in this proof, and their names never have to be found.

## 6. A graph equivalence through sparse relations

Suppose all $f_i=1$, so $B^\flat=B$. Retain the structural conditions of Section 2 and use the weighted algebra $L=\operatorname{gr}_W(B)$ of Section 5. Impose three further tests, with fixed polynomial $p_0$ and fixed integer $s\ge2$.

1. The filtration splits as an algebra with the marked idempotents. Precisely, there is a filtered algebra isomorphism $B\to L$ preserving the $e_i$ and inducing the identity on the associated graded algebra, using the obvious grading of $L$.
2. In $L$ take the set of all nonzero vectors of the labelled subspaces and the $e_i$. Close it under multiplication and scalar multiplication, including zero. The resulting set $\mathcal M$ has size at most $p_0(n)$.
3. In the linear map with one formal basis vector for each member of $\mathcal M$ and its indicated image in $L$, the kernel is spanned by relations of support at most $s$.

The first test is a single triangular multiplication transport. Start with a vector-space splitting fixing the indicated idempotents, and use all strictly raising corrections to the identity which fix those idempotents, as in Section 3. The second test uses closure with an immediate stop on exceeding the bound. The last uses a list of all the indicated short relations and a dimension test. These tests are invariant because normalized comparisons preserve the whole weighted construction.

The set $\mathcal M$ spans $L$. Indeed the positive weight spaces are spanned modulo higher weights by products of the indicated arrow jumps. In a product of exact total weight one may replace any factor by another lift of its jump class without changing that grade. The degree-zero space has the displayed idempotent basis. Consequently the second test uses all multiplicative information on a spanning set, even at very large radical length.

Encode the labels with all incidence and color data, the elements of $\mathcal M$, the distinguished element for each vertex, membership in each labelled subspace, the multiplication table and all relations of support at most $s$ with their field coefficients in order. These are polynomial-size finite relations. Include the zero point as distinguished. Usual tuple vertices and position markers reduce isomorphism of such structures to graph isomorphism. To be explicit, use distinct colors for object types, tuple relations and positions, with a separate position vertex for each entry of each tuple linking it to the tuple vertex and its value. To erase colors in a pair, number the colors jointly and append $c+2$ private degree-one neighbors at every vertex of color $c$. The original vertices are exactly the nonleaves.

Any normalized comparison gives such a matching by passage to the associated graded algebra. Conversely a matching induces a linear bijection on the spans, since the short relations generate the full kernels on both sides. The table then gives multiplicativity by bilinearity, and the idempotents and colors are respected. The splittings give an isomorphism of $B$ with its counterpart, enough for ordinary comparison. This proves the reduction to GI, including a deterministic failure test outside the stated class.

For the reverse direction take a nonempty finite simple graph $D_0$ and its path algebra $R$ on the directed graph with both orientations of every edge, modulo all paths of length two. Thus there is a basis of vertex idempotents and oriented edges, with the usual endpoint multiplications and all products of edges zero. Use the concise tensor of multiplication in $R$.

For multiplication in any unital algebra $R$, one has $C=\operatorname{UT}_3(R)$, the algebra of upper triangular matrices over $R$. Indeed the first paired identity forces left multiplication on both slots, the middle forces right and left multiplication by a common element, and the last forces right multiplication. This follows by substituting the identity in the equations of Section 1. For the graph algebra the triangular algebra is already basic, with three copies of the vertex set. The arrows within each copy are the given oriented edges, and between successive copies are just the matching arrows at each vertex. This follows either by multiplying corners or by grading by path length plus distance above the diagonal. Every basis monomial of positive total degree is a product of that many degree-one monomials, so the grading gives precisely the radical filtration.

Take the one-step flags and use a single subspace for each nonzero jump. These are one-dimensional and the weights can all be one. Test 1 holds by the grading, and the multiplicative set consists just of nonzero scalar multiples of basis elements and zero. Its relations are generated by those of support at most two. Thus a fixed linear size cutoff sufficiently large for the field suffices. The first copy of the vertices recovers the graph by its arrows and every graph isomorphism gives a tensor comparison. Any different complete system of primitive idempotents is related by the normalization in Section 1. Empty graphs can be handled separately. This proves GI equivalence for the stated choices of rules and cutoffs.

## 7. Examples and limit

**Long radicals with unbounded arrow spaces.** For $r\ge2$ use the multiplication tensor of
$$
     R=k[x_1,\ldots,x_r]/(x_i x_j\ (i\ne j),\ x_i^{i+1}\ (1\le i\le r)).
$$
The associated basic algebra is $\operatorname{UT}_3(R)$ with just three vertices. At each vertex there are $r$ independent loops in the arrow space, represented by $x_i$. Between successive vertices the arrow space is one-dimensional, represented by the matrix unit. Grade by polynomial degree plus distance above the diagonal. Again every basis monomial is a product of degree-one elements and idempotents, so the radical grades agree with these degrees.

At vertex $u\in\{1,2,3\}$ the loop $x_i$ on the left has a nonzero product with the grade of degree $a\ge1$ precisely when $a\le i-1+3-u$. Indeed a surviving right monomial must have polynomial part $1$ or a power of $x_i$ of exponent at most $i-1$, and distance at most $3-u$. All total degrees in the indicated interval occur. Distinct loop variables cannot cancel a surviving product, by independence of the monomials. Thus the annihilator flags of Section 2 have jumps of dimension one. Use one subspace label per jump. Even though the radical length grows and the dimensions of the arrow spaces grow, the labels are fixed individually by their incidences and colors. Section 3 gives deterministic comparison, group and counts. This example also satisfies the sparse tests for these flags. The ordering of loop variables by annihilator threshold is the same at all three vertices. Thus giving each variable its jump weight at every vertex and each adjacent matrix unit its weight gives a grading. The nonzero products are scalar multiples of basis monomials, and their weights add. The relations used to move variables between vertices are homogeneous.

**A large projection.** In Section 6 take the complete graph with $l\ge7$ vertices. The image on the first copy of the vertices is $S_l$, primitive of motion two. The other vertex copies are reached along the matching arrows, and all subspace labels are determined by endpoint pairs. For using Section 4, use the observation that they may be omitted when there is just one per jump. The matching arrows alone give the required bounded reachability on vertices. Thus the projection criterion applies. No bounded number of roots alone gives bounded reachability on these vertices by invariant arcs of bounded outdegree per color for all $l$. Indeed at any reached index the stabilizer of that index permutes all other indices transitively.

**A limitation.** For $V=k^l$, $l\ge3$, take $T(x,y)=x\wedge y$ onto $\bigwedge^2 V$. It is concise. The first paired identity forces $ax\wedge x=0$, hence $a$ is scalar. The last is similar. The middle identity forces the two endomorphisms to be diagonal in a fixed basis, by testing $x=e_i$, $y=e_j$ and comparing coefficients involving a third index. The two diagonals must then have equal entries across distinct indices, so both are the same scalar. Thus the three diagonal algebras are just $k$. The first adjacent arrow space is $V$, and normalized automorphisms induce all of $\operatorname{GL}(V)$ on it by simultaneous action on both inputs. There is no nontrivial invariant flag. Every nonempty invariant collection of nonzero subspaces of dimension at most $b$ contains all subspaces of at least one dimension $h$ between $1$ and $b$. For $l>b$ there are at least $q^{h(l-h)}$ such spaces by taking graphs of linear maps from a fixed $h$-space into a complement. This exceeds every polynomial in the dense input length for large $l$. Thus existence of the labels above cannot be inferred just from conciseness and scalar adjoint rings. The unrestricted TI and GI questions remain open in this argument.

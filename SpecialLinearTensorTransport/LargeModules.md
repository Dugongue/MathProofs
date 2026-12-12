# Two unrestricted modules and small quotient actions

Fix $k=\mathbb F_q$. Use ordinary three-tensor isomorphism (TI) decision queries over $k$. The first result concerns **raw tensors**, with no given flags. The second permits extra subgroup and affine constraints on quotient maps without requiring those constraints to be expressible as ordinary TI instances. Both are written sufficient results for the determinant problem of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 1. Selecting summands of a matrix tuple

Write $T:X\times Y\to Z$ and use comparisons
$$
                   T'(f x,g y)=h T(x,y).
$$
Use the following calculation on the source. The tuple has intertwiner algebra
$$
 R=\{(b,c)\in\operatorname{End}Y\times\operatorname{End}Z:
               T(x,b y)=c T(x,y)\text{ for all }x,y\}.
$$
Its unit group is precisely the kernel of the projection of source automorphisms to $f$. Fix a threshold $d\ge1$. In each simple matrix factor of $R/\operatorname{rad}R$, take one rank-one diagonal matrix unit and lift the selected units to orthogonal idempotents of $R$. Use a semisimple complement. For $e_i=(e_{iY},e_{iZ})$ put
$$
       B_i=e_{iY}Y,\qquad D_i=e_{iZ}Z .
$$
Keep the indices $i$ with $\dim B_i\le d$. Write $I$ for this index set. The restricted maps $T_i:X\times B_i\to D_i$ exist by the intertwiner equations.

Compute the unital algebra
$$
 E=\{a\in\operatorname{End}X\mid\exists (c_i\in\operatorname{End}D_i)_{i\in I},
                  \quad T_i(a x,y)=c_i T_i(x,y)\ \forall i,x,y\}.
 \tag{1}
$$
Here and below the variables of $T_i$ range over $X,B_i$. Put $c$ equal to the largest dimension over $k$ of a simple constituent of $X$ as an $E$-module, using zero for a zero space. One may take the full matrix algebra in (1) when $I$ is empty.

**Theorem 1.** A deterministic calculation with ordinary TI decisions gives one comparison and generators of the full source automorphism group, or decides nonexistence, in
$$
                  q^{O(\max\{d,c\})}\operatorname{poly}(N)
 \tag{2}
$$
for dense input length $N$. It also gives the exact counts and a witness for each attainable simultaneous determinant triple. In particular it is polynomial for $d,c=O(\log_q N)$ regardless of the dimensions or number of the unused summands. The criterion can be tried in all orientations and at all thresholds.

This result uses only standard finite-algebra and module algorithms and the TI oracle. The singly exponential affine transporter theorem of Qiao and Zhang is used separately in Section 4.

### 1.1. Why primitive idempotents may be chosen independently of the comparison

The algebra is found by linear equations. Use the fixed-characteristic decomposition, complement, unit generators and module isomorphism algorithms summarized in [Qiao and Zhang, Lemma 3.2](https://group-iso.github.io/main.pdf#page=26). See also [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) and [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). The order of a unit group is the size of the radical times the product of the general linear group orders on the quotient. For (1), decompose the layers of the radical of $E$ acting on $X$ and use matrix units on the multiplicity spaces as in [GroupRoute, Section 2](GroupRoute.md). This gives a composition flag of width $c$ preserved by $E^\times$.

A comparison conjugates $R$ to $R'$ by $(g,h)$ and induces a bijection of the simple factors. The image of a chosen idempotent can be different from the idempotent chosen independently on the target. However **any simultaneous matching of distinct factors** realized by a comparison can be realized with the chosen idempotents matched exactly, by changing the comparison by a target unit in $R'^\times$. First align the rank-one idempotents modulo the radical by conjugation in each matched matrix factor. Lift the conjugating element to a unit. The resulting two orthogonal families have identical residues. Complete each by the complementary idempotent so the sums are one, writing the families as $u_i,v_i$ with the same residues. The element $\sum_i v_i u_i$ has residue one and intertwines each $u_i$ with $v_i$, so is a conjugating unit. This proves the claim including for partial matchings. In particular the ranks defining $I$ agree under every factor match and (1) is independent of the lifted choices, since a correcting unit fixes $X$.

Consequently testing a prescribed partial factor matching is an ordinary TI test. Include the original tensor and the chosen idempotents as marked endomorphisms of $Y,Z$ with the specified target images. All the additional tests below involve only inclusions, quotient maps, marked vectors and linear operators. A polynomial list of these fits into one TI query by packing occurrence slots on direct sums with a pinned coordinate algebra and linking slots to their vertices by identity maps, as in [Classical, Section 2](Classical.md) and [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4).

### 1.2. Completing a comparison

Having found a feasible partial factor matching, complete the factor matching on $I$ by trying all remaining images one at a time with feasibility queries. From now on require the chosen idempotents to match exactly. Fix the maps $\gamma_i:B_i\to B'_{j(i)}$ by pinning the successive images of a basis of each $B_i$. Each step costs at most $q^d$ choices. Keep one feasible path.

Next solve the restricted equations
$$
           T'_{j(i)}(f_0 x,\gamma_i y)=h_i T_i(x,y)
                 \qquad (i\in I)
 \tag{3}
$$
for invertible $f_0$ and $h_i$. This is ordinary module isomorphism for a diagram of arrows from $X$ to the $D_i$, one arrow per basis element of $B_i$. In coordinates use the direct sum of the vertices with its vertex projections and arrow blocks. Any solution suffices. A full feasible comparison gives such a solution. All possible $X$ maps of full comparisons extending these pins are in $f_0 E^\times$. Indeed removing the solution of (3) shows that the resulting map on $X$ belongs to (1) and is invertible. Its inverse also belongs to the algebra by Cayley–Hamilton. Equality with the entire translate is unnecessary.

Use the composition flag on $X$ from Section 1.1 and its image under $f_0$. Pin the graded maps one vector at a time with at most $q^c$ choices per step. All remaining full comparisons already carry the source flag to the indicated target flag. In adapted bases chosen to agree with the pinned graded maps the unknown matrix is now upper unitriangular. Pin its entries by the quotient tests of [Heavy, Section 4](Heavy.md). Explicitly, the image of column $j$ is known modulo the first $j-1$ coordinate vectors. Test the $q$ possible lifts modulo the first $j-2$, continuing down to the full image. Each coordinate prefix corresponds under every remaining comparison. This completes $f$.

With $f$ fixed, solve for $(g,h)$ by module isomorphism on the matrix tuple indexed by a basis of $X$. Include all prescribed idempotent maps as extra arrows and the pins on the $B_i$ by an extra vertex with fixed map. Equivalently split off the chosen idempotents. On their joint complement solve ordinary matrix tuple equivalence. On each chosen summand the prescribed $\gamma_i$ forces $h_i$ on the span of $T_i(X,B_i)$, and the map on a complement can be any invertible extension. The second description avoids any pinning in module isomorphism. It works also for zero spaces. Thus each feasible partial matching has an actual completion within (2).

## 2. Recovering generators and counts

Let $\Gamma$ be the full source group, $\Gamma_I$ its subgroup fixing the chosen simple factor indices individually, and $\Gamma_e$ its subgroup fixing all chosen idempotents. Section 1.1 gives
$$
         \Gamma_I=R^\times\Gamma_e,\qquad
         R^\times\cap\Gamma_e=C_R(\{e_i:i\in I\})^\times.
 \tag{4}
$$
All units here act with $f=1$. Compute both unit groups by the algebra calculation. To determine $[\Gamma:\Gamma_I]$, at each successive factor index count the attainable images under the stabilizer of all earlier indices. Use the partial matching test of Section 1.1, keeping one actual completed representative per attainable image by Section 1.2. The product of those counts is the index. These representatives and $\Gamma_I$ generate $\Gamma$ by successive coset decomposition.

For $\Gamma_e$ use the same procedure on the basis images in the $B_i$, then on the graded maps on $X$, and finally on the unitriangular column images. For self-comparisons take the identity path as the chain of stabilizers. In particular when all $B_i$ are fixed pointwise, take $f_0=1$ in (3). At a column step the earlier prescribed partial image is in a coarser quotient. The next mark is a vector in its next finer quotient, which carries the action of the current subgroup. Thus the counted images really are orbits. For a nonidentity choice of a mark, complete the rest of that path by feasibility and the terminal linear calculation. Once $f$ is identity and all $B_i$ are fixed pointwise, the terminal group order and generators follow from the direct sum in Section 1.2. Use the units of the complementary tuple's intertwiner algebra. On each $D_i$ use the pointwise stabilizer of $T_i(X,B_i)$, generated by shears from its complement and a general linear group on that complement. These factors are independent.

Multiplying orbit sizes gives $|\Gamma_e|$, and the returned representatives and terminal generators generate it. Equation (4) now gives the remaining factor in the order calculation,
$$
           |\Gamma_I|=|R^\times|\,|\Gamma_e|/
                 |C_R(\{e_i:i\in I\})^\times|.
$$
A single cross completion and the generators of $\Gamma$ suffice for all requested determinant data. Close the simultaneous determinant triples under multiplication in $(k^\times)^3$, retaining a representative product for each, and translate by the cross comparison. Every attained triple has count $|\Gamma|$ divided by the determinant image size. This proves Theorem 1.

## 3. A large irreducible label and arbitrary further summands

Let $U$ have dimension $d$, take $1\le m<d$, and put $X=\bigwedge^m U$. In completely unknown independent bases, allow a tensor obtained by direct sum **only on the other two modes** from
$$
  T(x,(y,v))=\big(\iota_y x,\ S(x,v)\big),\qquad
  y\in U^*,\quad \iota_y x\in\bigwedge^{m-1}U ,
 \tag{5}
$$
where $S:X\times Y_1\to Z_1$ is arbitrary. Here $\iota_y$ is contraction. No identification of the exterior power is required by the algorithm.

The first summand defines a primitive idempotent of $R$. Indeed an endomorphism of the summand has maps $b,c$ satisfying $c\iota_y x=\iota_{b y}x$. For each nonzero $y$, taking wedges in $\ker y$ shows $by$ is proportional to $y$. Otherwise a basis of $\ker y$ can be chosen with one vector having nonzero evaluation under $by$ and the others killed by it. Wedge that vector with $m-1$ of the others. Thus $b$ is scalar by considering sums, and $c$ is the same scalar since contractions span. The corner algebra is $k$. The idempotent has nonzero residue by nilpotence and its residual corner is a quotient of $k$, hence is $k$. It therefore lies over a rank-one idempotent in one matrix factor. Its chosen representative in Section 1 has the same property by conjugacy.

For that summand the algebra in (1) consists of scalars. Any possible $a$ preserves $\ker\iota_y$ for every $y$. Intersect these kernels for the dual coordinate vectors outside a fixed $m$-subset. The result is its coordinate wedge line. Thus $a$ is diagonal on the coordinate wedges. The same argument in every basis shows that replacing one wedge vector by its sum with a vector outside the subset forces equality of the two adjacent diagonal values. Single exchanges connect all $m$-subsets. Hence $c=1$ as the width in Theorem 1, even after adding every other selected condition.

For $m=\lfloor d/2\rfloor$, $d=O(\log N)$ since $\binom{d}{m}\ge 2^d/(d+1)$. Thus (5) has polynomial-time search and counting with ordinary TI decisions. The label can have no proper nonzero invariant subspace under the actual source group. For example take $S(x,v)=x\otimes v$. Every $u\in\mathrm{GL}(U)$ acts by $\bigwedge^m u$ on $X$ and extends on both summands by functoriality. This exterior action is irreducible over $k$. Indeed the difference between the action of an elementary addition and identity replaces one specified index by another on wedges where this is possible, and kills the others. Composing with the reverse replacement gives the diagonal test for presence of the first index and absence of the second. Products give every coordinate projection and permutations connect all the coordinates. This explains why passing through a summand of another mode can matter even when all ranks are unbounded.

## 4. Prescribing a generated group on quotient maps

Here is a second use of small actions when two arbitrarily large modules remain. This result allows explicit constraints on the comparison group beyond the original tensor equations.

Use the setup of [Diagrams, Section 1](Diagrams.md). At each vertex there is a subspace $W_i\subseteq V_i$ and a quotient $U_i=V_i/W_i$. Linear arrows carry the given subspaces into one another. A scalar form must vanish whenever any three argument positions take inputs in the corresponding $W$ spaces, with all other inputs arbitrary. The forms have bounded order and occurrences may repeat. The analogous data are specified on the target. All comparison maps must respect the subspaces. In a pencil with unrestricted $Y,Z$ one can take $W_X=0$, $W_Y=Y$, $W_Z=Z$ in trilinear notation. Thus there is no rank restriction on the matrices.

Give corresponding flags on the quotients $U_i$ of widths at most $b$. Their alignment is required in the underlying comparison, or follows intrinsically. Select a constant number of vertex determinants. Define the **record** of a comparison to be all its quotient maps and these determinant scalars. Regard the scalars as maps of one-dimensional spaces in the input bases. Records compose multiplicatively.

**Theorem 2.** In deterministic $q^{O(b)}\operatorname{poly}(N)$ time with ordinary TI decisions one can compute the empty answer or a full coset of records by a representative and generators, actual lifts of these to comparisons, and the common number of comparisons per record. Allow an additional constraint that the record belongs to $aH$ for a given alignment $a$ and a group $H$ specified by generators on the record spaces. Moreover the element of $H$ in that expression may be required to transport one specified point to another under an affine action on a subquotient of a direct sum of degree-at-most-three tensors on these spaces and duals, as in [GroupRoute](GroupRoute.md). If the representations of $H$ on the record spaces have composition widths at most $b$, the same bound holds for these extra tests using [Qiao and Zhang, Theorem 8.10](https://group-iso.github.io/main.pdf#page=96). Independently of that theorem the bound with extra tests is $q^{O(b^2)}\operatorname{poly}(N)$. These tests yield exact counts and witnesses for each attainable determinant tuple. Neither the group $H$ nor its alignment needs to preserve the underlying quotient flags.

The statement uses only explicitly given representations on the record spaces, with the direct sum faithful. The affine actions may use the underlying prime-field spaces. Standard $k$-tensor products can also be expressed as prime-field tensor products modulo their balancing relations. A $k$-dual identifies with the prime-field dual using the field trace.

### 4.1. Recovering records before imposing any extra group

Use ordinary TI decisions on the underlying diagrams alone. Pin their quotient flags and determine the graded maps and column lifts by the tests of Section 1.2. Feasibility with these pins is ordinary TI by the packing argument there and the bounded-order reduction of [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). Use [Diagrams, Section 1](Diagrams.md) once all quotient maps are prescribed. It gives witnesses and counts by determinants without further oracle queries. In particular one may realize any feasible completion of any partial choice. Use one cross completion, and on the source self problem run a stabilizer chain through all graded and unitriangular entries as in Section 2.

Write $\Gamma$ for the underlying source group. Orbit sizes times the terminal order give $|\Gamma|$. Record the images of every chosen representative of a next image, plus the records of the terminal group where all quotient maps are identity. For the latter it suffices to take one actual lift per determinant tuple. These data generate the entire record image $K$ of $\Gamma$ by successive coset decomposition. They include a lift for each generator. The cross record set is $g_0 K$ for our cross record $g_0$. The common fiber size is $|\Gamma|/|K|$, with $|K|$ computed by the flag algorithm of [GroupRoute, Section 2](GroupRoute.md). The checks done so far do not require representing a generated subgroup as an ordinary TI gadget.

### 4.2. Intersecting records with the extra constraints

Use the direct product group $K\times H$ on two copies of the record spaces. Seek $(u,h)$ with
$$
                     u h^{-1}=g_0^{-1}a.
 \tag{6}
$$
This is point transport from the tuple of identity maps to the displayed tuple, by the degree-two action $D\mapsto uDh^{-1}$ on Hom spaces between the two copies. The different flags used on the two copies create no issue. Add the prescribed affine point transport for $h$ by direct sum, letting $K$ act trivially there. The total action is on a subquotient of a tensor module of degree at most three. Use [GroupRoute, Sections 2–3](GroupRoute.md). Its parameter is at most $b[k: \mathbb F_p]$ by restricting the flags to the prime field and using composition flags on the second copy. It gives emptiness or a complete transporter with straight-line programs and its order.

Every successful pair gives one allowed record $g_0u=ah$. Both coordinates of the pair are uniquely determined by the record. The stabilizer of the starting tuple projects injectively to $K$ by the identity-map condition. Thus the projected transporter gives exactly the allowed records and their number. Evaluate every word for its $K$ coordinate on the stored comparison lifts, using identity on second-copy generators. This gives the required lifts after multiplying by the cross comparison. Multiply the record count by the common fiber size from Section 4.1. The number for each attained determinant tuple follows by dividing by the determinant image size of the projected stabilizer. Keep actual products of lifts in this constant-size determinant group to give the witnesses.

This proves Theorem 2. The unrestricted large modules occur only in ordinary TI queries and in the fixed-quotient diagram calculation. The exponential factor in the matrix-group calculation depends on the small widths alone.

### 4.3. Quotient maps determined by smaller maps

In Section 4.1 it suffices to record some of the quotient spaces if the maps on the rest are uniquely and efficiently determined by the recorded maps in every feasible comparison. The additional constraints in Section 4.2 then apply on the recorded spaces. The terminal solver receives all quotient maps after reconstruction. All earlier pins are still forced by those maps, and the orbit and fiber calculations are unchanged.

For example one can include exterior powers as vertices, using the multiplication arrows $U\otimes\bigwedge^{j-1}U\to\bigwedge^j U$. Express each arrow by its scalar trilinear pairing with a separate dual vertex, tied by the evaluation pairing. Take zero distinguished subspace at all these vertices. The multiplication maps span their targets, hence force the exterior-power actions inductively. A last trilinear form on $\bigwedge^m U$ and two unrestricted spaces now permits an arbitrary generated coset condition on $U$ at cost $q^{O(\dim U)}\operatorname{poly}(N)$ with the affine theorem. The intermediate exterior powers are counted in the input. This application involves control by an action of potentially unbounded polynomial degree, while the matrix-group call uses only the original $U$ action.

The hypotheses in the two theorems are substantive. A tuple with only one indecomposable summand and no small controlling quotients can still require a full-dimensional search. The unrestricted polynomial reduction remains open.

# Degree two in hidden tensor supports

**Theorem.** Fix $k=\mathbb F_q$. Suppose some unknown bases of the three distinct named modes of a trilinear form have each basis index in at most **two** nonzero entries. Comparison with an arbitrary target, exact counts and witnesses for each simultaneous determinant triple are deterministic polynomial-time problems without an oracle. No unique-entry assumption is needed.

The proof uses [Sparse](Sparse.md), including its low-rank lists and its bounded-degree graph algorithm. An obstruction to applying that algorithm directly comes from long paths of cancellations. We recognize large families of interchangeable summands by linear equations and retain only eight per family. The proof that this bounds all remaining cancellation lengths uses the unknown bases. Each algorithmic step itself uses only the given entries.

## 1. Isolated pairs and their coefficient relations

Pass to concise quotients as in [Sparse, Section 2](Sparse.md). Use the indecomposable spanning lists of that section at rank bound two, and let $\mathcal P_X,\mathcal P_Y,\mathcal P_Z$ be the corresponding sets of lines, identifying nonzero scalar multiples. They are intrinsic. Every nonzero argument of rank at most two is a sum of at most two vectors on these lines by the rank-additive decomposition. In particular this holds for every hidden basis vector.

We describe the construction with $X$ as the coefficient mode and use its two cyclic variants. On $\mathcal P_Y,\mathcal P_Z$ make a bipartite graph by joining lines when $T(-,y,z)\ne0$ for nonzero representatives. Call a component consisting of a single edge an isolated pair and index these by $I_X$. Choose representatives $y_i,z_i$ and put $a_i=T(-,y_i,z_i)\in X^*$. There are direct decompositions
$$
 Y=Y_0\oplus\bigoplus_{i\in I_X} k y_i,\qquad
 Z=Z_0\oplus\bigoplus_{i\in I_X} k z_i ,
$$
where $Y_0,Z_0$ are the spans of all remaining lines of the respective lists. Indeed contraction at $z_i$ separates $y_i$ from every other listed line, and conversely. Denote the associated coordinate functionals by $\beta_i,\gamma_i$. Thus the tensor is the sum of
$$
             \sum_{i\in I_X} a_i(x)\beta_i(y)\gamma_i(z)
$$
and a tensor on $X,Y_0,Z_0$ using the indicated projections. This also proves that the listed lines of every isolated pair have contraction rank one.

Write $C_X$ for the span of $T(-,Y_0,Z_0)$ and compute the relation space
$$
 K_X=\{(b_i)\in k^{I_X}:\ \sum_i b_i a_i\in C_X\}.
$$
The restrictions to $K_X$ of the coordinate functionals $b\mapsto b_i$ are called columns. Partition the **nonzero** columns into classes of proportional columns. This is intrinsic up to the indexing, since rescaling representatives only rescales columns. In each class rescale the $y_i$ so that the columns are equal. Explicitly if $b_i=\lambda_i b_r$ on all relations for a fixed index $r$ in the class, replace $y_i$ by $\lambda_i y_i$ and recompute with those representatives.

The possible tuples $(a_i(x))_i$ for $x$ annihilating $C_X$ are exactly $K_X^\perp$ by duality. Consequently for distinct $i,j$ in one class there is a unique vector $d_{ij}$ with
$$
                 T(d_{ij},-,-)=\beta_i\gamma_i-\beta_j\gamma_j .
                 \tag{1}
$$
Here $\beta_i\gamma_i$ means their tensor product. Existence follows from equality of the normalized columns, and uniqueness from concision. Conversely there is no vector giving just $\beta_i\gamma_i$ when column $i$ is nonzero.

A isolated pair with nonzero column cannot share a listed line with an isolated pair in another orientation. For example if $y_i$ were in an isolated pair with some line $kx$ of the $X$ list, contraction at $x$ would vanish on every other listed $Y$ line, and contraction at $y_i$ already vanishes on every other listed $Z$ line. Therefore $T(x,-,-)$ would be a nonzero multiple of $\beta_i\gamma_i$, just excluded. The other case is identical.

## 2. Restriction and reconstruction of comparisons

Select all classes of size greater than eight, in all orientations. In each such class choose an arbitrary set of eight retained indices. The rest are called removed. The following operations work with any such choices.

For clarity, the splittings of Section 1 for the selected pairs are compatible across orientations. In a given mode take the isolated lines of all selected pairs using that mode and the span of all the remaining listed lines. These give a direct sum since each isolated line has a coordinate functional vanishing on every other listed line. The coefficient $a_i$ of a selected pair vanishes on every selected isolated line of $X$. Indeed such a line has its own isolated partner in $Y$ or $Z$ distinct from $y_i$ or $z_i$. Similarly (1) has zero coordinates along every selected isolated line of $X$, by evaluating against its isolated partner. Thus the tensor splits into all the selected terms and a tensor on the three complementary spans, and the coefficient of each selected term uses only its complementary span.

Restrict each mode in two ways simultaneously. Set to zero the isolated coordinates of all removed pairs using this mode. Also set to zero all $a_i$ of removed pairs having this mode as coefficient mode. Write $X',Y',Z'$ for the restricted spaces and $T'$ for the restriction. For each selected class fix a retained reference $r$. A complementary basis to $X'$ consists of

* the removed isolated vectors in $X$ from the other two orientations,
* the vectors $d_{ir}$ for the removed indices of the classes with coefficient mode $X$.

Indeed the named constraints evaluate to the coordinate basis on these vectors. Use analogous complements in the other modes. On the restricted spaces each retained pair is still isolated in the displayed tensor splitting and its coefficient remains nonzero by (1) on two retained indices. The tensor $T'$ is concise. Indeed if a vector of $X'$ annihilates the restricted tensor then its coordinates on the retained isolated lines of $X$ vanish. Each can be tested at the retained partner and at $d_{jr}$ for two retained indices, one being the index under test. Its removed isolated coordinates already vanish. Its contraction therefore vanishes on all complementary vectors in the other modes of type (1). It also vanishes against removed isolated vectors there by the removed coefficient conditions or by its own zero isolated coordinates. Hence it annihilates the original tensor, proving the assertion by concision. The same reasoning applies to $Y',Z'$.

Mark the retained isolated lines, their pairing, their partition into the retained sets, and the original sizes of those classes. In comparing two tensors use primes for restriction on each and a tilde for the target. A marked comparison matches classes in the same orientation and of the same original size. It sends the retained representatives $y_i,z_i$ to $u_i\tilde y_{\pi i},v_i\tilde z_{\pi i}$ for nonzero scalars and a prescribed-by-the-map bijection $\pi$ on retained pairs. It necessarily transports the coordinate functionals with the same respective scalars in the pullback convention
$$
 \tilde\beta_{\pi i}\circ g=u_i\beta_i,\qquad
 \tilde\gamma_{\pi i}\circ h=v_i\gamma_i .
$$
Indeed contracting at the retained partner gives a nonzero rank-one matrix whose kernel on the relevant mode is exactly that coordinate hyperplane. The comparison on the coefficient mode therefore satisfies
$$
              \tilde a_{\pi i}\circ f=(u_i v_i)^{-1}a_i
$$
on $X'$.

Within one retained set the numbers $c_i=(u_i v_i)^{-1}$ are all equal. To see this, take $d_{ij}$ for two retained indices. Its image under the marked comparison contracts in the restricted tensor to the scaled difference at $\pi i,\pi j$. It gives exactly the same two terms in the full target: its removed coefficients vanish, it has no removed isolated coordinates, and all of its retained isolated coordinates in the two other orientations vanish by the transported coordinate functionals. Thus the tuple supported on $\pi i,\pi j$ with entries $c_i,-c_j$ annihilates the full target relation space. The two target columns are equal and nonzero, proving $c_i=c_j$. Denote the common value by $c$ for this class.

Extend $\pi$ by any bijection of the removed sets of these two classes. For each removed pair choose any $u_i\ne0$ and put $v_i=c^{-1}u_i^{-1}$. Extend the isolated lines by the displayed scaling rule and send
$$
                 d_{ir}\longmapsto c\,\tilde d_{\pi i,\pi r}.
$$
The target reference here can be any retained index by (1). These formulas give invertible maps on the complementary bases and preserve the full tensor. Indeed the isolated-coordinate formulas and coefficient equations now hold on the entire spaces by (1). After the selected summands are subtracted, the residual tensor vanishes on every complementary basis vector used for the extension in any mode, again by (1) and isolation. Thus the residual comparison holds by restriction.

Conversely any full comparison respecting the retained subsets restricts to such a marked comparison, and its action on each complementary vector is forced by (1) after choosing the removed bijections and scalars. Every marked comparison therefore has exactly
$$
             \prod_C (m_C-8)!\,(q-1)^{m_C-8}               \tag{2}
$$
extensions respecting the retained sets, with the product over selected classes of original size $m_C$.

## 3. All choices of representatives and all determinants

Arbitrary permutations within any one selected class are realized by actual automorphisms. Permute both isolated lists using the normalized representatives. On the coefficient space actualize the same permutation of the coefficient values and fix the remaining tensor terms. In formulas, for a permutation $\pi$ and a fixed class index $r$, send
$$
       x\longmapsto x+\sum_{i\ne r}
                 \big(a_{\pi^{-1}i}(x)-a_i(x)\big)d_{ir}.
$$
The sum is over the other class indices. The coordinate at $r$ is correct since the differences sum to zero. Equation (1) proves preservation of all other terms, and the inverse uses $\pi^{-1}$. This automorphism fixes the isolated representatives of all other selected classes and their splittings, by Section 2. Thus any two choices of retained sets yield isomorphic marked restrictions.

In particular an arbitrary comparison can be brought to one respecting retained sets by composing with target permutations. For source automorphisms the subgroup respecting the retained sets has index $\prod_C\binom{m_C}{8}$, since all choices are obtained and these are exactly the translates of the family of retained subsets. Its order is the order of the marked restricted group times (2). Lift generators of the marked group by Section 2. Adjoin permutations of removed sets with retained indices fixed, and all reciprocal scalings on single removed isolated pairs. These generate the kernel of restriction, so together generate the subgroup respecting retained sets. Adjoin transpositions within the full selected classes to obtain the whole source group.

One marked cross comparison extends if it exists. The size of the full cross transporter then equals the source group order. Compute the source determinant image from the generators, retaining matrix witnesses while closing under products in $(k^\times)^3$. Translate by the cross comparison. All attained tuples have equal counts. These steps account also for transformations which move the retained subsets.

## 4. Why only bounded paths remain

We now use the hidden concise bases in the proof. For the coefficient mode $X$, view every position in the hidden $Y$-by-$Z$ matrix as a linear form on $X$. A nonzero position is either a nonzero scalar multiple of one coordinate, called a single position, or
$$
                         a x_i+b x_j,\qquad a b\ne0,\quad i\ne j .
$$
Call the latter a double position. Its row and its column occur nowhere else in the matrix, since both corresponding basis indices have exhausted their degree bound. Draw an edge between $i,j$ for every double position. This multigraph on $X$ indices has maximum degree two. Each single position uses one of the remaining incidences at its index.

The connected components give the following exhaustive possibilities.

* An isolated vertex carries one or two singles by concision. If two, their forms are proportional.
* A cycle, including a possible parallel pair of edges, has no singles. Its edge forms must be independent by concision, since their number is the number of vertices.
* A path of $m\ge1$ edges has at most one single at either endpoint. It must have at least one single by concision. Its edge forms and either one endpoint coordinate give a basis on the path by propagation along it. With two endpoint singles the unique relation uses all $m+2$ positions with nonzero coefficients. This follows by solving successively for the next coordinate along the path using the nonzero coefficients on both ends of every edge.

Consequently the kernel of the contraction map $Y\otimes Z\to X^*$ has a spanning set consisting of zero positions, the two-position relations at isolated vertices, and the path relations for paths with two endpoint singles. A position here means its basis tensor in the domain.

**Long paths give isolated pairs.** Consider a path with two singles and $m\ge3$. Every edge gives an isolated pair of the computed lists, represented by its hidden row and column basis vectors. Indeed each of these vectors has rank one. For a vector of $Y$ of rank at most two, at most two rows from this path's double positions can have nonzero coefficients. The corresponding columns of its contraction are multiples of distinct independent edge forms. If a given edge row occurs, its form is independent of the other active edge forms together with both endpoint forms and everything outside the path. This uses the full-support relation and the fact that at least one edge is missing. Its column is isolated in the hidden basis. Hence the contraction rank is the sum of the contribution one from this row and the rank from the remaining rows of the vector. By indecomposability a listed indecomposable containing this row must be a multiple of the row itself. The same argument applies to columns. Thus the projected graph of Section 1 has this single edge as a component. Its coordinate functionals $\beta_i,\gamma_i$ are the hidden coordinates up to scaling.

**Large classes come only from such paths.** Project $Y\otimes Z$ to $k^{I_X}$ by the coordinates $\beta_i\otimes\gamma_i$. The image of the kernel of contraction under this projection is exactly $K_X$. One inclusion follows by splitting the tensor as in Section 1. Conversely every relation among the isolated coefficients modulo $C_X$ is realized by a sum of the $y_i\otimes z_i$ corrected by an element of $Y_0\otimes Z_0$.

A hidden basis tensor in $Y\otimes Z$ projects to at most two coordinates. In fact its $Y$ vector has rank at most two and decomposes into at most two indecomposables, so at most two $\beta_i$ can be nonzero. Therefore a zero position or a two-position relation projects to support size at most four. A path relation with $m\le2$ projects to support size at most eight.

For $m\ge3$ the $m$ isolated coordinates of the double positions appear only from their own respective positions, by the hidden-coordinate identification just proved. Among the spanning relations, they occur only in this path's relation, each with nonzero coefficient. Thus their columns are nonzero and proportional on $K_X$. This projected relation has at most four other coordinates from the single positions at the two endpoints.

Whenever a relation has any nonzero entry in a nonzero proportionality class, its support includes that whole class. Every class of size greater than eight must occur in a projected spanning relation. By the preceding bounds this can only be a long path relation. The class must contain an isolated edge of the path since there are at most four other positions in the projection. It therefore contains **all** the path edges plus at most four additional isolated pairs. The paths for distinct selected classes are distinct, and a path with more than eight edges always gives a selected class.

**A convenient choice of representatives.** In each selected class, for this proof only, retain all the additional pairs and fill the remaining places up to eight with edge pairs from the path. This leaves at least four of its edge pairs. Choices in every orientation can be made simultaneously by the independence in Section 3. The only removed pairs are now actual double positions.

In the hidden bases deleting a double position removes its isolated row and column and imposes $a x_i+b x_j=0$ on its endpoints. In the index path this contracts the edge, identifying the two endpoint coordinates up to a nonzero scalar. A removed row or column has no other incidence, and its two original entries produce only single positions when that row or column mode is used as the coefficient mode. In that other index graph it is an isolated vertex with its two singles. Thus these deletions do not remove attachments of paths in the other orientations. In every path being shortened the two original endpoints remain distinct, since some edge is retained.

For detail on simultaneous identifications, a merged set of indices in any shortened path contains at most one original index occurring in a single position. Every other surviving incidence of that merged set is in a double position on that path. The two isolated indices of any surviving double position remain isolated vertices in their own index graphs with both their incidences, so these positions cannot collide with another position. For all remaining entries the contributing indices were single-position indices in each corresponding mode, and distinct such indices remain distinct. Hence there are no new double positions or cancellations. In the restricted hidden bases every merged index has at most two incidences, as on the shortened path. The only paths with two singles now have length at most eight in every orientation.

## 5. Bounded graph and algorithm

Cycles and paths with just one single can still be long. On each such component in each mode change the coordinate functions to the independent edge forms and, for a path, its endpoint single. This turns each double position on that component into one entry. The endpoint single stays unchanged up to scalar. The other two indices of those double positions are isolated and have no incident double position in their own mode. Thus the changes can be made together and do not increase any degree. In the resulting bases the only double positions are on paths of length at most eight. Components that lost a duplicate occurrence of a single index still have a surviving single there.

For a fixed mode a hidden coordinate vector of arguments supported on a component of this last index graph has at most nine coordinates. If nonzero there, at least one position of its contraction is nonzero by the independence or spanning just proved. Different components contribute to disjoint positions. Thus every argument satisfies
$$
             |\operatorname{supp}(x)|
                 \le 9\,|\operatorname{supp}(T'(x,-,-))|.
$$
All three modes satisfy [Sparse, Section 4](Sparse.md) with $C=9,\Delta=2$. It follows that the graph on the restricted indecomposable lists has bounded degree. The same bound holds for every actual choice of retained subsets by Section 3.

Recompute the indecomposable lists on the restricted tensor. Each retained isolated line consists of rank-one directions and so appears in its mode's list. For each retained pair add a vertex adjacent to all nonzero representatives of its two isolated lines, with a color for the orientation. Attach it also to the vertex for its retained set, colored by orientation and original class size. Each set has eight pairs. Each marked line belongs to just one selected pair and the field is fixed, so the augmented graph still has bounded degree. The colors distinguish all new kinds of vertices from the original graph. Their images are uniquely forced by the images of the original vertices. By [Sparse, Section 3](Sparse.md) this graph gives exactly the marked restricted comparisons, with no multiplicity from the added vertices.

Use the [bounded-valence algorithm of Luks](https://www.sciencedirect.com/science/article/pii/0022000082900095) with successive pins as in Sparse to obtain a marked cross comparison, generators and the source order. Apply Sections 2–3 and restore the contraction kernels as in Sparse. For an arbitrary target reject inconsistent dimensions, failed list or spanning tests, unmatched class sizes, or a different maximum graph degree before running the bounded-degree algorithm. All the constructions are transported by genuine comparisons up to the interchangeable choices explicitly treated in Section 3. Hence an isomorphic target passes the required tests, while the reconstruction verifies genuine comparisons even without a sparsity promise on the target. This proves the theorem.

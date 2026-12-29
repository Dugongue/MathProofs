# Exact three-slice ideals for optimal assignments and their infinitesimal neighborhoods

Take three symmetric matrix slices. Keep the first two fixed, the first equal to the identity, and vary only the third affinely. The following construction works over **every field**, including characteristic two.

* For arbitrary affine linear forms, the pullback of the partially symmetric border-rank ideal at each threshold is exactly a product ideal specified below. The partially symmetric border-cactus ideal gives the same answer.
* Given finite domains and finite tables of allowed tuples, the minimum-rank section can be the reduced set of **all assignments minimizing the number of violated constraints**. This works also for ordinary Segre border rank and border cactus rank.
* In the partially symmetric case the next thresholds can give exactly the first, second and higher infinitesimal neighborhoods of that entire set. Matrix size is linear in the desired thickness times the size of a full table description including scopes for bounded domains.

The starting point is the symmetric coloring-defect construction of *Three symmetric matrix slices recording coloring defects*. Its dart blocks put the two tests in different slices of the same block. Separating the tests and making the second slice constant lets us read a full ideal from Pfaffians, even above the lowest possible rank of the ambient format.

## 1. The product ideal

Let $b\ge1$ and let $L_1,\ldots,L_b$ be affine linear forms in any number of variables, with repetitions and constants allowed. Put $n=2b$ and take the direct sum over $i$ of the following triples of two-by-two matrices.

$$
 I_2,\qquad
 \begin{pmatrix}0&0\\0&1\end{pmatrix},\qquad
 \begin{pmatrix}0&L_i\\L_i&0\end{pmatrix}.
$$

Write $T$ for this affine map. Partially symmetric means that a simple tensor has matrices proportional to $vv^{\mathsf T}$, also in characteristic two. We take reduced cones over an algebraic closure and pull back their vanishing ideals, without taking radicals after substitution. The cactus cone at threshold $R$ is the closure of the union of spans of schemes of length at most $R$ on the corresponding projective variety of simple tensors.

**Product formula.** For $0\le k\le b$ and $R=n+k$ the ideal pulled back from either partially symmetric cone is

$$
 J_k=\left(\prod_{i\in D}L_i\ \middle|\ D\subseteq\{1,\ldots,b\},\ |D|=k+1\right).
 \tag{1}
$$

The indices must be distinct even when the forms agree. At every input the ordinary and partially symmetric ranks, border ranks and border cactus ranks all equal

$$
                     n+\#\{i:L_i\ne0\}. \tag{2}
$$

For the rank upper bound each block needs only the two diagonal matrix units when $L_i=0$. Otherwise add the all-ones matrix to their span. All three are symmetric rank one.

For a triple $(A,B,C)$ take the exterior flattening

$$
 \mathcal F=\begin{pmatrix}0&A&B\\-A&0&C\\-B&-C&0\end{pmatrix}.
$$

Every simple tensor gives a scalar alternating three-by-three matrix tensored with a rank-one matrix, so the rank bound is $2R$ on rank at most $R$ and on its closure. It holds also on both cactus cones. Here is the short bundle argument, as in [Gałązka, *Vector bundles give equations of cactus varieties*](https://arxiv.org/abs/1605.08005). Over a finite scheme of length $s$ in the projective simple locus trivialize the hyperplane line bundle on each local component. The universal flattening has image locally free of rank two, by its constant rank on the simple locus. A tensor in the affine span is obtained by applying a linear functional on the scheme algebra to the universal entries. Its flattening therefore factors through sections of the image bundle, of dimension $2s$, by first applying the universal matrix to constant vectors and then the functional coordinatewise. Closure preserves the bound.

On our family the invertible first two block rows and columns give a pivot of size $2n$ and determinant one. The Schur complement is the commutator up to sign, a sum of two-by-two alternating blocks with entries $\pm L_i$. This proves (2).

In the symmetric ambient space $\mathcal F$ is alternating. Every principal Pfaffian of size $2R+2$ vanishes on both cones by the rank bound, in every characteristic. Use all pivot indices and the two residual indices for each $i\in D$. Block elimination by congruence of determinant one gives Pfaffian $\pm\prod_{i\in D}L_i$. Equivalently square both sides using the determinant and first work with independent indeterminates in the blocks. This proves one inclusion of (1).

For the converse first replace the forms by independent variables $y_i$. Every point supported on at most $k$ coordinates has rank at most $R$. Any polynomial vanishing there has no monomial supported on at most $k$ coordinates, by restriction to coordinate subspaces over the algebraic closure. Thus the pulled-back ideal is contained in the squarefree product ideal. Substitute $y_i=L_i$. This is ideal containment before any radical and completes (1).

**Ordinary Segre comparison.** At any point of exact rank $R=n+k$, the localized pullbacks from all four cones are identical. They are generated by the forms vanishing there. Indeed the $k$ nonzero forms are units, so (1) gives this description and bounds the ordinary pullbacks from above. For the reverse inclusion take a $(2R+1)$-minor of the ordinary flattening using the pivot, both residual indices from every nonzero block, and one off-diagonal entry from a chosen zero block. It gives up to sign that last form times the squares of all the nonzero forms.

## 2. All optimal assignments, over arbitrary fields

Use a nonempty finite set of variables. Let variable $v$ have a finite nonempty domain $D_v$. For each constraint $e$ with a scope of distinct variables let $A_e$ be its table of allowed tuples. Each unsatisfied constraint costs one. Use a vector $x_v$ with coordinates indexed by $D_v$, and a vector $y_e$ indexed by the full tuple domain $B_e=\prod_{v\in e}D_v$. The following list of affine tests is equivariant under relabeling of the variables, domains and constraints. A test costs one when its form is nonzero.

1. For each $v$ take the coordinates of $x_v$ once each and the form $\sum_a x_{v,a}-1$ twice. Repeat this entire group $d_v+1$ times, where $d_v$ counts incident constraints.
2. For each $e$ take the coordinates of $y_e$ once each and $\sum_u y_{e,u}-1$ twice. Repeat this entire group twice.
3. For each incidence $v\in e$ and value $a\in D_v$ take two copies of the form

$$
                 x_{v,a}-\sum_{\substack{u\in B_e\\u_v=a}} y_{e,u}.
$$

4. For each $e$ include one copy of the form $\sum_{u\in B_e\setminus A_e} y_{e,u}$.

A group consisting of coordinates and two copies of their sum minus one costs at least one, with equality exactly at a unit basis vector. This holds over every extension field. Subtract the baseline

$$
                  c=\sum_v(d_v+1)+2\#\{e\}.
$$

Each variable vector that is not a basis vector costs at least $d_v+1$ extra. Choose arbitrary domain values there and keep the basis values elsewhere. At most $\sum_{v\ \mathrm{changed}}d_v$ constraints touch a changed variable. At every other constraint the extra charge is at least its violation indicator. Indeed any nonbasis tuple or any disagreement costs at least two, whereas the unique matching tuple has exactly the violation cost. Consequently if any variable is changed, the rounded assignment has strictly fewer violations than the extra charge. With all variables basis vectors, minimum cost forces exactly the matching tuple at every constraint.

It follows that if the least number of violations is $a$, the minimum tensor rank is $n+c+a$. The minimizing points are precisely the optimal assignments in basis coordinates with their uniquely determined tuples. All are rational over the original field. The affine map is an embedding because every coordinate appears as a test. At each minimum point the vanishing forms span its maximal ideal. The zero coordinates and the sum-minus-one test in each vector give this directly. By Section 1 the minimum section is therefore reduced for all four cones.

## 3. Prescribed thickness

For a positive integer $M$ repeat **every** block of the final list $M$ times. The minimum rank becomes $R_0=M(n+c+a)$. For $0\le j<M$ the two partially symmetric pullbacks at threshold $R_0+j$ are exactly

$$
                \bigcap_{\text{optimal }z}\mathfrak m_z^{\,j+1}. \tag{3}
$$

Indeed (2) shows the support stays fixed. In the localization at $z$ all nonzero tests are units. Each generator in (1) must then contain at least $j+1$ vanishing factors. Conversely take all the unit factors and any $j+1$ vanishing tests, repeating any original index as needed using its $M$ copies. This produces every product generating $\mathfrak m_z^{j+1}$ up to units. Equality follows by localization. The repetition increases matrix size by exactly the factor $M$.

## 4. A small graph section

For a graph with $m>0$ edges over a field of characteristic three one can dispense with tuple variables. Pin a vertex in every connected component to zero. Use the two tests $x_u-x_v-1$ and $x_v-x_u-1$ per edge. Formula (2) gives matrix size $4m$ and rank $5m$ plus the number of edges with difference outside $\{1,-1\}$.

At a minimum the good edges span a connected subgraph in each original component. Otherwise translate one unpinned good component to make a crossing edge good. No already good edge is lost. Thus every pinned minimizing configuration lies in the prime field, even over the algebraic closure. It is exactly a three-coloring minimizing monochromatic edges, with translations removed. The good edges of a spanning forest supply vanishing tests generating the maximal ideal. Hence the section is reduced for all four cones at the optimum even if the graph is not three-colorable. Repetition again gives (3). $\square$

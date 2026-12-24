# A marked integral tensor for simultaneous abelian constraints

Let $`A`$ be a nontrivial finite abelian group. Fix a matrix $`M`$ with $`s`$ columns and $`m`$ rows, entries in $`\{0,1,-1\}`$, each row supported on at least three columns. The bipartite incidence graph of rows and columns is connected and each column occurs. Let $`t\in A^m`$.

At column $`j`$ make a fiber of ports $`(j,a)`$ for $`a\in A`$. At row $`i`$ make one middle point for each assignment on that support satisfying
```math
\sum_j M_{ij}a_j=t_i .
```
Join it to the selected port in each participating fiber. In the signed version the base records the coefficients. Over an aligned base, isomorphisms must carry corresponding port fibers and row classes to each other. There are no marked origins on the ports. We describe later a class where the base, fibers, group, and alignments are all handled from a simple uncolored graph.

**Theorem.** A single integral presentation with $`m`$ distinguished row elements gives a complete polynomial-time invariant over an aligned base, even with any list of additional port marks. No bound on the rank of $`M`$, its cokernel, the number of independent twists, or the rank of $`A`$ is needed. The size bound is measured in the explicit incidence input. On the uncolored family below one obtains polynomial-time recognition and canonization without a supplied base. The construction generalizes the additive constraint idea of [Cai, Fürer and Immerman](https://people.cs.umass.edu/~immerman/pub/opt.pdf).

## The presentation

Use one generator $`[p]`$ per port and one $`r_i`$ per row. Impose one relation per middle point of row $`i`$,
```math
\sum_j M_{ij}[(j,a_j)]-r_i=0.
```
Call the group $`U`$. Equivalently take the integer tensor with the first two positions indexed by middle points and the third by generators. On equal first two indices put the coefficient vector of the relation, and put zero elsewhere. The cokernel of the transposed flattening is $`U`$, with the row generators retained in it. The marks matter. The abstract group alone loses all the twists.

In fact there is a description
```math
U\simeq \mathbb Z^s\oplus A,\qquad
[(j,a)]\longmapsto(e_j,a),\qquad
r_i\longmapsto(M_{i,*},t_i).
```
Here $`e_j`$ are the free basis vectors. To prove it, write $`f_j(a)=[(j,a)]`$. In one row change entry $`j`$ by $`x`$ and entry $`k`$ by $`-M_{ij}M_{ik}x`$. All initial values at those two positions can be prescribed because a third coefficient is a unit. Subtracting relations shows that the increment of $`f_j`$ by $`x`$ is independent of its initial argument. This holds at every position. The increments are additive by telescoping, and substitution back into the difference gives the same additive map for $`j`$ and $`k`$, including opposite signs. Connectivity gives one map $`h:A\to U`$. Thus $`f_j(a)=c_j+h(a)`$ and $`r_i=\sum_j M_{ij}c_j+h(t_i)`$. Sending the free generators to $`c_j`$ and the group summand by $`h`$ gives the inverse of the displayed map.

The same proof with values in a target group shows that every isomorphism over the aligned base has the form
```math
(j,a)\longmapsto(j,c_j+h(a)),\qquad t'=Mc+h(t)
```
for a common group isomorphism $`h`$. Conversely these maps always extend when the equation holds, uniquely on middle points by their assignments. The group itself can be recovered up to isomorphism as the torsion of $`U`$.

## A complete lattice invariant

Use a fixed standard invariant-factor model for $`A`$. Let $`R=(r_1,\ldots,r_m)`$ be the ordered list of marks. Form the subgroup
```math
L_R=\{(f(r_1),\ldots,f(r_m)):f\in\operatorname{Hom}(U,A)\}\subseteq A^m .
```
Record it by the Hermite form of its full preimage under the standard free presentation of $`A^m`$. This is a canonical subgroup record, independent of identifications of the unknown torsion group with the standard model. In coordinates it is exactly
```math
L_R=MA^s+\operatorname{End}(A)t.
```
It is unchanged by any allowed isomorphism. To include port marks, record their ordered column positions and append the corresponding generators to $`R`$. In the coordinate description append the corresponding unit rows to $`M`$ and append the port values to $`t`$. These rows are used only for the marks, so the earlier three-entry hypothesis on defining relations is unaffected.

Here is the converse, which is particularly useful when many twists interact. Write $`D=MA^s`$ with any appended rows included, and $`x=[t],y=[t']`$ in $`A^m/D`$, adjusting $`m`$ accordingly. Endomorphisms act diagonally on this quotient. Equality of the two subgroup records gives $`y=ax`$ and $`x=by`$ for endomorphisms $`a,b`$ of $`A`$. We show that $`y=h x`$ for an automorphism $`h`$.

For a sufficiently large common $`k`$, the images and kernels of powers of $`ba`$ and $`ab`$ have stabilized. For a finite group endomorphism $`u`$ at such an exponent one has
```math
A=\operatorname{im}u^k\oplus\ker u^k.
```
Indeed $`u`$ is bijective on its stable image, the intersection is zero, and the orders multiply to $`|A|`$. The map $`a`$ carries the stable image of $`ba`$ isomorphically to the stable image of $`ab`$. It is injective there by invertibility of $`ba`$, and $`b`$ gives the reverse injection. The two complementary kernels are isomorphic by cancellation in the classification of finite abelian groups. Extend the restriction of $`a`$ by any such isomorphism to obtain $`h\in\operatorname{Aut}(A)`$. Since $`x=(ba)^k x`$ in the quotient, the maps $`h`$ and $`a`$ agree on $`x`$. This proves the converse and incorporates every simultaneous port prescription.

To calculate the subgroup record, put an unknown group value at every generator of $`U`$, impose the presentation as homogeneous congruences and project solutions to the marked positions. Congruences are integer equations with slack variables. An integer kernel basis followed by projection and adjoining the period lattice gives the full preimage. [Polynomial Smith and Hermite form algorithms](https://epubs.siam.org/doi/10.1137/0208040) suffice. All matrices have polynomial dimensions and bit lengths in the explicit input. This uses no enumeration of the automorphisms of $`A`$.

## Canonization without choosing a group origin

For an ordered base, canonize by constructing an ordered list of all ports. At each step compute the subgroup record with the already chosen list of port marks and one more candidate, for each unused port. Choose the minimum record, including the candidate's column position. Ties can be resolved arbitrarily, since equality of the records gives an isomorphism taking the entire marked list to the other list. By induction, runs on isomorphic inputs always have isomorphic marked prefixes. At the end sort the middle points by row and the lists of their neighboring port positions. This gives a canonical labeled incidence graph. One can also count automorphisms over a fixed base by multiplying the tie counts, since these are the successive point-orbit sizes in a stabilizer chain and fixing every port fixes every middle point.

## A family of uncolored graphs with no base supplied

Take the all-positive case with distinct row supports of a fixed size $`d\ge3`$. View supports as facets. Every $`(d-1)`$-subset of a facet is in at most two facets, every column occurs and the graph joining facets sharing $`d-1`$ columns is connected. These conditions allow boundary. For each column add a hub adjacent to all its ports and to a single private leaf. Keep no labels or colors.

The leaves identify the hubs. Indeed every port has its hub and participates in at least one row, and each middle point has degree $`d`$. The nonleaf neighbors of the hubs are the port fibers. The remaining nonleaf nonhub vertices are the middles. Their sets of neighboring hubs through ports recover the facets. This also distinguishes the fiber size.

There are at most $`m d!`$ possible propagated orders to consider. Start at any ordered facet, assign the first $`d`$ column numbers accordingly, and process discovered facets in a queue. In each facet visit its ridges in the lexicographic order of their already assigned numbers. A ridge has at most one other facet. On first discovering that facet, give its additional column the next number if unseen and enqueue the facet. Connectedness exhausts the facets. This procedure commutes with every base isomorphism carrying the ordered initial facet to its image. Sort the resulting facet lists. Minimize the ordered-base canonization over all starts, including the base description in the comparison. Insert hubs and leaves in column order. This is polynomial for fixed $`d`$ even when $`A`$ varies.

Recognition also has a direct certificate test. Check the stated partition into roles, all required and forbidden edge types, distinct neighborhoods for the middles, the base conditions, a common fiber size $`q\ge2`$, and exactly $`q^{d-1}`$ assignments per facet with one port in each position. Form $`U`$, check free rank $`s`$ and torsion order $`q`$, and take a projection to its torsion summand from a Smith decomposition. Require that the projected port values in each fiber are pairwise distinct. On genuine instances any such projection works by the displayed decomposition, because differences within one fiber run over the whole torsion. Conversely a passing projection labels each fiber bijectively by the recovered group. All displayed assignments satisfy the projected relations with right sides the projected marks. The row counts give every solution exactly once. This proves recognition without attempting isomorphism against a trial model.

## Size of the extension

For example, on a triangular torus of side $`b\ge4`$ let the columns be the $`b^2`$ grid points modulo $`b`$, and each square is split along its southwest to northeast diagonal. Each edge has two incident triangles, the facet graph is connected, and there are $`2b^2`$ rows. Over $`\mathbb F_p`$ the quotient of right sides by the column shifts has dimension at least $`b^2`$. The same lattice invariant handles all these degrees of freedom simultaneously. This growth does not rely on a single sum of local twists.

For general supports the ordered-base theorem still applies, with any explicitly given list of possible alignments handled by comparison on that list. The propagation proof is what removes the base problem in the stated uncolored family. It does not give such a list for arbitrary incidence structures.

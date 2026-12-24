# An integral incidence tensor for finite abelian twists

Let $`B`$ be a connected finite simple graph with $`n`$ vertices, $`m`$ edges and minimum degree at least three. Fix a finite abelian group $`A`$ of order at least two, written additively. Assign $`t_v\in A`$ to vertices and $`l_e\in A`$ to edges. Define
```math
\delta=\sum_v t_v-\sum_e l_e.
```
We use the following uncolored variant of the [Cai–Fürer–Immerman construction](https://people.cs.umass.edu/~immerman/pub/opt.pdf). Related work on prime-power rings includes [Lichter](https://arxiv.org/abs/2104.12999) and [Dawar, Grädel and Lichter](https://arxiv.org/abs/2109.07218).

For each incidence $`v\in e`$ make ports $`(v,e,a)`$ for $`a\in A`$. At $`v`$ make one middle vertex for every assignment $`\alpha`$ to the incident edges with $`\sum_e\alpha_e=t_v`$. Join it to the ports $`(v,e,\alpha_e)`$. Across $`e=uv`$ match ports with $`a+b=l_e`$. Call these matching edges external and write $`X`$ for the resulting simple graph.

**Theorem.** The graph itself defines a zero-one order-three tensor. The transpose of its two-against-one incidence flattening has cokernel with torsion subgroup
```math
A/\langle\delta\rangle.
```
For fixed $`A`$, two such graphs are isomorphic if and only if their recovered bases are isomorphic and these torsion groups agree up to isomorphism. For the same base up to isomorphism this is also equivalent to mutual integral tensor restriction. The classification holds for the [triangle-free lifts](Lift.md) by applying the same invariant to the decoded graph.

## Recovering the base

Internal edges are precisely the edges on a cycle of length four or six. For degree at least four, through any given internal edge take a second coordinate and vary two remaining coordinates by opposite nonzero increments. The two middle assignments share the two unchanged ports. At degree three, take the given assignment and two more obtained by adding the same nonzero increment on a third coordinate and subtracting it respectively on the first and second. Each pair shares one port and the three shared ports have different coordinates. This six-cycle contains the original edge by taking its coordinate among the first two.

A cycle using external edges projects to a closed base walk. One external step is impossible. With at least three external steps it has length at least nine since consecutive external steps require at least two internal steps between them. With two external steps it uses the same base edge twice. Within each endpoint gadget the two different ports of that coordinate have no common middle and require at least four internal steps. This proves the test.

Ports are exactly the endpoints of external edges. At one base vertex two ports of different coordinates always have a common middle, since a third coordinate absorbs the constraint. Distinct ports of one coordinate have no common middle but have a third port sharing a middle with each. This also identifies the base vertex classes by distance at most two in the shared-middle relation, with equality included. The external edges give the base edges. All these predicates are fixed first-order tests, independently of the group and the degrees.

## Presentation and Smith factors

Let $`P`$ be the port set. Define the integer matrix $`M`$ with columns $`P`$ and the following rows.

* For each middle vertex use the indicator of its port neighborhood.
* For each external edge use the indicator of its two ends.

We claim
```math
\operatorname{coker} M^{\mathsf T}
\ \cong\ \mathbb Z^{m-n+1}\oplus A/\langle\delta\rangle.
```
Write $`f_{ve}(a)`$ for the generator associated with the corresponding port in this presented group. Subtract two middle relations differing by $`+s`$ on one coordinate $`i`$ and $`-s`$ on another $`j`$. The two prescribed initial entries can be arbitrary because a third coordinate is available. It follows that
```math
f_{vi}(a+s)-f_{vi}(a)=f_{vj}(b)-f_{vj}(b-s)
```
for all $`a,b,s`$. Each increment is independent of the initial entry and the coordinate. Telescoping shows it is additive in $`s`$. Thus $`f_{ve}(a)=c_{ve}+h_v(a)`$, where $`c_{ve}=f_{ve}(0)`$ and $`h_v`$ is a homomorphism from $`A`$. Subtracting the external relations for $`a`$ and $`a+s`$ gives $`h_u=h_v`$ along each edge. There is a single map $`h`$.

Equivalently take the direct sum of a copy of $`A`$ and the free group on the incidence constants, and impose
```math
\sum_{e\ni v} c_{ve}=-h(t_v),\qquad
c_{ue}+c_{ve}=-h(l_e).
```
Here $`h`$ denotes the image of the copy of $`A`$. This presentation is exact. The increments and constants give a map to the original quotient, and sending each original generator to $`c_{ve}+h(a)`$ gives its inverse.

Negate the equations at edge nodes. The coefficient matrix on constants is now an oriented incidence matrix of the graph subdividing every base edge once. Choose a spanning tree. In the equations away from a root eliminate the tree variables from the leaves upward, using unit coefficients. The remaining root equation is the sum of all equations, imposing just $`h(\delta)=0`$. There are $`2m-(n+m-1)=m-n+1`$ free constants, proving the claim. For disconnected bases the formula applies separately to every component.

## Isomorphisms and the quotient of the group

After aligning the recovered bases, an isomorphism gives bijections $`f_{ve}:A\to A`$ on the port coordinates. The same subtraction argument, now with the target sums $`t'_v,l'_e`$, gives
```math
f_{ve}(a)=c_{ve}+h(a),\qquad h\in\operatorname{Aut}(A).
```
The incidence constants must have vertex sums $`t'_v-h(t_v)`$ and edge sums $`l'_e-h(l_e)`$. Tree elimination over $`A`$ shows that this is possible exactly when $`h(\delta)=\delta'`$. For each such $`h`$ there are $`|A|^{m-n+1}`$ choices. Every choice extends uniquely to middle vertices by their neighborhoods and respects the matching. Thus the number of lifts of each base isomorphism is
```math
|A|^{m-n+1}\,|\{h\in\operatorname{Aut}(A):h(\delta)=\delta'\}|.
```

We include the needed finite abelian group fact, also proved by [Agarwal, Chen, Garg and Kettinger](https://arxiv.org/abs/2510.06013). Two elements $`x,y`$ of a fixed finite abelian group are automorphic exactly when the quotients by their cyclic subgroups are isomorphic. Necessity is immediate. For sufficiency work on each primary component $`P`$, writing $`x`$ also for the primary part. In $`Q=P/\langle x\rangle`$ the sizes of the intersections are given by
```math
|p^jP\cap\langle x\rangle|=|p^jP|/|p^jQ|.
```
The order of $`x`$ is known from $`|P|/|Q|`$. Subgroups of the cyclic $`p`$-group are nested, so this determines the heights of all nonzero $`p^t x`$, namely the largest $`j`$ for which $`p^t x\in p^jP`$.

Decompose $`P`$ into cyclic factors of orders $`p^{\lambda_i}`$ and normalize every nonzero coordinate to $`p^{s_i}`$ by units. Put $`r_i=\lambda_i-s_i`$. If $`s_i\le s_j`$ and $`r_i\ge r_j`$ for different nonzero coordinates, clear coordinate $`j`$ by a shear from $`i`$ sending its generator to $`-p^{s_j-s_i}`$ in factor $`j`$. The order inequality makes this homomorphism well defined. After finitely many eliminations, order the surviving coordinates by increasing $`s_i`$. Both $`s_i`$ and $`r_i`$ are strictly increasing. For nonzero $`p^t x`$ its height minus $`t`$ is
```math
\min\{s_i:r_i>t\}.
```
The successive constant values and their exclusive right endpoints give exactly the surviving pairs $`(s_i,r_i)`$, hence $`\lambda_i=s_i+r_i`$. The zero element has no surviving pair. Matching equal factors gives the desired automorphism. Combining the primary components proves sufficiency.

Together with base recovery and the presentation this proves the graph classification. In particular for connected bases on which isomorphism is decidable in polynomial time, the twist comparison adds only polynomial work by the [Kannan–Bachem polynomial bound for Smith normal form](https://epubs.siam.org/doi/10.1137/0208040). For fixed bounded base degree one may use [Luks's theorem](https://www.sciencedirect.com/science/article/pii/0022000082900095). The Smith invariant itself needs no chosen ordering of the ports in its definition.

## An integral tensor monotone

On three copies of the actual vertex set of $`X`$ define $`T(a,b,p)=1`$ in the following cases and zero elsewhere.

* $`a=b`$ is a middle vertex adjacent to the port $`p`$.
* $`ab`$ is external and $`p`$ is one of its endpoints.

The $`(a,b)\mid p`$ flattening is $`M`$ with duplicated external rows and zero rows and columns. The duplicates and zero rows do not change the image of its transpose in the port summand, and the zero columns add only a free summand to the cokernel. The other two single-mode flattenings have full row rank over every field. For a fixed first index the second index is forced, either itself or its unique external mate. These second indices are different for different first indices and each row is nonzero. Symmetry gives the other assertion.

For an integer matrix write $`d_j`$ for the nonnegative gcd of its $`j`$-rowed minors, zero if they all vanish, with $`d_0=1`$. Under integral tensor restriction, applying an integer linear map to each leg, every flattening changes by left and right integer multiplication. Cauchy–Binet gives
```math
d_j(\text{input})\mid d_j(\text{output}).
```
Consequently mutual restriction gives the same determinantal divisors and hence the same nonzero Smith factors. For the common base and group, this forces graph isomorphism by the classification. Conversely a graph isomorphism induces simultaneous permutations on the three legs. On this family mutual integral restriction, equivalence by independent unimodular changes, and graph isomorphism therefore agree. The fixed-base hypothesis matters.

For $`A=\mathbb Z/p^a`$ the cyclic torsion order is $`p^{\min(a,v_p(\delta))}`$, assigning valuation infinity to zero. Over a field of characteristic $`p`$ the kernel dimension of $`M`$ is $`m-n+1`$ plus one if $`p`$ divides $`\delta`$, and is $`m-n+1`$ otherwise. In every other characteristic it is $`m-n+1`$. Thus the successive integral divisors can distinguish levels of a twist that ranks over all fields taken together fail to distinguish.

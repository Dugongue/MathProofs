# Parity and simultaneous determinant constraints in graph isomorphism

Let even GI ask for an even isomorphism of two simple graphs on the same ordered vertex set. This is the action of the alternating group, including in characteristic two. For a field $k=\mathbb F_q$ let $M e_i=t_i e_{\pi(i)}$ be monomial with all $t_i\ne0$. We distinguish two determinant-one problems on adjacency matrices:
$$
B=MAM^{-1}\qquad\text{and}\qquad B=MAM^{\mathsf T}.
$$
Both underlying graphs are simple and unweighted. We also treat weighted data separately.

**Results.** Ordinary GI reduces by one many-one transformation to even GI, which in turn reduces by one many-one transformation to each monomial problem for every fixed odd $q$. For arbitrary $q$ the unweighted problems admit deterministic polynomial-time Turing reductions to GI, uniform even for $q$ given in binary. In characteristic two they coincide directly with GI. The reverse oracle bounds below use $O(n^2\log(n+1))$ decision queries, even to recover all simultaneous character constraints for substantially more general weighted structures over a fixed field. No many-one upper reduction from even GI to GI is asserted.

## Exact scalar correction on graphs

Fix one graph isomorphism $\pi$. Support preservation is necessary in both actions. For conjugation every edge forces $t_i=t_j$. For congruence every edge forces $t_it_j=1$. Write $m=q-1$. The possible determinants over $\pi$ are precisely
$$
\operatorname{sgn}(\pi)\,(k^\times)^g.
$$
For conjugation $g$ is the gcd of $m$ and all connected component sizes. For congruence start with $m$ and take the gcd with the following integers:

* for each bipartite component with part sizes $a,b$, include $a-b$, using $(1,0)$ for an isolated vertex,
* for each nonbipartite component of odd size when $q$ is odd, include $m/2$.

Indeed on a bipartite component the scales are $t$ and $t^{-1}$ on the two sides. An odd cycle forces $t^2=1$, so the component is constant with the indicated sign contribution. Cyclicity of the multiplicative group proves the formulas, including zero differences. Every attainable determinant above one permutation occurs equally often. Its multiplicity is $g/m$ times the number of unrestricted scale assignments, which is $m^c$ for conjugation with $c$ components, and $m^b\gcd(2,m)^u$ for congruence with $b$ bipartite and $u$ nonbipartite components.

Thus in odd characteristic the test on this graph is ordinary GI if $g\mid m/2$, and even GI otherwise. For $K_2$ the transposition can be corrected under conjugation exactly when $q\equiv1\pmod4$ for odd $q$, but never under congruence for odd $q$. This concerns the transposition itself, since of course the identity always passes.

## A parity-preserving rigid extension

Appending two isolated vertices reduces GI to even GI. Cancellation of the two isolated components preserves ordinary equivalence and their transposition permits either parity.

For the next reduction assume $n\ge1$. Adjoin one root adjacent to all original vertices and attach to it three disjoint paths with respectively $2,3,L$ new vertices, joined at their first vertices, where $L\ge4$. In the last path add an edge from the first to the third vertex. The root is uniquely of highest degree $n+3$. After its deletion the three attached components are exactly those containing vertices that were not root neighbors. They are distinguishable and rigid with their attachment vertices marked, including the triangle with a tail. Every original isomorphism therefore extends uniquely, preserving its sign when the added vertices are ordered identically.

The result is connected and nonbipartite of order $N=n+6+L$. For odd $q$ choose the least $L\ge4$ making $N$ divisible by the full two-part of $q-1$. Then $N$ is even and neither scalar correction group contains $-1$. This gives the claimed reductions with additive size $O(q)$ for conjugation. For congruence even $N$ alone suffices, with additive size bounded by a constant independently of $q$. The multiplicity above each even isomorphism is exactly $\gcd(N,q-1)$ for conjugation and two for congruence.

## One oracle transcript for simultaneous characters

Fix a finite field and a bound on arity. Take $n$ positions partitioned into ordered color classes. Allow permutations within classes and one independent nonzero scale at every position. The data consist of any finite list of arrays indexed by tuples of positions of the specified colors. Each slot has a prescribed integer weight, with transformation law
$$
B_{\pi(i_1),\ldots,\pi(i_a)}
 = A_{i_1,\ldots,i_a}\prod_{j=1}^a t_{i_j}^{w_j}.
$$
Repeated positions, repeated colors and negative weights are allowed. This covers conjugation by weights $(1,-1)$ and congruence by $(1,1)$ even for arbitrary matrices. Ordinary relations can use zero weights.

For each class retain two characters, its permutation sign as an abstract bit and its scale product in $k^\times$. Their joint map $\theta$ includes every class determinant by composition. With $O(n^2\log(n+1))$ ordinary GI decision queries of polynomial size, one can recover the entire coset of attainable character vectors, the common size of each nonempty fiber, and a means to produce a witness for any attainable vector. Subsequently any polynomial list of simultaneous monomial equations in these characters can be imposed without another GI query, with exact counts and witnesses. This statement also applies with scales suppressed, retaining independent sign bits.

**Encoding.** For position $i$ attach to a base vertex a fiber of points $(i,x)$ indexed by $k^\times$. Within each fiber color ordered pairs by the ratio of second coordinate to first. The permissible maps are exactly $(i,x)\mapsto(\pi(i),t_ix)$. For every array color the tuple of fiber points by
$$
 A_{i_1,\ldots,i_a}\prod_j x_j^{-w_j},
$$
allowing independent fiber points even above repeated base positions. Color preservation is precisely the required law. Use separate relation names and base colors. This is polynomial for fixed field and arity. A colored relational structure reduces to GI by adding a vertex per relation tuple with labeled incidence vertices for its ordered slots. Distinguish all roles by colors. Vertex colors can be erased by giving each vertex a number of private leaves greater than the original order, different for each color, with a common palette on both sides. The original vertices are identifiable by degree and their colors by leaf counts. Prescribed partial base images are enforced by matching individual colors. Auxiliary graph automorphisms will never be counted.

**Searching a projection.** An OR of $s$ GI tests costs one GI query of polynomial size. For pairs $(A,B),(C,D)$ compare the unordered pairs
$$
\{(A,C),(B,D)\},\qquad \{(A,D),(B,C)\}.
$$
The two possible matchings express precisely the disjunction. Ordered pairs can use a root and distinct slot colors, and each such pair forms a connected component. Iterate in a balanced tree keeping colors until the end. Each level duplicates the input only a constant number of times, so the resulting size is polynomial. Thus a nonempty set of feasible projected permutations with specified pins yields one full permutation in $O(n\log(n+1))$ queries, by binary search on the next image using disjunctions of pinned tests. At each step only the chosen image is retained as a pin.

For a fixed permutation the lifts are found without GI. Check zero patterns and take discrete logarithms in the fixed field by a constant table. This leaves linear congruences modulo $m$ for the scale exponents. For the identity permutation on the source these give generators and order of the diagonal kernel $D_0$.

**Recovering the projected group.** Let $P$ be the projection of the source automorphism group on the positions. Work backwards through the pointwise stabilizers $P_i$ of positions $1,\ldots,i$, starting with $P_n=1$. Given generators of $P_i$, start $U=P_i$ and seek an element of $P_{i-1}$ mapping $i$ outside its present $U$-orbit. This is one disjunction of pinned tests. If successful, recover such an element by binary search with the allowed image set for $i$ restricted as indicated, lift it and enlarge $U$. Otherwise $U=P_{i-1}$ since it has the full orbit and already contains the point stabilizer. Record the orbit length. Orbit traversal uses just the generators and the product of the recorded lengths is $|P|$.

Across **all** levels each successful enlargement is a strict inclusion in one chain of subgroups of $S_n$. The linear bound for such chains of [Cameron, Solomon and Turull, *Chains of subgroups in symmetric groups*](https://doi.org/10.1016/0021-8693(89)90256-1) gives $O(n)$ successes in total. There are at most $n$ terminating failures. Together with one initial search for a source-to-target map this proves the query bound. Without the chain theorem, doubling group order already gives $O(n^2\log^2(n+1))$ queries.

**Fibers.** The retained lifts and diagonal generators generate the full source automorphism group $H$, of order $|D_0||P|$. For any one transporter $f$ the character vectors form $\theta(f)\theta(H)$ and each occurs $|H|/|\theta(H)|$ times. Represent the finite abelian target by cyclic coordinates. Standard integer Smith normal form, adjoining modulus columns to the generator matrix, gives the image order and solves for generator exponents. A product of the corresponding lifts in any fixed order realizes the requested vector. For equations given by a homomorphism $\psi$ and prescribed value, use the same argument with $\psi\theta$ instead. All operations after the oracle transcript use only polynomial time and no enumeration of the character coset.

For unweighted graphs with the field order given in binary, apply the permutation-only version to obtain the possible signs and use the component gcd formulas. This avoids constructing multiplicative fibers whose size would depend on the field order.

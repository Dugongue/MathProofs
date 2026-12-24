# The fifth name changes the polynomial

Fix the 580 tags in the [linear construction](Base.md). For a sentence $`\varphi`$ define a polynomial on the possible labeled output edges by
```math
P_{\varphi,n}(z)=\sum_{X\text{ on }[n],\ L(X)\models\varphi}
\prod_{e\in E(L(X))} z_e .
```
We sum once per labeled input. All monomials are distinct and have the same degree since all the outputs have the same order and degree. This is an indexed model polynomial, with no quotient by isomorphism.

A particular five-name sentence $`\tau`$ will suffice throughout. It says that the interpreted input is triangle-free. Use the three-name triangle test with the fixed root predicates.

### Theorem 11. From products to universal signed projections

Every four-name sentence gives zero or a common monomial times a product of disjoint binomials. The single family $`P_{\tau,n}`$ admits every weighted Boolean CNF sum by projection, with $`n`$ linear in the number of variables, clauses and literal occurrences. The identity holds over the integers and hence over every commutative ring. In particular directed Hamiltonian cycle polynomials are polynomial-size projections over every field. A projection substitutes individual variables or constants, with repetitions allowed.

**Proof.** Each input edge bit determines two cross matchings, one in each orientation between root pairs. The alternatives use disjoint four-edge monomials $`a_{ij},b_{ij}`$ for absence and presence. No other bit uses their edges. All remaining edges are fixed, with product $`K`$. Four names have a constant answer, giving zero or
```math
K\prod_{i<j}(a_{ij}+b_{ij}).
```
For any sentence we may independently replace either monomial by a variable or constant, setting the remaining factors to one. In particular zeros pin input bits. The common monomial can absorb a global sign.

For a graph $`J`$ with vertex weights write $`I_J`$ for the sum over independent sets of the product of the selected weights. Given a CNF, take adjacent true and false vertices per variable carrying its two weights. Add a vertex of weight $`-1`$ adjacent to both. For every clause add a vertex of weight $`-1`$ adjacent to the satisfying literal vertices. These auxiliary vertices are mutually nonadjacent. Summing over each gives zero if no neighbor was chosen, one otherwise. This leaves exactly the weighted satisfying assignments.

Replace each edge by a path of length four with three fresh internal weights $`-1`$. Conditional on the endpoint choices $`00,01,10,11`$, the sums on the interior are
```math
(-1,-1,-1,0).
```
Indeed with neither endpoint chosen the sum is $`1-3+1`$, with one chosen it is $`1-2`$, and with both chosen it is $`1-1`$. Thus the resulting bipartite graph $`H`$ gives $`(-1)^{|E(J)|} I_J`$. Pin the input on all but one vertex to $`H`$ and leave the edges from the remaining vertex free. A completion is triangle-free exactly when its free neighborhood is independent. Weight the present alternatives by the vertex weights, the absent ones by one and correct the sign in $`K`$. This proves the identity including characteristic two.

For directed Hamiltonian cycles on $`m`$ points use bits for all arcs and require indegree and outdegree one, and reachability of all points from the first in at most $`m-1`$ steps. This has a polynomial Boolean circuit by successive propagation of reachable sets. Introduce one auxiliary variable per gate, imposing its truth table by forbidding each inconsistent local tuple by a clause and forcing the output true. Each valid input extends uniquely. Give present arcs their variables and all other choices weight one. This proves the last assertion. $`\square`$

Conversely every evaluation of $`P_{\tau,n}`$ at zero-one values as an integer counts solutions of a width-three CNF on $`\binom n2`$ bits. A zero common factor gives zero immediately. Forbid every triangle by a negative three-clause and forbid any zero alternative by a unit clause. This direction uses no negative weights.

### Theorem 12. An exponential polyhedral jump at linear scale

The Newton polytope of $`P_{\tau,2m+1}`$ has a face affinely isomorphic to the cut polytope of $`K_{m+1}`$. Consequently its extension complexity is $`2^{\Omega(m)}`$. Every nonzero four-name example has extension complexity $`O(n^2)`$.

**Proof.** Exponent vectors are the input adjacency vectors with repeated, complemented and constant coordinates, including every bit itself. This is an affine embedding. In the triangle-free input polytope take an apex and $`m`$ pairs of vertices $`(i,0),(i,1)`$. Require each pair edge present. This is a face by the coordinate upper bounds. Each apex-to-pair block now has at most one edge and each pair-to-pair block at most two, necessarily a matching. Require all those upper bounds simultaneously. They are compatible, for example in a complete bipartite graph separating each pair. These nested faces are faces of the original polytope.

Let $`x_i`$ be the index of the endpoint joined to the apex. Between two pairs the perfect matching cannot join the two selected endpoints since this would close a triangle. This forces the matching to exchange selected and unselected status. Conversely every bit string works, since the resulting graph is bipartite. The edge between the two zero endpoints has value $`x_i\oplus x_j`$. Together with $`x_i`$ these are the coordinates of a cut with the apex fixed on one side. Every other coordinate is constant, repeated or complemented. This proves the affine assertion. Use [Fiorini, Massar, Pokutta, Tiwary and de Wolf, Theorem 7](https://arxiv.org/pdf/1111.0837) for the cut lower bound, since restricting an extension to a face costs only equations. The four-name polytope is an affine image of a cube by Theorem 11. $`\square`$

### Theorem 13. Exponential monotone size, including limits

Over the nonnegative reals every fan-in two monotone arithmetic circuit for $`P_{\tau,2m+1}`$ needs at least $`2^{m/3}`$ gates for $`m\ge4`$, counting inputs. The same bound holds for coefficientwise limits of circuits of bounded size in a common finite degree space. The nonzero four-name products have monotone size $`O(n^2)`$.

**Proof.** Use the face of Theorem 12. A face of a polynomial with nonnegative coefficients is obtained by keeping monomials of maximum weight for a linear functional exposing that face. On an exact monotone circuit keep both leading parts at multiplication gates and only maximizing children at sums, ignoring zero gates. This never increases size. For the limit assertion with possible unwanted monomials in approximants, first multiply each variable by $`t`$ raised to its exposing weight and divide the output by $`t`$ raised to the maximum target weight. For each fixed $`t>0`$ the rescaled approximants converge to the rescaled target. Let $`t`$ tend to infinity along a diagonal sequence, in the common finite degree space. Scalar rescaling here is free for the product decomposition below, as it can be absorbed in one factor.

In the face keep one variable for each choice of each apex bit and one for each choice of each pair parity, setting all redundant factors to one. For a bit use the absence and presence alternatives of the edge to endpoint one, and for a parity use those of the zero-to-zero edge. We obtain
```math
B_m=\sum_{x\in\{0,1\}^m}\prod_i u_{i,x_i}\prod_{i<j}v_{ij,x_i\oplus x_j}.
```

We justify the limit argument at the level of supports. For a fixed bound on size there are finitely many circuit shapes, including variable labels. On a subsequence choose one shape and a fixed pattern of zero gates. Normalize each nonzero gate by its value at the all-ones point. A product now multiplies normalized children, a sum forms a convex combination of the normalized nonzero children, and a nonzero constant becomes one. Discard gates irrelevant to the nonzero output. All mixing weights have a simultaneous convergent subsequence. The resulting weighted circuit with the same gate count computes $`B_m/B_m(\mathbf1)`$ by continuity. This also absorbs the preceding output normalization. We allow arbitrary nonnegative input weights at sum gates throughout the lower bound.

Every live gate is homogeneous separately in each variable group $`\{u_{i,0},u_{i,1}\}`$ and $`\{v_{ij,0},v_{ij,1}\}`$, with degrees zero or one. Indeed a fixed monomial context above it takes every gate monomial to an output monomial by positivity. At products the groups partition, and positive sum children inherit the same groups.

In a parse of an output monomial follow the chosen sum child and at products the child with more apex groups, breaking ties consistently. Starting at $`m`$, stop the first time the number drops to at most $`2m/3`$. It is then at least $`m/3`$. For each possible stopping gate the monomials so obtained lie in a rectangle consisting of its support times the union of the complementary contexts leading there. All cross combinations occur in the output by substitution in a parse. There are at most as many such rectangles as gates.

In a rectangle let $`S`$ be the apex groups of the gate. If one bit in $`S`$ varies across its monomials and one outside varies across contexts, their parity group belongs to one factor only. Holding that factor fixed and varying the other contradicts the parity identity. Hence one whole side of the apex partition is fixed. There are at most $`2^{2m/3}`$ output monomials in the rectangle because apex bits determine the rest. Covering $`2^m`$ proves the bound. $`\square`$

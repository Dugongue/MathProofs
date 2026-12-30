# Logarithmically many generators and polynomially many orbits

Fix a field $F$ of order $q$ with a fixed encoding. For a graph $X$ with at least one edge let $D$ be its Laplacian over $F$. Use the [graph algebra](../GraphIsomorphismAndOrderBits/Algebras.md) in arbitrary bases
$$
 A_X=F\oplus F^n,\qquad (r,u)(s,w)=(rs+u^\top Dw,\ u\odot w).
$$
Include the unit in generated subalgebras. The edgeless graph of each size can be handled separately.

## Theorem 2

The conditions of [Theorem 1](README.md) are equivalent to the existence on this family of an isomorphism-equivariant nonempty set of ordered generating tuples of length $b=\lceil\log_q n\rceil$ with the following properties.

* Membership has an unambiguous polynomial verifier on the family.
* The number of automorphism orbits of accepted tuples is polynomially bounded and computable in polynomial time on graph presentations given the exact graph group by generators.

One may equivalently require exactly one orbit. The number of tuples themselves can be factorial. The length is optimal.

### Intrinsic coordinates

The span of associators is $Fa$ for $a=(1,0)$ since the quotient is associative and the associator on $(0,u),(0,w),a$ is $(u^\top Dw)a$. The unique nonzero idempotent of this line is $a$. Multiplication by $a$ reads the first coordinate. Primitive idempotents of the quotient have unique lifts with zero first coordinate. Products of distinct lifts recover edges by their coefficient of $a$. Thus all isomorphisms are graph maps permuting these lifts and fixing $a$.

In the quotient split the identity idempotent by successive basis elements $x$. Multiply each current part by the projectors $1-(x-\lambda 1)^{q-1}$ for $\lambda\in F$ and discard zeros. These select the coordinates with value $\lambda$. At most $n$ parts survive. A basis separates coordinates so the final parts are primitive. This is polynomial for fixed $q$.

### Generation and the possible section

Read the word of $b$ values of the tuple at each quotient coordinate. Equal words force equality throughout the generated quotient, so $q^b\ge n$. Distinct words generate the quotient by products of the preceding projectors.

If the generated subalgebra surjects onto the quotient but misses $a$, it maps isomorphically to the quotient. It must be the graph of a functional $u\mapsto r^\top u$. Closure and the unit require
$$
          D=\operatorname{diag}(r)-rr^\top,\qquad \sum r_i=1 .
$$
The support of $r$ is exactly the nonisolated vertices since $r_i r_j=1$ on edges and zero on distinct nonedges. For support of size at least three all nonzero entries coincide and square to one. For size two their sum and product are one, giving at most two ordered possibilities. Check these candidates directly.

Thus for any distinct words choose the lexicographically first vector of $b$ first coordinates outside the at most two vectors predicted by these functionals on the tuple columns. When $q^b=2$ one has $q=n=2$ and two nonzero entries would sum to zero, so no section exists. This always gives generation. Indeed a subalgebra containing the kernel and surjecting to the quotient is the entire algebra.

### Equivalence

From condition 1 of Theorem 1, assign the first $n$ words to vertices in an order giving the recognized labeled graph. Use the first-coordinate choice just proved. A verifier reads the proposed assignment in intrinsic coordinates, checks the words and first coordinates, and invokes the unique graph verifier. Any two allowed assignments differ by a graph automorphism, so there is one orbit. A generating tuple has trivial stabilizer. Thus for complete graphs this one orbit has $n!$ members.

Conversely, on a graph presentation with supplied group, sort the vertices by their distinct tuple words. The resulting labeled graph together with the ordered words and first coordinates is a complete invariant of the tuple orbit. Equality supplies the graph automorphism carrying one tuple to the other. Require the map to this sorted graph to be least in its coset by Theorem 1. Changing the map by a source automorphism transports the tuple and leaves the sorted record unchanged. As the words are distinct, the normalized map and record determine one tuple.

Guess the known number of these normalized tuples in strictly increasing order of records with unique membership certificates. The entire list is forced. Its first record gives a canonical graph. This supplies both signs for comparisons with groups given in Theorem 1, whose two-pin construction removes the group input.

## Tensor consequence

On the [diagonal and adjacency image](../GraphIsomorphismAndOrderBits/GraphSlices.md) the source tensor stabilizer consists of graph permutations and two independent scalar choices. Use the connected noncomplete nonbipartite encoding there. Suppose a UP predicate accepts precisely one tensor in each full orbit of these encodings. This too suffices for GI in UP and coUP.

With the graph group supplied guess the accepted tensor, its unique certificate and a triple carrying the source to it. In the left tensor action the first matrix has columns permuted by the source graph group under right composition and multiplied by one common scalar. Its columns are distinct. For each of the $(q-1)^2$ scalar pairs greedily minimize the ordered column list over the graph group using successive point stabilizers. Distinct columns determine the minimizing permutation uniquely. Compose with that source stabilizer triple and compare the resulting full triples, ordering the first matrix column by column. Require the least one. This normalizes the transporter even for a target in unrelated bases. Equality of accepted tensors decides the supplied-group comparisons. Theorem 1 removes the group input.

The tuple length bound alone supplies no rule selecting the required orbits.

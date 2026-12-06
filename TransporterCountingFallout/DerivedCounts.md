# Exact counts of determinant-constrained derived isomorphisms

**Theorem.** Over an explicit finite commutative local ring, let $C,D$ be bounded complexes of vertexwise based free representations of a finite quiver without path relations. The quiver may have cycles. For each vertex prescribe an isomorphism between the two based determinant lines, encoded by a unit of the ring with the usual grading convention. One can count exactly the derived isomorphisms inducing these prescribed line maps, and also their finite coherent representatives. The computation is deterministic polynomial in the additive and multiplication presentation, arrows, ranks and complex size. The same algorithm gives the homotopy cardinality of the space of derived equivalences with these constraints.

Use the representation category of the free path category; for cyclic quivers the ambient category can include arbitrary modules, while inputs are finite. In an acyclic quiver the projective resolution below is finite-dimensional as a representation, so the conclusion holds in the bounded derived category of finite representations.

## Linear data for all derived morphisms

For a vertex $v$ use the path projective $P_v$. The induced resolution has degree-zero term $\bigoplus_v P_v\otimes_R C_v$ and arrow term $\bigoplus_{\alpha:u\to v}P_v\otimes_R C_u$. The arrow differential compares $p\alpha\otimes x$ and $p\otimes C_\alpha x$. The sequence augmented onto $C$ is exact, term by term: a path of positive length is reduced by its initial arrow relation, and considering longest paths shows injectivity of the arrow differential. Totalize to get a bounded projective resolution since the vertex terms are free. Even when paths are infinite in number, applying Hom to the resolution uses only one Hom space per vertex term and one per arrow term, by adjunction. No path enumeration is needed. [Brion, standard quiver resolution](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/notes_quivers_rev.pdf#page=20)

In degree zero a cycle is a collection of chain maps $f_v$ and arrow homotopies $h_\alpha$ with
$$
 D_\alpha f_u-f_v C_\alpha=d h_\alpha+h_\alpha d.
$$
Compose it with $(g,k)$ by the vertex compositions and arrow homotopies $g_vh_\alpha+k_\alpha f_u$. These formulas follow by representing a cycle as a triangular chain map of the two-column resolutions, with diagonal maps induced by vertex maps and the arrow-to-vertex off-diagonal map induced by the arrow homotopy. The same resolution computes the additive boundaries. For $C\oplus D$ let $Z$ be the algebra of degree-zero coherent end cycles and $I$ the ideal of boundaries. Then $B=Z/I$ is the derived endomorphism algebra. All groups, products and quotient maps are explicit via finite additive linear equations. This construction also gives $\operatorname{Hom}_{D(Q)}(C[i],D)$ for every $i$.

## Counts and determinant characters

Let $e_C,e_D$ be the summand idempotents of $B$. Derived equivalence is exactly equivalence of these idempotents, which is tested by isomorphism of the right modules $e_CB,e_DB$. Reduce via the nilpotent ideal $pB$, use constructive finite-field module isomorphism on basis right multiplications, and lift opposite corners by additive equations. The product of lifted corner maps is identity modulo the nilpotent ideal, so both are invertible comparisons of idempotents. This gives one reference derived isomorphism if one exists. Lift its class to a coherent cycle using linear equations. Each vertex map is then a chain homotopy equivalence: a derived isomorphism is pointwise a quasi-isomorphism and the bounded free vertex complexes are projective.

For any such map the induced determinant-line scalar is computed on its contractible pointwise mapping cone by unit pivots. This is the determinant functor on based bounded free complexes and is invariant under chain homotopy. Use coherent end cycles to compute the character image. Reduction $Z_C^\times\to(Z_C/I_C)^\times$ is onto, because in a finite ring one may correct a unit lift on exactly those semisimple factors swallowed by the ideal and then use radical lifting. In particular a unit coherent end cycle acts by termwise invertible vertex maps. Its determinant-line scalar is
$$
 \prod_j\det(f_{v,j})^{(-1)^j}
$$
at vertex $v$. Thus to compute the character image on derived automorphisms apply the [prime-primary unit determinant algorithm](PrimaryRings.md) to the actual degree-and-vertex actions of $Z_C$. Compute its radical using the regular algebra modulo $pZ_C$, since the degree-and-vertex actions alone may have a kernel. Compose the residue exponent rows and the principal determinant generators with the alternating products, and use the same Smith and principal-unit tests. No faithful vertex action is required for these profile computations once the radical is known. [Knudsen–Mumford determinant convention](https://journals.msp.org/mscand/article/view/2000)

If the requested vector divided by the reference vector is not in the derived automorphism image the count is zero. Otherwise the class count is $|(e_C B e_C)^\times|$ divided by the image order. Every derived class has the same number of coherent cycle representatives, the order of the boundary group in the relevant corner, computed by a linear image. The higher homotopy groups of this union of components of the mapping space are the additive groups $\operatorname{Hom}_{D(Q)}(C[i],D)$ for $i\ge1$. Thus the homotopy cardinality is the class count multiplied by
$$
 \prod_{i\ge1}|\operatorname{Hom}_{D(Q)}(C[i],D)|^{(-1)^i}.
$$
The product is finite and effective because both complexes and the resolution length in the quiver direction are bounded. [Toën, derived Hall algebras](https://arxiv.org/abs/math/0501343)

## Finite categories with relations at fixed amplitude

For a finite category given by its full composition table use the vertexwise split augmented normalized bar resolution on chains of nonidentity morphisms. For complexes in degrees $0,\ldots,d$, truncate the total resolution in degree $b=d+1$. This requires $|\operatorname{Mor}(Q)|^{O(d)}$ data. Each endomorphism of the truncated projective complex extends to the full resolution by projectivity and exactness above $d$, successively lifting to the next degree. Every derived endomorphism has such a representative. All extensions have the same image under augmentation in derived degree zero, so the truncated end algebra surjects onto the derived end algebra, which is computed by the finite Hom complex with target $C\oplus D$.

At each vertex, in degree $b$ the kernel of the differential is a free module. Indeed the termwise split augmentation has a bounded-below acyclic projective kernel, whose cycles are projective by induction from the bottom, and the local ring makes these finite modules free. Quotienting by this top kernel in degree $b$ gives a vertexwise quasi-isomorphism to the original complex. Thus for a strict unit on the truncation the determinant-line character is the alternating product on its free terms with the degree-$b$ kernel factor removed. Include this kernel as an additional explicitly based free module for the character computation. Using the surjective end algebra map and the same additive and determinant algorithms gives the counting and mass statements in polynomial time at each fixed amplitude.

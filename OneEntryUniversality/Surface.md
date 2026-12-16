# Arbitrary Hom relations on one polarized surface

## Statement

We use Sections 3–8 of *One polarized surface for all projective schemes over algebraic numbers*. The following deduction requires the construction in those sections, including its fixed system of two operators, the stability estimate, and the inverse on deformations. Realizing separate components by itself would give no control over their mutual Hom loci.

**Theorem.** Fix the smooth simply connected polarized complex surface $(S,H)$ defined over $\mathbb Q$ in that construction. Let $X,Y$ be nonempty projective schemes over $\overline{\mathbb Q}$ and let $R\subset X\times Y$ be any closed subscheme. After extension to $\mathbb C$, the following can be realized simultaneously.

1. The schemes $X,Y$ are open and closed unions of connected components of two projective Gieseker moduli schemes on $(S,H)$. Each connected input gives one entire component. All points are slope-stable bundles. Each side has a single class in $K_0(S)$, hence a single rank, determinant and Hilbert polynomial.
2. For the resulting families $E_x,F_y$, the full determinantal locus of $\operatorname{Hom}(E_x,F_y)\ne0$ on $X\times Y$ is $R$ as a scheme. Every nonzero map on a complex fibre is a surjection, unique up to scalar.
3. One rigid slope-stable bundle $G$ surjects onto every bundle on both sides, uniquely up to scalar. The ranks satisfy $\operatorname{rk}G>\operatorname{rk} E_x>\operatorname{rk} F_y$.

The ranks may depend on the input. Taking disjoint unions realizes any finite collection of sources, targets and independently prescribed pairwise relations in the same two moduli schemes.

## Encoding a relation by inclusion of two invariant subspaces

Descend the schemes and the closed immersion to a common number field $K$. Regard them as rational schemes by composition with $\operatorname{Spec}K\to\operatorname{Spec}\mathbb Q$. The product over $K$ is open and closed in the rational product by the diagonal of the finite étale extension, so the relation remains closed. Upon extension to $\mathbb C$ select the original summands. They are open and closed, and the restriction to their product recovers the given relation.

Choose rational embeddings into $\mathbb P(U),\mathbb P(V)$, using lines. After sufficiently high Veronese embeddings the relation inside $X\times Y$ is cut out by bilinear equations

$$
v(A_i u)=0,\qquad A_i:U\longrightarrow V^\vee.
$$

Indeed a high common twist $(d,d)$ of its ideal sheaf in the original ambient product is globally generated, and bidegree $(d,d)$ forms become bilinear. We describe a finite diagram of rational vector spaces with two specified dimension vectors for subrepresentations. All subspaces in families are locally direct summands.

First realize $X$ by subrepresentations with a distinguished line $\ell\subset U$. For a sufficiently large $e$, use vertices $\operatorname{Sym}^j U$ for $1\le j<e$ and at $e$ the subspace of $\operatorname{Sym}^e U$ annihilating the degree-$e$ equations of $X$. Take the arrows down one step given by contraction in each coordinate and require a line at every vertex. Use symmetric tensors inside tensor powers in characteristic zero. If every contraction belongs to $\ell^{\otimes (j-1)}$, symmetry puts the original tensor in $\ell^{\otimes j}$, by locally splitting off $\ell$. Inclusion of the two lines is equality by the fibre test. Thus these subspaces are forced, and generation of the ideal sheaf in degree $e$ gives precisely $X$, on all tests. Use $e\ge2$. Likewise build the line diagram of $Y$, then dualize all spaces, reverse the arrows and take annihilators. Its subrepresentations have a distinguished hyperplane $m^\perp\subset V^\vee$ for a line $m\subset V$.

The first type of subrepresentation $K_x$ takes the indicated lines for $X$ and zero throughout the dual diagram of $Y$. The second type $L_y$ takes full spaces throughout the diagram of $X$ and the indicated hyperplanes for $Y$.

For each $A_i$ add a vertex $B_i=U\oplus V^\vee$ and two private vertices $D_i=U$ and $C_i=V^\vee$. On both private vertices take zero for the first type and the full space for the second. Include exactly these additional arrows for this index.

- From $B_i$ project onto the distinguished $U$ and onto $C_i$ by the first and second projections.
- From $D_i$ map $u\mapsto(u,-A_i u)$ into $B_i$. From the distinguished $V^\vee$ map $w\mapsto(0,w)$ into $B_i$.

Prescribe dimensions $1$ and $\dim B_i-1$ at $B_i$. The projections force the first subspace to equal $\ell\oplus0$. The incoming images force the second to equal

$$
\{(u,w): A_i u+w\in m^\perp\}.
$$

Indeed the displayed space is the direct sum of the two incoming subbundles, with the prescribed rank. The unused arrows impose no further conditions on either type. Thus inclusion $K_x\subset L_y$ imposes exactly the bilinear equations, including their ideal on nonreduced bases. The individual parameter schemes are still precisely $X,Y$. Add two isolated one-dimensional vertices, taking ranks $(1,1)$ and $(0,1)$ respectively for the two types, so $0\subset K_x$ and every possible $K_x\subset L_y$ have strict rank increase.

Replace the diagram by two integer matrices on a common space. For each vertex make a cyclic list of copies, enough to assign a different source copy to each outgoing arrow, with at least one copy. One matrix acts by distinct positive integers on all copies. The second has identity blocks along each cycle and the arrows going from their assigned copies to the first copy at the target. All arrows above join distinct vertices, so the blocks do not collide. Clear denominators by an overall scalar. Polynomial projectors of the first matrix split invariant subspaces into copies, and invariance under the second forces equality along the cycles and precisely the arrow conditions. The chosen ranks in each copy are locally constant in families and persist on all Artin deformations. Padding by a zero block with chosen subdimension zero is harmless. This construction preserves inclusion in both directions.

## From the common frame to stable bundles

Apply Section 3 of the stated surface construction **once**, with both integer matrices in the same rigid cyclic frame $D$. Use its three quotients, by $0,K_x,L_y$, respectively. The full frame, all the rigid auxiliary operators, and the selected permutations and diagonal projections are identical in all three families. Only the quotient and its induced operators vary. For each family the cyclicity, quotient surjectivity and fixed projector ranks persist over local Artin bases. Thus its deformations are precisely those of the corresponding invariant kernel with its chosen ranks, including a point for the zero kernel.

Over a local Artin base a morphism of these framed diagrams acts by a scalar $c$ at the distinguished line. The frame generated by the cyclic column forces $c$ times the identity on $D$. Between quotients by $K,L$ the resulting morphism exists exactly when $cK\subset L$, and is then unique by surjectivity. Indeed the induced quotient map intertwines both operators. In particular a morphism nonzero on the closed fibre exists exactly for $K\subset L$, and one may then take $c=1$.

This calculation persists under the transformations of Sections 4–6. In the conversion of addition to diagrams a morphism acts on an auxiliary direct sum by the direct sum of its given maps, by the inclusions and projections. Copies identified by marked isomorphisms, cells identified with their last vertex, and extra copies for weights all force the corresponding maps by their identity arrows. Conversely these prescribed maps commute with the diagram arrows. These operations preserve vertexwise surjections. The Boolean diagram functor to bundles is exact and fully faithful. Over a local Artin ring the same Hom identification follows by the adjunction and inverse on deformations of Section 6, since the unit is an isomorphism after reduction between free modules of the same ranks.

Every diagram remains generated by its distinguished line with marked inverses, so Section 7 gives stability for the same fixed polarization. Sections 6 and 8 identify the entire components including infinitesimal structure. One may apply the component argument to each connected component separately. Distinct points remain distinct because the common frame determines the kernel. On each side all vertex dimensions are constant, so the bundle class is fixed by exactness and the images of the simple diagrams. The rank is the sum of the Boolean vertex dimensions since the simples map to line bundles. The quotient dimension strictly decreases at each step, the other dimensions stay constant or decrease, and the quotient vertex itself is retained. Hence the asserted strict rank inequalities hold.

Finally, the relative derived Hom complex of the two families is perfect of fibre amplitude in degrees $0,1,2$ by smooth projectivity of the surface and local freeness of the families. Locally represent it by a complex of bundles in these degrees compatible with base change. At a point with nonzero Hom, the first differential has one-dimensional kernel on the fibre. Cancelling an invertible minor leaves a single column. Its entries generate the maximal-minor ideal, and their vanishing on any local Artin test is equivalent to lifting a nonzero fibre map. The scalar test above identifies these tests with the inclusion equations. Off the locus the ideal is the unit ideal. Equality on all local Artin tests gives equality of the ideals by completion at closed points. This proves the assertion for $R$.

## Application to tensor powers

Let $Z$ be the affine scheme prescribed by an exact tensor chart over $\mathbb Z$ and let $\bar Z$ be a projective closure of its geometric characteristic-zero fibre over $\overline{\mathbb Q}$. Suppose this fibre is nonempty. For any finite list of positive powers take copies of $\bar Z^a$ on both sides. For each ordered pair of powers one may specify any closed relation on $Z^a\times Z^b$ over $\overline{\mathbb Q}$ and use its scheme-theoretic closure on that pair of projective products. Restricting the resulting Hom schemes to the affine opens recovers all these relations simultaneously. For example a coordinate projection, repetition or permutation is specified by its graph, with separate copies for parallel relations. The two lists each use one bundle rank. This conclusion concerns the complex geometry of the tensor charts. It makes no identification of integral points with complex bundle maps.

[Overview and companion proofs](README.md)

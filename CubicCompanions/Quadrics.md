# One quadratic scheme in topology, local algebras and isotropic planes

Let $q_1,\ldots,q_r$ be integral homogeneous quadratics in $h\ge1$ variables and $X$ their projective zero scheme. We give simultaneous realizations. The topology uses integral vectors. The other realizations keep the equations on nonreduced bases.

## Degrees on a closed seven-manifold

There exists a closed smooth simply connected oriented seven-manifold $M$ with disjoint marked embedded two-spheres forming a basis of $H_2(M;\mathbb Z)$ such that

$$
\{(\deg(f|_{S_i^2}))_i\mid f:M\to S^2\text{ smooth}\}
=\{x\in\mathbb Z^h\mid q_j(x)=0\text{ for every }j\}.
$$

Equivalently every integral square-zero class in degree two on this manifold is spherical. Thus primitive realizable vectors modulo sign are in bijection with $X(\mathbb Q)$.

Write $q_j=\sum a_{ji}x_i^2+\sum_{i<k}b_{jik}x_i x_k$. Start with a wedge of $h$ two-spheres with inclusions $\iota_i$. Attach one four-cell per equation along

$$
\alpha_j=\sum_i 2a_{ji}\iota_i\eta+
\sum_{i<k} b_{jik}[\iota_i,\iota_k],
$$

where $\eta$ is the Hopf generator with Whitehead square of the identity $2\eta$. A map of degrees $x$ sends $\alpha_j$ to $2q_j(x)\eta$, by bilinearity and the degree-squared action on the Hopf invariant. Thus precisely the desired vectors extend. Furthermore the cup square of the corresponding degree-two class evaluates on cell $j$ as $2q_j(x)$. Indeed on the one-cell attachment map to the mapping cone of the composite with the degrees map, using the identity on the attached cell. Pull back the defining cup-square formula for the Hopf invariant.

Here are details ensuring passage to a closed manifold loses no equations. Take the boundary connected sum $W_0$ of $h$ copies of $S^2\times D^6$. Its spine is the wedge and the boundary inclusion induces an isomorphism on $\pi_3$ by dual handles of index at least six. Represent the attaching maps in the boundary by disjoint embedded three-spheres by general position. Their oriented normal bundles are trivial since $\pi_2 SO(4)=0$.

The boundary has vanishing third and fourth homology, so linking numbers are integral and unambiguous. For each pair tube the first sphere to small oriented meridian three-spheres of the second along disjoint arcs avoiding the link. Each meridian bounds a normal disk in the ambient boundary meeting just the second sphere once. This preserves the homotopy class and changes just the selected linking number by either sign. Kill all pairwise linkings this way. Then make every framed self-linking zero. Changing a normal section by degree one adds a fiber meridian to the push-off in the sphere bundle, changing self-linking by one up to sign. Every degree is possible with a full framing since unit quaternion left multiplication sections the first-column map $SO(4)\to S^3$.

Attach the framed four-handles to get $W$ and put $M=\partial W$. The capped cores form a basis of $H_4(W)$ by the pair sequence with $W_0$. Their intersection matrix is zero. Indeed cap their boundaries by four-chains in the old boundary pushed to different collar depths. The caps at distinct depths miss each other, and intersections with the connecting cylinders count linking with the other attaching sphere. For a self-intersection use a parallel core with its framed push-off. Thus by duality and freeness of homology the map $H^4(W,M)\to H^4(W)$ vanishes.

The dual handles of $W$ relative to $M$ have index at least four. Hence $M$ is connected and simply connected, and restriction in degree two is an isomorphism while restriction in degree four is injective by the preceding vanishing. The homotopy type of $W$ is the specified cell complex. A map on $M$ forces its degree-two class to have square zero, which therefore holds already on $W$. Conversely the cell argument supplies a map on $W$ for every such class. Restrict and apply smooth approximation. Finally $H_2(M)\to H_2(W)$ is an isomorphism by the same handles, and Hurewicz and general position supply disjoint embedded sphere representatives.

For an affine version, express any finite system of integer polynomial equations by introducing variables for intermediate additions and multiplications. Homogenize to degree two with an extra variable $t$, for example $xy=zt$. Fix degree one on the sphere for $t$ and project away the auxiliary degrees. The resulting set is exactly the integral solution set. A fixed degree-one boundary map there can be imposed by homotopy extension. For related map-extension questions see [Ganz on Manin’s bilinear conjecture](https://hexagonmath.org/pdf/2612.00484v2).

## A linear section inside a unique shortest scheme's algebra

Over a field of characteristic zero take a basis $Q_a$ of the span of the $q_j$ and put

$$
f=\sum_a w_a Q_a(x)+\sum_i x_i z_i^2.
$$

This is concise. The monomials $z_i^2$ distinguish the $x$ derivatives, the monomials $x_i z_i$ distinguish the $z$ derivatives, and the $w$ derivatives are independent. In the algebra $A(f)$ of the [companion proof](README.md), restrict the first layer to the $x$ subspace. Its square evaluates to zero on all $x$ and $z$ directions and to $Q_a(x)/3$ on the respective $w$ directions by polarization. Thus $X$ is exactly the projective square-zero locus on this subspace, including its scheme structure. Apply the whole-algebra cubic construction and the marked slice lemma to obtain a unique shortest spanning scheme with this local algebra. Smoothability is not needed for this assertion. The subspace is marked data. This says nothing about singularities of the ambient Hilbert scheme.

## Planes, groups and labels

Choose integral matrices $C_j$ with $x^t C_j x=q_j(x)$, using upper triangular entries. On $V=\mathbb Z^h\oplus\mathbb Z^h$ use the alternating forms

$$
\beta_j((a,b),(c,d))=a^t C_j d-c^t C_j b.
$$

Send a line $L$ to $L\oplus L$ in the Grassmannian of two-planes. This is a closed immersion since in Plücker coordinates it is the quadratic Veronese with repeated entries and zeros. The simultaneous isotropic locus pulls back exactly to $X$ over any base, as evaluation on the two generators gives the original equations. Every projective scheme over a field admits a quadratic presentation after a sufficiently high Veronese embedding. Indeed take the degree at least the largest ideal generator degree. The induced ideal in the Veronese ring is generated in degree one by factoring monomials. The Veronese relations are generated by quadratic exchanges since any two partitions of a monomial into equal degree blocks are connected by swapping individual factors between blocks. Eliminate the linear equations first.

Over an odd prime field combine the forms into $\beta$ valued in $W=\mathbb F_p^r$. On $V\oplus W$ take the product

$$
(v,w)(v',w')=(v+v',w+w'+\beta(v,v')/2).
$$

Bilinearity gives associativity, the commutator is $\beta$, and every element has order dividing $p$. Thus exactly the indicated planes over $X$ have abelian full preimage in this group of class at most two. This is a marked family of subgroups.

Over $\mathbb F_2$ embed $V$ separately for each $j$ into the standard symplectic space $V\oplus V^*$ by $v\mapsto(v,B_j(v,-))$, choosing $B_j-B_j^t=\beta_j$. The pulled-back form is $\beta_j$ in characteristic two. Hence the same plane gives commuting Pauli labels in every register exactly on $X$. For each register its two independent labels admit commuting Hermitian Pauli lifts $P,Q$ on $2h$ qubits. The four projectors

$$
(I\pm P)(I\pm Q)/4
$$

are orthogonal of rank $2^{2h-2}$ by tracelessness of all three nonidentity products. Pauli conjugations realize all sign pairs by symplectic nondegeneracy while fixing every label. Thus the four choices form a torsor under the dual plane and none can be selected equivariantly from the labels alone. This distinguishes the canonical set of choices from an individual code space.

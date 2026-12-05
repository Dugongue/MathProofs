# Slice rank is the surgery cost of a universal lifting problem

A fixed Postnikov lifting problem has an exact topological repair cost on a family of closed manifolds. The cost is slice rank of the triple cup-product tensor. Applying the fixed-union sunflower theorem gives one family of closed manifolds on which the sharp surgery-cost exponent is different in characteristic two and in odd characteristic.

## The lifting problem and its surgery cost

For a field $K$, regard its additive group as coefficients and put
$$
B_K=K(K,3)\times K(K,4)\times K(K,5),\qquad
Y_K=\operatorname{hofib}\bigl(B_K\xrightarrow{\ \kappa\ }K(K,12)\bigr),
\qquad
\kappa=x_3\smile x_4\smile x_5 .
$$
Here $x_i$ is the universal class from the degree-$i$ factor. A map $f:M\to B_K$ lifts up to homotopy to $Y_K$ exactly when the product of its three classes is zero in $H^{12}(M;K)$. This follows from the definition of the homotopy fibre and representability of cohomology. For a connected closed oriented $12$-manifold the product is determined by its value on the fundamental class. If the manifold is simply connected, $H^{11}(M;K)=0$ by Poincaré duality, so over a fixed liftable primary map there is one lift class in the homotopy fibre of the induced mapping-space map.

An allowed surgery on a closed oriented smooth $12$-manifold is an oriented framed surgery on an embedded $S^j$ with $j\in\{3,4,5\}$. Define the surgery cost to be the smallest length of a sequence taking $M$ to a manifold $M'$ on which every map to $B_K$ lifts through $Y_K$. All targets are fixed independently of the source for each $K$. When $K$ is finite, the target maps can also be implemented on fixed finite simplicial models in the source-dimension range at issue. Take compatible degreewise finite models and finite skeleta in degree at least $13$. The omitted cells are above the range used for maps and homotopies out of a $12$-complex. Using a mapping cylinder for the chosen representative of the fixed map gives finite simplicial complexes and a map between them with the same lifting-up-to-homotopy question.

**Theorem.** Let $T$ be any finite integral three-tensor. There is a closed connected smooth stably parallelizable $12$-manifold $M_T$, with $\pi_1(M_T)=\pi_2(M_T)=0$, such that for every prime field $K=\mathbb F_p$ and for $K=\mathbb Q$, its surgery cost equals $\operatorname{sr}_K(T_K)$. The same integral manifold works for all these coefficient fields. An optimal sequence can always be performed as one set of disjoint surgeries. More generally, any sequence giving universal liftability has length at least the slice rank over every field at which it gives universal liftability.

The proof uses the previous exact slice-rank characterization in terms of total codimension of a vanishing product. The topological part makes the three subspace restrictions the actual images of primary cohomology across a surgery trace. [Alternating slice-rank flags](https://github.com/Dugongue/MathProofs/blob/main/PortfolioThresholdCrossovers/AlternatingSlices.md) · [Postnikov lifting-extension setup](https://arxiv.org/abs/1307.6444)

## Realizing the cup tensor

Use the three degrees $p_1=3,p_2=4,p_3=5$. For every nonzero coefficient $t_{abc}$ take a product $S^3\times S^4\times S^5$ with its product orientation. For each global index in slot $i$ take a product $S^{p_i}\times S^{12-p_i}$. Form their oriented connected sum $M_0$. If there are no products, use $S^{12}$. The positive-degree cohomology in degrees $3,4,5$ has a basis from the local spheres in the coefficient blocks and the global spheres in the slot blocks. There are no other such classes since the smallest positive sum of two of the three local degrees is seven. The triple product paired with the fundamental class of $M_0$ is the sum over coefficient blocks of the products of the three local coordinates. Mixed products from distinct summands vanish in the connected sum. Each slot block has just one of the three relevant lower-degree classes and so contributes zero.

Write $e^i_{abc}$ for a local spherical homology generator and $g^i_\bullet$ for a global one. Perform surgeries representing the three classes
$$
e^1_{abc}-t_{abc}g^1_a,\qquad
e^2_{abc}-g^2_b,\qquad
e^3_{abc}-g^3_c
$$
for each coefficient block. Each class is spherical because the summand axes are spherical and sums and integral multiples can be formed in the corresponding homotopy group. These finitely many sphere maps can be made disjoint embeddings by smooth general position since the sum of any two sphere dimensions is at most ten. The initial connected sum is stably parallelizable. A product of spheres has a stable framing, and framed one-handles realize the connected sum from the disjoint union of the framed products. Each embedded sphere has stably trivial normal bundle, and its normal rank is at least seven and hence at least two more than its dimension. In this stable range the normal bundle is trivial and its framing can be chosen compatible with the stable tangent trivialization. Indeed, the stabilization maps on $\pi_j\mathrm{SO}(12-j)$ are surjective in these degrees, so a change of normal framing realizes any discrepancy from the stable trivialization relative to the usual stable framing of the sphere. The stable framing then extends over the surgery handle. The outgoing manifold $M_T$ is stably parallelizable.

Let $W$ be this oriented cobordism. Relative to $M_0$, each handle is in degree $j+1$ for its sphere dimension $j$. Its cellular boundary under the connecting homomorphism is precisely the chosen attaching sphere. These surgeries can all be attached directly to $M_0$. Consequently the relative CW complex has zero differential: the boundary of every relative cell is in $M_0$. For each $j=3,4,5$, the image of $H^j(W;\mathbb Z)$ in $H^j(M_0;\mathbb Z)$ consists of the classes satisfying that slot's displayed coordinate equations. Its restriction is injective: the degree-$j$ relative generators, if present, are hit by the preceding connecting homomorphism since each corresponding attaching vector has a separate local axis with coefficient one. The same holds with arbitrary field coefficients. Thus the cohomology in each of the three degrees is freely parametrized by the global coordinates in that slot. Relative to $M_T$ the dual handle indices are $12-j\ge7$, so restriction is an isomorphism in degrees $3,4,5$ and on $\pi_j$ in those degrees. Both boundary-to-trace inclusions induce isomorphisms on $\pi_1$ and $\pi_2$. The global sphere classes in $M_0$ therefore transport to spherical classes in $M_T$ whose evaluations give the coordinate linear forms on its cohomology.

The two boundary fundamental classes have the same image in $H_{12}(W;\mathbb Z)$. A product of three classes on the trace evaluates equally on both. On the incoming boundary substitute the displayed local coordinate equations. This gives exactly the trilinear form $T_K$ on the outgoing boundary. The handle and degree arguments here use the usual trace and dual handle decomposition for surgery. [Wall, Surgery on Compact Manifolds, §1](https://math.uchicago.edu/~shmuel/tom-readings/Wall%2C%20Surgery%20on%20Compact%20Manifolds.pdf) · [Sullivan, cohomology-ring realization](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0039.pdf)

## Optimal surgery sequences

For any finite sequence of allowed surgeries starting at $M=M_T$, write $W$ for the entire oriented trace and $M'$ for the outgoing closed manifold. Suppose the sequence uses $s_i$ spheres of dimension $p_i$. All dual handles have index at least seven, so $H^{p_i}(W;K)\to H^{p_i}(M';K)$ is an isomorphism. Put
$$
U_i=\operatorname{im}\bigl(H^{p_i}(W;K)\longrightarrow H^{p_i}(M;K)\bigr).
$$
The long exact sequence of the pair bounds $\operatorname{codim} U_i$ by $\dim_K H^{p_i+1}(W,M;K)$, which is at most $s_i$ by the relative handle count. Passing cup products through the trace shows that every primary map on $M'$ lifts exactly when $T_K$ vanishes on $U_1\times U_2\times U_3$. Thus universal liftability forces $\operatorname{sr}_K(T_K)\le s_1+s_2+s_3$.

Conversely choose a vanishing product with total codimension $\operatorname{sr}_K(T_K)$. Choose a basis of annihilating linear forms for each $U_i$. Over a prime field every such form has an integral representative in the coordinate basis. Over $\mathbb Q$ clear denominators. The global spherical coordinates in $M_T$ realize these forms as evaluations on spheres. As before the spheres admit disjoint representatives and normal framings. The connecting map in the trace of these simultaneous surgeries is exactly evaluation on the chosen spheres, so the three images of cohomology are exactly the prescribed $U_i$. Every map out of the result lifts. This proves the equality and the disjoint realization.

For clarity, the slice-rank characterization used here follows in both directions. A slice decomposition gives three kernels by intersecting the kernels of the linear factors in their slots. Conversely, use bases adapted to a vanishing product. Every nonzero tensor coefficient has some coordinate outside its slot's prescribed subspace. Assign it to one such outside coordinate and collect all terms assigned to that coordinate into a slice. This uses at most the total codimension.

## One surgery sequence at several primes

For a nonempty finite set of primes $\mathcal P$ and a capacity vector $s=(s_1,s_2,s_3)$ of nonnegative integers, the following condition is sufficient and necessary for a single sequence using at most $s_i$ surgeries in degree $p_i$ to give universal liftability at every prime in $\mathcal P$. For every $p\in\mathcal P$ there must be subspaces $U_{i,p}$ in the three primary groups over $\mathbb F_p$ with $\operatorname{codim} U_{i,p}\le s_i$ such that their product is a vanishing product for $T_{\mathbb F_p}$.

Necessity is the trace lower bound applied with each coefficient field. For sufficiency, choose the annihilating forms separately at each prime and use zero forms to pad every slot to the promised number. For each slot and each position in that list, apply the Chinese remainder theorem coordinate by coordinate to combine all the chosen forms into one integral linear form. The spherical coordinates realize these integral forms by a single disjoint family of framed surgeries. At each prime the trace imposes exactly the prescribed list modulo that prime, which gives universal liftability. Equivalently the achievable surgery capacity vectors are the intersection of the achievable vectors at the individual primes.

The individual optimum numbers can lose information. For two distinct primes prescribe the reductions of an integral two-by-two-by-two tensor to be $T_p(x,y,z)=x_1(y_1z_1+y_2z_2)$ and $T_q(x,y,z)=y_1(x_1z_1+x_2z_2)$. The Chinese remainder theorem gives such a tensor. Each field requires only one surgery. A one-surgery solution at $p$ must use the first slot since a restriction by a hyperplane in either of the other slots leaves a nonzero nondegenerate bilinear pairing on that slot. Likewise the one-surgery solution at $q$ must use the second slot. The joint minimum is two, attained by taking one surgery in each of the first two slots.

## Fixed-union sunflowers give a phase change

Take $N$ a positive multiple of four. Use the same alphabet in all three slots, the $N/2$-subsets of $[N]$. Let $T_N$ have coefficient one exactly on ordered triples of distinct sets with common pairwise intersection and union $[N]$, and zero elsewhere. Apply the theorem to the **same** $M_{T_N}$ at every prime. The sunflower slice-rank theorem yields
$$
 \operatorname{cost}_{\mathbb F_p}(M_{T_N})=\binom{N}{N/2}
 \quad(p\text{ odd}),
 \qquad
 \lim_{\substack{N\to\infty\\4\mid N}}
 \operatorname{cost}_{\mathbb F_2}(M_{T_N})^{1/N}=\frac{3}{2^{2/3}} .
$$
The characteristic-two upper bound uses the actual coefficient-one tensor, represented by the product of the coordinate-wise odd-membership tests. The lower bound applies to every tensor of that support by the balanced tri-colored restriction. Outside characteristic two, the finite abelian grading makes the slice rank maximal. The same transfer gives maximal cost on every tensor-power source at odd primes. Hence changing just the coefficient characteristic changes the sharp number of surgeries required for universal liftability through the fixed Manin/Lens obstruction. [Characteristic-dependent slice rank](https://github.com/Dugongue/MathProofs/blob/main/CombinatorialProofTransfers/CharacteristicSensitiveSliceRank.md)
## Affine lines over the prime fields

A fourth, uncut slot lets the signed affine-line result transfer over the prime field of characteristic three. Put $B_K^+=\prod_{j=3}^6 K(K,j)$ and let $Y_K^+$ be the fibre of the fourfold cup product $B_K^+\to K(K,18)$. For an integral four-tensor, use coefficient blocks $S^3\times S^4\times S^5\times S^6$, and one global block $S^j\times S^{18-j}$ per slot coordinate. Repeat the integral coordinate-identification surgeries in degrees three through six. No sum of two distinct slot degrees is below seven. All surgeries in this construction have dual index at least twelve, and the normal ranks are in the stable range. The preceding connected-sum and trace proof thus realizes the four-tensor on a closed two-connected stably parallelizable $18$-manifold.

In the resulting lifting problem allow only surgeries on spheres of dimensions three, four and five. The surgery trace has no relative $7$-cells on the incoming side, so its $H^6$ surjects onto the entire incoming fourth-slot cohomology. With the dual handle bound, universal liftability is equivalent to vanishing on $U_1\times U_2\times U_3\times H^6(M;K)$. The same lower bound and disjoint construction identify the cost with the minimum total codimension of a vanishing product in the first three slots. Equivalently, regard the tensor as a vector-valued three-tensor, with slice factors allowed in those slots. The complementary-coordinate assignment proof applies to vector coefficients.

Take all three cut alphabets to be $G=\mathbb F_3^n$, with a fourth-slot space of dimension $n$. On $x+y+z=0$, give the vector tensor coefficient $j$ the representative of $y_j-x_j$ in $\{-1,0,1\}$. Put the zero vector outside the zero-sum relation. Its vector coefficient is nonzero exactly on the ordered nonconstant affine lines, over every prime field. Any vanishing product over the prime field still vanishes under any scalar contraction of the fourth slot after base change. Over the algebraic closure, a generic scalar contraction is nonzero on every nonzero coefficient vector, since finitely many proper hyperplanes cannot cover that field's dual space.

At every prime different from three, the scalar contraction has maximal slice rank by the affine-line theorem, so the cost is exactly $3^n$. In characteristic three the $j$-th component is
$$
 (y_j-x_j)\prod_{i=1}^{n}\bigl(1-(x_i+y_i+z_i)^2\bigr).
$$
Assign each monomial to a slot in which its degree is at most $\lfloor(2n+1)/3\rfloor$ after reduction by $u^3=u$. Group terms for all output coordinates into vector-valued slices using the same slot monomial. The upper exponential rate is $\Gamma_3=\min_{t>0}(1+t+t^2)t^{-2/3}$. Scalar contraction over the algebraic closure and the tri-colored diagonal restriction from the affine-line theorem give the matching lower rate. The single integral source family therefore has surgery-cost exponent $3$ at every prime other than three and $\Gamma_3$ over $\mathbb F_3$ itself. [Sharp slice rank for affine lines](https://github.com/Dugongue/MathProofs/blob/main/CombinatorialProofTransfers/CharacteristicSensitiveSliceRank.md)

The topology and optimization statements have written proofs. The scalar-probe kernel and dimension bounds have independent Lean checks.

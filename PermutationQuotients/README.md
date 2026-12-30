# Recovering permutation actions from products of quotient varieties

Let $X$ be smooth projective geometrically integral over a number field, of dimension at least two, with ample canonical bundle. For a finite faithful permutation action $G\le\operatorname{Sym}(\Omega)$ put
$$
 Q_G(X)=X^\Omega/G.
$$
Two actions are identified when a bijection of their letter sets conjugates the permutation subgroups. We first prove the following rigidity statement.

**Theorem.** For nontrivial transitive actions, the stable birational class of a product of smooth projective resolutions of $Q_{G_i}(X_i)$ determines the multiset of pairs
$$
 \big(X_i\text{ up to ground-field isomorphism},\quad
       G_i\text{ up to permutation conjugacy}\big).
$$
Repetitions and different dimensions of the $X_i$ are allowed. In particular this determines the actions on the letters, beyond their linear permutation representations.

The proof uses a common étale cover of two products before quotienting. The irreducible Riemannian factors on its universal cover recover the letter sets. The restrictions of the canonical divisor to fixed loci recover the ground-field forms. We then extend the result to actions with several orbits on the companion varieties of [Cyclic powers](../CyclicPowers/README.md).

## 1. A common smooth cover

Write
$$
 M=\prod_i X_i^{\Omega_i},\qquad H=\prod_i G_i,\qquad Z=M/H.
$$
The quotient is étale in codimension one since each nonidentity element moves at least two letters in some factor. Its rational Cartier canonical divisor pulls back to $K_M$ and is ample. At any fixed tuple, cycles of length $l$ in factor $i$ contribute $\dim(X_i)(l-1)/2$ each to the age. There are no pseudoreflections and the total age for a nonidentity stabilizer element is at least one. As in [Cyclic powers, §2](../CyclicPowers/README.md), the Reid–Tai criterion gives canonical singularities, and $Z$ is the canonical model of the product of resolutions. Stable birational equivalence of the products implies isomorphism of their canonical models over the ground field by non-uniruled cancellation and invariance of the pluricanonical ring. This calculation also applies to any faithful actions with several orbits.

Suppose now that two presentations $M/H$ and $M'/H'$ are identified by such an isomorphism. Pass to $\mathbb C$ for the next two steps. Over the common dense open of $Z$ where both quotient maps are free, take the fibre product of their two covers. Normalize $Z$ in the resulting product of function fields and denote the possibly disconnected normalization by $P$. Both maps
$$
 M\longleftarrow P\longrightarrow M'
$$
are finite étale. Indeed normalization is finite here, and over the chosen open both projections are étale. The omitted loci on both smooth targets have codimension at least two by finiteness and the fixed locus bound. Apply [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE) component by component.

The $H\times H'$ action extends to $P$ by normalization. The map $P\to M$ is an $H'$-torsor and $P\to M'$ is an $H$-torsor. For instance the map $P\times H'\to P\times_M P$ is an isomorphism of finite étale covers over the dense open, hence everywhere. For $u\in P$ over $x\in M$ and $x'\in M'$ its stabilizer in $H\times H'$ therefore projects isomorphically onto both $H_x$ and $H'_{x'}$. Indeed for any $h$ fixing $x$ there is exactly one $h'$ such that $(h,h')$ fixes $u$, and likewise in the other direction.

Each action has points fixed by its entire group, obtained by setting all coordinates equal within each orbit. Applying the stabilizer comparison in each direction gives $|H|=|H'|$. Choose $u$ above a point fixed by $H$. Then $x'$ is fixed by $H'$ and the stabilizer of $u$ is the graph of an isomorphism $\theta:H\to H'$. In particular each maximal stabilizer appears with its full action on a common pointed smooth cover. The connected component $P_0$ containing $u$ is preserved by this graph.

## 2. Detecting the letters

Equip each complex $X_i$ and $X'_j$ with its Kähler–Einstein metric normalized to have Ricci tensor equal to minus the metric. We use existence and uniqueness for smooth compact manifolds with ample canonical bundle by Aubin and Yau, also a special case of [Berman and Guenancia](https://arxiv.org/abs/1304.2087). The product metrics satisfy the same equation. On $P_0$ the two pullbacks coincide by uniqueness, since both projections are étale and $P_0$ is compact. The graph of $\theta$ acts by isometries fixing $u$.

Consequently the pointed Riemannian universal cover of $P_0$ identifies with the universal covers of $M$ and of $M'$ by pointed isometries. The maps from $P_0$ are surjective on both sides since their images are open and closed. The pointed lifts of the stabilizer action give a single action of $H$, viewed on the second side by $\theta$. Uniqueness of pointed lifts gives the group law.

By the de Rham decomposition theorem the complete simply connected cover has a unique decomposition into irreducible Riemannian factors up to permutation, with no Euclidean factor because its Ricci tensor is negative definite. In particular the isometries act on the finite set of these factors. See also [Foertsch and Lytchak](https://arxiv.org/abs/math/0605419) for uniqueness of metric product decompositions.

Let $b_i$ be the number of irreducible factors of the Riemannian universal cover of $X_i$. The resulting finite $H$-set is precisely
$$
 \coprod_i\ \coprod_{a=1}^{b_i}\Omega_i
$$
where each action is through the corresponding projection of $H$. Indeed the universal cover of a product is the product of the universal covers, and within an orbit of letters the base points coincide. Choose identical pointed covers for all those letters. The pointed lift of a permutation just permutes these copies, preserving the internal factor index. The same description holds on the second side. This step uses the negative Einstein metrics only on compact manifolds for existence and uniqueness.

For transitive nontrivial actions the distinct kernels of the orbit actions on this finite set are exactly
$$
 N_i=\prod_{j\ne i}G_j .
$$
The subgroup $G_i$ itself is the intersection of all the other distinct kernels, with empty intersection equal to $H$. Hence $\theta$ matches the individual subgroups. Any orbit with kernel $N_i$ recovers the transitive $G_i$-set $\Omega_i$. This works even for several identical factors, whose kernels inside the full group remain distinct.

## 3. Recovering the ground-field forms

For a matched subgroup $G_i$ its fixed locus upstairs has image
$$
 T_i=\Delta X_i\times\prod_{j\ne i}Q_{G_j}(X_j)
 \quad\text{in } Z .
$$
The diagonal maps by a closed immersion because the quotient is finite and taking finite group invariants is exact in characteristic zero. The comparison of stabilizers identifies the germs of the matched fixed loci in the smooth covers at $x$ and $x'$. Indeed both projections from $P_0$ are local analytic isomorphisms there intertwining the stabilizers. Composing with the maps to $Z$ shows that a nonempty analytic open of the first fixed locus maps into the second image. Such an open is Zariski dense in the irreducible fixed locus. Reversing the argument gives equality of the images. Both images are defined over the ground field, so this equality holds there by faithful base change.

Put $m_i=|\Omega_i|$. Taking sufficiently divisible Cartier multiples, the intrinsic divisor class on $T_i$ satisfies
$$
 K_Z|_{T_i}-K_{T_i}\sim_{\mathbb Q}
 (m_i-1)\operatorname{pr}_{X_i}^*K_{X_i}.
$$
Indeed the pullback from the selected quotient to the diagonal is $m_iK_{X_i}$ by the quotient canonical formula, and all other factors cancel. The other factors are proper geometrically integral, so the projective image given by a sufficiently divisible multiple is exactly $X_i$ by ampleness. Everything in this last step is over the ground field. This proves the theorem.

## 4. Actions with several orbits

We give the extension needed for a collection of $X_i$ which are geometrically isomorphic. Call an action on a nonempty finite set **indecomposable** if there is no partition into two nonempty invariant subsets for which the group is the full direct product of its two restriction images. All transitive actions have this property. An indecomposable action with at least two letters has no fixed letter. For example the same nontrivial transitive action repeated on two disjoint copies with a single diagonal group is indecomposable.

For products of these nontrivial indecomposable actions the finite $H$-set in §2 still determines each action. All $b_i$ have the same value $b$, known from the common geometric variety. Divide every orbit multiplicity by $b$ to recover the $H$-set $\Omega=\coprod_i\Omega_i$. It is faithful. Identify $H$ with its image in $\operatorname{Sym}(\Omega)$.

There is a unique finest splitting into independent permutation actions. For an invariant subset $A$ let $g_A$ agree with $g$ on $A$ and be the identity outside. Take the subsets $A$ for which $g_A\in H$ for every $g\in H$. They form a Boolean algebra, since $g_{\Omega\setminus A}=g g_A^{-1}$ and successive restrictions give intersection. The group is the direct product of its restrictions supported on the atoms, since each element is the product of these restrictions and the supports are disjoint. Any independent splitting has its parts in this Boolean algebra. Hence the atoms are exactly the sets $\Omega_i$ in an indecomposable presentation and the supported groups are the factors $G_i$.

The fixed locus argument still works. If the orbits of $G_i$ have sizes $l_1,\ldots,l_s$, the factor $\Delta X_i$ in $T_i$ is replaced by $X_i^s$, with one value repeated on each orbit. The divisor on the right in §3 becomes
$$
 \sum_{a=1}^s(l_a-1)\operatorname{pr}_a^*K_{X_i}
$$
pulled back from $X_i^s$. All coefficients are positive, so the intrinsic projective image is $X_i^s$. For the two labels with point counts zero and one this distinguishes them for every $s\ge1$. For labels with distinct prime counts $p_i$ it gives counts $p_i^s$, also distinguishing the labels. No general cancellation assertion for powers of arbitrary varieties is required.

## 5. Independent generators for all indecomposable actions

Fix $B\ge1$. Use the pair of [Cyclic powers](../CyclicPowers/README.md) with counts zero and one, or any finite list of labels with distinct prime counts from [Exact companions, §6](../ExactCompanions/README.md). For every nontrivial indecomposable action up to permutation conjugacy and every label take a resolution $R_G(X_i)$ of $Q_G(X_i)$ by resolving the common untwisted quotient equivariantly and then twisting. The diagonal action of the twisting group commutes with every permutation, so the construction and integral graph correspondences of [Cyclic powers, §1](../CyclicPowers/README.md) apply unchanged.

Over each number field $E$ of degree at most $B$ the classes of all these resolutions together are algebraically independent over $\mathbb Z$ even modulo the affine line. Indeed §§1–4 separate the stable birational classes of all monomials. The empty product is separated by dimension after non-uniruled cancellation. Now apply the additive stable birational measure of [Grothendieck companions, §1](../GrothendieckCompanions/README.md).

On their polynomial subring the kernel of base change to any one completion or to the algebraic closure is exactly the ideal generated by the differences between labels for each fixed action. The twists become isomorphic there. After identifying the labels, distinct monomials are still separated by §2 and the Boolean algebra argument of §4, without counting points. Any proposed isomorphism of canonical models can be tested over $\mathbb C$ by embedding a finitely generated field of definition of the data and the isomorphism into $\mathbb C$. The integral Chow motivic measure kills the same differences by the integral graph correspondences. One common finite splitting extension kills them all as well.

This statement uses smooth projective resolutions. For general permutation groups it does not require equality between the singular quotient class and its resolution class modulo the affine line. The restriction to indecomposable actions is necessary for this independence modulo the affine line, since independent actions on disjoint subsets give an actual product of quotients and hence birational smooth models.

## 6. The singular quotient classes themselves

In fact the same conclusions on independence and kernels apply to the collection of classes $[Q_G(X_i)]$ in place of the resolution classes. We make this replacement throughout, without adjoining the two collections as independent variables together.

For independence, give each variable weight equal to the dimension of its quotient. In a proposed relation replace every highest-weight monomial by the product of the corresponding resolutions. The difference consists only of classes of smaller dimension, by cutting out isomorphic dense opens. Under the stable birational measure such lower terms give combinations of classes represented in smaller dimension, by compactification, resolution and induction. They cannot cancel any of the highest-weight basis elements. Indeed a dominant rational map from a smaller variety times a projective space onto a non-uniruled product of resolutions would factor through the smaller variety, which is impossible. This is the [dimension argument for arbitrary models](../IndependentSymmetricPowers/README.md). The same reasoning works after identifying the labels over a completion or an algebraic closure, giving the exact kernels there.

The integral Chow measure comparison holds for the singular quotients by [equivariant resolution and induction](../KapranovSeries/README.md). It uses the original diagonal twisting group on the quotient. Neither argument requires a claim about the classes of the exceptional fibres of a resolution.

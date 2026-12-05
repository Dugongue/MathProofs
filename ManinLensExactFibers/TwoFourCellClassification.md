# Exact mapping-space classification for two–four cell quotients

Let $(X,A)$ be a finite CW pair with $X$ and $A$ simply connected and $A$ nonempty. Suppose the quotient $Z=X/A$ is obtained from a wedge of $d$ two-spheres by attaching $c$ four-cells. Fix an actual boundary map $a:A\to S^2$. Let $\mathcal E_\xi$ be the space of extensions with fixed pullback $\xi\in H^2(X;\mathbb Z)$ of the fundamental class of $S^2$. The theorem concerns each $\xi$ for which such an extension exists.

Let $r$ be the rank of the Steenrod square
$$
 \mathrm{Sq}^2:\widetilde H^2(Z;\mathbb F_2)\to\widetilde H^4(Z;\mathbb F_2).
$$
Set $U=\Omega^2 S^3$, $H=\operatorname{Map}_*(\mathbb{CP}^2,S^3)$, and $W=\Omega^4 S^3$.

**Theorem.** For every nonempty $\mathcal E_\xi$ there is a homotopy equivalence
$$
 \mathcal E_\xi\simeq U^{\,d-r}\times H^{\,r}\times W^{\,c-r}.
$$
In particular each feasible $\xi$ has exactly $2^{c-r}$ relative extension classes. At any extension the first two homotopy groups are
$$
 \pi_1(\mathcal E_\xi)\cong\mathbb Z^d\times(\mathbb Z/2)^{c-r},
 \qquad
 \pi_2(\mathcal E_\xi)\cong
 (\mathbb Z/2)^{d-r}\times(\mathbb Z/6)^r\times(\mathbb Z/12)^{c-r}.
$$
The homotopy type of a single component determines $d,c,r$. Indeed the free rank of $\pi_1$ is $d$, the three-primary rank of $\pi_2$ is $c$, and the torsion rank of $\pi_1$ is $c-r$. Thus, within this class, the triple $(d,c,r)$ classifies the component type and the type of each feasible primary fibre. The number of feasible primary classes is independent information.

## Proof

**Fixed-primary extensions and rotations.** Choose one extension $g$ in $\mathcal E_\xi$ and identify $S^2$ with $\mathbb{CP}^1$. The map $h\mapsto h\cdot g$ from $\operatorname{Map}_A(X,\mathrm{SU}(2))$, where $h=1$ on $A$, is onto $\mathcal E_\xi$. Equality of the pulled-back line classes gives a unitary line isomorphism from the line of $g(x)$ to that of the new map at each $x$. A unitary isomorphism of lines in $\mathbb C^2$ extends canonically to a determinant-one unitary transformation by applying the conjugate phase to the Hermitian perpendicular. This yields a lift. On $A$ the lift acts by a circle-valued scalar on the reference line, which has a continuous real argument since $A$ is simply connected. Extend that argument by Tietze and cancel the scalar on $A$ by right multiplication by the inverse reference-line rotation.

This orbit map has local sections in the compact-open topology. Using unit imaginary quaternions for $S^2$, the normalized quaternion $1-vu$ takes $u$ to $v$ when they are not antipodal, since $(1-vu)u=v(1-vu)$. At $u=v$ it is the identity. Thus any chosen lift $h$ of a map can be changed continuously to lifts of all uniformly close maps, remaining the identity on $A$. A fibre consists of all right multiplications by scalar rotations of the reference line, equal to one on $A$. The scalar functions have unique continuous real logarithms vanishing on $A$, by simple connectivity of $X$ and connectedness of $A$. This identifies the group of such functions with a real topological vector space. The identification is topological since a sufficiently small uniform change in the circle-valued function has a continuous principal argument. The base of the orbit bundle is metrizable in the uniform topology. Using a locally finite partition of unity, average local sections in the affine fibres via the logarithms. The affine transition functions are translations and so preserve weighted averages with weights summing to one. This provides a global section and proves the orbit map is a homotopy equivalence.

Accordingly
$$
 \mathcal E_\xi\simeq \operatorname{Map}_*(Z,S^3)
 \simeq \operatorname{Map}_*(\Sigma Z,B\mathrm{SU}(2)),
$$
where the second equivalence uses $S^3=\mathrm{SU}(2)\simeq\Omega B\mathrm{SU}(2)$ and based suspension–loop adjunction. The first argument is a relative form of the rotation method used for maps of three-manifolds. [Auckly and Speight, Lemma 19 and Theorem 5](https://arxiv.org/abs/hep-th/0411010)

**Suspension reduces the attaching maps to a binary matrix.** Let $C\colon\bigvee_c S^3\to\bigvee_d S^2$ be the attaching map. Its suspension has type $\bigvee_c S^4\to\bigvee_d S^3$. Projection to each $S^3$ identifies $\pi_4(\bigvee_d S^3)$ with $(\mathbb Z/2)^d$. Indeed the inclusion of the wedge into the product has no relative cells through dimension five, so induces an isomorphism on $\pi_4$. Taking components of $\Sigma C$ gives a binary matrix $M$ whose entries are the Hopf coefficients modulo two. Restrictions to one attached cell and projection onto one sphere identify the matrix with that of $\mathrm{Sq}^2$ in the cellular bases (up to transposition). More explicitly, for a fixed column first restrict to the subcomplex with that one four-cell and all two-spheres. Collapsing all but a specified sphere gives $S^2\cup_{k\eta}e^4$ where $k$ is the integral Hopf coefficient of the projected attachment. On this two-cell complex the square of the mod-two generator evaluates on the top cell as $k\bmod2$. To see this without choosing a Hopf-invariant convention, use the map of two-cell complexes induced by the identity on the bottom sphere and the degree-$k$ map on the attaching sphere, extending over the top disk into the cofiber of $\eta$. In $\mathbb{CP}^2$ the square is the top generator. Naturality gives the value in the projected complex and then in $Z$.

Reduce $M$ over $\mathbb F_2$ to the diagonal matrix with $r$ ones and all other entries zero. The elementary row and column changes lift to integral unimodular matrices and are realized by based self-homotopy equivalences of the corresponding wedges of $S^3$ and $S^4$. For example, every elementary addition is realized by a pinch followed by the relevant wedge inclusions, with inverse realized by subtraction, and permutations are actual homeomorphisms. The induced effects on $\pi_4(\bigvee_d S^3)$ are the binary elementary operations because projection computes this group entrywise. Taking cofibres therefore gives
$$
 \Sigma Z\simeq\bigvee_{d-r}S^3\ \vee\
                \bigvee_r\Sigma\mathbb{CP}^2\ \vee\
                \bigvee_{c-r}S^5.
$$
Each matched one is the suspended Hopf cell attachment, each unmatched sphere gives an $S^3$, and each unmatched cell gives an $S^5$. Mapping this wedge into $B\mathrm{SU}(2)$ and using suspension–loop adjunction proves the product formula.

The spaces $U,H$ are path-connected. For $H$, use the fibre sequence of Hopf precomposition and the surjection from $\pi_3(S^3)$ to $\pi_4(S^3)$ given by precomposition with $\Sigma\eta$. The space $W$ has two components by $\pi_4(S^3)=\mathbb Z/2$, and ordinary multiplication of based maps into $\mathrm{SU}(2)$ identifies their types. The groups for $U,W$ follow by adjunction from the usual low homotopy groups of $S^3$. For $H$, $[\Sigma\mathbb{CP}^2,S^3]\cong\mathbb Z$ and $[\Sigma^2\mathbb{CP}^2,S^3]\cong\mathbb Z/6$, using the suspended cofiber sequence. The first also follows since $\pi_4(S^3)\to\pi_5(S^3)$ by $\Sigma^2\eta$-precomposition is an isomorphism and $\pi_3(S^3)\to\pi_4(S^3)$ has kernel $2\mathbb Z$. [Kachi, Mukai, Nozaki, Sumita and Tamaki, Proposition 3.1 and low sphere groups](https://www.math.okayama-u.ac.jp/mjou/mjou43/_Kachi.pdf)

## Manin and Lens consequence

In the cell compiler with a private Hopf pair per arithmetic row, the guards and retained rows span independent columns of the mod-two Hopf matrix, so $r=c$. This identifies the algebraic reason why existing constructions retain exactly one relative class per arithmetic solution. For a compiler without guards the defect $c-r$ gives the complete multiplicity per feasible primary class, even when the unsuspended Whitehead part contains mixed arithmetic relations. Its positive homotopy type is determined by the same two-cell data. The two-stage computation does not decide which primary classes are feasible.

More concretely, for fixed $X,A$, every component of every nonempty extension space into $S^2$ has the same type, including when the exact boundary map $a$ changes. Thus loose comparisons between different markings on the same pair that use only the positive homotopy groups of one extension component cannot see the arithmetic. The number of primary classes, or the maps between components induced by changes of source, can still encode it. For the simultaneous deletion maps of the guarded construction the actual factor map is the bottom-sphere restriction $H\to U$, established by the parameterized Whitehead-product filling and the coordinate shear.

The one-top-cell suspension split is the classical simply connected four-dimensional Poincaré-complex case, with the suspended Hopf cell appearing exactly when its binary column is nonzero. The relative extension formula above combines the rotation bundle with simultaneous reduction of an arbitrary matrix of top cells. [Tse Leung So, Proposition 2.13](https://arxiv.org/pdf/1609.02486#page=12)
The proof uses the same product filling as PaperLib's whiteheadBoundaryMap_nullhomotopic_of_hSpace and the ordinary homotopy fibre of $\eta$-precomposition. The orbit bundle and the suspended splitting are written. The new scope is the full homotopy type, the allowance of impure Hopf matrices in arbitrary two–four cell quotients, and the uniform multiplicity formula $2^{c-r}$. [PaperLib Whitehead boundary filling](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/AlgebraicTopology/Homotopy/WhiteheadProduct.lean) · [PaperLib fibre sequence](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/AlgebraicTopology/Homotopy/FiberSequence.lean)

# Rational sections with prescribed local solubility over a function field

Fix $b\ge1$. Assume the [integer definition over the rationals](https://arxiv.org/abs/2611.16130). In the [companion section theorem, §6](../LocalCompanions/README.md) one may impose all of the following requirements at once, with the two section tests still independently prescribed.

For every rational value of the parameter $t$ and every level, consider the generic fibre over $\mathbb Q(s)$ in that construction.

* It has a point over $\mathbb Q_v(s)$ at every place of the constants, and over the completion of $\mathbb Q(s)$ at **every closed point of the base line of degree at most $b$**.
* The latter assertion even holds over the corresponding henselizations. Above every such closed point the original family has a point over its residue field.
* One can also require the conclusion for every Gauss extension of a finite prime valuation to $\mathbb Q(s)$ after arbitrary changes of rational coordinate, and for the completions at all rank-one nonarchimedean valuations restricting nontrivially to $\mathbb Q$.
* A single constant cubic extension gives a point, and the generic index is one.

Here $b$ is chosen before constructing the family. We do not assert local solubility at closed points of unbounded degrees on this one family.

## 1. One replacement for the auxiliary family

Let $P$ be the projective space of binary forms of degree $b$. Let $\mathcal I\subset P\times\mathbb P^1$ be the incidence of a form and a root. We need a projective morphism $W\to P$ with the following two properties.

1. Every rational point of $P$ has a rational lift.
2. Every $\mathbb Q(s)$-point of $W$ has constant image in $P$.

Use one affine witness scheme parametrizing nonzero integer tuples of length $b+1$, with existential witnesses for their coordinates. Require nonvanishing of the tuple by an auxiliary linear combination equal to one. Map to $P$ by the tuple itself. Compactify its graph, keeping the affine open and its coordinates, and use [Poonen, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2) on that open. This gives a projective $W$ with all rational points mapping into the original open and with lifts of all rational witnesses. Clearing denominators proves the first assertion.

A rational map from the line to $W$ is defined on a dense open. Composing with the map to the graph closure, it lands generically in the original open because its rational specializations do. Thus every coefficient is a rational function taking integer values at all but finitely many rational inputs. On a real interval without poles this forces constancy by continuity and density. The tuple is nonzero, proving the second assertion.

Use the projection
$$
 D=W\times_P\mathcal I\longrightarrow\mathbb P^1_s .
$$
There is no rational section. The generic coordinate $s$ cannot be a root of a nonzero constant binary form. Yet above every closed point of degree $d\le b$ choose a defining form of degree $d$ and multiply by a form of degree $b-d$ to obtain a rational point of $P$. Its rational lift to $W$, together with the chosen root in its residue field, is a point of $D$. This includes infinity.
## 2. Smooth lifting at all the specified places

Use this $D$ in place of the auxiliary family in §6 of the companion theorem, with trivial group action. The proof of the generic negative test only uses the absence of a rational section and is unchanged. Every positive test is still supplied by a constant witness. The generic zero-cycle and the sections over the completions of the constants come from the same fixed finite block of degrees three and five. Every rank-one nonarchimedean completion restricting nontrivially to the constants contains the completion of those constants at a finite prime, hence has a point of the constant finite block. No algebraic independence over the completed constants is required.

For the horizontal places smoothness at the specified parameters is essential. Fix a rational prime $p$. In each base line take a homogeneous form $g$ of common sufficiently large even degree which is strictly positive on nonzero real vectors and a unit on normalized integral coordinates in all extensions of $\mathbb Q_p$ of degree at most $b$. As in [Smooth extensions, §4](../SmoothExtensions/README.md), lift the norm on a two-dimensional subspace of the degree-$l$ residue extension for a prime $l>b+2$. Square this lift and add $p$ times the sum of the two $2l$-th powers. Take a sufficiently large power. The unit assertion follows by linear disjointness after any residue extension of degree at most $b$. Equalize base degrees before choosing matrix size.

Use the product of the two forms in place of the real denominator. Start at the invariant smooth matrix $G$ independent of the base and multiply by this product. At real base values its normalization is $G$. At the indicated local base values the same normalization divides only by a unit. Thus geometric smoothness of all incidence fibres of expected dimension persists simultaneously at all these values in a real and a $p$-adic neighbourhood of the initial coefficients. For the latter take a principal open of the good coefficient locus containing $G$ and keep its defining polynomial nonzero by uniform smallness on normalized coordinates.

Choose the nonzero scalar of the prescribed slice perturbations small in both topologies. In the remaining affine space of invariant variations vanishing on the prescribed slices, rational coefficients in both neighbourhoods can be chosen in the dense open giving smooth total spaces by weak approximation. Geometric smoothness passes to every twist since the twists are geometrically isomorphic over the unchanged base. Completion at a place above $p$ now gives geometric smoothness of the fibres at every pair with coordinate field of degree at most $b$.

At the closed point of the $s$ line and the fixed rational $t$, use the residue-field witness in $D$ at the distinguished slice, with the last block and coordinate flag. This is a point in the smooth locus of the morphism by the relative Jacobian criterion just established. Smooth lifting to the henselian local ring and passage to its fraction field give the asserted local points. No smoothness of $D$ was needed.

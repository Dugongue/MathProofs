# Bilinear constraints on connected rational varieties

We give a version of [the bilinear isomorphism problem](../ActualBilinearIsomorphisms/README.md) in which **every unknown and every scheme compared for isomorphism is a smooth projective geometrically integral rational variety over the rationals**. Isomorphisms in the constraints are unmarked. There are two operations, taking the disjoint union or Cartesian product of recovered blowup centres and then blowing up a new projective space. Dimensions are unbounded.

## 1. Recovering centres

Let $Z$ be a disjoint union of $r\ge2$ positive-dimensional smooth projective geometrically integral schemes $Z_i$ over a characteristic-zero field. Embed them disjointly in $\mathbf P^N$ with every codimension at least three. Write $V$ for the blowup, $H$ for the pulled back hyperplane class and $E_i$ for the exceptional divisors.

**Lemma.** Every isomorphism of two such varieties carries exceptional divisors to exceptional divisors and descends to a projective linear isomorphism carrying the embedded centres onto each other.

Indeed the rational Picard space has basis $H,E_1,\ldots,E_r$ by restriction off the exceptional locus and intersection with lines of the exceptional fibres. In the rational Chow ring the classes
$$
 H^2,\qquad HE_i,\qquad E_i^2
$$
are linearly independent. Pushforward isolates the first coefficient since the centres have codimension at least three. Restriction to a projective fibre of $E_i$ then isolates the coefficient of $E_i^2$ by the square of the hyperplane class. Restriction to $E_i$ itself now detects $HE_i$ by the projective bundle formula since the hyperplane class on $Z_i$ is nonzero. Products $E_iE_j$ vanish for distinct indices.

For $D=aH+\sum b_iE_i\ne0$ consider multiplication by $D$ from the rational Picard space to codimension two. If $a\ne0$ the kernel is zero by comparing first $H^2$ and then the $HE_i$. If $a=0$, the kernel is spanned by exactly the $E_j$ with $b_j=0$. Thus the lines of maximal kernel dimension $r-1$ are exactly the individual exceptional lines. The integral Picard group has the same basis integrally by the restriction argument. Effectivity selects the positive primitive generators, since an effective divisor of hyperplane coefficient zero must be exceptional. Each $E_i$ is the unique effective representative of its class by the same reasoning.

An isomorphism pulls back the other hyperplane to $H+\sum b_i E_i$ since it preserves the exceptional basis and the positive direction on the quotient. Nefness on exceptional fibre lines implies $b_i\le0$. The inverse isomorphism gives the opposite inequalities after permutation. Thus $H$ is preserved, and its complete linear system is the blowdown by the projection formula. This proves the lemma.

## 2. Two geometric operations

Fix a positive integer $m$. Take any nonempty finite disjoint union $Z$ of smooth projective geometrically integral positive-dimensional varieties with $mK$ very ample on each. Embed two copies of $Z$ by the complete $m$-canonical system of their disjoint union. The separate components occupy disjoint coordinate subspaces since the section spaces sum directly. Enlarge the ambient vector space by three unused coordinates and blow up the embedded union. Call the result $V(Z)$. It is smooth projective and rational since the blowdown is an isomorphism over a dense open of projective space.

Every isomorphism of inputs induces a projective equivalence of the centres and an isomorphism of the resulting varieties. Conversely the lemma recovers the abstract doubled union from the unmarked variety, and halving each isomorphism multiplicity recovers $Z$ up to isomorphism. This also works after any field extension. Thus the rules
$$
 V(Z)\boxplus V(W)=V(Z\sqcup W),\qquad
 V(Z)\boxtimes V(W)=V(Z\times W)
$$
are well-defined on these abstract isomorphism classes. The product uses the Segre embedding on the underlying canonical systems, by the product formula for canonical bundles and their sections. Both rules preserve the domain. Equivalently one can use embedded presentations for the constructions and discard all markings before testing the results.

The number $\nu(V(Z))$ of components of $Z$ having a rational point equals half the number of exceptional prime divisors having a rational point, since they are projective bundles. It takes the two operations to addition and multiplication. For multiplication use geometric integrality of each component and the point criterion for a product.

## 3. The undecidable family

Take $m$ sufficiently divisible for the two canonically polarized varieties $X_1,X_0$ in [the isomorphism reduction](../ActualBilinearIsomorphisms/README.md). For every nonzero integral bilinear map use exactly its finite templates there, replacing the two constants by $V(X_1),V(X_0)$ and replacing disjoint union and product by $\boxplus,\boxtimes$. Ignore identically empty rows. In every other row the signed pair expansion has nonempty sides.

Existence of witnesses in the domain of §2 is computably enumerable complete on these input codes. Indeed any integral solution supplies witnesses by applying $V$ to the unions in the cited proof. Conversely apply $\nu$ to both sides and subtract within each pair. The distinguished pair has difference one, so an isomorphism solution gives an integral solution. This uses only the cited integral theorem and the intrinsic recovery above.

Even restricting each unknown pair to centres formed from the two fixed types in equal total counts on the two sides leaves the same decision problem. Under this restriction every assignment gives local isomorphisms over every completion and over one fixed finite extension. This follows by compatibility of the construction with extension of scalars and the corresponding comparisons for the centres. The integral Chow motives of the two varieties compared in each row are also isomorphic. Their ambient dimensions and centre codimensions agree, and the integral blowup formula adds to the projective space motive the same twists of the isomorphic centre motives. In fact both sides in each comparison are rational of the same dimension, so even their global birational equivalence is automatic.

This result concerns existential systems for the two specified operations. It retains the unbounded component counts inside the recovered centres. It gives no undecidability conclusion for individual isomorphism tests or for systems using only ordinary Cartesian products of connected varieties.

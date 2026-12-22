# Three decision problems for pairwise disjoint lines

These are informal deductions from the following manuscript results, taken as hypotheses. In particular the descriptive complexity conclusions depend on the indicated constructions.

* [Lines on complete intersections](../LinesOnCompleteIntersections/Proof.md), Theorem A and its proof, supplies smooth complete intersections of any chosen positive codimension containing the Segre–Veronese embedding of $W\times\mathbb P^1$ by bidegree $(2,1)$, for any projective $W$ over $\mathbb Q$. All lines are the fibres, with line scheme $W$. We use the unprojected embedding, increasing the original ambient space of $W$ as needed.
* [Arithmetic and automorphisms from rational chains](../ArithmeticFromRationalChains/ArithmeticFromRationalChains.md), opening theorem (1)–(3) and the graph construction with scalar edges, supplies the arithmetic family and the word equivalence used below.
* [One smooth quartic](../AnalyticallyCompleteGeodesicsOnOneQuartic/README.md), opening theorem, supplies the quartic $T$, its marked conic and the complexity of geodesic rays of lines.

For $a\ge2$, join two distinct lines of a variety if they are rulings of a common split rational normal scroll $S(a,a)$ contained in the variety. This means the image of $\mathbb P^1\times\mathbb P^1$ by the complete system of bidegree $(a,1)$ followed by a linear inclusion. Work over the chosen field throughout.

## 1. Analytic completeness with quartic scrolls

For every positive codimension there exists one smooth complete intersection $X$ over $\mathbb Q$ whose geometric lines are pairwise disjoint, with a rationally parametrized curve of lines on which the existence of a geodesic ray for $S(2,2)$ adjacency is complete analytic over the reals. On a computable sequence of rational lines the ray test is $\Sigma^1_1$-complete over both the rationals and the reals, with the same answers. Every line of this sequence starts arbitrarily long finite geodesics over both fields.

**Proof.** Take the projective graph variety $Z$ of the arithmetic construction, including its two scalar edges, and put $W=Z\times T$ embedded by the second Veronese on $Z$, the given embedding on $T$ and then Segre. Apply Theorem A to $W$ to obtain $X$. The extra factor $Z$ will be used in the next theorem.

On the line scheme $W$ the Plücker bundle is $\mathcal O_W(4)$ in the chosen embedding. Indeed the two spanning vectors of the line are copies of the quadratic Veronese vector in separate blocks, so their exterior product has degree four with no common zero. The ruling map of $S(a,a)$ has Plücker degree $2a$ by the same computation. Consequently every $S(2,2)$ in $X$ gives a map of degree one to $W$. Its degrees in the original embeddings satisfy $2d_Z+d_T=1$. It is therefore constant in $Z$ and traces a line on $T$. Conversely every such line at fixed $Z$ gives exactly the required scroll, since all quadrics on a linear subspace extend to the ambient space.

For any fixed rational vertex of $Z$, the entire graph on the corresponding slice is thus the point graph of $T$ with adjacency by lines, and no edge leaves the slice. Graph distances and geodesics agree exactly. The correspondence and its inverse on the slice are algebraic over the rationals, hence continuous on real points and effective on rational marks. Apply the quartic theorem to its conic and dyadic marks. $\square$

## 2. Universal finite reachability on one integral Chow class

On the **same** $X$, there is a computable sequence of rational lines, all equal in $\mathrm{CH}_1(X)$, on which finite connectivity by $S(8,8)$ scrolls is universal among computably enumerable equivalence relations. The relation on these indices is unchanged under every characteristic-zero field extension. Even allowing arbitrary chains of rational curves in the line scheme gives precisely the same equivalence.

**Proof.** Recall the specific graph input. Its vertices include $B_0=E^8$ with the other factors set to their origins. The word vertices $x_w=A_w b$ are computable rational points. Two are connected by a walk exactly when the words have the same image in the fixed finitely presented group with universal word equality. The graph construction proves this over every extension by clearing the scalar factors in a walk. It also proves that every rational curve in $Z$ is constant or stays in one edge image. Between distinct endpoints these images are plane conics with the split parametrization of degree two. Thus arbitrary rational chains between the word vertices give exactly word equality.

Fix one rational mark on $T$ and take the lines indexed by $(x_w,\mathrm{mark})$. Each nontrivial edge conic of a witnessing walk has degree four in $W$. Its image in the bidegree $(2,1)$ construction gives the full $S(8,8)$ scroll. Indeed the degree-two parametrization uses all binary quadrics, the second Veronese therefore spans all binary quartics, and the last quadratic system spans all binary octics. Conversely each scroll gives a rational curve of rulings on $W$, which projects to a rational curve or a point on $Z$. This proves both equivalence assertions.

For the cycle assertion let $j:B_0\to Z$ be the vertex inclusion. For $x\in B_0(\mathbb Q)$ the function

$$
F(t)=[j(tx)]-[j(0)]=\sum_{i=1}^8 c_i t^i
$$

in $\mathrm{CH}_0(Z)$ for nonnegative integers $t$ has this expansion by multiplying the eight identities $[t x_i]=[0]+t([x_i]-[0])$ on the elliptic curve and pushing forward. Scalar edges give $F(2t)=F(t)$ and $F(Mt)=F(t)$, where the second scalar $M$ is a multiple of $8!\prod_{i=1}^8(2^i-1)$ (one may choose this multiple in the graph construction). In the falling factorial basis, the $i$th difference at zero of the zero function $F(2t)-F(t)$ kills its $i$th coefficient after multiplication by $i!$. The integral unitriangular basis change shows $8!(2^i-1)c_i=0$ for all $i$. Hence $F(1)=F(M)=0$. Taking the exterior product with the fixed mark and the fundamental cycle of $\mathbb P^1$, then pushing into $X$, gives the asserted integral equality of lines. $\square$

## 3. A change of theory in a smooth family of pairs

In every positive codimension there is a smooth projective family of complete intersections over an open neighbourhood of zero in the rational affine line, with smooth relative line scheme and pairwise disjoint geometric lines in each fibre. Expand the field by the binary predicate on Plücker points of being joined by a finite chain of rational curves **in the line scheme**, false outside that scheme. At zero the full theory over the complex numbers is many-one equivalent to true arithmetic, and over the reals to full standard second-order arithmetic. At every nonzero rational parameter after shrinking, both theories are decidable. The complex pairs consisting of the ambient fibre and the union of its lines are all diffeomorphic.

**Proof.** Take the smooth projective family $Y$ from (1)–(3) of the arithmetic theorem, shrinking away the finitely many possible nonhyperbolic parameters other than zero. Embed it relatively in a fixed projective space. Embed $S=Y\times\mathbb P^1$ by the same bidegree $(2,1)$ construction. At zero choose the equations of Theorem A of sufficiently high degrees that the ideal sheaf of $S_0$ has vanishing first cohomology in each degree. These choices are simultaneous by Serre vanishing and the arbitrarily large degrees allowed there.

The ideal of $S$ is flat over the base by the exact sequence with flat ambient and quotient. Cohomology and base change therefore lifts the chosen sections locally around zero. Their common zero scheme is a smooth family of the required dimension after shrinking, by the relative Jacobian criterion and properness. The relative line scheme contains $Y$ as a closed subscheme by the ruling embedding. Its ideal restricts to zero at the central fibre because the quotient is flat and the central inclusion is an isomorphism. Nakayama's lemma and properness remove its support after a further shrinking. Thus the relative line scheme is exactly $Y$ and its swept locus is $S$ throughout.

At zero the two predicate presentations translate effectively in both directions by the rationally defined ruling isomorphism. The cited arithmetic theorem gives the exact degrees. Elsewhere Brody hyperbolicity rules out nonconstant complex rational curves, hence also real ones. The predicate reduces to equality on a rationally defined algebraic set at each rational parameter, so field quantifier elimination suffices. Finally the two proper smooth submersions on complex points give local triviality of the pair. Lift base vector fields tangent to the smaller family there and extend the lifts by a partition of unity, preserving their projection. Properness permits transport along compact paths, and the punctures removed from the complex affine line leave it path connected. $\square$

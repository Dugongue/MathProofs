# Positive liftings of sphere restrictions and their exact multiplicativity defect

Let $i:S^2\hookrightarrow M$ be one of the effective markings of the [fixed closed simply connected six-manifold](../DecemberTheoremsAndApplications/SphereRetractions.md). Use complex continuous functions with the uniform norm. For the restriction $q:C(M)\to C(S^2)$, seek a unital positive linear map $T:C(S^2)\to C(M)$ with small errors
$$
 E(T)=\|qT-I\|,\qquad
 D(T)=\sup_{\|f\|,\|g\|\le1}\|T(fg)-T(f)T(g)\|.
$$
The first norm is the operator norm. One may instead take each supremum over all matrix sizes, acting entrywise by $T$ and using the uniform matrix operator norm.

**Theorem.** For $0\le\epsilon\le2$ the minimum of $D(T)$ subject to $E(T)\le\epsilon$ is zero if the sphere is a retract. Otherwise it is
$$
 \begin{cases}
  1 & 0\le\epsilon\le1,\\
  \epsilon(2-\epsilon)&1\le\epsilon\le2.
 \end{cases}
$$
The same maps attain these minima simultaneously at every matrix size. In particular the two values for an exact positive lifting are zero and one. Distinguishing them is undecidable, with the zero case computably enumerable complete on the given family.

Every marking also permits exact lifting by averaging two points with equal weight. The unordered pair varies continuously. In a negative instance **every** such pair must be antipodal somewhere. If the two points must instead vary continuously as individually labelled maps, the least possible restriction error is one. More generally, with $n$ labels and prescribed constant positive weights $w_j$ summing to one, the least error in a negative instance is $2\max_j w_j$.

## The defect at a probability measure

By the [Riesz–Markov theorem](https://people.clas.ufl.edu/sam/files/notes-B-2025-03-14.pdf#page=22), write $Tf(x)=\int f\,d\mu_x$ for a weakly continuous family of probability measures on the sphere. This also gives positivity at every matrix level. For $s\in S^2$ the norm of $\mu_{i(s)}-\delta_s$ equals $2(1-\mu_{i(s)}(\{s\}))$. Indeed the atom cancels part of the point mass and the remaining two measures are mutually singular. Equivalently one can approximate the two signs by continuous contractions in the integral. Integration gives the same upper bound at every matrix level, and scalar multiples of the identity give the lower bound. Thus
$$
 E(T)=2\sup_s(1-\mu_{i(s)}(\{s\})).
$$

For one probability measure $\mu$ let $p=\sup_s\mu(\{s\})$. Its multiplicativity defect at **each** matrix size is
$$
 d(\mu)=1-\max(0,2p-1)^2.
$$
Here and below $D(T)=\sup_x d(\mu_x)$ by interchanging suprema.

For the upper bound write $\mathbb E$ for expectation under $\mu$. If $F,G$ are matrix contractions, test $\mathbb E(FG)-\mathbb E(F)\mathbb E(G)$ against unit vectors $u,v$. Cauchy–Schwarz bounds its absolute matrix coefficient by the product of the standard deviations of $F^*u$ and $Gv$, with variance $\mathbb E\|Z-\mathbb EZ\|^2$. Each variance is at most one. If $p>1/2$, the unique heavy atom $b$ has mass $p$. For either vector function $Z$, use the constant $(2p-1)Z(b)$ in place of the minimizing mean. This bounds the variance by
$$
 p(2-2p)^2+(1-p)(2p)^2=4p(1-p).
$$

For the lower bound use scalar functions $f,\bar f$. When $p>1/2$, take the sign which is one at $b$ and minus one elsewhere. Its variance is $4p(1-p)$. When $p\le1/2$, for every $\eta>0$ there is a finite Borel partition into pieces of mass at most $1/2+\eta$. Indeed every point has an open ball of that mass or smaller by continuity from above. Take a finite subcover and disjointize. Assign one complex phase per piece so that the mean has modulus at most $2\eta$. For lengths summing to one, vectors in the plane of those lengths can have resultant of length $\max(0,2L-1)$ where $L$ is the longest length. To see this, the attainable lengths form an interval by connectedness. Starting with one length and adjoining a segment of length $a$ changes an interval $[l,h]$ to $[\max(0,l-a,a-h),h+a]$ by the triangle inequalities. Induction gives the stated minimum.

In both arguments the finite-valued phase functions can be approximated in $L^2(\mu)$ by continuous contractions. Keep compact subsets of the pieces losing arbitrarily little total mass, then use continuous cutoffs on disjoint neighborhoods of these compact sets. Their phase-weighted sum works. Passing to the limit gives the lower bound, including the borderline $p=1/2$.

## The tradeoff

If $D(T)<1$, every measure has a unique atom of mass greater than $1/2$. Its location $r(x)$ is continuous. For any open neighborhood of $r(x)$ integrate a continuous cutoff supported there, between zero and one and equal to one at $r(x)$. The integral stays above $1/2$ nearby, forcing the nearby heavy atoms into that neighborhood.

If there is no retraction, $r(i(s))\ne s$ for some $s$. The mass $p$ at that heavy atom satisfies
$$
 1/2<p\le1-\mu_{i(s)}(\{s\})\le\epsilon/2.
$$
This is impossible for $\epsilon\le1$. Otherwise $D(T)\ge4p(1-p)\ge\epsilon(2-\epsilon)$. The same lower bounds hold trivially when $D(T)=1$.

For attainment, the marked sphere has a neighborhood retraction since it is a subpolyhedron. Compose it with $i^{-1}$ to obtain $b:U\to S^2$. Take a continuous cutoff $\chi$ supported in $U$, equal to one on the sphere, with $0\le\chi\le1$. Fix $z\in S^2$ and set
$$
 \nu_x=\chi(x)\delta_{b(x)}+(1-\chi(x))\delta_z
$$
using just $\delta_z$ off $U$. This gives an exact positive lifting for the first interval. For the second use $\mu_x=(1-\epsilon/2)\nu_x+(\epsilon/2)\delta_z$. The atom at $z$ has mass at least $\epsilon/2$, giving the desired upper bound. In the retract case the point masses at a retraction give both errors zero.

## Equal weights without labels

In fact for every $n\ge2$ there is a continuous map $H:M\to\operatorname{SP}^n(S^2)$, the space of unordered $n$-tuples with repetitions, satisfying $H(i(s))=[s,\ldots,s]$. Fix a basepoint $z$ and let $j(s)=[s,z,\ldots,z]$. In $\pi_2$ the diagonal into $(S^2)^n$ has all coordinates one. Under the quotient to the symmetric product each coordinate inclusion becomes $j$, so the repeated-point map represents $n[j]$. This is also the class of $j$ composed with a degree $n$ map of $S^2$ by the [degree calculation for spheres](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=369).

The six-manifold degree theorem supplies $g:M\to S^2$ of restriction degree $n$ in both cases. Its restriction is homotopic to the chosen based degree $n$ map. Thus $j\circ g$ has restriction homotopic to the repeated-point map. Homotopy extension for the marked subpolyhedron gives $H$. Averaging $f$ over $H(x)$ gives the exact lifting since the average is symmetric and continuous.

For $n=2$, if none of the pairs were antipodal, normalizing their vector sums in $\mathbb R^3$ would give a retraction. In particular the extremal spread in negative instances is already forced within this two-point class.

## Fixed weights with labels

Now impose $Tf(x)=\sum_j w_j f(r_j(x))$ with continuous maps $r_j:M\to S^2$. In a negative instance every $r_j$ misses the identity at some marked point. There the error is at least $2w_j$ by the point-mass formula.

Conversely choose disjoint closed disks $B_j$ on $S^2$. For each $j$ take a degree zero map equal to the identity off the interior of $B_j$. For instance identify the complementary closed disk with a planar unit disk and extend its boundary parametrization over $B_j$ by coning into that same disk. The resulting sphere map has image in the complementary disk, hence is nullhomotopic. Extend it over $M$ by starting from a constant map and applying homotopy extension. At any marked point at most one of these maps differs from the identity, giving the matching upper bound. In the retract case use the same retraction for every label.

Consequently equal weights give error $2/n$ in every negative instance, tending to zero without ever vanishing for a finite labelled family. Two unlabelled points already give zero restriction error. These conclusions concern the full operator norm on the unit ball, with the same values for matrix tests.

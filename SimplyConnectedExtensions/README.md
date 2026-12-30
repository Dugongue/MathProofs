# Simply connected schemes at every extension dimension

The arithmetic input below is a uniform point bound for **one fixed genus-two curve**. We use it to construct arbitrarily large smooth simply connected projective varieties of general type with exactly one point over every field in a bounded-degree class. Substituting these into the linear extension construction makes every level simply connected simultaneously.

## 1. The input and the result

Fix $b\ge1$. Let $D$ denote the smooth projective model of
$$
 y^2=x^5+1 .
$$
We assume the following uniform statement, denoted by $\mathrm U_b$.

> There exists a positive integer $N$ such that $\#D(K)\le N$ for every number field $K$ of degree at most $2b$ over $\mathbb Q$.

This is a special case of the uniform boundedness statement for curves attributed to Alpöge and an anonymous collaborator, recorded in [the mathematical statement guide](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). For a classical implication from Lang's conjecture see [Pacelli, *Uniform boundedness for rational points*](https://arxiv.org/abs/alg-geom/9601004). We keep $\mathrm U_b$ explicit as an external hypothesis. We use neither a numerical bound nor a height estimate. Finiteness over each individual field alone would not justify the step where $N$ is fixed before the dimension.

Call $F$ admissible if it has degree at most $b$ over a purely transcendental extension of $\mathbb Q$ in finitely many variables, including zero variables.

**Auxiliary theorem.** Under $\mathrm U_b$ there are smooth geometrically integral projective varieties $A$ over $\mathbb Q$ of arbitrarily large dimension, with ample canonical bundle and trivial geometric fundamental group, and a point $a_0\in A(\mathbb Q)$ such that $A(F)=\{a_0\}$ for every admissible $F$. The complex manifolds are simply connected in the ordinary topology.

**Extension theorem.** Under the same hypothesis take a projective scheme $B$ over $\mathbb Q$ and any projective morphisms $Y_i\to B$ for $1\le i\le n$. On a single smooth rational Fano cubic $C/\mathbb Q$ there is a closed immersion of $B$ into a scheme of linear spaces $t\mapsto L_t$. Let $I_k(t)$ parametrize all linear spaces containing $L_t$ in $C$ of dimension $\dim L_t+k$.

* For all admissible $F$, all $t\in B(F)$ and $1\le k\le n$,
$$
 I_k(t)(F)\ne\varnothing
 \quad\Longleftrightarrow\quad
 Y_j(t)(F)\ne\varnothing\ \text{for some }j\ge k .
$$
* On a single open $U\subset B$ containing all real and all admissible points, these schemes are smooth projective over $U$ with geometrically integral, simply connected, canonically polarized fibres of arbitrarily large dimension. There are no larger extensions.
* For every number field $K$ and $t\in U(K)$ each fibre has index one and a nonempty étale Brauer–Manin set. Any adelic point of the fibre orthogonal to its Brauer group automatically survives étale Brauer–Manin descent.

These are actual successive dimensions of linear spaces in $C$. The variant in [Smooth extensions, §8](../SmoothExtensions/README.md) made the first level simply connected by replacing it with a complete intersection of quadrics carrying a rational point. Here the first level can itself carry an arbitrary rational point test, subject to the displayed nesting.

## 2. A smooth resolution of the diagonal quotient

The involution $\iota$ sending $y$ to $-y$ has six fixed points, the five finite branch points and the point at infinity. Its quotient is the $x$-line completed to $\mathbb P^1$. In particular $D$ has genus two by Riemann–Hurwitz. Take an integer $R>N+4$, to be enlarged as desired, and use the **single diagonal involution** $\sigma$ on $D^R$. Its fixed scheme $\Omega$ consists geometrically of the tuples of fixed points. Blow up $\Omega$ and take the quotient by the lifted involution:
$$
 X=\operatorname{Bl}_{\Omega}(D^R)/\langle\sigma\rangle .
$$
This is projective and geometrically integral over $\mathbb Q$. Write $E$ for the image of the exceptional divisor. Off $E$ the quotient is covered by $D^R\setminus\Omega$ by a finite étale map of degree two.

It is smooth also on $E$. At a geometric fixed point one can take local parameters on each curve negated by the involution, by subtracting the involute of a parameter and dividing by two. This works since the derivative at a simple branch point is $-1$. In a blowup chart the coordinate along the exceptional normal is negated and the ratios are fixed. The quotient replaces this normal coordinate by its square, giving a regular chart in completed local coordinates. Each geometric exceptional component is a projective space $\mathbb P^{R-1}$ with normal bundle $\mathcal O(-2)$. The rational tuple with all entries $(0,1)$ gives a point $a_0\in X(\mathbb Q)\setminus E$.

## 3. Why the resolution is simply connected

Work over $\mathbb C$. Fix a base point $z$ on $D$ away from the branch points. Let $\Delta$ consist of homotopy classes of paths from $z$ to either $z$ or $\iota z$, with multiplication by concatenation after translating the second path by the endpoint involution of the first. It maps by parity to $\mathbb Z/2$, with kernel $\pi_1(D,z)$. It has the presentation
$$
 \Delta=\langle x_1,\ldots,x_6\mid x_i^2=1,\ x_1\cdots x_6=1\rangle ,
$$
where each $x_i$ has odd parity. Indeed before filling the punctures, path lifting identifies the path group with the fundamental group of the six-punctured sphere. Filling in upstairs kills exactly the conjugates of the squares of the peripheral loops. The paths representing $x_i$ can be taken to go from $z$ to a fixed point along an arc and then to $\iota z$ along the involute of the reversed arc, by shrinking the lifted peripheral half-turn.

The fundamental group of $X\setminus E$ is the subgroup of $\Delta^R$ consisting of tuples of equal parity. To see this, lift a loop in the quotient to a path from the base tuple to itself or its diagonal translate. Removing $\Omega$ does not change relative path classes between the chosen endpoints in $D^R$, by transversality of paths and homotopies to the finite set of real codimension $2R\ge4$. In the full product the paths and homotopies are coordinatewise.

Inclusion of $X\setminus E$ surjects onto $\pi_1(X)$ by general position. For every choice of indices $j_1,\ldots,j_R$, the tuple
$$
 (x_{j_1},\ldots,x_{j_R})
$$
dies in $\pi_1(X)$. In fact take the product of the chosen arcs to the corresponding fixed tuple and then the translate of the reversed path. In a small invariant ball at that tuple replace the passage through its centre by a half-turn from a nearby vector to its negative, using the local parameters of §2. This does not change the path class in the full product. Its quotient is a conjugate of a loop in a punctured exceptional neighbourhood. That loop contracts in the full neighbourhood, which retracts onto $\mathbb P^{R-1}$.

Taking differences of two such tuples differing in just one slot kills each $x_i x_j^{-1}$ in that slot. Their normal closure in $\Delta$ is the entire parity kernel, since identifying all generators leaves precisely $\mathbb Z/2$. Conjugation in each coordinate is available because the equal-parity subgroup projects onto each $\Delta$. Thus the whole product of the parity kernels dies. The remaining diagonal parity quotient is killed by any one of the odd tuples above. This proves $\pi_1(X)=1$.

## 4. Bounded-degree points lie on small sets away from the exceptional divisor

Suppose $K$ is a number field of degree at most $b$ and $P\in(X\setminus E)(K)$. The fibre of the free double cover has a point over some extension $K'/K$ of degree at most two. All $R$ entries of the lifted tuple belong to **the same** $D(K')$. By $\mathrm U_b$ there are at most $N$ distinct entries.

For each partition of the $R$ coordinates into at most $N$ blocks, take the partial diagonal in $D^R$ whose entries are equal within each block. It has dimension at most $N$. Take its image off the fixed locus in $X\setminus E$ and then the closure in $X$. The union $Z$ of these finitely many closed subvarieties is defined over $\mathbb Q$ and has dimension at most $N$. Every point under consideration lies in $Z$. The bound is independent of $R$ because the lifting degree was two, even for tuples of unbounded length.

## 5. A smooth section with just one accessible point

Choose a projective embedding of $X$ with hyperplane class $H$. We will use $N+1$ hypersurface sections, each of a common sufficiently large degree $d$ and each passing through $a_0$. Take $d$ large enough that $K_X+(N+1)dH$ is ample. For general sections all successive intersections are smooth of the expected dimension by Bertini off $a_0$ and independence of their differentials at $a_0$. Indeed forms of sufficiently large degree vanishing at $a_0$ generate the cotangent space there after trivialization and have no other base points. Every step preserves connectedness and the topological fundamental group by the Lefschetz hyperplane theorem, since the final dimension $R-N-1$ is at least four.

Two additional conditions suffice.

**Avoiding $E$ arithmetically.** We can require the first section to have no point on $E$ over any number field of degree at most $b$. Fix a prime $p$ and a prime $l$ exceeding both $b$ and the number of homogeneous coordinates of the chosen embedding. Restrict the degree-$l$ norm over $\mathbb F_p$ to the span of that many linearly independent basis elements. Over every residue extension of degree at most $b$ the extension of degree $l$ remains a field after tensoring, and the chosen vectors remain linearly independent. The resulting form has no nontrivial zero over any such residue field. Take $d$ a sufficiently large multiple of $l$ and let $f$ be an integral lift of the appropriate power of this norm form, of degree $d$. Its value on normalized integral homogeneous coordinates is a unit over every extension of $\mathbb Q_p$ of degree at most $b$.

There exists a homogeneous form $g$ of degree $d$ over $\mathbb Q$ vanishing on $E$ and nonzero at $a_0$, since $a_0$ is outside this closed subscheme and $d$ may be increased. The form
$$
 f-\frac{f(a_0)}{g(a_0)}g
$$
vanishes at $a_0$ and equals $f$ on $E$. Small enough $p$-adic changes to its coefficients within the subspace of forms through $a_0$ keep the unit property on $E$, uniformly over all the indicated local extensions, by normalization and the ultrametric inequality. Completing at a place over $p$ gives the desired arithmetic avoidance. A nonempty $p$-adic open in this rational affine space meets every dense Zariski open in rational points, so the Bertini conditions can be imposed simultaneously.

**Cutting $Z$ geometrically.** At every point of $Z\setminus\{a_0\}$, vanishing of the $N+1$ forms imposes $N+1$ independent scalar conditions on the tuple, one on each form. The incidence has dimension strictly smaller than the parameter space since $\dim Z\le N$. Its image therefore has proper closure. Avoid this closure along with the Bertini exceptions, while retaining the local condition on the first section. This step works even when $a_0$ lies on many intersecting partial diagonals.

Call the resulting intersection $A$. It is smooth, connected and hence geometrically integral after base change to $\mathbb C$, simply connected by §3 and Lefschetz, and canonically polarized by adjunction. Its only point over any number field of degree at most $b$ is $a_0$, by the two conditions and §4.

The same holds over every admissible field. An additional point would spread to a morphism to $A\setminus\{a_0\}$ from an open in a finite cover of affine space of degree at most $b$, using a primitive element over the rational function field and clearing denominators. After shrinking the affine base the cover is finite étale surjective and the morphism is defined on all of it. A rational point of the affine open gives a point upstairs over a number field of degree at most $b$, a contradiction. This proves the auxiliary theorem.

## 6. Transfer to a single cubic

In [Smooth extensions, §§3–6](../SmoothExtensions/README.md) replace the auxiliary product of curves by $A$ and its finite subscheme by the single reduced point $a_0$. Choose the dimension of $A$ sufficiently large for the rank estimate there, after the base degrees, matrix size and projective coordinate block have been fixed. The order of choices is possible because $N$ in $\mathrm U_b$ is independent of every dimension used in the construction.

To recall the mechanism, the union of the $Y_j$ for $j\ge k$ is represented by equations occupying the $k$-th column of a rectangular matrix, with separate rows for different columns. The last block also includes the finite locally soluble scheme of [Towers, §2](../LinesAndFieldsOnCubics/Towers.md), with both primes greater than $b$. This scheme has no admissible points. At $a_0$ the matrix therefore recovers the desired equations and the dimension of its coordinate kernel gives the largest successful test. Every admissible point projects to $a_0$ by the auxiliary theorem. A point in that kernel incidence supplies the corresponding extension of $L_t$ by the scheme-theoretic identification in [Smooth extensions, §6](../SmoothExtensions/README.md).

The smoothness proof uses free first jets in the tangent space of the auxiliary variety at the marked point, global generation off that point and the common real and local perturbation of the coefficient matrices. All apply to $A$. The relative good open retains all real and admissible points. The adjunction calculation still gives an ample canonical bundle. The Morse comparison of [Smooth extensions, §5](../SmoothExtensions/README.md) identifies the topological fundamental group of every complex fibre with that of $A$. Thus every level is simply connected, with the corresponding geometric étale assertion by comparison. This also gives trivial Albanese and torsion-free geometric Picard group.

Over number fields the same comparison gives the Brauer group of $A$ by pullback on each fibre. The finite local scheme at $a_0$ supplies zero-cycles of coprime degrees and an adele projecting to the constant rational point $a_0$. This adele is Brauer-orthogonal by reciprocity. All finite étale torsors come from the ground field by geometric simple connectivity. Twisting by their ground-field classes gives sections, so every Brauer-orthogonal adele survives étale Brauer–Manin descent. This does not assert that all Brauer classes are constant.

## 7. A decision boundary with simply connected fibres

Use the families of [Smooth extensions, §7](../SmoothExtensions/README.md) with $b=1$. The first test is the simultaneous rational solubility of specified variable smooth cubic inputs. Using [the Astra cubic manuscript, Theorem III](https://github.com/elliotglazer/astra-6-3-math/blob/cubic-surfaces-v1.0.0/cubic-surfaces/manuscript/cubic-surfaces.pdf) this is decidable on the indicated family. The second test can encode any computably enumerable set even after the cubic inputs are fixed soluble, using the rational integer definition and label construction of [Profiles, §§2–4](../LinesAndFieldsOnCubics/Profiles.md). The sequence can continue to any fixed finite depth subject to nesting. Every level now has smooth simply connected fibres of index one with nonempty étale Brauer–Manin sets at every rational parameter. For this application the extra uniformity assumption concerns only the numbers of points of $D$ over quadratic fields and $\mathbb Q$.

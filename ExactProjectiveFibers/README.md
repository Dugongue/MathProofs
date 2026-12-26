# Exact extremizers and completion for nonspanning projective fibers

Let $q$ be a prime power and let $V_i$ have dimension $k_i$ over $\mathbb F_q$, with $d\ge2$ and
$$
 2\le s=k_1\le k_i \quad(2\le i\le d).
$$
Put $X_i=\mathbb P(V_i)$ and $N_j=(q^j-1)/(q-1)$. A relation $W\subseteq\prod_i X_i$ is admissible if for every choice of all but one variable the remaining fiber is contained in a projective hyperplane.

**Theorem 1.** The exact maximum number of tuples for arbitrary dimensions is
$$
 M=N_{s-1}\prod_{i=2}^d N_{k_i}.
$$
All extremizers have the following description. Write $X=X_1$ and let $y$ range over the product of the other parts. Take a map $F$ from that product to $\mathbb P(V_1^*)$, and set
$$
 (x,y)\in W \quad\Longleftrightarrow\quad F(y)(x)=0 .
$$
The equation uses any nonzero representatives. The precise condition on $F$ is imposed on its individual slices in every variable $i\ge2$.

- For $s\ge3$, each slice is induced off its kernel by a surjective semilinear map $V_i\to V_1^*$. On points of the kernel the slice may take any values.
- For $s=2$, each slice factors off a codimension-two kernel through the projective line of the quotient, followed by an arbitrary bijection of that line to $\mathbb P(V_1^*)$. Again the kernel values are unrestricted within this slice.

The conditions must hold simultaneously. In particular freedom at the kernel of one slice can be constrained by a different slice.

**Theorem 2.** If all dimensions equal $s\ge3$ and $N_s>2(q+1)^2$, the exact extremizers are precisely the zero relations of twisted multilinear forms for which no contraction to one variable vanishes identically at nonzero inputs in the other variables. With the first variable normalized to be linear the form is unique up to a nonzero scalar.

**Theorem 3.** Put $D=M-|W|$ for an admissible relation. If
$$
 D<\min\left\{q^{s-2},\
       \frac{q-1}{q^3}\min_{i\ge2}N_{k_i}\right\},
$$
then $W$ can be completed to an exact extremizer by adding $D$ tuples. For $d=2$ the first term in the minimum can be omitted.

The [global stability theorem](../GlobalProjectiveTensor/README.md) uses the deficit below density $1/q$, which is positive even at the finite maximum. Here we classify the finite equality cases directly. The key observation uses only the $q+1$ points on one line of a smallest part.

## 1. The maximum for unequal dimensions

The upper bound follows from the first-coordinate fibers. For attainment identify $V_1$ with $K=\mathbb F_{q^s}$ over $\mathbb F_q$. Choose a nonzero $\mathbb F_q$-linear functional $\lambda$ on $K$ and a linear surjection $\pi_i:V_i\to K$ for each $i\ge2$. Use one representative per projective point, and assign to each point of $X_i$ a value $u_i\in K^\times$ as follows. Take its image under $\pi_i$ whenever nonzero. For a kernel point choose an arbitrary nonzero value. Use the equation
$$
 \lambda(x u_2\cdots u_d)=0.
$$
Every first fiber is a hyperplane since multiplication by a nonzero field element is invertible. For fixed other points and variable $i\ge2$, the nonkernel points satisfying the equation belong to the hyperplane given by the same equation with $u_i$ replaced by $\pi_i(v_i)$. Its normal is nonzero by surjectivity. Every kernel point lies in that hyperplane regardless of the assigned value, proving admissibility. Thus $M$ is attained.

## 2. A cover by $q+1$ hyperplanes

**Lemma 4.** Let $q+1$ hyperplanes, possibly repeated, be given in $\mathbb P(B)$ with $\dim B=k\ge2$. Either they are the distinct hyperplanes through one common codimension-two vector subspace, or the uncovered proportion of points is at least $(q-1)/q^3$.

*Proof.* Count vectors including zero in the union. After the first hyperplane each new hyperplane adds at most $(q-1)q^{k-2}$ vectors, by subtracting its intersection with the first. Thus the total is at most
$$
 q^{k-1}+q(q-1)q^{k-2}=q^k.
$$
A repetition loses at least one full increment. If all are distinct but fail to contain the intersection of the first two, place a violating hyperplane third. This case requires $k\ge3$. In the third hyperplane the part of its intersection with the second lying outside the first has $(q-1)q^{k-3}$ vectors. These are an additional loss from the upper bound. Dividing the missed count by $q^k-1$ gives the stated lower bound on projective proportion. In the remaining case the distinct hyperplanes are precisely the full pencil, which covers. $\square$

Fix points in all parts other than $1$ and $i$, for one $i\ge2$. In that slice, for every $x\in X$ choose a hyperplane containing the $i$-fiber and write $G(x)\in\mathbb P(V_i^*)$ for its normal. If every first fiber is a hyperplane, then for each line in $X$ the $q+1$ hyperplanes indexed by its points cover $X_i$. In fact every first hyperplane meets that line. The same cover conclusion holds as long as the number of first fibers in this slice smaller than a hyperplane is strictly less than $(q-1)N_{k_i}/q^3$, by Lemma 4.

In either case the normals $G$ send each line bijectively to a line in the dual space. In particular $G$ is injective since any two distinct points lie on a line.

## 3. Duality and all equality cases

Suppose $s\ge3$. As in [the projective lifting lemma, Section 1](../ProjectiveFiberDiscrepancy/README.md), an injective line map on this projective space is induced by a semilinear injection
$$
 A: V_1\longrightarrow V_i^* .
$$
Briefly, lines map onto lines by the counts, so the image is the span of the images of a projective basis of vector directions. In matching affine charts a normalized map preserving parallel lines acts coordinatewise by a common field automorphism, obtained by testing diagonals and lines of arbitrary slopes. This is the one-variable argument and uses only $s\ge3$.

Let $\sigma$ be its field automorphism. Each $v\in V_i$ gives a linear functional on $V_1$ by
$$
 B(v)(u)=\sigma^{-1}(A(u)(v)).
$$
Then $B$ is a surjective $\sigma^{-1}$-semilinear map to $V_1^*$, by independence of the images of a basis under $A$. The original slice satisfies the implication
$$
 (x,[v])\in W \quad\Longrightarrow\quad B(v)(x)=0.
$$
For a maximizing relation every first fiber is a hyperplane, so whenever $B(v)\ne0$ that fiber must be the entire hyperplane of $B(v)$. At a kernel point any first hyperplane is allowed by the implications from this slice.

If $s=2$, $G$ is instead an arbitrary bijection onto the projective line of a two-dimensional subspace of $V_i^*$. Let $K$ be the common kernel of that subspace. Each point outside $K$ lies in exactly one of the chosen hyperplanes, determining a unique possible $x$. This $x$ depends bijectively on the quotient line point in $\mathbb P(V_i/K)$. Passing from the point $x$ to its annihilator point of $\mathbb P(V_1^*)$ gives the stated bijection. Kernel points again impose no constraint.

Conversely, for $s\ge3$ a prescribed surjection $B$ on a slice makes each $i$-fiber lie in the hyperplane $B(v)(x)=0$, including every possible contribution from kernel points. For $s=2$ the analogous hyperplane is the preimage of the unique quotient line point corresponding to the annihilator of $x$. Thus the stated conditions in all slices give admissibility, and the definition of the relation gives equality. This proves Theorem 1. $\square$


## 4. Equal dimensions and a global form

In equal dimensions the maps $B$ above have zero kernel. Thus $F$ is separately injective and takes lines to lines. By [Lemma 3 of the projective fiber argument](../ProjectiveFiberDiscrepancy/README.md) under the stated size hypothesis it lifts to a map $A: \prod_{i=2}^d V_i\to V_1^*$ that is separately semilinear and nonzero at all tuples of nonzero vectors. To recall the point of the size hypothesis, for three points on one source line compare the three lifts in another argument. Their output points are collinear at every value. At most $(q+1)^2$ of those output lines indexed by the other argument meet any one fixed such line, by injectivity in each slice. Comparing coefficients on disjoint lines and using a third line disjoint from two given ones forces the coefficients to be constant. The resulting scalar transports commute around rectangles, giving the common lift.

The form $T(x,v_2,\ldots,v_d)=A(v_2,\ldots,v_d)(x)$ is linear in the first variable. In any other variable its contraction at fixed nonzero opposite inputs is nonzero because the corresponding slice of $F$ is onto $\mathbb P(V_1^*)$. Conversely any separately semilinear form with the nonvanishing condition gives a relation with all fibers hyperplanes. One can normalize the first twist by applying its inverse to the output.

For uniqueness, two normalized lifts of $F$ are proportional by a constant on each one-variable slice with the other inputs nonzero. Indeed two injective semilinear maps with identical projective values there differ by a single scalar, as seen by comparing basis vectors, pairwise sums and scalar-weighted sums. Any two tuples of nonzero vectors can be connected by successively changing arguments, so the proportionality is constant everywhere. This proves Theorem 2. $\square$

## 5. Completion below the finite gap

For any fixed choice of $i$ and fixed points in all parts other than $1,i$, at most $D$ first fibers in the resulting slice can be smaller than a hyperplane. This follows because each contributes at least one unit to the global shortfall. Under the bound of Theorem 3, Sections 2–3 therefore give a family of implications from $G$ in every slice.

At a fixed tuple $y$ of opposite points, each $i\ge2$ supplies either one required containing hyperplane in $X$ or no restriction, the latter occurring on its kernel. The actual first fiber lies in all the required hyperplanes. If two distinct ones are required, it has size at most $N_{s-2}$, losing at least
$$
 N_{s-1}-N_{s-2}=q^{s-2}
$$
tuples from the maximum. This contradicts the bound. For $d=2$ at most one requirement arises so this argument is unnecessary.

Enlarge each first fiber to its required hyperplane. Where there is no requirement, take any hyperplane containing the original fiber, available by admissibility. The resulting relation still satisfies every implication from every chosen $G$, so all the other fibers remain nonspanning. It attains $M$ and contains the original relation. This proves Theorem 3. $\square$

**Corollary 5.** In equal dimensions and under the displayed two-term bound in Theorem 3 the exact completion is unique.

*Proof.* In equal dimensions the shortfall can be counted in any orientation. Every individual fiber has size at least $N_{s-1}-D>N_{s-2}$, so its containing hyperplane is unique. Any completion to equality must fill each first fiber to precisely that hyperplane. $\square$

The hypotheses on the size of the space are used only for the global form in Theorem 2. The exact count, the slice classification and the completion bound hold also in the small dimensions covered by the initial assumptions.

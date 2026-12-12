# Undecidable common geometric duals with simply connected exteriors

Fix the smooth closed simply connected stably parallelizable six-manifold $M$ of [Retraction onto one sphere in a fixed six-manifold](../DecemberTheoremsAndApplications/SphereRetractions.md). Write $A=A_{e,t}$ for a smooth oriented embedded sphere in its specified primitive class.

**Theorem.** There is one fixed oriented embedded two-sphere $B$ in $M$. Choose $A$ disjoint from $B$. Consider smoothly embedded closed normally framed four-manifolds $F$ subject to all of the following.

* $F$ is diffeomorphic to $\#_g(S^2\times S^2)$ for some $g\ge1$.
* $M\setminus F$ is simply connected.
* $F$ meets $B$ transversely in one positive point and is transverse to $A$.

Orient $F$ by its normal framing and the orientation of $M$. The exact signed intersection spectrum is
$$
\{A\cdot F\}=
\begin{cases}
\mathbb Z & t\in W_e,\\
\mathbb Z\setminus\{-1,1\} & t\notin W_e .
\end{cases}
$$
Every allowed $h$ occurs with exactly $|h|$ intersections. For each such $h$ this works for every sufficiently large $g$, with threshold allowed to depend on the instance and $h$.

In particular, deciding whether the two spheres have a common positive geometric dual of this kind is computably enumerable complete on the indicated family, with input $(e,t)$. The least strictly positive number of geometric intersections with $A$ is either one or two, and no algorithm computes it. The same minimum holds if we drop the conditions on diffeomorphism type and complement while retaining the normal framing.

## A fixed second sphere

Use the coordinates of the [degree construction](../DecemberTheoremsAndApplications/SphereRetractions.md). A homology class for $B$ acts on degree-two cohomology by
$$
\beta=-d+u_1+w_1.
$$
Hurewicz and general position realize this class by one embedded sphere and allow any of the first spheres to be chosen disjoint from it. The coefficient of $r$ in the functional for $A$ is one, and the coefficient of $d$ in $\beta$ is minus one. The classes thus span a primitive rank-two summand.

We claim that maps $M\to S^2$ can attain every permitted degree $h$ on $A$ while having degree **one** on $B$. The extra conditions in the source construction are
$$
ad=2\|u\|^2+3\|w\|^2-a^2,\qquad dv=0,
$$
where $u,w\in\mathbb Z^4$ and $v$ is the circuit output. Every solution of the full homogeneous system gives a map. For $h=0$ use all zero coordinates except $d=-1$. For $h=\pm1$ in the affirmative case multiply the degree-one circuit solution, including $a,b,c,r,\ell$, by $h$. Its output is zero. For $h=1$ take $d=-1$ and $u=w=0$. For $h=-1$ take $d=-1$, $u_2=1$ and the other square variables zero.

For $|h|\ge2$ scale the circuit for arbitrary witnesses by $h$ as in the source, so $a=h$. Set $d=0$. We need
$$
2\|u\|^2+3\|w\|^2=h^2,\qquad u_1+w_1=1 .
$$
The [three-square theorem](https://math.dartmouth.edu/~stevefan/papers/On%20Geometric%20Proofs%20of%20Theorems%20on%20Sums%20of%20Squares.pdf) supplies the last three entries of $u$ in each case.

* For $h=2k$ with $k$ odd take $u_1=1$, $w=0$. The required sum is $2k^2-1\equiv1\pmod8$.
* For $h=2k$ with $k$ even take $u_1=0$, $w=(1,1,0,0)$. The sum is $2k^2-3\equiv5\pmod8$.
* For $h$ odd put $u_1=0$ and $s=(h^2-3)/2$. Then $s$ is $3$ or $7$ modulo eight. In the first case use $w=(1,0,0,0)$ and sum $s$. In the second use $w=(1,2,0,0)$ and sum $s-6\equiv1\pmod8$, positive since $s\ge7$.

This proves the claim with a single choice of $B$ for all inputs and degrees.

## From degrees to a simply connected exterior

By the [Pontryagin construction](https://web.math.ucsb.edu/~bigelow/books/MilnorDiff.pdf#page=27), collapsing a framed normal tube gives a map to $S^2$ whose degree on each transverse sphere is its signed intersection with $F$. This rules out the forbidden values even for disconnected framed witnesses.

Conversely choose a map realizing $(h,1)$ on $(A,B)$. By homotopy extension prescribe smooth restrictions of these degrees with a common regular value $y$ having $|h|$ preimages on $A$ and one on $B$. For nonzero degree use a power map with conjugation for negative sign, choosing $y$ away from the branch values. For zero use a constant different from $y$. Make the map constant in the normal directions near the spheres by shrinking the tubes onto their cores near the zero sections. Smooth and make transverse to $y$ relative to smaller tubes. The inverse image is a normally framed four-manifold with the required intersections.

Join different components by tubes off both spheres. Indeed an arc joining two components can have interior disjoint from the four-manifold and both spheres by general position. Attach an oriented one-handle along the arc, retaining a normal framing on its boundary after rounding. In local coordinates one uses the first normal direction for the inward tangent of the arc at both ends and extends the second normal as a unit field perpendicular to the arc. Its orthogonal complement in the normal bundle of the arc gives the four disk directions. The second normal and the rounded outward normal in the handle give the framing, with the sign chosen to match at the ends.

Once $F$ is connected, every meridian is nullhomotopic because $B$ punctured at its unique intersection supplies a bounding disk for a small meridian. The meridians normally generate the complement group. Indeed any loop bounds a disk in $M$, and making the disk transverse to $F$ and excising small disks at intersections expresses the loop as a product of conjugates of meridians and their inverses. The same argument applies after every subsequent modification.

## Controlling the four-manifold

Perform embedded surgery on loops generating $\pi_1(F)$, away from the marked intersections. Here are the framing details. Push an embedded loop slightly off $F$ using its first normal. It bounds a disk in the complement. Include the push-off annulus as a collar and use relative general position to get a smooth embedded disk $D$ meeting $F$ only along its boundary and missing both spheres. The disk has dimension two in dimension six, and the boundary collar lies in a normal tube. Its inward tangent at the loop is the first normal.

The second normal along the loop extends as a unit section of $\nu D$ because this oriented rank-four bundle is trivial over the disk and $\pi_1(S^3)=0$. The perpendicular three-plane bundle in $\nu D$ restricts on the boundary to the normal of the loop in $F$. Thicken $D$ in these three directions, using product coordinates on the collar. This gives the embedded handle $D^2\times D^3$ attached along $S^1\times D^3$. Replace the attaching region by $D^2\times S^2$. The extended section is a normal of the handle, and the radial normal of the new face rotates to the first normal across the rounded corner. This extends the normal framing over the surgery.

Deleting a circle in a four-manifold preserves the fundamental group by general position, and gluing the new face kills the normal closure of that loop by van Kampen. Finitely many surgeries therefore produce a simply connected $F$, still with the same marked intersections and simply connected exterior.

The framed normal bundle and stable parallelizability of $M$ imply stable parallelizability of $F$. Its intersection form is even by the Wu formula and has signature zero by the signature theorem. It is unimodular by simple connectivity and Poincaré duality. The classification of indefinite even unimodular forms gives a sum of hyperbolic planes, allowing the zero form separately. Thus [Wall's stable diffeomorphism theorem](https://doi.org/10.1112/jlms/s1-39.1.141) identifies $F$ after enough connected sums with $S^2\times S^2$ with a connected sum of standard copies of $S^2\times S^2$.

Each stabilization can be done inside $M$ off the two spheres. Put the product of two round spheres in a small coordinate ball in $\mathbb R^3\times\mathbb R^3$ disjoint from $F$, frame it by the two radial normals, and join it to $F$ by the tube construction. The sphere $B$ continues to kill the meridian. Further stabilizations give every larger $g$. This proves the spectrum and the geometric realization. The computability statements follow from the equivalence to membership in the universal computably enumerable family $W_e$.

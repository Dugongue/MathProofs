# Degree-one flats on a fixed hyperbolic three-manifold

Let $Y$ be the oriented circle bundle with Euler number one over the two-torus. A pair $(a,b)$ of integral one-classes on an oriented closed three-manifold is a **degree-one pair** when it occurs by pulling back the base coordinates under a degree-one map to $Y$. Given a set of such pairs, take as faces the finite subfamilies for which **every integral affine combination** is a degree-one pair. The combinations are tested in ambient cohomology, even if they leave the chosen set. Call this the flat complex. We count pairs, without distinguishing different lifts.

The construction combines the incidence and Diophantine questions in [Ganz, The decidability frontier of Diophantine problems](https://hexagonmath.org/pdf/2612.00860v1), unipotent shifts as in [Goel, Theorem 4.9](https://hexagonmath.org/pdf/2612.00876v2#page=20), and the mapping-degree prescription of [Peng, Lemma 2.1 and Proposition 3.2](https://hexagonmath.org/pdf/2612.03117v1#page=5). We use as an input the result of Truth Mines, contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*, in the case of the rational integer ring. A computably enumerable relation on integral tuples has a polynomial representation with a finite set of full witness tuples over every input. No uniform bound on these sets is required.

## Theorem 1. Universal proper homotopy types under short unipotent actions

Fix $d\ge 2$. There exist a closed connected oriented hyperbolic three-manifold $M$ with zero triple cup form, a fixed one-class $b$, commuting unipotent graded cohomology ring automorphisms $T_i$ fixing $b$, and initial classes $a_e$ depending affinely on one natural number $e$ with the following properties.

* Writing $N_i=T_i-I$, one has $N_i^2=0$ and $N_iN_jN_k=0$ for all indices. The action of the exponent lattice on each starting pair is free.
* All orbit pairs lift and have positive degree. The degree-one pairs in the orbit give a flag flat complex, meaning that every finite clique spans a face.
* For every locally finite simplicial complex $L$ of dimension at most $d$ with computably enumerable nonempty faces on natural number labels, an index $e$ can be assigned effectively for which the flat complex is locally finite and properly homotopy equivalent to $L$. More precisely it is the barycentric subdivision with each vertex replaced by a nonempty finite simplex and each face replaced by the join of its simplices.

**Encoding faces.** Enumerate finite nonempty subsets of size at most $d+1$ by a tuple $x$ listing their elements in strictly increasing order, using positive labels by adding one, and padding on the right by zeros. A universal enumeration of face lists gives a single computably enumerable relation on $(e,x)$. Use finite-fold representation. Introduce a variable equal to $e$ so that the parameter occurs only in this affine constraint. Record intermediate additions and products, copying both operands of each product to fresh variables by equalities. Each resulting residual is a polynomial of degree at most two, of degree at most one in each variable separately. Only one residual involves $e$.

Here is a polynomial $K(x,y)$ which is nonnegative on valid tuples and vanishes exactly on comparable faces, including equality. Put

$$
U(x,y)=\sum_i x_i^2\prod_j(x_i-y_j)^2,\qquad
K(x,y)=U(x,y)U(y,x).
$$

The first factor vanishes precisely on inclusion in one direction. Expand $K(x,y)=\sum_l c_l p_l(x)q_l(y)$ in monomials. Use further variables to record the values of both lists on the current face, again by quadratic gates and fresh copies. In particular store each final pair of values in two distinct variables $P_l,Q_l$ even when the monomials coincide. Write $z$ for the entire variable list, $r_j(e,z)$ for all residuals, and $h(z)=\sum_l c_l P_lQ_l$. On solutions $h=K(x,x)=0$. Each face has finitely many representatives and no other tuples are accepted.

**Realizing a quadratic form.** In the form needed here Peng gives a manifold with free first homology of prescribed rank, zero triple cup form, and prescribed degree equal to a finite signed sum of squares of minors

$$
[a,b]_{u,v}=a(u)b(v)-a(v)b(u)
$$

for prescribed homology vectors $u,v$. Every pair lifts and the degree is independent of the lift. Choose a coordinate $s$ dual to $b$ and keep $a(s)=0$. On the other coordinates prescribe the quadratic form

$$
D=C^2+\sum_j R_j^2+2\sum_l c_l P_lQ_l-2CH .
$$

Here capital letters denote linear coordinates of $a$. This is allowed since $2AB=(A+B)^2-A^2-B^2$, and each linear coordinate is a minor against $s$. Repetitions allow arbitrary integer coefficients.


For each coordinate in this prescription take its own copy of the lattice of multiaffine polynomials of total degree at most two in $z$, with the indicated coordinate read by evaluation at zero. Start these summands at the polynomials $1,r_j(e,z),P_l,Q_l,h(z)$ respectively. Add an extra copy for each variable starting at that variable itself. These copies and the coordinate dual to $s$ determine the first cohomology rank before applying the prescription. On every polynomial summand $T_i$ translates variable $i$ by one. On the remaining coordinate it acts trivially. Since the triple form vanishes, all products of one-classes vanish by duality. Thus these operators extend to ring automorphisms by inverse duality in degree two and identity in degrees zero and three. First differences in each variable square to zero and three differences kill the whole lattice. Inverse duals have the same properties since $(I+N_i)^{-1}=I-N_i$. The extra copies recover the exponent vector by their constant coefficients.

At exponent $z$ the degree is exactly $1+\sum_j r_j(e,z)^2$ by cancellation, even away from the accepted tuples. On an integral affine combination of accepted pairs with coefficients $\lambda_i$ and corresponding faces $x_i$, all coordinates $R_j,H$ vanish and $C=1$. Its degree is

$$
1+2\sum_{i,j}\lambda_i\lambda_j K(x_i,x_j).
$$

Therefore pairwise comparability suffices. If two faces are incomparable, coefficients $2,-1$ on just those two give degree $1-8K(x_i,x_j)\ne1$. This proves the flag assertion and gives exactly the stated joins.

**Proper equivalence.** Project each finite simplex to its label, and choose one representative as section. Each face and its image under section after projection lie in a common simplex. Straight-line interpolation gives a homotopy to the identity. Local finiteness and finite fibers make both maps proper, since compact sets meet only finitely many simplices. The homotopy is proper too, as it preserves the projection throughout. Barycentric subdivision preserves the underlying space. ∎

## Theorem 2. A finite degree-one complex with undecidable loop contraction

On one fixed orbit as above, only finitely many degree-one pairs occur, yet the following problem for a closed edge walk in those pairs is undecidable. Can it be reduced to a constant by backtrack and repetition moves and triangle moves, allowing both directions, where each triangle must consist of three pairs whose entire integral affine span has degree one? More generally every finitely presented group occurs as the fundamental group of such a finite complex on the very same manifold with the same generators.

**Proof.** Realize a finite presentation by a finite graph of generator circles sharing a basepoint and attach a disk along each relator. This gives a finite two-dimensional simplicial model by inserting a triangulated mapping cylinder of each subdivided boundary walk before coning its top circle. Explicitly, subdivide generator circles into at least three edges and omit empty relators. For each edge of the boundary walk place a quadrilateral with the corresponding graph edge below and a fresh copy of the boundary edge above, gluing the vertical sides at successive steps. Cone each quadrilateral boundary to a separate new center. Repeated traversals cause no simplex identifications beyond the prescribed graph edges and vertical sides. Van Kampen gives the presented group. Theorem 1 gives the same fundamental group on the orbit.

Choose a finite presentation with undecidable word problem by the Novikov–Boone theorem. Fix edge loops representing each generator of that group in the finite flat complex. A word gives a concatenated walk. The elementary moves in the statement are exactly the edge-path homotopy relations, by the description of the fundamental group from the two-skeleton. Thus deciding the moves would solve the word problem. All the finitely many labels and generator walks can be fixed as constants. ∎

## Theorem 3. Contractible one-ended fibers and a complete test at infinity

There is a uniformly indexed subfamily of orbits on the same manifold whose flat complexes are all connected, locally finite, contractible and one-ended. In this family each of the following equivalent tests is $\Pi^0_3$-complete.

1. The complex is properly homotopy equivalent to a ray.
2. The complex is simply connected at infinity. For every compact set there exists a larger compact set outside which all loops contract in the complement of the first set.

**Proof.** Let $W_i$ be the rows of a uniformly enumerable array of natural numbers. Begin with a ray having vertices $0,1,\ldots$. At vertex $i$ start a cylinder with circular cross section and length $|W_i|$, possibly infinite. Cap the starting circle by a disk. Identify one longitudinal side, meaning a chosen point of the circle times the entire interval, with the corresponding segment of the ray starting at $i$. Distinct cylinders meet only on the ray. Use a triangle boundary for each circle, a cone for the disk and triangulated prism sides for each unit of length. This is a uniformly enumerable simplicial complex, extending a cylinder by one step with each new distinct entry. Each bounded segment meets only finitely many initial cylinders and finitely many levels in each.

Each capped cylinder and its distinguished longitudinal interval are contractible. The interval is a subcomplex, so its inclusion is a cofibration and a homotopy equivalence, giving a strong deformation retraction. The retractions fit together by local finiteness. Hence the space is contractible. Height on the ray, extended by level on each cylinder and constantly on each cap, is proper. Every tail above a height is connected because each remaining circle meets the ray. This proves one-endedness.

If every row is finite, the deformation retraction is proper. Each cylinder is then compact, and a compact set meets just finitely many cylinders. This gives the first condition. If some row is infinite, delete the center of its cap. The resulting space maps continuously to a circle by angular projection on that cylinder and the punctured cap, and by a constant elsewhere, using the angle of the distinguished longitudinal side. Cross sections arbitrarily far out have winding number one, so the second condition fails.

Simple connectivity at infinity is invariant under proper homotopy equivalence. Indeed let $f:X\to Y$ and $g:Y\to X$ be proper homotopy inverses, and fix compact $C\subset X$. Use the test on $Y$ for $g^{-1}(C)$ to get a larger compact $B$. In $X$ exclude $C$, $f^{-1}(B)$ and the projection of the inverse image of $C$ under the proper homotopy from the identity to $gf$. A loop outside this compact union moves off $C$ throughout that homotopy and then contracts off $C$ by applying $g$ to the contraction in $Y$. A ray passes this test. Thus both conditions are equivalent to every row being finite, also after Theorem 1.

Row finiteness for all rows has the form “for each row there is a bound respected at every stage”. Conversely given any predicate $\forall i\exists j\forall k\,P(n,i,j,k)$ with decidable matrix, enumerate into row $i$ all $m$ for which every $j<m$ has a counterexample $k$. That row is finite exactly when a good $j$ exists. Taking the standard indexing of arrays proves completeness on the asserted family. ∎

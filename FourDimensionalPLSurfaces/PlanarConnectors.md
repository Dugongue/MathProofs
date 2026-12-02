# Exact planar connector criteria in the Heisenberg complement

Let \(U\) be an open PL four-manifold with chosen identification of its fundamental group with the integral Heisenberg group \(H\). An example is the local complement of the [genus-two cap](Alternative.md). In coordinates use
\[
 (x,y,z)(x',y',z')=(x+x',y+y',z+z'+xy').
\]
Take a finite family of disjoint oriented embedded PL circles in \(U\). Group them into designated nonempty boundary links and choose a nonnegative genus for each link. The circles lie in the interior of \(U\). In each group choose representatives \(g_i=(x_i,y_i,z_i)\) of the oriented free homotopy classes. The oriented circles are always read with their required boundary orientations.

**Theorem.** Mutually disjoint embedded connected oriented surfaces with precisely those boundary links and prescribed genera exist exactly under the following tests, one per group.

- The vector sums \(\sum_i x_i\) and \(\sum_i y_i\) are zero.
- For prescribed genus zero, require additionally
  \[
     \gcd(x_1,y_1,\ldots,x_m,y_m)
     \ \bigg|\ 
     \sum_i z_i+\sum_{i<j}x_i y_j.
  \]
  Here the gcd is nonnegative and \(0\mid n\) means \(n=0\).

Thus whenever some orientable connector exists, its minimum genus is either zero or one, with an explicit divisibility test for genus zero.

## The criterion

In the given coordinates,
\[
    (u,v,w)g_i(u,v,w)^{-1}
      =(x_i,y_i,z_i+uy_i-vx_i).
\]
Consequently the third coordinate of the product of independent conjugates of the \(g_i\) ranges through
\[
    Z+\sum_i(\mathbb Zx_i+\mathbb Zy_i)
    =Z+d\mathbb Z,\qquad
    Z=\sum_i z_i+\sum_{i<j}x_i y_j
\]
with \(d\) the displayed gcd. The product may be the identity exactly under both tests. In particular the criterion is independent of the choices of representatives. An interchange of two consecutive factors changes \(Z\) by an integer determinant divisible by \(d\), so the planar criterion is also independent of their order.

An orientable genus-\(g\) surface with \(m\) boundary components has a presentation with a single relation, the product of \(g\) commutators and the based boundary representatives. Its presence in \(U\) therefore forces the vector sums to vanish, and for genus zero it forces the divisibility test. Conversely, when both tests hold, the product of appropriate representatives can be made the identity. When only the vector sums vanish, the product lies in the center and can be canceled by one handle, since for every integer \(k\)
\[
   [(k,0,0),(0,1,0)]=(0,0,k).
\]
Extra handles can use trivial images. The surface relation gives a homomorphism from its fundamental group with the required boundary classes.

To realize the surfaces simultaneously, represent those homomorphisms on graph spines for the required surfaces. By general position the finitely many spines embed disjointly in \(U\). Thicken them to the marked oriented ribbon surfaces by small vertex disks and edge bands, with the planar cyclic attachment orders of the spines. The boundaries now form a PL link componentwise freely homotopic to the given link. Level-preserving general position makes a homotopy between these two links an isotopy, because two distinct source points at common time give dimension three, while coincidence in \(U\) has codimension four. Apply PL isotopy extension and carry the disjoint surfaces along. [Hudson, Piecewise Linear Topology, Chapter 6](https://www.maths.ed.ac.uk/~v1ranick/surgery/hudson.pdf)

## The relaxed undecidability theorem with pairs of pants

The [connector-relaxed embedding problem](ConnectorReduction.md) is recursively enumerable complete even if every connector is a pair of pants. This uses the same arithmetic reduction and Bhargava and Burungale's Diophantine definition of the integers in the rationals. [Bhargava and Burungale, Theorem A](https://arxiv.org/abs/2611.16130v2)

For each original connector with \(m\) boundary loops, add a new annulus to the core with two distinct free boundary curves. Replace the original connector by a planar surface with \(m+2\) boundary curves. Attach its two extra boundaries to the two free boundaries of that new core annulus, reading one positively and one negatively relative to their common annular winding. Decompose the planar surface into pairs of pants and include all internal cuffs in the core as disjoint abstract circles. Each pant is now an individual connector in the relaxed problem.

Every permitted map still gives the original period equation. Add the boundary period equations of the pants, cancel the oppositely read internal cuffs, and cancel the two new outside curves by the core annulus. The determinant and pin extraction is unchanged.

For a positive instance, use the old canonical core model and place the new core annuli in otherwise free product tubes in the complement of the cap. Each annulus can be a thin double of an embedded core loop of period \((1,0)\). Its two free circles are disjoint and miss the old core and every other annulus. For any one old connector, its new designated boundary link has zero period sum and gcd \(1\). The criterion gives an embedded planar filling in the open anchor complement. Place these fillings one at a time. The internal cuffs can be kept off the old core and all previously placed cuffs by general position for one-dimensional curves against a finite two-dimensional polyhedron in four dimensions. For example, first embed the entire filling, then make a small ambient PL perturbation of this filling supported near its internal cuffs, moving those cuffs into general position relative to the fixed old core and earlier cuffs. Its outside attachments are fixed by the support choice. The added cuffs thus form a disjoint embedded augmentation of the core. Restrict the fillings to the pants. A connector is permitted to cross another connector or the nonanchor core, which is precisely the allowance in this decision problem.

This supplies the same arithmetic hardness with the simplest three-boundary orientable connector. The topology is proved in writing. The companion Lean source checks the conjugation identity and the integral divisibility calculation.


## Nonorientable connectors in the same complement

The same interior realization argument gives an exact nonorientable genus test. For one group of oriented boundary loops keep the notation \(Z,d\) above, and set \(P=(\sum_i x_i,\sum_i y_i)\). The orientations here are the readings required by a standard presentation with a product of squares followed by the boundary loops. If the boundary markings are unoriented, test the finitely many choices of readings.

If \(P\notin 2\mathbb Z^2\), no nonorientable connector exists. Otherwise put \((X,Y)=-P/2\). A proposed nonorientable genus \(h\ge1\) is feasible under the following exact tests.

- If \(d\) is odd, every \(h\ge1\) is feasible.
- If \(d\) is even, genus one is feasible exactly when \(Z\equiv XY\pmod 2\).
- If \(d\) is even, genus two is feasible exactly when \((X,Y)\) is nonzero modulo \(2\), or \(Z\) is even.
- Every genus \(h\ge3\) is feasible.

Indeed a nonorientable genus-\(h\) surface has a relation given by \(h\) squares and the based boundary product. A square in \(H\) has coordinates \((2x,2y,2z+xy)\). Its first coordinates force the evenness test. Once the sums of the \(x,y\) coordinates of the square roots are \(X,Y\), their central coordinates can realize every integer with parity \(\sum x_i y_i\). The cross terms between squares are even. The central coordinate of the inverse boundary product has parity \(Z\) after the independent conjugacies, since both coordinates of \(P\) are even. Conjugacies can change this parity exactly when \(d\) is odd.

For a fixed residue \((X,Y)\) of the sum of the square roots, genus one forces the parity \(XY\). With two square roots, the achievable parities are \(XY+Xy+Yx\) as \((x,y)\) runs over the two-dimensional space over \(\mathbb F_2\). This is both parities unless \(X,Y\) are both zero, in which case only zero occurs. With three square roots and zero sum, the choices \((1,0),(0,1),(1,1)\) realize parity one and the all-zero choice realizes parity zero. A solution for the residues can be lifted with the exact integral sums by changing one root by even coordinates. One central coordinate supplies the remaining even difference. This proves the tests.

The graph spine realization uses a half-twist in each band corresponding to a crosscap. Normal three-dimensional space along an embedded spine edge permits either matching the boundary ribbon directions directly or reversing them by a half-turn, and distinct edge tubes remain disjoint. This realizes each specified bordered surface and the required group elements. The simultaneous isotopy of the oriented boundary links then applies as in the orientable case.

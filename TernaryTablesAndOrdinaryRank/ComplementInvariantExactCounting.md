# Counting and sampling fibers of complement-invariant ternary predicates

Let a predicate on three distinct bits be complement-invariant if its value is unchanged when all three bits are flipped. This includes NAE, its complement, and predicates whose argument order matters. An instance consists of target values for a fixed list of such predicates, with an incidence graph specifying their input positions.

**Theorem.** Exact counting of words meeting the target is polynomial-time on planar incidence graphs, with no read bound. With a supplied orientable cellular embedding of genus \(g\) the time is \(2^{O(g)}\operatorname{poly}(n+q)\) for \(n\) positions and \(q\) tests. If a specified set of pinned positions lies on a supplied cover of \(f\) face boundaries, the count of words with those values takes \(2^{O(g+f)}\operatorname{poly}(n+q)\) time. This gives exact uniform sampling by conditional counts when a cover of all the input positions is supplied. Across components, one uses their supplied embeddings and face covers.

## Transforming the target to one cut coefficient

For one test, let \(r(x,y,z)\) equal twice the indicator that its value matches its target. Write \(b\) for \(r\) at the all-equal pattern and \(r_x,r_y,r_z\) for the values on the three patterns isolating the respective position. Complement invariance means these four values determine \(r\). Replace each predicate star by a triangle, with signed integer weights
\[
 w_{xy}=(r_x+r_y-r_z-b)/2,\quad
 w_{xz}=(r_x+r_z-r_y-b)/2,\quad
 w_{yz}=(r_y+r_z-r_x-b)/2 .
\]
For any assignment, the weight cut in this triangle equals \(r(x,y,z)-b\). This is zero when all three agree, and each isolated-bit case follows by adding that vertex's two incident weights. The triangle construction preserves the embedding: introduce a triangle inside the predicate disk, attach its three vertices to the three input variables along the incidence spokes, and contract those attaching edges. Old faces still touch the input positions they used to touch. Parallel edges can be retained or combined by summing their weights.

Let \(B=\sum_i(2-b_i)\). The weight of every cut is at most \(B\), attaining it exactly when every predicate meets its target. Thus the count of interest is the coefficient at cut weight \(B\) in the assignment enumerator. Isolated bits contribute a factor two each.

## Obtaining the coefficient in the required bit complexity

Let \(G\) denote the resulting graph, with signed weights \(w_e\), and put \(M=\sum_{w_e<0}|w_e|\). For a bit assignment \(x\), let \(C(x)\) be the set of its cut edges. Form the ordinary polynomial
\[
 P(X)=\sum_x X^{M+\sum_{e\in C(x)}w_e}.
\]
A positive-weight edge contributes the factor \(X^{w_e}\) when cut and factor one when uncut. A negative-weight edge contributes the factor \(X^{|w_e|}\) when uncut and one when cut. Thus evaluation at a positive integer \(X\) is a zero-field binary Ising partition function with nonnegative integer pair interaction weights. The interactions depend only on whether the two incident bits agree. The classical Pfaffian evaluation of the zero-field partition function on embedded orientable graphs uses \(2^{O(g)}\) Pfaffians. Equivalently the cut enumerator can be evaluated by the Pfaffian cut-generating-function algorithm of Galluccio, Loebl and Vondrák. [Optimization via enumeration, a new algorithm for the Max-Cut problem](https://doi.org/10.1007/s101070100217)

For completeness, at each evaluation the interaction values have polynomial bit length, since \(\log X=O(\log(q+2))\) at the interpolation points and \(\sum_e|w_e|\) is \(O(q)\). The Pfaffians are evaluated by polynomial-time exact rational or integer arithmetic on matrices of polynomial size and polynomial-bit entries. This yields exact integer values of \(P\). Its degree is at most \(\sum_e|w_e|\). Interpolating from that bound plus one positive integer points takes polynomial bit time. Return the coefficient of \(X^{M+B}\), interpreting an out-of-range exponent as zero. Using supplied embeddings gives the asserted genus bound. Planarity of the incidence graphs suffices in the planar case since one can compute an embedding in polynomial time.

## Pins and exact sampling

Fix a cover of the pinned positions by face boundaries in each nontrivial connected component, after carrying the cover over to the triangle graph. Assign each pinned position to one covering face. Place one reference vertex in each used face and connect it to the assigned positions, choosing noncrossing arcs through the face disk. Give each new edge weight \(+1\) if it should cross the cut, which encodes the desired bit one relative to the reference. Give it weight \(-1\) otherwise. Join the reference vertices within the component in a star of edges of weight \(-1\) that should remain uncut. Each of these additional edges can be embedded by adding a handle between small incident sectors around its endpoints. The rotation system can be constructed explicitly by adding the edge ribbons, capping their boundary components, and using the induced cellular embedding. At most \(f-1\) handles overall suffice when \(f>0\).

If \(c\) reference edges are required cut, the modified optimum bound is \(B+c\). Its coefficient counts exactly the old target solutions accompanied by reference bits agreeing within each component and pins obeyed relative to those bits. In each component with a reference, complementing all its bits is a free involution on such assignments. Exactly one of each pair has reference bit zero. Divide by two per such component to count assignments satisfying the absolute pins. Isolated positions can be treated directly, leaving two choices when unpinned and one when pinned. The coefficient algorithm on the modified graph gives the stated time bound.

Finally, to sample uniformly, compute the two exact counts of prefix extensions at each free position and choose that next bit with probability proportional to its count. Exact sampling of the needed rational probability uses an integer sampled uniformly below the sum, which takes expected polynomial random bits by rejection from the next power of two. The conditional distributions telescope, giving uniform probability to every full satisfying word. If the initial count is zero, report infeasibility. The genus and face-cover bounds apply throughout because every growing prefix is covered by the supplied faces.

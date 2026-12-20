# A single degree spectrum equivalent to defining the integers in the rationals

For a finite CW complex $X$ and integral two-dimensional homology marks $A_0,\ldots,A_d$, let $D$ be the set of all vectors of degrees on the marks of a single map $X\to S^2$. Define its ratio set
$$
 R(X,A)=\{(v_1/v_0,\ldots,v_d/v_0): v\in D,\ v_0\ne0\}.
$$
No denominator bound is imposed.

**Theorem 1.** The possible ratio sets are precisely the Diophantine subsets of $\mathbb Q^d$ over $\mathbb Q$. The same range holds for closed simply connected stably parallelizable six-manifolds with free homology, vanishing third homology and disjoint sphere marks extending to a homology basis.

**Theorem 2.** The following are equivalent.

1. The integers are Diophantine in the rationals.
2. Some finite CW complex with two marks has ratio set $\mathbb Z$.
3. Some finite CW complex with two marks has exact integral degree spectrum
$$
                 \{(k,kn):k,n\in\mathbb Z\}.
$$
4. For every positive length, every nonempty computably enumerable subset of the integer lattice closed under all integral multiples is the exact degree spectrum of a closed six-manifold of the kind in Theorem 1.

Thus a **single decidable divisibility relation** for the weakest allowed sources already implies full enumerability universality in a restrictive smooth class. Both Theorem 1 and the equivalence in Theorem 2 are independent of the truth of assertion 1. For a claimed proof of that input see [Bhargava and Burungale, Theorem A](https://arxiv.org/abs/2611.16130).

## The rational test and a uniform multiplier

The classical rational obstruction to representing a degree-two class by a sphere map is its cup square. We give the argument including a useful choice of multiplier. For every finite $X$ there exists a single positive integer $N_X$ such that every $u\in H^2(X;\mathbb Z)$ with $u^2=0$ rationally has $N_Xu$ induced by a sphere map.

Take $e$ the torsion exponent of $H^4(X;\mathbb Z)$, using one for a trivial torsion group. Then $(eu)^2=0$ integrally. For a line bundle $L$ of class $eu$, the oriented real four-plane bundle underlying $L\oplus L$ has Euler class zero. The fiber sphere is 2-connected, and the primary section obstruction is this Euler class. A section without zeros exists through the four-skeleton. Its two components generate $L$ there and so give a map to the projective line of one-dimensional quotients of $\mathbb C^2$, pulling the quotient bundle back to $L$.

For each dimension $j\ge5$ through $\dim X$, postcompose on the previous skeleton by a self-map of $S^2$ of degree the exponent $m_j$ of $\pi_{j-1}(S^3)$, finite by Serre's finiteness theorem for odd spheres. This kills the attaching maps. Indeed for $i\ge3$ the Hopf projection induces an isomorphism from $\pi_i(S^3)$ to $\pi_i(S^2)$. Postcomposing the Hopf projection by degree $m$ multiplies its Hopf invariant by $m^2$ by squaring the degree-two class in the mapping cone. It is therefore homotopic to the Hopf projection precomposed by a degree $m^2$ map on $S^3$. This last map can be taken to be the group power map, inducing multiplication by $m^2$ on all positive homotopy groups. Hence the postcomposition kills $\pi_{j-1}(S^2)$ for $m=m_j$. Extend over the cells and continue. Taking $N_X=e\prod_j m_j$ works since the second cohomology is detected on the four-skeleton. Necessity of rational square zero for any nonzero multiple follows from the sphere's cohomology.

It follows that $R(X,A)$ is exactly the projection of the rational system
$$
 u\in H^2(X;\mathbb Q),\qquad u^2=0,\qquad
 \langle u,A_0\rangle=1,\qquad \langle u,A_i\rangle=y_i .
$$
Indeed one direction divides by $v_0$, while the other clears denominators and then uses the uniform multiplier. These are polynomial equations in a finite-dimensional rational space.

## Building the ratios and exact degrees

We use the geometric realization proved in [Lemma 4 of the accompanying proof](RestrictionSpectra.md). For any list of integral homogeneous quadratic equations one can prescribe as a sphere degree spectrum the entire set of integer solutions on an integral frame of the indicated six-manifold. For the construction, thicken a wedge of two-spheres to a seven-dimensional handlebody and attach four-handles by sums of Whitehead products encoding the equations. Maps extend across those handles when the equations hold. In the boundary, capped plumbings of the two-spheres give four-cycles on which cup squares evaluate to twice the original equations, forcing necessity. The linked proof gives the embeddings, framings and basis check. Keeping just some of the frame takes the coordinate projection.

Given a rational Diophantine presentation, write its equations as arithmetic gates after clearing constants. Homogenize all gates with a common scale $h$, for instance $UV=hW$ for multiplication, $h(U+V)=hW$ for addition, $hU=c h^2$ for an integral constant and $hU=0$ for a zero test. Keep the scale mark and input marks. At nonzero scale any integer solution divides to a rational one. Conversely every rational solution lifts by taking a common denominator for all intermediate quantities. Solutions at zero scale are ignored. This proves Theorem 1 and both implications between 1 and 2 of Theorem 2.

Clearly 4 implies 3, and 3 implies 2. For the last implication assume 1 and fix a set $D$ as in 4. By the Davis–Putnam–Robinson–Matiyasevich theorem and assertion 1 there is a rational Diophantine system whose rational projection is exactly $D$, including integrality of the input coordinates. Signed integer variables can be expressed by differences of naturals, with natural values imposed by sums of four squares. Use the preceding gates with scale $B$ and input numerators $U_i$. Introduce integer output coordinates $x_i$, an additional integer $h$ and fresh witnesses satisfying
$$
 x_i^2=h z_i,\qquad hU_i=B x_i,\qquad
 B^2=h^2+\sum_{j=1}^4 w_j^2 .
$$
If $h=0$ the output is zero, which belongs to $D$. Otherwise $B\ne0$, hence $x/h=U/B\in D$ and closure gives $x\in D$. Conversely take $h=1$ for each desired output, clear every gate denominator by $B>0$, set $z_i=x_i^2$ and use the four-square theorem for $B^2-1$. These are homogeneous quadratics, so geometric realization followed by projection proves 4. $\square$

The distinction between the two constructions is essential. Homogenization by a single denominator suffices for ratios, but may lose small integral vectors in an exact degree spectrum. The independent output scale restores them.

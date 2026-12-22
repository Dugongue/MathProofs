# Universal topology in linear images of attractors without slicing

We realize every nonempty finite complex up to homotopy in the small links of a **linear image of the whole global attractor** of a rational quadratic differential equation. All forward solutions converge to the same point. The image itself is contractible. Its puncture, even arbitrarily close to the point, can carry a prescribed fundamental group, an undecidable extension problem or a finite diagram of changing homotopy types.

We build on [Yuan and Sun](https://hexagonmath.org/pdf/2612.05984v1), [Ganz](https://hexagonmath.org/pdf/2612.00734v1#page=92) and the ensuing [constant forcing construction](../CubicIncidenceAndDecisionProblems/Attraction.md). We use [the box observation theorem, Theorem 1](../IncidenceAndCatalystLaws/Flows.md). That note's Theorem 3 takes a hyperplane section before projection. Here there is no input constraint or selection of trajectories. We make the necessary identifications by a polynomial map on the entire box.

## 1. Controlling the link

For a tuple of programs write $B$ for the set of nonhalting positions. The box theorem supplies one rational quadratic field plus an effectively varying rational constant forcing. Every solution tends to the unique equilibrium and there is a compact global attractor. A fixed linear observation of this attractor can give any prescribed rational polynomial image, with zero constant term, of a box $0\le v_i\le h_i$. Each side is positive exactly for its prescribed increasing Boolean predicate of $B$. Indeed take linear combinations of the monomial coordinates. The observed equilibrium is zero. All dimensions may depend on the fixed finite data.

**Theorem 1.** Let $K_S$ be finite simplicial complexes on the same full nonempty vertex set $[m]$, increasing by inclusion for $S\subseteq[n]$. There is such a field and one linear observation with image $Y$ of the global attractor such that $Y$ is star shaped about zero. The normalized small links of $Y$ deformation retract onto an explicit finite polyhedron depending only on $K_B$, homotopy equivalent to $K_B$. The same holds for the radial directions of all nonzero points of $Y$. No lower bounds on the positive side lengths are required.

**Proof.** Use one coordinate $v_\sigma$ per nonempty face of $K_{[n]}$, active for $\sigma\in K_B$, and two always positive sides with coordinates $r,s$. Put $\lambda=r+s$ and $t=r/\lambda$ when $\lambda>0$. Divide $[0,1]$ into $m$ equal chambers. Write $a_k$ for their midpoints. Let $A(t)$ be the product of the squares of $t-j/m$ for $1\le j<m$, and let $p(t)=\prod_k(t-a_k)$. Choose interpolation polynomials $f_\sigma$ whose values at $a_k$ are zero for $k\in\sigma$ and $k$ otherwise.

Observe the following coordinates, where $X=\sum_\sigma x_\sigma$,
$$
 x_\sigma=\lambda^D A(t)v_\sigma,\quad
 y=X p(t),\quad y'=X t p(t),\quad
 z_\sigma=x_\sigma f_\sigma(t).
$$
A sufficiently large positive $D$ clears all denominators and gives zero at $\lambda=0$. These are rational polynomials. Scaling $v$ proves star shapedness.

Let $u$ vary over the simplex of probability vectors on the active faces. Put
$$
 W(t,u)=(u,p(t),tp(t),(u_\sigma f_\sigma(t))_\sigma).
$$
All nonzero outputs have this direction. It determines $u$ by dividing $x$ by $X$. Away from the midpoints $y'/y$ recovers $t$. At two distinct midpoints $a_k,a_l$ the directions agree precisely when every face of positive mass contains both $k,l$.

For fixed $t,u$ the achievable radii run from zero through
$$
 R(t,u)=A(t)\left(\max(t/h_r,(1-t)/h_s)\right)^{-D}
 \left(\max_{\sigma\ \mathrm{active}} u_\sigma/h_\sigma\right)^{-1}\|W(t,u)\|.
$$
This follows by maximizing $\lambda$ and the sum of the $v_\sigma$ independently. On each chamber the normalized link at radius $\epsilon>0$ is therefore the image of $R\ge\epsilon$ by unit normalization of $W$. This map restricted to one chamber is a homeomorphism onto its image by compactness and injectivity.

For all sufficiently small $\epsilon$, movement straight toward the chamber midpoint at fixed $u$ stays feasible. Indeed the factor multiplying $A$ is bounded above and bounded away from zero, and its logarithm is uniformly Lipschitz in $t$ by the displayed formula. Near every internal wall, the inward logarithmic derivative of $A$ tends to positive infinity because of its double zero. Comparison of logarithmic differences proves uniform inward increase there. On the compact remainder $R$ has positive minimum. Thus all sheets retract simultaneously onto their midpoint simplices. The maps agree on overlaps since those are already fixed. For the full direction set omit the internal walls. This same homotopy is continuous there, since a sequence of parameters approaching a wall cannot converge in direction to a represented point by the recovery of $t$ there.

In simplex $k$ move all mass on faces missing $k$ linearly to the singleton $\{k\}$. Intersections are fixed. This gives the common core, in coordinates $y=y'=z=0$, identified by $u$ with
$$
 C(K)=\bigcup_{k=1}^m\Delta\{\sigma\in K:k\in\sigma\},\qquad K=K_B .
$$
Each intersection indexed by a nonempty $I$ is a simplex if $I\in K$ and empty otherwise. The finite nerve lemma gives the assertion. $\square$

**Theorem 2.** For every subcomplex $L\subseteq K_B$ the core $C(L)$ is cut out on the normalized small link by setting $y,y',z$ and all face coordinates outside $L$ to zero. The link together with any finite family of these subspaces models the corresponding diagram of complexes up to compatible homotopy equivalences. In particular the links realize arbitrary finite simplicial inclusion diagrams inside one fixed flow. The punctured image inside any sufficiently small closed ball has the same homotopy type as its outer link.

**Proof.** The coordinate assertion follows from the midpoint interpolation. A natural equivalence from $K$ to its core is given on the barycentric subdivision by sending a nonempty face to its coordinate vertex and extending linearly in simplex coordinates. Indeed a chain has nonempty intersection. Cover the subdivision by the subcomplexes of chains whose smallest face contains $k$, and the core by the displayed simplices. The map respects covers and induces identity of nerves. Intersections on the source are cones on their least face and intersections on the target are simplices. Thus it is a homotopy equivalence by gluing along subcomplexes, or by induction on the cover size applying the same argument to intersections. The formula restricts to each subcomplex. For an arbitrary finite diagram of subcomplex inclusions take the union as ambient complex.

On the punctured ball first move $t$ toward its midpoint as above keeping the radius fixed, then perform the mass transfers. Continuity at positive radii follows locally by the compact sheet argument on closed annuli. This gives the product of the core with the punctured radial interval, which retracts to its outer end. $\square$

## 2. Arithmetic and decision problems

**Theorem 3.** For every computably enumerable set $E$ of nonnegative integers one fixed equation, one fixed observation and one fixed subspace of the normalized small links have the following property. A prescribed family of maps on the subspace to $S^2$ given by two degrees $(1,n)$ extends continuously to the link exactly for $n\in E$. The link is simply connected. Its degree equations can have simultaneous solutions over every residue ring, compatible under reduction, at every input.

**Proof.** Use the [uniform extension theorem](../PartialObservationsAndArithmetic/topology.md) with its fixed simply connected four-complex $K$ and distinguished wedge $L$ of two two-spheres. Recall the mechanism. The four-cell attaching maps are sums of Whitehead products, so in $\pi_3(S^2)$ the extension tests are twice the quadratic forms on the sphere degrees. The cited theorem gives the required integral solvability set and compatible profinite points for the divided equations. Use a finite simplicial model of the pair, by simplicial approximation of the attaching maps and mapping cylinders before capping. These replacements preserve the pair up to homotopy and retain the degree description.

Apply Theorems 1 and 2 with constant predicates. On $C(L)$ prescribe the degree maps composed with a fixed homotopy inverse to the subdivision equivalence for $L$. The commuting equivalences of Theorem 2 identify the images of the restriction maps on homotopy classes into $S^2$. Membership in those images gives actual extension by homotopy extension for subcomplexes, followed on the link by the core retraction. Thus the same equations apply. The compatible residue solutions are assertions about the degree equations, without invoking a notion of a continuous map modulo an integer. $\square$

**Theorem 4.** For a single fixed observation and equation with effectively varying constant forcing, simple connectivity of the unsliced small link can be undecidable even when every such link is connected and integrally acyclic. For another single equation with all coefficients fixed, nullhomotopy in the link of words in finitely many fixed arcs is undecidable.

**Proof.** Use the two-dimensional acyclic presentation complex with nontrivial fundamental group from [Flows, Theorem 4](../IncidenceAndCatalystLaws/Flows.md). Its relators $x^2=y^3=z^5=xyz$ give an invertible integral cellular boundary in degree two and the permutations $(12)(34),(135)$ and the inverse of their product give a nontrivial representation. Use a spanning tree of a triangulated model for the halting stage and the full model for the nonhalting stage. These have the same vertex set as required in Theorem 1. For the second assertion take a simplicial model of a Novikov–Boone presentation with undecidable word problem. The subdivision map of Theorem 2 sends a fixed edge alphabet into fixed arcs of the normalized links, preserving the word problem by homotopy equivalence. $\square$

**Theorem 5.** Fix $n\ge1$ and $d\ge2$. There is one field and one observation whose unsliced small links are simply connected and have torsion-free integral homology concentrated, apart from degree zero, in degree $d$. Computing the parity of their degree-$d$ Betti number from the promised rational forcing costs exactly as much in successive batches of halting queries as determining the entire nonhalting subset $B$. For batch capacities $b_1,\ldots,b_r$ both tasks are possible precisely when
$$
 \prod_{i=1}^r(1+b_i)\ge n+1.
$$

**Proof.** Wedge $n$ triangulated $d$-spheres at a vertex and fix a spanning tree in each. For subset $S$ keep spheres indexed by $S$ and only the trees in the other positions. Theorem 1 gives degree-$d$ rank $|B|$. To ensure recoverability of the precise index set, each sphere has a top face unique to it. Its observation coordinate is nonzero somewhere in the image precisely for membership in $B$, by choosing $t$ at a midpoint and the corresponding $v_\sigma$ positive. Thus coincident forcings have identical subsets. On the promise, a generating program tuple can be found by enumeration and rational comparison.

Apply [the finite evidence graph theorem](../DecisionSwitches/Queries.md) on subsets ordered by deletion. The program tuple enumerates such a walk starting at the full set. Conversely a program enumerating deletions supplies one program per position halting at deletion, hence an effective forcing preserving the final subset. Every single-deletion chain of length $n$ forces $n$ answer changes for parity, and even the full subset changes at most $n$ times. The cited theorem gives the claimed exact capacities. $\square$

The observation is essential to these assertions. In particular the whole observed image contracts to zero even in the examples with undecidable homotopy. No topological assertion about the punctured unobserved attractor is used.

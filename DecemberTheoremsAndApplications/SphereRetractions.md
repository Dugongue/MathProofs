# Retraction onto one sphere in a fixed six-manifold

There is a fixed smooth closed simply connected stably parallelizable six-manifold $M$ with $H_2(M;\mathbb Z)$ free and $H_3(M;\mathbb Z)=0$ with the following properties. Fix a standard enumeration $W_e$ of the computably enumerable subsets of the natural numbers.

1. There are oriented embedded two-spheres $A_{e,t}$ in $M$ with primitive homology classes given by quadratic polynomials in $e,t$. The sphere is a retract of $M$ exactly when $t\in W_e$.
2. The set of degrees on $A_{e,t}$ of restrictions of maps $M\to S^2$ is exactly $\mathbb Z$ in the affirmative case and exactly $\mathbb Z\setminus\{-1,1\}$ otherwise.
3. In **both** cases the identity of the sphere extends to $M$ after localizing its target at any proper localization of $\mathbb Z$. Every map from this sphere to any target for which its Whitehead square has finite order also extends.
4. On these inputs retraction is equivalent to the existence of prime-local extensions whose pulled-back degree-two generators have a common rational image. The obstruction survives only if one keeps track of compatibility.

Here the parameter is the single marked sphere. The map to extend is always its identity. The decision problem on primitive classes in this fixed homology lattice is computably enumerable complete. Every class is represented by an embedded sphere, and the answer is independent of the representative.

This is an informal application of [the six-manifold construction](SpinSix.md) to the setting of [Manin, §§7–8](https://arxiv.org/pdf/2007.10632) and [Ganz, Theorem 4.19](https://hexagonmath.org/pdf/2612.00484v2). The argument uses no December manuscript. We make no claim of priority. The degree functional generalizes the single-parameter marking of the [earlier eight-dimensional construction](https://github.com/Dugongue/MathProofs/blob/6a758fa9f9389ffe5db3fc5de12063bfc14611ef/ComplexityLensIntegralLocalGlobal/Topology.md). Here one fixed six-manifold handles the entire two-parameter family.

## What the manifold construction supplies

For any fixed finite list of nonzero homogeneous integral quadratics $Q_j(x)$, use the manifold and the map $M\to X$ constructed in [the preceding note](SpinSix.md). The four-complex $X$ has one two-sphere per variable and one four-cell per equation. Its attaching maps are the corresponding sums of Whitehead products. There is a basis of $H^2(M;\mathbb Z)$ in which the first block is pulled back from the spheres of $X$. Write the coordinates of a class as $(x,z)$ in the two blocks.

If a class comes from the generator of $S^2$ by a map $M\to S^2$, its square vanishes. Pairing that square with the extra basis classes and evaluating on $[M]$ gives $2Q_j(x)$, so $Q_j(x)=0$ for all $j$. Conversely every such integral solution gives a map through $X$ with class $(x,0)$. On the two-spheres of $X$ one uses the degrees $x_i$, and the attaching obstructions are the $Q_j(x)$ times the Whitehead square of the identity. In particular the projection of the spherical classes to the first block is exactly the integral zero set.

A homology vector supported on the dual of the first block has image in $\pi_2(X)$ given by the corresponding linear combination of inclusions, by Hurewicz. The same linear combination therefore evaluates the restriction of any map built through $X$ on a sphere representing that vector.

## Encoding two parameters by one degree

By [Diophantine representation](https://math.mit.edu/~poonen/slides/h10.pdf) choose one integral polynomial $P(E,T,Z)$ such that
$$
 t\in W_e\quad\Longleftrightarrow\quad
 \exists Z\in\mathbb Z^k\quad P(e,t,Z)=0.
$$
Use multiplication and affine gates to evaluate $P$ on inputs $b,c,Z$ with output $v$. Homogenize each gate equation to degree two with the variable $a$. At $a=1$ the equations force exact circuit evaluation. Add new variables and equations
$$
 ar=b^2+c^2,\qquad a\ell=r^2,\qquad
 ad=2\sum_{i=1}^4 u_i^2+3\sum_{i=1}^4 w_i^2-a^2,\qquad dv=0.
$$
This system is fixed once and for all and defines $M$ as above. The homology class of the marked sphere acts on cohomology by
$$
 \lambda_{e,t}(x,z)=(1+e^2+t^2)a-2eb-2tc+r .
$$
The coefficient of $r$ is one, which proves primitivity.

Suppose the restriction has degree one. Multiplying the equation $\lambda_{e,t}=1$ by $a$ and using the first new relation gives
$$
 a=a^2+(b-ea)^2+(c-ta)^2.
$$
Thus $a$ is zero or one. At zero this identity gives $b=c=0$, and $a\ell=r^2$ forces $r=0$, contradicting the degree. At one it gives $b=e,c=t$. Since one cannot be twice a nonnegative integer plus three times another, $d\ne0$. Thus $v=0$ and $P(e,t,Z)=0$.

Conversely evaluate the circuit at such a witness and use $a=1$, $b=e$, $c=t$, $r=e^2+t^2$, $\ell=r^2$, $d=-1$ and $u=w=0$. This gives a degree-one restriction. Identifying the sphere with the target, any degree-one map is homotopic to the identity. Homotopy extension along the embedding gives an actual retraction. Degree minus one is equivalent by postcomposition with a reflection.

## Every other degree and the comparison tests

For any integer $|h|\ge2$, start with any integral witnesses $Z$, evaluate the circuit at $e,t,Z$, and scale all its coordinates and $a,b,c,r,\ell$ in the preceding construction by $h$. The homogeneous equations still hold and the degree is $h$. Write $h^2=2A+3B$ with $A,B$ nonnegative integers, using $B=0$ for even $h$ and $B=1$ for odd $h$. Represent $A,B$ by four squares each and take $d=0$. This works regardless of the value of $v$. The constant map supplies degree zero.

For a proper localization invert a prime $p$ that becomes a unit. Divide the solution for $h=p$ by $p$ in the coefficient ring. This gives a solution of degree one there and hence an extension into the localized sphere by the same attaching calculation. Whitehead products on localized homotopy groups are bilinear over the coefficient ring by clearing denominators.

For a map from the marked sphere to $Y$ let $\alpha$ be its class in $\pi_2(Y)$ and suppose $[\alpha,\alpha]$ has order $N$, allowing $N=1$. Take the integral solution for $h=1+N$ and **subtract $N$ from the $r$-coordinate only**. All quadratics still vanish modulo $N$, and the degree functional is now exactly one over the integers. Using the adjusted multiples of $\alpha$ on the wedge, the attaching obstructions vanish. The composite from the marked sphere represents $\alpha$ itself, even if $\alpha$ has infinite order. Homotopy extension again imposes the given map.

Finally suppose for each prime $p$ that an extension into the $p$-local sphere exists and that its pulled-back generator is the restriction of the same rational class, in the sense of equality after rationalization. Since $H^2(M;\mathbb Z)$ is free, the intersection of these local lattices in rational cohomology is the integral lattice. The common class therefore has integral coordinates. Its square is zero rationally because it comes from each localized sphere. Pairing with the extra basis classes forces the integral equations $Q_j(x)=0$. Its degree is one, so the preceding argument gives a retraction. The reverse implication follows by localizing a retraction. Compatibility of these cohomology classes suffices here without choosing compatible homotopies.

## Effective marking

Since $M$ is simply connected, Hurewicz and general position give a smooth embedded sphere in each two-dimensional homology class. Representatives of the same class are homotopic as parametrized maps. Whether a degree-one restriction exists is consequently independent of the representative.

The reduction may output just the displayed integer vector. Alternatively fix a finite smooth triangulation of $M$ and coordinates for its second homology. Enumerate finite triangulated two-spheres and piecewise linear embeddings into this triangulation with real algebraic barycentric data. Test intersections of finitely many simplices by linear feasibility and compute the homology class by subdivision. For termination, triangulate the smooth pair consisting of the manifold and a smooth sphere representative. By compatibility of smooth triangulations this gives a piecewise linear embedding in the fixed triangulation. Subdivide its domain until every simplex maps linearly into one target simplex. Keep those target simplices fixed. Existence of vertex coordinates giving such an embedding is a first-order condition over the reals with rational coefficients, since one can quantify over barycentric coordinates to express injectivity. It therefore holds over the real algebraic numbers by real closed field transfer. The new map is homotopic to the original by straight segments in the selected simplices. This yields the desired marked subpolyhedron with the homotopy extension property. This procedure outputs an oriented piecewise linear sphere. Smooth representatives exist independently by the preceding paragraph.

As in the earlier construction, suspension always splits the inclusion up to homotopy. Take maps of restriction degrees three and two. On the suspension of the ambient manifold pinch to two copies, apply the two suspended maps and reverse the orientation on the second target sphere before folding. By naturality of pinching the restriction to the suspended marked sphere has degree one. This gives a homotopy retraction even in all the negative instances.

For arbitrary marked classes, positive instances can be enumerated by simplicial approximation of maps $M\to S^2$ and computation of the induced degree on the class. Restricting the reduction to any fixed $e$ for which $W_e$ is complete gives the matching lower bound. In particular even along a single quadratic sequence of primitive classes there is no decision algorithm.

**Citation correction.** In the public version of [the fixed-pair construction](SpinSix.md) the hyperlink labelled Ganz, Theorem 4.19 points to Manin's earlier paper. The intended source is [David Ganz, *Manin's bilinear conjecture and the decidability of map extension*, Theorem 4.19 and Corollary 4.20](https://hexagonmath.org/pdf/2612.00484v2). The comparison concerns a fixed finite pair with varying boundary maps. The manifold and degree calculations above are independent of that comparison.

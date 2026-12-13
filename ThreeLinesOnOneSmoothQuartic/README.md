# A jump from two lines to three on one smooth quartic

**Theorem.** Assuming the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ of [Bhargava and Burungale](https://arxiv.org/abs/2611.16130), there exist one smooth Fano quartic $X/\mathbb Q$, a point $o\in X(\mathbb Q)$ and a plane conic $p : \mathbb P^1\hookrightarrow X$ with the following properties.

* For arbitrary rational points of $X$, one can decide whether at most two rational lines connect them.
* For $n\in\mathbb N$, the question whether **three** rational lines connect $p([1:n])$ to $o$ is computably enumerable complete. Every positive input has distance exactly three, and every negative input has infinite distance.

In particular on this one quartic every fixed positive bound from three onward has computably enumerable complete reachability, and unrestricted reachability has the same complexity. The jump is internal to this example. We make no general two-line decidability claim for other quartics.

## 1. The two-line algorithm

Use the quartic construction in Section 1 of *Every computably enumerable graph as rational lines on a smooth Fano quartic*. Its rational lines are precisely the joins of rational unit vectors $a,d$ in disjoint coordinate blocks satisfying a fixed list of affine bilinear equations. Distinct such lines meet only at block endpoints.

Equality and one-line incidence of two points are decidable directly. For distinct points failing those tests, a two-line chain must have a common block endpoint. A point with both blocks active lies on at most one line, obtained by its two projections and checked directly. If either point is of this type there are at most two candidate junctions to check. Points lying in one block alone must have the prescribed unit-vector coordinates to occur on any line. If they lie on opposite sides, there is no two-edge path. For two on the same side, the possible common neighbours are unit vectors satisfying two lists of affine **linear** equations, obtained by fixing each given endpoint in the bilinear system.

Compute the affine solution space over $\mathbb Q$. If nonempty, its point $u$ closest to zero is rational by orthogonal projection, and all candidates are $u+v$ with $v$ in its rational direction space. The condition is $\|v\|^2=1-\|u\|^2$. Negative and zero right sides are immediate. For a positive right side homogenize and apply the effective Hasse–Minkowski theorem to the resulting rational quadratic form. There is no nonzero solution at infinity since the norm is positive definite. This proves the first assertion for every quartic of this construction.

## 2. From a fixed computably enumerable complete set to three edges

By the same projective witness construction as in Section 2 of the graph theorem, with just one output coordinate, take a fixed list of affine quadratic equations $Q_j(z)=0$ whose rational solutions are unit vectors with $z_0=3/5$. A fixed rational linear map $S$ on them has image

$$
 \left\{R((1,n)^{\mathsf T}): n\in E\right\},
 \qquad R(r)=rr^{\mathsf T}/\|r\|^2,
$$

where $E$ is a computably enumerable complete set. In particular $Sz$ is a unit vector for every valid witness.

Use left vectors $(A,B)$ in the state and witness spaces, and right vectors $(z,\kappa)$ in the witness space plus one coordinate. Both whole vectors must be unit vectors. Write $\lambda=(5/3)B_0$. Impose

$$
 \kappa A=0,\quad \kappa(1-\lambda)=0,\quad
 (1-\kappa)B=\lambda z,\quad
 (1-\kappa)A=(1-\lambda)Sz .
$$

Write $Q_j(z)=q_j(z,z)+\ell_j(z)+c_j$ with $q_j$ bilinear and $\ell_j$ linear, and add

$$
 q_j(B,z)+\lambda\ell_j(z)+c_j\lambda(1-\kappa)=0.
$$

Every constraint is affine in each block separately, so the quartic construction applies. The fixed right endpoint is $o=(0,1)$ and the marked left endpoints are $(R(r),0)$, lying on the plane conic $[\|r\|^2:rr^{\mathsf T}]$ in homogeneous coordinates.

At a marked left endpoint $\lambda=0$, so every neighbour has $\kappa=0$ and satisfies $Sz=A$. Such a right neighbour can lead to a different left endpoint only if $\lambda\ne0$ there, since otherwise $B=0$ and $A$ remains $Sz$. For $\lambda\ne0$ the equality $B=\lambda z$ shows that the last group of equations forces $Q_j(z)=0$ for every $j$. Consequently an invalid input cannot leave its marked vertex except along edges ending in leaves.

Conversely, with a valid unit witness $z$ giving the desired $A=Sz$, the path

$$
 (A,0)\;-\;(z,0)\;-\;(0,z)\;-\;(0,1)
$$

satisfies every equation at each step, with the left and right roles alternating. Its endpoints cannot be adjacent since $\kappa=1$ forces $\lambda=1$. Their distance is odd by bipartiteness. Thus the distance is three. Enumeration of rational chains proves the corresponding upper bounds.

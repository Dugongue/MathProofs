# Integral orbit intersections invisible to every finite quotient

**Result.** There are fixed commuting integral upper unitriangular matrices $G_i$, a fixed rational linear subspace $W$ and an affine line of starting vectors $v(n)=v_0+nv_1$ over the integers such that the following hold for $n\ge0$.

* Each $N_i=G_i-I$ has rank at most two, $N_i^3=0$, and $N_iN_j=0$ for distinct indices.
* The group orbit meets $W$ for a computably enumerable complete set of parameters under many-one reductions. The forward semigroup has exactly the same yes instances.
* The Zariski closure of either orbit is a graph isomorphic to affine space. Its intersection with $W$ is smooth and geometrically integral of positive dimension. Over the rationals there is even a polynomial choice of hitting exponents in $n$ for the interpolated action.
* Every congruence test succeeds. In fact in **every finite quotient of the ambient additive lattice** the orbit image meets the image of the integral points of $W$.

Here and below we take the [smooth diagonal theorem](SmoothDiagonal.md) over the integers as input, including its dependence on the [December Vojta manuscript](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). The reductions are elementary. Compare [Potapov and Semukhin](https://doi.org/10.1016/j.jcss.2018.09.003) for low-dimensional reachability and [Bell and Potapov](https://www.sciencedirect.com/science/article/pii/S0304397507007840) for matrix undecidability. These are distinct restrictions on the generators and targets. No priority claim is made.

## The graph and the integral orbit

Write the fixed system as $\sum_i a_i y_i^2=b(n)$ with column vectors $a_i$ and $b(n)=c+2ne_1$. Use coordinates $(z,y,h)$ in that order, with $h$ a scalar. Set
$$
 G_i(z,y,h)=(z+(2y_i+h)a_i,\ y+h e_i,\ h),\qquad
 v(n)=(-b(n),0,1),\qquad W=\{z=0\}.
$$
The displayed matrices have the stated ranks and products, since applying $N_i$ twice gives $(2ha_i,0,0)$. By summing the arithmetic progression of increments, the product of powers with exponents $u$ sends $v(n)$ to
$$
 \left(\sum_i a_i u_i^2-b(n),u,1\right).
$$
The formula holds for negative powers too, or defines the polynomial interpolation over any characteristic-zero field. Signs of the exponents do not affect the first component. Thus either integral hitting problem is precisely solvability of the diagonal system, and either orbit is dense in the indicated graph since the nonnegative integer grid is Zariski dense. The intersection with $W$ is isomorphic as a scheme to the original fiber.

The two polynomial sections give compatible hitting exponents at all powers of each prime by selecting a section with unit denominator. Together these give a vector of profinite integers. Modulo any integer $m>0$ take nonnegative representatives of this vector. The resulting orbit point agrees modulo $m$ with an integral vector obtained by zeroing its $z$ coordinates. Every finite quotient of the lattice factors through such a reduction, for example with $m$ the order of the quotient.

There is a sharp distinction **within the class with vanishing mixed products**. If also $N_i^2=0$ for every $i$, a product of powers applied to $v$ equals $v+\sum_i u_iN_i v$. Hitting any given rational affine space is integer linear feasibility, decidable also with nonnegative exponents. The mixed-product condition is essential.

## Square-zero generators and one scalar observation

A second construction uses the bilinear products in [the switching argument](Schedules.md). It keeps the target fixed and the smooth intersection. Use coordinates $(p,u,w,z,h)$ with $p,u,w$ of the same length as $y$. For each $i$ let $L_i$ add $h$ to $u_i$ and the old $w_i$ to $p_i$. Let $R_i$ add $h$ to $w_i$ and the old $u_i$ to $p_i$. All other coordinates stay fixed. These are commuting zero-one unitriangular matrices with rank-two square-zero differences from the identity. The mixed product of the two differences for index $i$ sends $h$ into $p_i$, explaining the change from the linear case.

Start at $(0,0,0,-b(n),1)$. Powers with exponents $s,t$ give $(s_i t_i)_i$ in the first block and $(s,t)$ in the next two. Take the fixed subspace cut out by
$$
 u=w,\qquad z+\sum_i a_i p_i=0.
$$
Its orbit-closure intersection again eliminates to the original diagonal system. The entire argument about signs and finite quotients carries through by using equal left and right exponents.

Finally, for each generator $G$ of this second construction use $G\otimes G$ and start at the tensor square of the starting vector. The new matrices still commute, are zero-one upper unitriangular, and satisfy $(G\otimes G-I)^3=0$ by expansion. Let $\ell_j$ be the fixed integral linear equations cutting out the last subspace. The single functional $\sum_j\ell_j\otimes\ell_j$ evaluates on orbit points to a sum of squares of integral residuals. Thus hitting **one fixed hyperplane** gives the same complete set of parameters, now with a quadratic starting vector. All finite quotient tests still pass since the original orbit vector is congruent to a genuine vector of the subspace and taking tensor squares preserves congruence. The smooth-intersection assertion applies to the preceding systems of linear tests. Replacing all equations by a sum of squares changes the geometry over an algebraic closure.

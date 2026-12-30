# Sharp rational approximation at undecidable nearest points

In the [unit-circle nearest-point construction](../UnitOrbit/README.md) one can impose the following additional property. Write $H$ for the standard height of rational affine vectors, using the maximum of the primitive integral homogeneous coordinates. For **every rational centre** $c$ on the unit circle and every integer $L\ge1$ there is a rational point $x$ on the fixed smooth rational affine cubic with
$$
 H(x)\ll H(c)L,\qquad 0<\|x-c\|^2-1\ll L^{-2}.
$$
The constants are independent of $c,L$. At each fixed rational centre the exponent two in point height is optimal for strict approximation. In fact for any rational vector $x$ outside this ball one has
$$
 \|x-c\|^2-1\ge\frac{1}{H(c)H(x)^2}.
$$
Indeed the difference is $\|x\|^2-2\langle c,x\rangle$ since $\|c\|=1$. Its denominator divides the denominator of $c$ times the square of that of $x$.

Under the integer-definition hypothesis, exact attainment on the same cubic can still occur at precisely any prescribed computably enumerable subset of rational centres. Thus the sharp exponent and explicit near minimizers do not yield a decision method for attainment. All terminality, index, descent and local conclusions of the unit-circle result persist. The approximation construction itself requires no arithmetic definability hypothesis.

## 1. Two conjugate contacts

Use the notation $r_0,s_0,\lambda,M,P^0,J,G$ of [the unit-circle proof](../UnitOrbit/README.md). In its projective input adjoin a disjoint constant family over the parameter line with fibre
$$
 [x_1:x_2:x_3]=[1:\pm\sqrt2:1].
$$
It has no rational points. Present it in its own coordinate block by $x_1=x_3$ and $x_2^2=2x_1^2$, using coordinate multiples of the linear equation.

Use the Segre embedding with the parameter, multiplying the quadrics by all parameter monomials of degree two. The original graph and this Segre block together are cut out by their separate equations and all cross products of coordinates. Order the two row blocks compatibly, so the linear fibre restriction is still the common direction in the two rows.

For $c=(c_1,c_2)$ on the unit circle set
$$
 B(c)=\tfrac12\begin{pmatrix}1+c_1&c_2\\c_2&1-c_1\end{pmatrix},
 \qquad
 D(h)=\tfrac14\begin{pmatrix}1&h&1\\h&2&h\\1&h&1\end{pmatrix}.
$$
Here $B(c)$ is the unit projector to the parameter direction. In the new block take
$$
 y=r_0 B(c)\otimes D(h),\qquad j=0,\qquad w=(1+s_0)c,
$$
setting all unused entries to zero. At $h=\pm\sqrt2$ we obtain the two unit-sphere contacts before auxiliary perturbation. For every $h$ the reflection in the definition of $P^0$ fixes $(y,0)$ because it fixes both endpoints and $y$ is affine linear in $h$. Thus $P^0=\operatorname{tr}(y^3)$.

The matrix $y$ has rank at most two and trace $r_0$. Furthermore $J(y)=c\|y\|^2$ by the row blocks. Therefore
$$
 \begin{aligned}
 \|y\|^2-r_0^2 &=r_0^2(h^2-2)/4,\\
 \operatorname{tr}(y^3)-r_0^3&=\tfrac32 r_0(\|y\|^2-r_0^2).
 \end{aligned}
$$
The second identity is the sum-of-cubes formula on the two eigenvalues.


## 2. A rational correction

Write $b=3r_0/2+\lambda(1+s_0)$. Before adding $G$ the expression $MP-M$ on the preceding slice equals $b(\|y\|^2-r_0^2)$. Pick a sufficiently large fixed integer $D$ and prescribe
$$
 G(v,w,z_1e_1)=\frac{b r_0}{4D^2}\operatorname{tr}(y)\,z_1^2 .
$$
This is compatible with the construction. Indeed $z_1$ belongs to the first five auxiliary coordinates. Keep $G$ at most linear in a separate auxiliary coordinate $u$ for rationality as in [§3 of the unit-circle proof](../UnitOrbit/README.md). The Hessian block on all other auxiliary directions outside the first five still varies freely. The five derivative conditions can be supplied by independent small multiples of $z_i^2 z_{j_i}$ with $j_i$ distinct in that block. The coefficient of $u$ may still be nonzero. Consequently all required Zariski opens meet the small real coefficient neighbourhood for sufficiently large $D$ by the same incidence argument. The new prescription replaces the extra restriction in §4 of that proof.

Take positive integers $p,q$ with $p^2-2q^2=-1$. Put $h=p/q$ and $z=(D/q)e_1$. Then the deficit in $MP$ is exactly $b r_0^2/(4q^2)$ before the correction, which is precisely the added term. The resulting rational point $x$ satisfies
$$
 P(x)=1,\qquad
 \|x-c\|^2-1=(D^2-r_0^2/4)/q^2>0 .
$$
Its coordinates are bounded and have common denominator dividing a fixed integer times $H(c)q$.


Starting from $1+\sqrt2$ and multiplying successively by $3+2\sqrt2$ gives these solutions with increasing unbounded $q$ and ratio of consecutive denominators $3+2p/q<6$. Choosing the first $q\ge L$ proves the bounds. The polynomial identity also supplies a single rational family of strict approximants indexed by the centre and the Pell solutions, independent of the prescribed set. In contrast, on any undecidable specialization there is no recursive height bound in the centre height for exact minimizers on the positive instances, by the finite height argument in the unit-circle proof.

# A six-manifold for all anticanonical charts of the split sextic del Pezzo surface

Let $S$ be the blowup of $\mathbb P^2_{\mathbb Z}$ in its three coordinate sections. In plane coordinates $u_1,u_2,u_3$ a basis of the anticanonical system consists of $u_1u_2u_3$ and the six monomials $u_i^2 u_k$ with $i\ne k$. Write $D_+(\lambda)$ for the open complement of the section with coefficient vector $\lambda$ in this basis, with the ordering specified below.

**Theorem 1.** There is one closed simply connected smooth stably parallelizable six-manifold $M$ with $H_3(M)=0$ and a basis of $H_2(M)=\mathbb Z^7$ such that, for every primitive $\lambda\in\mathbb Z^7$, the following are equivalent.

* A two-sphere in the homology class $\lambda$ is a retract of $M$.
* The anticanonical chart $D_+(\lambda)\subset S$ has a $\mathbb Z$-point.

Every such class is smoothly represented, and the test is independent of its representative. The identification is simultaneous over the **entire** integral anticanonical linear system with primitive coefficients. It uses the actual integral charts, so no denominator or lattice correction is hidden in the correspondence.

This gives a concrete arithmetic problem at second Betti number seven in connection with [D. Ganz, *Arithmetic and universality in six-dimensional topology*, Question 30.1](https://hexagonmath.org/pdf/2612.01531v1). It does not assert that integral points on these moving charts are undecidable.

## A realization with no change of lattice

We give the details of the smooth realization. For any homogeneous integral cubic $F$ on $\mathbb Z^b$ in which each variable occurs, there is a manifold with the properties just stated, with $b$ in place of seven, whose cubic is
$$
                    \langle x^3,[M]\rangle=6F(x).
$$

Expand $F$ as a sum of signed monomials, using repetitions. For a term $\pm x_i x_j x_k$ take a copy of $(S^2)^3$ with the indicated orientation and assign to a vector $x$ the class having coordinates $(x_i,x_j,x_k)$ on this summand. Take the oriented connected sum $M_0$ of these products. It is stably parallelizable, since it bounds the boundary connected sum of the stably parallelizable products $S^2\times S^2\times D^3$, whose stable framings can be joined over the connecting handles. The cubic on the specified sublattice is exactly $6F$. The dual map $H_2(M_0)\to\mathbb Z^b$ is onto because every variable occurs, so its kernel has an integral basis extending to a basis.

Represent that kernel basis by pairwise disjoint embedded two-spheres using Hurewicz and general position. Their oriented normal four-plane bundles are trivial by the vanishing of $w_2$ and the classification over $S^2$. Perform framed surgery on these spheres and denote the trace by $W$ and the new boundary by $M$. The trace attaches three-handles to $M_0\times[0,1]$. A stable framing extends over each because $\pi_2(SO)=0$. The other handle description attaches four-handles to $M\times[0,1]$, so $H_2(M)\to H_2(W)$ is an isomorphism. These groups are identified with $\mathbb Z^b$ by the original quotient. The classes specified on $M_0$ extend over $W$ since they annihilate the attaching classes, and their triple products agree on the two ends by oriented bordism. Thus the basis and the cubic have the claimed integral normalization.

The surgery preserves simple connectivity by general position and van Kampen. Each surgery decreases Euler characteristic by two, replacing $S^2\times D^4$ with $D^3\times S^3$. Therefore $\chi(M)=2+2b$, so the third Betti number is zero. Third homology is free by duality and freeness of second homology. This gives $H_3(M)=0$.

### The sphere test

For clarity we give the square-zero criterion for the stably parallelizable case used here. It is also a special case of the criterion in §5 of the cited preprint. On a closed simply connected stably parallelizable six-manifold, an integral class $x$ of degree two is spherical if and only if $x^2=0$.

Only sufficiency requires proof. Take a complex line $L$ of first Chern class $x$. Its quaternionification $E$ has underlying complex bundle $L\oplus L^{-1}$ with second Chern class $-x^2$. A trivialization of $E$ realizes $L$ as a line in the trivial complex two-plane and gives the required sphere map, choosing the target orientation accordingly. Stable triviality is enough, since stabilization of quaternionic lines is injective on a six-complex by the fibrations $Sp(k+1)/Sp(k)=S^{4k+3}$ for $k\ge1$.

Write $q$ for quaternionification in bundle theory. The reduced class $q(L-1)$ is supported on the top cell. Indeed the obstruction on the four-skeleton is $c_2(E)=0$ since $BSp(1)=\mathbb H P^\infty$ is 3-connected and has fourth homotopy group $\mathbb Z$ detected by $c_2$. The next obstruction to trivializing is in $H^5(M;\mathbb Z/2)=0$ by simple connectivity and duality. In cellular terms one kills the obstruction cochain by adjusting the trivialization on the four-skeleton. Use a CW structure with one top cell from a punctured manifold and a capping disk. The punctured manifold has a model of dimension at most five by a handle decomposition without top handles, so the same argument applies there using $H^5(M\setminus\operatorname{int}D^6;\mathbb Z/2)=0$. The class therefore comes from the degree-one collapse to $S^6$.

A stable framing gives an integration map in both complex and quaternionic reduced $K$-theory to the respective groups of $S^6$. Embed with trivialized normal bundle of rank divisible by eight and use Thom collapse and inverse Bott suspension. This uses real Bott periodicity acting on both theories as in [M. F. Atiyah, R. Bott and A. Shapiro, *Clifford modules*](https://doi.org/10.1016/0040-9383(64)90003-5). Integration commutes with $q$ since the suspension class comes from the real Bott generator. On classes pulled back from a top disk, integration is an isomorphism back to the coefficient group, by the local degree-one collapse. The complex integration of $L-1$ is zero. Its integer value is the top Chern character number $[x^3]/6=0$, by the ordinary suspension formula for the Chern character and the trivial normal framing. Hence integration of $q(L-1)$ vanishes too. Since that class is supported on the top cell it vanishes, proving the criterion.

For the manifold constructed above, $H^4(M)$ is free. Pairing $x^2$ with all degree-two classes and differentiating the cubic therefore gives
$$
                x\ \text{is spherical}\quad\Longleftrightarrow\quad
                                   \nabla F(x)=0 .
                                                        \tag{1}
$$

## The determinant and the integral chart

Use the seven coordinates $t,x_{ij}$ for $1\le i,j\le3$, $i\ne j$, and take
$$
 B=\begin{pmatrix}t&x_{12}&x_{13}\\x_{21}&t&x_{23}\\x_{31}&x_{32}&t\end{pmatrix},
 \qquad F=\det B.
$$
All variables occur. Vanishing of the seven derivatives means all off-diagonal cofactors vanish and the sum of diagonal cofactors is zero. A rank-three matrix cannot satisfy this, since the derivative in the radial direction is $3\det B$. At rank two its adjugate would be a rank-one diagonal matrix of trace zero, which is impossible. Conversely all cofactors vanish at rank at most one. Thus (1) gives exactly the integral matrices of rank at most one.

On the projective locus use the Segre notation $B=u v^{\mathsf T}$. The equations are
$$
                         u_1v_1=u_2v_2=u_3v_3.
$$
Over $\mathbb Z$ this is the indicated blowup $S$. For instance on $u_1=1$, eliminate $v_1=u_2v_2$ and obtain the incidence equation $u_2v_2=u_3v_3$ with $[v_2:v_3]$ projective, the blowup of the coordinate plane at the origin. The other charts give the same description cyclically. Equivalently the second projection resolves the transformation $u\mapsto[u_2u_3:u_1u_3:u_1u_2]$. Its hyperplane class is $2H-E_1-E_2-E_3$ in terms of the plane pullback and the exceptional classes. The Segre class is consequently $3H-E_1-E_2-E_3=-K$. The entry $t$ corresponds to $u_1u_2u_3$, and $x_{ij}$ corresponds to $u_i^2u_k$ for $k$ the remaining index. These seven monomials are an integral basis of the cubics vanishing on the three coordinate sections.

The projective rank-one locus has equations the two-by-two minors, by the Segre embedding. Trivializing by a linear form $\lambda$ on its nonvanishing chart gives exactly the affine equations of these minors and $\lambda(B)=1$. In particular this equality is a unit normalization over $\mathbb Z$, stronger than nonvanishing over $\mathbb Q$. By (1) it is precisely the requirement that a sphere map have degree one on the mark $\lambda$. Any class in $H_2(M)$ is represented by a smooth embedded two-sphere by Hurewicz and general position. A degree-one restriction may be homotoped to the identity on that sphere by homotopy extension. This proves Theorem 1. $\square$


## A three-parameter family and an unbounded gap

For $\lambda(B)=a x_{12}+b t+c x_{21}$ the whole set of attainable degrees is
$$
         \{k(a s^2+b sr+c r^2): k,s,r\in\mathbb Z\}.
                                                        \tag{2}
$$
Indeed $x_{12}x_{21}=t^2$, so the symmetric matrix with diagonal $x_{12},x_{21}$ and off-diagonal $t$ has rank at most one. Every nonzero such integral matrix is $k(s,r)^{\mathsf T}(s,r)$ with $(s,r)$ primitive. To see integrality of $k$, use a primitive vector spanning the image line over $\mathbb Q$ and apply a linear functional taking value one on that vector to both slots. Conversely the required entries occur for
$$
               u=(s,r,1)^{\mathsf T},\qquad
               v=(kr,ks,ksr)^{\mathsf T},
$$
whose three diagonal products all equal $ksr$. This proves (2).

In particular for each integer $m\ge2$ choose
$$
                    a=m,\qquad b=1,\qquad c=m .
$$
These marks vary affinely with $m$ and are primitive. The **least positive attainable degree is exactly $m$**. In fact $c\ge m$, and $s^2+r^2-|sr|\ge1$ for every nonzero integral pair. Equality of the minimum with $m$ follows by setting $(s,r)=(1,0)$. Yet the attainable degrees generate the full integer group, since they include $m$ and $2m+1$. In particular degree one is attainable after localization at each prime by postcomposing with a localized inverse of a sphere map of degree coprime to that prime.

The associated affine chart has integral points over every $\mathbb Z_p$ and real points. At any prime choose one of the two indicated values which is a unit and put its inverse in the slot $k$ of the displayed construction. Over $\mathbb R$ use $k=1/m$. None of these charts has a $\mathbb Z$-point, by the minimum calculation. All the examples use one and the same seven-generator manifold.


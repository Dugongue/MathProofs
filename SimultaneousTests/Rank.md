# Arbitrary multiple intersections with smooth proper intersections

Work over the complex numbers. Intersections are scheme theoretic in the completed ambient local ring. A clean intersection means a smooth germ with tangent space the intersection of the indicated tangent spaces.

## A sufficient condition from the fixed coordinates

Consider a finite observation from a smooth variety with outputs $(u,a,b)$. Suppose the scheme fiber of the coordinates $u$ over $0$ is affine $N$-space with coordinates $x$, and there the remaining outputs are

$$
a_i=x_i^2,\qquad b=Ax
$$

for a matrix with no zero column. At an image point with $u=0$ and all $a_i$ nonzero, choose distinct lifts $x^{(1)},\ldots,x^{(r)}$. Write $D_j$ for the diagonal sign matrix taking $x^{(1)}$ to $x^{(j)}$. Set

$$
K=\bigcap_{j=2}^r\ker A(D_j-I).
$$

Let $T$ be the intersection of the image tangent spaces of these individual source germs, and $P$ its projection to the $u$ coordinates.

**Proposition.** The intersection of these branches on imposing $u=0$ is smooth of dimension $\dim K$. The full intersection is clean of dimension $\dim K+\dim P$ if $P=0$. More generally the same conclusion holds if there are ambient formal vector fields preserving each chosen branch ideal whose values project onto a spanning set of $P$.

**Proof.** The differential at each lift has trivial kernel since a kernel vector lies in the tangent space of the fixed fiber and the squares there have invertible differential. Thus the formal inverse function theorem on a suitable subset of the outputs identifies each source germ with a smooth embedded branch. Finiteness ensures these germs exhaust the reduced image when all lifts are taken, by completing the finite algebra at the target point and splitting it over the lifts. Their tangent spaces differ already on setting $du=0$, since the derivatives of $b$ with respect to $a$ there are $A\operatorname{diag}(1/(2x_i^{(j)}))$.

Adding the equations $u=0$ to the sum of the branch ideals commutes with taking this sum. Use the unique square roots $z_i$ of $a_i$ near $x_i^{(1)}$. Then the restricted branches are graphs $b=AD_jz$. Their intersection is precisely $z-x^{(1)}\in K$, $b=Az$. Consequently $\ker(T\to P)$ has dimension $\dim K$.

Choose fields projecting to a basis of $P$. Apply their formal flows successively to the restricted intersection, each with an independent time variable. The exponential series in the time variable preserves every branch ideal coefficientwise. This gives a formal disk in the full intersection with differential an isomorphism onto $T$, also when there are no times. The completed intersection ring is a quotient of a power series ring in $\dim T$ variables by choosing generators of its maximal ideal modulo its square. The composite from that power series ring to the disk ring has invertible linear part, hence is an isomorphism. The quotient therefore has zero kernel. $\square$

## Proper and total intersections

**Theorem.** Fix any $r\ge 3$ and any pointed affine scheme $(Z,0)$ of finite type over $\mathbb C$ with closed marked point. There exists a finite birational map from an affine space onto its reduced image given by polynomials of degree at most two, with a point having exactly $r$ smooth branches. Every nonempty proper subcollection meets cleanly. The intersection of all branches has completed local ring

$$
\widehat{\mathcal O}_{Z,0}[[h,w_1,\ldots,w_d]]
$$

where $d$ is the number of variables in a quadratic presentation of $Z$. The fixed fiber has the form above with $N=r$ and $A=(1,\ldots,1)$. Even maximal row rank $r-1$ of the stacked matrices $A(D_j-I)$ and clean intersections of every proper subcollection allow arbitrary singularity types up to smooth parameters.

**Proof.** Present $Z$ by equations $F(t)=0$ with $m\ge 1$ entries of degree at most two in $d$ variables, vanishing at zero. Introduce successive product variables for the monomials of a generating list, imposing each defining product equation and then the linear combinations. Elimination by substitution gives inverse scheme maps. A vacuous equation may be added. Write $F(t)=L(t)t$ for an affine linear matrix $L$.

Use independent source variables $t,z$ of length $d$, vectors $s_1,\ldots,s_{r-2}$ of length $m$, and $x$ of length $r$. Output the squares of $x$ and their underlying coordinates' sum $b=\sum_j x_j$, together with $u=(t,s,w,v)$ given by

$$
w=z-\frac{1-x_r}{2}t,\qquad
v=\sum_{i=1}^{r-2}\frac{1-x_{i+1}}2 s_i+
(1-x_r)\sum_{i=1}^{r-2}s_i+L(t)z .
$$

These are quadratic or linear. The equations $u=0$ reduce to $t=s=z=0$. Finiteness follows from the monic square equations and recovery of $z$ given $x,t,w$. Generically the sum distinguishes every sign choice, since every nontrivial sign change preserving the sum imposes a proper linear equation on $x$. This gives birationality in characteristic zero.

At $u=0$, $a_j=1$, $b=r-2$, exactly one sign is negative. Label the branches by its index $j$. Take square roots $p_i$ of $a_i$ near $1$. Replace $v$ by

$$
V=v-L(t)w-\sum_{j=1}^r\frac{1-p_j}{2}c_j,\qquad
c_1=0,\quad c_{i+1}=s_i,\quad
c_r=2\sum_i s_i+F(t)
$$

where $1\le i\le r-2$. Substitution gives the branch graphs over $(p,t,s,w)$

$$
b=\sum_i p_i-2p_j,\qquad V=p_j c_j .
$$

For an index set $J$ the common $b$ equates precisely the $p_j$ for $j\in J$. Their common value is a unit, so the remaining conditions equate precisely the corresponding $c_j$. For a proper subset these differences have independent rows in the $s$ variables, separately in each output coordinate. Indeed the coefficient vectors are $0,e_1,\ldots,e_{r-2},2\mathbf 1$. Their unique affine dependence up to scale has coefficients $2(r-2)-1,-2,\ldots,-2,1$, all nonzero. Thus one can eliminate $|J|-1$ whole vectors of variables, proving cleanness.

For the full set the equations become $s=0$, $F(t)=0$ and $p_i=1+h$ for all $i$, leaving $w$ free. This proves the claimed ring without taking radicals. On fixing $u=0$ only $h$ remains, giving the asserted rank. $\square$

For instance $F(t)=t^q$ with $q\ge 2$ gives arbitrarily large nilpotence order after the quadratic presentation. The construction concerns general quadratic observations. It does not imply that a prescribed orbit projection realizes these singularities.
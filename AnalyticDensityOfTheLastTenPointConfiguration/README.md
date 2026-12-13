# Analytic density of rational realizations of the final ten-point configuration

**Theorem.** Rational realizations of the labelled configuration
$$
\mathcal L_X=\{123,145,167,389,280,790,578,659,430,246\}
$$
are dense in its real realizations for the ordinary analytic topology. Here a triple denotes the labels of three collinear points. Points must be distinct and no other triple may be collinear.

This answers the question in [E. Sink, *Line configurations and K3 surfaces*, version 2, Theorem 1.1 and Remark 2.8](https://arxiv.org/pdf/2312.07542v2). Together with the other cases of that theorem it gives analytic density for every $10_3$ configuration. The difficulty in the last case is a family of real elliptic fibres on which the available rational sections miss one connected component. We use a second elliptic fibration. Its fibres connect the missing points to a rational section.

## A double cover

We use the frame and construction order from Sink's Computation A.4. Normalize points $1,2,4$ to the three standard coordinate points and point $7$ to $(1,1,1)$. These labels form a frame, since none of their triples is in the list. Set
$$
P_5=(t,0,1),\qquad P_0=(x+1,1,c).
$$
The indicated coordinates can be made one since $P_5\ne P_1$ and $P_0$ does not lie on $14$. For labels $i,j$ write $ij$ for the joining line. In order construct
$$
P_6=17\cap24,\quad P_3=40\cap12,\quad
P_9=65\cap70,\quad P_8=57\cap39 .
$$
These operations are defined in every realization. The last incidence is $280$. Substitution gives
$$
A c^2+B c+C=0,
$$
where
$$
\begin{aligned}
 A&=t(t+2x+1),\\
 B&=-(t+x)(tx+2t+2x+2),\\
 C&=(t+x)(x+1)(t+x+1).
\end{aligned}
$$
For example, with each join and intersection given by the ordered cross product, the left side is $P_2\cdot(P_8\times P_0)$. The legal configurations form an open in this surface, obtained by requiring the joins and meets to be defined and excluding coincidences and unwanted triples. This construction and its inverse are rational and continuous there.

On $A\ne0$, put $z=2Ac+B$. The equation becomes
$$
z^2=D(x,t)=x(x+t)Q(x,t),
$$
$$
Q(x,t)=(t-2)^2x^2+(t^3-4t^2-4t+8)x+4(1-t^2).
\tag{1}
$$
The discriminant $D$ is not a square even over $\mathbb C(t,x)$, since $x$ divides it just once. The original equation is primitive in $c$, as $A$ and $C$ have no common factor, so the surface is geometrically integral.

Every legal real point is smooth. Indeed $t\ne0,1$ by distinctness and the exclusion of $275$, and $x\ne0,-1$ by the exclusions of $347$ and $240$ respectively. Also $x\ne-t$, since then the equation would give $c=0$, forcing $120$. If $A=0$, then $t+x+1=-x$ so $C\ne0$ and the equation forces $B\ne0$. The derivative in $c$ is then nonzero. If $A\ne0$, a singularity on the legal open would require $z=0$ and $Q=Q_x=Q_t=0$. At $t=2$ the coefficient of $x$ in $Q$ is nonzero. Otherwise, writing
$$
\operatorname{disc}_x Q=t^3(t^3-8t^2+24t-16),
$$
a singularity would give a multiple zero of this discriminant, by completing the square. The cubic factor has no multiple root, and $t=0$ is excluded.

Consequently it suffices to approximate legal real points on any dense Zariski open. At a smooth real point a proper algebraic subset of the integral surface has empty interior in the local real surface. We may discard $A=0$, $z=0$ and finitely many fibres of either of the nonconstant parameters $t$ and $k=-x/t$. All final approximations can be taken within the legal open by continuity.

## Density on an elliptic fibre

We use two elementary consequences of elliptic curve theory.

* In a family of smooth genus-one curves over an open of the parameter line, take a rational origin and a rational section of infinite order. At all but finitely many rational parameters the specialized section has infinite order. Indeed by Mazur's torsion theorem any finite order is at most sixteen. For each of the sixteen positive integers $d\le16$, equality of the $d$-fold multiple with the origin cuts out a proper closed subset of the base. Conversely one smooth specialization of infinite order suffices to show infinite order over the function field, since any torsion identity persists under good specialization.
* The identity component of the real points of an elliptic curve is a circle, and the component group has order at most two. An infinite-order rational point has a double generating a dense subgroup of that circle. Translation then gives density on every component with a rational point.

These facts apply to smooth projective models of separable quartics $w^2=f(u)$ with a specified rational point. Roots are simple on a smooth fibre. For four real roots $r_1<r_2<r_3<r_4$ and positive leading coefficient, one component is over $[r_2,r_3]$ and the other is over the two exterior intervals joined through infinity. With just two real roots the real curve is connected. These descriptions follow by gluing the two signs at each real branch point, using $w/u^2$ as ordinate at infinity.

For the arithmetic inputs see [Mazur's bound as recalled in Sutherland, Lecture 24](https://ocw.mit.edu/courses/18-782-introduction-to-arithmetic-geometry-fall-2013/f37bbbd7fb8c7ee4e077cc5aa1d2a220_MIT18_782F13_lec24.pdf) and the [Nagell–Lutz integrality theorem](https://ocw.mit.edu/courses/18-783-elliptic-curves-spring-2021/ee458e63decfb43c7f58ca4eea5edfa9_MIT18_783S21_PS3.pdf). In the computations below a nonintegral abscissa with denominator a power of two in a monic integral model $Y^2=X^3+bX^2+dX+e$ rules out torsion. Indeed replacing $X,Y$ by $9X+3b,27Y$ gives an integral short Weierstrass model and preserves that nonintegrality.

## First pencil

Fix $t$ in (1), discarding parameters for which the quartic drops degree or has repeated roots. Take $(x,z)=(0,0)$ as origin. Besides the other rational branch point $(-t,0)$ we have the section
$$
P=(-1,t(t-1)).
$$
It has infinite order. At $t=-2$, setting $X=24/x$, $Y=24z/x^2$ gives
$$
Y^2=X^3+4X^2-960X+9216,\qquad P=(-24,144).
$$
The doubles are $2P=(48,-288)$, $4P=(21,-9)$ and $X(8P)=3297/4$, proving the claim by integrality. This fibre is smooth by (1).

When the two branch points $0,-t$ meet every real component, the desired approximation now follows. More precisely, the root order is locally constant in $t$ on smooth quartics of fixed degree. At a target with $z\ne0$ we can vary $t$ to a nearby rational value and keep $x$ fixed, choosing the nearby real sign of $z$. We avoid the finite exceptional parameters for the section. The corresponding component has dense rational points, and we may take one arbitrarily close to the moved target.

We locate the remaining points. If the two other roots are real, they are the roots of $Q$. We have
$$
Q(0,t)=4(1-t^2),\qquad Q(-t,t)=4(t-1)^2.
$$
For $|t|>1$ exactly one root of $Q$ lies between $0$ and $-t$, so these two branch points are on different components. For $-1<t<0$ both roots of $Q$, if real, are negative by the signs of the coefficients. Hence $0,-t$ are the two largest roots and again meet both components. For $0<t<1$, the two values of $Q$ displayed above are positive. Either its real roots are on the same side of the interval $[-t,0]$, or both are inside it. In the former case the two branch points again meet both components. In the latter case only the middle oval may be missed, and its points with $z\ne0$ satisfy
$$
0<t<1,\qquad -t<x<0,\qquad Q(x,t)<0 .
\tag{2}
$$

## Transverse pencil

Now fix $k=-x/t$ and put $w=z/t$. On (2) we have $0<k<1$ and
$$
w^2=-k(1-k)H_k(t),\qquad H_k(t)=Q(-kt,t).
\tag{3}
$$
At $t=1$ the two points $S_\pm=(1,\pm k(1-k))$ are rational sections, since $H_k(1)=-k(1-k)$. This fibre coordinate $t=1$ is allowed on the auxiliary curve even though it is excluded in the configuration.

The key is that (2) can always be joined to one of these sections on the real curve (3). Indeed
$$
\frac{H'_k(t)}4=k(1-k)t^2(3-t)+2(k^2+k-1)t-2k .
$$
For $0\le t\le1$ we have $t^2(3-t)\le2t$, so
$$
\frac{H'_k(t)}4\le 2(2k-1)t-2k<0\qquad (0<k<1).
$$
Starting with $H_k(t)<0$ and increasing $t$ to one, the right side of (3) stays strictly positive. Following a single sign of $w$ gives the path.

Take $S_+$ as origin. We verify that $S_--S_+$ is of infinite order by specializing at $k=1/2$. Put $u=1-t$ and $v=4w$. The equation is
$$
v^2=u^4-2u^2-16u+1.
$$
On setting
$$
X=(v+u^2-1)/2,\qquad Y=Xu-2
$$
we obtain $Y^2=X^3+X^2+4$. This is birational since $u=(Y+2)/X$ and $v=2X-u^2+1$ generically. The cubic is nonsingular, and the specialized quartic is separable. The two section values map to $R=(0,-2)$ and $(-1,-2)=-2R$ in the usual cubic group. We have $2R=(-1,2)$ and $X(4R)=17/16$. Thus $R$ has infinite order and the section difference maps to $-3R$, also of infinite order.

We may now vary $k$ to a nearby rational value, keeping the target $t$ fixed and varying $w$ continuously. Avoid the finitely many singular or exceptional parameters. The strict inequalities in (2) persist. The path just constructed puts the moved point in a component containing a rational section value. Rational points are dense on that component by the infinite-order difference. Approximating there and returning via $x=-kt$, $z=tw$ gives the required rational points on (1).

The two pencils cover all required open patches. Inverting $z=2Ac+B$ recovers rational $c$, and all joining and intersection operations preserve rationality. Finally rational projective transformations are dense in real projective transformations, so the same conclusion holds before dividing by projectivity. This proves analytic density.

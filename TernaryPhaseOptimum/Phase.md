# Exact elimination of the phase for the six-dimensional ternary family

Consider the [six-dimensional family](../PhysicalTernary/Symmetry.md) of three ternary projective measurements. Let $\eta_g(\phi)$ be the largest visibility at which some joint measurement has each marginal dominating the corresponding input projection times the visibility. The parent is unrestricted. Write
$$
 \Lambda=\sup_\phi \eta_g(\phi)^{-1}.
$$
We reduce this joint optimization over the input phase and dual witnesses to a rational determinant with **two free parameters**. In particular, restricting to witnesses that saturate both third-setting constraints of one type loses nothing. The reduction applies when optimizing the input phase as well. It does not require the same constraints to be active for any prescribed phase.

## 1. Formula

Use the open region
$$
 0<y<\tfrac14,\qquad \frac1{1-2y}<r<2,
$$
and put
$$
 D=(1-y)(1-3y),\qquad B=r(1-y)-1,\qquad E=r(1-2y)-1+2y^2.
$$
Define
$$
 \begin{aligned}
 x_*&=\frac{E}{2B},&
 z_*&=-\frac{y}{r x_*},&
 A_*&=\frac{2y}{D}\left[(2-3y)x_*+\frac yr\right],\\
 M_*&=\begin{pmatrix}
 1-A_* & \sqrt{8x_*y}\\
 \sqrt{8x_*y}& 2-r+4y
 \end{pmatrix}.
 \end{aligned}
$$

**Theorem.** $\Lambda=\max_{y,r}\lambda_{\max}(M_*)$ on this open region. The physical phase can be chosen with $\cos\phi=z_*$ at a maximizing pair. For $s\ge5/12$ the inequality $\Lambda\le1+s$ is equivalent to
$$
 F_s(y,r)=
 \left[(srD+2y^2)B+ry(2-3y)E\right](s+r-1-4y)-4ryDE\ \ge0
 \tag{1}
$$
throughout the region. Thus the test is cubic in $r$.

The proof starts from [the exact symmetry reduction, equation (3)](../PhysicalTernary/Symmetry.md). We use also the strict inequality $\Lambda>17/12$ established by the [explicit dual witness](../PhysicalTernary/Examples.md). No assertion of global optimality over other six-dimensional triples or over larger dimensions is made.

## 2. The two thresholds

The symmetry reduction lets us maximize the top eigenvalue of
$$
 M=\begin{pmatrix}
 2x+c&\sqrt{8xy}\\
 \sqrt{8xy}&4y+d
 \end{pmatrix}
$$
over $x,y\ge0$ and $-1\le z\le1$. Put $u=-xz$, $t=1-2x$, $\delta=1-x-2y$. For each $m=2,-1$ one requires
$$
 \delta>0,\qquad D_m=\delta^2-x^2-m^2y^2+2myu>0 .
$$
The coefficients are $c=\min_m c_m$ and $d=\min_m d_m$ with
$$
 c_m=\frac{D_m}{D_m+2x(\delta+x+my z)},\quad
 d_m=\frac{D_m}{D_m+2y(\delta+m(xz+my)/2)}.
$$
These denominators are positive, since $\delta>|x+my e^{\mathrm i\phi}|$ when $\cos\phi=z$. The off-diagonal of the matrix in the original reduction contains an additional $|\cos\theta|$. Setting $\theta=0$ and choosing this $\phi$ keeps $z$ fixed and maximizes that entry.

The inequality for $m=2$ gives $1-x-2y>|x-2y|$, so $t>0$ and $y<1/4$. At $y=0$ the matrix is the identity. Henceforth $y>0$. Put $a=1-2y$ and $L=t(1-y)-y$. Cancellation in the fractions gives
$$
 \begin{aligned}
 c_{-1}&=1-\frac{2(xa+yu)}{D},&
 c_2&=1-\frac{2(xa-2yu)}{1-4y},\\
 2-d_{-1}&=\frac{t-3y^2}{L-yu},&
 2-d_2&=\frac{t}{L+2yu}.
 \end{aligned} \tag{2}
$$
For example the two denominators for $d_m$ before cancellation are $L+myu$, and $D_m=2(L+myu)-t+(4-m^2)y^2$.

Define $r=2-d$. Then $r<2$ and $r\ge1/a$, since $L+2yu\le L+2yx=at$. In particular $B>0$. The two lower bounds on $r$ in (2) yield
$$
 r(L+2yu)\ge t,\qquad r(L-yu)\ge t-3y^2 .
$$
Adding the first and twice the second shows
$$
 t\ge T=\frac{ry-2y^2}{B}.
$$
At equality $u=y/r$ and $x=x_*$. The feasibility of this simultaneous equality is checked below.

## 3. An affine determinant comparison

Put $A=1-2x-c$. From $c\le c_{-1}$ and $u\ge-x$,
$$
 A\ge\frac{2y}{D}\big[x(2-3y)+u\big]\ge0.
$$
Instead using $2yu\ge t/r-L$ gives
$$
 A\ge A_{\rm lin}(t)=
 \frac{3y(1-y)+t(1/r-1-y+3y^2)}{D}.
$$
For $s\ge5/12$ the number $H=s+r-1-4y$ is positive. Indeed at $s=5/12$, $r=1/a$, multiplying by $12a$ gives $5-34y+96y^2>0$ by negative discriminant. Thus the condition $\lambda_{\max}(M)\le1+s$ is precisely
$$
 (s+A)H-4y(1-t)\ge0 .
$$
The lower estimate obtained by using $A_{\rm lin}(t)$ in this determinant is affine in $t$ at fixed $y,r$.

There is an issue when the affine estimate becomes negative near $t=1$. To handle it set $t_0=2yr/(r-1)$, which belongs to $(0,1]$ by $r\ge1/a$. At $t_0$ the inequality $2yu\ge t/r-L$ has equality for $u=-x$. Consequently $A_{\rm lin}(t_0)\ge0$. Put $v=r-1>0$. Then
$$
 sH-4y(1-t_0)
 =s(s+v)-4(s+1)y+8(1+v)y^2/v>0 .
$$
Indeed the left side increases with $s\ge5/12$ since $H>0$. At $s=5/12$ minimizing the quadratic over all real $y$ gives
$$
 s(s+v)-\frac{(s+1)^2v}{2(1+v)}
 =\frac{2s^2+(s^2-1)v+2s v^2}{2(1+v)}>0
$$
by negative discriminant. Thus all $t\ge t_0$ are harmless by $A\ge0$. The affine determinant estimate is also strictly positive at $t_0$. For $T\le t<t_0$ it therefore suffices to test this estimate at $T$.

## 4. The lower endpoint is attained

For $1/a\le r<2$ choose $t=T$ and $u=y/r$. The two bounds on $r$ are now equalities. Since $T>y>3y^2$, both $L+2yu=t/r$ and $L-yu=(t-3y^2)/r$ are positive. Thus $D_m=(2-r)(L+myu)>0$.

At fixed $y$, $x_*=E/(2B)$ increases strictly with $r$, as the derivative has numerator $y(1-2y+2y^2)>0$ over $2B^2$. At $r=1/a$ its value is $ya$. Consequently $x_*\ge y/r$ and the phase $z_*$ is feasible. Also $x_*<1/2$ by $T>0$, giving $\delta>0$.

It remains to see which $c_m$ is active. At $u=y/r$, cross multiplication in (2) makes $c_{-1}\le c_2$ equivalent to
$$
 rx_*\le (a^2-2y^2)/a.
$$
This holds since $rx_*$ is increasing and at $r=2$ it is exactly the right side. Hence $A=A_{\rm lin}(T)=A_*$. The matrix is precisely $M_*$, and the endpoint determinant multiplied by $rDB>0$ is (1). All choices at this endpoint have been realized by admissible parameters of the original problem. This proves both directions of the determinant comparison with $1/a\le r<2$.

## 5. Boundary control

For completeness all boundaries are strictly below the benchmark $17/12$. First, $y\to0$ gives off-diagonal tending to zero and both diagonal entries at most $1+4y$. At $r=2$ and $0<y\le1/4$ the endpoint formulas extend with $c=d=0$, so the top eigenvalue is
$$
 2x_*+4y=\frac{1-6y^2}{1-2y}<17/12
$$
by $5-34y+72y^2>0$. This includes the only possible limit at $y=1/4$.

At $r=1/a$ we have $x_*=ya$ and $A_*=6y^2 a/(1-3y)$. At $s=5/12$ the determinant times $144a(1-3y)$ becomes
$$
 \begin{aligned}
 &(5-15y+72y^2-144y^3)(5-34y+96y^2)-1152y^2 a^2(1-3y)\\
 &\qquad=\tfrac59-\tfrac{41}3(y-\tfrac16)
 +(798+1248y-6624y^2)(y-\tfrac16)^2>0 .
 \end{aligned}
$$
The last coefficient is at least $696$ by concavity on $[0,1/4]$, and replacing it by $696$ gives a quadratic of negative discriminant. As $H>0$, this excludes the lower boundary as well.

Since the original supremum exceeds $17/12$, applying the comparison at this benchmark shows that the endpoint supremum exceeds it too. Compactness and the boundary estimates force the latter supremum to be attained in the open region. Applying the comparison again at this attained value shows equality with $\Lambda$. This finishes the proof. $\square$

The [algebraic root formula](Root.md) eliminates the remaining two parameters.

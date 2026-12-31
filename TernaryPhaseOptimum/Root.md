# The exact algebraic optimum of the six-dimensional phase family

Consider the three bases over the quaternions
$$
 (1,\omega^a,\omega^{-a})/\sqrt3,\quad
 (1,w\omega^b,w\omega^{-b})/\sqrt3,\quad
 e_0,\ (e_1\pm e_2\mathrm j)/\sqrt2
$$
written as columns, with $a,b$ modulo three, $\omega=\exp(2\pi\mathrm i/3)$ and $w$ any complex unit scalar. Interpret the line projections on $\mathbb C^6$ as in [the symmetry reduction](../PhysicalTernary/Symmetry.md). Let $v$ be the infimum over $w$ of the generalized visibility with **unrestricted** parent POVMs. We give $v$ as a specified real algebraic number. Only roots of univariate polynomials and a finite selection rule are needed. In particular there is no minimization over a continuous parameter in the answer.

This family gives an upper bound on the physical infimum over arbitrary dimensions. Equality with that infimum is not assumed. We use [the phase reduction](Phase.md), which includes the feasibility of the ties used below.

## 1. Root convention and theorem

Define
$$
 \begin{aligned}
 N&=(1-y)(1-3y),& R&=1-y-u,\\
 A&=1-2y-(1-2y^2)u,& B&=1+4y-s,\\
 F&=\left[s N R+y(2-3y)A+2y^2u R\right](1-Bu)-4y N A u .
 \end{aligned}
$$
Let $D(y,s)$ be the discriminant in $u$ of the cubic $F$. Explicitly, if the descending coefficients are $a,b,c,d$, use
$$
 D=b^2c^2-4ac^3-4b^3d-27a^2d^2+18abcd.
$$
Let $Q(y,s)$ be the product of the distinct irreducible factors of $D$ over $\mathbb Q$ that have positive degree in $y$, ignoring scalar units. Define the single univariate polynomial
$$
 \mathcal P(s)=\operatorname{Res}_y(Q,\partial_y Q).
$$
Here the resultant is the determinant of the Sylvester matrix. The proof below shows that $Q$ has positive degree in $y$ and $\mathcal P$ is nonzero.

**Theorem.** Take the largest real root $s_*$ of $\mathcal P$ in $(5/12,1/2)$ passing the following finite test.

* Discard a specialization for which $D(y,s)$ is identically zero in $y$.
* Among the real roots $y$ of $D(y,s)$ with $0<y<1/4$, at least one must have a common real root of $F$ and $\partial_u F$ in $1/2<u<1-2y$.

Then
$$
 \boxed{v=\frac{1}{1+s_*}} .
$$
For any passing pair $y,u$ at $s_*$ a minimizing input phase is given by
$$
 x=\frac{A}{2R},\qquad \operatorname{Re} w=-yu/x .
$$
In particular the minimizing phase can be taken algebraic. Conversely the threshold test in Section 2 gives a direct comparison with any proposed value, without requiring an expansion of the resultant.

## 2. Proof of the root formula

Put $s_0=1/v-1$. The [weighted witness](../PhysicalTernary/Examples.md) gives $s_0>5/12$, and the [universal ternary parent](../TernaryMeasurementGap/Parent.md) gives $s_0<1/2$.

Our variable $u$ in this note is $1/r$ in [Phase, Section 1](Phase.md), distinct from the auxiliary variable called $u$ later in that proof. The domain for the two-parameter maximum becomes
$$
 0<y<1/4,\qquad 1/2<u<1-2y .
$$
Here $R>0$, $A>0$. The matrix $M_*$ in that reduction has
$$
 m_{11}=1-\frac{y(2-3y)A+2y^2 u R}{N R},
 \qquad m_{22}=4y+2-1/u,\qquad m_{12}^2=4y A/R.
$$
Both diagonal entries are below $17/12$ by the estimates there. Its determinant test is
$$
 F(y,u,s)= N R u\det((1+s)I-M_*).
$$
In particular $s_0\le s$ for $5/12\le s\le1/2$ if and only if $F$ is nonnegative on the entire triangle. At $s=s_0$ it vanishes at an interior point $(y_0,u_0)$ by [the strict boundary inequalities](Phase.md). At that point $F_s>0$ (subscripts here denote derivatives), since the two eigenvalues are distinct and the larger is $1+s_0$. Also $F_y=F_u=0$ by minimality.

At these parameters $F$, in the variable $u$, has leading coefficient $2y^2B>0$ and positive constant coefficient. Therefore $u_0$ is a double root and the other root is strictly negative. At a polynomial $(u-u_0)^2(a u+b')$ with a distinct third root, the differential of its discriminant in a perturbation direction $G$ is a nonzero multiple of $G(u_0)$. Indeed translate $u_0$ to zero and apply the displayed discriminant formula, whose only surviving differential term is $-4(b'+a u_0)^3$ times the differential of the constant term. Thus
$$
 D(y_0,s_0)=D_y(y_0,s_0)=0,\qquad D_s(y_0,s_0)\ne0 .
$$

The polynomial $D(y,s_0)$ cannot vanish identically. Otherwise the double positive root would continue as a double positive root throughout $0<y<1/4$. In detail, the set of such $y$ is open since the distinct negative root stays simple locally, and the two remaining roots must coincide by vanishing discriminant. It is relatively closed by continuity of roots, since the leading and constant coefficients stay strictly positive and a positive triple root is impossible. The positive double root is unique and continuous. Starting from $u_0$, it cannot leave the interval $(1/2,1-2y)$, since the endpoint determinants are strictly positive. Yet as $y$ approaches $1/4$ this forces a zero at the vertex $u=1/2$, where the same strict boundary bound applies. This is a contradiction.

It follows that the vanishing factor at $(y_0,s_0)$ depends on $y$. It has multiplicity one and no other factor vanishes there, since $D_s\ne0$. Hence $Q=Q_y=0$ there. Over the field $\mathbb Q(s)$ the polynomial $Q$ in $y$ is square-free by construction and Gauss's lemma. Its resultant with its derivative is therefore a nonzero polynomial in $s$ vanishing at $s_0$. In particular these definitions need no generic simplicity assumption on other critical points. The degree of $\mathcal P$ is at most 376: $F$ has degrees at most six in $y$ and two in $s$, so $D$ and $Q$ have degrees at most 24 and eight respectively, and the Sylvester matrix has size at most 47.

Thus $s_0$ passes the finite test. Every passing value $s$ gives an actual feasible matrix with top eigenvalue $1+s$, since $F=0$ and both diagonal entries are smaller. Hence $s\le s_0$. This proves the root formula and the phase assertion. The degree bound is an upper estimate, with no claim that this resultant is minimal. $\square$

## 3. All minimizing phases

The list of phases given by the theorem, taking both possible imaginary signs, is **exactly** the set of minimizing phases in this family. In particular it is finite.

Fix a minimizing phase and take a maximizing sequence in [Symmetry, (3)](../PhysicalTernary/Symmetry.md). Removing the factor $|\cos\theta|$ from its off-diagonal entry still gives a sequence tending to $1+s_0$ by the upper bound. Pass to converging subsequences of the bounded parameters including the two dual weights and the relative phase modulo $2\pi$. Use $t,r,T,t_0$ and the affine determinant estimate from [Phase, Sections 2 and 3](Phase.md). Neither $y$ nor $x$ can tend to zero, since both diagonals stay bounded strictly below $17/12$ uniformly. Thus $r-1$ stays positive and $B$ of that reduction, namely $r(1-y)-1$, stays positive as well.

At $s=s_0$ the determinant tends to zero. The estimate for $t\ge t_0$ is strictly positive even at the limiting parameters, so the limit has $t<t_0$. At $T$ the affine determinant estimate is the endpoint determinant, nonnegative by the theorem and continuous up to $r=2$. At $t_0$ it is strictly positive. Interpolation forces $t=T$ in the limit and the endpoint determinant there must vanish. Hence $1/(1-2y)<r<2$ by strict boundary control. The two linear inequalities on $r$ used to derive $t\ge T$ must then both be equalities. This forces $x=A/(2R)$ and $-xz=y/r$ with $z=\cos(\phi-2\theta)$. Finally $|\cos\theta|$ must tend to one because the top eigenvalue is strictly increasing in the positive off-diagonal entry. Thus $\cos\phi=z$ in the limit. The resulting $y,u$ pass the root test by the same interior critical point argument. Conversely every listed phase realizes the maximizing witness by the phase reduction. $\square$

## 4. Strict improvement over the explicit six-dimensional witness

Let $L$ be the two-by-two matrix from [Examples](../PhysicalTernary/Examples.md). Then
$$
 \chi^g_3(3)\le v<\lambda_{\max}(L)^{-1}<12/17 .
$$
The strict middle inequality needs no evaluation of $\mathcal P$.

Indeed that witness is one of the interior matrices in [Phase, Section 1](Phase.md). Its two $d$ bounds agree, $c_{-1}$ is active and the phase lies strictly between the two real endpoints, with $x,y$ positive and $d>0$. Thus its coordinates $y,r$ are rational and interior. At any such point the trace of $M_*$ has strictly negative derivative with respect to $r$. Indeed $x_*$ increases with $r$ and the derivative is at most
$$
 -1+\frac{2y^2}{(1-y)(1-3y)r^2}<0 .
$$
If an irrational simple eigenvalue were stationary there, differentiating its characteristic polynomial would express it as the ratio of the derivatives of the determinant and the trace, both rational. This is impossible.

For $L$ the discriminant is
$$
 (37280/90508-37280/75026-1/4)^2+21/25 .
$$
The quantity in parentheses vanishes modulo three with denominators prime to three, while $21/25$ has exactly one factor of three. Their indicated sum has odd valuation and cannot be a rational square. Hence the top eigenvalue is irrational and the displayed witness is not maximizing. This proves the strict bound. $\square$

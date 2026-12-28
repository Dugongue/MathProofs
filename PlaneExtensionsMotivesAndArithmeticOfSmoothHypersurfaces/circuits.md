# Sharp exponential rate for equations deciding plane enlargement on smooth cubics

Let $X$ be a smooth cubic in $\mathbb P^{N-1}$. Use vector ranks for planes. Inside $F_{r-1}(X)\subset\operatorname{Gr}(r,N)$ let $B_r(X)$ consist of planes contained in at least one plane of rank $r+1$ over an algebraic closure. It is closed by properness of the flag projection. Measure defining degree by homogeneous equations in Plücker coordinates, set-theoretically relative to $F_{r-1}(X)$.

**Theorem.** For every field, every such $X$ and $1\le r<N$, defining degree at most

$$
                      1+6N\, 2^{N/3}
$$

suffices. For every odd $m\ge7$ there is an integral cubic smooth and rational over $\mathbb Q$ and over $\mathbb F_2$, with $N=3m+11$ and $r=m+1$, for which every defining system needs degree at least $2^{m-1}$ in both characteristics. Already on a conic of marked planes there are $2^m$ distinct extendable affine parameters. For the rational model all $2^m$ parameters can be real. A variant gives length $2^m$ supported at one parameter on the affine flag test.

Consequently the worst-case degree for ambient vector dimension **at most** $N$, even on smooth rational cubics over either indicated field, is $2^{N/3+O(\log N)}$. This is a statement about geometric equations. The bound over $\mathbb F_2$ uses zeros over its algebraic closure.

## 1. Upper bound

On a Grassmann chart take an identity block for the basis of the marked subspace $L$ and use the complementary coordinate space for a direction $v$ of length $s=N-r$. Write $x\in L$ in that basis. The coefficients of $T,T^2,T^3$ in $F(x+Tv)$ give respectively linear equations in $v$ indexed by quadratic monomials in $x$, then $r$ quadrics in $v$, then one cubic in $v$. Their coefficients have degrees at most $2,1,0$ in the chart entries. This works in characteristics two and three as well. Let $\ell$ be the linear rank at a given geometric point. The normal first derivatives, regarded as quadrics on $L$, have span of dimension $\ell$ and no common projective zero by smoothness, since the tangential derivatives vanish on $L$. Thus $\ell\ge r$ by the height theorem.

At a nonextendable point choose $\ell$ independent linear equations. On their kernel of dimension $j=s-\ell$ the remaining equations have no projective zero. Hence

$$
          j\le \min(N-2r,r+1)\le (N+2)/3 .
$$

If $j>0$, use the following alternatives.

1. If the cubic restricts to zero, $j$ general linear combinations of the quadrics suffice.
2. Otherwise keep the cubic and take $j-1$ general linear combinations of the quadrics.

Indeed on the space in question, either $\mathbb P^{j-1}$ or its cubic hypersurface, the quadratic system has empty base locus. One general member reduces the dimension of every nonempty component by at least one. This proves the assertion by induction. In case 1 one has $j\le r$.

Together with the linear equations these give $s$ homogeneous forms in $s$ variables. Their resultant is nonzero at the chosen point and vanishes at every extendable point of the chart. For $j=0$ use the linear determinant. Take formal combination coefficients and use all their polynomial coefficients in the resultant. This avoids any requirement that the choices be general over a small field. Use every indicated rank and choice of rows. Every resultant thus used vanishes on extendable inputs regardless of the rank there.

If $D$ is the product of the selected degrees, the resultant has degree $D/d_i$ in the coefficients of a form of degree $d_i$, by the [homogeneous resultant formula](https://www.maia.ub.edu/~sombra/publications/Flexes/Flexes.pdf#page=4). Thus the chart degree is at most $2ND$. In case 1, $D=2^j$ with $3j\le N$. In case 2, $D=3\cdot 2^{j-1}$ with $3j\le N+2$. Each chart entry is a signed Plücker ratio with the pivot as denominator. Homogenize and multiply once by the pivot so the equations also vanish off the chart. Taking all charts proves the global bound. No bound on the number of equations is claimed.

## 2. An efficient cubic for iterated squaring

Here is an explicit construction for the lower bound. The one-parameter principle is related to [earlier border-rank degree bounds](../BorderRankExtensions/Degree.md). The main issue here is enforcing smoothness with only $3m+O(1)$ variables.

Put $m=2b+1$ with $b\ge3$. Take coordinates

* $A=(C,D)$ with $C=(C_0,\ldots,C_{m-2})$ and $D$ a two by two matrix with rows $0,1$ and columns $1,2$,
* a paired block $Z$ with one slot per entry of $A$,
* $U=(h,w_0,\ldots,w_{m-1})$ and four extra slots $a,c,h',f$.

Use blue for $h,w_0,\ldots,w_{b-1},c,f,D_{02}$ and red for $w_b,\ldots,w_{m-1},a,h'$ and the other entries of $D$. Give $C_i$ the color opposite $w_i$ and each $Z$ the color opposite its mate. There are $b$ slots of each color in $C$. Assign eight distinct mixed quadratic monomials $M_j(C)$ to the eight entries of

$$
                 V=(Z_D,a,c,h'-h,f).
$$

For $\delta=2$ use the following equation. Write $H_*=hh'$.

$$
\begin{aligned}
 F={}&\sum_i (A_i^2 Z_i-Z_i^2 A_i)+\sum_{j=1}^8 M_j(C)V_j+C_b\det D\\
 &+\sum_{i=0}^{m-2} C_i(w_i^2-hw_{i+1}-\delta H_*)\\
 &+D_{01}(hw_0+\delta h^2)-D_{11}h^2+D_{02}w_{m-1}^2-D_{12}h^2\\
 &+J(U,a,c,h')+(h')^2 f-f^2h'.
\end{aligned} \tag{1}
$$

To specify $J$, use index set $I=\{*,0,\ldots,m-1\}$ for $U$ with $U_*=h$. The permutation $\sigma$ fixes $*$ and cycles $0,\ldots,m-1$ in order. Put $P_*=h^2$ and $P_i=w_i^2-\delta H_*$ for $0\le i<m-1$. Pair the blue and red elements of $I\setminus\{0,b\}$ bijectively, in any order. There are $b$ of each. Put

$$
 J=\sum_{\text{pairs }(j,k)}
 \left(P_{\sigma^{-1}j}U_k-P_{\sigma^{-1}k}U_j\right)
    +w_{b-1}^2 a+a^2 w_0+w_{m-1}^2 c+c^2 w_b .
$$

No $P_{m-1}$ is used. For every index paired, its predecessor has its own color. Each monomial of $F$ has both colors, including the determinant term since $C_b$ is blue.

**Smoothness and rationality.** In characteristic two the derivatives in $Z_C$ force $C=0$, and those in $Z_D$ then force $D=0$. On $U,a,c$ the surviving part $J$ modulo two has one occurrence of every slot as the squared factor and one as the linear factor. Indeed the paired terms omit squared indices $b-1,m-1$ and linear indices $0,b$. The four extra terms complete the permutation. Thus these derivatives kill $U,a,c$. The last two slots $h',f$ are killed by the last paired terms of (1). The derivatives in $A$ now force $Z=0$. Smoothness follows over $\mathbb F_2$ and then over $\mathbb Q$ by properness of the projective singular locus. The paired terms for $A,Z$ occur in both bidegrees, so complementary coordinate spaces give rationality in both fields as in [the general construction](algebra.md). The number of variables is $2(m+3)+(m+1)+4=3m+11$.

### The flag calculation

Mark the planes $L_s$ with $C$ free, $D=(1,s)^{\mathsf T}(d_1,d_2)$ and all other slots zero. They have rank $m+1$. Their closure in the Grassmannian is a Plücker conic because the only nonconstant block is two copies of the same line. All these planes lie on $X$.

Restrict (1) to the marked plane plus $T$ times an extra direction. The coefficient of $T$ on the pure $C$ monomials gives $Z_C=0$ and $V=0$ on this direction. In particular $h'=h$ there. The terms linear in $d_1,d_2$ in the same coefficient now force each column of the direction in $D$ to be proportional to $(1,s)^{\mathsf T}$ by differentiation of the determinant. Remove the $C,D$ parts modulo the mark. The coefficient of $T^2$ gives

$$
      w_i^2=hw_{i+1}+\delta h^2\quad(0\le i<m-1),
      \qquad hw_0=(s-\delta)h^2,\qquad
      w_{m-1}^2=s h^2.
$$

The coefficient of $T^3$ adds nothing, since $P_{\sigma^{-1}j}=h U_j$ for each paired index and all four extra terms of $J$ vanish. There are no projective points with $h=0$, so this open chart covers the whole scheme. Put $h=1$. For $g(x)=x^2-\delta$ the entire relative extension scheme over the parameter line is therefore

$$
              \operatorname{Spec}\mathbb Z[s]/
              (g^{\circ m}(s-\delta)-(s-\delta)).
$$

Indeed the successive wire values are forced, and the final relation is displayed. This scheme calculation uses the actual flag equations before projecting.

In characteristic two the polynomial is $s^{2^m}-s$ with simple roots. In characteristic zero, write $s-2=2\cos\theta$ for $0\le\theta\le\pi$. Then $g^{\circ m}(s-2)=2\cos(2^m\theta)$. Put $k=2^m$. The angles $2\pi j/(k-1)$ and $2\pi j/(k+1)$ in the indicated interval give $k$ distinct solutions in total, since the denominators are coprime and only zero is shared. These exhaust the polynomial degree, with all roots simple and real.

A homogeneous Plücker equation of degree $d$ restricts to a polynomial in $s$ of degree at most $2d$. Every defining system needs at least one equation whose restriction is nonzero, and that restriction must vanish on all $2^m$ successful affine parameters. This proves the lower bound. In fact the same bound holds for every single equation vanishing on $B_r(X)$ that separates a given unsuccessful finite parameter. The gaps between successive values of $N$ in this construction are six, proving the worst-case assertion.

### Length and the field of testing

For the concentrated version take $\delta=0$ and omit the term $-D_{12}h^2$ in (1). All smoothness and rationality checks still apply. The last relation is $w_{m-1}^2=0$ with $h=1$, giving exactly $\mathbb Z[s]/(s^{2^m})$. For example the mark at $s=\epsilon$ extends over $k[\epsilon]/(\epsilon^a)$ precisely for $1\le a\le 2^m$. The length refers to the flag test pulled back to the parameter line. It is not inferred by interchanging scheme-theoretic image and base change.

In the reduced binary example, all prime-field parameters succeed and the full extension-field test has exponential defining degree. Even the high-degree univariate equation has a short repeated-squaring circuit. This distinction precludes reading the theorem as a Boolean or arithmetic circuit lower bound.

# Even-dimensional packing and the rank-four Lie exponent

The Lie exponent of [Blasiak, Cohn, Grochow, Pratt and Umans, Definition 4.1 and §5](https://arxiv.org/pdf/2204.03826#page=9) equals **4** for every group with nonabelian real reductive Lie algebra of Cartan dimension four. In particular this holds for $\mathrm{SL}_5(\mathbb R)$ and $\mathrm{SU}(5)$. The upper bound on the dimension sum below applies to arbitrary smooth submanifolds.

Let $G$ have real dimension $d$ and Lie algebra $\mathfrak g$. Write $Q(X)=\{xx'^{-1}:x,x'\in X\}$. A triple of nonempty smooth submanifolds $X,Y,Z$ has the triple product property (TPP) if the only way to obtain $1$ by taking one element of each of $Q(X),Q(Y),Q(Z)$ and multiplying in order is to take three identities. Write $S=\dim X+\dim Y+\dim Z$. With $r$ the real dimension of a Cartan subalgebra, the Lie exponent is the infimum of

$$
\frac{r}{S/3-(d-r)/2}
$$

over triples with positive denominator. This dimension invariant alone gives no estimate of the ordinary matrix multiplication exponent.

For $\lambda\in\mathfrak g^*$ put $B_\lambda(u,v)=\lambda([u,v])$ and write $2P$ for the maximum rank of these alternating forms.

**Even-dimensional bound.** If $d=2m+2$, $m\ge 2$, and $2P\le 2m-2$, then $S\le 3m$ for every TPP triple.

The issue is that a hyperplane spanned by the three tangent spaces, translated to the identity, may vary from point to point. At the candidate dimensions for equality in pairwise packing this variation has just one parameter. Holding it fixed costs a tangent direction. The proof recovers enough control of that direction by differentiating the equation of the moving hyperplane.

## Preliminaries

For any two factors the map $(x,y)\mapsto x^{-1}y$ is injective by the TPP. Thus their dimensions sum to at most $d$. If the third dimension is positive, the sum is strictly smaller than $d$. Indeed, at equality the map $(x,y)\mapsto x_0x^{-1}yy_0^{-1}$ is open by invariance of domain. Its image in $Q(X)Q(Y)$ contains $1$, so it meets $Q(Z)^{-1}$ away from $1$, a contradiction. This is the packing argument of [Blasiak et al., Proposition 4.3](https://arxiv.org/pdf/2204.03826#page=10). Cyclic permutation and inversion permit any ordering of the factors.

Denote the right-translated tangents by $U_x,V_y,W_z\subseteq\mathfrak g$. After shrinking to suitable nonempty open patches they are pairwise disjoint apart from zero throughout the product. In fact the injective pair map is immersive on an open dense set. Otherwise a patch of deficient rank would have a point of locally constant maximal rank on that patch, contradicting injectivity by the constant rank theorem. Its derivative has kernel given by equality of the two right-translated velocities. Intersect the three open dense conditions in the product and take product neighborhoods.

When $S>d$, the three planes cannot span $\mathfrak g$ at any triple. Otherwise the map

$$
(x',y',z')\longmapsto x'x^{-1}y'y^{-1}z'z^{-1}
$$

would be submersive at $(x,y,z)$, giving a positive-dimensional identity fiber there in violation of the TPP.

For a fixed nonzero covector $\lambda$ define

$$
H=\ker\lambda,\qquad 2k=\operatorname{rank}(B_\lambda|_H),\qquad
R=\{u\in H:[u,H]\subseteq H\}.
$$

The space $R$ is the radical of the restricted form and a Lie subalgebra by Jacobi. If $2P_R$ is the maximum bracket-form rank of $R$, then

$$
k+P_R\le P.
$$

Indeed extend a covector attaining $2P_R$ to a covector $\mu$ on $\mathfrak g$. Restrict $B_{\lambda+t\mu}$ to the sum of a complement of $R$ in $H$ and a $2P_R$-dimensional subspace of $R$ on which $B_\mu$ is nondegenerate. Factor $t$ from the rows of the second summand in the determinant. At zero the remaining matrix is block triangular with nonsingular diagonal blocks, proving the inequality.

The right-invariant one-form with value $\lambda$ at $1$ has exterior derivative $B_\lambda$ in right translation coordinates, since brackets of right-invariant fields have the opposite sign. Consequently a patch with right-translated tangents inside $H$ has isotropic tangent images in $H/R$. These images have dimension at most $k$.

We will slice patches by right cosets of the connected immersed subgroup with Lie algebra $R$. For any patch whose right-translated tangents meet $R$ in dimension at least $b$, this gives, locally somewhere on the patch, a slice of dimension at least $b$. Indeed in a Frobenius chart project to transverse coordinates and restrict to a neighborhood of maximal differential rank on the patch. The constant rank theorem gives the slices as local level sets. Right translate each slice by the inverse of its base point to put it in an identity chart of the subgroup. This preserves its right quotient set, so three such slices still have the TPP. Only local charts of the immersed subgroup are needed.

## An odd-dimensional auxiliary fact

Suppose a group of dimension $2a+1$ admits a TPP triple of dimensions $a,a,a$, with $a>1$. Then its maximum bracket-form rank is at least $2a$.

Use patches with pairwise disjoint translated tangents as above. Every pair spans a hyperplane and the total span is proper since $3a>2a+1$. Hence all pair sums coincide. This hyperplane is constant, because changing one base point leaves the other pair fixed. Write it as $H=\ker\lambda$. In the notation above let $\dim R=2b$. The three tangent planes are isotropic modulo $R$ and thus meet $R$ in dimension at least $b$. If $b>0$, slicing gives three dimensions at least $b$ in a group of dimension $2b$, contrary to strict pairwise packing. Hence $b=0$ and $B_\lambda$ already has rank $2a$ on $H$.

## The moving hyperplane

Suppose, toward a contradiction, that $S>3m$. A zero dimension would give $S\le d\le 3m$. Strict pairwise packing therefore gives $S\le 3m+1$. At equality the dimensions must be $m+1,m,m$ in some order, since every dimension is at least $S-(2m+1)=m$. Use that order and take the patches from the preliminaries.

The planes $U_x+V_y$ and $U_x+W_z$ are hyperplanes. As $S>d$, they coincide and contain all three tangents. The common hyperplane depends only on $x$ by keeping either pair fixed. Denote it by $H_x$.

For any fixed hyperplane in this family write $2k$ for its restricted rank as above and put $a=m-k\ge1$. Its radical $R$ has dimension $2a+1$. If $H_x$ is constant, all three patches are horizontal for the same right-invariant form. Isotropy modulo $R$ then gives slices of dimensions at least $a+1,a,a$ in the subgroup of dimension $2a+1$, contradicting strict packing.

We can therefore suppose that $H_x$ varies. Fix $y_0,z_0$ and put $K=V_{y_0}+W_{z_0}$. This has dimension $2m$ and lies in every $H_x$. The intersection of two distinct such hyperplanes is precisely $K$, so $V_y,W_z\subseteq K$ throughout. The annihilator of $K$ is a plane in the dual. On smaller patches we can write

$$
H_x=\ker(\lambda_0+t(x)\lambda_1)
$$

for a fixed basis of that plane and a smooth real function $t$ with nonzero differential. Indeed $x\mapsto H_x=U_x+V_{y_0}$ is smooth and we can work where it is nonconstant with nonzero derivative in a projective coordinate. Shrink further to an open set where the restricted rank $2k$ is constant, by taking the maximal rank there.

At $x$ use $\lambda=\lambda_0+t(x)\lambda_1$, $H=H_x$, and the corresponding $R$. We identify $dt$ on $T_xX$ with a functional on $U_x$ by right translation. The forms $\beta_0,\beta_1$ with identity values $\lambda_0,\lambda_1$ are right-invariant, and $\beta_0+t\beta_1$ vanishes on $X$. Differentiating on $X$ gives

$$
B_\lambda(u,v)=-dt(u)\lambda_1(v)+dt(v)\lambda_1(u),
\qquad u,v\in U_x.
$$

Here $\lambda_1|_{U_x}$ is nonzero since $U_x+V_{y_0}=H_x$, $V_{y_0}\subseteq K$, and $H_x\cap\ker\lambda_1=K$. Two consequences follow.

1. The space $U_x\cap K$ has dimension $m$ and is isotropic modulo $R$. Thus $\dim(U_x\cap K\cap R)\ge m-k=a$.
2. If $u\in U_x\cap K\cap R$, the left side vanishes for every $v\in U_x$ and $\lambda_1(u)=0$. Taking $\lambda_1(v)\ne0$ gives $dt(u)=0$.

Fix any level $t=t_0$ through the remaining patch. On this level both $H$ and $R$ are fixed. The translated tangents of the level meet $R$ in dimension at least $a$ by the two consequences. The tangents of $Y,Z$ lie in $K$ and are isotropic modulo $R$ for this same fixed $\lambda$, so each also meets $R$ in dimension at least $a$. Slice the level and the two other patches in the subgroup with Lie algebra $R$.

All three slice dimensions must equal $a$, since a larger one violates strict packing in dimension $2a+1$. If $a>1$, the odd-dimensional fact gives $P_R\ge a$, whereas

$$
P_R\le P-k\le m-1-k=a-1.
$$

It remains to treat $a=1$. Then $P_R=0$ and $R$ is abelian of dimension three. If $R\not\subseteq K$, then $R\cap K$ has dimension two. All three slices have tangents, after right translation, in this same plane. For the first slice this follows from the two consequences above and its dimension one. For the others it follows from $V_y,W_z\subseteq K$. In local additive coordinates on the abelian subgroup the slices thus lie in translates of a plane. Their product would have to inject three dimensions into two by commutativity and the TPP. This is impossible.

### Lifting the characteristic line when the radical lies in $K$

The preceding contradiction works at any level with $R\not\subseteq K$. Thus it suffices to consider an interval of levels $s$ on which $R_s\subseteq K$ throughout. Write $\lambda_s=\lambda_0+s\lambda_1$, $H_s=\ker\lambda_s$ and $R_s$ for the radical on $H_s$.

Choose a starting level $s_0$. In taking the three slices there, choose neighborhoods of maximal rank for the transverse projections as in the preliminaries. On these neighborhoods the relevant intersections with $R_{s_0}$ have dimension exactly one. In particular

$$
\dim(U_x\cap K\cap R_{s_0})=\dim(V_y\cap R_{s_0})
=\dim(W_z\cap R_{s_0})=1
$$

on the sliced patches. We may choose base points $x_0,y_0',z_0'$ on the slices with the three corresponding lines independent in $R_{s_0}$. Indeed the product map on the three translated slices in the abelian subgroup is injective by the TPP, hence has full rank somewhere by the constant rank argument. Recenter the slices at those points. The one-dimensional intersection conditions remain true nearby when $s=t(x)$ varies for the first patch and $s$ varies freely for the others. This follows from the lower bounds of one and openness of maximal rank.

The image of $K$ in $H_s/R_s$ is a hyperplane in a symplectic space of dimension $2m-2$. Choose a smooth vector $c_s\in H_s$ satisfying

$$
B_{\lambda_s}(c_s,-)|_{H_s}=-\lambda_1|_{H_s}.
$$

Such solutions exist since $\lambda_1$ annihilates $R_s$ and can be chosen smoothly by constant rank. Also $\lambda_1(c_s)=0$, so $c_s\in K$. Its class spans the symplectic orthogonal of $K/R_s$. The images of $U_x\cap K$ at $s=t(x)$ and of $V_y$ at the same $s$ are both isotropic of dimension $m-1$, by the intersection conditions above. Each is therefore Lagrangian and contained in $K/R_s$. Each contains the class of $c_s$, since the symplectic orthogonal of a Lagrangian is itself.

Choose smooth lifts of this class to $u(x)\in U_x\cap K$ with $s=t(x)$ and $v(s,y)\in V_y$. Smoothness again follows by solving constant-rank linear equations locally. The differentiated equation on $X$ implies $dt(u(x))=1$, by evaluating against a vector of $U_x$ on which $\lambda_1$ is nonzero. Integrate the resulting right-translated velocities in the patches to obtain paths $x(s),y(s)$ through $x_0,y_0'$ at $s_0$. Then $t(x(s))=s$. With

$$
A(s)=x(s)x_0^{-1},\qquad D(s)=y(s)(y_0')^{-1},
$$

the right velocities $A'A^{-1},D'D^{-1}$ are $u,v$, respectively. Both lift the same class of $c_s$.

The covector $\lambda_s\circ\operatorname{Ad}_{A(s)}$ stays proportional to $\lambda_{s_0}$. Indeed its derivative is

$$
(\lambda_1+B_{\lambda_s}(u,-))\circ\operatorname{Ad}_{A(s)},
$$

and the covector in parentheses vanishes on $H_s$ by the defining equation of $c_s$. Thus $\operatorname{Ad}_{A(s)}$ carries $H_{s_0}$ onto $H_s$ and, by preservation of brackets, carries $R_{s_0}$ onto $R_s$. The right velocity of $A^{-1}D$ is $\operatorname{Ad}_{A^{-1}}(v-u)\in R_{s_0}$. Starting at the identity, this path therefore stays locally in the subgroup with Lie algebra $R_{s_0}$.

Let $r_X,r_Y,r_Z$ run through the three slices recentered at the identity. Their independent tangents give an identity neighborhood in that abelian subgroup under $(r_X,r_Y,r_Z)\mapsto r_X r_Y^{-1}r_Z$. For $s\ne s_0$ sufficiently close, choose the three parameters to make

$$
(r_X A^{-1})(D r_Y^{-1})r_Z=1.
$$

These are valid right quotients from $X,Y,Z$, respectively. The first is nontrivial because its two endpoints lie on different $t$ levels. This contradicts the TPP and proves the even-dimensional bound.

## Attaining the bound in rank four

We record the local construction so the exponent calculation is independent of any other triple examples. Let the real reductive Lie algebra be nonabelian with Cartan dimension four. Use an invariant nondegenerate form given by the Killing form on its semisimple summand and a positive definite form on its center, the two summands orthogonal. Denote this form by $C$.

By the standard [Cartan and root decompositions](https://math.stonybrook.edu/~aknapp/pdf-files/1-27.pdf), a real Cartan subalgebra $\mathfrak h$ complexifies to a Cartan subalgebra, with the nonzero roots occurring in opposite pairs. It is nondegenerate under $C$ by orthogonality to the nonzero root spaces. Choose $h\in\mathfrak h$ avoiding all root kernels and with $C(h,h)\ne0$. Its centralizer is $\mathfrak h$ and $[\mathfrak g,h]+\mathfrak h=\mathfrak g$. Thus the map $(g,v)\mapsto\operatorname{Ad}(g)v$ on $G\times\mathfrak h$ is submersive at $(1,h)$. On its image the centralizer dimension is at least four. The minors of size $d-3$ of $\operatorname{ad}(w)$ vanish on an open set and hence identically, being polynomial in $w$. Since $B_{C(w,-)}$ has radical the centralizer of $w$, this proves $2P=d-4$.

For $\lambda=C(h,-)$, the restriction of $B_\lambda$ to $\ker\lambda$ still has rank $d-4$ because $\lambda(h)\ne0$ and $h$ belongs to the radical on the full algebra. Write $d=2m+2$ and $k=m-1=P$, so $m\ge2$. The even-dimensional bound gives $S\le3m$.

Let $\beta$ be the right-invariant one-form defined by $\lambda$. Its restricted exterior derivative has constant rank $2k$. The [Pfaff–Darboux theorem, Cavalcanti and Mărcuț, Theorem 5.3](https://research-portal.uu.nl/ws/portalfiles/portal/227766188/rnad280.pdf#page=7) gives coordinates $(u,v,z,w)$ centered at the identity in which

$$
\beta=f(dz+u\cdot dv),\qquad
u,v\in\mathbb R^k,\quad z\in\mathbb R,\quad w\in\mathbb R^3,\quad f\ne0.
$$

Use three patches parametrized by

$$
(b,0,0,c e_1),\qquad(0,b,0,c e_2),\qquad
(b,b,-\|b\|^2/2,c e_3)
$$

with independent parameters $b\in\mathbb R^k,c\in\mathbb R$ and standard basis $e_i$ of $\mathbb R^3$. Each has dimension $m$ and pulls $\beta$ back to zero.

To see that sufficiently small patches have the TPP, take any of their parametrizations $F$. For $A=\log(F(a+\eta)F(a)^{-1})$ we have $\lambda(A)=O(\|\eta\|^3)$ uniformly for $a$ near zero. Indeed $\exp L(t)=F(a+t\eta)F(a)^{-1}$ has right velocity killed by $\lambda$ by right invariance. Its velocity in right coordinates is $L'+[L,L']/2+O(\|L\|^2\|L'\|)$, so at zero the velocity and its derivative are $L'(0)$ and $L''(0)$ because $L(0)=0$. This kills the linear and quadratic terms, and the uniform bound follows by smoothness.

Otherwise take nontrivial collisions with all six endpoints tending to the identity. Put $\rho^2=\sum_i\|\eta_i\|^2$ for their parameter differences. Pass to a subsequence on which the tuple $(\eta_i/\rho)_i$ converges to a unit vector. Then $A_i/\rho$ converge to tangent vectors $v_i$ at the identity given by the derivatives of the parametrizations, not all zero. The logarithm of the product gives

$$
0=\sum_i A_i+\tfrac12\sum_{i<j}[A_i,A_j]+O(\rho^3).
$$

At first order $\sum_i v_i=0$, so the independent $w$ components vanish and the $(u,v)$ components are $(-b,0),(0,-b),(b,b)$ for some $b\ne0$. Applying $\lambda$ and dividing by $\rho^2$, the individual terms vanish in the limit by the cubic bound. The bracket sum leaves $\tfrac12 B_\lambda(v_1,v_2)=\tfrac12 f(0)\|b\|^2\ne0$, a contradiction.

Thus $S=3m$ is attained. The maximizing denominator is $m-(d-4)/2=1$, proving the claimed Lie exponent of $4$.

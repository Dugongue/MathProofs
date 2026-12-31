# Smooth triple product bounds in Cartan ranks six and seven

We continue the [even-dimensional](AlgebraEvenPacking.md) and [odd-dimensional](AlgebraOddPacking.md) packing arguments. Use their notation for the triple product property (TPP) on three smooth submanifolds of a real Lie group $G$, their dimension sum $S$, the ambient dimension $d$, and the maximum bracket-form rank $2P$ on the Lie algebra $\mathfrak g$.

**Theorem.** Let $m\ge2$, $j\in\{3,4\}$, $d=2m+1+j$ and $P\le m-1$. Then

$$
S\le 3m+j-1.
$$

Consequently, for nonabelian real reductive Lie algebras of Cartan dimension six and seven the [Lie exponent of Blasiak, Cohn, Grochow, Pratt and Umans](https://arxiv.org/pdf/2204.03826#page=9) equals $18/5$ and $7/2$, respectively. We make no claim about the ordinary matrix multiplication exponent.

We prove the case $j=3$ first, then $j=4$ using the former. If the asserted bound fails, restrict to subpatches of dimensions summing to $3m+j$. This sum exceeds $d$, so no dimension vanishes by pairwise packing. Strict pairwise packing now makes every dimension at least $m$. Write the dimensions as $m+a_i$ with $\sum_i a_i=j$ and $a_i\ge0$.

Use the preliminaries of the even-dimensional argument. On product neighborhoods the right-translated tangent spaces $U_i$ are pairwise disjoint except at zero and their sum is proper. Shrink to constant total rank. Every complementary pair spans a space of codimension $1+a_i$. Since $\min_i a_i\le1$, the only possibilities for the total span are a hyperplane and a space of codimension two.

## 1. Hyperplane case

We give the details of the changes required in the odd-dimensional argument. Its covector and transport arguments in §§1–3 use the hyperplane condition, and the dimension counts must be adjusted.

Write $H=\sum U_i$ and normalize its annihilator $\lambda$ by $\lambda(b)=1$ locally for fixed $b$. Put $B_\lambda(u,w)=\lambda([u,w])$. Let $D_i$ be the partial derivative of $\lambda$ on the $i$th patch in right translation coordinates and $T_i$ its image. Since $T_i$ annihilates $b$ and the other two planes, its dimension $t_i$ is at most $a_i$, and the restriction to $U_i$ is injective on $T_i$. Hence their sum $T$ is direct. Write $t=\sum t_i$, $e_i=a_i-t_i$ and $e=j-t$. Shrink to constant ranks so the covectors fill a local manifold $\Lambda$ with tangent $T$. Put

$$
J=H\cap T^\perp,\quad F_i=U_i\cap J,\quad
R=\operatorname{rad}(B_\lambda|_H),\quad R_0=R\cap J,
$$

where $T^\perp$ is the annihilator. Let $2k$ be the rank on $H$, $\ell=m-k\ge1$, $v$ the rank of $T\to R^*$ by restriction, and $h=t-v$. As in the preceding proofs we shrink to constant ranks for all the maps and intersections used below. In particular

$$
\dim F_i=m+e_i,\qquad
\dim R=2\ell+j,\qquad
\dim R_0=2\ell+e+h.
$$

Differentiating the annihilation of each patch gives

$$
B_\lambda(u,w)=-D_i(u)(w)+D_i(w)(u)\qquad (u,w\in U_i).
\tag{1}
$$

Thus $F_i$ is isotropic modulo $R$ and $F_i\cap R\subseteq\ker D_i$. By [the smaller Lie algebra argument in §2](AlgebraOddPacking.md), $R_0$ is a Lie algebra with $P_{R_0}\le P-k\le\ell-1$. Indeed its closure under brackets follows by differentiating the radical equation along $\Lambda$, and the rank bound follows by determinant perturbation on $R$. Slicing the three factors at fixed $\lambda$ and then by right cosets of the immersed subgroup for $R_0$ gives a TPP triple with recentered tangents $E_i=F_i\cap R$. The fixed-covector levels are products because their equations are precisely the three separate annihilation conditions. By isotropy write

$$
b_i=\dim E_i=\ell+e_i+\delta_i,\qquad \delta_i\ge0,\qquad \delta=\sum_i\delta_i.
$$

The projected $F_i$ in the symplectic space $H/R$ therefore have dimensions $k-\delta_i$.

### Dimension bookkeeping

Suppose $\ell\ge2$. Put $w=e+h=j-v$. The subgroup has dimension $2\ell+w$ with $0\le w\le j$. If $w=0$, strict pairwise packing fails. If $w=1$, the odd-dimensional auxiliary fact in the even-dimensional proof rules out even three dimensions $\ell,\ell,\ell$ because $P_{R_0}<\ell$. For $w=2,3,4$ the respective upper bounds on the slice sum are

$$
3\ell,\qquad 3\ell+1,\qquad 3\ell+2.
$$

These are the even-dimensional theorem, the odd-dimensional theorem and the present $j=3$ theorem, respectively. The last is used only for $j=4$. Comparing with $3\ell+e+\delta$ gives $\delta\le h-2$ and $e\le2$. Renumber so that $e_3=0$.

When $\ell=1$ the subgroup is abelian. In local additive coordinates the sum of the three slices is an injective map from their product by the TPP. Thus $3+e+\delta\le2+e+h$, giving $\delta\le h-1$. If possible choose $e_3=0$. If all $e_i>0$, then $e\ge3$ and $e+h\le4$ force $e=3,h=1,\delta=0$. In this case choose base points where the three slice tangents span $R_0$. They exist since the injective sum map has equal source and target dimensions and is immersive somewhere by the constant rank theorem. Recenter the slices there.

### Transport with smaller isotropic spaces

The kernel of $T\to R^*$ has dimension $h$. For $\eta$ in it let $\bar c\in H/R$ be the unique class satisfying

$$
B_\lambda(c,-)|_H=-\eta|_H .
$$

As $\eta$ annihilates $F_i$, the class is orthogonal to the image of $F_i$. Requiring it to belong to that image imposes at most $2\delta_i$ linear conditions, the dimension of the orthogonal modulo the image. We sharpen the use of this estimate below.

Write $K$ for the space of all these classes. The map $\eta\mapsto\bar c$ is injective since $\eta$ already annihilates $b$. In particular $\dim K=h$. If any $\delta_i=0$, its projected space is Lagrangian, contains $K$, and makes $K$ isotropic. The image of $K$ in each symplectic quotient of dimension $2\delta_i$ just described is then isotropic as well. Hence requiring $\bar c$ to lie in the first two projected spaces leaves at least

$$
h-\delta_1-\delta_2>0
$$

dimensions. This argument applies whenever $K$ is isotropic.

The only remaining possibility has all $\delta_i>0$, so $\ell=1$, $h=4$, $e=0$, $\delta_i=1$ for each $i$. If $K$ is not isotropic, in each two-dimensional quotient the image of $K$ is the entire quotient, and the kernel is the radical of the symplectic pairing restricted to $K$. Thus the three kernels coincide in dimension two. This still leaves $h-\delta_1-\delta_2$ dimensions. In all cases we may shrink to constant rank of the simultaneous conditions and take a smooth local family of admissible $\eta$ of dimension $h-\delta_1-\delta_2$. In the exceptional case with $e=3,h=1$ the entire kernel is admissible, so the recentering above preserves this choice.

Choose lifts $u_i\in F_i$ of $\bar c$ for $i=1,2$. By (1), $D_i(u_i)$ is the $T_i$ component of $\eta$. Choose $u_3\in U_3$ mapping to the third component. All choices are smooth locally and linear in the coefficients $z$ of the chosen family, by constant rank. Integrating the three right-translated velocities for a short time $s$ gives paths of triples with $\dot\lambda_s=\eta$. Set

$$
A_s=x_1(s)x_1(0)^{-1},\qquad D_s=x_2(s)x_2(0)^{-1}.
$$

Here the symbol $D_s$ denotes a group element. We need the transport conclusion of [§3 of the odd-dimensional argument](AlgebraOddPacking.md) also when the admissible field depends on the whole triple. We spell out why it holds. For $u=A_s'A_s^{-1}=u_1$ the identity $\eta+B_{\lambda_s}(u,-)=\gamma_s\lambda_s$ implies

$$
\lambda_s\circ\operatorname{Ad}_{A_s}=\rho_s\lambda_0,\qquad \rho_s\ne0,
$$

by differentiation. Thus the initial $H,R$ are transported to their current values. Vary the initial triple with parameter $\theta$ and put $w=(\partial_\theta A_s)A_s^{-1}$. The velocity equation $\partial_s w=\partial_\theta u+[u,w]$ gives

$$
\partial_s(\lambda_s(w))=\gamma_s\lambda_s(w)-(\partial_\theta\lambda_s)(u)
=\gamma_s\lambda_s(w),
$$

since $u\in J$. Hence $w$ stays in $H$ as it starts at zero. Differentiating the adjoint identity at a fixed initial vector in $R_0$ now shows that its transported vector is killed by $\partial_\theta\lambda_s$. Indeed the derivative of the right side is zero and the extra bracket on the left pairs $w\in H$ with a vector of $R$. These variations fill the current $T$ because the flow **on triples** is a local diffeomorphism and the map to $\Lambda$ is a submersion. This proves transport of $R_0$.

The right velocity of $A_s^{-1}D_s$ is $\operatorname{Ad}_{A_s^{-1}}(u_2-u_1)$, in the initial $R_0$ by transport since both lifts lie in $J$ and agree modulo $R$. Thus at a fixed small positive time $\tau$ the product $C(z)=A_\tau^{-1}D_\tau$ lies locally in the initial subgroup. Its derivative at zero is $\tau(u_2-u_1)$ at the initial triple, by variation at the zero field. This derivative is injective modulo $E_1+E_2$. Indeed $u_2-u_1\in E_1+E_2$ would put each $u_i$ in $E_i$ for $i=1,2$ by disjointness of the two tangent spaces. The class $\bar c$ and hence $z$ would vanish.

If $e_3=0$, then $b_1+b_2+h-\delta_1-\delta_2=\dim R_0$. With $r_i$ on the recentered slices, the map $(r_1,z,r_2)\mapsto r_1C(z)r_2^{-1}$ therefore covers an identity neighborhood by the inverse function theorem. Pick a nonidentity $r_3$ in that neighborhood's inverse and solve

$$
(r_1 A_\tau^{-1})(D_\tau r_2^{-1})r_3=1 .
$$

In the exceptional $e=3,h=1$ case, use the independent three slice tangents instead. For small nonzero $z$ solve the same equation for the three slice parameters by the implicit function theorem. Here $r_3$ cannot be the identity for all sufficiently small nonzero $z$, since its derivative at zero is nonzero by the injectivity modulo $E_1+E_2$. In both cases the parentheses are right quotients from the first two patches with their original base points, contradicting the TPP.

## 2. Codimension two

If $j=3$, all $a_i=1$. Each pair spans the same codimension-two space, which is fixed since each point can be varied while keeping the other pair fixed. Choose any nonzero covector annihilating that space. All three patches are horizontal for its right-invariant form. For restricted rank $2k$ on its kernel, the radical has dimension $2\ell+3$ with $\ell=m-k\ge1$. By isotropy, slicing by its subgroup gives three dimensions at least $\ell+1$. If $\ell>1$ the odd-dimensional theorem bounds the sum by $3\ell+1$, since the subgroup has bracket parameter at most $\ell-1$. If $\ell=1$ the subgroup is abelian of dimension five. Both are impossible.

Now $j=4$. The dimensions must be $m+2,m+1,m+1$. The first plane with either of the others spans the common codimension-two space $L_x$, depending only on the first point $x$. If it is constant the same fixed-form argument gives dimensions at least $\ell+2,\ell+1,\ell+1$ in dimension $2\ell+4$. For $\ell\ge2$ the $j=3$ case just proved gives sum at most $3\ell+2$. For $\ell=1$ the abelian bound is six. Both contradict the lower bounds.

Suppose $L_x$ varies. The sum of the second and third planes at fixed base points has dimension $2m+2$ and is contained in every $L_x$. Denote it by $K$. The intersection of two different $L_x$ is exactly $K$, so the second and third tangent planes lie in $K$ throughout. The lines $L_x/K$ vary in the three-dimensional quotient $\mathfrak g/K$. Locally choose independent covectors $\lambda_0,\lambda_1$ annihilating $K$ so that $\lambda_1$ does not vanish on $L_x$ and

$$
\lambda=\lambda_0+t(x)\lambda_1
$$

annihilates $L_x$, with $dt$ nonzero. Indeed use any nonconstant affine coordinate of the map to the projective plane $x\mapsto L_x/K$ near a point of nonzero differential, after restricting to a connected patch of variation. Write $H=\ker\lambda$, and $R,\ell$ as before, fixing the restricted rank locally.

The first plane meets $K$ in dimension $m+1$. By (1) with $D_1=dt\otimes\lambda_1$ this intersection is isotropic modulo $R$ and all its vectors in $R$ are killed by $dt$, since $\lambda_1$ is nonzero on the first plane. The other two planes lie in $K$ and are isotropic modulo $R$. On a fixed level of $t$, slicing the first level patch and the other two patches by the subgroup for $R$ gives three dimensions at least $\ell+1$ in dimension $2\ell+4$. For $\ell\ge2$ this again contradicts the $j=3$ case. Hence $\ell=1$ and $R$ is abelian of dimension six.

The three slice dimensions are exactly two. All their tangents after right translation lie in $R\cap K$, since even in the first level patch the intersection arising from $K$ already has dimension at least two. As in the even-dimensional argument, one works on constant-rank neighborhoods for the intersections and the level maps. If $R$ were not contained in $K$, the three slices would give an injective addition map into a space of dimension at most five. Thus $R\subseteq K$ throughout. By injectivity we may recenter the slices so their tangents together span $R$.

The equation $B_\lambda(c,-)|_H=-\lambda_1|_H$ is now solvable. The projections of $U_1\cap K$ and $U_2$ are Lagrangians in $H/R$, each of dimension $m-1$, and $\lambda_1$ kills them. Hence the class of $c$ belongs to both. Lift it smoothly into these two spaces, obtaining velocities $u_1,u_2$. Equation (1) gives $dt(u_1)=1$ by testing against a first-plane vector on which $\lambda_1$ is nonzero. Integrate the two velocities, allowing the second to depend on the first point. The same adjoint identity as above, now with $\eta=\lambda_1$, transports the initial $R$ to the current one. Thus $A_s^{-1}D_s$ lies in the initial abelian subgroup. The three independent slices fill a neighborhood there under the signed product. For small nonzero time solve

$$
(r_1 A_s^{-1})(D_s r_2^{-1})r_3=1.
$$

The first quotient is nonidentity since the first endpoints have different $t$ levels. This last contradiction proves the theorem.

## 3. Exact exponents

For nonabelian real reductive Lie algebras of Cartan dimension $r=6,7$ write $d=2p+r$ and $m=p+1$. As in [the Cartan and local construction argument](AlgebraEvenPacking.md), $P=p$ and a regular Cartan element of nonzero squared length gives a covector retaining rank $2p$ on its kernel. The Pfaff–Darboux patches there use $p$ paired coordinates and now $r-1$ free coordinates, divided in any complementary subspaces among the three patches. The proof only uses independence of those free directions, so gives $S=3p+r-1$. Our bound with $j=r-3$ gives the same upper bound. The optimal denominator $S/3-(d-r)/2$ equals $(r-1)/3$, giving the claimed exponents $3r/(r-1)$.

# An odd-dimensional bound and the rank-five Lie exponent

For a real Lie group $G$ of dimension $d$ with Lie algebra $\mathfrak g$, let

$$
B_\lambda(u,v)=\lambda([u,v]),\qquad
2P=\max_{\lambda\in\mathfrak g^*}\operatorname{rank} B_\lambda.
$$

A triple of nonempty smooth submanifolds $M_1,M_2,M_3$ has the triple product property (TPP) if $x_1y_1^{-1}x_2y_2^{-1}x_3y_3^{-1}=1$ with $x_i,y_i\in M_i$ forces $x_i=y_i$ for all $i$. Put $S=\sum_i\dim M_i$.

**Theorem.** If $d=2m+3$, $m\ge2$, and $P\le m-1$, then $S\le3m+1$.

In particular, the Lie exponent of [Blasiak, Cohn, Grochow, Pratt and Umans, Definition 4.1](https://arxiv.org/pdf/2204.03826#page=9) is exactly $15/4$ for every nonabelian real reductive Lie algebra of Cartan dimension five. This concerns the Lie exponent only.

We use the [even-dimensional bound, odd-dimensional auxiliary fact and preliminaries](AlgebraEvenPacking.md) in the same collection. We recall the specific facts used. Pairwise dimension sums are strictly below the ambient dimension if the third dimension is positive. In dimension $2a+1$ a triple of dimensions $a,a,a$ with $a>1$ requires $P\ge a$. In dimension $2a+2$ with $a\ge2$ and $P\le a-1$, the even-dimensional bound is $S\le 3a$.

## 1. A family of covectors

Suppose $S>3m+1$. A vanishing dimension would give $S\le d\le3m+1$. Strict pairwise packing gives $S\le3m+3$, and equality would require dimensions $m+1,m+1,m+1$, excluded by the odd-dimensional fact. Thus $S=3m+2$, and the dimensions are

$$
m+a_i,\qquad a_i\ge0,\qquad a_1+a_2+a_3=2.
$$

Indeed each dimension is at least $S-(2m+2)$. We shrink to product neighborhoods on which the right-translated tangent spaces $U_i=U_i(x_i)\subset\mathfrak g$ are pairwise disjoint apart from zero. Such neighborhoods exist by the injectivity and generic immersivity of the three pair maps $x_i^{-1}x_j$. The total span is proper since $S>d$ and a surjective derivative of the three-quotient product map at a base triple would give a positive-dimensional identity fiber. Some $a_i$ vanishes, so the complementary pair already spans a hyperplane. Thus the total span is a hyperplane $H$ depending smoothly on the triple.

Choose its annihilating covector $\lambda=\lambda(x_1,x_2,x_3)$ normalized by $\lambda(b)=1$ for one fixed $b\in\mathfrak g$ locally. Write $D_i$ for its partial derivative in the $i$th factor in right translation coordinates, and put

$$
T_i=\operatorname{im}D_i,\qquad t_i=\dim T_i .
$$

Each $T_i$ annihilates the other two tangent planes and $b$, so $t_i\le a_i$. On $U_i$ its restriction is injective because the three planes span $H$ and $b\notin H$. Hence $T=\sum_iT_i$ is a direct sum. Shrink so all these ranks are constant. Put $t=\sum_i t_i$, $e_i=a_i-t_i$ and $e=\sum_i e_i=2-t$.

By the constant rank theorem the covectors locally fill a smooth manifold $\Lambda$ with tangent $T$ at $\lambda$. In particular $T$ depends only on $\lambda$ on these neighborhoods. The level of a fixed $\lambda$ is locally a product of three smooth patches. Indeed its defining conditions are precisely $\lambda(U_i(x_i))=0$ separately for each factor. The individual levels obtained by fixing the other factors are smooth by constant rank of $D_i$, with right-translated tangents $\ker D_i$.

Define

$$
J=H\cap\bigcap_{\eta\in T}\ker\eta,\quad
F_i=U_i\cap J,\quad
R=\operatorname{rad}(B_\lambda|_H),\quad
R_0=R\cap J.
$$

Then $\dim F_i=m+e_i$, since only $T_i$ imposes conditions on $U_i$. On the $i$th patch the varying right-invariant form defined by $\lambda$ pulls back to zero. Differentiating and using the sign of the bracket of right-invariant fields gives

$$
B_\lambda(u,v)=-D_i(u)(v)+D_i(v)(u),\qquad u,v\in U_i. \tag{1}
$$

Thus $F_i$ is isotropic modulo $R$. Also $F_i\cap R\subseteq\ker D_i$, since for $u\in F_i\cap R$ equation (1) forces $D_i(u)$ to annihilate $U_i$, and restriction there is injective on $T_i$.

## 2. A smaller Lie algebra

Let $2k=\operatorname{rank}(B_\lambda|_H)$, $\ell=m-k\ge1$, and write $v$ for the rank of the restriction map $T\to R^*$. Put $h=t-v$. We shrink to constant ranks throughout, first for the restricted bracket form, then for the restriction map, then for the intersections $F_i\cap R$. This is possible by choosing an open patch of maximal rank at each step. In particular the radicals vary smoothly. We have

$$
\dim R=2\ell+2,\qquad \dim R_0=2\ell+e+h,\qquad
\dim(F_i\cap R)\ge\ell+e_i .
$$

The last inequality follows by isotropy in $H/R$, a symplectic space of dimension $2k$.

The space $R$ is the Lie subalgebra of elements of $H$ normalizing $H$. Its maximum bracket-form rank is at most $2(P-k)$ by the determinant perturbation argument in the even-dimensional proof. We claim $R_0$ is also a Lie subalgebra. For $u,w\in R_0$ and $\eta\in T$, choose a curve $\lambda_s$ in $\Lambda$ with initial velocity $\eta$ and smooth lifts $u_s,w_s$ in the corresponding radicals $R_s$. Their derivatives at zero belong to $H$ because $\eta$ annihilates $u,w$. Differentiate $\lambda_s([u_s,w_s])=0$. The terms involving those derivatives vanish by the radical condition. Thus $\eta([u,w])=0$ for every $\eta\in T$, proving the claim. Any covector on $R_0$ extends to $R$, so $P_{R_0}\le P-k\le\ell-1$.

At a fixed covector level, the right-translated tangent of the $i$th level patch meets $R_0$ in exactly $F_i\cap R$, by (1) and $R_0\subseteq J$. Slicing each patch by a right coset of the connected immersed subgroup with Lie algebra $R_0$ gives, after right translation, a TPP triple in that subgroup of dimensions

$$
b_i=\dim(F_i\cap R)\ge\ell+e_i .
$$

Here the slice dimension is exact by the constant rank choices above. Equivalently one projects to transverse coordinates in a local Frobenius chart and takes the level through the chosen point.

There are few possibilities.

- If $v=2$, the subgroup has dimension $2\ell$ and strict packing fails.
- If $v=1$, its dimension is $2\ell+1$. Strict packing forces all $b_i=\ell$ and $e=0$. The odd-dimensional fact forces $\ell=1$ since $P_{R_0}\le\ell-1$. Thus $t=2$ and $h=1$.
- If $v=0$, its dimension is $2\ell+2$. For $\ell\ge2$ the even-dimensional bound gives $\sum b_i\le3\ell$, forcing $e=0$ and $b_i=\ell$ for all $i$. For $\ell=1$ strict packing gives $\sum b_i\le4$, so $e\le1$. If $e=1$, then $b_i=1+e_i$ for all $i$. If $e=0$, at least two $b_i$ equal one.

Consequently $h>0$, and we may index the factors so that

$$
b_1=\ell+e_1,\qquad b_2=\ell+e_2,\qquad
b_1+b_2+h=\dim R_0. \tag{2}
$$

When $e=1$ choose the first two factors to include the one with $e_i=1$. Reordering preserves the TPP by cyclic permutation and inversion. The first two $F_i$ now project to Lagrangians in $H/R$, since their images have dimension $m-\ell=k$.

## 3. Transport of the smaller Lie algebra

The extra $h$ dimensions in (2) will come from moving the covector. Let $\eta$ be a smooth vector field on $\Lambda$ taking values in the kernel of $T\to R^*$. At each triple take $c\in H$ solving

$$
B_\lambda(c,-)|_H=-\eta|_H.
$$

A solution exists since $\eta$ kills $R$ and its class modulo $R$ is unique. Moreover $\eta$ kills both $F_1,F_2$, so this class belongs to both Lagrangians by symplectic orthogonality. Choose lifts $u_1\in F_1,u_2\in F_2$ of the class. These choices can be made smoothly by constant rank. By (1), $D_i(u_i)$ agrees with $\eta$ on $U_i$ for $i=1,2$. Thus these derivatives are the $T_i$ components of $\eta$. Choose a smooth $u_3\in U_3$ mapping by $D_3$ to the remaining component, with no lift condition on $u_3$. All choices can be made linear in the vector field by using local linear right inverses.

Integrate these right-translated velocities on the product of the three patches for a short time $s$. The resulting covector path satisfies $\dot\lambda_s=\eta(\lambda_s)$ and hence is the local flow on $\Lambda$. Put

$$
A_s=x_1(s)x_1(0)^{-1},\qquad D_s=x_2(s)x_2(0)^{-1}.
$$

Here $D_s$ denotes a group element, distinct from the partial derivatives $D_i$ above. We show that $\operatorname{Ad}_{A_s}$ transports the initial $R_0$ to the $R_0$ at $\lambda_s$. For clarity denote the latter by $R_0(\lambda_s)$, and use similar notation for $H,R,T,J$.

First, with $u=A_s'A_s^{-1}=u_1$, we have

$$
\frac{d}{ds}(\lambda_s\circ\operatorname{Ad}_{A_s})
=(\eta+B_{\lambda_s}(u,-))\circ\operatorname{Ad}_{A_s}
=\gamma_s\,\lambda_s\circ\operatorname{Ad}_{A_s},
$$

because the covector in parentheses vanishes on $H(\lambda_s)$. Thus $\lambda_s\circ\operatorname{Ad}_{A_s}=\rho_s\lambda_0$ for a nonzero scalar $\rho_s$. This transports $H(\lambda_0)$ and $R(\lambda_0)$ onto their counterparts at $\lambda_s$.

To transport the additional conditions from $T$, vary the initial triple smoothly in a parameter $\theta$ and follow the same flow. Write $w=(\partial_\theta A_s)A_s^{-1}$. The identity for right velocities is $\partial_s w=\partial_\theta u+[u,w]$. Hence

$$
\begin{aligned}
\partial_s(\lambda_s(w))
 &=\eta(w)+\lambda_s(\partial_\theta u)+B_{\lambda_s}(u,w)\\
 &=\gamma_s\lambda_s(w)-(\partial_\theta\lambda_s)(u)
 =\gamma_s\lambda_s(w).
\end{aligned}
$$

The last step uses $u\in J(\lambda_s)$ and $\partial_\theta\lambda_s\in T(\lambda_s)$. Since $A_0=1$ for every initial condition, $w$ starts at zero, so $w\in H(\lambda_s)$ throughout.

At the original initial triple fix $r\in R_0(\lambda_0)$, keeping $r$ fixed under the variation. Differentiate the identity $\lambda_s(\operatorname{Ad}_{A_s}r)=\rho_s\lambda_0(r)$ with respect to $\theta$ at the original triple. The right side has zero derivative by definition of $R_0(\lambda_0)$. The term from differentiating the adjoint action is $B_{\lambda_s}(w,\operatorname{Ad}_{A_s}r)=0$ because $w\in H(\lambda_s)$ and $\operatorname{Ad}_{A_s}r\in R(\lambda_s)$. Thus

$$
(\partial_\theta\lambda_s)(\operatorname{Ad}_{A_s}r)=0.
$$

These derivatives exhaust $T(\lambda_s)$ since the initial triples map submersively to $\Lambda$ and the covector flow is a local diffeomorphism. This proves the transport claim by equality of dimensions.

The two lifts differ by a member of $R(\lambda_s)$ and both belong to $J(\lambda_s)$. The right velocity of $A_s^{-1}D_s$ is therefore

$$
\operatorname{Ad}_{A_s^{-1}}(u_2-u_1)\in R_0(\lambda_0).
$$

This relative product starts at the identity, so it stays locally in the subgroup with the initial Lie algebra $R_0(\lambda_0)$.

## 4. A local product filling the subgroup

Choose a local frame for the $h$-dimensional kernel of $T\to R^*$ and take constant linear combinations of its fields with coefficients $z\in\mathbb R^h$. Use the linear choices of lifted velocities made above. For small $z$ take the flow from the same initial triple to a fixed small positive time $\tau$ and put $C(z)=A_\tau^{-1}D_\tau$. Then $C(0)=1$. The derivative at zero sends $z$ to $\tau(u_2-u_1)$ evaluated at the initial triple for those coefficients. This follows by differentiating the flow at the zero vector field.

Let $E_i=F_i\cap R$ at the initial triple, the tangents of the recentered slices in §2. The derivative of $C$ is injective modulo $E_1+E_2$. Indeed if $u_2-u_1$ lies in that sum, then $U_1\cap U_2=0$ implies $u_i\in E_i$ for both lifts. Their common class modulo $R$ vanishes, so $\eta$ annihilates $H$ and also $b$ by normalization. Thus $\eta=0$ at the initial covector and $z=0$ by the frame property.

Let $r_1,r_2$ vary in the two recentered slices through the identity. By (2) the map

$$
(r_1,z,r_2)\longmapsto r_1 C(z)r_2^{-1}
$$

has invertible derivative at the origin in the subgroup with Lie algebra $R_0(\lambda_0)$. Its image contains an identity neighborhood. Choose a nonidentity $r_3$ in the third slice sufficiently close to the identity and obtain

$$
(r_1 A_\tau^{-1})(D_\tau r_2^{-1})r_3=1.
$$

Each parenthesis is a right quotient in its own patch because the recentering and the paths use the same base points. This contradicts the TPP, completing the proof.

## 5. The Lie exponent

For a nonabelian real reductive Lie algebra of Cartan dimension $r=5$, write $d=2p+5$. The root-space argument and the local Pfaff–Darboux construction in [the even-dimensional proof](AlgebraEvenPacking.md) apply with the following changes. The maximum bracket-form rank is $2p=d-5$, attained also on the kernel of a covector dual to a regular Cartan element of nonzero squared length for the invariant form. Indeed the centralizer of that element has dimension five, and conjugation of the Cartan subalgebra covers an open set, giving the same polynomial rank bound everywhere.

Here $m=p+1\ge2$. The Pfaff–Darboux coordinates have $p$ pairs and four free coordinates. In $\beta=f(dz+u\cdot dv)$ use the patches $(b,0,0,w_1)$, $(0,b,0,w_2)$ and $(b,b,-\|b\|^2/2,w_3)$ with $w_i$ ranging in complementary subspaces of those four free directions, of dimensions $2,1,1$. The same uniform cubic logarithm estimate and bracket calculation apply. The first-order relation forces all free-coordinate differences to vanish in the normalized limit, and the second-order term is $f(0)\|b\|^2/2$ on the remaining nonzero direction. Thus $S=3p+4$ is attained. The theorem gives $S\le3m+1=3p+4$. Consequently the maximum positive denominator $S/3-(d-r)/2$ equals $4/3$ and the Lie exponent is $15/4$.

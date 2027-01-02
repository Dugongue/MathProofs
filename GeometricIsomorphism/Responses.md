# Prescribing the fourth variation of optimized scalar curvature

A single closed Riemannian three-manifold suffices for every finite parameter dimension. At any fixed positive definite second variation, the possible fourth terms of the optimized drift functional meet **every interior ray of the cone of sums of squares of quadratic forms**. In fact one can prescribe a positive definite Gram matrix up to scale before passing to the polynomial. On this same manifold one can realize an arbitrary quartic as the difference of two fourth terms with identical second terms.

We give three applications to isomorphism.

* Ordinary real trilinear tensor isomorphism is recovered from linear equivalence of one unmarked **difference** of fourth terms.
* Orthogonal trilinear tensor isomorphism is recovered from linear equivalence of a **single full response**, with just a common sign ambiguity in the witnesses.
* For graphs, a single full response in dimension three suffices. Its linear isomorphisms are precisely graph isomorphisms times a common sign.

The last two constructions allow the background to depend on the format. These are existence and witness statements. They use no discretization or assertion about the complexity of presenting smooth data.

## 1. The observable

We use the conformal scalar expression related to [McCormick's reduction](https://arxiv.org/abs/2607.03629) and [Oronzio's decomposition](https://arxiv.org/abs/2608.22395). The functional and small-drift expansion come from [Conformal drift, §§3–5](../ComparisonAndGluing/Drift.md). We give a direct proof in the setting needed here. No negative sectional curvature comparison theorem is required.


Write $M=B\times S^1$ with a product metric, $B$ closed and connected, $n=\dim M\ge3$, scalar curvature $-C=-n(n-1)$, volume $V$, and $d\theta$ the unit parallel circle form. For dimension three take any fixed closed hyperbolic surface scaled to scalar curvature $-6$ for $B$. Set

$$
b=\frac{n-2}{n-1},\quad A=\frac4b,\quad q=\frac{2n}{n-2},\qquad
R_\beta=-C+2\operatorname{div}\beta^\sharp-b|\beta|^2.
$$

For a smooth map $u:B\to E=\mathbb R^m$ and $x\in E$ use the co-closed one-form $\alpha_x=(u\cdot x)d\theta$. Define the response on all of $E$ by

$$
F_u(x)=V^{-2/n}\inf_{\phi\in C^\infty(M)}
 \| (R_{\alpha_x+d\phi})^- \|_{L^{n/2}(M)},\qquad a^-=\max(0,-a).
$$

It is even by reflection of the circle. Averages below are normalized, written $\langle\,\cdot\,\rangle$. Let $P$ subtract the average and $L=-A\Delta+C(q-2)$ on $B$, where $\Delta=\operatorname{div}\nabla$. Define

$$
\mathcal B(f,g)=\langle (Pf)L^{-1}(Pg)\rangle,
\qquad U=uu^{\mathsf T},\quad H_u=\langle U\rangle.
$$

On the Euclidean space $W=\operatorname{Sym}(E)$ of symmetric matrices with trace inner product $D:J$, define a positive semidefinite bilinear form

$$
G_u(D,J)=\mathcal B(D:U,J:U).
$$

Then $F_u$ is smooth near zero with expansion

$$
F_u(x)=C+b x^{\mathsf T} H_u x+b^2 G_u(xx^{\mathsf T},xx^{\mathsf T})+O(|x|^6). \tag{1}
$$

Indeed for $f=(u\cdot x)^2$ solve on $B$ near $(v,\lambda)=(1,C)$

$$
A\Delta v+(C+bf)v=\lambda v^{q-1},\qquad \langle v^q\rangle=1 .
$$

The linearization in $v,\lambda$ is $(-Lz-\mu,q\langle z\rangle)$, invertible between the usual $C^{2,\delta}\times\mathbb R$ and $C^{0,\delta}\times\mathbb R$ spaces for $0<\delta<1$, by separating constants. The implicit function theorem and elliptic regularity give a positive smooth solution depending smoothly on $x$.


For $\beta=\alpha_x+d\phi$, Hölder and integration by parts give

$$
V^{-2/n}\|R_\beta^-\|_{n/2}
\ge\langle -R_\beta v^2\rangle
=\langle Cv^2-A|dv|^2+bv^2|\beta+2b^{-1}d\log v|^2\rangle
\ge \lambda .
$$

In the last step $\alpha_x$ is orthogonal to exact forms in the weight $v^2$ by circle integration. Equality holds at $\phi=-2b^{-1}\log v$ since $-R_\beta=\lambda v^{q-2}$. Thus $\lambda=F_u(x)$. Replacing $f$ by $tf$ gives $v'(0)=bL^{-1}Pf$ and $\lambda'(t)=b\langle fv(t)^2\rangle$ by differentiating the normalized energy. This proves (1).

## 2. Exact realization from matrix fields

Write $\mathcal M(U)=(H_U,G_U)$ for the same averages and bilinear form with **any** smooth symmetric matrix field $U$ in place of $uu^{\mathsf T}$.

**Theorem.** On any of the products above, the **interior** in the space of pairs of symmetric forms of the set of all $(H_u,G_u)$ is exactly

$$
\left\{\mathcal M(U): U>0\text{ pointwise},\ G_U>0\right\}. \tag{2}
$$

In particular for every $H>0$ and $G>0$ one can prescribe $(H,tG)$ for all sufficiently small $t>0$. One may also prescribe $(rH,G)$ for all sufficiently large $r$. Scale matters. For example, with $\lambda_0=C(q-2)$, positivity of the resolvent gives

$$
G_u(xx^{\mathsf T},yy^{\mathsf T})\ge
-\lambda_0^{-1}(x^{\mathsf T} H_u x)(y^{\mathsf T} H_u y)
$$

by expanding the centering and applying the maximum principle. This excludes unrestricted scaling of some Gram matrices at fixed $H$.

**One inclusion.** Both entries of an interior pair $(H,G)$ are positive definite by semidefiniteness of every attainable pair. For some $r>1$ the pair $(H,r^2G)$ is still attainable, say by $u$. Use $U=r^{-1}uu^{\mathsf T}+(1-r^{-1})H$. This is positive definite everywhere and has exactly the required moments.

**A local section.** For a strictly positive field $U_0$ write $\mathcal M(U_0)=(H_0,G_0)$ and assume $G_0>0$. Regard forms on $W$ as self-adjoint operators. Near this pair use

$$
U(H,G)=H+G^{1/2}G_0^{-1/2}(U_0-H_0).
$$

The operator product acts on the centered matrix as a vector in $W$. This field stays positive by compactness, and the Gram matrix transforms by congruence to $G$. Thus $\mathcal M(U(H,G))=(H,G)$ identically.

**Replacing a matrix field by one vector.** The next argument works also for any smooth family $U(p)>0$ with $\mathcal M(U(p))=p$ near a compact set of pairs. Choose a smooth Morse function $a$ on $B$ and an orthonormal basis $e_j$ of $E$. For positive integers $l$ put

$$
r_l=\sqrt2\sum_{j=1}^m e_j\cos(lja),\qquad u_l(p)=U(p)^{1/2}r_l .
$$

The fields $r_l r_l^{\mathsf T}$ are uniformly bounded and converge weakly to $I$ in $L^2$. Products of cosines have the required constant terms, and the other terms tend weakly to zero by integration by parts away from the critical points of $a$, then by removing arbitrarily small neighborhoods of those points. Hence $u_l(p)u_l(p)^{\mathsf T}$ converges weakly to $U(p)$, including first parameter derivatives with the corresponding differentiated limits.

Since $L^{-1}$ is compact on $L^2$ by elliptic regularity and compact Sobolev inclusion, $\mathcal B$ is jointly continuous on bounded weakly converging sequences. Consequently

$$
\Phi_l(p):=(H_{u_l(p)},G_{u_l(p)})\longrightarrow p
\quad\text{in } C^1
$$

on compact subsets of the parameter domain. Uniformity follows by passing to a convergent subsequence of parameters in any proposed counterexample. The matrix square roots and their derivatives converge uniformly along this subsequence before multiplication by the bounded oscillatory factors.

For each desired $p$ in the compact set, solve $\Phi_l(z)=p$ by the contraction $z\mapsto p+z-\Phi_l(z)$ on a small closed ball about $p$. The radius is uniform by compactness. For all sufficiently large $l$ this is a self-map with Lipschitz constant below $1/2$. Its unique fixed point depends smoothly on $p$. This gives **exact** realization on a neighborhood and proves (2).


**Scale and families.** Take a linear isometry $J:W\to (C^\infty_0(B),\mathcal B)$ where the subscript denotes mean zero. Such an isometry exists by orthonormalizing finitely many independent functions. Write $J(D)=D:Z$ for a smooth mean-zero matrix field $Z$. Then

$$
U(H,G)=H+G^{1/2}Z \tag{3}
$$

has exactly those moments. The two scaling assertions follow from pointwise positivity in (3) at the indicated scales. The choices can be uniform for compact families of positive definite pairs, with smooth dependence on a neighborhood. In particular for fixed $H,G>0$ the feasible positive scales along $(H,tG)$ form an interval starting at zero, possibly unbounded, and every scale below the supremum is interior. Indeed any larger feasible scale supplies the strictly positive field of the first inclusion after shrinking its centered part.

With $H$ fixed, the closure of the attainable Gram matrices also equals the closure of the ones from smooth positive semidefinite matrix fields of mean $H$. For $H>0$ mix any such field slightly with its mean to ensure strict positivity, then add arbitrarily small mean-zero components orthonormal for $\mathcal B$ and orthogonal to all its entries to ensure positive Gram matrix. Apply (2). For singular $H$ restrict to its range, since positivity forces the kernel of the mean to be a common kernel everywhere. The reverse inclusion uses $U=uu^{\mathsf T}$.

The map $G\mapsto [x\mapsto G(xx^{\mathsf T},xx^{\mathsf T})]$ is linear and onto the quartics, since each degree four monomial factors into two quadratics. It takes the positive semidefinite cone onto sums of squares and its positive definite part onto their interior. For the last assertion use openness of a linear surjection, and conversely subtract a small multiple of the image of the identity from an interior point before lifting. Thus (1) and (2) give precisely the claimed freedom on interior rays.

## 3. Equivariance of the full response

Let $K$ act orthogonally on $E$, hence on $W$ by conjugation and on pairs by change of coordinates. For the families from (3) we can arrange that

$$
F_{u(kp)}(kx)=F_{u(p)}(x) \quad(k\in K) \tag{4}
$$

for all $x$, whenever $p=(H,G)$ ranges over a compact invariant set on which (3) is positive for the choice of $J$ below. This will allow the small-scale assertions to transfer witnesses for the whole function. We describe two backgrounds.


* For finite $K$ take $B$ to be a connected regular hyperbolic surface cover with deck group $K$, scaled as in §1. Choose the base genus at least two and at least the number of generators. Its surface group surjects onto $K$ by mapping one generator of each handle to the identity and the others onto a generating list. The cover of the kernel works.
* For a compact matrix group $K\subset O(E)$ use $B=D\times\Sigma$ with $D=SO(m+1)$, embedding $k$ as $\operatorname{diag}(k,\det k)$ and using left translations. Give $D$ a bi-invariant metric and scale a closed hyperbolic surface $\Sigma$ so the product has scalar curvature $-C$. The scalar curvature of $D$ is constant and nonnegative.

In the finite case take a small disk on the quotient, choose a lift, and use independent smooth mean-zero functions supported in that lift as coordinates of a $W$-valued function. Extend equivariantly over its translates and by zero elsewhere. In the matrix group case use the top left $m\times m$ block of

$$
d\,Z_1(y)\,d^{\mathsf T}, \qquad (d,y)\in D\times\Sigma,
$$

where $Z_1$ is symmetric of size $m+1$, with independent smooth mean-zero functions on $\Sigma$ in its top left symmetric block and zeros elsewhere. The resulting $W$-valued function is equivariant and its coordinates are independent, as seen at $d=I$. In both cases normalize the coordinates by their inverse positive Gram square root for $\mathcal B$. This operator commutes with the group since $\mathcal B$ is isometry invariant. We have obtained $Z$ in (3) equivariantly.

For the oscillations choose a finite family of smooth equivariant $E$-valued functions $s_j$ on $B$ with $\sum_j s_j s_j^{\mathsf T}=I$. For the surface cover take orthonormal frames on lifted disks and extend equivariantly over sheet translates, multiplying by cutoffs from the quotient whose squares sum to one. Such cutoffs are obtained by dividing a smooth partition of unity by the square root of the sum of its squares. For the matrix group take the first $m$ entries of each column of $d$. Use the Morse function on the quotient surface or on $\Sigma$, pulled back to $B$. Its critical set still has measure zero. Now $r_l=\sqrt2\sum_j s_j\cos(lja)$ is equivariant and has the same weak second moment as before.

Equation (3), pointwise positive square roots and the moment map are equivariant. The correction by the unique fixed point of the contraction preserves this, using invariant norms. Thus $u(kp)(ky)=ku(p)(y)$ for $y\in B$ and (4) follows by changing variables in the defining infimum. Throughout, the group acts trivially on the circle.


## 4. One difference for ordinary tensors

Call the homogeneous degree four term in (1) $Q_u$. Let $\mathcal R$ be the linear map from forms on $W$ to quartics in §2. Use its linear right inverse $S$ taking values perpendicular to its kernel, with the natural Euclidean structures. It intertwines orthogonal transformations. In particular $\mathcal R(I)(x)=|x|^4$.

For any real quartic $P_4$, take a scalar $a>0$ so large that $aI+b^{-2}S(P_4)$ is positive definite. Use §2 with this Gram matrix and $aI$, and identical sufficiently large $H=rI$. This gives

$$
Q_{u_1}-Q_{u_0}=P_4,\qquad H_{u_1}=H_{u_0}.
$$

On a compact set of quartics both constants may be common and the reference $u_0$ fixed. In particular all coefficients through degree three cancel in the difference of the two optimized responses.

For an ordered real trilinear tensor $T$ of positive mode dimensions use $P_4(s,v)=s C_T(v)$ with the cubic of [Triple cup products, §1](Tensors.md). Two tensors are isomorphic under independent general linear maps exactly when the resulting fourth-term differences are linearly equivalent as unmarked quartics. Indeed the unique linear factor recovers the hyperplane $s=0$. For an equivalence with $s'=d s$, cancellation and restriction there give $d C_{T'}(Fv)=C_T(v)$ for the induced map $F$. The mode maps $a_i$ from the cubic construction then satisfy $d T'(a_1x_1,a_2x_2,a_3x_3)=T(x_1,x_2,x_3)$. Replace $a_1$ by $d a_1$. These projected witnesses compose since the scalars multiply. Conversely use the canonical cubic lift and leave $s$ fixed. This splits the projection.

Only the difference of fourth terms is compared in this assertion. A full response with positive definite second term has compact linear stabilizer, by (1) and closedness of the stabilizer. The next results retain the full function.

## 5. Full responses for orthogonal tensors

For tensors on fixed ordered Euclidean spaces $E_i$ take $E=\mathbb R\oplus E_1\oplus E_2\oplus E_3$, coordinates $x=(s,x_1,x_2,x_3)$, and $K=\prod O(E_i)$ fixing the first line pointwise. For a tensor $T$ put $\widehat T=T/(1+\|T\|^2)^{1/2}$ using the Euclidean tensor norm. This normalization is injective and equivariant. Choose a fixed quadratic form $D$ with distinct scalar eigenvalues on the four blocks and put

$$
P_T(x)=|x|^2D(x)+s\widehat T(x_1,x_2,x_3).
$$

Use (3) and (4) with $H=I$, $G_T=t(I+\epsilon S(P_T))$ for common sufficiently small positive $\epsilon$ and then $t$. The closed unit ball of normalized tensors is compact, so one construction works on the whole family.


Any linear isomorphism between the full responses is orthogonal by the quadratic term, and preserves $P_T$ in the sense of equivalence by the quartic term. The Euclidean Laplacian in $x$ annihilates the multilinear term and takes the first term to

$$
(2m+8)D(x)+|x|^2\Delta D .
$$

Thus the four blocks are intrinsic. After an optional common negation we may assume $s$ fixed. The remaining triple is an orthogonal tensor isomorphism by injectivity of the normalization. Conversely every such triple preserves the full responses by (4), and common negation preserves them by evenness. Hence the full linear witnesses are exactly the orthogonal tensor witnesses times a common sign. Even equivalence through order four already forces the same conclusion.

## 6. Graphs on a three-manifold

For a simple graph $\Gamma$ on $m\ge3$ vertices put $E=\mathbb R^m$, $K=\mathfrak S_m$, and use

$$
P_\Gamma(x)=\sum_i x_i^4+
\delta\left(\sum_{\{i,j\}\in \Gamma}x_i^2 x_j^2+
\sum_{i<j}\sum_{k\ne i,j} x_i x_j x_k^2\right),\qquad \delta=1/m .
$$

On the unit sphere its maxima are exactly the signed coordinate vectors. Indeed let $D_0=\sum_{i<j}x_i^2 x_j^2$. The first sum is $1-2D_0$, and the absolute value of the last sum is at most $(m-2)D_0$ by $2|x_i x_j|\le x_i^2+x_j^2$. Thus all other points have value strictly below one.

As in §5 take $H=I$ and $G_\Gamma=t(I+\epsilon S(P_\Gamma))$, now using the three-dimensional background for the finite group in §3. Linear equivalence of the full functions, or just of their fourth-order Taylor polynomials, implies orthogonal equivalence of $P_\Gamma$. The maxima force a signed permutation. Comparing coefficients of $x_i x_j x_k^2$ forces every pair of signs to have product one. The coefficients of $x_i^2 x_j^2$ then recover precisely adjacency. Conversely all graph isomorphisms give exact equivalences of the full functions by (4), with either common sign.

For $m=2$ use $P_\Gamma=(1+|E(\Gamma)|)|x|^2(x_1+x_2)^2$ where $|E(\Gamma)|$ counts edges. The maximum distinguishes the two graphs and the orthogonal stabilizer of the distinguished line consists exactly of the permutations and their negatives. For $m=1$ take the zero polynomial. This proves the full claim for nonempty vertex sets. The sign is unavoidable for this class of responses, and there is no further ambiguity.


# Sharp rank constraints for scalar p-curvature

Let $k$ be perfect of characteristic $p>0$, $K=k(z_1,\dots,z_d)$, and $\omega=\sum_i f_i\,dz_i$ a rational one-form. Ask which ranks $n$ allow commuting covariant derivatives
$$
\nabla_i=\partial_{z_i}+A_i,\qquad B_i=\nabla_i^p=f_i^p I_n .
\tag{1}
$$
The lower bounds below allow **rational** matrices $A_i$. The polynomial constructions also control their degree. Degree of a polynomial one-form means the maximum total degree of its coefficients, with degree zero assigned to the zero form.

The conclusions include the following.

* If $\omega$ is polynomial of degree at most $2p-2$, some rank prime to $p$ is possible exactly when $d\omega=0$. In that case rank one works. The degree bound is sharp in two variables.
* In two variables and degree at most $p-1$, the minimum rank is $1$ for closed forms and $p$ otherwise. For affine-linear coefficients in any dimension the minimum is $p^{\operatorname{rank}(d\omega)/2}$. Both minima are attained in polynomial degree exactly $\deg\omega$ and divide every possible rank.
* Suppose $\omega=dH+\sum_{i=1}^r F_i\,dG_i$, and $F,G$ together with $d-2r$ more rational functions give a generically finite separable map of degree $e$. Then $p^r\mid en$. The bound $p^{\max(0,r-v_p(e))}\mid n$ is best possible for every $r\ge1$ and $e\ge1$. If $p\nmid e$, the minimum is always $p^r$.

These are single-characteristic results about the local invariant in [ProofAtlas 61](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They do not use the arithmetic p-curvature conjecture. We prove the operator identities used below, following the prime iterate and symbol arguments of [iterate_prime](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/PCurvature/ZeroEstimate/SpectralCurve/Curvature.lean) and [exists_iterMatrix_prime_eq](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/PCurvature/GrothendieckKatz/Independence/PLinear.lean).

## 1. Prime iterates

The Leibniz rule iterated $p$ times gives $B_i$ linear over $K$ since $\partial_{z_i}^p=0$. For $\delta=\sum_i c_i\partial_{z_i}$,
$$
\nabla_\delta^p-\nabla_{\delta^p}=\sum_i c_i^p B_i .
\tag{2}
$$
Indeed move coefficients to the left in $(\sum_i c_i\nabla_i)^p$ and sort the commuting $\nabla_i$. The degree-$p$ part is $\sum c_i^p\nabla_i^p$. The lower coefficients are identical to those obtained with ordinary derivatives. Since $\delta^p$ is a derivation, the ordinary lower terms reduce to that first-order operator. This identifies all their coefficients by independence over $K$ of $\partial^\alpha$ for $0\le\alpha_i<p$, proved by applying to monomials in increasing degree and using $\alpha!\ne0$.

Two more formulas will be useful.

1. Tensor products add scalar p-curvatures. On the determinant line the p-curvature is the trace of $B_i$. Both assertions follow by iterating the product rule on simple tensors or wedges. Only terms applying all $p$ derivatives to one factor survive.
2. For a derivation $D$ with $D^p=0$ and multiplication by $a$ on a commutative algebra, $(D+a)^p$ is multiplication by $a^p+D^{p-1}a$. Evaluate on $1$. Iteration gives a sum over set partitions with a factor $D^{b-1}a$ for each block of size $b$, by adding a singleton or differentiating one factor. Cyclic translation cancels every orbit except the discrete and indiscrete partitions, since an invariant equivalence relation comes from a subgroup of the prime cyclic group.

## 2. A sharp degree threshold

Suppose $\omega$ is polynomial and $p\nmid n$. Taking the determinant and dividing its connection form by $n\in\mathbf F_p^\times$ gives a closed rational form $\sum a_i\,dz_i$ with
$$
a_i^p+\partial_i^{p-1}a_i=f_i^p .
\tag{3}
$$
Closedness follows from flatness by taking traces.

We first remove all poles on affine space. Fix an irreducible polynomial $h$ occurring in a denominator. A pole of order $m>1$ in $a_i$ is impossible since $pm>m+p-1$. Thus in the local ring at $h$ write $a_i=b_i/h$. Reducing $h^p$ times (3) modulo $h$ gives
$$
\bar b_i^p-\bar b_i(\overline{\partial_i h})^{p-1}=0 ,
$$
because only differentiations of the denominator at every step can contribute to the leading pole. Closedness also gives $\bar b_i\overline{\partial_j h}=\bar b_j\overline{\partial_i h}$. At least one $\overline{\partial_j h}$ is nonzero by perfection and irreducibility. Hence all $\bar b_i=c\,\overline{\partial_i h}$ for a common $c\in\mathbf F_p$. Subtract $c\,dh/h$. This preserves (3) by scalar gauge change by an integral power of $h$, removes that divisor and creates no other affine poles. After finitely many such changes the $a_i$ are polynomials.

For each nonzero $a_i$ its $p$-th power dominates the derivative in degree, so $\deg a_i=\deg f_i$. If $\deg\omega\le2p-2$, the derivative in (3) has degree at most $p-1$ and is a $p$-th power, hence constant. Thus $a_i-f_i$ is constant for all $i$ and $\omega$ is closed.

Conversely if $\omega$ is closed then every partial derivative of $\partial_i^{p-1}f_i$ is zero by $\partial_j f_i=\partial_i f_j$. In the indicated degree range $\partial_i^{p-1}f_i$ is therefore constant. Choose $c_i\in k$ with $c_i^p=-\partial_i^{p-1}f_i$. Taking $a_i=f_i+c_i$ gives (3) and a flat rank-one connection.

At the very next degree take
$$
\omega=(x^p y^{p-1}-x)\,dy .
\tag{4}
$$
Its exterior derivative is $-dx\wedge dy$, yet the scalar connection form $x^p y^{p-1}dy$ is closed and gives (4) in (1), since $(p-1)!=-1$ in $k$.

## 3. Polynomial realizations from slices

Split the variables as $(x_1,\ldots,x_r,y_1,\ldots,y_s)$ and write
$$
\omega=\sum_i a_i\,dx_i+\sum_j b_j\,dy_j
$$
with polynomial coefficients. Suppose $\partial_{y_l}b_j=\partial_{y_j}b_l$ for all $j,l$ and $\partial_{y_j}^{p-1} b_j\in k$. No condition is imposed on the $a_i$. There is a realization of rank $p^r$ and degree at most $\deg\omega$.

Use the free module with basis the standard monomials in $k[t_1,\ldots,t_r]/(t_1^p,\ldots,t_r^p)$. Put $u=x+t$, and choose $c_j\in k$ such that $c_j^p=-\partial_{y_j}^{p-1} b_j$. Take
$$
\begin{aligned}
\nabla_{x_i}&=\partial_{x_i}-\partial_{t_i}+a_i(u,y),\\
\nabla_{y_j}&=\partial_{y_j}+b_j(u,y)+c_j-\sum_i t_i\,\partial_{y_j}a_i(u,y).
\end{aligned}
\tag{5}
$$
Here $\partial_{t_i}$ is a constant matrix, well-defined since the derivative of $t_i^p$ is zero. The derivation $\partial_{x_i}-\partial_{t_i}$ kills $u$ and sends the correction in the second row to $\partial_{y_j}a_i(u,y)$. This gives zero mixed commutators. The two other types of commutator vanish by the slice closedness and commutation of derivatives. In the scalar iterate formula of Section 1 the correction has zero $p$-th power and its $(p-1)$-st $y_j$ derivative vanishes. Since $u_i^p=x_i^p$, we obtain exactly (1).

In two variables take $r=s=1$. The assumptions hold for every polynomial $\omega$ of degree at most $p-1$. Together with Section 2 this proves the two-variable claim. For affine-linear $\omega$ the constant alternating form $d\omega$ has rank $2r$. Pair off nondegenerate two-planes successively and put one vector of each pair together with a basis of the radical into the $y$-space. On this subspace the alternating form vanishes, so (5) applies, also at $p=2$. Linear coordinate changes preserve (1) by (2).

In all cases degree $\deg\omega$ is minimal for polynomial matrices. Applying $\nabla_i$ repeatedly to a constant basis column gives degree at most $pD$ at step $p$ if the matrices have degree at most $D$. In (1) the largest entry degree is $p\deg\omega$.

## 4. The divisibility argument

First work over $K_0=k(x_1,\ldots,x_r,y_1,\ldots,y_r,w_1,\ldots,w_s)$ with
$$
\omega_0=\sum_i x_i\,dy_i .
$$
We prove that $p^r$ divides the rank $n$ in (1). The module has dimension $np^{2r+s}$ over $K_0^p$. Intersect the kernels of all $\nabla_x$ and $\nabla_w$, one operator at a time. Each step divides dimension by $p$. Indeed the earlier kernels are stable under the new operator $D$ and multiplication by its coordinate $z$, with $D^p=0$ and $[D,z]=1$. If $v\in\ker D$ then
$$
D^{p-1}z^{p-1}v=(p-1)!\,v ,
$$
so $\ker D=\operatorname{im} D^{p-1}$ and every nilpotent string has length $p$.

The remaining space $V$ has dimension $np^r$ over $K_0^p$ and is stable under multiplication by $y_i$ and the operators $\nabla_{y_i}$. These give Weyl pairs, with $p$-th powers $y_i^p$ and $x_i^p$. They generate an action of a division algebra of dimension $p^{2r}$ over $K_0^p$. Here are details establishing that fact.

Over $L=k(w_1^p,\ldots,w_s^p)$ take the algebra with commuting $Y_i$, commuting $D_i$ and $[D_i,Y_j]=\delta_{ij}$. Ordered monomials form a basis. The relations give spanning and independence follows by representing $Y_i$ by multiplication and $D_i$ by $\partial_{Y_i}+U_i$ on $L[Y,U]$, then evaluating ordered monomials $Y^\alpha D^\beta$ on $1$. The total degree filtration has polynomial associated graded, so the algebra is a domain. It is free of rank $p^{2r}$ over the central polynomial subalgebra generated by the $Y_i^p,D_i^p$. Localizing at its nonzero elements gives a finite-dimensional domain over a field, hence a division algebra by injectivity of multiplication. Under $Y_i\mapsto y_i$ and $D_i\mapsto\nabla_{y_i}$ every nonzero central polynomial in this subalgebra acts by a nonzero scalar, by algebraic independence. Its fraction field identifies with $K_0^p$ since $k$ is perfect.

Consequently $p^{2r}\mid np^r$, as required. In the affine-linear case choose coordinates as in Section 3 with $d\omega=\sum_i dx_i\wedge dy_i$ and $w$ the radical coordinates. Then $\omega-\omega_0$ is closed and affine-linear. Tensoring with a rank-one realization of its negative from Section 2 reduces to $\omega_0$, completing the affine-linear claim.

## 5. Changing coordinates by a finite separable map

Let $F_i,G_i,W_j$ generate a rational subfield $K_0\subseteq K$ in $2r+s=d$ independent variables with $[K:K_0]=e$ separable, and take $\omega=dH+\sum F_i\,dG_i$. The term $dH$ and its negative are realized by their own scalar connection forms since $\partial_i^p H=0$. Remove it by tensoring.

The coordinate derivations on $K_0$ extend uniquely to $K$. For an algebraic generator this follows by differentiating its minimal polynomial, whose derivative at the generator is nonzero. The extended derivations commute and their $p$-th powers are zero since these commutators and powers are derivations zero on $K_0$. Along them (2) gives exactly the scalar data of Section 4, with $x=F$, $y=G$, $w=W$. By restriction of scalars the rank over $K_0$ is $en$. Therefore
$$
p^r\mid en .
\tag{6}
$$

Conversely extend the rank-$p^r$ connection for $\omega_0$ to $K$ by using its same matrices with the lifted derivations. They remain flat. Acting on basis columns gives the original $p$-th powers, so changing back to the $z_i$ gives the desired curvature by (2). Indeed the lifts are a basis over $K$, as seen by evaluation on $F,G,W$, and the proof of (2) applies with this basis using monomials in $F,G,W$. In the original coordinates the matrix form is the substitution of $F,G$ and $dF,dG$ into the matrix form of Section 3, plus the removed $dH$ times the identity. If $F,G,H$ are polynomial, the realization is polynomial.

For sharpness at every degree write $e=p^a m$ with $p\nmid m$ and $b=\min(a,r)$. Use $r$ independent pairs $x_i,y_i$ with $G_i=y_i$. For the first $b$ pairs set $F_i=x_i^p y_i^{p-1}-x_i$, and for the remaining pairs set $F_i=x_i$. The map has degree $p^b$ and is separable. Indeed in each first pair $x_i$ satisfies a degree-$p$ equation with derivative $-1$, and the translations $x_i\mapsto x_i+c/y_i$ for $c\in\mathbf F_p$ provide $p$ automorphisms independently. Tensor (4) on the first pairs with the rank-$p$ realization on each remaining pair. The resulting rank is $p^{r-b}$.

To supply the residual factor $p^{a-b}m$, precompose in the first variable by a separable polynomial of that degree. For degree $l$ take $X^l$ if $p\nmid l$, and $X^l+X$ otherwise. Its function field degree is $l$ since $1,X,\ldots,X^{l-1}$ are independent over the field generated by the polynomial, by comparing degrees modulo $l$ after clearing denominators. Degrees multiply and pulling the connection back preserves its rank by the extension argument above. This gives equality in the universal bound (6) for every $r\ge1,e\ge1$.

## 6. Generalized eigenvalues and individual strings

The same divisibilities constrain non-scalar p-curvature. Let $s$ be a required rank divisor from the preceding sections, for example $p^r$ for affine-linear $\omega$ of exterior rank $2r$. In any flat connection over $K$ take the simultaneous generalized eigenspace at $(f_i^p)_i$ and write $N_i=B_i-f_i^p I$ on it. The multiplicity of **every** Jordan block size of each $\sum c_iN_i$, $c_i\in K^p$, is divisible by $s$.

Indeed the $N_i$ commute with each other and with all $\nabla_j$. The eigenspace, its subspaces defined by kernels of these linear combinations and their powers, and their induced filtrations by powers of the ideal generated by the $N_i$ are connection-stable. The ideal acts nilpotently by commutation and individual nilpotence. Each successive quotient of its filtration has precisely the scalar p-curvature (1). Hence the dimensions of all the kernels are multiples of $s$. Consecutive differences count strings of length at least a specified size, and a second difference isolates each multiplicity.

When scalar rank $s$ itself exists this restriction is exact for a single coordinate. Take a constant nilpotent matrix $N$ with the desired block multiplicities divided by $s$. If $N^{p^h}=0$ then a flat connection with $B_1=N$, all other $B_i=0$, is given by ordinary derivatives except for
$$
\nabla_1=\partial_1-\sum_{a=0}^{h-1} z_1^{p^{a+1}-1}N^{p^a}.
$$
The scalar iterate formula in the commutative algebra generated by $N$ gives a telescoping sum by $(p-1)!=-1$. Tensor with the scalar realization of rank $s$. This repeats each block $s$ times and adds the required eigenvalues, proving the assertion.


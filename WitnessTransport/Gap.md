# A constant relative rank gap on a three-slice affine section

The aim is to make **every** nonsolution have the same large rank, even if just one scalar equation fails. The construction uses multiplication of univariate polynomials. It has no soundness parameter from a probabilistic proof system.

## 1. Statement

Let $f_i=\alpha_i\beta_i-\gamma_i$ for $1\le i\le m$, with $\alpha_i,\beta_i,\gamma_i$ affine forms over a field with at least $m$ elements. Assume $m\ge1$. We may include the vacuous equations $x_j\cdot 0=0$ so that the coefficients of the input forms recover all parameters. Count these among the $m$ equations.

**Theorem.** For each $k\ge1$ there is an affine-linear embedding of the parameter space enlarged by $m-1$ quotient coordinates into triples of $r$ by $r$ matrices with
$$
 r=3k+3m-3.
$$
The first matrix is upper unitriangular with $(I-A)^3=0$. The others are fixed diagonal projections with disjoint supports. There are at most two orbits under simultaneous left and right operations, and over every extension field the ranks are
$$
\begin{array}{c|cc}
 &\text{tensor rank}&\text{geometric border rank}\\ \hline
 p=0&r&r\\
 p\ne0&r+k&r+\lceil k/2\rceil .
\end{array}
$$
Here $p$ is the error polynomial defined below. The pullback of the ideal of the reduced geometric border-rank-at-most-$r$ locus is the graph ideal of the quotient over $(f_1,\ldots,f_m)$, without taking its radical.

In particular, for every fixed $0<\delta<1/3$, distinguishing minimum rank $r$ from minimum rank at least $(4/3-\delta)r$ is $\mathsf{NP}$-hard for these explicit rational affine sections, with minimization over complex parameters. For border rank the corresponding factor is $7/6-\delta$ for $0<\delta<1/6$. The same reductions work for rational parameters and for ordinary rank over the rationals. In the Boolean construction all minimum-threshold points are rational and reduced, and counting them is parsimoniously $\#\mathsf P$-hard.

## 2. Encoding the errors by one multiplication map

Choose distinct scalars $t_1,\ldots,t_m$. Write $G(T)=\prod_i(T-t_i)$ and interpolate $a,b,c$ of degree below $m$ with values $\alpha_i,\beta_i,\gamma_i$ respectively. Each coefficient is affine in the parameters. Introduce an extra polynomial $q$ of degree below $m-1$ with independent coefficients, taking $q=0$ if $m=1$. Put
$$
 p=ab-c-Gq.
$$
Vanishing of $p$ as a polynomial is equivalent to the original equations together with the unique correct quotient $q=(ab-c)/G$. This holds scheme-theoretically. Monic division splits the coefficient vector into quotient and remainder by an invertible linear change. Remainder evaluation at the $m$ nodes is invertible as well. Thus the coefficient ideal of $p$ is exactly
$$
 (f_1,\ldots,f_m,\ \text{coefficients of }q-\operatorname{quo}_G(ab-c)).
$$
Here and below the last generators are the coefficients of the **difference**. The enlarged zero scheme is the graph of a polynomial map on the original zero scheme.

Use three spaces of polynomials of degrees below $k+2m-2$, $k+m-1$ and $k$, in that order. In monomial bases use $M_a$ for multiplication by $a$ from the middle to the first, $M_b$ for multiplication by $b$ from the last to the middle and $M_{c+Gq}$ from the last to the first. There is no truncation. Define
$$
 N=\begin{pmatrix}
 0&M_a&-M_{c+Gq}\\
 0&0&M_b\\
 0&0&0
 \end{pmatrix},\quad
 A=I-N,\quad B=\operatorname{diag}(I,0,0),\quad
 C=\operatorname{diag}(0,0,I).
$$
The entries are affine, including the direct block since $G$ is fixed. The first column of each multiplication matrix determines its polynomial. Division by $G$ recovers $q$ and $c$ from $c+Gq$, so the parameter map is an affine embedding.

Let $L=A^{-1}=I+N+N^2$. Its top right block is the matrix $D=M_p$ of multiplication by $p$ from the last space to the first. For nonzero $p$ this matrix has full column rank $k$, since a polynomial ring over a field has no zero divisors. This single fact supplies the amplification.

Multiplying the slices on the left by $L$ and then changing basis by replacing the last block of coordinate vectors with their images under $L$ gives
$$
 (I,P,Q),\qquad
 P=\begin{pmatrix}I&0&D\\0&0&0\\0&0&0\end{pmatrix},
 \qquad Q=C.
$$
All operations and their inverses are polynomial in the parameters. Independent basis changes on the first and last blocks reduce a full-column-rank $D$ to the standard inclusion. This proves the two-orbit statement.

The commutation equations $B\operatorname{adj}(A)C-C\operatorname{adj}(A)B$ restrict to the entries of $D$ in the top right block and vanish elsewhere. These entries generate the coefficient ideal because the first column lists all coefficients with padding. Conversely the inverse polynomial operations applied to $(I,B,C)$ give a rank-$r$ family agreeing with the original modulo that ideal. This proves the ideal equality by the [commutator and diagonalization argument](Tensors.md). At $D=0$ the invertible slice and diagonal decomposition give both ranks exactly $r$.

## 3. Exact ranks away from the zero scheme

Assume $D$ is the standard inclusion. The $r$ diagonal terms and $k$ off-diagonal terms give ordinary rank at most $r+k$.

For the reverse inequality restrict to the two slices $I$ and $M=P+Q$. On the outer blocks $M$ is the identity plus a square-zero operator of rank $k$, and on the middle block it is zero. We give the pencil argument to cover arbitrary characteristics. Extend to an infinite field for the lower bound. Take a decomposition with $b$ nonzero simple terms after discarding any terms killed by the restriction. Choose $t$ so that $I+tM$ is invertible and every term contributes with a nonzero scalar to it. Only finitely many values are excluded. Normalizing on the left and absorbing those scalars gives
$$
 I=UV,\qquad H=(I+tM)^{-1}M=U\operatorname{diag}(d_1,\ldots,d_b)V,
$$
where $U$ has $b$ columns, one for each term. For $\lambda=1/(1+t)$ the space
$$
 W=\operatorname{im}(H-\lambda I)\cap\ker(H-\lambda I)
$$
has dimension $k$. Indeed on the outer blocks $H-\lambda I$ is the square-zero part scaled by $(1+t)^{-2}$, and on the middle block it is invertible.

Put $E=\operatorname{diag}(d_i)-\lambda I$ and $L_0=\ker U$. The map $w\mapsto EVw$ sends $W$ into $L_0\cap\operatorname{im}E$. Its kernel injects by $V$ into the projection of $L_0$ onto $\ker E$ along $\operatorname{im}E$. To see this, write $w=Uy$ with $y\in\operatorname{im}E$ using $w\in\operatorname{im}(UEV)$. Then $Vw-y\in L_0$, and for a kernel vector $Vw\in\ker E$. Thus rank plus nullity gives
$$
 k\le \dim(L_0\cap\operatorname{im}E)
      +\dim L_0-\dim(L_0\cap\operatorname{im}E)=b-r.
$$
This proves the ordinary rank.

For border rank, $[P,Q]$ has rank $k$. The [commutator bound](Tensors.md) gives at least $r+\lceil k/2\rceil$. For the upper bound write the three slice-coefficient vectors as $a=(1,1,0)$, $b=(0,1,0)$ and $c=(1,0,1)$, reusing letters locally. Each matched first and last position gives a tensor
$$
 a x_i y_i + b x_i z_i + c w_i z_i,
$$
where juxtaposition is tensor product, $x_i,w_i$ are the two row vectors and $y_i,z_i$ the two column vectors in their respective coordinate bases. For two such positions take the following five simple tensors with parameter $e$ and add them.
$$
\begin{aligned}
 &(a+e b)x_2(z_2+e(y_2+y_1))\\
 &+ a(x_1-x_2)(z_2+e y_1)\\
 &+ (c+e b)(x_1+e(w_1+w_2))z_1\\
 &+ c(x_1+e w_2)(z_2-z_1)\\
 &- (a+c)x_1z_2 .
\end{aligned}
$$
The constant coefficient cancels. The linear coefficient is the sum of the two desired tensors. Divide by $e$ and specialize at zero. This is the triangular matrix multiplication degeneration of Bini, Capovani, Lotti and Romani type. For background see [Landsberg and Ryder](https://doi.org/10.1080/10586458.2016.1162230). The displayed identity works also in characteristic two. The $r-2k$ remaining diagonal positions cost one each, each pair costs five, and a single leftover position costs three. The total is $r+\lceil k/2\rceil$.

## 4. Complexity and symmetry

Use the bit and gate equations of [the circuit scheme](Tensors.md), including the output test. An affine equality $d=0$ is represented by $0\cdot 0=d$. The gate coordinates and quotient are uniquely determined by an accepting assignment, even at the level of schemes. In particular the threshold scheme is split and reduced. Each accepting assignment gives one point, and reading the input coordinates recovers the assignment. This gives the counting claim by the usual parsimonious circuit encoding of a polynomial-time verifier.

Over the rationals take nodes $1,\ldots,m$. The Lagrange basis has coefficients of polynomial bit length since its numerators are coefficients of products of $m-1$ linear factors with integer roots at most $m$ and denominators divide $(m-1)!$. The same elementary bound applies to $G$. The quotient at a Boolean solution also has polynomial bit length by monic division in $O(m)$ steps, using a common denominator for $ab-c$ and adding at most polynomially many bits per step. Take $k=Cm$ for a fixed positive integer $C$. Then
$$
 \frac{k}{r}\ge \frac{C}{3(C+1)},\qquad
 \frac{\lceil k/2\rceil}{r}\ge\frac{C}{6(C+1)}.
$$
Choosing $C$ sufficiently large proves the two promised distinctions by reduction from circuit satisfiability. There is no field-dependent loss on unsatisfiable Boolean instances over extensions of $\mathbb Q$.

Finally take the [two tagged presentations with a swap of variables](Tensors.md). For each constraint triple include its image under the swap, retaining duplicate equations if needed. Give the two copies nodes $i$ and $-i$ over $\mathbb Q$ for each positive index $i$. The enlarged list is paired even when a constraint is fixed. Now $G$ is even and the swap acts on $a,b,c$ by $T\mapsto -T$. Extend it to $q$ by the same substitution. On all three polynomial spaces this is just the diagonal matrix with entries $(-1)^j$ on $T^j$. Conjugating the slices by the direct sum of these matrices effects the swap, since substitution intertwines multiplication. Uniqueness of the quotient makes this action agree on the threshold scheme with the original matching. Thus one fixed involution realizes the witness exchange and the exact gap holds at every point outside that scheme.

## 5. One integral construction for all characteristics

The restriction on the number of field elements can be removed at polynomial cost. For a system with integer coefficients the same integer matrices will work over **every** field. This includes the exact ranks and the graph ideal, and hence the two gap reductions for Boolean circuits.

Choose $m$ distinct primes $\ell_i$ of polynomial size by the [elementary prime bound](Arithmetic.md). Use
$$
 g_i(T)=1+T+\cdots+T^{\ell_i-1},\qquad G=\prod_i g_i,\qquad d=\deg G.
$$
The $g_i$ are pairwise comaximal in $\mathbb Z[T]$. Indeed, modulo two distinct such polynomials simultaneously, $T^{\ell_i}=T^{\ell_j}=1$, so $T$ is a unit and Bézout gives $T=1$. Then $\ell_i=\ell_j=0$ in the quotient, which is the zero ring. This argument needs neither separability nor distinct roots in the individual factors.

Use the Chinese remainder isomorphism
$$
 \mathbb Z[T]/(G)\ \simeq\ \prod_i\mathbb Z[T]/(g_i)
$$
and take for $a,b,c$ the representatives of degree below $d$ of the tuples of **constant** residues $\alpha_i,\beta_i,\gamma_i$. This is an integral linear operation on the lists of affine forms. The residue matrix in monomial bases is unimodular. Its entries are $0,1,-1$, since powers reduce modulo $\ell_i$ in the exponent and $T^{\ell_i-1}$ reduces to the negative sum of all preceding powers. Cofactor expansion bounds the absolute values of the inverse entries by $(d-1)!$. The inverse can be formed in polynomial bit complexity by exact elimination, since the intermediate minor ratios have polynomial bit length. Also the sum of the coefficients of $G$ is $\prod_i\ell_i$.

Use $d$ in place of $m$ in the degree bounds, quotient length and block sizes. The equations remain indexed by the original $m$ labels. Monic division and reduction in the displayed bases are invertible linear operations on the quotient and remainder data, even after base change. The remainder of $ab-c$ now gives precisely the $f_i$ in the constant positions and zero in all other positions. This proves the same ideal identity. Reading the constant residues recovers the input forms, which proves injectivity with the same vacuous equations. The rest of the proof uses only polynomial multiplication over a field and the displayed rank arguments. Taking $k=Cd$ gives the same ratios with polynomial dimensions. The bit equations remain split and reduced in every characteristic. For the lifted circuit solutions the quotient coefficients are integral by monic division.

## 6. A larger explicit border gap for polynomial maps

Allowing polynomial dependence of **fixed** degree on the parameters gives another consequence. For every fixed $0<\eta<1/2$ it is $\mathsf{NP}$-hard over $\mathbb C$ to distinguish minimum border rank $R$ from minimum border rank at least $(3/2-\eta)R$ on the following explicit polynomial families. Their degree and number of slices depend only on $\eta$. They still meet at most two simultaneous left-right orbits, and the threshold scheme is unchanged.

Take $k=m$ in Section 1, so $k/r\ge 1/6$, and take a grouped tensor power of order $s$. Now $R=r^s$ and there are $3^s$ slices. At a bad point the commutator $[P,Q]$ has $k$ square-zero Jordan blocks of size two, with the other blocks zero of size one. Apply the [tensor-power commutator proof](Tensors.md) with $k$ copies of the standard two-dimensional module in each base slot. It gives the lower bound
$$
 R+\frac{R-c_0-c_1}{2},\qquad
 c_j=[z^j]\,(r-2k+kz+kz^{-1})^s .
$$
Here $(c_0+c_1)/R=O(s^{-1/2})$ with an absolute constant. The number of nonzero steps in the associated random walk has mean at least $s/3$ and variance at most $s$, so fewer than $s/6$ such steps have probability at most $36/s$. Otherwise the central binomial estimate applies. Choose $s$ large enough in terms of $\eta$ only. The matrix entries are products of $s$ affine forms, so even their dense descriptions have polynomial size for this fixed choice.

At a good point the diagonal form gives rank $R$. The ideal argument survives because the normalized commutator on one slot with identities on the others contains every entry of $D$ and vanishes on the rank-$R$ threshold, and the diagonal comparison family can be raised to the same power. More explicitly, the first power slice $A^{\otimes s}$ still has determinant one. In its invertible chart use the second and third slices on the chosen slot and $A$ on the remaining slots. Normalization and conjugation are polynomial with polynomial inverses along the family, so they preserve the generated commutator entry ideal. The original parameters can even be read from entries by using unit diagonal entries of $A$ in the other slots. This last assertion about a larger gap uses polynomial sections and does not assert the same factor for three affine slices.

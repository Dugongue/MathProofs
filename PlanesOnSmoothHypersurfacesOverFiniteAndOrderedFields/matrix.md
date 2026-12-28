# Smooth hypersurfaces with arbitrary schemes of large planes over finite fields

**Theorem.** Fix a prime $p$ and $P=p^e$ with $e\ge1$. For every projective scheme $Z$ over a field $k$ of characteristic $p$, including a finite field of any size, there is an integer $b$ such that for every sufficiently large $r$ a smooth degree-$(P+1)$ Fano hypersurface
$$
       X\subset \mathbf P_k^{2r+b-1}
       \qquad\text{satisfies}\qquad F_{r-1}(X)\simeq Z.
$$
Here $F_{r-1}$ is the **entire scheme** of projective $(r-1)$-planes. No extension of the field and no incidence conditions on the planes are needed. Thus smooth cubics work over $\mathbb F_2$, and smooth quartics over $\mathbb F_3$. The degree is fixed as $r$ grows. The construction approaches the upper bound $2r\le\dim(\text{ambient vector space})$ for a plane on a smooth hypersurface of degree at least two.

**Relative version.** For a fixed number of quadratic equations in a fixed number of variables, the same assertion holds simultaneously over the affine space of their coefficients over $\mathbb F_p$. Thus it holds under arbitrary base change, with a smooth family of hypersurfaces. The dependence of the hypersurface equation on the varying coefficients is linear apart from a fixed summand. The existence of this summand uses a counting argument. We give no efficient uniform selection algorithm.

For context, [Ganz's theorem on lines](https://hexagonmath.org/2612.00619v1) over infinite fields fixes the plane dimension and allows the degree to grow. The [large-plane argument](../UniversalIncidenceOnSmoothFanoHypersurfaces/circuits.md) gives arbitrary fixed degrees at least three and guarantees smoothness over infinite fields and sufficiently large finite fields. The difficulty here is to arrange smoothness and exactness simultaneously over small fields. The usual [finite-field Bertini theorem](https://annals.math.princeton.edu/2004/160-3/p06) varies the degree. We force smoothness by the order of the partial derivatives. We use finite-field avoidance only to exclude planes having three large coordinate projections.

## 1. Quadrics and subspaces

Embed $Z$ by quadrics in projective space. Indeed a Veronese of degree at least the largest generator degree works. The quadratic exchanges generate its ideal, and the multiples of each original equation up to twice the Veronese degree generate the required ideal sheaf on the image, as one sees on the coordinate charts. Pad the variables to an even number $n\ge4$ so that $Z$ lies in the first $n/2$ coordinates. Include all products of each extra coordinate with all coordinates. In the relative statement this padding uses fixed equations in addition to the varying ones.

Fix $t> 8n^2$, put $U=k^n\otimes k^t$ and $M=nt$. For a column vector $u$ put $L_u=u\otimes k^t$. Write $x_{ia}$ for the entries in $U$. Form a fixed-length list $\mathcal Q$ of quadrics on $U$ consisting of

* all two-by-two minors,
* for each input or padding equation $q=\sum c_{ij}u_i u_j$, all $\sum c_{ij}x_{ia}x_{jb}$ for column pairs $a,b$, using any fixed ordered expression for $q$.

Then $\mathcal Q|_{L_u}=0$ exactly over $Z$, scheme-theoretically. Write $R(U)=\sum_\nu (x_\nu^P y_\nu+y_\nu^P x_\nu)$, with $x_\nu,y_\nu$ paired corresponding entries of the upper and lower halves. Its gradient is a permutation of the coordinate $P$-th powers. It vanishes as a form on each prescribed plane, also over the base scheme.

We record two facts over an algebraic closure.

1. For a subspace $T\subset U$ of dimension $t'\ge t$, let $b_T$ be the dimension of the span of $\mathcal Q|_T$. Then $b_T\ge t'-t$, strictly unless $t'=t$ and $T=L_u$ with $[u]\in Z$. Indeed for $t'>t$ choose a row of rank $v\ge t'/n$ on $T$. On its kernel a second row has rank $w\ge(t'-v)/(n-1)$. Polarizing the minors between these rows with one argument in the kernel yields the wedge products of their respective images. Their span has dimension $vw-\binom{d+1}{2}$, with $d$ the intersection dimension, by extending bases from the intersection. This is at least $vw/4$ since $v\ge 2$ and $d\le\min(v,w)$. It exceeds $t'-t$ since $v\le t$. For $t'=t$ vanishing of the minors forces a common left or right factor. Indeed two rank-one matrices with neither factor shared have sum of rank two, and any third must share the common factor of two independent ones. A common right factor gives dimension at most $n<t$.
2. Near $L_u$ in $\operatorname{Gr}(t,U)$ the restrictions of $\mathcal Q$ generate the ideal of the indicated copy of $Z$. In the chart with a pivot row equal to the free row of variables $v$, all other rows have the form $Av$. The coefficients of the minors with the pivot row, i.e. of $v\wedge Av$, force the off-diagonal entries to vanish and the diagonal entries to coincide. With the resulting scalar rows the remaining equations give precisely the equations on $u$.

## 2. The hypersurface and its gradient

Take $s=r-t$ large, $h=\lfloor s/10\rfloor$ and $a=s-h$. Use variables $C=(C_1,\ldots,C_s)$, $z=(z_1,\ldots,z_s)$ and $U$. Assign the list $\mathcal Q$ to distinct slots $h<i\le a$, writing $Q_i=0$ in unused slots. Denote the fixed-size set of assigned slots by $I$. Put
$$
 f_\ell(C)=C_\ell^P+G_\ell(C),\qquad G_\ell=0\ \ (\ell\le h),
 \qquad
 G_\ell\in(C_i:1\le i\le a,\ i<\ell)\ \ (\ell>h),
$$
where each $G_\ell$ is homogeneous of degree $P$. We will choose these forms over $\mathbb F_p$. Define
$$
 \begin{split}
 F={}&R(U)+\sum_{\ell=1}^s z_\ell f_\ell(C)
       +\sum_{j=1}^h(C_{a+j}+z_{a+j})z_j^P\\
     &+\sum_{i=1}^a C_i z_{i+h}^P
       +\sum_{i\in I} C_i^{P-1}Q_i(U).
 \end{split}                                                     \tag{1}
$$
All prescribed planes $C\oplus L_u$ in $z=0$ lie on $F=0$. Their parameterization is a closed immersion by the row charts of Section 1 and properness. The vector space has dimension $2s+M=2r+(n-2)t$.

At any common zero of the partials, those in $z_1,\ldots,z_a$ successively force $C_1,\ldots,C_a=0$. The partials in the tail $C_{a+j}$ now give $z_j^P=0$, since differentiating $G_\ell$ there preserves its earlier factor. The tail $z$ derivatives then force the tail $C$ to vanish. The $U$ derivatives force $U=0$, and the remaining $C$ derivatives give all $z_{i+h}=0$. This proves geometric smoothness, including relative smoothness by the hypersurface Jacobian criterion. Adjunction gives the Fano assertion for large $r$.

The same triangular condition shows that $f_1,\ldots,f_s$ vanish simultaneously only at zero. They form a regular sequence, being a homogeneous system of parameters in a polynomial ring. Any $j$ independent linear combinations have height $j$ by completing to a basis of combinations and using the height theorem.

## 3. Fixed and free coefficients

We arrange two safeguards.

* The forms $f_\ell$ stay linearly independent modulo the ideal $(C_i:i\in I)$. Indeed we use no pure powers in $G_\ell$. For each $\ell\in I$ reserve a distinct monomial $C_d^{P-1} C_e$ with $d\ne e$ from the first $h$ slots outside the two blocks below. Put it in $G_\ell$ with coefficient one and in no other $G$. These monomials and the surviving pure powers prove the assertion.
* For $\lambda\in\bar k^s$ with some nonzero $\lambda_\ell$ for $\ell>h$, the form $\sum\lambda_\ell f_\ell$ cannot vanish identically on a linear subspace of codimension less than $s/10^6$. We give the construction and proof next.

Choose disjoint blocks $A,B$ each of length $m=\lfloor h/8\rfloor$ within the first $h$ slots. Write $A_i,B_j$ for their coordinate functions. Also choose distinct coordinate functions $D_1,\ldots,D_m$ in the first $h$ slots outside both blocks. Construct an $m$ by $m$ matrix $E(\lambda)$ of linear forms in the last $s-h$ entries of $\lambda$. Partition those entries into batches of at most $500$ and assign one batch to each of as many distinct diagonals $j-i$ of length at least $m/2$ as necessary. There are enough such diagonals. Along a used diagonal repeat the batch cyclically, with unused diagonals zero. If the last $s-h$ entries are not all zero, take the largest offset with a nonzero diagonal. At least $\lfloor m/1000\rfloor$ of its entries are nonzero. Their rows and columns yield a triangular submatrix with nonzero diagonal, since all larger offsets vanish. Thus the rank is at least $\lfloor m/1000\rfloor$ over the algebraic closure.

In $\sum\lambda_\ell G_\ell$ prescribe all terms involving both blocks to be
$$
                  \sum_{i,j} E_{ij}(\lambda) A_i B_j D_i^{P-2}.
$$
These terms satisfy the triangular condition, and the mixed second derivative matrix in $A,B$ is $\operatorname{diag}(D_i^{P-2})E(\lambda)$. If the form vanishes on a subspace of codimension $k_0$, its full second derivative matrix at any point there vanishes as a bilinear form on that subspace, hence has rank at most $2k_0$. At a general geometric point of the subspace at most $k_0$ of the $D_i$ vanish. Consequently $3k_0\ge\lfloor m/1000\rfloor$, which proves the second safeguard for large $s$.

For each $\ell>h$ allow independent **free** coefficients on the distinct monomials
$$
     C_i C_j C_k^{P-2},\qquad
     i\le a,\quad i<\ell,\quad j,k\ \text{outside } A\cup B,
$$
except for pure powers and the reserved monomials of the first safeguard. Set all other unspecified coefficients to zero. For $P=2$ the last factor is simply one. The number of free coefficients is polynomial in $s$.

## 4. Planes near the prescribed locus

All point arguments are geometric. Let $\Pi$ be a vector $r$-plane on (1). Put
$$
 W=\operatorname{pr}_z\Pi,\quad j=\dim W,\qquad
 K=\Pi\cap C,\quad k_0=s-\dim K,\qquad
 T=\operatorname{pr}_U(\Pi\cap\{z=0\}),\quad t'=\dim T .
$$
Thus $k_0=j+t'-t\le j+M$. In $F(c+\tau v)$ for $c\in K$, $v\in\Pi$, the coefficient of $\tau$ gives $\sum z_\ell(v) f_\ell(c)=0$. The height bound in Section 2 implies $j\le k_0$, so $t'\ge t$.

Fix $\delta=10^{-7}$. If $j<\delta s$, the second safeguard forces $W$ to lie in the first $h$ slots. In particular $K$ satisfies $j$ independent linear conditions in the first $h$ coordinates by taking $P$-th roots of the combinations of pure powers. For $v$ with $z(v)=0$, the coefficient of $\tau^2$ gives
$$
                  \sum_{i\in I} c_i^{P-1}Q_i(U(v))=0 .
$$
As $v$ varies, these impose $b_T$ independent combinations of $(P-1)$-st powers in the middle slots. Indeed the span of the evaluation vectors has dimension $b_T$ over an infinite algebraically closed field. The equations have height $b_T$ by finiteness and surjectivity of the coordinate power map. For arbitrary $v$ the coefficient of $\tau^P$ now gives
$$
       \sum_{l=1}^h c_{a+l} z_l(v)^P
       +(P-1)\sum_{i\in I} c_i C_i(v)^{P-2}Q_i(U(v))=0 .
$$
Here the contributions of $z_\ell f_\ell$ to this coefficient are zero, since the surviving $f_\ell$ are pure $P$-th powers. These equations provide $j$ linear conditions independent in the tail slots. Eliminating $j$ tail variables leaves all preceding equations unchanged. We get
$$
              j+t'-t=k_0\ \ge\ 2j+b_T .
$$
Section 1 forces $j=0$, $t'=t$, $T=L_u$ over $Z$ and $K=C$. Thus $\Pi$ is a prescribed plane.

## 5. Excluding the remaining geometric planes

Suppose $j\ge\delta s$. Let $c_i$ be the rank on $\Pi$ of the first $i$ coordinates of $C$, and $d_i$ the rank of the $z$ coordinates strictly after $i$. We show
$$
 c_a\ge h/2-M,\qquad
 \exists\, i\le a\quad c_i\ge\epsilon s,\quad d_{\max(i,h)}\ge\epsilon s
 \qquad (\epsilon=\delta/10).                                     \tag{2}
$$

First impose $C_{\le a}=0$, $U=0$. Besides the $s-2h$ free middle $z$ slots, the restriction uses three blocks of length $h$, namely $A'=C_{\rm tail}$, $B'=z_{\rm tail}$ and $D'=z_{\le h}$. Its equation, with $S=A'+D'$, reads
$$
     \sum_l \big(S_l^P B'_l+S_l(D'_l)^P-(D'_l)^{P+1}\big)=0 .
$$
A linear subspace in these three blocks has dimension at most $3h/2$ if the equation vanishes on it. Indeed, let its projection to $S$ have dimension $w$. In the kernel the projection to $D'$ is contained in the smooth Fermat equation and thus has dimension at most $h/2$. To see the general bound, on a rank-$v$ plane in a smooth hypersurface in $h$ variables, the $h-v$ normal derivatives of positive degree have no common projective zero on the plane, whence $h-v\ge v$. The pure $B'$ subspace has dimension at most $h-w$ by pairing it with the $P$-th powers of $S$. Adding gives the claimed bound. Hence $r-c_a-M\le s-h/2$, as needed.

Take the least $i$ with $c_i\ge\epsilon s$, so $c_i\le\epsilon s+1$. If $d_{\max(i,h)}<\epsilon s$, impose on $\Pi$ the equations
$$
        U=0,\qquad C_{\le i}=0,\qquad z_{>\max(i,h)}=0 .
$$
The loss in dimension is at most $L=M+2\epsilon s+1$. All $G$ terms disappear by triangularity.

* If $i\le h$, the equation reduces to $\sum_{l\le h}(C_l^P z_l+C_{a+l}z_l^P)=0$. If the remaining $z$-projection has dimension $d\ge j-L$, the pure $C$ kernel has dimension at most $s-2d$. Pairing with that kernel in the two different bidegrees gives $d$ independent conditions in each of two disjoint blocks. The residual dimension is at most $s-d$, contradicting $r-L\le s-d$ for large $s$.
* If $i>h$, the equation reduces to $\sum_{l\le h}C_{a+l} z_l^P=0$. All $h$ tail slots are available since $i\le a$. If the low $z$ projection has dimension $d$, the kernel projects to $C$ with dimension at most $s-i-d$ and has at most $i-h$ additional $z$ coordinates. Thus the dimension is at most $s-h$, again impossible.

This proves (2). Now vary the free coefficients with $\Pi$ fixed. In restriction the corresponding linear map to forms on $\Pi$ has rank at least $\gamma s^3$ for some constant $\gamma>0$ and large $s$. Indeed take the spans on $\Pi$ of the first $i$ coordinates of $C$, of the $z$ slots after $\max(i,h)$, and of the $C$ coordinates outside $A\cup B$. The first two dimensions are at least $\epsilon s$, the last at least $h/2-M-2m$. Products of one linear form from each span have dimension at least the product of the dimensions divided by six. Choose bases with distinct leading variables in each span and count the possible orderings of a leading monomial. Multiply all products by the same $(P-2)$-nd power of a nonzero coordinate from the last span. This preserves dimension. The resulting monomials before restriction are among those allowed, except for at most $O(s^2)$ pure-power or reserved exclusions including the $z$ factor. This proves the rank estimate.

For completeness we recall the geometric incidence estimate from [the large-plane argument, Section 4](../UniversalIncidenceOnSmoothFanoHypersurfaces/circuits.md). Suppose a matrix $D(y)$ with $N$ columns varies polynomially with degree at most $B\ge1$ in $m_0$ parameters. Count coefficient vectors over $\mathbb F_q$ killed by at least one such matrix at geometric parameters of rank at least $R_0$. For $1\le R_0\le N$ their number is at most
$$
   (m_0+1)\binom{m_0+N-R_0}{m_0}(B R_0)^{m_0} q^{m_0+N-R_0}.        \tag{3}
$$
Choose $m_0+1$ general constant left and right compressions of $D$ to size $R_0$ over the algebraic closure. For fixed parameters of sufficient rank, each singularity condition has codimension at least one in its own pair of compressions. The joint incidence dimension shows that some compression works at every such parameter. For one compression complete its right matrix to a basis. Solving the compressed equations for the first $R_0$ coordinates by Cramer's rule gives a rational parameterization containing the kernel, with numerator and common denominator degrees at most $B R_0$ in $y$ and linear dependence on the free coordinates. In projective coordinates with an initial homogenizing coordinate, the map is given by bidegree $(B R_0,1)$ from $\mathbf P^{m_0}\times\mathbf P^{N-R_0}$. Its image closure has dimension at most $m_0+N-R_0$ and degree at most the degree of that embedding, the binomial and power factors in (3). Indeed a linear projection does not raise degree, by pulling back general linear sections and discarding components in the center. An affine variety of degree $D_0$ and dimension $d$ contains at most $D_0 q^d$ rational grid points even if defined over the closure. Slice each positive-dimensional irreducible component by the $q$ values of a nonconstant coordinate and induct on dimension. Sum over the compressions to get (3).

Apply (3) with $q=p$ to the coefficients of (1) restricted to the columns of a variable matrix of $r$ vectors. Include the coefficients of the input quadrics as additional geometric parameters, and include one constant column in the linear system on free coefficients, fixing its variable to one. Thus $m_0=O(s^2)$, $B=O_P(1)$, $N$ is polynomial in $s$, and we can use $R_0=\lfloor\gamma s^3\rfloor$. Dividing (3) by $p^{N-1}$ bounds the fraction of bad choices by
$$
            \exp\big(O(s^2\log s)\big)\ p^{1+O(s^2)-\lfloor\gamma s^3\rfloor}.
$$
It tends to zero. One choice over the prime field therefore excludes every remaining geometric plane simultaneously for all coefficients. Emptiness of this geometric incidence is preserved under field extension, since a nonempty constructible incidence of finite type over $\mathbb F_p$ has a point over its algebraic closure.

## 6. Equality of schemes

It remains to prevent extra infinitesimal directions and thickening. Work over the coefficient base of the theorem, locally at a closed geometric point of the prescribed family, with maximal ideal $\mathfrak m$ in the Grassmannian chart. Write $J$ for the ideal of that family and $J_F\subset J$ for the ideal of the restriction of $F$. Take coordinates $C,v$ on the moving plane, using one pivot row of $U$ as $v$, and write its graph as
$$
              U=w(v)+T_0(C),\qquad z=\alpha(C)+\beta(v).
$$
Here $w$ has pivot row $v$, $T_0$ has zero pivot row, and $w$ reduces to $w_0(v)=u\otimes v$ at the point. The entries of $\alpha,\beta,T_0$ and the coefficients of $Q_i(w(v))$ generate $J$ by Section 1. We show their classes vanish in $J/(J_F+\mathfrak m J)$, a vector space over the residue field.

In bidegree $(P+1,0)$ in $C,v$, the equation modulo $\mathfrak m J$ is
$$
                   \sum_\ell f_\ell(C)\alpha_\ell(C)=0 .
$$
There are no linear syzygies on a regular sequence of degree $P\ge2$, by exactness of its Koszul complex. Thus $\alpha$ vanishes in the quotient. In bidegree $(P,1)$ we have
$$
       \sum_\ell f_\ell(C)\beta_\ell(v)
       +\sum_{i\in I} C_i^{P-1}\,dQ_i(w_0(v))\,T_0(C)=0 .          \tag{4}
$$
The $Q_i$ in the differential are specialized to the point. Setting $C_i=0$ for $i\in I$ kills the second term, so the first safeguard gives $\beta=0$.

We detail why the remaining term forces $T_0=0$. Apply an arbitrary residue-field linear functional to its classes and view $T_0$ as a linear map to $U/L_u$. Change row basis so that $u$ is the first basis vector. All minors in the new basis are still in the span of the original minors. A vector $x\in U/L_u$ annihilated by $dQ_i(w_0(v))$ for all $i,v$ is zero. Indeed the minors between row one and row $l>1$ give $v_b x_{lc}-v_c x_{lb}$ for all column pairs $b,c$. If $P>2$, the monomials $C_i^{P-1}C_j$ are distinct for ordered pairs, giving the assertion for every column of $T_0$.

For $P=2$ put $q(C)=\sum_{i\in I} C_i Q_i$. Then
$$
                    dq(C)(w_0(v))\,T_0(C)=0 .
$$
Polarizing in $C$ shows that $T_0$ vanishes on $\ker q$ by the common annihilator assertion. Hence $T_0(C)=H(q(C))$ for a linear map $H$ on the span of the quadrics. For every pair $Q,Q'$ in the span,
$$
          dQ(w_0(v))\,H(Q')+dQ'(w_0(v))\,H(Q)=0 .
$$
Take $Q$ a minor between rows one and $l$ in columns $b,c$. For any $m'>1$ and any column $d$, take $Q'$ between rows one and $m'$ in columns $d,f$ with $f\notin\{b,c,d\}$. The coefficient of $v_f$ gives $H(Q)_{m'd}=0$. Thus $H$ kills every such $Q$. Pair these minors against an arbitrary $Q'$ to conclude $H(Q')=0$. Since all linear functionals give zero, $T_0$ vanishes in the asserted quotient in every characteristic.

Finally the remaining coefficients of bidegree $(P-1,2)$ give the individual $Q_i(w(v))$ by the distinct monomials $C_i^{P-1}$. All terms involving $T_0,\alpha,\beta$ have already disappeared. This proves $J=J_F+\mathfrak m J$, and Nakayama gives equality. The argument takes place in the total space over the universal coefficient base, so even nonflat changes of the coefficients are permitted after this equality. Together with Sections 4 and 5 it proves both assertions.

## 7. Consequences and limits

For the chosen embedding of $Z$ the tautological bundle restricts to
$$
               \mathcal O_Z^{\oplus s}\oplus\mathcal O_Z(-1)^{\oplus t},
$$
and the Plücker bundle to $\mathcal O_Z(t)$. Thus the planes have a large common subspace, although it is never specified in defining their parameter scheme. For nonempty $Z$ they are maximal even geometrically. Otherwise a larger plane would contain rank-$r$ subspaces missing some of the common $C$ slots. In particular arbitrary projective singularities occur on the full scheme of maximal-dimensional planes close to the dimension bound. When $Z$ is empty, the theorem simply excludes planes of the specified rank.

Over a finite field the counts of these planes over all finite extensions agree term by term with those of $Z$, and their scheme retains any nilpotent structure invisible to the counts. The result concerns the parameter scheme. It gives no identification of the motives of the ambient hypersurfaces. The small-field proof uses the Frobenius exponent in (1) and does not establish the cubic statement in every odd characteristic.

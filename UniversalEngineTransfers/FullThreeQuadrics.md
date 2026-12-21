# Three quadrics whose full scheme of largest planes is prescribed

**Theorem.** Over an infinite field $k$ every nonempty projective $k$-scheme $X$ is isomorphic to the full Fano scheme of largest geometric linear spaces of the common zero locus of three quadrics. The isomorphism includes nonreduced structures. We make no smoothness assertion here. A separate construction in [Smooth three quadrics](SmoothThreeQuadrics.md) obtains smooth ambient intersection with the prescribed scheme as an open and closed locus.

The proof uses a rectangular shift pencil. A plane of more than a specified dimension forces a polynomial vector in the kernel of the pencil. A single extra quadratic form eliminates the vectors with varying direction, while its restrictions on the constant directions impose the prescribed equations. A further rank estimate excludes nilpotent variations of the projection.

## 1. The forms

Embed $X$ in $\mathbb P(M)$ with defining quadratic forms $f_1,\ldots,f_e$, where $N=\dim M\ge2$. This is possible by a Veronese embedding, as shown in [Smooth cubic universality, Section 1](SmoothCubicUniversality.md). Choose
$$
                         r> 40(N+1)^2+e .
$$
Put $H=M^r$, $K=M^{r-1}$. Write $A_0,A_1:H\to K$ for the projections dropping the last and first rows, respectively, numbered starting at zero. On $H\oplus K^*$ take
$$
                q_0(z,\lambda)=\lambda(A_0z),\qquad
                q_1(z,\lambda)=\lambda(A_1z).
$$
The third quadric is
$$
                Q(z)=\sum_{\ell=1}^e f_\ell(z_{\ell-1})+J(z)
$$
where $J$ is a general linear combination of the two-by-two minors of the matrix of rows $z_i$. Write $B_Q$ for the polar form. For a nonzero $x\in M$ put
$$
 L_x=(kx)^r,\qquad g(t)=(1,t,\ldots,t^{r-1}),\qquad
 g(\infty)=(0,\ldots,0,1).
$$
If $[x]\in X$, the space
$$
              W_x=L_x\oplus \big((kx)^{r-1}\big)^\circ
$$
is common isotropic of vector dimension $d=(r-1)N+1$. Here the circle denotes the annihilator in $K^*$.

## 2. Two exclusions for a general $J$

All dimension arguments may be made over the algebraic closure.

First, for a general $J$ there is no polynomial vector $v(t)$ in $M$ of degree at most $(r-1)N$, with nonconstant projective direction, such that $Q$ vanishes identically on the span of all coefficient vectors of $g(t)\otimes v(t)$. Indeed choose two components $v_a,v_b$ not proportional as polynomials. Polarized minors on the two columns $a,b$ evaluated on the vectors at independent parameters $t,s$ give the polynomials
$$
        (t^i s^j-t^j s^i)
              \big(v_a(t)v_b(s)-v_b(t)v_a(s)\big),\qquad i<j.
$$
They are linearly independent since the second factor is nonzero. Thus the condition for each $v$ imposes at least $\binom r2$ independent affine linear equations on $J$, more than the $N((r-1)N+1)$ parameters of $v$. Incidence dimension proves the exclusion.

Second, for a general $J$ there are no independent $x,w\in M$ and $t\in\mathbb P^1$ with
$$
                    B_Q(L_x,g(t)\otimes w)=0.                           \tag{1}
$$
The contributions of the minors give $Ag(t)$ for arbitrary alternating $r$ by $r$ matrices $A$, since some two-by-two minor of the rows $x,w$ is nonzero. These vectors span a space of dimension $r-1$, by taking a basis with $g(t)$ first. This is more than the $2N+1$ parameters of the triple. Both exclusions hold simultaneously on a nonempty open.

## 3. Classification of geometric planes

Let $W$ be a common isotropic subspace of dimension at least $d$. Write $P$ for its projection to $H$ and $R=A_0P+A_1P$. Then $W\cap K^*\subseteq R^\circ$ by polarization. Hence
$$
               \dim P-\dim R\ge1 .
$$
Also $Q|_P=0$ because the third equation uses only $z$. Over $k(t)$, working if necessary over the algebraic closure of $k$, the pencil $A_1-tA_0:P\to R$ has a nonzero kernel vector polynomial in $t$ of degree at most $\dim R$. In fact select a maximal independent list of columns, choose a nonzero minor on them and express one further column by Cramer's rule, clearing the determinant. The degree is bounded by the rank since the entries are linear. Rank zero allows a constant vector.

The shift equations make this vector $g(t)\otimes v(t)$. Its coefficients lie in $P$. By the first exclusion the direction is constant, so $P$ contains $L_x$ for some $x$. Indeed multiplying the coordinate polynomials $1,t,\ldots,t^{r-1}$ by a common nonzero polynomial preserves their linear independence. The equations of $Q$ on $L_x$ give precisely $[x]\in X$.

In the quotient by $kx$, denote the image of $P$ by $\bar P$ and put $\bar R=A_0\bar P+A_1\bar P$. Since $L_x\subseteq P$, the new difference of dimensions is the old difference minus one, hence nonnegative. If $\bar P\ne0$, a homogeneous shift pencil on $\bar P\to\bar R$ has a nonzero kernel at some projective parameter. For unequal dimensions this is immediate, and for equal positive dimensions the determinant is identically zero or is a homogeneous polynomial of positive degree with a projective root. Lifting the kernel vector and subtracting an element of $L_x$ gives $g(t)\otimes w\in P$ with $w\notin kx$. This contradicts (1). Therefore $P=L_x$, and $W$ has dimension $d$ with $W\cap K^*=\big((kx)^{r-1}\big)^\circ$.

The possible residual graph from $L_x$ to the dual of $(kx)^{r-1}$ vanishes by the two shift equations. This calculation is given next as part of the proof on schemes.

## 4. Graph coordinates

Fix a coordinate on $M$ and write $M=k e_0\oplus M'$ using that coordinate. On the graph chart at a direction $x$ with this coordinate one, use parameters $a\in k^r$, $b\in(M'^*)^{r-1}$. Write a plane as
$$
 z=e_0a+Pa+Db,\qquad
 \lambda=e_0^*(Ca+Rb)+b .
$$
Here $P,D,C,R$ are matrices of the appropriate linear maps with $Pa,Db$ in $(M')^r$ and $Ca,Rb$ in $k^{r-1}$. This chart contains every possible residual graph described at the end of Section 3 when the indicated coordinate of $x$ is nonzero.

The $aa$ coefficients of $q_0,q_1$ force $C=0$. Indeed appending a bottom zero row to $C$ and prepending a top zero row to $C$ must both give alternating matrices. Thus the last and first columns vanish respectively. In indices starting at zero, their skew identities give $C_{ij}=C_{i+1,j-1}$ for $i\le r-3$, $j\ge1$, and the last row vanishes by the shifted identity with the last column. This proves the assertion by iteration.

The mixed coefficients force $Pa=va$ for a single $v\in M'$ and $(Rb)_i=-b_i(v)$. In fact $q_0$ identifies the first $r-1$ rows of $P$ with the negative transpose of $R$ followed by a zero last column. The equation $q_1$ identifies its last $r-1$ rows with the same matrix preceded by a zero first column. Constancy along diagonals and the two zero boundaries give the claim. Put $x=e_0+v$.

Finally the $bb$ equations make the first and last $r-1$ block rows of $D$ alternating matrices, viewed as maps from $(M'^*)^{r-1}$ into $(M')^{r-1}$. In particular $D_{i+1,j}=D_{i,j+1}$ for $0\le i\le r-2$, $0\le j\le r-3$, by applying the two skew identities. Thus $D$ is block Hankel, meaning its blocks depend only on $i+j$.

## 5. Excluding all residual Hankel directions

We show that for general $J$, uniformly for all $x=e_0+v$, the mixed coefficients of $Q$ force $D=0$ by linear equations of full column rank on the Hankel space. Applying the blocks of $D$ to any fixed member of $M'^*$ gives a sequence
$$
            w_0,\ldots,w_{2r-3}\in M'
$$
whose windows $(w_j,\ldots,w_{j+r-1})$, $0\le j\le r-2$, are annihilated by the map $B_Q(L_x,-)$. We show there is no such nonzero sequence. Let $p$ be the dimension of the span of the windows.

The dimension of possible sequences of window rank $p$ is at most $4p(N-1)$. For each scalar component the $r$ by $r-1$ Hankel matrix has rank at most $p$. If $p=r-1$ the bound follows from the length. Otherwise its first $p+1$ columns are dependent. For a specified projective dependence vector the resulting $r$ scalar equations on the initial $r+p$ entries are independent, since the shifts of a nonzero polynomial are independent. This gives at most $2p$ parameters including the dependence. The last $p+1$ columns give the same bound on a terminal segment, and the segments cover the sequence. Taking all components gives the estimate.

For a fixed $x$ the minors supply arbitrary independent alternating matrices $A_1,\ldots,A_{N-1}$ in the map on $(M')^r$ given by
$$
                   (w^{(1)},\ldots,w^{(N-1)})\mapsto
                           \sum_j A_j w^{(j)} .
$$
Indeed the minors involving the normalized coordinate give exactly these independent coefficients upon polarization against $L_x$. On a fixed $p$-space of windows, vanishing of the total map including the fixed part imposes at least
$$
                         rp-p(p+1)/2
$$
independent conditions. To see this choose a basis by successive component projections, with $p_j$ basis vectors having their first nonzero component at $j$ and independent entries there. Process the groups in reverse order. At step $j$ the new alternating matrix is specified on $p_j$ independent vectors, imposing $rp_j-p_j(p_j+1)/2$ conditions, by taking them as the first basis vectors. The sum is at least the displayed bound.

As $1\le p\le r-1$, this codimension is at least $rp/2$, greater than $4p(N-1)+N-1$. Incidence dimension therefore excludes all such sequences even while varying $x$. Impose these finitely many nonempty open conditions for every coordinate chart simultaneously with Section 2.

It follows that near each geometric plane an appropriate maximal minor of the linear system on Hankel entries is invertible. Thus $D=0$ in the actual local coordinate ring, with no reduction of that ring. The remaining $aa$ equations from $Q$ are precisely $f_\ell(x)=0$, since all minors vanish identically on rows proportional to $x$. They suffice for all the equations.

We have shown that the maps $[x]\mapsto W_x$ identify each projective chart of $X$ with the corresponding plane chart. The charts cover by Section 3 and agree by construction. The required general $J$ can be taken over the infinite field $k$. This proves the theorem. $\square$

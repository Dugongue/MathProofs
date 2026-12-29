# The entire plane scheme with an independent comparison

Fix $p$ and a field $k$ of characteristic $p$. First take $P=p$. We give the argument for any fixed $P\ge2$ divisible by $p$, using a degree $P+1$ polynomial $J$ in $b$ variables. For the comparison theorem $b$ is a label count, and at $P=p$ we use $J=P_T\circ\mu$ from [the comparison and counting argument](transport.md). The plane and smoothness assertions hold with arbitrary coefficients of $J$.

**Theorem.** Given a projective $k$-scheme $Z$, for every sufficiently large $r$ there is a smooth Fano hypersurface $X_J$ of degree $P+1$ with
$$
             F_{r-1}(X_J)\simeq Z,\qquad
             \dim(\text{ambient vector space})=2r+(n-2)t .
$$
Here $n,t$ depend on a quadratic presentation of $Z$ alone. The threshold for $r$ can depend on $b,P$. For fixed formats one choice of auxiliary coefficients over $\mathbb F_p$ works simultaneously over the entire coefficient space of both the quadrics and $J$. The scheme identity commutes with arbitrary base change. A rank $r$ plane means a projective $(r-1)$-plane. Plane containment throughout means vanishing as a polynomial.

## 1. The ordinary coordinates

We recall the relevant construction and bounds from [the earlier plane theorem, Sections 1–6](../PlanesOnSmoothHypersurfacesOverFiniteAndOrderedFields/matrix.md). Here we give the changes and include the dimension and local checks. An arbitrary projective scheme admits a quadratic presentation after Veronese reembedding. Take the Veronese degree at least the largest generator degree and multiply the equations to twice that degree by all complementary monomials. On each chart one multiplier is a unit, and the quadratic exchanges give the Veronese relations.

Pad to $n$ even, $n\ge4$, with the scheme in the first half, imposing all products of any extra coordinate with all coordinates. Take $t>8n^2$, $U=k^n\otimes k^t$ of dimension $M$, $L_u=u\otimes k^t$. On the matrix of $U$ take the list $\mathcal Q$ of all two-row two-column minors and the forms obtained from each equation $\sum c_{ij}u_i u_j$ by replacing $u_i u_j$ by $U_{ia}U_{jb}$ for every column pair $a,b$, with a fixed ordered expression for each equation. Pair corresponding entries $l,m$ of the two halves of the rows and put $R(U)=\sum(l^P m+m^P l)$. It vanishes on the prescribed $L_u$ and its gradient permutes the $P$-th powers.

For $T\subset U$ of dimension $t'\ge t$ over an algebraically closed field put $b_T=\dim\langle\mathcal Q|_T\rangle$. Then $b_T\ge t'-t$, with equality only for $t'=t$, $T=L_u$ on $Z$. Indeed for $t'>t$ one row has rank $v\ge t'/n$ and on its kernel another has rank $w\ge(t'-v)/(n-1)$. The polars of the minors detect their wedge products, of span dimension $vw-\binom{l+1}2$ for intersection dimension $l$, by extending bases. This is at least $vw/4>t'-t$ since $v\le t$ and $t>8n^2$. For $t'=t$, a linear space of rank-at-most-one matrices has a common left or right factor by adding pairs. The latter allows dimension at most $n$. The remaining quadrics give exactly $Z$. Scheme-theoretically, in a pivot row chart with that row $v$ and another row $Av$, the coefficients of $v\wedge Av$ force $A$ scalar. The lifted quadrics then impose precisely the original ideal.

Choose $s$ large, $h=\lfloor s/10\rfloor$, $a=s-h$, and two ordinary blocks $C,z$ of length $s$. The first and last $h$ positions are initial and tail. Assign $\mathcal Q$ to distinct middle positions $I$. Set
$$
\begin{split}
 f_\ell&= C_\ell^P+G_\ell(C),\qquad G_\ell=0\ (\ell\le h),\quad
 G_\ell\in(C_i:i\le a,\ i<\ell),\\
 F_0&=R(U)+\sum z_\ell f_\ell(C)
 +\sum_{j=1}^h(C_{a+j}+z_{a+j})z_j^P
 +\sum_{i=1}^a C_i z_{i+h}^P+\sum_{i\in I} C_i^{P-1}Q_i(U).
\end{split}
$$

Use the two safeguards of Section 3 of the earlier plane theorem. First, $f_\ell$ are linearly independent modulo $(C_i:i\in I)$, by excluding pure powers in $G$ and reserving distinct initial monomials $C_d^{P-1} C_e$, $d\ne e$, for the slots in $I$. Second, no combination with any noninitial coefficient nonzero vanishes on a linear space of codimension below $s/10^6$.

For clarity, the second safeguard uses disjoint initial lists $L_i,N_i,K_i$ of length $m=\lfloor h/8\rfloor$. The terms using both $L,N$ in $\sum\lambda_\ell G_\ell$ are exactly
$$
                     \sum E_{ij}(\lambda)L_i N_j K_i^{P-2}.
$$
Put the noninitial coefficients in batches of size at most 500, one per diagonal of length at least $m/2$, repeating the batch cyclically. The largest nonzero diagonal gives a triangular minor of size at least $\lfloor m/1000\rfloor$. The mixed Hessian at a general point of a codimension $q$ space loses at most $q$ rows to zero $K_i$. Vanishing on that space bounds full Hessian rank by $2q$, proving the safeguard. Outside these prescriptions allow all distinct monomials $C_i C_j C_k^{P-2}$ with $i\le a$, $i<\ell$, $j,k$ outside $L,N$ for $\ell>h$, subject to the exclusions above. Unspecified coefficients are zero. [Additional reservations](transport.md) will remove only $O(s^2)$ free coefficients for fixed formats.

## 2. Four additional blocks

Take $V=(k^b)^3$ of dimension $m_1=3b$. Use four copies $A,B,y,x$ of $V$, with subscripts $1,2,3$ indicating their rows. The superscript $[P]$ denotes coordinate powers. Choose distinct middle coordinates $D_{ij}$ for $1\le i,j\le3$, $D_*,D_0,D_1$ outside $I$. Define $H$ by
$$
 x\cdot H(A,C)=\sum_{ij} D_{ij}^{P-1}x_i\cdot A_j
             +D_*^{P-2}\sum_l x_{1l} A_{2l}A_{3l}.
$$
Our equation is
$$
\begin{split}
 F_J={}& F_0+y\cdot A^{[P]}+x\cdot B^{[P]}+
 y^{[P]}\cdot B + x^{[P]}\cdot A + x\cdot H(A,C)\\
 &+D_0^{P-1}\sum_l y_{1l}^2+D_1^{P-1}\sum_{l<j} y_{1l}y_{1j}
             +J(y_2)-J(x_2).
\end{split}                                                    \tag{1}
$$
We may also omit $-J(x_2)$, as in [the higher degree construction](degrees.md).

Set $r=s+t+2m_1$. The prescribed planes are $C\oplus A\oplus B\oplus L_u$, with $z=y=x=0$. This is a closed family by the pivot row description. The ambient dimension count follows directly.

At a common zero of all partials, the first $a$ ordinary $z$ derivatives force the first $a$ coordinates of $C$ to vanish by triangularity. Tail $C$ derivatives force the initial $z$ entries to vanish, then tail $z$ derivatives give the remaining $C=0$. Derivatives in $B$ force $y=0$, those in $y$ give $A=0$, and those in $A$ give $x=0$ since $H$ has zero $A$ derivative at $A=C=0$. The $x$ derivatives now force $B=0$. Finally the $U$ and remaining $C$ derivatives give $U=z=0$. This proves relative smoothness. Geometric integrality follows by projective intersection, and adjunction gives the Fano property for large $s$.

## 3. Large ordinary projection

We detail why the free choices still work. Work over an algebraic closure. On a putative plane $\Pi$ write $j_z=\dim\operatorname{pr}_z\Pi$. Suppose $j_z\ge\delta s$, $\delta=10^{-7}$. Write $c_i$ for the rank of $C_{\le i}$ there, $d_i$ for that of $z_{>i}$. Put $M'=M+4m_1$, $\epsilon=\delta/10$.

Impose $U=A=B=y=x=0$, $C_{\le a}=0$. Besides the $s-2h$ free middle $z$ slots, the equation on $L'=C_{\rm tail},N'=z_{\rm tail},K'=z_{\le h}$ is
$$
                ((L')^{[P]}+(K')^{[P]})\cdot N'+L'\cdot(K')^{[P]}=0 .
$$
Any linear space in these three blocks has dimension at most $3h/2$. If its projection to $L',K'$ has dimension $w$ and pure $N'$ kernel dimension $b'$, the vector of sums of powers annihilates that kernel. Its zero locus on the projection has dimension at least $w-h+b'$. It is a finite union of intersections with graphs $L'_i=\zeta_i K'_i$, $\zeta_i^P=-1$. Each intersection lies on $\sum\zeta_i(K'_i)^{P+1}=0$ by lifting. The diagonal hypersurface is smooth, hence its linear subspaces have vector dimension at most $h/2$ by the normal derivative bound. Thus $c_a\ge h/2-M'$.

Choose the first $i$ with $c_i\ge\epsilon s$, so $i\le a$. If $d_{\max(i,h)}<\epsilon s$, impose afresh $U=A=B=y=x=0$, $C_{\le i}=0$, $z_{>\max(i,h)}=0$. The loss is at most $L_0=M'+2\epsilon s+1$. For $i\le h$ the remaining equation is $\sum_{l\le h}(C_l^P z_l+C_{a+l}z_l^P)=0$. If the remaining $z$ projection has dimension $d\ge j_z-L_0$, its pure $C$ kernel has dimension at most $s-2d$ by pairing in bidegrees $(P,1),(1,P)$. The crossed derivative term vanishes since $p\mid P$. Here and below the coordinate power map is finite and surjective, so inverse images preserve codimension and the span of the powers of any linear space has at least its dimension. This contradicts $r-L_0\le s-d$. For $i>h$ the equation reduces to $\sum_{l\le h}C_{a+l} z_l^P=0$. For rank $d$ of the initial $z$ projection its kernel projects to $C$ with dimension at most $s-i-d$, with at most $i-h$ further $z$ slots. This gives dimension at most $s-h$, again impossible.

Thus the restrictions to the plane of $C_{\le i}, z_{>\max(i,h)}$ and $C$ outside $L,N$ have ranks at least $\epsilon s,\epsilon s,h/2-M'-2m$. Products of one from each have span dimension at least the product of these bounds divided by six, by leading monomials in bases with distinct leading variables. Multiply by the $(P-2)$-nd power of a fixed nonzero form from the third coordinate list. These terms are all available except $O(s^2)$ exclusions. So the restriction system on free coefficients has rank at least $\gamma s^3$ for some $\gamma>0$.

We use the geometric incidence bound [Section 5 of the earlier proof](../PlanesOnSmoothHypersurfacesOverFiniteAndOrderedFields/matrix.md). For a polynomial matrix with $N$ columns, degree bound $D$, $m_0$ parameters, the number of $\mathbb F_p$ vectors killed at some geometric parameter of rank at least $R$ is bounded by
$$
 (m_0+1)\binom{m_0+N-R}{m_0}(DR)^{m_0}p^{m_0+N-R}.
$$
The bound uses $m_0+1$ general rank-$R$ compressions, Cramer's rule and the degree of a Segre–Veronese image. Apply it adjoining the constant column and requiring the corresponding last coefficient one. Frames and both coefficient lists give $m_0=O(s^2)$ parameters and bounded degree. With $R=\lfloor\gamma s^3\rfloor$, $N$ polynomial in $s$, the fraction of bad tuples is at most $\exp(O(s^2\log s))p^{1+O(s^2)-R}<1$. Hence a single choice over the prime field excludes every such geometric plane for the whole coefficient base.

## 4. The remaining planes

Write $C'=C\oplus A\oplus B$, $W=\operatorname{pr}_{z,y,x}\Pi$, $j=\dim W$, $K_0=\Pi\cap C'$, $T=\operatorname{pr}_U(\Pi\cap\{z=y=x=0\})$. If $t'=\dim T$, the codimension of $K_0$ in $C'$ is $j+t'-t$. The coefficient of $\tau$ in $F_J(c+\tau v)$ with $c\in K_0$, $v\in\Pi$ yields the $j$ combinations specified by $W$ of
$$
                   f(C),\quad A^{[P]},\quad B^{[P]}+H(A,C).
$$
This is a homogeneous system of parameters by triangularity, hence a regular sequence. Any $j$ independent combinations have height $j$, so $t'\ge t$. When $j_z<\delta s$, intersecting $K_0$ with $A=B=0$ gives codimension at most $j_z+2m_1+M$ in $C$. The second safeguard forces ordinary $z$ support into the initial block.

The $j$ conditions then use no tail or $I$ coordinates. For $v$ with $z=y=x=0$, the coefficient of $\tau^2$ adds $b_T$ independent combinations of $C_i^{P-1}$, $i\in I$, of height $b_T$. For arbitrary $v$ the coefficient of $\tau^P$ has tail part $\sum_l c_{a+l}z_l(v)^P$ with no other tail terms. This yields at least $j_z$ independent linear conditions in the tail. Eliminate these first. Thus
$$
                      j+t'-t\ge j+b_T+j_z .
$$
Even for $P=2$ the two uses of the same coefficient are independent by their tail projections. It follows that $j_z=0$, $t'=t$, $T=L_u$ at a point of $Z$, and $K_0$ has codimension exactly $j$.

We must still rule out $y,x$ projections. Let $Y=\{y:(y,0)\in W\}$, $X=\operatorname{pr}_x W$, so $j=\dim Y+\dim X$. Put $L'=\operatorname{pr}_A K_0$ and $M_B=K_0\cap B$. The linear coefficient gives
$$
       (L')^{[P]}\subseteq Y^\perp,\qquad M_B^{[P]}\subseteq X^\perp .
$$
The two dimension upper bounds sum to $2m_1-j$. Equality of the codimension of $K_0$ with $j$ forces equality in both bounds and surjection $K_0\to C\oplus L'$. In particular $Y=\langle(L')^{[P]}\rangle^\perp$.

Choose a linear section to express $B$ on this projection. For each $(y,x)\in W$, the term $x\cdot H(A,C)$ must be a $p$-th power there, since the other terms are. In the independent $D_{ij}$ slots the exponent $P-1$ is prime to $p$. Consequently each $x_i$ annihilates each $A_j$ on $L'$. All matrix units on the three copies therefore send $X$ into $(L')^\perp$. In particular $\dim X\le\dim Y$. On the other hand use a pure $B$ vector in $K_0$ and take the coefficient of $\tau^P$. This pairs it with $y(v)^{[P]}$ alone, so
$$
           \dim Y\le\dim\operatorname{pr}_y W\le\operatorname{codim}_B M_B=\dim X .
$$
Thus $W=Y\oplus X$, $X=(L')^\perp$ is stable under all matrix units and $L'=R_0^3$ for some $R_0\subseteq k^b$ over the geometric field.

The term using $A_2,A_3$ in $H$ must also be a $p$-th power on this projection. Its bidegree $(1,1)$ forces it to vanish, even at $P=2$. Hence $R_0$ is closed under coordinatewise multiplication. Over an infinite algebraically closed field such a subspace is spanned by indicators of disjoint blocks. Indeed group the nonzero equal evaluation functionals and choose one vector separating them and zero. Interpolation by polynomials with zero constant term gives the indicators. It follows that $Y=(R_0^\perp)^3$.

For any $y\in Y$ lift $(y,0)$ to $v\in\Pi$. In $K_0$ take $A=B=0$ with only $D_0,D_1$ free. Indeed the projection to $B$ of $K_0\cap\{A=0\}$ contains $M_B$ and its coordinate powers annihilate $X$. The dimension bound forces equality, so we may subtract the $B$ coordinate of any lift.

The coefficient of $\tau^2$ now gives $\sum y_{1l}^2=\sum_{l<j} y_{1l}y_{1j}=0$. A missing coordinate of the block system supplies $e_i$ in $R_0^\perp$, contradicting the first test. A nonsingleton block supplies $e_i-e_j$, contradicting the second. Thus $j=0$ and the planes are precisely $C'\oplus L_u$.

## 5. Equality of schemes

In a pivot row chart write $U=w(v)+T_0(C')$, $(z,y,x)=\alpha(C')+\beta(v)$. The pivot row of $w$ is $v$ and that of $T_0$ is zero. Work in the ambient local ring at a prescribed geometric point, with maximal ideal $\mathfrak m$. The desired ideal $J_0$ is generated by the entries of $T_0,\alpha,\beta$ and the coefficients of $Q_i(w(v))$. The restriction ideal $J_F$ lies in $J_0$. Work in $J_0/(J_F+\mathfrak m J_0)$.

In bidegree $(P+1,0)$ for $(C',v)$ only the dot product of $\alpha$ with the displayed regular sequence survives. No linear syzygy is possible by Koszul exactness, so $\alpha=0$ in this quotient. In bidegree $(P,1)$ one gets the analogous dot product with $\beta$ plus
$$
             \sum_{i\in I} C_i^{P-1} dQ_i(w_0(v))T_0(C'),
                  \qquad w_0(v)=u\otimes v .
$$
Setting $C_I=0$ proves $\beta=0$, by the first safeguard and the separate pure $A,B$ powers. Terms involving two moving normal factors vanish modulo $\mathfrak m J_0$.

For completeness, the remaining differentials jointly separate $U/L_u$ by the minors $v_b l_c-v_c l_b$ with any other row $l$ after a row change making $u$ first. For $P>2$ the monomials $C_i^{P-1}C'_j$ distinguish all ordered pairs, proving $T_0=0$. For $P=2$, apply any residue linear functional to the coefficient quotient and view $T_0$ modulo $L_u$. Put $q(C')=\sum C_i Q_i$. Polarizing $dq(C')(w_0) T_0(C')=0$ shows $T_0$ vanishes on $\ker q$, hence factors as $H_0 q$. For any two quadrics in the span,
$$
             dQ(w_0) H_0(Q')+dQ'(w_0)H_0(Q)=0.
$$
Take $Q$ a pivot-row minor in columns $b,c$ and $Q'$ a pivot-row minor with any other row and columns $d,f$, $f$ outside $b,c,d$. Comparing $v_f$ kills the indicated entry in column $d$ of $H_0(Q)$. Thus all these minors map to zero. Pair them with arbitrary $Q'$ to conclude $H_0=0$. The zero pivot row recovers $T_0$ itself. Finally bidegree $(P-1,2)$ gives all coefficients of $Q_i(w(v))$ separately. Nakayama gives $J_F=J_0$. This computation is in the total local ring over the coefficient base. Together with geometric exclusion it proves the claimed relative scheme identity.

# Every nonempty projective scheme as the full scheme of largest planes on a smooth intersection of three quadrics

**Theorem.** Over any infinite field $k$, every nonempty projective $k$-scheme $X$ is isomorphic over $k$ to the full Fano scheme of largest geometric linear spaces on a smooth complete intersection of three quadrics. One can take all three quadrics individually smooth.

We use the explicit pencil and proof of [Three quadrics whose full scheme of largest planes is prescribed](FullThreeQuadrics.md). The central problem is to smooth the ambient intersection without changing any of the equations of the plane scheme. Two different estimates are needed. One excludes new planes away from the original space. The other excludes infinitesimal directions off that space along the required family.

## 1. The setup

Use the presentation of $X$ by $e$ quadrics on $M$ with $N=\dim M\ge2$. Choose $\ell$ equal to $3N+2$ or $3N+3$ so that $N+\ell$ is even. Choose an integer
$$
                     r>10^4(N+\ell+e+1)^4 .
$$
Write $H=M^r$, $K=M^{r-1}$, $y=(r-1)N$, $V=H\oplus K^*$, $d=y+1$. Write $A_0,A_1:H\to K$ for dropping the last and first rows. As proved in the linked note, for general $J$ in the span of the matrix minors the quadrics
$$
        \lambda(A_0 z),\qquad\lambda(A_1 z),\qquad Q(z)
$$
have common $d$-plane scheme exactly $X$, where $Q$ is the sum of the prescribed equations on separate rows plus $J$. The planes have the form
$$
              W_x=(kx)^r\oplus((kx)^{r-1})^\circ
$$
for $[x]\in X$. In what follows we impose further open conditions on the same $J$.

For a scalar $(r-1)$ by $r$ matrix $B$, change the third form to
$$
                   Q(z)+\lambda((B\otimes1_M)z).
$$
All $W_x$ remain, scheme-theoretically. We will subsequently extend the three forms to $V\oplus C$, $\dim C=\ell$, by general terms involving at least one new coordinate.

## 2. Counting parameters of smaller planes before changing the third form

All dimension estimates are geometric. For $1\le t\le\ell$ let $w=d-t$. We claim that for general $J$ the dimension of the $w$-plane scheme in $V$ at $B=0$ is at most
$$
      (t-1)y + (r+N)(N+t)+ 8N^2.                                    \tag{1}
$$
Only dimensions of underlying spaces matter in this estimate.

Let such a plane project to $P\subseteq H$ of dimension $p$. Write $R=A_0P+A_1P$, $q=\dim R$, $\delta=p-q$. The intersection with $K^*$ has dimension $w-p$ and lies in $R^\circ$. Hence $\delta\ge1-t$ and $\delta\le N$ by the kernel dimension of $A_0$.

### The pair of projections

The family of pairs $P,R$ with these dimensions and $A_iP\subseteq R$ has dimension at most
$$
 p(rN-p)+q(y-q)-2p(y-q)=pN-\delta y-\delta^2 .
$$
For arbitrary two linear maps the incidence over the two Grassmannians imposes $2p(y-q)$ independent linear conditions on the maps, giving this bound for a general pair. The shift pair belongs to the open orbit of changes of bases. Indeed a commuting pair of endomorphisms $U,V'$ with $A_i U=V'A_i$ for both $i$ consists exactly of a repeated common $N$ by $N$ block on the diagonal. This follows by comparing the first and last block rows as in the graph calculation in the linked note. The stabilizer therefore has dimension $N^2$, and subtraction from $(rN)^2+y^2$ gives the full dimension $2rNy$ of the affine space of pairs. The orbit is dense and contains an open, proving the claim.

### The lifts

The choices for the intersection with $K^*$ have dimension $(w-p)(t-1+\delta)$. Fix this intersection $D$. The lift is a linear map $P\to K^*/D$. The first two quadrics give a linear system with $p(p+1)$ scalar equations on the lift. Denote by $h(P)$ the dimension of the dependence space among these equations. The dimension of the allowed lifts is therefore
$$
                   p(p+t-1)-p(p+1)+h(P).
$$
The third equation imposes at least $\rho(P)$ conditions on $J$, where $\rho(P)$ is the dimension of the restrictions to $P$ of the span of all two-by-two minors. Indeed this equation is just $Q|_P=0$. Stratify by the finitely many possible ranks, form the incidence also in $J$ and use the dimension bound for its general fiber. Combining the three expressions gives at most
$$
       (t-1)y+p(N-1-\delta)+h(P)-\rho(P),
                                                                        \tag{2}
$$
where we have discarded the nonpositive term $-\delta^2-(t-1)(t-1+\delta)$.

### The dependence estimate

The dependence space is the space of pairs of symmetric tensors $S_0,S_1\in P\otimes P$ satisfying
$$
                 S_0 A_0^{\mathsf T}+S_1 A_1^{\mathsf T}=0.             \tag{3}
$$
Here a symmetric tensor is a symmetric matrix, the dual of a quadratic coefficient vector, with each off-diagonal coefficient counted once. Indeed pairing the equations $\phi(z)(A_i z)=0$ with these matrices and varying the lift $\phi$ gives (3), since the $A_iP$ lie in $D^\circ$. This argument works also in characteristic two.

Degenerate $P$ to a coordinate subspace by row and column scalings, with row weights an arithmetic progression and column weights chosen to make all sums distinct. Echelon form as in [the matrix dimension argument](SmoothCubicUniversality.md) gives the coordinate limit. Along the nonzero scales the dimension in (3) is constant, since $A_0,A_1$ intertwine the scalings with the same scaling on $K$ up to separate nonzero scalar multiples. Thus $h(P)$ can only increase at the limit and $\rho(P)$ can only decrease.

Suppose the selected positions number $n_i$ in column $i$, $\sum_i n_i=p$. The block identity in (3) says $(S_0)_{ab}=-(S_1)_{a,b+1}$ for $0\le b\le r-2$. Symmetry implies both matrices are constant on block anti-diagonals and the two lists overlap with a one-step offset. More explicitly, write $(S_1)_{ab}=L_{a+b}$ and $(S_0)_{ab}=-L_{a+b+1}$. All blocks $L_j$ are symmetric. For any pair of columns $i,i'$ each entry $(L_j)_{ii'}$ appears on either the first or last block column of these two matrices. Reading the first block column of $S_1$ and the last of $S_0$ accounts for every $j$ exactly once. It has at most $2\min(n_i,n_{i'})$ possible nonzero positions, by symmetry and the row support condition. Hence
$$
 h(P)\le2p+2\sum_{i<i'}\min(n_i,n_{i'}).
$$
For two columns with counts $a\le b$ at least $a(b-1)/2$ different rectangles have a diagonal present. Their restricted minors are independent by disjoint monomial supports. When $b\ge9$ half this bound absorbs $2a$. For smaller $b$ we lose at most $16$ per pair. Therefore
$$
        h(P)-\rho(P)\le 2p+8N^2-\rho(P)/2 .
$$
Also $\rho(P)\ge p(p-r-N)/4$, since each selected entry has at least $p-r-N$ possible partners in different rows and columns and each rectangle is counted at most four times.

Substituting into (2) and using $\delta\ge1-t$ proves (1) for $p\le r+N$. For $p>r+N$ the subtraction $p(p-r-N)/8$ more than offsets the increase $(p-r-N)(N+t)$ by the choice of $r$. This completes (1).

## 3. Preserving the scheme in the normal directions

We show there are cross terms between $V$ and $C$ for which at $B=0$ the only first-order deformations of $W_x$ in the enlarged space have zero $C$-component, uniformly in $x$. We will then pass to a general extension.

Use the chart of the earlier graph calculation. Normalize $x$ to have first coordinate one in a chosen chart and write $M=kx\oplus M'$. Vectors of $W_x$ are $(x a,\beta)$, with $a\in k^r$, $\beta\in((M')^*)^{r-1}$ regarded as covectors killing $x$. Modulo the plane, a first-order variation in the enlarged space has components
$$
 \Delta z=Pa+D\beta,\qquad
 \Delta\lambda=e_0^*(Ca+R\beta),\qquad
 \Delta c=Za+Z'\beta .
$$
Here $e_0^*$ is the normalizing coordinate, and in this display $C$ in $Ca$ denotes a matrix, unrelated to the space of new coordinates. The rows of $\Delta z$ lie in $M'$.

Choose the first added cross term to be $\langle L(z),c\rangle$ with values of $L$ in the dual of the new space such that $L(x a)$ has rank $\ell$ in $a$ for every $x$. For each output coordinate use a separate set of $N$ rows and sum the corresponding $N$ coordinate entries. Every nonzero $x$ then suffices. Make the second cross term zero. Use $\langle G(\lambda),c\rangle$ for the third, with $G$ supported on a middle interval of $2\ell$ row slots among the $r-1$ covector rows. For each output coordinate sum evaluations on two independent fixed vectors of $M$ using its own two slots. Restriction of $G$ to the $\beta$ space has full rank $\ell$ for every $x$, since at least one of those vectors is outside $kx$.

The $\beta\beta$ coefficients of the first two linearized equations give the same block Hankel property for $D$ as in the linked note. The $\beta\beta$ coefficients of the third say
$$
                         \langle G\beta,Z'\beta\rangle=0 .
$$
Surjectivity gives $Z'=U G$ with $U$ alternating. Indeed polarization against vectors in $\ker G$ shows $Z'$ vanishes there, and the resulting square form is alternating. In particular there are at most $\ell^2$ free scalar parameters here.

The mixed coefficients of the third equation read
$$
              B_Q(x a,D\beta)+\langle G\beta,Za\rangle=0.               \tag{4}
$$
For $\beta$ supported before or after the middle interval, only the first term occurs. Each of the two runs has length at least $r/3$. The Hankel exclusion in Section 5 of [Full three quadrics](FullThreeQuadrics.md) applies equally to these shorter runs. Here are the details for the change in length. A sequence with $s$ consecutive windows of length $r$, $r/3\le s\le r-1$, has length $r+s-1$. If the window span has dimension $p<s$, then in each scalar component the first $p+1$ columns of its Hankel matrix are dependent, and likewise the last $p+1$. The two end segments of length $r+p$ cover the sequence and their parameter dimensions are at most $2p$ each by the same recurrence argument. If $p=s$ the entire length is at most $4p$. Thus the dimension bound $4p(N-1)$ persists. The alternating matrix restriction bound $rp-p(p+1)/2$ depends only on the span of the windows, so still excludes every nonzero sequence generically, uniformly in $x$. The two end segments of the full sequence overlap, hence $D=0$. Surjectivity in (4) now gives $Z=0$.

With these conclusions the $aa$ equations of the first two forms force the matrix $C$ to be zero, as in the original chart. The mixed equations of those forms are a linear system for $P,R$ with right side depending on $Z'$ and $x$, independent of $J$. Its homogeneous solutions have $Pa=v a$ for a single $v\in M'$ and the corresponding negative dual $R$, by the shift calculation. Therefore for fixed $x$ all candidate matrices $P$ vary in dimension at most $\ell^2+N-1$.

Among the $aa$ equations of the third form discard the first $e$ square coefficients, retaining all others from
$$
                            B_Q(x a,Pa)=0 .
$$
For a candidate $P$ not of the form $v a$, one component on $M'$ is a nonscalar $r$ by $r$ matrix $D_0$. Varying the minors using the normalizing coordinate and that component gives all polynomials $a^{\mathsf T} A D_0 a$ with $A$ alternating. Their span has dimension at least $r-1$. Indeed in the dual calculation take $a_0$ with $a_0,D_0a_0$ independent. The vectors $a_0\wedge D_0 b+b\wedge D_0a_0$ span at least $r-2$ dimensions modulo $a_0\wedge k^r$, and $a_0\wedge D_0a_0$ adds another dimension. These are the polarized evaluations and the ordinary evaluation, respectively. Discarding $e$ coefficients lowers this rank by at most $e$. Incidence dimension, including variation of $x$, excludes all nonscalar candidates for general $J$. Thus $Pa=v a$. The second mixed shift equation then determines $R$ uniquely as the negative dual, since the second shift on the scalar rows is onto. The first mixed equation reduces to $\langle L(xa),Z'\beta\rangle=0$. Our choice of $L$ forces $Z'=0$. This proves the claimed tangent condition.

### From the tangent calculation to actual equations

There is a reason for discarding precisely those square coefficients. On each of the graph charts, consider the family of all $W_x$ with the chosen normalizing coordinate one, allowing $x$ to vary in the entire chart of $\mathbb P(M)$. The graph coordinates of this family are affine linear in $x$: the row maps are scalar copies of the displacement of $x$, and the covector correction is its negative dual. In particular this family is a smooth linear locus. All the equations used in the tangent calculation vanish identically on this larger locus, even after changing $B$ and all the extension parameters. Indeed the three shifted pairings vanish, all minors vanish, and the displayed equations $f_i(x)$ occur only in the discarded square coefficients.

The calculation proves that the selected equations have injective Jacobian on the directions normal to this larger locus, including at every point of $X$. Locally invert a maximal minor. Writing the equations as a polynomial matrix times the column of linear coordinates transverse to the locus, its value along the locus is precisely this Jacobian. Hence the selected equations set all transverse coordinates to zero scheme-theoretically. The remaining equations are then exactly the $f_i(x)$. This also avoids any constancy assumption on the tangent dimension of $X$.

Over $X$ the discarded coefficients are intrinsic. They span the subbundle of squares of the separate scalar row coordinates on $(kx)^r$, extended by zero on the covector summand of $W_x$. The three forms vanish at $W_x$ over $X$, so their differential there is independent of the trivialization of the tautological bundle. Modulo the indicated squares in the third output it factors through the normal bundle of the embedded projective space of all row lines. Rank failure on this normal bundle is closed over $X$ times the parameter space. Projectivity of $X$ therefore gives a nonempty open in the parameters $B$ and extension coefficients on which the local scheme argument works uniformly on $X$.

## 4. The general parameters

Choose $J$ satisfying the preceding finite list of conditions. The family of planes $W_x$ is a closed copy of $X$ in the Grassmannian for every $B$. This follows from the original chart identification or the subbundle description using a line and its annihilator. On $V$ itself the common $d$-plane scheme remains exactly $X$ for general $B$. For example, the normal-equation argument of Section 3 restricted to the old graph variables gives this locally along $X$. On the total projective family over the open of $B$ where the transverse condition holds, this closed copy is also open. Its closed complement has closed image in the parameter base and that image misses $B=0$ by [the original classification](FullThreeQuadrics.md). Similarly, upper semicontinuity of fiber dimension for the projective families of smaller planes keeps (1) valid for general $B$.

We may also require that every nonzero scalar combination of the two rectangular scalar shifts and $B$ have rank at least $r-2$. For combinations with nonzero $B$ coefficient the exceptional matrices form, for each fixed combination, a locus of codimension six by the rank formula for $(r-1)$ by $r$ matrices of rank at most $r-3$. The combinations vary in dimension two. The other combinations have full row rank by the shift form. Thus this is a nonempty open condition. Every polar combination on $V$ consequently has corank at most $3N$, since the off-diagonal block has rank at least $(r-2)N$ and the polar form contains that block and its transpose with zero lower diagonal block.

Extend the forms generally to $V\oplus C$. To see smoothness along $\mathbb P(V)$, a projective coefficient vector and a projective vector in the polar kernel on $V$ vary in dimension at most $3N+1$. At each such choice the additional $\ell$ directional derivative conditions are independent on the free cross terms. Since $\ell>3N+1$, general extensions have no singular point there. Off $\mathbb P(V)$ the variable quadrics give arbitrary first jets in any chart with a new coordinate one. For a point and projective combination of the differentials, vanishing of three equations and of the combined derivatives imposes one more condition than the dimension of those choices. This proves smoothness and codimension three. Since $\dim V+\ell$ is even, a given polar combination of corank at most $3N<\ell$ can be completed to a perfect one by pairing the kernel with new coordinates and using nondegenerate pairs on the rest. Therefore a general extension has an open set of smooth members, and one can take a basis of three such members.

It remains to exclude $d$-planes projecting nontrivially onto $C$. For a plane of projection rank $t\ge1$, the intersection with $V$ has dimension $w=d-t$. Use (1) to bound its choices. The projection and lifts require at most
$$
                     t(\ell-t)+t(\dim V-w)
$$
more parameters. The mixed equations on the intersection with $V$ and the new $t$ directions give $3tw$ independent conditions on the free cross terms, by arbitrary restriction of bilinear forms. Thus it suffices that
$$
 (t-1)y+(r+N)(N+t)+8N^2
                  +t(\ell-t)+t(2y+N-w)<3tw .
$$
Substitution of $w=y+1-t$, $y=(r-1)N$ reduces the strict inequality to
$$
   tr(N-1)> (t+1)N+N(N+t)+8N^2+t\ell+tN-4t+3t^2 .
$$
It holds for $1\le t\le\ell$ by our choice of $r$ and $N\ge2$. This excludes all new geometric planes. There is no larger plane inside $V$ for a general $B$: the existence of such a plane is a closed condition and fails at zero. A larger plane outside $V$ would contain a new $d$-plane.

The open conditions for smoothness, absence of new geometric planes and preservation of the local equations intersect. Indeed Section 3 supplies a nonempty open in the joint parameter space of $B$ and the extensions, and the other conditions hold for a general $B$ followed by general extension. Over an infinite field the intersection has a rational point. Every geometric plane of the resulting maximum dimension belongs to the displayed copy of $X$, and its scheme structure there was checked in Section 3. This proves the theorem. $\square$

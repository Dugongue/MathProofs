# The order-five rectangular permanent in characteristic three

Let $k$ be any field of characteristic three and $m\ge5$. The rectangular permanent $E_{5,m}$ on five rows of length $m$ has coefficients one on injective tuples and zero elsewhere.

**Theorem.** Geometric rank, geometric border partition rank and ordinary partition rank over $k$ all equal

$$
\min\{m-\mathbf1_{m\equiv1\pmod3},10\}.
$$

We prove the dimension estimate needed at this small prime by appending a signed coordinate and studying a three-dimensional space of bilinear forms.

## Four rows with prescribed mixed moments

Work over the algebraic closure. For a four-row matrix of width $m$ put $S_j=\sum_i z_{ji}$ and $M_A=\sum_i\prod_{j\in A}z_{ji}$. We claim that

$$
M_A=\prod_{j\in A}S_j\qquad (2\le |A|\le3)
\tag{1}
$$

imposes codimension at least $\min(m+2,10)$.

Append to each row its sum. In the new ambient dimension $N=m+1$ use the functional $\tau(w)=\sum_i\lambda_i w_i$ with signs $(1,\ldots,1,-1)$ and the nondegenerate pairing $\tau(uv)$, with products taken coordinatewise. The appended rows $u,v,x,y$ satisfy $\tau=0$ individually. This is exactly the condition on the new coordinates, costing four dimensions. Equation (1) now says that $\tau$ vanishes on every product of two or three distinct rows. Our target codimension in the enlarged space is $\min(N+5,14)$.

Write $A=\langle1,u,v,uv\rangle$ for a linear span and $a=\dim A$. First impose $\tau(u)=\tau(v)=\tau(uv)=0$. Then $x,y$ must lie in $U=A^\perp$, costing $2a$ dimensions. The remaining equations are

$$
\tau(fxy)=0,\qquad f\in\langle1,u,v\rangle .
\tag{2}
$$

### Dependent evaluations

If $a=1$, both base rows are constant and their cost plus $2a$ is at least $2N\ge N+5$.

For $a=2$ the points $(u_i,v_i,u_i v_i)$ lie on an affine line. Either there are at most two distinct points, or the line lies on the graph of multiplication, forcing $u$ or $v$ constant by the quadratic coefficient along the line. In the first case there are at most four base parameters. In the second, counting the constant and the other row subject to its sum condition gives at most $N$ parameters. In both cases the base thus costs at least $N$. Besides the four dimensions for $x,y$, the equation for $f=1$ costs at least one more since the pairing on $U$ has rank at least $N-4>0$.

For $a=3$ all points lie on a curve
$\alpha+\beta u+\gamma v+\eta uv=0$, with at most three projective parameters. For each fixed curve the base rows with the three sum conditions use at most $N-2$ parameters. Indeed a nonvertical, nonhorizontal line gives $v=b+cu$ with $c\ne0$, forcing $\tau(u)=\tau(u^2)=0$. The quadratic on that hyperplane is nonzero since the restricted pairing has rank at least $N-2$. On a hyperbola $v=b+c/(u-a_0)$ with $c\ne0$, the equation $\tau(v)=0$ is nonconstant on $\tau(u)=0$, since the reciprocal summands have distinct pole hyperplanes there. More precisely the function $\tau(v)$ has a pole along any one such hyperplane away from the others. On a union of a vertical and a horizontal line, both branches must occur to have rank three. For each assignment using both, the two singleton sums impose independent conditions on the free coordinates of the two branches. A single vertical or horizontal line gives rank at most two. This proves the claimed parameter bound. The base therefore costs at least $N-1$, and $2a=6$ suffices.

### Independent evaluations

Now $a=4$. The base costs at least three dimensions from its two sums and the nonzero bilinear equation $\tau(uv)=0$ on the sum hyperplanes. For fixed base and $x\in U$ let $t$ be the rank of the three equations (2) in $y\in U$. When $t=3$ the total cost is at least $3+8+3=14$.

On a stratum with $t<3$, introduce a projective kernel element
$f=\alpha+\beta u+\gamma v$, so that $\tau(fx\,\cdot)$ vanishes on $U$. The added fibre dimension is exactly $2-t$. For fixed base and $f$, the cost of $x$ within $U$ is the rank $\rho$ of the pairing $\tau(f\,\cdot\,\cdot)$ on $U$. The cost of $y$ in $U$ is $t$. Thus it suffices to prove

$$
C+\rho\ge N-3,
\tag{3}
$$

where $C$ is the codimension of the corresponding base and $f$ stratum in the product of the $2N$ base coordinates and the projective parameter plane. Indeed adding eight for membership in $U$, subtracting two projective parameters and adding back the fibre dimension $2-t$ cancels the cost $t$.

Let $h$ be the number of nonzero coordinates of $f$. If $h<N$, the $N-h$ specified zero coordinates cost one dimension each for fixed $f$ parameters. When $h\le3$ this suffices already. When $h\ge4$ the three base equations cost three more dimensions on the remaining coordinates. After the two sums, the residual bilinear polynomial is nonconstant since the pairing on the corresponding sum-zero hyperplanes has rank at least $h-2$. Also the image of $U$ in the $h$ active coordinates has codimension at most three there. Indeed at least one of its four defining conditions can be solved using an omitted coordinate, since $1\in A$. Therefore $\rho\ge h-6$ and (3) follows.

Suppose now that $h=N$. The rank is

$$
\rho=N-8+\operatorname{rank}G,\qquad
G(a,b)=\tau(ab/f),\quad a,b\in A.
$$

In fact the orthogonal complement of $U$ for the weighted pairing is $f^{-1}A$, and its intersection with $U$ is identified with the radical of $G$. It remains to gain two dimensions, through the rank of $G$ or further conditions beyond the three base equations.

If $\beta=\gamma=0$, the two parameter conditions suffice. If exactly one vanishes, this gives one condition and $G$ generically has rank at least one. Indeed for $f=\alpha+\beta u$ with $\beta\ne0$, the value $\tau(1/f)$ is nonconstant on $\tau(u)=0$ by the distinct pole hyperplanes. The base variety is irreducible since on the product of the sum hyperplanes the equation $\tau(uv)=0$ is bilinear of rank at least two. Projection onto $u$ is surjective. Thus vanishing of this value costs at least one more dimension. The case interchanging $u,v$ is identical.

Take $\beta\gamma\ne0$. Write $c=\tau(1)$, set $w=f$, and eliminate $v$. The base conditions become

$$
\tau(w)=\alpha c,\qquad \tau(u)=0,\qquad
\tau(uw)=\beta\tau(u^2).
$$

The last equation in $u$ defines an irreducible quadric on the sum hyperplane for every fixed $w$, because its quadratic part has rank at least $N-2\ge4$. Its dimension is constant. The function $H=\tau(1/w)$ is nonconstant on the indicated hyperplane of $w$ by the pole argument. When $c\ne0$, the matrix of $G$ on $1,w$ has off-diagonal entry $c$ and determinant $\alpha c H-c^2$. Hence its rank is always at least one and generically two.

When $c=0$, the determinant on $1,u$ is

$$
H\tau(u^2/w)-\tau(u/w)^2 .
$$

For general $w$ this homogeneous quadratic is nonzero on the sum hyperplane, since $H\ne0$ and the first quadratic has rank at least $N-2$. It cannot vanish identically on the irreducible quadric above because the defining polynomial of that quadric also has a nonzero linear part for nonconstant $w$. Thus $G$ generically has rank at least two. Rank zero requires both $H=0$ and $\tau(u/w)=0$. For nonconstant $w$ the latter is a nontrivial linear equation on the sum hyperplane, hence cuts the irreducible quadric properly. Constant $w$ already costs at least two dimensions. This proves (3) on every stratum and completes the proof of the simultaneous estimate.

## Passing to contraction rank

For $A\subseteq[4]$ let $E_A$ denote the rectangular permanent on those rows, with $E_\varnothing=1$, and let $E_A^{(i)}$ omit column $i$. For a column vector $z$ write $z_J=\prod_{a\in J}z_a$. Expanding according to the use of column $i$ and iterating gives

$$
E_A^{(i)}=\sum_{J\subseteq A}(-1)^{|J|}|J|!\,(z_i)_J E_{A\setminus J}.
\tag{4}
$$

Let $W_m^j$, $0\le j\le2$, impose all $E_{[4]}^{(i)}=0$ and all $E_A=0$ for $4-j\le|A|\le4$. We claim codimension at least $\min(m+j,10)$.

The last level implies (1). Indeed $E_{ab}=S_a S_b-M_{ab}$ and
$E_{abc}=S_a S_b S_c-\sum S_a M_{bc}+2M_{abc}$, where the sum uses the three singleton choices. This proves the claim for $j=2$.

At $m=5$ the omitted-column equations are the maximal permanents, giving codimension five by Ying Xie, [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320), Theorem 1.1. The locus where all three-row square permanents vanish has codimension ten by the same result. Elsewhere fix a nonzero three-row square permanent. Scaling its three columns independently preserves the maximal-permanent locus, and the rectangular permanent on those rows has a nonzero coefficient on the product of the three scaling parameters. Thus imposing its vanishing costs at least one dimension on the scaling torus. The incidence of matrices and scalings satisfying that equation identifies by the change to the scaled matrix with the desired sublocus times the torus. This proves the initial bound for $j=1$. The four-row rectangular permanent already vanishes by summing the omitted-column equations.

Assume the claims at width $m$. For $j=0,1$ adjoin a column $tz$ to $X$ and take the closure of the family $(X,tz)\in W_{m+1}^j$ for $t\ne0$ in coordinates $(X,z,t)$. Its zero fibre has dimension at least $\dim W_{m+1}^j$, since a maximal-dimensional component times the punctured line in rescaled coordinates has closure through the origin by homogeneity, and the cut by $t=0$ loses at most one dimension.

At zero the old matrix belongs to $W_m^j$. Omitting the new column gives $E_{[4]}(X)=0$. Apply (4) to expand this in terms of the enlarged matrix. The terms through explicit power $j$ of $t$ vanish individually. Dividing by $t^{j+1}$ before specialization and cancelling the signed factorial gives

$$
\sum_{|J|=j+1} z_J E_{[4]\setminus J}(X)=0.
$$

Outside $W_m^{j+1}$ this costs one dimension in $z$, while on $W_m^{j+1}$ the stronger induction estimate on $X$ suffices. This proves the claimed bound at the next width.

If $m\not\equiv1\pmod3$ the contraction zero locus equals $W_m^0$, by summing the entries to get $(m-4)E_{[4]}$. Otherwise translating each row by a constant preserves every contraction entry, since the extra coefficient contains the factor $m-4$. Translate the last column to zero, leaving the original column as a free parameter. The other equations then give exactly $W_{m-1}^0$. Thus geometric rank, the codimension of the contraction zero locus over the algebraic closure, has the asserted lower bound.

## Partition ranks

In any sum of products on complementary nonempty sets of modes, the factors missing the last mode give equations whose common zero locus lies in the contraction zero locus. The height theorem bounds its codimension by the number of products. This persists under Zariski closure by projectivizing the homogeneous equations and applying upper semicontinuity of projective fibre dimension. Thus geometric rank bounds both partition ranks from below.

Last-row expansion gives $m$ ordinary products, reduced by one in the exceptional case by the sum relation. For the bound ten, use (4) on the first four rows. Terms with $|J|\ge3$ vanish. The terms with $|J|=1,2$ yield ten products with factors $E_A$ of sizes two and three. The remaining term with factor $E_{[4]}$ can be absorbed into these. In fact modulo the ideal of the size-two and size-three factors the displayed formulas imply (1) as polynomial identities. Expanding $E_{[4]}=\sum_i(z_i)_1 E_{\{2,3,4\}}^{(i)}$ by (4), the only surviving terms modulo the ideal are twice the sum of the three products $M_{\{1,a,b\}}S_c$ with $\{a,b,c\}=\{2,3,4\}$. They coincide modulo the ideal and sum to zero in characteristic three. Hence $E_{[4]}$ belongs to the ideal, and taking its multihomogeneous component of degree one in each row supplies complementary factors for the absorption. This completes the proof. $\square$

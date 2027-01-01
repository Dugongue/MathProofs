# Two deflations at the natural matrix multiplication algorithm

Let $m,n,p$ be the dimensions of the three underlying spaces and $r=mnp$. Use ordered matrix factors over $\mathbb C$, keeping the rescalings. Put

$$
e=r(m+n+p-1),\qquad
g=2r+m(m-1)+n(n-1)+p(p-1).
$$

**Theorem.** Whenever the three sizes can be arranged so that $m\ge3$, $n\ge4$, $p\ge2$, the full generic Jacobian nullities at the natural solution of the Brent equations are

$$
e,\ e,\ g,\ g,\ \ldots .
$$

In particular this gives an exact stabilization index of two for the entire range with a size equal to two and the other sizes at least three and four respectively. The system after two lifts is smooth at the lifted solution. Its germ projects isomorphically onto the orbit of changes of bases and term rescalings.

This is a family of cases of [Li, Zhang and Ke, Question 6.1](https://arxiv.org/pdf/2310.11686#page=16), using their [system (3.15)](https://arxiv.org/pdf/2310.11686#page=6) and generic normalization data. See also [their natural algorithms in §5.5](https://arxiv.org/pdf/2310.11686#page=15) and [Li, Bao and Zhang on local dimensions](https://arxiv.org/abs/2303.09754). We work with the full Jacobian at each step. The terminal number here measures the lifted germ. It is strictly smaller than the original local dimension.

## 1. The cubic terms and the rank test

Use sets $I,J,K$ of sizes $m,n,p$ and the equations

$$
\sum_{i,j,k} A_{ijk}\otimes B_{ijk}\otimes C_{ijk}
=\sum_{i,j,k} E_{ij}\otimes E_{jk}\otimes E_{ki}.
$$

The natural point is given termwise on the right. Cyclic permutation and transposition allow any permutation of sizes. In an output word $(i,j'),(j,k'),(k,i')$ call a primed label equal to its unprimed label a match. Varying $A$ gives exactly the coordinates with $k=k'$, since the other two matrix units determine the original triple. Likewise cyclically. Each word with at least one match gives an independent linear equation with as many summands as matches, and each variable occurs in exactly one equation.

Eliminate these words locally by the implicit function theorem. Three matches leave two rescalings per summand. Two matches give the following tangent coordinates. For each ordered pair $\alpha=(i,i')$ of distinct labels, write $a_\alpha(j,k)$ for the first variation of $A_{i'jk}(i,j)$, opposite to that of $C_{ijk}(k,i')$. Use $b_\beta(k,i)$ for $\beta=(j,j')$ and $c_\gamma(i,j)$ for $\gamma=(k,k')$ cyclically. One match gives no tangent freedom. This gives the initial nullity $e$.

The orbit of the rescalings of product one per summand and the simultaneous transformations

$$
(A,B,C)\longmapsto(PAQ^{-1},QBR^{-1},RCP^{-1})
$$

has tangent space consisting of the rescalings and the tables constant in their two arguments. Indeed off-diagonal matrix entries give precisely the independent constant tables, and the diagonal entries give rescalings. This orbit is smooth of dimension $g$ by the constant rank theorem.

For a word without matches, suppress the ordered pairs and write

$$
H_a=a(j',k')-a(j',k),\quad V_a=a(j',k)-a(j,k),
$$

with cyclic conventions for $b,c$. The residual equation has no terms below degree three, and its cubic is

$$
F_{\alpha\beta\gamma}=H_a H_b H_c+V_a V_b V_c .
\tag{1}
$$

Indeed a first variation changes at most one endpoint, and a single higher correction changes at most two. Three first variations must change all starting endpoints or all ending endpoints, giving the product at all primed labels minus the product at all unprimed labels. The only other contribution uses a second-order correction changing two endpoints together with a first variation. To get the correction in $A$, first impose the word $(i,j'),(j,z),(z,i')$. Its single-entry change in $A_{i'jz}$ has degree-two part $-D(z)$ for

$$
D(z)=a(j',z)b(z,i')+a(j,z)b(z,i)-a(j',z)b(z,i).
$$

These are the three possibilities with two first variations, changing both starting endpoints, both ending endpoints, or the ending endpoint of the first mismatch and the starting endpoint of the second. The fourth choice would change $A$ twice in one term. Thus the correction contributes $-c(i',j)(D(k')-D(k))$. Adding its cyclic versions to the triple products gives (1) by expansion.

At each lift of a system $f$ one appends $Df\,v=0$ and linear normalization equations on $v$ whose restriction to the current kernel is invertible. After independent equations are solved, their derivatives force the lifted vector to be tangent to the smooth ambient parametrization. Normalization determines an analytic vector field on that parametrization, with generic value in its free tangent coordinates at the base point. Thus on the residual equations the lift appends directional derivatives along this field. The same description works after each elimination, since changing generators of a local ideal preserves the lifted ideal by the product rule in both directions.

Here the first lifted nullity remains $e$ by the order-three vanishing. The two successive directions $v,w$ are therefore generic in the full $e$-dimensional space of free coordinates. After two lifts the only new linear parts come from differentiating the cubics twice. They impose on a tangent vector $z$ the equations

$$
\mathcal T(v,w,z)=0,\qquad \mathcal T=D^3 F
\tag{2}
$$

for the list of (1), symmetric in the three arguments. Derivatives of the normalizing fields multiply lower derivatives vanishing at the point. In each triple product the polarization sums the six assignments of $v,w,z$ to its three factors.

We prove that (2) has zero kernel after discarding rescalings and taking all tables modulo constants. It suffices to do this in format $(3,4,2)$. In fact (1) on a restricted triple of label sets involves only the restricted data. The map on tangent parameters onto each restriction is surjective, so generic directions work on every such restriction simultaneously. For any fixed ordered pair, any two entries in its table can be compared in one restriction, proving global constancy.

## 2. Directions in format $(3,4,2)$

Take $I,J$ cyclic of lengths three and four, and $K=\{0,1\}$. Divide each equation (1) by $k'-k$, absorbing that divisor into $H_a$ and $V_b$, respectively. Henceforth these two differences denote the normalized ones. They are independent of the orientation $\gamma$. Use $\Delta_\alpha,\Delta_\beta$ for increments from the first to the second label of the indicated ordered pair.

Partition the pairs in $I$ into the forward cycle $I_H$ and reverse cycle $I_V$. In $J$ put the forward cycle and the four directed diagonals (step two) into $J_H$, and the reverse cycle into $J_V$. We start with directions $v,w$ having the following tables.

* On $I_H$ take $v_a(j,k)=k$. On $I_V$ take $v_a(j,k)=P_\alpha(j)$ with independent generic functions of $j$. On each table set $w_a=s_\alpha v_a$.
* On $J_H$ take $v_b(k,i)=Q_\beta(i)$ with independent generic functions of $i$. On $J_V$ take $v_b(k,i)=k$. Set $w_b=t_\beta v_b$.
* Across the two orientations of $\gamma$ collect the $c$ tables as two-component vectors, with values $U(i,j)$ for $v$ and $W(i,j)$ for $w$. Write $Z(i,j)$ for the unknown $z_c$.

All parameters, including the scalar tags $s_\alpha,t_\beta$, are generic within this specification. We will perturb one family of tables in §5. For any scalar table of $z$ we indicate its differences by $H_a(z),V_b(z)$ and so on.

For $\alpha\in I_V,\ \beta\in J_H$, (2) across both orientations is

$$
(\Delta_\alpha Q_\beta) H_a(z)\,\Delta_\beta(W+t_\beta U)(i',\cdot)
+
(\Delta_\beta P_\alpha) V_b(z)\,\Delta_\alpha(W+s_\alpha U)(\cdot,j)=0.
\tag{3}
$$

The two vector coefficients are generically independent, since the increments use separate outer cells of a corner and their scalar multipliers are nonzero. Thus $H_a(z)=0$ on $I_V$ and $V_b(z)=0$ on $J_H$, since the pairs used cover all required labels. In particular the unknown $b$ tables on $J_H$ depend only on $i$.

## 3. The equations on the two forward sets

For $\alpha\in I_H,\ \beta\in J_H$, put

$$
X_{\alpha,j'}=H_a(z),\qquad
Y_{\alpha,\beta}=\frac{\Delta_\alpha z_{b_\beta}}{\Delta_\alpha Q_\beta},
\qquad d_{\alpha,\beta}=\Delta_\alpha Q_\beta .
$$

The denominators are generically nonzero. For every $\beta$ we have

$$
\sum_{\alpha\in I_H}d_{\alpha,\beta}Y_{\alpha,\beta}=0,\qquad
\sum_{\alpha\in I_H}d_{\alpha,\beta}=0.
\tag{4}
$$

Conversely the weights in the second relation are otherwise arbitrary, independently for each $\beta$, by integration on a cycle.

Fix a row $\alpha$, meaning the unique pair entering $i'$. Suppress $\alpha$ and take $U,W,Z$ on row $i'$. Write $s=s_\alpha$, $L=W+sU$, and $t=t_\beta$ in the equation for $\beta=(j,j')$. By polarization and division by $d_{\alpha,\beta}$ we obtain

$$
\big(\Delta_\beta L+(t-s)\Delta_\beta U\big) X_{j'}
+(\Delta_\beta L)Y_\beta+(s+t)\Delta_\beta Z=0.
\tag{5}
$$

Here $Z$ is considered modulo a row constant. We show that generically the three row systems together with (4) have only the zero solution.

### A two-dimensional space per row

There are eighteen unknown scalars per row, namely four $X$, eight $Y$ and six for $Z$ modulo constants. Equation (5) gives sixteen scalar equations. One solution is always

$$
Z=L,\qquad X=0,\qquad Y_\beta=-(s+t_\beta).
\tag{6}
$$

First set all row tags to one and the four forward cycle tags to one. Give opposite diagonal orientations distinct tags, each different from $1,-1$. For a forward cycle edge $e$, equation (5) forces $\Delta_e Z=\lambda_e\Delta_e L$. The sole compatibility condition on the four scalars $\lambda_e$ is

$$
\sum_e\lambda_e\Delta_e L=0.
$$

It leaves two parameters when the increments span the plane. On each diagonal $\beta$ require $\Delta_\beta U,\Delta_\beta L$ independent. The diagonal equation then determines $X_{j'}$ and $Y_\beta$ uniquely. Each target occurs on exactly one directed diagonal. Finally the cycle equations specify $Y_e=-2\lambda_e-X_{j'}$. Hence the solution space has dimension two. This is also the generic dimension by the row count.

### Choosing the second modes

Index the three rows by $1,2,3$. Choose their second solutions at this specialization using cycle scalars

$$
(0,1,2,3),\qquad (0,1,4,9),\qquad (0,1,2,3),
$$

respectively, in the same cyclic order. To realize each choice, take as the two coordinate lists of the four increments $\Delta_e L$ any basis of the subspace of $\mathbb C^4$ orthogonal under the ordinary bilinear dot product to the all-ones vector and the specified list. The increments sum to zero and integrate to $L$. Any two are independent, since the other two entries of the specified list are distinct. Hence the diagonal increments of $L$ are nonzero and the corresponding increments of $Z$ are not parallel to them, being sums of two consecutive increments with different multipliers.

For rows one and two choose $U$ with the required independence on diagonals and scale it by a large common scalar, keeping $L$ fixed. In the diagonal equations the $X$ values then tend to zero by taking determinants with $\Delta_\beta L$. Thus on the first three cycle edges the two second-mode $Y$ lists together with the constant list are independent for a sufficiently large finite scaling. Indeed their limits, up to nonzero factors, are the evaluations of $1,x,x^2$ at $0,1,2$.

For row three, (6) and its second solution give independent $Y$ lists even on just two opposite diagonal orientations. Write $\Delta_\beta Z=u\Delta_\beta L+v_0\Delta_\beta U$ for one of them. The coefficients are the same on reversal, and $v_0\ne0$. Equation (5) gives

$$
\frac{Y_\beta}{1+t_\beta}=-u+\frac{v_0}{t_\beta-1},
$$

which separates the two orientations, whereas (6) gives a constant quotient.

### Coupling the three rows

Perturb the first two row tags to distinct values and the fourth forward edge tag away from one, keeping the first three forward edge tags at one. Both independence conditions just established persist. Indeed a full row rank minor lets us continue a basis of solutions locally by linear elimination, retaining (6) as first solution. On all four cycle edges the first two rows now give **four** independent $Y$ lists. Their first solutions span the constant list and the tag list, hence also the list supported on the fourth edge. The independence on the first three edges supplies the other two dimensions.

For (4) choose weights $(1,-1,0)$ on each cycle edge and $(1,0,-1)$ on the opposite pair of diagonals used for row three. The first four equations force rows one and two to vanish by the four-list independence. The two diagonal equations then kill row three. This weight specialization is made in the abstract linear system (4)–(5) with $Y$ as variables. Full column rank is open, so it persists for generic weights of sum zero, where every denominator in the definition of $Y$ is nonzero. The other diagonal equations do not affect this conclusion.

This proves the generic rank assertion for (4)–(5). Consequently $H_a(z)=0$ also on $I_H$, the $b$ tables on $J_H$ are constant, and $Z(i,j)$ depends only on $i$.


## 4. If the third family vanishes

For our initial directions, suppose a kernel element also has $Z$ constant. We prove that all its tables are constant.

First use $\alpha\in I_V,\ \beta\in J_V$. The only contributions in (2) are

$$
V_a(z)\,\Delta_\alpha(W+t_\beta U)(\cdot,j)
+(\Delta_\beta P_\alpha)V_b(z)\,\Delta_\alpha(W+s_\alpha U)(\cdot,j)=0.
$$

Here $V_a(z)$ is independent of $k$ by §2. The two vector coefficients are independent by genericity of the tags and the two increments of $W,U$. It follows that $V_a(z)=0$ on $I_V$ and $V_b(z)=0$ on $J_V$. The reverse cycles connect the labels, so the $a$ tables on $I_V$ are constant, and the $b$ tables on $J_V$ now depend only on $i$.

Finally for $\alpha\in I_H,\ \beta\in J_V$ we have

$$
H_b(z)\,\Delta_\beta(W+s_\alpha U)(i',\cdot)
+V_a(z)\,\Delta_\alpha(W+t_\beta U)(\cdot,j)=0.
$$

Both scalar unknowns are now independent of the orientation. Again the two vector coefficients are generically independent. Vanishing on the respective cycles shows that the remaining tables are constant as well.

## 5. A perturbation forces the third family to vanish

For each $i$ let $\rho_i$ be the tag $s_\alpha$ of the unique $\alpha\in I_V$ starting at $i$. On the forward cycle in $J_H$ only, make the changes

$$
v_b(k,i)\longmapsto v_b(k,i)+\tau k,\qquad
w_b(k,i)\longmapsto w_b(k,i)+\tau\rho_i k.
$$

Suppose the kernel modulo constants were nonzero over $\mathbb C(\tau)$, with initial parameters fixed generically. Clearing denominators and dividing out a common power of $\tau$ gives a polynomial kernel vector

$$
z(\tau)=z+\tau z'+\cdots
$$

with $z$ nonzero modulo constants. Choose representatives by setting one reference entry per table to zero. Sections 2 and 3 apply to $z$, so write $Z(i,j)=Z(i)$.

First take $\alpha\in I_V$ and a directed diagonal $\beta\in J_H$. The order-one coefficient of (2) is just (3) applied to $z'$, because these tables were not perturbed. Hence $H_a(z')=0$ on $I_V$ for every $j'$ since the directed diagonals cover every target.

Now take the same $\alpha$ and a forward edge $\beta$ in $J_H$. In the first product of (1) the order-one contribution is zero. In fact the $a$ factors in $v,w,z$ all have zero $H_a$, and the term with $z'$ also has zero $H_a$ by the preceding paragraph. In the second product, the normalized $V_b$ increments of the two perturbations are $1,s_\alpha$ because $V_b$ is taken at the starting label $i$. Thus the order-one equation is

$$
\left((\Delta_\beta P_\alpha)V_b(z')+V_a(z)\right)
     \Delta_\alpha(W+s_\alpha U)(\cdot,j)
+2s_\alpha(\Delta_\beta P_\alpha)\,\Delta_\alpha Z=0.
\tag{7}
$$

Here $V_a(z)$ is independent of the orientation by §2. In detail, the terms pairing the perturbations with $z_a$ give $V_a(z)$ times the displayed vector, while the terms pairing them with $z_c$ give two equal contributions, each $s_\alpha(\Delta_\beta P_\alpha)\Delta_\alpha Z$.

For fixed $\alpha$ the vector $\Delta_\alpha Z$ is therefore parallel to $\Delta_\alpha(W+s_\alpha U)(\cdot,j)$ at every source $j$ of the forward cycle. Generically two of these vectors are independent, so $\Delta_\alpha Z=0$. The reverse cycle on $I$ is connected. Hence $Z$ is constant, and §4 contradicts the choice of $z$.

All genericity assertions concern finitely many nonempty open conditions on an affine parameter space. In particular the separate open rank condition in §3 holds simultaneously with the elementary independence conditions in §§2, 4 and 5. The contradiction proves full column rank modulo constants over the rational function field, hence for some complex specialization and therefore for generic unrestricted $v,w$. This completes the test (2).

## 6. Stabilization and the original germ

Along the orbit of the original solution the initial Jacobian rank is constant by equivariance. The chosen first normalization remains invertible on the kernels nearby, so the orbit lifts as a smooth graph to the first system. The first lifted nullity there is constantly $e$. Indeed the order-three residual vanishing is transported by the invertible linear changes of variables and equations induced by the group, and gives first lifted nullity $e$ for every admissible first normalization. Thus the orbit lifts once more as a smooth graph of dimension $g$.

At the second lift the Jacobian nullity is exactly $g$ by (2). Solving independent equations puts the lifted germ inside a smooth germ of dimension $g$, which the graph fills locally by equality of dimensions and the inverse function theorem. All remaining equations vanish identically on it. This proves smoothness and the stated identification with the orbit germ. Subsequent admissible lifts of a smooth system with full transverse rank are smooth graphs of the same dimension.

For comparison the original solution lies on a smooth family of dimension $r(m+n)+p(p-1)$. Choose a basis $u_k$ of the third space near the coordinate basis, normalizing coordinate $k$ to one, with dual $u_k^*$. Set

$$
B_{ijk}=b_{ijk}u_k^*,\qquad C_{ijk}=u_k c_{ijk}
$$

with arbitrary columns and rows near the coordinate choices $e_j,e_i^*$. For each fixed $k$ the products $b_{ijk}\otimes c_{ijk}$ form a basis, so there are unique first factors solving

$$
\sum_{i,j} A_{ijk}\otimes b_{ijk}\otimes c_{ijk}
=\sum_{i,j} E_{ij}\otimes e_j\otimes e_i^*.
$$

Summing with the third-space factors restores the original equations by $\sum_k u_k u_k^*=I$. Recover the basis lines from the images of the third factors, then recover the rows and columns by contraction. This gives the smooth family with the asserted dimension, larger than $g$ by $(r-m)(m-1)+(r-n)(n-1)>0$.

The argument does not settle the sequences for sizes $(2,3,3)$ or $(2,2,q)$ and does not assert a uniform two-step bound for arbitrary Brent solutions.

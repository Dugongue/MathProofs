# A local ideal for the determinant orbit closure encoding the permanent

Use $X_d$ and the quartic construction in [the degree theorem](DetDegrees.md). Over $\mathbb C$, for an $n$ by $n$ matrix of variables $X$ and a bit vector $b\in\{0,1\}^n$ put
$$
        g_b(X)=(-1)^{n-|b|}\prod_{i=1}^n\sum_{j=1}^n b_j X_{ij},
        \qquad
        P(X,T)=\prod_{b\in\{0,1\}^n}(T-g_b(X)).
$$
Here $|b|$ counts the ones. For $n\ge1$ the $g_b$ are distinct by their variable supports. The empty subset gives zero. By inclusion-exclusion, summing $g_b$ gives $\operatorname{per}_n(X)$ since the surviving monomials select every column.

**Theorem.** There is a rational affine linear map $F(X,T)$ to degree-$d$ forms in $d^2$ variables, with $d=O(n)$, such that
$$
             (H(F(X,T)):H\in I(X_d))=(P(X,T))
                    \qquad\text{in }\mathbb C[[X,T]] .
$$
The same assertion holds with any larger $d$. One can use homogenizations to degree $d$ of polynomials of degree at most four in $2d+1$ variables. The identical ideal assertion holds in these latter coordinates for the locus of border determinantal complexity at most $d$.

Thus for **every** family generating the ideal some member restricts to the displayed product times a local unit. The [circuit transfer](Transfer.md) applies. It matters that the proof obtains the ideal with its multiplicities. A test of membership just on points would not imply this assertion.

## 1. A reduced finite computation

We use the subspaces and trilinear tests of Sections 1 and 3 of the degree theorem. We need each intended solution to be isolated with no first-order motions for fixed input. Also the assignment to the one-dimensional labels must be unique up to exchanging $V,W$.

Use six reference singletons split into two specified triples. Forbid every monochromatic triple among them except the two specified ones. Each color occurs at most three times, and the two color classes must be the specified triples. Choose the first triple to have color $V$ by naming the two subspaces. Force any new singleton to have a chosen color by forbidding its monochromatic triple with two references of the opposite color. For linear and bilinear tests on a particular color always use fresh singletons of that color, as in the degree theorem.

A scalar variable $u$ is stored as the $V$ line $\langle(1,u)\rangle$ in a two-dimensional label. Force dimension one and supply its annihilator line by the dual-label construction. Take the fixed $W$ space to be the line at infinity and its dual-label counterpart the span of the first coordinate functional. Thus for finite $u$ both color splits are complementary. Write a possible line as $[u_0:u_1]$ before finiteness is known. Use the following constraints.

* For each bit take two scalar variables $u,v$ and impose
$$
                 u_1v_0-u_0v_1=0,\qquad
                 u_1(v_1-v_0)=0
$$
by bilinear tests on $V$ with different fresh singletons. They force a common finite bit since equality at infinity violates the second equation. The solutions are reduced since $u^2-u$ has simple roots.

* Use one line in $\mathbb C^{2n+1}$ with coordinates $[q:r_1:\cdots:r_n:l_1:\cdots:l_n]$, using the dual label and the analogous fixed $W$ spaces $\{q=0\}$ and $\langle dq\rangle$. If $u$ stores bit $j$, impose $r_j u_0=q u_1$. Impose $l_i=\sum_j X_{ij}r_j$. These are bilinear and linear $V$ tests, respectively. They imply $q\ne0$, and scaling to $q=1$ gives $r=b$ and $l=Xb$.
* Require a separate scalar variable for each $l_i/q$ by the corresponding bilinear test. Form scalars $2b_j-1$ also by bilinear tests. Their product times the product of the $l_i/q$ equals $g_b(X)$.
* Multiply scalars by creating a fresh scalar line $w$ for each product $uv$, imposing the trilinear test
$$
                   u_1v_1w_0-u_0v_0w_1=0.
$$
This already vanishes on the three $W$ spaces at infinity. The output on $V$ is uniquely forced and finite for finite inputs. All factors use distinct labels, and a product chain uses distinct unordered triples. Write $w$ for the final output and impose the last linear $V$ test $w_1-Tw_0=0$.

Without this last test there are exactly $2^n$ solutions with the chosen orientation, at every $X$. Before the last test every solution has complementary splittings. Indeed all primal lines are finite, all dual spaces are their annihilators, and all $W$ spaces are forced to be the fixed ones. With the last test the same solutions survive precisely when $T=g_b(X)$. The constraints before that test have zero tangent kernel at each solution with fixed input. To see this, in a first-order motion the fixed $W$ spaces cannot move since their dimensions equal the dimensions of the imposed containers. The annihilator equations determine the dual spaces uniquely even to first order.
 In affine charts on the lines the bit equations have independent differentials and every subsequent equation determines a fresh variable with unit coefficient.

The sum of label dimensions, including all singleton labels, is $O(n)$. Apply Section 1 of the degree theorem, with extra pairs if needed, to obtain $f(X,T)$ and its homogenization $F(X,T)$. These are affine linear in $X,T$, since different entries of the incidence data simply add. In particular each graph in the product $P$ lies in the pullback of $X_d$. Every polynomial pulled back from its ideal is divisible by $P$ by the distinct irreducible factors. The same holds in the quartic version.

## 2. An analytic incidence over the coefficient space

Let $p=f(0,0)$. Use the ambient space of polynomials of degree at most $d$ in the $2d+1$ active variables. Near $p$ choose the zero on the $z$ axis close to zero by the analytic implicit function theorem. Translate there and parametrize the tangent by solving the linearized equation for $z$. These choices are analytic. Write $q_2,q_3$ for the new tangent quadratic and cubic. The restriction of $q_2$ to the fixed complement $E$ of the marker directions $t,s$ is nondegenerate at $p$ and hence nearby. Subtract the $q_2$-orthogonal projections onto $E$ from the two marker directions. Differentiate $q_3$ in each of the resulting directions and restrict to $E$. Take the negative inverse polar matrix of $q_2|_E$ times the respective derivative polar matrix to obtain two analytic endomorphisms $A',B'$ of $E$.

We remove any extra pairs *before* taking a finite incidence. By the matrix units of the degree theorem choose a fixed noncommutative polynomial $J$ such that $J(A',B')$ at $p$ is the identity on all label blocks and zero on the extra pairs. Take the analytic spectral projector $\Pi$ of $J(A',B')$ for the eigenvalue cluster near one, by integrating its resolvent along a fixed small circle. Write $E_*=\operatorname{im}\Pi$ of dimension $2k=6\sum m_i$. Identify this space with its value at $p$ via $\Pi$ on that fixed space. Its quadratic restriction stays nondegenerate. Use the compressed operators $C=\Pi A'|_{E_*}$, $D=\Pi B'|_{E_*}$. For the whole slice $f(X,T)$ the operators and projector are constant, since changes in the trilinear tests do not affect the quadratic or the two derivatives of the cubic.

Over this neighborhood consider ordered pairs of $k$-planes $U,U'$ of $E_*$ subject to the following analytic equations.

1. Both planes are totally isotropic for $q_2$, invariant under $C,D$, and $q_3$ vanishes on each.
2. For each fixed noncommutative polynomial giving the projector onto one $x_i$ type at $p$, the trace of that polynomial in $C,D$ on $E_*$ equals the sum of the traces on the two planes.

These trace equations are analytic in invariant subspace charts. One may use the chart projection onto each plane to define the restrictions off the invariant locus. The conditions form a closed incidence in the product with two compact Grassmannians.

Every nearby exact size-$d$ affine determinant has such a pair. Indeed by the tangent normal form of Section 1 of [the degree theorem](DetDegrees.md) the full tangent quadratic has rank at most $2(d-1)$, so its nondegenerate restriction to $E$ already reaches this bound. The adjusted marker directions span its radical. The two kernel spaces restricted to $E$ give complementary isotropic subspaces invariant under $A',B'$, annihilating $q_3$. Each is preserved by $\Pi$, since a subspace invariant under an operator is also invariant under its resolvent wherever defined. Thus their intersections with $E_*$ sum directly to $E_*$, have dimension $k$ each by isotropy and are invariant under $C,D$. They satisfy the trace conditions. By compactness the incidence therefore covers the nearby closure as well.

## 3. Local branches

On the input slice the equations of invariance force both planes to split by the separate marker types. On each $x_i$ the subspaces are $V_i\otimes\mathbb C^3,W_i\otimes\mathbb C^3$, and on $y_i$ they are the corresponding annihilators tensored with $\mathbb C^3$. Indeed the type projections and matrix units are available as polynomials, and the quadratic pairs the two sides perfectly. Isotropy gives the annihilator inclusions and dimension forces equality in every block. The trace equations imply $\dim V_i+\dim W_i=m_i$. Restricting $q_3$ to each plane now gives exactly the trilinear tests on the indicated multiplicity spaces, since the constant marker tensor in each triple is nonzero and triples occur separately. Thus over $p$ there are precisely the pairs from Section 1 and their swaps.

Work near one such oriented pair indexed by $b$. Use graph charts from its two fixed planes to fixed complements, respecting the types and marker coordinates in the decompositions at $p$. Express each restricted cubic on the corresponding chart basis. In these charts omit, on the first plane, the cubic coefficients whose three slots belong to the three $x$ types of the final output test, one each. No other equation is omitted.

For fixed coefficients $p$ the remaining equations have injective differential in the plane variables. Here is a direct verification over the dual numbers $\mathbb C[\epsilon]/(\epsilon^2)$. Invariance still implies splitting by the same matrix units because the operators are fixed. The images of the type projections on the varying free modules are direct summands, free of unchanged ranks over this local ring. The same holds for diagonal marker units, and off-diagonal units identify the three copies. Quadratic isotropy then still identifies the $y$ subspaces with exact annihilators, by equality of ranks and equality after reduction modulo $\epsilon$. In the chosen charts the bases on a split deformation respect these types. Thus vanishing of the remaining cubic coefficients implies the trilinear tests other than the final one, also over the dual numbers, by choosing a nonzero entry of each constant marker tensor. Section 1 showed that these tests permit no nonzero first-order motion. This proves the differential assertion.

Select as many remaining equations as plane variables, with invertible differential in those variables. Their unique analytic solution near this pair, as a function of the ambient coefficients, follows from the implicit function theorem. On the slice $f(X,T)$ this solution agrees with the explicit pair for bit choice $b$ before the last test. Indeed that pair depends analytically on $X$ and satisfies every equation still imposed, including the second plane's cubic because the two singleton labels of the last test lie wholly on the first side.

Evaluate one omitted coefficient on that analytic solution, using a nonzero entry of the output marker tensor. This gives an analytic germ $R_b$ vanishing whenever an incident pair lies in this chart sufficiently near the chosen pair. On the slice it is
$$
                    R_b(f(X,T))=\text{unit}\cdot(T-g_b(X)).
$$
Indeed the first-coordinate denominators are units, the two singleton entries are nonzero, and the remaining contraction is exactly the output equation.

Take the product of these germs over $b$, using each orientation with the first reference triple on the first side just once. Every nearby point of the determinant closure has an incident pair in one of these neighborhoods up to swap. Otherwise by compactness a sequence approaching $p$ would give a pair over $p$ missed by all these neighborhoods and their swaps. Swapping an incident pair preserves the incidence, so the product vanishes on the whole closure germ.

## 4. Passing to the ideal

The preceding product belongs to the analytic ideal generated by the polynomial vanishing ideal of the affine determinant closure at $p$. Here we use the standard facts that the analytification of a reduced complex algebraic variety is reduced and that the local analytic Nullstellensatz identifies the ideal of a reduced analytic germ with the germs vanishing on it. Equivalently one may use reducedness of the completion of a reduced local ring essentially of finite type over $\mathbb C$ and equality of the algebraic and analytic completions. Restriction to the slice and passage to Taylor series put $P$ times a unit in the pulled-back polynomial ideal.

Finally, pulling back polynomials by dehomogenization at the padding coordinate and restriction to the active variables carries the affine determinant closure's ideal into $I(X_d)$. Restricting polynomials from degree at most $d$ to degree at most four similarly gives equations on the quartic locus. This proves the two asserted ideal equalities.

For clarity, if a family generates either polynomial ideal, its restrictions generate $(P)$ in the local power series ring. Dividing by $P$ gives generators of the unit ideal, so one quotient must already be a unit. This is the input required by the circuit transfer. It gives no such conclusion for an arbitrary family with merely the same zero set.

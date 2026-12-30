# Terminality at contracted trees with arbitrarily many line leaves

Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic in characteristic zero with $n\ge18$. On the genus-zero stable-map stack, consider any geometric point whose core has only contracted internal vertices and degree-one leaves. The core means the minimal connected subtree containing the positive-degree components. There is **no restriction on the number of leaves, the contracted tree or the markings**. At such a point the stack is a local complete intersection of the expected dimension and has terminal singularities in smooth charts. The coarse space has rational singularities locally.

The assertion is local on the total stable-map stack, and in particular includes neighbourhoods allowing all nodes to smooth. It gives no flatness assertion over a fixed-domain base. We use the coefficient charts of [Stable cubic trees](../StableCubicTrees/README.md), the two-order and smoothing description in [the leaf bound](../CubicLeafBound/README.md), and the finite-field transfer of [the linear cubic bound](../LinearCubicBound/README.md). In contrast to the general tensor inequality in [the weighted bound](../WeightedCubicBound/README.md) we can estimate geometric rank directly for the multiplication over a one-variable truncated ring.

Work over an algebraically closed field. Write $m$ for the number of positive leaves, also the degree. We may assume $m>n-2$, since the leaf bound handles the smaller values. In particular there is a contracted vertex. The common image of the contracted core is a point $z\in Y$. If its tangent quadratic has rank at least two, the fixed-source argument applies locally at the point with zero initial errors, by openness of the node rank condition. More explicitly, on the given tree every chain starts at a node with both Smith orders zero. The fixed-fibre ambient pair is log canonical there by the same chain count, and retaining two of the many node divisors during inversion of adjunction gives the two extra units of contact cost over that stratum. For a local argument allowing arbitrary smoothings we give below a direct treatment of this rank case as well.

## 1. Coordinates at the contracted tree

Use a smooth base chart of the stack of marked nodal rational curves with a line bundle of the required multidegree. Node parameters are independent among the regular local coordinates. Use the usual open in the vector bundle of tuples without common zeros. The ambient space is smooth and the cubic gives $3m+1$ equations, by the vanishing and gluing argument of [Stable cubic trees, §4](../StableCubicTrees/README.md).

Choose homogeneous target coordinates so that $z=[1:0:\cdots:0]$ and
$$
 f=Z^2w+Z\big(Q_0(y)+wL(w,y)\big)+G(w,y)
$$
where $Q_0$ is the tangent quadratic in $n-2$ variables, $L$ is linear and $G$ is cubic. The first coordinate $Z$ can be chosen generally, so its zeros on the given map are simple, one on each line, away from all nodes and markings. Write $b_i$ for the corresponding local sections of the source after étale localization. One may count the section $Z$ in terms of these moving zeros and a unit scale. Indeed its evaluations at the zeros are independent, since the kernel consists of its scalar multiples, and $h^0(L_{\rm source})=m+1$. This gives local coordinates by the implicit function theorem.

Choose a spare smooth section $o$ on a contracted core vertex, as reference. Such auxiliary choices can be made in a smooth cover. Root the core there. For each leaf take a rational function $h_i$ with a single simple pole at $b_i$, vanishing at $o$, normalized by a local frame for the principal part. The functions exist over the base by the vanishing of $H^1(\mathcal O)$ on rational trees. The section $1$ and the $h_i$ form a basis after division by $Z$, and $1,h_i,h_i^2,h_i^3$ for all $i$ give the corresponding basis after division by $Z^3$. This is checked on the central fibre where the functions are supported on individual leaves. For $i\ne j$,
$$
 h_i h_j=h_j(b_i)h_i+h_i(b_j)h_j
$$
by comparing principal parts and evaluating the constant at $o$.

Write $\tau_i$ for the parameter of the terminal edge at the $i$-th leaf, and $\sigma_e$ for the other parameters on the core. Tails outside the core contribute additional free base variables. There are regular functions
$$
 h_j(b_i)=\tau_j c_{ij}\qquad(i\ne j).
$$
To see divisibility, when the terminal edge persists the function $h_j$ is zero away from that leaf and its attached contracted tails. We will use the coefficients $c_{ij}$ after setting all terminal parameters to zero, while keeping the other node parameters variable.

### The minors

For disjoint index sets $I,J$ of the same size consider the matrix $(c_{ij})_{i\in I,j\in J}$. Also allow $|I|=|J|+1$ by appending the all-ones column. For a nonterminal core edge $e$ let $a_e,b_e$ count respectively the indices from $I,J$ in the subtree beyond it. The determinant, in both cases, is a unit times
$$
 \prod_e \sigma_e^{((a_e-b_e)^2-(a_e-b_e))/2}.
 \tag{1}
$$
This holds before and after setting the terminal parameters to zero.

Here are details. Use a degree-one coordinate on the generic smooth source with $o$ at infinity, obtained from the linear system of $\mathcal O(o)$ and two more spare sections on the root component. Write $z_i$ for the coordinate of $b_i$. On this generic fibre $h_j=\lambda_j/(z-z_j)$. Each difference $z_i-z_j$ is a unit times the product of the node parameters on the common part of the paths from the root to $i$ and $j$. Indeed it vanishes precisely when the two points have the same image under contraction to the component of $o$. Each separating edge common to those paths contributes one simple factor, as can be checked with only that edge present. In coordinates $xy=\sigma$ the first variation on the contracted side of a function with nonzero slope on the other side has a single simple pole, hence separates any two distinct points there. This is the first-order argument of [the leaf bound, §3](../CubicLeafBound/README.md). Similarly $\lambda_j$ is a unit times the product on the entire path to $j$. Evaluate $h_j$ at a spare section on the root component distinct from $o$ and multiply by the corresponding unit coordinate difference. The same simple-factor argument now uses the contraction by $\mathcal O(b_j)$. The divisor descriptions give factorizations in the regular local ring, shrinking the chart to keep the indicated units invertible.

Apply the Cauchy determinant formula. The extra column of ones is the limit of a rescaled column with pole at infinity. The exponent at a nonterminal edge is
$$
 b_e+\binom{a_e}{2}+\binom{b_e}{2}-a_e b_e .
$$
Each terminal factor from $\lambda_j$ is removed in passing to $c_{ij}$. This proves (1). The apparent quotients were used only on the generic fibre, and the resulting determinants are regular with the stated unit factors.

## 2. The initial system at tangent rank zero or one

Put $r=\operatorname{rank}Q_0\le1$. For $r=1$ write $y=(x,y')$ with $Q_0=x^2$, and for $r=0$ use $y'=y$ with no $x$ variable. Put $C(y')=G(0,0,y')$ with the redundant zero omitted when $r=0$. In rank zero the projective cubic $C$ is smooth. In rank one it has at most finitely many projective singularities and a general hyperplane section is smooth. Indeed on the tangent hyperplane the equation is $ZQ_0+G(0,y)$. At a singular vector of $C$ the original gradient lies in the span of the $w$ and, if present, $x$ covectors. Its projective image cannot contain the $w$ covector, since then the entire line through that vector and $z$ would be singular on the tangent section. Finiteness of the projective gradient gives the assertion, followed by Bertini. We will therefore have a smooth cubic section in
$$
 d=n-2\quad (r=0),\qquad d=n-4\quad (r=1)
$$
variables.

Divide the tuple by $Z$ and use the functions above. Write $y'=v+\sum h_i u_i$, $x=x_0+\sum h_i x_i$ when present, and $w=w_0+\sum h_i w_i$. At the given map $v,x_0,w_0,w_i$ vanish, as do all $x_i$ when present. Indeed each line through $z$ lies in the tangent hyperplane and has zero tangent quadratic. The constant and first-power rows of the cubic solve for $w_0,w_i$ by an invertible triangular derivative at this point. We can eliminate these variables in an étale neighbourhood, or keep their linear leading equations as described below.

Assign weight two to $v,x_0,\tau_i$, weight one to $x_i$ when present, and zero to the other free variables. The eliminated $w_0$ has order at least four and the $w_i$ at least three in this grading. For the constant it follows from the equation at $o$. In the first-power rows, $x^2$ contributes $2x_0x_i$ and terms involving a terminal parameter. In transverse cubics each lowering of degree via the product identity contributes a terminal parameter. Terms involving normals respect the indicated orders, since the coefficient of $w_i$ in its own equation starts with one, and terms linear in $w_0$ have order at least four. Consequently the initial remaining rows, after harmless constant normalizations, are
$$
 \begin{aligned}
 C(u_i)&=0,\\
 P(u_i,u_i,v+\sum_{j\ne i}\tau_j c_{ij}u_j)+x_0 R(u_i)+x_i^2&=0
 \qquad(1\le i\le m).
 \end{aligned}
 \tag{2}
$$
Here $P$ polarizes $C$, $R$ is a fixed quadratic from the derivative of $G$ in the $x$ direction, and the $x$ terms are omitted in rank zero. One may rescale $x_i$ by a nonzero scalar. The coefficients $c_{ij}$ are those in (1) at zero terminal parameters. Indeed the coefficient of $h_i^2$ in $h_i^2h_j$ is $\tau_j c_{ij}$, and products involving three distinct indices contribute no second power.

For precision this is an algebraic degeneration of germs. Give $w_0$ weight four and $w_i$ weight three, take the leading rows of the constant, first, second and third powers at weights four, three, two and zero respectively. The first two sets still solve linearly for the normals with diagonal one, and their elimination leaves (2). The degeneration can be effected on étale coordinate charts by replacing each positive-weight variable by its product with the corresponding power of a parameter and dividing the rows by these powers. More intrinsically, pull the original chart back by this scaling of its étale coordinates, taking the neighbourhood over the original point at parameter zero. Regular functions on that chart with weight-zero coefficients specialize by restriction to the zero coordinate slice. All the indicated divisibilities follow from the displayed product identity and explicit parameter factors. The original point defines a section of this family since all its positive-weight coordinates vanish.

## 3. Geometric ranks of the equations

We count jets of (2), first fixing the smooth base parameters, including the terminal parameters $\tau_i$. The latter are **variables** in (2), so their orders will have a cost. Let $A=k[t]/(t^N)$ and write $b(u)=N-\operatorname{ord}u$ for $u\in A$, with orders capped at $N$. The top-coefficient functional is denoted by $\operatorname{tr}$. Define
$$
 L=\sum_i\operatorname{ord}\tau_i+\sum_e\operatorname{ord}\sigma_e .
$$
Only core edges enter. The orders of the independent smooth coordinates cost $L$ on the smooth base and terminal parameter jets together.

Take a scalar equation by applying $\operatorname{tr}$ to a combination of the two rows in (2) with respective coefficients $A_i,B_i\in A$. Write $b_i=b(B_i)$, $b=\sum b_i$. In rank one the variables $x_i$ occur only as squares and will be counted separately. Denote by $\gamma$ the geometric rank of the symmetric trilinear tensor of the remaining cubic. This is the codimension of the locus of pairs on which contraction against the whole third argument vanishes, as in [the linear bound, §2](../LinearCubicBound/README.md). Linear restriction of any argument can only decrease the geometric rank, by homogeneous intersection in the first two arguments and dropping equations in the third. We can thus restrict to the smooth $d$-variable section, setting $x_0=0$ if present, to get lower bounds.

### A diagonal block

For a smooth cubic in $d$ variables the tensor of $\operatorname{tr}(a C(u))$ has geometric rank exactly $d\,b(a)$. It suffices to work at length $s=b(a)$ and remove a unit. For fixed first vector $u$ stratify the symmetric matrix $P(u,-,-)$ by its Smith orders $s_1,\ldots,s_d$. The cost of the first vector is at least $\sum s_i$. Indeed at layer $j$ the directions with order greater than $j$ span a free radical summand modulo $t^{j+1}$. Differentiate on pairs in this summand, using the congruence orbit over the truncated ring. The resulting restrictions on the $j$-th variation, once earlier variations are fixed, have rank at least the number of these directions. The diagonal block is contraction with $P$ on their constant subspace. The gradients on any such subspace span at least its dimension, since their projective system has no basepoint. Summing the triangular rank bounds gives the stated cost. This is the full-matrix version of [the prefix argument](../StableCubicTrees/README.md). The second vector then pays $ds-\sum s_i$ for the kernel equations. Taking the first vector zero gives equality.

In particular, when all $B_i$ are zero,
$$
 \gamma\ge d\sum_i b(A_i).
 \tag{3}
$$
When some $B_i$ is nonzero one has
$$
 \gamma\ge2d .
 \tag{4}
$$
Indeed retain just the constant coefficient of $u_i$ and the coefficient of $v$ at order $b_i-1$ for that index. On the smooth section the cubic becomes $aC(u)+cP(u,u,v)$ with $c\ne0$. A linear shift in $v$ removes $aC(u)$, leaving the top-coefficient cubic in length two up to a scalar and invertible rescaling.

### Mixed blocks and the tree

We claim
$$
 \gamma\ \ge\ \frac d2(b-L).
 \tag{5}
$$
Colour the leaves into two sets $I,J$ as in (1). In the first two arguments retain only directions at indices in $I$, and in the third retain only directions at $J$, together with $v$ if $|I|=|J|+1$. After the smooth-section restriction, the resulting tensor is, up to a common scalar,
$$
 \sum_{i\in I}\operatorname{tr}
 \left(B_i P(u_i,u'_i,w_i)\right),\qquad
 w_i=\sum_{j\in J} c_{ij}\tau_j u''_j
       +\text{the optional common vector}.
$$
Without restriction on the $w_i$ its geometric rank is $d\sum_{i\in I} b_i$ by the diagonal calculation. The codimension of their available subspace is at most
$$
 d\left(\sum_{j\in J}\operatorname{ord}\tau_j+
 \sum_e\frac{(a_e-b_e)^2-(a_e-b_e)}2\,\operatorname{ord}\sigma_e\right)
 \tag{6}
$$
by (1). For this assertion lift all parameters to power series of their indicated orders, taking order exactly $N$ for a zero parameter. The étale coordinates admit such lifts. The matrix over power series has the displayed determinant order before multiplying by $d$. Reduction modulo $t^N$ can only decrease the cokernel length. Restricting the third argument loses at most its codimension in geometric rank, since adjoining that many homogeneous bilinear equations restores the unrestricted system.

Choose a random colouring with discrepancy $a_e-b_e$ of absolute value at most one in every subtree, and nonnegative expected discrepancy in every subtree and at every leaf. The full tree has discrepancy zero if $m$ is even and one if $m$ is odd. Recursively give each child of even size discrepancy zero. Among the odd children choose signs uniformly subject to the sum prescribed by the parent. The parity condition permits this, and each odd child has conditional mean the parent's discrepancy divided by the number of odd children. This proves the claimed mean property by induction. Hence every leaf has probability at least one half of being in $I$, and each edge coefficient in (6) has expectation at most one half. Averaging proves (5).

### Number of functionals

For fixed parameters and $B_i$, the locus of $A_i$ giving geometric rank at most $s$ has dimension at most $s/d$. Indeed in the projective closure of this locus its intersection with infinity lies in the diagonal rank-at-most-$s$ locus, by homogenizing the linear tensor family. The rank upper bound is closed since the contraction equations are homogeneous and the dimension of their common zero set is upper semicontinuous by projectivization. At infinity (3) applies. The affine diagonal locus has dimension at most $s/d$ by stratifying the orders. The projective dimension theorem now gives the same bound for the original affine locus, including the case of dimension zero.

The $B_i$ of given orders have dimension at most $b$. By (5) the combined parameter count for the functionals of rank $s$ is therefore at most
$$
 b+s/d\le L+3s/d .
 \tag{7}
$$
For rank zero of the tangent quadratic this will suffice. For tangent rank one we keep the separate square saving below.

## 4. Counting and returning to characteristic zero

Use the specialization and two-difference argument of [the linear cubic bound, §§4–6](../LinearCubicBound/README.md), with the present smooth parameters included. For each fixed length, all estimates on geometric ranks, dimensions of rank strata, orders and the base charts spread to a dense open of a finitely generated integral model over $\mathbb Z[1/6]$. Indeed there are finitely many strata and orders, and violations are constructible by the fibre dimension theorem and projection. We can work on finite-type étale charts with the units in (1) invertible. The smooth base includes the free section choices and any unused marking variables. After shrinking, take a geometrically integral chart for the base data of the initial system, on which the terminal parameters are independent affine variables. One may take open sets in the weight-zero chart and use the whole affine space of the positive-weight coordinates. Include lengths one and two in the same specialization.

Over finite extensions of a closed residue field with cardinality $q$, fix base jets and terminal parameters of the specified orders. The normalized character sum for the cubic variables is $O(q^{-s/4})$ by two differences when the geometric rank is $s$. For tangent rank one the independent square phases in the $x_i$ give the additional factor $q^{-b/2}$, by the ordinary quadratic sum bound and the perfect trace pairing. Constants are uniform at fixed length by the degree bounds on the contraction equations and rank loci. If some $B_i$ is nonzero then in rank zero of the tangent quadratic the sum of absolute values at rank $s$ is at most a constant times
$$
 q^{L+3s/d-s/4}\le q^{L-2}
$$
by $d\ge16$ and $s\ge2d$. In rank one the corresponding bound is
$$
 q^{b/2+s/d-s/4}\le q^{L/2+2s/d-s/4}\le q^{L-2}
$$
by $d\ge14$ and $s\ge2d$. With all $B_i$ zero the nonzero functionals contribute at most $O(q^{s/d-s/4})$ at each rank $s\ge d$, also $O(q^{L-2})$. Summing over the finitely many ranks proves the same error bound.

Let $D$ now denote the expected dimension of the initial system, including its smooth parameters and subtracting the $2m$ equations. Let $D_0$ denote the dimension of the smooth parameter space including the terminal parameters, and $S$ that parameter space. Orthogonality gives the count
$$
 \#J_{N-1}((2))(\mathbb F_q)
 =q^{N(D-D_0)}\#J_{N-1}(S)(\mathbb F_q)+O(q^{ND-2}),
 \tag{8}
$$
where $J_{N-1}$ denotes ordinary jets of length $N$. Indeed the additive dual of each scalar row is parametrized by one trace coefficient in $A$. The $q^L$ factor in the error is absorbed by codimension $L$ of the order conditions on the parameters, and the zero functional gives the displayed main term. The notation on the left means the scheme cut out by (2) on the chosen chart.

For clarity, the smooth factor need not be affine space in this count. Its jet count is exactly $q^{(N-1)D_0}\#S(\mathbb F_q)$. Lang–Weil along splitting extensions gives geometric irreducibility and expected dimension at each length, since the leading coefficient is one and every component has at least the expected dimension. Lengths one and two imply that the singular locus at length one has codimension at least two, by the tangent-fibre dimension argument. In subtracting the smooth-centred jet contribution, multiply the length-one count minus its singular points by $q^{(N-1)D}$. The smooth factor in (8) cancels exactly. Hence jets centred over singular points have count $O(q^{ND-2})$, giving the same dimension bound by Lang–Weil. The dimension and Jacobian-rank conclusions return to characteristic zero by constructibility as in the cited argument. This proves the complete intersection and terminal jet bounds on the initial model.

## 5. The remaining rank case

For a central point of tangent rank at least two, instead weight the terminal parameters positively and leave the tuple coefficients unchanged. On setting these parameters to zero, each leaf attaches at the common point of the contracted tree regardless of the interior parameters. The initial equations give the fixed star of line tuples over a common primitive vector $p$, with the remaining smooth parameters free. This description may be used in homogeneous endpoint coordinates on each leaf. Indeed the choice of the simple zero of $Z$ on each leaf, together with its changes of frame, is precisely the local change from affine pole coordinates back to the linear tuple with a fixed incoming vector. Explicitly, with the common value of $Z$ normalized to one at the attachment, its slope is one scalar per leaf, equivalently the simple zero of this linear section. The other slopes vary freely. Multiplication by the nonvanishing unit frame of $Z$ restores the original common vector. All marked positions and contracted components can be handled in smooth source-coordinate charts.

Restrict to the open where the common point has rank at least two and each line tuple is independent at its centre. The incoming vector costs $N$ and for each leaf the fixed-endpoint estimate costs $3N$, since $\eta=0$. We show the strict gain of two over singular centres. The Gauss map on the cubic is finite. The locus of points of tangent rank at most five has dimension at most five by separability on each reduced component. The same bound holds after taking its image and inverse image under the Gauss map. Centres of $p$ in this latter subset therefore already cost at least two extra parameters.

Elsewhere every point of the same Gauss fibre has tangent rank at least six. For fixed $p$ the incident second vectors satisfy
$$
 T(p,p,q)=T(p,q,q)=f(q)=0.
$$
Their ordinary jets over singular centres cost at least $3N+2$. Here is a direct check on the independent-vector open. Split the tangent hyperplane as $kp\oplus E$ and write $q=zp+v$ there. The residual equations are $Q(v)=T(p,v,v)=0$ and $C(v)=f(v)=0$, with $v\ne0$. If $dQ=0$, then $dC\ne0$ since otherwise the whole projective line is singular in the tangent section. The rank of the quadratic on the tangent hyperplane to $C$ is at least four. If $dQ\ne0$ at a singular point, $dC=-3z' dQ$ for some $z'$. The tangent section $3zQ+C$ has a singular point at $[z'p+v]$. Its rank there is at least six. In a chart normalizing a nonzero coordinate of $v$, split off the pair given by $Q$ and a translate of $z$, leaving the equation of $C$ on $Q=0$ of quadratic rank at least four. Thus in either case there are two smooth equations and a residual hypersurface with at least four squares. Centring on its singular locus forces those four coordinates to vanish at the centre after local splitting. This costs four, and extracting one power of $t$ from them leaves a quadratic equation of cost at least $(N-2)_+$ by the highest homogeneous part in those four variables. This gives the bound as stated.

The bound for singular centres of the fixed leaf fibre persists with a fixed moving $p(t)$ by specializing $p(t)$ to its centre via $t\mapsto\lambda t$. To justify the homogeneous comparison, the centre restriction is the closed cone of deficient Jacobian rank, now allowing dependent second vectors as well. For the constant fibre, the additional dependent centres $v=0$ have the same bound. Indeed order $r\ge1$ of $v$ costs $(n-2)r$ against shortened lengths $(N-2r)_+,(N-3r)_+$, which lose at most $5r$. Induct on the length using the equal-length bound at $(N-2r)_+$ and then dropping homogeneous equations. The case $v\ne0$ is covered by the preceding calculation and smooth lifting. Projectivization therefore gives the claimed specialization bound.

If every constrained second vector is smooth in its fixed fibre, the full star is smooth by the block Jacobian criterion and smoothness of the incoming cone. Thus one leaf gives the gain of two at every remaining singular centre. These estimates give the same complete intersection dimension and singular-centre bound as in §4.

## 6. Passing from the initial system to the original chart

We detail the local argument since a dimension count only on jets whose centres have exactly the given tree need not control all nearby singularities. In each of the two degenerations the specified tuple is a section fixed by the parameter scaling. At every length take the relative jet equations, using only jet directions in the fibres of the parameter, and their closed subsystem where the centre Jacobian of the original number of defining rows has deficient rank. In the special fibre these are exactly the two systems estimated above. The eliminated normal coordinates in §2 give smooth graph equations and do not alter the dimension bounds.

At the constant jet of the given tuple, upper semicontinuity of local fibre dimension bounds the corresponding dimensions for the generic parameter by the dimensions at parameter zero. If the section is absent from the deficient locus at zero, it is absent generically there as well. Away from zero the family is locally the original germ by invertible rescaling of coordinates and rows. Thus in the original germ, writing $D'$ for its expected dimension, every length-$N$ jet component through the given constant jet has dimension at most $ND'$, and the deficient-centre subsystem has dimension at most $ND'-2$ there. These local comparisons are unaffected by the étale coordinates. At length one the number of equations gives a complete intersection and the Jacobian bound gives normality locally.

Finally these estimates suffice for terminality at the point without intersecting infinitely many open sets. By [the contact formula](https://arxiv.org/abs/math/0209392) and [inversion of adjunction](https://arxiv.org/pdf/math/0301164#page=1), a failure of terminality there on the normal complete intersection gives a closed irreducible centre inside its singular locus containing that point, and a length $N$ at which jets centred in that centre have codimension less than two relative to the expected jet dimension. More precisely one can take a divisorial valuation of log discrepancy at most one with that centre, lift the bound to the ambient pair by inversion of adjunction and use a contact component dominating a centre containing the point. To avoid any issue about dominance, work throughout on the ambient scheme localized at the given point, or argue as follows. For the chosen valuation on the complete intersection, every neighbourhood of the point has minimal log discrepancy at most one along its restricted centre. On the ambient pair take a log resolution including the ideal of that centre. Discard the images of all exceptional strata whose closures miss the point. The discrepancy bound is then realized by a divisor over a stratum whose image closure contains the point, by the simple normal crossings calculation of discrepancies. The ambient arcs from this divisor give the deficient contact bound at its order $N$ on the equation ideal, with centre closure containing the point. Equivalently this is the local contact formula over the local scheme. Every such jet component contains the constant jet at the point, since scaling the jet parameter contracts it to the zero section on its projected centres and the component is closed. This contradicts the bound just proved.

Hence the total stack is terminal in smooth charts at the indicated maps. Expected dimension follows from the $3m+1$ coefficient equations, as in the stable-tree chart calculation. Rational singularities on the coarse space follow by the finite-quotient argument there.

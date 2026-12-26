# The sharp block dimension for schemes of projected discrepancies

Three-dimensional blocks suffice to realize every affine scheme of finite type. Two-dimensional blocks admit an exact classification by equations on products of projective lines. At each closed point their local rings are precisely the localizations at the origin of quadratic monomial quotients, with squares allowed.

We work over an algebraically closed field $k$ in any characteristic. We use the paired blocks of *Projective schemes and compact diagrams from projected log discrepancies*, recalling the argument below. For related realizations by quiver Grassmannians see [Reineke](https://arxiv.org/abs/1204.5730) and [Hille](https://arxiv.org/abs/1505.06008). Here we allow arbitrary linear projection tests supported on at most two blocks, including exact ranks that impose open conditions.

## 1. The model and sharp threshold

Partition the linear forms $V$ on affine $n$-space into a direct sum of $b$ blocks $V_i$, each of dimension $d_i\ge2$. Pair the blocks with fixed linear identifications within pairs. For a normalized divisorial valuation $v$ centred at the origin and $0\ne P\subseteq V$, let $A_v(P)$ be the log discrepancy of the restriction to the function field in a basis of $P$. Use the affine space with those coordinates and retain the scale of the restriction. Require
$$
 A_v(V)=n+b,\qquad A_v(V_i)=d_i+1,\qquad
 A_v(\operatorname{diag}(V_i,V_{i'}))=d_i+1
 \tag{1}
$$
for all blocks and pairs $i,i'$. Give finitely many additional tests
$$
 A_v(P)=\dim P+e_P ,
 \tag{2}
$$
where each $P$ lies in one block or in the sum of two. Call $e_P$ the excess.

The scheme of solutions uses the intrinsic space of linear forms of value at least two. In $\operatorname{Gr}(b,V)$ with tautological bundle $H$, require for each test the exact rank
$$
 \operatorname{rank}(H\longrightarrow V/P)=b-e_P ,
 \tag{3}
$$
using excess one for the block and diagonal tests. Exact rank $r$ means that all $(r+1)$-minors vanish and the $r$-minors locally generate the unit ideal. Impossible ranks give the empty scheme. Section 2 proves that the closed points correspond to all the divisors solving (1) and (2). Scheme structure means these determinantal conditions throughout.

**Theorem 1.** If $d_i=2$ for all $i$, the resulting schemes are exactly the following subschemes of finite products of projective lines, up to isomorphism. Use any finite collection of the rules below, writing $x_i$ for a point in the $i$th factor and $l_i$ for a nonzero linear form on its two coordinates. Forms can be chosen anew at each rule.

* Require $l_i(x_i)=0$ or require $l_i(x_i)\ne0$.
* Impose the single equation $l_i(x_i)l_j(x_j)=0$, allowing the two factors to use the same variable and different or equal linear forms.
* Delete the closed set where $l_i(x_i)$ and $l_j(x_j)$ both vanish.
* Delete a projective isomorphism graph $x_j=F(x_i)$ between distinct factors.

With only excess-one proper tests the same classification holds omitting the last rule. In particular its possible local rings at closed points, up to isomorphism, are exactly
$$
 \left(k[u_1,\ldots,u_m]/(u_i u_j \mid \{i,j\}\in E)\right)_{(u_1,\ldots,u_m)}
 \tag{4}
$$
where $m\ge0$ and $E$ is any graph on these indices allowing loops, which impose $u_i^2=0$.

**Theorem 2.** Every affine scheme of finite type over $k$ occurs with all $d_i=3$ and excess one for every test except the total test. Every proper projection tested uses at most three independent forms. The construction applies over all characteristics with the same data using only $0,1,-1$ in bases of the projections for any fixed system of equations over $\mathbb Z$, interpreted after base change.

Consequently three is the least block bound for affine universality in this model. With no bound on block dimension, every quasi-projective scheme of finite type occurs, again using only excess one in the proper tests.

## 2. Recovering the divisor and the incidence scheme

First, restriction to a nonzero linear projection is divisorial up to a positive integer multiple. Indeed the value group of the restriction is a nonzero subgroup of $\mathbb Z$. For $s=\dim P$ the residue transcendence degree is $s-1$. The upper bound follows by adjoining an element of positive value to lifts of independent residues. The full residue field has transcendence degree $n-1$ and adds at most $n-s$, since a polynomial relation on lifts over the smaller function field can be divided by a coefficient of least value and reduced.
 These $s$ elements generate a rational subfield over which the extension is finite. On it the valuation is a multiple of order at the last coordinate divisor. Normalization in the finite extension gives the same valuation ring by domination at the generic point. Passing to the graph closure over the original affine space retains that point since the coordinates are regular there.

On a smooth space discrepancy in the log convention is at least the codimension of the centre. Take regular parameters at a general smooth point, beginning with equations of the centre. Their volume form has order equal to the log discrepancy when pulled back to a logarithmic differential basis at the generic point of the divisor. A function of value $a$ has differential of order at least $a$ there, by writing it as a unit times the $a$th power of a uniformizer and allowing a logarithmic pole. This proves the bound and also gives $A_v(P)\ge s\min_{u\in P\setminus0}v(u)$. For a normalized divisor equality with the codimension $c$ forces ordinary order at the centre. In codimension one use domination. Otherwise blow up the centre where smooth. The discrepancy decreases by $(c-1)$ times the positive value of the exceptional divisor by the blowup Jacobian. The new centre must therefore be the entire exceptional divisor.

Under (1) each block has least value one since $2d_i>d_i+1$. Blow up the origin and let $C\subset V^*$ be the affine cone on the centre in the exceptional projective space. The discrepancy bound on the blowup gives
$$
 n+b\ge (n-1)+1+\operatorname{codim} C.
$$
For a projection of least value one the closure of the projection of $C$ is its corresponding cone. This follows by taking the residues of coordinate ratios with denominator of value one, which give the generic direction in a blowup chart. Each block cone $C_i$ is proper since an entire exceptional divisor would give ordinary order, of discrepancy $d_i$. Thus $C\subseteq\prod_i C_i$ forces equality, each cone having codimension one, by irreducibility and the dimension bound. The discrepancy bound is sharp, so the divisor is ordinary order at that centre on the blowup.

The diagonal test projects this product to the sum of the two cones. The image contains a nonzero vector, so this projection too has least value one. The closure of the sum is therefore proper. Being irreducible and containing both hypersurfaces, it equals both. These equal cones are closed under addition and scalar multiplication, hence are linear hyperplanes.

Let $L_i\subset V_i$ be their annihilator lines, equal in pairs. The resulting valuation assigns weight two to a generator of each $L_i$ and one to each complementary basis vector. Indeed in the blowup chart of a complementary variable $z$, the transverse parameters are $z$ and the line generators divided by $z$, and the other ratios are independent residue variables. Distinct coordinate monomials remain distinct in this substitution, so the ordinary order at the centre is the minimum monomial weight. Conversely this construction gives a normalized divisor for every such tuple. Adapt a basis of $P$ to $P\cap H$ for $H=\bigoplus_i L_i$. Its leading forms are independent weight-two variables and independent weight-one combinations, so the restriction remains monomial. The same blowup computation gives
$$
 A_v(P)=\dim P+\dim(P\cap H).
$$
This also holds when all weights agree by scaling ordinary order. This proves the point assertion and recovers $H$ from the values on linear forms.

For arbitrary test schemes the block rank conditions in (3) give line subbundles $L_i=H\cap V_i$. Constant rank here follows from elimination using an invertible minor and the vanishing of larger minors. The lines sum isomorphically to $H$ by checking on fibres. The diagonal condition gives a line subbundle common to the two lines of a pair and hence makes them identical. Thus the paired blocks give independent projective variables, one per pair.

A single-block test of excess one for $P\subseteq U$ imposes $L_U\subseteq P$. In two distinct blocks $U,W$, an excess-one test for the graph of $F:U\to W$ imposes
$$
 F(L_U)\subseteq L_W.
$$
Indeed the quotient map on $L_U\oplus L_W$ is $(u,w)\mapsto w-Fu$ and has exact rank one precisely under this inclusion. This works even when one variable is used twice via its paired copy.

## 3. Plane blocks

For a test on two blocks $U,W$ let $\alpha,\beta$ be the maps from them to $(U\oplus W)/P$. For projective generators $x,y$ of the two lines, (3) means that
$$
 [\,\alpha x,\ \beta y\,]\quad\text{has exact rank }2-e_P.
 \tag{5}
$$
The other blocks simply contribute a direct summand of full rank. A rank-zero condition is a list of unary linear equations. For rank one first impose vanishing of the two-row minors, which are bilinear in $x,y$. Then remove the locus where both columns vanish. The zero locus of each column in its own projective line is empty, a prescribed point or the entire line. Hence this removal is of the permitted type, including unary exclusions. For single-block tests the analogous one-column argument suffices.

Exact rank two is more subtle since it is open. If either column map has rank at most one, a nonzero rank-one column must first avoid its kernel point. If the other map has rank two, its image line at $y$ must avoid that fixed direction, excluding at most one point. Two maps of rank one give only the separate kernel exclusions if their directions are distinct, and otherwise the condition is impossible. A zero map is impossible here.

For two injective maps their image planes are disjoint off zero, meet in a line, or coincide. In the first case the condition is automatic. In the second case exclude the simultaneous pair of preimages of the common line. In the third case rank two requires avoidance of a projective isomorphism graph.

It remains to reduce the closed bilinear equations. Regard each nonzero one as a two-by-two coefficient matrix. At matrix rank one it factors as a product of two linear forms. At rank two its zero scheme is the graph of a projective isomorphism, since for each $x$ the kernel line in the other plane is obtained by applying a fixed invertible linear map to $x$. These statements also apply by substitution if the blocks represent the same variable.

For every connected component of the graph of isomorphism **equations**, retain one variable and eliminate the rest along a spanning tree. The substitutions give isomorphisms on schemes, since a graph projects isomorphically onto its source. Every remaining isomorphism equation in the component becomes an identity or a homogeneous quadratic on one projective line. The quadratic splits over $k$, with multiplicity retained. Other linear and product conditions stay of the stated forms. Excluding a graph after identifying its variables either empties the scheme or excludes the roots of a nonzero quadratic. This proves the asserted list. If all proper tests have excess one then no rank-two open condition on a pair is needed.

Conversely each rule has an immediate implementation. A unary equation uses the one-block test on its kernel line. For a product equation $l(x)m(y)=0$ use the graph of $F(y)=m(y)u$ with fixed nonzero $u$ spanning $\ker l$. The image must lie in the line of $x$, giving exactly the product equation by a two-by-two determinant. For a forbidden simultaneous pair use the hyperplane in the direct sum with defining functional $(l,m)$. The map on the two variable lines must have rank one, which excludes exactly the simultaneous vanishing. This includes a unary exclusion by taking the same variable and form twice. A forbidden isomorphism graph uses excess zero for that graph. Unused factors can be fixed to single points, and incompatible unary tests give the empty scheme.

At a closed point choose local coordinates $u_i$ vanishing there. Open conditions disappear on localization. Every linear factor is a unit or a unit times $u_i$. After eliminating variables killed by individual equations, precisely (4) remains. Conversely impose $u_i u_j=0$ on finite charts by the product rule, using two copies of a variable for a loop. This realizes the entire affine monomial scheme and in particular its local ring at zero. The point case $m=0$ uses an extra fixed line.

Thus nilpotent structure can already be extensive. The nilradical in (4) is generated by loop variables, since killing them leaves a squarefree monomial ideal. If the maximum independent set in the graph induced by loop vertices **ignoring the loops themselves** has size $a$, the nilpotence index is exactly $a+1$. A surviving product uses distinct loop variables and no edge between them, and each such monomial survives localization since multiplication by a polynomial with nonzero constant term preserves its own nonzero coefficient. For instance $m$ loops and no other edges give length $2^m$ at a single point. But $k[t]/(t^3)$ is impossible. Its embedding dimension one would force $m=1$, when (4) is regular or has length two. This proves Theorem 1. $\square$

## 4. Three coordinates implement affine arithmetic

Use all blocks of dimension three. Constrain scalar variables to a fixed two-plane by a one-block test and write them as $[1:x:0]$ in their finite chart. To enforce the chart, use a second block with its variable fixed to a line $L$ and take
$$
 P=\langle(0,1,0)\rangle\oplus L .
$$
The fixed line contributes one to the intersection. Excess exactly one excludes the infinite point. Scheme-theoretically this requires the map of the first line to its quotient by $\langle(0,1,0)\rangle$ to have rank one, an open condition. Constants use single-block line tests.

For scalars $x,y,z$ introduce a fresh variable $[a:b:c]$ in a three-dimensional block. Writing a pair of coordinates for the linear map into the first two coordinates of the target block, impose by graph tests the three inclusions
$$
 (a,b)\in\langle(1,x)\rangle,\qquad
 (a,c)\in\langle(1,y)\rangle,\qquad
 (a,b+c)\in\langle(1,z)\rangle .
$$
They give precisely $z=x+y$, with unique auxiliary line $[1:x:y]$. For multiplication impose instead
$$
 (a,b)\in\langle(1,x)\rangle,\qquad
 (b,c)\in\langle(1,y)\rangle,\qquad
 (a,c)\in\langle(1,z)\rangle .
$$
They give precisely $z=xy$, with auxiliary line $[1:x:xy]$. In either case every fibre has $a\ne0$, since otherwise the first two inclusions force the zero triple. Thus we are on the chart $a=1$ even over nonreduced test schemes. For multiplication the middle inclusion is just $c=by$ and requires no division by $b$.

Take a finite polynomial presentation of any affine scheme of finite type. Evaluate its equations by additions, multiplications and constants and require the output lines to represent zero. On the indicated charts elimination removes every auxiliary coordinate with no extra choices, leaving the exact defining ideal. Integer constants use only $0,1,-1$ and arithmetic. All linear graph maps have entries $0,1$ and the resulting graph projections use bases with those entries. All other projections admit bases with entries $0,1,-1$ for integer presentations. No nonvanishing assumption on the original coefficients in the residue characteristic is needed.

For example a multiplication producing $t^2$ and a second multiplication producing $t^3$ followed by the zero test realize exactly the length-three local ring excluded in Section 3.

## 5. Arbitrary block dimensions

Embed a quasi-projective scheme as an open subscheme of a projective scheme $X\subseteq\mathbb P(U)$, taking $\dim U\ge2$. Use a paired variable line $L\subseteq U$. Successive tensor powers of this line can be required using only excess-one tests. In fact for lines in $U,W$ take a line in a new block $U\otimes W$ and use graph tests for all coordinate contractions to $U$ and $W$, requiring each image to lie in the prescribed line. Locally splitting off the two lines in the factors shows that these tests force the tensor line into the intersection of the two corresponding direct summands, which is exactly the product line. Inclusion between these line bundles is equality since it is an isomorphism on fibres.

Each homogeneous equation for $X$ is linear on an appropriate tensor power of $U$. Impose it by requiring the power line to lie in that kernel. Use positive degrees and skip zero equations. The empty scheme can always be handled by incompatible scalar tests.

Write the excluded closed set in $X$ as a common zero set of finitely many homogeneous forms of one positive degree $D$. One obtains a common degree by multiplying each form by all monomials of the missing degree. Choose linear representatives on $U^{\otimes D}$ and let $K$ be their common kernel. With a fresh fixed line $L_0$ impose excess one for the projection
$$
 K\oplus L_0.
$$
This imposes exactly that the power line avoid $K$, using the same open rank condition as for the finite chart. Hence the construction gives the specified open subscheme without auxiliary choices. This completes Theorem 2. $\square$

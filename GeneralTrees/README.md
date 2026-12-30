# Terminal singularities on the entire genus-zero stable-map stack of a smooth cubic

Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic hypersurface over an algebraically closed field of characteristic zero. Suppose
$$
 n\ge208 .
$$
For every $e\ge1$ and $b\ge0$, the Kontsevich stack $\overline{\mathcal M}_{0,b}(Y,e)$ is integral, locally a complete intersection of dimension
$$
 (n-3)e+n-5+b ,
$$
and has terminal singularities in smooth charts. Its coarse space is integral and has rational singularities.

There is no generality assumption on the cubic and no bound on the tree, degree or number of markings. We have not optimized the dimension hypothesis. Terminality here concerns the stack. We do not assert flatness over the space of prestable sources.

The proof uses two different estimates on the positive components. On a nonconstant component, few marked positions can have a tangent quadratic of rank at most one. We bound the cost of prescribing several initial segments of evaluations there. At a contracted subtree, many adjacent lines can have the same incoming point, so we retain node smoothings and use a mixed cubic system instead. All costs in the proof are codimensions, and a length $N$ jet uses $A=k[t]/(t^N)$.

## 1. Smooth charts and evaluation orders

Use the smooth coefficient charts of [Stable cubic trees, §5](../StableCubicTrees/README.md). In a smooth chart of the prestable curve and its line bundle of nonnegative multidegree, the spaces of sections of that bundle and its cubic power are vector bundles of ranks $e+1,3e+1$. Work on the open of tuples without common zeros giving stable maps. In the smooth ambient space $M$ the cubic gives $c=3e+1$ equations with ideal $J$. Node parameters are independent smooth coordinates on the base étale locally. We work along one central tree type, and can label all components and nodes.

Write $f$ for the cubic with polarization $T$. Given a primitive vector $p\in A^n$, let $h(p)$ denote the second Smith order of
$$
 T(p,-,-)|_{\ker T(p,p,-)}
$$
with zero entries assigned order $N$. At an evaluation of a tuple solving the cubic this order is positive precisely when the projective tangent quadratic at the centre has rank at most one. Multiplication of the vector by a unit leaves the order unchanged. We use these consequences of [the fixed-vertex and prefix estimates](../StableCubicTrees/README.md).

* For fixed primitive $p$ the three equations $T(p,p,q)=T(p,q,q)=f(q)=0$ on a vector $q$ cost at least $3N-h(p)$. Prescribing the first $a$ coefficients of $q$ can reduce the cost on its remaining coefficients by at most $6a$.
* The possible prefixes of length $a$ of primitive vectors with $h\ge a$ have dimension at most $2a$. We may take their Zariski closure $D_a$ in the space of all length-$a$ vectors. This is still of dimension at most $2a$, and is preserved by rescaling the jet parameter by nonzero constants. For $a=0$ there is no constraint.
* A free incoming primitive vector solving the cubic with order $h$ costs at least $N+(n-3)h$.

By [the low tangent rank lemma](LowTangents.md), on a positive component of degree $d$ the number of distinct attachment points with positive $h$ is at most $4d$. This uses that its centre is an actual morphism without base points. The assertion would not follow just from a bound on the dimension of the low-rank locus.

## 2. Several prefixes on one positive component

Fix a component of degree $d\ge2$, a prescribed primitive incoming vector $p\in A^n$ with $f(p)=0$ at one source point, and at most $d$ further points disjoint modulo $t$ from one another and from the first. Their positions and the choices of frames can vary over $A$ and are treated as given. Require prefixes of lengths $a_i\le N$ of the additional vector evaluations to lie in $D_{a_i}$. Put $H=\sum a_i$. We prove that the cost on the remaining $d$ vector coefficients is at least
$$
 3dN+(n-106)H .
 \tag{1}
$$
For $H=0$ the [fixed endpoint theorem](../FixedEndpoint/README.md) already gives full cost. Here are the interpolation and Fourier details for the general case.

Choose a source coordinate $s$ making the first point zero and the others finite units. Write $x=p+sy(s)$ with $y$ of degree at most $u=d-1$. Evaluation of $y$ at the further points is onto by interpolation. Thus specifying the actual prefixes gives an affine subspace of codimension $nH$ in the coefficient space over $k$, while their choices contribute at most $2H$ dimensions. It suffices to show that on any one such affine subspace the remaining equations cost at least $3dN-104H$.

After removing the zero constant term and dividing by $s$, the polynomial to set equal to zero is
$$
 3T(p,p,y)+3sT(p,y,y)+s^2 f(y).
$$
Separate its constant and first coefficient, and call the remaining coefficient tuple $P$, indexed by degrees zero through $3u$ after shifting down by two. Its cubic part is exactly $f(y)$.

Use a scalar functional $\lambda$ on that last coefficient space over $A$, with dual taken over $k$. Write $L$ for its conductor, the least integer with $\lambda(t^L\cdot)=0$. Let $r$ be the rank of the multiplication pairing from degree bounds $u,2u$ to $3u$ followed by $\lambda$. The binary product argument of [Two endpoints, §2](../TwoEndpoints/README.md) gives
$$
 L\le r,\qquad \dim\{\lambda\text{ of rank }r\}\le6r.
$$
It uses only $u\ge1$ and the ordinary jet algebra. For the geometric rank $\gamma$ of the cubic tensor on the translation subspace of our prescribed prefixes, the same weighted argument gives
$$
 \gamma\ge nr/R-2nH,\qquad R=13/2 .
 \tag{2}
$$
Indeed the product estimate of that argument gives weighted stable rank at least $nr$ on the full space, using [weighted stable rank](../WeightedCubicBound/README.md) with product coefficient four and weights $\beta_1=\beta_2+\beta_3=R$. At a stratum computing geometric rank after restriction, the three annihilating subspaces have codimensions $(a,j,j)$ with $a+j=\gamma$ on the restricted space. Their codimensions upstairs increase by $nH$ each, giving a weighted cover of cost $R\gamma+2RnH$. This proves (2). Rank zero of the pairing forces $\lambda=0$.

Work now in the finite-field specializations used in [the linear bound, §§4–6](../LinearCubicBound/README.md). For any fixed length the estimate spreads by constructibility after choosing all data in a finitely generated model. Write $q$ for the field cardinality. Let $\mu_0,\mu_1$ be the scalar functionals on the two separated rows. For the normalized sum to be nonzero both their conductors must be at most $K=\max(L,\max_i a_i)$, taking the empty maximum to be zero. Indeed shifts of the coefficient of $s$ in $y$ by $t^K A^n$ preserve all prefixes and are invisible to $\lambda$. They change the first-degree row by the primitive linear functional $3T(p,p,-)$ on the shift, forcing the claim for $\mu_1$. Shifting the constant coefficient of $y$ next proves it for $\mu_0$ since $\mu_1$ now sees no change. This uses $u\ge1$.

The two-difference estimate bounds the normalized sum by a constant times $q^{-\gamma/4}$, or trivially by one. For $r\le13H$, the number of choices at a fixed rank and conductors is $O(q^{104H})$ since $6r+2K\le104H$. For $r>13H$, by (2) the exponent after summing is at most
$$
 8r-\frac{nr}{26}+\frac{nH}{2}\le104H
$$
since $n\ge208$. All ranks and conductors range over finite sets at the fixed length. Orthogonality gives the required cost $3dN-104H$ by Lang–Weil along splitting extensions and transfer by constructibility. Only an upper bound for dimension is needed. This proves (1).

For a degree-one component with prescribed incoming vector $p$, one further prefix of length $a$ gives cost at least
$$
 3N-h(p)+(n-8)a .
 \tag{3}
$$
Indeed use the vector at that second point as the other endpoint coordinate. The prefix estimate and the fixed-prefix loss of §1 give (3).

## 3. The estimate for several outgoing lines at a contracted subtree

Consider a connected contracted subtree with a designated incoming point $o$ and $m\ge2$ outgoing lines. Each line is attached by one terminal edge to the subtree. There may be additional outgoing attachments on the contracted components or the lines, and arbitrary marked points. Keep those external attachments as marked sections. We will treat the pieces attached there later. In this step allow the terminal edges and all the internal edges of the contracted subtree to smooth. The incoming point is held on a section. Include only the subtree spanned by the incoming point and the $m$ line attachments when smoothing internal edges. Any other contracted pieces can remain unsmoothed, transmitting the value at their initial node.

Work over jets centred at the given unsmoothed type, with primitive incoming vector $p(t)$ prescribed at $o$ and satisfying the cubic. We use this step only when the tangent rank at $p(0)$ is zero or one. Allow one further evaluation on each line at a chosen attachment point distinct from its incoming node. Require its length-$a_i$ prefix to lie in $D_{a_i}$, with $a_i=0$ for no extra restriction, and put $H=\sum a_i$.

The cost including the independent smoothing parameters of this piece, relative to the space of its unrestricted section coefficients with incoming value prescribed and its smooth base parameters, is at least
$$
 3mN+(n-17)H .
 \tag{4}
$$
The base data are free to vary in this estimate. We give the details of the relative argument.

### Specialization and the pole coordinates

It suffices to take $p(t)=p(0)$ constant. To see this, take any irreducible family of the jets under consideration and rescale their jet parameter via $t\mapsto\lambda t$ for $\lambda\ne0$. Each individual jet contracts to its own constant centre. The rescaled family over the punctured parameter line has dimension one greater than the original family, and its closure meets the zero fibre in the allowed open of centres. The zero fibre of that closure has dimension at least the original dimension by the principal ideal theorem. Its points still satisfy the equations, the closed prefix restrictions, and the prescribed constant incoming value. One can work in an open neighbourhood of a general centre throughout, since each contraction keeps that centre. This argument is a dimension bound for the entire family with the specified incoming jet, including its varying smooth base parameters.

Use the pole chart of [Arbitrary core, §§1–2](../ArbitraryCore/README.md) rooted at $o$. We recall the modifications for an incoming value. Choose $Z$ nonzero at $p(0)$ and with simple zeros on the outgoing lines away from all attachments. This is possible locally at any centre, and all estimates are local on such opens. The scalar value of $Z$ at $o$ is fixed and the positions of its $m$ zeros are free smooth parameters. The other coordinates after division by $Z$ have their constant vector fixed, since the functions $h_i$ used there vanish at $o$. Thus the constant equation disappears and one solves $m$ first-power equations for the normal coefficients. The $m$ terminal node parameters are denoted by $\tau_i$ and the remaining internal node parameters by $\sigma_e$.

In the initial degeneration the terminal parameters have weight two. In rank one the direction coordinates $x_i$ along the single square have weight one. The transverse directions $u_i$ have weight zero. The solved normal variables have positive weight. All weight-zero parameters, including the interior smoothing parameters, are retained. The initial system after eliminating the $m$ normals is
$$
 C(u_i)=0,\qquad
 P\left(u_i,u_i,\sum_{j\ne i}\tau_j c_{ij}u_j\right)+x_i^2=0
 \quad(1\le i\le m).
 \tag{5}
$$
Here the square is absent in rank zero. The cubic $C$ has a smooth section of dimension $d=n-2$ in rank zero and $d=n-4$ in rank one, and $P$ is its polarization. The full $u_i$ have dimension $d_0=n-2$ and $n-3$ respectively. In comparison with the cited equations the constant tangent and normal coordinates are zero and there is no column for a free incoming vector.

For use with prefix conditions note that in the initial evaluation at another point of the $i$-th line, the transverse coordinate is a unit times $u_i$. Indeed at zero terminal parameters only the function of this line is nonzero there, and it has a simple zero at the incoming node and a pole at the chosen zero of $Z$. The scalar from the frame is also a unit, and both units are determined by the prior base and $Z$ data. The incoming transverse coordinates vanish. Thus the allowed prefixes of $u_i$ have dimension at most $2a_i$ after taking the image of $D_{a_i}$ under the transverse projection and undoing the unit. This is also valid if the initial rank-one or normal coordinate restrictions are discarded.

For precision in the degeneration, compare jets at each fixed centre of the original piece, where all positive-weight coordinates are zero. Scale the variables by their weights as in the cited pole calculation and divide the first-, second- and third-power equations by their indicated lowest powers. For the closed prefix restrictions take their pullbacks under scaling and at zero parameter use the ordinary specialization of the evaluation, without dividing by any powers. The nonzero fibres identify with the original conditions at that centre. The family of jets fixing the centre has the independent positive grading by powers of $t$, or one may take the closure of each scaled component using its contraction to the constant jet. Consequently the initial fibre bounds the dimension from above. The comparison over varying centres follows by the fibre dimension theorem, since the centres are fixed by scaling and the bound is for the initial system over all such centres. The regular chart functions and the degrees of the leading equations can equally be handled before eliminating the normal coordinates, as in the cited proof.

### The mixed estimate with no constant column

We give the rank count because removing the free column changes the colouring argument. Put
$$
 R_0=\sum_i\operatorname{ord}\tau_i+\sum_e\operatorname{ord}\sigma_e ,
$$
capping all orders at $N$. These independent parameter orders cost $R_0$. For fixed base parameters use the top-coefficient trace to take a scalar combination of (5) with coefficients $A_i,B_i\in A$ for the two respective rows. Write $b_i=N-\operatorname{ord}B_i$ and $b=\sum b_i$. Denote by $s$ the geometric rank of its cubic tensor before imposing any prefixes. Then
$$
 s\ge\frac{d}{3}(b-R_0).
 \tag{6}
$$

Indeed take disjoint index sets $I,J$ of equal size. By restricting the first two arguments to $I$ and the third to $J$, on the smooth $d$-space we obtain diagonal blocks with third variables transformed by $(\tau_j c_{ij})$. The geometric rank of one unrestricted diagonal block is $d b_i$, by the full-matrix Smith calculation of [Arbitrary core, §3](../ArbitraryCore/README.md). The loss is at most $d$ times the determinant order. For an edge $e$ let $\Delta_e$ count $I$ minus $J$ in its descendant leaves. By the minor formula there the resulting inequality is
$$
 s\ \ge\ d\left(\sum_{i\in I} b_i-\sum_{j\in J}\operatorname{ord}\tau_j
 -\sum_e\frac{\Delta_e^2-\Delta_e}{2}\operatorname{ord}\sigma_e\right).
$$
Choose an ordering with every subtree consecutive. If $m$ is even, colour alternately and randomly exchange colours. If $m$ is odd omit one uniformly chosen leaf first, then do the same on the remaining ordered list. Each leaf belongs to either specified colour with probability $\theta=\lfloor m/2\rfloor/m$. A surviving subtree has discrepancy at most one in absolute value. For even $m$ the expected edge coefficient is at most $1/2$. For odd $m$, a subtree originally of even size $k$ has odd remaining size with probability $k/m$, and one of odd size with probability $(m-k)/m$. Both are at most $(m-1)/m$. Random exchange gives expected coefficient at most $\theta$. This proves (6), since $\theta\ge1/3$ and negative lower bounds are automatic.

For fixed $B_i$ the locus of $A_i$ of rank at most $s$ has dimension at most $s/d$ by the same comparison at infinity as in [Arbitrary core, §3](../ArbitraryCore/README.md). At infinity only the separate diagonal cubic blocks remain. It follows from (6) that the overall dimension of functionals at rank $s$ is at most
$$
 R_0+4s/d .
$$
Now fix the actual transverse prefixes. The cubic tensor after the corresponding affine substitution has geometric rank at least $s-3d_0H$. Intersecting the first two arguments with the translation subspaces costs at most $2d_0H$ in codimension, and dropping equations in the third costs at most $d_0H$. The independent square terms may be ignored for a two-difference bound.

After specialization at each fixed length, the total exponent for the absolute normalized sums at rank $s$ is therefore at most
$$
 R_0+4s/d-\max(0,s-3d_0H)/4
 \le R_0+12d_0H/d
 \le R_0+14H .
$$
Here $d\ge16$ and $n\ge208$. As in §2 this dimension estimate on the coefficients and the character bounds give an upper bound on solution dimension by orthogonality, Lang–Weil and constructibility. They are uniform over all fixed prior data for the purpose of the fibre dimension bound, since the argument applies over the algebraic closure of any characteristic-zero field of definition. One can specialize separately at a geometric generic point of each parameter stratum. This counts the $2m$ rows of (5) with a loss of at most $R_0+14H$ in cost. The $m$ eliminated rows give another $mN$. Parameter orders pay $R_0$, and transverse prefixes cost at least $(d_0-2)H$. Since $d_0\ge n-3$, this proves (4).

## 4. Organizing an arbitrary tree

Choose any positive component as root, with a spare smooth point on it for its initial evaluation. Treating this point as an extra freely chosen section is a smooth cover. Orient the tree away from that component. Contracted tails outside the core are left unsmoothed and transmit their initial value. We describe the pieces in the core.

At each outgoing node of a positive component, travel through the connected contracted part immediately beyond it until reaching the first positive components on the different branches. Call these the children at this attachment. For a direct edge there is just one child. Each child has one incoming node in the original tree. Partition the children according to their degrees. The set of degree-one children at this attachment is called the set of lines there. Positive components of larger degree are always treated individually.

We stratify by the orders $h$ at all these attachments on the positive parents, for the fixed length, and by the locus at the centre where the order is positive. The latter choice is just the rank-at-most-one condition at the attachment. The following choice of partial smoothing depends only on those rank conditions **at the centre**, not on the length or the higher orders.

* If the rank at an attachment is at most one and there are at least two lines there, use §3 for this set of lines. The incoming point is the node on the contracted side of the parent edge, which remains unsmoothed. Allow precisely the internal and terminal smoothings specified in §3. The paths for distinct such pieces have no common edges. The other children of this attachment have higher degree. Leave their edges unsmoothed and count them afterwards with the values determined on the moving piece or transmitted by its remaining contracted branches.
* In all other cases keep the intervening contracted parts and the edges to the children unsmoothed. Every child receives the evaluation vector from the parent, up to a unit. Count the children separately. A line costs at least $3N-h$ by §1. The only possible positive loss comes from a **single** line at an attachment of rank at most one.

If an unsmoothed contracted branch is needed for another outgoing value, it simply extends the known section constantly, in compatible frames. These descriptions use the original components as labels for the marked points on the partial smoothing, including the outgoing nodes on the individual lines of a moving piece.

The counts can be performed successively over the smooth bases of the pieces. To detail the parameter issue, cut the source at every node kept unsmoothed. Locally with the branches labelled, deformations preserving these nodes are products of deformations of the pieces with the preimages of the cuts as extra marked sections. Gluing the sections gives the inverse construction. The line bundles glue by nonzero scalar identifications in node frames. These are independent smooth choices, or can be absorbed into compatible trivializations since the dual graph is a tree. One can fix the data of a parent piece and the gluing units before treating a child, and the estimates for the child allow any prescribed incoming jet. Outgoing evaluations on a piece depend only on that piece and the chosen frames. In particular the smoothing parameters whose orders were charged in §3 are counted there and are not fixed in an earlier step. The normalization exact sequence, or direct extension of one prescribed value at a time, gives one initial vector and $e$ additional vectors for the section variables. In the cubic power it gives one initial scalar and $3e$ more rows. The one prescribed incoming evaluation in each piece removes exactly its constant row, since that value already satisfies the equation. These are equalities of the numbers of free variables and rows in these smooth charts.

### Paying the remaining line errors

For each positive component of degree $d$ consider all its outgoing attachment points of positive order $h_j$. Even if a point starts a moving piece and hence has no incoming error to be paid, include it in this list. By §1 there are at most $4d$ of them. Take up to $d$ having the largest orders and let $H_d$ denote the sum of the selected orders on this component. Then
$$
 \sum_j h_j\le4H_d.
$$
Impose the prefix restrictions of §1 at the selected points. The selected points are disjoint modulo $t$ and different from the incoming point. For a line in a moving piece the selected point is precisely the optional evaluation of §3. If none is selected on a given component, put $H_d=0$. The notation is local to the component.

The initial free vector costs at least $N+(n-3)h_{\rm root}$, paying any loss at the incoming end of the root. On degree at least two use (1). On an individually counted line use (3). On the sets of moving lines use (4) with the sum of their selected lengths. After these counts only the losses of the individual incoming line conditions remain. They are at most the sum of the outgoing $h_j$ on their parents. This remains true if an attachment also leads to arbitrarily many higher-degree children, by (1). No loss is counted twice. If $H_{\rm tot}$ is the sum of selected lengths on all positive components, we have proved a cost at least
$$
 cN+(n-110)H_{\rm tot}
 \tag{7}
$$
in the indicated partial smoothing slice over the central stratum. Indeed every selected unit contributes at least $n-106$ before paying the outstanding charges. In applying the estimates one fixes the orders on the actual stratum, retains only the closed prefix restrictions needed at each step and uses the fibre dimension bound on the remaining choices. Allowing extra choices for the earlier piece in its own dimension estimate does not enlarge the later fibre bound on the actual stratum.

## 5. From slices to the stack

We record the centre conditions explicitly. In each labelled tree stratum fix which outgoing attachments on positive components have tangent rank at most one, using a locally closed stratification. If any such attachment occurs then $H_{\rm tot}\ge1$ for every length, so (7) has excess at least two. If none occurs, the slice keeps every node unsmoothed and (7) gives at least the expected cost. The centre conditions and the choice of slice are fixed independently of $N$.

On the smooth slice let $W$ denote the indicated locally closed locus of solutions at the centre. We can work on an open in the ambient chart making it closed near its points. The [contact-locus characterization of minimal log discrepancies](https://arxiv.org/abs/math/0209392) applied at all lengths gives a lower bound of two in the first case, and zero in the second, for the ambient minimal log discrepancy along $W$ with the coefficient ideal given weight $c$. Indeed a jet centred in $W$ and satisfying the equations to length $N$ is exactly the required contact condition on the slice. Every valuation centred in $W$ has positive order on the ideal. Taking the finite stratification for each length in (7) leaves these bounds unchanged.

Each omitted node parameter defines a smooth coordinate divisor. Iterate precise inversion of adjunction from the slice to $M$, retaining all such divisors with coefficient one, as in [the leaf bound, §5](../CubicLeafBound/README.md). They restrict transversely and the coefficient ideal restricts to the actual tuple equations. Removing the divisors therefore adds at least their number to the lower bound along $W$. In particular every tree with at least two nodes gives excess at least two for the ambient contact cost over this stratum, whether or not any attachment had positive order. The same reasoning gives at least one over every nodal stratum. With only one node, or with smooth domain, the [terminality argument for binary maps and one node](../TerminalCubicMaps/TerminalTrees.md) gives the required two over singular centres.

The number of equations and the resulting length-one estimates give a complete intersection of expected dimension in smooth charts. At length two the singular-centre bound gives normality by the tangent-fibre dimension argument. At every length the cost over singular centres excludes extra components by the equation count, and the complete intersection jets are normal by Serre's criterion. [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=1) proves terminality in the charts. The nodal strata have strict excess, so the smooth-domain locus is dense. This locus is irreducible by the [binary coefficient theorem](../BinaryCubicMaps/README.md) and the description by ordered configurations modulo changes of source coordinates. Hence the stack is integral and has the stated dimension. Finite-quotient descent of rational singularities gives the assertion on the coarse moduli space, as in [Stable cubic trees, §5](../StableCubicTrees/README.md).

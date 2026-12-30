# A sharp fixed-source leaf bound and one extra degree on the stack

Let $Y\subset\mathbf P^{n-1}$ be a smooth cubic over an algebraically closed field of characteristic zero, $n\ge9$. We use the notation and hypotheses of [Stable cubic trees](../StableCubicTrees/README.md). The core is the smallest connected subtree of the marked domain containing the positive-degree components. Count a singleton as one leaf.

* The fixed-source jet estimate there holds with up to **$n-2$ leaves** without a rank assumption. This is sharp for that estimate on smooth cubics.
* The same improved leaf bound gives terminal singularities in smooth charts of the stable-map stack. In addition, **all degrees $1\le e\le n-1$** give terminal singularities on the whole stack, allowing any number of markings.
* On these loci the conclusions on integrality and expected local complete intersection dimension of the stack and rational singularities of the coarse space continue to hold. The claim about terminality concerns the stack.

The additional degree uses the motion of a single attaching point under smoothing. Failure of the fixed-source estimate does not imply failure of terminality in the total stack.

## 1. Using both Smith orders

For $B_N=k[t]/(t^N)$ and a primitive vector $p$ write $a\le h$ for the first two Smith orders, capped at $N$, of
$$
 T(p,-,-)|_{H_p},\qquad H_p=\ker T(p,p,-),\qquad \eta=(a+h)/2 ,
$$
where $T$ is the polarization with $f(p)=T(p,p,p)$. We use the step and chain estimates with error $\eta$ proved in [Stable cubic trees, §§2–3](../StableCubicTrees/README.md).

For a primitive vector satisfying the cubic equation over $B_N$, fixing the two orders costs at least
$$
 N+(n-3)h+a
 =N+(n-2)\eta+\frac{n-4}{2}(h-a).
 \tag{1}
$$
In fact in the prefix proof there the first $a$ layers have **zero** restricted matrix, so one can use the whole rank-$(n-1)$ hyperplane for the derivative on these layers. Here are the details. On the first $h$ layers fix the symmetric Smith stratum and a diagonalizing basis at the point. The derivative of the matrix on pairs in the last $n-2$ directions vanishes modulo $t^h$ by differentiating the congruence orbit. All pairs in the full basis have derivative zero modulo $t^a$. For the latter one only needs the vanishing of all entries there. The linear restrictions on the variation at each successive order have diagonal block the constant derivative on the indicated subspace, since the local frame of the moving hyperplane can be chosen regularly. The last $h-a$ layers thus have rank at least $n-2$ each by the cited prefix argument.

For the first $a$ layers when $a>0$, put $z=p\bmod t$. The tangent quadratic is zero on $H_z$. Write $H_z=kz\oplus E$. The cubic $C=f|_E$ is smooth projectively, since the entire tangent section is given by $C(v)$ in coordinates $xz+v$. A nonzero singular vector of $C$ would give a whole singular line in that section, impossible by finiteness of the projective gradient. For variations $\delta\in H_z$ the derivative on $E$ is $T(\delta,-,-)|_E$, since the frame correction terms vanish on such variations. This has rank at least $n-2$ as a map of $\delta$ because the gradient quadrics of $C$ have no common projective zero. On the radial pair $(z,z)$ the full derivative is $-3T(z,z,\delta)$ by differentiating membership of both vectors in the moving hyperplane. This gives one extra independent condition. Hence the first $h$ layers cost at least $(n-1)a+(n-2)(h-a)$. Smooth lifting of the cubic beyond that prefix costs another $N-h$, proving (1), also for empty prefix.

At a fixed nodal source choose a core node with **largest $\eta$**. Its vector pays the cost in (1). As in [Stable cubic trees, §4](../StableCubicTrees/README.md), root at this node and count chains outward, continuing through one child and beginning new chains on the others. Each chain ends at a different positive-degree leaf. The total error is at most the leaf count times $\eta$. Thus $n-2$ leaves are allowed. A singleton core is covered directly by the binary coefficient theorem.

Consequently the fixed-source ambient pair with the coefficient ideal taken with weight $3e+1$ is log canonical on the open set of tuples without common zeros. The same smoothing and terminality arguments as for the original leaf bound apply. More explicitly, the fixed-fibre dimensions and the number of equations give a flat complete intersection in smooth base charts. At centres with at least two nodes keep two node divisors in successive applications of inversion of adjunction. The resulting contact estimate gives an excess of two over the expected cost at every length there. At one or zero nodes use the [terminality argument for stable-map charts](../TerminalCubicMaps/TerminalTrees.md), unchanged since it handles these sources without a leaf restriction.

## 2. Sharpness on a fixed source

Take a cubic with a point of zero tangent quadratic. For instance, in coordinates $(x,w,v)$ with $v$ of dimension $n-2$, take
$$
 x^2w+w^3+\sum v_i^3=0,\qquad [z]=[1:0:0].
$$
The derivatives have no common projective zero, and on $w=0$ the equation is independent of $x$. Take a degree-zero central component with $m\ge3$ distinct attachments to degree-one leaves. This is a stable-map domain whenever the leaves map by lines and the centre is constant.

In the tuple parametrization the shared root vector is a nonzero multiple of $z$. This choice costs $n-2$ beyond the cubic condition on that vector. Each leaf then requires its second vector $q$ to be independent of the root, in $w=0$, and to satisfy $\sum v_i^3=0$. These are exactly two conditions instead of the expected three, since the quadratic polar vanishes identically on the hyperplane. The independent choices exist and have dimension $n-2$ on each leaf. Thus the excess dimension at length one over the expected answer is at least
$$
 m-(n-2).
$$
It is positive for $m=n-1$. In particular the extra degree below cannot be obtained simply by imposing the expected codimension on every fixed-source fibre.

## 3. Moving one leaf

It remains to treat $e=n-1$ with more than $n-2$ leaves. Necessarily there are $n-1$ positive components, all degree-one leaves, and all other components are contracted. Choose one leaf, ignoring any attached contracted tails outside the core. Its adjacent component in the core is contracted. In fact a contracted vertex of valence two in the core may occur because of markings or tails. We first explain how to arrange a branching vertex directly adjacent to the moving leaf.

For the moment suppose the adjacent component has at least two other core branches. Keep all node parameters except that one equal to zero and allow its smoothing parameter $\tau$ to vary. Work in a smooth local base chart, including the moduli of the fixed combinatorial pieces as further parameters. The chosen degree-one component and its contracted neighbour form a family of total degree one. Their bundle has two sections forming a basis of the direct image and the complete linear system gives a map to a projective line. It contracts the degree-zero component at $\tau=0$. Every other positive-degree leaf is attached through a contracted tree at one of the other core branches of this pair.

In a local trivialization, choose one of these remaining branches as reference. Write $p$ for its vector and $q$ for the complementary coefficient in a basis so that the moving pair is described by the binary linear tuple $p+u q$. The values transmitted to the other branches, up to unit factors, are
$$
 p_j=p+\tau c_j q
 \tag{2}
$$
where $c_j$ is zero on the reference branch and the differences $c_i-c_j$ are units for distinct branches. The branch points need not have fixed moduli. These assertions concern regular local parameters on the base.

To justify (2), use disjoint marked sections for the attachment points on the contracted neighbour. Trivialize the projective line of the complete linear system so their common image at $\tau=0$ is in a finite affine chart. The difference of any two affine images vanishes along $\tau=0$. Its first-order derivative in the smoothing direction is nonzero. Indeed use local coordinates $xy=\tau$ at the smoothed node with $x$ on the contracted component and $y$ on the degree-one component. The affine map on the latter has a nonzero linear term $b y$ at the node. On the contracted component away from the node the first variation of the map is a regular function with a simple pole at that node, of principal part $b/x$. This follows by substitution $y=\tau/x$ modulo $\tau^2$ after subtracting the constant image. Terms divisible by $xy$ give only regular contributions. Changing the lifts of points on the contracted component has no effect since the constant map has zero differential there. The variation is therefore a degree-one rational function on that projective line, separating any two distinct attachment points. This proves the unit assertion. Translating the affine coordinate by the reference image gives (2). The two coefficient vectors remain independent at the centre because the degree-one leaf maps by a line.

The cubic equations on the moving pair are the four binary coefficients of $f(p+u q)$. Indeed the natural map from the third symmetric power of the two sections to the sections of the cubic power of this line bundle is an isomorphism on the central fibre and hence locally, by base change. On the central fibre this follows by restriction to the degree-one component, since the other section is then determined by its value at the node. Over the unsmoothed contracted branches the incoming vector determines the section everywhere on that contracted part. Each remaining degree-one leaf supplies three additional cubic coefficients, with its initial value already determined.

If the chosen leaf has intervening valence-two vertices in the core, take the whole path from that leaf to the first branching vertex, including both ends. Such a branching vertex exists because there are more than two leaves. Allow precisely the nodes on this path to smooth, keeping all nodes outside it unsmoothed. This connected subcurve still has total degree one and the same complete-linear-system description. In (2) now put
$$
 \tau=\prod_{\nu\ \mathrm{on\ the\ path}}\tau_\nu ,
$$
where the product is over edges and $\tau_\nu$ are the independent node parameters. To see the unit assertion, the difference of any two relevant images vanishes exactly on the union of those coordinate divisors. If a path node remains, the two points belong to the same connected contracted part. If all path nodes smooth, the two points are distinct on a line mapped isomorphically by the complete linear system. At the generic point of each coordinate divisor only that node remains on the path and the preceding first-order argument gives multiplicity one. Factorization in the regular local ring gives the formula. Additional contracted tails away from the core supply no choices of sections. This procedure treats markings directly.

## 4. Counting on the partial smoothing

Work in the slice just described and let a jet of length $N$ be centred where all path parameters vanish. Use $L=\min(N,\operatorname{ord}\tau)$. The path parameters cost at least $L$ upon fixing this truncated order, since one may stratify by the individual orders, whose sum is at least $L$. We take their coefficients and all the other base data first. The reference branch in (2) may now be chosen to maximize $\eta$ among the branches. Indeed the basis change can be made for any branch, and only finitely many choices are involved. The vectors are primitive at the nodes. Unit rescaling at a node does not change the Smith orders. Use $a,h,\eta$ for the orders and error at $p$.

The root cubic costs at least $N+(n-3)h+a$. The three additional equations for the moving line cost at least $3N-\eta$. For each other leaf the initial point is some $p_j$ in (2) and the remaining three equations cost at least $3N-\eta(p_j)$. These are the fixed-vertex estimates of [Stable cubic trees, §2](../StableCubicTrees/README.md). When counting the moving line we may drop the branch restrictions for its dimension bound, then use the actual branch errors on each stratum of the map to the chosen line. There are $n-1$ errors including that of the moving line, all at most $\eta$.

If $L\ge a$ then
$$
 (n-3)h+a+L\ \ge\ (n-1)\eta ,
$$
by $h\ge a$ and $n\ge9$. Thus all errors are covered.

If $L<a$, the centre $z$ of $p$ has zero tangent quadratic. At every other branch $j$ the first two Smith orders of $p_j$ both equal $L$. Indeed the restricted matrix at $p$ vanishes modulo $t^a$, and its first change at order $L$ is the derivative in the direction $q(0)$ times a nonzero scalar, since $L\ge1$. On the complement $E$ used in §1, this derivative is $T(q(0),-,-)|_E$. The vector $q(0)$ belongs to $H_z$ by the first polar equation. Its projection $v$ to $E$ is nonzero by independence, and $C(v)=0$ by the moving-line equation. The form $T(v,-,-)|_E$ has rank at least two. Indeed $v$ is isotropic for it and pairs nontrivially with some vector by smoothness of $C$. This proves the Smith assertion using any regular local frame of the hyperplane. At least one other branch exists and carries a positive leaf. Hence one of the errors is at most $L$, and the sum is at most $(n-2)\eta+L$. Formula (1) and the parameter cost again cover it.

We have proved a cost of at least $cN$ including the parameter restriction, where $c=3e+1$. This is a bound on the partial smoothing slice over the indicated centres. It uses the moving parameter cost only once, regardless of the number of edges on the selected path.

## 5. Passing to the total stack

Let $M$ be a smooth ambient coefficient chart with base the prestable marked curve and line-bundle chart as in [Stable cubic trees, §5](../StableCubicTrees/README.md). Let $J$ be its coefficient ideal. Denote the partial smoothing slice by $M_0$ and the omitted node divisors by $H_1,\ldots,H_b$, so $M_0$ is their transverse intersection. Let $W$ be the locus of solutions with all nodes still present in this local chart, including the path nodes. Work locally with the nodes labelled.

The preceding cost estimate gives
$$
 \operatorname{mld}_W(M_0,(J|_{M_0})^c)\ge0
$$
by the [contact-locus formula](https://arxiv.org/abs/math/0209392). Indeed it bounds every length-$N$ jet with centre in $W$ and order on the ideal at least $N$. It suffices to bound the discrepancy along these centres. Successive applications of precise inversion of adjunction to the smooth coordinate inclusions give
$$
 \operatorname{mld}_W\left(M,J^c\cdot\mathcal O_M(-H_1-\cdots-H_b)\right)\ge0 .
$$
Each node divisor retained when passing up through the slices restricts transversely, and the equations restrict to the actual coefficient ideal. The restrictions are nonzero ideals as the coefficient equations do not vanish identically on a space of unrestricted tuples. Thus the cost in the full chart of jets centred in $W$ satisfying the equations is at least $cN+b$. There are at least $n-2$ edges outside the chosen path, one at each other positive-degree leaf. In particular $b\ge2$.

This covers the only remaining type of domain in degree $n-1$. The argument is local on the finite stratification by source type. At all other centres apply §1 and the previous smooth-source and single-node estimates. At length one the number of equations and these dimension bounds give a complete intersection of expected dimension. No component can be confined to the nodal boundary, since the nodal strata have strict excess by the node-divisor counts, including a gain of at least one at a single node. The smooth-source open is irreducible by the binary coefficient theorem and the usual description with distinct markings and changes of source coordinates. At every length the jets over singular centres have excess cost at least two. The length-two tangent-fibre estimate gives normality of the chart by Serre's criterion. The equation count excludes extra jet components and the complete intersection jet schemes are normal by smoothness over smooth centres and the same codimension bound. Thus [Ein and Mustaţă, Theorem 1.3](https://arxiv.org/pdf/math/0301164#page=1) gives terminality on smooth charts. The finite-quotient argument of [Stable cubic trees, §5](../StableCubicTrees/README.md) gives rational singularities on the coarse space.

The proof for this extra degree makes no flatness assertion over the prestable-domain base. In fact §2 shows why such an assertion could fail even though the total space has terminal singularities.

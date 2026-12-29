# Trees with two missing leaves

**Main result.** At two arbitrary nonleaf sites of a tree omit the leaf attached at every other vertex. The resulting tree is distinguished from all trees by its ordinary chromatic symmetric function. The last two sections prove the unrestricted statement for this family. The earlier sections derive the necessary observations and give shorter arguments under extra hypotheses.

## Short side branches

Let $K$ be a finite tree. Choose distinct vertices $a,b$ of degree at least two. Attach one extra leaf to each vertex except $a,b$, forming $T$. Let $h$ be the distance between $a,b$ in $K$. Call the components left on removing the vertices of the $a,b$ path the side branches, rooted at their points of attachment inside each component.

**Theorem.** If every side branch has at most $h$ vertices, then the ordinary chromatic symmetric function of $T$ determines $T$ among all trees. The number of branches, their shapes and their attachment positions are unrestricted. The size bound is recognizable from the same invariant.

In this setting two sites without leaves together have the same weight as a single site with a leaf. Even retaining the parity of every component misses this coincidence. We use a change of coordinates that puts the error into a particular quadratic term. The argument is related to the uniform leaf attachments in [Orellana and Tomba](https://arxiv.org/abs/2611.18940). It gives a reconstruction criterion for trees with two exceptions.

## Seeing the initial data

For a tree $G$ let $U_G$ sum over all spanning subforests, with a factor $x_j$ for each component of order $j$. This information is equivalent to the chromatic symmetric function. Power-sum inclusion-exclusion on monochromatic edges supplies the sign $(-1)^{n-r}$ for a forest with $r$ components on $n$ vertices.

Here the tree of nonleaves is precisely $K$. For any rival tree we can read the multiset of weights of its nonleaves, where each weight is one plus the number of incident leaves. We give the argument for this leading-partition rule, related to the star basis of [Gonzalez, Orellana and Tomba](https://arxiv.org/abs/2404.06002).

Use the triangular coordinates $Y_j=\sum_{i=0}^{j-1}\binom{j-1}{i}x_1^ix_{j-i}$. Fix a forest on the nonleaves. A component of $r$ nonleaves of total weight $w$ gives, on summing over its incident leaf edges,

$$
\sum_{i=0}^{w-r}\binom{w-r}{i}x_1^ix_{w-i}
=\sum_{i=0}^{r-1}(-1)^i\binom{r-1}{i}Y_1^iY_{w-i}.
$$

This follows from $(1+t)^{w-1}(1-t/(1+t))^{r-1}=(1+t)^{w-r}$. Compare partitions sorted in decreasing order lexicographically. The least term on the right pools all excess over one in one part, leaving $r-1$ ones. This strictly increases the original partition of that component unless at most one vertex there has weight greater than one. Adjoining a common multiset preserves these comparisons.

The coefficient of the initial partition is therefore the alternating sum over forests on nonleaves that connect no two vertices of weight greater than one, with sign $(-1)$ per retained edge. Identifying all vertices of weight greater than one gives a multigraph in which precisely those edge sets are acyclic. Every edge of the original tree of nonleaves has on each side a vertex of weight greater than one. Thus the multigraph is bridgeless. For a bridgeless multigraph the alternating sum over acyclic subsets is nonzero of sign $(-1)^{|V|-\#\text{components}}$. Indeed bridges give zero by toggling and loops may be ignored. For a nonloop nonbridge, deletion minus contraction gives the sum. Deletion preserves rank and contraction lowers rank by one while preserving bridgelessness, proving the assertion by induction. Thus the initial partition is the least one present.

Consequently every rival has two bare sites and all its other nonleaves carry one leaf apiece.

## Separating the error

Use fresh coordinates

$$
E_r=\sum_{i=0}^r\binom ri x_1^i x_{2r-i}\quad(r\ge1),\qquad
O_r=\sum_{i=0}^r\binom ri x_1^i x_{2r+1-i}\quad(r\ge0).
$$

These are independent triangular coordinates, with $O_0=x_1$. For a component of a forest on $K$ containing $r$ ordinary sites and $j$ bare sites, summing over leaf edges gives

$$
j=0\colon E_r,\qquad j=1\colon O_r,\qquad j=2\colon E_{r+1}-O_0O_r .
$$

The last formula follows by Pascal's identity. Accordingly the degree zero part $Q$ in the $O$ variables comes only from forests joining the bare sites. In the degree two part, the terms free of $O_0$ come only from forests separating the sites.

In particular the sum of coefficients of the monomials $O_iO_j$ with $i,j>0$ and no $E$ factors is exactly $h$. Indeed these are the single cuts on the path, and each endpoint has a neighbor off the path. Coincident indices are counted using ordinary monomial coefficients.

Contract the entire path to a vertex $c$ of weight $h$ and give the remaining vertices weight one. Then $Q$ is precisely the weighted forest polynomial of this tree in the $E$ variables. The path has $h-1$ ordinary sites, explaining the shift by one.

**Detection.** Every side branch has order at most $h$ if and only if no monomial of $Q$ has two factors of index strictly greater than $h$, counted with multiplicity. In one direction every component missing $c$ lies in one branch. In the other, cut just the attachment of an oversized branch. The side containing $c$ includes at least one further branch since the original endpoints both have off-path neighbors. Both sides therefore have weight greater than $h$. There is no cancellation in $Q$.

Under the criterion, the factor for $c$ always has *largest* index. Ties are harmless. In each monomial of $Q$, designate any one largest factor $E_t$. Replacing it by $E_t-O_0O_{t-1}$ gives the entire contribution of the joined forests to $U_T$. Subtract this from $U_T$ in the new coordinates. The remainder counts every separated forest, including isolated bare sites, with $O_r$ marking one bare site and $E_r$ none.

We now possess the full forest polynomial of $K$ recording, for every component, its order and its number of bare sites. In the separated terms $O_r$ has order $r+1$. In $Q$ the designated $E_t$ has order $t+1$ and two bare sites. Each other $E_r$ has order $r$ and no bare sites.

## Why two identical marks suffice

Here is the reconstruction step in full. Give both bare sites an identical mark. Put $s=1-z$ and assign each vertex weight $s y$ with a further factor $u$ if marked. For a connected set $A$ let $M(A)$ multiply these weights and let $\partial A$ count its boundary edges. The marked forest data give

$$
C_j=\sum_{A\text{ connected with }j\text{ marks}} M(A)z^{\partial A}.
$$

Indeed, select a component with $j$ marks, counting multiplicity. Give it its $y,u$ powers, give each unselected component $z/s$ and multiply the whole expression by $s^{|K|}$. A complementary tree of order $d$ sums over its subforests to $(z/s)(1+z/s)^{d-1}=z/s^d$. The same procedure selecting an unordered pair of one-mark components gives $D$, in which the power of $z$ counts the complementary trees after removing both sets.

For a rooted tree $F$ let $S_F$ be the analogous connected-set sum restricted to sets containing the root, with boundary in $F$. For child subtrees $H$ one has

$$
S_F=M(\{\mathrm{root}\})\prod_H(z+S_H).
$$

As in the rooted factorization method of [Burghart](https://arxiv.org/abs/2302.08394), this polynomial determines the rooted marked tree. Each factor $z+S_H$ is Eisenstein at $z$ in $\mathbb Q(u)[z][y]$. Modulo $z$ only the whole-tree term survives, and the constant coefficient in $y$ is $z$. Over $\mathbb Q(u,z)$ normalize each such irreducible factor to constant term $z$. The scalar and power of $y$ left over recover the root monomial, and recursion gives all child trees.

Starting at $a$, write $g_i$ for the monomial of each path vertex multiplied by $z+S_F$ over its attached branches. Then $W=C_2=\prod_i g_i$ recovers all side branches as a multiset by factorization. From $C_0$ subtract for each branch $F$ its connected-set sum plus $(z-1)S_F$, accounting for the attachment edge. Denote the remainder by $I$. It is $z^2$ times the sum of products on all nonempty strictly interior intervals.

Let $P,R$ be the sums of products on nonempty proper prefixes and suffixes respectively. Then

$$
P+R=C_1/z,\qquad
PR=(D-hW)/z+hW+WI/z^2.
$$

For the second identity, disjoint segments with a gap contribute to $D$ with one extra factor $z$ from the intervening tree. Adjacent segments have $h$ possible splits, each contributing $W$. Overlapping segments in $PR$ correspond bijectively to nonempty interior intervals and contribute $W$ times the product on the overlap. This proves both formulas.

The quadratic with these symmetric coefficients determines the unordered pair $P,R$. Either $W+zP$ or $W+zR$ now reconstructs $K$ rooted at a marked vertex, including both marks. Attaching the leaves recovers $T$.

## Boundary of the argument

An oversized branch defeats the largest-factor rule. Cut all attachments to the path and retain all edges within each branch and on the path. The factor for the path is then $E_h$ while some other factor is larger. This only obstructs that particular rule. It does not exhibit two trees with the same invariant.

# Arbitrarily large branches at the two ends

This extends the two-missing-leaves theorem in a different direction. Use the same tree $T$, core $K$, bare sites $a,b$, distance $h$ and coordinates $E_r,O_r$ as in the preceding proof.

**Theorem.** Suppose $h\ge 2$ and every interior vertex on the path from $a$ to $b$ has degree two in $K$. Then the ordinary chromatic symmetric function determines $T$ among all trees. Both endpoints may have unrestricted numbers of extra branches, of arbitrary orders and shapes.

We first verify the hypothesis from the invariant, so a rival cannot avoid it. Write $n$ for the total weight in the contracted tree of $Q$. As $h\ge2$, the coefficient

$$
[E_{h+1}E_1^{n-h-1}]Q
$$

counts the degree of the contracted vertex. Its component must be the one of weight $h+1$, so precisely one incident edge survives. Thus this coefficient counts all side branches.

In the quadratic part of the forest polynomial, the coefficient of $O_0^2$ is precisely the ordinary forest polynomial in $E$ of $K-\{a,b\}$. Indeed, a joined correction is $-O_0O_r$ with $r\ge h-1>0$. Thus only separated forests isolating both sites contribute. The lowest total degree in $E$ of this coefficient counts the components of $K-\{a,b\}$. These are all endpoint branches and one tree containing the interior of the path. Consequently all branches attach at the endpoints exactly when this lowest degree equals the preceding displayed coefficient plus one.

For the proof let $L_d$ be the forest polynomial in $E$ of the path on $d$ vertices, with $L_0=1$. At endpoint $a$, take its side after deleting the first path edge. In every spanning subforest of that side give the component containing $a$ the value $y^r$ for its number $r$ of ordinary vertices. Give every other component of size $t$ the value $E_t$. Sum to get $A(y)$. Define $B(y)$ analogously at $b$. These two polynomials need not be known.

Now take the **whole quadratic part** in $O$, and substitute $O_r=y^r$ including $O_0=1$. Call this observable $D(y)$. We claim

$$
D(y)=A(y)B(y)
\left(\sum_{i,j\ge0,\ i+j\le h-1} y^{i+j}L_{h-1-i-j}
-y^{h-1}\right).
$$

For separated forests, let $i$ and $j$ count the interior path vertices connected to $a$ and $b$ respectively. The remaining interval carries an arbitrary forest, including the empty interval when exactly one path edge is cut. All branch choices are independent and give the factors $A,B$. Joined forests contribute the negative correction. Both endpoint components merge with all $h-1$ interior vertices, and hence their correction after this substitution contributes exactly $-y^{h-1}A(y)B(y)$.

The coefficient of $y^{h-1}$ in the parenthesis is $h-1$, so the parenthesis is nonzero. Division thus determines $A(y)B(y)$ without identifying either factor. In the product $y^{h-1}A(y)B(y)$, the coefficient of $y^r$ is the forest data of the unmarked components when the two sites are joined with exactly $r$ ordinary vertices. Consequently this product gives the complete joined data, with no largest-component rule. Its coefficients also give the correction to add back as $O_0O_r$ to the quadratic part to recover all separated terms. The two-mark reconstruction in the preceding proof now applies.

The cancellation at $h=1$ is exact. Interior attachments also change the argument, since a branch at an interior vertex can contribute to the intervening forest in one split and to an endpoint component in another.

# Removing the size restriction at both ends

The two-missing-leaves theorem admits a stronger version for $h\ge3$. We continue with the same notation. Let $e$ be the total order of all side branches attached directly at $a,b$. Delete the endpoints and those branches, leaving the middle tree $C$ of order $m$. The $k=h-1$ interior path vertices lie in $C$. Their side branches are called interior branches.

**Theorem.** Suppose $h\ge3$. Endpoint branches can be arbitrary. If every interior branch has order strictly less than $h+e$, then the chromatic symmetric function determines $T$ among all trees. The hypothesis is recognizable. In fact, even without the size bound, one can recover the multiset of rooted endpoint branches, pooled across both ends, and the order profile of the interior branches described below.

## Factorization of the quadratic term

Use the same diagonal substitution $O_r=y^r$ on the degree two part, giving $D(y)$. For a rooted branch $F$ write

$$
H_F(y)=U_F(E)+\sum_{\text{forests of }F}
y^{|\text{root component}|}\prod_{\text{other components }B} E_{|B|}.
$$

The summands describe cutting or keeping the edge of attachment. Let $B(y)$ be the product of these factors for all endpoint branches. For each of the $k$ interior path vertices let $g_i$ be $y$ times the analogous product over its own branches. Put $W=\prod_{i=1}^k g_i$. For a nonempty interval $J$ of interior positions let $C_J$ be the subtree on those positions and their full side branches. Then

$$
D(y)=B(y)P(y),\qquad
P(y)=kW+\sum_{J\ne\varnothing\text{ interval}}
U_{C_J}(E)\prod_{i\notin J}g_i .
$$

Indeed, for separated sites, the path vertices in neither marked component form the interval $J$. An empty interval gives $h$ possible path cuts, each with contribution $B W$. The joined correction subtracts exactly one $B W$.

Give $y$ weight one and $E_j$ weight $j$. Each $H_F$ is homogeneous of weight $|F|$, monic linear in $E_{|F|}$, hence irreducible, and monic in $y$. Likewise $P$ is homogeneous of weight $m$, monic linear in $E_m$ from the full interval, and has leading coefficient $k$ in $y$. Normalize each irreducible factor by making the coefficient of the variable of its full weight one. Since $k\ge2$, the factor $P$ is uniquely identified and we know $B$, $e$, $m$ and all endpoint factors.

Each $H_F$ determines $F$ as a rooted tree. Its positive-degree part in $y$ equals $y$ times the product of the analogous factors at its child branches. Factorization and recursion give the claim.

## Measuring the interior branches

For $1\le j\le m$, let $r_j$ count edges of $C$ off the path for which the side away from the path has order $j$, including the edges attaching the interior branches. Let $c_j$ count nonempty interior intervals with $|C_J|=j$. Then

$$
[E_j y^{m-j}]P=k r_j+c_j.
$$

In $W$ exactly one unmarked component requires exactly one cut in the attached branches, including possible cuts of attachment edges. In an interval term the gap already contributes at least one component. Hence it must stay whole and all outside branches must stay attached. This proves the formula.

Each starting position supports at most one interval of order $j$, so $c_j\le k$. Equality requires every position with its own branches to have order $j$. Indeed the last position must already do so, and backward induction forces the same at each preceding position. Thus $r_j$ is the quotient rounded down on division by $k$ except possibly at the single index $j=m/k$ when integral.

To determine this last value use the two-factor part of $Q$, of total weight $n=m+e+1$. The coefficient of $E_jE_{n-j}$ counts single cuts with detached side of order $j$ or $n-j$, each cut counted once. Subtract the contributions of the known endpoint branches. For $n-j\ne j$ subtract the already known $r_{n-j}$, taking it as zero beyond $m$. The remainder gives $r_j$. This recovers the entire profile. The maximum $j$ with $r_j>0$ is the largest order of an interior branch, with the empty case interpreted as zero.

## Inverting the remaining contraction

Define the linear map $\mathcal L$ over the coefficient ring in the $E$ variables by $\mathcal L(y^i)=E_{i+1}$. Then

$$
Q=\mathcal L(BW).
$$

The extra unit accounts for replacing two bare sites by one unit in the contracted weight. Each power of $y$ in $W$ is at least $k$. Under our hypothesis all coefficient variables in $W$ have index below $h+e$, because each unmarked component lies in an interior branch.

For two rival values of $W$ with nonzero difference $Z$, let $d=\deg_y Z\ge k$. Since $B$ is monic in $y$ of degree $e$, the top term of $\mathcal L(BZ)$ supplies a nonzero coefficient of $E_{d+e+1}$. Indeed $d+e+1\ge h+e$, larger than every index in the coefficients of either $Z$ or $B$, and the lower terms introduce only lower indices. Thus $\mathcal L(BZ)$ cannot vanish. This proves that $W$ is determined.

Finally $BW$ records the joined data before the index shift, with the exponent of $y$ counting ordinary sites joined to the two bare sites. Replace each $y^r$ there by $O_0O_r$ and add this back to the original quadratic part to obtain the complete separated data. Reconstruction from two identical marks finishes the proof.

# One common branch removes every interior bound

Continue with $h\ge3$. Suppose some rooted branch occurs both at $a$ and at $b$. All branch orders and the entire interior are unrestricted. Then the ordinary chromatic symmetric function determines $T$ among all trees.

The preceding argument recovers $m,e,B$, and its criterion already applies if $m\le e$, so take $m>e$. Let $B_a,B_b$ be the two endpoint products, with $B=B_aB_b$. Choose a common irreducible factor $H$ of these products supplied by the common rooted branch.

Replace each quadratic monomial $O_iO_j$ by $y^it^j+y^jt^i$, also for equal indices, leaving $E$ unchanged. Write $D(y,t)$ for the result. It has the form

$$
D(y,t)=B_a(y)B_b(t)G(y,t)+B_a(t)B_b(y)G(t,y)
-B(y)W(y)-B(t)W(t).
$$

Here $G$ sums the separated forests with endpoint branches stripped away, assigning $y$ to each ordinary vertex connected to $a$, $t$ to each connected to $b$, and the usual $E$ factors elsewhere. The last two terms arise from the joined correction. In particular $G(0,t)=H_{C_b}(t)$ for the middle tree rooted at its vertex nearest $b$. Indeed fixing exponent zero forces the first path edge cut, and the last edge to $b$ may be kept or cut. Likewise $G(t,0)=H_{C_a}(t)$.

Work in polynomials in $t$ over the field of rational functions in the $E$ variables, adjoining $y$ as an independent indeterminate. All the branch factors remain irreducible by monicity in $t$ and Gauss's lemma. Modulo $H(t)$ one has

$$
D(y,t)\equiv -B(y)W(y).
$$

In particular $D(0,t)$ vanishes modulo $H(t)$ since $W(0)=0$. This forces every rival to put at least one copy of this branch at each endpoint. Otherwise, after orienting so that $H$ divides only $B_a$, the only surviving term of $D(0,t)$ modulo $H(t)$ would be $B_a(0)B_b(t)H_{C_b}(t)$. This is nonzero modulo $H(t)$. The constant $B_a(0)$ is nonzero, the second factor is coprime by hypothesis, and the last factor is irreducible of degree $m$ greater than $\deg H\le e$.

Therefore the displayed congruence recovers $B(y)W(y)$ exactly as a constant in $t$. This provides all joined data and corrects the quadratic part as before.

For example, both endpoints can each have a single-vertex side branch in addition to arbitrary other branches. A single identical branch suffices even if the rest of the two endpoint neighborhoods are unrelated.

# Two missing leaves at distances one and two

Retain the notation $E_j,O_j,Q$ from the first section. Both distances permit arbitrary branch orders. We use the following observation repeatedly. If $J$ is a rooted tree of order $s$ let $F_J(y)$ be its forest sum with $y$ raised to the size of the root component and $E_j$ for every other component of order $j$. Set

$$
H_J(y)=U_J(E)+F_J(y).
$$

Here $U_J$ is the ordinary forest polynomial. At $E_j=p$ for all $j$, one has $H_J(1)=(1+p)^s$. Moreover the specialized polynomial $F_J(y)$ still determines the rooted tree. Indeed $F_J(y)=y\prod_L H_L(y)$ over the child trees, and each specialized $H_L$ is monic in $y$, equals $y^{|L|}$ modulo $p$ and has constant coefficient $p(1+p)^{|L|-1}$. Eisenstein at $p$ and recursion recover all children as in the [centroid argument](Centroid.md).

In what follows $\mathcal L$ replaces $y^i$ by $E_{i+1}$ linearly over the ring of $E$ variables. Denote the two products of endpoint branch factors $H_J(y)$ by $A(y),B(y)$. Both have positive degree because the bare endpoints are nonleaves.

## Adjacent sites

**Theorem.** If $h=1$, the ordinary chromatic symmetric function determines $T$ with no restrictions on any branches.

In the quadratic part in the $O$ variables take only $O_iO_j$ with $i,j>0$. Separated forests cut the edge between the two bare sites. All joined corrections have an $O_0$ factor. We therefore know the product of two linear forms

$$
\left(\sum_{i>0}O_i [y^i]A\right)
\left(\sum_{i>0}O_i [y^i]B\right).
$$

Each linear form is monic in its highest variable. Unique factorization over the rational function field in $E$ recovers both positive parts, up to exchange, even when equal. At $E_j=p$ the missing constant of each is now forced by $A(1)=(1+p)^{\deg_y A}$ and its analogue for $B$. The specialized polynomials $yA$ and $yB$ recover both trees rooted at their respective bare vertices by the observation above. Joining the roots and restoring the leaves proves the theorem.

## One interior vertex

**Theorem.** If $h=2$, the ordinary chromatic symmetric function determines $T$ with no restrictions on any branches.

Let $C$ be the tree formed by the middle vertex and its side branches, rooted at that vertex. Substitution $O_i=y^i$ into the quadratic part gives

$$
D(y)=A(y)B(y)H_C(y),\qquad Q=\mathcal L\big(A(y)B(y)F_C(y)\big).
$$

Indeed the two choices cutting exactly one path edge each contribute $ABF_C$, cutting both gives $ABU_C$, and the joined correction subtracts $ABF_C$. In $Q$ the two bare sites contribute one extra unit.

Every $H_J$ before specialization is irreducible since it is monic linear in $E_{|J|}$, with all other coefficients in smaller indices and $y$. It is normalized by its leading coefficient in $y$. Thus $D$ recovers a multiset of rooted trees with one yet to be selected as $C$.

Suppose rivals select $C$ and $J$ respectively, with remaining common product $R$ after removing both candidates. Equality of $Q$ and cancellation of the terms with both $F$ factors give

$$
U_J\mathcal L(RF_C)=U_C\mathcal L(RF_J).
$$

Put $d=\deg_y R$. The largest index on the left if $|C|>|J|$ is $d+|C|+1$ with coefficient $U_J$, and the right has smaller indices. Exchanging roles proves $|C|=|J|=s$. Comparing at $d+s+1$ gives $U_C=U_J$, hence $\mathcal L(R\Delta)=0$ where $\Delta=F_C-F_J$. Also the map replacing $y^i$ by $E_i$ on $\Delta$ gives zero, since it restores the root component with no shift.

For clarity apply the substitution $E_i=p+\varepsilon z^i$ with independent $p,\varepsilon,z$. Use a subscript $\varepsilon$ for this specialization. The two vanishing statements are exactly

$$
p\Delta_\varepsilon(1)+\varepsilon\Delta_\varepsilon(z)=0,\qquad
p R_\varepsilon(1)\Delta_\varepsilon(1)
+\varepsilon z R_\varepsilon(z)\Delta_\varepsilon(z)=0.
$$

Subtract $R_\varepsilon(1)$ times the first from the second, then take the coefficient of $\varepsilon$. This gives

$$
\big(z R_0(z)-R_0(1)\big)\Delta_0(z)=0.
$$

The first factor is nonzero, since $R_0(1)=(1+p)^d$. Thus $C,J$ agree in their specialized rooted polynomials and are rooted-isomorphic. The selection is unique up to copies. We now know $ABF_C$. Adding back its joined correction recovers the complete marked forest data, and the two-mark proof applies.

# Arbitrary distance and unrestricted branches

**Theorem.** Take any finite tree $K$ with two distinct nonleaves $a,b$. Give every vertex other than $a,b$ one new leaf. The resulting ordinary tree is determined among all trees by its chromatic symmetric function.

Together with [the argument for two or more added leaves](../StanleyUnmarked/LeafCuts.md), this covers **every positive common number of added leaves** at the other sites. With two different positive numbers of leaves the corresponding result follows from [the two-mark extraction theorem](../StanleyTreeMethods/TwoMarks.md). The one-leaf case here has two bare sites, and their combined core weight equals that of just one ordinary site.

Distances one and two were settled above. Let $h\ge3$. We use the recovery of $B,P,m,e$ in the middle-tree argument and the polarization $D(y,t)$ of the quadratic part. We need no common branch. The earlier bound already applies when $m\le e$. Assume $m>e$ and abbreviate the two endpoint products to $A(y),L(y)$, so $B=AL$. As before $C$ is the middle tree on $m$ vertices. Its two extreme path vertices are the roots for the two rooted polynomials $F_a,F_b$ in the notation of the short-distance proof. The connected-path contribution $W(y)$ uses the entire interior path for its distinguished component. Thus $W(0)=0$.

## Recovering the endpoints independently

The identity for $D$ reads

$$
D(y,t)=A(y)L(t)G(y,t)+A(t)L(y)G(t,y)-B(y)W(y)-B(t)W(t).
$$

Since $m>e$, no endpoint factor can involve $E_m$. Also $W$ cannot involve $E_m$ because the interior path is nonempty and contributes to $y$. In $G$ an $E_m$ requires all of $C$ as one component with neither endpoint attached, giving coefficient one. Therefore

$$
[E_m]D(y,t)=A(y)L(t)+A(t)L(y).
$$

This determines the unordered pair of monic polynomials. Indeed apply the same coefficient-linear map $y^i\mapsto v_i$, $t^i\mapsto v_i$ independently to the two tensor factors. This gives twice the product of the linear forms of coefficients, which factor uniquely over the rational function field in the $E$ variables. Monicity fixes their scalings. Choose the same ordering in the two rivals. Also $P(0)=U_C$ by the full interval term of the middle-tree formula, so $U_C$ agrees.

## Three equations

Specialize $E_i=p$ for all $i$, using indeterminates $p,z$. In this specialization set

$$
\alpha=\frac{A(z)}{A(1)},\quad
\beta=\frac{L(z)}{L(1)},\quad
r=\frac{A(0)}{A(1)},\quad
s=\frac{L(0)}{L(1)}.
$$

The last two are nonzero elements of $\mathbb Q(p)$ since either attachment can be cut. The first two are polynomials in $z$ of positive degrees since the bare endpoints have off-path neighbors. Let $\Delta$ denote the difference between the two candidates, and write

$$
u=\Delta F_a(z),\qquad v=\Delta F_b(z),\qquad w=\Delta W(z)
$$

after the same specialization. At argument one all three differences vanish. Indeed $F_a(1)=F_b(1)=(1+p)^{m-1}$ and $W(1)=(1+p)^{m-k}$ for $k=h-1$ interior vertices, by counting optional edges.

The first equation follows by comparing $D(z,0)$ since $G(z,0)=U_C+F_a(z)$ and $G(0,z)=U_C+F_b(z)$. Dividing by $B(1)$ gives

$$
s\alpha u+r\beta v=\alpha\beta w. \tag{1}
$$

For the second equation put $E_i=p+\varepsilon z^i$ and let $\delta$ take the coefficient of $\varepsilon$. Restoring the root variable gives $U_C=p F_a(1)+\varepsilon F_a(z)$ at these perturbed variables. Hence

$$
p\,\delta\Delta F_a(1)=-u,\qquad
p\,\delta\Delta F_b(1)=-v.
$$

Similarly $Q=\mathcal L(BW)$ gives
$p\,\delta\Delta W(1)=-z\alpha\beta w$
after division by $B(1)$ at the constant specialization. Terms differentiating $B$ disappear because $\Delta W(1)$ vanishes there. Taking the first variation of $D(1,0)$ and using the same cancellation at the endpoints now gives

$$
s u+r v=z\alpha\beta w. \tag{2}
$$

For the third equation, at $E_i=p$ one has

$$
G(z,1)=\frac{1+p}{p}\big(U_C+F_a(z)\big)-\frac{W(z)}p .
$$

To see this fix a forest on $C$. With the edge to $b$ absent, the two choices at $a$ give the first sum $U_C+F_a(z)$. If the two extreme vertices are disconnected, allowing the edge to $b$ multiplies the contribution by $(1+p)/p$, since the component there can now receive weight one instead of $p$. If they are connected in a component of size $d$, the allowed multiplier on the other components is $p+z^d+1$, since attaching both endpoints is forbidden. The proposed product before correction would give $(1+p)(p+z^d)/p$, an excess of $z^d/p$. Summing that excess gives the indicated correction. Interchanging the two roots gives $G(1,z)$. Therefore equality of $D(z,1)$ yields

$$
(1+p)(\alpha u+\beta v)
=(\alpha+\beta+p\alpha\beta)w. \tag{3}
$$

## Vanishing of the discrepancy

Suppose $w\ne0$. Put $X=u/(\beta w)$ and $Y=v/(\alpha w)$. Equations (1) and (3) imply

$$
sX+rY=1,\qquad X+Y=\frac{p+\alpha^{-1}+\beta^{-1}}{1+p}.
$$

If $s=r$, these equations are inconsistent. The second right side is nonconstant, as $\alpha^{-1}+\beta^{-1}$ is two at $z=1$ and vanishes at infinity. If $s\ne r$, both $X,Y$ are regular at infinity in the variable $z$. But (2) now reads

$$
z=\frac{sX}{\alpha}+\frac{rY}{\beta}.
$$

The right side vanishes at infinity. This proves $w=0$ and hence also $\delta\Delta W(1)=0$.

## Why this specialization suffices

Write $J(y)=B(y)W(y)$ and let $S(E,O)$ be the true separated forest sum before any joined corrections. The observable quadratic part is

$$
S(E,O)-O_0\sum_{i\ge0}O_i [y^i]J(y).
$$

We have proved that $J(y)$ agrees as a polynomial in $y$ at $E_i=p$, and that $\delta\Delta J(1)=0$. Consequently $S$ agrees at $E_i=p$ with all $O_i$ independent. Differentiating the displayed observable with all $O_i=1$ gives $\delta\Delta S(E,\mathbf 1)=0$.

For the marked core $K$, selecting a component and recording its order by $z$, with each unselected component weighted by $p$, gives the following data.

* A two-mark component is selected by $z^2 J(z)$ at $E_i=p$.
* A one-mark component is selected from $S$ by taking the linear term in $\eta$ at $O_i=p+\eta z^{i+1}$ and $E_i=p$.
* An unmarked component is selected by $\delta S(E,\mathbf 1)$ multiplied by $p^2$, plus $p\,\delta J(1)$, since the unselected marked components number two or one respectively.

Selecting both one-mark components together is obtained from $S$ at $O_i=z^{i+1}$ and $E_i=p$. All four quantities thus agree. In the connected-set argument of the first section, take its boundary variable to be $p/(1+p)$ and its order variable to be $z$. Multiplying by $(1+p)^{-|K|}$ and restoring the mark powers gives precisely the sums used there. The substitution is invertible. That proof reconstructs $K$ with its unordered pair, completing the theorem.

The result distinguishes trees with two missing leaves no matter how far apart the sites are or how large their side branches are. It does not recover a distinguished pair in a tree with no missing leaves. The equal-decoration case of [Orellana and Tomba](https://arxiv.org/abs/2611.18940) remains outside this argument.

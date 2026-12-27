# Dominant maps, finite covers and simultaneous local genera in dimension two

## 1. Two results

The first result builds on the realization of arithmetic fundamental groups by [N. Rungtanapirom, *Godeaux–Serre Varieties with Prescribed Arithmetic Fundamental Group*](https://arxiv.org/abs/1709.01835). We impose rigidity of all dominant rational maps between the covers, so that their covering structures can be recovered after forgetting the base. The second result combines this rigidity with the diagonal Galois modules in *Prescribing the splitting of every subgroup of a local–global genus*.

**Theorem 1.** Let $k$ be a characteristic-zero field, $d\ge2$, and let
$$
1\longrightarrow F\longrightarrow\Pi\longrightarrow G_k\longrightarrow1
$$
be a profinite extension of the absolute Galois group by a finite group. There is a smooth projective geometrically connected canonically polarized $d$-fold $Y/k$ with this arithmetic fundamental group sequence and the following properties.

* Its geometric universal finite étale cover $X$ is a smooth simply connected complete intersection. Its entire geometric automorphism group is $F$, acting freely.
* Between any two geometrically connected finite étale covers of $Y$, **every dominant rational map is a morphism over $Y$**. In particular every such map is finite étale, and $Y$ has no geometric automorphisms other than the identity.
* Every $k$-form of any geometric intermediate cover admits a unique covering map to $Y$. Hence the category of these forms with dominant rational maps is equivalent to the category of nonempty finite continuous $\Pi$-sets on which $F$ acts transitively, with equivariant maps. The assertion persists after arbitrary field extension, using the corresponding pullback group.
* Two objects are stably birational precisely when they are isomorphic.

In the split case one may require the universal cover to descend with a rational point, and even require rational points simultaneously on any finite list of its twists.

**Theorem 2.** Let $A$ be a finite nonzero abelian group and $P$ a finite poset. Assign subgroups $D_p\le A$ to its elements with $D_p\le D_q$ if $p\le q$. In every dimension $d\ge2$ one can choose a single $Y/\mathbb Q$ as above and families of geometrically connected finite étale covers
$$
V_{p,a},\qquad p\in P,\quad a\in A/D_p,
$$
all with rational points and ample canonical bundle, with the following properties.

1. For each $p$ this list is the **full genus**, meaning every rational variety isomorphic to $V_{p,0}$ over all completions occurs exactly once up to isomorphism. Different $p$ give geometrically nonisomorphic varieties.
2. Over any completion there is a dominant rational map from $V_{p,a}$ to $V_{q,b}$ exactly when $p\le q$. Over $\mathbb Q$ the additional condition is $a=b\bmod D_q$.
3. For each subgroup $W\le A$ there is a number field $K_W$ of degree $|W|$ over which all these maps are governed simultaneously by
$$
p\le q,\qquad a-b\in D_q+W,
$$
using arbitrary representatives in $A$. The compositum and intersection of two such fields correspond to the sum and intersection of their subgroups.
4. Fix any finite list of desired maps with $p_i\le q_i$. Call $W$ admissible if $a_i-b_i\in D_{q_i}+W$ for every request. The possible degrees of number fields on which all the requested dominant rational maps exist are **exactly the union of the multiples of $|W|$ for admissible $W$**. The least Galois degree is
$$
\min_{W\ \mathrm{admissible}} |W|\,\varphi(\exp W).
$$
An abelian extension suffices precisely when some admissible $W$ is killed by two. We use $\exp(0)=1$.

A variant allows an arbitrary surjection $\pi:B\to A$ of finite abelian groups. Replace $W$ by a subgroup of $B$ and $D_q+W$ by $D_q+\pi(W)$, keeping all degree formulas in terms of $W$. In particular, pointwise and joint identification costs need not be the orders of the observed labels. The construction works already for surfaces. No assertion about unrelated covers of a different base is needed.

For example choose two comparable vertices, labelling the lower one by $D=0$ and the upper one by $D=A$. There is precisely one global isomorphism class in the upper genus, and every lower class maps to it. Instead assign $D_q=pA$ at the upper vertex for $A=\mathbb Z/p^e$. A map from the zero lower label to a nonzero upper label exists everywhere locally. Its least ordinary field degree is $p^e$ and its least Galois degree is $p^e\varphi(p^e)$, even though the upper labels form a group of order $p$.

## 2. Free actions with no extra projectivities

We first work over an algebraically closed field of characteristic zero. Take a vector space $V$ whose $F$-action is a sufficiently large sum of regular representations. Write $N=\dim V-1$, $c=N-d>0$. Every nonidentity group element has projective fixed locus of codimension greater than $d$ by increasing the number of copies. Indeed on each regular copy an element of order $a$ has eigenvalue multiplicities $|F|/a$. The projective action is faithful.

We may mark a finite union $Z$ of free orbits to lie on the complete intersection. Use ordered tuples of $c$ invariant forms of the same large degree $l$ divisible by $|F|$, vanishing on $Z$. The invariant linear system has no other base points and separates first jets at free orbits subject to these values. For precision, arbitrary first jets at a bounded number of distinct projective points are attainable in sufficiently large degree uniformly in the points. For each point multiply squares of separating linear forms vanishing at each of the others and nonzero there, then prescribe the remaining jet using linear forms and a power of a nonvanishing linear form. Average over $F$ for compatible data. At points with stabilizer, arbitrary values are compatible along their orbits since stabilizers act trivially on the fiber of $\mathcal O(l)$.

Consequently a general tuple avoids the nonfree locus by dimension, since $c$ independent values must vanish there and the locus has dimension below $c$. Off $Z$ at a free point, vanishing and dependent differentials have total codimension $c+(N-c+1)=N+1$ by the matrix rank formula. The finitely many marked orbits admit independent differentials as well. Thus the intersection is smooth of dimension $d$, nonempty by projective dimension and connected by the complete intersection connectedness theorem.

We check uniform exclusion of projectivities outside $F$. Let $t$ be an integer with
$$
ct>(N+1)^2-1+c^2.
$$
Increase $l$ for interpolation also on $2t$ orbits together with $Z$. For any projectivity $T\notin F$ one can choose $t$ points $x_i$ such that the $2t$ points $x_i,T x_i$ belong to distinct free orbits off $Z$. Indeed the coincidences $Tx=gx$ for $g\in F$ form a finite union of proper closed loci, and earlier orbits exclude only finitely many further choices. For a fixed invertible $c$ by $c$ matrix $U$, the relation
$$
T^* f=U f
$$
on the column of defining forms imposes at least $ct$ independent linear conditions by evaluation on these pairs. Choose a matrix lift of $T$ on each standard affine chart of the projective matrix space. Incidence dimension over the parameters $T,U$ is therefore strictly smaller than the dimension of the tuple space. A general tuple has no such relation. Since the degree-$l$ piece of its homogeneous ideal is precisely the span of the equations by the complete intersection resolution, its projective stabilizer is exactly $F$.

Finally take $cl>N+1$. By adjunction the canonical bundle is a positive power of the hyperplane bundle. Geometric simple connectivity follows from Lefschetz for smooth complete intersections of dimension at least two. In particular the Picard group is torsion-free by the Kummer sequence. Thus every automorphism preserves the hyperplane bundle even for surfaces. Its complete linear series is the given embedding by the complete intersection resolution. The resulting projectivity is unique since the variety spans and is irreducible. This proves the full automorphism assertion.

## 3. Descent and the category of covers

Choose an open normal subgroup of $\Pi$ meeting $F$ trivially, and call the resulting finite quotient $\Gamma$. Let $L/k$ be the finite Galois extension corresponding to the image of that open subgroup in $G_k$. Thus $\Gamma$ extends $\operatorname{Gal}(L/k)$ by $F$, and $\Pi$ is the fiber product of $\Gamma$ with $G_k$ over $\operatorname{Gal}(L/k)$, by the kernel and surjectivity.

Use many copies of the regular representation of $\Gamma$ over $L$, with the semilinear action through its quotient on coefficients. The space of $F$-invariant forms carries semilinear descent by the quotient. Thus we can choose a tuple over its descended $k$-space satisfying Section 2 geometrically, since $k$ is infinite. The resulting $X_L$ carries the semilinear action. Its quotient by $F$ descends to $Y/k$ by ordinary Galois descent, effective for the projective variety with its ample canonical bundle. The finite étale morphism $X_L\to Y$, viewing $X_L$ as a $k$-scheme, is a connected Galois cover of group $\Gamma$. Indeed the action is free on geometric points because elements outside $F$ permute the embeddings of $L$ freely, and the degree is $|\Gamma|$. Here we use the right deck action corresponding to the left action on coefficients, so the quotient on the constant subextension is the usual map to $\operatorname{Gal}(L/k)$. Over the algebraic closure each component of this cover is simply connected, hence the induced quotient on the geometric fundamental group identifies it with $F$. The fundamental group sequence gives the claimed fiber product. After any extension of $k$ the same sequence with unchanged geometric kernel gives the pullback description, with compatible geometric base points.

If the extension is split, $F$ is a finite group with Galois action, and we may instead descend its regular representation via the permutation of the basis induced by that action. The resulting rational representation of the finite étale group gives the same construction over $k$. For each prescribed twist, twist the vector space by the same cocycle. Its projective space is split by linear descent. Choose a rational point there in the free locus avoiding previously marked geometric orbits. Untwisting gives a free orbit stable under Galois, imposing a descended linear vanishing condition as in Section 2. The chosen point lies on the twist of the resulting complete intersection. Include the trivial twist to give a section at the base point of $Y$, realizing the split extension with the specified action.

Over an algebraic closure every connected finite étale cover is $X/H$ for some $H\le F$. Given any dominant rational map $X/H\ \dashrightarrow X/J$, precompose by $X\to X/H$. The composite is defined off codimension at least two by properness and smoothness of the source. It lifts there through the étale cover $X\to X/J$ by purity of the branch locus and simple connectivity. This gives a dominant rational self-map of $X$. It is an automorphism. Indeed pullback on sufficiently divisible pluricanonical sections is injective by dominance and separability, with no poles by extension across codimension two. Since the domain and codomain are the same finite-dimensional space this is an isomorphism. Its projectivization realizes the map in a pluricanonical embedding on the open set where the differential is invertible, so it preserves the embedded variety.

That lift belongs to $F$. Consequently the original map is over $Y$, induced by the lift, which conjugates $H$ into $J$ by the quotient property. More explicitly, two lifts of the same map differ by one element of $J$ by connectedness. The map is finite étale. These assertions descend since a rational map regular after geometric extension is regular. In particular each geometric cover admits just one dominant rational map to the base. Thus any descent datum on an intermediate variety respects its covering map and descends it as well, proving the category claim by the fundamental theorem of finite étale covers.

Stable birational equivalence of these varieties implies birational equivalence. Indeed a dominant rational map from a product with projective space to a smooth canonically polarized target factors rationally through the base of that product. Pull back a nonzero pluricanonical section of the target of dimension $d$ as a tensor of $d$-forms. It extends over the smooth product as before. All components using positive-degree cotangent factors on projective space vanish by the Euler sequence. Thus at a general point the differential kills vertical vectors by surjectivity and contraction with the nonzero target volume tensor. In characteristic zero this gives constancy on general projective fibers. Apply the factorization to both base projections of a stable birational map and its inverse. A birational map between these covers is an isomorphism by the preceding lifting argument. This completes Theorem 1.

## 4. Simultaneous arithmetic quotients

We prove Theorem 2 including the variant. For the trivial variation take $\pi:B\to A$ to be the identity. Put $n=\exp B$, $R=\mathbb Z/n$, $T=\operatorname{Hom}(B,R)$, and $G=T^m$ with $m\ge3$ and $2^{m-1}>|B|$. Let $\Delta=R^\times$ act by scalars. Realize $\Gamma=G\rtimes\Delta$ over $\mathbb Q$ by adjoining $\mu_n$ and an independent prime radical of the appropriate order for each cyclic coordinate of $G$. Choose successive primes congruent to 1 modulo $n^3$ and all earlier primes and split completely in all previously adjoined fields including $\mu_n$. Chebotarev supplies them. Valuations over the cyclotomic field give independence first for full $n$th roots by Kummer theory, and taking the required powers gives the indicated group with the section fixing the positive radicals. Denote the field by $E$. At each chosen prime all the other radicals split by choice and Hensel lifting, giving cyclic decomposition. At primes dividing $n$ all radicals have local choices in the ground field by Hensel at one. There and at infinity the decomposition groups are conjugate into $\Delta$. Elsewhere decomposition is cyclic.

For each subgroup $D\le A$ let $S_D\le T$ be the annihilator of $\pi^{-1}(D)$, and $L_D=\operatorname{diag} S_D\le G$. Let $H_j$ be the kernel of coordinate $j$ of $G$. Take a disjoint union $\Omega$ of the following orbits $G/H$, with affine action $(g,u)x=g+ux$.

* One for each $H_j$.
* One for each $L_D$.
* One further regular translation orbit $G/0$ tagged by each vertex of $P$.

Use the subunion $\Omega_p$ of all coordinate orbits, the diagonal orbits with $D\supseteq D_p$, and the tagged orbits of vertices $q\ge p$. Then $\Omega_q\subseteq\Omega_p$ holds exactly for $p\le q$, by the tags. Set
$$
F=\mu_n^\Omega/\mu_n,\qquad F_p=\mu_n^{\Omega_p}/\mu_n,\qquad U_p=\ker(F\to F_p)
$$
with diagonal denominators and coordinate restrictions. These are finite abelian Galois modules. The projections are surjective, and $U_p\subseteq U_q$ holds exactly for $p\le q$, as seen by testing vectors supported on one omitted coordinate.

The kernel of localization on $H^1(\mathbb Q,F_p)$ identifies with $A/D_p$. For a representative $\beta\in B$ the cocycle is given upstairs in additive roots by the value $\beta(g_1)$ constantly on every included diagonal orbit, zero on coordinate and tagged orbits at $(g,u)$. The semidirect law proves the cocycle identity. The formulas on $\Omega$ likewise represent lifts to $F$.

Here are details of the kernel calculation. For a generator $(g,u)$ the constants achieved by a coboundary on $G/H$ contain the ideal generated by $u-1$ and $\ell(g)$ for all $\ell:G\to R$ killing $H$, by using constants and $-\ell(x)$. The prescribed values agree modulo pairwise sums of the ideals. Between coordinate $j$ and diagonal orbits use $\beta(g_j)$ and $\beta(g_1-g_j)$, and tagged orbits allow $\beta(g_1)$ itself. Subtract a common diagonal constant by the Chinese remainder criterion. This proves cyclic triviality, and the cocycle is zero on $\Delta$, so it is locally trivial.

Conversely, over $E$ any locally trivial class is a homomorphism into a constant group vanishing by Chebotarev. Thus it factors through $\Gamma$ and is trivial on all cyclic subgroups. Its restriction to $G$ lifts to the permutation module on the included orbits. Indeed the connecting class in $H^2(G,R)$ vanishes on every $H_j$ by evaluation at its fixed zero coset. Each pair of cyclic coordinate generators shares such a subgroup, so in the associated central extension their lifts commute. Choosing lifts of their respective orders splits the extension. By Shapiro the lifted cohomology consists of characters of the stabilizers, modulo a common restriction from $G$ when passing to the diagonal quotient. These characters agree on overlaps by cyclic triviality, evaluating at fixed cosets. The coordinate characters glue uniquely by their values on individual coordinates. Subtracting that common restriction leaves only one free character on $L_{D_p}$, because the remaining diagonal stabilizers are contained in it. All such characters occur, since duality gives $S_{D_p}^\vee=B/\pi^{-1}(D_p)$.

There is no additional locally trivial ambiguity inflated from $\Delta$. The $G$-invariants of $F_p$ are the orbit constants modulo global constants, since a lifted invariant changes by a character vanishing on all stabilizers and the coordinate kernels generate $G$. This submodule splits over $\Delta$ by evaluation at the zero cosets. Thus any locally trivial inflated ambiguity gives components in $H^1(\Delta,\mu_n)$ trivial on cyclic groups and the cyclotomic decomposition groups at primes dividing $n$ and infinity. Their inflations to $\mathbb Q$ are rational power classes trivial everywhere locally, hence zero by valuations and real sign. Inflation here is injective. This finishes the computation, including the analogous one for $\Omega$ giving $A$.

## 5. Realizing the diagrams and calculating the degrees

Use Theorem 1 for the split extension by $F$ with all $|A|$ twists of $X$ marked for rational points. The varieties $V_{p,a}$ are twists of $X/U_p$ by the computed classes of $F_p$. They have rational points by the projected maps from the corresponding twists of $X$. By Theorem 1 their geometric automorphism groups are precisely $F_p$ and the stated full genera follow by descent. Over each vertex the group action is defined with the specified Galois module structure because the descended $X$ has this action and $F$ is abelian.

Geometrically a dominant rational map between vertices exists exactly when $U_p\subseteq U_q$, and then the maps are the standard quotient followed by target translations. Thus the map set is a torsor under $F_q$. On twisting, its class is the difference of the two labels projected to the target, up to sign. This proves the local and global tests and reduces all requests to vanishing of those differences after restriction. The same description applies to equality of stable birational classes at a fixed vertex.

For $W\le B$ let $J_W$ consist of $g\in G$ with $g_1\in W^\perp$. The field $K_W$ fixed by $J_W\rtimes\Delta$ has degree $|W|$ by duality. Intersections and generated subgroups give the claimed field identities. On it every class in $D_q+\pi(W)$ at the target vanishes by choosing its lift in $W$. Conversely a killed class must vanish on $S_{D_q}\cap W^\perp$. Indeed on $J_W$ a coboundary modulo diagonal constants leaves a common diagonal character agreeing with the orbit constants on the intersections with the stabilizers, by evaluation at fixed zero cosets. This character vanishes since $J_W$ is generated by individual coordinate subgroups inside coordinate kernels. Duality now gives exactly $D_q+\pi(W)$. Replacing $\Delta$ by the units congruent to one modulo $\exp W$ gives a normal subgroup, with quotient
$$
(T/W^\perp)\rtimes(\mathbb Z/\exp W)^\times.
$$
Thus its fixed field is Galois of degree $|W|\varphi(\exp W)$ with the same identifications, and abelian when $2W=0$.

For necessity take any number field $K$ achieving all requests. Put $H$ equal to its absolute Galois image in $\Gamma$, $J=H\cap G$ and $Q=G/J$. Then $|Q|\,[\Delta : \operatorname{pr}_\Delta H]$ divides $[K : \mathbb Q]$. We construct **one** admissible $W$ with $|W|$ dividing $|Q|$ and $\exp W$ dividing $\exp Q$. For each request, restriction to $J$ is zero by injectivity of inflation on the image group. We therefore have a character $\lambda$ of $J$ vanishing on its intersections with all coordinate kernels and agreeing with the requested difference on $J\cap L_{D_q}$.

Work at a prime $l\mid n$ and use subscript $(l)$ for primary parts. If $|Q_{(l)}|<|B_{(l)}|$, every such $\lambda$ vanishes on $J_{(l)}$. Otherwise it factors there through each of the $m$ projections and gives nonzero characters $\alpha_j$ on the projected subgroups. Extend these to $T_{(l)}$ by divisibility of $\mathbb Q/\mathbb Z$ and the exponent bound. The $m-1$ differences
$$
\alpha_j(g_j)-\alpha_1(g_1),\qquad 2\le j\le m,
$$
annihilate $J_{(l)}$ and have distinct subset sums, contradicting $|Q_{(l)}|<2^{m-1}$. Take $W_{(l)}$ to be the pullback of the character group of $Q_{(l)}$ along the diagonal map $T_{(l)}\to Q_{(l)}$. On each target stabilizer the required character kills the kernel of this map, hence extends from its image to $Q_{(l)}$. This proves admissibility at $l$, with the required order and exponent bounds.

In the remaining case put $l^u=\exp Q_{(l)}$ and $W_{(l)}=B_{(l)}[l^u]$. Every $\lambda$ vanishes on $l^uG_{(l)}\subseteq J_{(l)}$ since this subgroup is generated by individual coordinate summands. Hence every required character annihilates the intersection of its $S_{D_q,(l)}$ with $l^uT_{(l)}$. Its extension from the quotient by that intersection lies in $W_{(l)}$ by duality. The order bound uses $|B_{(l)}|\le|Q_{(l)}|$. Together the primary choices give the promised $W$.

If $K$ is Galois, $H$ is normal, so commutation with translations shows its projected units act trivially on $Q$. Reduction to units modulo $\exp Q$ is surjective, giving the additional factor $\varphi(\exp Q)$ in the index formula. If $K$ is abelian then commutation with inversion gives $2G\subseteq J$. This proves all lower bounds. Every multiple of an ordinary attainable degree is attainable by further extension of the indicated degree, for instance by Eisenstein. This completes Theorem 2.

## 6. Commuting choices of all attainable arrows

Over $K_W$ one can even choose all attainable maps simultaneously so that composites agree with direct arrows. For each diagonal orbit $L_D$ choose a lift in $B$ for each element of $A/(D+\pi(W))$. On this orbit replace the twisting constant of each vertex containing it by the one from the chosen lift of that vertex label modulo $D+\pi(W)$. This makes sense because every vertex containing that orbit has $D_p\subseteq D$. On $J_W\rtimes\Delta$ this modification is a coboundary on the orbit. Indeed the difference between lifts has form $w+\alpha$ with $w\in W$ and $\alpha$ annihilating $S_D$. The term from $w$ vanishes there, while $-\alpha(x_1)$ on $G/L_D$ gives the other term as a coboundary.

These changes use independent functions on the orbits and so give a single change of coordinates per object. Whenever an arrow exists, the modified source cocycle now projects exactly to the modified target cocycle on every target orbit. Use the ordinary quotient maps in these coordinates. They descend and commute by construction. The same choices work on the larger Galois fields of Section 5. Taking $W=0$ gives commuting choices over $\mathbb Q$.

import Mathlib.Data.Nat.Basic

/-!
# The semidirect product classifies relative counts in dimension two

Let $Y$ be a fixed finite connected simplicial complex with finite $G=\pi_1(Y)$ and finite $M=\pi_2(Y)$. Let $G$ act on $M$ by the usual fundamental group action and put $E=M\rtimes G$. A prescribed simplicial map $f:A\to Y$ on a subcomplex of a finite simplicial $X$ is part of the input. Assume $\dim X\le2$ and that $A$ meets every connected component of $X$. Let $C_Y(X,A,f)$ count maps extending $f$ up to homotopy relative to $A$.

**Theorem.** There is a polynomial construction of marked data $f_E$ for the same pair with target $BE$ such that
$$
C_Y(X,A,f)=|M|^{\chi(X,A)} C_{BE}(X,A,f_E).
$$
If the Euler exponent is negative, this identity is interpreted as exact division. The maps into $BE$ can equivalently be counted into a fixed finite simplicial target with $\pi_1=E$ and $\pi_2=0$. Consequently the marked count is polynomial for abelian $E$ and #P-complete under polynomial-time Turing reductions for nonabelian $E$. The hard cases hold with one marked vertex and a connected input. In particular a nontrivial action of an abelian $G$ can make this count #P-complete. The result applies to every Postnikov invariant of $Y$ with these $G,M$ and action.

## Map lifts and an Euler characteristic identity

Replace $Y$ by its Postnikov 2-type, which preserves these relative homotopy classes by obstruction theory on dimensions two and three. Write its fibration as $K(M,2)\to P_2Y\to BG$. The marking projects to a prescribed map into $BG$. A candidate component of the relative base mapping space is given by a groupoid representation $\rho$ extending the pinned data. Choose an oriented edge assignment of elements of $G$, with triangle products one, and choose a spanning forest with exactly one pinned root per tree. Normalize all forest edge labels to one by vertex gauge. This gives one representative per base component. Edge labels in the marked subcomplex are the constants obtained from $f$ using fixed paths to its vertex images.

Each relative base component has trivial fundamental group. For example, a loop of base maps gives vertex paths in $G$ which commute with transport along every edge. The paths are the identity on pinned vertices, so all are the identity. Higher homotopies into $BG$ carry no extra data. For each base representative, the relative lift obstruction belongs to $H^3(X,A;M_\rho)=0$, where $M_\rho$ is the local coefficient system determined by the labels. The set of lifts up to vertical relative homotopy is a torsor over $H^2(X,A;M_\rho)$. Since the projected mapping component has no fundamental group, the count in that fiber is the full cardinality of this torsor. This explains why the $k$-invariant may affect which maps represent the lifts while leaving their number unchanged. [Čadek, Krčál and Vokřínek, lifting and relative cohomology](https://arxiv.org/abs/1307.6444)

Over a finite coefficient group the product of cochain cardinalities in alternating degrees equals the same product of cohomology cardinalities. Each unmarked $i$-simplex supplies one copy of $M$ in $C^i(X,A;M_\rho)$. Relative $H^0$ is zero because a parallel section vanishing on one vertex per component vanishes everywhere. Therefore
$$
 |H^2(X,A;M_\rho)|=|M|^{\chi(X,A)} |H^1(X,A;M_\rho)|.
$$
The multiplier is independent of $\rho$ despite the dependence of both cohomology sizes on the local system.

## Realizing the first cohomology factor by flat edge labels

Give each pinned edge the label $(0,g)$ in $E$ if $g$ is its prescribed $G$ label. These labels are compatible with the pinned triangles since $g\mapsto(0,g)$ is a group homomorphism. They specify $f_E$ as flat groupoid data on $A$. Such data can be used directly by the counting algorithm, or represented by fixed edge paths and fixed triangle fillings in a finite model of $BE$, using a uniform subdivision if necessary.

Over a fixed normalized $\rho$, an $E$-assignment projects to $\rho$ and has $M$-components $m_{uv}$ on its edges. The triangle condition is the crossed-cocycle equation
$$
 m_{uv}+g_{uv}m_{vw}=m_{uw}.
$$
Pinned $M$-components are zero. The remaining vertex gauges are relative $M$-valued 0-cochains, and they act by the twisted coboundary. Setting $M$-labels to zero on the rooted forest chooses one representative in each such gauge class. The $M$-choices over $\rho$ are therefore exactly $H^1(X,A;M_\rho)$. Summing over $\rho$ proves the identity.

For the polynomial branch, $E$ is a fixed finite abelian group, so flat label counts are affine linear congruence counts by Smith normal form. In the nonabelian branch, start with a group presentation, make its two-dimensional simplicial presentation complex, and mark its wedge point. The right side is then the usual number of homomorphisms to $E$ times the explicitly known Euler factor. Samperton and Weiß's dichotomy gives #P-hardness under Turing reductions for all such $E$. Both numerical scaling and its inverse take polynomial time in the binary model. [Samperton and Weiß, Theorem 1](https://arxiv.org/abs/2602.02885)

The #P upper bound is directly for the original count and so also covers negative Euler exponents. Over a guessed $\rho$, compute the invariant factors of $H^2(X,A;M_\rho)$ and guess a digit in the valid range for each factor. The product of range lengths is exactly the fiber size. Relative cochain matrices in fixed cyclic coordinates and their Smith normal forms have polynomial bit complexity. Using normalized $G$ labels for $\rho$ gives one accepting choice per lift class.

## Counting modulo the common prime

Suppose $G$ is a finite $p$-group and $M$ is a finite abelian $p$-group, with an arbitrary $G$ action and arbitrary Postnikov invariant. The relative count with a marking in every component is polynomial-time computable modulo $p$, even though the exact count can be #P-complete. If $M=0$, this is the finite $p$-group equation algorithm. Otherwise $M$ has a filtration as a $G$-module with successive factors the trivial module $\mathbb F_p$. Indeed every simple factor has exponent $p$, and a $p$-group action on the nonzero vectors of a simple $\mathbb F_p$-module has a fixed vector by the orbit formula. Its span is invariant, so the factor is trivial and one-dimensional.

If $H^2(X,A;\mathbb F_p)$ is nonzero, a final quotient of the filtration gives a surjection from each $H^2(X,A;M_\rho)$ to that nonzero group, because there is no relative degree three. Every fiber size is then divisible by $p$. If $H^2(X,A;\mathbb F_p)$ vanishes, the same long exact sequences inductively show that all the $M_\rho$ cohomology groups in degree two vanish. Then the relative answer equals the $G$-label count, which has a polynomial-time algorithm modulo $p$ by lifting group equations along an order-$p$ central series.

There is also an algorithm modulo every $p^k$ in time fixed-parameter tractable in $k$ when the kernel of the action on $M$ contains a central element of order $p$. Make the normalized $G$-labels a group equation system and compute the nullity $d_0$ of its exponent matrix over $\mathbb F_p$. Central twists by vector multiples of that element act freely, giving orbits of size $p^{d_0}$ on base solutions. They leave the local system on $M$ unchanged, so all torsor cardinalities are equal on each orbit. If $d_0\ge k$, the answer is zero modulo $p^k$. Otherwise enumerate the base solutions by central lifting, branching at most $p^{d_0}$ at each of the fixed number of levels, and evaluate each lift count by relative linear algebra. The argument requires the marking in every connected component so that the full vertical torsor contributes.

## Removing the marking by a fixed probe

For any fixed finite connected target $Y$ with finite homotopy groups through degree $d$, there is a single-call reduction from based to free homotopy counting on connected sources of dimension at most $d$ ($d\ge1$). Let $W=Y^{(d)}$ with a vertex basepoint, set $n=|[W,Y]_*|$, and let $K\le G$ be the kernel of the basepoint-change action on $[W,Y]_*$. An element of $K$ fixes the inclusion of $W$ into $Y$ up to based homotopy after basepoint change. Every based map from a $d$-complex into $Y$ factors up to based homotopy through $W$ by cellular approximation. Naturality implies that $K$ acts trivially on all such based map classes. For $g\notin K$, its number of fixed classes on $W$ is less than $n$.

The components of the evaluation fibration at the basepoint identify free classes with $G$-orbits of based classes. The wedge $X\vee W^{\vee t}$ has based class set $[X,Y]_*\times[W,Y]_*^t$ with diagonal $G$ action. Burnside's formula gives
$$
 |G|\,|[X\vee W^{\vee t},Y]|=|K|\,|[X,Y]_*|n^t+
 \sum_{g\notin K}|\mathrm{Fix}_{[X,Y]_*}(g)|\,|\mathrm{Fix}_{[W,Y]_*}(g)|^t.
$$
With $Y,d$ fixed there is a constant $L$ such that $|[X,Y]_*|\le L^{s}$ for $s$ the number of simplices. One can see this by a fixed finite Postnikov presentation, bounding each lift count by the number of cochains with the corresponding fixed finite coefficients. If $K=G$, the based and free counts agree. Otherwise $n>1$ and a linear choice of $t$ makes the second sum less than $n^t$. The leading integer quotient divided by $|K|$ gives the exact based count. The probe and its group action data are constants for the fixed target. This extends the free-loop amplifier for classifying spaces and shows that the nonabelian semidirect branch is also #P-hard for unmarked two-dimensional sources.

For two-dimensional sources with finite $G,M$, unmarked counts belong to #P. For clarity, one can use the degreewise finite simplicial model of a 2-type given by $G$ edge labels and $M$ triangle labels, with tetrahedron constraints $\delta c=\rho^*\kappa$ for a fixed normalized cocycle $\kappa$. The same model computes the basepoint-change action. For each $g\in G$, the new normalized $G$ labels are the conjugates of the old ones. In a triangulated cylinder, fix the $G$ paths at the vertices to be $g$ in forest gauge. This determines the other $G$ labels. The remaining tetrahedron constraints are affine equations on the $M$ labels, and give a polynomial test that the two based maps are related by this basepoint change. Lexicographically least label tuples in the orbit can be found by fixing triangle labels one at a time and checking affine feasibility. The base labels and triangle labels have fixed alphabets, and one considers only $|G|$ possibilities for the root path. Accept a guessed tuple exactly when it is the least tuple in its orbit. The familiar affine quotient is the $g=1$ case. If the trivial-action 2-type is split as $BG\times K(M,2)$ and $G$ is abelian, free counts are polynomial as well. A nonzero $k$-invariant can give a hard free count even when $E$ is abelian, as the example in *CountingPostnikov* shows.

## Infinite second homotopy groups

For finite $G$ and finitely generated abelian $M$, each compatible relative base component meeting the marking still has a lift torsor over $H^2(X,A;M_\rho)$. Its size is computable by Smith normal form, allowing countably infinite. For a component without any marking, quotient the based classes by the finite $G$ action. The quotient is infinite exactly when some based fiber has positive rank. In the finite case, the affine cylinder equations above still compute the quotient: one can enumerate the finite cohomology classes given by Smith normal form, use affine feasibility for the basepoint-change tests, and count orbits. Thus arbitrary two-dimensional input counts are decidable in $\mathbb N\cup\{\aleph_0\}$.

For abelian $G$ and trivial action, with every component marked, the compatible $G$ label count is polynomial and the cohomology group is independent of the labels. The size is the product of the label count and the cohomology cardinality, with size zero if there are no compatible labels. This is a polynomial algorithm, including the decision between finite and infinite.

If $M$ is infinite and $G$ is nonabelian, deciding whether the count is infinite is NP-complete for this marked problem. Membership guesses compatible normalized $G$ labels and checks the rank of $H^2(X,A;M_\rho)$. For hardness reduce from the fixed-group equation satisfiability problem with constants and form its pinned word disks. Wedge one unmarked two-sphere at the marked basepoint. It changes no $G$ constraints and adds a direct summand $M$ to each lift torsor. The new count is infinite exactly when the original equations have a solution. [Goldmann and Russell](https://doi.org/10.1006/inco.2002.3173)

Even with a promise of finite output, exact marked counting remains #P-hard for nonabelian $G$ and infinite $M$ with trivial action. Let $e$ be the exponent of $G$. In each relator $R_i$ of an arbitrary group presentation, append a private generator power $y_i^e$. This multiplies its homomorphism count by exactly $|G|$ per relator, since all $e$th powers in $G$ are one. The integral cellular boundary map from the presentation's 2-cells has a distinct coefficient $e$ in the $y_i$ coordinate of row $i$. Thus it has full column rank. Untwisted $H^2$ with coefficients in $M$ is finite and its cardinality is computable independently of the labels. After marking a vertex, the resulting count therefore agrees with the original homomorphism count up to a known nonzero factor, giving the reduction on finite-output instances.

# Removing markings and realizing counting on closed manifolds

Let $G$ be a fixed finite group. When a fixed connected target $Y$ has fundamental group $G$ and $\pi_i(Y)=0$ for $2\le i\le d$, based homotopy classes on a connected complex of dimension at most $d$ correspond to homomorphisms from its fundamental group into $G$. Unbased homotopy classes correspond to the conjugacy orbits of those homomorphisms. A $d+1$ skeleton of the bar model, made into a finite simplicial complex, supplies such a target for each fixed $G,d$. The extra skeleton dimension ensures the necessary homotopy groups vanish. For the correspondence, the classifying map $Y\to BG$ is $(d+1)$-connected. Relative obstruction theory lifts over the source and over each homotopy cylinder, preserving the basepoint if one is prescribed. The based homomorphisms can also be read off from edge labels in a spanning tree gauge. Changing the basepoint path acts by simultaneous conjugation.

## Recovering based counts from a single unmarked count

Let $U_G(\Gamma)$ and $H_G(\Gamma)$ be respectively the conjugacy orbit count and the homomorphism count for a finite presentation of $\Gamma$. For $t\ge0$, let $F_t$ be free on $t$ generators. Burnside's formula gives
$$
 |G|U_G(\Gamma*F_t)=\sum_{g\in G}|C_G(g)|^t H_{C_G(g)}(\Gamma).
$$
Indeed the fixed tuples under conjugation by $g$ are exactly the homomorphisms into $C_G(g)$ together with $t$ free labels there. In the other direction there is a single-call identity
$$
 |G| U_G(\Gamma)=H_G(\Gamma\times\mathbb Z).
$$
The extra generator commutes with the original generating set and counts the same fixed pairs.

For nonabelian $G$, put $b=|G|$, $z=|Z(G)|$, and $c=\max_{g\notin Z(G)}|C_G(g)|<b$. If the presentation has $r$ generators, all the noncentral terms total at most $b^{r+1}c^t$. Fix an integer $L$ so that $b(c/b)^L<1$ and use $t=L(r+1)$. The noncentral terms total strictly less than $b^t$. The exact recovery is
$$
 H_G(\Gamma)=\frac1z\left\lfloor\frac{bU_G(\Gamma*F_t)}{b^t}\right\rfloor .
$$
The construction adds linearly many circles, and the integers have polynomial bit length. For abelian $G$ the two counts agree. In particular the unmarked count is in FP for finite abelian $G$ and #P-complete under polynomial-time Turing reductions for every finite nonabelian $G$, using the group-homomorphism dichotomy. It belongs to #P by accepting only the lexicographically least tuple in each conjugation orbit. For a disconnected input this canonical choice is made separately on each connected component. [Samperton and Weiß, Theorem 1](https://arxiv.org/abs/2602.02885)

The same exact transfer works for any fixed subgroup $B\le\mathrm{Aut}(G)$ acting on a pinned equation system whose constants are fixed pointwise by $B$. On adjoining $t$ free labels multiply the original fixed-assignment count for $\beta\in B$ by $|\mathrm{Fix}_G(\beta)|^t$. Every nonidentity automorphism fixes a proper subgroup, so the same linear choice of $t$ with a suitable constant $L$ leaves a total below $|G|^t$ from nonidentity automorphisms. Multiplying the orbit count by $|B|$ and taking its leading integer quotient recovers the original assignment count. Conjugation is the case $B=\mathrm{Inn}(G)$.

## Eliminating fixed constants with a copy of the target

Every pinned finite group-equation count reduces with a fixed number of calls to $H_G$ on unpinned presentations, and hence to the unmarked map count. Let $P$ have a reference copy of $G$ given by its multiplication table, and replace every constant in the equations by the corresponding generator of this copy. Write $P_N$ for the presentation which further kills $N\triangleleft G$ in that copy. It is unnecessary to assume the reference map $G\to P$ is injective. A homomorphism $P\to G$ contributes to $H_G(P_N)$ precisely when its restriction to the reference copy kills $N$. Möbius inversion on the fixed lattice of normal subgroups isolates the count of homomorphisms whose restriction has trivial kernel. Each such restriction is an automorphism of $G$, and applying its inverse identifies its extension fiber with the original pinned equation solutions. Thus the signed sum
$$
\frac{1}{|\mathrm{Aut}(G)|}\sum_{N\triangleleft G}\mu(1,N)H_G(P_N)
$$
is the pinned count. Inserting a spanning forest with one root for each pinned vertex expresses arbitrary relative map counts in this pinned word model. In an unmarked component the additional group-action quotient is handled by the preceding Burnside identity. Conversely, the word disks on a marked wedge realize every pinned equation count exactly.

This also permits counts stratified by image or stabilizer. A representation has image in a specified subgroup $J\le G$ exactly when all its generators lie in $J$, so the counts into fixed subgroups, followed by subgroup Möbius inversion, give the counts with exact image. An exact image $J$ has conjugation stabilizer $C_G(J)$. Group the counts over conjugate subgroups and divide by $|G|/|C_G(J)|$ to recover the number of free classes of that image type.

## Connected finite covers and prescribed image

The same free-generator argument gives the full exact dichotomy for surjective homomorphisms to $G$ and for their conjugacy orbits. Fix $r$ original generators and put $b=|G|$. An assignment on $\Gamma*F_t$ that fails to surject has all of its free labels in some maximal proper subgroup of $G$. If $c<b$ is the largest such subgroup size and there are $J$ such subgroups, the number of failures is at most $J b^r c^t$. For $t$ linear in $r+1$ this is below $b^t/2$. Dividing the surjective count by $b^t$ and rounding to the nearest integer recovers $H_G(\Gamma)$. Every surjective representation has stabilizer $Z(G)$, so its conjugacy orbit count can first be multiplied by $|G|/|Z(G)|$. The abelian algorithm follows by subgroup Möbius inversion from abelian homomorphism counts. This classifies exact counting of connected principal $G$-covers. A canonical orbit representative is a polynomially checkable witness.

For ordinary $n$-sheeted covers, the monodromy group is $S_n$. Isomorphism classes are conjugacy orbits, and connectedness is transitivity on the $n$ labels. For each fixed $n\ge3$, consider only transitive representations into $S_n$. Let $b=n!$. In Burnside's sum, the identity term equals $H_{S_n}(\Gamma)b^t$ minus the number of intransitive tuples. Each intransitive tuple preserves some nonempty proper subset of the $n$ labels. The union bound over the fixed proper setwise stabilizers bounds the loss by $J b^r c^t$ for a constant $c<b$. The remaining conjugation terms admit a bound of the same form, since a nonidentity permutation has a proper centralizer for $n\ge3$. With linear $t$ the absolute error is below $b^t/2$. Multiplying the connected cover count by $b$, dividing by $b^t$ and rounding recovers $H_{S_n}(\Gamma)$. This proves #P-completeness under Turing reductions for connected $n$-sheeted covers for each fixed $n\ge3$, and the unrestricted cover count has the same threshold. For $n=1$ or $2$, the count is polynomial since $S_n$ is abelian and the connectedness condition removes only known intransitive counts. The manifold construction below transfers both cover statements to the stated closed PL inputs. Kuperberg and Samperton study the stricter homology three-sphere input class. [Kuperberg and Samperton, Corollary 1.2](https://msp.org/gt/2018/22-6/gt-v22-n6-p10-p.pdf)

## Affine hardness for every nonabelian simple group

For nonabelian simple $G$ the loss of pins can be handled by one explicit almost parsimonious construction. By the Maurer–Rhodes functional completeness theorem, every fixed-arity map $G^j\to G$ is given by a word with constants. Guard inputs to a two-element alphabet, express each Boolean gate by a word that tests its truth table, and force the output to one. All non-input wires have unique values once the inputs are set. Thus the pinned count is the input circuit's number $N$ of satisfying assignments. [Maurer and Rhodes](https://www.ams.org/journals/proc/1965-016-03/S0002-9939-1965-0175971-0/)

Let $W=G^G$ be the group of all unary word functions. Fix a nonidentity diagonal constant in $W$. Its normal closure in $W$ is all of $W$: commuting it with a function supported on one coordinate gives a nonidentity function supported there, since $G$ is centerless. Simplicity then gives the full copy of $G$ on that coordinate. It follows that the unary identity function has a word representative $w(x)$ that is a product of conjugates of pinned constants and their inverses. If all constants collapse to the identity, $w$ evaluates to the identity on every $x$.

Add the equations $x=w(x)$ for all wires, then replace the constants by the reference copy of $G$. Every homomorphism out of the resulting presentation restricts to the trivial map or to an automorphism on that copy. In the trivial case all wires are forced to one, giving one representation. In each automorphism case the added equations hold identically, so there are exactly $N$ representations. They are surjective, since the reference copy alone maps onto $G$. We obtain exactly $1+|\mathrm{Aut}(G)|N$ based classes and $1+|\mathrm{Out}(G)|N$ free classes. Counting nontrivial classes modulo target automorphisms is therefore parsimonious. The free count itself gives a single-call affine reduction. The same identity also transfers any modular count with modulus relatively prime to $|\mathrm{Out}(G)|$. The almost parsimonious conclusion here comes from a presentation compiler. The distinct homology three-sphere theorem of Kuperberg and Samperton imposes geometric hypotheses and proves the stronger source restriction by a different construction. [Kuperberg and Samperton, Theorem 1.1](https://msp.org/gt/2018/22-6/gt-v22-n6-p10-p.pdf)

## Closed PL manifolds of every fixed dimension at least four

For every fixed $d\ge4$, a finite presentation can be converted in polynomial time to a closed connected oriented triangulated PL $d$-manifold $M$ with the presented fundamental group. The construction even gives $M$ as a hypersurface in $S^{d+1}$ with simply connected exterior. Here is a size-controlled proof.

First use the usual disk and mapping-cylinder construction to make a finite simplicial presentation complex $K$ of dimension two. For a word, map its subdivided circle simplicially to the generator wedge and use the order complex of the simplicial mapping-cylinder face posets followed by a cone on the boundary. This takes polynomial size in the word lengths. Embed the vertices of $K$ at distinct integer parameters on the moment curve in $\mathbb R^{d+1}$. Every set of at most six distinct points is affinely independent, so pairwise intersections of the embedded simplices are exactly their common faces. The coordinates have polynomial bit length.

Construct a triangulation of a large ambient cube containing $K$ in its interior. Include in a rational hyperplane arrangement equations cutting out the affine span of each simplex of $K$ and extensions of its supporting facet hyperplanes within that span. It follows that every simplex of $K$ is a union of cells of the arrangement. In the fixed ambient dimension the arrangement has polynomially many faces. It can be built by incrementally clipping rational convex cells, with each vertex obtained by solving a system of bounded dimension using input hyperplanes. Vertices, incidence lists and barycenters have polynomial size. Triangulate the cell structure by flags of faces. The flag length is bounded by the ambient dimension, so this also has polynomial size. Now take the closed derived regular neighborhood $W$ of the embedded $K$ away from the ambient boundary, and output $M=\partial W$. Two barycentric subdivisions suffice to produce the regular neighborhood from the full subdivided subcomplex, and their cost is polynomial in fixed dimension. The boundary inherits the orientation of the neighborhood in the cube. [Rourke and Sanderson, Regular Neighbourhoods](https://doi.org/10.1007/978-3-642-81735-9_3) · [Koda, Martelli and Naoe, Four-manifolds with shadow-complexity one](https://www.numdam.org/item/AFST_2022_6_31_4_1111_0.pdf#page=5)

The neighborhood retracts onto $K$, and its complement of $K$ retracts onto its boundary by the regular-neighborhood mapping-cylinder description. Paths, loops and null-homotopy disks in $W$ can miss $K$ by PL general position since $2+\dim K<d+1$. Thus $M$ is connected and its inclusion induces an isomorphism on fundamental groups. The exterior is similarly homotopy equivalent to $S^{d+1}\setminus K$, which is simply connected by general position. The construction proves that the based and unbased finite-target counting dichotomies persist on this class of closed oriented PL manifolds, for fixed targets satisfying $\pi_i(Y)=0$ through degree $d$. For simple $G$ the explicit affine hardness also transfers. On arbitrary triangulated $d$-manifolds the abelian algorithm uses the spanning-tree presentation and Smith normal form, and the nonabelian #P upper bound uses canonical group labels. The transfer uses the induced isomorphism of fundamental groups and allows different higher homotopy groups.

# Counting lifts in finite Postnikov types

These results count ordinary homotopy classes, based classes, or classes relative to a specified marking, as stated. A finite Postnikov type here has finitely many components and finitely many nonzero homotopy groups, each finite. In any fixed source-dimension range the fixed targets used below can be represented by finite simplicial complexes. Complexity completeness is under polynomial-time counting reductions, with the output written in binary.

## The stabilizer correction in any Postnikov stage

Let \(p:E\to B\) be a Postnikov stage with fiber \(K(M,n)\), and let \(b:X\to B\) be a prescribed base map, where \(M_b\) is its induced coefficient system. The \(k\)-invariant gives the obstruction in \(H^{n+1}(X;M_b)\). If that obstruction vanishes, lifts up to homotopy over the fixed \(b\) form a torsor for \(H^n(X;M_b)\). Lifts projecting to the homotopy class \([b]\) are the orbits of this torsor under \(\pi_1(\operatorname{Map}(X,B),b)\). Indeed, path lifting identifies fibers over any two maps in the same mapping-space component, and two lifts over \(b\) become homotopic exactly when a base loop carries one fixed-base lift class to the other. With a specified marking on a subcomplex, use relative cohomology and the mapping space with the base marking fixed. This is the connected-component exactness rule of the mapping-space fibration. [Čadek et al., simplicial Postnikov methods](https://arxiv.org/abs/1211.3093) · [Čadek, Krčál and Vokřínek, lifting-extension](https://arxiv.org/abs/1307.6444)

For a two-stage simply connected type
\[
Y=\operatorname{hofib}\bigl(K(A,k)\xrightarrow{\kappa}K(B,\ell+1)\bigr)
\]
with fixed finite abelian \(A,B\) and \(\ell\ge k\ge2\), this gives an explicit formula. Sum over \(\alpha\in H^k(X;A)\) with \(\alpha^*\kappa=0\). The summand is
\[
\left|H^\ell(X;B)\big/\operatorname{im}D_\alpha\kappa\right|,
\qquad
D_\alpha\kappa:H^{k-1}(X;A)\longrightarrow H^\ell(X;B).
\]
The derivative \(D_\alpha\kappa\) is the induced map on the two fundamental groups of the mapping spaces. On \(\beta\) it is the slant product with \(S^1\) of the pullback of \(\kappa\) along the map with class \(\alpha+\beta\smile t\) on \(X\times S^1\), where \(t\) is the integral generator of \(H^1(S^1;\mathbb Z)\). Choose the product orientation so that \(H^{k-1}(X;A)\) has this identification with the loop group. Acting on the nullhomotopy torsor for \(\alpha^*\kappa\), the derivative translates the lift coordinate. This proves the quotient formula.

Use the degreewise finite simplicial cocycle models for the Eilenberg–Mac Lane spaces and choose a fixed simplicial cocycle representing \(\kappa\). Evaluating the obstruction and the derivative on a generating list reduces to pullback and slant calculations on \(X\) and a fixed simplicial prism. Integral normal forms with finite coefficient relations compute the cokernel order in polynomial time. To put the total count in \(\#P\), guess one canonical cohomology coordinate tuple for \(\alpha\), reject when the obstruction is nonzero, and then guess one canonical coordinate tuple for the indicated cokernel. The polynomial number of bits suffices for both tuples. In particular, when \(\kappa\) is an \(H\)-map, its induced map on \(H^k(X;A)\) is a homomorphism and \(D_\alpha\kappa\) has the same image as \(D_0\kappa\) by translation. In that case the count is the product of the kernel order and the fixed cokernel order, both computable in polynomial time by evaluating on generators.

For any fixed finite Postnikov type and fixed source dimension, the more general orbit rule always gives a finite count, with a single-exponential direct algorithm. Choose a degreewise finite Kan model of the target. It exists because a minimal Kan model has finitely many vertices and finitely many simplices with each fixed boundary in each degree, using the finite relative homotopy groups. Enumerate the simplicial maps \(X\to Y\) and \(X\times\Delta^1\to Y\) with any required markings. The latter give the edges of the mapping space, and homotopy classes are its components. In fixed source dimension the finite tables and the prism-size factor are constant. Thus the number of candidates is at most exponential in the number of simplices. For a finite-complex target model in source dimension at most \(d\), one may take the \((d+1)\)-skeleton of the fixed Kan model's realization and replace the resulting finite simplicial set up to homotopy by a finite simplicial complex. The inclusion into the full type is \((d+1)\)-connected, so the count of maps and their homotopies in that range is preserved. [Čadek et al., finite simplicial-set to complex conversion, Proposition 3.5](https://arxiv.org/pdf/1302.2370#page=16)

## A square invariant and a sharp counting threshold

Fix even \(k\ge 2\), put \(F=\mathbb F_3\), and let \(Y\) be the fiber of the square map \(K(F,k)\to K(F,2k)\). Its only nonzero homotopy groups are copies of \(F\) in degrees \(k\) and \(2k-1\). The universal square is nonzero, as the sum of the two degree-\(k\) generators on \(S^k\times S^k\) has square twice their product. In a cocycle model an \(n\)-simplex of \(Y\) is a pair \((a,h)\) with \(a\in Z^k(\Delta^n;F)\), \(h\in C^{2k-1}(\Delta^n;F)\), and \(\delta h=a\smile a\). The coboundary map from cochains to cocycles is surjective on each simplex, since each simplex is acyclic in positive degree, and it is a Kan fibration of simplicial abelian groups. The simplicial cochain space is contractible because a compatible cochain on the boundary of a simplex extends by assigning values on the remaining faces. This makes the stated pullback a Kan model of the homotopy fiber.

For unmarked \(X\), the derivative of the square at \(\alpha\) is \(2\alpha\smile-\). Expand \((\alpha+\beta\smile t)^2\) on \(X\times S^1\). The term quadratic in \(t\) is zero, and the slant product of the mixed terms is \(2\alpha\smile\beta\). The preceding formula now reads
\[
|[X,Y]|=
\sum_{\substack{\alpha\in H^k(X;F)\\ \alpha^2=0}}
3^{\,\dim H^{2k-1}(X;F)
      -\operatorname{rank}\left(2\alpha\smile-:
        H^{k-1}(X;F)\to H^{2k-1}(X;F)\right)}.
\]
For a specified marking \((a_S,h_S):S\to Y\), let the primary classes vary over classes of cocycles \(a\) extending \(a_S\), modulo relative coboundaries. This is an affine copy of \(H^k(X,S;F)\) whenever it is nonempty. For each such \(a\), choose any cochain extension \(\widetilde h_S\) of \(h_S\). The obstruction is the relative class of \(a\smile a-\delta\widetilde h_S\) in \(H^{2k}(X,S;F)\). When it vanishes, the summand is the order of \(H^{2k-1}(X,S;F)\) modulo the image of \(2[a]\smile-:H^{k-1}(X,S;F)\to H^{2k-1}(X,S;F)\). This follows from the same loop calculation with the \(S\)-coordinate fixed, so the mixed term has relative coefficients. It also follows directly that the marking and the torsor coordinates are computable by finite-field cochain arithmetic.

**Dimension \(2k-2\).** The obstruction and orbit groups vanish, so the count is \(3^{\dim H^k(X;F)}\), and is in FP. The relative count is either zero or the order of the relative primary group by the same argument.

**Dimension \(2k-1\).** Every primary class lifts, but the count is \(\#P\)-complete. Given a simple graph on \(n\) vertices, take a wedge of \(S^k_v\) over its vertices. For each edge \(e=(u,v)\) take \(r=n+1\) private \((k-1)\)-spheres \(S^{k-1}_{e,i}\). Attach one \((2k-1)\)-cell per private sphere using the top attaching class from \(S^{k-1}\times S^k\), with the first sphere mapped to \(S^{k-1}_{e,i}\) and the second sphere mapped by the difference of the two inclusions in \(S^k_u\vee S^k_v\). The cellular boundary of every top cell is zero. This is automatic for \(k\ge4\). For \(k=2\) it follows from the cellular map of pairs from the product and the zero top boundary in the product. The degree-\(k\) and degree-\((k-1)\) cohomology groups have the displayed spheres as their dual bases. The top cohomology has one coordinate per private sphere.

Compare each cell with the map from \(S^{k-1}\times S^k\) extending the indicated maps on the two spheres and giving degree one on its top relative cell. The value of \(\alpha\smile\beta\) on that coordinate is, up to its orientation sign,
\[
\beta_{e,i}(\alpha_u-\alpha_v).
\]
The derivative matrix is diagonal in the private coordinates, nonzero on a coordinate exactly when the endpoints have different colors. Thus the count for this \(X\) is
\[
\sum_{\alpha\in F^n} (3^r)^{\,\#\{\{u,v\}:\alpha_u=\alpha_v\}}.
\]
Take the residue modulo \(3^r\). Since \(3^r>3^n\), the residue is exactly the number of proper 3-colorings. Counting these is \(\#P\)-complete. All attaching maps use fixed templates, and each can be replaced by a simplicial mapping cylinder and cone with bounded size and the same dimension, giving a polynomial reduction. For \(k\ge4\) the hard sources are simply connected. The target is simply connected, so based and free classes agree on the connected sources. [Dyer and Greenhill, counting graph homomorphisms](https://web.maths.unsw.edu.au/~csg/papers/hcompl.pdf) · [Čadek et al., simplicial dimension control for attachments](https://arxiv.org/pdf/1302.2370#page=16)

**The simply connected source threshold when \(k=2\).** If \(\dim X\le3\) and \(X\) is simply connected, \(H^1(X;F)=0\) and \(H^4(X;F)=0\), so the count is \(3^{b_2+b_3}\). At dimension four it is \(\#P\)-complete on simply connected sources. Encode a Boolean circuit by homogeneous quadratic equations in a shared anchor \(t\) and wire variables \(x_i\) over \(F\). Include \(x_i^2=t x_i\) for every wire. Use equations \(t z=xy\) for AND, \(t z=t^2-tx\) for NOT, and \(t z=t^2\) for acceptance. When \(t=0\) every wire is zero. When \(t\ne0\), dividing all wires by \(t\) gives the unique gate evaluation for each satisfying input. Hence the number of solutions is \(1+2\#\mathrm{SAT}\).

Realize the equations as cup-square coordinates on a wedge of 2-spheres with 4-cells. For a homogeneous quadratic \(Q\), attach along the sum of Hopf maps with coefficients twice the diagonal coefficients and mixed Whitehead products with the off-diagonal coefficients. The cup square evaluates to \(2Q\) on its top cell. This is the usual Hopf invariant calculation, by mapping the wedge to \(S^2\) with the specified degrees and comparing the attachment cones. Since \(2\) is a unit in \(F\), the cup-square obstruction holds precisely when each equation holds. These sources have \(H^1=H^3=0\), so every vanishing primary class supplies exactly one homotopy class. This preserves the stated affine relation between counts. The same construction in dimension \(2k\) works for any even \(k\) by using Whitehead squares on \(S^k\), whose Hopf invariant is two up to the orientation choice. [Čadek et al., Whitehead products and Hopf invariant](https://arxiv.org/pdf/1302.2370#page=19) · [Valiant, complexity of enumeration](https://doi.org/10.1137/0208032)

## Two-types with nontrivial fundamental group

For a finite two-type with fundamental group \(G\), module \(M=\pi_2\), and \(\kappa\in H^3(G;M)\), fix a connected source. A based class of base maps into \(BG\) is a homomorphism \(\phi:\pi_1(X)\to G\). Its based mapping-space component has trivial fundamental group, since a loop is a map \(X\times S^1\to BG\) with the loop over the marked point fixed. Its unbased mapping-space component has fundamental group \(C_G(\operatorname{im}\phi)\), since the loop label must commute with all source labels. Thus the based contribution of \(\phi\) is zero when \(\phi^*\kappa\ne0\). Otherwise it is \(|H^2(X;M_\phi)|\). The unbased contribution is summed over conjugacy classes of \(\phi\) and is the number of affine centralizer orbits on the lift torsor. The linear part of the action on differences is the induced module action. Its displacement on a chosen origin is computed by the Postnikov equation on the base prism. For a trivial module action it is translation by the slant of \(\kappa\) on \(X\times S^1\).

Both counts are in \(\#P\) for fixed finite \(G,M,\kappa\). One can guess an edge labelling on the 1-skeleton, normalized to identity on a rooted spanning tree, and test the triangle equations. Distinct such labellings encode distinct homomorphisms. Compute the obstruction and the cohomology group by finite twisted cochain linear algebra. For unbased counting keep a canonical conjugacy representative of the base labelling. To compute each element of the affine centralizer action, use the prism with its vertical labels given by that element in the spanning-tree normalization. Solve the \(M\)-cochain equation with the starting lift fixed and compare the other endpoint with the chosen origin. The inclusion of the starting copy of \(X\) is a homotopy equivalence, so this relative equation is solvable. Its induced action on endpoint classes is independent of the temporary prism solution. The centralizer size is a constant, so lexicographic minimality among canonical cohomology coordinates is a polynomial-time orbit test with one accepted representative per orbit.

### A split action can already make dimension two hard

Take \(G=C_2\), \(M=\mathbb F_3\) with sign action, and \(\kappa=0\). Use the fixed Borel two-type \(EC_2\times_{C_2}K(M,2)\). For an input graph use one loop \(g_v\) per vertex. For each edge \(\{u,v\}\) and each of \(r=n+1\) copies, add a private loop \(z\) and two attaching words \(z^3\) and \([g_u,[g_v,z]]\). Every labelling of the shared generators by \(C_2\) extends to a unique base labelling, since \(z^3=1\) forces \(\phi(z)=1\) and all commutators map to \(1\).

Write \(\chi(g)\in\{\pm1\}\subset\mathbb F_3\) for the sign of the chosen label. The twisted cellular coboundary from degree one to degree two is the matrix of evaluated Fox derivatives. For \(z^3\) its private entry is \(1+1+1=0\). For \([g_u,[g_v,z]]\), its only potentially nonzero entry is in the private \(z\)-column and is \((\chi(g_u)-1)(\chi(g_v)-1)\). To check this, the evaluated derivative of \([a,b]\) is \((1-\chi(b))Da+(\chi(a)-1)Db\). The inner commutator has sign one and \(z\) has sign one. The private entry is nonzero exactly when both endpoints are labelled \(-1\). Thus if \(j\) is the number of edges with both endpoints selected, \(\dim H^2=2rm-rj\), with \(m\) the number of edges. Dividing the based count by \(3^{rm}\) gives \(\sum_{\mathrm{labels}}(3^r)^{m-j}\). Its digit in position \(m\) is the number of independent sets, since \(3^r>2^n\). The affine action on each free fiber is the sign action, since the split Borel construction has a zero section. Its orbit number is \((3^{2rm-rj}+1)/2\). Therefore twice the free count minus \(2^n\) gives the based count used above. Both counting problems are \(\#P\)-complete already in dimension two. In dimension one the fixed target gives only its abelian fundamental-group labellings, and both counts are in FP. The word templates have bounded length and attach through simplicial cylinders and cones, preserving dimension and class counts. [Fox, free differential calculus](https://doi.org/10.2307/1969736) · [Provan and Ball, exact independent-set counting via bipartite vertex covers](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Provan.pdf)

### A nonzero invariant with trivial action separates based and free counts

Take \(G=(\mathbb F_2)^3\), \(M=\mathbb F_2\) with trivial action, and \(\kappa=t_1t_2t_3\), the product of the three coordinate classes of \(H^1(BG;\mathbb F_2)\). The target is the homotopy fiber of \(BG\to K(\mathbb F_2,3)\) representing \(\kappa\). Starting from a graph with \(n\) vertices and \(m\) edges, take one loop \(g_v\) per vertex and attach a commutator 2-cell at each edge \(\{u,v\}\). Every base labelling by \(G\) exists. The obstruction group in degree three is zero, and the fixed-base torsor is \(\mathbb F_2^m\) because all untwisted cellular boundaries of the commutator cells vanish.

For a base label \(\phi\) and \(\gamma\in G\), the centralizer translation vanishes exactly when
\[
\det\bigl(\phi(g_u),\phi(g_v),\gamma\bigr)=0
\quad\text{for every edge }\{u,v\}.
\]
For each cell, map the corresponding torus into the source using its two loops and the commutator disk. Slant over \(S^1\) evaluates \(\kappa\) on that torus times the loop circle. The three coordinate 1-classes have square zero there, so their triple product evaluates to the indicated determinant. These torus fundamental cycles give all degree-two coordinates.

The zero \(\gamma\) satisfies the test for all \(8^n\) labellings. For any of the seven nonzero \(\gamma\), project all labels to the four-element vector space \(G/\langle\gamma\rangle\). The determinant test says that adjacent projected labels are linearly dependent. This is the homomorphism condition into the reflexive graph \(H\) with a universal zero vertex and three nonzero vertices, with no edges between different nonzero vertices. Every projected labelling has \(2^n\) lifts. Burnside's formula gives the exact free count
\[
|[X,Y]|=2^m\bigl(8^n+7\cdot 2^n\operatorname{hom}(\Gamma,H)\bigr)/8 .
\]
The target graph \(H\) is connected and reflexive but is not complete, so its homomorphism count is \(\#P\)-complete. Thus free counting into the fixed two-type is \(\#P\)-complete in source dimension two. For the same target, the based count in all dimensions at most two is \(|H^1(X;G)|\,|H^2(X;\mathbb F_2)|\) for connected \(X\), computable in polynomial time. The distinction comes from the action of base loops on the lift torsor. [Dyer and Greenhill, counting graph homomorphisms](https://web.maths.unsw.edu.au/~csg/papers/hcompl.pdf)

The based count becomes \(\#P\)-complete at dimension three for this target. Take anchor loops \(a,b,c\) and graph-vertex loops, and glue copies of \(T^3\) along their 1-skeleta to enforce determinant zero on the chosen triples. For a bipartite graph, for each left variable \(u\) use \((u,a,b)\) and \((u,a,c)\). For each right variable \(v\) use \((v,b,a)\) and \((v,b,c)\). Each edge uses \((u,v,c)\). Include the 2-skeleton of an anchor torus on \((a,b,c)\). Compare the based count for this input to the count after adding the missing anchor 3-cell. The 3-torus fundamental classes give independent top coordinates for the obstruction, as each torus is glued along its 1-skeleton. The anchor cell also has zero cellular boundary. Hence the difference selects exactly the labellings where \((a,b,c)\) is a basis, and the common factor \(|H^2(X;\mathbb F_2)|\) can be divided out. For each of the \(168\) ordered bases, the vertex conditions force the left values to lie on the \(a\)-line and the right values on the \(b\)-line. The edge conditions then count independent sets. This yields the claimed counting reduction. The same construction with the three anchors prescribed to be the coordinate basis gives relative hardness without the subtraction.

These are written proofs. The stable and lifting-extension algorithms in the cited literature provide the underlying finite models and low-dimensional mapping-group context. The counting reductions here use the orbit action from the specific Postnikov invariants or module actions as computed above.

# A finite state sum for arbitrary finite Postnikov towers

Fix a dimension $d$ and a finite connected target $Y$ whose homotopy groups through degree $d$ are finite. Let $(X,A)$ be a finite simplicial input of dimension at most $d$, with a prescribed map $f:A\to Y$. The number of relative homotopy classes is an explicitly known rational factor times the number of satisfying assignments of a finite local constraint system. The alphabets and relations are fixed by $Y,d$. Given a width-$t$ tree decomposition of the source 1-skeleton, this gives an exact algorithm in time $2^{O_{Y,d}((t+1)^{d+1})}\operatorname{poly}(|X|)$. No treewidth condition on a marked map is needed beyond that on the source. In particular the count has a one-query polynomial-time reduction to a finite constraint count without a width promise.

## From components to homotopy cardinality

Use the fixed Postnikov $d$-type $P_dY$. Replacing the target by it preserves relative homotopy classes on $X$, by lifting maps and homotopies in dimensions at most $d+1$. Let $Z$ be the space of maps satisfying the marking into $P_dY$. It has finite homotopy groups, finitely many components, and homotopy groups zero above a fixed degree, by the relative Postnikov tower. For such a space the homotopy cardinality weights each component by the alternating product of its positive homotopy group orders. The free loop space satisfies
$$
 |LZ|_{\mathrm h}=|\pi_0 Z|.
$$
On each component $C$ of $Z$, free-loop evaluation has base $C$ and fiber $\Omega C$. Their cardinalities multiply to one since the based path space of $C$ is contractible. Mapping into $P_dY$ on $W=X\times S^1$ with $D=A\times S^1$ pinned to $f$ constant in the circle coordinate gives precisely this loop space. [Faria Martins and Porter, higher homotopy cardinality](https://arxiv.org/abs/2301.02491) · [Freed–Hopkins–Lurie–Teleman, finite path integration](https://arxiv.org/abs/0905.0731)

## Exact weights from the Postnikov equations

Write $G=\pi_1(Y)$ and $M_i=\pi_i(Y)$ for $2\le i\le d$. Choose fixed degreewise finite simplicial Postnikov models. A configuration in stage one gives flat $G$ labels on oriented edges with a prescribed restriction to $D$. Each stage $i\ge2$ adds an $M_i$ label on each oriented $i$-simplex and requires its twisted coboundary on each $(i+1)$-simplex to equal the pullback of a fixed cocycle representing the $k$-invariant. The local coefficient transports use the stage-one labels. This is the cochain construction of the Postnikov fibration: over a fixed configuration of lower stages, the lifts are the cochains solving the displayed twisted equation relative to their pinned values. Since the target, the levels and the relevant simplex dimensions are fixed, the cocycle evaluations and transport rules are fixed finite tables. A model of the map from $Y$ into this tower is fixed in advance, so the labels prescribed on $D$ are computable by pullback. [Čadek et al., simplicial Postnikov systems](https://arxiv.org/abs/1211.3093)

Let $n_j$ be the number of relative $j$-simplices of $(W,D)$. For the groupoid of flat group-label configurations, every unmarked vertex supplies one independent gauge in $G$. The weight per raw stage-one configuration is $|G|^{-n_0}$. This holds also when some stabilizers are nontrivial, since an orbit of size $|G|^{n_0}/s$ with stabilizer order $s$ contributes $1/s$.

Over one fixed lower-stage configuration with a lift, the stage-$i$ raw cochains form an affine copy of $Z^i(W,D;M_i)$. The homotopy groups of the lift space in degrees $0$ through $i$ are the groups $H^{i-j}(W,D;M_i)$, interpreting degree zero as a torsor of components. Its homotopy cardinality is therefore the raw number of solutions multiplied by
$$
\prod_{j=0}^{i-1}|M_i|^{(-1)^{i-j}n_j}.
$$
Indeed $|H^j|=|Z^j|/|B^j|$ and $|B^{j+1}|=|C^j|/|Z^j|$, so the alternating product cancels all intermediate cocycle cardinalities. A lower configuration with no lift contributes zero. For weighted sums the same identity holds with any weight constant on relative homotopy classes of lifts. Applying the homotopy-cardinality sum over base components, inductively with these class weights, gives the same universal factor for each complete raw configuration. Thus the required ordinary class count is exactly
$$
 \frac{1}{|G|^{n_0}}
 \left(\prod_{i=2}^{d}\prod_{j=0}^{i-1}|M_i|^{(-1)^{i-j}n_j}\right)
 \#\{\text{complete label configurations on }(W,D)\}.
$$
This identity handles nontrivial actions and all Postnikov invariants. For $d=2$ it gives the relative surface proof's factor $|M_2|^{n_0-n_1}/|G|^{n_0}$.

## The width bound

Give $S^1$ a fixed triangulation and use the simplicial prism triangulation of $W$. Lift each bag of the source tree decomposition to include every circle vertex above it. The resulting bags give a tree decomposition of the product 1-skeleton with width $O(t+1)$. Every constraint is supported on a simplex, whose vertices form a clique and occur in some bag. For each label, the bags containing its supporting vertices are connected, since they are an intersection of connected subtrees. Keep that label in precisely these bags. A bag contains $O_d((t+1)^{d+1})$ label slots, since labels are attached to faces of dimensions at most $d$. The usual table for introducing, forgetting and joining assignments evaluates the constraint count within the claimed bound. All integer bit lengths are polynomial in the input because each simplex supplies a label from a fixed alphabet. The final rational normalization is evaluated by exact arithmetic and gives an integer.

# Exact relative homotopy counting on compact surfaces

## Theorems

**Surface counting.** Fix a finite connected simplicial target $Y$ with finite fundamental group. Given a triangulated compact surface $S$, a subcomplex $A$, and a simplicial map $f\colon A\to Y$, there is a polynomial-time algorithm for the number of homotopy classes relative to $A$ of extensions $S\to Y$ of $f$. The output is a nonnegative integer in binary or countably infinite. There are no bounds on genus, on the number of boundary components, or on the markings, and the surface may be disconnected or nonorientable. The target's second homotopy group may be infinite.

**Width counting.** Fix any connected 2-type with finite homotopy groups $G=\pi_1$ and $M=\pi_2$ and fixed local labeling data for the prescribed map. On a simplicial pair $(X,A)$ of dimension at most two equipped with a tree decomposition of its 1-skeleton of width $t$, the same integer count takes $(|G||M|)^{O((t+1)^3)}\operatorname{poly}(|X|)$ time, with the decomposition size included in the input. This applies to a fixed finite $Y$ with finite $\pi_1,\pi_2$ and simplicial prescribed map, using its 2-type.

**Pseudomanifold counting.** The surface theorem holds on every pure two-dimensional simplicial complex in which each edge lies in one or two triangles, with arbitrarily marked or unmarked vertices, including at disconnected links.

## Turning ordinary counting into a relative state sum

Write $P=P_2Y$ for the second Postnikov stage. The map $Y\to P$ has 2-connected homotopy fiber. A homotopy between two maps on $X$ has a domain of dimension at most three. Relative obstruction theory for the map to $P$, applied to extensions and to such homotopies with their prescribed ends, gives a bijection of the relative homotopy classes in $Y$ and $P$. One can replace $Y\to P$ by a fibration when applying the lifting argument.

For a space $Z$ with finitely many components and finite homotopy groups vanishing in sufficiently high degree, define

$$
|Z|_h=\sum_{[z]\in \pi_0(Z)}\ \prod_{i\ge 1}|\pi_i(Z,z)|^{(-1)^i}.
$$

This cardinality is multiplicative in fibrations with connected base of this finiteness type. To see the contribution from disconnected fibers, let $\pi_1$ of the base act on fiber components. Each orbit gives a component of the total space, and the long exact sequence uses the stabilizer in degree one. Alternating orders in that sequence give the base factor times the contribution of one fiber component times its orbit size. Summing over the orbits gives the stated multiplicativity. In the evaluation fibration $LZ\to Z$ of the free loop space, the fiber at $z$ is $\Omega_z Z$. The component count of this fiber is $|\pi_1(Z,z)|$ and its higher groups are those of $Z$ shifted by one degree. Thus the two cardinalities cancel over every component of $Z$, giving

$$
|L Z|_h=|\pi_0(Z)|.
$$

Take $Z$ to be the space of maps $X\to P$ whose restriction is the prescribed map on $A$. Then $LZ$ is the prescribed mapping space on $(W,B)=(X\times S^1,A\times S^1)$, with boundary map via projection from $B$ to $A$. Here $G,M$ are assumed finite. Fix the action of $G$ on $M$ and a normalized 3-cocycle $\kappa$ representing the Postnikov class. Triangulate $W$ by the ordered staircase product with a fixed triangulated circle. In the 2-type cochain model, a map to $BG$ is represented by labels $\rho_{ij}\in G$ on the ordered edges satisfying $\rho_{ij}\rho_{jk}=\rho_{ik}$ on each triangle. The labels on $B$ are fixed. Relative homotopies to $BG$ are represented by one gauge label per vertex outside $B$, acting by change of trivialization. Flat labels specify the fundamental groupoid functor and endpoint gauges specify the natural isomorphisms fixed on $B$. These account for the full relative 1-type since $BG$ is aspherical.

Above fixed flat labels, lifts are represented by $M$-labels $c_{ijk}$ on triangles, based at the first vertex and prescribed on $B$, with the tetrahedral equation

$$
\rho_{01}c_{123}-c_{023}+c_{013}-c_{012}
 =\kappa(\rho_{01},\rho_{12},\rho_{23}).
$$

For example the cochain model has an $n$-simplex for each flat labeling of the edges of $\Delta^n$ together with a 2-cochain whose twisted differential on each tetrahedron is the pullback of $\kappa$. Faces restrict and degeneracies use the normalized cochains. Projection to the nerve of $G$ has fiber $K(M,2)$ and obstruction class $\kappa$. The tetrahedral equation expresses the associator of the skeletal 2-group. Relative lifting theory gives the same affine cochain set, with homotopy classes of lifts a torsor for $H^2(W,B;M_\rho)$ whenever the set is nonempty, and with $\pi_i=H^{2-i}(W,B;M_\rho)$ for $i=1,2$ on each component. These groups are finite, as are the sets of orbit representatives, which verifies the finiteness hypotheses on the mapping spaces used here.

Let $n_i$ count the $i$-simplices of $W$ outside $B$. The number of 2-cochain solutions for fixed $\rho$, when positive, is $|Z^2(W,B;M_\rho)|$. In the relative cochain complex $|C^i|=|M|^{n_i}$, and

$$
|Z^2|=|H^2|\,|\operatorname{im}\delta^1|,
\qquad
|\operatorname{im}\delta^1|
= \frac{|C^1|\,|H^0|}{|H^1|\,|C^0|}.
$$

Thus the fiber cardinality above $\rho$ equals its number of cochain solutions times $|M|^{n_0-n_1}$, also when that number is zero. Summing over the flat-label groupoid weights each orbit by its reciprocal stabilizer order. Equivalently sum over all flat labels and divide by the number $|G|^{n_0}$ of relative gauges. Hence the answer is exactly

$$
\boxed{\quad |\pi_0(Z)|=\frac{|M|^{n_0-n_1}}{|G|^{n_0}}\ 
 \#\{(\rho,c)\text{ on }(W,B)\text{ satisfying the prescribed labels and all equations}\}.\quad}
$$

This argument includes the affine action arising from $\kappa$. It also includes components with no marked vertex, where nonidentity automorphisms affect the count. For fixed finite $Y$, the projection to the cochain model can be prepared on a fixed ordered subdivision of $Y$. Concretely, assign flat labels representing the classifying map of $\pi_1$, then choose a 2-cochain lifting through the cocycle as specified by $Y\to P$. Pullback gives the fixed labels on $A$ and then $B$. Barycentric subdivision orders vertices by the dimension of their originating face, and simplicial maps may produce normalized degeneracies. The subdivision keeps bounded width with a bound in terms of the old width, since all simplices with vertex sets in an old bag give a new bag.

Each bag of the decomposition enlarges by the constant number of circle vertices. Each triangle or tetrahedron of $W$ has its vertices in a bag, by the clique property of tree decompositions. An edge or face label can be kept throughout the bags containing all its vertices, which form connected subtrees. Store the edge and triangle labels in each bag and impose each local equation in a bag containing its scope. Standard introduce, forget, and join counting sums assignments on this finite state space. There are $O((t+1)^3)$ stored labels per bag. Counts have polynomial bit length, and the boxed rational prefactor is evaluated by exact integer arithmetic. This proves the width theorem.

## Removing the dependence on the input surface width

After one barycentric subdivision, $A$ is full. In the triangulation write $t(x)$ for the sum of the barycentric coordinates of $x$ at vertices in $A$. Cut at $t=1/2$. The set $N=\{t\ge 1/2\}$ retracts onto $A$ by normalizing the coordinates in $A$ and linearly moving each point to that normalization. On every mixed triangle, the level set is a single segment connecting interior points of two different edges. The segments form circles or proper arcs, so the other side consists of compact surfaces $S_i$ with markings $B_i=S_i\cap N$, each a union of disjoint boundary intervals and full boundary circles. Subdivision at the cut is linear in the input. Components of $S$ wholly inside or wholly disjoint from $A$ fit the same convention, with no complement piece or no marking, respectively.

Restriction of maps on $S$ fixed on $A$ to maps on $N$ fixed on $A$ is a fibration since the polyhedral inclusions are cofibrations. Its base is contractible by the strong retraction. Fixing the chosen extension $f\circ r$ on $N$ therefore preserves the count, and the resulting count is the product of the counts on the pieces $S_i$ relative to $B_i$. In each interval of $B_i$, choose a point and retain only its constraint. Restriction from maps fixed on these points and on the marked circles to maps on the intervals fixed on their chosen points has contractible base, since each interval retracts to its point. This gives the same count. Each resulting $B_i$ thus consists of full boundary circles and marked points elsewhere on the boundary.

Prescribed maps can be homotoped on the marked subcomplex without changing the fiber's component count, by the same restriction fibration and path transport. Choose one fixed loop for each conjugacy class of $G$ to prescribe on the marked circles, and choose the same fixed target vertex on the marked points. A cut arc within an original triangle retracts to an edge or vertex in $A$. This gives an explicit edge path for the fixed map on each cut circle, whose conjugacy class is computed in the fixed finite group. The cut surfaces' orientability, Euler characteristic, boundary circles and point counts are computed from their triangulations.

Now use a standard model of each piece with the same surface classification data and the same boundary markings. In an orientable piece use an orientation-preserving homeomorphism and the induced orientations on the marked circles. On a nonorientable piece one can reverse the parametrization of any individual boundary circle by a homeomorphism fixing all other boundary circles. Indeed cap the circle with a small disk, move the disk once along an orientation-reversing loop disjoint from the other boundaries by isotopy extension, and return it to its original location. The final homeomorphism restricts to the complement with the desired reversal. Such a loop exists as a based detour through a crosscap. Consequently the canonical model can match the chosen boundary parametrizations. Point markings can be matched in boundary cyclic order.

The model surface is a chain of blocks with incoming and outgoing circles of fixed size. Use twice-punctured tori for handles, twice-punctured projective planes for crosscaps, and pairs of pants with one side boundary for the required boundary components. Cap the initial and final circles with disks. Choose fixed triangulated versions of the blocks and boundary loops, using separate boundary vertex sets and subdivisions if needed for simplicial gluing. The marked circle loops have fixed complexity since $G$ is fixed. Arbitrarily many marked points on an unpinned boundary are made by subdividing an edge and fanning from the opposite vertex of its incident triangle. A block bag enlarged along this fan needs only a constant number of additional vertices at a time. Bags for consecutive blocks share their seam circle. Thus the size is linear in the surface classification data and the number of markings, and the 1-skeleton has bounded pathwidth independent of the input. Applying the width theorem proves the surface result when $M$ is finite.

## Infinite second homotopy group

The universal cover of the fixed finite $Y$ is a finite simplicial complex since $G$ is finite. By Hurewicz, $M=\pi_2(Y)$ is its second homology and is a finitely generated abelian group. Use the same cut pieces and prescribed maps as above. For one connected piece $T$ with marking $D$, first examine the relative projection to $BG$. For each base map with monodromy $\rho$, the space of lifts is nonempty because obstruction degree three exceeds the dimension of $(T,D)$. The set of lift classes is a torsor for $H^2(T,D;M_\rho)$. The mapping space projected to $BG$ has a finite 1-type as base, and the class set over a base component is the orbit set of its finite automorphism group on this torsor. Thus an infinite lift group gives countably infinitely many classes on that piece.

If $D$ misses a boundary circle, some boundary edge is free. In the relative top cochain quotient, such an edge gives a one-sided relation killing all coefficients on its triangle. Across each interior edge all coefficients are identified with those on the adjacent triangle by signed transport. The triangle adjacency graph through interior edges is connected, so $H^2(T,D;M_\rho)=0$. If all boundary circles are fixed, including the vacuous closed case, there are only two-sided edge relations, and

$$
H^2(T,\partial T;M_\rho)\cong
M_J=M/\langle j m-m:j\in J,\ m\in M\rangle,\qquad
J=\operatorname{im}(\rho,\operatorname{or})\le G\times\{1,-1\}.
$$

Here $\operatorname{or}$ is the orientation character and $(g,\varepsilon)m=\varepsilon g m$. One can obtain this formula by eliminating the two-sided relations along a spanning tree of triangle adjacency. The remaining relations give signed transports around dual graph loops. These loops generate the local monodromy and orientation image because the graph generates the fundamental group before adding the remaining dual cells. Equivalently this is Poincaré–Lefschetz duality with the orientation local system and the definition of degree-zero homology with local coefficients.

For such a fully marked or closed piece, the finite list of possible subgroups $J$ attained by a relative base map can be computed in polynomial time. Use the surface presentation with one product relation, a commutator per orientable handle or a square per crosscap, and one factor per oriented boundary circle. A boundary factor ranges over its prescribed conjugacy class. Choose connector paths to the boundaries to implement these independently. If the presentation is rooted at a marked boundary, one factor is fixed literally, but allowing its whole conjugacy class for the existence test is harmless. Simultaneous conjugation brings it to the specified value and preserves the rank of the coinvariant group. The dynamic program stores the running product in $G$ and the subgroup of $G\times\{1,-1\}$ generated so far by the assigned generator images paired with their orientation signs. Handle generators and boundary generators have sign $+1$, and crosscap generators have sign $-1$. Each block has only a constant-size choice set. Accept at product one, and check the rank of $M_J$ for every attained subgroup by a fixed rational linear-algebra table. A piece with a free boundary edge always has zero lift-group rank, so this test need only run on pieces with all boundary circles marked.

There is a single finite quotient of $M$ that preserves every lift class whenever this test finds no infinite fiber. Let

$$
N=2|G|\exp(\operatorname{Tor}M),
$$

with exponent one for the zero group. If $M_J$ has rank zero, rational averaging implies $(M\otimes\mathbb Q)^J=0$. The norm $\sum_{j\in J}jm$ therefore lies in $\operatorname{Tor} M$. In coinvariants it represents $|J|[m]$. Since $|J|$ divides $2|G|$, the integer $N$ annihilates $M_J$. Consequently $M_J\to (M/NM)_J=M_J/NM_J$ is an isomorphism for every possible finite fiber. On a piece with a free boundary both original and quotient top cohomology vanish.

Push forward $\kappa$ under $M\to M/NM$ to obtain the finite-coefficient 2-type and compose the prescribed map to it. This defines a map of lifting problems over the same $BG$ with a bijection on the torsors of lift classes over every relative base map. The bijection is equivariant for the finite automorphism actions by naturality, including their affine parts. Thus a piece without infinite fibers is counted by the finite formula for the quotient. The finite formula on the quotient also detects whether there is a base map, for every piece, because the coefficient quotient introduces no lift obstruction in dimension two. If some piece is infeasible the total is zero. Otherwise an infinite piece makes the total countably infinite, and when all pieces have finite counts one multiplies them. This completes the surface theorem.

## Pseudomanifolds and a graph of surfaces

Each vertex link is a graph with vertex degrees one or two, so its components are paths or cycles. Split each vertex by its link components. This normalization produces a disjoint union of triangulated compact surfaces and affects edges and triangles only by relabeling their endpoints. Recover the original space up to homotopy through a graph of spaces. For every split vertex, insert a new central vertex and an interval from it to each split copy. Collapsing each of these disjoint stars recovers the original space. The collapses are homotopy equivalences of pairs, with the stars of originally prescribed vertices included in the marked subcomplex and mapped constantly. Indeed each star is a contractible subcomplex, and its collapse is a homotopy equivalence on the whole space and, when it lies in the marking, on the marking as well. The prescribed maps agree under this equivalence. A prescribed star can now be removed from the graph of spaces, since it only identifies surface maps at points whose values already agree and stay fixed through a relative homotopy.

In each normalized surface choose one point $p_i$. If it has any prescribed subcomplex, choose $p_i$ in that subcomplex. Move all the remaining connector endpoints of this surface to $p_i$. The attaching maps are homotopic inside the surface, so homotopy invariance of the graph-of-spaces construction gives an equivalence preserving the marked subcomplex. We are left with an ordinary graph $\Lambda$ with a surface attached at some vertices, one surface at each such vertex. A surface with prescribed subcomplex pins its graph vertex. By prescribed-map homotopy we may take each pin value to be the same fixed target point. The graph and normalized surfaces have linear size. The moves serve to establish the counting formulas, and the subsequent algorithm uses only the graph and the surface inputs.

In a connected graph component write $r$ for the number of pinned graph vertices and $\beta$ for its first Betti number. For $r>0$ the graph mapping space into $BG$ relative to the pins has $|G|^{\beta+r-1}$ components and trivial fundamental group in each component. In fact a graph has one arbitrary $G$-label per edge, with one vertex gauge per unpinned vertex, acting freely when a vertex is pinned in the component. There is one relative lift class to $P$ over each such map because the graph has dimension one. A loop of graph maps to $P$ projects to a nullhomotopic loop of graph maps to $BG$ and hence evaluates trivially in $\pi_1(P)$ at every vertex. It thus acts trivially on the classes of surface maps attached at the unpinned vertices, by the evaluation fibration. Consequently for $r>0$ the answer is $|G|^{\beta+r-1}$ times the product of the marked surface counts and the based counts at $p_i$ for the otherwise unmarked surfaces.

If $r=0$, collapsing a graph spanning tree models this component as a wedge of the surfaces and $\beta$ circles. Based classes are the product of the based surface class sets and $G^\beta$, and free classes are their orbits under $G$ by simultaneous change of basepoint. A group element $h$ acts by conjugation on the circle labels. Let $F_i$ be the space of based maps from the $i$th surface to $P$, and let $a_i(h)$ be the number of its components fixed under the basepoint action of $h$. When all the counts are finite, Burnside's formula gives

$$
\frac{1}{|G|}\sum_{h\in G}|C_G(h)|^\beta\prod_i a_i(h).
$$

To compute $a_i(h)$, use a fixed representative loop of $h$ as the prescribed map along $\{p_i\}\times S^1$ in the surface product $S_i\times S^1$. The space of such maps is the $h$-twisted loop space of $F_i$. This follows by pulling the basepoint evaluation fibration back along the loop. When $M$ is finite, each component $C$ of $F_i$ fixed by the monodromy contributes one to the twisted loop space cardinality. Indeed evaluation at the start in $C$ has fiber the path space between a point and its monodromy image, homotopy equivalent to $\Omega C$, whose cardinality is the reciprocal of that of $C$. A moved component contributes zero. Therefore $a_i(h)$ is the prescribed homotopy cardinality on the product, and the earlier local state sum before the boxed formula computes it. The mark in this product is a fixed-size circle at one surface point. A standard chain of blocks can match whether this point is interior or boundary and put it at a vertex, with width still uniformly bounded.

For infinite $M$, first use the surface theorem to evaluate marked counts and based counts. In a connected marked graph component the factors already give the zero and infinity rules. In an unmarked component each based set is nonempty, and one infinite set makes the orbit count countably infinite since $G$ is finite. Otherwise apply the coefficient quotient $M/NM$ to each based surface. The established bijection on based classes is $G$-equivariant, because the quotient map of targets induces the same $\pi_1$ and naturally intertwines basepoint transport. Thus the finite state sum gives the same $a_i(h)$ for each $h$. Finally multiply the graph component counts, with zero overriding infinity. This establishes polynomial time for incidence at most two even at unmarked singular vertices.

## Prior work and checks

Finite-group surface representation counts with prescribed boundary conjugacy classes include the classical character formulas and Klug's nonorientable extension. In the case $M=0$, the boxed formula gives the ordinary orbit count for unmarked components and the appropriate based or partially framed variant for marked components. [Klug](https://arxiv.org/abs/2106.11089) · [Mulase and Yu](https://arxiv.org/abs/math/0209008)

The triple $(G,M,\kappa)$ and its skeletal 2-group are standard. Martins and Porter identify Yetter's state sum with the alternating homotopy cardinality of the mapping space into a crossed-module classifying space. For closed $S$ with no marking, passing to $S\times S^1$ in that known setup already gives the free-loop identity used here. The additions in this note are arbitrary subcomplex markings, a direct width bound using a relative state sum, and the exact finite-quotient argument for a possibly infinite $\pi_2$. [Baez and Lauda](https://arxiv.org/abs/math/0307200) · [Faria Martins and Porter](https://arxiv.org/abs/math/0608484)

For a trivial action and zero cocycle the formula splits into the $BG$ count and the order of $H^2(X,A;M)$. On the closed orientable genus-$g$ surface with $G=M=\mathbb Z/2$ this gives $2^{2g+1}$. For $G=1$ and $M=\mathbb Z$ on the projective plane it gives two classes, since the orientation coinvariants are $\mathbb Z/2$. On a disk mapped to $S^2$ with its boundary prescribed, the class set is an affine copy of $\mathbb Z$. Leaving any boundary arc free instead gives one class. The proofs and examples here are written mathematics without a Lean formalization.

# A sharp edge-incidence threshold for homotopy counting

**Incidence-three compiler.** Every finite two-dimensional one-vertex presentation complex is homotopy equivalent to a pure two-dimensional simplicial complex in which each edge is incident to at most three triangles. The construction takes linear size in the presentation. The equivalence can preserve the wedge point, or the subcomplex given by any specified collection of generator circles, up to the indicated subdivision. Consequently it preserves all relative homotopy class sets into every target on these pairs, including prescriptions on the marked generator circles. Every finite two-dimensional simplicial complex with no marks or one marked point per component admits the same polynomial-time compiler, using spanning-tree collapse first.

**Complexity consequence.** Fix a finite connected simplicial target $Y$ with nonabelian finite $\pi_1(Y)$ and $\pi_2(Y)=0$. Counting homotopy classes into $Y$ is #P-complete under polynomial-time Turing reductions even for pure complexes with at most three triangles per edge, both unmarked and with a single marked vertex. The polynomial-time result for incidence at most two holds for all finite fundamental groups, even with arbitrary markings and infinite second homotopy group. Thus incidence three is the sharp threshold for these fixed nonabelian targets. The compiler also transfers any established based or unmarked counting hardness for another fixed target on two-dimensional complexes, irrespective of its second homotopy group.

## Splitting the words

For a generator $x$ with $d>0$ occurrences, replace its occurrences by distinct generators $x_1,\ldots,x_d$ in the same signs. Retain $x_1$ as the original circle, and add one equality disk along $x_i x_{i+1}^{-1}$ for each consecutive pair. Its boundary uses each of the two circles once. A new occurrence circle is used once by an original relator disk and at most twice by equality disks. An unused generator can be retained, with a triangle flap if purity requires it. A relator with empty word contributes a sphere attached at the wedge point.

The equality disks can be added before the original word disks. Each equality disk adjoins a new edge together with a disk containing that edge once, and the pair retracts onto the preceding complex. One can view the disk as a strip between the old and new circles, with their common basepoint track collapsed. Retraction along the strip fixes the old circle and sends the new circle onto it with the matching orientation. Apply this inductively away from $x_1$. Before attaching the original relator disks, the newly split attaching loops are homotopic to the original attaching loops by these strip homotopies. Attaching disks along homotopic maps gives a homotopy equivalence relative to the preceding complex, by homotopy invariance of the pushout that attaches the disks. The resulting equivalence preserves the original generator wedge and in particular the marked circles. This argument proves homotopy equivalence of the complexes, even if the target has $\pi_2\ne0$.

To pin a group constant $g$, use a generator circle with prescribed based loop representing $g$. Keep only its original circle pinned, and propagate its occurrences by the same equality chain. This prescription is preserved by the relative homotopy equivalence. Circle subdivisions can be chosen to fit the prescribed simplicial loops. When $G$ is fixed, representatives of all group constants have a common fixed subdivision length, after padding by degenerate edges. Occurrence circles and all remaining circles can then be given that same fixed length at least three.

## Explicit triangulation and incidence bound

Start with the generator wedge, each circle having at least three edges and disjoint vertices away from the wedge point. Each nonempty attaching word now visits each of its occurrence circles once. This holds both for the split original relators and for the equality disks. For a disk with subdivided boundary $u_0,\ldots,u_{m-1}$ in cyclic order, use a fresh inner circle $v_0,\ldots,v_{m-1}$ and a fresh center $c$. The triangles, with indices modulo $m$, are

$$
[u_i,u_{i+1},v_i],\qquad
[u_{i+1},v_i,v_{i+1}],\qquad
[v_i,v_{i+1},c].
$$

The outer vertices and edges are glued to the generator wedge by the attaching word. The endpoints $u_i,u_{i+1}$ map to distinct wedge vertices because every edge of each generator circle has distinct endpoints. Each $v_i$ is adjacent to precisely these two outer vertices, so the boundary identifications cannot merge any interior radial or diagonal edges. They cannot merge triangles either. An outer edge is used only once in any one disk, and interiors of different disks have disjoint fresh vertex sets. Thus the quotient is a simplicial complex realizing the desired CW attachment.

Each radial edge $u_i v_i$ occurs in the first triangle at index $i$ and second at index $i-1$. Each diagonal $u_{i+1}v_i$ occurs in the first and second at index $i$. Each inner edge $v_i v_{i+1}$ occurs in the second and third at index $i$. Each cone edge $v_i c$ occurs in the third triangles at indices $i-1$ and $i$. These edges all have incidence two. A generator edge has exactly one incident triangle per use of its circle by a disk and hence incidence at most three. A zero-incidence edge can be made pure by adjoining one triangle along it with a fresh third vertex. That flap retracts onto the edge relative to the old complex and gives its new edges incidence one. An isolated vertex can similarly acquire one triangle attached at that vertex. Triangulated spheres for empty words introduce only incidence-two edges. The number of all simplices is linear when circle lengths are fixed. For prescribed loops with varying input lengths the same construction is polynomial in the combined input length.

For an arbitrary two-dimensional simplicial complex with no marking, or with one marked vertex per component, collapse a spanning tree in each component into its chosen vertex. The resulting quotient has one vertex, one generator per non-tree edge and one word of length at most three per original triangle. The tree collapse is a homotopy equivalence, based at the chosen vertex if specified. It is followed by the compiler just proved. For specified generator loops the relative claim is applied directly to the presentation pair.

## Counting consequences and exactness

For $\pi_2(Y)=0$, the map $Y\to BG$ with $G=\pi_1(Y)$ induces a bijection of relative class sets on the preceding pairs. Indeed its homotopy fiber is 2-connected, so lifting both an extension and a homotopy of extensions works in dimensions two and three, respectively. The based count therefore equals the number of group elements assigned to generators that satisfy the relator equations and the prescribed constant values. Every solution of the split equations uses the unique common value of its equality chain, so this count agrees exactly with the original based count. Without a pin, ordinary classes correspond to simultaneous conjugacy orbits, and the identification of original and split solutions is conjugation-equivariant. More generally, class counts agree by the relative homotopy equivalence for every target.

Samperton and Weiß prove #P-hardness of the based group-homomorphism count for every fixed nonabelian finite group. For based membership in #P one guesses generator images and tests the words. For unmarked membership one tests that the guessed solution is the lexicographically least in its simultaneous conjugacy orbit, using the fixed group. Unmarked hardness follows from the following one-call transfer. For a group presentation on $n$ generators, freely adjoin $t$ generators, and write $U_t$ for the resulting orbit count. Burnside's formula gives

$$
|G|U_t=\sum_{h\in G}|C_G(h)|^t\,\#\operatorname{Hom}(\Gamma,C_G(h)).
$$

Let $b=|G|$, $z=|Z(G)|$, and $c=\max_{h\notin Z(G)}|C_G(h)|<b$. Fix $L$ with $b(c/b)^L<1$ and set $t=L(n+1)$. The noncentral sum is bounded by $b^{n+1}c^t<b^t$, and hence

$$
\#\operatorname{Hom}(\Gamma,G)=\frac1z\left\lfloor\frac{b U_t}{b^t}\right\rfloor .
$$

The added free generators and the compiler have polynomial size, and the arithmetic has polynomial bit cost. This proves the unmarked hardness as well. The proved result is a written argument. [Samperton and Weiß, Theorem 1](https://arxiv.org/abs/2602.02885)

# Counting finite-group equations and two-dimensional extensions

Let a pinned system over a fixed finite group $G$ consist of word equations with constants in $G$. A witness assigns one group element to each variable. The constructions below also count relative homotopy classes of extensions to suitable finite simplicial targets.

## Parsimonious finite-domain constraints

**Theorem.** Either of the following conditions on a fixed finite group $G$ suffices for parsimonious realization of arbitrary finite-domain constraint instances by pinned systems over $G$.

1. There are $K\trianglelefteq N\trianglelefteq G$ with $S=N/K$ nonabelian simple and $b\in N$ of order $m$ such that $\bar b\ne 1$ in $S$ and $\gcd(m,|G:N|\,|C_K(b)|)=1$.
2. $G=A\rtimes\langle b\rangle$, where $A$ is a nontrivial finite abelian group, $b$ has order $m>1$, and every $b^j\ne 1$ acts without nonidentity fixed points on $A$.

The construction assigns one marked word to each original constraint. For every subset $F$ of constraints, the system retaining their marked words and every structural word has exactly one solution per labeling satisfying $F$. The solution determines the labeling. Each gate and structural check has bounded word length for the fixed group. Thus counting pinned solutions is $\#\mathsf P$-complete via parsimonious reductions for these families, with the same equality modulo every positive integer.

### The simple quotient criterion

Impose $x^m=1$ and $[x,b]=1$ on every bit variable. The first equation puts $x$ in $N$, since its image in $G/N$ has order dividing $m$ and $|G:N|$. Further impose

$$
[cxc^{-1},d(xb^{-1})d^{-1}]=1 \qquad(c,d\in N).
$$

These are a fixed finite list of pinned equations. They hold at $1$ and $b$. If both $\bar x$ and $\overline{xb^{-1}}$ are nonidentity, each of their conjugacy classes generates the simple group $S$. The displayed equations would make the two generating classes commute elementwise, contradicting noncommutativity. Thus $x$ equals $k$ or $bk$ for some $k\in K$. The condition $[x,b]=1$ puts $k$ in $C_K(b)$, and $x^m=1$ implies $k^m=1$. Coprimality gives $k=1$. The allowed bit values are exactly $1,b$.

For a Boolean tuple of length $r$, choose a factor $x_i$ or $x_i b^{-1}$ in each coordinate so that it is nonidentity only on the chosen bit of that coordinate. The word obtained by taking a nested commutator of these factors, with suitable fixed conjugations by elements of $N$, is identity on every other Boolean tuple. At the chosen tuple it can be made nonidentity modulo $K$. For the inductive step, the partial commutator has nonidentity image in $S$, and some conjugate of the next nontrivial factor fails to commute with it. Otherwise it would commute with the generating conjugacy class and lie in the trivial center. For $r=1$ use the factor alone. Requiring the word to be identity excludes exactly the chosen tuple. One equation per forbidden triple gives the Boolean AND graph on typed wires, and $z=bx^{-1}$ gives NOT. There are no private witnesses in these gate equations beyond the output wire itself.

The criterion includes finite nonabelian simple groups with $N=G$, $K=1$. It includes $S_n$ for $n\ge5$ by taking $N=A_n$ and $b$ a 3-cycle, and $\mathrm{SL}_2(5)$ by taking its quotient $A_5$, with central kernel of order two and $b$ of order three. For a finite nonabelian simple group there is also a classical stronger fixed-arity fact. All functions $G^r\to G$ are words with constants. Indeed, inside $G^{G^r}$ the subgroup generated by the diagonal constants and coordinate functions is subdirect. A proper subdirect subgroup of a finite power of $G$ identifies a pair of factors by an automorphism. This follows by induction using Goursat's lemma and the fact that a homomorphism $G^j\to G$ onto a simple $G$ uses just one factor. Diagonal constants force that automorphism to be the identity, but distinct input tuples differ in some coordinate. Thus this subgroup is the full power. [Horváth–Nehaniv, Length of polynomials over finite groups](https://doi.org/10.1016/j.jcss.2015.05.002)

### The cyclic fixed-point-free criterion

Write the abelian group $A$ additively and let $T_x$ be conjugation by $x$, with convention $T_x(a)=xax^{-1}$. The equation $[x,b]=1$ places $x$ in $\langle b\rangle$. Indeed, for $x=ab^j$ commutation forces $T_b(a)=a$, hence $a=0$. Fix a prime $q\mid |A|$ and a nonzero minimal $T_b$-invariant subspace $W$ of $A[q]$. It identifies with the additive group of $\mathbb F_q(r)$, with $T_b$ acting as multiplication by $r$. The order of $r$ is $m$, since no smaller nonidentity power of $b$ fixes a nonzero vector. Fix $0\ne a\in W$. For $x\in\langle b\rangle$ impose

$$
(T_x-I)(T_x-T_b)a=0.
$$

This is one word equation since all conjugates in the expression lie in the abelian group $A$. It says $(r^j-1)(r^j-r)a=0$ for $x=b^j$, so it forces $x\in\{1,b\}$. For typed $x$ let $d(x)=(T_x-I)a$. It is zero or $(r-1)a$ and distinguishes the two bits. The typed AND output $z$ is enforced by

$$
d(z)=(T_b-I)^{-1}(T_x-I)d(y).
$$

The inverse on $W$ is a fixed polynomial in $T_b$ with coefficients in $\mathbb F_q$, hence the operation in the display is a fixed word of conjugates and powers. The right side is $(r-1)a$ exactly when both inputs are $b$. Thus the output exists and is unique. NOT again uses $z=bx^{-1}$. Examples include all odd-rotation dihedral groups and the odd-order group $C_7\rtimes C_3$.

### Selection and relative homotopy classes

Encode each source label by its unique binary word, using a structural Boolean circuit to check that the word is in range. Include all source variables, even isolated ones. For each predicate use a private Boolean gate circuit over the shared input wires and mark the output equation $z=b$. A listed relation admits a circuit polynomial in the table length via equality tests and a disjunction. A supplied Boolean circuit can be used directly. Structural equations fix all gate outputs uniquely for every input labeling. It follows that every retained subset has the asserted counting equality, and that the polynomial giving each violated constraint its own multiplicative indeterminate equals the corresponding source violation polynomial.

Fix a finite connected simplicial target $Y$ with $\pi_1(Y)=G$ and $\pi_2(Y)=0$. Such targets exist for every finite $G$ by taking the finite 3-skeleton of a bar model and replacing it by a homotopy equivalent finite simplicial complex. Start with a wedge of circles for the variables and fixed generator pins. Attach each word by a simplicial mapping cylinder followed by a triangulated disk. The resulting source has dimension two. A prescribed map on the fixed pin wedge interprets all constants. Relative homotopy classes of maps on the graph correspond to group assignments. Every such assignment fills a retained word exactly when it satisfies that word, and two fillings are homotopic relative to the graph because $\pi_2(Y)=0$. Homotopies on the graph relative to the pins can be extended by the homotopy extension property. Mark one open triangle in each selectable disk. Removing that open triangle deforms the surviving disk onto its boundary by radial projection away from a point in the removed interior. The marked-subset counting equality therefore holds for relative homotopy classes of maps. This argument counts classes with the pin wedge held fixed.

## Modular algorithms at a prime with central torsion

**Theorem.** Fix a prime $p$ and a finite group $G$ with a central element of order $p$. Suppose $G$ has an abelian normal subgroup $A$ for which $G/A$ is a $p$-group. Counting solutions to pinned systems is fixed-parameter tractable in the nullity of the exponent-sum matrix over $\mathbb F_p$. Counting modulo $p^k$ is fixed-parameter tractable in $k$ and is in polynomial time for every fixed $k$. These conclusions include every finite $p$-group. The same modular algorithm applies to the number of conjugation orbits for systems without constants.

For $n$ variables let $E$ be the integer matrix of their signed exponent sums in the words. Put $d=\dim_{\mathbb F_p}\ker(E\bmod p)$. Choose central $t$ of order $p$. If $v\in\ker(E\bmod p)$ and $x=(x_i)$ is a solution, then $x'=(x_it^{v_i})$ is a solution. In each word the central twists multiply to $t$ to the dot product of its exponent row with $v$. This action of the kernel on solutions is free. Thus the solution count is divisible by $p^d$, and the algorithm returns zero modulo $p^k$ when $d\ge k$.

When $d<k$, first enumerate the solutions in $P=G/A$, using a fixed central series by kernels of order $p$. For a solution in the smaller quotient, choose arbitrary lifts of every variable and evaluate all words. Their discrepancies lie in the central kernel. Correcting the $n$ lifted variables asks for a solution of $E$ modulo $p$ with these discrepancies as right-hand side. Gaussian elimination either rejects the lift or gives an affine space of exactly $p^d$ lifts. Generate them from a fixed basis. Through the $h=\log_p|P|$ quotient levels, this costs at most $p^{dh}$ times a polynomial in the word input size.

For each solution in $G/A$, fix a lift $s_i$ of each variable and write any further lift as $a_i s_i$ with $a_i\in A$. Expand each word by transporting the factors from $A$ to the left. As $A$ is abelian, conjugation by $A$ acts trivially on $A$ and conjugation by a prefix depends only on its already fixed image in $G/A$. Each transported factor is therefore a known automorphic linear term in one $a_i$, with sign for an inverse. Multiplying the fixed factors determines a constant discrepancy in $A$. The words are an affine system between powers of the fixed finite abelian group $A$. Smith normal form counts its solutions in polynomial time by solving homomorphism equations in cyclic coordinates, and summing over quotient solutions gives the exact answer. This argument also works when $d\ge k$ for the exact FPT claim, by enumerating the same quotient lifts.

For the unpinned orbit count, a conjugation by $g$ fixes exactly the solutions with all variables in $C_G(g)$. Every such centralizer contains $t$. Its intersection with $A$ is abelian normal and the quotient embeds in $G/A$. Burnside's sum needs to be computed modulo $p^{k+v_p(|G|)}$. After summing, divide out $p^{v_p(|G|)}$ and multiply by the modular inverse of the prime-to-$p$ part of $|G|$. This gives the orbit count modulo $p^k$.

For a finite $p$-group take $A=1$. Full column rank forces at most one solution, while rank deficiency forces divisibility by $p$. Hence no such target admits a parsimonious reduction from $\#3\mathrm{SAT}$, which attains each fixed nonnegative integer. More generally for any group in the theorem, if the count is prime to $p$ then $d=0$, there is at most one quotient solution, and its lift count is the size of a subgroup of $A^n$. Any prime outside $|G|$ is consequently impossible as a solution count. Even-rotation dihedral groups are covered by taking $p=2$, $A$ the rotations, and $t$ the central half-turn. Together with the cyclic fixed-point-free criterion this gives a distinction between odd and even rotation order, including nonnilpotent groups on both sides.

## The pinned modular dichotomy for finite nilpotent targets

**Theorem.** Fix a finite nilpotent group $G$, a prime $p$, and $k\ge1$. If every Sylow factor at a prime different from $p$ is abelian, counting pinned solutions modulo $p^k$ is in polynomial time. If some nonabelian Sylow factor has prime $q\ne p$, there is a count-preserving reduction modulo $p^k$ from $\#3\mathrm{SAT}$. In addition, any finite nonabelian nilpotent group admits a reduction from exact $\#3\mathrm{SAT}$ with a known positive multiplicative factor.

For the algorithm split each equation over the fixed direct product of Sylow factors. Counts multiply. Abelian factors admit exact Smith-normal-form counts and the $p$-factor uses the preceding algorithm, with the trivial factor contributing one.

For hardness let $Q$ be a nonabelian $q$-Sylow factor. In the target $G$ impose $x^{\exp(Q)}=1$ on every variable and keep all constants inside $Q$. This leaves exactly the assignments with coordinates in $Q$. Define $Z=Z(Q)$, $Z_2/Z=Z(Q/Z)$, and $K=C_Q(Z_2)$. The commutator induces a nonzero bilinear map

$$
B:U\times V\longrightarrow Z,\qquad U=Z_2/Z,\quad V=Q/K.
$$

Both radicals have been divided out. The left and right quotient groups are finite abelian, because all commutators $[Z_2,Q]$ are central and $K$ contains $Q'$. The group $Q/Z$ is a nontrivial $q$-group, so it has nonzero center and $B$ is nonzero. The condition $u\in Z_2$ is given by the equations $[[u,g_i],g_j]=1$ on fixed group generators $g_i$. Choose representatives $e_i,f_j$ for generators of $U,V$.

Use the finite adjoint ring of $B$. Its elements are pairs $(P,T)$ with $B(Pu,v)=B(u,Tv)$ and multiplication $(P,T)(R,S)=(PR,ST)$. Describe a wire by representatives $u_i\in Z_2$ of $Pe_i$ and $v_j\in Q$ of $Tf_j$. Impose $B(u_i,f_j)=B(e_i,v_j)$ for every pair. These equations ensure that the generator images extend to endomorphisms, because any relation among generators pairs identically to zero and nondegeneracy detects zero. To impose membership in the center $C$ of the adjoint ring, use a fixed generating list of adjoint pairs $(R,S)$ and impose $B(PR e_i,f_j)=B(u_i,S f_j)$ throughout. The left side is a fixed integer combination of the $B(u_h,f_j)$, and the right side equals $B(RP e_i,f_j)$. Thus the first coordinates commute, and the other coordinate is determined by nondegeneracy. Every displayed equality of bilinear values is a word equation because their commutators are central.

Addition of wires is checked by adding their $B(u_i,f_j)$ entries. For multiplication $z=xy$ impose $B(u_i^z,f_j)=B(u_i^y,v_j^x)$, which checks the first coordinate of the product. Constants use fixed representatives of their adjoint coordinates. Choose a primitive nonzero idempotent $e\in C$ by taking a minimal nonzero idempotent below $1$ in this finite commutative ring. The checks $x^2=x$ and $ex=x$ force a bit wire to be $0$ or $e$ in the quotient. The formulas $e-x$ and $xy$ implement NOT and AND on these bits. They determine every gate output uniquely there. Pin the final output to $e$ by comparing its $B(u_i,f_j)$ entries with those of $e$. Each auxiliary used for arithmetic in a gate is similarly determined in the quotient. The construction uses no existential variables other than representatives of wires.

A wire has a fixed number $s$ of left generator representatives and $t$ of right generator representatives. Each specified quotient wire has exactly

$$
M=|Z|^s|K|^t
$$

independent choices, since each coordinate lift is a coset of its radical and every equation depends only on the wire's quotient data and the left membership in $Z_2$. Thus with $L$ wires the equation count is exactly $M^L$ times the source count. The factor $M$ is a power of $q$. If $q\ne p$, add dummy wires forced to represent zero and pad $L$ to a multiple of the multiplicative order of $M$ modulo $p^k$. The modulus is fixed, so only a constant number of dummy wires is needed. The result preserves the count modulo $p^k$ without numerical postprocessing. For unbounded exact counts one can divide by the known factor $M^L$, even if $p=q$.

The same hardness argument works in any finite group with a nonabelian normal Sylow $q$-subgroup. Every $q$-element then lies in that subgroup, so the exponent pins still isolate it. For finite nilpotent groups there is also a general obstruction to exact parsimony. A positive count factors over the Sylow groups and each Sylow count greater than one is divisible by its Sylow prime. Therefore a prime outside $|G|$ is never the exact count.

## The pinned modular classification for dihedral targets

Let $D_{2n}=\langle r,s\mid r^n=s^2=1,;srs^{-1}=r^{-1}\rangle$. For $n\le2$ it is abelian and the count is in polynomial time. For odd $n\ge3$ the cyclic fixed-point-free criterion supplies an exact parsimonious reduction. For $n\ge4$ even, counting modulo $2^k$ is in polynomial time by the central-torsion algorithm, and counting modulo each odd prime power admits a count-preserving reduction from $\#3\mathrm{SAT}$.

If $n$ is a power of two, the odd-modulus hardness follows from the nilpotent theorem. Otherwise write $n=2^a m$ with $m>1$ odd and fix $c=r^{2^a}$. Impose $[x,s]^{2^a}=1$ on each wire. Writing $x=r^u s^j$ with $j\in\{0,1\}$, the equation holds exactly when $m\mid u$, since $[x,s]=r^{2u}$. Thus each parity $j$ has exactly $2^a$ lifts. On the odd cyclic subgroup $\langle c\rangle$ write $T_x$ for conjugation and use additive notation. The readout $d(x)=(T_x-I)c$ equals $0$ if $j=0$ and $-2c$ if $j=1$. It depends only on the parity and distinguishes both bits. NOT uses $d(z)=-2c-d(x)$ and AND uses $d(z)=(-2)^{-1}(T_x-I)d(y)$, where $(-2)^{-1}$ is implemented by a fixed power in the odd cyclic subgroup. These equations are words and force one correct output parity. Require $d(z)=-2c$ at the final wire. All lifts of the determined parities are independent, so the witness factor is $2^{aL}$ for $L$ wires. Padding with dummy wires of pinned parity makes this factor one modulo any fixed odd prime power.

## Relation to earlier results

Nordh and Jonsson classified exact counting for pinned finite group equations. Samperton and Weiß give the same exact dichotomy via Turing reductions for unpinned homomorphism counts from finite presentations and identify tractable promised three-dimensional inputs. The results above refine the type of reduction for specified pinned families and distinguish exact counting from modular counting. The relative homotopy argument uses two-dimensional sources with pins. [Nordh–Jonsson, group dichotomy](https://www.gustavnordh.com/thesisO.pdf#page=61) · [Samperton–Weiß, Theorem 1](https://arxiv.org/html/2602.02885v1)

The divisibility argument uses free central twists controlled by the exponent-sum kernel. General studies of divisibility of group-equation counts and of modular counting CSP provide nearby formulations. The algorithm above also enumerates quotient lifts when the nullity is small, which gives the tractability claim for prime powers. [Brusyanskaya–Klyachko–Vasil'ev](https://arxiv.org/abs/1806.08870) · [Kazeminia–Bulatov](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.STACS.2025.60)
-/

namespace OrbitRecovery

theorem extractLeadingCount (scale base stabilizer marked observed tail : ℕ)
    (hb : 0 < base) (hs : 0 < stabilizer)
    (h : scale * observed = tail + base * (marked * stabilizer))
    (ht : tail < base) :
    (scale * observed / base) / stabilizer = marked := by
  rw [h, Nat.add_mul_div_left _ _ hb, Nat.div_eq_of_lt ht, Nat.zero_add]
  exact Nat.mul_div_cancel _ hs

end OrbitRecovery

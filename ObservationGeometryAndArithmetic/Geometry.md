# The genus threshold for exact observation of finite covers

Fix a smooth connected projective complex curve $C$ and a connected finite étale answer cover $Y\to C$ of degree $q\ge2$. The public datum is $c\in C$. A hidden world is a point $x$ of a connected finite étale cover $X$ over $c$. Every observation and the required answer are images of $x$ under specified maps over $C$,

$$
 X\longrightarrow Z_i\quad (1\le i\le m),\qquad X\longrightarrow Y,
$$

where all $Z_i$ are connected finite étale covers. Querying $i$ reveals its actual image point. Let $f(S)$ be the number of possible answers after observing a set $S$ of indices. We will prove this is independent of the public point and of the feasible replies. In particular, exact recovery means $f(S)=1$.

The main results are as follows.

* On **every curve of genus at least two**, one can fix $Y$ in advance so that **every** weakly decreasing integer profile with $f(\varnothing)=q$ and $1\le f\le q$ occurs. For a prescribed $Y$ there is an exact subgroup criterion. Even the world cover can be fixed before the profile is specified for each $m$.
* On **every elliptic curve**, for prime $q=p$ the entire recovery rule is determined by singletons and pairs. The graph of insufficient pairs on insufficient singletons must be trivially perfect, and every such graph occurs. A recursion gives the exact least maximum observation degree. This minimum can grow exponentially even though two observations suffice.
* All these diagrams, including their spaces of joint replies, can be realized by entire ordinary Quot schemes of one slope-stable bundle on the projective plane. In this model the possible answers are read by nonzero Hom between stable bundles. The final section gives the construction for curves.

These are written proofs for independent review. The problem combines the common-answer criterion in *The Connective Engine* with *Universal geometric realizations on a fixed surface*. Related precedents include [group-characterizable secret sharing](https://www.sciencedirect.com/science/article/pii/S0304397521005090) and [Golumbic's trivially perfect graphs](https://doi.org/10.1016/0012-365X(78)90178-4). The assertions concern exact finite cardinalities with a prescribed geometric answer map. No priority claim is intended.

## 1. The answer count and the price of a policy

Use the Riemann existence theorem (SGA 1, Exposé XII, Corollaire 5.2) to take a common connected Galois closure. On a fibre let its monodromy group be $G$. After choosing one point upstairs, the maps on this common cover are $g\mapsto gH_i$ and $g\mapsto gK$ for subgroups of $G$. Replacing the original world by this cover preserves every possible reply tuple, and uniform sampling pushes forward to uniform sampling. Write $H_S=\bigcap_{i\in S}H_i$, taking $H_\varnothing=G$. The worlds giving the observed tuple for $g$ are exactly $gH_S$, so

$$
 f(S)=[H_S:H_S\cap K].
$$

Every possible answer occurs equally often. The image $Z_S$ of the joint observations is itself a connected finite étale cover with fibre $G/H_S$. Here and below the image is taken in the fibre product over $C$. It is a component, as is clear on étale trivializations. The image of observations together with the answer maps to $Z_S$ by a finite étale cover of degree $f(S)$. Thus the entire list of possible answers varies algebraically, and for $f(S)=1$ the answer is a morphism on the joint image.

For nonnegative query costs $w_i$, the optimal price for always returning a list of at most $b$ answers containing the true one is

$$
 \min_{S\, :\, f(S)\le b}\sum_{i\in S} w_i ,
$$

with the empty minimum infinite. This is both the worst-case and the uniform expected optimum, allowing adaptive queries. Indeed any realized deterministic path leaves exactly the worlds matching its requested entries. Each such path must reach a qualifying set. Asking a minimizing set suffices. The same argument after fixing the random tape treats zero-error randomization on each finite fibre. With a hard budget $W$, the largest uniform probability of success with a list of size $b$ is

$$
 \max_{\sum_{i\in S}w_i\le W}\min(1,b/f(S)).
$$

This last statement allows arbitrary selection among the surviving answers. It follows by conditioning at each leaf and using uniformity. The exact list of all survivors needs no selection convention.

## 2. Universality and its precise monodromy condition

Let $M$ be the permutation monodromy of $Y$ on a marked fibre with point $y$.

**Theorem 1.** Suppose $g(C)\ge2$. Every decreasing profile for every $m$ occurs if and only if there is a nested chain

$$
 M_1\le M_2\le\cdots\le M_q=M,\qquad |M_j y|=j.
$$

When the criterion holds, a single Galois world cover works for all profiles of a given size $m$. For $m\ge1$ each observation cover may even be required to have that world cover as its own Galois closure.

**Necessity.** Take $m=q-1$ and $f(S)=q-|S|$. In the common closure project the descending intersections for successively longer prefixes onto $M$. Their orbits on $y$ have the required sizes by Section 1.

**A finite group construction.** For sufficiency put $I=[m]$. In $M^{2^m}$ index coordinates by subsets $J\subseteq I$. For each $U\subseteq I$ and $a\in M_{f(U)}$, include the tuple

$$
 h(U,a)_J=\begin{cases}a&J\subseteq U,\\1&\text{otherwise}.\end{cases}
$$

Let $P$ be generated by all these tuples. On the product group define the endomorphisms $(r_i h)_J=h_{J\cup\{i\}}$. They are commuting idempotents. On a displayed generator $r_i$ acts as the identity if $i\in U$ and kills it otherwise. In particular they preserve $P$. Put $H_i=r_i(P)$. For nonempty $S$ the intersection of these images is the image of their product, since membership in an idempotent's image means being fixed by it. The projection of this intersection to the empty coordinate is precisely

$$
 \langle M_{f(U)}:U\supseteq S\rangle=M_{f(S)}.
$$

This deals with noncommuting subgroups without assuming that generators of intersections can generally be read off from generating sets.

**Placing the construction over the given curve.** Use the empty coordinate as the action on $Y$. Embed the other $2^m-1$ copies of $M$ faithfully into $A_N$ by disjoint permutation blocks each duplicated to make the permutations even. Choose $N$ odd and sufficiently large, with at least one spare letter, $N\ge5$, and $|A_N|>|M|$. The groups $H_i$ now lie in $G=M\times A_N$.

The surface group surjects onto $A_N$. Send two of its handle generators to an $N$-cycle and $(1\,2\,3)$ and all paired generators to the identity. The conjugates include consecutive three-cycles, which generate $A_N$ by induction. Indeed the first two generate $A_4$ by conjugating the second with the first, and $A_j$ is doubly transitive for $j\ge4$, allowing the next three-cycle to bring in one new letter. Combine with the given map onto $M$. The image of its kernel in $A_N$ is normal and cannot be trivial by the order inequality, so simplicity gives the full direct product. This construction of the Galois cover depends only on $Y,m$ and the chosen generators. The answer stabilizer is $K=M_y\times A_N$. Section 1 now gives the desired profile, including the empty observation.

Finally the normal core of each $H_i$ projects trivially to $A_N$, since the projection is normal and fixes a spare letter. In $H_i$ the empty and $\{i\}$ coordinates agree. Thus a trivial second factor also forces a trivial first factor. The core is trivial, proving the Galois closure assertion. $\square$

For full symmetric monodromy take the subgroups permuting the first $j$ letters and mark the first letter. Such a fixed $Y$ exists by using a cycle and a transposition on two handles. In contrast, for a Galois answer cover of degree $q>2$ every orbit size divides $q$, excluding $q-1$. In particular the chain condition has content even at fixed genus and degree.

## 3. Exact classification on an elliptic curve

**Theorem 2.** Fix any connected étale degree-$p$ answer cover, $p$ prime, of an elliptic curve. Designate any subset of the indices as individually sufficient. On the others draw an edge when the pair is insufficient. The possible rules are exactly these.

1. The graph is the comparability graph of a rooted forest ordered by ancestry, also called a trivially perfect graph.
2. A set fails precisely when it contains no individually sufficient index and its vertices form a clique, allowing sizes zero and one.

Every failing set leaves exactly $p$ answers.

**Proof.** All finite monodromy quotients are abelian since the fundamental group is $\mathbb Z^2$. The answer is a quotient of order $p$. Work in the $p$-primary completion $\mathbb Z_p^2$ with coordinates so that the answer is $x\bmod p$. This reduction loses no information since finite abelian subgroups split into their primary parts, as do intersections. It can only decrease observation degree by removing factors prime to $p$.

An observation corresponds to an open subgroup $H_i\subset\mathbb Z_p^2$, a module since it is closed. It is insufficient precisely when it contains a vector whose first coordinate is a unit. Normalize this vector to $(1,s_i)$ and intersect the subgroup with the vertical axis. This gives

$$
 H_i=\{(x,y): y-s_i x\in p^{d_i}\mathbb Z_p\},\qquad [\mathbb Z_p^2:H_i]=p^{d_i}.
$$

A set of such observations fails exactly when the balls $B_i=s_i+p^{d_i}\mathbb Z_p$ have a common point, by normalizing a vector in their intersection. Intersecting balls are nested, so pairwise intersection suffices. Containment orders distinct balls as a forest, and equal balls can be replaced in the order by a chain of copies with the same descendants.

Conversely realize a forest by nested balls, assigning disjoint subballs to siblings and to distinct roots, using arbitrarily many digits if needed. Take the displayed subgroups, and the answer kernel for every individually sufficient observation. All come from a common finite quotient modulo a high enough $p$-power, so they give connected covers. This proves the classification. $\square$

In genus zero there are no connected étale covers of degree greater than one. A rule requiring all of three observations is impossible in genus one by Theorem 2. For prime degree it works on every curve of genus at least two with a fixed answer cover with full symmetric monodromy. This gives a sharp genus threshold.

## 4. Minimum observation degree and world size

Use only the graph on insufficient singletons. Recursively on each connected component delete **all** its universal vertices (those adjacent to every other vertex). Group them as one node. The components left over are its children. This terminates for the graphs of Theorem 2 since the roots are universal. A nonleaf has at least two children, since a single remaining connected component would itself have a universal vertex, already universal before deletion. Include a dummy root above the components of a disconnected graph.

For a node $v$ give leaves height zero and set

$$
 h(v)=\left\lceil\log_p\left(\sum_{u\text{ child of }v}p^{h(u)}\right)\right\rceil
$$

at every nonleaf. Write $D$ for the height of the top node, or zero for the empty graph.

**Theorem 3.** The least possible maximum observation degree is $p^{\max(D,\epsilon)}$, where $\epsilon=1$ if there is an individually sufficient observation and zero otherwise. Assume at least one observation.

**Proof.** Inside a ball of digit depth $a$, the optimum maximum depth for the component of a node $v$ is $a+h(v)$. This holds immediately at a leaf. For a nonleaf, assign its universal vertices the enclosing ball. In any representation, different children must occupy disjoint balls. Indeed each connected child has a largest ball among its vertices containing all its other balls. If their relative depths are $l_u$ and the proposed relative maximum depth is $H$, then $l_u+h(u)\le H$ by induction. Disjointness gives $\sum p^{-l_u}\le1$ by counting residues at a common depth. Hence $p^H\ge\sum p^{h(u)}$. Conversely use $l_u=h(v)-h(u)$, positive for each child. These lengths satisfy the inequality. In order of increasing length, each earlier ball consumes exactly its fraction of the available residues at the current depth, so an unused residue always exists. Fill the subballs inductively. The dummy root uses the identical disjointness calculation. An individually sufficient cover must have degree at least $p$, attained by the answer cover. $\square$

The cost of the world itself can behave differently. Suppose all singletons fail. For any chosen balls write $d=\max d_i$ and

$$
 t=\max\bigl(\{0\}\cup\{\min(d_i,d_j)-v_p(s_i-s_j):i<j\}\bigr),
$$

with $v_p(0)=+\infty$. Then the least common world degree for these $p$-primary observations and the answer is $p^{d+\max(1,t)}$. Indeed the congruences $y\equiv s_i x\pmod{p^{d_i}}$ admit a simultaneous $y$ exactly when $p^t\mid x$, by pairwise compatibility. The answer kernel additionally requires $p\mid x$. The vertical index is $p^d$. The intersection subgroup itself attains the product of the two indices.

For example, take a binary tree of height $h\ge1$ with one leaf child and one continuing child at each internal node, ending in a pair of leaves. Its ancestry graph has $2h+1$ vertices. The recursion gives $D=h$ even for large $p$. Assign one digit per edge, 0 to continue and 1 to stop. Any incomparable pair has its shorter depth exactly one past the common prefix, so $t=1$. Thus the minimum world degree is $p^{h+1}$ and the minimum maximum observation degree is $p^h$, while two queries suffice.

In contrast, for the full $p$-ary tree of height $h$, the minimum world degree is $p^{2h}$. Here $D=h$. To see $t\ge h$ for any representation, choose one leaf in each of two distinct top branches at maximum depth within that branch. The largest balls in the branches separate at a common prefix of length $b$, so each has depth at least $b+1$. The recursion forces each chosen leaf to have depth at least $b+h$. Their centers differ to valuation $b$. This proves the lower bound and assigning one digit per edge attains it.

## 5. Realizing the rules inside stable bundle moduli

**Theorem 4.** There is a slope-stable vector bundle $G$ on $\mathbf P^2$ of determinant $\mathcal O(1)$ for which the entire world, answer, observation and joint image curves above are whole ordinary Quot schemes of $G$ for specified Hilbert polynomials. All corresponding target sheaves are slope-stable bundles of the same determinant. For every arrow of the diagram, the graph is exactly the nonzero Hom incidence between target bundles, with the direction of Hom opposite the arrow. Each nonzero Hom here is one-dimensional. In particular the possible answers after observing $S$ can be read by taking the joint observation-and-answer curve, imposing the Hom incidence to the given observation point, and projecting to the answer curve. There are exactly $f(S)$ points in this fibre, each reduced.

We give a curve-specific proof of the transfer in *Universal geometric realizations on a fixed surface*. Smoothness of the curves permits a tangent-space argument. For background on quiver Grassmannians see [Reineke](https://arxiv.org/abs/1204.5730). We use standard facts on stable sheaves, Quot and moduli as in Huybrechts and Lehn, *The Geometry of Moduli Spaces of Sheaves*.

**From diagrams to two operators.** Index the joint image curves by subsets of the observations and answer, with the empty subset giving $C$, and add the world at the top. The arrows are coordinate restrictions. Even isomorphic objects may keep distinct labels. This is a finite poset diagram. Embed each curve projectively. For each label write equations for the objects at and below it and for all their arrow graphs in the product of these projective spaces. The solution scheme is the initial object of that lower diagram, namely the specified curve, since all other entries are forced. Use finite lists of multihomogeneous equations, possible by the Segre embedding.

Realize these systems together by subrepresentations of one finite quiver. For each projective variable take a vertex with ambient vector space the homogeneous coordinate vector space of its points. For each equation take a tensor product vertex repeating each variable space according to its degree, with arrows to every factor contracting against a basis of linear forms on all the other factors. If a factor occurs only once in a one-factor product the arrow is the identity. Add an arrow evaluating the equation to a one-dimensional sink of prescribed subrank zero, using a multilinear lift of the polynomial. Take rank one at each included variable and equation and zero at absent ones. Chosen lines at a tensor vertex must be the tensor product of the corresponding variable lines. Indeed locally split the factor lines and the contraction conditions kill all components outside their product. An inclusion of line subbundles here is equality on every fibre and hence equality. Evaluation now imposes exactly the polynomial. This argument works on test schemes, so all equations retain their scheme structure. Include a dummy unused vertex so selected total subspaces are proper. Inclusions of subrepresentations at comparable labels are exactly restrictions of assignments, scheme-theoretically.

For clarity, encode the quiver by two complex matrices $D,T$ on $V$ of dimension $n$. Give vertex $i$ of dimension $n_i$ a number $w_i$ of copies greater than $\sum_{j<i}w_jn_j$, large enough to allocate different source copies to its outgoing arrows. Let $D$ be scalar on each copy with all copy scalars distinct. The blocks of $T$ carry identities around the cycle of copies at each vertex and the designated arrow matrices between distinct vertices, all other blocks zero. Interpolation in $D$ gives each projection. The identities force the same subspace at all copies of a vertex. Thus the total invariant-subspace rank $d=\sum w_i r_i$ selects precisely the desired subrank vector $(r_i)$ by uniqueness of this expansion. This preserves flags on test schemes as well. Write $U\subset V$ for any resulting invariant subspace.

**The first extension.** On the plane let $B$ be a stable rank-two bundle obtained from
$$
 0\to\mathcal O(-1)\to B\to I_{Z_0}(1)\to0
$$
for eight distinct points on a smooth conic. A locally free middle term exists because the obstruction to assigning nonzero local extension classes is dual to sections of $\mathcal O(-1)$, hence zero. More explicitly, the image in the sum of local extension spaces is the annihilator of evaluations of sections of $K_{\mathbf P^2}+2H$ by the ideal sequence and Serre duality, where $H$ denotes a line. A nonzero local class gives a free middle term by the two-parameter Koszul resolution. No line contains all eight points, so $H^0(B)=0$, and a rank-one subsheaf of nonnegative degree would give a section after extending its double dual and multiplying by a form. Thus $B$ is stable of degree zero. Its second Chern number is $c=7$, and $h^1(B)\ge5$ by Riemann–Roch. Fix three independent classes $\eta_0,\eta_1,\eta_2$ there and form
$$
 0\to B\otimes V\to E(V)\to\mathcal O\otimes V\to0,
 \qquad [E]=\eta_0 I+\eta_1 D+\eta_2 T.
$$
Use the same construction on invariant subspaces and quotients. Block triangular gluing with fixed Čech representatives makes it exact, also in families. Maps between such bundles are precisely intertwiners of both operators. In fact the two stable factors have scalar endomorphisms and no maps between them, so maps preserve the first term, and compatibility with the three independent classes forces the two induced linear maps to coincide and intertwine. The lift is unique.

Write $P=P_B+P_{\mathcal O}$. Every degree-zero subsheaf $F\subset E(V)$ of rank $3d$ has $\chi(F)\le dP(0)$, with equality exactly for $E(U)$ with $\dim U=d$. Here are details. Intersection with $B\otimes V$ and projection to $\mathcal O\otimes V$ both have degree zero when nonzero, by semistability. They are $B\otimes Y$ and $\mathcal O\otimes W$ up to finite colength for subspaces $Y,W$. Indeed a degree-zero subsheaf of copies of a stable degree-zero bundle extends by double dual to a bundle. A minimal-rank nonzero degree-zero subsheaf of that bundle becomes stable upon double dual. A nonzero projection to a copy is then an isomorphism by stability and equality of degrees on the plane. This splits off a diagonal copy, and induction applies to the kernel.

After projecting the extension onto $B\otimes(V/Y)$ it splits on the finite-colength image in $\mathcal O\otimes W$ by $F$. Restriction from the full $\mathcal O\otimes W$ is injective on extension classes since $\operatorname{Ext}^1$ from a finite-length sheaf into a bundle on a smooth surface vanishes. Thus $W,DW,TW\subseteq Y$. With $x=\dim W$, $y=\dim Y$, and total colength $\delta$, we get
$$
 x+2y=3d,\qquad \chi(F)-dP(0)=c(d-y)-\delta\le0.
$$
Equality forces $W=Y$ and zero defects. Uniqueness of the projected splitting gives precisely $E(W)$.

**Forcing stability.** Choose $N$ distinct points $Z$ on a smooth sextic, with $N$ sufficiently large for the fixed matrix size. Use
$$
 0\to\mathcal O(-3)\to J\to I_Z(4)\to0.
$$
The same extension calculation uses forms of degree four. Any such form vanishing on $N-1>24$ points vanishes on the sextic, so the annihilator avoids containment in each coordinate hyperplane and gives a locally free choice. Also $H^0(J(1))=0$ for $N>30$ by Bézout. Hence $J$ has no rank-one subsheaf of nonnegative degree. The sequence for $B$ gives $\operatorname{Hom}(B,J)=0$ since maps from $I_{Z_0}(1)$ extend over points. Also $\operatorname{Ext}^2(J,B)=0$ by duality and $\operatorname{Hom}(B,J(-3))=0$. As $c_2(J)=N-12$, Riemann–Roch gives $\dim\operatorname{Ext}^1(J,\mathcal O)\ge n$ for large $N$. Lift an $n$-tuple of independent classes through $E(V)\to\mathcal O\otimes V$ to define
$$
 0\to E(V)\to G\to J\to0.
$$
The same independent-coordinate property holds for $G/E(U)$ after projecting to $V/U$.

Any positive-degree subsheaf of $G$ must meet $E(V)$ in degree zero and map onto $J$ up to finite colength by the degree bounds above. With $W$ as for that intersection, projecting to $\mathcal O\otimes(V/W)$ splits the pushed-out extension on this finite-colength image. Injectivity as above forces the projected class to vanish, so $W=V$, and then $Y=V$. The subsheaf has full rank. This proves slope stability and likewise stability of each $G/E(U)$.

A degree-zero subsheaf $F$ mapping nontrivially to $J$ has image of rank two and degree zero or one. Thus $F\cap E(V)$ has degree zero or minus one and bounded Euler characteristic from above uniformly in $N$. Indeed filter by copies of $\mathcal O(-1), I_{Z_0}(1),\mathcal O$. Each nonzero piece has rank one with degree bounded above and, by their sum, below. Its Euler characteristic is bounded by that of its double dual. For the image in $J$, the two rank-one pieces in $\mathcal O(-3), I_Z(4)$ lose at most one degree in total. The second piece therefore has colength at least $N-6$ in its double dual, since at most six points can lie on the possible line of degree loss. Hence $\chi(F)\le O_n(1)-N$. Choose $N$ to make this strictly below every relevant $dP(0)$.

**The whole loci.** Kernels of quotients of polynomial $P_G-dP$ thus lie in $E(V)$ and are exactly the $E(U)$ above. Their Quot tangent spaces are
$$
 \operatorname{Hom}(E(U),G/E(U))=
 \operatorname{Hom}(E(U),E(V/U)),
$$
since neither stable factor maps to $J$. By the intertwiner description this is the tangent space to the invariant-subspace scheme, of dimension one. The natural map from the smooth projective curve to Quot is proper and bijective on closed points. It is finite since its fibres have dimension zero. The target is one-dimensional at every closed point and regular by the tangent computation. The finite bijection is birational in characteristic zero and hence an isomorphism by normality.

Finally take any semistable target $R$ of polynomial $P_G-dP$. It is slope-stable since its degree is one. A nonzero map $G\to R$ has positive-degree image by stability of $G$ and the rank drop. Stability of $R$ forces full target rank and only finite cokernel. Its kernel therefore has degree zero and Euler characteristic at least $dP(0)$. The bounds force equality and surjectivity. Every such Hom has dimension one. Indeed after identifying $R=G/E(U)$, maps $G\to R$ induce a scalar on $J$ since $\operatorname{Hom}(E(V),J)=0$. Subtract the scalar multiple of the quotient. The difference maps to $E(V/U)$ and vanishes by slope. Consequently a map between two targets is nonzero exactly for inclusion of the respective kernels, by composing with the source quotient. This holds as an incidence scheme as well. Locally a matrix computing Hom in degree zero of the perfect relative Hom complex has kernel dimension one on the locus. Cancel an invertible minor of corank one. The remaining column vanishes on the determinantal locus, yielding a line of maps compatible with base change. After local trivialization its generator is surjective by the fibre test. Precomposition gives the prescribed quotient up to a unit by the same line calculation for maps from $G$. Thus the determinantal incidence represents precisely kernel inclusion, and conversely inclusion furnishes the quotient map. This also identifies the entire determinantal Hom locus from $G$ with Quot by evaluation, since local universal families differ only by base line twists. The flag description from the first step proves the claimed graphs. $\square$

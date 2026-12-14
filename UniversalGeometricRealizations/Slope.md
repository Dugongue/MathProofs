# Slope-stable sources, slope-stable quotients and unique maps

## Theorem

Fix any smooth connected projective complex surface $S$ with ample polarization $A$. Write $\deg R=c_1(R)\cdot A$ for the degree of a sheaf of positive rank, and put $\deg 0=0$. Let $h$ generate the subgroup $A\cdot\operatorname{Pic}(S)$ of $\mathbf Z$, with $h>0$. Fix **any** line bundle $L$ of degree $h$. Use the rank-two bundle $B$, Hilbert polynomial $P=P_B+P_{\mathcal O_S}$, and rank-$3n$ bundles $E=E(\mathcal O^n,D,T)$ of [the comparison theorem](Quot.md). In particular $E$ has trivial determinant. Here and below stability and slope refer to geometric fibres.

For each $n\ge1$ there is a rank-two bundle $J$ on $S$ of determinant $L$ and a family of extensions over the universal affine base of pairs of $n$ by $n$ matrices,
$$
 0\longrightarrow E\longrightarrow G\longrightarrow J\longrightarrow0 ,
$$
with the following properties, preserved by pullback to any complex base carrying such a pair.

1. The source $G$ is slope-stable of rank $3n+2$ and determinant $L$ on each fibre.
2. For every $0\le d\le n$ there are natural isomorphisms
$$
 \operatorname{Inv}_d(\mathcal O^n,D,T)
 \ \simeq\ \operatorname{Quot}^{(n-d)P}(E)
 \ \simeq\ \operatorname{Quot}^{P_G-dP}(G).
$$
These are the entire relative Grothendieck Quot schemes with the given quotient polynomials. The last map keeps the kernel unchanged. The comparisons respect inclusions, arbitrary flags and their forgetful maps, also over nonreduced test schemes.
3. Every resulting quotient $Q$ of $G$ is a slope-stable vector bundle of rank $3(n-d)+2$ and determinant $L$ on each fibre. Moreover the quotient map spans $\operatorname{Hom}(G,Q)$ on that fibre.
4. If $R$ is any torsion-free slope-stable sheaf with polynomial $P_G-dP$ on one fibre, **every nonzero map $G\to R$ is surjective**. Hence such a map forces $R$ to be locally free, with determinant $L$, and determines the quotient point uniquely up to the usual isomorphism of quotients. The same conclusion holds for torsion-free Gieseker-semistable $R$ since its degree $h$ precludes equality of slopes in smaller positive rank.

The bundle $J$ may depend on $n$. This enlargement allows a fixed positive determinant. The separate construction with trivial determinant in [StableSource.md](StableSource.md) gives Gieseker-stable sources and a fixed finite list of slope factors instead.

## Choosing the rank-two bundle

Write $\mathcal O=\mathcal O_S$, $K=K_S$, and use additive notation for line bundles. The bundle $B$ of the comparison theorem has an exact sequence with end terms $\mathcal O(-H_0)$ and $I_{Z_0}(H_0)$ for a fixed very ample multiple $H_0$ of $A$ and a finite set $Z_0$. Choose a very ample multiple $H$ of $A$ sufficiently large that $\deg H>h$ and, for each
$$
 U\in\{0,H_0,-H_0,K+H_0,K-H_0\},
$$
both $U-H$ and $U+L-H$ have negative degree. Take a smooth integral curve $C\in|2H|$ and let $Z$ consist of $N$ distinct points of $C$, for $N$ arbitrarily large. Construct a locally free extension
$$
 0\longrightarrow\mathcal O(-H)\longrightarrow J
 \longrightarrow I_Z(H+L)\longrightarrow0 .
$$
Indeed choose $N-1>(K+2H+L)\cdot C$. Every section of $K+2H+L$ vanishing on all but one of the points vanishes on $C$. As in the comparison theorem, the image of the extension group in the direct sum of the $N$ local extension spaces is the annihilator of the evaluations of these global sections by Serre duality. It lies in no coordinate hyperplane, so a class nonzero at each point exists and has locally free middle term. The determinant is $L$.

For $N>(H+L)\cdot C$ there is no rank-one subsheaf of $J$ of nonnegative degree. Otherwise its double dual, a line bundle $M$ of nonnegative degree, maps nontrivially into $J$ by extension across finitely many points. Projection to $I_Z(H+L)$ is nonzero by the degree of $-H-M$. A divisor of class $H+L-M$ through $Z$ has degree at most $\deg H+h<\deg C$, so cannot contain $C$, and meets it in at most $(H+L)\cdot C$ points counted with multiplicities. This is impossible. In particular $J$ is slope-stable.

For all the finitely many $U$ above, take $N>(H+L+U)\cdot C$. Then $H^0(J(U))=0$ by the defining sequence. The left term has negative degree and any possible section on the right would have to vanish on $C$, leaving the negative class $U+L-H$. Applying these vanishings to the defining sequence of $B$ gives
$$
 \operatorname{Hom}(\mathcal O,J)=\operatorname{Hom}(B,J)
 =\operatorname{Hom}(B,J(K))=0,\qquad
 \operatorname{Ext}^2(J,B)=0 .
$$
Here maps from $I_{Z_0}(H_0)$ to a bundle extend uniquely across the finite set, and the final vanishing is Serre duality. Finally $c_2(J)=N-H\cdot(H+L)$, so Riemann–Roch gives $\dim\operatorname{Ext}^1(J,\mathcal O)\ge-\chi(J^\vee)\to\infty$ as $N\to\infty$.

## Construction and slope stability

Choose $n$ independent classes in $\operatorname{Ext}^1(J,\mathcal O)$, giving a class with coefficients in $\mathcal O^n$. On the product with the affine universal matrix base this class lifts through $E\to\mathcal O^n$, since the obstruction lies in the second extension group from $J$ to $B^n$, which vanishes by affineness and the preceding computation. Choose one lift, giving $G$. The independent projected components persist under base change.

Fix a geometric fibre and take a subsheaf $F\subset G$ of positive degree. Write $F'=F\cap E$ and $J'$ for its image in $J$. The sheaf $E$ is slope-semistable of degree zero, so $\deg F'\le0$. A rank-one image in $J$ has negative degree. A rank-two image has degree at most $h$. By minimality of $h$ we must have $\deg F=h$, $\deg F'=0$, and $J'$ of rank two and degree $h$, differing from $J$ only at finitely many points.

Use the slope-zero subsheaf calculation in [Quot.md](Quot.md). The image of $F'$ in $\mathcal O^n$ is contained in $\mathcal O\otimes W$ up to a finite-length cokernel there, and its intersection with $B^n$ is similarly contained in $B\otimes Y$, with $W\subset Y\subset\mathbf C^n$. These subspaces are both zero if $F'=0$. Push out the extension defining $G$ along $E\to\mathcal O\otimes(\mathbf C^n/W)$. Its restriction to $J'$ splits by $F$, since $F'$ maps to zero. The restriction on extension classes is injective because $\operatorname{Ext}^1(J/J',\mathcal O)=0$ by local duality on a smooth surface. Thus the projected class itself is zero. Independence of its original $n$ coordinates forces $W=\mathbf C^n$, then $Y=\mathbf C^n$ as well. Consequently $F'$ has full rank in $E$, so $F$ has full rank in $G$. This excludes every positive-degree subsheaf of smaller rank and proves slope stability.

## A uniform Euler characteristic bound

We need to exclude unwanted kernels of degree zero even when their Euler characteristic is larger than prescribed. For any fixed interval of degrees, the Euler characteristic of every torsion-free rank-one sheaf with degree in that interval is bounded above. Indeed its double dual is a line bundle with class $M$ and
$$
 \chi(\mathcal O(M))=\chi(\mathcal O)+\tfrac12\big((M-K/2)^2-K^2/4\big).
$$
By Hodge index the square on the right is at most $((M-K/2)\cdot A)^2/A^2$. Passing to the subsheaf only subtracts a finite length.

Let $F\subset G$ have degree zero and nonzero image $J'\subset J$. Then $\deg J'\ge0$, so $J'$ has rank two. Its degree is either zero or $h$, whence $-h\le\deg F'\le0$. The sheaf $E$ has a filtration by $n$ copies of each of $\mathcal O(-H_0)$, $I_{Z_0}(H_0)$ and $\mathcal O$. Filter $F'$ by intersection. Each nonzero graded piece is torsion-free of rank one with degree bounded above by that of its fixed ambient piece. Since there are at most $3n$ pieces and their degrees sum to at least $-h$, each degree is bounded below too. The preceding estimate bounds $\chi(F')$ above uniformly, independently of $N$, $Z$ and the matrices.

The intersection of $J'$ with $\mathcal O(-H)$ and its image in $I_Z(H+L)$ both have rank one. Their double duals inside the corresponding line bundles are $\mathcal O(-H-D_1)$ and $\mathcal O(H+L-D_2)$ for effective divisors $D_1,D_2$. Their total degree loss is
$$
 \deg(D_1+D_2)=h-\deg J'\le h .
$$
Hence the Euler characteristics of both double duals are bounded above uniformly. Crucially, the image in $I_Z(H+L)$ has colength in its double dual at least $N-C\cdot D_2$. Indeed at every point of $Z$ outside $D_2$ it lies in the maximal ideal times that line bundle. The divisor $D_2$ cannot contain $C$ by degree, and $C\cdot D_2$ is uniformly bounded because $C$ is proportional to $A$. Adding the estimates yields
$$
 \chi(F)\le C_n-N
$$
for a constant independent of $N$, the point set and all choices of extension classes. Choose $N$ sufficiently large that this is strictly smaller than $\min_{0\le d\le n} dP(0)$, as well as satisfying all previous requirements. All these bounds depend only on the initial fixed data and $n$.

For $F\subset E$ of degree zero and rank $3d$, semistability gives $\chi(F)\le dP(0)$, with equality precisely for the canonical images of invariant $d$-planes by [Quot.md](Quot.md). With the zero sheaf included, we have proved for **every** degree-zero subsheaf of $G$ of rank $3d$ that
$$
 \chi(F)\le dP(0),\qquad
 \chi(F)=dP(0)\ \Longleftrightarrow\ F=E(W)
$$
for an invariant subspace $W$ of dimension $d$, where the restricted operators are suppressed.

## All quotients, their stability and their morphisms

A kernel of polynomial $dP$ has rank $3d$, degree zero and Euler characteristic $dP(0)$, so it is exactly one of the indicated $E(W)$. Conversely each such kernel gives a quotient $Q=G/E(W)$ fitting into
$$
 0\longrightarrow E(\mathbf C^n/W)\longrightarrow Q\longrightarrow J\longrightarrow0 .
$$
In particular $Q$ is a vector bundle of determinant $L$. Every subsheaf of $Q$ of positive degree and smaller rank would pull back to a positive-degree subsheaf of $G$ of smaller rank. Thus $Q$ is slope-stable.

The composite of any map $G\to Q$ with $Q\to J$ factors through $G\to J$ because $\operatorname{Hom}(E,J)=0$. It is a scalar multiple of that projection by simplicity of $J$. Subtract the same scalar times the quotient map. The difference lands in $E(\mathbf C^n/W)$ and is zero by slope semistability of the latter and positive slope stability of $G$. This proves the Hom assertion.

Now take a nonzero map $G\to R$ as in the theorem and write $I$ for its image. A positive-rank torsion-free quotient of $G$ has positive degree, by slope stability if its rank is smaller, and by equality with $G$ otherwise. Thus $\deg I\ge h$. A proper lower-rank subsheaf of $R$ cannot have degree at least $h$ by stability. Hence $I$ has full rank, degree exactly $h$ and finite-length cokernel of length $\delta\ge0$. The kernel $F$ in $G$ now has rank $3d$, degree zero and
$$
 \chi(F)=\chi(G)-\chi(R)+\delta=dP(0)+\delta .
$$
The uniform bound forces $\delta=0$ and identifies the kernel. This proves surjectivity and uniqueness.

## Scheme structure

Keeping the kernel inside $G$ induces the indicated transformation of relative Quot functors because $G/F$ is an extension of flat families. For an arbitrary deformation of a kernel inside $G$ over a local Artinian complex test algebra, its composite into $J$ vanishes. It vanishes over the residue field by the preceding calculation. If it vanishes modulo a small extension ideal $I$ annihilated by the maximal ideal, it factors through $I\otimes J$, hence gives an element of $I\otimes\operatorname{Hom}(E(W),J)=0$. Induction proves the assertion even for varying matrices. The quotient $E/F$ is flat by the exact sequence with flat middle term $G/F$ and flat last term $J$. Thus the inverse is unique on these tests.

As in [Quot.md](Quot.md), over the finite-type universal matrix base the proper morphism is finite by the geometric fibre calculation and an isomorphism on completed local rings by the Artinian calculation. Faithful flatness of completion proves it is an isomorphism. Pullback gives the result over arbitrary complex bases. Inclusions between kernels are unchanged throughout, proving the assertions about flags.

## Intrinsic recovery of the order of quotients

On a fixed fibre the quotients $Q_i=G/F_i$ satisfy
$$
 \dim\operatorname{Hom}(Q_1,Q_2)=
 \begin{cases}1&F_1\subseteq F_2,\\0&\text{otherwise}.\end{cases}
$$
Precomposition with the first quotient embeds this space into the line spanned by the second quotient. That line is attained precisely when the second quotient factors through the first. In the nonzero case every nonzero map is surjective. The factorizations normalized by the maps from $G$ compose exactly.

There is a family version. On any complex test scheme $T$ carrying two of the indicated quotient families of a common $G_T$, with projection $p:S\times T\to T$, the sheaf $p_*\mathcal{H}om(G_T,Q_2)$ is the trivial line with basis the quotient map, compatibly with base change. Indeed, work first over the finite-type universal quotient scheme. Locally the derived pushforward of the Hom bundle has a vector bundle complex in degrees zero through two, compatible with base change, by proper smooth perfect pushforward and the fibre amplitude. The quotient section is in the kernel of the first differential and spans a direct summand in degree zero because it is nonzero on every fibre. On a complement the first differential is fibrewise injective by the one-dimensional calculation, hence locally split injective. This proves the claim including arbitrary pullbacks.

It follows that every map of quotient families $Q_1\to Q_2$ which is nonzero on every geometric fibre, after precomposition with $G_T\to Q_1$, equals the second quotient times a unit on $T$. Such a map exists precisely when $F_1\subseteq F_2$ over $T$, and then normalization gives the unique factorization. Thus flag incidence can be read from existence of fibrewise nonzero maps between the quotient bundles themselves, including on tests with nilpotents.

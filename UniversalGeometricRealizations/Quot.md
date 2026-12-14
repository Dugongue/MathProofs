# Two endomorphisms and the entire Quot scheme on any surface

All schemes are over $\mathbf C$. Fix **any** smooth connected projective surface $S$ with an ample polarization $A$. We use its Hilbert polynomials $P_G(z)=\chi(S,G(zA))$. A subbundle will mean an inclusion with locally free cokernel.

## Theorem

There is a single rank-two slope-stable bundle $B$ with $\det B=\mathcal O_S$, and a single choice of three extension classes, with the following properties. Put $P=P_B+P_{\mathcal O_S}$. For every base $U$, vector bundle $V$ of rank $n$ on $U$, and ordered pair of endomorphisms $D,T$ of $V$, there is a vector bundle $E(V,D,T)$ of rank $3n$ on $S\times U$, compatible with arbitrary base change.

1. This gives an exact fully faithful functor on bundles with two endomorphisms, with the ordinary bundle maps on the target. Exactness refers to sequences exact on underlying bundles. On each geometric fibre the resulting nonzero bundles are Gieseker-semistable of Hilbert polynomial $nP$ and trivial determinant. Such a bundle is Gieseker-stable exactly for a simple representation of the free associative algebra on two generators.
2. For $0\le d\le n$ let $\operatorname{Inv}_d(V,D,T)$ denote the closed subscheme of the relative Grassmannian of rank-$d$ subbundles cut out by invariance under both operators. There is a natural isomorphism over $U$
$$
 \operatorname{Inv}_d(V,D,T)
 \ \simeq\
 \operatorname{Quot}_{S\times U/U}^{(n-d)P}\big(E(V,D,T)\big).
$$
This is the ordinary Grothendieck Quot scheme with the indicated quotient polynomial. Every quotient in it and its kernel are vector bundles. They are the images of the quotient representation and subrepresentation, respectively. No stability, purity, framing or open-locus condition is imposed on the Quot functor.
3. These isomorphisms identify arbitrary nested flags and their forgetful maps, also with nonreduced parameter schemes. For a fixed representation over a point they identify the whole subobject lattice in the category of semistable sheaves of this reduced polynomial, including the zero object. There is no assertion that every extension in the ambient sheaf category between images comes from an extension of representations.

The idea of realizing Kronecker representations by extensions is classical. Compare [Faenzi and Pons-Llopis, §3](https://epiga.episciences.org/7476/pdf). Quiver Grassmannian universality is studied by [Reineke](https://arxiv.org/abs/1204.5730), [Hille](https://arxiv.org/abs/1505.06008) and [Lorscheid and Weist](https://doi.org/10.1112/blms.12272). The steps relevant to the full ordinary Quot functor here are the strict Hilbert-polynomial inequality and the infinitesimal lifting argument below.

## A fixed bundle

Take a very ample multiple $H$ of $A$ and a smooth integral curve $C$ in $|2H|$ by Bertini. Choose a reduced set $Z$ of sufficiently many distinct points of $C$. We construct a locally free extension
$$
 0\longrightarrow\mathcal O_S(-H)\longrightarrow B
 \longrightarrow I_Z(H)\longrightarrow0.
$$
Indeed choose $|Z|-1>(K_S+2H)\cdot C$. Then a section of $K_S+2H$ vanishing on all but one of these points vanishes on $C$. For clarity, applying $\operatorname{Hom}(-,\mathcal O_S(-H))$ to the sequence of $I_Z(H)$ shows that the image of the extension space in
$$
 \operatorname{Ext}^2(\mathcal O_Z(H),\mathcal O_S(-H))
 \simeq H^0(\mathcal O_Z(K_S+2H))^*
$$
is the annihilator of restricted global sections, by Serre duality. By the preceding vanishing test this annihilator lies in no coordinate hyperplane. Choose a vector with all coordinates nonzero and lift it. At each point the class in the local extension group of the maximal ideal by the regular local ring is nonzero, hence has free middle term by the two-parameter Koszul resolution. Elsewhere local freeness is automatic.

Take $|Z|>2H^2$. A destabilizing rank-one subsheaf would give, by taking the double dual and extending over finitely many points, a nonzero map $L\to B$ for a line bundle $L$ of $H$-degree at least zero. Its composite to $I_Z(H)$ is nonzero by negativity of $-H-L$. A divisor in $|H-L|$ through $Z$ would have $H$-degree at most $H^2$, so it cannot contain $C$ and meets $C$ in degree at most $2H^2$. This is impossible. Thus $B$ is slope-stable for $A$.

We have $c_1(B)=0$, $c=c_2(B)=|Z|-H^2>0$, and
$$
 P_B=2P_{\mathcal O_S}-c,\qquad
 h^1(B)\ge c-2\chi(\mathcal O_S).
$$
Choose $|Z|$ large enough to make the latter bound at least three. The two stable bundles $B$ and $\mathcal O_S$ have slope zero, scalar endomorphisms and no nonzero maps in either direction between them. In particular $H^0(B)=0$. No vanishing of $\operatorname{Ext}^1(B,\mathcal O_S)$ is needed.

## The functor

Fix linearly independent $\eta_0,\eta_1,\eta_2\in H^1(S,B)$. Suppressing pullbacks from the two factors, define
$$
 0\longrightarrow B\otimes V\longrightarrow E(V,D,T)
 \longrightarrow \mathcal O_S\otimes V\longrightarrow0
$$
by the extension class
$$
 \eta_0\otimes I_V+\eta_1\otimes D+\eta_2\otimes T.
$$
One can use fixed Čech representatives on $S$ for the $\eta_i$ and the indicated upper triangular gluing on products with $U$. Equivalently, for two bundles $V,W$ on $U$, the extension calculation is
$$
 \operatorname{Ext}^1_{S\times U}(\mathcal O_S\otimes V,B\otimes W)
  =H^1(S,B)\otimes\operatorname{Hom}_U(V,W).
$$
Indeed the degree-zero relative Hom vanishes and the first relative Ext is $H^1(S,B)\otimes V^\vee\otimes W$, by cohomology on a product. The low-degree exact sequence gives the formula even on a nonaffine base.

Every morphism between two such extensions preserves the $B$-part since $\operatorname{Hom}(B,\mathcal O_S)=0$. By simplicity it induces maps of coefficient bundles $f_B,f_O:V\to V'$. Compatibility of extension classes is necessary and sufficient for these to lift to a morphism, and the lift is unique by $\operatorname{Hom}(\mathcal O_S,B)=0$. Independence of the three classes gives
$$
 f_B=f_O=f,\qquad fD=D'f,\qquad fT=T'f .
$$
This proves full faithfulness, including over arbitrary bases. Exactness follows from the two ends of the sequences. These descriptions are compatible with pullback. The same formula applies after restriction to any open of $U$, so it identifies the sheaves of intertwining maps with the relative Hom sheaves.

## Every subsheaf at the boundary of semistability

First work on a geometric fibre. We record a fact about either stable bundle $L=B$ or $L=\mathcal O_S$. Any slope-zero subsheaf $G\subset L\otimes V$ equals $L\otimes W$ away from finitely many points for some subspace $W\subset V$, and $G^{**}=L\otimes W$ inside the ambient bundle.

To see this, saturate $G$ in the ambient bundle. No divisorial increase is possible by semistability, so the saturation differs only in dimension zero. The saturation is locally free, since on a smooth surface the kernel of a map from a vector bundle onto a torsion-free sheaf has depth two at closed points. In it choose a slope-zero subsheaf of smallest positive rank and saturate it there. This is a slope-stable bundle. Some projection to $L$ is nonzero and hence is an isomorphism: stability at the same slope forces generic isomorphism, and the determinant divisor has degree zero. Thus this subbundle sits along a coefficient line by simplicity. Split off that line in the ambient bundle by a linear projection. The remaining part of the saturation is again saturated, since its quotient in the complementary ambient summand is the original torsion-free quotient. Induction proves the fact.

Now $E=E(V,D,T)$ is slope-semistable of slope zero by its defining extension. Consider a nonzero subsheaf $F\subset E$ of slope zero. Its intersection with $B\otimes V$ and its image in $\mathcal O_S\otimes V$ have slope zero whenever nonzero, by additivity of degree and semistability of the ends. Write them as
$$
 F_B\subset B\otimes Y,\qquad F_O\subset\mathcal O_S\otimes W
$$
with finite-length cokernels as just proved. Take the corresponding zero subspace for a zero sheaf. Put $y=\dim Y$, $x=\dim W$, and let $\delta$ be the sum of the two defect lengths.

The extension restricted to $\mathcal O_S\otimes W$ and pushed out to $B\otimes(V/Y)$ splits after restriction along $F_O$, by the map from $F$. Restriction on $\operatorname{Ext}^1$ is injective here since the cokernel of $F_O\to\mathcal O_S\otimes W$ has finite length and $\operatorname{Ext}^1$ from a finite-length sheaf to a bundle on a smooth surface vanishes by local duality. Consequently the projected class is zero. Independence of the three coefficients gives
$$
 W\subset Y,\qquad D(W)\subset Y,\qquad T(W)\subset Y.
$$
In particular $x\le y$. If $p_G=P_G/\operatorname{rk}G$, the exact difference is
$$
 p_F-p_E=\frac{c(x-y)}{3(x+2y)}-\frac{\delta}{x+2y}.
$$
A subsheaf of negative slope already has strictly smaller reduced polynomial. This proves Gieseker semistability, and equality requires $W=Y$ and $\delta=0$. In that case $W$ is invariant and $F$ is the canonical image $E(W,D|_W,T|_W)$ inside $E$. Indeed the splitting in the projected extension is unique because $H^0(B)=0$, and $F$ is its full inverse image before pushout. Conversely exactness gives this subsheaf for every invariant $W$. The quotient is $E(V/W,\overline D,\overline T)$. This proves the stability criterion, since proper equal-polynomial subsheaves of equal rank are impossible. All assertions at the zero or full subspace follow directly.

In particular a quotient with polynomial $(n-d)P$ has kernel of polynomial $dP$. The argument has excluded possible torsion defects without assuming that this quotient was torsion-free.

## Recovering a family over an Artinian base

The invariant Grassmannian maps to the Quot scheme by the exact functor. We check its inverse over every local Artin $\mathbf C$-algebra $R$ with residue field $\mathbf C$, allowing $D,T$ themselves to vary over $R$. Write $V_R$ for the coefficient module, $E_R$ for the extension, and suppose given
$$
 0\longrightarrow F_R\longrightarrow E_R\longrightarrow Q_R\longrightarrow0
$$
with $Q_R$ flat over $R$ of the indicated polynomial. Both $F_R$ and $Q_R$ are flat, and are vector bundles by their special fibres and the fibrewise criterion. Use subscript $0$ for the residue field. The preceding proof gives a subspace $W_0$ of dimension $d$. In particular
$$
 \operatorname{Hom}(B,E_0)\longrightarrow\operatorname{Hom}(B,Q_0)
$$
identifies with $V_0\to V_0/W_0$ and is surjective.

We recover a direct summand
$$
 Y_R=\operatorname{Hom}_{S_R}(B_R,F_R)\subset
 \operatorname{Hom}_{S_R}(B_R,E_R)=V_R .
$$
To verify this, induct on the length of $R$. For a small extension $R\to R'=R/I$ with $I$ annihilated by the maximal ideal, lift a map $B_{R'}\to F_{R'}$ first as a map into $E_R$ using the free module $V_R$. Its image in $Q_R$ lies in $I Q_R=I\otimes_{\mathbf C}Q_0$ by flatness. This error lies in $I\otimes\operatorname{Hom}(B,Q_0)$ and can be subtracted using $I\otimes\operatorname{Hom}(B,E_0)$ by the surjection above. Thus the map to $F_{R'}$ lifts. The kernel on reducing $Y_R$ is $I\otimes W_0$ by flatness of $F_R$. Inductively a lifted basis generates $Y_R$ and gives a direct summand of $V_R$, since its residue vectors are independent. In particular this recovers a rank-$d$ summand even in the presence of nilpotents.

The evaluation $B_R\otimes Y_R\to F_R$ is a subbundle by the special fibre calculation, being a split inclusion locally where a maximal minor is a unit. The map
$$
 F_R/(B_R\otimes Y_R)\ \longrightarrow\ \mathcal O_{S_R}\otimes V_R
$$
identifies the source with $\mathcal O_{S_R}\otimes W_R$ for a direct summand $W_R$ of $V_R$. Indeed project to $d$ coefficient coordinates inducing an isomorphism on $W_0$. The resulting map is an isomorphism modulo the nilpotent ideal and hence an isomorphism. All entries of the resulting graph are in $H^0(S_R,\mathcal O)=R$.

The extension on $W_R$ pushed out modulo $Y_R$ now splits by $F_R$. The product extension formula, with all three coefficients still independent over $R$, gives
$$
 W_R\subset Y_R,\qquad D(W_R),T(W_R)\subset Y_R .
$$
Since the first inclusion is an isomorphism modulo the maximal ideal between free modules of the same rank, $W_R=Y_R$. Uniqueness of the splitting proves that $F_R$ comes from this invariant summand. Conversely the invariant summand is recovered from its own image. This proves bijectivity on these tests without requiring any vanishing of $\operatorname{Ext}^1$ in the reverse direction between the two fixed bundles.

## Passage to schemes, flags and incidence conditions

It suffices first to use the universal matrix base $U=\operatorname{Mat}_n^2$ for a trivial coefficient bundle. Both schemes are projective over this base. The comparison map is proper and quasi-finite by the geometric point calculation, hence finite. The Artinian calculation identifies the completed local rings at every closed point, by testing all local Artin algebras with that closed point and remembering the varying map to $U$. A finite morphism bijective on closed points with these isomorphisms is an isomorphism: complete the map of finite algebras at each closed point of the target, where the single point above it gives the one completed local ring, and apply faithful flatness of completion. The kernel and cokernel vanish since their supports are closed in a finite type complex scheme.

Pulling back proves the comparison over arbitrary bases with a trivial coefficient bundle, including arbitrary nonreduced bases. Local trivializations and invariance under change of basis give the result for all $V$. The identification is natural on test schemes, and the kernel and quotient are the canonical images by construction.

More generally let $f$ intertwine two pairs of endomorphisms, and let $W,W'$ be invariant subbundles over a test scheme. The containment $f(W)\subset W'$ says exactly that $W\to V'\!/W'$ is zero. By faithfulness and exactness this holds if and only if $E(f)$ carries the first corresponding kernel inside the second. The equivalence holds functorially on every test scheme. Taking $f$ to be the identity gives nested flags in either description, and imposing any finite list of such containments gives the same incidence functor. All forgetful operations commute with these identifications.

## Choice of a highly positive surface

The construction applies in particular to a single very general smooth complete intersection of two sufficiently high degrees in $\mathbf P^4$. The surface is simply connected by Lefschetz and has ample cotangent bundle by [Xie's theorem](https://arxiv.org/abs/1510.06323). Its Picard group is generated by the hyperplane class: first apply Grothendieck–Lefschetz to the smooth threefold and then [Brevik and Nollet, Theorem 1](https://faculty.tcu.edu/snollet/research/Moishezon.pdf) to the second cut, whose line bundle is the product of two very ample bundles and has a section after twisting by the canonical bundle of the threefold. The second ambient system restricts to the complete system by the hypersurface exact sequence. Thus the surface, polarization, bundle $B$, three classes and polynomial $P$ may all be fixed before specifying the matrix data, their sizes or the base.

# Total Vafa–Witten counts and prescribed matrix kernels

*Research arguments over the complex numbers, internally checked and pending independent verification. Theorems A and B are independent of the companion manuscript on complete evaluation kernels. The application to prescribed stable bundles in §8 uses that manuscript.*

## 1. Two counts and the main results

Let $S$ be a smooth connected projective surface, $A$ an ample integral polarization and $K=K_S$. Write line bundles additively. Let $N$ be the stable Higgs moduli scheme with rank $r$, determinant isomorphic to $M$, second Chern number $c$ and trace-free field $\phi:E\to E\otimes K$. Underlying sheaves are torsion-free. Scalar automorphisms are removed. Assume $\gcd(r,M\cdot A)=1$. A subsheaf of positive rank smaller than $r$ cannot have the same slope by cross multiplication. This applies to invariant subsheaves too, so Gieseker semistability implies slope stability for pairs in this class. Let $T=\mathbf G_m$ scale the field.

Two conventions of [Tanaka and Thomas, I, §§1.10, 6–7](https://arxiv.org/pdf/1702.08487) are essential.

* $\mathrm{VW}$ integrates the inverse virtual normal Euler class over the fixed virtual cycle.
* $\mathrm{vw}=\chi_c(N,\nu_N)=\chi_c(N^T,\nu_N|_{N^T})$ uses the **ambient** Behrend function. Its invariance and Euler characteristic zero of nonfixed orbits give the second equality. We use the trace-free fixed-determinant scheme.

The distinction, including the possible failure of deformation invariance of the weighted count, is already discussed there and in [Part II](https://arxiv.org/pdf/1702.08488). Our aim is an exact calculation with all branches accounted for. See also [Gholampour and Thomas, §6](https://arxiv.org/pdf/1902.04128) for nested Hilbert schemes on the monopole branch.

**Theorem A.** Fix any rank $r\ge2$, any $m$ by $k$ matrix $F$ of regular functions on a smooth complex affine base $U$ with a marked point $o$, where $k\ge1$, and any integer $J\ge0$. After Zariski shrinking about $o$ there is a smooth projective family of simply connected surfaces with very ample canonical bundle, a polarization $A$, a determinant $M$ of coprime degree and an integer $c_0$ with the following properties.

1. The entire relative scaling-fixed scheme for $c=c_0$ is
$$
 I_F=\{(u,[x])\in U\times\mathbf P^{k-1}: F(u)x=0\}.
$$
2. Each individual Higgs moduli scheme at $c_0$ is smooth or empty. The **total** counts are
$$
 \mathrm{VW}_{r,M,c_0}(S_u)=0,\qquad
 \mathrm{vw}_{r,M,c_0}(S_u)=(-1)^v\dim_{\mathbf C}\ker F(u),
$$
where $v=2rc_0-(r-1)M^2-(r^2-1)\chi(\mathcal O_S)$. In rank two we have $c_0=0$ and can prescribe either sign. In odd rank the sign is positive.
3. All $c<c_0$ give empty moduli. For every $0\le j\le J$, the entire moduli space at $c=c_0+j$ is nonempty exactly where $\ker F(u)\ne0$. The weighted formula in (2) is for $j=0$.
4. All nonzero-field fixed components have zero virtual class for **every** $c$. Thus the total virtual count vanishes whenever $2rc-(r-1)M^2<(r^2-1)\chi(\mathcal O_S)$.

For example $F=u\,\mathrm{id}_q$ changes the total weighted count from zero off the origin to $(-1)^v q$ at the origin. With one column consisting of generators of an affine ideal in a smooth affine space, the entire relative fixed scheme is its zero scheme, including nilpotents. Thus $u$ and $u^q$ give identical fibre counts but different relative schemes. Direct sums of columns add kernel dimensions. Applying this to the closed superlevel sets of a bounded nonnegative upper semicontinuous integer function realizes that function locally as a total count up to one common sign. Rank two allows either choice. For the identically zero function take an identity matrix.

**Theorem B.** Suppose $|K|$ contains a reduced irreducible divisor. A nonzero-field fixed component can have nonzero virtual class only if for some $\ell>1$ dividing $r$,
$$
 M\in\ell\operatorname{Pic}(S)+\mathbf Z K.
$$
In particular if every prime factor of $r$ divides $K\cdot A$, then every monopole virtual class vanishes separately. This uses the cosection of [Thomas, §5.2](https://arxiv.org/pdf/1810.00078). Section 7 gives a stable-scheme proof including the determinant test.

**Application to prescribed bundles.** Subject to the geometric construction in §8, arbitrary prescribed open and closed unions of stable bundles persist with odd rank, coprime degree and $r\mid K$ in the Picard group. The total virtual count is zero component by component. The weighted contribution of the selected zero-field union $W$ is $\chi_c(W)$. This leaves the weighted complement undetermined at that charge. Section 9 computes a different total coefficient at the same rank and determinant on the central complete intersection.

## 2. The family of surfaces

Choose $n\ge\max(3,k+1)$ and split the homogeneous coordinate vector space as $\mathbf C^{n+1-k}\oplus\mathbf C^k$. Mark the coordinate points of the first summand and the $m$ points
$$
 [u_i:F_i(u)],\qquad 1\le i\le m,
$$
where $F_i$ is row $i$ and $u_i$ are fixed nonzero vectors with mutually distinct projective classes avoiding the coordinate points. Add further marked points in the first summand, distinct from all first-block classes used, so the number $p$ marked is $1$ modulo $r$. This is possible since the first summand has dimension at least two. Add one unmarked point in the second summand. All sections are disjoint. Put $P=p+1$.

Blow up the sections in $\mathbf P^n_U$, obtaining $X$. Write $h$ for the hyperplane pullback, $E_i$ for the marked exceptional divisors and $E_*$ for the spare one. Set
$$
 A=bh-\sum_{\mathrm{all}}E_i,\qquad D=h-\sum_{\mathrm{marked}}E_i .
$$
Take $b$ large compared with $P$, so $A$ is relatively very ample and $2(b-P)>b$. This follows from relative ampleness of the negative exceptional sum over the blowdown and a sufficiently large twist from projective space. Take $n-2$ divisors of class $tA$ with $t$ sufficiently large, odd and $t\equiv1\bmod r$. For $r>2$ take $b\equiv0\bmod r$. Rank two will allow either parity for $b$.

Write $S$ for their intersection, $s=t^{n-2}$ and $L=(n-2)t$. We use the same letters for restrictions. Adjunction gives
$$
 K=LA+K_X,\qquad K_X=-(n+1)h+(n-1)\sum_{\mathrm{all}}E_i
$$
on each fibre. Both $K$ and $K-D$ are very ample for large $t$. Use the scaled intersection form $[B,C]=B\cdot C/s$. On these generators it is diagonal with entries $b^{n-2},-1,\ldots,-1$. In particular $d=[A,D]=b^{n-1}-p>0$.

Our reference classes and invariants are
$$
 X_i=(r-i)K-\mathbf{1}_{i=1}D,\quad 1\le i\le r,\qquad
 M=\sum X_i=\binom r2 K-D,\qquad c_0=\sum_{i<j}X_i\cdot X_j.
$$
For $r>2$, $A\cdot D\equiv-1\bmod r$. If $r>2$ is even, $A\cdot K\equiv A^2\bmod2$ by Riemann–Roch, and $A^2=s(b^n-P)$ is even since $b$ is even and $p$ odd. Thus $M\cdot A\equiv1\bmod r$ for $r>2$. For $r=2$,
$$
 M=(Lb-n-2)h-(L-n)\sum_{\mathrm{marked}}E_i-(L-n+1)E_*.
$$
Modulo two this is $n(b-1)h+E_*$, and $M\cdot A\equiv M^2\equiv1$ for either parity of $b$ since $n\ge3$.

Choose the central cuts smooth successively and very general. Topological Lefschetz gives simple connectivity down to the surface, starting from the blowup of projective space at points. In particular $H^1(\mathcal O_S)=0$ and the Picard group has no torsion by the exponential sequence and the universal coefficient theorem. Grothendieck–Lefschetz gives the ambient Picard group through dimension three. On the last threefold, $tA$ is the sum of two very ample bundles and its sum with the canonical class has a section by adjunction and positivity. Apply [Brevik and Nollet, Theorem 1](https://faculty.tcu.edu/snollet/research/Moishezon.pdf) to the last divisor. The restricted system is complete by the Koszul resolution twisted by $tA$, since the blowup has no higher structure-sheaf cohomology and negative ample powers have cohomology only in top degree by duality and Kodaira vanishing. Thus
$$
 \operatorname{Pic}(S_o)=\mathbf Z h\oplus\bigoplus_{\rm all}\mathbf Z E_i .
$$
The cuts extend locally on the base by relative Serre vanishing and base change for $tA$. Shrink for smooth intersections and positivity. Only the central Picard equality will be used.

Restriction gives $H^i(X_u,D)\cong H^i(S_u,D)$ for $i=0,1$. Indeed the negative terms in the Koszul resolution are sums of $D-jtA$, $1\le j\le n-2$, with cohomology only in degree $n$ by Serre duality and Serre vanishing. Their total degrees are at least two. The same argument works for any fixed finite list of ambient classes with $t$ sufficiently large. Pushing $D$ down by the blowup gives linear forms vanishing on the marked points, with no higher direct images, by the exact sequence for the disjoint exceptional divisors. The resulting evaluation complex, after cancelling the coordinate pivots, is
$$
 \mathbf C^k\xrightarrow{(F(u),0)}\mathbf C^m\oplus\mathbf C^e
$$
in degrees zero and one, where $e$ counts the extra marked points. In particular $h^0(D)=\dim\ker F(u)$ and $h^1(D)=\dim\operatorname{coker}F(u)+e$. The equations for sections on a test base are $Fx=0$, even when taking kernels on $U$ first would fail to commute with base change. The Koszul argument persists after arbitrary base change: the negative terms have derived direct images which are vector bundles placed in degree $n$ by relative vanishing and duality, and the evaluation complex is a complex of vector bundles. Thus there are no extra terms affecting sections over an affine test base.

## 3. Bounding every underlying sheaf

Take **any** semistable pair at $c=c_0+j$, $j\le J$, allowing negative $j$. Consider the ordinary slope Harder–Narasimhan filtration of the underlying sheaf. Repeat each quotient slope divided by $s$ according to its rank, obtaining $y_1\ge\cdots\ge y_r$. Put $a=[A,A]$, $\kappa=[K,A]$. Each gap is at most $\kappa$: a larger gap would force the map from the corresponding filtration prefix to the quotient twisted by $K$ to vanish by slope separation, making a destabilizing invariant subsheaf. Set
$$
 b_i=\kappa-(y_i-y_{i+1}),\quad b_{uv}=\sum_{i=u}^{v-1} b_i,\quad
 w_i=i(r-i),\quad B=\sum_{i=1}^{r-1}w_i b_i.
$$
Here $0\le b_i\le\kappa$. The discriminant $\Delta=2rc-(r-1)M^2$ satisfies
$$
 \sum_{u<v}(y_u-y_v)^2\ \ge\
 -a\Delta/s
 =a\sum_{u<v}[X_u-X_v,X_u-X_v]-2ra j/s.
$$
Indeed for quotients $Q_\alpha$ of ranks $r_\alpha$ and normalized classes $z_\alpha=c_1(Q_\alpha)/r_\alpha$, expansion gives
$$
 \Delta=\sum_\alpha (r/r_\alpha)\Delta(Q_\alpha)
 -\sum_{\alpha<\beta}r_\alpha r_\beta(z_\alpha-z_\beta)^2.
$$
Apply Bogomolov's inequality to the semistable quotients and Hodge index to each difference. For the reference sum of lines the first term vanishes.

Subtract from $\sum_{u<v}(v-u)^2\kappa^2$. Since $2\sum_{u\le i<v}(v-u)=r w_i$, we get
$$
 r\kappa B-\sum_{u<v} b_{uv}^2
 \le \sum_{u<v}(v-u)^2(\kappa^2-a[K,K])
 +r(r-1)a[K,D]-(r-1)a[D,D]+2raJ/s
 =r(r-1)\kappa d+O(1).
$$
The error is bounded independently of $t$ and the fibre, since $K=LA+K_X$ and the scaled ambient form is fixed. On the left $b_{uv}\le(v-u)\kappa$, so this side is at least $r\kappa B/2$. Thus $B$ is bounded. Substitution back gives
$$
 B\le(r-1)d+O(1/\kappa).
$$
For sufficiently large $t$ no gap is zero. All quotients have rank one, say $I_{Z_i}L_i$, with $Z_i$ zero dimensional and $L_i$ a line bundle. Each sum of two consecutive gaps exceeds $\kappa$. Consequently a field takes the $i$th filtration step into the next twisted by $K$, and the induced adjacent map is nonzero, since otherwise that prefix would be invariant. Passing to double duals gives effective classes
$$
 C_i=K-(L_i-L_{i+1}),\qquad [A,C_i]=b_i,\qquad
 \sum_i i C_i\equiv D\pmod{r\operatorname{Pic}(S)}.
$$
The last congruence follows by summing the $L_i$ from the last one up.

## 4. Excluding all other divisor classes

First work at $o$. Enlarge $t$ so the bound for $B$ is strictly less than $(r-1)d+1$. Central integrality gives $B\le(r-1)d$. Write $C_i=x_i h-\sum_\alpha z_{i\alpha}E_\alpha$. Nefness of $h$ and $h-E_\alpha$ (projection from a point) gives
$$
 x_i\ge0,\qquad z_{i\alpha}\le x_i b^{n-2},\qquad
 [A,C_i]\ge x_i b^{n-2}(b-P).
$$
We choose $b$ in §2 large enough that $2(b-P)>b$. Since $w_i\ge r-1$ and $\sum i x_i\equiv1\bmod r$, exactly one $x_i$ is one, the others zero, and the index must be $1$. The coefficients now range over a finite list independent of $t$: the upper bounds and $\sum_\alpha z_{i\alpha}=x_i b^{n-1}-[A,C_i]$ give lower bounds too. Choose $t$ large enough for the restriction of sections of every class in this list as in §2.

An effective class with $x_1=1$ therefore comes from a hyperplane, possibly with exceptional components. Each $z_{1\alpha}\le1$ by the multiplicity of a linear form at a point. For $i>1$ all $z_{i\alpha}\le0$. Relative to $C_1=D$, $C_i=0$ for $i>1$, the only possible saving in $B$ is $z_{1*}=1$, worth $r-1$. If this happens the spare coefficient congruence requires
$$
 \sum_{i>1}i(-z_{i*})\equiv1\pmod r.
$$
The cost permits at most one unit, at an index $2\le i\le r-1$, which cannot work. Thus no saving occurs and equality forces exactly the displayed reference classes.

Here is why shrinking excludes new competitors even on fibres with extra Picard classes. Impose the effective tuple conditions, the congruence in integral cohomology and $B<(r-1)d+1$. For the tuples arising from pairs also impose
$$
 \sum_{u<v}\left((v-u)K-\sum_{u\le i<v} C_i\right)^2
 \ \ge\ \sum_{u<v}(X_u-X_v)^2-2rJ.
$$
This follows from the discriminant identity since the rank-one quotients contribute nonnegative lengths. With $t$ now fixed, the $A$-degrees are bounded. Hodge index bounds each square on the left above, hence the sum inequality bounds each below. In particular $(K-C_i)^2$ is bounded below. Since $K$ is ample and $m'A-K$ is ample for a sufficiently large uniform $m'$, the numbers $K\cdot C_i$ are bounded. Thus $C_i^2$ is bounded on both sides. There are only finitely many possible divisor Hilbert polynomials
$$
 z A\cdot C_i-(C_i^2+K\cdot C_i)/2 .
$$

Use the corresponding finite union of products of relative Hilbert schemes of effective divisors, allowing the empty divisor. The Cartier locus is open and proper here: over a DVR the total space of the smooth surface family is regular, so the closure of a generic effective divisor with multiplicities is Cartier. It has no vertical component, hence is flat with Cartier special fibre and is the unique flat limit. This gives properness by the valuative criterion. All of these numerical and congruence conditions, and the condition of differing from the reference tuple in integral cohomology, select unions of connected components. Indeed the universal divisor classes are locally constant in the pulled-back integral cohomology local system, as are their reductions modulo $r$ and their intersections. Algebraic and analytic connected components agree for finite-type complex schemes. The central Picard lattice is saturated in integral cohomology by the exponential sequence, so the central congruence used above follows from this topological one. The bad locus has closed image missing $o$. Shrink once to remove it. Since $H^1(\mathcal O)=0$, equality of the classes gives equality of line bundles.

It follows from the successive differences and torsion freeness that $L_i=X_i$ everywhere. Now $j=\sum_i\operatorname{length} Z_i$. This proves emptiness below $c_0$ and necessity of a nonzero section of $D$ throughout the stated range. Conversely use the split chain, with first term $I_Z X_1$ for a subscheme of length $j\ge0$, all other terms $X_i$, and successive arrows given by a nonzero section of $D$ and then identities. Over the function field the nilpotent field has a single Jordan block. Each invariant subspace of given dimension is the terminal segment of the chain, so its subsheaves have slope at most that terminal slope, strictly below the whole slope. This proves sufficiency.

## 5. The whole fixed scheme and ambient smoothness

At $c=c_0$ there are no point ideals. Every underlying bundle has the unique filtration just described. Conversely, for a filtered bundle of this type with nonzero successive arrows any invariant subsheaf induces a graded subsheaf invariant for the degree-one part of the field. Its generic nonzero grades form a terminal segment by injectivity of the arrows. The corresponding degree bound proves stability as above.

We give details on universal families used here and in §7. On the stable stack with prescribed determinant *class*, the scalar gerbe over the stable scheme has a tautological family. Étale locally on the base choose a section of the surface family. The determinant of derived restriction to the section has scalar weight $r$. The line
$$
 \det R\pi_* E(A)\otimes(\det R\pi_* E)^{-1}
$$
has scalar weight $M\cdot A+r(\chi(\mathcal O(A))-\chi(\mathcal O))$ by Riemann–Roch, where $\pi$ projects off the surface. Bézout gives a line of weight one. Twisting the tautological family by its inverse gives descent to the stable scheme. These constructions on the underlying sheaf are equivariant for field scaling, giving an equivariant universal family. Overlaps change the family only by a base line with its linearization. Equivalently this is the scalar descent in the stable quotient construction of [Simpson, Part I](https://www.numdam.org/articles/10.1007/BF02698887/), applied to the spectral sheaves as in Tanaka–Thomas I, §§2–3.

Over the fixed scheme the underlying sheaf splits into weight summands and the field goes in steps of one. At a geometric point the unique ordinary filtration is preserved, so its rank-one quotients are weight lines. The nonzero successive arrows force all weights distinct and consecutive. Thus there are precisely $r$ summands, locally free of rank one also over nonreduced tests by flatness and the fibre criterion. They equal $X_i$ up to base lines: the quotient by the known line is fibrewise trivial, and $H^1(\mathcal O)=0$ gives a pushforward line with evaluation an isomorphism by cohomology and base change. All arrows after the first identify the corresponding base lines. The first is a fibrewise nonzero section of $D$ up to a base line. By §2 this is exactly a line $[x]$ in the constant $k$-space satisfying $Fx=0$. Conversely take the split chain with its first summand tensored by the tautological line $\mathcal O(-1)$ on $I_F$, using the universal first arrow. The two constructions are inverse up to common base twist and glue. This proves the scheme assertion. It uses no assumption of flatness of $I_F$ over $U$.

For smoothness fix a single surface. Put $L_{ij}=X_i-X_j$ for $i<j$. Each is ample, and $L_{ij}-K$ is ample for $j-i\ge2$. By Kodaira vanishing and duality,
$$
 H^0(-L_{ij})=H^1(-L_{ij})=0,\qquad
 H^2(L_{ij})=0\quad(j-i\ge2).
$$
Over a small Artin extension any deformation of the bundle lifts its filtration uniquely. In fact for the last quotient the controlling groups are Hom and $\operatorname{Ext}^1$ from the prefix to that quotient, both zero by the first vanishings and the filtration. Apply the Quot lifting criterion successively to the prefixes. The graded lines are rigid by $H^1(\mathcal O)=0$.

Filtered bundles with these lines deform unobstructedly. To see this, lift the prefix first. The obstruction to lifting the next extension by this prefix lies in $H^2(E_{j-1}(-X_j))$ tensored with the small extension ideal, where $E_i$ denotes the filtration prefix here. This group maps injectively to $H^2(L_{j-1,j})$ by the second vanishing. The image is zero since an extension between the two constant adjacent lines lifts by lifting its coordinates in $H^1(L_{j-1,j})$. This proves the induction.

Fields automatically raise the filtration by at most one in these deformations: the forbidden graded blocks have $H^0(K-L_{ij})=0$ for $j-i\ge2$, and this vanishing persists by the small extension sequence. The sheaf of trace-free fields raising by at most one surjects as a sheaf onto the sum of the adjacent lower blocks $D,\mathcal O,\ldots,\mathcal O$. Its kernel, the trace-free filtration-preserving fields, has factors $K^{\oplus(r-1)}$ and $K+L_{ij}$. All have vanishing $H^1$ by regularity of the surface ($H^1(\mathcal O)=0$) and Kodaira vanishing. Thus lift the adjacent sections first and then the rest of the field, adjusting the lift to recover the specified field on the smaller base. Stability is open. Scalar descent now gives smoothness of the individual moduli scheme. This argument asserts no smoothness of the relative scheme over $U$.

At a split fixed point bundle deformations have dimension $\sum_{i<j}h^1(L_{ij})$ by the vanishings above. All lift with fields. For a fixed bundle take the space of fields modulo the infinitesimal action of bundle automorphisms, whose kernel is the scalars. With $q=h^0(D)$ and $\chi=\chi(\mathcal O_S)$ the dimension is
$$
 \begin{aligned}
 d_N={}&1-r+(r-1)h^0(K)+q+r-2\\
 &+\sum_{i<j}\left(h^1(L_{ij})-h^0(L_{ij})+h^0(K+L_{ij})\right)\\
 ={}&(r-1)\chi+\sum_{i<j} K\cdot L_{ij}+2q-2 .
 \end{aligned}
$$
Here $\sum h^2(L_{ij})=q+r-2$. Surface Riemann–Roch gives $K\cdot L_{ij}\equiv L_{ij}^2\bmod2$ and the reference discriminant is $-\sum L_{ij}^2$. Hence $d_N\equiv v\bmod2$. The Behrend function of a smooth scheme is its dimension sign by [Behrend, §1](https://arxiv.org/pdf/math/0507523). The entire fixed scheme on this fibre is $\mathbf P^{q-1}$, empty for $q=0$. Its Euler characteristic is $q$. This proves the weighted formula with no other fixed component available for cancellation.

## 6. Rank two in more detail

In this case $M=K-D$ and $c_0=0$. For $q>0$ the whole fibre is a Zariski locally trivial affine-space fibration over $\mathbf P^{q-1}$ of relative dimension
$$
 f=h^1(M)+h^0(K)-h^0(M)+h^0(K+M)=q-1+\chi+K\cdot M.
$$
Indeed every bundle is an extension of $\mathcal O$ by $M$. The subline can be recovered in families by evaluation since $h^0(E(-M))=1$ and $H^1(E(-M))=0$. The quotient is a base twist of $\mathcal O$. Trivialize the graded lines locally and normalize a coordinate of the nonzero lower arrow $x$ to one. This removes their scalar ratio. Extensions with identified ends have coordinates in $H^1(M)$ and admit a universal extension there, for instance by lifting a basis to Čech cocycles. The remaining automorphisms fixing the ends are upper shears $u\in H^0(M)$.

Over an affine coordinate chart times the extension space choose a lift of the lower arrow to a field, by the vanishings of §5. Differences of lifts project onto diagonal coordinates in $H^0(K)$ with kernel the upper entries $H^0(K+M)$. The shear translates the first diagonal coordinate by $xu$. Multiplication by $x$ is injective, hence its image is a subbundle locally admitting a complement. Such complements can be chosen on the base projective charts after refinement, independently of the extension coordinate. There is a unique shear putting that diagonal difference in the complement, after which the upper coordinate is free. These normalizations give the asserted local product, including on Artin tests. Thus in the Grothendieck ring of varieties
$$
 [N]=\mathbb L^f[\mathbf P^{q-1}],\qquad
 H_c^a(N,\mathbf Q)\simeq H^{a-2f}(\mathbf P^{q-1},\mathbf Q)(-f).
$$
The cohomology identity follows by compactly supported pushforward, since affine space has one compactly supported cohomology group and complex orientation makes the top local system constant.

For the sign choose $2^a>n$ and $t\equiv1\bmod 2^a$. Koszul and the blowup formula give
$$
 \chi=\sum_{j=0}^{n-2}(-1)^j\binom{n-2}{j}
 \left(\binom{n-jtb}{n}-P\binom{n-1-jt}{n}\right).
$$
Indeed twisting up by $lE_i$ adds the Euler characteristics of $\mathcal O_{\mathbf P^{n-1}}(-z)$ for $1\le z\le l$, giving $-\binom{n-1-l}{n}$ with generalized binomial conventions. Vandermonde gives period $2^a$ modulo two for $\binom{z}{n}$ on all integers. The exceptional terms vanish modulo two. Taking $b\equiv0$ modulo $2^a$ makes $\chi$ even, while taking $b\equiv1$ makes it odd, since only $j=0$ then survives. As $M^2$ is odd, the signs are respectively minus and plus.

There is also a direct virtual check in every rank. In the split chain the weight-zero terms of the trace-free deformation complex come from the trace-free diagonals and the adjacent arrows. The fixed complex is the derived global sections of $\mathcal O^{r-1}\to D\oplus\mathcal O^{r-2}$ in degrees zero and one. Its virtual dimension is $\chi(D)-\chi=-(K-D)\cdot D/2<0$ for $t$ large by $[A,D]>0$. Its virtual class therefore vanishes independently of the cosection argument.

## 7. A determinant test for the virtual count

We prove Theorem B. Fix a connected component of $N^T$ with nonzero field. By the equivariant descent of §5 the sheaf decomposes there into weights
$$
 E_0\longrightarrow E_1\otimes K\longrightarrow\cdots
 \longrightarrow E_{\ell-1}\otimes K^{\ell-1},
$$
where arrows after the first are written with the accumulated twists and $E=\bigoplus E_i$ is the untwisted sheaf. The ranks are locally constant by flatness of the summands. There are no gaps or identically zero intervening arrows by stability, since a decomposition as pairs contradicts simplicity. Let $P$ project onto the last summand, of rank $s_*$, and take a canonical section $\sigma$ cutting out the reduced irreducible divisor $C$.

The deformation of the field by $\sigma(P-s_*/r)$ is a weight-one tangent section along the fixed scheme. This is the trace-free variation used in [Thomas, equations (5.19)–(5.27) and the observation following Theorem 5.23](https://arxiv.org/pdf/1810.00078). To spell out its use without an auxiliary section of $E$, the trace-free deformation complex is the cone, shifted by $-1$, of
$$
 R\operatorname{Hom}(E,E)_0\xrightarrow{[\,\cdot\,,\phi]}
 R\operatorname{Hom}(E,E\otimes K)_0\otimes\mathfrak t
$$
where $\mathfrak t$ is the weight-one character. Its family version is the dual obstruction theory up to the tangent shift, as in Tanaka–Thomas I, §§5–6. Serre duality pairs tangent weight one with obstruction weight zero. On the fixed base the two-term tangent-obstruction complex splits by weights. A weight-one tangent section is in the kernel of its differential, hence dualizes to a map from the weight-zero obstruction cokernel to the structure sheaf. This defines the fixed cosection also over a nonreduced base. The projector is unchanged by shifting all weights.

If the cosection vanishes at a geometric point, the tangent class vanishes there by the perfect pairing. Exactness of the cone sequence gives a commutator identity
$$
 [B,\phi]=\sigma(P-s_*/r)
$$
for an endomorphism $B$. Work first at the generic point, then at the residue field of any codimension-one point off $C$, trivializing $K$ there. Torsion-free sheaves are free at these local rings. A finite chain of vector spaces is a direct sum of intervals (homogeneous Jordan chains for the degree-one nilpotent map). On each interval the diagonal block of the commutator has trace zero. An interval of length $m$ therefore satisfies
$$
 \mathbf{1}_{\text{last vertex belongs to the interval}}=m s_*/r .
$$
Every interval ends at the last vertex and they all have equal length. One meets the first vertex, so all are full length. Thus $\ell\mid r$, all ranks are $s_*=r/\ell$, and all adjacent maps are isomorphisms generically and in codimension one off $C$. This also follows by splitting the graded nilpotent into cyclic modules over the polynomial ring in the field operator.

The determinant of each map extends across the finite nonfree locus by normality. Its divisor is $b_i C$ with $b_i\ge0$. Consequently
$$
 \det E_{i+1}-\det E_i=(b_i-s_*)K,\qquad
 M\in\ell\operatorname{Pic}(S)+\mathbf Z K.
$$
If the condition fails, the cosection is everywhere surjective and [Kiem–Li cosection localization](https://arxiv.org/pdf/1007.3085) gives zero fixed virtual class. If all primes dividing $r$ divide $K\cdot A$, any prime dividing $\ell$ would divide $M\cdot A$, impossible. This proves Theorem B.

For Theorem A the coefficients of $M$ at a marked exceptional divisor and the spare one differ by one, whereas those of $K$ coincide. This violates the condition at $o$ for every $\ell>1$. It continues to do so throughout the connected smooth family: a divisibility relation on integral cohomology transports back along a path to $o$, where saturation of the Picard lattice gives the same relation in the Picard group. Bertini supplies $C$. Every monopole virtual class is therefore zero. On the zero-field locus the fixed theory is the trace-free ordinary sheaf theory with virtual dimension $2rc-(r-1)M^2-(r^2-1)\chi$ by Tanaka–Thomas I, §7.1. For negative dimension its cycle vanishes in Chow. At $c_0$ the discriminant is strictly negative since every $X_i-X_j$ for $i<j$ is ample, and $\chi=1+p_g>0$. This finishes Theorem A.

## 8. The coprimality audit and the original stable-bundle construction

We separate the arithmetic from the geometric input. For this section use D. Ganz, *Complete Evaluation Kernels and Prescribed Moduli of Stable Bundles on Surfaces*, manuscript, Theorems 1.1–1.2 and Chapters 11–15, specifically the ideal-of-lines construction. The required input is that the total degree of the starting hypersurface may be any sufficiently large integer, each successive complete evaluation twist may be any sufficiently large integer after earlier choices, and the same holds for the subsequent cutting degrees. This is the route with a common generator degree plus a freely increasing multiplier degree, bounded-family generation and stability, and successive high restriction degrees. In the moving construction the starting hypersurface moves and the additional cuts can be fixed. The argument below does not require the analogous freedoms for the multiple classes used to model higher lengths.

Write $H\subset\mathbf P^{n+1}$ for the initial smooth hypersurface of degree $D$ and dimension $n\ge5$, $h$ for its hyperplane class. In this section $D$ denotes an integer. For an ideal of a ruling line the data are $r=1$, $c_1=a h=0$ and
$$
 P_0(z)=P_H(z)-(z+1),\quad
 P_H(z)=\binom{z+n+1}{n+1}-\binom{z+n+1-D}{n+1}.
$$
At a complete evaluation step of twist $m$ with no higher cohomology, the next polynomial, rank and coefficient are
$$
 P'(z)=P(m)P_H(z)-P(z+m),\qquad r'=P(m)-r,\qquad a'=-a-mr.
$$

**Controlling the primes.** Fix an auxiliary integer $N_0\ge1$. Choose $D$ sufficiently large and divisible by $((n+1)!)^2 N_0$. Put $Q=D/(n+1)!$. Then every prime of $D$ divides $Q$, and $N_0\mid Q$. The coefficients of $P_H$ are multiples of $Q$: the numerator polynomial difference after multiplying by $(n+1)!$ has coefficients divisible by $D$. Thus after $i$ twists $m_0,\ldots,m_{i-1}$,
$$
 P_i(z)\equiv(-1)^{i+1}(z+1+\sum_{j<i}m_j)\pmod Q
$$
as an identity on integer arguments. Taking each next rank $1\bmod Q$ fixes one residue for $m_i\bmod Q$. This already ensures odd ranks and coprimality with $DN_0$. More generally one may prescribe any unit rank residues modulo $N_0$ by lifting them to units modulo $Q$.

Maintain $\gcd(r,a)=1$ and after the first step $r>2D(n-1)$. Define
$$
 B=2n!r^{n-1}\big(P(-a/r)-r\big).
$$
An integer-valued polynomial of degree $n$ expands integrally in the binomial basis, so $2n!P$ has integral coefficients. Its leading two coefficients by Riemann–Roch and adjunction are
$$
 2Dr,\qquad nD(2a+r(n+2-D)).
$$
The first absorbs the extra denominator in $B$. Terms of degree at most $n-2$ contribute multiples of $r$, whence
$$
 B\in\mathbf Z,\qquad B\equiv 2D(1-n)(-a)^n\pmod r .
$$
This is nonzero modulo $r$ after the first step by the rank bound and invertibility of $a$. At the initial step use $P_0(0)-1=\chi(\mathcal O_H)-2\ne0$ for large $D$.

A prime dividing both $r'$ and $a'$ cannot divide $r$ by induction, or $D$ by the rank choice. Substituting $m\equiv-a/r$ in the integral polynomial $2n!(P(z)-r)$ shows it must divide $B$. This clears coefficients before reduction, including at primes dividing a factorial. For each prime dividing $B$ outside $rD$ avoid the single root of $a+rm$ modulo that prime. These tests are disjoint from the prescribed modulus $Q$. The Chinese remainder theorem supplies arbitrarily large twists. Increase the twist along such a progression for all geometric bounds and the next rank bound. This proves the induction.

The earlier prime-degree choice also works. If $D>n+1$ is prime then $P_H$ vanishes modulo $D$ as a polynomial over the field. Each $P_i$ remains affine of slope $\pm1$ there. Forbid the root of $P_i(m)-r$ modulo $D$, in addition to the possible determinant root. There are at most two exclusions at $D>2$ and at most one at each other relevant prime. The composite-degree choice above provides the extra control of parity without any prime-distribution hypothesis.

**Final cuts.** After fixing the final rank $r$ choose all $n-2$ cutting degrees $d_j$ units modulo $r$, with
$$
 D+\sum_j d_j\equiv n+2\pmod r .
$$
Choose the earlier residues freely. Any residue modulo an odd prime power is a sum of two units: choose the first to avoid zero and the target modulo the prime. Combine by the Chinese remainder theorem for the last two degrees. All choices allow sequential enlargement. On the final surface with polarization $A$,
$$
 A^2=D\prod_j d_j,\quad M=aA,\quad K=(D+\sum_j d_j-n-2)A.
$$
Hence $\gcd(r,M\cdot A)=1$, $r\mid K$ and even $\gcd(r,\Delta)=1$ since $\Delta\equiv M^2\bmod r$. These statements persist under Picard jumps. The large last degree makes $v=\Delta-(r^2-1)\chi(\mathcal O_S)$ arbitrarily negative by the linear versus cubic growth in the companion construction.

**Totals and the remaining question.** By Theorem B all monopole virtual classes vanish for every $c$ at this rank and determinant. Every instanton virtual class vanishes when $v<0$, including the whole interval $c+j$ with $2rj<-v$. No cancellation between nonzero virtual terms is needed.

For the weighted theory let $W$ denote the selected clopen scheme in the moduli of stable underlying sheaves. Over it every field is allowed. With universal bundle $\mathcal E$ and $\pi:S\times W\to W$, the trace-free field space is the dual obstruction cone
$$
 \operatorname{Spec}_W\operatorname{Sym} R^2\pi_*\operatorname{End}_0\mathcal E.
$$
Indeed trace-free simplicity gives a local two-term model in degrees one and two for the relative endomorphism complex. Its degree-two cokernel commutes with pullback. Serre duality identifies fields with maps from that cokernel to the structure sheaf, including on nonreduced tests. Fixing the determinant class adds no local directions since $H^1(\mathcal O_S)=0$. By [Jiang and Thomas, Proposition 5.5](https://arxiv.org/pdf/1408.2541) the ambient Behrend function on the zero section equals $(-1)^v=1$ since $r$ is odd. Thus for $z^q=u$ the selected contribution changes from $q$ nearby to $1$ centrally. Writing $R$ for the weighted integral on the rest of the fixed scheme gives the exact difference
$$
 \mathrm{vw}_{\rm centre}-\mathrm{vw}_{\rm nearby}=1-q+R_{\rm centre}-R_{\rm nearby}.
$$
The virtual cosection does not control $R$. Theorem A rules out a general cancellation principle for weighted counts, but it concerns a different charge and a monopole family. Whether $R_{\rm centre}-R_{\rm nearby}=q-1$ in this particular instanton construction remains open here.

## 9. A total coefficient on the original central surfaces

Keep the **same surface, rank and determinant** as in §8 at the central fibre with $\operatorname{Pic}(S)=\mathbf Z A$. Change the second Chern number. The calculation below is independent of the prescribed component once these data are given.

More generally let $S$ be a smooth complete intersection surface with that Picard group and $K=kA$ for $k$ sufficiently large compared with $r$, divisible by $r$. Let $M=aA$ with $\gcd(r,M\cdot A)=1$. Take $r$ odd, as in §8. There is a unique $1\le i<r$ with $i\equiv-a\bmod r$. Choose integers $x_1>\cdots>x_r$ with
$$
 x_j-x_{j+1}=k-\mathbf{1}_{j=i},\qquad \sum_j x_j=a.
$$
Indeed the sum with $x_r=0$ is $\binom r2 k-i$. Write $c_*=\sum_{p<q} x_p x_q A^2$. Then every $c<c_*$ gives empty moduli and
$$
 \mathrm{VW}_{r,M,c_*}=0,\qquad
 \mathrm{vw}_{r,M,c_*}=h^0(S,A).
$$

Use §3 with scale $s=A^2$, so $[A,A]=1$. The reference lines are now $x_j A$. For $c\le c_*$ the loss from the sequence with all gaps $k$ is bounded by the loss for this reference, namely
$$
 rk\sum_{j=1}^{r-1} w_j b_j-\sum_{p<q} b_{pq}^2
 \le (rk-1)w_i,\qquad b_j=k-(y_j-y_{j+1}).
$$
The lower bound by half the linear part gives $\sum w_j b_j\le2w_i$. Taking $k$ large first rules out repeated slopes. Now the quotients have rank one, so every $b_j$ is an integer. The quadratic term is bounded in terms of $r$ alone. Taking $k$ larger if needed gives $\sum w_j b_j\le w_i$. The determinant gives $\sum j b_j\equiv i\bmod r$.

On residues represented in $[0,r-1]$ put $w(x)=x(r-x)$. For nonzero $x,y$ the difference $w(x)+w(y)-w(x+y\bmod r)$ equals $2xy$ if $x+y\le r$ and $2(r-x)(r-y)$ otherwise. Both are strictly positive. Repeated addition shows the only permitted multiset consists of the single index $i$. The quotient lines are forced, and the length identity gives $c=c_*$ with no point ideals.

Complete intersection surfaces have $H^1(S,lA)=0$ for every integer $l$ by the Koszul resolution. All extensions of the lines split and the resulting bundle is rigid. At fixed points the grading and the adjacent nonzero arrows as in §5 give precisely $\mathbf P H^0(A)$, with the unique nonconstant section in position $i$. Conversely the split chain with these arrows is stable by the terminal-segment argument. At a fixed point the ambient moduli is smooth since the rigid underlying bundle lifts trivially and the field varies in a vector space. The dimension computation in §5 applies with $A$ replacing $D$ at the unique exceptional arrow: $K+L_{pq}$ has no higher cohomology and $h^0(K-L_{pq})$ vanishes for nonadjacent positions. The sign is positive since $r$ is odd. Theorem B gives virtual vanishing and the discriminant is negative. This proves both total formulas.

In §8 the final cutting degree can ensure the required size of $k$. The prescribed stable-bundle class has nonnegative discriminant by Bogomolov, so this boundary calculation genuinely concerns a different coefficient. It exhibits a nonzero total weighted monopole contribution even on the surfaces and with the determinant for which all monopole virtual contributions vanish.

## 10. Scope

The numerical prescription in Theorem A concerns one coefficient in each constructed family. Parameters of the surfaces may depend on the matrix, rank and desired finite range. We do not determine the weighted series beyond that coefficient, or assert a failure of modularity or deformation invariance for the virtual theory. All arguments here are ordinary mathematical proofs for review. No formal verification or priority claim is intended.

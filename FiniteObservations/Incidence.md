# Optimal binary tensor decompositions and Hom incidence on a fixed curve

## 1. The same scheme in three places

Let $X$ be an affine scheme of finite presentation over $\mathbb Z$, specified by polynomial equations. For a tensor with independent matrix slices spanning $W\subset A\otimes B$, write
$$
 Z(W)=\mathbb P(W)\cap\big(\mathbb P(A)\times\mathbb P(B)\big)
$$
for the scheme intersection in Segre coordinates. Projective spaces parametrize lines. In a grouped power the corresponding space is $W^{\otimes a}\subset A^{\otimes a}\otimes B^{\otimes a}$. Put $Z_a=Z(W^{\otimes a})$.

**Theorem 1.** There is an explicit binary tensor $T$ of format $m\times b\times r$ with $r$ independent slices. All but one slice are simple with at most sixteen ones apiece. The remaining slice has three ones and rank two. For every $a\ge1$ the following statements hold.

1. A single affine chart of $Z_a$ is isomorphic over $\mathbb Z$ to $X^a$, the fibre product over $\mathbb Z$. There are no free coordinates in this chart.
2. Over every field $F$, the geometric border rank of the grouped power $T^a$ is $r^a$. Its ordinary rank equals $r^a$ exactly when $X(F)$ is nonempty. In the negative case the rank at $a=1$ is $r+1$, and at every $a$ it is at least
   $$
   r^a+\left\lceil b^{a-1}/m\right\rceil .
   $$
   One can choose the padding so this additive gap is at least $(r^a)^{1-\epsilon}$ whenever $0<\epsilon<1$ and $a\ge4/\epsilon$. The asymptotic rank of $T$ is $r$ in either case.
3. The scheme of ordered decompositions attaining the flattening bound, modulo rescaling the three factors of each term with product one, has an open cover by schemes each admitting $X^a$ as a retract. For $a=1$ over $\mathbb C$ one can do better. An open subscheme is $X_{\mathbb C}\times\Omega$ for a nonempty smooth $\Omega$, an open subset of affine space.
4. Fix **any** smooth connected projective complex curve $C$ of genus $g\ge2$ and a line bundle $L$ of degree one. For each $a$ there are a stable source $G$ with determinant $L$ and two ranks $p>q$ such that the two entire determinantal loci
   $$
   \{E\in SU_C(p,L)\mid\operatorname{Hom}(G,E)\ne0\},
   \qquad
   \{F\in SU_C(q,L)\mid\operatorname{Hom}(G,F)\ne0\}
   $$
   are projective spaces of dimensions $m^a-1,b^a-1$. On their product the determinantal condition $\operatorname{Hom}(E,F)\ne0$ cuts out **exactly** $(Z_a)_{\mathbb C}$. Every indicated nonzero map is a surjection unique up to scalar. The rank of $G$ is polynomially bounded in $m^a+b^a$.

Thus even the two parameter spaces on which one tests Hom are smooth. The singularities occur in their incidence. The construction varies ranks and the source, while keeping the curve and determinant fixed.

**Two consequences.** Take $X=\operatorname{Spec}\mathbb Z[t]/(t^d)$, $d\ge2$. Over $\mathbb C$ the incidence chart has nilpotent ideal of index exactly $a(d-1)+1$. In fact $(t_1+\cdots+t_a)^{a(d-1)}$ is a nonzero multiple of $\prod t_i^{d-1}$. Each decomposition chart of assertion 3 contains a function of this same nilpotency order by pullback along the retraction. This growth takes place with ordinary rank **equal** to border rank at every power.

Conversely take $X=\operatorname{Spec}\mathbb Z[t]/(t^2+1)$. The very same binary slices have the stated additive gap over $\mathbb R$ and attain the flattening bound over $\mathbb C$. The complex Hom model sees the complex scheme. No real descent of the bundles is needed or asserted.

Tensor rank reductions have a long history, including [Shitov's reduction over arbitrary fields](https://arxiv.org/abs/1611.01559). For universality via quiver Grassmannians see [Reineke](https://arxiv.org/abs/1204.5730) and [Hille](https://arxiv.org/abs/1505.06008). We give the constructions below to track the chart, products, tangent directions and scheme structures simultaneously.

## 2. A binary presentation with an exact chart

Use an arithmetic circuit presentation of $X$. Intermediate gates have unique outputs, so their graph preserves the solution functor over all rings. Use one variable $v$ for the unit, additions, subtractions, products and zero tests, building integers by doubling and addition. Give each use of a wire its own variable tied by consecutive equalities along the wire, also including its defining occurrence in that chain. In particular no product repeats an input variable and no two products use the same pair. Each variable has at most three linear occurrences including its defining equation and the two possible chain neighbours. This preprocessing is polynomial in the circuit size.

In place of $v=1$ impose
$$
 v-1+zw=0,\qquad w=0,\qquad zv=0 .
$$
These equations force $v=1$ and $w=z=0$ over every ring. The last equation removes a free direction without spoiling the degeneration below. Add one more variable $\rho$ with equation $\rho=0$. Write $I$ for the $n$ variables including the added ones together with a separate homogenizing index $u$.

Use bilinear forms $B_h(x,y)$ on two copies of the ordinary coordinates $I$.

* For every variable $i$ impose $x_i y_u-x_u y_i=0$.
* Translate each gate equation into a form by writing products as $x_i y_j$, constants as multiples of $x_u y_u$, and linear occurrences as $x_i y_u$ or $x_u y_i$, at most twice each way per variable. In particular use $x_z y_w$ and $x_z y_v$ for the two new products, and $x_\rho y_u$ for the zero test on $\rho$.
* Add the monomials $x_i y_\rho$ and $x_\rho y_i$ for every variable $i$, listing the diagonal only once. They are redundant on the desired chart. They ensure smooth points in the complementary hyperplane.

Each ordered monomial has coefficients $\pm1$ where present and occurs in at most three forms. Denote the number of forms by $\ell$. Adjoin index $0$ and two indices $h+,h-$ per form, called slack indices. Set $m=2+n+2\ell$. Write $B_h[M]$ for the linear evaluation on a matrix in the ordinary coordinates. Define $W$ first with $b=m$ by
$$
 \tau=M_{00},\qquad M_{u0}=M_{0u}=\tau,\qquad
 M_{s0}=M_{0s}=0\ \ (s\text{ slack}),\qquad
 M_{h+,h+}-M_{h-,h-}=B_h[M]. \tag{1}
$$
Optional padding adds $P\ge0$ columns with only row zero allowed. Now $b=m+P$. Write $E_{ij}$ for matrix units.

A basis of $\ker(\tau|_W)$ consists of the following simple matrices.

* Use $E_{i0},E_{0i}$ for each variable $i$, and $E_{0j}$ for each added column.
* Use all units on nonzero original indices having at least one slack index, except the slack diagonal.
* For each $h$ use the outer square of $e_{h+}+e_{h-}$.
* For $i,j\in I$ let $S_{ij}$ contain $h+$ for each positive occurrence of $x_i y_j$ and $h-$ for each negative occurrence. Use
  $$
   \left(e_i+\sum_{s\in S_{ij}} e_s\right)
   \left(e_j+\sum_{s\in S_{ij}} e_s\right)^t.
  $$

Indeed eliminate the ordinary block first, then the equal residual diagonals in each slack pair, then the free units. Adjoining $D=E_{00}+E_{u0}+E_{0u}$ gives a basis of $W$. This elimination is split over the integers. These are the slices of $T$, with
$$
 r=r_0+P,\qquad r_0=1+2n+(m-1)^2-\ell .
$$
The support bound follows from $|S_{ij}|\le3$. Both outer modes have full support, as the displayed units and the rows and columns of $D$ already show.

Normalize a projective matrix on the pivot chart to $\tau=1$. The minors through this pivot give $M_{ij}=M_{i0}M_{0j}$, so write $M=xy^t$ with $x_0=y_0=1$. Equations (1) set both unit coordinates to one and all slack coordinates to zero. The $u$ row kills added columns. The ties equate the two copies of every variable and the remaining forms impose exactly the circuit. This proves the claimed isomorphism for $a=1$ on arbitrary ring tests.

## 3. Rigidity in the grouped power

Normalize the pivot with every index zero. A matrix in this chart of $Z_a$ has form $fg^t$ with both zero multi-index entries one. Restrict to slot $j$ with all other indices zero. This gives a point $x^{(j)}(y^{(j)})^t$ of the single chart since any slice with all other row and column indices fixed belongs to $W$.

Keep the other column indices zero, but fix the other row indices arbitrarily. In slot $j$ write the resulting matrix as $h(y^{(j)})^t$. The equations give $h_u=h_0$ and $h_s=0$ on slack indices. Each tie now reads $h_i=h_u y_i^{(j)}$ since the slack diagonal vanishes. Hence $h=h_0 x^{(j)}$ even when $h_0$ is a zero divisor. The reverse argument with the other row indices zero also kills the added columns via the $u$ row. Repeating over the slots gives
$$
 f=\bigotimes_j x^{(j)},\qquad g=\bigotimes_j y^{(j)} .
$$
Taking products gives the inverse map. This proves the chart identity $Z_a^\circ\simeq X^a$ as schemes. It excludes entangled witnesses on this chart without any assertion about the boundary.

## 4. Optimal decompositions and their local geometry

Write $N=r^a$. A decomposition of length $N$ must give a basis of the slice space by simple matrices because the flattening has rank $N$. Conversely a simple basis determines the third factors uniquely by expanding the given slices. Over any base the same calculation holds locally, since the flattening is split of rank $N$ and a square matrix invertible on all fibres is invertible. Thus the scaled quotient described in Theorem 1 is the open locus in $Z_a^N$ of ordered lines forming a basis. Before dividing out scalings one has locally two additional invertible scalar parameters per term.

Some basis line must have nonzero pivot. The open with a specified such line projects to $X^a$. To split this projection, take the normalized witnesses in the individual slots, replace $D$ by each witness in its respective basis from §2 and take the tensor product of these ordered bases. Put their all-witness line in the specified position. These are regular operations on all of $X^a$. This proves the retraction, as well as the ordinary rank criterion over every field.

Here is the stronger product statement for $a=1$. We show that the hyperplane $\tau=0$ in $W_{\mathbb C}$ has a basis of lines through smooth points of $Z_1$ lying in opens where $\tau$ vanishes scheme-theoretically. We work in the Segre factors $x,y$.

* On $x_u=y_u=1$ with $1-x_0,1-y_0$ invertible, (1) forces $x_0=y_0=0$ and all added column coordinates zero. Require also $x_{h+}\ne0$ for every $h$. The diagonal conditions then solve for the $y_{h+}$ independently. This open is an open subset of affine space. Its closure contains all points with $x_0=y_0=0$ and no added columns. To see density, fix the ordinary coordinates first. Each equation $ac-bd=c_h$ in four slack coordinates defines an irreducible hypersurface, since the polynomial is primitive linear in $c$ over $\mathbb C[a,b,d]$. The part $a\ne0$ is dense in each such fibre. On that part $x_u,y_u$ can vary freely while the solved coordinates adjust. This argument on the affine cones descends to nonzero projective factors. In particular the span contains all the basis lines from §2 with both indices supported away from zero.
* Take $x_0=y_\rho=1$ and $x_u\ne1$. Then $y_0=y_u=y_s=0$ for all slack indices. The tie for $\rho$ forces $x_u=0$ and the guard monomials force every variable entry of $x$ to vanish. For padded matrices require one chosen $x_s\ne0$ to kill the extra columns. The remaining slack entries of $x$ and variable entries of $y$ are free subject to these normalizations and opens. By density the span contains all $E_{0i}$ for variables $i$.
* Take $y_0=x_\rho=1$ and $y_u\ne1$. Interchanging the original factors in the preceding argument gives $x_0=x_u=x_s=0$, $y_u=0$ and all variable entries of $y$ zero. The $x_\rho$ row kills added columns. The remaining coordinates are free and the span contains the $E_{i0}$ for variables $i$.
* For padding, take $x_0=y_j=1$ for one added column $j$. Then $x$ vanishes off zero and $y_0=y_u=y_s=0$. The other entries of $y$ are free, giving the extra basis directions.

Select $r-1$ independent points from these opens. In the corresponding product of opens independence defines a nonempty open $\Omega$ in affine space. With a first line on the pivot chart and the remaining ones in $\Omega$, independence of all $r$ is automatic. This gives the actual open product $X_{\mathbb C}\times\Omega$. In particular every complex affine singularity of finite type defined over the integers occurs up to smooth factors at an optimal decomposition, including its scheme structure.

## 5. Lower bounds and degeneration

The rank of a tensor over a field equals the fewest simple matrices whose span contains its slice space, by expansion in the third mode. This gives rank at most $r+1$ by splitting $D$. Suppose $X(F)$ is empty. At power $a$, take $N+k$ independent simple matrices spanning a space containing $W\otimes V$, where $V=W^{\otimes(a-1)}$. Choose $k$ of them forming a basis modulo $W\otimes V$. For $a=1$ interpret $V=F$.

If $km<b^{a-1}$, a nonzero functional on the column factor of $V$ annihilates every component in the first $m$ column positions of the grouped column vectors of those $k$ matrices. There are at most $km$ such components. By full column support of $V$ a functional on its row factor can be chosen so the pair contracts $V$ nontrivially. Contract and discard the added columns of the first slot. This kills the $k$ representatives and sends $W\otimes V$ onto the original unpadded space. Thus the whole span maps **onto that same space**, spanned by images of simple matrices, each simple or zero. This contradicts emptiness of the unpadded pivot chart over $F$. The claimed lower bound follows.

For instance take $P=(2r_0)^L$ with integer $L\ge4/\epsilon$. Then $r\le2P$, $m\le r_0$, and $r_0\ge2$. Consequently $b\ge r^{1-\epsilon/2}$, since $r^{\epsilon/2}\ge2$, and $m\le r$. Hence $b^{a-1}/m\ge r^{(1-\epsilon)a}$ when $a\ge4/\epsilon$.

For the opposite asymptotic estimate put
$$
 Y(s)=e_z+s(e_0+e_u)+s^2 e_w,\qquad
 Y(s)Y(s)^t=\sum_{j=0}^4 s^j H_j ,
$$
extending the column vector on the right by zeros for padding. Then $H_0,H_1,H_2-D$ lie in $\ker(\tau|_W)$. Indeed the unit equation cancels $-s^2+s^2$, the zero test on $w$ starts at degree three, and the extra equation $zv=0$ and all guards vanish identically. Other gates have no nonzero constant and use none of $z,w$. Scale the simple slices by $s^2$ and replace $D$ by
$$
 Y(s)Y(s)^t-H_0-sH_1-s^2(H_2-D)
   =s^2(D+sH_3+s^2 H_4).
$$
This gives $r$ simple polynomial terms by absorbing the three corrections into the third factors of the fixed simple slices. Division by $s^2$ gives a degeneration to $T$, and products give border rank at most $N$, with the flattening giving equality. Extracting the coefficient of $s^{2a}$ from the product before division gives
$$
 N\le R_F(T^a)\le \binom{2a+2}{2}N
$$
by distributing the degree across three factors, even over finite fields. Taking $a$th roots proves the asymptotic assertion.

## 6. Compressing a bilinear incidence into two operators

We prove the geometric assertion for **any** bilinear incidence $f_1(x,y)=\cdots=f_h(x,y)=0$ in $\mathbb P(A)\times\mathbb P(B)$ over $\mathbb C$. For the application take $A,B$ of dimensions $m^a,b^a$ and a basis of the annihilator of $W^{\otimes a}$ as equations, so $h\le\dim A\dim B$. Assume $h\ge1$, adding a zero equation if necessary.

Use a quiver representation with vertices $A,B^\vee$, private copies $A',B'$ of these respective spaces, and one middle vertex
$$
 M=A\oplus(B^\vee)^{\oplus h}.
$$
Prescribe two ranks at each vertex, for a smaller and a larger subrepresentation. They are $(1,\dim A)$ at $A$, $(0,\dim B-1)$ at $B^\vee$, $(0,\mathrm{full})$ at the private copies and $(1,\dim M-h)$ at $M$. Add two isolated one-dimensional vertices with ranks $(0,1)$ and $(0,0)$.

Use the projections $M\to A$ and $M\to B'$ from each respective summand. Use also the $h$ inclusions $B^\vee\to M$ and the arrow
$$
 A'\to M,\qquad u\longmapsto (u,-f_1(u,-),\ldots,-f_h(u,-)).
$$
For the smaller choice the middle line is forced to be $x\oplus0$ by the projections, where $x$ is the line at $A$. For the larger choice the middle subspace is forced by the incoming maps to be the displayed graph plus $h$ independent copies of $y^\perp$, the hyperplane at $B^\vee$. This sum is a summand of precisely the prescribed rank. Thus the two parameter schemes are the two projective spaces, and inclusion is the given bilinear incidence on arbitrary tests, since two nested subbundles of equal rank coincide.

Order the seven vertices. With $n_v$ their dimensions choose
$$
 w_v=1+h+\sum_{u<v} n_u w_u
$$
and take $V$ the direct sum of $w_v$ copies of the space at each vertex. Give each copy a distinct scalar for a diagonal operator $D'$. A second operator $H$ cycles the copies within each vertex by identities. Its off-diagonal blocks also send each arrow from a different copy of its source into the first copy of its target. There are at most $h+1$ outgoing arrows per source. Polynomial projectors in $D'$ split each common invariant subbundle by copies. Projecting $H$ onto individual copies forces equality around each cycle and imposes precisely the arrows. The total rank determines all vertex ranks by the strict weight inequalities, locally on every test. We obtain ranks $0<i<j<n=\dim V$ specifying the two schemes of invariant subspaces, and flags give the original incidence. Because the number of vertices is constant, $n$ is polynomially bounded in $\dim A+\dim B+h$.

## 7. From common invariant subspaces to stable quotients

Fix $C,L$ as in the theorem. Put $s=n+4$. Choose a stable bundle $B_0$ of rank $s$, degree zero and trivial determinant. For example apply [Narasimhan–Seshadri](https://pmc.ncbi.nlm.nih.gov/articles/PMC300260/) to a representation of the surface group through its free quotient on two generators, acting by a diagonal unitary with distinct entries and a cyclic permutation, both normalized to determinant one. This representation is irreducible. Both Hom directions between $B_0$ and $\mathcal O_C$ vanish. By Riemann–Roch take three independent $\eta_0,\eta_1,\eta_2\in H^1(B_0)$ and form
$$
 0\to B_0\otimes V\to U\to\mathcal O_C\otimes V\to0,\qquad
 [U]=\eta_0 I+\eta_1 D'+\eta_2 H .
$$
The bundle $U$ is semistable of degree zero, rank $u=(s+1)n$.

**The degree-zero kernels.** For $d=i,j$ consider the Quot scheme with kernel of rank $k=(s+1)d$ and degree zero in $U$. On closed fibres the kernels are saturated by semistability. Their intersection with the left term and image in the right term have degree zero since each has degree at most zero. They must be $B_0\otimes P$ and $\mathcal O_C\otimes W'$ respectively, since subobjects of a sum of copies of a simple object in the slope-zero semistable category are of that form. Now
$$
 s\dim P+\dim W'=(s+1)d
$$
forces both dimensions to be $d$ since $s>n$. Restrict the extension to $W'$ and push out modulo $P$. Its splitting is required for a kernel to exist. By independence of the $\eta$ classes this means $W'=P$ invariant under both operators. The splitting is unique by $H^0(B_0)=0$.

This gives a morphism from the invariant subspace scheme to Quot by restricting a cocycle with the displayed matrix coefficients. To check all infinitesimal directions, let $K\subset U_R$ be a kernel on a local Artin complex base $R$ with residue field $\mathbb C$, with flat quotient $Q$. Kernel and quotient are bundles by the fibre calculation and flatness. On the closed fibre
$$
 \operatorname{Hom}(B_0,U)\longrightarrow\operatorname{Hom}(B_0,Q_0)
$$
is $V\to V/P_0$ by the two-step filtration. The relative maps from $B_0$ into $K$ form a direct summand $P\subset V_R$ of rank $d$. Indeed over each small extension lift a map into the previous kernel first to $U_R$. Its error in $Q$ is a map to $Q_0$ with coefficients in the small ideal, so subtract a lift by the displayed surjection. The kernel of reduction consists of $P_0$ tensored with the small ideal. Induction therefore lifts a residue basis to generators, independent and split by a unit minor.

After removing the evaluation subbundle $B_0\otimes P$ from $K$, projection to $d$ suitable coordinates of $\mathcal O_C\otimes V_R$ is an isomorphism on the closed fibre and hence throughout. All remaining coordinates are constants over $R$, giving a summand $W'\subset V_R$. The same extension calculation now forces $W'=P$ invariant and recovers $K$ uniquely. This proves isomorphism on completed local rings. The comparison is projective and quasi-finite, hence finite, and therefore an isomorphism by faithful flatness of completion at closed points. Inclusions correspond in both directions by projection and restriction of the cocycle. The kernels have determinant trivial up to pullback from the base.

**Making the source stable.** Put $b_0=u+3$. Choose a general stable bundle $J$ of rank $b_0$ and degree one. For $1\le t\le u$, the generic Hirschowitz bound, recalled by [Mata-Gutiérrez and Neumann, equation (1.3)](https://arxiv.org/pdf/1602.05267#page=4), gives
$$
 t-b_0\max_{\operatorname{rk}S=t}\deg S\ge t(b_0-t)(g-1)>t .
$$
Thus $J$ has no such subbundle of nonnegative degree. Tensor by a degree-zero line bundle to arrange $\det J=L$ using divisibility of the Jacobian. In particular every map into $J$ from a semistable degree-zero bundle of rank at most $u$ vanishes, by considering the saturated image.

The identity coefficient of $[U]$ gives $\operatorname{Hom}(U,B_0)=0$ by the connecting map, and $\operatorname{Hom}(U,\mathcal O_C)=V^\vee$. Choose
$$
 0\to U\to G\to J\to0
$$
such that pushout injects $V^\vee$ into $\operatorname{Ext}^1(J,\mathcal O_C)$. This is possible since that space has dimension $b_0(g-1)+1$ and $\operatorname{Ext}^1(J,U)\to\operatorname{Ext}^1(J,\mathcal O_C\otimes V)$ is onto by vanishing of $\operatorname{Ext}^2$.

A smaller-rank subsheaf of $G$ of positive degree would map onto $J$ since proper subsheaves of $J$ have degree at most zero. Its intersection with $U$ would have degree zero, giving a proper subbundle $S$ such that the pushout to $U/S$ splits. A simple quotient of $U/S$ in the semistable slope-zero category is $B_0$ or $\mathcal O_C$. The former is impossible and the latter contradicts the pushout injection. Hence $G$ is stable.

Any rank-$k$ degree-zero kernel in $G$ is contained in $U$, since its intersection with $U$ has degree at most zero and its image in $J$ would have rank at most $u$. The containment persists over small extensions since any error in projection lies in Hom from the residue kernel to $J$ tensored with the small ideal. This Hom vanishes by the rank exclusion. The closed inclusion of the corresponding Quot schemes is therefore an isomorphism by completion. The quotients $E=G/K$ have determinant $L$ and are bundles by saturation. They are stable because a smaller-rank positive-degree subsheaf lifts to such a subsheaf of $G$.

**The determinantal schemes.** Take $p=2u+3-(s+1)i$ and $q=2u+3-(s+1)j$. This gives the asserted polynomial bound. For any stable degree-one target of either rank a nonzero map from $G$ surjects, by stability of source and target and comparison of degrees. For an actual quotient $E$, composition into $J$ injects $\operatorname{Hom}(G,E)$ into $\operatorname{Hom}(G,J)$ since $U/K$ is semistable of degree zero. The latter Hom is one-dimensional by simplicity of $J$ and $\operatorname{Hom}(U,J)=0$.

Degree-one fixed-determinant moduli are smooth projective with universal bundles by coprimality, as in the setting of [Lange and Newstead](https://arxiv.org/abs/math/0411573). Locally compute relative Hom by a two-term complex of bundles, compatible with base change, using a sufficiently positive divisor on the curve to kill first cohomology after twisting. Failure of injectivity of the differential is defined by maximal minors. Where fibre Hom has dimension one, cancelling an invertible minor leaves a single column, whose entries generate the ideal. Thus vanishing is equivalent on arbitrary tests to having locally a map nonzero in every fibre. The Hom line supplies the canonical quotient by evaluation after a base line twist. Conversely an actual quotient supplies such a map and a family with the specified determinant up to a base twist. These operations invert each other and identify both entire loci with the Quot schemes.

Finally precomposing a map $E\to F$ with the first quotient embeds Hom into the line generated by the second quotient. The column test applies again. A fibrewise nonzero map exists locally exactly when the first kernel is contained in the second, because its composite is a unit multiple of the second quotient. Thus the determinantal incidence agrees scheme-theoretically with the flag condition of §6. This proves Theorem 1.

## 8. A hardness test with all numerical ranks supplied

**Corollary 2.** Given a Boolean circuit on $k$ input bits with $c$ satisfying assignments, the construction can be arranged so that the ordinary rank, border rank and asymptotic rank of every power are all $r^a$ over every field, with a simple basis supplied. Yet the complex pivot chart has $(1+c)^a$ geometric points, length $(1+2c)^a$ and nilradical of index $a+1$ if $c>0$. It is a reduced point if $c=0$.

**Proof.** Compile the circuit using Boolean coordinates for inputs, AND by multiplication and NOT by subtraction from one. Add a Boolean selector $l$. When $l=0$ force all inputs to zero by $(1-l)x_i=0$. Require $l(1-o)=0$ for output $o$. Add $t^2=0$ and $(1-l)t=0$. The equations $x^2=x$ split into disjoint zero and one branches over $\mathbb Z$ by the Chinese remainder theorem. Gates are graphs with unique outputs. Thus $X$ is a disjoint union of a known section $\operatorname{Spec}\mathbb Z$ and $c$ copies of $\operatorname{Spec}\mathbb Z[t]/(t^2)$. Use the known section in every basis replacement. The formulas follow by products. On a component with $j$ active selectors the coordinate algebra has basis the squarefree monomials in $j$ variables, and the product of all $j$ generates the highest nonzero power of the nilradical. This proves the corollary.

In particular, detecting nonreducedness **on the specified pivot chart** is NP-hard in the binary tensor description, even given an optimal decomposition. At one copy the same test applies to the open of actual optimal decompositions in §4 using the union of all its smooth boundary patches for the other lines. Indeed this open is the product of $X_{\mathbb C}$ with a nonempty smooth parameter space independent of the selected pivot witness. For each fixed power the complex Hom chart realizes the same finite length. The rank bound for the source does not by itself provide an algorithm for producing equations for the bundles. The computational statement uses the tensor description.


## 9. Scope and finite checks

The open chart condition matters. Boundary lines can exist even when there is no optimal decomposition over the field. The construction does not turn a difficulty of ordinary rank into a hardness claim for border rank. Here the latter is supplied by the flattening and a polynomial degeneration. The geometric statement concerns a locus in a product of smooth moduli spaces and makes no singularity claim about the ambient spaces.

The accompanying Python script checks a binary example over the integers, its degeneration, residue and infinitesimal witnesses, and the compressed middle vertex over small finite fields. These finite checks supplement the proofs.

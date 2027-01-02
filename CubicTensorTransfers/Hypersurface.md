# Higher intersections and coherent sheaves on one smooth cubic

A system of pairwise incidences can represent a relation of several variables by adding another variable for its graph. Here we use the original tuple of planes directly. Its common intersection records an arbitrary matrix of multilinear forms. This works independently on **every subset** of the tuple. In a second construction one extra plane reads arbitrary coherent sheaves on the same products, including torsion on nonreduced bases.

Throughout, dimensions of planes are vector dimensions, $\mathbb P(V)$ parametrizes lines, and the tautological plane is a subbundle. A common intersection of planes is tested scheme-theoretically by the minors of the map from the ambient space to the direct sum of the quotients by those planes.

## 1. The simultaneous theorem

Let $K$ be any infinite field. For a finite nonempty label set $D$ choose projective $K$-schemes $S_i$. Put $S_J=\prod_{i\in J}S_i$. Supply both of the following lists independently.

* For every $J\subseteq D$ of size at least two choose a closed subscheme $R_J\subseteq S_J$.
* For every nonempty $J\subseteq D$ choose a coherent sheaf $\mathcal F_J$ on $S_J$.

For all sufficiently large $r$ there is a smooth cubic hypersurface $X\subset\mathbb P(Z)$ with $\dim Z=ar+b$ for fixed integers $a\ge3,b$ such that the following hold.

1. Its entire Fano scheme of $(r-1)$-planes is $\coprod_i S_i\amalg\operatorname{Spec} K$. There are no larger planes. Denote the plane of the extra point by $P$ and the other tautological planes by $M_i$.
2. For integers $c_J\ge0$ given by the construction, the locus
   $$
   \dim\bigcap_{i\in J}M_i\ \ge c_J+1
   $$
   is exactly $R_J$ with its given scheme structure. Marking a common subspace of dimension $c_J+1$ gives the same scheme. On geometric points the dimension takes only the values $c_J,c_J+1$. There are no compatibility requirements between $R_J$ and $R_{J'}$ even for $J\subset J'$.
3. On any test scheme $T\to S_J$ form the sheaves of linear relations
   $$
   C_I(T)=P_T\cap\sum_{i\in I} M_{i,T}\quad(I\subseteq J),\qquad
   H_J(T)=C_J(T)\big/\sum_{I\subsetneq J} C_I(T).
   \tag{1}
   $$
   All images and intersections are taken **after** passage to $T$, inside $Z_T$. The functor $T\mapsto\Gamma(T,H_J(T))$ is represented over $S_J$ by
   $$
   \underline{\operatorname{Spec}}_{S_J}\operatorname{Sym}\big(\mathcal F_J\otimes L_J^{m_J}\big)
   $$
   where $L_J$ is the product polarization from chosen initial embeddings and $m_J$ a known integer. The conormal sheaf of its zero section recovers the indicated twist, hence $\mathcal F_J$ on untwisting. In particular the observation recovers more than pointwise fibre dimensions.
4. There is a constant $C$ independent of $r$ such that, simultaneously for
   $$
   r/2+\sqrt{(\dim Z-r)/2}+C\le d\le r ,
   $$
   the full Fano scheme of $(d-1)$-planes is the relative Grassmannian of $d$-spaces in the universal largest plane. Flags in this range have the corresponding relative flag schemes.

The statements commute with arbitrary base change, using the functor convention in (1). No flatness of the prescribed sheaves is required. We identify the labelled families as part of the construction. No claim about a canonical labelling of an abstract cubic is needed.

More generally, given quadratically presented embeddings $S_i\subseteq\mathbb P(V_i)$, we can use as the first list arbitrary multilinear matrices
$$
 \Phi_J:A_J\otimes\bigotimes_{i\in J}V_i\longrightarrow B_J.
$$
Writing $\ell_i$ for the tautological line and $\ell_J=\bigotimes_{i\in J}\ell_i$, the common dimension is $c_J$ plus the nullity of $\Phi_J$ on $A_J\otimes\ell_J$. **All** determinantal ideals are retained with this shift. The second list in matrix form consists of independent maps $\Psi_J$ of the same type with their own coefficient spaces. Simultaneous passage from sheaves and closed subschemes to these matrices uses suitable embeddings as described below.

The geometric starting point is [Arbitrary incidence relations, §§2–6](../OrbitsAndIncidence/Schemes.md), which proves the pairwise version with tautological bundles made of identical line summands. Higher intersections will need additional constant summands. We give the needed change in the hypersurface argument in §5.

## 2. Common intersections at arbitrary arity

Use a separate summand of $Z$ for each matrix. For the first list, abbreviate $T_J=A_J\otimes\bigotimes_{i\in J}V_i$. In the summand for $J$ use coordinates
$$
 (x,(b_i)_{i\in J})\in T_J\oplus B_J^J,\qquad
 \sum_{i\in J} b_i=\Phi_J(x).
 \tag{2}
$$
This is a fixed vector space cut out by a linear equation. For $i\in J$ the $i$th plane uses the subspace
$$
 x\in A_J\otimes\ell_i\otimes\bigotimes_{h\in J\setminus\{i\}}V_h,\qquad b_i=0.
$$
All other families, including the extra plane, use zero here. For each $i$ one may solve (2) for any $b_j$ with $j\ne i$. Thus its subspace is the sum of copies of $\ell_i$ and a fixed vector space of dimension $(|J|-2)\dim B_J$. The identification comes from an ambient linear splitting independent of $\ell_i$.

Consider the intersection on labels $I$, $|I|\ge2$. A block contributes zero unless $I\subseteq J$. When $I\subsetneq J$, one still has a free index in $J\setminus I$ for solving (2). The contribution is then a bundle of rank
$$
 c_{I,J}=(\dim A_J)\prod_{h\in J\setminus I}\dim V_h+
             (|J|-|I|-1)\dim B_J .
$$
When $I=J$ the contribution is precisely the kernel of the matrix on $A_I\otimes\ell_I$. Hence the baseline is $c_I=\sum_{J\supsetneq I}c_{I,J}$.

This calculation is valid as a statement of ideals. Locally split every $V_i$ into the selected line and a complement. In the quotient tests defining the intersection, the forbidden tensor components are coordinate equations, repeated if necessary. The remaining equations set the indicated $b_i$ to zero. Equivalently one may start in the larger space before (2), adding (2) as equations. This only adds unit pivots, since (2) is split surjective. Eliminate all forbidden coordinates. For a strict superset use one of the remaining $b_i$ as a pivot for (2). For equality the residual matrix is the prescribed multilinear matrix. Thus, apart from unit pivots and zero rows, the only other columns are the $c_I$ free columns. Threshold $c_I+k$ gives precisely the minors for nullity at least $k$ of the prescribed matrix, including over nonreduced rings.

For $A_I=K$, marking a subbundle of dimension $c_I+1$ in the intersection forces it into the entire bundle of free and remaining columns, of rank $c_I+1$. It must equal this bundle since it is a subbundle of the ambient space of that same rank on the surviving coordinates. This is possible exactly on the zero scheme of the matrix, proving the marked assertion by the functor of points.

## 3. Relations with one extra plane

Write the second list as
$$
 \Psi_J:T'_J=A'_J\otimes\bigotimes_{i\in J}V_i\longrightarrow B'_J .
$$
Use another independent ambient summand for each nonempty $J$,
$$
 \left(\bigoplus_{i\in J}T'_J\right)\oplus B'_J .
$$
Family $i\in J$ uses only its own copy of $T'_J$, restricting its $V_i$ factor to $\ell_i$. Other data families use zero. The extra plane $P$ uses
$$
 \{((x)_{i\in J},\Psi_J(x)):x\in T'_J\}.
$$
This adds nothing to any intersection of two or more distinct data families.

The extra plane meets a sum over labels $I$ in this block only through $x=0$ if any label of $J$ is absent. If $J\subseteq I$ the intersection identifies with the kernel of $\Psi_J$ restricted to $A'_J\otimes\ell_J$. Thus $C_I$ splits as a sum over $J\subseteq I$ and the inclusion maps are the obvious inclusions of summands. The first list contributes zero here. In particular (1), formed without access to any splitting, is naturally the kernel of the requested matrix on the test scheme. The same conclusion holds with private summands added to each family.

Set
$$
 \mathcal E_J=\operatorname{coker}\left((B'_J)^\vee\otimes\mathcal O
 \xrightarrow{\Psi_J^\vee}(A'_J)^\vee\otimes\ell_J^\vee\right).
$$
Since cokernels commute with pullback, the kernel just obtained on $T$ is $\mathcal Hom_T(\mathcal E_{J,T},\mathcal O_T)$. Its sections are represented by the [relative spectrum of the symmetric algebra](https://stacks.math.columbia.edu/tag/01M1). Modulo the square of the augmentation ideal only degree one remains, so the conormal is $\mathcal E_J$. This avoids any claim that the kernel itself commutes with base change. For example multiplication by a nonzero local equation on a smooth curve has zero kernel there, whereas testing at its zeroes sees the torsion cokernel.

## 4. Choosing presentations

Start with any embeddings into projective spaces and the resulting product polarizations $L_J$. Choose $s_J$ so that $\mathcal F_J(s_J)$ is globally generated, and present it by a finite free sheaf. For all sufficiently large common $D$ its relation sheaf twisted by $D$ is globally generated. Thus there is a presentation
$$
 \mathcal O(-D)^{b_J}\longrightarrow\mathcal O^{a_J}
       \longrightarrow\mathcal F_J(s_J)\longrightarrow0
$$
on $S_J$, using twists by $L_J$. The matrix entries lift to the ambient product by Serre vanishing for its ideal sheaf. Also the ideals of all $R_J$ in the ambient products are generated as sheaves by equations of multidegree $(D,\ldots,D)$. Here we use [ample generation](https://stacks.math.columbia.edu/tag/01PR) and [ample vanishing](https://stacks.math.columbia.edu/tag/01XO) on projective schemes.

After $D$-uple Veronese embeddings the lifted equations are multilinear forms. Collect those cutting out $R_J$ as the rows of $\Phi_J$ with a single input column. Transpose the presenting matrix to give $\Psi_J$. Then $\mathcal E_J=\mathcal F_J(s_J+D)$. The $S_i$ themselves are cut out by quadrics after increasing $D$ if necessary. Indeed their ambient equations become linear on the Veronese image by the same generation argument. Multiply by the homogeneous coordinates to use quadrics, and the Veronese ideal is generated by quadratic exchanges of factors between monomials. One may add coordinates set equal to zero so that $\dim V_i\ge3$.

## 5. Smooth cubic with constant summands

Add a label $*$ for the extra plane, parametrized by a single rational point in $\mathbb P(V_*)$ with $\dim V_*=3$. Denote the full list of labels by $D^+$. In the bounded space $H$ consisting of all blocks in §§2–3, each family has the form
$$
 (E_i^0\otimes\ell_i)\oplus B_i^0,
 \quad H=(E_i^0\otimes V_i)\oplus B_i^0\oplus P_i^0
$$
in a separate linear decomposition for that family. For the extra plane use just its fixed subspace as $B_*^0$. Importantly,
$$
 \bigcap_{i\in D^+} B_i^0=0 .
$$
Indeed the extra plane is zero on the first blocks and the data families have no constant terms on the second.

Choose private spaces $U_i$ of dimension $r-\dim E_i^0-\dim B_i^0$. Put
$$
 Z=H\oplus\bigoplus_i (U_i\otimes V_i),\qquad
 E_i=U_i\oplus E_i^0,\qquad
 M_i(\ell_i)=(E_i\otimes\ell_i)\oplus B_i^0.
$$
In this formula $M_*$ at the chosen point is $P$ with its private space added. Write $P_i^0$ enlarged by the other private spaces as $P_i'$. Thus
$$
 Z=(E_i\otimes V_i)\oplus B_i^0\oplus P_i'.
$$
Write $N=\dim Z$. For each family, rows indexed by $U_i$ are called main rows. The family is defined in its projective space by quadrics $q_{i,a}$.

Use the linear system of cubics consisting of sums of the following quadrics times independent variable linear forms on $Z$.

* For every $i$, include all two-by-two minors in $E_i\otimes V_i$ using at least one main row.
* Include products of each main coordinate with each coordinate in $P_i'$.
* Include the quadrics $q_{i,a}$ on each main row separately.

Every summand vanishes on the intended planes. In particular, equations for another family use one of its own private coordinates. We prove the claims for a general such cubic $F$ over an algebraic closure. The parameter conditions are defined over $K$ by excluding closures of constructible incidences, so a common nonempty open suffices.

### Smoothness

Away from the common zero set of the quadrics a single nonvanishing quadric times linear forms supplies all first jets. Singularity at a fixed point costs $N$ independent conditions. On the common zero set with some main row nonzero, one family is active, all rows of that family are proportional and the $P_i'$ coordinates vanish. This locus has dimension at most $r+\dim V_i-2$. The differentials of the minors using that row have rank $(\dim E_i-1)(\dim V_i-1)$, by solving for the other rows modulo its line. This exceeds the dimension bound for large $r$.

With all main rows zero the remaining locus is bounded in dimension. At any projective point there, some $i$ has nonzero $P_i'$ component or nonzero $E_i^0\otimes V_i$ component, by the zero common intersection of the constant summands. The products or minors give at least one independent differential per main row for that $i$. This proves smoothness by counting the incidence of singular points.

### Two uniform tests on the private spaces

For a fixed $i$ write $n=\dim U_i$, and write $L_{v,a}$ for the multipliers of the $q_{i,a}$ on main row $v$. For general $F$ the following hold simultaneously.

1. For nonzero $\lambda\in V_i$ and nonzero vector $(c_a)$, the cubic
   $$
   \sum_{v,a} c_a u_v^2 L_{v,a}(u\otimes\lambda)
   $$
   vanishes identically on no subspace of $U_i$ of dimension $e\ge r/2+\sqrt r/3$. For a fixed subspace choose $e$ independent restricted coordinates $u_v$ and a nonzero $c_a$. Their squares times linear forms give $e^2$ independent monomials. Subtracting $e(n-e)$ leaves a quantity tending to infinity, absorbing the bounded dimensions of $\lambda,c$.
2. For $[\lambda]\in S_i$ and nonzero $p\in Z/M_i(\ell_i)$ the polar quadric $u\mapsto dF_{u\otimes\lambda}(p)$ vanishes identically only on spaces of dimension less than $(n+s)/2$, with $s=\lceil\sqrt{2(N-r)}\rceil+2$. This is independent of the lift of $p$. For fixed $\lambda,p$ the image of the parameter space among quadrics has codimension at most one. Indeed a nonzero $P_i'$ component gives every main coordinate by differentiating the products. Otherwise change columns so $\lambda$ is first. A nonfirst column of $p$ is some $w\ne0$ in $E_i$, since the constant summand belongs to $M_i$. The differentiated minors include all $u_v w_b-u_b w_v$ with $v$ main, $b$ arbitrary, extending $u$ by zero. These span at least $n-1$ dimensions. Multiplying by arbitrary linear forms proves the codimension assertion.

For the second test, quadrics descending through a quotient of dimension $n-s$ have codimension at least $\binom{s+1}2$ by counting the $s$-dimensional kernel and the form on the quotient. A quadric vanishing on an $e$-space has such a kernel of dimension at least $2e-n$, by pairing the space with a complement using polarization. Its values are zero on that kernel even in characteristic two. The bad condition therefore costs at least $\binom{s+1}2-1$ parameters, exceeding $(\dim V_i-1)+(N-r-1)$ for large $r$.

### Large geometric planes

We recall the bounded-rank observation in [Arbitrary incidence relations, §4](../OrbitsAndIncidence/Schemes.md). For $A,B:L\to U$, $\dim L=d$, if $\operatorname{rank}A\ge\delta d$ and the coordinates of $Ax\wedge Bx$ span at most $Md$ quadrics, then $\operatorname{rank}(B-\lambda A)$ is bounded independently of $d$ for some scalar $\lambda$. Indeed take a maximal list of $l$ vectors whose $2l$ images are independent. On their span the wedge coordinates give all degree-two monomials, so $l=O(\sqrt d)$. Modulo the span of the images the two maps take pointwise dependent values. The first still has rank at least two, so the second is proportional to it by comparing sums of vectors. Thus $D=B-\lambda A$ has rank $b\le2l$. Polarizing with one argument in $\ker D$ now gives a span containing $A(\ker D)\wedge D(L)$, of dimension at least $(\operatorname{rank}A-2b)b$. This is at most $Md$ by the hypothesis on the coefficient span, proving the observation.

For $r/2\le d\le r$, a space of $m$ quadrics in $d$ variables times all linear forms spans at least $md/3$ cubics by counting leading monomials after elimination. A cubic monomial has at most three distinct variable divisors. All incidence parameters below, including a $d$-plane and one variation of it, have dimension $O(d^2)$ with constants independent of $r$. Choose $M$ so that $Md^2/3$ exceeds these dimensions. Thus for general $F$ a vanishing restriction involving independently multiplied quadratic factors cannot have more than $Md$ independent such factors anywhere in these families. This applies both to the restriction of $F$ and to the differentiated expression below.

Let $L$ be a $d$-space on the cubic. As $H$ has bounded dimension, some main column in some family $i$ has rank at least $\delta d$ with fixed $\delta>0$. The preceding observation applied to all other main columns makes them proportional to this one up to bounded rank. The projection of $L$ to $P_i'$ has bounded rank since products with the chosen column span at least half the product of their ranks, by counting leading monomials again. The non-main rows and constant summand cost only bounded dimensions. Thus for some line $\ell_i=K\lambda$ over the working algebraic closure,
$$
 W=L\cap(U_i\otimes\ell_i),\qquad \dim W\ge d-O(1).
$$
On $W$ only the row equations survive. Test 1 forces $q_{i,a}(\lambda)=0$ for every $a$. If $L$ had any nonzero class modulo $M_i(\ell_i)$, its polar quadric would vanish on $W$, contradicting test 2. Here and below take $d$ in the asserted interval, choosing $C$ larger than all bounded losses plus four. This puts $\dim W$ beyond both thresholds since $N\ge3r+O(1)$.

Any two distinct intended geometric planes meet only in bounded dimension. Within a family the intersection is exactly its fixed summand. Thus the enclosing plane is unique. A space of dimension $r+1$ would contain distinct $r$-spaces meeting in dimension $r-1$, which is impossible.

### Ideals of the Fano schemes

Use a chart near an intended $d$-plane where the first column together with the constant coordinates projects it isomorphically onto a $d$-space $B\subset E_i\oplus B_i^0$. Take the first coordinate of $\lambda$ equal to one. Write the inclusion in a Grassmann chart as $(A,H_0)$, with $A$ the projection to $E_i$. A pivot in $A$ can be chosen in a main row since the other coordinates have bounded dimension. Write each further column as $\lambda_j A+D_j$, with $D_j$ zero in this pivot entry, and the remaining $P_i'$ coordinates as $D_0$. These are actual chart coordinates. The expected ideal is generated by the free entries of $D$ and by $q_{i,a}(\lambda)$.

Set $z(u)=Au\otimes\lambda+H_0u$ for $u\in B$, using the chosen frame of $B$. At $D=0$ the cubic restriction equals
$$
 \sum_{v,a} q_{i,a}(\lambda) (Au)_v^2 L_{v,a}(z(u)).
$$
Expand the remaining terms in the entries of $D$. The matrix expressing all restricted coefficients in the expected generators, evaluated at an intended geometric point, acts on independent tests $(D,c)$ by
$$
 dF_{z(u)}(D(u))+\sum_{v,a} c_a (Au)_v^2 L_{v,a}(z(u)).
 \tag{3}
$$
The variation has zero first column and zero constant component. All quadratic factors vanish at the point before differentiation, so their differentials, with the $c_a(Au)_v^2$ correction on the row equations, are independently multiplied by arbitrary linear forms on $B$.

If (3) is identically zero, the dimension count just given bounds the span of these corrected quadratic factors by $Md$. The projection $A'$ of $A$ to the main rows has rank at least $d-O(1)$. Differentiated main minors give the coordinates of $A'u\wedge D'_ju$, with prime denoting main rows. Products with the first column give all products of entries of $A'u$ and $D_0u$. As before $D_0$ has bounded rank and $D_j-\mu_j A$ has bounded rank for suitable scalars $\mu_j$. Set $\mu_1=0$, and subtract $Au\otimes\mu$ from the variation, leaving $\Delta$. Replace $c_a$ by $c_a'=c_a+d(q_{i,a})_\lambda(\mu)$. Differentiating the displayed formula at $D=0$ shows this leaves (3) unchanged.

Restrict to $u$ with $\Delta(u)=0$, $H_0u=0$ and $Au\in U_i$. The space has dimension at least $d-O(1)$, so test 1 gives $c'=0$. Taking the coefficient of $t$ after substituting $u+tw$ for arbitrary $w\in B$ now gives $dF_{Au\otimes\lambda}(\Delta(w))=0$. Test 2 forces $\Delta(w)$ into $M_i(\ell_i)$. Its first column and constant part vanish, so $\Delta=0$. The pivot convention forces $\mu=0$. Thus $D=c=0$.

Consequently a full minor of the generator coefficient matrix is a local unit, even when the prescribed scheme has redundant generators or is nonreduced. This proves equality of the ideals. The charts recover the enclosing plane by their $\lambda$ coordinates, the global images are closed by properness, and the geometric uniqueness above identifies the full schemes. The isomorphisms descend by faithful flatness and give the flag assertion by taking the largest member of a flag first. This completes the cubic construction.

## 6. Consequences

**Tensor contact without auxiliary factors.** Fix $s\ge2$ vector spaces $V_1,\ldots,V_s$ of dimension at least two. Take largest-plane families
$$
 S_0=\mathbb P\left((V_1\otimes\cdots\otimes V_s)^\vee\right),\qquad
 S_i=\mathbb P(V_i).
$$
On the subset omitting $i>0$, use the one-column matrix with value $T(v_1,\ldots,-,\ldots,v_s)\in V_i^\vee$, with $T$ the coordinate of $S_0$. Enlarge the coordinate spaces by zero coordinates if needed. Thus the simultaneous higher intersections of the selected planes, omitting **each** vector plane in turn, give exactly the projectivized conormal incidence of the Segre variety. Indeed the affine tangent space to the Segre cone at a nonzero decomposable tensor is generated by replacing one factor by an arbitrary vector. Locally these generators contain a basis by choosing complements to the factor lines. The equations therefore give the full conormal scheme in every characteristic. The other intersection tests and all the sheaf data can still be chosen independently.

Projection to the tensor family recovers the projective dual with its reduced structure, since the source is reduced and projective. In the hypersurface case this recovers the reduced hyperdeterminant locus. Before projecting, **every** contact scheme is the fibre of that same incidence, including nonreduced contacts. This distinguishes a statement about the incidence and its fibres from a claim that scheme-theoretic image commutes with every specialization.

**Families and composition.** Products of closed tests can be pulled back along diagonals, projections and arbitrary parameter maps and then intersected. The result is the prescribed fibre product as a scheme. For instance, for closed correspondences $U\subset S_1\times S_2$ and $V\subset S_2\times S_3$, the two tests give $U\times_{S_2}V$. If an additional equation on all three arguments is required, it can be imposed by the three-plane test on those very same representatives. Its baseline is already accounted for in the two smaller tests. The unique markings in §2 add no choices to any such fibre product. Likewise the conormal of the observation (1) after pulling back to this incidence gives the restriction of any prescribed coherent sheaf up to its known twist. Projectivizing the graded algebra of that observation gives the usual relative projectivization of the sheaf, independent of the twist.

**Finite fields and Frobenius.** For data over a finite field $\mathbb F_q$, fix a sufficiently large $r$. The construction works over every sufficiently large finite extension, though the chosen cubic may depend on the extension. Indeed the parameter open in §5 is defined over $\mathbb F_q$ and contains a principal open given by a nonzero polynomial. Over a field larger than its degree some tuple avoids its zero locus, by induction on the number of variables. After choosing one such cubic all its identifications persist over arbitrary further base changes. This gives no bound uniform in the data or $r$ on the extension needed.

For a concrete simultaneous consequence, use data families of subspaces $U_i\subset V_i$ of prescribed dimensions, and projective families of nonzero maps $A_e:V_i\to V_j$, all with chosen coordinates over $\mathbb F_q$. Form the ternary closed tests $A_e(U_i)\subseteq U_j$ using the vanishing of the composite into the universal quotient. Use distinct source and target labels, duplicating a label if needed. After choosing the cubic, for **any** assignment of nonnegative integers $n_e$ pull the source of each test back by its $q^{n_e}$-power Frobenius, base changed from $\mathbb F_q$. The resulting plane conditions represent the full simultaneous incidence
$$
 A_e(U_i^{[q^{n_e}]})\subseteq U_j\qquad\text{for every }e.
$$
One may repeat labels in any finite network by pulling tests to additional products or diagonals. The exponents and the length of the network are external to the fixed cubic. The statement includes the scheme structure of the Frobenius pullbacks over rings with nilpotents. For example in two dimensions with $A_e$ the identity and target line fixed at $[1:0]$, the source line $[1:z]$ gives exactly $z^{q^{n_e}}=0$. Thus one fixed smooth hypersurface with these pullback operations displays contact lengths unbounded through powers of the characteristic.


## 7. A fixed smooth cubic carrying arithmetic

Here are two fixed-host consequences. They use only the common-intersection part of the theorem. In that part one can omit the extra label and all second-list blocks. Indeed in each block (2) the intersection of the fixed summands is zero, since $x=0$ and each $b_i$ is forced to vanish by its own label. This is precisely the condition used in the smoothness proof.

**Four projective lines.** There is a smooth cubic over $\mathbb Q$ whose full largest-plane scheme is four copies of $\mathbb P^1$, labelled $A,B,C,D$. Write a positive test on a subset of labels for the corresponding common dimension threshold of §1. We can use the following eight tests.

* $AB,AC,AD$ impose equality in the respective copies of $\mathbb P^1$.
* $BC,BD,CD$ impose respectively $B=\infty$, $B=0$ and $C=1$, leaving the second argument free.
* $ABC$ imposes the projective closure of $c=a+b$ and $ABD$ the projective closure of $d=ab$, in the ordinary affine coordinates.

They are independent by the theorem. For the two constant graphs and the infinity test, equality copies may supply the unused argument. On the chart with $a,b$ finite the two ternary equations already force a unique finite output, since their homogenized coefficient on the affine numerator of that output is a unit. This is valid over every test scheme. Transport the open complement of the infinity test via equality. Reusing these labelled families as many times as desired, the tests define the affine line as a ring scheme, with no marked points of the cubic.

It follows that every affine scheme presented by finitely many integral equations, after base change to $\mathbb Q$, is isomorphic to a space of configurations of largest planes on this **one fixed cubic** given by these tests and the one open chart. A configuration uses a separate variable per wire, copies by equality, and one test per addition or multiplication. Move negative terms to the other side of an equality. All constants are obtained from zero and one. If equality between two variables of the same label is needed, use their common copy of another label. Each additional wire is uniquely determined on test schemes. This proves the scheme statement with its nilpotents. Over any field extension, arbitrary coefficients may additionally be used as fixed input planes. Graphs of morphisms are read by polynomial representatives for their output coordinates. Gluing configurations along shared wires implements fibre products, and forgetting uniquely determined intermediate wires implements composition. No assertion of an internal ring on the whole projective line is involved.

**Positive closed tests only over the rationals.** There is a second fixed smooth cubic over $\mathbb Q$ with full largest-plane scheme
$$
 \mathbb P^1\amalg\mathbb P^1\amalg\mathbb P^1\amalg\mathbb P^1\amalg\mathbb P^4
$$
such that existence of a rational configuration subject to a finite conjunction of positive common-intersection tests on at most three labelled planes is computably many-one equivalent to Hilbert's tenth problem over $\mathbb Q$. The number of plane variables may grow. The cubic, fields, families and admissible tests are fixed.

Use the preceding tests and give the fifth family label $E$. The $AE$ relation, with $[u:v]$ the $A$ coordinate of affine value $u/v$, is
$$
 u\left(z_0^2+\sum_{j=1}^4 z_j^2\right)
 =v\left(z_0^2-\sum_{j=1}^4 z_j^2\right),\qquad [z_0:\cdots:z_4]\in E.
$$
For rational points the first parenthesis cannot vanish. Existence of the $E$ point is equivalent to $u/v\in[-1,1]\cap\mathbb Q$. For a prescribed $x>-1$ in that interval put $z_0=1$ and write $(1-x)/(1+x)$ as a sum of four rational squares. For $-1$ put $z_0=0$. This is a statement on rational points only.

Reduce an arbitrary rational polynomial system to additions, products, equality and constants zero and one by intermediate variables. Replace every variable $x_i$ by $a_i/b$ and impose the $AE$ test on all $a_i,b$ and on three further variables $p,q,w$. Homogenize the equations, for example replacing multiplication by $a_i a_j=b a_k$. Require
$$
 16(p^2+q^2+w^2)=7+b^2 .
$$
This is the three-square argument of [Field order and complexity, §2](../FieldProfilesAndQuantumLists/Fields.md). At $b=0$, clearing denominators and removing common powers of two would express seven times an odd square as three integral squares, impossible modulo eight. Conversely for a finite rational solution choose $b=2^{-k}$ with $k\ge1$ large enough to put all $a_i$ in the interval. Legendre's theorem applies to $7\cdot4^k+1$, which is one or five modulo eight. Dividing its three representing integers by $4\cdot 2^k$ supplies the required $p,q,w$.

Use positive arithmetic tests for these new equations. Every initial rational input to arithmetic is finite by the $AE$ tests or the constants. Every intermediate gate is then finite by induction, even though its magnitude need not be bounded. Thus no open test or inequation is used. Conversely the fixed projective incidence description can be expressed by polynomial equations in finitely many affine charts. A finite disjunction can use idempotent selector variables over the field, and a conjunction can use the sum of squares. This proves the equivalence without presuming decidability or undecidability of the rational problem.

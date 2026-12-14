# Multiplication on elliptic codes forces unbounded bad reduction

**Status.** A structural obstruction for Hilbert's tenth problem over $K=\mathbf C(t)$ with $t$ named. The unrestricted problem remains open here. The argument uses the finite lift theorem and does not require a uniform decision procedure for genus-one curves.

## 1. Statement

Fix a non-CM complex elliptic curve $E:y^2=F(x)$, its twist $D:F(t)Y^2=F(X)$, and the codes $P_n\in D(K)$ which become $z\mapsto[n]z$ on the splitting curve $E$. See *Finite lifts of elliptic integer codes cannot read multiplication*, §§1–4. For $S=D^r\times\mathbf A^s_K$ evaluate families at

$$
p(n,c)=(P_{n_1},\ldots,P_{n_r},c),\qquad n\in\mathbf Z^r,\quad c\in\mathbf C^s .
$$

We allow a locally closed restriction of $S$ and declare tests false off it. Let $X\to S$ be a smooth projective family of geometrically integral curves of genus one and $U\subset X$ an open meeting every geometric fibre. Denote the Jacobian of a specialization $X_p$ by $J_p$. Count places of bad reduction of $J_p$ on the whole projective $t$-line, without multiplicities.

**Theorem.** For each fixed $b\ge 0$ the relation
$$
U_{p(n,c)}(K)\ne\varnothing
\quad\text{and}\quad
J_{p(n,c)}\text{ has at most } b\text{ bad places}
$$
is a finite union of products $L\times B$. Here $L$ is a Boolean combination of subgroup cosets in $\mathbf Z^r$ and $B$ is a subset of $\mathbf C^s$. We make no assertion of constructibility or effectiveness for $B$. The theorem still holds if the family is over a finite étale cover of the indicated parameter stratum and one asks for a $K$-rational lift of the parameters together with a successful test there.

The point is uniformity over **all** Jacobians with this bound, including non-isotrivial ones, even if generators of their groups of rational points are unavailable or of uncontrolled height. Both the coefficients of the given presentation and the maps identifying it with other presentations can have unbounded degrees in $t$.

**Consequence.** Suppose an existential test using such families, auxiliary integer codes and constant parameters defines $z=xy$ exactly. For every $b$, outside finitely many rows $x=a$ and columns $y=a$, no successful genus-one witness can have Jacobian with at most $b$ bad places. For $z=x^2$ the exceptional input set is finite. This applies separately to any such stratum of a more general witness space, as in *A restriction on the geometry of multiplication witnesses*, §1. Genus one refers to a smooth projective model on that piece.

Indeed, after projecting the constant parameters, the auxiliary integer codes and any bounded-degree functions encoded by constant coefficients, the relation for the bounded part is still a Boolean combination of cosets. Apply Corollary 3 of the finite lift theorem to this subrelation of the graph. The same conclusion holds for any fixed finite collection of such pieces.

## 2. What is allowed on the constant side

In a separated quasi-finite test over the codes we can supplement the constant parameters by an arbitrary subset of a finite tuple space of complex constants. The finite lift theorem first writes the unrestricted relation as a finite union of $L_i\times B_i$. Intersect each $B_i$ with the specified subset, then project the constants. This uses no definability of that subset in the field language. It is an upper bound on what a given relation can express.

In particular we may choose a finite list of rational functions of bounded height, where height means maximum numerator or denominator degree in lowest terms. Their coefficient lists are constant tuples. Any condition exclusively on these lists can be left as a condition on constants. Comparisons with the original family must still be quasi-finite over all the parameters. Below we use isomorphisms between pointed elliptic curves, isomorphisms of finite étale schemes with specified actions, and inverse images under finite maps. These comparisons have finitely many geometric choices. They are algebraic in the parameters, using affine charts and inequations to exclude zero denominators. A quasi-finite comparison composed with the allowed finite étale parameter cover is again quasi-finite.

## 3. Bounded elliptic models

For an elliptic curve $J/K$ with at most $b$ bad places there is a short Weierstrass equation over $K$ whose coefficients have height bounded in terms of $b$ alone.

If the modular invariant $j$ is nonconstant of degree $d$, let $r$ be the number of distinct preimages of $0,1728,\infty$ together. Riemann–Hurwitz gives $3d-r\le 2d-2$. At a good place a short integral equation with unit discriminant shows that any zero of $j$ has multiplicity divisible by three and any zero of $j-1728$ has multiplicity divisible by two. Poles lie over bad places. Thus
$$
d+2\le r\le d/3+d/2+b,\qquad b\ge 2+d/6.
$$
This is also a lower bound on the conductor degree. For $j\ne 0,1728$ as a field element, set $k=j/(j-1728)$. A reference model is
$$
y^2=x^3-3k x-2k .
$$
Its invariant is $j$ and it has good reduction off the three special inverse images for nonconstant $j$. For constant $j$ use a constant reference model, including at the special values.

Write the given curve as a twist of this model. The twisting parameter is in $K^\times/K^{\times e}$ with $e=2$ ordinarily, $4$ at $j=1728$ and $6$ at $j=0$. This follows by changes of coordinates in short equations. In the ordinary case the coefficients are multiplied by the square and cube of the parameter. In either special case the one nonzero coefficient is multiplied by the parameter. Wherever both curves have good reduction the valuation of that parameter is divisible by $e$, as seen from their discriminants modulo twelfth powers. Therefore one can choose a product of linear factors at the finitely many possible exceptional finite places, with exponents from $0$ to $e-1$. Constants are $e$-th powers and the order at infinity is accounted for by the finite valuations. This proves the bound.

For any fixed bounded model $J'$ described by constant lists, a group isomorphism $J_p\to J'$ is given in short equations by scaling with weights two and three. The scaling itself need have no height bound. It is a quasi-finite choice, since at least one coefficient is nonzero.

## 4. Bounded presentations of division torsors

Fix a positive integer $N$. For a bounded model $J'$ as above and even an arbitrarily large point $P\in J'(K)$, the finite étale scheme
$$
R_P=[N]^{-1}(P)
$$
with its $J'[N]$-action has a presentation by a bounded number of rational functions of bounded height depending only on $b,N$. The presentation forgets the embedding in $J'$. This loss of information is essential to the bound.

First, a finite étale $K$-algebra of dimension $m$ whose associated covering branches over at most $b$ places admits a separable monic defining polynomial with bounded coefficient heights depending only on $m,b$. For each field factor take the smooth projective covering curve $C\to\mathbf P^1$. Its genus $g$ is bounded by Riemann–Hurwitz since the total ramification above a single point is at most $m-1$. If $D_\infty$ is the pullback of infinity, the space of functions with poles bounded by $(2g+1)D_\infty$ separates general points by very ampleness. A general member distinguishes all points of a chosen unramified finite fibre. Its minimal polynomial therefore has full degree. Equivalently its values on the distinct geometric sheets are generically distinct. Its elementary symmetric functions have no poles at finite places and pole order at infinity at most $m(2g+1)$, by the normalized valuations of the conjugates. Use additive complex constants to keep polynomials for different factors coprime and multiply them.

At any place of good reduction the point $P$ extends over the local ring by properness, and multiplication by $N$ on the abelian scheme is finite étale in residue characteristic zero. Thus $R_P$ is unramified there. Apply the previous paragraph both to $R_P$ and to $G=J'[N]$ with $m=N^2$.

To see that action data can also be bounded, work over a common splitting field of the two monic polynomials. Its degree is bounded by $(m!)^2$. Each root has pole divisor of bounded degree there by the monic equations. The finitely many possible action tables on the roots are expressed by bivariate Lagrange interpolation in the two primitive elements. Sums, products and quotients of a bounded number of bounded-height functions still have bounded height, since poles and zeros have equal total degree. The resulting coefficients belong to $K$ by uniqueness and Galois equivariance. The same argument encodes the identification of the abstract $G$ with the actual torsion on the chosen model. In detail, assign to the roots the normalized projective coordinates of the torsion points with the first nonzero coordinate set to one, then interpolate. These coordinates have bounded height. For fixed $N$ the nonidentity points have $x$ among the roots of the division polynomial in $x$ with bounded-height coefficients (using the even division polynomial with its two-torsion factor included). The equation for $y$ and normalization preserve boundedness. The identity uses constant coordinates. This proves the claimed presentation bound.

## 5. Testing the open curve

We can stratify the parameter space finitely so that there is a positive integer $N$ on each piece and a map
$$
q:X\longrightarrow J,\qquad q(x+a)=q(x)+[N]a
$$
under the Jacobian action on the genus-one curve. Indeed take a positive degree divisor $D_0$ on the generic curve of each integral piece, for example a hyperplane section, and use $x\mapsto[Nx-D_0]$ in the degree-zero Picard variety, with $N=\deg D_0$. Equivalently one can restrict a relative polarization. The group, its action, short equation, map, and the displayed identity spread over a dense open, with the action simply transitive geometrically and $q$ finite étale of degree $N^2$. Apply induction to the remainder. See [Fisher–Sills, §1](https://www.dpmms.cam.ac.uk/~taf1000/papers/htbounds.pdf) for the covering convention.

At a specialization, suppress the subscript $p$. Put $Q=q^{-1}(0)$. It is a $J[N]$-torsor. There is an exact test
$$
X(K)\ne\varnothing\quad\Longleftrightarrow\quad Q\simeq [N]^{-1}(P)
\ \text{as }J[N]\text{-torsors for some }P\in J(K).
$$
In fact, given $x\in X(K)$ identify $r\in Q$ with $r-x$, which maps to $-q(x)$ under $[N]$. Conversely an equivariant isomorphism $\phi$ gives $r-\phi(r)\in X$ independent of $r\in Q(\overline K)$ and therefore rational.

Choose a bounded model $J'$ by constant coefficients and test a group isomorphism to it as in §3. Require on these coefficients that the model has at most $b$ bad places. Split into two cases by a further predicate on the same lists.

* If $J'(K)$ is infinite then any soluble $X$ has infinitely many rational points, meeting $U$. In this case add constant lists representing the bounded data of §4. On these lists alone require that the finite scheme with its indicated action is isomorphic as a torsor to $R_P$ for some $P\in J'(K)$. This predicate may be completely ineffective. Compare $Q$ with that scheme by a torsor isomorphism using the chosen group isomorphism. There are only finitely many geometric choices. Concretely one uses an invertible linear map on the finite algebras, imposing the algebra and action identities. Isomorphisms of reduced finite geometric schemes permute their points. Restriction to valid étale algebras, bases and torsion identifications uses only algebraic conditions, independently of the additional predicate on constants. Thus §2 applies. The equivalence above proves exactness.
* If $J'(K)$ is finite there is an absolute integer $M$ killing it. For nonconstant $j$ a point of order $m>12$ would yield a nonconstant map $\mathbf P^1\to X_1(m)$, impossible by the [genus-zero list, Lemma 2.52](https://www.leonardocolo.com/documents/thesis/PhD_Thesis.pdf#page=79). For constant $j$, a constant model over $K$ has infinitely many points. A nontrivial twist becomes constant over a finite extension, and its torsion points become constant torsion, hence must be fixed by a nonidentity automorphism fixing the origin. Such an automorphism has order $2,3,4$ or $6$ and its fixed points are killed by that order, by summing its powers as endomorphisms. Thus $M=12!$ works. Test directly for a point of $U$ in $q^{-1}(J[M])$. This is quasi-finite and captures every rational point in the finite case. No density assertion is needed here.

The two cases prove the theorem. The argument never assumes that bounds on bad reduction give bounded generators of Mordell–Weil groups.

## 6. Curves of higher genus

For smooth projective geometrically integral curves of any fixed genus $g\ge2$, the same theorem and consequence hold on replacing bad places of the Jacobian by **bad places of the curve itself**. A place is good if the curve admits a smooth proper model there. These notions of bad reduction can differ. In this case we can take $B$ constructible.

We first record the boundedness input. For $h\ge2$ and a fixed upper bound $a$ on the number of bad places, all genus-$h$ curves over $\mathbf C(t)$ with that bound occur as generic fibres of families parametrized by finitely many complex schemes of finite type. Here the $t$-coordinate is fixed. A smooth projective family over the complement of the bad places exists by spreading out and gluing the smooth models, shrinking the overlaps to respect generic isomorphisms. Such a family has relative polarization a power of the relative canonical bundle. Parameterize the omitted places by configurations of at most $a$ distinct ordered points of $\mathbf P^1$. Apply [Kovács–Lieblich, proof of Theorem 1.7 on pp. 605–606 and §6](https://sites.math.washington.edu/~kovacs/current/papers/Kovacs_Lieblich__Boundedness_of_families_of_canonically_polarized_manifolds.pdf). The key input is the finite-type parameter stack $H$ *constructed in the proof*. For the present smooth family of punctured lines the bases are quasi-projective with smooth compactifications and disjoint boundary sections. The target is the moduli stack of smooth curves of genus $h$, canonically polarized with fixed Hilbert polynomial, to which the weak boundedness argument of §6 applies. The construction parametrizes all maps from those bases to the stack. Take finite-type atlases and restrict the universal families to the generic $t$. More explicitly the universal family is defined over an open in the product of a parameter chart with $\mathbf P^1$, and after taking its generic $t$-slice the open still contains every constant parameter in that chart. Each resulting family at a constant parameter is good off the indicated configuration.

We now give the pointed step. Suppose a smooth projective curve $X/K$ of genus $g\ge2$ has at most $b$ bad places and $P\in U(K)$. There exists a smooth projective curve $Y/K$ of bounded genus depending only on $g$, with at most $b+1$ bad places, and a finite map
$$
Y\longrightarrow X
$$
with exactly one geometric branch value, namely $P$.

Indeed take the smooth family over the good open $B_0$ of $\mathbf P^1$, deleting one further point if necessary so the base is noncompact. By properness $P$ gives a section. Removing that section gives a topological fibre bundle in the complex topology by smooth proper local triviality of the original family with section. The fundamental group of $B_0$ is free and $\pi_2(B_0)=0$. The exact sequence of fundamental groups of the punctured family therefore identifies its group with a semidirect product of the once-punctured genus-$g$ surface group and the free base group, after choosing a splitting.

In the fibre group intersect the kernels of all homomorphisms to the permutation group $S_3$. This is a characteristic subgroup of index bounded in terms of $g$ since the fibre group is generated by $2g$ elements. The peripheral loop survives in the quotient. Indeed it is a product of commutators up to inversion, and the first pair of generators may be sent to $(12),(23)$ and the others to the identity. Take the subgroup of the total group given by this characteristic subgroup and the entire chosen base factor. The associated finite cover is connected on every fibre because the fibre group acts transitively on its cosets. By the Riemann existence theorem for finite étale covers it is algebraic. Normalize the original family in this cover. Locally analytically near the section the punctured base chart of the covering problem is a disk times a punctured disk. Each connected cover there fills in by $(s,w)\mapsto(s,w^e)$ for a cycle of the peripheral monodromy. Thus the resulting projective family is smooth over $B_0$, ramifies over the section and nowhere else. Riemann–Hurwitz bounds the genus, which is at least two. This proves the pointed step.

Finally choose by constant parameters a model from the bounded family for $X$ and test its isomorphism to the input curve. This certifies the bad-place bound exactly. Choose also a curve $Y$ in the bounded families just obtained. Ask for a nonconstant map $Y\to X$ with exactly one geometric branch value lying in $U$. Conversely such a value is automatically $K$-rational since it is Galois invariant and the field is perfect.

All comparisons here are quasi-finite. In detail, isomorphisms are finite in number for curves of genus at least two. For maps, Riemann–Hurwitz bounds the degree by $(g(Y)-1)/(g-1)$, so graphs with the canonical polarizations have finitely many Hilbert polynomials and give a relative Hom scheme of finite type on the nonconstant locus. The tangent space at a geometric map $f$ is $H^0(Y,f^*T_X)=0$ by negative degree. This proves quasi-finiteness. The branch condition is constructible by the relative differential, projection and the test that no two ramification points have distinct images. Use locally closed partitions. The finite lift theorem now applies with only algebraic tests on constant parameters. This proves the higher-genus assertion.

The argument leaves room for witnesses with many bad places and for higher-dimensional witnesses. It does not supply a decision procedure for these remaining cases.

## 7. Counting only bad places of the Jacobian in higher genus

In fact §6 still gives the obstruction for a bound on the bad places of the **Jacobian alone**. The auxiliary constant sets can be taken arbitrary as in §1. Here is the comparison that makes this possible.

Let $X/K$ have genus $g\ge2$, with $a$ bad places for the curve and $b$ for its Jacobian. Then
$$
0\le a-b\le \frac{g(2g+1)}{2(g-1)}\max(0,b-2).
$$
A good curve has good Jacobian. By the [Deligne–Mumford semistability criterion, as recalled by Halle, p. 854](https://www.numdam.org/article/AIF_2010__60_3_853_0.pdf), a good Jacobian implies semistable reduction of the curve. In this case the special fibre is of compact type. Indeed the torus rank of its generalized Jacobian, the identity component in the semistable description of the Néron model, is the first Betti number of the dual graph.

Let $D$ be the bad Jacobian set, enlarged to size two by adding good curve places if needed. Choose a connected finite cover $B\to\mathbf P^1$ of degree $d$ ramified only over $D$ on which the curve becomes semistable everywhere. To do this take a common multiple $m$ of local degrees giving stable reduction at the points of $D$. Every finite extension of a completed local field $\mathbf C((u))$ of degree dividing $m$ lies in $\mathbf C((u^{1/m}))$. Adjoin $m$-th roots of functions with divisors $[p]-[p_0]$ for every $p\in D$ other than one fixed $p_0\in D$, and normalize. At each point of $D$ the ramification index is divisible by $m$. Use the relatively minimal regular semistable fibration $f$ over $B$. Each of the $a-b$ additional bad places contributes $d$ singular fibres of compact type. Indeed the base change is unramified there and the completed local fields at each lift are unchanged. Each such fibre has at least one separating node, with positive genus on both sides by relative minimality.

Write $\lambda=\deg f_*\omega_f$ and let $\delta_i$ count separating nodes of type $(i,g-i)$ with $1\le i\le\lfloor g/2\rfloor$. The inequalities needed are recorded in [Lu–Zuo, p. 2 and proof of Theorem 1.4 on p. 11](https://arxiv.org/pdf/1311.5858). First, Moriwaki's inequality gives
$$
4(g-1)d(a-b)\le \sum_i 4i(g-i)\delta_i\le(8g+4)\lambda .
$$
Second, in the non-isotrivial case the Arakelov inequality with logarithmic poles only at the noncompact Jacobian fibres gives, for $\widetilde D$ the reduced inverse image of $D$,
$$
\lambda\le\frac g2\bigl(2g(B)-2+|\widetilde D|\bigr)
=\frac g2 d(|D|-2).
$$
Here the unitary summand of the Hodge bundle has degree zero, the remaining rank is at most $g$, and the noncompact Jacobian places lie over $D$. The equality is Riemann–Hurwitz. Equivalently see [Lu, Theorem 0.2, formula (0-3)](https://ims.nus.edu.sg/wp-content/uploads/2024/06/2023_Aug-Recent-Dvlp-2-Sci-Rpt_2.pdf#page=55). In the isotrivial semistable case $\lambda=0$ by the identities on p. 8 of Lu–Zuo. Combining the estimates proves the bound.

Thus a bound on $b$ gives a bound on $a$. Use the constant families of §6 for that larger bound, restricting their constant parameters further by the bad Jacobian condition. This proves the assertion with exactly the desired test on $b$.

## 8. A fixed acting abelian variety in any dimension

The same finite-union conclusion, with constructible constant sets, holds for existence on an arbitrary open $U$ of a family of torsors $X\to S$ under a fixed abelian variety $A/K$. Here $A$ may be non-isotrivial over the $t$-line. No density of $A(K)$ in $A$ is needed. There is no bad-place restriction in this assertion since the acting group is fixed.

First, on finitely many strata one has a finite map $q:X\to A\times S$ satisfying $q(x+a)=q(x)+[N]a$ fibrewise for a fixed positive $N$ on that stratum. Over each generic point choose a finite Galois field of degree $N$ over which there is a point $z$. The map $x\mapsto\sum_\sigma (x-\sigma z)$ descends, and after choosing an origin it is multiplication by $N$ followed by translation. Spread out over an open and use induction. By [Lang–Néron, Conrad, Theorem 7.1](https://virtualmath1.stanford.edu/~conrad/papers/Kktrace.pdf#page=23), $A(K)$ modulo the image of the constant trace is finitely generated. The trace image is divisible, so $A(K)/NA(K)$ has a finite set of representatives $R$.

The open
$$
W=\bigcup_{a\in A(K)}(U-a)
$$
in the **total space** is already a finite union of these translates by Noetherian quasi-compactness. If $x\in U_p(K)$, write $q(x)=r+[N]a$ with $r\in R$ and $a\in A(K)$. Then $x-a\in W_p(K)$ lies over $r$. Conversely a rational point of $W_p$ translates into $U_p$ by an element of $A(K)$. Thus the desired test is exactly existence in the quasi-finite family $W\cap q^{-1}(R\times S)$. This proves the claim by the finite lift theorem. The argument supplies a finite list in principle, without computing that list.

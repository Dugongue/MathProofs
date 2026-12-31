# Every projective scheme as an invariant Grassmannian in the cohomology of a smooth rational affine cubic

Let $G_F$ be the absolute Galois group of a number field $F$. For a finite free module $V$ with a Galois action write $\operatorname{Inv}_r(V,G_F)$ for the closed subscheme of the Grassmannian of rank $r$ subbundles on which every group element preserves the universal subbundle. Its equations are the maps from that subbundle to the universal quotient, one for each group element. We take their actual ideal. The group acts trivially on the test algebra.

**Theorem.** Given any projective scheme $X/\mathbb Q$ and any positive integers $D,H$, there is a smooth geometrically integral, geometrically factorial, rational affine cubic hypersurface $C/\mathbb Q$ and there are integers $j,r$ such that for **every** prime $\ell$ and **every** number field $F$ of degree at most $D$,

$$
\operatorname{Inv}_r\big(H^j_{\rm et}(C_{\overline{\mathbb Q}},\mathbb Q_\ell),G_F\big)
\simeq X_{\mathbb Q_\ell}.
\tag{1}
$$

This is the entire invariant Grassmannian at that rank. No intersection with a linear section, choice of component, or passage to a subquotient is needed. The degree $j$ is the first positive degree with nonzero cohomology, and $C(\mathbb C)$ is an $H$-connected wedge of spheres up to homotopy.

There is a uniform version. Fix $n,d\ge2$. Let $\mathcal X\subset\mathbb P^{n-1}_{\mathbb Z}$ range over schemes cut out by any collection of forms of degree $d$, and take $X=\mathcal X_{\mathbb Q}$. The integers $j,r$, the ambient dimension of the cubics and the following data can all be held fixed.

* Over $\mathbb Z_\ell$ outside one finite set of primes, (1) holds for the integral cohomology lattice and $\mathcal X_{\mathbb Z_\ell}$. In particular it includes the scheme of invariant subspaces modulo $\ell$ with its nilpotents.
* The complex homotopy type is the same. Over one common localization of $\mathbb Z$ the cubics are smooth and pairwise piecewise isomorphic. In particular all their point counts over every finite extension of every remaining residue field coincide.
* In every degree the semisimplified global representations coincide. More strongly, for **every** $p\ne\ell$ the full rational $\ell$-adic representations restricted to $G_{\mathbb Q_p}$ are isomorphic across the family, including at the bad primes.

The last assertion does not include $p=\ell$. The cohomology here is ordinary étale cohomology of the variety with its Galois action. All parts follow from the construction below. The underlying ideas include the quiver Grassmannians of [Reineke](https://arxiv.org/abs/1204.5730) and [Ringel](https://arxiv.org/abs/1703.08782), the suspension geometry of [Asok, Dubouloz and Østvær](https://arxiv.org/abs/2112.08241), and the two geometric constructions in OpenAI, [*The least higher Chow degree of an extension*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XVI.A/paper.pdf), Paper XVI.A, Lemmas 11.5 and 11.7. We give the needed geometric arguments directly using classical purity. No arithmetic conjecture about special values or geometric origin is required.

## 1. Lines and matrices

Every projective scheme over $\mathbb Q$ admits such a presentation for some $n,d$. Embed it in projective space, clear denominators and multiply the homogeneous generators by all monomials bringing them to a common degree. This preserves the ideal sheaf on the standard charts.

Put $B=\mathbb Z^n$. Let $A$ be free on the degree-$d$ monomials in $n$ variables, of rank $a$. Think of $x\in A$ as an array $x_\beta$ with $|\beta|=d$. Use the following list of arrows $A\to B$.

1. For every monomial index $\alpha$ of degree $d-1$ use the column $(x_{\alpha+e_i})_{i=1}^n$.
2. Choose generators of the subgroup of degree-$d$ forms spanned by the prescribed equations. It is free of rank at most $a$. Pad the list to $a$ with zeros. For every form $g$ in the list include $g(x)e_1$ and $g(x)e_2$, where $g(x)$ denotes evaluation of its coefficient row on the array.

One column of the first type is surjective. Keep it, and add an integer multiple of it to each other arrow so each resulting arrow $M_k$ has rank $n$ over $\mathbb Q$. A fixed surjective minor as a polynomial of the multiplier has nonzero leading coefficient. These elementary operations preserve all simultaneous containment tests over every ring. The number $q$ of arrows depends only on $n,d$.

The incidence scheme of lines $U\subset A$, $L\subset B$ with $M_kU\subset L$ for every $k$ is $\mathcal X$. In fact locally take a generator $v$ of $L$ with $v_s=1$ and a unimodular generator $x$ of $U$. The original columns require

$$
x_{\alpha+e_i}=v_i x_{\alpha+e_s}.
$$

Replacing factors one at a time gives $x_\beta=v^\beta x_{de_s}$, where the last factor is a unit by unimodularity. The two other arrows for each $g$ require $g(x)=0$, since the same scalar times each of two different coordinate vectors cannot lie in the normalized line unless that scalar is zero. Conversely the Veronese line at any solution works. These inverse constructions agree on overlaps, including over nonreduced rings. In particular the original columns have zero common kernel over every ring.

## 2. The points on a split torus

Choose $m\ge5$ with $h=m-1>a-1+n$ and $m>D+1$. Fix a degree-$m$ field $K$ with normal closure $E$ of group $S_m$. For example impose squarefree factorization types $(m),(m-1,1),(2,1,\ldots,1)$ on a monic polynomial at three sufficiently large distinct primes by the Chinese remainder theorem. Transitivity and the second type imply double transitivity, and conjugates of the transposition then generate $S_m$.

Choose two distinct completely split rational primes in $E$ for each arrow, all $2q$ primes distinct, by Chebotarev. At each such $p$ choose one prime of $K$ over $p$ and a generator $\beta_p$ of a positive power of that prime ideal, using finiteness of the class group. Set

$$
v_p=\beta_p^m/N_{K/\mathbb Q}(\beta_p),\qquad
u_k=\prod_{p\text{ chosen for }k}v_p.
$$

These are norm-one elements. Across the $m$ embeddings at a chosen $p$, the valuations of $u_k$ form a positive integer multiple of a permutation of $(m-1,-1,\ldots,-1)$. All the other $u$'s are units there. The two primes per arrow let us always use one away from a given $\ell$.

In $Y=(\mathbb G_m)^n\times\mathbb A^1$ place $a$ disjoint copies of $\operatorname{Spec}K$, with torus coordinates at copy $i$ given by

$$
P_{bi}=\prod_{k=1}^q u_k^{(M_k)_{bi}},\qquad 1\le b\le n .
$$

Use distinct translates of a fixed primitive element in the last coordinate so their minimal polynomials have disjoint roots. Denote the union by $Z$. These choices in the last coordinate are independent of the arrows. Over a fixed localization of $\mathbb Z$ the points form a finite étale scheme independent of the matrices up to isomorphism. Indeed invert the supporting primes, the discriminants and the indices and resultants for the chosen generators. All powers, including negative powers, in the displayed expression are then units.

Write $W$ for the sum-zero space of the permutation representation on $m$ letters. For the rest of the argument use coefficients $R=\mathbb Q_\ell$, or $R=\mathbb Z_\ell$ away from a finite set specified below. Constant modules are extended to $R$ implicitly. The dual of relative cohomology

$$
V=H^1_{\rm et}(Y_{\overline{\mathbb Q}},Z_{\overline{\mathbb Q}};R)^\vee
$$

has an exact sequence

$$
0\longrightarrow B(1)\longrightarrow V\longrightarrow
(W\otimes A)\oplus R^{a-1}\longrightarrow0 .
\tag{2}
$$

Indeed the quotient is the augmentation kernel of the permutation module of the points. Split each copy into its constant and sum-zero parts, inverting $m$ for integral coefficients. The left term is the dual of the degree-one cohomology of the torus.

## 3. Exactly which linear maps act

On $G_E$ the extension in (2) is given by the Kummer classes of the entries of the points in all their embeddings, paired with degree-zero combinations of the points. To recall the calculation, use $\mu_{\ell^s}$ coefficients and the torsor of $\ell^s$-th roots of each torus coordinate. Trivializations along the marked points lift its cohomology class to relative cohomology. They amount to choosing roots of the coordinate values there. Translating these choices by Galois and taking ratios gives the Kummer cocycles modulo the common constant on all points. Passing to compatible roots, taking the inverse limit, untwisting and dualizing gives the asserted formula up to a common sign from duality, immaterial below. All the modules in the relative sequence are free at each level.

Choose compatible roots once for each conjugate of each $u_k$, then use their products to lift the $P_{bi}$. In this splitting, for **every** Galois element the block from the quotient to $B(1)$ belongs, after choosing a basis of the Tate line, to

$$
\mathcal N=\sum_k \{w\otimes x\mapsto \lambda(w)M_k x\mid \lambda\in W^\vee\},
\tag{3}
$$

extended by zero on $R^{a-1}$. In fact the ratio for a conjugate is formed with the root at the permuted embedding, independently of the copy $i$, and the exponents are the entries of $M_k$. The sum of these cocycles over the embeddings is zero because the product of the roots is a root of unity of order dividing $\ell^s$ and can be chosen to be one at every level. To do this choose the last root as the inverse of the product of the preceding ones. This also proves the assertion on the constant part. The space (3) is stable under the diagonal actions.

At a chosen $p\ne\ell$ the local image of inertia contains a pure shear for the corresponding $M_k$ with functional given by the valuation vector. More precisely the shear parameter ranges over that vector times $\mathbb Z_\ell(1)$. The permutation and cyclotomic actions on inertia there are trivial. Units have all their prime-to-$p$ roots in the maximal unramified extension, while compatible roots of a uniformizer give the surjective tame character. This proves the claim. By conjugating in $G_{\mathbb Q}$ we get all permuted vectors at conjugate inertia groups. Their differences span $W^\vee$ over $\mathbb Q_\ell$, and integrally after excluding primes dividing $m$ or the chosen ideal powers.

Now restrict to $G_F$ with $[F : \mathbb Q]\le D$. Each such inertia image retains a subgroup of index at most $D$, so the $R$-linear span of the pure shear differences still contains (3), excluding $\ell\le D$ in the integral case. The image on the letters contains $A_m$. Indeed its index is at most $D$, and the coset action on at most $D$ letters has kernel containing $A_m$ by simplicity and order. The span of $A_m$ on $W$ is the full matrix algebra over $\mathbb Q$. Double transitivity makes its commutant on the complex permutation representation two-dimensional, hence the augmentation constituent is absolutely irreducible, and the matrix algebra assertion follows by semisimplicity. Moreover the projector onto the trivial isotypic part is given by averaging. The same spanning assertions over $\mathbb Z_\ell$ follow outside a fixed finite set by clearing denominators in these identities.

Subtracting the pure shears in the linear algebra generated by $G_F$ leaves the block diagonal actions. An element of $G_{EF}$ with cyclotomic character different from one separates $B(1)$ from the quotient. Integrally choose the difference a unit, possible for $\ell-1>D[E : \mathbb Q]$ by surjectivity of the cyclotomic character over $\mathbb Q$ and the index bound. Thus this algebra contains all three diagonal projectors and the full matrix algebra on the $W$ factor. Every integral exclusion made here is independent of the matrices.

Work now over an arbitrary $R$-algebra, locally on its spectrum. By the projectors and the matrix units every invariant subbundle of $V$ is of the form

$$
L(1)\oplus(W\otimes U)\oplus U_0,
\qquad L\subset B,\quad U\subset A,\quad U_0\subset R^{a-1},
$$

where all modules are understood after scalar extension. The summands are locally split because projecting the subbundle and its quotient gives projective modules. The off-diagonal condition is exactly $M_k U\subset L$ for all $k$ by (3) and the pure shears. Impose just the total rank $h+1$. Since $n+a-1<h$, necessarily $U$ has rank one and the other two ranks sum to one. The joint kernel is zero, so $L$ has rank one and $U_0=0$. This is precisely Section 1. We have proved

$$
\operatorname{Inv}_{h+1}(V,G_F)\simeq \mathcal X_R .
\tag{4}
$$

The argument works unchanged after reduction modulo any nonexcluded $\ell$ because the group algebra identities are integral there.

**Local comparison.** For $p\ne\ell$ outside the chosen supports, (2) splits rationally on $G_{\mathbb Q_p}$. Over a finite local splitting field all the Kummer entries are units and their rational prime-to-$p$ Kummer classes vanish. Indeed raising to $\ell$ is invertible on the principal units and the residue units are finite. Average a splitting over the finite quotient. At a support prime the permutation representation is trivial locally and the extension is one uniformizer class times a matrix of rank $n$, since the valuation functional is nonzero and the relevant arrow is surjective over $\mathbb Q$. All these matrices are equivalent by independent basis changes on source and target. This proves the local assertion for (2). Globally the diagonal terms already give its semisimplification.

## 4. From the pair to one cubic

Here we spell out the geometry to ensure that (4) gives the entire cohomology group and that the integral extension survives.

**Flag construction.** Let $Z'\subset Y'\subset P$ be smooth with $P$ affine space. Suppose $Y'$ has codimension $c$, cut out by a regular frame $a_1,\ldots,a_c$, and $Z'$ is cut out on $Y'$ by $r'$ functions $f_i$ with independent differentials there. Form

$$
W'=\{(x,H): f(x)=H a(x)\},\qquad H\in\operatorname{Mat}_{r'\times c}.
$$

Off $Y'$ the projection to $P$ is an affine bundle by solving for one column. The inverse image of $Y'$ is $Z'\times\mathbb A^{r'c}$, of codimension $c$ in $W'$. Along it, differentiating in directions tangent to $Y'$ proves that the equations of $W'$ have independent differentials. The normal bundle of the inverse image is the pullback of the normal bundle of $Y'$, with frame supplied by the same equations $a$.

Write $C^\bullet$ for geometric étale cochains, and use a tilde for the cone of the constant map from the coefficient ring into cochains. Comparing the localization triangles on $P$ and $W'$ gives

$$
\widetilde C^\bullet(W')\simeq
\operatorname{Cone}\big(C^\bullet(Y')\to C^\bullet(Z')\big)(-c)[-2c].
\tag{5}
$$

Indeed pullback on the open complements is an equivalence by affine bundle invariance. On supported cochains it is the indicated restriction with the purity shift and twist by smooth-pair purity and transverse pullback. On the whole spaces the source has the cochains of a point. These comparisons are natural on transverse diagrams of pairs, using the same normal frames throughout. One may use finite $\mathbb Z/\ell^s$ coefficients first and then derived inverse limits. For the purity comparison one can also use the deformation to the normal bundle as in XVI.A, Lemma 11.1. The open comparison on complex points and the Thom isomorphism in the form of homotopy cofibers give

$$
\Sigma W'\simeq S^{2c}\wedge \operatorname{Cofib}(Z'_+\to Y'_+).
\tag{6}
$$

Here the left side uses a basepoint in $W'$, and $+$ adjoins a disjoint basepoint. To see (6), take the total homotopy cofiber of the square of open complements mapping into the whole spaces with vertical map induced by projection from $W'$ to $P$. Taking vertical cofibers first gives the cofiber of $W'_+\to P_+$, since the open projection is a homotopy equivalence. Taking horizontal cofibers first gives the map of Thom spaces. Naturality follows by tubular neighborhoods or deformation to the normal bundles, whose comparison in these frames is the identity in the normal directions. We need the natural comparison only for the map of two flags below, where the defining normal coordinate is the same function $t$.

Apply this construction first to $Y,Z$ of Section 2. Use coordinates $x_b,x'_b,t_0$ on $P=\mathbb A^{2n+1}$, with $a_b=x_bx'_b-1$. On $Y$, the equations for $Z$ are the product of the minimal polynomials in $t_0$ and the $n$ equations $x_b=P_b(t_0)$, using interpolation in the finite étale algebra. Their differentials are independent. Call the resulting complete intersection $W_0$, with equations $G=(G_1,\ldots,G_{n+1})$ in an affine space $P_0$. Here $c=n$. By (5) its first positive cohomology is in degree $2n$ and equals $H^1(Y,Z)(-n)$. In higher degrees we get the higher cohomology of the split torus, with the same shift convention. The assertion on the first degree follows because restriction on constants is injective.

**Conversion to a hypersurface.** Introduce variables $u,t$ and a column $w$ of length $n+1$. Set

$$
V_1=\{G=t w\},\qquad V_0=V_1\cap\{t=u(u-1)\}.
$$

Use the flag construction on $P_0\times B_i$, where $B_1$ is the $(u,t)$-plane and $B_0$ the graph $t=u(u-1)$. For the two centers use $P_0\times D_i$ and $W_0\times D_i$ with $D_i=\{t=0\}\subset B_i$. Both normal coordinates are $t$, and restriction from the plane to the graph is transverse, including at both zeros. The schemes $D_1,D_0$ are respectively a line and two points. By (5) the map from reduced cochains of $V_1$ to those of $V_0$ identifies with the diagonal

$$
\widetilde C^\bullet(W_0)(-1)[-2]\longrightarrow
\big(\widetilde C^\bullet(W_0)(-1)[-2]\big)^{\oplus 2}.
$$

The use of the same normal coordinate makes the two components identical. The cone is a single copy of the source.

Present $V_1$ by $s$ equations $a'_j$ of degree at most two with independent differentials, retaining all original coordinates. Introduce a variable for each intermediate product building the polynomials and its defining equation, then use the resulting variables in the old equations. The graph equations eliminate successively. Use the same list of monomials, including those with zero coefficients, for all inputs in the fixed format. One can increase $s$ arbitrarily by adding variables set to zero. At least one quadratic term is present. Finally put

$$
C=\left\{u(u-1)-t=\sum_{j=1}^s \lambda_j a'_j\right\}
$$

with new independent coordinates $\lambda_j$. This is a cubic and the flag construction for $V_0\subset V_1$ applies, since $V_0$ is smooth of codimension one with the indicated defining equation. Formula (5) gives

$$
\widetilde C^\bullet(C)\simeq\widetilde C^\bullet(W_0)(-s-1)[-2s-2].
$$

In particular for $j=2n+2s+2$ the entire $H^j(C)$ is $V^\vee(-n-s-1)$. Dualizing by annihilators and ignoring a scalar twist gives (1) with

$$
r=ma-1+n-(h+1).
$$

All the other positive cohomology groups are sums of Tate lines independent of the input, and degree zero is constant. This proves the claimed representation comparisons.

## 5. What stays fixed

**Geometry and point counts.** Take $s\ge2$. In the last projection the open affine bundle is dense even geometrically, since the excluded inverse image has codimension $s$. This proves geometric integrality and rationality. Over any field extension, pullback identifies the units and Picard group on the bundle with those on its base. Indeed the principal trivializing opens in the base are factorial, and the units on overlaps of their inverse images are exactly pullbacks. Removing codimension at least two preserves units and divisor classes on the smooth spaces. The base is such an open in affine space. This proves factoriality and leaves only constant units.

For the piecewise assertion work over the fixed localization in Section 2. In the first pair, $Y\setminus Z$ is independent up to isomorphism on a finite stratification. Off the roots of the product in $t_0$ nothing varies. Over those roots translate in each torus fiber by the inverse of the specified point. The removed section becomes the identity.

For a flag construction suppose the pieces of the ambient space outside the first center, of the first center outside the second, and of the second center are fixed up to piecewise isomorphism. Then both the constructed variety and its complement in its ambient affine space are fixed up to piecewise isomorphism. Outside the first center, stratify by the first nonzero normal coordinate. Solving for the corresponding column gives a product with an affine space for the variety and with that affine space times a punctured affine space for the complement. These products have the same dimensions on all strata, so the stratifications for two inputs can always be refined on their identified base pieces. Over the first center every matrix is admitted on the second center and none off it. This proves the assertion.

It applies to $W_0$ and then to $V_1$ and $V_0$. For the last flag we also need $V_1\setminus V_0$. Over $t\ne0$ with $t\ne u(u-1)$ solve for $w$. At $t=0$ what remains is $W_0$ times the punctured parameter line $u\notin\{0,1\}$ and a free affine space. Adjoining graph coordinates to the ambient presentation also preserves piecewise constancy of the complement, by subtracting the graph functions in the added coordinates. The final flag therefore gives the asserted piecewise isomorphisms. All smoothness checks work over this same localization by the displayed equations and the relative Jacobian criterion.

**Homotopy type.** In the following stable calculation all spaces are complex points, pointed when reduced. Formula (6) for $W_0$ gives a suspension of the cofiber of a map from $ma$ points to a space homotopy equivalent to $(S^1)^n$. This map is homotopic to the constant map into a chosen point since the target is path connected. Thus the cofiber is the torus wedged with $ma-1$ circles. The torus stably splits into $\binom{n}{i}$ spheres in each degree $1\le i\le n$ by the suspension splitting of products.

For $V_0\to V_1$ the suspended map in (6) is the fold from two copies of $\Sigma^3 W_0$ to one. Indeed the cofiber of $W_0\to P_0$ with disjoint basepoints is $\Sigma W_0$, and the map on the parameter factors is induced by the two points mapping into the contractible line. The final flag therefore gives stably

$$
C\simeq_{\rm st}\Sigma^{2s+2} W_0.
$$

Here one can see the shift by taking the cofiber of the suspended fold, which is $\Sigma^4 W_0$, and using $\Sigma^2 C\simeq S^{2s}\wedge\operatorname{Cofib}(\Sigma V_0\to\Sigma V_1)$. Hence the stable sphere dimensions run from $j$ to $j+n-1$, with multiplicities $ma-1+n$ at $j$ and $\binom{n}{i}$ at $j+i-1$ for $2\le i\le n$.

The last open bundle gives $(2s-2)$-connectivity. By transversality, a sphere through that dimension can be moved off the excluded inverse image and its projection filled in affine space by a disk missing the center of complex codimension $s$. The open bundle is a homotopy equivalence onto its base. Choose $s$ so large that $2s-2\ge H$ and $j+n-1\le 2(2s-2)$. Freudenthal suspension now lifts each stable sphere inclusion to an actual map into $C$. Their wedge is an integral homology equivalence of simply connected spaces of CW type, hence a homotopy equivalence. This proves the theorem.

## 6. A local-to-global failure

Take as two inputs the empty scheme and a rational point in the same format, using homogeneous equations of the same degree as in Section 1. For example in the projective line take all the degree-two monomials for the first input and $XY,Y^2$ for the second. The two resulting cubics have identical off-diagonal local Galois representations at every pair $p\ne\ell$. They have the same complex homotopy type and are piecewise isomorphic. Yet one global representation has an invariant $r$-plane for every $\ell$ and the other has none even over $\overline{\mathbb Q}_\ell$, still after every base change of degree at most $D$.

In particular, for the representation with no global plane, every local group away from $\ell$ preserves an $r$-plane, by comparison with the first. Inserting arbitrary thickenings in the input shows that even the infinitesimal geometry of the invariant-plane scheme is invisible to these local comparisons.

### Including the place at the coefficient prime

One can ensure existence of a local plane at **every place simultaneously for every coefficient prime**, including the place $\ell$ itself. At $\ell$ the assertion concerns local existence alone.

Use $n=2$, take an odd prime $p_0>D+2$, put $d=p_0-1$, and choose $m=2p_0$. Then $a=p_0$ and $h=2p_0-1>a-1+n$. Use the empty input in this format. The image of every decomposition group on the $m$ letters is solvable. Indeed at a finite place the wild inertia image is a finite group of prime power order, the tame inertia quotient is cyclic, and the residue quotient is cyclic. At an infinite place the assertion is immediate.

For any such solvable group the augmentation space $W$ has a rational invariant subspace of codimension $k$ with $1\le k\le p_0-1$. If the action is intransitive there is a fixed line and we take its orthogonal complement. If it is transitive it cannot be primitive. A minimal nontrivial normal subgroup of a finite solvable group is elementary abelian, and in a faithful primitive action its orbits force transitivity. A transitive abelian subgroup acts regularly, which would give a prime power degree. Thus there is a nontrivial block system with either $2$ or $p_0$ blocks. Take the kernel of summation inside each block, which in $W$ has codimension the number of blocks minus one.

In the quotient of (2) take this subspace of one copy of $W$ together with $k-1$ trivial directions. Its full preimage in $V$ has rank

$$
(h-k)+(k-1)+2=h+1 .
$$

This construction uses the entire kernel of (2), so there is no local extension condition to check. Take its annihilator as before. The local planes persist by restriction over number fields, while the global nonexistence persists for every extension of degree at most $D$. The same proof works after restriction to **any** closed subgroup whose image on the letters is solvable.

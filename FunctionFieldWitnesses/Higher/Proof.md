# Higher-genus witnesses for elliptic integer codes

We study two ways a family of curves can supply witnesses over $K=\mathbf C(t)$. The first result concerns families in which at most two combinations of the integer codes carry the variation of the periods or their monodromy. The second concerns families with a fixed abelian quotient, even when the remaining periods vary in all directions. Neither result decides solvability of general polynomial equations over $K$.

We use the notation and theorems of *Finite lifts of elliptic integer codes cannot read multiplication*, called the finite lift note below. Thus $D$ is the quadratic twist of a complex elliptic curve $E$ with endomorphism ring $\mathbf Z$, split by $\mathbf C(E)/K$. Its code $P_n\in D(K)$ corresponds to multiplication by $n$ on $E$. In particular $P_{n+n'}=P_n+P_{n'}$. For a tuple $v$, write $P_v$ coordinatewise. We use integer auxiliary codes and complex constants. Theorem 1 of the finite lift note gives finite unions of rectangles for counts in quasi-finite tests. A rectangle has a Boolean combination of lattice cosets on the integer side and a constructible set on the constant side.

## 1. Constancy after multiplication and descent

Let $A$ be an abelian variety over a characteristic-zero field $F$ and $U\subset A$ a nonempty open. Consider over $U$ either

* a smooth projective family of geometrically connected curves of genus $g\ge2$, or
* a principally polarized abelian scheme of dimension $g\ge1$.

We use the following hypothesis on geometric monodromy. Work over the complex numbers using a field of definition of finite type over $\mathbf Q$ and an embedding in $\mathbf C$. Assume that the representation on integral first homology of the fibres factors through
$$
 \pi_1(U(\mathbf C))\longrightarrow\pi_1(A(\mathbf C)).
$$
It suffices that the Jacobian or abelian scheme extend as an abelian scheme off codimension at least two in $A$, because deleting a closed complex subset of codimension at least two preserves the fundamental group by general position. More generally it suffices that the monodromy about every deleted divisor be trivial. Indeed a loop null-homotopic in $A$ bounds a disc which can be made transverse to the smooth parts of the divisors and disjoint from their singularities, mutual intersections and all higher-codimension strata. Cutting out discs at the finitely many intersection points expresses the loop as a product of conjugates of meridians.

**Lemma.** Take $m=(84(g-1))!$ in the curve case and $m=|\operatorname{GL}_{2g}(\mathbf F_3)|$ in the abelian case. For every $a\in U(F)$ the pullback along
$$
 V=\{v\in A:a+[m]v\in U\}\longrightarrow U,\qquad v\longmapsto a+[m]v
$$
is isomorphic over $F$ to the constant family with fibre at $a$. The isomorphism normalized to be the identity above zero is unique. Consequently any two $F$-points of $U$ differing by an element of $mA(F)$ have isomorphic fibres over $F$.

**Proof.** First work over $\mathbf C$. On the inverse image of $U$ in the universal cover $\mathbf C^{\dim A}$ the local system is trivial by hypothesis. This open is connected, since the deleted analytic subset has complex codimension at least one. In a symplectic marking the polarized period map of the abelian scheme, or of the Jacobian, is a single-valued holomorphic map to Siegel space. The Cayley transform $Z\mapsto(Z-iI)(Z+iI)^{-1}$ makes it bounded. Each entry extends across the deleted analytic subset by the removable singularities theorem for locally bounded holomorphic functions. Liouville's theorem makes every entry constant. Thus the polarized abelian fibres are isomorphic, and in the curve case the [Torelli theorem](https://www-fourier.ujf-grenoble.fr/~peters/ConfsAndSchools/Rennes/Torelli_Rennes.pdf) makes the curves isomorphic.

For curves the scheme of isomorphisms from the fixed fibre is finite unramified by the finite diagonal of the [proper Deligne–Mumford stack of stable curves](https://stacks.math.columbia.edu/tag/0E9C). It is étale here since all fibres have the same cardinality and are reduced. Indeed a finite module of constant fibre dimension over a reduced variety is locally free, as seen from the ranks of presentation matrices. The isomorphism cover is a torsor for the automorphism group of the fixed curve. The action of this group on first homology is faithful. If an automorphism acts trivially, every holomorphic differential is invariant and descends to the quotient by the cyclic group, so the quotient has the original genus. Riemann–Hurwitz forces degree one. Hence monodromy of the isomorphism cover factors through $\pi_1(A)$ too. The map from $\pi_1(U)$ onto $\pi_1(A)$ is surjective by moving loops off the deleted subset. The group acting on the torsor has order at most $84(g-1)$ by the [Hurwitz bound](https://arxiv.org/abs/1603.06697). Pullback to $V$ kills the action since on the ambient fundamental group translation followed by multiplication induces multiplication by $m$. The trivial finite cover supplies the normalized isomorphism algebraically.

For abelian schemes the same pullback kills monodromy on the full level-three structure, since the image lies in $\operatorname{GL}_{2g}(\mathbf F_3)$. Thus a symplectic level structure chosen at zero extends algebraically on $V$ by triviality of its finite étale cover. The classifying map to the [fine moduli space with level three](https://arxiv.org/pdf/1603.09190#page=5) is constant. Its image is contained in the finite set of level structures on one polarized abelian variety and the base is connected and reduced. Pulling back the universal family gives the asserted isomorphism, preserving the principal polarization and origin. Uniqueness after normalization follows from rigidity of homomorphisms of abelian varieties, or in the curve case from the finite étale isomorphism cover.

To justify the field assertion, include $a$ and the family in the chosen finite-type data, enlarging the field of definition if necessary. An embedding of the original finitely generated field extends to this enlargement. The normalized isomorphism obtained over $\mathbf C$ and its inverse descend to the algebraic closure of the field of definition. Indeed spread this finite-presentation data and the inverse and normalization identities over a nonempty finite-type parameter space over that algebraic closure and specialize at a closed point. Base change gives an isomorphism over $\overline F$. Uniqueness makes it Galois invariant, hence defined over $F$. This proves the lemma.

**One output coordinate.** One can take $A=D_F$ over any remaining parameter field $F\supset K$, with all the other inputs fixed, even generically. At all integers $z,z'$ with $z\equiv z'\pmod m$ and both $P_z,P_{z'}$ in $U$, the fibres are isomorphic over this same $F$ since $P_{z'}-P_z=[m]P_{(z'-z)/m}$. No passage from rational to geometric solubility is made here. For abelian schemes the assertion is about the groups with polarization. A torsor under such a group requires a separate argument.

## 2. Allowing two arbitrary moving directions

Take a finite tuple $n$ of integer variables consisting of the displayed inputs and auxiliary integers. Allow a fixed unimodular integral change of coordinates $n\leftrightarrow(q,v)$, with $q\in\mathbf Z^k$. Let $d$ denote the complex constants. We consider the following tests in a finite Boolean combination.

1. Any rectangle tests of the finite lift note.
2. Arbitrary predicates on $(q,d)$, with **the same** $q$ for the whole combination.
3. Existence of a $K$-point in a constructible part of a smooth projective family of geometrically connected genus-$g$ curves over a Zariski open in $D^k\times D^{\dim v}\times\mathbf A^s_K$, $g\ge2$. Evaluate at $(P_q,P_v,d)$, returning false off the open. For every fixed $(P_q,d)$ with nonempty open slice require the monodromy hypothesis of Section 1 along the remaining $D^{\dim v}$ coordinates. Different tests may have different genera and opens.

Project existentially in the auxiliaries and constants. The third test can also count points up to any fixed threshold. A deleted divisor in the curve parameter space may carry an independent test satisfying one of the allowed conditions. No conclusion about arbitrary singular fibres is implicit.

**Theorem.** If $k\le2$ and the resulting relation in $x,y,z$ is contained in $z=xy$, its input pairs lie in finitely many affine lines. In particular at most $O(N)$ such pairs have $|x|,|y|\le N$. For $k\le1$ these lines can be taken to be rows and columns. A relation in $x,z$ contained in $z=x^2$ is finite for $k\le1$.

**Proof.** For a fixed $(q,d)$ the full curve's number of $K$-points on its open parameter domain depends on $v$ only modulo $m$ by Section 1. Allow infinity as a possible count. Each residue class thus gives an arbitrary function of $(q,d)$, taken to be zero if the class misses the domain. Membership in the domain itself is a rectangle test by Theorem 1 of the finite lift note, applied to the open immersion.

A constructible subset on a geometrically integral curve is finite or cofinite. Partition the parameter domain by which case holds, using constructibility of fibre dimensions. On either part, the finite side can be partitioned into finitely many locally closed quasi-finite tests with uniformly bounded total count. Their exact rational point counts are rectangle tests. This suffices also for the cofinite side by subtracting from the full count, truncated above the desired threshold plus the bound on removed points. Thus after splitting by finitely many residue classes and finite counts, the third test reduces to the first two. No constructibility assertion about the full count as $(q,d)$ varies is required.

Distribute the Boolean operations and project in $d$. In the original integer coordinates the resulting set before projecting auxiliary integers is a finite union of sets
$$
 B\cap Q^{-1}(S),
$$
where $Qn=q$ has rank $k$, $B$ is a Boolean combination of cosets and $S\subset\mathbf Z^k$ is arbitrary. Write $B$ as a finite union of individual cosets minus finitely many subcosets. Fix one such piece with main coset $a+H$, and let $p$ project to the displayed coordinates. For each $q\in S$ either it contributes nothing or its surviving fibre is Zariski dense in the affine span of $(a+H)\cap Q^{-1}(q)$. Indeed within a nonempty lattice fibre, finite-index exclusions can be resolved by passing to a common finite-index subgroup. Within surviving classes the remaining exclusions have lower rank and cannot destroy density. This also covers singleton fibres.

The projection of that affine span has the fixed direction $p((H\cap\ker Q)\otimes\mathbf C)$. By density every contributing projected span lies in the target graph. If this direction contains a nonzero vector $(u,v',w)$, the identity $z=xy$ along it gives $uv'=0$ and $w=uy+v'x$. Therefore either $u\ne0$ and all contributions from the piece have $y=w/u$, or $v'\ne0$ and all have $x=w/v'$. Both cannot vanish. No nonzero direction can lie in the parabola.

If the direction is zero, $p(a+H)$ lies in an affine space of dimension at most $k$ by rank-nullity over $\mathbf Q$. When $k\le2$, its projection onto $x,y$ is contained in a line unless the space is a plane $z=\alpha x+\beta y+\delta$ with rational coefficients. On this plane
$$
 (x-\beta)(y-\alpha)=\delta+\alpha\beta.
$$
For a zero right side this is a row and a column. Otherwise clearing denominators gives a fixed nonzero integer product and only finitely many integer pairs. For $k\le1$ a contributing space is at most a line. A line meets the multiplication graph in at most two points unless contained in it, in which case the direction argument applies. The parabola meets every line in at most two points. Taking the finite union proves the theorem.

The restriction to a common $Q$ matters. With unrelated arbitrary binary predicates an auxiliary integer could encode a pair, and three binary tables could read its two entries and their product.

## 3. Quasi-finite maps to fixed isotrivial abelian varieties

Here is a different class of allowed tests, imposing no monodromy condition on the witness family itself. Write $S=D^r\times\mathbf A_K^s$ and let $B/K$ be any **fixed** abelian variety becoming a constant abelian variety after a finite extension of $K$.

**Theorem.** Let $W\to S\times B$ be separated quasi-finite of finite type. Existence of a point of $W(K)$ above $(P_n,d)\in S(K)$, allowing its coordinate in $B(K)$ to vary freely, is a finite union of rectangles as in the finite lift note. The assertion permits constructible restrictions on $W$ and products of fixed targets. Thus these tests may also be used in item 1 of Section 2.

The point over $B$ is free, so $W\to S$ may have positive-dimensional fibres. We prove the theorem by explaining the modifications needed in the fixed-curve counting theorem of the finite lift note. A splitting curve for $B$ need not have a point fixed by its deck group.

### 3.1. Counting with an arbitrary base point

Let $C$ be a smooth connected projective complex curve with an action of a finite group $G$, let $M=|G|$, choose $o\in C$ and put $j(z)=[z-o]$ in $J=\operatorname{Jac}(C)$. Define
$$
 j_*(z)=\sum_{\sigma\in G}[z-\sigma o]=M j(z)-\sum_{\sigma\in G}j(\sigma o).
$$
This is equivariant for the linear action on $J$. Let $G$ act on an abelian variety $A$ by affine automorphisms with linear parts $\rho_\sigma$. Use the slope lattice $\Lambda=\operatorname{Hom}_G(J,A)$ for those linear parts. Fix any morphism $\lambda:C\to A$. For a finite equivariant $f:X\to A$ count equivariant maps $p:C\to X$ with
$$
 fp=\lambda+a+\ell j_*,\qquad (\ell,a)\in\Lambda\times A(\mathbf C).
$$
Then Theorem 2 of the finite lift note still holds. In particular the count has rectangle level sets, also with an invariant constructible condition at the generic point. The fixed map $\lambda$ need not be equivariant. The count is simply zero when the composite fails equivariance.

Here are the details verifying the changes to the proof of that theorem.

* Boundedness of counts by the degree bound on finite fibres is unchanged. At fixed $\ell$, changing $a$ translates the composite, preserving its degree, so the graph Hilbert polynomial and constructibility argument still apply.
* In the normal integral case take the abelian subvariety $B_0\subset A$ and its lifted action $\alpha$ on $X$ from the translation argument there, inducing translation by $[m_0]b$ for $b\in B_0$. This construction precedes the use of $G$. Put $H=(\bigcap_{\sigma\in G}\rho_\sigma B_0)^0$. The maps $\sigma\alpha(b,x)$ and $\alpha(\rho_\sigma b,\sigma x)$ have identical composites with $f$ and agree at $b=0$. Equality follows over the open where $f$ is étale onto its image by the open diagonal argument, then everywhere by irreducibility. Thus acting with $\alpha(u j_*(z),p(z))$ gives a global period $\ell\mapsto\ell+m_0u$ at the **same** $a$ for each $u\in\Lambda$ with $u(J)\subset H$.
* For the quotient $\pi:A\to A/B_0$, the geometric degree bound outside the invariant exceptional set in that proof applies to $\pi fp$ without conditions on the presentation of the map. Write $\lambda=\lambda(o)+\lambda_J j$ by the universal property of $J$. The homomorphism controlling this degree is now $\pi(\lambda_J+M\ell)$. Positive definiteness of the same degree norm leaves only finitely many possibilities for $\pi\ell$. The kernel on $\Lambda$ consists of maps into $H$, by equivariance and connectedness. Hence the finite-coset and periodicity argument applies.
* Normalization, the induction on proper invariant closed subsets, subtraction of boundary counts and partition into locally closed conditions are unchanged. They use finite equivariant maps and the fixed expression for the prescribed composite, with no fixed-point hypothesis.

### 3.2. Applying the count

Take a finite Galois splitting field for $B$ containing $\mathbf C(E)$, with smooth projective model $C$ and group $G$. Write $\pi:C\to E$ for the resulting projection. The genus of $C$ is positive by Riemann–Hurwitz, so $j:C\to J$ is a closed immersion. In this paragraph give the **target** $J$ the affine action
$$
 u\longmapsto \sigma_*u+j(\sigma o).
$$
Then $j$ is equivariant. On the source of each slope homomorphism we retain the linear action.

Write $B_0$ for the complex abelian variety giving the chosen splitting of $B$. The descent action on it is by complex group automorphisms. Indeed homomorphisms between constant abelian varieties over $\mathbf C(C)$ are constant, by spreading to an open of $C$ and applying rigidity. A point of $B(K)$ is exactly an equivariant morphism $p_B:C\to B_0$ by properness and descent. Its slope belongs to $\Lambda_B=\operatorname{Hom}_G(J,B_0)$. Choose representatives $h_0$ for $\Lambda_B/M\Lambda_B$, a finite set. Every such morphism has the form
$$
 p_B(z)=a_B+h_0 j(z)+u j_*(z),\qquad u\in\Lambda_B,
$$
where $a_B$ is a complex translation. Indeed the slope is $h_0+Mu$ and the difference is constant. We admit all translations and let equivariance of the lift enforce the descent condition.

Similarly $\pi(z)$ transforms by the sign character of $\mathbf C(E)/K$, so $\sum_{\sigma\in G}\pi(\sigma o)=0$. The induced homomorphism $\pi_J:J\to E$ satisfies $\pi_J j_*=M\pi$. Write $n_i=r_i+M l_i$ with fixed residues. Then
$$
 [n_i]\pi=[r_i]\pi+[l_i]\pi_J j_* .
$$
The sign action on each target $E$ makes these slopes equivariant.

As in Section 4 of the finite lift note, lift the constant parameters to a product of elliptic curves $L^s$ with trivial action via a finite surjection $L\to\mathbf P^1$. Spread the quasi-finite map over an invariant open of $C$, with the chosen splittings and descent data, and compose with the closed immersion $j$ on the first coordinate. The resulting equivariant quasi-finite map has target
$$
 A=J\times E^r\times B_0\times L^s.
$$
It embeds equivariantly as an open of a finite map to $A$ by Zariski's main theorem and the product of all translates of the compactification, as in that note. Apply Section 3.1 with fixed map $(j,([r_i]\pi)_i,h_0j,0)$ and translations $(0,0,a_B,d')$, where $d'$ lifts $d$. The first coordinate forces the original curve parameter, since $j$ is an embedding. Generic membership in the spread open and equivariance characterize precisely the desired $K$-points, as properness extends generic lifts and uniqueness preserves equivariance.

For each choice of residues and $h_0$ the slope is linear in $(l,u)$ and the translations are algebraic in $(a_B,d')$. Pulling back the rectangles and projecting $u,a_B,d'$ gives the claimed form by lattice projection and Chevalley's theorem. Restoring $n$ uses the affine embedding $l\mapsto r+Ml$ on each residue class. This finishes the proof.

## 4. A moving-curve application

Let $X\to S'$ be a smooth projective family of geometrically connected genus-$g$ curves, $g\ge2$, over a locally closed part $S'\subset S$. Suppose the relative Jacobian has a homomorphism to $B\times S'$ nonzero on each geometric fibre, with $B$ as in Section 3. Then existence of a $K$-point in **any constructible part** of the family above a code tuple is a rectangle test. Indeed the map
$$
 P\longmapsto [(2g-2)P-K_{X/S'}]
$$
to the relative Jacobian, using the relative canonical bundle, requires no section. Composing with the given homomorphism gives a nonconstant map on every fibre. Otherwise the homomorphism would annihilate $(2g-2)$ times every difference of points, hence the whole Jacobian. A nonconstant map from a projective integral curve has finite fibres, so the composite over $S'$ is quasi-finite and Section 3 applies. A map to a fixed elliptic curve is a particularly simple instance.

For example, take a fixed elliptic curve $B:y^2=F(x)$ with separable cubic $F$. For a varying parameter $\lambda$ with $F(\lambda)\ne0$ the smooth projective genus-two models of
$$
 y^2=F(w^2+\lambda)
$$
map to $B$ by $x=w^2+\lambda$. The polynomial has six simple roots. This family genuinely varies over $\mathbf C$ as $\lambda$ varies. The degree-two map branches at the two points above $x=\lambda$ because $x-\lambda$ has two simple zeros and a double pole. Their difference varies up to the finite group of origin-preserving automorphisms of $B$. On a fixed genus-two curve there are only finitely many involutions, and each elliptic quotient determines the branch pair up to automorphisms of the quotient. Thus finitely many isomorphism classes cannot account for this variation. The test remains covered even when $\lambda$ is a rational expression involving all the codes, on its specified domain.

The first obstruction controls families with restricted monodromy in complementary code directions. The second uses an actual fixed quotient, which can coexist with unrestricted variation elsewhere. Neither treats every family with ramified, varying Jacobian and no such quotient. The results are structural and do not give an algorithm to recover the rectangles from polynomial equations.

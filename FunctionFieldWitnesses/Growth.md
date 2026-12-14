# Quadratic growth of bad reduction in a multiplication test

## 1. What the bound measures

Let $K=\mathbf C(t)$ and take the elliptic codes of [the higher-genus note](Higher/Proof.md). Thus a complex elliptic curve $E$ with endomorphism ring $\mathbf Z$ double covers the $t$-line by the quotient by negation. The twist $D/K$ has points $P_j$ which become $z\mapsto[j]z$ over $\mathbf C(E)$. Put $S=D^{3+r}\times\mathbf A^s_K$.

Consider a fixed test of the following form, or a finite disjunction of such tests.

1. At the input codes for $(x,y,p)$ choose any auxiliary integers $a_1,\ldots,a_r$ and any complex constants $c_1,\ldots,c_s$. Evaluate at the resulting point of $S(K)$. Allow a locally closed parameter restriction.
2. Choose a rational lift to a separated quasi-finite parameter space over that restriction. The identity is allowed.
3. On the lifted space take a smooth projective family of geometrically integral curves of fixed genus $g\ge1$, with a specified open subset of its total space. Ask for a $K$-point in that open on the indicated fibre. One may use a finite product of such families with an arbitrary joint open condition. An empty product allows finite tests alone.

Call the chosen data a success if the test passes. Let $b$ count the **distinct** places of $\mathbf P^1_{\mathbf C}$ where at least one of the specialized Jacobians has bad reduction. This is intrinsic, regardless of the equations used for the curves. The choices of auxiliary integers, constants and lifts need not be effective or bounded.

**Theorem.** Suppose every success implies $p=xy$. There are constants $\epsilon>0$ and $M$ depending on the test such that **every** success with $\min(|x|,|y|)>M$ satisfies

$$
 b\ \ge\ \epsilon |xy|^2 .
$$

For a test implying $p=x^2$ the corresponding bound is $\epsilon |x|^4$ for sufficiently large $|x|$. No completeness hypothesis is needed. The constants are not asserted to be computable. The test may use fixed complex coefficients, so the obstruction also applies when the equations start over the smaller named-parameter language.

The point of the exponent is that a potentially fastest auxiliary direction can have nothing to do with the output. We first remove every direction invisible to the relevant monodromy. On the quotient the output itself forces the speed. The proof does not bound the rate of bad reduction from above independently of the source codes.

## 2. Three facts about elliptic subtori

Write $v z=([v_j]z)_j$ for $v\in\mathbf Z^d$. Take any sequence $v_i$ with first entry one. After subselection each integral row either annihilates every $v_i$ or annihilates only finitely many. Indeed diagonalize the countably many yes/no tests and discard a finite prefix for a basis of the subgroup of eventually vanishing relations. That subgroup is saturated. Its common kernel in $E^d$ is a connected subtorus $B$, by integral change of coordinates. The pushforwards of Haar probability on $E$ by $z\mapsto v_i z$ converge weakly to Haar on $B$. In coordinates on $B$, a nontrivial character is specified by two integral rows, at least one nonzero. Its average is eventually zero. Approximation by trigonometric polynomials proves convergence.

We will repeatedly use these consequences.

**Avoidance.** These curves cannot be contained infinitely often in varying proper closed sets of uniformly bounded degree in $B$, in a fixed projective embedding. The image measures would have a subsequence supported in the limit of those closed sets, a proper subset. Here and below use compactness of projective Chow varieties for fixed dimensions and degrees, passing to subsequences for the finitely many possible degree lists. Incidence is closed, so any compact region outside the limiting supports misses the sets eventually. Alternatively for avoidance, take hypersurfaces of bounded degree containing the closed sets but not $B$ and normalize their restrictions. Throughout, fibres of a fixed finite-type constructible family have closures of bounded degree by affine charts, finite Boolean decomposition and Bézout.

**Stabilizers.** For reduced divisors $R_i$ of bounded degree on $B$, after subselection the identity components of their translation stabilizers are the same subtorus $H$. One proof averages the integration current of each divisor over translations to obtain its translation-invariant semipositive $(1,1)$ form. Its cohomology class is integral, and its trace in a fixed polarization is bounded by degree. The forms therefore lie in a finite subset of a lattice. The kernel consists exactly of vectors tangent at all smooth divisor points. Indeed the value on a fixed complex direction is proportional to the integral of its squared normal projection over the smooth locus, by integrating the constant complementary volume form. Tangency everywhere is equivalent to preservation by the translation flow (first on the smooth locus for small times, then by analytic continuation). This identifies the kernel with the Lie algebra of the connected stabilizer. For the empty divisor take $H=B$.

Since $\operatorname{End}(E)=\mathbf Z$, the connected subtori of a power of $E$ are cut out by integral rows. Indeed by complete reducibility an abelian subvariety is the image of a rational idempotent, hence of an integral matrix after clearing denominators. Smith form now gives integral product coordinates $B=H\times Q$. In particular $R_i$ is the full inverse image of a divisor $R'_i$ on $Q$ with trivial connected stabilizer. Its degree is bounded, as is seen by slicing at a fixed point of $H$.

**Transverse hits.** Suppose $Q=E^q$ has positive dimension, the divisor $R'_i$ is as above, and $u_i z$ equidistributes on $Q$ with $\|u_i\|\to\infty$. Then along a further subsequence at least $c\|u_i\|^2$ distinct source points hit the smooth locus of $R'_i$ transversely, for some $c>0$.

To see this, arrange $u_i/\|u_i\|\to e$ and take a limiting effective divisor cycle $R'$, with multiplicities. The invariant form is constant along a subsequence and positive definite by the stabilizer assertion. It remains the same in the limit by continuity of cycle class in a Chow family. Thus some smooth point of the reduced support is transverse to $e$. Singular loci of $R'_i$ and loci of tangency to $u_i$ are contained in closed sets of dimension at most $q-2$ and bounded degree. For tangency, no component is invariant in direction $u_i$ for large $i$. Otherwise that component would contain a translate of $u_i E$ in contradiction to avoidance, which also holds for translates by the character argument. The degree assertion follows by differentiating local reduced hypersurface equations in the invariant direction. More explicitly one may use the universal effective divisor on the parameter spaces of bounded-degree divisors on the smooth variety $Q$, and the relative singular and directional derivative conditions in local trivializations. Equivalently stratify bounded cycle families to obtain reduced Cartier divisors before differentiating.

Avoid the limiting supports of these lower-dimensional sets when choosing the transverse point. For $q=1$ they are empty. A sufficiently small complex disc through that point parallel to $e$ has boundary disjoint from $R'$ and positive intersection number. On a fixed open ball of nearby centers, discs of the same radius parallel to $u_i/\|u_i\|$ meet $R'_i$ for all large $i$, by conservation of the local intersection number. For example, in a small polydisc use projection along the disc, with boundary clear of the cycles. The local sheets counted with multiplicity have constant positive total degree under convergence of cycles. All those hits are smooth and transverse by the avoidance of the lower-dimensional supports on this polydisc. A positive fraction of source centers map into the ball by weak convergence. Each hit accounts for centers in a disc of radius $O(1/\|u_i\|)$ in the source torus. Comparing areas proves the assertion. We need no uniform rate of equidistribution.

## 3. Putting the parameter lifts in a bounded family

Suppose the theorem fails. Choose successes in a single test with $\min(|x_i|,|y_i|)\to\infty$ and $b_i/|p_i|^2\to0$, where $p_i=x_i y_i$. For squaring use $(x_i,p_i)$ and $|x_i|\to\infty$. Include all auxiliary integers and take the subtorus $B$ of Section 2 for the vectors

$$
 v_i=(1,x_i,y_i,p_i,a_{i1},\ldots,a_{ir}).
$$

Here $z\in E$ in the first position is the splitting variable. Denote the first projection by $\tau$. By choosing any one $v_i$ as splitting, $B=E\times B_0$ with $B_0=\ker\tau$ a power of $E$. Negation acts on $B$.

We explain carefully why the finite choices in the test may be retained when we move the output. Work over the splitting curve, spreading the test on a nonempty invariant open of it. Pull the constant parameters back from affine charts of $\mathbf P^1$ to a power $L$ of an elliptic curve via a finite surjection, with trivial involution on $L$. Fix one lift $\ell_i\in L(\mathbf C)$ for each parameter tuple. As in *Finite lifts of elliptic integer codes cannot read multiplication*, §4, compactify the quasi-finite parameter space to a finite equivariant space over $B\times L$ by Zariski's main theorem. For equivariance take the graph into the product of the two translated compactifications and its reduced closure. Locally closed base restrictions can be included in the quasi-finite map. The chosen rational lifts give equivariant morphisms $f_i:E\to X$ by properness, over $(v_i z,\ell_i)$, generically in the given open.

We need the following consequence of the finite lift argument. After passing to a subsequence and lifting the maps to a normal projective subvariety model finite over $B\times L$, there is an action $\alpha$ of $B_0$ on the model inducing translation by $[m]b$ on $B$ and zero on $L$, for some fixed $m>0$. The action commutes with the involution in the sense $\sigma\alpha(b,h)=\alpha(-b,\sigma h)$.

Here are details. Choose a closed subset of minimal dimension containing the images of infinitely many of the maps, pass to an irreducible component with this property, and keep those maps. Their images escape every fixed proper closed subset eventually, meaning that they are not contained in it. The component is invariant by equivariance and minimality. Normalize it, discarding maps contained in the nonnormal locus, and lift uniquely on the dense open then by properness. The same escape property persists by finiteness. Write $X$ for this model and $F:X\to B\times L$ for its finite map.

By [Kawamata and Yamanoi in Javanpeykar–Rousseau, Theorems 3.8 and 3.9](https://arxiv.org/pdf/2010.02913#page=11), an étale Galois cover of $X$ is a bundle with translation structure group an abelian variety $T$ over a general-type base $Y$ finite over an abelian variety. Use a connected cover. By rigidity the action upstairs translates $F$ by a homomorphism from $T$ with finite kernel, of image $T_0$. The action descends to $X$. Indeed after translating two deck-related points, their projections to $X$ have the same image under $F$ and agree at translation zero. On a nonempty open where $F$ is étale onto its image the diagonal is open, giving equality on a dense open and then everywhere. The same argument gives equivariance on an invariant subgroup once the action is expressed by an inverse isogeny up to multiplication.

For clarity, the quotient by $T_0$ kills the bundle fibres. Thus the projected slopes of $(v_i z,\ell_i)$ in $(B\times L)/T_0$ are bounded. Indeed pull the maps to connected components of the étale pullbacks of the cover. Their genera and covering degrees are bounded. The maps to $Y$ escape its fixed exceptional subset for pseudo-algebraic hyperbolicity, since the image in $X$ of the inverse image of that subset is closed and proper. The resulting degrees to the quotient are bounded by an ample degree on $Y$, and degrees before pullback can only be smaller. If $Y$ is a point the projection is constant. An ample degree is a positive definite quadratic form on the lattice of homomorphisms from $E$, by integrating an invariant positive form. Hence the projected slopes take only finitely many values.

After another subselection all differences $v_i-v_j$ therefore map into $T_0$. Their images generate $B_0\times0$. Indeed otherwise in integral coordinates on $B_0$ some nonzero row takes a constant value on all the remaining slopes, contradicting the choice of $B$ after subtracting that constant times $\tau$. This proves the required action **on $B_0$**. The first coordinate has fixed slope one and need not be in $T_0$. Only the $B_0$ action is used. Restrict the inverse isogeny up to multiplication to $B_0$, giving $\alpha$ with the equivariance stated above.

Now choose a fixed vector $v_*$ from the sequence after fixing a residue class modulo $m$ in $B_0$ coordinates, and write $v_i=v_*+m w_i$, with $w_i$ integral in $B_0$. Then

$$
 q_i(z)=\alpha(-w_i z,f_i(z))
$$

lies over $(v_*z,\ell_i)$ and is equivariant. These $q_i$ belong to a finite-type family of maps because the pullbacks of an ample bundle via the finite map have constant degree. One can use graphs in a Hilbert scheme. The new maps $z\mapsto(z,w_i z)$ equidistribute on $E\times B_0$ by the same character test, since every persistent relation would give one on $B$.

Consequently we have a bounded family of parameter substitutions on $E\times B_0$ given by

$$
 (z,u)\longmapsto \alpha(u,q_i(z)).
$$

Its specialization at $u=w_i z$ is the chosen lift. On a nonempty negation-invariant Zariski open $U_i$ (intersect with its translate if necessary) we have the specified curve families pulled back from the test, and the original source curve is generically in $U_i$. The data vary in finite type, including the open conditions. Most importantly, replacing $w_i$ by $w_i+k w$ for an integral direction $w\in B_0$ changes the original codes by $mk w$ and preserves descent. This is a statement about the whole finite lift, not just its count.

## 4. The boundary seen by a witness

On $U_i$ take the integral first homology local systems of the Jacobians. For every genus-one factor also take the following finite local system. Choose a relative line bundle of degree $N>0$ from a projective embedding. On the curve $X$ with Jacobian $J$ it gives the map

$$
 q:X\longrightarrow J,\qquad P\longmapsto [\mathcal O(NP)\otimes\mathcal L^{-1}].
$$

It is multiplication by $N$ up to translation after choosing an origin. Thus $q^{-1}(0)$ is finite étale over the parameter base, a torsor under $J[N]$. Use the pullback of the original line bundle, so all this data descends to $K$ on the slices below. Work on the parameter space of the original families before pulling back, with a finite subdivision if necessary for the embedding.

Let $R_i$ be the reduced union of boundary divisors around which at least one of these local systems has nontrivial meridian action. This includes finite nonidentity actions. It has uniformly bounded degree, as the full boundary does. All local systems extend to the complement of $R_i$ in $E\times B_0$. Indeed the kernel of the map of fundamental groups from $U_i$ to this larger open is normally generated by the omitted meridians, by transversality of bounding discs as in [the monodromy lemma](Higher/Proof.md). This extension step matters when a source curve runs through intersections with other deleted loci.

**Local consequence.** Every smooth transverse hit on $R_i$ by the source graph $(z,w_i z)$ lies over a bad Jacobian place on the $t$-line. Its small loop acts as a meridian even if the hit also belongs to deleted sets outside the selected divisor components. If all Jacobians have good reduction there, they retain it over the splitting curve. Thus homology monodromy is trivial, and the finite systems have trivial inertia too. Indeed the successful point of each genus-one factor identifies the finite fibre with the $N$-division points of an element of $J(\mathbf C((s)))$, up to a sign, where $s$ is a local parameter. An abelian scheme over $\mathbf C[[s]]$ has divisible sections and split $N$-torsion, by properness and finite étaleness of multiplication in characteristic zero over a strictly henselian ring. The analytic permutation around the puncture agrees with the inertia permutation, equivalently by local Puiseux expansions. This contradicts the definition of $R_i$. Each place downstairs accounts for at most two hits.

Use Section 2 on $E\times B_0$ to fix the connected stabilizer $H$ of $R_i$ along a subsequence. Let $W=H\cap(0\times B_0)$, using its identity component. Write $w$ for an integral vector defining a homomorphism $E\to W$.

**Translation consequence.** Suppose $w$ does not change the two input coordinates in the original codes. It cannot change the output either. Fix one of the successes. Allow the auxiliary parameter $u$ to move from $w_i z$ to $w_i z+w v$ with $v\in E$. Over the generic $z$ this line in the group misses $R_i$ entirely by translation invariance. Negating $z$ and $v$ gives the descent involution. Over $K$ it is a family over an open of the twist $D$ containing $v=0$, where $v$ now denotes the descended variable. In particular the chosen section at the origin is defined over $K$.

The integral homology systems and the finite systems on this punctured elliptic parameter curve factor through its unpunctured fundamental group. To check the complex monodromy hypothesis over a characteristic-zero parameter field, take for each fixed $i$ a finitely generated field of definition including the needed coefficients, and realize the splitting variable by a complex point generic over that field. The graph generically avoids the boundary and the whole line avoids $R_i$ there. Restriction of the extended systems gives the claimed factorization.

Apply [the monodromy lemma](Higher/Proof.md) to the curves of genus at least two and the polarized Jacobians of genus-one curves. Pullback by a common multiplication map on $D$ makes those families constant over $K$, with the identity identification at zero. A further multiplication kills the finite permutation actions as well, since they factor through a rank-two lattice. The finite covers then become constant over $K$ with their fibre at zero. Indeed the geometric connected components of a cover with trivial geometric monodromy map isomorphically to the base, and Galois permutes them as on that fibre. This identification respects the action of the now constant torsion group by uniqueness from the fibre at zero. A genus-one curve itself is recovered as the contracted product of $q^{-1}(0)$ with $J$ via $J[N]\subset J$, by sending a pair to its sum under the torsor action. Thus it too becomes constant as a family over the pulled-back open.

The original successful point gives a constant section on this new open. It belongs to the required joint open at zero, hence away from at most finitely many points of the parameter curve. The distinct codes $P_k$, $k\in\mathbf Z$, therefore give infinitely many successes. The original slopes have changed by $m$ times a fixed positive multiplication factor times $k w$, with the constants unchanged. If the output varies while the inputs do not, this contradicts soundness. This proves the translation consequence, also with just one input for squaring.

## 5. Recovering the speed of the output

Use integral product coordinates for the quotient $Q=(E\times B_0)/H$, and write $u_i$ for the projection of $(1,w_i)$. The original coordinates are linear forms on this lattice before quotienting, since
$$
 (j,w)\longmapsto jv_*+m w
$$
recovers the original vector when $j=1$ and $w=w_i$. By the translation consequence, the output form vanishes on the simultaneous kernel of the first coordinate, the input forms and the projection to $Q$. This statement on integral vectors also holds over $\mathbf Q$ by clearing denominators. Hence the output form is a fixed rational linear combination of those rows. In particular

$$
 |p_i|\le C(1+|x_i|+|y_i|+\|u_i\|)
$$

for a fixed $C$, omitting $y_i$ for squaring. Since the input terms are $o(|p_i|)$, the quotient has positive dimension and $\|u_i\|\gg |p_i|$. The projected curves equidistribute. Section 2 gives $\gg |p_i|^2$ smooth transverse hits on the quotient divisor, which pull back to smooth transverse hits upstairs because the divisor is a full inverse image. Section 4 implies $2b_i\gg |p_i|^2$, contradicting our sequence. This proves the theorem.

### Consequences and limits

The result applies in particular to witnesses given by any fixed separated finite-type map with geometric fibres of dimension at most one. Use the decomposition in *A restriction on the geometry of multiplication witnesses*, §1, into opens of smooth projective models after finite étale parameter choices on locally closed strata. For a point or a genus-zero curve the open has a rational point over the lifted parameter by infinitude and Tsen's theorem, so only the finite test remains. The bound for a witness in this description concerns the Jacobian of the **piece containing it**. A singular solution at the intersection of components is not silently counted as a smooth point on a normalization.

An individual input at which the method predicts many bad places need not be insoluble. For example the nonconstant pullback of a fixed family by multiplication by $n$ on the splitting curve can have order $n^2$ bad places. The estimate permits exactly this scale. It does not exhibit a family realizing multiplication, decide arbitrary solvability, or exclude another coding of the integers.

## 6. A general bound for finite-valued relations

In fact take any fixed number of integer inputs $n$, one integer output $p$ and the same witness format. Assume each input has finitely many possible outputs. It suffices even that no output fibre contain all but finitely many terms of a nonconstant two-sided arithmetic progression.

**Theorem.** There are a nonempty finite list $\mathcal F$ of rational affine forms in the inputs and a constant $C$ such that every success satisfies
$$
 \min_{\ell\in\mathcal F}|p-\ell(n)|\le C\sqrt b .
$$

**Proof.** First use $\sqrt{1+b}$ on the right. If this fails, enumerate all rational affine forms and choose the $i$th success at distance greater than $i\sqrt{1+b_i}$ from each of the first $i$ forms. Apply Sections 2–4 verbatim with all inputs in place of $x,y$. The translation consequence holds because a direction changing only the output among displayed coordinates would give a cofinite arithmetic progression in the output fibre. The linear algebra of Section 5 now gives on the subsequence
$$
 p_i=\ell_0(n_i)+L(u_i)
$$
for a fixed rational affine form and a fixed linear form on quotient coordinates. Thus $\|u_i\|/\sqrt{1+b_i}$ tends to infinity. Transverse hits give $b_i\gg\|u_i\|^2$, a contradiction. For $b\ge1$ absorb a factor $\sqrt2$. For $b=0$ the discrepancy from one of the finitely many forms is bounded and has bounded denominator on the integer lattice. Adjoin the finitely many corresponding constant shifts of those forms. This proves the assertion.

For example, even a sound test for $p=\lfloor\sqrt2 n\rfloor$ must pay $\gg n^2$ bad places along unbounded inputs, since every fixed rational slope differs from $\sqrt2$. The hypothesis concerns the relation after existential projection. A relation with an unrestricted output can simply ignore its output code.

## 7. Moving groups of arbitrary dimension

The finite-valued theorem also permits additional factors that are torsors under varying abelian schemes of fixed dimensions. Count the bad places of those acting groups in the same union. Here are the necessary changes.

* On finitely many locally closed parameter parts, choose a polarization of the abelian scheme and a map $q$ from the torsor to the group equivariant for multiplication by a fixed $N>0$. The latter follows by the trace-of-an-origin construction of [the elliptic note, §8](Elliptic/Proof.md), which works over each parameter function field, followed by spreading. For a polarization, spread a projective embedding of the generic group and its ample line bundle, and repeat on the remainder. Partitions can be made before the finite-lift argument.
* Include the homology system and the finite $q^{-1}(0)$ as in Section 4. The local obstruction is unchanged for abelian schemes of any dimension.
* The monodromy lemma works for any fixed polarization type. In a real symplectic basis the period domain remains Siegel space, so the same bounded holomorphic map argument yields a constant **marked** period map upstairs. The monodromy preserving the integral polarized lattice and this point belongs to a finite group, being discrete in a compact group. Pullback by a suitable multiplication kills it since it factors through the lattice of the parameter torus. The marked complex tori then have a global analytic polarized identification with the fixed fibre, normalized at zero. To see algebraicity, use the relative scheme of polarized group isomorphisms. Its graphs have fixed Hilbert polynomial for the sum of the two polarizations, by Riemann–Roch on abelian varieties. It is of finite type by the graph construction, imposing the homomorphism and polarization identities. Analytically the local marked identifications make its reduced space a finite covering, since the automorphism group of a polarized fibre is finite. The analytic section picks a connected component of degree one. Connected components of complex varieties agree with their analytic connected components, and this component maps isomorphically to the base by the quasi-finite birational theorem over the smooth base. The normalized identification descends by uniqueness as in the monodromy lemma. The contracted-product argument now applies unchanged.
* One may further replace a torsor by a homogeneous space of a connected algebraic group with its abelian torsor quotient, and allow a joint open condition. Stratify and spread the quotient diagrams of [the sections note, §2](Sections/Proof.md) from generic points, with smooth maps and geometrically transitive connected linear groups on fibres. The orbit condition is constructible by elimination, so shrinking and induction suffice. Project the joint open by the product of the smooth quotient maps. Each nonempty open in a fibre over rational data has a rational point by the rational connectivity argument there, also for products. Consequently this replacement preserves successful parameter tuples, counting bad reduction for the resulting abelian groups. Arbitrary extra closed equations on the homogeneous factors are not included.

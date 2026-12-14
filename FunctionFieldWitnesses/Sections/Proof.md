# The Picard-number content of homogeneous spaces over the rational function field

## 1. Scope and statement

Write $k=\overline{\mathbf Q}$, $F=k(t)$ and $K=\mathbf C(t)$. The parameter $t$ is named. Consider the following three computational problems.

* **Surface rank.** Compute the geometric Picard number of a smooth projective integral surface over $k$.
* **Homogeneous opens.** Decide whether an open subvariety of a homogeneous space of a connected algebraic group over $F$ has a $K$-point. The group, geometrically transitive action and open are given. Stabilizers may be disconnected.
* **Jacobian twists.** Decide whether a torsor under a Jacobian over $F$, obtained by twisting by a cocycle in its two-torsion, has a $K$-point. We may restrict to Jacobians of generic curves of pencils on smooth projective surfaces, with a section.

**Theorem.** The three problems have the same Turing degree. In the direction from homogeneous opens to surface rank, **one rank query** suffices, with the surface determined before any answer is needed. In the other direction a computable finite nonadaptive list of Jacobian twists suffices. Thus the latter restriction already contains the full difficulty of homogeneous opens. No bound on the dimensions of the groups or spaces is imposed.

Consequently this part of the named-parameter problem is decidable assuming the divisor Tate conjecture for smooth projective surfaces over number fields. The upper algorithm is unconditional whenever the required rank is computable, including when the auxiliary surface is a K3 surface. The statement does not require the Tate conjecture to establish the equivalence.

The result combines the Picard-number reduction through Jacobian two-coverings with a converse for arbitrary homogeneous opens. The extra issues are division in an abelian quotient, infinite constant families of points, and the possibility that **all** rational points lie on the removed boundary.

All input data are finite equations with algebraic numbers specified by isolating data. A finite-type $F$-scheme has an $F$-point if and only if it has a $K$-point. For the reverse implication choose an affine chart and specialize the finitely many coefficients of the rational functions in a solution to $k$, inverting a nonzero coefficient of every denominator first. This uses the Nullstellensatz. We work over $F$ below.

These decision problems reduce to [ProofAtlas problem 276](https://www.proofatlas.ai/open-problems/) by affine charts and inverse variables for inequations. For a single polynomial use that $a^2-tb^2=0$ in $K$ forces $a=b=0$, and products give disjunctions after introducing separate variables. To eliminate algebraic coefficients use one primitive element and its minimal polynomial. Its possible roots in $K$ are constants and the conjugate systems are equisolvable by automorphisms fixing $t$. The theorem leaves the unrestricted polynomial problem open.

## 2. Reducing to opens of abelian torsors

Let $X$ be homogeneous under $G$, and $U\subset X$ open. By [Chevalley's theorem](https://math.stanford.edu/~conrad/papers/chev.pdf), $G$ has a connected normal affine subgroup $L$ with abelian quotient $A_0$. Over an algebraic closure choose a point with stabilizer $H$. The image $B$ of $H$ in $A_0$ is a closed subgroup independent of the point, by commutativity. It descends to $F$. Put $A=A_0/B$.

The map $G/H\to A$ over the algebraic closure changes by translation on changing the point. These translations give a descent datum, hence an $A$-torsor $T$ and a map $p:X\to T$ over $F$. Indeed the equivariant maps agree up to unique translations, which satisfy the cocycle condition by uniqueness. The data are defined over a finite Galois extension and descent is effective for these projective varieties. Each geometric fibre is one $L$-orbit because the inverse image of $B$ in $G$ is $LH$. The map is smooth by generic smoothness and homogeneity.

Consequently $p(U)$ is open and

$$
U(F)\ne\varnothing\quad\Longleftrightarrow\quad p(U)(F)\ne\varnothing.
$$

For the reverse direction take an $F$-point of the image. Its fibre is geometrically unirational, being dominated geometrically by a connected linear group in characteristic zero. A smooth projective birational model is rationally connected. By [Graber–Harris–Starr](https://arxiv.org/abs/math/0109220) and the density theorem of Kollár–Miyaoka–Mori, as summarized in [Hassett–Tschinkel, page 1](https://math.nyu.edu/~tschinke/papers/yuri/08logFano/LFDnew12.pdf), its rational points are dense over $K$. Thus there is a point in the common open mapping to $U$, and specialization gives one over $F$.

One need not compute a quotient functor algorithmically. Enumerate finite presentations of a connected affine subgroup $L$ of $G$, an abelian variety $A$, a projective $A$-torsor $T$ and a smooth surjection $p:X\to T$ whose geometric fibres are single $L$-orbits. The stated properties can be checked by polynomial identities, smoothness and geometric elimination. One can present morphisms on finite affine covers, including the inverse witnessing the torsor isomorphism. The existence argument ensures termination. Compute $p(U)$ by elimination.

The same reduction works for a supplied smooth surjection to an abelian torsor with geometrically integral fibres admitting rationally connected smooth projective models, as a promise on every fibre. An extra closed incidence constraint inside those fibres would require a separate argument.

## 3. Finding enough generators from one surface

Suppose $A/F$ is an abelian variety of positive dimension $g$. For dimension zero the torsor is a point. Choose a smooth projective geometrically integral curve $C\subset A$ through the identity $O$ so that addition $C^g\to A$ is surjective. For $g=1$ use $C=A$. In higher dimensions take a smooth complete intersection of sufficiently ample general divisors through $O$ by Bertini. It generates $A$ because any nonconstant quotient pulls an ample divisor back to a divisor of positive degree on $C$ (intersect a nonzero effective pullback with the ample powers). The dimension of the successive sums increases until reaching $A$, since equality at one step makes the previous sum stable under translation by $C$. Alternatively enumerate curves and verify the stated conditions. Compare [Milne, Jacobian Varieties, Theorem 10.1](https://www.jmilne.org/math/CourseNotes/AVc.pdf#page=122).

Let $J=\operatorname{Jac}(C)$, and let $v:J\to A$ be induced by inclusion, acting on degree-zero divisors by summing the signed points with multiplicity. A computable integer $m>0$ satisfies

$$
[m]A(F)\subset v(J(F)).
$$

In fact each fibre of $C^g\to A$ has a closed point of degree at most a computable $b$. Embed its graph in a product of projective spaces. Fibre equations of uniformly bounded degree give a uniform bound by projective Bézout on the sum of degrees of the reduced irreducible components. Intersect the top-dimensional part with a general complementary linear space over the infinite field $F$. The resulting finite nonempty reduced support has degree at most this bound, so one closed point suffices. For a fibre over $P$ take the sum of the $g$ coordinates over the residue field of such a point, then take all conjugates of the resulting divisor on $C$ and subtract its degree times $O$. Its image is $[d]P$ for the residue degree $d$. Take $m=b!$.

Spread out $C$ to a smooth projective surface $S$ with a morphism $S\to\mathbf P^1_k$ having this generic fibre, by projective closure and resolution. Ask for $\rho(S)$. Use [Poonen–Testa–van Luijk, Theorem 8.33(b)](https://math.mit.edu/~poonen/papers/compute_ns.pdf) on a number-field model to obtain divisors $D_i$ generating the entire geometric Néron–Severi group, **including torsion**. Their Remark 8.34 and Theorem 8.38 give the conditional and K3 assertions of §1. Write

$$
P_i=v([D_i|_C-\deg(D_i|_C)O]),\qquad
D=v(\operatorname{res}\operatorname{Pic}^0(S)(k)).
$$

Here restriction of an algebraically trivial line bundle gives a point of $J(F)$. This subgroup $D$ is divisible. Since $C$ has a rational point, $J(F)$ consists of degree-zero divisor classes on $C$. Every divisor extends by closure in the regular surface. Subtracting the $D_i$ modulo algebraic equivalence proves

$$
v(J(F))=D+\sum_i\mathbf Z P_i.
$$

For every tuple $0\le r_i<m$, list all $F$-points $Q$ with $[m]Q=\sum_i r_iP_i$. This is a finite scheme computation. Adjoin these points to the $P_i$, obtaining a list $R_1,\ldots,R_h$. Then

$$
A(F)=D+\sum_{j=1}^h\mathbf Z R_j. \tag{1}
$$

Indeed write $[m]P$ as above, divide the integer coefficients with remainder by $m$, and divide the $D$ term inside $D$. Subtract the two quotients from $P$ to obtain a point of the finite list. No height search for a basis of $A(F)$ is required.

## 4. Testing the constant image

For any closed algebraic subgroup $H\subset A$ over $F$ we can decide whether $D\subset H(F)$. Here is a construction that avoids an oracle for the constant trace.

Use [Poonen–Testa–van Luijk, Lemma 8.29](https://math.mit.edu/~poonen/papers/compute_ns.pdf) with numerical class zero and $e=1$. Apply part (c) over a number-field model, since that algorithm takes a finitely generated ground field, and then base change the computed schemes and universal family to $k$. After a computable divisor shift $M$ the scheme of effective divisors obtained this way covers all the shifted numerically trivial classes. Select the connected component $V$ containing an effective representative $M_0$ of $M$, obtainable by linear systems. By the connected-component assertion of that lemma, the divisors $Z$ parametrized by $V(k)$ have classes exactly $M+\operatorname{Pic}^0(S)(k)$. Selecting the component removes any ambiguity from torsion in the Néron–Severi group.

Over $F$ the map

$$
V_F\longrightarrow A,\qquad Z\longmapsto
v([(Z-M_0)|_C])
$$

is a morphism by restriction of the universal line bundle followed by the induced map of Picard varieties. Its image on $V(k)$ is $D$. To test containment it suffices to test the generic point of each reduced irreducible component. Indeed $V(k)$ is Zariski dense even after extension to $F$ (expand a polynomial identity in linearly independent coefficients over $k$). At the generic point the computation simply restricts the universal divisor and sums its points in $A$, subtracting the fixed divisor. The restriction is proper there since the divisor is defined over the parameter function field over $k$ before adjoining the independent $t$. All operations take place over explicit finitely generated fields, using finite extensions to split zero-cycles if necessary. Thus the test is effective.

## 5. Deciding a torsor and an open in it

Pick $z\in T(L)$ over an explicit finite Galois extension $L/F$ by enumeration. Let $n=[L:F]$ and set $a_\sigma=\sigma z-z\in A(L)$. Put $b=\sum_\sigma a_\sigma$. The cocycle identity gives $\sigma b=b-na_\sigma$.

**Finite test for a base point.** For each $P=\sum_j e_j R_j$ with $0\le e_j<n$, solve the finite system

$$
[n]Q=b+P,\qquad Q\in A(L),\qquad
\sigma Q-Q=-a_\sigma\quad(\sigma\in\operatorname{Gal}(L/F)).
$$

List the $L$-rational points in the finite division fibre first. Success gives $y=z+Q\in T(F)$. Conversely if $z+Q$ is rational then $[n]Q-b\in A(F)$. By (1) and divisibility of $D$, subtracting a suitable $F$-point from $Q$ puts this invariant difference in the displayed list. Thus failure proves emptiness.

**The removed boundary.** Once $y$ is found, translate the desired open to an open $W$ in $A$. Run two searches in parallel.

1. Enumerate $A(F)$ until a point belongs to $W$.
2. Enumerate closed algebraic subgroups $H\subset A$ over $F$, allowing disconnected ones, until $H$ contains all $R_j$ and $D$ and misses $W$ geometrically. These are the tests of §4 and geometric elimination.

By (1) the second certificate excludes the first. If the first fails, the Zariski closure of $A(F)$ in $A$ is a subgroup defined over $F$ contained in the closed complement of $W$. It occurs in the second search. This proves termination and completes the upper reduction.

## 6. Recovering the rank from finitely many twists

For completeness we give the reverse argument. Using the full unramified cohomology of an open base allows us to avoid computing component groups or imposing local conditions at bad fibres.

Let $X/k$ be a smooth projective integral surface. Choose a pencil in a sufficiently high very ample power with smooth geometrically integral generic curve of genus $g\ge1$ and transverse nonempty base locus. These are effective open conditions and existence follows by Bertini and adjunction. Blow up the $b$ base points, producing a surface $S\to\mathbf P^1$ with generic curve $C/F$ and a section $O$ from an exceptional divisor. Then $\rho(S)=\rho(X)+b$. Let $m_v$ count the irreducible components of the fibre over $v$, and let $q=h^1(S,\mathcal O_S)$. Both $q$ and the finite sum $\sum_v(m_v-1)$ are computable by coherent cohomology and fibre decomposition. The fibres are connected by Stein factorization.

Put $J=\operatorname{Jac}(C)$, $D_0=\operatorname{res}\operatorname{Pic}^0(S)(k)$ and $N=J(F)/D_0$. Restriction gives

$$
\operatorname{Pic}(S)/\langle\text{vertical primes}\rangle
\simeq\operatorname{Pic}(C)=\mathbf Z[O]\oplus J(F).
$$

For surjectivity take closures. For the kernel subtract the divisor of a function on the generic curve, which is also a rational function on the surface. The vertical primes span a space of dimension $1+\sum_v(m_v-1)$ in $\operatorname{NS}(S)\otimes\mathbf Q$. Indeed within a fibre the intersection form has kernel precisely its multiplicity vector by the fibre intersection lemma. A numerically trivial vertical combination must therefore be a sum of rational multiples of whole fibres, with coefficients summing to zero by intersection with a section. All fibres are linearly equivalent. It follows that $N$ is finitely generated and

$$
\rho(S)=2+\sum_v(m_v-1)+\operatorname{rank}N .
$$

Restriction of $\operatorname{Pic}^0(S)_F$ to $J$ has finite kernel. The blow-up preserves $\operatorname{Pic}^0$, and on the original surface this is restriction to a smooth ample curve after base extension. The tangent map on $H^1(\mathcal O)$ is injective by the divisor sequence, Serre duality and Kodaira vanishing. Every geometric point of the finite kernel is torsion and is therefore constant. Thus $D_0$ is the group of $k$-points of an abelian variety of dimension $q$ up to the indicated finite quotient. It is divisible, with $\dim_{\mathbf F_2}D_0[2]=2q$.

Applying multiplication by two to $0\to D_0\to J(F)\to N\to0$ now gives

$$
\boxed{\rho(X)=2+\sum_v(m_v-1)-b+
\dim_{\mathbf F_2}(J(F)/2J(F))-\dim_{\mathbf F_2}J(F)[2]+2q.} \tag{2}
$$

Indeed $J(F)/2J(F)=N/2N$ and $N[2]=J(F)[2]/D_0[2]$. Keeping the $2q$ correction handles irregular surfaces.

### A finite list with a computable stopping rule

An explicit model of $J$ with its group law can also be found by enumeration. Seek a $g$-dimensional abelian variety and pointed map from $(C,O)$ for which addition on $C^g$ is dominant and generically has degree $g!$. The true Jacobian has this property by Riemann–Roch and the birational Abel map on the degree-$g$ symmetric power. Conversely the universal property gives a surjective homomorphism from the true Jacobian. The degree test forces degree one, hence an isomorphism. The conditions are effective by generic degree computation. In particular $d=\dim_{\mathbf F_2}J(F)[2]$ is computable from a finite scheme.

Spread $J$ out as an abelian scheme over $U=\mathbf P^1_k\setminus\Sigma$, with $s=|\Sigma|\ge1$, by shrinking to an explicit good open. Write $M=J[2]$ on $U$. The natural map

$$
H^1_{\mathrm{et}}(U,M)\longrightarrow H^1(F,M)
$$

is injective because a section of a finite étale torsor at the generic point extends over the normal base. The Kummer image of $J(F)/2J(F)$ lies inside this group. Indeed sections extend over $U$ by properness and division by two is finite étale there.

The dimension of this finite space is

$$
e=2g(s-2)+d.
$$

To see this, extend the algebraically closed constants to $\mathbf C$ and use the finite-cover comparison theorem. The punctured sphere retracts to a wedge of $s-1$ circles. Cocycles on the free group are arbitrary lists of $s-1$ vectors in the $2g$-dimensional module. Coboundaries have dimension $2g-d$ because the invariants are $J(F)[2]$. Equivalently one can use the free profinite group in characteristic zero, since all coefficient and torsor data are finite.

Here is an enumeration requiring no certified numerical monodromy calculations. Compute a splitting field for the finite module $M$. Enumerate finite Galois extensions containing it, unramified over $U$, and all crossed homomorphisms to $M$. Ramification is decidable by normalization of the base curve and checking étaleness above $U$. Compare two classes by inflating to the compositum and testing the finite coboundary equations there. These tests are exact because both actions factor through that finite quotient. Every class on $U$ occurs by the finite étale description of the module and its torsors. Stop after $2^e$ distinct classes.

For each class $a$ represented over $L/F$, twist $J_L$ by the descent action $Q\mapsto a_\sigma+\sigma Q$. This is a Jacobian torsor $T_a$ over $F$. It can be presented directly as the closed locus of the equations $Q=a_\sigma+\sigma Q$ in the restriction of scalars of $J_L$ to $F$. After splitting $L$ these equations identify all factors with translates of one chosen factor. Restriction of scalars is effective by expressing coordinates in a field basis on affine charts, or by descending the product of the conjugate projective embeddings with its Segre polarization.

By the Kummer sequence, $T_a(F)\ne\varnothing$ precisely when $a$ is in the image of $J(F)/2J(F)$. Equivalently, such a $Q$ has $[2]Q\in J(F)$ with the prescribed Kummer class, since the sign on two-torsion is immaterial. Thus the number of positive answers is $2^{\dim_{\mathbf F_2}J(F)/2J(F)}$. Formula (2) recovers the surface rank.

In particular for an input threshold $h$ the test $\rho(X)\ge h$ is a **single** existential polynomial test over $K$ with $t$ named. By (2) it asks whether at least a computable number of these finitely many torsors have points. Expand this monotone threshold as a finite disjunction of conjunctions and apply §1. There is no polynomial size assertion.

## 7. Boundary of the result

The open condition in §5 is essential to the argument. Avoiding a closed boundary can be certified by the algebraic subgroup closure of all points. Hitting an arbitrary closed subset cannot be tested by that closure. In fact permitting arbitrary closed subsets of homogeneous spaces would already include every affine polynomial system, by using additive groups acting on themselves.

The equivalence identifies a higher-dimensional class governed by divisor computations. It does not establish that surface rank is computable in general, that these tests can encode integer multiplication, or that arbitrary rational sections over the projective line admit an effective search bound.

## 8. A limitation on replacing open conditions by proper witnesses

One might try to eliminate the open condition by adding auxiliary variables and making the witness space proper over the tested parameters. Even the elementary test of being nonzero obstructs that particular strategy.

**Proposition.** Let $f:X\to Y$ be a proper morphism of varieties over $K=\mathbf C(t)$. Let $P$ be a complex variety and $y:V\to Y$ a morphism on an open $V\subset P_K$ containing every base-changed complex point of $P$. Then

$$
\{p\in P(\mathbf C): y(p)\in f(X(K))\}
$$

is a countable union of Zariski closed subsets of $P(\mathbf C)$. If $P$ is irreducible and this set contains a nonempty complex Zariski open, it is all of $P(\mathbf C)$.

**Proof.** Pull back to $V$. It suffices to handle a projective morphism. Indeed by [Chow's lemma](https://stacks.math.columbia.edu/tag/02O2) each integral component of the proper source has a projective modification over the base which is an isomorphism on a dense open of that component. Cover the reduced closed remainder by the same argument in smaller dimension. This yields finitely many projective sources whose maps jointly cover all rational points, since on each selected open a rational point lifts by an isomorphism.

For a closed subvariety of $V\times\mathbf P^a_K$, fix $d\ge0$ and parametrize projective coordinates by $(a+1)$ polynomials in $t$ of degree at most $d$, with coefficients in $\mathbf C$, up to simultaneous constant scaling. This is a projective space over $\mathbf C$. **Allow common factors.** Every such tuple represents a $K$-point of projective space, since the tuple is not identically zero.

The incidence of a parameter $p$ and a coefficient tuple giving a point in the required fibre is closed on complex points. In detail, on an affine chart of $P$, cover $V$ there by finitely many principal opens over $K$. Each such open induces an open on complex points, since nonvanishing of a polynomial in $t$ after clearing denominators means that some coefficient is nonzero. These induced opens cover the complex chart by hypothesis. In each one substitute the coordinate tuple into homogeneous defining equations, clear denominators valid on the open, and equate all coefficients of $t$ to zero. These are closed conditions relative to that open times the projective coefficient space. They agree on overlaps. Projection is closed by properness of the coefficient space. The union over $d$ gives the claimed set. Finally a nonempty open of an irreducible variety over $\mathbf C$ cannot be covered by countably many proper closed subsets, for example by taking a point generic over a countable field of definition for all the subsets.

**Consequences.** No proper morphism to $\mathbf A^1_K$ has image on rational points equal to $K^\times$. On the constant line the image would be $\mathbf C^\times$. Nor can such an image equal the valuation ring at $t=0$. Use the family $1/(t-s)$ on the parameter line with coordinate $s$, deleting the point $s=t$ over $K$. This deletes no complex parameter. The desired locus is again precisely $s\ne0$. These exclusions concern uniform proper presentations of relations. They impose no restriction on general affine existential definitions or on reductions between decision problems which need not preserve parameters.

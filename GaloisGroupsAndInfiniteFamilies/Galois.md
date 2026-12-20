# Splitting fields of closed points on curves

## 1. Maximal Galois groups and independence

Let $C$ be a smooth projective geometrically integral curve of genus $g$ over a number field $K$. Fix an algebraic closure $\overline K$. For each closed point $x$ of degree $d$, let $T_x\subset\overline K$ be the normal closure of its residue field. Write $G_x\le S_d$ for $\operatorname{Gal}(T_x/K)$ acting on the $d$ geometric points over $x$, up to permutation conjugacy. Call $x$ primitive if this action is primitive, equivalently if the residue field has no proper intermediate field. We include the degree-one action.

**Theorem 1.** For each positive $d$ there are a finite set $S_d^0$ of degree-$d$ points and a finite list of triples
$$
               (\Gamma\le S_d,\ F/K,\ q: \Gamma\twoheadrightarrow
                          \operatorname{Gal}(F/K)),
$$
where $\Gamma$ is transitive and $F\subset\overline K$ is finite Galois, with the following properties.

1. For every degree-$d$ point $x$ outside $S_d^0$ some triple satisfies $F\subseteq T_x$ and, after labelling, $G_x\le\Gamma$ with $q|_{G_x}$ equal to restriction to $F$.
2. For every triple and every finite extension $M/F$ in $\overline K$, infinitely many degree-$d$ points realize that triple with equality $G_x=\Gamma$ and with $T_x$ linearly disjoint from $M$ over $F$.

In particular, the maximal groups under containment up to conjugacy are read off from the list and the individual points of $S_d^0$. For the maximal groups occurring infinitely often one uses only the list. Both assertions also work for any property preserved by passing to a larger transitive subgroup. Examples are primitivity, multiple transitivity of specified order, containing $A_d$ and being $S_d$. If no triple has the property, all points with the property are obtained by filtering $S_d^0$.

Our subject is the Galois closure. Independence of residue fields alone need not imply independence of their normal closures. For related questions see [Viray and Vogt on parametrized points](https://arxiv.org/abs/2406.14353), [Khawaja and Siksek on a single source for primitive points under additional hypotheses](https://arxiv.org/abs/2401.03091), and [Balçik, Chan, Liu and Viray on fields in linear systems](https://arxiv.org/abs/2503.07846). The triples here may involve several families, including families parametrized by positive-dimensional abelian varieties.

**Theorem 2.** The conclusions of Theorem 1 are unconditional. The data can be computed uniformly for all $d$, with a finite rule for the tail, conditional on the following two statements.

* **Finiteness.** Every abelian variety over a number field has finite Tate–Shafarevich group. This is the assertion of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 1.1, December 19, 2026 edition.
* **Effective non-density.** For a positive-dimensional smooth projective geometrically integral variety of general type over a number field one can compute a proper closed subset containing its rational points. This follows from OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, December 11, 2026 edition. Take the empty boundary, degree bound one, tolerance one, the canonical bundle as big line bundle with identical height presentations on both sides, and a prescribed constant strictly below the negative normalized log discriminant of the ground field. Cancellation rules out every rational point outside the resulting exceptional set.

For $g\le1$ the computation in Theorem 2 needs only finiteness. For arbitrary $g$, writing $I$ for the index, there are no degree-$d$ points unless $I\mid d$. For every $d\ge 2g+3$ divisible by $I$ the single triple $(S_d,K,1)$ with empty exceptional set suffices. In particular the existence and infinitude of primitive points are conditionally decidable in every degree without input of a rational point or generators of the Jacobian. The assertion about effective non-density is used only for the algorithm and the separate refinement in Section 6.

## 2. Maximum compositum degrees

For a finite extension $L/K$ in $\overline K$ and prescribed positive degrees $d_1,\ldots,d_s$, let $D_L(d_1,\ldots,d_s)$ be the largest value
$$
                     [L T_{x_1}\cdots T_{x_s}:L]
$$
for distinct closed points of the specified degrees. Take the value zero if there is no such tuple.

**Theorem 3.** At position $i$ choose any triple of degree $d_i$ or the triple $(G_x,T_x,\mathrm{id})$ of an exceptional point $x\in S_{d_i}^0$. The ordinary triples may be repeated, but each exceptional point may be used at most once. Then
$$
 D_L(d_1,\ldots,d_s)=
 \max [L F_1\cdots F_s:L]\prod_{i=1}^s |\ker q_i|.
$$
The same formula holds with an independently prescribed upward-closed property of the transitive permutation group at each position, retaining only eligible triples and exceptional points.

*Proof.* In any actual tuple insert the guaranteed subfields $F_i$ first. The remaining contribution from each $T_{x_i}$ is at most $|\ker q_i|$. For equality, start with the full compositum $L F_1\cdots F_s$. It already contains all reserved exceptional splitting fields. At each remaining position apply Theorem 1 with $M$ equal to the current compositum, avoiding all reserved and previously used points. Each choice increases the degree by precisely its indicated factor. $\square$

For $L=K$ the possible joint groups are dominated, with equality attainable, by the following subgroups of $\prod_i\Gamma_i$. Keep precisely those tuples whose images under the $q_i$ arise from a single automorphism of $F_1\cdots F_s$ over $K$. Indeed this is an upper inclusion on each actual group. The subgroup has order $[F_1\cdots F_s:K]\prod_i|\ker q_i|$, attained by the construction for the given list of choices.

**Corollary 4.** Suppose infinitely many degree-$d$ points meet an upward-closed condition. Write $D_s$ for the corresponding maximum with $s$ occurrences of $d$. Put $\delta=\max |\ker q|$ over eligible ordinary triples. For every $L$ one has
$$
                           D_{s+1}=\delta D_s
$$
as soon as $s$ reaches the number of eligible exceptional points plus the number of eligible ordinary triples. The ratio is independent of $L$, divides $d!$, and is greater than one if $g\ge2$.

Indeed adding a triple of largest kernel gives the lower bound. Any longer maximizing list contains a repeated ordinary triple. Removing one copy leaves the compositum of the constants unchanged and divides the product by at most $\delta$. A trivial kernel would put infinitely many points over one fixed number field, impossible in genus at least two by [Faltings' theorem](https://doi.org/10.1007/BF01388432).

There is also a criterion for infinitely many distinct eligible points whose splitting fields are jointly linearly disjoint over $K$. This holds exactly when at least one eligible ordinary triple has $F=K$. Indeed, such a triple allows successive choices disjoint from the compositum of all previous splitting fields. In its absence, even a pairwise linearly disjoint collection has size bounded by the number of eligible exceptional points plus the number of distinct eligible constant fields, since two splitting fields containing the same nontrivial constant field cannot be disjoint.

## 3. The specialization argument

Let $B/K$ be an abelian variety, possibly zero, with $B(K)$ Zariski dense. Let $U$ be nonempty open in $B\times\mathbb P^r$, with $\dim B+r>0$, and let $Y\to U$ be finite étale of degree $d$. We prove the two assertions of Theorem 1 for field fibres at rational parameters, with no exceptional set, and with infinitely many parameters in every nonempty open in assertion 2.

Set $m=d!$. Take representatives $b$ modulo $mB(K)$ and pull back separately by
$$
                    (u,t)\longmapsto (b+[m]u,t).
$$
Together these pullbacks cover all rational parameters and each has finite fibres. On the open $U_b$ in the new base let $\Gamma\le S_d$ be the arithmetic monodromy image and $N\triangleleft\Gamma$ its geometric monodromy image. Discard the pullback if $\Gamma$ is intransitive. Otherwise a connected component $W$ of the scheme of orderings of the $d$ sheets is a Galois cover with group $\Gamma$. Its constant field $F$ is finite Galois over $K$ with quotient map $q: \Gamma\to\Gamma/N=\operatorname{Gal}(F/K)$. The corresponding geometric component defined over $F$ gives a geometrically integral degree-$|N|$ cover $W_0\to (U_b)_F$. Equivalently, $W$ viewed over its constants is $W_0$.

At any rational parameter the action of absolute Galois on the sheets is a subgroup of $\Gamma$ after choosing an ordering in $W$. Its composition with $q$ is the action on the constants. More explicitly, each residue field of the ordering fibre is the splitting field, and the ordering selects an embedding of $F$ into it. One may fix the inclusion of $F$ in $\overline K$ by choosing an ordering on the specified component. This proves the first assertion.

### Removing the étale quotient

Over $\overline K$ let $G$ be the original monodromy image before pullback and $H$ the image of the kernel of
$$
 \pi_1(U_{\overline K})\longrightarrow
 \pi_1((B\times\mathbb P^r)_{\overline K}).
$$
Here fundamental groups are étale. The map is onto by normality, and the target is the geometric fundamental group of $B$. It is abelian, with multiplication by $m$ injective, and translation acts trivially. These facts follow also from complex comparison and the torus description of complex abelian varieties. Since $G/H$ has exponent dividing $m$, the preimage of $m\pi_1(B_{\overline K})$ has image exactly $H$. This preimage is the subgroup for the indicated pullback. Moreover the kernel on the new base still has image $H$, by injectivity of multiplication by $m$. Hence $N=H$, and the kernel acts transitively on the sheets of the connected geometric ordering component. In particular $W_0$ has no nontrivial geometric intermediate cover étale over the whole $B\times\mathbb P^r$. The same holds for every geometric connected quotient of that component.

### Keeping all geometric monodromy over an auxiliary field

Fix a finite extension $M/F$. We show that for rational $(u,t)$ over $K$ the fibre of $(W_0)_M$ can be made integral even over $M$, densely in $U_b$. Let $Z$ be the normalization of $B_M$ in the relative algebraic closure of $M(B)$ in $M(W_0)$. It is finite over $B_M$. The map $(W_0)_M\to B_M$ factors through $Z$ by normality. This factorization has geometrically integral generic fibre by the choice of relative algebraic closure in characteristic zero. The variety $Z$ is geometrically integral since $(W_0)_M$ is. A nontrivial geometric étale intermediate cover of $Z\to B_M$ would, after product with $\mathbb P^r$, contradict the kernel transitivity just proved.

After shrinking the base $B_M$ to a nonempty open, each fibre over a geometric point of $Z$ is geometrically integral and nonempty. Indeed spread out geometric integrality over an open of $Z$ and discard the image of its closed complement under the finite map to $B_M$. We can first restrict the parameter space to any desired nonempty open over $K$, since this leaves the function fields unchanged.

If $B$ has positive dimension, apply [Corvaja, Demeio, Javanpeykar, Lombardo and Zannier, Theorem 1.4](https://arxiv.org/pdf/2011.12840#page=4) to $Z\to B_M$ and the dense subgroup $B(K)\subset B(M)$. There is a finite-index coset in this subgroup on which the fibres of $Z$ are integral. A coset is dense, so we can choose $u$ in the required open. Degree-one covers need no theorem, and for $B=0$ we have $Z=\operatorname{Spec} M$. Thus the fibre of $(W_0)_M$ at $u$ is integral, being geometrically integral over the field $Z_u$. For $r>0$ view this fibre as an integral scheme finite dominant over a nonempty open of $\mathbb P^r_K$ by composing the finite map over $M$ with scalar projection. Hilbert irreducibility over $K$ supplies $t\in\mathbb P^r(K)$ with integral fibre. For $r=0$ this step is unnecessary.

At such a parameter the geometric ordering orbit of size $|N|$ remains transitive under absolute Galois over $M$. Its action is through a subgroup of $N$ acting freely on orderings. Thus the image over $M$ is all of $N$. Over $K$ the image also surjects onto $\Gamma/N$ and consequently equals $\Gamma$. The splitting field is linearly disjoint from $M$ over $F$. Transitivity of $\Gamma$ means the original degree-$d$ fibre is indeed a field. Density on this positive-dimensional base gives infinitude.

## 4. From a curve to the parameter spaces

Let $J$ be the Jacobian of $C$. A rational point of the Picard scheme need not come from a line bundle on $C$ over $K$. We use actual line bundles throughout. Take a $K$-rational effective divisor $D$ of degree $a\ge2g+1$. The subgroup $[a]J(K)$ consists of actual classes. Indeed over the residue field of each closed point in $D$ there is a base point and hence a Poincaré bundle. Take the norm to $K$ of this universal degree-zero bundle on the base change of $C\times J$, and tensor the results with the multiplicities in $D$. Its restriction over $u$ has class $[a]u$ since over $\overline K$ the norm multiplies the conjugate line bundles. In particular this gives a line bundle on the whole parameter family.

By finite generation of $J(K)$ finitely many actual line bundles $L_i$ suffice to write every degree-$d$ actual class as $L_i+[a]u$ with $u\in J(K)$. The parametrization for each $i$ has finite fibres on classes. Tensor the family just constructed with $L_i$. Stratify $J$ into finitely many locally closed sets where the direct image of the family of line bundles from the curve is locally free and formation of global sections commutes with base change. This follows from generic cohomology and base change followed by induction, or from a rank stratification of a complex computing cohomology. Trivialize on a further finite stratification. Discard empty linear systems. Effective divisors of the resulting classes are now parametrized by products of these strata with $\mathbb P^r$, where $r=h^0-1$. The universal divisor restricted to the open of geometrically reduced members is finite étale of degree $d$. One may bound the number of representations of any one divisor by summing the finite fibre bounds on classes since a divisor determines its section up to scalar.

For each stratum cover its rational points by finitely many sets $z+V(K)$, where $z\in J(K)$ and $V$ is nonempty open in an abelian subvariety $B$ with $B(K)$ dense, allowing $B=0$. Indeed the Zariski closure of the rational points is a finite union of translates by the Mordell–Lang theorem. Each component has dense rational points, so is defined over $K$ and admits a rational origin. Intersect with the stratum, which is open in its closure. The algorithm in the appendix constructs such a cover under the hypotheses of Theorem 2.

On each resulting product, discard the empty open. A zero-dimensional product contributes its actual field fibre, if any, to the exceptional set. For every other product apply Section 3. The finite multiplicity of parametrization ensures that infinitely many parameters give infinitely many distinct closed points. This proves Theorem 1. The same proof works if one prescribes a value of $h^0$ or retains only a constructible subset of divisor classes.

## 5. Computation and the large degree rule

The appendix gives the arithmetic routines for the conditional algorithm. Apart from those routines, all steps above use effective algebraic geometry. In Section 3 one forms the ordering scheme as the complement of the diagonals in the $d$-fold fibre product. Choose a connected component over $K$. Its stabilizer under coordinate permutations gives the arithmetic group. The geometric components, their fields of definition and their permutation actions compute $F,N$ and the quotient $q$ after choosing compatible labellings. This procedure needs no effective bound in Hilbert irreducibility.

The index $I$ is the positive generator of the degrees of actual divisors. If $I\mid d$, choose an actual line bundle of degree $d$. Suppose $d\ge 2g+3$. Over $\overline K$ restriction of sections to every length-four subscheme is onto by Riemann–Roch, since removing four points with multiplicity leaves degree greater than $2g-2$. In the complete linear system the ordered incidence of two distinct zeros is a projective bundle over the complement of the diagonal in $C^2$. Its restriction to simple divisors is nonempty and irreducible, so the geometric monodromy is doubly transitive.

Fix one geometric point $p$. Among sections vanishing twice at $p$ a general member vanishes exactly twice there, and has no other multiple zero. Indeed a third vanishing is one further linear condition, and a double zero at a variable second point imposes two conditions with one parameter. A transverse pencil obtained by adding a section nonzero at $p$ has a simple collision of two roots, giving a transposition. Locally this is a map of ramification index two at $p$ with the other points unramified. Double transitivity now gives $S_d$. Hilbert irreducibility on the ordering cover after any finite extension, followed by scalar projection as in Section 3, gives the asserted independence. Every specialization from any other family already satisfies the upper inclusion in this triple. This proves the tail claim and reduces the computation to finitely many degrees.

## 6. Exact groups for unique effective divisors

**Theorem 5.** Under the two hypotheses of Theorem 2, restrict to the points $x$ for which $h^0(C,\mathcal O_C(x))=1$. One can require $G_x=\Gamma$ in part 1 of Theorem 1. In particular, existence and infinitude with **any specified transitive permutation group** are decidable on this locus, and in all degrees strictly below the $K$-gonality of $C$. In Theorem 3 one may impose arbitrary conditions on the individual groups on this locus.

By Riemann–Roch the restricted locus is empty once $d>g$. For the gonality assertion, a degree-$d$ point with two sections would give a nonconstant function of degree at most $d$ by taking their quotient. To prove the stronger statement we need to locate all group drops, including drops that occur on proper subvarieties.

**Lemma.** Under effective non-density, for a finite ramified surjection $X\to B$ from a normal geometrically integral projective variety to an abelian variety over a number field, one can compute a proper closed subset of $B$ containing the image of $X(K)$.

*Proof.* By [Kawamata, Theorems 4 and 13](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf), after a finite ground extension there is a finite étale surjection $X'\to X$ from a geometrically integral variety admitting a dominant rational map to a positive-dimensional smooth projective variety $Y$ of general type. In fact the étale cover in the structure theorem has a general-type factor of dimension $\kappa(X)$, which is positive since the map to $B$ is ramified. Resolve that factor. The complex existence statement descends to some number field by spreading out and taking a closed point. More explicitly, the finite étale cover, the dominant map on an open and a pluricanonical system of full-dimensional image on a smooth projective target are finite algebraic data whose stated properties persist after shrinking the parameter space. Thus one can search for these data by enumeration over finite extensions. The pluricanonical condition can be verified with a single exhibited multiple.

Over the resulting field choose a finite set of places outside which the proper model and finite étale map spread out. Every rational point of $X$ lifts to a point of $X'$ over an extension of bounded degree unramified away from that set, by properness and finite étaleness. Effective Hermite–Minkowski gives one finite extension containing all such fields. Apply effective non-density to $Y$ over it. The inverse image of the returned closed subset on the domain of the rational map, closed up and enlarged by the complement of that domain, is proper by dominance. Its finite image in $B$ remains proper. Taking the union of its conjugates gives the required closed set over $K$. $\square$

Here $r=0$ in Sections 3–4. After the multiplication pullback in Section 3 suppose a rational specialization has image $H<\Gamma$. Then $HN=\Gamma$, because the specialization surjects on constants. Consider the quotient of the ordering component by each proper subgroup $H$ satisfying this equality. Its geometric cover is connected since $N$ acts transitively on $\Gamma/H$. Its normalization over $B$ is ramified. Otherwise the transitive geometric action of the kernel in Section 3 would factor through the whole base's fundamental group, making that kernel act trivially on more than one sheet. A specialization with image contained in a conjugate of $H$ gives a rational point on the quotient by the fixed coset criterion.

Apply the lemma to this finite list of normalizations. Outside the union of the returned proper closed subsets every rational parameter has group exactly $\Gamma$. The full triple is still attained with the independence in part 2 on that open by Section 3. On the union, intersect with the original parameter open, decompose into translated abelian opens as in Section 4, and repeat with the restricted degree-$d$ cover. Dimension strictly decreases. The zero-dimensional cases contribute their actual points. This proves Theorem 5. For positive-dimensional linear systems the argument with ramified covers of abelian varieties would no longer apply, so Theorem 1 states only maximality in that generality.

## Appendix. Computing the parameter spaces

For completeness we supply the effective details used in Sections 3–6. In this appendix S denotes finiteness and V denotes effective non-density as in Theorem 2.

### A.1. Descent and translates

Under S we can compute representatives of $A(K)/nA(K)$ for every abelian variety $A/K$ and $n\ge2$. Use the images of $\operatorname{Sel}_{n^j}(A/K)$ in $\operatorname{Sel}_n(A/K)$, by multiplication by $n^{j-1}$ on the torsion modules. They contain the Kummer image of $A(K)/nA(K)$. Modulo this image they map into
$$
                       n^{j-1}\mathrm{Ш}(A/K)[n^j].
$$
This group vanishes for large $j$ by S. Enumerate rational points in parallel and stop when the classes found fill the current finite upper bound. Equality of two classes is also decidable directly by testing a finite division fibre.

For clarity, each finite descent here is effective. Choose a finite set of places containing the archimedean places, primes of bad reduction and those dividing the descent integer $N$. Outside this set the local condition is unramified, by good reduction, lifting for finite étale multiplication and Lang's theorem over the residue field. The action on $A[N]$ and a cocycle together factor through a subgroup of the finite affine group of $A[N]$. Enumerate the Galois extensions of bounded degree unramified outside the chosen places using effective Hermite–Minkowski, and compute cocycles, coboundaries and transition maps by finite tables in a common splitting field. The discriminant bound here follows from the local different bound $e-1+e\,v_p(e)$ for absolute ramification index $e$ at $p$, after enlarging the rational prime set to include primes ramified in $K$. At each remaining completion the test is triviality of the pushed-out $A$-torsor. It is a finite system over the completion, equivalently the existence of a point in a splitting field with the prescribed twisted conjugacy equations. This is decidable by local field quantifier elimination or real closed field methods. Kummer classes of enumerated points use their finite division fibres.

These computations also decide a translate $T$ of a known abelian subvariety $B\subset A$ defined over $K$ and produce a point when possible. Choose an algebraic point of $T$ and sum its $a$ conjugates to obtain $D\in A(K)$. Here $a$ is its degree. The map $t\mapsto [a]t-D$ from $T$ to $B$ is finite and shifting $t$ by $b$ shifts its image by $[a]b$. Test the finite fibres over representatives modulo $aB(K)$, using the single zero representative if $a=1$. This tests all possibilities.

### A.2. Detecting density

We give details because testing density solely from the existence of a nontorsion point would fail in higher dimension. For an abelian variety $B/K$, compute a rational basis of $\operatorname{End}_K(B)\otimes\mathbb Q$ consisting of actual endomorphisms. Enumerate group morphisms by their graphs. Linear independence over $\mathbb Q$ is detected on differentials in characteristic zero. For an upper bound use [Faltings' isogeny theorem](https://doi.org/10.1007/BF01388432). For a fixed prime $\ell$ the dimension sought is that of the centralizer of Galois on the rational Tate module. Compute the actions on $B[\ell^j]$ by finite algebraic extensions. In the stacked equations $MX-XM=0$ for the matrices $M$ of the finite Galois image, each minor nonzero modulo $\ell^j$ certifies a lower bound on the rank over $\mathbb Q_\ell$. The largest such size eventually attains the true rank. Indeed finitely many Galois elements already impose all equations over $\mathbb Q_\ell$, and a nonzero minor remains nonzero at sufficient precision. Changing torsion bases preserves the ideals of minors. Stop when the two dimension bounds agree.

Take representatives $P_i$ modulo $2B(K)$. They generate a finite-index subgroup by finite generation. For an endomorphism basis $f_j$ as above, test rational linear independence modulo torsion of the tuples $(f_j(P_i))_i$. One can enumerate integral relations giving zero, clearing torsion if necessary. In parallel certify independence of $s$ tuples by finding a prime $p$ at which their images modulo $p$ are independent. Exclude primes dividing a bound on rational torsion, obtained using reduction at two good places of distinct residue characteristics. For each eligible prime the test uses only finitely many division fibres. Independent tuples pass for all but finitely many primes by the structure theorem for finitely generated abelian groups. Dependent tuples cannot pass since a primitive relation modulo torsion survives reduction at every eligible prime.

Dependence gives a nonzero endomorphism $\phi$ with finite image on $B(K)$. Conversely if $B(K)$ is not dense, the identity component of its closure is a proper abelian subvariety over $K$. Poincaré reducibility over $K$ gives a nonzero endomorphism killing that component, so dependence follows. In the dependent case $\phi(B(K))$ is found by listing rational torsion points and testing the fibres of $\phi$. Indeed each fibre consists geometrically of finitely many disjoint translates of the connected kernel. Only individually Galois-stable components can have rational points, and Section A.1 tests them. Rational torsion is found from the same reduction bound by finite division. Repeat on the lower-dimensional translates that survive. Thus any full coset can be covered effectively by finitely many translates of abelian varieties with dense rational points.

### A.3. Closed and constructible conditions

Under S and V we now compute the description used in Section 4. For a closed subset of an abelian variety, work by induction on dimension. A geometric component not individually defined over $K$ can contribute rational points only on its intersections with distinct conjugates. Use their union and descend it, reducing dimension. For a geometrically integral component $X$ defined over $K$, compute the connected translation stabilizer $H$ by elimination from $X+h=X$. Form the quotient by $H$. Equivalently one may search for a surjective homomorphism to an abelian variety with kernel $H$, verifying the equations and geometric kernel. Existence is the quotient theorem for abelian varieties.

If $X/H$ is a point, use Sections A.1 and A.2. Otherwise $X/H$ is of general type by [Ueno's theorem as recalled by Kawamata, Theorem 12](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf#page=6). On a projective resolution apply V, then take the image of the resulting closed subset and add the complement of the isomorphism open. This is a computable proper closed subset of $X/H$ containing its rational points. Its inverse image in $X$ is proper, so recursion terminates. Intersecting with opens and decomposing a constructible set into locally closed sets proves the desired algorithm. When the ambient abelian variety has dimension at most one, all proper closed subsets have dimension zero, and V is unnecessary.

### A.4. Line bundles without a rational base point

Here is an explicit way to avoid identifying rational Picard classes with rational divisors. Choose an effective divisor $D$ over $K$ of degree $a\ge2g+1$, for instance a sufficiently large hyperplane section. For an integer $d$ choose $b=d+ka\ge2g+1$ with $k\ge0$. Compute the morphism
$$
                    C^{(b)}\longrightarrow J,\qquad
                    T\longmapsto [aT-bD].
$$
Over each representative in $J(K)/a^2J(K)$ compute the geometric components of its fibre. These are disjoint complete linear systems. Indeed on $\operatorname{Pic}^b$ the indicated map is geometrically multiplication by $a$ up to translation, and every degree-$b$ class is effective. Each individually Galois-stable component is a form of projective space. Decide whether it has a rational point by the Brauer–Hasse–Noether theorem for Severi–Brauer varieties. Concretely, run enumeration of points and a search for a local obstruction in parallel. Keep one rational divisor $T$ for each component that passes.

The classes of $T-kD$ cover the actual degree-$d$ classes modulo **$aJ(K)$**. The square in the preceding quotient is important because translation by an arbitrary rational Picard class need not preserve actual line bundles. For any actual divisor $E$ of degree $d$ the class $[a(E+kD)-bD]$ differs from one of the chosen representatives by $[a^2]u$. The class $[a]u$ is represented by a rational divisor by the norm argument in Section 4. Hence $E+kD-[a]u$ has a rational effective representative by Riemann–Roch and belongs to a component tested by the procedure. Conversely every retained representative and every translate by $[a]u$ is actual. This proves completeness. Testing degrees $1,\ldots,a$ computes $I$ since $a$ is already an actual degree.

We specify the geometric effectivity implicit here. Symmetric powers of a smooth curve are the varieties of effective divisors, with the universal divisor, obtainable also as length-$b$ Hilbert schemes. Linear equivalence and dimensions of complete linear systems in algebraic families of divisors are computable by coherent cohomology and rank stratification. In particular a degree-zero difference is principal exactly when it has a nonzero section. For the Jacobian one may even search for a projective abelian variety of dimension $g$ and a surjective morphism from $C^{(a)}$ with fibres exactly linear equivalence classes, taking $D$ to zero. These are verifiable algebraic conditions over an algebraic closure. Existence follows from the Abel map. The map factors through the geometric Abel map because the latter is a projective bundle over the algebraic closure and the candidate map is constant on its fibres. The induced map on the Jacobian is an isomorphism by properness, bijectivity in characteristic zero and normality of the target. It respects the identity and hence the group structure. Descent gives the required model over $K$.

To compute $[aT-bD]$ in this model, represent it by $U-D$ with $U$ effective of degree $a$. The condition $U-D\sim aT-bD$ and projection give the graph, since such $U$ always exists geometrically. Likewise for $L_0+[a]u$ use $u=[U-D]$ and linear equivalence to compute the effective members and test dimension, reducedness and base points. These operations can use elimination on the finitely many strata of the universal divisors. The parameter sets therefore have exactly the constructible descriptions required in Section 4.

To construct the families of Section 4, choose a Poincaré bundle after passing to each residue field of a point in the support of the chosen divisor. With a rational base point this bundle can also be obtained by enumerating line bundles on the product with the Jacobian until its fibre classes give the identity. That condition can be tested by twisting by a sufficiently large fixed effective divisor and comparing the resulting classes via the Abel map as above. A uniformly sufficient degree follows from the constant fibre degree and Riemann–Roch. The norm under the finite scalar extension is computable by tensoring conjugates and descending, or by the determinant of finite pushforward divided by the determinant for the structure sheaf. Thus the projective families themselves can be constructed. This completes the proof of Theorem 2. $\square$

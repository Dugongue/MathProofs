# A finite list of fields controls disjoint closed points on a curve

## 1. Statement

Let $C$ be a smooth projective geometrically integral curve over a number field $K$. For $d\ge1$, write $P_d$ for its closed points of degree $d$. A field occurring inside a residue field is understood up to $K$-embedding. Write $F\perp_K L$ when $F\otimes_K L$ is a field. The extensions need not be normal.

**Theorem 1.** For each $d$ there exist a finite set $S\subset P_d$ and a finite list $\mathcal F$ of extensions of $K$ of degrees dividing $d$ with the following properties.

1. For every $x\in P_d\setminus S$, the field $K(x)$ contains a member of $\mathcal F$.
2. For every $F\in\mathcal F$ and every finite extension $M/F$, infinitely many $x\in P_d$ admit an embedding $F\hookrightarrow K(x)$ for which $K(x)\perp_F M$.

Consequently **one finite answer works simultaneously for all finite $L/K$**. There are infinitely many $x\in P_d$ with $K(x)\perp_K L$ exactly when $F\perp_K L$ for some $F\in\mathcal F$. Otherwise the complete list consists of the points in $S$ that pass this test on their residue fields.

The assertion is unconditional. Section 5 derives an exact formula for the maximum degree of a compositum of prescribed residue fields and proves that, at fixed point degree, the successive ratios eventually stabilize. Its effective form below takes the curve as input, with no rational point, Picard data or generators supplied. The independence requirement distinguishes the question from the usual density degree set. For the geometry of isolated and parametrized points see [Viray and Vogt](https://arxiv.org/abs/2406.14353).

**Theorem 2.** Assume the following two inputs.

* **Finiteness (S).** For every abelian variety over every number field its Tate–Shafarevich group is finite. This is the assertion of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 1.1, December 19, 2026 edition.
* **Effective non-density (V).** On a smooth projective positive-dimensional variety of general type over a number field one can compute a proper closed subset containing its rational points. This follows from OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, December 11, 2026 edition. Take the empty boundary, degree bound one, the canonical bundle as the big line bundle, the same two height presentations, tolerance one and a prescribed integer smaller than the negative normalized log discriminant of the ground field. Cancellation would give $0\le d(K)+C<0$ outside the exceptional set.

Under S and V, the exceptional set and field list of Theorem 1 are computable uniformly in $K,C,d$. One can compute a single finite description for **all** $d$. If $g$ is the genus and $I$ is the index of $C$ over $K$, then for $d\ge\max(1,2g)$ take $S=\varnothing$ and take $\mathcal F=\{K\}$ when $I\mid d$, the empty list otherwise. The integer $I$ is computable under S alone. For genus zero or one the whole algorithm needs only S.

Both manuscript inputs here are conditional. Rank equality for elliptic curves over $\mathbb Q$ alone would not supply the stated descent over arbitrary number fields and Jacobians. The proof uses no leading-term formula or effective bound on a Tate–Shafarevich group.

**Corollary 3.** For $d>1$ exactly one of the following holds.

* There is an infinite sequence of degree-$d$ points whose residue fields are jointly linearly disjoint over $K$.
* There is one finite Galois extension of $K$ meeting every degree-$d$ residue field nontrivially.

In the second case there is an exact finite maximum on the size of a jointly linearly disjoint family. Under S and V one can compute which case holds and produce the sequence or the obstruction field and the maximum, as appropriate.

Indeed a member $K\in\mathcal F$ permits successive choices avoiding the compositum of all previously chosen fields. Otherwise adjoin the normal closures of all fields in $\mathcal F$ and all $K(x)$ for $x\in S$. This proves the dichotomy, including the vacuous case of no points. To prove the assertion following Theorem 1, take $M=F\otimes_K L$ when this is a field and apply associativity of tensor products. Conversely a subfield of a field disjoint from $L$ is disjoint from $L$.

For the exact maximum, form the list $\mathcal F\cup\{K(x):x\in S\}$. The maximum equals the greatest length of a jointly linearly disjoint sublist. Necessity follows by choosing one indicated subfield in each residue field. For sufficiency reserve the actual points chosen from $S$ first. Each time a member $F$ of the remaining sublist is used, apply part 2 of Theorem 1 over $F$ with the compositum of all the fields so far and all reserved fields, including the remaining subfields. The chosen extension adds precisely degree $d/[F:K]$ over that compositum. Equivalently it replaces $F$ by a degree-$d$ field while preserving joint disjointness. Avoid repeated points by infinitude. Finite lists can be tested by tensor products, and witnesses can be found by enumeration. For the infinite sequence the same enumeration works at each finite stage.

## 2. Specialization over a dense abelian group

Here is the geometric part of the proof. Let $B/K$ be a positive-dimensional abelian variety with $B(K)$ Zariski dense. Let $U\subset B$ be nonempty open and $Y\to U$ finite étale of degree $d$. Consider fibres at points of $U(K)$ that are fields. They admit a finite list with the two properties of Theorem 1, with no exceptional set, counting distinct parameters. In addition, under S the list can be computed.

Put $m=d!$. Choose representatives $b$ of $B(K)/mB(K)$. For each $b$ pull the cover back by
$$
                      u\longmapsto b+[m]u
$$
over the preimage $U_b$ of $U$. Its geometric connected components are finite étale over $U_b$ over the algebraic closure. If Galois has several orbits on the components, every rational fibre is disconnected and this $b$ contributes nothing. Otherwise pick a component and let $F$ be its field of definition, the fixed field of its stabilizer. The geometric components are disjoint and have equal degrees, so $[F:K]\mid d$. The pulled-back cover is the chosen component over $F$ viewed as a $K$-scheme. This follows by descent from the disjoint union of the conjugates. In particular every field fibre contains $F$.

We explain why the chosen component, normalized over all of $B_F$ by taking the normalization in its function field, has **no nontrivial geometric finite étale intermediate cover**. Work over an algebraic closure. Let $G\le S_d$ be the monodromy image of $\pi_1(U)$, and $N$ the image of the kernel of $\pi_1(U)\to\pi_1(B)$. The latter map is surjective by normality of $B$. The quotient $G/N$ has exponent dividing $m$. The subgroup defining $U_b$ is the preimage of $m\pi_1(B)$, because the geometric fundamental group of an abelian variety is abelian and multiplication by $m$ acts on it by $m$. Translation has no effect. These facts also follow from the complex torus description and the comparison theorem for finite étale covers. The image of this subgroup in $G$ is exactly $N$. Under $\pi_1(U_b)\to\pi_1(B)$ on the new base, the kernel still has image $N$, by injectivity of multiplication by $m$ on the geometric fundamental group of $B$. Thus on each component the kernel acts transitively. An intermediate étale cover over the whole abelian variety would give a transitive quotient on which the kernel acts trivially, necessarily of degree one.

For any finite extension $M/F$, the component remains geometrically integral and retains this property after extension to $M$. In degree one there is nothing to check. In higher degree apply [Corvaja, Demeio, Javanpeykar, Lombardo and Zannier, Theorem 1.4](https://arxiv.org/pdf/2011.12840#page=4) over $M$ to its normalization and the dense subgroup $B(K)\subset B(M)$. There is a coset of a finite-index subgroup of $B(K)$ on which the fibres over $M$ are integral. Such a coset is dense, so infinitely many parameters belong to $U_b$. Their original fibres are fields containing $F$ and disjoint from $M$ over $F$. The map $u\mapsto b+[m]u$ has finite fibres. This proves both claims about the list. Its construction uses only the representatives and geometric component decomposition, not a quantitative form of Hilbert irreducibility.

## 3. Passing from divisor classes to fields

Write $J$ for the Jacobian. In this section a line bundle means an actual line bundle on $C$ over $K$. In particular its class in the Picard scheme has trivial descent obstruction. If any degree-$d$ line bundle exists, their classes comprise a translate of a finite-index subgroup of $J(K)$. In fact, take a closed point of degree $a$ and trace line bundles back from its residue field, where the curve has a point. This shows that $aJ(K)$ consists of actual classes. For any effective rational divisor of degree $a$, take the sum of traces from the residue fields of its closed points with their multiplicities. Thus we may take $a$ arbitrarily large. Thus we can use finitely many parametrizations
$$
                    u\in J(K)\ \longmapsto\ L_0+[a]u.
$$
Each has finite fibres. The geometric tests below are on Picard classes, so a universal line bundle over $K$ is unnecessary.

For $h^0(L)\ge2$, a degree-$d$ closed point in $|L|$ requires the complete linear system to be base-point-free. Otherwise the nonzero fixed part is a proper rational subdivisor of every member. If base-point-free, choose two sections over $K$ without common zeros, possible by avoiding finitely many proper subspaces after choosing the first section. The resulting morphism $C\to\mathbb P^1$ has degree $d$. Hilbert irreducibility gives infinitely many fibres above $K$-points that remain integral over any prescribed finite extension $M/K$. For instance apply Hilbert irreducibility to the field extension $M(C)/K(t)$ of degree $d[M:K]$ and omit the branch locus. Thus one such linear system supplies the list $\{K\}$ for the entire problem. Riemann–Roch gives the tail in Theorem 2 since degrees of actual line bundles form $I\mathbb Z$, and degree at least $2g$ guarantees global generation and, for positive degree in the stated range, at least two sections.

It remains to consider $h^0=1$. Keep the locus where the unique effective divisor is geometrically reduced. These are constructible conditions. There the assignment of the unique divisor to its class is algebraic after a finite stratification, as follows either from the Abel map or by taking the graph and restricting successively to the open isomorphism locus in characteristic zero. Pulling back the universal reduced divisor gives a finite étale cover of degree $d$. Its field fibres are precisely the desired points. The condition $h^0=1$ also makes the divisor rational for a rational class.

For any constructible subset of $J$ defined over $K$, its rational points are covered by finitely many sets of the form
$$
                         t+U(K),\qquad U\subset B\ \text{nonempty open},
$$
where $t\in J(K)$ and $B$ is an abelian subvariety over $K$ with $B(K)$ dense. We allow $B=0$. Each set is contained in the given locus. Indeed apply the Mordell–Lang theorem to the closures of locally closed strata and restrict to the specified opens. Components of the Zariski closure of the rational points are translates of abelian subvarieties and are defined over $K$ by density of their rational points. Section 4 gives an effective argument under the two hypotheses.

Apply this description to the parameter loci above. A zero-dimensional parameter set contributes its actual field fibre, if any, to $S$. A positive-dimensional set in the unique-divisor case contributes the list of Section 2 after translation. Infinitely many parameters give infinitely many divisors since the parametrizations of classes have finite fibres. Overlaps do not affect either conclusion. This proves Theorem 1.

## 4. Effective construction

We include the algorithms needed to justify termination. No complexity bound is intended.

### 4.1. Descent and translates

Under S we can compute representatives of $A(K)/nA(K)$ for every abelian variety $A/K$ and $n\ge2$. Use the images of $\operatorname{Sel}_{n^j}(A/K)$ in $\operatorname{Sel}_n(A/K)$, by multiplication by $n^{j-1}$ on the torsion modules. They contain the Kummer image of $A(K)/nA(K)$. Modulo this image they map into
$$
                       n^{j-1}\mathrm{Ш}(A/K)[n^j].
$$
This group vanishes for large $j$ by S. Enumerate rational points in parallel and stop when the classes found fill the current finite upper bound. Equality of two classes is also decidable directly by testing a finite division fibre.

For clarity, each finite descent here is effective. Choose a finite set of places containing the archimedean places, primes of bad reduction and those dividing the descent integer $N$. Outside this set the local condition is unramified, by good reduction, lifting for finite étale multiplication and Lang's theorem over the residue field. The action on $A[N]$ and a cocycle together factor through a subgroup of the finite affine group of $A[N]$. Enumerate the Galois extensions of bounded degree unramified outside the chosen places using effective Hermite–Minkowski, and compute cocycles, coboundaries and transition maps by finite tables in a common splitting field. The discriminant bound here follows from the local different bound $e-1+e\,v_p(e)$ for absolute ramification index $e$ at $p$, after enlarging the rational prime set to include primes ramified in $K$. At each remaining completion the test is triviality of the pushed-out $A$-torsor. It is a finite system over the completion, equivalently the existence of a point in a splitting field with the prescribed twisted conjugacy equations. This is decidable by local field quantifier elimination or real closed field methods. Kummer classes of enumerated points use their finite division fibres.

These computations also decide a translate $T$ of a known abelian subvariety $B\subset A$ defined over $K$ and produce a point when possible. Choose an algebraic point of $T$ and sum its $a$ conjugates to obtain $D\in A(K)$. Here $a$ is its degree. The map $t\mapsto [a]t-D$ from $T$ to $B$ is finite and shifting $t$ by $b$ shifts its image by $[a]b$. Test the finite fibres over representatives modulo $aB(K)$, using the single zero representative if $a=1$. This tests all possibilities.

### 4.2. Detecting density

We give details because testing density solely from the existence of a nontorsion point would fail in higher dimension. For an abelian variety $B/K$, compute a rational basis of $\operatorname{End}_K(B)\otimes\mathbb Q$ consisting of actual endomorphisms. Enumerate group morphisms by their graphs. Linear independence over $\mathbb Q$ is detected on differentials in characteristic zero. For an upper bound use [Faltings' isogeny theorem](https://doi.org/10.1007/BF01388432). For a fixed prime $\ell$ the dimension sought is that of the centralizer of Galois on the rational Tate module. Compute the actions on $B[\ell^j]$ by finite algebraic extensions. In the stacked equations $MX-XM=0$ for the matrices $M$ of the finite Galois image, each minor nonzero modulo $\ell^j$ certifies a lower bound on the rank over $\mathbb Q_\ell$. The largest such size eventually attains the true rank. Indeed finitely many Galois elements already impose all equations over $\mathbb Q_\ell$, and a nonzero minor remains nonzero at sufficient precision. Changing torsion bases preserves the ideals of minors. Stop when the two dimension bounds agree.

Take representatives $P_i$ modulo $2B(K)$. They generate a finite-index subgroup by finite generation. For an endomorphism basis $f_j$ as above, test rational linear independence modulo torsion of the tuples $(f_j(P_i))_i$. One can enumerate integral relations giving zero, clearing torsion if necessary. In parallel certify independence of $s$ tuples by finding a prime $p$ at which their images modulo $p$ are independent. Exclude primes dividing a bound on rational torsion, obtained using reduction at two good places of distinct residue characteristics. For each eligible prime the test uses only finitely many division fibres. Independent tuples pass for all but finitely many primes by the structure theorem for finitely generated abelian groups. Dependent tuples cannot pass since a primitive relation modulo torsion survives reduction at every eligible prime.

Dependence gives a nonzero endomorphism $\phi$ with finite image on $B(K)$. Conversely if $B(K)$ is not dense, the identity component of its closure is a proper abelian subvariety over $K$. Poincaré reducibility over $K$ gives a nonzero endomorphism killing that component, so dependence follows. In the dependent case $\phi(B(K))$ is found by listing rational torsion points and testing the fibres of $\phi$. Indeed each fibre consists geometrically of finitely many disjoint translates of the connected kernel. Only individually Galois-stable components can have rational points, and Section 4.1 tests them. Rational torsion is found from the same reduction bound by finite division. Repeat on the lower-dimensional translates that survive. Thus any full coset can be covered effectively by finitely many translates of abelian varieties with dense rational points.

### 4.3. Closed and constructible conditions

Under S and V we now compute the description used at the end of Section 3. For a closed subset of an abelian variety, work by induction on dimension. A geometric component not individually defined over $K$ can contribute rational points only on its intersections with distinct conjugates. Use their union and descend it, reducing dimension. For a geometrically integral component $X$ defined over $K$, compute the connected translation stabilizer $H$ by elimination from $X+h=X$. Form the quotient by $H$. Equivalently one may search for a surjective homomorphism to an abelian variety with kernel $H$, verifying the equations and geometric kernel. Existence is the quotient theorem for abelian varieties.

If $X/H$ is a point, use Sections 4.1 and 4.2. Otherwise $X/H$ is of general type by [Ueno's theorem as recalled by Kawamata, Theorem 12](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf#page=6). On a projective resolution apply V, then take the image of the resulting closed subset and add the complement of the isomorphism open. This is a computable proper closed subset of $X/H$ containing its rational points. Its inverse image in $X$ is proper, so recursion terminates. Intersecting with opens and decomposing a constructible set into locally closed sets proves the desired algorithm. When the ambient abelian variety has dimension at most one, all proper closed subsets have dimension zero, and V is unnecessary.

### 4.4. Line bundles without a rational base point

Here is an explicit way to avoid identifying rational Picard classes with rational divisors. Choose an effective divisor $D$ over $K$ of degree $a\ge2g+1$, for instance a sufficiently large hyperplane section. For an integer $d$ choose $b=d+ka\ge2g+1$ with $k\ge0$. Compute the morphism
$$
                    C^{(b)}\longrightarrow J,\qquad
                    T\longmapsto [aT-bD].
$$
Over each representative in $J(K)/a^2J(K)$ compute the geometric components of its fibre. These are disjoint complete linear systems. Indeed on $\operatorname{Pic}^b$ the indicated map is geometrically multiplication by $a$ up to translation, and every degree-$b$ class is effective. Each individually Galois-stable component is a form of projective space. Decide whether it has a rational point by the Brauer–Hasse–Noether theorem for Severi–Brauer varieties. Concretely, run enumeration of points and a search for a local obstruction in parallel. Keep one rational divisor $T$ for each component that passes.

The classes of $T-kD$ cover the actual degree-$d$ classes modulo **$aJ(K)$**. The square in the preceding quotient is important because translation by an arbitrary rational Picard class need not preserve actual line bundles. For any actual divisor $E$ of degree $d$ the class $[a(E+kD)-bD]$ differs from one of the chosen representatives by $[a^2]u$. The class $[a]u$ is represented by a rational divisor by the trace argument in Section 3. Hence $E+kD-[a]u$ has a rational effective representative by Riemann–Roch and belongs to a component tested by the procedure. Conversely every retained representative and every translate by $[a]u$ is actual. This proves completeness. Testing degrees $1,\ldots,a$ computes $I$ since $a$ is already an actual degree.

We specify the geometric effectivity implicit here. Symmetric powers of a smooth curve are the varieties of effective divisors, with the universal divisor, obtainable also as length-$b$ Hilbert schemes. Linear equivalence and dimensions of complete linear systems in algebraic families of divisors are computable by coherent cohomology and rank stratification. In particular a degree-zero difference is principal exactly when it has a nonzero section. For the Jacobian one may even search for a projective abelian variety of dimension $g$ and a surjective morphism from $C^{(a)}$ with fibres exactly linear equivalence classes, taking $D$ to zero. These are verifiable algebraic conditions over an algebraic closure. Existence follows from the Abel map. The map factors through the geometric Abel map because the latter is a projective bundle over the algebraic closure and the candidate map is constant on its fibres. The induced map on the Jacobian is an isomorphism by properness, bijectivity in characteristic zero and normality of the target. It respects the identity and hence the group structure. Descent gives the required model over $K$.

To compute $[aT-bD]$ in this model, represent it by $U-D$ with $U$ effective of degree $a$. The condition $U-D\sim aT-bD$ and projection give the graph, since such $U$ always exists geometrically. Likewise for $L_0+[a]u$ use $u=[U-D]$ and linear equivalence to compute the effective members and test dimension, reducedness and base points. These operations can use elimination on the finitely many strata of the universal divisors. The parameter sets therefore have exactly the constructible descriptions required in Section 3.

Sections 4.1–4.4 give a terminating construction of the finite lists and the eventual degree rule, proving Theorem 2. $\square$

## 5. Exact growth of composita

Fix an algebraic closure of $K$ and a finite extension $L$ inside it. For positive integers $d_1,\ldots,d_s$, define
$$
 D_L(d_1,\ldots,d_s)=
 \max [L K(x_1)\cdots K(x_s):L],
$$
where the $x_i$ are **distinct closed points**, of respective degrees $d_i$, and each residue field may be embedded independently in the algebraic closure over $K$. Set the maximum to zero for an empty choice set. The following result concerns arbitrary closed points, including those isolated in their complete linear systems. For a different question concerning fields produced by linear systems see [Balçik, Chan, Liu and Viray](https://arxiv.org/abs/2503.07846).

**Theorem 4.** Use the data $S_d,\mathcal F_d$ of Theorem 1 at each required degree. At position $i$ choose either an exceptional point $x\in S_{d_i}$ and set $F_i=K(x)$, or choose $F_i\in\mathcal F_{d_i}$. Each exceptional point can be chosen at most once. Members of the field lists can be repeated freely. Include all embeddings of each chosen $F_i$ into the algebraic closure over $K$. Then
$$
 D_L(d_1,\ldots,d_s)=
 \max [L F_1\cdots F_s:L]\prod_{i=1}^s\frac{d_i}{[F_i:K]}.
$$
In particular the right-hand maximum is over finite data even when every relevant $P_{d_i}$ is infinite.

*Proof.* The upper bound follows by taking subfields as in Theorem 1. Over the compositum containing those subfields, adjoining a residue field increases degree by at most its relative degree over its chosen subfield. Conversely start with $L F_1\cdots F_s$. All reserved exceptional points are already accounted for. At a remaining position $i$ apply Theorem 1 with $M$ the entire current compositum, viewed as an extension of the chosen copy of $F_i$. Avoid all exceptional points and all earlier choices. Extend the chosen embedding of $F_i$ to the resulting residue field. Linear disjointness over $F_i$ gives degree increase exactly $d_i/[F_i:K]$. Continuing proves equality. $\square$

**Corollary 5.** Suppose $P_d$ is infinite. Write $D_s=D_L(d,\ldots,d)$ with $s$ occurrences of $d$, and put
$$
 \delta=\max_{F\in\mathcal F_d} d/[F:K],
 \qquad
 s_0=|S_d|+\sum_{F\in\mathcal F_d}[F:K].
$$
For every finite $L/K$,
$$
                  D_{s+1}=\delta D_s\qquad(s\ge s_0).
$$
The ratio is an integer dividing $d$, independent of $L$. If $g\ge2$ then $\delta>1$. Both the ratio and a common starting index are computable under the hypotheses of Theorem 2.

Indeed an extra occurrence of a field attaining the largest relative degree gives the lower bound. In a maximizing list of length greater than $s_0$, a field from $\mathcal F_d$ must repeat with the same embedding. Removing one occurrence leaves the constant compositum unchanged and divides the displayed product by at most $\delta$. Finally, a field of degree $d$ in $\mathcal F_d$ would produce infinitely many points over that one number field, impossible in genus at least two by Faltings' theorem. This proves the assertions. In particular for $d>1$, maximal growth $\delta=d$ is equivalent to the infinite disjointness alternative of Corollary 3.


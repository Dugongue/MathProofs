# Regular realizations with a symmetric or alternating permutation group

Research argument for review • 15 December 2026

**Scope.** We obtain a family of regular realizations over $\mathbf Q(T)$. The argument does not settle the regular inverse Galois problem. It is a proposed proof, with no claim of priority or formal verification. The main construction for the full wreath product can be read independently of the refinements.

For a finite group $G$, write $\bar G=G/[G,G]$ additively. Given $B\le\bar G$ and $L=S_n$ or $A_n$, put
$$
W_B(G,L)=\{((g_i),\pi)\in G^n\rtimes L\mid \sum_i\bar g_i\in B\}.
$$
The action permutes coordinates.

**Claim 1.** For every finite $G$ and $B\le\bar G$, both $W_B(G,S_n)$ and $W_B(G,A_n)$ have regular realizations over $\mathbf Q(T)$ for every sufficiently large $n$. In particular the full wreath products occur without any prior assumption on realizability of $G$.

**Claim 2.** For any pointed smooth projective geometrically integral curve $(C,P)/\mathbf Q$ and every sufficiently large $n$, there is a degree $n$ map to the line with geometric group $S_n$ whose sign field is rational over $\mathbf Q$. Thus after a quadratic change of rational parameter the degree $n$ cover has arithmetic and geometric group $A_n$. The source after the change is the normalized pullback of $C$. It need not be $C$.

**Limitation.** For fixed nonabelian $G$ and large $n$, the smallest index of a subgroup of either group in Claim 1 admitting a quotient $G$ is exactly $n$. The whole group cannot supply $G$ by quotient. See §6.

## 1. A function with controlled old critical values

We will allow any finite Galois-stable set $S$ of geometric points of $C$ away from $P$. We need a function $x$ defined over $\mathbf Q$ of even degree $d$, with only pole $P$, finite critical values among $0,1$, and unramified at $S$. For $S$ empty the usual polynomial proof of Belyi's theorem suffices. Here are details retaining the single pole even with the avoidance requirement. Compare [Scherr and Zieve, Separated Belyi Maps](https://arxiv.org/abs/1310.2555), which allows rational functions.

Choose $u$ with only pole $P$ of sufficiently large even order, vanishing simply at $S$ and with all other zeros simple. In $L(eP-\sum S)$ Riemann–Roch separates the required jets for large even $e$. A double zero at a moving point outside the prescribed set costs two conditions with one parameter. Exact pole order and simple prescribed zeros are open conditions. The resulting open in a rational vector space has a rational point. Thus $\beta=0$ is a regular value of $u$.

Let $A$ be the set of finite branch values of $u$. Pick an odd prime $p>|A|$ and a place over $p$ in a splitting field where all members of $A$ are integral units. Write $N$ for the size of the residue field minus one. Postcompose with $v(z)=(z-p)^N$. The values $v(A)$ all reduce to 1. The distinguished value $v(0)$ and the new critical value 0 are distinct numbers both reducing to 0.

Apply the monic polynomial with simple roots $v(A)$, then the monic polynomial with simple roots the preceding polynomial's finite critical values, continuing until a linear polynomial has been applied. All sets are Galois stable, and degrees decrease strictly until 1. The first polynomial reduces to $(z-1)^r$, $r=|v(A)|<p$. All its critical points reduce to 1 and critical values to 0, since the derivative has unit leading coefficient. Subsequent polynomials reduce to powers of $z$ of degrees less than $p$. They again have integral critical points and critical values reducing to 0. The two tracked values originally reducing to 0 become units at the first step and remain units. They stay distinct because each polynomial has unit derivative on their common residue class, so the difference quotient is a unit. All other tracked branch values, once sent to 0, remain rational and reduce to 0. We now have a rational finite branch set separated from the rational image of $\beta$.

For completeness, reduce any such rational set of at least three values to fewer. Normalize its extremes to 0 and 1. If the distinguished value lies inside, orient so there is an interior set member strictly to its left. Take $t$ the smallest interior member. If outside, orient so the distinguished value exceeds 1 and first raise to a power making it exceed 2, then choose $t$ in the same way. Write $t=a/(a+b)$ with $a,b>0$ integral. The polynomial $z^a(1-z)^b$ divided by its value at $t$ identifies the extremes, has finite critical values among 0 and 1, and is strictly decreasing on $[t,1]$. Thus the distinguished value stays separate, also in the exterior case by absolute value. Iterate and normalize the final set into $\{0,1\}$. This proves the assertion. Write $R$ for the nonempty reduced finite critical set of $x$.

## 2. Moving the degree by quadrics

For even degrees set $D=0$. For odd degrees choose a fixed reduced rational effective divisor $D$ of odd degree away from $P,R,S$. Such divisors exist by a general section of $|bP|$ for large odd $b$. Section 5 imposes a splitting condition on $D$. Put $U=C-\{P\}-\operatorname{supp}D$, $A=\mathbf Q[U]$, and $\Omega=\Gamma(U,\Omega^1)$. For a nonempty finite reduced set $T\subset U$ write
$$
 I_T=\{h\in A:h|_T=0\},\qquad V_T=\Omega/dI_T.
$$
For geometric sets we extend scalars first. These are vector space quotients. They have finite dimension, since $\Omega/dA=H^1_{\rm dR}(U)$ and the extra kernel is the space of functions on $T$ modulo constants by interpolation. In particular adjoining one point increases dimension by one.

Take $g\in E_{m,q}=L(mP+qD)$ and an auxiliary scalar $a$. Impose the $s=\dim V_R$ homogeneous quadrics
$$
 [(g^2-a^2)dx]=0\quad\text{in }V_R. \tag{1}
$$
Then $dH=(g^2-a^2)dx$ for a unique $H$ vanishing on $R$. For $a\ne0$, $f=x+H/a^2$ satisfies
$$
 df=(g/a)^2 dx,\qquad f|_R=x|_R.
$$
All data descend to the coefficient field by uniqueness. The punctures in $D$ are included in the differential quotient, so the conditions include the necessary residue conditions.

### Uniform rank lemma

Over $\overline{\mathbf Q}$, for $T$ consisting of $R$ and up to two additional distinct points, the minimum rank over nonzero $\lambda\in V_T^*$ of
$$
 (h,k)\longmapsto\lambda([hk\,dx]),\qquad h,k\in E_{m,q},
$$
tends to infinity as both pole bounds grow. With $D=0$ only $m$ matters.

Indeed $J\,dx$ maps onto $V_T$ for every nonzero ideal $J$ of $A$. Given a differential $\omega$, prescribe the jets of a function $b$ so that $b|_T=0$ and $\omega-db$ vanishes along the zero divisor of $J\,dx$ on $U$. Formal integration in characteristic zero prescribes only positive-order coefficients. The Chinese remainder theorem supplies $b$. If the bilinear form on all of $A$ had finite rank, its radical would be a nonzero ideal, contradicting this surjectivity.

For uniformity, choose representatives of a basis of $\Omega/dA$ and split off that part. On the remaining exact differentials take the values of a primitive at $T$ relative to a fixed point of $R$. These differences are regular functions of the extra points, and give coordinates on the remaining quotient. Hence for any fixed rank bound the rank-at-most loci for $E_{j,j}$ are descending closed subsets of the configuration space times a projective space of functionals. This space is Noetherian and the intersection has no geometric points. The loci are eventually empty. Larger pole bounds preserve the conclusion.

### Avoiding exceptional solutions

Take the bounds large enough that the ranks above exceed $10(s+3)$ and all evaluations and length-two jets below are independent. Restricting $g$ by at most two independent linear equations lowers ranks by at most four. Adding a term proportional to $a^2$ cannot lower the rank on the $g$ variables. For $r$ equations from independent functionals, $r\le s+1$, with these possible changes, the common zero locus has codimension $r$. Indeed the Jacobian rank-drop set has codimension at least the minimum pencil rank minus $r-1$, by taking the union of the radicals over projective combinations. This exceeds $r$. Every component has codimension at most $r$ by the height theorem, so each has a point of full Jacobian rank.

We exclude the following loci. All dimension counts are over the algebraic closure.

* $a=0$, a missing leading pole coefficient at any puncture, or $g=0$ at a point of $R\cup S$ costs one extra linear condition each.
* A double zero of $g$ at a variable $z\in U-R$ costs two linear conditions with one parameter.
* At a zero $z$ of $g$ outside $R\cup S$, imposing $f(z)=0,1$ (either value), or $f(z)=f(w)$ for fixed $w\in S$, costs one linear and one extra quadratic condition with one parameter.
* Two distinct zeros $z,w$ outside $R\cup S$ with $f(z)=f(w)$ cost two linear conditions and one more quadric with two parameters.
* Values at distinct members of $S$ must be distinct and avoid $0,1$. Each forbidden equality costs one more quadric with no moving parameter.

For instance the extra equation in the fourth case is $H(z)-H(w)+a^2(x(z)-x(w))=0$. The primitive difference is a new functional on $V_{R\cup\{z,w\}}$, independent of the pullbacks from $V_R$ by interpolation. The same argument with one evaluation relative to $R$ gives the third and fifth counts. Hence the closures of the bad projections are cones of dimension strictly below the dimension of (1).

### Rational solutions

The point $(g,a)=(1,1)$ is smooth for (1) once the bounds are large. Its derivative in $g$ is $2h\,dx$, surjective by the ideal argument and exhaustion. In particular smooth local points exist at all primes. Near this point the smooth real manifold cannot lie in the finitely many lower-dimensional bad closures. Choose a nearby smooth good real point, scale into the unit cube and take a small axis-parallel box whose closure misses all bad cones. By [Rydin Myerson, Theorems 1.1 and 1.2](https://arxiv.org/pdf/1512.06003#page=2), after clearing denominators the integer point count in dilates of this box has a positive main term. The required dimension was checked above and every nonzero real pencil member has rank greater than $8s$. Alternatively one may increase ranks to meet Birch's original quadratic bound. For $s=0$ use rational density directly. Thus we have a good rational solution.

Fix $q$ sufficiently large once and for all and increase $m$. The pole order of $f$ at $P$ is $d+2m$, and at each point of $D$ it is $2q-1$, by the differential identity. Consequently
$$
 n=d+2m+(2q-1)\deg D
$$
runs through every sufficiently large integer of the chosen parity. At $R$ the old ramification indices are unchanged. Each zero of $g$ produces a single 3-cycle at its own new branch value. There are no other finite critical points.

## 3. The sign field

Choose based inertia generators around the finite branch values over $\mathbf C$. They generate the geometric monodromy since the loop at infinity is inverse to their product. The two old finite permutations move a bounded total number of letters independent of $m$. All others are single 3-cycles. A 3-cycle acts trivially on any nontrivial system of blocks of size at least two, since moving three blocks moves at least six letters. For large $n$ some letter is outside the supports of both old permutations. Its block would be fixed by every generator, contradicting transitivity. The group is primitive.

A primitive group containing a 3-cycle contains $A_n$ for $n\ge6$ by Jordan's theorem. Equivalently, the triples supporting conjugates form a connected hypergraph by primitivity, and their cycles generate the alternating group. To see the latter, add intersecting triples successively. A new triple on two old vertices and one new vertex extends the alternating group by conjugation and inversion. For just one old vertex, conjugate to replace it by a second old vertex and multiply by the inverse of the original cycle, reducing to the previous case twice.

There is exactly one even pole order. Hence inertia at infinity is odd, giving geometric and arithmetic group $S_n$. Precisely one of the old finite permutations is odd. The sign field is therefore a double cover branched at infinity and one rational finite point $c$. It is $\mathbf Q(t)(\sqrt{\delta(t-c)})$ for some $\delta\in\mathbf Q^\times$, by parity of valuations. This is a rational field. Restriction to it gives group $A_n$, still regular. This proves Claim 2.

## 4. A short proof of Claim 1 for the full wreath product

[Koenigsmann, Theorem 1.1](https://ems.press/content/serial-article-files/31526#page=2), with trivial quotient, gives a pointed curve $C/\mathbf Q$ and a regular $G$-extension of $\mathbf Q(C)(z)$ over the constant field $\mathbf Q(C)$. Use Claim 2 to write $K=\mathbf Q(C)$ over $k=\mathbf Q(t)$ with normal closure $M$ of regular group $S_n$. The alternating case uses the sign base change from §3, over which the degree $n$ field remains a field by transitivity.

Move infinity in $z$ off the branch locus. Translate $z$ by a rational multiple of a primitive element of $K/k$. The $n$ conjugate sets of geometric branch points become pairwise disjoint. Each forbidden collision excludes at most one multiple because the conjugate primitive elements differ. Over $\bar k(z)$ the conjugate extensions are linearly disjoint jointly. The intersection of any one with the compositum of the others is unramified everywhere on the projective line, hence trivial. The original regularity keeps each degree $|G|$.

Over $k(z)$ the closure acts on the $n$ blocks of embeddings, compatibly with the regular action of $G$ on each fiber. It embeds into $G\wr L$, where $L$ is the chosen permutation group. Its projection onto $L$ is surjective and over $M(z)$ the kernel has order $|G|^n$ already geometrically. This proves equality and excludes any extra constants over $M$. Since $M/\mathbf Q$ is regular, the entire field is regular over $\mathbf Q$.

Finally restrict the finite étale torsor on a dense open of the rational plane to a general rational line. Geometric Bertini irreducibility applies to the pulled-back linear system since its image is two-dimensional and the map is generically finite in characteristic zero. Thus the restricted torsor stays geometrically integral. This is the usual [Bertini reduction in Serre, §4.1](https://www.math.mcgill.ca/~darmon/pub/Articles/Serre/c.pdf#page=50). It proves the full-wreath assertion independently of §5.

## 5. Prescribing the sum in the abelianization

### An auxiliary cover

We construct a smooth geometrically connected $G$-cover $Y\to C$ of projective curves over $\mathbf Q$ with a split unramified rational point $P$ on the base and with images of all geometric inertia groups generating exactly $B$ in $\bar G$. The genus of $C$ is unrestricted. For $B=0$ this is the usual free complete intersection construction of Godeaux and Serre. Compare [Schreieder, Lemma 6](https://msp.org/gt/2015/19-1/gt-v19-n1-p06-s.pdf). We give the modifications.

Start with projective space on many copies of the regular representation, so the locus with nontrivial stabilizer has codimension at least two. Choose a free rational orbit to be retained. Lift generators of $B$ to elements $h$ of $G$, omitting identity lifts. For each choose a separate rational orbit with stabilizer exactly $H=\langle h\rangle$, using the line of $\sum_{g\in H}e_g$ in a separate copy. At its representative the tangent representation contains a primitive character of $H$ since a further regular copy occurs.

We extract an exceptional divisor with generic stabilizer $H$. Blow up the orbit. Over a representative take a point of the exceptional projective space corresponding to a tangent eigenline of primitive weight 1 modulo $|H|$. The normal line to this divisor has weight 1. If $H$ does not yet fix the divisor pointwise, blow up the component of its $H$-fixed locus through this point, together with all conjugates under $G$ and the absolute Galois group. These centers are smooth and equal or disjoint. Indeed over a fixed original point they are components of the fixed locus in the same exceptional divisor, or lie in disjoint exceptional divisors from previous disjoint centers. The stabilizer of the original point is precisely $H$. Fixed loci are smooth in characteristic zero, as seen in linearized formal coordinates.

In the projectivized normal space to the center choose an eigenline projecting isomorphically to the preceding normal line, possible by semisimplicity. Its weight is 1. In the tangent space of the new exceptional divisor the zero weights along the center persist. Each nonzero old tangential weight $j$ represented in $1,\ldots,|H|-1$ becomes $j-1$, by the formula for the tangent space of a projective space of lines. The new normal again has weight 1. After finitely many steps the fixed component has full dimension in this divisor, which therefore is fixed pointwise. No stabilizer over the original point can exceed $H$. All modifications descend by taking full conjugate centers. This procedure over the separate orbits introduces only divisorial inertia mapping into $B$ and realizes all the chosen generators.

Take the finite quotient of the resulting smooth projective variety by $G$. Away from a subset of codimension at least two the quotient is smooth and its map is étale or locally of the form $(z,u)\mapsto(z^e,u)$ along a single smooth divisor. Indeed at a general point of a fixed divisor the stabilizer acts faithfully on the normal line, trivially on the tangent directions, and can be linearized. Remove intersections and the proper exceptional strata. Take a general complete intersection curve of sufficiently ample hypersurfaces in the quotient through the image of the reserved free orbit. Bertini and jet separation give smoothness, avoidance of the removed locus, and transverse intersection with each branch divisor. Every such divisor is met by ampleness. Its inverse image is smooth by the local description, including at the reserved orbit. It is geometrically connected by connectedness of ample complete intersections on a smooth projective variety, since the pulled-back ample divisors are ample under a finite map. Equivalently use the Koszul resolution and Kodaira vanishing by duality to get only constant global functions. Rational choices exist since all these open conditions are defined over the infinite field $\mathbf Q$. This gives the desired $Y,C,P$.

### Poles and branch points

Take $S$ to be the geometric branch set of $Y\to C$. In the odd-degree construction require additionally that $Y$ split at every closed point of $D$ over its own residue field. This is possible. Choose $y\in Y(\mathbf Q)$ over $P$ and a general reduced divisor in $|b y|$ for large odd $b$. Avoid the finitely many prohibited points and pairs of distinct points in a common fiber of $Y\to C$. Such pairs vary in dimension one and impose two independent conditions by Riemann–Roch. Projection therefore gives a reduced divisor of degree $b$ on $C$ with a chosen point above each member defined over its residue field, as the projected geometric points are distinct. The torsor property gives splitting.

Apply §§1–3. All fibers above the images of $S$ are unramified for $f$ and each contains just one point of $S$. Thus finite inertia generators for $Y\to\mathbf P^1$ have three types.

1. New 3-cycles lift to permutations supported on three blocks, whose labels around the cycle multiply to 1.
2. Old permutations have bounded support on blocks and also have product 1 around each cycle because $Y\to C$ is unramified there.
3. Branch points from $S$ give inertia supported in one block, with labels whose images generate $B$.

Here an unramified block over an unramified point has trivial inertia action on its sheets. Identify each block with a $G$-torsor using the given deck action, so permutations commuting with that action have one translation label per transported block. We use the identification with $G$ by inverse if the translations are right translations. The sum of labels in $\bar G$ is a homomorphism on the wreath product, independent of the choices of block origins.

### Computing geometric and arithmetic monodromy

Let $M$ be geometric monodromy. It projects onto $S_n$ and lies in $W_B(G,S_n)$ by finite inertia generation. Conjugating a new 3-cycle gives a lift of any 3-cycle supported just on its three blocks. Change origins on $1,2,3$ to make a lift of $(123)$ pure, meaning all labels trivial. For each $k\ge4$, conjugate this cycle by a lift of $(3\,k\,\ell)$ with $\ell$ outside $1,2,3,k$. This gives a lift of $(1\,2\,k)$ with trivial label on $1\to2$. Change the origin on $k$ alone to make this lift pure. Thus $M$ contains pure $A_n$.

If a finite inertia generator sends block $i$ to block $j$ with label $a$, choose two spare blocks $p,q$ that it fixes pointwise. This is possible for all large $n$ because the supports are bounded. Conjugate pure $(i\,p\,q)$ by the generator and cancel the pure permutation $(j\,p\,q)$. The result has opposite labels $a,a^{-1}$ on two blocks and is trivial elsewhere. By two-transitivity all such ordered pairs occur. The labels on the generating permutations generate $G$, since otherwise the orbit of a sheet could not contain all sheets of one block. For distinct $i,j,k$, the pair subgroups on $i,j$ and $i,k$ each project onto $G$ at $i$. Their commutators therefore supply $[G,G]$ on $i$ alone. Modulo $[G,G]^n$ the pairs generate all tuples of sum zero. This proves that the entire sum-zero base lies in $M$.

There is an odd old permutation of sum zero, so we can cancel its base labels and obtain pure $S_n$. The single-block inertias supply all remaining sums in $B$. Hence $M=W_B(G,S_n)$.

The arithmetic group embeds in the same wreath product because the deck action on $Y$ is defined over $\mathbf Q$. At infinity all poles have split fibers for $Y\to C$ over their residue fields. The orbits of geometric inertia on the sheets correspond to geometric points of $Y$ above infinity. For each pole label those points by $G$ equivariantly under the absolute Galois action, using splitting. Each block within that pole cycle meets each of its $|G|$ inertia orbits exactly once by étaleness. Use the orbit labels as the origins and coordinates in those blocks. The decomposition group then acts by pure permutations of blocks, since it transports each orbit to the orbit with the same label over the conjugate pole. Its sum is zero. The decomposition group maps onto the constant field group because infinity has a unique extension to the rational function field over the constant field, and geometric monodromy acts transitively on the places above that extension. Thus the arithmetic group is generated by $M$ and this decomposition group. It equals $M$. Finally passage to the rational sign field of §3 gives $W_B(G,A_n)$, proving Claim 1.

## 6. Exact index of extraction

Suppose $n\ge5$ and $|A_n|>|G|$. Let $N$ denote the sum-zero base. The subgroup $N\rtimes A_n$ is perfect. Indeed $N$ is generated by $a_i a_j^{-1}$ for $i\ne j$ by the commutator calculation above. In the abelianization of the semidirect product all these pairs for fixed $a$ have identical image by two-transitivity. The product of pairs on $(i,j)$ and $(j,k)$ is the pair on $(i,k)$, forcing their common image to be trivial. The alternating group is perfect as well.

More strongly, any homomorphism killing pure $A_n$ kills $N$ by the same argument, even for a nonabelian target. A subgroup of index $r<n$ contains $N\rtimes A_n$ because the coset action kills $A_n$ by simplicity and $r!<n!/2$. Every map from this subgroup to $G$ again kills $A_n$ and $N$. The remaining quotient embeds in $B\times C_2$ by the sum and sign maps. Thus no such subgroup surjects onto nonabelian $G$. At index $n$ the stabilizer of a block surjects by its coordinate, since any coordinate value can be balanced in a second block. This establishes the claimed minimum.

That block field in the construction is the function field of $C$ or of its sign pullback. One may take $C$ of positive genus, in which case a nonconstant rational map from the line to it is impossible by Riemann–Hurwitz. Neither the index calculation nor this genus observation rules out other constructions of $G$.


## 7. An arithmetic consequence in every large degree

For every finite $G$ and each sufficiently large $n$ there are infinitely many degree-$n$ number fields $K$ with normal closure group $A_n$ over which $G$ has a regular realization over $K(z)$. Their normal closures can be chosen successively linearly disjoint over $\mathbf Q$ and disjoint from a prescribed finite extension.

Indeed, take the pointed parameter curve in §4. The generic regular cover there spreads out over a nonempty open of $C$ with geometrically integral fibers of the same degree and the same deck action. To see this, remove the branch divisor on the relative line, spread the finite étale torsor out by clearing denominators and shrink the curve so the geometric fibers of its total space over the curve remain integral, using constructibility of geometric integrality. Apply Claim 2 and specialize the sign parameter by Hilbert irreducibility, keeping the full group, away from the images of the finitely many omitted points. Apply it to the compositum with any fixed finite Galois extension of constants to ensure disjointness, since regularity gives the direct product before specialization. The degree-$n$ point on the pullback maps to a point of $C$ with the same residue field, because the other projection of the fiber product has been specialized at a rational value and we avoided ramification. Iterate with the previous closures added to the constants.

In particular the available degrees include consecutive integers. That still does not give a degree-one point on the open curve. For an elementary warning, remove all points with $y=0$ and infinity from $y^2=x^3-x$. The resulting open has no rational points by Fermat's right-triangle theorem, since a point would give a rational right triangle of area one with legs $|(x^2-1)/y|,|2x/y|$. Its projective completion is pointed, so the same specialization argument gives points of all sufficiently large degrees with alternating normal closure.

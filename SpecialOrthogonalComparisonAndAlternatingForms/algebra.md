# Special orthogonal comparison by ordinary tensor decisions

All spaces are based over $k=\mathbb F_3$. We study comparison of named diagrams of vectors, subspaces, linear maps and bilinear maps. A vertex $V$ carries a nondegenerate symmetric bilinear form $B$ with fixed scalar output. Let $G\le O(V,B)$ be the projection of the actual automorphism group there. We ask for positive determinant on this vertex. The other vertices and the kernel of the projection are unrestricted.

We use deterministic Turing reductions to ordinary three-tensor isomorphism (TI). Vector, subspace and induced quotient image pins give ordinary queries. Pack lists into a bounded signature using direct sums with projections encoded by a family of operators indexed by a space fixed pointwise by a shift and a first vector. Encode linear arrows by zero extension, pins from a fixed line and bilinear arrows on disjoint ports tied by identities to their summands. Apply [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). No witness oracle is used.

## 1. Results

**Theorem 1.** For explicit input size $N$ and a supplied upper bound $d_0$ on
$$
                        d=\nu_3([O(V,B):G]),
$$
the whole projected comparison coset on $V$ can be recovered deterministically as empty or by a comparison matrix and generators of $G$, at total cost
$$
                   3^{O(\sqrt{d_0+1})}\operatorname{poly}(N)
$$
including ordinary TI decisions. In particular this resolves reversal and fixed signs in polynomial time if $d_0=O(\log^2 N)$. No generators or flag need be supplied. This is a promised bound. A large index in the general linear group is harmless here.

We prove a more local sufficient condition involving a hidden isotropic flag. There is also a symplectic variant for recovering the projection. The proof extends [the general linear sampling method](../HiddenFlagsAndTensorOrientation/counting.md) to nonabelian groups with quadratic orbits.

**Theorem 2.** For sufficiently large $n=\dim V$, the least possible maximum vertex dimension of a tensor system with at most three legs per tensor whose automorphisms project onto exactly $\mathrm{SO}(V,B)$ is
$$
 \begin{cases}
 2^m&n=2m+1,\\
 2^{m-1}&n=2m\text{ and the form is split},\\
 2^m&n=2m\text{ and the form is nonsplit}.
 \end{cases}
$$
The number of auxiliary spaces and relations is arbitrary. The width includes the distinguished vertex. Repeated spaces and duals are allowed and no faithful lift is assumed. The upper construction can be added to any isometric comparison in compatible frames. The lower bound concerns a fixed system imposing a subgroup on a free orthogonal vertex. It gives no lower bound for general reductions reading the data.

## 2. Isotropic flags and orbit geometry

In a Witt basis write $V$ as hyperbolic pairs $e_i,f_i$, $1\le i\le l$, with an anisotropic remainder of dimension at most two. Indeed diagonalize and split off pairs. Among three diagonal entries one can use two opposite norms or three equal norms to obtain an isotropic vector. A dual partner can be made isotropic by subtracting a multiple of that vector. Thus $l\ge(n-2)/2$.

For a totally isotropic subspace $E$ let $U_E$ fix $E$ pointwise and act trivially on $E^\perp/E$ within the isometry group. Use coordinates $E\oplus W\oplus E^*$ with $W$ nondegenerate. For $A:E^*\to W$ define $c'(A^*w)=B_W(w,Ac')$. Elements of $U_E$ are exactly
$$
 u(A,Z)(x,w,c)=
 (x-A^*w+(Z-\tfrac12 A^*A)c,\ w+Ac,\ c),\qquad Z^t=-Z.
$$
Indeed the last component follows from pairing with $E$ and the other blocks follow by preserving the pairings with $W$ and on $E^*$. Multiplication adds the $A$'s and adds the $Z$'s with correction $(A'{}^*A-A^*A')/2$. Twice that correction is the commutator parameter. Thus the pairs belonging to **any** subgroup form a linear space. Remove the correction by a power of the commutator and use primeness of the field.

A complete isotropic flag $E_1<\cdots<E_l$ with $\dim E_t=t$ is admissible for an integer $b\ge1$ if
$$
                  \log_3 [U_{E_t}:U_{E_t}\cap G]\le b^2
                         \qquad(1\le t\le l).
$$
No invariance is required. For Theorem 1 take $b=\max(1,\lceil\sqrt{d_0}\rceil)$. A Sylow three-subgroup of $G$ lies in an ambient Sylow three-subgroup. A three-group fixes a nonzero vector on a nonzero space by orbit counting. If it has no fixed isotropic vector, its common fixed space is anisotropic and nondegenerate, and any nonzero orthogonal complement would supply another fixed vector. Thus in positive Witt index there is a fixed isotropic line. Continue on the perpendicular quotient. On the terminal anisotropic space the action is trivial by the same argument. The group preserving this flag with trivial action on its lines and anisotropic quotient is unitriangular and contains every $U_{E_t}$. By maximality it equals the ambient Sylow group. Intersection now gives admissibility.

**Heredity.** The action of $G_v$ on $v^\perp/kv$ inherits the bound for every nonzero isotropic $v$. Adapt the old flag basis so $v$ is one of $e_j,f_j$. If $v\in E_l^\perp$ then $v\in E_l$ by anisotropy. Otherwise at the first $j$ with $B(v,E_j)\ne0$ choose $e_j$ dual to $v$ and arrange the other $e_i$ perpendicular to $v$ by triangular changes. Complete the remaining pairs in the orthogonal complement. Delete this pair. The new shear group at dimension $t$ embeds by identity on the deleted pair into $U_{E_t}$ for $t<j$ and $U_{E_{t+1}}$ otherwise. Intersection with $G$ proves heredity.

### Two facts on one cut

Put $t=\dim E$, $D=G\cap U_E$, and let $\mathcal A$ be the space of available $A$ parameters. For $y=(x,w,c)$ the middle coordinates of $Dy$ form $w+\mathcal A c$. The deficit of $\mathcal A$ in the full map space is at most $b^2$ on an admissible cut. Call $y$ good there if $\operatorname{codim}_W\mathcal A c\le b$. All other vectors lie in a subspace of codimension at least $t-b$. Indeed for independent $c_i$ the individual deficits sum to at most $b^2$ by simultaneous evaluation before restriction. Thus bad $c$'s span at most $b$ dimensions. A good point has $|Dy|\ge 3^{n-2t-b}$.

An orbit of **any** subgroup of $U_E$ is defined by equations of degree at most two. On its linear parameter space take a linear section of $(A,Z)\mapsto Ac$ over the image. At middle displacement $z$ this gives first-coordinate displacement $p(z)$ of degree at most two. Elements with $Ac=0$ move the original point by precisely a linear space $L$ of first-coordinate displacements since $A^*Ac=0$. Applying the section after such a move preserves the extra displacement since $U_E$ fixes $E$ pointwise. The fiber over $z$ is exactly $x+p(z)+L$ by division in the group. Enforce the last coordinate, affine middle space and membership in this fiber, extending $p$ by a linear projection on its argument.

## 3. A deterministic sample for quadratic systems

We use the sum of two small-bias sources as in [Bogdanov and Viola](https://www.cs.columbia.edu/~viola/papers/gen.pdf) and Emanuele Viola, *The Sum of d Small-Bias Generators Fools Polynomials of Degree d*. For $0<\eta<1/4$ we need a multiset of size $\operatorname{poly}(n,1/\eta)$ whose mass on the simultaneous zeros of **any number** of quadratic and linear equations differs from uniform by at most $\eta$.

List sums $X+Y$ with multiplicity from independent copies of a source of bias $\epsilon=\eta^4/100$. One such source is
$$
            (\operatorname{Tr}_{L/k}(x y^j))_{0\le j<n},
                         \qquad x,y\in L
$$
for the smallest extension of size exceeding $n/\epsilon$. A defining polynomial can be found even by trial division within the bound. For any nonzero linear form the average of its additive character over $x$ vanishes except at roots of the corresponding nonzero polynomial in $y$.

For a quadratic $Q$ let $R$ be its polar rank and $\psi$ a nontrivial additive character of $k$. Cauchy–Schwarz in $X$ gives
$$
 |\mathbb E\psi(Q(X+Y))|^2
 \le \Pr[Y-Y'\text{ lies in the polar radical}]+\epsilon
 \le 3^{-R}+\epsilon^2+\epsilon ,
$$
using an independent $Y'$ and the character expansion of a subspace indicator. For uniform input the analogous upper bound is $3^{-R}$. If $3^{-R}\le\eta^2/16$ these estimates give error at most $\eta$. Otherwise $Q$ factors through at most $R+1$ linear forms including its linear term. The distribution of those coordinates on $X+Y$ differs from uniform on their image in total absolute mass by at most $3^{R+1}\epsilon^2$ by Fourier inversion using independent coordinates. This is at most $\eta$. Finally expand the simultaneous zero indicator as the average of characters of all linear combinations of the equations. The same error follows without enumerating those combinations.

## 4. Recovery and generation

Use $\eta=3^{-60b-5}$. Check ordinary comparison first. Use the current perpendicular quotient and actual projected stabilizer at each stage, still denoted by $V,G$. The flag condition persists by heredity. Stop at $n\le 60b+4$, when all possible vector images can be tried one basis vector at a time.

Above that threshold form the sample in any basis. Classify its nonzero isotropic points into $G$-orbits by ordinary self-queries pinning one point to another. Choose $v$ from a class of largest sample mass counting multiplicities, with denominator the entire sample size. Write $O=Gv$.

* At $t=2b$ some nonzero isotropic point is good. Every nonzero $c$ occurs on $(0,0,c)$ and the bad $c$'s do not span. Its $D$-orbit has density at least $3^{-5b}$. Section 3 thus gives mass at least $3^{-5b}-\eta$ for the chosen class.
* At $t=8b$ all bad points are in a subspace of mass at most $3^{-7b}+\eta$. Thus $O$ contains a good point here and $|O|\ge 3^{n-17b}$.
* At $t=22b$ there are at most $3^{n-21b}<|O|/2$ bad points. Each good point of $O$ lies in a $D$-orbit of density at least $3^{-45b}$ contained in $O$.

The corresponding target orbit has the same size and the target has an admissible flag by conjugacy. The last bullet ensures its sample meets that orbit. Pin a feasible target point and recurse on the perpendicular quotient. Quotient pins prescribe images modulo previous matched subspaces by inclusions and projections. The full chain specifies the graded maps of a self-dual flag since opposite layers are determined by the pairing. At the bottom prescribe the remaining nondegenerate map by vector tests. To obtain an actual projected matrix refine each column image modulo successively shorter prefixes of preceding layers in adapted bases. Each digit has three alternatives. Every intermediate subspace has a known image since all graded maps are fixed.

### Obtaining the whole group

Follow a single chain of identity choices for generation. At a stage let $H$ be the current group on the original vertex acting on this quotient through $G$. For each sampled $u\in O$ complete a lift sending $v$ to $u$ by the preceding search with this pair already pinned. Put $J$ equal to the subgroup generated by these lifts and $H_v$. Thus $H_u\le J$ for any $u\in Jv$ by conjugation.

For a good point in the last bullet let $F$ be its $D$-orbit. All sampled points of $F$ belong to $Jv$, and there is at least one, say $u$. Write $\widehat D$ for the preimage of $D$ in $H$. Then
$$
                        Jv\cap F=(J\cap\widehat D)u .
$$
An element of $\widehat D$ having the same effect on $u$ as an element of $J$ differs from it by an element of $H_u\le J$. Thus both $Jv\cap F$ and $F$ are orbits of subgroups of $U_{E_{22b}}$. Both are sampled to error at most $\eta$ and their sample masses agree. If properly contained the smaller orbit would have size at most $|F|/3$ by the three-group order formula, contradicting $2\eta<(2/3)3^{-45b}$. Therefore $Jv$ contains all good points of $O$, more than half. Since $H_v\le J$, the index $[H:J]=|O|/|Jv|$ is one.

Only generation of $H_v$ continues recursively. All other branches need one greedy search. At the bottom take stabilizer transversals for every feasible basis image, followed by transversals for each triangular digit, always continuing the chain at identity. This generates the projected kernel. The number of levels is linear apart from polynomially many digit pins, and total cost is a fixed polynomial in $N$ and sample size. Reading signs of a representative and the generators proves Theorem 1.

## 5. Alternating forms

Use the pairing $c'(x)-c(x')+B_W(w,w')$ with alternating $B_W$. Define $c'(A^*w)=B_W(w,Ac')$ as before. The same shear formula now uses **symmetric** $Z$. Indeed the linear term cancels the cross pairings and the quadratic term cancels $B_W(Ac,Ac')$. The group law, commutator correction and orbit description are unchanged in this convention. All vectors are isotropic and the anisotropic remainder vanishes. Use the dual pairing to normalize each deleted pair. The proof thus gives the entire projection for symplectic actions as well.

## 6. Orthogonal groups needed for the width argument

We prove Theorem 2 using finite group arguments and the exterior algebra construction of Clifford modules. The lifting step adapts [the width argument for special linear groups](../ArithmeticObstructionsAndDeterminantConstraints/next-geometry.md). The new issue is that an even sign group may lift to a genuinely noncommutative group.

In all large dimensions write $\Omega$ for the subgroup generated by the $U_{ke}$ for isotropic lines. The following elementary facts also specify which group is meant when applying the width bound to reflection tests.

* This subgroup is normal in $O$ and transitive on nonzero vectors of each given norm. Indeed fix a hyperbolic pair $e,f$ and write a vector as $\alpha e+\beta f+w$. With $\beta\ne0$, the group $U_{ke}$ can set $w$ arbitrarily, with $\alpha$ forced by the norm. The reverse operation works with $\alpha\ne0$. The complement represents all norms since it contains a hyperbolic plane. Thus with $\beta\ne0$ one can first arrange $\alpha=1$ and then reach a fixed representative with this $\alpha$. If only $\alpha$ is nonzero among the two coefficients, first arrange $\beta=1$. When both vanish and $w\ne0$, a shear changes $\alpha$ by an arbitrary scalar.
* The orthogonal group is generated by reflections. Indeed for two vectors of equal nonzero norm, the difference or the sum of the two vectors is nonsingular, giving a reflection matching one to the other up to sign. Correct the sign by one further reflection if needed, then induct on the orthogonal complement of a nonsingular vector. By transitivity, reflections of the same norm type have the same image modulo $\Omega$. Representatives of the two types can be chosen perpendicular, so $[O\mathbin{:}\Omega]\le4$. In particular products of two same-type reflections lie in $\Omega$.
* The group $\Omega$ is perfect. On a complement of a hyperbolic pair it contains the even sign changes on a homogeneous orthogonal block of codimension at most one, since these are products of two equal-norm reflections. More directly, it contains the analogous even changes for **any** chosen orthogonal pair of equal norms in the complement. Their commutators with $U_{ke}$ supply the shear directions in these pairs. They span the whole complement, since any nonsingular vector can be completed by a perpendicular vector of the same norm. Hence each $U_{ke}$ lies in the derived group. In particular $\Omega=O'$.
* The reflections of either one given norm type generate a group containing $\Omega$. Their subgroup is normal in $O$. Commuting a reflection of that type in the complement with $U_{ke}$ gives all shear parameters along its axis. Such axes span the complement. In an orthogonal basis one can prescribe a nonzero coefficient on any coordinate and fill the others to obtain the required norm, then subtract its image under a coordinate sign change.
* The group $\Omega$ carries any ordered nonsingular orthogonal pair of equal norms to any other such pair with the same two norms. First use an isometry by diagonal classification, then correct its class modulo $\Omega$ using reflections of both types in the target complement. For classification, two equal diagonal signs can both be negated using the sum and difference basis, so dimension and determinant class suffice.

Here and below a homogeneous block has an orthogonal basis with all norms equal. Either type is available on a block of dimension $n-1$, by choosing the remaining line with the required determinant class. In odd dimension one type is available on the entire space. In even dimension this is possible exactly for square determinant. A split space of dimension $2m$ has determinant class $(-1)^m$.

## 7. Lifting the even sign group

Suppose an ordinary system of width $w$ projects onto a group containing $\Omega$ on $V$. Assume $w<2^{\lfloor n/2\rfloor}$. Choose an inclusion-minimal subgroup $M$ of the preimage of $\Omega$ still surjecting onto it, with kernel $K$. Then $M$ is perfect. For a Sylow subgroup $P$ of $K$, conjugacy in $K$ gives $M=K N_M(P)$, hence $P$ is normal in $M$ by minimality. Thus $K$ is a direct product of its Sylow groups.

### The prime-to-three kernel is central

For a prime $\ell\ne3$ the image $P_0$ of the Sylow $\ell$-subgroup of $K$ on a vertex of dimension $a$ is generated by at most $2a$ elements. Indeed over an algebraic closure a finite $\ell$-group in cross characteristic is monomial. To see this, pass to the faithful image on each irreducible summand. If nonabelian, take a noncentral element central modulo the center. It generates with the center a normal abelian subgroup with more than one eigenspace, permuted transitively. Induct on the stabilizer action on one eigenspace and transport the basis. The diagonal part now requires at most $a$ generators, and the permutation image at most $\nu_\ell(a!)\le a$.

The action by conjugation on $P_0/\Phi(P_0)$ factors through $\Omega$, since the other Sylow groups commute with this one. Every nontrivial representation of $\Omega$ in characteristic $\ell\ne3$ has dimension at least $3^{n-4}/4$ in large dimension. Indeed some $U_{ke}$ acts nontrivially. Over an algebraic closure its weights are indexed by the vectors of the nondegenerate complement of dimension $n-2$ using the pairing. The embedded $\Omega$ of that complement acts transitively on the nonzero vectors of a given norm. Each such class has at least $3^{n-4}/4$ elements, by fixing a nonzero coefficient at a hyperbolic pair, choosing the entire remaining vector and solving for the partner coefficient. The complement subgroup embeds since its line shears extend by identity. The whole weight orbit must occur.

Thus the Frattini quotient action is trivial, since $2w<3^{n-4}/4$ eventually. The automorphisms acting trivially on this quotient form an $\ell$-group. They act freely on ordered lifts of a basis, which all generate and whose number is an $\ell$-power. Perfectness now forces the action on $P_0$ to be trivial. This holds at every vertex, proving centrality.

### The two alternatives

Choose a homogeneous block of dimension $r=n$ if possible and otherwise $r=n-1$. Write $D$ for its even sign changes. Both $D$ and the alternating permutations belong to $\Omega$, since coordinate swaps are reflections of a common type. A Sylow two-subgroup $T$ of the preimage of $D$ in $M$ maps onto $D$ with central kernel $K_2$, the Sylow two-subgroup of $K$. The normalizer of $T$ in $M$ induces every alternating permutation, by adjusting lifts via Sylow conjugacy in the preimage of $D$. The normalizing part of $K$ centralizes $T$. Indeed after separating off the central $K_2$ the commutators lie in the intersection of $T$ and the normal odd part of $K$. Hence the alternating group acts unambiguously on $T$, trivially on $K_2$.

Commutators in $T$ define an invariant alternating pairing on $D$ with values in the elements of $K_2$ killed by squaring. Write signs as even subsets and $d_{ij}$ for a pair. All overlapping distinct pairs have one common commutator $z$ by alternating permutations. Disjoint pairs commute in the lift since one pair splits into two pairs each meeting the other once. Thus the pairing is the binary dot product with value $z$. For $z\ne1$ it has rank $2\lfloor(r-1)/2\rfloor$, since only the all-ones vector can contribute to the radical.

If $z\ne1$, at least one vertex has a nonzero negative eigenspace for this central element. Its dimension is divisible by $2^{\lfloor(r-1)/2\rfloor}$. Over an algebraic closure lift a symplectic basis of the nondegenerate part of the pairing. One half consists of commuting diagonalizable elements. The other half independently flips their eigenvalue signs. The simultaneous eigenspaces therefore come in equal-dimensional families of this size. This proves the required lower bound except for a possible factor of two in even nonsplit dimension.

If $z=1$, there is an alternating-permutation-equivariant complement to $K_2$ in $T$. In additive notation $[T,\operatorname{Alt}_r]$ is killed by two because $2T$ lies in the fixed kernel. It maps onto $D$ since differences of pairs with a common letter give all pairs. Choose a lift of $d_{ij}$ there. The pointwise stabilizer of $i,j$ fixes it by perfectness, since differences give a homomorphism to the fixed kernel. A double transposition swapping $i,j$ and two spare letters also fixes it. Indeed for a further spare $h$, add a lift of $d_{ih}$ to its image under this involution. The sum is a fixed lift of $d_{ij}$, and all lifts differ by fixed elements. Thus one may transport a single lift to an equivariant list $a_{ij}$. The triangle sums $a_{ij}+a_{jh}+a_{ih}$ are one fixed kernel element. Add it to each lift to make these sums zero. This gives a linear section by using pairs through one coordinate as a basis.

Decompose each vertex for this complement. Each weight is a subset of the $r$ letters modulo complement, with multiplicity invariant under alternating permutations. If its smallest representative has size at least $\lceil r/3\rceil$ its orbit has size at least
$$
                      \tfrac12\binom r{\lceil r/3\rceil}>2^{\lfloor n/2\rfloor}
$$
for sufficiently large $n$ by Stirling's formula. So every weight has a unique representative of size strictly below $r/3$. Let **all** sign changes act by these representatives. In any nonzero component of a fixed tensor of up to three legs their sum is zero or the all-ones vector. Their supports miss a coordinate, so the sum is zero. The enlarged action preserves every tensor and gives an individual coordinate reflection on the original vertex. It fixes any vertex fixed pointwise by the original lifts.

In particular below width $2^{\lfloor(n-2)/2\rfloor}$ a projection containing $\Omega$ contains the full orthogonal group. Perform the argument on blocks of dimension $n-1$ of either norm type, then use transitivity. This conclusion also applies when the projection originally had elements outside the orthogonal group.

## 8. The extra factor of two for nonsplit spaces

Let $n=2m$ be nonsplit, $w<2^m$ and $z\ne1$. The selected negative eigenspace has dimension $2^{m-1}$ by divisibility. The preceding weight argument proves it absolutely irreducible under $T$, since the commuting half now has one-dimensional weight spaces permuted transitively by the flips. It is $M$-stable by centrality of $z$. The normal three-subgroup of $K$ acts trivially on it since the fixed space is nonzero and $M$-invariant. The other Sylow subgroups act by scalars by centrality and absolute irreducibility. Hence on this space all lifts in $M$ of a single element of $\Omega$ differ only by $\pm1$.

Let $P_{ij}$ act by a lift of $d_{ij}$. Their squares are one common scalar $\lambda$ by conjugacy. Overlapping pair lifts anticommute and their product lifts another pair, so $\lambda=-\lambda^2$ and $\lambda=-1$. A lift of a sign on any even subset of size $2a$ therefore has square $(-1)^a$, by disjoint pairs.

If $m$ is odd, the nonsplit space has square determinant and $r=n$. The all-ones sign lift commutes with $T$, so acts by a ternary scalar. Its square would be $-1$, impossible.

If $m$ is even choose $r=n-1$ orthogonal unit vectors and a remaining vector of norm $-1$. For $i\le r$ let $P_i$ lift the subset missing just $i$ in the block. Then $P_i^2=-I$ since $m-1$ is odd, and different $P_i$ anticommute. Their ordered product is scalar, and they generate the action of $T$ up to scalars since their subsets span $D$.

Take the isometry swapping the first two vectors and negating the exceptional vector. It is a product of two perpendicular reflections of norm $-1$ and lies in $\Omega$. Its negative plane has an orthogonal basis of two unit vectors by the sum and difference change. Thus it is conjugate in $\Omega$ to $d_{12}$ by Section 6. A lift has matrix $R$ with $R^2=-I$. Conjugation by $R$ exchanges $P_1,P_2$ up to a common sign $\tau$, and acts by signs on the others. Those signs coincide since alternating permutations of the remaining block coordinates commute with the underlying isometry and their lifts commute with $R$ up to scalar. Conjugating the scalar product $P_1\cdots P_r$ gives one minus from exchanging the first pair. The common sign is therefore negative since $r-2$ is odd. But $P_1+\tau P_2$ has exactly this conjugation action by anticommutation, and its square is $-2I=I$. Its ratio with $R$ commutes with $T$ and must be a ternary scalar. This contradicts $R^2=-I$, finishing the lower bound.

## 9. Systems attaining the width

Here is an explicit Clifford construction. For general background see [Quadratic Forms, Chapter 13](https://www-fourier.univ-grenoble-alpes.fr/~peters/Books/QuadraticForms/QuadForms.pdf#page=251). We give the needed identities so that the field and parity distinctions are explicit. Use the metric with fixed scalar output in every case and no free auxiliary vertices.

In even split dimension write $q(v)=B(v,v)/2$ in coordinates $v=(x,f)$ as $f(x)$ on $L\oplus L^*$. On the exterior algebra $S=\bigwedge L$ use $c(v)$ equal to wedge by $x$ plus contraction by $f$. It exchanges even and odd parts $S^+,S^-$ and satisfies
$$
            c(v)^2=q(v)I,\qquad c(u)c(v)+c(v)c(u)=B(u,v)I.
$$
Use only the two parts as separate moving vertices and the two bilinear actions $V\times S^\pm\to S^\mp$. Each part has dimension $2^{m-1}$. We reason on their direct sum without naming it as an additional vertex.

For nonsingular $a$, conjugation by $c(a)$ sends $c(v)$ to $-c(s_a v)$ for the reflection $s_a$. Thus products of evenly many reflections lift by even products, which preserve the two parts. Write $\Gamma$ for the parity operator. For an odd product, multiplying the corresponding operator on $S$ by $\Gamma$ gives an intertwiner implementing the desired isometry, but exchanging the parts. Every other intertwiner is its scalar multiple. Indeed wedge and contraction generate all matrix units. Products of wedge and contraction in the same coordinate give projections testing the presence or absence of a basis letter, then insertions and deletions connect all basis monomials. Thus an odd product admits no part-preserving lift.

For even nonsplit dimension write the space as $m-1$ hyperbolic pairs and an anisotropic plane. Rescale the form so that $q$ is $x^2+y^2$ on the plane, since its two diagonal coefficients are equal. Use a **single** vertex $S=(\bigwedge L)\otimes k^2$ of dimension $2^m$, where $\dim L=m-1$. Let the hyperbolic Clifford operators act on the first factor. Write $\Gamma_L$ for its parity operator. Use as the two remaining generators $\Gamma_L\otimes A$ and $\Gamma_L\otimes D$, where
$$
             A=\begin{pmatrix}1&0\\0&-1\end{pmatrix},
       \qquad D=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
$$
They square to one and anticommute with one another and the hyperbolic operators. The full list again generates the matrix algebra since the first-factor matrices are available and $A,D$ generate the second factor. Mark the linear operator $J=\Gamma_L\otimes AD$. It squares to $-I$ and anticommutes with every vector operator. Products of evenly many reflections lift by even products commuting with $J$. For an odd product, multiplication of the corresponding operator by $J$ gives an intertwiner implementing the isometry, but anticommuting with $J$. All intertwiners implementing this isometry are proportional by the matrix-unit argument, so none preserves the marked operator.

In odd dimension rescale the form so the remaining anisotropic basis vector has $q$-value one. Use a single vertex $S$ of dimension $2^m$ and use $\Gamma$ as the additional generator $c(v)$ for this vector. The relations hold for the rescaled form. Every positive isometry lifts as before. An odd product of reflections would give an operator implementing the isometry with a minus sign on the whole generating space. If an actual lift existed, division would give an operator anticommuting with all generators. Anticommutation with the first $2m$ forces it to be a scalar multiple of $\Gamma$ by the matrix-unit argument. This cannot anticommute with $\Gamma$ itself. This proves Theorem 2. $\square$

For isometric inputs of different frames, match the forms by diagonalization and correct the reference determinant by a reflection on the target when necessary. For fixed compatible frames the action equations for one lift have exactly the common scalar freedom by the same commutant calculation. Thus every positive matrix has exactly two lifts in all three constructions. The count refers to the displayed system before any further packing into ordinary TI.

## 10. Preserving witnesses costs more than preserving feasibility

A reduction used for exact comparison counts or parity may need a stronger property than existence of a lift. There is an exponential cost difference for this same width problem.

**Theorem 3.** Require projection onto $\mathrm{SO}(V,B)$ with an **odd** number of lifts per projected element. The same bounds below hold if exactly one lift is required. Put $r=n$ when $V$ has a homogeneous orthogonal basis and $r=n-1$ otherwise. For sufficiently large $n$ the minimum width $w_{\rm odd}$ satisfies
$$
            \binom r{\lceil r/3\rceil}
                 \le w_{\rm odd}\le
            \binom n{\lceil n/3\rceil}.
$$
In particular the answer is exact for all odd dimensions and all square determinants. In the remaining case the bounds differ by at most a constant factor. Both parity-preserving and bijective lifts have width
$$
                 \Theta\left(\frac{(3/2^{2/3})^n}{\sqrt n}\right)
$$
by Stirling's formula, whereas arbitrary lifts have width $\Theta(2^{n/2})$.

**Proof.** The fibers of the automorphism projection are cosets of its kernel. The hypothesis makes this kernel odd. Take the preimage of the even signs $D$ on the homogeneous block in the **full** automorphism group. Its Sylow two-subgroup maps isomorphically to $D$. Each alternating coordinate permutation lifts, and can be adjusted to normalize this same two-subgroup by Sylow conjugacy. Thus we have the permutation-invariant weight multiplicities of Section 7 without its width assumption or any kernel centrality argument. Below the displayed lower bound all characters have unique representatives of size below $r/3$. Indeed a larger minimal support forces at least the lower bound by its orbit size, including the half-size case where $\tfrac12\binom r{r/2}>\binom r{\lceil r/3\rceil}$ eventually. Extending to all sign changes again gives a forbidden reflection.

For the upper bound name the form and the exterior powers through $j=\lceil n/3\rceil$, forced by successive wedge multiplication arrows. Split $n$ into three positive parts at most $j$ and mark the trilinear map on those exterior powers that wedges into the top power and evaluates in the given volume frame. Its preservation is determinant one. All induced maps are unique by spanning. This proves the bounds, including the unique-lift upper bound. $\square$

Thus a budget of **two lifts per projected element** attains the unrestricted minimum of Theorem 2 for all three types. At any width strictly below the lower bound in Theorem 3, an exact projection onto the special orthogonal group must have even kernel. Counting extensions modulo two then gives zero for every projected element. This applies even to integer signs attached to the lifts, since both signs are one modulo two. An approach using a different witness space, or giving some lifts weight zero, is outside this last parity argument. All fiber sizes here refer to the named systems before any decision-only packing.

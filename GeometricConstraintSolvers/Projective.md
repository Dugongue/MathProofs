# From projective constraints to integral matrices and back

## 1. The transfer

Let the base be any commutative ring $R$. Start with a finite system on a product of projective spaces with homogeneous equations (multihomogeneous on a product). One can include affine variables and require membership in any specified finite union of basic opens, or impose finitely many such requirements. Thus every quasi-projective scheme with such a presentation is allowed. Write $X$ for its solution scheme.

**Theorem.** There is a symmetric partial matrix with unobserved diagonal, observation graph of maximum degree seven, and the following properties.

* The entire completion scheme $Y$ cut out by the four-by-four minors is affine. It maps to $X$ by a tower of torsors under vector bundles, of explicit total relative dimension $b$. Over any affine test scheme every solution lifts. This includes rings with nilpotents and nontrivial line bundles. For purely affine equations take $b=0$ and obtain an isomorphism.
* The observations are zeros and ones apart from one slot per external scalar used as a parameter. Arbitrary fixed integers can instead be built in binary. All constructions commute with coefficient specialization. The minimum size of a Gram factorization and the minimum determinantal rank of a completion over every nonzero test ring are both three for a yes instance and four otherwise. Determinantal rank here is the largest size of a nonzero minor. Over ordered fields the same minimum holds with a positive semidefinite requirement.
* One distinguished observation of value one can be changed to zero to make the rank-three problem solvable for **every** input. The modified scheme is affine space on all the unconstrained affine inputs to the circuit. Both this solution and the rank-four fallback have explicit formulas.
* For every finite $R$-algebra $A$,
$$
 \#Y(A)=|A|^b\#X(A).
$$
Lifting a given point of $Y$ across a nilpotent thickening of affine tests is possible exactly when its projected point lifts. In fact every specified lift downstairs is covered by a lift upstairs.

The proof combines the classical [Jouanolou construction](https://arxiv.org/abs/1509.02145) with a sparse arithmetic realization and a single extra coordinate. See also [Shitov, Section 4](https://arxiv.org/abs/1611.01559) for the rank-three arithmetic method. The sparse arithmetic part is recalled below to make the construction independently usable.

## 2. Eliminate projective coordinates without choosing a chart

For one point of $\mathbf P^{n-1}$ use an $n$ by $n$ matrix $E$ with trace one and all two-by-two minors zero. The minor equations give $E^2=(\operatorname{tr}E)E=E$. Its image is a direct summand, of rank one on every fibre by the minors and trace. Conversely any line subbundle $L$ of the trivial rank-$n$ bundle and any retraction onto $L$ give such an $E$. Retractions form a torsor under $\operatorname{Hom}(\mathcal O^n/L,L)$ of rank $n-1$.

Evaluate each multihomogeneous equation on all tuples of columns, one from each relevant projector. Locally some column of each projector generates its image, since the columns generate an invertible module. Hence these equations give exactly the pullback ideal, including multiplicities. Equivalently substitute $E z$ for each input and set all polynomial coefficients in the auxiliary vectors $z$ to zero. In particular there is no need to assume infinitely many residue-field elements.

For an open requirement take the list $h_1,\ldots,h_q$ of column evaluations of all the forms defining the allowed union. Require

$$
 \sum_{i=1}^q u_i h_i=1.
$$

This imposes membership in the union on every geometric fibre and gives a torsor of rank $q-1$ over that open, since the resulting row there is surjective. For an empty allowed union simply use an inconsistent affine equation. The tower has total rank the sum of these ranks and the $n-1$ for each projective variable. It is Zariski locally trivial at each step. The resulting scheme is affine by its displayed equations.

On affine tests all the displayed surjections split by projectivity. For a lift across a nilpotent ideal, start with any splitting over the larger ring. Its discrepancy with the specified splitting modulo the ideal belongs to the reduction of the bundle of differences and can be lifted, then subtracted. Iterate up the tower. The finite-ring formula follows since a constant rank $a$ projective module over a finite ring has $|A|^a$ elements, by decomposition into finite local factors. More generally over a field the construction multiplies the class in the Grothendieck ring of varieties (taking reductions) by $\mathbb L^b$, by scissor relations and local triviality. Thus over $\mathbb F_q$ the zeta functions obey $Z_Y(t)=Z_X(q^b t)$.

For polynomial size even with many projective inputs and binary degrees, use the cyclic convolution evaluation in [Geometry, Section 7](Geometry.md). The same argument applies to the open tests, with the number of coefficients actually used determining $q$. The simpler implementation for one projective factor uses the direct column evaluations.

## 3. Strict diagrams and simultaneous solutions

Let $X$ be a diagram of projective schemes indexed by a **finite category** $C$, allowing cycles, automorphisms and composition laws. Choose one embedding of each $X_j$ and its projector torsor $U_j$ of rank $b_j$. Put

$$
 Y_i=\prod_{f:i\to j}^{X_i} (X_i\times_{X_j}U_j),
$$

where all factors are pulled back along the indicated arrows and the product is over $X_i$. The identity factor is affine and the remaining projections are affine, so $Y_i$ is affine. For $g:i\to k$ send a tuple to the tuple at $k$ whose $f$ coordinate is its $fg$ coordinate. This is a strict functor, by associativity, with a natural projection to the input diagram. It gives a diagram of rank-three completion schemes by conjugating the maps through the affine isomorphisms of Section 4. Maps of completions here are regular maps. They need not be submatrix restrictions.

For **any** finite query diagram $D:J\to C$, the map

$$
 \lim_J Y_D\longrightarrow\lim_J X_D
$$

is a torsor under a vector bundle of rank $\sum_j b_j c_j$. Here $c_j$ counts the equivalence classes of pairs $(a,f:D(a)\to j)$ under $(a,fD(h))\sim(a',f)$ for $h:a\to a'$. Indeed over a compatible tuple of input points the corresponding images in $X_j$ are identical within each class. The lifted tuple amounts to exactly one independent retraction for each class. This is true on all tests. Thus even the count correction for a simultaneous fixed-point or equalizer test is known. Requiring one lift per occurrence without accounting for the identifications would generally overcount.

A finite graph of maps need not generate a finite category. In that case take one cover per variable and impose the inverse images of the prescribed graph relations on products of those covers. The resulting incidence system is again affine, with a single torsor per variable. This implements arbitrary finite lists of composable tests without requiring a strict affine lift of an infinite category. More generally for quantified point statements over any fixed ring, take the full preimage of each predicate, including equality of projected points. Surjectivity on points then transfers both quantifiers by induction. Equality of auxiliary coordinates is not the correct interpretation of equality downstairs.

## 4. Sparse Gram construction

First write the affine system as circuit gates with constants, addition, multiplication and equations $f_i=0$. Negatives use $x+y=0$. A parameter uses one designated observation. Every noninteger coefficient can be treated as a parameter. For integer data use binary doubling and addition. Use a new scalar $s$ pinned to one and impose $sf_i=0$ instead of the output tests. With $s=0$, all gate values are still uniquely determined by the original unconstrained affine inputs.


Over a commutative ring, a block matrix with an observed identity block of order $3$ has $4\times4$ minor ideal equal to the ideal of the entrywise Schur complement. Each Schur-complement entry is the minor bordering the identity block. Conversely when the Schur complement vanishes the full matrix factors through a free module of rank three, and all $4\times4$ minors vanish. This argument applies with different row and column index sets for the identity block.

Start with three disjoint triples $A,B,C$. For each pair of triples observe their off-diagonal cross block to be $I_3$, with its transpose prescribed by symmetry. Apply the chart to the block with rows $A$ and columns $B$. The $C$-rows agree with the $A$-rows throughout because their entries at $B$ are the same. Similarly the $C$-columns agree with the $B$-columns throughout because they have equal entries at $A$. In particular the $C,C$ block is $I_3$. Its entries, including its diagonal, were all unobserved. A second application of the chart with this principal block says that the entire completed matrix is the Gram matrix of vectors with coordinates in $R^3$, the three $C$-vertices being the standard basis. These coordinates are recovered by reading off entries against $C$, so they are unique over every $R$. Over an ordered field the Gram matrix is positive semidefinite.

Create a chain of additional disjoint anchor triples. To fix the first new triple, pin its $i$-th vertex against the $j$-th vertex of one of $A,B,C$, giving the value $\delta_{ij}$. For each $j$, use $A_j,B_j,C_j$ once each as $i$ ranges over the three values. The initial triples all represent the standard basis: the preceding rank chart identifies the $C$-rows with $A$ and the $C$-columns with $B$, and symmetry identifies both with $C$. Thus the nine pins force the first new triple to be the standard basis, with one extra observation at each initial vertex. For later triples, set each successive cross block to $I_3$, so the coordinates are forced by the preceding triple. Give each nonanchor vertex its own private triple from this chain. A binary coordinate pin on that vertex is an observed pairing with its private basis vector. All diagonals remain unspecified.

### Division-free arithmetic using three coordinates

Compile the affine presentation into addition, multiplication, constants $0,1$, and the switched tests on circuit wires. Binary doubling with additions encodes all positive constants. Negative constants are forced by addition to their opposites, and subtraction is a rearranged addition equation. Taking a wire for each intermediate output and imposing its defining gate preserves the original scheme, by algebraic substitution. Use a distinct wire occurrence for every input or output position of every gate and for every constant, parameter or final pin. Copies for one wire will be equated by a chain of pairings.

A scalar labelled $x$ is carried by a vertex $V_x=(x,x,1)$. To enforce this template pin its third coordinate to $1$, and pair it to zero with $D=(1,-1,0)$. Force $D$ by pinning its first and third coordinates to $1,0$, and pairing it to zero with the fixed vertex $(1,1,0)$. Use fresh such vertices in each occurrence. Make two readout vertices $C^1_x=(1,0,-x)$ and $C^2_x=(0,1,-x)$, by pinning their first two coordinates and pairing each to zero with $V_x$. These steps determine both auxiliary coordinates $-x$ without division.

For consecutive occurrences $x,x'$ of one wire, observe $V_x\cdot C^1_{x'}=0$. This is exactly $x=x'$. A wire constant pins the first coordinate of its chosen $V_x$ to $0$ or $1$. To supply a parameter $t$, set the first-coordinate observation for one chosen occurrence of its wire to $t$. All other appearances of the parameter receive its value through the wire chain.

For an addition $x+y=z$, make a fresh vertex $R=(x,y,1)$ by pinning coordinate three and pairing to zero with $C^1_x,C^2_y$. Make $R_z=(z,0,1)$ by two pins and pairing to zero with $C^1_z$. Make $L=(1,1,-z)$ by two pins and pairing to zero with $R_z$. The last observation $R\cdot L=0$ enforces $x+y=z$.

For multiplication $xy=z$, make $R=(x,z,1)$ by pinning its third coordinate and using $C^1_x,C^2_z$. Make $W=(1,y,1)$ by pinning both ones and using $C^2_y$. Make $L=(y,-1,0)$ by pinning its third coordinate and requiring $L\cdot W=0$ and $L\cdot F=1$ where $F=(0,-1,0)$. Force $F$ by pinning its first and third coordinates to zero and pairing it to $1$ with a fresh fixed $D=(1,-1,0)$ obtained as above. The observation $R\cdot L=0$ is precisely $xy=z$.

All the named nonanchor vertices are fresh whenever the construction requires separate pairings. Thus each specified unordered pair is used only once. Every constant observation above is $0$ or $1$. Except for the circuit equations and the wire equalities, each new coordinate is forced by a triangular unit-coefficient system over the coordinate ring. Consequently all auxiliary coordinates can be eliminated integrally, with polynomial inverses to reconstruct the coordinates and then the missing Gram entries. This gives the asserted scheme isomorphism, including in characteristic two and for nonreduced rings.

### Degree and size

Each of the initial nine vertices has six observed neighbors in the initial triples and at most one in the first new triple. Every new frame vertex has at most six cross-block neighbors and at most one nonframe neighbor, because its triple is private to one vertex. A wire vertex has its third-coordinate pin, one constant comparator, two readout pairings, at most one successor equality, and at most one constant or parameter pin. A readout vertex has two coordinate pins and one wire pairing, plus at most one incoming equality and one gate use. Each other gate vertex has at most four observed neighbors. The maximum is therefore seven. Every wire occurrence and gate involves only a bounded number of vertices with their frames and a bounded number of specified entries. In sparse observation-list format their total size is linear. Dense matrix format can also be written in polynomial time.

**One extra coordinate.** For any values of the affine inputs take the solution with $s=0$. Append a fourth coordinate equal to one at both endpoints of the single altered pin and zero elsewhere. This repairs just that observation because the diagonals are unobserved. The three original standard rows from $C$ and either affected row have determinant one in the enlarged factor, so a principal four-rowed minor is one. The lower bound three comes from the observed cross identity. This proves the claims of Section 1.

## 5. Arithmetic descent and congruence control

Let $X$ be projective over the ring of integers $O$ of a number field $K$, presented as above. Use the projector version of $Y$. Then

$$
 Y(O)\ne\varnothing\quad\Longleftrightarrow\quad X(K)\ne\varnothing .
$$

In fact $X(O)=X(K)$ by properness and separatedness over the Dedekind base. Concretely intersect each line over $K$ with the standard lattice. This gives a saturated rank-one projective submodule with projective quotient, since finite torsion-free modules over a Dedekind domain are projective. The equations hold by injection into $K$. Uniqueness follows from saturation. The same argument works over every completed local ring $O_v$. This step is why replacing all lines by single primitive vectors can lose solutions over a general number ring.

More precisely, writing $\pi:Y\to X$, in the product over all finite places we have

$$
 \overline{Y(O)}=(\prod_v\pi_v)^{-1}\!\left(\overline{X(K)}\right)
 \quad\text{in}\quad \prod_vY(O_v),
$$

where the right closure is in $\prod_v X(O_v)$ using the preceding identifications. Continuity gives one inclusion. In the other direction prescribe finitely many reductions modulo prime powers of a tuple on the right. The projected congruences are open conditions, so there is a global point satisfying them. Above it the chosen retractions at these levels differ from any global retraction by elements of the reduced projective modules of differences. These lift simultaneously by the Chinese remainder theorem. This proves the reverse inclusion. In particular finite-place weak approximation on $X_K$ is equivalent to congruence density for integral rank-three completions in the product of integral local completions when the latter product is nonempty. The valuation topology on projective points agrees with the reduction topology by the normalized coordinate charts. No archimedean density for integral entries is asserted.

**An exact solver for quadrics.** For an input consisting of one homogeneous quadratic form over $\mathbf Q$, clear denominators and apply the construction over $\mathbf Z$. Search in parallel for an integral rank-three completion and for a modulus with no such completion, first checking the real signature (a nontrivial radical already supplies a point). Hasse–Minkowski guarantees termination. Indeed insolubility at a finite place rules out a completion modulo some prime power by compactness of the integral matrix space and continuity of minors. Each modular question is finite. Conversely, an integral completion gives a rational point by reading its projector. This extends to any class with a proved Hasse principle and a real decision test. For the theorem on quadrics see [Browning and Zanoli, introduction](https://arxiv.org/pdf/2611.33932#page=1), where it is recalled as classical.

## 6. A typical-size law for sparse positive semidefinite completions

Here we use the following particular fixed circuit for each $n\ge d\ge2$. For a degree-$d$ form $F_a$ in $n+1$ variables with primitive integer coefficient vector $a$, let $H=\|a\|_2$. In place of projectors take the affine equations

$$
 \sum x_i u_i=1,\qquad F_a(x)=\sum_{|\alpha|=d} a_\alpha x^\alpha=0 .
$$

Use one observation for each coefficient. Compute each monomial by products, then multiply it by its own coefficient on a separate wire **before** summation. Apply Section 4 with this circuit. This alternative presentation works for existence over the integers, local integer rings and fields, where every projective point admits such coordinates. We do not use it for the general point-count correction.

Let $L(a)$ be the least maximum absolute **matrix entry**, including the unobserved diagonal, among integral rank-three completions. Set it to infinity if none exists. Write $M$ for the smallest sup norm of a primitive integral representative of a rational point. When finite,

$$
 2\left(\min_i |a_{d e_i}|\right)^2 M^{2d}
 \ \le\ L(a)\ \ll_{n,d}\ H^2 M^{2d}.
$$

Indeed a largest coordinate of any witness contributes the pure power wire $w=a_{d e_i}x_i^d$ and the corresponding diagonal $2w^2+1$. Conversely for a primitive minimal vector choose a coordinate of magnitude $M$. Solve the Bézout equation modulo $M$ using the other coordinates, taking their multipliers between zero and $M-1$, then solve for the remaining multiplier, of size $O_n(M)$. All wires are $O_{n,d}(HM^d)$, hence all pairings satisfy the upper bound.

Order the parameters modulo sign by $H\le A$, using the same sign convention throughout. Call a tuple locally soluble if the rank-three problem succeeds over the reals and every $\mathbf Z_p$. Except for $(d,n)=(2,2),(3,3)$, a proportion tending to one of locally soluble tuples satisfy

$$
 L(a)=H^{\,2+2d/(n+1-d)+o(1)} .
$$

Here the assertion means convergence in probability of the logarithmic exponent. Indeed [Browning, Le Boudec and Sawin, Theorem 2.2 and its following bounds](https://arxiv.org/pdf/2006.02356#page=5), [published in the Annals](https://annals.math.princeton.edu/2023/197-3/p03), give positive local density and $M=H^{1/(n+1-d)+o(1)}$ in that sense, since their height is the Euclidean norm to the power $n+1-d$. For each fixed $0<\epsilon<1$, the condition that some pure coefficient has absolute value below $H^{1-\epsilon}$ costs $O_{n,d,\epsilon}(A^{N-\epsilon})$ by box counting in $N$ coefficient coordinates. There are $\gg A^N$ primitive vectors by elementary Möbius inversion. This proves the formula by the two bounds.

**Separate conditional case.** Assuming [Browning and Zanoli, Theorems 1.1 and 1.4 and the bounds following Theorem 1.4](https://arxiv.org/pdf/2611.33932#page=3), the same result holds for cubic surfaces. This produces one fixed pattern with twenty varying integers for which the exponent is eight among locally soluble inputs, and more than 99.99 percent of all inputs have integral rank-three completions in the limiting distribution by their Corollary 1.2. Every remaining input admits rank four. This is a statement about the displayed structured family and ordering. It gives no law for a random observation graph, and the exponent depends on the chosen circuit.

For contrast the affine plane-curve family uses just $F_a(x,y)=0$, without a primitive vector. Under the separate unrestricted integral-zero estimate for independent uniform box coefficients and fixed degree bound $d\ge3$, the chance of rank three in that family is of order $1/H$ with $H$ the coefficient box radius. This is a direct implication of that research estimate, independent of the projective Fano argument.

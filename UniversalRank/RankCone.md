# Universal sections of a fixed linear rank cone

## 1. The result

For a nonempty collection of fields let $C_N$ be the closed conic hull of rank vectors of arrangements of $N$ subspaces over those fields. Coordinate $r(A)$ is the dimension of the sum indexed by $A$. Take the compact base $r([N])=1$. All assertions below hold **over each fixed field and over every nonempty collection of fields**, with the same formulas.

**Theorem 1.** For each positive integer $m$ there is a fixed $N$ and a fixed exposed face of the base of $C_N$, cut out by a sum of elementary rank inequalities with integer coefficients, with the following property. There is one rational linear map from this face to $\mathbb R^{2+m}$, with output written $(x,y,z)$. Everywhere on the face $y\ge x^2$. For each closed convex set $K\subseteq[0,1]^m$, even the empty set, there is a real $a$ such that

$$
\{z:(a,a^2,z)\text{ occurs}\}=K.
$$

Each nonempty such set is therefore a linear image of an exposed face of that face, by minimizing $y-2ax+a^2$. For the effective sets we can even expose the relevant nonempty face directly on the whole base by one rational linear form. For every **effectively closed** convex set the parameter can be chosen rational, effectively from a program describing its open complement. Neither $N$ nor the map depends on that program. The first face contains no normalized finite arrangement, even allowing finite conic combinations.

Effective closedness means the complement in the cube is a computably enumerable union of rational open boxes relative to the cube. No oracle for nonemptiness is needed. We seek no small bound on $N$.

**Consequences.**

* For a fixed number of subspaces it is undecidable whether a rational affine slice of the closed cone is nonempty. Even with a nonempty slice, the maximum of a fixed rank expression can be any prescribed upper semicomputable real in $[0,1]$ on suitable rational slices. Some maxima are noncomputable.
* In a fixed number of variables it is undecidable whether a rational linear form is **strictly positive** on all nonzero points of the closed cone. This remains true with non-strict validity promised. Equivalently one asks whether the form dominates some positive multiple of total rank. The distinction from ordinary weak validity is essential.
* One fixed projection of one fixed face has, after forgetting $z$, an infinite totally disconnected set of first coordinates at contact with $y=x^2$. Thus the cone cannot be definable in any o-minimal expansion of the real field.

[Hua Sun](https://arxiv.org/abs/2612.07556) proves non-semialgebraicity for $N\ge20$. We study universality with fixed ambient dimension. We read matrix computations from rank constraints, in the spirit of [von Staudt constructions](https://arxiv.org/abs/2012.07361) and work on [almost multilinear matroids](https://arxiv.org/abs/2206.03465). All translations are given below. A computation of unbounded duration can rule out a digit prefix of **fixed positive weight**, although the computation itself uses geometrically decreasing dimensions.

## 2. From paths to convex sets

Take an effectively closed set $D\subseteq[0,1]^s$. We will construct a finite list of integer matrix equations with identity and with $s$ distinguished projections $B_i$. For approximate solutions of size $d$ all limiting vectors

$$
\left(2\operatorname{rank}(B_i)/d\right)_{i=1}^s
$$

belong to $\operatorname{conv}(D)$. Approximate means each residual has rank $o(d)$ along a sequence, with fields allowed to vary. Every point of $D$ itself occurs over every fixed field. No positive-size exact solution exists. The rank translation in Section 6 turns the equations into an exposed face and takes the convex hull.

For the universal application use $s=m+2$. Use a compact set of tags formed from a Cantor set and an isolated sequence. In the interval $[8/9,1]$ encode arbitrary bit sequences by replacing each bit by the ternary digit zero or two after two initial twos. Enumerate the rational closed half-spaces in $\mathbb R^m$. Require $z$ to satisfy every half-space whose bit is one. Every closed convex subset of the cube is obtained by strict separation of each outside point and rational approximation, using compactness for the separating margin. The empty set is allowed.

Near zero use just the tags
$$
a_e=2^{-e-1},\qquad e=0,1,\ldots
$$
and their limit zero. At tag $a_e$ put the closed set specified by the $e$th program enumerating open boxes. At the limit allow the whole cube. In all cases require the second coordinate to be the square of the tag. The resulting set $D$ is effectively closed. The tag set has effectively enumerable open complement, failure of the square equation is effectively open, and each prohibition on $z$ applies on a relatively clopen tag cylinder or an isolated tag. Each of these neighborhoods has an effective open extension avoiding the other allowed tags.

In the compact convex hull of $D$ we have $y\ge x^2$. Equality forces every tag in a positive-weight combination to equal $x$, by zero variance. The contact fiber is therefore the convex hull of the original fiber, still empty when that fiber is empty. The Cantor part has infinitely many nonempty fibers by varying bits of redundant half-spaces. An o-minimal structure cannot define this infinite set with empty interior. For the algorithmic claims use a program removing the whole cube just if a computation halts. For the maximum use $[0,b]$ for $b$ given by decreasing rational approximations. One noncomputable such $b$ is one minus the sum of $2\cdot3^{-j-1}$ over indices $j\ge0$ of halting programs. The separated ternary digits recover the halting set.

For the strengthened exposure assertion make the following coding convention. Read $u=1-x$ and $v=y$ as the first two binary coordinates. On the Cantor part allow all expansions. At each isolated tag $a_e$ use only the terminating expansions of $1-a_e$ and $a_e^2$, padded with zeros. At the limit use all ones and all zeros respectively. The allowed pairs of digit streams are effectively closed. Indeed at any finite depth the prefixes for the isolated tags stabilize effectively to those at the limit. For the Cantor part, disjointness of a closed pair of dyadic intervals from the compact graph $(1-x,x^2)$ on the specified Cantor set is witnessed at a finite stage of the standard interval construction. Thus all impossible prefixes can be enumerated. In particular the verifier below may check this extra digit restriction by an independent dovetailed search, ignoring $z$. Every point still has a permitted representation. In the output use $1-u$ for $x$, with constants represented by total rank.

## 3. A finite system reading binary digits

Read the $s$ coordinates in parallel in binary after the radix point. Allow either expansion at dyadics and all ones at 1. For a word $w$ of $j$ letters in $\{0,1\}^s$ let $z_i(w)$ be the integer represented by its $i$th bit string. Its closed dyadic box is the product of $[2^{-j}z_i,2^{-j}(z_i+1)]$. On input $(j,z_1,\ldots,z_s)$ a verifier rejects if it ever sees an enumerated open box containing that entire closed box. It otherwise runs forever. For the general construction an infinite path avoids rejection of all nonempty prefixes precisely when its value belongs to $D$, since the boxes shrink to that point. For the tag application run also the extra prefix check of Section 2, testing the prefix and its ancestors. Use the transformed closed set in coordinates $(u,v,z)$.

Use a deterministic finite-control program with finitely many nonnegative counters, increments, zero tests and guarded decrements. Stacks can be encoded by base-$b$ integers with nonzero digits. Push and pop use multiplication by $b$ and division with remainder by repeated unit transfers, and two stacks simulate a tape. Rational comparisons use integer arithmetic. See also [Dudenhefner on counter machines](https://doi.org/10.4230/LIPIcs.FSCD.2022.16).

### Spaces and coordinates

All instructions below specify ordinary noncommutative matrix polynomial equations. A projection is an idempotent. Take complementary projections for a main space $M$ and a verification space $V$ in the ambient space $H$. Use the same symbols for projections and their ranges in exact notation. Let $P$ be a subprojection of $M$. Partition $M$ by projections $A_b$ for next letters $b\in\{0,1\}^s$ and put $B_i=\sum_{b:b_i=1}A_b$. Partition $V$ by the verifier instruction branches, including the two outcomes of each zero test. State projections sum their branches. The reject state is zero. A partition consists of pairwise orthogonal idempotents summing to the indicated projection. Require $P$ to commute with the letter partition.

Use an invertible matrix $U$ on $H$. In the main space use unit coordinates $C,Z_i$ for the length and the prefix integers. In the verification space use unit coordinates for all counters. A unit has an inverse in its corner. All coordinates and $U$ commute with one another and with all the projections described above. Coordinates supported on one space are zero off it. A nonnegative integer $a$ is represented by $U^a$ on the space concerned. On $P$ all main coordinates are identity. On $M-P$ require $C-I$ invertible in that corner.

Increment by multiplying by $U$, decrement by multiplying by $U^{-1}$, and copy untouched coordinates. A zero test on coordinate $Z$ requires $Z-I$ zero on the zero branch and invertible on the nonzero branch. For corner inverses impose both products equal to the corner identity. Neither the guard witnesses nor the maps below need belong to the commuting coordinate list.

### Three dimension conditions

Impose the following injections by matrices and left inverses. Maps between direct sums are fixed rectangular block arrays of square matrices. Impose all indicated supports, for instance $L=QLE$ for a map from $E$ to $Q$. In a left inverse equation the product is the domain projection. Require the forward maps to intertwine $U$.

1. Inject $H$ into four copies of $P$.
2. Inject $M$ into two copies of $M-P$. On each input branch $A_b$ each component $L$ must satisfy
$$
 C L A_b=L U C A_b,\qquad
 Z_i L A_b=L U^{b_i} Z_i^2 A_b.
$$
3. Inject **all of $H$** into two copies of $V$. On $A_b$ send into the initial verifier state with coordinates $UC$ and $U^{b_i}Z_i^2$ for the new prefix, and identity for scratch counters. On each verifier branch send into the specified successor state with the prescribed counter updates. For each component $L$, a target coordinate $Y$ with update $f$ on source branch $E$ means $YLE=LfE$. A transition to reject has zero image.

The second injection advances one digit. The third starts a fresh check of that prefix and continues every previous check. There is no option to omit a slow check.

## 4. Why approximate solutions cannot add points

Pass to a subsequence on which all dimension ratios used below converge, by diagonal extraction for a countable list. Ignore maps of rank $o(d)$, an ideal under addition and composition with arbitrary matrices of appropriate sizes. The equations hold in this quotient. Dimension now denotes the limit after dividing by $d$. Inclusion up to negligible error means that intersection with the target costs $o(d)$ dimensions.

* Images, kernels, finite sums and intersections are well defined under these conventions. For a negligible change in a map, restrict to the kernel of the difference. This costs negligible codimension in any subspace. Finitely many vector equations holding up to negligible rank can thus be made exact on a common subspace at negligible cost. A left inverse modulo errors suffices to preserve the dimension of every subspace of the domain.
* An approximate idempotent acts as identity on its image up to negligible rank. Alternatively take the exact identity and zero eigenspaces, whose sum contains the kernel of $E^2-E$, and extend by zero on a complement. Orthogonal partitions split dimension additively. Applying their individual projections to a relation gives directness and summing gives coverage. This works on every subspace preserved by the partition modulo errors.
* A square matrix with negligible kernel has a two-sided inverse modulo negligible rank by extending a partial inverse. This holds on corners as well.

The injections give
$$
1\le4\dim P,\qquad \dim M\le2(\dim M-\dim P),\qquad 1\le2\dim V.
$$
Hence $\dim P=1/4$ and $\dim M=\dim V=1/2$.

**The clock has no finite period on positive mass.** For each fixed $h>0$ the kernel of $U^h-I$ on $P$ has dimension zero. Otherwise follow the second injection $h$ times on this kernel, retaining both components at each step. On the resulting images the length coordinate acts as $U^h$ by the update independent of the letter. All images lie in $M-P$, where $C-I$ is invertible. Thus the iterated injection into $2^h$ copies kills this mass, impossible. The first injection now makes the kernel on all of $H$ negligible. Distinct fixed powers of $U$ have invertible difference modulo negligible rank.

For a word $w$ of length $j$, let $E_w$ be the simultaneous solution subspace in $M$ of
$$
 Cv=U^jv,\qquad Z_iv=U^{z_i(w)}v\quad(1\le i\le s).
$$
The empty word gives $P$ by the clock guard. Each $E_w$ is invariant under $U$, the coordinates and the main letter projections modulo negligible ranks. For any finite list of distinct words the sum of these spaces is direct in normalized dimension. To isolate one term in a relation, for each other word multiply by a difference of a coordinate and the power specified by that other word, choosing a coordinate where the two words differ. The factors commute. The product kills all other terms and acts on the chosen term by a product of invertible differences of powers. This needs no diagonalization.

Write $m_w=\dim E_w$ and $a_{wb}=\dim(A_b E_w)$. The partition and the second injection give
$$
\sum_b a_{wb}=m_w,\qquad a_{wb}\le 2m_{wb}.
$$
If the verifier rejects $wb$ after any finite time then $a_{wb}=0$. The third injection puts this mass into copies of the initial verifier configuration with the actual counter powers. At each step branch projections preserve those coordinate equations. A wrong zero branch is impossible by invertibility of a difference of powers. A wrong nonzero branch is impossible by the corner inverse. Induct to rejection using both components of the injection. Only finitely many operations and rank errors occur for a fixed rejected word.

### Exact accounting

Let $m_j$ sum the masses at length $j$. We have $m_0=1/4$, $m_{j+1}\ge m_j/2$ and every partial sum at most $1/2$. The geometric lower bounds already sum to $1/2$. Thus every inequality is tight, including $a_{wb}=2m_{wb}$ term by term. The [Lean supplement](Mass.lean) proves the level calculation with $t_j$ denoting the remaining budget before level $j$.

The weights $\mu(w)=4\cdot2^j m_w$ sum to one at each level and are consistent under summing children. Each positive word has an infinite positive continuation, avoiding every rejection and giving a point of $D$. The finite levels split under the digit projections and exhaust $M$ in the limit. Thus
$$
2\dim B_i=\sum_{j\ge0}2^{-j-1}
\sum_{|w|=j,\ b_i=1}\mu(wb).
$$
At level $j$ choose for every positive word one such continuation and mix their values with the level weights. This has the desired marginals through level $j$, with remaining tail at most $2^{-j}$. Compactness of the convex hull proves the claim. For empty $D$ no sequence exists. An exact positive finite solution repeated as a constant sequence would give normalized level dimensions $2^{-j}/4$ for all $j$, impossible at fixed size.

## 5. Realizing a path over any field

Fix a permitted binary expansion of a point of $D$. For depth $k$ put a main block of dimension $2^{k-j}$ at each level $0\le j\le k$ following that path and marking the next letter. Put $P$ at level zero. From each such block of size $h$ start a separate verifier chain of sizes $h/2,h/4,\ldots,1$, stopping before nonintegers. A singleton starts no chain. All checks can run for the requested durations.

Use for $U$ a nonzero scalar of order exceeding all positive exponents tested. Over infinite fields avoid finitely many roots. Over finite fields first use a sufficiently large finite extension, then restrict scalars. Use the indicated powers for all coordinates. Map each nonsingleton block isomorphically to two copies of the next block for the relevant injection. In the third injection each verifier block has a unique predecessor, including the initial step from the main space. Set maps to zero at final blocks and use partial left inverses. The main dimension is $2^{k+1}-1$ and the verifier dimension is $2^{k+1}-1-(k+1)$. The first injection exists exactly. The second misses one source dimension and the third misses $k+1$, with all other relations exact. Restricting scalars multiplies sizes and errors equally. The rank observables converge to the binary sums.

## 6. A single exposed face

Here are details of the translation. Reduce polynomial equations to addition and ordered multiplication gates by naming subexpressions. Use $O+O=O$ for zero, sum constraints for negatives, and multiplication by identity for equality. Intermediate values may be computed exactly in approximate solutions. Conversely substitution in a fixed expression costs at most the sum of the rank errors counted with multiplicity by telescoping products.

For an arrangement require each of the following by vanishing of elementary nonnegative slacks. Write sums for spans. Containment of $X$ in $Y$ costs $\dim(X+Y)-\dim Y$. Disjointness costs $\dim X+\dim Y-\dim(X+Y)$. Here $X,Y$ can be sums of named spaces. Equality uses two containments. All are integer linear forms on rank vectors.

* Three axes $D_1,D_2,D_3$ form a direct sum equal to the total space, using disjointness successively. For each symbol $A$ take three graph spaces $G_{ij}(A)$ for $ij=12,23,13$. In $D_i+D_j$ each must be complementary to $D_j$. The identity graphs must also be complementary to $D_i$.
* For $BA=C$ require $G_{13}(C)$ contained in $G_{12}(A)+G_{23}(B)$. Include this for the all-identity triple and for copying every symbol with the identity on either side.
* For $A+B=C$ take a new space $J$, complementary to $D_2+D_3$. Require it contained in each of
$$
G_{12}(A)+D_3,\qquad G_{13}(B)+D_2,\qquad
G_{13}(C)+G_{23}(I).
$$

In exact notation identify the axes by the negative slopes of the two consecutive identity graphs. The third identity is then consistent. With $G_{ij}(A)$ written as $(v,-Av)$ in those positions, the product test is precisely $C=BA$ by cancellation in the middle axis. The copy constraints identify all three slopes with the same map. The first two tests for $J$ force $(v,-Av,-Bv)$, and the last gives the sum. Thus the normalized output $2\operatorname{rank}(B_i)/d$ is read by
$$
6\left(r(D_1+G_{12}(B_i))-r(D_1)\right)
$$
on the base, since the total dimension is $3d$. Conversely graphs of approximate solutions and the indicated spaces $J$ realize all tests with errors negligible relative to total dimension.

For clarity the converse also works quantitatively. Let $\Delta$ be the sum of all slack dimensions before normalization. Replace the axes by successive complements to their overlaps and add the missing part of the total space to the last axis. This changes them by at most a constant times $\Delta$ in subspace distance $\dim(X+Y)-\dim(X\cap Y)$. Sums are Lipschitz by adding the individual costs, so each slack changes by at most a constant times $\Delta$. The identity tests imply the three dimensions differ by $O(\Delta)$ by counting dimensions in both complement tests. Trim all to the smallest dimension $d$ and work in their direct sum.

For each graph space intersect with its intended pair of axes, discard the kernel of projection to the first axis of the pair by taking a complement, and extend the resulting partial map to the whole axis. The three costs are bounded by the containment defect, disjointness defect and missing dimension, with the earlier changes added. For an identity graph its slope has kernel of dimension $O(\Delta)$ by the other complement condition, so change it to an isomorphism by that rank cost. Treat $J$ the same way using its first coordinate. The first two identities can now be normalized exactly. For a product containment the defect is exactly the rank of the difference of the third slope and the composite, by taking the quotient by the two graphs. This first corrects the third identity, then identifies the copies up to $O(\Delta)$ rank changes. The two components for $J$ are corrected by the first two tests, then the third defect measures the sum residual. The resulting matrices satisfy every equation up to $O(\Delta)$ and the readouts have the same order of error in unnormalized dimensions. All constants here are effectively bounded by finite sums of the preceding costs. In particular $3d$ differs from total dimension by $O(\Delta)$.

Let $\delta$ be the resulting sum of slacks as a linear form. On the compact base of the cone its zero face is the convex hull of the zero set on the closure of individually normalized arrangements. Indeed that closure is compact, its convex hull is compact by finite dimensionality, and all terms of a positive-weight combination giving zero have zero slack. On the individual closure the construction just proved gives precisely the two inclusions of Section 2. For the lower inclusion take a convergent subsequence of full normalized rank vectors for each path. This proves the face assertion and excludes finite conic combinations on it.

## 7. Exposing a program by one inequality

We prove an effective bound on the **entire** cone. Fix $a=a_e$ and write $u,v$ for the two linear readouts of Section 6. On the normalized base put
$$
g=v+2au-(2a-a^2).
$$
We claim one can compute an integer $L$ from $e$ with $g\ge-L\delta$ everywhere. This matters because a supporting inequality on a face need not extend by adding a finite multiple of the defining slack.

First choose a finite digit depth $n$ as follows. At the target tag both streams terminate within $2(e+1)$ places. Every other allowed tag is at distance at least $a/2$ from $a$, by the tag spacing and the location of the Cantor part. Increase $n$ until $(1+2a)2^{-n}<a^2/4$ and $n\ge 2(e+1)$. On every permitted prefix at depth $n$ the two partial binary sums satisfy
$$
v_n+2au_n\ge 2a-a^2.
$$
Indeed the full excess is $(x-a)^2$, and at the target the partial sums are already exact. The finite list of bit strings violating this weak inequality can be computed just by rational arithmetic. Every such string is rejected by the extra tag check alone, independently of halting of any program specified by a tag. For every completion by $z$ digits through that depth, run the verifier until rejection to get a finite certificate. This terminates for the entire finite list.

Here are precise details on effectivity of the error accounting. In an actual arrangement, after the graph corrections, use **ordinary** dimensions in the spaces $E_w$ through depth $n$ and in their projected images. For each of the following finite inequalities allow a deficit bounded by a computable constant times $\Delta$.

1. $4m_\varnothing\ge d$.
2. $\sum_b a_{wb}=m_w$ and $a_{wb}\le2m_{wb}$ for $|w|<n$, allowing error on both sides of an equality.
3. $a_{wb}=0$ on each certified bad last step.
4. $\operatorname{rank} B_i\ge\sum_{|w|<n,\ b_i=1}a_{wb}$ for the first two readouts.

For (1) one can just use $P$ and the first injection. For (2) use the partition and digit equations. For (3) use the recorded transition lists. For (4) use the finite directness argument and containment in the bit projections. We detail how to bound the constants, to avoid presupposing any effective rate of compactness in the earlier limiting proof.

Start with the residual rank bounds from Section 6, keeping an upper bound in units of $\Delta$ for each equation. Each use of a sum or a telescoping product adds the input bounds. For a subspace given by simultaneous kernels, an image satisfying its defining equations with error bounds $c_j$ lies in it after discarding at most $\sum c_j$ units of dimension. Include support equations such as $(I-M)v=0$ in the kernel description, or take the image of $M$ and use $M^2-M$ to pass between the two. A left inverse equation of error $c$ loses at most $c$ units on its supported domain, plus the support error if present. A square map with kernel of at most $c$ units can be cancelled at cost $c$ by extending an inverse on the image. For direct sums of a fixed finite number of copies add the costs in each copy.

For example to bound the kernel of $U^h-I$ on $P$, concatenate the $h$ block injections in Section 4. For each of their $2^h$ output components expand the length update $h$ times and commute $U$ past the component maps. On the tested kernel, $C-I$ then kills each output up to the sum of these error bounds, including the initial and final support errors. Multiply by the guard inverse and add its equation error. Summing over outputs and adding the composed left inverse error bounds the kernel dimension. Repeat with the four components of the first injection to bound the ambient kernel. For a difference of powers also use the inverse of $U$. These operations are needed only at the finitely many exponents in the recorded computations and prefix comparisons. In a directness test on a finite list, apply the isolating polynomial from Section 4 to the kernel of the addition map from the external sum. Each component of this kernel then has rank bounded by the expansion errors plus the cancellation costs for its factors. Add these bounds to bound the kernel dimension. The simpler projection tests for partitions use just the projections in place of those polynomials. These rules compute finite bounds by expanding the indicated finite products, branches and sums, without a search for a valid rank inequality.

For completeness the resulting finite linear inequalities imply the desired bound by rational linear programming. Set $\Delta=0$ first and allow arbitrary nonnegative real masses. Retain $d/4$ at the root. From the branch amounts at each retained node take subamounts summing to the retained mass, possible by (2), and retain half of each such subamount at the corresponding child. This pruning reaches level $n$ and cannot use a forbidden last step. For $d>0$ rescale retained node masses at level $j$ by $4\cdot2^j/d$ to obtain consistent probabilities. By (4), $2\operatorname{rank} B_i/d$ is at least the expectation of the corresponding partial binary sum. This gives the target inequality. For $d=0$ its homogeneous form follows from nonnegativity.

Now use the error bounds in (1)–(4), the readout estimates in Section 6 in unnormalized form, and $|r([N])-3d|\le c\Delta$ with the computed cost. These are a finite rational polyhedral cone of scalar constraints including $\Delta\ge0$ and nonnegativity of $d$, all masses and the two ranks. The homogenization of $g$ is nonnegative on its $\Delta=0$ face by the pruning argument. Thus some integer $L\ge0$ makes $g+L\Delta$ nonnegative in homogeneous units throughout this scalar cone. Indeed take the maximum required correction on its finitely many generators with positive $\Delta$, including generators for the lineality space in opposite pairs at zero slack. Alternatively test successive integers by linear programming. This yields the claimed effective inequality on arrangements, hence on the closed cone by linearity and continuity.

Finally $g+(L+1)\delta$ is globally nonnegative and can vanish on the base only on the first face with $x=a$ and $y=a^2$. The projection there is exactly the programmed convex set. Choosing the program that deletes the entire cube on halting gives the promised strict positivity reduction with a fixed number of variables. This proof applies unchanged to every field choice. The main results are written arguments. The formal verification covers the stated level-mass lemma alone.

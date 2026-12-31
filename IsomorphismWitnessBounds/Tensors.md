# Recovering permutation images from a single tower, with applications to tensor isomorphism

Consider objects on polynomially many labels. Assume that an ordered object has a polynomial-time code whose equality tests whether the indicated label bijection is induced by an isomorphism. The kernel on labels may be large. For example, ordering a spanning set of lines still leaves a matrix problem over the field. We give such codes for several tensor actions.

* A **single supplied individualization path** of polynomial defect gives deterministic polynomial-time recovery of the automorphism group on labels. For an equivariant tree it gives a complete invariant, and for graphs a canonical form. The bound concerns that one path. The tree may have exponentially many leaf orbits.
* Existence of a path of polynomial defect in the equivariant tree, with no path supplied, suffices for the same outputs in unambiguous polynomial time and in expected polynomial time with zero error. The existence condition itself is in $\mathsf{UP}\cap\mathsf{RP}$ for a specified polynomial bound.
* Over arbitrary explicit finite fields, these results give ordinary and special-linear tensor comparison and exact stabilizer orders for spanning arrangements of lines, including arrangements on successive quotients of flags under a rank condition. **Only the ordinary permutation image needs a good path.** A primary decomposition of its determinant image gives a special-linear complete invariant.
* On arbitrary direct sums of scalar-rigid indecomposables a linear range suffices for a unique maximum. The number of distinct types in the pooled list, when known, gives both answers in unambiguous polynomial time, without any atom canonization assumption.

All complexity statements with structural conditions are on the indicated promises. A complete invariant is a string equal exactly on equivalent objects. A canonical form must additionally belong to the given orbit. We write $\mathsf{FUP}$ for polynomial-time nondeterministic computation with one successful computation on each input in the domain. A total such procedure returning a decision bit gives both $\mathsf{UP}$ and $\mathsf{coUP}$. Sequential calls are implemented by continuing only successful computations.

## 1. Recovering a permutation group from one path

Let $\Lambda_X$ have size $n$ and $P_X\le S(\Lambda_X)$ be the image of the automorphism group. A leaf is equipped with an ordering of all labels. An ordering $o$ is a bijection from $[n]$ to $\Lambda_X$. We assume

$$
C(X,o)=C(Y,o')\quad\Longleftrightarrow\quad
o'o^{-1}\text{ is induced by an isomorphism }X\to Y .
\tag{1}
$$

The same condition for two orderings of $X$ tests membership in $P_X$. The code can include the ordered positions of the individualizations in a path.

Use a tree of polynomial depth. At a node with a sequence of marks, choose a nonempty cell of labels equivariantly from the marked object and branch on each member as the next mark. At a leaf produce an equivariant order of all labels. In particular the stabilizer of the marks at a leaf in $P_X$ is trivial. We require polynomial-time operations to construct children and read leaf orders. Stable color refinement with an invariant cell selector and fresh marks is an example. A branch has **mass** the product of the reciprocal cell sizes on its path from the root. Denote the reciprocal mass of a leaf $v$ by $T(v)$. The ratio

$$
D(v)=T(v)/|P_X|
$$

is at least one since the orbit of $v$ contains $|P_X|$ equal-mass leaves. Conditional on arriving at a node, use the same definitions for its subtree and its point stabilizer.

We use routine polynomial-time permutation group operations on generators, including order, point stabilizers, orbits, transporters of individual points, membership and generator compression. See [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282). For a unique description of a subgroup use the stabilizer chain in a fixed input label order. At each stage record for each possible image of the next point the lexicographically least element realizing it while fixing all preceding points. These elements generate the group by successively cancelling the images of the points. To minimize on a coset, at each point compute its possible images using the current point-stabilizer orbit, choose the least and update the representative and stabilizer. Verify a proposed table by generating its group and recomputing the table. All inputs and auxiliary strings have unique encodings.

**Pruning lemma.** For a known subgroup $Q$ fixing the root of a subtree, one can list representatives of precisely the $Q$-orbits of leaves of conditional orbit mass at least $1/B$ in time polynomial in the input size and $B\ge1$. Here orbit mass is the sum of branch masses in the orbit relative to the subtree root.

Indeed, at a representative node $u$, find the orbits on children of the stabilizer $Q_u$ of its marks. For each such orbit retain one child. Its $Q$-orbit mass is the parent mass times the size of this child orbit divided by the number of children. This partition accounts for all child orbits, since any element identifying children with the same parent fixes that parent. Discard masses below $1/B$. A child orbit cannot have greater mass than its parent orbit. At any depth at most $B$ survivors remain, since their masses sum to at most one. All rationals have polynomial bit length. This proves the lemma, also when some branches are stopped and discarded.

**Theorem 1.** Given a leaf $v$ with $D(v)\le B$, the full $P_X$ can be computed deterministically in time polynomial in the input length and $B$. In an equivariant tree one can also compute an isomorphism-invariant code with a realizing label order. The latter code is complete on the domain admitting such a leaf.

**Proof.** Write $P_i$ for the stabilizer of the first $i$ marks of $v$, and let $c_i$ be the number of choices for mark $i+1$. If $t$ is the depth of $v$ then $P_t=1$ and

$$
D(v)=\prod_{i=0}^{t-1}\frac{c_i}{[P_i:P_{i+1}]}.
$$

Every factor is at least one. The suffix starting at any node of the supplied path thus has defect at most $B$ relative to its true stabilizer.

Ascend the supplied path. Suppose generators of $P_{i+1}$ are already known. At depth $i$ the orbit $P_i v$ has conditional mass at least $1/B$. It splits into $[P_i:P_{i+1}]\le n$ orbits of $P_{i+1}$ of equal mass, since the leaf action is free. Run the pruning lemma there with the **known** $P_{i+1}$ and threshold $1/(nB)$. Every piece is represented.

Among the returned leaves $w$, compare the ordered codes to the code of $v$. Include the positions of all marks and their order. Equality gives an element $o_w o_v^{-1}$ of $P_i$ taking $v$ to $w$, since it fixes the common prefix. Conversely every leaf in $P_i v$ gives equality. Thus the returned elements meet all cosets $P_{i+1}g$ in $P_i$. Together with $P_{i+1}$ they generate $P_i$. Compress and continue. The trivial root-leaf case requires no ascent.

At the root apply the lemma with $P_X$ and threshold $1/B$. Take the least ordered code among the surviving orbits and a deterministically chosen realizing order. The set of codes is intrinsic and nonempty. Equal codes exhibit an isomorphism by (1). For graphs, taking the graph in this order gives a canonical copy. This proves the theorem. $\square$

A bound need not be known to use a supplied path. Double the trial bound, retaining only verified automorphisms, and stop when the resulting subgroup $Q$ satisfies $T(v)\le B|Q|$ and passes the full-group check below. The first successful bound is intrinsic to the defect of that particular path, which can depend on the input labeling. For an invariant output one may maximize the surviving orbit mass at the root and then minimize the code. A larger threshold family containing any orbit of maximum mass gives this same result.

**Theorem 2.** Fix a polynomial bound $B$. For an equivariant tree the existence of a leaf with $D(v)\le B$ is in $\mathsf{UP}\cap\mathsf{RP}$. On this promise the group, invariant and a realizing order can be computed in $\mathsf{FUP}$ and by a zero-error expected polynomial-time procedure.

**Proof.** Guess only the canonical table of $Q\le P_X$, checking membership on generators by (1). List representatives using $Q$ and threshold $1/B$ at the root. Require a nonempty list and pairwise distinct ordered codes with the positions of all marks. If $Q<P_X$ and one leaf survives, its full $P_X$-orbit splits into several $Q$-orbits, all of equal mass by freeness. They all survive and have identical codes. If $Q=P_X$, distinct orbits have distinct codes since equality takes the whole marked path to the other. Thus exactly one table passes when the condition holds and none otherwise. This gives the outputs unambiguously.

Alternatively sample a uniform child at each step. The orbit of one good path has probability at least $1/B$. Try the ascent of Theorem 1 with this path and the prescribed bound. Verify the resulting subgroup by the same check, discarding failures. Every good path succeeds, and success always certifies the promise. Repetition gives the expected-time algorithm. For bounded-time one-sided testing take a polynomial number of trials, capping binary rejection samplers and discarding a trial upon timeout. Caps can make the lost probability below $1/(2B)$ per trial by a union bound over the depth. This proves the claim. $\square$

**Arbitrary supplied cell choices.** Even if cell selection on a supplied path used input labels, the group recovery proof works for a canonical ordered coloring by prescribing the sequence of chosen color indices and cell sizes, stopping branches with a mismatch. Stop at the given depth and retain discrete leaves of the prescribed kind. The subtree is still invariant under automorphisms, and all translates of the supplied path survive. For comparison given such paths for **both** inputs, recover both groups. Reject unequal orders. Copy the first path's color instructions to the target, and list target leaf orbits of mass at least $1/B$ using its recovered group. If an isomorphism exists, the transported path gives such an orbit. Test for the source code among the results. This variant gives deterministic decision, without asserting that the path-dependent least code is canonical. The existence result of Theorem 2 uses a common equivariant selector.

## 2. Ordered tensor codes over arbitrary finite fields

Let $K=\mathbb F_q$ be explicit, $m=q-1$, and use a fixed number $d$ of ordered covariant modes. Write $G=\prod_i\mathrm{GL}(V_i)$, $H=\prod_i\mathrm{SL}(V_i)$ and $\Delta$ for the tuple of determinants. Each space has a fixed input basis. A frame here can be any **unordered spanning set of distinct lines** in each mode, of polynomial total size. Transporters must preserve the sets. They can be supplied as structure or recovered equivariantly from the tensor. In the latter case this is comparison of the original tensors. The conclusions are deterministic when the frame computation is deterministic. An unambiguous frame computation gives the corresponding unambiguous conclusions by composition. An arbitrary choice of a line set in each input does not define such a reduction for unframed tensors.

### 2.1. Coordinates and monomial equations

Order the lines, preserving their mode colors. In each space take the first independent subsequence as a basis, choosing any nonzero representative of each line. Record the positions chosen. Write $B_i$ for the resulting basis matrix in the input coordinates. Form a vector $y$ of the nonzero entries of the tensor in these bases and the nonzero coordinates of the representatives of the remaining lines. Record all zero patterns. Use one scalar variable per line. For a map taking source representatives to target representatives times those scalars, the target data are the source data multiplied by the following monomials.

* For each tensor entry use the product of its basis-line variables.
* For a coordinate of a remaining line use the corresponding basis-line variable divided by the remaining line's variable.

The second equation is obtained by expanding the image of the representative in the target basis. Hence the equations are necessary and sufficient. The coordinate pattern determines their exponent matrix $A$. To include the special-linear conditions append

$$
h_i=(\det B_i)^{-1}
$$

to $y$, with row equal to the sum of the basis-variable exponent vectors in mode $i$. Indeed the determinant of a map in original coordinates is $\det B_i'\,(\det B_i)^{-1}$ times the product of those variables. Denote the augmented data by $(y,h)$ and the augmented matrix by $A^+$.

For any exponent matrix $M$ with $u$ columns take a deterministic integral Smith reduction $UMV$, with nonzero entries $s_1,\ldots,s_b$ on its diagonal. Use [Kannan and Bachem](https://doi.org/10.1137/0208040) for the polynomial-time assertion. Apply $U$ to the output units by monomials. For $j\le b$ record coordinate $j$ raised to $m/\gcd(m,s_j)$, and for $j>b$ record it unchanged. Denote this homomorphism by $\rho_M$. Its kernel is precisely the image of $M$ on units, since unimodular changes are invertible and the $s$-th powers in a cyclic group of order $m$ are exactly the elements killed by $m/\gcd(m,s)$. The kernel of the original monomial map has order

$$
k(M)=m^{u-b}\prod_{j=1}^b\gcd(m,s_j).
\tag{2}
$$

Thus the pattern and $\rho_A(y)$ give (1) for ordinary comparison. The pattern and $\rho_{A^+}(y,h)$ do so for special-linear comparison. Every solution of the fixed-label equations determines exactly one linear tuple and conversely, since the lines span and the nonbasis scalars are forced. Therefore the orders of the respective kernels on labels are $k(A)$ and $k(A^+)$. No field generator or extraction of high-degree roots is needed.

Prescribed signed frames are also covered. For independent lines equipped with chosen pairs $\{v,-v\}$ in odd characteristic use one representative from each pair and impose $\lambda^2=1$ by a row with data one. For fixed vectors use $\lambda=1$. If a single map is required to act in several tensor positions use one common label set and repeat the corresponding variables in the monomials. Finite relational data on labels can be appended to the pattern, including constraints tying together their permutations.

### 2.2. Fixed-label tests and unambiguous scores

Even without a good tower, let $P$ be the ordinary or special-linear permutation image on $n$ labels. For a positive comparison guess the canonical table of $Q\le P$ and a feasible label bijection $\pi$ least in $\pi Q$. Check generators and the proposed bijection by (1), with score $1+\lfloor\log_2 |Q|\rfloor$. A proper subgroup loses at least one, while the full group has a unique table and the feasible bijections form a single coset. Thus the highest score is unique. The same holds for self-comparison records consisting only of the table.

There is also a total presentation returning both outcomes. On two inputs with matching data sizes use two disjoint label sets and allow block interchange as well as separate label permutations. Include two block markers. For a proposed permutation test the two directed comparisons by (1). This defines a permutation group of degree $2n+2$ whose projection to the block markers permits a swap exactly on positives. Its unique highest table decides both answers and supplies all label transporters by ordinary permutation group operations. The score range is $O(n\log(n+2))$, independent of $q$. In particular the one-sided unique-maximum condition with polynomially bounded numerical score holds, and the total condition holds for both answers.

If one wants the exact full table after preliminary oracle queries, ask whether there exists a table with $|Q|\ge2^j$. This threshold test itself has the one-sided unique-maximum property by the same score. Binary search for the highest attainable $j$ takes at most $\lceil\log_2(1+\lfloor\log_2((2n+2)!)\rfloor)\rceil$ queries. Alternatively ask all thresholds in parallel. Guessing the table at the resulting threshold is unambiguous by the index bound. These are specific subgroup questions asked before guessing the output. An unrestricted decision oracle for an NP language could simply be asked the original isomorphism question.

**The same thresholds are in $\mathsf{coAM}$.** Use any deterministic ordered code satisfying (1). Allow arbitrary label orders, recording the color sequence and using the relative orders within colors for the previous constructions. For the two-block test record the division into blocks by the positions of their markers and their constituent labels. List each block's ordered code in marker order. This again satisfies (1).

To certify $|P|<2^j$ the prover first gives the verified table of a subgroup $Q\le P$ of order below the threshold. The verifier chooses an ordering $o$ uniformly at random and sends only $C(X,o)$. Require the prover to return an ordering in the $Q$-orbit of $o$, testable by permutation membership. Conditional on this code, $o$ is uniform on a free $P$-orbit. Thus a correct full table admits success with certainty, and a proper subgroup permits success at most $1/[P:Q]\le 1/2$. Repeat a constant number of times, keeping the original table, and cap the uniform samplers with arbitrarily small constant loss. The [Goldwasser–Sipser private-to-public conversion](https://www.cs.toronto.edu/tss/files/papers/goldwasser-Sipser.pdf) and [Babai–Moran round collapse](https://doi.org/10.1016/0022-0000(88)90028-1) give the assertion. For data uniquely certified before the order is sampled the prover can include that certificate in the first message. The protocol also verifies either bit of the comparison from a full two-block table, and more generally any polynomial-time property of the full table. Thus the decision and the complement are in $\mathsf{AM}\cap\mathsf{coAM}$ on this domain. The protocol needs the ordered code on random orders. A membership test for the identity fiber alone need not supply one.

## 3. Transferring an ordinary tower to special-linear comparison

**Theorem 3.** In the preceding setting an equivariant tree with a supplied ordinary path of polynomial defect gives deterministic polynomial-time complete invariants for **both** groups and their exact stabilizer orders. With only existence of a good ordinary path the same holds in $\mathsf{FUP}$, and in zero-error expected polynomial time for deterministic frame data. For arbitrary supplied path selectors as at the end of Section 1 one obtains both decisions and both orders. No bound on the corresponding special-linear path defect is required.

**Proof.** For an ordinary winning leaf order $o$ write $s(o)=\rho_{A^+}(y_o,h_o)$. All orders realizing the same ordinary code and marked positions are related by $P$, by (1). For any $p\in P$ choose an ordinary lift $g$. The ratios of the tensor and line coordinates at $po$ and $o$ are the monomials for a lift, while the ratio of volume coordinates is the product of the corresponding basis scalars divided by $\det g_i$ in mode $i$. Consequently

$$
s(po)/s(o)=\rho_{A^+}(1,\Delta(g)^{-1})=:\theta(p).
\tag{3}
$$

Here the first argument one denotes a tuple of ones. The equality uses the same matrix $A^+$ throughout, because the ordinary ordered pattern is fixed. The right side is independent of the lift. The ratio can be **evaluated from the two label orders alone**. It is a homomorphism of $P$ since ordinary lifts compose. Its kernel is the special-linear permutation image by (1).

The image $J$ of $\theta$ lies in a homomorphic image of $(K^\times)^d$ and its exponent divides $\operatorname{lcm}(1,\ldots,n)$ by the permutation action. For each prime $\ell\le n$ dividing $m$, the $\ell$-part therefore has order at most

$$
\ell^{d\lfloor\log_\ell n\rfloor}\le n^d .
$$

Indeed the ambient image is abelian with at most $d$ cyclic factors and its subgroup of elements killed by $\ell^{\lfloor\log_\ell n\rfloor}$ has at most the displayed size. Find all such primes by trial division through $n$. Split the unit coordinates by Chinese remainder exponents, each one on the required prime power of $m$ and zero on its coprime complement. Keep the remaining cofactor as one part. The image $J$ is trivial there. For every small prime enumerate its projected subgroup by closing the projected generator images from (3) under multiplication. This takes polynomial time for fixed $d$.

The set of possible special signatures within this ordinary code is the coset $s(o)J$. It is exactly the product of the projected cosets, since the Chinese remainder powers preserve a subgroup. Take the least entry in each projected coset and retain the cofactor coordinate. Appended to the ordinary invariant this gives a complete special-linear invariant. Indeed a special-linear isomorphism carries a winning order to a winning order with identical signature. Conversely, equal invariants give intersecting cosets, hence a pair of orders having identical special signatures. The fixed-label test gives an isomorphism. In the arbitrary-selector comparison variant take orders matched by the ordinary comparison, fixing the same pattern for this argument.

Finally the two stabilizer orders are

$$
|P|\, k(A),\qquad (|P|/|J|)\, k(A^+).
$$

The second formula avoids a separate tree for the special group. For its projected generators one can take successive kernels of the projected homomorphisms. At each step retain one permutation representative per image value by the same traversal. If $r_x$ represents $x$ and $a$ is a generator, the elements $r_{x\theta(a)}^{-1} r_x a$ generate the kernel by telescoping, with $\theta$ projected to the current part and $r_1=1$. Compress before continuing. This proves the theorem. $\square$

The comparison procedures in Theorem 3 also compute exact numbers of transporters, equal to zero or the corresponding stabilizer order. They return complete invariants even when an actual linear transporter has not been selected.

## 4. Two sources of the ordered codes

### 4.1. An intrinsic family without supplied structure

Consider ordinary three-tensors promised to have the form

$$
T=\sum_{i=1}^a u_i\otimes v_i\otimes w_i
$$

where the $u_i$ and $v_i$ are bases of the first two spaces and the $w_i$ span the last space and are nonzero and pairwise nonproportional. Neither the bases nor the lines need be given.

Solve $X_1 T=Y_2 T$ for pairs of endomorphisms, with subscripts indicating the mode of action. In the displayed bases the equations are $X_{ij} w_j=Y_{ji} w_i$. Thus all solutions are simultaneous diagonals with matching entries. The solution algebra under componentwise multiplication is $K^a$. Its primitive idempotents uniquely recover the two matched lists of lines, and contracting against the corresponding dual coordinates recovers the third line arrangement. More explicitly, guess a sorted list of $a$ nonzero pairwise orthogonal idempotents summing to the identity. In $K^a$ these must be the primitive coordinates, so the computation is unambiguous. For polynomially bounded $q$, instead refine joint eigenspaces for a computed algebra basis by testing every field element as eigenvalue. The primitive spaces are then recovered deterministically. The line sets are equivariant under every ordinary transporter by conjugation of the solution algebra.

This gives an unframed application of Theorem 3. One may take just $a$ labels, ordering all three sets in their matched order. Every ordinary isomorphism induces such a matching since it conjugates the paired idempotents and preserves the projected tensors. When $a=r+1$ and any $r$ of the $w_i$ are independent in dimension $r\ge2$, all permutations occur. Indeed any two ordered projective frames of this kind can be matched by a linear map. Map the first $r$ basis vectors to the indicated targets with scalings chosen to match the last vector, whose basis coordinates on both sides are all nonzero. Absorb all scalar factors in the first mode. The tree successively choosing any unused label has defect one, although the permutation image has order $(r+1)!$.

### 4.2. Several levels of a flag

Use flags with ordered levels $1,\dots,b$ in each mode, with upper block triangular transformations so higher levels may map down. On every graded space give an unordered spanning line arrangement as in Section 2. The same conclusions apply to equivariantly recovered flags and arrangements. Choose ordered adapted bases by ordering all labels and lifting the graded bases arbitrarily. The remaining transformations for a fixed matching are products of diagonal actions on graded coordinates and block unitriangular shears. Record any additional nonbasis lines in graded coordinates.

Here is a sufficient rank condition that uses mixed blocks as well as diagonal blocks. Perform the following elimination at levels $k=b,b-1,\ldots,2$ using the current tensor. For each mode $i$ form matrices $D_{ik},C_{ik}$ by flattening there, with column indices in levels **at least** $k$ in every other mode. For $D_{ik}$ take rows at level $k$ and for $C_{ik}$ all rows below level $k$. Require $D_{ik}$ to have full row rank. This is required for each ordering used to produce codes. A uniform sufficient promise requires success for all orders of the lines. With a single elimination level this is simply concision of the top quotient. At several levels a change of order can affect later pivots.

For every mode clear the columns of $C_{ik}$ corresponding to the lexicographically first independent column basis of $D_{ik}$. The change $C_{ik}\mapsto C_{ik}+X_i D_{ik}$ gives a unique shear from level $k$ to lower levels. Simultaneous shears in other modes cannot enter the equation because the retained output columns are all at levels at least $k$. Apply all shears to the full tensor and descend.

**Verification.** Once higher levels have been processed, a residual unitriangular transformation at levels through $k$ fixes $D_{ik}$ and sends $C_{ik}$ to $L_i C_{ik}+X_i D_{ik}$ for an invertible lower-space block $L_i$. Between two cleared representatives, restricting to the pivot columns gives $X_i=0$. Hence one may restrict to lower levels, proving uniqueness and trivial unitriangular stabilizer by descent. An arbitrary diagonal change rescales rows and columns, leaves the chosen pivot positions and zero requirements unchanged, and commutes with the resulting normalization. Thus the normalized data, graded lines and the original volume coordinates have exactly the monomial description of Section 2. Every solution there extends uniquely across the shears by composing with the two normalizations, which have determinant one. All conclusions of Sections 2 and 3 apply. In particular the test tolerates exponentially large fields and does not require a scalar anchor. Compare the [diagonal-block elimination](../TensorIsomorphismOneCoefficient/Flags.md).

**A scalar-rigid quotient instead of quotient lines.** In the two-level case the top block may instead be a concise tensor with product-one scalars as its full ordinary stabilizer, admitting an unambiguous ordinary canonical form. Compute that form and coordinates realizing it by guessing the isomorphism, normalizing the first nonzero entry of its matrices in the first $d-1$ modes to one by scalar correction in the last mode. There is exactly one normalized isomorphism. Use these coordinates on the quotient, keeping arbitrary lifts. The only residual quotient changes are one scalar per mode, with product one. Eliminate the shears as before. Impose the product equation by a row with datum one, and use the quotient scalar for each coordinate of its mode. Record the canonical quotient tensor in the pattern. With fixed frames on the lower spaces there is no permutation search, giving both decisions and both orders in $\mathsf{FUP}$ directly. With unordered lower arrangements use Section 3. The same argument permits lower graded spaces carrying a separately specified scalar-rigid tensor with its own unambiguous ordinary canonical form. Its residual scalars have a separate product equation. It is essential that these lower data are defined on the graded spaces. A raw lower block of an unnormalized tensor need not transform independently.

For clarity, a concise rigid quotient does not by itself force the extension to be indecomposable. Take a direct sum of a nonzero lower tensor and a nonzero scalar-rigid top tensor, with the lower spaces as the given flag. The two summand projections still belong to the centroid of the underlying tensor. The next section uses the actual intrinsic indecomposables.

## 5. Direct sums and exact type information

### 5.1. Direct sums with ordered codes

A concise tensor has full support in each mode. For $d\ge3$ the centroid algebra of a concise tensor consists of tuples of endomorphisms acting equally in all modes. For two such tuples and three distinct modes,

$$
X_iY_i T=X_iY_j T=Y_jX_k T=X_kY_i T=Y_iX_i T.
$$

Concision gives commutativity, and transferring the two actions between modes gives closure under multiplication. Direct sums yield orthogonal centroid projectors summing to the identity. Conversely such projectors give a direct sum because all mixed components vanish by equality of actions. Two systems refine one another by products of projectors. Consequently the primitive summands are intrinsic and permuted by ordinary isomorphisms.

Their actual subspaces are obtained in $\mathsf{FUP}$. Compute the centroid by linear algebra and its subspace fixed by the $q$-power map, also linear over $K$. A finite commutative algebra splits into local rings. In each factor a fixed element reduces to a scalar in the residue field since the solutions of $x^q=x$ there are exactly $K$. Its difference from that scalar is nilpotent and fixed, hence zero. The fixed dimension is therefore the number of primitive projectors. Guess a sorted list of this many nonzero orthogonal idempotents summing to one. Uniqueness follows by refinement. These arguments do not require rigidity to imply indecomposability. In particular over $\mathbb F_2$ a product of several copies of the base field has only one unit.

**Theorem 4.** Suppose the actual concise indecomposables have the ordinary complete codes, realizing label orders and projected group generators from Theorem 3 or Section 4, with all structure equivariant for ordinary equivalence. They may also be scalar-rigid indecomposables admitting unambiguous ordinary canonical forms. Use one isomorphism-invariant rule for selecting the description of each type. Then arbitrary direct sums, with arbitrary unused coordinates, admit ordinary and special-linear complete invariants and exact orders in $\mathsf{FUP}$. This includes unbounded multiplicities and imposes no tower bound on the combined tensor.

**Proof.** First take the supports by contracting all but one mode. Use deterministic echelon bases for them. For nonzero core decompose and sort the summands by their ordinary complete codes. For an atom with only scalar ambiguity use its canonical coordinates and the product equation of Section 4. For each type use the realizing internal orders. The sorted list is a complete ordinary invariant. Equal entries may be placed in any deterministic tie order.

Take labels consisting of blocks and all internal labels. Their ordinary permutation group is generated by the internal projected groups and swaps of adjacent equal-code blocks matching the chosen internal orders. The equations on those ordered atoms guarantee such lifts. Conversely every automorphism permutes only equal types, and after cancelling that permutation preserves each atom. The order of this projected group is the product of the internal projected orders and one factorial per multiplicity.

For a fixed combined order, concatenate the atom monomial systems with independent variables. Use a single volume coordinate per ambient mode, computed from the **whole** ordered basis of that mode, including the ordered summand bases and any complement. This incorporates the signs of block permutations and all changes of support coordinates. The determinant row adds the exponent rows for each block. A nonzero unused complement allows one further independent determinant variable in that mode. An arbitrary complement matrix of the indicated determinant and any upper block from complement to support are allowed. Accordingly, if the support has dimension $t_i<n_i$, the counts in (2) must additionally be multiplied by

$$
q^{t_i(n_i-t_i)}|\mathrm{SL}_{n_i-t_i}(K)|
$$

for that mode, using the free complement determinant variable in **both** systems. This is exactly the number of extensions per determinant choice. The zero tensor has the full acting group and is handled directly.

All realizing orders for the sorted code are related by the projected group. Equation (3) continues to hold with the combined volume coordinates because the determinant of the full map differs from the product of the diagonal-block determinants in ordered bases by exactly the ratio of the two basis determinants. Thus the same projected-coset argument gives the special invariant and both orders. This argument never requires computing an actual transporter between equivalent framed atoms. $\square$

### 5.2. Arbitrary scalar-rigid atoms without canonization

Suppose the nonzero cores are direct sums of concise indecomposable atoms whose full ordinary stabilizer consists of product-one scalars. Write $r$ for the number of source atoms and $s$ for the total number of atoms on the two sides. No atom invariant is assumed.

**Theorem 5.** For both ordinary and special-linear comparison the following hold.

1. With $r\ge1$, after elementary checks, a one-sided verifier has a unique maximum among $r$ numerical score values. Knowing the number of source types gives $\mathsf{UP}$.
2. A total unique-maximum verifier for both answers, an ordinary transporter when one exists, and both orders uses at most $s$ score values. Knowing the number of types in the pooled list gives both decisions, both orders and actual transporter search with failure in $\mathsf{FUP}$.
3. Without either count, the total computation uses at most $\lceil\log_2 s\rceil$ preliminary adaptive threshold tests or a single parallel batch. The tests concern only the number of types. They have one-sided unique-maximum verifiers and are in $\mathsf{coAM}$ on the atom promise.

**Proof.** Use the intrinsic decomposition just proved and fix the input order of the atoms. Two equivalent atoms have exactly one scalar-normalized ordinary transporter by the first-entry normalization in Section 4. A certificate that a block of indices is homogeneous consists of those normalized maps from its first member to all others, forced when they exist.

A feasible partition $\Pi$ consists of nonempty homogeneous blocks with their certificates. Use the intrinsic ordering on partitions given by the increasing least members of the blocks. On a list of size $u$ give the score $u+1-|\Pi|$. A feasible partition refines the true type partition, and equality of block counts forces equality of partitions. Thus the true partition is the unique maximum, certified uniquely. This proves the total assertion on the pooled list, because the true partition determines whether the multiplicities on opposite sides agree. In that event match in increasing order within each true type and compose the internal maps to give an ordinary transporter. Include fixed complement matches if needed.

For the one-sided assertion require an ordinary matching across the two lists and guess the partition on the source alone. Require the matching to preserve order within each source block. Include the normalized maps to the matched atoms. At the true source partition the matching is forced by order within each class. Additional determinant tests for a proposed partition are specified next. If the source type count is known require that exact block count. This establishes uniqueness even though lower scores may be heavily occupied.

For an ordinary transporter $g$ the special-linear question asks whether $\Delta(g)^{-1}$ occurs on the source stabilizer. A certified source partition provides a subgroup. Use product-one scalings separately within each atom, all swaps within each certified block, and arbitrary complement actions. A swap of atoms uses one internal isomorphism and its inverse, so its determinant vector is $((-1)^{a_i})_i$ for the shared format $(a_i)_i$. The scalar determinant columns for each atom are $a_i e_i-a_d e_d$ for $i<d$, and each nonzero complement contributes a unit coordinate column. There are at most $2^d$ possible products of swap signs. For each attained product, take it off the desired determinant and use the Smith test of Section 2 on the remaining columns. This is a sound test for **every** partition because all allowed corrections are genuine automorphisms. At the true partition it is complete by the permutation structure of the summands. Thus the top ordinary certificate survives exactly on special-linear positives, and there are no spurious certificates on negatives.

For the exact ordinary order multiply $m^{(d-1)r}$ by the multiplicity factorials and the usual complement factors $q^{t_i(n_i-t_i)}|\mathrm{GL}_{n_i-t_i}(K)|$. The determinant image order is the size of the monomial image, computed from (2), times the number of distinct sign cosets modulo that image. Divide to obtain the special order. For transporter output retain one fixed realizing permutation per sign, computed by generating the sign group on at most $2^d$ elements, and use the first feasible sign. The remaining matrix has $d$ rows and polynomially bounded entries, so its nonzero Smith entries are polynomially bounded by minors. For $z^b=y$ at such an entry, guess the sorted list of distinct field roots and verify their product of monic linear factors against the monic gcd of $X^b-y$ with $X^q-X$ by modular powering. Take the first root, use one on unused coordinates and undo the unimodular changes. This gives the desired unambiguous corrections. The complement determinant is realized in a fixed first coordinate.

Lastly, asking whether there are at most $j$ types is equivalent to a partition achieving a prescribed lower score threshold. The unique best witness survives whenever the answer is yes. Binary search or parallel tests locate the true count. For the complement, there must be $j+1$ pairwise inequivalent atoms. Use the ordinary nonisomorphism $\mathsf{AM}$ protocols on all pairs with soundness and completeness error less than $1/(10s^2)$ per pair. Send the public coins in parallel and let the prover designate the subset and supply its proofs. A union bound over all pairs suffices even when the subset is chosen after seeing the coins. The nonisomorphism protocol follows from the usual statistical zero-knowledge orbit comparison and closure under complement, or the public-coin conversion of the private-coin protocol that asks which input produced a uniform translate. In the latter protocol the two distributions are disjoint or identical, and sampling can be truncated to negligible error by rejection. Different formats are decided directly. Decomposition can precede the threshold stage by its unique certificate. The degenerate empty list and the all-zero cases are immediate. $\square$

For a more restricted oracle, once the two lists have been extracted one may ask just the ordinary atom comparisons on all pairs in parallel. Each comparison has a $\mathsf{UP}$ test on the promise. Obtain each positive map by its unique certificate. This is a promise reduction, without asserting that the atom test extends to a total $\mathsf{UP}$ language on arbitrary tensors.

## 6. Scope of the placements

A one-sided polynomial-score verifier as above gives $\mathsf{SPP}$ and $\mathsf{EP}$ on its domain. To see the signed assertion let $c_j$ count valid strings of score $j$. Then $1-\prod_j(1-c_j)$ is the decision bit, a signed count by independent guesses for the factors. For the unsigned assertion begin with a predicate on zero bits accepting no strings. Process scores upward. If the current count is $F$ on $t$ bits, form a new predicate accepting the old strings with unique padding in one branch, and a valid score-$j$ candidate paired with a rejecting old string in the other. The count becomes $F+c_j(2^t-F)$. The predicate need only evaluate its predecessor once. At the highest occupied score the count becomes a power of two and later rows preserve it. With no occupied row the count stays zero. For a total score verifier with output bit, let $d_i$ count its valid strings of score $i$ outputting one. The signed sum $\sum_i d_i\prod_{j>i}(1-c_j)$ gives its output. These formulas use polynomially many numerical levels and fixed polynomial witness width.

The signed and unsigned consequences use different properties from the existence of a winner in a succinct election. The standard [Condorcet and tournament problems](https://arxiv.org/abs/2510.19084) use comparisons of candidates. A polynomial list of buckets with at least one singleton on positives is a different condition. The counts here use explicit polynomial-score witnesses. A common top multiplicity larger than one does not give the unique records required in these proofs.

For comparison, [Exact signed counting for tensor isomorphism over finite fields](https://hexagonmath.org/pdf/2612.09926v1) states an unrestricted signed-count theorem. The results above on permutation images and scalar-rigid atoms are independent of that theorem. In particular, no general matrix-group canonical presentation is assumed, and the two-sided unambiguous conclusions here depend on the stated structural hypotheses.

# Exact rank and border rank on tensor trains and trees

## Result

A rational tensor train specifies an array by
$$
T(a_1,\ldots,a_d)=G_{1,a_1}\cdots G_{d,a_d},
$$
where the matrices at neighboring sites have matching inner dimensions and the outer dimensions are one. The order, alphabets and bond dimensions are unrestricted. Length counts all entries of the cores in binary. Complex border rank at most $r$ means that the array is a Euclidean limit of sums of $r$ product arrays over $\mathbb C$.

**Theorem.** There is a computable $F$ such that complex border rank at most $r$ is decidable deterministically in $F(r)L^{O(1)}$ bit operations on a rational tensor train of length $L$. This includes sparse arrays given as lists of entries with their indices and mode sizes in binary. There is no assumption of a flattening of rank $r$.

The algorithm also accepts cores specified by the face sums described at the end. With maximum face dimension $b$ and description length $L$, the time is $F(r)2^{O(b)}L^{O(1)}$ and the working space is $F(r)(L+b)^{O(1)}$ bits under the stated arithmetic promises. In particular an order of magnitude $\log L$ for $b$ is allowed at polynomial overhead.

For context, Bhargava and Shringi study exact tensor decomposition in *Faster & Deterministic FPT Algorithm for Worst-Case Tensor Decomposition*, ICALP 2025, DOI 10.4230/LIPIcs.ICALP.2025.28. Draisma and Kuttler study equations for bounded border rank across orders in *Bounded-rank tensors are defined in bounded degree*, arXiv:1103.5336. The difficulty here is that even enumerating sets of $r$ sites can cost more than the desired bound. We find a bounded set of exceptional sites by failed identities. We use the remaining sites to manufacture repeated measurements of the same unknown operators. A finite system of limit conditions and an identity on the input train then suffice.

## Exact tests on the input

One can find a nonzero word of a rational train, or certify zero, by retaining at every cut a basis of reachable prefix rows, with a word for each row. Multiply the retained rows by each possible next matrix and select another basis. Induction on the cut proves the claim. Fixing letters or subtracting two trains is allowed, the latter by the direct sum construction with concatenated endpoints. One-site cases use ordinary scalars. To restrict attention to words with at most $k$ nonblank letters, keep separate bases for each count through $k$. These tests take polynomial bit time. Clear denominators per site and select actual rows, so entries have bit lengths bounded by the sum of local bit lengths plus the sum of logarithms of bond dimensions. Rational linear algebra on them has polynomial cost by the minor bound.

Handle $r=0$ and zero arrays directly. Assume $r\ge1$ and a nonzero input. The column space of each one-site flattening can be found by taking bases for prefix rows and suffix columns and pairing them with the local matrices. Reject if any dimension exceeds $r$, by continuity of minors. Project to these spaces and choose rational coordinates there. The inclusion and a left inverse preserve the question in both directions, since mode maps preserve products and limits. These operations modify just one core at a time. All projections can be computed on the original train before applying any of them. Sparse input first restricts each mode to its used indices and then takes a sum of coordinate products, giving a train of polynomial size.

Try as first coordinate in each mode of dimension $n$ the covector $(1,\lambda,\ldots,\lambda^{n-1})$ and keep the last $n-1$ standard covectors. Use the same $\lambda$ everywhere and try $dr(r-1)+1$ distinct small integers. Call the first coordinate blank. On a positive instance, take a convergent sequence of rank at most $r$ approximations. Normalize individual factors to unit norm, absorbing the norms into scalar weights and supplying arbitrary unit factors in unused slots. Pass to a subsequence on which the finitely many unit factors converge. Each limiting vector forbids at most $r-1$ values of $\lambda$, so some trial works for all of them. In that trial divide each factor by its first coordinate, again adjusting the weights. The letters are now bounded vectors $x_{ja}$ of $r$ complex slot values, with blanks equal to $\mathbf 1$. They and the weight row $c$ depend on the sequence index, suppressed below. We have
$$
 T(w)=\lim c\prod_{(j,a)\in w} x_{ja}.
$$
Products are coordinatewise and words list nonblank letters from distinct sites. The row $c$ need not be bounded.

## A hidden space with bounded operators

For any $r$ slot vectors $v_i$,
$$
 \prod_{i=1}^r(v_i-v_i[i]\mathbf 1)=0. \tag{1}
$$
Each slot kills one factor. Expanding reduces any product of at least $r$ letters to shorter subproducts with bounded, convergent coefficients. In particular all word products lie in the span of products of length at most $r-1$.

Pass to a subsequence of constant span dimension $m\le r$. Choose $m$ short products and $m$ slot rows maximizing the absolute determinant of their minor among all short products and rows. Pass to a further subsequence to fix their indices. In this basis each short product has coordinates of absolute value at most one by Cramer's rule. Every word product has bounded coordinates by (1), for this fixed input. The weight row applied to the basis converges, since its values are approximating entries. Let $C$ be the union of the sites of the basis words. Thus $|C|\le r(r-1)$.

Every letter outside $C$ multiplies the span into itself, as its product with each basis word is allowed. The corresponding matrices in the chosen basis are bounded by the same argument. Take simultaneous limits of the matrices, all word coordinates and the weight row in this basis. Write $A_x$ for the resulting commuting matrices, $p_w$ for the word coordinates and $\ell$ for the row. Thus $T(w)=\ell p_w$ and $p_{wx}=A_x p_w$ when $x$ lies outside $C$ and its site is absent from $w$.

Associate to each nonblank letter outside $C$ its matrix as a vector. Give each letter on $C$ a separate formal basis vector in a complementary space. The total dimension is at most $H=r^3$. For each context word $w$, the values $T(wx)$ on letters at sites absent from $w$ are a linear measurement of these vectors. Indeed use $A\mapsto\ell A p_w$ on matrices and the prescribed entries on formal basis vectors. These spaces are for the proof only.

## Discovering exceptional sites

Maintain a set $E$ of exceptional sites, initially empty. A remaining nonblank letter $x$ has signature
$$
 s(x)=(T(zx))_{z\text{ a word on }E}.
$$
Use rational coordinates on the span $S$ of these columns, of dimension $s$. If $s>r$ discard the trial, since the signatures are part of a flattening across $E$. Put
$$
 M=r(r-1)+r^4+2r+1.
$$
Greedily choose a basis of signatures, set aside the sites used and repeat to obtain $M$ disjoint blocks of sites with a basis each. A basis may use several letters of one site. If $s=0$ take empty blocks. If the span drops before completion, add all set-aside sites to $E$ and restart.

For each successful block $i$, denote by $B_i(u)$ the formal linear combination of its basis letters representing $u\in S$. Inserting it in an entry means taking the corresponding linear combination of entries. For every remaining letter $x$ and block $i$ avoiding its site, test
$$
 T(wx)=T(wB_i(s(x))) \tag{2}
$$
on all contexts of length at most $r-1$ avoiding the site of $x$ and block $i$. This uses the train tests above with blanks on the reserved sites except at the insertion. If a witness of failure is found, add the sites of $w$ to $E$ and restart. If all tests pass, stop this search.

Here is a bound on the number of restarts for the successful normalization trial. Let $U$ be the span of the hidden vectors of remaining letters. It can drop dimension at most $H$ times. A restart after an incomplete family of blocks strictly decreases this dimension, since even the image under the old signatures drops. A restart after a failed identity strictly increases $s$. The old basis of block $i$ survives, and the old linear dependence for $x$ fails on the new row $w$. Thus more than $H+(H+1)r$ restarts can be discarded. This cap applies operationally to every trial. Each addition costs at most $Mr+r$ sites, so $|E|$ is bounded in terms of $r$ alone.

## A common substitution valid even for long words

Work in a successful normalization trial after the search stops. Discard in the proof the blocks meeting $C$. Each remaining block gives a linear map $L_i:S_{\mathbb C}\to\operatorname{Mat}_m(\mathbb C)$ by taking the operator of $B_i(u)$. There exists one map $L_*$ expressible as an affine combination of such maps even after forbidding any $r$ blocks. Indeed their affine span has dimension at most $r^3$. Whenever deleting at most $r$ blocks decreases the affine dimension, perform that deletion. After at most $r^3$ such decreases more than $r$ blocks still remain, by the choice of $M$. Any point of the final affine span works. This also covers the zero-dimensional signature space.

Fix one expression for $L_*$ and use the same affine combination of the corresponding slot vectors along the original sequence. This gives a bounded, convergent linear substitution $u\mapsto b(u)$ whose multiplication matrices converge to $L_*(u)$. In particular, products of any number of these substitutions together with any ordinary word have convergent weighted values. Their limits are obtained by applying the limiting matrices to that word's coordinates and then applying $\ell$.

We claim that replacing every remaining letter $x$ by $b(s(x))$ preserves every limiting entry. Change one factor at a time. For the comparison at $x$, expand the other factors by (1) until at most $r-1$ remain. Use exactly the same coefficients on the two sides. For a retained ordinary subword $u$ and substituted labels $v_j$, put $D=\prod_j L_*(v_j)$. The two limiting values are $\ell D p_{ux}$ and $\ell D L_*(s(x))p_u$. This uses no operator for $x$ itself. In each resulting limit, re-express the matrices of the previously substituted factors, one by one, using fresh blocks. Avoid the sites of all ordinary factors, the site of $x$ and the blocks already used. At most $r$ blocks are forbidden at any choice. Expansion now leaves genuine context words $w$ of length at most $r-1$ avoiding $x$. Finally express $L_*(s(x))$ using blocks avoiding $w$ and $x$. Equation (2) applies termwise, and the affine coefficients sum to one. This proves the claim, including when $x$ itself lies on $C$. The changes of expression take place only after passing to limiting matrices.

## A bounded test of limits

Fix a rational basis $e_1,\ldots,e_s$ for the signature space. For every word $z$ on $E$ and string $v=a_1\cdots a_k$ over $[s]$ of length at most $2r-1$, form the rational number
$$
 m_z(v)=T(z B_1(e_{a_1})\cdots B_k(e_{a_k})).
$$
Use different blocks for successive positions, expanding multilinearly. On a positive trial the substitution just proved gives
$$
 m_z(v)=\lim c\,x_z\prod_i b(e_{a_i}), \tag{3}
$$
where $x_z$ denotes the product on $E$. This holds even when the string repeats labels.

Test for existence of complex slot vectors for the nonblank exceptional letters and the $s$ labels, and a complex weight row, **in the following limiting sense**. The vectors must tend to finite limits and the weighted products in (3) must tend to all the specified numbers. The weight row is unrestricted along the sequence. This is an effective bounded real closed field test. Existentially quantify the limiting vectors. For every real $\epsilon>0$ require vectors and a row with each vector within $\epsilon$ of its limit and each tested value within $\epsilon$ of the target. Use real and imaginary parts and squared distances. The numbers of variables, degrees and constraints are bounded solely in $r$. Quantifier elimination can be performed once per format with target numbers treated as parameters, then the resulting fixed polynomial signs evaluated exactly on rational data.

If this test passes, each $m_z$ extends along a witnessing sequence to a series on all strings, by (1) and convergence of the vector coefficients. Every finite submatrix of its Hankel matrix $(m_z(uv))_{u,v}$ has rank at most $r$ by passage to the limit, since each approximating matrix factors through the $r$ slots. Hence its row space as functions has dimension at most $r$ (independence of finitely many functions is witnessed on finitely many arguments).

Recover this series over the rationals as follows. The empty row generates all rows by shifts $f(v)\mapsto f(av)$. The rows of length at most $r-1$ span, since equality of successive spans implies stability, and a zero empty row gives the zero series. The same holds for columns by appending a letter to the argument. Choose a maximal invertible minor on these short rows and columns. Express the empty row and each chosen row shifted by one letter on the chosen columns in this basis. These are the true expansion coefficients, using only lengths through $2r-1$. Starting at the empty row, apply these rational transitions and evaluate at the empty column. A minor of size zero gives the zero series. This recovers the same series for every witness of the test.

For each fixed $z$ compare the full input slice with the train given by these transitions on the other sites. Use the identity on blanks and the linear combination of label transitions with coefficients $s(x)$ on a letter $x$. Use site order for the transitions. Require equality on **all** words by the exact train test. Accept if a trial passes every test.

Necessity follows from the common substitution and (3). Conversely, take a sequence from the bounded test and fill every nonexceptional site by the linear combinations prescribed by its signatures, with blank vector $\mathbf 1$ everywhere. This yields sums of $r$ products. Every limiting entry is exactly the recovered series applied multilinearly, hence the final comparisons prove convergence to the given array. No hidden-space promise is needed for this direction.

The only loops outside bounded formats are polynomially many coordinate trials, signature computations, train tests and local linear algebra. No loop over site subsets of parameter-dependent size is used. All rational constructions after the local projections have bounded algebraic depth in terms of $r$ apart from ordinary train evaluations and row selection. The signatures are always read afresh from the transformed input. The bit bounds of the input tests and the minor bound therefore give $F(r)L^{O(1)}$ bit time.

## Real limits and exact product rank

**Corollary.** The same bounds hold for real Euclidean border rank and for exact product rank over either the reals or the complex numbers.

For real border rank, take real factorizations throughout the necessity argument. All bases, limiting matrices and affine combinations can be taken over the reals. In the bounded test quantify only real vectors and real weights. The constructed sequence in the converse is then real.

For exact rank at most $r$, require a single choice of vectors and weights satisfying the moment equations exactly over the chosen field. In the forward direction normalize one actual decomposition, omit all subsequence extractions and use its product basis and multiplication operators directly. The failed identities, dimension drops and common affine substitution apply as equalities. The resulting label vectors and weight row solve the exact test. Conversely a solution already defines a full series by actual slot products for every string, with Hankel rank at most $r$. The same short minor construction recovers that very series. After the final train comparisons, filling the remaining letters by signature combinations gives an actual decomposition of the input in the chosen field. Neither direction of this variant needs a limiting decomposition.

## Cores specified by face sums

Here we use the halfway-face factorization and uniform denominator scaling of Kaiyi Zhang, *Deterministic discrete logarithms in finite fields via lattice Gaussian sums*, preprint v2.2, 13 December 2026, [Hexagon 2612.01628v1](https://hexagonmath.org/2612.01628v1), Section 7, especially (7.6).

A core entry may be a scalar sum over all paths from a cube to a vertex, summed over vertices. Each step fixes one free coordinate to zero or one. Multiply rational edge matrices in path order followed by a vertex column and take a designated component. The data are given by explicit Boolean circuits of total size at most $L$ returning matrix entries on face indices, with matrix dimensions and local bit lengths at most $L$. Supply a positive denominator $D$ and bound $B$ in binary, promising that the resulting scalar $q$ satisfies $Dq\in\mathbb Z$ and $|Dq|\le B$. The promises concern only the final scalar. Assume the maximum dimension $b$ is given in unary and each train core position is explicit.

For nested faces with gap $a\ge2$, sum over the $\binom{a}{\lfloor a/2\rfloor}$ intermediate faces at half the gap. Multiply the path sum to that face by the path sum from it. Every path has one such split. At gaps zero and one use the identity and the edge. Computing the children sequentially costs $2^{O(a)}$ matrix operations by summing the gap sizes along a branch and uses only a recursion stack. Summing over the vertices retains the same exponential form.

For a cube of dimension $b'\le b$, multiply every edge and terminal column by $2^L$, leaving only odd denominators after cancellation. Work modulo $2^K$ with
$$
 K=L(b'+1)+\lceil\log_2(2B+2)\rceil+1.
$$
Odd denominators are units. All paths have $b'+1$ scaled factors. After multiplication by $D$ the result is the residue of $2^{L(b'+1)}Dq$. Centering determines this integer uniquely by the bound. Divide out the scale and $D$. This computes all cores in the claimed time with polynomial working space before applying the train algorithm. The promise permits large intermediate denominators without requiring a table of faces.

## Tree tensor networks of unrestricted valence

**Corollary.** On an explicit rational tree tensor network of bit length $L$, one can decide each of the four thresholds above in deterministic $F(r)L^{O(1)}$ bit time for a computable $F$. These are exact product rank and Euclidean border rank over each of $\mathbb R$ and $\mathbb C$. The same face-sum promises on the core entries give time $F(r)2^{O(b)}L^{O(1)}$ and working space $F(r)(L+b)^{O(1)}$ bits.

At vertex $v$ let $G_v$ be a dense table indexed by one physical letter $a_v$ and one bond index $i_e$ for each incident edge. The input array is
$$
 T((a_v)_v)=\sum_{(i_e)_e}\prod_v G_v(a_v,(i_e)_{e\ni v}).
$$
All index sizes are positive. A vertex with no physical leg has a singleton alphabet. Supplying or removing a singleton mode preserves all four decisions by the coordinate inclusion and its inverse. In the face-sum model first recover each explicit table entry as above.

**Reducing the valence.** Order the incident edges of a vertex of degree $h>3$. Replace that vertex by a path of $h$ vertices, attaching edge $j$ at position $j$. At positions $j<h$ use zero-one tables passing the tuple $(i_1,\ldots,i_j)$ along the path by appending $i_j$ to the incoming tuple. The last position reads the preceding tuple, $i_h$ and the physical letter and returns the original entry. All other positions have singleton alphabets. For fixed old indices exactly one tuple assignment contributes. Every new bond size is at most the number of entries of the old table, and every new table has at most the square of that number of entries. The tree description includes its edges, so even chains of unit bonds have polynomial cost. After replacement the degree is at most three.

**Testing identities and finding witnesses.** A physical mode map acts on one table. Linear combinations on the same tree can be represented by taking disjoint unions of the bond index sets, requiring the same summand at every incident bond and putting the scalar coefficient at the root. Connectedness makes the choice global. A one-vertex tree uses direct addition. This implements the differences in (2) with a common free alphabet at each site, fixing all reserved letters separately in each summand.

For such a rational difference $P$, contract two copies of the tree with independent bond indices and shared physical letters. Sum over allowed letters locally. Passing pairs of bond indices to the parent computes $\sum_w P(w)^2$ by induction on subtrees. To impose a limit $k$ on nonblank letters, also pass the subtree count from $0$ through $k$, adding child counts and the local indicator and discarding larger totals. Fixed insertion sites in (2) contribute zero to this count. The sum is positive exactly when an allowed nonzero word exists. Successively fixing a letter that keeps the sum positive finds a witness in polynomially many tests. To recover the column space of a one-site flattening $A$, leave the two physical indices at that site independent and open. The resulting matrix is $AA^\top$, with the same column space as $A$ since the data are rational and $\ker(AA^\top)=\ker(A^\top)$ by the sum of squares. Thus the required projections and all context tests are available.

**Comparing with the recovered series.** Fix the exceptional word $z$ and use a preorder traversal of the rooted tree as the site order. In the recovered representation of dimension $j\le r$, write $D_v(a)$ for the corresponding rational transition at vertex $v$, using the identity for a blank or a fixed exceptional site. A zero series is tested directly. Otherwise let each subtree pass the $j$ by $j$ product of its transitions in preorder. At a vertex with ordered children $1,\ldots,h$ the update is
$$
 P_v=D_v(a_v)P_1\cdots P_h.
$$
Each output entry is multilinear in the child matrices. Its coefficients form the local table with a pair of matrix indices per edge, of bond size $j^2$. At the root apply the initial row and terminal column to the product. This realizes the predicted array on the very same tree as the input slice, so the preceding difference test compares them everywhere. The preorder is legitimate because weighted sums of slot products are invariant under permutations of the string, and the invariance persists in the limit.

All tree contractions use polynomially many operations in the table sizes and count bound, since the degree is now bounded. After clearing denominators separately at each vertex, each partial contraction is a sum of integer products using one entry per visited table in each copy. The logarithm of the number of terms is bounded by the sum of the logarithms of the corresponding alphabet sizes and bond sizes, counting both copies. Thus the products, sums and common denominators have polynomial bit length in the constructed tables. The tables for comparison have size $F(r)L^{O(1)}$ by the minor bounds above and the degree bound. The exceptional-site argument, substitution and bounded tests depend only on the array and use exactly the operations just supplied. This proves the stated bounds.

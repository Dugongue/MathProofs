# Exact descent through interchangeable sets of variables

## Result

Consider the residual permutation problem in [Compression, Sections 2–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). The unweighted support includes the corrected Frobenius arrows. Compute its isomorphism coset by graph isomorphism, abbreviated GI. If nonempty, use any one match to put both objects on the same support. Let $P$ be the group of support permutations on this copy. Ordinary coefficient colors can be retained in the eventual graph even if they are omitted when computing $P$.

The residual tests, simultaneously for polynomially many polynomial-size moduli $h$, have the form

$$
             y_h-gx_h\in K\bmod h,\qquad g\in P,
 \qquad K=(\operatorname{im}_{\mathbb Q} A)\cap\mathbb Z^R .
$$

Here $R$ is the set of rows, and $A$ is the **whole** integer matrix, including the arrows. Each row has an ordered list of variable sites containing all its nonzero positions. A site can carry several columns in a specified order. Permutations preserve all incidences, list positions and matrix entries. Initially one may give each line a single column, list the slots in tensor order and list the ends of each arrow in order. Repeated sites are allowed. The construction below also applies to arbitrary matrices with these data.

**Theorem.** Suppose the test in Section 1 reaches a group with bounded nonabelian composition factors. Then the complete coset of solutions of the residual tests respecting the ordinary colors can be obtained with a GI oracle in deterministic polynomial time. The number of rounds, sizes of interchangeable sets, number of interactions in a row, and multiplicities of the columns can all grow. There is no condition on the elementary divisors of the input matrix.

Consequently, on this test domain after successful weight-line descent, the GL and SL decisions are each GI-equivalent under polynomial-time Turing reductions in polynomially bounded characteristic. In arbitrary characteristic, if GI is in $\mathsf{UP}\cap\mathsf{coUP}$ then both decisions are in that class and the rational comparison counts, also with prescribed determinant products, have total $\mathsf{FUP}$ algorithms. The converse for either decision follows from Section 5. Here and below geometric hypotheses and the count conversion are those of [Compression](../TensorComparisonBeyondBoundedIncidence/Compression.md). A failed domain test can be assigned count zero. The conditional upper bounds use one accepting transcript for complete finite-field factorizations, as there. Deterministic adaptive GI queries can be replaced by guessing each answer and running the unique verifier for that answer.

## 1. The group test

At any stage use the current permutation group on sites and rows. Project it to the sites. Join two distinct sites if their transposition fixing every other site belongs to this projection. The resulting components are complete, since conjugating two intersecting transpositions gives the third. Call the components blocks. Site column lists within a block have the same length. The projected group contains the direct product of all symmetric groups on the blocks and permutes the blocks. Take $N$ to be the full preimage of this product. It is the kernel of the action on the blocks, so generators follow by the standard stabilizer chain operations.

A round replaces sites by blocks and rows by their $N$-orbits, with the extra columns and rows in Section 2. Continue with the induced group. It is permissible to stop as soon as the action on the sites has bounded nonabelian composition factors, provided the row action has this property as well. For example, when the rows are determined by their named types and lists, the row action initially factors through the site action. In subsequent rounds the kernel on the new sites has already been divided out. If no block has size at least two, perform at most one round to remove a kernel on rows, then stop. A round with a nonsingleton block strictly decreases the site count.

An optional initial step is to synchronize copies. If two separate site orbits are equivariantly bijective, one may join their sites according to such a bijection, retaining the two ordered column lists in fixed order at each new site. Such a bijection can be found by testing images of one point and propagating along generators, checking consistency and bijectivity. This operation imposes no new restriction on $P$. One can run both the original test and the test after merging all equivariantly bijective orbits, taking the first success. Use fixed choices on the common copy. The constructions need only be preserved by $P$.

There is also a version allowing more transpositions than the current action. Discard zero positions from the lists used for the equations, keeping each nonzero site at its first occurrence. Forget the names of rows and use their ordered lists and corresponding coefficient vectors as records. Use every site transposition preserving column counts and the multiset of these records. This is directly testable. Lift each such transposition by matching equal transformed records, and include swaps of duplicate rows. They generate the full preimage $N$ of the product of block symmetric groups in the record automorphism group. The current group normalizes $N$, since it preserves the records, and so still acts on the quotient. Use this induced action of the current group in the next round. All rows in an $N$-orbit have corresponding coefficients and the row comparisons in Section 2 require only the record symmetries. The original colored support, ordinary colors and all residue marks remain in the final graph. Thus the extra transpositions are used solely for the lattice identity. They add no candidate permutations to the comparison. This version can be tried separately.

The bound on the orders of nonabelian composition factors is a fixed constant. The test uses standard polynomial-time permutation group operations, including composition series, or one may use the simpler sufficient test that every terminal orbit has size at most a fixed constant. For background see [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) and [Luks, *Computing the Composition Factors of a Permutation Group in Polynomial Time*](https://ix.cs.uoregon.edu/~luks/compfac.pdf).

## 2. An integral identity for one round

Fix a block $B$ of $n$ sites carrying $k$ columns each. Write $b_{ri}\in\mathbb Z^{1\times k}$ for its coefficient vector at site $i$ in row $r$. For each row orbit $O$ put

$$
                      a_{OB}=\sum_{i\in B} b_{ri}\quad (r\in O).
$$

This does not depend on $r$. For a singleton retain the old columns on the quotient, with this coefficient, and perform no other construction on that block.

For $n\ge2$ form the integral lattice spanned by all $b_{ri}-b_{rj}$ in the block, over every row and every pair of sites. Use its row Hermite basis $M_B$ of rank $l\le k$. This basis is fixed by all permutations carrying the block to itself and is transported identically between blocks in the same group orbit. Choose a reference vector $b_{r*}$ equal to zero when the ordered row list omits some site of the block, and otherwise equal to the vector at the first site of the block on that list. In either case it occurs among the coefficient vectors. Define uniquely

$$
                 b_{ri}-b_{r*}=d_{ri} M_B,\qquad
                 d_{ri}\in\mathbb Z^{1\times l}.
$$

Because the choice of reference is preserved by the site and row permutations, all the $d_{ri}$ are transported in order. A site missing from a list has $d_{ri}=0$. Introduce a vector $z_i$ of $l$ integer coordinates at each site. We say a block is full if at least one list contains every site of the block. For full blocks introduce $t_B=\sum_{i\in B}z_i$ and divide componentwise with remainder

$$
            -\sum_{i\in B}d_{ri}=nQ_{OB}+E_{OB},
            \qquad 0\le (E_{OB})_j<n .
$$

Both vectors are constant on $O$. Empty vectors require no operations.

The quotient matrix $\bar A$ has one ordinary row per orbit $O$. At the new site $B$ take $k$ columns with coefficients $a_{OB}$. For each full block append $l$ columns with coefficients $E_{OB}$ and $l$ new rows with matrix $nI_l$ on those appended columns and zero elsewhere. Each new row has just that site on its list. An ordinary row has the list of its former sites replaced by their blocks, which is well-defined on the orbit. Use $\bar K=\operatorname{im}_{\mathbb Q}\bar A\cap\mathbb Z^{\bar R}$.

**Lemma.** An integer vector $x$ is in $K$ if and only if it has the form

$$
 x_r=w_O+
       \sum_{\substack{B\\ |B|\ge2}}\ \sum_{i\in B}d_{ri}z_i+
       \sum_{B\ {\rm full}}Q_{OB}t_B ,
 \qquad (w,t)\in\bar K,\qquad
                  t_B=\sum_{i\in B}z_i\quad (B\ {\rm full}).
 \tag{1}
$$

The vectors on the right are integral. The sums in the middle range over nonsingleton blocks. Only nonsingletons use the designation full.

**Proof.** Write $x$ as the image of rational column vectors $u_i$. Swap sites $i,j$ within one block while fixing all other sites, and compare a row with its permuted row. Both values are integral, so

$$
                   (b_{ri}-b_{rj})(u_i-u_j)\in\mathbb Z .
$$

By first permuting the block in the row, any ordered pair of distinct coefficient vectors by position can occur at the fixed positions $i,j$. Thus $M_B(u_i-u_j)$ is integral for every pair. Choose a base site $i_0$ for the proof and put $z_i=M_B(u_i-u_{i_0})$.

In a nonfull block every reference is zero. Its contribution is $a_{OB}u_{i_0}+\sum_i d_{ri}z_i$. In a full block take $c_B$ to be the mean of the $u_i$. The vectors $M_B(u_i-c_B)$ are $z_i-t_B/n$, and the reference terms cancel on summing the deviations from the mean. Its contribution is

$$
            a_{OB}c_B+\sum_i d_{ri}z_i+
                         Q_{OB}t_B+E_{OB}(t_B/n).
$$

The ordinary quotient contribution $w_O$ is integral by subtraction in (1). The quotient columns just exhibited also produce $t_B$ on the extra rows, as required.

Conversely take a rational preimage of $(w,t)$ under $\bar A$. Its original block columns give vectors $c_B$, and the extra columns necessarily have values $t_B/n$. Choose a rational right inverse $J_B$ of $M_B$, which has full row rank. In a nonfull block take $u_i=c_B+J_Bz_i$. In a full block take $u_i=c_B+J_B(z_i-t_B/n)$. Use the quotient values unchanged at singletons. The same expansions give $x$ exactly. This proves (1). $\square$

**Residue version.** Formula (1) remains exact modulo any $h$, with $\bar K\bmod h$ in the quotient. Indeed first lift the quotient vector to an actual member of $\bar K$. Lift the $z_i$ arbitrarily. For each full block the difference between their sum and the specified integral $t_B$ is divisible by $h$ in each coordinate. Correct one $z_i$ by that multiple of $h$. The block sums are now exact, so (1) gives an integral lift. This step is why iteration needs no increase of precision.

## 3. Encoding all the rounds

For each modulus introduce a directed cycle of length $h$ for each scalar coordinate in (1), with a separate role for each kind of variable. Omit trivial moduli. A cycle map is a translation in the standard cyclic coordinates. A homogeneous sum equation on the offsets of three cycles is exactly preservation of the table of cyclic addition between those cycles. A prescribed integer multiple is imposed by the graph of that scalar map. Use the usual incidence encoding of these relations by colored vertices with ordered argument positions. Mark $x_h$ on the initial source cycles and $y_h$ on the initial target cycles. Thus over a permutation $g$ the initial offsets, indexed at the target, are precisely $y_h-gx_h$.

Include the support graph, the ordinary colors, and the site, block and row vertices of the successive rounds. Attach every block to its members and every orbit to the rows in it. Attach extra quotient rows to the block and color by coordinate number. All induced site and row actions are forced by the original permutation. The arithmetic gadgets are attached to their respective sites, rows and coordinates, with colors for round, stage, modulus and role. In each next round reuse the quotient cycles as the new input cycles.

Within one row, use the order of first appearances along its site list to order the sites and blocks involved in its sums, and use coordinate order at each site. A block absent from this list contributes zero, also to the $Q$ term. For each full block impose its sum for $t_B$ once for **every** row listing the entire block, using first appearances within that row. These sums are all the same equation on offsets. The collection is nonempty by definition and is preserved under $P$. Build each ordered sum by a chain of additions with its own intermediate cycles. Zero is imposed by marking zero, or by multiplication by zero. Every legal permutation with valid offsets extends to the tables, and every isomorphism supplies such offsets. In particular no choice of one ordering of a whole interchangeable set needs to be invariant.

Keep the terminal row cycles free until Section 4. By the residue version of (1) the original tests are equivalent to existence of an isomorphism of the expanded graphs whose offsets at the terminal cycles lie in the terminal saturated lattice modulo each $h$.

All sizes are polynomial. For a collapsing block, $k+l\le2k\le nk$, so the number of columns never grows. The number of rows increases by at most the initial number of columns per round. Row lists do not lengthen. If the largest absolute matrix entry at a stage is $U$, the next maximum is at most $n_{\max}\max(1,U)$ with $n_{\max}$ the maximum block size. This follows from the explicit remainder step for the appended columns. Hence the input lengths of all Hermite calculations are polynomial. Basis and coordinate calculations are polynomial by integer normal form algorithms, for example [Kannan and Bachem](https://doi.org/10.1137/0208040). The possibly large $d$ and $Q$ are used only in the current round and only modulo $h$ in the tables. The repetition of sums over all witnessing rows incurs at most polynomial overhead.

## 4. The terminal transporter

Use GI to obtain one expanded graph match and generators of the source graph automorphisms. If there is no match, the solution set is empty. These standard operations follow by successively individualizing vertices and testing possible images, keeping representatives for the orbits in a stabilizer chain. Project the action to the disjoint union of terminal cycles for all the moduli. On each family it permutes the rows and translates the fibers. Let $L$ be the product, over the moduli, of the terminal saturated lattices reduced modulo $h$, computed by Smith form. It acts by translations and is preserved by every induced row permutation.

Enlarge the projected group by $L$ and ask whether the coset of the projected graph match in this enlarged action can send the set of all source zeros to the set of all target zeros. This is equivalent to asking whether the graph match can be chosen with offset vector in $L$. The added translation can then cancel the offsets. The projection to row permutations has bounded nonabelian composition factors by the stopping test, and its kernel is abelian. Indeed the bound on factor orders persists under subgroups, by intersecting a composition series with a subgroup and refining, and is preserved by quotients and extensions. Hence set transport with generators is deterministic polynomial time by [Luks's bounded-factor color method](https://doi.org/10.1016/0022-0000(82)90009-5), or by applying the subspace stabilizer theorem in [Weights, Section 2](../TensorComparisonBeyondBoundedIncidence/Weights.md) to coordinate subspaces over the field of two elements. To obtain a transporter from stabilizers one can use the two copies with the group acting independently on each and a copy interchange, testing whether the combined set has a stabilizer interchanging the copies.

For exact recovery of the solution coset, use the expanded graph domain and a separate terminal copy. Lift each graph generator diagonally to the two domains, using its projected action on the second, and add the generators of $L$ acting only on the second. The added subgroup is normal. Solve the set transporter on the second domain, lift its representative and source stabilizer generators through the projection, and include the kernel of the projection. Preimages and kernel generators follow by ordinary permutation group operations with the second domain first in a stabilizer chain. Restricting to the original support now gives exactly the desired coset, including its full stabilizer. No bound on factors of the group acting on the first domain was used. This proves the theorem.

## 5. An example with exponentially large primary torsion

Work over $\mathbb F_3$. Pad a graph by two isolated vertices and let $n$ be its new number of vertices, at least three. Put $k=n$. Use separate named $n$-spaces $X_j,Y_j$ for $0\le j\le k$, all with displayed bases. On the tensor square of each space mark the projector onto the diagonal basis vectors $e_i\otimes e_i$, along the other basis vectors. For each chain of spaces $V=X,Y$ mark

$$
          \sum_{i=1}^n e_{j,i}\otimes e_{j,i}\otimes e_{j+1,i}^*
                    \quad (0\le j<k).
$$

Use the identity from $Y_k$ to $X_k$ as another marked tensor. Finally, on $X_0^{\otimes 2}$ mark the diagonal operator whose $(i,j)$ entry is $2$ on edges and $1$ otherwise.

A map preserving a projector is monomial. Indeed the tensor square of each image basis vector must lie in the diagonal subspace, forcing at most one nonzero coordinate. Conversely monomial maps preserve the projector. Infinitesimally, for a tangent matrix $D$ the image of $e_i\otimes e_i$ under $D\otimes I+I\otimes D$ must be diagonal, so every off-diagonal entry of $D$ vanishes. The chain tensors force one common permutation throughout both chains and square the scales at each step. If the initial scales are $a_i,b_i$, the final identity imposes

$$
                        (a_i/b_i)^{2^k}=1.
$$

The last operator imposes precisely graph isomorphism on the permutation, since all its scale factors cancel. In GL the scales can be taken to be one. In SL the same choice works for every even permutation, and any padded graph isomorphism can be made even by a transposition of the two extra target vertices. Cancellation of two isolated components recovers the original isomorphism decision.

For GL the geometric diagonal group is a torus of dimension $n$ times $n$ copies of the group of $2^k$-th roots of unity. For SL in the identity permutation part the extra equations are exactly $\prod_i a_i=\prod_i b_i=1$, since the later products are powers of these. Thus the identity components are the tori with $a_i=b_i$, with the one product condition in SL. These are the maximal tori of the reduced identity components. Weights in each named space are pairwise distinct, being the $2^j$-th powers of the respective coordinate characters. The diagonal groups are smooth because $2^k$ is prime to $3$ and in SL one ratio and one torus coordinate can be eliminated. The projector tangent calculation confines every tangent vector to the diagonal equations. Thus tangent dimensions equal the respective geometric dimensions at the identity, proving smoothness of the whole stabilizer schemes by translation. The weight lines are split and the connected groups have trivial Weyl groups, so the corrected arrows are identities.

The coefficient exponent matrix before the arrows has torsion exponent exactly $2^k$. In its character presentation eliminate each successive scale generator by the relation that it equals twice its predecessor in additive notation. The only remaining relations are $2^k$ times the differences of the initial generators, independently for each $i$. The matrix and its transpose have the same nonzero Smith factors. The projector and diagonal operator rows have zero exponents. Since the dense input length is polynomial in $n$, this violates the primary bound in [Compression, Theorem 2](../TensorComparisonBeyondBoundedIncidence/Compression.md).

Before coefficient colors, the support group is the simultaneous symmetric group on the $n$ labels. Synchronizing the named orbits gives a single interchangeable set and the terminal action is trivial after one round. Thus both decisions already encode GI on this family with exponentially large primary torsion. The example concerns systems of named tensors with repeated slots and duals. The descent theorem does not assert that every support group passes the test or that unrestricted GI has two-sided polynomial-time unambiguous verifiers.

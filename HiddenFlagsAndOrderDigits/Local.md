# Local orbit bounds and the determinant step

## 1. Forcing full orders without multiplying the losses

Consider polynomially many finite groups of polynomial order **bit length** with polynomial-size source verifiers. For $H_i$ each accepted record reports a divisor $m_i$ of $h_i=|H_i|$, with exactly one record at $h_i$. The hypothesis is the numerical part of [the full-order argument](../TensorUniqueMaxima/FullOrder.md). The abstract definition of $M$ alone does not give it. Some terminal groups may instead have a direct exact order calculation with one transcript.

Suppose an edge from $i$ to $j$ comes with a sound rational upper bound $B_{ij}$ on $h_i/h_j$. All edges and bounds are computed in polynomial time, deterministically or with a unique total transcript, and positive denominators are required. Call an edge accurate when
$$
                  B_{ij}<2 h_i/h_j .
$$

**Theorem.** The condition that every vertex has an accurate directed path to a terminal has an unambiguous positive test. When it holds, one transcript returns all full orders. Neither an accurate path nor an accurate edge needs to be identified beforehand.

Guess one record per nonterminal. Mark terminal vertices with their exact values. In successive simultaneous rounds mark every vertex $i$ with an edge to a previously marked $j$ satisfying
$$
                     2m_i>B_{ij}m_j .
$$
Accept precisely if all become marked. By induction the tested $m_j$ is exact, so the inequality excludes every proper divisor at $i$. Thus every successful tuple is the unique tuple of full records. For that tuple the process is exactly reverse reachability along accurate edges. No path or edge choices are written into the word. This proves both assertions.

It is enough for $B_{ij}$ to be computed using the certified data at $j$, provided it is a total uniquely evaluated upper bound there. Evaluate it only after $j$ is marked. More generally, one may use an upper bound on $h_i$ built from several already marked groups. This is the same induction, with all eligible rules evaluated in fixed order. A lower bound $h_i\ge L_i$ may also give a direct terminal when an available upper bound is strictly below $2L_i$.

In particular every step of a long chain can have error factor $3/2$ even though multiplying the bounds would lose $(3/2)^r$ in $r$ steps. If every nontrivial quotient $h_i/m_i$ must be at least a known $s_i>1$, replace two by $s_i$ throughout. This last improvement requires a guarantee about reported divisors, not just about subgroup indices.

## 2. Explicit bounds on tensor chains

For a tensor choose a basis of a named mode, and let $H_i$ be the automorphisms fixing the first $i$ vectors individually. These are additional named vector constraints, allowed in the full-order model. The last group has a direct count by the fixed-label tuple calculation in [Pencils](Pencils.md). Each ratio is the size of the orbit of the next basis vector $v$. The construction works with determinant constraints too. One may pin any further modes and terminate at the identity.

Here are concrete polynomial upper bounds. Write matrix variables and inverse variables for each mode, with the two inverse equations, tensor preservation and vector pins. Work in polynomial coordinates over $k$ or over its prime field after expansion. Omit any high-degree determinant conditions if necessary. Use a fixed degree $E\ge3$. Span the equations of degree at most $E$, and repeatedly multiply a basis of the part in degrees below $E$ by each variable, adjoining the products until stable. All resulting equations hold at actual solutions. This takes polynomial time in the explicit input for fixed $E$. Project the affine solution space of the linear consequences to the image of $v$. It contains the whole orbit. From its cardinality subtract the intersection size with the span of the pinned vectors, since invertibility excludes that span. Both sizes follow by elimination. In prime-field coordinates use the full base-field span of the pins expanded as a prime-field space. The identity ensures a positive bound.

One can alternatively use the [restriction and probe lemma](../CentralInvolutionsAndUnambiguity/Restriction.md) on moments **projected to the image coordinates alone**. The image of every genuine solution has its evaluation vector in this projected space. When the probe algorithm gives a polynomial list containing all evaluations, discard vectors violating the linear restrictions. The remaining list length is another upper bound. When it fails its dimensional test retain the first bound. Taking the minimum over a uniform polynomial list of sound bounds is valid. These tests use no comparison oracle.

Consequently a strict factor of two on each orbit, with the method allowed to vary from orbit to orbit, forces the exact order under the numerical record hypothesis. The same assertion holds with a polynomial network of alternative pinning paths as in Section 1 when every vertex can be certified. Unrestricted coverage of this condition is open.

## 3. A version independent of numerical records

If the orbits themselves have polynomial upper bounds, the chain argument has a direct implementation for an implicit matrix subgroup with polynomial membership. Use an ordered basis of the full faithful representation as base. At level $i$ guess a sorted table of distinct images of the next vector under the pointwise prefix stabilizer, each with a matrix in the group realizing it. Require the table size $t_i$ to satisfy $2t_i>B_i$ where $B_i$ is the polynomial upper bound. In addition, require that the union of the represented cosets of the already verified next stabilizer is a subgroup.

Here is a polynomial check. At the last level start with the identity. At level $i$ the union is of cosets $rH_{i+1}$. Require that the table contains the original vector. Test closure of the list of images under all representatives and a generating list for $H_{i+1}$. Because all matrices belong to $H_i$, two of them have the same image exactly when they lie in the same coset. Closure makes the union precisely the subgroup generated by the listed elements and the next stabilizer. Its index in $H_i$ is less than two, so it is all of $H_i$. This inductively supplies generators, using the union of the lower tables.

Force each representative to be least in its coset in lexicographic order on tuples of basis images. After its specified image, minimize the next image over its right products with the next table, updating by the minimizing representative, and proceed down the chain. The remaining freedom after each choice is exactly right multiplication by the next pointwise stabilizer. Require equality of the final matrix with the original candidate. Thus a passing table is unique, and exists when each bound is strictly below twice the actual orbit size. The product of the table lengths is the full order. This provides a UP test for this coverage condition, with the full table as output on success. It applies for instance to graphs with permutation matrices and to both tensor actions with the natural direct sum of their three named spaces.

For exact comparisons use this result on the groups of the two objects and on the following additional matrix group. On two copies of the representation allow independent legal maps either preserving the summands and their objects or exchanging both objects and summands. Test membership by the block shape, the requested determinant conditions separately on each original slot when appropriate, and the two object equations. This is a group. Its order is $h_Xh_Y$ if inequivalent and $2h_Xh_Y$ otherwise. The three successful table tests therefore give both comparison polarities and the exact count on the stated joint domain. The additional group matters, since a source order alone does not certify the absence of a comparison.

## 4. What two unrestricted orders would give

Suppose the ordinary and special-linear orders are available in total FUP on all dense three-tensors. The [middle-bit theorem](Middle.md) gives one sufficient condition. First decide ordinary comparison by the two-coordinate construction there. To pass to determinant constraints we now use only the following **additional** comparison part of the [full-order theorem](../TensorUniqueMaxima/FullOrder.md) for systems of simultaneous determinant characters. At the known exact homogeneous order there is one joint source and comparison record on each feasible prescribed fiber, none on an infeasible fiber. This is a separate structural premise, stronger than the two bare $M$ memberships.

Write $D_X$ for the image of the three determinants of ordinary automorphisms. The ratio $R(X)$ of the two orders equals $|D_X|$. For $0\le i\le3$ pad the slots after $i$ by one unused coordinate, obtaining $X^{(i)}$. As in [the padded ratio calculation](../TensorUnambiguityWorlds/Ratio.md),
$$
 R(X^{(i)})=(q-1)^{3-i}\prod_{j\le i}d_j ,
$$
where $d_j$ is the size of the $j$th determinant image after forcing the preceding determinants to one. Indeed the padded slots admit arbitrary determinants on complements of the contraction supports. Conversely their support maps extend in the original dimensions while keeping all unpadded maps unchanged. The product formula is successive projection. This gives every $d_i$ and hence the order $h/\prod_{j<i}d_j$ at each homogeneous prefix, starting from ordinary order $h$.

At a feasible prefix of prescribed determinants the next possible determinant values form a coset of the subgroup of order $d_i$ in $k^\times$. They have exactly one common $d_i$th power. Guess this value with its positive comparison record using the powered determinant equation. On the homogeneous prefix the extra equation is automatic, so the known order is correct. There is exactly one successful guess with one verifying extension. Compare with the desired determinant raised to $d_i$, which decides feasibility by cyclicity. At the first failure output zero. At the end output the special-linear order. The resulting transcript is unique on either outcome. This argument avoids a separate procedure for reading character orders out of the internal structure of source records.

